# 253 test box: sync to a commit, build, install, restart

Applies to `/home/wow/acore` on the 253 box (`ssh wow@10.10.10.253`). The box has **no outbound network**, so
GitHub is unreachable and code arrives as a **git bundle** over `scp`.

Since 2026-12-16 `/home/wow/acore/src` **is a real git checkout** and its HEAD is what runs, so "which code is on
the 253 box" is answerable from the machine itself:

```bash
cat /home/wow/acore/env/dist/bin/.build-info      # heads, build-id, dirty files, binary hashes
bash deploy253.sh --status                        # build-id in place vs build tree, ports, sessions, lock
```

Three repositories are pinned, independently (the bot modules are described in
[bot-modules](../../docs/coa/bot-modules.md)):

| path | repository | branch |
| --- | --- | --- |
| `/home/wow/acore/src` | the fork (`tbcstar/*`) | `main` |
| `/home/wow/acore/src/modules/mod-playerbots` | `tbcstar/mod-playerbots` | `coa` |
| `/home/wow/acore/src/modules/mod-dungeon-clear` | `tbcstar/mod-dungeon-clear` | `coa` |

`mod-coa-playerbots` was removed on 2026-12-21; its checkout is archived off the box, not deleted. The box must
build with `-DMODULES=static` so the playerbots sources are linked in; the `mod-playerbots` database
(`acore_playerbots`) and `etc/modules/playerbots.conf` must exist before the world boots with bots.

`modules/` holds separate repositories: the main repository's `.gitignore` ignores `/modules/*` except a tracked
set, so a main-repository commit never carries module changes. Pin both or the box lies about half of itself.

## The sync flow (five lines)

```bash
# local, once per change: bundle the origin ref, not the work tree
git bundle create main.bundle refs/remotes/origin/main && scp main.bundle wow@10.10.10.253:/home/wow/backup/bundles/
# box: fetch the bundle into the existing checkout, then move the pin
git -C /home/wow/acore/src fetch /home/wow/backup/bundles/main.bundle 'refs/remotes/origin/*:refs/remotes/origin/*'
git -C /home/wow/acore/src reset --mixed <main-sha>            # --mixed, never --hard (see below)
git -C /home/wow/acore/src/modules/mod-playerbots fetch /home/wow/backup/bundles/playerbots.bundle 'refs/remotes/origin/*:refs/remotes/origin/*'
git -C /home/wow/acore/src/modules/mod-playerbots reset --hard <playerbots-sha>
git -C /home/wow/acore/src/modules/mod-dungeon-clear fetch /home/wow/backup/bundles/dungeon-clear.bundle 'refs/remotes/origin/*:refs/remotes/origin/*'
git -C /home/wow/acore/src/modules/mod-dungeon-clear reset --hard <dungeon-clear-sha>
```

`git bundle` refuses a **shallow** clone (`did not send all necessary objects`): run
`git fetch --unshallow <remote>` once in the module repository before bundling it.

Then `git -C /home/wow/acore/src status --porcelain` must be empty in **both** repositories, and

```bash
bash deploy253.sh            # build → install → restart → stability watch → evidence card
bash deploy253.sh --status   # build-id in place, ports, sessions, lock holder
```

A deploy that changes no source can pass `--skip-build`: it still installs, rewrites `.build-info`, restarts and
watches for 75 s. `sync253.sh` (kept on the box at `/home/wow/backup/sync253.sh`, not in the repository yet) is the
scripted form of one such migration (scratch clone from a bundle → rsync → `.git` → pin → prove). It is only needed
when the checkout has to be rebuilt from scratch; for the routine case the five lines above are enough.

## Trap: `reset --hard` deletes `data/sql`

`data/sql` is kept out of the work tree with a sparse checkout (`/*`, `!/data/sql/`), because the box carries SQL
that the repository does not own and a sync must never apply or revert it. That makes a hard reset destructive in
a way that leaves no trace in `git status`:

- `git reset --hard <sha>` re-materialises the index and **deletes the entire sparse-excluded `data/sql` tree**
  (11,467 files, 2026-12-16). `git status` stays empty afterwards, so nothing warns you.
- Use `git reset --mixed <sha>`: it rewrites the index only, and the work tree is already at the commit.
- If it does happen, restore from `backup/src.bak-<ts>/data/sql` or `backup/data-sql-<ts>.tar.gz`; both carry the
  same 11,467 files.

The box's own SQL is then hidden from `git status` with index bits only, never by rewriting files:

- `git update-index --skip-worktree` for migrations the commit has and the box never had (129 on 2026-12-16),
- `git update-index --assume-unchanged` for files the box has edited and the repository has not seen (36),
- `data/sql/` in `.git/info/exclude` (local, never committed) for anything untracked.

**Never apply SQL from `data/sql` during a sync**, and never `git clean`: the box's SQL state is a deployment
fact, not repository content.

## Trap: a freshly scanned tree breaks the clang PCH

`tar` restores the mtimes it archived, so a freshly extracted tree breaks the clang precompiled header
(`mtime changed`) while make still believes it is fresh. `touch` the tree after replacing sources that way.
`rsync` copies only what changed and gives each copied file a new mtime, so an rsync-synced tree built cleanly on
2026-12-16 without a `touch`; `deploy253.sh` itself never touches sources.

## Why the deploy compares build-id, not md5

`cmake --install` rewrites the RPATH with patchelf, so the installed bytes never equal the build artifact.
Comparing md5 once **reported a correct deploy as failed and rolled it back**. The check is: the install log must
contain `-- Installing: <prefix>/bin/worldserver` and both files must share the GNU build-id (`readelf -n`); the
installed sha256 is recorded in `env/dist/bin/worldserver.installed.sha256`. Every failure rolls back and writes
`ROLLBACK: reason: ... (failing step exit code N)` as the first line of the deploy log.

## Trap: an install over an identical binary is a no-op

`cmake -E copy_if_different` skips the copy when the installed binary already equals the fresh build, so a correct
install prints **no** `-- Installing: .../bin/worldserver` line and performs no patchelf RPATH rewrite. The deploy
therefore reported `install never wrote ...` and rolled back a perfectly good install; the rollback then hit a
second trap, because `cp` of the backup over a **running** binary dies with `Text file busy` (`ETXTBSY`) and left
the tree half-rolled-back. Both are fixed: a missing `Installing` line is accepted when the installed build-id
equals the artifact's (the md5 comparison is skipped in that same no-op case, where no RPATH rewrite exists to
explain a difference), and the rollback restores through a temporary file plus `rename`, which replaces the
directory entry while the running process keeps its old inode. Reproduced on 2026-12-16 by a manual
`cmake --install` followed by a `--skip-build` deploy of the same artifact.

## Source files that are not the repository's

The box used to carry scripts the repository never had (`CoABlackrockDepths.cpp`, `AscensionPrimalistTorn.cpp`,
`mod-dungeon-clear`, client art, `.bak`/`.orig` leftovers). They are archived, not deleted, in
`/home/wow/acore/backup/253-only-<ts>/` with a `README-253-only.md` naming each one. Nothing in that directory
is part of the build any more: what runs is the repository at the pinned commit, plus the tracked modules it
builds (including `mod-azzar-faire`, which the box had never compiled before the pin).

## Database drift (the usual cause of a boot crash after a source sync)

A freshly synced binary can abort because the database lags the repository SQL: `[1054] Unknown column '...' in
'field list'`, `[1146] Table '...' doesn't exist`, or `Could not prepare statements of the Character database`.
The box's `updates` table is **not** proof that content is applied: when a commit edits an already-recorded
`data/sql/updates/pending_db_*/` file, the new columns are never applied automatically. Take a `SHOW TABLES`
snapshot and a `mysqldump` first, apply the repository SQL verbatim, and drop what a failed round created.

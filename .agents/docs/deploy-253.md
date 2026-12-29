# 253 test box: sync to a commit, build, install, restart

Applies to `/home/wow/acore` on the 253 box (`ssh wow@10.10.10.253`). The box has **no outbound network**, so
GitHub is unreachable and code arrives as a **git bundle** over `scp`.

Since 2026-12-16 `/home/wow/acore/src` **is a real git checkout** and its HEAD is what runs, so "which code is on
the 253 box" is answerable from the machine itself:

```bash
cat /home/wow/acore/env/dist/bin/.build-info      # heads, build-id, dirty files, binary hashes
bash deploy253.sh --status                        # build-id in place vs build tree, ports, sessions, lock
```

Two kinds of source live on the box, and both must come from this repository before a test run (the bot modules
are described in [bot-modules](../../docs/coa/bot-modules.md)):

| path | what the box holds | how it is synced |
| --- | --- | --- |
| `/home/wow/acore/src` | a real git checkout on `main`, commit = what is built | git bundle over `scp` |
| `/home/wow/acore/src/modules/mod-playerbots` | a plain source tree (no `.git`) | `git archive` of `coa` from the module repository |
| `/home/wow/acore/src/modules/mod-dungeon-clear` | a plain source tree (no `.git`) | `git archive` of `coa` from the module repository |

The checkout has **no remote**: the box cannot reach the network, so commits travel as bundles. The module
trees are not checkouts either; their history only exists in the module repositories on the workstation, and
`tools/sync253.sh` replaces each tree wholesale from its repository. A test therefore only counts as "based on
the repository" when the checkout is at the intended commit **and** both module trees were refreshed in the same
run.

`mod-coa-playerbots` was removed on 2026-12-21; its checkout is archived off the box, not deleted. The box must
build with `-DMODULES=static` so the playerbots sources are linked in; the `mod-playerbots` database
(`acore_playerbots`) and `etc/modules/playerbots.conf` must exist before the world boots with bots.

`modules/` holds separate repositories: the main repository's `.gitignore` ignores `/modules/*` except a tracked
set, so a main-repository commit never carries module changes. Pin both or the box lies about half of itself.

## The sync flow: `tools/sync253.sh`

One command from this checkout does the whole migration, and it refuses to run when the box holds work the
repository does not:

```bash
tools/sync253.sh             # sources only: bundle → checkout, module trees replaced
tools/sync253.sh --deploy    # then build → install → restart → stability watch → evidence card
```

What it does, in order:

1. reads the box HEAD and aborts unless that commit exists here **and** is an ancestor of the local commit;
2. saves the box work tree (`git diff`, changed-file tarball, `data/sql` tarball) into `/home/wow/acore/backups`,
   then stashes the local changes;
3. ships a `git bundle` of the local branch, fetches it in the checkout, force-checks out `main` at that commit;
4. re-materialises `data/sql` from the synced commit (see the sparse-checkout trap below);
5. replaces every module tree that is its own repository here with a fresh `git archive` of its HEAD, moving the
   old tree into `/home/wow/acore/backups/old-modules-<utc>/`;
6. with `--deploy`, starts `deploy253.sh` inside the synced tree.

The manual equivalent, when the script cannot be used:

```bash
git bundle create main.bundle main --not <box-head>
scp main.bundle wow@10.10.10.253:/tmp/
# box
git -C /home/wow/acore/src fetch /tmp/main.bundle main
git -C /home/wow/acore/src checkout -f -B main FETCH_HEAD
git -C /home/wow/acore/src archive HEAD data/sql | tar -x -C /home/wow/acore/src   # sparse checkout trap
```

`git bundle` refuses a **shallow** clone (`did not send all necessary objects`): run
`git fetch --unshallow <remote>` once in the module repository before bundling it.

After a sync, `git -C /home/wow/acore/src status --porcelain` must be empty and the module trees must carry the
expected commits; then:

```bash
bash deploy253.sh            # build → install → restart → stability watch → evidence card
bash deploy253.sh --status   # build-id in place, ports, sessions, lock holder
```

A deploy that changes no source can pass `--skip-build`: it still installs, rewrites `.build-info`, restarts and
watches for 75 s.

## Trap: `reset --hard` deletes `data/sql`

`data/sql` is kept out of the work tree with a sparse checkout (`/*`, `!/data/sql/`). That makes a hard reset
destructive in a way that leaves no trace in `git status`:

- `git reset --hard <sha>` re-materialises the index and **deletes the entire sparse-excluded `data/sql` tree**
  (11,911 files at 2026-12-29). `git status` stays empty afterwards, so nothing warns you.
- `tools/sync253.sh` handles it: it archives `data/sql` into the backup directory first and then restores that
  tree from the synced commit, so the database updater reads repository SQL. This happened for real on
  2026-12-29 (the 2026-12-16 copy survives in `/home/wow/backup/`); after that the box runs the repository SQL,
  not a hand-copied tree.
- By hand, restore with `git -C /home/wow/acore/src archive HEAD data/sql | tar -x -C /home/wow/acore/src`.
- `backup/src.bak-<ts>/data/sql` and `backup/data-sql-<ts>.tar.gz` still carry the 2026-12-16 box tree if an old
  file has to be compared.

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

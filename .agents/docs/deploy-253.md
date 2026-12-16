# 253 test box deploy (build → install → restart)

Applies to `/home/wow/acore` on the 253 test box (`ssh wow@10.10.10.253`). That machine is **not a git
checkout** (no `.git` under `/home/wow`) and has **no outbound network**, so code only arrives by human transfer.
There is no CI, no cron and no service unit: `tools/deploy253.sh` (installed on the box as
`/home/wow/acore/deploy253.sh`) is the single explicit entry point.

## Usage

| Command | Effect |
| --- | --- |
| `bash deploy253.sh` | build → verify artifact → back up the current binary → install → verify install → stop/restart → 75 s stability watch → evidence card |
| `bash deploy253.sh --status` | read-only: installed build-id, whether it matches the build tree, ports, tmux sessions, lock holder |
| `bash deploy253.sh --dry-run` | print the plan, change nothing |
| `bash deploy253.sh --skip-build` | skip the build, only install → restart → watch (use when sources did not change) |
| `bash deploy253.sh --rollback <bak>` | restore one of `env/dist/bin/worldserver.bak-*` |

One exclusive advisory lock (`/home/wow/acore/.deploy253.lock`, `flock`, non-blocking): a second deploy exits 3
immediately and prints the holder's pid.

## Why step 5 compares build-id, not md5

`cmake --install` rewrites the RPATH with patchelf (`-- Set non-toolchain portion of runtime path of "<bin>" to
"<lib>"`), so the installed bytes never equal the build artifact. Verifying `md5(installed) == md5(artifact)` once
**reported a correct deploy as failed and rolled it back**. The check is now: the install log must contain
`-- Installing: <prefix>/bin/worldserver` **and** the two files must share the GNU build-id (`readelf -n`). A
differing md5 is accepted when the patchelf rewrite is visible in the log, and the installed sha256 is recorded in
`env/dist/bin/worldserver.installed.sha256`. Every failure rolls back and writes `ROLLBACK: reason: ... (failing
step exit code N)` as the first line of the deploy log — read that line first when diagnosing.

## Source sync (overlay, never delete)

1. `tar czf backups/src-align-<ts>.tar.gz` the box's `src/` and modules first.
2. Package the local `src/` plus the modules **present on both sides**; exclude modules the box does not build
   (`mod-azzar-faire`) so the build target set does not change.
3. Unpack over the tree, then compare sha256 per file: expect `DIFF=0` and `localOnly=0`, with the remainder being
   the 253-only items listed below.

## Pitfall: unpacking a tar moves mtimes and breaks the clang PCH

`tar` restores files with their old mtimes and clang refuses the precompiled header: `file
'.../src/common/Define.h' has been modified since the precompiled header '.../cmake_pch.hxx.pch' was built: mtime
changed`. make believes the PCH is still fresh, clang disagrees, and the whole build fails. Fix: `touch` the tree
after unpacking and re-run `cmake -S src -B build -DCMAKE_BUILD_TYPE=RelWithDebInfo`. **The script's build step does
not touch anything**, so do this by hand before deploying a freshly synced tree.

## The two 253-only sources (why the build is not reproducible)

Neither exists in this repository, so "the 253 binary" is never byte-identical to "the repository at HEAD":

- `src/server/coa/CoABlackrockDepths.cpp` — 253-only script (no `.bak` suffix, picked up by the glob).
- `modules/mod-dungeon-clear/` — 253-only module (plus `mod-ethereal-bazaar` client art and several `.bak`/`.orig`
  files that do not compile).

Check these first when a behaviour differs between the box and a fresh checkout.

## Database drift (the usual cause of a boot crash after a source sync)

A freshly synced binary can abort because the database lags the repository SQL: `[1054] Unknown column '...' in
'field list'`, `[1146] Table '...' doesn't exist`, or a `Could not prepare statements of the Character database`
error during startup. The box's `updates` table is **not** proof that content is applied: when an upstream commit
edits an already-recorded `data/sql/updates/pending_db_*/` file, the new columns and tables are never applied
automatically. To repair, take a `SHOW TABLES` snapshot and a `mysqldump` backup first, apply the repository SQL
verbatim, and drop whatever the round created if it fails.
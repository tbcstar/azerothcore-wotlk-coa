# Upstream overlays

Rules for any change that replaces or patches something upstream ships: client `patch-*`/MPQ/DBC packages,
server `Data/dbc` overlays, `data/sql` rows, config templates and module confs. Every overlay must be reproducible,
because upstream can ship again at any time.

## Requirements

1. **Ship only what changes.** An overlay contains only the members/rows we need. Never replace an upstream
   package, table or file wholesale to carry one edit.
2. **Manifest every member and row.** Record the source (upstream package, table, rows) and sha256 per member/row.
   A full-table DBC overlay also records generation date, source version, source file sha256 and where the next
   upgrade reads it from.
3. **Provide the rebuild script.** One command that re-derives the overlay from current state versus upstream and
   our own changes, diffing by ID or member. Rerun it after every upstream update; its output is the list of what
   the update clobbered.
4. **Never modify upstream artifacts.** Upstream packages, tables and files stay unchanged. Deliver through a
   higher-priority overlay: a client `patch-*` name that sorts after the upstream one, `Data/dbc_races/` on the
   server, or `data/sql/updates/pending_db_*`.
5. **Rollback means deletion.** Delete the overlay package or directory, or revert its SQL. Never roll back by
   copying an older file over the current one.

## Lessons from incidents

- Diff the member count and total size before swapping an upstream package. A 675 B single-member shell replaced
  a 346 MB `patch-T` and dropped 276 exclusive files, including 42 `CoA_Race_*.blp` race icons.
- Database hotfixes override file overlays: `LoadFromDB` merges after the file load, so a stale hotfix row silently
  wins. Align or clean the DB rows in the same change, or the overlay swap does nothing.
- A config key defined in both a module conf and a core conf drifts with load order. Keep exactly one definition.
- Rebasing onto an upstream base proves additions, not retention. `ids == upstream ∪ ours` passes while rows that
  only the shipped overlay carried disappear: a 12-18 rebase silently dropped 555 CoA appearance rows
  (`VanityCollection.dbc` ids `9584000`–`9593370`, names like 黑色恶念 / 虚掠幼龙) that the live client already
  served. Diff the ID sets in both directions against the package actually deployed, and compare the CJK character
  count per table as a cheap second guard.

## When upstream ships a client package

Run this for every new upstream `patch-*` (client `Data`) before the overlay is promoted. The overlay hides
whichever members it carries, so an unnoticed upstream change inside one of them is lost content, not a cosmetic
difference.

1. **Fingerprint first.** Record size, member count and sha256 of the new package and of the copy the overlay was
   built against. Equal sha256 means nothing to merge; equal size does not.
2. **Overlap by name hash.** Probe the overlay's hash table with every upstream member name (same hashing as the
   client: bucket `hash(name, 0) & (hash_count - 1)`, match on `hash(name, 1)` and `hash(name, 2)`). The hits are the
   members upstream owns that the overlay shadows; zero hits means the package cannot collide.
3. **Rows by ID, not by offset, in both directions.** For each overlapping DBC compare records by their ID column
   and skip fields that hold string offsets. Upstream-only IDs are new rows to carry over; changed string fields are
   upstream fixes to adopt unless the field is one of our translations. IDs present only in the overlay's previous
   build are equally real content: keep them unless upstream proves them dead, and never let a stale staging tree
   decide the answer.
4. **Merge, repack, verify, record.** Rebuild the overlay from the staged tree, compare every member byte-for-byte
   against that tree, deploy behind a dated backup, and note in the delivery which tables gained rows and which
   strings changed.

## Every delivery carries

A reconciliation table (total / already matching / modified / still missing), the rebuild script, the manifest and
the rollback step.

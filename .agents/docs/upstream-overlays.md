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

## Every delivery carries

A reconciliation table (total / already matching / modified / still missing), the rebuild script, the manifest and
the rollback step.

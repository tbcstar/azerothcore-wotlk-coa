# CoA Custom races

Helpers for the extra playable races of the CoA Custom package.

## Which tool for which job

- Races the package added before its `1_world.sql` snapshot (12, 13, 14, 20, 29) already have
  their rows in the overlay tables: `export_race_sql.py` is enough.
- Every later race (47 and up) is added by *cloning* another race in a later patch file, and
  its start is moved by the `*_race_starts_*.sql` patches. Use `export_race_batch.py`, which
  replays the package SQL in `apply.sh` order.

Both write into `data/sql/custom/` (gitignored: the rows are package data, not schema).

## export_race_batch.py

```sh
python -B apps/coa-custom-races/export_race_batch.py \
    --package-sql "<package>/files/sql" \
    --races 13,48,49,59,62,63 --batch p2 \
    --char-base-info <client>/CharBaseInfo.dbc \
    --manifest apps/coa-custom-races/batches/p2.json \
    --out data/sql/custom/coa_custom_races/p2_races.sql
```

- Seeds the five race tables from `data/sql/base/db_world/`, then replays every package
  statement that touches them: `<table>_add/_del` overlay rows, `DELETE ... WHERE race IN (...)`,
  `INSERT ... SELECT <race>, ... FROM <table> WHERE race = <donor>` clones and
  `SELECT DISTINCT class, <race>` class grants.
- Expects the overlay's own column order: `ascension_custom_class_race` is `(class, race)`, every
  other table starts with its race column.
- `START_TEMPLATES` holds the final starting-zone mapping of `6_race_starts_1.4.sql` and
  `12_race_starts_1.8.2.sql` (the later file wins: Lightforged Draenei 62 goes to the Draenei
  start, Nightborne 63 and Horde Darkfallen 81 to the Blood Elf start).
- `--char-base-info` fills the classes the client offers but the cloned data misses, so a class
  the creation screen shows cannot fail with a missing start row. Positions come from the start
  template, action bars and starting items from a stock race that plays the class.
- `--manifest` compares the result with the batch's `expected_rows` and `expected_race_rows`
  (a row count per selected race, so a change to the race column cannot hide behind the same
  total); it exits non-zero on a mismatch, `--manifest-out` writes that file after a run.
- The race-mask tables (`playercreateinfo_skills`, `playercreateinfo_spell_custom`) are reported
  and skipped: under the alias mask a bit is shared by several race ids.

## test_export_sql.py

```sh
python -B apps/coa-custom-races/test_export_sql.py
```

Regression checks for all three exporters, run on small synthetic package dumps: no `USE`, no
empty `IN ()`, no `;` inside a VALUES list, `ascension_custom_class_race` written as
`(class, race)`, the DELETE statements covering exactly the inserted races,
`playercreateinfo_skills` written with `INSERT IGNORE`, and the same input producing the same
bytes under two `PYTHONHASHSEED` values (the header lists the skipped race-mask rows, whose
order must not depend on a set's iteration order).

## scan_package_sql.py

Lists, per package file in apply order, the statements that touch the race tables for selected
race ids. Use it when a race's data has to be traced by hand:

```sh
python -B apps/coa-custom-races/scan_package_sql.py \
    --package-sql "<package>/files/sql" --races 13,48,49,59,62,63 --out out/statements.json
```

## Batches

`apps/coa-custom-races/batches/` pins each batch: the race ids, the start templates, the row
counts a correct run produces and the race-selection icon each race needs.

## export_race_sql.py

The CoA Custom world data ships as an Ascension overlay: the dump contains
`<table>_add` rows (inserted on top of the base table) and `<table>_del` rows (removed from
it), while this server reads only the plain tables. The script reads the overlay rows that
belong to the selected races and writes a self-contained, idempotent SQL file.

```sh
python -B apps/coa-custom-races/export_race_sql.py \
    --dump "<package>/files/sql/1_world.sql" \
    --races 14,12,20,29 --start-template 14=4 \
    --manifest apps/coa-custom-races/batches/p1.json \
    --out data/sql/custom/coa_custom_races/p1_races.sql
```

- Race-keyed tables (`playercreateinfo`, `playercreateinfo_action`,
  `playercreateinfo_item`, `player_race_stats`, `ascension_custom_class_race`) are copied
  whole for each selected race.
- `ascension_custom_class_race` is `(class, race)` and holds the 21 CoA custom classes
  (12-32) per selected race, so a race has 21 rows, not 4. The `DELETE` statements cover
  every race the file inserts (derived from the emitted rows), so applying it twice is a
  no-op and a stock race is never touched.
- `--manifest` checks `expected_rows` and `expected_race_rows` (rows per selected race) and
  exits non-zero on a mismatch; `--manifest-out` writes such a file after a run.
- Race-mask tables (`playercreateinfo_skills`, `playercreateinfo_spell_custom`) are skipped
  by default. Under the CoA Custom alias mask `1 << ((race - 1) & 31)` a bit is shared by
  several race ids (race 12 shares with 44, 76 and 108), so an overlay row cannot be
  attributed to one race. `--include-mask-rows` opts in when the alias share is intended;
  the emitted `DELETE` then removes the narrowed masks first.
- Only race ids 1..32 are accepted. Above 32 the mask bit does not identify one race.
- `--start-template RACE=TEMPLATE` adds an `UPDATE ... JOIN` that copies the starting
  position of `TEMPLATE` for the classes it supports, which is what the package's own
  `12_race_starts_1.8.2.sql` does. Classes the template race cannot play keep the overlay
  start.

The generated file is written under `data/sql/custom/` because it contains package data,
not schema; that directory is gitignored.

## export_racial_sql.py

Racials for the added races are not granted by `playercreateinfo_spell_custom`: the
author's `src/server/shared/CoaCustomRacials.h` maps each race to its racial spell ids and
`src/server/coa/EsteriaRacials/CoaRacialSync.cpp` learns them at login. The spells
themselves live in the world `spell_dbc` table and ship as SQL tuple rows in the package.

```sh
python -B apps/coa-custom-races/export_racial_sql.py \
    --package-sql "<package>/files/sql" \
    --races 14,12,20,29 \
    --out data/sql/custom/coa_custom_races/p1_racial.sql
```

The output deletes and reinserts the `spell_dbc` rows of the selected races, adds the
package's every-race weapon skill rows (`raceMask = 0`) and the language/racial skill lines
of the selected races. The package rows for those skill lines are keyed by the alias race
mask and can belong to another race sharing the bit (race 20's bit also carries Draenei
rows), so the script writes the race-correct minimum set from `RACE_SKILLS` instead.

The file is schema-agnostic: it has no `USE`, so apply it to the database you are connected
to. It is safe to apply twice:

- the `raceMask = 0` rows already exist in the world database (the package's
  `8_weapon_skills_all_races_1.7.1.sql` writes them), so `playercreateinfo_skills` is written
  with `INSERT IGNORE`;
- the `DELETE` for `playercreateinfo_skills` covers only the masks the selected races write,
  and is omitted entirely when a race has no skill line of its own (an empty `IN ()` is a
  syntax error);
- a `spell_dbc` tuple ends at its closing parenthesis, so the statement terminator of the
  package file cannot leak into the generated VALUES list.

`--allow-missing` writes the file for the races that do have a `CoaCustomRacials.h` entry
and lists the others (race 105's racials are not in that header, see
`docs/coa/custom-races.md`).

Race 55 (eredar) is outside both this tool and the package: `--races` only accepts the
package's 1-32 range and the dump has no 55 rows at all, so its starting data is written by
hand in
`data/sql/updates/pending_db_world/zzzz_rev_20261214_01_coa_races_9_19_55_and_pandaren_team_fix.sql`.
Re-running the exporter never touches that race; for races 9 and 19 the same pending file
holds the exporter rows unchanged (verified by re-export).

Apply the generated SQL with a utf8mb4 client connection, otherwise the localized spell
names fail with `ERROR 1366`:

```sh
mysql --default-character-set=utf8mb4 -h <host> -u <user> < <file>
```

Two Zandalari racials (`110560 Regeneratin'`, `110563 Embrace of the Loa`) need spell
scripts that live in the author's `race_racials.cpp`; that file depends on the
`race_racials_generated.h` header the package does not ship, so the spells are learned but
their scripted behaviour is not ported yet.

## race_collision_audit.py

Checks the collision box of every playable custom race in the client DBCs. The race list comes
from the `batches/p*.json` manifests; each race is followed through
`ChrRaces.model_m/model_f -> CreatureDisplayInfo.ModelId -> CreatureModelData.CollisionWidth/CollisionHeight`,
and both values must fall inside `0.417-0.867` (width) and `1.8-2.541` (height). With
`--server-cmd-dbc` the server's `CreatureModelData.dbc` width, height and scale are compared
against the client too (absolute tolerance `1e-4`). The tool is read-only, uses only the Python
standard library and needs extracted DBC files, never a running client or server.

```sh
python -B apps/coa-custom-races/race_collision_audit.py \
    --client-dbc <extracted-client-DBFilesClient-dir> \
    [--server-cmd-dbc <worldserver-DataDir>/dbc/CreatureModelData.dbc] \
    [--json] [--strict-warnings]
```

- Report (also the `--json` payload): `schema=1`, `ok` (no error finding), `racesChecked`,
  `modelsChecked` (distinct models reached), `findings`, `knownExceptions` (currently `[74]`),
  `preexistingExceptions` and `serverDrift`. `preexistingExceptions` lists the
  `"<modelId>:<field>"` keys downgraded by `KNOWN_PREEXISTING_OUT_OF_RANGE`; `serverDrift` lists
  the `"<modelId>:<field>"` keys downgraded by `KNOWN_SERVER_DRIFT`. Both lists are empty on a
  clean run and only contain findings that were actually seen. Every finding carries `severity`,
  `kind`, `raceId`, `gender`, `displayId`, `modelId`, `field`, `value`, `expectedRange` and
  `message`.
- `kind`: `out_of_range` (width/height outside `RANGES`), `missing_chain` (missing race row,
  zero/missing display id, display row, model id or model row; `field=link`), and
  `server_mismatch` (`CollisionWidth`, `CollisionHeight` or `ModelScale`; `expectedRange` is
  `null` and the server value is in `serverValue`; a server row missing entirely reports
  `field=link`).
- Exit codes: `0` no error (known warnings allowed), `1` any error - or any warning with
  `--strict-warnings` - and `2` argument / IO / malformed-WDBC problem.
- Known exception: race 74 (狐人) still has out-of-range collision values. Its `out_of_range`
  findings are downgraded to `warning` (message prefixed `known exception:`) and are never
  dropped; `--strict-warnings` turns them into exit code `1`.
 - Two data-derived allowlists complement that race-level exception. They are a deliberate
  deviation from the original rule that only `KNOWN_EXCEPTION_RACES = {74}` is a configured
  exception: the current 20-race data contains pre-existing short-race heights outside the
  generic humanoid range, and the 253 server DBC is a different vintage with unrelated drift.
  Both tables hard-code model ids and relax only an exact baseline value:
  - `KNOWN_PREEXISTING_OUT_OF_RANGE` maps `(modelId, field)` to the exact legacy height of the
    short races (48, 66, 67, 68, 69, 105). Only that model, field and value (tolerance `1e-4`)
    is downgraded to `warning` (message prefixed `known pre-existing exception:`) and recorded
    in `preexistingExceptions`; another value on the same model, or another out-of-range field
    of that model, stays an `error`.
  - `KNOWN_SERVER_DRIFT` maps `(modelId, field)` to the exact `(client, server)` value pair of
    known drift (Highmountain scale rows, Vulpera width). Only that exact pair is downgraded to
    `warning` (message prefixed `known pre-existing drift:`) and recorded in `serverDrift`; any
    other value, or a different model, stays an `error`. The Zandalari models 112882/112883 are
    deliberately absent, so an unfixed server still fails.
  The race -> display -> model chain itself is always resolved from the DBCs; only these two
  allowlist tables hard-code model ids, and each entry only downgrades findings, never drops
  them.
- Text output prints one line per finding (severity, race, gender, display, model, field/value)
  followed by a one-line summary.

The regression test builds synthetic WDBC tables in memory and needs no game files:

```sh
python -B apps/coa-custom-races/test_race_collision_audit.py
```

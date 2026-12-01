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
- `--manifest` compares the result with the batch's `expected_rows` (exit code 1 on a mismatch);
  `--manifest-out` writes that file after a run.
- The race-mask tables (`playercreateinfo_skills`, `playercreateinfo_spell_custom`) are reported
  and skipped: under the alias mask a bit is shared by several race ids.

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
    --out data/sql/custom/coa_custom_races/p1_races.sql
```

- Race-keyed tables (`playercreateinfo`, `playercreateinfo_action`,
  `playercreateinfo_item`, `player_race_stats`, `ascension_custom_class_race`) are copied
  whole for each selected race.
- Race-mask tables (`playercreateinfo_skills`, `playercreateinfo_spell_custom`) are skipped
  by default. Under the CoA Custom alias mask `1 << ((race - 1) & 31)` a bit is shared by
  several race ids (race 12 shares with 44, 76 and 108), so an overlay row cannot be
  attributed to one race. `--include-mask-rows` opts in when the alias share is intended.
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

Apply the generated SQL with a utf8mb4 client connection, otherwise the localized spell
names fail with `ERROR 1366`:

```sh
mysql --default-character-set=utf8mb4 -h <host> -u <user> < <file>
```

Two Zandalari racials (`110560 Regeneratin'`, `110563 Embrace of the Loa`) need spell
scripts that live in the author's `race_racials.cpp`; that file depends on the
`race_racials_generated.h` header the package does not ship, so the spells are learned but
their scripted behaviour is not ported yet.

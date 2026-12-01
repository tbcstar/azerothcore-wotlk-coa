#!/usr/bin/env python3
"""Export CoA Custom race rows for selected race ids as plain server SQL.

The CoA Custom package ships its world data as an Ascension-style overlay: the dump
contains ``<table>_add`` rows (inserted on top of the base table) and ``<table>_del``
rows (removed from it). This server uses the plain tables only, so this tool reads the
overlay rows that belong to the selected races and writes a self-contained, idempotent
SQL file for them.

Rows are matched two ways:

* race-keyed tables (``playercreateinfo``, ``playercreateinfo_action``,
  ``playercreateinfo_item``, ``player_race_stats``, ``ascension_custom_class_race``):
  the first column is the race id.
* race-mask tables (``playercreateinfo_skills``, ``playercreateinfo_spell_custom``):
  the first column is a 32-bit race mask built as ``1 << (race - 1)``. Rows that cover
  any selected race are re-emitted with the mask narrowed to the selected races, so the
  stock races that share those rows are left untouched. A row whose spell or skill is
  removed by a ``_del`` row with an overlapping mask is skipped.

Only race ids 1..32 are unambiguous under the CoA Custom alias mask; the tool refuses
ids above 32 because there the mask bit no longer identifies one race.

Example:

    python -B apps/coa-custom-races/export_race_sql.py \
        --dump "D:/DSH-source/CoA Custom Races/CoA-Custom-V2.0.6-Server/CoA-Custom/files/sql/1_world.sql" \
        --races 14,12,20,29 --start-template 14=4 \
        --out data/sql/custom/coa_custom_races/p1_races.sql
"""

from __future__ import annotations

import argparse
import datetime
import json
import re
import sys
from pathlib import Path

# table -> columns of the plain table, in the order used by the dump
TABLES = {
    "playercreateinfo": ("race", "class", "map", "zone", "position_x", "position_y", "position_z", "orientation"),
    "playercreateinfo_action": ("race", "class", "button", "action", "type"),
    "playercreateinfo_item": ("race", "class", "itemid", "amount", "Note"),
    "player_race_stats": ("Race", "Strength", "Agility", "Stamina", "Intellect", "Spirit"),
    # The package's own 1_world.sql declares ascension_custom_class_race as (class, race);
    # every other race table here starts with its race column.
    "ascension_custom_class_race": ("class", "race"),
    "playercreateinfo_skills": ("raceMask", "classMask", "skill", "rank", "comment"),
    "playercreateinfo_spell_custom": ("racemask", "classmask", "Spell", "Note"),
}

RACE_KEYED = {
    "playercreateinfo",
    "playercreateinfo_action",
    "playercreateinfo_item",
    "player_race_stats",
    "ascension_custom_class_race",
}
MASK_KEYED = {"playercreateinfo_skills", "playercreateinfo_spell_custom"}

# Index of the race column: ascension_custom_class_race stores (class, race).
RACE_COLUMN = {"ascension_custom_class_race": 1}

INSERT_RE = re.compile(r"INSERT\s+INTO\s+`?(\w+)`?\s+VALUES\s*", re.IGNORECASE)


def split_tuples(statement: str):
    """Yield the raw text of each ``(...)`` tuple in a VALUES list."""
    depth = 0
    start = None
    in_string = False
    i = 0
    while i < len(statement):
        ch = statement[i]
        if in_string:
            if ch == "\\":
                i += 2
                continue
            if ch == "'":
                if i + 1 < len(statement) and statement[i + 1] == "'":
                    i += 2
                    continue
                in_string = False
        elif ch == "'":
            in_string = True
        elif ch == "(":
            if depth == 0:
                start = i + 1
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0 and start is not None:
                yield statement[start:i]
                start = None
        i += 1


def split_values(tuple_text: str):
    """Split one tuple body on top-level commas, respecting strings and nested parens."""
    values = []
    buf = []
    depth = 0
    in_string = False
    i = 0
    while i < len(tuple_text):
        ch = tuple_text[i]
        if in_string:
            buf.append(ch)
            if ch == "\\" and i + 1 < len(tuple_text):
                buf.append(tuple_text[i + 1])
                i += 2
                continue
            if ch == "'":
                if i + 1 < len(tuple_text) and tuple_text[i + 1] == "'":
                    buf.append(tuple_text[i + 1])
                    i += 2
                    continue
                in_string = False
        elif ch == "'":
            in_string = True
            buf.append(ch)
        elif ch == "(":
            depth += 1
            buf.append(ch)
        elif ch == ")":
            depth -= 1
            buf.append(ch)
        elif ch == "," and depth == 0:
            values.append("".join(buf).strip())
            buf = []
        else:
            buf.append(ch)
        i += 1
    if buf:
        values.append("".join(buf).strip())
    return values


def as_int(value: str):
    value = value.strip()
    if value.upper() == "NULL":
        return None
    try:
        return int(value)
    except ValueError:
        return None


def parse_dump(path: Path):
    """Return {table: {"add": [row, ...], "del": [row, ...]}} for the tables we care about."""
    data = {table: {"add": [], "del": []} for table in TABLES}
    text = path.read_text(encoding="utf-8", errors="replace")
    # The dump writes one statement per line ending in ';'. Split on ';\n' but keep the
    # statement text; a VALUES list never contains ';' outside strings for these tables.
    for statement in text.split(";\n"):
        match = INSERT_RE.search(statement)
        if not match:
            continue
        table = match.group(1)
        if table.endswith("_add"):
            base, kind = table[:-4], "add"
        elif table.endswith("_del"):
            base, kind = table[:-4], "del"
        else:
            continue
        if base not in TABLES:
            continue
        for tuple_text in split_tuples(statement[match.end():]):
            row = split_values(tuple_text)
            if row:
                data[base][kind].append(row)
    return data


def bit_for(race: int) -> int:
    return 1 << (race - 1)


def sql_value(value: str) -> str:
    return value.strip()


def quote_ident(name: str) -> str:
    return f"`{name}`"


def alias_races(race: int, highest: int = 128):
    """All race ids that share the CoA Custom alias bit with ``race`` (including itself)."""
    bit = (race - 1) % 32
    return [other for other in range(1, highest + 1) if (other - 1) % 32 == bit]


def build_rows(data, races, start_templates, include_mask_rows=False):
    selected = set(races)
    selected_bits = 0
    for race in selected:
        selected_bits |= bit_for(race)

    # Spells/skills removed for a subset of races: (mask, key) where key is spell id or skill id.
    removed_spells = set()
    removed_skills = set()
    for row in data["playercreateinfo_spell_custom"]["del"]:
        if len(row) < 3:
            continue
        mask = as_int(row[0]) or 0
        spell = as_int(row[2])
        if spell is not None and mask & selected_bits:
            removed_spells.add(spell)
    for row in data["playercreateinfo_skills"]["del"]:
        if len(row) < 3:
            continue
        mask = as_int(row[0]) or 0
        skill = as_int(row[2])
        if skill is not None and mask & selected_bits:
            removed_skills.add(skill)

    rows = {}
    # Race-keyed tables: keep the rows whose race column is selected.
    for table in RACE_KEYED:
        index = RACE_COLUMN.get(table, 0)
        kept = []
        for row in data[table]["add"]:
            race = as_int(row[index]) if len(row) > index else None
            if race in selected:
                kept.append(row)
        rows[table] = kept

    # Mask-keyed tables: narrow the mask to the selected races.
    #
    # Under the CoA Custom alias mask, bit (race-1) is shared by every race id with the
    # same bit, so an overlay row cannot be attributed to one race: race 12 (Zandalari)
    # shares its bit with 44, 76 and 108. These rows are therefore opt-in, and the caller
    # must decide whether the alias-shared data is what they want.
    skipped_mask_rows = {}
    skipped_examples = {}
    for table in MASK_KEYED:
        kept = []
        seen = set()
        overlapping = 0
        for row in data[table]["add"]:
            mask = as_int(row[0]) if row else None
            if not mask or not (mask & selected_bits):
                continue
            overlapping += 1
            if not include_mask_rows:
                if table not in skipped_examples:
                    skipped_examples[table] = list(row)
                continue
            narrowed = mask & selected_bits
            key = as_int(row[2]) if len(row) > 2 else None
            if table == "playercreateinfo_spell_custom" and key in removed_spells:
                continue
            if table == "playercreateinfo_skills" and key in removed_skills:
                continue
            new_row = list(row)
            new_row[0] = str(narrowed)
            signature = (narrowed,) + tuple(new_row[1:])
            if signature in seen:
                continue
            seen.add(signature)
            kept.append(new_row)
        if not include_mask_rows and overlapping:
            skipped_mask_rows[table] = overlapping
        rows[table] = kept

    overrides = []
    for race, template in start_templates.items():
        overrides.append((race, template))
    return rows, overrides, skipped_mask_rows, skipped_examples


def race_row_counts(rows, table):
    """Rows per race for one race-keyed table, keyed by the table's race column."""
    index = RACE_COLUMN.get(table, 0)
    counts = {}
    for row in rows.get(table) or []:
        if len(row) <= index:
            continue
        race = as_int(row[index])
        if race is not None:
            counts[race] = counts.get(race, 0) + 1
    return counts


def emit_sql(rows, races, overrides, dump_path, out_path: Path, skipped_mask_rows, skipped_examples):
    stamp = datetime.date.today().isoformat()
    lines = [
        "-- CoA Custom Races: extra playable races from the CoA Custom package.",
        "--",
        f"-- Generated by apps/coa-custom-races/export_race_sql.py on {stamp}.",
        f"-- Source dump: {dump_path}",
        f"-- Races: {', '.join(str(r) for r in races)}",
        "--",
        "-- The dump stores this data as an Ascension overlay (<table>_add / <table>_del).",
        "-- This file writes the same rows into the plain tables this server uses, scoped to",
        "-- the listed races only; the stock races are not touched.",
    ]
    if skipped_mask_rows:
        lines += [
            "--",
            "-- Not included (race-mask tables): under the alias mask a bit is shared by several",
            "-- race ids, so an overlay row cannot be attributed to one race. See the exporter",
            "-- output for the skipped rows and the races that share each bit.",
        ]
        for table, count in skipped_mask_rows.items():
            example = ", ".join(skipped_examples.get(table, []))
            lines.append(f"--   {table}: {count} overlapping row(s), first: {example}")
    lines += [
        "",
        "START TRANSACTION;",
        "",
    ]

    # Delete exactly the races this file inserts: a row that leaked in from another race (the
    # (class, race) table used to be read transposed) would otherwise collide on re-import. The
    # stock races are only affected when the overlay itself carries rows for them.
    touched = set(races)
    for table in RACE_KEYED:
        touched.update(race_row_counts(rows, table))
    for race in sorted(touched):
        lines.append(f"-- race {race}")
        lines.append(f"DELETE FROM `playercreateinfo` WHERE `race` = {race};")
        lines.append(f"DELETE FROM `playercreateinfo_action` WHERE `race` = {race};")
        lines.append(f"DELETE FROM `playercreateinfo_item` WHERE `race` = {race};")
        lines.append(f"DELETE FROM `player_race_stats` WHERE `Race` = {race};")
        lines.append(f"DELETE FROM `ascension_custom_class_race` WHERE `race` = {race};")
    for table in MASK_KEYED:
        masks = sorted({as_int(row[0]) for row in rows.get(table) or []
                        if row and as_int(row[0])})
        if masks:
            lines.append(f"DELETE FROM `{table}` WHERE `raceMask` IN ("
                         + ", ".join(str(mask) for mask in masks) + ");")
    lines.append("")

    for table in ("playercreateinfo", "playercreateinfo_action", "playercreateinfo_item",
                  "player_race_stats", "ascension_custom_class_race",
                  "playercreateinfo_skills", "playercreateinfo_spell_custom"):
        table_rows = rows.get(table) or []
        if not table_rows:
            continue
        columns = TABLES[table]
        lines.append(f"-- {table}: {len(table_rows)} row(s)")
        for row in table_rows:
            if len(row) != len(columns):
                print(f"warning: {table} row has {len(row)} values, expected {len(columns)}: {row}",
                      file=sys.stderr)
                continue
            values = ", ".join(sql_value(value) for value in row)
            lines.append(f"INSERT INTO `{table}` VALUES ({values});")
        lines.append("")

    for race, template in overrides:
        lines.append(f"-- race {race} uses the starting zone of race {template} (CoA Custom 1.8.2)")
        lines.append(
            "UPDATE `playercreateinfo` p "
            "JOIN `playercreateinfo` t ON t.`race` = {template} AND t.`class` = p.`class` "
            "SET p.`map` = t.`map`, p.`zone` = t.`zone`, p.`position_x` = t.`position_x`, "
            "p.`position_y` = t.`position_y`, p.`position_z` = t.`position_z`, "
            "p.`orientation` = t.`orientation` "
            "WHERE p.`race` = {race} AND p.`map` <> 609;".format(template=template, race=race))
        lines.append("")

    lines.append("COMMIT;")
    lines.append("")
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text("\n".join(lines), encoding="utf-8")
    return out_path


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--dump", required=True, type=Path, help="world DB dump with the _add/_del overlay tables")
    parser.add_argument("--races", required=True, help="comma separated race ids, 1..32")
    parser.add_argument("--start-template", default="", help="race=template start zone overrides, e.g. 14=4")
    parser.add_argument("--include-mask-rows", action="store_true",
                        help="also export race-mask rows (skills/racial spells); only safe when the "
                             "alias share with other races is intended")
    parser.add_argument("--batch", default="", help="batch name for the manifest (default: the --out stem)")
    parser.add_argument("--manifest", type=Path,
                        help="batch manifest JSON; expected_rows and expected_race_rows are checked")
    parser.add_argument("--manifest-out", type=Path,
                        help="write a batch manifest JSON with the row counts of this run")
    parser.add_argument("--out", required=True, type=Path, help="output SQL file")
    args = parser.parse_args(argv)

    races = []
    for token in args.races.split(","):
        token = token.strip()
        if not token:
            continue
        race = int(token)
        if not 1 <= race <= 32:
            parser.error(f"race {race}: only 1..32 can be exported unambiguously (alias mask)")
        races.append(race)

    overrides = {}
    for token in args.start_template.split(","):
        token = token.strip()
        if not token:
            continue
        race, template = (int(part) for part in token.split("=", 1))
        if race not in races:
            parser.error(f"--start-template race {race} is not in --races")
        overrides[race] = template

    if not args.dump.is_file():
        parser.error(f"dump not found: {args.dump}")

    data = parse_dump(args.dump)
    rows, override_list, skipped_mask_rows, skipped_examples = build_rows(
        data, races, overrides, args.include_mask_rows)
    out = emit_sql(rows, races, override_list, args.dump, args.out, skipped_mask_rows, skipped_examples)

    print(f"wrote {out}")
    for table in ("playercreateinfo", "playercreateinfo_action", "playercreateinfo_item",
                  "player_race_stats", "ascension_custom_class_race",
                  "playercreateinfo_skills", "playercreateinfo_spell_custom"):
        print(f"  {table}: {len(rows.get(table) or [])}")
    counts = {table: len(rows.get(table) or []) for table in TABLES}
    per_race = {table: race_row_counts(rows, table) for table in RACE_KEYED}
    for race in races:
        sharing = [str(other) for other in alias_races(race) if other != race]
        print(f"  race {race}: alias bit also used by {', '.join(sharing)}")
    for table, by_race in per_race.items():
        own = ", ".join(f"{race}={by_race.get(race, 0)}" for race in races)
        print(f"  {table} rows per race: {own}")
    for table, count in skipped_mask_rows.items():
        print(f"  skipped {count} race-mask row(s) in {table}: {', '.join(skipped_examples[table])}")

    if args.manifest_out:
        # expected_race_rows pins the shape per race (every selected race has the same count in
        # a table) so a change to the race column cannot slip through on the total alone.
        uniform = {}
        for table, by_race in per_race.items():
            values = {by_race.get(race) for race in races}
            if len(values) == 1 and None not in values:
                uniform[table] = values.pop()
        payload = {
            "batch": args.batch or args.out.stem,
            "races": races,
            "start_templates": {str(race): template for race, template in overrides},
            "expected_rows": {table: count for table, count in counts.items() if count},
            "expected_race_rows": uniform,
        }
        args.manifest_out.parent.mkdir(parents=True, exist_ok=True)
        args.manifest_out.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n",
                                     encoding="utf-8")
        print(f"wrote {args.manifest_out}")

    status = 0
    if args.manifest:
        expected = json.loads(args.manifest.read_text(encoding="utf-8"))
        for table, want in (expected.get("expected_rows") or {}).items():
            got = counts.get(table)
            ok = got == want
            print(f"  check {table}: expected {want}, got {got} [{'ok' if ok else 'MISMATCH'}]")
            if not ok:
                status = 1
        for table, want in (expected.get("expected_race_rows") or {}).items():
            by_race = per_race.get(table) or {}
            bad = {race: by_race.get(race, 0) for race in races if by_race.get(race, 0) != want}
            if bad:
                print(f"  check {table} rows per race: expected {want}, got {bad} [MISMATCH]")
                status = 1
            else:
                print(f"  check {table} rows per race: expected {want}, got {want} [ok]")
    return status


if __name__ == "__main__":
    raise SystemExit(main())

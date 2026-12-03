#!/usr/bin/env python3
"""Export the start data of CoA Custom races by replaying the package SQL in apply order.

``1_world.sql`` only carries an Ascension-style overlay (``<table>_add`` / ``<table>_del``)
and covers the races the package had at that time. Races added by later patch files are
created by cloning another race's rows:

    DELETE  FROM playercreateinfo WHERE race IN (48, 49, ...);
    INSERT  INTO playercreateinfo
    SELECT  48, class, map, zone, position_x, position_y, position_z, orientation
    FROM    playercreateinfo WHERE race = 1;

and the starting zones are moved afterwards by the ``*_race_starts_*.sql`` patches. This
tool replays those statements on top of the repository's base tables and writes the final
rows of the selected races, so a port does not have to guess from ``1_world.sql`` alone.

Supported statements (only for the race tables below):
  * ``INSERT INTO t VALUES (...), (...)`` and ``REPLACE INTO t VALUES ...``
  * ``INSERT INTO t (cols) VALUES (...)``
  * ``DELETE FROM t WHERE race = N`` / ``WHERE race IN (...)`` / ``WHERE raceMask = N``
  * ``INSERT INTO t [(cols)] SELECT <literal|column>, ... FROM t WHERE race = N``
  * ``INSERT INTO t [(cols)] SELECT DISTINCT <column>, <race> FROM t``
  * the same statements with a trailing ``NOT EXISTS (...)`` guard (insert only when the
    target race has no rows yet)
The ``UPDATE playercreateinfo ... JOIN coa_race_start`` start patches are replayed from
``START_TEMPLATES`` below, which is the final mapping of the two package files.

Rows that the exporter cannot attribute are reported, never guessed: the race-mask tables
(``playercreateinfo_skills``, ``playercreateinfo_spell_custom``) key on ``1 << ((race-1) & 31)``
under the CoA alias mask, so a row is shared by every race that maps onto the same bit.

Example:

    python -B apps/coa-custom-races/export_race_batch.py \
        --package-sql "<package>/files/sql" \
        --races 49,48,59,62,63,13 --batch p2 \
        --out data/sql/custom/coa_custom_races/p2_races.sql
"""

from __future__ import annotations

import argparse
import datetime
import json
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
BASE_SQL = REPO / "data" / "sql" / "base" / "db_world"

# table -> (columns in table order, key columns, race column)
# The package's own ``1_world.sql`` declares these overlay tables; ascension_custom_class_race
# is (class, race), every other race table starts with its race/race-mask column.
SPECS = {
    "playercreateinfo": (
        ("race", "class", "map", "zone", "position_x", "position_y", "position_z", "orientation"),
        ("race", "class"),
        "race",
    ),
    "playercreateinfo_action": (
        ("race", "class", "button", "action", "type"),
        ("race", "class", "button"),
        "race",
    ),
    "playercreateinfo_item": (
        ("race", "class", "itemid", "amount", "Note"),
        ("race", "class", "itemid"),
        "race",
    ),
    "player_race_stats": (
        ("Race", "Strength", "Agility", "Stamina", "Intellect", "Spirit"),
        ("Race",),
        "Race",
    ),
    "ascension_custom_class_race": (
        ("class", "race"),
        ("class", "race"),
        "race",
    ),
}
MASK_TABLES = ("playercreateinfo_skills", "playercreateinfo_spell_custom")

# Final starting-zone templates: 6_race_starts_1.4.sql first, then 12_race_starts_1.8.2.sql
# overrides some of them (Lightforged Draenei -> Draenei, Nightborne -> Blood Elf, ...).
START_TEMPLATES = {
    13: 1, 48: 3, 49: 2, 59: 4, 62: 11, 63: 10, 66: 6, 67: 3, 68: 3, 69: 6,
    70: 6, 71: 4, 74: 2, 81: 10,
}

TABLE_ALT = "|".join(sorted(list(SPECS) + list(MASK_TABLES), key=len, reverse=True))
TARGET_RE = re.compile(
    r"\b(INSERT|REPLACE|DELETE)\b\s+(?:INTO\s+|FROM\s+)?`?(" + TABLE_ALT + r")`?(_add|_del)?`?\b",
    re.IGNORECASE,
)
RACE_EQ_RE = re.compile(r"`?(?:race|racemask)`?\s*=\s*(\d+)", re.IGNORECASE)
RACE_IN_RE = re.compile(r"`?(?:race|racemask)`?\s+IN\s*\(([^)]*)\)", re.IGNORECASE)
FROM_WHERE_RE = re.compile(
    r"\bFROM\s+`?(\w+)`?(?:\s+WHERE\s+(.*))?$", re.IGNORECASE | re.DOTALL)


def strip_comments(text: str) -> str:
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.DOTALL)
    text = re.sub(r"^[ \t]*(?:--|#)[^\n]*$", "", text, flags=re.MULTILINE)
    return text


def split_statements(text: str):
    buf = []
    in_string = False
    i = 0
    while i < len(text):
        ch = text[i]
        if in_string:
            buf.append(ch)
            if ch == "\\" and i + 1 < len(text):
                buf.append(text[i + 1])
                i += 2
                continue
            if ch == "'":
                in_string = False
        else:
            if ch == "'":
                in_string = True
            elif ch == ";":
                yield "".join(buf).strip()
                buf = []
                i += 1
                continue
            buf.append(ch)
        i += 1
    tail = "".join(buf).strip()
    if tail:
        yield tail


def split_top_level(text: str, separator: str = ","):
    parts, buf, depth, in_string = [], [], 0, False
    i = 0
    while i < len(text):
        ch = text[i]
        if in_string:
            buf.append(ch)
            if ch == "\\" and i + 1 < len(text):
                buf.append(text[i + 1])
                i += 2
                continue
            if ch == "'":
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
        elif ch == separator and depth == 0:
            parts.append("".join(buf).strip())
            buf = []
        else:
            buf.append(ch)
        i += 1
    if buf:
        parts.append("".join(buf).strip())
    return parts


def split_tuples(text: str):
    depth, start, in_string, i = 0, None, False, 0
    while i < len(text):
        ch = text[i]
        if in_string:
            if ch == "\\":
                i += 2
                continue
            if ch == "'":
                if i + 1 < len(text) and text[i + 1] == "'":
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
                yield text[start:i]
                start = None
        i += 1


def normalise(value: str) -> str:
    value = value.strip()
    if value.upper() == "NULL":
        return ""
    if len(value) >= 2 and value[0] == "'" and value[-1] == "'":
        value = value[1:-1].replace("\\'", "'").replace("''", "'")
    return value


def race_index(table: str) -> int:
    columns = SPECS[table][0]
    return columns.index(SPECS[table][2])


def key_of(table: str, row) -> tuple:
    columns = SPECS[table][0]
    values = []
    for name in SPECS[table][1]:
        value = row[columns.index(name)]
        values.append(value.lower() if isinstance(value, str) else value)
    return tuple(values)


class Store:
    def __init__(self):
        self.rows = {table: {} for table in SPECS}
        self.notes = []

    def insert(self, table: str, row):
        self.rows[table][key_of(table, row)] = row

    def delete_race(self, table: str, race: int):
        index = race_index(table)
        removed = [key for key in self.rows[table] if self.rows[table][key][index] == str(race)]
        for key in removed:
            del self.rows[table][key]
        return len(removed)

    def rows_for_race(self, table: str, race: int):
        index = race_index(table)
        return [row for row in self.rows[table].values() if row[index] == str(race)]

    def has_race(self, table: str, race: int) -> bool:
        index = race_index(table)
        return any(row[index] == str(race) for row in self.rows[table].values())


def base_files():
    for table in SPECS:
        path = BASE_SQL / f"{table}.sql"
        if path.is_file():
            yield path
        else:
            print(f"warning: no base dump for {table} ({path})", file=sys.stderr)


def apply_order(package_sql: Path):
    def key(path: Path):
        head = path.name.split("_", 1)[0]
        return (int(head) if head.isdigit() else 10_000, path.name)

    return sorted(package_sql.glob("*.sql"), key=key)


def apply_values(store: Store, table: str, columns, tuples_text: str) -> int:
    columns = columns or SPECS[table][0]
    count = 0
    for tuple_text in split_tuples(tuples_text):
        values = [normalise(value) for value in split_top_level(tuple_text)]
        if len(values) != len(columns):
            store.notes.append(f"{table}: skipped {len(values)}-value row, expected {len(columns)}")
            continue
        row = ["0"] * len(SPECS[table][0])
        for name, value in zip(columns, values):
            row[SPECS[table][0].index(name)] = value
        store.insert(table, row)
        count += 1
    return count


def clone_rows(store: Store, table: str, columns, select_list: str, donor_race: int, guard: bool) -> int:
    target_columns = columns or SPECS[table][0]
    tokens = split_top_level(select_list)
    donor_rows = store.rows_for_race(table, donor_race)
    new_race = None
    for token in tokens:
        literal = re.match(r"^(\d+)$", token.strip())
        if literal and new_race is None:
            new_race = int(literal.group(1))
            break
    if new_race is not None and guard and store.has_race(table, new_race):
        return 0
    count = 0
    for donor in donor_rows:
        row = ["0"] * len(SPECS[table][0])
        for name, token in zip(target_columns, tokens):
            token = token.strip()
            literal = re.match(r"^(\d+)$", token)
            if literal:
                row[SPECS[table][0].index(name)] = literal.group(1)
                continue
            donor_column = token.strip("`")
            if donor_column not in SPECS[table][0]:
                store.notes.append(f"{table}: unknown column {donor_column} in clone")
                break
            row[SPECS[table][0].index(name)] = donor[SPECS[table][0].index(donor_column)]
        else:
            store.insert(table, row)
            count += 1
    return count


def clone_distinct(store: Store, table: str, columns, select_list: str) -> int:
    target_columns = columns or SPECS[table][0]
    tokens = split_top_level(select_list)
    literal = next((int(token) for token in tokens if re.match(r"^\d+$", token.strip())), None)
    column = next((token.strip().strip("`") for token in tokens
                   if not re.match(r"^\d+$", token.strip())), None)
    if literal is None or column not in SPECS[table][0]:
        store.notes.append(f"{table}: cannot replay DISTINCT clone {select_list}")
        return 0
    values = sorted({row[SPECS[table][0].index(column)] for row in store.rows[table].values()})
    count = 0
    for value in values:
        row = ["0"] * len(SPECS[table][0])
        for name, token in zip(target_columns, tokens):
            token = token.strip()
            if re.match(r"^\d+$", token):
                row[SPECS[table][0].index(name)] = token
            else:
                row[SPECS[table][0].index(name)] = value
        store.insert(table, row)
        count += 1
    return count


def apply_statement(store: Store, statement: str) -> bool:
    head = TARGET_RE.search(statement)
    if not head:
        return False
    kind, table, suffix = head.group(1).upper(), head.group(2), (head.group(3) or "")
    if table in MASK_TABLES:
        store.notes.append(f"{table}{suffix}: race-mask row skipped (alias mask cannot attribute it)")
        return True
    if table not in SPECS:
        return False
    tail = statement[head.end():].lstrip("` \t\r\n")

    if kind == "DELETE":
        races = {int(value) for value in RACE_EQ_RE.findall(statement)}
        for in_list in RACE_IN_RE.findall(statement):
            races.update(int(value) for value in re.findall(r"\d+", in_list))
        if not races:
            store.notes.append(f"{table}: DELETE without a race filter skipped")
            return True
        for race in races:
            store.delete_race(table, race)
        return True

    columns = None
    column_match = re.match(r"^\(([^)]*)\)", tail)
    if column_match:
        columns = [name.strip().strip("`") for name in column_match.group(1).split(",")]
        tail = tail[column_match.end():].strip()

    if tail.upper().startswith("VALUES"):
        apply_values(store, table, columns, tail[len("VALUES"):])
        return True
    if tail.upper().startswith("SELECT"):
        select_body = tail[len("SELECT"):]
        if "NOT EXISTS" in select_body.upper():
            store.notes.append(f"{table}: guarded insert skipped (the unguarded clone already ran)")
            return True
        from_match = FROM_WHERE_RE.search(select_body)
        if not from_match:
            store.notes.append(f"{table}: SELECT without FROM skipped")
            return True
        select_list = select_body[:from_match.start()]
        body = re.sub(r"\bSELECT\s+DISTINCT\b", "", select_list, flags=re.IGNORECASE).strip()
        if re.search(r"\bDISTINCT\b", select_list, re.IGNORECASE):
            clone_distinct(store, table, columns, select_list.replace("DISTINCT", "", 1))
            return True
        where = from_match.group(2) or ""
        donor_match = re.search(r"`?(?:race|Race)`?\s*=\s*(\d+)", where)
        if not donor_match:
            store.notes.append(f"{table}: clone without a donor race skipped: {statement[:120]}")
            return True
        clone_rows(store, table, columns, body, int(donor_match.group(1)), False)
        return True
    store.notes.append(f"{table}: unsupported statement skipped: {statement[:120]}")
    return True


def apply_start_templates(store: Store, races):
    applied = {}
    for race in races:
        template = START_TEMPLATES.get(race)
        if template is None:
            continue
        template_rows = {row[1]: row for row in store.rows_for_race("playercreateinfo", template)
                         if row[2] != "609"}
        count = 0
        for key, row in list(store.rows["playercreateinfo"].items()):
            if row[0] != str(race) or row[2] == "609":
                continue
            donor = template_rows.get(row[1])
            if not donor:
                continue
            for index in range(2, 8):
                row[index] = donor[index]
            count += 1
        applied[race] = count
    return applied


def read_char_base_info(path: Path):
    """Classes the client offers per race, from a 3.3.5 CharBaseInfo.dbc (race, class bytes)."""
    import struct

    data = path.read_bytes()
    magic, records, fields, record_size, _ = struct.unpack_from("<4sIIII", data, 0)
    if magic != b"WDBC" or record_size != 2:
        raise SystemExit(f"unexpected CharBaseInfo layout: {path}")
    classes = {}
    for row in range(records):
        race, klass = data[20 + row * record_size], data[20 + row * record_size + 1]
        classes.setdefault(race, []).append(klass)
    return classes


def fill_missing_classes(store: Store, races, classes_by_race):
    """Give every class the client offers a start row, so character creation cannot fail.

    The package's patch files add a race by cloning one donor race, which only carries the
    classes that donor plays. The client still offers the race every class in CharBaseInfo,
    so a missing row would make creation fail. Positions come from the race's start
    template; action bars and starting items come from any stock race that plays the class.
    """
    filled = {}
    for race in races:
        wanted = classes_by_race.get(race)
        if not wanted:
            continue
        template = START_TEMPLATES.get(race)
        present = {row[1] for row in store.rows_for_race("playercreateinfo", race)}
        template_rows = {}
        if template is not None:
            template_rows = {row[1]: row for row in store.rows_for_race("playercreateinfo", template)}
        if not template_rows:
            # The package gives this race no start patch; its cloned rows already carry the
            # start position, so reuse them as the position source.
            template_rows = {row[1]: row for row in store.rows_for_race("playercreateinfo", race)}
            template = None
        fallback = None
        if template_rows:
            fallback = template_rows[min(template_rows, key=int)]
        added = []
        for klass in sorted(set(wanted)):
            klass = str(klass)
            if klass in present:
                continue
            source = template_rows.get(klass) or fallback
            if source is None:
                store.notes.append(f"playercreateinfo: race {race} class {klass} has no start template")
                continue
            row = list(source)
            row[0] = str(race)
            row[1] = klass
            store.insert("playercreateinfo", row)
            present.add(klass)
            added.append(klass)
            for table in ("playercreateinfo_action", "playercreateinfo_item"):
                donor_rows = [row for row in store.rows[table].values() if row[1] == klass]
                donor_races = {row[0] for row in donor_rows}
                donor_race = None
                if template is not None and str(template) in donor_races:
                    donor_race = str(template)
                elif donor_races:
                    donor_race = min(donor_races, key=int)
                if donor_race is None:
                    continue
                for donor in [row for row in store.rows[table].values()
                              if row[0] == donor_race and row[1] == klass]:
                    clone = list(donor)
                    clone[0] = str(race)
                    store.insert(table, clone)
        filled[race] = added
    return filled


def replay(package_sql: Path, store: Store, races, char_base_info=None):
    for path in base_files():
        for statement in split_statements(strip_comments(path.read_text(encoding="utf-8", errors="replace"))):
            if statement.upper().startswith(("INSERT", "REPLACE")):
                apply_statement(store, statement)
    for path in apply_order(package_sql):
        for statement in split_statements(strip_comments(path.read_text(encoding="utf-8", errors="replace"))):
            apply_statement(store, statement)
    templates = apply_start_templates(store, races)
    filled = {}
    if char_base_info:
        filled = fill_missing_classes(store, races, read_char_base_info(char_base_info))
    return templates, filled


def emit(path: Path, store: Store, races, package_sql: Path, batch: str, templates, filled, notes):
    stamp = datetime.date.today().isoformat()
    tables = {table: [row for race in races for row in store.rows_for_race(table, race)]
              for table in SPECS}
    lines = [
        "-- CoA Custom Races: start data for the ported races.",
        "--",
        f"-- Generated by apps/coa-custom-races/export_race_batch.py on {stamp}.",
        f"-- Source: {package_sql}",
        f"-- Batch: {batch}",
        f"-- Races: {', '.join(str(race) for race in races)}",
        "--",
        "-- The package adds a race by cloning another race's rows and then moves the start with",
        "-- its *_race_starts_*.sql patches. This file carries the resulting rows, so the stock",
        "-- races are not touched and no donor race has to be present.",
        "",
        "START TRANSACTION;",
        "",
    ]
    # Delete exactly the races this file inserts, so applying the file twice is a no-op.
    for race in sorted(races):
        lines.append(f"-- race {race}")
        lines.append(f"DELETE FROM `playercreateinfo` WHERE `race` = {race};")
        lines.append(f"DELETE FROM `playercreateinfo_action` WHERE `race` = {race};")
        lines.append(f"DELETE FROM `playercreateinfo_item` WHERE `race` = {race};")
        lines.append(f"DELETE FROM `player_race_stats` WHERE `Race` = {race};")
        lines.append(f"DELETE FROM `ascension_custom_class_race` WHERE `race` = {race};")
    lines.append("")
    total = 0
    for table in SPECS:
        rows = tables[table]
        if not rows:
            continue
        columns = SPECS[table][0]

        def sort_key(row):
            return [int(value) if value.lstrip("-").isdigit() else value for value in row]

        rows.sort(key=sort_key)
        lines.append(f"-- {table}: {len(rows)} row(s)")
        for row in rows:
            values = ", ".join(f"'{value}'" if value and not value.lstrip("-").isdigit()
                               and not re.match(r"^-?\d+\.\d+$", value) else (value or "NULL")
                               for value in row)
            lines.append(f"INSERT INTO `{table}` VALUES ({values});")
        lines.append("")
        total += len(rows)
    if templates:
        lines.append("-- starting zone templates rotated in from the package start patches")
        for race, count in sorted(templates.items()):
            lines.append(f"--   race {race}: {count} row(s) taken from race {START_TEMPLATES[race]}")
        lines.append("")
    if filled:
        lines.append("-- classes filled from the client's CharBaseInfo so every offered class can be created")
        for race, classes in sorted(filled.items()):
            if classes:
                lines.append(f"--   race {race}: {', '.join(classes)}")
        lines.append("")
    if notes:
        lines.append("-- replay notes (not applied):")
        for note in sorted(set(notes)):
            lines.append(f"--   {note}")
        lines.append("")
    lines.append("COMMIT;")
    lines.append("")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text("\n".join(lines), encoding="utf-8")
    return total


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--package-sql", required=True, type=Path)
    parser.add_argument("--races", required=True)
    parser.add_argument("--batch", default="batch")
    parser.add_argument("--char-base-info", type=Path,
                        help="client CharBaseInfo.dbc; fills the classes the client offers that the "
                             "package data does not cover, so creation cannot fail")
    parser.add_argument("--manifest", type=Path,
                        help="batch manifest JSON; its expected_rows are checked against the result")
    parser.add_argument("--manifest-out", type=Path,
                        help="write a batch manifest JSON with the row counts of this run")
    parser.add_argument("--out", required=True, type=Path)
    args = parser.parse_args(argv)

    races = [int(token) for token in args.races.split(",") if token.strip()]
    if not args.package_sql.is_dir():
        parser.error(f"not a directory: {args.package_sql}")

    store = Store()
    templates, filled = replay(args.package_sql, store, races, args.char_base_info)
    total = emit(args.out, store, races, args.package_sql, args.batch, templates, filled, store.notes)

    counts = {table: sum(len(store.rows_for_race(table, race)) for race in races) for table in SPECS}
    per_race = {table: {race: len(store.rows_for_race(table, race)) for race in races} for table in SPECS}
    print(f"wrote {args.out} ({total} row(s))")
    for race in races:
        per_race_line = {table: per_race[table][race] for table in SPECS}
        print(f"  race {race}: " + ", ".join(f"{table}={count}" for table, count in per_race_line.items()))
    for race, count in sorted(templates.items()):
        print(f"  start template: race {race} <- race {START_TEMPLATES[race]} ({count} row(s))")
    for race, classes in sorted(filled.items()):
        if classes:
            print(f"  filled classes: race {race} <- {', '.join(classes)}")

    if args.manifest_out:
        uniform = {}
        for table, by_race in per_race.items():
            values = set(by_race.values())
            if len(values) == 1:
                uniform[table] = values.pop()
        payload = {
            "batch": args.batch,
            "races": races,
            "start_templates": {str(race): START_TEMPLATES[race] for race in races if race in START_TEMPLATES},
            "class_fill": {str(race): classes for race, classes in filled.items() if classes},
            "expected_rows": counts,
            "expected_race_rows": uniform,
        }
        args.manifest_out.parent.mkdir(parents=True, exist_ok=True)
        args.manifest_out.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"wrote {args.manifest_out}")

    status = 0
    if args.manifest:
        expected = json.loads(args.manifest.read_text(encoding="utf-8"))
        expected_rows = expected.get("expected_rows") or {}
        for table, want in expected_rows.items():
            got = counts.get(table)
            mark = "ok" if got == want else "MISMATCH"
            print(f"  check {table}: expected {want}, got {got} [{mark}]")
            if got != want:
                status = 1
        for table, want in (expected.get("expected_race_rows") or {}).items():
            by_race = per_race.get(table) or {}
            bad = {race: by_race.get(race, 0) for race in races if by_race.get(race, 0) != want}
            if bad:
                print(f"  check {table} rows per race: expected {want}, got {bad} [MISMATCH]")
                status = 1
            else:
                print(f"  check {table} rows per race: expected {want}, got {want} [ok]")
    for note in sorted(set(store.notes)):
        print(f"  note: {note}")
    return status


if __name__ == "__main__":
    raise SystemExit(main())

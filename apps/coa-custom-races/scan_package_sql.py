#!/usr/bin/env python3
"""List the CoA Custom package statements that shape race start data for selected races.

The package ships its world data as many patch files that ``apply.sh`` runs in numeric
filename order. Besides the ``<table>_add`` / ``<table>_del`` overlay in ``1_world.sql``,
later files add a race by cloning another race's rows:

    INSERT INTO playercreateinfo SELECT 59,class,map,... FROM playercreateinfo WHERE race=1;

and adjust single races afterwards. This tool reports every statement that touches one of
the race tables for the selected race ids, in apply order, so a port can reproduce the
final row set instead of guessing from ``1_world.sql`` alone.

  python -B apps/coa-custom-races/scan_package_sql.py \
      --package-sql "<package>/files/sql" --races 13,48,49,59,62,63 \
      --out out/race-statements.json
"""

from __future__ import annotations

import argparse
import json
import re
from pathlib import Path

TABLES = (
    "playercreateinfo_skills",
    "playercreateinfo_spell_custom",
    "playercreateinfo_action",
    "playercreateinfo_item",
    "playercreateinfo",
    "player_race_stats",
    "ascension_custom_class_race",
)
TABLE_ALT = "|".join(TABLES)
TARGET_RE = re.compile(
    r"\b(INSERT|REPLACE|DELETE|UPDATE)\b\s+(?:INTO\s+|FROM\s+)?`?(" + TABLE_ALT + r")`?(_add|_del)?\b",
    re.IGNORECASE,
)
WHERE_RACE_RE = re.compile(r"`?(?:race|raceMask|racemask)`?\s*=\s*(\d+)")
SELECT_LITERAL_RE = re.compile(r"\bSELECT\s+(\d+)\s*,", re.IGNORECASE)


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


def apply_order(package_sql: Path):
    """The order apply.sh applies files in: numeric key of the leading ``NN_`` prefix."""
    def key(path: Path):
        head = path.name.split("_", 1)[0]
        return (int(head) if head.isdigit() else 10_000, path.name)

    return sorted(package_sql.glob("*.sql"), key=key)


def describe(statement: str):
    head = TARGET_RE.search(statement)
    if not head:
        return None
    kind, table, suffix = head.group(1).upper(), head.group(2), (head.group(3) or "")
    race_ids = {int(value) for value in WHERE_RACE_RE.findall(statement)}
    literal = SELECT_LITERAL_RE.search(statement)
    if literal and kind in ("INSERT", "REPLACE"):
        race_ids.add(int(literal.group(1)))
    donor = ""
    from_match = re.search(r"\bFROM\s+`?(\w+)`?\s+WHERE\s+`?(?:race|Race)`?\s*=\s*(\d+)",
                           statement, re.IGNORECASE)
    if from_match and kind in ("INSERT", "REPLACE"):
        donor = f"{from_match.group(1)}<-{from_match.group(2)}"
    return {
        "kind": kind + suffix.upper(),
        "table": table + suffix,
        "base_table": table,
        "races": sorted(race_ids),
        "clone_from": donor,
        "sql": " ".join(statement.split())[:240],
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--package-sql", required=True, type=Path)
    parser.add_argument("--races", required=True)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--verbose", action="store_true")
    args = parser.parse_args()

    wanted = {int(token) for token in args.races.split(",") if token.strip()}
    report = []
    for path in apply_order(args.package_sql):
        text = strip_comments(path.read_text(encoding="utf-8", errors="replace"))
        for statement in split_statements(text):
            info = describe(statement)
            if not info or not wanted.intersection(info["races"]):
                continue
            info["file"] = path.name
            report.append(info)
            if args.verbose:
                hit = sorted(wanted.intersection(info["races"]))
                print(f"{path.name}: {info['kind']} {info['table']} races={hit} {info['clone_from']}")

    print(f"{len(report)} statement(s) touch {sorted(wanted)}")
    if args.out:
        args.out.parent.mkdir(parents=True, exist_ok=True)
        args.out.write_text(json.dumps(report, indent=1, ensure_ascii=False), encoding="utf-8")
        print(f"wrote {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

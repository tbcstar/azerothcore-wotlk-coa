#!/usr/bin/env python3
"""Export the racial spells and starting skills for selected CoA Custom races.

Racials for the added races are not granted by playercreateinfo_spell_custom: the author
learns them at login from the generated race table (src/server/shared/CoaCustomRacials.h,
consumed by src/server/coa/EsteriaRacials/CoaRacialSync.cpp). The spells themselves live in
the world `spell_dbc` table and are shipped by the package as SQL tuple rows.

This tool reads the race-to-spell table from the repository header, pulls the matching
spell_dbc rows out of the package SQL, and adds the package's every-race weapon skill rows
and the language/racial skill lines of the selected races. Output is plain, idempotent SQL
for the world database.

Example:

    python -B apps/coa-custom-races/export_racial_sql.py \
        --package-sql "<package>/files/sql" \
        --races 14,12,20,29 \
        --out data/sql/custom/coa_custom_races/p1_racial.sql
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

RACIAL_HEADER = Path(__file__).resolve().parents[2] / "src" / "server" / "shared" / "CoaCustomRacials.h"

# Language and racial skill lines per race (skill id, rank, comment). The package's own rows
# for these races are keyed by the alias race mask, so a bit can carry a donor race's rows
# (race 20's bit also holds Draenei rows); the lines below are the race-correct set.
RACE_SKILLS = {
    12: [(315, "Language: Troll"), (733, "Troll - Racial")],
    14: [(137, "Language: Thalassian"), (756, "Blood Elf - Racial")],
    20: [(98, "Language: Common")],
    29: [(109, "Language: Orcish")],
}

WEAPON_SKILL_SQL = [
    (0, 4, 45, "Bows - hunters, every race (1.7.1)"),
    (0, 4, 46, "Guns - hunters, every race (1.7.1)"),
    (0, 4, 226, "Crossbows - hunters, every race (1.7.1)"),
    (0, 3, 160, "Two-Handed Maces - warrior and paladin, every race (1.7.1)"),
    (0, 1293, 173, "Daggers - warrior, hunter, rogue, warlock, druid, every race (1.7.1)"),
]


def read_racial_table(races):
    text = RACIAL_HEADER.read_text(encoding="utf-8")
    wanted = {}
    for match in re.finditer(r"\{(\d+),\s*\{([^}]*)\}\}", text):
        race = int(match.group(1))
        if race not in races:
            continue
        ids = [int(token) for token in re.findall(r"\d+", match.group(2))]
        wanted[race] = ids
    missing = sorted(race for race in races if race not in wanted)
    return wanted, missing


TUPLE_START_RE = re.compile(r"^\((\d+),")


def tuple_text(line):
    """Return the ``( ... )`` tuple at the start of ``line``, or None.

    The package writes one tuple per line, but the last tuple of an INSERT also carries the
    statement terminator: the text has to stop at the matching closing parenthesis, otherwise
    the ``;`` ends up inside the generated VALUES list (``);,`` in the old output).
    """
    if not line.startswith("("):
        return None
    depth = 0
    in_string = False
    i = 0
    while i < len(line):
        ch = line[i]
        if in_string:
            if ch == "\\":
                i += 2
                continue
            if ch == "'":
                if i + 1 < len(line) and line[i + 1] == "'":
                    i += 2
                    continue
                in_string = False
        elif ch == "'":
            in_string = True
        elif ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
            if depth == 0:
                return line[: i + 1]
        i += 1
    return None


def read_spell_rows(package_sql_dir, spell_ids):
    rows = {}
    for path in sorted(package_sql_dir.glob("*.sql")):
        with path.open(encoding="utf-8", errors="replace") as fh:
            for line in fh:
                match = TUPLE_START_RE.match(line.strip())
                if not match:
                    continue
                spell_id = int(match.group(1))
                if spell_id not in spell_ids or spell_id in rows:
                    continue
                body = tuple_text(line.strip())
                if body:
                    rows[spell_id] = body
    missing = sorted(spell_ids - set(rows))
    return rows, missing


def race_mask(race):
    return 1 << ((race - 1) % 32)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--package-sql", required=True, type=Path, help="directory with the package *.sql files")
    parser.add_argument("--races", required=True, help="comma separated race ids")
    parser.add_argument("--allow-missing", action="store_true",
                        help="write the file for the races that do have a racial entry instead of "
                             "failing; the skipped races are listed in the header and on stdout")
    parser.add_argument("--out", required=True, type=Path, help="output SQL file")
    args = parser.parse_args(argv)

    races = [int(token) for token in args.races.split(",") if token.strip()]
    racals, missing_races = read_racial_table(set(races))
    if missing_races and not args.allow_missing:
        raise SystemExit(f"races without a racial entry in {RACIAL_HEADER.name}: {missing_races}")
    races = [race for race in races if race in racals]
    spell_ids = {spell for ids in racals.values() for spell in ids if spell}
    spell_rows, missing = read_spell_rows(args.package_sql, spell_ids)

    header = [
        "-- CoA Custom Races: racial spells and starting skills for selected races.",
        "--",
        "-- Generated by apps/coa-custom-races/export_racial_sql.py.",
        f"-- Source SQL: {args.package_sql}",
        f"-- Races: {', '.join(str(race) for race in races)}",
    ]
    if missing_races:
        header.append(f"-- Races without a racial entry in {RACIAL_HEADER.name} (skipped): "
                      + ", ".join(str(race) for race in missing_races))
    lines = header + [
        "--",
        "-- The racials themselves are learned at login by CoaRacialSync from",
        "-- src/server/shared/CoaCustomRacials.h; this file only provides the spell_dbc rows",
        "-- and the starting skill lines the characters need before the first login sync.",
        "",
        "START TRANSACTION;",
        "",
    ]

    if spell_rows:
        lines.append("DELETE FROM `spell_dbc` WHERE `ID` IN ("
                     + ", ".join(str(spell_id) for spell_id in sorted(spell_rows)) + ");")
        lines.append("REPLACE INTO `spell_dbc` VALUES")
        entries = [spell_rows[spell_id] for spell_id in sorted(spell_rows)]
        lines.append(",\n".join(entries) + ";")
        lines.append("")
    if missing:
        lines.append("-- no spell_dbc row in the package for: " + ", ".join(str(i) for i in missing))
        lines.append("")

    skill_lines = []
    for race in races:
        for skill, comment in RACE_SKILLS.get(race, []):
            skill_lines.append((race_mask(race), 0, skill, comment))
    skill_lines.extend(WEAPON_SKILL_SQL)
    if skill_lines:
        # The race-mask rows of the selected races are replaced; the raceMask = 0 rows cover
        # every race and already exist in the world database (the package's own
        # 8_weapon_skills_all_races_1.7.1.sql writes them), so the insert must not fail on the
        # (raceMask, classMask, skill) primary key when the file is applied twice.
        masks = sorted({mask for mask, _, _, _ in skill_lines if mask})
        if masks:
            lines.append("DELETE FROM `playercreateinfo_skills` WHERE `raceMask` IN ("
                         + ", ".join(str(mask) for mask in masks) + ");")
        lines.append("INSERT IGNORE INTO `playercreateinfo_skills` "
                     "(`raceMask`, `classMask`, `skill`, `rank`, `comment`) VALUES")
        lines.append(",\n".join(f" ({mask}, {class_mask}, {skill}, 0, '{comment}')"
                                for mask, class_mask, skill, comment in skill_lines) + ";")
        lines.append("")

    lines.append("COMMIT;")
    lines.append("")
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text("\n".join(lines), encoding="utf-8")

    print(f"wrote {args.out}")
    for race in races:
        print(f"  race {race}: {', '.join(str(i) for i in racals[race])}")
    print(f"  spell_dbc rows: {len(spell_rows)}" + (f", missing {missing}" if missing else ""))
    print(f"  skill rows: {len(skill_lines)}")
    if missing_races:
        print(f"  skipped races without a racial entry: {missing_races}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

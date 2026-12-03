#!/usr/bin/env python3
"""Regression checks for the CoA Custom race SQL generators.

The generated files are package data and stay out of the repository (data/sql/custom/ is
gitignored), so these checks use small synthetic package dumps and assert the invariants the
generators have to keep:

* no ``USE`` statement: the file must run in whatever schema the operator selects
* no empty ``IN ()`` list and no ``;`` left inside a VALUES list
* ``ascension_custom_class_race`` is written as (class, race), 21 custom classes per race
* the DELETE statements cover exactly the races the file inserts, so a second run is a no-op
* ``playercreateinfo_skills`` uses INSERT IGNORE: the every-race (raceMask = 0) rows already
  exist in the world database

Run with: python -B apps/coa-custom-races/test_export_sql.py
"""

from __future__ import annotations

import os
import subprocess
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import export_race_batch
import export_race_sql
import export_racial_sql

PROBLEMS = []


def check(condition, message):
    print(("  ok   " if condition else "  FAIL ") + message)
    if not condition:
        PROBLEMS.append(message)


def write(path: Path, text: str):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")
    return path


def check_common(label, text):
    check("USE " not in text, f"{label}: no schema switch")
    check("IN ()" not in text, f"{label}: no empty IN list")
    check(");," not in text, f"{label}: no statement terminator inside VALUES")


def test_export_race_sql(root: Path):
    print("== export_race_sql ==")
    dump = write(root / "1_world.sql", "\n".join([
        "-- synthetic overlay dump",
        "INSERT INTO `playercreateinfo_add` VALUES (12,1,1,12,0.1,0.2,0.3,0.4);",
        "INSERT INTO `playercreateinfo_add` VALUES (14,1,1,14,0.5,0.6,0.7,0.8);",
        "INSERT INTO `playercreateinfo_add` VALUES (9,1,1,9,9.0,9.0,9.0,9.0);",
        "INSERT INTO `ascension_custom_class_race_add` VALUES (12,12),(13,12),(12,14),(13,14),(12,9);",
        "INSERT INTO `player_race_stats_add` VALUES (12,1,2,3,4,5);",
        "",
    ]))
    out = root / "p1_races.sql"
    status = export_race_sql.main(["--dump", str(dump), "--races", "12,14",
                                   "--start-template", "12=14", "--out", str(out)])
    text = out.read_text(encoding="utf-8")
    check(status == 0, "export_race_sql returns 0")
    check_common("p1_races.sql", text)

    pairs = set()
    for line in text.splitlines():
        if line.startswith("INSERT INTO `ascension_custom_class_race` VALUES ("):
            values = line.split("VALUES (", 1)[1].rstrip(");").split(",")
            pairs.add((int(values[0]), int(values[1])))
    check(pairs == {(12, 12), (13, 12), (12, 14), (13, 14)},
          f"class_race keeps the (class, race) order: {sorted(pairs)}")
    check("(12,9)" not in text and "9,1,1,9" not in text,
          "a stock race row in the overlay is not exported")

    for race in (12, 14):
        check(f"DELETE FROM `ascension_custom_class_race` WHERE `race` = {race};" in text,
              f"class_race rows of race {race} are deleted before they are inserted")
    check("WHERE `race` = 9;" not in text, "no DELETE for the stock race 9")

    leaked = {"playercreateinfo": [["99", "1", "1", "1", "1", "1", "1", "1"]]}
    leak_out = root / "leak.sql"
    export_race_sql.emit_sql(leaked, [12], [], dump, leak_out, {}, {})
    leaked_text = leak_out.read_text(encoding="utf-8")
    check("WHERE `race` = 99;" in leaked_text,
          "a row that leaked in from another race is deleted first (idempotent re-import)")


def test_export_racial_sql(root: Path):
    print("== export_racial_sql ==")
    package = root / "package"
    package.mkdir(parents=True, exist_ok=True)
    # 110560 is a racial of race 12; the tuple carries the statement terminator, which used
    # to leak into the generated VALUES list as ");,".
    write(package / "10_racials.sql", "\n".join([
        "INSERT INTO `spell_dbc` VALUES",
        "(110560,0,0,0),",
        "(110561,0,0,0);",
        "",
    ]))
    out = root / "p1_racial.sql"
    status = export_racial_sql.main(["--package-sql", str(package), "--races", "12",
                                     "--out", str(out)])
    text = out.read_text(encoding="utf-8")
    check(status == 0, "export_racial_sql returns 0")
    check_common("p1_racial.sql", text)
    check("(110560,0,0,0)" in text and "(110561,0,0,0)" in text,
          "spell_dbc rows keep their tuple and lose the terminator")
    check("INSERT IGNORE INTO `playercreateinfo_skills`" in text,
          "playercreateinfo_skills uses INSERT IGNORE")
    check("DELETE FROM `playercreateinfo_skills` WHERE `raceMask` IN (2048)" in text,
          "the race-mask DELETE covers race 12 and stays non-empty")

    mask_out = root / "p2_racial.sql"
    export_racial_sql.main(["--package-sql", str(package), "--races", "13", "--out", str(mask_out)])
    mask_text = mask_out.read_text(encoding="utf-8")
    check_common("p2_racial.sql", mask_text)
    check("DELETE FROM `playercreateinfo_skills`" not in mask_text,
          "no empty race-mask DELETE when the race has no skill line of its own")


def test_export_race_batch(root: Path):
    print("== export_race_batch ==")
    package = root / "batch_package"
    write(package / "1_clone.sql", "\n".join([
        "INSERT INTO `ascension_custom_class_race` VALUES (12,12),(13,12);",
        "INSERT INTO `playercreateinfo`",
        "  SELECT 12, class, map, zone, position_x, position_y, position_z, orientation",
        "  FROM playercreateinfo WHERE race = 1;",
        "INSERT INTO `playercreateinfo` SELECT 9, class, map, zone, position_x, position_y,",
        "  position_z, orientation FROM playercreateinfo WHERE race = 1;",
        "",
    ]))
    out = root / "p9_races.sql"
    status = export_race_batch.main(["--package-sql", str(package), "--races", "12",
                                     "--batch", "test", "--out", str(out)])
    text = out.read_text(encoding="utf-8")
    check(status == 0, "export_race_batch returns 0")
    check_common("p9_races.sql", text)
    check("DELETE FROM `ascension_custom_class_race` WHERE `race` = 12;" in text,
          "the selected race is deleted before it is inserted")
    check("WHERE `race` = 1;" not in text, "the donor race is not deleted")
    check("WHERE `race` = 9;" not in text, "an unselected race is not deleted")
    check("INSERT INTO `ascension_custom_class_race` VALUES (12, 12);" in text,
          "class_race is written as (class, race)")


def test_deterministic_output(root: Path):
    """The same package data has to produce the same bytes.

    The skipped race-mask rows are reported in the output header, and an unordered container
    used to make that block change order between runs (a different hash seed per process), so
    the generated file was not reproducible.
    """
    print("== deterministic output ==")
    dump = write(root / "determinism" / "1_world.sql", "\n".join([
        "INSERT INTO `playercreateinfo_skills_add` VALUES (2048,0,137,0,'Language: Thalassian');",
        "INSERT INTO `playercreateinfo_spell_custom_add` VALUES (2048,0,28880,'racial combo');",
        "",
    ]))
    exporter = Path(__file__).resolve().parent / "export_race_sql.py"
    outputs = []
    for seed in ("0", "1234"):
        out = root / f"determinism-{seed}.sql"
        env = dict(os.environ, PYTHONHASHSEED=seed)
        result = subprocess.run(
            [sys.executable, "-B", str(exporter), "--dump", str(dump), "--races", "12", "--out", str(out)],
            env=env, capture_output=True)
        check(result.returncode == 0, f"export_race_sql runs under PYTHONHASHSEED={seed}")
        outputs.append(out.read_bytes() if out.is_file() else b"")
    check(outputs[0] == outputs[1] and b"playercreateinfo_skills:" in outputs[0],
          "two hash seeds produce byte-identical SQL")


def test_racial_companions(root: Path):
    """A racial that casts another spell, or is bound to a script, needs both rows.

    CoaCustomRacials.h lists only the learned racial: the spell that carries the numbers (Bull
    Rush's knockdown, Thorn Bloom's damage/heal) and the spell_script_names binding that gives the
    spell its behaviour are separate rows. Exporting the racial alone left such a racial learned
    but inert.
    """
    print("== racial companions and script bindings ==")
    package = root / "companion_package"
    write(package / "10_racials.sql", "\n".join([
        "INSERT INTO `spell_dbc` VALUES",
        "(110600,0,0,0),",
        "(110601,0,0,0);",
        "INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES",
        "(110600,'spell_race_bull_rush'),",
        "(110601,'spell_race_bull_rush_knockdown'),",
        "(110999,'spell_race_not_exported');",
        "",
    ]))
    out = root / "p_companion.sql"
    status = export_racial_sql.main(["--package-sql", str(package), "--races", "66",
                                     "--out", str(out)])
    text = out.read_text(encoding="utf-8")
    check(status == 0, "export_racial_sql returns 0 with a companion spell")
    check_common("p_companion.sql", text)
    check("(110601,0,0,0)" in text, "the companion spell of a racial is exported with it")
    check("INSERT INTO `spell_script_names`" in text,
          "the racial's script bindings are exported")
    check("(110600, 'spell_race_bull_rush')" in text
          and "(110601, 'spell_race_bull_rush_knockdown')" in text,
          "bindings cover the racial and its companion")
    check("110999" not in text, "a binding outside the exported spells is not pulled in")


def main():
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        test_export_race_sql(root)
        test_export_racial_sql(root)
        test_racial_companions(root)
        test_export_race_batch(root)
        test_deterministic_output(root)
    print()
    print("PASS" if not PROBLEMS else f"FAIL ({len(PROBLEMS)} problem(s))")
    return 0 if not PROBLEMS else 1


if __name__ == "__main__":
    raise SystemExit(main())

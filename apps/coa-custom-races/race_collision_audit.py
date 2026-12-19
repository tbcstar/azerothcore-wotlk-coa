#!/usr/bin/env python3
"""Audit collision sizes of the playable CoA custom races in the client DBCs.

For every race listed in ``apps/coa-custom-races/batches/p*.json`` the audit follows
``ChrRaces.model_m/model_f -> CreatureDisplayInfo.ModelId -> CreatureModelData`` and checks
that both ``CollisionWidth`` and ``CollisionHeight`` fall inside the normal humanoid range.
When ``--server-cmd-dbc`` is given, the server-side CreatureModelData row is compared as
well (width, height and scale, absolute tolerance 1e-4).

Exit codes: 0 = no error (known-exception warnings allowed), 1 = at least one error (or a
warning with ``--strict-warnings``), 2 = argument / IO / malformed-DBC problem.

Run with: python -B apps/coa-custom-races/race_collision_audit.py --client-dbc <dir>
"""

from __future__ import annotations

import argparse
import json
import struct
import sys
from pathlib import Path


# apps/coa-custom-races -> repository root
ROOT = Path(__file__).resolve().parents[2]
BATCHES_DIR = Path(__file__).resolve().parent / "batches"

# Normal humanoid collision box (closed interval, inclusive of float32 rounding noise).
RANGES = {"CollisionWidth": (0.417, 0.867), "CollisionHeight": (1.8, 2.541)}
# Races whose out-of-range collision values are known and intentionally not fixed yet.
KNOWN_EXCEPTION_RACES = {74}

# Exact-value baseline for short custom races that already fall below the generic height
# lower bound in the current 20-race data. Only these exact (modelId, field, value)
# triples are downgraded to warnings (message prefix "known pre-existing exception:");
# any other value, including a regression of the same model, stays an error.
BASELINE_TOLERANCE = 1e-4
KNOWN_PREEXISTING_OUT_OF_RANGE = {
    (901282, "CollisionHeight"): 1.607,  # race 48
    (901283, "CollisionHeight"): 1.528,
    (901297, "CollisionHeight"): 1.556,  # race 67
    (901298, "CollisionHeight"): 1.556,
    (901299, "CollisionHeight"): 1.653,  # race 66
    (901301, "CollisionHeight"): 1.607,  # races 68, 69
    (901302, "CollisionHeight"): 1.528,
    (901425, "CollisionHeight"): 1.389,  # race 105
    (901426, "CollisionHeight"): 1.389,
}

# Exact baseline for pre-existing client/server drift unrelated to the Zandalari fix.
# The 253 server DBC is a different vintage: Highmountain (race 66) scale rows and the
# unfixed Vulpera (74) widths differ, while Zandalari client/server values must agree.
# Only these (modelId, field) pairs with exactly these (client, server) values become
# warnings (message prefix "known pre-existing drift:"); every other mismatch stays an
# error. The Zandalari rows are deliberately absent: an unfixed server must fail.
KNOWN_SERVER_DRIFT = {
    (901299, "ModelScale"): (1.0, 0.666667),
    (901300, "ModelScale"): (1.25, 0.833333),
    (901305, "CollisionWidth"): (2.03128, 0.7778),
    (901306, "CollisionWidth"): (1.27778, 0.7778),
}

# CreatureModelData.dbc field indexes (28 fields, 112-byte records).
CMD_ID_INDEX = 0
CMD_SCALE_INDEX = 4
CMD_WIDTH_INDEX = 14
CMD_HEIGHT_INDEX = 15
CMD_MOUNT_HEIGHT_INDEX = 16
CMD_FIELDS = 28
CMD_RECORD_SIZE = 112

# ChrRaces.dbc (69 fields, 276-byte records).
RACE_ID_INDEX = 0
RACE_MODEL_M_INDEX = 4
RACE_MODEL_F_INDEX = 5
RACE_FIELDS = 69
RACE_RECORD_SIZE = 276

# CreatureDisplayInfo.dbc (16 fields, 64-byte records).
DISPLAY_ID_INDEX = 0
DISPLAY_MODEL_INDEX = 1
DISPLAY_SCALE_INDEX = 4
DISPLAY_FIELDS = 16
DISPLAY_RECORD_SIZE = 64

# WDBC header: magic, record count, field count, record size, string block size.
HEADER = struct.Struct("<4s4I")
# The DBC stores float32 values; an exact decimal bound such as 0.417 is read back a few
# 1e-8 below/above its decimal value. 1e-6 absorbs that without letting 0.4169 through.
RANGE_EPSILON = 1e-6
# Absolute tolerance for the client <-> server CreatureModelData comparison.
SERVER_TOLERANCE = 1e-4

GENDERS = ("male", "female")


class _Table:
    """Bare WDBC reader: only the record area is indexed, no string block is needed."""

    def __init__(self, path: Path, min_record_size: int):
        data = Path(path).read_bytes()
        if len(data) < HEADER.size or data[:4] != b"WDBC":
            raise ValueError(f"{path}: not a WDBC file")
        _, records, fields, record_size, _string_size = HEADER.unpack_from(data)
        if record_size < min_record_size:
            raise ValueError(
                f"{path}: record size {record_size} is too small for the fields this audit reads "
                f"(need at least {min_record_size} bytes)"
            )
        if HEADER.size + records * record_size > len(data):
            raise ValueError(
                f"{path}: header describes {records} records of {record_size} bytes, "
                f"file has only {len(data)} bytes"
            )
        self.path = Path(path)
        self.data = data
        self.records = records
        self.fields = fields
        self.record_size = record_size

    def _offset(self, row: int, index: int) -> int:
        return HEADER.size + row * self.record_size + index * 4

    def uint32(self, row: int, index: int) -> int:
        return struct.unpack_from("<I", self.data, self._offset(row, index))[0]

    def float32(self, row: int, index: int) -> float:
        return struct.unpack_from("<f", self.data, self._offset(row, index))[0]


def _read_chr_races(path: Path) -> dict[int, tuple[int, int]]:
    table = _Table(path, (RACE_MODEL_F_INDEX + 1) * 4)
    rows: dict[int, tuple[int, int]] = {}
    for row in range(table.records):
        race_id = table.uint32(row, RACE_ID_INDEX)
        rows[race_id] = (table.uint32(row, RACE_MODEL_M_INDEX), table.uint32(row, RACE_MODEL_F_INDEX))
    return rows


def _read_displays(path: Path) -> dict[int, dict]:
    table = _Table(path, (DISPLAY_SCALE_INDEX + 1) * 4)
    rows: dict[int, dict] = {}
    for row in range(table.records):
        display_id = table.uint32(row, DISPLAY_ID_INDEX)
        rows[display_id] = {
            "modelId": table.uint32(row, DISPLAY_MODEL_INDEX),
            "scale": table.float32(row, DISPLAY_SCALE_INDEX),
        }
    return rows


def _read_models(path: Path) -> dict[int, dict]:
    table = _Table(path, (CMD_MOUNT_HEIGHT_INDEX + 1) * 4)
    rows: dict[int, dict] = {}
    for row in range(table.records):
        model_id = table.uint32(row, CMD_ID_INDEX)
        if model_id in rows:
            raise ValueError(f"{path}: duplicate CreatureModelData id {model_id}")
        rows[model_id] = {
            "modelId": model_id,
            "scale": table.float32(row, CMD_SCALE_INDEX),
            "width": table.float32(row, CMD_WIDTH_INDEX),
            "height": table.float32(row, CMD_HEIGHT_INDEX),
            "mountHeight": table.float32(row, CMD_MOUNT_HEIGHT_INDEX),
        }
    return rows


def load_custom_race_ids(batches_dir: Path | None = None) -> list[int]:
    """Return the sorted union of race ids in the race batch manifests (p*.json)."""
    directory = Path(batches_dir) if batches_dir is not None else BATCHES_DIR
    files = sorted(directory.glob("p*.json"))
    if not files:
        raise FileNotFoundError(f"no race batch manifests (p*.json) in {directory}")
    race_ids: set[int] = set()
    for path in files:
        data = json.loads(path.read_text(encoding="utf-8"))
        races = data.get("races") if isinstance(data, dict) else None
        if not isinstance(races, list):
            raise ValueError(f"{path}: missing \"races\" list")
        for race in races:
            if isinstance(race, bool) or not isinstance(race, int):
                raise ValueError(f"{path}: race id {race!r} is not an integer")
            race_ids.add(race)
    return sorted(race_ids)


def _fmt_number(value) -> str:
    if isinstance(value, float):
        # DBC floats are float32; round away the binary noise so reports read 2.03128.
        return repr(round(value, 6))
    return str(value)


def _finding(severity: str, kind: str, race_id: int, gender: str, display_id, model_id,
             field: str, value, expected_range, message: str) -> dict:
    return {
        "severity": severity,
        "kind": kind,
        "raceId": race_id,
        "gender": gender,
        "displayId": display_id,
        "modelId": model_id,
        "field": field,
        "value": value,
        "expectedRange": list(expected_range) if expected_range is not None else None,
        "message": message,
    }


def _is_known_preexisting_out_of_range(model_id: int, field: str, value: float) -> bool:
    expected = KNOWN_PREEXISTING_OUT_OF_RANGE.get((model_id, field))
    return expected is not None and abs(value - expected) <= BASELINE_TOLERANCE


def _is_known_server_drift(model_id: int, field: str, client_value: float, server_value: float) -> bool:
    expected = KNOWN_SERVER_DRIFT.get((model_id, field))
    if expected is None:
        return False
    expected_client, expected_server = expected
    return (abs(client_value - expected_client) <= BASELINE_TOLERANCE
            and abs(server_value - expected_server) <= BASELINE_TOLERANCE)


def audit_collision(client_dbc_dir: Path, server_cmd_dbc: Path | None = None) -> dict:
    """Audit the collision box of every playable custom race in the given client DBCs."""
    client_dbc_dir = Path(client_dbc_dir)
    race_ids = load_custom_race_ids()
    races = _read_chr_races(client_dbc_dir / "ChrRaces.dbc")
    displays = _read_displays(client_dbc_dir / "CreatureDisplayInfo.dbc")
    models = _read_models(client_dbc_dir / "CreatureModelData.dbc")
    server_models = _read_models(Path(server_cmd_dbc)) if server_cmd_dbc is not None else None

    findings: list[dict] = []
    checked_models: set[int] = set()
    server_checked: set[int] = set()
    preexisting_out_of_range: set[str] = set()
    server_drift: set[str] = set()

    for race_id in race_ids:
        race_row = races.get(race_id)
        for slot, gender in enumerate(GENDERS):
            if race_row is None:
                findings.append(_finding(
                    "error", "missing_chain", race_id, gender, None, None, "link", race_id, None,
                    f"race {race_id}: missing ChrRaces row",
                ))
                continue

            display_id = race_row[slot]
            if display_id == 0:
                column = "model_m" if gender == "male" else "model_f"
                findings.append(_finding(
                    "error", "missing_chain", race_id, gender, 0, None, "link", 0, None,
                    f"race {race_id} {gender}: ChrRaces {column} is 0 (no display id)",
                ))
                continue

            display = displays.get(display_id)
            if display is None:
                findings.append(_finding(
                    "error", "missing_chain", race_id, gender, display_id, None, "link", display_id, None,
                    f"display {display_id} missing from CreatureDisplayInfo",
                ))
                continue

            model_id = display["modelId"]
            if model_id == 0:
                findings.append(_finding(
                    "error", "missing_chain", race_id, gender, display_id, 0, "link", 0, None,
                    f"display {display_id}: CreatureDisplayInfo ModelId is 0",
                ))
                continue

            model = models.get(model_id)
            if model is None:
                findings.append(_finding(
                    "error", "missing_chain", race_id, gender, display_id, model_id, "link", model_id, None,
                    f"display {display_id}: model {model_id} missing from CreatureModelData",
                ))
                continue

            checked_models.add(model_id)

            for field, key in (("CollisionWidth", "width"), ("CollisionHeight", "height")):
                value = model[key]
                low, high = RANGES[field]
                if low - RANGE_EPSILON <= value <= high + RANGE_EPSILON:
                    continue
                message = (f"{field}={_fmt_number(value)} not in "
                           f"[{_fmt_number(low)}, {_fmt_number(high)}]")
                severity = "error"
                if race_id in KNOWN_EXCEPTION_RACES:
                    severity = "warning"
                    message = "known exception: " + message
                elif _is_known_preexisting_out_of_range(model_id, field, value):
                    severity = "warning"
                    message = "known pre-existing exception: " + message
                    preexisting_out_of_range.add(f"{model_id}:{field}")
                findings.append(_finding(
                    severity, "out_of_range", race_id, gender, display_id, model_id,
                    field, value, (low, high), message,
                ))

            if server_models is None or model_id in server_checked:
                continue
            server_checked.add(model_id)
            server = server_models.get(model_id)
            if server is None:
                findings.append(_finding(
                    "error", "server_mismatch", race_id, gender, display_id, model_id,
                    "link", model_id, None,
                    f"server CreatureModelData is missing model {model_id}",
                ))
                continue
            for field, key in (("CollisionWidth", "width"), ("CollisionHeight", "height"),
                               ("ModelScale", "scale")):
                client_value = model[key]
                server_value = server[key]
                if abs(client_value - server_value) <= SERVER_TOLERANCE:
                    continue
                severity = "error"
                prefix = ""
                if _is_known_server_drift(model_id, field, client_value, server_value):
                    severity = "warning"
                    prefix = "known pre-existing drift: "
                    server_drift.add(f"{model_id}:{field}")
                finding = _finding(
                    severity, "server_mismatch", race_id, gender, display_id, model_id,
                    field, client_value, None,
                    prefix + f"server model {model_id}: {field}={_fmt_number(server_value)} differs from client "
                    f"{_fmt_number(client_value)} (tolerance {_fmt_number(SERVER_TOLERANCE)})",
                )
                finding["serverValue"] = server_value
                findings.append(finding)

    return {
        "schema": 1,
        "ok": not any(finding["severity"] == "error" for finding in findings),
        "racesChecked": len(race_ids),
        "modelsChecked": len(checked_models),
        "findings": findings,
        "knownExceptions": sorted(KNOWN_EXCEPTION_RACES),
        "preexistingExceptions": sorted(preexisting_out_of_range),
        "serverDrift": sorted(server_drift),
    }


def format_finding(finding: dict) -> str:
    """One-line text form: severity, race, gender, display, model, field and value."""
    head = (f"{finding['severity'].upper()} race={finding['raceId']} {finding['gender']} "
            f"display={finding['displayId']} model={finding['modelId']}")
    if finding["kind"] == "out_of_range":
        return f"{head} {finding['message']}"
    return (f"{head} {finding['field']}={_fmt_number(finding['value'])} "
            f"{finding['message']}")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Audit CoA custom race collision width/height in client (and server) DBCs."
    )
    parser.add_argument("--client-dbc", required=True, type=Path, metavar="DIR",
                        help="directory holding ChrRaces.dbc, CreatureDisplayInfo.dbc and CreatureModelData.dbc")
    parser.add_argument("--server-cmd-dbc", type=Path, default=None, metavar="FILE",
                        help="optional server-side CreatureModelData.dbc to compare against the client")
    parser.add_argument("--json", action="store_true", help="print the JSON report instead of text")
    parser.add_argument("--strict-warnings", action="store_true",
                        help="return exit code 1 when any warning is present")
    try:
        args = parser.parse_args(argv)
    except SystemExit as error:
        code = error.code
        return code if isinstance(code, int) else 2

    try:
        report = audit_collision(args.client_dbc, args.server_cmd_dbc)
    except (OSError, ValueError) as error:
        print(f"error: {error}", file=sys.stderr)
        return 2

    findings = report["findings"]
    errors = sum(1 for finding in findings if finding["severity"] == "error")
    warnings = sum(1 for finding in findings if finding["severity"] == "warning")

    if args.json:
        print(json.dumps(report, indent=2, ensure_ascii=False))
    else:
        for finding in findings:
            print(format_finding(finding))
        status = "OK" if report["ok"] else "FAILED"
        print(f"{status}: {report['racesChecked']} races, {report['modelsChecked']} models checked, "
              f"{errors} error(s), {warnings} warning(s)")

    if errors or (args.strict_warnings and warnings):
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

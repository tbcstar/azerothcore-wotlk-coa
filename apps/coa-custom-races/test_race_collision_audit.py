#!/usr/bin/env python3
"""Regression checks for race_collision_audit.py using synthetic WDBC bytes.

No game files are required: every table is built in memory (struct.pack) and written to a
temporary directory in the layouts from src/server/shared/DataStores/DBCStructure.h:

* ChrRaces.dbc            69 fields / 276 bytes: 0 RaceID, 4 model_m, 5 model_f
* CreatureDisplayInfo.dbc 16 fields /  64 bytes: 0 ID, 1 ModelId, 4 scale
* CreatureModelData.dbc   28 fields / 112 bytes: 0 ID, 4 Scale, 14 width, 15 height, 16 mount

Run with: python -B apps/coa-custom-races/test_race_collision_audit.py
"""

from __future__ import annotations

import contextlib
import copy
import io
import json
import struct
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

import race_collision_audit as audit
from race_collision_audit import (
    CMD_FIELDS,
    CMD_HEIGHT_INDEX,
    CMD_ID_INDEX,
    CMD_MOUNT_HEIGHT_INDEX,
    CMD_RECORD_SIZE,
    CMD_SCALE_INDEX,
    CMD_WIDTH_INDEX,
    DISPLAY_FIELDS,
    DISPLAY_ID_INDEX,
    DISPLAY_MODEL_INDEX,
    DISPLAY_RECORD_SIZE,
    DISPLAY_SCALE_INDEX,
    KNOWN_EXCEPTION_RACES,
    KNOWN_PREEXISTING_OUT_OF_RANGE,
    KNOWN_SERVER_DRIFT,
    RACE_FIELDS,
    RACE_ID_INDEX,
    RACE_MODEL_F_INDEX,
    RACE_MODEL_M_INDEX,
    RACE_RECORD_SIZE,
    RANGES,
    audit_collision,
    load_custom_race_ids,
    main,
)

EXPECTED_RACE_IDS = [12, 13, 14, 20, 29, 48, 49, 59, 62, 63, 66, 67, 68, 69, 70, 71, 74, 80, 81, 105]
ZANDALARI_MALE_DISPLAY = 141225
ZANDALARI_FEMALE_DISPLAY = 141226
ZANDALARI_MALE_MODEL = 112882
ZANDALARI_FEMALE_MODEL = 112883
FOX_MALE_MODEL = 901305
FOX_FEMALE_MODEL = 901306
FOX_MODELS = (FOX_MALE_MODEL, FOX_FEMALE_MODEL)
NORMAL_MALE_MODEL = 200026  # race 13 male
NORMAL_FEMALE_MODEL = 200027  # race 13 female
FINDING_KEYS = {"severity", "kind", "raceId", "gender", "displayId", "modelId", "field",
                "value", "expectedRange", "message"}


def _table(rows: list[bytes], fields: int, record_size: int) -> bytes:
    strings = b"\x00"
    return (struct.pack("<4s4I", b"WDBC", len(rows), fields, record_size, len(strings))
            + b"".join(rows) + strings)


def _record(record_size: int, values: dict[int, tuple[str, object]]) -> bytes:
    buf = bytearray(record_size)
    for index, (fmt, value) in values.items():
        struct.pack_into("<" + fmt, buf, index * 4, value)
    return bytes(buf)


def chrraces_bytes(races: dict[int, dict]) -> bytes:
    rows = [
        _record(RACE_RECORD_SIZE, {
            RACE_ID_INDEX: ("I", race_id),
            RACE_MODEL_M_INDEX: ("I", row["male"]),
            RACE_MODEL_F_INDEX: ("I", row["female"]),
        })
        for race_id, row in sorted(races.items())
    ]
    return _table(rows, RACE_FIELDS, RACE_RECORD_SIZE)


def displays_bytes(displays: dict[int, dict]) -> bytes:
    rows = [
        _record(DISPLAY_RECORD_SIZE, {
            DISPLAY_ID_INDEX: ("I", display_id),
            DISPLAY_MODEL_INDEX: ("I", row["model"]),
            DISPLAY_SCALE_INDEX: ("f", row.get("scale", 1.0)),
        })
        for display_id, row in sorted(displays.items())
    ]
    return _table(rows, DISPLAY_FIELDS, DISPLAY_RECORD_SIZE)


def models_bytes(models: dict[int, dict]) -> bytes:
    rows = [
        _record(CMD_RECORD_SIZE, {
            CMD_ID_INDEX: ("I", model_id),
            CMD_SCALE_INDEX: ("f", row.get("scale", 1.0)),
            CMD_WIDTH_INDEX: ("f", row["width"]),
            CMD_HEIGHT_INDEX: ("f", row["height"]),
            CMD_MOUNT_HEIGHT_INDEX: ("f", row.get("mountHeight", 0.0)),
        })
        for model_id, row in sorted(models.items())
    ]
    return _table(rows, CMD_FIELDS, CMD_RECORD_SIZE)


class Dataset:
    """A fixed client data set: Zandalari repaired and Vulpera still on its old values."""

    def __init__(self):
        self.races: dict[int, dict] = {}
        self.displays: dict[int, dict] = {}
        self.models: dict[int, dict] = {}
        self.server_models: dict[int, dict] | None = None
        for race in EXPECTED_RACE_IDS:
            if race == 12:
                male_display, female_display = ZANDALARI_MALE_DISPLAY, ZANDALARI_FEMALE_DISPLAY
                male_model, female_model = ZANDALARI_MALE_MODEL, ZANDALARI_FEMALE_MODEL
            elif race == 74:
                male_display, female_display = 901300, 901301
                male_model, female_model = FOX_MALE_MODEL, FOX_FEMALE_MODEL
            else:
                male_display = 150000 + race * 2
                female_display = male_display + 1
                male_model = 200000 + race * 2
                female_model = male_model + 1
            self.races[race] = {"male": male_display, "female": female_display}
            for display_id, model_id in ((male_display, male_model), (female_display, female_model)):
                self.displays[display_id] = {"model": model_id, "scale": 1.0}
                if race == 12:
                    width, height = (0.6111, 2.031) if model_id == male_model else (0.613, 2.427)
                elif race == 74:
                    width, height = 2.03128, 1.0  # known exception: still the old bad values
                else:
                    width, height = 0.6, 2.1
                self.models[model_id] = {"scale": 1.0, "width": width, "height": height,
                                         "mountHeight": 0.0}

    def mirror_server(self) -> None:
        self.server_models = copy.deepcopy(self.models)


class RaceCollisionAuditTest(unittest.TestCase):

    def setUp(self):
        self._tmp = tempfile.TemporaryDirectory()
        self.root = Path(self._tmp.name)
        self._cases = 0

    def tearDown(self):
        self._tmp.cleanup()

    def materialize(self, dataset: Dataset, with_server: bool = False) -> tuple[Path, Path | None]:
        self._cases += 1
        client = self.root / f"case{self._cases}" / "client"
        client.mkdir(parents=True)
        (client / "ChrRaces.dbc").write_bytes(chrraces_bytes(dataset.races))
        (client / "CreatureDisplayInfo.dbc").write_bytes(displays_bytes(dataset.displays))
        (client / "CreatureModelData.dbc").write_bytes(models_bytes(dataset.models))
        if not with_server:
            return client, None
        if dataset.server_models is None:
            dataset.mirror_server()
        server = self.root / f"case{self._cases}" / "server_CreatureModelData.dbc"
        server.write_bytes(models_bytes(dataset.server_models))
        return client, server

    def run_cli(self, argv: list[str]) -> tuple[int, str, str]:
        out, err = io.StringIO(), io.StringIO()
        with contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
            status = main(argv)
        return status, out.getvalue(), err.getvalue()

    def assert_finding_shape(self, finding: dict) -> None:
        self.assertEqual(set(finding), FINDING_KEYS)
        self.assertIn(finding["severity"], ("error", "warning"))
        self.assertIn(finding["kind"], ("out_of_range", "missing_chain", "server_mismatch"))
        self.assertIn(finding["gender"], ("male", "female"))

    # 1. repaired data: 20 races, only race 74 warnings, ok=True, exit 0
    def test_repaired_dataset_passes_with_known_exception_warnings(self):
        client, _ = self.materialize(Dataset())
        report = audit_collision(client)
        self.assertEqual(report["schema"], 1)
        self.assertIs(report["ok"], True)
        self.assertEqual(report["racesChecked"], 20)
        self.assertEqual(report["modelsChecked"], 40)
        self.assertEqual(report["knownExceptions"], [74])
        self.assertEqual(audit.KNOWN_EXCEPTION_RACES, {74})
        json.dumps(report)  # must be JSON serializable

        findings = report["findings"]
        self.assertTrue(findings)
        self.assertEqual({f["severity"] for f in findings}, {"warning"})
        self.assertEqual({f["raceId"] for f in findings}, {74})
        self.assertEqual({f["kind"] for f in findings}, {"out_of_range"})
        self.assertEqual({f["modelId"] for f in findings}, set(FOX_MODELS))
        self.assertEqual({f["field"] for f in findings}, {"CollisionWidth", "CollisionHeight"})
        for finding in findings:
            self.assert_finding_shape(finding)
            self.assertTrue(finding["message"].startswith("known exception:"), finding["message"])
            self.assertEqual(finding["expectedRange"], list(RANGES[finding["field"]]))
            self.assertIn(finding["field"], finding["message"])
            self.assertIn(finding["modelId"], (FOX_MALE_MODEL, FOX_FEMALE_MODEL))
        zandalari = [f for f in findings if f["raceId"] == 12]
        self.assertEqual(zandalari, [])

        status, out, _ = self.run_cli(["--client-dbc", str(client)])
        self.assertEqual(status, 0)
        self.assertIn("WARNING race=74 male display=901300 model=901305", out)
        self.assertIn("CollisionWidth=2.03128 not in [0.417, 0.867]", out)
        self.assertIn("CollisionHeight=1.0 not in [1.8, 2.541]", out)
        self.assertIn("known exception:", out)
        self.assertIn("OK: 20 races, 40 models checked, 0 error(s), 4 warning(s)", out)

        status, out, _ = self.run_cli(["--client-dbc", str(client), "--json"])
        self.assertEqual(status, 0)
        self.assertEqual(json.loads(out), report)

    # 2. restoring the old Zandalari values fails and names both models and both fields
    def test_restored_old_zandalari_values_fail(self):
        dataset = Dataset()
        for model_id in (ZANDALARI_MALE_MODEL, ZANDALARI_FEMALE_MODEL):
            dataset.models[model_id]["width"] = 2.03128
            dataset.models[model_id]["height"] = 1.0
        client, _ = self.materialize(dataset)
        report = audit_collision(client)
        self.assertIs(report["ok"], False)
        errors = [f for f in report["findings"] if f["severity"] == "error"]
        pairs = {(f["modelId"], f["field"]) for f in errors}
        self.assertEqual(pairs, {
            (ZANDALARI_MALE_MODEL, "CollisionWidth"),
            (ZANDALARI_MALE_MODEL, "CollisionHeight"),
            (ZANDALARI_FEMALE_MODEL, "CollisionWidth"),
            (ZANDALARI_FEMALE_MODEL, "CollisionHeight"),
        })
        for finding in errors:
            self.assert_finding_shape(finding)
            self.assertEqual((finding["kind"], finding["raceId"]), ("out_of_range", 12))
            self.assertEqual(finding["expectedRange"], list(RANGES[finding["field"]]))
            self.assertTrue(finding["message"].startswith(finding["field"] + "="))
            self.assertIn("not in", finding["message"])
        by_model = {f["modelId"]: f for f in errors}
        self.assertEqual((by_model[ZANDALARI_MALE_MODEL]["gender"],
                          by_model[ZANDALARI_MALE_MODEL]["displayId"]),
                         ("male", ZANDALARI_MALE_DISPLAY))
        self.assertEqual((by_model[ZANDALARI_FEMALE_MODEL]["gender"],
                          by_model[ZANDALARI_FEMALE_MODEL]["displayId"]),
                         ("female", ZANDALARI_FEMALE_DISPLAY))

        status, out, _ = self.run_cli(["--client-dbc", str(client)])
        self.assertEqual(status, 1)
        self.assertIn("ERROR race=12 male display=141225 model=112882 "
                      "CollisionWidth=2.03128 not in [0.417, 0.867]", out)
        self.assertIn("ERROR race=12 male display=141225 model=112882 "
                      "CollisionHeight=1.0 not in [1.8, 2.541]", out)
        self.assertIn("ERROR race=12 female display=141226 model=112883 "
                      "CollisionWidth=2.03128 not in [0.417, 0.867]", out)
        self.assertIn("ERROR race=12 female display=141226 model=112883 "
                      "CollisionHeight=1.0 not in [1.8, 2.541]", out)
        self.assertIn("FAILED: 20 races, 40 models checked, 4 error(s), 4 warning(s)", out)

    # 3. --strict-warnings turns the known exception into exit 1, without dropping it
    def test_strict_warnings_promotes_known_exception_to_exit_1(self):
        dataset = Dataset()
        client, _ = self.materialize(dataset)
        self.assertEqual(self.run_cli(["--client-dbc", str(client)])[0], 0)
        self.assertEqual(self.run_cli(["--client-dbc", str(client), "--strict-warnings"])[0], 1)
        status, out, _ = self.run_cli(["--client-dbc", str(client), "--strict-warnings", "--json"])
        self.assertEqual(status, 1)
        report = json.loads(out)
        self.assertIs(report["ok"], True)
        self.assertEqual({f["severity"] for f in report["findings"]}, {"warning"})

        for model_id in FOX_MODELS:
            dataset.models[model_id]["width"] = 0.6
            dataset.models[model_id]["height"] = 2.1
        clean, _ = self.materialize(dataset)
        clean_report = audit_collision(clean)
        self.assertIs(clean_report["ok"], True)
        self.assertEqual(clean_report["findings"], [])
        self.assertEqual(clean_report["knownExceptions"], [74])
        self.assertEqual(self.run_cli(["--client-dbc", str(clean), "--strict-warnings"])[0], 0)

    # 4. --server-cmd-dbc: repaired client against old server data is a server_mismatch error
    def test_server_mismatch_on_old_server_values(self):
        dataset = Dataset()
        dataset.mirror_server()
        for model_id in (ZANDALARI_MALE_MODEL, ZANDALARI_FEMALE_MODEL):
            dataset.server_models[model_id]["width"] = 2.03128
            dataset.server_models[model_id]["height"] = 1.0
        client, server = self.materialize(dataset, with_server=True)
        report = audit_collision(client, server)
        self.assertIs(report["ok"], False)
        mismatches = [f for f in report["findings"] if f["kind"] == "server_mismatch"]
        self.assertEqual({(f["modelId"], f["field"]) for f in mismatches}, {
            (ZANDALARI_MALE_MODEL, "CollisionWidth"),
            (ZANDALARI_MALE_MODEL, "CollisionHeight"),
            (ZANDALARI_FEMALE_MODEL, "CollisionWidth"),
            (ZANDALARI_FEMALE_MODEL, "CollisionHeight"),
        })
        for finding in mismatches:
            self.assertEqual(finding["severity"], "error")
            self.assertEqual(finding["raceId"], 12)
            self.assertEqual(finding["kind"], "server_mismatch")
            self.assertIsNone(finding["expectedRange"])
            self.assertIn("serverValue", finding)
            self.assertIn("server", finding["message"])
            self.assertIn(str(finding["modelId"]), finding["message"])
            self.assertIn(finding["field"], finding["message"])
            self.assertAlmostEqual(finding["serverValue"], 2.03128 if finding["field"] == "CollisionWidth" else 1.0, places=4)
        by_key = {(f["modelId"], f["field"]): f for f in mismatches}
        self.assertAlmostEqual(by_key[(ZANDALARI_MALE_MODEL, "CollisionWidth")]["value"], 0.6111, places=4)
        self.assertAlmostEqual(by_key[(ZANDALARI_FEMALE_MODEL, "CollisionHeight")]["value"], 2.427, places=3)

        status, out, _ = self.run_cli(["--client-dbc", str(client), "--server-cmd-dbc", str(server)])
        self.assertEqual(status, 1)
        self.assertIn("ERROR race=12 male display=141225 model=112882 CollisionWidth=0.6111 "
                      "server model 112882: CollisionWidth=2.03128 differs from client 0.6111", out)

    def test_server_scale_tolerance_and_missing_server_row(self):
        dataset = Dataset()
        dataset.mirror_server()
        # Within tolerance: +5e-5 must pass; the scale is compared too.
        dataset.server_models[NORMAL_MALE_MODEL]["width"] += 5e-5
        dataset.server_models[200028]["scale"] = 1.25  # race 14 male model
        del dataset.server_models[200040]  # race 20 male model missing on the server
        client, server = self.materialize(dataset, with_server=True)
        report = audit_collision(client, server)
        mismatches = [f for f in report["findings"] if f["kind"] == "server_mismatch"]
        self.assertEqual({(f["modelId"], f["field"]) for f in mismatches},
                         {(200028, "ModelScale"), (200040, "link")})
        scale = next(f for f in mismatches if f["field"] == "ModelScale")
        self.assertEqual(scale["value"], 1.0)
        self.assertEqual(scale["serverValue"], 1.25)
        self.assertIn("ModelScale", scale["message"])
        missing = next(f for f in mismatches if f["field"] == "link")
        self.assertIsNone(missing["expectedRange"])
        self.assertIn("200040", missing["message"])
        self.assertIn("missing", missing["message"])
        self.assertIn("server", missing["message"])

        # Matching server: no server_mismatch at all, only the Vulpera warning remains.
        same = Dataset()
        same.mirror_server()
        same_client, same_server = self.materialize(same, with_server=True)
        same_report = audit_collision(same_client, same_server)
        self.assertIs(same_report["ok"], True)
        self.assertEqual({f["kind"] for f in same_report["findings"]}, {"out_of_range"})
        self.assertEqual({f["raceId"] for f in same_report["findings"]}, {74})

    # 4b. pre-existing short-race baseline: the exact (modelId, field, value) is a warning;
    #     another value or another out-of-range field on the same allowlisted model is an error.
    def test_known_preexisting_out_of_range_allowlist(self):
        model_id = 901282  # race 48 male; legacy height 1.607 is in the allowlist
        baseline = KNOWN_PREEXISTING_OUT_OF_RANGE[(model_id, "CollisionHeight")]
        dataset = Dataset()
        dataset.displays[dataset.races[48]["male"]]["model"] = model_id
        dataset.models[model_id] = {"scale": 1.0, "width": 0.6, "height": baseline,
                                   "mountHeight": 0.0}
        client, _ = self.materialize(dataset)
        report = audit_collision(client)
        findings = [f for f in report["findings"] if f["modelId"] == model_id]
        self.assertEqual(len(findings), 1)
        self.assertEqual(findings[0]["severity"], "warning")
        self.assertEqual(findings[0]["kind"], "out_of_range")
        self.assertEqual(findings[0]["field"], "CollisionHeight")
        self.assertEqual(findings[0]["raceId"], 48)
        self.assertTrue(findings[0]["message"].startswith("known pre-existing exception:"),
                        findings[0]["message"])
        self.assertIn("CollisionHeight=1.607 not in [1.8, 2.541]", findings[0]["message"])
        self.assertIs(report["ok"], True)
        self.assertEqual(report["preexistingExceptions"], ["901282:CollisionHeight"])
        self.assertEqual(report["serverDrift"], [])

        # counterexample 1: same model and field, value off the baseline -> error
        regressed = copy.deepcopy(dataset)
        regressed.models[model_id]["height"] = 1.528  # allowlisted for another model only
        client, _ = self.materialize(regressed)
        report = audit_collision(client)
        findings = [f for f in report["findings"] if f["modelId"] == model_id]
        self.assertEqual(len(findings), 1)
        self.assertEqual(findings[0]["severity"], "error")
        self.assertFalse(findings[0]["message"].startswith("known pre-existing exception:"))
        self.assertIs(report["ok"], False)
        self.assertEqual(report["preexistingExceptions"], [])

        # counterexample 2: allowlisted model, another out-of-range field -> error
        other_field = copy.deepcopy(dataset)
        other_field.models[model_id]["width"] = 0.2
        client, _ = self.materialize(other_field)
        report = audit_collision(client)
        width = [f for f in report["findings"]
                 if f["modelId"] == model_id and f["field"] == "CollisionWidth"]
        self.assertEqual(len(width), 1)
        self.assertEqual(width[0]["severity"], "error")
        self.assertEqual(width[0]["message"].split(" ")[0], "CollisionWidth=0.2")
        height = [f for f in report["findings"]
                  if f["modelId"] == model_id and f["field"] == "CollisionHeight"]
        self.assertEqual(height[0]["severity"], "warning")
        self.assertIs(report["ok"], False)
        self.assertEqual(report["preexistingExceptions"], ["901282:CollisionHeight"])

    # 4c. pre-existing client/server drift baseline: the exact (client, server) pair is a
    #     warning; any other value or model stays an error and --strict-warnings still exits 1.
    def test_known_server_drift_allowlist(self):
        dataset = Dataset()
        dataset.mirror_server()
        drift_model = FOX_MALE_MODEL  # 901305: CollisionWidth (client 2.03128, server 0.7778)
        client_width, server_width = KNOWN_SERVER_DRIFT[(drift_model, "CollisionWidth")]
        self.assertAlmostEqual(dataset.models[drift_model]["width"], client_width, places=4)
        dataset.server_models[drift_model]["width"] = server_width
        client, server = self.materialize(dataset, with_server=True)
        report = audit_collision(client, server)
        drift = [f for f in report["findings"]
                 if f["modelId"] == drift_model and f["kind"] == "server_mismatch"]
        self.assertEqual(len(drift), 1)
        self.assertEqual(drift[0]["severity"], "warning")
        self.assertEqual(drift[0]["field"], "CollisionWidth")
        self.assertTrue(drift[0]["message"].startswith("known pre-existing drift:"),
                        drift[0]["message"])
        self.assertAlmostEqual(drift[0]["value"], client_width, places=4)
        self.assertAlmostEqual(drift[0]["serverValue"], server_width, places=4)
        self.assertIs(report["ok"], True)
        self.assertEqual(report["serverDrift"], ["901305:CollisionWidth"])
        self.assertEqual(report["preexistingExceptions"], [])
        self.assertEqual({f["raceId"] for f in report["findings"]}, {74})
        status, out, _ = self.run_cli(["--client-dbc", str(client), "--server-cmd-dbc",
                                       str(server), "--strict-warnings"])
        self.assertEqual(status, 1)
        self.assertIn("WARNING race=74 male display=901300 model=901305 CollisionWidth=2.03128 "
                      "known pre-existing drift:", out)

        # counterexample: a server value only slightly off the baseline is an error
        stray = copy.deepcopy(dataset)
        stray.server_models[drift_model]["width"] = 0.78
        client, server = self.materialize(stray, with_server=True)
        report = audit_collision(client, server)
        drift = [f for f in report["findings"]
                 if f["modelId"] == drift_model and f["kind"] == "server_mismatch"]
        self.assertEqual(len(drift), 1)
        self.assertEqual(drift[0]["severity"], "error")
        self.assertFalse(drift[0]["message"].startswith("known pre-existing drift:"))
        self.assertIs(report["ok"], False)
        self.assertEqual(report["serverDrift"], [])

        # counterexample: the same server value on another model is not covered
        other_model = copy.deepcopy(dataset)
        other_model.server_models[FOX_FEMALE_MODEL]["width"] = server_width
        other_model.models[FOX_FEMALE_MODEL]["width"] = 0.6  # in range, so only the mismatch
        client, server = self.materialize(other_model, with_server=True)
        report = audit_collision(client, server)
        mismatch = [f for f in report["findings"]
                    if f["modelId"] == FOX_FEMALE_MODEL and f["kind"] == "server_mismatch"]
        self.assertEqual(len(mismatch), 1)
        self.assertEqual(mismatch[0]["severity"], "error")
        self.assertFalse(mismatch[0]["message"].startswith("known pre-existing drift:"))
        self.assertIs(report["ok"], False)
        self.assertEqual(report["serverDrift"], ["901305:CollisionWidth"])

    # 5. broken chains are missing_chain errors that name the break point and the id
    def test_missing_model_row(self):
        dataset = Dataset()
        del dataset.models[ZANDALARI_MALE_MODEL]
        client, _ = self.materialize(dataset)
        report = audit_collision(client)
        self.assertIs(report["ok"], False)
        self.assertEqual(report["modelsChecked"], 39)
        broken = [f for f in report["findings"] if f["kind"] == "missing_chain"]
        self.assertEqual(len(broken), 1)
        finding = broken[0]
        self.assert_finding_shape(finding)
        self.assertEqual(finding["severity"], "error")
        self.assertEqual((finding["raceId"], finding["gender"]), (12, "male"))
        self.assertEqual(finding["displayId"], ZANDALARI_MALE_DISPLAY)
        self.assertEqual(finding["modelId"], ZANDALARI_MALE_MODEL)
        self.assertEqual(finding["field"], "link")
        self.assertEqual(finding["value"], ZANDALARI_MALE_MODEL)
        self.assertIsNone(finding["expectedRange"])
        self.assertIn(str(ZANDALARI_MALE_MODEL), finding["message"])
        self.assertIn("CreatureModelData", finding["message"])
        status, out, _ = self.run_cli(["--client-dbc", str(client)])
        self.assertEqual(status, 1)
        self.assertIn("ERROR race=12 male display=141225 model=112882", out)
        self.assertIn("link=112882", out)
        self.assertIn("CreatureModelData", out)

    def test_missing_display_row(self):
        dataset = Dataset()
        del dataset.displays[ZANDALARI_FEMALE_DISPLAY]
        client, _ = self.materialize(dataset)
        report = audit_collision(client)
        broken = [f for f in report["findings"] if f["kind"] == "missing_chain"]
        self.assertEqual(len(broken), 1)
        finding = broken[0]
        self.assert_finding_shape(finding)
        self.assertEqual((finding["severity"], finding["raceId"], finding["gender"]),
                         ("error", 12, "female"))
        self.assertEqual(finding["displayId"], ZANDALARI_FEMALE_DISPLAY)
        self.assertIsNone(finding["modelId"])
        self.assertEqual((finding["field"], finding["value"]), ("link", ZANDALARI_FEMALE_DISPLAY))
        self.assertIn(str(ZANDALARI_FEMALE_DISPLAY), finding["message"])
        self.assertIn("CreatureDisplayInfo", finding["message"])
        self.assertEqual(report["modelsChecked"], 39)

    def test_missing_race_row_and_zero_ids(self):
        dataset = Dataset()
        del dataset.races[13]
        client, _ = self.materialize(dataset)
        report = audit_collision(client)
        broken = [f for f in report["findings"] if f["kind"] == "missing_chain"]
        self.assertEqual({(f["raceId"], f["gender"]) for f in broken}, {(13, "male"), (13, "female")})
        for finding in broken:
            self.assertEqual((finding["severity"], finding["field"]), ("error", "link"))
            self.assertIsNone(finding["displayId"])
            self.assertIsNone(finding["modelId"])
            self.assertIn("ChrRaces", finding["message"])
            self.assertIn("13", finding["message"])
        self.assertEqual(report["racesChecked"], 20)
        self.assertEqual(report["modelsChecked"], 38)

        zero_display = Dataset()
        zero_display.races[13]["male"] = 0
        client, _ = self.materialize(zero_display)
        report = audit_collision(client)
        broken = [f for f in report["findings"] if f["kind"] == "missing_chain"]
        self.assertEqual(len(broken), 1)
        finding = broken[0]
        self.assertEqual((finding["raceId"], finding["gender"], finding["displayId"]), (13, "male", 0))
        self.assertIsNone(finding["modelId"])
        self.assertEqual((finding["field"], finding["value"]), ("link", 0))
        self.assertIn("display", finding["message"].lower())
        self.assertIn("model_m", finding["message"])

        zero_model = Dataset()
        zero_model.displays[150026]["model"] = 0  # race 13 male display
        client, _ = self.materialize(zero_model)
        report = audit_collision(client)
        broken = [f for f in report["findings"] if f["kind"] == "missing_chain"]
        self.assertEqual(len(broken), 1)
        finding = broken[0]
        self.assertEqual((finding["raceId"], finding["gender"], finding["displayId"]), (13, "male", 150026))
        self.assertEqual((finding["modelId"], finding["field"], finding["value"]), (0, "link", 0))
        self.assertIn("ModelId", finding["message"])
        self.assertIn("CreatureDisplayInfo", finding["message"])

    # 6. closed range boundaries pass, one step outside fails
    def test_range_boundaries(self):
        cases = (
            ("CollisionWidth", "width", (0.417, 0.867), (0.4169, 0.8671)),
            ("CollisionHeight", "height", (1.8, 2.541), (1.799, 2.5411)),
        )
        for field, key, passing, failing in cases:
            for value in passing:
                with self.subTest(field=field, value=value, expected="pass"):
                    dataset = Dataset()
                    dataset.models[NORMAL_MALE_MODEL][key] = value
                    client, _ = self.materialize(dataset)
                    report = audit_collision(client)
                    offending = [f for f in report["findings"] if f["modelId"] == NORMAL_MALE_MODEL]
                    self.assertEqual(offending, [], f"{field}={value} must be accepted")
                    self.assertIs(report["ok"], True)
            for value in failing:
                with self.subTest(field=field, value=value, expected="fail"):
                    dataset = Dataset()
                    dataset.models[NORMAL_MALE_MODEL][key] = value
                    client, _ = self.materialize(dataset)
                    report = audit_collision(client)
                    offending = [f for f in report["findings"] if f["modelId"] == NORMAL_MALE_MODEL]
                    self.assertEqual(len(offending), 1)
                    finding = offending[0]
                    self.assert_finding_shape(finding)
                    self.assertEqual((finding["severity"], finding["kind"], finding["field"], finding["raceId"]),
                                     ("error", "out_of_range", field, 13))
                    self.assertAlmostEqual(finding["value"], value, places=4)
                    self.assertEqual(finding["expectedRange"], list(RANGES[field]))
                    self.assertIs(report["ok"], False)

        # The constants themselves are the contract from the technical design.
        self.assertEqual(RANGES, {"CollisionWidth": (0.417, 0.867),
                                  "CollisionHeight": (1.8, 2.541)})
        self.assertEqual(KNOWN_EXCEPTION_RACES, {74})

    # 7. the playable race list is the union of the batch manifests, not a copied list
    def test_load_custom_race_ids_union(self):
        self.assertEqual(load_custom_race_ids(), EXPECTED_RACE_IDS)
        self.assertEqual(len(load_custom_race_ids()), 20)
        self.assertEqual(load_custom_race_ids(Path(__file__).resolve().parent / "batches"),
                         EXPECTED_RACE_IDS)
        with tempfile.TemporaryDirectory() as tmp:
            directory = Path(tmp)
            (directory / "p1.json").write_text(json.dumps({"races": [13, 12]}), encoding="utf-8")
            (directory / "p2.json").write_text(json.dumps({"races": [12, 74, 20]}), encoding="utf-8")
            (directory / "notes.json").write_text(json.dumps({"races": [999]}), encoding="utf-8")
            self.assertEqual(load_custom_race_ids(directory), [12, 13, 20, 74])
            (directory / "p3.json").write_text(json.dumps({"title": "no races"}), encoding="utf-8")
            with self.assertRaises(ValueError):
                load_custom_race_ids(directory)
        empty = self.root / "empty-batches"
        empty.mkdir()
        with self.assertRaises(FileNotFoundError):
            load_custom_race_ids(empty)

    # 8. argument / IO / malformed DBC problems return exit code 2
    def test_cli_argument_and_io_errors_return_2(self):
        status, _, _ = self.run_cli([])
        self.assertEqual(status, 2)
        status, _, err = self.run_cli(["--client-dbc", str(self.root / "absent")])
        self.assertEqual(status, 2)
        self.assertIn("error:", err.lower())
        status, _, _ = self.run_cli(["--client-dbc", str(self.root), "--bogus-flag"])
        self.assertEqual(status, 2)

        client, _ = self.materialize(Dataset())
        status, _, err = self.run_cli(["--client-dbc", str(client),
                                       "--server-cmd-dbc", str(self.root / "no-server.dbc")])
        self.assertEqual(status, 2)
        self.assertIn("error:", err.lower())

        corrupt = Dataset()
        bad_client, _ = self.materialize(corrupt)
        (bad_client / "CreatureModelData.dbc").write_bytes(b"NOTWDBC" + b"\x00" * 32)
        with self.assertRaises(ValueError):
            audit_collision(bad_client)
        status, _, err = self.run_cli(["--client-dbc", str(bad_client)])
        self.assertEqual(status, 2)
        self.assertIn("WDBC", err)

        truncated = Dataset()
        trunc_client, _ = self.materialize(truncated)
        data = models_bytes(truncated.models)
        (trunc_client / "CreatureModelData.dbc").write_bytes(data[:len(data) // 2])
        status, _, err = self.run_cli(["--client-dbc", str(trunc_client)])
        self.assertEqual(status, 2)
        self.assertIn("error:", err.lower())


if __name__ == "__main__":
    unittest.main(verbosity=2)

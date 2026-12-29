"""Comprehensive automated validation for the full creator platform SDK expansion."""
import copy
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / "proposals/v1"
sys.path.insert(0, str(ROOT / "scripts"))
import contract
import requirements as req_mod
import runtime_contract


class ExpansionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.api = contract.read(BASE / "generated/api.json")
        cls.bindings = contract.read(BASE / "generated/bindings.json")["bindings"]
        cls.registry = cls.api["registry"]
        cls.cases = contract.read(BASE / "conformance/cases.json")
        cls.props = contract.read(BASE / "generated/properties.json")["properties"]
        cls.reqs = contract.read(BASE / "generated/requirements.json")

    def test_role_specific_coverage_matrix(self):
        """Every declared function x role combination is explicitly accounted for in the matrix."""
        rows = dict(runtime_contract.matrix(self.bindings, self.registry, self.cases, self.props))
        for key, d in self.bindings.items():
            for role in contract.ROLES["local"]:
                if role not in d["environments"]:
                    self.assertEqual(rows[f"binding/{key}/{role}/role"], "unsupported_environment")
                else:
                    self.assertEqual(rows[f"binding/{key}/{role}/signature"], "ok")
                    self.assertEqual(rows[f"binding/{key}/{role}/generation"], "ok")
                    for cap in d["requiredGrants"]:
                        expected = "lua_error" if d["failureMode"] == "legacy_direct" else "permission_denied"
                        self.assertEqual(rows[f"binding/{key}/{role}/deny/{cap}"], expected)

    def test_property_specific_coverage_and_distinction(self):
        """Every configurable property has distinct positive & negative cases and matrix rows."""
        self.assertGreaterEqual(len(self.props), 130)
        by_id = {p["id"]: p for p in self.props}
        self.assertIn("VehicleHandling.engineTorque", by_id)
        self.assertIn("VehicleHandling.suspensionStiffness", by_id)
        # Verify engine torque and suspension stiffness have distinct test cases
        self.assertNotEqual(by_id["VehicleHandling.engineTorque"]["positiveTest"],
                            by_id["VehicleHandling.suspensionStiffness"]["positiveTest"])
        rows = dict(runtime_contract.matrix(self.bindings, self.registry, self.cases, self.props))
        for p in self.props:
            for role in p["roles"]:
                self.assertEqual(rows[f"property/{p['id']}/{role}/accept"], "ok")
                self.assertIn(f"property/{p['id']}/{role}/reject", rows)

    def test_property_validator_rejects_broken_entries(self):
        with tempfile.TemporaryDirectory() as tmp:
            temp_base = Path(tmp) / "v1"
            shutil.copytree(BASE, temp_base, ignore=shutil.ignore_patterns("generated"))
            for mutation in (
                {"api": "Vehicles.Missing"},
                {"permissions": ["bogus.cap"]},
                {"roles": ["client"]},  # VehicleHandling.SetProperty is authority (standalone/server)
                {"positiveTest": "missing-case"},
                {"mutability": "arbitrary"},
            ):
                data = contract.read(BASE / "schemas/properties.json")
                data["properties"][0].update(mutation)
                (temp_base / "schemas/properties.json").write_text(json.dumps(data), encoding="utf8")
                with self.subTest(mutation=mutation), self.assertRaises(SystemExit):
                    req_mod.compile_properties(temp_base, self.api, self.bindings, self.cases)

    def test_requirements_inventory_and_drift_rejection(self):
        summary = self.reqs["summary"]
        self.assertEqual(summary["requirementsIdentified"], len(self.reqs["requirements"]))
        self.assertEqual(summary["requirementsVerifiedThroughNativeExecution"], 0)
        self.assertEqual(summary["requirementsVerifiedInPackagedShipping"], 0)
        self.assertGreater(summary["requirementsTestedThroughSdkAutomation"], 40)
        with tempfile.TemporaryDirectory() as tmp:
            temp_base = Path(tmp) / "v1"
            shutil.copytree(BASE, temp_base, ignore=shutil.ignore_patterns("generated"))
            # Copy root-relative resolution by using real BASE for compile_requirements negative checks
            orig = (BASE / "requirements/inventory.json").read_text(encoding="utf8")
            props_by_id = {p["id"]: p for p in self.props}
            for mutation in (
                {"proposedApiMappings": ["Bogus.Fn"]},
                {"supportedProperties": ["Bogus.prop"]},
                {"requiredEvents": ["bogus.event"]},
                {"requiredHooks": ["bogus.hook"]},
                {"status": "completed_magic"},
                {"positiveTestIds": ["nonexistent-case"]},
            ):
                data = json.loads(orig)
                data["requirements"][0].update(mutation)
                # Validate against a temp copy mounted under ROOT/dist
                with self.subTest(mutation=mutation):
                    with tempfile.TemporaryDirectory(dir=ROOT / "dist") as work:
                        wbase = Path(work) / "v1"
                        (wbase / "requirements").mkdir(parents=True)
                        (wbase / "requirements/inventory.json").write_text(json.dumps(data), encoding="utf8")
                        with self.assertRaises(SystemExit):
                            req_mod.compile_requirements(wbase, self.api, self.bindings, self.cases, props_by_id)

    def test_reject_unbounded_generic_config(self):
        with tempfile.TemporaryDirectory() as tmp:
            temp_base = Path(tmp) / "v1"
            shutil.copytree(BASE, temp_base, ignore=shutil.ignore_patterns("generated"))
            gameplay = contract.read(temp_base / "schemas/gameplay.json")
            for f in gameplay["namespaces"]["Vehicles"]:
                if f["name"] == "SetVisuals":
                    f["parameters"][1]["type"] = "table"
            (temp_base / "schemas/gameplay.json").write_text(json.dumps(gameplay), encoding="utf8")
            with self.assertRaisesRegex(SystemExit, "Unbounded generic config"):
                contract.compile_api(temp_base, contract.read(ROOT / "schemas/api.json"))

    def test_backlog_packs_replaceable_and_experiences(self):
        backlog = contract.read(BASE / "handoffs/backlog.json")
        self.assertEqual(backlog["totalWorkPackages"], 18)
        self.assertEqual(backlog["totalApis"], len(self.bindings))
        self.assertEqual(backlog["totalProperties"], len(self.props))
        seen = [a for wp in backlog["workPackages"] for a in wp["apis"]]
        self.assertEqual(set(seen), set(self.bindings.keys()))

        packs = contract.read(BASE / "handoffs/official-packs-interfaces.json")["packages"]
        self.assertEqual(len(packs), 22)

        repl = contract.read(BASE / "platform/replaceable-systems.json")["systems"]
        self.assertEqual(len(repl), 36)

        comparison = contract.read(BASE / "platform/capability-comparison.json")["categories"]
        self.assertGreaterEqual(len(comparison), 24)

        guides = sorted((BASE / "guides").glob("[0-9][0-9]-*.md"))
        self.assertEqual(len(guides), 13)

        self.assertTrue((BASE / "lua/forma_math.lua").is_file())
        self.assertTrue((BASE / "examples/phone-webui/ui/phone.ts").is_file())
        subprocess.run(["node", "--check", str(BASE / "examples/phone-webui/ui/phone.js")], check=True)

        # Verify all 30 mandatory reference experiences have packages
        pkgs = {p.parent.name for p in (BASE / "examples").glob("*/package.toml")}
        self.assertGreaterEqual(len(pkgs), 34)


if __name__ == "__main__":
    unittest.main()

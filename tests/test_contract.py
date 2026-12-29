"""Static compatibility, generation and negative contract checks."""
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / "contract/v1"
sys.path.insert(0, str(ROOT / "scripts"))
import contract as c


def current():
    return c.read(BASE / "foundation.json")


def links(text, directory):
    for target in re.findall(r"\]\(([^)]+)\)", text):
        if "://" not in target:
            c.require((directory / target.split("#")[0]).exists(), target)


class ContractTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.base = Path(temp.name) / "v1"
        shutil.copytree(BASE, self.base, ignore=shutil.ignore_patterns("generated"))

    def mutate(self, file, change):
        path = self.base / file
        data = c.read(path)
        change(data)
        path.write_text(json.dumps(data), encoding="utf8")
        try:
            with self.assertRaises(SystemExit):
                c.compile_api(self.base, current())
        finally:
            shutil.copyfile(BASE / file, path)

    def test_current(self):
        c.baseline(ROOT, current())
        subprocess.run([sys.executable, str(ROOT / "scripts/generate.py"), "--check"], check=True)

    def test_current_breakage(self):
        for mutate in (lambda fs: fs.pop(), lambda fs: fs[0].update(returns="integer"),
                       lambda fs: fs[0].update(name="end"), lambda fs: fs.append(fs[0]),
                       lambda fs: fs[0].update(description="")):
            api = current()
            mutate(api["namespaces"]["Log"])
            with self.assertRaises(SystemExit):
                c.baseline(ROOT, api)

    def test_duplicate_json(self):
        with self.assertRaises(SystemExit):
            json.loads('{"x":{"id":1,"id":2}}', object_pairs_hook=c.unique)

    def test_duplicate_namespace(self):
        shutil.copyfile(BASE / "schemas/core.json", self.base / "schemas/copy.json")
        with self.assertRaises(SystemExit):
            c.compile_api(self.base, current())

    def test_duplicate_function(self):
        self.mutate("schemas/core.json", lambda d: d["namespaces"]["Events"].append(d["namespaces"]["Events"][0]))

    def test_metadata(self):
        for k, bad in dict(name="bad-name", description=" ", returns="Unknown",
                           example="", capability="admin.root", status="finished",
                           nativeStatus="verified", milestone="0.2", environments=["shared"],
                           related=["Log.Missing"], feature="missing").items():
            with self.subTest(field=k):
                self.mutate("schemas/core.json", lambda d: d["namespaces"]["Events"][0].update({k: bad}))
        self.mutate("schemas/core.json", lambda d: d["namespaces"]["Events"][0].pop("nativeStatus"))
        self.mutate("compatibility/capabilities.json", lambda d: d.append("Bad..name"))
        self.mutate("compatibility/features.json", lambda d: d.update(core="^0.1"))

    def test_parameters(self):
        for update in (dict(name="callback"), dict(name="repeat"), dict(name="3abc"),
                       dict(type="string||number"), dict(optional=True), dict(default=1)):
            self.mutate("schemas/core.json", lambda d: d["namespaces"]["Events"][0]["parameters"][0].update(update))
        self.mutate("schemas/core.json", lambda d: d["namespaces"]["Config"][0]["parameters"][1].update(type="boolean",default=1))

    def test_bad_types(self):
        for group, name, value in [
            ("aliases","FormaPayload","FormaPayload[]"), ("aliases","FormaPayload","table<integer,string>"),
            ("enums","FormaMode",["a","a"]), ("enums","FormaMode",[]),
            ("callbacks","FormaEventCallback","fun(payload:)"),
            ("callbacks","FormaEventCallback","fun(end: string)"),
            ("callbacks","FormaEventCallback","string"),
            ("types","FormaVector2",{"x":"Unknown"})]:
            with self.subTest(value=value):
                self.mutate("schemas/types.json",lambda d: d[group].update({name:value}))

    def test_deterministic(self):
        a = c.build(self.base, current())
        self.assertEqual(a, c.build(self.base, current()))
        for name, content in a.items():
            self.assertEqual(content.encode(), (BASE / "generated" / name).read_bytes())

    def test_stale(self):
        # Keep all writes inside this test's temporary folder.
        root = self.base / "checkout"
        shutil.copytree(BASE, root / "contract/v1")
        path = root / "contract/v1/generated/reference.md"
        path.write_text("stale")
        with self.assertRaisesRegex(SystemExit,"Regenerate"):
            c.generate(root, current(), True, None)

    def test_links(self):
        for path in ROOT.rglob("*.md"):
            if path.relative_to(ROOT).parts[0] in ("history","dist"): continue
            links(path.read_text(encoding="utf8"), path.parent)
        with self.assertRaises(SystemExit):
            links("[bad](absent.md)", self.base)

    def test_references(self):
        api, catalog = c.compile_api(BASE, current())
        with self.assertRaises(SystemExit):
            c.references("Forma.Player.Bogus()", catalog)
        for file in (ROOT / "lua/examples").glob("*.lua"):
            for key in c.references(file.read_text(), catalog):
                self.assertEqual(catalog[key]["milestone"], "1.0.0")
        profiles = c.read(BASE / "examples/profiles.json")["packages"]
        import creator
        creator.specialize(api["registry"],catalog)
        inventory = c.example_inventory(BASE/"examples",catalog,sorted((BASE/"examples").rglob("*.lua")),api["registry"])
        for package in (BASE / "examples").glob("*/package.toml"):
            text = package.read_text()
            caps = json.loads(re.search(r"capabilities = (.*)", text)[1])
            used = set()
            for script in package.parent.rglob("*.lua"):
                role = profiles[package.parent.name][script.parent.name]
                used.update(inventory[script.relative_to(BASE / "examples").as_posix()]["capabilities"])
                for key in c.references(script.read_text(), catalog):
                    self.assertIn(role, catalog[key]["environments"], key)
                    used.add(catalog[key]["capability"])
            self.assertEqual(set(caps), used)

    def test_optional_features(self):
        api, catalog = c.compile_api(BASE, current())
        f = catalog["Events.On"]
        f.update(overloads=["fun(x: string): boolean"], additionalReturns=["integer"],
                 status="deprecated", deprecated="Use Once")
        c.signature(f, c.validate_types(api))
        lua, doc = c.render(api)
        self.assertIn("---@overload fun(x: string): boolean", lua)
        self.assertIn("---@deprecated Use Once", lua)
        self.assertIn("Returns `integer`", doc)

    def test_direct_calls(self):
        _, catalog = c.compile_api(BASE, current())
        code = """
        -- Forma.Bad.Call()
        local s = [=[Forma.Bad.Call()]=]
        Forma . Events . On("x",function(a,b)
            if a then Forma.Log.Info("a,b") end
        end)
        """
        self.assertEqual(c.references(code, catalog), ["Events.On", "Log.Info"])
        for invalid in ("Forma.Events.On('x')", "Forma.Log.Info('x',2)", "Forma.Events:On(x,y)",
                        "Forma.Maps.Find()", "Forma . Ghost . Call()"):
            with self.subTest(invalid=invalid), self.assertRaises(SystemExit):
                c.references(invalid, catalog)

    def test_role_availability(self):
        _, catalog = c.compile_api(BASE, current())
        self.assertEqual(catalog["Database.Execute"]["minimumRuntime"], {"server":"1.0.0"})
        self.assertEqual(catalog["Events.On"]["minimumRuntime"]["standalone"], "1.0.0")
        self.assertEqual(catalog["Previews.Apply"]["minimumRuntime"]["client"], "1.0.0")
        self.assertEqual(catalog["Previews.Apply"]["feature"], "composition")
        self.assertEqual(catalog["Travel.Transfer"]["requiredFeatures"]["server"],
                         ["admission", "core", "identity", "network", "travel"])
        self.mutate("compatibility/dependencies.json", lambda d: d.update(network=["travel"]))
        self.mutate("compatibility/dependencies.json", lambda d: d.update(travel=["unknown"]))

    def test_example_profiles(self):
        for file, before, after in (
            ("hunt/package.toml", "^1.0.0", "^0.5.0"),
            ("store/package.toml", "network.server", "network.client"),
            ("airport/client/main.lua", "Forma.UI.Select", "Forma.Bad.Select"),
            ("01-hello.lua", "Forma.Log.Info", "Forma.Identity.Resolve"),
        ):
            path = self.base / "examples" / file
            original = path.read_text(encoding="utf8")
            path.write_text(original.replace(before, after), encoding="utf8")
            with self.subTest(file=file), self.assertRaises(SystemExit):
                c.build(self.base, current())
            path.write_text(original, encoding="utf8")

    def test_evidence_roles(self):
        # Synthetic records stay in memory and never enter the native report.
        _, catalog = c.compile_api(BASE, current())
        f = catalog["Events.On"]
        records = [dict(environment=role,runtime=f["minimumRuntime"][role],commit="a"*40,
                        binding="fixture",test="fixture") for role in f["environments"]]
        f.update(nativeStatus="verified", evidence=records[:1])
        with self.assertRaises(SystemExit):
            c.check_evidence("Events.On", f)
        f.update(nativeStatus="partially_supported")
        c.check_evidence("Events.On", f)
        f.update(nativeStatus="verified", evidence=records)
        c.check_evidence("Events.On", f)
        for invalid in ("0.2.0", "0.07.0", "2.0.0"):
            records[-1]["runtime"] = invalid
            with self.assertRaises(SystemExit):
                c.check_evidence("Events.On", f)

    def test_legacy_metadata(self):
        self.mutate("compatibility/legacy.json", lambda d: d["Log.Info"].update(nativeStatus="verified"))
        self.mutate("compatibility/legacy.json", lambda d: d["Log.Info"].update(returns="string"))
        self.mutate("compatibility/legacy.json", lambda d: d["Log.Info"].update(behaviour=" "))
        self.mutate("compatibility/legacy.json", lambda d: d["Log.Info"].update(errors=["undefined"]))
        _, catalog = c.compile_api(BASE, current())
        self.assertEqual(catalog["Commands.Execute"]["parameters"][-1]["default"], [])

    def test_handoff_drift(self):
        import framework
        _, catalog = c.compile_api(self.base,current())
        catalog['Timers.SetTimeout']['parameters'][0]['type']='number'
        with self.assertRaisesRegex(SystemExit, "foundation drift"):
            framework.reconcile(self.base,catalog)

    def test_fixture_contract(self):
        path = self.base / "conformance/cases.json"
        for bad in (dict(environment="shared"),dict(api="Ghost.Call"),dict(error="made_up"),
                    dict(capabilities=[]),dict(expected=""),dict(id="core-02")):
            cases = c.read(BASE / "conformance/cases.json")
            cases[0].update(bad)
            path.write_text(json.dumps(cases), encoding="utf8")
            with self.subTest(case=bad), self.assertRaises(SystemExit):
                c.build(self.base, current())

    def test_removed_api(self):
        api, catalog = c.compile_api(BASE, current())
        catalog["Debug.Trace"]["status"] = "removed"
        lua, doc = c.render(api)
        self.assertNotIn("function Forma.Debug.Trace(", lua)
        self.assertIn("Removed.", doc)
        with self.assertRaises(SystemExit):
            c.references("Forma.Debug.Trace('x',1)", catalog)

    def test_pre_one_ranges(self):
        for spec, last, excluded in (("^0.1.0", "0.1.99", "0.2.0"),
                                     ("^0.10.0", "0.10.9", "0.11.0"),
                                     ("^0.0.3", "0.0.3", "0.0.4"),
                                     ("^1.2.0", "1.99.9", "2.0.0")):
            lower, upper = c.caret_bounds(spec)
            self.assertTrue(lower <= c.version(last) < upper)
            self.assertEqual(upper, c.version(excluded))
        for invalid in ("^0.1", "^0.01.0", "0.1.0", "^0.1.x"):
            with self.assertRaises(SystemExit):
                c.caret_bounds(invalid)

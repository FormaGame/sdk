"""Validation and proposal compilation. All paths are relative to the checkout."""
from pathlib import Path
import hashlib
import json
import re
import subprocess
from collections import Counter
import lua_calls

KEYWORDS = set("and break do else elseif end false for function goto if in local nil not or repeat return then true until while".split())
PRIMITIVES = set("number integer boolean nil table string".split())
ROLES = dict(local=["standalone", "client", "server"], presentation=["standalone", "client"],
             authority=["standalone", "server"], server=["server"], client=["client"])
COMMON = "invalid_arguments permission_denied unsupported_environment unavailable resource_stopping budget_exceeded".split()


def require(ok, message):
    if not ok:
        raise SystemExit(str(message))


def unique(pairs):
    result = {}
    for name, value in pairs:
        require(name not in result, "Duplicate key " + name)
        result[name] = value
    return result


def read(path):
    return json.loads(path.read_text(encoding="utf8"), object_pairs_hook=unique,
                      parse_constant=lambda value: require(False, value))


def syntax(directory, compiler):
    if compiler:
        version = subprocess.check_output([compiler, "-v"], stderr=subprocess.STDOUT)
        require(version.startswith(b"Lua 5.4."), "Expected Lua 5.4")
        for path in sorted(directory.rglob("*.lua")):
            subprocess.run([compiler, "-p", str(path)], check=True)


def shape(value, rule, path):
    """Evaluate the subset used by module.schema.json after selecting the branch."""
    if "enum" in rule:
        require(value in rule["enum"], path)
    kind = rule.get("type")
    if not kind:
        return
    require(type(value) == dict(string=str, object=dict, array=list, boolean=bool)[kind], path)
    if kind == "string":
        require(len(value.strip()) >= rule["minLength"] and '\n' not in value, path)
    if kind == "array":
        for i, item in enumerate(value):
            shape(item, rule["items"], f"{path}[{i}]")
    if kind == "object":
        require(set(rule.get("required", [])) <= value.keys(), path + " incomplete")
        for key, item in value.items():
            child = rule.get("properties", {}).get(key, rule["additionalProperties"])
            require(child is not False, path + "." + key)
            shape(item, child, path + "." + key)


def identifier(name, public=False):
    pattern = r"[A-Z][A-Za-z0-9]*" if public else r"[a-zA-Z_][a-zA-Z0-9_]*"
    require(re.fullmatch(pattern, name) and name not in KEYWORDS, "Invalid name " + name)


def distinct(values):
    require(len(set(values)) == len(values), f"Duplicate in {values}")


def expression(source, known):
    """Recursive descent for unions, named callbacks, dictionaries and postfix arrays."""
    tokens = re.findall(r"[A-Za-z_][A-Za-z0-9_]*|[^\s]", source)
    pos = 0
    refs = set()

    def accept(token):
        nonlocal pos
        if pos < len(tokens) and tokens[pos] == token:
            pos += 1
            return True
        return False

    def need(token):
        require(accept(token), "Expected " + token + " in " + source)

    def parse():
        nonlocal pos
        while True:
            require(pos < len(tokens), "Incomplete " + source)
            name = tokens[pos]
            pos += 1
            if name == "fun":
                need("(")
                names = []
                if not accept(")"):
                    while True:
                        require(pos < len(tokens), source)
                        identifier(tokens[pos])
                        names.append(tokens[pos])
                        pos += 1
                        need(":")
                        parse()
                        if accept(")"):
                            break
                        need(",")
                    distinct(names)
                if accept(":"):
                    parse()
            elif name == "table" and accept("<"):
                need("string")
                need(",")
                parse()
                need(">")
            else:
                require(name in known or name in PRIMITIVES, "Unknown type " + name)
                refs.add(name)
            while accept("["):
                need("]")
            if not accept("|"):
                break

    parse()
    require(pos == len(tokens), "Malformed " + source)
    return refs


def validate_types(api):
    names = [n for k in ("types", "enums", "callbacks", "aliases", "handles") for n in api.get(k, {})]
    distinct(names + ["FormaNS" + n for n in api["namespaces"]])
    known = set(names)
    for name in names:
        identifier(name, True)
    for values in api["enums"].values():
        require(values and all(isinstance(v, str) and v.strip() for v in values), "Empty enum")
        distinct(values)
    for fields in api["types"].values():
        require(fields, "Empty record")
        distinct([k.removesuffix("?") for k in fields])
        for key, t in fields.items():
            identifier(key.removesuffix("?"))
            expression(t, known)
    for t in api.get("callbacks", {}).values():
        require(t.startswith("fun("), t)
        expression(t, known)
    pending = set(api["aliases"])
    while pending:
        ready = {k for k in pending if not expression(api["aliases"][k], known) & pending}
        require(ready, "Cyclic alias")
        pending -= ready
    return known


def signature(f, known):
    identifier(f["name"], True)
    require(f["description"].strip(), "Missing description")
    distinct([p["name"] for p in f["parameters"]])
    optional = False
    for p in f["parameters"]:
        identifier(p["name"])
        expression(p["type"], known)
        require(type(p["optional"]) is bool and (not optional or p["optional"]), p)
        optional = p["optional"]
        if "default" in p:
            allowed = {"string": (str,), "number": (int, float), "integer": (int,), "boolean": (bool,)}
            default = p["default"]
            empty_array = p["type"].endswith("[]") and default == []
            require(optional and (default is None or empty_array or type(default) in allowed.get(p["type"], ())), p)
    for t in ([] if f["returns"] == "-" else [f["returns"]]) + f.get("additionalReturns", []):
        expression(t, known)
    for t in f.get("overloads", []):
        require(t.startswith("fun("), t)
        expression(t, known)


def baseline(root, api):
    known = validate_types(api)
    for ns, functions in api["namespaces"].items():
        identifier(ns, True)
        distinct([f["name"] for f in functions])
        for f in functions:
            signature(f, known)
    digest = hashlib.sha256(json.dumps(api).encode()).hexdigest()
    require(digest == (root / "compatibility/0.1.0.sha256").read_text().strip(),
            "Frozen 0.1.0 contract changed")


def version(value):
    require(isinstance(value, str) and re.fullmatch(r"(0|[1-9][0-9]*)(\.(0|[1-9][0-9]*)){2}", value),
            "Expected release version " + str(value))
    return tuple(map(int, value.split(".")))


def caret_bounds(requirement):
    """Only for complete stable caret ranges in our fixtures. CLI owns general SemVer."""
    require(requirement.startswith("^"), "Example runtime needs a complete caret range")
    lower = version(requirement[1:])
    index = next((i for i, n in enumerate(lower) if n), 2)
    upper = lower[:index] + (lower[index] + 1,) + (0,) * (2 - index)
    return lower, upper


def check_evidence(key, f):
    records = f.get("evidence", [])
    roles = set()
    for record in records:
        role = record["environment"]
        require(role in f["environments"] and role not in roles, key + " evidence role")
        require(re.fullmatch(r"[0-9a-f]{40}", record["commit"]), key + " commit")
        require(version(f["minimumRuntime"][role]) <= version(record["runtime"]) < (2, 0, 0), key + " runtime")
        roles.add(role)
    status = f["nativeStatus"]
    if status in ("verified", "implemented"):
        require(roles == set(f["environments"]), key + " needs evidence for each role")
    elif status == "partially_supported":
        require(roles, key + " missing partial evidence")
    else:
        require(not roles, key + " unexpected evidence")
    if status == "verified":
        require(not f.get("mismatch"), key + " has unresolved mismatch")


def feature_closure(features, dependencies, name, path=()):
    require(name in features and name not in path, "Missing or cyclic module " + name)
    result = {name}
    for child in dependencies.get(name, []):
        result.update(feature_closure(features, dependencies, child, path + (name,)))
    return result


def compile_api(base, api):
    schema = read(base / "module.schema.json")["oneOf"]
    api.update(version="1.0.0", status="proposal", environments=ROLES["local"])
    api["enums"]["FormaEnvironment"].append("server")
    api["types"]["FormaCommandDefinition"].update({"aliases?":"string[]","category?":"string","permission?":"string"})
    api["types"]["FormaArgument"].update({"description?":"string","required?":"boolean","min?":"number","max?":"number"})
    for record,field in (("FormaArgument","type"),("FormaCommandDefinition","description")):
        fields=api["types"][record]
        fields[field+"?"]=fields.pop(field)
    api["types"]["FormaCommandContext"]["player?"] = "FormaPlayerId"
    api["callbacks"] = {n: api["aliases"].pop(n) for n in list(api["aliases"]) if n.endswith("Callback")}
    types = read(base / "schemas/types.json")
    shape(types, schema[1], "types")
    api["handles"] = types.pop("handles")
    for group, mapping in types.items():
        distinct(list(api[group]) + list(mapping))
        api[group].update(mapping)
    caps = read(base / "compatibility/capabilities.json")
    distinct(caps)
    for cap in caps:
        require(re.fullmatch(r"[a-z]+(?:\.[a-z]+)*", cap), cap)
    api["capabilities"] = caps
    api["errors"] = read(base / "compatibility/errors.json")
    require(all(isinstance(v, str) and v.strip() for v in api["errors"].values()), "Missing error definition")
    api["enums"]["FormaResultCode"] = list(api["errors"]) + ["ok"]
    examples = read(base / "compatibility/legacy.json")
    catalog = {}
    inherited = set()
    for ns, functions in api["namespaces"].items():
        for f in functions:
            key = ns + "." + f["name"]
            inherited.add(key)
            metadata = examples.get(key, {})
            fields = schema[0]["properties"]["namespaces"]["additionalProperties"]["items"]["properties"]
            require({"example", "errors", "behaviour", "nativeStatus"} <= metadata.keys() <=
                    {"example", "errors", "behaviour", "nativeStatus", "evidence", "mismatch"}, key + " legacy metadata")
            for name, value in metadata.items():
                shape(value, fields[name], key + "." + name)
            f.update(metadata, milestone="0.1.0", status="stable",
                     environments=ROLES["local"], authority="local", feature="core")
            catalog[key] = f
    require(inherited == set(examples), "Unexpected legacy metadata")
    extensions = read(base / "compatibility/extensions.json")
    shape(extensions, schema[0], "extensions")
    for ns, additions in extensions["namespaces"].items():
        require(ns in api["namespaces"], ns)
        for f in additions:
            key = ns + "." + f["name"]
            require(key not in catalog, key)
            api["namespaces"][ns].append(f)
            catalog[key] = f
    api["features"] = read(base / "compatibility/features.json")
    descriptions = read(base / "compatibility/parameters.json")
    dependencies = read(base / "compatibility/dependencies.json")
    require(dependencies.keys() <= api["features"].keys(), "Unknown module")
    modules = {}
    for feature, minimum in api["features"].items():
        modules[feature] = sorted(feature_closure(api["features"], dependencies, feature))
        require(re.fullmatch(r"[a-z]+", feature), feature)
        version(minimum)
    for file in sorted((base / "schemas").glob("*.json")):
        if file.name in ("types.json", "properties.json"):
            continue
        module = read(file)
        shape(module, schema[0], file.name)
        for ns, functions in module["namespaces"].items():
            identifier(ns, True)
            require(functions and ns not in api["namespaces"], "Duplicate or empty namespace " + ns)
            api["namespaces"][ns] = functions
            for f in functions:
                key = ns + "." + f["name"]
                require(key not in catalog, key)
                catalog[key] = f
    import creator
    api["registry"] = creator.compile_registry(base, api, catalog)
    require(api["enums"]["FormaRole"] == ROLES["local"], "Role enum drift")
    known = validate_types(api)
    for key, f in catalog.items():
        signature(f, known)
        f["namespace"], _ = key.split(".")
        f["qualifiedName"] = "Forma." + key
        require(f["qualifiedName"] + "(" in f["example"], key + " example")
        require(f["capability"] in caps and f["environments"] == ROLES[f["authority"]], key)
        require(re.fullmatch(r"0\.(?:[1-9]|1[0-2])\.0|1\.0\.0", f["milestone"]), key)
        require(f["feature"] in api["features"], "Unknown feature " + f["feature"])
        distinct(f["errors"])
        require(all(re.fullmatch("[a-z][a-z0-9_]*", code) for code in f["errors"]), key + " error code")
        if f["status"] == "deprecated":
            require(f.get("deprecated"), key)
        f.setdefault("related", [k for k in catalog if k != key and k.split(".")[0] == f["namespace"]][:3])
        require(set(f["related"]) <= catalog.keys(), key + " links")
        f["minimumRuntime"] = {
            role: max(f["milestone"], "0.7.0" if role == "server" else "0.1.0", key=version)
            for role in f["environments"]
        }
        f["requiredFeatures"] = {role: sorted({"core"} | set(modules[f["feature"]]) |
                                      ({"network"} if role == "server" or
                                       (role == "client" and f["namespace"] == "State") else set()))
                                 for role in f["environments"]}
        check_evidence(key, f)
        f["runtimeByEnvironment"] = {role: ">=" + floor + ", <2.0.0" for role, floor in f["minimumRuntime"].items()}
        f.update(since=f["milestone"], runtime=">=" + min(f["minimumRuntime"].values(), key=version) + ", <2.0.0")
        f.setdefault("ownership", "calling resource")
        f.setdefault("cleanup", "release owned registrations and handles on stop, discard snapshots")
        for p in f["parameters"]:
            if p["optional"]:
                p.setdefault("default", None)
            p.setdefault("description", descriptions.get(p["name"], re.sub("([A-Z])", r" \1", p["name"]).lower()))
        if key == "Commands.Execute":
            f["overloads"]=["fun(name: string, arguments: table<string,FormaValue>): FormaResult"]
            f["parameters"][-1]["default"] = []
        if key not in inherited:
            require(f["milestone"] != "0.1.0", "Frozen milestone " + key)
            data = f["returns"]
            errors = set(COMMON + f["errors"])
            require(("completion" in f) == (data == "FormaTaskHandle"), key + " completion")
            if "completion" in f:
                expression(f["completion"], known)
                errors.update(["cancelled", "timeout", "quota_exceeded"])
                stem = "Forma" + key.replace(".", "")
                fields = dict(api["types"]["FormaResult"])
                if f["completion"] != "nil":
                    fields["data?"] = f["completion"]
                else:
                    del fields["data?"]
                require(stem + "Completion" not in api["types"] and stem + "Callback" not in api["callbacks"], key)
                api["types"][stem + "Completion"] = fields
                api["callbacks"][stem + "Callback"] = "fun(result: " + stem + "Completion)"
                matches = [p for p in f["parameters"] if p["type"] == "FormaTaskCallback"]
                require(len(matches) == 1, key + " task callback")
                done = matches[0]
                done["type"] = stem + "Callback"
            if f["namespace"] in ("Network", "WebUI", "State", "Storage", "HTTP", "Database"):
                errors.update(["invalid_payload", "quota_exceeded"])
            if data in api["handles"] or f["name"] == "Register":
                errors.add("quota_exceeded")
            if any(p["type"] == "FormaEntityHandle" for p in f["parameters"]):
                errors.add("streamed_out")
            f["errors"] = sorted(errors)
            if any(p["type"] in api["handles"] for p in f["parameters"]) and key != "Timers.IsActive":
                f["errors"] = sorted(set(f["errors"] + ["invalid_handle"]))
            if data != "-":
                name = "Forma" + key.replace(".", "") + "Result"
                require(name not in api["types"], key + " result collision")
                api["types"][name] = dict(api["types"]["FormaResult"], **{"data?": data})
                f["returns"] = name
            else:
                f["returns"] = "FormaResult"
        f["returnArity"] = 0 if key in ("Log.Info", "Log.Warn", "Log.Error") else 1 + len(f.get("additionalReturns", []))
        if f["returns"] in ("nil", "boolean", "FormaResourceInfo", "FormaResourceState|nil"):
            f["failureMode"] = "legacy_direct"
        else:
            f["failureMode"] = "result"
        f["summary"] = f["description"].split(". ")[0]
        f.setdefault("behaviour", f["description"])
        if f.get("completion") and key != "Assets.Load":
            f["cleanup"] = "cancel outstanding task on stop and discard late completion"
        if key.startswith("Storage.") or key == "Files.Write":
            f["cleanup"] += ", retain durable commits"
        if key.startswith("Network.") or key.startswith("WebUI."):
            f["cleanup"] += ", discard pending messages"
        if f["namespace"] in ("Camera", "Cursor", "HUD", "Movement", "Materials") and not f["name"].startswith("Get") and "completion" not in f:
            f["cleanup"] = "restore previous presentation or movement state on release or stop"
        if key in ("Character.Save","Character.Create","Character.Delete","Clothing.DeleteOutfit","Clothing.SaveOutfit","Files.Delete"):
            f["cleanup"] += ", retain durable commits"
        if f["name"].startswith(("Get","Has","Is","List")) and "completion" not in f and f["milestone"] not in ("0.1.0","0.2.0"):
            f["cleanup"] = "discard detached snapshot, expire any borrowed token with its owner generation"
    # Reject unbounded generic table configs on new proposal functions (post-0.2.0)
    for key, f in catalog.items():
        if f["milestone"] not in ("0.1.0", "0.2.0") and f["name"] in ("Configure", "SetVisuals", "SetRenderProperties", "SetMaterial", "SetFeature", "Apply", "SetSystems", "SetEquipment"):
            for p in f["parameters"]:
                require(p["type"] != "table" and not p["type"].startswith("table<"),
                        f"Unbounded generic config parameter {p['name']} in {key}")
    known = validate_types(api)
    for f in catalog.values():
        signature(f, known)
    require(set(api["errors"]) == {code for f in catalog.values() for code in f["errors"]},
            "Error registry drift")
    require(set(caps) == {f["capability"] for f in catalog.values()}, "Unused capability")
    return api, catalog


def render(api):
    lua = ["---@meta", "-- Proposal only. Never execute.", ""]
    doc = ["# Proposed Forma 1.0.0", "", "All availability is a target. See [rules](../specs/runtime.md) and [first milestone](../handoffs/windows-runtime-v0.2.md).", "", "## Values", ""]
    doc.extend(["### Error codes", "", "Handlers may also return documented business failures. Match codes, never translated messages.", ""])
    doc.extend(f"- `{key}` — {meaning}" for key, meaning in api["errors"].items())
    doc.append("")
    for group in ("aliases", "enums", "callbacks"):
        for name, value in api[group].items():
            if group == "enums":
                value = "|".join(json.dumps(x) for x in value)
            lua.extend([f"---@alias {name} {value}", ""])
            doc.extend([f"**{name}** `{value}`", ""])
    for name, fields in list(api["types"].items()) + [(h, {}) for h in api["handles"]]:
        lua.append("---@class " + name)
        doc.extend(["### " + name, ""])
        if not fields:
            doc.extend(["Opaque state-local token. Never serialize.", ""])
        for field, t in fields.items():
            lua.append(f"---@field {field} {t}")
            doc.append(f"- `{field}` → `{t}`")
        lua.append("")
        if fields:
            doc.append("")
    lua.extend(["---@class Forma", "Forma = {}", ""])
    for ns, functions in api["namespaces"].items():
        lua.extend(["---@class FormaNS" + ns, f"Forma.{ns} = {{}}", ""])
        for f in functions:
            if f["status"] == "removed":
                doc.extend(["## " + f["qualifiedName"], "", "Removed. " + f["description"], ""])
                continue
            params = f["parameters"]
            sig = f["qualifiedName"] + "(" + ", ".join(p["name"] for p in params) + ")"
            availability = (f"{api['status'].title()} · {f['status']} · native {f['nativeStatus']} · {f['feature']} · "
                            f"{f['milestone']} · {', '.join(f['environments'])} · {f['authority']} · {f['capability']}")
            if f.get("additionalGrants"):
                availability += " + " + ", ".join(f["additionalGrants"])
            floors = ", ".join(role + " " + floor for role, floor in f["minimumRuntime"].items())
            doc.extend([f"## `{sig}`", "", availability, "", f["behaviour"], "", "Minimum runtime by role — " + floors, ""])
            lua.extend(["---" + f["behaviour"], "---" + availability, "---Runtime floors — " + floors])
            if f["errors"]:
                lua.append("---Failures — " + ", ".join(f["errors"]))
            if "deprecated" in f:
                lua.append("---@deprecated " + f["deprecated"])
                doc.append("Deprecated. " + f["deprecated"])
            for overload in f.get("overloads", []) + f.get("variants", []):
                lua.append("---@overload " + overload)
                doc.append("Overload `" + overload + "`")
            for p in params:
                k = p["name"] + ("?" if p["optional"] else "")
                desc = p["description"]
                if p["optional"]:
                    desc += " (default " + ("nil" if p["default"] is None else json.dumps(p["default"])) + ")"
                lua.append(f"---@param {k} {p['type']} {desc}")
                doc.append(f"- `{k}` → `{p['type']}` {desc}")
            if not f["returnArity"]:
                doc.append("- Returns zero Lua values. Assignment adjusts to nil.")
            for t in ([f["returns"]] + f.get("additionalReturns", [])) if f["returnArity"] else []:
                lua.append("---@return " + t)
                doc.append("- Returns `" + t + "`")
            lua.extend(["function " + sig + " end", ""])
            if f["failureMode"] == "legacy_direct":
                doc.append("- Strict access denial raises a Lua error. Normal absence uses the direct value above.")
            if "completion" in f:
                doc.append("- Completion data `" + f["completion"] + "`")
            doc.extend(["- Failures " + (", ".join(f["errors"]) or "legacy direct value"),
                        "- Owner " + f["ownership"] + ", " + f["cleanup"],
                        "- Related " + (", ".join(f["related"]) or "none"),
                        "", "```lua", f["example"], "```", ""])
    return "\n".join(lua), "\n".join(doc)


def references(source, catalog):
    calls = []
    for key, argc in lua_calls.calls(source):
        require(key in catalog and catalog[key]["status"] != "removed", "Unknown API " + key)
        params = catalog[key]["parameters"]
        if not catalog[key].get("overloads") or key=="Commands.Execute":
            require(sum(not p["optional"] for p in params) <= argc <= len(params),
                    f"{key} called with {argc} arguments")
        calls.append(key)
    return calls


def report(api, catalog, examples, cases, properties=None, req_summary=None):
    info = {k: len(api[k]) for k in ("namespaces", "types", "handles", "aliases", "enums", "callbacks", "capabilities")}
    info.update(functions=len(catalog), snippets=len(catalog), examples=len(examples), fixtures=len(cases),
                properties=len(properties) if properties else 0)
    if req_summary:
        info["requirements"] = req_summary
    for field in ("milestone", "nativeStatus", "status"):
        info[field] = Counter(f[field] for f in catalog.values())
    info["environments"] = Counter(e for f in catalog.values() for e in f["environments"])
    info["roleMatrixSlots"] = len(catalog) * len(ROLES["local"])
    info["roleSupportedCombinations"] = sum(len(f["environments"]) for f in catalog.values())
    info["roleUnsupportedCombinations"] = info["roleMatrixSlots"] - info["roleSupportedCombinations"]
    info["baselineSourceBindings"] = len(read(Path(__file__).resolve().parents[1] / "compatibility/native-inventory.json")["bindings"])
    info["existingBindings"] = sum(f["nativeStatus"] in ("implemented", "verified", "partially_supported") for f in catalog.values())
    info["missingEvidence"] = sum(not f.get("evidence") for f in catalog.values())
    info["mismatchCount"] = sum("mismatch" in f for f in catalog.values())
    info["verifiedBindings"] = info["nativeStatus"]["verified"]
    info["missingBindings"] = info["nativeStatus"]["unavailable"] if not info["nativeStatus"]["pending"] else None
    info["confirmedUnavailable"] = info["nativeStatus"]["unavailable"]
    info["mismatches"] = {k: f["mismatch"] for k, f in catalog.items() if "mismatch" in f}
    lines = ["# Proposal coverage", "", "This matrix concerns target roles. For the reviewed 0.1 bindings see [native evidence](../../../specs/native-compatibility.md). Pending means unknown. Missing binding count is null until inventory is complete. Fixture IDs denote planned tests only. See [decisions](../DECISIONS.md).", ""]
    lines.extend(f"- {key} `{json.dumps(value, sort_keys=True)}`" for key, value in info.items())
    lines += ["", "API | Target | Grant | Roles | Design | Native | Docs | Test",
              "---|---|---|---|---|---|---|---"]
    rows = {}
    for key, f in sorted(catalog.items()):
        tests = [c["id"] for c in cases if c["api"] == key]
        row = {k: f[k] for k in ("milestone", "capability", "environments", "status", "nativeStatus")}
        row.update(documentation="generated", test=", ".join(tests) if tests else "static only")
        rows[key] = row
        lines.append(" | ".join(["Forma." + key] + [", ".join(v) if isinstance(v, list) else v for v in row.values()]))
        row.update(evidence=f.get("evidence", []), minimumRuntime=f["minimumRuntime"],
                   requiredFeatures=f["requiredFeatures"])
    return "\n".join(lines) + "\n", dict(counts=info, functions=rows, decisions="../DECISIONS.md")


def dump(data):
    return json.dumps(data, indent=2, ensure_ascii=False) + "\n"


def build(base, current):
    import creator
    api, catalog = compile_api(base, current)
    creator.specialize(api["registry"], catalog)
    from runtime_contract import EXTRA
    for key,grants in EXTRA.items():
        require(key in catalog and set(grants) <= set(api["capabilities"]),key)
        catalog[key]["additionalGrants"]=grants
    check_handoff(base, api, catalog)
    examples = sorted((base / "examples").rglob("*.lua"))
    inventory = example_inventory(base / "examples", catalog, examples, api["registry"])
    lab = base / "bridge/examples/main.lua"
    for key in references(lab.read_text(encoding="utf8"), catalog):
        require("client" in catalog[key]["environments"], "Bridge client cannot use " + key)
    for key, f in catalog.items():
        if f["status"] != "removed":
            require(key in references(f["example"], catalog), key + " missing direct example")
    cases = read(base / "conformance/cases.json")
    distinct([c["id"] for c in cases])
    require({k for k, f in catalog.items() if f["milestone"] == "0.2.0"} <= {c["api"] for c in cases},
            "Every 0.2.0 contract needs an acceptance case")
    targets = {e['id']:e for group in api['registry'].values() for e in group.values()}
    for case in cases:
        require(case.get("api") in catalog, case)
        f = catalog[case["api"]]
        require(all(isinstance(case.get(k), str) and case[k].strip()
                    for k in ("id", "setup", "input", "expected", "cleanup", "environment")), case)
        require(isinstance(case.get("capabilities"), list), case)
        distinct(case["capabilities"])
        require(case["environment"] in ROLES["local"] and f["capability"] in case["capabilities"], case)
        roles = f["environments"]
        if "registry" in case:
            target = targets.get(case['registry'])
            require(target and case['api'] in target['operations'], case)
            require(set(target['operations'][case['api']]['grants']) <= set(case['capabilities']), case)
            roles = target['environments']
        require((case["environment"] not in roles) == (case.get("error") == "unsupported_environment"), case)
        require(set(case["capabilities"]) <= set(api["capabilities"]), case)
        if "error" in case:
            require(case["error"] in f["errors"], case)
    lua, doc = render(api)
    import requirements as req_mod
    props_by_id, props_md, props_json = req_mod.compile_properties(base, api, catalog, cases)
    req_summary, req_md, req_json = req_mod.compile_requirements(base, api, catalog, cases, props_by_id)
    req_mod.check_backlog(base, catalog, props_by_id)
    md, data = report(api, catalog, examples, cases, props_by_id, req_summary)
    methods = read(base / "bridge/methods.json")
    bridge = (base / "bridge/forma.d.ts.in").read_text(encoding="utf8")
    bridge = bridge.replace("  /* methods */", "\n".join("  " + k + v for k, v in methods.items()))
    grants = ["# Effective grant index", "", "Each grant permits the following operations subject to role, ownership, module availability and policy. See [enforcement](../handoffs/security.md).", ""]
    for cap in api["capabilities"]:
        grants.extend(["## " + cap, ""])
        grants.extend(f"- `{f['qualifiedName']}` — {f['summary']}" for f in catalog.values() if f["capability"] == cap or cap in f.get("additionalGrants",[]))
        grants.append("")
    docs = documentation(api,catalog)
    for pid, p in props_by_id.items():
        docs["pages"]["property/" + pid] = dict(title=pid, kind="property", group=p["group"],
            keywords=[p["group"], p["name"]], contract=p, functions=["function/Forma." + p["api"]])
    extra = creator.outputs(api, catalog, cases, docs, inventory)
    grants += ["## Target-specific grants", "", "The following grants apply in addition to each base operation. See [target rules](registries.md).", ""]
    for target in targets.values():
        for key, rules in target["operations"].items():
            more = set(rules["grants"]) - {catalog[key]["capability"]}
            if more:
                grants.append(f"- {key} · {target['id']} · {', '.join(sorted(more))}")
    grants.append("")
    result_files = {**extra, "docs.json":dump(docs), "examples.json": dump(inventory), "capabilities.md": "\n".join(grants), "forma.d.ts": bridge, "api.json": dump(api), "lua/forma.lua": lua, "reference.md": doc,
            "coverage.md": md, "coverage.json": dump(data),
            "compatibility.json": dump(dict(target=api["version"], status="proposal", lua="5.4", manifest=1,
                features=api["features"], requirements={k: {n: f[n] for n in ("runtime", "runtimeByEnvironment", "minimumRuntime", "feature", "requiredFeatures", "authority", "capability", "environments", "nativeStatus", "status")}
                                                        for k, f in catalog.items()}))}
    if props_by_id:
        result_files["properties.json"] = props_json
        result_files["properties.md"] = props_md
    if req_summary is not None:
        result_files["requirements.json"] = req_json
        result_files["requirements.md"] = req_md
    result_files.update(req_mod.traceability(base, api, catalog, props_by_id, inventory, result_files))
    return result_files


def generate(root, api, check, compiler):
    base = root / "proposals/v1"
    files = build(base, api)
    outputs(base, files, check)
    syntax(base, compiler)
    if compiler:
        for f in (f for group in api["namespaces"].values() for f in group):
            subprocess.run([compiler, "-p", "-"], input=f["example"].encode(), check=True)
    print("Forma proposal consistent")


def example_inventory(directory, catalog, files, registry=None):
    """Check our small, canonical fixture manifests. Full TOML validation belongs to the CLI."""
    profiles = read(directory / "profiles.json")
    packages = profiles["packages"]
    require(set(packages) == {p.parent.name for p in directory.glob("*/package.toml")}, "Package profile drift")
    require(set(profiles["roles"]) <= {p.name for p in files if p.parent == directory}, "Unknown snippet")
    inventory = {}
    for file in files:
        relative = file.relative_to(directory)
        role = profiles["roles"].get(file.name, "standalone")
        if file.parent != directory:
            package, category, _ = relative.parts
            require(category in packages.get(package, {}), relative)
            role = packages[package][category]
        keys = sorted(set(references(file.read_text(encoding="utf8"), catalog)))
        require(keys, relative)
        for key in keys:
            require(role in catalog[key]["environments"], f"{relative} cannot use {key} in {role}")
        inventory[relative.as_posix()] = dict(
            role=role, calls=keys, capabilities=sorted({catalog[k]["capability"] for k in keys}),
            minimumRuntime=max((catalog[k]["minimumRuntime"][role] for k in keys), key=version),
            features=sorted({m for k in keys for m in catalog[k]["requiredFeatures"][role]}))
    if registry:
        import creator
        creator.check_examples(registry, inventory, files, directory)
    for package, categories in packages.items():
        manifest = (directory / package / "package.toml").read_text(encoding="utf8")
        def field(name):
            section = "scripts" if name in categories else "package"
            body = manifest.partition("[" + section + "]")[2].split("\n[", 1)[0]
            matches = re.findall(r"^" + name + r" = (.+)$", body, re.M)
            require(len(matches) == 1, package + " missing or repeated " + name)
            return json.loads(matches[0])
        require(field("id") == "demo." + package, package + " example ID drift")
        runtime = field("runtime")
        floor, upper = caret_bounds(runtime)
        used = set()
        for category in categories:
            scripts = field(category)
            expected = {path[len(package)+1:] for path in inventory if path.startswith(package + "/" + category + "/")}
            require(scripts and set(scripts) == expected, package + " script drift")
            distinct(scripts)
            for script in scripts:
                entry = inventory[package + "/" + script]
                require(version(entry["minimumRuntime"]) <= floor < (2, 0, 0), package + " runtime mismatch")
                entry.update(packageRuntime=runtime, excludedUpperBound=".".join(map(str, upper)))
                used.update(entry["capabilities"])
        require(field("capabilities") == sorted(used), package + " grant drift")
    return inventory


def check_handoff(base, api, catalog):
    """Prevent the standalone Windows instructions drifting from compiled signatures."""
    handoff = (base / "handoffs/windows-runtime-v0.2.md").read_text(encoding="utf8")
    block = handoff.split("```text\n", 1)[-1].split("```", 1)[0]
    actual = [line.replace(" ", "") for line in block.splitlines() if line.strip()]
    expected = []
    for f in catalog.values():
        if f["milestone"] != "0.2.0":
            continue
        args = []
        for param in f["parameters"]:
            kind = api["callbacks"].get(param["type"], param["type"])
            args.append(param["name"] + ("?" if param["optional"] else "") + ":" + kind)
        result = "R"
        if f["returns"] != "FormaResult":
            result += "<" + api["types"][f["returns"]]["data?"] + ">"
        sig = f["qualifiedName"] + "(" + ",".join(args) + ")->" + result
        expected.append(sig.replace("FormaPayload", "P").replace(" ", ""))
    distinct(actual)
    require(set(actual) == set(expected), "Windows handoff signature drift " + str(set(expected) ^ set(actual)))


def outputs(base, files, check):
    target = base / "generated"
    if check:
        actual = {p.relative_to(target).as_posix() for p in target.rglob("*") if p.is_file() and p.name != ".DS_Store"}
        require(actual == files.keys(), f"Missing or unexpected outputs {actual ^ files.keys()}")
    for name, data in files.items():
        path = target / name
        if check:
            require(path.read_bytes() == data.encode(), "Regenerate " + name)
        else:
            path.parent.mkdir(exist_ok=True, parents=True)
            path.write_bytes(data.encode())


def documentation(api, catalog):
    pages = {}
    def add(kind, name, **fields):
        key = kind + '/' + name
        pages[key] = dict(title=name, kind=kind,
                          keywords=re.findall('[A-Z]?[a-z]+|[A-Z]+(?![a-z])',name), **fields)
    for ns, functions in api['namespaces'].items():
        add('namespace',ns,functions=['function/'+f['qualifiedName'] for f in functions])
    for f in catalog.values():
        add('function',f['qualifiedName'],contract=f,deprecated=f.get('deprecated'),
            migration='guides/migration.md' if f['since'] in ('0.1.0','0.2.0') else None,
            related=['function/Forma.'+k for k in f['related']])
    for group in ('types','aliases','enums','handles','callbacks'):
        for name in api[group]:
            add('type',name,category=group,definition=api[group][name] if group!='handles' else 'opaque')
    for group,kind in [('capabilities','capability'),('errors','error')]:
        for name in api[group]:
            add(kind,name,meaning=api['errors'].get(name),
                functions=['function/'+f['qualifiedName'] for f in catalog.values()
                           if ((f['capability']==name or name in f.get('additionalGrants',[])) if group=='capabilities' else name in f['errors'])])
    return dict(schema=1,target=api['version'],status=api['status'],pages=pages)

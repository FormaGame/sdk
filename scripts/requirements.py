"""Property schema & requirements inventory validation and report generation."""
from collections import Counter
from pathlib import Path
import json
import re

from contract import ROLES, distinct, dump, read, require, version

REQ_STATUSES = (
    "existing_fully_specified",
    "existing_incomplete",
    "newly_specified",
    "requires_native_research",
    "requires_modkit_support",
    "requires_external_service",
    "intentionally_unsupported",
    "deferred_with_justification",
)

PROP_REQUIRED = (
    "id",
    "group",
    "name",
    "api",
    "type",
    "units",
    "range",
    "default",
    "mutability",
    "permissions",
    "roles",
    "replication",
    "failureBehaviour",
    "resetBehaviour",
    "example",
    "positiveTest",
    "negativeTest",
)

REQ_REQUIRED = (
    "id",
    "description",
    "domain",
    "existingImplementation",
    "proposedApiMappings",
    "supportedProperties",
    "requiredTypes",
    "requiredCallbacks",
    "requiredEvents",
    "requiredHooks",
    "requiredCapabilities",
    "executionRoles",
    "requiredFeatureModules",
    "documentationLocation",
    "exampleLocation",
    "positiveTestIds",
    "negativeTestIds",
    "nativeDependency",
    "status",
    "remainingLimitations",
)


def compile_properties(base, api, catalog, cases):
    """Validate granular property definitions against compiled types, grants and cases."""
    path = base / "schemas/properties.json"
    require(path.is_file(), "Missing configurable property schema")
    data = read(path)
    require(isinstance(data, dict) and isinstance(data.get("properties"), list), "Invalid properties.json")
    props = data["properties"]
    required = base / "requirements/required-ids.json"
    require(required.is_file(), "Missing independent property inventory")
    require(sorted(p.get("id", "") for p in props) == read(required)["properties"], "Property inventory drift")
    paths = set()
    distinct([p["id"] for p in props])
    case_index = {c["id"]: c for c in cases}
    caps = set(api["capabilities"])
    by_id = {}
    by_group = {}
    for p in props:
        require(set(PROP_REQUIRED) <= p.keys(), f"Incomplete property {p.get('id')}")
        pid = p["id"]
        require(re.fullmatch(r"[A-Za-z][A-Za-z0-9]*\.[a-zA-Z][a-zA-Z0-9_]*", pid), "Invalid property id " + pid)
        require(p["api"] in catalog, f"Property {pid} references unknown API {p['api']}")
        require(isinstance(p["permissions"], list) and p["permissions"] and set(p["permissions"]) <= caps,
                f"Property {pid} invalid permissions")
        require(isinstance(p["roles"], list) and p["roles"] and set(p["roles"]) <= set(ROLES["local"]),
                f"Property {pid} invalid roles")
        require(set(p["roles"]) <= set(catalog[p["api"]]["environments"]),
                f"Property {pid} roles exceed API {p['api']} environments")
        require(p["mutability"] in ("read_only", "read_write", "init_only", "authority_write", "overrideable"),
                f"Property {pid} invalid mutability {p['mutability']}")
        require(isinstance(p["example"], str) and p["example"].strip(), f"Property {pid} missing example")
        require(p["positiveTest"] in case_index and p["negativeTest"] in case_index,
                f"Property {pid} missing conformance cases {p['positiveTest']}/{p['negativeTest']}")
        pos = case_index[p["positiveTest"]]
        neg = case_index[p["negativeTest"]]
        require(not pos.get("error") and not pos.get("raises"), f"Property {pid} positive test has error")
        require(neg.get("error") or neg.get("raises"), f"Property {pid} negative test has no error")
        require(pos["id"] != neg["id"] and pos["input"] != neg["input"], f"Property {pid} indistinct tests")
        operation = catalog[p["api"]]
        grants = {operation["capability"], *operation.get("additionalGrants", [])}
        require(set(p["permissions"]) == grants and set(p["roles"]) == set(operation["environments"]), pid+" access drift")
        require(pid == p["group"]+"."+p["name"], pid+" name drift")
        require(all(isinstance(p[x], str) and p[x].strip() for x in
                    ("units", "range", "default", "replication", "failureBehaviour", "resetBehaviour", "path")), pid+" missing semantics")
        for case, prefix in ((pos, "accept"), (neg, "reject")):
            require(case["id"] == "prop-"+prefix+"-"+pid.replace(".", "-") and case.get("property")==pid
                    and case["api"] == p["api"] and case["environment"] in p["roles"]
                    and set(case["capabilities"]) == grants, pid+" unrelated case")
        require(neg.get("error") in operation["errors"], pid+" undeclared rejection")
        args = {q["name"]:q["type"] for q in operation["parameters"]}
        parts = p["path"].split(".")
        require(parts[0] in args and len(parts) <= 2, pid+" unknown parameter")
        kind = args[parts[0]]
        selector = p.get("selector")
        if p["api"] == "VehicleHandling.SetProperty":
            require(parts == ["value"] and selector in api["enums"]["FormaHandlingProperty"]
                    and json.dumps(selector) in p["example"], pid+" invalid selector")
            kind = "FormaHandling"
            parts.append(selector)
        else:
            require(selector is None, pid+" unexpected selector")
        if len(parts)==2:
            fields = {k.rstrip("?"):v for k,v in api["types"].get(kind, {}).items()}
            require(parts[1] in fields, pid+" missing field")
            kind = fields[parts[1]]
        require(kind == p["type"], pid+" wrong field type")
        key = (p["api"],p["path"],selector)
        require(key not in paths, pid+" duplicate wire mapping")
        paths.add(key)
        by_id[pid] = p
        by_group.setdefault(p["group"], []).append(p)

    from property_values import valid
    probes = read(base / "conformance/property-values.json")
    require(probes["fixtures"].keys() == by_id.keys(), "Property fixture drift")
    for pid, pair in probes["fixtures"].items():
        require(pair.keys() == {"accept","reject"} and
                valid(by_id[pid], pair["accept"], api, probes["state"]) and
                not valid(by_id[pid], pair["reject"], api, probes["state"]), pid+" invalid property vectors")
    for op, function in catalog.items():
        for arg in function["parameters"]:
            kind = arg["type"]
            if not (kind.endswith(("Options","Config","Patch")) or function["name"]=="Configure"
                    or any(k==op and path.startswith(arg["name"]+".") for k,path,_ in paths)):
                continue
            for field in api["types"].get(kind, {}):
                name = field.rstrip("?")
                path = arg["name"]+"."+name
                require((op,path,None) in paths or (kind=="FormaHandling" and
                        ("VehicleHandling.SetProperty","value",name) in paths), op+" missing property "+path)
    lines = [
        "# Configurable Property Reference",
        "",
        f"Total granular properties defined: `{len(props)}` across `{len(by_group)}` groups.",
        "",
        "Every configurable property below defines an explicit type, units, validation range, default semantics, mutability, permissions, roles, replication, failure and reset behaviour, usage example, and distinct positive/negative conformance test IDs.",
        "",
    ]
    for group, items in sorted(by_group.items()):
        lines += [f"## {group}", "", "Property | API | Type | Units | Range / Rule | Mutability | Roles | Tests", "---|---|---|---|---|---|---|---"]
        for p in items:
            lines.append(" | ".join([
                f"`{p['id']}`",
                f"`Forma.{p['api']}` → `{p.get('selector', p['path'])}`",
                f"`{p['type']}`",
                p["units"],
                p["range"].replace("|", "&#124;"),
                p["mutability"],
                ", ".join(p["roles"]),
                f"`{p['positiveTest']}`, `{p['negativeTest']}`",
            ]))
        lines.append("")
    payload = dict(schema=1, target=api["version"], status="proposal", count=len(props),
                   groups={g: len(v) for g, v in sorted(by_group.items())}, properties=props)
    return by_id, "\n".join(lines) + "\n", dump(payload)


def compile_requirements(base, api, catalog, cases, properties_by_id):
    """Validate machine-readable requirement inventory and render coverage reports."""
    path = base / "requirements/inventory.json"
    require(path.is_file(), "Missing requirement inventory")
    root = base.parents[1]
    repo_root = Path(__file__).resolve().parents[1]
    def doc_exists(rel):
        return (root / rel).exists() or (repo_root / rel).exists()
    data = read(path)
    require(isinstance(data, dict) and isinstance(data.get("requirements"), list), "Invalid requirements/inventory.json")
    reqs = data["requirements"]
    require(len(reqs) > 0, "Empty requirements inventory")
    distinct([r["id"] for r in reqs])

    required = base / "requirements/required-ids.json"
    require(required.is_file(), "Missing independent requirement list")
    require(sorted(r["id"] for r in reqs) == read(required)["groups"], "Missing requirement group")
    require({k for r in reqs for k in r["proposedApiMappings"]} == set(catalog), "Unmapped public operation")
    require({k for r in reqs for k in r["supportedProperties"]} == set(properties_by_id), "Unmapped property")
    known_types = set()
    for group in ("types", "enums", "aliases", "handles"):
        known_types.update(api.get(group, {}))
    known_callbacks = set(api.get("callbacks", {}))
    known_events = set(api["registry"]["events"])
    known_hooks = set(api["registry"]["hooks"])
    known_caps = set(api["capabilities"])
    known_features = set(api["features"])
    case_index = {c["id"]: c for c in cases}

    status_counts = Counter()
    domain_counts = Counter()
    with_examples = 0
    with_tests = 0
    tested_sdk = 0

    for r in reqs:
        require(set(REQ_REQUIRED) <= r.keys(), f"Incomplete requirement {r.get('id')}")
        rid = r["id"]
        require(re.fullmatch(r"[A-Z]+(?:-[A-Z0-9]+)*-[0-9]{3}", rid), "Invalid requirement ID " + rid)
        require(r["status"] in REQ_STATUSES, f"Invalid status {r['status']} in {rid}")
        for fn in r["proposedApiMappings"]:
            require(fn in catalog, f"Requirement {rid} references missing API {fn}")
        for prop in r["supportedProperties"]:
            require(prop in properties_by_id, f"Requirement {rid} references missing property {prop}")
        for t in r["requiredTypes"]:
            require(t in known_types, f"Requirement {rid} references missing type {t}")
        for cb in r["requiredCallbacks"]:
            require(cb in known_callbacks, f"Requirement {rid} references missing callback {cb}")
        for ev in r["requiredEvents"]:
            require(ev in known_events, f"Requirement {rid} references missing event {ev}")
        for hk in r["requiredHooks"]:
            require(hk in known_hooks, f"Requirement {rid} references missing hook {hk}")
        for cap in r["requiredCapabilities"]:
            require(cap in known_caps, f"Requirement {rid} references missing capability {cap}")
        for role in r["executionRoles"]:
            require(role in ROLES["local"], f"Requirement {rid} invalid role {role}")
        for feat in r["requiredFeatureModules"]:
            require(feat in known_features, f"Requirement {rid} references missing feature {feat}")
        doc_path = r["documentationLocation"].split("#")[0]
        require(doc_path and doc_exists(doc_path), f"Requirement {rid} missing doc {doc_path}")
        if r["exampleLocation"]:
            ex_path = r["exampleLocation"].split("#")[0]
            require(doc_exists(ex_path), f"Requirement {rid} missing example {ex_path}")
            with_examples += 1
        for tid in r["positiveTestIds"]:
            require(tid in case_index, f"Requirement {rid} missing positive test {tid}")
            require(not case_index[tid].get("error") and not case_index[tid].get("raises"),
                    f"Requirement {rid} positive test {tid} expects error")
        for tid in r["negativeTestIds"]:
            require(tid in case_index, f"Requirement {rid} missing negative test {tid}")
            require(case_index[tid].get("error") or case_index[tid].get("raises"),
                    f"Requirement {rid} negative test {tid} has no error")
        if r["positiveTestIds"] and r["negativeTestIds"]:
            with_tests += 1
            # Execute structural assertions independently of native observations.
            functions = set(r["proposedApiMappings"])
            for field in ("positiveTestIds", "negativeTestIds"):
                require({case_index[i]["api"] for i in r[field]} == functions, rid+" unrelated or absent cases")
            for name in functions:
                op = catalog[name]
                require(op["environments"] and op["capability"] in known_caps and
                        "Forma."+name+"(" in op["example"], rid+" invalid binding fixture")
                for role in op["environments"]:
                    require(role in op["minimumRuntime"] and op["requiredFeatures"][role], rid+" missing role contract")
            if functions:
                tested_sdk += 1
        elif r["status"] in ("existing_fully_specified", "newly_specified"):
            # Requirements without direct Lua calls (e.g. docs/handoffs/pack specs) must explicitly note why
            require(not r["proposedApiMappings"],
                    f"Requirement {rid} maps to APIs but lacks positive/negative test IDs")
        status_counts[r["status"]] += 1
        domain_counts[r["domain"]] += 1

    fully_specified = status_counts["existing_fully_specified"] + status_counts["newly_specified"]
    partially_specified = (
        status_counts["existing_incomplete"]
        + status_counts["requires_native_research"]
        + status_counts["requires_modkit_support"]
        + status_counts["requires_external_service"]
    )
    deferred = status_counts["deferred_with_justification"] + status_counts["intentionally_unsupported"]

    summary = {
        "requirementsIdentified": len(reqs),
        "requirementsFullySpecified": fully_specified,
        "requirementsPartiallySpecified": partially_specified,
        "requirementsWithExamples": with_examples,
        "requirementsWithConformanceSpecs": with_tests,
        "requirementsTestedThroughSdkAutomation": tested_sdk,
        "requirementsVerifiedThroughNativeExecution": 0,
        "requirementsVerifiedInPackagedShipping": 0,
        "requirementsDeferred": deferred,
        "requirementsBlocked": 0,
        "byStatus": dict(sorted(status_counts.items())),
        "byDomain": dict(sorted(domain_counts.items())),
    }

    lines = [
        "# Requirements Inventory & Traceability Report",
        "",
        "Generated from [inventory.json](../requirements/inventory.json). Every requirement is tracked across distinct verification categories (never merged into a single percentage).",
        "",
        "## Separate Coverage Categories",
        "",
        f"- Requirements identified: `{summary['requirementsIdentified']}`",
        f"- Requirements fully specified (SDK contract level): `{summary['requirementsFullySpecified']}`",
        f"- Requirements partially specified (awaiting native research / Mod Kit / external service): `{summary['requirementsPartiallySpecified']}`",
        f"- Requirements with examples: `{summary['requirementsWithExamples']}`",
        f"- Requirements with conformance specifications: `{summary['requirementsWithConformanceSpecs']}`",
        f"- Groups passing SDK structural assertions (no native execution): `{summary['requirementsTestedThroughSdkAutomation']}`",
        f"- Requirements verified through native execution: `{summary['requirementsVerifiedThroughNativeExecution']}`",
        f"- Requirements verified in packaged Shipping: `{summary['requirementsVerifiedInPackagedShipping']}`",
        f"- Requirements deferred / intentionally unsupported: `{summary['requirementsDeferred']}`",
        f"- Requirements blocked: `{summary['requirementsBlocked']}`",
        "",
        "## Breakdown by Status",
        "",
        "Status | Count",
        "---|---",
    ]
    for st, cnt in sorted(status_counts.items()):
        lines.append(f"`{st}` | {cnt}")
    lines += [
        "",
        "## Breakdown by Domain",
        "",
        "Domain | Count",
        "---|---",
    ]
    for dom, cnt in sorted(domain_counts.items()):
        lines.append(f"`{dom}` | {cnt}")
    lines += [
        "",
        "## Complete Requirement Matrix",
        "",
        "ID | Domain | Status | API Mappings | Properties | Roles | Tests | Remaining Limitations",
        "---|---|---|---|---|---|---|---",
    ]
    for r in reqs:
        apis = ", ".join(f"`{a}`" for a in r["proposedApiMappings"][:4])
        if len(r["proposedApiMappings"]) > 4:
            apis += f" (+{len(r['proposedApiMappings'])-4})"
        props = ", ".join(f"`{p}`" for p in r["supportedProperties"][:3])
        if len(r["supportedProperties"]) > 3:
            props += f" (+{len(r['supportedProperties'])-3})"
        tests = f"{len(r['positiveTestIds'])}+ / {len(r['negativeTestIds'])}-"
        lines.append(" | ".join([
            f"`{r['id']}`",
            r["domain"],
            f"`{r['status']}`",
            apis or "—",
            props or "—",
            ", ".join(r["executionRoles"]) or "—",
            tests,
            r["remainingLimitations"].replace("|", "/"),
        ]))

    out_json = dump(dict(schema=1, target=api["version"], status="proposal", summary=summary, requirements=reqs))
    return summary, "\n".join(lines) + "\n", out_json


def check_backlog(base, catalog, properties):
    backlog = read(base / "handoffs/backlog.json")
    packages = backlog["workPackages"]
    seen, operations, fields = set(), [], []
    for package in packages:
        key = package["id"]
        require(key not in seen and set(package["dependencies"]) <= seen, key+" dependency order")
        seen.add(key)
        require(package["apiCount"] == len(package["apis"]) and
                package["propertyCount"] == len(package["properties"]), key+" count drift")
        steps = package["steps"]
        require(sorted(k for step in steps for k in step["apis"]) == sorted(package["apis"]), key+" steps drift")
        require([version(s["milestone"]) for s in steps] == sorted(set(version(s["milestone"]) for s in steps)),
                key+" duplicate or unordered steps")
        for step in steps:
            for name in step["apis"]:
                require(name in catalog and catalog[name]["milestone"] == step["milestone"]
                        and version(step["milestone"]) <= version(package["milestone"].split("-")[-1]),
                        key+" invalid milestone for "+name)
        for pid in package["properties"]:
            require(pid in properties and properties[pid]["api"] in package["apis"], key+" orphan "+pid)
        operations.extend(package["apis"])
        fields.extend(package["properties"])
    require(sorted(operations)==sorted(catalog) and sorted(fields)==sorted(properties), "Backlog coverage drift")
    require(backlog["totalApis"]==len(operations) and backlog["totalProperties"]==len(fields)
            and backlog["totalWorkPackages"]==len(seen), "Backlog totals")
    require(set(packages[0]["apis"])=={k for k,f in catalog.items() if f["milestone"] in ("0.1.0","0.2.0")}
            and len(packages[0]["apis"])==34, "Standalone boundary")


def traceability(base, api, catalog, properties, examples, outputs):
    """Resolve the independent brief against compiled interfaces, without executing the engine."""
    labels = read(base / "requirements/brief.json")
    links = read(base / "requirements/mappings.json")
    require(list(labels) == [row["id"] for row in links], "Missing, reordered or duplicate brief mapping")
    validate_packs(base,api,catalog)
    packages = {row["package"] for row in links if "package" in row}
    require(len(packages)==30, "Missing mandatory experience")
    packs = {r["id"] for r in read(base / "handoffs/official-packs-interfaces.json")["packages"]}
    systems = {r["system"] for r in read(base / "platform/replaceable-systems.json")["systems"]}
    groups = read(base / "requirements/inventory.json")["requirements"]
    by_call = {k:r for r in groups for k in r["proposedApiMappings"]}
    library = (base / "lua/forma_math.lua").read_text(encoding="utf8")
    rows = []
    lines = ["# Individual brief mappings", "",
             "Each row resolves a requested item to a contract or review artifact. A mapping is not proof of execution. "
             "See [machine-readable trace](traceability.json) for cases, dependencies and role requirements.", "",
             "ID | Requirement | Contract or artifact", "---|---|---"]
    for link in links:
        rid, doc = link["id"], link["document"]
        section = int(rid.split("-")[1])
        # Fixture checkouts copy the proposal alone. Protocols live at SDK root.
        source = Path(__file__).resolve().parents[1] / "proposals/v1" if doc.startswith("../../protocols/") else base
        require(doc[10:] in outputs if doc.startswith("generated/") else (source / doc).is_file(), rid+" missing "+doc)
        calls = link.get("apis", [])
        example = "generated/bindings.json" if calls else doc
        if "package" in link:
            package = link["package"]
            require((base / "examples" / package / "package.toml").is_file(), rid+" missing manifest")
            scripts = [p for p in examples if p.startswith(package+"/")]
            calls = sorted({k for p in scripts for k in examples[p]["calls"]})
            require(calls, rid+" empty example")
            example = "examples/"+scripts[0]
        if "utility" in link:
            require("FormaMath."+link["utility"] in library, rid+" missing Lua utility")
        if 7 <= section <= 42:
            require(calls or "utility" in link, rid+" missing implementation")
        require(set(calls) <= set(catalog), rid+" missing operation")
        for field, collection in (("type",api["types"]),("component",api["registry"]["components"]),
                                  ("hook",api["registry"]["hooks"]),("event",api["registry"]["events"]),
                                  ("pack",packs),("system",systems)):
            if field in link:
                require(link[field] in collection, rid+" missing "+field)
        prop = properties.get(link.get("property"))
        if "property" in link:
            require(prop and prop["api"] in calls, rid+" unresolved property")
        references = {by_call[k]["id"]:by_call[k] for k in calls}
        functions = [catalog[k] for k in calls]
        required = {p["type"] for f in functions for p in f["parameters"]}
        required.update(f["returns"] for f in functions)
        if prop:
            required.add(prop["type"])
        if "type" in link:
            required.add(link["type"])
        positive = [prop["positiveTest"]] if prop else ["accept-"+k for k in calls]
        negative = [prop["negativeTest"]] if prop else ["reject-"+k for k in calls]
        row = dict(link, description=labels[rid], section=section, apis=calls,
                   groups=sorted(references), example=example, positiveTestIds=positive, negativeTestIds=negative,
                   types=sorted(required-set(api["callbacks"])), callbacks=sorted(required & set(api["callbacks"])),
                   roles=sorted({role for f in functions for role in f["environments"]}),
                   capabilities=sorted({g for f in functions for g in [f["capability"],*f.get("additionalGrants",[])]}),
                   features=sorted({f["feature"] for f in functions}),
                   dependencies=sorted({r["nativeDependency"] for r in references.values()}),
                   limitations=sorted({r["remainingLimitations"] for r in references.values()}),
                   status="mapped" if calls or "utility" in link else "artifact_review",
                   nativeExecution="unverified", packagedExecution="unverified")
        rows.append(row)
        target = link.get("property") or link.get("utility") or link.get("package") or ", ".join(calls) or doc
        lines.append(f"{rid} | {labels[rid].replace('|', '&#124;')} | [{target}](../{doc})")
    return {"traceability.json":dump(dict(count=len(rows), items=rows)),
            "traceability.md":"\n".join(lines)+"\n"}


def validate_packs(base, api, catalog):
    data = read(base/"handoffs/official-packs-interfaces.json")
    known = {"string","integer","number","boolean"} | set(data["records"]) | set(api["types"])
    def check(kind):
        require(kind.removesuffix("[]") in known, "Unknown pack type "+kind)
    for fields in data["records"].values():
        for value in fields.values():
            check(value)
    pending = {p["id"]:p for p in data["packages"]}
    require(len(pending)==len(data["packages"])==22, "Pack catalogue drift")
    resolved = set()
    while pending:
        ready = {k for k,p in pending.items() if set(p["dependencies"])<=resolved}
        require(ready, "Unknown or cyclic pack dependency")
        for key in ready:
            pack = pending.pop(key)
            require(set(pack["exports"])==pack["contracts"].keys() and
                    set(pack["events"])==pack["eventData"].keys(), key+" untyped pack interface")
            require(set(pack["sharedTypes"])<=data["records"].keys(), key+" unbound type")
            require(all(n in catalog or n in api["namespaces"] for n in pack["nativePrimitives"]),
                    key+" unknown native primitive")
            for kind in pack["eventData"].values():
                check(kind)
            for contract in pack["contracts"].values():
                require(contract["permission"] in pack["permissions"], key+" missing pack permission")
                for kind in contract["input"].values():
                    check(kind)
                check(contract["output"])
        resolved.update(ready)

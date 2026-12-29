# Forma SDK 1.0.0 proposal

Design and test inputs only. The [current SDK](../../README.md) remains 0.1.0. No Unreal runtime, npm package, backend or asset cooker is included. Begin with the [examples](examples/README.md), [reference](generated/reference.md) and [coverage](generated/coverage.md). A target version tells you where to look for implementation work. Every native row still needs evidence.

**Windows runtime implementers** start with the [Claude Code handoff](handoffs/claude-code.md), then use the [runtime decisions](specs/implementation.md) and [native results protocol](conformance/native.md). The [resource lab](examples/creator-lab.md) maps twelve creator scenarios to executable Lua fixtures.

## First workspace

Install LuaLS in VS Code. In a **separate scratch folder** copy one numbered example, create .luarc.json with the following settings and adjust the relative path. Leave the linked project's .forma folder alone.

```json
{"runtime.version":"Lua 5.4","workspace.library":["../forma-sdk/proposals/v1/generated/lua"]}
```

Open that folder alone. Type Forma.Events. and inspect On. Hover the callback and follow the result's data field. If only three namespaces appear, check the library path. If two Forma globals appear, remove the current library from this scratch workspace. Never include editor files in [scripts]. A resource is a package.toml plus declared scripts and assets. See [hunt](examples/hunt/package.toml). Use forma validate from a package directory to check its shape. Do not run proposal examples in the current client.

Start with [local events](examples/04-events.lua). The first emit should report one delivery and log Score 5. The second should report zero. For a delayed action inspect [countdown](examples/06-timers.lua). If no callback fires check state, grants and tick budget in that order. If Get fails, check the code before indexing data. A false permission answer differs from a denied query.

## Reading path

Start the expanded design with [creator architecture](platform/README.md), [registry rules](platform/interception.md), [experience analysis](platform/experiences.md) and [review status](platform/STATUS.md). The [catalogues](generated/registries.md), [binding inventory](generated/bindings.json) and [Unreal handoff](handoffs/unreal-creator.md) describe the proposal. The separate [IPC protocol](../../protocols/development/v1/README.md) can advance independently.

Edit platform/registry.json to change event payloads, approved component profiles, hooks and provider slots. Regenerate the proposal and candidate deferred index. The compiler checks target gates and generates narrowed LuaLS calls. Selection is an example experience sidecar. Never include either file in current release ZIPs.

- [Values, naming, lifecycle, roles, character, world and interactions](specs/runtime.md)
- [Events, exports, timers, config and permissions](handoffs/windows-runtime-v0.2.md)
- [Security, grants and budgets](handoffs/security.md), [grant index](generated/capabilities.md), [network and authority](handoffs/networking.md), [persistence](specs/data.md)
- [WebUI and JavaScript](handoffs/webui.md), [assets](handoffs/modkit-integration.md), [package migration](compatibility/packages.md)
- [Roadmap](ROADMAP.md), [decisions](DECISIONS.md), [evidence](compatibility/review.md), [checklist](STATUS.md)
- [Windows sequence](handoffs/windows-runtime-roadmap.md), [CLI](handoffs/cli-integration.md), [packs](handoffs/official-packs.md)

## Authoring

Run from SDK root with Python 3.9+ standard library. Substitute the path to a trusted Lua 5.4 compiler on Windows or macOS.

```sh
python3 scripts/generate.py
python3 scripts/generate.py --check --luac luac5.4
python3 scripts/generate.py --target proposal-v1
python3 scripts/generate.py --target proposal-v1 --check --luac luac5.4
python3 -m unittest discover -s tests -v
lua5.4 tests/examples.lua
lua5.4 tests/creator.lua
lua5.4 tests/shop.lua
python3 scripts/runtime_contract.py
node --check proposals/v1/examples/store/ui/shop.js
```

The frozen current schema supplies inherited signatures. compatibility/legacy.json supplies their examples and errors. compatibility/extensions.json adds calls in inherited namespaces. Edit one file per domain in schemas/ using [module schema](module.schema.json). Each namespace belongs to one module. The compiler evaluates the schema subset and validates references separately. Declare shared records, handles, string enums and callbacks in schemas/types.json. Optional fields end in ?. Type expressions use LuaLS unions, arrays and string-keyed tables. In new entries returns describes successful data and a dash means no payload. The compiler creates the result record, completion callback for tasks, since, runtime bounds, links and common errors. Null parameter default means omitted Lua nil. Declare exact grants and features in compatibility/. Update bridge/methods.json for TypeScript signatures. Regenerate, inspect all generated changes and add cases. Only edit sources.

Schema and static checks cover shape, names, types, direct call references, documentation links and deterministic output. luac parses declarations, individual snippets and files without execution. Mock tests only exercise selected example control flow. [Cases](conformance/cases.json) require a future native harness. No static scan proves dynamic dispatch, runtime grants or native behaviour.

## Common questions

**Can a client move another player?** Only an authority can commit a teleport. Send a typed request to a server handler which checks permission and destination.

**Why is my export missing?** Check the direct dependency, role, provider state, name and effective grant. Never cache across restart.

**Can I run offline?** Standalone uses local policy and persistence. Skip network, identity, voice and travel modules. A local hunt needs only built-in content and core modules.

**How does this become supported?** Require all mandatory roadmap gates and native evidence for each advertised role. Resolve mismatches, freeze a reviewed snapshot, test CLI install/link, migration, locked packages and rollback on three OSes. Coordinate runtime, CLI and packs releases. Only then promote approved files to root in a separate reviewed change, update VERSION and changelog and retain the prior SDK for pinned projects.

## Review and evidence

See the [requirements audit](AUDIT.md) and [per-example requirements](generated/examples.json). The generator validates direct calls, argument counts for non-overloaded signatures, role restrictions, normalized example manifest grant lists, module dependencies and milestone floors. Dynamic references and Lua value types need further review. The CLI remains authoritative for package validation.

The compatibility directory contains shared parameter documentation, the platform error registry, feature minimum versions and module dependencies. A function can override parameter descriptions, ownership, cleanup and detailed behaviour locally. Inherited signatures stay frozen. Update their proposal-only behaviour and native evidence in compatibility/legacy.json.

For implemented and verified entries supply an evidence array with one record per supported environment. Each record contains runtime, binding, commit (40 lowercase hex characters), test and environment. Use partially_supported for incomplete role coverage. The generator checks record shape, coverage and role version bounds. A reviewer must confirm the referenced commit, binding and successful native test execution independently. Pending and unavailable entries cannot claim positive evidence. Verified entries cannot retain unresolved mismatches.

## Implementation review

Read the [source findings](compatibility/review.md), [standalone candidate](../../candidates/0.2.0/README.md), [communication and gameplay decisions](specs/expansion.md), [historical experience checks](specs/gaps.md) and [documentation index handoff](handoffs/docs.md). The original audit is historical. The native checkout is now reviewed at source level. Target verification remains pending.

# Windows native implementation and verification

Use the immutable SDK bundle in a fresh checkout. Work in the runtime repository for native code. The SDK is read-only to runtime agents. Begin with framework.md, security.md, foundation.md, backlog.json, generated/bindings.json, generated/registry.json, generated/properties.json, generated/runtime.json and conformance/native.md. Process WP-01 through WP-18 in dependency order. Use exact descriptors and the existing Unreal C++ services. Implement each permitted role, deny all others, and verify stop, error, travel, reload and revocation cleanup. Never stub an unavailable service or infer a Lua parameter. Report a failing example and exact ID to 01.

Run from SDK root in PowerShell with Python 3.9+, Node, Git and Lua 5.4. Use cmd redirection to preserve UTF-8 in Windows PowerShell.

```powershell
py -3 scripts/generate.py --check --luac luac.exe
py -3 scripts/package.py --check
py -3 -m unittest discover -s tests
lua.exe tests/framework.lua
cmd /c "py -3 scripts/runtime_contract.py --platform Win64 --plan > dist\Win64.json"
py -3 scripts/scenarios.py C:\Build\FormaScenarioAdapter.exe
py -3 scripts/runtime_contract.py --platform Win64 --verify C:\Build\observations.json
```

Use the native adapter only in a test build. Feed each independent JSON scenario over stdin and return its exact result on stdout. For the full plan run Editor, packaged Development and supported Shipping configurations separately. Record executable revision and evidence files per ID, including unsupported and blocked roles. Supply a dedicated authority build for server probes. Exercise real process launch, prior-peer rejection, first approval, changed grants, timeout, stop and rollback. A static plan or self-generated passing report supplies no native evidence.

For 06 and 07 regenerate the pin in Tools/contract.py and all generated native inputs from the coordinated SDK checkout. Run the migration tests in specs/runtime.md, then 08 using the networking handoff. Record new executable hashes and receipts. Never transfer old execution evidence to the changed contract.

# Joint 1.0.0 integration gates

**Target** SDK, runtime, CLI and client 1.0.0. This is an opt-in engineering profile. The public 0.1.0 agreement and its signed SDK 0.1.2 distribution remain unchanged. Keep the standalone 0.2.0 projection isolated.

| Owner | Inputs | Required evidence |
|---|---|---|
| SDK | [Typed API](../generated/api.json), [requirements](../generated/traceability.json), [properties](../generated/properties.json), [simulation](../specs/simulation.md) | Regenerate with no drift. Pass structural, Lua, bridge, protocol, package and compatibility suites. |
| Runtime | [Claude instructions](claude-code.md), [incremental backlog](backlog.json), [bindings](../generated/bindings.json), [scenario seeds](../generated/role-scenarios.json) | Import the exact SDK revision. Supply native observations and logs for every supported platform and role using the [results protocol](../conformance/native.md). |
| CLI | [Installer contract](cli-integration.md), [package compatibility](../compatibility/packages.md), [diagnostics](../../../protocols/development/v1/diagnostics-extension.md) | Verify signatures before install. Exercise online, frozen, offline, uninstall, rollback, editor linking, unsupported role and missing module cases. Keep a separate candidate channel. |
| Client | [Unreal handoff](unreal-creator.md), [development protocol](../../../protocols/development/v1/README.md), [bridge](webui.md) | Execute all resources with cooked fixtures, packaged Shipping with consent on and off, cancellation, owner reload and disconnect. Preserve isolation when SDK, CLI, content or server versions differ. |

## Build sequence

Freeze a reviewed source revision and generate one contract fingerprint. Implement WP-01 in standalone first. Then follow the package dependencies and sort each package by its steps. The binding module and minimumRuntime for the selected role override the package's organizational label. Earlier shared code cannot activate a later server operation. Stage optional features disabled until their asset, service and module prerequisites pass. For each step inspect every binding's parameters, named return type, callback and required grants. Use the selector's closed record where applicable. Run the matching scenarios and every related property pair before proceeding.

Use a common test world at 60 Hz and capture each change before and after cleanup. Include generation, world, caller, target, grants, module versions, prior value, result, replicated observation and orphan count. Record any fallback, hardware limitation or unavailable external service separately. A report can establish that all observations were supplied. Only a review of original logs and the packaged build establishes compatibility.

## Outstanding evidence

The SDK cannot establish native prediction fidelity, live Chaos rebuild safety, skeleton compatibility, provider availability, lawful asset entitlements, backend durability or client performance on its own. Use the dependency and remaining limitation on each [requirement group](../generated/requirements.md). Validate the 30 named resource experiences on target builds and the [optional package contracts](official-packs.md) with their providers. No sibling project version has been changed. Release requires separately reviewed API freeze, build provenance, platform results, migration test and signing authorization.

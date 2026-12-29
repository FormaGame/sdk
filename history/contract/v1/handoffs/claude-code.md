# Claude Code · implement the Forma runtime on Windows

Work in the FormaGame/forma checkout. Treat the adjacent FormaGame/sdk checkout as read-only. Resolve its absolute path first. If only the installed 0.1 SDK is available, obtain the reviewed full SDK source revision from the operator. Do not guess the target from the most recent GitHub release. Record the SDK commit, clean/dirty state, contract fingerprint, engine commit, build configuration, Unreal version and installed modules in your work log. Do not publish, tag, change the SDK, change the CLI, or silently expand the public Lua surface.

Your task is implementation, integration and actual execution of the contracts below. Work in order. Keep the supported profile and the standalone 0.2 candidate isolated throughout. Build the complete 1.0 proposal behind an explicit development profile. Gate unavailable services. Report a precise blocker with call ID, role, conflicting requirements and reproduction if native feasibility requires an SDK change. Do not fill missing engine work with a success stub or implement a new public function to solve a private engineering problem.

## Start with these inputs

From the SDK checkout in PowerShell, with Python 3.11+ and the project’s trusted Lua 5.4 compiler on PATH, run the following. The redirection writes the plan into the engine checkout's ignored Saved folder. Use PowerShell 7 UTF-8 output. Set the first variable to the actual engine checkout.

```powershell
$EngineRoot = (Resolve-Path ..\forma).Path
$Out = Join-Path $EngineRoot 'Saved\FormaContract'
New-Item -ItemType Directory -Force $Out | Out-Null
$env:PYTHONDONTWRITEBYTECODE = '1'
foreach ($Target in 'current','candidate-0.2.0','proposal-v1') {
    py -3 scripts/generate.py --target $Target --check --luac luac
    if ($LASTEXITCODE -ne 0) { throw "Contract drift in $Target" }
}
py -3 scripts/development.py --check
if ($LASTEXITCODE -ne 0) { throw 'Development protocol drift' }
py -3 scripts/runtime_contract.py --plan | Set-Content -Encoding utf8NoBOM (Join-Path $Out 'plan.json')
if ($LASTEXITCODE -ne 0) { throw 'Cannot generate native plan' }
```

The supported [agreement](../../../specs/runtime.md), [source inventory](../../../specs/native-compatibility.md) and [closed 0.2 implementation instructions](../../../candidates/0.2.0/handoffs/claude-code.md) govern those profiles. Do not infer the current client’s execution policy from a historical commit. Review [revision differences](../platform/review.md) and the actual target source. Preserve the explicit candidate policy and require native consent where applicable.

For the future profile start with [runtime.json](../generated/runtime.json), the 18 incremental work packages in [backlog.json](backlog.json), and the 500 granular property definitions in [properties.json](../generated/properties.json). Read [binding import rules](unreal-creator.md), [runtime decisions](../specs/implementation.md), [value and lifecycle rules](../specs/runtime.md), [security](security.md) and [dispatch rules](../platform/interception.md). Read each domain's linked specification before implementation. The generated [bindings](../generated/bindings.json) supply call IDs, ordered arguments, omissions, return shapes, callbacks, grants, per-role floors, limits, selectors, hook points, errors, cleanup, examples and test IDs. Resolve named types in [api.json](../generated/api.json), discriminants in [registry.json](../generated/registry.json), acceptance in [cases.json](../conformance/cases.json), and requirement traceability in [requirements.json](../generated/requirements.json). Implement one work package (`WP-01`..`WP-18`) at a time rather than combining hundreds of unrelated APIs into a single milestone. Preserve the existing Forma Developer Mode and per-project consent architecture in Shipping/Development builds (no separate Unreal Development build required). The registry operation's own requirements supersede generic registration availability. Apply all requiredGrants. Never substitute a broader union for the selected record. A disagreement is a failing gate. Historical audits and example variable names cannot override these contracts.

## Version 1 integration inputs

Read the [individual mappings](../generated/traceability.json), [role fixtures](../generated/role-scenarios.json), [property vectors](../conformance/property-values.json), [simulation rules](../specs/simulation.md) and [joint acceptance gates](version-one.md). Apply the work package steps in dependency order and select bindings only when the role floor is met. The first package is the closed standalone projection. Never add the later resource reload and server identity operations to that projection. Generated examples use named fixture values. A case description is a test instruction, not an engine execution result.

## Implementation sequence

1. Read repository instructions. Locate FormaLuaRuntime, LuaBindings, ResourceSubsystem, execution/developer policy, session and gameplay subsystems, Lua automation suites, project file, actual target names and installed engine association. Build and run existing editor automation first. Capture baseline behavior, registrations and failing tests. Preserve source changes present before your work.
2. Reconcile the 11 legacy bindings and regress command validation, exact result counts, role policy, errors and teardown. Then implement the standalone candidate against its own generated schema and acceptance adapter. There must be exactly 34 reachable functions in this profile, no server runner or gameplay declarations. Run every candidate scenario including failure cases and lifecycle ordering. Verify no proposal-only names by walking the actual global table after initialization.
3. In parallel with the candidate milestones implement the independent [Windows development transport](../../../protocols/development/v1/unreal.md). Exercise the entire [shared transcript](../../../protocols/development/v1/exchange.json), rejection fixtures, child-handle authentication and partial streams. Require a real Rust peer for packaged acceptance. Keep IPC out of the Lua API and the regular play path.
4. For the full proposal, import descriptors at build time. Generate immutable IDs and closed marshalling tables. Bind explicit reviewed C++ adapters. Reject duplicate/unresolved types and adapters, unclassified capabilities, accidental symbols or wrong overload arity. Never load contract JSON from a game resource. Implement generation-bound handles, protected scheduler, copied payloads, task state machine, deny-by-default gates, feature discovery, deterministic startup and reverse teardown before dependent gameplay.
5. Work in numeric milestone order, filtering each role using minimumRuntime. For 0.3 implement roster and identity before pawn creation, controllers, input, camera, early movement and provider activation. For 0.4 implement world epochs, poses, entities, tags, queries, native event bus, transactional hooks, damage routing, interaction reservations and zones. Build the provider and registry mechanisms once. Enable individual targets only when their own gate is available. Test unpossessed selection, world loss during a callback and competing hook planners.
6. For 0.5 implement layouts, focus routing, prompts and [WebUI](webui.md). For 0.6 bind the [offline journal and private data services](../specs/data.md), conditional roster writes and pending asynchronous exports. Verify recovery after fault injection and revocation during work. Verify optional services disabled.
7. For 0.7 implement the [authenticated transport](networking.md), isolated server states, audience/instance membership, admission boundaries and role-split package verification. Revisit every earlier role-delayed call. Run standalone, remote, listen client plus server in separate states, then dedicated with two clients. Test duplicate delivery, forged subjects, replay and authority loss. Never use a shared Lua state for the listen host.
8. For 0.8 implement dynamic components, locomotion, prediction, appearance and animation, combat and recovery, vehicle class dispatch, native AI, spatial queries and presentation. Use pinned built-ins for early tests. For 0.9 verify [cooked catalogs](modkit-integration.md), streamed world transitions, interiors, media and cinematics. Exercise every [reference flow](../examples/creator-lab.md) with compatible test content and the corresponding negative fixture. Validate the nine providers and restore defaults after forced failures.
9. At 0.10 reconcile installation and compatibility against the existing signed SDK distribution protocol. At 0.11 exercise optional service profiles with authenticated identity, user-approved voice, admission, directory and transfer recovery. Keep disconnected standalone functional. For 0.12 run the [aggregate load tests](security.md), sandbox review, memory leak checks, cooked Win64 Development and all migration and rollback gates in the [roadmap](../ROADMAP.md). Do not promote the public release as part of this task.

After each step rebuild the actual Unreal targets, run relevant unattended automation and inspect logs for failed assertions, zero discovered tests and skipped suites. Use a graphics-capable run for viewport, renderer, browser, skeletal and input tests. A headless pass cannot certify these. Implement deterministic test clocks, fixture assets and services in the automation target only. Expose no Lua test globals. Use the SDK's [native results protocol](../conformance/native.md). Compare live registered names against the allowlist for every profile. Collect native failures even if SDK generation passes.

## Completion

Return changed engine files, SDK fingerprint, implementation inventory by ID and role, automated test names, logs and timings, failed or unavailable features and explicit deviations. Include command lines for reproducibility. Supply the Win64 results file and rerun from the SDK root.

```powershell
py -3 scripts/runtime_contract.py --verify (Join-Path $Out 'results.json')
if ($LASTEXITCODE -ne 0) { throw 'Incomplete or inconsistent native results' }
```

The final check requires the full profile. Keep partial results as partial, with the failed IDs listed. Do not invent observations. Manual play, packaged platform evidence, service integrations, privacy review and owner sign-off remain separate gates.

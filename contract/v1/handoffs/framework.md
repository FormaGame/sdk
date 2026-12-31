# Forma Framework 1.0.0 handoff

Use one SDK identity for Client, CLI, Runtime and SDK. The contract defines the target. Installers and launchers must independently verify actual build support for every role. Never enable a missing service on version alone.

## Integration audit

Reviewed SDK 90f60e14aae13e6394faa5646051da3ba9067f56, Forma 13f7f5adffac074961407f5c6e1a9e76da0619dd (IntegrationHandoffs, SdkQuestionCreatorGrants, RuntimeCoverage and native math) and CLI 9e74553df08f5d72ee1a79f49c4853c1575fc8de (src/developer). The working standalone profile covered 34 calls. The client reported 52 Development scenarios on its earlier build. It counted 75 existing bindings, 142 foundations, 392 contract rows and 70 dedicated server blockers. These historical categories do not establish a single verified 1.0.0 cell. Require new reports for each platform and build. The installed Unreal dedicated build limitation remains a server dependency.

The SDK previously had separate foundation, standalone and expansion inputs with conflicting install selectors and floors. WP-01 preserves all 34 standalone signatures, arities, authority, failures, grants, ownership and cleanup. Additional roles use the full contracts. Tasks.Cancel now applies to production task handles where implemented. Use generated/reconciliation.json and generated/ids.json for the exact migration ledger. Every WP is required. Keep unavailable services visibly blocked.

CLI currently caps schemas/api.json at 1 MiB, checks an incompatible tooling range and emits an older template. Adopt the complete allowlist, limits and version in the CLI handoff. The first-project fixture declares commands, log and resources explicitly. A request in package.toml grants nothing. No project policy is required for benign local development. The old peer rejected first-run developer sessions immediately. IPC 2 permits native approval while pending and explicitly signals revocation. Manifest schema 1, lock schema 1 and distribution schema 1 remain independent.

## Native decisions

Use descriptors/semantics.json and fixtures/boundaries.json in the archive. Normalize each ray once before intersection. Reject lengths at or below 1e-6. Distance is in metres. Reject nonfinite or out-of-range interpolation factors with invalid_arguments. Curves clamp outside strictly increasing keys. For a segment of duration d with normalized time u and v=1-u use (1+2u)v²a + uv²d·out + (1+2v)u²b − u²vd·in when both slopes exist, including zero. Otherwise use the selected easing. Use unsigned 32-bit wrap for seed and stream. A zero seed substitutes 0x6D2B79F5 before stepping. Return the next seed as integer and divide it by 2^32 for value.

Convert world points, displacement and velocity from SDK metres to Unreal centimetres as (100x,−100y,100z), invert on return. Reflect directions without scaling. Conjugate rotations with diag(1,−1,1). Tag the authoring or cook boundary and never convert already cooked data again. Count callback entries including throws during the last completed frame, excluding direct native calls. Exports without explicit versions report the provider package version. Named Zones.Register and RegisterShape dispatch the local callback first, then queue zone.entered or zone.exited once per player edge with zone and player. No repeated event while inside, no topic without a name. Enforce native subscription grants and the same instance and role. Drop retired generation events.

Use the security, foundation and IPC handoffs for exact authorization, timing and teardown rules. Standalone, presentation client and authoritative server each require separate validation. Use existing Unreal C++ services and protected Lua states. Never expose a fixture adapter to game scripts.

## Coordinated server migration

Use compatibility/fingerprint.sha256 and compatibility/server.json from the same verified build. Include serverRules and every server.* schema from scripts/framework.py in normalization. Rebuild CLI pins, Unreal descriptors and receipts together. Historical 01 and multiplayer 08 results are evidence only. Read specs/runtime.md and specs/server.md in the SDK distribution for 06–08A lifecycle, security and interoperability. Developer IPC and gameplay manifests retain independent versions.

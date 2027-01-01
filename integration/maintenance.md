# Historical 06/07 SDK maintenance receipt and migration ledger

The S28–S35 maintenance contract supersedes the pins below. Read integration/S28-S35-consumers.json for the current migration. Use compatibility/fingerprint.sha256 for current work.

SDK base c1c645a0a222b8869d3fb54f2cb83b801f85707e. Reviewed Forma a48c91958ef0bc8a97aee77f6165d226830229cd, CLI 6788403f0a14a318185e6a9fd52a57173c48fc45 and packs 7ee110885e7068f84d76c2f3d4bf222eda8c25f7 read-only. The Windows adapter and executable sources are different. See windows06.json for the 06 build revision and its patch.

## Coordinate before switching consumers

One Framework 1.0.0 target. The old public SHA-256 was `ad046f15d70cdcfa1028c1be59e0c8ca17897354c8ab6a79292c47a3414921cc`. The corrected SHA-256 is `41bf9a1dd0a9424f669d42f0c7afc13c68d00b10171e66a6bfa96663b52375eb`. The executable binding error additions are S6 and S7. The normalized public definitions also carry clarified behavior in S8–S11 and S13 and explicit quotas already present on generated Config.OnReload and Hooks.Replace bindings. No signature, ID, grant, role, wire version, SDK range or manifest changes. The example correction, verification tools and evidence alone do not require new fingerprints.

1. Keep the signed historical artifacts and 01 engineering ZIP (43e2aec6b620ead218c827b954d1d695e4b3fb516c205afa5dcd6514d3eaa035) intact. Only use the latter with the exact reviewed replay lock. Re-run the Windows guide for 06 independently.
2. Agree on one SDK checkout and its internal source.json, ZIP and fixture signature. Compare the independently reviewed archive digest in integration/archive.sha256. Run generation, diagnostics, signed verification and all three plan checks. Preserve fixture-only trust. No release key or installer trust changes.
3. CLI must review src/developer/sdk/manifest.rs FINGERPRINT and fixtures, rebuild and repeat archive.rs verification, install, link and check. The reviewed binary correctly rejects the changed digest. Do not accept a list of old and new fingerprints. Forma must coordinate Tools/contract.py, regenerate native descriptors and error tables, implement the decisions in specs/runtime.md, rebuild and reissue producer receipts. Refresh diagnostics compatibility and runtime inventory.
4. Packs must update scripts/shop_scenarios.py and fixtures/shop expected messages and documentation after the matching CLI and runtime arrive. Use -SkipCliSync during real watcher tests. No resource manifest migration. Rebuild the lock and rerun each producer before accepting new evidence. CLI issues C1–C5, diagnostics negotiation and Shipping profiling remain with their owners.

## Decisions and remaining work

All rows below have SDK implementation and regression coverage. External execution is pending unless explicitly stated. S1–S4 are tooling. S5 clarifies IPC ownership. S6–S13 reconcile public runtime behavior. S14–S15 are sample and task guidance. See specs/runtime.md for ordering and lifecycle and protocols/development/v2/clarifications.md section 8 for reload.

| ID | Problem and SDK resolution | Executable coverage | Affected owners and status |
| --- | --- | --- | --- |
| S1 | Shared 120 s could never finish. Dispatch Shipping per probe with bounded monotonic aggregate and verify recorder timing. | test_s1_scheduler, test_external | SDK done. Forma rerun seven real sessions |
| S2 | Installed UE has no Git commit. Lock schema 2 validates distribution, metadata, build and adapter pins, matching source peer for dedicated. | test_s2_engine | SDK done. Forma provide signed-off Win64 files and future source build |
| S3 | Editor inflated platform gates. Count named producers only, retain full matrix and rejection of mixed runs. | test_s3_replay, test_other_milestones | SDK done. CLI and Forma supply execution evidence |
| S4 | Missing node obscured signature failure. Add scoped preflight and explicit executable diagnostics. | test_s4_missing_tools, preflight.py | SDK done. Run windows scope on target |
| S5 | Open journal caused busy. Scope peer validation through atomic decision and recover on interruption. | test_s5, feedback.py rollback transcripts | SDK clarified. CLI and Forma repeat real open-guard test |
| S6 | Publish lacked quota and recursion errors. Declare both with atomic admission and depth precedence. | test_s6 | SDK fixed. Forma regenerate |
| S7 | Versioned export omitted registration limit. Declare quota after duplicate. | test_s7_s8 | SDK fixed. Forma regenerate |
| S8 | Stopped compatibility provider ambiguous. Direct stopped returns missing_export. Mismatch succeeds false. | test_s7_s8 | SDK resolved. Forma recheck transition |
| S9 | Invalid phase sample. Use running and guard lobby reset. | test_s9, LuaLS regeneration | SDK fixed. Forma verify revision and edge |
| S10 | No version in experience files. Derive display-only build metadata from committed lock. | test_s10 | SDK resolved. CLI keeps schema 1, Forma verify rollback |
| S11 | Ambiguous live callbacks. Only committed changed keys to new generation. | test_s11 | SDK resolved. Forma confirm ordering and filtering |
| S12 | No live failure recipient. Emit sanitized rollback edge to reauthorized restored direct consumer. | test_s12 | SDK specified. Forma implement and demonstrate in Shipping |
| S13 | Unchosen planner and failure policy unclear. Conflict, abort, reset or remove on third consecutive failure. | test_s13 | SDK resolved. Forma verify fallback and reload |
| S14 | Full UI providers unavailable. Add standalone examples/hud-provider and keep full reference separate. | tests/hud.lua, check_resources.py | SDK and package checks passed. Forma demonstrate takeover |
| S15 | Deferred subscription cannot test task cancellation. Use first real task from WP-04 Player.Possess. | test_s15, existing async matrix | SDK resolved. Forma blocked on possession, controller and lease |

## Evidence boundary

Run `python3 scripts/reconcile.py --assignment 07 PATH/RuntimeInventory.json` against the exact Forma Git blob with original line endings. reported07.json records the input hash, builds, names and observed counts. All 679 names, argument lists, results, roles, authority, capabilities and WP owners matched. The two error additions are enumerated. Compared 115 event, 40 hook and 14 slot registries. Client-reported counts are 96 Development, 94 Shipping, 25 event sources (24 seen in Shipping), three hook targets and two slots. Localization.Get and Tasks.Cancel lack Shipping success. Debug.InspectEntity needs the entity registry. Independent native and Shipping credit remains zero. The Windows 08 handoff in contract/v1/handoffs/networking.md distinguishes foundational transport from WP-18. Source UE, a native peer, a dedicated binary and a paired runner remain required for network acceptance.

# CLI Work Order & Integration Handoff

Retain `VERSION`, `schemas/api.json` and `lua/library/forma.lua` discovery, `FORMA_DATA_DIR` selection and `.forma/forma.lua` byte comparison. Preserve `sdk install`, `list`, `use`, `info`, `remove` and `link`. Keep templates on the current `0.1.0` profile until native evidence exists. Add an explicit future proposal selector with a separate library path and clear warning. Never merge stable and proposal LuaLS libraries into one workspace.

## Proposal Validation, Property & Role Preflight

Consume [preflight rules](../compatibility/packages.md) and the expanded proposal artifacts (`generated/api.json`, `generated/properties.json`, `generated/registry.json`, `generated/compatibility.json`) in `forma doctor` and `forma check` with machine-readable JSON diagnostics:
- Distinguish syntax errors (`luac5.4`), manifest metadata, static call scans, role availability (`standalone`/`client`/`server`), property range violations, target-specific registry grants (`NativeEvents`, `Hooks`, `Components`, `Features`), and native evidence status.
- Warn on dynamic lookups and pending native coverage. Never fabricate native verification.
- Preserve schema 1 strictness, lock reconstruction, `--split` client/server archive boundaries, and `--frozen` offline installs across all 34 reference packages in `proposals/v1/examples/`.
- Add CLI fixtures for absent runtime, `^0.1` vs `0.2`, stale links, unsupported server calls in client scripts, omitted registry target grants, missing optional feature modules, catalog mismatch, and side-by-side SDK selection.

## Standalone 0.2.0 Candidate Selection

At CLI `7d4050b`, `developer/sdk.rs` checks `^0.1` before linking. Keep this gate. Add a separate explicit candidate registration keyed by channel and exact `0.2.0` plus compiled contract digest. Require `candidates/0.2.0/generated/{api.json,compatibility.json,lua/forma.lua}`, status `candidate`, exact target, Lua 5.4, and complete 34-call standalone projection. Refuse `0.2.1`, unknown versions, proposals, and mismatched hashes until deliberately allowlisted. Never infer channel from directory name. Store opt-in per workspace, display it in `info` and `doctor`, atomically replace a single annotation file, and restore stable selection on removal.

Implement a read-only policy and config check using [operator rules](../../../candidates/0.2.0/operator/README.md) and compare diagnostics with `scripts/policy.py`. Reject unknown keys and duplicate JSON keys. Never copy operator policy into a resource archive.

## Development Protocol v1 & v1.1 Diagnostics

Implement [Rust CLI development transport](../../../protocols/development/v1/rust.md) against the frozen 53-rule [message.schema.json](../../../protocols/development/v1/message.schema.json) and [exchange.json](../../../protocols/development/v1/exchange.json). When negotiating with compatible runtimes, advertise optional `"diagnostics.v1.1"` ([diagnostics-extension.md](../../../protocols/development/v1/diagnostics-extension.md)) to expose live resource metrics, entity/component inspection, network stats, and dependency-tree reloads under Developer Mode consent.

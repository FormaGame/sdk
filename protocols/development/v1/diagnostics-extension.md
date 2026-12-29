# Development Protocol v1.1 Diagnostics Extension (Proposal)

> Backward-compatible extension notes for [Forma Development Protocol v1](README.md).
> Preserves all 53 frozen v1 wire rules, Developer Mode opt-in, per-project explicit consent, inherited-handle authentication, and packaged Shipping compatibility (no separate Unreal Development build required).

## Profile selection

The original hello is closed. Do not add capability flags to it. The CLI and client must both advertise `diagnostics.v1.1` in their trusted launch profiles. The launcher selects the intersection before opening the channel and transmits the profile through the inherited launch configuration. An absent or unknown profile selects base v1 only. Keep the same explicit consent, transport, authentication, hello, ready and shutdown exchange. Only after ready, validate additional frames against [diagnostics.schema.json](diagnostics.schema.json). Reject extension frames on base sessions.

| Method | Direction | Purpose | Data Returned |
|---|---|---|---|
| `diag.runtime` | CLI → Runtime | Runtime discovery & SDK compatibility check | Engine version, SDK contract fingerprint, active role, loaded feature modules |
| `diag.resources` | CLI → Runtime | Inspect resource states, dependencies & generations | Per-resource ID, version, state, generation, dependency health |
| `diag.logs` | Runtime → CLI (event) | Structured logs, errors, warnings with source file/line & stack traces | Level, resource ID, message, source location, sanitized Lua stack frames |
| `diag.entity` | CLI → Runtime | Authorized entity & component snapshot inspection | `FormaEntityDiagnostics` (transform, components, tags, network ID, owner) |
| `diag.network` | CLI → Runtime | Network throughput, RTT, topic rate-limit & dropped-message stats | `FormaNetworkStats` + per-topic counters |
| `diag.scheduler` | CLI → Runtime | Inspect active events, subscriptions, timers, hooks & handle counts | `FormaOwnedObjects` + timer/subscription registries |
| `diag.profile` | CLI → Runtime | Resource memory bytes, tick CPU microseconds & callback timing histograms | `FormaDebugMetrics` + top slowest callbacks |
| `resource.reloadTree` | CLI → Runtime | Reload a target resource plus declared dependents & config snapshot | Ordered stop/start generations and reloaded config keys |

## Security & Consent Guarantees

- Never exposed as ambient Lua globals to ordinary gameplay scripts; accessible only through authenticated Developer Mode IPC or explicit `debug.trace` capability for self-metrics (`Forma.Debug.GetMetrics`, `InspectEntity`, `Profile`).
- Never executes arbitrary shell commands, never reads files outside the consented project workspace, and automatically revokes all active diagnostic streams when the development session disconnects or consent is withdrawn.
- Encode positions and scale in thousandths, angles in thousandths of a degree, vectors in XYZ order and rotation as pitch, yaw, roll. Network ID zero means absent. CPU samples cover the preceding tick. Histograms cover the last 60 ticks, sorted by descending maximum then name. Redact private paths, tokens, text input and payload contents before queuing log frames.
- Return stale for a mismatched generation or lock. Page resources in ascending ID order, 32 per page. Reload only a consented root and its transitive dependents. Preflight the entire graph and reject over 64 entries before mutation. Stop in reverse topological order, start dependencies first and use lexical order for ties. For failure restore the previous validated snapshot with fresh generations, or stop the affected group if restoration fails. Report reload_failed. Never issue a partial success.

# IPC 2 Compatibility Clarifications

These clarifications resolve cross-repository integration edge cases between `FormaGame/sdk`, `FormaGame/forma` (Unreal standalone/Shipping runtime) and `FormaGame/cli` without altering the canonical Framework 1.0.0 contract, `schemas/consent.schema.json`, `protocols/development/v2/diagnostics.schema.json` or the pinned 01 SDK archive. Executable transcripts for every case live in [clarifications.exchange.json](clarifications.exchange.json) and are verified by `python3 scripts/feedback.py --check`.

## 1. Developer Mode disabled during initial launch

The existing IPC 2 schema permits `session.denied` (`reason: "disabled"`) from either `hello` or `pending`, as well as `session.pending` followed by `session.ready` or `session.timeout`.

- On initial launch with Developer Mode off, the runtime first validates `versions`, `contract`, `lock`, package integrity and operator policy, then emits `session.pending` (`deadlineMs: 120000` and the sorted package/capability list) so the operator can enable Developer Mode in native settings and approve the project within one session.
- Turning Developer Mode on does not implicitly approve the folder or emit `session.ready`; explicit native approval is still required while no project scripts run.
- If the operator dismisses the prompt without enabling Developer Mode (or Developer Mode was already dismissed for that state), the runtime emits `session.denied` with `reason: "disabled"` and closes the stream.
- If the 120,000 ms window expires before both enabling Developer Mode and approving the project, the runtime closes the prompt, rejects late approval, emits `session.timeout` (`afterMs: 120000`) and closes the stream.

## 2. Pending consent and approval timing

- The CLI sends `session.hello` immediately after spawning the runtime into the inherited pipe buffer. The 5-second first-response requirement starts when the runtime attaches and reads `session.hello`, not at OS process spawn. Because Unreal cold startup can exceed 5 seconds before the developer subsystem initializes, the CLI must allow cold-start latency (recommended 60-90 seconds) while waiting for the first reply.
- `session.pending` begins one 120,000 ms monotonic window (`deadlineMs: 120000`). Toggling Developer Mode during `pending` does not reset the timer and must not emit a second `session.pending`.
- The CLI must wait longer than `deadlineMs` (recommended `deadlineMs + 10000 ms`, i.e., 130 seconds) so it receives the runtime's deterministic `session.timeout` frame rather than racing the deadline.
- Any premature CLI request or stream disconnect during `pending` immediately closes the session and expires/discards the pending prompt with zero script execution.
- After operator approval, the runtime re-reads and re-validates `forma.lock`, integrity and operator policy before emitting `session.ready`. If files changed on disk during the prompt, the runtime emits `session.failure` (`wrong_experience` or `integrity`); if operator policy is invalid, it emits `session.denied` (`operator`).

## 3. Resources that have never started

- IPC 2 `resource.inspected` and `resource.reload` require a positive integer `generation >= 1`. A resource whose initial startup failed, is disabled, or failed eligibility has internal start count `0` and no valid IPC 2 generation.
- On `resource.inspect` for a non-running or never-started resource, the runtime must not emit `resource.inspected` with `generation: 0`. Instead it emits `resource.failed` with a sanitized protocol code (`not_found`, `reload_failed`, `incompatible`, `denied`, `integrity`, `busy`, or `internal`), clears any active inspection token, and returns the session to `ready`.
- The session remains open: inspecting another running resource in the same experience succeeds normally. Recovering a never-started resource requires fixing its startup error and starting a fresh session (or reloading via a running dependency root where applicable).

## 4. Resource generation semantics

- Every running resource has `generation >= 1`, incremented strictly monotonically on each successful start (`newGeneration > previousGeneration`). Increments need not be consecutive `+1` when internal restarts or rollback restarts occur.
- `resource.inspect` binds a single-use `(resource, generation)` token for at most one immediately following `resource.reload`. Sending a second `resource.reload` without a fresh `resource.inspect` is a protocol violation that closes the stream.
- A failed reload never commits the candidate checksum or candidate `forma.lock`, but may advance the resource's active `generation` if the previous version was stopped and restarted from its in-memory snapshot during rollback. On the mandatory follow-up `resource.inspect`, the CLI must accept any returned `generation >= previousGeneration` (`>= 1`) whose `checksum` matches the restored previous checksum.

## 5. Reload failure and previous lock restoration

- Validation of `forma.lock`, checksum, integrity, dependency graph and consent occurs before stopping any running resource. Pre-stop rejections leave the active generation, checksum and lock unchanged and return `resource.failed`.
- When a candidate version fails during Lua startup after stopping the old generation, the runtime restores the previous experience and lock in memory, restarts affected resources from their previous verified snapshot, and emits `resource.failed` (`reload_failed`).
- On `resource.failed`, the CLI rolls back its local transaction journal so installed files and `forma.lock` on disk return to the previous lock digest and checksums, matching the runtime's restored active state.
- With negotiated `diagnostics.v2.1` active, a startup-failure rollback may emit `resource.stopped` (old generation), `resource.error` (attempted generation) and `resource.started` (restarted generation `> old` with the **previous** checksum) before `resource.failed`. Consumers must accept either the staged checksum (commit) or the previous active checksum (rollback) on `resource.started` while a reload is in flight, and still require a fresh `resource.inspect` before retrying.

## 6. Optional diagnostics negotiation

- `diagnostics.v2.1` (`6fcc07d8f2fe2e3d369da3150b95b19f043105e7f1f1f47f4fefcafe45d7e50d`) is negotiated exclusively out of band in trusted launch metadata (`clients.json` and matching runtime build metadata). Never add fields to `session.hello` or send `logs.subscribe` on an unnegotiated IPC 2 stream.
- If either producer omits the profile and schema digest (including Prompt 03 / Gate 06 runtimes), stay on base IPC 2. Gate 06 tests base IPC 2 only; Gate 10 tests negotiated `diagnostics.v2.1`.
- When validating `runtime.compatibility`, require exact `contract == "1.0.0"`, exact canonical SDK `fingerprint`, and semver-compatible `runtime` (`^1.0.0`, major version `1`).

## 7. Runtime capability reporting

- **In-Lua APIs (WP-01)**: `Forma.Runtime.GetInfo()` reports `{ version, mode, role, features }` containing only installed and active runtime feature modules for the current role (for example `{ core = "1.0.0" }` in standalone Prompt 03 builds; never advertise `network` or `vehicles` before implemented). `Forma.Runtime.HasCapability(name)` reports the resource's effective grant (`requested ∩ approved/policy ∩ runtime_available ∩ ceiling`) and returns `false` for unknown well-formed names.
- **Cross-WP dependencies**: Holding a capability grant does not make unimplemented cross-WP operations succeed. Operations whose required service is not yet built (for example named `Zones.Register` before WP-02 `NativeEvents`) must return `unavailable` rather than succeeding silently; `Tasks.Cancel` (WP-01) refuses invalid handles in live play until later WPs supply script-created async tasks and is verified by conformance scenarios.
- **IPC reporting**: Base IPC 2 reports `selected: 2`, `contract`, `lock` in `session.ready` and requested `capabilities` in `session.pending`. Negotiated `diagnostics.v2.1` emits `runtime.compatibility` once after a nonempty `logs.subscribe` acceptance. Trusted launch metadata (`clients.json`) declares out-of-band `contract`, `fingerprint`, `role`, `build`, `ipc` and optional `diagnostics`/`diagnostics_sha256`.

## 8. The CLI owns the open installation during reload

The CLI holds .forma/install.guard and the .forma/active rollback journal while awaiting the result. In Rust see local/development.rs refresh, transaction.rs Stage::confirm and developer/watch.rs. It validates the previous install, stages and swaps one affected closure including forma.lock, then requests confirmation. The active journal remains visible until the CLI commits by renaming it away. Never wait for the guard to disappear before answering.

After approval and resource.inspect, only the connected installer may initiate one resource.reload for that inspected resource and generation in the same authorized root. Consume inspection once. A request without matching inspection is a protocol violation. A generation that advanced since inspection returns stale. Scope the native FFormaPeerInstall read exception to this operation only. Another root can install independently. Unrelated readers and writers in this root, an unreadable lock and abandoned or unowned transactions remain busy. An open guard alone proves no authority.

Compare SHA-256 of exact proposed lock bytes with request.lock before and after validation. Validate graph, grants, dependencies and checksums against staged files before stopping anything. Changed digest returns stale, missing target restart_required, mismatched package checksum integrity. No preflight rejection changes live state. On success atomically expose the complete initialized closure, answer resource.reloaded with the proposed checksum and greater generation, then CLI finalizes. On failure discard staged ownership, restore prior resources and in-memory lock, answer resource.failed and let CLI restore disk via journal. A restarted generation may advance even on rollback. Reinspect before retry. Never infer success from a file swap. If disconnected before acknowledgement or journal finalization fails, suspend refresh, recover the journal under exclusive ownership and restart against reconciled disk before more requests. No new wire fields. See test_s5 in tests/test_runtime_decisions.py and rollback exchanges in this directory.

# Requirements audit

The audit covers the SDK worktree on top of the [reviewed revisions](compatibility/review.md). The proposal is an engineering specification. No release or native certification is implied.

| Brief sections | Evidence and corrections | Remaining gate |
|---|---|---|
|1–6 · scope, repository review and separation|Frozen root schema snapshot and unchanged public 0.1 paths. Proposal installation remains manual. CLI and packs were read-only.|Native source now reviewed. Windows execution pending.|
|7–9 · generation and evidence|Module validation, deterministic outputs, typed tasks, versioned role floors, per-role evidence and removed API suppression. Inherited entries can now record implementation evidence.|Review native test artifacts before changing pending status.|
|10–11 · naming, values and failures|Corrected omitted Execute arguments to an empty list. Added role to runtime info and host actor to command context. Registered platform errors, direct return rules and ownership exceptions.|Verify cross-state copying, equality and engine unit conversion.|
|12 · API domains|[Reference](generated/reference.md), [runtime](specs/runtime.md), [storage](specs/data.md) and [scope decisions](DECISIONS.md). Aligned texture preview with composition and added transitive module requirements. Request completions accept absent data as used by the store.|Test actual module availability and authority per role.|
|13–15 · core, sandbox and lifecycle|[Windows handoff](handoffs/windows-runtime-v0.2.md) signatures now checked against generated contracts. Clarified initialization visibility, stop exceptions, permission identity, denial and callback lifetime.|Run controlled clocks, hostile payload, budget and teardown automation.|
|16–17 · distribution and assets|[Compatibility rules](compatibility/packages.md), release-range boundary tests and [catalog handoff](handoffs/modkit-integration.md). No manifest additions.|Native ABI, mounting, signature and inventory tests.|
|18 · examples|[Inventory](generated/examples.json) checks direct calls, role grants and runtime floors. Guarded stale reservations, old queue callbacks, overlapping purchases and uncertain receipts. All three packages retain schema 1.|Supply map content, transactional providers, authentication and a transfer coordinator.|
|19–21 · editors, documentation and testing|Generated LuaLS, TypeScript and API documentation. Test suite covers call arity, malformed metadata, drift, links, manifests and negative evidence cases. Lua mocks exercise selected success and failure flows.|Live editor completion, hosted CI and native execution remain separate checks.|
|22–24 · plan, handoffs and reports|[Milestone gates](ROADMAP.md), eight engineering handoffs, [coverage](generated/coverage.md) and [machine report](generated/coverage.json). Unknown binding count remains null. Mismatch count reflects recorded comparisons only.|Do not promote on a declaration count or empty mismatch list.|
|25–27 · acceptance and reporting|[Reproduction commands](README.md) and [progress](STATUS.md). Keep every generated output under version control with its source when the owner chooses to commit.|Promotion requires the cross-repository release gates.|

## Test interpretation

The Python checks validate contract structure and static relationships. The direct call scanner skips comments and string literals and counts arguments across nested calls and callbacks. It does not resolve aliases, infer types or execute Lua. The example manifest reader checks the repository's normalized fixture format only. Lua syntax checks cover declarations, files and reference snippets. The mock harness tests example control flow with synthetic responses. The [native cases](conformance/cases.json) describe setup, inputs, expected results and cleanup for the Windows harness. Case IDs in coverage mean planned acceptance coverage. No native VM ran during this audit.

The [subsequent review](compatibility/review.md) supersedes the original source-access limitation. Candidate tests, projection and policy now have their own [checklist](../../candidates/0.2.0/STATUS.md).

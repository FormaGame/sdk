# Creator architecture working checklist

- [x] 1–4 Review public platform boundaries, repositories and protected tracks. See [review](review.md).
- [x] 11 Local development protocol, schemas, examples, validation, native and CLI handoffs
- [x] 5–6 Layer policy and domains. Core, possession, appearance, movement, animation, entities, world, physics, interactions, vehicles, combat, AI, presentation, camera, audio, networking, storage.
- [x] 7 Replacement provider selection, conflicts and restoration
- [x] 8 Hook transaction semantics and target contracts
- [x] 9 Native events, filters, identity and lifetime
- [x] 10 Native descriptors and implementation handoff
- [x] 12 Twelve experiences, creator examples and remaining gaps
- [x] 13 LuaLS, documentation, errors, features and coverage
- [x] 14 Regression tests, isolation and signed release checks
- [x] 15 Roadmap and final evidence

## Delivery record

[Architecture and gap analysis](README.md) · [12 acceptance walkthroughs](experiences.md) · [Dispatch specification](interception.md) · [Catalogue](../generated/registries.md) · [Roadmap](../ROADMAP.md)

The v1 design now describes 284 calls across 90 namespaces, including 11 inherited and 273 proposed. The increase from 174 is 110. There are 42 native event topics, 13 hook targets, 9 provider slots, 14 component kinds and 19 feature IDs including core. The [coverage data](../generated/coverage.json) counts 35 example files, 284 call snippets and 82 proposed acceptance cases. The [descriptor set](../generated/bindings.json) adds per-binding probes. All 284 rows remain pending for the v1 profile. Baseline evidence is tracked independently.

### Reproduction from the SDK root

- Run `python3 scripts/development.py --check`, `python3 scripts/inventory.py --check` and `python3 scripts/policy.py candidates/0.2.0/operator/security.json`. Run the [generation checks](../../../.github/workflows/check.yml) for current, proposal-v1 and candidate-0.2.0 with Lua 5.4. Verify only the candidate's deferred index changes. Run unittest discovery, both Lua mock suites, the JS syntax and strict TypeScript checks, Ruby workflow assertions, actionlint and git diff --check.
- Run `python3 scripts/package.py --tag v0.1.2 --check` and repeat for v0.2.0-rc.1. Exercise [release fixtures](../../../scripts/release_fixtures.py), then verify the original downloaded release assets with the trusted public key and compare ZIP bytes. Local check signatures are untrusted test material.
- In disposable CLI data and project directories install by path, validate and split-build hunt, store, airport, catalog and shop, inspect the archives, run offline and frozen installation of the candidate experience, generate a command resource and compare its linked library to the stable declarations.

### Remaining gates

- [ ] [Rust CLI on Mac](../../../protocols/development/v1/rust.md) and [Windows IPC](../../../protocols/development/v1/unreal.md) must demonstrate private handle inheritance, consent and reconnection behavior in actual packaged builds. Production availability is undecided.
- [ ] [Windows native binding team](../handoffs/unreal-creator.md) must validate the closed candidate separately, then provide role-specific registration exports, executed game scenarios and measured resource budgets. No live game, performance or network result is claimed here.
- [ ] Confirm cooked body and vehicle profiles, custom prediction, interaction backend parity, media and voice approvals, service coordination and Apple Silicon packaging before declaring support. Keep component envelopes, provider configuration format and default limits subject to these trials.

### Local results

Python 3.14.11 passed all 56 SDK tests. Python 3.9.6 passed 55 with the Python 3.11+ TOML check skipped. All three generator checks, native inventory and operator policy checks, development schema and example validation, Lua 5.4.8 syntax and mocks, JavaScript, strict TypeScript, Ruby workflow assertions, actionlint and whitespace checks passed. The CLI smoke sequence above passed with a local unverified SDK and a warning for the absent game executable. The 18 untrusted release vectors were regenerated. The original v0.1.2 signature verified and its archive matched the local rebuild byte for byte.

| ZIP | SHA-256 |
|---|---|
|0.1.2|f18f4e1e5b8d49cc8ee558c0b996a3499c0dabc068c964f2bee84d7099bc15f5|
|0.2.0-rc.1 local check|d7257ca930af12ed68f2bb2be9b3e5c004ab64e745bc895b01af5334df133626|

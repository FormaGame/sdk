# Standalone 0.2 readiness

This is an SDK implementation candidate. The supported version stays at 0.1.0. No release is authorized.

- [x] Review [repositories and source revisions](../../proposals/v1/compatibility/review.md). Record [eleven implemented bindings](../../specs/native-compatibility.md). No executed native evidence.
- [x] Preserve the frozen signatures, Lua declarations and snapshots. Derive a closed candidate and explicit deferred list from the proposal. Use one standalone state per owner and no client or server runner.
- [x] Specify strict host policy, compatibility profile, role ceilings, configuration snapshots and gameplay permission checks outside schema 1 archives.
- [x] Define 52 adapter scenarios covering 34 calls, plus the separate proposal vectors. Supply two cooperating packages and a reproducible experience.
- [x] Separate waiting from boarding. Exercise 183 seconds of queueing, ticket expiry, stale callbacks, disconnect and reauthorization. Check hunt cleanup and store revocation.
- [x] Review ten experience types, extend the proposal and publish the creator guides, machine documentation and engineering handoffs.
- [x] Configure CI and run the local SDK validation below.
- [ ] Windows team to implement the [runtime gates](generated/windows.md), including the real adapter, baseline alias removal experiment, fault injection, benchmarks, Editor and packaged Development. Record the actual embedded Lua patch and binary. Shipping stays closed.
- [ ] CLI team to implement explicit candidate selection and policy checks. Packs team to curate the examples after namespace approval. Retest on all three platforms before promotion.
- [ ] Verify LuaLS interactively, build the optional Vue example with a creator frontend and run hosted CI. These checks have no local evidence.

## Local verification

On macOS, Python 3.14 passed 34 tests. Python 3.9 passed 33 with the Python 3.11+ TOML test skipped. All generator targets passed byte comparison and Lua 5.4.8 syntax checks. Native documentation identifies 5.4.9. Inventory comparison, policy validation, both Lua mock suites, Node syntax, TypeScript 5.9.3 strict checks and Git whitespace checks passed. The token scan remains heuristic.

The reviewed CLI installed and linked stable, matched annotation bytes, checked and built a fresh command package. It validated and built full and split archives for hunt, store, airport, catalog and shop. All 15 archives inspected successfully. The two-package experience resolved offline and replayed frozen. No development client was configured. Packaging and mock results establish no native conformance.

Reproduce SDK checks using [the workflow](../../.github/workflows/check.yml). For CLI use disposable copies, [stable onboarding](../../guides/README.md) and the [candidate walkthrough](README.md). For Windows start with the [copy-paste prompt](handoffs/claude-code.md).

## SDK change inventory against c8a2c38

No files removed. Paths relative to SDK root.

### Modified (48)

```text
.github/workflows/check.yml
README.md
proposals/v1/AUDIT.md
proposals/v1/DECISIONS.md
proposals/v1/README.md
proposals/v1/bridge/forma.d.ts.in
proposals/v1/bridge/methods.json
proposals/v1/compatibility/capabilities.json
proposals/v1/compatibility/errors.json
proposals/v1/compatibility/extensions.json
proposals/v1/compatibility/legacy.json
proposals/v1/compatibility/review.md
proposals/v1/conformance/cases.json
proposals/v1/examples/README.md
proposals/v1/examples/airport/client/main.lua
proposals/v1/examples/airport/package.toml
proposals/v1/examples/airport/server/main.lua
proposals/v1/examples/hunt/client/main.lua
proposals/v1/examples/store/server/main.lua
proposals/v1/generated/api.json
proposals/v1/generated/capabilities.md
proposals/v1/generated/compatibility.json
proposals/v1/generated/coverage.json
proposals/v1/generated/coverage.md
proposals/v1/generated/examples.json
proposals/v1/generated/forma.d.ts
proposals/v1/generated/lua/forma.lua
proposals/v1/generated/reference.md
proposals/v1/handoffs/cli-integration.md
proposals/v1/handoffs/modkit-integration.md
proposals/v1/handoffs/networking.md
proposals/v1/handoffs/official-packs.md
proposals/v1/handoffs/security.md
proposals/v1/handoffs/webui.md
proposals/v1/handoffs/windows-runtime-v0.2.md
proposals/v1/schemas/core.json
proposals/v1/schemas/gameplay.json
proposals/v1/schemas/player.json
proposals/v1/schemas/types.json
proposals/v1/schemas/ui.json
proposals/v1/schemas/world.json
proposals/v1/specs/data.md
proposals/v1/specs/runtime.md
scripts/contract.py
scripts/generate.py
scripts/lua_calls.py
specs/runtime.md
tests/examples.lua
```

### Added (57)

```text
candidates/0.2.0/README.md
candidates/0.2.0/STATUS.md
candidates/0.2.0/conformance/README.md
candidates/0.2.0/conformance/invalid-policy.json
candidates/0.2.0/conformance/legacy-policy.json
candidates/0.2.0/conformance/scenarios.json
candidates/0.2.0/examples/catalog/client/main.lua
candidates/0.2.0/examples/catalog/package.toml
candidates/0.2.0/examples/experience/experience.toml
candidates/0.2.0/examples/profiles.json
candidates/0.2.0/examples/shop/client/main.lua
candidates/0.2.0/examples/shop/package.toml
candidates/0.2.0/generated/api.json
candidates/0.2.0/generated/compatibility.json
candidates/0.2.0/generated/deferred.json
candidates/0.2.0/generated/docs.json
candidates/0.2.0/generated/examples.json
candidates/0.2.0/generated/lua/forma.lua
candidates/0.2.0/generated/reference.md
candidates/0.2.0/generated/windows.md
candidates/0.2.0/handoffs/claude-code.md
candidates/0.2.0/handoffs/windows-runtime.md
candidates/0.2.0/operator/README.md
candidates/0.2.0/operator/config/demo.shop/defaults.json
candidates/0.2.0/operator/config/demo.shop/environment.json
candidates/0.2.0/operator/config/demo.shop/overrides.json
candidates/0.2.0/operator/config/demo.shop/rules.json
candidates/0.2.0/operator/config/demo.shop/server.json
candidates/0.2.0/operator/security.json
candidates/0.2.0/security.schema.json
compatibility/native-inventory.json
guides/README.md
guides/migration.md
guides/ownership.md
proposals/v1/bridge/examples/README.md
proposals/v1/bridge/examples/main.lua
proposals/v1/bridge/examples/ui/inventory.html
proposals/v1/bridge/examples/ui/mannequin.html
proposals/v1/bridge/examples/ui/mannequin.js
proposals/v1/bridge/examples/ui/notification.html
proposals/v1/bridge/examples/ui/notification.js
proposals/v1/bridge/examples/ui/phone.html
proposals/v1/bridge/examples/ui/phone.js
proposals/v1/bridge/examples/vue/inventory.js
proposals/v1/examples/storage.lua
proposals/v1/generated/docs.json
proposals/v1/handoffs/docs.md
proposals/v1/specs/expansion.md
proposals/v1/specs/gaps.md
scripts/candidate.py
scripts/inventory.py
scripts/policy.py
scripts/scenarios.py
specs/native-compatibility.md
tests/bridge.ts
tests/shop.lua
tests/test_candidate.py
```

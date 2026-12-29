# Pre-remediation findings

This snapshot predates the fixes. See [current validation gates](../handoffs/version-one.md) and [tracker](expansion-progress.md).

# Creator platform expansion review

**Decision — keep v1 in proposal status.** This review compares the working tree against the full creator platform brief and commit `5615c96`. The checklist records work delivered. Its checkmarks do not establish the individual acceptance criteria in sections 5, 45 and 51. This is a review of the SDK, with selected execution probes and catalogue-wide comparisons. It does not certify every behaviour or include a new review of Unreal source or third-party documentation.

## What holds

- All 351 earlier calls retain their parameters, returns, primary capability and environments. The 317 additions all appear in the requirement mappings. Six existing operations gained hook-related error declarations. No prior type names or enum members disappeared.
- The [backlog](../handoffs/backlog.json) assigns each of the 668 calls and 134 properties exactly once across 18 packages. The [coverage report](../generated/coverage.md) correctly keeps all 668 native statuses pending.
- The stable 0.1.2 ZIP matched the verified local release byte for byte. The candidate's tracked diff was confined to the generated deferred list. The v1 findings apply to the proposal.

## Resolve before handing off affected domains

1. **Handling cannot express a promised property** (sections 2, 6 and 22). [The property definition](../schemas/properties.json#L29) promises a writable torque curve. Its acceptance case asks for a curve update. The tuning argument to `VehicleHandling.Apply` is [FormaHandling](../generated/api.json#L1312), which has no curve field. The scalar setter cannot encode one either. Specify the field, curve key units and interpolation, define omission and reset, and test a round trip plus out-of-order keys. Add an explicit field path or selector to every property so a compiler can resolve aliases such as `engineTorque` → `torque`. Check configuration fields in both directions. For example, `FormaCameraConfig.aspectRatio` and `FormaVehicleVisuals.wheelColor` have no granular entries.
2. **The initial work package crosses the candidate boundary** (sections 3, 46 and 47). Comparing each binding's milestone to the upper end of its package gives 23 later calls in [WP-01](../handoffs/backlog.json#L9), including server-only `Resources.Reload` at 0.7.0. [WP-04](../handoffs/backlog.json#L222) ends at 0.4.0 and includes `Player.GetConnection` and `Players.FindBySession` at 0.7.0. Keep the closed 34-call standalone candidate as its own unit. Split later calls by milestone and check per-role floors before enabling them.
3. **The phone example fails strict compilation and lacks a receiving path** (sections 28, 31 and 44). [phone.ts](../examples/phone-webui/ui/phone.ts#L10) redeclares the global bridge incompatibly. Use a local typed bridge with a route type satisfying the generated constraint. The server sends `phone.inbox` but the [client](../examples/phone-webui/client/main.lua#L18) never registers that network topic or forwards it into the view. A one-way send confirms queueing and cannot promise the declared delivery receipt. Define acknowledgement semantics, test two clients, and verify listener teardown. Compile the actual TS source in CI and check bundle drift.
4. **Six command resources use the wrong callback** (sections 36 and 44). The [definition](../generated/api.json#L793) uses `execute`. Apartments, banking, custom-combat, hello, medical and police register `handler`. [Police](../examples/police/server/main.lua#L17) also reads `ctx.arguments[1]` where the contract declares `ctx.args.target`. Exercise registration, invocation, denial and stop with a strict mock that rejects unknown fields. The package count check in [test_expansion.py](../../../tests/test_expansion.py#L143) cannot verify the required experience list or behaviour.
5. **The tuning sample checks the old values** (sections 22 and 44). [Line 15](../examples/vehicle-tuning/client/main.lua#L15) passes the original snapshot after seven writes. Validate a proposed snapshot before mutation, read back and preview the applied settings, then restore the captured profile on failure and stop. Test a non-default starting profile.
6. **Transform inversion silently produces a wrong point** (section 7). In [forma_math.lua](../lua/forma_math.lua#L270), inverse scale and rotation do not generally commute. A translation, rotation and diagonal scale cannot represent arbitrary shear. Specify the representable subset and reject unsupported inverses or return an affine matrix. Test zero scales, nonuniform scales and composition. The following Lua 5.4 probe returned 1 and 2 respectively when both should return 1 for an exact inverse.

```lua
local m = dofile("proposals/v1/lua/forma_math.lua")
local t = m.Transform.Identity()
t.rotation.yaw, t.scale.x = 90, 2
local p = m.Transform.LocalToWorld(t, {x=1, y=0, z=0})
print(m.Transform.WorldToLocal(t, p).x)
print(m.Transform.LocalToWorld(m.Transform.Invert(t), p).x)
```

## Close the evidence gaps

- **Inventory** (sections 4–6 and 48–51). The [summary](../generated/requirements.md) counts 51 groups, including 38 marked specified, 12 partial and one intentionally unsupported. They cover 581 distinct calls, leaving 87 inherited calls without direct mappings. One row covers all reference experiences. Give each requested behaviour a stable ID and check against an independent list. Map inherited dependencies or explain exclusions. For section 22, explicitly resolve steering curves, gear selection, wheel speed, slip angle, brake temperature and brake wear. The existing wheel record exposes index, contact, compression and wear. Record precise dependencies for deferred simulation features. Retain per-category source references in the neutral comparison.
- **Validation** (section 45). In-memory probes against [requirements.py](../../../scripts/requirements.py#L128) accepted an inventory containing only its first row and, separately, an engine torque entry with an unknown type and another property's two case IDs. Require type resolution and matching property, operation, role, grants and result. [Lines 196–198](../../../scripts/requirements.py#L196) count any linked positive and negative specs as automated tests. Report linked cases and executed assertions separately.
- **Role coverage** (section 45). Subtracting distinct case API/environment pairs from allowed binding/environment pairs leaves 780 of 1,467 allowed pairs without a named scenario in cases.json. The generated plan provides generic role probes. Add concrete role-specific inputs and expected effects or justified exclusions, especially ownership violations, malformed arguments, cleanup and reload.
- **Evidence identity** (sections 45–46). [The plan](../../../scripts/runtime_contract.py#L251) consumes properties while [the digest](../../../scripts/runtime_contract.py#L260) omits them. A range-only edit can leave the same fingerprint and expected codes. Include the canonical property definitions and test that a change invalidates previous reports. The verifier accepts Win64 only. Keep other platforms explicitly unverified until supported.
- **Completion tracking** (sections 48–51). Link open items to the tracker and separate SDK definition, mock execution, native execution and packaged execution. A successful generator run cannot close the last three stages.

## Validation record

Local generation checks passed for all three tracks, along with inventory, development protocol, policy, runtime plan generation (10,449 expected observations), Lua mock suites, existing JavaScript and TypeScript checks, workflow tests, actionlint, CLI resource checks (36 packages and 108 archives), packaging, release fixtures and stable release verification. Python 3.14 passed 70 tests. System Python ran 70 with one skip. The plan is a list of expected results. No native or packaged execution was performed.

The additional check below produced five errors across TS2717, TS2344, TS2339 and TS2322 with TypeScript 5.9.3. The existing [workflow](../../../.github/workflows/check.yml#L32) omits this source.

```sh
tsc --noEmit --strict --target es2020 --moduleResolution node proposals/v1/examples/phone-webui/ui/phone.ts
```

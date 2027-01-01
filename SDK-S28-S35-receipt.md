# Forma Framework 1.0.0 · Identity, admission and distribution

**PARTIAL** — The S28–S35 SDK work and local validation passed. The reviewed CLI refuses the new SDK. Updated native binaries, Manager integration, a real verified provider, production package approvals and fresh multiplayer execution are outstanding. This handoff is for engineering only.

## Reviewed inputs

GitHub HEAD at the start of the review, with the corresponding clean local CLI and Manager sources. Packs had concurrent work after the initial review. No sibling files were written by this assignment.

| Repository | Revision |
|---|---|
| FormaGame/sdk | bb54f37f85ad1ab985b7a8fd54aa7c9be1928ed6 |
| FormaGame/forma | 0bf9220624a757842ebfb94e8f5421527fbcb909 |
| FormaGame/cli | 9a7d51006c9116cee258798aea216a5222f86106 |
| FormaGame/manager | d7dbc6a22f67454e9b378891a05c34b2d627a726 |
| FormaGame/packs | 3ff05743766b9d02e86164226cd31795e7ec7b3f |

The 08G receipt describes a patched native build. Its reported 114 Development and 29 Shipping calls are historical. The pinned inventory matched all 679 call IDs, 115 events, 40 hooks and 14 slots with the two optional parameter differences recorded in integration/reported08G.json. No old binaries or test results were assigned new execution credit. 07, 08, 08D and 08G evidence remain separate. The Windows 06 negative replay returned 21 blocked and zero passed as expected.

## Reproducible source and artifacts

Local source snapshot **5a2df565adfc20ed5326320fa18d6b2c28dff083** in a separate clone and Git bundle. It contains 64 changed source paths relative to the SDK base. The receipt and generated distributions are outside that revision. The tested source revision is the parent of the receipt commit.

Current normalized fingerprint **ee30f0787fd32fdddc9c70efd1b9ef684b9ac1914a7e15cf08d2007b71b699dd**. New public schemas, optional arguments and admission semantics required regeneration. One active Framework target, unchanged protocol and lock version numbers. Do not permit multiple fingerprints.

Transfer dist/S28/forma-S28-S35.zip. Local paths in the following table are relative to dist/S28/. Inside the kit, the lock, bundle and patch are at the root and the signed SDK assets are in dist/framework/1.0.0. Engineering workflow output is in dist/S28/source/dist/engineering. The source lock lists all 24 normalized inputs, 92 archive entries and per-consumer steps.

| File | SHA-256 |
|---|---|
| S28-S35.bundle | 82e3f6c2b46e48a569e855773994e67795ce511329ceda317808bbac051cc690 |
| S28-S35.patch | f6fc36bca1e92d6c51d9366015df608448f43d5ce0abbaea547a73c8d4282ce0 |
| source/dist/S28-S35-lock.json | f9c62dbbc7923cc02b051e521cdaa14766cc66f56120ae876fe0d43fc83d97ba |
| source/dist/framework/1.0.0/forma-sdk-1.0.0.zip | 9faa8b4fd73dc3dca835255a0b9bdaee0aee9011a4a62bffc89787f6b7192cbe |
| source/dist/framework/1.0.0/manifest.json | 20c667666aaeb7cca38d88cc71594942844ae370e3d1a2bce4a2b5ad4de59c23 |
| source/dist/framework/1.0.0/manifest.sig | d0ad77b500b5dd642d8252ade3ccde2a7ebc831cf05bc9d488fc26d16c45081a |
| source/dist/framework/1.0.0/checksums.sha256 | 20696d9d4cca0c0d53dc8b944b729600ebc06d573280a25c5ac0f8340fa70385 |

## Contract decisions

Read [the contract](contract/v1/server/admission.md), [server rules](contract/v1/server/rules.json), [the admission exchanges](fixtures/server/admission.json) and [the coordinated migration](integration/S28-S35-consumers.json). Edits to the Python schema definitions and contract inputs generate schemas/server, compatibility metadata, native binding descriptors, LuaLS declarations, reference material, diagnostic exchanges and the packaged SDK.

| Issue | SDK implementation and consumer implications |
|---|---|
| S28 | Native profile-private data/moderation.json. Explicit initialization, durable append before enforcement, expiry, unban history, operator attribution, generation checks and fail-closed recovery. Import 08G history offline before launch. The SDK exercises a persistence callback. Native owns real storage and ACLs. |
| S29 | Keep 13 baseline methods. Optional admission.1 hello adds 16 discoverable operations with authorization, bounded paging, audit IDs and generation checks. Existing players.kick remains connection-bound. Administrative list and policy changes are live overlays except durable moderation. |
| S30 | Offline standalone stays independent. Development and verified modes use approved build providers, protected transport and a pinned server address. No profile secrets or fallback. Fixtures include verified/server.toml, invalid-identity.toml and providers.json. Example issuer is illustrative. |
| S31 | Defer accepts optional total seconds. Five seconds by default, maximum 120 including time already elapsed. No reset on progress. Cancel on ownership loss, error or disconnection. Existing SetProgress is unchanged. |
| S32 | Verified reconnect holds default off, capped at 300 seconds. Native reserves capacity once and rechecks every admission condition. Ban, maintenance, whitelist loss and restart invalidate holds. |
| S33 | Optional integer score on Decide, −100 through 100, requires the designated locked resource and connections.admit. Zero preserves FIFO. Scores cannot create seats or override native eligibility. This avoids a separate Lua operation and preserves two-argument calls. |
| S34 | Remote policy and booking are distinct from local admission. Authorized destinations and markers, single-use redemption, cancellation and writer fencing during uncertain recovery. No hosted directory or transfer service. |
| S35 | Exact package ID assignment and independently signed publisher statement per role. Only approved production signers and verified accounts can resolve scoped IDs. No name-prefix inheritance. Synthetic and ephemeral keys test verification only. |

## Verification and migration

Local macOS arm64 checks passed on Python 3.9 with tomli and Python 3.14. 143 tests per interpreter including 12 new admission tests. Clean snapshot repeated 143 on 3.14. Passed generation and Lua syntax, eight Lua suites, strict TypeScript and emitted JS comparison, JavaScript syntax, policy, consent, diagnostics, runtime and acceptance checks, workflow tests and lint. All ten schemas passed independent Draft 2020-12 checks. Verified baseline and extended control vectors including 16 positive, 16 malformed and a stale-generation exchange. Two clean regeneration passes had no source drift. Two Python builds matched byte for byte. Verified fixture signatures and clean extraction. 4254 pure assertions passed. All 18330 planned rows generated and 06, 10 and 22 plans matched. These results cover local validation before the push.

Built CLI from the reviewed checkout with cargo build --locked --offline and SDK-local target directory. scripts/check_resources.py passed 37 packages and 111 archives plus offline and frozen installs. The CLI installation failure is reproducible. Its previous 21 descriptors yield 888cff46a3b75a946e747e5895fa6b1318d49c89ddcf4fc6b151f34e40bc45d8. The missing schema inputs are server.moderation, server.providers and server.publisher. Mac gate 06 passed cli/validate, cli/offline and cli/frozen, failed cli/sdk-install and blocked 17 native checks. See evidence/mac.run, mac.lock and mac.report in the transfer kit. Editor linking was blocked after installation failed.

1. CLI must refresh the full descriptor map, archive allowlist, compiled schemas and fingerprint together, add negotiated adapters and preserve C6–C8 coordination.
2. Unreal must regenerate descriptors and arity checks, implement policy persistence, identity selection, admission.1, deadlines, holds, scoring and signer binding. Rebuild and re-sign game and server, then exercise the new contracts on Windows.
3. Manager must pin the updated CLI library, refresh OpenAPI and role permissions, scope capabilities to instance and actor, bind audits and keep unsupported actions disabled. Run the real supervised integration suite.
4. Packs must refresh pins, test old and extended calls and sign approved role splits. Review prefix-derived identity data before any migration. Production identity requires independent registration and a validated native client adapter. Run cross-repository gates again before making compatibility claims.

## Reproduction from the unpacked transfer kit

Verify the transfer digest independently. Use a new working directory with Python 3.11+, Node, Lua 5.4 and the prerequisites in CONTRIBUTING.md. The optional independent schema checks use jsonschema and tomli.

~~~sh
shasum -a 256 -c SHA256SUMS
git clone S28-S35.bundle sdk
cd sdk
git rev-parse HEAD
python3 scripts/preflight.py validation
for pass in 1 2; do
  python3 scripts/generate.py
  python3 scripts/feedback.py
  python3 scripts/server_fixtures.py
  git diff --exit-code
done
python3 scripts/generate.py --check --luac luac5.4
python3 scripts/development.py --check
python3 scripts/consent.py --check
python3 scripts/feedback.py --check
python3 scripts/policy.py fixtures/operator/security.json
python3 scripts/runtime_contract.py
python3 scripts/acceptance.py
python3 scripts/server.py fixtures fixtures/server
python3 scripts/server.py profile fixtures/server/verified --providers fixtures/server/providers.json --required-provider example
python3 -m unittest discover -s tests
for suite in examples creator expansion shop framework hud rollback server; do lua tests/$suite.lua; done
python3 ../evidence/schema-check.py
python3 ../evidence/admission-check.py
python3 scripts/package.py --check
python3 scripts/package.py --verify dist/framework/1.0.0 --fixture --public-key "$(cat distribution/fixtures/public.key)" --extract dist/unpacked
python3 scripts/server.py fixtures dist/unpacked/fixtures/server
python3 scripts/server.py lock dist/framework/1.0.0 > dist/S28-S35-lock.json
cmp dist/S28-S35-lock.json ../S28-S35-lock.json
python3 scripts/integration.py artifact --assets dist/framework/1.0.0 --out dist/engineering
python3 scripts/integration.py pure --out dist/pure.json
for gate in 06 10 22; do python3 scripts/integration.py plan --gate "$gate" --out "dist/$gate.json" && cmp "dist/$gate.json" "integration/$gate.json"; done
python3 scripts/integration.py plan --out dist/all.json
~~~

For historical comparison separately obtain Docs/RuntimeInventory.json from the reviewed Forma revision and invoke python3 scripts/reconcile.py --assignment 08G PATH. It requires SHA-256 c239d218a16c1198b3cf08ec461bf12f61a5f055a76799730be9a610bec086ff.

# 08A · Forma Server contract · Framework 1.0.0

**PARTIAL** — SDK validation passed on macOS 26.6 arm64. The reviewed CLI fails SDK installation. Windows and live Unreal, client and Manager execution remain unverified. No production trust or release authorization.

## Identity

Local snapshot 3ce455ba26efc8a03b36fda4fb97d134ae236594 in dist/08A/08A.bundle. The source commit is the parent of this receipt commit. The patch covers all 70 changed source paths including new files. This receipt and the kit are outside the hashed source to avoid self-reference. Transfer dist/08A/forma-08A.zip. The lock is dist/08A/source/dist/08A-lock.json and its paths are relative to the clean source or extracted kit.

Reviewed revisions

- cli  f4403dd85009b8f63e23039b97b6a1bb71c39d3d
- forma  6538b25d3d0518f7638fa508cf55ed2636b23ead
- manager  unavailable (GitHub returned 404)
- packs  7ee110885e7068f84d76c2f3d4bf222eda8c25f7
- sdkBase  b68a7f8086128b8f0ec120c99561a8ff4d235c07

The normalized contract changed from 41bf9a1dd0a9424f669d42f0c7afc13c68d00b10171e66a6bfa96663b52375eb to **564489a17cad90f1f59978e1a40e1c1a15e5aead4dee22193f558353aa549565**. Seven schemas and server rules join the public inputs. State semantics changed without adding Lua signatures. Use the lock's contractSources, publicDescriptors, normalization and archiveEntries together. Never allow both fingerprints. Management uses protocol 1 independently of Developer IPC and resource manifest/lock versions.

### SHA-256

~~~
527a5a9cd5bc9b09b69e3bfcb8eddf2900bbd48d813bfbf23ac7b3eff2d928ef  08A.bundle
f7736db43111a8fd7d83742256356df0ad4d06b6fc564ecfdf1e93bd137cd0de  08A.patch
e9e279af296fa06bd68dbc783ce8fd5ff7fe86b0ffd45132531b0ae7b0c2a02b  08A-lock.json
0999e053beae7e098f82d1b38fabcae9b5319af94e570fc01e4b77e706fe2ccf  dist/framework/1.0.0/checksums.sha256
10e8a6cd3bab2ca96d9e5826b72c3e330bdf01fefdc4d6c0f510ddd1793f7441  dist/framework/1.0.0/forma-sdk-1.0.0.zip
263ee5451bb670616c81083bcbaed126698d7f930e35f0dd3fcce3b7f20dd170  dist/framework/1.0.0/manifest.json
4308590c7796cc5678287a89ea64b777f2f310c530fb79ba2b1b9ce23722fded  dist/framework/1.0.0/manifest.sig
419fc2816e53714f2fa593723ac9615be4e1580b4de1fc9d319c6d05d5b6c916  evidence/mac.lock
0ae753465ec99093c3612178d50ab7e518c724e48bd2fcaa187ab11dbe107e94  evidence/mac.run
a6b80b66ea101e9c759c343064810d4ef90508468c1afd1df7664910c46dfff8  evidence/mac.report
~~~

## Contract and audit

Read contract/v1/server/README.md and rules.json alongside schemas/server. Use fixtures/server/greybox/server.toml for an empty profile or two-player/server.toml for locked echo. Configuration checks cover policy, dependencies and packages. Use the CLI frozen resolver for registry or glob-based packages beyond explicit example paths.

- S1–S4 scheduler, engine metadata, gate attribution and preflight regression checks passed. S5 journal recovery and S6–S8 event/export errors and provider behavior passed at SDK level.
- S9–S13 phase, version metadata, reload events, rollback recipient and planner rules retain their coverage. S14 HUD example passed. S15 task guidance retains its limits. See integration/maintenance.md for per-ID tests. No native cancellation or Shipping callback proof is implied.
- S16 validates owner-pinned network.json routes, direction, payload, limits, grants and denied calls. Use authenticated context and reject undeclared routes. RequestClient uses 30000 ms and Request uses 5000 ms.
- S17 separates operator approval and requested capabilities from local consent. Deny and revocation win. Trusting a server cannot authorize local execution.
- S18 makes server scope private and fences CAS and batches by resource generation and revision. Snapshots, deletions and peer acknowledgement barriers allow reclamation without accepting stale writes. S19 restricts private player delivery and resets access on owner and connection transitions.
- Lifecycle fixtures exercise dependency ordering, duplicate handling, rollback and revocation. Management exchanges cover negotiation, status, players, logs, resources, config and shutdown. Signed artifact and client projection fixtures exercise verification and rejection. The server ZIP fixture is inert. Real installation, secure transport, peer identity, supervision and live downloads require consumers.

## Validation and reproduction

From the unpacked kit use a fresh directory. Compare the kit digest independently. Fixture keys are public engineering material and cannot establish production provenance.

~~~sh
shasum -a 256 -c SHA256SUMS
git clone 08A.bundle sdk
cd sdk
git rev-parse HEAD
python3 scripts/preflight.py validation
python3 scripts/generate.py --check --luac luac5.4
python3 scripts/development.py --check
python3 scripts/consent.py --check
python3 scripts/feedback.py --check
python3 scripts/policy.py fixtures/operator/security.json
python3 scripts/runtime_contract.py
python3 scripts/acceptance.py
python3 scripts/server.py fixtures fixtures/server
python3 -m unittest discover -s tests
for suite in examples creator expansion shop framework hud rollback server; do lua tests/$suite.lua; done
ruby tests/workflows.rb
actionlint .github/workflows/*.yml
python3 scripts/package.py --check
python3 scripts/package.py --verify dist/framework/1.0.0 --fixture --public-key "$(cat distribution/fixtures/public.key)" --extract dist/unpacked
python3 scripts/server.py fixtures dist/unpacked/fixtures/server
python3 scripts/server.py lock dist/framework/1.0.0 > dist/08A-lock.json
cmp dist/08A-lock.json ../08A-lock.json
python3 scripts/integration.py artifact --assets dist/framework/1.0.0 --out dist/engineering
python3 scripts/integration.py pure --out dist/pure.json
for gate in 06 10 22; do python3 scripts/integration.py plan --gate "$gate" --out "dist/$gate.json" && cmp "dist/$gate.json" "integration/$gate.json"; done
python3 scripts/integration.py plan --out dist/all.json
~~~

Use Python 3.11+ or install tomli for older interpreters. Ran 120 tests including 15 server tests on Python 3.9.6 with tomli and 3.14, then 120 again on the clean snapshot with 3.14. All passed. Independent Draft 2020-12 checks passed for seven schemas via python3 ../evidence/schema-check.py with jsonschema 4.23.0 and tomli 2.2.1. Lua 5.4.8, LuaLS generation, TypeScript 5.9.3 strict checks and emitted JS comparison, Node syntax, diagnostics and workflow checks passed. See .github/workflows/check.yml for language commands. These results cover local validation before the push.

Ran scripts/generate.py, scripts/feedback.py and scripts/server_fixtures.py twice with clean Git diffs. Python 3.9 and 3.14 package builds matched byte for byte across all four files. Signature, clean extraction, fixtures and engineering artifact checks passed. 4254 pure assertions passed and all 18330 plan rows generated. Gate 06, 10 and 22 plans matched. Isolated historical --replay06 with no evidence returned 21 blocked Win64 cells as required.

Ran python3 scripts/reconcile.py --assignment 08 PATH_TO_08_RUNTIME_INVENTORY and equivalent 07 comparison on separate inventories. Compared 679 calls, 115 events, 40 hooks and 14 slots. See integration/reported08.json. The old 08 inventory reported 125 Development and 124 Shipping bindings. Its editor-hosted multiplayer evidence used an earlier fingerprint. No execution credit was carried over.

Built the reviewed CLI with cargo build --offline --locked and an SDK-local target directory. Ran install --offline, install --frozen and build packages/echo --split in isolated fixtures. scripts/check_resources.py --cli PATH_TO_FORMA --luac PATH_TO_LUAC exercised 37 packages and 111 archives before SDK installation failed. Mac gate 06 reproduced the failure. cli/validate, cli/offline and cli/frozen passed. cli/sdk-install exited 1 and 17 native checks lack producers. The CLI's previous descriptor subset hashes to 08134a15610914e45e663ec570dd50381c0f3d303f8a7a3f33414c66bd7e6541 and it still pins ad046f15d70cdcfa1028c1be59e0c8ca17897354c8ab6a79292c47a3414921cc. Update the path allowlist and hashing inputs before changing that pin. Recheck the recorded failure from the cloned SDK with the following command. A nonzero exit is expected.

~~~sh
python3 scripts/integration.py validate --gate 06 --platform Mac --lock ../evidence/mac.lock --lock-sha 419fc2816e53714f2fa593723ac9615be4e1580b4de1fc9d319c6d05d5b6c916 --result ../evidence/mac.run 0ae753465ec99093c3612178d50ab7e518c724e48bd2fcaa187ab11dbe107e94 --out dist/recheck.json
~~~

## Proposed ownership and next steps

This split maps work by function because the original follow-on briefs were unavailable. No downstream work has started here.

- **08B** — Server runtime and verified build producer
- **08C** — CLI install, profile and protocol consumer
- **08D** — Manager supervisor and local operator UX
- **08E** — Client distribution, packs and cross-repository execution evidence
- **18** — Route, policy, scoped state, admission, ownership and replication contracts frozen here. Implement transports and remaining WP-18 services downstream.
- **19b** — Profile, installation manifest and local discovery schemas frozen here. Implement actual server packaging and installer downstream.
- **19c** — Operator protocol, lifecycle and restart ownership frozen here. Implement Rust supervision and dashboard downstream.
- **19d** — Client manifest, projection, cache and activation rules frozen here. Implement authenticated distribution and live integration downstream.

Use integration/08A-consumers.json for per-repository actions. Rebuild each producer against this kit and rerun CLI, listen host, dedicated, client and Shipping tests.

## Changed source files

- .github/workflows/check.yml
- CONTRIBUTING.md
- README.md
- compatibility/fingerprint.sha256
- compatibility/runtime.json
- compatibility/server.json
- contract/v1/generated/api.json
- contract/v1/generated/bindings.json
- contract/v1/generated/capabilities.md
- contract/v1/generated/docs.json
- contract/v1/generated/lua/forma.lua
- contract/v1/generated/reference.md
- contract/v1/guides/08-first-multiplayer-resource.md
- contract/v1/handoffs/framework.md
- contract/v1/handoffs/networking.md
- contract/v1/schemas/network.json
- contract/v1/server/README.md
- contract/v1/server/rules.json
- fixtures/server/artifact.json
- fixtures/server/artifact.sig
- fixtures/server/client.forma.b64
- fixtures/server/content.json
- fixtures/server/content.sig
- fixtures/server/control.json
- fixtures/server/greybox/server.toml
- fixtures/server/invalid.json
- fixtures/server/server.zip.b64
- fixtures/server/two-player/experience/experience.toml
- fixtures/server/two-player/experience/forma.lock
- fixtures/server/two-player/experience/packages/echo/client/main.lua
- fixtures/server/two-player/experience/packages/echo/package.toml
- fixtures/server/two-player/experience/packages/echo/server/main.lua
- fixtures/server/two-player/experience/packages/echo/shared/topic.lua
- fixtures/server/two-player/operator/access.json
- fixtures/server/two-player/operator/network.json
- fixtures/server/two-player/operator/security.json
- fixtures/server/two-player/server.toml
- integration/06.json
- integration/08A-consumers.json
- integration/10.json
- integration/22.json
- integration/archive.sha256
- integration/maintenance.md
- integration/reported07.json
- integration/reported08.json
- lua/library/forma.lua
- protocols/development/v2/clarifications.exchange.json
- protocols/development/v2/diagnostics.exchange.json
- schemas/api.json
- schemas/server/access.schema.json
- schemas/server/artifact.schema.json
- schemas/server/content.schema.json
- schemas/server/control.schema.json
- schemas/server/discovery.schema.json
- schemas/server/network.schema.json
- schemas/server/server.schema.json
- scripts/framework.py
- scripts/generate.py
- scripts/integration.py
- scripts/integration_lock.py
- scripts/package.py
- scripts/reconcile.py
- scripts/server.py
- scripts/server_delivery.py
- scripts/server_fixtures.py
- scripts/server_runtime.py
- scripts/server_schema.py
- specs/api.md
- tests/server.lua
- tests/test_server.py

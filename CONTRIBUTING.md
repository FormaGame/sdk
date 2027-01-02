# Local verification

Use Python 3.9+, Node, Git, Lua 5.4 and TypeScript 5.9.3. Edit the contract inputs. Regenerate with python3 scripts/consent.py, python3 scripts/development.py and python3 scripts/generate.py. Review every public delta against the parity and working fixtures. Keep execution evidence separate.

```sh
python3 scripts/preflight.py validation
python3 scripts/feedback.py --check
python3 scripts/generate.py --check --luac luac5.4
python3 scripts/development.py --check
python3 scripts/consent.py --check
python3 scripts/policy.py fixtures/operator/security.json
python3 scripts/runtime_contract.py
python3 scripts/package.py --check
python3 -m unittest discover -s tests
for suite in examples creator expansion shop framework hud rollback server; do lua5.4 tests/$suite.lua; done
tsc --strict --noEmit --target es2020 --moduleResolution node --allowJs --checkJs tests/bridge.ts contract/v1/generated/forma.d.ts contract/v1/examples/store/ui/shop.js contract/v1/examples/phone-webui/ui/phone.ts
ruby tests/workflows.rb
```

The local build creates dist/framework/1.0.0 using a public fixture signer. Never install that key as a trusted release key. Native observations and external CLI tests require separate executables. See the linked handoffs in README.md. Keep history outside generation and CI discovery.

For isolated test extraction only, run the following after the package check. The destination must be new.

```sh
python3 scripts/package.py --verify dist/framework/1.0.0 --fixture --public-key "$(cat distribution/fixtures/public.key)" --extract dist/inspect-1.0.0
```

## Server contract

Use Python 3.11+ for TOML or install tomli on older interpreters. Regenerate with generate.py then feedback.py then server_fixtures.py. The last step refreshes the fixture-only signatures and deterministic archive hash. Regenerate each milestone plan with integration.py plan and review every changed digest before accepting it. The schemas in schemas/server are generated. Edit scripts/server_schema.py and contract/v1/server/rules.json.

```sh
python3 scripts/server.py profile fixtures/server/greybox
python3 scripts/server.py profile fixtures/server/two-player
python3 scripts/server.py fixtures fixtures/server
python3 scripts/server.py network fixtures/server/two-player/operator/network.json
python3 scripts/reconcile.py --assignment 08 /path/to/forma/Docs/RuntimeInventory.json
python3 scripts/package.py --check
python3 scripts/server.py lock dist/framework/1.0.0 > dist/09D-lock.json
```

Issue a lock only from a clean checkout. Individual document checks are structural. To verify signed production delivery offline run scripts/server_delivery.py with artifact or content and --manifest, --signature, --public-key, --context and --source. The key is independently pinned base64 Ed25519. The artifact context supplies expected platform, architecture, configuration, engine, revision, buildId, os, dependencies, freeBytes, maxArchiveBytes, provenance, manifestSha256 and serverKeyIds (engineering and production key IDs, null for an unavailable root). Source is server.zip in the exact three-file distribution directory. For S35 supply serverKeyIds, engineeringPublisherIds (denied key IDs for the production path), independent publisherKeys (base64 public keys by exact package ID) and publisherOwners (channel and publisher key ID by package), plus the signed publisher sidecars described in contract/v1/server/admission.md. The content context supplies authenticated session, epoch, activeEpoch, map, mapSha256, networkSha256, admitted, origins, quota, offline and effective grants by package. Source is a directory of verified digest-named .forma files. Never accept context or key from the payload. Use the separate fixtures command for engineering examples.

For deployment checks use Python 3.11+ or install tomli on older Python. Read contract/v1/server/deployment.md for trust inputs. The signed content audit additionally requires local approvals by exact package ID and optional selected IDs. Individual shape checks do not authorize installation.

```sh
python3 scripts/server.py settings fixtures/server/deployment/settings.json
python3 scripts/deployment.py fixtures/server/deployment/recipe.json --settings fixtures/server/deployment/settings.json | cmp - fixtures/server/deployment/voting.lock
python3 -m unittest discover -s tests -p test_deployment.py
```

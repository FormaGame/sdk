# Forma Framework 1.0.0 · Server integration maintenance

**PARTIAL** — S23–S27 resolved in SDK definitions, reference validators and fixtures. Local SDK checks passed. The reviewed CLI rejects installation on fingerprint mismatch. A rebuilt Windows server, authenticated process integration and matching client are outstanding. This receipt covers local validation before the push.

## Inputs and output

| Repository or artifact | Reviewed identity or SHA-256 |
|---|---|
| FormaGame/sdk base | 25794fed5d8f0d19b86421f163a8640191254c3d |
| FormaGame/cli | 1b6f466112fae374f6ff43711a85532a94059094 |
| FormaGame/forma | aa63c3d533bd96d999b87b95739d4464f92ea1ec |
| Local immutable source in 08BD.bundle | bb8ca98a30bea2b4b241f271c77630236acbd1c6 |
| Source patch against SDK base | b83e725df16a5a748a66dc2e1cc4d4f5d25a788904a00b2087ce8a83a5abef70 |
| 08BD.bundle | 524b58ae0333006550010960e86086ce14168ca692a881b266623879879da9f6 |
| 08BD-lock.json | de8a836dbcfd6b5fdd1fa9f476a2a19c14dfbe269e7cf1df202c16413d460972 |
| **Current normalized fingerprint** | **988ffbcdd1e26da08e65daed478978c9e800847100c18da7ac03aed13e4504ac** |
| forma-sdk-1.0.0.zip | 3123477f295b23cbc846c14fe91eca11658059a3deb13364f24e79fd2a50e2f5 |
| manifest.json | 4ee9459f85bb3c6276a5ef54afe077ab9f3f79aa84bdd984a07139cd410a78f7 |
| manifest.sig | dcb3436a87bf377b40232e7822116ba84c8d9fe8eb6a36cb6b6b9e83d772f0cf |
| checksums.sha256 | c5d5764a5161a80d396f32465efbfae1a3a9d900185fe800c077cea50eea26fa |

The three GitHub HEADs matched the supplied revisions at review. The tested source revision is the parent of the receipt commit and excludes this receipt and build outputs. Transfer dist/08BD/forma-08BD.zip. Its root contains the bundle, patch, receipt and generated lock. The matching SDK distribution is dist/08BD/source/dist/framework/1.0.0 locally or dist/framework/1.0.0 in the kit. The workflow-style internal package is in dist/08BD/source/dist/engineering. Fixture trust only.

Read [the contract](contract/v1/server/README.md) and [the machine-readable consumer checklist](integration/08BD-consumers.json). Use the generated 08BD-lock.json for the source revision, fingerprint, descriptor map, archive entries, checksum and exact verification inputs. The former 08A handoff and receipt are historical. The actual ownership split is 08B CLI, 08C packaging, 08D native server, 08E Manager backend.

## Decisions

- **S23** — The old closed server schema had no legal pins for provider choice or settings. The optional [operator.files] table in server.toml binds exact operator-relative paths to lowercase SHA-256 of original bytes. Keep network, access and security fields. Empty-byte pins indicate absence only for those three. Reject present empty files, unexpected inventory, package authorization, links, inactive owners, invalid provider version or grants and invalid layered settings. Require a complete validated snapshot and drained restart for changes. Restore prior files and pins together on failed activation. Missing pins never trigger automatic approval.
- **S24** — Require version 1, everyone, players and explicit allow, deny and roles lists on every entry. Empty means no contribution. Deny wins. Reject duplicate JSON keys, duplicate list members and noncanonical player UUIDs. Migrate omitted internal lists explicitly and re-pin after operator review.
- **S25** — The CLI retains experience/packages/ sources and installs experience/resources/<id>/. Resolve the entire graph from resources/ when present. Recheck retained source checksums and reject conflicting copies. Source-only is offline preparation. Cache and immutable stores never supply implicit fallback. CLI-created empty Greybox experience/ is valid. Registry sources and arbitrary globs still need the real resolver.
- **S26** — Control 1 stays serial. One outstanding request per authenticated connection. Correlate by version, instance, method and increasing ID. Finish the first request and return busy for a safely readable overlap, otherwise close with unknown outcome. Reconnect after errors, lost replies or timeout and inspect state before retry. Check generation again at commit. Native queue time needs a real monotonic timestamp.
- **S27** — Require signed provenance.channel, state and patchSha256. Clean uses null. Modified requires the exact binary Git patch digest and engineering channel. Retain exact source and engine revisions, build ID and SDK identity. Verify embedded version.json against the manifest when present. Production requires independently approved clean Shipping builds. Reject SDK keys and fixture keys for real server installs. No production keys were used.

The public fingerprint necessarily changed because server.schema.json, access.schema.json, artifact.schema.json and descriptors/server.json changed. Edit scripts/server_schema.py and contract/v1/server/rules.json, then regenerate. The control, discovery, network and client-content schemas retain their wire shapes. No Lua additions, alternate identity or fallback version. Never edit a digest to accept an old producer.

## Required integration

Launch the verified direct Shipping entrypoint from the profile working directory with exactly these arguments.

~~~text
Forma/Binaries/Win64/FormaServer-Win64-Shipping-Cmd.exe -FormaProfile="<absolute profile directory>" -unattended
~~~

Native holds runtime/lease exclusively. CLI or Manager holds runtime/supervisor.lock across supervised restarts. All operators take runtime/control.guard for the command transaction and release it before waiting for replacement readiness. Verify runtime/<profile>.json against the signed build, process handle and creation identity, child and named-pipe PID, user, instance, profile and endpoint. Require fresh hello and readiness. Wait for clean exit and released lease before a replacement. Native never respawns itself.

- CLI must refresh compiled schemas, archive entries, fingerprint and PowerShell pins, verify the installed graph and operator settings, replace legacy launch arguments and both supervisor lease references, enforce independent channel trust and reconcile interrupted commands.
- Unreal must regenerate inputs, read only verified operator snapshots and installed graphs, enforce the overlap and time rules and rebuild server and client. Emit one directory containing exactly artifact.json, artifact.sig and server.zip per build. Replace the unsigned Server-Shipping.* staging output with a newly generated manifest and independent detached Ed25519 proof over its exact bytes. Supply the public key and raw manifest SHA-256 independently. Align Windows OS family checks. Never rename an obsolete unsigned build into trust.
- Rerun CLI scripts/Test-Server.ps1 and Unreal Tools/Server/Test-ServerProfile.ps1 on the same new Windows build. Confirm ACLs, process ownership, launch, readiness, concurrent control, restart and client reconnect. Reissue the transcript and build receipts.

## Results and reproduction

macOS 26.6 arm64. Python 3.9.6 with tomli and 3.14 passed 131 tests each including 26 server tests. Clean Python 3.14 snapshot passed again. All eight Lua suites, LuaLS and descriptor regeneration, TypeScript strict and emit comparison, JS syntax, workflow lint, security policy, consent, runtime contract, acceptance and diagnostics passed. Draft 2020-12 validation covered all seven schemas plus maintenance cases. Two clean regeneration passes had no diffs. Both distribution builds matched in full. Engineering signature, negative and drift tests, extraction, verified fixtures and internal artifact creation passed.

Reconciled pinned 07 and 08 inventories separately. 4254 pure checks passed. Generated 18330 planned rows and matched 06, 10 and 22 plans. Isolated Windows 06 replay with missing evidence correctly reported 21 blocked. Historical history/08D/control-native.jsonl is pinned byte for byte. All 22 independent pairs across 13 methods passed structural and correlation checks. Its old hello failed current negotiation as required. These results grant no new native execution credit.

Built the exact CLI with cargo build --offline --locked and SDK-local target and data directories. Verified server new local, install --offline and install --frozen output with the SDK validator. scripts/check_resources.py passed 37 packages and 111 archives before SDK installation failed on the new fingerprint. Mac gate 06 passed cli/validate, cli/offline and cli/frozen, failed cli/sdk-install and blocked 17 missing native probes. Editor linking after installation and Windows execution remain unverified.

From the unpacked kit compare the bundle digest independently, then run the following with Python 3.11+, Git, Lua 5.4 and Node. See CONTRIBUTING.md for the TypeScript and workflow commands. The independent schema scripts also require tomli and jsonschema.

~~~sh
shasum -a 256 -c SHA256SUMS
git clone 08BD.bundle sdk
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
python3 -m unittest discover -s tests
for suite in examples creator expansion shop framework hud rollback server; do lua tests/$suite.lua; done
python3 scripts/package.py --check
python3 scripts/package.py --verify dist/framework/1.0.0 --fixture --public-key "$(cat distribution/fixtures/public.key)" --extract dist/unpacked
python3 scripts/server.py fixtures dist/unpacked/fixtures/server
python3 scripts/server.py lock dist/framework/1.0.0 > dist/08BD-lock.json
cmp dist/08BD-lock.json ../08BD-lock.json
python3 scripts/integration.py artifact --assets dist/framework/1.0.0 --out dist/engineering
python3 scripts/integration.py pure --out dist/pure.json
for gate in 06 10 22; do python3 scripts/integration.py plan --gate "$gate" --out "dist/$gate.json" && cmp "dist/$gate.json" "integration/$gate.json"; done
python3 scripts/integration.py plan --out dist/all.json
python3 ../evidence/schema-check.py
python3 ../evidence/maintenance-check.py
~~~

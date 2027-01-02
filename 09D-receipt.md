# Phase 09D · Forma Framework 1.0.0

**PARTIAL overall. SDK validation passed. Coordinated adoption remains blocked.** The existing CLI rejects the changed public set. No new Windows build or runtime execution is claimed.

## Reviewed sources

| Repository | Revision | Evidence |
|---|---|---|
| sdk | de066db603fbfe3a9a097a3e1b3176c5526a5ae7 | Starting clean main, S28–S35 receipt and consumer handoff |
| forma | 0e25df4cab87d5205506eb9292004e5dfbb5f747 | 09C integration receipt and integration issues |
| cli | 8075caae4b563fe430faa8125e1c69f4ba30e1fa | 09B receipt, SDK verifier and local offline build |
| manager | afd0e247a2bf7e1aa0f94364e3723fa8f3ae04a2 | 09A receipt |
| packs | 67742393b0667109573ee61a1b79bfce3b2cad2a | 08P maintenance receipt and available Voting fixture |

No sibling edits, commit, push, tag or release. The tested source is the SDK base plus dist/09D/09D.patch, excluding this receipt and ignored build products. A second isolated checkout applied that patch and reproduced the same tree and package. The main index remains unchanged.

| Identity | Value |
|---|---|
| Sole public fingerprint | 9e61eba9e25d79c743fd0e36f8ee3e64a504a254502be7f50c47404893e93bb5 |
| Tested Git tree | 9cf40d43c5a12867c9d95cb5f22293c8aa3fc3d8 |
| Patch SHA-256 | 90675b14bc619544f80f695691e3bfcd5357b11d86dd36169499cd43bca6b952 |
| forma-sdk-1.0.0.zip | 982e3f8252a3f80051a78258d583f4d6f3e35e041b85e1fd6b33f113685c3842 |
| manifest.json | 9fde7ede4298096057fd9d662f96b3af4e5ebe8035eae72fad49c30422bf6139 |
| manifest.sig | a531ff1734f56e48e13b3e2496364d5a2e5cb4fdb9d006fe2c98af8233fc2ff5 |
| checksums.sha256 | 779956530fa4f6ee33e61e6227e26f2bfe6049979ae98d7225f7e890378a37b5 |

The portable engineering kit is dist/09D/forma-09D.zip. Its internal/1.0.0 directory contains the four distribution files. Local output is dist/09D/source/dist/engineering. The manifest and generated source.json identify base HEAD because the assignment forbids commits. Always pair them with the patch and engineering-provenance.json. The clean-only server lock correctly refused this tree. Generate 09D-lock.json on the eventual approved clean commit and reissue revision-dependent metadata before downstream acceptance. Fixture signatures have no production authority.

## Scope and compatibility

The [implementation matrix and migration order](integration/09D-consumers.md), [exact descriptor, fixture and archive changes](integration/09D-migration.json) and [consumer tasks](integration/09D-consumers.json) supersede earlier instructions for new work. Framework stays 1.0.0. Both prior fingerprints are historical. The new public server rules, optional content flag and seven additional schemas require a coordinated rebuild. No Lua call or wire version was added.

- scripts/server_schema.py and contract/v1/server/rules.json feed the established generator. Public schemas are in schemas/server, compatibility metadata in compatibility, signed vectors in fixtures/server and deployment cases in fixtures/server/deployment.
- [Deployment rules](contract/v1/server/deployment.md), scripts/deployment.py and scripts/deployment_fixtures.py cover declarative recipes, exact graph resolution, settings projection, inventory, installation, rollback, import and explicit local development. The SDK performs offline checks. Consumers own execution and trust decisions.
- scripts/server_delivery.py validates selected content closure, interruption recovery and independent local consent on the signed production audit path. The tests use temporary signing keys only in memory. No account service, hosting, production trust registry or executable installer is provided.
- scripts/package.py, server_fixtures.py, integration_lock.py and SDK checks carry the new paths and engineering fixtures. The migration JSON is an inventory of this exact SDK build, compared with archived bb54f37 and de066db package inputs. Recompute it when changing archive contents. The patch contains 67 changed or added paths listed in the kit.

## Verification on macOS 26.6 arm64

- PASS on Python 3.9 with tomli and Python 3.14.11, 156 tests on each including 13 deployment regressions. Independent Draft 2020-12 checks passed for all 17 server schemas and representative inputs.
- PASS for preflight, generated definitions and Lua syntax, eight Lua suites, policy, development IPC 1 and 2, consent, diagnostics, runtime contract and acceptance, strict TypeScript, regenerated phone JavaScript, JS syntax, Ruby workflow gates and actionlint.
- PASS for two regeneration passes with zero diff, independent package builds, 6,950,048-byte archive, exact metadata comparison, signature verification and clean extraction including deployment, server and admission fixtures. Replay from the patch produced identical distribution files.
- PASS for 4,254 pure oracles, 18,330 planned rows and byte-identical 06, 10 and 22 plans. Historical 07, 08 and 08G inventories reconciled 679 bindings, 115 events, 40 hooks and 14 slots each. Historical Windows 06 correctly returned 21 blocked and zero passed with missing producer evidence. No new runtime credit.
- PASS for CLI offline build and 37 package checks, 111 archives and offline/frozen installs. The actual Voting source under packages/demo.voting passed both frozen and offline installation with the recipe lock unchanged.
- BLOCKED at CLI sdk install in scripts/check_resources.py. The old subset calculated 3bdc404423b45da08295adc2e18ed76d835df18635edc743e45a6a4b0ce86866 and refused installation. Editor link and subsequent project checks were unreachable. Do not accept this digest. Windows, real Manager provisioning, network delivery and new native sessions await downstream adoption.

## Reproduction

From a fresh checkout of the base, verify the patch SHA-256 and apply with git apply --index /path/to/09D.patch. Compare git write-tree to the tree above. Use Python 3.11+ with Node and Lua 5.4. Run the full language checks in CONTRIBUTING.md. The exact local command logs are dist/09D/final.log, package.log and cli-final.log. Use fresh output paths.

```sh
python3 scripts/generate.py --check --luac luac5.4
python3 scripts/feedback.py --check
python3 scripts/server.py fixtures fixtures/server
python3 scripts/deployment.py fixtures/server/deployment/recipe.json --settings fixtures/server/deployment/settings.json | cmp - fixtures/server/deployment/voting.lock
python3 -m unittest discover -s tests
python3 scripts/package.py --check
python3 scripts/package.py --verify dist/framework/1.0.0 --fixture --public-key "$(cat distribution/fixtures/public.key)" --extract dist/unpacked
python3 scripts/server.py fixtures dist/unpacked/fixtures/server
python3 scripts/integration.py artifact --assets dist/framework/1.0.0 --out dist/engineering
python3 scripts/integration.py pure --out dist/pure.json
for gate in 06 10 22; do
  python3 scripts/integration.py plan --gate "$gate" --out "dist/$gate.json"
  cmp "dist/$gate.json" "integration/$gate.json"
done
```

Next, agree the clean SDK revision, update the CLI verifier and installer, rebuild Unreal and Packs, then pin the CLI in Manager. Repeat 09C and the adoption gates with matching producer evidence before replacing the integrated baseline.

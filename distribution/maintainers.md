# SDK release operations

## Prepare

Resolve redistribution licensing, verify the release branch, review CLI compatibility and obtain native approval before changing a supported version. Stable must equal root VERSION. Preserve the frozen 0.1.0 checksum. Future promotion needs a new reviewed baseline, schema, reference, runtime metadata and editor declarations. For a candidate keep root unchanged. Validate the versioned projection, examples, conformance vectors and role restrictions. The current packager allowlists 0.2.0 candidates. Coordinate new tracks with the CLI and update profile tests deliberately. Never release the v1 proposal.

Use a clean Git checkout, Python 3.9+ (3.11+ for TOML tests), Node 20+, Lua 5.4 and the pinned TypeScript compiler in CI. Run these commands from repository root. Substitute the path to your Lua compiler if needed.

```sh
python3 scripts/generate.py --check --luac luac5.4
python3 scripts/generate.py --target proposal-v1 --check --luac luac5.4
python3 scripts/generate.py --target candidate-0.2.0 --check --luac luac5.4
python3 scripts/inventory.py --check
python3 -m unittest discover -s tests -v
lua5.4 tests/examples.lua
lua5.4 tests/shop.lua
python3 scripts/package.py --check
python3 scripts/package.py --channel candidate --version 0.2.0-rc.1 --check
python3 scripts/package.py --channel development --check
python3 scripts/release_fixtures.py
```

Local packages use a publicly reproducible fixture signature. Find them in dist/local/RELEASE or give each version a separate --output directory. --check compares two independently built sets of all four assets and verifies the final files. Run [fixture verification](fixtures/README.md). Run the SDK release manual workflow with the prospective tag for a secret-free dry run. Inspect the emitted hashes. Manual runs cannot publish.

## Publish only after approval

Configure the [signing environment](signing.md), tag rules and CLI trust store. Confirm the SDK repository permits GitHub Actions release creation. Use the latest reviewed commit on main with green CI. For example the first supported tag would be created by `git tag -a v0.1.0 -m "Forma SDK 0.1.0" APPROVED_COMMIT` and pushed separately with `git push origin refs/tags/v0.1.0`. For a candidate use v0.2.0-rc.1. Never move a published tag.

A tag push validates SDK sources, checks Lua, TypeScript, tests and mock suites, rebuilds twice and gates publication on the protected environment. Review the tagged code before granting access. The protected job rebuilds from clean tagged HEAD with the production key, verifies the signature and then creates a draft. It uploads only missing assets and downloads every asset for byte comparison before publication. Candidate releases use the GitHub prerelease flag. No scheduled publishing.

## Recover and verify

Inspect Actions logs, tag SHA, environment approvals, public key ID, version range and release asset list. Never log secrets. Rerun the failed tag workflow for the same commit. A matching draft resumes, a complete identical published release succeeds without writing. Conflicting bytes, extra files, an incomplete upload, changed tag, wrong prerelease flag or incomplete published release block automatic action. Review and remove only demonstrably failed draft uploads through an authorized maintainer. Never overwrite a published asset. Verify locally in an empty directory using the independently pinned key.

```sh
gh release download v0.1.0 --repo FormaGame/sdk --dir dist/download --pattern 'forma-sdk-*.zip' --pattern 'manifest.*' --pattern checksums.sha256
python3 scripts/package.py --verify dist/download --public-key "$SDK_SIGNING_PUBLIC_KEY"
```

Compare source.commit with the peeled tag commit, channel with GitHub metadata and the expected version. Re-run the CLI install in an isolated data directory. If withdrawal is necessary, stop distribution, communicate affected digests and versions, add a CLI denylist entry, remove the release from public discovery with authorization, preserve audit evidence and ship a fresh patch or RC. Cached clients need an updated policy. Follow [key rotation](signing.md) for any suspected compromise.

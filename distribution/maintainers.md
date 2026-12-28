# SDK release operations

## Prepare

Resolve redistribution licensing, verify the release branch, review CLI compatibility and obtain native approval before changing a supported version. Stable must equal root VERSION. Preserve the frozen 0.1.0 checksum. Future promotion needs a new reviewed baseline, schema, reference, runtime metadata and editor declarations. For a candidate keep root unchanged. Validate the versioned projection, examples, conformance vectors and role restrictions. The current packager allowlists 0.2.0 candidates. Coordinate new tracks with the CLI and update profile tests deliberately. Never release the v1 proposal.

Use a clean Git checkout, Python 3.9+ (3.11+ for TOML tests), Node 20+, Lua 5.4 and the pinned TypeScript compiler in CI. Run these commands from repository root. Substitute the path to your Lua compiler if needed.

```sh
python3 scripts/generate.py --check --luac luac5.4
python3 scripts/generate.py --target proposal-v1 --check --luac luac5.4
python3 scripts/generate.py --target candidate-0.2.0 --check --luac luac5.4
python3 scripts/inventory.py --check
ruby tests/workflows.rb
python3 -m unittest discover -s tests -v
lua5.4 tests/examples.lua
lua5.4 tests/shop.lua
python3 scripts/package.py --check
python3 scripts/package.py --channel candidate --version 0.2.0-rc.1 --check
python3 scripts/package.py --channel development --check
python3 scripts/release_fixtures.py
```

Local packages use a publicly reproducible fixture signature. Find them in dist/local/RELEASE or give each version a separate --output directory. --check compares two independently built sets of all four assets and verifies the final files. Run [fixture verification](fixtures/README.md). Run the SDK release manual workflow with the prospective tag for a secret-free dry run. Inspect the emitted hashes. Manual runs cannot publish.

## Required and independent workflows

Branch pushes and pull requests run SDK checks. For v-prefixed tags SDK release calls the same workflow once. The release graph is tag validation (5 minutes), then Ubuntu 24.04 and Windows x64 in parallel (15 minutes each), then reproducible packaging and fixture verification (10 minutes), then protected signing and publication (15 minutes). Any failed or cancelled prerequisite blocks publication. Manual dispatch stops before the protected job. The timeouts bound execution after a runner starts. They cannot fix queue delays.

Keep `validate` and `portable (windows-latest)` required where applicable. If branch protection or organization rules still require `portable (macos-latest)`, remove that obsolete requirement. Never require the scheduled workflow for merging, tag deployment or environment approval. Review actual check names before changing rules. The reusable release job prefixes its check names with `validate /`.

The Apple Silicon workflow runs Tuesdays at 07:23 UTC and by manual dispatch. It verifies ARM64 on [GitHub's macos-26 runner](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) and runs the same portable suite as Windows with a 20-minute execution timeout. It has read-only access and no publication step. Investigate failures normally. To run either check after the workflows are present on the default branch, select Actions, choose SDK Apple Silicon compatibility or SDK release, choose Run workflow and select main. Equivalently:

```sh
gh workflow run macos-compatibility.yml --repo FormaGame/sdk --ref main
gh workflow run release.yml --repo FormaGame/sdk --ref main -f tag=v0.1.0
```

The second command simulates the existing version using the reviewed main checkout. It cannot replace the tag or publish. Inspect tag, both validation jobs, package and skipped publish.

## Diagnose and recover the original attempt

Review [main checks](https://github.com/FormaGame/sdk/actions/runs/52337872710), [tag checks](https://github.com/FormaGame/sdk/actions/runs/52338129804) and [release](https://github.com/FormaGame/sdk/actions/runs/52338129671). Inspect the latest attempt, runner name, job steps, timestamps and check annotations. These attempts recorded no macOS runner or steps. GitHub reported failed host acquisition and warned of ARM64 capacity constraints. This explains the observed blockage without establishing the underlying scheduler fault. If a runner did start, diagnose the failing command and logs separately. For unassigned jobs check GitHub status, hosted capacity and account limits. Retry the independent workflow later.

The annotated tag v0.1.0 resolves to 721512c1fcdd7d72d7a37772bbf76e6a77364f16. Publication was skipped. At review the releases API showed no draft, published release or uploaded release assets. [GitHub reruns](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/re-run-workflows-and-jobs) retain the original SHA and ref. Do not rerun this tag expecting the corrected graph. Leave the tag intact.

## Publish only after approval

Merge this revision, review both mandatory jobs and run the manual simulation. Configure the [signing environment](signing.md), reviewer protection, restricted tag creation and the CLI trust store. Confirm licensing, release permissions and the compatibility line before approval.

There is no unused stable tag for the current VERSION. For a corrected stable release prepare a separate reviewed patch, provisionally **0.1.1**. A tag alone will fail. Address the frozen 0.1.0 baseline and version assertions in scripts/contract.py, generator inputs, snapshots, release fixtures and tests together. Preserve historical evidence. Protocol 1 ties stable release, contract version and runtime floor together. Confirm native and CLI compatibility before adopting a new floor. If the runtime must remain 0.1.0, defer the stable patch until a coordinated versioning decision. Never claim compatibility by changing only VERSION. The separately approved 0.2.0-rc.1 preview is eligible under the current candidate rules but cannot replace a stable release.

Only after the patch is approved, merged and selected in a clean checkout, run the following in stages. Use the reviewed full commit SHA for APPROVED_COMMIT. First validate without publishing.

```sh
test "$(git rev-parse HEAD)" = "$APPROVED_COMMIT" && test "$(cat VERSION)" = 0.1.1
python3 scripts/package.py --tag v0.1.1 --check
gh workflow run release.yml --repo FormaGame/sdk --ref main -f tag=v0.1.1
```

Verify the dry run used that exact SHA, the tag is unused and publish was skipped. After explicit release authorization:

```sh
git tag -a v0.1.1 -m "Forma SDK 0.1.1" "$APPROVED_COMMIT"
git push origin refs/tags/v0.1.1
```

Review the tagged workflow before approving sdk-release. The protected job rebuilds from clean tagged HEAD, signs, verifies signatures and checksums, creates or resumes a draft and downloads every asset for comparison before publishing. Candidate releases use the GitHub prerelease flag.

## Recover and verify

Inspect Actions logs, tag SHA, environment approvals, public key ID, version range and release asset list. Never log secrets. Retry a later failed release only when its original workflow and commit are still correct and publication is authorized. A matching draft resumes, a complete identical published release succeeds without writing. Conflicting bytes, extra files, an incomplete upload, changed tag, wrong prerelease flag or incomplete published release block automatic action. Review and remove only demonstrably failed draft uploads through an authorized maintainer. Never overwrite a published asset. Verify locally in an empty directory using the independently pinned key.

```sh
gh release download v0.1.1 --repo FormaGame/sdk --dir dist/download --pattern 'forma-sdk-*.zip' --pattern 'manifest.*' --pattern checksums.sha256
python3 scripts/package.py --verify dist/download --public-key "$SDK_SIGNING_PUBLIC_KEY"
```

Compare source.commit with the peeled tag commit, channel with GitHub metadata and the expected version. Re-run the CLI install in an isolated data directory. If withdrawal is necessary, stop distribution, communicate affected digests and versions, add a CLI denylist entry, remove the release from public discovery with authorization, preserve audit evidence and ship a fresh patch or RC. Cached clients need an updated policy. Follow [key rotation](signing.md) for any suspected compromise.

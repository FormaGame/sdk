# 02 · Engineering conformance

Run from a reviewed SDK tools checkout on Mac or Windows. This runner never authorizes release. The fixture key is public, so a valid fixture signature alone proves no provenance. Use an independently authenticated Git revision, trusted CI run ID and externally supplied lock and result SHA-256 pins. Review producer binaries, runner paths and logs before pinning. Do not take the digest from the file's own untrusted transfer or from a project manifest. A pinned result is an assertion by the reviewed producer. Verification cannot authenticate its physical machine or prove a trace is truthful.

## Shared distribution

The SDK checks workflow retains forma-sdk-internal-1.0.0 plus tooling SHA and attempt for 14 days. Download one successful trusted run on both machines. Avoid pull requests from untrusted forks. Extract the outer Actions download to a fresh folder. Inside, source.json pins the tools and SDK checkout. The four internal/1.0.0 files must match a deterministic rebuild at that revision. The fingerprint, integration lock and diagnostics sidecar are siblings outside that directory. Use the tooling bundle for runner code. Keep signing keys and existing installs untouched.

Set A to the downloaded internal/1.0.0 directory. To reproduce offline, run the following from a clean tools checkout. Each output path must be new. On Windows use py -3 in place of python3. The lock generator verifies the signed manifest and all four hashes against local regeneration. Only [Win64 replay](windows06.md) uses the historical 01 hashes and receipt.

```sh
python3 scripts/feedback.py --check
python3 scripts/integration.py artifact --out dist/reproduction
A=dist/reproduction/internal/1.0.0
python3 scripts/integration.py lock --assets "$A" --out dist/unresolved.json
python3 scripts/integration.py plan --gate 06 --out dist/gate06.json
python3 scripts/integration.py plan --gate 10 --out dist/gate10.json
python3 scripts/integration.py plan --gate 22 --out dist/gate22.json
python3 scripts/integration.py plan --out dist/all.json
python3 scripts/integration.py pure --out dist/oracles.json
```

Compare the unresolved lock with the trusted workflow lock. For isolated local extraction use the [fixture verification command](../CONTRIBUTING.md) with the downloaded directory. Do not import the fixture key into an installer. The CLI and runtime must independently reject SDK or executable identity drift. Do not fetch a published fallback. Normal package checks on the tools commit identify that commit in their manifest. Use matching reviewed source, plan and assets together. See [migration](maintenance.md).

## Producer pins and evidence

The integration owner assembles a reviewed JSON object mapping build names to metadata. Missing builds stay null in the resulting lock. Use Mac or Win64 followed by -cli, -editor, -native, -shipping or -network. Supply revision (full producer Git SHA), buildId (unique immutable identifier), binarySha256, and for Unreal executables engine provenance and runnerSha256 as described below. The dedicated network build also needs peerBuild equal to the same platform's -native entry with matching producer and Unreal revisions. Pin the actual inner executable, never a launcher. Use the same reviewed lock across all producers. A changed lock invalidates prior results. Duplicate build IDs and mixed profiles fail.

```sh
python3 scripts/integration.py lock --assets "$A" --profiles reviewed.json --out dist/run.lock
python3 scripts/integration.py run --lock dist/run.lock --lock-sha "$LOCK_SHA" --assets "$A" --build Mac-cli --gate 06 --binary "$CLI" --out dist/cli.json
python3 scripts/integration.py validate --lock dist/run.lock --lock-sha "$LOCK_SHA" --result dist/cli.json "$CLI_RESULT_SHA" --out dist/status.json --gaps dist/gaps.json
```

Each producer uses a private checkout of the same tooling and writes its result locally. Return the result with the digest via a separate trusted review channel. Repeat --result FILE TRUSTED_SHA for disjoint submissions. Omit --gate to run all observations on that build. Use a full result instead of merging it with overlapping gate IDs. Validation always writes the full matrix for well-formed submissions. Select --gate 06, --gate 10 or --gate 22 to assess that engineering gate, optionally with --platform Mac or --platform Win64 for single-platform milestone review (disallowed for --gate all). A nonzero exit means the selected scope has failed or blocked observations, or a submission was rejected. Malformed, missing, stale and mixed submissions cannot yield a green report. With no results, validation prints the next missing builds. The next list prioritizes runnable mandatory items.

Windows examples use PowerShell environment variables from the trusted review. Only run after providing the locked executable and the producer-owned test harness.

```powershell
py -3 scripts/integration.py run --lock $env:LOCK --lock-sha $env:LOCK_SHA --assets $env:ASSETS --build Win64-native --gate 06 --binary $env:GAME --runner $env:NATIVE_TEST --out dist/native06.json
py -3 scripts/integration.py run --lock $env:LOCK --lock-sha $env:LOCK_SHA --assets $env:ASSETS --build Win64-shipping --gate 10 --binary $env:SHIPPING --runner $env:EXTERNAL_SMOKE --out dist/smoke10.json
py -3 scripts/integration.py run --lock $env:LOCK --lock-sha $env:LOCK_SHA --assets $env:ASSETS --build Win64-network --gate 22 --binary $env:SERVER --peer $env:GAME --runner $env:NETWORK_TEST --out dist/network22.json
```

## Harness contract

These are test-process records only. Never expose them over developer IPC or to Lua. Use the [native seed and teardown rules](../contract/v1/conformance/native.md) and [network rules](../contract/v1/handoffs/networking.md). The native executable adapter takes the binary path as argument one. The paired driver takes dedicated server then client paths. Only the external smoke controller can exercise Shipping through its ordinary trusted launch and UI. No in-process Shipping test interfaces. A missing endpoint stays blocked.

The SDK passes one UTF-8 JSON object on stdin containing meta, teardown and probes. Each probe carries id, api, role, adapter, owner, setup, stimulus and cleanup. Read exact Lua definitions from the locked descriptors. Load case IDs, role seeds, property fixture paths and selectors from the matching checkout. Use an independent disposable world for each probe. Return one UTF-8 JSON object on stdout containing meta and observations. Verify the executable identity locally before returning the matching meta. Exit zero for a completed collection, including failed assertions. Use nonzero for infrastructure failure. Keep logs on stderr. Do not return the plan as an observation.

Every observation has exactly id, actual and evidence. The generated plan lists exact expected actual fields for each ID. Collect real scalar values, ordered effects, codes, readback and cleanup measurements. For an effects string, the native test must execute the named postcondition and log the measured state before returning that label. A code alone cannot establish success. Include the individual assertion log as a nonempty trace array of sanitized strings plus test name. Use the following additional evidence.

- Native and paired runs include api, role, bound and executed booleans and cleanup with integer orphan counts for stop, error, travel, reload and revocation. Check each path independently. A missing service supplies executed false, actual containing only blocked equal to unavailable, and a trace naming the dependency. Bound alone never passes. For standalone.001 through standalone.052 use the exact existing scenarios.py result including id and steps inside actual.
- For successful native event probes include emitted and delivered objects in evidence. Match registry types, optional fields and exact content. Exercise filter misses, revocation and unsubscribe. For hooks, slots and components measure the ordered subtests listed by each target. For each property run the individual seeded operation and separate named case. No effect on a denied call.
- Network evidence additionally contains client and server build IDs, authenticated test session, clientTrace and serverTrace. Exercise both roles over the real transport in one isolated session. A standalone emulation cannot satisfy these checks.
- Shipping requires external and aliveAfterDisconnect true plus frames as ordered sender and frame records from the real stream. Use a fresh session. Never reuse a synthetic transcript. Report the terminal protocol state and observed processExited flag. The diagnostic smoke requires negotiated equal to the [mutually selected profile](../protocols/development/v2/diagnostics.md).
- CLI runs the selected binary directly in disposable local storage on the verified first project. Evidence records each command, exit status and output digests. The SDK install check uses the freshly verified local SDK directory. It never changes the default installation.

## Scope and gaps

[Mandatory suites](gates.json) and [gate dependency policies](policies.json) separate local engineering milestones from complete framework release acceptance:

- **Gate 06 (local standalone milestone, WP-01 only):** Evaluates CLI validation/install/SDK installation, native WP-01 execution, permissions, runtime capability reporting, resource dependencies, reload, generation isolation, cleanup, and base IPC 2 Shipping consent/reload/rollback/revocation/stop flows. `client` and `server` roles remain explicitly blocked.
- **Gate 10 (local standalone milestone, WP-01 through WP-04):** Adds WP-02 standalone interception (`Hooks.Before`), feature slots (`Features.Register` on `forma.slots.controller`), native events (`NativeEvents.Subscribe`), and mutually negotiated Shipping `diagnostics.v2.1`. `client` and `server` roles remain explicitly blocked.
- **Gate 22 (pre-release multi-role & domain integration):** Adds late-WP domain probes (`forma.slots.hud` WP-15, `VehicleHandling.engineTorque` WP-12, `character.spawn` WP-05, `zone.entered` WP-09) and paired `client`/`server` network authority (`Network.Request` WP-18).
- **Full conformance (`--gate all`):** Complete framework release acceptance across all 679 APIs, 500 properties, 3 roles, 52 standalone scenarios, CLI checks and Shipping flows. No partial gate authorizes release (`releaseEligible` stays `false` on internal fixture locks). For single-role native contract verification outside the integration runner, `scripts/runtime_contract.py --plan|--verify --role standalone` validates all standalone rows while explicitly reporting `client` and `server` as blocked. See [IPC 2 clarifications](../protocols/development/v2/clarifications.md) for cross-repository handshake, rollback and capability semantics.

The report separates role declarations, per-role summaries, per-gate milestone status, observed binding, executions, passes, failures, blocks and justified exclusions. A successful negative role check proves refusal only. CLI and external smoke have separate IDs and cannot claim API execution. The gap list includes exact build, role, probe, reason and WP or adapter owner. Pure checks exercise value and policy oracles only. Missing binary or test services remain explicit blockers until producers supply independently reviewed evidence. Repeat full validation on the final lock before gate 22.

## Dependencies and provenance

Run `python3 scripts/preflight.py integration` before validation, or use `windows` on Win64. Git 2+, Python 3.9+ and Node 18+ with Ed25519 support are required for packaging and current locks. Use Python 3.11+ x64 for the Windows adapters. The validation scope also checks Lua and luac 5.4, TypeScript 5.9.3, Ruby with YAML and actionlint. Use the supplied compiler path for check_resources.py and a matching CLI executable. Cargo with locked dependencies is only needed to build the CLI from source. No dependency is automatically installed.

Schema 2 requires engine.distribution, version, integer changelist and build metadata. Installed distributions use a positive changelist, full launcher build string and null unrealRevision. See [reviewed Windows profiles](windows06.json). A source build requires a full 40-hex unrealRevision and actual metadata, with zero changelist permitted for local source builds. For example use the following shape with actual reviewed build values.

```json
{"distribution":"source","version":"5.8.4","changelist":0,"metadata":"local-source"}
```

Dedicated requires source. Match the paired native client's engine, producer revision and patch digest. Platform, producer and configuration are fixed by profile. For dirty producers bind patchSha256, for reviewed receipts bind receiptSha256 and provide --receipt to run. Verify all pins independently. A version never substitutes for executable or adapter SHA-256. CLI is launched directly. The lock digest covers metadata and the suite. Never mix old executables with new SDK claims.

Gate 06 requires 4 CLI, 10 Development and 7 Shipping observations per platform. Gate 10 needs five Development and one Shipping observation. Gate 22 needs six Development and four paired network observations. Editor is only required for full acceptance. Inspect byPlatform reasons and partial, byRole exclusions, fullConformanceVerified and releaseEligible separately. Failed assertions, missing producers, missing evidence and unavailable future dependencies remain distinct. A successful milestone never enables a release.

Shipping stdio adapters receive one probe per invocation with a fresh session and observed elapsed seconds for timeout. Budget seconds are 90 startup, 125 approval (130 intentional timeout), 120 work for reload/rollback or 45 otherwise, 15 shutdown and 15 teardown. The monotonic aggregate cap is the lesser of their sum and six hours. Each adapter owns its children and must clean up on termination. For the separate recorder workflow use the Windows guide.

# Windows 0.2 implementation order

Target FormaGame/forma at 7a5fc317c2a84a0759554735b81bb2d35dbcf104. Recheck HEAD before editing. Treat SDK, CLI and packs as read-only. Preserve local changes. Standalone Development is the only playable candidate target. Keep Shipping closed. No release or version widening. The combined specification includes the exact binding and operator rules in one file.

Native source review covered Docs/LuaBindings.md, LuaRuntime.md, ResourceExecution.md, ResourceCompatibility.md, ResourceSecurity.md and Commands.md. Under Source/Forma use Public/FormaLuaSubsystem.h, FormaCommandSubsystem.h and FormaResourceSubsystem.h with their Private cpp counterparts. Under Private/Lua use FormaLuaBindings.cpp, FormaLuaRuntime.cpp and .h, FormaLuaCore.h, FormaLuaValue.cpp and .h. Private/FormaExecution.cpp owns eligibility. Private/FormaCommands.cpp owns script authorization. Source/FormaEditor/Private/FormaLuaTests.cpp contains actual automation declarations. Reuse its harness and add focused suites. No executed results were supplied.

The resource subsystem reads verified bytes, starts dependencies, sets starting and delegates to IFormaScriptRuntime. UFormaLuaSubsystem installs FFormaLuaRuntime. FFormaLuaResource compiles all files and owns a VM, registry refs, FScope and allocator. The native runner has no timer pump. Extend it with one game-thread tick and injectable monotonic clock. Never expose test hooks to scripts. Keep the three-part binding boundary. Let Lua validate, finish C++ work and destroy temporaries, then push the Lua reply. Restore both stacks across protected calls. Preserve native shared-before-client ordering, OnStart while starting, OnStop LIFO, client callback category, held commands and OnIdle deferred teardown. Skip VM allocation for scriptless packages in strict mode. Existing session resources survive ordinary level changes. Clear map-bound state on exit.

## Independent acceptance stages

|Gate|Change and integration|Failure path and required proof|
|---|---|---|
|[ ] 1 Baseline|Build clean Development Editor. Compare command and lifecycle behaviour with the addendum below.|Record prior failures. Run Forma.Lua, Forma.Commands and Forma.Resources. Verify named and positional forms, alias removal by original path, zero log returns and no commands on failed start.|
|[ ] 2 Inventory|Instrument FormaLuaBindings::Open and actual calls. Capture symbols, arguments, return counts and role.|Capture schema 1, runtime and bindings using compatibility/native-inventory.json. For 0.1 run python -B scripts/inventory.py --check --compare PATH from SDK root. Compare 0.2 separately to the generated candidate. Reject unexpected globals or missing registrations, never synthesize observed rows from expectations.|
|[ ] 3 Compatibility|Extend FFormaEligibility and the resource context with immutable profile, generation and grant snapshot. Enforce declared runtime via Selects.|Reject unknown groups, ^0.1 on 0.2, untrusted sources, bad integrity and unauthorized role projections. Test revocation mid-dispatch.|
|[ ] 4 Copies|Extend the value layer with a bounded portable tree independent of command definition functions.|Reject before dispatch. Test every limit at and one above, UTF-8, NUL, sparse keys, shared subtrees, cycles and two-state mutation.|
|[ ] 5 Events|Add per-state ordered registration IDs, active references and tombstones.|Test nested Once, Off during dispatch, exceptions, quota rollback and recursion entry 17.|
|[ ] 6 Exports|Add generation-indexed registry at runtime level. Resolve direct edges using the verified graph.|Test three resources, no transitive access, provider stop, malformed replies, business codes, re-entry and restart.|
|[ ] 7 Timers|Hook the game-thread owner into the supported engine tick. Use fixed deadlines and invalidate before one-shot delivery.|Fake clock tests at 35/39/40 ms for a 10 ms interval. Check tie order, self-clear, callback errors and overflow past 32.|
|[ ] 8 Config|Load trusted operator documents into snapshots before scripts. Use duplicate-aware JSON parsing.|Reject malformed reload before stopping current owners. Check false, zero, empty string and indistinguishable hidden keys.|
|[ ] 9 Permissions|Adapt IFormaCommandPermissions to immutable subject, permission, owner and role inputs. Return allow or deny synchronously.|Never trust a supplied actor as caller. Test no provider, no actor, revoked grant and provider exception.|
|[ ] 10 Utilities|Connect Script-filtered command suggestions, dependency listing, structured logs, runtime discovery, cancellation, locale and trace ring.|No developer commands or leaked metadata. Test pending job cancellation with native harness, locale fallback and production trace rejection.|
|[ ] 11 Conformance|Drive actual bindings from the adapter protocol. Compare ref counts and stack tops before and after each case.|Fail zero discovered tests, mismatches, timeouts and residual owners. Run 100 restart cycles with a dependent and stop from nested callbacks.|
|[ ] 12 Packaged|Cook and launch Win64 Development using the installed shop experience. Use supported project build and automation entry points.|Observe cap costs 10, one expiry at 500 ms, denial without expiry and no stale callbacks on reload. Record packaged failures separately. Verify Shipping refuses external code.|

For all calls test missing, extra, wrong type, explicit optional nil, result arity, permission denial and teardown. Preserve the existing command-specific depth eight inside the general ceiling of sixteen. Keep native library-loop checks and the tighter existing instruction hook frequency. Handle memory refusal without leaking refs. A failed strict budget gate blocks activation. Compare 10/50/100/250 owners over 600 warmed ticks with 1 and 32 listeners, 1 KiB and maximum payloads, staggered and burst deadlines. Report median, p95, p99, maximum, frame overruns, queue lag, retained bytes and disabled owners. Require bounded queues, enforcement at next checkpoint, no starvation for a feasible load and zero retained resources. Record overshoot and hardware. No unmeasured latency promise.

Return JSON and Markdown evidence with source and contract hashes, dirty state, binary build, Lua patch, binding symbols, observed role, case IDs and per-test execution results. A Windows run can establish standalone evidence only. No test run means no verification.

# Native 0.1 addendum

Inventory records source-level observations. Review scope. The runtime is 0.1.0 with embedded Lua 5.4.9 per native docs. No automation or packaged run was witnessed. The original signatures and checksum remain frozen.

| Finding | Decision and migration |
|---|---|
|Logging accepts string, number, boolean or explicit nil. C returns **zero values**, which adjusts to nil in assignments. Error records SCRIPT_REPORTED without stopping.|Legacy extension and return-arity discrepancy. Keep native arity for existing calls. Use strings and ignore returns. Do not use these calls as final variadic arguments.|
|Command aliases, category, permission, argument description, required, min/max and named Execute arguments|Adopt as additive candidate metadata. Use exact owner-prefixed permissions. Keep optional canonical. Opposed required and optional must agree. Defaults imply optional. Reject required defaults, unknown fields, nonnumeric bounds and non-enum choices.|
|Command definitions allow omitted description and default string type, nested space paths and child tables. Execute accepts vector triples as well as records.|Document omissions. Prefer descriptions, explicit type and named vector fields for portability. Omit arguments for an empty list. Never mix names and positions. Text comes last.|
|Empty or nil command result succeeds. A table needs boolean success, optional code of up to 64 lowercase letters, digits or underscores, optional message and table data.|Deliberate compatibility. Always return explicit results in new code. Keep custom codes. Export handlers require one complete result.|
|Native registration errors invalid_name, invalid_definition, reserved, not_shared, unknown_parent, limit_reached. Execute may yield invalid_result. Removal may yield not_owner or not_registered.|Preserve these codes alongside SDK codes. Treat every failure as actionable. Remove roots by original path. LuaBindings says aliases work but Unregister indexes held references by registration spelling. Test alias removal on Windows before promising it.|
|Only resource commands and allowed built-ins (version and resources) are reachable from scripts. Developer commands and mutating engine commands are restricted.|Keep private. Suggestions must apply Script authorization even if native completion normally uses another source.|
|OnStart sees starting. Held commands become visible after successful callbacks. OnStop can register until stopping, runs LIFO only after successful startup. Shared loading ends before callbacks.|Preserve native ordering in candidate. Prefer registering both handlers during file load. GetCurrent reports client in callbacks. Query effective role via Runtime.GetInfo. No additional authority.|
|Unknown or invalid resource ID gives nil or false. Denied activation may remain ready with diagnostics. disabled is unused. Metadata-only packages can still acquire a VM.|Document native behaviour. Strict profile uses disabled for policy exclusion and avoids allocating scriptless states. No arbitrary administration.|
|Implicit baseline groups, unknown declarations rejected, missing runtime unconstrained, present range checked. Local path and local:packages only under development trust. Shipping refuses external resources.|Keep trust gate. Strict policy is an additional check. Explicit ^0.1 cannot run on 0.2. Upgrade declarations and retest before changing range.|
|Legacy command value reader allows functions in definition mode, uses different depth and size limits.|Keep private to command definitions. Build a separate bounded portable copy mode. Never use command refs as transport.|

## Binding matrix

7a5fc317c2a84a0759554735b81bb2d35dbcf104 · source reviewed and automation present, execution unknown

### Log

**Forma.Log.Info** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:406 FFormaLuaResource::LogFrom

string, number, boolean or nil → zero values. missing or unsupported raises, Error records SCRIPT_REPORTED. Cleanup — resource log retention only. Tests — Forma.Lua.Errors, Forma.Lua.Compatibility.

**Forma.Log.Warn** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:406 FFormaLuaResource::LogFrom

string, number, boolean or nil → zero values. missing or unsupported raises, Error records SCRIPT_REPORTED. Cleanup — resource log retention only. Tests — Forma.Lua.Errors, Forma.Lua.Compatibility.

**Forma.Log.Error** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:406 FFormaLuaResource::LogFrom

string, number, boolean or nil → zero values. missing or unsupported raises, Error records SCRIPT_REPORTED. Cleanup — resource log retention only. Tests — Forma.Lua.Errors, Forma.Lua.Compatibility.

### Commands

**Forma.Commands.Register** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:526 FFormaLuaResource::Register

root or path, definition with aliases/category/permission and bounded arguments → FormaResult. invalid_definition, invalid_name, reserved, duplicate_command, limit_reached, not_shared, unknown_parent. Cleanup — release held tree on removal or stop. Tests — Forma.Lua.Commands, Forma.Lua.Compatibility.

**Forma.Commands.Unregister** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:554 FFormaLuaResource::Unregister

original registered path → FormaResult. not_owner, not_registered, unknown_command. Cleanup — release held ref, active frame pinned. Tests — Forma.Lua.Commands, Forma.Lua.Compatibility.

**Forma.Commands.Execute** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:575 FFormaLuaResource::Execute

path and optional list or named map, no mixing → FormaResult. invalid_arguments, invalid_result, permission_denied, unknown_command, unavailable, error or handler code. Cleanup — release copied arguments after call. Tests — Forma.Lua.Commands, Forma.Lua.Compatibility.

### Resources

**Forma.Resources.GetCurrent** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:682 FFormaLuaResource::GetCurrent

no input → FormaResourceInfo. shared only while loading shared file. Cleanup — detached copy. Tests — Forma.Lua.Resources, Forma.Lua.Compatibility.

**Forma.Resources.GetState** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:691 FFormaLuaResource::GetState

package ID → state or nil. invalid or absent gives nil. Cleanup — snapshot. Tests — Forma.Lua.Resources, Forma.Lua.Compatibility.

**Forma.Resources.IsRunning** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:691 FFormaLuaResource::GetState

package ID → boolean. invalid or absent gives false. Cleanup — snapshot. Tests — Forma.Lua.Resources, Forma.Lua.Compatibility.

**Forma.Resources.OnStart** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:705 FFormaLuaResource::AddHandler

function during loading → FormaResult. bad callback raises, unavailable, limit_reached. Cleanup — FIFO during starting, discard on failure. Tests — Forma.Lua.Lifecycle, Forma.Lua.Compatibility.

**Forma.Resources.OnStop** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:705 FFormaLuaResource::AddHandler

function before stopping → FormaResult. bad callback raises, unavailable, limit_reached. Cleanup — LIFO while stopping, release at close. Tests — Forma.Lua.Lifecycle, Forma.Lua.Compatibility.

# Windows implementation order for 0.2.0

Work in FormaGame/forma. First capture HEAD, build ID, Lua patch, editor and packaged targets. Read Docs/LuaBindings, LuaRuntime, ResourceCompatibility, ResourceExecution and ResourceSecurity, then locate the resource graph, command registry, Lua state factory and automation suites. Recheck the source paths in the reviewed inventory at the selected revision. Reconcile the eleven baseline signatures against baseline before enabling the new profile. Do not silently change legacy resources.

## Binding boundary

Import the closed api.json as test input. Fail CI for unexpected name, parameter order, return arity, capability or extra global. Keep metadata out of executing Lua. All additions initially run standalone in shared and client scripts of a single resource state. Their server target activates only with the server runner in 0.7. One VM per resource per role per instance, one game-thread owner. Capture immutable owner and generation in every registry reference. Track script origin for diagnostics only. Standalone callbacks retain the native client category. Never look up the caller from Lua globals. Cross-state calls push a native frame, copy arguments, protected call without yielding, validate result, restore both stack tops on every exit and free temporary storage. Never longjmp across live native destructors.

Exact Lua-facing signatures below use ? for omitted or nil. R<T> denotes the named generated result record for that function, R alone is FormaResult. Each addition returns ONE value. Existing logging returns zero stack values. New predicates also return R. Success has success=true, code="ok", message="" unless explanatory, data required for R<T>, absent for R unless relaying a provider. Failure has success=false, nonempty lower snake case code and sanitized message, no data. Never branch on message. Token types are sealed userdata. P is FormaPayload. See types.

```text
Forma.Events.On(event:string, callback:fun(payload:P)) -> R<FormaSubscriptionHandle>
Forma.Events.Once(event:string, callback:fun(payload:P)) -> R<FormaSubscriptionHandle>
Forma.Events.Off(subscription:FormaSubscriptionHandle) -> R
Forma.Events.Emit(event:string, payload:P) -> R<FormaEventReport>
Forma.Exports.Register(name:string, callback:fun(consumer:FormaResourceId,payload:P):FormaResult) -> R
Forma.Exports.Unregister(name:string) -> R
Forma.Exports.Call(provider:FormaResourceId, name:string, payload:P) -> R
Forma.Exports.Has(provider:FormaResourceId, name:string) -> R<boolean>
Forma.Timers.SetTimeout(delayMs:integer, callback:fun(timer:FormaTimerHandle)) -> R<FormaTimerHandle>
Forma.Timers.SetInterval(intervalMs:integer, callback:fun(timer:FormaTimerHandle)) -> R<FormaTimerHandle>
Forma.Timers.Clear(timer:FormaTimerHandle) -> R
Forma.Timers.IsActive(timer:FormaTimerHandle) -> R<boolean>
Forma.Config.Get(key:string, fallback?:P) -> R<P>
Forma.Config.Has(key:string) -> R<boolean>
Forma.Permissions.Has(permission:string, player?:FormaPlayerId) -> R<boolean>
Forma.Runtime.GetInfo() -> R<FormaRuntimeInfo>
Forma.Runtime.HasCapability(name:string) -> R<boolean>
Forma.Resources.GetDependencies() -> R<FormaResourceId[]>
Forma.Commands.Suggest(prefix:string) -> R<string[]>
Forma.Log.Write(message:string, fields:table<string,P>) -> R
Forma.Tasks.Cancel(task:FormaTaskHandle) -> R
Forma.Localization.Get(key:string) -> R<string>
Forma.Debug.Trace(label:string,value:P) -> R
```

Use security limits and state machine. Check exact arity and primitive types without coercion (Lua error), then state, environment, grants, feature and value domains in that order. A malformed domain is invalid_arguments, a wrong or stale token invalid_handle except IsActive. No mutation after failure. Non-package names are lowercase ASCII dotted words starting with a letter per segment, then letters, digits or underscore, 1–96 bytes total. Match case exactly. Validate package IDs with the manifest reader. Exhausting a registration quota returns quota_exceeded without retaining callback refs. Commands.Suggest accepts an empty prefix and matches literal normalized command paths. Log.Write accepts only object fields. Debug.Trace stores last 64 records, evict oldest. Localization reads operator-supplied per-package locale maps at start. Tasks.Cancel is plumbing for later async modules, test with a native test job.

## Portable copy algorithm

Accept valid UTF-8 strings including embedded NUL by explicit length, booleans and finite binary64 numbers. Integers require magnitude at most 9007199254740991. Normalize negative zero. No nil payload, JSON null, sparse, zero-based, mixed-key or metatable tables. An array has exactly integer keys 1 through N. Otherwise require only UTF-8 string keys. Empty table means object. An empty JSON array normalizes to an empty object on Lua round trip. Reject cycles via active-path set. Shared subtrees are copied individually. Reject functions, light/full userdata, native tokens, threads and all other values. Never invoke metamethods. Walk raw entries with an iterative bounded stack and a native intermediate tagged tree. Sort object keys lexically by unsigned UTF-8 bytes. Materialize fresh Lua values per recipient. Reject any violation before dispatch with invalid_payload.

Count root container as level 1, at most 16 containers deep, 1024 total entries counting every object member and array element, 65536 bytes inclusive per value. Charge one tag per node plus eight bytes for a number, one for a boolean, four for container count or string byte length plus actual string bytes. Keys count as string nodes. Bound work while reading, before allocation. Independently cap encoded JSON at 65536 bytes. Apply to config, export payload and result data, events, network, storage and web. Typed SDK lists preserve their declared empty shape.

## Dispatch

Events are synchronous local notifications. No implicit inter-package or network fan-out and no cancellation by return value. Store monotonically increasing registration IDs per state. Snapshot matching IDs ascending on entry. Skip tombstones before each invocation. Additions wait for the next emit including nested emits, which execute depth first. Once tombstones before entering Lua even if it throws. Off removes only owned event subscriptions, second removal invalid_handle. Hold a strong ref through the active call. Copy from the original tree each time. Count normal completions in delivered, exceptions in failed. Log sanitized exceptions and continue unless budget or stop aborts the frame. No listeners succeeds with both zero. Limit combined synchronous callback nesting to 16 across commands, events and exports, outer dispatch counts as one. Reject entry 17 with recursion_limit. Keep cumulative budget across re-entry.

Exports are indexed by role, instance, provider ID, generation and exact name. One handler per name, duplicate_registration on conflict. Only a consumer with a direct resolved resource edge can see a running provider, never transitive or network callers. Has returns successful false on all lookup misses. Call checks installed ID (missing_resource), edge (dependency_failed), running state (provider_stopped), then registration (missing_export). Resolve afresh every call, including after restart. Provider executes with its own grants and receives native consumer ID. Validate that consumer before any privileged action. Reject repeated provider/name on active stack or overflow with recursion_limit. Unregister affects future calls, missing_export on repeat. Accept exactly one plain FormaResult with optional portable table data. Return a copy. A thrown error, yield, extra return or malformed result becomes callback_error. Nonportable data becomes invalid_payload. Provider business failures retain validated codes. Never leak stack traces. Fail closed during shutdown and drop registrations on failed init.

## Scheduler

Use monotonic real time, independent of simulation pause and time dilation. Integer timeout 1–86400000 ms, interval 10–86400000 ms. Return invalid_arguments outside inclusive bounds. First due = registration clock + duration. No inline delivery, no callbacks before running. On each game tick snapshot now and ready timers ordered by deadline then registration ID. Recheck liveness before invocation. Work added during tick waits one tick. Expire one-shots before callback. For repeating deadline d and period p set next = d + (floor((now-d)/p)+1)*p. Never burst catch-up. Clear may cancel self or later ready timers. Clear twice returns invalid_handle. IsActive returns false on retired or foreign timer. Cancel and log on exception. Dispatch at most 32 timers per owner per tick, leave overflow due. Travel stops map-bound states and invalidates timers. No persistence on reload.

## Configuration and permissions

Host reads trusted operator files outside package archives under config/<package-id>/ with rules.json, defaults.json, overrides.json, environment.json and server.json, optional UTF-8 JSON objects. Versioned rules documents map dotted leaf paths to FormaConfigRule, kinds string, integer, number, boolean, array or object. Values files use nested objects. No dots in individual nested keys. Require rules for supplied leaves, reject conflicting leaf prefixes, duplicates, null, type mismatches or invalid payload at validation. Build immutable snapshot from rule fallback then defaults then overrides then environment then server, last present leaf replaces entire value. Use visibility public or server as specified by the candidate. Only server.json may supply server-only leaves, never embed them in client rules or fallbacks. Ignore server.json on clients. No credentials in any layer. Missing files mean empty maps. Reload via full validated restart. Get returns fresh visible leaf, else validated caller fallback, else missing_key. Hidden keys act entirely unknown, including for fallback. Wrong visible fallback kind gives type_mismatch even if stored. Has distinguishes false from absent. No parent subtree enumeration.

Permissions.Has checks an exact gameplay permission, no wildcard. Resolve omitted player from native command/interaction actor then primary standalone player, otherwise false. Client may query only self using advisory cached policy. Standalone uses synchronous local provider. Server uses authoritative in-memory session grants, explicit connected player allowed. Missing provider, unknown player, missing permission, expiry or provider error means successful false. Deny overrides allow. Apply policy changes before the next call and recheck at mutation. Missing permissions.check itself returns permission_denied. Never authorize using a client answer.

## Acceptance on Windows

1. Add native tests loading cases with deterministic clocks, two isolated states, native setup hooks and fake policy. Grant setup operations independently. Verify stack height and registry ref counts before and after each case.
2. Exercise all 23 calls with omitted, extra, wrong type and wrong-role arguments. Test payload depth 16/17, entries 1024/1025, 65536/65537 bytes, NaN, cycles, metatables, coroutine, foreign tokens and a provider mutating inputs. Check both recipients remain independent.
3. Stop during nested dispatch, revoke in a callback, throw on start, cancel a due timer, transition maps, restart 100 times and assert zero residual handles, queued jobs or grants. Run baseline command and lifecycle suites in both profiles. Verify metadata-only resources never allocate a VM.
4. Run editor and packaged standalone. Record commit, runtime version, binding symbol, role and automation case per API before proposing verified status. Block promotion on divergence. If monotonic tick or memory hooks cannot enforce limits, disable the profile pending an isolated scheduler or allocator. Never silently loosen limits.

## Native integration checklist

| Integration point | Required change | Failure boundary |
|---|---|---|
|Manifest and graph validation|Resolve direct edges, strict profile, role grants, configuration and locale maps before state creation|Reject unknown declarations, invalid config and unresolved requirements before starting any dependent|
|Lua state factory|Install typed closures bound to the owning state and role. Store private registry references by registration sequence|Check arity, types and role before touching a registry or invoking script code|
|Resource subsystem|Keep generation, state, grant snapshot, quota counters and live registrations together. Publish exports at running|Drop all queued work for obsolete generations. Reverse dependent order on stop|
|Command registry|Enforce root ownership, handler permissions and recursion budget on native and Lua entry. Populate optional ctx.player from authenticated actor only|Preserve legacy command nil and partial result handling. Translate handler exceptions to legacy error|
|World tick|Drain queued completions on owner thread, then deliver due timers in defined order. Use an injectable monotonic clock|Ignore stale jobs, bound per-owner delivery and retire failed timers|
|Policy service|Resolve local actor and provider synchronously. Replace effective grants before next dispatch|Revoke affected refs, deny provider errors, preserve owned cleanup paths|
|Automation|Feed the same contract and cases to editor and packaged targets. Capture result code, role, order, counts and generation|Report the first mismatch with case ID and actual result, never mark an untested role verified|

The host may create a client-role test state for presentation checks. Only standalone is a required playable profile at this gate. Group registration by resource owner. Private role and script category remain independent. Runtime.GetInfo returns role, mode, version and features. Never accept identity through a payload. Tables with unsupported values must fail before entering another state. Lua error messages and return values must be copied before the native stack guard restores the stack.

For localization use operator files under config/<package-id>/locales/<locale>.json with one flat map of dotted keys to UTF-8 strings. Validate an allowlisted locale name, reject duplicate keys, cap each map at 64 KiB and each string at 4 KiB. Snapshot active and en maps at start. Skip missing files, fail initialization on malformed files. No network fetch or implicit formatting. Logging and traces obey security quotas. Strip credentials before the log sink, and never expose one resource's trace ring to another.

The SDK check compares every signature in this document with compiled names, parameter order, callback shapes, optionality and return data. When porting these cases, set up fixtures using host controls independently of the grants under test. For wrong-role cases call the guarded binding in a test VM even if a production loader would reject the package earlier.

# Capability enforcement and limits

The registry is exhaustive. Each grant permits only the rows bearing that exact name in the matrix. Lowercase domain.action names are literal, no prefixes or wildcards. log, resources, commands, timers and tasks group related operations. Separate consumer and provider grants. Split client and server policy even for one manifest.

Check package integrity against trusted lock and role, publisher policy separately, then intersect requested names with explicit operator grants, allowed publisher ceiling, runtime feature availability, role and authority. Player permissions are an additional test. Unknown declarations reject activation. Known unavailable or denied names never expand authority. Required missing module blocks activation, optional missing module returns unavailable. Explicit deny wins conflicts. Untrusted packages get no grants without isolated operator approval. Revocation invalidates pending callbacks and releases affected objects before next dispatch. Keep teardown primitives available for owned cleanup. Discovery of effective grants via Runtime.HasCapability requires runtime.read and never implies actor consent.

Retain implicit log, commands, resources for validated legacy 0.1 resources only. Require explicit profile selection by host with matching runtime range before strict enforcement. In strict mode missing grants return permission_denied for result calls. Direct legacy calls raise a sanitized access error. Validate template declarations first. Refuse ambiguous profiles. Shared files run under current role only.

One restricted Lua 5.4 state per owner. Omit debug library, io, os, package loading, native libraries, bytecode loaders, arbitrary file readers, process access and mutable native metatables. Expose whitelisted functions only. Limit allocator to 16 MiB including native retained payloads per owner. Use non-bypassable instruction hooks at most every 1000 instructions (retain the existing 200-instruction checks), 100000 instructions per callback, 500000 per owner per tick, 2 ms wall per callback, 5 ms per owner per tick. Charge nested calls to both original and executing owners. Budget exhaustion aborts via protected boundary, logs budget_exceeded, fails initialization or disables after three consecutive exhausted ticks. Limit log records to 4 KiB and 20/s. No tokens or secrets in diagnostics.

Per owner cap 128 timers, 256 registrations total including commands and lifecycle, 32 tasks, 128 entities, 8 views, 16 MiB transient textures and 64 asset pins. Reject overflow with quota_exceeded. Rate limits use continuously refilled buckets starting full with capacity equal to one second allowance. Audit denied calls by role, ID and code. Test revoked grants, hostile data, stale generations, forged sender fields, nested dispatch, oversized allocations, callback starvation and cleanup under failure before enabling any module.

## Proposed aggregate scheduler

Current native FFormaLuaLimits allows 32 MiB per resource, a 4 MiB block, startup 50 million instructions or 1 second, command or shutdown 10 million or 250 ms, command nesting eight, command conversion depth eight and 2000 values. No session allocation limit or autonomous tick was found. Preserve legacy limits in compatibility mode. Strict limits above are candidate defaults requiring measurement. Preserve startup as a separate bounded initialization phase off the interactive critical path. Keep instruction and library checkpoints even during shutdown. Always release native registrations if scripted cleanup exhausts its budget.

Apply operator ceilings before allocating. Count native copies, callback refs and both listen roles against a shared pool. Per frame service revocation and stop first, then completions and input, then timers and deferred posts. Rotate first owner every tick and interleave one callback per eligible owner per round. Reserve a turn for aged deferred work before a second pass. Refuse new synchronous dispatch when remaining budget is exhausted. Never suspend a live Lua frame to the next tick. Defer bounded queued jobs without resetting deadlines. Record attempted work, elapsed time, instructions, peak memory, oldest wait and drops by owner and role. Three consecutive exhausted ticks disable the owner until operator retry.

Benchmark Win64 Editor and packaged Development with 10, 50, 100 and 250 states. Warm 120 frames then record 600 for idle, staggered and synchronized 32-timer bursts, copied payload boundaries, 1/32 listeners, nested exports and 100 reloads. Record hardware, build, median, p95, p99, max wall time, memory, checkpoint overshoot and missed deadlines. Compare against the same scene without resources. Validate no orphan refs, no queue growth past quota, fair progress under feasible load and deterministic refusal above admission limits. Report rejected profiles explicitly. No measured aggregate performance is claimed.

# Operator contract 1

Use external UTF-8 JSON to match the native settings reader and preserve strict schema-1 TOML archives. security.json conforms to security.schema.json. Only host startup selects this root. No archive, symlink, package file or Lua API can replace it. Reject duplicate keys, unknown fields, invalid package IDs, unknown exact capability names and out-of-range limits before activation. No wildcards. Run `python3 scripts/policy.py candidates/0.2.0/operator/security.json` from SDK root. Schema validation is followed by registry checks.

1. Check role projection, integrity, runtime range, host trust and publisher ceiling. Reject failures even for legacy. Shipping remains closed. Unknown requests reject activation. Host selects a single profile. Absent strict policy means deny all, never auto-downgrade.
2. Strict effective set = requested intersect (resource allow union active role allow) intersect trusted ceiling intersect installed role support, minus global, resource and role denies. Missing allow is empty. Explicit denies win. Unsupported optional requests yield no grant. A host-required module or grant missing blocks the selected profile before startup. No implicit optional dependency or new manifest syntax. Query optional grants with Runtime.HasCapability. Legacy grants only log, commands and resources implicitly, subject to trust, denials and compatible runtime. Reject other requests under legacy.
3. Replace a validated snapshot at the next tick barrier. Invalid reload leaves previous policy intact with an operator diagnostic. Close ingress immediately for removed grants, cancel affected work and subscriptions, drain active frames under budget, release references and restart affected dependency closure with a new generation. New grants take effect only on restart. A script cannot edit the snapshot.
4. Player policy is independent. A synchronous trusted provider evaluates exact permission and native subject on each call. Missing subject, expiry, absent provider or provider failure means false. Recheck at commit. The client can only display its own cached advisory answer.

Limits use the minimum of native ceiling, resource and role limits. Schema maxima are proposed defaults. For the entire session share 512 MiB, 4096 timers, 8192 registrations, 512 tasks and 8000 microseconds of frame work unless lowered. On listen hosts share the ceiling across both roles. Reserve space before allocation and reject with quota_exceeded. See scheduling.

## Configuration

The resource author supplies versioned rules.json and defaults.json as reviewed external companion files until role archives support a safe projection. Never embed private rules or data in public packages. Install them under config/ID/ on the operator side. Operator writes overrides.json then supplies one environment.json for the selected deployment. Only server reads server.json. Examples are in demo.shop. Required keys must exist after merge. All files except rules are optional. A missing schema means no declared leaves and no supplied values. Replace a whole leaf including arrays and objects. Validate each layer, never coerce. Exact positive integer versions must match. Migrate files offline as a set and restart. On validation failure retain the prior running snapshot, report layer, key and code without values.

Each dotted path has lowercase letter-led segments of letters, digits or underscore, total 1–96 bytes. No prefix collisions. Rules specify kind and visibility public or server, optional required boolean, optional public fallback, inclusive numeric min/max, string enum, or mandatory homogeneous array items kind. Nested documents use objects for intermediate segments. Apply array homogeneity at every depth, including arrays inside objects. Compare immediate element kinds exactly, including integer versus fractional number. Validate each nested array independently. Reject unknown keys, duplicate keys, null, mixed arrays, invalid Unicode and nonportable values. Enforce portable limits over the final flat snapshot. Safe numeric magnitude is at most 9007199254740991. No credentials or usable secret references. A future authority-only vault maps operator aliases independently.

| Input | Config.Get | Config.Has |
|---|---|---|
|Absent or hidden without fallback|missing_key|false|
|Absent or hidden with portable fallback|fresh fallback, never validate against a hidden rule|false|
|Visible declared key with invalid fallback type|type_mismatch even if present|membership only|
|Present false, zero or empty string|exact stored value|true|
|Invalid dotted path|invalid_arguments|invalid_arguments|

Validate portability before fallback use. Reject invalid payloads with invalid_payload and violated visible constraints with invalid_arguments. Do not expose server-only names through enumeration, diagnostics or different fallback behaviour. A client receives only the public projection. Config reload requires validated restart.

# Adapter protocol 0.2.0-1

Run `python3 scripts/scenarios.py PATH_TO_TRUSTED_ADAPTER` from SDK root. Windows supplies the adapter. Input is one UTF-8 JSON scenario on stdin per fresh process. Execute only reviewed fixtures in an isolated test environment. Use a real host-owned test state with the production binding table. The CLI can use resource IDs, role, grants and feature fields for preflight without executing Lua.

Begin test.owner in starting at monotonic time zero, client script category under standalone, no grants beyond grants, no permission provider, no other resources or data except initial. Every lua step is a Lua 5.4 text chunk in the same state. Its assertions are executable expected values, failure codes, order and mutations. Fail on any uncaught error, including assertions inside protected callbacks. Before start, retain these steps as initializer files. start finishes loading and invokes OnStart. If omitted, finish startup after the final chunk. After start use test-controlled protected invocation. reload stops and replays initializer files then starts again. stop shuts down. Always stop any remaining owners and inspect zero counts.

tick advances to the absolute millisecond value and runs one scheduler turn. revoke removes the named effective grant before the next step. foreign installs a sealed timer from a separate harness owner as testToken. job creates one pending native job with a completion recorder and installs its handle as testToken. Neither operation adds production globals. For initial.provider run its script in test.provider first with the specified grants, create a direct edge only if direct is true. The unrelated fixture has a running unrelated provider. For stopping hold a provider at teardown using a host test barrier. initial.config specifies dotted typed public leaves. initial.locales provides locale maps.

Emit a single JSON object on stdout with id, steps (one "passed" per operation), events, mutations and cleanup matching expect. Capture explicit resource log and task completion events only. Runtime diagnostics go to stderr. mutations contains only requested instrumentation such as traceCount. cleanup measures remaining resource-owned handles, registry callbacks, jobs and states. Report any failure with a nonzero exit. The SDK adapter comparison alone provides no native provenance. Record tested binary, source hash, target and role separately.

Stages are structural validation, luac parsing, example mock execution, native execution, native assertion pass and packaged pass. Keep separate counters. The older proposal cases remain supplementary Windows scenarios including boundary checks. Filter by milestone and role, never silently count later cases.

## Closed standalone reference

# Standalone 0.2.0 candidate

All availability is a target. See rules and first milestone.

## Values

### Error codes

Handlers may also return documented business failures. Match codes, never translated messages.

- `already_committed` — The task crossed its commit point. Await its original completion.
- `budget_exceeded` — Execution exhausted a CPU or memory limit. Abort the current operation and reduce work.
- `callback_error` — A handler threw, yielded or returned an invalid result. Check sanitized provider diagnostics.
- `dependency_failed` — A required direct dependency edge is absent or failed validation.
- `duplicate_command` — A command root already exists. The original tree remains registered.
- `duplicate_registration` — A unique registration already exists. The current handler remains installed.
- `error` — Legacy command handler failed. Its own prior side effects may remain.
- `invalid_arguments` — Argument shape or value is outside the accepted domain. Fix it before retrying.
- `invalid_handle` — Token is stale, foreign, released or of the wrong kind. Resolve a fresh local token.
- `invalid_payload` — A portable copy failed validation. Check keys, cycles, finite values and size limits.
- `missing_export` — The running provider has no such visible registration.
- `missing_key` — No visible configuration, localization or storage value exists. Use an explicit default.
- `missing_resource` — The requested package ID is absent from this installation.
- `permission_denied` — An effective grant, policy or actor check failed. Do not retry under a different identity.
- `provider_stopped` — The declared provider is not running. Resolve again after dependency startup.
- `quota_exceeded` — The registration, byte or rate quota is full. Release unused items or back off.
- `recursion_limit` — A synchronous call cycle or excessive callback depth was rejected.
- `resource_stopping` — The state is closing. Only permitted teardown operations can proceed.
- `type_mismatch` — The fallback differs from the declared configuration kind. No conversion occurs.
- `unavailable` — The feature, service or required session state is unavailable. Use an optional fallback.
- `unknown_command` — No matching command path exists. Check the installed provider and spelling.
- `unsupported_environment` — This role cannot execute the operation. Move the call to the documented role.
- `invalid_name` — Invalid command spelling.
- `invalid_definition` — Rejected command tree or argument definition.
- `reserved` — Protected command or permission.
- `not_shared` — The parent forbids extensions.
- `unknown_parent` — Missing command parent.
- `limit_reached` — Legacy registration ceiling reached.
- `not_owner` — Another package owns this registration.
- `not_registered` — Remove the originally registered root.
- `invalid_result` — Invalid command handler return.

**FormaValue** `string|number|boolean|FormaVector3`

**FormaPlayerId** `string`

**FormaResourceId** `string`

**FormaPayload** `string|boolean|number|table`

**FormaResourceState** `"discovered"|"validating"|"ready"|"starting"|"running"|"stopping"|"stopped"|"disabled"|"failed"`

**FormaArgumentType** `"string"|"integer"|"float"|"boolean"|"enum"|"vector3"|"text"`

**FormaResultCode** `"ok"|"already_committed"|"budget_exceeded"|"callback_error"|"dependency_failed"|"duplicate_command"|"duplicate_registration"|"error"|"invalid_arguments"|"invalid_handle"|"invalid_payload"|"missing_export"|"missing_key"|"missing_resource"|"permission_denied"|"provider_stopped"|"quota_exceeded"|"recursion_limit"|"resource_stopping"|"type_mismatch"|"unavailable"|"unknown_command"|"unsupported_environment"|"invalid_name"|"invalid_definition"|"reserved"|"not_shared"|"unknown_parent"|"limit_reached"|"not_owner"|"not_registered"|"invalid_result"`

**FormaEnvironment** `"shared"|"client"`

**FormaMode** `"standalone"`

**FormaRole** `"standalone"`

**FormaCommandCallback** `fun(ctx: FormaCommandContext): FormaResult`

**FormaLifecycleCallback** `fun()`

**FormaEventCallback** `fun(payload: FormaPayload)`

**FormaExportCallback** `fun(consumer: FormaResourceId, payload: FormaPayload): FormaResult`

**FormaTimerCallback** `fun(timer: FormaTimerHandle)`

### FormaVector3

- `x` → `number`
- `y` → `number`
- `z` → `number`

### FormaResourceInfo

- `id` → `string`
- `name` → `string`
- `version` → `string`
- `environment` → `FormaEnvironment`

### FormaResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `table`

### FormaCommandContext

- `command` → `string`
- `resource` → `string`
- `args` → `table<string, FormaValue>`
- `source` → `string`
- `player?` → `FormaPlayerId`

### FormaArgument

- `name` → `string`
- `optional?` → `boolean`
- `default?` → `FormaValue`
- `choices?` → `string[]`
- `description?` → `string`
- `required?` → `boolean`
- `min?` → `number`
- `max?` → `number`
- `type?` → `FormaArgumentType`

### FormaCommandDefinition

- `arguments?` → `FormaArgument[]`
- `execute?` → `FormaCommandCallback`
- `subcommands?` → `table<string, FormaCommandDefinition>`
- `aliases?` → `string[]`
- `category?` → `string`
- `permission?` → `string`
- `description?` → `string`

### FormaRuntimeInfo

- `version` → `string`
- `mode` → `FormaMode`
- `features` → `table<string,string>`
- `role` → `FormaRole`

### FormaEventReport

- `delivered` → `integer`
- `failed` → `integer`

### FormaResourcesGetDependenciesResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaResourceId[]`

### FormaCommandsSuggestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string[]`

### FormaEventsOnResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaEventsOnceResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaEventsEmitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEventReport`

### FormaExportsHasResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaTimersSetTimeoutResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTimerHandle`

### FormaTimersSetIntervalResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTimerHandle`

### FormaTimersIsActiveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaConfigGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPayload`

### FormaConfigHasResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaPermissionsHasResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaRuntimeGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRuntimeInfo`

### FormaRuntimeHasCapabilityResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaLocalizationGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaSubscriptionHandle

Opaque state-local token. Never serialize.

### FormaTimerHandle

Opaque state-local token. Never serialize.

### FormaTaskHandle

Opaque state-local token. Never serialize.

## `Forma.Log.Info(message)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · log

Append UTF-8 plain text tagged with the owning package and info severity. Ignore formatting tokens.

Minimum runtime by role — standalone 0.2.0

- `message` → `string` Plain text without secrets
- Returns zero Lua values. Assignment adjusts to nil.
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Log.Warn, Log.Error, Log.Write

```lua
Forma.Log.Info("Ready")
```

## `Forma.Log.Warn(message)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · log

Append plain text at warning severity without changing resource state. Never interpolate the message.

Minimum runtime by role — standalone 0.2.0

- `message` → `string` Plain text without secrets
- Returns zero Lua values. Assignment adjusts to nil.
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Log.Info, Log.Error, Log.Write

```lua
Forma.Log.Warn("Missing anchor")
```

## `Forma.Log.Error(message)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · log

Record SCRIPT_REPORTED without aborting startup for a permitted message.

Minimum runtime by role — standalone 0.2.0

- `message` → `string` Plain text without secrets
- Returns zero Lua values. Assignment adjusts to nil.
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Log.Info, Log.Warn, Log.Write

```lua
Forma.Log.Error("Startup failed")
```

## `Forma.Log.Write(message, fields)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · log

Write an info record with copied object fields. Host adds resource ID and timestamp outside user fields.

Minimum runtime by role — standalone 0.2.0

- `message` → `string` message
- `fields` → `table<string,FormaPayload>` String-keyed portable fields without credentials
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Log.Info, Log.Warn, Log.Error

```lua
Forma.Log.Write("Joined",{count=2})
```

## `Forma.Commands.Register(name, definition)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · commands

Validate the entire command tree before publishing a unique lowercase root. Roll back the whole tree on an invalid leaf.

Minimum runtime by role — standalone 0.2.0

- `name` → `string` Command name without a slash
- `definition` → `FormaCommandDefinition` Leaf handler or subcommand tree
- Returns `FormaResult`
- Failures duplicate_command, invalid_arguments, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, invalid_name, invalid_definition, reserved, not_shared, unknown_parent, limit_reached
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Commands.Unregister, Commands.Execute, Commands.Suggest

```lua
local result = Forma.Commands.Register("hello",{description="Greet",execute=function(ctx) return {success=true,code="ok",message=ctx.resource} end})
```

## `Forma.Commands.Unregister(name)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · commands

Remove a caller-owned root and its subcommands. A running handler finishes. Foreign roots return not_owner. Strict grant denial returns permission_denied.

Minimum runtime by role — standalone 0.2.0

- `name` → `string` Command name without a slash
- Returns `FormaResult`
- Failures unknown_command, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, not_owner, not_registered, invalid_arguments
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Commands.Register, Commands.Execute, Commands.Suggest

```lua
local result = Forma.Commands.Unregister("hello")
```

## `Forma.Commands.Execute(name, arguments)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · commands

Resolve the complete path, bind positional or named arguments and check actor permissions. Invoke the leaf under its owner and return one validated result. Exceptions become error.

Minimum runtime by role — standalone 0.2.0

Overload `fun(name: string, arguments: table<string,FormaValue>): FormaResult`
- `name` → `string` Space-separated command path
- `arguments?` → `FormaValue[]` Positional arguments in declaration order (default [])
- Returns `FormaResult`
- Failures unknown_command, invalid_arguments, error, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, recursion_limit, invalid_result
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Commands.Register, Commands.Unregister, Commands.Suggest

```lua
local result = Forma.Commands.Execute("example add",{5,10})
```

## `Forma.Commands.Suggest(prefix)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · commands

Return at most twenty authorized matching paths in byte order without invoking handlers.

Minimum runtime by role — standalone 0.2.0

- `prefix` → `string` prefix
- Returns `FormaCommandsSuggestResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Commands.Register, Commands.Unregister, Commands.Execute

```lua
local paths = Forma.Commands.Suggest("shop ")
```

## `Forma.Resources.GetCurrent()`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources

Copy package identity and current loading category. Shared applies during shared file loading. Later standalone callbacks report client.

Minimum runtime by role — standalone 0.2.0

- Returns `FormaResourceInfo`
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetState, Resources.IsRunning, Resources.OnStart

```lua
local result = Forma.Resources.GetCurrent()
```

## `Forma.Resources.GetState(id)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources

Read the last committed state by exact ID in this role. Unknown IDs yield nil without loading anything.

Minimum runtime by role — standalone 0.2.0

- `id` → `string` Dotted package ID
- Returns `FormaResourceState|nil`
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.IsRunning, Resources.OnStart

```lua
local result = Forma.Resources.GetState("demo.shop")
```

## `Forma.Resources.IsRunning(id)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources

Return true only in running state. Absent, starting and stopping resources yield false.

Minimum runtime by role — standalone 0.2.0

- `id` → `string` Dotted package ID
- Returns `boolean`
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.OnStart

```lua
local result = Forma.Resources.IsRunning("demo.shop")
```

## `Forma.Resources.OnStart(callback)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources

Run in registration order during starting after scripts succeed. Publish commands and exports only when all callbacks succeed.

Minimum runtime by role — standalone 0.2.0

- `callback` → `FormaLifecycleCallback` Resource-local notification
- Returns `FormaResult`
- Failures permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, limit_reached
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local result = Forma.Resources.OnStart(function() Forma.Log.Info("Ready") end)
```

## `Forma.Resources.OnStop(callback)`

Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources

Accept until stopping. Invoke once in reverse order if startup reached running. Cleanup continues after errors.

Minimum runtime by role — standalone 0.2.0

- `callback` → `FormaLifecycleCallback` Resource-local notification
- Returns `FormaResult`
- Failures permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, limit_reached
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local result = Forma.Resources.OnStop(function() Forma.Log.Info("Stopping") end)
```

## `Forma.Resources.GetDependencies()`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · resources

List direct locked IDs in byte order including graph-only bundles.

Minimum runtime by role — standalone 0.2.0

- Returns `FormaResourcesGetDependenciesResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local needed = Forma.Resources.GetDependencies()
```

## `Forma.Events.On(event, callback)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · events.subscribe

Listen in registration order. Each notification receives a fresh copy of the emitted value.

Minimum runtime by role — standalone 0.2.0

- `event` → `string` Exact dotted name in this resource state
- `callback` → `FormaEventCallback` Non-yielding handler retained by this resource
- Returns `FormaEventsOnResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove on Off or stop. Retire one-shot listeners before invocation.
- Related Events.Once, Events.Off, Events.Emit

```lua
local sub = Forma.Events.On("round.end", function(score) Forma.Log.Info(tostring(score)) end)
```

## `Forma.Events.Once(event, callback)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · events.subscribe

Consume the listener before first invocation. A nested emit cannot invoke it again.

Minimum runtime by role — standalone 0.2.0

- `event` → `string` Exact dotted name in this resource state
- `callback` → `FormaEventCallback` Non-yielding handler retained by this resource
- Returns `FormaEventsOnceResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove on Off or stop. Retire one-shot listeners before invocation.
- Related Events.On, Events.Off, Events.Emit

```lua
Forma.Events.Once("round.start", function(_) Forma.Log.Info("Ready") end)
```

## `Forma.Events.Off(subscription)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · events.subscribe

Remove an owned event listener immediately. Skip its remaining snapshot entries.

Minimum runtime by role — standalone 0.2.0

- `subscription` → `FormaSubscriptionHandle` Live subscription issued to this state
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Events.On, Events.Once, Events.Emit

```lua
local sub = Forma.Events.On("round.end",function(_) end) if sub.success then Forma.Events.Off(sub.data) end
```

## `Forma.Events.Emit(event, payload)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · events.emit

Dispatch synchronously within this resource and role. Count successful and failed listeners separately.

Minimum runtime by role — standalone 0.2.0

- `event` → `string` Exact dotted name in this resource state
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaEventsEmitResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Events.On, Events.Once, Events.Off

```lua
local report = Forma.Events.Emit("round.end", 42)
```

## `Forma.Exports.Register(name, callback)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · exports.register

Publish a synchronous handler to declared dependents. Native code supplies the consumer ID.

Minimum runtime by role — standalone 0.2.0

- `name` → `string` name
- `callback` → `FormaExportCallback` Non-yielding handler retained by this resource
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove handler on explicit release or owner stop. Drop queued deliveries to retired generations.
- Related Exports.Unregister, Exports.Call, Exports.Has

```lua
Forma.Exports.Register("price",function(caller,sku) if caller=="demo.store" and sku=="cap" then return {success=true,code="ok",message="",data={price=10}} end return {success=false,code="permission_denied",message="No quote"} end)
```

## `Forma.Exports.Unregister(name)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · exports.register

Withdraw this provider's name before the next lookup. Active calls may finish.

Minimum runtime by role — standalone 0.2.0

- `name` → `string` name
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, missing_export, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Exports.Register, Exports.Call, Exports.Has

```lua
Forma.Exports.Unregister("price")
```

## `Forma.Exports.Call(provider, name, payload)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · exports.call

Resolve a running direct dependency and relay its validated result by value. Preserve provider failure codes.

Minimum runtime by role — standalone 0.2.0

- `provider` → `FormaResourceId` Exact package ID of a direct resolved dependency
- `name` → `string` name
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, callback_error, dependency_failed, invalid_arguments, invalid_payload, missing_export, missing_resource, permission_denied, provider_stopped, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Exports.Register, Exports.Unregister, Exports.Has

```lua
local quote = Forma.Exports.Call("shop.catalog","price","cap")
```

## `Forma.Exports.Has(provider, name)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · exports.call

Return false for missing, invisible or stopped providers. Recheck at call time.

Minimum runtime by role — standalone 0.2.0

- `provider` → `FormaResourceId` Exact package ID of a direct resolved dependency
- `name` → `string` name
- Returns `FormaExportsHasResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Exports.Register, Exports.Unregister, Exports.Call

```lua
if Forma.Exports.Has("shop.catalog","price").data then Forma.Log.Info("Catalog online") end
```

## `Forma.Timers.SetTimeout(delayMs, callback)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · timers

Schedule one callback on the first eligible tick. Retire the handle before invocation.

Minimum runtime by role — standalone 0.2.0

- `delayMs` → `integer` Integer delay from 1 through 86400000 ms
- `callback` → `FormaTimerCallback` Non-yielding handler retained by this resource
- Returns `FormaTimersSetTimeoutResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Cancel on Clear, callback failure, map transition or stop. Expire one-shots before dispatch.
- Related Timers.SetInterval, Timers.Clear, Timers.IsActive

```lua
local alarm = Forma.Timers.SetTimeout(500, function(_) Forma.Log.Info("Go") end)
```

## `Forma.Timers.SetInterval(intervalMs, callback)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · timers

Repeat on fixed deadlines. Coalesce missed periods into one invocation.

Minimum runtime by role — standalone 0.2.0

- `intervalMs` → `integer` Integer period from 10 through 86400000 ms
- `callback` → `FormaTimerCallback` Non-yielding handler retained by this resource
- Returns `FormaTimersSetIntervalResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Cancel on Clear, callback failure, map transition or stop. Expire one-shots before dispatch.
- Related Timers.SetTimeout, Timers.Clear, Timers.IsActive

```lua
local clock = Forma.Timers.SetInterval(1000, function(_) Forma.Log.Info("Tick") end)
```

## `Forma.Timers.Clear(timer)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · timers

Invalidate a live owned timer and suppress later firings. Allow the current frame to finish.

Minimum runtime by role — standalone 0.2.0

- `timer` → `FormaTimerHandle` Timer token from the owning scheduler
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Timers.SetTimeout, Timers.SetInterval, Timers.IsActive

```lua
local clock = Forma.Timers.SetInterval(1000,function(_) end) if clock.success then Forma.Timers.Clear(clock.data) end
```

## `Forma.Timers.IsActive(timer)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · timers

Report whether this state can still receive a firing. Expired or foreign timer tokens return false.

Minimum runtime by role — standalone 0.2.0

- `timer` → `FormaTimerHandle` Timer token from the owning scheduler
- Returns `FormaTimersIsActiveResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Timers.SetTimeout, Timers.SetInterval, Timers.Clear

```lua
local alarm = Forma.Timers.SetTimeout(100,function(_) end) if alarm.success then local live = Forma.Timers.IsActive(alarm.data) end
```

## `Forma.Config.Get(key, fallback)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · config.read

Read a dotted path from the immutable startup snapshot. Copy the fallback only when absent and visible.

Minimum runtime by role — standalone 0.2.0

- `key` → `string` key
- `fallback?` → `FormaPayload` Portable value to copy when the visible key is absent (default nil)
- Returns `FormaConfigGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, missing_key, permission_denied, resource_stopping, type_mismatch, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Config.Has

```lua
local limit = Forma.Config.Get("game.limit",10)
```

## `Forma.Config.Has(key)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · config.read

Test visible snapshot membership. A stored false still counts as present.

Minimum runtime by role — standalone 0.2.0

- `key` → `string` key
- Returns `FormaConfigHasResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Config.Get

```lua
if Forma.Config.Has("game.limit").data then Forma.Log.Info("Configured") end
```

## `Forma.Permissions.Has(permission, player)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · permissions.check

Evaluate gameplay permission for the current actor or an authorized subject. Deny unknown grants and missing providers.

Minimum runtime by role — standalone 0.2.0

- `permission` → `string` Exact gameplay permission, without wildcard expansion
- `player?` → `FormaPlayerId` Participant in the current instance (default nil)
- Returns `FormaPermissionsHasResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local canBuild = Forma.Permissions.Has("world.build")
```

## `Forma.Runtime.GetInfo()`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · runtime.read

Return host mode, effective role, runtime version and installed feature versions. Shared scripts inherit the executing role.

Minimum runtime by role — standalone 0.2.0

- Returns `FormaRuntimeGetInfoResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Runtime.HasCapability

```lua
local host = Forma.Runtime.GetInfo()
```

## `Forma.Runtime.HasCapability(name)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · runtime.read

Check the effective grant in this state. Unknown names return false.

Minimum runtime by role — standalone 0.2.0

- `name` → `string` name
- Returns `FormaRuntimeHasCapabilityResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Runtime.GetInfo

```lua
local allowed = Forma.Runtime.HasCapability("events.emit")
```

## `Forma.Tasks.Cancel(task)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · tasks

Request cancellation before commit. Complete accepted cancellation once with cancelled. Only the test adapter supplies pending tasks in this candidate.

Minimum runtime by role — standalone 0.2.0

- `task` → `FormaTaskHandle` Outstanding operation owned by the caller
- Returns `FormaResult`
- Failures already_committed, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
-- Pending task supplied by the native test adapter only.
assert(Forma.Tasks.Cancel(testToken).success)
```

## `Forma.Localization.Get(key)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · localization.read

Look up a resource string in active locale then English. Return plain text without interpolation.

Minimum runtime by role — standalone 0.2.0

- `key` → `string` key
- Returns `FormaLocalizationGetResult`
- Failures budget_exceeded, invalid_arguments, missing_key, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local title = Forma.Localization.Get("menu.start")
```

## `Forma.Debug.Trace(label, value)`

Candidate · proposed · native pending · core · 0.2.0 · standalone · local · debug.trace

Append a copied value to the development trace ring. Disabled on production hosts.

Minimum runtime by role — standalone 0.2.0

- `label` → `string` label
- `value` → `FormaPayload` value
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
Forma.Debug.Trace("round.score",42)
```

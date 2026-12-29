# Windows implementation order for 0.2.0

Work in FormaGame/forma. First capture HEAD, build ID, Lua patch, editor and packaged targets. Read Docs/LuaBindings, LuaRuntime, ResourceCompatibility, ResourceExecution and ResourceSecurity, then locate the resource graph, command registry, Lua state factory and automation suites. Recheck the source paths in the reviewed inventory at the selected revision. Reconcile the eleven baseline signatures against [baseline](../../../specs/runtime.md) before enabling the new profile. Do not silently change legacy resources.

## Binding boundary

Import the closed [api.json](../../../candidates/0.2.0/generated/api.json) as test input. Fail CI for unexpected name, parameter order, return arity, capability or extra global. Keep metadata out of executing Lua. All additions initially run standalone in shared and client scripts of a single resource state. Their server target activates only with the server runner in 0.7. One VM per resource per role per instance, one game-thread owner. Capture immutable owner and generation in every registry reference. Track script origin for diagnostics only. Standalone callbacks retain the native client category. Never look up the caller from Lua globals. Cross-state calls push a native frame, copy arguments, protected call without yielding, validate result, restore both stack tops on every exit and free temporary storage. Never longjmp across live native destructors.

Exact Lua-facing signatures below use ? for omitted or nil. R<T> denotes the named generated result record for that function, R alone is FormaResult. Each addition returns ONE value. Existing logging returns zero stack values. New predicates also return R. Success has success=true, code="ok", message="" unless explanatory, data required for R<T>, absent for R unless relaying a provider. Failure has success=false, nonempty lower snake case code and sanitized message, no data. Never branch on message. Token types are sealed userdata. P is FormaPayload. See [types](../generated/reference.md).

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

Use [security](security.md) limits and [state machine](../specs/runtime.md). Check exact arity and primitive types without coercion (Lua error), then state, environment, grants, feature and value domains in that order. A malformed domain is invalid_arguments, a wrong or stale token invalid_handle except IsActive. No mutation after failure. Non-package names are lowercase ASCII dotted words starting with a letter per segment, then letters, digits or underscore, 1–96 bytes total. Match case exactly. Validate package IDs with the manifest reader. Exhausting a registration quota returns quota_exceeded without retaining callback refs. Commands.Suggest accepts an empty prefix and matches literal normalized command paths. Log.Write accepts only object fields. Debug.Trace stores last 64 records, evict oldest. Localization reads operator-supplied per-package locale maps at start. Tasks.Cancel is plumbing for later async modules, test with a native test job.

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

1. Add native tests loading [cases](../conformance/cases.json) with deterministic clocks, two isolated states, native setup hooks and fake policy. Grant setup operations independently. Verify stack height and registry ref counts before and after each case.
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

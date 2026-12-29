# Standalone 0.2.0 candidate

All availability is a target. See [rules](../../../proposals/v1/specs/runtime.md) and [first milestone](../handoffs/windows-runtime.md).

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

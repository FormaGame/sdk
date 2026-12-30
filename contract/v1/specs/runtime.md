# Runtime and value rules

Read the [reference](../generated/reference.md) for each call and [foundation rules](../handoffs/foundation.md) for payloads and core services. The [existing agreement](../../../specs/runtime.md) governs inherited signatures, command binding and direct returns. Use namespace functions with dot syntax and explicit tokens. No methods or implicit receiver.

Get reads one snapshot, Find searches, Has and Is answer predicates. Set replaces a value. Create allocates an owned object, Destroy releases it. Register and Unregister manage named handlers, Subscribe and Unsubscribe manage notification streams. On is the short event spelling and Off is event-specific. Request asks another authority or service for an operation. Execute performs a validated action. Cancel stops future work. Load and Unload acquire and release pins. All additions return one result. Check success before data, even when data is boolean. Native success maps to ok. Legacy logging returns zero values (adjusted to nil in assignment) and legacy resource queries retain direct values. Programmer mistakes such as wrong arity raise catchable errors. Expected failures return codes. Messages are diagnostics and must never contain credentials.

## Roles and state machine

Standalone runs the client list with local authority. A listen host runs independent server and client states with real validation between them. Dedicated runs only server role, remote only client. Shared is a loading category within each state. GetCurrent.environment identifies script category during loading and client during subsequent standalone callbacks. Runtime.GetInfo.mode identifies the host. Gate by role at the binding even on listen hosts. Server-targeted rows require server execution support on the authority. Put pure rules in shared files, call them directly under standalone authority and from validated server handlers in multiplayer. UI and input always run on presentation side.

Only the following transitions are permitted.

| From | To | Trigger |
|---|---|---|
|discovered|validating, disabled|host scan or exclusion|
|validating|ready, failed, disabled|graph, integrity, role and policy checks|
|ready|starting, failed, disabled|dependencies running, failed edge or exclusion|
|starting|running, failed, stopping|scripts complete or abort|
|running|stopping|shutdown, dependency loss, reload, travel or fault|
|stopping|stopped, failed, disabled|cleanup outcome|
|stopped, failed, disabled|validating|explicit retry after fresh discovery of bytes|

Reject cycles before allocating states. Topologically start dependencies first, byte-sort ties. Bundles are graph nodes only. Run shared scripts in manifest order then role scripts in order. Buffer registrations until all scripts succeed. Run OnStart in registration order while starting. Enter running and release held commands and exports only after every callback succeeds. Startup exception stops further start callbacks, discards partial side effects owned by the state and marks failed. No rollback of external committed writes. Block dependent startup with dependency_failed. OnStart registration closes after file loading. OnStop accepts registrations until stopping. Stop consumers before providers in reverse start order. Restart and reload revalidate the whole affected closure with fresh generations.

On stopping, close ingress and reject new work with resource_stopping. Let an executing callback return within budget. Suppress further queued calls including timer, RPC and task completions. Invoke OnStop once in reverse registration order for states that entered running. Permit logs and explicit release. Log individual stop exceptions and continue. Remove command, export, event, zone, input, interaction and network refs. Cancel tasks, timers and reservations. Restore cursor, HUD, camera, movement and material overrides. Close UI and web views, audio and effects. Detach attachments, destroy owned instances and entities, release texture and asset pins, revoke secrets then close Lua. Cancel transport jobs where possible and discard late completions by generation. No public persistent ownership transfer in v1. Durable storage and user bindings persist. Already committed authoritative state, such as health, is independent of handles.

## Numbers and identity

Right-handed world in metres, +X forward, +Y left, +Z up. Velocity m/s. Rotations in degrees, right-hand active rotations on column vectors, apply roll about X then pitch about Y then yaw about Z. Apply positive component scale, then rotation, then translation. Identity scale is (1,1,1). Bounds inclusive min ≤ max. Color is linear straight RGBA in [0,1]. Pixel origin upper left, Y down. Binary64 finite Lua coordinates, signed 64-bit local integer, transfer limits in the handoff. Native conversion tolerance 0.001 m and 0.01 degrees. Use monotonic integer milliseconds for durations unless marked otherwise. UI durations 1–60000 ms, blend permits zero for cut. Use relative tolerances for floating comparisons.

Package IDs follow CLI grammar. Asset and map IDs follow [Mod Kit](../handoffs/modkit-integration.md). Player and character IDs are opaque lowercase UUID strings, stable within operator realm. Entity IDs use the same format scoped to instance and epoch and never recycled there. Destinations use registered dotted names. Compare ID bytes exactly. Treat snapshots as detached mutable copies, compare by fields. A token is immutable, equality by kind, owner state, generation and object identity. Cache one token per live identity per state. Lookup confers read access only unless ownership and authorization pass. Release, stop, role exit or subject deletion invalidates tokens. Reject cross-state use even for identical packages.

## Tasks

Immediate failure queues nothing. Success with task token schedules exactly one completion on owner game thread no earlier than next tick, in completion queue order. No game-thread waits. Completion receives a result whose data type is listed in the reference. No data for a successful void task. Invalidate before callback. Cancel before commit delivers cancelled next tick, after commit returns already_committed, after retirement invalid_handle. Default deadline 30 seconds from acceptance except 5 seconds for Network.Request, WebUI.Request and Exports.Request (Network.RequestClient retains 30 seconds), 120 seconds for user dialogs and playback until clip end. Timeouts deliver timeout, service outage unavailable. Failure after scheduling uses completion, never a second synchronous return. Log callback exceptions and retire. Shutdown suppression takes precedence. Network cancellation cannot undo remote effects. Reconcile durable outcomes by revision or receipt before retry.

## Players and worlds

Inspect Player.GetInfo for pose and velocity. During respawn it returns unavailable. Only authority may change gameplay state. Roster and wearable entitlements come from host policy and fail closed without a provider. Body range Vector2 stores min in x, max in y. Reject unknown sliders and conflicting slots. Preview changes affect copies only. One active cosmetic clip per player per resource, replacement cancels prior task. Movement lock, camera, cursor and HUD are exclusive leases, conflicting owners receive conflict. Rebind stored device action names through host settings, axis values normalized to [-1,1], digital press 1 and release 0. User mappings override defaults. Focus suppresses gameplay actions. Camera position interpolates linearly and rotation follows shortest arc. Restore on focus loss or stop.

Static props use Entities.Create with a static prefab. Spawns need loaded catalog entries, ray hits use distance then entity ID tie break. Stream exit invalidates local entity tokens with streamed_out, cancels interactions, drops visual overrides and sends zone leave. Authoritative owned entities retain identity until destruction. On stream return resolve ID again. A map switch preserves session resources and stops map-bound resources, increments epoch, clears all spatial registrations and restarts after catalog validation. Zones sample after each simulation step in ID order. Anchors, slots and multiple matches follow the Mod Kit rules.

Register one action per target and name. Native prompts require line of sight, same instance, distance ≤ radius (0 < radius ≤ 10 m), host permission and free slot. Recheck on activation and completion. Serialize requests by server receipt order. Reserve one action per actor and one occupant per slot. Begin handler runs synchronously under reservation. Failure or throw releases and queues cancel. Complete and Cancel commit a terminal state immediately, defer terminal notification until handler returns, ignore terminal return values. Explicit completion inside begin wins over later errors. Leaving range, disconnect, disable or 60 seconds without completion cancels. Smart seating snaps to authored slot and restores locomotion on release. Stop releases silently. Occupied vehicles require a free exit, entry within 2 m, seat indices starting at 1. Driver is seat 1. Authored weapon hits notify resource damage handlers without imposing health or scoring rules.

## Performance

Prefer subscriptions over per-frame scans. Cache IDs, refresh tokens after streaming, batch conditional writes, coalesce visual updates and release pins. Quotas are hard ceilings in [security](../handoffs/security.md). Test failure paths with two resources, hot reload and missing services before enabling production grants.

## Role selection in shared code

GetCurrent.environment identifies the file. GetInfo.data.role identifies the VM that loaded it. On a listen host, both VMs report mode listen. Only one reports role server. An offline VM reports role standalone even when the loaded file is client/main.lua. A client VM can run presentation code before a multiplayer service is available. Calls that actually use transport require network. A server VM requires network in every build. Every role requires core.

```lua
local info = Forma.Runtime.GetInfo()
if not info.success then error(info.message) end
if info.data.role == "client" then
    Forma.Log.Info("Show controls and send validated requests")
else
    Forma.Log.Info("Enforce gameplay rules locally or on the server")
end
```

This example needs runtime.read and log. Selecting a branch grants no permissions. A command context may carry player when the host authenticated an initiating actor. Propagate the original actor through nested Execute calls. Never synthesize an actor for a console or resource invocation. A missing actor cannot authorize an administrative command. Use Permissions.Has for the gameplay check in addition to registration and invocation grants.

## Result and callback boundaries

All result-based functions require a successful immediate result before accessing data. For async work the immediate result carries the task handle. The completion can independently fail. A completed operation with nil data has no data field. Request handlers may omit data or return a portable object or array. Failure messages are safe diagnostics, never proof that a remote transaction rolled back. A result relayed from a command, export or request can have a provider business code beyond the platform error registry.

The lifecycle table governs ingress. Local event registrations during starting become visible within the initializing resource immediately. Commands and exports remain held until running. Publish to other resources only after successful initialization. During stopping allow explicit owned release calls and log output. Refuse new registrations, synchronous dispatch, deferred work and cross-resource calls. A stop callback cannot restart its own state. A terminal interaction notification precedes the next begin for that actor. Timers and external jobs must check that the registration or attempt they captured is still current.

A plain direct query in the inherited interface reports absence via nil or false as documented. In the strict profile an unavailable binding or denied direct call raises a sanitized Lua error. Result-based calls report the corresponding code. The [error registry](../compatibility/errors.json) defines common recovery actions.

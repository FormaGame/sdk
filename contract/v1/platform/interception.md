# Providers, interception and native delivery

[Registry source](registry.json) → [compiled rules](../generated/registry.json) → [human catalogue](../generated/registries.md). All three concern the contract. Each compiled operations entry gives the exact union of grants, module closure and version floor per allowed role. Reject unknown discriminants, extra fields, mixed array/map payloads and stale subjects. Apply the [security intersection](../handoffs/security.md) at registration and again at dispatch. Dynamic string calls receive identical checks to literal calls.

## Selection

The operator validates one immutable experience [selection](selection.json) beside the locked graph before startup. No extension to package schema 1. Keys are unique. A missing slot or native uses its catalogued default. Off suppresses automatic gameplay behavior and leaves explicit APIs usable. Missing replacement means ordinary native planning. Reject unknown slots, duplicate choices, arrays, incompatible interface versions, unpinned providers, graph cycles and provider/role mismatches before applying anything. Each selection references a locked root or its direct provider dependency. Changing a selection requires a fresh authorized graph transaction.

1. Resolve per role, dependencies first. Start selected providers before consumers using extra ordering edges. Check the slot's gate and exact 1.0.0 offer, require the declared profile where specified. Profile is a cooked asset implementing that slot's interface. Map profile identifies a startup map and default spawn semantic. It cannot redirect a running session.
2. A selected controller submits one Features.Register in startup. Other owners or second offers receive conflict. Hold effects in a temporary owner scope. Invoke callback(true, epoch) once before exposing consumers. Require success, complete setup and valid content. Only reversible setup operations are allowed here. Block durable writes, travel, spawning and nested provider changes. Promote the entire scope at a game-thread boundary. Features.Get returns the effective interface, active flag, provider and whether fallback was used. A disabled slot has active false and no provider.
3. On release, revoke or reload, block ingress and drain within budget. Call callback(false, oldEpoch) for cleanup when executable. Always discard registrations, focus, views, input and leases even if cleanup throws. Bump the generation. Stage the successor under the same checks. On initial failure or after teardown restore the native default and report fallback. Keep the prior generation when preflight alone fails. If no compatible safe default exists, pause the affected gameplay entry and fail activation. Never transfer a handle to the successor.

| Slot | Activation duty | Off behavior |
|---|---|---|
|hud|Own gameplay overlay and clear it on deactivate|Hide gameplay overlay|
|interaction|Use Interactions.OnFocus for initial and subsequent snapshots, Prompts.Show and Update for display and Interactions.Use for selected input|Keep detection, suppress prompts|
|respawn|Install death observer and request validated recovery or respawn|Wait for explicit action|
|camera|Install view stack controller and release its views|Use minimal safe view|
|selection|Drive roster selection via authorized character service|Remain unpossessed until selected|
|movement|Offer verified motion profile applied on compatible possession|Use pawn's safe physical limits|
|map|Offer map profile before world preflight|Require explicit compatible experience map|
|input|Register gameplay contexts below protected bindings|No automatic gameplay bindings|
|controller|Offer compatible controller profile for new possession|Wait for explicit possession|

Essential menus, accessibility, safety overlays, account identity, mute, permissions, trust, execution policy and package checks are outside all slots. The respawn provider chooses **when** to request revival. The respawn planner can change **where** an approved request lands.

## Hook transaction

Use the hook gate as the capability and timing anchor. The interception point is a native gameplay transition including engine-originated actions. For example interaction.begin occurs before acquiring a final hold, independent of when the action was registered. Forced teardown, disconnection, mandatory ejection and integrity recovery bypass hooks. Never dispatch hooks around authentication, command authorization or package activation.

1. Validate subject, authority, action, ownership, schema and permissions first. Capture generation, revisions, occupancy and native policy. Build a detached input. A filter is empty or a conjunction of matching player/entity IDs declared on this target. An optional subject absent on one dispatch never matches its filter. Reject irrelevant keys. Snapshot registrations before dispatch. Limit 16 before, one selected replacement and 16 after per target per instance. Higher integer priority first from −100 through 100, then bytewise resource ID, then monotonic registration ordinal. Reload gets new ordinals. Only the selected provider in replacements may install Replace on a replaceable target.
2. Before receives the current candidate. Pass and cancel have exactly one field, action. Cancel ends processing with blocked if permitted. Patch requires a nonempty target patch with no unknown keys and replaces only those fields. Later handlers see accepted changes and the last accepted write wins. Editing the input table alone has no effect. Use the same decision shape for Replace. Pass keeps the native plan. Patch substitutes the editable portion of that plan after all before handlers. The native commit path is mandatory. Read-only targets have no patch schema and reject patch or Replace.
3. Planning is non-yielding. Disable SDK calls, I/O, nested dispatch and scheduling in planners. Bound each callback to 10000 instructions and 250 μs within a shared 2 ms planning ceiling and owner limits. Protect each Lua stack. Abort and release provisional resources on exception, schema failure, timeout or stale generation. Report callback_error, budget_exceeded or recursion_limit as appropriate. No rollback of script-local memory. Use pure planners. A before veto or failed replacement never silently invokes a different plan.
4. Recheck all constraints on the game thread, including collision, reach, entitlement, ownership and current epoch. Reject invalid revised targets. Stage all participating changes before atomically publishing a single revision. Do not run on operations whose backend cannot provide this boundary. For asynchronous work plan after preflight immediately before commit. A failed plan never fires After or a success event.
5. Run After on separate immutable snapshots of the final normalized input in the same sort order. Ignore results, log failures and continue. Disallow synchronous re-entry on the same target, including indirect calls. Defer new actions to Tasks.Defer. Then queue native events. Remove by owner token, skip tombstones immediately, retire references after unwinding. Stop and grant revocation clear all phases.

Example acceptance with [shield](../examples/26-shield.lua) and initial hit 8. Priority 10 halves to 4. Priority 0 sees 4 and sets 3. A selected replacement can set 2. An attempted change to source aborts the entire hit with zero observers, zero publication and unchanged state. A throwing observer after commit leaves the hit at 2.

## Five channels

| Channel | Producer and boundary | Delivery |
|---|---|---|
|NativeEvents.Subscribe|Host adapter on the indicated role|Post-commit copy, no Lua emit path|
|Events.Emit|One resource generation|Synchronous local handlers|
|Events.Publish|Declared direct dependency within role|Deferred copies with host-origin package ID|
|Network|Authenticated connection and declared direction|Schema, replay and audience checks|
|[Development IPC](../../../protocols/development/v1/README.md)|Private parent and launched game|No Lua endpoint or shared topic routing|

Use exact, case-sensitive registry IDs on the native side. Never persist enum positions. Events describe role-visible transitions, including first observation of replicated state. No replay or cross-machine total order. Register while starting, activate only while running. Query snapshots to recover current state. A topic with no filter accepts only {}. Otherwise supply its single exact matching field or {} for eligible low-frequency edges. Samples require the field and coalesce latest per object at 10 Hz. Scope zone events by the owning registration identity, UI by owning resource, storage by partition, inputs by approved action, lifecycle by self or visible dependencies. Filter before copying. Hide unrelated IDs, hidden occupants, private payloads and raw device data.

Sequence commits on the game thread. Deliver next tick in commit order and registration order within a topic. Limit 64 queued records per resource within the shared registration and memory ceilings. Drop excess samples first, then reject new delivery with a sanitized counter and diagnostic. No blocking, retry or retroactive cancellation. Throwing listeners consume their own budget only. Target disappearance can deliver a final ID-only transition. Clear invalid filtered subscriptions after terminal dispatch. Unsubscribe, stop, epoch loss and revocation invalidate queued records. No guarantee of observing one's own stop or a terminal event after suspension.


## Mapping gameplay transitions

The binding's hookPoints lists direct and nested native transitions. Use the [runtime rules](../specs/implementation.md) to distinguish planning from notifications. Gates are checked for the registering owner. The game action itself runs with its own validated actor and caller. A registration cannot borrow the action's credentials. Driver controls, authored animation cues, possession and damage also enter the corresponding native transition from host input. For nested steps run a plan exactly once per logical transition. An interaction input edge reaches interaction.begin only when its hold matures. Register does not run a hook. The target gate supplies authority, capability and floor for registration. Before that floor, run the native operation without script interception.

For health.change use absolute component units including maximum and the target entity. Player is optional for non-player vitality. A camera planner receives a generation-scoped opaque string instead of another owner's control token. Forced travel cleanup, continuous native prediction, ordinary physics integration, disconnection and recovery from integrity failure never become cancellable script operations. On a veto during ordinary voluntary mutation use blocked. Invalid decisions abort with callback_error. Preserve the old authoritative state on failure.

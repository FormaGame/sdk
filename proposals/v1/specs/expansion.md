# Proposal extensions and design decisions

All names here are future contracts. See [typed reference](../generated/reference.md). The standalone candidate stays closed. Earlier operations retain their original signatures. Later additions use explicit names where an overload would change trust, return type or delivery model.

## Communication

| Intent | Primitive | Outcome |
|---|---|---|
|Notify my own state|Events.On and Emit|Immediate local copied payload, no return veto|
|Notify dependent packages|Events.Subscribe and Publish, 0.3|Deferred immutable-source copies within one role and instance|
|Read a direct service|Exports.Call|One synchronous copied result|
|Request longer work|Exports.Request and RegisterAsync, 0.6|Owned task with a five-second deadline|
|Contact authority|Network.Request|Authenticated transport with an allowlisted route|

Use explicit publication instead of global names. A provider may only publish under its immutable ID. No implicit publishing of local events. Require events.publish and events.receive on respective owners. Only a running consumer with a direct locked resource edge may receive. Subscriptions during starting are held until running. Give the callback the native publishing ID. No sender field in data is trusted. Use a version suffix such as stock.v1. Bind the package version via the existing dependency constraint. Changing payload shape requires a new topic major. For optional integration use a separate adapter package with both direct edges. There is no soft dependency syntax in schema 1.

Copy and validate once before admission and materialize anew per recipient. Snapshot listeners by consumer package byte order then registration sequence. Queue at most 64 deliveries per receiving state, charged to session memory. Reserve the whole batch or return quota_exceeded. Count subscriptions against 256 registrations. Drain FIFO next tick. Dispatches during callbacks wait until the following tick. Propagate native causal depth and refuse the 17th link with recursion_limit. Nested synchronous dispatch keeps its independent shared 16-frame limit. Once consumes the first eligible delivery before invocation, skips duplicates even if already queued. Events.Off removes local and published handles, including queued deliveries. Publisher or subscriber stop, revocation, edge loss or restart invalidates both registration and queued generations. No automatic replay. Log topic, owner, drops, counts and sanitized handler exceptions. Continue to other recipients.

```lua
-- demo.shop, directly depends on demo.catalog
local hook = Forma.Events.Subscribe("demo.catalog","stock.v1",function(provider,item)
    Forma.Log.Info(provider .. " updated " .. item.sku)
end)
assert(hook.success)
-- In demo.catalog after committing a change
local sent = Forma.Events.Publish("stock.v1",{sku="cap",quantity=3})
if not sent.success then Forma.Log.Warn(sent.code) end
```

Synchronous handlers cannot wait. RegisterAsync retains a provider-local handler, sharing the export namespace, visibility rules and Unregister. Wrong invocation mode yields missing_export. At next tick issue a generation-bound single-use reply closure. Charge the requesting owner one task and count the provider registration. Validate consumer identity before starting work. First valid reply wins. A thrown exception or malformed reply fails callback_error. Discard duplicate, expired or cancelled replies and record diagnostics. Provider shutdown yields provider_stopped if the consumer survives. Consumer shutdown drops all completions. Tasks.Cancel invalidates the reply route, without promising reversal of committed work. No automatic retry.

## Availability, avatars and control

Resource running means initialization finished. It says nothing about possession. Prefer Runtime.OnReadiness to three polling functions. Install listener and capture snapshot atomically. Queue initial state before subsequent changes, even for late loads. In menus all fields are false. Set world when streaming and simulation are ready, player on primary participant availability, character after a selected pawn is possessed. Character creation and selection previews never set character. Clear character before respawn or unpossession. On loss clear dependents first, then player, then world. Advance epoch on map teardown and replace stale queued true snapshots with a current reset. Drop callbacks on stop. Recheck handles at use. Resources.GetInfo plus GetDependencies covers existence, version and membership without extra wrappers. Runtime.GetInfo.features and HasCapability cover discovery. OnDependency observes direct changes only. No install, stop or grant methods.

Reuse FFormaLookStore and FFormaWorldCharacter for local saved choices, revalidate against catalog and owner at selection. Never expose file paths or allow clients to select another identity. Character.Respawn changes possession under authority. Zero health alone has no death policy. Resource rules decide when recovery is allowed. Movement.Modify is exclusive per pawn. Mode locked cancels movement input without disabling Escape. Input contexts filter held, axis and digital events. Mouse buttons and controller names use the host binding registry. Hold is a press timer cancelled on release or focus loss. Highest focused context wins then most recent owner. Pop and synthesize releases on loss, teardown and unbind. Follow uses native obstruction checks. Chain Blend calls at authored deadlines for sequences, restore previous valid view on cancellation. No arbitrary camera hijack.

PlayMontage accepts rate 0.25–2, blend 0–2000 ms, authored layer and optional named section. Validate skeleton and available clip before taking an exclusive layer. Reject incompatible sections. Loop until task cancellation. Preserve locomotion and facial layers outside the granted mask. Never replace a running blueprint. Native synchronized interaction profiles control paired root motion and phase cues. Cosmetic calls cannot move authoritative pawns.

## Spatial interaction and content

Use bounded Entities.Query via spatial index. Cap Overlap at 128, Maps.Find and Spawns.Find at 256, reject overflows with quota_exceeded instead of returning misleading partial results. Local ghosts use a separate token domain and ReleaseLocal. Client-only entities have no authoritative ID and cannot be used for interaction, replication, persistence or authority lookup. Persist only approved asset IDs, versioned metadata and transforms. Revalidate clearance on reconstruction. Never persist a native token.

A Mod Kit anchor binds a model, semantic name and public profile ID. Adapt the existing AFormaSeat placement and Taken slots through a reservation interface, with an optional Smart Object implementation only after native verification. RegisterProfile uses the profile's unique action name. Multiple actions on one target are allowed. Reject a second default. Use localized label, approved icon, rebindable use action and a 0–10000 ms native hold indicator. Validate radius, visibility and line of sight before showing prompts and again at completion. SetAvailable updates cached eligibility on changes. No Lua per-frame polling. Reserve 1–8 participant slots, one per actor, sorted by native acceptance order. Start synchronized clips once full. Cancel the group on timeout, release, stream exit, destruction or loss of any required participant. Complete after all confirm. Existing 60-second cap includes holding. Restore movement and release all slots on every failure.

Portable FormaDesign is the serialized recipe. Encode with JSON.Encode and store as data. Template plus exact revision fixes body, rig, layer order, slot and allowed material channels. Apply tint in linear space, then at most eight approved logo or pattern layers in declared order over normalized UV. Offsets in [0,1], scales (0,1], rotations in degrees about layer center. Reject private images, invalid placement and unauthorized assets before GPU allocation. Preview and mannequin never grant entitlement. ValidateDesign checks compatibility. ApplyDesign also checks authenticated ownership through the host entitlement provider and replicates the recipe. Save an opaque resource design ID with creator and revision separately. No sale, logo upload or inventory rules in native Lua. On missing revision use a host-approved compatible neutral appearance for display and retain the original recipe for recovery.

Vehicle input uses native driver simulation, passengers have no steering authority. A seat grants control only while occupied. Validate light, paint and door changes under resource ownership and actor permission. Use damage attribution, entity attachments and destruction, retaining server control of physics. Engine state and occupancy snapshots stay read-only. Audio pitch 0.5–2, fade 0–5000 ms, approved category only. Fade down with gain changes then Stop. Effects.Attach is local and expires with the socket. Prefer approved camera shake, screen fade and environmental presets through host content. Defer arbitrary shader graphs, unrestricted streaming audio and custom driving physics until performance and authority are proven.

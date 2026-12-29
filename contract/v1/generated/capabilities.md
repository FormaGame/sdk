# Effective grant index

Each grant permits the following operations subject to role, ownership, module availability and policy. See [enforcement](../handoffs/security.md).

## ai.control

- `Forma.AI.Move` — Drive an owned NPC via navigation until within 0.25 metres
- `Forma.AI.SetBehaviour` — Replace the approved behaviour graph on an owned NPC after cancelling active movement.
- `Forma.AI.Spawn` — Spawn one owned agent using a compatible navigation, crowd, perception and behaviour profile
- `Forma.AI.Order` — Schedule one exclusive native follow, patrol, pursue or interaction order
- `Forma.AI.SetRelation` — Lease a directional relationship between registered factions in this instance
- `Forma.AI.OrderGroup` — Start a coordinated order for one to sixteen distinct owned agents in caller order
- `Forma.AI.RegisterProfile` — Register a reusable native NPC behaviour, faction, perception, and crowd profile.
- `Forma.AI.Despawn` — Cancel active tasks and cleanly remove an owned NPC agent.
- `Forma.AI.QueueSequence` — Execute an ordered sequence of NPC tasks with priority and interruption handling.
- `Forma.AI.CancelOrder` — Interrupt and clear the NPC's currently running task or sequence.
- `Forma.AI.SetPerceptionConfig` — Configure NPC sight range, FOV, hearing range, memory duration, and alertness decay.
- `Forma.AI.SetPopulation` — Configure global or zone-scoped ambient pedestrian and vehicle traffic density caps.

## ai.read

- `Forma.AI.Perception` — Read up to 32 recent permitted stimuli ordered by strength then source ID
- `Forma.AI.GetState` — Read current behaviour, faction, order and permitted target from an owned agent

## animation.play

- `Forma.Animation.Play` — Play one compatible cosmetic clip without root motion
- `Forma.Animation.PlayMontage` — Play a compatible cosmetic montage on an approved layer
- `Forma.Animation.Control` — Atomically adjust an owned motion task
- `Forma.Animation.GetState` — Read current section-local playback in seconds, duration and layer on a live animation task.
- `Forma.Animation.SetPose` — Apply a cooked pose layer compatible with the skeleton
- `Forma.Animation.PlayOn` — Play a cosmetic animation on an exposed skeletal component of a visible entity with no motion authority
- `Forma.Animation.GetClip` — Discover cooked duration, rig, permitted layers, sections, ordered cues and motion policy for one visible animation.
- `Forma.Animation.List` — List this resource’s active cosmetic tracks by layer with current task handles and blend state
- `Forma.Animation.Register` — Register a named animation, emote, or gesture alias pointing to an approved cooked clip.
- `Forma.Animation.Stop` — Stop an active animation playback task with an explicit blend-out duration in ms.
- `Forma.Animation.PlayEmote` — Play a registered emote or gesture on a compatible character entity.
- `Forma.Animation.SetLocomotionOverride` — Override the base locomotion animation set on a compatible entity.
- `Forma.Animation.GetBones` — Enumerate bone names exposed by an entity's skeletal mesh.
- `Forma.Animation.GetBoneTransform` — Read the current world or local transform of a named skeleton bone.
- `Forma.Animation.SetBoneOffset` — Apply a bounded procedural bone offset on an approved skeleton.
- `Forma.Animation.ClearBoneOffsets` — Clear all caller-owned procedural bone offsets on an entity.
- `Forma.Animation.SetAimOffset` — Apply an additive upper-body aim offset in degrees.
- `Forma.Animation.CheckCompatibility` — Verify whether an animation asset is compatible with an entity's skeleton rig.

## appearance.edit

- `Forma.Appearance.Set` — Patch named sliders together after validating all ranges
- `Forma.Appearance.Apply` — Resolve all supplied catalog IDs and approved sliders before swapping the look
- `Forma.Appearance.SetFeature` — Apply granular appearance controls (body, skin, face, eyes, hair, makeup, tattoos, scars, accessories) within cooked body limits.
- `Forma.Appearance.SetExpression` — Blend an authored facial expression preset on a compatible character rig.
- `Forma.Appearance.Reset` — Reset transient appearance overrides back to the saved character baseline.

## appearance.read

- `Forma.Appearance.GetSchema` — Return allowed slider names with inclusive min and max plus supported slots for this body.
- `Forma.Appearance.GetProfile` — Return the cooked rig, compatible hair, skin, eyes, wearable layers and fallback IDs for a body.
- `Forma.Appearance.ListBodies` — Page authorized cooked body profiles by asset ID, including their supported wearables and templates.
- `Forma.Appearance.GetChannels` — Discover cooked MetaHuman or body customization channels, numeric ranges, and compatible assets.

## assets.load

- `Forma.Assets.Load` — Resolve declared dependencies and asynchronously pin a matching cooked asset
- `Forma.Assets.Unload` — Release one caller pin
- `Forma.Assets.Register` — Register a validated cooked asset descriptor with dependencies, fallback, and byte size.
- `Forma.Assets.Preload` — Asynchronously preload up to 32 catalog assets into resident memory with refcounting.

## assets.read

- `Forma.Assets.GetInfo` — Read resolved type and cooked compatibility version without loading the asset.
- `Forma.Assets.List` — Page visible catalog assets of one exact kind and ID prefix without loading content
- `Forma.Assets.CheckCompatibility` — Verify cook ABI, platform variant, and asset kind compatibility before loading.
- `Forma.Assets.GetProgress` — Inspect resident load progress [0, 1] and active reference count for a catalog asset.
- `Forma.Assets.GetBudget` — Inspect resident asset memory usage, configured budget ceiling, and pinned asset count.

## attachments.edit

- `Forma.Attachments.Attach` — Snap owned child to an approved parent bone or socket
- `Forma.Attachments.Detach` — Unparent an owned child preserving world pose and zeroing relative velocity.
- `Forma.Attachments.Bind` — Attach a prop with an offset in socket space until release
- `Forma.Attachments.BindRelative` — Bind owned child to an owned parent at a local offset

## attributes.edit

- `Forma.Attributes.Set` — Compare revision and set a finite in-range base value before recalculating modifiers.
- `Forma.Attributes.Modify` — Apply additions before products, ordered by registration within each class

## attributes.read

- `Forma.Attributes.Get` — Read the visible base, clamped effective value, limits and revision of a declared numeric attribute.

## audio.play

- `Forma.Audio.Play` — Start a spatial one-shot at world position and expire the token at natural end.
- `Forma.Audio.SetVolume` — Set linear gain between zero and one on this playback.
- `Forma.Audio.Stop` — Stop playback immediately and release its voice.
- `Forma.Audio.PlayLoop` — Start spatial audio with an approved mixer category, pitch and fade
- `Forma.Audio.PlayLocal` — Start an approved non-spatial cue on a permitted gameplay bus using the local listener.
- `Forma.Audio.Attach` — Track a visible socket with a spatial source
- `Forma.Audio.Control` — Apply pause, pitch, gain envelope and optional spatial attenuation as one change
- `Forma.Audio.SetGroup` — Multiply owned gameplay bus gain by a factor in zero through one
- `Forma.Audio.GetState` — Snapshot current clip seconds, duration, pause, looping, pitch and pre-bus gain of an owned source.
- `Forma.Audio.Playlist` — Queue one to 32 approved local cues in order under one sound handle, with optional looping and bounded crossfade
- `Forma.Audio.Seek` — Seek within the current seekable clip in seconds without changing the pause flag
- `Forma.Audio.RegisterSound` — Register a named sound alias with default bus category and attenuation profile.
- `Forma.Audio.SetOcclusion` — Enable or disable physical geometry occlusion filtering on a spatial sound.
- `Forma.Audio.RegisterZone` — Register a spatial audio and reverb volume with priority.

## camera.control

- `Forma.Camera.Create` — Allocate an inactive view with horizontal field of view strictly between 1 and 179 degrees
- `Forma.Camera.Blend` — Push the view above the gameplay camera and interpolate from the current pose over the duration.
- `Forma.Camera.Restore` — Pop the owned active view and reveal the most recent surviving view
- `Forma.Camera.Follow` — Track a visible pawn using first or third person authored offsets
- `Forma.Camera.Attach` — Track a visible socket in local space until detached
- `Forma.Camera.SetFov` — Set horizontal field of view strictly between 1 and 179 degrees within the player comfort envelope.
- `Forma.Camera.Effect` — Layer a cooked post-process preset with normalized weight under accessibility limits.
- `Forma.Camera.Destroy` — Cancel camera tracks and restore the preceding live view before freeing the owned camera.
- `Forma.Camera.GetState` — Copy the evaluated world pose, FOV, active flag and permitted tracked entity after the latest camera update.
- `Forma.Camera.SetMode` — Switch a camera view between supported gameplay modes (firstPerson, thirdPerson, topDown, isometric, orbit, vehicle, drone, security, etc.).
- `Forma.Camera.Configure` — Configure closed camera properties including mode, FOV, zoom, aspect, near clip, DOF, aperture, exposure, lag, spring arm, collision, and shoulder offset.
- `Forma.Camera.LookAt` — Aim a camera toward a world-space point in metres.
- `Forma.Camera.SetLimits` — Clamp pitch, yaw, and zoom ranges for an owned camera.
- `Forma.Camera.Shake` — Trigger a comfort-capped camera shake using an approved shake profile.
- `Forma.Camera.SetPriority` — Set stack override priority in [-100, 100] for an owned camera view.
- `Forma.Camera.CreateRenderTarget` — Create a bounded secondary render target for a security monitor or vehicle reverse camera.
- `Forma.Camera.DestroyRenderTarget` — Destroy a camera render target and release GPU buffers immediately.

## character.control

- `Forma.Character.Select` — Verify roster ownership and load saved character
- `Forma.Character.Respawn` — Possess a fresh pawn for the selected character at the first clear named spawn
- `Forma.Character.Create` — Reserve an owner-scoped character ID and persist a validated initial look with revision one
- `Forma.Character.Save` — Commit name and optional outfit using the expected revision and current validated look
- `Forma.Character.Delete` — Tombstone an inactive owned character after trusted host confirmation bound to player, ID and revision
- `Forma.Character.RegisterArchetype` — Register an approved human, non-human, or custom avatar skeleton archetype.
- `Forma.Character.Clone` — Clone an owned saved character into a new draft under authorized roster limits.
- `Forma.Character.Spawn` — Spawn a selected character pawn at a validated world transform.
- `Forma.Character.Despawn` — Despawn a player's active character pawn cleanly without deleting saved roster data.

## character.read

- `Forma.Character.Get` — Copy the selected public appearance and clothing
- `Forma.Character.List` — List the authenticated owner’s saved profiles in ID order without previews
- `Forma.Character.GetSaved` — Read an owned saved appearance by stable roster ID without selecting the character or altering possession.
- `Forma.Character.ListArchetypes` — List available human, non-human, and custom character archetypes.
- `Forma.Character.ListPresets` — Discover approved character presets compatible with a cooked body profile.
- `Forma.Clothing.ListOutfits` — List the owner’s saved outfits by exact name, including unavailable recipes for repair

## cinematics.play

- `Forma.Cinematics.Play` — Lease an approved presentation sequence or 2 to 128 strictly increasing millisecond keys starting at zero
- `Forma.Cinematics.PlaySpline` — Animate a camera along a spline path with easing and optional look-at tracking.
- `Forma.Cinematics.Stop` — Stop an active cinematic sequence and restore the prior camera view.

## clothing.edit

- `Forma.Clothing.Equip` — Replace the default layer of one slot after entitlement and compatibility checks
- `Forma.Clothing.ApplyDesign` — Revalidate template revision, layer limits and entitlement at commit
- `Forma.Clothing.Unequip` — Remove one wearable layer and validate required coverage and underlying compatibility before publishing.
- `Forma.Clothing.SetLayer` — Replace a declared wearable layer on the active body
- `Forma.Clothing.SaveOutfit` — Validate and persist one private named preset under its expected preset revision
- `Forma.Clothing.ApplyOutfit` — Compare active appearance revision then revalidate body, all layers, designs and entitlements
- `Forma.Clothing.DeleteOutfit` — Delete exactly one private preset by revision
- `Forma.Clothing.HideSlot` — Temporarily hide a clothing slot visually without removing equipped item ownership.
- `Forma.Clothing.RestoreSlot` — Restore visibility of a previously hidden clothing slot.
- `Forma.Clothing.SetMaterial` — Customize clothing material, fabric, color channels, pattern, logo, text, wear, dirt, and physics profile.
- `Forma.Clothing.PreviewOnMannequin` — Apply a complete outfit and custom designs to an in-game mannequin entity for live inspection.

## clothing.read

- `Forma.Clothing.IsCompatible` — Check skeleton, rig and slot tags against cooked metadata
- `Forma.Clothing.ValidateDesign` — Resolve a versioned template and approved decal stack
- `Forma.Clothing.GetOutfit` — Return the visible committed outfit with body, ordered layers, design recipes and appearance revision.
- `Forma.Clothing.GetTemplate` — Read the exact active template revision, allowed images, compatible bodies, slot and decal limit.
- `Forma.Clothing.ListCatalog` — Discover clothing categories, slots, variants, and layer metadata compatible with a body profile.
- `Forma.Clothing.SerializeOutfit` — Serialize a validated outfit structure into a canonical portable JSON representation.

## commands

- `Forma.Commands.Register` — Register a command owned by this resource
- `Forma.Commands.Unregister` — Remove an owned command
- `Forma.Commands.Execute` — Invoke a command through normal validation and permissions
- `Forma.Commands.Suggest` — Return at most twenty authorized matching paths in byte order without invoking handlers.

## components.add

- `Forma.Components.Add` — Validate a registered component against parent policy and reserve its entire budget before attaching
- `Forma.Components.Remove` — Remove one owned dynamic component after detaching dependents in reverse order
- `Forma.Components.Update` — Compare revision, require original kind and atomically replace its full typed configuration or toggle activation
- `Forma.Components.SetEnabled` — Enable or disable a dynamic component with revision validation.
- `Forma.Components.Reset` — Reset a dynamic component to its registered default configuration.

## components.read

- `Forma.Components.List` — Return only this resource’s dynamic components in creation order with detached configurations and live owner handles.
- `Forma.Components.Get` — Read an owned component configuration, activation state and revision without exposing the underlying engine object.
- `Forma.Components.Serialize` — Serialize approved portable state of a dynamic component.
- `Forma.Components.GetRules` — Inspect coexistence rules, required dependencies, and allowed parent traits for a component kind.

## config.read

- `Forma.Config.Get` — Read a dotted path from the immutable startup snapshot
- `Forma.Config.Has` — Test visible snapshot membership
- `Forma.Config.List` — List visible configuration keys in byte order for the calling resource and role.
- `Forma.Config.OnReload` — Observe dynamic operator configuration reloads affecting visible resource keys.

## connections.admit

- `Forma.Connections.IsAllowed` — Ask destination policy for a whitelist decision
- `Forma.Connections.Request` — Poll or create an admission ticket for this session and destination
- `Forma.Connections.Decide` — Resolve a pending inbound admission once subject to mandatory host policy and capacity.
- `Forma.Connections.OnRequest` — Deliver an authenticated inbound admission request with requestId, candidate sender and destination payload
- `Forma.Connections.Defer` — Defer an incoming connection request while performing asynchronous whitelist or queue checks.
- `Forma.Connections.SetProgress` — Update the user-visible connection progress message and normalized fraction for a deferred request.
- `Forma.Connections.GetQueue` — Inspect a queued player's position, total queue length, and estimated wait time.
- `Forma.Connections.SetWhitelist` — Enable or disable strict operator whitelist enforcement during admission.

## controls.limit

- `Forma.Controls.Restrict` — Union restrictions on gameplay actions only

## cursor.control

- `Forma.Cursor.SetVisible` — Set pointer visibility while this resource owns modal focus

## damage.apply

- `Forma.Damage.Apply` — Apply one finite nonnegative gameplay hit after modifiers
- `Forma.Damage.Resolve` — Require health.control as well

## damage.read

- `Forma.Damage.OnHit` — Observe validated damage amounts and native source attribution before gameplay health policy.
- `Forma.Health.GetDamageHistory` — Read recent validated damage attribution entries recorded on an entity.

## database.execute

- `Forma.Database.Execute` — Bind named values to an operator-approved prepared transaction
- `Forma.Database.Query` — Execute a server-side parameterized database query with named parameter bindings and bounded row count.
- `Forma.Database.Transaction` — Execute up to 32 parameterized server database statements inside a single atomic transaction.

## debug.trace

- `Forma.Debug.Trace` — Append a copied value to the development trace ring
- `Forma.Debug.GetMetrics` — Inspect CPU tick microseconds, memory usage, and active handles/timers/subscriptions for the calling resource.
- `Forma.Debug.InspectEntity` — Read diagnostic entity snapshot including attached component kinds, tags, and network ID when Developer Mode permits.
- `Forma.Debug.Profile` — Record a bounded developer profiling sample visible to authorized Developer Mode diagnostics.

## drawing.submit

- `Forma.Drawing.Submit` — Retain up to 128 ordered draw commands for 1 to 10000 ms

## effects.play

- `Forma.Effects.Play` — Start a local approved particle effect until natural end or unsubscribe.
- `Forma.Effects.Attach` — Attach local particles to a permitted socket until unsubscribe or stream exit.
- `Forma.Effects.SetParameter` — Update a scalar Niagara particle parameter on an active spawned effect.
- `Forma.Effects.Stop` — Stop and release an active particle or Niagara effect immediately.
- `Forma.Effects.SpawnDecal` — Project a bounded decal material onto world geometry with automatic lifetime cleanup.
- `Forma.Effects.RemoveDecal` — Remove an active projected decal handle.

## entities.control

- `Forma.Entities.RequestControl` — Lease transform input for 1–10000 ms subject to the owner allowlist
- `Forma.Entities.ReleaseControl` — Voluntarily release an active bounded control lease on an entity.
- `Forma.Entities.TransferOwnership` — Transfer network control ownership of a replicated entity to an authorized player.

## entities.create

- `Forma.Entities.Create` — Spawn an approved loaded prefab at a clear pose
- `Forma.Entities.CreatePersistent` — Bind one spawn to a unique owner and save scoped key
- `Forma.Entities.RegisterDefinition` — Register a named entity definition binding a cooked asset, default tags, and simulation policy.
- `Forma.Entities.CreateAsync` — Asynchronously load and spawn an authoritative entity, returning a cancellable task handle.
- `Forma.Entities.CreateBatch` — Spawn up to 64 authoritative entities in one bounded batch.
- `Forma.Entities.Clone` — Clone a supported entity with its approved properties at a new world transform.

## entities.destroy

- `Forma.Entities.Destroy` — Remove an owned entity and detach children preserving world pose

## entities.edit

- `Forma.Tags.Add` — Add a registered gameplay label until the last lease ends
- `Forma.Tags.Remove` — Remove an existing tag from an owned or authorized entity.
- `Forma.Entities.SetTransform` — Move an owned root with collision sweep
- `Forma.Entities.Configure` — Atomically replace visibility, collision and public portable metadata of an owned prop
- `Forma.Entities.SetMetadata` — Replace only public portable metadata up to 4096 bytes under entity revision comparison
- `Forma.Entities.MoveSmooth` — Smoothly interpolate an entity transform over durationMs using the selected easing curve.
- `Forma.Entities.Teleport` — Teleport an entity with explicit ground alignment, surface alignment, and velocity preservation rules.
- `Forma.Entities.SetRenderProperties` — Update closed entity visibility, opacity, collision, gravity, freeze, damageability, shadow, LOD, and draw distance properties.

## entities.local

- `Forma.Entities.CreateLocal` — Create a local noncolliding decoration
- `Forma.Entities.ReleaseLocal` — Remove only a local decoration owned by this resource
- `Forma.Entities.GetLocal` — Copy the pose and visibility of an owned local visual without allocating a replicated ID.
- `Forma.Entities.SetLocal` — Move or hide an owned local visual within the loaded world

## entities.read

- `Forma.Tags.Get` — List visible registered tags without duplicates in lexical order.
- `Forma.Tags.Has` — Check whether an entity currently carries the specified tag.
- `Forma.Attachments.GetParent` — Return the visible parent ID, bone or socket and relative pose
- `Forma.Attachments.GetChildren` — List entity IDs directly attached as children of the given parent entity.
- `Forma.Attachments.GetSockets` — Enumerate named attachment sockets and bones exposed by an entity's mesh.
- `Forma.Attachments.GetSocketTransform` — Read the world or local transform of a named socket or bone on an entity.
- `Forma.Replication.GetAuthority` — Read the visible simulation owner and control lease epoch
- `Forma.Entities.Find` — Resolve a visible ID for this map epoch
- `Forma.Entities.GetInfo` — Read owner package, asset and current world transform in one snapshot.
- `Forma.Entities.Query` — Search loaded visible entity origins within 1 to 100 metres
- `Forma.Entities.ResolvePersistent` — Look up an active owned persistent instance within the current save and map
- `Forma.Entities.Exists` — Return false for hidden, removed or nonresident IDs using the same visibility rules as Find
- `Forma.Entities.GetNetworkId` — Read the authoritative multiplayer network identifier assigned to a replicated entity.
- `Forma.Entities.FindByNetworkId` — Resolve a visible replicated entity handle by its multiplayer network identifier.
- `Forma.Entities.FindByTag` — Query visible entities carrying an exact tag up to the bounded limit.
- `Forma.Entities.FindByDefinition` — Query visible entities spawned from a registered definition identifier.
- `Forma.Entities.FindClosest` — Find the nearest visible entity matching a tag within search radius in metres.
- `Forma.Entities.FindInZone` — Query visible entities currently inside a registered named zone.
- `Forma.Entities.GetBounds` — Read world bounding box, pivot point, and orthonormal forward/right/up basis vectors.

## environment.control

- `Forma.Weather.Transition` — Blend normalized rain, snow and fog with a cooked weather profile and wind in m/s
- `Forma.Weather.SetPreset` — Apply a named weather preset and toggle dynamic weather progression.
- `Forma.Weather.RegisterZone` — Register a localized weather volume with priority over global weather.
- `Forma.Weather.TriggerLightning` — Trigger a synchronized lightning flash and thunder audio cue near position.
- `Forma.Lighting.Apply` — Lease ambient and sun controls within authored limits
- `Forma.Lighting.CreateLight` — Create a bounded point, spot, or area light with color, intensity, radius, temperature, and shadow settings.
- `Forma.Lighting.UpdateLight` — Update intensity, color, radius, temperature, or pose of a dynamic light handle.
- `Forma.Lighting.DestroyLight` — Destroy a caller-owned dynamic light handle.
- `Forma.World.SetGravity` — Lease a finite instance gravity vector in metres per second squared and update prediction settings in one tick.
- `Forma.World.SetClock` — Set the starting hour in [0,24) and simulated seconds per day
- `Forma.Environment.Set` — Set solar hour in [0,24) and a registered map weather preset together for this instance.
- `Forma.Environment.SetSurface` — Lease an authored physical and visual surface pair on a mutable slot
- `Forma.Environment.SetCalendar` — Configure world date, calendar time, time speed scale, and freeze state.
- `Forma.Environment.SetSky` — Configure cloud coverage, atmospheric density, visibility range, and sky tint.

## events.emit

- `Forma.Events.Emit` — Dispatch synchronously within this resource and role

## events.publish

- `Forma.Events.Publish` — Queue copied notifications for authorized direct dependents in this role

## events.receive

- `Forma.Events.Subscribe` — Subscribe to explicit publication by a running direct dependency

## events.subscribe

- `Forma.Events.On` — Listen in registration order
- `Forma.Events.Once` — Consume the listener before first invocation
- `Forma.Events.Off` — Remove an owned event listener immediately

## experience.read

- `Forma.Experience.GetInfo` — Read immutable launch identity and visible direct root IDs without filesystem paths.

## exports.call

- `Forma.Exports.Call` — Resolve a running direct dependency and relay its validated result by value
- `Forma.Exports.Has` — Return false for missing, invisible or stopped providers
- `Forma.Exports.Request` — Queue an asynchronous dependency request for next tick
- `Forma.Exports.List` — Discover registered synchronous and asynchronous exports on a running direct dependency.
- `Forma.Exports.CheckCompatibility` — Check whether a direct dependency's versioned export satisfies a SemVer range.

## exports.register

- `Forma.Exports.Register` — Publish a synchronous handler to declared dependents
- `Forma.Exports.Unregister` — Withdraw this provider's name before the next lookup
- `Forma.Exports.RegisterAsync` — Register one deferred responder sharing the provider name registry
- `Forma.Exports.RegisterVersioned` — Register a SemVer-versioned synchronous cross-resource export.

## features.provide

- `Forma.Features.Register` — Offer a controller for the selected slot during startup

## features.read

- `Forma.Features.Get` — Inspect the selected implementation and interface version of a role-visible replacement slot.
- `Forma.Features.List` — List installed slots visible to this role in byte order, including disabled slots and the current provider generation.

## files.read

- `Forma.Files.Read` — Read bounded UTF-8 text below private data storage for the current role.
- `Forma.Files.List` — Return at most 256 visible private file names matching a relative prefix in byte order
- `Forma.Files.Exists` — Check whether a relative path exists inside the resource's private or packaged file scope.
- `Forma.Files.ReadPackaged` — Read an immutable UTF-8 file bundled inside the calling resource archive.
- `Forma.Files.ReadBinary` — Read a bounded base64-encoded binary payload from the resource-private data partition.
- `Forma.Files.DecodeToml` — Decode a bounded UTF-8 TOML document into a portable Lua table.
- `Forma.Files.GetQuota` — Inspect byte usage, file count, and configured quota for this resource's private storage.

## files.write

- `Forma.Files.Write` — Atomically replace private text via a same-directory temporary file
- `Forma.Files.Delete` — Remove one owned private data file under the same no-follow rules as Write
- `Forma.Files.WriteBinary` — Atomically write a bounded base64-encoded binary file into the resource-private data partition.

## game.control

- `Forma.Game.SetPhase` — Compare phase revision and advance one allowed edge of the selected game profile

## game.read

- `Forma.Game.GetState` — Read the last committed experience phase and revision for this instance.

## health.control

- `Forma.Damage.Resolve` — Require health.control as well
- `Forma.Health.Set` — Replace health within inclusive bounds
- `Forma.Health.Recover` — Restore positive health up to maximum and lift downed state
- `Forma.Health.Change` — Atomically apply a signed component-unit delta, clamp to limits and emit one changed event on actual change
- `Forma.Health.SetMaximum` — Set the maximum health ceiling for an entity and clamp current health if required.
- `Forma.Health.SetRegeneration` — Configure passive health regeneration rate and post-damage delay.
- `Forma.Health.SetResistance` — Set a damage multiplier or resistance for a damage kind and optional body region.
- `Forma.Health.SetImmunity` — Grant or revoke temporary damage immunity on an entity.
- `Forma.Health.Incapacitate` — Transition a living entity into the downed/incapacitated life state.
- `Forma.Health.Revive` — Revive an incapacitated entity back to the alive state with the specified health.

## health.read

- `Forma.Health.Get` — Read latest replicated health in points from zero to one hundred.
- `Forma.Health.GetState` — Read normalized life phase and numeric limits for a registered vitality component.

## hooks.after

- `Forma.Hooks.After` — Observe immutable committed data once after successful validation

## hooks.before

- `Forma.Hooks.Before` — Attach a pure validator returning a bounded patch or permitted veto before native commit.

## hooks.remove

- `Forma.Hooks.Remove` — Tombstone an owned before, after or replacement registration

## hooks.replace

- `Forma.Hooks.Replace` — Install the single selected pure replacement planner

## http.request

- `Forma.HTTP.Request` — POST a JSON value to a configured HTTPS endpoint
- `Forma.HTTP.Send` — Send a typed server-side HTTP GET/POST/PUT/PATCH/DELETE request to an operator-allowlisted destination with headers, query params, retry policy, and size limits.
- `Forma.HTTP.SendWebhook` — Deliver a signed structured webhook payload to an operator-approved webhook endpoint.

## hud.control

- `Forma.HUD.SetVisible` — Request visibility of the local gameplay overlay
- `Forma.HUD.SetElementVisible` — Show or hide an individual default HUD element such as minimap, health, ammo, or crosshair.
- `Forma.HUD.RegisterElement` — Register a custom anchored HUD container with safe-area, layer, scaling, and opacity rules.
- `Forma.HUD.UpdateElement` — Animate or update anchor, offset, scale, layer, visibility, or opacity of a custom HUD element.

## identity.read

- `Forma.Identity.Resolve` — Resolve a connected participant to a publisher-scoped opaque account ID without personal profile data.

## ik.control

- `Forma.IK.SetTarget` — Set a world-space goal on one exposed rig chain with weight in [0,1]
- `Forma.IK.ClearTarget` — Clear an active procedural IK target for a specific skeleton chain.
- `Forma.IK.SetHeadTracking` — Configure procedural head and gaze tracking toward a world target with angular clamping.
- `Forma.IK.SetPoseLayer` — Apply a procedural pose blend layer on a compatible rig.
- `Forma.IK.ResetPose` — Reset all active procedural IK targets, head tracking, and pose layers owned by the caller.

## input.bind

- `Forma.Input.Register` — Register a resource action with keyboard and controller defaults
- `Forma.Input.Rebind` — Save both device mappings for this local profile after checking reserved shortcuts.
- `Forma.Input.PushContext` — Push an exclusive context of owned action names below system UI
- `Forma.Input.Get` — Read an owned action after remapping, including context suppression and the last normalized sample.
- `Forma.Input.Unregister` — Unregister a previously registered input action owned by this resource.
- `Forma.Input.RegisterContext` — Register a named input mapping context with explicit priority and consumption policy.
- `Forma.Input.ActivateContext` — Activate a registered input mapping context while preserving OS and safety bindings.
- `Forma.Input.DeactivateContext` — Deactivate a previously activated input mapping context.
- `Forma.Input.ResetBinding` — Restore an input action to its declared default keyboard and gamepad binding.
- `Forma.Input.GetGlyph` — Read the localized display label and device-specific glyph asset for an action's active binding.
- `Forma.Input.GetActiveDevice` — Query the player's currently active input device class.
- `Forma.Input.SetVibration` — Trigger comfort-capped controller rumble within user haptic accessibility settings.
- `Forma.Input.Consume` — Consume the current frame's input action so lower-priority contexts do not receive it.
- `Forma.Input.GetAxis` — Read normalized 2D analog stick, mouse delta, or trigger axis values and magnitude.

## instances.control

- `Forma.Instances.Move` — Move an admitted player to a free default spawn and reset old replication visibility atomically.
- `Forma.Instances.Get` — Read the owned isolated instance, authorized occupants and capacity before admitting players.
- `Forma.Instances.Destroy` — Retire an empty owned instance after pending movement drains
- `Forma.Instances.List` — List all active server routing instances and their current maps and memberships.
- `Forma.Instances.RemovePlayer` — Return a player from a custom routing instance back to the server's default instance.
- `Forma.Instances.AssignEntity` — Assign a replicated entity to a specific server routing instance.
- `Forma.Instances.Configure` — Configure instance visibility, population, local weather, clock, and entry permission.
- `Forma.Instances.GetOccupancy` — Read live player count, entity count, and capacity of a routing instance.

## instances.create

- `Forma.Instances.Create` — Allocate an isolated simulation of a preloaded map with no initial members.

## interactions.focus

- `Forma.Interactions.GetFocus` — Snapshot the local targeting revision and sorted public actions
- `Forma.Interactions.OnFocus` — Deliver one initial snapshot next tick and subsequent target, eligibility, selection or hold changes

## interactions.read

- `Forma.Interactions.GetSlots` — Return visible slot occupancy and hold progress from the last simulation tick
- `Forma.Interactions.GetOccupancy` — Inspect current Smart Object slot capacity, reservations, and active occupants.

## interactions.register

- `Forma.Interactions.Register` — Offer a named action within a positive radius in metres
- `Forma.Interactions.SetAvailable` — Toggle prompts for this registration
- `Forma.Interactions.Complete` — Finish an active player reservation and deliver complete after final proximity validation.
- `Forma.Interactions.Cancel` — Release a player's active slot and notify the owner with cancel once.
- `Forma.Interactions.Unregister` — Withdraw the prompt and cancel all active reservations before releasing the registration.
- `Forma.Interactions.RegisterProfile` — Attach an authored action to a compatible model
- `Forma.Interactions.Reserve` — Reserve one free slot for the active authenticated participant after reach and visibility tests
- `Forma.Interactions.Synchronize` — Commit all reserved actors and props at a common native tick after final reach, skeleton and clip checks
- `Forma.Interactions.Release` — Release an owned uncommitted slot immediately
- `Forma.Interactions.RegisterGroup` — Register a multi-option interaction group with priority, LOS, permission, and state conditions.
- `Forma.Interactions.RegisterWorld` — Register a world-space coordinate interaction not tied to a single dynamic entity.
- `Forma.Interactions.RegisterZone` — Register an interaction available whenever an eligible player stands inside a named zone.
- `Forma.Interactions.RegisterByModel` — Bind a creator-defined interaction across all instances of an approved model asset without C++.
- `Forma.Interactions.RegisterByTag` — Bind an interaction definition to all entities carrying an exact tag.
- `Forma.Interactions.UpdateOptions` — Dynamically update an active interaction's label, icon, hold duration, radius, or slot count.
- `Forma.Interactions.SetAlignment` — Configure character entry and exit alignment transforms for a Smart Object interaction.

## interactions.use

- `Forma.Interactions.Use` — Submit one press, release or cancellation through native input

## interiors.control

- `Forma.Interiors.Enter` — Reserve and stream an authorized interior then move through its semantic entrance
- `Forma.Interiors.Configure` — Enable, disable, or select an approved variant for an authored interior.

## json.decode

- `Forma.JSON.Decode` — Parse one JSON value with duplicate-key rejection and portable value limits.

## json.encode

- `Forma.JSON.Encode` — Encode a transferable value as compact UTF-8 JSON with sorted object keys.

## localization.read

- `Forma.Localization.Get` — Look up a resource string in active locale then English

## log

- `Forma.Log.Info` — Write a resource-scoped info message
- `Forma.Log.Warn` — Write a resource-scoped warn message
- `Forma.Log.Error` — Write a resource-scoped error message
- `Forma.Log.Write` — Write an info record with copied object fields

## map.markers

- `Forma.MapUI.Pin` — Place a private map marker inside the current map bounds until removed or the map changes.
- `Forma.MapUI.Route` — Draw one ordered route of two to 128 visible map points with a waypoint at the last point
- `Forma.MapUI.ConfigureMinimap` — Configure minimap visibility, zoom level, rotation mode, and optional custom map overlay.
- `Forma.MapUI.RemovePin` — Remove a previously created custom map marker pin.
- `Forma.MapUI.SetWaypoint` — Set the player's active navigation destination waypoint.
- `Forma.MapUI.ClearRoute` — Clear the active caller-owned GPS route and waypoint overlay.

## maps.read

- `Forma.Maps.GetInfo` — Read title, tags and revision from an installed map catalog entry.
- `Forma.Maps.Find` — Return all matching loaded anchors ordered by stable anchor ID
- `Forma.Maps.Check` — Return unsatisfied semantic requirements in input order from catalog metadata including unloaded cells
- `Forma.Maps.List` — List compatible installed maps visible to the experience by ID without activating them.
- `Forma.Maps.Register` — Register a map descriptor and default spawn semantic in the active experience catalog.
- `Forma.Maps.GetNamedLocations` — List authored named locations, interiors, and teleport destinations for a map.
- `Forma.Maps.GetRoads` — Read road and path centerline segments exported with the map catalog.

## markers.create

- `Forma.Markers.Create` — Show a local world pin with a plain text caption until unsubscribed or map exit.

## materials.edit

- `Forma.Materials.SetColor` — Override an exposed tint on this client until stream exit or cleanup
- `Forma.Materials.SetTexture` — Pin an approved texture on a declared dynamic material parameter until release
- `Forma.Materials.SetScalar` — Set a scalar parameter on an approved dynamic material instance slot.
- `Forma.Materials.SetVector` — Set a 4-component vector parameter on an approved dynamic material instance slot.
- `Forma.Materials.Replace` — Replace a mesh slot's material with an approved catalog material asset.
- `Forma.Materials.Restore` — Restore a mesh slot's original cooked material and release dynamic overrides.

## math.read

- `Forma.Math.Distance` — Compute Euclidean distance between two finite world points in metres.
- `Forma.Math.Normalize` — Return the unit direction
- `Forma.Math.Convert` — Map a point into world or inverse local space
- `Forma.Math.Interpolate` — Interpolate position and scale linearly, rotation by shortest arc slerp
- `Forma.Math.Direction` — Rotate the forward unit vector by a world rotation without applying translation or scale.
- `Forma.Math.Lerp` — Interpolate between two finite numbers using a named easing curve.
- `Forma.Math.Slerp` — Spherically interpolate between two unit quaternions along the shortest arc.
- `Forma.Math.LookAt` — Compute a world rotator facing from origin toward target with a reference up vector.
- `Forma.Math.ToQuaternion` — Convert a pitch/yaw/roll degree rotator to a unit quaternion.
- `Forma.Math.ToRotator` — Convert a unit quaternion to a pitch/yaw/roll degree rotator.
- `Forma.Math.ComposeTransform` — Compose a parent transform with a local child transform in right-handed Z-up metres.
- `Forma.Math.InvertTransform` — Invert a non-degenerate transform with nonzero scale components.
- `Forma.Math.Project` — Project a 3D vector onto a nonzero direction vector.
- `Forma.Math.Reflect` — Reflect an incident 3D vector across a unit surface normal.
- `Forma.Math.RayIntersectPlane` — Compute forward intersection of a ray with an infinite plane.
- `Forma.Math.RayIntersectSphere` — Compute nearest forward intersection of a ray with a bounding sphere.
- `Forma.Math.BoundsIntersect` — Test whether two axis-aligned bounding boxes overlap.
- `Forma.Math.EvaluateCurve` — Evaluate a keyframed numeric curve at the given time parameter.
- `Forma.Math.EvaluateGradient` — Evaluate a normalized color gradient at position in [0, 1].
- `Forma.Math.SeededRandom` — Generate a deterministic pseudorandom sample and next seed from an integer seed and stream.

## media.play

- `Forma.Media.Play` — Render an approved packaged stream to exactly one owned view or world surface with user playback controls
- `Forma.Media.Control` — Pause, resume, seek, adjust volume, or toggle looping on an active approved media playback task.
- `Forma.Media.GetState` — Snapshot current position, duration, pause state, and gain of an active media playback task.
- `Forma.Media.SetSubtitles` — Select or disable a packaged subtitle track for an active media playback task.
- `Forma.Media.Sync` — Broadcast an authoritative playback timestamp for synchronized local media on a world display surface.

## movement.control

- `Forma.Movement.SetMode` — Set the authoritative movement constraint
- `Forma.Movement.Modify` — Acquire one authoritative speed multiplier from 0.1 to 2 until unsubscribe or pawn loss
- `Forma.Movement.ApplyProfile` — Install exclusive validated locomotion tuning at the next prediction boundary
- `Forma.Movement.SetVelocity` — Set a finite metres-per-second target inside the active movement envelope
- `Forma.Movement.Traverse` — Start one authored climb, mantle, slide or vault after reach and sweep checks
- `Forma.Movement.RegisterProfile` — Register a named reusable locomotion profile validated against cooked safety envelopes.
- `Forma.Movement.ResetProfile` — Restore the pawn's default movement profile and clear caller-owned overrides.
- `Forma.Movement.AddModifier` — Apply a stackable movement modifier with priority and optional expiry.
- `Forma.Movement.RemoveModifier` — Remove an active stackable movement modifier and recompute effective speeds.
- `Forma.Movement.AddImpulse` — Apply an authoritative instantaneous velocity impulse to a pawn's locomotion controller.
- `Forma.Movement.SetRootMotion` — Configure root motion handling policy on an authoritative pawn.
- `Forma.Movement.RegisterController` — Register a supported custom native movement controller definition with prediction capabilities.

## movement.read

- `Forma.Movement.GetProfile` — Copy effective movement tuning and registered mode from a compatible controller.
- `Forma.Movement.GetState` — Snapshot effective mode, supported transitions, velocity and authoritative prediction epoch from a visible pawn.

## native.observe

- `Forma.NativeEvents.Subscribe` — Subscribe to a registry-defined native post-commit notification

## navigation.read

- `Forma.Navigation.RequestPath` — Compute a walkable path on loaded navigation data
- `Forma.Navigation.Project` — Find the nearest traversable point in the radius on a loaded navigation layer for this agent shape.
- `Forma.Navigation.FindPath` — Find a path using a cooked agent profile and clearance radius excluding declared surface IDs
- `Forma.Navigation.ValidatePath` — Validate whether an ordered sequence of waypoints remains navigable for the agent profile.
- `Forma.Navigation.FindReachable` — Find a reachable navmesh position within radius metres of origin.
- `Forma.Navigation.AddDynamicLink` — Register a temporary runtime navigation link connecting two navmesh positions.

## network.client

- `Forma.Network.Send` — Enqueue a one-way message to the current authority
- `Forma.Network.Request` — Send to the paired server resource
- `Forma.Network.SendUnreliable` — Send an unreliable schema-validated client-to-server message for high-frequency telemetry.

## network.receive

- `Forma.Network.On` — Register one destination handler for a declared incoming route
- `Forma.Network.GetStats` — Read non-sensitive network throughput, RTT, and dropped message telemetry for the local link.

## network.server

- `Forma.Network.SendTo` — Queue a validated message for one authenticated session in the caller's instance.
- `Forma.Network.Broadcast` — Enqueue to a snapshot of all instance participants
- `Forma.Network.SendToGroup` — Send a reliable server message to all players currently assigned to a named group.
- `Forma.Network.SendToInstance` — Send a reliable server message to all players currently in the specified instance.
- `Forma.Network.SendToProximity` — Send a reliable server message to all relevant players within radius metres of center.
- `Forma.Network.RequestClient` — Send a correlated request from server to a single authenticated client with timeout and cancellation.

## notifications.show

- `Forma.Notifications.Show` — Queue a plain text toast for the requested duration without taking focus.

## permissions.check

- `Forma.Permissions.Has` — Evaluate gameplay permission for the current actor or an authorized subject
- `Forma.Permissions.HasRole` — Check whether the subject player holds an operator-assigned named administrative or gameplay role.

## physics.control

- `Forma.Physics.ApplyForce` — Accumulate a world-space force at an owned dynamic body's centre for the next physics step.
- `Forma.Physics.Configure` — Lease mass in kg, nonnegative damping and a registered collision profile within prefab limits.
- `Forma.Physics.ApplyImpulse` — Queue one bounded world impulse in newton seconds at a world point or centre of mass at the next physics step.
- `Forma.Physics.ApplyTorque` — Apply a bounded world torque in newton metres over one physics step
- `Forma.Physics.SetVelocity` — Set linear velocity in m/s on a simulated physics body.
- `Forma.Physics.SetAngularVelocity` — Set angular velocity in deg/s on a simulated physics body.
- `Forma.Physics.SetSleeping` — Wake or put to sleep a simulated physics body.
- `Forma.Physics.SetCollisionFilter` — Assign collision group, channel mask, and contact event policy on an entity.
- `Forma.Physics.CreateConstraint` — Create a fixed, hinge, spring, slider, ballJoint, or cable physics constraint between two bodies.
- `Forma.Physics.ReleaseConstraint` — Release and destroy an active physics constraint handle.
- `Forma.Physics.ApplyForceAt` — Apply a world force in newtons at a world point in metres for one physics step

## physics.read

- `Forma.Physics.Raycast` — Return the nearest blocking hit along the closed world segment against loaded collision.
- `Forma.Physics.Overlap` — Return unique loaded colliders intersecting the box in ID order.
- `Forma.Physics.Sweep` — Sweep a ray, sphere, box or capsule
- `Forma.Physics.GetState` — Read a body snapshot at the last completed physics tick
- `Forma.Physics.RaycastMulti` — Perform an ordered multi-hit line trace returning surface materials and blocking flags.
- `Forma.Physics.GroundCheck` — Probe downward from position to detect ground elevation, normal, and physical surface material.

## player.control

- `Forma.Player.RequestTeleport` — Move the authoritative pawn only to a loaded collision-free pose in this instance
- `Forma.Player.SetFrozen` — Freeze or unfreeze authoritative pawn movement for a player while keeping system safety menus reachable.
- `Forma.Player.SetTeam` — Assign a player to a named gameplay team.
- `Forma.Player.SetGroup` — Assign a player to a named gameplay group or squad.
- `Forma.Player.SetSpawn` — Set the preferred semantic spawn location tag for a player's next spawn or respawn.

## player.possess

- `Forma.Player.Possess` — Transfer control at a simulation boundary after checking driver lease, controller compatibility and vacant possession
- `Forma.Player.Spectate` — Grant an audience-checked spectator view without control
- `Forma.Player.Unpossess` — Compare control epoch and release possession into the safe spectator lobby without destroying the pawn
- `Forma.Player.StopSpectating` — Disable spectator mode and return the player to unpossessed or prior control state.
- `Forma.Player.TransferPossession` — Atomically move a pawn from its current player to an unpossessed player in the same instance

## player.read

- `Forma.Controls.Get` — Read the visible pawn and control generation
- `Forma.Player.GetLocal` — Resolve the primary local participant after login
- `Forma.Player.GetInfo` — Snapshot identity and current pawn pose
- `Forma.Player.GetPawn` — Resolve the currently possessed entity without assuming a humanoid rig
- `Forma.Player.GetId` — Resolve a visible authenticated participant token to its opaque player ID before selection and while unpossessed
- `Forma.Player.GetConnection` — Inspect non-sensitive connection state, latency in ms, and connection duration.
- `Forma.Player.GetContext` — Snapshot current character, controlled entity, vehicle, seat, world, instance, team, and group.
- `Forma.Players.List` — List connected IDs in join order for this instance
- `Forma.Players.Find` — Resolve an online visible participant within this instance
- `Forma.Players.Count` — Count players currently visible in the active session or instance.
- `Forma.Players.FindNearby` — Find connected players within radius metres of a world position.
- `Forma.Players.FindBySession` — Resolve a connected player handle from their ephemeral session identifier.

## previews.create

- `Forma.Previews.Create` — Render a prop or mannequin in an isolated viewport
- `Forma.Previews.Apply` — Apply a composed texture to one visible material slot of this preview only.
- `Forma.Previews.ShowDesign` — Validate against preview rig and render the portable design in isolation

## prompts.show

- `Forma.Prompts.Show` — Attach a cosmetic contextual prompt with normalized progress until release or loss of the target
- `Forma.Prompts.Update` — Replace a live owned prompt in place after checking the target is still visible

## ragdoll.control

- `Forma.Ragdoll.Activate` — Enter replicated physical pose with a bounded initial impulse in newton seconds
- `Forma.Ragdoll.Recover` — Sweep the recovery capsule and start a rig-compatible get-up

## replication.control

- `Forma.Replication.SetVisible` — Replace visibility allowlist for an owned entity
- `Forma.Replication.GetAudience` — List current eligible peers for an owned entity after instance, interest and visibility filtering, with audience revision.
- `Forma.Replication.SetPolicy` — Configure relevancy distance, replication frequency Hz, and dormancy mode for a replicated entity.
- `Forma.Replication.SetDormancy` — Set explicit network dormancy state on a static or sleeping replicated entity.

## resources

- `Forma.Resources.GetCurrent` — Read current resource metadata
- `Forma.Resources.GetState` — Read lifecycle state or nil for an unknown ID
- `Forma.Resources.IsRunning` — Test whether the resource is running
- `Forma.Resources.OnStart` — Register a start callback
- `Forma.Resources.OnStop` — Register a stop callback
- `Forma.Resources.GetDependencies` — List direct locked IDs in byte order including graph-only bundles.
- `Forma.Resources.GetInfo` — Return public version and state of self or a locked direct dependency
- `Forma.Resources.OnDependency` — Observe current and subsequent dependency states
- `Forma.Resources.GetDependents` — List visible direct dependent resource IDs currently referencing this resource.
- `Forma.Resources.GetMetadata` — Inspect public manifest version, state, direct dependencies, optional dependencies, and granted capabilities.
- `Forma.Resources.GetOwnedObjects` — Inspect live counts of handles, timers, subscriptions, hooks, entities, and UI views owned by the caller.

## runtime.read

- `Forma.Runtime.GetInfo` — Return host mode, effective role, runtime version and installed feature versions
- `Forma.Runtime.HasCapability` — Check the effective grant in this state
- `Forma.Runtime.OnReadiness` — Subscribe atomically and queue an initial snapshot then ordered readiness edges

## screen.read

- `Forma.Screen.GetSize` — Return drawable viewport width and height in physical pixels.
- `Forma.Screen.Project` — Project a world point into top-left pixel coordinates
- `Forma.Screen.GetMetrics` — Read physical viewport size and positive device scale together
- `Forma.Screen.Deproject` — Convert a 2D viewport pixel coordinate into a world-space origin and unit direction ray.
- `Forma.Screen.Fade` — Animate a full-screen color fade transition within comfort limits.
- `Forma.Screen.SetPostProcess` — Apply bounded color grading and post-processing overrides respecting accessibility limits.

## secrets.read

- `Forma.Secrets.Get` — Resolve an operator vault binding to a non-readable endpoint-scoped credential token.

## server.admin

- `Forma.Resources.Restart` — Request an authorized server-side stop and clean restart of a managed resource.
- `Forma.Resources.Reload` — Reload a managed resource and notify dependents through lifecycle callbacks.
- `Forma.Server.SetConfig` — Update authorized server metadata, capacity ceiling, tags, or maintenance state.
- `Forma.Server.Announce` — Broadcast an authoritative administrative announcement to all connected players.
- `Forma.Server.Kick` — Disconnect an online player with an audited moderation reason.
- `Forma.Server.Ban` — Record an authorized timed or permanent server ban and disconnect the player.
- `Forma.Server.Unban` — Lift an active server ban and append an audit entry.
- `Forma.Server.GetModerationRecords` — Inspect server-side moderation records for a player ID.
- `Forma.Server.SetMaintenance` — Toggle server maintenance mode, blocking new non-staff admissions.
- `Forma.Server.Shutdown` — Schedule an audited graceful server shutdown with countdown notice and durable flush.
- `Forma.Server.Audit` — Append a structured entry to the server's immutable operator audit log.

## server.read

- `Forma.Server.GetInfo` — Read the public server descriptor and connected count without transport addresses.
- `Forma.Server.OnConnection` — Observe admitted joins and final disconnects in authority order with stable IDs.
- `Forma.Server.GetConfig` — Read non-secret server configuration, capacity, tags, region, and maintenance flag.

## session.join

- `Forma.Session.Join` — Request a user-confirmed host-managed join by listed ID
- `Forma.Session.Leave` — Ask the native menu to confirm leaving the active session and return to the local lobby

## session.read

- `Forma.Session.Get` — Snapshot the current session identity, host mode and active flag.
- `Forma.Session.OnChange` — Observe activation and deactivation transitions after subscribing

## session.search

- `Forma.Session.Search` — Return up to 32 operator-listed compatible lobbies sorted by measured ping then public ID

## settings.private

- `Forma.Settings.Get` — Read a private per-user resource preference and revision without enumerating other preferences.
- `Forma.Settings.Set` — Compare revision and atomically replace one private JSON preference up to 4096 bytes
- `Forma.Settings.Delete` — Forget an owned preference only at the matching live revision

## spawns.read

- `Forma.Spawns.Find` — Filter matching loaded spawn anchors to unoccupied pawn volumes in ID order

## state.read

- `Forma.State.Subscribe` — Receive the current value next tick if present then newer snapshots
- `Forma.State.Get` — Read the latest visible replicated value with its revision
- `Forma.State.GetScoped` — Read a replicated state value and revision from a typed scope address.
- `Forma.State.SubscribeScoped` — Observe changes and late-join snapshots for a specific scoped state key.
- `Forma.State.ListKeys` — List visible replicated state keys stored under a scope and subject identifier.

## state.write

- `Forma.State.Set` — Publish a resource key to its instance replicas with increasing server revision
- `Forma.State.Delete` — Compare revision and publish a tombstone at the next revision
- `Forma.State.SetScoped` — Set a replicated state value in any of the 9 supported scopes (global, experience, server, instance, player, character, entity, vehicle, resource).
- `Forma.State.CompareAndSet` — Conditionally update a scoped replicated state entry only if its revision matches expectedRevision.
- `Forma.State.BatchSet` — Atomically commit up to 64 revision-checked scoped replicated state entries in one delta.

## status.control

- `Forma.StatusEffects.Register` — Register a reusable status effect definition with stacking, periodic ticks, and tags.
- `Forma.StatusEffects.Apply` — Apply or stack a registered status effect on an entity.
- `Forma.StatusEffects.Remove` — Remove an active status effect from an entity.
- `Forma.StatusEffects.Refresh` — Refresh the remaining duration of an active status effect on an entity.
- `Forma.StatusEffects.SetImmunity` — Grant or remove immunity to status effects matching a tag.

## status.read

- `Forma.StatusEffects.List` — Inspect all active status effects, stack counts, and remaining durations on an entity.

## storage.backup

- `Forma.Storage.Checkpoint` — Snapshot one authorized package partition at a consistent revision under an operator backup grant

## storage.migrate

- `Forma.Storage.Migrate` — Advance the partition schema by exactly one with conditional writes under an exclusive migration lock.

## storage.read

- `Forma.Storage.Read` — Read a committed record
- `Forma.Storage.List` — Page live key names and revisions by exact scope, subject and prefix
- `Forma.Storage.GetRevision` — Read the monotonic package partition commit revision for coordinated maintenance without listing subjects.
- `Forma.Storage.Exists` — Check whether a scoped storage key currently exists without transferring its full payload.
- `Forma.Storage.BatchRead` — Read up to 64 scoped storage keys in a single bounded batch.
- `Forma.Storage.Watch` — Subscribe to revision change notifications under a storage scope and key prefix.

## storage.restore

- `Forma.Storage.Restore` — Restore a same-schema checkpoint under exclusive maintenance and host confirmation

## storage.write

- `Forma.Storage.Write` — Compare the expected revision and replace the value atomically
- `Forma.Storage.Transaction` — Commit distinct keys in this partition together if every revision matches
- `Forma.Storage.Delete` — Atomically tombstone a live key at its expected revision and return the new revision
- `Forma.Storage.BatchWrite` — Write up to 64 revision-checked scoped storage entries in one batch.
- `Forma.Storage.Increment` — Atomically add a finite numeric delta to a numeric storage key and return the updated record.
- `Forma.Storage.CompareAndSwap` — Atomically replace a storage key only when its stored revision equals write.revision.
- `Forma.Storage.SetExpiry` — Attach a time-to-live expiration in seconds to a session or temporary storage key.

## streaming.load

- `Forma.Streaming.Request` — Asynchronously pin a visible region on this role within the memory budget
- `Forma.Streaming.PreloadArea` — Preload World Partition cells covering a spherical radius around center metres.
- `Forma.Streaming.SetDataLayer` — Activate or deactivate an approved World Partition data layer.
- `Forma.Streaming.LoadSublevel` — Stream in an approved map sublevel at a validated transform.
- `Forma.Streaming.UnloadSublevel` — Unload a previously loaded sublevel after evacuating dynamic tokens.

## subscriptions.remove

- `Forma.Subscriptions.Unsubscribe` — Remove an owned subscription of any kind including input, zones and message handlers before subsequent delivery.

## tasks

- `Forma.Tasks.Cancel` — Request cancellation before commit
- `Forma.Tasks.Defer` — Post one non-yielding callback for next scheduler turn, then invalidate the subscription before invocation

## textures.create

- `Forma.Textures.Compose` — Composite one to eight loaded approved equal-size images bottom to top using source-over into a transient texture.
- `Forma.Textures.Release` — Drop one owned composition handle

## time.control

- `Forma.Time.SetScale` — Lease simulation speed from zero (pause) through four

## time.read

- `Forma.Time.Get` — Snapshot monotonic and simulation clocks since session start in milliseconds

## timers

- `Forma.Timers.SetTimeout` — Schedule one callback on the first eligible tick
- `Forma.Timers.SetInterval` — Repeat on fixed deadlines
- `Forma.Timers.Clear` — Invalidate a live owned timer and suppress later firings
- `Forma.Timers.IsActive` — Report whether this state can still receive a firing

## travel.transfer

- `Forma.Travel.Transfer` — Redeem a bound ticket and transfer the active character to a destination semantic anchor
- `Forma.Travel.Resolve` — Resolve a registry destination into a public map and compatibility revision
- `Forma.Travel.GetNetworkInfo` — Read operator network identity, current server identity, region, and connected server count.
- `Forma.Travel.ListDestinations` — Discover connected operator network destinations with live capacity, queue depth, and availability.
- `Forma.Travel.Cancel` — Cancel a pending cross-server transfer before its commit point and release the reservation.
- `Forma.Travel.GetStatus` — Inspect transfer state, destination, arrival anchor, and lease expiry timestamp.
- `Forma.Travel.RecoverTransfer` — Reconcile a failed or reconnecting cross-server transfer and restore single-writer character ownership.

## ui.create

- `Forma.UI.Confirm` — Ask a modal yes or no question
- `Forma.UI.Select` — Display ordered labels
- `Forma.UI.Progress` — Create a non-modal bar with initial fraction in [0,1].
- `Forma.UI.Update` — Replace the fraction on an owned progress bar without dismissing it.
- `Forma.UI.Destroy` — Dispose an owned layout, bar, preview or web surface
- `Forma.UI.Create` — Mount a closed native widget tree and dispatch user changes by element ID until destroyed
- `Forma.UI.Patch` — Apply an ordered set of distinct widget edits as one redraw
- `Forma.UI.GetState` — Read logical size, visibility, readiness and topmost focus of one owned surface, including a browser or preview
- `Forma.UI.Identify` — Get a private generation-scoped surface ID for matching ready, focus and closed events
- `Forma.UI.PromptText` — Display a modal text input dialog returning the submitted string or cancelled.
- `Forma.UI.PromptNumber` — Display a bounded numeric input dialog returning a finite number or cancelled.
- `Forma.UI.ShowContextMenu` — Open a contextual menu returning the selected option ID.
- `Forma.UI.ShowRadialMenu` — Open a radial wheel selection menu returning the selected option ID.
- `Forma.UI.SetLoadingScreen` — Show, update progress on, or hide a branded local loading screen.

## ui.focus

- `Forma.UI.Focus` — Push a focus context for an owned ready view

## vehicles.control

- `Forma.Vehicles.Enter` — Reserve and occupy a free one-based seat for a nearby unseated participant atomically.
- `Forma.Vehicles.Exit` — Release the occupied seat only after locating a clear adjacent exit point.
- `Forma.Vehicles.SetEngine` — Change propulsion availability on an owned vehicle without assigning a driver.
- `Forma.Vehicles.Configure` — Replace lights, door set and approved paint on an owned vehicle
- `Forma.Vehicles.SetEquipment` — Apply window indices, indicator state, bounded horn, siren and livery changes as one driver-authorized patch
- `Forma.Vehicles.Repair` — Restore a normalized fraction of body or indexed wheel integrity capped at one
- `Forma.Vehicles.SetSystems` — Apply one compatible class patch to an authorized vehicle
- `Forma.Vehicles.SwitchSeat` — Move an occupied player to another available seat inside their current vehicle.
- `Forma.Vehicles.ReserveSeat` — Temporarily reserve a specific vehicle seat for an authorized player.
- `Forma.Vehicles.SetLock` — Lock or unlock vehicle door entry.
- `Forma.Vehicles.SetDoor` — Open, close, or break an individual vehicle door, hood, or trunk.
- `Forma.Vehicles.SetWindow` — Open, close, or break an indexed vehicle window.
- `Forma.Vehicles.SetLights` — Control headlights, high beams, indicators, hazards, brake, reverse, emergency lights, and siren.
- `Forma.Vehicles.SetPlate` — Set validated registration plate text and plate background style.
- `Forma.Vehicles.Recover` — Recover, flip upright, or reset a stuck vehicle at the nearest clear surface.
- `Forma.Vehicles.AttachTrailer` — Couple a compatible trailer or towed vehicle to a tractor hitch socket.
- `Forma.Vehicles.DetachTrailer` — Decouple the currently attached trailer or towed vehicle safely.
- `Forma.Vehicles.SetVisuals` — Apply validated visual customization (paints, finishes, wheels, body kits, spoilers, exhausts, lights, liveries, decals, dirt, part visibility).
- `Forma.Vehicles.SelectGear` — Schedule one shift for a controlled ground vehicle
- `Forma.Vehicles.SetWheelCondition` — Replace wear, damage and brake wear fractions on one zero-based wheel at rest

## vehicles.create

- `Forma.Vehicles.Create` — Spawn an owned vehicle prefab with vacant indexed seats and engine off after clearance checks.
- `Forma.Vehicles.RegisterDefinition` — Register a custom vehicle definition binding a cooked asset, vehicle class, and seat layout.

## vehicles.read

- `Forma.VehicleHandling.Get` — Return effective ground drivetrain tuning when the class declares handling support.
- `Forma.VehicleHandling.GetProperty` — Read a single numeric handling property from an active vehicle.
- `Forma.VehicleHandling.Validate` — Validate a candidate handling configuration against the vehicle asset's cooked safety bounds.
- `Forma.Vehicles.GetState` — Read ordered seats, engine flag and scalar speed in metres per second.
- `Forma.Vehicles.GetSpec` — Discover a vehicle class, compatible control keys, drive type, seat and wheel counts before spawning.
- `Forma.Vehicles.Telemetry` — Read the latest published RPM, gear, normalized integrity and per-wheel contact samples for supported systems.
- `Forma.Vehicles.GetSystems` — Snapshot switchable equipment and class controls from the last published vehicle revision
- `Forma.Vehicles.GetOccupants` — Inspect all seats, states, and current occupant player IDs of a vehicle.
- `Forma.Vehicles.GetVisuals` — Read current paint finishes, tints, wheels, body kits, liveries, decals, dirt, and hidden parts.
- `Forma.Vehicles.PreviewVisuals` — Locally preview vehicle visual modifications on the client without committing authoritative state.
- `Forma.Vehicles.RestoreVisuals` — Discard local visual customization preview and restore authoritative vehicle appearance.
- `Forma.Vehicles.GetCustomizationCatalog` — Discover compatible wheels, body kits, spoilers, liveries, and toggleable parts for a vehicle asset.

## vehicles.tune

- `Forma.VehicleHandling.Apply` — At rest validate a signed handling envelope and atomically install tuning for the active drive type
- `Forma.VehicleHandling.SetProperty` — Update a single bounded vehicle handling property independently within cooked safety limits.
- `Forma.VehicleHandling.Reset` — Restore a vehicle's handling profile to its cooked factory baseline.
- `Forma.VehicleHandling.ApplyMarineProfile` — Apply marine buoyancy, thrust, rudder, and hull drag tuning to a boat vehicle.
- `Forma.VehicleHandling.ApplyAircraftProfile` — Apply fixed-wing lift, drag, thrust, control surface, and stall tuning to an aircraft.
- `Forma.VehicleHandling.ApplyRotorcraftProfile` — Apply rotor RPM, collective, cyclic, tail rotor, and hover assist tuning to a helicopter.

## voice.activity

- `Forma.Voice.Activity` — Return consent-filtered activity for one audible peer in a shared channel without exposing samples.
- `Forma.Voice.GetState` — Inspect local push-to-talk, mute, deafen, proximity range, and OS microphone consent state without exposing audio samples.

## voice.control

- `Forma.Voice.SetProximity` — Set an instance distance cap from zero to 100 metres
- `Forma.Voice.SetChannel` — Move the participant to one authorized instance channel
- `Forma.Voice.CreateChannel` — Create a server-managed radio, call, or team voice channel.
- `Forma.Voice.DestroyChannel` — Destroy a server-managed voice channel and disconnect its members.
- `Forma.Voice.GetMembers` — List players currently assigned to a voice channel.
- `Forma.Voice.SetMuted` — Apply or lift an authoritative server voice mute without overriding a user's local self-mute.
- `Forma.Voice.SetDeafened` — Apply or lift an authoritative server deafen state for a player.

## voice.effects

- `Forma.Voice.Effect` — Apply an approved local receive filter to an opted-in channel after mute checks

## weapons.control

- `Forma.Weapons.Equip` — Check entitlement and restore the retained ammo snapshot for a holstered item
- `Forma.Weapons.Fire` — Validate cooldown, aim cone and ammo before tracing a normalized direction from the authoritative muzzle
- `Forma.Weapons.Configure` — Resolve compatible projectile, recoil and spread game assets plus attachment slots, mode and cosmetic skin before equipping the patch.
- `Forma.Weapons.Reload` — Reserve available game ammo, fill at the authored cue and return the committed state
- `Forma.Weapons.SetReserve` — Set reserve units within the equipped asset capacity
- `Forma.Weapons.Unequip` — Holster an owned equipped weapon, stop firing and retain its inventory-independent ammo snapshot for the next equip of the same asset.
- `Forma.Weapons.RegisterDefinition` — Register a custom weapon or non-combat equipment definition with slots and fire modes.
- `Forma.Weapons.Holster` — Holster the entity's currently drawn weapon or equipment.
- `Forma.Weapons.Draw` — Draw the weapon or equipment assigned to the named slot.
- `Forma.Weapons.CancelReload` — Cancel an in-progress weapon reload before completion.
- `Forma.Weapons.SetAim` — Configure aim state, scope zoom, and crosshair visibility/style.
- `Forma.Weapons.SetDurability` — Set normalized durability [0, 1] on the active weapon or equipment.
- `Forma.Weapons.SpawnProjectile` — Spawn an authoritative simulated projectile with ballistics, lifetime, and impact attribution.
- `Forma.Weapons.MeleeAttack` — Execute an authoritative melee sweep returning hit entity IDs within range and arc.
- `Forma.Weapons.SetBlocking` — Toggle defensive melee blocking stance on an entity.
- `Forma.Weapons.RegisterEquipment` — Register a unique resource-scoped equipment ID and compatible cooked asset, slot and socket for this generation
- `Forma.Weapons.EquipItem` — Equip one registered item in its empty declared slot on a controlled actor
- `Forma.Weapons.GetEquipment` — Read equipment on a controlled actor in ascending slot order
- `Forma.Weapons.Drop` — Detach a droppable equipped item into one owned pickup at the actor feet
- `Forma.Weapons.Pickup` — Consume a same-resource pickup within two metres and clear sight into its empty compatible slot
- `Forma.Weapons.UnequipItem` — Remove the owned equipped item and attachment without a world drop

## weapons.read

- `Forma.Weapons.GetState` — Read the equipped game item and visible magazine, reserve, reload and selected mode state.
- `Forma.Weapons.GetCombat` — Read audience-visible equipped asset, aiming state and remaining cooldown in simulation milliseconds

## webui.create

- `Forma.WebUI.Create` — Load a declared local HTML entry into a hidden isolated surface
- `Forma.WebUI.Open` — Show the surface and optionally acquire exclusive gameplay input focus atomically.
- `Forma.WebUI.Close` — Hide without losing document state
- `Forma.WebUI.Destroy` — Destroy a WebUI view, cancel in-flight bridge requests, and release renderer memory.
- `Forma.WebUI.SetVisible` — Show or hide a WebUI view without tearing down its local DOM state.
- `Forma.WebUI.Navigate` — Navigate a WebUI view to another approved local packaged HTML entry inside the owning resource.
- `Forma.WebUI.SetFocus` — Configure keyboard focus and cursor capture for a ready WebUI view while keeping system escape active.
- `Forma.WebUI.Configure` — Configure WebUI screen position, size, resolution, opacity, and z-order layer.

## webui.message

- `Forma.WebUI.Send` — Post one copied event to this view's listeners in FIFO order.
- `Forma.WebUI.On` — Bind one handler per inbound topic for posts or requests
- `Forma.WebUI.Request` — Ask the page handler for one result with a five second deadline.
- `Forma.WebUI.OnReady` — Queue one ready callback for the current navigation even if already loaded
- `Forma.WebUI.OnError` — Observe local asset load failures, bridge timeouts, and script errors reported by a WebUI view.

## webui.mount

- `Forma.WebUI.Mount` — Map a ready owned browser to one approved mesh slot with optional native hit testing

## world.read

- `Forma.Weather.GetLocalState` — Query effective weather, temperature, wetness, snow accumulation, and surface condition at a world point.
- `Forma.Streaming.GetRegion` — Return availability and bounds for a visible region in the current epoch without requesting content.
- `Forma.Streaming.List` — Page visible region bounds and residency for the active map using its streaming revision.
- `Forma.Streaming.GetProgress` — Inspect cell streaming progress and readiness for a named region.
- `Forma.World.GetInfo` — Snapshot map ID, load epoch, solar hours and active weather preset for this instance.
- `Forma.World.GetClimate` — Return the interpolated clock, weather, lighting and gravity with a revision for the current world.
- `Forma.Environment.GetSunState` — Read sunrise hour, sunset hour, sun direction vector, and normalized daylight factor.

## world.transition

- `Forma.World.Transition` — Preflight the selected experience map, catalog and semantic spawn before switching the instance epoch
- `Forma.World.SetVariant` — Activate a supported cooked world variant on the current map.

## zones.register

- `Forma.Zones.Register` — Track pawn origins in the inclusive box
- `Forma.Zones.RegisterShape` — Register a box, sphere, polygon, cylinder, capsule, moving, nested, or height-restricted zone.
- `Forma.Zones.Remove` — Remove an active registered zone and stop occupancy callbacks.
- `Forma.Zones.GetOccupants` — Snapshot players and entities currently inside a named registered zone.

## Target-specific grants

The following grants apply in addition to each base operation. See [target rules](registries.md).

- NativeEvents.Subscribe · forma.events.application.suspending · runtime.read
- NativeEvents.Subscribe · forma.events.experience.loaded · experience.read
- NativeEvents.Subscribe · forma.events.resource.changed · resources
- NativeEvents.Subscribe · forma.events.dependency.changed · resources
- NativeEvents.Subscribe · forma.events.world.ready · world.read
- NativeEvents.Subscribe · forma.events.map.changed · maps.read
- NativeEvents.Subscribe · forma.events.player.joined · player.read
- NativeEvents.Subscribe · forma.events.player.left · player.read
- NativeEvents.Subscribe · forma.events.character.selected · character.read
- NativeEvents.Subscribe · forma.events.character.spawned · character.read
- NativeEvents.Subscribe · forma.events.movement.changed · movement.read
- NativeEvents.Subscribe · forma.events.animation.notify · animation.play
- NativeEvents.Subscribe · forma.events.clothing.changed · appearance.read
- NativeEvents.Subscribe · forma.events.health.changed · health.read
- NativeEvents.Subscribe · forma.events.damage.applied · damage.read
- NativeEvents.Subscribe · forma.events.health.died · health.read
- NativeEvents.Subscribe · forma.events.entity.created · entities.read
- NativeEvents.Subscribe · forma.events.entity.destroyed · entities.read
- NativeEvents.Subscribe · forma.events.streaming.changed · world.read
- NativeEvents.Subscribe · forma.events.physics.contact · physics.read
- NativeEvents.Subscribe · forma.events.interaction.changed · interactions.read
- NativeEvents.Subscribe · forma.events.zone.entered · zones.register
- NativeEvents.Subscribe · forma.events.zone.exited · zones.register
- NativeEvents.Subscribe · forma.events.vehicle.seat · vehicles.read
- NativeEvents.Subscribe · forma.events.weapon.fired · weapons.read
- NativeEvents.Subscribe · forma.events.input.action · input.bind
- NativeEvents.Subscribe · forma.events.camera.changed · camera.control
- NativeEvents.Subscribe · forma.events.ui.focus · ui.focus
- NativeEvents.Subscribe · forma.events.session.changed · session.read
- NativeEvents.Subscribe · forma.events.connection.changed · connections.admit
- NativeEvents.Subscribe · forma.events.storage.committed · storage.read
- NativeEvents.Subscribe · forma.events.travel.completed · travel.transfer
- NativeEvents.Subscribe · forma.events.ai.finished · ai.control
- NativeEvents.Subscribe · forma.events.experience.stopping · experience.read
- NativeEvents.Subscribe · forma.events.resource.failed · resources
- NativeEvents.Subscribe · forma.events.character.removed · character.read
- NativeEvents.Subscribe · forma.events.animation.ended · animation.play
- NativeEvents.Subscribe · forma.events.vehicle.damaged · vehicles.read
- NativeEvents.Subscribe · forma.events.weapon.reloaded · weapons.read
- NativeEvents.Subscribe · forma.events.interaction.progress · prompts.show
- NativeEvents.Subscribe · forma.events.ui.ready · webui.message
- NativeEvents.Subscribe · forma.events.travel.failed · travel.transfer
- NativeEvents.Subscribe · forma.events.application.resumed · runtime.read
- NativeEvents.Subscribe · forma.events.experience.failed · experience.read
- NativeEvents.Subscribe · forma.events.world.leaving · world.read
- NativeEvents.Subscribe · forma.events.player.possessed · player.read
- NativeEvents.Subscribe · forma.events.player.released · player.read
- NativeEvents.Subscribe · forma.events.character.created · character.control
- NativeEvents.Subscribe · forma.events.character.saved · character.control
- NativeEvents.Subscribe · forma.events.character.deleted · character.control
- NativeEvents.Subscribe · forma.events.appearance.changed · appearance.read
- NativeEvents.Subscribe · forma.events.attribute.changed · attributes.read
- NativeEvents.Subscribe · forma.events.motion.landed · movement.read
- NativeEvents.Subscribe · forma.events.motion.corrected · movement.read
- NativeEvents.Subscribe · forma.events.ragdoll.changed · ragdoll.control
- NativeEvents.Subscribe · forma.events.entity.entered · entities.read
- NativeEvents.Subscribe · forma.events.entity.left · entities.read
- NativeEvents.Subscribe · forma.events.entity.metadata · entities.read
- NativeEvents.Subscribe · forma.events.component.changed · components.read
- NativeEvents.Subscribe · forma.events.attachment.changed · entities.read
- NativeEvents.Subscribe · forma.events.interaction.focus · interactions.focus
- NativeEvents.Subscribe · forma.events.interaction.available · interactions.read
- NativeEvents.Subscribe · forma.events.vehicle.engine · vehicles.read
- NativeEvents.Subscribe · forma.events.vehicle.systems · vehicles.read
- NativeEvents.Subscribe · forma.events.weapon.equipped · weapons.read
- NativeEvents.Subscribe · forma.events.health.recovered · health.read
- NativeEvents.Subscribe · forma.events.input.rebound · input.bind
- NativeEvents.Subscribe · forma.events.camera.restored · camera.control
- NativeEvents.Subscribe · forma.events.ui.closed · ui.create
- NativeEvents.Subscribe · forma.events.audio.ended · audio.play
- NativeEvents.Subscribe · forma.events.voice.changed · voice.activity
- NativeEvents.Subscribe · forma.events.network.disconnected · network.client
- NativeEvents.Subscribe · forma.events.state.deleted · state.read
- NativeEvents.Subscribe · forma.events.instance.changed · instances.control
- NativeEvents.Subscribe · forma.events.storage.deleted · storage.read
- NativeEvents.Subscribe · forma.events.travel.started · travel.transfer
- NativeEvents.Subscribe · forma.events.feature.changed · features.read
- NativeEvents.Subscribe · forma.events.game.changed · game.read
- NativeEvents.Subscribe · forma.events.weather.changed · world.read
- NativeEvents.Subscribe · forma.events.ai.perceived · ai.read
- NativeEvents.Subscribe · forma.events.player.ready · player.read
- NativeEvents.Subscribe · forma.events.player.team · player.read
- NativeEvents.Subscribe · forma.events.player.frozen · player.read
- NativeEvents.Subscribe · forma.events.character.despawned · character.control
- NativeEvents.Subscribe · forma.events.character.cloned · character.control
- NativeEvents.Subscribe · forma.events.entity.ownership · entities.read
- NativeEvents.Subscribe · forma.events.entity.cloned · entities.create
- NativeEvents.Subscribe · forma.events.physics.constraintbroken · physics.control
- NativeEvents.Subscribe · forma.events.vehicle.door · vehicles.read
- NativeEvents.Subscribe · forma.events.vehicle.window · vehicles.read
- NativeEvents.Subscribe · forma.events.vehicle.lights · vehicles.read
- NativeEvents.Subscribe · forma.events.vehicle.trailer · vehicles.read
- NativeEvents.Subscribe · forma.events.vehicle.handling · vehicles.read
- NativeEvents.Subscribe · forma.events.vehicle.visuals · vehicles.read
- NativeEvents.Subscribe · forma.events.health.incapacitated · health.control
- NativeEvents.Subscribe · forma.events.health.revived · health.control
- NativeEvents.Subscribe · forma.events.status.applied · status.read
- NativeEvents.Subscribe · forma.events.status.removed · status.read
- NativeEvents.Subscribe · forma.events.status.expired · status.read
- NativeEvents.Subscribe · forma.events.weapon.holstered · weapons.read
- NativeEvents.Subscribe · forma.events.weapon.projectileimpact · weapons.control
- NativeEvents.Subscribe · forma.events.weapon.meleehit · weapons.control
- NativeEvents.Subscribe · forma.events.input.device · input.bind
- NativeEvents.Subscribe · forma.events.camera.mode · camera.control
- NativeEvents.Subscribe · forma.events.weather.lightning · world.read
- NativeEvents.Subscribe · forma.events.environment.calendar · world.read
- NativeEvents.Subscribe · forma.events.audio.zone · audio.play
- NativeEvents.Subscribe · forma.events.voice.channel · voice.control
- NativeEvents.Subscribe · forma.events.voice.muted · voice.control
- NativeEvents.Subscribe · forma.events.instance.created · instances.create
- NativeEvents.Subscribe · forma.events.instance.destroyed · instances.control
- NativeEvents.Subscribe · forma.events.server.maintenance · server.admin
- NativeEvents.Subscribe · forma.events.server.moderation · server.admin
- NativeEvents.Subscribe · forma.events.resource.reloaded · resources
- NativeEvents.Subscribe · forma.events.travel.cancelled · travel.transfer
- Hooks.Before · forma.hooks.character.spawn · character.control
- Hooks.After · forma.hooks.character.spawn · character.control
- Hooks.Replace · forma.hooks.character.spawn · character.control
- Hooks.Before · forma.hooks.character.respawn · character.control
- Hooks.After · forma.hooks.character.respawn · character.control
- Hooks.Replace · forma.hooks.character.respawn · character.control
- Hooks.Before · forma.hooks.damage.apply · damage.apply
- Hooks.After · forma.hooks.damage.apply · damage.apply
- Hooks.Replace · forma.hooks.damage.apply · damage.apply
- Hooks.Before · forma.hooks.health.change · health.control
- Hooks.After · forma.hooks.health.change · health.control
- Hooks.Replace · forma.hooks.health.change · health.control
- Hooks.Before · forma.hooks.vehicle.enter · vehicles.control
- Hooks.After · forma.hooks.vehicle.enter · vehicles.control
- Hooks.Replace · forma.hooks.vehicle.enter · vehicles.control
- Hooks.Before · forma.hooks.vehicle.exit · vehicles.control
- Hooks.After · forma.hooks.vehicle.exit · vehicles.control
- Hooks.Before · forma.hooks.interaction.begin · interactions.register
- Hooks.After · forma.hooks.interaction.begin · interactions.register
- Hooks.Before · forma.hooks.interaction.complete · interactions.register
- Hooks.After · forma.hooks.interaction.complete · interactions.register
- Hooks.Before · forma.hooks.entity.create · entities.create
- Hooks.After · forma.hooks.entity.create · entities.create
- Hooks.Replace · forma.hooks.entity.create · entities.create
- Hooks.Before · forma.hooks.entity.destroy · entities.destroy
- Hooks.After · forma.hooks.entity.destroy · entities.destroy
- Hooks.Before · forma.hooks.weapon.equip · weapons.control
- Hooks.After · forma.hooks.weapon.equip · weapons.control
- Hooks.Replace · forma.hooks.weapon.equip · weapons.control
- Hooks.Before · forma.hooks.movement.change · movement.control
- Hooks.After · forma.hooks.movement.change · movement.control
- Hooks.Replace · forma.hooks.movement.change · movement.control
- Hooks.Before · forma.hooks.camera.change · camera.control
- Hooks.After · forma.hooks.camera.change · camera.control
- Hooks.Replace · forma.hooks.camera.change · camera.control
- Hooks.Before · forma.hooks.player.possess · player.possess
- Hooks.After · forma.hooks.player.possess · player.possess
- Hooks.Replace · forma.hooks.player.possess · player.possess
- Hooks.Before · forma.hooks.player.teleport · player.control
- Hooks.After · forma.hooks.player.teleport · player.control
- Hooks.Replace · forma.hooks.player.teleport · player.control
- Hooks.Before · forma.hooks.clothing.equip · clothing.edit
- Hooks.After · forma.hooks.clothing.equip · clothing.edit
- Hooks.Replace · forma.hooks.clothing.equip · clothing.edit
- Hooks.Before · forma.hooks.appearance.apply · appearance.edit
- Hooks.After · forma.hooks.appearance.apply · appearance.edit
- Hooks.Before · forma.hooks.attribute.set · attributes.edit
- Hooks.After · forma.hooks.attribute.set · attributes.edit
- Hooks.Replace · forma.hooks.attribute.set · attributes.edit
- Hooks.Before · forma.hooks.vehicle.engine · vehicles.control
- Hooks.After · forma.hooks.vehicle.engine · vehicles.control
- Hooks.Before · forma.hooks.weapon.fire · weapons.control
- Hooks.After · forma.hooks.weapon.fire · weapons.control
- Hooks.Before · forma.hooks.weapon.reload · weapons.control
- Hooks.After · forma.hooks.weapon.reload · weapons.control
- Hooks.Before · forma.hooks.movement.traverse · movement.control
- Hooks.After · forma.hooks.movement.traverse · movement.control
- Hooks.Before · forma.hooks.entity.transform · entities.edit
- Hooks.After · forma.hooks.entity.transform · entities.edit
- Hooks.Replace · forma.hooks.entity.transform · entities.edit
- Hooks.Before · forma.hooks.world.transition · world.transition
- Hooks.After · forma.hooks.world.transition · world.transition
- Hooks.Replace · forma.hooks.world.transition · world.transition
- Hooks.Before · forma.hooks.ai.order · ai.control
- Hooks.After · forma.hooks.ai.order · ai.control
- Hooks.Before · forma.hooks.connection.decide · connections.admit
- Hooks.After · forma.hooks.connection.decide · connections.admit
- Hooks.Before · forma.hooks.server.kick · server.admin
- Hooks.After · forma.hooks.server.kick · server.admin
- Hooks.Replace · forma.hooks.server.kick · server.admin
- Hooks.Before · forma.hooks.server.announce · server.admin
- Hooks.After · forma.hooks.server.announce · server.admin
- Hooks.Replace · forma.hooks.server.announce · server.admin
- Hooks.Before · forma.hooks.health.incapacitate · health.control
- Hooks.After · forma.hooks.health.incapacitate · health.control
- Hooks.Replace · forma.hooks.health.incapacitate · health.control
- Hooks.Before · forma.hooks.status.apply · status.control
- Hooks.After · forma.hooks.status.apply · status.control
- Hooks.Replace · forma.hooks.status.apply · status.control
- Hooks.Before · forma.hooks.vehicle.handling · vehicles.tune
- Hooks.After · forma.hooks.vehicle.handling · vehicles.tune
- Hooks.Replace · forma.hooks.vehicle.handling · vehicles.tune
- Hooks.Before · forma.hooks.vehicle.repair · vehicles.control
- Hooks.After · forma.hooks.vehicle.repair · vehicles.control
- Hooks.Replace · forma.hooks.vehicle.repair · vehicles.control
- Hooks.Before · forma.hooks.weapon.projectile · weapons.control
- Hooks.After · forma.hooks.weapon.projectile · weapons.control
- Hooks.Replace · forma.hooks.weapon.projectile · weapons.control
- Hooks.Before · forma.hooks.weather.change · environment.control
- Hooks.After · forma.hooks.weather.change · environment.control
- Hooks.Replace · forma.hooks.weather.change · environment.control
- Hooks.Before · forma.hooks.environment.calendar · environment.control
- Hooks.After · forma.hooks.environment.calendar · environment.control
- Hooks.Before · forma.hooks.instance.move · instances.control
- Hooks.After · forma.hooks.instance.move · instances.control
- Hooks.Replace · forma.hooks.instance.move · instances.control
- Hooks.Before · forma.hooks.travel.request · travel.transfer
- Hooks.After · forma.hooks.travel.request · travel.transfer
- Hooks.Replace · forma.hooks.travel.request · travel.transfer
- Hooks.Before · forma.hooks.entity.ownership · entities.control
- Hooks.After · forma.hooks.entity.ownership · entities.control
- Hooks.Before · forma.hooks.physics.constraint · physics.control
- Hooks.After · forma.hooks.physics.constraint · physics.control
- Hooks.Before · forma.hooks.resource.reload · server.admin
- Hooks.After · forma.hooks.resource.reload · server.admin
- Components.Add · forma.components.staticMesh · entities.edit
- Components.Update · forma.components.staticMesh · entities.edit
- Components.Add · forma.components.skeletalMesh · animation.play
- Components.Update · forma.components.skeletalMesh · animation.play
- Components.Add · forma.components.light · environment.control
- Components.Update · forma.components.light · environment.control
- Components.Add · forma.components.audioSource · audio.play
- Components.Update · forma.components.audioSource · audio.play
- Components.Add · forma.components.camera · camera.control
- Components.Update · forma.components.camera · camera.control
- Components.Add · forma.components.collision · physics.control
- Components.Update · forma.components.collision · physics.control
- Components.Add · forma.components.trigger · zones.register
- Components.Update · forma.components.trigger · zones.register
- Components.Add · forma.components.interaction · interactions.register
- Components.Update · forma.components.interaction · interactions.register
- Components.Add · forma.components.particle · effects.play
- Components.Update · forma.components.particle · effects.play
- Components.Add · forma.components.physics · physics.control
- Components.Update · forma.components.physics · physics.control
- Components.Add · forma.components.movement · movement.control
- Components.Update · forma.components.movement · movement.control
- Components.Add · forma.components.attributes · attributes.edit
- Components.Update · forma.components.attributes · attributes.edit
- Components.Add · forma.components.health · health.control
- Components.Update · forma.components.health · health.control
- Components.Add · forma.components.navigationObstacle · navigation.read
- Components.Update · forma.components.navigationObstacle · navigation.read
- Components.Add · forma.components.transform · entities.edit
- Components.Update · forma.components.transform · entities.edit
- Components.Add · forma.components.physicsConstraint · physics.control
- Components.Update · forma.components.physicsConstraint · physics.control
- Components.Add · forma.components.animation · animation.play
- Components.Update · forma.components.animation · animation.play
- Components.Add · forma.components.damageReceiver · damage.apply
- Components.Update · forma.components.damageReceiver · damage.apply
- Components.Add · forma.components.inventoryAttachment · entities.edit
- Components.Update · forma.components.inventoryAttachment · entities.edit
- Components.Add · forma.components.equipmentAttachment · weapons.control
- Components.Update · forma.components.equipmentAttachment · weapons.control
- Components.Add · forma.components.vehicleSeat · vehicles.control
- Components.Update · forma.components.vehicleSeat · vehicles.control
- Components.Add · forma.components.wheel · vehicles.tune
- Components.Update · forma.components.wheel · vehicles.tune
- Components.Add · forma.components.socket · attachments.edit
- Components.Update · forma.components.socket · attachments.edit
- Components.Add · forma.components.worldUI · webui.mount
- Components.Update · forma.components.worldUI · webui.mount
- Components.Add · forma.components.decal · effects.play
- Components.Update · forma.components.decal · effects.play
- Components.Add · forma.components.replicatedState · state.write
- Components.Update · forma.components.replicatedState · state.write
- Components.Add · forma.components.scriptData · entities.edit
- Components.Update · forma.components.scriptData · entities.edit
- Features.Register · forma.slots.hud · hud.control
- Features.Register · forma.slots.interaction · prompts.show
- Features.Register · forma.slots.respawn · character.control
- Features.Register · forma.slots.camera · camera.control
- Features.Register · forma.slots.selection · character.control
- Features.Register · forma.slots.movement · movement.control
- Features.Register · forma.slots.map · world.transition
- Features.Register · forma.slots.input · input.bind
- Features.Register · forma.slots.controller · player.possess
- Features.Register · forma.slots.combat · weapons.control
- Features.Register · forma.slots.damage · damage.apply
- Features.Register · forma.slots.weather · environment.control
- Features.Register · forma.slots.minimap · map.markers
- Features.Register · forma.slots.voice · voice.control

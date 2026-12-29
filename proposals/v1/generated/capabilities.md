# Effective grant index

Each grant permits the following operations subject to role, ownership, module availability and policy. See [enforcement](../handoffs/security.md).

## ai.control

- `Forma.AI.Move` — Drive an owned NPC via navigation until within 0.25 metres
- `Forma.AI.SetBehaviour` — Replace the approved behaviour graph on an owned NPC after cancelling active movement.
- `Forma.AI.Spawn` — Spawn one owned agent using a compatible navigation, crowd, perception and behaviour profile
- `Forma.AI.Order` — Schedule one exclusive native follow, patrol, pursue or interaction order
- `Forma.AI.SetRelation` — Lease a directional relationship between registered factions in this instance
- `Forma.AI.OrderGroup` — Start a coordinated order for one to sixteen distinct owned agents in caller order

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

## appearance.edit

- `Forma.Appearance.Set` — Patch named sliders together after validating all ranges
- `Forma.Appearance.Apply` — Resolve all supplied catalog IDs and approved sliders before swapping the look

## appearance.read

- `Forma.Appearance.GetSchema` — Return allowed slider names with inclusive min and max plus supported slots for this body.
- `Forma.Appearance.GetProfile` — Return the cooked rig, compatible hair, skin, eyes, wearable layers and fallback IDs for a body.
- `Forma.Appearance.ListBodies` — Page authorized cooked body profiles by asset ID, including their supported wearables and templates.

## assets.load

- `Forma.Assets.Load` — Resolve declared dependencies and asynchronously pin a matching cooked asset
- `Forma.Assets.Unload` — Release one caller pin

## assets.read

- `Forma.Assets.GetInfo` — Read resolved type and cooked compatibility version without loading the asset.
- `Forma.Assets.List` — Page visible catalog assets of one exact kind and ID prefix without loading content

## attachments.edit

- `Forma.Attachments.Attach` — Snap owned child to an approved parent bone or socket
- `Forma.Attachments.Detach` — Unparent an owned child preserving world pose and zeroing relative velocity.
- `Forma.Attachments.Bind` — Attach a prop with an offset in socket space until release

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

## character.control

- `Forma.Character.Select` — Verify roster ownership and load saved character
- `Forma.Character.Respawn` — Possess a fresh pawn for the selected character at the first clear named spawn
- `Forma.Character.Create` — Reserve an owner-scoped character ID and persist a validated initial look with revision one
- `Forma.Character.Save` — Commit name and optional outfit using the expected revision and current validated look
- `Forma.Character.Delete` — Tombstone an inactive owned character after trusted host confirmation bound to player, ID and revision

## character.read

- `Forma.Character.Get` — Copy the selected public appearance and clothing
- `Forma.Character.List` — List the authenticated owner’s saved profiles in ID order without previews
- `Forma.Character.GetSaved` — Read an owned saved appearance by stable roster ID without selecting the character or altering possession.
- `Forma.Clothing.ListOutfits` — List the owner’s saved outfits by exact name, including unavailable recipes for repair

## cinematics.play

- `Forma.Cinematics.Play` — Lease an approved presentation sequence or 2 to 128 strictly increasing millisecond keys starting at zero

## clothing.edit

- `Forma.Clothing.Equip` — Replace the default layer of one slot after entitlement and compatibility checks
- `Forma.Clothing.ApplyDesign` — Revalidate template revision, layer limits and entitlement at commit
- `Forma.Clothing.Unequip` — Remove one wearable layer and validate required coverage and underlying compatibility before publishing.
- `Forma.Clothing.SetLayer` — Replace a declared wearable layer on the active body
- `Forma.Clothing.SaveOutfit` — Validate and persist one private named preset under its expected preset revision
- `Forma.Clothing.ApplyOutfit` — Compare active appearance revision then revalidate body, all layers, designs and entitlements
- `Forma.Clothing.DeleteOutfit` — Delete exactly one private preset by revision

## clothing.read

- `Forma.Clothing.IsCompatible` — Check skeleton, rig and slot tags against cooked metadata
- `Forma.Clothing.ValidateDesign` — Resolve a versioned template and approved decal stack
- `Forma.Clothing.GetOutfit` — Return the visible committed outfit with body, ordered layers, design recipes and appearance revision.
- `Forma.Clothing.GetTemplate` — Read the exact active template revision, allowed images, compatible bodies, slot and decal limit.

## commands

- `Forma.Commands.Register` — Register a command owned by this resource
- `Forma.Commands.Unregister` — Remove an owned command
- `Forma.Commands.Execute` — Invoke a command through normal validation and permissions
- `Forma.Commands.Suggest` — Return at most twenty authorized matching paths in byte order without invoking handlers.

## components.add

- `Forma.Components.Add` — Validate a registered component against parent policy and reserve its entire budget before attaching
- `Forma.Components.Remove` — Remove one owned dynamic component after detaching dependents in reverse order
- `Forma.Components.Update` — Compare revision, require original kind and atomically replace its full typed configuration or toggle activation

## components.read

- `Forma.Components.List` — Return only this resource’s dynamic components in creation order with detached configurations and live owner handles.
- `Forma.Components.Get` — Read an owned component configuration, activation state and revision without exposing the underlying engine object.

## config.read

- `Forma.Config.Get` — Read a dotted path from the immutable startup snapshot
- `Forma.Config.Has` — Test visible snapshot membership

## connections.admit

- `Forma.Connections.IsAllowed` — Ask destination policy for a whitelist decision
- `Forma.Connections.Request` — Poll or create an admission ticket for this session and destination
- `Forma.Connections.Decide` — Resolve a pending inbound admission once subject to mandatory host policy and capacity.
- `Forma.Connections.OnRequest` — Deliver an authenticated inbound admission request with requestId, candidate sender and destination payload

## controls.limit

- `Forma.Controls.Restrict` — Union restrictions on gameplay actions only

## cursor.control

- `Forma.Cursor.SetVisible` — Set pointer visibility while this resource owns modal focus

## damage.apply

- `Forma.Damage.Apply` — Apply one finite nonnegative gameplay hit after modifiers
- `Forma.Damage.Resolve` — Require health.control as well

## damage.read

- `Forma.Damage.OnHit` — Observe validated damage amounts and native source attribution before gameplay health policy.

## database.execute

- `Forma.Database.Execute` — Bind named values to an operator-approved prepared transaction

## debug.trace

- `Forma.Debug.Trace` — Append a copied value to the development trace ring

## drawing.submit

- `Forma.Drawing.Submit` — Retain up to 128 ordered draw commands for 1 to 10000 ms

## effects.play

- `Forma.Effects.Play` — Start a local approved particle effect until natural end or unsubscribe.
- `Forma.Effects.Attach` — Attach local particles to a permitted socket until unsubscribe or stream exit.

## entities.control

- `Forma.Entities.RequestControl` — Lease transform input for 1–10000 ms subject to the owner allowlist

## entities.create

- `Forma.Entities.Create` — Spawn an approved loaded prefab at a clear pose
- `Forma.Entities.CreatePersistent` — Bind one spawn to a unique owner and save scoped key

## entities.destroy

- `Forma.Entities.Destroy` — Remove an owned entity and detach children preserving world pose

## entities.edit

- `Forma.Tags.Add` — Add a registered gameplay label until the last lease ends
- `Forma.Entities.SetTransform` — Move an owned root with collision sweep
- `Forma.Entities.Configure` — Atomically replace visibility, collision and public portable metadata of an owned prop
- `Forma.Entities.SetMetadata` — Replace only public portable metadata up to 4096 bytes under entity revision comparison

## entities.local

- `Forma.Entities.CreateLocal` — Create a local noncolliding decoration
- `Forma.Entities.ReleaseLocal` — Remove only a local decoration owned by this resource
- `Forma.Entities.GetLocal` — Copy the pose and visibility of an owned local visual without allocating a replicated ID.
- `Forma.Entities.SetLocal` — Move or hide an owned local visual within the loaded world

## entities.read

- `Forma.Tags.Get` — List visible registered tags without duplicates in lexical order.
- `Forma.Attachments.GetParent` — Return the visible parent ID, bone or socket and relative pose
- `Forma.Replication.GetAuthority` — Read the visible simulation owner and control lease epoch
- `Forma.Entities.Find` — Resolve a visible ID for this map epoch
- `Forma.Entities.GetInfo` — Read owner package, asset and current world transform in one snapshot.
- `Forma.Entities.Query` — Search loaded visible entity origins within 1 to 100 metres
- `Forma.Entities.ResolvePersistent` — Look up an active owned persistent instance within the current save and map
- `Forma.Entities.Exists` — Return false for hidden, removed or nonresident IDs using the same visibility rules as Find

## environment.control

- `Forma.Weather.Transition` — Blend normalized rain, snow and fog with a cooked weather profile and wind in m/s
- `Forma.Lighting.Apply` — Lease ambient and sun controls within authored limits
- `Forma.World.SetGravity` — Lease a finite instance gravity vector in metres per second squared and update prediction settings in one tick.
- `Forma.World.SetClock` — Set the starting hour in [0,24) and simulated seconds per day
- `Forma.Environment.Set` — Set solar hour in [0,24) and a registered map weather preset together for this instance.
- `Forma.Environment.SetSurface` — Lease an authored physical and visual surface pair on a mutable slot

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

## exports.register

- `Forma.Exports.Register` — Publish a synchronous handler to declared dependents
- `Forma.Exports.Unregister` — Withdraw this provider's name before the next lookup
- `Forma.Exports.RegisterAsync` — Register one deferred responder sharing the provider name registry

## features.provide

- `Forma.Features.Register` — Offer a controller for the selected slot during startup

## features.read

- `Forma.Features.Get` — Inspect the selected implementation and interface version of a role-visible replacement slot.
- `Forma.Features.List` — List installed slots visible to this role in byte order, including disabled slots and the current provider generation.

## files.read

- `Forma.Files.Read` — Read bounded UTF-8 text below private data storage for the current role.
- `Forma.Files.List` — Return at most 256 visible private file names matching a relative prefix in byte order

## files.write

- `Forma.Files.Write` — Atomically replace private text via a same-directory temporary file
- `Forma.Files.Delete` — Remove one owned private data file under the same no-follow rules as Write

## game.control

- `Forma.Game.SetPhase` — Compare phase revision and advance one allowed edge of the selected game profile

## game.read

- `Forma.Game.GetState` — Read the last committed experience phase and revision for this instance.

## health.control

- `Forma.Damage.Resolve` — Require health.control as well
- `Forma.Health.Set` — Replace health within inclusive bounds
- `Forma.Health.Recover` — Restore positive health up to maximum and lift downed state
- `Forma.Health.Change` — Atomically apply a signed component-unit delta, clamp to limits and emit one changed event on actual change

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

## hud.control

- `Forma.HUD.SetVisible` — Request visibility of the local gameplay overlay

## identity.read

- `Forma.Identity.Resolve` — Resolve a connected participant to a publisher-scoped opaque account ID without personal profile data.

## ik.control

- `Forma.IK.SetTarget` — Set a world-space goal on one exposed rig chain with weight in [0,1]

## input.bind

- `Forma.Input.Register` — Register a resource action with keyboard and controller defaults
- `Forma.Input.Rebind` — Save both device mappings for this local profile after checking reserved shortcuts.
- `Forma.Input.PushContext` — Push an exclusive context of owned action names below system UI
- `Forma.Input.Get` — Read an owned action after remapping, including context suppression and the last normalized sample.

## instances.control

- `Forma.Instances.Move` — Move an admitted player to a free default spawn and reset old replication visibility atomically.
- `Forma.Instances.Get` — Read the owned isolated instance, authorized occupants and capacity before admitting players.
- `Forma.Instances.Destroy` — Retire an empty owned instance after pending movement drains

## instances.create

- `Forma.Instances.Create` — Allocate an isolated simulation of a preloaded map with no initial members.

## interactions.focus

- `Forma.Interactions.GetFocus` — Snapshot the local targeting revision and sorted public actions
- `Forma.Interactions.OnFocus` — Deliver one initial snapshot next tick and subsequent target, eligibility, selection or hold changes

## interactions.read

- `Forma.Interactions.GetSlots` — Return visible slot occupancy and hold progress from the last simulation tick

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

## interactions.use

- `Forma.Interactions.Use` — Submit one press, release or cancellation through native input

## interiors.control

- `Forma.Interiors.Enter` — Reserve and stream an authorized interior then move through its semantic entrance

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

## maps.read

- `Forma.Maps.GetInfo` — Read title, tags and revision from an installed map catalog entry.
- `Forma.Maps.Find` — Return all matching loaded anchors ordered by stable anchor ID
- `Forma.Maps.Check` — Return unsatisfied semantic requirements in input order from catalog metadata including unloaded cells
- `Forma.Maps.List` — List compatible installed maps visible to the experience by ID without activating them.

## markers.create

- `Forma.Markers.Create` — Show a local world pin with a plain text caption until unsubscribed or map exit.

## materials.edit

- `Forma.Materials.SetColor` — Override an exposed tint on this client until stream exit or cleanup
- `Forma.Materials.SetTexture` — Pin an approved texture on a declared dynamic material parameter until release

## math.read

- `Forma.Math.Distance` — Compute Euclidean distance between two finite world points in metres.
- `Forma.Math.Normalize` — Return the unit direction
- `Forma.Math.Convert` — Map a point into world or inverse local space
- `Forma.Math.Interpolate` — Interpolate position and scale linearly, rotation by shortest arc slerp
- `Forma.Math.Direction` — Rotate the forward unit vector by a world rotation without applying translation or scale.

## media.play

- `Forma.Media.Play` — Render an approved packaged stream to exactly one owned view or world surface with user playback controls

## movement.control

- `Forma.Movement.SetMode` — Set the authoritative movement constraint
- `Forma.Movement.Modify` — Acquire one authoritative speed multiplier from 0.1 to 2 until unsubscribe or pawn loss
- `Forma.Movement.ApplyProfile` — Install exclusive validated locomotion tuning at the next prediction boundary
- `Forma.Movement.SetVelocity` — Set a finite metres-per-second target inside the active movement envelope
- `Forma.Movement.Traverse` — Start one authored climb, mantle, slide or vault after reach and sweep checks

## movement.read

- `Forma.Movement.GetProfile` — Copy effective movement tuning and registered mode from a compatible controller.
- `Forma.Movement.GetState` — Snapshot effective mode, supported transitions, velocity and authoritative prediction epoch from a visible pawn.

## native.observe

- `Forma.NativeEvents.Subscribe` — Subscribe to a registry-defined native post-commit notification

## navigation.read

- `Forma.Navigation.RequestPath` — Compute a walkable path on loaded navigation data
- `Forma.Navigation.Project` — Find the nearest traversable point in the radius on a loaded navigation layer for this agent shape.
- `Forma.Navigation.FindPath` — Find a path using a cooked agent profile and clearance radius excluding declared surface IDs

## network.client

- `Forma.Network.Send` — Enqueue a one-way message to the current authority
- `Forma.Network.Request` — Send to the paired server resource

## network.receive

- `Forma.Network.On` — Register one destination handler for a declared incoming route

## network.server

- `Forma.Network.SendTo` — Queue a validated message for one authenticated session in the caller's instance.
- `Forma.Network.Broadcast` — Enqueue to a snapshot of all instance participants

## notifications.show

- `Forma.Notifications.Show` — Queue a plain text toast for the requested duration without taking focus.

## permissions.check

- `Forma.Permissions.Has` — Evaluate gameplay permission for the current actor or an authorized subject

## physics.control

- `Forma.Physics.ApplyForce` — Accumulate a world-space force at an owned dynamic body's centre for the next physics step.
- `Forma.Physics.Configure` — Lease mass in kg, nonnegative damping and a registered collision profile within prefab limits.
- `Forma.Physics.ApplyImpulse` — Queue one bounded world impulse in newton seconds at a world point or centre of mass at the next physics step.
- `Forma.Physics.ApplyTorque` — Apply a bounded world torque in newton metres over one physics step

## physics.read

- `Forma.Physics.Raycast` — Return the nearest blocking hit along the closed world segment against loaded collision.
- `Forma.Physics.Overlap` — Return unique loaded colliders intersecting the box in ID order.
- `Forma.Physics.Sweep` — Sweep a ray, sphere, box or capsule
- `Forma.Physics.GetState` — Read a body snapshot at the last completed physics tick

## player.control

- `Forma.Player.RequestTeleport` — Move the authoritative pawn only to a loaded collision-free pose in this instance

## player.possess

- `Forma.Player.Possess` — Transfer control at a simulation boundary after checking driver lease, controller compatibility and vacant possession
- `Forma.Player.Spectate` — Grant an audience-checked spectator view without control
- `Forma.Player.Unpossess` — Compare control epoch and release possession into the safe spectator lobby without destroying the pawn

## player.read

- `Forma.Controls.Get` — Read the visible pawn and control generation
- `Forma.Player.GetLocal` — Resolve the primary local participant after login
- `Forma.Player.GetInfo` — Snapshot identity and current pawn pose
- `Forma.Player.GetPawn` — Resolve the currently possessed entity without assuming a humanoid rig
- `Forma.Player.GetId` — Resolve a visible authenticated participant token to its opaque player ID before selection and while unpossessed
- `Forma.Players.List` — List connected IDs in join order for this instance
- `Forma.Players.Find` — Resolve an online visible participant within this instance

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

## resources

- `Forma.Resources.GetCurrent` — Read current resource metadata
- `Forma.Resources.GetState` — Read lifecycle state or nil for an unknown ID
- `Forma.Resources.IsRunning` — Test whether the resource is running
- `Forma.Resources.OnStart` — Register a start callback
- `Forma.Resources.OnStop` — Register a stop callback
- `Forma.Resources.GetDependencies` — List direct locked IDs in byte order including graph-only bundles.
- `Forma.Resources.GetInfo` — Return public version and state of self or a locked direct dependency
- `Forma.Resources.OnDependency` — Observe current and subsequent dependency states

## runtime.read

- `Forma.Runtime.GetInfo` — Return host mode, effective role, runtime version and installed feature versions
- `Forma.Runtime.HasCapability` — Check the effective grant in this state
- `Forma.Runtime.OnReadiness` — Subscribe atomically and queue an initial snapshot then ordered readiness edges

## screen.read

- `Forma.Screen.GetSize` — Return drawable viewport width and height in physical pixels.
- `Forma.Screen.Project` — Project a world point into top-left pixel coordinates
- `Forma.Screen.GetMetrics` — Read physical viewport size and positive device scale together

## secrets.read

- `Forma.Secrets.Get` — Resolve an operator vault binding to a non-readable endpoint-scoped credential token.

## server.read

- `Forma.Server.GetInfo` — Read the public server descriptor and connected count without transport addresses.
- `Forma.Server.OnConnection` — Observe admitted joins and final disconnects in authority order with stable IDs.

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

## state.write

- `Forma.State.Set` — Publish a resource key to its instance replicas with increasing server revision
- `Forma.State.Delete` — Compare revision and publish a tombstone at the next revision

## storage.backup

- `Forma.Storage.Checkpoint` — Snapshot one authorized package partition at a consistent revision under an operator backup grant

## storage.migrate

- `Forma.Storage.Migrate` — Advance the partition schema by exactly one with conditional writes under an exclusive migration lock.

## storage.read

- `Forma.Storage.Read` — Read a committed record
- `Forma.Storage.List` — Page live key names and revisions by exact scope, subject and prefix
- `Forma.Storage.GetRevision` — Read the monotonic package partition commit revision for coordinated maintenance without listing subjects.

## storage.restore

- `Forma.Storage.Restore` — Restore a same-schema checkpoint under exclusive maintenance and host confirmation

## storage.write

- `Forma.Storage.Write` — Compare the expected revision and replace the value atomically
- `Forma.Storage.Transaction` — Commit distinct keys in this partition together if every revision matches
- `Forma.Storage.Delete` — Atomically tombstone a live key at its expected revision and return the new revision

## streaming.load

- `Forma.Streaming.Request` — Asynchronously pin a visible region on this role within the memory budget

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

## vehicles.create

- `Forma.Vehicles.Create` — Spawn an owned vehicle prefab with vacant indexed seats and engine off after clearance checks.

## vehicles.read

- `Forma.VehicleHandling.Get` — Return effective ground drivetrain tuning when the class declares handling support.
- `Forma.Vehicles.GetState` — Read ordered seats, engine flag and scalar speed in metres per second.
- `Forma.Vehicles.GetSpec` — Discover a vehicle class, compatible control keys, drive type, seat and wheel counts before spawning.
- `Forma.Vehicles.Telemetry` — Read the latest published RPM, gear, normalized integrity and per-wheel contact samples for supported systems.
- `Forma.Vehicles.GetSystems` — Snapshot switchable equipment and class controls from the last published vehicle revision

## vehicles.tune

- `Forma.VehicleHandling.Apply` — At rest validate a signed handling envelope and atomically install tuning for the active drive type

## voice.activity

- `Forma.Voice.Activity` — Return consent-filtered activity for one audible peer in a shared channel without exposing samples.

## voice.control

- `Forma.Voice.SetProximity` — Set an instance distance cap from zero to 100 metres
- `Forma.Voice.SetChannel` — Move the participant to one authorized instance channel

## voice.effects

- `Forma.Voice.Effect` — Apply an approved local receive filter to an opted-in channel after mute checks

## weapons.control

- `Forma.Weapons.Equip` — Check entitlement and restore the retained ammo snapshot for a holstered item
- `Forma.Weapons.Fire` — Validate cooldown, aim cone and ammo before tracing a normalized direction from the authoritative muzzle
- `Forma.Weapons.Configure` — Resolve compatible projectile, recoil and spread game assets plus attachment slots, mode and cosmetic skin before equipping the patch.
- `Forma.Weapons.Reload` — Reserve available game ammo, fill at the authored cue and return the committed state
- `Forma.Weapons.SetReserve` — Set reserve units within the equipped asset capacity
- `Forma.Weapons.Unequip` — Holster an owned equipped weapon, stop firing and retain its inventory-independent ammo snapshot for the next equip of the same asset.

## weapons.read

- `Forma.Weapons.GetState` — Read the equipped game item and visible magazine, reserve, reload and selected mode state.
- `Forma.Weapons.GetCombat` — Read audience-visible equipped asset, aiming state and remaining cooldown in simulation milliseconds

## webui.create

- `Forma.WebUI.Create` — Load a declared local HTML entry into a hidden isolated surface
- `Forma.WebUI.Open` — Show the surface and optionally acquire exclusive gameplay input focus atomically.
- `Forma.WebUI.Close` — Hide without losing document state

## webui.message

- `Forma.WebUI.Send` — Post one copied event to this view's listeners in FIFO order.
- `Forma.WebUI.On` — Bind one handler per inbound topic for posts or requests
- `Forma.WebUI.Request` — Ask the page handler for one result with a five second deadline.
- `Forma.WebUI.OnReady` — Queue one ready callback for the current navigation even if already loaded

## webui.mount

- `Forma.WebUI.Mount` — Map a ready owned browser to one approved mesh slot with optional native hit testing

## world.read

- `Forma.Streaming.GetRegion` — Return availability and bounds for a visible region in the current epoch without requesting content.
- `Forma.Streaming.List` — Page visible region bounds and residency for the active map using its streaming revision.
- `Forma.World.GetInfo` — Snapshot map ID, load epoch, solar hours and active weather preset for this instance.
- `Forma.World.GetClimate` — Return the interpolated clock, weather, lighting and gravity with a revision for the current world.

## world.transition

- `Forma.World.Transition` — Preflight the selected experience map, catalog and semantic spawn before switching the instance epoch

## zones.register

- `Forma.Zones.Register` — Track pawn origins in the inclusive box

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
- Features.Register · forma.slots.hud · hud.control
- Features.Register · forma.slots.interaction · prompts.show
- Features.Register · forma.slots.respawn · character.control
- Features.Register · forma.slots.camera · camera.control
- Features.Register · forma.slots.selection · character.control
- Features.Register · forma.slots.movement · movement.control
- Features.Register · forma.slots.map · world.transition
- Features.Register · forma.slots.input · input.bind
- Features.Register · forma.slots.controller · player.possess

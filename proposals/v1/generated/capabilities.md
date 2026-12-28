# Effective grant index

Each grant permits the following operations subject to role, ownership, module availability and policy. See [enforcement](../handoffs/security.md).

## ai.control

- `Forma.AI.Move` — Drive an owned NPC via navigation until within 0.25 metres
- `Forma.AI.SetBehaviour` — Replace the approved behaviour graph on an owned NPC after cancelling active movement.

## animation.play

- `Forma.Animation.Play` — Play one compatible cosmetic clip without root motion
- `Forma.Animation.PlayMontage` — Play a compatible cosmetic montage on an approved layer

## appearance.edit

- `Forma.Appearance.Set` — Patch named sliders together after validating all ranges

## appearance.read

- `Forma.Appearance.GetSchema` — Return allowed slider names with inclusive min and max plus supported slots for this body.

## assets.load

- `Forma.Assets.Load` — Resolve declared dependencies and asynchronously pin a matching cooked asset
- `Forma.Assets.Unload` — Release one caller pin

## assets.read

- `Forma.Assets.GetInfo` — Read resolved type and cooked compatibility version without loading the asset.

## attachments.edit

- `Forma.Attachments.Attach` — Snap owned child to an approved parent bone or socket
- `Forma.Attachments.Detach` — Unparent an owned child preserving world pose and zeroing relative velocity.

## audio.play

- `Forma.Audio.Play` — Start a spatial one-shot at world position and expire the token at natural end.
- `Forma.Audio.SetVolume` — Set linear gain between zero and one on this playback.
- `Forma.Audio.Stop` — Stop playback immediately and release its voice.
- `Forma.Audio.PlayLoop` — Start spatial audio with an approved mixer category, pitch and fade

## camera.control

- `Forma.Camera.Create` — Allocate an inactive view with horizontal field of view strictly between 1 and 179 degrees.
- `Forma.Camera.Blend` — Push the view above the gameplay camera and interpolate from the current pose over the duration.
- `Forma.Camera.Restore` — Release the owned view and reveal the most recent surviving view when active.
- `Forma.Camera.Follow` — Track a visible pawn using first or third person authored offsets

## character.control

- `Forma.Character.Select` — Verify roster ownership and load saved character
- `Forma.Character.Respawn` — Possess a fresh pawn for the selected character at the first clear named spawn

## character.read

- `Forma.Character.Get` — Copy the selected public appearance and clothing

## clothing.edit

- `Forma.Clothing.Equip` — Require authoritative entitlement and compatibility
- `Forma.Clothing.ApplyDesign` — Revalidate template revision, layer limits and entitlement at commit

## clothing.read

- `Forma.Clothing.IsCompatible` — Check skeleton, rig and slot tags against cooked metadata
- `Forma.Clothing.ValidateDesign` — Resolve a versioned template and approved decal stack

## commands

- `Forma.Commands.Register` — Register a command owned by this resource
- `Forma.Commands.Unregister` — Remove an owned command
- `Forma.Commands.Execute` — Invoke a command through normal validation and permissions
- `Forma.Commands.Suggest` — Return at most twenty authorized matching paths in byte order without invoking handlers.

## config.read

- `Forma.Config.Get` — Read a dotted path from the immutable startup snapshot
- `Forma.Config.Has` — Test visible snapshot membership

## connections.admit

- `Forma.Connections.IsAllowed` — Ask destination policy for a whitelist decision
- `Forma.Connections.Request` — Poll or create an admission ticket for this session and destination
- `Forma.Connections.Decide` — Resolve a pending inbound admission once subject to mandatory host policy and capacity.
- `Forma.Connections.OnRequest` — Deliver an authenticated inbound admission request with requestId, candidate sender and destination payload

## cursor.control

- `Forma.Cursor.SetVisible` — Set pointer visibility while this resource owns modal focus

## damage.read

- `Forma.Damage.OnHit` — Observe validated damage amounts and native source attribution before gameplay health policy.

## database.execute

- `Forma.Database.Execute` — Bind named values to an operator-approved prepared transaction

## debug.trace

- `Forma.Debug.Trace` — Append a copied value to the development trace ring

## effects.play

- `Forma.Effects.Play` — Start a local approved particle effect until natural end or unsubscribe.
- `Forma.Effects.Attach` — Attach local particles to a permitted socket until unsubscribe or stream exit.

## entities.create

- `Forma.Entities.Create` — Spawn an approved loaded prefab at a clear pose

## entities.destroy

- `Forma.Entities.Destroy` — Remove an owned entity and detach children preserving world pose

## entities.edit

- `Forma.Entities.SetTransform` — Move an owned root with collision sweep
- `Forma.Entities.Configure` — Atomically replace visibility, collision and public portable metadata of an owned prop

## entities.local

- `Forma.Entities.CreateLocal` — Create a local noncolliding decoration
- `Forma.Entities.ReleaseLocal` — Remove only a local decoration owned by this resource

## entities.read

- `Forma.Entities.Find` — Resolve a visible ID for this map epoch
- `Forma.Entities.GetInfo` — Read owner package, asset and current world transform in one snapshot.
- `Forma.Entities.Query` — Search loaded visible entity origins within 1 to 100 metres

## environment.control

- `Forma.Environment.Set` — Set solar hour in [0,24) and a registered map weather preset together for this instance.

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

## exports.call

- `Forma.Exports.Call` — Resolve a running direct dependency and relay its validated result by value
- `Forma.Exports.Has` — Return false for missing, invisible or stopped providers
- `Forma.Exports.Request` — Queue an asynchronous dependency request for next tick

## exports.register

- `Forma.Exports.Register` — Publish a synchronous handler to declared dependents
- `Forma.Exports.Unregister` — Withdraw this provider's name before the next lookup
- `Forma.Exports.RegisterAsync` — Register one deferred responder sharing the provider name registry

## files.read

- `Forma.Files.Read` — Read bounded UTF-8 text below private data storage for the current role.

## files.write

- `Forma.Files.Write` — Atomically replace private text via a same-directory temporary file

## health.control

- `Forma.Health.Set` — Replace health within inclusive bounds

## health.read

- `Forma.Health.Get` — Read latest replicated health in points from zero to one hundred.

## http.request

- `Forma.HTTP.Request` — POST a JSON value to a configured HTTPS endpoint

## hud.control

- `Forma.HUD.SetVisible` — Request visibility of the local gameplay overlay

## identity.read

- `Forma.Identity.Resolve` — Resolve a connected participant to a publisher-scoped opaque account ID without personal profile data.

## input.bind

- `Forma.Input.Register` — Register a resource action with keyboard and controller defaults
- `Forma.Input.Rebind` — Save both device mappings for this local profile after checking reserved shortcuts.
- `Forma.Input.PushContext` — Push an exclusive context of owned action names below system UI

## instances.control

- `Forma.Instances.Move` — Move an admitted player to a free default spawn and reset old replication visibility atomically.

## instances.create

- `Forma.Instances.Create` — Allocate an isolated simulation of a preloaded map with no initial members.

## interactions.register

- `Forma.Interactions.Register` — Offer a named action within a positive radius in metres
- `Forma.Interactions.SetAvailable` — Toggle prompts for this registration
- `Forma.Interactions.Complete` — Finish an active player reservation and deliver complete after final proximity validation.
- `Forma.Interactions.Cancel` — Release a player's active slot and notify the owner with cancel once.
- `Forma.Interactions.Unregister` — Withdraw the prompt and cancel all active reservations before releasing the registration.
- `Forma.Interactions.RegisterProfile` — Attach an authored action to a compatible model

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

## maps.read

- `Forma.Maps.GetInfo` — Read title, tags and revision from an installed map catalog entry.
- `Forma.Maps.Find` — Return all matching loaded anchors ordered by stable anchor ID
- `Forma.Maps.Check` — Return unsatisfied semantic requirements in input order from catalog metadata including unloaded cells

## markers.create

- `Forma.Markers.Create` — Show a local world pin with a plain text caption until unsubscribed or map exit.

## materials.edit

- `Forma.Materials.SetColor` — Override an exposed tint on this client until stream exit or cleanup

## movement.control

- `Forma.Movement.SetMode` — Set the authoritative movement constraint
- `Forma.Movement.Modify` — Acquire one authoritative speed multiplier from 0.1 to 2 until unsubscribe or pawn loss

## navigation.read

- `Forma.Navigation.RequestPath` — Compute a walkable path on loaded navigation data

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

## physics.read

- `Forma.Physics.Raycast` — Return the nearest blocking hit along the closed world segment against loaded collision.
- `Forma.Physics.Overlap` — Return unique loaded colliders intersecting the box in ID order.

## player.control

- `Forma.Player.RequestTeleport` — Move the authoritative pawn only to a loaded collision-free pose in this instance

## player.read

- `Forma.Player.GetLocal` — Resolve the primary local participant after login
- `Forma.Player.GetInfo` — Snapshot identity and current pawn pose
- `Forma.Players.List` — List connected IDs in join order for this instance
- `Forma.Players.Find` — Resolve an online visible participant within this instance

## previews.create

- `Forma.Previews.Create` — Render a prop or mannequin in an isolated viewport
- `Forma.Previews.Apply` — Apply a composed texture to one visible material slot of this preview only.
- `Forma.Previews.ShowDesign` — Validate against preview rig and render the portable design in isolation

## replication.control

- `Forma.Replication.SetVisible` — Replace visibility allowlist for an owned entity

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

## session.read

- `Forma.Session.Get` — Snapshot the current session identity, host mode and active flag.
- `Forma.Session.OnChange` — Observe activation and deactivation transitions after subscribing

## spawns.read

- `Forma.Spawns.Find` — Filter matching loaded spawn anchors to unoccupied pawn volumes in ID order

## state.read

- `Forma.State.Subscribe` — Receive the current value next tick if present then newer snapshots

## state.write

- `Forma.State.Set` — Publish a resource key to its instance replicas with increasing server revision

## storage.migrate

- `Forma.Storage.Migrate` — Advance the partition schema by exactly one with conditional writes under an exclusive migration lock.

## storage.read

- `Forma.Storage.Read` — Read a committed record and revision asynchronously

## storage.write

- `Forma.Storage.Write` — Compare the expected revision and replace the value atomically
- `Forma.Storage.Transaction` — Commit distinct keys in this partition together if every revision matches

## subscriptions.remove

- `Forma.Subscriptions.Unsubscribe` — Remove an owned subscription of any kind including input, zones and message handlers before subsequent delivery.

## tasks

- `Forma.Tasks.Cancel` — Request cancellation before commit

## textures.create

- `Forma.Textures.Compose` — Composite one to eight loaded approved equal-size images bottom to top using source-over into a transient texture.

## timers

- `Forma.Timers.SetTimeout` — Schedule one callback on the first eligible tick
- `Forma.Timers.SetInterval` — Repeat on fixed deadlines
- `Forma.Timers.Clear` — Invalidate a live owned timer and suppress later firings
- `Forma.Timers.IsActive` — Report whether this state can still receive a firing

## travel.transfer

- `Forma.Travel.Transfer` — Redeem a bound ticket and transfer the active character to a destination semantic anchor

## ui.create

- `Forma.UI.Confirm` — Ask a modal yes or no question
- `Forma.UI.Select` — Display ordered labels
- `Forma.UI.Progress` — Create a non-modal bar with initial fraction in [0,1].
- `Forma.UI.Update` — Replace the fraction on an owned progress bar without dismissing it.
- `Forma.UI.Destroy` — Dispose an owned bar, preview or web surface and release its focus and listeners

## vehicles.control

- `Forma.Vehicles.Enter` — Reserve and occupy a free one-based seat for a nearby unseated participant atomically.
- `Forma.Vehicles.Exit` — Release the occupied seat only after locating a clear adjacent exit point.
- `Forma.Vehicles.SetEngine` — Change propulsion availability on an owned vehicle without assigning a driver.
- `Forma.Vehicles.Configure` — Replace lights, door set and approved paint on an owned vehicle

## vehicles.create

- `Forma.Vehicles.Create` — Spawn an owned vehicle prefab with vacant indexed seats and engine off after clearance checks.

## vehicles.read

- `Forma.Vehicles.GetState` — Read ordered seats, engine flag and scalar speed in metres per second.

## voice.control

- `Forma.Voice.SetProximity` — Set an instance distance cap from zero to 100 metres
- `Forma.Voice.SetChannel` — Move the participant to one authorized instance channel

## weapons.control

- `Forma.Weapons.Equip` — Check loadout entitlement and replace the active weapon with its authored ammo state.
- `Forma.Weapons.Fire` — Validate cooldown, aim cone and ammo before tracing a normalized direction from the authoritative muzzle

## webui.create

- `Forma.WebUI.Create` — Load a declared local HTML entry into a hidden isolated surface
- `Forma.WebUI.Open` — Show the surface and optionally acquire exclusive gameplay input focus atomically.
- `Forma.WebUI.Close` — Hide without losing document state

## webui.message

- `Forma.WebUI.Send` — Post one copied event to this view's listeners in FIFO order.
- `Forma.WebUI.On` — Bind one handler per inbound topic for posts or requests
- `Forma.WebUI.Request` — Ask the page handler for one result with a five second deadline.
- `Forma.WebUI.OnReady` — Queue one ready callback for the current navigation even if already loaded

## world.read

- `Forma.World.GetInfo` — Snapshot map ID, load epoch, solar hours and active weather preset for this instance.

## zones.register

- `Forma.Zones.Register` — Track pawn origins in the inclusive box

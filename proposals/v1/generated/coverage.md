# Proposal coverage

This matrix concerns target roles. For the reviewed 0.1 bindings see [native evidence](../../../specs/native-compatibility.md). Pending means unknown. Missing binding count is null until inventory is complete. Fixture IDs denote planned tests only. See [decisions](../DECISIONS.md).

- namespaces `90`
- types `432`
- handles `16`
- aliases `11`
- enums `31`
- callbacks `133`
- capabilities `131`
- functions `284`
- snippets `284`
- examples `35`
- fixtures `82`
- milestone `{"0.1.0": 11, "0.11.0": 11, "0.2.0": 23, "0.3.0": 38, "0.4.0": 51, "0.5.0": 23, "0.6.0": 18, "0.7.0": 16, "0.8.0": 82, "0.9.0": 11}`
- nativeStatus `{"pending": 284}`
- status `{"proposed": 273, "stable": 11}`
- environments `{"client": 174, "server": 213, "standalone": 263}`
- baselineSourceBindings `11`
- existingBindings `0`
- missingEvidence `284`
- mismatchCount `0`
- verifiedBindings `0`
- missingBindings `null`
- confirmedUnavailable `0`
- mismatches `{}`

API | Target | Grant | Roles | Design | Native | Docs | Test
---|---|---|---|---|---|---|---
Forma.AI.Move | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | static only
Forma.AI.Order | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | static only
Forma.AI.Perception | 0.8.0 | ai.read | standalone, server | proposed | pending | generated | static only
Forma.AI.SetBehaviour | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | static only
Forma.AI.SetRelation | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | static only
Forma.AI.Spawn | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | static only
Forma.Animation.Control | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | static only
Forma.Animation.GetState | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | static only
Forma.Animation.Play | 0.3.0 | animation.play | standalone, client | proposed | pending | generated | static only
Forma.Animation.PlayMontage | 0.4.0 | animation.play | standalone, client | proposed | pending | generated | static only
Forma.Animation.PlayOn | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | creator-look
Forma.Animation.SetPose | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | static only
Forma.Appearance.Apply | 0.8.0 | appearance.edit | standalone, server | proposed | pending | generated | static only
Forma.Appearance.GetProfile | 0.8.0 | appearance.read | standalone, client, server | proposed | pending | generated | static only
Forma.Appearance.GetSchema | 0.3.0 | appearance.read | standalone, client, server | proposed | pending | generated | static only
Forma.Appearance.Set | 0.3.0 | appearance.edit | standalone, server | proposed | pending | generated | static only
Forma.Assets.GetInfo | 0.9.0 | assets.read | standalone, client, server | proposed | pending | generated | static only
Forma.Assets.Load | 0.9.0 | assets.load | standalone, client, server | proposed | pending | generated | audit-50
Forma.Assets.Unload | 0.9.0 | assets.load | standalone, client, server | proposed | pending | generated | static only
Forma.Attachments.Attach | 0.8.0 | attachments.edit | standalone, server | proposed | pending | generated | static only
Forma.Attachments.Bind | 0.8.0 | attachments.edit | standalone, server | proposed | pending | generated | static only
Forma.Attachments.Detach | 0.8.0 | attachments.edit | standalone, server | proposed | pending | generated | static only
Forma.Attachments.GetParent | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | static only
Forma.Attributes.Get | 0.4.0 | attributes.read | standalone, client, server | proposed | pending | generated | static only
Forma.Attributes.Modify | 0.4.0 | attributes.edit | standalone, server | proposed | pending | generated | static only
Forma.Attributes.Set | 0.4.0 | attributes.edit | standalone, server | proposed | pending | generated | static only
Forma.Audio.Attach | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | static only
Forma.Audio.Control | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | static only
Forma.Audio.Play | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | static only
Forma.Audio.PlayLocal | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | static only
Forma.Audio.PlayLoop | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | static only
Forma.Audio.SetGroup | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | static only
Forma.Audio.SetVolume | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | static only
Forma.Audio.Stop | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | static only
Forma.Camera.Attach | 0.8.0 | camera.control | standalone, client | proposed | pending | generated | static only
Forma.Camera.Blend | 0.3.0 | camera.control | standalone, client | proposed | pending | generated | static only
Forma.Camera.Create | 0.3.0 | camera.control | standalone, client | proposed | pending | generated | static only
Forma.Camera.Destroy | 0.8.0 | camera.control | standalone, client | proposed | pending | generated | static only
Forma.Camera.Effect | 0.8.0 | camera.control | standalone, client | proposed | pending | generated | static only
Forma.Camera.Follow | 0.3.0 | camera.control | standalone, client | proposed | pending | generated | static only
Forma.Camera.Restore | 0.3.0 | camera.control | standalone, client | proposed | pending | generated | static only
Forma.Camera.SetFov | 0.8.0 | camera.control | standalone, client | proposed | pending | generated | static only
Forma.Character.Create | 0.6.0 | character.control | standalone, server | proposed | pending | generated | static only
Forma.Character.Get | 0.3.0 | character.read | standalone, client, server | proposed | pending | generated | static only
Forma.Character.List | 0.6.0 | character.read | standalone, server | proposed | pending | generated | static only
Forma.Character.Respawn | 0.4.0 | character.control | standalone, server | proposed | pending | generated | static only
Forma.Character.Save | 0.6.0 | character.control | standalone, server | proposed | pending | generated | static only
Forma.Character.Select | 0.3.0 | character.control | standalone, server | proposed | pending | generated | static only
Forma.Cinematics.Play | 0.9.0 | cinematics.play | standalone, client | proposed | pending | generated | static only
Forma.Clothing.ApplyDesign | 0.8.0 | clothing.edit | standalone, server | proposed | pending | generated | static only
Forma.Clothing.Equip | 0.3.0 | clothing.edit | standalone, server | proposed | pending | generated | static only
Forma.Clothing.IsCompatible | 0.3.0 | clothing.read | standalone, client, server | proposed | pending | generated | static only
Forma.Clothing.SetLayer | 0.8.0 | clothing.edit | standalone, server | proposed | pending | generated | creator-layer
Forma.Clothing.Unequip | 0.8.0 | clothing.edit | standalone, server | proposed | pending | generated | static only
Forma.Clothing.ValidateDesign | 0.8.0 | clothing.read | standalone, client, server | proposed | pending | generated | static only
Forma.Commands.Execute | 0.1.0 | commands | standalone, client, server | stable | pending | generated | core-39
Forma.Commands.Register | 0.1.0 | commands | standalone, client, server | stable | pending | generated | core-38
Forma.Commands.Suggest | 0.2.0 | commands | standalone, client, server | proposed | pending | generated | core-27
Forma.Commands.Unregister | 0.1.0 | commands | standalone, client, server | stable | pending | generated | static only
Forma.Components.Add | 0.8.0 | components.add | standalone, server | proposed | pending | generated | creator-composition
Forma.Components.Remove | 0.8.0 | components.add | standalone, server | proposed | pending | generated | static only
Forma.Config.Get | 0.2.0 | config.read | standalone, client, server | proposed | pending | generated | core-17, core-23, core-35, audit-57
Forma.Config.Has | 0.2.0 | config.read | standalone, client, server | proposed | pending | generated | core-18
Forma.Connections.Decide | 0.11.0 | connections.admit | server | proposed | pending | generated | static only
Forma.Connections.IsAllowed | 0.11.0 | connections.admit | server | proposed | pending | generated | static only
Forma.Connections.OnRequest | 0.11.0 | connections.admit | server | proposed | pending | generated | static only
Forma.Connections.Request | 0.11.0 | connections.admit | server | proposed | pending | generated | future-60
Forma.Controls.Restrict | 0.4.0 | controls.limit | standalone, server | proposed | pending | generated | static only
Forma.Cursor.SetVisible | 0.5.0 | cursor.control | standalone, client | proposed | pending | generated | static only
Forma.Damage.Apply | 0.8.0 | damage.apply | standalone, server | proposed | pending | generated | creator-veto, creator-immutable
Forma.Damage.OnHit | 0.8.0 | damage.read | standalone, server | proposed | pending | generated | static only
Forma.Database.Execute | 0.6.0 | database.execute | server | proposed | pending | generated | static only
Forma.Debug.Trace | 0.2.0 | debug.trace | standalone, client, server | proposed | pending | generated | core-31
Forma.Drawing.Submit | 0.8.0 | drawing.submit | standalone, client | proposed | pending | generated | static only
Forma.Effects.Attach | 0.8.0 | effects.play | standalone, client | proposed | pending | generated | static only
Forma.Effects.Play | 0.8.0 | effects.play | standalone, client | proposed | pending | generated | static only
Forma.Entities.Configure | 0.4.0 | entities.edit | standalone, server | proposed | pending | generated | static only
Forma.Entities.Create | 0.4.0 | entities.create | standalone, server | proposed | pending | generated | static only
Forma.Entities.CreateLocal | 0.4.0 | entities.local | standalone, client | proposed | pending | generated | static only
Forma.Entities.CreatePersistent | 0.6.0 | entities.create | standalone, server | proposed | pending | generated | static only
Forma.Entities.Destroy | 0.4.0 | entities.destroy | standalone, server | proposed | pending | generated | static only
Forma.Entities.Find | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | static only
Forma.Entities.GetInfo | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | audit-43
Forma.Entities.Query | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | static only
Forma.Entities.ReleaseLocal | 0.4.0 | entities.local | standalone, client | proposed | pending | generated | static only
Forma.Entities.RequestControl | 0.7.0 | entities.control | standalone, server | proposed | pending | generated | static only
Forma.Entities.ResolvePersistent | 0.6.0 | entities.read | standalone, server | proposed | pending | generated | static only
Forma.Entities.SetTransform | 0.4.0 | entities.edit | standalone, server | proposed | pending | generated | static only
Forma.Environment.Set | 0.4.0 | environment.control | standalone, server | proposed | pending | generated | static only
Forma.Environment.SetSurface | 0.9.0 | environment.control | standalone, server | proposed | pending | generated | static only
Forma.Events.Emit | 0.2.0 | events.emit | standalone, client, server | proposed | pending | generated | core-04, core-05, core-06, core-20, audit-52, audit-53, audit-54, audit-55
Forma.Events.Off | 0.2.0 | events.subscribe | standalone, client, server | proposed | pending | generated | core-03, core-34
Forma.Events.On | 0.2.0 | events.subscribe | standalone, client, server | proposed | pending | generated | core-01
Forma.Events.Once | 0.2.0 | events.subscribe | standalone, client, server | proposed | pending | generated | core-02
Forma.Events.Publish | 0.3.0 | events.publish | standalone, client, server | proposed | pending | generated | future-63
Forma.Events.Subscribe | 0.3.0 | events.receive | standalone, client, server | proposed | pending | generated | static only
Forma.Experience.GetInfo | 0.3.0 | experience.read | standalone, client, server | proposed | pending | generated | static only
Forma.Exports.Call | 0.2.0 | exports.call | standalone, client, server | proposed | pending | generated | core-09, core-10, core-11, core-22, core-32, core-33, audit-59
Forma.Exports.Has | 0.2.0 | exports.call | standalone, client, server | proposed | pending | generated | core-12
Forma.Exports.Register | 0.2.0 | exports.register | standalone, client, server | proposed | pending | generated | core-07
Forma.Exports.RegisterAsync | 0.6.0 | exports.register | standalone, client, server | proposed | pending | generated | static only
Forma.Exports.Request | 0.6.0 | exports.call | standalone, client, server | proposed | pending | generated | static only
Forma.Exports.Unregister | 0.2.0 | exports.register | standalone, client, server | proposed | pending | generated | core-08
Forma.Features.Get | 0.3.0 | features.read | standalone, client, server | proposed | pending | generated | static only
Forma.Features.Register | 0.3.0 | features.provide | standalone, client, server | proposed | pending | generated | creator-fallback
Forma.Files.Read | 0.6.0 | files.read | standalone, client, server | proposed | pending | generated | static only
Forma.Files.Write | 0.6.0 | files.write | standalone, client, server | proposed | pending | generated | static only
Forma.Game.GetState | 0.3.0 | game.read | standalone, client, server | proposed | pending | generated | static only
Forma.Game.SetPhase | 0.3.0 | game.control | standalone, server | proposed | pending | generated | static only
Forma.HTTP.Request | 0.6.0 | http.request | server | proposed | pending | generated | static only
Forma.HUD.SetVisible | 0.5.0 | hud.control | standalone, client | proposed | pending | generated | static only
Forma.Health.Get | 0.3.0 | health.read | standalone, client, server | proposed | pending | generated | static only
Forma.Health.GetState | 0.8.0 | health.read | standalone, client, server | proposed | pending | generated | static only
Forma.Health.Recover | 0.8.0 | health.control | standalone, server | proposed | pending | generated | static only
Forma.Health.Set | 0.3.0 | health.control | standalone, server | proposed | pending | generated | static only
Forma.Hooks.After | 0.4.0 | hooks.after | standalone, client, server | proposed | pending | generated | creator-after
Forma.Hooks.Before | 0.4.0 | hooks.before | standalone, client, server | proposed | pending | generated | creator-protected
Forma.Hooks.Remove | 0.4.0 | hooks.remove | standalone, client, server | proposed | pending | generated | static only
Forma.Hooks.Replace | 0.4.0 | hooks.replace | standalone, client, server | proposed | pending | generated | creator-replace
Forma.IK.SetTarget | 0.8.0 | ik.control | standalone, client | proposed | pending | generated | static only
Forma.Identity.Resolve | 0.11.0 | identity.read | server | proposed | pending | generated | static only
Forma.Input.PushContext | 0.3.0 | input.bind | standalone, client | proposed | pending | generated | static only
Forma.Input.Rebind | 0.3.0 | input.bind | standalone, client | proposed | pending | generated | static only
Forma.Input.Register | 0.3.0 | input.bind | standalone, client | proposed | pending | generated | static only
Forma.Instances.Create | 0.7.0 | instances.create | server | proposed | pending | generated | static only
Forma.Instances.Move | 0.7.0 | instances.control | server | proposed | pending | generated | static only
Forma.Interactions.Cancel | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | static only
Forma.Interactions.Complete | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | audit-44
Forma.Interactions.GetSlots | 0.8.0 | interactions.read | standalone, client, server | proposed | pending | generated | static only
Forma.Interactions.Register | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | static only
Forma.Interactions.RegisterProfile | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | static only
Forma.Interactions.Release | 0.8.0 | interactions.register | standalone, server | proposed | pending | generated | static only
Forma.Interactions.Reserve | 0.8.0 | interactions.register | standalone, server | proposed | pending | generated | static only
Forma.Interactions.SetAvailable | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | static only
Forma.Interactions.Synchronize | 0.8.0 | interactions.register | standalone, server | proposed | pending | generated | creator-pair
Forma.Interactions.Unregister | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | static only
Forma.Interiors.Enter | 0.9.0 | interiors.control | standalone, server | proposed | pending | generated | static only
Forma.JSON.Decode | 0.6.0 | json.decode | standalone, client, server | proposed | pending | generated | static only
Forma.JSON.Encode | 0.6.0 | json.encode | standalone, client, server | proposed | pending | generated | static only
Forma.Lighting.Apply | 0.8.0 | environment.control | standalone, server | proposed | pending | generated | static only
Forma.Localization.Get | 0.2.0 | localization.read | standalone, client, server | proposed | pending | generated | core-30
Forma.Log.Error | 0.1.0 | log | standalone, client, server | stable | pending | generated | static only
Forma.Log.Info | 0.1.0 | log | standalone, client, server | stable | pending | generated | static only
Forma.Log.Warn | 0.1.0 | log | standalone, client, server | stable | pending | generated | static only
Forma.Log.Write | 0.2.0 | log | standalone, client, server | proposed | pending | generated | core-28
Forma.MapUI.Pin | 0.8.0 | map.markers | standalone, client | proposed | pending | generated | static only
Forma.MapUI.Route | 0.8.0 | map.markers | standalone, client | proposed | pending | generated | static only
Forma.Maps.Check | 0.9.0 | maps.read | standalone, client, server | proposed | pending | generated | static only
Forma.Maps.Find | 0.4.0 | maps.read | standalone, client, server | proposed | pending | generated | static only
Forma.Maps.GetInfo | 0.4.0 | maps.read | standalone, client, server | proposed | pending | generated | static only
Forma.Markers.Create | 0.4.0 | markers.create | standalone, client | proposed | pending | generated | static only
Forma.Materials.SetColor | 0.8.0 | materials.edit | standalone, client | proposed | pending | generated | static only
Forma.Materials.SetTexture | 0.8.0 | materials.edit | standalone, client | proposed | pending | generated | static only
Forma.Math.Convert | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | static only
Forma.Math.Direction | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | static only
Forma.Math.Distance | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | static only
Forma.Math.Interpolate | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | static only
Forma.Math.Normalize | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | static only
Forma.Media.Play | 0.9.0 | media.play | standalone, client | proposed | pending | generated | static only
Forma.Movement.ApplyProfile | 0.8.0 | movement.control | standalone, server | proposed | pending | generated | creator-traversal
Forma.Movement.GetProfile | 0.8.0 | movement.read | standalone, client, server | proposed | pending | generated | static only
Forma.Movement.Modify | 0.3.0 | movement.control | standalone, server | proposed | pending | generated | static only
Forma.Movement.SetMode | 0.3.0 | movement.control | standalone, server | proposed | pending | generated | static only
Forma.Movement.SetVelocity | 0.8.0 | movement.control | standalone, server | proposed | pending | generated | static only
Forma.NativeEvents.Subscribe | 0.3.0 | native.observe | standalone, client, server | proposed | pending | generated | creator-revoke, creator-sample
Forma.Navigation.Project | 0.8.0 | navigation.read | standalone, client, server | proposed | pending | generated | static only
Forma.Navigation.RequestPath | 0.4.0 | navigation.read | standalone, server | proposed | pending | generated | static only
Forma.Network.Broadcast | 0.7.0 | network.server | server | proposed | pending | generated | static only
Forma.Network.On | 0.7.0 | network.receive | standalone, client, server | proposed | pending | generated | static only
Forma.Network.Request | 0.7.0 | network.client | client | proposed | pending | generated | audit-48
Forma.Network.Send | 0.7.0 | network.client | client | proposed | pending | generated | audit-47
Forma.Network.SendTo | 0.7.0 | network.server | server | proposed | pending | generated | static only
Forma.Notifications.Show | 0.5.0 | notifications.show | standalone, client | proposed | pending | generated | static only
Forma.Permissions.Has | 0.2.0 | permissions.check | standalone, client, server | proposed | pending | generated | core-19, core-36, audit-58
Forma.Physics.ApplyForce | 0.4.0 | physics.control | standalone, server | proposed | pending | generated | static only
Forma.Physics.ApplyImpulse | 0.4.0 | physics.control | standalone, server | proposed | pending | generated | static only
Forma.Physics.ApplyTorque | 0.8.0 | physics.control | standalone, server | proposed | pending | generated | static only
Forma.Physics.Configure | 0.8.0 | physics.control | standalone, server | proposed | pending | generated | static only
Forma.Physics.GetState | 0.4.0 | physics.read | standalone, client, server | proposed | pending | generated | static only
Forma.Physics.Overlap | 0.4.0 | physics.read | standalone, client, server | proposed | pending | generated | static only
Forma.Physics.Raycast | 0.4.0 | physics.read | standalone, client, server | proposed | pending | generated | static only
Forma.Physics.Sweep | 0.4.0 | physics.read | standalone, client, server | proposed | pending | generated | creator-physics
Forma.Player.GetInfo | 0.3.0 | player.read | standalone, client, server | proposed | pending | generated | static only
Forma.Player.GetLocal | 0.3.0 | player.read | standalone, client | proposed | pending | generated | static only
Forma.Player.GetPawn | 0.4.0 | player.read | standalone, client, server | proposed | pending | generated | static only
Forma.Player.Possess | 0.4.0 | player.possess | standalone, server | proposed | pending | generated | creator-possession
Forma.Player.RequestTeleport | 0.3.0 | player.control | standalone, server | proposed | pending | generated | audit-42
Forma.Player.Spectate | 0.4.0 | player.possess | standalone, server | proposed | pending | generated | static only
Forma.Players.Find | 0.3.0 | player.read | standalone, client, server | proposed | pending | generated | static only
Forma.Players.List | 0.3.0 | player.read | standalone, server | proposed | pending | generated | static only
Forma.Previews.Apply | 0.8.0 | previews.create | standalone, client | proposed | pending | generated | static only
Forma.Previews.Create | 0.5.0 | previews.create | standalone, client | proposed | pending | generated | static only
Forma.Previews.ShowDesign | 0.8.0 | previews.create | standalone, client | proposed | pending | generated | static only
Forma.Prompts.Show | 0.5.0 | prompts.show | standalone, client | proposed | pending | generated | static only
Forma.Ragdoll.Activate | 0.8.0 | ragdoll.control | standalone, server | proposed | pending | generated | static only
Forma.Ragdoll.Recover | 0.8.0 | ragdoll.control | standalone, server | proposed | pending | generated | static only
Forma.Replication.GetAuthority | 0.7.0 | entities.read | standalone, client, server | proposed | pending | generated | static only
Forma.Replication.SetVisible | 0.7.0 | replication.control | server | proposed | pending | generated | static only
Forma.Resources.GetCurrent | 0.1.0 | resources | standalone, client, server | stable | pending | generated | static only
Forma.Resources.GetDependencies | 0.2.0 | resources | standalone, client, server | proposed | pending | generated | core-26
Forma.Resources.GetInfo | 0.3.0 | resources | standalone, client, server | proposed | pending | generated | static only
Forma.Resources.GetState | 0.1.0 | resources | standalone, client, server | stable | pending | generated | core-40
Forma.Resources.IsRunning | 0.1.0 | resources | standalone, client, server | stable | pending | generated | static only
Forma.Resources.OnDependency | 0.3.0 | resources | standalone, client, server | proposed | pending | generated | static only
Forma.Resources.OnStart | 0.1.0 | resources | standalone, client, server | stable | pending | generated | static only
Forma.Resources.OnStop | 0.1.0 | resources | standalone, client, server | stable | pending | generated | core-41
Forma.Runtime.GetInfo | 0.2.0 | runtime.read | standalone, client, server | proposed | pending | generated | core-24
Forma.Runtime.HasCapability | 0.2.0 | runtime.read | standalone, client, server | proposed | pending | generated | core-25
Forma.Runtime.OnReadiness | 0.3.0 | runtime.read | standalone, client | proposed | pending | generated | static only
Forma.Screen.GetMetrics | 0.5.0 | screen.read | standalone, client | proposed | pending | generated | static only
Forma.Screen.GetSize | 0.5.0 | screen.read | standalone, client | proposed | pending | generated | static only
Forma.Screen.Project | 0.5.0 | screen.read | standalone, client | proposed | pending | generated | static only
Forma.Secrets.Get | 0.6.0 | secrets.read | server | proposed | pending | generated | static only
Forma.Server.GetInfo | 0.7.0 | server.read | server | proposed | pending | generated | static only
Forma.Server.OnConnection | 0.7.0 | server.read | server | proposed | pending | generated | static only
Forma.Session.Get | 0.7.0 | session.read | standalone, client, server | proposed | pending | generated | static only
Forma.Session.OnChange | 0.7.0 | session.read | standalone, client, server | proposed | pending | generated | static only
Forma.Settings.Get | 0.5.0 | settings.private | standalone, client | proposed | pending | generated | static only
Forma.Settings.Set | 0.5.0 | settings.private | standalone, client | proposed | pending | generated | creator-private
Forma.Spawns.Find | 0.4.0 | spawns.read | standalone, server | proposed | pending | generated | static only
Forma.State.Set | 0.7.0 | state.write | standalone, server | proposed | pending | generated | static only
Forma.State.Subscribe | 0.7.0 | state.read | standalone, client, server | proposed | pending | generated | static only
Forma.Storage.Migrate | 0.6.0 | storage.migrate | standalone, server | proposed | pending | generated | static only
Forma.Storage.Read | 0.6.0 | storage.read | standalone, server | proposed | pending | generated | static only
Forma.Storage.Transaction | 0.6.0 | storage.write | standalone, server | proposed | pending | generated | audit-46
Forma.Storage.Write | 0.6.0 | storage.write | standalone, server | proposed | pending | generated | static only
Forma.Streaming.GetRegion | 0.9.0 | world.read | standalone, client, server | proposed | pending | generated | static only
Forma.Streaming.Request | 0.9.0 | streaming.load | standalone, client, server | proposed | pending | generated | static only
Forma.Subscriptions.Unsubscribe | 0.3.0 | subscriptions.remove | standalone, client, server | proposed | pending | generated | static only
Forma.Tags.Add | 0.4.0 | entities.edit | standalone, server | proposed | pending | generated | static only
Forma.Tags.Get | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | static only
Forma.Tasks.Cancel | 0.2.0 | tasks | standalone, client, server | proposed | pending | generated | core-29
Forma.Tasks.Defer | 0.3.0 | tasks | standalone, client, server | proposed | pending | generated | static only
Forma.Textures.Compose | 0.8.0 | textures.create | standalone, client | proposed | pending | generated | static only
Forma.Time.Get | 0.3.0 | time.read | standalone, client, server | proposed | pending | generated | static only
Forma.Time.SetScale | 0.3.0 | time.control | standalone, server | proposed | pending | generated | static only
Forma.Timers.Clear | 0.2.0 | timers | standalone, client, server | proposed | pending | generated | core-15
Forma.Timers.IsActive | 0.2.0 | timers | standalone, client, server | proposed | pending | generated | core-16
Forma.Timers.SetInterval | 0.2.0 | timers | standalone, client, server | proposed | pending | generated | core-14, core-21, audit-56
Forma.Timers.SetTimeout | 0.2.0 | timers | standalone, client, server | proposed | pending | generated | core-13, core-37
Forma.Travel.Resolve | 0.11.0 | travel.transfer | server | proposed | pending | generated | creator-destination
Forma.Travel.Transfer | 0.11.0 | travel.transfer | server | proposed | pending | generated | audit-51, future-61, future-62
Forma.UI.Confirm | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | static only
Forma.UI.Destroy | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | static only
Forma.UI.Focus | 0.5.0 | ui.focus | standalone, client | proposed | pending | generated | static only
Forma.UI.Progress | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | static only
Forma.UI.Select | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | static only
Forma.UI.Update | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | static only
Forma.VehicleHandling.Apply | 0.8.0 | vehicles.tune | standalone, server | proposed | pending | generated | creator-handling
Forma.VehicleHandling.Get | 0.8.0 | vehicles.read | standalone, client, server | proposed | pending | generated | static only
Forma.Vehicles.Configure | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | static only
Forma.Vehicles.Create | 0.8.0 | vehicles.create | standalone, server | proposed | pending | generated | static only
Forma.Vehicles.Enter | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | audit-49
Forma.Vehicles.Exit | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | static only
Forma.Vehicles.GetSpec | 0.8.0 | vehicles.read | standalone, client, server | proposed | pending | generated | static only
Forma.Vehicles.GetState | 0.8.0 | vehicles.read | standalone, client, server | proposed | pending | generated | static only
Forma.Vehicles.Repair | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | static only
Forma.Vehicles.SetEngine | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | static only
Forma.Vehicles.SetEquipment | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | static only
Forma.Vehicles.Telemetry | 0.8.0 | vehicles.read | standalone, client, server | proposed | pending | generated | static only
Forma.Voice.Activity | 0.11.0 | voice.activity | standalone, client | proposed | pending | generated | creator-voice
Forma.Voice.Effect | 0.11.0 | voice.effects | standalone, client | proposed | pending | generated | static only
Forma.Voice.SetChannel | 0.11.0 | voice.control | server | proposed | pending | generated | static only
Forma.Voice.SetProximity | 0.11.0 | voice.control | server | proposed | pending | generated | static only
Forma.Weapons.Configure | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | static only
Forma.Weapons.Equip | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | static only
Forma.Weapons.Fire | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | static only
Forma.Weapons.GetState | 0.8.0 | weapons.read | standalone, client, server | proposed | pending | generated | static only
Forma.Weapons.Reload | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | static only
Forma.Weapons.SetReserve | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | static only
Forma.Weather.Transition | 0.8.0 | environment.control | standalone, server | proposed | pending | generated | static only
Forma.WebUI.Close | 0.5.0 | webui.create | standalone, client | proposed | pending | generated | static only
Forma.WebUI.Create | 0.5.0 | webui.create | standalone, client | proposed | pending | generated | static only
Forma.WebUI.Mount | 0.8.0 | webui.mount | standalone, client | proposed | pending | generated | static only
Forma.WebUI.On | 0.5.0 | webui.message | standalone, client | proposed | pending | generated | static only
Forma.WebUI.OnReady | 0.5.0 | webui.message | standalone, client | proposed | pending | generated | static only
Forma.WebUI.Open | 0.5.0 | webui.create | standalone, client | proposed | pending | generated | static only
Forma.WebUI.Request | 0.5.0 | webui.message | standalone, client | proposed | pending | generated | audit-45
Forma.WebUI.Send | 0.5.0 | webui.message | standalone, client | proposed | pending | generated | static only
Forma.World.GetInfo | 0.4.0 | world.read | standalone, client, server | proposed | pending | generated | static only
Forma.World.SetClock | 0.4.0 | environment.control | standalone, server | proposed | pending | generated | static only
Forma.World.SetGravity | 0.8.0 | environment.control | standalone, server | proposed | pending | generated | static only
Forma.World.Transition | 0.9.0 | world.transition | standalone, server | proposed | pending | generated | static only
Forma.Zones.Register | 0.4.0 | zones.register | standalone, server | proposed | pending | generated | static only

# Proposal coverage

This matrix concerns target roles. For the reviewed 0.1 bindings see [native evidence](../../../specs/native-compatibility.md). Pending means unknown. Missing binding count is null until inventory is complete. Fixture IDs denote planned tests only. See [decisions](../DECISIONS.md).

- namespaces `90`
- types `637`
- handles `16`
- aliases `11`
- enums `33`
- callbacks `217`
- capabilities `138`
- functions `351`
- snippets `351`
- examples `51`
- fixtures `784`
- milestone `{"0.1.0": 11, "0.11.0": 13, "0.2.0": 23, "0.3.0": 41, "0.4.0": 57, "0.5.0": 32, "0.6.0": 27, "0.7.0": 22, "0.8.0": 111, "0.9.0": 14}`
- nativeStatus `{"pending": 351}`
- status `{"proposed": 340, "stable": 11}`
- environments `{"client": 214, "server": 258, "standalone": 324}`
- baselineSourceBindings `11`
- existingBindings `0`
- missingEvidence `351`
- mismatchCount `0`
- verifiedBindings `0`
- missingBindings `null`
- confirmedUnavailable `0`
- mismatches `{}`

API | Target | Grant | Roles | Design | Native | Docs | Test
---|---|---|---|---|---|---|---
Forma.AI.GetState | 0.8.0 | ai.read | standalone, server | proposed | pending | generated | accept-AI.GetState, reject-AI.GetState
Forma.AI.Move | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | accept-AI.Move, reject-AI.Move
Forma.AI.Order | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | accept-AI.Order, reject-AI.Order
Forma.AI.OrderGroup | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | accept-AI.OrderGroup, reject-AI.OrderGroup
Forma.AI.Perception | 0.8.0 | ai.read | standalone, server | proposed | pending | generated | accept-AI.Perception, reject-AI.Perception
Forma.AI.SetBehaviour | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | accept-AI.SetBehaviour, reject-AI.SetBehaviour
Forma.AI.SetRelation | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | accept-AI.SetRelation, reject-AI.SetRelation
Forma.AI.Spawn | 0.8.0 | ai.control | standalone, server | proposed | pending | generated | accept-AI.Spawn, reject-AI.Spawn
Forma.Animation.Control | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | accept-Animation.Control, reject-Animation.Control
Forma.Animation.GetClip | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | accept-Animation.GetClip, reject-Animation.GetClip
Forma.Animation.GetState | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | accept-Animation.GetState, reject-Animation.GetState
Forma.Animation.List | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | accept-Animation.List, reject-Animation.List
Forma.Animation.Play | 0.3.0 | animation.play | standalone, client | proposed | pending | generated | accept-Animation.Play, reject-Animation.Play
Forma.Animation.PlayMontage | 0.4.0 | animation.play | standalone, client | proposed | pending | generated | accept-Animation.PlayMontage, reject-Animation.PlayMontage
Forma.Animation.PlayOn | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | creator-look, accept-Animation.PlayOn, reject-Animation.PlayOn
Forma.Animation.SetPose | 0.8.0 | animation.play | standalone, client | proposed | pending | generated | accept-Animation.SetPose, reject-Animation.SetPose
Forma.Appearance.Apply | 0.8.0 | appearance.edit | standalone, server | proposed | pending | generated | accept-Appearance.Apply, reject-Appearance.Apply
Forma.Appearance.GetProfile | 0.8.0 | appearance.read | standalone, client, server | proposed | pending | generated | accept-Appearance.GetProfile, reject-Appearance.GetProfile
Forma.Appearance.GetSchema | 0.3.0 | appearance.read | standalone, client, server | proposed | pending | generated | accept-Appearance.GetSchema, reject-Appearance.GetSchema
Forma.Appearance.ListBodies | 0.8.0 | appearance.read | standalone, client, server | proposed | pending | generated | accept-Appearance.ListBodies, reject-Appearance.ListBodies
Forma.Appearance.Set | 0.3.0 | appearance.edit | standalone, server | proposed | pending | generated | accept-Appearance.Set, reject-Appearance.Set
Forma.Assets.GetInfo | 0.9.0 | assets.read | standalone, client, server | proposed | pending | generated | accept-Assets.GetInfo, reject-Assets.GetInfo
Forma.Assets.List | 0.9.0 | assets.read | standalone, client, server | proposed | pending | generated | accept-Assets.List, reject-Assets.List
Forma.Assets.Load | 0.9.0 | assets.load | standalone, client, server | proposed | pending | generated | audit-50, accept-Assets.Load, reject-Assets.Load
Forma.Assets.Unload | 0.9.0 | assets.load | standalone, client, server | proposed | pending | generated | accept-Assets.Unload, reject-Assets.Unload
Forma.Attachments.Attach | 0.8.0 | attachments.edit | standalone, server | proposed | pending | generated | accept-Attachments.Attach, reject-Attachments.Attach
Forma.Attachments.Bind | 0.8.0 | attachments.edit | standalone, server | proposed | pending | generated | accept-Attachments.Bind, reject-Attachments.Bind
Forma.Attachments.Detach | 0.8.0 | attachments.edit | standalone, server | proposed | pending | generated | accept-Attachments.Detach, reject-Attachments.Detach
Forma.Attachments.GetParent | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | accept-Attachments.GetParent, reject-Attachments.GetParent
Forma.Attributes.Get | 0.4.0 | attributes.read | standalone, client, server | proposed | pending | generated | accept-Attributes.Get, reject-Attributes.Get
Forma.Attributes.Modify | 0.4.0 | attributes.edit | standalone, server | proposed | pending | generated | accept-Attributes.Modify, reject-Attributes.Modify
Forma.Attributes.Set | 0.4.0 | attributes.edit | standalone, server | proposed | pending | generated | accept-Attributes.Set, reject-Attributes.Set
Forma.Audio.Attach | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.Attach, reject-Audio.Attach
Forma.Audio.Control | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.Control, reject-Audio.Control
Forma.Audio.GetState | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.GetState, reject-Audio.GetState
Forma.Audio.Play | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.Play, reject-Audio.Play
Forma.Audio.PlayLocal | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.PlayLocal, reject-Audio.PlayLocal
Forma.Audio.PlayLoop | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.PlayLoop, reject-Audio.PlayLoop
Forma.Audio.Playlist | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.Playlist, reject-Audio.Playlist
Forma.Audio.Seek | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.Seek, reject-Audio.Seek
Forma.Audio.SetGroup | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.SetGroup, reject-Audio.SetGroup
Forma.Audio.SetVolume | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.SetVolume, reject-Audio.SetVolume
Forma.Audio.Stop | 0.8.0 | audio.play | standalone, client | proposed | pending | generated | accept-Audio.Stop, reject-Audio.Stop
Forma.Camera.Attach | 0.8.0 | camera.control | standalone, client | proposed | pending | generated | accept-Camera.Attach, reject-Camera.Attach
Forma.Camera.Blend | 0.3.0 | camera.control | standalone, client | proposed | pending | generated | accept-Camera.Blend, reject-Camera.Blend
Forma.Camera.Create | 0.3.0 | camera.control | standalone, client | proposed | pending | generated | accept-Camera.Create, reject-Camera.Create
Forma.Camera.Destroy | 0.8.0 | camera.control | standalone, client | proposed | pending | generated | accept-Camera.Destroy, reject-Camera.Destroy
Forma.Camera.Effect | 0.8.0 | camera.control | standalone, client | proposed | pending | generated | accept-Camera.Effect, reject-Camera.Effect
Forma.Camera.Follow | 0.3.0 | camera.control | standalone, client | proposed | pending | generated | accept-Camera.Follow, reject-Camera.Follow
Forma.Camera.GetState | 0.8.0 | camera.control | standalone, client | proposed | pending | generated | accept-Camera.GetState, reject-Camera.GetState
Forma.Camera.Restore | 0.3.0 | camera.control | standalone, client | proposed | pending | generated | accept-Camera.Restore, reject-Camera.Restore
Forma.Camera.SetFov | 0.8.0 | camera.control | standalone, client | proposed | pending | generated | accept-Camera.SetFov, reject-Camera.SetFov
Forma.Character.Create | 0.6.0 | character.control | standalone, server | proposed | pending | generated | accept-Character.Create, reject-Character.Create
Forma.Character.Delete | 0.6.0 | character.control | standalone, server | proposed | pending | generated | accept-Character.Delete, reject-Character.Delete
Forma.Character.Get | 0.3.0 | character.read | standalone, client, server | proposed | pending | generated | accept-Character.Get, reject-Character.Get
Forma.Character.GetSaved | 0.6.0 | character.read | standalone, server | proposed | pending | generated | accept-Character.GetSaved, reject-Character.GetSaved
Forma.Character.List | 0.6.0 | character.read | standalone, server | proposed | pending | generated | accept-Character.List, reject-Character.List
Forma.Character.Respawn | 0.4.0 | character.control | standalone, server | proposed | pending | generated | accept-Character.Respawn, reject-Character.Respawn
Forma.Character.Save | 0.6.0 | character.control | standalone, server | proposed | pending | generated | accept-Character.Save, reject-Character.Save
Forma.Character.Select | 0.3.0 | character.control | standalone, server | proposed | pending | generated | accept-Character.Select, reject-Character.Select
Forma.Cinematics.Play | 0.9.0 | cinematics.play | standalone, client | proposed | pending | generated | accept-Cinematics.Play, reject-Cinematics.Play
Forma.Clothing.ApplyDesign | 0.8.0 | clothing.edit | standalone, server | proposed | pending | generated | accept-Clothing.ApplyDesign, reject-Clothing.ApplyDesign
Forma.Clothing.ApplyOutfit | 0.8.0 | clothing.edit | standalone, server | proposed | pending | generated | accept-Clothing.ApplyOutfit, reject-Clothing.ApplyOutfit
Forma.Clothing.DeleteOutfit | 0.8.0 | clothing.edit | standalone, server | proposed | pending | generated | accept-Clothing.DeleteOutfit, reject-Clothing.DeleteOutfit
Forma.Clothing.Equip | 0.3.0 | clothing.edit | standalone, server | proposed | pending | generated | accept-Clothing.Equip, reject-Clothing.Equip
Forma.Clothing.GetOutfit | 0.8.0 | clothing.read | standalone, client, server | proposed | pending | generated | accept-Clothing.GetOutfit, reject-Clothing.GetOutfit
Forma.Clothing.GetTemplate | 0.8.0 | clothing.read | standalone, client, server | proposed | pending | generated | accept-Clothing.GetTemplate, reject-Clothing.GetTemplate
Forma.Clothing.IsCompatible | 0.3.0 | clothing.read | standalone, client, server | proposed | pending | generated | accept-Clothing.IsCompatible, reject-Clothing.IsCompatible
Forma.Clothing.ListOutfits | 0.8.0 | character.read | standalone, server | proposed | pending | generated | accept-Clothing.ListOutfits, reject-Clothing.ListOutfits
Forma.Clothing.SaveOutfit | 0.8.0 | clothing.edit | standalone, server | proposed | pending | generated | accept-Clothing.SaveOutfit, reject-Clothing.SaveOutfit
Forma.Clothing.SetLayer | 0.8.0 | clothing.edit | standalone, server | proposed | pending | generated | creator-layer, accept-Clothing.SetLayer, reject-Clothing.SetLayer
Forma.Clothing.Unequip | 0.8.0 | clothing.edit | standalone, server | proposed | pending | generated | accept-Clothing.Unequip, reject-Clothing.Unequip
Forma.Clothing.ValidateDesign | 0.8.0 | clothing.read | standalone, client, server | proposed | pending | generated | accept-Clothing.ValidateDesign, reject-Clothing.ValidateDesign
Forma.Commands.Execute | 0.1.0 | commands | standalone, client, server | stable | pending | generated | core-39, accept-Commands.Execute, reject-Commands.Execute
Forma.Commands.Register | 0.1.0 | commands | standalone, client, server | stable | pending | generated | core-38, accept-Commands.Register, reject-Commands.Register
Forma.Commands.Suggest | 0.2.0 | commands | standalone, client, server | proposed | pending | generated | core-27, accept-Commands.Suggest, reject-Commands.Suggest
Forma.Commands.Unregister | 0.1.0 | commands | standalone, client, server | stable | pending | generated | accept-Commands.Unregister, reject-Commands.Unregister
Forma.Components.Add | 0.8.0 | components.add | standalone, server | proposed | pending | generated | creator-composition, accept-Components.Add, reject-Components.Add
Forma.Components.Get | 0.8.0 | components.read | standalone, server | proposed | pending | generated | accept-Components.Get, reject-Components.Get
Forma.Components.List | 0.8.0 | components.read | standalone, server | proposed | pending | generated | accept-Components.List, reject-Components.List
Forma.Components.Remove | 0.8.0 | components.add | standalone, server | proposed | pending | generated | accept-Components.Remove, reject-Components.Remove
Forma.Components.Update | 0.8.0 | components.add | standalone, server | proposed | pending | generated | accept-Components.Update, reject-Components.Update
Forma.Config.Get | 0.2.0 | config.read | standalone, client, server | proposed | pending | generated | core-17, core-23, core-35, audit-57, accept-Config.Get, reject-Config.Get
Forma.Config.Has | 0.2.0 | config.read | standalone, client, server | proposed | pending | generated | core-18, accept-Config.Has, reject-Config.Has
Forma.Connections.Decide | 0.11.0 | connections.admit | server | proposed | pending | generated | accept-Connections.Decide, reject-Connections.Decide
Forma.Connections.IsAllowed | 0.11.0 | connections.admit | server | proposed | pending | generated | accept-Connections.IsAllowed, reject-Connections.IsAllowed
Forma.Connections.OnRequest | 0.11.0 | connections.admit | server | proposed | pending | generated | accept-Connections.OnRequest, reject-Connections.OnRequest
Forma.Connections.Request | 0.11.0 | connections.admit | server | proposed | pending | generated | future-60, accept-Connections.Request, reject-Connections.Request
Forma.Controls.Get | 0.4.0 | player.read | standalone, client, server | proposed | pending | generated | accept-Controls.Get, reject-Controls.Get
Forma.Controls.Restrict | 0.4.0 | controls.limit | standalone, server | proposed | pending | generated | accept-Controls.Restrict, reject-Controls.Restrict
Forma.Cursor.SetVisible | 0.5.0 | cursor.control | standalone, client | proposed | pending | generated | accept-Cursor.SetVisible, reject-Cursor.SetVisible
Forma.Damage.Apply | 0.8.0 | damage.apply | standalone, server | proposed | pending | generated | creator-veto, creator-immutable, accept-Damage.Apply, reject-Damage.Apply
Forma.Damage.OnHit | 0.8.0 | damage.read | standalone, server | proposed | pending | generated | accept-Damage.OnHit, reject-Damage.OnHit
Forma.Damage.Resolve | 0.8.0 | damage.apply | standalone, server | proposed | pending | generated | accept-Damage.Resolve, reject-Damage.Resolve
Forma.Database.Execute | 0.6.0 | database.execute | server | proposed | pending | generated | accept-Database.Execute, reject-Database.Execute
Forma.Debug.Trace | 0.2.0 | debug.trace | standalone, client, server | proposed | pending | generated | core-31, accept-Debug.Trace, reject-Debug.Trace
Forma.Drawing.Submit | 0.8.0 | drawing.submit | standalone, client | proposed | pending | generated | accept-Drawing.Submit, reject-Drawing.Submit
Forma.Effects.Attach | 0.8.0 | effects.play | standalone, client | proposed | pending | generated | accept-Effects.Attach, reject-Effects.Attach
Forma.Effects.Play | 0.8.0 | effects.play | standalone, client | proposed | pending | generated | accept-Effects.Play, reject-Effects.Play
Forma.Entities.Configure | 0.4.0 | entities.edit | standalone, server | proposed | pending | generated | accept-Entities.Configure, reject-Entities.Configure
Forma.Entities.Create | 0.4.0 | entities.create | standalone, server | proposed | pending | generated | accept-Entities.Create, reject-Entities.Create
Forma.Entities.CreateLocal | 0.4.0 | entities.local | standalone, client | proposed | pending | generated | accept-Entities.CreateLocal, reject-Entities.CreateLocal
Forma.Entities.CreatePersistent | 0.6.0 | entities.create | standalone, server | proposed | pending | generated | accept-Entities.CreatePersistent, reject-Entities.CreatePersistent
Forma.Entities.Destroy | 0.4.0 | entities.destroy | standalone, server | proposed | pending | generated | accept-Entities.Destroy, reject-Entities.Destroy
Forma.Entities.Exists | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | accept-Entities.Exists, reject-Entities.Exists
Forma.Entities.Find | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | accept-Entities.Find, reject-Entities.Find
Forma.Entities.GetInfo | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | audit-43, accept-Entities.GetInfo, reject-Entities.GetInfo
Forma.Entities.GetLocal | 0.4.0 | entities.local | standalone, client | proposed | pending | generated | accept-Entities.GetLocal, reject-Entities.GetLocal
Forma.Entities.Query | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | accept-Entities.Query, reject-Entities.Query
Forma.Entities.ReleaseLocal | 0.4.0 | entities.local | standalone, client | proposed | pending | generated | accept-Entities.ReleaseLocal, reject-Entities.ReleaseLocal
Forma.Entities.RequestControl | 0.7.0 | entities.control | standalone, server | proposed | pending | generated | accept-Entities.RequestControl, reject-Entities.RequestControl
Forma.Entities.ResolvePersistent | 0.6.0 | entities.read | standalone, server | proposed | pending | generated | accept-Entities.ResolvePersistent, reject-Entities.ResolvePersistent
Forma.Entities.SetLocal | 0.4.0 | entities.local | standalone, client | proposed | pending | generated | accept-Entities.SetLocal, reject-Entities.SetLocal
Forma.Entities.SetMetadata | 0.4.0 | entities.edit | standalone, server | proposed | pending | generated | accept-Entities.SetMetadata, reject-Entities.SetMetadata
Forma.Entities.SetTransform | 0.4.0 | entities.edit | standalone, server | proposed | pending | generated | accept-Entities.SetTransform, reject-Entities.SetTransform
Forma.Environment.Set | 0.4.0 | environment.control | standalone, server | proposed | pending | generated | accept-Environment.Set, reject-Environment.Set
Forma.Environment.SetSurface | 0.9.0 | environment.control | standalone, server | proposed | pending | generated | accept-Environment.SetSurface, reject-Environment.SetSurface
Forma.Events.Emit | 0.2.0 | events.emit | standalone, client, server | proposed | pending | generated | core-04, core-05, core-06, core-20, audit-52, audit-53, audit-54, audit-55, accept-Events.Emit, reject-Events.Emit
Forma.Events.Off | 0.2.0 | events.subscribe | standalone, client, server | proposed | pending | generated | core-03, core-34, accept-Events.Off, reject-Events.Off
Forma.Events.On | 0.2.0 | events.subscribe | standalone, client, server | proposed | pending | generated | core-01, accept-Events.On, reject-Events.On
Forma.Events.Once | 0.2.0 | events.subscribe | standalone, client, server | proposed | pending | generated | core-02, accept-Events.Once, reject-Events.Once
Forma.Events.Publish | 0.3.0 | events.publish | standalone, client, server | proposed | pending | generated | future-63, accept-Events.Publish, reject-Events.Publish
Forma.Events.Subscribe | 0.3.0 | events.receive | standalone, client, server | proposed | pending | generated | accept-Events.Subscribe, reject-Events.Subscribe
Forma.Experience.GetInfo | 0.3.0 | experience.read | standalone, client, server | proposed | pending | generated | accept-Experience.GetInfo, reject-Experience.GetInfo
Forma.Exports.Call | 0.2.0 | exports.call | standalone, client, server | proposed | pending | generated | core-09, core-10, core-11, core-22, core-32, core-33, audit-59, accept-Exports.Call, reject-Exports.Call
Forma.Exports.Has | 0.2.0 | exports.call | standalone, client, server | proposed | pending | generated | core-12, accept-Exports.Has, reject-Exports.Has
Forma.Exports.Register | 0.2.0 | exports.register | standalone, client, server | proposed | pending | generated | core-07, accept-Exports.Register, reject-Exports.Register
Forma.Exports.RegisterAsync | 0.6.0 | exports.register | standalone, client, server | proposed | pending | generated | accept-Exports.RegisterAsync, reject-Exports.RegisterAsync
Forma.Exports.Request | 0.6.0 | exports.call | standalone, client, server | proposed | pending | generated | accept-Exports.Request, reject-Exports.Request
Forma.Exports.Unregister | 0.2.0 | exports.register | standalone, client, server | proposed | pending | generated | core-08, accept-Exports.Unregister, reject-Exports.Unregister
Forma.Features.Get | 0.3.0 | features.read | standalone, client, server | proposed | pending | generated | accept-Features.Get, reject-Features.Get
Forma.Features.List | 0.3.0 | features.read | standalone, client, server | proposed | pending | generated | accept-Features.List, reject-Features.List
Forma.Features.Register | 0.3.0 | features.provide | standalone, client, server | proposed | pending | generated | creator-fallback, accept-Features.Register, reject-Features.Register
Forma.Files.Delete | 0.6.0 | files.write | standalone, client, server | proposed | pending | generated | accept-Files.Delete, reject-Files.Delete
Forma.Files.List | 0.6.0 | files.read | standalone, client, server | proposed | pending | generated | accept-Files.List, reject-Files.List
Forma.Files.Read | 0.6.0 | files.read | standalone, client, server | proposed | pending | generated | accept-Files.Read, reject-Files.Read
Forma.Files.Write | 0.6.0 | files.write | standalone, client, server | proposed | pending | generated | accept-Files.Write, reject-Files.Write
Forma.Game.GetState | 0.3.0 | game.read | standalone, client, server | proposed | pending | generated | accept-Game.GetState, reject-Game.GetState
Forma.Game.SetPhase | 0.3.0 | game.control | standalone, server | proposed | pending | generated | accept-Game.SetPhase, reject-Game.SetPhase
Forma.HTTP.Request | 0.6.0 | http.request | server | proposed | pending | generated | accept-HTTP.Request, reject-HTTP.Request
Forma.HUD.SetVisible | 0.5.0 | hud.control | standalone, client | proposed | pending | generated | accept-HUD.SetVisible, reject-HUD.SetVisible
Forma.Health.Change | 0.8.0 | health.control | standalone, server | proposed | pending | generated | accept-Health.Change, reject-Health.Change
Forma.Health.Get | 0.3.0 | health.read | standalone, client, server | proposed | pending | generated | accept-Health.Get, reject-Health.Get
Forma.Health.GetState | 0.8.0 | health.read | standalone, client, server | proposed | pending | generated | accept-Health.GetState, reject-Health.GetState
Forma.Health.Recover | 0.8.0 | health.control | standalone, server | proposed | pending | generated | accept-Health.Recover, reject-Health.Recover
Forma.Health.Set | 0.3.0 | health.control | standalone, server | proposed | pending | generated | accept-Health.Set, reject-Health.Set
Forma.Hooks.After | 0.4.0 | hooks.after | standalone, client, server | proposed | pending | generated | creator-after, accept-Hooks.After, reject-Hooks.After
Forma.Hooks.Before | 0.4.0 | hooks.before | standalone, client, server | proposed | pending | generated | creator-protected, accept-Hooks.Before, reject-Hooks.Before
Forma.Hooks.Remove | 0.4.0 | hooks.remove | standalone, client, server | proposed | pending | generated | accept-Hooks.Remove, reject-Hooks.Remove
Forma.Hooks.Replace | 0.4.0 | hooks.replace | standalone, client, server | proposed | pending | generated | creator-replace, accept-Hooks.Replace, reject-Hooks.Replace
Forma.IK.SetTarget | 0.8.0 | ik.control | standalone, client | proposed | pending | generated | accept-IK.SetTarget, reject-IK.SetTarget
Forma.Identity.Resolve | 0.11.0 | identity.read | server | proposed | pending | generated | accept-Identity.Resolve, reject-Identity.Resolve
Forma.Input.Get | 0.3.0 | input.bind | standalone, client | proposed | pending | generated | accept-Input.Get, reject-Input.Get
Forma.Input.PushContext | 0.3.0 | input.bind | standalone, client | proposed | pending | generated | accept-Input.PushContext, reject-Input.PushContext
Forma.Input.Rebind | 0.3.0 | input.bind | standalone, client | proposed | pending | generated | accept-Input.Rebind, reject-Input.Rebind
Forma.Input.Register | 0.3.0 | input.bind | standalone, client | proposed | pending | generated | accept-Input.Register, reject-Input.Register
Forma.Instances.Create | 0.7.0 | instances.create | server | proposed | pending | generated | accept-Instances.Create, reject-Instances.Create
Forma.Instances.Destroy | 0.7.0 | instances.control | server | proposed | pending | generated | accept-Instances.Destroy, reject-Instances.Destroy
Forma.Instances.Get | 0.7.0 | instances.control | server | proposed | pending | generated | accept-Instances.Get, reject-Instances.Get
Forma.Instances.Move | 0.7.0 | instances.control | server | proposed | pending | generated | accept-Instances.Move, reject-Instances.Move
Forma.Interactions.Cancel | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | accept-Interactions.Cancel, reject-Interactions.Cancel
Forma.Interactions.Complete | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | audit-44, accept-Interactions.Complete, reject-Interactions.Complete
Forma.Interactions.GetFocus | 0.5.0 | interactions.focus | standalone, client | proposed | pending | generated | accept-Interactions.GetFocus, reject-Interactions.GetFocus
Forma.Interactions.GetSlots | 0.8.0 | interactions.read | standalone, client, server | proposed | pending | generated | accept-Interactions.GetSlots, reject-Interactions.GetSlots
Forma.Interactions.OnFocus | 0.5.0 | interactions.focus | standalone, client | proposed | pending | generated | accept-Interactions.OnFocus, reject-Interactions.OnFocus
Forma.Interactions.Register | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | accept-Interactions.Register, reject-Interactions.Register
Forma.Interactions.RegisterProfile | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | accept-Interactions.RegisterProfile, reject-Interactions.RegisterProfile
Forma.Interactions.Release | 0.8.0 | interactions.register | standalone, server | proposed | pending | generated | accept-Interactions.Release, reject-Interactions.Release
Forma.Interactions.Reserve | 0.8.0 | interactions.register | standalone, server | proposed | pending | generated | accept-Interactions.Reserve, reject-Interactions.Reserve
Forma.Interactions.SetAvailable | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | accept-Interactions.SetAvailable, reject-Interactions.SetAvailable
Forma.Interactions.Synchronize | 0.8.0 | interactions.register | standalone, server | proposed | pending | generated | creator-pair, accept-Interactions.Synchronize, reject-Interactions.Synchronize
Forma.Interactions.Unregister | 0.4.0 | interactions.register | standalone, server | proposed | pending | generated | accept-Interactions.Unregister, reject-Interactions.Unregister
Forma.Interactions.Use | 0.5.0 | interactions.use | standalone, client | proposed | pending | generated | accept-Interactions.Use, reject-Interactions.Use
Forma.Interiors.Enter | 0.9.0 | interiors.control | standalone, server | proposed | pending | generated | accept-Interiors.Enter, reject-Interiors.Enter
Forma.JSON.Decode | 0.6.0 | json.decode | standalone, client, server | proposed | pending | generated | accept-JSON.Decode, reject-JSON.Decode
Forma.JSON.Encode | 0.6.0 | json.encode | standalone, client, server | proposed | pending | generated | accept-JSON.Encode, reject-JSON.Encode
Forma.Lighting.Apply | 0.8.0 | environment.control | standalone, server | proposed | pending | generated | accept-Lighting.Apply, reject-Lighting.Apply
Forma.Localization.Get | 0.2.0 | localization.read | standalone, client, server | proposed | pending | generated | core-30, accept-Localization.Get, reject-Localization.Get
Forma.Log.Error | 0.1.0 | log | standalone, client, server | stable | pending | generated | accept-Log.Error, reject-Log.Error
Forma.Log.Info | 0.1.0 | log | standalone, client, server | stable | pending | generated | accept-Log.Info, reject-Log.Info
Forma.Log.Warn | 0.1.0 | log | standalone, client, server | stable | pending | generated | accept-Log.Warn, reject-Log.Warn
Forma.Log.Write | 0.2.0 | log | standalone, client, server | proposed | pending | generated | core-28, accept-Log.Write, reject-Log.Write
Forma.MapUI.Pin | 0.8.0 | map.markers | standalone, client | proposed | pending | generated | accept-MapUI.Pin, reject-MapUI.Pin
Forma.MapUI.Route | 0.8.0 | map.markers | standalone, client | proposed | pending | generated | accept-MapUI.Route, reject-MapUI.Route
Forma.Maps.Check | 0.9.0 | maps.read | standalone, client, server | proposed | pending | generated | accept-Maps.Check, reject-Maps.Check
Forma.Maps.Find | 0.4.0 | maps.read | standalone, client, server | proposed | pending | generated | accept-Maps.Find, reject-Maps.Find
Forma.Maps.GetInfo | 0.4.0 | maps.read | standalone, client, server | proposed | pending | generated | accept-Maps.GetInfo, reject-Maps.GetInfo
Forma.Maps.List | 0.9.0 | maps.read | standalone, client, server | proposed | pending | generated | accept-Maps.List, reject-Maps.List
Forma.Markers.Create | 0.4.0 | markers.create | standalone, client | proposed | pending | generated | accept-Markers.Create, reject-Markers.Create
Forma.Materials.SetColor | 0.8.0 | materials.edit | standalone, client | proposed | pending | generated | accept-Materials.SetColor, reject-Materials.SetColor
Forma.Materials.SetTexture | 0.8.0 | materials.edit | standalone, client | proposed | pending | generated | accept-Materials.SetTexture, reject-Materials.SetTexture
Forma.Math.Convert | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | accept-Math.Convert, reject-Math.Convert
Forma.Math.Direction | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | accept-Math.Direction, reject-Math.Direction
Forma.Math.Distance | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | accept-Math.Distance, reject-Math.Distance
Forma.Math.Interpolate | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | accept-Math.Interpolate, reject-Math.Interpolate
Forma.Math.Normalize | 0.4.0 | math.read | standalone, client, server | proposed | pending | generated | accept-Math.Normalize, reject-Math.Normalize
Forma.Media.Play | 0.9.0 | media.play | standalone, client | proposed | pending | generated | accept-Media.Play, reject-Media.Play
Forma.Movement.ApplyProfile | 0.8.0 | movement.control | standalone, server | proposed | pending | generated | creator-traversal, accept-Movement.ApplyProfile, reject-Movement.ApplyProfile
Forma.Movement.GetProfile | 0.8.0 | movement.read | standalone, client, server | proposed | pending | generated | accept-Movement.GetProfile, reject-Movement.GetProfile
Forma.Movement.GetState | 0.8.0 | movement.read | standalone, client, server | proposed | pending | generated | accept-Movement.GetState, reject-Movement.GetState
Forma.Movement.Modify | 0.3.0 | movement.control | standalone, server | proposed | pending | generated | accept-Movement.Modify, reject-Movement.Modify
Forma.Movement.SetMode | 0.3.0 | movement.control | standalone, server | proposed | pending | generated | accept-Movement.SetMode, reject-Movement.SetMode
Forma.Movement.SetVelocity | 0.8.0 | movement.control | standalone, server | proposed | pending | generated | accept-Movement.SetVelocity, reject-Movement.SetVelocity
Forma.Movement.Traverse | 0.8.0 | movement.control | standalone, server | proposed | pending | generated | accept-Movement.Traverse, reject-Movement.Traverse
Forma.NativeEvents.Subscribe | 0.3.0 | native.observe | standalone, client, server | proposed | pending | generated | creator-revoke, creator-sample, accept-NativeEvents.Subscribe, reject-NativeEvents.Subscribe
Forma.Navigation.FindPath | 0.8.0 | navigation.read | standalone, client, server | proposed | pending | generated | accept-Navigation.FindPath, reject-Navigation.FindPath
Forma.Navigation.Project | 0.8.0 | navigation.read | standalone, client, server | proposed | pending | generated | accept-Navigation.Project, reject-Navigation.Project
Forma.Navigation.RequestPath | 0.4.0 | navigation.read | standalone, server | proposed | pending | generated | accept-Navigation.RequestPath, reject-Navigation.RequestPath
Forma.Network.Broadcast | 0.7.0 | network.server | server | proposed | pending | generated | accept-Network.Broadcast, reject-Network.Broadcast
Forma.Network.On | 0.7.0 | network.receive | standalone, client, server | proposed | pending | generated | accept-Network.On, reject-Network.On
Forma.Network.Request | 0.7.0 | network.client | client | proposed | pending | generated | audit-48, accept-Network.Request, reject-Network.Request
Forma.Network.Send | 0.7.0 | network.client | client | proposed | pending | generated | audit-47, accept-Network.Send, reject-Network.Send
Forma.Network.SendTo | 0.7.0 | network.server | server | proposed | pending | generated | accept-Network.SendTo, reject-Network.SendTo
Forma.Notifications.Show | 0.5.0 | notifications.show | standalone, client | proposed | pending | generated | accept-Notifications.Show, reject-Notifications.Show
Forma.Permissions.Has | 0.2.0 | permissions.check | standalone, client, server | proposed | pending | generated | core-19, core-36, audit-58, accept-Permissions.Has, reject-Permissions.Has
Forma.Physics.ApplyForce | 0.4.0 | physics.control | standalone, server | proposed | pending | generated | accept-Physics.ApplyForce, reject-Physics.ApplyForce
Forma.Physics.ApplyImpulse | 0.4.0 | physics.control | standalone, server | proposed | pending | generated | accept-Physics.ApplyImpulse, reject-Physics.ApplyImpulse
Forma.Physics.ApplyTorque | 0.8.0 | physics.control | standalone, server | proposed | pending | generated | accept-Physics.ApplyTorque, reject-Physics.ApplyTorque
Forma.Physics.Configure | 0.8.0 | physics.control | standalone, server | proposed | pending | generated | accept-Physics.Configure, reject-Physics.Configure
Forma.Physics.GetState | 0.4.0 | physics.read | standalone, client, server | proposed | pending | generated | accept-Physics.GetState, reject-Physics.GetState
Forma.Physics.Overlap | 0.4.0 | physics.read | standalone, client, server | proposed | pending | generated | accept-Physics.Overlap, reject-Physics.Overlap
Forma.Physics.Raycast | 0.4.0 | physics.read | standalone, client, server | proposed | pending | generated | accept-Physics.Raycast, reject-Physics.Raycast
Forma.Physics.Sweep | 0.4.0 | physics.read | standalone, client, server | proposed | pending | generated | creator-physics, accept-Physics.Sweep, reject-Physics.Sweep
Forma.Player.GetId | 0.3.0 | player.read | standalone, client, server | proposed | pending | generated | accept-Player.GetId, reject-Player.GetId
Forma.Player.GetInfo | 0.3.0 | player.read | standalone, client, server | proposed | pending | generated | accept-Player.GetInfo, reject-Player.GetInfo
Forma.Player.GetLocal | 0.3.0 | player.read | standalone, client | proposed | pending | generated | accept-Player.GetLocal, reject-Player.GetLocal
Forma.Player.GetPawn | 0.4.0 | player.read | standalone, client, server | proposed | pending | generated | accept-Player.GetPawn, reject-Player.GetPawn
Forma.Player.Possess | 0.4.0 | player.possess | standalone, server | proposed | pending | generated | creator-possession, accept-Player.Possess, reject-Player.Possess
Forma.Player.RequestTeleport | 0.3.0 | player.control | standalone, server | proposed | pending | generated | audit-42, accept-Player.RequestTeleport, reject-Player.RequestTeleport
Forma.Player.Spectate | 0.4.0 | player.possess | standalone, server | proposed | pending | generated | accept-Player.Spectate, reject-Player.Spectate
Forma.Player.Unpossess | 0.4.0 | player.possess | standalone, server | proposed | pending | generated | accept-Player.Unpossess, reject-Player.Unpossess
Forma.Players.Find | 0.3.0 | player.read | standalone, client, server | proposed | pending | generated | accept-Players.Find, reject-Players.Find
Forma.Players.List | 0.3.0 | player.read | standalone, server | proposed | pending | generated | accept-Players.List, reject-Players.List
Forma.Previews.Apply | 0.8.0 | previews.create | standalone, client | proposed | pending | generated | accept-Previews.Apply, reject-Previews.Apply
Forma.Previews.Create | 0.5.0 | previews.create | standalone, client | proposed | pending | generated | accept-Previews.Create, reject-Previews.Create
Forma.Previews.ShowDesign | 0.8.0 | previews.create | standalone, client | proposed | pending | generated | accept-Previews.ShowDesign, reject-Previews.ShowDesign
Forma.Prompts.Show | 0.5.0 | prompts.show | standalone, client | proposed | pending | generated | accept-Prompts.Show, reject-Prompts.Show
Forma.Prompts.Update | 0.5.0 | prompts.show | standalone, client | proposed | pending | generated | accept-Prompts.Update, reject-Prompts.Update
Forma.Ragdoll.Activate | 0.8.0 | ragdoll.control | standalone, server | proposed | pending | generated | accept-Ragdoll.Activate, reject-Ragdoll.Activate
Forma.Ragdoll.Recover | 0.8.0 | ragdoll.control | standalone, server | proposed | pending | generated | accept-Ragdoll.Recover, reject-Ragdoll.Recover
Forma.Replication.GetAudience | 0.7.0 | replication.control | server | proposed | pending | generated | accept-Replication.GetAudience, reject-Replication.GetAudience
Forma.Replication.GetAuthority | 0.7.0 | entities.read | standalone, client, server | proposed | pending | generated | accept-Replication.GetAuthority, reject-Replication.GetAuthority
Forma.Replication.SetVisible | 0.7.0 | replication.control | server | proposed | pending | generated | accept-Replication.SetVisible, reject-Replication.SetVisible
Forma.Resources.GetCurrent | 0.1.0 | resources | standalone, client, server | stable | pending | generated | accept-Resources.GetCurrent, reject-Resources.GetCurrent
Forma.Resources.GetDependencies | 0.2.0 | resources | standalone, client, server | proposed | pending | generated | core-26, accept-Resources.GetDependencies, reject-Resources.GetDependencies
Forma.Resources.GetInfo | 0.3.0 | resources | standalone, client, server | proposed | pending | generated | accept-Resources.GetInfo, reject-Resources.GetInfo
Forma.Resources.GetState | 0.1.0 | resources | standalone, client, server | stable | pending | generated | core-40, accept-Resources.GetState, reject-Resources.GetState
Forma.Resources.IsRunning | 0.1.0 | resources | standalone, client, server | stable | pending | generated | accept-Resources.IsRunning, reject-Resources.IsRunning
Forma.Resources.OnDependency | 0.3.0 | resources | standalone, client, server | proposed | pending | generated | accept-Resources.OnDependency, reject-Resources.OnDependency
Forma.Resources.OnStart | 0.1.0 | resources | standalone, client, server | stable | pending | generated | accept-Resources.OnStart, reject-Resources.OnStart
Forma.Resources.OnStop | 0.1.0 | resources | standalone, client, server | stable | pending | generated | core-41, accept-Resources.OnStop, reject-Resources.OnStop
Forma.Runtime.GetInfo | 0.2.0 | runtime.read | standalone, client, server | proposed | pending | generated | core-24, accept-Runtime.GetInfo, reject-Runtime.GetInfo
Forma.Runtime.HasCapability | 0.2.0 | runtime.read | standalone, client, server | proposed | pending | generated | core-25, accept-Runtime.HasCapability, reject-Runtime.HasCapability
Forma.Runtime.OnReadiness | 0.3.0 | runtime.read | standalone, client | proposed | pending | generated | accept-Runtime.OnReadiness, reject-Runtime.OnReadiness
Forma.Screen.GetMetrics | 0.5.0 | screen.read | standalone, client | proposed | pending | generated | accept-Screen.GetMetrics, reject-Screen.GetMetrics
Forma.Screen.GetSize | 0.5.0 | screen.read | standalone, client | proposed | pending | generated | accept-Screen.GetSize, reject-Screen.GetSize
Forma.Screen.Project | 0.5.0 | screen.read | standalone, client | proposed | pending | generated | accept-Screen.Project, reject-Screen.Project
Forma.Secrets.Get | 0.6.0 | secrets.read | server | proposed | pending | generated | accept-Secrets.Get, reject-Secrets.Get
Forma.Server.GetInfo | 0.7.0 | server.read | server | proposed | pending | generated | accept-Server.GetInfo, reject-Server.GetInfo
Forma.Server.OnConnection | 0.7.0 | server.read | server | proposed | pending | generated | accept-Server.OnConnection, reject-Server.OnConnection
Forma.Session.Get | 0.7.0 | session.read | standalone, client, server | proposed | pending | generated | accept-Session.Get, reject-Session.Get
Forma.Session.Join | 0.11.0 | session.join | client | proposed | pending | generated | accept-Session.Join, reject-Session.Join
Forma.Session.Leave | 0.7.0 | session.join | client | proposed | pending | generated | accept-Session.Leave, reject-Session.Leave
Forma.Session.OnChange | 0.7.0 | session.read | standalone, client, server | proposed | pending | generated | accept-Session.OnChange, reject-Session.OnChange
Forma.Session.Search | 0.11.0 | session.search | client | proposed | pending | generated | accept-Session.Search, reject-Session.Search
Forma.Settings.Delete | 0.5.0 | settings.private | standalone, client | proposed | pending | generated | accept-Settings.Delete, reject-Settings.Delete
Forma.Settings.Get | 0.5.0 | settings.private | standalone, client | proposed | pending | generated | accept-Settings.Get, reject-Settings.Get
Forma.Settings.Set | 0.5.0 | settings.private | standalone, client | proposed | pending | generated | creator-private, accept-Settings.Set, reject-Settings.Set
Forma.Spawns.Find | 0.4.0 | spawns.read | standalone, server | proposed | pending | generated | accept-Spawns.Find, reject-Spawns.Find
Forma.State.Delete | 0.7.0 | state.write | standalone, server | proposed | pending | generated | accept-State.Delete, reject-State.Delete
Forma.State.Get | 0.7.0 | state.read | standalone, client, server | proposed | pending | generated | accept-State.Get, reject-State.Get
Forma.State.Set | 0.7.0 | state.write | standalone, server | proposed | pending | generated | accept-State.Set, reject-State.Set
Forma.State.Subscribe | 0.7.0 | state.read | standalone, client, server | proposed | pending | generated | accept-State.Subscribe, reject-State.Subscribe
Forma.Storage.Checkpoint | 0.6.0 | storage.backup | standalone, server | proposed | pending | generated | accept-Storage.Checkpoint, reject-Storage.Checkpoint
Forma.Storage.Delete | 0.6.0 | storage.write | standalone, server | proposed | pending | generated | accept-Storage.Delete, reject-Storage.Delete
Forma.Storage.GetRevision | 0.6.0 | storage.read | standalone, server | proposed | pending | generated | accept-Storage.GetRevision, reject-Storage.GetRevision
Forma.Storage.List | 0.6.0 | storage.read | standalone, server | proposed | pending | generated | accept-Storage.List, reject-Storage.List
Forma.Storage.Migrate | 0.6.0 | storage.migrate | standalone, server | proposed | pending | generated | accept-Storage.Migrate, reject-Storage.Migrate
Forma.Storage.Read | 0.6.0 | storage.read | standalone, server | proposed | pending | generated | accept-Storage.Read, reject-Storage.Read
Forma.Storage.Restore | 0.6.0 | storage.restore | standalone, server | proposed | pending | generated | accept-Storage.Restore, reject-Storage.Restore
Forma.Storage.Transaction | 0.6.0 | storage.write | standalone, server | proposed | pending | generated | audit-46, accept-Storage.Transaction, reject-Storage.Transaction
Forma.Storage.Write | 0.6.0 | storage.write | standalone, server | proposed | pending | generated | accept-Storage.Write, reject-Storage.Write
Forma.Streaming.GetRegion | 0.9.0 | world.read | standalone, client, server | proposed | pending | generated | accept-Streaming.GetRegion, reject-Streaming.GetRegion
Forma.Streaming.List | 0.9.0 | world.read | standalone, client, server | proposed | pending | generated | accept-Streaming.List, reject-Streaming.List
Forma.Streaming.Request | 0.9.0 | streaming.load | standalone, client, server | proposed | pending | generated | accept-Streaming.Request, reject-Streaming.Request
Forma.Subscriptions.Unsubscribe | 0.3.0 | subscriptions.remove | standalone, client, server | proposed | pending | generated | accept-Subscriptions.Unsubscribe, reject-Subscriptions.Unsubscribe
Forma.Tags.Add | 0.4.0 | entities.edit | standalone, server | proposed | pending | generated | accept-Tags.Add, reject-Tags.Add
Forma.Tags.Get | 0.4.0 | entities.read | standalone, client, server | proposed | pending | generated | accept-Tags.Get, reject-Tags.Get
Forma.Tasks.Cancel | 0.2.0 | tasks | standalone, client, server | proposed | pending | generated | core-29, accept-Tasks.Cancel, reject-Tasks.Cancel
Forma.Tasks.Defer | 0.3.0 | tasks | standalone, client, server | proposed | pending | generated | accept-Tasks.Defer, reject-Tasks.Defer
Forma.Textures.Compose | 0.8.0 | textures.create | standalone, client | proposed | pending | generated | accept-Textures.Compose, reject-Textures.Compose
Forma.Textures.Release | 0.8.0 | textures.create | standalone, client | proposed | pending | generated | accept-Textures.Release, reject-Textures.Release
Forma.Time.Get | 0.3.0 | time.read | standalone, client, server | proposed | pending | generated | accept-Time.Get, reject-Time.Get
Forma.Time.SetScale | 0.3.0 | time.control | standalone, server | proposed | pending | generated | accept-Time.SetScale, reject-Time.SetScale
Forma.Timers.Clear | 0.2.0 | timers | standalone, client, server | proposed | pending | generated | core-15, accept-Timers.Clear, reject-Timers.Clear
Forma.Timers.IsActive | 0.2.0 | timers | standalone, client, server | proposed | pending | generated | core-16, accept-Timers.IsActive, reject-Timers.IsActive
Forma.Timers.SetInterval | 0.2.0 | timers | standalone, client, server | proposed | pending | generated | core-14, core-21, audit-56, accept-Timers.SetInterval, reject-Timers.SetInterval
Forma.Timers.SetTimeout | 0.2.0 | timers | standalone, client, server | proposed | pending | generated | core-13, core-37, accept-Timers.SetTimeout, reject-Timers.SetTimeout
Forma.Travel.Resolve | 0.11.0 | travel.transfer | server | proposed | pending | generated | creator-destination, accept-Travel.Resolve, reject-Travel.Resolve
Forma.Travel.Transfer | 0.11.0 | travel.transfer | server | proposed | pending | generated | audit-51, future-61, future-62, accept-Travel.Transfer, reject-Travel.Transfer
Forma.UI.Confirm | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | accept-UI.Confirm, reject-UI.Confirm
Forma.UI.Create | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | accept-UI.Create, reject-UI.Create
Forma.UI.Destroy | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | accept-UI.Destroy, reject-UI.Destroy
Forma.UI.Focus | 0.5.0 | ui.focus | standalone, client | proposed | pending | generated | accept-UI.Focus, reject-UI.Focus
Forma.UI.GetState | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | accept-UI.GetState, reject-UI.GetState
Forma.UI.Identify | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | accept-UI.Identify, reject-UI.Identify
Forma.UI.Patch | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | accept-UI.Patch, reject-UI.Patch
Forma.UI.Progress | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | accept-UI.Progress, reject-UI.Progress
Forma.UI.Select | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | accept-UI.Select, reject-UI.Select
Forma.UI.Update | 0.5.0 | ui.create | standalone, client | proposed | pending | generated | accept-UI.Update, reject-UI.Update
Forma.VehicleHandling.Apply | 0.8.0 | vehicles.tune | standalone, server | proposed | pending | generated | creator-handling, accept-VehicleHandling.Apply, reject-VehicleHandling.Apply
Forma.VehicleHandling.Get | 0.8.0 | vehicles.read | standalone, client, server | proposed | pending | generated | accept-VehicleHandling.Get, reject-VehicleHandling.Get
Forma.Vehicles.Configure | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | accept-Vehicles.Configure, reject-Vehicles.Configure
Forma.Vehicles.Create | 0.8.0 | vehicles.create | standalone, server | proposed | pending | generated | accept-Vehicles.Create, reject-Vehicles.Create
Forma.Vehicles.Enter | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | audit-49, accept-Vehicles.Enter, reject-Vehicles.Enter
Forma.Vehicles.Exit | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | accept-Vehicles.Exit, reject-Vehicles.Exit
Forma.Vehicles.GetSpec | 0.8.0 | vehicles.read | standalone, client, server | proposed | pending | generated | accept-Vehicles.GetSpec, reject-Vehicles.GetSpec
Forma.Vehicles.GetState | 0.8.0 | vehicles.read | standalone, client, server | proposed | pending | generated | accept-Vehicles.GetState, reject-Vehicles.GetState
Forma.Vehicles.GetSystems | 0.8.0 | vehicles.read | standalone, client, server | proposed | pending | generated | accept-Vehicles.GetSystems, reject-Vehicles.GetSystems
Forma.Vehicles.Repair | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | accept-Vehicles.Repair, reject-Vehicles.Repair
Forma.Vehicles.SetEngine | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | accept-Vehicles.SetEngine, reject-Vehicles.SetEngine
Forma.Vehicles.SetEquipment | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | accept-Vehicles.SetEquipment, reject-Vehicles.SetEquipment
Forma.Vehicles.SetSystems | 0.8.0 | vehicles.control | standalone, server | proposed | pending | generated | accept-Vehicles.SetSystems, reject-Vehicles.SetSystems
Forma.Vehicles.Telemetry | 0.8.0 | vehicles.read | standalone, client, server | proposed | pending | generated | accept-Vehicles.Telemetry, reject-Vehicles.Telemetry
Forma.Voice.Activity | 0.11.0 | voice.activity | standalone, client | proposed | pending | generated | creator-voice, accept-Voice.Activity, reject-Voice.Activity
Forma.Voice.Effect | 0.11.0 | voice.effects | standalone, client | proposed | pending | generated | accept-Voice.Effect, reject-Voice.Effect
Forma.Voice.SetChannel | 0.11.0 | voice.control | server | proposed | pending | generated | accept-Voice.SetChannel, reject-Voice.SetChannel
Forma.Voice.SetProximity | 0.11.0 | voice.control | server | proposed | pending | generated | accept-Voice.SetProximity, reject-Voice.SetProximity
Forma.Weapons.Configure | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | accept-Weapons.Configure, reject-Weapons.Configure
Forma.Weapons.Equip | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | accept-Weapons.Equip, reject-Weapons.Equip
Forma.Weapons.Fire | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | accept-Weapons.Fire, reject-Weapons.Fire
Forma.Weapons.GetCombat | 0.8.0 | weapons.read | standalone, client, server | proposed | pending | generated | accept-Weapons.GetCombat, reject-Weapons.GetCombat
Forma.Weapons.GetState | 0.8.0 | weapons.read | standalone, client, server | proposed | pending | generated | accept-Weapons.GetState, reject-Weapons.GetState
Forma.Weapons.Reload | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | accept-Weapons.Reload, reject-Weapons.Reload
Forma.Weapons.SetReserve | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | accept-Weapons.SetReserve, reject-Weapons.SetReserve
Forma.Weapons.Unequip | 0.8.0 | weapons.control | standalone, server | proposed | pending | generated | accept-Weapons.Unequip, reject-Weapons.Unequip
Forma.Weather.Transition | 0.8.0 | environment.control | standalone, server | proposed | pending | generated | accept-Weather.Transition, reject-Weather.Transition
Forma.WebUI.Close | 0.5.0 | webui.create | standalone, client | proposed | pending | generated | accept-WebUI.Close, reject-WebUI.Close
Forma.WebUI.Create | 0.5.0 | webui.create | standalone, client | proposed | pending | generated | accept-WebUI.Create, reject-WebUI.Create
Forma.WebUI.Mount | 0.8.0 | webui.mount | standalone, client | proposed | pending | generated | accept-WebUI.Mount, reject-WebUI.Mount
Forma.WebUI.On | 0.5.0 | webui.message | standalone, client | proposed | pending | generated | accept-WebUI.On, reject-WebUI.On
Forma.WebUI.OnReady | 0.5.0 | webui.message | standalone, client | proposed | pending | generated | accept-WebUI.OnReady, reject-WebUI.OnReady
Forma.WebUI.Open | 0.5.0 | webui.create | standalone, client | proposed | pending | generated | accept-WebUI.Open, reject-WebUI.Open
Forma.WebUI.Request | 0.5.0 | webui.message | standalone, client | proposed | pending | generated | audit-45, accept-WebUI.Request, reject-WebUI.Request
Forma.WebUI.Send | 0.5.0 | webui.message | standalone, client | proposed | pending | generated | accept-WebUI.Send, reject-WebUI.Send
Forma.World.GetClimate | 0.8.0 | world.read | standalone, client, server | proposed | pending | generated | accept-World.GetClimate, reject-World.GetClimate
Forma.World.GetInfo | 0.4.0 | world.read | standalone, client, server | proposed | pending | generated | accept-World.GetInfo, reject-World.GetInfo
Forma.World.SetClock | 0.4.0 | environment.control | standalone, server | proposed | pending | generated | accept-World.SetClock, reject-World.SetClock
Forma.World.SetGravity | 0.8.0 | environment.control | standalone, server | proposed | pending | generated | accept-World.SetGravity, reject-World.SetGravity
Forma.World.Transition | 0.9.0 | world.transition | standalone, server | proposed | pending | generated | accept-World.Transition, reject-World.Transition
Forma.Zones.Register | 0.4.0 | zones.register | standalone, server | proposed | pending | generated | accept-Zones.Register, reject-Zones.Register

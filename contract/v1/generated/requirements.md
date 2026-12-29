# Requirements Inventory & Traceability Report

Generated from [inventory.json](../requirements/inventory.json). Every requirement is tracked across distinct verification categories (never merged into a single percentage).

## Separate Coverage Categories

- Requirements identified: `86`
- Requirements fully specified (SDK contract level): `73`
- Requirements partially specified (awaiting native research / Mod Kit / external service): `12`
- Requirements with examples: `85`
- Requirements with conformance specifications: `80`
- Groups passing SDK structural assertions (no native execution): `80`
- Requirements verified through native execution: `0`
- Requirements verified in packaged Shipping: `0`
- Requirements deferred / intentionally unsupported: `1`
- Requirements blocked: `0`

## Breakdown by Status

Status | Count
---|---
`existing_fully_specified` | 35
`intentionally_unsupported` | 1
`newly_specified` | 38
`requires_external_service` | 3
`requires_modkit_support` | 7
`requires_native_research` | 2

## Breakdown by Domain

Domain | Count
---|---
`Animation` | 1
`Audio` | 1
`Clothing` | 1
`Commands` | 1
`Config` | 1
`Connections` | 1
`Damage` | 1
`Entities` | 1
`Events` | 1
`Experience` | 1
`Exports` | 1
`Game` | 1
`Identity` | 1
`Interactions` | 1
`Localization` | 1
`Log` | 1
`Markers` | 1
`Math` | 1
`Notifications` | 1
`Previews` | 1
`Resources` | 1
`Runtime` | 1
`Screen` | 1
`Server` | 1
`Session` | 1
`Settings` | 1
`Spawns` | 1
`Streaming` | 1
`Subscriptions` | 1
`Tasks` | 1
`Time` | 1
`Timers` | 1
`UI` | 1
`Vehicles` | 1
`World` | 1
`ai_npcs` | 1
`animation` | 1
`assets_modkit` | 1
`audio_voice_media` | 1
`camera` | 1
`characters` | 2
`clothing` | 1
`components` | 1
`conformance` | 1
`developer_experience` | 1
`development` | 1
`entities` | 6
`environment` | 1
`events_hooks` | 1
`files_http` | 1
`handoffs_roadmap` | 1
`health_damage` | 1
`input` | 1
`instances` | 1
`interactions` | 1
`math` | 3
`movement` | 1
`networking` | 1
`official_packs` | 1
`physics` | 1
`players` | 2
`reference_experiences` | 1
`replaceable_systems` | 1
`resources` | 1
`security_boundaries` | 1
`server_admin` | 1
`storage_database` | 1
`travel` | 1
`ui_hud` | 1
`vehicles_core` | 1
`vehicles_handling` | 2
`vehicles_visuals` | 1
`vfx_lighting` | 1
`weapons_combat` | 1
`webui` | 1
`world` | 1

## Complete Requirement Matrix

ID | Domain | Status | API Mappings | Properties | Roles | Tests | Remaining Limitations
---|---|---|---|---|---|---|---
`MATH-001` | math | `newly_specified` | `Math.Distance`, `Math.Normalize`, `Math.ToQuaternion`, `Math.ToRotator` (+2) | — | client, server, standalone | 6+ / 6- | Native Win64/macOS execution evidence pending.
`MATH-002` | math | `newly_specified` | `Math.Lerp`, `Math.Slerp`, `Math.LookAt`, `Math.Project` (+8) | — | client, server, standalone | 12+ / 12- | Native Win64/macOS execution evidence pending.
`MATH-003` | math | `newly_specified` | `Screen.Project`, `Screen.Deproject` | — | client, standalone | 2+ / 2- | Native Win64/macOS execution evidence pending.
`ENT-001` | entities | `newly_specified` | `Entities.RegisterDefinition`, `Entities.Create`, `Entities.CreateAsync`, `Entities.CreateBatch` (+3) | — | client, server, standalone | 7+ / 7- | Native Win64/macOS execution evidence pending.
`ENT-002` | entities | `newly_specified` | `Entities.Find`, `Entities.GetInfo`, `Entities.GetNetworkId`, `Entities.FindByNetworkId` (+4) | — | client, server, standalone | 8+ / 8- | Native Win64/macOS execution evidence pending.
`ENT-003` | entities | `newly_specified` | `Entities.Query`, `Entities.FindByTag`, `Entities.FindByDefinition`, `Entities.FindClosest` (+5) | — | client, server, standalone | 9+ / 9- | Native Win64/macOS execution evidence pending.
`ENT-004` | entities | `newly_specified` | `Entities.SetTransform`, `Entities.GetBounds`, `Entities.MoveSmooth`, `Entities.Teleport` | `EntitiesTeleport.alignToGround`, `EntitiesTeleport.alignToSurface`, `EntitiesTeleport.preserveVelocity` | client, server, standalone | 4+ / 4- | Native Win64/macOS execution evidence pending.
`ENT-005` | entities | `newly_specified` | `Entities.Configure`, `Entities.SetRenderProperties`, `Entities.SetMetadata` | `EntityRender.opacity`, `EntityRender.hidden`, `EntityRender.gravity` (+12) | server, standalone | 12+ / 12- | Native Win64/macOS execution evidence pending.
`ENT-006` | entities | `newly_specified` | `Attachments.Attach`, `Attachments.Detach`, `Attachments.GetParent`, `Attachments.Bind` (+4) | — | client, server, standalone | 8+ / 8- | Native Win64/macOS execution evidence pending.
`COMP-001` | components | `newly_specified` | `Components.Add`, `Components.Remove`, `Components.List`, `Components.Get` (+5) | — | client, server, standalone | 9+ / 9- | Native Win64/macOS execution evidence pending.
`PLR-001` | players | `newly_specified` | `Player.GetLocal`, `Player.GetInfo`, `Player.GetId`, `Player.GetPawn` (+7) | — | client, server, standalone | 11+ / 11- | Native Win64/macOS execution evidence pending.
`PLR-002` | players | `newly_specified` | `Player.RequestTeleport`, `Player.SetFrozen`, `Player.Possess`, `Player.Unpossess` (+8) | — | client, server, standalone | 12+ / 12- | Native Win64/macOS execution evidence pending.
`CHAR-001` | characters | `requires_modkit_support` | `Character.Create`, `Character.Select`, `Character.Get`, `Character.List` (+10) | — | client, server, standalone | 14+ / 14- | Non-human skeletons and MetaHuman bodies require Mod Kit cooked rigs; native evidence pending.
`CHAR-APPEARANCE-001` | characters | `requires_modkit_support` | `Appearance.GetSchema`, `Appearance.GetProfile`, `Appearance.GetChannels`, `Appearance.Set` (+5) | `CharacterAppearance.heightScale`, `CharacterAppearance.skinTone`, `CharacterAppearance.facePreset` (+25) | client, server, standalone | 19+ / 19- | Runtime MetaHuman morphs strictly constrained to cooked morph targets & authored channels.
`CLTH-001` | clothing | `requires_modkit_support` | `Clothing.ListCatalog`, `Clothing.IsCompatible`, `Clothing.Equip`, `Clothing.Unequip` (+14) | `ClothingMaterial.fabric`, `ClothingMaterial.primaryColor`, `ClothingMaterial.pattern` (+11) | client, server, standalone | 25+ / 25- | Requires cooked garment UV templates and operator-approved logo catalogs; native evidence pending.
`MOVE-001` | movement | `requires_native_research` | `Movement.SetMode`, `Movement.Modify`, `Movement.GetProfile`, `Movement.ApplyProfile` (+10) | `Movement.walkSpeed`, `Movement.jogSpeed`, `Movement.runSpeed` (+22) | client, server, standalone | 29+ / 29- | Multiplayer client prediction & reconciliation for custom profiles requires UE5 Mover/CMC prototyping.
`ANIM-001` | animation | `newly_specified` | `Animation.Register`, `Animation.Play`, `Animation.PlayMontage`, `Animation.PlayOn` (+19) | `IKSetHeadTracking.target`, `IKSetHeadTracking.weight`, `IKSetHeadTracking.maxAngleDeg` (+37) | client, server, standalone | 23+ / 23- | Native Win64/macOS execution evidence pending.
`CAM-TRANSITION-001` | camera | `newly_specified` | `Camera.Create`, `Camera.SetMode`, `Camera.Configure`, `Camera.Blend` (+16) | `Camera.fov`, `Camera.zoom`, `Camera.nearClip` (+14) | client, standalone | 32+ / 32- | Native Win64/macOS execution evidence pending.
`INP-001` | input | `newly_specified` | `Input.Register`, `Input.Unregister`, `Input.Rebind`, `Input.ResetBinding` (+11) | — | client, standalone | 15+ / 15- | Native Win64/macOS execution evidence pending.
`INT-001` | interactions | `newly_specified` | `Interactions.Register`, `Interactions.RegisterProfile`, `Interactions.RegisterGroup`, `Interactions.RegisterWorld` (+15) | `InteractionsRegisterProfile.label`, `InteractionsRegisterProfile.icon`, `InteractionsRegisterProfile.holdMs` (+81) | client, server, standalone | 19+ / 19- | Native Win64/macOS execution evidence pending.
`WLD-001` | world | `requires_modkit_support` | `World.GetInfo`, `World.Transition`, `World.SetVariant`, `Maps.Register` (+19) | `InteriorsConfigure.interior`, `InteriorsConfigure.enabled`, `InteriorsConfigure.variant` | client, server, standalone | 23+ / 23- | Custom maps, sublevels, and data layers require Mod Kit cooked catalogs; native evidence pending.
`ENV-001` | environment | `newly_specified` | `World.SetClock`, `World.GetClimate`, `Environment.Set`, `Environment.SetCalendar` (+8) | `EnvironmentWeather.rain`, `EnvironmentWeather.snow`, `EnvironmentWeather.fog` (+17) | client, server, standalone | 18+ / 18- | Native Win64/macOS execution evidence pending.
`PHY-001` | physics | `newly_specified` | `Physics.Raycast`, `Physics.RaycastMulti`, `Physics.GroundCheck`, `Physics.Overlap` (+13) | `PhysicsBody.mass`, `PhysicsBody.linearDamping`, `PhysicsBody.angularDamping` (+17) | client, server, standalone | 22+ / 22- | Native Win64/macOS execution evidence pending.
`VEH-CORE-001` | vehicles_core | `requires_modkit_support` | `Vehicles.RegisterDefinition`, `Vehicles.Create`, `Vehicles.GetState`, `Vehicles.GetSpec` (+21) | `VehiclesSetEquipment.windows`, `VehiclesSetEquipment.indicators`, `VehiclesSetEquipment.hornMs` (+10) | client, server, standalone | 25+ / 25- | Each vehicle class requires cooked skeletal/physics profiles; native tests per class pending.
`VEH-HANDLING-001` | vehicles_handling | `newly_specified` | `VehicleHandling.Get`, `VehicleHandling.Apply`, `VehicleHandling.GetProperty`, `VehicleHandling.SetProperty` (+2) | `VehicleHandling.engineTorque`, `VehicleHandling.torqueCurve`, `VehicleHandling.horsepower` (+14) | client, server, standalone | 23+ / 23- | Native Win64/macOS execution evidence pending.
`VEH-HANDLING-002` | vehicles_handling | `requires_native_research` | `VehicleHandling.SetProperty`, `VehicleHandling.Apply`, `VehicleHandling.ApplyMarineProfile`, `VehicleHandling.ApplyAircraftProfile` (+1) | `VehicleHandling.steeringAngle`, `VehicleHandling.steeringSensitivity`, `VehicleHandling.steeringSpeed` (+53) | server, standalone | 37+ / 37- | Runtime hot-swapping of wheel geometry & aero profiles requires Chaos Vehicles runtime validation.
`VEH-VIS-001` | vehicles_visuals | `requires_modkit_support` | `Vehicles.GetVisuals`, `Vehicles.SetVisuals`, `Vehicles.PreviewVisuals`, `Vehicles.RestoreVisuals` (+2) | `VehicleVisuals.primaryPaint`, `VehicleVisuals.secondaryPaint`, `VehicleVisuals.paintFinish` (+21) | client, server, standalone | 16+ / 16- | Requires cooked modular vehicle parts and livery UV templates.
`HLTH-001` | health_damage | `newly_specified` | `Health.Get`, `Health.Set`, `Health.GetState`, `Health.Recover` (+19) | — | client, server, standalone | 23+ / 23- | Native Win64/macOS execution evidence pending.
`WPN-001` | weapons_combat | `newly_specified` | `Weapons.RegisterDefinition`, `Weapons.Equip`, `Weapons.Unequip`, `Weapons.Holster` (+19) | `WeaponsConfigure.mode`, `WeaponsConfigure.recoil`, `WeaponsConfigure.spread` (+9) | client, server, standalone | 23+ / 23- | Native Win64/macOS execution evidence pending.
`AI-001` | ai_npcs | `newly_specified` | `AI.RegisterProfile`, `AI.Spawn`, `AI.Despawn`, `AI.Move` (+16) | `AISetPerceptionConfig.sightRangeMetres`, `AISetPerceptionConfig.sightFovDegrees`, `AISetPerceptionConfig.hearingRangeMetres` (+10) | client, server, standalone | 20+ / 20- | Native Win64/macOS execution evidence pending.
`UI-001` | ui_hud | `newly_specified` | `Drawing.Submit`, `HUD.SetVisible`, `HUD.SetElementVisible`, `HUD.RegisterElement` (+16) | `MapUIConfigureMinimap.visible`, `MapUIConfigureMinimap.zoom`, `MapUIConfigureMinimap.rotateWithCamera` (+19) | client, standalone | 20+ / 20- | Native Win64/macOS execution evidence pending.
`WEBUI-001` | webui | `newly_specified` | `WebUI.Create`, `WebUI.Destroy`, `WebUI.Open`, `WebUI.Close` (+10) | `WebUIConfig.opacity`, `WebUIConfig.layer`, `WebUIConfig.resolution` (+2) | client, standalone | 18+ / 18- | Native Win64/macOS execution evidence pending.
`AUD-001` | audio_voice_media | `requires_external_service` | `Audio.RegisterSound`, `Audio.Play`, `Audio.PlayLoop`, `Audio.PlayLocal` (+24) | `MediaControl.paused`, `MediaControl.seconds`, `MediaControl.gain` (+27) | client, server, standalone | 28+ / 28- | Large-scale server voice relay requires external voice transport; raw mic PCM intentionally unsupported.
`VFX-001` | vfx_lighting | `newly_specified` | `Effects.Play`, `Effects.Attach`, `Effects.SetParameter`, `Effects.Stop` (+16) | `DynamicLight.intensity`, `DynamicLight.radius`, `DynamicLight.temperatureK` (+15) | client, server, standalone | 24+ / 24- | Native Win64/macOS execution evidence pending.
`NET-OWNERSHIP-001` | networking | `newly_specified` | `Network.On`, `Network.Send`, `Network.SendUnreliable`, `Network.SendTo` (+22) | `ReplicationPolicy.relevancyDistanceMetres`, `ReplicationPolicy.frequencyHz`, `ReplicationPolicy.dormancy` (+5) | client, server, standalone | 29+ / 29- | Native Win64/macOS execution evidence pending.
`INST-001` | instances | `newly_specified` | `Instances.Create`, `Instances.Destroy`, `Instances.List`, `Instances.Get` (+5) | `InstancesConfigure.visible`, `InstancesConfigure.populationEnabled`, `InstancesConfigure.weather` (+2) | server | 9+ / 9- | Native Win64/macOS execution evidence pending.
`ADM-001` | server_admin | `newly_specified` | `Server.GetInfo`, `Server.GetConfig`, `Server.SetConfig`, `Server.Announce` (+15) | `ServerSetConfig.name`, `ServerSetConfig.capacity`, `ServerSetConfig.tags` (+2) | client, server, standalone | 19+ / 19- | Native Win64/macOS execution evidence pending.
`DATA-001` | storage_database | `newly_specified` | `Storage.Read`, `Storage.Write`, `Storage.Delete`, `Storage.Exists` (+15) | — | server, standalone | 19+ / 19- | Native Win64/macOS execution evidence pending.
`IO-001` | files_http | `requires_external_service` | `Files.Read`, `Files.Write`, `Files.List`, `Files.Delete` (+12) | — | client, server, standalone | 16+ / 16- | HTTP and Secrets require operator destination allowlists and server vault integration.
`RES-001` | resources | `newly_specified` | `Resources.GetDependencies`, `Resources.GetDependents`, `Resources.GetInfo`, `Resources.GetMetadata` (+9) | — | client, server, standalone | 13+ / 13- | Native Win64/macOS execution evidence pending.
`EVT-001` | events_hooks | `newly_specified` | `NativeEvents.Subscribe`, `Hooks.Before`, `Hooks.After`, `Hooks.Replace` (+1) | — | client, server, standalone | 5+ / 5- | Native Win64/macOS execution evidence pending.
`SLOT-001` | replaceable_systems | `newly_specified` | `Features.Get`, `Features.Register`, `Features.List` | — | client, server, standalone | 3+ / 3- | Native Win64/macOS execution evidence pending.
`ASSET-001` | assets_modkit | `requires_modkit_support` | `Assets.Register`, `Assets.GetInfo`, `Assets.CheckCompatibility`, `Assets.Load` (+5) | — | client, server, standalone | 9+ / 9- | External cooking and ABI verification depend on FormaGame/modkit implementation.
`TRV-001` | travel | `requires_external_service` | `Travel.GetNetworkInfo`, `Travel.ListDestinations`, `Travel.Resolve`, `Travel.Transfer` (+3) | — | server | 7+ / 7- | Requires operator network directory, admission queue, and shared character persistence backend.
`PACK-001` | official_packs | `newly_specified` | — | — | client, server, standalone | 0+ / 0- | Pack implementations belong to FormaGame/packs repository (read-only boundary respected).
`DEV-001` | development | `newly_specified` | `Debug.Trace`, `Debug.GetMetrics`, `Debug.InspectEntity`, `Debug.Profile` | — | client, server, standalone | 4+ / 4- | Native Win64/macOS execution evidence pending.
`DX-001` | developer_experience | `newly_specified` | — | — | client, server, standalone | 0+ / 0- | Editor UX verified statically; live VS Code LuaLS walkthrough recommended after release.
`EXP-001` | reference_experiences | `newly_specified` | — | — | client, server, standalone | 0+ / 0- | Statically verified against SDK contracts and mock suites; live Unreal execution pending.
`TEST-001` | conformance | `newly_specified` | — | — | client, server, standalone | 0+ / 0- | SDK-level automation passes 100%; native Win64/macOS Shipping execution pending.
`HANDOFF-001` | handoffs_roadmap | `newly_specified` | — | — | client, server, standalone | 0+ / 0- | Awaiting native engine implementation sprint execution.
`SEC-UNSUP-001` | security_boundaries | `intentionally_unsupported` | — | — | client, server, standalone | 0+ / 0- | Intentionally unsupported by security design; use typed SDK contracts instead.
`INHERITED-ANIMATION-001` | Animation | `existing_fully_specified` | `Animation.GetClip`, `Animation.List` | — | client, standalone | 2+ / 2- | Native execution pending
`INHERITED-AUDIO-001` | Audio | `existing_fully_specified` | `Audio.GetState` | — | client, standalone | 1+ / 1- | Native execution pending
`INHERITED-CLOTHING-001` | Clothing | `existing_fully_specified` | `Clothing.GetOutfit`, `Clothing.GetTemplate` | — | client, server, standalone | 2+ / 2- | Native execution pending
`INHERITED-COMMANDS-001` | Commands | `existing_fully_specified` | `Commands.Execute`, `Commands.Register`, `Commands.Suggest`, `Commands.Unregister` | — | client, server, standalone | 4+ / 4- | Native execution pending
`INHERITED-CONFIG-001` | Config | `existing_fully_specified` | `Config.Get`, `Config.Has` | — | client, server, standalone | 2+ / 2- | Native execution pending
`INHERITED-CONNECTIONS-001` | Connections | `existing_fully_specified` | `Connections.IsAllowed`, `Connections.Request` | — | server | 2+ / 2- | Native execution pending
`INHERITED-DAMAGE-001` | Damage | `existing_fully_specified` | `Damage.OnHit` | — | server, standalone | 1+ / 1- | Native execution pending
`INHERITED-ENTITIES-001` | Entities | `existing_fully_specified` | `Entities.CreateLocal`, `Entities.CreatePersistent`, `Entities.GetLocal`, `Entities.ReleaseLocal` (+1) | — | client, server, standalone | 5+ / 5- | Native execution pending
`INHERITED-EVENTS-001` | Events | `existing_fully_specified` | `Events.Emit`, `Events.Off`, `Events.On`, `Events.Once` (+2) | — | client, server, standalone | 6+ / 6- | Native execution pending
`INHERITED-EXPERIENCE-001` | Experience | `existing_fully_specified` | `Experience.GetInfo` | — | client, server, standalone | 1+ / 1- | Native execution pending
`INHERITED-EXPORTS-001` | Exports | `existing_fully_specified` | `Exports.Call`, `Exports.Has`, `Exports.Register`, `Exports.RegisterAsync` (+2) | — | client, server, standalone | 6+ / 6- | Native execution pending
`INHERITED-GAME-001` | Game | `existing_fully_specified` | `Game.GetState`, `Game.SetPhase` | — | client, server, standalone | 2+ / 2- | Native execution pending
`INHERITED-IDENTITY-001` | Identity | `existing_fully_specified` | `Identity.Resolve` | — | server | 1+ / 1- | Native execution pending
`INHERITED-INTERACTIONS-001` | Interactions | `existing_fully_specified` | `Interactions.GetFocus`, `Interactions.GetSlots`, `Interactions.OnFocus`, `Interactions.Use` | — | client, server, standalone | 4+ / 4- | Native execution pending
`INHERITED-LOCALIZATION-001` | Localization | `existing_fully_specified` | `Localization.Get` | — | client, server, standalone | 1+ / 1- | Native execution pending
`INHERITED-LOG-001` | Log | `existing_fully_specified` | `Log.Error`, `Log.Info`, `Log.Warn`, `Log.Write` | — | client, server, standalone | 4+ / 4- | Native execution pending
`INHERITED-MARKERS-001` | Markers | `existing_fully_specified` | `Markers.Create` | — | client, standalone | 1+ / 1- | Native execution pending
`INHERITED-MATH-001` | Math | `existing_fully_specified` | `Math.Direction`, `Math.Interpolate` | — | client, server, standalone | 2+ / 2- | Native execution pending
`INHERITED-NOTIFICATIONS-001` | Notifications | `existing_fully_specified` | `Notifications.Show` | — | client, standalone | 1+ / 1- | Native execution pending
`INHERITED-PREVIEWS-001` | Previews | `existing_fully_specified` | `Previews.Apply` | — | client, standalone | 1+ / 1- | Native execution pending
`INHERITED-RESOURCES-001` | Resources | `existing_fully_specified` | `Resources.GetCurrent`, `Resources.GetState`, `Resources.IsRunning`, `Resources.OnStart` (+1) | — | client, server, standalone | 5+ / 5- | Native execution pending
`INHERITED-RUNTIME-001` | Runtime | `existing_fully_specified` | `Runtime.GetInfo`, `Runtime.HasCapability`, `Runtime.OnReadiness` | — | client, server, standalone | 3+ / 3- | Native execution pending
`INHERITED-SCREEN-001` | Screen | `existing_fully_specified` | `Screen.GetMetrics`, `Screen.GetSize` | — | client, standalone | 2+ / 2- | Native execution pending
`INHERITED-SERVER-001` | Server | `existing_fully_specified` | `Server.OnConnection` | — | server | 1+ / 1- | Native execution pending
`INHERITED-SESSION-001` | Session | `existing_fully_specified` | `Session.Get`, `Session.Join`, `Session.Leave`, `Session.OnChange` (+1) | — | client, server, standalone | 5+ / 5- | Native execution pending
`INHERITED-SETTINGS-001` | Settings | `existing_fully_specified` | `Settings.Delete`, `Settings.Get`, `Settings.Set` | — | client, standalone | 3+ / 3- | Native execution pending
`INHERITED-SPAWNS-001` | Spawns | `existing_fully_specified` | `Spawns.Find` | — | server, standalone | 1+ / 1- | Native execution pending
`INHERITED-STREAMING-001` | Streaming | `existing_fully_specified` | `Streaming.List` | — | client, server, standalone | 1+ / 1- | Native execution pending
`INHERITED-SUBSCRIPTIONS-001` | Subscriptions | `existing_fully_specified` | `Subscriptions.Unsubscribe` | — | client, server, standalone | 1+ / 1- | Native execution pending
`INHERITED-TASKS-001` | Tasks | `existing_fully_specified` | `Tasks.Cancel`, `Tasks.Defer` | — | client, server, standalone | 2+ / 2- | Native execution pending
`INHERITED-TIME-001` | Time | `existing_fully_specified` | `Time.Get`, `Time.SetScale` | — | client, server, standalone | 2+ / 2- | Native execution pending
`INHERITED-TIMERS-001` | Timers | `existing_fully_specified` | `Timers.Clear`, `Timers.IsActive`, `Timers.SetInterval`, `Timers.SetTimeout` | — | client, server, standalone | 4+ / 4- | Native execution pending
`INHERITED-UI-001` | UI | `existing_fully_specified` | `UI.Destroy`, `UI.Focus`, `UI.GetState`, `UI.Identify` (+2) | — | client, standalone | 6+ / 6- | Native execution pending
`INHERITED-VEHICLES-001` | Vehicles | `existing_fully_specified` | `Vehicles.Configure` | `VehiclesConfigure.lights`, `VehiclesConfigure.openDoors`, `VehiclesConfigure.paint` | server, standalone | 1+ / 1- | Native execution pending
`INHERITED-WORLD-001` | World | `existing_fully_specified` | `World.SetGravity` | — | server, standalone | 1+ / 1- | Native execution pending

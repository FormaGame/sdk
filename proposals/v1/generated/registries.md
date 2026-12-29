# Creator registries

Proposal only. See [dispatch rules](../platform/interception.md) and [binding handoff](../handoffs/unreal-creator.md). The grant below is additional to the registration grant. Exact floors and role dependencies are in [registry.json](registry.json).

## Events

### application.suspending

`forma.events.application.suspending` · local · runtime.read · core · Runtime.GetInfo

Fields `state: string`.
Application → `FormaApplicationSuspendingEventCallback` · edge · filter none

### experience.loaded

`forma.events.experience.loaded` · local · experience.read · core · Experience.GetInfo

Fields `experience: string`, `epoch: integer`.
Experience → `FormaExperienceLoadedEventCallback` · edge · filter none

### resource.changed

`forma.events.resource.changed` · local · resources · core · Resources.GetState

Fields `resource: FormaResourceId`, `state: FormaResourceState`.
Resources → `FormaResourceChangedEventCallback` · edge · filter resource

### dependency.changed

`forma.events.dependency.changed` · local · resources · core · Resources.GetDependencies

Fields `resource: FormaResourceId`, `state: FormaResourceState`.
Dependencies → `FormaDependencyChangedEventCallback` · edge · filter resource

### world.ready

`forma.events.world.ready` · local · world.read · core · World.GetInfo

Fields `map: FormaMapId`, `epoch: integer`.
World → `FormaWorldReadyEventCallback` · edge · filter none

### map.changed

`forma.events.map.changed` · local · maps.read · core · Maps.GetInfo

Fields `map: FormaMapId`, `epoch: integer`.
World → `FormaMapChangedEventCallback` · edge · filter none

### player.joined

`forma.events.player.joined` · authority · player.read · core · Players.List

Fields `player: FormaPlayerId`.
Session → `FormaPlayerJoinedEventCallback` · edge · filter player

### player.left

`forma.events.player.left` · authority · player.read · core · Players.List

Fields `player: FormaPlayerId`, `reason: string`.
Session → `FormaPlayerLeftEventCallback` · edge · filter player

### character.selected

`forma.events.character.selected` · authority · character.read · core · Character.Get

Fields `player: FormaPlayerId`, `character: FormaCharacterId`.
Character → `FormaCharacterSelectedEventCallback` · edge · filter player

### character.spawned

`forma.events.character.spawned` · authority · character.read · core · Character.Get

Fields `player: FormaPlayerId`, `entity: FormaEntityId`.
Character → `FormaCharacterSpawnedEventCallback` · edge · filter player

### movement.changed

`forma.events.movement.changed` · local · movement.read · core · Movement.GetProfile

Fields `entity: FormaEntityId`, `mode: FormaMovementMode`.
Movement → `FormaMovementChangedEventCallback` · edge · filter entity

### animation.notify

`forma.events.animation.notify` · presentation · animation.play · core · Animation.Play

Fields `entity: FormaEntityId`, `clip: FormaAssetId`, `cue: string`.
Animation → `FormaAnimationNotifyEventCallback` · edge · filter entity

### clothing.changed

`forma.events.clothing.changed` · local · appearance.read · core · Appearance.GetProfile

Fields `player: FormaPlayerId`, `slot: string`, `revision: integer`.
Appearance → `FormaClothingChangedEventCallback` · edge · filter player

### health.changed

`forma.events.health.changed` · local · health.read · core · Health.GetState

Fields `entity: FormaEntityId`, `current: number`, `maximum: number`, `player?: FormaPlayerId`.
Health → `FormaHealthChangedEventCallback` · edge · filter entity

### damage.applied

`forma.events.damage.applied` · authority · damage.read · core · Damage.OnHit

Fields `entity: FormaEntityId`, `hit: FormaDamageInfo`.
Damage → `FormaDamageAppliedEventCallback` · edge · filter entity

### health.died

`forma.events.health.died` · authority · health.read · core · Health.GetState

Fields `entity: FormaEntityId`, `source?: FormaEntityId`, `player?: FormaPlayerId`.
Health → `FormaHealthDiedEventCallback` · edge · filter entity

### entity.created

`forma.events.entity.created` · local · entities.read · core · Entities.GetInfo

Fields `entity: FormaEntityId`, `asset: FormaAssetId`.
Entities → `FormaEntityCreatedEventCallback` · edge · filter entity

### entity.destroyed

`forma.events.entity.destroyed` · local · entities.read · core · Entities.GetInfo

Fields `entity: FormaEntityId`.
Entities → `FormaEntityDestroyedEventCallback` · edge · filter entity

### streaming.changed

`forma.events.streaming.changed` · local · world.read · streaming · Streaming.GetRegion

Fields `region: string`, `available: boolean`.
Streaming → `FormaStreamingChangedEventCallback` · edge · filter none

### physics.contact

`forma.events.physics.contact` · authority · physics.read · core · Physics.GetState

Fields `entity: FormaEntityId`, `other?: FormaEntityId`, `point: FormaVector3`.
Physics → `FormaPhysicsContactEventCallback` · sample · filter entity

### interaction.changed

`forma.events.interaction.changed` · authority · interactions.read · core · Interactions.GetSlots

Fields `entity: FormaEntityId`, `player: FormaPlayerId`, `phase: FormaPhase`, `slot: integer`, `action: string`.
Interactions → `FormaInteractionChangedEventCallback` · edge · filter entity

### zone.entered

`forma.events.zone.entered` · authority · zones.register · core · Zones.Register

Fields `zone: string`, `player: FormaPlayerId`.
Zones → `FormaZoneEnteredEventCallback` · edge · filter zone

### zone.exited

`forma.events.zone.exited` · authority · zones.register · core · Zones.Register

Fields `zone: string`, `player: FormaPlayerId`.
Zones → `FormaZoneExitedEventCallback` · edge · filter zone

### vehicle.seat

`forma.events.vehicle.seat` · local · vehicles.read · vehicles · Vehicles.GetState

Fields `entity: FormaEntityId`, `seat: integer`, `state: FormaSeatState`.
Vehicles → `FormaVehicleSeatEventCallback` · edge · filter entity

### weapon.fired

`forma.events.weapon.fired` · authority · weapons.read · weapons · Weapons.GetState

Fields `entity: FormaEntityId`, `asset: FormaAssetId`.
Weapons → `FormaWeaponFiredEventCallback` · edge · filter entity

### input.action

`forma.events.input.action` · presentation · input.bind · core · Input.Register

Fields `action: string`, `phase: FormaInputPhase`, `value: number`.
Input → `FormaInputActionEventCallback` · sample · filter action

### camera.changed

`forma.events.camera.changed` · presentation · camera.control · core · Camera.Create

Fields `active: boolean`.
Camera → `FormaCameraChangedEventCallback` · edge · filter none

### ui.focus

`forma.events.ui.focus` · presentation · ui.focus · core · UI.Focus

Fields `focused: boolean`, `view: string`.
UI → `FormaUiFocusEventCallback` · edge · filter none

### session.changed

`forma.events.session.changed` · local · session.read · core · Session.Get

Fields `active: boolean`, `mode: FormaMode`.
Session → `FormaSessionChangedEventCallback` · edge · filter none

### connection.changed

`forma.events.connection.changed` · server · connections.admit · admission · Connections.Decide

Fields `status: FormaAdmission`.
Admission → `FormaConnectionChangedEventCallback` · edge · filter none

### storage.committed

`forma.events.storage.committed` · authority · storage.read · core · Storage.Read

Fields `key: FormaKey`, `revision: integer`.
Storage → `FormaStorageCommittedEventCallback` · edge · filter none

### travel.completed

`forma.events.travel.completed` · server · travel.transfer · travel · Travel.Transfer

Fields `player: FormaPlayerId`, `destination: FormaDestination`.
Travel → `FormaTravelCompletedEventCallback` · edge · filter player

### ai.finished

`forma.events.ai.finished` · authority · ai.control · ai · AI.Order

Fields `entity: FormaEntityId`, `order: FormaOrderKind`, `reached: boolean`.
AI → `FormaAiFinishedEventCallback` · edge · filter entity

### experience.stopping

`forma.events.experience.stopping` · local · experience.read · core · Experience.GetInfo

Fields `experience: string`, `epoch: integer`.
Experience → `FormaExperienceStoppingEventCallback` · edge · filter none

### resource.failed

`forma.events.resource.failed` · local · resources · core · Resources.GetState

Fields `resource: FormaResourceId`, `code: string`.
Resources → `FormaResourceFailedEventCallback` · edge · filter resource

### character.removed

`forma.events.character.removed` · authority · character.read · core · Character.Get

Fields `player: FormaPlayerId`, `character: FormaCharacterId`.
Character → `FormaCharacterRemovedEventCallback` · edge · filter player

### animation.ended

`forma.events.animation.ended` · presentation · animation.play · core · Animation.Play

Fields `entity: FormaEntityId`, `clip: FormaAssetId`, `cancelled: boolean`.
Animation → `FormaAnimationEndedEventCallback` · edge · filter entity

### vehicle.damaged

`forma.events.vehicle.damaged` · authority · vehicles.read · vehicles · Vehicles.GetState

Fields `entity: FormaEntityId`, `integrity: number`.
Vehicles → `FormaVehicleDamagedEventCallback` · edge · filter entity

### weapon.reloaded

`forma.events.weapon.reloaded` · authority · weapons.read · weapons · Weapons.GetState

Fields `entity: FormaEntityId`, `magazine: integer`.
Weapons → `FormaWeaponReloadedEventCallback` · edge · filter entity

### interaction.progress

`forma.events.interaction.progress` · presentation · prompts.show · core · Prompts.Show

Fields `entity: FormaEntityId`, `progress: number`, `action: string`, `revision: integer`.
Interactions → `FormaInteractionProgressEventCallback` · sample · filter entity

### ui.ready

`forma.events.ui.ready` · presentation · webui.message · webui · WebUI.OnReady

Fields `view: string`.
WebUI → `FormaUiReadyEventCallback` · edge · filter none

### travel.failed

`forma.events.travel.failed` · server · travel.transfer · travel · Travel.Transfer

Fields `player: FormaPlayerId`, `code: string`.
Travel → `FormaTravelFailedEventCallback` · edge · filter player

### application.resumed

`forma.events.application.resumed` · local · runtime.read · core · Runtime.GetInfo

Fields `epoch: integer`.
Application → `FormaApplicationResumedEventCallback` · edge · filter none

### experience.failed

`forma.events.experience.failed` · local · experience.read · core · Experience.GetInfo

Fields `code: string`.
Experience → `FormaExperienceFailedEventCallback` · edge · filter none

### world.leaving

`forma.events.world.leaving` · local · world.read · core · World.GetInfo

Fields `epoch: integer`, `map: FormaMapId`.
World → `FormaWorldLeavingEventCallback` · edge · filter none

### player.possessed

`forma.events.player.possessed` · local · player.read · core · Player.GetPawn

Fields `player: FormaPlayerId`, `entity: FormaEntityId`, `epoch: integer`.
Player → `FormaPlayerPossessedEventCallback` · edge · filter player

### player.released

`forma.events.player.released` · local · player.read · core · Player.GetPawn

Fields `player: FormaPlayerId`, `entity: FormaEntityId`, `epoch: integer`.
Player → `FormaPlayerReleasedEventCallback` · edge · filter player

### character.created

`forma.events.character.created` · authority · character.control · core · Character.Create

Fields `player: FormaPlayerId`, `character: FormaCharacterId`.
Character → `FormaCharacterCreatedEventCallback` · edge · filter player

### character.saved

`forma.events.character.saved` · authority · character.control · core · Character.Save

Fields `player: FormaPlayerId`, `character: FormaCharacterId`, `revision: integer`.
Character → `FormaCharacterSavedEventCallback` · edge · filter player

### character.deleted

`forma.events.character.deleted` · authority · character.control · core · Character.Delete

Fields `player: FormaPlayerId`, `character: FormaCharacterId`.
Character → `FormaCharacterDeletedEventCallback` · edge · filter player

### appearance.changed

`forma.events.appearance.changed` · local · appearance.read · core · Appearance.GetProfile

Fields `player: FormaPlayerId`, `revision: integer`.
Appearance → `FormaAppearanceChangedEventCallback` · edge · filter player

### attribute.changed

`forma.events.attribute.changed` · local · attributes.read · core · Attributes.Get

Fields `entity: FormaEntityId`, `key: string`, `effective: number`, `revision: integer`.
Attributes → `FormaAttributeChangedEventCallback` · edge · filter entity

### motion.landed

`forma.events.motion.landed` · local · movement.read · core · Movement.GetState

Fields `entity: FormaEntityId`, `point: FormaVector3`.
Movement → `FormaMotionLandedEventCallback` · edge · filter entity

### motion.corrected

`forma.events.motion.corrected` · presentation · movement.read · core · Movement.GetState

Fields `entity: FormaEntityId`, `epoch: integer`, `velocity: FormaVector3`.
Movement → `FormaMotionCorrectedEventCallback` · sample · filter entity

### ragdoll.changed

`forma.events.ragdoll.changed` · authority · ragdoll.control · ragdoll · Ragdoll.Activate

Fields `entity: FormaEntityId`, `active: boolean`.
Ragdoll → `FormaRagdollChangedEventCallback` · edge · filter entity

### entity.entered

`forma.events.entity.entered` · local · entities.read · core · Entities.GetInfo

Fields `entity: FormaEntityId`.
Entities → `FormaEntityEnteredEventCallback` · edge · filter entity

### entity.left

`forma.events.entity.left` · local · entities.read · core · Entities.GetInfo

Fields `entity: FormaEntityId`.
Entities → `FormaEntityLeftEventCallback` · edge · filter entity

### entity.metadata

`forma.events.entity.metadata` · local · entities.read · core · Entities.GetInfo

Fields `entity: FormaEntityId`, `revision: integer`.
Entities → `FormaEntityMetadataEventCallback` · edge · filter entity

### component.changed

`forma.events.component.changed` · authority · components.read · core · Components.List

Fields `entity: FormaEntityId`, `kind: FormaComponentKind`, `revision: integer`, `removed: boolean`.
Components → `FormaComponentChangedEventCallback` · edge · filter entity

### attachment.changed

`forma.events.attachment.changed` · local · entities.read · core · Attachments.GetParent

Fields `entity: FormaEntityId`, `parent?: FormaEntityId`.
Attachments → `FormaAttachmentChangedEventCallback` · edge · filter entity

### interaction.focus

`forma.events.interaction.focus` · presentation · interactions.focus · core · Interactions.GetFocus

Fields `target: FormaFocusTarget`.
Interactions → `FormaInteractionFocusEventCallback` · edge · filter none

### interaction.available

`forma.events.interaction.available` · authority · interactions.read · core · Interactions.GetSlots

Fields `entity: FormaEntityId`, `action: string`, `enabled: boolean`.
Interactions → `FormaInteractionAvailableEventCallback` · edge · filter entity

### vehicle.engine

`forma.events.vehicle.engine` · local · vehicles.read · vehicles · Vehicles.GetState

Fields `entity: FormaEntityId`, `running: boolean`.
Vehicles → `FormaVehicleEngineEventCallback` · edge · filter entity

### vehicle.systems

`forma.events.vehicle.systems` · local · vehicles.read · vehicles · Vehicles.GetSystems

Fields `entity: FormaEntityId`, `state: FormaVehicleSystems`.
Vehicles → `FormaVehicleSystemsEventCallback` · edge · filter entity

### weapon.equipped

`forma.events.weapon.equipped` · local · weapons.read · weapons · Weapons.GetCombat

Fields `entity: FormaEntityId`, `asset?: FormaAssetId`.
Weapons → `FormaWeaponEquippedEventCallback` · edge · filter entity

### health.recovered

`forma.events.health.recovered` · authority · health.read · core · Health.GetState

Fields `entity: FormaEntityId`, `current: number`.
Health → `FormaHealthRecoveredEventCallback` · edge · filter entity

### input.rebound

`forma.events.input.rebound` · presentation · input.bind · core · Input.Get

Fields `action: string`, `binding: FormaAction`.
Input → `FormaInputReboundEventCallback` · edge · filter action

### camera.restored

`forma.events.camera.restored` · presentation · camera.control · core · Camera.GetState

Fields `active: boolean`.
Camera → `FormaCameraRestoredEventCallback` · edge · filter none

### ui.closed

`forma.events.ui.closed` · presentation · ui.create · core · UI.GetState

Fields `view: string`.
UI → `FormaUiClosedEventCallback` · edge · filter none

### audio.ended

`forma.events.audio.ended` · presentation · audio.play · core · Audio.GetState

Fields `clip: FormaAssetId`, `cancelled: boolean`.
Audio → `FormaAudioEndedEventCallback` · edge · filter none

### voice.changed

`forma.events.voice.changed` · presentation · voice.activity · voice · Voice.Activity

Fields `player: FormaPlayerId`, `speaking: boolean`.
Voice → `FormaVoiceChangedEventCallback` · edge · filter player

### network.disconnected

`forma.events.network.disconnected` · client · network.client · network · Network.Send

Fields `reason: string`.
Network → `FormaNetworkDisconnectedEventCallback` · edge · filter none

### state.deleted

`forma.events.state.deleted` · local · state.read · core · State.Get

Fields `key: string`, `revision: integer`.
State → `FormaStateDeletedEventCallback` · edge · filter key

### instance.changed

`forma.events.instance.changed` · server · instances.control · instances · Instances.Get

Fields `player: FormaPlayerId`, `instance: string`.
Instances → `FormaInstanceChangedEventCallback` · edge · filter player

### storage.deleted

`forma.events.storage.deleted` · authority · storage.read · core · Storage.Read

Fields `key: FormaKey`, `revision: integer`.
Storage → `FormaStorageDeletedEventCallback` · edge · filter none

### travel.started

`forma.events.travel.started` · server · travel.transfer · travel · Travel.Transfer

Fields `player: FormaPlayerId`, `destination: FormaDestination`.
Travel → `FormaTravelStartedEventCallback` · edge · filter player

### feature.changed

`forma.events.feature.changed` · local · features.read · core · Features.List

Fields `slot: FormaFeatureSlot`, `info: FormaFeatureInfo`.
Features → `FormaFeatureChangedEventCallback` · edge · filter none

### game.changed

`forma.events.game.changed` · local · game.read · core · Game.GetState

Fields `state: FormaGameState`.
Game → `FormaGameChangedEventCallback` · edge · filter none

### weather.changed

`forma.events.weather.changed` · local · world.read · core · World.GetClimate

Fields `revision: integer`.
World → `FormaWeatherChangedEventCallback` · edge · filter none

### ai.perceived

`forma.events.ai.perceived` · authority · ai.read · ai · AI.Perception

Fields `entity: FormaEntityId`, `stimulus: FormaSense`.
AI → `FormaAiPerceivedEventCallback` · edge · filter entity

## Hooks

### character.spawn

`forma.hooks.character.spawn` · authority · character.control · core · Character.Select

Fields `player: FormaPlayerId`, `character: FormaCharacterId`, `profile: FormaAssetId`.
Return `FormaCharacterSpawnDecision` · editable profile · cancel True · replace True

### character.respawn

`forma.hooks.character.respawn` · authority · character.control · core · Character.Respawn

Fields `player: FormaPlayerId`, `spawn: string`.
Return `FormaCharacterRespawnDecision` · editable spawn · cancel True · replace True

### damage.apply

`forma.hooks.damage.apply` · authority · damage.apply · core · Damage.Apply

Fields `entity: FormaEntityId`, `source?: FormaEntityId`, `amount: number`, `kind: string`, `player?: FormaPlayerId`.
Return `FormaDamageApplyDecision` · editable amount · cancel True · replace True

### health.change

`forma.hooks.health.change` · authority · health.control · core · Health.Set

Fields `entity: FormaEntityId`, `player?: FormaPlayerId`, `value: number`, `maximum: number`.
Return `FormaHealthChangeDecision` · editable value · cancel True · replace True

### vehicle.enter

`forma.hooks.vehicle.enter` · authority · vehicles.control · vehicles · Vehicles.Enter

Fields `player: FormaPlayerId`, `entity: FormaEntityId`, `seat: integer`.
Return `FormaVehicleEnterDecision` · editable seat · cancel True · replace True

### vehicle.exit

`forma.hooks.vehicle.exit` · authority · vehicles.control · vehicles · Vehicles.Exit

Fields `player: FormaPlayerId`, `entity: FormaEntityId`.
Return `FormaVehicleExitDecision` · editable none · cancel True · replace False

### interaction.begin

`forma.hooks.interaction.begin` · authority · interactions.register · core · Interactions.Register

Fields `entity: FormaEntityId`, `player: FormaPlayerId`, `action: string`.
Return `FormaInteractionBeginDecision` · editable none · cancel True · replace False

### interaction.complete

`forma.hooks.interaction.complete` · authority · interactions.register · core · Interactions.Complete

Fields `entity: FormaEntityId`, `player: FormaPlayerId`, `action: string`.
Return `FormaInteractionCompleteDecision` · editable none · cancel True · replace False

### entity.create

`forma.hooks.entity.create` · authority · entities.create · core · Entities.Create

Fields `asset: FormaAssetId`, `transform: FormaTransform`.
Return `FormaEntityCreateDecision` · editable transform · cancel True · replace True

### entity.destroy

`forma.hooks.entity.destroy` · authority · entities.destroy · core · Entities.Destroy

Fields `entity: FormaEntityId`.
Return `FormaEntityDestroyDecision` · editable none · cancel True · replace False

### weapon.equip

`forma.hooks.weapon.equip` · authority · weapons.control · weapons · Weapons.Equip

Fields `player: FormaPlayerId`, `asset: FormaAssetId`.
Return `FormaWeaponEquipDecision` · editable asset · cancel True · replace True

### movement.change

`forma.hooks.movement.change` · authority · movement.control · core · Movement.SetMode

Fields `player: FormaPlayerId`, `mode: FormaMovementMode`.
Return `FormaMovementChangeDecision` · editable mode · cancel True · replace True

### camera.change

`forma.hooks.camera.change` · presentation · camera.control · core · Camera.Blend

Fields `durationMs: integer`, `camera: string`.
Return `FormaCameraChangeDecision` · editable durationMs · cancel True · replace True

### player.possess

`forma.hooks.player.possess` · authority · player.possess · core · Player.Possess

Fields `player: FormaPlayerId`, `entity: FormaEntityId`, `profile: FormaAssetId`.
Return `FormaPlayerPossessDecision` · editable profile · cancel True · replace True

### player.teleport

`forma.hooks.player.teleport` · authority · player.control · core · Player.RequestTeleport

Fields `player: FormaPlayerId`, `transform: FormaTransform`.
Return `FormaPlayerTeleportDecision` · editable transform · cancel True · replace True

### clothing.equip

`forma.hooks.clothing.equip` · authority · clothing.edit · core · Clothing.Equip

Fields `player: FormaPlayerId`, `slot: string`, `asset: FormaAssetId`.
Return `FormaClothingEquipDecision` · editable asset · cancel True · replace True

### appearance.apply

`forma.hooks.appearance.apply` · authority · appearance.edit · core · Appearance.Apply

Fields `player: FormaPlayerId`, `revision: integer`.
Return `FormaAppearanceApplyDecision` · editable none · cancel True · replace False

### attribute.set

`forma.hooks.attribute.set` · authority · attributes.edit · core · Attributes.Set

Fields `entity: FormaEntityId`, `key: string`, `value: number`.
Return `FormaAttributeSetDecision` · editable value · cancel True · replace True

### vehicle.engine

`forma.hooks.vehicle.engine` · authority · vehicles.control · vehicles · Vehicles.SetEngine

Fields `entity: FormaEntityId`, `running: boolean`.
Return `FormaVehicleEngineDecision` · editable none · cancel True · replace False

### weapon.fire

`forma.hooks.weapon.fire` · authority · weapons.control · weapons · Weapons.Fire

Fields `player: FormaPlayerId`, `direction: FormaVector3`.
Return `FormaWeaponFireDecision` · editable none · cancel True · replace False

### weapon.reload

`forma.hooks.weapon.reload` · authority · weapons.control · weapons · Weapons.Reload

Fields `entity: FormaEntityId`.
Return `FormaWeaponReloadDecision` · editable none · cancel True · replace False

### movement.traverse

`forma.hooks.movement.traverse` · authority · movement.control · core · Movement.Traverse

Fields `entity: FormaEntityId`, `mode: FormaMovementMode`, `target: FormaVector3`.
Return `FormaMovementTraverseDecision` · editable none · cancel True · replace False

### entity.transform

`forma.hooks.entity.transform` · authority · entities.edit · core · Entities.SetTransform

Fields `entity: FormaEntityId`, `transform: FormaTransform`.
Return `FormaEntityTransformDecision` · editable transform · cancel True · replace True

### world.transition

`forma.hooks.world.transition` · authority · world.transition · core · World.Transition

Fields `map: FormaMapId`, `spawn: string`.
Return `FormaWorldTransitionDecision` · editable spawn · cancel True · replace True

### ai.order

`forma.hooks.ai.order` · authority · ai.control · ai · AI.Order

Fields `entity: FormaEntityId`, `kind: FormaOrderKind`.
Return `FormaAiOrderDecision` · editable none · cancel True · replace False

## Components

### staticMesh

`forma.components.staticMesh` · authority · entities.edit · core · Entities.Configure

Parent prop · config `FormaMeshComponent`

### skeletalMesh

`forma.components.skeletalMesh` · authority · animation.play · core · Animation.Play

Parent rig · config `FormaRigComponent`

### light

`forma.components.light` · authority · environment.control · core · Lighting.Apply

Parent scene · config `FormaLightComponent`

### audioSource

`forma.components.audioSource` · authority · audio.play · core · Audio.Play

Parent scene · config `FormaSourceComponent`

### camera

`forma.components.camera` · authority · camera.control · core · Camera.Create

Parent socket · config `FormaLensComponent`

### collision

`forma.components.collision` · authority · physics.control · core · Physics.Configure

Parent body · config `FormaVolumeComponent`

### trigger

`forma.components.trigger` · authority · zones.register · core · Zones.Register

Parent scene · config `FormaTriggerComponent`

### interaction

`forma.components.interaction` · authority · interactions.register · core · Interactions.Register

Parent scene · config `FormaInteractionComponent`

### particle

`forma.components.particle` · authority · effects.play · core · Effects.Play

Parent scene · config `FormaParticleComponent`

### physics

`forma.components.physics` · authority · physics.control · core · Physics.Configure

Parent body · config `FormaBodyOptions`

### movement

`forma.components.movement` · authority · movement.control · core · Movement.ApplyProfile

Parent pawn · config `FormaMotionComponent`

### attributes

`forma.components.attributes` · authority · attributes.edit · core · Attributes.Set

Parent agent · config `FormaStatsComponent`

### health

`forma.components.health` · authority · health.control · core · Health.Recover

Parent agent · config `FormaVitalComponent`

### navigationObstacle

`forma.components.navigationObstacle` · authority · navigation.read · core · Navigation.Project

Parent scene · config `FormaObstacleComponent`

## Slots

### hud

`forma.slots.hud` · presentation · hud.control · core · HUD.SetVisible

Native overlay · interface 1.0.0 · profile required False

### interaction

`forma.slots.interaction` · presentation · prompts.show · core · Prompts.Show

Native prompts · interface 1.0.0 · profile required False

### respawn

`forma.slots.respawn` · authority · character.control · core · Character.Respawn

Native respawn · interface 1.0.0 · profile required False

### camera

`forma.slots.camera` · presentation · camera.control · core · Camera.Create

Native follow · interface 1.0.0 · profile required False

### selection

`forma.slots.selection` · authority · character.control · core · Character.Select

Native chooser · interface 1.0.0 · profile required False

### movement

`forma.slots.movement` · authority · movement.control · core · Movement.ApplyProfile

Native walking · interface 1.0.0 · profile required True

### map

`forma.slots.map` · authority · world.transition · core · World.Transition

Native launchMap · interface 1.0.0 · profile required True

### input

`forma.slots.input` · presentation · input.bind · core · Input.PushContext

Native gameplay · interface 1.0.0 · profile required False

### controller

`forma.slots.controller` · authority · player.possess · core · Player.Possess

Native humanoid · interface 1.0.0 · profile required True

## Feature matrix

Feature | Version | Direct surface
---|---|---
core | 1.0.0 | Animation.Control, Animation.GetClip, Animation.GetState, Animation.List, Animation.Play, Animation.PlayMontage, Animation.PlayOn, Animation.SetPose, Appearance.Apply, Appearance.GetProfile, Appearance.GetSchema, Appearance.ListBodies, Appearance.Set, Assets.GetInfo, Assets.List, Assets.Load, Assets.Unload, Attachments.Attach, Attachments.Bind, Attachments.Detach, Attachments.GetParent, Attributes.Get, Attributes.Modify, Attributes.Set, Audio.Attach, Audio.Control, Audio.GetState, Audio.Play, Audio.PlayLocal, Audio.PlayLoop, Audio.Playlist, Audio.Seek, Audio.SetGroup, Audio.SetVolume, Audio.Stop, Camera.Attach, Camera.Blend, Camera.Create, Camera.Destroy, Camera.Effect, Camera.Follow, Camera.GetState, Camera.Restore, Camera.SetFov, Character.Create, Character.Delete, Character.Get, Character.GetSaved, Character.List, Character.Respawn, Character.Save, Character.Select, Clothing.ApplyOutfit, Clothing.DeleteOutfit, Clothing.Equip, Clothing.GetOutfit, Clothing.IsCompatible, Clothing.ListOutfits, Clothing.SaveOutfit, Clothing.SetLayer, Clothing.Unequip, Commands.Execute, Commands.Register, Commands.Suggest, Commands.Unregister, Components.Add, Components.Get, Components.List, Components.Remove, Components.Update, Config.Get, Config.Has, Controls.Get, Controls.Restrict, Cursor.SetVisible, Damage.Apply, Damage.OnHit, Damage.Resolve, Debug.Trace, Drawing.Submit, Effects.Attach, Effects.Play, Entities.Configure, Entities.Create, Entities.CreateLocal, Entities.CreatePersistent, Entities.Destroy, Entities.Exists, Entities.Find, Entities.GetInfo, Entities.GetLocal, Entities.Query, Entities.ReleaseLocal, Entities.RequestControl, Entities.ResolvePersistent, Entities.SetLocal, Entities.SetMetadata, Entities.SetTransform, Environment.Set, Environment.SetSurface, Events.Emit, Events.Off, Events.On, Events.Once, Events.Publish, Events.Subscribe, Experience.GetInfo, Exports.Call, Exports.Has, Exports.Register, Exports.RegisterAsync, Exports.Request, Exports.Unregister, Features.Get, Features.List, Features.Register, Files.Delete, Files.List, Files.Read, Files.Write, Game.GetState, Game.SetPhase, HUD.SetVisible, Health.Change, Health.Get, Health.GetState, Health.Recover, Health.Set, Hooks.After, Hooks.Before, Hooks.Remove, Hooks.Replace, IK.SetTarget, Input.Get, Input.PushContext, Input.Rebind, Input.Register, Interactions.Cancel, Interactions.Complete, Interactions.GetFocus, Interactions.GetSlots, Interactions.OnFocus, Interactions.Register, Interactions.RegisterProfile, Interactions.Release, Interactions.Reserve, Interactions.SetAvailable, Interactions.Synchronize, Interactions.Unregister, Interactions.Use, JSON.Decode, JSON.Encode, Lighting.Apply, Localization.Get, Log.Error, Log.Info, Log.Warn, Log.Write, MapUI.Pin, MapUI.Route, Maps.Check, Maps.Find, Maps.GetInfo, Maps.List, Markers.Create, Materials.SetColor, Materials.SetTexture, Math.Convert, Math.Direction, Math.Distance, Math.Interpolate, Math.Normalize, Movement.ApplyProfile, Movement.GetProfile, Movement.GetState, Movement.Modify, Movement.SetMode, Movement.SetVelocity, Movement.Traverse, NativeEvents.Subscribe, Navigation.FindPath, Navigation.Project, Navigation.RequestPath, Notifications.Show, Permissions.Has, Physics.ApplyForce, Physics.ApplyImpulse, Physics.ApplyTorque, Physics.Configure, Physics.GetState, Physics.Overlap, Physics.Raycast, Physics.Sweep, Player.GetId, Player.GetInfo, Player.GetLocal, Player.GetPawn, Player.Possess, Player.RequestTeleport, Player.Spectate, Player.Unpossess, Players.Find, Players.List, Previews.Create, Prompts.Show, Prompts.Update, Resources.GetCurrent, Resources.GetDependencies, Resources.GetInfo, Resources.GetState, Resources.IsRunning, Resources.OnDependency, Resources.OnStart, Resources.OnStop, Runtime.GetInfo, Runtime.HasCapability, Runtime.OnReadiness, Screen.GetMetrics, Screen.GetSize, Screen.Project, Session.Get, Session.OnChange, Settings.Delete, Settings.Get, Settings.Set, Spawns.Find, State.Delete, State.Get, State.Set, State.Subscribe, Storage.Checkpoint, Storage.Delete, Storage.GetRevision, Storage.List, Storage.Migrate, Storage.Read, Storage.Restore, Storage.Transaction, Storage.Write, Subscriptions.Unsubscribe, Tags.Add, Tags.Get, Tasks.Cancel, Tasks.Defer, Time.Get, Time.SetScale, Timers.Clear, Timers.IsActive, Timers.SetInterval, Timers.SetTimeout, UI.Confirm, UI.Create, UI.Destroy, UI.Focus, UI.GetState, UI.Identify, UI.Patch, UI.Progress, UI.Select, UI.Update, Weather.Transition, World.GetClimate, World.GetInfo, World.SetClock, World.SetGravity, World.Transition, Zones.Register
vehicles | 1.0.0 | VehicleHandling.Apply, VehicleHandling.Get, Vehicles.Configure, Vehicles.Create, Vehicles.Enter, Vehicles.Exit, Vehicles.GetSpec, Vehicles.GetState, Vehicles.GetSystems, Vehicles.Repair, Vehicles.SetEngine, Vehicles.SetEquipment, Vehicles.SetSystems, Vehicles.Telemetry
weapons | 1.0.0 | Weapons.Configure, Weapons.Equip, Weapons.Fire, Weapons.GetCombat, Weapons.GetState, Weapons.Reload, Weapons.SetReserve, Weapons.Unequip
ai | 1.0.0 | AI.GetState, AI.Move, AI.Order, AI.OrderGroup, AI.Perception, AI.SetBehaviour, AI.SetRelation, AI.Spawn
voice | 1.0.0 | Voice.Activity, Voice.Effect, Voice.SetChannel, Voice.SetProximity
identity | 1.0.0 | Identity.Resolve
travel | 1.0.0 | Travel.Resolve, Travel.Transfer
admission | 1.0.0 | Connections.Decide, Connections.IsAllowed, Connections.OnRequest, Connections.Request, Session.Join, Session.Search
instances | 1.0.0 | Instances.Create, Instances.Destroy, Instances.Get, Instances.Move
http | 1.0.0 | HTTP.Request
vault | 1.0.0 | Secrets.Get
webui | 1.0.0 | WebUI.Close, WebUI.Create, WebUI.Mount, WebUI.On, WebUI.OnReady, WebUI.Open, WebUI.Request, WebUI.Send
composition | 1.0.0 | Clothing.ApplyDesign, Clothing.GetTemplate, Clothing.ValidateDesign, Previews.Apply, Previews.ShowDesign, Textures.Compose, Textures.Release
database | 1.0.0 | Database.Execute
network | 1.0.0 | Network.Broadcast, Network.On, Network.Request, Network.Send, Network.SendTo, Replication.GetAudience, Replication.GetAuthority, Replication.SetVisible, Server.GetInfo, Server.OnConnection, Session.Leave
media | 1.0.0 | Media.Play
cinematics | 1.0.0 | Cinematics.Play
ragdoll | 1.0.0 | Ragdoll.Activate, Ragdoll.Recover
streaming | 1.0.0 | Interiors.Enter, Streaming.GetRegion, Streaming.List, Streaming.Request

## Example requirements

File | Role | Floor | Grants | Modules
---|---|---|---|---
[01-hello.lua](../examples/01-hello.lua) | standalone | 0.1.0 | log, resources | core
[02-commands.lua](../examples/02-commands.lua) | standalone | 0.1.0 | commands | core
[03-lifecycle.lua](../examples/03-lifecycle.lua) | standalone | 0.1.0 | log, resources | core
[04-events.lua](../examples/04-events.lua) | standalone | 0.2.0 | events.emit, events.subscribe, log | core
[05-exports.lua](../examples/05-exports.lua) | standalone | 0.2.0 | exports.register | core
[06-timers.lua](../examples/06-timers.lua) | standalone | 0.2.0 | log, timers | core
[07-config.lua](../examples/07-config.lua) | standalone | 0.2.0 | config.read, log | core
[08-permissions.lua](../examples/08-permissions.lua) | standalone | 0.2.0 | log, permissions.check | core
[09-player.lua](../examples/09-player.lua) | standalone | 0.3.0 | log, player.read | core
[10-keybinding.lua](../examples/10-keybinding.lua) | standalone | 0.5.0 | input.bind, notifications.show | core
[11-spawn.lua](../examples/11-spawn.lua) | standalone | 0.4.0 | entities.create, log, spawns.read | core
[12-interaction.lua](../examples/12-interaction.lua) | standalone | 0.4.0 | interactions.register, log, maps.read | core
[13-seating.lua](../examples/13-seating.lua) | standalone | 0.4.0 | interactions.register, maps.read, timers | core
[14-atm.lua](../examples/14-atm.lua) | standalone | 0.6.0 | interactions.register, maps.read, notifications.show, permissions.check, storage.read | core
[15-zone.lua](../examples/15-zone.lua) | standalone | 0.4.0 | log, zones.register | core
[16-clothing.lua](../examples/16-clothing.lua) | standalone | 0.5.0 | character.read, clothing.read, player.read, previews.create | core
[17-design.lua](../examples/17-design.lua) | standalone | 0.8.0 | previews.create, textures.create | composition, core
[18-webui.lua](../examples/18-webui.lua) | standalone | 0.5.0 | webui.create, webui.message | core, webui
[19-multiplayer.lua](../examples/19-multiplayer.lua) | client | 0.7.0 | log, network.client | core, network
[19-server.lua](../examples/19-server.lua) | server | 0.7.0 | log, network.receive | core, network
[20-persistent.lua](../examples/20-persistent.lua) | standalone | 0.6.0 | log, player.read, storage.read, storage.write | core
[21-vehicle.lua](../examples/21-vehicle.lua) | standalone | 0.8.0 | entities.read, log, maps.read, player.read, vehicles.control, vehicles.read | core, vehicles
[22-camera.lua](../examples/22-camera.lua) | standalone | 0.8.0 | camera.control, maps.read, timers | core
[23-cleanup.lua](../examples/23-cleanup.lua) | standalone | 0.2.0 | events.subscribe, log, resources | core
[24-travel.lua](../examples/24-travel.lua) | server | 0.11.0 | connections.admit, interactions.register, log, maps.read, player.read, travel.transfer | admission, core, identity, network, travel
[25-dependency.lua](../examples/25-dependency.lua) | standalone | 0.2.0 | exports.call, log, resources | core
[26-shield.lua](../examples/26-shield.lua) | standalone | 0.8.0 | damage.apply, entities.read, health.read, hooks.before, hooks.remove, log, native.observe, player.read, resources, subscriptions.remove | core
[27-hud.lua](../examples/27-hud.lua) | standalone | 0.5.0 | features.provide, hud.control, ui.create | core
[28-clinic.lua](../examples/28-clinic.lua) | standalone | 0.4.0 | character.control, hooks.replace, maps.read | core
[29-providers.lua](../examples/29-providers.lua) | standalone | 0.9.0 | camera.control, character.control, character.read, features.provide, health.read, input.bind, interactions.focus, log, movement.control, native.observe, notifications.show, player.possess, player.read, runtime.read, subscriptions.remove, tasks, world.transition | core
[airport/client/main.lua](../examples/airport/client/main.lua) | client | 0.7.0 | commands, network.client, network.receive, notifications.show, ui.create | core, network
[airport/server/main.lua](../examples/airport/server/main.lua) | server | 0.11.0 | connections.admit, interactions.register, maps.read, network.receive, network.server, player.read, server.read, timers, travel.transfer | admission, core, identity, network, travel
[arena/client/main.lua](../examples/arena/client/main.lua) | client | 0.7.0 | state.read, ui.create | core, network
[arena/server/main.lua](../examples/arena/server/main.lua) | server | 0.8.0 | damage.apply, damage.read, entities.read, health.control, health.read, hooks.before, log, native.observe, state.write | core, network
[builder/client/main.lua](../examples/builder/client/main.lua) | standalone | 0.8.0 | components.add, components.read, entities.create, entities.destroy, environment.control, input.bind, log, spawns.read | core
[circuit/client/main.lua](../examples/circuit/client/main.lua) | client | 0.7.0 | network.receive, notifications.show | core, network
[circuit/server/main.lua](../examples/circuit/server/main.lua) | server | 0.8.0 | maps.read, network.server, player.read, server.read, time.read, vehicles.read, zones.register | core, network, vehicles
[civic/client/main.lua](../examples/civic/client/main.lua) | client | 0.5.0 | features.provide, interactions.focus, prompts.show, subscriptions.remove | core
[civic/server/main.lua](../examples/civic/server/main.lua) | server | 0.7.0 | interactions.register, log, maps.read, permissions.check, server.read | core, network
[flight/client/main.lua](../examples/flight/client/main.lua) | standalone | 0.8.0 | camera.control, entities.create, entities.destroy, entities.read, movement.control, player.possess, player.read, spawns.read | core
[haunt/client/main.lua](../examples/haunt/client/main.lua) | client | 0.8.0 | audio.play, state.read | core, network
[haunt/server/main.lua](../examples/haunt/server/main.lua) | server | 0.8.0 | ai.control, ai.read, spawns.read, state.write, timers | ai, core, network
[housing/server/main.lua](../examples/housing/server/main.lua) | server | 0.7.0 | instances.control, instances.create, interactions.register, log, maps.read, permissions.check | core, instances, network
[hunt/client/main.lua](../examples/hunt/client/main.lua) | standalone | 0.6.0 | commands, entities.create, entities.destroy, entities.read, interactions.register, log, maps.read, notifications.show, player.read, resources, storage.read, storage.write, timers | core
[phone/client/main.lua](../examples/phone/client/main.lua) | standalone | 0.5.0 | input.bind, ui.create, ui.focus, world.read | core
[storage.lua](../examples/storage.lua) | standalone | 0.6.0 | log, storage.read, storage.write | core
[store/client/main.lua](../examples/store/client/main.lua) | client | 0.7.0 | network.client, network.receive, notifications.show, webui.create, webui.message | core, network, webui
[store/server/main.lua](../examples/store/server/main.lua) | server | 0.7.0 | exports.call, interactions.register, maps.read, network.receive, network.server, permissions.check | core, network
[tailor/client/main.lua](../examples/tailor/client/main.lua) | standalone | 0.8.0 | character.read, clothing.read, log, notifications.show, player.read, previews.create, storage.write, ui.create | composition, core
[wild/client/main.lua](../examples/wild/client/main.lua) | standalone | 0.8.0 | animation.play, entities.create, entities.destroy, input.bind, player.possess, player.read, spawns.read | core
[workshop/client/main.lua](../examples/workshop/client/main.lua) | standalone | 0.6.0 | input.bind, notifications.show, storage.read, storage.write | core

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

### player.ready

`forma.events.player.ready` · authority · player.read · core · Players.List

Fields `player: FormaPlayerId`.
Session → `FormaPlayerReadyEventCallback` · edge · filter player

### player.team

`forma.events.player.team` · local · player.read · core · Player.GetContext

Fields `player: FormaPlayerId`, `team: string`.
Player → `FormaPlayerTeamEventCallback` · edge · filter player

### player.frozen

`forma.events.player.frozen` · local · player.read · core · Player.GetContext

Fields `player: FormaPlayerId`, `frozen: boolean`.
Player → `FormaPlayerFrozenEventCallback` · edge · filter player

### character.despawned

`forma.events.character.despawned` · authority · character.control · core · Character.Despawn

Fields `player: FormaPlayerId`, `character: FormaCharacterId`.
Character → `FormaCharacterDespawnedEventCallback` · edge · filter player

### character.cloned

`forma.events.character.cloned` · authority · character.control · core · Character.Clone

Fields `player: FormaPlayerId`, `character: FormaCharacterId`.
Character → `FormaCharacterClonedEventCallback` · edge · filter player

### entity.ownership

`forma.events.entity.ownership` · local · entities.read · network · Replication.GetAuthority

Fields `entity: FormaEntityId`, `controller?: FormaPlayerId`, `epoch: integer`.
Entities → `FormaEntityOwnershipEventCallback` · edge · filter entity

### entity.cloned

`forma.events.entity.cloned` · authority · entities.create · core · Entities.Clone

Fields `entity: FormaEntityId`, `source: FormaEntityId`.
Entities → `FormaEntityClonedEventCallback` · edge · filter entity

### physics.constraintbroken

`forma.events.physics.constraintbroken` · authority · physics.control · core · Physics.CreateConstraint

Fields `entity: FormaEntityId`, `kind: FormaConstraintKind`.
Physics → `FormaPhysicsConstraintbrokenEventCallback` · edge · filter entity

### vehicle.door

`forma.events.vehicle.door` · local · vehicles.read · vehicles · Vehicles.GetState

Fields `entity: FormaEntityId`, `part: FormaDoorPart`, `action: FormaPartAction`.
Vehicles → `FormaVehicleDoorEventCallback` · edge · filter entity

### vehicle.window

`forma.events.vehicle.window` · local · vehicles.read · vehicles · Vehicles.GetState

Fields `entity: FormaEntityId`, `index: integer`, `action: FormaPartAction`.
Vehicles → `FormaVehicleWindowEventCallback` · edge · filter entity

### vehicle.lights

`forma.events.vehicle.lights` · local · vehicles.read · vehicles · Vehicles.GetSystems

Fields `entity: FormaEntityId`, `lights: FormaVehicleLights`.
Vehicles → `FormaVehicleLightsEventCallback` · edge · filter entity

### vehicle.trailer

`forma.events.vehicle.trailer` · local · vehicles.read · vehicles · Vehicles.GetState

Fields `entity: FormaEntityId`, `trailer?: FormaEntityId`.
Vehicles → `FormaVehicleTrailerEventCallback` · edge · filter entity

### vehicle.handling

`forma.events.vehicle.handling` · local · vehicles.read · vehicles · VehicleHandling.Get

Fields `entity: FormaEntityId`, `property: FormaHandlingProperty`, `value: number`.
Vehicles → `FormaVehicleHandlingEventCallback` · edge · filter entity

### vehicle.visuals

`forma.events.vehicle.visuals` · local · vehicles.read · vehicles · Vehicles.GetVisuals

Fields `entity: FormaEntityId`, `revision: integer`.
Vehicles → `FormaVehicleVisualsEventCallback` · edge · filter entity

### health.incapacitated

`forma.events.health.incapacitated` · authority · health.control · core · Health.Incapacitate

Fields `entity: FormaEntityId`, `reason: string`.
Health → `FormaHealthIncapacitatedEventCallback` · edge · filter entity

### health.revived

`forma.events.health.revived` · authority · health.control · core · Health.Revive

Fields `entity: FormaEntityId`, `health: number`.
Health → `FormaHealthRevivedEventCallback` · edge · filter entity

### status.applied

`forma.events.status.applied` · local · status.read · core · StatusEffects.List

Fields `entity: FormaEntityId`, `effect: string`, `stacks: integer`.
StatusEffects → `FormaStatusAppliedEventCallback` · edge · filter effect

### status.removed

`forma.events.status.removed` · local · status.read · core · StatusEffects.List

Fields `entity: FormaEntityId`, `effect: string`.
StatusEffects → `FormaStatusRemovedEventCallback` · edge · filter effect

### status.expired

`forma.events.status.expired` · local · status.read · core · StatusEffects.List

Fields `entity: FormaEntityId`, `effect: string`.
StatusEffects → `FormaStatusExpiredEventCallback` · edge · filter effect

### weapon.holstered

`forma.events.weapon.holstered` · local · weapons.read · weapons · Weapons.GetState

Fields `entity: FormaEntityId`, `holstered: boolean`.
Weapons → `FormaWeaponHolsteredEventCallback` · edge · filter entity

### weapon.projectileimpact

`forma.events.weapon.projectileimpact` · authority · weapons.control · weapons · Weapons.SpawnProjectile

Fields `entity: FormaEntityId`, `point: FormaVector3`, `target?: FormaEntityId`.
Weapons → `FormaWeaponProjectileimpactEventCallback` · edge · filter entity

### weapon.meleehit

`forma.events.weapon.meleehit` · authority · weapons.control · weapons · Weapons.MeleeAttack

Fields `entity: FormaEntityId`, `target: FormaEntityId`.
Weapons → `FormaWeaponMeleehitEventCallback` · edge · filter entity

### input.device

`forma.events.input.device` · presentation · input.bind · core · Input.GetActiveDevice

Fields `device: FormaInputDevice`.
Input → `FormaInputDeviceEventCallback` · edge · filter none

### camera.mode

`forma.events.camera.mode` · presentation · camera.control · core · Camera.SetMode

Fields `mode: FormaCameraMode`.
Camera → `FormaCameraModeEventCallback` · edge · filter none

### weather.lightning

`forma.events.weather.lightning` · local · world.read · core · World.GetClimate

Fields `position: FormaVector3`, `intensity: number`.
Weather → `FormaWeatherLightningEventCallback` · edge · filter none

### environment.calendar

`forma.events.environment.calendar` · local · world.read · core · World.GetInfo

Fields `calendar: FormaCalendarConfig`.
Environment → `FormaEnvironmentCalendarEventCallback` · edge · filter none

### audio.zone

`forma.events.audio.zone` · presentation · audio.play · core · Audio.RegisterZone

Fields `zone: string`, `entered: boolean`.
Audio → `FormaAudioZoneEventCallback` · edge · filter zone

### voice.channel

`forma.events.voice.channel` · server · voice.control · voice · Voice.CreateChannel

Fields `channel: string`, `player: FormaPlayerId`, `joined: boolean`.
Voice → `FormaVoiceChannelEventCallback` · edge · filter channel

### voice.muted

`forma.events.voice.muted` · server · voice.control · voice · Voice.SetMuted

Fields `player: FormaPlayerId`, `muted: boolean`.
Voice → `FormaVoiceMutedEventCallback` · edge · filter player

### instance.created

`forma.events.instance.created` · server · instances.create · instances · Instances.Create

Fields `instance: string`, `map: FormaMapId`.
Instances → `FormaInstanceCreatedEventCallback` · edge · filter instance

### instance.destroyed

`forma.events.instance.destroyed` · server · instances.control · instances · Instances.Destroy

Fields `instance: string`.
Instances → `FormaInstanceDestroyedEventCallback` · edge · filter instance

### server.maintenance

`forma.events.server.maintenance` · server · server.admin · network · Server.SetMaintenance

Fields `enabled: boolean`, `reason: string`.
Server → `FormaServerMaintenanceEventCallback` · edge · filter none

### server.moderation

`forma.events.server.moderation` · server · server.admin · network · Server.Ban

Fields `player: FormaPlayerId`, `action: FormaModerationAction`, `reason: string`.
Server → `FormaServerModerationEventCallback` · edge · filter player

### resource.reloaded

`forma.events.resource.reloaded` · local · resources · core · Resources.GetState

Fields `resource: FormaResourceId`, `generation: integer`.
Resources → `FormaResourceReloadedEventCallback` · edge · filter resource

### travel.cancelled

`forma.events.travel.cancelled` · server · travel.transfer · travel · Travel.Cancel

Fields `player: FormaPlayerId`, `transferId: string`.
Travel → `FormaTravelCancelledEventCallback` · edge · filter player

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

### connection.decide

`forma.hooks.connection.decide` · server · connections.admit · admission · Connections.Decide

Fields `request: string`, `allow: boolean`.
Return `FormaConnectionDecideDecision` · editable none · cancel True · replace False

### server.kick

`forma.hooks.server.kick` · server · server.admin · network · Server.Kick

Fields `player: FormaPlayerId`, `reason: string`.
Return `FormaServerKickDecision` · editable reason · cancel True · replace True

### server.announce

`forma.hooks.server.announce` · server · server.admin · network · Server.Announce

Fields `message: string`, `category: string`.
Return `FormaServerAnnounceDecision` · editable message · cancel True · replace True

### health.incapacitate

`forma.hooks.health.incapacitate` · authority · health.control · core · Health.Incapacitate

Fields `entity: FormaEntityId`, `reason: string`.
Return `FormaHealthIncapacitateDecision` · editable reason · cancel True · replace True

### status.apply

`forma.hooks.status.apply` · authority · status.control · core · StatusEffects.Apply

Fields `entity: FormaEntityId`, `effect: string`, `amount: integer`.
Return `FormaStatusApplyDecision` · editable amount · cancel True · replace True

### vehicle.handling

`forma.hooks.vehicle.handling` · authority · vehicles.tune · vehicles · VehicleHandling.Apply

Fields `entity: FormaEntityId`, `profile: FormaAssetId`.
Return `FormaVehicleHandlingDecision` · editable profile · cancel True · replace True

### vehicle.repair

`forma.hooks.vehicle.repair` · authority · vehicles.control · vehicles · Vehicles.Repair

Fields `entity: FormaEntityId`, `amount: number`.
Return `FormaVehicleRepairDecision` · editable amount · cancel True · replace True

### weapon.projectile

`forma.hooks.weapon.projectile` · authority · weapons.control · weapons · Weapons.SpawnProjectile

Fields `entity: FormaEntityId`, `asset: FormaAssetId`, `amount: number`.
Return `FormaWeaponProjectileDecision` · editable amount · cancel True · replace True

### weather.change

`forma.hooks.weather.change` · authority · environment.control · core · Weather.Transition

Fields `durationMs: integer`, `profile: FormaAssetId`.
Return `FormaWeatherChangeDecision` · editable durationMs · cancel True · replace True

### environment.calendar

`forma.hooks.environment.calendar` · authority · environment.control · core · Environment.SetCalendar

Fields `hour: number`, `frozen: boolean`.
Return `FormaEnvironmentCalendarDecision` · editable none · cancel True · replace False

### instance.move

`forma.hooks.instance.move` · server · instances.control · instances · Instances.Move

Fields `player: FormaPlayerId`, `instance: string`.
Return `FormaInstanceMoveDecision` · editable instance · cancel True · replace True

### travel.request

`forma.hooks.travel.request` · server · travel.transfer · travel · Travel.Transfer

Fields `player: FormaPlayerId`, `destination: FormaDestination`, `spawn: string`.
Return `FormaTravelRequestDecision` · editable spawn · cancel True · replace True

### entity.ownership

`forma.hooks.entity.ownership` · server · entities.control · core · Entities.TransferOwnership

Fields `entity: FormaEntityId`, `player: FormaPlayerId`.
Return `FormaEntityOwnershipDecision` · editable none · cancel True · replace False

### physics.constraint

`forma.hooks.physics.constraint` · authority · physics.control · core · Physics.CreateConstraint

Fields `entity: FormaEntityId`, `kind: FormaConstraintKind`.
Return `FormaPhysicsConstraintDecision` · editable none · cancel True · replace False

### resource.reload

`forma.hooks.resource.reload` · server · server.admin · network · Resources.Reload

Fields `resource: FormaResourceId`.
Return `FormaResourceReloadDecision` · editable none · cancel True · replace False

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

### transform

`forma.components.transform` · authority · entities.edit · core · Entities.SetTransform

Parent scene · config `FormaTransformComponent`

### physicsConstraint

`forma.components.physicsConstraint` · authority · physics.control · core · Physics.CreateConstraint

Parent body · config `FormaConstraintComponent`

### animation

`forma.components.animation` · authority · animation.play · core · Animation.PlayOn

Parent rig · config `FormaAnimationComponent`

### damageReceiver

`forma.components.damageReceiver` · authority · damage.apply · core · Damage.Apply

Parent entity · config `FormaDamageReceiverComponent`

### inventoryAttachment

`forma.components.inventoryAttachment` · authority · entities.edit · core · Entities.Configure

Parent entity · config `FormaInventoryAttachmentComponent`

### equipmentAttachment

`forma.components.equipmentAttachment` · authority · weapons.control · weapons · Weapons.Equip

Parent character · config `FormaEquipmentAttachmentComponent`

### vehicleSeat

`forma.components.vehicleSeat` · authority · vehicles.control · vehicles · Vehicles.Enter

Parent vehicle · config `FormaVehicleSeatComponent`

### wheel

`forma.components.wheel` · authority · vehicles.tune · vehicles · VehicleHandling.Apply

Parent vehicle · config `FormaWheelComponent`

### socket

`forma.components.socket` · authority · attachments.edit · core · Attachments.Bind

Parent scene · config `FormaSocketComponent`

### worldUI

`forma.components.worldUI` · authority · webui.mount · webui · WebUI.Mount

Parent scene · config `FormaWorldUIComponent`

### decal

`forma.components.decal` · authority · effects.play · core · Effects.SpawnDecal

Parent scene · config `FormaDecalComponent`

### replicatedState

`forma.components.replicatedState` · authority · state.write · core · State.SetScoped

Parent entity · config `FormaReplicatedStateComponent`

### scriptData

`forma.components.scriptData` · authority · entities.edit · core · Entities.SetMetadata

Parent entity · config `FormaScriptDataComponent`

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

### combat

`forma.slots.combat` · authority · weapons.control · weapons · Weapons.Fire

Native combat · interface 1.0.0 · profile required False

### damage

`forma.slots.damage` · authority · damage.apply · core · Damage.Resolve

Native damage · interface 1.0.0 · profile required False

### weather

`forma.slots.weather` · authority · environment.control · core · Weather.Transition

Native weather · interface 1.0.0 · profile required False

### minimap

`forma.slots.minimap` · presentation · map.markers · core · MapUI.ConfigureMinimap

Native minimap · interface 1.0.0 · profile required False

### voice

`forma.slots.voice` · server · voice.control · voice · Voice.SetChannel

Native voice · interface 1.0.0 · profile required False

## Feature matrix

Feature | Version | Direct surface
---|---|---
core | 1.0.0 | Animation.CheckCompatibility, Animation.ClearBoneOffsets, Animation.Control, Animation.GetBoneTransform, Animation.GetBones, Animation.GetClip, Animation.GetState, Animation.List, Animation.Play, Animation.PlayEmote, Animation.PlayMontage, Animation.PlayOn, Animation.Register, Animation.SetAimOffset, Animation.SetBoneOffset, Animation.SetLocomotionOverride, Animation.SetPose, Animation.Stop, Appearance.Apply, Appearance.GetChannels, Appearance.GetProfile, Appearance.GetSchema, Appearance.ListBodies, Appearance.Reset, Appearance.Set, Appearance.SetExpression, Appearance.SetFeature, Assets.CheckCompatibility, Assets.GetBudget, Assets.GetInfo, Assets.GetProgress, Assets.List, Assets.Load, Assets.Preload, Assets.Register, Assets.Unload, Attachments.Attach, Attachments.Bind, Attachments.BindRelative, Attachments.Detach, Attachments.GetChildren, Attachments.GetParent, Attachments.GetSocketTransform, Attachments.GetSockets, Attributes.Get, Attributes.Modify, Attributes.Set, Audio.Attach, Audio.Control, Audio.GetState, Audio.Play, Audio.PlayLocal, Audio.PlayLoop, Audio.Playlist, Audio.RegisterSound, Audio.RegisterZone, Audio.Seek, Audio.SetGroup, Audio.SetOcclusion, Audio.SetVolume, Audio.Stop, Camera.Attach, Camera.Blend, Camera.Configure, Camera.Create, Camera.CreateRenderTarget, Camera.Destroy, Camera.DestroyRenderTarget, Camera.Effect, Camera.Follow, Camera.GetState, Camera.LookAt, Camera.Restore, Camera.SetFov, Camera.SetLimits, Camera.SetMode, Camera.SetPriority, Camera.Shake, Character.Clone, Character.Create, Character.Delete, Character.Despawn, Character.Get, Character.GetSaved, Character.List, Character.ListArchetypes, Character.ListPresets, Character.RegisterArchetype, Character.Respawn, Character.Save, Character.Select, Character.Spawn, Clothing.ApplyOutfit, Clothing.DeleteOutfit, Clothing.Equip, Clothing.GetOutfit, Clothing.HideSlot, Clothing.IsCompatible, Clothing.ListCatalog, Clothing.ListOutfits, Clothing.PreviewOnMannequin, Clothing.RestoreSlot, Clothing.SaveOutfit, Clothing.SerializeOutfit, Clothing.SetLayer, Clothing.SetMaterial, Clothing.Unequip, Commands.Execute, Commands.Register, Commands.Suggest, Commands.Unregister, Components.Add, Components.Get, Components.GetRules, Components.List, Components.Remove, Components.Reset, Components.Serialize, Components.SetEnabled, Components.Update, Config.Get, Config.Has, Config.List, Config.OnReload, Controls.Get, Controls.Restrict, Cursor.SetVisible, Damage.Apply, Damage.OnHit, Damage.Resolve, Debug.GetMetrics, Debug.InspectEntity, Debug.Profile, Debug.Trace, Drawing.Submit, Effects.Attach, Effects.Play, Effects.RemoveDecal, Effects.SetParameter, Effects.SpawnDecal, Effects.Stop, Entities.Clone, Entities.Configure, Entities.Create, Entities.CreateAsync, Entities.CreateBatch, Entities.CreateLocal, Entities.CreatePersistent, Entities.Destroy, Entities.Exists, Entities.Find, Entities.FindByDefinition, Entities.FindByNetworkId, Entities.FindByTag, Entities.FindClosest, Entities.FindInZone, Entities.GetBounds, Entities.GetInfo, Entities.GetLocal, Entities.GetNetworkId, Entities.MoveSmooth, Entities.Query, Entities.RegisterDefinition, Entities.ReleaseControl, Entities.ReleaseLocal, Entities.RequestControl, Entities.ResolvePersistent, Entities.SetLocal, Entities.SetMetadata, Entities.SetRenderProperties, Entities.SetTransform, Entities.Teleport, Entities.TransferOwnership, Environment.GetSunState, Environment.Set, Environment.SetCalendar, Environment.SetSky, Environment.SetSurface, Events.Emit, Events.Off, Events.On, Events.Once, Events.Publish, Events.Subscribe, Experience.GetInfo, Exports.Call, Exports.CheckCompatibility, Exports.Has, Exports.List, Exports.Register, Exports.RegisterAsync, Exports.RegisterVersioned, Exports.Request, Exports.Unregister, Features.Get, Features.List, Features.Register, Files.DecodeToml, Files.Delete, Files.Exists, Files.GetQuota, Files.List, Files.Read, Files.ReadBinary, Files.ReadPackaged, Files.Write, Files.WriteBinary, Game.GetState, Game.SetPhase, HUD.RegisterElement, HUD.SetElementVisible, HUD.SetVisible, HUD.UpdateElement, Health.Change, Health.Get, Health.GetDamageHistory, Health.GetState, Health.Incapacitate, Health.Recover, Health.Revive, Health.Set, Health.SetImmunity, Health.SetMaximum, Health.SetRegeneration, Health.SetResistance, Hooks.After, Hooks.Before, Hooks.Remove, Hooks.Replace, IK.ClearTarget, IK.ResetPose, IK.SetHeadTracking, IK.SetPoseLayer, IK.SetTarget, Input.ActivateContext, Input.Consume, Input.DeactivateContext, Input.Get, Input.GetActiveDevice, Input.GetAxis, Input.GetGlyph, Input.PushContext, Input.Rebind, Input.Register, Input.RegisterContext, Input.ResetBinding, Input.SetVibration, Input.Unregister, Interactions.Cancel, Interactions.Complete, Interactions.GetFocus, Interactions.GetOccupancy, Interactions.GetSlots, Interactions.OnFocus, Interactions.Register, Interactions.RegisterByModel, Interactions.RegisterByTag, Interactions.RegisterGroup, Interactions.RegisterProfile, Interactions.RegisterWorld, Interactions.RegisterZone, Interactions.Release, Interactions.Reserve, Interactions.SetAlignment, Interactions.SetAvailable, Interactions.Synchronize, Interactions.Unregister, Interactions.UpdateOptions, Interactions.Use, Interiors.Configure, JSON.Decode, JSON.Encode, Lighting.Apply, Lighting.CreateLight, Lighting.DestroyLight, Lighting.UpdateLight, Localization.Get, Log.Error, Log.Info, Log.Warn, Log.Write, MapUI.ClearRoute, MapUI.ConfigureMinimap, MapUI.Pin, MapUI.RemovePin, MapUI.Route, MapUI.SetWaypoint, Maps.Check, Maps.Find, Maps.GetInfo, Maps.GetNamedLocations, Maps.GetRoads, Maps.List, Maps.Register, Markers.Create, Materials.Replace, Materials.Restore, Materials.SetColor, Materials.SetScalar, Materials.SetTexture, Materials.SetVector, Math.BoundsIntersect, Math.ComposeTransform, Math.Convert, Math.Direction, Math.Distance, Math.EvaluateCurve, Math.EvaluateGradient, Math.Interpolate, Math.InvertTransform, Math.Lerp, Math.LookAt, Math.Normalize, Math.Project, Math.RayIntersectPlane, Math.RayIntersectSphere, Math.Reflect, Math.SeededRandom, Math.Slerp, Math.ToQuaternion, Math.ToRotator, Movement.AddImpulse, Movement.AddModifier, Movement.ApplyProfile, Movement.GetProfile, Movement.GetState, Movement.Modify, Movement.RegisterController, Movement.RegisterProfile, Movement.RemoveModifier, Movement.ResetProfile, Movement.SetMode, Movement.SetRootMotion, Movement.SetVelocity, Movement.Traverse, NativeEvents.Subscribe, Navigation.AddDynamicLink, Navigation.FindPath, Navigation.FindReachable, Navigation.Project, Navigation.RequestPath, Navigation.ValidatePath, Notifications.Show, Permissions.Has, Permissions.HasRole, Physics.ApplyForce, Physics.ApplyForceAt, Physics.ApplyImpulse, Physics.ApplyTorque, Physics.Configure, Physics.CreateConstraint, Physics.GetState, Physics.GroundCheck, Physics.Overlap, Physics.Raycast, Physics.RaycastMulti, Physics.ReleaseConstraint, Physics.SetAngularVelocity, Physics.SetCollisionFilter, Physics.SetSleeping, Physics.SetVelocity, Physics.Sweep, Player.GetConnection, Player.GetContext, Player.GetId, Player.GetInfo, Player.GetLocal, Player.GetPawn, Player.Possess, Player.RequestTeleport, Player.SetFrozen, Player.SetGroup, Player.SetSpawn, Player.SetTeam, Player.Spectate, Player.StopSpectating, Player.TransferPossession, Player.Unpossess, Players.Count, Players.Find, Players.FindBySession, Players.FindNearby, Players.List, Previews.Create, Prompts.Show, Prompts.Update, Resources.GetCurrent, Resources.GetDependencies, Resources.GetDependents, Resources.GetInfo, Resources.GetMetadata, Resources.GetOwnedObjects, Resources.GetState, Resources.IsRunning, Resources.OnDependency, Resources.OnStart, Resources.OnStop, Runtime.GetInfo, Runtime.HasCapability, Runtime.OnReadiness, Screen.Deproject, Screen.Fade, Screen.GetMetrics, Screen.GetSize, Screen.Project, Screen.SetPostProcess, Session.Get, Session.OnChange, Settings.Delete, Settings.Get, Settings.Set, Spawns.Find, State.BatchSet, State.CompareAndSet, State.Delete, State.Get, State.GetScoped, State.ListKeys, State.Set, State.SetScoped, State.Subscribe, State.SubscribeScoped, StatusEffects.Apply, StatusEffects.List, StatusEffects.Refresh, StatusEffects.Register, StatusEffects.Remove, StatusEffects.SetImmunity, Storage.BatchRead, Storage.BatchWrite, Storage.Checkpoint, Storage.CompareAndSwap, Storage.Delete, Storage.Exists, Storage.GetRevision, Storage.Increment, Storage.List, Storage.Migrate, Storage.Read, Storage.Restore, Storage.SetExpiry, Storage.Transaction, Storage.Watch, Storage.Write, Subscriptions.Unsubscribe, Tags.Add, Tags.Get, Tags.Has, Tags.Remove, Tasks.Cancel, Tasks.Defer, Time.Get, Time.SetScale, Timers.Clear, Timers.IsActive, Timers.SetInterval, Timers.SetTimeout, UI.Confirm, UI.Create, UI.Destroy, UI.Focus, UI.GetState, UI.Identify, UI.Patch, UI.Progress, UI.PromptNumber, UI.PromptText, UI.Select, UI.SetLoadingScreen, UI.ShowContextMenu, UI.ShowRadialMenu, UI.Update, Weather.GetLocalState, Weather.RegisterZone, Weather.SetPreset, Weather.Transition, Weather.TriggerLightning, World.GetClimate, World.GetInfo, World.SetClock, World.SetGravity, World.SetVariant, World.Transition, Zones.GetOccupants, Zones.Register, Zones.RegisterShape, Zones.Remove
vehicles | 1.0.0 | VehicleHandling.Apply, VehicleHandling.ApplyAircraftProfile, VehicleHandling.ApplyMarineProfile, VehicleHandling.ApplyRotorcraftProfile, VehicleHandling.Get, VehicleHandling.GetProperty, VehicleHandling.Reset, VehicleHandling.SetProperty, VehicleHandling.Validate, Vehicles.AttachTrailer, Vehicles.Configure, Vehicles.Create, Vehicles.DetachTrailer, Vehicles.Enter, Vehicles.Exit, Vehicles.GetCustomizationCatalog, Vehicles.GetOccupants, Vehicles.GetSpec, Vehicles.GetState, Vehicles.GetSystems, Vehicles.GetVisuals, Vehicles.PreviewVisuals, Vehicles.Recover, Vehicles.RegisterDefinition, Vehicles.Repair, Vehicles.ReserveSeat, Vehicles.RestoreVisuals, Vehicles.SelectGear, Vehicles.SetDoor, Vehicles.SetEngine, Vehicles.SetEquipment, Vehicles.SetLights, Vehicles.SetLock, Vehicles.SetPlate, Vehicles.SetSystems, Vehicles.SetVisuals, Vehicles.SetWheelCondition, Vehicles.SetWindow, Vehicles.SwitchSeat, Vehicles.Telemetry
weapons | 1.0.0 | Weapons.CancelReload, Weapons.Configure, Weapons.Draw, Weapons.Drop, Weapons.Equip, Weapons.EquipItem, Weapons.Fire, Weapons.GetCombat, Weapons.GetEquipment, Weapons.GetState, Weapons.Holster, Weapons.MeleeAttack, Weapons.Pickup, Weapons.RegisterDefinition, Weapons.RegisterEquipment, Weapons.Reload, Weapons.SetAim, Weapons.SetBlocking, Weapons.SetDurability, Weapons.SetReserve, Weapons.SpawnProjectile, Weapons.Unequip, Weapons.UnequipItem
ai | 1.0.0 | AI.CancelOrder, AI.Despawn, AI.GetState, AI.Move, AI.Order, AI.OrderGroup, AI.Perception, AI.QueueSequence, AI.RegisterProfile, AI.SetBehaviour, AI.SetPerceptionConfig, AI.SetPopulation, AI.SetRelation, AI.Spawn
voice | 1.0.0 | Voice.Activity, Voice.CreateChannel, Voice.DestroyChannel, Voice.Effect, Voice.GetMembers, Voice.GetState, Voice.SetChannel, Voice.SetDeafened, Voice.SetMuted, Voice.SetProximity
identity | 1.0.0 | Identity.Resolve
travel | 1.0.0 | Travel.Cancel, Travel.GetNetworkInfo, Travel.GetStatus, Travel.ListDestinations, Travel.RecoverTransfer, Travel.Resolve, Travel.Transfer
admission | 1.0.0 | Connections.Decide, Connections.Defer, Connections.GetQueue, Connections.IsAllowed, Connections.OnRequest, Connections.Request, Connections.SetProgress, Connections.SetWhitelist, Session.Join, Session.Search
instances | 1.0.0 | Instances.AssignEntity, Instances.Configure, Instances.Create, Instances.Destroy, Instances.Get, Instances.GetOccupancy, Instances.List, Instances.Move, Instances.RemovePlayer
http | 1.0.0 | HTTP.Request, HTTP.Send, HTTP.SendWebhook
vault | 1.0.0 | Secrets.Get
webui | 1.0.0 | WebUI.Close, WebUI.Configure, WebUI.Create, WebUI.Destroy, WebUI.Mount, WebUI.Navigate, WebUI.On, WebUI.OnError, WebUI.OnReady, WebUI.Open, WebUI.Request, WebUI.Send, WebUI.SetFocus, WebUI.SetVisible
composition | 1.0.0 | Clothing.ApplyDesign, Clothing.GetTemplate, Clothing.ValidateDesign, Previews.Apply, Previews.ShowDesign, Textures.Compose, Textures.Release
database | 1.0.0 | Database.Execute, Database.Query, Database.Transaction
network | 1.0.0 | Network.Broadcast, Network.GetStats, Network.On, Network.Request, Network.RequestClient, Network.Send, Network.SendTo, Network.SendToGroup, Network.SendToInstance, Network.SendToProximity, Network.SendUnreliable, Replication.GetAudience, Replication.GetAuthority, Replication.SetDormancy, Replication.SetPolicy, Replication.SetVisible, Resources.Reload, Resources.Restart, Server.Announce, Server.Audit, Server.Ban, Server.GetConfig, Server.GetInfo, Server.GetModerationRecords, Server.Kick, Server.OnConnection, Server.SetConfig, Server.SetMaintenance, Server.Shutdown, Server.Unban, Session.Leave
media | 1.0.0 | Media.Control, Media.GetState, Media.Play, Media.SetSubtitles, Media.Sync
cinematics | 1.0.0 | Cinematics.Play, Cinematics.PlaySpline, Cinematics.Stop
ragdoll | 1.0.0 | Ragdoll.Activate, Ragdoll.Recover
streaming | 1.0.0 | Interiors.Enter, Streaming.GetProgress, Streaming.GetRegion, Streaming.List, Streaming.LoadSublevel, Streaming.PreloadArea, Streaming.Request, Streaming.SetDataLayer, Streaming.UnloadSublevel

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
[29-providers.lua](../examples/29-providers.lua) | standalone | 0.9.0 | camera.control, character.control, character.read, damage.apply, environment.control, features.provide, health.read, input.bind, interactions.focus, log, map.markers, movement.control, native.observe, notifications.show, player.possess, player.read, runtime.read, subscriptions.remove, tasks, weapons.control, world.transition | core, weapons
[30-voice-provider.lua](../examples/30-voice-provider.lua) | server | 0.11.0 | features.provide, voice.control | core, network, voice
[airport/client/main.lua](../examples/airport/client/main.lua) | client | 0.7.0 | commands, network.client, network.receive, notifications.show, ui.create | core, network
[airport/server/main.lua](../examples/airport/server/main.lua) | server | 0.11.0 | connections.admit, interactions.register, maps.read, network.receive, network.server, player.read, server.read, timers, travel.transfer | admission, core, identity, network, travel
[apartments/server/main.lua](../examples/apartments/server/main.lua) | server | 0.9.0 | commands, instances.control, instances.create, interiors.control, resources | core, instances, network
[arena/client/main.lua](../examples/arena/client/main.lua) | client | 0.7.0 | state.read, ui.create | core, network
[arena/server/main.lua](../examples/arena/server/main.lua) | server | 0.8.0 | damage.apply, damage.read, entities.read, health.control, health.read, hooks.before, log, native.observe, state.write | core, network
[banking/server/main.lua](../examples/banking/server/main.lua) | server | 0.7.0 | commands, log, resources, storage.read, storage.write, subscriptions.remove | core, network
[builder/client/main.lua](../examples/builder/client/main.lua) | standalone | 0.8.0 | components.add, components.read, entities.create, entities.destroy, environment.control, input.bind, log, spawns.read | core
[character-creator/client/main.lua](../examples/character-creator/client/main.lua) | standalone | 0.8.0 | appearance.edit, appearance.read, character.read, player.read, previews.create, resources, ui.create | core
[circuit/client/main.lua](../examples/circuit/client/main.lua) | client | 0.7.0 | network.receive, notifications.show | core, network
[circuit/server/main.lua](../examples/circuit/server/main.lua) | server | 0.8.0 | maps.read, network.server, player.read, server.read, time.read, vehicles.read, zones.register | core, network, vehicles
[civic/client/main.lua](../examples/civic/client/main.lua) | client | 0.5.0 | features.provide, interactions.focus, prompts.show, subscriptions.remove | core
[civic/server/main.lua](../examples/civic/server/main.lua) | server | 0.7.0 | interactions.register, log, maps.read, permissions.check, server.read | core, network
[custom-combat/client/main.lua](../examples/custom-combat/client/main.lua) | standalone | 0.8.0 | commands, damage.apply, hooks.before, hooks.remove, player.read, resources, weapons.control | core, weapons
[dynamic-weather/client/main.lua](../examples/dynamic-weather/client/main.lua) | standalone | 0.8.0 | environment.control, resources, subscriptions.remove | core
[farming/client/main.lua](../examples/farming/client/main.lua) | standalone | 0.4.0 | entities.create, entities.destroy, interactions.register, log, resources, world.read, zones.register | core
[flight/client/main.lua](../examples/flight/client/main.lua) | standalone | 0.8.0 | camera.control, entities.create, entities.destroy, entities.read, movement.control, player.possess, player.read, spawns.read | core
[furniture/client/main.lua](../examples/furniture/client/main.lua) | standalone | 0.4.0 | interactions.register, log, resources | core
[garage/client/main.lua](../examples/garage/client/main.lua) | standalone | 0.8.0 | entities.destroy, resources, vehicles.control, vehicles.create, vehicles.read | core, vehicles
[haunt/client/main.lua](../examples/haunt/client/main.lua) | client | 0.8.0 | audio.play, state.read | core, network
[haunt/server/main.lua](../examples/haunt/server/main.lua) | server | 0.8.0 | ai.control, ai.read, spawns.read, state.write, timers | ai, core, network
[hello/client/main.lua](../examples/hello/client/main.lua) | standalone | 0.1.0 | commands, log, resources | core
[housing/server/main.lua](../examples/housing/server/main.lua) | server | 0.7.0 | instances.control, instances.create, interactions.register, log, maps.read, permissions.check | core, instances, network
[hunt/client/main.lua](../examples/hunt/client/main.lua) | standalone | 0.6.0 | commands, entities.create, entities.destroy, entities.read, interactions.register, log, maps.read, notifications.show, player.read, resources, storage.read, storage.write, timers | core
[lobby/server/main.lua](../examples/lobby/server/main.lua) | server | 0.11.0 | connections.admit, game.control, game.read, native.observe, network.server, player.control, player.read, resources, subscriptions.remove | admission, core, network
[medical/client/main.lua](../examples/medical/client/main.lua) | standalone | 0.8.0 | commands, health.control, log, native.observe, player.read, resources, status.control, subscriptions.remove | core
[minimal-replacement/client/main.lua](../examples/minimal-replacement/client/main.lua) | standalone | 0.8.0 | camera.control, damage.apply, environment.control, features.provide, hud.control, map.markers, resources, subscriptions.remove, weapons.control | core, weapons
[npc-traffic/server/main.lua](../examples/npc-traffic/server/main.lua) | server | 0.8.0 | ai.control, navigation.read, resources, subscriptions.remove | ai, core, network
[parkour/client/main.lua](../examples/parkour/client/main.lua) | standalone | 0.8.0 | movement.control, player.read, resources | core
[phone/client/main.lua](../examples/phone/client/main.lua) | standalone | 0.5.0 | input.bind, ui.create, ui.focus, world.read | core
[phone-webui/client/main.lua](../examples/phone-webui/client/main.lua) | client | 0.7.0 | input.bind, log, network.client, network.receive, resources, subscriptions.remove, webui.create, webui.message | core, network, webui
[phone-webui/server/main.lua](../examples/phone-webui/server/main.lua) | server | 0.7.0 | network.receive, network.server, resources, subscriptions.remove | core, network
[police/server/main.lua](../examples/police/server/main.lua) | server | 0.11.0 | commands, permissions.check, player.control, resources, server.admin, voice.control | core, network, voice
[storage.lua](../examples/storage.lua) | standalone | 0.6.0 | log, storage.read, storage.write | core
[store/client/main.lua](../examples/store/client/main.lua) | client | 0.7.0 | network.client, network.receive, notifications.show, webui.create, webui.message | core, network, webui
[store/server/main.lua](../examples/store/server/main.lua) | server | 0.7.0 | exports.call, interactions.register, maps.read, network.receive, network.server, permissions.check | core, network
[survival/client/main.lua](../examples/survival/client/main.lua) | standalone | 0.8.0 | health.control, player.read, resources, status.control, timers, world.read | core
[tailor/client/main.lua](../examples/tailor/client/main.lua) | standalone | 0.8.0 | character.read, clothing.edit, clothing.read, entities.create, entities.destroy, log, notifications.show, player.read, previews.create, storage.write, ui.create | composition, core
[top-down/client/main.lua](../examples/top-down/client/main.lua) | standalone | 0.8.0 | camera.control, cursor.control, input.bind, physics.read, resources, screen.read, subscriptions.remove | core
[transit/client/main.lua](../examples/transit/client/main.lua) | standalone | 0.8.0 | ai.control, entities.destroy, log, resources, vehicles.create | ai, core, vehicles
[vehicle-tuning/client/main.lua](../examples/vehicle-tuning/client/main.lua) | standalone | 0.8.0 | entities.destroy, log, resources, subscriptions.remove, vehicles.create, vehicles.read, vehicles.tune | core, vehicles
[wild/client/main.lua](../examples/wild/client/main.lua) | standalone | 0.8.0 | animation.play, entities.create, entities.destroy, input.bind, player.possess, player.read, spawns.read | core
[workshop/client/main.lua](../examples/workshop/client/main.lua) | standalone | 0.6.0 | input.bind, notifications.show, storage.read, storage.write | core

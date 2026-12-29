---@meta
-- Proposal only. Never execute.

---@alias FormaValue string|number|boolean|FormaVector3

---@alias FormaPlayerId string

---@alias FormaCharacterId string

---@alias FormaEntityId string

---@alias FormaAssetId string

---@alias FormaMapId string

---@alias FormaResourceId string

---@alias FormaPayload string|boolean|number|table

---@alias FormaDestination string

---@alias FormaDrawItem FormaDrawText|FormaDrawRect|FormaDrawLine|FormaDrawSprite|FormaWorldLabel

---@alias FormaComponentConfig FormaMeshComponent|FormaRigComponent|FormaLightComponent|FormaSourceComponent|FormaLensComponent|FormaVolumeComponent|FormaTriggerComponent|FormaInteractionComponent|FormaParticleComponent|FormaBodyOptions|FormaMotionComponent|FormaStatsComponent|FormaVitalComponent|FormaObstacleComponent

---@alias FormaResourceState "discovered"|"validating"|"ready"|"starting"|"running"|"stopping"|"stopped"|"disabled"|"failed"

---@alias FormaArgumentType "string"|"integer"|"float"|"boolean"|"enum"|"vector3"|"text"

---@alias FormaResultCode "already_committed"|"blocked"|"budget_exceeded"|"callback_error"|"cancelled"|"conflict"|"dependency_failed"|"disconnected"|"duplicate_command"|"duplicate_registration"|"error"|"incompatible"|"invalid_arguments"|"invalid_handle"|"invalid_payload"|"missing_export"|"missing_key"|"missing_resource"|"not_found"|"not_owned"|"permission_denied"|"provider_stopped"|"quota_exceeded"|"recursion_limit"|"resource_stopping"|"streamed_out"|"timeout"|"type_mismatch"|"unavailable"|"unknown_command"|"unsupported_environment"|"invalid_name"|"invalid_definition"|"reserved"|"not_shared"|"unknown_parent"|"limit_reached"|"not_owner"|"not_registered"|"invalid_result"|"ok"

---@alias FormaEnvironment "shared"|"client"|"server"

---@alias FormaMode "standalone"|"listen"|"dedicated"|"remote"

---@alias FormaMovementMode "walk"|"swim"|"fly"|"locked"|"sprint"|"crouch"|"prone"|"slide"|"climb"|"mantle"|"vault"|"crawl"|"zeroGravity"|"custom"

---@alias FormaPhase "begin"|"complete"|"cancel"

---@alias FormaScope "resource"|"player"|"character"|"experience"|"server"|"network"

---@alias FormaSeatState "available"|"reserved"|"occupied"

---@alias FormaAdmission "approved"|"queued"|"denied"

---@alias FormaInputPhase "pressed"|"released"|"axis"

---@alias FormaRole "standalone"|"client"|"server"

---@alias FormaFieldKind "string"|"integer"|"number"|"boolean"

---@alias FormaModifierOp "add"|"multiply"

---@alias FormaFacing "velocity"|"input"|"fixed"

---@alias FormaIKChain "gaze"|"leftHand"|"rightHand"|"leftFoot"|"rightFoot"

---@alias FormaSweepKind "ray"|"sphere"|"box"|"capsule"

---@alias FormaVehicleClass "car"|"motorcycle"|"truck"|"boat"|"aircraft"|"helicopter"|"bicycle"|"registered"

---@alias FormaDriveKind "front"|"rear"|"all"|"tracked"|"marine"|"flight"|"pedal"|"custom"

---@alias FormaIndicator "off"|"left"|"right"|"hazards"

---@alias FormaLifeState "alive"|"down"|"dead"

---@alias FormaOrderKind "follow"|"patrol"|"pursue"|"interact"

---@alias FormaControl "move"|"look"|"jump"|"action"|"fire"

---@alias FormaRelation "hostile"|"neutral"|"friendly"

---@alias FormaFrameDirection "world"|"local"

---@alias FormaRootMotion "ignore"|"authored"

---@alias FormaWidgetKind "row"|"column"|"label"|"image"|"button"|"field"|"slider"|"progress"

---@alias FormaUsePhase "press"|"release"|"cancel"

---@alias FormaNativeName "application.suspending"|"experience.loaded"|"resource.changed"|"dependency.changed"|"world.ready"|"map.changed"|"player.joined"|"player.left"|"character.selected"|"character.spawned"|"movement.changed"|"animation.notify"|"clothing.changed"|"health.changed"|"damage.applied"|"health.died"|"entity.created"|"entity.destroyed"|"streaming.changed"|"physics.contact"|"interaction.changed"|"zone.entered"|"zone.exited"|"vehicle.seat"|"weapon.fired"|"input.action"|"camera.changed"|"ui.focus"|"session.changed"|"connection.changed"|"storage.committed"|"travel.completed"|"ai.finished"|"experience.stopping"|"resource.failed"|"character.removed"|"animation.ended"|"vehicle.damaged"|"weapon.reloaded"|"interaction.progress"|"ui.ready"|"travel.failed"|"application.resumed"|"experience.failed"|"world.leaving"|"player.possessed"|"player.released"|"character.created"|"character.saved"|"character.deleted"|"appearance.changed"|"attribute.changed"|"motion.landed"|"motion.corrected"|"ragdoll.changed"|"entity.entered"|"entity.left"|"entity.metadata"|"component.changed"|"attachment.changed"|"interaction.focus"|"interaction.available"|"vehicle.engine"|"vehicle.systems"|"weapon.equipped"|"health.recovered"|"input.rebound"|"camera.restored"|"ui.closed"|"audio.ended"|"voice.changed"|"network.disconnected"|"state.deleted"|"instance.changed"|"storage.deleted"|"travel.started"|"feature.changed"|"game.changed"|"weather.changed"|"ai.perceived"

---@alias FormaHookTarget "character.spawn"|"character.respawn"|"damage.apply"|"health.change"|"vehicle.enter"|"vehicle.exit"|"interaction.begin"|"interaction.complete"|"entity.create"|"entity.destroy"|"weapon.equip"|"movement.change"|"camera.change"|"player.possess"|"player.teleport"|"clothing.equip"|"appearance.apply"|"attribute.set"|"vehicle.engine"|"weapon.fire"|"weapon.reload"|"movement.traverse"|"entity.transform"|"world.transition"|"ai.order"

---@alias FormaComponentKind "staticMesh"|"skeletalMesh"|"light"|"audioSource"|"camera"|"collision"|"trigger"|"interaction"|"particle"|"physics"|"movement"|"attributes"|"health"|"navigationObstacle"

---@alias FormaFeatureSlot "hud"|"interaction"|"respawn"|"camera"|"selection"|"movement"|"map"|"input"|"controller"

---@alias FormaHookAction "pass"|"cancel"|"patch"

---@alias FormaCommandCallback fun(ctx: FormaCommandContext): FormaResult

---@alias FormaLifecycleCallback fun()

---@alias FormaEventCallback fun(payload: FormaPayload)

---@alias FormaExportCallback fun(consumer: FormaResourceId, payload: FormaPayload): FormaResult

---@alias FormaTimerCallback fun(timer: FormaTimerHandle)

---@alias FormaTaskCallback fun(result: FormaResult)

---@alias FormaInputCallback fun(phase: FormaInputPhase, value: number)

---@alias FormaInteractionCallback fun(context: FormaInteractionContext): FormaResult

---@alias FormaZoneCallback fun(player: FormaPlayerId, inside: boolean)

---@alias FormaDamageCallback fun(hit: FormaDamageInfo)

---@alias FormaMessageCallback fun(context: FormaNetworkContext, payload: FormaPayload): FormaResult

---@alias FormaUICallback fun(payload: FormaPayload): FormaResult

---@alias FormaConnectionCallback fun(player: FormaPlayerId, connected: boolean)

---@alias FormaStateCallback fun(key: string, value: FormaPayload)

---@alias FormaSessionCallback fun(session: FormaSessionInfo)

---@alias FormaReadyCallback fun(snapshot: FormaReadiness)

---@alias FormaPublishedCallback fun(provider: FormaResourceId, payload: FormaPayload)

---@alias FormaAsyncExport fun(consumer: FormaResourceId, payload: FormaPayload, reply: FormaReplyCallback)

---@alias FormaReplyCallback fun(result: FormaResult)

---@alias FormaCueCallback fun(name: string)

---@alias FormaDependencyCallback fun(resource: FormaResourceSummary)

---@alias FormaDeferredCallback fun()

---@alias FormaProviderCallback fun(active: boolean, epoch: integer): FormaResult

---@alias FormaWidgetCallback fun(event: FormaWidgetEvent)

---@alias FormaFocusCallback fun(target: FormaFocusTarget)

---@alias FormaApplicationSuspendingEventCallback fun(event: FormaApplicationSuspendingEvent)

---@alias FormaExperienceLoadedEventCallback fun(event: FormaExperienceLoadedEvent)

---@alias FormaResourceChangedEventCallback fun(event: FormaResourceChangedEvent)

---@alias FormaDependencyChangedEventCallback fun(event: FormaDependencyChangedEvent)

---@alias FormaWorldReadyEventCallback fun(event: FormaWorldReadyEvent)

---@alias FormaMapChangedEventCallback fun(event: FormaMapChangedEvent)

---@alias FormaPlayerJoinedEventCallback fun(event: FormaPlayerJoinedEvent)

---@alias FormaPlayerLeftEventCallback fun(event: FormaPlayerLeftEvent)

---@alias FormaCharacterSelectedEventCallback fun(event: FormaCharacterSelectedEvent)

---@alias FormaCharacterSpawnedEventCallback fun(event: FormaCharacterSpawnedEvent)

---@alias FormaMovementChangedEventCallback fun(event: FormaMovementChangedEvent)

---@alias FormaAnimationNotifyEventCallback fun(event: FormaAnimationNotifyEvent)

---@alias FormaClothingChangedEventCallback fun(event: FormaClothingChangedEvent)

---@alias FormaHealthChangedEventCallback fun(event: FormaHealthChangedEvent)

---@alias FormaDamageAppliedEventCallback fun(event: FormaDamageAppliedEvent)

---@alias FormaHealthDiedEventCallback fun(event: FormaHealthDiedEvent)

---@alias FormaEntityCreatedEventCallback fun(event: FormaEntityCreatedEvent)

---@alias FormaEntityDestroyedEventCallback fun(event: FormaEntityDestroyedEvent)

---@alias FormaStreamingChangedEventCallback fun(event: FormaStreamingChangedEvent)

---@alias FormaPhysicsContactEventCallback fun(event: FormaPhysicsContactEvent)

---@alias FormaInteractionChangedEventCallback fun(event: FormaInteractionChangedEvent)

---@alias FormaZoneEnteredEventCallback fun(event: FormaZoneEnteredEvent)

---@alias FormaZoneExitedEventCallback fun(event: FormaZoneExitedEvent)

---@alias FormaVehicleSeatEventCallback fun(event: FormaVehicleSeatEvent)

---@alias FormaWeaponFiredEventCallback fun(event: FormaWeaponFiredEvent)

---@alias FormaInputActionEventCallback fun(event: FormaInputActionEvent)

---@alias FormaCameraChangedEventCallback fun(event: FormaCameraChangedEvent)

---@alias FormaUiFocusEventCallback fun(event: FormaUiFocusEvent)

---@alias FormaSessionChangedEventCallback fun(event: FormaSessionChangedEvent)

---@alias FormaConnectionChangedEventCallback fun(event: FormaConnectionChangedEvent)

---@alias FormaStorageCommittedEventCallback fun(event: FormaStorageCommittedEvent)

---@alias FormaTravelCompletedEventCallback fun(event: FormaTravelCompletedEvent)

---@alias FormaAiFinishedEventCallback fun(event: FormaAiFinishedEvent)

---@alias FormaExperienceStoppingEventCallback fun(event: FormaExperienceStoppingEvent)

---@alias FormaResourceFailedEventCallback fun(event: FormaResourceFailedEvent)

---@alias FormaCharacterRemovedEventCallback fun(event: FormaCharacterRemovedEvent)

---@alias FormaAnimationEndedEventCallback fun(event: FormaAnimationEndedEvent)

---@alias FormaVehicleDamagedEventCallback fun(event: FormaVehicleDamagedEvent)

---@alias FormaWeaponReloadedEventCallback fun(event: FormaWeaponReloadedEvent)

---@alias FormaInteractionProgressEventCallback fun(event: FormaInteractionProgressEvent)

---@alias FormaUiReadyEventCallback fun(event: FormaUiReadyEvent)

---@alias FormaTravelFailedEventCallback fun(event: FormaTravelFailedEvent)

---@alias FormaApplicationResumedEventCallback fun(event: FormaApplicationResumedEvent)

---@alias FormaExperienceFailedEventCallback fun(event: FormaExperienceFailedEvent)

---@alias FormaWorldLeavingEventCallback fun(event: FormaWorldLeavingEvent)

---@alias FormaPlayerPossessedEventCallback fun(event: FormaPlayerPossessedEvent)

---@alias FormaPlayerReleasedEventCallback fun(event: FormaPlayerReleasedEvent)

---@alias FormaCharacterCreatedEventCallback fun(event: FormaCharacterCreatedEvent)

---@alias FormaCharacterSavedEventCallback fun(event: FormaCharacterSavedEvent)

---@alias FormaCharacterDeletedEventCallback fun(event: FormaCharacterDeletedEvent)

---@alias FormaAppearanceChangedEventCallback fun(event: FormaAppearanceChangedEvent)

---@alias FormaAttributeChangedEventCallback fun(event: FormaAttributeChangedEvent)

---@alias FormaMotionLandedEventCallback fun(event: FormaMotionLandedEvent)

---@alias FormaMotionCorrectedEventCallback fun(event: FormaMotionCorrectedEvent)

---@alias FormaRagdollChangedEventCallback fun(event: FormaRagdollChangedEvent)

---@alias FormaEntityEnteredEventCallback fun(event: FormaEntityEnteredEvent)

---@alias FormaEntityLeftEventCallback fun(event: FormaEntityLeftEvent)

---@alias FormaEntityMetadataEventCallback fun(event: FormaEntityMetadataEvent)

---@alias FormaComponentChangedEventCallback fun(event: FormaComponentChangedEvent)

---@alias FormaAttachmentChangedEventCallback fun(event: FormaAttachmentChangedEvent)

---@alias FormaInteractionFocusEventCallback fun(event: FormaInteractionFocusEvent)

---@alias FormaInteractionAvailableEventCallback fun(event: FormaInteractionAvailableEvent)

---@alias FormaVehicleEngineEventCallback fun(event: FormaVehicleEngineEvent)

---@alias FormaVehicleSystemsEventCallback fun(event: FormaVehicleSystemsEvent)

---@alias FormaWeaponEquippedEventCallback fun(event: FormaWeaponEquippedEvent)

---@alias FormaHealthRecoveredEventCallback fun(event: FormaHealthRecoveredEvent)

---@alias FormaInputReboundEventCallback fun(event: FormaInputReboundEvent)

---@alias FormaCameraRestoredEventCallback fun(event: FormaCameraRestoredEvent)

---@alias FormaUiClosedEventCallback fun(event: FormaUiClosedEvent)

---@alias FormaAudioEndedEventCallback fun(event: FormaAudioEndedEvent)

---@alias FormaVoiceChangedEventCallback fun(event: FormaVoiceChangedEvent)

---@alias FormaNetworkDisconnectedEventCallback fun(event: FormaNetworkDisconnectedEvent)

---@alias FormaStateDeletedEventCallback fun(event: FormaStateDeletedEvent)

---@alias FormaInstanceChangedEventCallback fun(event: FormaInstanceChangedEvent)

---@alias FormaStorageDeletedEventCallback fun(event: FormaStorageDeletedEvent)

---@alias FormaTravelStartedEventCallback fun(event: FormaTravelStartedEvent)

---@alias FormaFeatureChangedEventCallback fun(event: FormaFeatureChangedEvent)

---@alias FormaGameChangedEventCallback fun(event: FormaGameChangedEvent)

---@alias FormaWeatherChangedEventCallback fun(event: FormaWeatherChangedEvent)

---@alias FormaAiPerceivedEventCallback fun(event: FormaAiPerceivedEvent)

---@alias FormaCharacterSpawnPlanner fun(ctx: FormaCharacterSpawnInput): FormaCharacterSpawnDecision

---@alias FormaCharacterSpawnObserver fun(ctx: FormaCharacterSpawnInput)

---@alias FormaCharacterRespawnPlanner fun(ctx: FormaCharacterRespawnInput): FormaCharacterRespawnDecision

---@alias FormaCharacterRespawnObserver fun(ctx: FormaCharacterRespawnInput)

---@alias FormaDamageApplyPlanner fun(ctx: FormaDamageApplyInput): FormaDamageApplyDecision

---@alias FormaDamageApplyObserver fun(ctx: FormaDamageApplyInput)

---@alias FormaHealthChangePlanner fun(ctx: FormaHealthChangeInput): FormaHealthChangeDecision

---@alias FormaHealthChangeObserver fun(ctx: FormaHealthChangeInput)

---@alias FormaVehicleEnterPlanner fun(ctx: FormaVehicleEnterInput): FormaVehicleEnterDecision

---@alias FormaVehicleEnterObserver fun(ctx: FormaVehicleEnterInput)

---@alias FormaVehicleExitPlanner fun(ctx: FormaVehicleExitInput): FormaVehicleExitDecision

---@alias FormaVehicleExitObserver fun(ctx: FormaVehicleExitInput)

---@alias FormaInteractionBeginPlanner fun(ctx: FormaInteractionBeginInput): FormaInteractionBeginDecision

---@alias FormaInteractionBeginObserver fun(ctx: FormaInteractionBeginInput)

---@alias FormaInteractionCompletePlanner fun(ctx: FormaInteractionCompleteInput): FormaInteractionCompleteDecision

---@alias FormaInteractionCompleteObserver fun(ctx: FormaInteractionCompleteInput)

---@alias FormaEntityCreatePlanner fun(ctx: FormaEntityCreateInput): FormaEntityCreateDecision

---@alias FormaEntityCreateObserver fun(ctx: FormaEntityCreateInput)

---@alias FormaEntityDestroyPlanner fun(ctx: FormaEntityDestroyInput): FormaEntityDestroyDecision

---@alias FormaEntityDestroyObserver fun(ctx: FormaEntityDestroyInput)

---@alias FormaWeaponEquipPlanner fun(ctx: FormaWeaponEquipInput): FormaWeaponEquipDecision

---@alias FormaWeaponEquipObserver fun(ctx: FormaWeaponEquipInput)

---@alias FormaMovementChangePlanner fun(ctx: FormaMovementChangeInput): FormaMovementChangeDecision

---@alias FormaMovementChangeObserver fun(ctx: FormaMovementChangeInput)

---@alias FormaCameraChangePlanner fun(ctx: FormaCameraChangeInput): FormaCameraChangeDecision

---@alias FormaCameraChangeObserver fun(ctx: FormaCameraChangeInput)

---@alias FormaPlayerPossessPlanner fun(ctx: FormaPlayerPossessInput): FormaPlayerPossessDecision

---@alias FormaPlayerPossessObserver fun(ctx: FormaPlayerPossessInput)

---@alias FormaPlayerTeleportPlanner fun(ctx: FormaPlayerTeleportInput): FormaPlayerTeleportDecision

---@alias FormaPlayerTeleportObserver fun(ctx: FormaPlayerTeleportInput)

---@alias FormaClothingEquipPlanner fun(ctx: FormaClothingEquipInput): FormaClothingEquipDecision

---@alias FormaClothingEquipObserver fun(ctx: FormaClothingEquipInput)

---@alias FormaAppearanceApplyPlanner fun(ctx: FormaAppearanceApplyInput): FormaAppearanceApplyDecision

---@alias FormaAppearanceApplyObserver fun(ctx: FormaAppearanceApplyInput)

---@alias FormaAttributeSetPlanner fun(ctx: FormaAttributeSetInput): FormaAttributeSetDecision

---@alias FormaAttributeSetObserver fun(ctx: FormaAttributeSetInput)

---@alias FormaVehicleEnginePlanner fun(ctx: FormaVehicleEngineInput): FormaVehicleEngineDecision

---@alias FormaVehicleEngineObserver fun(ctx: FormaVehicleEngineInput)

---@alias FormaWeaponFirePlanner fun(ctx: FormaWeaponFireInput): FormaWeaponFireDecision

---@alias FormaWeaponFireObserver fun(ctx: FormaWeaponFireInput)

---@alias FormaWeaponReloadPlanner fun(ctx: FormaWeaponReloadInput): FormaWeaponReloadDecision

---@alias FormaWeaponReloadObserver fun(ctx: FormaWeaponReloadInput)

---@alias FormaMovementTraversePlanner fun(ctx: FormaMovementTraverseInput): FormaMovementTraverseDecision

---@alias FormaMovementTraverseObserver fun(ctx: FormaMovementTraverseInput)

---@alias FormaEntityTransformPlanner fun(ctx: FormaEntityTransformInput): FormaEntityTransformDecision

---@alias FormaEntityTransformObserver fun(ctx: FormaEntityTransformInput)

---@alias FormaWorldTransitionPlanner fun(ctx: FormaWorldTransitionInput): FormaWorldTransitionDecision

---@alias FormaWorldTransitionObserver fun(ctx: FormaWorldTransitionInput)

---@alias FormaAiOrderPlanner fun(ctx: FormaAiOrderInput): FormaAiOrderDecision

---@alias FormaAiOrderObserver fun(ctx: FormaAiOrderInput)

---@alias FormaNativeCallback fun(event: FormaApplicationSuspendingEvent|FormaExperienceLoadedEvent|FormaResourceChangedEvent|FormaDependencyChangedEvent|FormaWorldReadyEvent|FormaMapChangedEvent|FormaPlayerJoinedEvent|FormaPlayerLeftEvent|FormaCharacterSelectedEvent|FormaCharacterSpawnedEvent|FormaMovementChangedEvent|FormaAnimationNotifyEvent|FormaClothingChangedEvent|FormaHealthChangedEvent|FormaDamageAppliedEvent|FormaHealthDiedEvent|FormaEntityCreatedEvent|FormaEntityDestroyedEvent|FormaStreamingChangedEvent|FormaPhysicsContactEvent|FormaInteractionChangedEvent|FormaZoneEnteredEvent|FormaZoneExitedEvent|FormaVehicleSeatEvent|FormaWeaponFiredEvent|FormaInputActionEvent|FormaCameraChangedEvent|FormaUiFocusEvent|FormaSessionChangedEvent|FormaConnectionChangedEvent|FormaStorageCommittedEvent|FormaTravelCompletedEvent|FormaAiFinishedEvent|FormaExperienceStoppingEvent|FormaResourceFailedEvent|FormaCharacterRemovedEvent|FormaAnimationEndedEvent|FormaVehicleDamagedEvent|FormaWeaponReloadedEvent|FormaInteractionProgressEvent|FormaUiReadyEvent|FormaTravelFailedEvent|FormaApplicationResumedEvent|FormaExperienceFailedEvent|FormaWorldLeavingEvent|FormaPlayerPossessedEvent|FormaPlayerReleasedEvent|FormaCharacterCreatedEvent|FormaCharacterSavedEvent|FormaCharacterDeletedEvent|FormaAppearanceChangedEvent|FormaAttributeChangedEvent|FormaMotionLandedEvent|FormaMotionCorrectedEvent|FormaRagdollChangedEvent|FormaEntityEnteredEvent|FormaEntityLeftEvent|FormaEntityMetadataEvent|FormaComponentChangedEvent|FormaAttachmentChangedEvent|FormaInteractionFocusEvent|FormaInteractionAvailableEvent|FormaVehicleEngineEvent|FormaVehicleSystemsEvent|FormaWeaponEquippedEvent|FormaHealthRecoveredEvent|FormaInputReboundEvent|FormaCameraRestoredEvent|FormaUiClosedEvent|FormaAudioEndedEvent|FormaVoiceChangedEvent|FormaNetworkDisconnectedEvent|FormaStateDeletedEvent|FormaInstanceChangedEvent|FormaStorageDeletedEvent|FormaTravelStartedEvent|FormaFeatureChangedEvent|FormaGameChangedEvent|FormaWeatherChangedEvent|FormaAiPerceivedEvent)

---@alias FormaHookObserver fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput|FormaPlayerPossessInput|FormaPlayerTeleportInput|FormaClothingEquipInput|FormaAppearanceApplyInput|FormaAttributeSetInput|FormaVehicleEngineInput|FormaWeaponFireInput|FormaWeaponReloadInput|FormaMovementTraverseInput|FormaEntityTransformInput|FormaWorldTransitionInput|FormaAiOrderInput)

---@alias FormaHookDecisionCallback fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput|FormaPlayerPossessInput|FormaPlayerTeleportInput|FormaClothingEquipInput|FormaAppearanceApplyInput|FormaAttributeSetInput|FormaVehicleEngineInput|FormaWeaponFireInput|FormaWeaponReloadInput|FormaMovementTraverseInput|FormaEntityTransformInput|FormaWorldTransitionInput|FormaAiOrderInput): FormaHookDecision

---@alias FormaAssetsLoadCallback fun(result: FormaAssetsLoadCompletion)

---@alias FormaExportsRequestCallback fun(result: FormaExportsRequestCompletion)

---@alias FormaRagdollRecoverCallback fun(result: FormaRagdollRecoverCompletion)

---@alias FormaStreamingRequestCallback fun(result: FormaStreamingRequestCompletion)

---@alias FormaInteriorsEnterCallback fun(result: FormaInteriorsEnterCompletion)

---@alias FormaCinematicsPlayCallback fun(result: FormaCinematicsPlayCompletion)

---@alias FormaMediaPlayCallback fun(result: FormaMediaPlayCompletion)

---@alias FormaStorageReadCallback fun(result: FormaStorageReadCompletion)

---@alias FormaStorageWriteCallback fun(result: FormaStorageWriteCompletion)

---@alias FormaStorageTransactionCallback fun(result: FormaStorageTransactionCompletion)

---@alias FormaStorageMigrateCallback fun(result: FormaStorageMigrateCompletion)

---@alias FormaStorageListCallback fun(result: FormaStorageListCompletion)

---@alias FormaStorageDeleteCallback fun(result: FormaStorageDeleteCompletion)

---@alias FormaStorageCheckpointCallback fun(result: FormaStorageCheckpointCompletion)

---@alias FormaStorageRestoreCallback fun(result: FormaStorageRestoreCompletion)

---@alias FormaStorageGetRevisionCallback fun(result: FormaStorageGetRevisionCompletion)

---@alias FormaDatabaseExecuteCallback fun(result: FormaDatabaseExecuteCompletion)

---@alias FormaFilesReadCallback fun(result: FormaFilesReadCompletion)

---@alias FormaFilesWriteCallback fun(result: FormaFilesWriteCompletion)

---@alias FormaFilesListCallback fun(result: FormaFilesListCompletion)

---@alias FormaFilesDeleteCallback fun(result: FormaFilesDeleteCompletion)

---@alias FormaHTTPRequestCallback fun(result: FormaHTTPRequestCompletion)

---@alias FormaWeaponsReloadCallback fun(result: FormaWeaponsReloadCompletion)

---@alias FormaAIMoveCallback fun(result: FormaAIMoveCompletion)

---@alias FormaAIOrderCallback fun(result: FormaAIOrderCompletion)

---@alias FormaAIOrderGroupCallback fun(result: FormaAIOrderGroupCompletion)

---@alias FormaNetworkRequestCallback fun(result: FormaNetworkRequestCompletion)

---@alias FormaSessionSearchCallback fun(result: FormaSessionSearchCompletion)

---@alias FormaSessionJoinCallback fun(result: FormaSessionJoinCompletion)

---@alias FormaSessionLeaveCallback fun(result: FormaSessionLeaveCompletion)

---@alias FormaPlayerPossessCallback fun(result: FormaPlayerPossessCompletion)

---@alias FormaCharacterSelectCallback fun(result: FormaCharacterSelectCompletion)

---@alias FormaCharacterRespawnCallback fun(result: FormaCharacterRespawnCompletion)

---@alias FormaCharacterCreateCallback fun(result: FormaCharacterCreateCompletion)

---@alias FormaCharacterListCallback fun(result: FormaCharacterListCompletion)

---@alias FormaCharacterSaveCallback fun(result: FormaCharacterSaveCompletion)

---@alias FormaCharacterGetSavedCallback fun(result: FormaCharacterGetSavedCompletion)

---@alias FormaCharacterDeleteCallback fun(result: FormaCharacterDeleteCompletion)

---@alias FormaAppearanceApplyCallback fun(result: FormaAppearanceApplyCompletion)

---@alias FormaClothingSaveOutfitCallback fun(result: FormaClothingSaveOutfitCompletion)

---@alias FormaClothingListOutfitsCallback fun(result: FormaClothingListOutfitsCompletion)

---@alias FormaClothingApplyOutfitCallback fun(result: FormaClothingApplyOutfitCompletion)

---@alias FormaClothingDeleteOutfitCallback fun(result: FormaClothingDeleteOutfitCompletion)

---@alias FormaAnimationPlayCallback fun(result: FormaAnimationPlayCompletion)

---@alias FormaAnimationPlayMontageCallback fun(result: FormaAnimationPlayMontageCompletion)

---@alias FormaAnimationPlayOnCallback fun(result: FormaAnimationPlayOnCompletion)

---@alias FormaMovementTraverseCallback fun(result: FormaMovementTraverseCompletion)

---@alias FormaConnectionsIsAllowedCallback fun(result: FormaConnectionsIsAllowedCompletion)

---@alias FormaConnectionsRequestCallback fun(result: FormaConnectionsRequestCompletion)

---@alias FormaTravelTransferCallback fun(result: FormaTravelTransferCompletion)

---@alias FormaTravelResolveCallback fun(result: FormaTravelResolveCompletion)

---@alias FormaUIConfirmCallback fun(result: FormaUIConfirmCompletion)

---@alias FormaUISelectCallback fun(result: FormaUISelectCompletion)

---@alias FormaWebUIRequestCallback fun(result: FormaWebUIRequestCompletion)

---@alias FormaWorldTransitionCallback fun(result: FormaWorldTransitionCompletion)

---@alias FormaInteractionsSynchronizeCallback fun(result: FormaInteractionsSynchronizeCompletion)

---@alias FormaInteractionsUseCallback fun(result: FormaInteractionsUseCompletion)

---@alias FormaNavigationRequestPathCallback fun(result: FormaNavigationRequestPathCompletion)

---@alias FormaNavigationFindPathCallback fun(result: FormaNavigationFindPathCompletion)

---@class FormaVector3
---@field x number
---@field y number
---@field z number

---@class FormaResourceInfo
---@field id string
---@field name string
---@field version string
---@field environment FormaEnvironment

---@class FormaResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? table

---@class FormaCommandContext
---@field command string
---@field resource string
---@field args table<string, FormaValue>
---@field source string
---@field player? FormaPlayerId

---@class FormaArgument
---@field name string
---@field optional? boolean
---@field default? FormaValue
---@field choices? string[]
---@field description? string
---@field required? boolean
---@field min? number
---@field max? number
---@field type? FormaArgumentType

---@class FormaCommandDefinition
---@field arguments? FormaArgument[]
---@field execute? FormaCommandCallback
---@field subcommands? table<string, FormaCommandDefinition>
---@field aliases? string[]
---@field category? string
---@field permission? string
---@field description? string

---@class FormaVector2
---@field x number
---@field y number

---@class FormaVector4
---@field x number
---@field y number
---@field z number
---@field w number

---@class FormaRotation
---@field pitch number
---@field yaw number
---@field roll number

---@class FormaTransform
---@field position FormaVector3
---@field rotation FormaRotation
---@field scale FormaVector3

---@class FormaColor
---@field r number
---@field g number
---@field b number
---@field a number

---@class FormaBounds
---@field min FormaVector3
---@field max FormaVector3

---@class FormaRaycastHit
---@field point FormaVector3
---@field normal FormaVector3
---@field distance number
---@field entity? FormaEntityId

---@class FormaError
---@field code string
---@field message string

---@class FormaPlayerInfo
---@field id FormaPlayerId
---@field name string
---@field character? FormaCharacterId
---@field transform FormaTransform
---@field velocity FormaVector3

---@class FormaCharacterInfo
---@field id FormaCharacterId
---@field name string
---@field body FormaAssetId
---@field sliders table<string,number>
---@field slots table<string,FormaAssetId>
---@field revision? integer
---@field layers? FormaWearable[]
---@field hair? FormaAssetId
---@field skin? FormaAssetId
---@field eyes? FormaAssetId

---@class FormaBodySchema
---@field ranges table<string,FormaVector2>
---@field slots string[]

---@class FormaEntityInfo
---@field id FormaEntityId
---@field asset FormaAssetId
---@field owner FormaResourceId
---@field transform FormaTransform
---@field metadata? FormaPayload
---@field visible boolean
---@field collision boolean
---@field persistentId? string
---@field parent? FormaEntityLink
---@field velocity? FormaVector3
---@field revision integer

---@class FormaLocation
---@field id string
---@field semantic string
---@field transform FormaTransform
---@field entity? FormaEntityId

---@class FormaWorldInfo
---@field map FormaMapId
---@field epoch integer
---@field time number
---@field weather string
---@field bounds? FormaBounds
---@field gravity? FormaVector3

---@class FormaMapInfo
---@field id FormaMapId
---@field title string
---@field tags string[]
---@field revision string

---@class FormaInteractionContext
---@field player FormaPlayerId
---@field phase FormaPhase
---@field target FormaEntityId
---@field slot? integer
---@field reservation? string
---@field action string

---@class FormaVehicleSeat
---@field index integer
---@field state FormaSeatState
---@field player? FormaPlayerId

---@class FormaVehicleState
---@field seats FormaVehicleSeat[]
---@field speed number
---@field engine boolean

---@class FormaDamageInfo
---@field target FormaEntityId
---@field amount number
---@field source? FormaPlayerId
---@field weapon? FormaAssetId
---@field region? string
---@field kind? string
---@field instigator? FormaEntityId

---@class FormaScreenPoint
---@field pixel FormaVector2
---@field visible boolean

---@class FormaNetworkContext
---@field sender? FormaPlayerId
---@field requestId string

---@class FormaServerInfo
---@field id string
---@field name string
---@field capacity integer
---@field online integer

---@class FormaSessionInfo
---@field id string
---@field mode FormaMode
---@field active boolean

---@class FormaTicket
---@field status FormaAdmission
---@field token? string
---@field position? integer

---@class FormaRecord
---@field revision integer
---@field value? FormaPayload

---@class FormaKey
---@field scope FormaScope
---@field subject? string
---@field name string

---@class FormaWrite
---@field key FormaKey
---@field revision integer
---@field value FormaPayload

---@class FormaResponse
---@field status integer
---@field body string

---@class FormaRuntimeInfo
---@field version string
---@field mode FormaMode
---@field features table<string,string>
---@field role FormaRole

---@class FormaConfigRule
---@field kind string
---@field visibility string
---@field required? boolean
---@field min? number
---@field max? number
---@field items? string
---@field enum? string[]
---@field fallback? FormaPayload

---@class FormaAction
---@field keyboard string
---@field gamepad string

---@class FormaSchema
---@field fields table<string,FormaFieldKind>

---@class FormaAssetInfo
---@field id FormaAssetId
---@field kind string
---@field version string

---@class FormaEventReport
---@field delivered integer
---@field failed integer

---@class FormaReadiness
---@field world boolean
---@field player boolean
---@field character boolean
---@field epoch integer

---@class FormaResourceSummary
---@field id FormaResourceId
---@field version string
---@field state FormaResourceState

---@class FormaMotionOptions
---@field rate number
---@field blendMs integer
---@field loop boolean
---@field layer string
---@field section? string

---@class FormaActionOptions
---@field label string
---@field icon? FormaAssetId
---@field holdMs integer
---@field radius number
---@field slots integer
---@field defaultAction boolean
---@field lineOfSight? boolean
---@field participants? integer

---@class FormaDecal
---@field image FormaAssetId
---@field offset FormaVector2
---@field scale FormaVector2
---@field rotation number

---@class FormaDesign
---@field template FormaAssetId
---@field revision string
---@field slot string
---@field tint FormaColor
---@field layers FormaDecal[]

---@class FormaVehicleControls
---@field lights boolean
---@field openDoors integer[]
---@field paint FormaColor

---@class FormaAudioOptions
---@field pitch number
---@field loop boolean
---@field fadeMs integer
---@field category string

---@class FormaViewMetrics
---@field size FormaVector2
---@field dpiScale number

---@class FormaMapRequirement
---@field semantic string
---@field minimum integer
---@field kind string

---@class FormaEntityPatch
---@field visible boolean
---@field collision boolean
---@field metadata FormaPayload

---@class FormaGameState
---@field phase string
---@field revision integer
---@field paused boolean

---@class FormaExperienceInfo
---@field id string
---@field version string
---@field rootResources FormaResourceId[]
---@field epoch integer

---@class FormaTimeInfo
---@field monotonicMs integer
---@field simulationMs integer
---@field scale number

---@class FormaFeatureInfo
---@field active boolean
---@field provider? FormaResourceId
---@field interfaceVersion string
---@field fallback boolean
---@field epoch integer

---@class FormaFeatureOffer
---@field interfaceVersion string
---@field profile? FormaAssetId

---@class FormaHookFilter
---@field entity? FormaEntityId
---@field player? FormaPlayerId

---@class FormaEventFilter
---@field entity? FormaEntityId
---@field player? FormaPlayerId
---@field resource? FormaResourceId
---@field zone? string
---@field action? string
---@field key? string

---@class FormaAvatarDraft
---@field name string
---@field body FormaAssetId
---@field outfit? FormaAssetId

---@class FormaAvatarSave
---@field id FormaCharacterId
---@field revision integer
---@field name string
---@field outfit? FormaAssetId

---@class FormaLookPatch
---@field hair? FormaAssetId
---@field skin? FormaAssetId
---@field eyes? FormaAssetId
---@field sliders? table<string,number>
---@field outfit? FormaAssetId

---@class FormaWearable
---@field layer integer
---@field slot string
---@field item FormaAssetId
---@field compatibleBodies FormaAssetId[]

---@class FormaAppearanceProfile
---@field body FormaAssetId
---@field rig string
---@field hair FormaAssetId[]
---@field skin FormaAssetId[]
---@field eyes FormaAssetId[]
---@field wearables FormaWearable[]
---@field fallback FormaAssetId
---@field outfits FormaAssetId[]
---@field templates FormaAssetId[]
---@field controller FormaAssetId

---@class FormaAttribute
---@field base number
---@field effective number
---@field minimum number
---@field maximum number
---@field revision integer

---@class FormaAttributeChange
---@field key string
---@field operation FormaModifierOp
---@field value number
---@field durationMs integer

---@class FormaMotionProfile
---@field mode FormaMovementMode
---@field walk number
---@field run number
---@field sprint number
---@field jumpSpeed number
---@field acceleration number
---@field braking number
---@field gravityScale number
---@field airControl number
---@field friction number
---@field stepHeight number
---@field slopeDegrees number
---@field facing FormaFacing
---@field custom? FormaAssetId

---@class FormaPlaybackPatch
---@field paused? boolean
---@field rate? number
---@field seconds? number
---@field section? string
---@field weight? number

---@class FormaPlaybackState
---@field seconds number
---@field duration number
---@field paused boolean
---@field layer string
---@field rate number
---@field section? string
---@field weight number
---@field looping boolean

---@class FormaIKGoal
---@field chain FormaIKChain
---@field target FormaVector3
---@field weight number

---@class FormaBodyState
---@field velocity FormaVector3
---@field angularVelocity FormaVector3
---@field mass number
---@field linearDamping number
---@field angularDamping number
---@field simulated boolean
---@field surface FormaAssetId
---@field collisionProfile FormaAssetId

---@class FormaBodyOptions
---@field mass number
---@field linearDamping number
---@field angularDamping number
---@field simulated boolean
---@field collisionProfile FormaAssetId

---@class FormaEntityLink
---@field parent FormaEntityId
---@field socket string
---@field relative FormaTransform

---@class FormaMapRegion
---@field id string
---@field available boolean
---@field bounds FormaBounds

---@class FormaWorldClock
---@field hour number
---@field daySeconds number

---@class FormaWeatherState
---@field profile FormaAssetId
---@field rain number
---@field snow number
---@field fog number
---@field wind FormaVector3

---@class FormaLightState
---@field exposure number
---@field sun FormaColor
---@field intensity number
---@field ambient FormaColor

---@class FormaSweep
---@field shape FormaSweepKind
---@field origin FormaVector3
---@field destination FormaVector3
---@field rotation FormaRotation
---@field halfExtents FormaVector3
---@field profile FormaAssetId
---@field ignore FormaEntityId[]
---@field limit integer

---@class FormaSurfaceHit
---@field hit FormaRaycastHit
---@field surface FormaAssetId
---@field blocking boolean

---@class FormaSpatialQuery
---@field target FormaEntityId
---@field action string

---@class FormaSlot
---@field index integer
---@field state FormaSeatState
---@field occupant? FormaPlayerId
---@field progress number

---@class FormaJointAction
---@field asset FormaAssetId
---@field participants FormaPlayerId[]
---@field props FormaEntityId[]
---@field rootMotion? FormaRootMotion

---@class FormaPrompt
---@field label string
---@field icon? FormaAssetId
---@field progress number

---@class FormaVehicleSpec
---@field class FormaVehicleClass
---@field options string[]
---@field seatCount integer
---@field wheels integer
---@field drive FormaDriveKind
---@field profiles FormaAssetId[]

---@class FormaWheelState
---@field index integer
---@field contact boolean
---@field compression number
---@field wear number

---@class FormaTelemetry
---@field rpm number
---@field gear integer
---@field wheels FormaWheelState[]
---@field integrity number

---@class FormaEquipmentPatch
---@field windows? integer[]
---@field indicators? FormaIndicator
---@field hornMs? integer
---@field siren? boolean
---@field livery? FormaAssetId

---@class FormaHandling
---@field mass number
---@field torque number
---@field steering number
---@field brakeForce number
---@field suspension number
---@field tyreFriction number
---@field traction number
---@field drive FormaDriveKind
---@field gears number[]
---@field centerOfMass FormaVector3

---@class FormaWeaponState
---@field asset FormaAssetId
---@field magazine integer
---@field capacity integer
---@field reserve integer
---@field mode string
---@field reloading boolean
---@field projectile? FormaAssetId

---@class FormaWeaponOptions
---@field mode string
---@field recoil FormaAssetId
---@field spread FormaAssetId
---@field projectile? FormaAssetId
---@field attachments FormaAssetId[]
---@field skin? FormaAssetId

---@class FormaDamageRequest
---@field amount number
---@field kind string
---@field hit? FormaVector3

---@class FormaVitalState
---@field current number
---@field maximum number
---@field life FormaLifeState

---@class FormaBehaviourOrder
---@field kind FormaOrderKind
---@field target? FormaEntityId
---@field route? FormaVector3[]
---@field action? string
---@field distance? number

---@class FormaSense
---@field source FormaEntityId
---@field point FormaVector3
---@field strength number
---@field sense string

---@class FormaAgentProfile
---@field behaviour FormaAssetId
---@field faction string
---@field perception FormaAssetId
---@field crowd FormaAssetId

---@class FormaDrawText
---@field text string
---@field point FormaVector2
---@field color FormaColor
---@field size number

---@class FormaDrawLine
---@field start FormaVector2
---@field finish FormaVector2
---@field color FormaColor
---@field width number

---@class FormaDrawRect
---@field origin FormaVector2
---@field size FormaVector2
---@field color FormaColor

---@class FormaDrawSprite
---@field asset FormaAssetId
---@field origin FormaVector2
---@field size FormaVector2
---@field tint FormaColor

---@class FormaWorldLabel
---@field text string
---@field position FormaVector3
---@field range number

---@class FormaMapPin
---@field point FormaVector3
---@field icon FormaAssetId
---@field label string

---@class FormaDisplaySurface
---@field entity FormaEntityId
---@field socket string
---@field size FormaVector2
---@field interactive boolean

---@class FormaCameraKey
---@field pose FormaTransform
---@field fov number
---@field timeMs integer

---@class FormaAudioPatch
---@field paused? boolean
---@field pitch? number
---@field gain? number
---@field fadeMs? integer
---@field attenuation? FormaAssetId

---@class FormaChannelState
---@field channel string
---@field speaking boolean

---@class FormaMediaTarget
---@field surface? FormaDisplaySurface
---@field view? FormaUIHandle

---@class FormaLocalSetting
---@field key string
---@field value FormaPayload
---@field revision integer

---@class FormaLightComponent
---@field color FormaColor
---@field intensity number
---@field range number

---@class FormaMeshComponent
---@field mesh FormaAssetId
---@field material? FormaAssetId

---@class FormaRigComponent
---@field mesh FormaAssetId
---@field rig FormaAssetId
---@field pose FormaAssetId

---@class FormaSourceComponent
---@field clip FormaAssetId
---@field attenuation FormaAssetId

---@class FormaLensComponent
---@field fov number
---@field offset FormaTransform

---@class FormaVolumeComponent
---@field halfExtents FormaVector3
---@field profile FormaAssetId

---@class FormaTriggerComponent
---@field radius number
---@field tag string

---@class FormaInteractionComponent
---@field profile FormaAssetId
---@field action string

---@class FormaParticleComponent
---@field effect FormaAssetId
---@field loop boolean

---@class FormaMotionComponent
---@field profile FormaAssetId

---@class FormaStatsComponent
---@field schema FormaAssetId

---@class FormaVitalComponent
---@field maximum number
---@field initial number

---@class FormaObstacleComponent
---@field extent FormaVector3
---@field cost number

---@class FormaAuthorityInfo
---@field controller? FormaPlayerId
---@field epoch integer
---@field authoritative boolean

---@class FormaRouteInfo
---@field destination FormaDestination
---@field map FormaMapId
---@field revision string
---@field accepting boolean

---@class FormaFocusAction
---@field id string
---@field label string
---@field icon? FormaAssetId
---@field holdMs integer
---@field available boolean
---@field defaultAction boolean

---@class FormaFocusTarget
---@field revision integer
---@field entity? FormaEntityId
---@field actions FormaFocusAction[]
---@field distance? number
---@field active? string
---@field progress number

---@class FormaComponentInfo
---@field handle FormaComponentHandle
---@field kind FormaComponentKind
---@field revision integer
---@field enabled boolean
---@field config FormaComponentConfig

---@class FormaComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaComponentConfig

---@class FormaPawnControl
---@field player FormaPlayerId
---@field pawn? FormaEntityId
---@field controller? FormaAssetId
---@field spectator? FormaEntityId
---@field epoch integer
---@field restricted FormaControl[]

---@class FormaOutfit
---@field body FormaAssetId
---@field revision integer
---@field layers FormaWearable[]
---@field designs FormaDesign[]

---@class FormaOutfitChange
---@field name string
---@field revision integer
---@field outfit FormaOutfit

---@class FormaSavedOutfit
---@field name string
---@field revision integer
---@field outfit FormaOutfit

---@class FormaDesignTemplate
---@field id FormaAssetId
---@field revision string
---@field slot string
---@field bodies FormaAssetId[]
---@field images FormaAssetId[]
---@field maxLayers integer

---@class FormaMotionState
---@field mode FormaMovementMode
---@field grounded boolean
---@field velocity FormaVector3
---@field epoch integer
---@field supported FormaMovementMode[]
---@field traversing boolean

---@class FormaTraversal
---@field mode FormaMovementMode
---@field target FormaVector3
---@field profile FormaAssetId

---@class FormaClipInfo
---@field id FormaAssetId
---@field seconds number
---@field rig string
---@field sections string[]
---@field layers string[]
---@field cues string[]
---@field rootMotion boolean

---@class FormaAnimationTrack
---@field asset FormaAssetId
---@field task FormaTaskHandle
---@field state FormaPlaybackState

---@class FormaRegionPage
---@field regions FormaMapRegion[]
---@field next? string

---@class FormaClimate
---@field clock FormaWorldClock
---@field weather FormaWeatherState
---@field lighting FormaLightState
---@field gravity FormaVector3
---@field revision integer

---@class FormaInstanceInfo
---@field id string
---@field map FormaMapId
---@field members FormaPlayerId[]
---@field capacity integer

---@class FormaVehicleSystems
---@field engine boolean
---@field lights boolean
---@field openDoors integer[]
---@field openWindows integer[]
---@field indicators FormaIndicator
---@field siren boolean
---@field paint FormaColor
---@field livery? FormaAssetId
---@field systems FormaVehicleSystemsPatch

---@class FormaFlightControls
---@field gearDown? boolean
---@field flaps? number
---@field rotor? number

---@class FormaMarineControls
---@field anchor? boolean
---@field trim? number

---@class FormaDriveAssist
---@field assist? number
---@field differentialLock? boolean

---@class FormaVehicleSystemsPatch
---@field flight? FormaFlightControls
---@field marine? FormaMarineControls
---@field ground? FormaDriveAssist

---@class FormaSquadOrder
---@field agents FormaEntityId[]
---@field order FormaBehaviourOrder
---@field spacing number

---@class FormaAgentState
---@field behaviour FormaAssetId
---@field faction string
---@field order? FormaOrderKind
---@field target? FormaEntityId
---@field moving boolean

---@class FormaPathOptions
---@field profile FormaAssetId
---@field radius number
---@field avoid FormaAssetId[]

---@class FormaWidget
---@field id string
---@field kind FormaWidgetKind
---@field parent? string
---@field text? string
---@field image? FormaAssetId
---@field value? number
---@field enabled? boolean
---@field weight? number

---@class FormaLayout
---@field title string
---@field elements FormaWidget[]

---@class FormaWidgetChange
---@field id string
---@field text? string
---@field image? FormaAssetId
---@field value? number
---@field enabled? boolean

---@class FormaWidgetEvent
---@field id string
---@field value? number
---@field text? string

---@class FormaViewState
---@field ready boolean
---@field visible boolean
---@field focused boolean
---@field size FormaVector2

---@class FormaCameraState
---@field pose FormaTransform
---@field fov number
---@field active boolean
---@field target? FormaEntityId
---@field id string

---@class FormaSoundState
---@field clip FormaAssetId
---@field seconds number
---@field duration number
---@field paused boolean
---@field loop boolean
---@field gain number
---@field pitch number
---@field category string

---@class FormaPlaylist
---@field clips FormaAssetId[]
---@field loop boolean
---@field crossfadeMs integer
---@field category string

---@class FormaPageRequest
---@field scope FormaScope
---@field subject? string
---@field prefix string
---@field limit integer
---@field cursor? string

---@class FormaKeyRow
---@field key FormaKey
---@field revision integer

---@class FormaKeyPage
---@field entries FormaKeyRow[]
---@field next? string

---@class FormaCheckpoint
---@field id string
---@field schema integer
---@field revision integer

---@class FormaLobbyQuery
---@field mode string
---@field region string
---@field maxPingMs integer

---@class FormaLobby
---@field id string
---@field name string
---@field map FormaMapId
---@field online integer
---@field capacity integer
---@field pingMs integer

---@class FormaStateRecord
---@field value FormaPayload
---@field revision integer

---@class FormaAudience
---@field players FormaPlayerId[]
---@field revision integer

---@class FormaAssetQuery
---@field kind string
---@field prefix string
---@field limit integer
---@field cursor? string

---@class FormaAssetPage
---@field entries FormaAssetInfo[]
---@field next? string

---@class FormaInputState
---@field binding FormaAction
---@field active boolean
---@field value number

---@class FormaFeatureState
---@field slot FormaFeatureSlot
---@field info FormaFeatureInfo

---@class FormaMapPage
---@field entries FormaMapInfo[]
---@field next? string

---@class FormaCombatState
---@field weapon? FormaAssetId
---@field cooldownMs integer
---@field aiming boolean

---@class FormaBodyPage
---@field profiles FormaAppearanceProfile[]
---@field next? string

---@class FormaDamageOutcome
---@field damage FormaDamageInfo
---@field before FormaVitalState
---@field after FormaVitalState

---@class FormaLocalPose
---@field pose FormaTransform
---@field visible boolean

---@class FormaApplicationSuspendingEvent
---@field state string

---@class FormaExperienceLoadedEvent
---@field experience string
---@field epoch integer

---@class FormaResourceChangedEvent
---@field resource FormaResourceId
---@field state FormaResourceState

---@class FormaDependencyChangedEvent
---@field resource FormaResourceId
---@field state FormaResourceState

---@class FormaWorldReadyEvent
---@field map FormaMapId
---@field epoch integer

---@class FormaMapChangedEvent
---@field map FormaMapId
---@field epoch integer

---@class FormaPlayerJoinedEvent
---@field player FormaPlayerId

---@class FormaPlayerLeftEvent
---@field player FormaPlayerId
---@field reason string

---@class FormaCharacterSelectedEvent
---@field player FormaPlayerId
---@field character FormaCharacterId

---@class FormaCharacterSpawnedEvent
---@field player FormaPlayerId
---@field entity FormaEntityId

---@class FormaMovementChangedEvent
---@field entity FormaEntityId
---@field mode FormaMovementMode

---@class FormaAnimationNotifyEvent
---@field entity FormaEntityId
---@field clip FormaAssetId
---@field cue string

---@class FormaClothingChangedEvent
---@field player FormaPlayerId
---@field slot string
---@field revision integer

---@class FormaHealthChangedEvent
---@field entity FormaEntityId
---@field current number
---@field maximum number
---@field player? FormaPlayerId

---@class FormaDamageAppliedEvent
---@field entity FormaEntityId
---@field hit FormaDamageInfo

---@class FormaHealthDiedEvent
---@field entity FormaEntityId
---@field source? FormaEntityId
---@field player? FormaPlayerId

---@class FormaEntityCreatedEvent
---@field entity FormaEntityId
---@field asset FormaAssetId

---@class FormaEntityDestroyedEvent
---@field entity FormaEntityId

---@class FormaStreamingChangedEvent
---@field region string
---@field available boolean

---@class FormaPhysicsContactEvent
---@field entity FormaEntityId
---@field other? FormaEntityId
---@field point FormaVector3

---@class FormaInteractionChangedEvent
---@field entity FormaEntityId
---@field player FormaPlayerId
---@field phase FormaPhase
---@field slot integer
---@field action string

---@class FormaZoneEnteredEvent
---@field zone string
---@field player FormaPlayerId

---@class FormaZoneExitedEvent
---@field zone string
---@field player FormaPlayerId

---@class FormaVehicleSeatEvent
---@field entity FormaEntityId
---@field seat integer
---@field state FormaSeatState

---@class FormaWeaponFiredEvent
---@field entity FormaEntityId
---@field asset FormaAssetId

---@class FormaInputActionEvent
---@field action string
---@field phase FormaInputPhase
---@field value number

---@class FormaCameraChangedEvent
---@field active boolean

---@class FormaUiFocusEvent
---@field focused boolean
---@field view string

---@class FormaSessionChangedEvent
---@field active boolean
---@field mode FormaMode

---@class FormaConnectionChangedEvent
---@field status FormaAdmission

---@class FormaStorageCommittedEvent
---@field key FormaKey
---@field revision integer

---@class FormaTravelCompletedEvent
---@field player FormaPlayerId
---@field destination FormaDestination

---@class FormaAiFinishedEvent
---@field entity FormaEntityId
---@field order FormaOrderKind
---@field reached boolean

---@class FormaExperienceStoppingEvent
---@field experience string
---@field epoch integer

---@class FormaResourceFailedEvent
---@field resource FormaResourceId
---@field code string

---@class FormaCharacterRemovedEvent
---@field player FormaPlayerId
---@field character FormaCharacterId

---@class FormaAnimationEndedEvent
---@field entity FormaEntityId
---@field clip FormaAssetId
---@field cancelled boolean

---@class FormaVehicleDamagedEvent
---@field entity FormaEntityId
---@field integrity number

---@class FormaWeaponReloadedEvent
---@field entity FormaEntityId
---@field magazine integer

---@class FormaInteractionProgressEvent
---@field entity FormaEntityId
---@field progress number
---@field action string
---@field revision integer

---@class FormaUiReadyEvent
---@field view string

---@class FormaTravelFailedEvent
---@field player FormaPlayerId
---@field code string

---@class FormaApplicationResumedEvent
---@field epoch integer

---@class FormaExperienceFailedEvent
---@field code string

---@class FormaWorldLeavingEvent
---@field epoch integer
---@field map FormaMapId

---@class FormaPlayerPossessedEvent
---@field player FormaPlayerId
---@field entity FormaEntityId
---@field epoch integer

---@class FormaPlayerReleasedEvent
---@field player FormaPlayerId
---@field entity FormaEntityId
---@field epoch integer

---@class FormaCharacterCreatedEvent
---@field player FormaPlayerId
---@field character FormaCharacterId

---@class FormaCharacterSavedEvent
---@field player FormaPlayerId
---@field character FormaCharacterId
---@field revision integer

---@class FormaCharacterDeletedEvent
---@field player FormaPlayerId
---@field character FormaCharacterId

---@class FormaAppearanceChangedEvent
---@field player FormaPlayerId
---@field revision integer

---@class FormaAttributeChangedEvent
---@field entity FormaEntityId
---@field key string
---@field effective number
---@field revision integer

---@class FormaMotionLandedEvent
---@field entity FormaEntityId
---@field point FormaVector3

---@class FormaMotionCorrectedEvent
---@field entity FormaEntityId
---@field epoch integer
---@field velocity FormaVector3

---@class FormaRagdollChangedEvent
---@field entity FormaEntityId
---@field active boolean

---@class FormaEntityEnteredEvent
---@field entity FormaEntityId

---@class FormaEntityLeftEvent
---@field entity FormaEntityId

---@class FormaEntityMetadataEvent
---@field entity FormaEntityId
---@field revision integer

---@class FormaComponentChangedEvent
---@field entity FormaEntityId
---@field kind FormaComponentKind
---@field revision integer
---@field removed boolean

---@class FormaAttachmentChangedEvent
---@field entity FormaEntityId
---@field parent? FormaEntityId

---@class FormaInteractionFocusEvent
---@field target FormaFocusTarget

---@class FormaInteractionAvailableEvent
---@field entity FormaEntityId
---@field action string
---@field enabled boolean

---@class FormaVehicleEngineEvent
---@field entity FormaEntityId
---@field running boolean

---@class FormaVehicleSystemsEvent
---@field entity FormaEntityId
---@field state FormaVehicleSystems

---@class FormaWeaponEquippedEvent
---@field entity FormaEntityId
---@field asset? FormaAssetId

---@class FormaHealthRecoveredEvent
---@field entity FormaEntityId
---@field current number

---@class FormaInputReboundEvent
---@field action string
---@field binding FormaAction

---@class FormaCameraRestoredEvent
---@field active boolean

---@class FormaUiClosedEvent
---@field view string

---@class FormaAudioEndedEvent
---@field clip FormaAssetId
---@field cancelled boolean

---@class FormaVoiceChangedEvent
---@field player FormaPlayerId
---@field speaking boolean

---@class FormaNetworkDisconnectedEvent
---@field reason string

---@class FormaStateDeletedEvent
---@field key string
---@field revision integer

---@class FormaInstanceChangedEvent
---@field player FormaPlayerId
---@field instance string

---@class FormaStorageDeletedEvent
---@field key FormaKey
---@field revision integer

---@class FormaTravelStartedEvent
---@field player FormaPlayerId
---@field destination FormaDestination

---@class FormaFeatureChangedEvent
---@field slot FormaFeatureSlot
---@field info FormaFeatureInfo

---@class FormaGameChangedEvent
---@field state FormaGameState

---@class FormaWeatherChangedEvent
---@field revision integer

---@class FormaAiPerceivedEvent
---@field entity FormaEntityId
---@field stimulus FormaSense

---@class FormaCharacterSpawnInput
---@field player FormaPlayerId
---@field character FormaCharacterId
---@field profile FormaAssetId

---@class FormaCharacterSpawnDecision
---@field action FormaHookAction
---@field patch? FormaCharacterSpawnPatch

---@class FormaCharacterSpawnPatch
---@field profile? FormaAssetId

---@class FormaCharacterRespawnInput
---@field player FormaPlayerId
---@field spawn string

---@class FormaCharacterRespawnDecision
---@field action FormaHookAction
---@field patch? FormaCharacterRespawnPatch

---@class FormaCharacterRespawnPatch
---@field spawn? string

---@class FormaDamageApplyInput
---@field entity FormaEntityId
---@field source? FormaEntityId
---@field amount number
---@field kind string
---@field player? FormaPlayerId

---@class FormaDamageApplyDecision
---@field action FormaHookAction
---@field patch? FormaDamageApplyPatch

---@class FormaDamageApplyPatch
---@field amount? number

---@class FormaHealthChangeInput
---@field entity FormaEntityId
---@field player? FormaPlayerId
---@field value number
---@field maximum number

---@class FormaHealthChangeDecision
---@field action FormaHookAction
---@field patch? FormaHealthChangePatch

---@class FormaHealthChangePatch
---@field value? number

---@class FormaVehicleEnterInput
---@field player FormaPlayerId
---@field entity FormaEntityId
---@field seat integer

---@class FormaVehicleEnterDecision
---@field action FormaHookAction
---@field patch? FormaVehicleEnterPatch

---@class FormaVehicleEnterPatch
---@field seat? integer

---@class FormaVehicleExitInput
---@field player FormaPlayerId
---@field entity FormaEntityId

---@class FormaVehicleExitDecision
---@field action FormaHookAction

---@class FormaInteractionBeginInput
---@field entity FormaEntityId
---@field player FormaPlayerId
---@field action string

---@class FormaInteractionBeginDecision
---@field action FormaHookAction

---@class FormaInteractionCompleteInput
---@field entity FormaEntityId
---@field player FormaPlayerId
---@field action string

---@class FormaInteractionCompleteDecision
---@field action FormaHookAction

---@class FormaEntityCreateInput
---@field asset FormaAssetId
---@field transform FormaTransform

---@class FormaEntityCreateDecision
---@field action FormaHookAction
---@field patch? FormaEntityCreatePatch

---@class FormaEntityCreatePatch
---@field transform? FormaTransform

---@class FormaEntityDestroyInput
---@field entity FormaEntityId

---@class FormaEntityDestroyDecision
---@field action FormaHookAction

---@class FormaWeaponEquipInput
---@field player FormaPlayerId
---@field asset FormaAssetId

---@class FormaWeaponEquipDecision
---@field action FormaHookAction
---@field patch? FormaWeaponEquipPatch

---@class FormaWeaponEquipPatch
---@field asset? FormaAssetId

---@class FormaMovementChangeInput
---@field player FormaPlayerId
---@field mode FormaMovementMode

---@class FormaMovementChangeDecision
---@field action FormaHookAction
---@field patch? FormaMovementChangePatch

---@class FormaMovementChangePatch
---@field mode? FormaMovementMode

---@class FormaCameraChangeInput
---@field durationMs integer
---@field camera string

---@class FormaCameraChangeDecision
---@field action FormaHookAction
---@field patch? FormaCameraChangePatch

---@class FormaCameraChangePatch
---@field durationMs? integer

---@class FormaPlayerPossessInput
---@field player FormaPlayerId
---@field entity FormaEntityId
---@field profile FormaAssetId

---@class FormaPlayerPossessDecision
---@field action FormaHookAction
---@field patch? FormaPlayerPossessPatch

---@class FormaPlayerPossessPatch
---@field profile? FormaAssetId

---@class FormaPlayerTeleportInput
---@field player FormaPlayerId
---@field transform FormaTransform

---@class FormaPlayerTeleportDecision
---@field action FormaHookAction
---@field patch? FormaPlayerTeleportPatch

---@class FormaPlayerTeleportPatch
---@field transform? FormaTransform

---@class FormaClothingEquipInput
---@field player FormaPlayerId
---@field slot string
---@field asset FormaAssetId

---@class FormaClothingEquipDecision
---@field action FormaHookAction
---@field patch? FormaClothingEquipPatch

---@class FormaClothingEquipPatch
---@field asset? FormaAssetId

---@class FormaAppearanceApplyInput
---@field player FormaPlayerId
---@field revision integer

---@class FormaAppearanceApplyDecision
---@field action FormaHookAction

---@class FormaAttributeSetInput
---@field entity FormaEntityId
---@field key string
---@field value number

---@class FormaAttributeSetDecision
---@field action FormaHookAction
---@field patch? FormaAttributeSetPatch

---@class FormaAttributeSetPatch
---@field value? number

---@class FormaVehicleEngineInput
---@field entity FormaEntityId
---@field running boolean

---@class FormaVehicleEngineDecision
---@field action FormaHookAction

---@class FormaWeaponFireInput
---@field player FormaPlayerId
---@field direction FormaVector3

---@class FormaWeaponFireDecision
---@field action FormaHookAction

---@class FormaWeaponReloadInput
---@field entity FormaEntityId

---@class FormaWeaponReloadDecision
---@field action FormaHookAction

---@class FormaMovementTraverseInput
---@field entity FormaEntityId
---@field mode FormaMovementMode
---@field target FormaVector3

---@class FormaMovementTraverseDecision
---@field action FormaHookAction

---@class FormaEntityTransformInput
---@field entity FormaEntityId
---@field transform FormaTransform

---@class FormaEntityTransformDecision
---@field action FormaHookAction
---@field patch? FormaEntityTransformPatch

---@class FormaEntityTransformPatch
---@field transform? FormaTransform

---@class FormaWorldTransitionInput
---@field map FormaMapId
---@field spawn string

---@class FormaWorldTransitionDecision
---@field action FormaHookAction
---@field patch? FormaWorldTransitionPatch

---@class FormaWorldTransitionPatch
---@field spawn? string

---@class FormaAiOrderInput
---@field entity FormaEntityId
---@field kind FormaOrderKind

---@class FormaAiOrderDecision
---@field action FormaHookAction

---@class FormaStaticMeshComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaMeshComponent

---@class FormaSkeletalMeshComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaRigComponent

---@class FormaLightComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaLightComponent

---@class FormaAudioSourceComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaSourceComponent

---@class FormaCameraComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaLensComponent

---@class FormaCollisionComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaVolumeComponent

---@class FormaTriggerComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaTriggerComponent

---@class FormaInteractionComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaInteractionComponent

---@class FormaParticleComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaParticleComponent

---@class FormaPhysicsComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaBodyOptions

---@class FormaMovementComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaMotionComponent

---@class FormaAttributesComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaStatsComponent

---@class FormaHealthComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaVitalComponent

---@class FormaNavigationObstacleComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaObstacleComponent

---@class FormaHookDecision
---@field action FormaHookAction
---@field patch? FormaCharacterSpawnPatch|FormaCharacterRespawnPatch|FormaDamageApplyPatch|FormaHealthChangePatch|FormaVehicleEnterPatch|FormaEntityCreatePatch|FormaWeaponEquipPatch|FormaMovementChangePatch|FormaCameraChangePatch|FormaPlayerPossessPatch|FormaPlayerTeleportPatch|FormaClothingEquipPatch|FormaAttributeSetPatch|FormaEntityTransformPatch|FormaWorldTransitionPatch

---@class FormaResourcesGetDependenciesResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaResourceId[]

---@class FormaResourcesGetInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaResourceSummary

---@class FormaResourcesOnDependencyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaCommandsSuggestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string[]

---@class FormaAssetsGetInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAssetInfo

---@class FormaAssetsLoadCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAssetHandle

---@class FormaAssetsLoadResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAssetsListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAssetPage

---@class FormaEventsOnResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaEventsOnceResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaEventsEmitResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEventReport

---@class FormaEventsPublishResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaEventsSubscribeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaExportsHasResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaExportsRequestCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? table|nil

---@class FormaExportsRequestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaTimersSetTimeoutResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTimerHandle

---@class FormaTimersSetIntervalResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTimerHandle

---@class FormaTimersIsActiveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaConfigGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPayload

---@class FormaConfigHasResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaPermissionsHasResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaRuntimeGetInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRuntimeInfo

---@class FormaRuntimeHasCapabilityResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaRuntimeOnReadinessResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaTasksDeferResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaLocalizationGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaGameGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaGameState

---@class FormaGameSetPhaseResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaGameState

---@class FormaExperienceGetInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaExperienceInfo

---@class FormaTimeGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTimeInfo

---@class FormaTimeSetScaleResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaFeaturesGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaFeatureInfo

---@class FormaFeaturesRegisterResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaFeaturesListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaFeatureState[]

---@class FormaNativeEventsSubscribeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaHooksBeforeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaHookHandle

---@class FormaHooksAfterResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaHookHandle

---@class FormaHooksReplaceResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaHookHandle

---@class FormaControlsRestrictResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaControlsGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPawnControl

---@class FormaAttributesGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAttribute

---@class FormaAttributesSetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAttribute

---@class FormaAttributesModifyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaIKSetTargetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaRagdollRecoverCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaRagdollRecoverResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaComponentsAddResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaComponentHandle

---@class FormaComponentsListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaComponentInfo[]

---@class FormaComponentsGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaComponentInfo

---@class FormaComponentsUpdateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaComponentInfo

---@class FormaTagsGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string[]

---@class FormaTagsAddResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaWeatherTransitionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaLightingApplyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaStreamingGetRegionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaMapRegion

---@class FormaStreamingRequestCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaStreamingRequestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStreamingListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRegionPage

---@class FormaInteriorsEnterCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaInteriorsEnterResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaMathDistanceResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? number

---@class FormaMathNormalizeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector3

---@class FormaMathConvertResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector3

---@class FormaMathInterpolateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTransform

---@class FormaMathDirectionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector3

---@class FormaPromptsShowResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaVehicleHandlingGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaHandling

---@class FormaVehicleHandlingApplyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaDrawingSubmitResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaMapUIPinResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaMapUIRouteResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaCinematicsPlayCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaCinematicsPlayResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaMediaPlayCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaMediaPlayResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaSettingsGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaLocalSetting

---@class FormaSettingsSetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaLocalSetting

---@class FormaStorageReadCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRecord

---@class FormaStorageReadResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageWriteCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRecord

---@class FormaStorageWriteResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageTransactionCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRecord[]

---@class FormaStorageTransactionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageMigrateCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaStorageMigrateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageListCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaKeyPage

---@class FormaStorageListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageDeleteCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaStorageDeleteResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageCheckpointCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCheckpoint

---@class FormaStorageCheckpointResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageRestoreCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaStorageRestoreResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageGetRevisionCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaStorageGetRevisionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaDatabaseExecuteCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? table[]

---@class FormaDatabaseExecuteResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaFilesReadCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaFilesReadResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaFilesWriteCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaFilesWriteResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaFilesListCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string[]

---@class FormaFilesListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaFilesDeleteCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaFilesDeleteResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaSecretsGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSecretHandle

---@class FormaHTTPRequestCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaResponse

---@class FormaHTTPRequestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaJSONEncodeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaJSONDecodeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPayload

---@class FormaVehiclesCreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaVehiclesGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVehicleState

---@class FormaVehiclesGetSpecResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVehicleSpec

---@class FormaVehiclesTelemetryResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTelemetry

---@class FormaVehiclesGetSystemsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVehicleSystems

---@class FormaWeaponsGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaWeaponState

---@class FormaWeaponsReloadCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaWeaponState

---@class FormaWeaponsReloadResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaWeaponsGetCombatResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCombatState

---@class FormaDamageOnHitResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaDamageApplyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaDamageInfo

---@class FormaDamageResolveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaDamageOutcome

---@class FormaAIMoveCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaAIMoveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAISpawnResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaAIOrderCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaAIOrderResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAIPerceptionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSense[]

---@class FormaAISetRelationResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaAIGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAgentState

---@class FormaAIOrderGroupCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaAIOrderGroupResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAudioPlayResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSoundHandle

---@class FormaAudioPlayLoopResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSoundHandle

---@class FormaAudioPlayLocalResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSoundHandle

---@class FormaAudioAttachResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSoundHandle

---@class FormaAudioSetGroupResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaAudioGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSoundState

---@class FormaAudioPlaylistResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSoundHandle

---@class FormaEffectsPlayResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaEffectsAttachResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaMaterialsSetTextureResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaTexturesComposeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTextureHandle

---@class FormaAttachmentsGetParentResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityLink

---@class FormaAttachmentsBindResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaNetworkOnResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaNetworkRequestCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? table|nil

---@class FormaNetworkRequestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaServerGetInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaServerInfo

---@class FormaServerOnConnectionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaSessionGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSessionInfo

---@class FormaSessionOnChangeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaSessionSearchCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaLobby[]

---@class FormaSessionSearchResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaSessionJoinCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSessionInfo

---@class FormaSessionJoinResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaSessionLeaveCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaSessionLeaveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaReplicationGetAuthorityResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAuthorityInfo

---@class FormaReplicationGetAudienceResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAudience

---@class FormaStateSubscribeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaStateGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaStateRecord

---@class FormaInstancesCreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInstanceHandle

---@class FormaInstancesGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInstanceInfo

---@class FormaPlayerGetLocalResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerHandle

---@class FormaPlayerGetInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerInfo

---@class FormaPlayerGetPawnResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaPlayerPossessCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaPlayerPossessResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaPlayerSpectateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaPlayerGetIdResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerId

---@class FormaPlayersListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerId[]

---@class FormaPlayersFindResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerHandle

---@class FormaCharacterSelectCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCharacterInfo

---@class FormaCharacterSelectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaCharacterGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCharacterInfo

---@class FormaCharacterRespawnCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerHandle

---@class FormaCharacterRespawnResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaCharacterCreateCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCharacterInfo

---@class FormaCharacterCreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaCharacterListCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCharacterInfo[]

---@class FormaCharacterListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaCharacterSaveCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCharacterInfo

---@class FormaCharacterSaveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaCharacterGetSavedCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCharacterInfo

---@class FormaCharacterGetSavedResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaCharacterDeleteCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaCharacterDeleteResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAppearanceGetSchemaResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaBodySchema

---@class FormaAppearanceGetProfileResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAppearanceProfile

---@class FormaAppearanceApplyCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaAppearanceApplyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAppearanceListBodiesResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaBodyPage

---@class FormaClothingIsCompatibleResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaClothingValidateDesignResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaDesign

---@class FormaClothingGetOutfitResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaOutfit

---@class FormaClothingGetTemplateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaDesignTemplate

---@class FormaClothingSaveOutfitCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSavedOutfit

---@class FormaClothingSaveOutfitResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaClothingListOutfitsCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSavedOutfit[]

---@class FormaClothingListOutfitsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaClothingApplyOutfitCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaOutfit

---@class FormaClothingApplyOutfitResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaClothingDeleteOutfitCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaClothingDeleteOutfitResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAnimationPlayCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaAnimationPlayResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAnimationPlayMontageCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaAnimationPlayMontageResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAnimationControlResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlaybackState

---@class FormaAnimationGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlaybackState

---@class FormaAnimationSetPoseResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaAnimationPlayOnCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaAnimationPlayOnResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAnimationGetClipResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaClipInfo

---@class FormaAnimationListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAnimationTrack[]

---@class FormaMovementModifyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaMovementGetProfileResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaMotionProfile

---@class FormaMovementApplyProfileResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaMovementGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaMotionState

---@class FormaMovementTraverseCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaMotionState

---@class FormaMovementTraverseResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaHealthGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? number

---@class FormaHealthGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVitalState

---@class FormaInputRegisterResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaInputPushContextResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaInputGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInputState

---@class FormaCameraCreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCameraHandle

---@class FormaCameraAttachResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaCameraEffectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaCameraGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCameraState

---@class FormaVoiceActivityResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaChannelState

---@class FormaVoiceEffectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaIdentityResolveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaConnectionsIsAllowedCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaConnectionsIsAllowedResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaConnectionsRequestCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTicket

---@class FormaConnectionsRequestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaConnectionsOnRequestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaTravelTransferCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaTravelTransferResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaTravelResolveCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRouteInfo

---@class FormaTravelResolveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaUIConfirmCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaUIConfirmResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaUISelectCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaUISelectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaUIProgressResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaUIHandle

---@class FormaUIFocusResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaUICreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaUIHandle

---@class FormaUIGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaViewState

---@class FormaUIIdentifyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaScreenGetSizeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector2

---@class FormaScreenProjectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaScreenPoint

---@class FormaScreenGetMetricsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaViewMetrics

---@class FormaWebUICreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaUIHandle

---@class FormaWebUIOnResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaWebUIRequestCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? table|nil

---@class FormaWebUIRequestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaWebUIOnReadyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaWebUIMountResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaPreviewsCreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaUIHandle

---@class FormaWorldGetInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaWorldInfo

---@class FormaWorldTransitionCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaWorldInfo

---@class FormaWorldTransitionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaWorldSetGravityResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaWorldSetClockResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaWorldGetClimateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaClimate

---@class FormaMapsGetInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaMapInfo

---@class FormaMapsFindResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaLocation[]

---@class FormaMapsCheckResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaMapRequirement[]

---@class FormaMapsListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaMapPage

---@class FormaEntitiesCreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaEntitiesFindResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaEntitiesGetInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityInfo

---@class FormaEntitiesCreateLocalResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaEntitiesQueryResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityId[]

---@class FormaEntitiesRequestControlResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaEntitiesResolvePersistentResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaEntitiesCreatePersistentResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaEntitiesExistsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaEntitiesGetLocalResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaLocalPose

---@class FormaInteractionsRegisterResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInteractionHandle

---@class FormaInteractionsRegisterProfileResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInteractionHandle

---@class FormaInteractionsGetSlotsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSlot[]

---@class FormaInteractionsReserveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaReservationHandle

---@class FormaInteractionsSynchronizeCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaInteractionsSynchronizeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaInteractionsGetFocusResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaFocusTarget

---@class FormaInteractionsOnFocusResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaInteractionsUseCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaInteractionsUseResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaZonesRegisterResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaPhysicsRaycastResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRaycastHit

---@class FormaPhysicsOverlapResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityId[]

---@class FormaPhysicsSweepResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSurfaceHit[]

---@class FormaPhysicsGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaBodyState

---@class FormaPhysicsConfigureResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaEnvironmentSetSurfaceResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaSpawnsFindResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaLocation[]

---@class FormaNavigationRequestPathCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector3[]

---@class FormaNavigationRequestPathResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaNavigationProjectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector3

---@class FormaNavigationFindPathCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector3[]

---@class FormaNavigationFindPathResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaMarkersCreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaSubscriptionHandle

---@class FormaTimerHandle

---@class FormaTaskHandle

---@class FormaEntityHandle

---@class FormaPlayerHandle

---@class FormaInteractionHandle

---@class FormaUIHandle

---@class FormaCameraHandle

---@class FormaAssetHandle

---@class FormaSoundHandle

---@class FormaTextureHandle

---@class FormaSecretHandle

---@class FormaInstanceHandle

---@class FormaComponentHandle

---@class FormaHookHandle

---@class FormaReservationHandle

---@class Forma
Forma = {}

---@class FormaNSLog
Forma.Log = {}

---Append UTF-8 plain text tagged with the owning package and info severity. Ignore formatting tokens.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · log
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---@param message string Plain text without secrets
function Forma.Log.Info(message) end

---Append plain text at warning severity without changing resource state. Never interpolate the message.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · log
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---@param message string Plain text without secrets
function Forma.Log.Warn(message) end

---Record SCRIPT_REPORTED without aborting startup for a permitted message.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · log
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---@param message string Plain text without secrets
function Forma.Log.Error(message) end

---Write an info record with copied object fields. Host adds resource ID and timestamp outside user fields.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · log
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param message string message
---@param fields table<string,FormaPayload> String-keyed portable fields without credentials
---@return FormaResult
function Forma.Log.Write(message, fields) end

---@class FormaNSCommands
Forma.Commands = {}

---Validate the entire command tree before publishing a unique lowercase root. Roll back the whole tree on an invalid leaf.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · commands
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---Failures — duplicate_command, invalid_arguments, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, invalid_name, invalid_definition, reserved, not_shared, unknown_parent, limit_reached
---@param name string Command name without a slash
---@param definition FormaCommandDefinition Leaf handler or subcommand tree
---@return FormaResult
function Forma.Commands.Register(name, definition) end

---Remove a caller-owned root and its subcommands. A running handler finishes. Foreign roots return not_owner. Strict grant denial returns permission_denied.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · commands
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---Failures — unknown_command, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, not_owner, not_registered, invalid_arguments
---@param name string Command name without a slash
---@return FormaResult
function Forma.Commands.Unregister(name) end

---Resolve the complete path, bind positional or named arguments and check actor permissions. Invoke the leaf under its owner and return one validated result. Exceptions become error.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · commands
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---Failures — unknown_command, invalid_arguments, error, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, recursion_limit, invalid_result
---@overload fun(name: string, arguments: table<string,FormaValue>): FormaResult
---@param name string Space-separated command path
---@param arguments? FormaValue[] Positional arguments in declaration order (default [])
---@return FormaResult
function Forma.Commands.Execute(name, arguments) end

---Return at most twenty authorized matching paths in byte order without invoking handlers.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · commands
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param prefix string prefix
---@return FormaCommandsSuggestResult
function Forma.Commands.Suggest(prefix) end

---@class FormaNSResources
Forma.Resources = {}

---Copy package identity and current loading category. Shared applies during shared file loading. Later standalone callbacks report client.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---@return FormaResourceInfo
function Forma.Resources.GetCurrent() end

---Read the last committed state by exact ID in this role. Unknown IDs yield nil without loading anything.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---@param id string Dotted package ID
---@return FormaResourceState|nil
function Forma.Resources.GetState(id) end

---Return true only in running state. Absent, starting and stopping resources yield false.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---@param id string Dotted package ID
---@return boolean
function Forma.Resources.IsRunning(id) end

---Run in registration order during starting after scripts succeed. Publish commands and exports only when all callbacks succeed.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---Failures — permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, limit_reached
---@param callback FormaLifecycleCallback Resource-local notification
---@return FormaResult
function Forma.Resources.OnStart(callback) end

---Accept until stopping. Invoke once in reverse order if startup reached running. Cleanup continues after errors.
---Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.1.0, client 0.1.0, server 0.7.0
---Failures — permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, limit_reached
---@param callback FormaLifecycleCallback Resource-local notification
---@return FormaResult
function Forma.Resources.OnStop(callback) end

---List direct locked IDs in byte order including graph-only bundles.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaResourcesGetDependenciesResult
function Forma.Resources.GetDependencies() end

---Return public version and state of self or a locked direct dependency. Conceal all other packages as absent.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id FormaResourceId id
---@return FormaResourcesGetInfoResult
function Forma.Resources.GetInfo(id) end

---Observe current and subsequent dependency states. Notify stopping before the dependent closes ingress. Resubscribe after restart.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, dependency_failed, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param id FormaResourceId id
---@param callback FormaDependencyCallback Non-yielding handler retained by this resource
---@return FormaResourcesOnDependencyResult
function Forma.Resources.OnDependency(id, callback) end

---@class FormaNSAssets
Forma.Assets = {}

---Read resolved type and cooked compatibility version without loading the asset.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id FormaAssetId id
---@return FormaAssetsGetInfoResult
function Forma.Assets.GetInfo(id) end

---Resolve declared dependencies and asynchronously pin a matching cooked asset. Return one AssetHandle.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.load
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param id FormaAssetId id
---@param kind string kind
---@param done FormaAssetsLoadCallback One completion on the owning game thread unless the state stops
---@return FormaAssetsLoadResult
function Forma.Assets.Load(id, kind, done) end

---Release one caller pin. Live instances retain internal references until destroyed.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.load
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetHandle asset
---@return FormaResult
function Forma.Assets.Unload(asset) end

---Page visible catalog assets of one exact kind and ID prefix without loading content. Bind the cursor to catalog revision.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param query FormaAssetQuery query
---@return FormaAssetsListResult
function Forma.Assets.List(query) end

---@class FormaNSEvents
Forma.Events = {}

---Listen in registration order. Each notification receives a fresh copy of the emitted value.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · events.subscribe
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param event string Exact dotted name in this resource state
---@param callback FormaEventCallback Non-yielding handler retained by this resource
---@return FormaEventsOnResult
function Forma.Events.On(event, callback) end

---Consume the listener before first invocation. A nested emit cannot invoke it again.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · events.subscribe
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param event string Exact dotted name in this resource state
---@param callback FormaEventCallback Non-yielding handler retained by this resource
---@return FormaEventsOnceResult
function Forma.Events.Once(event, callback) end

---Remove an owned event listener immediately. Skip its remaining snapshot entries.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · events.subscribe
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param subscription FormaSubscriptionHandle Live subscription issued to this state
---@return FormaResult
function Forma.Events.Off(subscription) end

---Dispatch synchronously within this resource and role. Count successful and failed listeners separately.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · events.emit
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param event string Exact dotted name in this resource state
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaEventsEmitResult
function Forma.Events.Emit(event, payload) end

---Queue copied notifications for authorized direct dependents in this role. Return recipient count after atomic queue admission.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · events.publish
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param event string Exact dotted name in this resource state
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaEventsPublishResult
function Forma.Events.Publish(event, payload) end

---Subscribe to explicit publication by a running direct dependency. Native identity accompanies every delivery. Omitted once means false.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · events.receive
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, dependency_failed, invalid_arguments, permission_denied, provider_stopped, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param provider FormaResourceId Exact package ID of a direct resolved dependency
---@param event string Exact dotted name in this resource state
---@param callback FormaPublishedCallback Non-yielding handler retained by this resource
---@param once? boolean once (default false)
---@return FormaEventsSubscribeResult
function Forma.Events.Subscribe(provider, event, callback, once) end

---@class FormaNSExports
Forma.Exports = {}

---Publish a synchronous handler to declared dependents. Native code supplies the consumer ID.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · exports.register
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@param callback FormaExportCallback Non-yielding handler retained by this resource
---@return FormaResult
function Forma.Exports.Register(name, callback) end

---Withdraw this provider's name before the next lookup. Active calls may finish.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · exports.register
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, missing_export, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@return FormaResult
function Forma.Exports.Unregister(name) end

---Resolve a running direct dependency and relay its validated result by value. Preserve provider failure codes.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · exports.call
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, callback_error, dependency_failed, invalid_arguments, invalid_payload, missing_export, missing_resource, permission_denied, provider_stopped, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param provider FormaResourceId Exact package ID of a direct resolved dependency
---@param name string name
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.Exports.Call(provider, name, payload) end

---Return false for missing, invisible or stopped providers. Recheck at call time.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · exports.call
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param provider FormaResourceId Exact package ID of a direct resolved dependency
---@param name string name
---@return FormaExportsHasResult
function Forma.Exports.Has(provider, name) end

---Register one deferred responder sharing the provider name registry. Reply may be called once on the provider thread until timeout.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · exports.register
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@param callback FormaAsyncExport Non-yielding handler retained by this resource
---@return FormaResult
function Forma.Exports.RegisterAsync(name, callback) end

---Queue an asynchronous dependency request for next tick. Relay a copied result within five seconds. Cancellation invalidates the reply closure.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · exports.call
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, callback_error, cancelled, dependency_failed, invalid_arguments, invalid_payload, missing_export, permission_denied, provider_stopped, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param provider FormaResourceId Exact package ID of a direct resolved dependency
---@param name string name
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@param done FormaExportsRequestCallback One completion on the owning game thread unless the state stops
---@return FormaExportsRequestResult
function Forma.Exports.Request(provider, name, payload, done) end

---@class FormaNSTimers
Forma.Timers = {}

---Schedule one callback on the first eligible tick. Retire the handle before invocation.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · timers
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param delayMs integer Integer delay from 1 through 86400000 ms
---@param callback FormaTimerCallback Non-yielding handler retained by this resource
---@return FormaTimersSetTimeoutResult
function Forma.Timers.SetTimeout(delayMs, callback) end

---Repeat on fixed deadlines. Coalesce missed periods into one invocation.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · timers
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param intervalMs integer Integer period from 10 through 86400000 ms
---@param callback FormaTimerCallback Non-yielding handler retained by this resource
---@return FormaTimersSetIntervalResult
function Forma.Timers.SetInterval(intervalMs, callback) end

---Invalidate a live owned timer and suppress later firings. Allow the current frame to finish.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · timers
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param timer FormaTimerHandle Timer token from the owning scheduler
---@return FormaResult
function Forma.Timers.Clear(timer) end

---Report whether this state can still receive a firing. Expired or foreign timer tokens return false.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · timers
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param timer FormaTimerHandle Timer token from the owning scheduler
---@return FormaTimersIsActiveResult
function Forma.Timers.IsActive(timer) end

---@class FormaNSConfig
Forma.Config = {}

---Read a dotted path from the immutable startup snapshot. Copy the fallback only when absent and visible.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · config.read
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, missing_key, permission_denied, resource_stopping, type_mismatch, unavailable, unsupported_environment
---@param key string key
---@param fallback? FormaPayload Portable value to copy when the visible key is absent (default nil)
---@return FormaConfigGetResult
function Forma.Config.Get(key, fallback) end

---Test visible snapshot membership. A stored false still counts as present.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · config.read
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@return FormaConfigHasResult
function Forma.Config.Has(key) end

---@class FormaNSPermissions
Forma.Permissions = {}

---Evaluate gameplay permission for the current actor or an authorized subject. Deny unknown grants and missing providers.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · permissions.check
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param permission string Exact gameplay permission, without wildcard expansion
---@param player? FormaPlayerId Participant in the current instance (default nil)
---@return FormaPermissionsHasResult
function Forma.Permissions.Has(permission, player) end

---@class FormaNSRuntime
Forma.Runtime = {}

---Return host mode, effective role, runtime version and installed feature versions. Shared scripts inherit the executing role.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · runtime.read
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaRuntimeGetInfoResult
function Forma.Runtime.GetInfo() end

---Check the effective grant in this state. Unknown names return false.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · runtime.read
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@return FormaRuntimeHasCapabilityResult
function Forma.Runtime.HasCapability(name) end

---Subscribe atomically and queue an initial snapshot then ordered readiness edges. Never deliver a stale true across epochs.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · runtime.read
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param callback FormaReadyCallback Non-yielding handler retained by this resource
---@return FormaRuntimeOnReadinessResult
function Forma.Runtime.OnReadiness(callback) end

---@class FormaNSTasks
Forma.Tasks = {}

---Request cancellation before commit. Complete accepted cancellation once with cancelled.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · tasks
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — already_committed, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param task FormaTaskHandle Outstanding operation owned by the caller
---@return FormaResult
function Forma.Tasks.Cancel(task) end

---Post one non-yielding callback for next scheduler turn, then invalidate the subscription before invocation. Release suppresses pending work.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · tasks
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param callback FormaDeferredCallback Non-yielding handler retained by this resource
---@return FormaTasksDeferResult
function Forma.Tasks.Defer(callback) end

---@class FormaNSLocalization
Forma.Localization = {}

---Look up a resource string in active locale then English. Return plain text without interpolation.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · localization.read
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, missing_key, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@return FormaLocalizationGetResult
function Forma.Localization.Get(key) end

---@class FormaNSDebug
Forma.Debug = {}

---Append a copied value to the development trace ring. Disabled on production hosts.
---Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · debug.trace
---Runtime floors — standalone 0.2.0, client 0.2.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param label string label
---@param value FormaPayload value
---@return FormaResult
function Forma.Debug.Trace(label, value) end

---@class FormaNSGame
Forma.Game = {}

---Read the last committed experience phase and revision for this instance.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · game.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaGameGetStateResult
function Forma.Game.GetState() end

---Compare phase revision and advance one allowed edge of the selected game profile. Reject stale writes.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · game.control
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param phase string phase
---@param revision integer revision
---@return FormaGameSetPhaseResult
function Forma.Game.SetPhase(phase, revision) end

---@class FormaNSExperience
Forma.Experience = {}

---Read immutable launch identity and visible direct root IDs without filesystem paths.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · experience.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaExperienceGetInfoResult
function Forma.Experience.GetInfo() end

---@class FormaNSTime
Forma.Time = {}

---Snapshot monotonic and simulation clocks since session start in milliseconds. Simulation pauses independently.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · time.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaTimeGetResult
function Forma.Time.Get() end

---Lease simulation speed from zero (pause) through four. Timers and network deadlines remain real time.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · time.control
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param scale number scale
---@return FormaTimeSetScaleResult
function Forma.Time.SetScale(scale) end

---@class FormaNSFeatures
Forma.Features = {}

---Inspect the selected implementation and interface version of a role-visible replacement slot.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · features.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param slot FormaFeatureSlot Exact replaceable gameplay slot
---@return FormaFeaturesGetResult
function Forma.Features.Get(slot) end

---Offer a controller for the selected slot during startup. Commit only after activation returns success.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · features.provide
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, callback_error, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param slot FormaFeatureSlot Exact replaceable gameplay slot
---@param offer FormaFeatureOffer offer
---@param callback FormaProviderCallback Non-yielding handler retained by this resource
---@return FormaFeaturesRegisterResult
function Forma.Features.Register(slot, offer, callback) end

---List installed slots visible to this role in byte order, including disabled slots and the current provider generation.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · features.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaFeaturesListResult
function Forma.Features.List() end

---@class FormaNSNativeEvents
Forma.NativeEvents = {}

---Subscribe to a registry-defined native post-commit notification. Enforce the topic grant and scope before delivery.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · native.observe
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@overload fun(event: "application.suspending", filter: FormaEventFilter, callback: FormaApplicationSuspendingEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "experience.loaded", filter: FormaEventFilter, callback: FormaExperienceLoadedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "resource.changed", filter: FormaEventFilter, callback: FormaResourceChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "dependency.changed", filter: FormaEventFilter, callback: FormaDependencyChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "world.ready", filter: FormaEventFilter, callback: FormaWorldReadyEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "map.changed", filter: FormaEventFilter, callback: FormaMapChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "player.joined", filter: FormaEventFilter, callback: FormaPlayerJoinedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "player.left", filter: FormaEventFilter, callback: FormaPlayerLeftEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "character.selected", filter: FormaEventFilter, callback: FormaCharacterSelectedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "character.spawned", filter: FormaEventFilter, callback: FormaCharacterSpawnedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "movement.changed", filter: FormaEventFilter, callback: FormaMovementChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "animation.notify", filter: FormaEventFilter, callback: FormaAnimationNotifyEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "clothing.changed", filter: FormaEventFilter, callback: FormaClothingChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "health.changed", filter: FormaEventFilter, callback: FormaHealthChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "damage.applied", filter: FormaEventFilter, callback: FormaDamageAppliedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "health.died", filter: FormaEventFilter, callback: FormaHealthDiedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "entity.created", filter: FormaEventFilter, callback: FormaEntityCreatedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "entity.destroyed", filter: FormaEventFilter, callback: FormaEntityDestroyedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "streaming.changed", filter: FormaEventFilter, callback: FormaStreamingChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "physics.contact", filter: FormaEventFilter, callback: FormaPhysicsContactEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "interaction.changed", filter: FormaEventFilter, callback: FormaInteractionChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "zone.entered", filter: FormaEventFilter, callback: FormaZoneEnteredEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "zone.exited", filter: FormaEventFilter, callback: FormaZoneExitedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.seat", filter: FormaEventFilter, callback: FormaVehicleSeatEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "weapon.fired", filter: FormaEventFilter, callback: FormaWeaponFiredEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "input.action", filter: FormaEventFilter, callback: FormaInputActionEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "camera.changed", filter: FormaEventFilter, callback: FormaCameraChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "ui.focus", filter: FormaEventFilter, callback: FormaUiFocusEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "session.changed", filter: FormaEventFilter, callback: FormaSessionChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "connection.changed", filter: FormaEventFilter, callback: FormaConnectionChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "storage.committed", filter: FormaEventFilter, callback: FormaStorageCommittedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "travel.completed", filter: FormaEventFilter, callback: FormaTravelCompletedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "ai.finished", filter: FormaEventFilter, callback: FormaAiFinishedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "experience.stopping", filter: FormaEventFilter, callback: FormaExperienceStoppingEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "resource.failed", filter: FormaEventFilter, callback: FormaResourceFailedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "character.removed", filter: FormaEventFilter, callback: FormaCharacterRemovedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "animation.ended", filter: FormaEventFilter, callback: FormaAnimationEndedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.damaged", filter: FormaEventFilter, callback: FormaVehicleDamagedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "weapon.reloaded", filter: FormaEventFilter, callback: FormaWeaponReloadedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "interaction.progress", filter: FormaEventFilter, callback: FormaInteractionProgressEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "ui.ready", filter: FormaEventFilter, callback: FormaUiReadyEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "travel.failed", filter: FormaEventFilter, callback: FormaTravelFailedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "application.resumed", filter: FormaEventFilter, callback: FormaApplicationResumedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "experience.failed", filter: FormaEventFilter, callback: FormaExperienceFailedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "world.leaving", filter: FormaEventFilter, callback: FormaWorldLeavingEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "player.possessed", filter: FormaEventFilter, callback: FormaPlayerPossessedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "player.released", filter: FormaEventFilter, callback: FormaPlayerReleasedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "character.created", filter: FormaEventFilter, callback: FormaCharacterCreatedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "character.saved", filter: FormaEventFilter, callback: FormaCharacterSavedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "character.deleted", filter: FormaEventFilter, callback: FormaCharacterDeletedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "appearance.changed", filter: FormaEventFilter, callback: FormaAppearanceChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "attribute.changed", filter: FormaEventFilter, callback: FormaAttributeChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "motion.landed", filter: FormaEventFilter, callback: FormaMotionLandedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "motion.corrected", filter: FormaEventFilter, callback: FormaMotionCorrectedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "ragdoll.changed", filter: FormaEventFilter, callback: FormaRagdollChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "entity.entered", filter: FormaEventFilter, callback: FormaEntityEnteredEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "entity.left", filter: FormaEventFilter, callback: FormaEntityLeftEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "entity.metadata", filter: FormaEventFilter, callback: FormaEntityMetadataEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "component.changed", filter: FormaEventFilter, callback: FormaComponentChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "attachment.changed", filter: FormaEventFilter, callback: FormaAttachmentChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "interaction.focus", filter: FormaEventFilter, callback: FormaInteractionFocusEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "interaction.available", filter: FormaEventFilter, callback: FormaInteractionAvailableEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.engine", filter: FormaEventFilter, callback: FormaVehicleEngineEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.systems", filter: FormaEventFilter, callback: FormaVehicleSystemsEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "weapon.equipped", filter: FormaEventFilter, callback: FormaWeaponEquippedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "health.recovered", filter: FormaEventFilter, callback: FormaHealthRecoveredEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "input.rebound", filter: FormaEventFilter, callback: FormaInputReboundEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "camera.restored", filter: FormaEventFilter, callback: FormaCameraRestoredEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "ui.closed", filter: FormaEventFilter, callback: FormaUiClosedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "audio.ended", filter: FormaEventFilter, callback: FormaAudioEndedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "voice.changed", filter: FormaEventFilter, callback: FormaVoiceChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "network.disconnected", filter: FormaEventFilter, callback: FormaNetworkDisconnectedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "state.deleted", filter: FormaEventFilter, callback: FormaStateDeletedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "instance.changed", filter: FormaEventFilter, callback: FormaInstanceChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "storage.deleted", filter: FormaEventFilter, callback: FormaStorageDeletedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "travel.started", filter: FormaEventFilter, callback: FormaTravelStartedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "feature.changed", filter: FormaEventFilter, callback: FormaFeatureChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "game.changed", filter: FormaEventFilter, callback: FormaGameChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "weather.changed", filter: FormaEventFilter, callback: FormaWeatherChangedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "ai.perceived", filter: FormaEventFilter, callback: FormaAiPerceivedEventCallback): FormaNativeEventsSubscribeResult
---@param event FormaNativeName Exact native registry topic
---@param filter FormaEventFilter Exact registry filter or empty when unfiltered
---@param callback FormaNativeCallback Non-yielding handler retained by this resource
---@return FormaNativeEventsSubscribeResult
function Forma.NativeEvents.Subscribe(event, filter, callback) end

---@class FormaNSHooks
Forma.Hooks = {}

---Attach a pure validator returning a bounded patch or permitted veto before native commit.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · hooks.before
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@overload fun(target: "character.spawn", priority: integer, filter: FormaHookFilter, callback: FormaCharacterSpawnPlanner): FormaHooksBeforeResult
---@overload fun(target: "character.respawn", priority: integer, filter: FormaHookFilter, callback: FormaCharacterRespawnPlanner): FormaHooksBeforeResult
---@overload fun(target: "damage.apply", priority: integer, filter: FormaHookFilter, callback: FormaDamageApplyPlanner): FormaHooksBeforeResult
---@overload fun(target: "health.change", priority: integer, filter: FormaHookFilter, callback: FormaHealthChangePlanner): FormaHooksBeforeResult
---@overload fun(target: "vehicle.enter", priority: integer, filter: FormaHookFilter, callback: FormaVehicleEnterPlanner): FormaHooksBeforeResult
---@overload fun(target: "vehicle.exit", priority: integer, filter: FormaHookFilter, callback: FormaVehicleExitPlanner): FormaHooksBeforeResult
---@overload fun(target: "interaction.begin", priority: integer, filter: FormaHookFilter, callback: FormaInteractionBeginPlanner): FormaHooksBeforeResult
---@overload fun(target: "interaction.complete", priority: integer, filter: FormaHookFilter, callback: FormaInteractionCompletePlanner): FormaHooksBeforeResult
---@overload fun(target: "entity.create", priority: integer, filter: FormaHookFilter, callback: FormaEntityCreatePlanner): FormaHooksBeforeResult
---@overload fun(target: "entity.destroy", priority: integer, filter: FormaHookFilter, callback: FormaEntityDestroyPlanner): FormaHooksBeforeResult
---@overload fun(target: "weapon.equip", priority: integer, filter: FormaHookFilter, callback: FormaWeaponEquipPlanner): FormaHooksBeforeResult
---@overload fun(target: "movement.change", priority: integer, filter: FormaHookFilter, callback: FormaMovementChangePlanner): FormaHooksBeforeResult
---@overload fun(target: "camera.change", priority: integer, filter: FormaHookFilter, callback: FormaCameraChangePlanner): FormaHooksBeforeResult
---@overload fun(target: "player.possess", priority: integer, filter: FormaHookFilter, callback: FormaPlayerPossessPlanner): FormaHooksBeforeResult
---@overload fun(target: "player.teleport", priority: integer, filter: FormaHookFilter, callback: FormaPlayerTeleportPlanner): FormaHooksBeforeResult
---@overload fun(target: "clothing.equip", priority: integer, filter: FormaHookFilter, callback: FormaClothingEquipPlanner): FormaHooksBeforeResult
---@overload fun(target: "appearance.apply", priority: integer, filter: FormaHookFilter, callback: FormaAppearanceApplyPlanner): FormaHooksBeforeResult
---@overload fun(target: "attribute.set", priority: integer, filter: FormaHookFilter, callback: FormaAttributeSetPlanner): FormaHooksBeforeResult
---@overload fun(target: "vehicle.engine", priority: integer, filter: FormaHookFilter, callback: FormaVehicleEnginePlanner): FormaHooksBeforeResult
---@overload fun(target: "weapon.fire", priority: integer, filter: FormaHookFilter, callback: FormaWeaponFirePlanner): FormaHooksBeforeResult
---@overload fun(target: "weapon.reload", priority: integer, filter: FormaHookFilter, callback: FormaWeaponReloadPlanner): FormaHooksBeforeResult
---@overload fun(target: "movement.traverse", priority: integer, filter: FormaHookFilter, callback: FormaMovementTraversePlanner): FormaHooksBeforeResult
---@overload fun(target: "entity.transform", priority: integer, filter: FormaHookFilter, callback: FormaEntityTransformPlanner): FormaHooksBeforeResult
---@overload fun(target: "world.transition", priority: integer, filter: FormaHookFilter, callback: FormaWorldTransitionPlanner): FormaHooksBeforeResult
---@overload fun(target: "ai.order", priority: integer, filter: FormaHookFilter, callback: FormaAiOrderPlanner): FormaHooksBeforeResult
---@param target FormaHookTarget Approved native interception point
---@param priority integer Integer from -100 to 100, higher runs first
---@param filter FormaHookFilter Only subject IDs present in this target
---@param callback FormaHookDecisionCallback Non-yielding handler retained by this resource
---@return FormaHooksBeforeResult
function Forma.Hooks.Before(target, priority, filter, callback) end

---Observe immutable committed data once after successful validation. The observer cannot amend the outcome.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · hooks.after
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@overload fun(target: "character.spawn", priority: integer, filter: FormaHookFilter, callback: FormaCharacterSpawnObserver): FormaHooksAfterResult
---@overload fun(target: "character.respawn", priority: integer, filter: FormaHookFilter, callback: FormaCharacterRespawnObserver): FormaHooksAfterResult
---@overload fun(target: "damage.apply", priority: integer, filter: FormaHookFilter, callback: FormaDamageApplyObserver): FormaHooksAfterResult
---@overload fun(target: "health.change", priority: integer, filter: FormaHookFilter, callback: FormaHealthChangeObserver): FormaHooksAfterResult
---@overload fun(target: "vehicle.enter", priority: integer, filter: FormaHookFilter, callback: FormaVehicleEnterObserver): FormaHooksAfterResult
---@overload fun(target: "vehicle.exit", priority: integer, filter: FormaHookFilter, callback: FormaVehicleExitObserver): FormaHooksAfterResult
---@overload fun(target: "interaction.begin", priority: integer, filter: FormaHookFilter, callback: FormaInteractionBeginObserver): FormaHooksAfterResult
---@overload fun(target: "interaction.complete", priority: integer, filter: FormaHookFilter, callback: FormaInteractionCompleteObserver): FormaHooksAfterResult
---@overload fun(target: "entity.create", priority: integer, filter: FormaHookFilter, callback: FormaEntityCreateObserver): FormaHooksAfterResult
---@overload fun(target: "entity.destroy", priority: integer, filter: FormaHookFilter, callback: FormaEntityDestroyObserver): FormaHooksAfterResult
---@overload fun(target: "weapon.equip", priority: integer, filter: FormaHookFilter, callback: FormaWeaponEquipObserver): FormaHooksAfterResult
---@overload fun(target: "movement.change", priority: integer, filter: FormaHookFilter, callback: FormaMovementChangeObserver): FormaHooksAfterResult
---@overload fun(target: "camera.change", priority: integer, filter: FormaHookFilter, callback: FormaCameraChangeObserver): FormaHooksAfterResult
---@overload fun(target: "player.possess", priority: integer, filter: FormaHookFilter, callback: FormaPlayerPossessObserver): FormaHooksAfterResult
---@overload fun(target: "player.teleport", priority: integer, filter: FormaHookFilter, callback: FormaPlayerTeleportObserver): FormaHooksAfterResult
---@overload fun(target: "clothing.equip", priority: integer, filter: FormaHookFilter, callback: FormaClothingEquipObserver): FormaHooksAfterResult
---@overload fun(target: "appearance.apply", priority: integer, filter: FormaHookFilter, callback: FormaAppearanceApplyObserver): FormaHooksAfterResult
---@overload fun(target: "attribute.set", priority: integer, filter: FormaHookFilter, callback: FormaAttributeSetObserver): FormaHooksAfterResult
---@overload fun(target: "vehicle.engine", priority: integer, filter: FormaHookFilter, callback: FormaVehicleEngineObserver): FormaHooksAfterResult
---@overload fun(target: "weapon.fire", priority: integer, filter: FormaHookFilter, callback: FormaWeaponFireObserver): FormaHooksAfterResult
---@overload fun(target: "weapon.reload", priority: integer, filter: FormaHookFilter, callback: FormaWeaponReloadObserver): FormaHooksAfterResult
---@overload fun(target: "movement.traverse", priority: integer, filter: FormaHookFilter, callback: FormaMovementTraverseObserver): FormaHooksAfterResult
---@overload fun(target: "entity.transform", priority: integer, filter: FormaHookFilter, callback: FormaEntityTransformObserver): FormaHooksAfterResult
---@overload fun(target: "world.transition", priority: integer, filter: FormaHookFilter, callback: FormaWorldTransitionObserver): FormaHooksAfterResult
---@overload fun(target: "ai.order", priority: integer, filter: FormaHookFilter, callback: FormaAiOrderObserver): FormaHooksAfterResult
---@param target FormaHookTarget Approved native interception point
---@param priority integer Integer from -100 to 100, higher runs first
---@param filter FormaHookFilter Only subject IDs present in this target
---@param callback FormaHookObserver Non-yielding handler retained by this resource
---@return FormaHooksAfterResult
function Forma.Hooks.After(target, priority, filter, callback) end

---Install the single selected pure replacement planner. Return a replacement field patch for native validation. Fall back to native planning on pass.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · hooks.replace
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@overload fun(target: "character.spawn", filter: FormaHookFilter, callback: FormaCharacterSpawnPlanner): FormaHooksReplaceResult
---@overload fun(target: "character.respawn", filter: FormaHookFilter, callback: FormaCharacterRespawnPlanner): FormaHooksReplaceResult
---@overload fun(target: "damage.apply", filter: FormaHookFilter, callback: FormaDamageApplyPlanner): FormaHooksReplaceResult
---@overload fun(target: "health.change", filter: FormaHookFilter, callback: FormaHealthChangePlanner): FormaHooksReplaceResult
---@overload fun(target: "vehicle.enter", filter: FormaHookFilter, callback: FormaVehicleEnterPlanner): FormaHooksReplaceResult
---@overload fun(target: "entity.create", filter: FormaHookFilter, callback: FormaEntityCreatePlanner): FormaHooksReplaceResult
---@overload fun(target: "weapon.equip", filter: FormaHookFilter, callback: FormaWeaponEquipPlanner): FormaHooksReplaceResult
---@overload fun(target: "movement.change", filter: FormaHookFilter, callback: FormaMovementChangePlanner): FormaHooksReplaceResult
---@overload fun(target: "camera.change", filter: FormaHookFilter, callback: FormaCameraChangePlanner): FormaHooksReplaceResult
---@overload fun(target: "player.possess", filter: FormaHookFilter, callback: FormaPlayerPossessPlanner): FormaHooksReplaceResult
---@overload fun(target: "player.teleport", filter: FormaHookFilter, callback: FormaPlayerTeleportPlanner): FormaHooksReplaceResult
---@overload fun(target: "clothing.equip", filter: FormaHookFilter, callback: FormaClothingEquipPlanner): FormaHooksReplaceResult
---@overload fun(target: "attribute.set", filter: FormaHookFilter, callback: FormaAttributeSetPlanner): FormaHooksReplaceResult
---@overload fun(target: "entity.transform", filter: FormaHookFilter, callback: FormaEntityTransformPlanner): FormaHooksReplaceResult
---@overload fun(target: "world.transition", filter: FormaHookFilter, callback: FormaWorldTransitionPlanner): FormaHooksReplaceResult
---@param target FormaHookTarget Approved native interception point
---@param filter FormaHookFilter Only subject IDs present in this target
---@param callback FormaHookDecisionCallback Non-yielding handler retained by this resource
---@return FormaHooksReplaceResult
function Forma.Hooks.Replace(target, filter, callback) end

---Tombstone an owned before, after or replacement registration. Removing a retired token fails.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · hooks.remove
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param hook FormaHookHandle hook
---@return FormaResult
function Forma.Hooks.Remove(hook) end

---@class FormaNSControls
Forma.Controls = {}

---Union restrictions on gameplay actions only. Never suppress system menus, reporting or accessibility.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · controls.limit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param controls FormaControl[] controls
---@return FormaControlsRestrictResult
function Forma.Controls.Restrict(player, controls) end

---Read the visible pawn and control generation. Reveal restrictions and spectator target only to the controlling player or authorized authority.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · player.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaControlsGetResult
function Forma.Controls.Get(player) end

---@class FormaNSAttributes
Forma.Attributes = {}

---Read the visible base, clamped effective value, limits and revision of a declared numeric attribute.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · attributes.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, missing_key, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param key string key
---@return FormaAttributesGetResult
function Forma.Attributes.Get(entity, key) end

---Compare revision and set a finite in-range base value before recalculating modifiers.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · attributes.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, conflict, invalid_arguments, invalid_handle, missing_key, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param key string key
---@param base number base
---@param revision integer revision
---@return FormaAttributesSetResult
function Forma.Attributes.Set(entity, key, base, revision) end

---Apply additions before products, ordered by registration within each class. Clamp once. Zero duration lasts until release.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · attributes.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, missing_key, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param modifier FormaAttributeChange modifier
---@return FormaAttributesModifyResult
function Forma.Attributes.Modify(entity, modifier) end

---@class FormaNSIK
Forma.IK = {}

---Set a world-space goal on one exposed rig chain with weight in [0,1]. Releasing blends back to authored defaults.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param goal FormaIKGoal goal
---@return FormaIKSetTargetResult
function Forma.IK.SetTarget(entity, goal) end

---@class FormaNSRagdoll
Forma.Ragdoll = {}

---Enter replicated physical pose with a bounded initial impulse in newton seconds. Suspend authored movement.
---Proposal · proposed · native pending · ragdoll · 0.8.0 · standalone, server · authority · ragdoll.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param impulse FormaVector3 impulse
---@return FormaResult
function Forma.Ragdoll.Activate(entity, impulse) end

---Sweep the recovery capsule and start a rig-compatible get-up. Remain physical if obstructed.
---Proposal · proposed · native pending · ragdoll · 0.8.0 · standalone, server · authority · ragdoll.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param done FormaRagdollRecoverCallback One completion on the owning game thread unless the state stops
---@return FormaRagdollRecoverResult
function Forma.Ragdoll.Recover(entity, done) end

---@class FormaNSComponents
Forma.Components = {}

---Validate a registered component against parent policy and reserve its entire budget before attaching. A failure leaves no child.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@overload fun(entity: FormaEntityHandle, kind: "staticMesh", config: FormaMeshComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "skeletalMesh", config: FormaRigComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "light", config: FormaLightComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "audioSource", config: FormaSourceComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "camera", config: FormaLensComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "collision", config: FormaVolumeComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "trigger", config: FormaTriggerComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "interaction", config: FormaInteractionComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "particle", config: FormaParticleComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "physics", config: FormaBodyOptions): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "movement", config: FormaMotionComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "attributes", config: FormaStatsComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "health", config: FormaVitalComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "navigationObstacle", config: FormaObstacleComponent): FormaComponentsAddResult
---@param entity FormaEntityHandle entity
---@param kind FormaComponentKind Registered component discriminant
---@param config FormaComponentConfig Closed record matching the selected component kind
---@return FormaComponentsAddResult
function Forma.Components.Add(entity, kind, config) end

---Remove one owned dynamic component after detaching dependents in reverse order. Base prefab components cannot be removed.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param component FormaComponentHandle component
---@return FormaResult
function Forma.Components.Remove(component) end

---Return only this resource’s dynamic components in creation order with detached configurations and live owner handles.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaComponentsListResult
function Forma.Components.List(entity) end

---Read an owned component configuration, activation state and revision without exposing the underlying engine object.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param component FormaComponentHandle component
---@return FormaComponentsGetResult
function Forma.Components.Get(component) end

---Compare revision, require original kind and atomically replace its full typed configuration or toggle activation. Keep handle and advance revision once. Require the same kind-specific grant as Add.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@overload fun(component: FormaComponentHandle, kind: "staticMesh", change: FormaStaticMeshComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "skeletalMesh", change: FormaSkeletalMeshComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "light", change: FormaLightComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "audioSource", change: FormaAudioSourceComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "camera", change: FormaCameraComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "collision", change: FormaCollisionComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "trigger", change: FormaTriggerComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "interaction", change: FormaInteractionComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "particle", change: FormaParticleComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "physics", change: FormaPhysicsComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "movement", change: FormaMovementComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "attributes", change: FormaAttributesComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "health", change: FormaHealthComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "navigationObstacle", change: FormaNavigationObstacleComponentChange): FormaComponentsUpdateResult
---@param component FormaComponentHandle component
---@param kind FormaComponentKind kind
---@param change FormaComponentChange change
---@return FormaComponentsUpdateResult
function Forma.Components.Update(component, kind, change) end

---@class FormaNSTags
Forma.Tags = {}

---List visible registered tags without duplicates in lexical order.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaTagsGetResult
function Forma.Tags.Get(entity) end

---Add a registered gameplay label until the last lease ends. Reject protected identity and access tags.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param tag string tag
---@return FormaTagsAddResult
function Forma.Tags.Add(entity, tag) end

---@class FormaNSWeather
Forma.Weather = {}

---Blend normalized rain, snow and fog with a cooked weather profile and wind in m/s. Replicate the target and start tick.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param state FormaWeatherState state
---@param blendMs integer blend ms
---@return FormaWeatherTransitionResult
function Forma.Weather.Transition(state, blendMs) end

---@class FormaNSLighting
Forma.Lighting = {}

---Lease ambient and sun controls within authored limits. Local accessibility luminance limits remain effective.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param state FormaLightState state
---@return FormaLightingApplyResult
function Forma.Lighting.Apply(state) end

---@class FormaNSStreaming
Forma.Streaming = {}

---Return availability and bounds for a visible region in the current epoch without requesting content.
---Proposal · proposed · native pending · streaming · 0.9.0 · standalone, client, server · local · world.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param region string region
---@return FormaStreamingGetRegionResult
function Forma.Streaming.GetRegion(region) end

---Asynchronously pin a visible region on this role within the memory budget. Unsubscribe the returned pin to allow eviction.
---Proposal · proposed · native pending · streaming · 0.9.0 · standalone, client, server · local · streaming.load
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param region string region
---@param done FormaStreamingRequestCallback One completion on the owning game thread unless the state stops
---@return FormaStreamingRequestResult
function Forma.Streaming.Request(region, done) end

---Page visible region bounds and residency for the active map using its streaming revision.
---Proposal · proposed · native pending · streaming · 0.9.0 · standalone, client, server · local · world.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param limit integer limit
---@param cursor? string cursor (default nil)
---@return FormaStreamingListResult
function Forma.Streaming.List(limit, cursor) end

---@class FormaNSInteriors
Forma.Interiors = {}

---Reserve and stream an authorized interior then move through its semantic entrance. Release the reservation on cancellation before commit.
---Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · interiors.control
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — blocked, budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param interior string interior
---@param entrance string entrance
---@param done FormaInteriorsEnterCallback One completion on the owning game thread unless the state stops
---@return FormaInteriorsEnterResult
function Forma.Interiors.Enter(player, interior, entrance, done) end

---@class FormaNSMath
Forma.Math = {}

---Compute Euclidean distance between two finite world points in metres.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param a FormaVector3 a
---@param b FormaVector3 b
---@return FormaMathDistanceResult
function Forma.Math.Distance(a, b) end

---Return the unit direction. Reject magnitudes below 0.000001 instead of selecting an axis.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param value FormaVector3 value
---@return FormaMathNormalizeResult
function Forma.Math.Normalize(value) end

---Map a point into world or inverse local space. Reject zero scale.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param pose FormaTransform World transform in metres and degrees
---@param point FormaVector3 point
---@param space FormaFrameDirection space
---@return FormaMathConvertResult
function Forma.Math.Convert(pose, point, space) end

---Interpolate position and scale linearly, rotation by shortest arc slerp. Reject alpha outside [0,1].
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param a FormaTransform a
---@param b FormaTransform b
---@param alpha number alpha
---@return FormaMathInterpolateResult
function Forma.Math.Interpolate(a, b, alpha) end

---Rotate the forward unit vector by a world rotation without applying translation or scale.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param rotation FormaRotation rotation
---@return FormaMathDirectionResult
function Forma.Math.Direction(rotation) end

---@class FormaNSPrompts
Forma.Prompts = {}

---Attach a cosmetic contextual prompt with normalized progress until release or loss of the target. No action authority.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · prompts.show
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param target FormaEntityId target
---@param prompt FormaPrompt prompt
---@return FormaPromptsShowResult
function Forma.Prompts.Show(target, prompt) end

---Replace a live owned prompt in place after checking the target is still visible. Preserve its position in the prompt stack.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · prompts.show
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param prompt FormaSubscriptionHandle prompt
---@param value FormaPrompt value
---@return FormaResult
function Forma.Prompts.Update(prompt, value) end

---@class FormaNSVehicleHandling
Forma.VehicleHandling = {}

---Return effective ground drivetrain tuning when the class declares handling support.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@return FormaVehicleHandlingGetResult
function Forma.VehicleHandling.Get(vehicle) end

---At rest validate a signed handling envelope and atomically install tuning for the active drive type. Rebuild prediction before releasing the brake.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param profile FormaAssetId profile
---@param tuning FormaHandling tuning
---@return FormaVehicleHandlingApplyResult
function Forma.VehicleHandling.Apply(vehicle, profile, tuning) end

---@class FormaNSDrawing
Forma.Drawing = {}

---Retain up to 128 ordered draw commands for 1 to 10000 ms. Use logical pixels except for world labels and clip outside safe bounds.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · drawing.submit
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param items FormaDrawItem[] items
---@param durationMs integer Duration in integer milliseconds
---@return FormaDrawingSubmitResult
function Forma.Drawing.Submit(items, durationMs) end

---@class FormaNSMapUI
Forma.MapUI = {}

---Place a private map marker inside the current map bounds until removed or the map changes.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param pin FormaMapPin pin
---@return FormaMapUIPinResult
function Forma.MapUI.Pin(pin) end

---Draw one ordered route of two to 128 visible map points with a waypoint at the last point. Release to restore the previous route.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param points FormaVector3[] points
---@return FormaMapUIRouteResult
function Forma.MapUI.Route(points) end

---@class FormaNSCinematics
Forma.Cinematics = {}

---Lease an approved presentation sequence or 2 to 128 strictly increasing millisecond keys starting at zero. Restore on skip, completion or cancellation.
---Proposal · proposed · native pending · cinematics · 0.9.0 · standalone, client · presentation · cinematics.play
---Runtime floors — standalone 0.9.0, client 0.9.0
---Failures — blocked, budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param sequence FormaAssetId|FormaCameraKey[] sequence
---@param done FormaCinematicsPlayCallback One completion on the owning game thread unless the state stops
---@return FormaCinematicsPlayResult
function Forma.Cinematics.Play(camera, sequence, done) end

---@class FormaNSMedia
Forma.Media = {}

---Render an approved packaged stream to exactly one owned view or world surface with user playback controls. End on focus policy loss.
---Proposal · proposed · native pending · media · 0.9.0 · standalone, client · presentation · media.play
---Runtime floors — standalone 0.9.0, client 0.9.0
---Failures — blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param clip FormaAssetId clip
---@param target FormaMediaTarget target
---@param done FormaMediaPlayCallback One completion on the owning game thread unless the state stops
---@return FormaMediaPlayResult
function Forma.Media.Play(clip, target, done) end

---@class FormaNSSettings
Forma.Settings = {}

---Read a private per-user resource preference and revision without enumerating other preferences.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · settings.private
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, missing_key, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@return FormaSettingsGetResult
function Forma.Settings.Get(key) end

---Compare revision and atomically replace one private JSON preference up to 4096 bytes. Zero creates only.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · settings.private
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param change FormaLocalSetting change
---@return FormaSettingsSetResult
function Forma.Settings.Set(change) end

---Forget an owned preference only at the matching live revision. Preserve the revision fence across recreation.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · settings.private
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, conflict, invalid_arguments, missing_key, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@param revision integer revision
---@return FormaResult
function Forma.Settings.Delete(key, revision) end

---@class FormaNSStorage
Forma.Storage = {}

---Read a committed record. Never-created keys have revision zero. Deleted keys have an absent value and retain the tombstone revision.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, invalid_payload, missing_key, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param key FormaKey key
---@param done FormaStorageReadCallback One completion on the owning game thread unless the state stops
---@return FormaStorageReadResult
function Forma.Storage.Read(key, done) end

---Compare the expected revision and replace the value atomically. Return the new record.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param write FormaWrite Conditional replacement with expected revision, zero for creation
---@param done FormaStorageWriteCallback One completion on the owning game thread unless the state stops
---@return FormaStorageWriteResult
function Forma.Storage.Write(write, done) end

---Commit distinct keys in this partition together if every revision matches. Return new records in input order.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param writes FormaWrite[] One to 64 distinct conditional replacements in one partition
---@param done FormaStorageTransactionCallback One completion on the owning game thread unless the state stops
---@return FormaStorageTransactionResult
function Forma.Storage.Transaction(writes, done) end

---Advance the partition schema by exactly one with conditional writes under an exclusive migration lock.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.migrate
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param version integer version
---@param writes FormaWrite[] One to 64 distinct conditional replacements in one partition
---@param done FormaStorageMigrateCallback One completion on the owning game thread unless the state stops
---@return FormaStorageMigrateResult
function Forma.Storage.Migrate(version, writes, done) end

---Page live key names and revisions by exact scope, subject and prefix. Reject stale cursors without leaking private values.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param query FormaPageRequest query
---@param done FormaStorageListCallback One completion on the owning game thread unless the state stops
---@return FormaStorageListResult
function Forma.Storage.List(query, done) end

---Atomically tombstone a live key at its expected revision and return the new revision. Never reuse a deleted revision.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, missing_key, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param key FormaKey key
---@param revision integer revision
---@param done FormaStorageDeleteCallback One completion on the owning game thread unless the state stops
---@return FormaStorageDeleteResult
function Forma.Storage.Delete(key, revision, done) end

---Snapshot one authorized package partition at a consistent revision under an operator backup grant. No raw bytes or host paths leave the service.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.backup
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param scope FormaScope scope
---@param done FormaStorageCheckpointCallback One completion on the owning game thread unless the state stops
---@return FormaStorageCheckpointResult
function Forma.Storage.Checkpoint(scope, done) end

---Restore a same-schema checkpoint under exclusive maintenance and host confirmation. Compare partition revision, advance every affected key and return the new partition revision.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.restore
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param checkpoint string checkpoint
---@param revision integer revision
---@param done FormaStorageRestoreCallback One completion on the owning game thread unless the state stops
---@return FormaStorageRestoreResult
function Forma.Storage.Restore(checkpoint, revision, done) end

---Read the monotonic package partition commit revision for coordinated maintenance without listing subjects.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param scope FormaScope scope
---@param done FormaStorageGetRevisionCallback One completion on the owning game thread unless the state stops
---@return FormaStorageGetRevisionResult
function Forma.Storage.GetRevision(scope, done) end

---@class FormaNSDatabase
Forma.Database = {}

---Bind named values to an operator-approved prepared transaction. Return an array of row maps without credentials.
---Proposal · proposed · native pending · database · 0.6.0 · server · server · database.execute
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param statement string statement
---@param arguments FormaPayload arguments
---@param done FormaDatabaseExecuteCallback One completion on the owning game thread unless the state stops
---@return FormaDatabaseExecuteResult
function Forma.Database.Execute(statement, arguments, done) end

---@class FormaNSFiles
Forma.Files = {}

---Read bounded UTF-8 text below private data storage for the current role.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param path string path
---@param done FormaFilesReadCallback One completion on the owning game thread unless the state stops
---@return FormaFilesReadResult
function Forma.Files.Read(path, done) end

---Atomically replace private text via a same-directory temporary file. Retain old data on failure.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.write
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param path string path
---@param text string text
---@param done FormaFilesWriteCallback One completion on the owning game thread unless the state stops
---@return FormaFilesWriteResult
function Forma.Files.Write(path, text, done) end

---Return at most 256 visible private file names matching a relative prefix in byte order. Fail on overflow or unsafe entries.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param prefix string prefix
---@param done FormaFilesListCallback One completion on the owning game thread unless the state stops
---@return FormaFilesListResult
function Forma.Files.List(prefix, done) end

---Remove one owned private data file under the same no-follow rules as Write. Never remove directories or loaded scripts.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.write
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param path string path
---@param done FormaFilesDeleteCallback One completion on the owning game thread unless the state stops
---@return FormaFilesDeleteResult
function Forma.Files.Delete(path, done) end

---@class FormaNSSecrets
Forma.Secrets = {}

---Resolve an operator vault binding to a non-readable endpoint-scoped credential token.
---Proposal · proposed · native pending · vault · 0.6.0 · server · server · secrets.read
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@return FormaSecretsGetResult
function Forma.Secrets.Get(name) end

---@class FormaNSHTTP
Forma.HTTP = {}

---POST a JSON value to a configured HTTPS endpoint. Return status and bounded response text even for HTTP errors.
---Proposal · proposed · native pending · http · 0.6.0 · server · server · http.request
---Runtime floors — server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param endpoint string endpoint
---@param body FormaPayload body
---@param done FormaHTTPRequestCallback One completion on the owning game thread unless the state stops
---@param secret? FormaSecretHandle Endpoint-scoped vault reference, omitted for public endpoints (default nil)
---@return FormaHTTPRequestResult
function Forma.HTTP.Request(endpoint, body, done, secret) end

---@class FormaNSJSON
Forma.JSON = {}

---Encode a transferable value as compact UTF-8 JSON with sorted object keys.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · json.encode
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param value FormaPayload value
---@return FormaJSONEncodeResult
function Forma.JSON.Encode(value) end

---Parse one JSON value with duplicate-key rejection and portable value limits.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · json.decode
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param text string text
---@return FormaJSONDecodeResult
function Forma.JSON.Decode(text) end

---@class FormaNSVehicles
Forma.Vehicles = {}

---Spawn an owned vehicle prefab with vacant indexed seats and engine off after clearance checks.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.create
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param pose FormaTransform World transform in metres and degrees
---@return FormaVehiclesCreateResult
function Forma.Vehicles.Create(asset, pose) end

---Read ordered seats, engine flag and scalar speed in metres per second.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@return FormaVehiclesGetStateResult
function Forma.Vehicles.GetState(vehicle) end

---Reserve and occupy a free one-based seat for a nearby unseated participant atomically.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, conflict, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param seat integer One-based seat index, with 1 reserved for the driver
---@param player FormaPlayerId Participant in the current instance
---@return FormaResult
function Forma.Vehicles.Enter(vehicle, seat, player) end

---Release the occupied seat only after locating a clear adjacent exit point.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, invalid_arguments, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaResult
function Forma.Vehicles.Exit(player) end

---Change propulsion availability on an owned vehicle without assigning a driver.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, not_owned, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param running boolean running
---@return FormaResult
function Forma.Vehicles.SetEngine(vehicle, running) end

---Replace lights, door set and approved paint on an owned vehicle. Reject invalid door indices as one transaction.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param controls FormaVehicleControls controls
---@return FormaResult
function Forma.Vehicles.Configure(vehicle, controls) end

---Discover a vehicle class, compatible control keys, drive type, seat and wheel counts before spawning.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@return FormaVehiclesGetSpecResult
function Forma.Vehicles.GetSpec(asset) end

---Read the latest published RPM, gear, normalized integrity and per-wheel contact samples for supported systems.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@return FormaVehiclesTelemetryResult
function Forma.Vehicles.Telemetry(vehicle) end

---Apply window indices, indicator state, bounded horn, siren and livery changes as one driver-authorized patch. Reject unsupported fields.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param patch FormaEquipmentPatch patch
---@return FormaResult
function Forma.Vehicles.SetEquipment(vehicle, patch) end

---Restore a normalized fraction of body or indexed wheel integrity capped at one. Costs belong to the caller.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param amount number amount
---@param wheel? integer wheel (default nil)
---@return FormaResult
function Forma.Vehicles.Repair(vehicle, amount, wheel) end

---Snapshot switchable equipment and class controls from the last published vehicle revision. Unsupported class records are absent.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@return FormaVehiclesGetSystemsResult
function Forma.Vehicles.GetSystems(vehicle) end

---Apply one compatible class patch to an authorized vehicle. Validate installed option keys and safety interlocks before committing any field.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param patch FormaVehicleSystemsPatch patch
---@return FormaResult
function Forma.Vehicles.SetSystems(vehicle, patch) end

---@class FormaNSWeapons
Forma.Weapons = {}

---Check entitlement and restore the retained ammo snapshot for a holstered item. Use authored initial ammo only on first equip.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, invalid_arguments, not_owned, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param weapon FormaAssetId weapon
---@return FormaResult
function Forma.Weapons.Equip(player, weapon) end

---Validate cooldown, aim cone and ammo before tracing a normalized direction from the authoritative muzzle. Emit authored damage on hit.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, invalid_arguments, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param direction FormaVector3 Normalized world-space direction
---@return FormaResult
function Forma.Weapons.Fire(player, direction) end

---Read the equipped game item and visible magazine, reserve, reload and selected mode state.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, client, server · local · weapons.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaWeaponsGetStateResult
function Forma.Weapons.GetState(entity) end

---Resolve compatible projectile, recoil and spread game assets plus attachment slots, mode and cosmetic skin before equipping the patch.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param options FormaWeaponOptions options
---@return FormaResult
function Forma.Weapons.Configure(entity, options) end

---Reserve available game ammo, fill at the authored cue and return the committed state. Interrupted precommit reload returns the reservation.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param done FormaWeaponsReloadCallback One completion on the owning game thread unless the state stops
---@return FormaWeaponsReloadResult
function Forma.Weapons.Reload(entity, done) end

---Set reserve units within the equipped asset capacity. Refuse changes during a pending reload.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param count integer count
---@return FormaResult
function Forma.Weapons.SetReserve(entity, count) end

---Holster an owned equipped weapon, stop firing and retain its inventory-independent ammo snapshot for the next equip of the same asset.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaResult
function Forma.Weapons.Unequip(entity) end

---Read audience-visible equipped asset, aiming state and remaining cooldown in simulation milliseconds. Omit weapon when empty.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, client, server · local · weapons.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaWeaponsGetCombatResult
function Forma.Weapons.GetCombat(entity) end

---@class FormaNSDamage
Forma.Damage = {}

---Observe validated damage amounts and native source attribution before gameplay health policy.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param callback FormaDamageCallback Non-yielding handler retained by this resource
---@return FormaDamageOnHitResult
function Forma.Damage.OnHit(callback) end

---Apply one finite nonnegative gameplay hit after modifiers. Derive source and hit region from trusted context. Never accept a supplied attacker ID.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.apply
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param request FormaDamageRequest request
---@return FormaDamageApplyResult
function Forma.Damage.Apply(entity, request) end

---Require health.control as well. Validate the hit and health plans together, subtract final accepted points once and publish one receipt. Skip Damage.OnHit on this path to avoid a second health debit.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.apply + health.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param request FormaDamageRequest request
---@return FormaDamageResolveResult
function Forma.Damage.Resolve(entity, request) end

---@class FormaNSAI
Forma.AI = {}

---Drive an owned NPC via navigation until within 0.25 metres. Cancellation halts steering.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, cancelled, invalid_arguments, invalid_handle, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
---@param npc FormaEntityHandle npc
---@param goal FormaVector3 goal
---@param done FormaAIMoveCallback One completion on the owning game thread unless the state stops
---@return FormaAIMoveResult
function Forma.AI.Move(npc, goal, done) end

---Replace the approved behaviour graph on an owned NPC after cancelling active movement.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param npc FormaEntityHandle npc
---@param behaviour FormaAssetId behaviour
---@return FormaResult
function Forma.AI.SetBehaviour(npc, behaviour) end

---Spawn one owned agent using a compatible navigation, crowd, perception and behaviour profile. Reject occupied starts.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param pose FormaTransform World transform in metres and degrees
---@param profile FormaAgentProfile profile
---@return FormaAISpawnResult
function Forma.AI.Spawn(asset, pose, profile) end

---Schedule one exclusive native follow, patrol, pursue or interaction order. Cancellation returns the agent to its previous behaviour.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
---@param agent FormaEntityHandle agent
---@param order FormaBehaviourOrder order
---@param done FormaAIOrderCallback One completion on the owning game thread unless the state stops
---@return FormaAIOrderResult
function Forma.AI.Order(agent, order, done) end

---Read up to 32 recent permitted stimuli ordered by strength then source ID. Exclude hidden actors.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param agent FormaEntityHandle agent
---@return FormaAIPerceptionResult
function Forma.AI.Perception(agent) end

---Lease a directional relationship between registered factions in this instance. Restore the base relationship at release.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param faction string faction
---@param other string other
---@param relation FormaRelation relation
---@return FormaAISetRelationResult
function Forma.AI.SetRelation(faction, other, relation) end

---Read current behaviour, faction, order and permitted target from an owned agent. Hide a lost target immediately.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param agent FormaEntityHandle agent
---@return FormaAIGetStateResult
function Forma.AI.GetState(agent) end

---Start a coordinated order for one to sixteen distinct owned agents in caller order. Reserve paths as a group and cancel remaining orders on first loss.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
---@param group FormaSquadOrder group
---@param done FormaAIOrderGroupCallback One completion on the owning game thread unless the state stops
---@return FormaAIOrderGroupResult
function Forma.AI.OrderGroup(group, done) end

---@class FormaNSAudio
Forma.Audio = {}

---Start a spatial one-shot at world position and expire the token at natural end.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param clip FormaAssetId clip
---@param position FormaVector3 World point in metres
---@return FormaAudioPlayResult
function Forma.Audio.Play(clip, position) end

---Set linear gain between zero and one on this playback.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param sound FormaSoundHandle sound
---@param gain number Linear volume from zero through one
---@return FormaResult
function Forma.Audio.SetVolume(sound, gain) end

---Stop playback immediately and release its voice.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param sound FormaSoundHandle sound
---@return FormaResult
function Forma.Audio.Stop(sound) end

---Start spatial audio with an approved mixer category, pitch and fade. Stop on owner teardown or through Audio.Stop.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param clip FormaAssetId clip
---@param position FormaVector3 World point in metres
---@param options FormaAudioOptions options
---@return FormaAudioPlayLoopResult
function Forma.Audio.PlayLoop(clip, position, options) end

---Start an approved non-spatial cue on a permitted gameplay bus using the local listener.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param clip FormaAssetId clip
---@param options FormaAudioOptions options
---@return FormaAudioPlayLocalResult
function Forma.Audio.PlayLocal(clip, options) end

---Track a visible socket with a spatial source. Stop when its target disappears.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param clip FormaAssetId clip
---@param entity FormaEntityHandle entity
---@param socket string socket
---@param options FormaAudioOptions options
---@return FormaAudioAttachResult
function Forma.Audio.Attach(clip, entity, socket, options) end

---Apply pause, pitch, gain envelope and optional spatial attenuation as one change. Reject attenuation on non-spatial voices.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param sound FormaSoundHandle sound
---@param patch FormaAudioPatch patch
---@return FormaResult
function Forma.Audio.Control(sound, patch) end

---Multiply owned gameplay bus gain by a factor in zero through one. Exclude voice and system buses.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — blocked, budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param category string category
---@param gain number Linear volume from zero through one
---@return FormaAudioSetGroupResult
function Forma.Audio.SetGroup(category, gain) end

---Snapshot current clip seconds, duration, pause, looping, pitch and pre-bus gain of an owned source.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param sound FormaSoundHandle sound
---@return FormaAudioGetStateResult
function Forma.Audio.GetState(sound) end

---Queue one to 32 approved local cues in order under one sound handle, with optional looping and bounded crossfade. Stop releases every queued pin.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param playlist FormaPlaylist playlist
---@return FormaAudioPlaylistResult
function Forma.Audio.Playlist(playlist) end

---Seek within the current seekable clip in seconds without changing the pause flag. Reject live or crossfading sources.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param sound FormaSoundHandle sound
---@param seconds number seconds
---@return FormaResult
function Forma.Audio.Seek(sound, seconds) end

---@class FormaNSEffects
Forma.Effects = {}

---Start a local approved particle effect until natural end or unsubscribe.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param effect FormaAssetId effect
---@param pose FormaTransform World transform in metres and degrees
---@return FormaEffectsPlayResult
function Forma.Effects.Play(effect, pose) end

---Attach local particles to a permitted socket until unsubscribe or stream exit.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param socket string socket
---@param effect FormaAssetId effect
---@return FormaEffectsAttachResult
function Forma.Effects.Attach(entity, socket, effect) end

---@class FormaNSMaterials
Forma.Materials = {}

---Override an exposed tint on this client until stream exit or cleanup. Reject hidden parameters.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param parameter string parameter
---@param color FormaColor color
---@return FormaResult
function Forma.Materials.SetColor(entity, parameter, color) end

---Pin an approved texture on a declared dynamic material parameter until release. Reject unexposed slots.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param slot string Exact named slot exposed by the asset
---@param parameter string parameter
---@param texture FormaAssetId texture
---@return FormaMaterialsSetTextureResult
function Forma.Materials.SetTexture(entity, slot, parameter, texture) end

---@class FormaNSTextures
Forma.Textures = {}

---Composite one to eight loaded approved equal-size images bottom to top using source-over into a transient texture.
---Proposal · proposed · native pending · composition · 0.8.0 · standalone, client · presentation · textures.create
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param layers FormaAssetId[] layers
---@return FormaTexturesComposeResult
function Forma.Textures.Compose(layers) end

---Drop one owned composition handle. Existing preview uses retain internal pins until disposal and render fence completion.
---Proposal · proposed · native pending · composition · 0.8.0 · standalone, client · presentation · textures.create
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param texture FormaTextureHandle texture
---@return FormaResult
function Forma.Textures.Release(texture) end

---@class FormaNSAttachments
Forma.Attachments = {}

---Snap owned child to an approved parent bone or socket. Reject cycles and cross-instance links.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · attachments.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param child FormaEntityHandle child
---@param parent FormaEntityHandle parent
---@param socket string socket
---@return FormaResult
function Forma.Attachments.Attach(child, parent, socket) end

---Unparent an owned child preserving world pose and zeroing relative velocity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · attachments.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param child FormaEntityHandle child
---@return FormaResult
function Forma.Attachments.Detach(child) end

---Return the visible parent ID, bone or socket and relative pose. Root entities report not_found.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaAttachmentsGetParentResult
function Forma.Attachments.GetParent(entity) end

---Attach a prop with an offset in socket space until release. Reject cycles and retain world pose on detach.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · attachments.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param child FormaEntityHandle child
---@param parent FormaEntityHandle parent
---@param socket string socket
---@param offset FormaTransform offset
---@return FormaAttachmentsBindResult
function Forma.Attachments.Bind(child, parent, socket, offset) end

---@class FormaNSNetwork
Forma.Network = {}

---Register one destination handler for a declared incoming route. Validate fields before invoking it with native context.
---Proposal · proposed · native pending · network · 0.7.0 · standalone, client, server · local · network.receive
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param topic string Allowlisted topic for this direction and message kind
---@param schema FormaSchema schema
---@param callback FormaMessageCallback Non-yielding handler retained by this resource
---@return FormaNetworkOnResult
function Forma.Network.On(topic, schema, callback) end

---Enqueue a one-way message to the current authority. Acceptance only confirms local queueing.
---Proposal · proposed · native pending · network · 0.7.0 · client · client · network.client
---Runtime floors — client 0.7.0
---Failures — budget_exceeded, disconnected, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.Network.Send(topic, payload) end

---Queue a validated message for one authenticated session in the caller's instance.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, disconnected, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.Network.SendTo(player, topic, payload) end

---Enqueue to a snapshot of all instance participants. Reject the whole batch if queue capacity is insufficient.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, disconnected, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.Network.Broadcast(topic, payload) end

---Send to the paired server resource. Deliver its validated handler result once or fail after five seconds.
---Proposal · proposed · native pending · network · 0.7.0 · client · client · network.client
---Runtime floors — client 0.7.0
---Failures — budget_exceeded, callback_error, cancelled, disconnected, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@param done FormaNetworkRequestCallback One completion on the owning game thread unless the state stops
---@return FormaNetworkRequestResult
function Forma.Network.Request(topic, payload, done) end

---@class FormaNSServer
Forma.Server = {}

---Read the public server descriptor and connected count without transport addresses.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.read
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaServerGetInfoResult
function Forma.Server.GetInfo() end

---Observe admitted joins and final disconnects in authority order with stable IDs.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.read
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param callback FormaConnectionCallback Non-yielding handler retained by this resource
---@return FormaServerOnConnectionResult
function Forma.Server.OnConnection(callback) end

---@class FormaNSSession
Forma.Session = {}

---Snapshot the current session identity, host mode and active flag.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · session.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaSessionGetResult
function Forma.Session.Get() end

---Observe activation and deactivation transitions after subscribing. Read initial status separately.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · session.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param callback FormaSessionCallback Non-yielding handler retained by this resource
---@return FormaSessionOnChangeResult
function Forma.Session.OnChange(callback) end

---Return up to 32 operator-listed compatible lobbies sorted by measured ping then public ID. Never expose endpoints or private lobbies.
---Proposal · proposed · native pending · admission · 0.11.0 · client · client · session.search
---Runtime floors — client 0.11.0
---Failures — budget_exceeded, cancelled, disconnected, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param query FormaLobbyQuery query
---@param done FormaSessionSearchCallback One completion on the owning game thread unless the state stops
---@return FormaSessionSearchResult
function Forma.Session.Search(query, done) end

---Request a user-confirmed host-managed join by listed ID. Revalidate compatibility, admission and capacity before leaving the lobby. Exclude live character transfers.
---Proposal · proposed · native pending · admission · 0.11.0 · client · client · session.join
---Runtime floors — client 0.11.0
---Failures — blocked, budget_exceeded, cancelled, conflict, disconnected, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param lobby string lobby
---@param done FormaSessionJoinCallback One completion on the owning game thread unless the state stops
---@return FormaSessionJoinResult
function Forma.Session.Join(lobby, done) end

---Ask the native menu to confirm leaving the active session and return to the local lobby. Denial keeps the peer connected.
---Proposal · proposed · native pending · network · 0.7.0 · client · client · session.join
---Runtime floors — client 0.7.0
---Failures — blocked, budget_exceeded, cancelled, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param done FormaSessionLeaveCallback One completion on the owning game thread unless the state stops
---@return FormaSessionLeaveResult
function Forma.Session.Leave(done) end

---@class FormaNSReplication
Forma.Replication = {}

---Replace visibility allowlist for an owned entity. An empty list hides it from every remote peer.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · replication.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param players FormaPlayerId[] players
---@return FormaResult
function Forma.Replication.SetVisible(entity, players) end

---Read the visible simulation owner and control lease epoch. The snapshot grants no command privileges.
---Proposal · proposed · native pending · network · 0.7.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaReplicationGetAuthorityResult
function Forma.Replication.GetAuthority(entity) end

---List current eligible peers for an owned entity after instance, interest and visibility filtering, with audience revision.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · replication.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaReplicationGetAudienceResult
function Forma.Replication.GetAudience(entity) end

---@class FormaNSState
Forma.State = {}

---Publish a resource key to its instance replicas with increasing server revision. Values are public to those peers.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write
---Runtime floors — standalone 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@param value FormaPayload value
---@return FormaResult
function Forma.State.Set(key, value) end

---Receive the current value next tick if present then newer snapshots. Intermediate changes may coalesce.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@param callback FormaStateCallback Non-yielding handler retained by this resource
---@return FormaStateSubscribeResult
function Forma.State.Subscribe(key, callback) end

---Read the latest visible replicated value with its revision. Reject absent or withdrawn keys.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, missing_key, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@return FormaStateGetResult
function Forma.State.Get(key) end

---Compare revision and publish a tombstone at the next revision. Retain the revision fence until the instance ends.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write
---Runtime floors — standalone 0.7.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_payload, missing_key, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@param revision integer revision
---@return FormaResult
function Forma.State.Delete(key, revision) end

---@class FormaNSInstances
Forma.Instances = {}

---Allocate an isolated simulation of a preloaded map with no initial members.
---Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.create
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param map FormaMapId map
---@return FormaInstancesCreateResult
function Forma.Instances.Create(map) end

---Move an admitted player to a free default spawn and reset old replication visibility atomically.
---Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control
---Runtime floors — server 0.7.0
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param instance FormaInstanceHandle instance
---@return FormaResult
function Forma.Instances.Move(player, instance) end

---Read the owned isolated instance, authorized occupants and capacity before admitting players.
---Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param instance FormaInstanceHandle instance
---@return FormaInstancesGetResult
function Forma.Instances.Get(instance) end

---Retire an empty owned instance after pending movement drains. Reject occupied instances and invalidate its handle on success.
---Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param instance FormaInstanceHandle instance
---@return FormaResult
function Forma.Instances.Destroy(instance) end

---@class FormaNSPlayer
Forma.Player = {}

---Resolve the primary local participant after login. The token expires at disconnect.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · player.read
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@return FormaPlayerGetLocalResult
function Forma.Player.GetLocal() end

---Snapshot identity and current pawn pose. Fail while the pawn is absent.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@return FormaPlayerGetInfoResult
function Forma.Player.GetInfo(player) end

---Move the authoritative pawn only to a loaded collision-free pose in this instance. Clear velocity.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · player.control
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param target FormaTransform target
---@return FormaResult
function Forma.Player.RequestTeleport(player, target) end

---Resolve the currently possessed entity without assuming a humanoid rig. Fail in menus or during unpossession.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · player.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@return FormaPlayerGetPawnResult
function Forma.Player.GetPawn(player) end

---Transfer control at a simulation boundary after checking driver lease, controller compatibility and vacant possession. Release the former pawn atomically.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param pawn FormaEntityHandle pawn
---@param controller FormaAssetId controller
---@param done FormaPlayerPossessCallback One completion on the owning game thread unless the state stops
---@return FormaPlayerPossessResult
function Forma.Player.Possess(player, pawn, controller, done) end

---Grant an audience-checked spectator view without control. Revoke immediately on loss of visibility.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param target FormaEntityId target
---@return FormaPlayerSpectateResult
function Forma.Player.Spectate(player, target) end

---Compare control epoch and release possession into the safe spectator lobby without destroying the pawn. Reject unsafe dismounts.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param epoch integer epoch
---@return FormaResult
function Forma.Player.Unpossess(player, epoch) end

---Resolve a visible authenticated participant token to its opaque player ID before selection and while unpossessed. No pawn or profile lookup is required.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@return FormaPlayerGetIdResult
function Forma.Player.GetId(player) end

---@class FormaNSPlayers
Forma.Players = {}

---List connected IDs in join order for this instance. Exclude queued connections.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · player.read
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaPlayersListResult
function Forma.Players.List() end

---Resolve an online visible participant within this instance. Clients see only replicated peers.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param id FormaPlayerId id
---@return FormaPlayersFindResult
function Forma.Players.Find(id) end

---@class FormaNSCharacter
Forma.Character = {}

---Verify roster ownership and load saved character. Commit by replacing the pawn atomically and return CharacterInfo.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · character.control
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param id FormaCharacterId id
---@param done FormaCharacterSelectCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterSelectResult
function Forma.Character.Select(player, id, done) end

---Copy the selected public appearance and clothing. Exclude private account fields.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · character.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@return FormaCharacterGetResult
function Forma.Character.Get(player) end

---Possess a fresh pawn for the selected character at the first clear named spawn. Preserve the old pawn if preparation fails.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · character.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param spawn string spawn
---@param done FormaCharacterRespawnCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterRespawnResult
function Forma.Character.Respawn(player, spawn, done) end

---Reserve an owner-scoped character ID and persist a validated initial look with revision one. Selection remains separate.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.control
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param draft FormaAvatarDraft draft
---@param done FormaCharacterCreateCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterCreateResult
function Forma.Character.Create(player, draft, done) end

---List the authenticated owner’s saved profiles in ID order without previews. A roster is limited to 32 live characters.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.read
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param done FormaCharacterListCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterListResult
function Forma.Character.List(player, done) end

---Commit name and optional outfit using the expected revision and current validated look. A conflict preserves both snapshots.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.control
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param change FormaAvatarSave change
---@param done FormaCharacterSaveCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterSaveResult
function Forma.Character.Save(player, change, done) end

---Read an owned saved appearance by stable roster ID without selecting the character or altering possession.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.read
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param id FormaCharacterId id
---@param done FormaCharacterGetSavedCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterGetSavedResult
function Forma.Character.GetSaved(player, id, done) end

---Tombstone an inactive owned character after trusted host confirmation bound to player, ID and revision. Reject selected or transferring characters.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.control
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, conflict, invalid_arguments, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param id FormaCharacterId id
---@param revision integer revision
---@param done FormaCharacterDeleteCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterDeleteResult
function Forma.Character.Delete(player, id, revision, done) end

---@class FormaNSAppearance
Forma.Appearance = {}

---Return allowed slider names with inclusive min and max plus supported slots for this body.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · appearance.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param body FormaAssetId body
---@return FormaAppearanceGetSchemaResult
function Forma.Appearance.GetSchema(body) end

---Patch named sliders together after validating all ranges. Replicate only committed appearance.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · appearance.edit
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param values table<string,number> values
---@return FormaResult
function Forma.Appearance.Set(player, values) end

---Return the cooked rig, compatible hair, skin, eyes, wearable layers and fallback IDs for a body.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · appearance.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param body FormaAssetId body
---@return FormaAppearanceGetProfileResult
function Forma.Appearance.GetProfile(body) end

---Resolve all supplied catalog IDs and approved sliders before swapping the look. Replicate one revision or leave the previous look intact.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · appearance.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param patch FormaLookPatch patch
---@param done FormaAppearanceApplyCallback One completion on the owning game thread unless the state stops
---@return FormaAppearanceApplyResult
function Forma.Appearance.Apply(player, patch, done) end

---Page authorized cooked body profiles by asset ID, including their supported wearables and templates.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · appearance.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param limit integer limit
---@param cursor? string cursor (default nil)
---@return FormaAppearanceListBodiesResult
function Forma.Appearance.ListBodies(limit, cursor) end

---@class FormaNSClothing
Forma.Clothing = {}

---Check skeleton, rig and slot tags against cooked metadata. Ownership is checked on equip.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · clothing.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param body FormaAssetId body
---@param slot string Exact named slot exposed by the asset
---@param wearable FormaAssetId wearable
---@return FormaClothingIsCompatibleResult
function Forma.Clothing.IsCompatible(body, slot, wearable) end

---Replace the default layer of one slot after entitlement and compatibility checks. Preserve compatible additional layers.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param slot string Exact named slot exposed by the asset
---@param wearable FormaAssetId wearable
---@return FormaResult
function Forma.Clothing.Equip(player, slot, wearable) end

---Resolve a versioned template and approved decal stack. Return a canonical portable copy, with no ownership or entitlement implied.
---Proposal · proposed · native pending · composition · 0.8.0 · standalone, client, server · local · clothing.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param body FormaAssetId body
---@param design FormaDesign design
---@return FormaClothingValidateDesignResult
function Forma.Clothing.ValidateDesign(body, design) end

---Revalidate template revision, layer limits and entitlement at commit. Replicate canonical parameters, never raw textures.
---Proposal · proposed · native pending · composition · 0.8.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param design FormaDesign design
---@return FormaResult
function Forma.Clothing.ApplyDesign(player, design) end

---Remove one wearable layer and validate required coverage and underlying compatibility before publishing.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param slot string Exact named slot exposed by the asset
---@param layer integer layer
---@return FormaResult
function Forma.Clothing.Unequip(player, slot, layer) end

---Replace a declared wearable layer on the active body. Check entitlement, occlusion masks and required underlayers before publishing one outfit revision.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param slot string Exact named slot exposed by the asset
---@param layer integer layer
---@param item FormaAssetId item
---@return FormaResult
function Forma.Clothing.SetLayer(player, slot, layer, item) end

---Return the visible committed outfit with body, ordered layers, design recipes and appearance revision.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · clothing.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaClothingGetOutfitResult
function Forma.Clothing.GetOutfit(player) end

---Read the exact active template revision, allowed images, compatible bodies, slot and decal limit.
---Proposal · proposed · native pending · composition · 0.8.0 · standalone, client, server · local · clothing.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param template FormaAssetId template
---@return FormaClothingGetTemplateResult
function Forma.Clothing.GetTemplate(template) end

---Validate and persist one private named preset under its expected preset revision. Zero creates and does not equip.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param change FormaOutfitChange change
---@param done FormaClothingSaveOutfitCallback One completion on the owning game thread unless the state stops
---@return FormaClothingSaveOutfitResult
function Forma.Clothing.SaveOutfit(player, change, done) end

---List the owner’s saved outfits by exact name, including unavailable recipes for repair. Maximum 32 presets.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · character.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param done FormaClothingListOutfitsCallback One completion on the owning game thread unless the state stops
---@return FormaClothingListOutfitsResult
function Forma.Clothing.ListOutfits(player, done) end

---Compare active appearance revision then revalidate body, all layers, designs and entitlements. Commit one new outfit revision or preserve the whole previous look.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, not_owned, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param outfit FormaOutfit outfit
---@param done FormaClothingApplyOutfitCallback One completion on the owning game thread unless the state stops
---@return FormaClothingApplyOutfitResult
function Forma.Clothing.ApplyOutfit(player, outfit, done) end

---Delete exactly one private preset by revision. Leave active and saved character appearances intact.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, not_found, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param name string name
---@param revision integer revision
---@param done FormaClothingDeleteOutfitCallback One completion on the owning game thread unless the state stops
---@return FormaClothingDeleteOutfitResult
function Forma.Clothing.DeleteOutfit(player, name, revision, done) end

---@class FormaNSAnimation
Forma.Animation = {}

---Play one compatible cosmetic clip without root motion. Restore prior pose on completion or cancellation.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, cancelled, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param clip FormaAssetId clip
---@param done FormaAnimationPlayCallback One completion on the owning game thread unless the state stops
---@return FormaAnimationPlayResult
function Forma.Animation.Play(player, clip, done) end

---Play a compatible cosmetic montage on an approved layer. Report authored cues once per crossing and blend out on cancellation. Ignore root motion.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param asset FormaAssetId asset
---@param options FormaMotionOptions options
---@param cue FormaCueCallback cue
---@param done FormaAnimationPlayMontageCallback One completion on the owning game thread unless the state stops
---@return FormaAnimationPlayMontageResult
function Forma.Animation.PlayMontage(player, asset, options, cue, done) end

---Atomically adjust an owned motion task. Reject conflicting section and absolute seek, missing sections and authoritative root motion changes.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param task FormaTaskHandle Outstanding operation owned by the caller
---@param patch FormaPlaybackPatch patch
---@return FormaAnimationControlResult
function Forma.Animation.Control(task, patch) end

---Read current section-local playback in seconds, duration and layer on a live animation task.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param task FormaTaskHandle Outstanding operation owned by the caller
---@return FormaAnimationGetStateResult
function Forma.Animation.GetState(task) end

---Apply a cooked pose layer compatible with the skeleton. Do not replace the animation graph.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param profile FormaAssetId profile
---@return FormaAnimationSetPoseResult
function Forma.Animation.SetPose(entity, profile) end

---Play a cosmetic animation on an exposed skeletal component of a visible entity with no motion authority. Stream loss cancels playback.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param clip FormaAssetId clip
---@param options FormaMotionOptions options
---@param done FormaAnimationPlayOnCallback One completion on the owning game thread unless the state stops
---@return FormaAnimationPlayOnResult
function Forma.Animation.PlayOn(entity, clip, options, done) end

---Discover cooked duration, rig, permitted layers, sections, ordered cues and motion policy for one visible animation.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param clip FormaAssetId clip
---@return FormaAnimationGetClipResult
function Forma.Animation.GetClip(clip) end

---List this resource’s active cosmetic tracks by layer with current task handles and blend state. Exclude private locomotion tracks.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaAnimationListResult
function Forma.Animation.List(entity) end

---@class FormaNSMovement
Forma.Movement = {}

---Set the authoritative movement constraint. Locked suppresses locomotion until changed or released.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param mode FormaMovementMode mode
---@return FormaResult
function Forma.Movement.SetMode(player, mode) end

---Acquire one authoritative speed multiplier from 0.1 to 2 until unsubscribe or pawn loss. Lock takes precedence.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param speedScale number speed scale
---@return FormaMovementModifyResult
function Forma.Movement.Modify(player, speedScale) end

---Copy effective movement tuning and registered mode from a compatible controller.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · movement.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param pawn FormaEntityHandle pawn
---@return FormaMovementGetProfileResult
function Forma.Movement.GetProfile(pawn) end

---Install exclusive validated locomotion tuning at the next prediction boundary. Unsupported modes cannot fall through to walking.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param pawn FormaEntityHandle pawn
---@param profile FormaMotionProfile profile
---@return FormaMovementApplyProfileResult
function Forma.Movement.ApplyProfile(pawn, profile) end

---Set a finite metres-per-second target inside the active movement envelope. Native collision and reconciliation remain active.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param pawn FormaEntityHandle pawn
---@param velocity FormaVector3 velocity
---@return FormaResult
function Forma.Movement.SetVelocity(pawn, velocity) end

---Snapshot effective mode, supported transitions, velocity and authoritative prediction epoch from a visible pawn.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · movement.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param pawn FormaEntityHandle pawn
---@return FormaMovementGetStateResult
function Forma.Movement.GetState(pawn) end

---Start one authored climb, mantle, slide or vault after reach and sweep checks. Recheck landing and return reconciled motion on completion.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
---@param pawn FormaEntityHandle pawn
---@param request FormaTraversal request
---@param done FormaMovementTraverseCallback One completion on the owning game thread unless the state stops
---@return FormaMovementTraverseResult
function Forma.Movement.Traverse(pawn, request, done) end

---@class FormaNSHealth
Forma.Health = {}

---Read latest replicated health in points from zero to one hundred.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · health.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@return FormaHealthGetResult
function Forma.Health.Get(player) end

---Replace health within inclusive bounds. Zero alone does not trigger respawn.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · health.control
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param points number points
---@return FormaResult
function Forma.Health.Set(player, points) end

---Read normalized life phase and numeric limits for a registered vitality component.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · health.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaHealthGetStateResult
function Forma.Health.GetState(entity) end

---Restore positive health up to maximum and lift downed state. Death requires the selected respawn policy.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param amount number amount
---@return FormaResult
function Forma.Health.Recover(entity, amount) end

---Atomically apply a signed component-unit delta, clamp to limits and emit one changed event on actual change. Dead actors cannot be revived this way.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param delta number delta
---@return FormaResult
function Forma.Health.Change(entity, delta) end

---@class FormaNSInput
Forma.Input = {}

---Register a resource action with keyboard and controller defaults. Respect user overrides and focus.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@param defaults FormaAction defaults
---@param callback FormaInputCallback Non-yielding handler retained by this resource
---@return FormaInputRegisterResult
function Forma.Input.Register(name, defaults, callback) end

---Save both device mappings for this local profile after checking reserved shortcuts.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@param binding FormaAction binding
---@return FormaResult
function Forma.Input.Rebind(name, binding) end

---Push an exclusive context of owned action names below system UI. Pop on unsubscribe or shutdown and synthesize releases.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param actions string[] actions
---@return FormaInputPushContextResult
function Forma.Input.PushContext(actions) end

---Read an owned action after remapping, including context suppression and the last normalized sample.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param action string action
---@return FormaInputGetResult
function Forma.Input.Get(action) end

---@class FormaNSCamera
Forma.Camera = {}

---Allocate an inactive view with horizontal field of view strictly between 1 and 179 degrees. Enforce the same user comfort limits as SetFov.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — blocked, budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param pose FormaTransform World transform in metres and degrees
---@param fov number Horizontal viewing angle in degrees, strictly between 1 and 179
---@return FormaCameraCreateResult
function Forma.Camera.Create(pose, fov) end

---Push the view above the gameplay camera and interpolate from the current pose over the duration.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — blocked, budget_exceeded, callback_error, conflict, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param durationMs integer Duration in integer milliseconds
---@return FormaResult
function Forma.Camera.Blend(camera, durationMs) end

---Pop the owned active view and reveal the most recent surviving view. Keep the camera available for another blend.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@return FormaResult
function Forma.Camera.Restore(camera) end

---Track a visible pawn using first or third person authored offsets. Release tracking on pawn loss and restore the view.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param player FormaPlayerHandle Participant in the current instance
---@param mode string mode
---@return FormaResult
function Forma.Camera.Follow(camera, player, mode) end

---Track a visible socket in local space until detached. Reject simultaneous follow controllers.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param entity FormaEntityHandle entity
---@param socket string socket
---@param offset FormaTransform offset
---@return FormaCameraAttachResult
function Forma.Camera.Attach(camera, entity, socket, offset) end

---Set horizontal field of view strictly between 1 and 179 degrees within the player comfort envelope.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param degrees number degrees
---@return FormaResult
function Forma.Camera.SetFov(camera, degrees) end

---Layer a cooked post-process preset with normalized weight under accessibility limits.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param effect FormaAssetId effect
---@param weight number weight
---@return FormaCameraEffectResult
function Forma.Camera.Effect(camera, effect, weight) end

---Cancel camera tracks and restore the preceding live view before freeing the owned camera.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@return FormaResult
function Forma.Camera.Destroy(camera) end

---Copy the evaluated world pose, FOV, active flag and permitted tracked entity after the latest camera update.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@return FormaCameraGetStateResult
function Forma.Camera.GetState(camera) end

---@class FormaNSVoice
Forma.Voice = {}

---Set an instance distance cap from zero to 100 metres. Zero disables proximity transmission.
---Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param metres number metres
---@return FormaResult
function Forma.Voice.SetProximity(metres) end

---Move the participant to one authorized instance channel. Preserve mute, block and consent settings.
---Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, disconnected, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param channel string channel
---@return FormaResult
function Forma.Voice.SetChannel(player, channel) end

---Return consent-filtered activity for one audible peer in a shared channel without exposing samples.
---Proposal · proposed · native pending · voice · 0.11.0 · standalone, client · presentation · voice.activity
---Runtime floors — standalone 0.11.0, client 0.11.0
---Failures — blocked, budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaVoiceActivityResult
function Forma.Voice.Activity(player) end

---Apply an approved local receive filter to an opted-in channel after mute checks. Never expose raw audio.
---Proposal · proposed · native pending · voice · 0.11.0 · standalone, client · presentation · voice.effects
---Runtime floors — standalone 0.11.0, client 0.11.0
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param channel string channel
---@param preset FormaAssetId preset
---@return FormaVoiceEffectResult
function Forma.Voice.Effect(channel, preset) end

---@class FormaNSIdentity
Forma.Identity = {}

---Resolve a connected participant to a publisher-scoped opaque account ID without personal profile data.
---Proposal · proposed · native pending · identity · 0.11.0 · server · server · identity.read
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaIdentityResolveResult
function Forma.Identity.Resolve(player) end

---@class FormaNSConnections
Forma.Connections = {}

---Ask destination policy for a whitelist decision. Return boolean and fail closed when unavailable.
---Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param destination FormaDestination Registered travel alias
---@param done FormaConnectionsIsAllowedCallback One completion on the owning game thread unless the state stops
---@return FormaConnectionsIsAllowedResult
function Forma.Connections.IsAllowed(player, destination, done) end

---Poll or create an admission ticket for this session and destination. Queued tickets include a positive position, approvals a single-use token and denials neither.
---Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param destination FormaDestination Registered travel alias
---@param done FormaConnectionsRequestCallback One completion on the owning game thread unless the state stops
---@return FormaConnectionsRequestResult
function Forma.Connections.Request(player, destination, done) end

---Resolve a pending inbound admission once subject to mandatory host policy and capacity.
---Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param request string request
---@param allow boolean allow
---@return FormaResult
function Forma.Connections.Decide(request, allow) end

---Deliver an authenticated inbound admission request with requestId, candidate sender and destination payload. Use Decide before deadline.
---Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param callback FormaMessageCallback Non-yielding handler retained by this resource
---@return FormaConnectionsOnRequestResult
function Forma.Connections.OnRequest(callback) end

---@class FormaNSTravel
Forma.Travel = {}

---Redeem a bound ticket and transfer the active character to a destination semantic anchor. Release source authority only on durable commit.
---Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer
---Runtime floors — server 0.11.0
---Failures — blocked, budget_exceeded, cancelled, conflict, disconnected, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param character FormaCharacterId Selected character ID bound to the authenticated participant
---@param token string Unexpired one-use admission token, never disclose to clients
---@param arrival string Required semantic anchor in the destination map
---@param done FormaTravelTransferCallback One completion on the owning game thread unless the state stops
---@return FormaTravelTransferResult
function Forma.Travel.Transfer(player, character, token, arrival, done) end

---Resolve a registry destination into a public map and compatibility revision. Keep endpoints and admission secrets server-side.
---Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer
---Runtime floors — server 0.11.0
---Failures — blocked, budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param destination FormaDestination Registered travel alias
---@param done FormaTravelResolveCallback One completion on the owning game thread unless the state stops
---@return FormaTravelResolveResult
function Forma.Travel.Resolve(destination, done) end

---@class FormaNSNotifications
Forma.Notifications = {}

---Queue a plain text toast for the requested duration without taking focus.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · notifications.show
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param message string message
---@param durationMs integer Duration in integer milliseconds
---@return FormaResult
function Forma.Notifications.Show(message, durationMs) end

---@class FormaNSUI
Forma.UI = {}

---Ask a modal yes or no question. Deliver a boolean choice or cancelled on dismissal.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param question string question
---@param done FormaUIConfirmCallback One completion on the owning game thread unless the state stops
---@return FormaUIConfirmResult
function Forma.UI.Confirm(question, done) end

---Display ordered labels. Return the one-based selected index or cancelled on dismissal.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param title string title
---@param choices string[] Ordered nonempty list of plain text labels
---@param done FormaUISelectCallback One completion on the owning game thread unless the state stops
---@return FormaUISelectResult
function Forma.UI.Select(title, choices, done) end

---Create a non-modal bar with initial fraction in [0,1].
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param label string label
---@param fraction number Progress from zero through one
---@return FormaUIProgressResult
function Forma.UI.Progress(label, fraction) end

---Replace the fraction on an owned progress bar without dismissing it.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param fraction number Progress from zero through one
---@return FormaResult
function Forma.UI.Update(view, fraction) end

---Dispose an owned layout, bar, preview or web surface. Release focus, child handlers and listeners.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@return FormaResult
function Forma.UI.Destroy(view) end

---Push a focus context for an owned ready view. Pop to the nearest live predecessor when hidden or released.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.focus
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param capturePointer boolean capture pointer
---@return FormaUIFocusResult
function Forma.UI.Focus(view, capturePointer) end

---Mount a closed native widget tree and dispatch user changes by element ID until destroyed. Reserve the whole view before showing it.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param layout FormaLayout layout
---@param callback FormaWidgetCallback Non-yielding handler retained by this resource
---@return FormaUICreateResult
function Forma.UI.Create(layout, callback) end

---Apply an ordered set of distinct widget edits as one redraw. No user callback is emitted for a scripted edit.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param changes FormaWidgetChange[] changes
---@return FormaResult
function Forma.UI.Patch(view, changes) end

---Read logical size, visibility, readiness and topmost focus of one owned surface, including a browser or preview. Require ui.create even for browser and preview surfaces.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@return FormaUIGetStateResult
function Forma.UI.GetState(view) end

---Get a private generation-scoped surface ID for matching ready, focus and closed events. IDs convey no view authority. Require ui.create even for browser and preview surfaces.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@return FormaUIIdentifyResult
function Forma.UI.Identify(view) end

---@class FormaNSHUD
Forma.HUD = {}

---Request visibility of the local gameplay overlay. System safety indicators remain visible.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param visible boolean visible
---@return FormaResult
function Forma.HUD.SetVisible(visible) end

---@class FormaNSCursor
Forma.Cursor = {}

---Set pointer visibility while this resource owns modal focus. Restore on blur.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · cursor.control
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param visible boolean visible
---@return FormaResult
function Forma.Cursor.SetVisible(visible) end

---@class FormaNSScreen
Forma.Screen = {}

---Return drawable viewport width and height in physical pixels.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaScreenGetSizeResult
function Forma.Screen.GetSize() end

---Project a world point into top-left pixel coordinates. Ignore pixel when outside the frustum.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param position FormaVector3 World point in metres
---@return FormaScreenProjectResult
function Forma.Screen.Project(position) end

---Read physical viewport size and positive device scale together. Divide by scale for logical layout units.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaScreenGetMetricsResult
function Forma.Screen.GetMetrics() end

---@class FormaNSWebUI
Forma.WebUI = {}

---Load a declared local HTML entry into a hidden isolated surface. Queue messages until ready.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param path string path
---@return FormaWebUICreateResult
function Forma.WebUI.Create(path) end

---Show the surface and optionally acquire exclusive gameplay input focus atomically.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param focus boolean focus
---@return FormaResult
function Forma.WebUI.Open(view, focus) end

---Hide without losing document state. Return focus and cancel pending requests.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@return FormaResult
function Forma.WebUI.Close(view) end

---Post one copied event to this view's listeners in FIFO order.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.WebUI.Send(view, topic, payload) end

---Bind one handler per inbound topic for posts or requests. Only requests receive the returned result.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param topic string Allowlisted topic for this direction and message kind
---@param callback FormaUICallback Non-yielding handler retained by this resource
---@return FormaWebUIOnResult
function Forma.WebUI.On(view, topic, callback) end

---Ask the page handler for one result with a five second deadline.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, callback_error, cancelled, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@param done FormaWebUIRequestCallback One completion on the owning game thread unless the state stops
---@return FormaWebUIRequestResult
function Forma.WebUI.Request(view, topic, payload, done) end

---Queue one ready callback for the current navigation even if already loaded. Destroy invalidates it.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param callback FormaLifecycleCallback Non-yielding handler retained by this resource
---@return FormaWebUIOnReadyResult
function Forma.WebUI.OnReady(view, callback) end

---Map a ready owned browser to one approved mesh slot with optional native hit testing. Clear focus on stream loss.
---Proposal · proposed · native pending · webui · 0.8.0 · standalone, client · presentation · webui.mount
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param surface FormaDisplaySurface surface
---@return FormaWebUIMountResult
function Forma.WebUI.Mount(view, surface) end

---@class FormaNSPreviews
Forma.Previews = {}

---Render a prop or mannequin in an isolated viewport. Supplying matching appearance previews a character copy.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · previews.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param subject FormaAssetId subject
---@param appearance? FormaCharacterInfo appearance (default nil)
---@return FormaPreviewsCreateResult
function Forma.Previews.Create(subject, appearance) end

---Apply a composed texture to one visible material slot of this preview only.
---Proposal · proposed · native pending · composition · 0.8.0 · standalone, client · presentation · previews.create
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param slot string Exact named slot exposed by the asset
---@param texture FormaTextureHandle texture
---@return FormaResult
function Forma.Previews.Apply(view, slot, texture) end

---Validate against preview rig and render the portable design in isolation. Reject mismatched revisions without changing the previous display.
---Proposal · proposed · native pending · composition · 0.8.0 · standalone, client · presentation · previews.create
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param design FormaDesign design
---@return FormaResult
function Forma.Previews.ShowDesign(view, design) end

---@class FormaNSWorld
Forma.World = {}

---Snapshot map ID, load epoch, solar hours and active weather preset for this instance.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · world.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaWorldGetInfoResult
function Forma.World.GetInfo() end

---Preflight the selected experience map, catalog and semantic spawn before switching the instance epoch. Keep the old world on preflight failure.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · world.transition
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
---@param map FormaMapId map
---@param spawn string spawn
---@param done FormaWorldTransitionCallback One completion on the owning game thread unless the state stops
---@return FormaWorldTransitionResult
function Forma.World.Transition(map, spawn, done) end

---Lease a finite instance gravity vector in metres per second squared and update prediction settings in one tick.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param gravity FormaVector3 gravity
---@return FormaWorldSetGravityResult
function Forma.World.SetGravity(gravity) end

---Set the starting hour in [0,24) and simulated seconds per day. Zero freezes daylight only.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param clock FormaWorldClock clock
---@return FormaWorldSetClockResult
function Forma.World.SetClock(clock) end

---Return the interpolated clock, weather, lighting and gravity with a revision for the current world.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · world.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaWorldGetClimateResult
function Forma.World.GetClimate() end

---@class FormaNSMaps
Forma.Maps = {}

---Read title, tags and revision from an installed map catalog entry.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · maps.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param map FormaMapId map
---@return FormaMapsGetInfoResult
function Forma.Maps.GetInfo(map) end

---Return all matching loaded anchors ordered by stable anchor ID. No matches yields an empty array.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · maps.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param semantic string Exact case-sensitive map tag, independent of private engine paths
---@return FormaMapsFindResult
function Forma.Maps.Find(semantic) end

---Return unsatisfied semantic requirements in input order from catalog metadata including unloaded cells. Empty means compatible.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · maps.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param map FormaMapId map
---@param requirements FormaMapRequirement[] requirements
---@return FormaMapsCheckResult
function Forma.Maps.Check(map, requirements) end

---List compatible installed maps visible to the experience by ID without activating them.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · maps.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param limit integer limit
---@param cursor? string cursor (default nil)
---@return FormaMapsListResult
function Forma.Maps.List(limit, cursor) end

---@class FormaNSEntities
Forma.Entities = {}

---Spawn an approved loaded prefab at a clear pose. Assign ownership to the caller and allocate a replicated ID.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param pose FormaTransform World transform in metres and degrees
---@return FormaEntitiesCreateResult
function Forma.Entities.Create(asset, pose) end

---Resolve a visible ID for this map epoch. Streaming back in requires a fresh lookup.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param id FormaEntityId id
---@return FormaEntitiesFindResult
function Forma.Entities.Find(id) end

---Read owner package, asset and current world transform in one snapshot.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaEntitiesGetInfoResult
function Forma.Entities.GetInfo(entity) end

---Move an owned root with collision sweep. Keep the original pose if blocked.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, not_owned, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param pose FormaTransform World transform in metres and degrees
---@return FormaResult
function Forma.Entities.SetTransform(entity, pose) end

---Remove an owned entity and detach children preserving world pose. Invalidate tokens immediately.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.destroy
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, not_owned, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaResult
function Forma.Entities.Destroy(entity) end

---Create a local noncolliding decoration. Never replicate or allow gameplay actions against it. Destroy on stream exit or stop.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · entities.local
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param pose FormaTransform World transform in metres and degrees
---@return FormaEntitiesCreateLocalResult
function Forma.Entities.CreateLocal(asset, pose) end

---Remove only a local decoration owned by this resource. Reject authoritative entities.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · entities.local
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaResult
function Forma.Entities.ReleaseLocal(entity) end

---Search loaded visible entity origins within 1 to 100 metres. Return nearest first then ID with a limit of 1 to 128.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param center FormaVector3 center
---@param radius number Search radius in metres, inclusive range 1 through 100
---@param limit integer limit
---@return FormaEntitiesQueryResult
function Forma.Entities.Query(center, radius, limit) end

---Atomically replace visibility, collision and public portable metadata of an owned prop. Reject overlap when enabling collision.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param patch FormaEntityPatch patch
---@return FormaResult
function Forma.Entities.Configure(entity, patch) end

---Lease transform input for 1–10000 ms subject to the owner allowlist. Ownership and deletion rights remain with the creator.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · entities.control
---Runtime floors — standalone 0.7.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param durationMs integer Duration in integer milliseconds
---@return FormaEntitiesRequestControlResult
function Forma.Entities.RequestControl(entity, durationMs) end

---Look up an active owned persistent instance within the current save and map. Never spawn or cross save boundaries.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · entities.read
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param persistentId string persistent id
---@return FormaEntitiesResolvePersistentResult
function Forma.Entities.ResolvePersistent(persistentId) end

---Bind one spawn to a unique owner and save scoped key. Return persistentId through GetInfo. Reload requires explicit rehydration by the owner.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · entities.create
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param pose FormaTransform World transform in metres and degrees
---@param key string key
---@return FormaEntitiesCreatePersistentResult
function Forma.Entities.CreatePersistent(asset, pose, key) end

---Return false for hidden, removed or nonresident IDs using the same visibility rules as Find. Never load a cell.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id FormaEntityId id
---@return FormaEntitiesExistsResult
function Forma.Entities.Exists(id) end

---Copy the pose and visibility of an owned local visual without allocating a replicated ID.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · entities.local
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaEntitiesGetLocalResult
function Forma.Entities.GetLocal(entity) end

---Move or hide an owned local visual within the loaded world. Preserve its nonblocking status.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · entities.local
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param value FormaLocalPose value
---@return FormaResult
function Forma.Entities.SetLocal(entity, value) end

---Replace only public portable metadata up to 4096 bytes under entity revision comparison. Advance revision once and publish to visible peers.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, invalid_payload, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param revision integer revision
---@param value FormaPayload value
---@return FormaResult
function Forma.Entities.SetMetadata(entity, revision, value) end

---@class FormaNSInteractions
Forma.Interactions = {}

---Offer a named action within a positive radius in metres. Reserve compatible smart slots before begin.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, conflict, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param target FormaEntityId target
---@param action string action
---@param radius number Interaction range in metres, greater than zero and at most ten
---@param callback FormaInteractionCallback Non-yielding handler retained by this resource
---@return FormaInteractionsRegisterResult
function Forma.Interactions.Register(target, action, radius, callback) end

---Toggle prompts for this registration. Disabling cancels active reservations.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param interaction FormaInteractionHandle Active registration returned by Interactions.Register
---@param enabled boolean enabled
---@return FormaResult
function Forma.Interactions.SetAvailable(interaction, enabled) end

---Finish an active player reservation and deliver complete after final proximity validation.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, callback_error, conflict, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param interaction FormaInteractionHandle Active registration returned by Interactions.Register
---@param player FormaPlayerId Participant in the current instance
---@return FormaResult
function Forma.Interactions.Complete(interaction, player) end

---Release a player's active slot and notify the owner with cancel once.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param interaction FormaInteractionHandle Active registration returned by Interactions.Register
---@param player FormaPlayerId Participant in the current instance
---@return FormaResult
function Forma.Interactions.Cancel(interaction, player) end

---Withdraw the prompt and cancel all active reservations before releasing the registration.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param interaction FormaInteractionHandle Active registration returned by Interactions.Register
---@return FormaResult
function Forma.Interactions.Unregister(interaction) end

---Attach an authored action to a compatible model. Reserve declared participant slots on authority and expose a native hold prompt.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param target FormaEntityId target
---@param profile FormaAssetId profile
---@param options FormaActionOptions options
---@param callback FormaInteractionCallback Non-yielding handler retained by this resource
---@return FormaInteractionsRegisterProfileResult
function Forma.Interactions.RegisterProfile(target, profile, options, callback) end

---Return visible slot occupancy and hold progress from the last simulation tick. Hide unauthorized occupant IDs.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · interactions.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param target FormaSpatialQuery target
---@return FormaInteractionsGetSlotsResult
function Forma.Interactions.GetSlots(target) end

---Reserve one free slot for the active authenticated participant after reach and visibility tests. Expire after five real seconds.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param interaction FormaInteractionHandle Active registration returned by Interactions.Register
---@param player FormaPlayerId Participant in the current instance
---@param index integer index
---@return FormaInteractionsReserveResult
function Forma.Interactions.Reserve(interaction, player, index) end

---Commit all reserved actors and props at a common native tick after final reach, skeleton and clip checks. Abort the entire group on loss.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
---@param reservations FormaReservationHandle[] reservations
---@param scene FormaJointAction scene
---@param done FormaInteractionsSynchronizeCallback One completion on the owning game thread unless the state stops
---@return FormaInteractionsSynchronizeResult
function Forma.Interactions.Synchronize(reservations, scene, done) end

---Release an owned uncommitted slot immediately. An occupied slot requires normal interaction cancellation.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param reservation FormaReservationHandle reservation
---@return FormaResult
function Forma.Interactions.Release(reservation) end

---Snapshot the local targeting revision and sorted public actions. A cleared target has no entity and an empty action list.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · interactions.focus
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaInteractionsGetFocusResult
function Forma.Interactions.GetFocus() end

---Deliver one initial snapshot next tick and subsequent target, eligibility, selection or hold changes. Deliver the cleared snapshot on loss.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · interactions.focus
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param callback FormaFocusCallback Non-yielding handler retained by this resource
---@return FormaInteractionsOnFocusResult
function Forma.Interactions.OnFocus(callback) end

---Submit one press, release or cancellation through native input. Check the local targeting revision and revalidate on authority. Completion acknowledges the input edge only.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · interactions.use
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — blocked, budget_exceeded, callback_error, cancelled, conflict, disconnected, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
---@param revision integer revision
---@param action string action
---@param phase FormaUsePhase phase
---@param done FormaInteractionsUseCallback One completion on the owning game thread unless the state stops
---@return FormaInteractionsUseResult
function Forma.Interactions.Use(revision, action, phase, done) end

---@class FormaNSZones
Forma.Zones = {}

---Track pawn origins in the inclusive box. Emit true on first inclusion and false on departure. A named zone also emits the matching native enter and leave events.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param bounds FormaBounds Inclusive axis-aligned limits in world metres
---@param callback FormaZoneCallback Non-yielding handler retained by this resource
---@param id? string Unique owner-local zone name. Omit for callback-only delivery. (default nil)
---@return FormaZonesRegisterResult
function Forma.Zones.Register(bounds, callback, id) end

---@class FormaNSPhysics
Forma.Physics = {}

---Return the nearest blocking hit along the closed world segment against loaded collision.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param origin FormaVector3 origin
---@param destination FormaVector3 End of the world-space segment in metres
---@return FormaPhysicsRaycastResult
function Forma.Physics.Raycast(origin, destination) end

---Return unique loaded colliders intersecting the box in ID order.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param bounds FormaBounds Inclusive axis-aligned limits in world metres
---@return FormaPhysicsOverlapResult
function Forma.Physics.Overlap(bounds) end

---Accumulate a world-space force at an owned dynamic body's centre for the next physics step.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param newtons FormaVector3 newtons
---@return FormaResult
function Forma.Physics.ApplyForce(entity, newtons) end

---Sweep a ray, sphere, box or capsule. Return up to 64 hits sorted by distance then entity ID. Empty means clear.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param query FormaSweep query
---@return FormaPhysicsSweepResult
function Forma.Physics.Sweep(query) end

---Read a body snapshot at the last completed physics tick. Angular velocity uses degrees per second.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaPhysicsGetStateResult
function Forma.Physics.GetState(entity) end

---Lease mass in kg, nonnegative damping and a registered collision profile within prefab limits.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param options FormaBodyOptions options
---@return FormaPhysicsConfigureResult
function Forma.Physics.Configure(entity, options) end

---Queue one bounded world impulse in newton seconds at a world point or centre of mass at the next physics step.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param impulse FormaVector3 impulse
---@param point? FormaVector3 point (default nil)
---@return FormaResult
function Forma.Physics.ApplyImpulse(entity, impulse, point) end

---Apply a bounded world torque in newton metres over one physics step. Reject kinematic bodies.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param torque FormaVector3 torque
---@return FormaResult
function Forma.Physics.ApplyTorque(entity, torque) end

---@class FormaNSEnvironment
Forma.Environment = {}

---Set solar hour in [0,24) and a registered map weather preset together for this instance.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param hour number hour
---@param weather string weather
---@return FormaResult
function Forma.Environment.Set(hour, weather) end

---Lease an authored physical and visual surface pair on a mutable slot. Replicate the approved asset ID only.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param slot string Exact named slot exposed by the asset
---@param surface FormaAssetId surface
---@return FormaEnvironmentSetSurfaceResult
function Forma.Environment.SetSurface(entity, slot, surface) end

---@class FormaNSSpawns
Forma.Spawns = {}

---Filter matching loaded spawn anchors to unoccupied pawn volumes in ID order. Recheck on placement.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · spawns.read
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param semantic string Exact case-sensitive map tag, independent of private engine paths
---@return FormaSpawnsFindResult
function Forma.Spawns.Find(semantic) end

---@class FormaNSNavigation
Forma.Navigation = {}

---Compute a walkable path on loaded navigation data. Return ordered Vector3 waypoints including both ends or blocked.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · navigation.read
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param origin FormaVector3 origin
---@param goal FormaVector3 goal
---@param done FormaNavigationRequestPathCallback One completion on the owning game thread unless the state stops
---@return FormaNavigationRequestPathResult
function Forma.Navigation.RequestPath(origin, goal, done) end

---Find the nearest traversable point in the radius on a loaded navigation layer for this agent shape.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · navigation.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param point FormaVector3 point
---@param radius number Interaction range in metres, greater than zero and at most ten
---@param profile FormaAssetId profile
---@return FormaNavigationProjectResult
function Forma.Navigation.Project(point, radius, profile) end

---Find a path using a cooked agent profile and clearance radius excluding declared surface IDs. Reject partial or overlong paths.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · navigation.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param origin FormaVector3 origin
---@param goal FormaVector3 goal
---@param options FormaPathOptions options
---@param done FormaNavigationFindPathCallback One completion on the owning game thread unless the state stops
---@return FormaNavigationFindPathResult
function Forma.Navigation.FindPath(origin, goal, options, done) end

---@class FormaNSMarkers
Forma.Markers = {}

---Show a local world pin with a plain text caption until unsubscribed or map exit.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · markers.create
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param position FormaVector3 World point in metres
---@param label string label
---@return FormaMarkersCreateResult
function Forma.Markers.Create(position, label) end

---@class FormaNSSubscriptions
Forma.Subscriptions = {}

---Remove an owned subscription of any kind including input, zones and message handlers before subsequent delivery.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · subscriptions.remove
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param subscription FormaSubscriptionHandle Live subscription issued to this state
---@return FormaResult
function Forma.Subscriptions.Unsubscribe(subscription) end

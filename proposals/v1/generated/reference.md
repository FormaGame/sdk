# Proposed Forma 1.0.0

All availability is a target. See [rules](../specs/runtime.md) and [first milestone](../handoffs/windows-runtime-v0.2.md).

## Values

### Error codes

Handlers may also return documented business failures. Match codes, never translated messages.

- `already_committed` — The task crossed its commit point. Await its original completion.
- `blocked` — World clearance or an operator restriction prevents this action. Keep the previous state.
- `budget_exceeded` — Execution exhausted a CPU or memory limit. Abort the current operation and reduce work.
- `callback_error` — A handler threw, yielded or returned an invalid result. Check sanitized provider diagnostics.
- `cancelled` — Cancellation won before local completion. Do not assume remote side effects were reversed.
- `conflict` — A revision, lease, reservation or state precondition changed. Read current state before retrying.
- `dependency_failed` — A required direct dependency edge is absent or failed validation.
- `disconnected` — The authenticated session ended. Drop its queued work and wait for a new session.
- `duplicate_command` — A command root already exists. The original tree remains registered.
- `duplicate_registration` — A unique registration already exists. The current handler remains installed.
- `error` — Legacy command handler failed. Its own prior side effects may remain.
- `incompatible` — Asset kind, rig, cook ABI or format does not match the requested operation.
- `invalid_arguments` — Argument shape or value is outside the accepted domain. Fix it before retrying.
- `invalid_handle` — Token is stale, foreign, released or of the wrong kind. Resolve a fresh local token.
- `invalid_payload` — A portable copy failed validation. Check keys, cycles, finite values and size limits.
- `missing_export` — The running provider has no such visible registration.
- `missing_key` — No visible configuration, localization or storage value exists. Use an explicit default.
- `missing_resource` — The requested package ID is absent from this installation.
- `not_found` — No matching visible target exists. Handle absence before consuming data.
- `not_owned` — The caller lacks the required object ownership or entitlement.
- `permission_denied` — An effective grant, policy or actor check failed. Do not retry under a different identity.
- `provider_stopped` — The declared provider is not running. Resolve again after dependency startup.
- `quota_exceeded` — The registration, byte or rate quota is full. Release unused items or back off.
- `recursion_limit` — A synchronous call cycle or excessive callback depth was rejected.
- `resource_stopping` — The state is closing. Only permitted teardown operations can proceed.
- `streamed_out` — The object left the loaded world. Resolve its ID again after stream-in.
- `timeout` — The operation missed its deadline. Reconcile any remote commit before retrying.
- `type_mismatch` — The fallback differs from the declared configuration kind. No conversion occurs.
- `unavailable` — The feature, service or required session state is unavailable. Use an optional fallback.
- `unknown_command` — No matching command path exists. Check the installed provider and spelling.
- `unsupported_environment` — This role cannot execute the operation. Move the call to the documented role.
- `invalid_name` — Invalid command spelling.
- `invalid_definition` — Rejected command tree or argument definition.
- `reserved` — Protected command or permission.
- `not_shared` — The parent forbids extensions.
- `unknown_parent` — Missing command parent.
- `limit_reached` — Legacy registration ceiling reached.
- `not_owner` — Another package owns this registration.
- `not_registered` — Remove the originally registered root.
- `invalid_result` — Invalid command handler return.

**FormaValue** `string|number|boolean|FormaVector3`

**FormaPlayerId** `string`

**FormaCharacterId** `string`

**FormaEntityId** `string`

**FormaAssetId** `string`

**FormaMapId** `string`

**FormaResourceId** `string`

**FormaPayload** `string|boolean|number|table`

**FormaDestination** `string`

**FormaDrawItem** `FormaDrawText|FormaDrawRect|FormaDrawLine|FormaDrawSprite|FormaWorldLabel`

**FormaComponentConfig** `FormaMeshComponent|FormaRigComponent|FormaLightComponent|FormaSourceComponent|FormaLensComponent|FormaVolumeComponent|FormaTriggerComponent|FormaInteractionComponent|FormaParticleComponent|FormaBodyOptions|FormaMotionComponent|FormaStatsComponent|FormaVitalComponent|FormaObstacleComponent`

**FormaResourceState** `"discovered"|"validating"|"ready"|"starting"|"running"|"stopping"|"stopped"|"disabled"|"failed"`

**FormaArgumentType** `"string"|"integer"|"float"|"boolean"|"enum"|"vector3"|"text"`

**FormaResultCode** `"already_committed"|"blocked"|"budget_exceeded"|"callback_error"|"cancelled"|"conflict"|"dependency_failed"|"disconnected"|"duplicate_command"|"duplicate_registration"|"error"|"incompatible"|"invalid_arguments"|"invalid_handle"|"invalid_payload"|"missing_export"|"missing_key"|"missing_resource"|"not_found"|"not_owned"|"permission_denied"|"provider_stopped"|"quota_exceeded"|"recursion_limit"|"resource_stopping"|"streamed_out"|"timeout"|"type_mismatch"|"unavailable"|"unknown_command"|"unsupported_environment"|"invalid_name"|"invalid_definition"|"reserved"|"not_shared"|"unknown_parent"|"limit_reached"|"not_owner"|"not_registered"|"invalid_result"|"ok"`

**FormaEnvironment** `"shared"|"client"|"server"`

**FormaMode** `"standalone"|"listen"|"dedicated"|"remote"`

**FormaMovementMode** `"walk"|"swim"|"fly"|"locked"|"sprint"|"crouch"|"prone"|"slide"|"climb"|"mantle"|"vault"|"crawl"|"zeroGravity"|"custom"`

**FormaPhase** `"begin"|"complete"|"cancel"`

**FormaScope** `"resource"|"player"|"character"|"experience"|"server"|"network"`

**FormaSeatState** `"available"|"reserved"|"occupied"`

**FormaAdmission** `"approved"|"queued"|"denied"`

**FormaInputPhase** `"pressed"|"released"|"axis"`

**FormaRole** `"standalone"|"client"|"server"`

**FormaFieldKind** `"string"|"integer"|"number"|"boolean"`

**FormaModifierOp** `"add"|"multiply"`

**FormaFacing** `"velocity"|"input"|"fixed"`

**FormaIKChain** `"gaze"|"leftHand"|"rightHand"|"leftFoot"|"rightFoot"`

**FormaSweepKind** `"ray"|"sphere"|"box"|"capsule"`

**FormaVehicleClass** `"car"|"motorcycle"|"truck"|"boat"|"aircraft"|"helicopter"|"bicycle"|"registered"`

**FormaDriveKind** `"front"|"rear"|"all"|"tracked"|"marine"|"flight"|"pedal"|"custom"`

**FormaIndicator** `"off"|"left"|"right"|"hazards"`

**FormaLifeState** `"alive"|"down"|"dead"`

**FormaOrderKind** `"follow"|"patrol"|"pursue"|"interact"`

**FormaControl** `"move"|"look"|"jump"|"action"|"fire"`

**FormaRelation** `"hostile"|"neutral"|"friendly"`

**FormaFrameDirection** `"world"|"local"`

**FormaRootMotion** `"ignore"|"authored"`

**FormaWidgetKind** `"row"|"column"|"label"|"image"|"button"|"field"|"slider"|"progress"`

**FormaUsePhase** `"press"|"release"|"cancel"`

**FormaNativeName** `"application.suspending"|"experience.loaded"|"resource.changed"|"dependency.changed"|"world.ready"|"map.changed"|"player.joined"|"player.left"|"character.selected"|"character.spawned"|"movement.changed"|"animation.notify"|"clothing.changed"|"health.changed"|"damage.applied"|"health.died"|"entity.created"|"entity.destroyed"|"streaming.changed"|"physics.contact"|"interaction.changed"|"zone.entered"|"zone.exited"|"vehicle.seat"|"weapon.fired"|"input.action"|"camera.changed"|"ui.focus"|"session.changed"|"connection.changed"|"storage.committed"|"travel.completed"|"ai.finished"|"experience.stopping"|"resource.failed"|"character.removed"|"animation.ended"|"vehicle.damaged"|"weapon.reloaded"|"interaction.progress"|"ui.ready"|"travel.failed"|"application.resumed"|"experience.failed"|"world.leaving"|"player.possessed"|"player.released"|"character.created"|"character.saved"|"character.deleted"|"appearance.changed"|"attribute.changed"|"motion.landed"|"motion.corrected"|"ragdoll.changed"|"entity.entered"|"entity.left"|"entity.metadata"|"component.changed"|"attachment.changed"|"interaction.focus"|"interaction.available"|"vehicle.engine"|"vehicle.systems"|"weapon.equipped"|"health.recovered"|"input.rebound"|"camera.restored"|"ui.closed"|"audio.ended"|"voice.changed"|"network.disconnected"|"state.deleted"|"instance.changed"|"storage.deleted"|"travel.started"|"feature.changed"|"game.changed"|"weather.changed"|"ai.perceived"`

**FormaHookTarget** `"character.spawn"|"character.respawn"|"damage.apply"|"health.change"|"vehicle.enter"|"vehicle.exit"|"interaction.begin"|"interaction.complete"|"entity.create"|"entity.destroy"|"weapon.equip"|"movement.change"|"camera.change"|"player.possess"|"player.teleport"|"clothing.equip"|"appearance.apply"|"attribute.set"|"vehicle.engine"|"weapon.fire"|"weapon.reload"|"movement.traverse"|"entity.transform"|"world.transition"|"ai.order"`

**FormaComponentKind** `"staticMesh"|"skeletalMesh"|"light"|"audioSource"|"camera"|"collision"|"trigger"|"interaction"|"particle"|"physics"|"movement"|"attributes"|"health"|"navigationObstacle"`

**FormaFeatureSlot** `"hud"|"interaction"|"respawn"|"camera"|"selection"|"movement"|"map"|"input"|"controller"`

**FormaHookAction** `"pass"|"cancel"|"patch"`

**FormaCommandCallback** `fun(ctx: FormaCommandContext): FormaResult`

**FormaLifecycleCallback** `fun()`

**FormaEventCallback** `fun(payload: FormaPayload)`

**FormaExportCallback** `fun(consumer: FormaResourceId, payload: FormaPayload): FormaResult`

**FormaTimerCallback** `fun(timer: FormaTimerHandle)`

**FormaTaskCallback** `fun(result: FormaResult)`

**FormaInputCallback** `fun(phase: FormaInputPhase, value: number)`

**FormaInteractionCallback** `fun(context: FormaInteractionContext): FormaResult`

**FormaZoneCallback** `fun(player: FormaPlayerId, inside: boolean)`

**FormaDamageCallback** `fun(hit: FormaDamageInfo)`

**FormaMessageCallback** `fun(context: FormaNetworkContext, payload: FormaPayload): FormaResult`

**FormaUICallback** `fun(payload: FormaPayload): FormaResult`

**FormaConnectionCallback** `fun(player: FormaPlayerId, connected: boolean)`

**FormaStateCallback** `fun(key: string, value: FormaPayload)`

**FormaSessionCallback** `fun(session: FormaSessionInfo)`

**FormaReadyCallback** `fun(snapshot: FormaReadiness)`

**FormaPublishedCallback** `fun(provider: FormaResourceId, payload: FormaPayload)`

**FormaAsyncExport** `fun(consumer: FormaResourceId, payload: FormaPayload, reply: FormaReplyCallback)`

**FormaReplyCallback** `fun(result: FormaResult)`

**FormaCueCallback** `fun(name: string)`

**FormaDependencyCallback** `fun(resource: FormaResourceSummary)`

**FormaDeferredCallback** `fun()`

**FormaProviderCallback** `fun(active: boolean, epoch: integer): FormaResult`

**FormaWidgetCallback** `fun(event: FormaWidgetEvent)`

**FormaFocusCallback** `fun(target: FormaFocusTarget)`

**FormaApplicationSuspendingEventCallback** `fun(event: FormaApplicationSuspendingEvent)`

**FormaExperienceLoadedEventCallback** `fun(event: FormaExperienceLoadedEvent)`

**FormaResourceChangedEventCallback** `fun(event: FormaResourceChangedEvent)`

**FormaDependencyChangedEventCallback** `fun(event: FormaDependencyChangedEvent)`

**FormaWorldReadyEventCallback** `fun(event: FormaWorldReadyEvent)`

**FormaMapChangedEventCallback** `fun(event: FormaMapChangedEvent)`

**FormaPlayerJoinedEventCallback** `fun(event: FormaPlayerJoinedEvent)`

**FormaPlayerLeftEventCallback** `fun(event: FormaPlayerLeftEvent)`

**FormaCharacterSelectedEventCallback** `fun(event: FormaCharacterSelectedEvent)`

**FormaCharacterSpawnedEventCallback** `fun(event: FormaCharacterSpawnedEvent)`

**FormaMovementChangedEventCallback** `fun(event: FormaMovementChangedEvent)`

**FormaAnimationNotifyEventCallback** `fun(event: FormaAnimationNotifyEvent)`

**FormaClothingChangedEventCallback** `fun(event: FormaClothingChangedEvent)`

**FormaHealthChangedEventCallback** `fun(event: FormaHealthChangedEvent)`

**FormaDamageAppliedEventCallback** `fun(event: FormaDamageAppliedEvent)`

**FormaHealthDiedEventCallback** `fun(event: FormaHealthDiedEvent)`

**FormaEntityCreatedEventCallback** `fun(event: FormaEntityCreatedEvent)`

**FormaEntityDestroyedEventCallback** `fun(event: FormaEntityDestroyedEvent)`

**FormaStreamingChangedEventCallback** `fun(event: FormaStreamingChangedEvent)`

**FormaPhysicsContactEventCallback** `fun(event: FormaPhysicsContactEvent)`

**FormaInteractionChangedEventCallback** `fun(event: FormaInteractionChangedEvent)`

**FormaZoneEnteredEventCallback** `fun(event: FormaZoneEnteredEvent)`

**FormaZoneExitedEventCallback** `fun(event: FormaZoneExitedEvent)`

**FormaVehicleSeatEventCallback** `fun(event: FormaVehicleSeatEvent)`

**FormaWeaponFiredEventCallback** `fun(event: FormaWeaponFiredEvent)`

**FormaInputActionEventCallback** `fun(event: FormaInputActionEvent)`

**FormaCameraChangedEventCallback** `fun(event: FormaCameraChangedEvent)`

**FormaUiFocusEventCallback** `fun(event: FormaUiFocusEvent)`

**FormaSessionChangedEventCallback** `fun(event: FormaSessionChangedEvent)`

**FormaConnectionChangedEventCallback** `fun(event: FormaConnectionChangedEvent)`

**FormaStorageCommittedEventCallback** `fun(event: FormaStorageCommittedEvent)`

**FormaTravelCompletedEventCallback** `fun(event: FormaTravelCompletedEvent)`

**FormaAiFinishedEventCallback** `fun(event: FormaAiFinishedEvent)`

**FormaExperienceStoppingEventCallback** `fun(event: FormaExperienceStoppingEvent)`

**FormaResourceFailedEventCallback** `fun(event: FormaResourceFailedEvent)`

**FormaCharacterRemovedEventCallback** `fun(event: FormaCharacterRemovedEvent)`

**FormaAnimationEndedEventCallback** `fun(event: FormaAnimationEndedEvent)`

**FormaVehicleDamagedEventCallback** `fun(event: FormaVehicleDamagedEvent)`

**FormaWeaponReloadedEventCallback** `fun(event: FormaWeaponReloadedEvent)`

**FormaInteractionProgressEventCallback** `fun(event: FormaInteractionProgressEvent)`

**FormaUiReadyEventCallback** `fun(event: FormaUiReadyEvent)`

**FormaTravelFailedEventCallback** `fun(event: FormaTravelFailedEvent)`

**FormaApplicationResumedEventCallback** `fun(event: FormaApplicationResumedEvent)`

**FormaExperienceFailedEventCallback** `fun(event: FormaExperienceFailedEvent)`

**FormaWorldLeavingEventCallback** `fun(event: FormaWorldLeavingEvent)`

**FormaPlayerPossessedEventCallback** `fun(event: FormaPlayerPossessedEvent)`

**FormaPlayerReleasedEventCallback** `fun(event: FormaPlayerReleasedEvent)`

**FormaCharacterCreatedEventCallback** `fun(event: FormaCharacterCreatedEvent)`

**FormaCharacterSavedEventCallback** `fun(event: FormaCharacterSavedEvent)`

**FormaCharacterDeletedEventCallback** `fun(event: FormaCharacterDeletedEvent)`

**FormaAppearanceChangedEventCallback** `fun(event: FormaAppearanceChangedEvent)`

**FormaAttributeChangedEventCallback** `fun(event: FormaAttributeChangedEvent)`

**FormaMotionLandedEventCallback** `fun(event: FormaMotionLandedEvent)`

**FormaMotionCorrectedEventCallback** `fun(event: FormaMotionCorrectedEvent)`

**FormaRagdollChangedEventCallback** `fun(event: FormaRagdollChangedEvent)`

**FormaEntityEnteredEventCallback** `fun(event: FormaEntityEnteredEvent)`

**FormaEntityLeftEventCallback** `fun(event: FormaEntityLeftEvent)`

**FormaEntityMetadataEventCallback** `fun(event: FormaEntityMetadataEvent)`

**FormaComponentChangedEventCallback** `fun(event: FormaComponentChangedEvent)`

**FormaAttachmentChangedEventCallback** `fun(event: FormaAttachmentChangedEvent)`

**FormaInteractionFocusEventCallback** `fun(event: FormaInteractionFocusEvent)`

**FormaInteractionAvailableEventCallback** `fun(event: FormaInteractionAvailableEvent)`

**FormaVehicleEngineEventCallback** `fun(event: FormaVehicleEngineEvent)`

**FormaVehicleSystemsEventCallback** `fun(event: FormaVehicleSystemsEvent)`

**FormaWeaponEquippedEventCallback** `fun(event: FormaWeaponEquippedEvent)`

**FormaHealthRecoveredEventCallback** `fun(event: FormaHealthRecoveredEvent)`

**FormaInputReboundEventCallback** `fun(event: FormaInputReboundEvent)`

**FormaCameraRestoredEventCallback** `fun(event: FormaCameraRestoredEvent)`

**FormaUiClosedEventCallback** `fun(event: FormaUiClosedEvent)`

**FormaAudioEndedEventCallback** `fun(event: FormaAudioEndedEvent)`

**FormaVoiceChangedEventCallback** `fun(event: FormaVoiceChangedEvent)`

**FormaNetworkDisconnectedEventCallback** `fun(event: FormaNetworkDisconnectedEvent)`

**FormaStateDeletedEventCallback** `fun(event: FormaStateDeletedEvent)`

**FormaInstanceChangedEventCallback** `fun(event: FormaInstanceChangedEvent)`

**FormaStorageDeletedEventCallback** `fun(event: FormaStorageDeletedEvent)`

**FormaTravelStartedEventCallback** `fun(event: FormaTravelStartedEvent)`

**FormaFeatureChangedEventCallback** `fun(event: FormaFeatureChangedEvent)`

**FormaGameChangedEventCallback** `fun(event: FormaGameChangedEvent)`

**FormaWeatherChangedEventCallback** `fun(event: FormaWeatherChangedEvent)`

**FormaAiPerceivedEventCallback** `fun(event: FormaAiPerceivedEvent)`

**FormaCharacterSpawnPlanner** `fun(ctx: FormaCharacterSpawnInput): FormaCharacterSpawnDecision`

**FormaCharacterSpawnObserver** `fun(ctx: FormaCharacterSpawnInput)`

**FormaCharacterRespawnPlanner** `fun(ctx: FormaCharacterRespawnInput): FormaCharacterRespawnDecision`

**FormaCharacterRespawnObserver** `fun(ctx: FormaCharacterRespawnInput)`

**FormaDamageApplyPlanner** `fun(ctx: FormaDamageApplyInput): FormaDamageApplyDecision`

**FormaDamageApplyObserver** `fun(ctx: FormaDamageApplyInput)`

**FormaHealthChangePlanner** `fun(ctx: FormaHealthChangeInput): FormaHealthChangeDecision`

**FormaHealthChangeObserver** `fun(ctx: FormaHealthChangeInput)`

**FormaVehicleEnterPlanner** `fun(ctx: FormaVehicleEnterInput): FormaVehicleEnterDecision`

**FormaVehicleEnterObserver** `fun(ctx: FormaVehicleEnterInput)`

**FormaVehicleExitPlanner** `fun(ctx: FormaVehicleExitInput): FormaVehicleExitDecision`

**FormaVehicleExitObserver** `fun(ctx: FormaVehicleExitInput)`

**FormaInteractionBeginPlanner** `fun(ctx: FormaInteractionBeginInput): FormaInteractionBeginDecision`

**FormaInteractionBeginObserver** `fun(ctx: FormaInteractionBeginInput)`

**FormaInteractionCompletePlanner** `fun(ctx: FormaInteractionCompleteInput): FormaInteractionCompleteDecision`

**FormaInteractionCompleteObserver** `fun(ctx: FormaInteractionCompleteInput)`

**FormaEntityCreatePlanner** `fun(ctx: FormaEntityCreateInput): FormaEntityCreateDecision`

**FormaEntityCreateObserver** `fun(ctx: FormaEntityCreateInput)`

**FormaEntityDestroyPlanner** `fun(ctx: FormaEntityDestroyInput): FormaEntityDestroyDecision`

**FormaEntityDestroyObserver** `fun(ctx: FormaEntityDestroyInput)`

**FormaWeaponEquipPlanner** `fun(ctx: FormaWeaponEquipInput): FormaWeaponEquipDecision`

**FormaWeaponEquipObserver** `fun(ctx: FormaWeaponEquipInput)`

**FormaMovementChangePlanner** `fun(ctx: FormaMovementChangeInput): FormaMovementChangeDecision`

**FormaMovementChangeObserver** `fun(ctx: FormaMovementChangeInput)`

**FormaCameraChangePlanner** `fun(ctx: FormaCameraChangeInput): FormaCameraChangeDecision`

**FormaCameraChangeObserver** `fun(ctx: FormaCameraChangeInput)`

**FormaPlayerPossessPlanner** `fun(ctx: FormaPlayerPossessInput): FormaPlayerPossessDecision`

**FormaPlayerPossessObserver** `fun(ctx: FormaPlayerPossessInput)`

**FormaPlayerTeleportPlanner** `fun(ctx: FormaPlayerTeleportInput): FormaPlayerTeleportDecision`

**FormaPlayerTeleportObserver** `fun(ctx: FormaPlayerTeleportInput)`

**FormaClothingEquipPlanner** `fun(ctx: FormaClothingEquipInput): FormaClothingEquipDecision`

**FormaClothingEquipObserver** `fun(ctx: FormaClothingEquipInput)`

**FormaAppearanceApplyPlanner** `fun(ctx: FormaAppearanceApplyInput): FormaAppearanceApplyDecision`

**FormaAppearanceApplyObserver** `fun(ctx: FormaAppearanceApplyInput)`

**FormaAttributeSetPlanner** `fun(ctx: FormaAttributeSetInput): FormaAttributeSetDecision`

**FormaAttributeSetObserver** `fun(ctx: FormaAttributeSetInput)`

**FormaVehicleEnginePlanner** `fun(ctx: FormaVehicleEngineInput): FormaVehicleEngineDecision`

**FormaVehicleEngineObserver** `fun(ctx: FormaVehicleEngineInput)`

**FormaWeaponFirePlanner** `fun(ctx: FormaWeaponFireInput): FormaWeaponFireDecision`

**FormaWeaponFireObserver** `fun(ctx: FormaWeaponFireInput)`

**FormaWeaponReloadPlanner** `fun(ctx: FormaWeaponReloadInput): FormaWeaponReloadDecision`

**FormaWeaponReloadObserver** `fun(ctx: FormaWeaponReloadInput)`

**FormaMovementTraversePlanner** `fun(ctx: FormaMovementTraverseInput): FormaMovementTraverseDecision`

**FormaMovementTraverseObserver** `fun(ctx: FormaMovementTraverseInput)`

**FormaEntityTransformPlanner** `fun(ctx: FormaEntityTransformInput): FormaEntityTransformDecision`

**FormaEntityTransformObserver** `fun(ctx: FormaEntityTransformInput)`

**FormaWorldTransitionPlanner** `fun(ctx: FormaWorldTransitionInput): FormaWorldTransitionDecision`

**FormaWorldTransitionObserver** `fun(ctx: FormaWorldTransitionInput)`

**FormaAiOrderPlanner** `fun(ctx: FormaAiOrderInput): FormaAiOrderDecision`

**FormaAiOrderObserver** `fun(ctx: FormaAiOrderInput)`

**FormaNativeCallback** `fun(event: FormaApplicationSuspendingEvent|FormaExperienceLoadedEvent|FormaResourceChangedEvent|FormaDependencyChangedEvent|FormaWorldReadyEvent|FormaMapChangedEvent|FormaPlayerJoinedEvent|FormaPlayerLeftEvent|FormaCharacterSelectedEvent|FormaCharacterSpawnedEvent|FormaMovementChangedEvent|FormaAnimationNotifyEvent|FormaClothingChangedEvent|FormaHealthChangedEvent|FormaDamageAppliedEvent|FormaHealthDiedEvent|FormaEntityCreatedEvent|FormaEntityDestroyedEvent|FormaStreamingChangedEvent|FormaPhysicsContactEvent|FormaInteractionChangedEvent|FormaZoneEnteredEvent|FormaZoneExitedEvent|FormaVehicleSeatEvent|FormaWeaponFiredEvent|FormaInputActionEvent|FormaCameraChangedEvent|FormaUiFocusEvent|FormaSessionChangedEvent|FormaConnectionChangedEvent|FormaStorageCommittedEvent|FormaTravelCompletedEvent|FormaAiFinishedEvent|FormaExperienceStoppingEvent|FormaResourceFailedEvent|FormaCharacterRemovedEvent|FormaAnimationEndedEvent|FormaVehicleDamagedEvent|FormaWeaponReloadedEvent|FormaInteractionProgressEvent|FormaUiReadyEvent|FormaTravelFailedEvent|FormaApplicationResumedEvent|FormaExperienceFailedEvent|FormaWorldLeavingEvent|FormaPlayerPossessedEvent|FormaPlayerReleasedEvent|FormaCharacterCreatedEvent|FormaCharacterSavedEvent|FormaCharacterDeletedEvent|FormaAppearanceChangedEvent|FormaAttributeChangedEvent|FormaMotionLandedEvent|FormaMotionCorrectedEvent|FormaRagdollChangedEvent|FormaEntityEnteredEvent|FormaEntityLeftEvent|FormaEntityMetadataEvent|FormaComponentChangedEvent|FormaAttachmentChangedEvent|FormaInteractionFocusEvent|FormaInteractionAvailableEvent|FormaVehicleEngineEvent|FormaVehicleSystemsEvent|FormaWeaponEquippedEvent|FormaHealthRecoveredEvent|FormaInputReboundEvent|FormaCameraRestoredEvent|FormaUiClosedEvent|FormaAudioEndedEvent|FormaVoiceChangedEvent|FormaNetworkDisconnectedEvent|FormaStateDeletedEvent|FormaInstanceChangedEvent|FormaStorageDeletedEvent|FormaTravelStartedEvent|FormaFeatureChangedEvent|FormaGameChangedEvent|FormaWeatherChangedEvent|FormaAiPerceivedEvent)`

**FormaHookObserver** `fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput|FormaPlayerPossessInput|FormaPlayerTeleportInput|FormaClothingEquipInput|FormaAppearanceApplyInput|FormaAttributeSetInput|FormaVehicleEngineInput|FormaWeaponFireInput|FormaWeaponReloadInput|FormaMovementTraverseInput|FormaEntityTransformInput|FormaWorldTransitionInput|FormaAiOrderInput)`

**FormaHookDecisionCallback** `fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput|FormaPlayerPossessInput|FormaPlayerTeleportInput|FormaClothingEquipInput|FormaAppearanceApplyInput|FormaAttributeSetInput|FormaVehicleEngineInput|FormaWeaponFireInput|FormaWeaponReloadInput|FormaMovementTraverseInput|FormaEntityTransformInput|FormaWorldTransitionInput|FormaAiOrderInput): FormaHookDecision`

**FormaAssetsLoadCallback** `fun(result: FormaAssetsLoadCompletion)`

**FormaExportsRequestCallback** `fun(result: FormaExportsRequestCompletion)`

**FormaRagdollRecoverCallback** `fun(result: FormaRagdollRecoverCompletion)`

**FormaStreamingRequestCallback** `fun(result: FormaStreamingRequestCompletion)`

**FormaInteriorsEnterCallback** `fun(result: FormaInteriorsEnterCompletion)`

**FormaCinematicsPlayCallback** `fun(result: FormaCinematicsPlayCompletion)`

**FormaMediaPlayCallback** `fun(result: FormaMediaPlayCompletion)`

**FormaStorageReadCallback** `fun(result: FormaStorageReadCompletion)`

**FormaStorageWriteCallback** `fun(result: FormaStorageWriteCompletion)`

**FormaStorageTransactionCallback** `fun(result: FormaStorageTransactionCompletion)`

**FormaStorageMigrateCallback** `fun(result: FormaStorageMigrateCompletion)`

**FormaStorageListCallback** `fun(result: FormaStorageListCompletion)`

**FormaStorageDeleteCallback** `fun(result: FormaStorageDeleteCompletion)`

**FormaStorageCheckpointCallback** `fun(result: FormaStorageCheckpointCompletion)`

**FormaStorageRestoreCallback** `fun(result: FormaStorageRestoreCompletion)`

**FormaStorageGetRevisionCallback** `fun(result: FormaStorageGetRevisionCompletion)`

**FormaDatabaseExecuteCallback** `fun(result: FormaDatabaseExecuteCompletion)`

**FormaFilesReadCallback** `fun(result: FormaFilesReadCompletion)`

**FormaFilesWriteCallback** `fun(result: FormaFilesWriteCompletion)`

**FormaFilesListCallback** `fun(result: FormaFilesListCompletion)`

**FormaFilesDeleteCallback** `fun(result: FormaFilesDeleteCompletion)`

**FormaHTTPRequestCallback** `fun(result: FormaHTTPRequestCompletion)`

**FormaWeaponsReloadCallback** `fun(result: FormaWeaponsReloadCompletion)`

**FormaAIMoveCallback** `fun(result: FormaAIMoveCompletion)`

**FormaAIOrderCallback** `fun(result: FormaAIOrderCompletion)`

**FormaAIOrderGroupCallback** `fun(result: FormaAIOrderGroupCompletion)`

**FormaNetworkRequestCallback** `fun(result: FormaNetworkRequestCompletion)`

**FormaSessionSearchCallback** `fun(result: FormaSessionSearchCompletion)`

**FormaSessionJoinCallback** `fun(result: FormaSessionJoinCompletion)`

**FormaSessionLeaveCallback** `fun(result: FormaSessionLeaveCompletion)`

**FormaPlayerPossessCallback** `fun(result: FormaPlayerPossessCompletion)`

**FormaCharacterSelectCallback** `fun(result: FormaCharacterSelectCompletion)`

**FormaCharacterRespawnCallback** `fun(result: FormaCharacterRespawnCompletion)`

**FormaCharacterCreateCallback** `fun(result: FormaCharacterCreateCompletion)`

**FormaCharacterListCallback** `fun(result: FormaCharacterListCompletion)`

**FormaCharacterSaveCallback** `fun(result: FormaCharacterSaveCompletion)`

**FormaCharacterGetSavedCallback** `fun(result: FormaCharacterGetSavedCompletion)`

**FormaCharacterDeleteCallback** `fun(result: FormaCharacterDeleteCompletion)`

**FormaAppearanceApplyCallback** `fun(result: FormaAppearanceApplyCompletion)`

**FormaClothingSaveOutfitCallback** `fun(result: FormaClothingSaveOutfitCompletion)`

**FormaClothingListOutfitsCallback** `fun(result: FormaClothingListOutfitsCompletion)`

**FormaClothingApplyOutfitCallback** `fun(result: FormaClothingApplyOutfitCompletion)`

**FormaClothingDeleteOutfitCallback** `fun(result: FormaClothingDeleteOutfitCompletion)`

**FormaAnimationPlayCallback** `fun(result: FormaAnimationPlayCompletion)`

**FormaAnimationPlayMontageCallback** `fun(result: FormaAnimationPlayMontageCompletion)`

**FormaAnimationPlayOnCallback** `fun(result: FormaAnimationPlayOnCompletion)`

**FormaMovementTraverseCallback** `fun(result: FormaMovementTraverseCompletion)`

**FormaConnectionsIsAllowedCallback** `fun(result: FormaConnectionsIsAllowedCompletion)`

**FormaConnectionsRequestCallback** `fun(result: FormaConnectionsRequestCompletion)`

**FormaTravelTransferCallback** `fun(result: FormaTravelTransferCompletion)`

**FormaTravelResolveCallback** `fun(result: FormaTravelResolveCompletion)`

**FormaUIConfirmCallback** `fun(result: FormaUIConfirmCompletion)`

**FormaUISelectCallback** `fun(result: FormaUISelectCompletion)`

**FormaWebUIRequestCallback** `fun(result: FormaWebUIRequestCompletion)`

**FormaWorldTransitionCallback** `fun(result: FormaWorldTransitionCompletion)`

**FormaInteractionsSynchronizeCallback** `fun(result: FormaInteractionsSynchronizeCompletion)`

**FormaInteractionsUseCallback** `fun(result: FormaInteractionsUseCompletion)`

**FormaNavigationRequestPathCallback** `fun(result: FormaNavigationRequestPathCompletion)`

**FormaNavigationFindPathCallback** `fun(result: FormaNavigationFindPathCompletion)`

### FormaVector3

- `x` → `number`
- `y` → `number`
- `z` → `number`

### FormaResourceInfo

- `id` → `string`
- `name` → `string`
- `version` → `string`
- `environment` → `FormaEnvironment`

### FormaResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `table`

### FormaCommandContext

- `command` → `string`
- `resource` → `string`
- `args` → `table<string, FormaValue>`
- `source` → `string`
- `player?` → `FormaPlayerId`

### FormaArgument

- `name` → `string`
- `optional?` → `boolean`
- `default?` → `FormaValue`
- `choices?` → `string[]`
- `description?` → `string`
- `required?` → `boolean`
- `min?` → `number`
- `max?` → `number`
- `type?` → `FormaArgumentType`

### FormaCommandDefinition

- `arguments?` → `FormaArgument[]`
- `execute?` → `FormaCommandCallback`
- `subcommands?` → `table<string, FormaCommandDefinition>`
- `aliases?` → `string[]`
- `category?` → `string`
- `permission?` → `string`
- `description?` → `string`

### FormaVector2

- `x` → `number`
- `y` → `number`

### FormaVector4

- `x` → `number`
- `y` → `number`
- `z` → `number`
- `w` → `number`

### FormaRotation

- `pitch` → `number`
- `yaw` → `number`
- `roll` → `number`

### FormaTransform

- `position` → `FormaVector3`
- `rotation` → `FormaRotation`
- `scale` → `FormaVector3`

### FormaColor

- `r` → `number`
- `g` → `number`
- `b` → `number`
- `a` → `number`

### FormaBounds

- `min` → `FormaVector3`
- `max` → `FormaVector3`

### FormaRaycastHit

- `point` → `FormaVector3`
- `normal` → `FormaVector3`
- `distance` → `number`
- `entity?` → `FormaEntityId`

### FormaError

- `code` → `string`
- `message` → `string`

### FormaPlayerInfo

- `id` → `FormaPlayerId`
- `name` → `string`
- `character?` → `FormaCharacterId`
- `transform` → `FormaTransform`
- `velocity` → `FormaVector3`

### FormaCharacterInfo

- `id` → `FormaCharacterId`
- `name` → `string`
- `body` → `FormaAssetId`
- `sliders` → `table<string,number>`
- `slots` → `table<string,FormaAssetId>`
- `revision?` → `integer`
- `layers?` → `FormaWearable[]`
- `hair?` → `FormaAssetId`
- `skin?` → `FormaAssetId`
- `eyes?` → `FormaAssetId`

### FormaBodySchema

- `ranges` → `table<string,FormaVector2>`
- `slots` → `string[]`

### FormaEntityInfo

- `id` → `FormaEntityId`
- `asset` → `FormaAssetId`
- `owner` → `FormaResourceId`
- `transform` → `FormaTransform`
- `metadata?` → `FormaPayload`
- `visible` → `boolean`
- `collision` → `boolean`
- `persistentId?` → `string`
- `parent?` → `FormaEntityLink`
- `velocity?` → `FormaVector3`
- `revision` → `integer`

### FormaLocation

- `id` → `string`
- `semantic` → `string`
- `transform` → `FormaTransform`
- `entity?` → `FormaEntityId`

### FormaWorldInfo

- `map` → `FormaMapId`
- `epoch` → `integer`
- `time` → `number`
- `weather` → `string`
- `bounds?` → `FormaBounds`
- `gravity?` → `FormaVector3`

### FormaMapInfo

- `id` → `FormaMapId`
- `title` → `string`
- `tags` → `string[]`
- `revision` → `string`

### FormaInteractionContext

- `player` → `FormaPlayerId`
- `phase` → `FormaPhase`
- `target` → `FormaEntityId`
- `slot?` → `integer`
- `reservation?` → `string`
- `action` → `string`

### FormaVehicleSeat

- `index` → `integer`
- `state` → `FormaSeatState`
- `player?` → `FormaPlayerId`

### FormaVehicleState

- `seats` → `FormaVehicleSeat[]`
- `speed` → `number`
- `engine` → `boolean`

### FormaDamageInfo

- `target` → `FormaEntityId`
- `amount` → `number`
- `source?` → `FormaPlayerId`
- `weapon?` → `FormaAssetId`
- `region?` → `string`
- `kind?` → `string`
- `instigator?` → `FormaEntityId`

### FormaScreenPoint

- `pixel` → `FormaVector2`
- `visible` → `boolean`

### FormaNetworkContext

- `sender?` → `FormaPlayerId`
- `requestId` → `string`

### FormaServerInfo

- `id` → `string`
- `name` → `string`
- `capacity` → `integer`
- `online` → `integer`

### FormaSessionInfo

- `id` → `string`
- `mode` → `FormaMode`
- `active` → `boolean`

### FormaTicket

- `status` → `FormaAdmission`
- `token?` → `string`
- `position?` → `integer`

### FormaRecord

- `revision` → `integer`
- `value?` → `FormaPayload`

### FormaKey

- `scope` → `FormaScope`
- `subject?` → `string`
- `name` → `string`

### FormaWrite

- `key` → `FormaKey`
- `revision` → `integer`
- `value` → `FormaPayload`

### FormaResponse

- `status` → `integer`
- `body` → `string`

### FormaRuntimeInfo

- `version` → `string`
- `mode` → `FormaMode`
- `features` → `table<string,string>`
- `role` → `FormaRole`

### FormaConfigRule

- `kind` → `string`
- `visibility` → `string`
- `required?` → `boolean`
- `min?` → `number`
- `max?` → `number`
- `items?` → `string`
- `enum?` → `string[]`
- `fallback?` → `FormaPayload`

### FormaAction

- `keyboard` → `string`
- `gamepad` → `string`

### FormaSchema

- `fields` → `table<string,FormaFieldKind>`

### FormaAssetInfo

- `id` → `FormaAssetId`
- `kind` → `string`
- `version` → `string`

### FormaEventReport

- `delivered` → `integer`
- `failed` → `integer`

### FormaReadiness

- `world` → `boolean`
- `player` → `boolean`
- `character` → `boolean`
- `epoch` → `integer`

### FormaResourceSummary

- `id` → `FormaResourceId`
- `version` → `string`
- `state` → `FormaResourceState`

### FormaMotionOptions

- `rate` → `number`
- `blendMs` → `integer`
- `loop` → `boolean`
- `layer` → `string`
- `section?` → `string`

### FormaActionOptions

- `label` → `string`
- `icon?` → `FormaAssetId`
- `holdMs` → `integer`
- `radius` → `number`
- `slots` → `integer`
- `defaultAction` → `boolean`
- `lineOfSight?` → `boolean`
- `participants?` → `integer`

### FormaDecal

- `image` → `FormaAssetId`
- `offset` → `FormaVector2`
- `scale` → `FormaVector2`
- `rotation` → `number`

### FormaDesign

- `template` → `FormaAssetId`
- `revision` → `string`
- `slot` → `string`
- `tint` → `FormaColor`
- `layers` → `FormaDecal[]`

### FormaVehicleControls

- `lights` → `boolean`
- `openDoors` → `integer[]`
- `paint` → `FormaColor`

### FormaAudioOptions

- `pitch` → `number`
- `loop` → `boolean`
- `fadeMs` → `integer`
- `category` → `string`

### FormaViewMetrics

- `size` → `FormaVector2`
- `dpiScale` → `number`

### FormaMapRequirement

- `semantic` → `string`
- `minimum` → `integer`
- `kind` → `string`

### FormaEntityPatch

- `visible` → `boolean`
- `collision` → `boolean`
- `metadata` → `FormaPayload`

### FormaGameState

- `phase` → `string`
- `revision` → `integer`
- `paused` → `boolean`

### FormaExperienceInfo

- `id` → `string`
- `version` → `string`
- `rootResources` → `FormaResourceId[]`
- `epoch` → `integer`

### FormaTimeInfo

- `monotonicMs` → `integer`
- `simulationMs` → `integer`
- `scale` → `number`

### FormaFeatureInfo

- `active` → `boolean`
- `provider?` → `FormaResourceId`
- `interfaceVersion` → `string`
- `fallback` → `boolean`
- `epoch` → `integer`

### FormaFeatureOffer

- `interfaceVersion` → `string`
- `profile?` → `FormaAssetId`

### FormaHookFilter

- `entity?` → `FormaEntityId`
- `player?` → `FormaPlayerId`

### FormaEventFilter

- `entity?` → `FormaEntityId`
- `player?` → `FormaPlayerId`
- `resource?` → `FormaResourceId`
- `zone?` → `string`
- `action?` → `string`
- `key?` → `string`

### FormaAvatarDraft

- `name` → `string`
- `body` → `FormaAssetId`
- `outfit?` → `FormaAssetId`

### FormaAvatarSave

- `id` → `FormaCharacterId`
- `revision` → `integer`
- `name` → `string`
- `outfit?` → `FormaAssetId`

### FormaLookPatch

- `hair?` → `FormaAssetId`
- `skin?` → `FormaAssetId`
- `eyes?` → `FormaAssetId`
- `sliders?` → `table<string,number>`
- `outfit?` → `FormaAssetId`

### FormaWearable

- `layer` → `integer`
- `slot` → `string`
- `item` → `FormaAssetId`
- `compatibleBodies` → `FormaAssetId[]`

### FormaAppearanceProfile

- `body` → `FormaAssetId`
- `rig` → `string`
- `hair` → `FormaAssetId[]`
- `skin` → `FormaAssetId[]`
- `eyes` → `FormaAssetId[]`
- `wearables` → `FormaWearable[]`
- `fallback` → `FormaAssetId`
- `outfits` → `FormaAssetId[]`
- `templates` → `FormaAssetId[]`
- `controller` → `FormaAssetId`

### FormaAttribute

- `base` → `number`
- `effective` → `number`
- `minimum` → `number`
- `maximum` → `number`
- `revision` → `integer`

### FormaAttributeChange

- `key` → `string`
- `operation` → `FormaModifierOp`
- `value` → `number`
- `durationMs` → `integer`

### FormaMotionProfile

- `mode` → `FormaMovementMode`
- `walk` → `number`
- `run` → `number`
- `sprint` → `number`
- `jumpSpeed` → `number`
- `acceleration` → `number`
- `braking` → `number`
- `gravityScale` → `number`
- `airControl` → `number`
- `friction` → `number`
- `stepHeight` → `number`
- `slopeDegrees` → `number`
- `facing` → `FormaFacing`
- `custom?` → `FormaAssetId`

### FormaPlaybackPatch

- `paused?` → `boolean`
- `rate?` → `number`
- `seconds?` → `number`
- `section?` → `string`
- `weight?` → `number`

### FormaPlaybackState

- `seconds` → `number`
- `duration` → `number`
- `paused` → `boolean`
- `layer` → `string`
- `rate` → `number`
- `section?` → `string`
- `weight` → `number`
- `looping` → `boolean`

### FormaIKGoal

- `chain` → `FormaIKChain`
- `target` → `FormaVector3`
- `weight` → `number`

### FormaBodyState

- `velocity` → `FormaVector3`
- `angularVelocity` → `FormaVector3`
- `mass` → `number`
- `linearDamping` → `number`
- `angularDamping` → `number`
- `simulated` → `boolean`
- `surface` → `FormaAssetId`
- `collisionProfile` → `FormaAssetId`

### FormaBodyOptions

- `mass` → `number`
- `linearDamping` → `number`
- `angularDamping` → `number`
- `simulated` → `boolean`
- `collisionProfile` → `FormaAssetId`

### FormaEntityLink

- `parent` → `FormaEntityId`
- `socket` → `string`
- `relative` → `FormaTransform`

### FormaMapRegion

- `id` → `string`
- `available` → `boolean`
- `bounds` → `FormaBounds`

### FormaWorldClock

- `hour` → `number`
- `daySeconds` → `number`

### FormaWeatherState

- `profile` → `FormaAssetId`
- `rain` → `number`
- `snow` → `number`
- `fog` → `number`
- `wind` → `FormaVector3`

### FormaLightState

- `exposure` → `number`
- `sun` → `FormaColor`
- `intensity` → `number`
- `ambient` → `FormaColor`

### FormaSweep

- `shape` → `FormaSweepKind`
- `origin` → `FormaVector3`
- `destination` → `FormaVector3`
- `rotation` → `FormaRotation`
- `halfExtents` → `FormaVector3`
- `profile` → `FormaAssetId`
- `ignore` → `FormaEntityId[]`
- `limit` → `integer`

### FormaSurfaceHit

- `hit` → `FormaRaycastHit`
- `surface` → `FormaAssetId`
- `blocking` → `boolean`

### FormaSpatialQuery

- `target` → `FormaEntityId`
- `action` → `string`

### FormaSlot

- `index` → `integer`
- `state` → `FormaSeatState`
- `occupant?` → `FormaPlayerId`
- `progress` → `number`

### FormaJointAction

- `asset` → `FormaAssetId`
- `participants` → `FormaPlayerId[]`
- `props` → `FormaEntityId[]`
- `rootMotion?` → `FormaRootMotion`

### FormaPrompt

- `label` → `string`
- `icon?` → `FormaAssetId`
- `progress` → `number`

### FormaVehicleSpec

- `class` → `FormaVehicleClass`
- `options` → `string[]`
- `seatCount` → `integer`
- `wheels` → `integer`
- `drive` → `FormaDriveKind`
- `profiles` → `FormaAssetId[]`

### FormaWheelState

- `index` → `integer`
- `contact` → `boolean`
- `compression` → `number`
- `wear` → `number`

### FormaTelemetry

- `rpm` → `number`
- `gear` → `integer`
- `wheels` → `FormaWheelState[]`
- `integrity` → `number`

### FormaEquipmentPatch

- `windows?` → `integer[]`
- `indicators?` → `FormaIndicator`
- `hornMs?` → `integer`
- `siren?` → `boolean`
- `livery?` → `FormaAssetId`

### FormaHandling

- `mass` → `number`
- `torque` → `number`
- `steering` → `number`
- `brakeForce` → `number`
- `suspension` → `number`
- `tyreFriction` → `number`
- `traction` → `number`
- `drive` → `FormaDriveKind`
- `gears` → `number[]`
- `centerOfMass` → `FormaVector3`

### FormaWeaponState

- `asset` → `FormaAssetId`
- `magazine` → `integer`
- `capacity` → `integer`
- `reserve` → `integer`
- `mode` → `string`
- `reloading` → `boolean`
- `projectile?` → `FormaAssetId`

### FormaWeaponOptions

- `mode` → `string`
- `recoil` → `FormaAssetId`
- `spread` → `FormaAssetId`
- `projectile?` → `FormaAssetId`
- `attachments` → `FormaAssetId[]`
- `skin?` → `FormaAssetId`

### FormaDamageRequest

- `amount` → `number`
- `kind` → `string`
- `hit?` → `FormaVector3`

### FormaVitalState

- `current` → `number`
- `maximum` → `number`
- `life` → `FormaLifeState`

### FormaBehaviourOrder

- `kind` → `FormaOrderKind`
- `target?` → `FormaEntityId`
- `route?` → `FormaVector3[]`
- `action?` → `string`
- `distance?` → `number`

### FormaSense

- `source` → `FormaEntityId`
- `point` → `FormaVector3`
- `strength` → `number`
- `sense` → `string`

### FormaAgentProfile

- `behaviour` → `FormaAssetId`
- `faction` → `string`
- `perception` → `FormaAssetId`
- `crowd` → `FormaAssetId`

### FormaDrawText

- `text` → `string`
- `point` → `FormaVector2`
- `color` → `FormaColor`
- `size` → `number`

### FormaDrawLine

- `start` → `FormaVector2`
- `finish` → `FormaVector2`
- `color` → `FormaColor`
- `width` → `number`

### FormaDrawRect

- `origin` → `FormaVector2`
- `size` → `FormaVector2`
- `color` → `FormaColor`

### FormaDrawSprite

- `asset` → `FormaAssetId`
- `origin` → `FormaVector2`
- `size` → `FormaVector2`
- `tint` → `FormaColor`

### FormaWorldLabel

- `text` → `string`
- `position` → `FormaVector3`
- `range` → `number`

### FormaMapPin

- `point` → `FormaVector3`
- `icon` → `FormaAssetId`
- `label` → `string`

### FormaDisplaySurface

- `entity` → `FormaEntityId`
- `socket` → `string`
- `size` → `FormaVector2`
- `interactive` → `boolean`

### FormaCameraKey

- `pose` → `FormaTransform`
- `fov` → `number`
- `timeMs` → `integer`

### FormaAudioPatch

- `paused?` → `boolean`
- `pitch?` → `number`
- `gain?` → `number`
- `fadeMs?` → `integer`
- `attenuation?` → `FormaAssetId`

### FormaChannelState

- `channel` → `string`
- `speaking` → `boolean`

### FormaMediaTarget

- `surface?` → `FormaDisplaySurface`
- `view?` → `FormaUIHandle`

### FormaLocalSetting

- `key` → `string`
- `value` → `FormaPayload`
- `revision` → `integer`

### FormaLightComponent

- `color` → `FormaColor`
- `intensity` → `number`
- `range` → `number`

### FormaMeshComponent

- `mesh` → `FormaAssetId`
- `material?` → `FormaAssetId`

### FormaRigComponent

- `mesh` → `FormaAssetId`
- `rig` → `FormaAssetId`
- `pose` → `FormaAssetId`

### FormaSourceComponent

- `clip` → `FormaAssetId`
- `attenuation` → `FormaAssetId`

### FormaLensComponent

- `fov` → `number`
- `offset` → `FormaTransform`

### FormaVolumeComponent

- `halfExtents` → `FormaVector3`
- `profile` → `FormaAssetId`

### FormaTriggerComponent

- `radius` → `number`
- `tag` → `string`

### FormaInteractionComponent

- `profile` → `FormaAssetId`
- `action` → `string`

### FormaParticleComponent

- `effect` → `FormaAssetId`
- `loop` → `boolean`

### FormaMotionComponent

- `profile` → `FormaAssetId`

### FormaStatsComponent

- `schema` → `FormaAssetId`

### FormaVitalComponent

- `maximum` → `number`
- `initial` → `number`

### FormaObstacleComponent

- `extent` → `FormaVector3`
- `cost` → `number`

### FormaAuthorityInfo

- `controller?` → `FormaPlayerId`
- `epoch` → `integer`
- `authoritative` → `boolean`

### FormaRouteInfo

- `destination` → `FormaDestination`
- `map` → `FormaMapId`
- `revision` → `string`
- `accepting` → `boolean`

### FormaFocusAction

- `id` → `string`
- `label` → `string`
- `icon?` → `FormaAssetId`
- `holdMs` → `integer`
- `available` → `boolean`
- `defaultAction` → `boolean`

### FormaFocusTarget

- `revision` → `integer`
- `entity?` → `FormaEntityId`
- `actions` → `FormaFocusAction[]`
- `distance?` → `number`
- `active?` → `string`
- `progress` → `number`

### FormaComponentInfo

- `handle` → `FormaComponentHandle`
- `kind` → `FormaComponentKind`
- `revision` → `integer`
- `enabled` → `boolean`
- `config` → `FormaComponentConfig`

### FormaComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaComponentConfig`

### FormaPawnControl

- `player` → `FormaPlayerId`
- `pawn?` → `FormaEntityId`
- `controller?` → `FormaAssetId`
- `spectator?` → `FormaEntityId`
- `epoch` → `integer`
- `restricted` → `FormaControl[]`

### FormaOutfit

- `body` → `FormaAssetId`
- `revision` → `integer`
- `layers` → `FormaWearable[]`
- `designs` → `FormaDesign[]`

### FormaOutfitChange

- `name` → `string`
- `revision` → `integer`
- `outfit` → `FormaOutfit`

### FormaSavedOutfit

- `name` → `string`
- `revision` → `integer`
- `outfit` → `FormaOutfit`

### FormaDesignTemplate

- `id` → `FormaAssetId`
- `revision` → `string`
- `slot` → `string`
- `bodies` → `FormaAssetId[]`
- `images` → `FormaAssetId[]`
- `maxLayers` → `integer`

### FormaMotionState

- `mode` → `FormaMovementMode`
- `grounded` → `boolean`
- `velocity` → `FormaVector3`
- `epoch` → `integer`
- `supported` → `FormaMovementMode[]`
- `traversing` → `boolean`

### FormaTraversal

- `mode` → `FormaMovementMode`
- `target` → `FormaVector3`
- `profile` → `FormaAssetId`

### FormaClipInfo

- `id` → `FormaAssetId`
- `seconds` → `number`
- `rig` → `string`
- `sections` → `string[]`
- `layers` → `string[]`
- `cues` → `string[]`
- `rootMotion` → `boolean`

### FormaAnimationTrack

- `asset` → `FormaAssetId`
- `task` → `FormaTaskHandle`
- `state` → `FormaPlaybackState`

### FormaRegionPage

- `regions` → `FormaMapRegion[]`
- `next?` → `string`

### FormaClimate

- `clock` → `FormaWorldClock`
- `weather` → `FormaWeatherState`
- `lighting` → `FormaLightState`
- `gravity` → `FormaVector3`
- `revision` → `integer`

### FormaInstanceInfo

- `id` → `string`
- `map` → `FormaMapId`
- `members` → `FormaPlayerId[]`
- `capacity` → `integer`

### FormaVehicleSystems

- `engine` → `boolean`
- `lights` → `boolean`
- `openDoors` → `integer[]`
- `openWindows` → `integer[]`
- `indicators` → `FormaIndicator`
- `siren` → `boolean`
- `paint` → `FormaColor`
- `livery?` → `FormaAssetId`
- `systems` → `FormaVehicleSystemsPatch`

### FormaFlightControls

- `gearDown?` → `boolean`
- `flaps?` → `number`
- `rotor?` → `number`

### FormaMarineControls

- `anchor?` → `boolean`
- `trim?` → `number`

### FormaDriveAssist

- `assist?` → `number`
- `differentialLock?` → `boolean`

### FormaVehicleSystemsPatch

- `flight?` → `FormaFlightControls`
- `marine?` → `FormaMarineControls`
- `ground?` → `FormaDriveAssist`

### FormaSquadOrder

- `agents` → `FormaEntityId[]`
- `order` → `FormaBehaviourOrder`
- `spacing` → `number`

### FormaAgentState

- `behaviour` → `FormaAssetId`
- `faction` → `string`
- `order?` → `FormaOrderKind`
- `target?` → `FormaEntityId`
- `moving` → `boolean`

### FormaPathOptions

- `profile` → `FormaAssetId`
- `radius` → `number`
- `avoid` → `FormaAssetId[]`

### FormaWidget

- `id` → `string`
- `kind` → `FormaWidgetKind`
- `parent?` → `string`
- `text?` → `string`
- `image?` → `FormaAssetId`
- `value?` → `number`
- `enabled?` → `boolean`
- `weight?` → `number`

### FormaLayout

- `title` → `string`
- `elements` → `FormaWidget[]`

### FormaWidgetChange

- `id` → `string`
- `text?` → `string`
- `image?` → `FormaAssetId`
- `value?` → `number`
- `enabled?` → `boolean`

### FormaWidgetEvent

- `id` → `string`
- `value?` → `number`
- `text?` → `string`

### FormaViewState

- `ready` → `boolean`
- `visible` → `boolean`
- `focused` → `boolean`
- `size` → `FormaVector2`

### FormaCameraState

- `pose` → `FormaTransform`
- `fov` → `number`
- `active` → `boolean`
- `target?` → `FormaEntityId`
- `id` → `string`

### FormaSoundState

- `clip` → `FormaAssetId`
- `seconds` → `number`
- `duration` → `number`
- `paused` → `boolean`
- `loop` → `boolean`
- `gain` → `number`
- `pitch` → `number`
- `category` → `string`

### FormaPlaylist

- `clips` → `FormaAssetId[]`
- `loop` → `boolean`
- `crossfadeMs` → `integer`
- `category` → `string`

### FormaPageRequest

- `scope` → `FormaScope`
- `subject?` → `string`
- `prefix` → `string`
- `limit` → `integer`
- `cursor?` → `string`

### FormaKeyRow

- `key` → `FormaKey`
- `revision` → `integer`

### FormaKeyPage

- `entries` → `FormaKeyRow[]`
- `next?` → `string`

### FormaCheckpoint

- `id` → `string`
- `schema` → `integer`
- `revision` → `integer`

### FormaLobbyQuery

- `mode` → `string`
- `region` → `string`
- `maxPingMs` → `integer`

### FormaLobby

- `id` → `string`
- `name` → `string`
- `map` → `FormaMapId`
- `online` → `integer`
- `capacity` → `integer`
- `pingMs` → `integer`

### FormaStateRecord

- `value` → `FormaPayload`
- `revision` → `integer`

### FormaAudience

- `players` → `FormaPlayerId[]`
- `revision` → `integer`

### FormaAssetQuery

- `kind` → `string`
- `prefix` → `string`
- `limit` → `integer`
- `cursor?` → `string`

### FormaAssetPage

- `entries` → `FormaAssetInfo[]`
- `next?` → `string`

### FormaInputState

- `binding` → `FormaAction`
- `active` → `boolean`
- `value` → `number`

### FormaFeatureState

- `slot` → `FormaFeatureSlot`
- `info` → `FormaFeatureInfo`

### FormaMapPage

- `entries` → `FormaMapInfo[]`
- `next?` → `string`

### FormaCombatState

- `weapon?` → `FormaAssetId`
- `cooldownMs` → `integer`
- `aiming` → `boolean`

### FormaBodyPage

- `profiles` → `FormaAppearanceProfile[]`
- `next?` → `string`

### FormaDamageOutcome

- `damage` → `FormaDamageInfo`
- `before` → `FormaVitalState`
- `after` → `FormaVitalState`

### FormaLocalPose

- `pose` → `FormaTransform`
- `visible` → `boolean`

### FormaApplicationSuspendingEvent

- `state` → `string`

### FormaExperienceLoadedEvent

- `experience` → `string`
- `epoch` → `integer`

### FormaResourceChangedEvent

- `resource` → `FormaResourceId`
- `state` → `FormaResourceState`

### FormaDependencyChangedEvent

- `resource` → `FormaResourceId`
- `state` → `FormaResourceState`

### FormaWorldReadyEvent

- `map` → `FormaMapId`
- `epoch` → `integer`

### FormaMapChangedEvent

- `map` → `FormaMapId`
- `epoch` → `integer`

### FormaPlayerJoinedEvent

- `player` → `FormaPlayerId`

### FormaPlayerLeftEvent

- `player` → `FormaPlayerId`
- `reason` → `string`

### FormaCharacterSelectedEvent

- `player` → `FormaPlayerId`
- `character` → `FormaCharacterId`

### FormaCharacterSpawnedEvent

- `player` → `FormaPlayerId`
- `entity` → `FormaEntityId`

### FormaMovementChangedEvent

- `entity` → `FormaEntityId`
- `mode` → `FormaMovementMode`

### FormaAnimationNotifyEvent

- `entity` → `FormaEntityId`
- `clip` → `FormaAssetId`
- `cue` → `string`

### FormaClothingChangedEvent

- `player` → `FormaPlayerId`
- `slot` → `string`
- `revision` → `integer`

### FormaHealthChangedEvent

- `entity` → `FormaEntityId`
- `current` → `number`
- `maximum` → `number`
- `player?` → `FormaPlayerId`

### FormaDamageAppliedEvent

- `entity` → `FormaEntityId`
- `hit` → `FormaDamageInfo`

### FormaHealthDiedEvent

- `entity` → `FormaEntityId`
- `source?` → `FormaEntityId`
- `player?` → `FormaPlayerId`

### FormaEntityCreatedEvent

- `entity` → `FormaEntityId`
- `asset` → `FormaAssetId`

### FormaEntityDestroyedEvent

- `entity` → `FormaEntityId`

### FormaStreamingChangedEvent

- `region` → `string`
- `available` → `boolean`

### FormaPhysicsContactEvent

- `entity` → `FormaEntityId`
- `other?` → `FormaEntityId`
- `point` → `FormaVector3`

### FormaInteractionChangedEvent

- `entity` → `FormaEntityId`
- `player` → `FormaPlayerId`
- `phase` → `FormaPhase`
- `slot` → `integer`
- `action` → `string`

### FormaZoneEnteredEvent

- `zone` → `string`
- `player` → `FormaPlayerId`

### FormaZoneExitedEvent

- `zone` → `string`
- `player` → `FormaPlayerId`

### FormaVehicleSeatEvent

- `entity` → `FormaEntityId`
- `seat` → `integer`
- `state` → `FormaSeatState`

### FormaWeaponFiredEvent

- `entity` → `FormaEntityId`
- `asset` → `FormaAssetId`

### FormaInputActionEvent

- `action` → `string`
- `phase` → `FormaInputPhase`
- `value` → `number`

### FormaCameraChangedEvent

- `active` → `boolean`

### FormaUiFocusEvent

- `focused` → `boolean`
- `view` → `string`

### FormaSessionChangedEvent

- `active` → `boolean`
- `mode` → `FormaMode`

### FormaConnectionChangedEvent

- `status` → `FormaAdmission`

### FormaStorageCommittedEvent

- `key` → `FormaKey`
- `revision` → `integer`

### FormaTravelCompletedEvent

- `player` → `FormaPlayerId`
- `destination` → `FormaDestination`

### FormaAiFinishedEvent

- `entity` → `FormaEntityId`
- `order` → `FormaOrderKind`
- `reached` → `boolean`

### FormaExperienceStoppingEvent

- `experience` → `string`
- `epoch` → `integer`

### FormaResourceFailedEvent

- `resource` → `FormaResourceId`
- `code` → `string`

### FormaCharacterRemovedEvent

- `player` → `FormaPlayerId`
- `character` → `FormaCharacterId`

### FormaAnimationEndedEvent

- `entity` → `FormaEntityId`
- `clip` → `FormaAssetId`
- `cancelled` → `boolean`

### FormaVehicleDamagedEvent

- `entity` → `FormaEntityId`
- `integrity` → `number`

### FormaWeaponReloadedEvent

- `entity` → `FormaEntityId`
- `magazine` → `integer`

### FormaInteractionProgressEvent

- `entity` → `FormaEntityId`
- `progress` → `number`
- `action` → `string`
- `revision` → `integer`

### FormaUiReadyEvent

- `view` → `string`

### FormaTravelFailedEvent

- `player` → `FormaPlayerId`
- `code` → `string`

### FormaApplicationResumedEvent

- `epoch` → `integer`

### FormaExperienceFailedEvent

- `code` → `string`

### FormaWorldLeavingEvent

- `epoch` → `integer`
- `map` → `FormaMapId`

### FormaPlayerPossessedEvent

- `player` → `FormaPlayerId`
- `entity` → `FormaEntityId`
- `epoch` → `integer`

### FormaPlayerReleasedEvent

- `player` → `FormaPlayerId`
- `entity` → `FormaEntityId`
- `epoch` → `integer`

### FormaCharacterCreatedEvent

- `player` → `FormaPlayerId`
- `character` → `FormaCharacterId`

### FormaCharacterSavedEvent

- `player` → `FormaPlayerId`
- `character` → `FormaCharacterId`
- `revision` → `integer`

### FormaCharacterDeletedEvent

- `player` → `FormaPlayerId`
- `character` → `FormaCharacterId`

### FormaAppearanceChangedEvent

- `player` → `FormaPlayerId`
- `revision` → `integer`

### FormaAttributeChangedEvent

- `entity` → `FormaEntityId`
- `key` → `string`
- `effective` → `number`
- `revision` → `integer`

### FormaMotionLandedEvent

- `entity` → `FormaEntityId`
- `point` → `FormaVector3`

### FormaMotionCorrectedEvent

- `entity` → `FormaEntityId`
- `epoch` → `integer`
- `velocity` → `FormaVector3`

### FormaRagdollChangedEvent

- `entity` → `FormaEntityId`
- `active` → `boolean`

### FormaEntityEnteredEvent

- `entity` → `FormaEntityId`

### FormaEntityLeftEvent

- `entity` → `FormaEntityId`

### FormaEntityMetadataEvent

- `entity` → `FormaEntityId`
- `revision` → `integer`

### FormaComponentChangedEvent

- `entity` → `FormaEntityId`
- `kind` → `FormaComponentKind`
- `revision` → `integer`
- `removed` → `boolean`

### FormaAttachmentChangedEvent

- `entity` → `FormaEntityId`
- `parent?` → `FormaEntityId`

### FormaInteractionFocusEvent

- `target` → `FormaFocusTarget`

### FormaInteractionAvailableEvent

- `entity` → `FormaEntityId`
- `action` → `string`
- `enabled` → `boolean`

### FormaVehicleEngineEvent

- `entity` → `FormaEntityId`
- `running` → `boolean`

### FormaVehicleSystemsEvent

- `entity` → `FormaEntityId`
- `state` → `FormaVehicleSystems`

### FormaWeaponEquippedEvent

- `entity` → `FormaEntityId`
- `asset?` → `FormaAssetId`

### FormaHealthRecoveredEvent

- `entity` → `FormaEntityId`
- `current` → `number`

### FormaInputReboundEvent

- `action` → `string`
- `binding` → `FormaAction`

### FormaCameraRestoredEvent

- `active` → `boolean`

### FormaUiClosedEvent

- `view` → `string`

### FormaAudioEndedEvent

- `clip` → `FormaAssetId`
- `cancelled` → `boolean`

### FormaVoiceChangedEvent

- `player` → `FormaPlayerId`
- `speaking` → `boolean`

### FormaNetworkDisconnectedEvent

- `reason` → `string`

### FormaStateDeletedEvent

- `key` → `string`
- `revision` → `integer`

### FormaInstanceChangedEvent

- `player` → `FormaPlayerId`
- `instance` → `string`

### FormaStorageDeletedEvent

- `key` → `FormaKey`
- `revision` → `integer`

### FormaTravelStartedEvent

- `player` → `FormaPlayerId`
- `destination` → `FormaDestination`

### FormaFeatureChangedEvent

- `slot` → `FormaFeatureSlot`
- `info` → `FormaFeatureInfo`

### FormaGameChangedEvent

- `state` → `FormaGameState`

### FormaWeatherChangedEvent

- `revision` → `integer`

### FormaAiPerceivedEvent

- `entity` → `FormaEntityId`
- `stimulus` → `FormaSense`

### FormaCharacterSpawnInput

- `player` → `FormaPlayerId`
- `character` → `FormaCharacterId`
- `profile` → `FormaAssetId`

### FormaCharacterSpawnDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaCharacterSpawnPatch`

### FormaCharacterSpawnPatch

- `profile?` → `FormaAssetId`

### FormaCharacterRespawnInput

- `player` → `FormaPlayerId`
- `spawn` → `string`

### FormaCharacterRespawnDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaCharacterRespawnPatch`

### FormaCharacterRespawnPatch

- `spawn?` → `string`

### FormaDamageApplyInput

- `entity` → `FormaEntityId`
- `source?` → `FormaEntityId`
- `amount` → `number`
- `kind` → `string`
- `player?` → `FormaPlayerId`

### FormaDamageApplyDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaDamageApplyPatch`

### FormaDamageApplyPatch

- `amount?` → `number`

### FormaHealthChangeInput

- `entity` → `FormaEntityId`
- `player?` → `FormaPlayerId`
- `value` → `number`
- `maximum` → `number`

### FormaHealthChangeDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaHealthChangePatch`

### FormaHealthChangePatch

- `value?` → `number`

### FormaVehicleEnterInput

- `player` → `FormaPlayerId`
- `entity` → `FormaEntityId`
- `seat` → `integer`

### FormaVehicleEnterDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaVehicleEnterPatch`

### FormaVehicleEnterPatch

- `seat?` → `integer`

### FormaVehicleExitInput

- `player` → `FormaPlayerId`
- `entity` → `FormaEntityId`

### FormaVehicleExitDecision

- `action` → `FormaHookAction`

### FormaInteractionBeginInput

- `entity` → `FormaEntityId`
- `player` → `FormaPlayerId`
- `action` → `string`

### FormaInteractionBeginDecision

- `action` → `FormaHookAction`

### FormaInteractionCompleteInput

- `entity` → `FormaEntityId`
- `player` → `FormaPlayerId`
- `action` → `string`

### FormaInteractionCompleteDecision

- `action` → `FormaHookAction`

### FormaEntityCreateInput

- `asset` → `FormaAssetId`
- `transform` → `FormaTransform`

### FormaEntityCreateDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaEntityCreatePatch`

### FormaEntityCreatePatch

- `transform?` → `FormaTransform`

### FormaEntityDestroyInput

- `entity` → `FormaEntityId`

### FormaEntityDestroyDecision

- `action` → `FormaHookAction`

### FormaWeaponEquipInput

- `player` → `FormaPlayerId`
- `asset` → `FormaAssetId`

### FormaWeaponEquipDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaWeaponEquipPatch`

### FormaWeaponEquipPatch

- `asset?` → `FormaAssetId`

### FormaMovementChangeInput

- `player` → `FormaPlayerId`
- `mode` → `FormaMovementMode`

### FormaMovementChangeDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaMovementChangePatch`

### FormaMovementChangePatch

- `mode?` → `FormaMovementMode`

### FormaCameraChangeInput

- `durationMs` → `integer`
- `camera` → `string`

### FormaCameraChangeDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaCameraChangePatch`

### FormaCameraChangePatch

- `durationMs?` → `integer`

### FormaPlayerPossessInput

- `player` → `FormaPlayerId`
- `entity` → `FormaEntityId`
- `profile` → `FormaAssetId`

### FormaPlayerPossessDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaPlayerPossessPatch`

### FormaPlayerPossessPatch

- `profile?` → `FormaAssetId`

### FormaPlayerTeleportInput

- `player` → `FormaPlayerId`
- `transform` → `FormaTransform`

### FormaPlayerTeleportDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaPlayerTeleportPatch`

### FormaPlayerTeleportPatch

- `transform?` → `FormaTransform`

### FormaClothingEquipInput

- `player` → `FormaPlayerId`
- `slot` → `string`
- `asset` → `FormaAssetId`

### FormaClothingEquipDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaClothingEquipPatch`

### FormaClothingEquipPatch

- `asset?` → `FormaAssetId`

### FormaAppearanceApplyInput

- `player` → `FormaPlayerId`
- `revision` → `integer`

### FormaAppearanceApplyDecision

- `action` → `FormaHookAction`

### FormaAttributeSetInput

- `entity` → `FormaEntityId`
- `key` → `string`
- `value` → `number`

### FormaAttributeSetDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaAttributeSetPatch`

### FormaAttributeSetPatch

- `value?` → `number`

### FormaVehicleEngineInput

- `entity` → `FormaEntityId`
- `running` → `boolean`

### FormaVehicleEngineDecision

- `action` → `FormaHookAction`

### FormaWeaponFireInput

- `player` → `FormaPlayerId`
- `direction` → `FormaVector3`

### FormaWeaponFireDecision

- `action` → `FormaHookAction`

### FormaWeaponReloadInput

- `entity` → `FormaEntityId`

### FormaWeaponReloadDecision

- `action` → `FormaHookAction`

### FormaMovementTraverseInput

- `entity` → `FormaEntityId`
- `mode` → `FormaMovementMode`
- `target` → `FormaVector3`

### FormaMovementTraverseDecision

- `action` → `FormaHookAction`

### FormaEntityTransformInput

- `entity` → `FormaEntityId`
- `transform` → `FormaTransform`

### FormaEntityTransformDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaEntityTransformPatch`

### FormaEntityTransformPatch

- `transform?` → `FormaTransform`

### FormaWorldTransitionInput

- `map` → `FormaMapId`
- `spawn` → `string`

### FormaWorldTransitionDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaWorldTransitionPatch`

### FormaWorldTransitionPatch

- `spawn?` → `string`

### FormaAiOrderInput

- `entity` → `FormaEntityId`
- `kind` → `FormaOrderKind`

### FormaAiOrderDecision

- `action` → `FormaHookAction`

### FormaStaticMeshComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaMeshComponent`

### FormaSkeletalMeshComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaRigComponent`

### FormaLightComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaLightComponent`

### FormaAudioSourceComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaSourceComponent`

### FormaCameraComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaLensComponent`

### FormaCollisionComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaVolumeComponent`

### FormaTriggerComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaTriggerComponent`

### FormaInteractionComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaInteractionComponent`

### FormaParticleComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaParticleComponent`

### FormaPhysicsComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaBodyOptions`

### FormaMovementComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaMotionComponent`

### FormaAttributesComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaStatsComponent`

### FormaHealthComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaVitalComponent`

### FormaNavigationObstacleComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaObstacleComponent`

### FormaHookDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaCharacterSpawnPatch|FormaCharacterRespawnPatch|FormaDamageApplyPatch|FormaHealthChangePatch|FormaVehicleEnterPatch|FormaEntityCreatePatch|FormaWeaponEquipPatch|FormaMovementChangePatch|FormaCameraChangePatch|FormaPlayerPossessPatch|FormaPlayerTeleportPatch|FormaClothingEquipPatch|FormaAttributeSetPatch|FormaEntityTransformPatch|FormaWorldTransitionPatch`

### FormaResourcesGetDependenciesResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaResourceId[]`

### FormaResourcesGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaResourceSummary`

### FormaResourcesOnDependencyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaCommandsSuggestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string[]`

### FormaAssetsGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAssetInfo`

### FormaAssetsLoadCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAssetHandle`

### FormaAssetsLoadResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAssetsListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAssetPage`

### FormaEventsOnResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaEventsOnceResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaEventsEmitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEventReport`

### FormaEventsPublishResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaEventsSubscribeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaExportsHasResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaExportsRequestCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `table|nil`

### FormaExportsRequestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaTimersSetTimeoutResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTimerHandle`

### FormaTimersSetIntervalResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTimerHandle`

### FormaTimersIsActiveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaConfigGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPayload`

### FormaConfigHasResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaPermissionsHasResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaRuntimeGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRuntimeInfo`

### FormaRuntimeHasCapabilityResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaRuntimeOnReadinessResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaTasksDeferResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaLocalizationGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaGameGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaGameState`

### FormaGameSetPhaseResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaGameState`

### FormaExperienceGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaExperienceInfo`

### FormaTimeGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTimeInfo`

### FormaTimeSetScaleResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaFeaturesGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaFeatureInfo`

### FormaFeaturesRegisterResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaFeaturesListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaFeatureState[]`

### FormaNativeEventsSubscribeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaHooksBeforeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaHookHandle`

### FormaHooksAfterResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaHookHandle`

### FormaHooksReplaceResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaHookHandle`

### FormaControlsRestrictResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaControlsGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPawnControl`

### FormaAttributesGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAttribute`

### FormaAttributesSetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAttribute`

### FormaAttributesModifyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaIKSetTargetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaRagdollRecoverCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaRagdollRecoverResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaComponentsAddResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaComponentHandle`

### FormaComponentsListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaComponentInfo[]`

### FormaComponentsGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaComponentInfo`

### FormaComponentsUpdateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaComponentInfo`

### FormaTagsGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string[]`

### FormaTagsAddResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaWeatherTransitionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaLightingApplyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaStreamingGetRegionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaMapRegion`

### FormaStreamingRequestCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaStreamingRequestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStreamingListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRegionPage`

### FormaInteriorsEnterCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaInteriorsEnterResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaMathDistanceResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `number`

### FormaMathNormalizeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector3`

### FormaMathConvertResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector3`

### FormaMathInterpolateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTransform`

### FormaMathDirectionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector3`

### FormaPromptsShowResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaVehicleHandlingGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaHandling`

### FormaVehicleHandlingApplyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaDrawingSubmitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaMapUIPinResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaMapUIRouteResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaCinematicsPlayCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaCinematicsPlayResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaMediaPlayCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaMediaPlayResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaSettingsGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaLocalSetting`

### FormaSettingsSetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaLocalSetting`

### FormaStorageReadCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRecord`

### FormaStorageReadResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageWriteCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRecord`

### FormaStorageWriteResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageTransactionCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRecord[]`

### FormaStorageTransactionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageMigrateCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaStorageMigrateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageListCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaKeyPage`

### FormaStorageListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageDeleteCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaStorageDeleteResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageCheckpointCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCheckpoint`

### FormaStorageCheckpointResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageRestoreCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaStorageRestoreResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageGetRevisionCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaStorageGetRevisionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaDatabaseExecuteCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `table[]`

### FormaDatabaseExecuteResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaFilesReadCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaFilesReadResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaFilesWriteCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaFilesWriteResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaFilesListCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string[]`

### FormaFilesListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaFilesDeleteCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaFilesDeleteResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaSecretsGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSecretHandle`

### FormaHTTPRequestCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaResponse`

### FormaHTTPRequestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaJSONEncodeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaJSONDecodeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPayload`

### FormaVehiclesCreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaVehiclesGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVehicleState`

### FormaVehiclesGetSpecResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVehicleSpec`

### FormaVehiclesTelemetryResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTelemetry`

### FormaVehiclesGetSystemsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVehicleSystems`

### FormaWeaponsGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaWeaponState`

### FormaWeaponsReloadCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaWeaponState`

### FormaWeaponsReloadResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaWeaponsGetCombatResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCombatState`

### FormaDamageOnHitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaDamageApplyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaDamageInfo`

### FormaDamageResolveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaDamageOutcome`

### FormaAIMoveCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaAIMoveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAISpawnResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaAIOrderCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaAIOrderResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAIPerceptionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSense[]`

### FormaAISetRelationResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaAIGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAgentState`

### FormaAIOrderGroupCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaAIOrderGroupResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAudioPlayResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSoundHandle`

### FormaAudioPlayLoopResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSoundHandle`

### FormaAudioPlayLocalResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSoundHandle`

### FormaAudioAttachResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSoundHandle`

### FormaAudioSetGroupResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaAudioGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSoundState`

### FormaAudioPlaylistResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSoundHandle`

### FormaEffectsPlayResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaEffectsAttachResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaMaterialsSetTextureResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaTexturesComposeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTextureHandle`

### FormaAttachmentsGetParentResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityLink`

### FormaAttachmentsBindResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaNetworkOnResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaNetworkRequestCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `table|nil`

### FormaNetworkRequestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaServerGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaServerInfo`

### FormaServerOnConnectionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaSessionGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSessionInfo`

### FormaSessionOnChangeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaSessionSearchCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaLobby[]`

### FormaSessionSearchResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaSessionJoinCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSessionInfo`

### FormaSessionJoinResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaSessionLeaveCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaSessionLeaveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaReplicationGetAuthorityResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAuthorityInfo`

### FormaReplicationGetAudienceResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAudience`

### FormaStateSubscribeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaStateGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaStateRecord`

### FormaInstancesCreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInstanceHandle`

### FormaInstancesGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInstanceInfo`

### FormaPlayerGetLocalResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerHandle`

### FormaPlayerGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerInfo`

### FormaPlayerGetPawnResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaPlayerPossessCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaPlayerPossessResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaPlayerSpectateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaPlayerGetIdResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerId`

### FormaPlayersListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerId[]`

### FormaPlayersFindResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerHandle`

### FormaCharacterSelectCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCharacterInfo`

### FormaCharacterSelectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaCharacterGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCharacterInfo`

### FormaCharacterRespawnCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerHandle`

### FormaCharacterRespawnResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaCharacterCreateCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCharacterInfo`

### FormaCharacterCreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaCharacterListCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCharacterInfo[]`

### FormaCharacterListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaCharacterSaveCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCharacterInfo`

### FormaCharacterSaveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaCharacterGetSavedCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCharacterInfo`

### FormaCharacterGetSavedResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaCharacterDeleteCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaCharacterDeleteResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAppearanceGetSchemaResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaBodySchema`

### FormaAppearanceGetProfileResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAppearanceProfile`

### FormaAppearanceApplyCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaAppearanceApplyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAppearanceListBodiesResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaBodyPage`

### FormaClothingIsCompatibleResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaClothingValidateDesignResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaDesign`

### FormaClothingGetOutfitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaOutfit`

### FormaClothingGetTemplateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaDesignTemplate`

### FormaClothingSaveOutfitCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSavedOutfit`

### FormaClothingSaveOutfitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaClothingListOutfitsCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSavedOutfit[]`

### FormaClothingListOutfitsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaClothingApplyOutfitCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaOutfit`

### FormaClothingApplyOutfitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaClothingDeleteOutfitCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaClothingDeleteOutfitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAnimationPlayCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaAnimationPlayResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAnimationPlayMontageCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaAnimationPlayMontageResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAnimationControlResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlaybackState`

### FormaAnimationGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlaybackState`

### FormaAnimationSetPoseResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaAnimationPlayOnCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaAnimationPlayOnResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAnimationGetClipResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaClipInfo`

### FormaAnimationListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAnimationTrack[]`

### FormaMovementModifyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaMovementGetProfileResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaMotionProfile`

### FormaMovementApplyProfileResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaMovementGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaMotionState`

### FormaMovementTraverseCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaMotionState`

### FormaMovementTraverseResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaHealthGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `number`

### FormaHealthGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVitalState`

### FormaInputRegisterResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaInputPushContextResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaInputGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInputState`

### FormaCameraCreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCameraHandle`

### FormaCameraAttachResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaCameraEffectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaCameraGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCameraState`

### FormaVoiceActivityResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaChannelState`

### FormaVoiceEffectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaIdentityResolveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaConnectionsIsAllowedCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaConnectionsIsAllowedResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaConnectionsRequestCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTicket`

### FormaConnectionsRequestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaConnectionsOnRequestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaTravelTransferCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaTravelTransferResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaTravelResolveCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRouteInfo`

### FormaTravelResolveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaUIConfirmCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaUIConfirmResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaUISelectCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaUISelectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaUIProgressResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaUIHandle`

### FormaUIFocusResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaUICreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaUIHandle`

### FormaUIGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaViewState`

### FormaUIIdentifyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaScreenGetSizeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector2`

### FormaScreenProjectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaScreenPoint`

### FormaScreenGetMetricsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaViewMetrics`

### FormaWebUICreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaUIHandle`

### FormaWebUIOnResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaWebUIRequestCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `table|nil`

### FormaWebUIRequestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaWebUIOnReadyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaWebUIMountResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaPreviewsCreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaUIHandle`

### FormaWorldGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaWorldInfo`

### FormaWorldTransitionCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaWorldInfo`

### FormaWorldTransitionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaWorldSetGravityResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaWorldSetClockResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaWorldGetClimateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaClimate`

### FormaMapsGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaMapInfo`

### FormaMapsFindResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaLocation[]`

### FormaMapsCheckResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaMapRequirement[]`

### FormaMapsListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaMapPage`

### FormaEntitiesCreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaEntitiesFindResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaEntitiesGetInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityInfo`

### FormaEntitiesCreateLocalResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaEntitiesQueryResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityId[]`

### FormaEntitiesRequestControlResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaEntitiesResolvePersistentResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaEntitiesCreatePersistentResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaEntitiesExistsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaEntitiesGetLocalResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaLocalPose`

### FormaInteractionsRegisterResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInteractionHandle`

### FormaInteractionsRegisterProfileResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInteractionHandle`

### FormaInteractionsGetSlotsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSlot[]`

### FormaInteractionsReserveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaReservationHandle`

### FormaInteractionsSynchronizeCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaInteractionsSynchronizeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaInteractionsGetFocusResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaFocusTarget`

### FormaInteractionsOnFocusResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaInteractionsUseCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaInteractionsUseResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaZonesRegisterResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaPhysicsRaycastResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRaycastHit`

### FormaPhysicsOverlapResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityId[]`

### FormaPhysicsSweepResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSurfaceHit[]`

### FormaPhysicsGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaBodyState`

### FormaPhysicsConfigureResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaEnvironmentSetSurfaceResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaSpawnsFindResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaLocation[]`

### FormaNavigationRequestPathCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector3[]`

### FormaNavigationRequestPathResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaNavigationProjectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector3`

### FormaNavigationFindPathCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector3[]`

### FormaNavigationFindPathResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaMarkersCreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaSubscriptionHandle

Opaque state-local token. Never serialize.

### FormaTimerHandle

Opaque state-local token. Never serialize.

### FormaTaskHandle

Opaque state-local token. Never serialize.

### FormaEntityHandle

Opaque state-local token. Never serialize.

### FormaPlayerHandle

Opaque state-local token. Never serialize.

### FormaInteractionHandle

Opaque state-local token. Never serialize.

### FormaUIHandle

Opaque state-local token. Never serialize.

### FormaCameraHandle

Opaque state-local token. Never serialize.

### FormaAssetHandle

Opaque state-local token. Never serialize.

### FormaSoundHandle

Opaque state-local token. Never serialize.

### FormaTextureHandle

Opaque state-local token. Never serialize.

### FormaSecretHandle

Opaque state-local token. Never serialize.

### FormaInstanceHandle

Opaque state-local token. Never serialize.

### FormaComponentHandle

Opaque state-local token. Never serialize.

### FormaHookHandle

Opaque state-local token. Never serialize.

### FormaReservationHandle

Opaque state-local token. Never serialize.

## `Forma.Log.Info(message)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · log

Append UTF-8 plain text tagged with the owning package and info severity. Ignore formatting tokens.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- `message` → `string` Plain text without secrets
- Returns zero Lua values. Assignment adjusts to nil.
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Log.Warn, Log.Error, Log.Write

```lua
Forma.Log.Info("Ready")
```

## `Forma.Log.Warn(message)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · log

Append plain text at warning severity without changing resource state. Never interpolate the message.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- `message` → `string` Plain text without secrets
- Returns zero Lua values. Assignment adjusts to nil.
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Log.Info, Log.Error, Log.Write

```lua
Forma.Log.Warn("Missing anchor")
```

## `Forma.Log.Error(message)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · log

Record SCRIPT_REPORTED without aborting startup for a permitted message.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- `message` → `string` Plain text without secrets
- Returns zero Lua values. Assignment adjusts to nil.
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Log.Info, Log.Warn, Log.Write

```lua
Forma.Log.Error("Startup failed")
```

## `Forma.Log.Write(message, fields)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · log

Write an info record with copied object fields. Host adds resource ID and timestamp outside user fields.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `message` → `string` message
- `fields` → `table<string,FormaPayload>` String-keyed portable fields without credentials
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Log.Info, Log.Warn, Log.Error

```lua
Forma.Log.Write("Joined",{count=2})
```

## `Forma.Commands.Register(name, definition)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · commands

Validate the entire command tree before publishing a unique lowercase root. Roll back the whole tree on an invalid leaf.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- `name` → `string` Command name without a slash
- `definition` → `FormaCommandDefinition` Leaf handler or subcommand tree
- Returns `FormaResult`
- Failures duplicate_command, invalid_arguments, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, invalid_name, invalid_definition, reserved, not_shared, unknown_parent, limit_reached
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Commands.Unregister, Commands.Execute, Commands.Suggest

```lua
local result = Forma.Commands.Register("hello",{description="Greet",execute=function(ctx) return {success=true,code="ok",message=ctx.resource} end})
```

## `Forma.Commands.Unregister(name)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · commands

Remove a caller-owned root and its subcommands. A running handler finishes. Foreign roots return not_owner. Strict grant denial returns permission_denied.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- `name` → `string` Command name without a slash
- Returns `FormaResult`
- Failures unknown_command, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, not_owner, not_registered, invalid_arguments
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Commands.Register, Commands.Execute, Commands.Suggest

```lua
local result = Forma.Commands.Unregister("hello")
```

## `Forma.Commands.Execute(name, arguments)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · commands

Resolve the complete path, bind positional or named arguments and check actor permissions. Invoke the leaf under its owner and return one validated result. Exceptions become error.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

Overload `fun(name: string, arguments: table<string,FormaValue>): FormaResult`
- `name` → `string` Space-separated command path
- `arguments?` → `FormaValue[]` Positional arguments in declaration order (default [])
- Returns `FormaResult`
- Failures unknown_command, invalid_arguments, error, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, recursion_limit, invalid_result
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Commands.Register, Commands.Unregister, Commands.Suggest

```lua
local result = Forma.Commands.Execute("example add",{5,10})
```

## `Forma.Commands.Suggest(prefix)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · commands

Return at most twenty authorized matching paths in byte order without invoking handlers.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `prefix` → `string` prefix
- Returns `FormaCommandsSuggestResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Commands.Register, Commands.Unregister, Commands.Execute

```lua
local paths = Forma.Commands.Suggest("shop ")
```

## `Forma.Resources.GetCurrent()`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources

Copy package identity and current loading category. Shared applies during shared file loading. Later standalone callbacks report client.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- Returns `FormaResourceInfo`
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetState, Resources.IsRunning, Resources.OnStart

```lua
local result = Forma.Resources.GetCurrent()
```

## `Forma.Resources.GetState(id)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources

Read the last committed state by exact ID in this role. Unknown IDs yield nil without loading anything.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- `id` → `string` Dotted package ID
- Returns `FormaResourceState|nil`
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.IsRunning, Resources.OnStart

```lua
local result = Forma.Resources.GetState("demo.shop")
```

## `Forma.Resources.IsRunning(id)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources

Return true only in running state. Absent, starting and stopping resources yield false.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- `id` → `string` Dotted package ID
- Returns `boolean`
- Strict access denial raises a Lua error. Normal absence uses the direct value above.
- Failures legacy direct value
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.OnStart

```lua
local result = Forma.Resources.IsRunning("demo.shop")
```

## `Forma.Resources.OnStart(callback)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources

Run in registration order during starting after scripts succeed. Publish commands and exports only when all callbacks succeed.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- `callback` → `FormaLifecycleCallback` Resource-local notification
- Returns `FormaResult`
- Failures permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, limit_reached
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local result = Forma.Resources.OnStart(function() Forma.Log.Info("Ready") end)
```

## `Forma.Resources.OnStop(callback)`

Proposal · stable · native pending · core · 0.1.0 · standalone, client, server · local · resources

Accept until stopping. Invoke once in reverse order if startup reached running. Cleanup continues after errors.

Minimum runtime by role — standalone 0.1.0, client 0.1.0, server 0.7.0

- `callback` → `FormaLifecycleCallback` Resource-local notification
- Returns `FormaResult`
- Failures permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, limit_reached
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local result = Forma.Resources.OnStop(function() Forma.Log.Info("Stopping") end)
```

## `Forma.Resources.GetDependencies()`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · resources

List direct locked IDs in byte order including graph-only bundles.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- Returns `FormaResourcesGetDependenciesResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local needed = Forma.Resources.GetDependencies()
```

## `Forma.Resources.GetInfo(id)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources

Return public version and state of self or a locked direct dependency. Conceal all other packages as absent.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `id` → `FormaResourceId` id
- Returns `FormaResourcesGetInfoResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local info = Forma.Resources.GetInfo("demo.catalog")
```

## `Forma.Resources.OnDependency(id, callback)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources

Observe current and subsequent dependency states. Notify stopping before the dependent closes ingress. Resubscribe after restart.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `id` → `FormaResourceId` id
- `callback` → `FormaDependencyCallback` Non-yielding handler retained by this resource
- Returns `FormaResourcesOnDependencyResult`
- Failures budget_exceeded, dependency_failed, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local hook = Forma.Resources.OnDependency("demo.catalog",function(d) Forma.Log.Info(d.state) end)
```

## `Forma.Assets.GetInfo(id)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read

Read resolved type and cooked compatibility version without loading the asset.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `id` → `FormaAssetId` id
- Returns `FormaAssetsGetInfoResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Assets.Load, Assets.Unload, Assets.List

```lua
local kind = Forma.Assets.GetInfo("demo.cap")
```

## `Forma.Assets.Load(id, kind, done)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.load

Resolve declared dependencies and asynchronously pin a matching cooked asset. Return one AssetHandle.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `id` → `FormaAssetId` id
- `kind` → `string` kind
- `done` → `FormaAssetsLoadCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAssetsLoadResult`
- Completion data `FormaAssetHandle`
- Failures budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, Cancel pending load on stop. Release completed pins on Unload or stop after live dependents finish.
- Related Assets.GetInfo, Assets.Unload, Assets.List

```lua
Forma.Assets.Load("demo.cap","wearable",function(r) if r.success then Forma.Log.Info("Pinned") end end)
```

## `Forma.Assets.Unload(asset)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.load

Release one caller pin. Live instances retain internal references until destroyed.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `asset` → `FormaAssetHandle` asset
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Assets.GetInfo, Assets.Load, Assets.List

```lua
Forma.Assets.Unload(pin)
```

## `Forma.Assets.List(query)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read

Page visible catalog assets of one exact kind and ID prefix without loading content. Bind the cursor to catalog revision.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `query` → `FormaAssetQuery` query
- Returns `FormaAssetsListResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Assets.GetInfo, Assets.Load, Assets.Unload

```lua
local result = Forma.Assets.List({kind="animation",prefix="demo.",limit=16})
```

## `Forma.Events.On(event, callback)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · events.subscribe

Listen in registration order. Each notification receives a fresh copy of the emitted value.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `event` → `string` Exact dotted name in this resource state
- `callback` → `FormaEventCallback` Non-yielding handler retained by this resource
- Returns `FormaEventsOnResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove on Off or stop. Retire one-shot listeners before invocation.
- Related Events.Once, Events.Off, Events.Emit

```lua
local sub = Forma.Events.On("round.end", function(score) Forma.Log.Info(tostring(score)) end)
```

## `Forma.Events.Once(event, callback)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · events.subscribe

Consume the listener before first invocation. A nested emit cannot invoke it again.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `event` → `string` Exact dotted name in this resource state
- `callback` → `FormaEventCallback` Non-yielding handler retained by this resource
- Returns `FormaEventsOnceResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove on Off or stop. Retire one-shot listeners before invocation.
- Related Events.On, Events.Off, Events.Emit

```lua
Forma.Events.Once("round.start", function(_) Forma.Log.Info("Ready") end)
```

## `Forma.Events.Off(subscription)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · events.subscribe

Remove an owned event listener immediately. Skip its remaining snapshot entries.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `subscription` → `FormaSubscriptionHandle` Live subscription issued to this state
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Events.On, Events.Once, Events.Emit

```lua
local sub = Forma.Events.On("round.end",function(_) end) if sub.success then Forma.Events.Off(sub.data) end
```

## `Forma.Events.Emit(event, payload)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · events.emit

Dispatch synchronously within this resource and role. Count successful and failed listeners separately.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `event` → `string` Exact dotted name in this resource state
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaEventsEmitResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Events.On, Events.Once, Events.Off

```lua
local report = Forma.Events.Emit("round.end", 42)
```

## `Forma.Events.Publish(event, payload)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · events.publish

Queue copied notifications for authorized direct dependents in this role. Return recipient count after atomic queue admission.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `event` → `string` Exact dotted name in this resource state
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaEventsPublishResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Events.On, Events.Once, Events.Off

```lua
local sent = Forma.Events.Publish("stock.v1",{count=2})
```

## `Forma.Events.Subscribe(provider, event, callback, once)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · events.receive

Subscribe to explicit publication by a running direct dependency. Native identity accompanies every delivery. Omitted once means false.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `provider` → `FormaResourceId` Exact package ID of a direct resolved dependency
- `event` → `string` Exact dotted name in this resource state
- `callback` → `FormaPublishedCallback` Non-yielding handler retained by this resource
- `once?` → `boolean` once (default false)
- Returns `FormaEventsSubscribeResult`
- Failures budget_exceeded, dependency_failed, invalid_arguments, permission_denied, provider_stopped, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Events.On, Events.Once, Events.Off

```lua
local stock = Forma.Events.Subscribe("demo.catalog","stock.v1",function(id,p) Forma.Log.Info(id) end)
```

## `Forma.Exports.Register(name, callback)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · exports.register

Publish a synchronous handler to declared dependents. Native code supplies the consumer ID.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `name` → `string` name
- `callback` → `FormaExportCallback` Non-yielding handler retained by this resource
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove handler on explicit release or owner stop. Drop queued deliveries to retired generations.
- Related Exports.Unregister, Exports.Call, Exports.Has

```lua
Forma.Exports.Register("price",function(caller,sku) if caller=="demo.store" and sku=="cap" then return {success=true,code="ok",message="",data={price=10}} end return {success=false,code="permission_denied",message="No quote"} end)
```

## `Forma.Exports.Unregister(name)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · exports.register

Withdraw this provider's name before the next lookup. Active calls may finish.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `name` → `string` name
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, missing_export, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Exports.Register, Exports.Call, Exports.Has

```lua
Forma.Exports.Unregister("price")
```

## `Forma.Exports.Call(provider, name, payload)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · exports.call

Resolve a running direct dependency and relay its validated result by value. Preserve provider failure codes.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `provider` → `FormaResourceId` Exact package ID of a direct resolved dependency
- `name` → `string` name
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, callback_error, dependency_failed, invalid_arguments, invalid_payload, missing_export, missing_resource, permission_denied, provider_stopped, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Exports.Register, Exports.Unregister, Exports.Has

```lua
local quote = Forma.Exports.Call("shop.catalog","price","cap")
```

## `Forma.Exports.Has(provider, name)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · exports.call

Return false for missing, invisible or stopped providers. Recheck at call time.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `provider` → `FormaResourceId` Exact package ID of a direct resolved dependency
- `name` → `string` name
- Returns `FormaExportsHasResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Exports.Register, Exports.Unregister, Exports.Call

```lua
if Forma.Exports.Has("shop.catalog","price").data then Forma.Log.Info("Catalog online") end
```

## `Forma.Exports.RegisterAsync(name, callback)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · exports.register

Register one deferred responder sharing the provider name registry. Reply may be called once on the provider thread until timeout.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `name` → `string` name
- `callback` → `FormaAsyncExport` Non-yielding handler retained by this resource
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Exports.Register, Exports.Unregister, Exports.Call

```lua
Forma.Exports.RegisterAsync("lookup",function(id,p,reply) reply({success=true,code="ok",message=id}) end)
```

## `Forma.Exports.Request(provider, name, payload, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · exports.call

Queue an asynchronous dependency request for next tick. Relay a copied result within five seconds. Cancellation invalidates the reply closure.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `provider` → `FormaResourceId` Exact package ID of a direct resolved dependency
- `name` → `string` name
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- `done` → `FormaExportsRequestCallback` One completion on the owning game thread unless the state stops
- Returns `FormaExportsRequestResult`
- Completion data `table|nil`
- Failures budget_exceeded, callback_error, cancelled, dependency_failed, invalid_arguments, invalid_payload, missing_export, permission_denied, provider_stopped, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Exports.Register, Exports.Unregister, Exports.Call

```lua
local task = Forma.Exports.Request("demo.catalog","lookup","cap",function(r) Forma.Log.Info(r.code) end)
```

## `Forma.Timers.SetTimeout(delayMs, callback)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · timers

Schedule one callback on the first eligible tick. Retire the handle before invocation.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `delayMs` → `integer` Integer delay from 1 through 86400000 ms
- `callback` → `FormaTimerCallback` Non-yielding handler retained by this resource
- Returns `FormaTimersSetTimeoutResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Cancel on Clear, callback failure, map transition or stop. Expire one-shots before dispatch.
- Related Timers.SetInterval, Timers.Clear, Timers.IsActive

```lua
local alarm = Forma.Timers.SetTimeout(500, function(_) Forma.Log.Info("Go") end)
```

## `Forma.Timers.SetInterval(intervalMs, callback)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · timers

Repeat on fixed deadlines. Coalesce missed periods into one invocation.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `intervalMs` → `integer` Integer period from 10 through 86400000 ms
- `callback` → `FormaTimerCallback` Non-yielding handler retained by this resource
- Returns `FormaTimersSetIntervalResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Cancel on Clear, callback failure, map transition or stop. Expire one-shots before dispatch.
- Related Timers.SetTimeout, Timers.Clear, Timers.IsActive

```lua
local clock = Forma.Timers.SetInterval(1000, function(_) Forma.Log.Info("Tick") end)
```

## `Forma.Timers.Clear(timer)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · timers

Invalidate a live owned timer and suppress later firings. Allow the current frame to finish.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `timer` → `FormaTimerHandle` Timer token from the owning scheduler
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Timers.SetTimeout, Timers.SetInterval, Timers.IsActive

```lua
local clock = Forma.Timers.SetInterval(1000,function(_) end) if clock.success then Forma.Timers.Clear(clock.data) end
```

## `Forma.Timers.IsActive(timer)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · timers

Report whether this state can still receive a firing. Expired or foreign timer tokens return false.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `timer` → `FormaTimerHandle` Timer token from the owning scheduler
- Returns `FormaTimersIsActiveResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Timers.SetTimeout, Timers.SetInterval, Timers.Clear

```lua
local alarm = Forma.Timers.SetTimeout(100,function(_) end) if alarm.success then local live = Forma.Timers.IsActive(alarm.data) end
```

## `Forma.Config.Get(key, fallback)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · config.read

Read a dotted path from the immutable startup snapshot. Copy the fallback only when absent and visible.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `key` → `string` key
- `fallback?` → `FormaPayload` Portable value to copy when the visible key is absent (default nil)
- Returns `FormaConfigGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, missing_key, permission_denied, resource_stopping, type_mismatch, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Config.Has

```lua
local limit = Forma.Config.Get("game.limit",10)
```

## `Forma.Config.Has(key)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · config.read

Test visible snapshot membership. A stored false still counts as present.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `key` → `string` key
- Returns `FormaConfigHasResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Config.Get

```lua
if Forma.Config.Has("game.limit").data then Forma.Log.Info("Configured") end
```

## `Forma.Permissions.Has(permission, player)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · permissions.check

Evaluate gameplay permission for the current actor or an authorized subject. Deny unknown grants and missing providers.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `permission` → `string` Exact gameplay permission, without wildcard expansion
- `player?` → `FormaPlayerId` Participant in the current instance (default nil)
- Returns `FormaPermissionsHasResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local canBuild = Forma.Permissions.Has("world.build")
```

## `Forma.Runtime.GetInfo()`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · runtime.read

Return host mode, effective role, runtime version and installed feature versions. Shared scripts inherit the executing role.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- Returns `FormaRuntimeGetInfoResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Runtime.HasCapability, Runtime.OnReadiness

```lua
local host = Forma.Runtime.GetInfo()
```

## `Forma.Runtime.HasCapability(name)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · runtime.read

Check the effective grant in this state. Unknown names return false.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `name` → `string` name
- Returns `FormaRuntimeHasCapabilityResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Runtime.GetInfo, Runtime.OnReadiness

```lua
local allowed = Forma.Runtime.HasCapability("events.emit")
```

## `Forma.Runtime.OnReadiness(callback)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · runtime.read

Subscribe atomically and queue an initial snapshot then ordered readiness edges. Never deliver a stale true across epochs.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `callback` → `FormaReadyCallback` Non-yielding handler retained by this resource
- Returns `FormaRuntimeOnReadinessResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Runtime.GetInfo, Runtime.HasCapability

```lua
local hook = Forma.Runtime.OnReadiness(function(s) if s.character then Forma.Log.Info("Spawned") end end)
```

## `Forma.Tasks.Cancel(task)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · tasks

Request cancellation before commit. Complete accepted cancellation once with cancelled.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `task` → `FormaTaskHandle` Outstanding operation owned by the caller
- Returns `FormaResult`
- Failures already_committed, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Tasks.Defer

```lua
Forma.Tasks.Cancel(pending.data)
```

## `Forma.Tasks.Defer(callback)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · tasks

Post one non-yielding callback for next scheduler turn, then invalidate the subscription before invocation. Release suppresses pending work.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `callback` → `FormaDeferredCallback` Non-yielding handler retained by this resource
- Returns `FormaTasksDeferResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Tasks.Cancel

```lua
local result = Forma.Tasks.Defer(function() startRound() end)
```

## `Forma.Localization.Get(key)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · localization.read

Look up a resource string in active locale then English. Return plain text without interpolation.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `key` → `string` key
- Returns `FormaLocalizationGetResult`
- Failures budget_exceeded, invalid_arguments, missing_key, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local title = Forma.Localization.Get("menu.start")
```

## `Forma.Debug.Trace(label, value)`

Proposal · proposed · native pending · core · 0.2.0 · standalone, client, server · local · debug.trace

Append a copied value to the development trace ring. Disabled on production hosts.

Minimum runtime by role — standalone 0.2.0, client 0.2.0, server 0.7.0

- `label` → `string` label
- `value` → `FormaPayload` value
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
Forma.Debug.Trace("round.score",42)
```

## `Forma.Game.GetState()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · game.read

Read the last committed experience phase and revision for this instance.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- Returns `FormaGameGetStateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Game.SetPhase

```lua
local result = Forma.Game.GetState()
```

## `Forma.Game.SetPhase(phase, revision)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · game.control

Compare phase revision and advance one allowed edge of the selected game profile. Reject stale writes.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `phase` → `string` phase
- `revision` → `integer` revision
- Returns `FormaGameSetPhaseResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Game.GetState

```lua
local result = Forma.Game.SetPhase("playing",snapshot.revision)
```

## `Forma.Experience.GetInfo()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · experience.read

Read immutable launch identity and visible direct root IDs without filesystem paths.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- Returns `FormaExperienceGetInfoResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related none

```lua
local result = Forma.Experience.GetInfo()
```

## `Forma.Time.Get()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · time.read

Snapshot monotonic and simulation clocks since session start in milliseconds. Simulation pauses independently.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- Returns `FormaTimeGetResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Time.SetScale

```lua
local result = Forma.Time.Get()
```

## `Forma.Time.SetScale(scale)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · time.control

Lease simulation speed from zero (pause) through four. Timers and network deadlines remain real time.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `scale` → `number` scale
- Returns `FormaTimeSetScaleResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Time.Get

```lua
local result = Forma.Time.SetScale(0.5)
```

## `Forma.Features.Get(slot)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · features.read

Inspect the selected implementation and interface version of a role-visible replacement slot.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `slot` → `FormaFeatureSlot` Exact replaceable gameplay slot
- Returns `FormaFeaturesGetResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Features.Register, Features.List

```lua
local result = Forma.Features.Get("hud")
```

## `Forma.Features.Register(slot, offer, callback)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · features.provide

Offer a controller for the selected slot during startup. Commit only after activation returns success.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `slot` → `FormaFeatureSlot` Exact replaceable gameplay slot
- `offer` → `FormaFeatureOffer` offer
- `callback` → `FormaProviderCallback` Non-yielding handler retained by this resource
- Returns `FormaFeaturesRegisterResult`
- Failures budget_exceeded, callback_error, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Deactivate and release the provider scope on unsubscribe, replacement, revocation or stop. Rebind world-local children at epoch change.
- Related Features.Get, Features.List

```lua
local result = Forma.Features.Register("hud",{interfaceVersion="1.0.0"},activateHud)
```

## `Forma.Features.List()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · features.read

List installed slots visible to this role in byte order, including disabled slots and the current provider generation.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- Returns `FormaFeaturesListResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Features.Get, Features.Register

```lua
local result = Forma.Features.List()
```

## `Forma.NativeEvents.Subscribe(event, filter, callback)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · native.observe

Subscribe to a registry-defined native post-commit notification. Enforce the topic grant and scope before delivery.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

Overload `fun(event: "application.suspending", filter: FormaEventFilter, callback: FormaApplicationSuspendingEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "experience.loaded", filter: FormaEventFilter, callback: FormaExperienceLoadedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "resource.changed", filter: FormaEventFilter, callback: FormaResourceChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "dependency.changed", filter: FormaEventFilter, callback: FormaDependencyChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "world.ready", filter: FormaEventFilter, callback: FormaWorldReadyEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "map.changed", filter: FormaEventFilter, callback: FormaMapChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "player.joined", filter: FormaEventFilter, callback: FormaPlayerJoinedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "player.left", filter: FormaEventFilter, callback: FormaPlayerLeftEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "character.selected", filter: FormaEventFilter, callback: FormaCharacterSelectedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "character.spawned", filter: FormaEventFilter, callback: FormaCharacterSpawnedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "movement.changed", filter: FormaEventFilter, callback: FormaMovementChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "animation.notify", filter: FormaEventFilter, callback: FormaAnimationNotifyEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "clothing.changed", filter: FormaEventFilter, callback: FormaClothingChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "health.changed", filter: FormaEventFilter, callback: FormaHealthChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "damage.applied", filter: FormaEventFilter, callback: FormaDamageAppliedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "health.died", filter: FormaEventFilter, callback: FormaHealthDiedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "entity.created", filter: FormaEventFilter, callback: FormaEntityCreatedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "entity.destroyed", filter: FormaEventFilter, callback: FormaEntityDestroyedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "streaming.changed", filter: FormaEventFilter, callback: FormaStreamingChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "physics.contact", filter: FormaEventFilter, callback: FormaPhysicsContactEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "interaction.changed", filter: FormaEventFilter, callback: FormaInteractionChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "zone.entered", filter: FormaEventFilter, callback: FormaZoneEnteredEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "zone.exited", filter: FormaEventFilter, callback: FormaZoneExitedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.seat", filter: FormaEventFilter, callback: FormaVehicleSeatEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "weapon.fired", filter: FormaEventFilter, callback: FormaWeaponFiredEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "input.action", filter: FormaEventFilter, callback: FormaInputActionEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "camera.changed", filter: FormaEventFilter, callback: FormaCameraChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "ui.focus", filter: FormaEventFilter, callback: FormaUiFocusEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "session.changed", filter: FormaEventFilter, callback: FormaSessionChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "connection.changed", filter: FormaEventFilter, callback: FormaConnectionChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "storage.committed", filter: FormaEventFilter, callback: FormaStorageCommittedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "travel.completed", filter: FormaEventFilter, callback: FormaTravelCompletedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "ai.finished", filter: FormaEventFilter, callback: FormaAiFinishedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "experience.stopping", filter: FormaEventFilter, callback: FormaExperienceStoppingEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "resource.failed", filter: FormaEventFilter, callback: FormaResourceFailedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "character.removed", filter: FormaEventFilter, callback: FormaCharacterRemovedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "animation.ended", filter: FormaEventFilter, callback: FormaAnimationEndedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.damaged", filter: FormaEventFilter, callback: FormaVehicleDamagedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "weapon.reloaded", filter: FormaEventFilter, callback: FormaWeaponReloadedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "interaction.progress", filter: FormaEventFilter, callback: FormaInteractionProgressEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "ui.ready", filter: FormaEventFilter, callback: FormaUiReadyEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "travel.failed", filter: FormaEventFilter, callback: FormaTravelFailedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "application.resumed", filter: FormaEventFilter, callback: FormaApplicationResumedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "experience.failed", filter: FormaEventFilter, callback: FormaExperienceFailedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "world.leaving", filter: FormaEventFilter, callback: FormaWorldLeavingEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "player.possessed", filter: FormaEventFilter, callback: FormaPlayerPossessedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "player.released", filter: FormaEventFilter, callback: FormaPlayerReleasedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "character.created", filter: FormaEventFilter, callback: FormaCharacterCreatedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "character.saved", filter: FormaEventFilter, callback: FormaCharacterSavedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "character.deleted", filter: FormaEventFilter, callback: FormaCharacterDeletedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "appearance.changed", filter: FormaEventFilter, callback: FormaAppearanceChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "attribute.changed", filter: FormaEventFilter, callback: FormaAttributeChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "motion.landed", filter: FormaEventFilter, callback: FormaMotionLandedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "motion.corrected", filter: FormaEventFilter, callback: FormaMotionCorrectedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "ragdoll.changed", filter: FormaEventFilter, callback: FormaRagdollChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "entity.entered", filter: FormaEventFilter, callback: FormaEntityEnteredEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "entity.left", filter: FormaEventFilter, callback: FormaEntityLeftEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "entity.metadata", filter: FormaEventFilter, callback: FormaEntityMetadataEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "component.changed", filter: FormaEventFilter, callback: FormaComponentChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "attachment.changed", filter: FormaEventFilter, callback: FormaAttachmentChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "interaction.focus", filter: FormaEventFilter, callback: FormaInteractionFocusEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "interaction.available", filter: FormaEventFilter, callback: FormaInteractionAvailableEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.engine", filter: FormaEventFilter, callback: FormaVehicleEngineEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.systems", filter: FormaEventFilter, callback: FormaVehicleSystemsEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "weapon.equipped", filter: FormaEventFilter, callback: FormaWeaponEquippedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "health.recovered", filter: FormaEventFilter, callback: FormaHealthRecoveredEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "input.rebound", filter: FormaEventFilter, callback: FormaInputReboundEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "camera.restored", filter: FormaEventFilter, callback: FormaCameraRestoredEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "ui.closed", filter: FormaEventFilter, callback: FormaUiClosedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "audio.ended", filter: FormaEventFilter, callback: FormaAudioEndedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "voice.changed", filter: FormaEventFilter, callback: FormaVoiceChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "network.disconnected", filter: FormaEventFilter, callback: FormaNetworkDisconnectedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "state.deleted", filter: FormaEventFilter, callback: FormaStateDeletedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "instance.changed", filter: FormaEventFilter, callback: FormaInstanceChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "storage.deleted", filter: FormaEventFilter, callback: FormaStorageDeletedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "travel.started", filter: FormaEventFilter, callback: FormaTravelStartedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "feature.changed", filter: FormaEventFilter, callback: FormaFeatureChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "game.changed", filter: FormaEventFilter, callback: FormaGameChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "weather.changed", filter: FormaEventFilter, callback: FormaWeatherChangedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "ai.perceived", filter: FormaEventFilter, callback: FormaAiPerceivedEventCallback): FormaNativeEventsSubscribeResult`
- `event` → `FormaNativeName` Exact native registry topic
- `filter` → `FormaEventFilter` Exact registry filter or empty when unfiltered
- `callback` → `FormaNativeCallback` Non-yielding handler retained by this resource
- Returns `FormaNativeEventsSubscribeResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove the registration and queued copies on unsubscribe, scope loss, revocation or owner stop.
- Related none

```lua
local result = Forma.NativeEvents.Subscribe("health.changed",{entity=heroId},function(e) updateBar(e.current) end)
```

## `Forma.Hooks.Before(target, priority, filter, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · hooks.before

Attach a pure validator returning a bounded patch or permitted veto before native commit.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

Overload `fun(target: "character.spawn", priority: integer, filter: FormaHookFilter, callback: FormaCharacterSpawnPlanner): FormaHooksBeforeResult`
Overload `fun(target: "character.respawn", priority: integer, filter: FormaHookFilter, callback: FormaCharacterRespawnPlanner): FormaHooksBeforeResult`
Overload `fun(target: "damage.apply", priority: integer, filter: FormaHookFilter, callback: FormaDamageApplyPlanner): FormaHooksBeforeResult`
Overload `fun(target: "health.change", priority: integer, filter: FormaHookFilter, callback: FormaHealthChangePlanner): FormaHooksBeforeResult`
Overload `fun(target: "vehicle.enter", priority: integer, filter: FormaHookFilter, callback: FormaVehicleEnterPlanner): FormaHooksBeforeResult`
Overload `fun(target: "vehicle.exit", priority: integer, filter: FormaHookFilter, callback: FormaVehicleExitPlanner): FormaHooksBeforeResult`
Overload `fun(target: "interaction.begin", priority: integer, filter: FormaHookFilter, callback: FormaInteractionBeginPlanner): FormaHooksBeforeResult`
Overload `fun(target: "interaction.complete", priority: integer, filter: FormaHookFilter, callback: FormaInteractionCompletePlanner): FormaHooksBeforeResult`
Overload `fun(target: "entity.create", priority: integer, filter: FormaHookFilter, callback: FormaEntityCreatePlanner): FormaHooksBeforeResult`
Overload `fun(target: "entity.destroy", priority: integer, filter: FormaHookFilter, callback: FormaEntityDestroyPlanner): FormaHooksBeforeResult`
Overload `fun(target: "weapon.equip", priority: integer, filter: FormaHookFilter, callback: FormaWeaponEquipPlanner): FormaHooksBeforeResult`
Overload `fun(target: "movement.change", priority: integer, filter: FormaHookFilter, callback: FormaMovementChangePlanner): FormaHooksBeforeResult`
Overload `fun(target: "camera.change", priority: integer, filter: FormaHookFilter, callback: FormaCameraChangePlanner): FormaHooksBeforeResult`
Overload `fun(target: "player.possess", priority: integer, filter: FormaHookFilter, callback: FormaPlayerPossessPlanner): FormaHooksBeforeResult`
Overload `fun(target: "player.teleport", priority: integer, filter: FormaHookFilter, callback: FormaPlayerTeleportPlanner): FormaHooksBeforeResult`
Overload `fun(target: "clothing.equip", priority: integer, filter: FormaHookFilter, callback: FormaClothingEquipPlanner): FormaHooksBeforeResult`
Overload `fun(target: "appearance.apply", priority: integer, filter: FormaHookFilter, callback: FormaAppearanceApplyPlanner): FormaHooksBeforeResult`
Overload `fun(target: "attribute.set", priority: integer, filter: FormaHookFilter, callback: FormaAttributeSetPlanner): FormaHooksBeforeResult`
Overload `fun(target: "vehicle.engine", priority: integer, filter: FormaHookFilter, callback: FormaVehicleEnginePlanner): FormaHooksBeforeResult`
Overload `fun(target: "weapon.fire", priority: integer, filter: FormaHookFilter, callback: FormaWeaponFirePlanner): FormaHooksBeforeResult`
Overload `fun(target: "weapon.reload", priority: integer, filter: FormaHookFilter, callback: FormaWeaponReloadPlanner): FormaHooksBeforeResult`
Overload `fun(target: "movement.traverse", priority: integer, filter: FormaHookFilter, callback: FormaMovementTraversePlanner): FormaHooksBeforeResult`
Overload `fun(target: "entity.transform", priority: integer, filter: FormaHookFilter, callback: FormaEntityTransformPlanner): FormaHooksBeforeResult`
Overload `fun(target: "world.transition", priority: integer, filter: FormaHookFilter, callback: FormaWorldTransitionPlanner): FormaHooksBeforeResult`
Overload `fun(target: "ai.order", priority: integer, filter: FormaHookFilter, callback: FormaAiOrderPlanner): FormaHooksBeforeResult`
- `target` → `FormaHookTarget` Approved native interception point
- `priority` → `integer` Integer from -100 to 100, higher runs first
- `filter` → `FormaHookFilter` Only subject IDs present in this target
- `callback` → `FormaHookDecisionCallback` Non-yielding handler retained by this resource
- Returns `FormaHooksBeforeResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove by owner token. Tombstone on revocation before the next dispatch.
- Related Hooks.After, Hooks.Replace, Hooks.Remove

```lua
local result = Forma.Hooks.Before("damage.apply",10,{entity=heroId},function(ctx) return {action="patch",patch={amount=ctx.amount*0.8}} end)
```

## `Forma.Hooks.After(target, priority, filter, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · hooks.after

Observe immutable committed data once after successful validation. The observer cannot amend the outcome.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

Overload `fun(target: "character.spawn", priority: integer, filter: FormaHookFilter, callback: FormaCharacterSpawnObserver): FormaHooksAfterResult`
Overload `fun(target: "character.respawn", priority: integer, filter: FormaHookFilter, callback: FormaCharacterRespawnObserver): FormaHooksAfterResult`
Overload `fun(target: "damage.apply", priority: integer, filter: FormaHookFilter, callback: FormaDamageApplyObserver): FormaHooksAfterResult`
Overload `fun(target: "health.change", priority: integer, filter: FormaHookFilter, callback: FormaHealthChangeObserver): FormaHooksAfterResult`
Overload `fun(target: "vehicle.enter", priority: integer, filter: FormaHookFilter, callback: FormaVehicleEnterObserver): FormaHooksAfterResult`
Overload `fun(target: "vehicle.exit", priority: integer, filter: FormaHookFilter, callback: FormaVehicleExitObserver): FormaHooksAfterResult`
Overload `fun(target: "interaction.begin", priority: integer, filter: FormaHookFilter, callback: FormaInteractionBeginObserver): FormaHooksAfterResult`
Overload `fun(target: "interaction.complete", priority: integer, filter: FormaHookFilter, callback: FormaInteractionCompleteObserver): FormaHooksAfterResult`
Overload `fun(target: "entity.create", priority: integer, filter: FormaHookFilter, callback: FormaEntityCreateObserver): FormaHooksAfterResult`
Overload `fun(target: "entity.destroy", priority: integer, filter: FormaHookFilter, callback: FormaEntityDestroyObserver): FormaHooksAfterResult`
Overload `fun(target: "weapon.equip", priority: integer, filter: FormaHookFilter, callback: FormaWeaponEquipObserver): FormaHooksAfterResult`
Overload `fun(target: "movement.change", priority: integer, filter: FormaHookFilter, callback: FormaMovementChangeObserver): FormaHooksAfterResult`
Overload `fun(target: "camera.change", priority: integer, filter: FormaHookFilter, callback: FormaCameraChangeObserver): FormaHooksAfterResult`
Overload `fun(target: "player.possess", priority: integer, filter: FormaHookFilter, callback: FormaPlayerPossessObserver): FormaHooksAfterResult`
Overload `fun(target: "player.teleport", priority: integer, filter: FormaHookFilter, callback: FormaPlayerTeleportObserver): FormaHooksAfterResult`
Overload `fun(target: "clothing.equip", priority: integer, filter: FormaHookFilter, callback: FormaClothingEquipObserver): FormaHooksAfterResult`
Overload `fun(target: "appearance.apply", priority: integer, filter: FormaHookFilter, callback: FormaAppearanceApplyObserver): FormaHooksAfterResult`
Overload `fun(target: "attribute.set", priority: integer, filter: FormaHookFilter, callback: FormaAttributeSetObserver): FormaHooksAfterResult`
Overload `fun(target: "vehicle.engine", priority: integer, filter: FormaHookFilter, callback: FormaVehicleEngineObserver): FormaHooksAfterResult`
Overload `fun(target: "weapon.fire", priority: integer, filter: FormaHookFilter, callback: FormaWeaponFireObserver): FormaHooksAfterResult`
Overload `fun(target: "weapon.reload", priority: integer, filter: FormaHookFilter, callback: FormaWeaponReloadObserver): FormaHooksAfterResult`
Overload `fun(target: "movement.traverse", priority: integer, filter: FormaHookFilter, callback: FormaMovementTraverseObserver): FormaHooksAfterResult`
Overload `fun(target: "entity.transform", priority: integer, filter: FormaHookFilter, callback: FormaEntityTransformObserver): FormaHooksAfterResult`
Overload `fun(target: "world.transition", priority: integer, filter: FormaHookFilter, callback: FormaWorldTransitionObserver): FormaHooksAfterResult`
Overload `fun(target: "ai.order", priority: integer, filter: FormaHookFilter, callback: FormaAiOrderObserver): FormaHooksAfterResult`
- `target` → `FormaHookTarget` Approved native interception point
- `priority` → `integer` Integer from -100 to 100, higher runs first
- `filter` → `FormaHookFilter` Only subject IDs present in this target
- `callback` → `FormaHookObserver` Non-yielding handler retained by this resource
- Returns `FormaHooksAfterResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove by owner token. Tombstone on revocation before the next dispatch.
- Related Hooks.Before, Hooks.Replace, Hooks.Remove

```lua
local result = Forma.Hooks.After("vehicle.enter",0,{},function(ctx) recordSeat(ctx.seat) end)
```

## `Forma.Hooks.Replace(target, filter, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · hooks.replace

Install the single selected pure replacement planner. Return a replacement field patch for native validation. Fall back to native planning on pass.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

Overload `fun(target: "character.spawn", filter: FormaHookFilter, callback: FormaCharacterSpawnPlanner): FormaHooksReplaceResult`
Overload `fun(target: "character.respawn", filter: FormaHookFilter, callback: FormaCharacterRespawnPlanner): FormaHooksReplaceResult`
Overload `fun(target: "damage.apply", filter: FormaHookFilter, callback: FormaDamageApplyPlanner): FormaHooksReplaceResult`
Overload `fun(target: "health.change", filter: FormaHookFilter, callback: FormaHealthChangePlanner): FormaHooksReplaceResult`
Overload `fun(target: "vehicle.enter", filter: FormaHookFilter, callback: FormaVehicleEnterPlanner): FormaHooksReplaceResult`
Overload `fun(target: "entity.create", filter: FormaHookFilter, callback: FormaEntityCreatePlanner): FormaHooksReplaceResult`
Overload `fun(target: "weapon.equip", filter: FormaHookFilter, callback: FormaWeaponEquipPlanner): FormaHooksReplaceResult`
Overload `fun(target: "movement.change", filter: FormaHookFilter, callback: FormaMovementChangePlanner): FormaHooksReplaceResult`
Overload `fun(target: "camera.change", filter: FormaHookFilter, callback: FormaCameraChangePlanner): FormaHooksReplaceResult`
Overload `fun(target: "player.possess", filter: FormaHookFilter, callback: FormaPlayerPossessPlanner): FormaHooksReplaceResult`
Overload `fun(target: "player.teleport", filter: FormaHookFilter, callback: FormaPlayerTeleportPlanner): FormaHooksReplaceResult`
Overload `fun(target: "clothing.equip", filter: FormaHookFilter, callback: FormaClothingEquipPlanner): FormaHooksReplaceResult`
Overload `fun(target: "attribute.set", filter: FormaHookFilter, callback: FormaAttributeSetPlanner): FormaHooksReplaceResult`
Overload `fun(target: "entity.transform", filter: FormaHookFilter, callback: FormaEntityTransformPlanner): FormaHooksReplaceResult`
Overload `fun(target: "world.transition", filter: FormaHookFilter, callback: FormaWorldTransitionPlanner): FormaHooksReplaceResult`
- `target` → `FormaHookTarget` Approved native interception point
- `filter` → `FormaHookFilter` Only subject IDs present in this target
- `callback` → `FormaHookDecisionCallback` Non-yielding handler retained by this resource
- Returns `FormaHooksReplaceResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove by owner token. Tombstone on revocation before the next dispatch.
- Related Hooks.Before, Hooks.After, Hooks.Remove

```lua
local result = Forma.Hooks.Replace("character.respawn",{},function(ctx) return {action="patch",patch={spawn="clinic.entry"}} end)
```

## `Forma.Hooks.Remove(hook)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · hooks.remove

Tombstone an owned before, after or replacement registration. Removing a retired token fails.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `hook` → `FormaHookHandle` hook
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Hooks.Before, Hooks.After, Hooks.Replace

```lua
local result = Forma.Hooks.Remove(registered.data)
```

## `Forma.Controls.Restrict(player, controls)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · controls.limit

Union restrictions on gameplay actions only. Never suppress system menus, reporting or accessibility.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `controls` → `FormaControl[]` controls
- Returns `FormaControlsRestrictResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Controls.Get

```lua
local result = Forma.Controls.Restrict(actor,{"jump","fire"})
```

## `Forma.Controls.Get(player)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · player.read

Read the visible pawn and control generation. Reveal restrictions and spectator target only to the controlling player or authorized authority.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaControlsGetResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Controls.Restrict

```lua
local result = Forma.Controls.Get(pilotId)
```

## `Forma.Attributes.Get(entity, key)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · attributes.read

Read the visible base, clamped effective value, limits and revision of a declared numeric attribute.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `key` → `string` key
- Returns `FormaAttributesGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, missing_key, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Attributes.Set, Attributes.Modify

```lua
local result = Forma.Attributes.Get(drone,"battery")
```

## `Forma.Attributes.Set(entity, key, base, revision)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · attributes.edit

Compare revision and set a finite in-range base value before recalculating modifiers.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `key` → `string` key
- `base` → `number` base
- `revision` → `integer` revision
- Returns `FormaAttributesSetResult`
- Failures blocked, budget_exceeded, callback_error, conflict, invalid_arguments, invalid_handle, missing_key, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Attributes.Get, Attributes.Modify

```lua
local result = Forma.Attributes.Set(drone,"battery",80,previous.revision)
```

## `Forma.Attributes.Modify(entity, modifier)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · attributes.edit

Apply additions before products, ordered by registration within each class. Clamp once. Zero duration lasts until release.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `modifier` → `FormaAttributeChange` modifier
- Returns `FormaAttributesModifyResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, missing_key, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Attributes.Get, Attributes.Set

```lua
local result = Forma.Attributes.Modify(drone,{key="thrust",operation="multiply",value=1.1,durationMs=5000})
```

## `Forma.IK.SetTarget(entity, goal)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control

Set a world-space goal on one exposed rig chain with weight in [0,1]. Releasing blends back to authored defaults.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `goal` → `FormaIKGoal` goal
- Returns `FormaIKSetTargetResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related none

```lua
local result = Forma.IK.SetTarget(bot,{chain="gaze",target=point,weight=0.7})
```

## `Forma.Ragdoll.Activate(entity, impulse)`

Proposal · proposed · native pending · ragdoll · 0.8.0 · standalone, server · authority · ragdoll.control

Enter replicated physical pose with a bounded initial impulse in newton seconds. Suspend authored movement.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `impulse` → `FormaVector3` impulse
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Ragdoll.Recover

```lua
local result = Forma.Ragdoll.Activate(body,impact)
```

## `Forma.Ragdoll.Recover(entity, done)`

Proposal · proposed · native pending · ragdoll · 0.8.0 · standalone, server · authority · ragdoll.control

Sweep the recovery capsule and start a rig-compatible get-up. Remain physical if obstructed.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `done` → `FormaRagdollRecoverCallback` One completion on the owning game thread unless the state stops
- Returns `FormaRagdollRecoverResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Ragdoll.Activate

```lua
local result = Forma.Ragdoll.Recover(body, function(r) if not r.success then return end end)
```

## `Forma.Components.Add(entity, kind, config)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add

Validate a registered component against parent policy and reserve its entire budget before attaching. A failure leaves no child.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

Overload `fun(entity: FormaEntityHandle, kind: "staticMesh", config: FormaMeshComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "skeletalMesh", config: FormaRigComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "light", config: FormaLightComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "audioSource", config: FormaSourceComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "camera", config: FormaLensComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "collision", config: FormaVolumeComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "trigger", config: FormaTriggerComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "interaction", config: FormaInteractionComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "particle", config: FormaParticleComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "physics", config: FormaBodyOptions): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "movement", config: FormaMotionComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "attributes", config: FormaStatsComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "health", config: FormaVitalComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "navigationObstacle", config: FormaObstacleComponent): FormaComponentsAddResult`
- `entity` → `FormaEntityHandle` entity
- `kind` → `FormaComponentKind` Registered component discriminant
- `config` → `FormaComponentConfig` Closed record matching the selected component kind
- Returns `FormaComponentsAddResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Detach owned component on removal, parent loss or resource shutdown.
- Related Components.Remove, Components.List, Components.Get

```lua
local result = Forma.Components.Add(lamp,"light",{color=white,intensity=400,range=6})
```

## `Forma.Components.Remove(component)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add

Remove one owned dynamic component after detaching dependents in reverse order. Base prefab components cannot be removed.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `component` → `FormaComponentHandle` component
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Components.Add, Components.List, Components.Get

```lua
local result = Forma.Components.Remove(light.data)
```

## `Forma.Components.List(entity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.read

Return only this resource’s dynamic components in creation order with detached configurations and live owner handles.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaComponentsListResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Components.Add, Components.Remove, Components.Get

```lua
local result = Forma.Components.List(lamp)
```

## `Forma.Components.Get(component)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.read

Read an owned component configuration, activation state and revision without exposing the underlying engine object.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `component` → `FormaComponentHandle` component
- Returns `FormaComponentsGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Components.Add, Components.Remove, Components.List

```lua
local result = Forma.Components.Get(light)
```

## `Forma.Components.Update(component, kind, change)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add

Compare revision, require original kind and atomically replace its full typed configuration or toggle activation. Keep handle and advance revision once. Require the same kind-specific grant as Add.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

Overload `fun(component: FormaComponentHandle, kind: "staticMesh", change: FormaStaticMeshComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "skeletalMesh", change: FormaSkeletalMeshComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "light", change: FormaLightComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "audioSource", change: FormaAudioSourceComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "camera", change: FormaCameraComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "collision", change: FormaCollisionComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "trigger", change: FormaTriggerComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "interaction", change: FormaInteractionComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "particle", change: FormaParticleComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "physics", change: FormaPhysicsComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "movement", change: FormaMovementComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "attributes", change: FormaAttributesComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "health", change: FormaHealthComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "navigationObstacle", change: FormaNavigationObstacleComponentChange): FormaComponentsUpdateResult`
- `component` → `FormaComponentHandle` component
- `kind` → `FormaComponentKind` kind
- `change` → `FormaComponentChange` change
- Returns `FormaComponentsUpdateResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Components.Add, Components.Remove, Components.List

```lua
local result = Forma.Components.Update(light,"light",{revision=1,enabled=false})
```

## `Forma.Tags.Get(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

List visible registered tags without duplicates in lexical order.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaTagsGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Tags.Add

```lua
local result = Forma.Tags.Get(gate)
```

## `Forma.Tags.Add(entity, tag)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit

Add a registered gameplay label until the last lease ends. Reject protected identity and access tags.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `tag` → `string` tag
- Returns `FormaTagsAddResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Tags.Get

```lua
local result = Forma.Tags.Add(gate,"demo.open")
```

## `Forma.Weather.Transition(state, blendMs)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control

Blend normalized rain, snow and fog with a cooked weather profile and wind in m/s. Replicate the target and start tick.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `state` → `FormaWeatherState` state
- `blendMs` → `integer` blend ms
- Returns `FormaWeatherTransitionResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related none

```lua
local result = Forma.Weather.Transition(storm,3000)
```

## `Forma.Lighting.Apply(state)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control

Lease ambient and sun controls within authored limits. Local accessibility luminance limits remain effective.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `state` → `FormaLightState` state
- Returns `FormaLightingApplyResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related none

```lua
local result = Forma.Lighting.Apply(dusk)
```

## `Forma.Streaming.GetRegion(region)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, client, server · local · world.read

Return availability and bounds for a visible region in the current epoch without requesting content.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `region` → `string` region
- Returns `FormaStreamingGetRegionResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Streaming.Request, Streaming.List

```lua
local result = Forma.Streaming.GetRegion("dock")
```

## `Forma.Streaming.Request(region, done)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, client, server · local · streaming.load

Asynchronously pin a visible region on this role within the memory budget. Unsubscribe the returned pin to allow eviction.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `region` → `string` region
- `done` → `FormaStreamingRequestCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStreamingRequestResult`
- Completion data `FormaSubscriptionHandle`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Streaming.GetRegion, Streaming.List

```lua
local result = Forma.Streaming.Request("dock", function(r) if not r.success then return end end)
```

## `Forma.Streaming.List(limit, cursor)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, client, server · local · world.read

Page visible region bounds and residency for the active map using its streaming revision.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `limit` → `integer` limit
- `cursor?` → `string` cursor (default nil)
- Returns `FormaStreamingListResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Streaming.GetRegion, Streaming.Request

```lua
local result = Forma.Streaming.List(12)
```

## `Forma.Interiors.Enter(player, interior, entrance, done)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · interiors.control

Reserve and stream an authorized interior then move through its semantic entrance. Release the reservation on cancellation before commit.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `player` → `FormaPlayerId` Participant in the current instance
- `interior` → `string` interior
- `entrance` → `string` entrance
- `done` → `FormaInteriorsEnterCallback` One completion on the owning game thread unless the state stops
- Returns `FormaInteriorsEnterResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related none

```lua
local result = Forma.Interiors.Enter(actor,"museum","entry", function(r) if not r.success then return end end)
```

## `Forma.Math.Distance(a, b)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Compute Euclidean distance between two finite world points in metres.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `a` → `FormaVector3` a
- `b` → `FormaVector3` b
- Returns `FormaMathDistanceResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Normalize, Math.Convert, Math.Interpolate

```lua
local result = Forma.Math.Distance(start,finish)
```

## `Forma.Math.Normalize(value)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Return the unit direction. Reject magnitudes below 0.000001 instead of selecting an axis.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `value` → `FormaVector3` value
- Returns `FormaMathNormalizeResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Convert, Math.Interpolate

```lua
local result = Forma.Math.Normalize(direction)
```

## `Forma.Math.Convert(pose, point, space)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Map a point into world or inverse local space. Reject zero scale.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `pose` → `FormaTransform` World transform in metres and degrees
- `point` → `FormaVector3` point
- `space` → `FormaFrameDirection` space
- Returns `FormaMathConvertResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Interpolate

```lua
local result = Forma.Math.Convert(pose,offset,"world")
```

## `Forma.Math.Interpolate(a, b, alpha)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Interpolate position and scale linearly, rotation by shortest arc slerp. Reject alpha outside [0,1].

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `a` → `FormaTransform` a
- `b` → `FormaTransform` b
- `alpha` → `number` alpha
- Returns `FormaMathInterpolateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local result = Forma.Math.Interpolate(startPose,endPose,0.5)
```

## `Forma.Math.Direction(rotation)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Rotate the forward unit vector by a world rotation without applying translation or scale.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `rotation` → `FormaRotation` rotation
- Returns `FormaMathDirectionResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local result = Forma.Math.Direction(pose.rotation)
```

## `Forma.Prompts.Show(target, prompt)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · prompts.show

Attach a cosmetic contextual prompt with normalized progress until release or loss of the target. No action authority.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `target` → `FormaEntityId` target
- `prompt` → `FormaPrompt` prompt
- Returns `FormaPromptsShowResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Prompts.Update

```lua
local result = Forma.Prompts.Show(doorId,{label="Hold to open",progress=0.5})
```

## `Forma.Prompts.Update(prompt, value)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · prompts.show

Replace a live owned prompt in place after checking the target is still visible. Preserve its position in the prompt stack.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `prompt` → `FormaSubscriptionHandle` prompt
- `value` → `FormaPrompt` value
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Prompts.Show

```lua
local result = Forma.Prompts.Update(badge,{label="Open",progress=0.5})
```

## `Forma.VehicleHandling.Get(vehicle)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Return effective ground drivetrain tuning when the class declares handling support.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- Returns `FormaVehicleHandlingGetResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related VehicleHandling.Apply

```lua
local result = Forma.VehicleHandling.Get(taxi)
```

## `Forma.VehicleHandling.Apply(vehicle, profile, tuning)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune

At rest validate a signed handling envelope and atomically install tuning for the active drive type. Rebuild prediction before releasing the brake.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `profile` → `FormaAssetId` profile
- `tuning` → `FormaHandling` tuning
- Returns `FormaVehicleHandlingApplyResult`
- Failures blocked, budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related VehicleHandling.Get

```lua
local result = Forma.VehicleHandling.Apply(taxi,"demo.touring",tune)
```

## `Forma.Drawing.Submit(items, durationMs)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · drawing.submit

Retain up to 128 ordered draw commands for 1 to 10000 ms. Use logical pixels except for world labels and clip outside safe bounds.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `items` → `FormaDrawItem[]` items
- `durationMs` → `integer` Duration in integer milliseconds
- Returns `FormaDrawingSubmitResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related none

```lua
local result = Forma.Drawing.Submit({caption,icon},500)
```

## `Forma.MapUI.Pin(pin)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers

Place a private map marker inside the current map bounds until removed or the map changes.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `pin` → `FormaMapPin` pin
- Returns `FormaMapUIPinResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related MapUI.Route

```lua
local result = Forma.MapUI.Pin({point=finish,icon="demo.flag",label="Finish"})
```

## `Forma.MapUI.Route(points)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers

Draw one ordered route of two to 128 visible map points with a waypoint at the last point. Release to restore the previous route.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `points` → `FormaVector3[]` points
- Returns `FormaMapUIRouteResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related MapUI.Pin

```lua
local result = Forma.MapUI.Route({gate,terminal})
```

## `Forma.Cinematics.Play(camera, sequence, done)`

Proposal · proposed · native pending · cinematics · 0.9.0 · standalone, client · presentation · cinematics.play

Lease an approved presentation sequence or 2 to 128 strictly increasing millisecond keys starting at zero. Restore on skip, completion or cancellation.

Minimum runtime by role — standalone 0.9.0, client 0.9.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `sequence` → `FormaAssetId|FormaCameraKey[]` sequence
- `done` → `FormaCinematicsPlayCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCinematicsPlayResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related none

```lua
local result = Forma.Cinematics.Play(shot,"demo.intro", function(r) if not r.success then return end end)
```

## `Forma.Media.Play(clip, target, done)`

Proposal · proposed · native pending · media · 0.9.0 · standalone, client · presentation · media.play

Render an approved packaged stream to exactly one owned view or world surface with user playback controls. End on focus policy loss.

Minimum runtime by role — standalone 0.9.0, client 0.9.0

- `clip` → `FormaAssetId` clip
- `target` → `FormaMediaTarget` target
- `done` → `FormaMediaPlayCallback` One completion on the owning game thread unless the state stops
- Returns `FormaMediaPlayResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related none

```lua
local result = Forma.Media.Play("demo.trailer",{surface=display}, function(r) if not r.success then return end end)
```

## `Forma.Settings.Get(key)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · settings.private

Read a private per-user resource preference and revision without enumerating other preferences.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `key` → `string` key
- Returns `FormaSettingsGetResult`
- Failures budget_exceeded, invalid_arguments, missing_key, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Settings.Set, Settings.Delete

```lua
local result = Forma.Settings.Get("theme")
```

## `Forma.Settings.Set(change)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · settings.private

Compare revision and atomically replace one private JSON preference up to 4096 bytes. Zero creates only.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `change` → `FormaLocalSetting` change
- Returns `FormaSettingsSetResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Retain committed private revisions. Cancel pending work and suppress callbacks on teardown.
- Related Settings.Get, Settings.Delete

```lua
local result = Forma.Settings.Set({key="theme",value="dark",revision=0})
```

## `Forma.Settings.Delete(key, revision)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · settings.private

Forget an owned preference only at the matching live revision. Preserve the revision fence across recreation.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `key` → `string` key
- `revision` → `integer` revision
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, missing_key, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Retain committed private revisions. Cancel pending work and suppress callbacks on teardown.
- Related Settings.Get, Settings.Set

```lua
local result = Forma.Settings.Delete("theme",2)
```

## `Forma.Storage.Read(key, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read

Read a committed record. Never-created keys have revision zero. Deleted keys have an absent value and retain the tombstone revision.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `key` → `FormaKey` key
- `done` → `FormaStorageReadCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageReadResult`
- Completion data `FormaRecord`
- Failures budget_exceeded, cancelled, invalid_arguments, invalid_payload, missing_key, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Write, Storage.Transaction, Storage.Migrate

```lua
Forma.Storage.Read(key,function(r) if r.success then Forma.Log.Info(tostring(r.data.revision)) end end)
```

## `Forma.Storage.Write(write, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write

Compare the expected revision and replace the value atomically. Return the new record.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `write` → `FormaWrite` Conditional replacement with expected revision, zero for creation
- `done` → `FormaStorageWriteCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageWriteResult`
- Completion data `FormaRecord`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Transaction, Storage.Migrate

```lua
Forma.Storage.Write({key=key,revision=0,value=1},function(r) if not r.success then Forma.Log.Warn(r.code) end end)
```

## `Forma.Storage.Transaction(writes, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write

Commit distinct keys in this partition together if every revision matches. Return new records in input order.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `writes` → `FormaWrite[]` One to 64 distinct conditional replacements in one partition
- `done` → `FormaStorageTransactionCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageTransactionResult`
- Completion data `FormaRecord[]`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Migrate

```lua
Forma.Storage.Transaction(changes,function(r) if r.success then Forma.Log.Info("Committed") end end)
```

## `Forma.Storage.Migrate(version, writes, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.migrate

Advance the partition schema by exactly one with conditional writes under an exclusive migration lock.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `version` → `integer` version
- `writes` → `FormaWrite[]` One to 64 distinct conditional replacements in one partition
- `done` → `FormaStorageMigrateCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageMigrateResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
Forma.Storage.Migrate(2,changes,function(r) if r.success then Forma.Log.Info("Upgraded") end end)
```

## `Forma.Storage.List(query, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read

Page live key names and revisions by exact scope, subject and prefix. Reject stale cursors without leaking private values.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `query` → `FormaPageRequest` query
- `done` → `FormaStorageListCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageListResult`
- Completion data `FormaKeyPage`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local result = Forma.Storage.List({scope="resource",prefix="plot.",limit=16}, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Storage.Delete(key, revision, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write

Atomically tombstone a live key at its expected revision and return the new revision. Never reuse a deleted revision.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `key` → `FormaKey` key
- `revision` → `integer` revision
- `done` → `FormaStorageDeleteCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageDeleteResult`
- Completion data `integer`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, missing_key, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local result = Forma.Storage.Delete(plotKey,4, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Storage.Checkpoint(scope, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.backup

Snapshot one authorized package partition at a consistent revision under an operator backup grant. No raw bytes or host paths leave the service.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `scope` → `FormaScope` scope
- `done` → `FormaStorageCheckpointCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageCheckpointResult`
- Completion data `FormaCheckpoint`
- Failures blocked, budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local result = Forma.Storage.Checkpoint("resource", function(result) if result.success then accept(result.data) end end)
```

## `Forma.Storage.Restore(checkpoint, revision, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.restore

Restore a same-schema checkpoint under exclusive maintenance and host confirmation. Compare partition revision, advance every affected key and return the new partition revision.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `checkpoint` → `string` checkpoint
- `revision` → `integer` revision
- `done` → `FormaStorageRestoreCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageRestoreResult`
- Completion data `integer`
- Failures blocked, budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local result = Forma.Storage.Restore(backup.id,currentRevision, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Storage.GetRevision(scope, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read

Read the monotonic package partition commit revision for coordinated maintenance without listing subjects.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `scope` → `FormaScope` scope
- `done` → `FormaStorageGetRevisionCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageGetRevisionResult`
- Completion data `integer`
- Failures blocked, budget_exceeded, cancelled, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local result = Forma.Storage.GetRevision("resource", function(result) if result.success then accept(result.data) end end)
```

## `Forma.Database.Execute(statement, arguments, done)`

Proposal · proposed · native pending · database · 0.6.0 · server · server · database.execute

Bind named values to an operator-approved prepared transaction. Return an array of row maps without credentials.

Minimum runtime by role — server 0.7.0

- `statement` → `string` statement
- `arguments` → `FormaPayload` arguments
- `done` → `FormaDatabaseExecuteCallback` One completion on the owning game thread unless the state stops
- Returns `FormaDatabaseExecuteResult`
- Completion data `table[]`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related none

```lua
Forma.Database.Execute("scores.top",{limit=5},function(r) if r.success then Forma.Log.Info("Loaded") end end)
```

## `Forma.Files.Read(path, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read

Read bounded UTF-8 text below private data storage for the current role.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `path` → `string` path
- `done` → `FormaFilesReadCallback` One completion on the owning game thread unless the state stops
- Returns `FormaFilesReadResult`
- Completion data `string`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Files.Write, Files.List, Files.Delete

```lua
Forma.Files.Read("notes.txt",function(r) if r.success then Forma.Log.Info(r.data) end end)
```

## `Forma.Files.Write(path, text, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.write

Atomically replace private text via a same-directory temporary file. Retain old data on failure.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `path` → `string` path
- `text` → `string` text
- `done` → `FormaFilesWriteCallback` One completion on the owning game thread unless the state stops
- Returns `FormaFilesWriteResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Files.Read, Files.List, Files.Delete

```lua
Forma.Files.Write("notes.txt","ready",function(_) end)
```

## `Forma.Files.List(prefix, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read

Return at most 256 visible private file names matching a relative prefix in byte order. Fail on overflow or unsafe entries.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `prefix` → `string` prefix
- `done` → `FormaFilesListCallback` One completion on the owning game thread unless the state stops
- Returns `FormaFilesListResult`
- Completion data `string[]`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Files.Read, Files.Write, Files.Delete

```lua
local result = Forma.Files.List("cache/", function(result) if result.success then accept(result.data) end end)
```

## `Forma.Files.Delete(path, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.write

Remove one owned private data file under the same no-follow rules as Write. Never remove directories or loaded scripts.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `path` → `string` path
- `done` → `FormaFilesDeleteCallback` One completion on the owning game thread unless the state stops
- Returns `FormaFilesDeleteResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Files.Read, Files.Write, Files.List

```lua
local result = Forma.Files.Delete("cache/old.json", function(result) if result.success then accept(result.data) end end)
```

## `Forma.Secrets.Get(name)`

Proposal · proposed · native pending · vault · 0.6.0 · server · server · secrets.read

Resolve an operator vault binding to a non-readable endpoint-scoped credential token.

Minimum runtime by role — server 0.7.0

- `name` → `string` name
- Returns `FormaSecretsGetResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related none

```lua
local auth = Forma.Secrets.Get("catalog")
```

## `Forma.HTTP.Request(endpoint, body, done, secret)`

Proposal · proposed · native pending · http · 0.6.0 · server · server · http.request

POST a JSON value to a configured HTTPS endpoint. Return status and bounded response text even for HTTP errors.

Minimum runtime by role — server 0.7.0

- `endpoint` → `string` endpoint
- `body` → `FormaPayload` body
- `done` → `FormaHTTPRequestCallback` One completion on the owning game thread unless the state stops
- `secret?` → `FormaSecretHandle` Endpoint-scoped vault reference, omitted for public endpoints (default nil)
- Returns `FormaHTTPRequestResult`
- Completion data `FormaResponse`
- Failures blocked, budget_exceeded, cancelled, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related none

```lua
Forma.HTTP.Request("catalog",{sku="hat"},function(r) if r.success then Forma.Log.Info(tostring(r.data.status)) end end,auth.data)
```

## `Forma.JSON.Encode(value)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · json.encode

Encode a transferable value as compact UTF-8 JSON with sorted object keys.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `value` → `FormaPayload` value
- Returns `FormaJSONEncodeResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related JSON.Decode

```lua
local text = Forma.JSON.Encode({coins=3})
```

## `Forma.JSON.Decode(text)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · json.decode

Parse one JSON value with duplicate-key rejection and portable value limits.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `text` → `string` text
- Returns `FormaJSONDecodeResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related JSON.Encode

```lua
local record = Forma.JSON.Decode('{"coins":3}')
```

## `Forma.Vehicles.Create(asset, pose)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.create

Spawn an owned vehicle prefab with vacant indexed seats and engine off after clearance checks.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `asset` → `FormaAssetId` asset
- `pose` → `FormaTransform` World transform in metres and degrees
- Returns `FormaVehiclesCreateResult`
- Failures blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner spawning resource, Destroy on owner stop or map exit and invalidate all observing handles.
- Related Vehicles.GetState, Vehicles.Enter, Vehicles.Exit

```lua
local car = Forma.Vehicles.Create("myvehicles.sedan",pose)
```

## `Forma.Vehicles.GetState(vehicle)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Read ordered seats, engine flag and scalar speed in metres per second.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- Returns `FormaVehiclesGetStateResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Vehicles.Create, Vehicles.Enter, Vehicles.Exit

```lua
local state = Forma.Vehicles.GetState(car.data)
```

## `Forma.Vehicles.Enter(vehicle, seat, player)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Reserve and occupy a free one-based seat for a nearby unseated participant atomically.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `seat` → `integer` One-based seat index, with 1 reserved for the driver
- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, conflict, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Exit

```lua
Forma.Vehicles.Enter(car.data,1,id)
```

## `Forma.Vehicles.Exit(player)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Release the occupied seat only after locating a clear adjacent exit point.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, invalid_arguments, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
Forma.Vehicles.Exit(id)
```

## `Forma.Vehicles.SetEngine(vehicle, running)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Change propulsion availability on an owned vehicle without assigning a driver.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `running` → `boolean` running
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, not_owned, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
Forma.Vehicles.SetEngine(car.data,true)
```

## `Forma.Vehicles.Configure(vehicle, controls)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Replace lights, door set and approved paint on an owned vehicle. Reject invalid door indices as one transaction.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `controls` → `FormaVehicleControls` controls
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
Forma.Vehicles.Configure(car,{lights=true,openDoors={1},paint=tint})
```

## `Forma.Vehicles.GetSpec(asset)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Discover a vehicle class, compatible control keys, drive type, seat and wheel counts before spawning.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `asset` → `FormaAssetId` asset
- Returns `FormaVehiclesGetSpecResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local result = Forma.Vehicles.GetSpec("demo.ferry")
```

## `Forma.Vehicles.Telemetry(vehicle)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Read the latest published RPM, gear, normalized integrity and per-wheel contact samples for supported systems.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- Returns `FormaVehiclesTelemetryResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local result = Forma.Vehicles.Telemetry(taxi)
```

## `Forma.Vehicles.SetEquipment(vehicle, patch)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Apply window indices, indicator state, bounded horn, siren and livery changes as one driver-authorized patch. Reject unsupported fields.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `patch` → `FormaEquipmentPatch` patch
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local result = Forma.Vehicles.SetEquipment(taxi,{indicators="hazards",hornMs=250})
```

## `Forma.Vehicles.Repair(vehicle, amount, wheel)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Restore a normalized fraction of body or indexed wheel integrity capped at one. Costs belong to the caller.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `amount` → `number` amount
- `wheel?` → `integer` wheel (default nil)
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local result = Forma.Vehicles.Repair(taxi,0.25)
```

## `Forma.Vehicles.GetSystems(vehicle)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Snapshot switchable equipment and class controls from the last published vehicle revision. Unsupported class records are absent.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- Returns `FormaVehiclesGetSystemsResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local result = Forma.Vehicles.GetSystems(taxi)
```

## `Forma.Vehicles.SetSystems(vehicle, patch)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Apply one compatible class patch to an authorized vehicle. Validate installed option keys and safety interlocks before committing any field.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `patch` → `FormaVehicleSystemsPatch` patch
- Returns `FormaResult`
- Failures blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local result = Forma.Vehicles.SetSystems(plane,{flight={gearDown=true,flaps=0.5}})
```

## `Forma.Weapons.Equip(player, weapon)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Check entitlement and restore the retained ammo snapshot for a holstered item. Use authored initial ammo only on first equip.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `weapon` → `FormaAssetId` weapon
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, invalid_arguments, not_owned, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Fire, Weapons.GetState, Weapons.Configure

```lua
Forma.Weapons.Equip(id,"demo.launcher")
```

## `Forma.Weapons.Fire(player, direction)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Validate cooldown, aim cone and ammo before tracing a normalized direction from the authoritative muzzle. Emit authored damage on hit.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `direction` → `FormaVector3` Normalized world-space direction
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, invalid_arguments, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.GetState, Weapons.Configure

```lua
Forma.Weapons.Fire(id,forward)
```

## `Forma.Weapons.GetState(entity)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, client, server · local · weapons.read

Read the equipped game item and visible magazine, reserve, reload and selected mode state.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaWeaponsGetStateResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Weapons.Equip, Weapons.Fire, Weapons.Configure

```lua
local result = Forma.Weapons.GetState(pawn)
```

## `Forma.Weapons.Configure(entity, options)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Resolve compatible projectile, recoil and spread game assets plus attachment slots, mode and cosmetic skin before equipping the patch.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `options` → `FormaWeaponOptions` options
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.Configure(pawn,arcadeLoadout)
```

## `Forma.Weapons.Reload(entity, done)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Reserve available game ammo, fill at the authored cue and return the committed state. Interrupted precommit reload returns the reservation.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `done` → `FormaWeaponsReloadCallback` One completion on the owning game thread unless the state stops
- Returns `FormaWeaponsReloadResult`
- Completion data `FormaWeaponState`
- Failures blocked, budget_exceeded, callback_error, cancelled, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.Reload(pawn, function(r) if not r.success then return end end)
```

## `Forma.Weapons.SetReserve(entity, count)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Set reserve units within the equipped asset capacity. Refuse changes during a pending reload.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `count` → `integer` count
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.SetReserve(pawn,12)
```

## `Forma.Weapons.Unequip(entity)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Holster an owned equipped weapon, stop firing and retain its inventory-independent ammo snapshot for the next equip of the same asset.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.Unequip(pawn)
```

## `Forma.Weapons.GetCombat(entity)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, client, server · local · weapons.read

Read audience-visible equipped asset, aiming state and remaining cooldown in simulation milliseconds. Omit weapon when empty.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaWeaponsGetCombatResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.GetCombat(pawn)
```

## `Forma.Damage.OnHit(callback)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.read

Observe validated damage amounts and native source attribution before gameplay health policy.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `callback` → `FormaDamageCallback` Non-yielding handler retained by this resource
- Returns `FormaDamageOnHitResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Damage.Apply, Damage.Resolve

```lua
local hook = Forma.Damage.OnHit(function(hit) Forma.Log.Info(hit.target) end)
```

## `Forma.Damage.Apply(entity, request)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.apply

Apply one finite nonnegative gameplay hit after modifiers. Derive source and hit region from trusted context. Never accept a supplied attacker ID.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `request` → `FormaDamageRequest` request
- Returns `FormaDamageApplyResult`
- Failures blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Damage.OnHit, Damage.Resolve

```lua
local result = Forma.Damage.Apply(target,{kind="demo.frost",amount=8})
```

## `Forma.Damage.Resolve(entity, request)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.apply + health.control

Require health.control as well. Validate the hit and health plans together, subtract final accepted points once and publish one receipt. Skip Damage.OnHit on this path to avoid a second health debit.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `request` → `FormaDamageRequest` request
- Returns `FormaDamageResolveResult`
- Failures blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Damage.OnHit, Damage.Apply

```lua
local result = Forma.Damage.Resolve(robot,{kind="demo.cold",amount=8})
```

## `Forma.AI.Move(npc, goal, done)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Drive an owned NPC via navigation until within 0.25 metres. Cancellation halts steering.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `npc` → `FormaEntityHandle` npc
- `goal` → `FormaVector3` goal
- `done` → `FormaAIMoveCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAIMoveResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, cancelled, invalid_arguments, invalid_handle, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related AI.SetBehaviour, AI.Spawn, AI.Order

```lua
local path = Forma.AI.Move(npc,goal,function(r) Forma.Log.Info(r.code) end)
```

## `Forma.AI.SetBehaviour(npc, behaviour)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Replace the approved behaviour graph on an owned NPC after cancelling active movement.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `npc` → `FormaEntityHandle` npc
- `behaviour` → `FormaAssetId` behaviour
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related AI.Move, AI.Spawn, AI.Order

```lua
Forma.AI.SetBehaviour(npc,"demo.patrol")
```

## `Forma.AI.Spawn(asset, pose, profile)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Spawn one owned agent using a compatible navigation, crowd, perception and behaviour profile. Reject occupied starts.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `asset` → `FormaAssetId` asset
- `pose` → `FormaTransform` World transform in metres and degrees
- `profile` → `FormaAgentProfile` profile
- Returns `FormaAISpawnResult`
- Failures blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related AI.Move, AI.SetBehaviour, AI.Order

```lua
local result = Forma.AI.Spawn("demo.guide",pose,guideProfile)
```

## `Forma.AI.Order(agent, order, done)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Schedule one exclusive native follow, patrol, pursue or interaction order. Cancellation returns the agent to its previous behaviour.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `agent` → `FormaEntityHandle` agent
- `order` → `FormaBehaviourOrder` order
- `done` → `FormaAIOrderCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAIOrderResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local result = Forma.AI.Order(guide,{kind="follow",target=heroId,distance=3}, function(r) if not r.success then return end end)
```

## `Forma.AI.Perception(agent)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.read

Read up to 32 recent permitted stimuli ordered by strength then source ID. Exclude hidden actors.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `agent` → `FormaEntityHandle` agent
- Returns `FormaAIPerceptionResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local result = Forma.AI.Perception(guard)
```

## `Forma.AI.SetRelation(faction, other, relation)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Lease a directional relationship between registered factions in this instance. Restore the base relationship at release.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `faction` → `string` faction
- `other` → `string` other
- `relation` → `FormaRelation` relation
- Returns `FormaAISetRelationResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local result = Forma.AI.SetRelation("demo.red","demo.blue","hostile")
```

## `Forma.AI.GetState(agent)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.read

Read current behaviour, faction, order and permitted target from an owned agent. Hide a lost target immediately.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `agent` → `FormaEntityHandle` agent
- Returns `FormaAIGetStateResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local result = Forma.AI.GetState(guard)
```

## `Forma.AI.OrderGroup(group, done)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Start a coordinated order for one to sixteen distinct owned agents in caller order. Reserve paths as a group and cancel remaining orders on first loss.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `group` → `FormaSquadOrder` group
- `done` → `FormaAIOrderGroupCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAIOrderGroupResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local result = Forma.AI.OrderGroup({agents={leftId,rightId},order=patrol,spacing=2}, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Audio.Play(clip, position)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Start a spatial one-shot at world position and expire the token at natural end.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `clip` → `FormaAssetId` clip
- `position` → `FormaVector3` World point in metres
- Returns `FormaAudioPlayResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.SetVolume, Audio.Stop, Audio.PlayLoop

```lua
local chime = Forma.Audio.Play("demo.bell",point)
```

## `Forma.Audio.SetVolume(sound, gain)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Set linear gain between zero and one on this playback.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `sound` → `FormaSoundHandle` sound
- `gain` → `number` Linear volume from zero through one
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.Stop, Audio.PlayLoop

```lua
Forma.Audio.SetVolume(chime.data,0.5)
```

## `Forma.Audio.Stop(sound)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Stop playback immediately and release its voice.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `sound` → `FormaSoundHandle` sound
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.SetVolume, Audio.PlayLoop

```lua
Forma.Audio.Stop(chime.data)
```

## `Forma.Audio.PlayLoop(clip, position, options)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Start spatial audio with an approved mixer category, pitch and fade. Stop on owner teardown or through Audio.Stop.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `clip` → `FormaAssetId` clip
- `position` → `FormaVector3` World point in metres
- `options` → `FormaAudioOptions` options
- Returns `FormaAudioPlayLoopResult`
- Failures budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local motor = Forma.Audio.PlayLoop(clip,point,options)
```

## `Forma.Audio.PlayLocal(clip, options)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Start an approved non-spatial cue on a permitted gameplay bus using the local listener.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `clip` → `FormaAssetId` clip
- `options` → `FormaAudioOptions` options
- Returns `FormaAudioPlayLocalResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local result = Forma.Audio.PlayLocal("demo.bell",options)
```

## `Forma.Audio.Attach(clip, entity, socket, options)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Track a visible socket with a spatial source. Stop when its target disappears.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `clip` → `FormaAssetId` clip
- `entity` → `FormaEntityHandle` entity
- `socket` → `string` socket
- `options` → `FormaAudioOptions` options
- Returns `FormaAudioAttachResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local result = Forma.Audio.Attach("demo.motor",drone,"hub",options)
```

## `Forma.Audio.Control(sound, patch)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Apply pause, pitch, gain envelope and optional spatial attenuation as one change. Reject attenuation on non-spatial voices.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `sound` → `FormaSoundHandle` sound
- `patch` → `FormaAudioPatch` patch
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local result = Forma.Audio.Control(motor,{gain=0.2,fadeMs=300})
```

## `Forma.Audio.SetGroup(category, gain)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Multiply owned gameplay bus gain by a factor in zero through one. Exclude voice and system buses.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `category` → `string` category
- `gain` → `number` Linear volume from zero through one
- Returns `FormaAudioSetGroupResult`
- Failures blocked, budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local result = Forma.Audio.SetGroup("effects",0.6)
```

## `Forma.Audio.GetState(sound)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Snapshot current clip seconds, duration, pause, looping, pitch and pre-bus gain of an owned source.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `sound` → `FormaSoundHandle` sound
- Returns `FormaAudioGetStateResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local result = Forma.Audio.GetState(music)
```

## `Forma.Audio.Playlist(playlist)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Queue one to 32 approved local cues in order under one sound handle, with optional looping and bounded crossfade. Stop releases every queued pin.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `playlist` → `FormaPlaylist` playlist
- Returns `FormaAudioPlaylistResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Stop playback and release all pins on end, explicit stop or teardown.
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local result = Forma.Audio.Playlist({clips={"demo.rain","demo.wind"},loop=true,crossfadeMs=400,category="ambience"})
```

## `Forma.Audio.Seek(sound, seconds)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Seek within the current seekable clip in seconds without changing the pause flag. Reject live or crossfading sources.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `sound` → `FormaSoundHandle` sound
- `seconds` → `number` seconds
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local result = Forma.Audio.Seek(music,2.5)
```

## `Forma.Effects.Play(effect, pose)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play

Start a local approved particle effect until natural end or unsubscribe.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `effect` → `FormaAssetId` effect
- `pose` → `FormaTransform` World transform in metres and degrees
- Returns `FormaEffectsPlayResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Effects.Attach

```lua
local sparks = Forma.Effects.Play("demo.spark",pose)
```

## `Forma.Effects.Attach(entity, socket, effect)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play

Attach local particles to a permitted socket until unsubscribe or stream exit.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `socket` → `string` socket
- `effect` → `FormaAssetId` effect
- Returns `FormaEffectsAttachResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Effects.Play

```lua
local trail = Forma.Effects.Attach(car,"rear","demo.smoke")
```

## `Forma.Materials.SetColor(entity, parameter, color)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit

Override an exposed tint on this client until stream exit or cleanup. Reject hidden parameters.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `parameter` → `string` parameter
- `color` → `FormaColor` color
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Materials.SetTexture

```lua
Forma.Materials.SetColor(prop,"Tint",{r=1,g=0,b=0,a=1})
```

## `Forma.Materials.SetTexture(entity, slot, parameter, texture)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit

Pin an approved texture on a declared dynamic material parameter until release. Reject unexposed slots.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `slot` → `string` Exact named slot exposed by the asset
- `parameter` → `string` parameter
- `texture` → `FormaAssetId` texture
- Returns `FormaMaterialsSetTextureResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Materials.SetColor

```lua
local result = Forma.Materials.SetTexture(sign,"panel","Logo","demo.badge")
```

## `Forma.Textures.Compose(layers)`

Proposal · proposed · native pending · composition · 0.8.0 · standalone, client · presentation · textures.create

Composite one to eight loaded approved equal-size images bottom to top using source-over into a transient texture.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `layers` → `FormaAssetId[]` layers
- Returns `FormaTexturesComposeResult`
- Failures budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Release on owner stop. Live previews retain a reference until destroyed.
- Related Textures.Release

```lua
local design = Forma.Textures.Compose({"demo.base","mybrand.logo"})
```

## `Forma.Textures.Release(texture)`

Proposal · proposed · native pending · composition · 0.8.0 · standalone, client · presentation · textures.create

Drop one owned composition handle. Existing preview uses retain internal pins until disposal and render fence completion.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `texture` → `FormaTextureHandle` texture
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Textures.Compose

```lua
local result = Forma.Textures.Release(logo)
```

## `Forma.Attachments.Attach(child, parent, socket)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · attachments.edit

Snap owned child to an approved parent bone or socket. Reject cycles and cross-instance links.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `child` → `FormaEntityHandle` child
- `parent` → `FormaEntityHandle` parent
- `socket` → `string` socket
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Attachments.Detach, Attachments.GetParent, Attachments.Bind

```lua
Forma.Attachments.Attach(hat,avatar,"head")
```

## `Forma.Attachments.Detach(child)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · attachments.edit

Unparent an owned child preserving world pose and zeroing relative velocity.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `child` → `FormaEntityHandle` child
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Attachments.Attach, Attachments.GetParent, Attachments.Bind

```lua
Forma.Attachments.Detach(hat)
```

## `Forma.Attachments.GetParent(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Return the visible parent ID, bone or socket and relative pose. Root entities report not_found.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaAttachmentsGetParentResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Attachments.Attach, Attachments.Detach, Attachments.Bind

```lua
local result = Forma.Attachments.GetParent(prop)
```

## `Forma.Attachments.Bind(child, parent, socket, offset)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · attachments.edit

Attach a prop with an offset in socket space until release. Reject cycles and retain world pose on detach.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `child` → `FormaEntityHandle` child
- `parent` → `FormaEntityHandle` parent
- `socket` → `string` socket
- `offset` → `FormaTransform` offset
- Returns `FormaAttachmentsBindResult`
- Failures blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Attachments.Attach, Attachments.Detach, Attachments.GetParent

```lua
local result = Forma.Attachments.Bind(tool,robot,"grip",offset)
```

## `Forma.Network.On(topic, schema, callback)`

Proposal · proposed · native pending · network · 0.7.0 · standalone, client, server · local · network.receive

Register one destination handler for a declared incoming route. Validate fields before invoking it with native context.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `topic` → `string` Allowlisted topic for this direction and message kind
- `schema` → `FormaSchema` schema
- `callback` → `FormaMessageCallback` Non-yielding handler retained by this resource
- Returns `FormaNetworkOnResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove handler on explicit release or owner stop. Drop queued deliveries to retired generations., discard pending messages
- Related Network.Send, Network.SendTo, Network.Broadcast

```lua
local hook = Forma.Network.On("ping",{fields={n="integer"}},function(ctx,p) return {success=true,code="ok",message=""} end)
```

## `Forma.Network.Send(topic, payload)`

Proposal · proposed · native pending · network · 0.7.0 · client · client · network.client

Enqueue a one-way message to the current authority. Acceptance only confirms local queueing.

Minimum runtime by role — client 0.7.0

- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, disconnected, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related Network.On, Network.SendTo, Network.Broadcast

```lua
Forma.Network.Send("ping",{n=1})
```

## `Forma.Network.SendTo(player, topic, payload)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server

Queue a validated message for one authenticated session in the caller's instance.

Minimum runtime by role — server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, disconnected, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related Network.On, Network.Send, Network.Broadcast

```lua
Forma.Network.SendTo(id,"score",{points=1})
```

## `Forma.Network.Broadcast(topic, payload)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server

Enqueue to a snapshot of all instance participants. Reject the whole batch if queue capacity is insufficient.

Minimum runtime by role — server 0.7.0

- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, disconnected, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related Network.On, Network.Send, Network.SendTo

```lua
Forma.Network.Broadcast("round",{active=true})
```

## `Forma.Network.Request(topic, payload, done)`

Proposal · proposed · native pending · network · 0.7.0 · client · client · network.client

Send to the paired server resource. Deliver its validated handler result once or fail after five seconds.

Minimum runtime by role — client 0.7.0

- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- `done` → `FormaNetworkRequestCallback` One completion on the owning game thread unless the state stops
- Returns `FormaNetworkRequestResult`
- Completion data `table|nil`
- Failures budget_exceeded, callback_error, cancelled, disconnected, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, discard pending messages
- Related Network.On, Network.Send, Network.SendTo

```lua
Forma.Network.Request("buy",{sku="hat"},function(r) Forma.Log.Info(r.code) end)
```

## `Forma.Server.GetInfo()`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.read

Read the public server descriptor and connected count without transport addresses.

Minimum runtime by role — server 0.7.0

- Returns `FormaServerGetInfoResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Server.OnConnection

```lua
local server = Forma.Server.GetInfo()
```

## `Forma.Server.OnConnection(callback)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.read

Observe admitted joins and final disconnects in authority order with stable IDs.

Minimum runtime by role — server 0.7.0

- `callback` → `FormaConnectionCallback` Non-yielding handler retained by this resource
- Returns `FormaServerOnConnectionResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Server.GetInfo

```lua
local hook = Forma.Server.OnConnection(function(id,online) Forma.Log.Info(id) end)
```

## `Forma.Session.Get()`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · session.read

Snapshot the current session identity, host mode and active flag.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- Returns `FormaSessionGetResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Session.OnChange, Session.Search, Session.Join

```lua
local session = Forma.Session.Get()
```

## `Forma.Session.OnChange(callback)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · session.read

Observe activation and deactivation transitions after subscribing. Read initial status separately.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `callback` → `FormaSessionCallback` Non-yielding handler retained by this resource
- Returns `FormaSessionOnChangeResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Session.Get, Session.Search, Session.Join

```lua
local hook = Forma.Session.OnChange(function(s) Forma.Log.Info(s.id) end)
```

## `Forma.Session.Search(query, done)`

Proposal · proposed · native pending · admission · 0.11.0 · client · client · session.search

Return up to 32 operator-listed compatible lobbies sorted by measured ping then public ID. Never expose endpoints or private lobbies.

Minimum runtime by role — client 0.11.0

- `query` → `FormaLobbyQuery` query
- `done` → `FormaSessionSearchCallback` One completion on the owning game thread unless the state stops
- Returns `FormaSessionSearchResult`
- Completion data `FormaLobby[]`
- Failures budget_exceeded, cancelled, disconnected, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Session.Get, Session.OnChange, Session.Join

```lua
local result = Forma.Session.Search({mode="race",region="eu",maxPingMs=120}, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Session.Join(lobby, done)`

Proposal · proposed · native pending · admission · 0.11.0 · client · client · session.join

Request a user-confirmed host-managed join by listed ID. Revalidate compatibility, admission and capacity before leaving the lobby. Exclude live character transfers.

Minimum runtime by role — client 0.11.0

- `lobby` → `string` lobby
- `done` → `FormaSessionJoinCallback` One completion on the owning game thread unless the state stops
- Returns `FormaSessionJoinResult`
- Completion data `FormaSessionInfo`
- Failures blocked, budget_exceeded, cancelled, conflict, disconnected, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Session.Get, Session.OnChange, Session.Search

```lua
local result = Forma.Session.Join(listing.id, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Session.Leave(done)`

Proposal · proposed · native pending · network · 0.7.0 · client · client · session.join

Ask the native menu to confirm leaving the active session and return to the local lobby. Denial keeps the peer connected.

Minimum runtime by role — client 0.7.0

- `done` → `FormaSessionLeaveCallback` One completion on the owning game thread unless the state stops
- Returns `FormaSessionLeaveResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, cancelled, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Session.Get, Session.OnChange, Session.Search

```lua
local result = Forma.Session.Leave(function(result) if result.success then accept(result.data) end end)
```

## `Forma.Replication.SetVisible(entity, players)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · replication.control

Replace visibility allowlist for an owned entity. An empty list hides it from every remote peer.

Minimum runtime by role — server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `players` → `FormaPlayerId[]` players
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Replication.GetAuthority, Replication.GetAudience

```lua
Forma.Replication.SetVisible(crate,{id})
```

## `Forma.Replication.GetAuthority(entity)`

Proposal · proposed · native pending · network · 0.7.0 · standalone, client, server · local · entities.read

Read the visible simulation owner and control lease epoch. The snapshot grants no command privileges.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaReplicationGetAuthorityResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Replication.SetVisible, Replication.GetAudience

```lua
local result = Forma.Replication.GetAuthority(car)
```

## `Forma.Replication.GetAudience(entity)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · replication.control

List current eligible peers for an owned entity after instance, interest and visibility filtering, with audience revision.

Minimum runtime by role — server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaReplicationGetAudienceResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Replication.SetVisible, Replication.GetAuthority

```lua
local result = Forma.Replication.GetAudience(car)
```

## `Forma.State.Set(key, value)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write

Publish a resource key to its instance replicas with increasing server revision. Values are public to those peers.

Minimum runtime by role — standalone 0.7.0, server 0.7.0

- `key` → `string` key
- `value` → `FormaPayload` value
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related State.Subscribe, State.Get, State.Delete

```lua
Forma.State.Set("round.score",5)
```

## `Forma.State.Subscribe(key, callback)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read

Receive the current value next tick if present then newer snapshots. Intermediate changes may coalesce.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `key` → `string` key
- `callback` → `FormaStateCallback` Non-yielding handler retained by this resource
- Returns `FormaStateSubscribeResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related State.Set, State.Get, State.Delete

```lua
local hook = Forma.State.Subscribe("round.score",function(k,v) Forma.Log.Info(tostring(v)) end)
```

## `Forma.State.Get(key)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read

Read the latest visible replicated value with its revision. Reject absent or withdrawn keys.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `key` → `string` key
- Returns `FormaStateGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, missing_key, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related State.Set, State.Subscribe, State.Delete

```lua
local result = Forma.State.Get("round.score")
```

## `Forma.State.Delete(key, revision)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write

Compare revision and publish a tombstone at the next revision. Retain the revision fence until the instance ends.

Minimum runtime by role — standalone 0.7.0, server 0.7.0

- `key` → `string` key
- `revision` → `integer` revision
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_payload, missing_key, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related State.Set, State.Subscribe, State.Get

```lua
local result = Forma.State.Delete("round.score",score.revision)
```

## `Forma.Instances.Create(map)`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.create

Allocate an isolated simulation of a preloaded map with no initial members.

Minimum runtime by role — server 0.7.0

- `map` → `FormaMapId` map
- Returns `FormaInstancesCreateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Evacuate participants before owner teardown and invalidate all instance tokens.
- Related Instances.Move, Instances.Get, Instances.Destroy

```lua
local arena = Forma.Instances.Create("demo.arena")
```

## `Forma.Instances.Move(player, instance)`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control

Move an admitted player to a free default spawn and reset old replication visibility atomically.

Minimum runtime by role — server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `instance` → `FormaInstanceHandle` instance
- Returns `FormaResult`
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Instances.Create, Instances.Get, Instances.Destroy

```lua
Forma.Instances.Move(id,arena.data)
```

## `Forma.Instances.Get(instance)`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control

Read the owned isolated instance, authorized occupants and capacity before admitting players.

Minimum runtime by role — server 0.7.0

- `instance` → `FormaInstanceHandle` instance
- Returns `FormaInstancesGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Instances.Create, Instances.Move, Instances.Destroy

```lua
local result = Forma.Instances.Get(room)
```

## `Forma.Instances.Destroy(instance)`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control

Retire an empty owned instance after pending movement drains. Reject occupied instances and invalidate its handle on success.

Minimum runtime by role — server 0.7.0

- `instance` → `FormaInstanceHandle` instance
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Instances.Create, Instances.Move, Instances.Get

```lua
local result = Forma.Instances.Destroy(room)
```

## `Forma.Player.GetLocal()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · player.read

Resolve the primary local participant after login. The token expires at disconnect.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- Returns `FormaPlayerGetLocalResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner host owns participant, caller owns lookup token, discard detached snapshot, expire any borrowed token with its owner generation
- Related Player.GetInfo, Player.RequestTeleport, Player.GetPawn

```lua
local me = Forma.Player.GetLocal()
```

## `Forma.Player.GetInfo(player)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read

Snapshot identity and current pawn pose. Fail while the pawn is absent.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- Returns `FormaPlayerGetInfoResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Player.GetLocal, Player.RequestTeleport, Player.GetPawn

```lua
local info = Forma.Player.GetInfo(me.data)
```

## `Forma.Player.RequestTeleport(player, target)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · player.control

Move the authoritative pawn only to a loaded collision-free pose in this instance. Clear velocity.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `target` → `FormaTransform` target
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.GetInfo, Player.GetPawn

```lua
Forma.Player.RequestTeleport(player, spawn.transform)
```

## `Forma.Player.GetPawn(player)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · player.read

Resolve the currently possessed entity without assuming a humanoid rig. Fail in menus or during unpossession.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- Returns `FormaPlayerGetPawnResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local result = Forma.Player.GetPawn(pilot)
```

## `Forma.Player.Possess(player, pawn, controller, done)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess

Transfer control at a simulation boundary after checking driver lease, controller compatibility and vacant possession. Release the former pawn atomically.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `pawn` → `FormaEntityHandle` pawn
- `controller` → `FormaAssetId` controller
- `done` → `FormaPlayerPossessCallback` One completion on the owning game thread unless the state stops
- Returns `FormaPlayerPossessResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local result = Forma.Player.Possess(pilotId,drone,"demo.flight", function(r) if not r.success then return end end)
```

## `Forma.Player.Spectate(player, target)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess

Grant an audience-checked spectator view without control. Revoke immediately on loss of visibility.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `target` → `FormaEntityId` target
- Returns `FormaPlayerSpectateResult`
- Failures blocked, budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local result = Forma.Player.Spectate(viewerId,racerId)
```

## `Forma.Player.Unpossess(player, epoch)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess

Compare control epoch and release possession into the safe spectator lobby without destroying the pawn. Reject unsafe dismounts.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `epoch` → `integer` epoch
- Returns `FormaResult`
- Failures blocked, budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local result = Forma.Player.Unpossess(pilotId,control.epoch)
```

## `Forma.Player.GetId(player)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read

Resolve a visible authenticated participant token to its opaque player ID before selection and while unpossessed. No pawn or profile lookup is required.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- Returns `FormaPlayerGetIdResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local id = Forma.Player.GetId(player)
```

## `Forma.Players.List()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · player.read

List connected IDs in join order for this instance. Exclude queued connections.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- Returns `FormaPlayersListResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Players.Find

```lua
local roster = Forma.Players.List()
```

## `Forma.Players.Find(id)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read

Resolve an online visible participant within this instance. Clients see only replicated peers.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `id` → `FormaPlayerId` id
- Returns `FormaPlayersFindResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner host owns participant, caller owns lookup token, Invalidate on disconnect, instance exit or stop.
- Related Players.List

```lua
local peer = Forma.Players.Find(id)
```

## `Forma.Character.Select(player, id, done)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · character.control

Verify roster ownership and load saved character. Commit by replacing the pawn atomically and return CharacterInfo.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `id` → `FormaCharacterId` id
- `done` → `FormaCharacterSelectCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCharacterSelectResult`
- Completion data `FormaCharacterInfo`
- Failures blocked, budget_exceeded, callback_error, cancelled, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Character.Get, Character.Respawn, Character.Create

```lua
Forma.Character.Select(player,id,function(r) if r.success then Forma.Log.Info("Selected") end end)
```

## `Forma.Character.Get(player)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · character.read

Copy the selected public appearance and clothing. Exclude private account fields.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- Returns `FormaCharacterGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Character.Select, Character.Respawn, Character.Create

```lua
local avatar = Forma.Character.Get(player)
```

## `Forma.Character.Respawn(player, spawn, done)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · character.control

Possess a fresh pawn for the selected character at the first clear named spawn. Preserve the old pawn if preparation fails.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `spawn` → `string` spawn
- `done` → `FormaCharacterRespawnCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCharacterRespawnResult`
- Completion data `FormaPlayerHandle`
- Failures blocked, budget_exceeded, callback_error, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Character.Select, Character.Get, Character.Create

```lua
Forma.Character.Respawn(id,"spawn.default",function(r) Forma.Log.Info(r.code) end)
```

## `Forma.Character.Create(player, draft, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.control

Reserve an owner-scoped character ID and persist a validated initial look with revision one. Selection remains separate.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `draft` → `FormaAvatarDraft` draft
- `done` → `FormaCharacterCreateCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCharacterCreateResult`
- Completion data `FormaCharacterInfo`
- Failures budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Character.Select, Character.Get, Character.Respawn

```lua
local result = Forma.Character.Create(actor,{name="Mira",body="demo.robot"}, function(r) if not r.success then return end end)
```

## `Forma.Character.List(player, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.read

List the authenticated owner’s saved profiles in ID order without previews. A roster is limited to 32 live characters.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `done` → `FormaCharacterListCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCharacterListResult`
- Completion data `FormaCharacterInfo[]`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Character.Select, Character.Get, Character.Respawn

```lua
local result = Forma.Character.List(actor, function(r) if not r.success then return end end)
```

## `Forma.Character.Save(player, change, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.control

Commit name and optional outfit using the expected revision and current validated look. A conflict preserves both snapshots.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `change` → `FormaAvatarSave` change
- `done` → `FormaCharacterSaveCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCharacterSaveResult`
- Completion data `FormaCharacterInfo`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Character.Select, Character.Get, Character.Respawn

```lua
local result = Forma.Character.Save(actor,{id=hero.id,revision=rev,name="Mira"}, function(r) if not r.success then return end end)
```

## `Forma.Character.GetSaved(player, id, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.read

Read an owned saved appearance by stable roster ID without selecting the character or altering possession.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `id` → `FormaCharacterId` id
- `done` → `FormaCharacterGetSavedCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCharacterGetSavedResult`
- Completion data `FormaCharacterInfo`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Character.Select, Character.Get, Character.Respawn

```lua
local result = Forma.Character.GetSaved(ownerId,characterId, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Character.Delete(player, id, revision, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.control

Tombstone an inactive owned character after trusted host confirmation bound to player, ID and revision. Reject selected or transferring characters.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `id` → `FormaCharacterId` id
- `revision` → `integer` revision
- `done` → `FormaCharacterDeleteCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCharacterDeleteResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, cancelled, conflict, invalid_arguments, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Character.Select, Character.Get, Character.Respawn

```lua
local result = Forma.Character.Delete(playerId,old.id,old.revision, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Appearance.GetSchema(body)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · appearance.read

Return allowed slider names with inclusive min and max plus supported slots for this body.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `body` → `FormaAssetId` body
- Returns `FormaAppearanceGetSchemaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Appearance.Set, Appearance.GetProfile, Appearance.Apply

```lua
local limits = Forma.Appearance.GetSchema(avatar.data.body)
```

## `Forma.Appearance.Set(player, values)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · appearance.edit

Patch named sliders together after validating all ranges. Replicate only committed appearance.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `values` → `table<string,number>` values
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Appearance.GetSchema, Appearance.GetProfile, Appearance.Apply

```lua
Forma.Appearance.Set(player,{height=0.5})
```

## `Forma.Appearance.GetProfile(body)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · appearance.read

Return the cooked rig, compatible hair, skin, eyes, wearable layers and fallback IDs for a body.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `body` → `FormaAssetId` body
- Returns `FormaAppearanceGetProfileResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Appearance.GetSchema, Appearance.Set, Appearance.Apply

```lua
local result = Forma.Appearance.GetProfile("demo.robot")
```

## `Forma.Appearance.Apply(player, patch, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · appearance.edit

Resolve all supplied catalog IDs and approved sliders before swapping the look. Replicate one revision or leave the previous look intact.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `patch` → `FormaLookPatch` patch
- `done` → `FormaAppearanceApplyCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAppearanceApplyResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, callback_error, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Appearance.GetSchema, Appearance.Set, Appearance.GetProfile

```lua
local result = Forma.Appearance.Apply(actor,{eyes="demo.amber",hair="demo.crop"}, function(r) if not r.success then return end end)
```

## `Forma.Appearance.ListBodies(limit, cursor)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · appearance.read

Page authorized cooked body profiles by asset ID, including their supported wearables and templates.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `limit` → `integer` limit
- `cursor?` → `string` cursor (default nil)
- Returns `FormaAppearanceListBodiesResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Appearance.GetSchema, Appearance.Set, Appearance.GetProfile

```lua
local result = Forma.Appearance.ListBodies(16)
```

## `Forma.Clothing.IsCompatible(body, slot, wearable)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · clothing.read

Check skeleton, rig and slot tags against cooked metadata. Ownership is checked on equip.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `body` → `FormaAssetId` body
- `slot` → `string` Exact named slot exposed by the asset
- `wearable` → `FormaAssetId` wearable
- Returns `FormaClothingIsCompatibleResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Clothing.Equip, Clothing.ValidateDesign, Clothing.ApplyDesign

```lua
local fits = Forma.Clothing.IsCompatible(body,"head","demo.cap")
```

## `Forma.Clothing.Equip(player, slot, wearable)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · clothing.edit

Replace the default layer of one slot after entitlement and compatibility checks. Preserve compatible additional layers.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `slot` → `string` Exact named slot exposed by the asset
- `wearable` → `FormaAssetId` wearable
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.ValidateDesign, Clothing.ApplyDesign

```lua
Forma.Clothing.Equip(player,"head","demo.cap")
```

## `Forma.Clothing.ValidateDesign(body, design)`

Proposal · proposed · native pending · composition · 0.8.0 · standalone, client, server · local · clothing.read

Resolve a versioned template and approved decal stack. Return a canonical portable copy, with no ownership or entitlement implied.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `body` → `FormaAssetId` body
- `design` → `FormaDesign` design
- Returns `FormaClothingValidateDesignResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ApplyDesign

```lua
local validated = Forma.Clothing.ValidateDesign(body,design)
```

## `Forma.Clothing.ApplyDesign(player, design)`

Proposal · proposed · native pending · composition · 0.8.0 · standalone, server · authority · clothing.edit

Revalidate template revision, layer limits and entitlement at commit. Replicate canonical parameters, never raw textures.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `design` → `FormaDesign` design
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
Forma.Clothing.ApplyDesign(player,design)
```

## `Forma.Clothing.Unequip(player, slot, layer)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit

Remove one wearable layer and validate required coverage and underlying compatibility before publishing.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `slot` → `string` Exact named slot exposed by the asset
- `layer` → `integer` layer
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local result = Forma.Clothing.Unequip(actor,"outer",2)
```

## `Forma.Clothing.SetLayer(player, slot, layer, item)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit

Replace a declared wearable layer on the active body. Check entitlement, occlusion masks and required underlayers before publishing one outfit revision.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `slot` → `string` Exact named slot exposed by the asset
- `layer` → `integer` layer
- `item` → `FormaAssetId` item
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local result = Forma.Clothing.SetLayer(actor,"outer",2,"demo.coat")
```

## `Forma.Clothing.GetOutfit(player)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · clothing.read

Return the visible committed outfit with body, ordered layers, design recipes and appearance revision.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaClothingGetOutfitResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local result = Forma.Clothing.GetOutfit(actor)
```

## `Forma.Clothing.GetTemplate(template)`

Proposal · proposed · native pending · composition · 0.8.0 · standalone, client, server · local · clothing.read

Read the exact active template revision, allowed images, compatible bodies, slot and decal limit.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `template` → `FormaAssetId` template
- Returns `FormaClothingGetTemplateResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local result = Forma.Clothing.GetTemplate("demo.jacket")
```

## `Forma.Clothing.SaveOutfit(player, change, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit

Validate and persist one private named preset under its expected preset revision. Zero creates and does not equip.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `change` → `FormaOutfitChange` change
- `done` → `FormaClothingSaveOutfitCallback` One completion on the owning game thread unless the state stops
- Returns `FormaClothingSaveOutfitResult`
- Completion data `FormaSavedOutfit`
- Failures budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local result = Forma.Clothing.SaveOutfit(actor,{name="rain",revision=0,outfit=look}, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Clothing.ListOutfits(player, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · character.read

List the owner’s saved outfits by exact name, including unavailable recipes for repair. Maximum 32 presets.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `done` → `FormaClothingListOutfitsCallback` One completion on the owning game thread unless the state stops
- Returns `FormaClothingListOutfitsResult`
- Completion data `FormaSavedOutfit[]`
- Failures budget_exceeded, cancelled, invalid_arguments, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local result = Forma.Clothing.ListOutfits(actor, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Clothing.ApplyOutfit(player, outfit, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit

Compare active appearance revision then revalidate body, all layers, designs and entitlements. Commit one new outfit revision or preserve the whole previous look.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `outfit` → `FormaOutfit` outfit
- `done` → `FormaClothingApplyOutfitCallback` One completion on the owning game thread unless the state stops
- Returns `FormaClothingApplyOutfitResult`
- Completion data `FormaOutfit`
- Failures blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, not_owned, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local result = Forma.Clothing.ApplyOutfit(actor,look, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Clothing.DeleteOutfit(player, name, revision, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit

Delete exactly one private preset by revision. Leave active and saved character appearances intact.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `name` → `string` name
- `revision` → `integer` revision
- `done` → `FormaClothingDeleteOutfitCallback` One completion on the owning game thread unless the state stops
- Returns `FormaClothingDeleteOutfitResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, not_found, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local result = Forma.Clothing.DeleteOutfit(actor,"rain",3, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Animation.Play(player, clip, done)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · animation.play

Play one compatible cosmetic clip without root motion. Restore prior pose on completion or cancellation.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `clip` → `FormaAssetId` clip
- `done` → `FormaAnimationPlayCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAnimationPlayResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Animation.PlayMontage, Animation.Control, Animation.GetState

```lua
local dance = Forma.Animation.Play(player,"demo.wave",function(_) end)
```

## `Forma.Animation.PlayMontage(player, asset, options, cue, done)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · animation.play

Play a compatible cosmetic montage on an approved layer. Report authored cues once per crossing and blend out on cancellation. Ignore root motion.

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `asset` → `FormaAssetId` asset
- `options` → `FormaMotionOptions` options
- `cue` → `FormaCueCallback` cue
- `done` → `FormaAnimationPlayMontageCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAnimationPlayMontageResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Animation.Play, Animation.Control, Animation.GetState

```lua
Forma.Animation.PlayMontage(player,clip,options,function(cue) Forma.Log.Info(cue) end,function(r) Forma.Log.Info(r.code) end)
```

## `Forma.Animation.Control(task, patch)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Atomically adjust an owned motion task. Reject conflicting section and absolute seek, missing sections and authoritative root motion changes.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `task` → `FormaTaskHandle` Outstanding operation owned by the caller
- `patch` → `FormaPlaybackPatch` patch
- Returns `FormaAnimationControlResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Animation.Play, Animation.PlayMontage, Animation.GetState

```lua
local result = Forma.Animation.Control(dance,{paused=false,rate=1.2,weight=0.8})
```

## `Forma.Animation.GetState(task)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Read current section-local playback in seconds, duration and layer on a live animation task.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `task` → `FormaTaskHandle` Outstanding operation owned by the caller
- Returns `FormaAnimationGetStateResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local result = Forma.Animation.GetState(dance)
```

## `Forma.Animation.SetPose(entity, profile)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Apply a cooked pose layer compatible with the skeleton. Do not replace the animation graph.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `profile` → `FormaAssetId` profile
- Returns `FormaAnimationSetPoseResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local result = Forma.Animation.SetPose(bot,"demo.alert")
```

## `Forma.Animation.PlayOn(entity, clip, options, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Play a cosmetic animation on an exposed skeletal component of a visible entity with no motion authority. Stream loss cancels playback.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `clip` → `FormaAssetId` clip
- `options` → `FormaMotionOptions` options
- `done` → `FormaAnimationPlayOnCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAnimationPlayOnResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local result = Forma.Animation.PlayOn(wolf,"demo.howl",options, function(r) if not r.success then return end end)
```

## `Forma.Animation.GetClip(clip)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Discover cooked duration, rig, permitted layers, sections, ordered cues and motion policy for one visible animation.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `clip` → `FormaAssetId` clip
- Returns `FormaAnimationGetClipResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local result = Forma.Animation.GetClip("demo.wave")
```

## `Forma.Animation.List(entity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

List this resource’s active cosmetic tracks by layer with current task handles and blend state. Exclude private locomotion tracks.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaAnimationListResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local result = Forma.Animation.List(wolf)
```

## `Forma.Movement.SetMode(player, mode)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · movement.control

Set the authoritative movement constraint. Locked suppresses locomotion until changed or released.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `mode` → `FormaMovementMode` mode
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.Modify, Movement.GetProfile, Movement.ApplyProfile

```lua
Forma.Movement.SetMode(player,"locked")
```

## `Forma.Movement.Modify(player, speedScale)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · movement.control

Acquire one authoritative speed multiplier from 0.1 to 2 until unsubscribe or pawn loss. Lock takes precedence.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `speedScale` → `number` speed scale
- Returns `FormaMovementModifyResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.GetProfile, Movement.ApplyProfile

```lua
local slow = Forma.Movement.Modify(player,0.5)
```

## `Forma.Movement.GetProfile(pawn)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · movement.read

Copy effective movement tuning and registered mode from a compatible controller.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `pawn` → `FormaEntityHandle` pawn
- Returns `FormaMovementGetProfileResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Movement.SetMode, Movement.Modify, Movement.ApplyProfile

```lua
local result = Forma.Movement.GetProfile(runner)
```

## `Forma.Movement.ApplyProfile(pawn, profile)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Install exclusive validated locomotion tuning at the next prediction boundary. Unsupported modes cannot fall through to walking.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `pawn` → `FormaEntityHandle` pawn
- `profile` → `FormaMotionProfile` profile
- Returns `FormaMovementApplyProfileResult`
- Failures blocked, budget_exceeded, callback_error, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local result = Forma.Movement.ApplyProfile(runner,sprintProfile)
```

## `Forma.Movement.SetVelocity(pawn, velocity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Set a finite metres-per-second target inside the active movement envelope. Native collision and reconciliation remain active.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `pawn` → `FormaEntityHandle` pawn
- `velocity` → `FormaVector3` velocity
- Returns `FormaResult`
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local result = Forma.Movement.SetVelocity(drone,{x=0,y=0,z=3})
```

## `Forma.Movement.GetState(pawn)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · movement.read

Snapshot effective mode, supported transitions, velocity and authoritative prediction epoch from a visible pawn.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `pawn` → `FormaEntityHandle` pawn
- Returns `FormaMovementGetStateResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local result = Forma.Movement.GetState(runner)
```

## `Forma.Movement.Traverse(pawn, request, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Start one authored climb, mantle, slide or vault after reach and sweep checks. Recheck landing and return reconciled motion on completion.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `pawn` → `FormaEntityHandle` pawn
- `request` → `FormaTraversal` request
- `done` → `FormaMovementTraverseCallback` One completion on the owning game thread unless the state stops
- Returns `FormaMovementTraverseResult`
- Completion data `FormaMotionState`
- Failures blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, recursion_limit, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local result = Forma.Movement.Traverse(runner,{mode="vault",target=landing,profile="demo.low"}, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Health.Get(player)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · health.read

Read latest replicated health in points from zero to one hundred.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- Returns `FormaHealthGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Health.Set, Health.GetState, Health.Recover

```lua
local hp = Forma.Health.Get(player)
```

## `Forma.Health.Set(player, points)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · health.control

Replace health within inclusive bounds. Zero alone does not trigger respawn.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `points` → `number` points
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get, Health.GetState, Health.Recover

```lua
Forma.Health.Set(player,100)
```

## `Forma.Health.GetState(entity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · health.read

Read normalized life phase and numeric limits for a registered vitality component.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaHealthGetStateResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Health.Get, Health.Set, Health.Recover

```lua
local result = Forma.Health.GetState(robot)
```

## `Forma.Health.Recover(entity, amount)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control

Restore positive health up to maximum and lift downed state. Death requires the selected respawn policy.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `amount` → `number` amount
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get, Health.Set, Health.GetState

```lua
local result = Forma.Health.Recover(robot,10)
```

## `Forma.Health.Change(entity, delta)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control

Atomically apply a signed component-unit delta, clamp to limits and emit one changed event on actual change. Dead actors cannot be revived this way.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `delta` → `number` delta
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get, Health.Set, Health.GetState

```lua
local result = Forma.Health.Change(robot,-8)
```

## `Forma.Input.Register(name, defaults, callback)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Register a resource action with keyboard and controller defaults. Respect user overrides and focus.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `name` → `string` name
- `defaults` → `FormaAction` defaults
- `callback` → `FormaInputCallback` Non-yielding handler retained by this resource
- Returns `FormaInputRegisterResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Rebind, Input.PushContext, Input.Get

```lua
local jump = Forma.Input.Register("jump",{keyboard="Space",gamepad="South"},function(phase,value) end)
```

## `Forma.Input.Rebind(name, binding)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Save both device mappings for this local profile after checking reserved shortcuts.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `name` → `string` name
- `binding` → `FormaAction` binding
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Register, Input.PushContext, Input.Get

```lua
Forma.Input.Rebind("jump",{keyboard="J",gamepad="South"})
```

## `Forma.Input.PushContext(actions)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Push an exclusive context of owned action names below system UI. Pop on unsubscribe or shutdown and synthesize releases.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `actions` → `string[]` actions
- Returns `FormaInputPushContextResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Register, Input.Rebind, Input.Get

```lua
local menu = Forma.Input.PushContext({"select","back"})
```

## `Forma.Input.Get(action)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Read an owned action after remapping, including context suppression and the last normalized sample.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `action` → `string` action
- Returns `FormaInputGetResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local result = Forma.Input.Get("demo.use")
```

## `Forma.Camera.Create(pose, fov)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control

Allocate an inactive view with horizontal field of view strictly between 1 and 179 degrees. Enforce the same user comfort limits as SetFov.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `pose` → `FormaTransform` World transform in metres and degrees
- `fov` → `number` Horizontal viewing angle in degrees, strictly between 1 and 179
- Returns `FormaCameraCreateResult`
- Failures blocked, budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Blend, Camera.Restore, Camera.Follow

```lua
local view = Forma.Camera.Create(pose,70)
```

## `Forma.Camera.Blend(camera, durationMs)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control

Push the view above the gameplay camera and interpolate from the current pose over the duration.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `durationMs` → `integer` Duration in integer milliseconds
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, conflict, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Restore, Camera.Follow

```lua
Forma.Camera.Blend(view.data,300)
```

## `Forma.Camera.Restore(camera)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control

Pop the owned active view and reveal the most recent surviving view. Keep the camera available for another blend.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Follow

```lua
Forma.Camera.Restore(view.data)
```

## `Forma.Camera.Follow(camera, player, mode)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control

Track a visible pawn using first or third person authored offsets. Release tracking on pawn loss and restore the view.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `player` → `FormaPlayerHandle` Participant in the current instance
- `mode` → `string` mode
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
Forma.Camera.Follow(view,me,"third")
```

## `Forma.Camera.Attach(camera, entity, socket, offset)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control

Track a visible socket in local space until detached. Reject simultaneous follow controllers.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `entity` → `FormaEntityHandle` entity
- `socket` → `string` socket
- `offset` → `FormaTransform` offset
- Returns `FormaCameraAttachResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local result = Forma.Camera.Attach(shot,drone,"lens",offset)
```

## `Forma.Camera.SetFov(camera, degrees)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control

Set horizontal field of view strictly between 1 and 179 degrees within the player comfort envelope.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `degrees` → `number` degrees
- Returns `FormaResult`
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local result = Forma.Camera.SetFov(shot,75)
```

## `Forma.Camera.Effect(camera, effect, weight)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control

Layer a cooked post-process preset with normalized weight under accessibility limits.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `effect` → `FormaAssetId` effect
- `weight` → `number` weight
- Returns `FormaCameraEffectResult`
- Failures blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local result = Forma.Camera.Effect(shot,"demo.night",0.4)
```

## `Forma.Camera.Destroy(camera)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control

Cancel camera tracks and restore the preceding live view before freeing the owned camera.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local result = Forma.Camera.Destroy(shot)
```

## `Forma.Camera.GetState(camera)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control

Copy the evaluated world pose, FOV, active flag and permitted tracked entity after the latest camera update.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- Returns `FormaCameraGetStateResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local result = Forma.Camera.GetState(shot)
```

## `Forma.Voice.SetProximity(metres)`

Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control

Set an instance distance cap from zero to 100 metres. Zero disables proximity transmission.

Minimum runtime by role — server 0.11.0

- `metres` → `number` metres
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Voice.SetChannel, Voice.Activity, Voice.Effect

```lua
Forma.Voice.SetProximity(15)
```

## `Forma.Voice.SetChannel(player, channel)`

Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control

Move the participant to one authorized instance channel. Preserve mute, block and consent settings.

Minimum runtime by role — server 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- `channel` → `string` channel
- Returns `FormaResult`
- Failures budget_exceeded, disconnected, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Voice.SetProximity, Voice.Activity, Voice.Effect

```lua
Forma.Voice.SetChannel(id,"team.blue")
```

## `Forma.Voice.Activity(player)`

Proposal · proposed · native pending · voice · 0.11.0 · standalone, client · presentation · voice.activity

Return consent-filtered activity for one audible peer in a shared channel without exposing samples.

Minimum runtime by role — standalone 0.11.0, client 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaVoiceActivityResult`
- Failures blocked, budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Voice.SetProximity, Voice.SetChannel, Voice.Effect

```lua
local result = Forma.Voice.Activity(peer)
```

## `Forma.Voice.Effect(channel, preset)`

Proposal · proposed · native pending · voice · 0.11.0 · standalone, client · presentation · voice.effects

Apply an approved local receive filter to an opted-in channel after mute checks. Never expose raw audio.

Minimum runtime by role — standalone 0.11.0, client 0.11.0

- `channel` → `string` channel
- `preset` → `FormaAssetId` preset
- Returns `FormaVoiceEffectResult`
- Failures blocked, budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Voice.SetProximity, Voice.SetChannel, Voice.Activity

```lua
local result = Forma.Voice.Effect("squad","demo.radio")
```

## `Forma.Identity.Resolve(player)`

Proposal · proposed · native pending · identity · 0.11.0 · server · server · identity.read

Resolve a connected participant to a publisher-scoped opaque account ID without personal profile data.

Minimum runtime by role — server 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaIdentityResolveResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local account = Forma.Identity.Resolve(id)
```

## `Forma.Connections.IsAllowed(player, destination, done)`

Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit

Ask destination policy for a whitelist decision. Return boolean and fail closed when unavailable.

Minimum runtime by role — server 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- `destination` → `FormaDestination` Registered travel alias
- `done` → `FormaConnectionsIsAllowedCallback` One completion on the owning game thread unless the state stops
- Returns `FormaConnectionsIsAllowedResult`
- Completion data `boolean`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Connections.Request, Connections.Decide, Connections.OnRequest

```lua
Forma.Connections.IsAllowed(id,"north",function(r) if r.data then Forma.Log.Info("Allowed") end end)
```

## `Forma.Connections.Request(player, destination, done)`

Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit

Poll or create an admission ticket for this session and destination. Queued tickets include a positive position, approvals a single-use token and denials neither.

Minimum runtime by role — server 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- `destination` → `FormaDestination` Registered travel alias
- `done` → `FormaConnectionsRequestCallback` One completion on the owning game thread unless the state stops
- Returns `FormaConnectionsRequestResult`
- Completion data `FormaTicket`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Connections.IsAllowed, Connections.Decide, Connections.OnRequest

```lua
Forma.Connections.Request(id,"north",function(r) if r.success then Forma.Log.Info(r.data.status) end end)
```

## `Forma.Connections.Decide(request, allow)`

Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit

Resolve a pending inbound admission once subject to mandatory host policy and capacity.

Minimum runtime by role — server 0.11.0

- `request` → `string` request
- `allow` → `boolean` allow
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Connections.IsAllowed, Connections.Request, Connections.OnRequest

```lua
Forma.Connections.Decide(request,false)
```

## `Forma.Connections.OnRequest(callback)`

Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit

Deliver an authenticated inbound admission request with requestId, candidate sender and destination payload. Use Decide before deadline.

Minimum runtime by role — server 0.11.0

- `callback` → `FormaMessageCallback` Non-yielding handler retained by this resource
- Returns `FormaConnectionsOnRequestResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Connections.IsAllowed, Connections.Request, Connections.Decide

```lua
local sub = Forma.Connections.OnRequest(function(ctx,p) return Forma.Connections.Decide(ctx.requestId,false) end)
```

## `Forma.Travel.Transfer(player, character, token, arrival, done)`

Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer

Redeem a bound ticket and transfer the active character to a destination semantic anchor. Release source authority only on durable commit.

Minimum runtime by role — server 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- `character` → `FormaCharacterId` Selected character ID bound to the authenticated participant
- `token` → `string` Unexpired one-use admission token, never disclose to clients
- `arrival` → `string` Required semantic anchor in the destination map
- `done` → `FormaTravelTransferCallback` One completion on the owning game thread unless the state stops
- Returns `FormaTravelTransferResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, cancelled, conflict, disconnected, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Travel.Resolve

```lua
Forma.Travel.Transfer(id,character,token,"airport.arrival",function(r) Forma.Log.Info(r.code) end)
```

## `Forma.Travel.Resolve(destination, done)`

Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer

Resolve a registry destination into a public map and compatibility revision. Keep endpoints and admission secrets server-side.

Minimum runtime by role — server 0.11.0

- `destination` → `FormaDestination` Registered travel alias
- `done` → `FormaTravelResolveCallback` One completion on the owning game thread unless the state stops
- Returns `FormaTravelResolveResult`
- Completion data `FormaRouteInfo`
- Failures blocked, budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Travel.Transfer

```lua
local result = Forma.Travel.Resolve("hub.north", function(r) if not r.success then return end end)
```

## `Forma.Notifications.Show(message, durationMs)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · notifications.show

Queue a plain text toast for the requested duration without taking focus.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `message` → `string` message
- `durationMs` → `integer` Duration in integer milliseconds
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
Forma.Notifications.Show("Saved",2000)
```

## `Forma.UI.Confirm(question, done)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Ask a modal yes or no question. Deliver a boolean choice or cancelled on dismissal.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `question` → `string` question
- `done` → `FormaUIConfirmCallback` One completion on the owning game thread unless the state stops
- Returns `FormaUIConfirmResult`
- Completion data `boolean`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related UI.Select, UI.Progress, UI.Update

```lua
Forma.UI.Confirm("Leave?",function(r) if r.data then Forma.Log.Info("Leaving") end end)
```

## `Forma.UI.Select(title, choices, done)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Display ordered labels. Return the one-based selected index or cancelled on dismissal.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `title` → `string` title
- `choices` → `string[]` Ordered nonempty list of plain text labels
- `done` → `FormaUISelectCallback` One completion on the owning game thread unless the state stops
- Returns `FormaUISelectResult`
- Completion data `integer`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related UI.Confirm, UI.Progress, UI.Update

```lua
Forma.UI.Select("Route",{"City","Lake"},function(r) if r.success then Forma.Log.Info(tostring(r.data)) end end)
```

## `Forma.UI.Progress(label, fraction)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Create a non-modal bar with initial fraction in [0,1].

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `label` → `string` label
- `fraction` → `number` Progress from zero through one
- Returns `FormaUIProgressResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related UI.Confirm, UI.Select, UI.Update

```lua
local bar = Forma.UI.Progress("Loading",0)
```

## `Forma.UI.Update(view, fraction)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Replace the fraction on an owned progress bar without dismissing it.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `fraction` → `number` Progress from zero through one
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related UI.Confirm, UI.Select, UI.Progress

```lua
Forma.UI.Update(bar.data,0.75)
```

## `Forma.UI.Destroy(view)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Dispose an owned layout, bar, preview or web surface. Release focus, child handlers and listeners.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related UI.Confirm, UI.Select, UI.Progress

```lua
Forma.UI.Destroy(bar.data)
```

## `Forma.UI.Focus(view, capturePointer)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.focus

Push a focus context for an owned ready view. Pop to the nearest live predecessor when hidden or released.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `capturePointer` → `boolean` capture pointer
- Returns `FormaUIFocusResult`
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local result = Forma.UI.Focus(panel,true)
```

## `Forma.UI.Create(layout, callback)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Mount a closed native widget tree and dispatch user changes by element ID until destroyed. Reserve the whole view before showing it.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `layout` → `FormaLayout` layout
- `callback` → `FormaWidgetCallback` Non-yielding handler retained by this resource
- Returns `FormaUICreateResult`
- Failures budget_exceeded, invalid_arguments, invalid_definition, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Release focus and all child event references on Destroy, revocation or stop.
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local result = Forma.UI.Create({title="Map",elements={{id="go",kind="button",text="Go"}}},function(e) openMap(e.id) end)
```

## `Forma.UI.Patch(view, changes)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Apply an ordered set of distinct widget edits as one redraw. No user callback is emitted for a scripted edit.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `changes` → `FormaWidgetChange[]` changes
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local result = Forma.UI.Patch(panel,{{id="go",enabled=false}})
```

## `Forma.UI.GetState(view)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Read logical size, visibility, readiness and topmost focus of one owned surface, including a browser or preview. Require ui.create even for browser and preview surfaces.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- Returns `FormaUIGetStateResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local result = Forma.UI.GetState(panel)
```

## `Forma.UI.Identify(view)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Get a private generation-scoped surface ID for matching ready, focus and closed events. IDs convey no view authority. Require ui.create even for browser and preview surfaces.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- Returns `FormaUIIdentifyResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local result = Forma.UI.Identify(panel)
```

## `Forma.HUD.SetVisible(visible)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control

Request visibility of the local gameplay overlay. System safety indicators remain visible.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `visible` → `boolean` visible
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related none

```lua
Forma.HUD.SetVisible(false)
```

## `Forma.Cursor.SetVisible(visible)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · cursor.control

Set pointer visibility while this resource owns modal focus. Restore on blur.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `visible` → `boolean` visible
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related none

```lua
Forma.Cursor.SetVisible(true)
```

## `Forma.Screen.GetSize()`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read

Return drawable viewport width and height in physical pixels.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- Returns `FormaScreenGetSizeResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Screen.Project, Screen.GetMetrics

```lua
local viewport = Forma.Screen.GetSize()
```

## `Forma.Screen.Project(position)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read

Project a world point into top-left pixel coordinates. Ignore pixel when outside the frustum.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `position` → `FormaVector3` World point in metres
- Returns `FormaScreenProjectResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Screen.GetSize, Screen.GetMetrics

```lua
local point = Forma.Screen.Project(position)
```

## `Forma.Screen.GetMetrics()`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read

Read physical viewport size and positive device scale together. Divide by scale for logical layout units.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- Returns `FormaScreenGetMetricsResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Screen.GetSize, Screen.Project

```lua
local metrics = Forma.Screen.GetMetrics()
```

## `Forma.WebUI.Create(path)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create

Load a declared local HTML entry into a hidden isolated surface. Queue messages until ready.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `path` → `string` path
- Returns `FormaWebUICreateResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Open, WebUI.Close, WebUI.Send

```lua
local shop = Forma.WebUI.Create("ui/shop.html")
```

## `Forma.WebUI.Open(view, focus)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create

Show the surface and optionally acquire exclusive gameplay input focus atomically.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `focus` → `boolean` focus
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Close, WebUI.Send

```lua
Forma.WebUI.Open(shop.data,true)
```

## `Forma.WebUI.Close(view)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create

Hide without losing document state. Return focus and cancel pending requests.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Send

```lua
Forma.WebUI.Close(shop.data)
```

## `Forma.WebUI.Send(view, topic, payload)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message

Post one copied event to this view's listeners in FIFO order.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
Forma.WebUI.Send(shop.data,"stock",{count=3})
```

## `Forma.WebUI.On(view, topic, callback)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message

Bind one handler per inbound topic for posts or requests. Only requests receive the returned result.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `topic` → `string` Allowlisted topic for this direction and message kind
- `callback` → `FormaUICallback` Non-yielding handler retained by this resource
- Returns `FormaWebUIOnResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Remove handler on explicit release or owner stop. Drop queued deliveries to retired generations., discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
local hook = Forma.WebUI.On(shop.data,"buy",function(item) return {success=true,code="ok",message=""} end)
```

## `Forma.WebUI.Request(view, topic, payload, done)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message

Ask the page handler for one result with a five second deadline.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- `done` → `FormaWebUIRequestCallback` One completion on the owning game thread unless the state stops
- Returns `FormaWebUIRequestResult`
- Completion data `table|nil`
- Failures budget_exceeded, callback_error, cancelled, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
Forma.WebUI.Request(shop.data,"selection",{},function(r) if r.success then Forma.Log.Info("Selected") end end)
```

## `Forma.WebUI.OnReady(view, callback)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message

Queue one ready callback for the current navigation even if already loaded. Destroy invalidates it.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `callback` → `FormaLifecycleCallback` Non-yielding handler retained by this resource
- Returns `FormaWebUIOnReadyResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
local ready = Forma.WebUI.OnReady(view,function() Forma.Log.Info("Loaded") end)
```

## `Forma.WebUI.Mount(view, surface)`

Proposal · proposed · native pending · webui · 0.8.0 · standalone, client · presentation · webui.mount

Map a ready owned browser to one approved mesh slot with optional native hit testing. Clear focus on stream loss.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `surface` → `FormaDisplaySurface` surface
- Returns `FormaWebUIMountResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state., discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
local result = Forma.WebUI.Mount(phone,screen)
```

## `Forma.Previews.Create(subject, appearance)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · previews.create

Render a prop or mannequin in an isolated viewport. Supplying matching appearance previews a character copy.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `subject` → `FormaAssetId` subject
- `appearance?` → `FormaCharacterInfo` appearance (default nil)
- Returns `FormaPreviewsCreateResult`
- Failures budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Previews.Apply, Previews.ShowDesign

```lua
local preview = Forma.Previews.Create(avatar.body,avatar)
```

## `Forma.Previews.Apply(view, slot, texture)`

Proposal · proposed · native pending · composition · 0.8.0 · standalone, client · presentation · previews.create

Apply a composed texture to one visible material slot of this preview only.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `slot` → `string` Exact named slot exposed by the asset
- `texture` → `FormaTextureHandle` texture
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Previews.Create, Previews.ShowDesign

```lua
Forma.Previews.Apply(preview.data,"shirt",design.data)
```

## `Forma.Previews.ShowDesign(view, design)`

Proposal · proposed · native pending · composition · 0.8.0 · standalone, client · presentation · previews.create

Validate against preview rig and render the portable design in isolation. Reject mismatched revisions without changing the previous display.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `design` → `FormaDesign` design
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Previews.Create, Previews.Apply

```lua
Forma.Previews.ShowDesign(view,design)
```

## `Forma.World.GetInfo()`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · world.read

Snapshot map ID, load epoch, solar hours and active weather preset for this instance.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- Returns `FormaWorldGetInfoResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related World.Transition, World.SetGravity, World.SetClock

```lua
local world = Forma.World.GetInfo()
```

## `Forma.World.Transition(map, spawn, done)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · world.transition

Preflight the selected experience map, catalog and semantic spawn before switching the instance epoch. Keep the old world on preflight failure.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `map` → `FormaMapId` map
- `spawn` → `string` spawn
- `done` → `FormaWorldTransitionCallback` One completion on the owning game thread unless the state stops
- Returns `FormaWorldTransitionResult`
- Completion data `FormaWorldInfo`
- Failures blocked, budget_exceeded, callback_error, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related World.GetInfo, World.SetGravity, World.SetClock

```lua
local result = Forma.World.Transition("demo.ridge","race.start", function(r) if not r.success then return end end)
```

## `Forma.World.SetGravity(gravity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control

Lease a finite instance gravity vector in metres per second squared and update prediction settings in one tick.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `gravity` → `FormaVector3` gravity
- Returns `FormaWorldSetGravityResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related World.GetInfo, World.Transition, World.SetClock

```lua
local result = Forma.World.SetGravity({x=0,y=0,z=-1.62})
```

## `Forma.World.SetClock(clock)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · environment.control

Set the starting hour in [0,24) and simulated seconds per day. Zero freezes daylight only.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `clock` → `FormaWorldClock` clock
- Returns `FormaWorldSetClockResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related World.GetInfo, World.Transition, World.SetGravity

```lua
local result = Forma.World.SetClock({hour=18,daySeconds=1200})
```

## `Forma.World.GetClimate()`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · world.read

Return the interpolated clock, weather, lighting and gravity with a revision for the current world.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- Returns `FormaWorldGetClimateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related World.GetInfo, World.Transition, World.SetGravity

```lua
local result = Forma.World.GetClimate()
```

## `Forma.Maps.GetInfo(map)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · maps.read

Read title, tags and revision from an installed map catalog entry.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `map` → `FormaMapId` map
- Returns `FormaMapsGetInfoResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Maps.Find, Maps.Check, Maps.List

```lua
local map = Forma.Maps.GetInfo("mycity.airport")
```

## `Forma.Maps.Find(semantic)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · maps.read

Return all matching loaded anchors ordered by stable anchor ID. No matches yields an empty array.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `semantic` → `string` Exact case-sensitive map tag, independent of private engine paths
- Returns `FormaMapsFindResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Maps.GetInfo, Maps.Check, Maps.List

```lua
local gates = Forma.Maps.Find("airport.arrival")
```

## `Forma.Maps.Check(map, requirements)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · maps.read

Return unsatisfied semantic requirements in input order from catalog metadata including unloaded cells. Empty means compatible.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `map` → `FormaMapId` map
- `requirements` → `FormaMapRequirement[]` requirements
- Returns `FormaMapsCheckResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Maps.GetInfo, Maps.Find, Maps.List

```lua
local missing = Forma.Maps.Check(map,{{semantic="race.grid",minimum=4,kind="spawn"}})
```

## `Forma.Maps.List(limit, cursor)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · maps.read

List compatible installed maps visible to the experience by ID without activating them.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `limit` → `integer` limit
- `cursor?` → `string` cursor (default nil)
- Returns `FormaMapsListResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Maps.GetInfo, Maps.Find, Maps.Check

```lua
local result = Forma.Maps.List(12)
```

## `Forma.Entities.Create(asset, pose)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create

Spawn an approved loaded prefab at a clear pose. Assign ownership to the caller and allocate a replicated ID.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `asset` → `FormaAssetId` asset
- `pose` → `FormaTransform` World transform in metres and degrees
- Returns `FormaEntitiesCreateResult`
- Failures blocked, budget_exceeded, callback_error, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner spawning resource, Destroy on owner stop or map exit and invalidate all observing handles.
- Related Entities.Find, Entities.GetInfo, Entities.SetTransform

```lua
local box = Forma.Entities.Create("demo.crate",pose)
```

## `Forma.Entities.Find(id)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Resolve a visible ID for this map epoch. Streaming back in requires a fresh lookup.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `id` → `FormaEntityId` id
- Returns `FormaEntitiesFindResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner caller owns only the lookup token, Invalidate on stream exit, destruction or stop. Leave foreign entities intact.
- Related Entities.Create, Entities.GetInfo, Entities.SetTransform

```lua
local target = Forma.Entities.Find(id)
```

## `Forma.Entities.GetInfo(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Read owner package, asset and current world transform in one snapshot.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaEntitiesGetInfoResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Entities.Create, Entities.Find, Entities.SetTransform

```lua
local snapshot = Forma.Entities.GetInfo(box.data)
```

## `Forma.Entities.SetTransform(entity, pose)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit

Move an owned root with collision sweep. Keep the original pose if blocked.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `pose` → `FormaTransform` World transform in metres and degrees
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, not_owned, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
Forma.Entities.SetTransform(box.data,pose)
```

## `Forma.Entities.Destroy(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.destroy

Remove an owned entity and detach children preserving world pose. Invalidate tokens immediately.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, invalid_arguments, invalid_handle, not_owned, permission_denied, recursion_limit, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
Forma.Entities.Destroy(box.data)
```

## `Forma.Entities.CreateLocal(asset, pose)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · entities.local

Create a local noncolliding decoration. Never replicate or allow gameplay actions against it. Destroy on stream exit or stop.

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `asset` → `FormaAssetId` asset
- `pose` → `FormaTransform` World transform in metres and degrees
- Returns `FormaEntitiesCreateLocalResult`
- Failures budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local ghost = Forma.Entities.CreateLocal("demo.ghost",pose)
```

## `Forma.Entities.ReleaseLocal(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · entities.local

Remove only a local decoration owned by this resource. Reject authoritative entities.

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
Forma.Entities.ReleaseLocal(ghost.data)
```

## `Forma.Entities.Query(center, radius, limit)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Search loaded visible entity origins within 1 to 100 metres. Return nearest first then ID with a limit of 1 to 128.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `center` → `FormaVector3` center
- `radius` → `number` Search radius in metres, inclusive range 1 through 100
- `limit` → `integer` limit
- Returns `FormaEntitiesQueryResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local close = Forma.Entities.Query(origin,20,16)
```

## `Forma.Entities.Configure(entity, patch)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit

Atomically replace visibility, collision and public portable metadata of an owned prop. Reject overlap when enabling collision.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `patch` → `FormaEntityPatch` patch
- Returns `FormaResult`
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
Forma.Entities.Configure(prop,{visible=true,collision=false,metadata={label="Gate"}})
```

## `Forma.Entities.RequestControl(entity, durationMs)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · entities.control

Lease transform input for 1–10000 ms subject to the owner allowlist. Ownership and deletion rights remain with the creator.

Minimum runtime by role — standalone 0.7.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `durationMs` → `integer` Duration in integer milliseconds
- Returns `FormaEntitiesRequestControlResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local result = Forma.Entities.RequestControl(crane,2500)
```

## `Forma.Entities.ResolvePersistent(persistentId)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · entities.read

Look up an active owned persistent instance within the current save and map. Never spawn or cross save boundaries.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `persistentId` → `string` persistent id
- Returns `FormaEntitiesResolvePersistentResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local result = Forma.Entities.ResolvePersistent(saved.id)
```

## `Forma.Entities.CreatePersistent(asset, pose, key)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · entities.create

Bind one spawn to a unique owner and save scoped key. Return persistentId through GetInfo. Reload requires explicit rehydration by the owner.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `asset` → `FormaAssetId` asset
- `pose` → `FormaTransform` World transform in metres and degrees
- `key` → `string` key
- Returns `FormaEntitiesCreatePersistentResult`
- Failures blocked, budget_exceeded, callback_error, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local result = Forma.Entities.CreatePersistent("demo.fence",pose,"plot.east")
```

## `Forma.Entities.Exists(id)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Return false for hidden, removed or nonresident IDs using the same visibility rules as Find. Never load a cell.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `id` → `FormaEntityId` id
- Returns `FormaEntitiesExistsResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local result = Forma.Entities.Exists(gateId)
```

## `Forma.Entities.GetLocal(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · entities.local

Copy the pose and visibility of an owned local visual without allocating a replicated ID.

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaEntitiesGetLocalResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local result = Forma.Entities.GetLocal(ghost)
```

## `Forma.Entities.SetLocal(entity, value)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · entities.local

Move or hide an owned local visual within the loaded world. Preserve its nonblocking status.

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `entity` → `FormaEntityHandle` entity
- `value` → `FormaLocalPose` value
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local result = Forma.Entities.SetLocal(ghost,{pose=previewPose,visible=true})
```

## `Forma.Entities.SetMetadata(entity, revision, value)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit

Replace only public portable metadata up to 4096 bytes under entity revision comparison. Advance revision once and publish to visible peers.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `revision` → `integer` revision
- `value` → `FormaPayload` value
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, invalid_payload, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local result = Forma.Entities.SetMetadata(gate,info.revision,{open=true})
```

## `Forma.Interactions.Register(target, action, radius, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Offer a named action within a positive radius in metres. Reserve compatible smart slots before begin.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `target` → `FormaEntityId` target
- `action` → `string` action
- `radius` → `number` Interaction range in metres, greater than zero and at most ten
- `callback` → `FormaInteractionCallback` Non-yielding handler retained by this resource
- Returns `FormaInteractionsRegisterResult`
- Failures blocked, budget_exceeded, callback_error, conflict, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Withdraw the prompt and release active reservations on unregister, stream exit or stop.
- Related Interactions.SetAvailable, Interactions.Complete, Interactions.Cancel

```lua
local seat = Forma.Interactions.Register(id,"interaction.seat",2,function(ctx) return {success=true,code="ok",message=""} end)
```

## `Forma.Interactions.SetAvailable(interaction, enabled)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Toggle prompts for this registration. Disabling cancels active reservations.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `interaction` → `FormaInteractionHandle` Active registration returned by Interactions.Register
- `enabled` → `boolean` enabled
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.Complete, Interactions.Cancel

```lua
Forma.Interactions.SetAvailable(seat.data,false)
```

## `Forma.Interactions.Complete(interaction, player)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Finish an active player reservation and deliver complete after final proximity validation.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `interaction` → `FormaInteractionHandle` Active registration returned by Interactions.Register
- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaResult`
- Failures blocked, budget_exceeded, callback_error, conflict, invalid_arguments, invalid_handle, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Cancel

```lua
Forma.Interactions.Complete(seat.data,id)
```

## `Forma.Interactions.Cancel(interaction, player)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Release a player's active slot and notify the owner with cancel once.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `interaction` → `FormaInteractionHandle` Active registration returned by Interactions.Register
- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
Forma.Interactions.Cancel(seat.data,id)
```

## `Forma.Interactions.Unregister(interaction)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Withdraw the prompt and cancel all active reservations before releasing the registration.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `interaction` → `FormaInteractionHandle` Active registration returned by Interactions.Register
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
Forma.Interactions.Unregister(seat.data)
```

## `Forma.Interactions.RegisterProfile(target, profile, options, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Attach an authored action to a compatible model. Reserve declared participant slots on authority and expose a native hold prompt.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `target` → `FormaEntityId` target
- `profile` → `FormaAssetId` profile
- `options` → `FormaActionOptions` options
- `callback` → `FormaInteractionCallback` Non-yielding handler retained by this resource
- Returns `FormaInteractionsRegisterProfileResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local action = Forma.Interactions.RegisterProfile(id,"demo.duet",options,handler)
```

## `Forma.Interactions.GetSlots(target)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · interactions.read

Return visible slot occupancy and hold progress from the last simulation tick. Hide unauthorized occupant IDs.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `target` → `FormaSpatialQuery` target
- Returns `FormaInteractionsGetSlotsResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local result = Forma.Interactions.GetSlots({target=benchId,action="sit"})
```

## `Forma.Interactions.Reserve(interaction, player, index)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · interactions.register

Reserve one free slot for the active authenticated participant after reach and visibility tests. Expire after five real seconds.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `interaction` → `FormaInteractionHandle` Active registration returned by Interactions.Register
- `player` → `FormaPlayerId` Participant in the current instance
- `index` → `integer` index
- Returns `FormaInteractionsReserveResult`
- Failures blocked, budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Release on cancellation, completion, expiry, disconnect or target loss.
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local result = Forma.Interactions.Reserve(bench,actor,1)
```

## `Forma.Interactions.Synchronize(reservations, scene, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · interactions.register

Commit all reserved actors and props at a common native tick after final reach, skeleton and clip checks. Abort the entire group on loss.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `reservations` → `FormaReservationHandle[]` reservations
- `scene` → `FormaJointAction` scene
- `done` → `FormaInteractionsSynchronizeCallback` One completion on the owning game thread unless the state stops
- Returns `FormaInteractionsSynchronizeResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, callback_error, cancelled, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local result = Forma.Interactions.Synchronize({left,right},handshake, function(r) if not r.success then return end end)
```

## `Forma.Interactions.Release(reservation)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · interactions.register

Release an owned uncommitted slot immediately. An occupied slot requires normal interaction cancellation.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `reservation` → `FormaReservationHandle` reservation
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local result = Forma.Interactions.Release(ticket)
```

## `Forma.Interactions.GetFocus()`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · interactions.focus

Snapshot the local targeting revision and sorted public actions. A cleared target has no entity and an empty action list.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- Returns `FormaInteractionsGetFocusResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local result = Forma.Interactions.GetFocus()
```

## `Forma.Interactions.OnFocus(callback)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · interactions.focus

Deliver one initial snapshot next tick and subsequent target, eligibility, selection or hold changes. Deliver the cleared snapshot on loss.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `callback` → `FormaFocusCallback` Non-yielding handler retained by this resource
- Returns `FormaInteractionsOnFocusResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe on release, scope loss, revocation or owner stop.
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local result = Forma.Interactions.OnFocus(function(f) showActions(f.actions) end)
```

## `Forma.Interactions.Use(revision, action, phase, done)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · interactions.use

Submit one press, release or cancellation through native input. Check the local targeting revision and revalidate on authority. Completion acknowledges the input edge only.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `revision` → `integer` revision
- `action` → `string` action
- `phase` → `FormaUsePhase` phase
- `done` → `FormaInteractionsUseCallback` One completion on the owning game thread unless the state stops
- Returns `FormaInteractionsUseResult`
- Completion data `nil`
- Failures blocked, budget_exceeded, callback_error, cancelled, conflict, disconnected, invalid_arguments, permission_denied, quota_exceeded, recursion_limit, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local result = Forma.Interactions.Use(focus.revision,"demo.inspect","press", function(result) if result.success then accept(result.data) end end)
```

## `Forma.Zones.Register(bounds, callback, id)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register

Track pawn origins in the inclusive box. Emit true on first inclusion and false on departure. A named zone also emits the matching native enter and leave events.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `bounds` → `FormaBounds` Inclusive axis-aligned limits in world metres
- `callback` → `FormaZoneCallback` Non-yielding handler retained by this resource
- `id?` → `string` Unique owner-local zone name. Omit for callback-only delivery. (default nil)
- Returns `FormaZonesRegisterResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local area = Forma.Zones.Register(bounds,function(id,inside) Forma.Log.Info(id..tostring(inside)) end,"demo.lobby")
```

## `Forma.Physics.Raycast(origin, destination)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read

Return the nearest blocking hit along the closed world segment against loaded collision.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `origin` → `FormaVector3` origin
- `destination` → `FormaVector3` End of the world-space segment in metres
- Returns `FormaPhysicsRaycastResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Overlap, Physics.ApplyForce, Physics.Sweep

```lua
local hit = Forma.Physics.Raycast(eye,aim)
```

## `Forma.Physics.Overlap(bounds)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read

Return unique loaded colliders intersecting the box in ID order.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `bounds` → `FormaBounds` Inclusive axis-aligned limits in world metres
- Returns `FormaPhysicsOverlapResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.ApplyForce, Physics.Sweep

```lua
local nearby = Forma.Physics.Overlap(bounds)
```

## `Forma.Physics.ApplyForce(entity, newtons)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control

Accumulate a world-space force at an owned dynamic body's centre for the next physics step.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `newtons` → `FormaVector3` newtons
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.Sweep

```lua
Forma.Physics.ApplyForce(crate,{x=0,y=0,z=50})
```

## `Forma.Physics.Sweep(query)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read

Sweep a ray, sphere, box or capsule. Return up to 64 hits sorted by distance then entity ID. Empty means clear.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `query` → `FormaSweep` query
- Returns `FormaPhysicsSweepResult`
- Failures budget_exceeded, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local result = Forma.Physics.Sweep({shape="sphere",origin=a,destination=b,rotation=rotation,halfExtents=radius,profile="demo.solid",ignore={},limit=5})
```

## `Forma.Physics.GetState(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read

Read a body snapshot at the last completed physics tick. Angular velocity uses degrees per second.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaPhysicsGetStateResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local result = Forma.Physics.GetState(ball)
```

## `Forma.Physics.Configure(entity, options)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control

Lease mass in kg, nonnegative damping and a registered collision profile within prefab limits.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `options` → `FormaBodyOptions` options
- Returns `FormaPhysicsConfigureResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local result = Forma.Physics.Configure(ball,heavy)
```

## `Forma.Physics.ApplyImpulse(entity, impulse, point)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control

Queue one bounded world impulse in newton seconds at a world point or centre of mass at the next physics step.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `impulse` → `FormaVector3` impulse
- `point?` → `FormaVector3` point (default nil)
- Returns `FormaResult`
- Failures blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local result = Forma.Physics.ApplyImpulse(ball,kick,contact)
```

## `Forma.Physics.ApplyTorque(entity, torque)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control

Apply a bounded world torque in newton metres over one physics step. Reject kinematic bodies.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `torque` → `FormaVector3` torque
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local result = Forma.Physics.ApplyTorque(wheel,turn)
```

## `Forma.Environment.Set(hour, weather)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · environment.control

Set solar hour in [0,24) and a registered map weather preset together for this instance.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `hour` → `number` hour
- `weather` → `string` weather
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Environment.SetSurface

```lua
Forma.Environment.Set(12,"clear")
```

## `Forma.Environment.SetSurface(entity, slot, surface)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · environment.control

Lease an authored physical and visual surface pair on a mutable slot. Replicate the approved asset ID only.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `entity` → `FormaEntityHandle` entity
- `slot` → `string` Exact named slot exposed by the asset
- `surface` → `FormaAssetId` surface
- Returns `FormaEnvironmentSetSurfaceResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Environment.Set

```lua
local result = Forma.Environment.SetSurface(road,"lane","demo.ice")
```

## `Forma.Spawns.Find(semantic)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · spawns.read

Filter matching loaded spawn anchors to unoccupied pawn volumes in ID order. Recheck on placement.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `semantic` → `string` Exact case-sensitive map tag, independent of private engine paths
- Returns `FormaSpawnsFindResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local starts = Forma.Spawns.Find("spawn.default")
```

## `Forma.Navigation.RequestPath(origin, goal, done)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · navigation.read

Compute a walkable path on loaded navigation data. Return ordered Vector3 waypoints including both ends or blocked.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `origin` → `FormaVector3` origin
- `goal` → `FormaVector3` goal
- `done` → `FormaNavigationRequestPathCallback` One completion on the owning game thread unless the state stops
- Returns `FormaNavigationRequestPathResult`
- Completion data `FormaVector3[]`
- Failures blocked, budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Navigation.Project, Navigation.FindPath

```lua
local route = Forma.Navigation.RequestPath(a,b,function(r) if r.success then Forma.Log.Info("Route ready") end end)
```

## `Forma.Navigation.Project(point, radius, profile)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · navigation.read

Find the nearest traversable point in the radius on a loaded navigation layer for this agent shape.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `point` → `FormaVector3` point
- `radius` → `number` Interaction range in metres, greater than zero and at most ten
- `profile` → `FormaAssetId` profile
- Returns `FormaNavigationProjectResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Navigation.RequestPath, Navigation.FindPath

```lua
local result = Forma.Navigation.Project(goal,2,"demo.small")
```

## `Forma.Navigation.FindPath(origin, goal, options, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · navigation.read

Find a path using a cooked agent profile and clearance radius excluding declared surface IDs. Reject partial or overlong paths.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `origin` → `FormaVector3` origin
- `goal` → `FormaVector3` goal
- `options` → `FormaPathOptions` options
- `done` → `FormaNavigationFindPathCallback` One completion on the owning game thread unless the state stops
- Returns `FormaNavigationFindPathResult`
- Completion data `FormaVector3[]`
- Failures blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Navigation.RequestPath, Navigation.Project

```lua
local result = Forma.Navigation.FindPath(start,finish,{profile="demo.wolf",radius=0.4,avoid={}}, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Markers.Create(position, label)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · markers.create

Show a local world pin with a plain text caption until unsubscribed or map exit.

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `position` → `FormaVector3` World point in metres
- `label` → `string` label
- Returns `FormaMarkersCreateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local pin = Forma.Markers.Create(point,"Finish")
```

## `Forma.Subscriptions.Unsubscribe(subscription)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · subscriptions.remove

Remove an owned subscription of any kind including input, zones and message handlers before subsequent delivery.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `subscription` → `FormaSubscriptionHandle` Live subscription issued to this state
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
Forma.Subscriptions.Unsubscribe(pin.data)
```

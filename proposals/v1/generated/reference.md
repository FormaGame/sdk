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

**FormaDrawItem** `FormaDrawText|FormaDrawRect|FormaDrawLine|FormaDrawSprite|FormaWorldLabel|FormaDrawCircle|FormaDrawArc|FormaDrawPolygon|FormaDrawGradient|FormaDrawProgress|FormaWorldMarker|FormaDebugShape`

**FormaComponentConfig** `FormaMeshComponent|FormaRigComponent|FormaLightComponent|FormaSourceComponent|FormaLensComponent|FormaVolumeComponent|FormaTriggerComponent|FormaInteractionComponent|FormaParticleComponent|FormaBodyOptions|FormaMotionComponent|FormaStatsComponent|FormaVitalComponent|FormaObstacleComponent|FormaTransformComponent|FormaConstraintComponent|FormaAnimationComponent|FormaDamageReceiverComponent|FormaInventoryAttachmentComponent|FormaEquipmentAttachmentComponent|FormaVehicleSeatComponent|FormaWheelComponent|FormaSocketComponent|FormaWorldUIComponent|FormaDecalComponent|FormaReplicatedStateComponent|FormaScriptDataComponent`

**FormaResourceState** `"discovered"|"validating"|"ready"|"starting"|"running"|"stopping"|"stopped"|"disabled"|"failed"`

**FormaArgumentType** `"string"|"integer"|"float"|"boolean"|"enum"|"vector3"|"text"`

**FormaResultCode** `"already_committed"|"blocked"|"budget_exceeded"|"callback_error"|"cancelled"|"conflict"|"dependency_failed"|"disconnected"|"duplicate_command"|"duplicate_registration"|"error"|"incompatible"|"invalid_arguments"|"invalid_handle"|"invalid_payload"|"missing_export"|"missing_key"|"missing_resource"|"not_found"|"not_owned"|"permission_denied"|"provider_stopped"|"quota_exceeded"|"recursion_limit"|"resource_stopping"|"streamed_out"|"timeout"|"type_mismatch"|"unavailable"|"unknown_command"|"unsupported_environment"|"invalid_name"|"invalid_definition"|"reserved"|"not_shared"|"unknown_parent"|"limit_reached"|"not_owner"|"not_registered"|"invalid_result"|"ok"`

**FormaEnvironment** `"shared"|"client"|"server"`

**FormaMode** `"standalone"|"listen"|"dedicated"|"remote"`

**FormaMovementMode** `"walk"|"swim"|"fly"|"locked"|"sprint"|"crouch"|"prone"|"slide"|"climb"|"mantle"|"vault"|"crawl"|"zeroGravity"|"custom"|"jog"|"run"|"jump"|"doubleJump"|"fall"|"land"|"dive"|"parkour"|"wallRun"|"wallJump"|"hover"|"glide"`

**FormaPhase** `"begin"|"complete"|"cancel"`

**FormaScope** `"resource"|"player"|"character"|"experience"|"server"|"network"|"entity"|"session"`

**FormaSeatState** `"available"|"reserved"|"occupied"`

**FormaAdmission** `"approved"|"queued"|"denied"`

**FormaInputPhase** `"pressed"|"released"|"axis"|"held"|"repeated"|"doublePress"|"longPress"|"chord"`

**FormaRole** `"standalone"|"client"|"server"`

**FormaFieldKind** `"string"|"integer"|"number"|"boolean"`

**FormaModifierOp** `"add"|"multiply"`

**FormaFacing** `"velocity"|"input"|"fixed"`

**FormaIKChain** `"gaze"|"leftHand"|"rightHand"|"leftFoot"|"rightFoot"`

**FormaSweepKind** `"ray"|"sphere"|"box"|"capsule"`

**FormaVehicleClass** `"car"|"motorcycle"|"truck"|"boat"|"aircraft"|"helicopter"|"bicycle"|"registered"|"bus"|"trailer"|"train"`

**FormaDriveKind** `"front"|"rear"|"all"|"tracked"|"marine"|"flight"|"pedal"|"custom"`

**FormaIndicator** `"off"|"left"|"right"|"hazards"`

**FormaLifeState** `"alive"|"down"|"dead"`

**FormaOrderKind** `"follow"|"patrol"|"pursue"|"interact"|"moveTo"|"flee"|"wander"|"wait"|"lookAt"|"faceDirection"|"enterVehicle"|"exitVehicle"|"driveTo"|"playAnimation"|"scenario"|"escort"|"guard"|"investigate"`

**FormaControl** `"move"|"look"|"jump"|"action"|"fire"`

**FormaRelation** `"hostile"|"neutral"|"friendly"`

**FormaFrameDirection** `"world"|"local"`

**FormaRootMotion** `"ignore"|"authored"`

**FormaWidgetKind** `"row"|"column"|"label"|"image"|"button"|"field"|"slider"|"progress"`

**FormaUsePhase** `"press"|"release"|"cancel"`

**FormaEasing** `"linear"|"easeInQuad"|"easeOutQuad"|"easeInOutQuad"|"easeInCubic"|"easeOutCubic"|"easeInOutCubic"|"easeInSine"|"easeOutSine"|"easeInOutSine"|"smoothstep"|"smootherstep"`

**FormaTickPolicy** `"default"|"always"|"whenVisible"|"never"`

**FormaConstraintKind** `"fixed"|"hinge"|"spring"|"slider"|"ballJoint"|"cable"`

**FormaConnectionState** `"connecting"|"deferred"|"ready"|"disconnecting"`

**FormaAppearanceCategory** `"body"|"skin"|"face"|"eyes"|"eyebrows"|"nose"|"jaw"|"cheeks"|"mouth"|"ears"|"hair"|"facialHair"|"makeup"|"tattoos"|"scars"|"blemishes"|"accessories"`

**FormaCameraMode** `"firstPerson"|"thirdPerson"|"free"|"orbit"|"follow"|"fixed"|"topDown"|"isometric"|"sideScrolling"|"spectator"|"cinematic"|"vehicle"|"drone"|"security"`

**FormaInputDevice** `"keyboardMouse"|"gamepad"|"wheel"|"flightStick"|"touch"`

**FormaZoneKind** `"box"|"sphere"|"polygon"|"cylinder"|"capsule"`

**FormaSurfaceCondition** `"dry"|"damp"|"wet"|"snowy"|"icy"|"muddy"`

**FormaPaintFinish** `"gloss"|"metallic"|"pearlescent"|"matte"|"chrome"|"satin"`

**FormaTransmissionKind** `"automatic"|"manual"|"sequential"`

**FormaDifferentialKind** `"open"|"limitedSlip"|"locked"|"torqueVectoring"`

**FormaHandlingProperty** `"mass"|"torque"|"maxRpm"|"idleRpm"|"horsepower"|"engineBraking"|"throttleResponse"|"flywheelInertia"|"forcedInductionBoost"|"finalDriveRatio"|"clutchStrength"|"shiftDurationMs"|"frontTorqueSplit"|"steering"|"steeringSensitivity"|"steeringSpeed"|"steeringAssist"|"rideHeight"|"suspensionStiffness"|"suspensionDamping"|"suspensionCompression"|"suspensionRebound"|"suspensionTravel"|"antiRollStiffness"|"wheelRadius"|"wheelWidth"|"wheelMass"|"tirePressurePsi"|"tireGrip"|"tyreFriction"|"brakeForce"|"brakeBias"|"handbrakeForce"|"dragCoefficient"|"downforce"|"cruiseControlKph"|"speedLimitKph"`

**FormaStackPolicy** `"refresh"|"stack"|"ignore"|"replace"`

**FormaHudElement** `"health"|"armor"|"stamina"|"minimap"|"ammo"|"crosshair"|"compass"|"vehicleSpeed"|"chat"|"notifications"`

**FormaAnchor** `"topLeft"|"topCenter"|"topRight"|"middleLeft"|"center"|"middleRight"|"bottomLeft"|"bottomCenter"|"bottomRight"`

**FormaVoiceChannelKind** `"proximity"|"radio"|"call"|"team"`

**FormaLightKind** `"point"|"spot"|"area"`

**FormaDoorPart** `"frontLeft"|"frontRight"|"rearLeft"|"rearRight"|"hood"|"trunk"`

**FormaPartAction** `"open"|"close"|"break"`

**FormaStateScope** `"global"|"experience"|"server"|"instance"|"player"|"character"|"entity"|"vehicle"|"resource"`

**FormaDormancyMode** `"awake"|"dormantAll"|"initialOnly"|"never"`

**FormaModerationAction** `"kick"|"ban"|"unban"|"warn"`

**FormaHttpMethod** `"GET"|"POST"|"PUT"|"PATCH"|"DELETE"`

**FormaAssetKind** `"map"|"interior"|"building"|"prop"|"staticMesh"|"skeletalMesh"|"characterRig"|"clothing"|"vehicle"|"vehiclePart"|"animation"|"weapon"|"material"|"texture"|"audio"|"video"|"particle"|"font"|"uiBundle"|"navigation"|"interaction"`

**FormaTransferState** `"pending"|"admitted"|"inTransit"|"arrived"|"cancelled"|"expired"|"failed"|"recovered"`

**FormaNativeName** `"application.suspending"|"experience.loaded"|"resource.changed"|"dependency.changed"|"world.ready"|"map.changed"|"player.joined"|"player.left"|"character.selected"|"character.spawned"|"movement.changed"|"animation.notify"|"clothing.changed"|"health.changed"|"damage.applied"|"health.died"|"entity.created"|"entity.destroyed"|"streaming.changed"|"physics.contact"|"interaction.changed"|"zone.entered"|"zone.exited"|"vehicle.seat"|"weapon.fired"|"input.action"|"camera.changed"|"ui.focus"|"session.changed"|"connection.changed"|"storage.committed"|"travel.completed"|"ai.finished"|"experience.stopping"|"resource.failed"|"character.removed"|"animation.ended"|"vehicle.damaged"|"weapon.reloaded"|"interaction.progress"|"ui.ready"|"travel.failed"|"application.resumed"|"experience.failed"|"world.leaving"|"player.possessed"|"player.released"|"character.created"|"character.saved"|"character.deleted"|"appearance.changed"|"attribute.changed"|"motion.landed"|"motion.corrected"|"ragdoll.changed"|"entity.entered"|"entity.left"|"entity.metadata"|"component.changed"|"attachment.changed"|"interaction.focus"|"interaction.available"|"vehicle.engine"|"vehicle.systems"|"weapon.equipped"|"health.recovered"|"input.rebound"|"camera.restored"|"ui.closed"|"audio.ended"|"voice.changed"|"network.disconnected"|"state.deleted"|"instance.changed"|"storage.deleted"|"travel.started"|"feature.changed"|"game.changed"|"weather.changed"|"ai.perceived"|"player.ready"|"player.team"|"player.frozen"|"character.despawned"|"character.cloned"|"entity.ownership"|"entity.cloned"|"physics.constraintbroken"|"vehicle.door"|"vehicle.window"|"vehicle.lights"|"vehicle.trailer"|"vehicle.handling"|"vehicle.visuals"|"health.incapacitated"|"health.revived"|"status.applied"|"status.removed"|"status.expired"|"weapon.holstered"|"weapon.projectileimpact"|"weapon.meleehit"|"input.device"|"camera.mode"|"weather.lightning"|"environment.calendar"|"audio.zone"|"voice.channel"|"voice.muted"|"instance.created"|"instance.destroyed"|"server.maintenance"|"server.moderation"|"resource.reloaded"|"travel.cancelled"`

**FormaHookTarget** `"character.spawn"|"character.respawn"|"damage.apply"|"health.change"|"vehicle.enter"|"vehicle.exit"|"interaction.begin"|"interaction.complete"|"entity.create"|"entity.destroy"|"weapon.equip"|"movement.change"|"camera.change"|"player.possess"|"player.teleport"|"clothing.equip"|"appearance.apply"|"attribute.set"|"vehicle.engine"|"weapon.fire"|"weapon.reload"|"movement.traverse"|"entity.transform"|"world.transition"|"ai.order"|"connection.decide"|"server.kick"|"server.announce"|"health.incapacitate"|"status.apply"|"vehicle.handling"|"vehicle.repair"|"weapon.projectile"|"weather.change"|"environment.calendar"|"instance.move"|"travel.request"|"entity.ownership"|"physics.constraint"|"resource.reload"`

**FormaComponentKind** `"staticMesh"|"skeletalMesh"|"light"|"audioSource"|"camera"|"collision"|"trigger"|"interaction"|"particle"|"physics"|"movement"|"attributes"|"health"|"navigationObstacle"|"transform"|"physicsConstraint"|"animation"|"damageReceiver"|"inventoryAttachment"|"equipmentAttachment"|"vehicleSeat"|"wheel"|"socket"|"worldUI"|"decal"|"replicatedState"|"scriptData"`

**FormaFeatureSlot** `"hud"|"interaction"|"respawn"|"camera"|"selection"|"movement"|"map"|"input"|"controller"|"combat"|"damage"|"weather"|"minimap"|"voice"`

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

**FormaErrorCallback** `fun(code: string, message: string)`

**FormaConfigReloadCallback** `fun(keys: string[])`

**FormaStorageWatchCallback** `fun(key: FormaKey, revision: integer)`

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

**FormaPlayerReadyEventCallback** `fun(event: FormaPlayerReadyEvent)`

**FormaPlayerTeamEventCallback** `fun(event: FormaPlayerTeamEvent)`

**FormaPlayerFrozenEventCallback** `fun(event: FormaPlayerFrozenEvent)`

**FormaCharacterDespawnedEventCallback** `fun(event: FormaCharacterDespawnedEvent)`

**FormaCharacterClonedEventCallback** `fun(event: FormaCharacterClonedEvent)`

**FormaEntityOwnershipEventCallback** `fun(event: FormaEntityOwnershipEvent)`

**FormaEntityClonedEventCallback** `fun(event: FormaEntityClonedEvent)`

**FormaPhysicsConstraintbrokenEventCallback** `fun(event: FormaPhysicsConstraintbrokenEvent)`

**FormaVehicleDoorEventCallback** `fun(event: FormaVehicleDoorEvent)`

**FormaVehicleWindowEventCallback** `fun(event: FormaVehicleWindowEvent)`

**FormaVehicleLightsEventCallback** `fun(event: FormaVehicleLightsEvent)`

**FormaVehicleTrailerEventCallback** `fun(event: FormaVehicleTrailerEvent)`

**FormaVehicleHandlingEventCallback** `fun(event: FormaVehicleHandlingEvent)`

**FormaVehicleVisualsEventCallback** `fun(event: FormaVehicleVisualsEvent)`

**FormaHealthIncapacitatedEventCallback** `fun(event: FormaHealthIncapacitatedEvent)`

**FormaHealthRevivedEventCallback** `fun(event: FormaHealthRevivedEvent)`

**FormaStatusAppliedEventCallback** `fun(event: FormaStatusAppliedEvent)`

**FormaStatusRemovedEventCallback** `fun(event: FormaStatusRemovedEvent)`

**FormaStatusExpiredEventCallback** `fun(event: FormaStatusExpiredEvent)`

**FormaWeaponHolsteredEventCallback** `fun(event: FormaWeaponHolsteredEvent)`

**FormaWeaponProjectileimpactEventCallback** `fun(event: FormaWeaponProjectileimpactEvent)`

**FormaWeaponMeleehitEventCallback** `fun(event: FormaWeaponMeleehitEvent)`

**FormaInputDeviceEventCallback** `fun(event: FormaInputDeviceEvent)`

**FormaCameraModeEventCallback** `fun(event: FormaCameraModeEvent)`

**FormaWeatherLightningEventCallback** `fun(event: FormaWeatherLightningEvent)`

**FormaEnvironmentCalendarEventCallback** `fun(event: FormaEnvironmentCalendarEvent)`

**FormaAudioZoneEventCallback** `fun(event: FormaAudioZoneEvent)`

**FormaVoiceChannelEventCallback** `fun(event: FormaVoiceChannelEvent)`

**FormaVoiceMutedEventCallback** `fun(event: FormaVoiceMutedEvent)`

**FormaInstanceCreatedEventCallback** `fun(event: FormaInstanceCreatedEvent)`

**FormaInstanceDestroyedEventCallback** `fun(event: FormaInstanceDestroyedEvent)`

**FormaServerMaintenanceEventCallback** `fun(event: FormaServerMaintenanceEvent)`

**FormaServerModerationEventCallback** `fun(event: FormaServerModerationEvent)`

**FormaResourceReloadedEventCallback** `fun(event: FormaResourceReloadedEvent)`

**FormaTravelCancelledEventCallback** `fun(event: FormaTravelCancelledEvent)`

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

**FormaConnectionDecidePlanner** `fun(ctx: FormaConnectionDecideInput): FormaConnectionDecideDecision`

**FormaConnectionDecideObserver** `fun(ctx: FormaConnectionDecideInput)`

**FormaServerKickPlanner** `fun(ctx: FormaServerKickInput): FormaServerKickDecision`

**FormaServerKickObserver** `fun(ctx: FormaServerKickInput)`

**FormaServerAnnouncePlanner** `fun(ctx: FormaServerAnnounceInput): FormaServerAnnounceDecision`

**FormaServerAnnounceObserver** `fun(ctx: FormaServerAnnounceInput)`

**FormaHealthIncapacitatePlanner** `fun(ctx: FormaHealthIncapacitateInput): FormaHealthIncapacitateDecision`

**FormaHealthIncapacitateObserver** `fun(ctx: FormaHealthIncapacitateInput)`

**FormaStatusApplyPlanner** `fun(ctx: FormaStatusApplyInput): FormaStatusApplyDecision`

**FormaStatusApplyObserver** `fun(ctx: FormaStatusApplyInput)`

**FormaVehicleHandlingPlanner** `fun(ctx: FormaVehicleHandlingInput): FormaVehicleHandlingDecision`

**FormaVehicleHandlingObserver** `fun(ctx: FormaVehicleHandlingInput)`

**FormaVehicleRepairPlanner** `fun(ctx: FormaVehicleRepairInput): FormaVehicleRepairDecision`

**FormaVehicleRepairObserver** `fun(ctx: FormaVehicleRepairInput)`

**FormaWeaponProjectilePlanner** `fun(ctx: FormaWeaponProjectileInput): FormaWeaponProjectileDecision`

**FormaWeaponProjectileObserver** `fun(ctx: FormaWeaponProjectileInput)`

**FormaWeatherChangePlanner** `fun(ctx: FormaWeatherChangeInput): FormaWeatherChangeDecision`

**FormaWeatherChangeObserver** `fun(ctx: FormaWeatherChangeInput)`

**FormaEnvironmentCalendarPlanner** `fun(ctx: FormaEnvironmentCalendarInput): FormaEnvironmentCalendarDecision`

**FormaEnvironmentCalendarObserver** `fun(ctx: FormaEnvironmentCalendarInput)`

**FormaInstanceMovePlanner** `fun(ctx: FormaInstanceMoveInput): FormaInstanceMoveDecision`

**FormaInstanceMoveObserver** `fun(ctx: FormaInstanceMoveInput)`

**FormaTravelRequestPlanner** `fun(ctx: FormaTravelRequestInput): FormaTravelRequestDecision`

**FormaTravelRequestObserver** `fun(ctx: FormaTravelRequestInput)`

**FormaEntityOwnershipPlanner** `fun(ctx: FormaEntityOwnershipInput): FormaEntityOwnershipDecision`

**FormaEntityOwnershipObserver** `fun(ctx: FormaEntityOwnershipInput)`

**FormaPhysicsConstraintPlanner** `fun(ctx: FormaPhysicsConstraintInput): FormaPhysicsConstraintDecision`

**FormaPhysicsConstraintObserver** `fun(ctx: FormaPhysicsConstraintInput)`

**FormaResourceReloadPlanner** `fun(ctx: FormaResourceReloadInput): FormaResourceReloadDecision`

**FormaResourceReloadObserver** `fun(ctx: FormaResourceReloadInput)`

**FormaNativeCallback** `fun(event: FormaApplicationSuspendingEvent|FormaExperienceLoadedEvent|FormaResourceChangedEvent|FormaDependencyChangedEvent|FormaWorldReadyEvent|FormaMapChangedEvent|FormaPlayerJoinedEvent|FormaPlayerLeftEvent|FormaCharacterSelectedEvent|FormaCharacterSpawnedEvent|FormaMovementChangedEvent|FormaAnimationNotifyEvent|FormaClothingChangedEvent|FormaHealthChangedEvent|FormaDamageAppliedEvent|FormaHealthDiedEvent|FormaEntityCreatedEvent|FormaEntityDestroyedEvent|FormaStreamingChangedEvent|FormaPhysicsContactEvent|FormaInteractionChangedEvent|FormaZoneEnteredEvent|FormaZoneExitedEvent|FormaVehicleSeatEvent|FormaWeaponFiredEvent|FormaInputActionEvent|FormaCameraChangedEvent|FormaUiFocusEvent|FormaSessionChangedEvent|FormaConnectionChangedEvent|FormaStorageCommittedEvent|FormaTravelCompletedEvent|FormaAiFinishedEvent|FormaExperienceStoppingEvent|FormaResourceFailedEvent|FormaCharacterRemovedEvent|FormaAnimationEndedEvent|FormaVehicleDamagedEvent|FormaWeaponReloadedEvent|FormaInteractionProgressEvent|FormaUiReadyEvent|FormaTravelFailedEvent|FormaApplicationResumedEvent|FormaExperienceFailedEvent|FormaWorldLeavingEvent|FormaPlayerPossessedEvent|FormaPlayerReleasedEvent|FormaCharacterCreatedEvent|FormaCharacterSavedEvent|FormaCharacterDeletedEvent|FormaAppearanceChangedEvent|FormaAttributeChangedEvent|FormaMotionLandedEvent|FormaMotionCorrectedEvent|FormaRagdollChangedEvent|FormaEntityEnteredEvent|FormaEntityLeftEvent|FormaEntityMetadataEvent|FormaComponentChangedEvent|FormaAttachmentChangedEvent|FormaInteractionFocusEvent|FormaInteractionAvailableEvent|FormaVehicleEngineEvent|FormaVehicleSystemsEvent|FormaWeaponEquippedEvent|FormaHealthRecoveredEvent|FormaInputReboundEvent|FormaCameraRestoredEvent|FormaUiClosedEvent|FormaAudioEndedEvent|FormaVoiceChangedEvent|FormaNetworkDisconnectedEvent|FormaStateDeletedEvent|FormaInstanceChangedEvent|FormaStorageDeletedEvent|FormaTravelStartedEvent|FormaFeatureChangedEvent|FormaGameChangedEvent|FormaWeatherChangedEvent|FormaAiPerceivedEvent|FormaPlayerReadyEvent|FormaPlayerTeamEvent|FormaPlayerFrozenEvent|FormaCharacterDespawnedEvent|FormaCharacterClonedEvent|FormaEntityOwnershipEvent|FormaEntityClonedEvent|FormaPhysicsConstraintbrokenEvent|FormaVehicleDoorEvent|FormaVehicleWindowEvent|FormaVehicleLightsEvent|FormaVehicleTrailerEvent|FormaVehicleHandlingEvent|FormaVehicleVisualsEvent|FormaHealthIncapacitatedEvent|FormaHealthRevivedEvent|FormaStatusAppliedEvent|FormaStatusRemovedEvent|FormaStatusExpiredEvent|FormaWeaponHolsteredEvent|FormaWeaponProjectileimpactEvent|FormaWeaponMeleehitEvent|FormaInputDeviceEvent|FormaCameraModeEvent|FormaWeatherLightningEvent|FormaEnvironmentCalendarEvent|FormaAudioZoneEvent|FormaVoiceChannelEvent|FormaVoiceMutedEvent|FormaInstanceCreatedEvent|FormaInstanceDestroyedEvent|FormaServerMaintenanceEvent|FormaServerModerationEvent|FormaResourceReloadedEvent|FormaTravelCancelledEvent)`

**FormaHookObserver** `fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput|FormaPlayerPossessInput|FormaPlayerTeleportInput|FormaClothingEquipInput|FormaAppearanceApplyInput|FormaAttributeSetInput|FormaVehicleEngineInput|FormaWeaponFireInput|FormaWeaponReloadInput|FormaMovementTraverseInput|FormaEntityTransformInput|FormaWorldTransitionInput|FormaAiOrderInput|FormaConnectionDecideInput|FormaServerKickInput|FormaServerAnnounceInput|FormaHealthIncapacitateInput|FormaStatusApplyInput|FormaVehicleHandlingInput|FormaVehicleRepairInput|FormaWeaponProjectileInput|FormaWeatherChangeInput|FormaEnvironmentCalendarInput|FormaInstanceMoveInput|FormaTravelRequestInput|FormaEntityOwnershipInput|FormaPhysicsConstraintInput|FormaResourceReloadInput)`

**FormaHookDecisionCallback** `fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput|FormaPlayerPossessInput|FormaPlayerTeleportInput|FormaClothingEquipInput|FormaAppearanceApplyInput|FormaAttributeSetInput|FormaVehicleEngineInput|FormaWeaponFireInput|FormaWeaponReloadInput|FormaMovementTraverseInput|FormaEntityTransformInput|FormaWorldTransitionInput|FormaAiOrderInput|FormaConnectionDecideInput|FormaServerKickInput|FormaServerAnnounceInput|FormaHealthIncapacitateInput|FormaStatusApplyInput|FormaVehicleHandlingInput|FormaVehicleRepairInput|FormaWeaponProjectileInput|FormaWeatherChangeInput|FormaEnvironmentCalendarInput|FormaInstanceMoveInput|FormaTravelRequestInput|FormaEntityOwnershipInput|FormaPhysicsConstraintInput|FormaResourceReloadInput): FormaHookDecision`

**FormaAssetsLoadCallback** `fun(result: FormaAssetsLoadCompletion)`

**FormaAssetsPreloadCallback** `fun(result: FormaAssetsPreloadCompletion)`

**FormaExportsRequestCallback** `fun(result: FormaExportsRequestCompletion)`

**FormaRagdollRecoverCallback** `fun(result: FormaRagdollRecoverCompletion)`

**FormaStreamingRequestCallback** `fun(result: FormaStreamingRequestCompletion)`

**FormaStreamingPreloadAreaCallback** `fun(result: FormaStreamingPreloadAreaCompletion)`

**FormaStreamingSetDataLayerCallback** `fun(result: FormaStreamingSetDataLayerCompletion)`

**FormaStreamingLoadSublevelCallback** `fun(result: FormaStreamingLoadSublevelCompletion)`

**FormaInteriorsEnterCallback** `fun(result: FormaInteriorsEnterCompletion)`

**FormaCinematicsPlayCallback** `fun(result: FormaCinematicsPlayCompletion)`

**FormaCinematicsPlaySplineCallback** `fun(result: FormaCinematicsPlaySplineCompletion)`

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

**FormaStorageExistsCallback** `fun(result: FormaStorageExistsCompletion)`

**FormaStorageBatchReadCallback** `fun(result: FormaStorageBatchReadCompletion)`

**FormaStorageBatchWriteCallback** `fun(result: FormaStorageBatchWriteCompletion)`

**FormaStorageIncrementCallback** `fun(result: FormaStorageIncrementCompletion)`

**FormaStorageCompareAndSwapCallback** `fun(result: FormaStorageCompareAndSwapCompletion)`

**FormaStorageSetExpiryCallback** `fun(result: FormaStorageSetExpiryCompletion)`

**FormaDatabaseExecuteCallback** `fun(result: FormaDatabaseExecuteCompletion)`

**FormaDatabaseQueryCallback** `fun(result: FormaDatabaseQueryCompletion)`

**FormaDatabaseTransactionCallback** `fun(result: FormaDatabaseTransactionCompletion)`

**FormaFilesReadCallback** `fun(result: FormaFilesReadCompletion)`

**FormaFilesWriteCallback** `fun(result: FormaFilesWriteCompletion)`

**FormaFilesListCallback** `fun(result: FormaFilesListCompletion)`

**FormaFilesDeleteCallback** `fun(result: FormaFilesDeleteCompletion)`

**FormaFilesExistsCallback** `fun(result: FormaFilesExistsCompletion)`

**FormaFilesReadPackagedCallback** `fun(result: FormaFilesReadPackagedCompletion)`

**FormaFilesReadBinaryCallback** `fun(result: FormaFilesReadBinaryCompletion)`

**FormaFilesWriteBinaryCallback** `fun(result: FormaFilesWriteBinaryCompletion)`

**FormaHTTPRequestCallback** `fun(result: FormaHTTPRequestCompletion)`

**FormaHTTPSendCallback** `fun(result: FormaHTTPSendCompletion)`

**FormaHTTPSendWebhookCallback** `fun(result: FormaHTTPSendWebhookCompletion)`

**FormaWeaponsReloadCallback** `fun(result: FormaWeaponsReloadCompletion)`

**FormaAIMoveCallback** `fun(result: FormaAIMoveCompletion)`

**FormaAIOrderCallback** `fun(result: FormaAIOrderCompletion)`

**FormaAIOrderGroupCallback** `fun(result: FormaAIOrderGroupCompletion)`

**FormaAIQueueSequenceCallback** `fun(result: FormaAIQueueSequenceCompletion)`

**FormaNetworkRequestCallback** `fun(result: FormaNetworkRequestCompletion)`

**FormaNetworkRequestClientCallback** `fun(result: FormaNetworkRequestClientCompletion)`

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

**FormaCharacterCloneCallback** `fun(result: FormaCharacterCloneCompletion)`

**FormaCharacterSpawnCallback** `fun(result: FormaCharacterSpawnCompletion)`

**FormaAppearanceApplyCallback** `fun(result: FormaAppearanceApplyCompletion)`

**FormaClothingSaveOutfitCallback** `fun(result: FormaClothingSaveOutfitCompletion)`

**FormaClothingListOutfitsCallback** `fun(result: FormaClothingListOutfitsCompletion)`

**FormaClothingApplyOutfitCallback** `fun(result: FormaClothingApplyOutfitCompletion)`

**FormaClothingDeleteOutfitCallback** `fun(result: FormaClothingDeleteOutfitCompletion)`

**FormaAnimationPlayCallback** `fun(result: FormaAnimationPlayCompletion)`

**FormaAnimationPlayMontageCallback** `fun(result: FormaAnimationPlayMontageCompletion)`

**FormaAnimationPlayOnCallback** `fun(result: FormaAnimationPlayOnCompletion)`

**FormaAnimationPlayEmoteCallback** `fun(result: FormaAnimationPlayEmoteCompletion)`

**FormaMovementTraverseCallback** `fun(result: FormaMovementTraverseCompletion)`

**FormaConnectionsIsAllowedCallback** `fun(result: FormaConnectionsIsAllowedCompletion)`

**FormaConnectionsRequestCallback** `fun(result: FormaConnectionsRequestCompletion)`

**FormaTravelTransferCallback** `fun(result: FormaTravelTransferCompletion)`

**FormaTravelResolveCallback** `fun(result: FormaTravelResolveCompletion)`

**FormaTravelListDestinationsCallback** `fun(result: FormaTravelListDestinationsCompletion)`

**FormaTravelRecoverTransferCallback** `fun(result: FormaTravelRecoverTransferCompletion)`

**FormaUIConfirmCallback** `fun(result: FormaUIConfirmCompletion)`

**FormaUISelectCallback** `fun(result: FormaUISelectCompletion)`

**FormaUIPromptTextCallback** `fun(result: FormaUIPromptTextCompletion)`

**FormaUIPromptNumberCallback** `fun(result: FormaUIPromptNumberCompletion)`

**FormaUIShowContextMenuCallback** `fun(result: FormaUIShowContextMenuCompletion)`

**FormaUIShowRadialMenuCallback** `fun(result: FormaUIShowRadialMenuCompletion)`

**FormaWebUIRequestCallback** `fun(result: FormaWebUIRequestCompletion)`

**FormaWorldTransitionCallback** `fun(result: FormaWorldTransitionCompletion)`

**FormaEntitiesCreateAsyncCallback** `fun(result: FormaEntitiesCreateAsyncCompletion)`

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
- `definitionId?` → `string`
- `entityType?` → `string`
- `networkId?` → `integer`
- `controller?` → `FormaPlayerId`
- `angularVelocity?` → `FormaVector3`
- `pivot?` → `FormaVector3`
- `relativeTransform?` → `FormaTransform`
- `frozen?` → `boolean`
- `simulated?` → `boolean`
- `gravity?` → `boolean`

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
- `direction?` → `FormaVector3`
- `hit?` → `FormaVector3`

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
- `chord?` → `string[]`
- `specialist?` → `FormaAssetId`
- `holdMs?` → `integer`
- `doublePressMs?` → `integer`
- `repeatMs?` → `integer`
- `deadZone?` → `number`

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
- `blendOutMs?` → `integer`
- `blendCurve?` → `FormaCurve`
- `mask?` → `FormaAssetId`
- `group?` → `string`
- `slot?` → `string`
- `additive?` → `boolean`
- `reverse?` → `boolean`
- `syncGroup?` → `string`
- `nextSection?` → `string`
- `aimOffset?` → `FormaAssetId`
- `equipment?` → `FormaAssetId`

### FormaActionOptions

- `label` → `string`
- `icon?` → `FormaAssetId`
- `holdMs` → `integer`
- `radius` → `number`
- `slots` → `integer`
- `defaultAction` → `boolean`
- `lineOfSight?` → `boolean`
- `participants?` → `integer`
- `inputAction?` → `string`
- `priority?` → `integer`
- `requiredRole?` → `string`
- `requiredState?` → `string`
- `socket?` → `string`
- `progressLabel?` → `string`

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
- `instance?` → `string`
- `channel?` → `string`
- `effect?` → `string`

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
- `jog?` → `number`
- `deceleration?` → `number`
- `maxJumps?` → `integer`
- `jumpHoldMs?` → `integer`
- `rotationRateDeg?` → `number`
- `turnSpeedDeg?` → `number`
- `capsuleRadius?` → `number`
- `capsuleHalfHeight?` → `number`
- `groundClearance?` → `number`
- `surfaceFrictionScale?` → `number`
- `staminaCostScale?` → `number`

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
- `densityKgM3?` → `number`
- `centerOfMass?` → `FormaVector3`
- `friction?` → `number`
- `restitution?` → `number`
- `gravity?` → `boolean`
- `sleeping?` → `boolean`

### FormaBodyOptions

- `mass` → `number`
- `linearDamping` → `number`
- `angularDamping` → `number`
- `simulated` → `boolean`
- `collisionProfile` → `FormaAssetId`
- `densityKgM3?` → `number`
- `centerOfMass?` → `FormaVector3`
- `friction?` → `number`
- `restitution?` → `number`
- `gravity?` → `boolean`

### FormaEntityLink

- `parent` → `FormaEntityId`
- `socket` → `string`
- `relative` → `FormaTransform`
- `inheritScale?` → `boolean`
- `bone?` → `string`
- `destroyWithParent?` → `boolean`

### FormaMapRegion

- `id` → `string`
- `available` → `boolean`
- `bounds` → `FormaBounds`

### FormaWorldClock

- `hour` → `number`
- `daySeconds` → `number`
- `transitionMs?` → `integer`

### FormaWeatherState

- `profile` → `FormaAssetId`
- `rain` → `number`
- `snow` → `number`
- `fog` → `number`
- `wind` → `FormaVector3`
- `temperatureC?` → `number`
- `wetness?` → `number`
- `snowDepthMetres?` → `number`
- `thunder?` → `FormaAssetId`
- `ambientLoop?` → `FormaAssetId`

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
- `speedRadPerSec?` → `number`
- `rotationDeg?` → `number`
- `slipAngleDeg?` → `number`
- `brakeTemperatureC?` → `number`
- `brakeWear?` → `number`
- `damage?` → `number`
- `pressurePsi?` → `number`
- `contactNormal?` → `FormaVector3`

### FormaTelemetry

- `rpm` → `number`
- `gear` → `integer`
- `wheels` → `FormaWheelState[]`
- `integrity` → `number`
- `gearChangeRemainingMs?` → `integer`
- `brakePressureKpa?` → `number`
- `effectiveSteeringDeg?` → `number`
- `odometerMetres?` → `number`
- `ignition?` → `boolean`

### FormaEquipmentPatch

- `windows?` → `integer[]`
- `indicators?` → `FormaIndicator`
- `hornMs?` → `integer`
- `siren?` → `boolean`
- `livery?` → `FormaAssetId`
- `extras?` → `string[]`
- `ignition?` → `boolean`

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
- `maxRpm?` → `number`
- `idleRpm?` → `number`
- `horsepower?` → `number`
- `engineBraking?` → `number`
- `throttleResponse?` → `number`
- `flywheelInertia?` → `number`
- `forcedInductionBoost?` → `number`
- `transmission?` → `FormaTransmissionKind`
- `finalDriveRatio?` → `number`
- `clutchStrength?` → `number`
- `shiftDurationMs?` → `integer`
- `differential?` → `FormaDifferentialKind`
- `frontTorqueSplit?` → `number`
- `steeringSensitivity?` → `number`
- `steeringSpeed?` → `number`
- `steeringAssist?` → `number`
- `rideHeight?` → `number`
- `suspensionStiffness?` → `number`
- `suspensionDamping?` → `number`
- `suspensionCompression?` → `number`
- `suspensionRebound?` → `number`
- `suspensionTravel?` → `number`
- `antiRollStiffness?` → `number`
- `wheelRadius?` → `number`
- `wheelWidth?` → `number`
- `wheelMass?` → `number`
- `tirePressurePsi?` → `number`
- `tireGrip?` → `number`
- `brakeBias?` → `number`
- `handbrakeForce?` → `number`
- `absEnabled?` → `boolean`
- `dragCoefficient?` → `number`
- `downforce?` → `number`
- `tractionControl?` → `boolean`
- `stabilityControl?` → `boolean`
- `cruiseControlKph?` → `number`
- `speedLimitKph?` → `number`
- `torqueCurve?` → `FormaCurve`
- `steeringCurve?` → `FormaCurve`
- `tireProfile?` → `FormaAssetId`
- `brakePressureKpa?` → `number`
- `weightFrontRatio?` → `number`
- `simulationProfile?` → `FormaAssetId`
- `inductionCurve?` → `FormaCurve`

### FormaWeaponState

- `asset` → `FormaAssetId`
- `magazine` → `integer`
- `capacity` → `integer`
- `reserve` → `integer`
- `mode` → `string`
- `reloading` → `boolean`
- `projectile?` → `FormaAssetId`
- `accuracy?` → `number`
- `durability?` → `number`
- `holstered?` → `boolean`

### FormaWeaponOptions

- `mode` → `string`
- `recoil` → `FormaAssetId`
- `spread` → `FormaAssetId`
- `projectile?` → `FormaAssetId`
- `attachments` → `FormaAssetId[]`
- `skin?` → `FormaAssetId`
- `accuracy?` → `number`
- `impactEffect?` → `FormaAssetId`

### FormaDamageRequest

- `amount` → `number`
- `kind` → `string`
- `hit?` → `FormaVector3`
- `direction?` → `FormaVector3`
- `region?` → `string`
- `instigator?` → `FormaEntityId`
- `multiplier?` → `number`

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
- `priority?` → `integer`
- `interruptible?` → `boolean`
- `timeoutMs?` → `integer`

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
- `appearance?` → `FormaAssetId`
- `equipment?` → `FormaAssetId[]`
- `initialHealth?` → `number`
- `group?` → `string`
- `spawnRule?` → `FormaAssetId`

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
- `cornerRadius?` → `number`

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
- `color?` → `FormaColor`
- `visible?` → `boolean`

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
- `rate?` → `number`
- `occlusion?` → `boolean`
- `reverb?` → `FormaAssetId`
- `seconds?` → `number`
- `fadeOutMs?` → `integer`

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
- `extras?` → `string[]`
- `ignition?` → `boolean`

### FormaFlightControls

- `gearDown?` → `boolean`
- `flaps?` → `number`
- `rotor?` → `number`
- `aileron?` → `number`
- `rudder?` → `number`
- `elevator?` → `number`
- `collective?` → `number`
- `cyclicX?` → `number`
- `cyclicY?` → `number`

### FormaMarineControls

- `anchor?` → `boolean`
- `trim?` → `number`
- `throttle?` → `number`
- `rudder?` → `number`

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
- `phase?` → `FormaInputPhase`
- `heldMs?` → `integer`
- `label?` → `string`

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

### FormaQuaternion

- `x` → `number`
- `y` → `number`
- `z` → `number`
- `w` → `number`

### FormaMatrix4

- `rows` → `FormaVector4[]`

### FormaPlane

- `normal` → `FormaVector3`
- `distance` → `number`

### FormaRay

- `origin` → `FormaVector3`
- `direction` → `FormaVector3`

### FormaSphere

- `center` → `FormaVector3`
- `radius` → `number`

### FormaOBB

- `center` → `FormaVector3`
- `halfExtents` → `FormaVector3`
- `rotation` → `FormaRotation`

### FormaLinearColor

- `r` → `number`
- `g` → `number`
- `b` → `number`
- `a` → `number`

### FormaCurveKey

- `time` → `number`
- `value` → `number`
- `inTangent?` → `number`
- `outTangent?` → `number`

### FormaCurve

- `keys` → `FormaCurveKey[]`
- `easing` → `FormaEasing`

### FormaGradientStop

- `position` → `number`
- `color` → `FormaColor`

### FormaGradient

- `stops` → `FormaGradientStop[]`

### FormaRayIntersection

- `hit` → `boolean`
- `distance?` → `number`
- `point?` → `FormaVector3`
- `normal?` → `FormaVector3`

### FormaRandomSample

- `value` → `number`
- `integer` → `integer`
- `nextSeed` → `integer`

### FormaEntityDefinition

- `id` → `string`
- `asset` → `FormaAssetId`
- `tags` → `string[]`
- `damageable` → `boolean`
- `simulated` → `boolean`
- `drawDistance` → `number`

### FormaEntitySpawnItem

- `asset` → `FormaAssetId`
- `pose` → `FormaTransform`
- `tags?` → `string[]`

### FormaEntityRenderPatch

- `visible?` → `boolean`
- `opacity?` → `number`
- `hidden?` → `boolean`
- `collision?` → `boolean`
- `gravity?` → `boolean`
- `frozen?` → `boolean`
- `simulated?` → `boolean`
- `damageable?` → `boolean`
- `tickPolicy?` → `FormaTickPolicy`
- `drawDistance?` → `number`
- `castShadow?` → `boolean`
- `lodBias?` → `integer`

### FormaEntityBoundsInfo

- `bounds` → `FormaBounds`
- `pivot` → `FormaVector3`
- `forward` → `FormaVector3`
- `right` → `FormaVector3`
- `up` → `FormaVector3`

### FormaTeleportOptions

- `alignToGround` → `boolean`
- `alignToSurface` → `boolean`
- `preserveVelocity` → `boolean`

### FormaSocketInfo

- `name` → `string`
- `bone` → `string`
- `relative` → `FormaTransform`

### FormaTransformComponent

- `relative` → `FormaTransform`
- `inheritScale` → `boolean`

### FormaConstraintComponent

- `kind` → `FormaConstraintKind`
- `other` → `FormaEntityId`
- `linearLimit` → `number`
- `angularLimitDeg` → `number`
- `breakForce` → `number`

### FormaAnimationComponent

- `rig` → `FormaAssetId`
- `defaultClip?` → `FormaAssetId`
- `rootMotion` → `FormaRootMotion`

### FormaDamageReceiverComponent

- `multiplier` → `number`
- `friendlyFire` → `boolean`
- `bodyPartMap?` → `FormaAssetId`

### FormaInventoryAttachmentComponent

- `slotCapacity` → `integer`
- `maxWeightKg` → `number`

### FormaEquipmentAttachmentComponent

- `slots` → `string[]`
- `socketPrefix` → `string`

### FormaVehicleSeatComponent

- `index` → `integer`
- `driver` → `boolean`
- `exitOffset` → `FormaVector3`

### FormaWheelComponent

- `index` → `integer`
- `radius` → `number`
- `width` → `number`
- `mass` → `number`
- `steerable` → `boolean`
- `driven` → `boolean`

### FormaSocketComponent

- `name` → `string`
- `relative` → `FormaTransform`

### FormaWorldUIComponent

- `size` → `FormaVector2`
- `resolution` → `FormaVector2`
- `interactive` → `boolean`
- `maxDistance` → `number`

### FormaDecalComponent

- `material` → `FormaAssetId`
- `size` → `FormaVector3`
- `fadeSeconds` → `number`

### FormaReplicatedStateComponent

- `namespace` → `string`
- `maxKeys` → `integer`

### FormaScriptDataComponent

- `schemaVersion` → `integer`
- `persistent` → `boolean`

### FormaComponentRules

- `kind` → `FormaComponentKind`
- `allowedParents` → `string[]`
- `uniquePerEntity` → `boolean`
- `requiredDependencies` → `FormaComponentKind[]`
- `incompatibleWith` → `FormaComponentKind[]`

### FormaPlayerConnection

- `player` → `FormaPlayerId`
- `sessionId` → `string`
- `state` → `FormaConnectionState`
- `latencyMs` → `integer`
- `connectedSeconds` → `integer`

### FormaPlayerContext

- `player` → `FormaPlayerId`
- `character?` → `FormaCharacterId`
- `controlledEntity?` → `FormaEntityId`
- `vehicle?` → `FormaEntityId`
- `seat?` → `integer`
- `world` → `FormaMapId`
- `instance` → `string`
- `team?` → `string`
- `group?` → `string`
- `frozen` → `boolean`
- `spectating` → `boolean`

### FormaCharacterArchetype

- `id` → `string`
- `skeleton` → `FormaAssetId`
- `nonHuman` → `boolean`
- `controller` → `FormaAssetId`
- `supportsAppearance` → `boolean`

### FormaCharacterPreset

- `id` → `string`
- `name` → `string`
- `body` → `FormaAssetId`
- `outfit?` → `FormaAssetId`

### FormaAppearanceChannel

- `id` → `string`
- `category` → `FormaAppearanceCategory`
- `min` → `number`
- `max` → `number`
- `defaultValue` → `number`
- `cookedAssets` → `FormaAssetId[]`

### FormaAppearanceFeaturePatch

- `heightScale?` → `number`
- `bodyProportions?` → `table<string,number>`
- `skinTone?` → `FormaColor`
- `skinTexture?` → `FormaAssetId`
- `facePreset?` → `FormaAssetId`
- `faceMorphs?` → `table<string,number>`
- `eyeShape?` → `number`
- `eyeColor?` → `FormaColor`
- `eyebrows?` → `FormaAssetId`
- `hairStyle?` → `FormaAssetId`
- `hairColor?` → `FormaColor`
- `facialHairStyle?` → `FormaAssetId`
- `facialHairColor?` → `FormaColor`
- `makeup?` → `FormaAssetId`
- `makeupOpacity?` → `number`
- `tattoo?` → `FormaAssetId`
- `scar?` → `FormaAssetId`
- `blemish?` → `FormaAssetId`
- `accessory?` → `FormaAssetId`
- `materialVariant?` → `FormaAssetId`

### FormaExpressionState

- `preset` → `string`
- `weight` → `number`
- `blendMs` → `integer`

### FormaClothingCatalogItem

- `id` → `FormaAssetId`
- `category` → `string`
- `slot` → `string`
- `variants` → `FormaAssetId[]`
- `compatibleBodies` → `FormaAssetId[]`
- `layer` → `integer`

### FormaClothingMaterialPatch

- `slot` → `string`
- `material?` → `FormaAssetId`
- `fabric?` → `FormaAssetId`
- `primaryColor?` → `FormaColor`
- `secondaryColor?` → `FormaColor`
- `accentColor?` → `FormaColor`
- `pattern?` → `FormaAssetId`
- `logo?` → `FormaAssetId`
- `labelText?` → `string`
- `wearLevel?` → `number`
- `dirtLevel?` → `number`
- `physicsProfile?` → `FormaAssetId`
- `texture?` → `FormaAssetId`
- `decals?` → `FormaDecal[]`

### FormaMovementModifier

- `id` → `string`
- `speedMultiplier` → `number`
- `jumpMultiplier` → `number`
- `gravityMultiplier` → `number`
- `airControlOffset` → `number`
- `priority` → `integer`
- `durationMs` → `integer`

### FormaMovementControllerDef

- `id` → `string`
- `profile` → `FormaAssetId`
- `supportedModes` → `FormaMovementMode[]`
- `predicted` → `boolean`

### FormaBoneTransform

- `bone` → `string`
- `transform` → `FormaTransform`

### FormaBoneOffset

- `bone` → `string`
- `offset` → `FormaTransform`
- `weight` → `number`

### FormaAimOffset

- `yawDeg` → `number`
- `pitchDeg` → `number`
- `weight` → `number`

### FormaSkeletonCompatibility

- `compatible` → `boolean`
- `rig` → `string`
- `missingBones` → `string[]`

### FormaHeadTrackConfig

- `target` → `FormaVector3`
- `weight` → `number`
- `maxAngleDeg` → `number`

### FormaPoseLayer

- `layer` → `string`
- `profile` → `FormaAssetId`
- `weight` → `number`

### FormaCameraConfig

- `mode` → `FormaCameraMode`
- `fov?` → `number`
- `zoom?` → `number`
- `aspectRatio?` → `number`
- `nearClip?` → `number`
- `focusDistance?` → `number`
- `aperture?` → `number`
- `exposure?` → `number`
- `dofIntensity?` → `number`
- `cameraLag?` → `number`
- `rotationLag?` → `number`
- `springArmLength?` → `number`
- `collisionTest?` → `boolean`
- `shoulderOffset?` → `FormaVector3`

### FormaCameraLimits

- `minPitchDeg` → `number`
- `maxPitchDeg` → `number`
- `minYawDeg` → `number`
- `maxYawDeg` → `number`
- `minZoom` → `number`
- `maxZoom` → `number`

### FormaCameraShake

- `profile` → `FormaAssetId`
- `intensity` → `number`
- `durationMs` → `integer`

### FormaSplineCamera

- `points` → `FormaCameraKey[]`
- `easing` → `FormaEasing`
- `lookAt?` → `FormaVector3`

### FormaRenderTargetConfig

- `resolution` → `FormaVector2`
- `fpsLimit` → `integer`
- `fov` → `number`

### FormaInputContextDef

- `name` → `string`
- `priority` → `integer`
- `actions` → `string[]`
- `consumeLower` → `boolean`

### FormaInputGlyph

- `action` → `string`
- `device` → `FormaInputDevice`
- `label` → `string`
- `glyphAsset?` → `FormaAssetId`

### FormaVibrationRequest

- `lowFrequency` → `number`
- `highFrequency` → `number`
- `durationMs` → `integer`

### FormaInputAxisState

- `x` → `number`
- `y` → `number`
- `magnitude` → `number`

### FormaInteractionGroup

- `id` → `string`
- `priority` → `integer`
- `options` → `FormaActionOptions[]`
- `requireLineOfSight` → `boolean`
- `requiredPermission?` → `string`
- `requiredState?` → `string`

### FormaInteractionAlignment

- `entry` → `FormaTransform`
- `exit` → `FormaTransform`
- `snapDurationMs` → `integer`

### FormaOccupancyInfo

- `totalSlots` → `integer`
- `occupiedSlots` → `integer`
- `reservedSlots` → `integer`
- `occupants` → `FormaPlayerId[]`

### FormaMapDefinition

- `id` → `FormaMapId`
- `title` → `string`
- `tags` → `string[]`
- `defaultSpawn` → `string`
- `bounds` → `FormaBounds`
- `regions?` → `FormaMapRegion[]`
- `spawns?` → `FormaLocation[]`
- `locations?` → `FormaLocation[]`
- `roads?` → `FormaRoadSegment[]`
- `destinations?` → `FormaLocation[]`

### FormaRoadSegment

- `id` → `string`
- `points` → `FormaVector3[]`
- `lanes` → `integer`
- `speedLimitKph` → `number`

### FormaStreamingProgress

- `region` → `string`
- `progress` → `number`
- `residentCells` → `integer`
- `totalCells` → `integer`
- `ready` → `boolean`

### FormaInteriorConfig

- `interior` → `string`
- `enabled` → `boolean`
- `variant?` → `string`

### FormaZoneShape

- `id` → `string`
- `kind` → `FormaZoneKind`
- `center` → `FormaVector3`
- `halfExtents?` → `FormaVector3`
- `radius?` → `number`
- `height?` → `number`
- `polygon?` → `FormaVector2[]`
- `minZ?` → `number`
- `maxZ?` → `number`
- `parentEntity?` → `FormaEntityId`
- `parentZone?` → `string`

### FormaZoneOccupants

- `zone` → `string`
- `players` → `FormaPlayerId[]`
- `entities` → `FormaEntityId[]`

### FormaCalendarConfig

- `year` → `integer`
- `month` → `integer`
- `day` → `integer`
- `hour` → `number`
- `timeScale` → `number`
- `frozen` → `boolean`

### FormaSunState

- `sunriseHour` → `number`
- `sunsetHour` → `number`
- `direction` → `FormaVector3`
- `daylight` → `number`

### FormaSkyConfig

- `cloudCoverage` → `number`
- `atmosphericDensity` → `number`
- `visibilityMetres` → `number`
- `skyTint` → `FormaColor`

### FormaWeatherZone

- `id` → `string`
- `bounds` → `FormaBounds`
- `state` → `FormaWeatherState`
- `priority` → `integer`

### FormaLocalWeather

- `state` → `FormaWeatherState`
- `temperatureC` → `number`
- `wetness` → `number`
- `snowAccumulation` → `number`
- `surfaceCondition` → `FormaSurfaceCondition`

### FormaCollisionFilter

- `group` → `string`
- `mask` → `string[]`
- `blockStatic` → `boolean`
- `blockDynamic` → `boolean`
- `generateEvents` → `boolean`

### FormaConstraintConfig

- `kind` → `FormaConstraintKind`
- `entityA` → `FormaEntityHandle`
- `entityB` → `FormaEntityHandle`
- `anchorA` → `FormaVector3`
- `anchorB` → `FormaVector3`
- `linearLimit` → `number`
- `angularLimitDeg` → `number`
- `stiffness` → `number`
- `damping` → `number`
- `breakForce` → `number`

### FormaVehicleDefinition

- `id` → `string`
- `asset` → `FormaAssetId`
- `class` → `FormaVehicleClass`
- `seatCount` → `integer`
- `maxSpeedKph` → `number`

### FormaVehicleLights

- `headlights` → `boolean`
- `highBeams` → `boolean`
- `indicators` → `FormaIndicator`
- `brakeLights` → `boolean`
- `reverseLights` → `boolean`
- `emergencyLights` → `boolean`
- `siren` → `boolean`

### FormaVehicleVisuals

- `primaryPaint?` → `FormaColor`
- `secondaryPaint?` → `FormaColor`
- `paintFinish?` → `FormaPaintFinish`
- `pearlescentTint?` → `FormaColor`
- `interiorColor?` → `FormaColor`
- `wheelColor?` → `FormaColor`
- `windowTint?` → `number`
- `wheelAsset?` → `FormaAssetId`
- `bodyKit?` → `FormaAssetId`
- `bumperFront?` → `FormaAssetId`
- `bumperRear?` → `FormaAssetId`
- `spoiler?` → `FormaAssetId`
- `exhaust?` → `FormaAssetId`
- `roofMod?` → `FormaAssetId`
- `hoodMod?` → `FormaAssetId`
- `headlightColor?` → `FormaColor`
- `plateText?` → `string`
- `plateStyle?` → `string`
- `livery?` → `FormaAssetId`
- `decals?` → `FormaDecal[]`
- `dirtLevel?` → `number`
- `hiddenParts?` → `string[]`
- `damageAppearance?` → `FormaAssetId`

### FormaVehicleCustomizationCatalog

- `asset` → `FormaAssetId`
- `wheels` → `FormaAssetId[]`
- `bodyKits` → `FormaAssetId[]`
- `spoilers` → `FormaAssetId[]`
- `liveries` → `FormaAssetId[]`
- `removableParts` → `string[]`

### FormaMarineHandling

- `buoyancy` → `number`
- `maxThrustNewtons` → `number`
- `rudderAuthority` → `number`
- `hullDrag` → `number`
- `reverseThrustRatio` → `number`
- `ballastKg` → `number`

### FormaAircraftHandling

- `maxThrustNewtons` → `number`
- `liftCoefficient` → `number`
- `dragCoefficient` → `number`
- `aileronRateDeg` → `number`
- `elevatorRateDeg` → `number`
- `rudderRateDeg` → `number`
- `stallSpeedKph` → `number`

### FormaRotorcraftHandling

- `maxRotorRpm` → `number`
- `collectiveLift` → `number`
- `cyclicPitchRate` → `number`
- `cyclicRollRate` → `number`
- `tailRotorAuthority` → `number`
- `hoverAssist` → `number`

### FormaHandlingValidation

- `valid` → `boolean`
- `violations` → `string[]`

### FormaVitalRegen

- `ratePerSecond` → `number`
- `delayMs` → `integer`
- `enabled` → `boolean`

### FormaDamageResistance

- `damageKind` → `string`
- `multiplier` → `number`
- `region?` → `string`

### FormaStatusEffectDef

- `id` → `string`
- `durationMs` → `integer`
- `tickIntervalMs` → `integer`
- `maxStacks` → `integer`
- `stackPolicy` → `FormaStackPolicy`
- `tags` → `string[]`

### FormaActiveStatusEffect

- `id` → `string`
- `stacks` → `integer`
- `remainingMs` → `integer`
- `source?` → `FormaEntityId`

### FormaWeaponDefinition

- `id` → `string`
- `asset` → `FormaAssetId`
- `slot` → `string`
- `fireModes` → `string[]`
- `magazineCapacity` → `integer`
- `cooldownMs` → `integer`
- `nonLethal` → `boolean`

### FormaAimConfig

- `aiming` → `boolean`
- `scopeZoom` → `number`
- `crosshairVisible` → `boolean`
- `crosshairStyle` → `string`

### FormaProjectileRequest

- `asset` → `FormaAssetId`
- `origin` → `FormaVector3`
- `velocity` → `FormaVector3`
- `gravityScale` → `number`
- `lifetimeMs` → `integer`
- `damageKind` → `string`
- `damageAmount` → `number`
- `impactEffect?` → `FormaAssetId`

### FormaMeleeRequest

- `rangeMetres` → `number`
- `arcDegrees` → `number`
- `damageKind` → `string`
- `damageAmount` → `number`

### FormaPerceptionConfig

- `sightRangeMetres` → `number`
- `sightFovDegrees` → `number`
- `hearingRangeMetres` → `number`
- `memorySeconds` → `number`
- `alertnessDecay` → `number`

### FormaPopulationConfig

- `zoneId?` → `string`
- `pedestrianDensity` → `number`
- `trafficDensity` → `number`
- `maxActiveNpcs` → `integer`
- `maxActiveVehicles` → `integer`

### FormaNavLink

- `id` → `string`
- `start` → `FormaVector3`
- `finish` → `FormaVector3`
- `bidirectional` → `boolean`
- `cost` → `number`

### FormaDrawCircle

- `center` → `FormaVector2`
- `radius` → `number`
- `color` → `FormaColor`
- `filled` → `boolean`
- `thickness` → `number`

### FormaDrawArc

- `center` → `FormaVector2`
- `radius` → `number`
- `startDeg` → `number`
- `endDeg` → `number`
- `color` → `FormaColor`
- `thickness` → `number`

### FormaDrawPolygon

- `points` → `FormaVector2[]`
- `color` → `FormaColor`
- `filled` → `boolean`

### FormaDrawGradient

- `origin` → `FormaVector2`
- `size` → `FormaVector2`
- `startColor` → `FormaColor`
- `endColor` → `FormaColor`
- `horizontal` → `boolean`

### FormaDrawProgress

- `origin` → `FormaVector2`
- `size` → `FormaVector2`
- `fraction` → `number`
- `fillColor` → `FormaColor`
- `backColor` → `FormaColor`

### FormaWorldMarker

- `position` → `FormaVector3`
- `icon` → `FormaAssetId`
- `color` → `FormaColor`
- `scale` → `number`
- `range` → `number`

### FormaDebugShape

- `kind` → `FormaSweepKind`
- `center` → `FormaVector3`
- `extents` → `FormaVector3`
- `color` → `FormaColor`

### FormaHudElementConfig

- `id` → `string`
- `anchor` → `FormaAnchor`
- `offset` → `FormaVector2`
- `size` → `FormaVector2`
- `layer` → `integer`
- `scale` → `number`
- `safeArea` → `boolean`
- `visible` → `boolean`
- `opacity` → `number`

### FormaMenuOption

- `id` → `string`
- `label` → `string`
- `icon?` → `FormaAssetId`
- `enabled` → `boolean`

### FormaLoadingScreen

- `visible` → `boolean`
- `title` → `string`
- `subtitle` → `string`
- `progress` → `number`
- `image?` → `FormaAssetId`

### FormaMinimapConfig

- `visible` → `boolean`
- `zoom` → `number`
- `rotateWithCamera` → `boolean`
- `overlayImage?` → `FormaAssetId`

### FormaWebUIConfig

- `position?` → `FormaVector2`
- `size?` → `FormaVector2`
- `resolution?` → `FormaVector2`
- `opacity?` → `number`
- `layer?` → `integer`

### FormaSoundDef

- `id` → `string`
- `clip` → `FormaAssetId`
- `category` → `string`
- `attenuation?` → `FormaAssetId`

### FormaAudioZone

- `id` → `string`
- `bounds` → `FormaBounds`
- `reverbPreset` → `FormaAssetId`
- `priority` → `integer`

### FormaVoiceChannelConfig

- `channel` → `string`
- `kind` → `FormaVoiceChannelKind`
- `maxMembers` → `integer`
- `spatial` → `boolean`

### FormaVoiceState

- `muted` → `boolean`
- `deafened` → `boolean`
- `pushToTalk` → `boolean`
- `proximityMetres` → `number`
- `consentGranted` → `boolean`
- `channels` → `string[]`

### FormaMediaPatch

- `paused?` → `boolean`
- `seconds?` → `number`
- `gain?` → `number`
- `loop?` → `boolean`

### FormaMediaState

- `clip` → `FormaAssetId`
- `seconds` → `number`
- `duration` → `number`
- `paused` → `boolean`
- `loop` → `boolean`
- `gain` → `number`

### FormaDecalConfig

- `material` → `FormaAssetId`
- `pose` → `FormaTransform`
- `size` → `FormaVector3`
- `lifetimeMs` → `integer`

### FormaDynamicLight

- `kind` → `FormaLightKind`
- `pose` → `FormaTransform`
- `color` → `FormaColor`
- `intensity` → `number`
- `radius` → `number`
- `temperatureK` → `number`
- `castShadows` → `boolean`
- `coneAngleDeg?` → `number`

### FormaScreenFade

- `color` → `FormaColor`
- `fromAlpha` → `number`
- `toAlpha` → `number`
- `durationMs` → `integer`

### FormaPostProcessConfig

- `exposure` → `number`
- `saturation` → `number`
- `contrast` → `number`
- `vignette` → `number`
- `bloomIntensity` → `number`
- `colorGrade?` → `FormaAssetId`

### FormaNetworkStats

- `rttMs` → `integer`
- `inBytesPerSec` → `integer`
- `outBytesPerSec` → `integer`
- `droppedMessages` → `integer`

### FormaStateAddress

- `scope` → `FormaStateScope`
- `subject?` → `string`
- `key` → `string`

### FormaStateBatchEntry

- `address` → `FormaStateAddress`
- `revision` → `integer`
- `value` → `FormaPayload`

### FormaReplicationPolicy

- `relevancyDistanceMetres` → `number`
- `frequencyHz` → `number`
- `dormancy` → `FormaDormancyMode`
- `alwaysRelevant` → `boolean`
- `prediction?` → `boolean`
- `interpolationMs?` → `integer`
- `correctionMetres?` → `number`

### FormaInstanceConfig

- `visible` → `boolean`
- `populationEnabled` → `boolean`
- `weather?` → `FormaWeatherState`
- `clock?` → `FormaWorldClock`
- `requiredPermission?` → `string`

### FormaInstanceOccupancy

- `id` → `string`
- `playerCount` → `integer`
- `entityCount` → `integer`
- `capacity` → `integer`

### FormaServerConfig

- `name` → `string`
- `capacity` → `integer`
- `tags` → `string[]`
- `region` → `string`
- `maintenance` → `boolean`

### FormaModerationRecord

- `id` → `string`
- `player` → `FormaPlayerId`
- `action` → `FormaModerationAction`
- `reason` → `string`
- `expiresAtMs?` → `integer`
- `issuedBy` → `string`

### FormaQueueStatus

- `position` → `integer`
- `length` → `integer`
- `estimatedWaitSeconds` → `integer`

### FormaBatchReadResult

- `key` → `FormaKey`
- `exists` → `boolean`
- `revision` → `integer`
- `value?` → `FormaPayload`

### FormaDbQuery

- `statement` → `string`
- `parameters` → `table<string,FormaPayload>`
- `maxRows` → `integer`

### FormaDbRow

- `columns` → `table<string,FormaPayload>`

### FormaFileQuota

- `usedBytes` → `integer`
- `limitBytes` → `integer`
- `fileCount` → `integer`

### FormaHttpRequest

- `endpoint` → `string`
- `method` → `FormaHttpMethod`
- `headers?` → `table<string,string>`
- `query?` → `table<string,string>`
- `body?` → `FormaPayload`
- `timeoutMs` → `integer`
- `maxRetries` → `integer`
- `maxResponseBytes` → `integer`

### FormaWebhookRequest

- `endpoint` → `string`
- `event` → `string`
- `payload` → `FormaPayload`
- `timeoutMs` → `integer`

### FormaResourceMetadata

- `id` → `FormaResourceId`
- `version` → `string`
- `state` → `FormaResourceState`
- `dependencies` → `FormaResourceId[]`
- `optionalDependencies` → `FormaResourceId[]`
- `capabilities` → `string[]`

### FormaOwnedObjects

- `handles` → `integer`
- `timers` → `integer`
- `subscriptions` → `integer`
- `hooks` → `integer`
- `entities` → `integer`
- `uiViews` → `integer`

### FormaExportDescriptor

- `name` → `string`
- `version` → `string`
- `async` → `boolean`

### FormaDebugMetrics

- `resource` → `FormaResourceId`
- `cpuMicrosLastTick` → `integer`
- `memoryBytes` → `integer`
- `activeHandles` → `integer`
- `activeTimers` → `integer`
- `activeSubscriptions` → `integer`
- `callbackCount` → `integer`

### FormaEntityDiagnostics

- `info` → `FormaEntityInfo`
- `components` → `FormaComponentKind[]`
- `tags` → `string[]`
- `networkId?` → `integer`

### FormaAssetDescriptor

- `id` → `FormaAssetId`
- `kind` → `FormaAssetKind`
- `version` → `string`
- `dependencies` → `FormaAssetId[]`
- `fallback?` → `FormaAssetId`
- `sizeBytes` → `integer`

### FormaAssetCompatibility

- `compatible` → `boolean`
- `cookAbi` → `string`
- `platform` → `string`
- `reason?` → `string`

### FormaAssetProgress

- `id` → `FormaAssetId`
- `progress` → `number`
- `loaded` → `boolean`
- `refCount` → `integer`

### FormaAssetBudget

- `loadedBytes` → `integer`
- `budgetBytes` → `integer`
- `pinnedAssets` → `integer`

### FormaNetworkIdentity

- `networkId` → `string`
- `serverId` → `string`
- `region` → `string`
- `connectedServers` → `integer`

### FormaDestinationInfo

- `destination` → `FormaDestination`
- `map` → `FormaMapId`
- `region` → `string`
- `online` → `integer`
- `capacity` → `integer`
- `queueLength` → `integer`
- `accepting` → `boolean`

### FormaTransferStatus

- `transferId` → `string`
- `player` → `FormaPlayerId`
- `destination` → `FormaDestination`
- `state` → `FormaTransferState`
- `arrival` → `string`
- `expiresAtMs` → `integer`

### FormaWheelCondition

- `wear` → `number`
- `damage` → `number`
- `brakeWear` → `number`

### FormaAttachmentRule

- `offset` → `FormaTransform`
- `socket?` → `string`
- `bone?` → `string`
- `inheritScale` → `boolean`
- `destroyWithParent` → `boolean`

### FormaEquipmentDefinition

- `id` → `string`
- `asset` → `FormaAssetId`
- `slot` → `string`
- `socket` → `string`
- `offset` → `FormaTransform`
- `droppable` → `boolean`

### FormaEquippedItem

- `definition` → `string`
- `slot` → `string`
- `owner` → `FormaEntityId`
- `durability` → `number`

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

### FormaPlayerReadyEvent

- `player` → `FormaPlayerId`

### FormaPlayerTeamEvent

- `player` → `FormaPlayerId`
- `team` → `string`

### FormaPlayerFrozenEvent

- `player` → `FormaPlayerId`
- `frozen` → `boolean`

### FormaCharacterDespawnedEvent

- `player` → `FormaPlayerId`
- `character` → `FormaCharacterId`

### FormaCharacterClonedEvent

- `player` → `FormaPlayerId`
- `character` → `FormaCharacterId`

### FormaEntityOwnershipEvent

- `entity` → `FormaEntityId`
- `controller?` → `FormaPlayerId`
- `epoch` → `integer`

### FormaEntityClonedEvent

- `entity` → `FormaEntityId`
- `source` → `FormaEntityId`

### FormaPhysicsConstraintbrokenEvent

- `entity` → `FormaEntityId`
- `kind` → `FormaConstraintKind`

### FormaVehicleDoorEvent

- `entity` → `FormaEntityId`
- `part` → `FormaDoorPart`
- `action` → `FormaPartAction`

### FormaVehicleWindowEvent

- `entity` → `FormaEntityId`
- `index` → `integer`
- `action` → `FormaPartAction`

### FormaVehicleLightsEvent

- `entity` → `FormaEntityId`
- `lights` → `FormaVehicleLights`

### FormaVehicleTrailerEvent

- `entity` → `FormaEntityId`
- `trailer?` → `FormaEntityId`

### FormaVehicleHandlingEvent

- `entity` → `FormaEntityId`
- `property` → `FormaHandlingProperty`
- `value` → `number`

### FormaVehicleVisualsEvent

- `entity` → `FormaEntityId`
- `revision` → `integer`

### FormaHealthIncapacitatedEvent

- `entity` → `FormaEntityId`
- `reason` → `string`

### FormaHealthRevivedEvent

- `entity` → `FormaEntityId`
- `health` → `number`

### FormaStatusAppliedEvent

- `entity` → `FormaEntityId`
- `effect` → `string`
- `stacks` → `integer`

### FormaStatusRemovedEvent

- `entity` → `FormaEntityId`
- `effect` → `string`

### FormaStatusExpiredEvent

- `entity` → `FormaEntityId`
- `effect` → `string`

### FormaWeaponHolsteredEvent

- `entity` → `FormaEntityId`
- `holstered` → `boolean`

### FormaWeaponProjectileimpactEvent

- `entity` → `FormaEntityId`
- `point` → `FormaVector3`
- `target?` → `FormaEntityId`

### FormaWeaponMeleehitEvent

- `entity` → `FormaEntityId`
- `target` → `FormaEntityId`

### FormaInputDeviceEvent

- `device` → `FormaInputDevice`

### FormaCameraModeEvent

- `mode` → `FormaCameraMode`

### FormaWeatherLightningEvent

- `position` → `FormaVector3`
- `intensity` → `number`

### FormaEnvironmentCalendarEvent

- `calendar` → `FormaCalendarConfig`

### FormaAudioZoneEvent

- `zone` → `string`
- `entered` → `boolean`

### FormaVoiceChannelEvent

- `channel` → `string`
- `player` → `FormaPlayerId`
- `joined` → `boolean`

### FormaVoiceMutedEvent

- `player` → `FormaPlayerId`
- `muted` → `boolean`

### FormaInstanceCreatedEvent

- `instance` → `string`
- `map` → `FormaMapId`

### FormaInstanceDestroyedEvent

- `instance` → `string`

### FormaServerMaintenanceEvent

- `enabled` → `boolean`
- `reason` → `string`

### FormaServerModerationEvent

- `player` → `FormaPlayerId`
- `action` → `FormaModerationAction`
- `reason` → `string`

### FormaResourceReloadedEvent

- `resource` → `FormaResourceId`
- `generation` → `integer`

### FormaTravelCancelledEvent

- `player` → `FormaPlayerId`
- `transferId` → `string`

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

### FormaConnectionDecideInput

- `request` → `string`
- `allow` → `boolean`

### FormaConnectionDecideDecision

- `action` → `FormaHookAction`

### FormaServerKickInput

- `player` → `FormaPlayerId`
- `reason` → `string`

### FormaServerKickDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaServerKickPatch`

### FormaServerKickPatch

- `reason?` → `string`

### FormaServerAnnounceInput

- `message` → `string`
- `category` → `string`

### FormaServerAnnounceDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaServerAnnouncePatch`

### FormaServerAnnouncePatch

- `message?` → `string`

### FormaHealthIncapacitateInput

- `entity` → `FormaEntityId`
- `reason` → `string`

### FormaHealthIncapacitateDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaHealthIncapacitatePatch`

### FormaHealthIncapacitatePatch

- `reason?` → `string`

### FormaStatusApplyInput

- `entity` → `FormaEntityId`
- `effect` → `string`
- `amount` → `integer`

### FormaStatusApplyDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaStatusApplyPatch`

### FormaStatusApplyPatch

- `amount?` → `integer`

### FormaVehicleHandlingInput

- `entity` → `FormaEntityId`
- `profile` → `FormaAssetId`

### FormaVehicleHandlingDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaVehicleHandlingPatch`

### FormaVehicleHandlingPatch

- `profile?` → `FormaAssetId`

### FormaVehicleRepairInput

- `entity` → `FormaEntityId`
- `amount` → `number`

### FormaVehicleRepairDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaVehicleRepairPatch`

### FormaVehicleRepairPatch

- `amount?` → `number`

### FormaWeaponProjectileInput

- `entity` → `FormaEntityId`
- `asset` → `FormaAssetId`
- `amount` → `number`

### FormaWeaponProjectileDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaWeaponProjectilePatch`

### FormaWeaponProjectilePatch

- `amount?` → `number`

### FormaWeatherChangeInput

- `durationMs` → `integer`
- `profile` → `FormaAssetId`

### FormaWeatherChangeDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaWeatherChangePatch`

### FormaWeatherChangePatch

- `durationMs?` → `integer`

### FormaEnvironmentCalendarInput

- `hour` → `number`
- `frozen` → `boolean`

### FormaEnvironmentCalendarDecision

- `action` → `FormaHookAction`

### FormaInstanceMoveInput

- `player` → `FormaPlayerId`
- `instance` → `string`

### FormaInstanceMoveDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaInstanceMovePatch`

### FormaInstanceMovePatch

- `instance?` → `string`

### FormaTravelRequestInput

- `player` → `FormaPlayerId`
- `destination` → `FormaDestination`
- `spawn` → `string`

### FormaTravelRequestDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaTravelRequestPatch`

### FormaTravelRequestPatch

- `spawn?` → `string`

### FormaEntityOwnershipInput

- `entity` → `FormaEntityId`
- `player` → `FormaPlayerId`

### FormaEntityOwnershipDecision

- `action` → `FormaHookAction`

### FormaPhysicsConstraintInput

- `entity` → `FormaEntityId`
- `kind` → `FormaConstraintKind`

### FormaPhysicsConstraintDecision

- `action` → `FormaHookAction`

### FormaResourceReloadInput

- `resource` → `FormaResourceId`

### FormaResourceReloadDecision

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

### FormaTransformComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaTransformComponent`

### FormaPhysicsConstraintComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaConstraintComponent`

### FormaAnimationComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaAnimationComponent`

### FormaDamageReceiverComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaDamageReceiverComponent`

### FormaInventoryAttachmentComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaInventoryAttachmentComponent`

### FormaEquipmentAttachmentComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaEquipmentAttachmentComponent`

### FormaVehicleSeatComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaVehicleSeatComponent`

### FormaWheelComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaWheelComponent`

### FormaSocketComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaSocketComponent`

### FormaWorldUIComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaWorldUIComponent`

### FormaDecalComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaDecalComponent`

### FormaReplicatedStateComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaReplicatedStateComponent`

### FormaScriptDataComponentChange

- `revision` → `integer`
- `enabled?` → `boolean`
- `config?` → `FormaScriptDataComponent`

### FormaHookDecision

- `action` → `FormaHookAction`
- `patch?` → `FormaCharacterSpawnPatch|FormaCharacterRespawnPatch|FormaDamageApplyPatch|FormaHealthChangePatch|FormaVehicleEnterPatch|FormaEntityCreatePatch|FormaWeaponEquipPatch|FormaMovementChangePatch|FormaCameraChangePatch|FormaPlayerPossessPatch|FormaPlayerTeleportPatch|FormaClothingEquipPatch|FormaAttributeSetPatch|FormaEntityTransformPatch|FormaWorldTransitionPatch|FormaServerKickPatch|FormaServerAnnouncePatch|FormaHealthIncapacitatePatch|FormaStatusApplyPatch|FormaVehicleHandlingPatch|FormaVehicleRepairPatch|FormaWeaponProjectilePatch|FormaWeatherChangePatch|FormaInstanceMovePatch|FormaTravelRequestPatch`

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

### FormaResourcesGetDependentsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaResourceId[]`

### FormaResourcesGetMetadataResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaResourceMetadata`

### FormaResourcesGetOwnedObjectsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaOwnedObjects`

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

### FormaAssetsCheckCompatibilityResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAssetCompatibility`

### FormaAssetsPreloadCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAssetHandle[]`

### FormaAssetsPreloadResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAssetsGetProgressResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAssetProgress`

### FormaAssetsGetBudgetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAssetBudget`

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

### FormaExportsListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaExportDescriptor[]`

### FormaExportsCheckCompatibilityResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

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

### FormaConfigListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string[]`

### FormaConfigOnReloadResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaPermissionsHasResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaPermissionsHasRoleResult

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

### FormaDebugGetMetricsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaDebugMetrics`

### FormaDebugInspectEntityResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityDiagnostics`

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

### FormaIKSetHeadTrackingResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaIKSetPoseLayerResult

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

### FormaComponentsSetEnabledResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaComponentInfo`

### FormaComponentsResetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaComponentInfo`

### FormaComponentsSerializeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPayload`

### FormaComponentsGetRulesResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaComponentRules`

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

### FormaTagsHasResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaWeatherTransitionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaWeatherRegisterZoneResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaWeatherGetLocalStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaLocalWeather`

### FormaLightingApplyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaLightingCreateLightResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaLightHandle`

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

### FormaStreamingPreloadAreaCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaStreamingProgress`

### FormaStreamingPreloadAreaResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStreamingGetProgressResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaStreamingProgress`

### FormaStreamingSetDataLayerCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaStreamingSetDataLayerResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStreamingLoadSublevelCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaStreamingLoadSublevelResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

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

### FormaMathLerpResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `number`

### FormaMathSlerpResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaQuaternion`

### FormaMathLookAtResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRotation`

### FormaMathToQuaternionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaQuaternion`

### FormaMathToRotatorResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRotation`

### FormaMathComposeTransformResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTransform`

### FormaMathInvertTransformResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTransform`

### FormaMathProjectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector3`

### FormaMathReflectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector3`

### FormaMathRayIntersectPlaneResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRayIntersection`

### FormaMathRayIntersectSphereResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRayIntersection`

### FormaMathBoundsIntersectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaMathEvaluateCurveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `number`

### FormaMathEvaluateGradientResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaColor`

### FormaMathSeededRandomResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRandomSample`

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

### FormaVehicleHandlingGetPropertyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `number`

### FormaVehicleHandlingResetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaHandling`

### FormaVehicleHandlingValidateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaHandlingValidation`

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

### FormaCinematicsPlaySplineCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaCinematicsPlaySplineResult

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

### FormaMediaControlResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaMediaState`

### FormaMediaGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaMediaState`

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

### FormaStorageExistsCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaStorageExistsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageBatchReadCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaBatchReadResult[]`

### FormaStorageBatchReadResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageBatchWriteCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer[]`

### FormaStorageBatchWriteResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageIncrementCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRecord`

### FormaStorageIncrementResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageCompareAndSwapCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRecord`

### FormaStorageCompareAndSwapResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageSetExpiryCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaStorageSetExpiryResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaStorageWatchResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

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

### FormaDatabaseQueryCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaDbRow[]`

### FormaDatabaseQueryResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaDatabaseTransactionCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaDatabaseTransactionResult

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

### FormaFilesExistsCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaFilesExistsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaFilesReadPackagedCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaFilesReadPackagedResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaFilesReadBinaryCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaFilesReadBinaryResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaFilesWriteBinaryCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaFilesWriteBinaryResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaFilesDecodeTomlResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPayload`

### FormaFilesGetQuotaResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaFileQuota`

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

### FormaHTTPSendCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaResponse`

### FormaHTTPSendResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaHTTPSendWebhookCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaResponse`

### FormaHTTPSendWebhookResult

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

### FormaVehiclesReserveSeatResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaReservationHandle`

### FormaVehiclesGetOccupantsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVehicleSeat[]`

### FormaVehiclesGetVisualsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVehicleVisuals`

### FormaVehiclesGetCustomizationCatalogResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVehicleCustomizationCatalog`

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

### FormaWeaponsSpawnProjectileResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaWeaponsMeleeAttackResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityId[]`

### FormaWeaponsEquipItemResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEquippedItem`

### FormaWeaponsGetEquipmentResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEquippedItem[]`

### FormaWeaponsDropResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaWeaponsPickupResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEquippedItem`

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

### FormaAIQueueSequenceCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaAIQueueSequenceResult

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

### FormaAudioRegisterZoneResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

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

### FormaEffectsSpawnDecalResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaDecalHandle`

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

### FormaAttachmentsGetChildrenResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityId[]`

### FormaAttachmentsGetSocketsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSocketInfo[]`

### FormaAttachmentsGetSocketTransformResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTransform`

### FormaStatusEffectsApplyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaActiveStatusEffect`

### FormaStatusEffectsRefreshResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaActiveStatusEffect`

### FormaStatusEffectsListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaActiveStatusEffect[]`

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

### FormaNetworkRequestClientCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPayload`

### FormaNetworkRequestClientResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaNetworkGetStatsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaNetworkStats`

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

### FormaServerGetConfigResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaServerConfig`

### FormaServerBanResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaModerationRecord`

### FormaServerGetModerationRecordsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaModerationRecord[]`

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

### FormaStateSetScopedResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaStateRecord`

### FormaStateGetScopedResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaStateRecord`

### FormaStateCompareAndSetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaStateRecord`

### FormaStateBatchSetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaStateSubscribeScopedResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaStateListKeysResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string[]`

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

### FormaInstancesListResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInstanceInfo[]`

### FormaInstancesGetOccupancyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInstanceOccupancy`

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

### FormaPlayerGetConnectionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerConnection`

### FormaPlayerGetContextResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerContext`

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

### FormaPlayersCountResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaPlayersFindNearbyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerInfo[]`

### FormaPlayersFindBySessionResult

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

### FormaCharacterListArchetypesResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCharacterArchetype[]`

### FormaCharacterListPresetsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCharacterPreset[]`

### FormaCharacterCloneCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCharacterInfo`

### FormaCharacterCloneResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaCharacterSpawnCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaCharacterSpawnResult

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

### FormaAppearanceGetChannelsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAppearanceChannel[]`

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

### FormaClothingListCatalogResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaClothingCatalogItem[]`

### FormaClothingSerializeOutfitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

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

### FormaAnimationPlayEmoteCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaAnimationPlayEmoteResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaAnimationSetLocomotionOverrideResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaAnimationGetBonesResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string[]`

### FormaAnimationGetBoneTransformResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaBoneTransform`

### FormaAnimationSetBoneOffsetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaAnimationCheckCompatibilityResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSkeletonCompatibility`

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

### FormaMovementAddModifierResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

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

### FormaHealthSetMaximumResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVitalState`

### FormaHealthIncapacitateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVitalState`

### FormaHealthReviveResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVitalState`

### FormaHealthGetDamageHistoryResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaDamageInfo[]`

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

### FormaInputActivateContextResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaInputGetGlyphResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInputGlyph`

### FormaInputGetActiveDeviceResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInputDevice`

### FormaInputGetAxisResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInputAxisState`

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

### FormaCameraShakeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaCameraCreateRenderTargetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRenderTargetHandle`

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

### FormaVoiceGetMembersResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaPlayerId[]`

### FormaVoiceGetStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVoiceState`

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

### FormaConnectionsGetQueueResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaQueueStatus`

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

### FormaTravelGetNetworkInfoResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaNetworkIdentity`

### FormaTravelListDestinationsCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaDestinationInfo[]`

### FormaTravelListDestinationsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaTravelGetStatusResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTransferStatus`

### FormaTravelRecoverTransferCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTransferStatus`

### FormaTravelRecoverTransferResult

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

### FormaUIPromptTextCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaUIPromptTextResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaUIPromptNumberCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `number`

### FormaUIPromptNumberResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaUIShowContextMenuCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaUIShowContextMenuResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaUIShowRadialMenuCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

### FormaUIShowRadialMenuResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaHUDRegisterElementResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaUIHandle`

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

### FormaScreenDeprojectResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRay`

### FormaScreenSetPostProcessResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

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

### FormaWebUIOnErrorResult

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

### FormaMapsGetNamedLocationsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaLocation[]`

### FormaMapsGetRoadsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaRoadSegment[]`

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

### FormaEntitiesCreateAsyncCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaEntitiesCreateAsyncResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTaskHandle`

### FormaEntitiesCreateBatchResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle[]`

### FormaEntitiesCloneResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaEntitiesGetNetworkIdResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `integer`

### FormaEntitiesFindByNetworkIdResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityHandle`

### FormaEntitiesTransferOwnershipResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaAuthorityInfo`

### FormaEntitiesFindByTagResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityInfo[]`

### FormaEntitiesFindByDefinitionResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityInfo[]`

### FormaEntitiesFindClosestResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityInfo`

### FormaEntitiesFindInZoneResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityInfo[]`

### FormaEntitiesGetBoundsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaEntityBoundsInfo`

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

### FormaInteractionsRegisterGroupResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInteractionHandle`

### FormaInteractionsRegisterWorldResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInteractionHandle`

### FormaInteractionsRegisterZoneResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInteractionHandle`

### FormaInteractionsRegisterByModelResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInteractionHandle`

### FormaInteractionsRegisterByTagResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInteractionHandle`

### FormaInteractionsGetOccupancyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaOccupancyInfo`

### FormaZonesRegisterResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaZonesRegisterShapeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaZonesGetOccupantsResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaZoneOccupants`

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

### FormaPhysicsRaycastMultiResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSurfaceHit[]`

### FormaPhysicsGroundCheckResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSurfaceHit`

### FormaPhysicsCreateConstraintResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaConstraintHandle`

### FormaEnvironmentSetSurfaceResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaEnvironmentGetSunStateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSunState`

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

### FormaNavigationValidatePathResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `boolean`

### FormaNavigationFindReachableResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaVector3`

### FormaNavigationAddDynamicLinkResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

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

### FormaConstraintHandle

Opaque state-local token. Never serialize.

### FormaLightHandle

Opaque state-local token. Never serialize.

### FormaDecalHandle

Opaque state-local token. Never serialize.

### FormaRenderTargetHandle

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

## `Forma.Resources.GetDependents()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources

List visible direct dependent resource IDs currently referencing this resource.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- Returns `FormaResourcesGetDependentsResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local r = Forma.Resources.GetDependents()
```

## `Forma.Resources.GetMetadata(id)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources

Inspect public manifest version, state, direct dependencies, optional dependencies, and granted capabilities.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `id` → `FormaResourceId` id
- Returns `FormaResourcesGetMetadataResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local r = Forma.Resources.GetMetadata("demo.catalog")
```

## `Forma.Resources.GetOwnedObjects()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources

Inspect live counts of handles, timers, subscriptions, hooks, entities, and UI views owned by the caller.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- Returns `FormaResourcesGetOwnedObjectsResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local r = Forma.Resources.GetOwnedObjects()
```

## `Forma.Resources.Restart(id)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Request an authorized server-side stop and clean restart of a managed resource.

Minimum runtime by role — server 0.7.0

- `id` → `FormaResourceId` id
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local r = Forma.Resources.Restart("demo.shop")
```

## `Forma.Resources.Reload(id)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Reload a managed resource and notify dependents through lifecycle callbacks.

Minimum runtime by role — server 0.7.0

- `id` → `FormaResourceId` id
- Returns `FormaResult`
- Failures blocked, budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Resources.GetCurrent, Resources.GetState, Resources.IsRunning

```lua
local r = Forma.Resources.Reload("demo.shop")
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

## `Forma.Assets.Register(descriptor)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · assets.load

Register a validated cooked asset descriptor with dependencies, fallback, and byte size.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `descriptor` → `FormaAssetDescriptor` descriptor
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Assets.GetInfo, Assets.Load, Assets.Unload

```lua
local r = Forma.Assets.Register(propDesc)
```

## `Forma.Assets.CheckCompatibility(id, kind)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read

Verify cook ABI, platform variant, and asset kind compatibility before loading.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `id` → `FormaAssetId` id
- `kind` → `FormaAssetKind` kind
- Returns `FormaAssetsCheckCompatibilityResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Assets.GetInfo, Assets.Load, Assets.Unload

```lua
local r = Forma.Assets.CheckCompatibility("demo.coupe", "vehicle")
```

## `Forma.Assets.Preload(ids, done)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.load

Asynchronously preload up to 32 catalog assets into resident memory with refcounting.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `ids` → `FormaAssetId[]` ids
- `done` → `FormaAssetsPreloadCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAssetsPreloadResult`
- Completion data `FormaAssetHandle[]`
- Failures budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Assets.GetInfo, Assets.Load, Assets.Unload

```lua
local r = Forma.Assets.Preload(assetList, onPreloaded)
```

## `Forma.Assets.GetProgress(id)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read

Inspect resident load progress [0, 1] and active reference count for a catalog asset.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `id` → `FormaAssetId` id
- Returns `FormaAssetsGetProgressResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Assets.GetInfo, Assets.Load, Assets.Unload

```lua
local r = Forma.Assets.GetProgress("demo.coupe")
```

## `Forma.Assets.GetBudget()`

Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read

Inspect resident asset memory usage, configured budget ceiling, and pinned asset count.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- Returns `FormaAssetsGetBudgetResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Assets.GetInfo, Assets.Load, Assets.Unload

```lua
local r = Forma.Assets.GetBudget()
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

## `Forma.Exports.RegisterVersioned(name, version, callback)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · exports.register

Register a SemVer-versioned synchronous cross-resource export.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `name` → `string` name
- `version` → `string` version
- `callback` → `FormaExportCallback` Non-yielding handler retained by this resource
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Exports.Register, Exports.Unregister, Exports.Call

```lua
local r = Forma.Exports.RegisterVersioned("quote", "1.0.0", onQuote)
```

## `Forma.Exports.List(provider)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · exports.call

Discover registered synchronous and asynchronous exports on a running direct dependency.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `provider` → `FormaResourceId` Exact package ID of a direct resolved dependency
- Returns `FormaExportsListResult`
- Failures budget_exceeded, dependency_failed, invalid_arguments, permission_denied, provider_stopped, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Exports.Register, Exports.Unregister, Exports.Call

```lua
local r = Forma.Exports.List("demo.catalog")
```

## `Forma.Exports.CheckCompatibility(provider, name, requiredRange)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · exports.call

Check whether a direct dependency's versioned export satisfies a SemVer range.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `provider` → `FormaResourceId` Exact package ID of a direct resolved dependency
- `name` → `string` name
- `requiredRange` → `string` required range
- Returns `FormaExportsCheckCompatibilityResult`
- Failures budget_exceeded, dependency_failed, invalid_arguments, missing_export, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Exports.Register, Exports.Unregister, Exports.Call

```lua
local r = Forma.Exports.CheckCompatibility("demo.catalog", "quote", "^1.0.0")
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
- Related Config.Has, Config.List, Config.OnReload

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
- Related Config.Get, Config.List, Config.OnReload

```lua
if Forma.Config.Has("game.limit").data then Forma.Log.Info("Configured") end
```

## `Forma.Config.List()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · config.read

List visible configuration keys in byte order for the calling resource and role.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- Returns `FormaConfigListResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Config.Get, Config.Has, Config.OnReload

```lua
local r = Forma.Config.List()
```

## `Forma.Config.OnReload(callback)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · config.read

Observe dynamic operator configuration reloads affecting visible resource keys.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `callback` → `FormaConfigReloadCallback` Non-yielding handler retained by this resource
- Returns `FormaConfigOnReloadResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Config.Get, Config.Has, Config.List

```lua
local r = Forma.Config.OnReload(onCfgReload)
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
- Related Permissions.HasRole

```lua
local canBuild = Forma.Permissions.Has("world.build")
```

## `Forma.Permissions.HasRole(role, player)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · permissions.check

Check whether the subject player holds an operator-assigned named administrative or gameplay role.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `role` → `string` role
- `player?` → `FormaPlayerId` Participant in the current instance (default nil)
- Returns `FormaPermissionsHasRoleResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Permissions.Has

```lua
local r = Forma.Permissions.HasRole("moderator", playerId)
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
- Related Debug.GetMetrics, Debug.InspectEntity, Debug.Profile

```lua
Forma.Debug.Trace("round.score",42)
```

## `Forma.Debug.GetMetrics()`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · debug.trace

Inspect CPU tick microseconds, memory usage, and active handles/timers/subscriptions for the calling resource.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- Returns `FormaDebugGetMetricsResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Debug.Trace, Debug.InspectEntity, Debug.Profile

```lua
local r = Forma.Debug.GetMetrics()
```

## `Forma.Debug.InspectEntity(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · debug.trace

Read diagnostic entity snapshot including attached component kinds, tags, and network ID when Developer Mode permits.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaDebugInspectEntityResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Debug.Trace, Debug.GetMetrics, Debug.Profile

```lua
local r = Forma.Debug.InspectEntity(entity)
```

## `Forma.Debug.Profile(label, durationMicros)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · debug.trace

Record a bounded developer profiling sample visible to authorized Developer Mode diagnostics.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `label` → `string` label
- `durationMicros` → `integer` duration micros
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Debug.Trace, Debug.GetMetrics, Debug.InspectEntity

```lua
local r = Forma.Debug.Profile("path.update", 180)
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
Overload `fun(event: "player.ready", filter: FormaEventFilter, callback: FormaPlayerReadyEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "player.team", filter: FormaEventFilter, callback: FormaPlayerTeamEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "player.frozen", filter: FormaEventFilter, callback: FormaPlayerFrozenEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "character.despawned", filter: FormaEventFilter, callback: FormaCharacterDespawnedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "character.cloned", filter: FormaEventFilter, callback: FormaCharacterClonedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "entity.ownership", filter: FormaEventFilter, callback: FormaEntityOwnershipEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "entity.cloned", filter: FormaEventFilter, callback: FormaEntityClonedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "physics.constraintbroken", filter: FormaEventFilter, callback: FormaPhysicsConstraintbrokenEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.door", filter: FormaEventFilter, callback: FormaVehicleDoorEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.window", filter: FormaEventFilter, callback: FormaVehicleWindowEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.lights", filter: FormaEventFilter, callback: FormaVehicleLightsEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.trailer", filter: FormaEventFilter, callback: FormaVehicleTrailerEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.handling", filter: FormaEventFilter, callback: FormaVehicleHandlingEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "vehicle.visuals", filter: FormaEventFilter, callback: FormaVehicleVisualsEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "health.incapacitated", filter: FormaEventFilter, callback: FormaHealthIncapacitatedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "health.revived", filter: FormaEventFilter, callback: FormaHealthRevivedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "status.applied", filter: FormaEventFilter, callback: FormaStatusAppliedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "status.removed", filter: FormaEventFilter, callback: FormaStatusRemovedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "status.expired", filter: FormaEventFilter, callback: FormaStatusExpiredEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "weapon.holstered", filter: FormaEventFilter, callback: FormaWeaponHolsteredEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "weapon.projectileimpact", filter: FormaEventFilter, callback: FormaWeaponProjectileimpactEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "weapon.meleehit", filter: FormaEventFilter, callback: FormaWeaponMeleehitEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "input.device", filter: FormaEventFilter, callback: FormaInputDeviceEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "camera.mode", filter: FormaEventFilter, callback: FormaCameraModeEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "weather.lightning", filter: FormaEventFilter, callback: FormaWeatherLightningEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "environment.calendar", filter: FormaEventFilter, callback: FormaEnvironmentCalendarEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "audio.zone", filter: FormaEventFilter, callback: FormaAudioZoneEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "voice.channel", filter: FormaEventFilter, callback: FormaVoiceChannelEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "voice.muted", filter: FormaEventFilter, callback: FormaVoiceMutedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "instance.created", filter: FormaEventFilter, callback: FormaInstanceCreatedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "instance.destroyed", filter: FormaEventFilter, callback: FormaInstanceDestroyedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "server.maintenance", filter: FormaEventFilter, callback: FormaServerMaintenanceEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "server.moderation", filter: FormaEventFilter, callback: FormaServerModerationEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "resource.reloaded", filter: FormaEventFilter, callback: FormaResourceReloadedEventCallback): FormaNativeEventsSubscribeResult`
Overload `fun(event: "travel.cancelled", filter: FormaEventFilter, callback: FormaTravelCancelledEventCallback): FormaNativeEventsSubscribeResult`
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
Overload `fun(target: "connection.decide", priority: integer, filter: FormaHookFilter, callback: FormaConnectionDecidePlanner): FormaHooksBeforeResult`
Overload `fun(target: "server.kick", priority: integer, filter: FormaHookFilter, callback: FormaServerKickPlanner): FormaHooksBeforeResult`
Overload `fun(target: "server.announce", priority: integer, filter: FormaHookFilter, callback: FormaServerAnnouncePlanner): FormaHooksBeforeResult`
Overload `fun(target: "health.incapacitate", priority: integer, filter: FormaHookFilter, callback: FormaHealthIncapacitatePlanner): FormaHooksBeforeResult`
Overload `fun(target: "status.apply", priority: integer, filter: FormaHookFilter, callback: FormaStatusApplyPlanner): FormaHooksBeforeResult`
Overload `fun(target: "vehicle.handling", priority: integer, filter: FormaHookFilter, callback: FormaVehicleHandlingPlanner): FormaHooksBeforeResult`
Overload `fun(target: "vehicle.repair", priority: integer, filter: FormaHookFilter, callback: FormaVehicleRepairPlanner): FormaHooksBeforeResult`
Overload `fun(target: "weapon.projectile", priority: integer, filter: FormaHookFilter, callback: FormaWeaponProjectilePlanner): FormaHooksBeforeResult`
Overload `fun(target: "weather.change", priority: integer, filter: FormaHookFilter, callback: FormaWeatherChangePlanner): FormaHooksBeforeResult`
Overload `fun(target: "environment.calendar", priority: integer, filter: FormaHookFilter, callback: FormaEnvironmentCalendarPlanner): FormaHooksBeforeResult`
Overload `fun(target: "instance.move", priority: integer, filter: FormaHookFilter, callback: FormaInstanceMovePlanner): FormaHooksBeforeResult`
Overload `fun(target: "travel.request", priority: integer, filter: FormaHookFilter, callback: FormaTravelRequestPlanner): FormaHooksBeforeResult`
Overload `fun(target: "entity.ownership", priority: integer, filter: FormaHookFilter, callback: FormaEntityOwnershipPlanner): FormaHooksBeforeResult`
Overload `fun(target: "physics.constraint", priority: integer, filter: FormaHookFilter, callback: FormaPhysicsConstraintPlanner): FormaHooksBeforeResult`
Overload `fun(target: "resource.reload", priority: integer, filter: FormaHookFilter, callback: FormaResourceReloadPlanner): FormaHooksBeforeResult`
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
Overload `fun(target: "connection.decide", priority: integer, filter: FormaHookFilter, callback: FormaConnectionDecideObserver): FormaHooksAfterResult`
Overload `fun(target: "server.kick", priority: integer, filter: FormaHookFilter, callback: FormaServerKickObserver): FormaHooksAfterResult`
Overload `fun(target: "server.announce", priority: integer, filter: FormaHookFilter, callback: FormaServerAnnounceObserver): FormaHooksAfterResult`
Overload `fun(target: "health.incapacitate", priority: integer, filter: FormaHookFilter, callback: FormaHealthIncapacitateObserver): FormaHooksAfterResult`
Overload `fun(target: "status.apply", priority: integer, filter: FormaHookFilter, callback: FormaStatusApplyObserver): FormaHooksAfterResult`
Overload `fun(target: "vehicle.handling", priority: integer, filter: FormaHookFilter, callback: FormaVehicleHandlingObserver): FormaHooksAfterResult`
Overload `fun(target: "vehicle.repair", priority: integer, filter: FormaHookFilter, callback: FormaVehicleRepairObserver): FormaHooksAfterResult`
Overload `fun(target: "weapon.projectile", priority: integer, filter: FormaHookFilter, callback: FormaWeaponProjectileObserver): FormaHooksAfterResult`
Overload `fun(target: "weather.change", priority: integer, filter: FormaHookFilter, callback: FormaWeatherChangeObserver): FormaHooksAfterResult`
Overload `fun(target: "environment.calendar", priority: integer, filter: FormaHookFilter, callback: FormaEnvironmentCalendarObserver): FormaHooksAfterResult`
Overload `fun(target: "instance.move", priority: integer, filter: FormaHookFilter, callback: FormaInstanceMoveObserver): FormaHooksAfterResult`
Overload `fun(target: "travel.request", priority: integer, filter: FormaHookFilter, callback: FormaTravelRequestObserver): FormaHooksAfterResult`
Overload `fun(target: "entity.ownership", priority: integer, filter: FormaHookFilter, callback: FormaEntityOwnershipObserver): FormaHooksAfterResult`
Overload `fun(target: "physics.constraint", priority: integer, filter: FormaHookFilter, callback: FormaPhysicsConstraintObserver): FormaHooksAfterResult`
Overload `fun(target: "resource.reload", priority: integer, filter: FormaHookFilter, callback: FormaResourceReloadObserver): FormaHooksAfterResult`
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
Overload `fun(target: "server.kick", filter: FormaHookFilter, callback: FormaServerKickPlanner): FormaHooksReplaceResult`
Overload `fun(target: "server.announce", filter: FormaHookFilter, callback: FormaServerAnnouncePlanner): FormaHooksReplaceResult`
Overload `fun(target: "health.incapacitate", filter: FormaHookFilter, callback: FormaHealthIncapacitatePlanner): FormaHooksReplaceResult`
Overload `fun(target: "status.apply", filter: FormaHookFilter, callback: FormaStatusApplyPlanner): FormaHooksReplaceResult`
Overload `fun(target: "vehicle.handling", filter: FormaHookFilter, callback: FormaVehicleHandlingPlanner): FormaHooksReplaceResult`
Overload `fun(target: "vehicle.repair", filter: FormaHookFilter, callback: FormaVehicleRepairPlanner): FormaHooksReplaceResult`
Overload `fun(target: "weapon.projectile", filter: FormaHookFilter, callback: FormaWeaponProjectilePlanner): FormaHooksReplaceResult`
Overload `fun(target: "weather.change", filter: FormaHookFilter, callback: FormaWeatherChangePlanner): FormaHooksReplaceResult`
Overload `fun(target: "instance.move", filter: FormaHookFilter, callback: FormaInstanceMovePlanner): FormaHooksReplaceResult`
Overload `fun(target: "travel.request", filter: FormaHookFilter, callback: FormaTravelRequestPlanner): FormaHooksReplaceResult`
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
- Related IK.ClearTarget, IK.SetHeadTracking, IK.SetPoseLayer

```lua
local result = Forma.IK.SetTarget(bot,{chain="gaze",target=point,weight=0.7})
```

## `Forma.IK.ClearTarget(entity, chain)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control

Clear an active procedural IK target for a specific skeleton chain.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `chain` → `FormaIKChain` chain
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related IK.SetTarget, IK.SetHeadTracking, IK.SetPoseLayer

```lua
local r = Forma.IK.ClearTarget(entity, "rightHand")
```

## `Forma.IK.SetHeadTracking(entity, config)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control

Configure procedural head and gaze tracking toward a world target with angular clamping.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `config` → `FormaHeadTrackConfig` config
- Returns `FormaIKSetHeadTrackingResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related IK.SetTarget, IK.ClearTarget, IK.SetPoseLayer

```lua
local r = Forma.IK.SetHeadTracking(entity, headCfg)
```

## `Forma.IK.SetPoseLayer(entity, layer)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control

Apply a procedural pose blend layer on a compatible rig.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `layer` → `FormaPoseLayer` layer
- Returns `FormaIKSetPoseLayerResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related IK.SetTarget, IK.ClearTarget, IK.SetHeadTracking

```lua
local r = Forma.IK.SetPoseLayer(entity, poseLayer)
```

## `Forma.IK.ResetPose(entity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control

Reset all active procedural IK targets, head tracking, and pose layers owned by the caller.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related IK.SetTarget, IK.ClearTarget, IK.SetHeadTracking

```lua
local r = Forma.IK.ResetPose(entity)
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
Overload `fun(entity: FormaEntityHandle, kind: "transform", config: FormaTransformComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "physicsConstraint", config: FormaConstraintComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "animation", config: FormaAnimationComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "damageReceiver", config: FormaDamageReceiverComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "inventoryAttachment", config: FormaInventoryAttachmentComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "equipmentAttachment", config: FormaEquipmentAttachmentComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "vehicleSeat", config: FormaVehicleSeatComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "wheel", config: FormaWheelComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "socket", config: FormaSocketComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "worldUI", config: FormaWorldUIComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "decal", config: FormaDecalComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "replicatedState", config: FormaReplicatedStateComponent): FormaComponentsAddResult`
Overload `fun(entity: FormaEntityHandle, kind: "scriptData", config: FormaScriptDataComponent): FormaComponentsAddResult`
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
Overload `fun(component: FormaComponentHandle, kind: "transform", change: FormaTransformComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "physicsConstraint", change: FormaPhysicsConstraintComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "animation", change: FormaAnimationComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "damageReceiver", change: FormaDamageReceiverComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "inventoryAttachment", change: FormaInventoryAttachmentComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "equipmentAttachment", change: FormaEquipmentAttachmentComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "vehicleSeat", change: FormaVehicleSeatComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "wheel", change: FormaWheelComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "socket", change: FormaSocketComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "worldUI", change: FormaWorldUIComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "decal", change: FormaDecalComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "replicatedState", change: FormaReplicatedStateComponentChange): FormaComponentsUpdateResult`
Overload `fun(component: FormaComponentHandle, kind: "scriptData", change: FormaScriptDataComponentChange): FormaComponentsUpdateResult`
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

## `Forma.Components.SetEnabled(component, enabled, revision)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add

Enable or disable a dynamic component with revision validation.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `component` → `FormaComponentHandle` component
- `enabled` → `boolean` enabled
- `revision` → `integer` revision
- Returns `FormaComponentsSetEnabledResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Components.Add, Components.Remove, Components.List

```lua
local r = Forma.Components.SetEnabled(comp, false, 1)
```

## `Forma.Components.Reset(component)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add

Reset a dynamic component to its registered default configuration.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `component` → `FormaComponentHandle` component
- Returns `FormaComponentsResetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Components.Add, Components.Remove, Components.List

```lua
local r = Forma.Components.Reset(comp)
```

## `Forma.Components.Serialize(component)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.read

Serialize approved portable state of a dynamic component.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `component` → `FormaComponentHandle` component
- Returns `FormaComponentsSerializeResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Components.Add, Components.Remove, Components.List

```lua
local r = Forma.Components.Serialize(comp)
```

## `Forma.Components.GetRules(kind)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · components.read

Inspect coexistence rules, required dependencies, and allowed parent traits for a component kind.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `kind` → `FormaComponentKind` kind
- Returns `FormaComponentsGetRulesResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Components.Add, Components.Remove, Components.List

```lua
local r = Forma.Components.GetRules("light")
```

## `Forma.Tags.Get(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

List visible registered tags without duplicates in lexical order.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaTagsGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Tags.Add, Tags.Remove, Tags.Has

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
- Related Tags.Get, Tags.Remove, Tags.Has

```lua
local result = Forma.Tags.Add(gate,"demo.open")
```

## `Forma.Tags.Remove(entity, tag)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit

Remove an existing tag from an owned or authorized entity.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `tag` → `string` tag
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Tags.Get, Tags.Add, Tags.Has

```lua
local r = Forma.Tags.Remove(entity, "interactable")
```

## `Forma.Tags.Has(entity, tag)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Check whether an entity currently carries the specified tag.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `tag` → `string` tag
- Returns `FormaTagsHasResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Tags.Get, Tags.Add, Tags.Remove

```lua
local r = Forma.Tags.Has(entity, "interactable")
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
- Related Weather.SetPreset, Weather.RegisterZone, Weather.GetLocalState

```lua
local result = Forma.Weather.Transition(storm,3000)
```

## `Forma.Weather.SetPreset(preset, dynamic)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control

Apply a named weather preset and toggle dynamic weather progression.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `preset` → `string` preset
- `dynamic` → `boolean` dynamic
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weather.Transition, Weather.RegisterZone, Weather.GetLocalState

```lua
local r = Forma.Weather.SetPreset("storm", true)
```

## `Forma.Weather.RegisterZone(zone)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control

Register a localized weather volume with priority over global weather.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `zone` → `FormaWeatherZone` zone
- Returns `FormaWeatherRegisterZoneResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weather.Transition, Weather.SetPreset, Weather.GetLocalState

```lua
local r = Forma.Weather.RegisterZone(fogZone)
```

## `Forma.Weather.GetLocalState(position)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · world.read

Query effective weather, temperature, wetness, snow accumulation, and surface condition at a world point.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `position` → `FormaVector3` World point in metres
- Returns `FormaWeatherGetLocalStateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Weather.Transition, Weather.SetPreset, Weather.RegisterZone

```lua
local r = Forma.Weather.GetLocalState(pos)
```

## `Forma.Weather.TriggerLightning(position, intensity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control

Trigger a synchronized lightning flash and thunder audio cue near position.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `position` → `FormaVector3` World point in metres
- `intensity` → `number` intensity
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weather.Transition, Weather.SetPreset, Weather.RegisterZone

```lua
local r = Forma.Weather.TriggerLightning(pos, 0.8)
```

## `Forma.Lighting.Apply(state)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control

Lease ambient and sun controls within authored limits. Local accessibility luminance limits remain effective.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `state` → `FormaLightState` state
- Returns `FormaLightingApplyResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Unsubscribe or release on owner stop, target loss or map exit. Restore prior valid state.
- Related Lighting.CreateLight, Lighting.UpdateLight, Lighting.DestroyLight

```lua
local result = Forma.Lighting.Apply(dusk)
```

## `Forma.Lighting.CreateLight(light)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · environment.control

Create a bounded point, spot, or area light with color, intensity, radius, temperature, and shadow settings.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `light` → `FormaDynamicLight` light
- Returns `FormaLightingCreateLightResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Lighting.Apply, Lighting.UpdateLight, Lighting.DestroyLight

```lua
local r = Forma.Lighting.CreateLight(spotCfg)
```

## `Forma.Lighting.UpdateLight(handle, light)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · environment.control

Update intensity, color, radius, temperature, or pose of a dynamic light handle.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `handle` → `FormaLightHandle` handle
- `light` → `FormaDynamicLight` light
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Lighting.Apply, Lighting.CreateLight, Lighting.DestroyLight

```lua
local r = Forma.Lighting.UpdateLight(lightHandle, spotCfg)
```

## `Forma.Lighting.DestroyLight(handle)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · environment.control

Destroy a caller-owned dynamic light handle.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `handle` → `FormaLightHandle` handle
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Lighting.Apply, Lighting.CreateLight, Lighting.UpdateLight

```lua
local r = Forma.Lighting.DestroyLight(lightHandle)
```

## `Forma.Streaming.GetRegion(region)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, client, server · local · world.read

Return availability and bounds for a visible region in the current epoch without requesting content.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `region` → `string` region
- Returns `FormaStreamingGetRegionResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Streaming.Request, Streaming.List, Streaming.PreloadArea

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
- Related Streaming.GetRegion, Streaming.List, Streaming.PreloadArea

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
- Related Streaming.GetRegion, Streaming.Request, Streaming.PreloadArea

```lua
local result = Forma.Streaming.List(12)
```

## `Forma.Streaming.PreloadArea(center, radius, done)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · streaming.load

Preload World Partition cells covering a spherical radius around center metres.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `center` → `FormaVector3` center
- `radius` → `number` Interaction range in metres, greater than zero and at most ten
- `done` → `FormaStreamingPreloadAreaCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStreamingPreloadAreaResult`
- Completion data `FormaStreamingProgress`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Streaming.GetRegion, Streaming.Request, Streaming.List

```lua
local r = Forma.Streaming.PreloadArea(pos, 150, onLoaded)
```

## `Forma.Streaming.GetProgress(region)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, client, server · local · world.read

Inspect cell streaming progress and readiness for a named region.

Minimum runtime by role — standalone 0.9.0, client 0.9.0, server 0.9.0

- `region` → `string` region
- Returns `FormaStreamingGetProgressResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Streaming.GetRegion, Streaming.Request, Streaming.List

```lua
local r = Forma.Streaming.GetProgress("harbor")
```

## `Forma.Streaming.SetDataLayer(layer, active, done)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · streaming.load

Activate or deactivate an approved World Partition data layer.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `layer` → `string` layer
- `active` → `boolean` active
- `done` → `FormaStreamingSetDataLayerCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStreamingSetDataLayerResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Streaming.GetRegion, Streaming.Request, Streaming.List

```lua
local r = Forma.Streaming.SetDataLayer("festival", true, onLayer)
```

## `Forma.Streaming.LoadSublevel(sublevel, pose, done)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · streaming.load

Stream in an approved map sublevel at a validated transform.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `sublevel` → `string` sublevel
- `pose` → `FormaTransform` World transform in metres and degrees
- `done` → `FormaStreamingLoadSublevelCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStreamingLoadSublevelResult`
- Completion data `string`
- Failures budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Streaming.GetRegion, Streaming.Request, Streaming.List

```lua
local r = Forma.Streaming.LoadSublevel("sub.vault", pose, onSub)
```

## `Forma.Streaming.UnloadSublevel(sublevel)`

Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · streaming.load

Unload a previously loaded sublevel after evacuating dynamic tokens.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `sublevel` → `string` sublevel
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Streaming.GetRegion, Streaming.Request, Streaming.List

```lua
local r = Forma.Streaming.UnloadSublevel("sub.vault")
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
- Related Interiors.Configure

```lua
local result = Forma.Interiors.Enter(actor,"museum","entry", function(r) if not r.success then return end end)
```

## `Forma.Interiors.Configure(config)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · interiors.control

Enable, disable, or select an approved variant for an authored interior.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `config` → `FormaInteriorConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interiors.Enter

```lua
local r = Forma.Interiors.Configure({interior="apt.01",enabled=true,variant="modern"})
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

## `Forma.Math.Lerp(a, b, alpha, easing)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Interpolate between two finite numbers using a named easing curve.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `a` → `number` a
- `b` → `number` b
- `alpha` → `number` alpha
- `easing` → `FormaEasing` easing
- Returns `FormaMathLerpResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.Lerp(0, 10, 0.5, "smoothstep")
```

## `Forma.Math.Slerp(a, b, alpha)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Spherically interpolate between two unit quaternions along the shortest arc.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `a` → `FormaQuaternion` a
- `b` → `FormaQuaternion` b
- `alpha` → `number` alpha
- Returns `FormaMathSlerpResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.Slerp(qA, qB, 0.5)
```

## `Forma.Math.LookAt(origin, target, up)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Compute a world rotator facing from origin toward target with a reference up vector.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `origin` → `FormaVector3` origin
- `target` → `FormaVector3` target
- `up` → `FormaVector3` up
- Returns `FormaMathLookAtResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.LookAt(fromPos, toPos, {x=0,y=0,z=1})
```

## `Forma.Math.ToQuaternion(rotation)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Convert a pitch/yaw/roll degree rotator to a unit quaternion.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `rotation` → `FormaRotation` rotation
- Returns `FormaMathToQuaternionResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.ToQuaternion({pitch=0,yaw=90,roll=0})
```

## `Forma.Math.ToRotator(quaternion)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Convert a unit quaternion to a pitch/yaw/roll degree rotator.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `quaternion` → `FormaQuaternion` quaternion
- Returns `FormaMathToRotatorResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.ToRotator({x=0,y=0,z=0,w=1})
```

## `Forma.Math.ComposeTransform(parent, child)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Compose a parent transform with a local child transform in right-handed Z-up metres.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `parent` → `FormaTransform` parent
- `child` → `FormaTransform` child
- Returns `FormaMathComposeTransformResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.ComposeTransform(parentPose, childPose)
```

## `Forma.Math.InvertTransform(transform)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Invert a non-degenerate transform with nonzero scale components.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `transform` → `FormaTransform` transform
- Returns `FormaMathInvertTransformResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.InvertTransform(pose)
```

## `Forma.Math.Project(value, onto)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Project a 3D vector onto a nonzero direction vector.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `value` → `FormaVector3` value
- `onto` → `FormaVector3` onto
- Returns `FormaMathProjectResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.Project(vel, slopeDir)
```

## `Forma.Math.Reflect(value, normal)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Reflect an incident 3D vector across a unit surface normal.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `value` → `FormaVector3` value
- `normal` → `FormaVector3` normal
- Returns `FormaMathReflectResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.Reflect(vel, {x=0,y=0,z=1})
```

## `Forma.Math.RayIntersectPlane(ray, plane)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Compute forward intersection of a ray with an infinite plane.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `ray` → `FormaRay` ray
- `plane` → `FormaPlane` plane
- Returns `FormaMathRayIntersectPlaneResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.RayIntersectPlane(ray, plane)
```

## `Forma.Math.RayIntersectSphere(ray, sphere)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Compute nearest forward intersection of a ray with a bounding sphere.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `ray` → `FormaRay` ray
- `sphere` → `FormaSphere` sphere
- Returns `FormaMathRayIntersectSphereResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.RayIntersectSphere(ray, sphere)
```

## `Forma.Math.BoundsIntersect(a, b)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Test whether two axis-aligned bounding boxes overlap.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `a` → `FormaBounds` a
- `b` → `FormaBounds` b
- Returns `FormaMathBoundsIntersectResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.BoundsIntersect(boxA, boxB)
```

## `Forma.Math.EvaluateCurve(curve, time)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Evaluate a keyframed numeric curve at the given time parameter.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `curve` → `FormaCurve` curve
- `time` → `number` time
- Returns `FormaMathEvaluateCurveResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.EvaluateCurve(torqueCurve, 0.5)
```

## `Forma.Math.EvaluateGradient(gradient, position)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Evaluate a normalized color gradient at position in [0, 1].

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `gradient` → `FormaGradient` gradient
- `position` → `number` World point in metres
- Returns `FormaMathEvaluateGradientResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.EvaluateGradient(heatGradient, 0.75)
```

## `Forma.Math.SeededRandom(seed, stream)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read

Generate a deterministic pseudorandom sample and next seed from an integer seed and stream.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `seed` → `integer` seed
- `stream` → `integer` stream
- Returns `FormaMathSeededRandomResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Math.Distance, Math.Normalize, Math.Convert

```lua
local r = Forma.Math.SeededRandom(42, 1)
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
- Related VehicleHandling.Apply, VehicleHandling.GetProperty, VehicleHandling.SetProperty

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
- Related VehicleHandling.Get, VehicleHandling.GetProperty, VehicleHandling.SetProperty

```lua
local result = Forma.VehicleHandling.Apply(taxi,"demo.touring",tune)
```

## `Forma.VehicleHandling.GetProperty(vehicle, property)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Read a single numeric handling property from an active vehicle.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `property` → `FormaHandlingProperty` property
- Returns `FormaVehicleHandlingGetPropertyResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related VehicleHandling.Get, VehicleHandling.Apply, VehicleHandling.SetProperty

```lua
local r = Forma.VehicleHandling.GetProperty(veh, "suspensionStiffness")
```

## `Forma.VehicleHandling.SetProperty(vehicle, property, value)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune

Update a single bounded vehicle handling property independently within cooked safety limits.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `property` → `FormaHandlingProperty` property
- `value` → `number` value
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related VehicleHandling.Get, VehicleHandling.Apply, VehicleHandling.GetProperty

```lua
local r = Forma.VehicleHandling.SetProperty(veh, "suspensionStiffness", 42000)
```

## `Forma.VehicleHandling.Reset(vehicle)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune

Restore a vehicle's handling profile to its cooked factory baseline.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- Returns `FormaVehicleHandlingResetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related VehicleHandling.Get, VehicleHandling.Apply, VehicleHandling.GetProperty

```lua
local r = Forma.VehicleHandling.Reset(veh)
```

## `Forma.VehicleHandling.Validate(asset, tuning)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Validate a candidate handling configuration against the vehicle asset's cooked safety bounds.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `asset` → `FormaAssetId` asset
- `tuning` → `FormaHandling` tuning
- Returns `FormaVehicleHandlingValidateResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related VehicleHandling.Get, VehicleHandling.Apply, VehicleHandling.GetProperty

```lua
local r = Forma.VehicleHandling.Validate("demo.coupe", tuning)
```

## `Forma.VehicleHandling.ApplyMarineProfile(vehicle, profile)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune

Apply marine buoyancy, thrust, rudder, and hull drag tuning to a boat vehicle.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `profile` → `FormaMarineHandling` profile
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related VehicleHandling.Get, VehicleHandling.Apply, VehicleHandling.GetProperty

```lua
local r = Forma.VehicleHandling.ApplyMarineProfile(boat, marineCfg)
```

## `Forma.VehicleHandling.ApplyAircraftProfile(vehicle, profile)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune

Apply fixed-wing lift, drag, thrust, control surface, and stall tuning to an aircraft.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `profile` → `FormaAircraftHandling` profile
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related VehicleHandling.Get, VehicleHandling.Apply, VehicleHandling.GetProperty

```lua
local r = Forma.VehicleHandling.ApplyAircraftProfile(plane, airCfg)
```

## `Forma.VehicleHandling.ApplyRotorcraftProfile(vehicle, profile)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune

Apply rotor RPM, collective, cyclic, tail rotor, and hover assist tuning to a helicopter.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `profile` → `FormaRotorcraftHandling` profile
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related VehicleHandling.Get, VehicleHandling.Apply, VehicleHandling.GetProperty

```lua
local r = Forma.VehicleHandling.ApplyRotorcraftProfile(heli, rotorCfg)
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
- Related MapUI.Route, MapUI.ConfigureMinimap, MapUI.RemovePin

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
- Related MapUI.Pin, MapUI.ConfigureMinimap, MapUI.RemovePin

```lua
local result = Forma.MapUI.Route({gate,terminal})
```

## `Forma.MapUI.ConfigureMinimap(config)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers

Configure minimap visibility, zoom level, rotation mode, and optional custom map overlay.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `config` → `FormaMinimapConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related MapUI.Pin, MapUI.Route, MapUI.RemovePin

```lua
local r = Forma.MapUI.ConfigureMinimap(miniCfg)
```

## `Forma.MapUI.RemovePin(pin)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers

Remove a previously created custom map marker pin.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `pin` → `FormaSubscriptionHandle` pin
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related MapUI.Pin, MapUI.Route, MapUI.ConfigureMinimap

```lua
local r = Forma.MapUI.RemovePin(pinHandle)
```

## `Forma.MapUI.SetWaypoint(position, label)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers

Set the player's active navigation destination waypoint.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `position` → `FormaVector3` World point in metres
- `label` → `string` label
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related MapUI.Pin, MapUI.Route, MapUI.ConfigureMinimap

```lua
local r = Forma.MapUI.SetWaypoint(destPos, "Airport")
```

## `Forma.MapUI.ClearRoute()`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers

Clear the active caller-owned GPS route and waypoint overlay.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related MapUI.Pin, MapUI.Route, MapUI.ConfigureMinimap

```lua
local r = Forma.MapUI.ClearRoute()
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
- Related Cinematics.PlaySpline, Cinematics.Stop

```lua
local result = Forma.Cinematics.Play(shot,"demo.intro", function(r) if not r.success then return end end)
```

## `Forma.Cinematics.PlaySpline(camera, spline, done)`

Proposal · proposed · native pending · cinematics · 0.9.0 · standalone, client · presentation · cinematics.play

Animate a camera along a spline path with easing and optional look-at tracking.

Minimum runtime by role — standalone 0.9.0, client 0.9.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `spline` → `FormaSplineCamera` spline
- `done` → `FormaCinematicsPlaySplineCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCinematicsPlaySplineResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Cinematics.Play, Cinematics.Stop

```lua
local r = Forma.Cinematics.PlaySpline(cam, splinePath, onDone)
```

## `Forma.Cinematics.Stop(task)`

Proposal · proposed · native pending · cinematics · 0.9.0 · standalone, client · presentation · cinematics.play

Stop an active cinematic sequence and restore the prior camera view.

Minimum runtime by role — standalone 0.9.0, client 0.9.0

- `task` → `FormaTaskHandle` Outstanding operation owned by the caller
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Cinematics.Play, Cinematics.PlaySpline

```lua
local r = Forma.Cinematics.Stop(cinTask)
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
- Related Media.Control, Media.GetState, Media.SetSubtitles

```lua
local result = Forma.Media.Play("demo.trailer",{surface=display}, function(r) if not r.success then return end end)
```

## `Forma.Media.Control(task, patch)`

Proposal · proposed · native pending · media · 0.9.0 · standalone, client · presentation · media.play

Pause, resume, seek, adjust volume, or toggle looping on an active approved media playback task.

Minimum runtime by role — standalone 0.9.0, client 0.9.0

- `task` → `FormaTaskHandle` Outstanding operation owned by the caller
- `patch` → `FormaMediaPatch` patch
- Returns `FormaMediaControlResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Media.Play, Media.GetState, Media.SetSubtitles

```lua
local r = Forma.Media.Control(mediaTask, {paused=true})
```

## `Forma.Media.GetState(task)`

Proposal · proposed · native pending · media · 0.9.0 · standalone, client · presentation · media.play

Snapshot current position, duration, pause state, and gain of an active media playback task.

Minimum runtime by role — standalone 0.9.0, client 0.9.0

- `task` → `FormaTaskHandle` Outstanding operation owned by the caller
- Returns `FormaMediaGetStateResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Media.Play, Media.Control, Media.SetSubtitles

```lua
local r = Forma.Media.GetState(mediaTask)
```

## `Forma.Media.SetSubtitles(task, track)`

Proposal · proposed · native pending · media · 0.9.0 · standalone, client · presentation · media.play

Select or disable a packaged subtitle track for an active media playback task.

Minimum runtime by role — standalone 0.9.0, client 0.9.0

- `task` → `FormaTaskHandle` Outstanding operation owned by the caller
- `track` → `string` track
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Media.Play, Media.Control, Media.GetState

```lua
local r = Forma.Media.SetSubtitles(mediaTask, "en")
```

## `Forma.Media.Sync(surfaceEntity, clip, positionSeconds)`

Proposal · proposed · native pending · media · 0.9.0 · standalone, server · authority · media.play

Broadcast an authoritative playback timestamp for synchronized local media on a world display surface.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `surfaceEntity` → `FormaEntityHandle` surface entity
- `clip` → `FormaAssetId` clip
- `positionSeconds` → `number` position seconds
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Media.Play, Media.Control, Media.GetState

```lua
local r = Forma.Media.Sync(screenEnt, "demo.trailer", 12.5)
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

## `Forma.Storage.Exists(key, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read

Check whether a scoped storage key currently exists without transferring its full payload.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `key` → `FormaKey` key
- `done` → `FormaStorageExistsCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageExistsResult`
- Completion data `boolean`
- Failures budget_exceeded, cancelled, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local r = Forma.Storage.Exists(key, onExists)
```

## `Forma.Storage.BatchRead(keys, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read

Read up to 64 scoped storage keys in a single bounded batch.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `keys` → `FormaKey[]` keys
- `done` → `FormaStorageBatchReadCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageBatchReadResult`
- Completion data `FormaBatchReadResult[]`
- Failures budget_exceeded, cancelled, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local r = Forma.Storage.BatchRead(keyList, onBatch)
```

## `Forma.Storage.BatchWrite(writes, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write

Write up to 64 revision-checked scoped storage entries in one batch.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `writes` → `FormaWrite[]` One to 64 distinct conditional replacements in one partition
- `done` → `FormaStorageBatchWriteCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageBatchWriteResult`
- Completion data `integer[]`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local r = Forma.Storage.BatchWrite(writeList, onWritten)
```

## `Forma.Storage.Increment(key, delta, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write

Atomically add a finite numeric delta to a numeric storage key and return the updated record.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `key` → `FormaKey` key
- `delta` → `number` delta
- `done` → `FormaStorageIncrementCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageIncrementResult`
- Completion data `FormaRecord`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, type_mismatch, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local r = Forma.Storage.Increment(balKey, 100, onInc)
```

## `Forma.Storage.CompareAndSwap(write, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write

Atomically replace a storage key only when its stored revision equals write.revision.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `write` → `FormaWrite` Conditional replacement with expected revision, zero for creation
- `done` → `FormaStorageCompareAndSwapCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageCompareAndSwapResult`
- Completion data `FormaRecord`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local r = Forma.Storage.CompareAndSwap(writeOp, onCas)
```

## `Forma.Storage.SetExpiry(key, ttlSeconds, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write

Attach a time-to-live expiration in seconds to a session or temporary storage key.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `key` → `FormaKey` key
- `ttlSeconds` → `integer` ttl seconds
- `done` → `FormaStorageSetExpiryCallback` One completion on the owning game thread unless the state stops
- Returns `FormaStorageSetExpiryResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local r = Forma.Storage.SetExpiry(tempKey, 3600, onTtl)
```

## `Forma.Storage.Watch(scope, prefix, callback)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read

Subscribe to revision change notifications under a storage scope and key prefix.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `scope` → `FormaScope` scope
- `prefix` → `string` prefix
- `callback` → `FormaStorageWatchCallback` Non-yielding handler retained by this resource
- Returns `FormaStorageWatchResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, retain durable commits
- Related Storage.Read, Storage.Write, Storage.Transaction

```lua
local r = Forma.Storage.Watch("experience", "bank.", onBankChange)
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
- Related Database.Query, Database.Transaction

```lua
Forma.Database.Execute("scores.top",{limit=5},function(r) if r.success then Forma.Log.Info("Loaded") end end)
```

## `Forma.Database.Query(query, done)`

Proposal · proposed · native pending · database · 0.6.0 · server · server · database.execute

Execute a server-side parameterized database query with named parameter bindings and bounded row count.

Minimum runtime by role — server 0.7.0

- `query` → `FormaDbQuery` query
- `done` → `FormaDatabaseQueryCallback` One completion on the owning game thread unless the state stops
- Returns `FormaDatabaseQueryResult`
- Completion data `FormaDbRow[]`
- Failures budget_exceeded, cancelled, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Database.Execute, Database.Transaction

```lua
local r = Forma.Database.Query(dbQuery, onRows)
```

## `Forma.Database.Transaction(queries, done)`

Proposal · proposed · native pending · database · 0.6.0 · server · server · database.execute

Execute up to 32 parameterized server database statements inside a single atomic transaction.

Minimum runtime by role — server 0.7.0

- `queries` → `FormaDbQuery[]` queries
- `done` → `FormaDatabaseTransactionCallback` One completion on the owning game thread unless the state stops
- Returns `FormaDatabaseTransactionResult`
- Completion data `integer`
- Failures budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Database.Execute, Database.Query

```lua
local r = Forma.Database.Transaction(txQueries, onTx)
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

## `Forma.Files.Exists(path, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read

Check whether a relative path exists inside the resource's private or packaged file scope.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `path` → `string` path
- `done` → `FormaFilesExistsCallback` One completion on the owning game thread unless the state stops
- Returns `FormaFilesExistsResult`
- Completion data `boolean`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Files.Read, Files.Write, Files.List

```lua
local r = Forma.Files.Exists("data/items.json", onExists)
```

## `Forma.Files.ReadPackaged(path, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read

Read an immutable UTF-8 file bundled inside the calling resource archive.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `path` → `string` path
- `done` → `FormaFilesReadPackagedCallback` One completion on the owning game thread unless the state stops
- Returns `FormaFilesReadPackagedResult`
- Completion data `string`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Files.Read, Files.Write, Files.List

```lua
local r = Forma.Files.ReadPackaged("config/catalog.json", onData)
```

## `Forma.Files.ReadBinary(path, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read

Read a bounded base64-encoded binary payload from the resource-private data partition.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `path` → `string` path
- `done` → `FormaFilesReadBinaryCallback` One completion on the owning game thread unless the state stops
- Returns `FormaFilesReadBinaryResult`
- Completion data `string`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Files.Read, Files.Write, Files.List

```lua
local r = Forma.Files.ReadBinary("cache/thumb.bin", onBin)
```

## `Forma.Files.WriteBinary(path, base64Data, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.write

Atomically write a bounded base64-encoded binary file into the resource-private data partition.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `path` → `string` path
- `base64Data` → `string` base64 data
- `done` → `FormaFilesWriteBinaryCallback` One completion on the owning game thread unless the state stops
- Returns `FormaFilesWriteBinaryResult`
- Completion data `integer`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Files.Read, Files.Write, Files.List

```lua
local r = Forma.Files.WriteBinary("cache/thumb.bin", b64, onSaved)
```

## `Forma.Files.DecodeToml(text)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read

Decode a bounded UTF-8 TOML document into a portable Lua table.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `text` → `string` text
- Returns `FormaFilesDecodeTomlResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Files.Read, Files.Write, Files.List

```lua
local r = Forma.Files.DecodeToml("title = \"Forma\"")
```

## `Forma.Files.GetQuota()`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read

Inspect byte usage, file count, and configured quota for this resource's private storage.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- Returns `FormaFilesGetQuotaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Files.Read, Files.Write, Files.List

```lua
local r = Forma.Files.GetQuota()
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
- Related HTTP.Send, HTTP.SendWebhook

```lua
Forma.HTTP.Request("catalog",{sku="hat"},function(r) if r.success then Forma.Log.Info(tostring(r.data.status)) end end,auth.data)
```

## `Forma.HTTP.Send(request, done, secret)`

Proposal · proposed · native pending · http · 0.6.0 · server · server · http.request

Send a typed server-side HTTP GET/POST/PUT/PATCH/DELETE request to an operator-allowlisted destination with headers, query params, retry policy, and size limits.

Minimum runtime by role — server 0.7.0

- `request` → `FormaHttpRequest` request
- `done` → `FormaHTTPSendCallback` One completion on the owning game thread unless the state stops
- `secret?` → `FormaSecretHandle` Endpoint-scoped vault reference, omitted for public endpoints (default nil)
- Returns `FormaHTTPSendResult`
- Completion data `FormaResponse`
- Failures blocked, budget_exceeded, cancelled, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related HTTP.Request, HTTP.SendWebhook

```lua
local r = Forma.HTTP.Send(httpReq, onResp)
```

## `Forma.HTTP.SendWebhook(webhook, done, secret)`

Proposal · proposed · native pending · http · 0.6.0 · server · server · http.request

Deliver a signed structured webhook payload to an operator-approved webhook endpoint.

Minimum runtime by role — server 0.7.0

- `webhook` → `FormaWebhookRequest` webhook
- `done` → `FormaHTTPSendWebhookCallback` One completion on the owning game thread unless the state stops
- `secret?` → `FormaSecretHandle` Endpoint-scoped vault reference, omitted for public endpoints (default nil)
- Returns `FormaHTTPSendWebhookResult`
- Completion data `FormaResponse`
- Failures blocked, budget_exceeded, cancelled, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related HTTP.Request, HTTP.Send

```lua
local r = Forma.HTTP.SendWebhook(hookReq, onSent)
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

## `Forma.Vehicles.RegisterDefinition(definition)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.create

Register a custom vehicle definition binding a cooked asset, vehicle class, and seat layout.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `definition` → `FormaVehicleDefinition` definition
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.RegisterDefinition(customBus)
```

## `Forma.Vehicles.SwitchSeat(player, seat)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Move an occupied player to another available seat inside their current vehicle.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `seat` → `integer` One-based seat index, with 1 reserved for the driver
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.SwitchSeat(playerId, 2)
```

## `Forma.Vehicles.ReserveSeat(vehicle, seat, player)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Temporarily reserve a specific vehicle seat for an authorized player.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `seat` → `integer` One-based seat index, with 1 reserved for the driver
- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaVehiclesReserveSeatResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.ReserveSeat(veh, 1, playerId)
```

## `Forma.Vehicles.GetOccupants(vehicle)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Inspect all seats, states, and current occupant player IDs of a vehicle.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- Returns `FormaVehiclesGetOccupantsResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.GetOccupants(veh)
```

## `Forma.Vehicles.SetLock(vehicle, locked)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Lock or unlock vehicle door entry.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `locked` → `boolean` locked
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.SetLock(veh, true)
```

## `Forma.Vehicles.SetDoor(vehicle, part, action)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Open, close, or break an individual vehicle door, hood, or trunk.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `part` → `FormaDoorPart` part
- `action` → `FormaPartAction` action
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.SetDoor(veh, "trunk", "open")
```

## `Forma.Vehicles.SetWindow(vehicle, index, action)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Open, close, or break an indexed vehicle window.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `index` → `integer` index
- `action` → `FormaPartAction` action
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.SetWindow(veh, 1, "open")
```

## `Forma.Vehicles.SetLights(vehicle, lights)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Control headlights, high beams, indicators, hazards, brake, reverse, emergency lights, and siren.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `lights` → `FormaVehicleLights` lights
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.SetLights(veh, lightState)
```

## `Forma.Vehicles.SetPlate(vehicle, text, style)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Set validated registration plate text and plate background style.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `text` → `string` text
- `style` → `string` style
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.SetPlate(veh, "FORMA01", "standard")
```

## `Forma.Vehicles.Recover(vehicle, upright)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Recover, flip upright, or reset a stuck vehicle at the nearest clear surface.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `upright` → `boolean` upright
- Returns `FormaResult`
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.Recover(veh, true)
```

## `Forma.Vehicles.AttachTrailer(tractor, trailer)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Couple a compatible trailer or towed vehicle to a tractor hitch socket.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `tractor` → `FormaEntityHandle` tractor
- `trailer` → `FormaEntityHandle` trailer
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.AttachTrailer(truck, trailer)
```

## `Forma.Vehicles.DetachTrailer(tractor)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Decouple the currently attached trailer or towed vehicle safely.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `tractor` → `FormaEntityHandle` tractor
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.DetachTrailer(truck)
```

## `Forma.Vehicles.GetVisuals(vehicle)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Read current paint finishes, tints, wheels, body kits, liveries, decals, dirt, and hidden parts.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- Returns `FormaVehiclesGetVisualsResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.GetVisuals(veh)
```

## `Forma.Vehicles.SetVisuals(vehicle, visuals)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Apply validated visual customization (paints, finishes, wheels, body kits, spoilers, exhausts, lights, liveries, decals, dirt, part visibility).

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `visuals` → `FormaVehicleVisuals` visuals
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.SetVisuals(veh, visualCfg)
```

## `Forma.Vehicles.PreviewVisuals(vehicle, visuals)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client · presentation · vehicles.read

Locally preview vehicle visual modifications on the client without committing authoritative state.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `visuals` → `FormaVehicleVisuals` visuals
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.PreviewVisuals(veh, draftVisuals)
```

## `Forma.Vehicles.RestoreVisuals(vehicle)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client · presentation · vehicles.read

Discard local visual customization preview and restore authoritative vehicle appearance.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.RestoreVisuals(veh)
```

## `Forma.Vehicles.GetCustomizationCatalog(asset)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read

Discover compatible wheels, body kits, spoilers, liveries, and toggleable parts for a vehicle asset.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `asset` → `FormaAssetId` asset
- Returns `FormaVehiclesGetCustomizationCatalogResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local r = Forma.Vehicles.GetCustomizationCatalog("demo.coupe")
```

## `Forma.Vehicles.SelectGear(vehicle, gear)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Schedule one shift for a controlled ground vehicle. Reverse is -1, neutral 0, forward gears 1 through the configured count. Reject reverse above 0.5 m/s, skipped sequential gears or overlapping shifts with conflict. Automatic supports only -1, 0 and 1 (drive).

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `gear` → `integer` gear
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local result = Forma.Vehicles.SelectGear(veh, 1)
```

## `Forma.Vehicles.SetWheelCondition(vehicle, index, condition)`

Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control

Replace wear, damage and brake wear fractions on one zero-based wheel at rest. Reject moving vehicles with conflict. Preserve all other wheels and replicate the next physics snapshot.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `vehicle` → `FormaEntityHandle` vehicle
- `index` → `integer` index
- `condition` → `FormaWheelCondition` condition
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Vehicles.Create, Vehicles.GetState, Vehicles.Enter

```lua
local result = Forma.Vehicles.SetWheelCondition(veh, 0, {wear=0.2, damage=0, brakeWear=0.1})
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

## `Forma.Weapons.RegisterDefinition(definition)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Register a custom weapon or non-combat equipment definition with slots and fire modes.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `definition` → `FormaWeaponDefinition` definition
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local r = Forma.Weapons.RegisterDefinition(tagBlaster)
```

## `Forma.Weapons.Holster(entity)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Holster the entity's currently drawn weapon or equipment.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local r = Forma.Weapons.Holster(entity)
```

## `Forma.Weapons.Draw(entity, slot)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Draw the weapon or equipment assigned to the named slot.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `slot` → `string` Exact named slot exposed by the asset
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local r = Forma.Weapons.Draw(entity, "primary")
```

## `Forma.Weapons.CancelReload(entity)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Cancel an in-progress weapon reload before completion.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local r = Forma.Weapons.CancelReload(entity)
```

## `Forma.Weapons.SetAim(entity, aim)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, client · presentation · weapons.control

Configure aim state, scope zoom, and crosshair visibility/style.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `aim` → `FormaAimConfig` aim
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local r = Forma.Weapons.SetAim(entity, aimCfg)
```

## `Forma.Weapons.SetDurability(entity, fraction)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Set normalized durability [0, 1] on the active weapon or equipment.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `fraction` → `number` Progress from zero through one
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local r = Forma.Weapons.SetDurability(entity, 0.85)
```

## `Forma.Weapons.SpawnProjectile(owner, projectile)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Spawn an authoritative simulated projectile with ballistics, lifetime, and impact attribution.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `owner` → `FormaEntityHandle` owner
- `projectile` → `FormaProjectileRequest` projectile
- Returns `FormaWeaponsSpawnProjectileResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local r = Forma.Weapons.SpawnProjectile(entity, projReq)
```

## `Forma.Weapons.MeleeAttack(attacker, attack)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Execute an authoritative melee sweep returning hit entity IDs within range and arc.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `attacker` → `FormaEntityHandle` attacker
- `attack` → `FormaMeleeRequest` attack
- Returns `FormaWeaponsMeleeAttackResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local r = Forma.Weapons.MeleeAttack(entity, meleeReq)
```

## `Forma.Weapons.SetBlocking(entity, blocking)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Toggle defensive melee blocking stance on an entity.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `blocking` → `boolean` blocking
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local r = Forma.Weapons.SetBlocking(entity, true)
```

## `Forma.Weapons.RegisterEquipment(definition)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Register a unique resource-scoped equipment ID and compatible cooked asset, slot and socket for this generation. Remove definitions after dependent items on stop.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `definition` → `FormaEquipmentDefinition` definition
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, not_found, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.RegisterEquipment({id="field.radio",asset="demo.radio",slot="belt",socket="hip",offset=pose,droppable=true})
```

## `Forma.Weapons.EquipItem(actor, definition)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Equip one registered item in its empty declared slot on a controlled actor. Attach at the approved socket and return a detached snapshot.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `actor` → `FormaEntityHandle` actor
- `definition` → `string` definition
- Returns `FormaWeaponsEquipItemResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.EquipItem(pawn, "field.radio")
```

## `Forma.Weapons.GetEquipment(actor)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Read equipment on a controlled actor in ascending slot order. Return a detached empty array when unequipped.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `actor` → `FormaEntityHandle` actor
- Returns `FormaWeaponsGetEquipmentResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.GetEquipment(pawn)
```

## `Forma.Weapons.Drop(actor, slot)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Detach a droppable equipped item into one owned pickup at the actor feet. Preserve durability. Fail atomically if no safe ground or the slot is empty.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `actor` → `FormaEntityHandle` actor
- `slot` → `string` Exact named slot exposed by the asset
- Returns `FormaWeaponsDropResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.Drop(pawn, "belt")
```

## `Forma.Weapons.Pickup(actor, pickup)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Consume a same-resource pickup within two metres and clear sight into its empty compatible slot. Serialize competing attempts, invalidate the pickup handle on commit.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `actor` → `FormaEntityHandle` actor
- `pickup` → `FormaEntityHandle` pickup
- Returns `FormaWeaponsPickupResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.Pickup(pawn, pickup)
```

## `Forma.Weapons.UnequipItem(actor, slot)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Remove the owned equipped item and attachment without a world drop. Persistent inventory is separate and must commit before disposal.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `actor` → `FormaEntityHandle` actor
- `slot` → `string` Exact named slot exposed by the asset
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip, Weapons.Fire, Weapons.GetState

```lua
local result = Forma.Weapons.UnequipItem(pawn, "belt")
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

## `Forma.AI.RegisterProfile(id, profile)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Register a reusable native NPC behaviour, faction, perception, and crowd profile.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `id` → `string` id
- `profile` → `FormaAgentProfile` profile
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local r = Forma.AI.RegisterProfile("shopkeeper", shopProfile)
```

## `Forma.AI.Despawn(agent)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Cancel active tasks and cleanly remove an owned NPC agent.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `agent` → `FormaEntityHandle` agent
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local r = Forma.AI.Despawn(npc)
```

## `Forma.AI.QueueSequence(agent, orders, priority, done)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Execute an ordered sequence of NPC tasks with priority and interruption handling.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `agent` → `FormaEntityHandle` agent
- `orders` → `FormaBehaviourOrder[]` orders
- `priority` → `integer` priority
- `done` → `FormaAIQueueSequenceCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAIQueueSequenceResult`
- Completion data `boolean`
- Failures budget_exceeded, cancelled, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local r = Forma.AI.QueueSequence(npc, patrolSteps, 10, onSeqDone)
```

## `Forma.AI.CancelOrder(agent)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Interrupt and clear the NPC's currently running task or sequence.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `agent` → `FormaEntityHandle` agent
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local r = Forma.AI.CancelOrder(npc)
```

## `Forma.AI.SetPerceptionConfig(agent, config)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Configure NPC sight range, FOV, hearing range, memory duration, and alertness decay.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `agent` → `FormaEntityHandle` agent
- `config` → `FormaPerceptionConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local r = Forma.AI.SetPerceptionConfig(npc, senseCfg)
```

## `Forma.AI.SetPopulation(config)`

Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control

Configure global or zone-scoped ambient pedestrian and vehicle traffic density caps.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `config` → `FormaPopulationConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related AI.Move, AI.SetBehaviour, AI.Spawn

```lua
local r = Forma.AI.SetPopulation(popCfg)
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

## `Forma.Audio.RegisterSound(definition)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Register a named sound alias with default bus category and attenuation profile.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `definition` → `FormaSoundDef` definition
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local r = Forma.Audio.RegisterSound(bellDef)
```

## `Forma.Audio.SetOcclusion(sound, enabled)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Enable or disable physical geometry occlusion filtering on a spatial sound.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `sound` → `FormaSoundHandle` sound
- `enabled` → `boolean` enabled
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local r = Forma.Audio.SetOcclusion(snd, true)
```

## `Forma.Audio.RegisterZone(zone)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play

Register a spatial audio and reverb volume with priority.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `zone` → `FormaAudioZone` zone
- Returns `FormaAudioRegisterZoneResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Audio.Play, Audio.SetVolume, Audio.Stop

```lua
local r = Forma.Audio.RegisterZone(hallReverb)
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
- Related Effects.Attach, Effects.SetParameter, Effects.Stop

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
- Related Effects.Play, Effects.SetParameter, Effects.Stop

```lua
local trail = Forma.Effects.Attach(car,"rear","demo.smoke")
```

## `Forma.Effects.SetParameter(effect, name, value)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play

Update a scalar Niagara particle parameter on an active spawned effect.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `effect` → `FormaSubscriptionHandle` effect
- `name` → `string` name
- `value` → `number` value
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Effects.Play, Effects.Attach, Effects.Stop

```lua
local r = Forma.Effects.SetParameter(fxHandle, "SpawnRate", 40)
```

## `Forma.Effects.Stop(effect)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play

Stop and release an active particle or Niagara effect immediately.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `effect` → `FormaSubscriptionHandle` effect
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Effects.Play, Effects.Attach, Effects.SetParameter

```lua
local r = Forma.Effects.Stop(fxHandle)
```

## `Forma.Effects.SpawnDecal(config)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play

Project a bounded decal material onto world geometry with automatic lifetime cleanup.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `config` → `FormaDecalConfig` config
- Returns `FormaEffectsSpawnDecalResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Effects.Play, Effects.Attach, Effects.SetParameter

```lua
local r = Forma.Effects.SpawnDecal(decalCfg)
```

## `Forma.Effects.RemoveDecal(decal)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play

Remove an active projected decal handle.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `decal` → `FormaDecalHandle` decal
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Effects.Play, Effects.Attach, Effects.SetParameter

```lua
local r = Forma.Effects.RemoveDecal(decalHandle)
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
- Related Materials.SetTexture, Materials.SetScalar, Materials.SetVector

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
- Related Materials.SetColor, Materials.SetScalar, Materials.SetVector

```lua
local result = Forma.Materials.SetTexture(sign,"panel","Logo","demo.badge")
```

## `Forma.Materials.SetScalar(entity, slot, parameter, value)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit

Set a scalar parameter on an approved dynamic material instance slot.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `slot` → `string` Exact named slot exposed by the asset
- `parameter` → `string` parameter
- `value` → `number` value
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Materials.SetColor, Materials.SetTexture, Materials.SetVector

```lua
local r = Forma.Materials.SetScalar(entity, "body", "Roughness", 0.25)
```

## `Forma.Materials.SetVector(entity, slot, parameter, value)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit

Set a 4-component vector parameter on an approved dynamic material instance slot.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `slot` → `string` Exact named slot exposed by the asset
- `parameter` → `string` parameter
- `value` → `FormaVector4` value
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Materials.SetColor, Materials.SetTexture, Materials.SetScalar

```lua
local r = Forma.Materials.SetVector(entity, "body", "Emissive", {x=1,y=0.5,z=0,w=2})
```

## `Forma.Materials.Replace(entity, slot, material)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit

Replace a mesh slot's material with an approved catalog material asset.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `slot` → `string` Exact named slot exposed by the asset
- `material` → `FormaAssetId` material
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Materials.SetColor, Materials.SetTexture, Materials.SetScalar

```lua
local r = Forma.Materials.Replace(entity, "body", "demo.carbon")
```

## `Forma.Materials.Restore(entity, slot)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit

Restore a mesh slot's original cooked material and release dynamic overrides.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `slot` → `string` Exact named slot exposed by the asset
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Materials.SetColor, Materials.SetTexture, Materials.SetScalar

```lua
local r = Forma.Materials.Restore(entity, "body")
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

## `Forma.Attachments.GetChildren(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

List entity IDs directly attached as children of the given parent entity.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaAttachmentsGetChildrenResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Attachments.Attach, Attachments.Detach, Attachments.GetParent

```lua
local r = Forma.Attachments.GetChildren(parentEntity)
```

## `Forma.Attachments.GetSockets(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Enumerate named attachment sockets and bones exposed by an entity's mesh.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaAttachmentsGetSocketsResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Attachments.Attach, Attachments.Detach, Attachments.GetParent

```lua
local r = Forma.Attachments.GetSockets(entity)
```

## `Forma.Attachments.GetSocketTransform(entity, socket, space)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Read the world or local transform of a named socket or bone on an entity.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `socket` → `string` socket
- `space` → `FormaFrameDirection` space
- Returns `FormaAttachmentsGetSocketTransformResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Attachments.Attach, Attachments.Detach, Attachments.GetParent

```lua
local r = Forma.Attachments.GetSocketTransform(entity, "hand_r", "world")
```

## `Forma.Attachments.BindRelative(child, parent, rule)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · attachments.edit

Bind owned child to an owned parent at a local offset. Select at most one cooked bone or socket. Reject cycles. Parent loss detaches at world pose unless destroyWithParent is set.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `child` → `FormaEntityHandle` child
- `parent` → `FormaEntityHandle` parent
- `rule` → `FormaAttachmentRule` rule
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Attachments.Attach, Attachments.Detach, Attachments.GetParent

```lua
local result = Forma.Attachments.BindRelative(child, parent, {offset=pose, bone="hand_r", inheritScale=false, destroyWithParent=false})
```

## `Forma.StatusEffects.Register(definition)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control

Register a reusable status effect definition with stacking, periodic ticks, and tags.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `definition` → `FormaStatusEffectDef` definition
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related StatusEffects.Apply, StatusEffects.Remove, StatusEffects.Refresh

```lua
local r = Forma.StatusEffects.Register(burnDef)
```

## `Forma.StatusEffects.Apply(entity, effectId, stacks)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control

Apply or stack a registered status effect on an entity.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `effectId` → `string` effect id
- `stacks` → `integer` stacks
- Returns `FormaStatusEffectsApplyResult`
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related StatusEffects.Register, StatusEffects.Remove, StatusEffects.Refresh

```lua
local r = Forma.StatusEffects.Apply(entity, "bleed", 1)
```

## `Forma.StatusEffects.Remove(entity, effectId)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control

Remove an active status effect from an entity.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `effectId` → `string` effect id
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related StatusEffects.Register, StatusEffects.Apply, StatusEffects.Refresh

```lua
local r = Forma.StatusEffects.Remove(entity, "bleed")
```

## `Forma.StatusEffects.Refresh(entity, effectId)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control

Refresh the remaining duration of an active status effect on an entity.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `effectId` → `string` effect id
- Returns `FormaStatusEffectsRefreshResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related StatusEffects.Register, StatusEffects.Apply, StatusEffects.Remove

```lua
local r = Forma.StatusEffects.Refresh(entity, "bleed")
```

## `Forma.StatusEffects.List(entity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · status.read

Inspect all active status effects, stack counts, and remaining durations on an entity.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaStatusEffectsListResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related StatusEffects.Register, StatusEffects.Apply, StatusEffects.Remove

```lua
local r = Forma.StatusEffects.List(entity)
```

## `Forma.StatusEffects.SetImmunity(entity, tag, immune)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control

Grant or remove immunity to status effects matching a tag.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `tag` → `string` tag
- `immune` → `boolean` immune
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related StatusEffects.Register, StatusEffects.Apply, StatusEffects.Remove

```lua
local r = Forma.StatusEffects.SetImmunity(entity, "poison", true)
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

## `Forma.Network.SendUnreliable(topic, payload)`

Proposal · proposed · native pending · network · 0.7.0 · client · client · network.client

Send an unreliable schema-validated client-to-server message for high-frequency telemetry.

Minimum runtime by role — client 0.7.0

- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related Network.On, Network.Send, Network.SendTo

```lua
local r = Forma.Network.SendUnreliable("aim.hint", {yaw=45})
```

## `Forma.Network.SendToGroup(group, topic, payload)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server

Send a reliable server message to all players currently assigned to a named group.

Minimum runtime by role — server 0.7.0

- `group` → `string` group
- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related Network.On, Network.Send, Network.SendTo

```lua
local r = Forma.Network.SendToGroup("alpha", "squad.ping", {x=1,y=2})
```

## `Forma.Network.SendToInstance(instance, topic, payload)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server

Send a reliable server message to all players currently in the specified instance.

Minimum runtime by role — server 0.7.0

- `instance` → `FormaInstanceHandle` instance
- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related Network.On, Network.Send, Network.SendTo

```lua
local r = Forma.Network.SendToInstance(inst, "race.lap", {lap=1})
```

## `Forma.Network.SendToProximity(center, radius, topic, payload)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server

Send a reliable server message to all relevant players within radius metres of center.

Minimum runtime by role — server 0.7.0

- `center` → `FormaVector3` center
- `radius` → `number` Interaction range in metres, greater than zero and at most ten
- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related Network.On, Network.Send, Network.SendTo

```lua
local r = Forma.Network.SendToProximity(pos, 30, "horn.cue", {on=true})
```

## `Forma.Network.RequestClient(player, topic, payload, done)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server

Send a correlated request from server to a single authenticated client with timeout and cancellation.

Minimum runtime by role — server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `topic` → `string` Allowlisted topic for this direction and message kind
- `payload` → `FormaPayload` Portable value copied across the boundary before dispatch
- `done` → `FormaNetworkRequestClientCallback` One completion on the owning game thread unless the state stops
- Returns `FormaNetworkRequestClientResult`
- Completion data `FormaPayload`
- Failures budget_exceeded, cancelled, disconnected, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion, discard pending messages
- Related Network.On, Network.Send, Network.SendTo

```lua
local r = Forma.Network.RequestClient(playerId, "ui.confirm", {id=1}, onReply)
```

## `Forma.Network.GetStats()`

Proposal · proposed · native pending · network · 0.7.0 · standalone, client, server · local · network.receive

Read non-sensitive network throughput, RTT, and dropped message telemetry for the local link.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- Returns `FormaNetworkGetStatsResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Network.On, Network.Send, Network.SendTo

```lua
local r = Forma.Network.GetStats()
```

## `Forma.Server.GetInfo()`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.read

Read the public server descriptor and connected count without transport addresses.

Minimum runtime by role — server 0.7.0

- Returns `FormaServerGetInfoResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Server.OnConnection, Server.GetConfig, Server.SetConfig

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
- Related Server.GetInfo, Server.GetConfig, Server.SetConfig

```lua
local hook = Forma.Server.OnConnection(function(id,online) Forma.Log.Info(id) end)
```

## `Forma.Server.GetConfig()`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.read

Read non-secret server configuration, capacity, tags, region, and maintenance flag.

Minimum runtime by role — server 0.7.0

- Returns `FormaServerGetConfigResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Server.GetInfo, Server.OnConnection, Server.SetConfig

```lua
local r = Forma.Server.GetConfig()
```

## `Forma.Server.SetConfig(config)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Update authorized server metadata, capacity ceiling, tags, or maintenance state.

Minimum runtime by role — server 0.7.0

- `config` → `FormaServerConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Server.GetInfo, Server.OnConnection, Server.GetConfig

```lua
local r = Forma.Server.SetConfig(srvCfg)
```

## `Forma.Server.Announce(message, category)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Broadcast an authoritative administrative announcement to all connected players.

Minimum runtime by role — server 0.7.0

- `message` → `string` message
- `category` → `string` category
- Returns `FormaResult`
- Failures blocked, budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Server.GetInfo, Server.OnConnection, Server.GetConfig

```lua
local r = Forma.Server.Announce("Restart in 5 minutes", "system")
```

## `Forma.Server.Kick(player, reason)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Disconnect an online player with an audited moderation reason.

Minimum runtime by role — server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `reason` → `string` reason
- Returns `FormaResult`
- Failures blocked, budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Server.GetInfo, Server.OnConnection, Server.GetConfig

```lua
local r = Forma.Server.Kick(playerId, "Rule violation")
```

## `Forma.Server.Ban(player, reason, durationSeconds)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Record an authorized timed or permanent server ban and disconnect the player.

Minimum runtime by role — server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `reason` → `string` reason
- `durationSeconds` → `integer` duration seconds
- Returns `FormaServerBanResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Server.GetInfo, Server.OnConnection, Server.GetConfig

```lua
local r = Forma.Server.Ban(playerId, "Exploit", 86400)
```

## `Forma.Server.Unban(player, reason)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Lift an active server ban and append an audit entry.

Minimum runtime by role — server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `reason` → `string` reason
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Server.GetInfo, Server.OnConnection, Server.GetConfig

```lua
local r = Forma.Server.Unban(playerId, "Appeal approved")
```

## `Forma.Server.GetModerationRecords(player)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Inspect server-side moderation records for a player ID.

Minimum runtime by role — server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaServerGetModerationRecordsResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Server.GetInfo, Server.OnConnection, Server.GetConfig

```lua
local r = Forma.Server.GetModerationRecords(playerId)
```

## `Forma.Server.SetMaintenance(enabled, reason)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Toggle server maintenance mode, blocking new non-staff admissions.

Minimum runtime by role — server 0.7.0

- `enabled` → `boolean` enabled
- `reason` → `string` reason
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Server.GetInfo, Server.OnConnection, Server.GetConfig

```lua
local r = Forma.Server.SetMaintenance(true, "Scheduled upgrade")
```

## `Forma.Server.Shutdown(countdownSeconds, reason)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Schedule an audited graceful server shutdown with countdown notice and durable flush.

Minimum runtime by role — server 0.7.0

- `countdownSeconds` → `integer` countdown seconds
- `reason` → `string` reason
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Server.GetInfo, Server.OnConnection, Server.GetConfig

```lua
local r = Forma.Server.Shutdown(60, "Deploying update")
```

## `Forma.Server.Audit(action, subject, details)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin

Append a structured entry to the server's immutable operator audit log.

Minimum runtime by role — server 0.7.0

- `action` → `string` action
- `subject` → `string` subject
- `details` → `FormaPayload` details
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Server.GetInfo, Server.OnConnection, Server.GetConfig

```lua
local r = Forma.Server.Audit("grant.role", playerId, {role="moderator"})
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
- Related Replication.GetAuthority, Replication.GetAudience, Replication.SetPolicy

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
- Related Replication.SetVisible, Replication.GetAudience, Replication.SetPolicy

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
- Related Replication.SetVisible, Replication.GetAuthority, Replication.SetPolicy

```lua
local result = Forma.Replication.GetAudience(car)
```

## `Forma.Replication.SetPolicy(entity, policy)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · replication.control

Configure relevancy distance, replication frequency Hz, and dormancy mode for a replicated entity.

Minimum runtime by role — server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `policy` → `FormaReplicationPolicy` policy
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Replication.SetVisible, Replication.GetAuthority, Replication.GetAudience

```lua
local r = Forma.Replication.SetPolicy(entity, repPolicy)
```

## `Forma.Replication.SetDormancy(entity, dormancy)`

Proposal · proposed · native pending · network · 0.7.0 · server · server · replication.control

Set explicit network dormancy state on a static or sleeping replicated entity.

Minimum runtime by role — server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `dormancy` → `FormaDormancyMode` dormancy
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Replication.SetVisible, Replication.GetAuthority, Replication.GetAudience

```lua
local r = Forma.Replication.SetDormancy(entity, "dormantAll")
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

## `Forma.State.SetScoped(address, value)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write

Set a replicated state value in any of the 9 supported scopes (global, experience, server, instance, player, character, entity, vehicle, resource).

Minimum runtime by role — standalone 0.7.0, server 0.7.0

- `address` → `FormaStateAddress` address
- `value` → `FormaPayload` value
- Returns `FormaStateSetScopedResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related State.Set, State.Subscribe, State.Get

```lua
local r = Forma.State.SetScoped({scope="vehicle",subject=vehId,key="fuel"}, 0.75)
```

## `Forma.State.GetScoped(address)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read

Read a replicated state value and revision from a typed scope address.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `address` → `FormaStateAddress` address
- Returns `FormaStateGetScopedResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related State.Set, State.Subscribe, State.Get

```lua
local r = Forma.State.GetScoped({scope="vehicle",subject=vehId,key="fuel"})
```

## `Forma.State.CompareAndSet(address, expectedRevision, value)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write

Conditionally update a scoped replicated state entry only if its revision matches expectedRevision.

Minimum runtime by role — standalone 0.7.0, server 0.7.0

- `address` → `FormaStateAddress` address
- `expectedRevision` → `integer` expected revision
- `value` → `FormaPayload` value
- Returns `FormaStateCompareAndSetResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related State.Set, State.Subscribe, State.Get

```lua
local r = Forma.State.CompareAndSet({scope="global",key="phase"}, 1, "active")
```

## `Forma.State.BatchSet(entries)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write

Atomically commit up to 64 revision-checked scoped replicated state entries in one delta.

Minimum runtime by role — standalone 0.7.0, server 0.7.0

- `entries` → `FormaStateBatchEntry[]` entries
- Returns `FormaStateBatchSetResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related State.Set, State.Subscribe, State.Get

```lua
local r = Forma.State.BatchSet(stateEntries)
```

## `Forma.State.SubscribeScoped(address, callback)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read

Observe changes and late-join snapshots for a specific scoped state key.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `address` → `FormaStateAddress` address
- `callback` → `FormaStateCallback` Non-yielding handler retained by this resource
- Returns `FormaStateSubscribeScopedResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related State.Set, State.Subscribe, State.Get

```lua
local r = Forma.State.SubscribeScoped({scope="instance",subject="main",key="alarm"}, onAlarm)
```

## `Forma.State.ListKeys(scope, subject)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read

List visible replicated state keys stored under a scope and subject identifier.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `scope` → `FormaStateScope` scope
- `subject` → `string` subject
- Returns `FormaStateListKeysResult`
- Failures budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related State.Set, State.Subscribe, State.Get

```lua
local r = Forma.State.ListKeys("instance", "main")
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

## `Forma.Instances.List()`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control

List all active server routing instances and their current maps and memberships.

Minimum runtime by role — server 0.7.0

- Returns `FormaInstancesListResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Instances.Create, Instances.Move, Instances.Get

```lua
local r = Forma.Instances.List()
```

## `Forma.Instances.RemovePlayer(player)`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control

Return a player from a custom routing instance back to the server's default instance.

Minimum runtime by role — server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Instances.Create, Instances.Move, Instances.Get

```lua
local r = Forma.Instances.RemovePlayer(playerId)
```

## `Forma.Instances.AssignEntity(entity, instance)`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control

Assign a replicated entity to a specific server routing instance.

Minimum runtime by role — server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `instance` → `FormaInstanceHandle` instance
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Instances.Create, Instances.Move, Instances.Get

```lua
local r = Forma.Instances.AssignEntity(entity, inst)
```

## `Forma.Instances.Configure(instance, config)`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control

Configure instance visibility, population, local weather, clock, and entry permission.

Minimum runtime by role — server 0.7.0

- `instance` → `FormaInstanceHandle` instance
- `config` → `FormaInstanceConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Instances.Create, Instances.Move, Instances.Get

```lua
local r = Forma.Instances.Configure(inst, instCfg)
```

## `Forma.Instances.GetOccupancy(instance)`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control

Read live player count, entity count, and capacity of a routing instance.

Minimum runtime by role — server 0.7.0

- `instance` → `FormaInstanceHandle` instance
- Returns `FormaInstancesGetOccupancyResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Instances.Create, Instances.Move, Instances.Get

```lua
local r = Forma.Instances.GetOccupancy(inst)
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

## `Forma.Player.GetConnection(player)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · player.read

Inspect non-sensitive connection state, latency in ms, and connection duration.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- Returns `FormaPlayerGetConnectionResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local r = Forma.Player.GetConnection(player)
```

## `Forma.Player.GetContext(player)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · player.read

Snapshot current character, controlled entity, vehicle, seat, world, instance, team, and group.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- Returns `FormaPlayerGetContextResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local r = Forma.Player.GetContext(player)
```

## `Forma.Player.SetFrozen(player, frozen)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · player.control

Freeze or unfreeze authoritative pawn movement for a player while keeping system safety menus reachable.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `frozen` → `boolean` frozen
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local r = Forma.Player.SetFrozen(playerId, true)
```

## `Forma.Player.StopSpectating(player)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess

Disable spectator mode and return the player to unpossessed or prior control state.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local r = Forma.Player.StopSpectating(playerId)
```

## `Forma.Player.SetTeam(player, team)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.control

Assign a player to a named gameplay team.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `team` → `string` team
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local r = Forma.Player.SetTeam(playerId, "blue")
```

## `Forma.Player.SetGroup(player, group)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.control

Assign a player to a named gameplay group or squad.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `group` → `string` group
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local r = Forma.Player.SetGroup(playerId, "alpha")
```

## `Forma.Player.SetSpawn(player, spawn)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.control

Set the preferred semantic spawn location tag for a player's next spawn or respawn.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `spawn` → `string` spawn
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local r = Forma.Player.SetSpawn(playerId, "hospital.entrance")
```

## `Forma.Player.TransferPossession(source, destination, pawn)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess

Atomically move a pawn from its current player to an unpossessed player in the same instance. Revoke old input before one released and one possessed event. Reject stale ownership or occupied destination.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `source` → `FormaPlayerId` source
- `destination` → `FormaPlayerId` Registered travel alias
- `pawn` → `FormaEntityHandle` pawn
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.GetInfo, Player.RequestTeleport

```lua
local result = Forma.Player.TransferPossession(p1, p2, pawn)
```

## `Forma.Players.List()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · player.read

List connected IDs in join order for this instance. Exclude queued connections.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- Returns `FormaPlayersListResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Players.Find, Players.Count, Players.FindNearby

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
- Related Players.List, Players.Count, Players.FindNearby

```lua
local peer = Forma.Players.Find(id)
```

## `Forma.Players.Count()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read

Count players currently visible in the active session or instance.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- Returns `FormaPlayersCountResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Players.List, Players.Find, Players.FindNearby

```lua
local r = Forma.Players.Count()
```

## `Forma.Players.FindNearby(center, radius, limit)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read

Find connected players within radius metres of a world position.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `center` → `FormaVector3` center
- `radius` → `number` Interaction range in metres, greater than zero and at most ten
- `limit` → `integer` limit
- Returns `FormaPlayersFindNearbyResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Players.List, Players.Find, Players.Count

```lua
local r = Forma.Players.FindNearby(pos, 20, 16)
```

## `Forma.Players.FindBySession(sessionId)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · player.read

Resolve a connected player handle from their ephemeral session identifier.

Minimum runtime by role — standalone 0.7.0, server 0.7.0

- `sessionId` → `string` session id
- Returns `FormaPlayersFindBySessionResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Players.List, Players.Find, Players.Count

```lua
local r = Forma.Players.FindBySession("sess-1042")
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

## `Forma.Character.RegisterArchetype(archetype)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · character.control

Register an approved human, non-human, or custom avatar skeleton archetype.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `archetype` → `FormaCharacterArchetype` archetype
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Character.Select, Character.Get, Character.Respawn

```lua
local r = Forma.Character.RegisterArchetype(wolfArchetype)
```

## `Forma.Character.ListArchetypes()`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · character.read

List available human, non-human, and custom character archetypes.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- Returns `FormaCharacterListArchetypesResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Character.Select, Character.Get, Character.Respawn

```lua
local r = Forma.Character.ListArchetypes()
```

## `Forma.Character.ListPresets(body)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · character.read

Discover approved character presets compatible with a cooked body profile.

Minimum runtime by role — standalone 0.6.0, client 0.6.0, server 0.7.0

- `body` → `FormaAssetId` body
- Returns `FormaCharacterListPresetsResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Character.Select, Character.Get, Character.Respawn

```lua
local r = Forma.Character.ListPresets("forma.body.default")
```

## `Forma.Character.Clone(player, sourceId, name, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.control

Clone an owned saved character into a new draft under authorized roster limits.

Minimum runtime by role — standalone 0.6.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `sourceId` → `FormaCharacterId` source id
- `name` → `string` name
- `done` → `FormaCharacterCloneCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCharacterCloneResult`
- Completion data `FormaCharacterInfo`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Character.Select, Character.Get, Character.Respawn

```lua
local r = Forma.Character.Clone(playerId, charId, "Alt", onCloned)
```

## `Forma.Character.Spawn(player, character, pose, done)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · character.control

Spawn a selected character pawn at a validated world transform.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- `character` → `FormaCharacterId` Selected character ID bound to the authenticated participant
- `pose` → `FormaTransform` World transform in metres and degrees
- `done` → `FormaCharacterSpawnCallback` One completion on the owning game thread unless the state stops
- Returns `FormaCharacterSpawnResult`
- Completion data `FormaEntityHandle`
- Failures blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Character.Select, Character.Get, Character.Respawn

```lua
local r = Forma.Character.Spawn(playerId, charId, spawnPose, onSpawned)
```

## `Forma.Character.Despawn(player)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · character.control

Despawn a player's active character pawn cleanly without deleting saved roster data.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Character.Select, Character.Get, Character.Respawn

```lua
local r = Forma.Character.Despawn(playerId)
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

## `Forma.Appearance.GetChannels(body)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · appearance.read

Discover cooked MetaHuman or body customization channels, numeric ranges, and compatible assets.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `body` → `FormaAssetId` body
- Returns `FormaAppearanceGetChannelsResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Appearance.GetSchema, Appearance.Set, Appearance.GetProfile

```lua
local r = Forma.Appearance.GetChannels("forma.body.default")
```

## `Forma.Appearance.SetFeature(player, patch)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · appearance.edit

Apply granular appearance controls (body, skin, face, eyes, hair, makeup, tattoos, scars, accessories) within cooked body limits.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `patch` → `FormaAppearanceFeaturePatch` patch
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Appearance.GetSchema, Appearance.Set, Appearance.GetProfile

```lua
local r = Forma.Appearance.SetFeature(playerId, featurePatch)
```

## `Forma.Appearance.SetExpression(entity, expression)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · appearance.edit

Blend an authored facial expression preset on a compatible character rig.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `expression` → `FormaExpressionState` expression
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Appearance.GetSchema, Appearance.Set, Appearance.GetProfile

```lua
local r = Forma.Appearance.SetExpression(entity, exprState)
```

## `Forma.Appearance.Reset(player)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · appearance.edit

Reset transient appearance overrides back to the saved character baseline.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Appearance.GetSchema, Appearance.Set, Appearance.GetProfile

```lua
local r = Forma.Appearance.Reset(playerId)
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

## `Forma.Clothing.ListCatalog(body, category)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · clothing.read

Discover clothing categories, slots, variants, and layer metadata compatible with a body profile.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `body` → `FormaAssetId` body
- `category` → `string` category
- Returns `FormaClothingListCatalogResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local r = Forma.Clothing.ListCatalog("forma.body.default", "tops")
```

## `Forma.Clothing.HideSlot(player, slot)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit

Temporarily hide a clothing slot visually without removing equipped item ownership.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `slot` → `string` Exact named slot exposed by the asset
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local r = Forma.Clothing.HideSlot(playerId, "hat")
```

## `Forma.Clothing.RestoreSlot(player, slot)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit

Restore visibility of a previously hidden clothing slot.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `slot` → `string` Exact named slot exposed by the asset
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local r = Forma.Clothing.RestoreSlot(playerId, "hat")
```

## `Forma.Clothing.SetMaterial(player, patch)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit

Customize clothing material, fabric, color channels, pattern, logo, text, wear, dirt, and physics profile.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `patch` → `FormaClothingMaterialPatch` patch
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local r = Forma.Clothing.SetMaterial(playerId, matPatch)
```

## `Forma.Clothing.PreviewOnMannequin(mannequin, outfit)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · clothing.edit

Apply a complete outfit and custom designs to an in-game mannequin entity for live inspection.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `mannequin` → `FormaEntityHandle` mannequin
- `outfit` → `FormaOutfit` outfit
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local r = Forma.Clothing.PreviewOnMannequin(mannequinEntity, draftOutfit)
```

## `Forma.Clothing.SerializeOutfit(outfit)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · clothing.read

Serialize a validated outfit structure into a canonical portable JSON representation.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `outfit` → `FormaOutfit` outfit
- Returns `FormaClothingSerializeOutfitResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.IsCompatible, Clothing.Equip, Clothing.ValidateDesign

```lua
local r = Forma.Clothing.SerializeOutfit(outfit)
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

## `Forma.Animation.Register(id, clip, category)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · animation.play

Register a named animation, emote, or gesture alias pointing to an approved cooked clip.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `id` → `string` id
- `clip` → `FormaAssetId` clip
- `category` → `string` category
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.Register("wave", "demo.wave", "emote")
```

## `Forma.Animation.Stop(task, blendOutMs)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Stop an active animation playback task with an explicit blend-out duration in ms.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `task` → `FormaTaskHandle` Outstanding operation owned by the caller
- `blendOutMs` → `integer` blend out ms
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.Stop(animTask, 200)
```

## `Forma.Animation.PlayEmote(entity, emoteId, done)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Play a registered emote or gesture on a compatible character entity.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `emoteId` → `string` emote id
- `done` → `FormaAnimationPlayEmoteCallback` One completion on the owning game thread unless the state stops
- Returns `FormaAnimationPlayEmoteResult`
- Completion data `nil`
- Failures budget_exceeded, cancelled, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.PlayEmote(entity, "wave", onEmoteDone)
```

## `Forma.Animation.SetLocomotionOverride(entity, profile)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Override the base locomotion animation set on a compatible entity.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `profile` → `FormaAssetId` profile
- Returns `FormaAnimationSetLocomotionOverrideResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.SetLocomotionOverride(entity, "demo.stealth.loco")
```

## `Forma.Animation.GetBones(entity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Enumerate bone names exposed by an entity's skeletal mesh.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaAnimationGetBonesResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.GetBones(entity)
```

## `Forma.Animation.GetBoneTransform(entity, bone, space)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Read the current world or local transform of a named skeleton bone.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `bone` → `string` bone
- `space` → `FormaFrameDirection` space
- Returns `FormaAnimationGetBoneTransformResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.GetBoneTransform(entity, "head", "world")
```

## `Forma.Animation.SetBoneOffset(entity, offset)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Apply a bounded procedural bone offset on an approved skeleton.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `offset` → `FormaBoneOffset` offset
- Returns `FormaAnimationSetBoneOffsetResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.SetBoneOffset(entity, boneOffset)
```

## `Forma.Animation.ClearBoneOffsets(entity)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Clear all caller-owned procedural bone offsets on an entity.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.ClearBoneOffsets(entity)
```

## `Forma.Animation.SetAimOffset(entity, aim)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play

Apply an additive upper-body aim offset in degrees.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `entity` → `FormaEntityHandle` entity
- `aim` → `FormaAimOffset` aim
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.SetAimOffset(entity, {yawDeg=15,pitchDeg=-5,weight=1})
```

## `Forma.Animation.CheckCompatibility(entity, clip)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · animation.play

Verify whether an animation asset is compatible with an entity's skeleton rig.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `clip` → `FormaAssetId` clip
- Returns `FormaAnimationCheckCompatibilityResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Animation.Play, Animation.PlayMontage, Animation.Control

```lua
local r = Forma.Animation.CheckCompatibility(entity, "demo.wave")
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

## `Forma.Movement.RegisterProfile(id, profile)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Register a named reusable locomotion profile validated against cooked safety envelopes.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `id` → `string` id
- `profile` → `FormaMotionProfile` profile
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local r = Forma.Movement.RegisterProfile("parkour.runner", parkourProfile)
```

## `Forma.Movement.ResetProfile(pawn)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Restore the pawn's default movement profile and clear caller-owned overrides.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `pawn` → `FormaEntityHandle` pawn
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local r = Forma.Movement.ResetProfile(pawn)
```

## `Forma.Movement.AddModifier(pawn, modifier)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Apply a stackable movement modifier with priority and optional expiry.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `pawn` → `FormaEntityHandle` pawn
- `modifier` → `FormaMovementModifier` modifier
- Returns `FormaMovementAddModifierResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local r = Forma.Movement.AddModifier(pawn, sprintBoost)
```

## `Forma.Movement.RemoveModifier(modifier)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Remove an active stackable movement modifier and recompute effective speeds.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `modifier` → `FormaSubscriptionHandle` modifier
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local r = Forma.Movement.RemoveModifier(modHandle)
```

## `Forma.Movement.AddImpulse(pawn, impulse)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Apply an authoritative instantaneous velocity impulse to a pawn's locomotion controller.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `pawn` → `FormaEntityHandle` pawn
- `impulse` → `FormaVector3` impulse
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local r = Forma.Movement.AddImpulse(pawn, {x=0,y=0,z=6})
```

## `Forma.Movement.SetRootMotion(pawn, mode)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Configure root motion handling policy on an authoritative pawn.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `pawn` → `FormaEntityHandle` pawn
- `mode` → `FormaRootMotion` mode
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local r = Forma.Movement.SetRootMotion(pawn, "authored")
```

## `Forma.Movement.RegisterController(definition)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control

Register a supported custom native movement controller definition with prediction capabilities.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `definition` → `FormaMovementControllerDef` definition
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.SetMode, Movement.Modify, Movement.GetProfile

```lua
local r = Forma.Movement.RegisterController(customCtrl)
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

## `Forma.Health.SetMaximum(entity, maximum)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control

Set the maximum health ceiling for an entity and clamp current health if required.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `maximum` → `number` maximum
- Returns `FormaHealthSetMaximumResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get, Health.Set, Health.GetState

```lua
local r = Forma.Health.SetMaximum(entity, 150)
```

## `Forma.Health.SetRegeneration(entity, regen)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control

Configure passive health regeneration rate and post-damage delay.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `regen` → `FormaVitalRegen` regen
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get, Health.Set, Health.GetState

```lua
local r = Forma.Health.SetRegeneration(entity, {ratePerSecond=2,delayMs=5000,enabled=true})
```

## `Forma.Health.SetResistance(entity, resistance)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control

Set a damage multiplier or resistance for a damage kind and optional body region.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `resistance` → `FormaDamageResistance` resistance
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get, Health.Set, Health.GetState

```lua
local r = Forma.Health.SetResistance(entity, {damageKind="fire",multiplier=0.5})
```

## `Forma.Health.SetImmunity(entity, immune, durationMs)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control

Grant or revoke temporary damage immunity on an entity.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `immune` → `boolean` immune
- `durationMs` → `integer` Duration in integer milliseconds
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get, Health.Set, Health.GetState

```lua
local r = Forma.Health.SetImmunity(entity, true, 3000)
```

## `Forma.Health.Incapacitate(entity, reason)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control

Transition a living entity into the downed/incapacitated life state.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `reason` → `string` reason
- Returns `FormaHealthIncapacitateResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get, Health.Set, Health.GetState

```lua
local r = Forma.Health.Incapacitate(entity, "bleeding")
```

## `Forma.Health.Revive(entity, health)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control

Revive an incapacitated entity back to the alive state with the specified health.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `health` → `number` health
- Returns `FormaHealthReviveResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get, Health.Set, Health.GetState

```lua
local r = Forma.Health.Revive(entity, 50)
```

## `Forma.Health.GetDamageHistory(entity, limit)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.read

Read recent validated damage attribution entries recorded on an entity.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `limit` → `integer` limit
- Returns `FormaHealthGetDamageHistoryResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Health.Get, Health.Set, Health.GetState

```lua
local r = Forma.Health.GetDamageHistory(entity, 10)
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

## `Forma.Input.Unregister(name)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Unregister a previously registered input action owned by this resource.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `name` → `string` name
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.Unregister("interact")
```

## `Forma.Input.RegisterContext(context)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Register a named input mapping context with explicit priority and consumption policy.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `context` → `FormaInputContextDef` context
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.RegisterContext(drivingCtx)
```

## `Forma.Input.ActivateContext(name)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Activate a registered input mapping context while preserving OS and safety bindings.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `name` → `string` name
- Returns `FormaInputActivateContextResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.ActivateContext("driving")
```

## `Forma.Input.DeactivateContext(name)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Deactivate a previously activated input mapping context.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `name` → `string` name
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.DeactivateContext("driving")
```

## `Forma.Input.ResetBinding(name)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Restore an input action to its declared default keyboard and gamepad binding.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `name` → `string` name
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.ResetBinding("interact")
```

## `Forma.Input.GetGlyph(action)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Read the localized display label and device-specific glyph asset for an action's active binding.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `action` → `string` action
- Returns `FormaInputGetGlyphResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.GetGlyph("interact")
```

## `Forma.Input.GetActiveDevice()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Query the player's currently active input device class.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- Returns `FormaInputGetActiveDeviceResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.GetActiveDevice()
```

## `Forma.Input.SetVibration(request)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · input.bind

Trigger comfort-capped controller rumble within user haptic accessibility settings.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `request` → `FormaVibrationRequest` request
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.SetVibration({lowFrequency=0.4,highFrequency=0.2,durationMs=250})
```

## `Forma.Input.Consume(action)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Consume the current frame's input action so lower-priority contexts do not receive it.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `action` → `string` action
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.Consume("interact")
```

## `Forma.Input.GetAxis(action)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind

Read normalized 2D analog stick, mouse delta, or trigger axis values and magnitude.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `action` → `string` action
- Returns `FormaInputGetAxisResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Input.Register, Input.Rebind, Input.PushContext

```lua
local r = Forma.Input.GetAxis("move")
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

## `Forma.Camera.SetMode(camera, mode)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · camera.control

Switch a camera view between supported gameplay modes (firstPerson, thirdPerson, topDown, isometric, orbit, vehicle, drone, security, etc.).

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `mode` → `FormaCameraMode` mode
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local r = Forma.Camera.SetMode(cam, "isometric")
```

## `Forma.Camera.Configure(camera, config)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control

Configure closed camera properties including mode, FOV, zoom, aspect, near clip, DOF, aperture, exposure, lag, spring arm, collision, and shoulder offset.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `config` → `FormaCameraConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local r = Forma.Camera.Configure(cam, camConfig)
```

## `Forma.Camera.LookAt(camera, target)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · camera.control

Aim a camera toward a world-space point in metres.

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `target` → `FormaVector3` target
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local r = Forma.Camera.LookAt(cam, {x=0,y=0,z=2})
```

## `Forma.Camera.SetLimits(camera, limits)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · camera.control

Clamp pitch, yaw, and zoom ranges for an owned camera.

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `limits` → `FormaCameraLimits` limits
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local r = Forma.Camera.SetLimits(cam, camLimits)
```

## `Forma.Camera.Shake(camera, shake)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control

Trigger a comfort-capped camera shake using an approved shake profile.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `shake` → `FormaCameraShake` shake
- Returns `FormaCameraShakeResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local r = Forma.Camera.Shake(cam, shakeReq)
```

## `Forma.Camera.SetPriority(camera, priority)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · camera.control

Set stack override priority in [-100, 100] for an owned camera view.

Minimum runtime by role — standalone 0.4.0, client 0.4.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `priority` → `integer` priority
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local r = Forma.Camera.SetPriority(cam, 50)
```

## `Forma.Camera.CreateRenderTarget(camera, config)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control

Create a bounded secondary render target for a security monitor or vehicle reverse camera.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `camera` → `FormaCameraHandle` View returned by Camera.Create
- `config` → `FormaRenderTargetConfig` config
- Returns `FormaCameraCreateRenderTargetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local r = Forma.Camera.CreateRenderTarget(cam, rtConfig)
```

## `Forma.Camera.DestroyRenderTarget(target)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control

Destroy a camera render target and release GPU buffers immediately.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `target` → `FormaRenderTargetHandle` target
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Blend, Camera.Restore

```lua
local r = Forma.Camera.DestroyRenderTarget(rtHandle)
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

## `Forma.Voice.CreateChannel(config)`

Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control

Create a server-managed radio, call, or team voice channel.

Minimum runtime by role — server 0.11.0

- `config` → `FormaVoiceChannelConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Voice.SetProximity, Voice.SetChannel, Voice.Activity

```lua
local r = Forma.Voice.CreateChannel(radioCfg)
```

## `Forma.Voice.DestroyChannel(channel)`

Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control

Destroy a server-managed voice channel and disconnect its members.

Minimum runtime by role — server 0.11.0

- `channel` → `string` channel
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Voice.SetProximity, Voice.SetChannel, Voice.Activity

```lua
local r = Forma.Voice.DestroyChannel("dispatch.1")
```

## `Forma.Voice.GetMembers(channel)`

Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control

List players currently assigned to a voice channel.

Minimum runtime by role — server 0.11.0

- `channel` → `string` channel
- Returns `FormaVoiceGetMembersResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Voice.SetProximity, Voice.SetChannel, Voice.Activity

```lua
local r = Forma.Voice.GetMembers("dispatch.1")
```

## `Forma.Voice.SetMuted(player, muted)`

Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control

Apply or lift an authoritative server voice mute without overriding a user's local self-mute.

Minimum runtime by role — server 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- `muted` → `boolean` muted
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Voice.SetProximity, Voice.SetChannel, Voice.Activity

```lua
local r = Forma.Voice.SetMuted(playerId, true)
```

## `Forma.Voice.SetDeafened(player, deafened)`

Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control

Apply or lift an authoritative server deafen state for a player.

Minimum runtime by role — server 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- `deafened` → `boolean` deafened
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Voice.SetProximity, Voice.SetChannel, Voice.Activity

```lua
local r = Forma.Voice.SetDeafened(playerId, false)
```

## `Forma.Voice.GetState()`

Proposal · proposed · native pending · voice · 0.11.0 · standalone, client · presentation · voice.activity

Inspect local push-to-talk, mute, deafen, proximity range, and OS microphone consent state without exposing audio samples.

Minimum runtime by role — standalone 0.11.0, client 0.11.0

- Returns `FormaVoiceGetStateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Voice.SetProximity, Voice.SetChannel, Voice.Activity

```lua
local r = Forma.Voice.GetState()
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

## `Forma.Connections.Defer(request, message)`

Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit

Defer an incoming connection request while performing asynchronous whitelist or queue checks.

Minimum runtime by role — server 0.11.0

- `request` → `string` request
- `message` → `string` message
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Connections.IsAllowed, Connections.Request, Connections.Decide

```lua
local r = Forma.Connections.Defer(reqId, "Checking whitelist...")
```

## `Forma.Connections.SetProgress(request, message, fraction)`

Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit

Update the user-visible connection progress message and normalized fraction for a deferred request.

Minimum runtime by role — server 0.11.0

- `request` → `string` request
- `message` → `string` message
- `fraction` → `number` Progress from zero through one
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Connections.IsAllowed, Connections.Request, Connections.Decide

```lua
local r = Forma.Connections.SetProgress(reqId, "Loading character", 0.5)
```

## `Forma.Connections.GetQueue(player)`

Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit

Inspect a queued player's position, total queue length, and estimated wait time.

Minimum runtime by role — server 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaConnectionsGetQueueResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Connections.IsAllowed, Connections.Request, Connections.Decide

```lua
local r = Forma.Connections.GetQueue(playerId)
```

## `Forma.Connections.SetWhitelist(enabled)`

Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit

Enable or disable strict operator whitelist enforcement during admission.

Minimum runtime by role — server 0.11.0

- `enabled` → `boolean` enabled
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Connections.IsAllowed, Connections.Request, Connections.Decide

```lua
local r = Forma.Connections.SetWhitelist(true)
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
- Related Travel.Resolve, Travel.GetNetworkInfo, Travel.ListDestinations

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
- Related Travel.Transfer, Travel.GetNetworkInfo, Travel.ListDestinations

```lua
local result = Forma.Travel.Resolve("hub.north", function(r) if not r.success then return end end)
```

## `Forma.Travel.GetNetworkInfo()`

Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer

Read operator network identity, current server identity, region, and connected server count.

Minimum runtime by role — server 0.11.0

- Returns `FormaTravelGetNetworkInfoResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Travel.Transfer, Travel.Resolve, Travel.ListDestinations

```lua
local r = Forma.Travel.GetNetworkInfo()
```

## `Forma.Travel.ListDestinations(done)`

Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer

Discover connected operator network destinations with live capacity, queue depth, and availability.

Minimum runtime by role — server 0.11.0

- `done` → `FormaTravelListDestinationsCallback` One completion on the owning game thread unless the state stops
- Returns `FormaTravelListDestinationsResult`
- Completion data `FormaDestinationInfo[]`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Travel.Transfer, Travel.Resolve, Travel.GetNetworkInfo

```lua
local r = Forma.Travel.ListDestinations(onDests)
```

## `Forma.Travel.Cancel(transferId)`

Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer

Cancel a pending cross-server transfer before its commit point and release the reservation.

Minimum runtime by role — server 0.11.0

- `transferId` → `string` transfer id
- Returns `FormaResult`
- Failures already_committed, budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Travel.Transfer, Travel.Resolve, Travel.GetNetworkInfo

```lua
local r = Forma.Travel.Cancel("xfer-9001")
```

## `Forma.Travel.GetStatus(transferId)`

Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer

Inspect transfer state, destination, arrival anchor, and lease expiry timestamp.

Minimum runtime by role — server 0.11.0

- `transferId` → `string` transfer id
- Returns `FormaTravelGetStatusResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Travel.Transfer, Travel.Resolve, Travel.GetNetworkInfo

```lua
local r = Forma.Travel.GetStatus("xfer-9001")
```

## `Forma.Travel.RecoverTransfer(player, done)`

Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer

Reconcile a failed or reconnecting cross-server transfer and restore single-writer character ownership.

Minimum runtime by role — server 0.11.0

- `player` → `FormaPlayerId` Participant in the current instance
- `done` → `FormaTravelRecoverTransferCallback` One completion on the owning game thread unless the state stops
- Returns `FormaTravelRecoverTransferResult`
- Completion data `FormaTransferStatus`
- Failures budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Travel.Transfer, Travel.Resolve, Travel.GetNetworkInfo

```lua
local r = Forma.Travel.RecoverTransfer(playerId, onRecovered)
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

## `Forma.UI.PromptText(title, placeholder, maxLength, done)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Display a modal text input dialog returning the submitted string or cancelled.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `title` → `string` title
- `placeholder` → `string` placeholder
- `maxLength` → `integer` max length
- `done` → `FormaUIPromptTextCallback` One completion on the owning game thread unless the state stops
- Returns `FormaUIPromptTextResult`
- Completion data `string`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local r = Forma.UI.PromptText("Rename", "Enter name", 32, onText)
```

## `Forma.UI.PromptNumber(title, minimum, maximum, done)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Display a bounded numeric input dialog returning a finite number or cancelled.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `title` → `string` title
- `minimum` → `number` minimum
- `maximum` → `number` maximum
- `done` → `FormaUIPromptNumberCallback` One completion on the owning game thread unless the state stops
- Returns `FormaUIPromptNumberResult`
- Completion data `number`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local r = Forma.UI.PromptNumber("Deposit", 1, 10000, onAmount)
```

## `Forma.UI.ShowContextMenu(title, options, done)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Open a contextual menu returning the selected option ID.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `title` → `string` title
- `options` → `FormaMenuOption[]` options
- `done` → `FormaUIShowContextMenuCallback` One completion on the owning game thread unless the state stops
- Returns `FormaUIShowContextMenuResult`
- Completion data `string`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local r = Forma.UI.ShowContextMenu("Vehicle", menuOpts, onPick)
```

## `Forma.UI.ShowRadialMenu(options, done)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Open a radial wheel selection menu returning the selected option ID.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `options` → `FormaMenuOption[]` options
- `done` → `FormaUIShowRadialMenuCallback` One completion on the owning game thread unless the state stops
- Returns `FormaUIShowRadialMenuResult`
- Completion data `string`
- Failures budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local r = Forma.UI.ShowRadialMenu(radialOpts, onPick)
```

## `Forma.UI.SetLoadingScreen(screen)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create

Show, update progress on, or hide a branded local loading screen.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `screen` → `FormaLoadingScreen` screen
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related UI.Confirm, UI.Select, UI.Progress

```lua
local r = Forma.UI.SetLoadingScreen(loadCfg)
```

## `Forma.HUD.SetVisible(visible)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control

Request visibility of the local gameplay overlay. System safety indicators remain visible.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `visible` → `boolean` visible
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related HUD.SetElementVisible, HUD.RegisterElement, HUD.UpdateElement

```lua
Forma.HUD.SetVisible(false)
```

## `Forma.HUD.SetElementVisible(element, visible)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control

Show or hide an individual default HUD element such as minimap, health, ammo, or crosshair.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `element` → `FormaHudElement` element
- `visible` → `boolean` visible
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related HUD.SetVisible, HUD.RegisterElement, HUD.UpdateElement

```lua
local r = Forma.HUD.SetElementVisible("minimap", false)
```

## `Forma.HUD.RegisterElement(config)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control

Register a custom anchored HUD container with safe-area, layer, scaling, and opacity rules.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `config` → `FormaHudElementConfig` config
- Returns `FormaHUDRegisterElementResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related HUD.SetVisible, HUD.SetElementVisible, HUD.UpdateElement

```lua
local r = Forma.HUD.RegisterElement(hudCfg)
```

## `Forma.HUD.UpdateElement(handle, config)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control

Animate or update anchor, offset, scale, layer, visibility, or opacity of a custom HUD element.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `handle` → `FormaUIHandle` handle
- `config` → `FormaHudElementConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related HUD.SetVisible, HUD.SetElementVisible, HUD.RegisterElement

```lua
local r = Forma.HUD.UpdateElement(hudHandle, hudCfg)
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
- Related Screen.Project, Screen.GetMetrics, Screen.Deproject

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
- Related Screen.GetSize, Screen.GetMetrics, Screen.Deproject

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
- Related Screen.GetSize, Screen.Project, Screen.Deproject

```lua
local metrics = Forma.Screen.GetMetrics()
```

## `Forma.Screen.Deproject(pixel)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read

Convert a 2D viewport pixel coordinate into a world-space origin and unit direction ray.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `pixel` → `FormaVector2` pixel
- Returns `FormaScreenDeprojectResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Screen.GetSize, Screen.Project, Screen.GetMetrics

```lua
local r = Forma.Screen.Deproject({x=640,y=360})
```

## `Forma.Screen.Fade(fade)`

Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read

Animate a full-screen color fade transition within comfort limits.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `fade` → `FormaScreenFade` fade
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Screen.GetSize, Screen.Project, Screen.GetMetrics

```lua
local r = Forma.Screen.Fade(fadeCfg)
```

## `Forma.Screen.SetPostProcess(config)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · screen.read

Apply bounded color grading and post-processing overrides respecting accessibility limits.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `config` → `FormaPostProcessConfig` config
- Returns `FormaScreenSetPostProcessResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Screen.GetSize, Screen.Project, Screen.GetMetrics

```lua
local r = Forma.Screen.SetPostProcess(ppCfg)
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

## `Forma.WebUI.Destroy(view)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create

Destroy a WebUI view, cancel in-flight bridge requests, and release renderer memory.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
local r = Forma.WebUI.Destroy(view)
```

## `Forma.WebUI.SetVisible(view, visible)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create

Show or hide a WebUI view without tearing down its local DOM state.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `visible` → `boolean` visible
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
local r = Forma.WebUI.SetVisible(view, true)
```

## `Forma.WebUI.Navigate(view, path)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create

Navigate a WebUI view to another approved local packaged HTML entry inside the owning resource.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `path` → `string` path
- Returns `FormaResult`
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
local r = Forma.WebUI.Navigate(view, "ui/settings.html")
```

## `Forma.WebUI.SetFocus(view, keyboard, cursor)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create

Configure keyboard focus and cursor capture for a ready WebUI view while keeping system escape active.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `keyboard` → `boolean` keyboard
- `cursor` → `boolean` cursor
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
local r = Forma.WebUI.SetFocus(view, true, true)
```

## `Forma.WebUI.Configure(view, config)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create

Configure WebUI screen position, size, resolution, opacity, and z-order layer.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `config` → `FormaWebUIConfig` config
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
local r = Forma.WebUI.Configure(view, webCfg)
```

## `Forma.WebUI.OnError(view, callback)`

Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message

Observe local asset load failures, bridge timeouts, and script errors reported by a WebUI view.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- `callback` → `FormaErrorCallback` Non-yielding handler retained by this resource
- Returns `FormaWebUIOnErrorResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots, discard pending messages
- Related WebUI.Create, WebUI.Open, WebUI.Close

```lua
local r = Forma.WebUI.OnError(view, onWebErr)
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

## `Forma.World.SetVariant(variant)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · world.transition

Activate a supported cooked world variant on the current map.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `variant` → `string` variant
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related World.GetInfo, World.Transition, World.SetGravity

```lua
local r = Forma.World.SetVariant("winter")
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

## `Forma.Maps.Register(definition)`

Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · maps.read

Register a map descriptor and default spawn semantic in the active experience catalog.

Minimum runtime by role — standalone 0.9.0, server 0.9.0

- `definition` → `FormaMapDefinition` definition
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Maps.GetInfo, Maps.Find, Maps.Check

```lua
local r = Forma.Maps.Register(mapDef)
```

## `Forma.Maps.GetNamedLocations(map)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · maps.read

List authored named locations, interiors, and teleport destinations for a map.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `map` → `FormaMapId` map
- Returns `FormaMapsGetNamedLocationsResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Maps.GetInfo, Maps.Find, Maps.Check

```lua
local r = Forma.Maps.GetNamedLocations("city.default")
```

## `Forma.Maps.GetRoads(map)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · maps.read

Read road and path centerline segments exported with the map catalog.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `map` → `FormaMapId` map
- Returns `FormaMapsGetRoadsResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Maps.GetInfo, Maps.Find, Maps.Check

```lua
local r = Forma.Maps.GetRoads("city.default")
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

## `Forma.Entities.RegisterDefinition(definition)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create

Register a named entity definition binding a cooked asset, default tags, and simulation policy.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `definition` → `FormaEntityDefinition` definition
- Returns `FormaResult`
- Failures budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.RegisterDefinition(crateDef)
```

## `Forma.Entities.CreateAsync(asset, pose, done)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create

Asynchronously load and spawn an authoritative entity, returning a cancellable task handle.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `asset` → `FormaAssetId` asset
- `pose` → `FormaTransform` World transform in metres and degrees
- `done` → `FormaEntitiesCreateAsyncCallback` One completion on the owning game thread unless the state stops
- Returns `FormaEntitiesCreateAsyncResult`
- Completion data `FormaEntityHandle`
- Failures blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.CreateAsync("demo.crate", pose, onSpawned)
```

## `Forma.Entities.CreateBatch(items)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create

Spawn up to 64 authoritative entities in one bounded batch.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `items` → `FormaEntitySpawnItem[]` items
- Returns `FormaEntitiesCreateBatchResult`
- Failures blocked, budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.CreateBatch(spawnList)
```

## `Forma.Entities.Clone(entity, pose)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create

Clone a supported entity with its approved properties at a new world transform.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `pose` → `FormaTransform` World transform in metres and degrees
- Returns `FormaEntitiesCloneResult`
- Failures blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.Clone(sourceEntity, targetPose)
```

## `Forma.Entities.GetNetworkId(entity)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · entities.read

Read the authoritative multiplayer network identifier assigned to a replicated entity.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaEntitiesGetNetworkIdResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.GetNetworkId(entity)
```

## `Forma.Entities.FindByNetworkId(networkId)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · entities.read

Resolve a visible replicated entity handle by its multiplayer network identifier.

Minimum runtime by role — standalone 0.7.0, client 0.7.0, server 0.7.0

- `networkId` → `integer` network id
- Returns `FormaEntitiesFindByNetworkIdResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.FindByNetworkId(netId)
```

## `Forma.Entities.ReleaseControl(entity)`

Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · entities.control

Voluntarily release an active bounded control lease on an entity.

Minimum runtime by role — standalone 0.7.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.ReleaseControl(entity)
```

## `Forma.Entities.TransferOwnership(entity, player)`

Proposal · proposed · native pending · core · 0.7.0 · server · server · entities.control

Transfer network control ownership of a replicated entity to an authorized player.

Minimum runtime by role — server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `player` → `FormaPlayerId` Participant in the current instance
- Returns `FormaEntitiesTransferOwnershipResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.TransferOwnership(entity, playerId)
```

## `Forma.Entities.FindByTag(tag, limit)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Query visible entities carrying an exact tag up to the bounded limit.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `tag` → `string` tag
- `limit` → `integer` limit
- Returns `FormaEntitiesFindByTagResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.FindByTag("collectible", 32)
```

## `Forma.Entities.FindByDefinition(definitionId, limit)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Query visible entities spawned from a registered definition identifier.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `definitionId` → `string` definition id
- `limit` → `integer` limit
- Returns `FormaEntitiesFindByDefinitionResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.FindByDefinition("demo.crate", 32)
```

## `Forma.Entities.FindClosest(center, radius, tag)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Find the nearest visible entity matching a tag within search radius in metres.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `center` → `FormaVector3` center
- `radius` → `number` Interaction range in metres, greater than zero and at most ten
- `tag` → `string` tag
- Returns `FormaEntitiesFindClosestResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.FindClosest(pos, 25, "bench")
```

## `Forma.Entities.FindInZone(zoneId, limit)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Query visible entities currently inside a registered named zone.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `zoneId` → `string` zone id
- `limit` → `integer` limit
- Returns `FormaEntitiesFindInZoneResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.FindInZone("market.square", 64)
```

## `Forma.Entities.MoveSmooth(entity, pose, durationMs, easing)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit

Smoothly interpolate an entity transform over durationMs using the selected easing curve.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `pose` → `FormaTransform` World transform in metres and degrees
- `durationMs` → `integer` Duration in integer milliseconds
- `easing` → `FormaEasing` easing
- Returns `FormaResult`
- Failures blocked, budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.MoveSmooth(entity, targetPose, 500, "easeInOutQuad")
```

## `Forma.Entities.Teleport(entity, pose, options)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit

Teleport an entity with explicit ground alignment, surface alignment, and velocity preservation rules.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `pose` → `FormaTransform` World transform in metres and degrees
- `options` → `FormaTeleportOptions` options
- Returns `FormaResult`
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.Teleport(entity, targetPose, tpOpts)
```

## `Forma.Entities.SetRenderProperties(entity, patch)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit

Update closed entity visibility, opacity, collision, gravity, freeze, damageability, shadow, LOD, and draw distance properties.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `patch` → `FormaEntityRenderPatch` patch
- Returns `FormaResult`
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.SetRenderProperties(entity, renderPatch)
```

## `Forma.Entities.GetBounds(entity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read

Read world bounding box, pivot point, and orthonormal forward/right/up basis vectors.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- Returns `FormaEntitiesGetBoundsResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Entities.Create, Entities.Find, Entities.GetInfo

```lua
local r = Forma.Entities.GetBounds(entity)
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

## `Forma.Interactions.RegisterGroup(target, group, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Register a multi-option interaction group with priority, LOS, permission, and state conditions.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `target` → `FormaEntityId` target
- `group` → `FormaInteractionGroup` group
- `callback` → `FormaInteractionCallback` Non-yielding handler retained by this resource
- Returns `FormaInteractionsRegisterGroupResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local r = Forma.Interactions.RegisterGroup(entityId, atmGroup, onInteract)
```

## `Forma.Interactions.RegisterWorld(position, options, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Register a world-space coordinate interaction not tied to a single dynamic entity.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `position` → `FormaVector3` World point in metres
- `options` → `FormaActionOptions` options
- `callback` → `FormaInteractionCallback` Non-yielding handler retained by this resource
- Returns `FormaInteractionsRegisterWorldResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local r = Forma.Interactions.RegisterWorld(pos, doorOpts, onUse)
```

## `Forma.Interactions.RegisterZone(zoneId, options, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Register an interaction available whenever an eligible player stands inside a named zone.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `zoneId` → `string` zone id
- `options` → `FormaActionOptions` options
- `callback` → `FormaInteractionCallback` Non-yielding handler retained by this resource
- Returns `FormaInteractionsRegisterZoneResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local r = Forma.Interactions.RegisterZone("shop.counter", shopOpts, onShop)
```

## `Forma.Interactions.RegisterByModel(asset, options, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Bind a creator-defined interaction across all instances of an approved model asset without C++.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `asset` → `FormaAssetId` asset
- `options` → `FormaActionOptions` options
- `callback` → `FormaInteractionCallback` Non-yielding handler retained by this resource
- Returns `FormaInteractionsRegisterByModelResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local r = Forma.Interactions.RegisterByModel("forma.prop.bench", sitOpts, onSit)
```

## `Forma.Interactions.RegisterByTag(tag, options, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Bind an interaction definition to all entities carrying an exact tag.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `tag` → `string` tag
- `options` → `FormaActionOptions` options
- `callback` → `FormaInteractionCallback` Non-yielding handler retained by this resource
- Returns `FormaInteractionsRegisterByTagResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local r = Forma.Interactions.RegisterByTag("vending", vendOpts, onVend)
```

## `Forma.Interactions.UpdateOptions(interaction, options)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Dynamically update an active interaction's label, icon, hold duration, radius, or slot count.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `interaction` → `FormaInteractionHandle` Active registration returned by Interactions.Register
- `options` → `FormaActionOptions` options
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local r = Forma.Interactions.UpdateOptions(handle, updatedOpts)
```

## `Forma.Interactions.GetOccupancy(interaction)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · interactions.read

Inspect current Smart Object slot capacity, reservations, and active occupants.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `interaction` → `FormaInteractionHandle` Active registration returned by Interactions.Register
- Returns `FormaInteractionsGetOccupancyResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local r = Forma.Interactions.GetOccupancy(handle)
```

## `Forma.Interactions.SetAlignment(interaction, alignment)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · interactions.register

Configure character entry and exit alignment transforms for a Smart Object interaction.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `interaction` → `FormaInteractionHandle` Active registration returned by Interactions.Register
- `alignment` → `FormaInteractionAlignment` alignment
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Interactions.Register, Interactions.SetAvailable, Interactions.Complete

```lua
local r = Forma.Interactions.SetAlignment(handle, alignCfg)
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
- Related Zones.RegisterShape, Zones.Remove, Zones.GetOccupants

```lua
local area = Forma.Zones.Register(bounds,function(id,inside) Forma.Log.Info(id..tostring(inside)) end,"demo.lobby")
```

## `Forma.Zones.RegisterShape(shape, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register

Register a box, sphere, polygon, cylinder, capsule, moving, nested, or height-restricted zone.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `shape` → `FormaZoneShape` shape
- `callback` → `FormaZoneCallback` Non-yielding handler retained by this resource
- Returns `FormaZonesRegisterShapeResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Zones.Register, Zones.Remove, Zones.GetOccupants

```lua
local r = Forma.Zones.RegisterShape(polyZone, onZone)
```

## `Forma.Zones.Remove(zone)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register

Remove an active registered zone and stop occupancy callbacks.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `zone` → `FormaSubscriptionHandle` zone
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Zones.Register, Zones.RegisterShape, Zones.GetOccupants

```lua
local r = Forma.Zones.Remove(zoneHandle)
```

## `Forma.Zones.GetOccupants(zoneId)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register

Snapshot players and entities currently inside a named registered zone.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `zoneId` → `string` zone id
- Returns `FormaZonesGetOccupantsResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Zones.Register, Zones.RegisterShape, Zones.Remove

```lua
local r = Forma.Zones.GetOccupants("market.square")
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

## `Forma.Physics.RaycastMulti(origin, destination, limit)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read

Perform an ordered multi-hit line trace returning surface materials and blocking flags.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `origin` → `FormaVector3` origin
- `destination` → `FormaVector3` Registered travel alias
- `limit` → `integer` limit
- Returns `FormaPhysicsRaycastMultiResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local r = Forma.Physics.RaycastMulti(a, b, 8)
```

## `Forma.Physics.GroundCheck(position, maxDistance)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read

Probe downward from position to detect ground elevation, normal, and physical surface material.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `position` → `FormaVector3` World point in metres
- `maxDistance` → `number` max distance
- Returns `FormaPhysicsGroundCheckResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local r = Forma.Physics.GroundCheck(pos, 5)
```

## `Forma.Physics.SetVelocity(entity, velocity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control

Set linear velocity in m/s on a simulated physics body.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `velocity` → `FormaVector3` velocity
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local r = Forma.Physics.SetVelocity(entity, {x=0,y=0,z=5})
```

## `Forma.Physics.SetAngularVelocity(entity, angularVelocity)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control

Set angular velocity in deg/s on a simulated physics body.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `angularVelocity` → `FormaVector3` angular velocity
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local r = Forma.Physics.SetAngularVelocity(entity, {x=0,y=0,z=90})
```

## `Forma.Physics.SetSleeping(entity, sleeping)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control

Wake or put to sleep a simulated physics body.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `sleeping` → `boolean` sleeping
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local r = Forma.Physics.SetSleeping(entity, false)
```

## `Forma.Physics.SetCollisionFilter(entity, filter)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control

Assign collision group, channel mask, and contact event policy on an entity.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `entity` → `FormaEntityHandle` entity
- `filter` → `FormaCollisionFilter` filter
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local r = Forma.Physics.SetCollisionFilter(entity, filterCfg)
```

## `Forma.Physics.CreateConstraint(config)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control

Create a fixed, hinge, spring, slider, ballJoint, or cable physics constraint between two bodies.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `config` → `FormaConstraintConfig` config
- Returns `FormaPhysicsCreateConstraintResult`
- Failures budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local r = Forma.Physics.CreateConstraint(hingeCfg)
```

## `Forma.Physics.ReleaseConstraint(constraint)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control

Release and destroy an active physics constraint handle.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `constraint` → `FormaConstraintHandle` constraint
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local r = Forma.Physics.ReleaseConstraint(constraintHandle)
```

## `Forma.Physics.ApplyForceAt(entity, force, point)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control

Apply a world force in newtons at a world point in metres for one physics step. Reject non-simulated bodies and lever arms over 100 m.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `entity` → `FormaEntityHandle` entity
- `force` → `FormaVector3` force
- `point` → `FormaVector3` point
- Returns `FormaResult`
- Failures budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.Overlap, Physics.ApplyForce

```lua
local result = Forma.Physics.ApplyForceAt(body, {x=10,y=0,z=0}, {x=0,y=1,z=0})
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
- Related Environment.SetSurface, Environment.SetCalendar, Environment.GetSunState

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
- Related Environment.Set, Environment.SetCalendar, Environment.GetSunState

```lua
local result = Forma.Environment.SetSurface(road,"lane","demo.ice")
```

## `Forma.Environment.SetCalendar(calendar)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · environment.control

Configure world date, calendar time, time speed scale, and freeze state.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `calendar` → `FormaCalendarConfig` calendar
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Environment.Set, Environment.SetSurface, Environment.GetSunState

```lua
local r = Forma.Environment.SetCalendar(calCfg)
```

## `Forma.Environment.GetSunState()`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · world.read

Read sunrise hour, sunset hour, sun direction vector, and normalized daylight factor.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- Returns `FormaEnvironmentGetSunStateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, discard detached snapshot, expire any borrowed token with its owner generation
- Related Environment.Set, Environment.SetSurface, Environment.SetCalendar

```lua
local r = Forma.Environment.GetSunState()
```

## `Forma.Environment.SetSky(sky)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control

Configure cloud coverage, atmospheric density, visibility range, and sky tint.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `sky` → `FormaSkyConfig` sky
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Environment.Set, Environment.SetSurface, Environment.SetCalendar

```lua
local r = Forma.Environment.SetSky(skyCfg)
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
- Related Navigation.Project, Navigation.FindPath, Navigation.ValidatePath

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
- Related Navigation.RequestPath, Navigation.FindPath, Navigation.ValidatePath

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
- Related Navigation.RequestPath, Navigation.Project, Navigation.ValidatePath

```lua
local result = Forma.Navigation.FindPath(start,finish,{profile="demo.wolf",radius=0.4,avoid={}}, function(result) if result.success then accept(result.data) end end)
```

## `Forma.Navigation.ValidatePath(points, profile)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · navigation.read

Validate whether an ordered sequence of waypoints remains navigable for the agent profile.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `points` → `FormaVector3[]` points
- `profile` → `FormaAssetId` profile
- Returns `FormaNavigationValidatePathResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Navigation.RequestPath, Navigation.Project, Navigation.FindPath

```lua
local r = Forma.Navigation.ValidatePath(route, "demo.walker")
```

## `Forma.Navigation.FindReachable(origin, radius, profile)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · navigation.read

Find a reachable navmesh position within radius metres of origin.

Minimum runtime by role — standalone 0.8.0, client 0.8.0, server 0.8.0

- `origin` → `FormaVector3` origin
- `radius` → `number` Interaction range in metres, greater than zero and at most ten
- `profile` → `FormaAssetId` profile
- Returns `FormaNavigationFindReachableResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Navigation.RequestPath, Navigation.Project, Navigation.FindPath

```lua
local r = Forma.Navigation.FindReachable(pos, 12, "demo.walker")
```

## `Forma.Navigation.AddDynamicLink(link)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · navigation.read

Register a temporary runtime navigation link connecting two navmesh positions.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `link` → `FormaNavLink` link
- Returns `FormaNavigationAddDynamicLinkResult`
- Failures budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Navigation.RequestPath, Navigation.Project, Navigation.FindPath

```lua
local r = Forma.Navigation.AddDynamicLink(bridgeLink)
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

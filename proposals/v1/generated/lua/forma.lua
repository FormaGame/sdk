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

---@alias FormaDrawItem FormaDrawText|FormaDrawRect|FormaDrawLine|FormaDrawSprite|FormaWorldLabel|FormaDrawCircle|FormaDrawArc|FormaDrawPolygon|FormaDrawGradient|FormaDrawProgress|FormaWorldMarker|FormaDebugShape

---@alias FormaComponentConfig FormaMeshComponent|FormaRigComponent|FormaLightComponent|FormaSourceComponent|FormaLensComponent|FormaVolumeComponent|FormaTriggerComponent|FormaInteractionComponent|FormaParticleComponent|FormaBodyOptions|FormaMotionComponent|FormaStatsComponent|FormaVitalComponent|FormaObstacleComponent|FormaTransformComponent|FormaConstraintComponent|FormaAnimationComponent|FormaDamageReceiverComponent|FormaInventoryAttachmentComponent|FormaEquipmentAttachmentComponent|FormaVehicleSeatComponent|FormaWheelComponent|FormaSocketComponent|FormaWorldUIComponent|FormaDecalComponent|FormaReplicatedStateComponent|FormaScriptDataComponent

---@alias FormaResourceState "discovered"|"validating"|"ready"|"starting"|"running"|"stopping"|"stopped"|"disabled"|"failed"

---@alias FormaArgumentType "string"|"integer"|"float"|"boolean"|"enum"|"vector3"|"text"

---@alias FormaResultCode "already_committed"|"blocked"|"budget_exceeded"|"callback_error"|"cancelled"|"conflict"|"dependency_failed"|"disconnected"|"duplicate_command"|"duplicate_registration"|"error"|"incompatible"|"invalid_arguments"|"invalid_handle"|"invalid_payload"|"missing_export"|"missing_key"|"missing_resource"|"not_found"|"not_owned"|"permission_denied"|"provider_stopped"|"quota_exceeded"|"recursion_limit"|"resource_stopping"|"streamed_out"|"timeout"|"type_mismatch"|"unavailable"|"unknown_command"|"unsupported_environment"|"invalid_name"|"invalid_definition"|"reserved"|"not_shared"|"unknown_parent"|"limit_reached"|"not_owner"|"not_registered"|"invalid_result"|"ok"

---@alias FormaEnvironment "shared"|"client"|"server"

---@alias FormaMode "standalone"|"listen"|"dedicated"|"remote"

---@alias FormaMovementMode "walk"|"swim"|"fly"|"locked"|"sprint"|"crouch"|"prone"|"slide"|"climb"|"mantle"|"vault"|"crawl"|"zeroGravity"|"custom"|"jog"|"run"|"jump"|"doubleJump"|"fall"|"land"|"dive"|"parkour"|"wallRun"|"wallJump"|"hover"|"glide"

---@alias FormaPhase "begin"|"complete"|"cancel"

---@alias FormaScope "resource"|"player"|"character"|"experience"|"server"|"network"|"entity"|"session"

---@alias FormaSeatState "available"|"reserved"|"occupied"

---@alias FormaAdmission "approved"|"queued"|"denied"

---@alias FormaInputPhase "pressed"|"released"|"axis"|"held"|"repeated"|"doublePress"|"longPress"|"chord"

---@alias FormaRole "standalone"|"client"|"server"

---@alias FormaFieldKind "string"|"integer"|"number"|"boolean"

---@alias FormaModifierOp "add"|"multiply"

---@alias FormaFacing "velocity"|"input"|"fixed"

---@alias FormaIKChain "gaze"|"leftHand"|"rightHand"|"leftFoot"|"rightFoot"

---@alias FormaSweepKind "ray"|"sphere"|"box"|"capsule"

---@alias FormaVehicleClass "car"|"motorcycle"|"truck"|"boat"|"aircraft"|"helicopter"|"bicycle"|"registered"|"bus"|"trailer"|"train"

---@alias FormaDriveKind "front"|"rear"|"all"|"tracked"|"marine"|"flight"|"pedal"|"custom"

---@alias FormaIndicator "off"|"left"|"right"|"hazards"

---@alias FormaLifeState "alive"|"down"|"dead"

---@alias FormaOrderKind "follow"|"patrol"|"pursue"|"interact"|"moveTo"|"flee"|"wander"|"wait"|"lookAt"|"faceDirection"|"enterVehicle"|"exitVehicle"|"driveTo"|"playAnimation"|"scenario"|"escort"|"guard"|"investigate"

---@alias FormaControl "move"|"look"|"jump"|"action"|"fire"

---@alias FormaRelation "hostile"|"neutral"|"friendly"

---@alias FormaFrameDirection "world"|"local"

---@alias FormaRootMotion "ignore"|"authored"

---@alias FormaWidgetKind "row"|"column"|"label"|"image"|"button"|"field"|"slider"|"progress"

---@alias FormaUsePhase "press"|"release"|"cancel"

---@alias FormaEasing "linear"|"easeInQuad"|"easeOutQuad"|"easeInOutQuad"|"easeInCubic"|"easeOutCubic"|"easeInOutCubic"|"easeInSine"|"easeOutSine"|"easeInOutSine"|"smoothstep"|"smootherstep"

---@alias FormaTickPolicy "default"|"always"|"whenVisible"|"never"

---@alias FormaConstraintKind "fixed"|"hinge"|"spring"|"slider"|"ballJoint"|"cable"

---@alias FormaConnectionState "connecting"|"deferred"|"ready"|"disconnecting"

---@alias FormaAppearanceCategory "body"|"skin"|"face"|"eyes"|"eyebrows"|"nose"|"jaw"|"cheeks"|"mouth"|"ears"|"hair"|"facialHair"|"makeup"|"tattoos"|"scars"|"blemishes"|"accessories"

---@alias FormaCameraMode "firstPerson"|"thirdPerson"|"free"|"orbit"|"follow"|"fixed"|"topDown"|"isometric"|"sideScrolling"|"spectator"|"cinematic"|"vehicle"|"drone"|"security"

---@alias FormaInputDevice "keyboardMouse"|"gamepad"|"wheel"|"flightStick"|"touch"

---@alias FormaZoneKind "box"|"sphere"|"polygon"|"cylinder"|"capsule"

---@alias FormaSurfaceCondition "dry"|"damp"|"wet"|"snowy"|"icy"|"muddy"

---@alias FormaPaintFinish "gloss"|"metallic"|"pearlescent"|"matte"|"chrome"|"satin"

---@alias FormaTransmissionKind "automatic"|"manual"|"sequential"

---@alias FormaDifferentialKind "open"|"limitedSlip"|"locked"|"torqueVectoring"

---@alias FormaHandlingProperty "mass"|"torque"|"maxRpm"|"idleRpm"|"horsepower"|"engineBraking"|"throttleResponse"|"flywheelInertia"|"forcedInductionBoost"|"finalDriveRatio"|"clutchStrength"|"shiftDurationMs"|"frontTorqueSplit"|"steering"|"steeringSensitivity"|"steeringSpeed"|"steeringAssist"|"rideHeight"|"suspensionStiffness"|"suspensionDamping"|"suspensionCompression"|"suspensionRebound"|"suspensionTravel"|"antiRollStiffness"|"wheelRadius"|"wheelWidth"|"wheelMass"|"tirePressurePsi"|"tireGrip"|"tyreFriction"|"brakeForce"|"brakeBias"|"handbrakeForce"|"dragCoefficient"|"downforce"|"cruiseControlKph"|"speedLimitKph"

---@alias FormaStackPolicy "refresh"|"stack"|"ignore"|"replace"

---@alias FormaHudElement "health"|"armor"|"stamina"|"minimap"|"ammo"|"crosshair"|"compass"|"vehicleSpeed"|"chat"|"notifications"

---@alias FormaAnchor "topLeft"|"topCenter"|"topRight"|"middleLeft"|"center"|"middleRight"|"bottomLeft"|"bottomCenter"|"bottomRight"

---@alias FormaVoiceChannelKind "proximity"|"radio"|"call"|"team"

---@alias FormaLightKind "point"|"spot"|"area"

---@alias FormaDoorPart "frontLeft"|"frontRight"|"rearLeft"|"rearRight"|"hood"|"trunk"

---@alias FormaPartAction "open"|"close"|"break"

---@alias FormaStateScope "global"|"experience"|"server"|"instance"|"player"|"character"|"entity"|"vehicle"|"resource"

---@alias FormaDormancyMode "awake"|"dormantAll"|"initialOnly"|"never"

---@alias FormaModerationAction "kick"|"ban"|"unban"|"warn"

---@alias FormaHttpMethod "GET"|"POST"|"PUT"|"PATCH"|"DELETE"

---@alias FormaAssetKind "map"|"interior"|"building"|"prop"|"staticMesh"|"skeletalMesh"|"characterRig"|"clothing"|"vehicle"|"vehiclePart"|"animation"|"weapon"|"material"|"texture"|"audio"|"video"|"particle"|"font"|"uiBundle"|"navigation"|"interaction"

---@alias FormaTransferState "pending"|"admitted"|"inTransit"|"arrived"|"cancelled"|"expired"|"failed"|"recovered"

---@alias FormaNativeName "application.suspending"|"experience.loaded"|"resource.changed"|"dependency.changed"|"world.ready"|"map.changed"|"player.joined"|"player.left"|"character.selected"|"character.spawned"|"movement.changed"|"animation.notify"|"clothing.changed"|"health.changed"|"damage.applied"|"health.died"|"entity.created"|"entity.destroyed"|"streaming.changed"|"physics.contact"|"interaction.changed"|"zone.entered"|"zone.exited"|"vehicle.seat"|"weapon.fired"|"input.action"|"camera.changed"|"ui.focus"|"session.changed"|"connection.changed"|"storage.committed"|"travel.completed"|"ai.finished"|"experience.stopping"|"resource.failed"|"character.removed"|"animation.ended"|"vehicle.damaged"|"weapon.reloaded"|"interaction.progress"|"ui.ready"|"travel.failed"|"application.resumed"|"experience.failed"|"world.leaving"|"player.possessed"|"player.released"|"character.created"|"character.saved"|"character.deleted"|"appearance.changed"|"attribute.changed"|"motion.landed"|"motion.corrected"|"ragdoll.changed"|"entity.entered"|"entity.left"|"entity.metadata"|"component.changed"|"attachment.changed"|"interaction.focus"|"interaction.available"|"vehicle.engine"|"vehicle.systems"|"weapon.equipped"|"health.recovered"|"input.rebound"|"camera.restored"|"ui.closed"|"audio.ended"|"voice.changed"|"network.disconnected"|"state.deleted"|"instance.changed"|"storage.deleted"|"travel.started"|"feature.changed"|"game.changed"|"weather.changed"|"ai.perceived"|"player.ready"|"player.team"|"player.frozen"|"character.despawned"|"character.cloned"|"entity.ownership"|"entity.cloned"|"physics.constraintbroken"|"vehicle.door"|"vehicle.window"|"vehicle.lights"|"vehicle.trailer"|"vehicle.handling"|"vehicle.visuals"|"health.incapacitated"|"health.revived"|"status.applied"|"status.removed"|"status.expired"|"weapon.holstered"|"weapon.projectileimpact"|"weapon.meleehit"|"input.device"|"camera.mode"|"weather.lightning"|"environment.calendar"|"audio.zone"|"voice.channel"|"voice.muted"|"instance.created"|"instance.destroyed"|"server.maintenance"|"server.moderation"|"resource.reloaded"|"travel.cancelled"

---@alias FormaHookTarget "character.spawn"|"character.respawn"|"damage.apply"|"health.change"|"vehicle.enter"|"vehicle.exit"|"interaction.begin"|"interaction.complete"|"entity.create"|"entity.destroy"|"weapon.equip"|"movement.change"|"camera.change"|"player.possess"|"player.teleport"|"clothing.equip"|"appearance.apply"|"attribute.set"|"vehicle.engine"|"weapon.fire"|"weapon.reload"|"movement.traverse"|"entity.transform"|"world.transition"|"ai.order"|"connection.decide"|"server.kick"|"server.announce"|"health.incapacitate"|"status.apply"|"vehicle.handling"|"vehicle.repair"|"weapon.projectile"|"weather.change"|"environment.calendar"|"instance.move"|"travel.request"|"entity.ownership"|"physics.constraint"|"resource.reload"

---@alias FormaComponentKind "staticMesh"|"skeletalMesh"|"light"|"audioSource"|"camera"|"collision"|"trigger"|"interaction"|"particle"|"physics"|"movement"|"attributes"|"health"|"navigationObstacle"|"transform"|"physicsConstraint"|"animation"|"damageReceiver"|"inventoryAttachment"|"equipmentAttachment"|"vehicleSeat"|"wheel"|"socket"|"worldUI"|"decal"|"replicatedState"|"scriptData"

---@alias FormaFeatureSlot "hud"|"interaction"|"respawn"|"camera"|"selection"|"movement"|"map"|"input"|"controller"|"combat"|"damage"|"weather"|"minimap"|"voice"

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

---@alias FormaErrorCallback fun(code: string, message: string)

---@alias FormaConfigReloadCallback fun(keys: string[])

---@alias FormaStorageWatchCallback fun(key: FormaKey, revision: integer)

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

---@alias FormaPlayerReadyEventCallback fun(event: FormaPlayerReadyEvent)

---@alias FormaPlayerTeamEventCallback fun(event: FormaPlayerTeamEvent)

---@alias FormaPlayerFrozenEventCallback fun(event: FormaPlayerFrozenEvent)

---@alias FormaCharacterDespawnedEventCallback fun(event: FormaCharacterDespawnedEvent)

---@alias FormaCharacterClonedEventCallback fun(event: FormaCharacterClonedEvent)

---@alias FormaEntityOwnershipEventCallback fun(event: FormaEntityOwnershipEvent)

---@alias FormaEntityClonedEventCallback fun(event: FormaEntityClonedEvent)

---@alias FormaPhysicsConstraintbrokenEventCallback fun(event: FormaPhysicsConstraintbrokenEvent)

---@alias FormaVehicleDoorEventCallback fun(event: FormaVehicleDoorEvent)

---@alias FormaVehicleWindowEventCallback fun(event: FormaVehicleWindowEvent)

---@alias FormaVehicleLightsEventCallback fun(event: FormaVehicleLightsEvent)

---@alias FormaVehicleTrailerEventCallback fun(event: FormaVehicleTrailerEvent)

---@alias FormaVehicleHandlingEventCallback fun(event: FormaVehicleHandlingEvent)

---@alias FormaVehicleVisualsEventCallback fun(event: FormaVehicleVisualsEvent)

---@alias FormaHealthIncapacitatedEventCallback fun(event: FormaHealthIncapacitatedEvent)

---@alias FormaHealthRevivedEventCallback fun(event: FormaHealthRevivedEvent)

---@alias FormaStatusAppliedEventCallback fun(event: FormaStatusAppliedEvent)

---@alias FormaStatusRemovedEventCallback fun(event: FormaStatusRemovedEvent)

---@alias FormaStatusExpiredEventCallback fun(event: FormaStatusExpiredEvent)

---@alias FormaWeaponHolsteredEventCallback fun(event: FormaWeaponHolsteredEvent)

---@alias FormaWeaponProjectileimpactEventCallback fun(event: FormaWeaponProjectileimpactEvent)

---@alias FormaWeaponMeleehitEventCallback fun(event: FormaWeaponMeleehitEvent)

---@alias FormaInputDeviceEventCallback fun(event: FormaInputDeviceEvent)

---@alias FormaCameraModeEventCallback fun(event: FormaCameraModeEvent)

---@alias FormaWeatherLightningEventCallback fun(event: FormaWeatherLightningEvent)

---@alias FormaEnvironmentCalendarEventCallback fun(event: FormaEnvironmentCalendarEvent)

---@alias FormaAudioZoneEventCallback fun(event: FormaAudioZoneEvent)

---@alias FormaVoiceChannelEventCallback fun(event: FormaVoiceChannelEvent)

---@alias FormaVoiceMutedEventCallback fun(event: FormaVoiceMutedEvent)

---@alias FormaInstanceCreatedEventCallback fun(event: FormaInstanceCreatedEvent)

---@alias FormaInstanceDestroyedEventCallback fun(event: FormaInstanceDestroyedEvent)

---@alias FormaServerMaintenanceEventCallback fun(event: FormaServerMaintenanceEvent)

---@alias FormaServerModerationEventCallback fun(event: FormaServerModerationEvent)

---@alias FormaResourceReloadedEventCallback fun(event: FormaResourceReloadedEvent)

---@alias FormaTravelCancelledEventCallback fun(event: FormaTravelCancelledEvent)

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

---@alias FormaConnectionDecidePlanner fun(ctx: FormaConnectionDecideInput): FormaConnectionDecideDecision

---@alias FormaConnectionDecideObserver fun(ctx: FormaConnectionDecideInput)

---@alias FormaServerKickPlanner fun(ctx: FormaServerKickInput): FormaServerKickDecision

---@alias FormaServerKickObserver fun(ctx: FormaServerKickInput)

---@alias FormaServerAnnouncePlanner fun(ctx: FormaServerAnnounceInput): FormaServerAnnounceDecision

---@alias FormaServerAnnounceObserver fun(ctx: FormaServerAnnounceInput)

---@alias FormaHealthIncapacitatePlanner fun(ctx: FormaHealthIncapacitateInput): FormaHealthIncapacitateDecision

---@alias FormaHealthIncapacitateObserver fun(ctx: FormaHealthIncapacitateInput)

---@alias FormaStatusApplyPlanner fun(ctx: FormaStatusApplyInput): FormaStatusApplyDecision

---@alias FormaStatusApplyObserver fun(ctx: FormaStatusApplyInput)

---@alias FormaVehicleHandlingPlanner fun(ctx: FormaVehicleHandlingInput): FormaVehicleHandlingDecision

---@alias FormaVehicleHandlingObserver fun(ctx: FormaVehicleHandlingInput)

---@alias FormaVehicleRepairPlanner fun(ctx: FormaVehicleRepairInput): FormaVehicleRepairDecision

---@alias FormaVehicleRepairObserver fun(ctx: FormaVehicleRepairInput)

---@alias FormaWeaponProjectilePlanner fun(ctx: FormaWeaponProjectileInput): FormaWeaponProjectileDecision

---@alias FormaWeaponProjectileObserver fun(ctx: FormaWeaponProjectileInput)

---@alias FormaWeatherChangePlanner fun(ctx: FormaWeatherChangeInput): FormaWeatherChangeDecision

---@alias FormaWeatherChangeObserver fun(ctx: FormaWeatherChangeInput)

---@alias FormaEnvironmentCalendarPlanner fun(ctx: FormaEnvironmentCalendarInput): FormaEnvironmentCalendarDecision

---@alias FormaEnvironmentCalendarObserver fun(ctx: FormaEnvironmentCalendarInput)

---@alias FormaInstanceMovePlanner fun(ctx: FormaInstanceMoveInput): FormaInstanceMoveDecision

---@alias FormaInstanceMoveObserver fun(ctx: FormaInstanceMoveInput)

---@alias FormaTravelRequestPlanner fun(ctx: FormaTravelRequestInput): FormaTravelRequestDecision

---@alias FormaTravelRequestObserver fun(ctx: FormaTravelRequestInput)

---@alias FormaEntityOwnershipPlanner fun(ctx: FormaEntityOwnershipInput): FormaEntityOwnershipDecision

---@alias FormaEntityOwnershipObserver fun(ctx: FormaEntityOwnershipInput)

---@alias FormaPhysicsConstraintPlanner fun(ctx: FormaPhysicsConstraintInput): FormaPhysicsConstraintDecision

---@alias FormaPhysicsConstraintObserver fun(ctx: FormaPhysicsConstraintInput)

---@alias FormaResourceReloadPlanner fun(ctx: FormaResourceReloadInput): FormaResourceReloadDecision

---@alias FormaResourceReloadObserver fun(ctx: FormaResourceReloadInput)

---@alias FormaNativeCallback fun(event: FormaApplicationSuspendingEvent|FormaExperienceLoadedEvent|FormaResourceChangedEvent|FormaDependencyChangedEvent|FormaWorldReadyEvent|FormaMapChangedEvent|FormaPlayerJoinedEvent|FormaPlayerLeftEvent|FormaCharacterSelectedEvent|FormaCharacterSpawnedEvent|FormaMovementChangedEvent|FormaAnimationNotifyEvent|FormaClothingChangedEvent|FormaHealthChangedEvent|FormaDamageAppliedEvent|FormaHealthDiedEvent|FormaEntityCreatedEvent|FormaEntityDestroyedEvent|FormaStreamingChangedEvent|FormaPhysicsContactEvent|FormaInteractionChangedEvent|FormaZoneEnteredEvent|FormaZoneExitedEvent|FormaVehicleSeatEvent|FormaWeaponFiredEvent|FormaInputActionEvent|FormaCameraChangedEvent|FormaUiFocusEvent|FormaSessionChangedEvent|FormaConnectionChangedEvent|FormaStorageCommittedEvent|FormaTravelCompletedEvent|FormaAiFinishedEvent|FormaExperienceStoppingEvent|FormaResourceFailedEvent|FormaCharacterRemovedEvent|FormaAnimationEndedEvent|FormaVehicleDamagedEvent|FormaWeaponReloadedEvent|FormaInteractionProgressEvent|FormaUiReadyEvent|FormaTravelFailedEvent|FormaApplicationResumedEvent|FormaExperienceFailedEvent|FormaWorldLeavingEvent|FormaPlayerPossessedEvent|FormaPlayerReleasedEvent|FormaCharacterCreatedEvent|FormaCharacterSavedEvent|FormaCharacterDeletedEvent|FormaAppearanceChangedEvent|FormaAttributeChangedEvent|FormaMotionLandedEvent|FormaMotionCorrectedEvent|FormaRagdollChangedEvent|FormaEntityEnteredEvent|FormaEntityLeftEvent|FormaEntityMetadataEvent|FormaComponentChangedEvent|FormaAttachmentChangedEvent|FormaInteractionFocusEvent|FormaInteractionAvailableEvent|FormaVehicleEngineEvent|FormaVehicleSystemsEvent|FormaWeaponEquippedEvent|FormaHealthRecoveredEvent|FormaInputReboundEvent|FormaCameraRestoredEvent|FormaUiClosedEvent|FormaAudioEndedEvent|FormaVoiceChangedEvent|FormaNetworkDisconnectedEvent|FormaStateDeletedEvent|FormaInstanceChangedEvent|FormaStorageDeletedEvent|FormaTravelStartedEvent|FormaFeatureChangedEvent|FormaGameChangedEvent|FormaWeatherChangedEvent|FormaAiPerceivedEvent|FormaPlayerReadyEvent|FormaPlayerTeamEvent|FormaPlayerFrozenEvent|FormaCharacterDespawnedEvent|FormaCharacterClonedEvent|FormaEntityOwnershipEvent|FormaEntityClonedEvent|FormaPhysicsConstraintbrokenEvent|FormaVehicleDoorEvent|FormaVehicleWindowEvent|FormaVehicleLightsEvent|FormaVehicleTrailerEvent|FormaVehicleHandlingEvent|FormaVehicleVisualsEvent|FormaHealthIncapacitatedEvent|FormaHealthRevivedEvent|FormaStatusAppliedEvent|FormaStatusRemovedEvent|FormaStatusExpiredEvent|FormaWeaponHolsteredEvent|FormaWeaponProjectileimpactEvent|FormaWeaponMeleehitEvent|FormaInputDeviceEvent|FormaCameraModeEvent|FormaWeatherLightningEvent|FormaEnvironmentCalendarEvent|FormaAudioZoneEvent|FormaVoiceChannelEvent|FormaVoiceMutedEvent|FormaInstanceCreatedEvent|FormaInstanceDestroyedEvent|FormaServerMaintenanceEvent|FormaServerModerationEvent|FormaResourceReloadedEvent|FormaTravelCancelledEvent)

---@alias FormaHookObserver fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput|FormaPlayerPossessInput|FormaPlayerTeleportInput|FormaClothingEquipInput|FormaAppearanceApplyInput|FormaAttributeSetInput|FormaVehicleEngineInput|FormaWeaponFireInput|FormaWeaponReloadInput|FormaMovementTraverseInput|FormaEntityTransformInput|FormaWorldTransitionInput|FormaAiOrderInput|FormaConnectionDecideInput|FormaServerKickInput|FormaServerAnnounceInput|FormaHealthIncapacitateInput|FormaStatusApplyInput|FormaVehicleHandlingInput|FormaVehicleRepairInput|FormaWeaponProjectileInput|FormaWeatherChangeInput|FormaEnvironmentCalendarInput|FormaInstanceMoveInput|FormaTravelRequestInput|FormaEntityOwnershipInput|FormaPhysicsConstraintInput|FormaResourceReloadInput)

---@alias FormaHookDecisionCallback fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput|FormaPlayerPossessInput|FormaPlayerTeleportInput|FormaClothingEquipInput|FormaAppearanceApplyInput|FormaAttributeSetInput|FormaVehicleEngineInput|FormaWeaponFireInput|FormaWeaponReloadInput|FormaMovementTraverseInput|FormaEntityTransformInput|FormaWorldTransitionInput|FormaAiOrderInput|FormaConnectionDecideInput|FormaServerKickInput|FormaServerAnnounceInput|FormaHealthIncapacitateInput|FormaStatusApplyInput|FormaVehicleHandlingInput|FormaVehicleRepairInput|FormaWeaponProjectileInput|FormaWeatherChangeInput|FormaEnvironmentCalendarInput|FormaInstanceMoveInput|FormaTravelRequestInput|FormaEntityOwnershipInput|FormaPhysicsConstraintInput|FormaResourceReloadInput): FormaHookDecision

---@alias FormaAssetsLoadCallback fun(result: FormaAssetsLoadCompletion)

---@alias FormaAssetsPreloadCallback fun(result: FormaAssetsPreloadCompletion)

---@alias FormaExportsRequestCallback fun(result: FormaExportsRequestCompletion)

---@alias FormaRagdollRecoverCallback fun(result: FormaRagdollRecoverCompletion)

---@alias FormaStreamingRequestCallback fun(result: FormaStreamingRequestCompletion)

---@alias FormaStreamingPreloadAreaCallback fun(result: FormaStreamingPreloadAreaCompletion)

---@alias FormaStreamingSetDataLayerCallback fun(result: FormaStreamingSetDataLayerCompletion)

---@alias FormaStreamingLoadSublevelCallback fun(result: FormaStreamingLoadSublevelCompletion)

---@alias FormaInteriorsEnterCallback fun(result: FormaInteriorsEnterCompletion)

---@alias FormaCinematicsPlayCallback fun(result: FormaCinematicsPlayCompletion)

---@alias FormaCinematicsPlaySplineCallback fun(result: FormaCinematicsPlaySplineCompletion)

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

---@alias FormaStorageExistsCallback fun(result: FormaStorageExistsCompletion)

---@alias FormaStorageBatchReadCallback fun(result: FormaStorageBatchReadCompletion)

---@alias FormaStorageBatchWriteCallback fun(result: FormaStorageBatchWriteCompletion)

---@alias FormaStorageIncrementCallback fun(result: FormaStorageIncrementCompletion)

---@alias FormaStorageCompareAndSwapCallback fun(result: FormaStorageCompareAndSwapCompletion)

---@alias FormaStorageSetExpiryCallback fun(result: FormaStorageSetExpiryCompletion)

---@alias FormaDatabaseExecuteCallback fun(result: FormaDatabaseExecuteCompletion)

---@alias FormaDatabaseQueryCallback fun(result: FormaDatabaseQueryCompletion)

---@alias FormaDatabaseTransactionCallback fun(result: FormaDatabaseTransactionCompletion)

---@alias FormaFilesReadCallback fun(result: FormaFilesReadCompletion)

---@alias FormaFilesWriteCallback fun(result: FormaFilesWriteCompletion)

---@alias FormaFilesListCallback fun(result: FormaFilesListCompletion)

---@alias FormaFilesDeleteCallback fun(result: FormaFilesDeleteCompletion)

---@alias FormaFilesExistsCallback fun(result: FormaFilesExistsCompletion)

---@alias FormaFilesReadPackagedCallback fun(result: FormaFilesReadPackagedCompletion)

---@alias FormaFilesReadBinaryCallback fun(result: FormaFilesReadBinaryCompletion)

---@alias FormaFilesWriteBinaryCallback fun(result: FormaFilesWriteBinaryCompletion)

---@alias FormaHTTPRequestCallback fun(result: FormaHTTPRequestCompletion)

---@alias FormaHTTPSendCallback fun(result: FormaHTTPSendCompletion)

---@alias FormaHTTPSendWebhookCallback fun(result: FormaHTTPSendWebhookCompletion)

---@alias FormaWeaponsReloadCallback fun(result: FormaWeaponsReloadCompletion)

---@alias FormaAIMoveCallback fun(result: FormaAIMoveCompletion)

---@alias FormaAIOrderCallback fun(result: FormaAIOrderCompletion)

---@alias FormaAIOrderGroupCallback fun(result: FormaAIOrderGroupCompletion)

---@alias FormaAIQueueSequenceCallback fun(result: FormaAIQueueSequenceCompletion)

---@alias FormaNetworkRequestCallback fun(result: FormaNetworkRequestCompletion)

---@alias FormaNetworkRequestClientCallback fun(result: FormaNetworkRequestClientCompletion)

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

---@alias FormaCharacterCloneCallback fun(result: FormaCharacterCloneCompletion)

---@alias FormaCharacterSpawnCallback fun(result: FormaCharacterSpawnCompletion)

---@alias FormaAppearanceApplyCallback fun(result: FormaAppearanceApplyCompletion)

---@alias FormaClothingSaveOutfitCallback fun(result: FormaClothingSaveOutfitCompletion)

---@alias FormaClothingListOutfitsCallback fun(result: FormaClothingListOutfitsCompletion)

---@alias FormaClothingApplyOutfitCallback fun(result: FormaClothingApplyOutfitCompletion)

---@alias FormaClothingDeleteOutfitCallback fun(result: FormaClothingDeleteOutfitCompletion)

---@alias FormaAnimationPlayCallback fun(result: FormaAnimationPlayCompletion)

---@alias FormaAnimationPlayMontageCallback fun(result: FormaAnimationPlayMontageCompletion)

---@alias FormaAnimationPlayOnCallback fun(result: FormaAnimationPlayOnCompletion)

---@alias FormaAnimationPlayEmoteCallback fun(result: FormaAnimationPlayEmoteCompletion)

---@alias FormaMovementTraverseCallback fun(result: FormaMovementTraverseCompletion)

---@alias FormaConnectionsIsAllowedCallback fun(result: FormaConnectionsIsAllowedCompletion)

---@alias FormaConnectionsRequestCallback fun(result: FormaConnectionsRequestCompletion)

---@alias FormaTravelTransferCallback fun(result: FormaTravelTransferCompletion)

---@alias FormaTravelResolveCallback fun(result: FormaTravelResolveCompletion)

---@alias FormaTravelListDestinationsCallback fun(result: FormaTravelListDestinationsCompletion)

---@alias FormaTravelRecoverTransferCallback fun(result: FormaTravelRecoverTransferCompletion)

---@alias FormaUIConfirmCallback fun(result: FormaUIConfirmCompletion)

---@alias FormaUISelectCallback fun(result: FormaUISelectCompletion)

---@alias FormaUIPromptTextCallback fun(result: FormaUIPromptTextCompletion)

---@alias FormaUIPromptNumberCallback fun(result: FormaUIPromptNumberCompletion)

---@alias FormaUIShowContextMenuCallback fun(result: FormaUIShowContextMenuCompletion)

---@alias FormaUIShowRadialMenuCallback fun(result: FormaUIShowRadialMenuCompletion)

---@alias FormaWebUIRequestCallback fun(result: FormaWebUIRequestCompletion)

---@alias FormaWorldTransitionCallback fun(result: FormaWorldTransitionCompletion)

---@alias FormaEntitiesCreateAsyncCallback fun(result: FormaEntitiesCreateAsyncCompletion)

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
---@field definitionId? string
---@field entityType? string
---@field networkId? integer
---@field controller? FormaPlayerId
---@field angularVelocity? FormaVector3
---@field pivot? FormaVector3
---@field relativeTransform? FormaTransform
---@field frozen? boolean
---@field simulated? boolean
---@field gravity? boolean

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
---@field direction? FormaVector3
---@field hit? FormaVector3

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
---@field chord? string[]
---@field specialist? FormaAssetId
---@field holdMs? integer
---@field doublePressMs? integer
---@field repeatMs? integer
---@field deadZone? number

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
---@field blendOutMs? integer
---@field blendCurve? FormaCurve
---@field mask? FormaAssetId
---@field group? string
---@field slot? string
---@field additive? boolean
---@field reverse? boolean
---@field syncGroup? string
---@field nextSection? string
---@field aimOffset? FormaAssetId
---@field equipment? FormaAssetId

---@class FormaActionOptions
---@field label string
---@field icon? FormaAssetId
---@field holdMs integer
---@field radius number
---@field slots integer
---@field defaultAction boolean
---@field lineOfSight? boolean
---@field participants? integer
---@field inputAction? string
---@field priority? integer
---@field requiredRole? string
---@field requiredState? string
---@field socket? string
---@field progressLabel? string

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
---@field instance? string
---@field channel? string
---@field effect? string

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
---@field jog? number
---@field deceleration? number
---@field maxJumps? integer
---@field jumpHoldMs? integer
---@field rotationRateDeg? number
---@field turnSpeedDeg? number
---@field capsuleRadius? number
---@field capsuleHalfHeight? number
---@field groundClearance? number
---@field surfaceFrictionScale? number
---@field staminaCostScale? number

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
---@field densityKgM3? number
---@field centerOfMass? FormaVector3
---@field friction? number
---@field restitution? number
---@field gravity? boolean
---@field sleeping? boolean

---@class FormaBodyOptions
---@field mass number
---@field linearDamping number
---@field angularDamping number
---@field simulated boolean
---@field collisionProfile FormaAssetId
---@field densityKgM3? number
---@field centerOfMass? FormaVector3
---@field friction? number
---@field restitution? number
---@field gravity? boolean

---@class FormaEntityLink
---@field parent FormaEntityId
---@field socket string
---@field relative FormaTransform
---@field inheritScale? boolean
---@field bone? string
---@field destroyWithParent? boolean

---@class FormaMapRegion
---@field id string
---@field available boolean
---@field bounds FormaBounds

---@class FormaWorldClock
---@field hour number
---@field daySeconds number
---@field transitionMs? integer

---@class FormaWeatherState
---@field profile FormaAssetId
---@field rain number
---@field snow number
---@field fog number
---@field wind FormaVector3
---@field temperatureC? number
---@field wetness? number
---@field snowDepthMetres? number
---@field thunder? FormaAssetId
---@field ambientLoop? FormaAssetId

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
---@field speedRadPerSec? number
---@field rotationDeg? number
---@field slipAngleDeg? number
---@field brakeTemperatureC? number
---@field brakeWear? number
---@field damage? number
---@field pressurePsi? number
---@field contactNormal? FormaVector3

---@class FormaTelemetry
---@field rpm number
---@field gear integer
---@field wheels FormaWheelState[]
---@field integrity number
---@field gearChangeRemainingMs? integer
---@field brakePressureKpa? number
---@field effectiveSteeringDeg? number
---@field odometerMetres? number
---@field ignition? boolean

---@class FormaEquipmentPatch
---@field windows? integer[]
---@field indicators? FormaIndicator
---@field hornMs? integer
---@field siren? boolean
---@field livery? FormaAssetId
---@field extras? string[]
---@field ignition? boolean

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
---@field maxRpm? number
---@field idleRpm? number
---@field horsepower? number
---@field engineBraking? number
---@field throttleResponse? number
---@field flywheelInertia? number
---@field forcedInductionBoost? number
---@field transmission? FormaTransmissionKind
---@field finalDriveRatio? number
---@field clutchStrength? number
---@field shiftDurationMs? integer
---@field differential? FormaDifferentialKind
---@field frontTorqueSplit? number
---@field steeringSensitivity? number
---@field steeringSpeed? number
---@field steeringAssist? number
---@field rideHeight? number
---@field suspensionStiffness? number
---@field suspensionDamping? number
---@field suspensionCompression? number
---@field suspensionRebound? number
---@field suspensionTravel? number
---@field antiRollStiffness? number
---@field wheelRadius? number
---@field wheelWidth? number
---@field wheelMass? number
---@field tirePressurePsi? number
---@field tireGrip? number
---@field brakeBias? number
---@field handbrakeForce? number
---@field absEnabled? boolean
---@field dragCoefficient? number
---@field downforce? number
---@field tractionControl? boolean
---@field stabilityControl? boolean
---@field cruiseControlKph? number
---@field speedLimitKph? number
---@field torqueCurve? FormaCurve
---@field steeringCurve? FormaCurve
---@field tireProfile? FormaAssetId
---@field brakePressureKpa? number
---@field weightFrontRatio? number
---@field simulationProfile? FormaAssetId
---@field inductionCurve? FormaCurve

---@class FormaWeaponState
---@field asset FormaAssetId
---@field magazine integer
---@field capacity integer
---@field reserve integer
---@field mode string
---@field reloading boolean
---@field projectile? FormaAssetId
---@field accuracy? number
---@field durability? number
---@field holstered? boolean

---@class FormaWeaponOptions
---@field mode string
---@field recoil FormaAssetId
---@field spread FormaAssetId
---@field projectile? FormaAssetId
---@field attachments FormaAssetId[]
---@field skin? FormaAssetId
---@field accuracy? number
---@field impactEffect? FormaAssetId

---@class FormaDamageRequest
---@field amount number
---@field kind string
---@field hit? FormaVector3
---@field direction? FormaVector3
---@field region? string
---@field instigator? FormaEntityId
---@field multiplier? number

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
---@field priority? integer
---@field interruptible? boolean
---@field timeoutMs? integer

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
---@field appearance? FormaAssetId
---@field equipment? FormaAssetId[]
---@field initialHealth? number
---@field group? string
---@field spawnRule? FormaAssetId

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
---@field cornerRadius? number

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
---@field color? FormaColor
---@field visible? boolean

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
---@field rate? number
---@field occlusion? boolean
---@field reverb? FormaAssetId
---@field seconds? number
---@field fadeOutMs? integer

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
---@field extras? string[]
---@field ignition? boolean

---@class FormaFlightControls
---@field gearDown? boolean
---@field flaps? number
---@field rotor? number
---@field aileron? number
---@field rudder? number
---@field elevator? number
---@field collective? number
---@field cyclicX? number
---@field cyclicY? number

---@class FormaMarineControls
---@field anchor? boolean
---@field trim? number
---@field throttle? number
---@field rudder? number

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
---@field phase? FormaInputPhase
---@field heldMs? integer
---@field label? string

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

---@class FormaQuaternion
---@field x number
---@field y number
---@field z number
---@field w number

---@class FormaMatrix4
---@field rows FormaVector4[]

---@class FormaPlane
---@field normal FormaVector3
---@field distance number

---@class FormaRay
---@field origin FormaVector3
---@field direction FormaVector3

---@class FormaSphere
---@field center FormaVector3
---@field radius number

---@class FormaOBB
---@field center FormaVector3
---@field halfExtents FormaVector3
---@field rotation FormaRotation

---@class FormaLinearColor
---@field r number
---@field g number
---@field b number
---@field a number

---@class FormaCurveKey
---@field time number
---@field value number
---@field inTangent? number
---@field outTangent? number

---@class FormaCurve
---@field keys FormaCurveKey[]
---@field easing FormaEasing

---@class FormaGradientStop
---@field position number
---@field color FormaColor

---@class FormaGradient
---@field stops FormaGradientStop[]

---@class FormaRayIntersection
---@field hit boolean
---@field distance? number
---@field point? FormaVector3
---@field normal? FormaVector3

---@class FormaRandomSample
---@field value number
---@field integer integer
---@field nextSeed integer

---@class FormaEntityDefinition
---@field id string
---@field asset FormaAssetId
---@field tags string[]
---@field damageable boolean
---@field simulated boolean
---@field drawDistance number

---@class FormaEntitySpawnItem
---@field asset FormaAssetId
---@field pose FormaTransform
---@field tags? string[]

---@class FormaEntityRenderPatch
---@field visible? boolean
---@field opacity? number
---@field hidden? boolean
---@field collision? boolean
---@field gravity? boolean
---@field frozen? boolean
---@field simulated? boolean
---@field damageable? boolean
---@field tickPolicy? FormaTickPolicy
---@field drawDistance? number
---@field castShadow? boolean
---@field lodBias? integer

---@class FormaEntityBoundsInfo
---@field bounds FormaBounds
---@field pivot FormaVector3
---@field forward FormaVector3
---@field right FormaVector3
---@field up FormaVector3

---@class FormaTeleportOptions
---@field alignToGround boolean
---@field alignToSurface boolean
---@field preserveVelocity boolean

---@class FormaSocketInfo
---@field name string
---@field bone string
---@field relative FormaTransform

---@class FormaTransformComponent
---@field relative FormaTransform
---@field inheritScale boolean

---@class FormaConstraintComponent
---@field kind FormaConstraintKind
---@field other FormaEntityId
---@field linearLimit number
---@field angularLimitDeg number
---@field breakForce number

---@class FormaAnimationComponent
---@field rig FormaAssetId
---@field defaultClip? FormaAssetId
---@field rootMotion FormaRootMotion

---@class FormaDamageReceiverComponent
---@field multiplier number
---@field friendlyFire boolean
---@field bodyPartMap? FormaAssetId

---@class FormaInventoryAttachmentComponent
---@field slotCapacity integer
---@field maxWeightKg number

---@class FormaEquipmentAttachmentComponent
---@field slots string[]
---@field socketPrefix string

---@class FormaVehicleSeatComponent
---@field index integer
---@field driver boolean
---@field exitOffset FormaVector3

---@class FormaWheelComponent
---@field index integer
---@field radius number
---@field width number
---@field mass number
---@field steerable boolean
---@field driven boolean

---@class FormaSocketComponent
---@field name string
---@field relative FormaTransform

---@class FormaWorldUIComponent
---@field size FormaVector2
---@field resolution FormaVector2
---@field interactive boolean
---@field maxDistance number

---@class FormaDecalComponent
---@field material FormaAssetId
---@field size FormaVector3
---@field fadeSeconds number

---@class FormaReplicatedStateComponent
---@field namespace string
---@field maxKeys integer

---@class FormaScriptDataComponent
---@field schemaVersion integer
---@field persistent boolean

---@class FormaComponentRules
---@field kind FormaComponentKind
---@field allowedParents string[]
---@field uniquePerEntity boolean
---@field requiredDependencies FormaComponentKind[]
---@field incompatibleWith FormaComponentKind[]

---@class FormaPlayerConnection
---@field player FormaPlayerId
---@field sessionId string
---@field state FormaConnectionState
---@field latencyMs integer
---@field connectedSeconds integer

---@class FormaPlayerContext
---@field player FormaPlayerId
---@field character? FormaCharacterId
---@field controlledEntity? FormaEntityId
---@field vehicle? FormaEntityId
---@field seat? integer
---@field world FormaMapId
---@field instance string
---@field team? string
---@field group? string
---@field frozen boolean
---@field spectating boolean

---@class FormaCharacterArchetype
---@field id string
---@field skeleton FormaAssetId
---@field nonHuman boolean
---@field controller FormaAssetId
---@field supportsAppearance boolean

---@class FormaCharacterPreset
---@field id string
---@field name string
---@field body FormaAssetId
---@field outfit? FormaAssetId

---@class FormaAppearanceChannel
---@field id string
---@field category FormaAppearanceCategory
---@field min number
---@field max number
---@field defaultValue number
---@field cookedAssets FormaAssetId[]

---@class FormaAppearanceFeaturePatch
---@field heightScale? number
---@field bodyProportions? table<string,number>
---@field skinTone? FormaColor
---@field skinTexture? FormaAssetId
---@field facePreset? FormaAssetId
---@field faceMorphs? table<string,number>
---@field eyeShape? number
---@field eyeColor? FormaColor
---@field eyebrows? FormaAssetId
---@field hairStyle? FormaAssetId
---@field hairColor? FormaColor
---@field facialHairStyle? FormaAssetId
---@field facialHairColor? FormaColor
---@field makeup? FormaAssetId
---@field makeupOpacity? number
---@field tattoo? FormaAssetId
---@field scar? FormaAssetId
---@field blemish? FormaAssetId
---@field accessory? FormaAssetId
---@field materialVariant? FormaAssetId

---@class FormaExpressionState
---@field preset string
---@field weight number
---@field blendMs integer

---@class FormaClothingCatalogItem
---@field id FormaAssetId
---@field category string
---@field slot string
---@field variants FormaAssetId[]
---@field compatibleBodies FormaAssetId[]
---@field layer integer

---@class FormaClothingMaterialPatch
---@field slot string
---@field material? FormaAssetId
---@field fabric? FormaAssetId
---@field primaryColor? FormaColor
---@field secondaryColor? FormaColor
---@field accentColor? FormaColor
---@field pattern? FormaAssetId
---@field logo? FormaAssetId
---@field labelText? string
---@field wearLevel? number
---@field dirtLevel? number
---@field physicsProfile? FormaAssetId
---@field texture? FormaAssetId
---@field decals? FormaDecal[]

---@class FormaMovementModifier
---@field id string
---@field speedMultiplier number
---@field jumpMultiplier number
---@field gravityMultiplier number
---@field airControlOffset number
---@field priority integer
---@field durationMs integer

---@class FormaMovementControllerDef
---@field id string
---@field profile FormaAssetId
---@field supportedModes FormaMovementMode[]
---@field predicted boolean

---@class FormaBoneTransform
---@field bone string
---@field transform FormaTransform

---@class FormaBoneOffset
---@field bone string
---@field offset FormaTransform
---@field weight number

---@class FormaAimOffset
---@field yawDeg number
---@field pitchDeg number
---@field weight number

---@class FormaSkeletonCompatibility
---@field compatible boolean
---@field rig string
---@field missingBones string[]

---@class FormaHeadTrackConfig
---@field target FormaVector3
---@field weight number
---@field maxAngleDeg number

---@class FormaPoseLayer
---@field layer string
---@field profile FormaAssetId
---@field weight number

---@class FormaCameraConfig
---@field mode FormaCameraMode
---@field fov? number
---@field zoom? number
---@field aspectRatio? number
---@field nearClip? number
---@field focusDistance? number
---@field aperture? number
---@field exposure? number
---@field dofIntensity? number
---@field cameraLag? number
---@field rotationLag? number
---@field springArmLength? number
---@field collisionTest? boolean
---@field shoulderOffset? FormaVector3

---@class FormaCameraLimits
---@field minPitchDeg number
---@field maxPitchDeg number
---@field minYawDeg number
---@field maxYawDeg number
---@field minZoom number
---@field maxZoom number

---@class FormaCameraShake
---@field profile FormaAssetId
---@field intensity number
---@field durationMs integer

---@class FormaSplineCamera
---@field points FormaCameraKey[]
---@field easing FormaEasing
---@field lookAt? FormaVector3

---@class FormaRenderTargetConfig
---@field resolution FormaVector2
---@field fpsLimit integer
---@field fov number

---@class FormaInputContextDef
---@field name string
---@field priority integer
---@field actions string[]
---@field consumeLower boolean

---@class FormaInputGlyph
---@field action string
---@field device FormaInputDevice
---@field label string
---@field glyphAsset? FormaAssetId

---@class FormaVibrationRequest
---@field lowFrequency number
---@field highFrequency number
---@field durationMs integer

---@class FormaInputAxisState
---@field x number
---@field y number
---@field magnitude number

---@class FormaInteractionGroup
---@field id string
---@field priority integer
---@field options FormaActionOptions[]
---@field requireLineOfSight boolean
---@field requiredPermission? string
---@field requiredState? string

---@class FormaInteractionAlignment
---@field entry FormaTransform
---@field exit FormaTransform
---@field snapDurationMs integer

---@class FormaOccupancyInfo
---@field totalSlots integer
---@field occupiedSlots integer
---@field reservedSlots integer
---@field occupants FormaPlayerId[]

---@class FormaMapDefinition
---@field id FormaMapId
---@field title string
---@field tags string[]
---@field defaultSpawn string
---@field bounds FormaBounds
---@field regions? FormaMapRegion[]
---@field spawns? FormaLocation[]
---@field locations? FormaLocation[]
---@field roads? FormaRoadSegment[]
---@field destinations? FormaLocation[]

---@class FormaRoadSegment
---@field id string
---@field points FormaVector3[]
---@field lanes integer
---@field speedLimitKph number

---@class FormaStreamingProgress
---@field region string
---@field progress number
---@field residentCells integer
---@field totalCells integer
---@field ready boolean

---@class FormaInteriorConfig
---@field interior string
---@field enabled boolean
---@field variant? string

---@class FormaZoneShape
---@field id string
---@field kind FormaZoneKind
---@field center FormaVector3
---@field halfExtents? FormaVector3
---@field radius? number
---@field height? number
---@field polygon? FormaVector2[]
---@field minZ? number
---@field maxZ? number
---@field parentEntity? FormaEntityId
---@field parentZone? string

---@class FormaZoneOccupants
---@field zone string
---@field players FormaPlayerId[]
---@field entities FormaEntityId[]

---@class FormaCalendarConfig
---@field year integer
---@field month integer
---@field day integer
---@field hour number
---@field timeScale number
---@field frozen boolean

---@class FormaSunState
---@field sunriseHour number
---@field sunsetHour number
---@field direction FormaVector3
---@field daylight number

---@class FormaSkyConfig
---@field cloudCoverage number
---@field atmosphericDensity number
---@field visibilityMetres number
---@field skyTint FormaColor

---@class FormaWeatherZone
---@field id string
---@field bounds FormaBounds
---@field state FormaWeatherState
---@field priority integer

---@class FormaLocalWeather
---@field state FormaWeatherState
---@field temperatureC number
---@field wetness number
---@field snowAccumulation number
---@field surfaceCondition FormaSurfaceCondition

---@class FormaCollisionFilter
---@field group string
---@field mask string[]
---@field blockStatic boolean
---@field blockDynamic boolean
---@field generateEvents boolean

---@class FormaConstraintConfig
---@field kind FormaConstraintKind
---@field entityA FormaEntityHandle
---@field entityB FormaEntityHandle
---@field anchorA FormaVector3
---@field anchorB FormaVector3
---@field linearLimit number
---@field angularLimitDeg number
---@field stiffness number
---@field damping number
---@field breakForce number

---@class FormaVehicleDefinition
---@field id string
---@field asset FormaAssetId
---@field class FormaVehicleClass
---@field seatCount integer
---@field maxSpeedKph number

---@class FormaVehicleLights
---@field headlights boolean
---@field highBeams boolean
---@field indicators FormaIndicator
---@field brakeLights boolean
---@field reverseLights boolean
---@field emergencyLights boolean
---@field siren boolean

---@class FormaVehicleVisuals
---@field primaryPaint? FormaColor
---@field secondaryPaint? FormaColor
---@field paintFinish? FormaPaintFinish
---@field pearlescentTint? FormaColor
---@field interiorColor? FormaColor
---@field wheelColor? FormaColor
---@field windowTint? number
---@field wheelAsset? FormaAssetId
---@field bodyKit? FormaAssetId
---@field bumperFront? FormaAssetId
---@field bumperRear? FormaAssetId
---@field spoiler? FormaAssetId
---@field exhaust? FormaAssetId
---@field roofMod? FormaAssetId
---@field hoodMod? FormaAssetId
---@field headlightColor? FormaColor
---@field plateText? string
---@field plateStyle? string
---@field livery? FormaAssetId
---@field decals? FormaDecal[]
---@field dirtLevel? number
---@field hiddenParts? string[]
---@field damageAppearance? FormaAssetId

---@class FormaVehicleCustomizationCatalog
---@field asset FormaAssetId
---@field wheels FormaAssetId[]
---@field bodyKits FormaAssetId[]
---@field spoilers FormaAssetId[]
---@field liveries FormaAssetId[]
---@field removableParts string[]

---@class FormaMarineHandling
---@field buoyancy number
---@field maxThrustNewtons number
---@field rudderAuthority number
---@field hullDrag number
---@field reverseThrustRatio number
---@field ballastKg number

---@class FormaAircraftHandling
---@field maxThrustNewtons number
---@field liftCoefficient number
---@field dragCoefficient number
---@field aileronRateDeg number
---@field elevatorRateDeg number
---@field rudderRateDeg number
---@field stallSpeedKph number

---@class FormaRotorcraftHandling
---@field maxRotorRpm number
---@field collectiveLift number
---@field cyclicPitchRate number
---@field cyclicRollRate number
---@field tailRotorAuthority number
---@field hoverAssist number

---@class FormaHandlingValidation
---@field valid boolean
---@field violations string[]

---@class FormaVitalRegen
---@field ratePerSecond number
---@field delayMs integer
---@field enabled boolean

---@class FormaDamageResistance
---@field damageKind string
---@field multiplier number
---@field region? string

---@class FormaStatusEffectDef
---@field id string
---@field durationMs integer
---@field tickIntervalMs integer
---@field maxStacks integer
---@field stackPolicy FormaStackPolicy
---@field tags string[]

---@class FormaActiveStatusEffect
---@field id string
---@field stacks integer
---@field remainingMs integer
---@field source? FormaEntityId

---@class FormaWeaponDefinition
---@field id string
---@field asset FormaAssetId
---@field slot string
---@field fireModes string[]
---@field magazineCapacity integer
---@field cooldownMs integer
---@field nonLethal boolean

---@class FormaAimConfig
---@field aiming boolean
---@field scopeZoom number
---@field crosshairVisible boolean
---@field crosshairStyle string

---@class FormaProjectileRequest
---@field asset FormaAssetId
---@field origin FormaVector3
---@field velocity FormaVector3
---@field gravityScale number
---@field lifetimeMs integer
---@field damageKind string
---@field damageAmount number
---@field impactEffect? FormaAssetId

---@class FormaMeleeRequest
---@field rangeMetres number
---@field arcDegrees number
---@field damageKind string
---@field damageAmount number

---@class FormaPerceptionConfig
---@field sightRangeMetres number
---@field sightFovDegrees number
---@field hearingRangeMetres number
---@field memorySeconds number
---@field alertnessDecay number

---@class FormaPopulationConfig
---@field zoneId? string
---@field pedestrianDensity number
---@field trafficDensity number
---@field maxActiveNpcs integer
---@field maxActiveVehicles integer

---@class FormaNavLink
---@field id string
---@field start FormaVector3
---@field finish FormaVector3
---@field bidirectional boolean
---@field cost number

---@class FormaDrawCircle
---@field center FormaVector2
---@field radius number
---@field color FormaColor
---@field filled boolean
---@field thickness number

---@class FormaDrawArc
---@field center FormaVector2
---@field radius number
---@field startDeg number
---@field endDeg number
---@field color FormaColor
---@field thickness number

---@class FormaDrawPolygon
---@field points FormaVector2[]
---@field color FormaColor
---@field filled boolean

---@class FormaDrawGradient
---@field origin FormaVector2
---@field size FormaVector2
---@field startColor FormaColor
---@field endColor FormaColor
---@field horizontal boolean

---@class FormaDrawProgress
---@field origin FormaVector2
---@field size FormaVector2
---@field fraction number
---@field fillColor FormaColor
---@field backColor FormaColor

---@class FormaWorldMarker
---@field position FormaVector3
---@field icon FormaAssetId
---@field color FormaColor
---@field scale number
---@field range number

---@class FormaDebugShape
---@field kind FormaSweepKind
---@field center FormaVector3
---@field extents FormaVector3
---@field color FormaColor

---@class FormaHudElementConfig
---@field id string
---@field anchor FormaAnchor
---@field offset FormaVector2
---@field size FormaVector2
---@field layer integer
---@field scale number
---@field safeArea boolean
---@field visible boolean
---@field opacity number

---@class FormaMenuOption
---@field id string
---@field label string
---@field icon? FormaAssetId
---@field enabled boolean

---@class FormaLoadingScreen
---@field visible boolean
---@field title string
---@field subtitle string
---@field progress number
---@field image? FormaAssetId

---@class FormaMinimapConfig
---@field visible boolean
---@field zoom number
---@field rotateWithCamera boolean
---@field overlayImage? FormaAssetId

---@class FormaWebUIConfig
---@field position? FormaVector2
---@field size? FormaVector2
---@field resolution? FormaVector2
---@field opacity? number
---@field layer? integer

---@class FormaSoundDef
---@field id string
---@field clip FormaAssetId
---@field category string
---@field attenuation? FormaAssetId

---@class FormaAudioZone
---@field id string
---@field bounds FormaBounds
---@field reverbPreset FormaAssetId
---@field priority integer

---@class FormaVoiceChannelConfig
---@field channel string
---@field kind FormaVoiceChannelKind
---@field maxMembers integer
---@field spatial boolean

---@class FormaVoiceState
---@field muted boolean
---@field deafened boolean
---@field pushToTalk boolean
---@field proximityMetres number
---@field consentGranted boolean
---@field channels string[]

---@class FormaMediaPatch
---@field paused? boolean
---@field seconds? number
---@field gain? number
---@field loop? boolean

---@class FormaMediaState
---@field clip FormaAssetId
---@field seconds number
---@field duration number
---@field paused boolean
---@field loop boolean
---@field gain number

---@class FormaDecalConfig
---@field material FormaAssetId
---@field pose FormaTransform
---@field size FormaVector3
---@field lifetimeMs integer

---@class FormaDynamicLight
---@field kind FormaLightKind
---@field pose FormaTransform
---@field color FormaColor
---@field intensity number
---@field radius number
---@field temperatureK number
---@field castShadows boolean
---@field coneAngleDeg? number

---@class FormaScreenFade
---@field color FormaColor
---@field fromAlpha number
---@field toAlpha number
---@field durationMs integer

---@class FormaPostProcessConfig
---@field exposure number
---@field saturation number
---@field contrast number
---@field vignette number
---@field bloomIntensity number
---@field colorGrade? FormaAssetId

---@class FormaNetworkStats
---@field rttMs integer
---@field inBytesPerSec integer
---@field outBytesPerSec integer
---@field droppedMessages integer

---@class FormaStateAddress
---@field scope FormaStateScope
---@field subject? string
---@field key string

---@class FormaStateBatchEntry
---@field address FormaStateAddress
---@field revision integer
---@field value FormaPayload

---@class FormaReplicationPolicy
---@field relevancyDistanceMetres number
---@field frequencyHz number
---@field dormancy FormaDormancyMode
---@field alwaysRelevant boolean
---@field prediction? boolean
---@field interpolationMs? integer
---@field correctionMetres? number

---@class FormaInstanceConfig
---@field visible boolean
---@field populationEnabled boolean
---@field weather? FormaWeatherState
---@field clock? FormaWorldClock
---@field requiredPermission? string

---@class FormaInstanceOccupancy
---@field id string
---@field playerCount integer
---@field entityCount integer
---@field capacity integer

---@class FormaServerConfig
---@field name string
---@field capacity integer
---@field tags string[]
---@field region string
---@field maintenance boolean

---@class FormaModerationRecord
---@field id string
---@field player FormaPlayerId
---@field action FormaModerationAction
---@field reason string
---@field expiresAtMs? integer
---@field issuedBy string

---@class FormaQueueStatus
---@field position integer
---@field length integer
---@field estimatedWaitSeconds integer

---@class FormaBatchReadResult
---@field key FormaKey
---@field exists boolean
---@field revision integer
---@field value? FormaPayload

---@class FormaDbQuery
---@field statement string
---@field parameters table<string,FormaPayload>
---@field maxRows integer

---@class FormaDbRow
---@field columns table<string,FormaPayload>

---@class FormaFileQuota
---@field usedBytes integer
---@field limitBytes integer
---@field fileCount integer

---@class FormaHttpRequest
---@field endpoint string
---@field method FormaHttpMethod
---@field headers? table<string,string>
---@field query? table<string,string>
---@field body? FormaPayload
---@field timeoutMs integer
---@field maxRetries integer
---@field maxResponseBytes integer

---@class FormaWebhookRequest
---@field endpoint string
---@field event string
---@field payload FormaPayload
---@field timeoutMs integer

---@class FormaResourceMetadata
---@field id FormaResourceId
---@field version string
---@field state FormaResourceState
---@field dependencies FormaResourceId[]
---@field optionalDependencies FormaResourceId[]
---@field capabilities string[]

---@class FormaOwnedObjects
---@field handles integer
---@field timers integer
---@field subscriptions integer
---@field hooks integer
---@field entities integer
---@field uiViews integer

---@class FormaExportDescriptor
---@field name string
---@field version string
---@field async boolean

---@class FormaDebugMetrics
---@field resource FormaResourceId
---@field cpuMicrosLastTick integer
---@field memoryBytes integer
---@field activeHandles integer
---@field activeTimers integer
---@field activeSubscriptions integer
---@field callbackCount integer

---@class FormaEntityDiagnostics
---@field info FormaEntityInfo
---@field components FormaComponentKind[]
---@field tags string[]
---@field networkId? integer

---@class FormaAssetDescriptor
---@field id FormaAssetId
---@field kind FormaAssetKind
---@field version string
---@field dependencies FormaAssetId[]
---@field fallback? FormaAssetId
---@field sizeBytes integer

---@class FormaAssetCompatibility
---@field compatible boolean
---@field cookAbi string
---@field platform string
---@field reason? string

---@class FormaAssetProgress
---@field id FormaAssetId
---@field progress number
---@field loaded boolean
---@field refCount integer

---@class FormaAssetBudget
---@field loadedBytes integer
---@field budgetBytes integer
---@field pinnedAssets integer

---@class FormaNetworkIdentity
---@field networkId string
---@field serverId string
---@field region string
---@field connectedServers integer

---@class FormaDestinationInfo
---@field destination FormaDestination
---@field map FormaMapId
---@field region string
---@field online integer
---@field capacity integer
---@field queueLength integer
---@field accepting boolean

---@class FormaTransferStatus
---@field transferId string
---@field player FormaPlayerId
---@field destination FormaDestination
---@field state FormaTransferState
---@field arrival string
---@field expiresAtMs integer

---@class FormaWheelCondition
---@field wear number
---@field damage number
---@field brakeWear number

---@class FormaAttachmentRule
---@field offset FormaTransform
---@field socket? string
---@field bone? string
---@field inheritScale boolean
---@field destroyWithParent boolean

---@class FormaEquipmentDefinition
---@field id string
---@field asset FormaAssetId
---@field slot string
---@field socket string
---@field offset FormaTransform
---@field droppable boolean

---@class FormaEquippedItem
---@field definition string
---@field slot string
---@field owner FormaEntityId
---@field durability number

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

---@class FormaPlayerReadyEvent
---@field player FormaPlayerId

---@class FormaPlayerTeamEvent
---@field player FormaPlayerId
---@field team string

---@class FormaPlayerFrozenEvent
---@field player FormaPlayerId
---@field frozen boolean

---@class FormaCharacterDespawnedEvent
---@field player FormaPlayerId
---@field character FormaCharacterId

---@class FormaCharacterClonedEvent
---@field player FormaPlayerId
---@field character FormaCharacterId

---@class FormaEntityOwnershipEvent
---@field entity FormaEntityId
---@field controller? FormaPlayerId
---@field epoch integer

---@class FormaEntityClonedEvent
---@field entity FormaEntityId
---@field source FormaEntityId

---@class FormaPhysicsConstraintbrokenEvent
---@field entity FormaEntityId
---@field kind FormaConstraintKind

---@class FormaVehicleDoorEvent
---@field entity FormaEntityId
---@field part FormaDoorPart
---@field action FormaPartAction

---@class FormaVehicleWindowEvent
---@field entity FormaEntityId
---@field index integer
---@field action FormaPartAction

---@class FormaVehicleLightsEvent
---@field entity FormaEntityId
---@field lights FormaVehicleLights

---@class FormaVehicleTrailerEvent
---@field entity FormaEntityId
---@field trailer? FormaEntityId

---@class FormaVehicleHandlingEvent
---@field entity FormaEntityId
---@field property FormaHandlingProperty
---@field value number

---@class FormaVehicleVisualsEvent
---@field entity FormaEntityId
---@field revision integer

---@class FormaHealthIncapacitatedEvent
---@field entity FormaEntityId
---@field reason string

---@class FormaHealthRevivedEvent
---@field entity FormaEntityId
---@field health number

---@class FormaStatusAppliedEvent
---@field entity FormaEntityId
---@field effect string
---@field stacks integer

---@class FormaStatusRemovedEvent
---@field entity FormaEntityId
---@field effect string

---@class FormaStatusExpiredEvent
---@field entity FormaEntityId
---@field effect string

---@class FormaWeaponHolsteredEvent
---@field entity FormaEntityId
---@field holstered boolean

---@class FormaWeaponProjectileimpactEvent
---@field entity FormaEntityId
---@field point FormaVector3
---@field target? FormaEntityId

---@class FormaWeaponMeleehitEvent
---@field entity FormaEntityId
---@field target FormaEntityId

---@class FormaInputDeviceEvent
---@field device FormaInputDevice

---@class FormaCameraModeEvent
---@field mode FormaCameraMode

---@class FormaWeatherLightningEvent
---@field position FormaVector3
---@field intensity number

---@class FormaEnvironmentCalendarEvent
---@field calendar FormaCalendarConfig

---@class FormaAudioZoneEvent
---@field zone string
---@field entered boolean

---@class FormaVoiceChannelEvent
---@field channel string
---@field player FormaPlayerId
---@field joined boolean

---@class FormaVoiceMutedEvent
---@field player FormaPlayerId
---@field muted boolean

---@class FormaInstanceCreatedEvent
---@field instance string
---@field map FormaMapId

---@class FormaInstanceDestroyedEvent
---@field instance string

---@class FormaServerMaintenanceEvent
---@field enabled boolean
---@field reason string

---@class FormaServerModerationEvent
---@field player FormaPlayerId
---@field action FormaModerationAction
---@field reason string

---@class FormaResourceReloadedEvent
---@field resource FormaResourceId
---@field generation integer

---@class FormaTravelCancelledEvent
---@field player FormaPlayerId
---@field transferId string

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

---@class FormaConnectionDecideInput
---@field request string
---@field allow boolean

---@class FormaConnectionDecideDecision
---@field action FormaHookAction

---@class FormaServerKickInput
---@field player FormaPlayerId
---@field reason string

---@class FormaServerKickDecision
---@field action FormaHookAction
---@field patch? FormaServerKickPatch

---@class FormaServerKickPatch
---@field reason? string

---@class FormaServerAnnounceInput
---@field message string
---@field category string

---@class FormaServerAnnounceDecision
---@field action FormaHookAction
---@field patch? FormaServerAnnouncePatch

---@class FormaServerAnnouncePatch
---@field message? string

---@class FormaHealthIncapacitateInput
---@field entity FormaEntityId
---@field reason string

---@class FormaHealthIncapacitateDecision
---@field action FormaHookAction
---@field patch? FormaHealthIncapacitatePatch

---@class FormaHealthIncapacitatePatch
---@field reason? string

---@class FormaStatusApplyInput
---@field entity FormaEntityId
---@field effect string
---@field amount integer

---@class FormaStatusApplyDecision
---@field action FormaHookAction
---@field patch? FormaStatusApplyPatch

---@class FormaStatusApplyPatch
---@field amount? integer

---@class FormaVehicleHandlingInput
---@field entity FormaEntityId
---@field profile FormaAssetId

---@class FormaVehicleHandlingDecision
---@field action FormaHookAction
---@field patch? FormaVehicleHandlingPatch

---@class FormaVehicleHandlingPatch
---@field profile? FormaAssetId

---@class FormaVehicleRepairInput
---@field entity FormaEntityId
---@field amount number

---@class FormaVehicleRepairDecision
---@field action FormaHookAction
---@field patch? FormaVehicleRepairPatch

---@class FormaVehicleRepairPatch
---@field amount? number

---@class FormaWeaponProjectileInput
---@field entity FormaEntityId
---@field asset FormaAssetId
---@field amount number

---@class FormaWeaponProjectileDecision
---@field action FormaHookAction
---@field patch? FormaWeaponProjectilePatch

---@class FormaWeaponProjectilePatch
---@field amount? number

---@class FormaWeatherChangeInput
---@field durationMs integer
---@field profile FormaAssetId

---@class FormaWeatherChangeDecision
---@field action FormaHookAction
---@field patch? FormaWeatherChangePatch

---@class FormaWeatherChangePatch
---@field durationMs? integer

---@class FormaEnvironmentCalendarInput
---@field hour number
---@field frozen boolean

---@class FormaEnvironmentCalendarDecision
---@field action FormaHookAction

---@class FormaInstanceMoveInput
---@field player FormaPlayerId
---@field instance string

---@class FormaInstanceMoveDecision
---@field action FormaHookAction
---@field patch? FormaInstanceMovePatch

---@class FormaInstanceMovePatch
---@field instance? string

---@class FormaTravelRequestInput
---@field player FormaPlayerId
---@field destination FormaDestination
---@field spawn string

---@class FormaTravelRequestDecision
---@field action FormaHookAction
---@field patch? FormaTravelRequestPatch

---@class FormaTravelRequestPatch
---@field spawn? string

---@class FormaEntityOwnershipInput
---@field entity FormaEntityId
---@field player FormaPlayerId

---@class FormaEntityOwnershipDecision
---@field action FormaHookAction

---@class FormaPhysicsConstraintInput
---@field entity FormaEntityId
---@field kind FormaConstraintKind

---@class FormaPhysicsConstraintDecision
---@field action FormaHookAction

---@class FormaResourceReloadInput
---@field resource FormaResourceId

---@class FormaResourceReloadDecision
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

---@class FormaTransformComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaTransformComponent

---@class FormaPhysicsConstraintComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaConstraintComponent

---@class FormaAnimationComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaAnimationComponent

---@class FormaDamageReceiverComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaDamageReceiverComponent

---@class FormaInventoryAttachmentComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaInventoryAttachmentComponent

---@class FormaEquipmentAttachmentComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaEquipmentAttachmentComponent

---@class FormaVehicleSeatComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaVehicleSeatComponent

---@class FormaWheelComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaWheelComponent

---@class FormaSocketComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaSocketComponent

---@class FormaWorldUIComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaWorldUIComponent

---@class FormaDecalComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaDecalComponent

---@class FormaReplicatedStateComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaReplicatedStateComponent

---@class FormaScriptDataComponentChange
---@field revision integer
---@field enabled? boolean
---@field config? FormaScriptDataComponent

---@class FormaHookDecision
---@field action FormaHookAction
---@field patch? FormaCharacterSpawnPatch|FormaCharacterRespawnPatch|FormaDamageApplyPatch|FormaHealthChangePatch|FormaVehicleEnterPatch|FormaEntityCreatePatch|FormaWeaponEquipPatch|FormaMovementChangePatch|FormaCameraChangePatch|FormaPlayerPossessPatch|FormaPlayerTeleportPatch|FormaClothingEquipPatch|FormaAttributeSetPatch|FormaEntityTransformPatch|FormaWorldTransitionPatch|FormaServerKickPatch|FormaServerAnnouncePatch|FormaHealthIncapacitatePatch|FormaStatusApplyPatch|FormaVehicleHandlingPatch|FormaVehicleRepairPatch|FormaWeaponProjectilePatch|FormaWeatherChangePatch|FormaInstanceMovePatch|FormaTravelRequestPatch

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

---@class FormaResourcesGetDependentsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaResourceId[]

---@class FormaResourcesGetMetadataResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaResourceMetadata

---@class FormaResourcesGetOwnedObjectsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaOwnedObjects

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

---@class FormaAssetsCheckCompatibilityResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAssetCompatibility

---@class FormaAssetsPreloadCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAssetHandle[]

---@class FormaAssetsPreloadResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAssetsGetProgressResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAssetProgress

---@class FormaAssetsGetBudgetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAssetBudget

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

---@class FormaExportsListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaExportDescriptor[]

---@class FormaExportsCheckCompatibilityResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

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

---@class FormaConfigListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string[]

---@class FormaConfigOnReloadResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaPermissionsHasResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaPermissionsHasRoleResult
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

---@class FormaDebugGetMetricsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaDebugMetrics

---@class FormaDebugInspectEntityResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityDiagnostics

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

---@class FormaIKSetHeadTrackingResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaIKSetPoseLayerResult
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

---@class FormaComponentsSetEnabledResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaComponentInfo

---@class FormaComponentsResetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaComponentInfo

---@class FormaComponentsSerializeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPayload

---@class FormaComponentsGetRulesResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaComponentRules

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

---@class FormaTagsHasResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaWeatherTransitionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaWeatherRegisterZoneResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaWeatherGetLocalStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaLocalWeather

---@class FormaLightingApplyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaLightingCreateLightResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaLightHandle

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

---@class FormaStreamingPreloadAreaCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaStreamingProgress

---@class FormaStreamingPreloadAreaResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStreamingGetProgressResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaStreamingProgress

---@class FormaStreamingSetDataLayerCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaStreamingSetDataLayerResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStreamingLoadSublevelCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaStreamingLoadSublevelResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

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

---@class FormaMathLerpResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? number

---@class FormaMathSlerpResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaQuaternion

---@class FormaMathLookAtResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRotation

---@class FormaMathToQuaternionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaQuaternion

---@class FormaMathToRotatorResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRotation

---@class FormaMathComposeTransformResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTransform

---@class FormaMathInvertTransformResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTransform

---@class FormaMathProjectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector3

---@class FormaMathReflectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector3

---@class FormaMathRayIntersectPlaneResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRayIntersection

---@class FormaMathRayIntersectSphereResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRayIntersection

---@class FormaMathBoundsIntersectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaMathEvaluateCurveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? number

---@class FormaMathEvaluateGradientResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaColor

---@class FormaMathSeededRandomResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRandomSample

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

---@class FormaVehicleHandlingGetPropertyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? number

---@class FormaVehicleHandlingResetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaHandling

---@class FormaVehicleHandlingValidateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaHandlingValidation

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

---@class FormaCinematicsPlaySplineCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaCinematicsPlaySplineResult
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

---@class FormaMediaControlResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaMediaState

---@class FormaMediaGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaMediaState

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

---@class FormaStorageExistsCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaStorageExistsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageBatchReadCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaBatchReadResult[]

---@class FormaStorageBatchReadResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageBatchWriteCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer[]

---@class FormaStorageBatchWriteResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageIncrementCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRecord

---@class FormaStorageIncrementResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageCompareAndSwapCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRecord

---@class FormaStorageCompareAndSwapResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageSetExpiryCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaStorageSetExpiryResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaStorageWatchResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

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

---@class FormaDatabaseQueryCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaDbRow[]

---@class FormaDatabaseQueryResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaDatabaseTransactionCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaDatabaseTransactionResult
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

---@class FormaFilesExistsCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaFilesExistsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaFilesReadPackagedCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaFilesReadPackagedResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaFilesReadBinaryCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaFilesReadBinaryResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaFilesWriteBinaryCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaFilesWriteBinaryResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaFilesDecodeTomlResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPayload

---@class FormaFilesGetQuotaResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaFileQuota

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

---@class FormaHTTPSendCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaResponse

---@class FormaHTTPSendResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaHTTPSendWebhookCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaResponse

---@class FormaHTTPSendWebhookResult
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

---@class FormaVehiclesReserveSeatResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaReservationHandle

---@class FormaVehiclesGetOccupantsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVehicleSeat[]

---@class FormaVehiclesGetVisualsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVehicleVisuals

---@class FormaVehiclesGetCustomizationCatalogResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVehicleCustomizationCatalog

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

---@class FormaWeaponsSpawnProjectileResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaWeaponsMeleeAttackResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityId[]

---@class FormaWeaponsEquipItemResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEquippedItem

---@class FormaWeaponsGetEquipmentResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEquippedItem[]

---@class FormaWeaponsDropResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaWeaponsPickupResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEquippedItem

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

---@class FormaAIQueueSequenceCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaAIQueueSequenceResult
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

---@class FormaAudioRegisterZoneResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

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

---@class FormaEffectsSpawnDecalResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaDecalHandle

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

---@class FormaAttachmentsGetChildrenResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityId[]

---@class FormaAttachmentsGetSocketsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSocketInfo[]

---@class FormaAttachmentsGetSocketTransformResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTransform

---@class FormaStatusEffectsApplyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaActiveStatusEffect

---@class FormaStatusEffectsRefreshResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaActiveStatusEffect

---@class FormaStatusEffectsListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaActiveStatusEffect[]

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

---@class FormaNetworkRequestClientCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPayload

---@class FormaNetworkRequestClientResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaNetworkGetStatsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaNetworkStats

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

---@class FormaServerGetConfigResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaServerConfig

---@class FormaServerBanResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaModerationRecord

---@class FormaServerGetModerationRecordsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaModerationRecord[]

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

---@class FormaStateSetScopedResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaStateRecord

---@class FormaStateGetScopedResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaStateRecord

---@class FormaStateCompareAndSetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaStateRecord

---@class FormaStateBatchSetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaStateSubscribeScopedResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaStateListKeysResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string[]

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

---@class FormaInstancesListResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInstanceInfo[]

---@class FormaInstancesGetOccupancyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInstanceOccupancy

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

---@class FormaPlayerGetConnectionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerConnection

---@class FormaPlayerGetContextResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerContext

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

---@class FormaPlayersCountResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaPlayersFindNearbyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerInfo[]

---@class FormaPlayersFindBySessionResult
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

---@class FormaCharacterListArchetypesResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCharacterArchetype[]

---@class FormaCharacterListPresetsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCharacterPreset[]

---@class FormaCharacterCloneCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaCharacterInfo

---@class FormaCharacterCloneResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaCharacterSpawnCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaCharacterSpawnResult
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

---@class FormaAppearanceGetChannelsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAppearanceChannel[]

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

---@class FormaClothingListCatalogResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaClothingCatalogItem[]

---@class FormaClothingSerializeOutfitResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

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

---@class FormaAnimationPlayEmoteCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaAnimationPlayEmoteResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaAnimationSetLocomotionOverrideResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaAnimationGetBonesResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string[]

---@class FormaAnimationGetBoneTransformResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaBoneTransform

---@class FormaAnimationSetBoneOffsetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaAnimationCheckCompatibilityResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSkeletonCompatibility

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

---@class FormaMovementAddModifierResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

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

---@class FormaHealthSetMaximumResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVitalState

---@class FormaHealthIncapacitateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVitalState

---@class FormaHealthReviveResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVitalState

---@class FormaHealthGetDamageHistoryResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaDamageInfo[]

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

---@class FormaInputActivateContextResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaInputGetGlyphResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInputGlyph

---@class FormaInputGetActiveDeviceResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInputDevice

---@class FormaInputGetAxisResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInputAxisState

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

---@class FormaCameraShakeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaCameraCreateRenderTargetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRenderTargetHandle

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

---@class FormaVoiceGetMembersResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaPlayerId[]

---@class FormaVoiceGetStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVoiceState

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

---@class FormaConnectionsGetQueueResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaQueueStatus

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

---@class FormaTravelGetNetworkInfoResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaNetworkIdentity

---@class FormaTravelListDestinationsCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaDestinationInfo[]

---@class FormaTravelListDestinationsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaTravelGetStatusResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTransferStatus

---@class FormaTravelRecoverTransferCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTransferStatus

---@class FormaTravelRecoverTransferResult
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

---@class FormaUIPromptTextCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaUIPromptTextResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaUIPromptNumberCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? number

---@class FormaUIPromptNumberResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaUIShowContextMenuCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaUIShowContextMenuResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaUIShowRadialMenuCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaUIShowRadialMenuResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaHUDRegisterElementResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaUIHandle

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

---@class FormaScreenDeprojectResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRay

---@class FormaScreenSetPostProcessResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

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

---@class FormaWebUIOnErrorResult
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

---@class FormaMapsGetNamedLocationsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaLocation[]

---@class FormaMapsGetRoadsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaRoadSegment[]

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

---@class FormaEntitiesCreateAsyncCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaEntitiesCreateAsyncResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTaskHandle

---@class FormaEntitiesCreateBatchResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle[]

---@class FormaEntitiesCloneResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaEntitiesGetNetworkIdResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? integer

---@class FormaEntitiesFindByNetworkIdResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityHandle

---@class FormaEntitiesTransferOwnershipResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAuthorityInfo

---@class FormaEntitiesFindByTagResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityInfo[]

---@class FormaEntitiesFindByDefinitionResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityInfo[]

---@class FormaEntitiesFindClosestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityInfo

---@class FormaEntitiesFindInZoneResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityInfo[]

---@class FormaEntitiesGetBoundsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaEntityBoundsInfo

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

---@class FormaInteractionsRegisterGroupResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInteractionHandle

---@class FormaInteractionsRegisterWorldResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInteractionHandle

---@class FormaInteractionsRegisterZoneResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInteractionHandle

---@class FormaInteractionsRegisterByModelResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInteractionHandle

---@class FormaInteractionsRegisterByTagResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInteractionHandle

---@class FormaInteractionsGetOccupancyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaOccupancyInfo

---@class FormaZonesRegisterResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaZonesRegisterShapeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaZonesGetOccupantsResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaZoneOccupants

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

---@class FormaPhysicsRaycastMultiResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSurfaceHit[]

---@class FormaPhysicsGroundCheckResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSurfaceHit

---@class FormaPhysicsCreateConstraintResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaConstraintHandle

---@class FormaEnvironmentSetSurfaceResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaEnvironmentGetSunStateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSunState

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

---@class FormaNavigationValidatePathResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? boolean

---@class FormaNavigationFindReachableResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaVector3

---@class FormaNavigationAddDynamicLinkResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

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

---@class FormaConstraintHandle

---@class FormaLightHandle

---@class FormaDecalHandle

---@class FormaRenderTargetHandle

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

---List visible direct dependent resource IDs currently referencing this resource.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaResourcesGetDependentsResult
function Forma.Resources.GetDependents() end

---Inspect public manifest version, state, direct dependencies, optional dependencies, and granted capabilities.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id FormaResourceId id
---@return FormaResourcesGetMetadataResult
function Forma.Resources.GetMetadata(id) end

---Inspect live counts of handles, timers, subscriptions, hooks, entities, and UI views owned by the caller.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · resources
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaResourcesGetOwnedObjectsResult
function Forma.Resources.GetOwnedObjects() end

---Request an authorized server-side stop and clean restart of a managed resource.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id FormaResourceId id
---@return FormaResult
function Forma.Resources.Restart(id) end

---Reload a managed resource and notify dependents through lifecycle callbacks.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — blocked, budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id FormaResourceId id
---@return FormaResult
function Forma.Resources.Reload(id) end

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

---Register a validated cooked asset descriptor with dependencies, fallback, and byte size.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · assets.load
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param descriptor FormaAssetDescriptor descriptor
---@return FormaResult
function Forma.Assets.Register(descriptor) end

---Verify cook ABI, platform variant, and asset kind compatibility before loading.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id FormaAssetId id
---@param kind FormaAssetKind kind
---@return FormaAssetsCheckCompatibilityResult
function Forma.Assets.CheckCompatibility(id, kind) end

---Asynchronously preload up to 32 catalog assets into resident memory with refcounting.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.load
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param ids FormaAssetId[] ids
---@param done FormaAssetsPreloadCallback One completion on the owning game thread unless the state stops
---@return FormaAssetsPreloadResult
function Forma.Assets.Preload(ids, done) end

---Inspect resident load progress [0, 1] and active reference count for a catalog asset.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id FormaAssetId id
---@return FormaAssetsGetProgressResult
function Forma.Assets.GetProgress(id) end

---Inspect resident asset memory usage, configured budget ceiling, and pinned asset count.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, client, server · local · assets.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaAssetsGetBudgetResult
function Forma.Assets.GetBudget() end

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

---Register a SemVer-versioned synchronous cross-resource export.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · exports.register
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@param version string version
---@param callback FormaExportCallback Non-yielding handler retained by this resource
---@return FormaResult
function Forma.Exports.RegisterVersioned(name, version, callback) end

---Discover registered synchronous and asynchronous exports on a running direct dependency.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · exports.call
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, dependency_failed, invalid_arguments, permission_denied, provider_stopped, resource_stopping, unavailable, unsupported_environment
---@param provider FormaResourceId Exact package ID of a direct resolved dependency
---@return FormaExportsListResult
function Forma.Exports.List(provider) end

---Check whether a direct dependency's versioned export satisfies a SemVer range.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · exports.call
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, dependency_failed, invalid_arguments, missing_export, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param provider FormaResourceId Exact package ID of a direct resolved dependency
---@param name string name
---@param requiredRange string required range
---@return FormaExportsCheckCompatibilityResult
function Forma.Exports.CheckCompatibility(provider, name, requiredRange) end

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

---List visible configuration keys in byte order for the calling resource and role.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · config.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaConfigListResult
function Forma.Config.List() end

---Observe dynamic operator configuration reloads affecting visible resource keys.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · config.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param callback FormaConfigReloadCallback Non-yielding handler retained by this resource
---@return FormaConfigOnReloadResult
function Forma.Config.OnReload(callback) end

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

---Check whether the subject player holds an operator-assigned named administrative or gameplay role.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · permissions.check
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param role string role
---@param player? FormaPlayerId Participant in the current instance (default nil)
---@return FormaPermissionsHasRoleResult
function Forma.Permissions.HasRole(role, player) end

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

---Inspect CPU tick microseconds, memory usage, and active handles/timers/subscriptions for the calling resource.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · debug.trace
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaDebugGetMetricsResult
function Forma.Debug.GetMetrics() end

---Read diagnostic entity snapshot including attached component kinds, tags, and network ID when Developer Mode permits.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · debug.trace
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaDebugInspectEntityResult
function Forma.Debug.InspectEntity(entity) end

---Record a bounded developer profiling sample visible to authorized Developer Mode diagnostics.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · debug.trace
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param label string label
---@param durationMicros integer duration micros
---@return FormaResult
function Forma.Debug.Profile(label, durationMicros) end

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
---@overload fun(event: "player.ready", filter: FormaEventFilter, callback: FormaPlayerReadyEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "player.team", filter: FormaEventFilter, callback: FormaPlayerTeamEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "player.frozen", filter: FormaEventFilter, callback: FormaPlayerFrozenEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "character.despawned", filter: FormaEventFilter, callback: FormaCharacterDespawnedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "character.cloned", filter: FormaEventFilter, callback: FormaCharacterClonedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "entity.ownership", filter: FormaEventFilter, callback: FormaEntityOwnershipEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "entity.cloned", filter: FormaEventFilter, callback: FormaEntityClonedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "physics.constraintbroken", filter: FormaEventFilter, callback: FormaPhysicsConstraintbrokenEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.door", filter: FormaEventFilter, callback: FormaVehicleDoorEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.window", filter: FormaEventFilter, callback: FormaVehicleWindowEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.lights", filter: FormaEventFilter, callback: FormaVehicleLightsEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.trailer", filter: FormaEventFilter, callback: FormaVehicleTrailerEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.handling", filter: FormaEventFilter, callback: FormaVehicleHandlingEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "vehicle.visuals", filter: FormaEventFilter, callback: FormaVehicleVisualsEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "health.incapacitated", filter: FormaEventFilter, callback: FormaHealthIncapacitatedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "health.revived", filter: FormaEventFilter, callback: FormaHealthRevivedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "status.applied", filter: FormaEventFilter, callback: FormaStatusAppliedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "status.removed", filter: FormaEventFilter, callback: FormaStatusRemovedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "status.expired", filter: FormaEventFilter, callback: FormaStatusExpiredEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "weapon.holstered", filter: FormaEventFilter, callback: FormaWeaponHolsteredEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "weapon.projectileimpact", filter: FormaEventFilter, callback: FormaWeaponProjectileimpactEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "weapon.meleehit", filter: FormaEventFilter, callback: FormaWeaponMeleehitEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "input.device", filter: FormaEventFilter, callback: FormaInputDeviceEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "camera.mode", filter: FormaEventFilter, callback: FormaCameraModeEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "weather.lightning", filter: FormaEventFilter, callback: FormaWeatherLightningEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "environment.calendar", filter: FormaEventFilter, callback: FormaEnvironmentCalendarEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "audio.zone", filter: FormaEventFilter, callback: FormaAudioZoneEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "voice.channel", filter: FormaEventFilter, callback: FormaVoiceChannelEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "voice.muted", filter: FormaEventFilter, callback: FormaVoiceMutedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "instance.created", filter: FormaEventFilter, callback: FormaInstanceCreatedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "instance.destroyed", filter: FormaEventFilter, callback: FormaInstanceDestroyedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "server.maintenance", filter: FormaEventFilter, callback: FormaServerMaintenanceEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "server.moderation", filter: FormaEventFilter, callback: FormaServerModerationEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "resource.reloaded", filter: FormaEventFilter, callback: FormaResourceReloadedEventCallback): FormaNativeEventsSubscribeResult
---@overload fun(event: "travel.cancelled", filter: FormaEventFilter, callback: FormaTravelCancelledEventCallback): FormaNativeEventsSubscribeResult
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
---@overload fun(target: "connection.decide", priority: integer, filter: FormaHookFilter, callback: FormaConnectionDecidePlanner): FormaHooksBeforeResult
---@overload fun(target: "server.kick", priority: integer, filter: FormaHookFilter, callback: FormaServerKickPlanner): FormaHooksBeforeResult
---@overload fun(target: "server.announce", priority: integer, filter: FormaHookFilter, callback: FormaServerAnnouncePlanner): FormaHooksBeforeResult
---@overload fun(target: "health.incapacitate", priority: integer, filter: FormaHookFilter, callback: FormaHealthIncapacitatePlanner): FormaHooksBeforeResult
---@overload fun(target: "status.apply", priority: integer, filter: FormaHookFilter, callback: FormaStatusApplyPlanner): FormaHooksBeforeResult
---@overload fun(target: "vehicle.handling", priority: integer, filter: FormaHookFilter, callback: FormaVehicleHandlingPlanner): FormaHooksBeforeResult
---@overload fun(target: "vehicle.repair", priority: integer, filter: FormaHookFilter, callback: FormaVehicleRepairPlanner): FormaHooksBeforeResult
---@overload fun(target: "weapon.projectile", priority: integer, filter: FormaHookFilter, callback: FormaWeaponProjectilePlanner): FormaHooksBeforeResult
---@overload fun(target: "weather.change", priority: integer, filter: FormaHookFilter, callback: FormaWeatherChangePlanner): FormaHooksBeforeResult
---@overload fun(target: "environment.calendar", priority: integer, filter: FormaHookFilter, callback: FormaEnvironmentCalendarPlanner): FormaHooksBeforeResult
---@overload fun(target: "instance.move", priority: integer, filter: FormaHookFilter, callback: FormaInstanceMovePlanner): FormaHooksBeforeResult
---@overload fun(target: "travel.request", priority: integer, filter: FormaHookFilter, callback: FormaTravelRequestPlanner): FormaHooksBeforeResult
---@overload fun(target: "entity.ownership", priority: integer, filter: FormaHookFilter, callback: FormaEntityOwnershipPlanner): FormaHooksBeforeResult
---@overload fun(target: "physics.constraint", priority: integer, filter: FormaHookFilter, callback: FormaPhysicsConstraintPlanner): FormaHooksBeforeResult
---@overload fun(target: "resource.reload", priority: integer, filter: FormaHookFilter, callback: FormaResourceReloadPlanner): FormaHooksBeforeResult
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
---@overload fun(target: "connection.decide", priority: integer, filter: FormaHookFilter, callback: FormaConnectionDecideObserver): FormaHooksAfterResult
---@overload fun(target: "server.kick", priority: integer, filter: FormaHookFilter, callback: FormaServerKickObserver): FormaHooksAfterResult
---@overload fun(target: "server.announce", priority: integer, filter: FormaHookFilter, callback: FormaServerAnnounceObserver): FormaHooksAfterResult
---@overload fun(target: "health.incapacitate", priority: integer, filter: FormaHookFilter, callback: FormaHealthIncapacitateObserver): FormaHooksAfterResult
---@overload fun(target: "status.apply", priority: integer, filter: FormaHookFilter, callback: FormaStatusApplyObserver): FormaHooksAfterResult
---@overload fun(target: "vehicle.handling", priority: integer, filter: FormaHookFilter, callback: FormaVehicleHandlingObserver): FormaHooksAfterResult
---@overload fun(target: "vehicle.repair", priority: integer, filter: FormaHookFilter, callback: FormaVehicleRepairObserver): FormaHooksAfterResult
---@overload fun(target: "weapon.projectile", priority: integer, filter: FormaHookFilter, callback: FormaWeaponProjectileObserver): FormaHooksAfterResult
---@overload fun(target: "weather.change", priority: integer, filter: FormaHookFilter, callback: FormaWeatherChangeObserver): FormaHooksAfterResult
---@overload fun(target: "environment.calendar", priority: integer, filter: FormaHookFilter, callback: FormaEnvironmentCalendarObserver): FormaHooksAfterResult
---@overload fun(target: "instance.move", priority: integer, filter: FormaHookFilter, callback: FormaInstanceMoveObserver): FormaHooksAfterResult
---@overload fun(target: "travel.request", priority: integer, filter: FormaHookFilter, callback: FormaTravelRequestObserver): FormaHooksAfterResult
---@overload fun(target: "entity.ownership", priority: integer, filter: FormaHookFilter, callback: FormaEntityOwnershipObserver): FormaHooksAfterResult
---@overload fun(target: "physics.constraint", priority: integer, filter: FormaHookFilter, callback: FormaPhysicsConstraintObserver): FormaHooksAfterResult
---@overload fun(target: "resource.reload", priority: integer, filter: FormaHookFilter, callback: FormaResourceReloadObserver): FormaHooksAfterResult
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
---@overload fun(target: "server.kick", filter: FormaHookFilter, callback: FormaServerKickPlanner): FormaHooksReplaceResult
---@overload fun(target: "server.announce", filter: FormaHookFilter, callback: FormaServerAnnouncePlanner): FormaHooksReplaceResult
---@overload fun(target: "health.incapacitate", filter: FormaHookFilter, callback: FormaHealthIncapacitatePlanner): FormaHooksReplaceResult
---@overload fun(target: "status.apply", filter: FormaHookFilter, callback: FormaStatusApplyPlanner): FormaHooksReplaceResult
---@overload fun(target: "vehicle.handling", filter: FormaHookFilter, callback: FormaVehicleHandlingPlanner): FormaHooksReplaceResult
---@overload fun(target: "vehicle.repair", filter: FormaHookFilter, callback: FormaVehicleRepairPlanner): FormaHooksReplaceResult
---@overload fun(target: "weapon.projectile", filter: FormaHookFilter, callback: FormaWeaponProjectilePlanner): FormaHooksReplaceResult
---@overload fun(target: "weather.change", filter: FormaHookFilter, callback: FormaWeatherChangePlanner): FormaHooksReplaceResult
---@overload fun(target: "instance.move", filter: FormaHookFilter, callback: FormaInstanceMovePlanner): FormaHooksReplaceResult
---@overload fun(target: "travel.request", filter: FormaHookFilter, callback: FormaTravelRequestPlanner): FormaHooksReplaceResult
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

---Clear an active procedural IK target for a specific skeleton chain.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param chain FormaIKChain chain
---@return FormaResult
function Forma.IK.ClearTarget(entity, chain) end

---Configure procedural head and gaze tracking toward a world target with angular clamping.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param config FormaHeadTrackConfig config
---@return FormaIKSetHeadTrackingResult
function Forma.IK.SetHeadTracking(entity, config) end

---Apply a procedural pose blend layer on a compatible rig.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param layer FormaPoseLayer layer
---@return FormaIKSetPoseLayerResult
function Forma.IK.SetPoseLayer(entity, layer) end

---Reset all active procedural IK targets, head tracking, and pose layers owned by the caller.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · ik.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaResult
function Forma.IK.ResetPose(entity) end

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
---@overload fun(entity: FormaEntityHandle, kind: "transform", config: FormaTransformComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "physicsConstraint", config: FormaConstraintComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "animation", config: FormaAnimationComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "damageReceiver", config: FormaDamageReceiverComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "inventoryAttachment", config: FormaInventoryAttachmentComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "equipmentAttachment", config: FormaEquipmentAttachmentComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "vehicleSeat", config: FormaVehicleSeatComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "wheel", config: FormaWheelComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "socket", config: FormaSocketComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "worldUI", config: FormaWorldUIComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "decal", config: FormaDecalComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "replicatedState", config: FormaReplicatedStateComponent): FormaComponentsAddResult
---@overload fun(entity: FormaEntityHandle, kind: "scriptData", config: FormaScriptDataComponent): FormaComponentsAddResult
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
---@overload fun(component: FormaComponentHandle, kind: "transform", change: FormaTransformComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "physicsConstraint", change: FormaPhysicsConstraintComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "animation", change: FormaAnimationComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "damageReceiver", change: FormaDamageReceiverComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "inventoryAttachment", change: FormaInventoryAttachmentComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "equipmentAttachment", change: FormaEquipmentAttachmentComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "vehicleSeat", change: FormaVehicleSeatComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "wheel", change: FormaWheelComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "socket", change: FormaSocketComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "worldUI", change: FormaWorldUIComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "decal", change: FormaDecalComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "replicatedState", change: FormaReplicatedStateComponentChange): FormaComponentsUpdateResult
---@overload fun(component: FormaComponentHandle, kind: "scriptData", change: FormaScriptDataComponentChange): FormaComponentsUpdateResult
---@param component FormaComponentHandle component
---@param kind FormaComponentKind kind
---@param change FormaComponentChange change
---@return FormaComponentsUpdateResult
function Forma.Components.Update(component, kind, change) end

---Enable or disable a dynamic component with revision validation.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param component FormaComponentHandle component
---@param enabled boolean enabled
---@param revision integer revision
---@return FormaComponentsSetEnabledResult
function Forma.Components.SetEnabled(component, enabled, revision) end

---Reset a dynamic component to its registered default configuration.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.add
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param component FormaComponentHandle component
---@return FormaComponentsResetResult
function Forma.Components.Reset(component) end

---Serialize approved portable state of a dynamic component.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · components.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param component FormaComponentHandle component
---@return FormaComponentsSerializeResult
function Forma.Components.Serialize(component) end

---Inspect coexistence rules, required dependencies, and allowed parent traits for a component kind.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · components.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param kind FormaComponentKind kind
---@return FormaComponentsGetRulesResult
function Forma.Components.GetRules(kind) end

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

---Remove an existing tag from an owned or authorized entity.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param tag string tag
---@return FormaResult
function Forma.Tags.Remove(entity, tag) end

---Check whether an entity currently carries the specified tag.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param tag string tag
---@return FormaTagsHasResult
function Forma.Tags.Has(entity, tag) end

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

---Apply a named weather preset and toggle dynamic weather progression.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param preset string preset
---@param dynamic boolean dynamic
---@return FormaResult
function Forma.Weather.SetPreset(preset, dynamic) end

---Register a localized weather volume with priority over global weather.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param zone FormaWeatherZone zone
---@return FormaWeatherRegisterZoneResult
function Forma.Weather.RegisterZone(zone) end

---Query effective weather, temperature, wetness, snow accumulation, and surface condition at a world point.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · world.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param position FormaVector3 World point in metres
---@return FormaWeatherGetLocalStateResult
function Forma.Weather.GetLocalState(position) end

---Trigger a synchronized lightning flash and thunder audio cue near position.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param position FormaVector3 World point in metres
---@param intensity number intensity
---@return FormaResult
function Forma.Weather.TriggerLightning(position, intensity) end

---@class FormaNSLighting
Forma.Lighting = {}

---Lease ambient and sun controls within authored limits. Local accessibility luminance limits remain effective.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param state FormaLightState state
---@return FormaLightingApplyResult
function Forma.Lighting.Apply(state) end

---Create a bounded point, spot, or area light with color, intensity, radius, temperature, and shadow settings.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · environment.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param light FormaDynamicLight light
---@return FormaLightingCreateLightResult
function Forma.Lighting.CreateLight(light) end

---Update intensity, color, radius, temperature, or pose of a dynamic light handle.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · environment.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param handle FormaLightHandle handle
---@param light FormaDynamicLight light
---@return FormaResult
function Forma.Lighting.UpdateLight(handle, light) end

---Destroy a caller-owned dynamic light handle.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · environment.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param handle FormaLightHandle handle
---@return FormaResult
function Forma.Lighting.DestroyLight(handle) end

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

---Preload World Partition cells covering a spherical radius around center metres.
---Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · streaming.load
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param center FormaVector3 center
---@param radius number Interaction range in metres, greater than zero and at most ten
---@param done FormaStreamingPreloadAreaCallback One completion on the owning game thread unless the state stops
---@return FormaStreamingPreloadAreaResult
function Forma.Streaming.PreloadArea(center, radius, done) end

---Inspect cell streaming progress and readiness for a named region.
---Proposal · proposed · native pending · streaming · 0.9.0 · standalone, client, server · local · world.read
---Runtime floors — standalone 0.9.0, client 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param region string region
---@return FormaStreamingGetProgressResult
function Forma.Streaming.GetProgress(region) end

---Activate or deactivate an approved World Partition data layer.
---Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · streaming.load
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param layer string layer
---@param active boolean active
---@param done FormaStreamingSetDataLayerCallback One completion on the owning game thread unless the state stops
---@return FormaStreamingSetDataLayerResult
function Forma.Streaming.SetDataLayer(layer, active, done) end

---Stream in an approved map sublevel at a validated transform.
---Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · streaming.load
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param sublevel string sublevel
---@param pose FormaTransform World transform in metres and degrees
---@param done FormaStreamingLoadSublevelCallback One completion on the owning game thread unless the state stops
---@return FormaStreamingLoadSublevelResult
function Forma.Streaming.LoadSublevel(sublevel, pose, done) end

---Unload a previously loaded sublevel after evacuating dynamic tokens.
---Proposal · proposed · native pending · streaming · 0.9.0 · standalone, server · authority · streaming.load
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param sublevel string sublevel
---@return FormaResult
function Forma.Streaming.UnloadSublevel(sublevel) end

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

---Enable, disable, or select an approved variant for an authored interior.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · interiors.control
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param config FormaInteriorConfig config
---@return FormaResult
function Forma.Interiors.Configure(config) end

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

---Interpolate between two finite numbers using a named easing curve.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param a number a
---@param b number b
---@param alpha number alpha
---@param easing FormaEasing easing
---@return FormaMathLerpResult
function Forma.Math.Lerp(a, b, alpha, easing) end

---Spherically interpolate between two unit quaternions along the shortest arc.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param a FormaQuaternion a
---@param b FormaQuaternion b
---@param alpha number alpha
---@return FormaMathSlerpResult
function Forma.Math.Slerp(a, b, alpha) end

---Compute a world rotator facing from origin toward target with a reference up vector.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param origin FormaVector3 origin
---@param target FormaVector3 target
---@param up FormaVector3 up
---@return FormaMathLookAtResult
function Forma.Math.LookAt(origin, target, up) end

---Convert a pitch/yaw/roll degree rotator to a unit quaternion.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param rotation FormaRotation rotation
---@return FormaMathToQuaternionResult
function Forma.Math.ToQuaternion(rotation) end

---Convert a unit quaternion to a pitch/yaw/roll degree rotator.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param quaternion FormaQuaternion quaternion
---@return FormaMathToRotatorResult
function Forma.Math.ToRotator(quaternion) end

---Compose a parent transform with a local child transform in right-handed Z-up metres.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param parent FormaTransform parent
---@param child FormaTransform child
---@return FormaMathComposeTransformResult
function Forma.Math.ComposeTransform(parent, child) end

---Invert a non-degenerate transform with nonzero scale components.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param transform FormaTransform transform
---@return FormaMathInvertTransformResult
function Forma.Math.InvertTransform(transform) end

---Project a 3D vector onto a nonzero direction vector.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param value FormaVector3 value
---@param onto FormaVector3 onto
---@return FormaMathProjectResult
function Forma.Math.Project(value, onto) end

---Reflect an incident 3D vector across a unit surface normal.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param value FormaVector3 value
---@param normal FormaVector3 normal
---@return FormaMathReflectResult
function Forma.Math.Reflect(value, normal) end

---Compute forward intersection of a ray with an infinite plane.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param ray FormaRay ray
---@param plane FormaPlane plane
---@return FormaMathRayIntersectPlaneResult
function Forma.Math.RayIntersectPlane(ray, plane) end

---Compute nearest forward intersection of a ray with a bounding sphere.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param ray FormaRay ray
---@param sphere FormaSphere sphere
---@return FormaMathRayIntersectSphereResult
function Forma.Math.RayIntersectSphere(ray, sphere) end

---Test whether two axis-aligned bounding boxes overlap.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param a FormaBounds a
---@param b FormaBounds b
---@return FormaMathBoundsIntersectResult
function Forma.Math.BoundsIntersect(a, b) end

---Evaluate a keyframed numeric curve at the given time parameter.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param curve FormaCurve curve
---@param time number time
---@return FormaMathEvaluateCurveResult
function Forma.Math.EvaluateCurve(curve, time) end

---Evaluate a normalized color gradient at position in [0, 1].
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param gradient FormaGradient gradient
---@param position number World point in metres
---@return FormaMathEvaluateGradientResult
function Forma.Math.EvaluateGradient(gradient, position) end

---Generate a deterministic pseudorandom sample and next seed from an integer seed and stream.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · math.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param seed integer seed
---@param stream integer stream
---@return FormaMathSeededRandomResult
function Forma.Math.SeededRandom(seed, stream) end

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

---Read a single numeric handling property from an active vehicle.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param property FormaHandlingProperty property
---@return FormaVehicleHandlingGetPropertyResult
function Forma.VehicleHandling.GetProperty(vehicle, property) end

---Update a single bounded vehicle handling property independently within cooked safety limits.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param property FormaHandlingProperty property
---@param value number value
---@return FormaResult
function Forma.VehicleHandling.SetProperty(vehicle, property, value) end

---Restore a vehicle's handling profile to its cooked factory baseline.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@return FormaVehicleHandlingResetResult
function Forma.VehicleHandling.Reset(vehicle) end

---Validate a candidate handling configuration against the vehicle asset's cooked safety bounds.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param tuning FormaHandling tuning
---@return FormaVehicleHandlingValidateResult
function Forma.VehicleHandling.Validate(asset, tuning) end

---Apply marine buoyancy, thrust, rudder, and hull drag tuning to a boat vehicle.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param profile FormaMarineHandling profile
---@return FormaResult
function Forma.VehicleHandling.ApplyMarineProfile(vehicle, profile) end

---Apply fixed-wing lift, drag, thrust, control surface, and stall tuning to an aircraft.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param profile FormaAircraftHandling profile
---@return FormaResult
function Forma.VehicleHandling.ApplyAircraftProfile(vehicle, profile) end

---Apply rotor RPM, collective, cyclic, tail rotor, and hover assist tuning to a helicopter.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.tune
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param profile FormaRotorcraftHandling profile
---@return FormaResult
function Forma.VehicleHandling.ApplyRotorcraftProfile(vehicle, profile) end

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

---Configure minimap visibility, zoom level, rotation mode, and optional custom map overlay.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param config FormaMinimapConfig config
---@return FormaResult
function Forma.MapUI.ConfigureMinimap(config) end

---Remove a previously created custom map marker pin.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param pin FormaSubscriptionHandle pin
---@return FormaResult
function Forma.MapUI.RemovePin(pin) end

---Set the player's active navigation destination waypoint.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param position FormaVector3 World point in metres
---@param label string label
---@return FormaResult
function Forma.MapUI.SetWaypoint(position, label) end

---Clear the active caller-owned GPS route and waypoint overlay.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · map.markers
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaResult
function Forma.MapUI.ClearRoute() end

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

---Animate a camera along a spline path with easing and optional look-at tracking.
---Proposal · proposed · native pending · cinematics · 0.9.0 · standalone, client · presentation · cinematics.play
---Runtime floors — standalone 0.9.0, client 0.9.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param spline FormaSplineCamera spline
---@param done FormaCinematicsPlaySplineCallback One completion on the owning game thread unless the state stops
---@return FormaCinematicsPlaySplineResult
function Forma.Cinematics.PlaySpline(camera, spline, done) end

---Stop an active cinematic sequence and restore the prior camera view.
---Proposal · proposed · native pending · cinematics · 0.9.0 · standalone, client · presentation · cinematics.play
---Runtime floors — standalone 0.9.0, client 0.9.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param task FormaTaskHandle Outstanding operation owned by the caller
---@return FormaResult
function Forma.Cinematics.Stop(task) end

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

---Pause, resume, seek, adjust volume, or toggle looping on an active approved media playback task.
---Proposal · proposed · native pending · media · 0.9.0 · standalone, client · presentation · media.play
---Runtime floors — standalone 0.9.0, client 0.9.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param task FormaTaskHandle Outstanding operation owned by the caller
---@param patch FormaMediaPatch patch
---@return FormaMediaControlResult
function Forma.Media.Control(task, patch) end

---Snapshot current position, duration, pause state, and gain of an active media playback task.
---Proposal · proposed · native pending · media · 0.9.0 · standalone, client · presentation · media.play
---Runtime floors — standalone 0.9.0, client 0.9.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param task FormaTaskHandle Outstanding operation owned by the caller
---@return FormaMediaGetStateResult
function Forma.Media.GetState(task) end

---Select or disable a packaged subtitle track for an active media playback task.
---Proposal · proposed · native pending · media · 0.9.0 · standalone, client · presentation · media.play
---Runtime floors — standalone 0.9.0, client 0.9.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param task FormaTaskHandle Outstanding operation owned by the caller
---@param track string track
---@return FormaResult
function Forma.Media.SetSubtitles(task, track) end

---Broadcast an authoritative playback timestamp for synchronized local media on a world display surface.
---Proposal · proposed · native pending · media · 0.9.0 · standalone, server · authority · media.play
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param surfaceEntity FormaEntityHandle surface entity
---@param clip FormaAssetId clip
---@param positionSeconds number position seconds
---@return FormaResult
function Forma.Media.Sync(surfaceEntity, clip, positionSeconds) end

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

---Check whether a scoped storage key currently exists without transferring its full payload.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param key FormaKey key
---@param done FormaStorageExistsCallback One completion on the owning game thread unless the state stops
---@return FormaStorageExistsResult
function Forma.Storage.Exists(key, done) end

---Read up to 64 scoped storage keys in a single bounded batch.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param keys FormaKey[] keys
---@param done FormaStorageBatchReadCallback One completion on the owning game thread unless the state stops
---@return FormaStorageBatchReadResult
function Forma.Storage.BatchRead(keys, done) end

---Write up to 64 revision-checked scoped storage entries in one batch.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param writes FormaWrite[] One to 64 distinct conditional replacements in one partition
---@param done FormaStorageBatchWriteCallback One completion on the owning game thread unless the state stops
---@return FormaStorageBatchWriteResult
function Forma.Storage.BatchWrite(writes, done) end

---Atomically add a finite numeric delta to a numeric storage key and return the updated record.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, type_mismatch, unavailable, unsupported_environment
---@param key FormaKey key
---@param delta number delta
---@param done FormaStorageIncrementCallback One completion on the owning game thread unless the state stops
---@return FormaStorageIncrementResult
function Forma.Storage.Increment(key, delta, done) end

---Atomically replace a storage key only when its stored revision equals write.revision.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param write FormaWrite Conditional replacement with expected revision, zero for creation
---@param done FormaStorageCompareAndSwapCallback One completion on the owning game thread unless the state stops
---@return FormaStorageCompareAndSwapResult
function Forma.Storage.CompareAndSwap(write, done) end

---Attach a time-to-live expiration in seconds to a session or temporary storage key.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.write
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param key FormaKey key
---@param ttlSeconds integer ttl seconds
---@param done FormaStorageSetExpiryCallback One completion on the owning game thread unless the state stops
---@return FormaStorageSetExpiryResult
function Forma.Storage.SetExpiry(key, ttlSeconds, done) end

---Subscribe to revision change notifications under a storage scope and key prefix.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param scope FormaScope scope
---@param prefix string prefix
---@param callback FormaStorageWatchCallback Non-yielding handler retained by this resource
---@return FormaStorageWatchResult
function Forma.Storage.Watch(scope, prefix, callback) end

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

---Execute a server-side parameterized database query with named parameter bindings and bounded row count.
---Proposal · proposed · native pending · database · 0.6.0 · server · server · database.execute
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param query FormaDbQuery query
---@param done FormaDatabaseQueryCallback One completion on the owning game thread unless the state stops
---@return FormaDatabaseQueryResult
function Forma.Database.Query(query, done) end

---Execute up to 32 parameterized server database statements inside a single atomic transaction.
---Proposal · proposed · native pending · database · 0.6.0 · server · server · database.execute
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, cancelled, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param queries FormaDbQuery[] queries
---@param done FormaDatabaseTransactionCallback One completion on the owning game thread unless the state stops
---@return FormaDatabaseTransactionResult
function Forma.Database.Transaction(queries, done) end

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

---Check whether a relative path exists inside the resource's private or packaged file scope.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param path string path
---@param done FormaFilesExistsCallback One completion on the owning game thread unless the state stops
---@return FormaFilesExistsResult
function Forma.Files.Exists(path, done) end

---Read an immutable UTF-8 file bundled inside the calling resource archive.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param path string path
---@param done FormaFilesReadPackagedCallback One completion on the owning game thread unless the state stops
---@return FormaFilesReadPackagedResult
function Forma.Files.ReadPackaged(path, done) end

---Read a bounded base64-encoded binary payload from the resource-private data partition.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param path string path
---@param done FormaFilesReadBinaryCallback One completion on the owning game thread unless the state stops
---@return FormaFilesReadBinaryResult
function Forma.Files.ReadBinary(path, done) end

---Atomically write a bounded base64-encoded binary file into the resource-private data partition.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.write
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param path string path
---@param base64Data string base64 data
---@param done FormaFilesWriteBinaryCallback One completion on the owning game thread unless the state stops
---@return FormaFilesWriteBinaryResult
function Forma.Files.WriteBinary(path, base64Data, done) end

---Decode a bounded UTF-8 TOML document into a portable Lua table.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param text string text
---@return FormaFilesDecodeTomlResult
function Forma.Files.DecodeToml(text) end

---Inspect byte usage, file count, and configured quota for this resource's private storage.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · files.read
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaFilesGetQuotaResult
function Forma.Files.GetQuota() end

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

---Send a typed server-side HTTP GET/POST/PUT/PATCH/DELETE request to an operator-allowlisted destination with headers, query params, retry policy, and size limits.
---Proposal · proposed · native pending · http · 0.6.0 · server · server · http.request
---Runtime floors — server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param request FormaHttpRequest request
---@param done FormaHTTPSendCallback One completion on the owning game thread unless the state stops
---@param secret? FormaSecretHandle Endpoint-scoped vault reference, omitted for public endpoints (default nil)
---@return FormaHTTPSendResult
function Forma.HTTP.Send(request, done, secret) end

---Deliver a signed structured webhook payload to an operator-approved webhook endpoint.
---Proposal · proposed · native pending · http · 0.6.0 · server · server · http.request
---Runtime floors — server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param webhook FormaWebhookRequest webhook
---@param done FormaHTTPSendWebhookCallback One completion on the owning game thread unless the state stops
---@param secret? FormaSecretHandle Endpoint-scoped vault reference, omitted for public endpoints (default nil)
---@return FormaHTTPSendWebhookResult
function Forma.HTTP.SendWebhook(webhook, done, secret) end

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

---Register a custom vehicle definition binding a cooked asset, vehicle class, and seat layout.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.create
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param definition FormaVehicleDefinition definition
---@return FormaResult
function Forma.Vehicles.RegisterDefinition(definition) end

---Move an occupied player to another available seat inside their current vehicle.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param seat integer One-based seat index, with 1 reserved for the driver
---@return FormaResult
function Forma.Vehicles.SwitchSeat(player, seat) end

---Temporarily reserve a specific vehicle seat for an authorized player.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param seat integer One-based seat index, with 1 reserved for the driver
---@param player FormaPlayerId Participant in the current instance
---@return FormaVehiclesReserveSeatResult
function Forma.Vehicles.ReserveSeat(vehicle, seat, player) end

---Inspect all seats, states, and current occupant player IDs of a vehicle.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@return FormaVehiclesGetOccupantsResult
function Forma.Vehicles.GetOccupants(vehicle) end

---Lock or unlock vehicle door entry.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param locked boolean locked
---@return FormaResult
function Forma.Vehicles.SetLock(vehicle, locked) end

---Open, close, or break an individual vehicle door, hood, or trunk.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param part FormaDoorPart part
---@param action FormaPartAction action
---@return FormaResult
function Forma.Vehicles.SetDoor(vehicle, part, action) end

---Open, close, or break an indexed vehicle window.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param index integer index
---@param action FormaPartAction action
---@return FormaResult
function Forma.Vehicles.SetWindow(vehicle, index, action) end

---Control headlights, high beams, indicators, hazards, brake, reverse, emergency lights, and siren.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param lights FormaVehicleLights lights
---@return FormaResult
function Forma.Vehicles.SetLights(vehicle, lights) end

---Set validated registration plate text and plate background style.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param text string text
---@param style string style
---@return FormaResult
function Forma.Vehicles.SetPlate(vehicle, text, style) end

---Recover, flip upright, or reset a stuck vehicle at the nearest clear surface.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param upright boolean upright
---@return FormaResult
function Forma.Vehicles.Recover(vehicle, upright) end

---Couple a compatible trailer or towed vehicle to a tractor hitch socket.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param tractor FormaEntityHandle tractor
---@param trailer FormaEntityHandle trailer
---@return FormaResult
function Forma.Vehicles.AttachTrailer(tractor, trailer) end

---Decouple the currently attached trailer or towed vehicle safely.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param tractor FormaEntityHandle tractor
---@return FormaResult
function Forma.Vehicles.DetachTrailer(tractor) end

---Read current paint finishes, tints, wheels, body kits, liveries, decals, dirt, and hidden parts.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@return FormaVehiclesGetVisualsResult
function Forma.Vehicles.GetVisuals(vehicle) end

---Apply validated visual customization (paints, finishes, wheels, body kits, spoilers, exhausts, lights, liveries, decals, dirt, part visibility).
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param visuals FormaVehicleVisuals visuals
---@return FormaResult
function Forma.Vehicles.SetVisuals(vehicle, visuals) end

---Locally preview vehicle visual modifications on the client without committing authoritative state.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client · presentation · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param visuals FormaVehicleVisuals visuals
---@return FormaResult
function Forma.Vehicles.PreviewVisuals(vehicle, visuals) end

---Discard local visual customization preview and restore authoritative vehicle appearance.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client · presentation · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@return FormaResult
function Forma.Vehicles.RestoreVisuals(vehicle) end

---Discover compatible wheels, body kits, spoilers, liveries, and toggleable parts for a vehicle asset.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, client, server · local · vehicles.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@return FormaVehiclesGetCustomizationCatalogResult
function Forma.Vehicles.GetCustomizationCatalog(asset) end

---Schedule one shift for a controlled ground vehicle. Reverse is -1, neutral 0, forward gears 1 through the configured count. Reject reverse above 0.5 m/s, skipped sequential gears or overlapping shifts with conflict. Automatic supports only -1, 0 and 1 (drive).
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param gear integer gear
---@return FormaResult
function Forma.Vehicles.SelectGear(vehicle, gear) end

---Replace wear, damage and brake wear fractions on one zero-based wheel at rest. Reject moving vehicles with conflict. Preserve all other wheels and replicate the next physics snapshot.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param index integer index
---@param condition FormaWheelCondition condition
---@return FormaResult
function Forma.Vehicles.SetWheelCondition(vehicle, index, condition) end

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

---Register a custom weapon or non-combat equipment definition with slots and fire modes.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param definition FormaWeaponDefinition definition
---@return FormaResult
function Forma.Weapons.RegisterDefinition(definition) end

---Holster the entity's currently drawn weapon or equipment.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaResult
function Forma.Weapons.Holster(entity) end

---Draw the weapon or equipment assigned to the named slot.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param slot string Exact named slot exposed by the asset
---@return FormaResult
function Forma.Weapons.Draw(entity, slot) end

---Cancel an in-progress weapon reload before completion.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaResult
function Forma.Weapons.CancelReload(entity) end

---Configure aim state, scope zoom, and crosshair visibility/style.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, client · presentation · weapons.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param aim FormaAimConfig aim
---@return FormaResult
function Forma.Weapons.SetAim(entity, aim) end

---Set normalized durability [0, 1] on the active weapon or equipment.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param fraction number Progress from zero through one
---@return FormaResult
function Forma.Weapons.SetDurability(entity, fraction) end

---Spawn an authoritative simulated projectile with ballistics, lifetime, and impact attribution.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param owner FormaEntityHandle owner
---@param projectile FormaProjectileRequest projectile
---@return FormaWeaponsSpawnProjectileResult
function Forma.Weapons.SpawnProjectile(owner, projectile) end

---Execute an authoritative melee sweep returning hit entity IDs within range and arc.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param attacker FormaEntityHandle attacker
---@param attack FormaMeleeRequest attack
---@return FormaWeaponsMeleeAttackResult
function Forma.Weapons.MeleeAttack(attacker, attack) end

---Toggle defensive melee blocking stance on an entity.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param blocking boolean blocking
---@return FormaResult
function Forma.Weapons.SetBlocking(entity, blocking) end

---Register a unique resource-scoped equipment ID and compatible cooked asset, slot and socket for this generation. Remove definitions after dependent items on stop.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, not_found, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param definition FormaEquipmentDefinition definition
---@return FormaResult
function Forma.Weapons.RegisterEquipment(definition) end

---Equip one registered item in its empty declared slot on a controlled actor. Attach at the approved socket and return a detached snapshot.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param actor FormaEntityHandle actor
---@param definition string definition
---@return FormaWeaponsEquipItemResult
function Forma.Weapons.EquipItem(actor, definition) end

---Read equipment on a controlled actor in ascending slot order. Return a detached empty array when unequipped.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param actor FormaEntityHandle actor
---@return FormaWeaponsGetEquipmentResult
function Forma.Weapons.GetEquipment(actor) end

---Detach a droppable equipped item into one owned pickup at the actor feet. Preserve durability. Fail atomically if no safe ground or the slot is empty.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param actor FormaEntityHandle actor
---@param slot string Exact named slot exposed by the asset
---@return FormaWeaponsDropResult
function Forma.Weapons.Drop(actor, slot) end

---Consume a same-resource pickup within two metres and clear sight into its empty compatible slot. Serialize competing attempts, invalidate the pickup handle on commit.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param actor FormaEntityHandle actor
---@param pickup FormaEntityHandle pickup
---@return FormaWeaponsPickupResult
function Forma.Weapons.Pickup(actor, pickup) end

---Remove the owned equipped item and attachment without a world drop. Persistent inventory is separate and must commit before disposal.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param actor FormaEntityHandle actor
---@param slot string Exact named slot exposed by the asset
---@return FormaResult
function Forma.Weapons.UnequipItem(actor, slot) end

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

---Register a reusable native NPC behaviour, faction, perception, and crowd profile.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id string id
---@param profile FormaAgentProfile profile
---@return FormaResult
function Forma.AI.RegisterProfile(id, profile) end

---Cancel active tasks and cleanly remove an owned NPC agent.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param agent FormaEntityHandle agent
---@return FormaResult
function Forma.AI.Despawn(agent) end

---Execute an ordered sequence of NPC tasks with priority and interruption handling.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, cancelled, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
---@param agent FormaEntityHandle agent
---@param orders FormaBehaviourOrder[] orders
---@param priority integer priority
---@param done FormaAIQueueSequenceCallback One completion on the owning game thread unless the state stops
---@return FormaAIQueueSequenceResult
function Forma.AI.QueueSequence(agent, orders, priority, done) end

---Interrupt and clear the NPC's currently running task or sequence.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param agent FormaEntityHandle agent
---@return FormaResult
function Forma.AI.CancelOrder(agent) end

---Configure NPC sight range, FOV, hearing range, memory duration, and alertness decay.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param agent FormaEntityHandle agent
---@param config FormaPerceptionConfig config
---@return FormaResult
function Forma.AI.SetPerceptionConfig(agent, config) end

---Configure global or zone-scoped ambient pedestrian and vehicle traffic density caps.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param config FormaPopulationConfig config
---@return FormaResult
function Forma.AI.SetPopulation(config) end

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

---Register a named sound alias with default bus category and attenuation profile.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param definition FormaSoundDef definition
---@return FormaResult
function Forma.Audio.RegisterSound(definition) end

---Enable or disable physical geometry occlusion filtering on a spatial sound.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param sound FormaSoundHandle sound
---@param enabled boolean enabled
---@return FormaResult
function Forma.Audio.SetOcclusion(sound, enabled) end

---Register a spatial audio and reverb volume with priority.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · audio.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param zone FormaAudioZone zone
---@return FormaAudioRegisterZoneResult
function Forma.Audio.RegisterZone(zone) end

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

---Update a scalar Niagara particle parameter on an active spawned effect.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param effect FormaSubscriptionHandle effect
---@param name string name
---@param value number value
---@return FormaResult
function Forma.Effects.SetParameter(effect, name, value) end

---Stop and release an active particle or Niagara effect immediately.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param effect FormaSubscriptionHandle effect
---@return FormaResult
function Forma.Effects.Stop(effect) end

---Project a bounded decal material onto world geometry with automatic lifetime cleanup.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param config FormaDecalConfig config
---@return FormaEffectsSpawnDecalResult
function Forma.Effects.SpawnDecal(config) end

---Remove an active projected decal handle.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · effects.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param decal FormaDecalHandle decal
---@return FormaResult
function Forma.Effects.RemoveDecal(decal) end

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

---Set a scalar parameter on an approved dynamic material instance slot.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param slot string Exact named slot exposed by the asset
---@param parameter string parameter
---@param value number value
---@return FormaResult
function Forma.Materials.SetScalar(entity, slot, parameter, value) end

---Set a 4-component vector parameter on an approved dynamic material instance slot.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param slot string Exact named slot exposed by the asset
---@param parameter string parameter
---@param value FormaVector4 value
---@return FormaResult
function Forma.Materials.SetVector(entity, slot, parameter, value) end

---Replace a mesh slot's material with an approved catalog material asset.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param slot string Exact named slot exposed by the asset
---@param material FormaAssetId material
---@return FormaResult
function Forma.Materials.Replace(entity, slot, material) end

---Restore a mesh slot's original cooked material and release dynamic overrides.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · materials.edit
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param slot string Exact named slot exposed by the asset
---@return FormaResult
function Forma.Materials.Restore(entity, slot) end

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

---List entity IDs directly attached as children of the given parent entity.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaAttachmentsGetChildrenResult
function Forma.Attachments.GetChildren(entity) end

---Enumerate named attachment sockets and bones exposed by an entity's mesh.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaAttachmentsGetSocketsResult
function Forma.Attachments.GetSockets(entity) end

---Read the world or local transform of a named socket or bone on an entity.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param socket string socket
---@param space FormaFrameDirection space
---@return FormaAttachmentsGetSocketTransformResult
function Forma.Attachments.GetSocketTransform(entity, socket, space) end

---Bind owned child to an owned parent at a local offset. Select at most one cooked bone or socket. Reject cycles. Parent loss detaches at world pose unless destroyWithParent is set.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · attachments.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param child FormaEntityHandle child
---@param parent FormaEntityHandle parent
---@param rule FormaAttachmentRule rule
---@return FormaResult
function Forma.Attachments.BindRelative(child, parent, rule) end

---@class FormaNSStatusEffects
Forma.StatusEffects = {}

---Register a reusable status effect definition with stacking, periodic ticks, and tags.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param definition FormaStatusEffectDef definition
---@return FormaResult
function Forma.StatusEffects.Register(definition) end

---Apply or stack a registered status effect on an entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param effectId string effect id
---@param stacks integer stacks
---@return FormaStatusEffectsApplyResult
function Forma.StatusEffects.Apply(entity, effectId, stacks) end

---Remove an active status effect from an entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param effectId string effect id
---@return FormaResult
function Forma.StatusEffects.Remove(entity, effectId) end

---Refresh the remaining duration of an active status effect on an entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param effectId string effect id
---@return FormaStatusEffectsRefreshResult
function Forma.StatusEffects.Refresh(entity, effectId) end

---Inspect all active status effects, stack counts, and remaining durations on an entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · status.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaStatusEffectsListResult
function Forma.StatusEffects.List(entity) end

---Grant or remove immunity to status effects matching a tag.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · status.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param tag string tag
---@param immune boolean immune
---@return FormaResult
function Forma.StatusEffects.SetImmunity(entity, tag, immune) end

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

---Send an unreliable schema-validated client-to-server message for high-frequency telemetry.
---Proposal · proposed · native pending · network · 0.7.0 · client · client · network.client
---Runtime floors — client 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.Network.SendUnreliable(topic, payload) end

---Send a reliable server message to all players currently assigned to a named group.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param group string group
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.Network.SendToGroup(group, topic, payload) end

---Send a reliable server message to all players currently in the specified instance.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param instance FormaInstanceHandle instance
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.Network.SendToInstance(instance, topic, payload) end

---Send a reliable server message to all relevant players within radius metres of center.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param center FormaVector3 center
---@param radius number Interaction range in metres, greater than zero and at most ten
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.Network.SendToProximity(center, radius, topic, payload) end

---Send a correlated request from server to a single authenticated client with timeout and cancellation.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · network.server
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, cancelled, disconnected, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param topic string Allowlisted topic for this direction and message kind
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@param done FormaNetworkRequestClientCallback One completion on the owning game thread unless the state stops
---@return FormaNetworkRequestClientResult
function Forma.Network.RequestClient(player, topic, payload, done) end

---Read non-sensitive network throughput, RTT, and dropped message telemetry for the local link.
---Proposal · proposed · native pending · network · 0.7.0 · standalone, client, server · local · network.receive
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@return FormaNetworkGetStatsResult
function Forma.Network.GetStats() end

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

---Read non-secret server configuration, capacity, tags, region, and maintenance flag.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.read
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaServerGetConfigResult
function Forma.Server.GetConfig() end

---Update authorized server metadata, capacity ceiling, tags, or maintenance state.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param config FormaServerConfig config
---@return FormaResult
function Forma.Server.SetConfig(config) end

---Broadcast an authoritative administrative announcement to all connected players.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — blocked, budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param message string message
---@param category string category
---@return FormaResult
function Forma.Server.Announce(message, category) end

---Disconnect an online player with an audited moderation reason.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — blocked, budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param reason string reason
---@return FormaResult
function Forma.Server.Kick(player, reason) end

---Record an authorized timed or permanent server ban and disconnect the player.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param reason string reason
---@param durationSeconds integer duration seconds
---@return FormaServerBanResult
function Forma.Server.Ban(player, reason, durationSeconds) end

---Lift an active server ban and append an audit entry.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param reason string reason
---@return FormaResult
function Forma.Server.Unban(player, reason) end

---Inspect server-side moderation records for a player ID.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaServerGetModerationRecordsResult
function Forma.Server.GetModerationRecords(player) end

---Toggle server maintenance mode, blocking new non-staff admissions.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param enabled boolean enabled
---@param reason string reason
---@return FormaResult
function Forma.Server.SetMaintenance(enabled, reason) end

---Schedule an audited graceful server shutdown with countdown notice and durable flush.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param countdownSeconds integer countdown seconds
---@param reason string reason
---@return FormaResult
function Forma.Server.Shutdown(countdownSeconds, reason) end

---Append a structured entry to the server's immutable operator audit log.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · server.admin
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param action string action
---@param subject string subject
---@param details FormaPayload details
---@return FormaResult
function Forma.Server.Audit(action, subject, details) end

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

---Configure relevancy distance, replication frequency Hz, and dormancy mode for a replicated entity.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · replication.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param policy FormaReplicationPolicy policy
---@return FormaResult
function Forma.Replication.SetPolicy(entity, policy) end

---Set explicit network dormancy state on a static or sleeping replicated entity.
---Proposal · proposed · native pending · network · 0.7.0 · server · server · replication.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param dormancy FormaDormancyMode dormancy
---@return FormaResult
function Forma.Replication.SetDormancy(entity, dormancy) end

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

---Set a replicated state value in any of the 9 supported scopes (global, experience, server, instance, player, character, entity, vehicle, resource).
---Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write
---Runtime floors — standalone 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param address FormaStateAddress address
---@param value FormaPayload value
---@return FormaStateSetScopedResult
function Forma.State.SetScoped(address, value) end

---Read a replicated state value and revision from a typed scope address.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param address FormaStateAddress address
---@return FormaStateGetScopedResult
function Forma.State.GetScoped(address) end

---Conditionally update a scoped replicated state entry only if its revision matches expectedRevision.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write
---Runtime floors — standalone 0.7.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param address FormaStateAddress address
---@param expectedRevision integer expected revision
---@param value FormaPayload value
---@return FormaStateCompareAndSetResult
function Forma.State.CompareAndSet(address, expectedRevision, value) end

---Atomically commit up to 64 revision-checked scoped replicated state entries in one delta.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · state.write
---Runtime floors — standalone 0.7.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param entries FormaStateBatchEntry[] entries
---@return FormaStateBatchSetResult
function Forma.State.BatchSet(entries) end

---Observe changes and late-join snapshots for a specific scoped state key.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param address FormaStateAddress address
---@param callback FormaStateCallback Non-yielding handler retained by this resource
---@return FormaStateSubscribeScopedResult
function Forma.State.SubscribeScoped(address, callback) end

---List visible replicated state keys stored under a scope and subject identifier.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · state.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param scope FormaStateScope scope
---@param subject string subject
---@return FormaStateListKeysResult
function Forma.State.ListKeys(scope, subject) end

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

---List all active server routing instances and their current maps and memberships.
---Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaInstancesListResult
function Forma.Instances.List() end

---Return a player from a custom routing instance back to the server's default instance.
---Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaResult
function Forma.Instances.RemovePlayer(player) end

---Assign a replicated entity to a specific server routing instance.
---Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param instance FormaInstanceHandle instance
---@return FormaResult
function Forma.Instances.AssignEntity(entity, instance) end

---Configure instance visibility, population, local weather, clock, and entry permission.
---Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param instance FormaInstanceHandle instance
---@param config FormaInstanceConfig config
---@return FormaResult
function Forma.Instances.Configure(instance, config) end

---Read live player count, entity count, and capacity of a routing instance.
---Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param instance FormaInstanceHandle instance
---@return FormaInstancesGetOccupancyResult
function Forma.Instances.GetOccupancy(instance) end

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

---Inspect non-sensitive connection state, latency in ms, and connection duration.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · player.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@return FormaPlayerGetConnectionResult
function Forma.Player.GetConnection(player) end

---Snapshot current character, controlled entity, vehicle, seat, world, instance, team, and group.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · player.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@return FormaPlayerGetContextResult
function Forma.Player.GetContext(player) end

---Freeze or unfreeze authoritative pawn movement for a player while keeping system safety menus reachable.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · player.control
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param frozen boolean frozen
---@return FormaResult
function Forma.Player.SetFrozen(player, frozen) end

---Disable spectator mode and return the player to unpossessed or prior control state.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaResult
function Forma.Player.StopSpectating(player) end

---Assign a player to a named gameplay team.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param team string team
---@return FormaResult
function Forma.Player.SetTeam(player, team) end

---Assign a player to a named gameplay group or squad.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param group string group
---@return FormaResult
function Forma.Player.SetGroup(player, group) end

---Set the preferred semantic spawn location tag for a player's next spawn or respawn.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param spawn string spawn
---@return FormaResult
function Forma.Player.SetSpawn(player, spawn) end

---Atomically move a pawn from its current player to an unpossessed player in the same instance. Revoke old input before one released and one possessed event. Reject stale ownership or occupied destination.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · player.possess
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param source FormaPlayerId source
---@param destination FormaPlayerId Registered travel alias
---@param pawn FormaEntityHandle pawn
---@return FormaResult
function Forma.Player.TransferPossession(source, destination, pawn) end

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

---Count players currently visible in the active session or instance.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaPlayersCountResult
function Forma.Players.Count() end

---Find connected players within radius metres of a world position.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · player.read
---Runtime floors — standalone 0.3.0, client 0.3.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param center FormaVector3 center
---@param radius number Interaction range in metres, greater than zero and at most ten
---@param limit integer limit
---@return FormaPlayersFindNearbyResult
function Forma.Players.FindNearby(center, radius, limit) end

---Resolve a connected player handle from their ephemeral session identifier.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · player.read
---Runtime floors — standalone 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param sessionId string session id
---@return FormaPlayersFindBySessionResult
function Forma.Players.FindBySession(sessionId) end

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

---Register an approved human, non-human, or custom avatar skeleton archetype.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · character.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param archetype FormaCharacterArchetype archetype
---@return FormaResult
function Forma.Character.RegisterArchetype(archetype) end

---List available human, non-human, and custom character archetypes.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · character.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaCharacterListArchetypesResult
function Forma.Character.ListArchetypes() end

---Discover approved character presets compatible with a cooked body profile.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, client, server · local · character.read
---Runtime floors — standalone 0.6.0, client 0.6.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param body FormaAssetId body
---@return FormaCharacterListPresetsResult
function Forma.Character.ListPresets(body) end

---Clone an owned saved character into a new draft under authorized roster limits.
---Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · character.control
---Runtime floors — standalone 0.6.0, server 0.7.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, not_owned, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param sourceId FormaCharacterId source id
---@param name string name
---@param done FormaCharacterCloneCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterCloneResult
function Forma.Character.Clone(player, sourceId, name, done) end

---Spawn a selected character pawn at a validated world transform.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · character.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param character FormaCharacterId Selected character ID bound to the authenticated participant
---@param pose FormaTransform World transform in metres and degrees
---@param done FormaCharacterSpawnCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterSpawnResult
function Forma.Character.Spawn(player, character, pose, done) end

---Despawn a player's active character pawn cleanly without deleting saved roster data.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · character.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaResult
function Forma.Character.Despawn(player) end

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

---Discover cooked MetaHuman or body customization channels, numeric ranges, and compatible assets.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · appearance.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param body FormaAssetId body
---@return FormaAppearanceGetChannelsResult
function Forma.Appearance.GetChannels(body) end

---Apply granular appearance controls (body, skin, face, eyes, hair, makeup, tattoos, scars, accessories) within cooked body limits.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · appearance.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param patch FormaAppearanceFeaturePatch patch
---@return FormaResult
function Forma.Appearance.SetFeature(player, patch) end

---Blend an authored facial expression preset on a compatible character rig.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · appearance.edit
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param expression FormaExpressionState expression
---@return FormaResult
function Forma.Appearance.SetExpression(entity, expression) end

---Reset transient appearance overrides back to the saved character baseline.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · appearance.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaResult
function Forma.Appearance.Reset(player) end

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

---Discover clothing categories, slots, variants, and layer metadata compatible with a body profile.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · clothing.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param body FormaAssetId body
---@param category string category
---@return FormaClothingListCatalogResult
function Forma.Clothing.ListCatalog(body, category) end

---Temporarily hide a clothing slot visually without removing equipped item ownership.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param slot string Exact named slot exposed by the asset
---@return FormaResult
function Forma.Clothing.HideSlot(player, slot) end

---Restore visibility of a previously hidden clothing slot.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param slot string Exact named slot exposed by the asset
---@return FormaResult
function Forma.Clothing.RestoreSlot(player, slot) end

---Customize clothing material, fabric, color channels, pattern, logo, text, wear, dirt, and physics profile.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · clothing.edit
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param patch FormaClothingMaterialPatch patch
---@return FormaResult
function Forma.Clothing.SetMaterial(player, patch) end

---Apply a complete outfit and custom designs to an in-game mannequin entity for live inspection.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · clothing.edit
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param mannequin FormaEntityHandle mannequin
---@param outfit FormaOutfit outfit
---@return FormaResult
function Forma.Clothing.PreviewOnMannequin(mannequin, outfit) end

---Serialize a validated outfit structure into a canonical portable JSON representation.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · clothing.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param outfit FormaOutfit outfit
---@return FormaClothingSerializeOutfitResult
function Forma.Clothing.SerializeOutfit(outfit) end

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

---Register a named animation, emote, or gesture alias pointing to an approved cooked clip.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param id string id
---@param clip FormaAssetId clip
---@param category string category
---@return FormaResult
function Forma.Animation.Register(id, clip, category) end

---Stop an active animation playback task with an explicit blend-out duration in ms.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param task FormaTaskHandle Outstanding operation owned by the caller
---@param blendOutMs integer blend out ms
---@return FormaResult
function Forma.Animation.Stop(task, blendOutMs) end

---Play a registered emote or gesture on a compatible character entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, cancelled, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param emoteId string emote id
---@param done FormaAnimationPlayEmoteCallback One completion on the owning game thread unless the state stops
---@return FormaAnimationPlayEmoteResult
function Forma.Animation.PlayEmote(entity, emoteId, done) end

---Override the base locomotion animation set on a compatible entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param profile FormaAssetId profile
---@return FormaAnimationSetLocomotionOverrideResult
function Forma.Animation.SetLocomotionOverride(entity, profile) end

---Enumerate bone names exposed by an entity's skeletal mesh.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaAnimationGetBonesResult
function Forma.Animation.GetBones(entity) end

---Read the current world or local transform of a named skeleton bone.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param bone string bone
---@param space FormaFrameDirection space
---@return FormaAnimationGetBoneTransformResult
function Forma.Animation.GetBoneTransform(entity, bone, space) end

---Apply a bounded procedural bone offset on an approved skeleton.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param offset FormaBoneOffset offset
---@return FormaAnimationSetBoneOffsetResult
function Forma.Animation.SetBoneOffset(entity, offset) end

---Clear all caller-owned procedural bone offsets on an entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaResult
function Forma.Animation.ClearBoneOffsets(entity) end

---Apply an additive upper-body aim offset in degrees.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param aim FormaAimOffset aim
---@return FormaResult
function Forma.Animation.SetAimOffset(entity, aim) end

---Verify whether an animation asset is compatible with an entity's skeleton rig.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · animation.play
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param clip FormaAssetId clip
---@return FormaAnimationCheckCompatibilityResult
function Forma.Animation.CheckCompatibility(entity, clip) end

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

---Register a named reusable locomotion profile validated against cooked safety envelopes.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param id string id
---@param profile FormaMotionProfile profile
---@return FormaResult
function Forma.Movement.RegisterProfile(id, profile) end

---Restore the pawn's default movement profile and clear caller-owned overrides.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param pawn FormaEntityHandle pawn
---@return FormaResult
function Forma.Movement.ResetProfile(pawn) end

---Apply a stackable movement modifier with priority and optional expiry.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param pawn FormaEntityHandle pawn
---@param modifier FormaMovementModifier modifier
---@return FormaMovementAddModifierResult
function Forma.Movement.AddModifier(pawn, modifier) end

---Remove an active stackable movement modifier and recompute effective speeds.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param modifier FormaSubscriptionHandle modifier
---@return FormaResult
function Forma.Movement.RemoveModifier(modifier) end

---Apply an authoritative instantaneous velocity impulse to a pawn's locomotion controller.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param pawn FormaEntityHandle pawn
---@param impulse FormaVector3 impulse
---@return FormaResult
function Forma.Movement.AddImpulse(pawn, impulse) end

---Configure root motion handling policy on an authoritative pawn.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param pawn FormaEntityHandle pawn
---@param mode FormaRootMotion mode
---@return FormaResult
function Forma.Movement.SetRootMotion(pawn, mode) end

---Register a supported custom native movement controller definition with prediction capabilities.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param definition FormaMovementControllerDef definition
---@return FormaResult
function Forma.Movement.RegisterController(definition) end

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

---Set the maximum health ceiling for an entity and clamp current health if required.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param maximum number maximum
---@return FormaHealthSetMaximumResult
function Forma.Health.SetMaximum(entity, maximum) end

---Configure passive health regeneration rate and post-damage delay.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param regen FormaVitalRegen regen
---@return FormaResult
function Forma.Health.SetRegeneration(entity, regen) end

---Set a damage multiplier or resistance for a damage kind and optional body region.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param resistance FormaDamageResistance resistance
---@return FormaResult
function Forma.Health.SetResistance(entity, resistance) end

---Grant or revoke temporary damage immunity on an entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param immune boolean immune
---@param durationMs integer Duration in integer milliseconds
---@return FormaResult
function Forma.Health.SetImmunity(entity, immune, durationMs) end

---Transition a living entity into the downed/incapacitated life state.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param reason string reason
---@return FormaHealthIncapacitateResult
function Forma.Health.Incapacitate(entity, reason) end

---Revive an incapacitated entity back to the alive state with the specified health.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · health.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param health number health
---@return FormaHealthReviveResult
function Forma.Health.Revive(entity, health) end

---Read recent validated damage attribution entries recorded on an entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param limit integer limit
---@return FormaHealthGetDamageHistoryResult
function Forma.Health.GetDamageHistory(entity, limit) end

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

---Unregister a previously registered input action owned by this resource.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@return FormaResult
function Forma.Input.Unregister(name) end

---Register a named input mapping context with explicit priority and consumption policy.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param context FormaInputContextDef context
---@return FormaResult
function Forma.Input.RegisterContext(context) end

---Activate a registered input mapping context while preserving OS and safety bindings.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@return FormaInputActivateContextResult
function Forma.Input.ActivateContext(name) end

---Deactivate a previously activated input mapping context.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@return FormaResult
function Forma.Input.DeactivateContext(name) end

---Restore an input action to its declared default keyboard and gamepad binding.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@return FormaResult
function Forma.Input.ResetBinding(name) end

---Read the localized display label and device-specific glyph asset for an action's active binding.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param action string action
---@return FormaInputGetGlyphResult
function Forma.Input.GetGlyph(action) end

---Query the player's currently active input device class.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaInputGetActiveDeviceResult
function Forma.Input.GetActiveDevice() end

---Trigger comfort-capped controller rumble within user haptic accessibility settings.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param request FormaVibrationRequest request
---@return FormaResult
function Forma.Input.SetVibration(request) end

---Consume the current frame's input action so lower-priority contexts do not receive it.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param action string action
---@return FormaResult
function Forma.Input.Consume(action) end

---Read normalized 2D analog stick, mouse delta, or trigger axis values and magnitude.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · input.bind
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param action string action
---@return FormaInputGetAxisResult
function Forma.Input.GetAxis(action) end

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

---Switch a camera view between supported gameplay modes (firstPerson, thirdPerson, topDown, isometric, orbit, vehicle, drone, security, etc.).
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param mode FormaCameraMode mode
---@return FormaResult
function Forma.Camera.SetMode(camera, mode) end

---Configure closed camera properties including mode, FOV, zoom, aspect, near clip, DOF, aperture, exposure, lag, spring arm, collision, and shoulder offset.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param config FormaCameraConfig config
---@return FormaResult
function Forma.Camera.Configure(camera, config) end

---Aim a camera toward a world-space point in metres.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param target FormaVector3 target
---@return FormaResult
function Forma.Camera.LookAt(camera, target) end

---Clamp pitch, yaw, and zoom ranges for an owned camera.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param limits FormaCameraLimits limits
---@return FormaResult
function Forma.Camera.SetLimits(camera, limits) end

---Trigger a comfort-capped camera shake using an approved shake profile.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param shake FormaCameraShake shake
---@return FormaCameraShakeResult
function Forma.Camera.Shake(camera, shake) end

---Set stack override priority in [-100, 100] for an owned camera view.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.4.0, client 0.4.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param priority integer priority
---@return FormaResult
function Forma.Camera.SetPriority(camera, priority) end

---Create a bounded secondary render target for a security monitor or vehicle reverse camera.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param config FormaRenderTargetConfig config
---@return FormaCameraCreateRenderTargetResult
function Forma.Camera.CreateRenderTarget(camera, config) end

---Destroy a camera render target and release GPU buffers immediately.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param target FormaRenderTargetHandle target
---@return FormaResult
function Forma.Camera.DestroyRenderTarget(target) end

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

---Create a server-managed radio, call, or team voice channel.
---Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param config FormaVoiceChannelConfig config
---@return FormaResult
function Forma.Voice.CreateChannel(config) end

---Destroy a server-managed voice channel and disconnect its members.
---Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param channel string channel
---@return FormaResult
function Forma.Voice.DestroyChannel(channel) end

---List players currently assigned to a voice channel.
---Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param channel string channel
---@return FormaVoiceGetMembersResult
function Forma.Voice.GetMembers(channel) end

---Apply or lift an authoritative server voice mute without overriding a user's local self-mute.
---Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param muted boolean muted
---@return FormaResult
function Forma.Voice.SetMuted(player, muted) end

---Apply or lift an authoritative server deafen state for a player.
---Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param deafened boolean deafened
---@return FormaResult
function Forma.Voice.SetDeafened(player, deafened) end

---Inspect local push-to-talk, mute, deafen, proximity range, and OS microphone consent state without exposing audio samples.
---Proposal · proposed · native pending · voice · 0.11.0 · standalone, client · presentation · voice.activity
---Runtime floors — standalone 0.11.0, client 0.11.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaVoiceGetStateResult
function Forma.Voice.GetState() end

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

---Defer an incoming connection request while performing asynchronous whitelist or queue checks.
---Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, conflict, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param request string request
---@param message string message
---@return FormaResult
function Forma.Connections.Defer(request, message) end

---Update the user-visible connection progress message and normalized fraction for a deferred request.
---Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param request string request
---@param message string message
---@param fraction number Progress from zero through one
---@return FormaResult
function Forma.Connections.SetProgress(request, message, fraction) end

---Inspect a queued player's position, total queue length, and estimated wait time.
---Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@return FormaConnectionsGetQueueResult
function Forma.Connections.GetQueue(player) end

---Enable or disable strict operator whitelist enforcement during admission.
---Proposal · proposed · native pending · admission · 0.11.0 · server · server · connections.admit
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param enabled boolean enabled
---@return FormaResult
function Forma.Connections.SetWhitelist(enabled) end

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

---Read operator network identity, current server identity, region, and connected server count.
---Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaTravelGetNetworkInfoResult
function Forma.Travel.GetNetworkInfo() end

---Discover connected operator network destinations with live capacity, queue depth, and availability.
---Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param done FormaTravelListDestinationsCallback One completion on the owning game thread unless the state stops
---@return FormaTravelListDestinationsResult
function Forma.Travel.ListDestinations(done) end

---Cancel a pending cross-server transfer before its commit point and release the reservation.
---Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer
---Runtime floors — server 0.11.0
---Failures — already_committed, budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param transferId string transfer id
---@return FormaResult
function Forma.Travel.Cancel(transferId) end

---Inspect transfer state, destination, arrival anchor, and lease expiry timestamp.
---Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param transferId string transfer id
---@return FormaTravelGetStatusResult
function Forma.Travel.GetStatus(transferId) end

---Reconcile a failed or reconnecting cross-server transfer and restore single-writer character ownership.
---Proposal · proposed · native pending · travel · 0.11.0 · server · server · travel.transfer
---Runtime floors — server 0.11.0
---Failures — budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param done FormaTravelRecoverTransferCallback One completion on the owning game thread unless the state stops
---@return FormaTravelRecoverTransferResult
function Forma.Travel.RecoverTransfer(player, done) end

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

---Display a modal text input dialog returning the submitted string or cancelled.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param title string title
---@param placeholder string placeholder
---@param maxLength integer max length
---@param done FormaUIPromptTextCallback One completion on the owning game thread unless the state stops
---@return FormaUIPromptTextResult
function Forma.UI.PromptText(title, placeholder, maxLength, done) end

---Display a bounded numeric input dialog returning a finite number or cancelled.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param title string title
---@param minimum number minimum
---@param maximum number maximum
---@param done FormaUIPromptNumberCallback One completion on the owning game thread unless the state stops
---@return FormaUIPromptNumberResult
function Forma.UI.PromptNumber(title, minimum, maximum, done) end

---Open a contextual menu returning the selected option ID.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param title string title
---@param options FormaMenuOption[] options
---@param done FormaUIShowContextMenuCallback One completion on the owning game thread unless the state stops
---@return FormaUIShowContextMenuResult
function Forma.UI.ShowContextMenu(title, options, done) end

---Open a radial wheel selection menu returning the selected option ID.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, cancelled, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param options FormaMenuOption[] options
---@param done FormaUIShowRadialMenuCallback One completion on the owning game thread unless the state stops
---@return FormaUIShowRadialMenuResult
function Forma.UI.ShowRadialMenu(options, done) end

---Show, update progress on, or hide a branded local loading screen.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · ui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param screen FormaLoadingScreen screen
---@return FormaResult
function Forma.UI.SetLoadingScreen(screen) end

---@class FormaNSHUD
Forma.HUD = {}

---Request visibility of the local gameplay overlay. System safety indicators remain visible.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, conflict, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param visible boolean visible
---@return FormaResult
function Forma.HUD.SetVisible(visible) end

---Show or hide an individual default HUD element such as minimap, health, ammo, or crosshair.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param element FormaHudElement element
---@param visible boolean visible
---@return FormaResult
function Forma.HUD.SetElementVisible(element, visible) end

---Register a custom anchored HUD container with safe-area, layer, scaling, and opacity rules.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param config FormaHudElementConfig config
---@return FormaHUDRegisterElementResult
function Forma.HUD.RegisterElement(config) end

---Animate or update anchor, offset, scale, layer, visibility, or opacity of a custom HUD element.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · hud.control
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param handle FormaUIHandle handle
---@param config FormaHudElementConfig config
---@return FormaResult
function Forma.HUD.UpdateElement(handle, config) end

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

---Convert a 2D viewport pixel coordinate into a world-space origin and unit direction ray.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param pixel FormaVector2 pixel
---@return FormaScreenDeprojectResult
function Forma.Screen.Deproject(pixel) end

---Animate a full-screen color fade transition within comfort limits.
---Proposal · proposed · native pending · core · 0.5.0 · standalone, client · presentation · screen.read
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param fade FormaScreenFade fade
---@return FormaResult
function Forma.Screen.Fade(fade) end

---Apply bounded color grading and post-processing overrides respecting accessibility limits.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client · presentation · screen.read
---Runtime floors — standalone 0.8.0, client 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param config FormaPostProcessConfig config
---@return FormaScreenSetPostProcessResult
function Forma.Screen.SetPostProcess(config) end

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

---Destroy a WebUI view, cancel in-flight bridge requests, and release renderer memory.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@return FormaResult
function Forma.WebUI.Destroy(view) end

---Show or hide a WebUI view without tearing down its local DOM state.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param visible boolean visible
---@return FormaResult
function Forma.WebUI.SetVisible(view, visible) end

---Navigate a WebUI view to another approved local packaged HTML entry inside the owning resource.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param path string path
---@return FormaResult
function Forma.WebUI.Navigate(view, path) end

---Configure keyboard focus and cursor capture for a ready WebUI view while keeping system escape active.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param keyboard boolean keyboard
---@param cursor boolean cursor
---@return FormaResult
function Forma.WebUI.SetFocus(view, keyboard, cursor) end

---Configure WebUI screen position, size, resolution, opacity, and z-order layer.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.create
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param config FormaWebUIConfig config
---@return FormaResult
function Forma.WebUI.Configure(view, config) end

---Observe local asset load failures, bridge timeouts, and script errors reported by a WebUI view.
---Proposal · proposed · native pending · webui · 0.5.0 · standalone, client · presentation · webui.message
---Runtime floors — standalone 0.5.0, client 0.5.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param view FormaUIHandle Surface owned by the current state
---@param callback FormaErrorCallback Non-yielding handler retained by this resource
---@return FormaWebUIOnErrorResult
function Forma.WebUI.OnError(view, callback) end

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

---Activate a supported cooked world variant on the current map.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · world.transition
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param variant string variant
---@return FormaResult
function Forma.World.SetVariant(variant) end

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

---Register a map descriptor and default spawn semantic in the active experience catalog.
---Proposal · proposed · native pending · core · 0.9.0 · standalone, server · authority · maps.read
---Runtime floors — standalone 0.9.0, server 0.9.0
---Failures — budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param definition FormaMapDefinition definition
---@return FormaResult
function Forma.Maps.Register(definition) end

---List authored named locations, interiors, and teleport destinations for a map.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · maps.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param map FormaMapId map
---@return FormaMapsGetNamedLocationsResult
function Forma.Maps.GetNamedLocations(map) end

---Read road and path centerline segments exported with the map catalog.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · maps.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param map FormaMapId map
---@return FormaMapsGetRoadsResult
function Forma.Maps.GetRoads(map) end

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

---Register a named entity definition binding a cooked asset, default tags, and simulation policy.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, duplicate_registration, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param definition FormaEntityDefinition definition
---@return FormaResult
function Forma.Entities.RegisterDefinition(definition) end

---Asynchronously load and spawn an authoritative entity, returning a cancellable task handle.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param pose FormaTransform World transform in metres and degrees
---@param done FormaEntitiesCreateAsyncCallback One completion on the owning game thread unless the state stops
---@return FormaEntitiesCreateAsyncResult
function Forma.Entities.CreateAsync(asset, pose, done) end

---Spawn up to 64 authoritative entities in one bounded batch.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param items FormaEntitySpawnItem[] items
---@return FormaEntitiesCreateBatchResult
function Forma.Entities.CreateBatch(items) end

---Clone a supported entity with its approved properties at a new world transform.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param pose FormaTransform World transform in metres and degrees
---@return FormaEntitiesCloneResult
function Forma.Entities.Clone(entity, pose) end

---Read the authoritative multiplayer network identifier assigned to a replicated entity.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaEntitiesGetNetworkIdResult
function Forma.Entities.GetNetworkId(entity) end

---Resolve a visible replicated entity handle by its multiplayer network identifier.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.7.0, client 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param networkId integer network id
---@return FormaEntitiesFindByNetworkIdResult
function Forma.Entities.FindByNetworkId(networkId) end

---Voluntarily release an active bounded control lease on an entity.
---Proposal · proposed · native pending · core · 0.7.0 · standalone, server · authority · entities.control
---Runtime floors — standalone 0.7.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaResult
function Forma.Entities.ReleaseControl(entity) end

---Transfer network control ownership of a replicated entity to an authorized player.
---Proposal · proposed · native pending · core · 0.7.0 · server · server · entities.control
---Runtime floors — server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param player FormaPlayerId Participant in the current instance
---@return FormaEntitiesTransferOwnershipResult
function Forma.Entities.TransferOwnership(entity, player) end

---Query visible entities carrying an exact tag up to the bounded limit.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param tag string tag
---@param limit integer limit
---@return FormaEntitiesFindByTagResult
function Forma.Entities.FindByTag(tag, limit) end

---Query visible entities spawned from a registered definition identifier.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param definitionId string definition id
---@param limit integer limit
---@return FormaEntitiesFindByDefinitionResult
function Forma.Entities.FindByDefinition(definitionId, limit) end

---Find the nearest visible entity matching a tag within search radius in metres.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param center FormaVector3 center
---@param radius number Interaction range in metres, greater than zero and at most ten
---@param tag string tag
---@return FormaEntitiesFindClosestResult
function Forma.Entities.FindClosest(center, radius, tag) end

---Query visible entities currently inside a registered named zone.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param zoneId string zone id
---@param limit integer limit
---@return FormaEntitiesFindInZoneResult
function Forma.Entities.FindInZone(zoneId, limit) end

---Smoothly interpolate an entity transform over durationMs using the selected easing curve.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param pose FormaTransform World transform in metres and degrees
---@param durationMs integer Duration in integer milliseconds
---@param easing FormaEasing easing
---@return FormaResult
function Forma.Entities.MoveSmooth(entity, pose, durationMs, easing) end

---Teleport an entity with explicit ground alignment, surface alignment, and velocity preservation rules.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param pose FormaTransform World transform in metres and degrees
---@param options FormaTeleportOptions options
---@return FormaResult
function Forma.Entities.Teleport(entity, pose, options) end

---Update closed entity visibility, opacity, collision, gravity, freeze, damageability, shadow, LOD, and draw distance properties.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.edit
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param patch FormaEntityRenderPatch patch
---@return FormaResult
function Forma.Entities.SetRenderProperties(entity, patch) end

---Read world bounding box, pivot point, and orthonormal forward/right/up basis vectors.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · entities.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@return FormaEntitiesGetBoundsResult
function Forma.Entities.GetBounds(entity) end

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

---Register a multi-option interaction group with priority, LOS, permission, and state conditions.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param target FormaEntityId target
---@param group FormaInteractionGroup group
---@param callback FormaInteractionCallback Non-yielding handler retained by this resource
---@return FormaInteractionsRegisterGroupResult
function Forma.Interactions.RegisterGroup(target, group, callback) end

---Register a world-space coordinate interaction not tied to a single dynamic entity.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param position FormaVector3 World point in metres
---@param options FormaActionOptions options
---@param callback FormaInteractionCallback Non-yielding handler retained by this resource
---@return FormaInteractionsRegisterWorldResult
function Forma.Interactions.RegisterWorld(position, options, callback) end

---Register an interaction available whenever an eligible player stands inside a named zone.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param zoneId string zone id
---@param options FormaActionOptions options
---@param callback FormaInteractionCallback Non-yielding handler retained by this resource
---@return FormaInteractionsRegisterZoneResult
function Forma.Interactions.RegisterZone(zoneId, options, callback) end

---Bind a creator-defined interaction across all instances of an approved model asset without C++.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param options FormaActionOptions options
---@param callback FormaInteractionCallback Non-yielding handler retained by this resource
---@return FormaInteractionsRegisterByModelResult
function Forma.Interactions.RegisterByModel(asset, options, callback) end

---Bind an interaction definition to all entities carrying an exact tag.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param tag string tag
---@param options FormaActionOptions options
---@param callback FormaInteractionCallback Non-yielding handler retained by this resource
---@return FormaInteractionsRegisterByTagResult
function Forma.Interactions.RegisterByTag(tag, options, callback) end

---Dynamically update an active interaction's label, icon, hold duration, radius, or slot count.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param interaction FormaInteractionHandle Active registration returned by Interactions.Register
---@param options FormaActionOptions options
---@return FormaResult
function Forma.Interactions.UpdateOptions(interaction, options) end

---Inspect current Smart Object slot capacity, reservations, and active occupants.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · interactions.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param interaction FormaInteractionHandle Active registration returned by Interactions.Register
---@return FormaInteractionsGetOccupancyResult
function Forma.Interactions.GetOccupancy(interaction) end

---Configure character entry and exit alignment transforms for a Smart Object interaction.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param interaction FormaInteractionHandle Active registration returned by Interactions.Register
---@param alignment FormaInteractionAlignment alignment
---@return FormaResult
function Forma.Interactions.SetAlignment(interaction, alignment) end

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

---Register a box, sphere, polygon, cylinder, capsule, moving, nested, or height-restricted zone.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param shape FormaZoneShape shape
---@param callback FormaZoneCallback Non-yielding handler retained by this resource
---@return FormaZonesRegisterShapeResult
function Forma.Zones.RegisterShape(shape, callback) end

---Remove an active registered zone and stop occupancy callbacks.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param zone FormaSubscriptionHandle zone
---@return FormaResult
function Forma.Zones.Remove(zone) end

---Snapshot players and entities currently inside a named registered zone.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param zoneId string zone id
---@return FormaZonesGetOccupantsResult
function Forma.Zones.GetOccupants(zoneId) end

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

---Perform an ordered multi-hit line trace returning surface materials and blocking flags.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param origin FormaVector3 origin
---@param destination FormaVector3 Registered travel alias
---@param limit integer limit
---@return FormaPhysicsRaycastMultiResult
function Forma.Physics.RaycastMulti(origin, destination, limit) end

---Probe downward from position to detect ground elevation, normal, and physical surface material.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param position FormaVector3 World point in metres
---@param maxDistance number max distance
---@return FormaPhysicsGroundCheckResult
function Forma.Physics.GroundCheck(position, maxDistance) end

---Set linear velocity in m/s on a simulated physics body.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param velocity FormaVector3 velocity
---@return FormaResult
function Forma.Physics.SetVelocity(entity, velocity) end

---Set angular velocity in deg/s on a simulated physics body.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param angularVelocity FormaVector3 angular velocity
---@return FormaResult
function Forma.Physics.SetAngularVelocity(entity, angularVelocity) end

---Wake or put to sleep a simulated physics body.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param sleeping boolean sleeping
---@return FormaResult
function Forma.Physics.SetSleeping(entity, sleeping) end

---Assign collision group, channel mask, and contact event policy on an entity.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param filter FormaCollisionFilter filter
---@return FormaResult
function Forma.Physics.SetCollisionFilter(entity, filter) end

---Create a fixed, hinge, spring, slider, ballJoint, or cable physics constraint between two bodies.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param config FormaConstraintConfig config
---@return FormaPhysicsCreateConstraintResult
function Forma.Physics.CreateConstraint(config) end

---Release and destroy an active physics constraint handle.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param constraint FormaConstraintHandle constraint
---@return FormaResult
function Forma.Physics.ReleaseConstraint(constraint) end

---Apply a world force in newtons at a world point in metres for one physics step. Reject non-simulated bodies and lever arms over 100 m.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · physics.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, not_found, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param force FormaVector3 force
---@param point FormaVector3 point
---@return FormaResult
function Forma.Physics.ApplyForceAt(entity, force, point) end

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

---Configure world date, calendar time, time speed scale, and freeze state.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param calendar FormaCalendarConfig calendar
---@return FormaResult
function Forma.Environment.SetCalendar(calendar) end

---Read sunrise hour, sunset hour, sun direction vector, and normalized daylight factor.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · world.read
---Runtime floors — standalone 0.4.0, client 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaEnvironmentGetSunStateResult
function Forma.Environment.GetSunState() end

---Configure cloud coverage, atmospheric density, visibility range, and sky tint.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · environment.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param sky FormaSkyConfig sky
---@return FormaResult
function Forma.Environment.SetSky(sky) end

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

---Validate whether an ordered sequence of waypoints remains navigable for the agent profile.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · navigation.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param points FormaVector3[] points
---@param profile FormaAssetId profile
---@return FormaNavigationValidatePathResult
function Forma.Navigation.ValidatePath(points, profile) end

---Find a reachable navmesh position within radius metres of origin.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, client, server · local · navigation.read
---Runtime floors — standalone 0.8.0, client 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param origin FormaVector3 origin
---@param radius number Interaction range in metres, greater than zero and at most ten
---@param profile FormaAssetId profile
---@return FormaNavigationFindReachableResult
function Forma.Navigation.FindReachable(origin, radius, profile) end

---Register a temporary runtime navigation link connecting two navmesh positions.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · navigation.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param link FormaNavLink link
---@return FormaNavigationAddDynamicLinkResult
function Forma.Navigation.AddDynamicLink(link) end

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

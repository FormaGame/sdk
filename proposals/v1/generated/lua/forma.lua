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

---@alias FormaNativeName "application.suspending"|"experience.loaded"|"resource.changed"|"dependency.changed"|"world.ready"|"map.changed"|"player.joined"|"player.left"|"character.selected"|"character.spawned"|"movement.changed"|"animation.notify"|"clothing.changed"|"health.changed"|"damage.applied"|"health.died"|"entity.created"|"entity.destroyed"|"streaming.changed"|"physics.contact"|"interaction.changed"|"zone.entered"|"zone.exited"|"vehicle.seat"|"weapon.fired"|"input.action"|"camera.changed"|"ui.focus"|"session.changed"|"connection.changed"|"storage.committed"|"travel.completed"|"ai.finished"|"experience.stopping"|"resource.failed"|"character.removed"|"animation.ended"|"vehicle.damaged"|"weapon.reloaded"|"interaction.progress"|"ui.ready"|"travel.failed"

---@alias FormaHookTarget "character.spawn"|"character.respawn"|"damage.apply"|"health.change"|"vehicle.enter"|"vehicle.exit"|"interaction.begin"|"interaction.complete"|"entity.create"|"entity.destroy"|"weapon.equip"|"movement.change"|"camera.change"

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

---@alias FormaNativeCallback fun(event: FormaApplicationSuspendingEvent|FormaExperienceLoadedEvent|FormaResourceChangedEvent|FormaDependencyChangedEvent|FormaWorldReadyEvent|FormaMapChangedEvent|FormaPlayerJoinedEvent|FormaPlayerLeftEvent|FormaCharacterSelectedEvent|FormaCharacterSpawnedEvent|FormaMovementChangedEvent|FormaAnimationNotifyEvent|FormaClothingChangedEvent|FormaHealthChangedEvent|FormaDamageAppliedEvent|FormaHealthDiedEvent|FormaEntityCreatedEvent|FormaEntityDestroyedEvent|FormaStreamingChangedEvent|FormaPhysicsContactEvent|FormaInteractionChangedEvent|FormaZoneEnteredEvent|FormaZoneExitedEvent|FormaVehicleSeatEvent|FormaWeaponFiredEvent|FormaInputActionEvent|FormaCameraChangedEvent|FormaUiFocusEvent|FormaSessionChangedEvent|FormaConnectionChangedEvent|FormaStorageCommittedEvent|FormaTravelCompletedEvent|FormaAiFinishedEvent|FormaExperienceStoppingEvent|FormaResourceFailedEvent|FormaCharacterRemovedEvent|FormaAnimationEndedEvent|FormaVehicleDamagedEvent|FormaWeaponReloadedEvent|FormaInteractionProgressEvent|FormaUiReadyEvent|FormaTravelFailedEvent)

---@alias FormaHookObserver fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput)

---@alias FormaHookDecisionCallback fun(ctx: FormaCharacterSpawnInput|FormaCharacterRespawnInput|FormaDamageApplyInput|FormaHealthChangeInput|FormaVehicleEnterInput|FormaVehicleExitInput|FormaInteractionBeginInput|FormaInteractionCompleteInput|FormaEntityCreateInput|FormaEntityDestroyInput|FormaWeaponEquipInput|FormaMovementChangeInput|FormaCameraChangeInput): FormaHookDecision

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

---@alias FormaDatabaseExecuteCallback fun(result: FormaDatabaseExecuteCompletion)

---@alias FormaFilesReadCallback fun(result: FormaFilesReadCompletion)

---@alias FormaFilesWriteCallback fun(result: FormaFilesWriteCompletion)

---@alias FormaHTTPRequestCallback fun(result: FormaHTTPRequestCompletion)

---@alias FormaWeaponsReloadCallback fun(result: FormaWeaponsReloadCompletion)

---@alias FormaAIMoveCallback fun(result: FormaAIMoveCompletion)

---@alias FormaAIOrderCallback fun(result: FormaAIOrderCompletion)

---@alias FormaNetworkRequestCallback fun(result: FormaNetworkRequestCompletion)

---@alias FormaPlayerPossessCallback fun(result: FormaPlayerPossessCompletion)

---@alias FormaCharacterSelectCallback fun(result: FormaCharacterSelectCompletion)

---@alias FormaCharacterRespawnCallback fun(result: FormaCharacterRespawnCompletion)

---@alias FormaCharacterCreateCallback fun(result: FormaCharacterCreateCompletion)

---@alias FormaCharacterListCallback fun(result: FormaCharacterListCompletion)

---@alias FormaCharacterSaveCallback fun(result: FormaCharacterSaveCompletion)

---@alias FormaAppearanceApplyCallback fun(result: FormaAppearanceApplyCompletion)

---@alias FormaAnimationPlayCallback fun(result: FormaAnimationPlayCompletion)

---@alias FormaAnimationPlayMontageCallback fun(result: FormaAnimationPlayMontageCompletion)

---@alias FormaAnimationPlayOnCallback fun(result: FormaAnimationPlayOnCompletion)

---@alias FormaConnectionsIsAllowedCallback fun(result: FormaConnectionsIsAllowedCompletion)

---@alias FormaConnectionsRequestCallback fun(result: FormaConnectionsRequestCompletion)

---@alias FormaTravelTransferCallback fun(result: FormaTravelTransferCompletion)

---@alias FormaTravelResolveCallback fun(result: FormaTravelResolveCompletion)

---@alias FormaUIConfirmCallback fun(result: FormaUIConfirmCompletion)

---@alias FormaUISelectCallback fun(result: FormaUISelectCompletion)

---@alias FormaWebUIRequestCallback fun(result: FormaWebUIRequestCompletion)

---@alias FormaWorldTransitionCallback fun(result: FormaWorldTransitionCompletion)

---@alias FormaInteractionsSynchronizeCallback fun(result: FormaInteractionsSynchronizeCompletion)

---@alias FormaNavigationRequestPathCallback fun(result: FormaNavigationRequestPathCompletion)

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
---@field value FormaPayload
---@field revision integer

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

---@class FormaDamageAppliedEvent
---@field entity FormaEntityId
---@field hit FormaDamageInfo

---@class FormaHealthDiedEvent
---@field entity FormaEntityId
---@field source? FormaEntityId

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

---@class FormaUiReadyEvent
---@field view string

---@class FormaTravelFailedEvent
---@field player FormaPlayerId
---@field code string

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

---@class FormaDamageApplyDecision
---@field action FormaHookAction
---@field patch? FormaDamageApplyPatch

---@class FormaDamageApplyPatch
---@field amount? number

---@class FormaHealthChangeInput
---@field player FormaPlayerId
---@field value number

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
---@field camera FormaCameraHandle

---@class FormaCameraChangeDecision
---@field action FormaHookAction
---@field patch? FormaCameraChangePatch

---@class FormaCameraChangePatch
---@field durationMs? integer

---@class FormaHookDecision
---@field action FormaHookAction
---@field patch? FormaCharacterSpawnPatch|FormaCharacterRespawnPatch|FormaDamageApplyPatch|FormaHealthChangePatch|FormaVehicleEnterPatch|FormaEntityCreatePatch|FormaWeaponEquipPatch|FormaMovementChangePatch|FormaCameraChangePatch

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

---@class FormaReplicationGetAuthorityResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaAuthorityInfo

---@class FormaStateSubscribeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaInstancesCreateResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaInstanceHandle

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

---Queue one non-yielding invocation on the next scheduler turn. Retire before calling and suppress on release.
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
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, missing_key, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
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

---@class FormaNSStorage
Forma.Storage = {}

---Read a committed record and revision asynchronously. Missing keys have implicit revision zero.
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
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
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
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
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

---@class FormaNSWeapons
Forma.Weapons = {}

---Check loadout entitlement and replace the active weapon with its authored ammo state.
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
---Failures — blocked, budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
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
---Failures — blocked, budget_exceeded, cancelled, conflict, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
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
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param pose FormaTransform World transform in metres and degrees
---@param profile FormaAgentProfile profile
---@return FormaAISpawnResult
function Forma.AI.Spawn(asset, pose, profile) end

---Schedule one exclusive native follow, patrol, pursue or interaction order. Cancellation returns the agent to its previous behaviour.
---Proposal · proposed · native pending · ai · 0.8.0 · standalone, server · authority · ai.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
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
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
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
---Failures — blocked, budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, timeout, unavailable, unsupported_environment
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

---List at most 32 saved profiles for the authenticated owner in ID order, excluding previews.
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
---Failures — blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param patch FormaLookPatch patch
---@param done FormaAppearanceApplyCallback One completion on the owning game thread unless the state stops
---@return FormaAppearanceApplyResult
function Forma.Appearance.Apply(player, patch, done) end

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
---Failures — budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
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
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param slot string Exact named slot exposed by the asset
---@param layer integer layer
---@param item FormaAssetId item
---@return FormaResult
function Forma.Clothing.SetLayer(player, slot, layer, item) end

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
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, invalid_handle, permission_denied, quota_exceeded, resource_stopping, streamed_out, unavailable, unsupported_environment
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
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param entity FormaEntityHandle entity
---@param amount number amount
---@return FormaResult
function Forma.Health.Recover(entity, amount) end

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

---Dispose an owned bar, preview or web surface and release its focus and listeners. Requires ui.create for explicit disposal.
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
---Failures — blocked, budget_exceeded, cancelled, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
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
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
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
---Failures — blocked, budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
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
---Failures — budget_exceeded, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param asset FormaAssetId asset
---@param pose FormaTransform World transform in metres and degrees
---@param key string key
---@return FormaEntitiesCreatePersistentResult
function Forma.Entities.CreatePersistent(asset, pose, key) end

---@class FormaNSInteractions
Forma.Interactions = {}

---Offer a named action within a positive radius in metres. Reserve compatible smart slots before begin.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, conflict, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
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
---Failures — blocked, budget_exceeded, cancelled, conflict, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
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

---@class FormaNSZones
Forma.Zones = {}

---Track pawn origins in the inclusive box. Emit true on first inclusion and false on departure.
---Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register
---Runtime floors — standalone 0.4.0, server 0.7.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param bounds FormaBounds Inclusive axis-aligned limits in world metres
---@param callback FormaZoneCallback Non-yielding handler retained by this resource
---@return FormaZonesRegisterResult
function Forma.Zones.Register(bounds, callback) end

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
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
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
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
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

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

---@alias FormaResourceState "discovered"|"validating"|"ready"|"starting"|"running"|"stopping"|"stopped"|"disabled"|"failed"

---@alias FormaArgumentType "string"|"integer"|"float"|"boolean"|"enum"|"vector3"|"text"

---@alias FormaResultCode "already_committed"|"blocked"|"budget_exceeded"|"callback_error"|"cancelled"|"conflict"|"dependency_failed"|"disconnected"|"duplicate_command"|"duplicate_registration"|"error"|"incompatible"|"invalid_arguments"|"invalid_handle"|"invalid_payload"|"missing_export"|"missing_key"|"missing_resource"|"not_found"|"not_owned"|"permission_denied"|"provider_stopped"|"quota_exceeded"|"recursion_limit"|"resource_stopping"|"streamed_out"|"timeout"|"type_mismatch"|"unavailable"|"unknown_command"|"unsupported_environment"|"invalid_name"|"invalid_definition"|"reserved"|"not_shared"|"unknown_parent"|"limit_reached"|"not_owner"|"not_registered"|"invalid_result"|"ok"

---@alias FormaEnvironment "shared"|"client"|"server"

---@alias FormaMode "standalone"|"listen"|"dedicated"|"remote"

---@alias FormaMovementMode "walk"|"swim"|"fly"|"locked"

---@alias FormaPhase "begin"|"complete"|"cancel"

---@alias FormaScope "resource"|"player"|"character"|"experience"|"server"|"network"

---@alias FormaSeatState "available"|"reserved"|"occupied"

---@alias FormaAdmission "approved"|"queued"|"denied"

---@alias FormaInputPhase "pressed"|"released"|"axis"

---@alias FormaRole "standalone"|"client"|"server"

---@alias FormaFieldKind "string"|"integer"|"number"|"boolean"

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

---@alias FormaAssetsLoadCallback fun(result: FormaAssetsLoadCompletion)

---@alias FormaExportsRequestCallback fun(result: FormaExportsRequestCompletion)

---@alias FormaStorageReadCallback fun(result: FormaStorageReadCompletion)

---@alias FormaStorageWriteCallback fun(result: FormaStorageWriteCompletion)

---@alias FormaStorageTransactionCallback fun(result: FormaStorageTransactionCompletion)

---@alias FormaStorageMigrateCallback fun(result: FormaStorageMigrateCompletion)

---@alias FormaDatabaseExecuteCallback fun(result: FormaDatabaseExecuteCompletion)

---@alias FormaFilesReadCallback fun(result: FormaFilesReadCompletion)

---@alias FormaFilesWriteCallback fun(result: FormaFilesWriteCompletion)

---@alias FormaHTTPRequestCallback fun(result: FormaHTTPRequestCompletion)

---@alias FormaAIMoveCallback fun(result: FormaAIMoveCompletion)

---@alias FormaNetworkRequestCallback fun(result: FormaNetworkRequestCompletion)

---@alias FormaCharacterSelectCallback fun(result: FormaCharacterSelectCompletion)

---@alias FormaCharacterRespawnCallback fun(result: FormaCharacterRespawnCompletion)

---@alias FormaAnimationPlayCallback fun(result: FormaAnimationPlayCompletion)

---@alias FormaAnimationPlayMontageCallback fun(result: FormaAnimationPlayMontageCompletion)

---@alias FormaConnectionsIsAllowedCallback fun(result: FormaConnectionsIsAllowedCompletion)

---@alias FormaConnectionsRequestCallback fun(result: FormaConnectionsRequestCompletion)

---@alias FormaTravelTransferCallback fun(result: FormaTravelTransferCompletion)

---@alias FormaUIConfirmCallback fun(result: FormaUIConfirmCompletion)

---@alias FormaUISelectCallback fun(result: FormaUISelectCompletion)

---@alias FormaWebUIRequestCallback fun(result: FormaWebUIRequestCompletion)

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

---@class FormaMapInfo
---@field id FormaMapId
---@field title string
---@field tags string[]
---@field revision string

---@class FormaInteractionContext
---@field player FormaPlayerId
---@field phase FormaPhase
---@field target FormaEntityId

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

---@class FormaLocalizationGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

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

---@class FormaDamageOnHitResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaAIMoveCompletion
---@field success boolean
---@field code FormaResultCode|string
---@field message string

---@class FormaAIMoveResult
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

---@class FormaTexturesComposeResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaTextureHandle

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

---@class FormaAppearanceGetSchemaResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaBodySchema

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

---@class FormaMovementModifyResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaSubscriptionHandle

---@class FormaHealthGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? number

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
---Failures — blocked, budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
---@param vehicle FormaEntityHandle vehicle
---@param seat integer One-based seat index, with 1 reserved for the driver
---@param player FormaPlayerId Participant in the current instance
---@return FormaResult
function Forma.Vehicles.Enter(vehicle, seat, player) end

---Release the occupied seat only after locating a clear adjacent exit point.
---Proposal · proposed · native pending · vehicles · 0.8.0 · standalone, server · authority · vehicles.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — blocked, budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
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

---@class FormaNSWeapons
Forma.Weapons = {}

---Check loadout entitlement and replace the active weapon with its authored ammo state.
---Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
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

---@class FormaNSDamage
Forma.Damage = {}

---Observe validated damage amounts and native source attribution before gameplay health policy.
---Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.read
---Runtime floors — standalone 0.8.0, server 0.8.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param callback FormaDamageCallback Non-yielding handler retained by this resource
---@return FormaDamageOnHitResult
function Forma.Damage.OnHit(callback) end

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
---Failures — budget_exceeded, cancelled, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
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
---Failures — blocked, budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
---@param player FormaPlayerId Participant in the current instance
---@param spawn string spawn
---@param done FormaCharacterRespawnCallback One completion on the owning game thread unless the state stops
---@return FormaCharacterRespawnResult
function Forma.Character.Respawn(player, spawn, done) end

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

---Require authoritative entitlement and compatibility. Replace one slot and replicate the resulting outfit.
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

---@class FormaNSMovement
Forma.Movement = {}

---Set the authoritative movement constraint. Locked suppresses locomotion until changed or released.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · movement.control
---Runtime floors — standalone 0.3.0, server 0.7.0
---Failures — blocked, budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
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
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param player FormaPlayerHandle Participant in the current instance
---@param points number points
---@return FormaResult
function Forma.Health.Set(player, points) end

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

---Allocate an inactive view with horizontal field of view strictly between 1 and 179 degrees.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param pose FormaTransform World transform in metres and degrees
---@param fov number Horizontal viewing angle in degrees, strictly between 1 and 179
---@return FormaCameraCreateResult
function Forma.Camera.Create(pose, fov) end

---Push the view above the gameplay camera and interpolate from the current pose over the duration.
---Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control
---Runtime floors — standalone 0.3.0, client 0.3.0
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param camera FormaCameraHandle View returned by Camera.Create
---@param durationMs integer Duration in integer milliseconds
---@return FormaResult
function Forma.Camera.Blend(camera, durationMs) end

---Release the owned view and reveal the most recent surviving view when active.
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
---Failures — blocked, budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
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
---Failures — budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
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
---Failures — budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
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

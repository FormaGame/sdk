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

**FormaResourceState** `"discovered"|"validating"|"ready"|"starting"|"running"|"stopping"|"stopped"|"disabled"|"failed"`

**FormaArgumentType** `"string"|"integer"|"float"|"boolean"|"enum"|"vector3"|"text"`

**FormaResultCode** `"already_committed"|"blocked"|"budget_exceeded"|"callback_error"|"cancelled"|"conflict"|"dependency_failed"|"disconnected"|"duplicate_command"|"duplicate_registration"|"error"|"incompatible"|"invalid_arguments"|"invalid_handle"|"invalid_payload"|"missing_export"|"missing_key"|"missing_resource"|"not_found"|"not_owned"|"permission_denied"|"provider_stopped"|"quota_exceeded"|"recursion_limit"|"resource_stopping"|"streamed_out"|"timeout"|"type_mismatch"|"unavailable"|"unknown_command"|"unsupported_environment"|"invalid_name"|"invalid_definition"|"reserved"|"not_shared"|"unknown_parent"|"limit_reached"|"not_owner"|"not_registered"|"invalid_result"|"ok"`

**FormaEnvironment** `"shared"|"client"|"server"`

**FormaMode** `"standalone"|"listen"|"dedicated"|"remote"`

**FormaMovementMode** `"walk"|"swim"|"fly"|"locked"`

**FormaPhase** `"begin"|"complete"|"cancel"`

**FormaScope** `"resource"|"player"|"character"|"experience"|"server"|"network"`

**FormaSeatState** `"available"|"reserved"|"occupied"`

**FormaAdmission** `"approved"|"queued"|"denied"`

**FormaInputPhase** `"pressed"|"released"|"axis"`

**FormaRole** `"standalone"|"client"|"server"`

**FormaFieldKind** `"string"|"integer"|"number"|"boolean"`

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

**FormaAssetsLoadCallback** `fun(result: FormaAssetsLoadCompletion)`

**FormaExportsRequestCallback** `fun(result: FormaExportsRequestCompletion)`

**FormaStorageReadCallback** `fun(result: FormaStorageReadCompletion)`

**FormaStorageWriteCallback** `fun(result: FormaStorageWriteCompletion)`

**FormaStorageTransactionCallback** `fun(result: FormaStorageTransactionCompletion)`

**FormaStorageMigrateCallback** `fun(result: FormaStorageMigrateCompletion)`

**FormaDatabaseExecuteCallback** `fun(result: FormaDatabaseExecuteCompletion)`

**FormaFilesReadCallback** `fun(result: FormaFilesReadCompletion)`

**FormaFilesWriteCallback** `fun(result: FormaFilesWriteCompletion)`

**FormaHTTPRequestCallback** `fun(result: FormaHTTPRequestCompletion)`

**FormaAIMoveCallback** `fun(result: FormaAIMoveCompletion)`

**FormaNetworkRequestCallback** `fun(result: FormaNetworkRequestCompletion)`

**FormaCharacterSelectCallback** `fun(result: FormaCharacterSelectCompletion)`

**FormaCharacterRespawnCallback** `fun(result: FormaCharacterRespawnCompletion)`

**FormaAnimationPlayCallback** `fun(result: FormaAnimationPlayCompletion)`

**FormaAnimationPlayMontageCallback** `fun(result: FormaAnimationPlayMontageCompletion)`

**FormaConnectionsIsAllowedCallback** `fun(result: FormaConnectionsIsAllowedCompletion)`

**FormaConnectionsRequestCallback** `fun(result: FormaConnectionsRequestCompletion)`

**FormaTravelTransferCallback** `fun(result: FormaTravelTransferCompletion)`

**FormaUIConfirmCallback** `fun(result: FormaUIConfirmCompletion)`

**FormaUISelectCallback** `fun(result: FormaUISelectCompletion)`

**FormaWebUIRequestCallback** `fun(result: FormaWebUIRequestCompletion)`

**FormaNavigationRequestPathCallback** `fun(result: FormaNavigationRequestPathCompletion)`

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

### FormaMapInfo

- `id` → `FormaMapId`
- `title` → `string`
- `tags` → `string[]`
- `revision` → `string`

### FormaInteractionContext

- `player` → `FormaPlayerId`
- `phase` → `FormaPhase`
- `target` → `FormaEntityId`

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

- `value` → `FormaPayload`
- `revision` → `integer`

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

### FormaLocalizationGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `string`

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

### FormaDamageOnHitResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaAIMoveCompletion

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`

### FormaAIMoveResult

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

### FormaTexturesComposeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaTextureHandle`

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

### FormaStateSubscribeResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaInstancesCreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaInstanceHandle`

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

### FormaAppearanceGetSchemaResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaBodySchema`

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

### FormaMovementModifyResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaSubscriptionHandle`

### FormaHealthGetResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `number`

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

### FormaCameraCreateResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `FormaCameraHandle`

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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Assets.Load, Assets.Unload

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
- Related Assets.GetInfo, Assets.Unload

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
- Related Assets.GetInfo, Assets.Load

```lua
Forma.Assets.Unload(pin)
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
- Related none

```lua
Forma.Tasks.Cancel(pending.data)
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

## `Forma.Storage.Read(key, done)`

Proposal · proposed · native pending · core · 0.6.0 · standalone, server · authority · storage.read

Read a committed record and revision asynchronously. Missing keys have implicit revision zero.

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
- Related Files.Write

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
- Related Files.Read

```lua
Forma.Files.Write("notes.txt","ready",function(_) end)
```

## `Forma.Secrets.Get(name)`

Proposal · proposed · native pending · vault · 0.6.0 · server · server · secrets.read

Resolve an operator vault binding to a non-readable endpoint-scoped credential token.

Minimum runtime by role — server 0.7.0

- `name` → `string` name
- Returns `FormaSecretsGetResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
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
- Failures blocked, budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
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
- Failures blocked, budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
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
- Failures blocked, budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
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
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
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

## `Forma.Weapons.Equip(player, weapon)`

Proposal · proposed · native pending · weapons · 0.8.0 · standalone, server · authority · weapons.control

Check loadout entitlement and replace the active weapon with its authored ammo state.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `player` → `FormaPlayerId` Participant in the current instance
- `weapon` → `FormaAssetId` weapon
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Fire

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
- Failures blocked, budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Weapons.Equip

```lua
Forma.Weapons.Fire(id,forward)
```

## `Forma.Damage.OnHit(callback)`

Proposal · proposed · native pending · core · 0.8.0 · standalone, server · authority · damage.read

Observe validated damage amounts and native source attribution before gameplay health policy.

Minimum runtime by role — standalone 0.8.0, server 0.8.0

- `callback` → `FormaDamageCallback` Non-yielding handler retained by this resource
- Returns `FormaDamageOnHitResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local hook = Forma.Damage.OnHit(function(hit) Forma.Log.Info(hit.target) end)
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
- Related AI.SetBehaviour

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
- Related AI.Move

```lua
Forma.AI.SetBehaviour(npc,"demo.patrol")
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
- Related none

```lua
Forma.Materials.SetColor(prop,"Tint",{r=1,g=0,b=0,a=1})
```

## `Forma.Textures.Compose(layers)`

Proposal · proposed · native pending · composition · 0.8.0 · standalone, client · presentation · textures.create

Composite one to eight loaded approved equal-size images bottom to top using source-over into a transient texture.

Minimum runtime by role — standalone 0.8.0, client 0.8.0

- `layers` → `FormaAssetId[]` layers
- Returns `FormaTexturesComposeResult`
- Failures budget_exceeded, incompatible, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Release on owner stop. Live previews retain a reference until destroyed.
- Related none

```lua
local design = Forma.Textures.Compose({"demo.base","mybrand.logo"})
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
- Related Attachments.Detach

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
- Related Attachments.Attach

```lua
Forma.Attachments.Detach(hat)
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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Session.OnChange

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
- Related Session.Get

```lua
local hook = Forma.Session.OnChange(function(s) Forma.Log.Info(s.id) end)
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
- Related none

```lua
Forma.Replication.SetVisible(crate,{id})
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
- Related State.Subscribe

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
- Related State.Set

```lua
local hook = Forma.State.Subscribe("round.score",function(k,v) Forma.Log.Info(tostring(v)) end)
```

## `Forma.Instances.Create(map)`

Proposal · proposed · native pending · instances · 0.7.0 · server · server · instances.create

Allocate an isolated simulation of a preloaded map with no initial members.

Minimum runtime by role — server 0.7.0

- `map` → `FormaMapId` map
- Returns `FormaInstancesCreateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, Evacuate participants before owner teardown and invalidate all instance tokens.
- Related Instances.Move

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
- Related Instances.Create

```lua
Forma.Instances.Move(id,arena.data)
```

## `Forma.Player.GetLocal()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · player.read

Resolve the primary local participant after login. The token expires at disconnect.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- Returns `FormaPlayerGetLocalResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner host owns participant, caller owns lookup token, Invalidate on disconnect, instance exit or stop.
- Related Player.GetInfo, Player.RequestTeleport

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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.RequestTeleport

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
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Player.GetLocal, Player.GetInfo

```lua
Forma.Player.RequestTeleport(player, spawn.transform)
```

## `Forma.Players.List()`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · player.read

List connected IDs in join order for this instance. Exclude queued connections.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- Returns `FormaPlayersListResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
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
- Failures budget_exceeded, cancelled, invalid_arguments, invalid_handle, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Character.Get, Character.Respawn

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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Character.Select, Character.Respawn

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
- Failures blocked, budget_exceeded, cancelled, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, timeout, unavailable, unsupported_environment
- Owner calling resource, cancel outstanding task on stop and discard late completion
- Related Character.Select, Character.Get

```lua
Forma.Character.Respawn(id,"spawn.default",function(r) Forma.Log.Info(r.code) end)
```

## `Forma.Appearance.GetSchema(body)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · appearance.read

Return allowed slider names with inclusive min and max plus supported slots for this body.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `body` → `FormaAssetId` body
- Returns `FormaAppearanceGetSchemaResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Appearance.Set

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
- Related Appearance.GetSchema

```lua
Forma.Appearance.Set(player,{height=0.5})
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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Clothing.Equip, Clothing.ValidateDesign, Clothing.ApplyDesign

```lua
local fits = Forma.Clothing.IsCompatible(body,"head","demo.cap")
```

## `Forma.Clothing.Equip(player, slot, wearable)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · clothing.edit

Require authoritative entitlement and compatibility. Replace one slot and replicate the resulting outfit.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `slot` → `string` Exact named slot exposed by the asset
- `wearable` → `FormaAssetId` wearable
- Returns `FormaResult`
- Failures budget_exceeded, incompatible, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, unavailable, unsupported_environment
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
- Related Animation.PlayMontage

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
- Related Animation.Play

```lua
Forma.Animation.PlayMontage(player,clip,options,function(cue) Forma.Log.Info(cue) end,function(r) Forma.Log.Info(r.code) end)
```

## `Forma.Movement.SetMode(player, mode)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, server · authority · movement.control

Set the authoritative movement constraint. Locked suppresses locomotion until changed or released.

Minimum runtime by role — standalone 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- `mode` → `FormaMovementMode` mode
- Returns `FormaResult`
- Failures blocked, budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Movement.Modify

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
- Related Movement.SetMode

```lua
local slow = Forma.Movement.Modify(player,0.5)
```

## `Forma.Health.Get(player)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client, server · local · health.read

Read latest replicated health in points from zero to one hundred.

Minimum runtime by role — standalone 0.3.0, client 0.3.0, server 0.7.0

- `player` → `FormaPlayerHandle` Participant in the current instance
- Returns `FormaHealthGetResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Set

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
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Health.Get

```lua
Forma.Health.Set(player,100)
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
- Related Input.Rebind, Input.PushContext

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
- Related Input.Register, Input.PushContext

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
- Related Input.Register, Input.Rebind

```lua
local menu = Forma.Input.PushContext({"select","back"})
```

## `Forma.Camera.Create(pose, fov)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control

Allocate an inactive view with horizontal field of view strictly between 1 and 179 degrees.

Minimum runtime by role — standalone 0.3.0, client 0.3.0

- `pose` → `FormaTransform` World transform in metres and degrees
- `fov` → `number` Horizontal viewing angle in degrees, strictly between 1 and 179
- Returns `FormaCameraCreateResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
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
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, restore previous presentation or movement state on release or stop
- Related Camera.Create, Camera.Restore, Camera.Follow

```lua
Forma.Camera.Blend(view.data,300)
```

## `Forma.Camera.Restore(camera)`

Proposal · proposed · native pending · core · 0.3.0 · standalone, client · presentation · camera.control

Release the owned view and reveal the most recent surviving view when active.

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

## `Forma.Voice.SetProximity(metres)`

Proposal · proposed · native pending · voice · 0.11.0 · server · server · voice.control

Set an instance distance cap from zero to 100 metres. Zero disables proximity transmission.

Minimum runtime by role — server 0.11.0

- `metres` → `number` metres
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Voice.SetChannel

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
- Related Voice.SetProximity

```lua
Forma.Voice.SetChannel(id,"team.blue")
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
- Related none

```lua
Forma.Travel.Transfer(id,character,token,"airport.arrival",function(r) Forma.Log.Info(r.code) end)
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

Dispose an owned bar, preview or web surface and release its focus and listeners. Requires ui.create for explicit disposal.

Minimum runtime by role — standalone 0.5.0, client 0.5.0

- `view` → `FormaUIHandle` Surface owned by the current state
- Returns `FormaResult`
- Failures budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related UI.Confirm, UI.Select, UI.Progress

```lua
Forma.UI.Destroy(bar.data)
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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local world = Forma.World.GetInfo()
```

## `Forma.Maps.GetInfo(map)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · maps.read

Read title, tags and revision from an installed map catalog entry.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `map` → `FormaMapId` map
- Returns `FormaMapsGetInfoResult`
- Failures budget_exceeded, invalid_arguments, not_found, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Maps.Find, Maps.Check

```lua
local map = Forma.Maps.GetInfo("mycity.airport")
```

## `Forma.Maps.Find(semantic)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · maps.read

Return all matching loaded anchors ordered by stable anchor ID. No matches yields an empty array.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `semantic` → `string` Exact case-sensitive map tag, independent of private engine paths
- Returns `FormaMapsFindResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Maps.GetInfo, Maps.Check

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
- Related Maps.GetInfo, Maps.Find

```lua
local missing = Forma.Maps.Check(map,{{semantic="race.grid",minimum=4,kind="spawn"}})
```

## `Forma.Entities.Create(asset, pose)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · entities.create

Spawn an approved loaded prefab at a clear pose. Assign ownership to the caller and allocate a replicated ID.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `asset` → `FormaAssetId` asset
- `pose` → `FormaTransform` World transform in metres and degrees
- Returns `FormaEntitiesCreateResult`
- Failures blocked, budget_exceeded, incompatible, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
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
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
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
- Failures blocked, budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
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
- Failures budget_exceeded, invalid_arguments, invalid_handle, not_owned, permission_denied, resource_stopping, streamed_out, unavailable, unsupported_environment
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

## `Forma.Interactions.Register(target, action, radius, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · interactions.register

Offer a named action within a positive radius in metres. Reserve compatible smart slots before begin.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `target` → `FormaEntityId` target
- `action` → `string` action
- `radius` → `number` Interaction range in metres, greater than zero and at most ten
- `callback` → `FormaInteractionCallback` Non-yielding handler retained by this resource
- Returns `FormaInteractionsRegisterResult`
- Failures budget_exceeded, conflict, duplicate_registration, invalid_arguments, not_found, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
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
- Failures budget_exceeded, conflict, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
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

## `Forma.Zones.Register(bounds, callback)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · zones.register

Track pawn origins in the inclusive box. Emit true on first inclusion and false on departure.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `bounds` → `FormaBounds` Inclusive axis-aligned limits in world metres
- `callback` → `FormaZoneCallback` Non-yielding handler retained by this resource
- Returns `FormaZonesRegisterResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related none

```lua
local area = Forma.Zones.Register(bounds,function(id,inside) Forma.Log.Info(id..tostring(inside)) end)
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
- Related Physics.Overlap, Physics.ApplyForce

```lua
local hit = Forma.Physics.Raycast(eye,aim)
```

## `Forma.Physics.Overlap(bounds)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, client, server · local · physics.read

Return unique loaded colliders intersecting the box in ID order.

Minimum runtime by role — standalone 0.4.0, client 0.4.0, server 0.7.0

- `bounds` → `FormaBounds` Inclusive axis-aligned limits in world metres
- Returns `FormaPhysicsOverlapResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
- Owner calling resource, release owned registrations and handles on stop, discard snapshots
- Related Physics.Raycast, Physics.ApplyForce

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
- Related Physics.Raycast, Physics.Overlap

```lua
Forma.Physics.ApplyForce(crate,{x=0,y=0,z=50})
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
- Related none

```lua
Forma.Environment.Set(12,"clear")
```

## `Forma.Spawns.Find(semantic)`

Proposal · proposed · native pending · core · 0.4.0 · standalone, server · authority · spawns.read

Filter matching loaded spawn anchors to unoccupied pawn volumes in ID order. Recheck on placement.

Minimum runtime by role — standalone 0.4.0, server 0.7.0

- `semantic` → `string` Exact case-sensitive map tag, independent of private engine paths
- Returns `FormaSpawnsFindResult`
- Failures budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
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
- Related none

```lua
local route = Forma.Navigation.RequestPath(a,b,function(r) if r.success then Forma.Log.Info("Route ready") end end)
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

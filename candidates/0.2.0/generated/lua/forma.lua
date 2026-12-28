---@meta
-- Candidate only. Never execute.

---@alias FormaValue string|number|boolean|FormaVector3

---@alias FormaPlayerId string

---@alias FormaResourceId string

---@alias FormaPayload string|boolean|number|table

---@alias FormaResourceState "discovered"|"validating"|"ready"|"starting"|"running"|"stopping"|"stopped"|"disabled"|"failed"

---@alias FormaArgumentType "string"|"integer"|"float"|"boolean"|"enum"|"vector3"|"text"

---@alias FormaResultCode "ok"|"already_committed"|"budget_exceeded"|"callback_error"|"dependency_failed"|"duplicate_command"|"duplicate_registration"|"error"|"invalid_arguments"|"invalid_handle"|"invalid_payload"|"missing_export"|"missing_key"|"missing_resource"|"permission_denied"|"provider_stopped"|"quota_exceeded"|"recursion_limit"|"resource_stopping"|"type_mismatch"|"unavailable"|"unknown_command"|"unsupported_environment"|"invalid_name"|"invalid_definition"|"reserved"|"not_shared"|"unknown_parent"|"limit_reached"|"not_owner"|"not_registered"|"invalid_result"

---@alias FormaEnvironment "shared"|"client"

---@alias FormaMode "standalone"

---@alias FormaRole "standalone"

---@alias FormaCommandCallback fun(ctx: FormaCommandContext): FormaResult

---@alias FormaLifecycleCallback fun()

---@alias FormaEventCallback fun(payload: FormaPayload)

---@alias FormaExportCallback fun(consumer: FormaResourceId, payload: FormaPayload): FormaResult

---@alias FormaTimerCallback fun(timer: FormaTimerHandle)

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

---@class FormaRuntimeInfo
---@field version string
---@field mode FormaMode
---@field features table<string,string>
---@field role FormaRole

---@class FormaEventReport
---@field delivered integer
---@field failed integer

---@class FormaResourcesGetDependenciesResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? FormaResourceId[]

---@class FormaCommandsSuggestResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string[]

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

---@class FormaExportsHasResult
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

---@class FormaLocalizationGetResult
---@field success boolean
---@field code FormaResultCode|string
---@field message string
---@field data? string

---@class FormaSubscriptionHandle

---@class FormaTimerHandle

---@class FormaTaskHandle

---@class Forma
Forma = {}

---@class FormaNSLog
Forma.Log = {}

---Append UTF-8 plain text tagged with the owning package and info severity. Ignore formatting tokens.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · log
---Runtime floors — standalone 0.2.0
---@param message string Plain text without secrets
function Forma.Log.Info(message) end

---Append plain text at warning severity without changing resource state. Never interpolate the message.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · log
---Runtime floors — standalone 0.2.0
---@param message string Plain text without secrets
function Forma.Log.Warn(message) end

---Record SCRIPT_REPORTED without aborting startup for a permitted message.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · log
---Runtime floors — standalone 0.2.0
---@param message string Plain text without secrets
function Forma.Log.Error(message) end

---Write an info record with copied object fields. Host adds resource ID and timestamp outside user fields.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · log
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param message string message
---@param fields table<string,FormaPayload> String-keyed portable fields without credentials
---@return FormaResult
function Forma.Log.Write(message, fields) end

---@class FormaNSCommands
Forma.Commands = {}

---Validate the entire command tree before publishing a unique lowercase root. Roll back the whole tree on an invalid leaf.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · commands
---Runtime floors — standalone 0.2.0
---Failures — duplicate_command, invalid_arguments, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, invalid_name, invalid_definition, reserved, not_shared, unknown_parent, limit_reached
---@param name string Command name without a slash
---@param definition FormaCommandDefinition Leaf handler or subcommand tree
---@return FormaResult
function Forma.Commands.Register(name, definition) end

---Remove a caller-owned root and its subcommands. A running handler finishes. Foreign roots return not_owner. Strict grant denial returns permission_denied.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · commands
---Runtime floors — standalone 0.2.0
---Failures — unknown_command, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, not_owner, not_registered, invalid_arguments
---@param name string Command name without a slash
---@return FormaResult
function Forma.Commands.Unregister(name) end

---Resolve the complete path, bind positional or named arguments and check actor permissions. Invoke the leaf under its owner and return one validated result. Exceptions become error.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · commands
---Runtime floors — standalone 0.2.0
---Failures — unknown_command, invalid_arguments, error, permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, recursion_limit, invalid_result
---@overload fun(name: string, arguments: table<string,FormaValue>): FormaResult
---@param name string Space-separated command path
---@param arguments? FormaValue[] Positional arguments in declaration order (default [])
---@return FormaResult
function Forma.Commands.Execute(name, arguments) end

---Return at most twenty authorized matching paths in byte order without invoking handlers.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · commands
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param prefix string prefix
---@return FormaCommandsSuggestResult
function Forma.Commands.Suggest(prefix) end

---@class FormaNSResources
Forma.Resources = {}

---Copy package identity and current loading category. Shared applies during shared file loading. Later standalone callbacks report client.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources
---Runtime floors — standalone 0.2.0
---@return FormaResourceInfo
function Forma.Resources.GetCurrent() end

---Read the last committed state by exact ID in this role. Unknown IDs yield nil without loading anything.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources
---Runtime floors — standalone 0.2.0
---@param id string Dotted package ID
---@return FormaResourceState|nil
function Forma.Resources.GetState(id) end

---Return true only in running state. Absent, starting and stopping resources yield false.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources
---Runtime floors — standalone 0.2.0
---@param id string Dotted package ID
---@return boolean
function Forma.Resources.IsRunning(id) end

---Run in registration order during starting after scripts succeed. Publish commands and exports only when all callbacks succeed.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources
---Runtime floors — standalone 0.2.0
---Failures — permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, limit_reached
---@param callback FormaLifecycleCallback Resource-local notification
---@return FormaResult
function Forma.Resources.OnStart(callback) end

---Accept until stopping. Invoke once in reverse order if startup reached running. Cleanup continues after errors.
---Candidate · stable · native pending · core · 0.1.0 · standalone · local · resources
---Runtime floors — standalone 0.2.0
---Failures — permission_denied, unavailable, resource_stopping, budget_exceeded, unsupported_environment, quota_exceeded, limit_reached
---@param callback FormaLifecycleCallback Resource-local notification
---@return FormaResult
function Forma.Resources.OnStop(callback) end

---List direct locked IDs in byte order including graph-only bundles.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · resources
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaResourcesGetDependenciesResult
function Forma.Resources.GetDependencies() end

---@class FormaNSEvents
Forma.Events = {}

---Listen in registration order. Each notification receives a fresh copy of the emitted value.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · events.subscribe
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param event string Exact dotted name in this resource state
---@param callback FormaEventCallback Non-yielding handler retained by this resource
---@return FormaEventsOnResult
function Forma.Events.On(event, callback) end

---Consume the listener before first invocation. A nested emit cannot invoke it again.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · events.subscribe
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param event string Exact dotted name in this resource state
---@param callback FormaEventCallback Non-yielding handler retained by this resource
---@return FormaEventsOnceResult
function Forma.Events.Once(event, callback) end

---Remove an owned event listener immediately. Skip its remaining snapshot entries.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · events.subscribe
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param subscription FormaSubscriptionHandle Live subscription issued to this state
---@return FormaResult
function Forma.Events.Off(subscription) end

---Dispatch synchronously within this resource and role. Count successful and failed listeners separately.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · events.emit
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param event string Exact dotted name in this resource state
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaEventsEmitResult
function Forma.Events.Emit(event, payload) end

---@class FormaNSExports
Forma.Exports = {}

---Publish a synchronous handler to declared dependents. Native code supplies the consumer ID.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · exports.register
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, duplicate_registration, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@param callback FormaExportCallback Non-yielding handler retained by this resource
---@return FormaResult
function Forma.Exports.Register(name, callback) end

---Withdraw this provider's name before the next lookup. Active calls may finish.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · exports.register
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, missing_export, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@return FormaResult
function Forma.Exports.Unregister(name) end

---Resolve a running direct dependency and relay its validated result by value. Preserve provider failure codes.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · exports.call
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, callback_error, dependency_failed, invalid_arguments, invalid_payload, missing_export, missing_resource, permission_denied, provider_stopped, recursion_limit, resource_stopping, unavailable, unsupported_environment
---@param provider FormaResourceId Exact package ID of a direct resolved dependency
---@param name string name
---@param payload FormaPayload Portable value copied across the boundary before dispatch
---@return FormaResult
function Forma.Exports.Call(provider, name, payload) end

---Return false for missing, invisible or stopped providers. Recheck at call time.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · exports.call
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param provider FormaResourceId Exact package ID of a direct resolved dependency
---@param name string name
---@return FormaExportsHasResult
function Forma.Exports.Has(provider, name) end

---@class FormaNSTimers
Forma.Timers = {}

---Schedule one callback on the first eligible tick. Retire the handle before invocation.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · timers
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param delayMs integer Integer delay from 1 through 86400000 ms
---@param callback FormaTimerCallback Non-yielding handler retained by this resource
---@return FormaTimersSetTimeoutResult
function Forma.Timers.SetTimeout(delayMs, callback) end

---Repeat on fixed deadlines. Coalesce missed periods into one invocation.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · timers
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, quota_exceeded, resource_stopping, unavailable, unsupported_environment
---@param intervalMs integer Integer period from 10 through 86400000 ms
---@param callback FormaTimerCallback Non-yielding handler retained by this resource
---@return FormaTimersSetIntervalResult
function Forma.Timers.SetInterval(intervalMs, callback) end

---Invalidate a live owned timer and suppress later firings. Allow the current frame to finish.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · timers
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param timer FormaTimerHandle Timer token from the owning scheduler
---@return FormaResult
function Forma.Timers.Clear(timer) end

---Report whether this state can still receive a firing. Expired or foreign timer tokens return false.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · timers
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param timer FormaTimerHandle Timer token from the owning scheduler
---@return FormaTimersIsActiveResult
function Forma.Timers.IsActive(timer) end

---@class FormaNSConfig
Forma.Config = {}

---Read a dotted path from the immutable startup snapshot. Copy the fallback only when absent and visible.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · config.read
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, missing_key, permission_denied, resource_stopping, type_mismatch, unavailable, unsupported_environment
---@param key string key
---@param fallback? FormaPayload Portable value to copy when the visible key is absent (default nil)
---@return FormaConfigGetResult
function Forma.Config.Get(key, fallback) end

---Test visible snapshot membership. A stored false still counts as present.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · config.read
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@return FormaConfigHasResult
function Forma.Config.Has(key) end

---@class FormaNSPermissions
Forma.Permissions = {}

---Evaluate gameplay permission for the current actor or an authorized subject. Deny unknown grants and missing providers.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · permissions.check
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param permission string Exact gameplay permission, without wildcard expansion
---@param player? FormaPlayerId Participant in the current instance (default nil)
---@return FormaPermissionsHasResult
function Forma.Permissions.Has(permission, player) end

---@class FormaNSRuntime
Forma.Runtime = {}

---Return host mode, effective role, runtime version and installed feature versions. Shared scripts inherit the executing role.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · runtime.read
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@return FormaRuntimeGetInfoResult
function Forma.Runtime.GetInfo() end

---Check the effective grant in this state. Unknown names return false.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · runtime.read
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param name string name
---@return FormaRuntimeHasCapabilityResult
function Forma.Runtime.HasCapability(name) end

---@class FormaNSTasks
Forma.Tasks = {}

---Request cancellation before commit. Complete accepted cancellation once with cancelled. Only the test adapter supplies pending tasks in this candidate.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · tasks
---Runtime floors — standalone 0.2.0
---Failures — already_committed, budget_exceeded, invalid_arguments, invalid_handle, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param task FormaTaskHandle Outstanding operation owned by the caller
---@return FormaResult
function Forma.Tasks.Cancel(task) end

---@class FormaNSLocalization
Forma.Localization = {}

---Look up a resource string in active locale then English. Return plain text without interpolation.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · localization.read
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, missing_key, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param key string key
---@return FormaLocalizationGetResult
function Forma.Localization.Get(key) end

---@class FormaNSDebug
Forma.Debug = {}

---Append a copied value to the development trace ring. Disabled on production hosts.
---Candidate · proposed · native pending · core · 0.2.0 · standalone · local · debug.trace
---Runtime floors — standalone 0.2.0
---Failures — budget_exceeded, invalid_arguments, invalid_payload, permission_denied, resource_stopping, unavailable, unsupported_environment
---@param label string label
---@param value FormaPayload value
---@return FormaResult
function Forma.Debug.Trace(label, value) end

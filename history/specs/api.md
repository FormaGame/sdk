# Forma Lua API 0.1.0

Lua 5.4 · shared and client

**FormaCommandCallback** `fun(ctx: FormaCommandContext): FormaResult`

**FormaLifecycleCallback** `fun()`

**FormaValue** `string|number|boolean|FormaVector3`

**FormaResourceState** `"discovered"|"validating"|"ready"|"starting"|"running"|"stopping"|"stopped"|"disabled"|"failed"`

**FormaArgumentType** `"string"|"integer"|"float"|"boolean"|"enum"|"vector3"|"text"`

**FormaResultCode** `"ok"|"error"|"invalid_arguments"|"unknown_command"|"permission_denied"|"unavailable"|"duplicate_command"`

**FormaEnvironment** `"shared"|"client"`

## FormaVector3

- `x` → `number`
- `y` → `number`
- `z` → `number`

## FormaResourceInfo

- `id` → `string`
- `name` → `string`
- `version` → `string`
- `environment` → `FormaEnvironment`

## FormaResult

- `success` → `boolean`
- `code` → `FormaResultCode|string`
- `message` → `string`
- `data?` → `table`

## FormaCommandContext

- `command` → `string`
- `resource` → `string`
- `args` → `table<string, FormaValue>`
- `source` → `string`

## FormaArgument

- `name` → `string`
- `type` → `FormaArgumentType`
- `optional?` → `boolean`
- `default?` → `FormaValue`
- `choices?` → `string[]`

## FormaCommandDefinition

- `description` → `string`
- `arguments?` → `FormaArgument[]`
- `execute?` → `FormaCommandCallback`
- `subcommands?` → `table<string, FormaCommandDefinition>`

## `Forma.Log.Info(message)`

Write a resource-scoped info message.

- `message` (`string`) Plain text without secrets
- Returns `nil`
- Capability group `log`

## `Forma.Log.Warn(message)`

Write a resource-scoped warn message.

- `message` (`string`) Plain text without secrets
- Returns `nil`
- Capability group `log`

## `Forma.Log.Error(message)`

Write a resource-scoped error message.

- `message` (`string`) Plain text without secrets
- Returns `nil`
- Capability group `log`

## `Forma.Commands.Register(name, definition)`

Register a command owned by this resource.

- `name` (`string`) Command name without a slash
- `definition` (`FormaCommandDefinition`) Leaf handler or subcommand tree
- Returns `FormaResult`
- Capability group `commands`

## `Forma.Commands.Unregister(name)`

Remove an owned command.

- `name` (`string`) Command name without a slash
- Returns `FormaResult`
- Capability group `commands`

## `Forma.Commands.Execute(name, arguments)`

Invoke a command through normal validation and permissions.

- `name` (`string`) Space-separated command path
- `arguments?` (`FormaValue[]`) Positional arguments in declaration order
- Returns `FormaResult`
- Capability group `commands`

## `Forma.Resources.GetCurrent()`

Read current resource metadata.

- Returns `FormaResourceInfo`
- Capability group `resources`

## `Forma.Resources.GetState(id)`

Read lifecycle state or nil for an unknown ID.

- `id` (`string`) Dotted package ID
- Returns `FormaResourceState|nil`
- Capability group `resources`

## `Forma.Resources.IsRunning(id)`

Test whether the resource is running.

- `id` (`string`) Dotted package ID
- Returns `boolean`
- Capability group `resources`

## `Forma.Resources.OnStart(callback)`

Register a start callback.

- `callback` (`FormaLifecycleCallback`) Resource-local notification
- Returns `FormaResult`
- Capability group `resources`

## `Forma.Resources.OnStop(callback)`

Register a stop callback.

- `callback` (`FormaLifecycleCallback`) Resource-local notification
- Returns `FormaResult`
- Capability group `resources`

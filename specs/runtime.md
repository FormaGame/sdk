# Runtime agreement 0.1.0

The [API reference](api.md) defines every signature. A field or argument ending in `?` is optional. The target is Lua 5.4. This is a binding specification for Windows implementation. The [native addendum](native-compatibility.md) records implemented behaviour separately from this historical contract.

## Resources

Load dependencies first. Execute each resource's shared scripts in declaration order, then its client scripts in declaration order. Never run server scripts in the client. GetCurrent returns the owning package ID, human name, SemVer and current script environment. GetState returns nil for missing IDs and IsRunning returns false unless the state is running. Transition from discovered through validating, ready and starting to running. Notify OnStart once initialization succeeds. Notify OnStop during stopping before teardown and stopped. Disabled is reserved. The reviewed host can leave an ineligible resource ready with diagnostics. Failed indicates validation or initialization failed. Callbacks take no arguments, are scoped to the resource and expire with its commands at teardown. Discard partial registrations after failed initialization.

## Commands and errors

Register and Unregister return one FormaResult, as do Execute and lifecycle registration. Inspect success before continuing. The bridge maps native success to ok. Failures carry a readable message and a code such as duplicate_command, unknown_command, invalid_arguments, permission_denied, unavailable or error. Additional native codes may be returned. Data is optional. Bad Lua argument types are programming errors and may raise Lua errors. Catch handler exceptions at the native boundary and return error. Ignore log results. The native calls return zero values, which adjust to nil on assignment. They never format messages as code.

Register a lowercase root without a slash. A definition needs a handler or a nonempty subcommands map keyed by command word. Leaf handlers return FormaResult. Execute takes a space-separated command path and optional positional values, defaulting to an empty list. Resolve the path before binding ordered arguments to ctx.args by name. Required arguments precede optional ones. An omitted optional argument takes its declared default or nil. Enums select a string from choices, text consumes remaining input, integer and float are numbers, boolean is true or false, vector3 has numeric x, y, z. ctx.command is the resolved path, ctx.resource is the owning package ID and ctx.source is the caller category. The native registry must enforce permissions and recursion limits on script calls too.

## Trust and permissions

Capability groups log, commands and resources describe potential API access. The optional package.capabilities list expresses requested capabilities only. Resource permissions are runtime grants to a package. Player permissions authorize an actor and are evaluated separately. Environment limits which bindings exist. Publisher trust identifies a signing authority and integrity checks verify bytes. Neither implies permission. The reviewed Development host grants the three groups implicitly after eligibility and rejects unknown declarations. No gameplay permissions are defined.

The native agent must confirm the single-result mapping, callback timing, argument and subcommand shapes, error translation, effective grants and runtime version negotiation before declaring conformance. SDK version and package.runtime are independent. The latter is a SemVer requirement on the runtime. The CLI validates its syntax and the reviewed host checks the range if supplied.

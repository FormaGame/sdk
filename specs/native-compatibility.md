# Native 0.1 addendum

[Inventory](../compatibility/native-inventory.json) records source-level observations. [Review scope](../proposals/v1/compatibility/review.md). The runtime is 0.1.0 with embedded Lua 5.4.9 per native docs. No automation or packaged run was witnessed. The original signatures and checksum remain frozen.

| Finding | Decision and migration |
|---|---|
|Logging accepts string, number, boolean or explicit nil. C returns **zero values**, which adjusts to nil in assignments. Error records SCRIPT_REPORTED without stopping.|Legacy extension and return-arity discrepancy. Keep native arity for existing calls. Use strings and ignore returns. Do not use these calls as final variadic arguments.|
|Command aliases, category, permission, argument description, required, min/max and named Execute arguments|Adopt as additive candidate metadata. Use exact owner-prefixed permissions. Keep optional canonical. Opposed required and optional must agree. Defaults imply optional. Reject required defaults, unknown fields, nonnumeric bounds and non-enum choices.|
|Command definitions allow omitted description and default string type, nested space paths and child tables. Execute accepts vector triples as well as records.|Document omissions. Prefer descriptions, explicit type and named vector fields for portability. Omit arguments for an empty list. Never mix names and positions. Text comes last.|
|Empty or nil command result succeeds. A table needs boolean success, optional code of up to 64 lowercase letters, digits or underscores, optional message and table data.|Deliberate compatibility. Always return explicit results in new code. Keep custom codes. Export handlers require one complete result.|
|Native registration errors invalid_name, invalid_definition, reserved, not_shared, unknown_parent, limit_reached. Execute may yield invalid_result. Removal may yield not_owner or not_registered.|Preserve these codes alongside SDK codes. Treat every failure as actionable. Remove roots by original path. LuaBindings says aliases work but Unregister indexes held references by registration spelling. Test alias removal on Windows before promising it.|
|Only resource commands and allowed built-ins (version and resources) are reachable from scripts. Developer commands and mutating engine commands are restricted.|Keep private. Suggestions must apply Script authorization even if native completion normally uses another source.|
|OnStart sees starting. Held commands become visible after successful callbacks. OnStop can register until stopping, runs LIFO only after successful startup. Shared loading ends before callbacks.|Preserve native ordering in candidate. Prefer registering both handlers during file load. GetCurrent reports client in callbacks. Query effective role via Runtime.GetInfo. No additional authority.|
|Unknown or invalid resource ID gives nil or false. Denied activation may remain ready with diagnostics. disabled is unused. Metadata-only packages can still acquire a VM.|Document native behaviour. Strict profile uses disabled for policy exclusion and avoids allocating scriptless states. No arbitrary administration.|
|Implicit baseline groups, unknown declarations rejected, missing runtime unconstrained, present range checked. Local path and local:packages only under development trust. Shipping refuses external resources.|Keep trust gate. Strict policy is an additional check. Explicit ^0.1 cannot run on 0.2. Upgrade declarations and retest before changing range.|
|Legacy command value reader allows functions in definition mode, uses different depth and size limits.|Keep private to command definitions. Build a separate bounded portable copy mode. Never use command refs as transport.|

## Binding matrix

7a5fc317c2a84a0759554735b81bb2d35dbcf104 · source reviewed and automation present, execution unknown

### Log

**Forma.Log.Info** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:406 FFormaLuaResource::LogFrom

string, number, boolean or nil → zero values. missing or unsupported raises, Error records SCRIPT_REPORTED. Cleanup — resource log retention only. Tests — Forma.Lua.Errors, Forma.Lua.Compatibility.

**Forma.Log.Warn** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:406 FFormaLuaResource::LogFrom

string, number, boolean or nil → zero values. missing or unsupported raises, Error records SCRIPT_REPORTED. Cleanup — resource log retention only. Tests — Forma.Lua.Errors, Forma.Lua.Compatibility.

**Forma.Log.Error** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:406 FFormaLuaResource::LogFrom

string, number, boolean or nil → zero values. missing or unsupported raises, Error records SCRIPT_REPORTED. Cleanup — resource log retention only. Tests — Forma.Lua.Errors, Forma.Lua.Compatibility.

### Commands

**Forma.Commands.Register** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:526 FFormaLuaResource::Register

root or path, definition with aliases/category/permission and bounded arguments → FormaResult. invalid_definition, invalid_name, reserved, duplicate_command, limit_reached, not_shared, unknown_parent. Cleanup — release held tree on removal or stop. Tests — Forma.Lua.Commands, Forma.Lua.Compatibility.

**Forma.Commands.Unregister** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:554 FFormaLuaResource::Unregister

original registered path → FormaResult. not_owner, not_registered, unknown_command. Cleanup — release held ref, active frame pinned. Tests — Forma.Lua.Commands, Forma.Lua.Compatibility.

**Forma.Commands.Execute** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:575 FFormaLuaResource::Execute

path and optional list or named map, no mixing → FormaResult. invalid_arguments, invalid_result, permission_denied, unknown_command, unavailable, error or handler code. Cleanup — release copied arguments after call. Tests — Forma.Lua.Commands, Forma.Lua.Compatibility.

### Resources

**Forma.Resources.GetCurrent** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:682 FFormaLuaResource::GetCurrent

no input → FormaResourceInfo. shared only while loading shared file. Cleanup — detached copy. Tests — Forma.Lua.Resources, Forma.Lua.Compatibility.

**Forma.Resources.GetState** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:691 FFormaLuaResource::GetState

package ID → state or nil. invalid or absent gives nil. Cleanup — snapshot. Tests — Forma.Lua.Resources, Forma.Lua.Compatibility.

**Forma.Resources.IsRunning** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:691 FFormaLuaResource::GetState

package ID → boolean. invalid or absent gives false. Cleanup — snapshot. Tests — Forma.Lua.Resources, Forma.Lua.Compatibility.

**Forma.Resources.OnStart** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:705 FFormaLuaResource::AddHandler

function during loading → FormaResult. bad callback raises, unavailable, limit_reached. Cleanup — FIFO during starting, discard on failure. Tests — Forma.Lua.Lifecycle, Forma.Lua.Compatibility.

**Forma.Resources.OnStop** · Source/Forma/Private/Lua/FormaLuaRuntime.cpp:705 FFormaLuaResource::AddHandler

function before stopping → FormaResult. bad callback raises, unavailable, limit_reached. Cleanup — LIFO while stopping, release at close. Tests — Forma.Lua.Lifecycle, Forma.Lua.Compatibility.

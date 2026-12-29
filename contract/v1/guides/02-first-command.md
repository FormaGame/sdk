# First Command

Register typed commands with `Forma.Commands.Register`, argument bounds, permission checks, and autocomplete suggestions via `Forma.Commands.Suggest`.

## Reference Implementation

See the complete validated resource example: [02-commands.lua](../examples/02-commands.lua)

## Minimal Pattern

```lua
Forma.Commands.Register("ping", {description="Ping", arguments={}, handler=function() return {success=true,code="ok",message="pong"} end})
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

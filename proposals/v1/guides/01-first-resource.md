# First Resource

Create a schema-1 `package.toml`, declare capabilities, hook `Forma.Resources.OnStart` and `Forma.Resources.OnStop`, and verify clean teardown.

## Reference Implementation

See the complete validated resource example: [hello](../examples/hello/client/main.lua)

## Minimal Pattern

```lua
Forma.Resources.OnStart(function() Forma.Log.Info("Ready") end)
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

# First Cross-Resource Framework

Publish versioned sync/async exports with `Forma.Exports.RegisterVersioned` and `RegisterAsync`, declare direct dependencies in `package.toml`, and handle provider reloads safely.

## Reference Implementation

See the complete validated resource example: [05-exports.lua](../examples/05-exports.lua)

## Minimal Pattern

```lua
Forma.Exports.RegisterVersioned("quote", "1.0.0", onQuote)
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

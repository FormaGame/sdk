# First Entity

Spawn authoritative, batched, async, or persistent entities, inspect bounds/sockets, attach children, and tune closed render properties.

## Reference Implementation

See the complete validated resource example: [11-spawn.lua](../examples/11-spawn.lua)

## Minimal Pattern

```lua
Forma.Entities.Create("demo.crate", pose)
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

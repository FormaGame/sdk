# First Persistent System

Use revision-checked `Forma.Storage.Write`, atomic `Storage.Transaction`, `CompareAndSwap`, and server-only parameterized `Database.Query` without leaking credentials.

## Reference Implementation

See the complete validated resource example: [banking](../examples/banking/server/main.lua)

## Minimal Pattern

```lua
Forma.Storage.Transaction(writes, onDone)
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

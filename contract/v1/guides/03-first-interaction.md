# First Interaction

Bind Smart Object and model/tag interactions without C++ using `Forma.Interactions.RegisterByModel`, `RegisterProfile`, `Reserve`, and `Synchronize`.

## Reference Implementation

See the complete validated resource example: [furniture](../examples/furniture/client/main.lua)

## Minimal Pattern

```lua
Forma.Interactions.RegisterByModel("forma.prop.bench", {label="Sit",holdMs=0,radius=2.5,slots=2,defaultAction=true}, onInteract)
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

# First Vehicle

Spawn vehicles across 11 classes, tune granular handling properties with `Forma.VehicleHandling.SetProperty`, customize visuals, and reset safely.

## Reference Implementation

See the complete validated resource example: [vehicle-tuning](../examples/vehicle-tuning/client/main.lua)

## Minimal Pattern

```lua
Forma.VehicleHandling.SetProperty(veh, "suspensionStiffness", 48000)
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

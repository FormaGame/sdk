# First Replacement Provider

Replace Forma's default HUD, camera, movement, input, combat, damage, weather, minimap, or voice systems cleanly using `Forma.Features.Register` and `platform/selection.json`.

## Reference Implementation

See the complete validated resource example: [minimal-replacement](../examples/minimal-replacement/client/main.lua)

## Minimal Pattern

```lua
Forma.Features.Register("hud", {interfaceVersion="1.0.0"}, onHudActive)
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

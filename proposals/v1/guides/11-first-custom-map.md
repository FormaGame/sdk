# First Custom Map

Verify map semantic anchors with `Forma.Maps.Check`, stream regions with `Forma.Streaming.PreloadArea`, toggle data layers, and transition safely via `Forma.World.Transition`.

## Reference Implementation

See the complete validated resource example: [airport](../examples/airport/server/main.lua)

## Minimal Pattern

```lua
Forma.Maps.Find("airport.arrival")
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

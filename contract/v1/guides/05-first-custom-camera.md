# First Custom Camera

Create first/third-person, top-down, isometric, orbit, drone, or security render-target cameras with `Forma.Camera.Create`, `SetMode`, `Configure`, and `Restore`.

## Reference Implementation

See the complete validated resource example: [top-down](../examples/top-down/client/main.lua)

## Minimal Pattern

```lua
Forma.Camera.SetMode(cam, "topDown")
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

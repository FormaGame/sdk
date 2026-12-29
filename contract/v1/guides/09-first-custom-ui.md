# First Custom UI & WebUI

Build native layouts with `Forma.UI.Create` or locally bundled HTML/CSS/TypeScript WebUI apps with `Forma.WebUI.Create`, typed `window.forma` RPC, and world surfaces.

## Reference Implementation

See the complete validated resource example: [phone-webui](../examples/phone-webui/client/main.lua)

## Minimal Pattern

```lua
Forma.WebUI.Create("ui/phone.html")
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

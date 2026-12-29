# First Custom Character

Discover cooked MetaHuman or non-human archetype channels with `Forma.Appearance.GetChannels`, apply `SetFeature`, dress outfits, and spawn characters.

## Reference Implementation

See the complete validated resource example: [character-creator](../examples/character-creator/client/main.lua)

## Minimal Pattern

```lua
Forma.Appearance.GetChannels("forma.body.default")
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

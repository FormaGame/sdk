# First Multiplayer Resource

Split `client` and `server` scripts, validate schemas with `Forma.Network.On`, replicate scoped state via `Forma.State.SetScoped`, and never trust client-claimed identity.

## Reference Implementation

See the complete validated resource example: [store](../examples/store/server/main.lua)

## Minimal Pattern

```lua
Forma.Network.On("shop.buy", {fields={sku="string"}}, onBuy)
```

## Checklist

1. Declare only the exact capabilities needed in `package.toml` under `[package].capabilities`.
2. Match script directories (`client/` vs `server/`) to the allowed execution roles in [reference.md](../generated/reference.md).
3. Always release owned handles, subscriptions, hooks, UI views, and overrides inside `Forma.Resources.OnStop`.
4. Test both positive and negative error codes (`invalid_arguments`, `permission_denied`, `invalid_handle`, `unsupported_environment`).

For a two-player echo, use [the SDK profile](../../../fixtures/server/two-player/server.toml). The operator must authorize exact topics in network.json. Follow the [server rules](../server/README.md).

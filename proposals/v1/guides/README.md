# Forma SDK Developer Guides (Proposal 1.0.0)

Thirteen step-by-step guides grounded strictly in declared proposal contracts and validated reference experiences.

- [First Resource](01-first-resource.md) — Create a schema-1 `package.toml`, declare capabilities, hook `Forma.Resources.OnStart` and `Forma.Resources.OnStop`, and verify clean teardown.
- [First Command](02-first-command.md) — Register typed commands with `Forma.Commands.Register`, argument bounds, permission checks, and autocomplete suggestions via `Forma.Commands.Suggest`.
- [First Interaction](03-first-interaction.md) — Bind Smart Object and model/tag interactions without C++ using `Forma.Interactions.RegisterByModel`, `RegisterProfile`, `Reserve`, and `Synchronize`.
- [First Entity](04-first-entity.md) — Spawn authoritative, batched, async, or persistent entities, inspect bounds/sockets, attach children, and tune closed render properties.
- [First Custom Camera](05-first-custom-camera.md) — Create first/third-person, top-down, isometric, orbit, drone, or security render-target cameras with `Forma.Camera.Create`, `SetMode`, `Configure`, and `Restore`.
- [First Custom Character](06-first-custom-character.md) — Discover cooked MetaHuman or non-human archetype channels with `Forma.Appearance.GetChannels`, apply `SetFeature`, dress outfits, and spawn characters.
- [First Vehicle](07-first-vehicle.md) — Spawn vehicles across 11 classes, tune granular handling properties with `Forma.VehicleHandling.SetProperty`, customize visuals, and reset safely.
- [First Multiplayer Resource](08-first-multiplayer-resource.md) — Split `client` and `server` scripts, validate schemas with `Forma.Network.On`, replicate scoped state via `Forma.State.SetScoped`, and never trust client-claimed identity.
- [First Custom UI & WebUI](09-first-custom-ui.md) — Build native layouts with `Forma.UI.Create` or locally bundled HTML/CSS/TypeScript WebUI apps with `Forma.WebUI.Create`, typed `window.forma` RPC, and world surfaces.
- [First Persistent System](10-first-persistent-system.md) — Use revision-checked `Forma.Storage.Write`, atomic `Storage.Transaction`, `CompareAndSwap`, and server-only parameterized `Database.Query` without leaking credentials.
- [First Custom Map](11-first-custom-map.md) — Verify map semantic anchors with `Forma.Maps.Check`, stream regions with `Forma.Streaming.PreloadArea`, toggle data layers, and transition safely via `Forma.World.Transition`.
- [First Replacement Provider](12-first-replacement-provider.md) — Replace Forma's default HUD, camera, movement, input, combat, damage, weather, minimap, or voice systems cleanly using `Forma.Features.Register` and `platform/selection.json`.
- [First Cross-Resource Framework](13-first-cross-resource-framework.md) — Publish versioned sync/async exports with `Forma.Exports.RegisterVersioned` and `RegisterAsync`, declare direct dependencies in `package.toml`, and handle provider reloads safely.

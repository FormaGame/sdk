# HUD handover on the 07 client

Use this resource in a disposable local experience. Install and validate it with the matching CLI. In the trusted operator directory select the exact package version in selection.json and grant the three requested capabilities after review.

```json
{"slots":{"hud":{"provider":"demo.hud-provider","version":"1.0.0"}},"replacements":{}}
```

The acquisition log and disappearance of the task and help line show activation. Stop or deselect it to restore native presentation. Trust dialogs, developer indicators and menus remain native. Test the handler alone with `lua5.4 tests/hud.lua`. The separate demo.minimal-replacement example under contract/v1/examples requires working HUD, MapUI, camera, combat, damage and weather providers. It is a full UI integration reference.

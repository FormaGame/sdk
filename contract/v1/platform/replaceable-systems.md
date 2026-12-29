# Replaceable Gameplay Systems Matrix (Section 38)

Machine-readable source: [replaceable-systems.json](replaceable-systems.json)

Every one of the 36 core gameplay systems has been evaluated individually to select the lightest safe replacement mechanism—using native replacement slots (`Features.Register`) only where engine lifecycle, high-frequency simulation, viewport presentation, or privacy boundaries require it, and keeping pure gameplay frameworks (economy, inventory, chat, map UI, character creation UI) strictly in optional Lua packages.

## Replacement Lifecycle Rules (All Mechanisms)

1. **Registration:** Declared at startup (`Features.Register`, `Hooks.Before/Replace`, `Exports.RegisterVersioned`, or `*.RegisterProfile`).
2. **Selection:** Operator experience sidecar (`platform/selection.json`) selects at most one provider per native slot and at most one `Hooks.Replace` planner per replaceable hook target; duplicate unconfigured conflicts fail deterministically with `duplicate_registration` or `conflict`.
3. **Activation / Deactivation:** Providers receive `callback(active, epoch)` and must remain inert until `active == true`; deactivation executes before any replacement or fallback activates.
4. **Version Compatibility & Dependencies:** Exact interface major version (`1.0.0`) and direct package dependency checks run before activation.
5. **Failure, Fallback & Cleanup:** If a selected provider throws, returns failure, or stops, the runtime revokes its owned handles/overrides in reverse order and deterministically falls back to the slot's documented `native` default (never elevating privileges).

## Complete 36-System Decision Table

| # | Gameplay System | Selected Mechanism | Target Contract | Justification |
|---|---|---|---|---|
| 1 | Map | Native replacement slot | `forma.slots.map` | World startup map & anchor preflight must run natively before resource scripts initialize. |
| 2 | Character creation | Lua export interface | `forma.character` (`Character.Create`, `Appearance.SetFeature`) | Creation UI/workflow is gameplay logic over native Character/Appearance primitives. |
| 3 | Character selection | Native replacement slot | `forma.slots.selection` | Replaces default join-time character chooser before first spawn. |
| 4 | Character appearance | Interception hook | `forma.hooks.appearance.apply` | Intercepts, validates, or modifies appearance commits without a dedicated engine slot. |
| 5 | Player controller | Native replacement slot | `forma.slots.controller` | Selects native UE5 controller & pawn archetype (humanoid, animal, drone, vehicle, isometric). |
| 6 | Player representation | Native provider interface | `Character.RegisterArchetype`, `Player.Possess` | Cooked non-human/custom pawn meshes and possession epochs register via typed provider definitions. |
| 7 | Movement | Native replacement slot | `forma.slots.movement` | High-frequency client prediction and server reconciliation require a native movement slot. |
| 8 | Locomotion | Configuration override | `Movement.ApplyProfile`, `Animation.SetLocomotionOverride` | Speeds, jump curves, and locomotion anim sets override cleanly per pawn via typed profiles. |
| 9 | Animation | Configuration override | `Animation.SetPose`, `IK.SetPoseLayer` | Procedural posing, IK, and additive anim overrides layer cleanly on the native anim graph. |
| 10 | Input | Native replacement slot | `forma.slots.input` | Replaces default gameplay input contexts while natively preserving OS and safety bindings. |
| 11 | Camera | Native replacement slot | `forma.slots.camera` | Replaces default follow camera with top-down, isometric, FPS, vehicle, or custom scripted cameras. |
| 12 | HUD | Native replacement slot | `forma.slots.hud` | Replaces default viewport HUD completely or hides individual elements via `HUD.SetElementVisible`. |
| 13 | Chat | Optional gameplay package | `forma.core` + `WebUI` + `Network.On` | Chat is messaging + UI; no native engine replacement slot is warranted. |
| 14 | Notifications | Lua export interface | `forma.core` + `UI`/`WebUI` | Custom toast/banner presentation is driven cleanly in Lua/WebUI via exports. |
| 15 | Interactions | Native replacement slot | `forma.slots.interaction` | Replaces default world focus prompt UI and Smart Object targeting presentation. |
| 16 | Health | Interception hook | `forma.hooks.health.change`, `forma.hooks.health.incapacitate` | Intercepts and replaces health mutations and incapacitation transitions directly. |
| 17 | Damage | Native replacement slot | `forma.slots.damage`, `forma.hooks.damage.apply` | Completely replaces hit resolution and damage rules (e.g. non-lethal tag or tactical armor). |
| 18 | Death | Event subscription | `forma.events.health.died`, `forma.hooks.health.incapacitate` | Death consequences are gameplay policy reacting to authoritative transitions. |
| 19 | Respawn | Native replacement slot | `forma.slots.respawn`, `forma.hooks.character.respawn` | Replaces default respawn pipeline and spawn location resolution. |
| 20 | Combat | Native replacement slot | `forma.slots.combat`, `forma.hooks.weapon.fire` | Replaces default combat targeting/firing flow for arena, horror, or non-combat genres. |
| 21 | Equipment | Interception hook | `forma.hooks.weapon.equip`, `forma.hooks.clothing.equip` | Enforces custom slot, weight, or class restrictions before equipping. |
| 22 | Vehicle controller | Native provider interface | `Vehicles.RegisterDefinition`, `Player.Possess` | Per-class simulation (ground, marine, aircraft, rotorcraft, rail) binds through typed vehicle profiles. |
| 23 | Vehicle handling | Interception hook | `forma.hooks.vehicle.handling`, `VehicleHandling.SetProperty` | Tunes, clamps, or replaces handling envelopes per vehicle without a global engine slot. |
| 24 | Vehicle damage | Interception hook | `forma.hooks.vehicle.repair`, `forma.events.vehicle.damaged` | Custom breakdown, tire puncture, or arcade invulnerability rules intercept damage/repair. |
| 25 | NPC behaviour | Interception hook | `forma.hooks.ai.order`, `AI.RegisterProfile` | Lua directs task sequences and behaviour profiles while keeping pathing/crowd avoidance native. |
| 26 | Population | Configuration override | `AI.SetPopulation`, `Instances.Configure` | Traffic and pedestrian density rules configure per world or instance directly. |
| 27 | Weather | Native replacement slot | `forma.slots.weather`, `forma.hooks.weather.change` | Replaces default dynamic weather controller with custom climate cycles or horror storms. |
| 28 | Time | Interception hook | `forma.hooks.environment.calendar`, `Time.SetScale` | Time progression, freeze, and calendar rules are controlled via hooks and `Environment.SetCalendar`. |
| 29 | Map interface | Optional gameplay package | `WebUI`/`UI` + `MapUI` + `Maps.GetNamedLocations` | Full-screen map UI is cleanly built in WebUI/UI over `MapUI` and `Maps` data. |
| 30 | Minimap | Native replacement slot | `forma.slots.minimap`, `MapUI.ConfigureMinimap` | Replaces or suppresses the native viewport minimap renderer. |
| 31 | Inventory | Optional gameplay package | `forma.inventory` (`Storage` + `Exports`) | Inventory grids, weights, and crafting are pure Lua domain logic over atomic `Storage`. |
| 32 | Economy | Optional gameplay package | `forma.economy` + `forma.banking` (`Storage.Transaction`) | Currencies, ledgers, taxes, and shops belong strictly in optional Lua packages. |
| 33 | Persistence | Native provider interface | `Storage` + `Database` provider interfaces | Server operators plug SQL/KV engines behind stable `Storage` and `Database` SDK contracts. |
| 34 | Voice routing | Native replacement slot | `forma.slots.voice`, `Voice.CreateChannel` | Replaces default proximity routing with radio/call/team topologies while preserving OS mic privacy. |
| 35 | Travel | Interception hook | `forma.hooks.travel.request` + `forma.airport` | Ticketing and customs checks intercept `Travel.Transfer` while keeping single-writer leases native. |
| 36 | Spawn selection | Interception hook | `forma.hooks.character.spawn`, `forma.hooks.character.respawn`, `Player.SetSpawn` | Spawn selection is cleanly controlled by Lua hooks and semantic map anchors. |

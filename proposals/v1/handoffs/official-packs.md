# Official Packs Work Order & Framework Interfaces (Section 41)

Machine-readable interface specification for all 22 optional `forma.*` packages: [official-packs-interfaces.json](official-packs-interfaces.json).

> **Architectural boundary:** None of the 22 official gameplay frameworks below is a mandatory native dependency. Every package runs strictly as an optional sandboxed Lua resource using public SDK primitives, declared direct dependencies, and versioned exports (`Forma.Exports.RegisterVersioned`). Ordinary authorized creators can replace or reimplement any package. Never edit `FormaGame/packs` from this SDK repository.

## Baseline & Candidate Work Order

Keep existing `hello`, `example-commands`, `example-dependencies`, and `forma.examples` playground frozen as regression inputs. Create separate opt-in 0.2 packages for event ordering, quote provider and consumer, countdown, and permission denial. Declare direct dependencies and role-specific scripts. Use only requested grants listed by reference. Supply operator config separately. Build offline and frozen from relative sources and compare CLI and Windows results.

## 22 Interoperable Optional `forma.*` Framework Contracts

| Package | Core Responsibilities | Public Exports (`^1.0.0`) | Dependencies | Required Native Primitives |
|---|---|---|---|---|
| `forma.core` | Session registry, notifications, chat, shared helpers | `GetPlayerRecord`, `Notify`, `SendChat`, `RegisterCommandGroup` | — | `Player`, `Players`, `Network`, `Events`, `Exports`, `Notifications`, `Commands` |
| `forma.character` | Character creation/selection UI & spawn choice (`forma.slots.selection`) | `GetActiveCharacter`, `ListCharacters`, `CreateCharacter`, `SelectCharacter` | `forma.core` | `Character`, `Appearance`, `Previews`, `Storage`, `Features` |
| `forma.inventory` | Slot/weight items, containers, drops, atomic transfers | `AddItem`, `RemoveItem`, `TransferItem`, `GetInventory`, `RegisterItem` | `forma.core` | `Storage`, `Exports`, `Entities`, `Interactions`, `UI` |
| `forma.economy` | Multi-currency wallets, shops, taxes, price catalogs | `GetBalance`, `Debit`, `Credit`, `QuotePrice` | `forma.core` | `Storage`, `Exports`, `Network`, `Server.Audit` |
| `forma.banking` | Bank accounts, atomic CAS transfers, ATMs, statements | `GetAccount`, `Transfer`, `Deposit`, `Withdraw`, `GetStatements` | `forma.core`, `forma.economy` | `Storage`, `Interactions`, `UI`, `WebUI`, `Server.Audit` |
| `forma.jobs` | Roles, duty clock-in/out, grades, payroll | `GetJob`, `SetJob`, `SetOnDuty`, `ListOnDuty` | `forma.core` | `Storage`, `Permissions`, `Interactions`, `State` |
| `forma.businesses` | Player storefronts, stock, pricing, employee pay | `GetBusiness`, `PurchaseStock`, `SetPrice`, `PayEmployees` | `forma.core`, `forma.banking`, `forma.inventory` | `Storage`, `Interactions`, `Zones`, `WebUI` |
| `forma.police` | Detain/escort/search, citations, warrants | `Detain`, `Release`, `IssueCitation`, `CheckWarrant` | `forma.core`, `forma.jobs` | `Player`, `Controls`, `Interactions`, `Vehicles`, `Voice`, `Server.Audit` |
| `forma.ems` | Triage, stabilization, revival (`health.incapacitate` / `character.respawn`) | `TreatPatient`, `RevivePlayer`, `AdmitHospital` | `forma.core`, `forma.jobs` | `Health`, `StatusEffects`, `Hooks`, `Interactions`, `Character.Respawn` |
| `forma.housing` | Deeds, keys, private apartment instances, furniture placement | `GetProperty`, `GrantKey`, `EnterProperty`, `PlaceFurniture` | `forma.core`, `forma.banking` | `Instances`, `Interiors`, `Entities`, `Storage`, `Interactions` |
| `forma.vehicles` | Persistent ownership, keys, fuel, trunk binding | `RegisterOwnedVehicle`, `SpawnOwnedVehicle`, `HasKeys`, `GetFuel` | `forma.core` | `Vehicles`, `VehicleHandling`, `State`, `Storage`, `Entities` |
| `forma.garages` | Storage, retrieval, impound lots, repair billing | `StoreVehicle`, `RetrieveVehicle`, `ImpoundVehicle` | `forma.core`, `forma.vehicles` | `Vehicles`, `Maps.Find`, `Zones`, `Storage` |
| `forma.dealerships` | Showroom previews, test drives, title sales | `ListShowroom`, `StartTestDrive`, `PurchaseVehicle` | `forma.core`, `forma.economy`, `forma.vehicles` | `Vehicles`, `Previews`, `Instances`, `Storage` |
| `forma.clothing` | Wardrobe stores, custom design studio, mannequins | `OpenStore`, `SaveCustomDesign`, `PurchaseOutfit` | `forma.core`, `forma.economy` | `Clothing`, `Previews`, `Textures`, `Storage`, `UI` |
| `forma.phone` | Smartphone WebUI shell, SMS, calls, app registry | `RegisterApp`, `SendMessage`, `StartCall`, `PushNotification` | `forma.core` | `WebUI`, `Voice`, `Network`, `Input`, `Storage` |
| `forma.dispatch` | 911 calls, unit tracking, map blips, radio dispatch | `CreateCall`, `AssignUnit`, `CloseCall`, `GetActiveCalls` | `forma.core`, `forma.jobs` | `Network`, `MapUI`, `Voice`, `State`, `WebUI` |
| `forma.crafting` | Recipes, workstations, progress bars, atomic conversion | `RegisterRecipe`, `StartCraft`, `ListRecipes` | `forma.core`, `forma.inventory` | `Interactions`, `Timers`, `UI.Progress`, `Storage` |
| `forma.farming` | Crop plots, weather/sun growth, harvesting | `PlantCrop`, `WaterPlot`, `HarvestPlot` | `forma.core`, `forma.inventory` | `Entities`, `Zones`, `Environment`, `Weather`, `Interactions` |
| `forma.fishing` | Water zones, cast/reel minigame, seeded loot tables | `StartFishing`, `RegisterFishSpecies` | `forma.core`, `forma.inventory` | `Zones`, `Physics`, `Animation`, `Input`, `Math.SeededRandom` |
| `forma.racing` | Track registration, checkpoints, monotonic laps, leaderboards | `CreateTrack`, `StartRace`, `GetLeaderboard` | `forma.core` | `Zones`, `Time`, `Vehicles`, `MapUI`, `Storage` |
| `forma.airport` | Ticketing kiosks, destination UI, boarding gates | `ListFlights`, `BookTicket`, `BoardFlight` | `forma.core`, `forma.economy` | `Travel`, `Connections`, `Interactions`, `Maps.Find`, `UI` |
| `forma.administration` | Staff panel, role checks, kick/ban UI, audit viewer | `OpenAdminPanel`, `KickPlayer`, `BanPlayer`, `InspectAudit` | `forma.core` | `Server`, `Connections`, `Permissions`, `Resources`, `Debug`, `WebUI` |

## Packs Packaging & CI Checklist

Place each resource under `resources/<slug>`, named `forma.<slug>` after namespace approval. Give each package an independent SemVer and explicit runtime range. Pin direct edges in a script-free bundle. Distribute only the client projection to peers and exclude editor metadata, secrets, and host policy. Verify deterministic full/split archive checksums and offline/frozen installs using [candidate manifests](../../../candidates/0.2.0/examples/shop/package.toml).

## Version 1 wire contract

The JSON file defines each export's exact input fields, success value type, package permission and event data. Use the provider package version for compatibility. Depend directly on a compatible provider and check readiness before invoking the case-sensitive name. Implement these exports through `Exports.RegisterAsync` and `Exports.Request`. The versioned synchronous example is for separate in-memory lookups only. No cross-role implicit forwarding is allowed.

Each request is a closed record with `actor` (player ID), `requestId` (1–64 ASCII alphanumerics or hyphens), `revision` (nonnegative integer, zero on create or lookup) and `input` matching the selected export. Run on standalone or server. The receiving resource checks the engine-supplied consumer ID against an explicit allowlist, verifies the trusted actor context and checks the package permission before touching data. Never derive authorization from the supplied actor alone. Package permissions are policy names, separate from native grants.

Return a standard FormaResult. Success data is a closed record with `value` of the declared output type and `revision` of the committed or observed aggregate. A successful ack is true. A rejected request returns no data. Invalid shape, missing permission, absent object, stale revision and unavailable dependency use invalid_arguments, permission_denied, not_found, conflict and unavailable respectively. Use timeout for a missing response. Check the receipt before retrying. Serialize mutations per affected aggregate, commit both sides of a transfer together with its receipt and dispatch events only after commit. A repeated consumer, actor and request ID returns the saved result for identical input and conflicts for differing input. Never retry with a new ID after ambiguous delivery.

IDs are opaque UTF-8 strings of 1–128 bytes. Free text is 1–512 bytes. Monetary integers are minor units of one currency, amounts and counts are positive, revisions and stock nonnegative. Bound integer magnitudes to 2^53−1, normalized fractions to [0,1], list lengths to 64 and total encoded size to the stricter runtime payload limit. Times are milliseconds, expiry and departure use Unix UTC. Start pagination at the empty cursor and use the last returned stable ID as the next exclusive cursor in ascending order. Each event carries requestId, revision and value of the declared event type. Deliver only to authorized consumers. Reject stale revisions and resnapshot after gaps. Provider replacement drains requests, releases subscriptions and restores the last compatible provider before accepting new traffic.

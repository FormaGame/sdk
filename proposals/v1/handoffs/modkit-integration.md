# Catalog and Forma Mod Kit Engineering Handoff (Section 39)

## 1. Public Asset Kinds (All 21 Supported Categories)

The Mod Kit must export signed, versioned, integrity-bound catalogs (`catalog major = 1`) for all 21 `FormaAssetKind` categories declared in `proposals/v1/schemas/types.json`:

- **World & Geometry:** `map`, `interior`, `building`, `prop`, `staticMesh`, `skeletalMesh`, `navigation`, `interaction`
- **Characters & Clothing:** `characterRig`, `clothing`, `animation`
- **Vehicles & Combat:** `vehicle`, `vehiclePart`, `weapon`
- **Materials, VFX & Media:** `material`, `texture`, `audio`, `video`, `particle`, `font`, `uiBundle`

## 2. Boundary: Ordinary SDK vs. Unreal-Based Cooking

- **Ordinary SDK (No Unreal Editor / Cooker required):**
  - Lua gameplay scripts, JSON/TOML configuration, local HTML/CSS/JS/TS WebUI bundles (`uiBundle`), pure Lua math/frameworks, interaction definitions referencing existing catalog assets (`Interactions.RegisterByModel`, `RegisterByTag`), vehicle handling/visual presets referencing existing cooked catalogs, operator-approved 2D logo/decal PNGs validated against UV template masks.
- **Requires Forma Mod Kit (Unreal Engine Cooking & Packaging):**
  - Custom `map` (World Partition cells, Data Layers, Sublevels, semantic anchors, navmesh, ZoneGraph lanes), `interior`, `building`, `prop`, `staticMesh`, `skeletalMesh`, `characterRig` (including MetaHuman assemblies & authored morph target channel ranges), `clothing` (garment meshes, UV decal masks, body compatibility tables), `vehicle` & `vehiclePart` (Chaos Vehicle physics assets, wheel setups, body kit sockets, handling safety envelopes), `animation` (retargeted clips, montages, sections, cues), `weapon`, `material` (parameter allowlists), `particle` (Niagara systems), cooked `audio`/`video`/`font`.
- **Hard Security Boundary:** Ordinary asset packages MUST NEVER contain executable native code (`.dll`, `.so`, `.dylib`, Blueprint native binaries, or arbitrary UClass reflection payloads). The runtime rejects unsigned or unverified packages at mount time.

## 3. Catalog Metadata, Compatibility, Refcounting & Budgets

Export per role (`client`/`server`/`standalone`) and target platform (`Win64`, `MacArm64`):
- Owner package ID & SemVer, unique public `FormaAssetId` (dotted publisher grammar e.g. `forma.basic.tshirt`, `mycity.airport`, `myvehicles.sedan`), `FormaAssetKind`, `cookAbi`, compatible runtime range, SHA-256 content digest, transitive `dependencies`, optional cosmetic-only `fallback`, uncompressed & resident `sizeBytes`, platform, and private mount locator (resolved exclusively by C++).
- **Discovery & Lifecycle APIs:** `Assets.Register`, `Assets.GetInfo`, `Assets.List`, `Assets.CheckCompatibility`, `Assets.Load`, `Assets.Preload`, `Assets.GetProgress`, `Assets.Unload`, `Assets.GetBudget`.
- **Refcounting & Streaming:** Share physical bytes by digest with distinct per-owner pins; release GPU/RAM residency only after last owner pin, dependent asset, and renderer fence complete. Enforce host memory budget (`Assets.GetBudget`) before decoding.
- **Fallback Rules:** Permit neutral cosmetic fallback (`incompatible` / missing optional cosmetic) ONLY when declared as a compatible asset of identical `FormaAssetKind`. Never silently substitute collision, gameplay geometry, navmesh, or interaction anchors.

## 4. Map Interfaces, Anchors & Smart Object Exports

Export `mapId`, `title`, `revision`, `tags`, `bounds`, `roads`, `dataLayers`, `sublevels`, `interiors`, and `anchors`. Each anchor has a map-unique dotted ID, repeatable semantic name (`airport.departure`, `airport.boarding`, `airport.arrival`, `hospital.entrance`, `banking.atm`, `clothing.preview`, `housing.interior`, `racing.start`, `racing.checkpoint`, `racing.finish`, `spawn.default`), world transform, optional live entity binding, spawn clearance, and Smart Object action slots (approach, entry, occupancy, animation, exit transforms).

```json
{"version":1,"map":"city.track","requirements":[
  {"semantic":"racing.start","kind":"spawn","minimum":1},
  {"semantic":"racing.checkpoint","kind":"anchor","minimum":2},
  {"semantic":"racing.finish","kind":"anchor","minimum":1}]}
```

Before world start or `World.Transition`, evaluate requirements via `Maps.Check` against the complete verified catalog without requiring all World Partition cells to be resident.

## 5. MetaHuman, Clothing & Vehicle Catalog Requirements

- **MetaHumans & Character Rigs:** Export explicit `FormaAppearanceChannel` descriptors (exact min/max morph ranges, cooked groom/hair/skin/eye asset IDs, rig compatibility class: fixed preset vs. parameterized body vs. custom non-human pawn). Never assume arbitrary runtime morph compilation.
- **Clothing & Mannequin Studio:** Export `FormaDesignTemplate` (UV decal bounds, mask, allowed operator logos, max layers, target bodies, revision) and `FormaClothingCatalogItem` (category, slot, variants, layer index, compatible bodies).
- **Vehicles:** Export `FormaVehicleSpec`, `FormaVehicleCustomizationCatalog` (wheels, body kits, spoilers, liveries, removable parts), and per-class cooked handling safety envelopes (min/max torque, RPM, suspension stiffness/travel, tire grip, brake force, aero, marine/aircraft/rotorcraft bounds).

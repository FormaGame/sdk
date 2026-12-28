# Catalog and Mod Kit handoff

Export a versioned, integrity-bound catalog per role and target platform alongside cooked content. Include owner package ID and version, unique public asset ID, kind, cook ABI, compatible runtime range, catalog version, content digest, dependency IDs, size, platform and private mount locator. The runtime alone resolves locators. Require exact platform and ABI match, supported catalog major 1 and all package/runtime constraints before mounting. Reject cycles, duplicate claims and unsigned ownership changes. Test wrong platform and tampered digest before any load.

IDs follow package grammar with first segment assigned to publisher. A publisher allocates remaining path uniquely across its packages. Examples include forma.basic.tshirt, mycity.airport, mybrand.logo and myvehicles.sedan. Resolve only own catalog, locked direct dependencies and explicitly allowed built-ins. Fail ambiguity during validation. No implicit download or path fallback. Pin built-in map dependencies at world startup. For dynamic loads validate caller, kind and transitive closure before scheduling. Return not_found on missing ID, incompatible on kind/ABI mismatch. Share physical bytes by digest with distinct per-owner pins. Release after last pin, dependent and renderer fence. Enforce host memory budget before decoding.

Export map ID, title, revision, tags and anchors. Each anchor has map-unique dotted ID, repeatable semantic name, world transform, optional entity ID resolved at load, spawn clearance and named action slots with approach, occupancy, animation and exit transforms. Reject duplicate IDs, dangling references and conflicting slot names. Semantic names use lowercase dotted words. airport.departure, hospital.entrance, banking.atm, clothing.preview and spawn.default need no engine path. Return all loaded matches in bytewise anchor order, empty success if absent. No fuzzy fallback. Resources needing one match select explicitly. Travel chooses first clear match or fails blocked. Exercise duplicate tags, unloaded cells, missing spawn, busy seat, skeleton mismatch and teardown on both platforms. Early releases use host-installed test catalogs. External cooking and mounting belong to native and Mod Kit teams.

## Map interfaces

Use a versioned operator sidecar, outside schema-1 packages. Each entry in requirements is a FormaMapRequirement. Before starting the experience evaluate against the selected map's complete verified catalog. Count distinct compatible IDs by exact semantic and kind. minimum is a positive integer. Reject missing requirements with package, map ID, tag, kind, required count and observed count. Maps.Check provides the same read-only inspection later. Map swaps run preflight before disabling existing play. Do not require cells to be resident at preflight.

```json
{"version":1,"map":"city.track","requirements":[
  {"semantic":"race.grid","kind":"spawn","minimum":4},
  {"semantic":"race.checkpoint","kind":"anchor","minimum":2},
  {"semantic":"race.finish","kind":"anchor","minimum":1}]}
```

Airport requires departure and boarding interaction entities plus an arrival spawn. Map logic requests tags, never the hardcoded city name. Examples of catalog ID and kind pairs include studio.plaza map, studio.crate model, studio.paint material, studio.logo texture, studio.shirt wearable, studio.wave animation, studio.bell audio, studio.spark effect, studio.sit interaction and studio.coupe vehicle. Dependencies reference locked owners and compatible catalog versions. Fallbacks must be separately declared compatible IDs of the same type. Permit neutral cosmetic substitution only. Never replace collision, gameplay geometry or interaction anchors silently.

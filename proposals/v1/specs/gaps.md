# Experience review

Existing refers to design coverage in the proposal. Only baseline functions have [native source evidence](../../../specs/native-compatibility.md). The Lua column stays outside the platform API. Assets are cooked by authors, ordinary scripts use IDs.

| Experience | Existing contracts | Added primitive and remaining gap | Optional native modules and services | Lua resources and authored content | Performance and trust |
|---|---|---|---|---|---|
|Construction|Entities, Physics, Attachments|CreateLocal, ReleaseLocal and Query for placement. Large batch streaming needs evidence.|Offline core, network for peers|Blueprint rules and saved layouts, modular pieces|Cull ghosts and validate clearance, rate and ownership server-side|
|Roleplay|Players, Permissions, Network|Published events and resource metadata. Identity federation stays external.|Voice, identity, persistent host|Jobs and police, city and clothing|Filter recipients, audit elevation and avoid global broadcasts|
|Racing|Vehicles, Zones, Spawns|Maps.Check and Vehicles.Configure. Custom physics deferred.|Vehicles and optional network timing|Lap rules, track anchors and vehicle assets|Native simulation, validate driver, checkpoint order and elapsed time|
|Cooperative horror|AI, Audio, Effects|PlayLoop and Effects.Attach. Spatial occlusion needs measurement.|AI and network host|Encounter rules, creatures, ambient clips|Limit voices and path bursts, keep hidden enemies outside replication audience|
|Survival|Health, Damage, Storage|Character.Respawn and Movement.Modify. Crafting stays external.|Optional weapons, AI, hosted persistence|Needs and crafting, tools, food|Batch saves, reject duplicate grants and forged damage|
|Clothing studio|Previews, Appearance, Textures|ValidateDesign, ShowDesign and ApplyDesign. Moderation pipeline external.|Composition, optional approved asset registry|Sales, ownership and logos, compatible templates|Bound layer memory and validate revisions and permissions|
|Housing|Entities, Storage, Instances|Configure and bounded queries. Cross-owner trades require ledger.|Instances, optional transactional provider|Rent, keys, interiors and anchors|Unload interiors, enforce tenant access before streaming|
|Phone|WebUI, Cursor, Screen|OnReady, GetMetrics and PushContext. Messaging retention external.|WebUI, optional messaging service|Contacts, packaged shell and icons|Bound pages and topic rates, verify sender and consent|
|Minigames|Session, State, Timers|OnReadiness, OnDependency and Follow. Matchmaking external.|Optional instances and network|Rounds, scoring, arena catalogs|Cancel old epochs and prevent cross-instance reads|
|Server network|Connections, Travel|Async exports and independent boarding. Distributed recovery needs coordinator.|Identity, admission, travel and durable journal|Destination rules, airport anchors|Deduplicate tickets, bound queues and enforce one writer|

Avoid parallel APIs for nearby objects, vehicle deletion, task cancellation, inventory or administrative operations. Use existing spatial, entity and task primitives. Use an authorized service resource to compose game rules. Content-dependent visual quality, physics and distributed service guarantees need native experiments before more surface area.

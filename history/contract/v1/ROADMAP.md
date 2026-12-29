# Proposed delivery gates

Each row is a completion checklist. Before checking a row, deliver its contracts, native implementation, CLI integration and example, pass both test columns and attach evidence per role. Review risk at each gate. [Coverage](generated/coverage.md) enumerates calls. No status below claims native completion.

| Gate and prerequisite | Objective and contracts | Windows work and security | CLI and example | Automated acceptance | Manual acceptance and risk |
|---|---|---|---|---|---|
|[ ] 0.1.0 foundation, existing SDK|Reconcile Log, Commands, Resources|Inventory Lua runner, baseline sandbox and cleanup|Install, link, hello|Compare all eleven signatures and command validation|Run hello twice across restart, check stale refs|
|[ ] 0.2.0 after baseline|Core events, exports, timers, configuration, permissions and discovery|Implement protected calls, budgets and effective grants. Spike dedicated state, listen routing and external mount now|Strict template preview, quote and countdown|Run all core vectors and role-denial probes|Restart under timer load, inspect leak counts and re-entry cost|
|[ ] 0.3.0 after authority spike|Player, roster, appearance, health, input, camera and subscriptions|Bind role-aware handles and entitlement checks on built-ins|Add role diagnostics and keybinding sample|Reject remote movement, expire tokens on logout|Rebind controller and restore camera, risk focus loss|
|[ ] 0.4.0 after IDs|World, maps, entities, interactions, zones and physics|Load test catalogs, implement spatial checks and authority reservations|Validate anchor fixtures, seating|Stream out during use and assert one cancellation|Walk zone boundaries, inspect stale prompts|
|[ ] 0.5.0 after input and world|UI, previews, notifications and optional WebUI|Implement exclusive focus and origin isolation|Check split UI inclusion, preview and bridge sample|Block navigation and forged topics, dismiss pending dialog|Switch views and travel, watch renderer leaks|
|[ ] 0.6.0 after core and UI|Storage, files, JSON and optional server adapter interfaces|Implement journal, quota, path confinement and vault boundary|Add migration diagnostics and hunt|Crash transaction, verify old or new state only|Restart hunt offline, inspect score conflicts|
|[ ] 0.7.0 after runner spike and persistence|Multiplayer profile, Network, Server, Session, State, Replication and optional instances|Ship server runner, role projection checks, authenticated routing and rate limits|Diagnose routes and split archives, store|Reject replay, spoofed sender and cross-instance read|Two clients purchase concurrently, risk double debit|
|[ ] 0.8.0 after spatial authority|Gameplay primitives, optional vehicles, weapons, AI and texture composition|Use host-approved content, validate seats and attribution|Feature diagnostics, taxi and shirt examples|Race seat claims and cancel NPC movement|Inspect effects and audio cleanup, risk runaway GPU cost|
|[ ] 0.9.0 after mount spike and content users|External catalogs, Assets and map interoperability|Validate ABI, signatures, dependency closure and pin release|Check catalog metadata, custom airport map|Reject collisions, wrong platform and missing dependency|Stream custom map twice, inspect retained memory|
|[ ] 0.10.0 after catalogs|Distribution and compatibility report, no new Lua globals|Check role integrity and trusted lock at startup|Registry, frozen replay and official bundle|Rebuild archives byte for byte and reject altered pin|Move offline playground, risk source drift|
|[ ] 0.11.0 after transport and lock|Optional identity, voice, admission, travel services|Enforce consent, ticket expiry and writer lease|Declare service requirements externally, airport|Inject lost ACK and expired queue token|Transfer then reconnect, risk dual ownership|
|[ ] 0.12.0 after mandatory profiles|Stabilize API and budgets|Profile 100 states, stop loops, sandbox audit|Add compatibility diff, stress hunt|100 reloads with zero orphan handles and no grant escape|Review worst-frame telemetry, risk hardware variance|
|[ ] 1.0.0-rc.1 after stabilization|Freeze candidate signatures and migration notes|Rebuild packaged runners and verify restricted modules|Test side-by-side selection, all mandatory packs|Run all platform checks, block unresolved mandatory mismatches|Clean-room install and rollback, risk stale annotations|
|[ ] 1.0.0 after candidate sign-off|Promote reviewed supported subset only|Publish signed role inventory with binding evidence in coordinated release|Select stable SDK deliberately, first-resource walkthrough|Require verified mandatory coverage and matching artifacts|Repeat offline and multiplayer smoke tests, risk version skew|

Optional service outages must never prevent offline startup. Unsupported optional modules stay unavailable with explicit diagnostics. If security or native feasibility fails, follow [fallbacks](DECISIONS.md) and re-review the advertised profile.

## Creator gate additions

Start [CLI](../../protocols/development/v1/rust.md) and [Unreal](../../protocols/development/v1/unreal.md) protocol conformance now, independently of candidate promotion. Require a real inherited-handle round trip, denial and disconnect suite before enabling live reload. Keep manual launch on older clients.

- 0.3–0.4 add core clocks, feature selection and native notification dispatch, then hooks, possession, tags, spatial math and body queries. Each registry target waits for its own compiled operation floor and role. Gate with two conflicting providers, a failed patch and an old possession epoch.
- 0.5–0.7 prove focus restoration and settings isolation, then durable character and entity keys, then bounded control leases and replication authority. Require save conflict and listen-host forgery tests.
- 0.8 brings components, traversal, design layers, scoped combat, coordinated interactions, vehicle tuning, optional ragdoll and AI, map drawing and camera and audio controls. Run [experience acceptance](platform/experiences.md) for each available profile.
- 0.9 gates streaming, interiors, transitions, cinematic paths and approved media on cooked catalog evidence. 0.10 keeps distribution independent. 0.11 adds consent-filtered voice and server destination resolution with the service gates.
- 0.12 and RC require [descriptor reconciliation](handoffs/unreal-creator.md), performance results, target-specific feature matrices, supported subset review and a separate compatibility decision before promotion.

## Handoff milestones for the complete proposal

Use [Claude Code instructions](handoffs/claude-code.md) and generate the [Win64 plan](conformance/native.md) before the first engine edit. The authoritative inventory is [bindings.json](generated/bindings.json). Use numeric per-role floors, never alphabetical version sorting. The [resource lab](examples/creator-lab.md) establishes scenario preconditions. Run every direct fixture at its first available milestone, and again on the full build.

- **0.3–0.4** resolve player identity without possession, verify ownership epochs, local ghost isolation, entity metadata conflicts and named zones.
- **0.5–0.6** drive a replacement focus UI, native layout changes and full provider teardown. Crash and reopen private storage after deletion, page invalidation and checkpoint restoration. Reject stale roster writes.
- **0.7–0.8** verify interest intersection, state tombstones, room evacuation, conditionally committed damage, coordinated AI, equipment interlocks, ordered outfit changes, movement correction and component reconfiguration.
- **0.9–0.11** confirm catalog cursors, map transitions and media teardown, release compatibility and user-confirmed lobby, voice and travel flows.
- **0.12–1.0** require full Win64 report, independent artifact review, platform evidence, grant and migration review before selecting any supported subset.

## Incremental Native Work Packages (`handoffs/backlog.json`)

To keep native Unreal implementation incremental and auditable, all 679 operations, 500 granular properties, 27 components, 115 events, 40 hooks, and 14 replacement slots are partitioned into 18 work packages in [backlog.json](handoffs/backlog.json) (preserving all milestone floors above):

| Work Package | Domain | Milestone | Adapter | Reference Experience |
|---|---|---|---|---|
| `WP-01` | Foundation & 0.1/0.2 Core Runtime | 0.1.0–0.2.0 | Runtime | [hello](examples/hello/client/main.lua) |
| `WP-02` | Experience, Clocks, 14 Slots, 115 Events & 40 Hooks | 0.3.0–0.4.0 | Runtime | [minimal-replacement](examples/minimal-replacement/client/main.lua) |
| `WP-03` | Spatial Math & Pure Lua Library | 0.4.0 | Scene | [forma_math.lua](lua/forma_math.lua) |
| `WP-04` | Player Roster, Controls & Possession Epochs | 0.3.0–0.4.0 | Actors | [flight](examples/flight/client/main.lua) |
| `WP-05` | Characters, MetaHuman Appearance & Clothing Studio | 0.3.0–0.8.0 | Actors | [character-creator](examples/character-creator/client/main.lua) |
| `WP-06` | Movement (25 Modes), Animation, IK & Ragdoll | 0.3.0–0.8.0 | Actors | [parkour](examples/parkour/client/main.lua) |
| `WP-07` | Entities, Attachments, Tags & 27 Components | 0.4.0–0.8.0 | Scene | [builder](examples/builder/client/main.lua) |
| `WP-08` | Interactions, Smart Objects & Prompts | 0.4.0–0.8.0 | Scene | [furniture](examples/furniture/client/main.lua) |
| `WP-09` | World, Maps, Spawns, 8 Zone Shapes, Streaming & Interiors | 0.4.0–0.9.0 | Scene | [farming](examples/farming/client/main.lua) |
| `WP-10` | Environment, Weather, Lighting, VFX & Materials | 0.4.0–0.9.0 | Presentation | [dynamic-weather](examples/dynamic-weather/client/main.lua) |
| `WP-11` | Physics Sweeps, Body Tuning & 6 Constraint Kinds | 0.4.0–0.8.0 | Scene | [builder](examples/builder/client/main.lua) |
| `WP-12` | Vehicles (11 Classes), 73 Handling & 24 Visual Properties | 0.8.0 | Actors | [vehicle-tuning](examples/vehicle-tuning/client/main.lua) |
| `WP-13` | Health, Damage, Attributes, StatusEffects & Weapons | 0.8.0 | Actors | [custom-combat](examples/custom-combat/client/main.lua) |
| `WP-14` | NPCs (18 Tasks), Perception, Crowd & Navigation | 0.8.0 | Actors | [npc-traffic](examples/npc-traffic/server/main.lua) |
| `WP-15` | Camera (14 Modes), Cinematics, Input, UI, HUD, Drawing, MapUI & WebUI | 0.3.0–0.9.0 | Presentation | [phone-webui](examples/phone-webui/client/main.lua) |
| `WP-16` | Audio, Media & Privacy-Gated Voice | 0.8.0–0.11.0 | Presentation | [police](examples/police/server/main.lua) |
| `WP-17` | Storage (8 Scopes), Database, Files, JSON, Secrets, HTTP & Settings | 0.5.0–0.6.0 | Persistence | [banking](examples/banking/server/main.lua) |
| `WP-18` | Networking, 9-Scope State, Replication, Instances, Admin, 21 Assets & Travel | 0.7.0–0.11.0 | Online | [airport](examples/airport/server/main.lua) |

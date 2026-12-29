# Proposed examples

Numbered files are independent snippets with startup prerequisites. Assume granted capabilities and loaded content. Assertions make missing required fixtures visible. Run only in a future harness. 01–04 cover greeting, greet command, lifecycle and local dispatch. 05 and 25 run in separate provider and consumer states with a direct dependency. 06–10 show three timer ticks, config fallback, default-deny policy, local player and input. 11–17 need the named anchors, loaded prefabs and a local avatar. 18 expects a packaged page using the ready and stock topics described in the bridge guide. 19 pairs a remote client with a server echo using integer n. 20–23 need local persistence, a nearby vacant taxi, a camera anchor and teardown. 24 runs server-side with admission service. Other numbered examples target standalone. A local profile must grant every used capability. For client/server packages apply only the role subset.

## Hunt

Use a standalone world with demo.token preloaded and several clear hunt.token anchors. Run hunt twice. Old objects and prompts must disappear. Collect each once for a point. After 30 timer deliveries or all tokens, expect final score and a conditional best-score write. Missed frames can stretch elapsed time. Restart is blocked while saving. A concurrent write conflict is reported without overwriting the other score.

## Store

Needs a store.counter entity, permission store.buy and two trusted direct server dependencies. Configure server→client shop {open:boolean}, client→server buy {sku:string} request with result-only reply. Page requests buy with the same field and receives queued status. Lua sends receipt {message:string}. The authoritative handler checks session, catalog, grant, reservation and proximity. Only a new interaction permits another purchase.

External exports use the foundation signature. Require consumer demo.store and order {player:PlayerId, sku:string, price:integer, request:string}. demo.inventory.fits checks capacity without mutation and returns success or full. demo.economy.purchase revalidates price, funds and capacity under one transaction against the same inventory ledger. Deduplicate by native request ID, atomically debit and grant or return insufficient_funds, full or conflict with neither change. This synchronous example requires an in-memory authoritative transactional provider. Do not block on external I/O. A durable remote ledger needs asynchronous settlement and receipt reconciliation before production. Test a forged price, duplicate request and full bag.

## Airport

Run both endpoints with airport.departure and airport.boarding entities and clear airport.arrival anchors. Configure server→client depart {open:boolean,booking:integer}, flight {message:string}, client→server route {destination:string,booking:integer} and cancel {booking:integer}. Echo the server selection ID on each response. Transport must discard traffic and retire old UI tasks across connection or resource generation changes. Provide north and coast aliases, trusted identity, whitelist, FIFO admission, shared character journal and transfer coordinator. No backend is supplied. Choose a route to finish the desk interaction. Wait anywhere in this session, use /cancelflight to withdraw or visit the boarding anchor when notified. Retry from the desk after denial or precommit failure. Arrival reservation and rollback are native obligations in the [transport handoff](../handoffs/networking.md). Test a missing anchor, leaving the desk and a lost acknowledgement.

## Creator fixtures

Use [the registry guide](../generated/registries.md) for each example's role, minimum version, grants and modules. These three fixtures require a future test runner.

- [Shield](26-shield.lua) expects a possessed local pawn. A frost hit of eight becomes four. Other kinds pass unchanged. The separate health observer logs only committed changes. Deny subscription and check that the planner is released.
- Load [instruments](27-hud.lua) and [clinic](28-clinic.lua) as the selected packages in [this experience](../platform/selection.json). Deactivate the HUD and check the bar disappears. Supply a clear clinic.entry spawn and verify the selected semantic wins. Block the spawn and verify native validation still refuses it.

Read [the creator lab](creator-lab.md) for package prerequisites, route declarations, expected outcomes and the [remaining seven provider activations](29-providers.lua).

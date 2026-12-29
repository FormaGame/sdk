# Ownership and security

A subscription belongs to the registering package. Keep its handle, remove it when the screen or activity ends and let the runtime release any remaining registrations on stop. A lookup token for a player or another package's prop gives no ownership. Persist only validated IDs and data. [Cleanup example](../proposals/v1/examples/23-cleanup.lua).

When a provider restarts, its dependents restart too. Store a generation or attempt object with delayed work and compare it on completion. In [the airport](../proposals/v1/examples/airport/server/main.lua) a queue outlives the desk, a ticket expires separately and only the current attempt may board. Recheck the active character and destination before transfer.

Keep secrets out of packages, public settings, pages and logs. Trust the authenticated server context only. Never send prices or permissions as authoritative client fields. Host operators install [policy](../candidates/0.2.0/operator/README.md) outside the package tree. Enforce both resource grants and actor permissions. Check [the native limits](../proposals/v1/handoffs/security.md) before scheduling large batches.

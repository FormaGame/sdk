# Inventory and Banking (`demo.banking`)

- **Role:** `server`
- **Fixtures:** Server storage partition.
- **Expected behaviour:** Demonstrates atomic two-account `Storage.Transaction` with optimistic revision checks and `Storage.Watch` notifications.
- **Failure scenarios:** Concurrent write mismatch returns `conflict` leaving both balances unchanged.

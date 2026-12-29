# Police Interaction (`demo.police`)

- **Role:** `server`
- **Fixtures:** Operator role `police` assigned to authorized staff.
- **Expected behaviour:** Creates dispatch radio voice channel, checks role before freezing target player, records immutable audit entry.
- **Failure scenarios:** Unauthorized caller rejected with `permission_denied`; unknown target returns `not_found`.

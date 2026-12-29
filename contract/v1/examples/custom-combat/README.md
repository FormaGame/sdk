# Custom Non-Lethal Combat (`demo.custom-combat`)

- **Role:** `standalone`
- **Fixtures:** Assets `demo.tagger` and `demo.paintball`.
- **Expected behaviour:** Registers non-lethal tag weapon, spawns simulated paint projectiles, and zeroes lethal damage via `Hooks.Before("damage.apply")`.

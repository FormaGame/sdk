# Public Transportation (`demo.transit`)

- **Role:** `standalone`
- **Fixtures:** Cooked bus vehicle `demo.bus`, AI profile `demo.driver`.
- **Expected behaviour:** Registers a 24-seat bus definition, spawns bus and AI driver, runs sequenced `driveTo` + `wait` route stops, despawns cleanly on stop.

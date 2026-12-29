# Survival Gameplay (`demo.survival`)

- **Role:** `standalone`
- **Fixtures:** Any world with weather telemetry.
- **Expected behaviour:** Registers optional Lua survival status effect `hypothermia`, monitors local temperature via `Weather.GetLocalState`, applies stacking cold effect or passive health regeneration.
- **Failure scenarios:** Duplicate effect registration returns `duplicate_registration`; timer clears cleanly on stop.

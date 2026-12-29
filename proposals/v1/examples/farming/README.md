# Farming Simulator (`demo.farming`)

- **Role:** `standalone`
- **Fixtures:** Crop asset `forma.crop.wheat`.
- **Expected behaviour:** Registers polygonal height-restricted field zone, batch-spawns tagged crops, inspects daylight via `Environment.GetSunState`, registers tag-based harvest interaction, and cleans up all entities on stop.

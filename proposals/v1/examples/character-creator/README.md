# Custom Character Creator (`demo.character-creator`)

- **Role:** `standalone`
- **Fixtures:** Cooked body profile `forma.body.default` with authored appearance channels.
- **Expected behaviour:** Queries supported cooked channels/presets before applying height, skin, eye, hair, makeup, and facial expression overrides.
- **Failure scenarios:** Out-of-range morph or incompatible body returns `incompatible` without mutating saved character.
- **Cleanup:** Destroys preview view on stop.

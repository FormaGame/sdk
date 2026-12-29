# Interactive Furniture & Smart Objects (`demo.furniture`)

- **Role:** `standalone`
- **Fixtures:** Approved prop assets (`forma.prop.bench`, `chair`, `bed`, `door`, `elevator`, `atm`, `vending`, `computer`, `counter`, `workbench`) and entities tagged `pickup`.
- **Expected behaviour:** Registers model-wide, tag-wide, and world-space interactions without C++ changes; supports multi-slot Smart Objects and 2-player synchronized actions.
- **Failure scenarios:** Missing asset returns `not_found`; occupied slot returns `conflict`; obstructed LOS suppresses prompt.
- **Cleanup:** Unregisters all interaction handles on stop.

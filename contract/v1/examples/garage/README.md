# Vehicle Customization Garage (`demo.garage`)

- **Role:** `standalone`
- **Fixtures:** Cooked vehicle asset `demo.coupe` with customization catalog.
- **Expected behaviour:** Queries catalog, previews paint/finish/tint locally, commits visuals and custom plate, and restores cleanly on stop.
- **Failure scenarios:** Incompatible wheel/spoiler returns `incompatible`; >8 char plate returns `invalid_arguments`.

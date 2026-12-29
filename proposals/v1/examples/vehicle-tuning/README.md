# Realistic Vehicle Tuning (`demo.vehicle-tuning`)

- **Role:** `standalone`
- **Fixtures:** Cooked vehicle `demo.coupe` and compatible signed `demo.touring` handling envelope.
- **Expected behaviour:** Reads baseline handling, drafts torque, redline, suspension stiffness, ride height, tire pressure, brake bias, and downforce, validates against cooked limits, then installs a reversible preview, checks all seven readings and restores the previous snapshot on mismatch or stop.
- **Failure scenarios:** Out-of-range tuning fails `invalid_arguments` without disturbing other properties.

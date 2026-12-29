# Minimal Hello World (`demo.hello`)

- **Role:** `standalone`
- **Fixtures:** None required.
- **Expected behaviour:** Registers `/hello`, logs startup, handles `/hello`, unregisters cleanly on stop.
- **Failure scenarios:** Duplicate registration returns `duplicate_registration`; post-stop execution rejected.
- **Native acceptance:** Execute `/hello` twice across resource restart with zero orphan handles.

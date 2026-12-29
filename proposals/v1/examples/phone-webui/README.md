# Smartphone WebUI Application (`demo.phone-webui`)

- **Roles:** `client` + `server`
- **Fixtures:** Local packaged WebUI bundle (`ui/phone.html`, `ui/phone.ts`, `ui/phone.js`).
- **Expected behaviour:** Opens a layered phone WebUI with `P`, routes typed `phone.sendSms` requests from TypeScript through Lua client to authoritative server and delivers `phone.inbox` events.
- **Failure scenarios:** Remote URL navigation blocked (`blocked`); view destroyed and focus released cleanly on stop.

Start the server and two clients with allowlisted client-to-server `phone.sms` and server-to-client `phone.inbox` routes. Open the recipient view with P. A successful browser request means queued only. Verify the recipient sees the authenticated sender and the original message. Reject empty or over-512-byte messages. Stop both resources and ensure listeners and focus are released.

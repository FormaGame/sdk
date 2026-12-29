# Standalone candidate runtime

Use Lua 5.4 in standalone Development only. Contract 0.2.0 requires a matching 0.2.x host. This prerelease provides editor declarations and examples. Native verification is pending.

Start direct dependencies first. Load shared then client scripts. Register handlers during startup. OnStart runs while starting. Commands and exports become available after successful initialization. Local events dispatch synchronously. Exports require a running direct provider. Treat payloads as bounded portable copies. Check result.success before reading data. Timers use monotonic milliseconds and skip missed intervals. Stop releases owned handles. OnStop runs in reverse order.

Use the example experience with both resource directories intact. Configure operator grants for the declared capabilities and allow demo.shop.view for the local actor. Run /quote for the default cap price. The fallback delay is one second. A denied permission should schedule no expiry. Tasks.Cancel requires a host-provided task. Debug.Trace is development only.

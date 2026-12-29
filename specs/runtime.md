# Forma Framework 1.0.0 runtime

Lua 5.4 uses namespace calls with dot syntax. Run shared scripts in order before the active client or authoritative server scripts. Standalone uses the local client scripts with standalone authority. Never execute server scripts on a remote client. A package requests capabilities. The trusted host selects the grant ceiling. Checks on the caller, owner, world, feature, role and player authorization are cumulative. See the [reference](api.md) for every argument, error, callback and use example.

Resolve dependencies before dependent resources. Resource startup and registration are transactional. On failure, stop, travel, reload or revocation invalidate that generation, stop dispatch, cancel pending work, detach owned references, release handles and restore reversible overrides before entering another generation. Committed durable writes survive. Async calls acknowledge task creation separately from completion. Never deliver completion to a retired generation. Do not execute an unverified module or substitute success for unavailable behavior.

The runtime and CLI compatibility range is ^1.0.0. A package manifest uses schema 1. Resource version and SDK version are independent. The SDK does not install game code or prove native support.

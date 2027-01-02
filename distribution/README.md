# Forma Framework SDK 1.0.0

Data-only SDK for Lua 5.4. Point LuaLS at lua/library. Never execute editor declarations. Use webui/forma.d.ts for trusted local pages. Verify the signed manifest and archive digest before extracting into a new empty directory. The SDK version describes the interface. Check each runtime binding and module before use.

Start with examples/first-project, specs/runtime.md, specs/api.md and handoffs/framework.md. Public signatures are in schemas/api.json. The descriptors directory contains native bindings, registries, properties, work packages and pack contracts. IPC versions, package manifest schema and distribution manifest schema are independent.

An internal fixture signature is deliberately untrusted. Never import its key as a production root.

Use specs/deployment.md with schemas/server and fixtures/server/deployment. The local engineering examples carry no authority to install or execute content.

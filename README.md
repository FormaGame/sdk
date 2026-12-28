# Forma Lua SDK

Contract 0.1.0 targets Lua 5.4. Start with [hello](lua/examples/hello.lua), [lifecycle](lua/examples/lifecycle.lua) and [commands](lua/examples/commands.lua). See the [runtime agreement](specs/runtime.md) and [generated reference](specs/api.md). The [native inventory](specs/native-compatibility.md) distinguishes source support from executed tests. See the [standalone candidate](candidates/0.2.0/README.md).

In VS Code install Lua Language Server, or use another LuaLS editor. Register this checkout with `forma sdk install --path ../forma-sdk`. From a generated resource run `forma sdk link` to copy declarations to its ignored .forma directory. Repeat after switching versions. For a manual .luarc.json merge the following settings and preserve existing libraries.

```json
{"runtime.version":"Lua 5.4","workspace.library":["../forma-sdk/lua/library"]}
```

Use the path relative to the workspace root or a local absolute path such as C:/Dev/forma-sdk/lua/library, /Users/me/forma-sdk/lua/library or /home/me/forma-sdk/lua/library. Keep machine-specific settings local. Never include editor declarations in scripts. No runtime or engine install is needed for editing.

## Future contract

The [isolated v1 proposal](proposals/v1/README.md) contains unverified designs, examples and implementation handoffs. SDK installation and linking still select 0.1.0. Do not add the proposal library to an existing linked project.

[Creator onboarding](guides/README.md) · [0.2.0 candidate](candidates/0.2.0/README.md) · [migration](guides/migration.md)

## Installing a release

The intended command is `forma sdk install`. Automatic discovery requires a CLI with the signed SDK installer and a published compatible release. Until then use the explicit local path above. Stable remains 0.1.0. Prereleases require explicit selection. End users of the online installer will need only the CLI.

See the [distribution contract](distribution/README.md) and [release maintainer guide](distribution/maintainers.md).

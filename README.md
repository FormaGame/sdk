# Forma Lua SDK

Contract 0.1.0 targets Lua 5.4. Start with [hello](lua/examples/hello.lua), [lifecycle](lua/examples/lifecycle.lua) and [commands](lua/examples/commands.lua). See the [runtime agreement](specs/runtime.md) and [generated reference](specs/api.md). The [native inventory](specs/native-compatibility.md) distinguishes source support from executed tests. See the [standalone candidate](candidates/0.2.0/README.md).

In VS Code install Lua Language Server, or use another LuaLS editor. Register this checkout with `forma sdk install --path ../forma-sdk`. From a generated resource run `forma sdk link` to copy declarations to its ignored .forma directory. Repeat after switching versions. For a manual .luarc.json merge the following settings and preserve existing libraries.

```json
{"runtime.version":"Lua 5.4","workspace.library":["../forma-sdk/lua/library"]}
```

Use the path relative to the workspace root or a local absolute path such as C:/Dev/forma-sdk/lua/library, /Users/me/forma-sdk/lua/library or /home/me/forma-sdk/lua/library. Keep machine-specific settings local. Never include editor declarations in scripts. No runtime or engine install is needed for editing.

## Future contract

[Creator architecture and gaps](proposals/v1/platform/README.md) · [Claude Code runtime handoff](proposals/v1/handoffs/claude-code.md) · [Native binding handoff](proposals/v1/handoffs/unreal-creator.md) · [Development protocol](protocols/development/v1/README.md)

The [isolated v1 proposal](proposals/v1/README.md) contains unverified designs, examples and implementation handoffs. SDK installation and linking still select 0.1.0. Do not add the proposal library to an existing linked project.

[Creator onboarding](guides/README.md) · [0.2.0 candidate](candidates/0.2.0/README.md) · [migration](guides/migration.md)

## Installing a release

With the signed installer in the [reviewed CLI](proposals/v1/platform/review.md), use `forma sdk install`. Published release v0.1.2 carries contract 0.1.0. An archive patch can retain the same contract. Prereleases require explicit selection. The path above remains available for local development.

See the [distribution contract](distribution/README.md) and [release maintainer guide](distribution/maintainers.md).

## Platform policy

Forma's initial game client targets are **Windows x86_64** and **macOS ARM64 (Apple Silicon)**. Both are intended targets pending packaged game verification. The SDK ships one data-only ZIP per version. CI checks SDK files and tooling. It cannot certify the game.

| Scope | Policy |
|---|---|
|Game client|Intel macOS, native Windows ARM64, Linux desktop, Android and iOS are outside the initial Forma product scope.|
|SDK|The same UTF-8 declarations, examples and metadata serve Windows, macOS and Linux tooling. No executable or symlink is needed.|
|CLI|Choose a CLI binary for the host from [CLI releases](https://github.com/FormaGame/cli/releases). Its binary matrix is independent of game targets.|
|Automation|Ubuntu 24.04 and Windows x64 are required. Apple Silicon runs independently each week and on demand.|
|Dedicated servers|Linux remains an option for future server work. No server support is certified by these checks.|

Forma.uproject selects Unreal Engine 5.8. Epic's [Windows specifications](https://dev.epicgames.com/documentation/en-us/unreal-engine/hardware-and-software-specifications-for-unreal-engine?application_version=5.8) cover 64-bit Windows. Its [macOS development requirements](https://dev.epicgames.com/documentation/en-us/unreal-engine/macos-development-requirements-for-unreal-engine?application_version=5.8) list Sonoma 14.5 and Xcode 26.0 as minimums for 5.8. Those are engine development requirements. Forma selects its own product targets and will need separate game hardware, OS and rendering tests.

See [CI, dry runs and release recovery](distribution/maintainers.md).

### Publishing an SDK patch

After [one-time signing setup](distribution/maintainers.md), push the reviewed commit and a fresh stable tag such as `v0.1.2`. Actions builds, signs, verifies and publishes the release. Keep `VERSION` at the supported API contract (currently 0.1.0) for packaging and documentation patches.

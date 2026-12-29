# Forma SDK distribution 1

The installer consumes four assets from a single GitHub release in FormaGame/sdk. GitHub-generated source downloads are never SDKs. One ZIP serves Windows, macOS and Linux development tooling. See the [game client and CI policy](../README.md). Consumers need only the updated Forma CLI. A release candidate requires explicit opt-in.

- [CLI implementation contract](cli-handoff.md)
- [Compatibility and selection](compatibility.md)
- [Manifest schema](manifest.schema.json)
- [Archive and extraction](archive.md)
- [Signing and trust](signing.md)
- [Installer vectors](fixtures/README.md)
- [Maintainer guide](maintainers.md)

## Review baseline

Original distribution review (historical). For the subsequent v0.1.0 tag and current workflow see [release recovery](maintainers.md).

| Repository | Revision | Visibility and distribution |
|---|---|---|
|FormaGame/sdk|3bf1c3f26a64d46e9769ec735deaab8c1cd8681d|Public. No tags or releases. VERSION 0.1.0. No license file.|
|FormaGame/cli|7d4050bd7e4f32510b5955b54236e300554eb6bf|Public. Stable tags and releases v0.1.0, v0.1.1 and v0.1.2. Cargo.toml uses 0.1.0 and the release workflow derives the shipped version from the tag.|
|FormaGame/forma|7a5fc317c2a84a0759554735b81bb2d35dbcf104|Private. No advertised tags or releases. Reviewed Development runtime 0.1.0, Lua 5.4.|

The SDK generator checks the supported snapshot, independently generates the v1 design and projects the standalone candidate. Packaging validates all three and the source inventory. Only explicitly selected public files enter archives. The 0.2.0 track has no verified native runtime yet.

The CLI's src/developer/sdk.rs registers a directory in place, selects by VERSION and links only ^0.1. Its templates.rs creates shared/config.lua, client/main.lua and editor settings. Its archive.rs uses sorted stored ZIP entries and checks canonical encoding for .forma packages. Reuse bounded reads, isolated staging, semver, ring, sha2, base64, zip and tempfile. SDKs have their own layout and signature input. No .forma package resolver, dependencies, experience lock or source build are required to install an SDK. The CLI tag workflow produces platform-specific binaries. SDK data is platform independent.

GitHub public reads need no credential. If the repository becomes private, require explicit authenticated access for internal users or establish a separately reviewed public release mirror with identical signed assets and a pinned discovery origin. Never embed a personal token in the CLI or SDK.

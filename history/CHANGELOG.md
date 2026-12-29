# 0.1.0

Initial Lua 5.4 contract, LuaLS definitions and examples.

## Unreleased tooling

Isolated proposed v1 contract, examples, conformance inputs and generation checks. No changes to supported bindings or SDK version.

Added reproducible signed SDK packaging, opt-in prerelease distribution, installer test vectors and protected release automation. Hardened adapter and nested configuration validation. Bound airport responses to the active booking.

Release checks now require Ubuntu and Windows x64. Apple Silicon validation runs independently each week and on demand. Version tag pushes run the mandatory suite once through the release workflow. The SDK archive and version tracks are unchanged.

Stable patch releases now take their distribution version from the Git tag while preserving the API contract and native runtime requirement.

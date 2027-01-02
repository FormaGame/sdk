# Forma Framework SDK 1.0.0

Start with the [integration handoff](contract/v1/handoffs/framework.md), [migration](contract/v1/handoffs/migration.md), [API](specs/api.md) and [first project](examples/first-project/experience.toml). The SDK defines one target for Lua 5.4, native bindings, CLI and WebUI. Native availability requires separate evidence for each role, build and platform.

The [contract](contract/v1/README.md) owns generator inputs. Run the [validation commands](CONTRIBUTING.md) before sharing. Never run LuaLS declarations as application code. See the [Windows runner](contract/v1/handoffs/claude-code.md), [CLI handoff](contract/v1/handoffs/cli-integration.md), [developer protocol](protocols/development/v2/README.md) and [archived inputs](history/README.md).

## Cross-repository engineering checks

The [integration runner](integration/README.md) pins the current distribution. See [06/07 migration](integration/maintenance.md), [Windows replay](integration/windows06.md) and [08 multiplayer](contract/v1/handoffs/networking.md). The [negotiated diagnostics extension](protocols/development/v2/diagnostics.md) is a separately versioned test and integration artifact. Neither changes the public contract fingerprint.

## Dedicated servers

Read [admission and identity](contract/v1/server/admission.md), the [server contract](contract/v1/server/README.md), [consumer checklist](integration/09D-consumers.md) and [Greybox](fixtures/server/greybox/server.toml) or [two-player](fixtures/server/two-player/server.toml) profiles. Run `python3 scripts/server.py fixtures fixtures/server` with Python 3.11+ for offline validation. The included server archive is inert test data.

## Deployment

Use the [deployment specification](contract/v1/server/deployment.md), [portable fixtures](fixtures/server/deployment) and [migration inventory](integration/09D-migration.json). Framework 1.0.0 has one active fingerprint. Consumer adoption is outstanding.

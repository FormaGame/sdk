# Conventions, migration and troubleshooting

Use dot calls, PascalCase functions and exact case-sensitive package IDs. Values are copied snapshots. Use handles only in the state that received them. Inspect success before data. For example a successful permission query with data false means the actor lacks permission. A failed query with permission_denied means the package lacks the grant. Log the code and a safe explanation. [Platform errors and recovery](../proposals/v1/compatibility/errors.json).

1. Keep the original SDK and project pinned. Verify [native differences](../specs/native-compatibility.md). Prefer explicit descriptions, type names and command return tables. Adopt named arguments only with compatible bindings.
2. Copy a project into a new workspace. Point LuaLS workspace.library at candidates/0.2.0/generated/lua alone. Current CLI linking accepts ^0.1. Do not overwrite the linked file. Check [API requirements](../candidates/0.2.0/generated/compatibility.json).
3. Declare only required groups including log, commands and resources. Ask the host operator to approve them separately. Configure public defaults, overrides and an actor permission provider. Test poor inputs and denied access.
4. After a matching native build is tested, change the copy's runtime range to ^0.2.0. A ^0.1.0 range excludes 0.2.0. Increment the package version, rebuild, refresh the local pin explicitly and rerun a frozen install. Retain old pins for rollback.

## Diagnose a failure

| Symptom | Check |
|---|---|
|Autocomplete shows future APIs|Use just one library. Relink only in a stable workspace.|
|Package stays ready|Inspect trust, runtime range, unknown capabilities and installed checksums. Reinstall trusted bytes.|
|Command unavailable in OnStart|Wait for running. Held commands are published after all callbacks succeed.|
|Missing export|Check exact provider ID, direct dependency, grant and provider state.|
|Timer never fires|Check interval range, tick budget, callback errors and whether the owner stopped.|
|Value unexpectedly missing|Check visibility, dotted spelling, version and override types. Hidden keys reveal nothing.|
|Stale handle|Discard it and reacquire after restart or stream-in. Never save a token.|

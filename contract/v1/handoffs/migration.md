# Migrating to Forma Framework 1.0.0

A pre-1.0 caret requirement excludes 1.0.0. For example ^0.1.0 excludes even 0.2.0. Preserve existing locked projects and installed SDKs. Create a separate workspace, audit every direct and indirect call, role, grant, feature and module against the descriptors, then explicitly set runtime = "^1.0.0" on migrated packages. Select SDK and CLI independently. Rebuild full and split artifacts, refresh dependency pins and lock with trusted sources, verify integrity and test offline and frozen installs. Never widen a lock or grant silently. Missing ranges and unsupported builds require review.

Retain direct legacy return arity. Check result.success on result calls, and handle task completion separately. Move operator settings outside projects. Request all required capabilities explicitly. Review the native consent screen on first launch and after request expansion. An older peer cannot wait for approval. Complete approval in the game and reconnect through its supported protocol. No fallback bypasses consent.

The SDK repository includes a file-by-file migration map in fixtures/path-map.json and archived materials under history. Use the source bundle for historical comparisons only. The archive contains one SDK. Refresh LuaLS and WebUI declarations together with the native fingerprint.

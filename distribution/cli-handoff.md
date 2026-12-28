# FormaGame/cli engineering handoff

Implement the online installer in src/developer/sdk.rs using [selection rules](compatibility.md), [manifest schema](manifest.schema.json), [signing](signing.md), [ZIP validation](archive.md) and [cross-repository tests](fixtures/README.md). Treat these documents together as distribution protocol 1.

Stable patch tags can advance independently of the API. For the stable-patch fixture, select and store 0.1.2, verify VERSION and schemas/api.json against contract_version 0.1.0 and check runtime ^0.1.0. Enforce equal major and minor and release patch >= contract patch. Use this rule for stable manifest validation, cache reuse, linking and selection. An exact --version selects a release.

## Commands

| Command | Intent |
|---|---|
|forma sdk install|Newest compatible stable|
|forma sdk install --version 0.1.0|Exact stable, no fallback|
|forma sdk install --channel candidate|Newest compatible RC|
|forma sdk install --channel candidate --version 0.2.0-rc.1|Exact RC|
|forma sdk install --offline|Resolve only from verified local release cache, same filters|
|forma sdk install --path DIR|Preserve local registration in place, visibly label as local and unverified|

Preserve list, info, use, remove and link. Reject channel/version conflicts and combining path with online selection. Never implicitly register the current directory when no path is supplied. Local development and test signing must have no path into the production release trust store.

## Discovery

1. GET https://api.github.com/repos/FormaGame/sdk/releases?per_page=100 using a descriptive User-Agent, Accept application/vnd.github+json. Follow Link rel=next only on this API origin and repository path. Bound to 100 pages and 8 MiB per page, fail if truncated. Ignore drafts, unrelated tags and other channels. Check strict v-prefixed syntax, GitHub prerelease flag, supported contract lines and exact version filters. A contradictory flag for the requested release is an error. Do not use /latest or source archives.
2. Sort eligible tags by descending SemVer. For each, require exactly four uploaded assets named manifest.json, manifest.sig, checksums.sha256 and forma-sdk-VERSION.zip. Reject duplicate or unexpected assets. Build API download URLs from numeric asset IDs using https://api.github.com/repos/FormaGame/sdk/releases/assets/ID and Accept application/octet-stream. Use TLS, request identity encoding, validate HTTP status and enforce streamed byte limits even without Content-Length. Follow at most five HTTPS redirects to github.com, api.github.com or hosts under .githubusercontent.com. Never forward credentials across origins. Redact query strings. Use connection and total timeouts. Retry transient errors at most twice with backoff. Surface rate limits and authentication errors.
3. Read manifest.sig up to 1024 bytes and manifest.json up to 16384 bytes. Validate signature using pinned public keys **before parsing the manifest**. Enforce all schema and cross-field checks. Match repository, tag, channel, filename and GitHub asset size. Resolve the tag commit via GET /repos/FormaGame/sdk/commits/TAG and compare sha to source.commit on initial download. Cache the verified association for offline reuse.
4. Apply both compatibility predicates and the explicit tooling allowlist. Skip a valid signed incompatible release only during automatic selection. Fail an exact request. Never silently downgrade on a signature, schema, provenance, network or integrity error. Report the release, failing step and safe remediation. Return a distinct no-compatible-release diagnostic if exhausted.
5. Stream the ZIP to a private temporary file, enforce exact signed size and SHA-256 before opening. Verify checksums.sha256 (maximum 1024 bytes), canonical ZIP and extracted layout. Never execute SDK contents. Confirm the downloaded SDK is usable with Sdk::load before registering it. Use the [archive rules](archive.md).

## Storage and migration

Keep the current data root resolution from location(). FORMA_DATA_DIR must be absolute. Otherwise use LOCALAPPDATA/Forma on Windows, ~/Library/Application Support/Forma on macOS and XDG_DATA_HOME/forma or ~/.local/share/forma on Linux. Keep sdks.json and .forma/forma.lua compatible with existing stable registrations.

Store downloads in sdk-cache/CHANNEL/RELEASE and validated installations in sdks/CHANNEL/RELEASE under the data root. Keep the four signed assets and verified provenance in the cache. Never cache credentials. Store the exact release as installation key. Extend current() to compare selected key to installed release metadata and separately compare VERSION to API contract_version. For legacy path registrations keep the existing VERSION comparison. Avoid collisions with local paths, require explicit replacement. Existing CLI compares selected version to VERSION and its ^0.1 linker gate would reject RCs. Change both checks for explicitly selected candidates. Never merge editor libraries.

Acquire a process lock. Reverify cached assets and pinned trust before reuse. Compare installed files with validated bytes and reject changed content. Refuse a second digest for any existing release identity. Stage beside the destination, rename and atomically update sdks.json last. Recover interrupted installs by revalidating or discarding owned staging directories. Preserve the previous selection on failure. Removal must never delete a user's registered checkout. Offline mode makes zero network calls. Missing, corrupt or revoked cache fails closed. Do not replace a newer selected version with an older one without explicit version selection.

Test using a mock release API, tags in scrambled order, rc.2 versus rc.10, pagination, withdrawn releases, missing assets, redirects, revoked keys, partial downloads, offline operation, concurrent processes, interruption and rollback. Run all [vectors](fixtures/README.md). Test actual install, link, template generation and byte equality on Windows, Linux and macOS before announcing availability.

## Platform selection

Select one SDK archive solely by compatible release and channel. Never append OS or CPU suffixes or select by game platform. Windows x64 and Apple Silicon developers download identical bytes. Linux tooling uses those same bytes. The CLI's own native binary selection and the [game client target policy](../README.md) are separate concerns. SDK publication requires Ubuntu and Windows validation only. Independent macOS validation does not change installation eligibility or the schema.

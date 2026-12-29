# Manifest and resolution rules

Use [JSON Schema](manifest.schema.json) plus the cross-field constraints below. Producers and consumers must reject duplicate keys, extra fields, missing values, nulls, nonfinite numbers, booleans in numeric fields and noninteger numeric tokens for integer fields. JSON is UTF-8, no BOM. Do not depend on field ordering.

| Field | Meaning |
|---|---|
|schema|Integer 1, distribution protocol independent of package.toml and SDK versions|
|name|Literal forma-sdk|
|version|Exact release SemVer, also the immutable install identity|
|contract_version|Plain X.Y.Z from VERSION and schemas/api.json|
|channel|stable, candidate or development|
|lua|String 5.4, language family independent of embedded patch|
|compatibility.runtime|Caret followed by contract_version, matched against the targeted runtime|
|compatibility.cli|Caret range for CLI compatibility, currently ^0.1.0. Also require explicit installer support for the selected track.|
|archive.filename|forma-sdk- followed by version and .zip|
|archive.size|Exact ZIP byte length, 1 through 8388608|
|archive.sha256|64 lowercase hexadecimal characters over the ZIP bytes|
|source.repository|FormaGame/sdk|
|source.commit|40 lowercase hexadecimal Git commit ID targeted by the tag|
|source.tag|v followed by version, empty for development|

Versions have at most 96 ASCII bytes. Core numbers are unsigned 64-bit decimal without leading zeros. No build metadata. Stable releases share the contract major and minor. Release patch must be at least the contract patch. For example, release 0.1.2 packages contract 0.1.0 for runtime ^0.1.0. Sort and install by release version, and check API support using contract_version. Candidate appends -rc.N with a positive decimal N without leading zeros. Development appends -dev.0 to the supported version and is never eligible for discovery. Local simulations use HEAD as the base commit and a prospective tag. Only signed production releases claim clean tagged provenance.

## Compatibility

- Stable currently supports contract 0.1.0 and target runtime ^0.1.0. An explicit ^0.1.0 includes 0.1.2 and excludes 0.2.0. Pre-1.0 minor versions are separate lines. Use Rust semver VersionReq for both predicates. A prerelease runtime or CLI fails these plain caret ranges.
- Candidate currently targets contract 0.2.0 and runtime ^0.2.0. Match the release by exact prerelease version or explicit candidate channel. Apply compatibility to the base contract and target runtime separately. Sort rc.10 after rc.2. Never coerce a preview to stable.
- A compatible CLI version alone does not confer candidate support. Require an explicit contract allowlist in the installer. Existing CLI v0.1.2 does not implement online discovery or candidate linking. The CLI range is a tooling compatibility line. Reassess it before tagging if the first installer ships on a different minor.
- No engine installation is required. Use an explicitly selected target runtime version if provided, otherwise the CLI's default supported stable target (currently 0.1.0), or the opted-in candidate target (currently 0.2.0). An explicit conflicting target fails. Never infer verified engine availability from editor support.
- Unknown channels, unsupported schemas or unrecognized prerelease syntax cannot be installed. A future stable 0.2 requires explicit SDK promotion, installer support and coordinated native evidence.

# ZIP profile 1

The filename is forma-sdk-RELEASE.zip using the exact manifest version, without v. All entries are regular files directly under the extraction root. The following common set is mandatory.

```text
README.md
VERSION
compatibility/runtime.json
lua/library/forma.lua
schemas/api.json
specs/api.md
specs/runtime.md
```

Stable and local development add exactly these files.

```text
lua/examples/commands.lua
lua/examples/hello.lua
lua/examples/lifecycle.lua
```

Candidate adds exactly these files instead.

```text
examples/catalog/client/main.lua
examples/catalog/package.toml
examples/experience/experience.toml
examples/shop/client/main.lua
examples/shop/package.toml
```

No other names are legal. Changes to the public list require coordinated installer support. README and runtime metadata describe the selected track. No license file currently exists. Resolve licensing before external distribution.

## Encoding

Use classic single-disk ZIP, method 0 (stored), sorted by raw ASCII path ascending. Each local header immediately precedes its data. Files use UTF-8 without BOM and LF line endings. Use slash separators, DOS timestamp 1980-01-01 00:00:00, Unix creator 3, creator and minimum version 20, regular mode 0100644 shifted left 16, internal attributes 0, flags 0. No encryption, data descriptors, extras, comments, explicit directories, ZIP64, gaps, prefixes, trailing bytes or duplicate names. Standard CRC-32, compressed length equals original length. Central entries follow local order and offsets. Compare local and central fields, validate CRC and reject noncanonical encodings. See scripts/package.py archive() for the reference writer. A Rust writer may default to a different version field. Verify outputs against vectors before relying on re-encoding.

## Bounds and installation

1. Cap the entire ZIP and total content at 8 MiB. Require exactly 10 or 12 entries according to channel. Enforce lengths before allocation and while reading. Files are nonempty, maximum 4 MiB each, API JSON 1 MiB and VERSION 128 bytes.
2. Validate original entry names before any normalization or extraction. Require the exact list including case. Reject duplicates, file/directory collisions, links, devices, NUL, drive paths, absolute paths, backslashes, traversal and any alternate spelling. Some ZIP libraries collapse duplicates. Check the underlying entry count and records.
3. VERSION is exactly contract_version plus one LF. Parse API JSON rejecting duplicate keys. Require matching version and Lua 5.4, nonempty Log, Commands and Resources arrays in namespaces with string names, candidate status only for candidate. Declarations begin with the bytes `---@meta`. Never execute Lua. Require runtime JSON to equal the following mapping with no additional keys.

| Field | Value |
|---|---|
|version|contract_version|
|release|version from signed manifest|
|channel|manifest channel|
|runtime|compatibility.runtime|
|lua|5.4 string|
|environments|ordered shared, client for stable and development. Only standalone for candidate.|

4. Extract validated bytes exclusively into a fresh private staging directory on the destination filesystem. Create only allowlisted ancestors. Refuse existing paths, symlinks and Windows junctions. Never use unchecked extract-all. Flush and rename atomically under an installation lock. Keep registration unchanged on failure and remove only staging files owned by this operation.

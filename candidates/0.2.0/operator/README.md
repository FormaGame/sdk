# Operator contract 1

Use external UTF-8 JSON to match the native settings reader and preserve strict schema-1 TOML archives. [security.json](security.json) conforms to [security.schema.json](../security.schema.json). Only host startup selects this root. No archive, symlink, package file or Lua API can replace it. Reject duplicate keys, unknown fields, invalid package IDs, unknown exact capability names and out-of-range limits before activation. No wildcards. Run `python3 scripts/policy.py candidates/0.2.0/operator/security.json` from SDK root. Schema validation is followed by registry checks.

1. Check role projection, integrity, runtime range, host trust and publisher ceiling. Reject failures even for legacy. Shipping remains closed. Unknown requests reject activation. Host selects a single profile. Absent strict policy means deny all, never auto-downgrade.
2. Strict effective set = requested intersect (resource allow union active role allow) intersect trusted ceiling intersect installed role support, minus global, resource and role denies. Missing allow is empty. Explicit denies win. Unsupported optional requests yield no grant. A host-required module or grant missing blocks the selected profile before startup. No implicit optional dependency or new manifest syntax. Query optional grants with Runtime.HasCapability. Legacy grants only log, commands and resources implicitly, subject to trust, denials and compatible runtime. Reject other requests under legacy.
3. Replace a validated snapshot at the next tick barrier. Invalid reload leaves previous policy intact with an operator diagnostic. Close ingress immediately for removed grants, cancel affected work and subscriptions, drain active frames under budget, release references and restart affected dependency closure with a new generation. New grants take effect only on restart. A script cannot edit the snapshot.
4. Player policy is independent. A synchronous trusted provider evaluates exact permission and native subject on each call. Missing subject, expiry, absent provider or provider failure means false. Recheck at commit. The client can only display its own cached advisory answer.

Limits use the minimum of native ceiling, resource and role limits. Schema maxima are proposed defaults. For the entire session share 512 MiB, 4096 timers, 8192 registrations, 512 tasks and 8000 microseconds of frame work unless lowered. On listen hosts share the ceiling across both roles. Reserve space before allocation and reject with quota_exceeded. See [scheduling](../../../proposals/v1/handoffs/security.md).

## Configuration

The resource author supplies versioned rules.json and defaults.json as reviewed external companion files until role archives support a safe projection. Never embed private rules or data in public packages. Install them under config/ID/ on the operator side. Operator writes overrides.json then supplies one environment.json for the selected deployment. Only server reads server.json. Examples are in [demo.shop](config/demo.shop/rules.json). Required keys must exist after merge. All files except rules are optional. A missing schema means no declared leaves and no supplied values. Replace a whole leaf including arrays and objects. Validate each layer, never coerce. Exact positive integer versions must match. Migrate files offline as a set and restart. On validation failure retain the prior running snapshot, report layer, key and code without values.

Each dotted path has lowercase letter-led segments of letters, digits or underscore, total 1–96 bytes. No prefix collisions. Rules specify kind and visibility public or server, optional required boolean, optional public fallback, inclusive numeric min/max, string enum, or mandatory homogeneous array items kind. Nested documents use objects for intermediate segments. Apply array homogeneity at every depth, including arrays inside objects. Compare immediate element kinds exactly, including integer versus fractional number. Validate each nested array independently. Reject unknown keys, duplicate keys, null, mixed arrays, invalid Unicode and nonportable values. Enforce portable limits over the final flat snapshot. Safe numeric magnitude is at most 9007199254740991. No credentials or usable secret references. A future authority-only vault maps operator aliases independently.

| Input | Config.Get | Config.Has |
|---|---|---|
|Absent or hidden without fallback|missing_key|false|
|Absent or hidden with portable fallback|fresh fallback, never validate against a hidden rule|false|
|Visible declared key with invalid fallback type|type_mismatch even if present|membership only|
|Present false, zero or empty string|exact stored value|true|
|Invalid dotted path|invalid_arguments|invalid_arguments|

Validate portability before fallback use. Reject invalid payloads with invalid_payload and violated visible constraints with invalid_arguments. Do not expose server-only names through enumeration, diagnostics or different fallback behaviour. A client receives only the public projection. Config reload requires validated restart.

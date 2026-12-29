# SDK input tree

The generator merges foundation.json, compatibility, schemas, platform registries, requirements, bridge methods, conformance cases, examples and handoff work packages. Edit these inputs. The generated directory contains derived projections, including the exact ID inventory and the reconciliation of 34 working calls. Root schemas/api.json and lua/library/forma.lua mirror the public outputs.

Read [framework](handoffs/framework.md), [security](handoffs/security.md), [foundation](handoffs/foundation.md), [implementation](specs/implementation.md), [examples](examples/README.md) and [native verification](conformance/native.md). The public fingerprint uses the named schema set in scripts/framework.py, sorted object keys, compact UTF-8 JSON, array order preserved and SHA-256. It excludes support evidence and example/test annotations. The signed archive digest covers the complete shipped files.

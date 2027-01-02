# 09D coordinated adoption · Framework 1.0.0

**Pending integration.** The sole target is the SDK fingerprint in compatibility/fingerprint.sha256. Verify it from the normalized public set. See [exact migration record](09D-migration.json) and [consumer tasks](09D-consumers.json). The [deployment specification](../contract/v1/server/deployment.md) is normative alongside server, admission, package, consent and diagnostics specifications.

09C on Windows used 988ffbcdd1e26da08e65daed478978c9e800847100c18da7ac03aed13e4504ac. S28–S35 at de066db603fbfe3a9a097a3e1b3176c5526a5ae7 used ee30f0787fd32fdddc9c70efd1b9ef684b9ac1914a7e15cf08d2007b71b699dd. Both are historical evidence only. The 09C one-PC acceptance, manual engineering install, unavailable public identity and download infrastructure, and outstanding two-PC validation remain separate. Retain 09A dashboard and 09B supervision fixes. Never migrate by copying a fingerprint into an existing binary.

## Implementation matrix

Status describes SDK coverage before this change. A complete contract still requires independent consumer evidence.

| Area | Prior coverage | 09D authority and adoption | External prerequisite |
|---|---|---|---|
| Framework compatibility | Complete | Public map, runtime and server compatibility, regenerate all pins together | Matching builds |
| SDK distribution | Complete | Existing signed ZIP, exact entries, 09D lock, CLI installation | Production signer and delivery |
| Project discovery | Partial | One canonical root, one experience.toml or forma.toml, localDevelopment preflight | Trusted installed inventory |
| Experience manifest | Complete | CLI schema 1 roots and sources, recipe materialization | None |
| Package manifest | Complete | package.toml, exact SemVer and role projections unchanged | CLI resolver |
| Resource manifest | Complete | package.type resource, no alternate manifest | Native loader |
| Server profiles | Complete | server.toml, operator files, installed resources, validated import | Native lease |
| Artifact verification | Partial | Signed server and SDK artifacts retained, inventory matches approved Manager and CLI builds | Installer signatures and platform verification |
| Dependencies | Complete | CLI SemVer and server ordering, exact recipe graph | Registry or approved local material |
| Lockfiles | Complete | forma.lock schema 1, frozen install and separate evidence locks | None |
| Recipes | Missing | recipe schema, exact solver, settings and detached proof | Trusted catalog for remote sources |
| Package configuration | Partial | settings sidecar lowers to operator policy and Config API | Manager renderer, backend vault |
| Provisioning | Missing | inventory, plan, progress, result, atomic recovery | Installer, authenticated hosted backend |
| Client content | Partial | Signed content, optional closure, resumable staging and approval binding | HTTPS, authenticated session, publisher proofs |
| Permissions | Complete | Existing role intersections, local approval and revocation | Native enforcement |
| Identity and admission | Complete in S28–S35 | Verified mode, moderation, admission.1, generation checks | Provider onboarding and account service |
| Development sessions | Partial | Local selection, explicit launch and IPC consent, diagnostics.v2.1 | Shipping build support |
| Runtime capabilities | Complete declarations | Preserve call, role and grant checks, blocked cells remain blocked | Native build evidence |
| Server control | Complete | Serial management 1 with opt-in admission extension | Supervisor and process identity |
| Publisher trust | Complete rules | Exact ID assignment, independent role proofs and recipe trust | Approved key registry, revocation service |

## Migration in dependency order

1. **SDK owners.** Review the exact source patch, then build from the agreed clean revision for durable adoption. Use scripts/server.py lock on that clean build. Verify signed assets before extraction, compare the descriptor map and every archive path and digest with the migration record. Its historicalComparison arrays list added, removed and byte-changed paths against bb54f37 and de066db. No removed paths. The archive has 118 entries and 31 public descriptors. The added deployment schemas are recipe, settings, inventory, plan, progress, result and localDevelopment. Replace serverRules and server.content. From 09C also replace api, bindings, server.server, server.control and add server.moderation, server.providers and server.publisher. Regenerate LuaLS, WebUI, runtime and server compatibility, proofs, fixture transcripts and schema lists from source. Keep SDK fixture keys out of production.
2. **CLI.** Replace src/developer/sdk/archive.rs exact path set, public map, compatibility/server.json expected schema list and source mapping as one unit. Update independent archive and descriptor pins, source verifier, fixture locks and tests. Normalize bindings.types to ../schemas/api.json and hash recursively sorted compact UTF-8 JSON with the SDK implementation. Preserve strict rejection of extras. Install into an empty cache, link, check, build, verify frozen Voting, then implement discovery and transactional provisioning via the library. Validate operator files and each package role. Retain FIFO control.guard, supervisor.lock and native lease boundaries. Bind admission.1 only when advertised. A partial map produces a different digest even for correct source.
3. **Unreal and Packs, after pins agree.** Regenerate native tables and signatures including optional trailing Connections.Defer and Connections.Decide parameters. Apply every S28–S35 item carried in the JSON checklist. Rebuild client and dedicated binaries, signed manifests and approved provider inventory. Recheck local identity and verified-only restrictions, moderation migration and control generation. Preserve direct native profile launch, installed resources requirement, lease ownership and graceful shutdown. Enforce optional download closure, publisher isolation, local approvals and developer separation. Packs regenerate experience sources, locks, full and split proofs, server.toml hashes and Voting settings under matching SDK and CLI. Reverify exact owner assignments, atomic votes, denial, cleanup and grant loss. Never ship the SDK with player content.
4. **Manager.** Pin the updated CLI library and component manifests, refresh OpenAPI and generated clients. Use authenticated backend operations for catalog review, credential slots, settings, import, plan, approval and recovery. Keep actor and profile roles, conflict responses, unsupported actions, redaction and independent readiness. No direct native data edits. Test browser-only provisioning, transport loss, rollback and restart.
5. **Acceptance.** Require one signed and independently pinned build set, exact IDs and protocol negotiation, clean extraction on both platforms, old and mixed input rejection, frozen recipe installs and atomic failure recovery. Reissue integration.lock.json with producer revisions, engine and platform IDs, refresh 06, 10 and 22 evidence and resolve blocked applicable cells before credit. Repeat 09C on fresh Shipping and Development builds including two separate PCs, verified identity, consent denial, reconnect, cache corruption, publisher rotation, failed reload, admission and Voting. Check standalone and player-hosted isolation separately. No inherited execution credit. Public release additionally needs real signing, hosting and service approvals.

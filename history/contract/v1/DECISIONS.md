# Scope and open decisions

Use a namespace plus opaque token model. Objects merge into Entities to share ownership and replication. A general Subscriptions.Unsubscribe handles long-lived streams while Events.Off remains a focused convenience. Attachment, appearance and animation operate on the same entity or participant identities. Local Events never double as network messages. Network.On is the single receiving boundary for posts and requests. Only clients initiate application RPC in this scope. Server prompts use explicit paired topics to avoid trusting a response as authority. Server-side execution is a prerequisite for multiplayer mutations. Config stays outside split packages. No native arbitrary database, code loading, filesystem, third-party web navigation or unrestricted texture URLs. Inventory, money, whitelisting rules and scoring belong to resources or providers.

Mandatory offline profile includes core lifecycle, commands, local services, players and characters, input, cameras, world, interactions, local UI, storage and cooked built-ins. Multiplayer profile additionally requires isolated server runner, transport, replication and admission policy. Named modules in compatibility/features.json other than core are separately advertised. Optional features can be absent in offline builds. Catalog packaging, distribution and verification are release tooling gates. Managed identity, voice, queues and inter-server travel are service integrations outside the offline release gate.

| Question awaiting evidence | Recommended decision | Fallback and owner |
|---|---|---|
|Can packaged builds enforce instruction and allocation budgets?|Instrument VM and allocator before any strict resource runs|Disable strict execution until native isolation works, Windows|
|Can the server own independent states in listen mode?|Separate states and role queues in one process|Separate dedicated process for multiplayer, Windows|
|Can signed external catalogs mount on every platform?|Cook to exact ABI and platform|Built-ins only on unsupported targets, Mod Kit|
|Can pages be isolated and reliably torn down?|Private origin and partition per view|Disable web module, retain native UI, Windows|
|Can a ledger coordinate ownership across hosts?|Durable transfer journal and single writer lease|Disable transfer without coordinator, services|
|Which current calls are actually bound?|Run a fresh inventory and fixtures against the Windows commit|Keep pending until evidence arrives, SDK|
|Are quota defaults viable at scale?|Profile 100 resources under load before freezing|Lower advertised concurrency before relaxing security, Windows|

## Review amendments

[Extension rationale](specs/expansion.md) covers service boundaries, readiness, grouped actions and authoring. [Experience analysis](specs/gaps.md) records use cases and deferrals. Keep published events out of synchronous local dispatch to avoid re-entry across arbitrary states. Reserve task cancellation in 0.2 for adapter verification instead of adding a second public task producer. Use a projected candidate instead of copying schemas so a signature edit changes all targets consistently. Preserve native startup timing to avoid exposing half-initialized providers. Source observations for the legacy build stay in the separate native inventory. Proposal statuses describe evidence for target behaviour across roles.

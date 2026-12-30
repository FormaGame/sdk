# Developer feedback for IPC 2

The optional profile is `diagnostics.v2.1`. Its [closed additional bodies](diagnostics.schema.json) and [ordered transcript](diagnostics.exchange.json) travel alongside the reviewed SDK. The transcript's sender and frame wrapper is test data. Send only the frame. The sidecar digest is independently pinned in the engineering lock. Leave the reviewed SDK fingerprint, base v2 hello, consent and manifest untouched.

## Negotiation and transport

Both producers must independently advertise this exact profile and schema digest in trusted launch metadata. The launcher selects it only on mutual agreement for IPC 2 and binds that decision to the inherited authenticated launch described in the [base protocol](README.md). If either end lacks that mechanism, stay on base IPC 2. An unsupported mandatory profile fails before launch. Never infer support from an SDK version, accept a project declaration, add fields to hello, or probe an unnegotiated stream. IPC 1 keeps its own agreement. Roll out matching client and CLI pins together. A future incompatible profile requires a new name, digest and explicit mutual selection.

Use strict base framing and limits, including separate contiguous sequence numbers shared by control and feedback in each direction. Additional frames have an 8192-byte JSON ceiling. Never reuse sequence numbers or skip a number for a dropped log. No diagnostics before session.ready or after session.stop, revocation, failure, timeout or disconnect. Close on malformed frames, unknown methods, wrong direction, session mismatch, stale generations or replay. Stop work and purge queued data immediately on trust loss.

## Subscription and direction

Reuse the existing logs.subscribe request and result bodies in the IPC 2 envelope. CLI sends minimum severity and at most 32 distinct exact visible resource IDs. Empty resources unsubscribes. Runtime replies once with accepted. No concurrent control requests. A rejected update preserves the existing subscription. On acceptance replace it atomically, clear queued logs and counters, then send runtime.compatibility once before any new data for a nonempty set. Include runtime, contract, engine, active role, loaded features and the full SDK fingerprint. Refuse mixed contracts. Project code cannot grant subscriptions. No historical log replay.

Only runtime sends the following events. Scope them to the current approved folder, role and resource set. They can interleave with inspect and reload. Commit order determines delivery.

- resource.started carries the committed generation and checksum. resource.stopped reports that generation in stopped state. Never deliver a retired generation again.
- resource.log carries the generation, severity, sanitized UTF-8 message of at most 512 Unicode scalars and a count of discarded logs since the prior emission. Apply info, warn and error thresholds in ascending order. No suppression of lifecycle or errors by the log filter.
- resource.error uses callback_error for Lua execution, error for startup Lua failure and dependency_failed for a failed dependency. Report the attempted generation. Use dependency value none and one to sixteen package-relative Lua locations for script faults, innermost first. File names are limited to 192 characters under shared, client or server with positive one-based lines. A dependency failure uses its exact permitted dependency ID and may have an empty stack. Omit hidden dependency details by returning only a sanitized control failure when visibility is insufficient.
- Keep the original inspect and reload responses even without a subscription. resource.reloaded commits the increased generation and installed checksum. resource.failed leaves the old generation and lock active. During failed staging report the attempt without retiring the active generation. Never emit an extra terminal response or send a diagnostic as an approval.

## Privacy and overload

The native source must remove secrets, credentials, request bodies, absolute paths, command arguments, IDs outside the allowed scope and user text containing personal information before enqueue. Prefer reviewed templates and safe scalar fields. Replace unsafe text with a constant redaction marker or discard it. Never trust Lua formatting or send raw tracebacks. Enforce the same limits in the CLI, escape terminal formatting and never persist an unfiltered stream. Receiver checks are defense in depth. Do not infer privacy from a pattern match.

Use a nonblocking FIFO with at most 128 log bodies and 65536 framed body bytes per subscription, before envelopes. Evict oldest logs first, count drops and insert the count on the next emitted log. Reserve the remainder of the base 1 MiB queue for control, errors and lifecycle. Assign sequence numbers only when serializing. Never drop a control response, lifecycle event or diagnostic error silently. If those queues cannot drain within the bound, terminate the developer stream and discard pending data. The game continues independently. Reset subscription state on disconnect.

Run python3 scripts/feedback.py --check and the feedback tests on both producer builds. Test actual transport and redaction using the gate 10 Shipping runner before enabling the profile.

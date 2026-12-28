# Proposed page bridge

Inject frozen window.forma before local entry scripts run. Ship the [TypeScript declaration](../generated/forma.d.ts) alongside developer docs only. Vanilla JavaScript and React, Vue, Angular and Svelte can subscribe on mount and invoke returned disposers on unmount. No package manager or framework needed. See [shop](../examples/store/ui/shop.js).

```js
const dispose = window.forma.on("stock", ({count}) => {
  document.querySelector("output").textContent = String(count)
})
window.forma.handle("selection", () => ({
  success: true, code: "ok", message: "", data: {sku: "cap"}
}))
window.forma.post("ready", {})
// Call dispose() before removing the component.
```

One isolated process context, storage partition and unguessable forma-ui origin per resource generation and view. Only the declared ui/ entry and role-approved relative subresources from that package load. Reject traversal after decoding, redirects, network requests, mixed origins, frames, popups, downloads, eval, inline script, native navigation, OS and filesystem access. CSP default none, allow only self scripts, styles, images and fonts. Validate main-frame origin and native view ID on every message. Expose no raw bindings, cross-view addressing or ambient privileges.

Require host allowlist per topic, direction, mode and payload shape. Validate portable copies both ways, 16 KiB per envelope, 30 messages/s per surface, 32 queued before page ready and 8 in-flight requests. FIFO enqueue after document load. Reject duplicate request handlers. post maps to WebUI.On, Send to all page on listeners in registration order. Ignore post results. request maps to WebUI.On, Lua Request to handle. Host assigns correlation IDs. First valid response wins. Resolve request Promise with result including timeout after five seconds, unavailable on missing handler, callback_error on exception, cancelled on close. Ignore late responses. Invalid post throws TypeError before enqueue. Reject unknown topics and malformed request data with invalid_arguments. Validate application fields again on the server.

Create yields a hidden token, visible after Open. Acquire focus exclusively until close, escape, blur or stop. Hide on escape. Close retains listeners, Destroy revokes origin, clears storage, removes handlers and releases graphics. Explicit UI.Destroy requires ui.create for all three kinds. Automatic cleanup is unconditional. Test an invalid origin, oversized payload, reload during request and competing focus in editor and packaged client.

## Readiness and focus

See [the bridge lab](../bridge/examples/README.md). Create returns a loading handle. Bind allowlisted routes immediately. Queue OnReady once after local scripts and document load, before draining outbound posts. Late registrations receive the same notification next turn. Navigation error or a ten-second load timeout tears down the surface, cancels requests with unavailable and writes one resource diagnostic. No implicit navigation retries. On restart allocate a new origin and discard old correlation IDs. Browser tools require explicit operator enablement in isolated development builds, with no remote debugging or production inspection.

Render passive HUD below focused pages, protected native dialogs above them and system UI last. Serialize Open by game-thread sequence. The first focus acquisition wins. Return conflict without showing the losing modal. Within a layer use last successful Open on top. System interruption suspends focus. Restore the last live eligible owner after system UI closes. Escape closes only the top dismissible view. Cursor requests end on blur. Screen.GetMetrics emits physical size and scale on demand. Reflow via browser resize and devicePixelRatio, never trust pixels for hit authorization. All page callbacks are disposable. See tests/bridge.ts for typed topic maps. Types provide authoring hints. Native validation still checks every message.

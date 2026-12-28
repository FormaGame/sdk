# 0.2.0 standalone candidate

Unreleased. Keep root VERSION at 0.1.0. Run `python3 scripts/generate.py --target candidate-0.2.0 --check --luac luac5.4`. Use generated/lua alone in a scratch LuaLS workspace. See the [reference](generated/reference.md), [excluded calls](generated/deferred.json), [scenarios](conformance/README.md) and [Windows prompt](handoffs/claude-code.md).

The generator starts with audited 0.1 signatures, adds candidate-only command metadata and 0.2 operations, walks callbacks, records, enums, aliases, handles and overloads transitively and narrows roles to standalone. Only core is required. Tasks.Cancel is included to test cancellation plumbing using the native adapter's pending job. No ordinary script can manufacture a task yet. Debug.Trace is development-only. Existing native signatures and native execution evidence are separate from this target.

## Test the cooperating packages

Copy examples into a scratch directory. Validate catalog and shop with `forma validate catalog` and `forma validate shop`. Run `forma build catalog` and `forma build shop`. In experience run `forma install --offline`, `forma tree` and `forma install --frozen`. These are metadata and packaging tests today.

For the future Windows host select this experience with the operator directory as its trusted external policy root. Configure the standalone actor provider to allow demo.shop.view. Expect demo.catalog first, then "Shop starting". Run /quote. The public default boots is overridden by cap. Expect "cap costs 10", "Quote displayed", then "Quote expired" at the first tick at or after 500 ms. Repeat before expiry to replace the timer. Deny demo.shop.view and expect permission_denied without events or timers. Remove the provider edge in a disposable copy and expect dependency_failed on lookup. Restart the provider while a quote is live. Expect "Shop closed", no late expiry and one new command after dependency restart. See [policy and configuration](operator/README.md).

## Validation scope

The token scanner checks direct calls and simple local function aliases, nested argument counts, dot syntax and common multiple-assignment errors. It skips comments and strings. It cannot resolve arbitrary table lookups, shadowing, branch reachability, dynamic names or result types. Manifest checks cover recognized calls. Run Lua 5.4 syntax checks, typed editor checks and actual host tests separately. See [readiness](STATUS.md) and [the combined Windows specification](generated/windows.md).

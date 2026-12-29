# Your first Forma resource

**Today** use SDK 0.1.0 with a compatible local development client. [Source evidence](../specs/native-compatibility.md) describes its restrictions. **Next** try [the standalone candidate](../candidates/0.2.0/README.md) in a separate editor folder. **Future** calls in [the proposal](../proposals/v1/README.md) are designs.

For a published SDK use `forma sdk install` with a CLI that supports signed releases. The reviewed CLI automatically links supported projects. To test a local checkout and verify the link explicitly, put the CLI on PATH and run these commands beside the SDK directory.

```sh
forma sdk install --path ../forma-sdk
forma new hello --namespace demo --template command
cd hello
forma sdk link
forma validate .
forma check
forma build .
forma inspect dist/demo.hello-1.0.0.forma
```

Use VS Code with LuaLS. The linked declarations are under .forma and must stay outside scripts. Check the actual version in package.toml for the archive name. Look at [command registration](../lua/examples/hello.lua). Register during loading and return one result from the handler. Create a sibling playground with experience.toml containing the following text.

```toml
schema = 1
[dependencies]
"demo.hello" = "^1.0.0"
[sources]
"demo.hello" = "../hello"
```

From playground run `forma install --offline`, then `forma tree` and `forma install --frozen`. Launch a compatible Development client with a single quoted argument `-FormaExperience=<absolute playground directory>`. Verify the registered command and inspect /dev resources errors. You need a cooked map for graphical content, no engine editor for writing Lua.

## Follow the examples

- [Migration, conventions and troubleshooting](migration.md) and [ownership and security](ownership.md).
- Candidate [shop command](../candidates/0.2.0/examples/shop/client/main.lua) reads configuration, checks permissions, calls another package, emits an event and schedules expiry. [Provider](../candidates/0.2.0/examples/catalog/client/main.lua) shows the other side.
- Future [publication](../proposals/v1/specs/expansion.md), [seat interaction](../proposals/v1/examples/13-seating.lua), [interfaces](../proposals/v1/bridge/examples/README.md) and [saving values](../proposals/v1/examples/storage.lua) require their respective modules.

## Upcoming automatic installation

Once the corresponding CLI and a compatible signed release are available, use `forma sdk install` then `forma sdk link` in your project. Until then keep using the local path workflow above. Candidate selection will require explicit opt-in. See [distribution](../distribution/README.md).

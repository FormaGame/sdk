# Local verification

Use Python 3.9+, Node, Git, Lua 5.4 and TypeScript 5.9.3. Edit the contract inputs. Regenerate with python3 scripts/consent.py, python3 scripts/development.py and python3 scripts/generate.py. Review every public delta against the parity and working fixtures. Keep execution evidence separate.

```sh
python3 scripts/preflight.py validation
python3 scripts/feedback.py --check
python3 scripts/generate.py --check --luac luac5.4
python3 scripts/development.py --check
python3 scripts/consent.py --check
python3 scripts/policy.py fixtures/operator/security.json
python3 scripts/runtime_contract.py
python3 scripts/package.py --check
python3 -m unittest discover -s tests
for suite in examples creator expansion shop framework hud rollback; do lua5.4 tests/$suite.lua; done
tsc --strict --noEmit --target es2020 --moduleResolution node --allowJs --checkJs tests/bridge.ts contract/v1/generated/forma.d.ts contract/v1/examples/store/ui/shop.js contract/v1/examples/phone-webui/ui/phone.ts
ruby tests/workflows.rb
```

The local build creates dist/framework/1.0.0 using a public fixture signer. Never install that key as a trusted release key. Native observations and external CLI tests require separate executables. See the linked handoffs in README.md. Keep history outside generation and CI discovery.

For isolated test extraction only, run the following after the package check. The destination must be new.

```sh
python3 scripts/package.py --verify dist/framework/1.0.0 --fixture --public-key "$(cat distribution/fixtures/public.key)" --extract dist/inspect-1.0.0
```

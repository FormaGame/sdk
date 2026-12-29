# CLI installer vectors

From a FormaGame/sdk checkout with Python 3.9+, Node 20+ and Git run:

```sh
python3 scripts/release_fixtures.py --output dist/fixtures
python3 scripts/package.py --verify dist/fixtures/stable --fixture --public-key "$(cat dist/fixtures/public.key)"
python3 scripts/package.py --verify dist/fixtures/candidate --fixture --public-key "$(cat dist/fixtures/public.key)"
```

PowerShell from SDK root:

```powershell
python scripts/release_fixtures.py --output dist/fixtures
python scripts/package.py --verify dist/fixtures/stable --fixture --public-key (Get-Content dist/fixtures/public.key)
$env:FORMA_SDK_FIXTURES = (Resolve-Path dist/fixtures).Path
```

For Rust integration tests set FORMA_SDK_FIXTURES to this absolute directory and run `cargo test --locked` from FormaGame/cli after implementing the tests. On Unix with sibling checkouts use `FORMA_SDK_FIXTURES="$PWD/dist/fixtures" cargo test --locked --manifest-path ../forma-cli/Cargo.toml` from SDK root. This variable belongs exclusively to test code. Supply each named directory as a four-asset mocked release, derive tag and prerelease from the test case, and mock commit lookup with the SDK checkout HEAD. The valid vectors contain the real public archives. The signing key is reproducible and public. The key ID and public key must never be accepted in a production build.

Read index.json as a map of case directory to expected result. For a CLI on 0.1.2 with both contract lines enabled in tests:

| Cases | Expected |
|---|---|
|stable|Accept stable, install, link, compare annotations|
|stable-patch|Select release 0.1.2 ahead of 0.1.0. Check VERSION and API against contract 0.1.0 and retain runtime ^0.1.0.|
|candidate|Skip by default, accept only with explicit opt-in targeting 0.2.0. VERSION is 0.2.0, release is 0.2.0-rc.1|
|bad-signature|Reject the detached signature before interpreting JSON|
|bad-checksum, bad-size|Reject archive digest or length despite matching diagnostic checksums|
|unsupported|Reject 9.0.0 at contract selection before fetching ZIP|
|runtime|Reject ^9.0.0 runtime inconsistent with the base contract|
|cli|Structurally valid signed manifest, incompatible CLI range ^9.0.0|
|schema|Reject signed unknown schema|
|missing-file, invalid-version, version-mismatch|Reject absent declarations, malformed VERSION or contract disagreement|
|unsafe-path, backslash, absolute, extra, duplicate|Reject all before extraction. Verify no file outside staging changes.|

Every negative case except bad-signature has a real test signature over its supplied bytes. Archive mutation vectors have recomputed digests and lengths. The package verifier checks structural integrity independently of CLI version selection. Do not use it as a replacement for the installer.

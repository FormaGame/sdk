# Signing profile 1

Use Ed25519 (pure EdDSA, no prehash or context). Sign the entire original manifest.json byte string exactly once, including its final LF. Never reserialize, prepend a prefix, or sign the hex digest. The producer emits sorted, two-space indented JSON. Formatting is authenticated. The detached JSON envelope follows the CLI signing.rs field names. Its .forma domain-separated message builder is specific to game packages.

| manifest.sig field | Required value |
|---|---|
|schema|Integer 1|
|algorithm|Ed25519|
|key_id|Lowercase hexadecimal SHA-256 of the raw 32-byte public key|
|signature|64 raw signature bytes encoded with standard padded RFC 4648 Base64|

Reject duplicate and extra fields, noncanonical Base64 and unknown algorithms. Pin trusted SDK keys in the CLI as 32 raw bytes or their standard padded Base64 representation. Never retrieve trust from assets, a manifest URL, CLI package signing keys or ambient configuration. Use ring::signature::UnparsedPublicKey with ED25519 on the untouched manifest bytes. Verify before parsing the manifest. Fail closed on missing, revoked, unknown or mismatched keys and invalid signatures. Enforce key scopes by repository and permitted release channels. Check the ZIP against the authenticated size and digest.

checksums.sha256 lists ZIP, manifest.json and manifest.sig in ascending ASCII filename order. Each line is lowercase SHA-256, two spaces, filename and LF. Require the exact three lines. This file assists diagnostics and cannot authorize content.

## Production setup

Use the protected GitHub environment **sdk-release**. Restrict deployments to reviewed protected version tags, require independent approval and disable self-review. Restrict tag creation and modification. Review the tagged scripts and workflow before approval. Grant no pull request access to this environment.

1. Generate a dedicated Ed25519 key in a secure offline environment. Store the private key in an encrypted key vault with restricted recovery. The signing input is unencrypted PKCS#8 DER encoded as single-line standard padded Base64. Import only through a secure secret input. Never echo, paste into source, print to CI logs or pass the private value as a command argument.
2. Set environment secret **SDK_SIGNING_KEY** to this value. Set environment variable **SDK_SIGNING_PUBLIC_KEY** to Base64 of the raw 32-byte public key (exclude SPKI headers). Independently confirm its SHA-256 ID with the CLI maintainer. Configure the CLI trust store before tagging. The production signer checks the derived public key and refuses the fixture key. The GitHub workflow uses the built-in token only for release management.
3. Example on a secured offline Unix machine with OpenSSL 3 and GitHub CLI, from an empty private directory outside any checkout. The secret is piped directly. The public value can be shared. Never enable shell tracing.

```sh
umask 077
set -e -o pipefail
openssl genpkey -algorithm Ed25519 -aes-256-cbc -out sdk-encrypted.pem
openssl pkey -in sdk-encrypted.pem -pubout -outform DER | tail -c 32 | openssl base64 -A
openssl pkcs8 -topk8 -in sdk-encrypted.pem -nocrypt -outform DER | openssl base64 -A | gh secret set SDK_SIGNING_KEY --repo FormaGame/sdk --env sdk-release
```

Use an approved secure transfer station for the GitHub step if generation is air-gapped. Keep the encrypted backup separate from the passphrase.

## Rotation

Distribute the replacement public key in a trusted CLI update before signing with it. Allow an overlap period, switch the environment key pair together and confirm a dry verification against the pinned replacement. Retain old keys only for authorized historical versions. In compromise, stop publication, revoke the key in the CLI, withdraw affected versions, invalidate cached trust and require a trusted CLI update. Never replace bytes under an old version. Offline clients cannot discover new revocations.

The [fixture key](fixtures/public.key) and deterministic test signing input are public. Hard-deny key ID `b600306cfa76723fdec395e53a9b3d9fdb78b1e2d7a23c32fcbcd2dc6d0c4092` in production. Only a test-only verifier may opt in. See [test vectors](fixtures/README.md).

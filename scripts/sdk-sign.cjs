// The SDK signs the original manifest bytes. Never accept a key from a release asset.
const crypto = require("node:crypto")
const fs = require("node:fs")
const [mode, pinned, signature] = process.argv.slice(2)
const bytes = fs.readFileSync(0)
function decode(text, length) {
  const b = Buffer.from(text, "base64")
  if (b.toString("base64") !== text || (length && b.length !== length)) throw Error()
  return b
}
function raw(key) {
  return Buffer.from(key.export({format:"jwk"}).x, "base64url").toString("base64")
}
try {
  // Public, deliberately reproducible fixture seed. Never use for distribution.
  const fixture = crypto.createPrivateKey({
    key:Buffer.concat([Buffer.from("302e020100300506032b657004220420","hex"),Buffer.alloc(32,42)]),
    type:"pkcs8",format:"der"
  })
  const testPublic = raw(crypto.createPublicKey(fixture))
  if (mode === "verify") {
    const key = crypto.createPublicKey({format:"jwk",key:{
      kty:"OKP",crv:"Ed25519",x:decode(pinned,32).toString("base64url")
    }})
    if (!crypto.verify(null,bytes,key,decode(signature,64))) throw Error()
  } else {
    const key = mode === "fixture" ? fixture : crypto.createPrivateKey({
      key:decode(process.env.SDK_SIGNING_KEY),type:"pkcs8",format:"der"
    })
    const pub = raw(crypto.createPublicKey(key))
    if (key.asymmetricKeyType !== "ed25519" || (mode !== "fixture" &&
        (mode !== "release" || pub !== pinned || pub === testPublic))) throw Error()
    process.stdout.write(pub+" "+crypto.sign(null,bytes,key).toString("base64"))
  }
} catch {
  console.error("SDK signing or verification failed")
  process.exitCode = 1
}

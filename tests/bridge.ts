import type {FormaBridge} from "../proposals/v1/generated/forma"
type Shop = { buy: { input: {sku: string}, output: {receipt: number} } }
declare const bridge: FormaBridge<Shop>
bridge.request("buy",{sku:"cap"}).then(r => { if (r.success) r.data?.receipt.toFixed() })
// @ts-expect-error malformed client payload
bridge.post("buy",{price:0})
// @ts-expect-error unknown route
bridge.post("admin",{})

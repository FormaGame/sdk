/** Proposed host injection for trusted packaged pages only. */
export type Payload = string | number | boolean | Payload[] | { [key: string]: Payload }
export type Result =
  | { success: true, code: "ok", message: string, data?: Payload[] | { [key: string]: Payload } }
  | { success: false, code: string, message: string, data?: never }
export interface FormaBridge {
  post(topic: string, payload: Payload): void
  request(topic: string, payload: Payload): Promise<Result>
  on(topic: string, listener: (payload: Payload) => void): () => void
  handle(topic: string, listener: (payload: Payload) => Result | Promise<Result>): () => void
}
declare global {
  interface Window { readonly forma: FormaBridge }
}

/** Proposed host injection for trusted packaged pages only. */
export type Payload = string | number | boolean | Payload[] | { [key: string]: Payload }
export type Data = Payload[] | { [key: string]: Payload }
export type Result<T extends Data = Data> =
  | { success: true, code: "ok", message: string, data?: T }
  | { success: false, code: string, message: string, data?: never }
export type Routes = Record<string, {input: Payload, output: Data}>
export interface FormaBridge<R extends Routes = Routes> {
  post<K extends keyof R & string>(topic: K, payload: R[K]['input']): void
  request<K extends keyof R & string>(topic: K, payload: R[K]['input']): Promise<Result<R[K]['output']>>
  on<K extends keyof R & string>(topic: K, listener: (payload: R[K]['input']) => void): () => void
  handle<K extends keyof R & string>(topic: K, listener: (payload: R[K]['input']) => Result<R[K]['output']> | Promise<Result<R[K]['output']>>): () => void
}
declare global {
  interface Window { readonly forma: FormaBridge }
}

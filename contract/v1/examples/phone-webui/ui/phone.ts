import type { FormaBridge } from "../../../generated/forma";

export type PhoneRoutes = {
  "phone.sendSms": { input: { to: string; body: string }; output: {} };
  "phone.inbox": { input: { from: string; body: string }; output: {} };
};

export function mountPhone(bridge: FormaBridge<PhoneRoutes> = window.forma as FormaBridge<PhoneRoutes>): () => void {
  if (!bridge) return () => {};
  const status = document.getElementById("status");
  const button = document.getElementById("send");
  let active = true;
  const show = (message: string) => {
    if (active && status) status.textContent = message;
  };
  const send = async () => {
    const to = document.querySelector<HTMLInputElement>("#to")?.value ?? "";
    const body = document.querySelector<HTMLInputElement>("#body")?.value ?? "";
    try {
      const result = await bridge.request("phone.sendSms", { to, body }, { timeoutMs: 5000 });
      show(result.success ? "Queued" : "Failed: " + result.code);
    } catch {
      show("Request failed");
    }
  };
  const subscriptions = [
    bridge.onReady(() => show("Online")),
    bridge.onError(error => show("Error: " + error.code)),
    bridge.on("phone.inbox", msg => show("From " + msg.from + ": " + msg.body))
  ];
  const stop = () => {
    if (!active) return;
    active = false;
    button?.removeEventListener("click", send);
    for (const dispose of subscriptions.splice(0)) dispose();
  };
  subscriptions.push(bridge.onShutdown(stop));
  button?.addEventListener("click", send);
  return stop;
}

if (typeof document !== "undefined") mountPhone();

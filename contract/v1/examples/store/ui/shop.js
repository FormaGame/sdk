const output = document.querySelector("output")
if (!output) throw new Error("Missing receipt panel")
window.forma.on("receipt", reply => {
  if (typeof reply === "object" && !Array.isArray(reply) && typeof reply.message === "string") {
    output.textContent = reply.message
  }
})
for (const button of document.querySelectorAll("button")) {
  button.onclick = async () => {
    const result = await window.forma.request("buy", {sku: button.value})
    output.textContent = result.success ? "Processing" : result.message
  }
}

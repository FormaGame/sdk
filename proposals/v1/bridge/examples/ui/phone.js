const dispose = window.forma.handle("clock", () => ({
  success: true, code: "ok", message: "", data: {time: new Date().toISOString()}
}))
window.addEventListener("pagehide", dispose, {once: true})
document.querySelector("button").onclick = async () => {
  const r = await window.forma.request("contact", {id: "desk"})
  document.querySelector("output").textContent = r.success ? r.data.extension : r.message
}

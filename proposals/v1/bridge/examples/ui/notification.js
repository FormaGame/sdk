const unsubscribe = window.forma.on("notice", ({text}) => {
  if (typeof text === "string") document.querySelector("output").textContent = text
})
window.addEventListener("pagehide", unsubscribe, {once: true})

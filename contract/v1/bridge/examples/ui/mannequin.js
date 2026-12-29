for (const button of document.querySelectorAll("button")) {
  button.onclick = async () => {
    const r = await window.forma.request("tint", {color: button.value})
    document.querySelector("output").textContent = r.success ? "Preview updated" : r.message
  }
}

import {createApp, h, onMounted, onUnmounted, ref} from "vue"
createApp({
  setup() {
    const items = ref([])
    let off
    onMounted(() => {
      off = window.forma.on("items", payload => {
        if (Array.isArray(payload.items) && payload.items.every(x => typeof x === "string")) {
          items.value = payload.items
        }
      })
    })
    onUnmounted(() => off?.())
    return () => h("ul", items.value.map(item => h("li", item)))
  }
}).mount("#app")

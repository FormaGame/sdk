-- Presentation provider. Native targeting stays active while the default prompt is hidden.
local lease
local function clear()
    if lease then Forma.Subscriptions.Unsubscribe(lease) end
    lease = nil
end

local function render(focus)
    clear()
    if not focus.entity then return end
    local action = focus.actions[1]
    for _,candidate in ipairs(focus.actions) do
        if candidate.id == focus.active then action = candidate end
    end
    if not action or not action.available then return end
    local shown = Forma.Prompts.Show(focus.entity, {
        label=action.label, icon=action.icon, progress=focus.progress
    })
    if shown.success then lease = shown.data end
end

local listener
assert(Forma.Features.Register("interaction",{interfaceVersion="1.0.0"},function(active)
    if active then
        local r = Forma.Interactions.OnFocus(render)
        if not r.success then return r end
        listener = r.data
    else
        if listener then Forma.Subscriptions.Unsubscribe(listener) end
        listener = nil
        clear()
    end
    return {success=true,code="ok",message=""}
end).success)

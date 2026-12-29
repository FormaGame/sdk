-- Interactive furniture & Smart Objects reference covering bench, chair, bed, door, elevator,
-- ATM, vending machine, computer, shop counter, crafting station, pickup, vehicle door, and two-player sync.
local handles = {}
local function track(res)
    if res.success and res.data then handles[#handles + 1] = res.data end
    return res
end

local definitions = {
    {model = "forma.prop.bench", label = "Sit on bench", slots = 2, holdMs = 0},
    {model = "forma.prop.chair", label = "Sit in chair", slots = 1, holdMs = 0},
    {model = "forma.prop.bed", label = "Rest on bed", slots = 1, holdMs = 300},
    {model = "forma.prop.door", label = "Toggle door", slots = 1, holdMs = 0},
    {model = "forma.prop.elevator", label = "Call elevator", slots = 4, holdMs = 200},
    {model = "forma.prop.atm", label = "Use ATM", slots = 1, holdMs = 250},
    {model = "forma.prop.vending", label = "Buy drink", slots = 1, holdMs = 250},
    {model = "forma.prop.computer", label = "Open terminal", slots = 1, holdMs = 200},
    {model = "forma.prop.counter", label = "Browse shop", slots = 2, holdMs = 0},
    {model = "forma.prop.workbench", label = "Craft item", slots = 1, holdMs = 500},
}

for _, def in ipairs(definitions) do
    track(Forma.Interactions.RegisterByModel(def.model, {
        label = def.label,
        holdMs = def.holdMs,
        radius = 2.5,
        slots = def.slots,
        defaultAction = true,
        lineOfSight = true
    }, function(ctx)
        if ctx.phase == "begin" then
            Forma.Log.Info("Interaction began: " .. def.label)
        end
        return {success = true, code = "ok", message = ""}
    end))
end

track(Forma.Interactions.RegisterByTag("pickup", {
    label = "Pick up item", holdMs = 150, radius = 2.0, slots = 1, defaultAction = true
}, function(ctx)
    return {success = true, code = "ok", message = ctx.action}
end))

track(Forma.Interactions.RegisterWorld({x = 4, y = 2, z = 1}, {
    label = "Handshake (2 players)", holdMs = 400, radius = 2.5, slots = 2, defaultAction = true, participants = 2
}, function(ctx)
    return {success = true, code = "ok", message = ctx.action}
end))

Forma.Resources.OnStop(function()
    for _, h in ipairs(handles) do
        Forma.Interactions.Unregister(h)
    end
end)

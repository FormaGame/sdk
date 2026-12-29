-- Demonstrates building a game with zero reliance on Forma's default HUD, minimap, camera, combat, or weather.
local function ok() return {success = true, code = "ok", message = ""} end
local handles = {}

local function track(res)
    if res.success then handles[#handles + 1] = res.data end
end

track(Forma.Features.Register("hud", {interfaceVersion = "1.0.0"}, function(active)
    Forma.HUD.SetVisible(not active)
    return ok()
end))
track(Forma.Features.Register("minimap", {interfaceVersion = "1.0.0"}, function(active)
    Forma.MapUI.ConfigureMinimap({visible = not active, zoom = 1.0, rotateWithCamera = false})
    return ok()
end))
track(Forma.Features.Register("camera", {interfaceVersion = "1.0.0"}, ok))
track(Forma.Features.Register("combat", {interfaceVersion = "1.0.0"}, ok))
track(Forma.Features.Register("damage", {interfaceVersion = "1.0.0"}, ok))
track(Forma.Features.Register("weather", {interfaceVersion = "1.0.0"}, ok))

Forma.Resources.OnStop(function()
    for _, h in ipairs(handles) do
        Forma.Subscriptions.Unsubscribe(h)
    end
    Forma.HUD.SetVisible(true)
end)

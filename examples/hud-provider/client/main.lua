-- The runtime releases the offer on stop, reload, failure or revocation.
local offer = Forma.Features.Register("hud", {interfaceVersion = "1.0.0"}, function(active, epoch)
    Forma.Log.Info((active and "HUD acquired " or "HUD released ") .. tostring(epoch))
    return {success = true, code = "ok", message = ""}
end)
if not offer.success then Forma.Log.Info("HUD registration refused " .. offer.code) end

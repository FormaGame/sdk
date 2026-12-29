-- demo.instruments in platform/selection.json
local bar
local registration = Forma.Features.Register("hud",{interfaceVersion="1.0.0"},function(active,epoch)
    if active then
        local view = Forma.UI.Progress("Charge",0.75)
        if not view.success then return view end
        bar = view.data
    elseif bar then
        Forma.UI.Destroy(bar)
        bar = nil
    end
    return {success=true,code="ok",message=""}
end)
assert(registration.success)

local me = Forma.Player.GetLocal()
if me.success then
    local info = Forma.Player.GetInfo(me.data)
    if info.success then Forma.Log.Info(info.data.name .. " joined") end
end

local alarm
local listener = Forma.Events.On("quote.ready",function(item)
    Forma.Log.Info(item.sku .. " costs " .. item.price)
end)
assert(listener.success, listener.message)
local function quote()
    local sku = Forma.Config.Get("shop.sku","cap")
    if not sku.success then return sku end
    local delay = Forma.Config.Get("shop.delay",1000)
    if not delay.success then return delay end
    local access = Forma.Permissions.Has("demo.shop.view")
    if not access.success then return access end
    if not access.data then return {success=false,code="permission_denied",message="Access denied"} end
    local answer = Forma.Exports.Call("demo.catalog","quote",sku.data)
    if not answer.success then return answer end
    local report = Forma.Events.Emit("quote.ready",answer.data)
    if not report.success then return report end
    if report.data.failed > 0 then return {success=false,code="callback_error",message="Display failed"} end
    if alarm then Forma.Timers.Clear(alarm) alarm=nil end
    local timer = Forma.Timers.SetTimeout(delay.data,function()
        alarm=nil
        Forma.Log.Info("Quote expired")
    end)
    if not timer.success then return timer end
    alarm=timer.data
    return {success=true,code="ok",message="Quote displayed"}
end
assert(Forma.Commands.Register("quote",{description="Show current price",execute=quote}).success)
assert(Forma.Resources.OnStart(function() Forma.Log.Info("Shop starting") end).success)
assert(Forma.Resources.OnStop(function()
    if alarm then Forma.Timers.Clear(alarm) end
    Forma.Events.Off(listener.data)
    Forma.Log.Info("Shop closed")
end).success)

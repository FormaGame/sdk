local page = assert(Forma.WebUI.Create("ui/shop.html").data)
local busy = false
assert(Forma.Network.On("shop",{fields={open="boolean"}},function(_,p)
    if p.open then return Forma.WebUI.Open(page,true) end
    return Forma.WebUI.Close(page)
end).success)
assert(Forma.WebUI.On(page,"buy",function(p)
    if busy then return {success=false,code="conflict",message="Purchase pending"} end
    if type(p) ~= "table" or type(p.sku) ~= "string" then
        return {success=false,code="invalid_arguments",message="Choose an item"}
    end
    local pending = Forma.Network.Request("buy",{sku=p.sku},function(r)
        busy = false
        Forma.WebUI.Send(page,"receipt",{message=r.message})
        Forma.Notifications.Show(r.message,2500)
        Forma.WebUI.Close(page)
    end)
    busy = pending.success
    return {success=pending.success,code=pending.code,message=pending.message}
end).success)

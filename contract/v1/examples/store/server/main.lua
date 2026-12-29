local counters = Forma.Maps.Find("store.counter")
assert(counters.success,counters.code)
local counter = assert(counters.data[1],"Missing store.counter anchor")
local active, hook = {}
local ok = {success=true,code="ok",message=""}
hook = Forma.Interactions.Register(counter.entity,"shop",2,function(ctx)
    active[ctx.player] = nil
    if ctx.phase == "begin" then
        local sent = Forma.Network.SendTo(ctx.player,"shop",{open=true})
        if not sent.success then return sent end
        active[ctx.player] = true
    end
    return ok
end)
assert(hook.success)

local prices = {cap=10,boots=25}
assert(Forma.Network.On("buy",{fields={sku="string"}},function(ctx,p)
    local id = ctx.sender
    local price = prices[p.sku]
    if not active[id] or not price or not Forma.Permissions.Has("store.buy",id).data then
        return {success=false,code="permission_denied",message="Purchase refused"}
    end
    active[id] = nil
    local nearby = Forma.Interactions.Complete(hook.data,id)
    if not nearby.success then return nearby end
    local order = {player=id,sku=p.sku,price=price,request=ctx.requestId}
    local space = Forma.Exports.Call("demo.inventory","fits",order)
    if not space.success then return {success=false,code=space.code,message="Inventory unavailable"} end
    if not Forma.Permissions.Has("store.buy",id).data then
        return {success=false,code="permission_denied",message="Purchase refused"}
    end
    -- Only the economy provider commits. Its atomic operation rechecks capacity.
    local sale = Forma.Exports.Call("demo.economy","purchase",order)
    if not sale.success then
        return {success=false,code=sale.code,message="Check your inventory before retrying"}
    end
    return {success=true,code="ok",message="Purchased " .. p.sku}
end).success)

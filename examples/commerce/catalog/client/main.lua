local prices = {cap=10, boots=25}
local registered = Forma.Exports.Register("quote",function(consumer,sku)
    if consumer ~= "demo.shop" then
        return {success=false,code="permission_denied",message="Unknown consumer"}
    end
    if not prices[sku] then
        return {success=false,code="not_found",message="Unknown product"}
    end
    return {success=true,code="ok",message="",data={sku=sku,price=prices[sku]}}
end)
assert(registered.success,registered.message)

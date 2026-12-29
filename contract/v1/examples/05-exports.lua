-- demo.catalog, provider
assert(Forma.Exports.Register("quote",function(caller,sku)
    if caller ~= "demo.store" or sku ~= "cap" then
        return {success=false,code="permission_denied",message="No quote"}
    end
    return {success=true,code="ok",message="",data={price=10}}
end).success)

local callback, logs = nil, {}
Forma = {
    Log = {Info=function(text) logs[#logs+1]=text end},
    NativeEvents = {Subscribe=function(key, filter, listener)
        assert(key=="resource.failed" and filter.resource=="demo.catalog")
        callback=listener
        return {success=true}
    end}
}
dofile("fixtures/rollback/shop/client/main.lua")
local retired=callback
dofile("fixtures/rollback/shop/client/main.lua")
assert(callback~=retired)
callback({resource="demo.catalog",code="reload_failed"})
assert(#logs==1 and logs[1]=="Catalog rollback reload_failed")
assert(not pcall(callback,{resource="demo.other",code="reload_failed"}))
assert(not pcall(callback,{resource="demo.catalog",code="reload_failed",path="private"}))

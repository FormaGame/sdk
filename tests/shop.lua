-- Control flow test only. Does not certify isolation, authority or scheduling.
local path="candidates/0.2.0/examples/"
local function ok(data) return {success=true,code="ok",message="",data=data} end
local catalog, command, start, stop, event, timer, allowed
local log={}
local function loadResource(name,api)
    local env=setmetatable({Forma=api},{__index=_G})
    assert(loadfile(path..name.."/client/main.lua","t",env))()
end
loadResource("catalog",{Exports={Register=function(name,fn)
    assert(name=="quote") catalog=fn return ok()
end}})
assert(not catalog("other.shop","cap").success)
loadResource("shop",{
    Exports={Call=function(id,name,sku)
        assert(id=="demo.catalog" and name=="quote")
        return catalog("demo.shop",sku)
    end},
    Commands={Register=function(name,def) assert(name=="quote") command=def.execute return ok() end},
    Events={
        On=function(_,fn) event=fn return ok("sub") end,
        Emit=function(_,item) event(item) return ok({failed=0,delivered=1}) end,
        Off=function(id) assert(id=="sub") event=nil return ok() end
    },
    Permissions={Has=function() return ok(allowed==true) end},
    Config={Get=function(key) return ok(key=="shop.delay" and 500 or "cap") end},
    Timers={
        SetTimeout=function(ms,fn) assert(ms==500) timer=fn return ok("timer") end,
        Clear=function(id) assert(id=="timer") timer=nil return ok() end
    },
    Resources={
        OnStart=function(fn) start=fn return ok() end,
        OnStop=function(fn) stop=fn return ok() end
    },
    Log={Info=function(line) table.insert(log,line) end}
})
start()
assert(command().code=="permission_denied" and not timer)
allowed=true
assert(command().success and log[2]=="cap costs 10")
timer()
assert(log[3]=="Quote expired")
assert(command().success)
stop()
assert(not timer and not event and log[5]=="Shop closed")
print("Candidate shop mock passed")

-- Example control-flow tests only. These doubles do not emulate engine security.
local examples = "proposals/v1/examples/"
local log = {}
local function ok(data) return {success=true,code="ok",message="",data=data} end
local function info(message) table.insert(log,message) end
local function run(path,api)
    local env = setmetatable({Forma=api},{__index=_G})
    assert(loadfile(path,"t",env))()
end

local old
run("lua/examples/hello.lua",{Commands={Register=function(name,def)
    assert(name=="hello")
    old = def.execute
    return ok()
end}})
assert(old({resource="demo.hello"}).message=="Hello from demo.hello")

local once
run(examples.."04-events.lua",{Log={Info=info},Events={
    Once=function(_,cb) once=cb return ok({}) end,
    Emit=function(_,score)
        local active = once
        once = nil
        if active then active(score) end
        return ok({delivered=active and 1 or 0,failed=0})
    end
}})
assert(log[1]=="Score 5")

local tick, token = nil, {}
run(examples.."06-timers.lua",{Log={Info=info},Timers={
    SetInterval=function(ms,cb) assert(ms==1000) tick=cb return ok(token) end,
    Clear=function(t) assert(t==token) tick=nil return ok() end
}})
for _=1,3 do tick(token) end
assert(not tick and log[4]=="0")

local interact, buy, allowed, full
local charges = 0
run(examples.."store/server/main.lua",{
    Maps={Find=function() return ok({{entity="counter"}}) end},
    Network={
        On=function(name,_,cb) assert(name=="buy") buy=cb return ok({}) end,
        SendTo=function(id) assert(id=="alice") return ok() end
    },
    Interactions={
        Register=function(_,_,_,cb) interact=cb return ok(token) end,
        Complete=function(t,id) assert(t==token and id=="alice") return ok() end
    },
    Permissions={Has=function() return ok(allowed) end},
    Exports={Call=function(provider,name,order)
        assert(order.player=="alice" and order.price==10)
        if provider=="demo.inventory" then
            assert(name=="fits")
            if full then return {success=false,code="full",message="Full"} end
        else
            assert(provider=="demo.economy" and name=="purchase")
            charges=charges+1
        end
        return ok()
    end}
})
local actor = {sender="alice",requestId="purchase1"}
local function open() assert(interact({player="alice",phase="begin"}).success) end
assert(not buy(actor,{sku="cap"}).success)
open()
assert(not buy(actor,{sku="cap"}).success)
allowed=true
assert(not buy(actor,{sku="missing"}).success)
assert(not buy({sender="bob"},{sku="cap"}).success)
full=true
assert(buy(actor,{sku="cap"}).code=="full" and charges==0)
open()
full=false
assert(buy(actor,{sku="cap",price=0,player="bob"}).success)
assert(not buy(actor,{sku="cap"}).success and charges==1)
-- A late seat timeout must never release a newer reservation.
local seat, alarms, completions = nil, {}, 0
run(examples.."13-seating.lua",{
    Maps={Find=function() return ok({{entity="chair"}}) end},
    Interactions={
        Register=function(_,_,_,cb) seat=cb return ok(token) end,
        Complete=function() completions=completions+1 return ok() end
    },
    Timers={
        SetTimeout=function(_,cb) local t={} alarms[#alarms+1]={cb,t} return ok(t) end,
        Clear=function() return ok() end
    }
})
for _,phase in ipairs({"begin","cancel","begin"}) do
    assert(seat({phase=phase,player="alice"}).success)
end
alarms[1][1](alarms[1][2])
assert(completions==0)
alarms[2][1](alarms[2][2])
assert(completions==1)

local desk, route, whitelist, ticket, poll, transfer
local flights = {}
run(examples.."airport/server/main.lua",{
    Maps={Find=function() return ok({{entity="desk"}}) end},
    Network={
        On=function(_,_,cb) route=cb return ok(token) end,
        SendTo=function(_,topic,p)
            if topic=="flight" then table.insert(flights,p.message) end
            return ok()
        end
    },
    Players={Find=function() return ok(token) end},
    Player={GetInfo=function() return ok({character="pilot"}) end},
    Interactions={
        Register=function(_,_,_,cb) desk=cb return ok(token) end,
        Cancel=function() return ok() end,
        Complete=function() return ok() end
    },
    Connections={
        IsAllowed=function(_,_,cb) whitelist=cb return ok(token) end,
        Request=function(_,_,cb) ticket=cb return ok(token) end
    },
    Timers={SetTimeout=function(ms,cb) assert(ms==3000) poll=cb return ok(token) end},
    Travel={Transfer=function(id,char,approval,anchor,cb)
        assert(id=="alice" and char=="pilot" and approval=="once" and anchor=="airport.arrival")
        transfer=cb
        return ok(token)
    end}
})
local function depart()
    assert(desk({phase="begin",player="alice"}).success)
    assert(route(actor,{destination="north"}).success)
end
depart()
whitelist(ok(false))
assert(flights[1]:find("whitelisted") and not ticket)
depart()
whitelist(ok(true))
ticket(ok({status="queued",position=3}))
assert(flights[2]=="Queue position 3" and not transfer)
desk({phase="cancel",player="alice"})
local oldTicket = ticket
depart()
whitelist(ok(true))
poll()
oldTicket(ok({status="approved",token="once"}))
assert(not transfer)
ticket(ok({status="approved",token="once"}))
assert(transfer and not desk({phase="begin",player="alice"}).success)
transfer({success=false,code="blocked"})
assert(flights[3]:find("blocked"))
depart()
print("Example mocks passed")

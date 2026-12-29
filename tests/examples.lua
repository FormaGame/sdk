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

local interact, buy, allowed, full, revoke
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
            if revoke then allowed=false end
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
revoke=true
assert(buy(actor,{sku="cap"}).code=="permission_denied" and charges==0)
allowed,revoke=true,false
open()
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

local handlers, routes, deadlines, flights = {}, {}, {}, {}
local whitelist, ticket, transfer, disconnect
local now, deskComplete, moves = 0, 0, 0
local selected = "pilot"
local booking
local function advance(ms)
    now=now+ms
    for timer,job in pairs(deadlines) do
        if job.at<=now then deadlines[timer]=nil job.callback() end
    end
end
run(examples.."airport/server/main.lua",{
    Maps={Find=function(tag) return ok({{entity=tag}}) end},
    Network={
        On=function(topic,_,cb) routes[topic]=cb return ok(token) end,
        SendTo=function(_,topic,p)
            if topic=="depart" then booking=p.booking end
            if topic=="flight" then table.insert(flights,p.message) end
            return ok()
        end
    },
    Server={OnConnection=function(cb) disconnect=cb return ok(token) end},
    Players={Find=function() return ok(token) end},
    Player={GetInfo=function() return ok({character=selected}) end},
    Interactions={
        Register=function(_,action,_,cb) handlers[action]=cb return ok(action) end,
        Cancel=function() return ok() end,
        Complete=function(action)
            if action=="flight" then deskComplete=deskComplete+1 end
            return ok()
        end
    },
    Connections={
        IsAllowed=function(_,_,cb) whitelist=cb return ok(token) end,
        Request=function(_,_,cb) ticket=cb return ok(token) end
    },
    Timers={
        SetTimeout=function(ms,cb) local t={} deadlines[t]={at=now+ms,callback=cb} return ok(t) end,
        Clear=function(t) deadlines[t]=nil return ok() end
    },
    Travel={Transfer=function(id,char,approval,anchor,cb)
        assert(id=="alice" and char=="pilot" and approval=="once" and anchor=="airport.arrival")
        moves=moves+1 transfer=cb return ok(token)
    end}
})
local begin={phase="begin",player="alice"}
local function depart()
    assert(handlers.flight(begin).success)
    assert(routes.route(actor,{booking=booking,destination="north"}).success)
end
local function approve()
    ticket(ok({status="approved",token="once"}))
    assert(handlers.board(begin).success)
end
depart()
whitelist(ok(false))
assert(flights[1]:find("whitelisted") and not ticket)
depart()
assert(deskComplete==2)
whitelist(ok(true))
for i=1,61 do
    local old=ticket
    ticket(ok({status="queued",position=62-i}))
    advance(3000)
    assert(ticket~=old and not transfer)
end
assert(now==183000 and not next(deadlines))
approve()
assert(not transfer)
whitelist(ok(true))
assert(moves==1 and not handlers.board(begin).success and not next(deadlines))
transfer({success=false,code="blocked"})
assert(flights[#flights]=="blocked")
depart() whitelist(ok(true)) approve() whitelist(ok(false))
assert(moves==1)
depart() whitelist(ok(true)) approve() selected="other" whitelist(ok(true))
assert(moves==1)
selected="pilot"
depart() whitelist(ok(true)) ticket(ok({status="approved",token="once"}))
advance(15000)
assert(not handlers.board(begin).success)
depart() whitelist(ok(true)) routes.cancel(actor,{booking=booking})
ticket(ok({status="approved",token="stale"}))
assert(not handlers.board(begin).success)
depart() whitelist(ok(true)) ticket(ok({status="queued",position=2}))
disconnect("alice",false)
assert(not next(deadlines))
assert(handlers.flight(begin).success)
local previous=booking
handlers.flight({phase="cancel",player="alice"})
assert(handlers.flight(begin).success and previous~=booking)
assert(not routes.route(actor,{booking=previous,destination="north"}).success)
assert(not routes.cancel(actor,{booking=previous}).success)
assert(routes.route(actor,{booking=booking,destination="coast"}).success)
assert(routes.cancel(actor,{booking=booking}).success)
do
    local receive, choose, sent
    run(examples.."airport/client/main.lua",{
        Network={On=function(topic,_,cb) if topic=="depart" then receive=cb end return ok() end,
                 Send=function(_,p) sent=p return ok() end},
        UI={Select=function(_,_,cb) choose=cb return ok() end},
        Commands={Register=function() return ok() end}
    })
    receive({}, {booking=1})
    local stale=choose
    receive({}, {booking=2})
    stale(ok(1))
    assert(not sent)
    choose(ok(2))
    assert(sent.booking==2 and sent.destination=="coast")
end
-- A restarted hunt retires old handles. Neither old ticks nor collected tokens score twice.
do
    local start, stop, collect, interval
    local objects, prompts, timers, notices = {}, {}, {}, 0
    local function release(set,id)
        assert(set[id])
        set[id]=nil
        return ok()
    end
    run(examples.."hunt/client/main.lua",{
        Commands={Register=function(_,def) start=def.execute return ok() end},
        Resources={OnStop=function(cb) stop=cb return ok() end},
        Maps={Find=function() return ok({{transform={}}}) end},
        Player={GetLocal=function() return ok({}) end,GetInfo=function() return ok({id="alice"}) end},
        Entities={
            Create=function() local id={} objects[id]=true return ok(id) end,
            GetInfo=function(id) return ok({id=id}) end,
            Destroy=function(id) return release(objects,id) end
        },
        Interactions={
            Register=function(id,_,_,cb) collect=cb prompts[id]=true return ok(id) end,
            Unregister=function(id) return release(prompts,id) end,
            Complete=function(id) assert(prompts[id]) return ok() end,
            SetAvailable=function(id,v) assert(prompts[id] and not v) return ok() end
        },
        Notifications={Show=function() notices=notices+1 return ok() end},
        Timers={SetInterval=function(_,cb) interval=cb timers[cb]=true return ok(cb) end,
                Clear=function(id) return release(timers,id) end},
        Storage={Read=function() return {success=false,code="unavailable"} end},
        Log={Warn=function(code) assert(code=="unavailable") end}
    })
    assert(start().success)
    local stale=interval
    assert(start().success)
    stale()
    assert(notices==0)
    collect(begin)
    collect(begin)
    assert(notices==2)
    assert(start().success)
    stop()
    assert(not next(objects) and not next(prompts) and not next(timers))
end
do
    local plan,notify,stop,removed,released
    local api = {
        Player={GetLocal=function() return ok("player") end, GetPawn=function() return ok("pawn") end},
        Entities={GetInfo=function() return ok({id="wolf"}) end},
        Hooks={Before=function(name,priority,filter,cb)
            assert(name=="damage.apply" and priority==10 and filter.entity=="wolf")
            plan=cb
            return ok("planner")
        end, Remove=function(token) removed=token end},
        NativeEvents={Subscribe=function(topic,filter,cb)
            assert(topic=="health.changed" and filter.entity=="wolf")
            notify=cb
            return ok("listener")
        end},
        Resources={OnStop=function(cb) stop=cb return ok() end},
        Subscriptions={Unsubscribe=function(token) released=token end},
        Log={Info=info}
    }
    run(examples.."26-shield.lua",api)
    assert(plan({kind="demo.frost",amount=8}).patch.amount==4)
    assert(plan({kind="demo.wind",amount=8}).action=="pass")
    notify({current=96})
    assert(log[#log]=="Health 96")
    stop()
    assert(removed=="planner" and released=="listener")
    removed=nil
    api.NativeEvents.Subscribe=function() return {success=false,code="permission_denied"} end
    assert(not pcall(run,examples.."26-shield.lua",api) and removed=="planner")
end
print("Example mocks passed")

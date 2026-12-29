local m = dofile("proposals/v1/lua/forma_math.lua")
local T = m.Transform
local point = {x=1,y=-3,z=4}
local function same(a,b)
    for k,v in pairs(a) do assert(math.abs(v-b[k]) < 1e-6, k.." mismatch") end
end
for _, angles in ipairs({{0,90,0},{30,15,60},{90,35,-13},{-90,22,16}}) do
    local t = T.Identity()
    t.position = {x=3,y=-10,z=7}
    t.rotation = {pitch=angles[1],yaw=angles[2],roll=angles[3]}
    t.scale = {x=2,y=2,z=2}
    if angles[1]==0 then t.scale.y=1 end
    local world = T.LocalToWorld(t,point)
    same(T.WorldToLocal(t,world),point)
    same(T.LocalToWorld(assert(T.Invert(t)),world),point)
    same(T.LocalToWorld(assert(T.Compose(t,T.Invert(t))),point),point)
end
local t = T.Identity()
t.scale.x=2
t.rotation.yaw=45
local inv,why=T.Invert(t)
assert(not inv and why=="shear")
assert(not T.Compose(t,t))
t.scale.x=0
assert(not T.WorldToLocal(t,point) and not T.Invert(t))

local function run(name, api)
    local env=setmetatable({Forma=api},{__index=_G})
    assert(loadfile("proposals/v1/examples/"..name.."/main.lua","t",env))()
end
local function ok(data) return {success=true, code="ok", message="", data=data} end
local function pass() return ok() end
for _,scenario in ipairs({"valid","rejected","mismatch"}) do
    local baseline={torque=417, maxRpm=7100, idleRpm=800}
    local state,stop,destroyed,visible=baseline
    run("vehicle-tuning/client",{
        Vehicles={Create=function() return ok("car") end},
        Resources={OnStop=function(f) stop=f end},
        VehicleHandling={
            Get=function() return ok(state) end,
            Validate=function(_,draft)
                assert(draft.torque==540 and draft.idleRpm==800 and baseline.torque==417)
                return ok({valid=scenario~="rejected"})
            end,
            Apply=function(_,profile,draft)
                assert(profile=="demo.touring" and scenario~="rejected")
                state=draft
                return ok("lease")
            end,
            GetProperty=function(_,key) return ok(scenario=="mismatch" and 0 or state[key]) end
        },
        Log={Info=function() visible=true end},
        Subscriptions={Unsubscribe=function(id) assert(id=="lease" and state~=baseline) state=baseline return ok() end},
        Entities={Destroy=function() assert(state==baseline) destroyed=true end}
    })
    if scenario=="valid" then assert(visible and state.torque==540) else assert(not visible and state==baseline) end
    stop()
    assert(destroyed and state.torque==417)
end

for _,name in ipairs({"apartments/server","hello/client","banking/server","police/server","medical/client","custom-combat/client"}) do
    local start,stop,execute,command,allowed,frozen
    local function register(key,def)
        assert(type(def.execute)=="function")
        for field in pairs(def) do assert(field=="arguments" or field=="description" or field=="execute",field) end
        execute,command=def.execute,key
        return ok()
    end
    run(name,{
        Commands={Register=register,Unregister=function(key) assert(key==command) command=nil end},
        Resources={OnStart=function(f) start=f end,OnStop=function(f) stop=f end},
        Log={Info=pass,Warn=pass}, Subscriptions={Unsubscribe=pass},
        Voice={CreateChannel=pass,DestroyChannel=pass},Server={Audit=pass},
        Permissions={HasRole=function() return ok(allowed) end},
        Player={SetFrozen=function(id) frozen=id return ok() end,GetLocal=function() return ok("p1") end,
            GetPawn=function() return ok("pawn") end,GetInfo=function() return ok({transform=T.Identity()}) end},
        Storage={Watch=pass,Transaction=function(writes,callback)
            assert(writes[1].value==150 and writes[2].value==150)
            callback(ok())
            return ok()
        end},
        StatusEffects={Register=pass,Remove=pass}, Health={Revive=pass}, NativeEvents={Subscribe=pass},
        Hooks={Before=pass,Remove=pass},Weapons={RegisterDefinition=pass,SpawnProjectile=pass},
        Interiors={Configure=pass},Instances={Create=function() return ok("apt") end,Move=pass,
            Configure=pass,RemovePlayer=pass,Destroy=pass}
    })
    if start then start() end
    local ctx={player="p1",args={target="p2"}}
    if command=="detain" then
        assert(execute(ctx).code=="permission_denied" and not frozen)
        allowed=true
    end
    assert(execute(ctx).success)
    if command=="detain" then assert(frozen=="p2") end
    stop()
    assert(not command)
end

local clients,server,shutdown={},nil,nil
run("phone-webui/server",{
    Network={On=function(topic,_,f) assert(topic=="phone.sms") server=f return ok("server") end,
        SendTo=function(id,topic,payload) assert(topic=="phone.inbox") return clients[id]({},payload) end},
    Resources={OnStop=function(f) shutdown=f end},
    Subscriptions={Unsubscribe=function() server=nil end}
})
local stop,send,received={},{},{}
for _,id in ipairs({"alice","bob"}) do
    local active={}
    local function sub(key) active[key]=true return ok(key) end
    run("phone-webui/client",{
        Network={On=function(topic,_,f) assert(topic=="phone.inbox") clients[id]=f return sub("inbox") end,
            Send=function(_,payload) return server({sender=id},payload) end},
        WebUI={Create=function() return ok(id) end,Configure=pass,SetVisible=pass,SetFocus=pass,
            OnError=function() return sub("err") end,On=function(_,_,f) send[id]=f return sub("send") end,
            Send=function(_,topic,msg) assert(topic=="phone.inbox") received[id]=msg return ok() end,
            Destroy=function() assert(not next(active)) end},
        Input={Register=function() return sub("key") end},
        Resources={OnStop=function(f) stop[id]=f end},
        Subscriptions={Unsubscribe=function(k) assert(active[k]) active[k]=nil if k=="inbox" then clients[id]=nil end end}
    })
end
assert(not send.alice({to="bob",body=string.rep("x",513)}).success and not received.bob)
assert(send.alice({to="bob",body="hello"}).success)
assert(not received.alice and received.bob.from=="alice" and received.bob.body=="hello")
stop.alice()
stop.bob()
shutdown()
assert(not next(clients) and not server)
print("Expansion math, command, tuning and two-client phone fixtures passed")

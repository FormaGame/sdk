-- Control-flow fixtures only. These test the authored consumers without a game.
local function ok(data) return {success=true,code="ok",message="",data=data} end
local denied={success=false,code="permission_denied"}
local pose={position={x=0,y=0,z=0},rotation={pitch=0,yaw=0,roll=0},scale={x=1,y=1,z=1}}
local function anchors(tag)
    return ok({{id=tag,entity=tag,transform=pose}})
end
local function run(name,api)
    local env=setmetatable({Forma=api},{__index=_G})
    assert(loadfile("proposals/v1/examples/"..name.."/main.lua","t",env))()
end
do
    local use,activate,draw,released,complete
    run("civic/server",{
        Maps={Find=anchors},Server={OnConnection=ok},
        Permissions={Has=function(_,id) return ok(id=="member") end},
        Interactions={RegisterProfile=function(_,_,_,f) use=f return ok("desk") end,
            Complete=function(token,id) assert(token=="desk") complete=id return ok() end}
    })
    assert(not use({phase="begin",player="guest"}).success and not complete)
    assert(use({phase="begin",player="member"}).success and complete=="member")
    run("civic/client",{
        Features={Register=function(slot,_,f) assert(slot=="interaction") activate=f return ok() end},
        Interactions={OnFocus=function(f) draw=f return ok("watch") end},
        Prompts={Show=function(_,p) assert(p.label=="Work") return ok("label") end},
        Subscriptions={Unsubscribe=function(token) released=token return ok() end}
    })
    assert(activate(true).success)
    draw({entity="desk",actions={{available=true,label="Work"}},progress=0.5})
    draw({actions={}})
    assert(released=="label")
    assert(activate(false).success and released=="watch")
end
do
    local gates,t,lap={},0,nil
    run("circuit/server",{
        Maps={Find=anchors},
        Zones={Register=function(_,f) table.insert(gates,f) return ok() end},
        Server={OnConnection=ok},Player={GetPawn=function() return ok("car") end},
        Players={Find=ok},Vehicles={GetState=function() return ok({seats={{player="A"}}}) end},
        Network={SendTo=function(_,_,p) lap=p.milliseconds return ok() end},
        Time={Get=function() return ok({monotonicMs=t}) end}
    })
    gates[1]("A",true)
    gates[3]("A",true)
    assert(not lap)
    gates[1]("A",true)
    gates[2]("A",true)
    t=800
    gates[3]("A",true)
    assert(lap==800)
    run("circuit/client",{Network={On=function(_,_,cb)
        assert(cb({},{milliseconds=lap}).success) return ok()
    end},Notifications={Show=function(label) assert(label=="Lap 800 ms") return ok() end}})
end
do
    local craft,paid,wood,done
    run("workshop/client",{
        Input={Register=function(_,_,cb) craft=cb return ok() end},Notifications={Show=ok},
        Storage={Read=function(key,cb)
            cb(ok({revision=2,value=key.name=="wood" and wood or nil})) return ok()
        end,Transaction=function(writes,cb)
            assert(writes[1].revision==2 and writes[1].value==1 and writes[2].value==1)
            done=cb paid=(paid or 0)+1 return ok()
        end}
    })
    craft("pressed")
    assert(not paid)
    wood=3
    craft("pressed") craft("pressed")
    assert(paid==1)
    done(denied)
    craft("pressed")
    assert(paid==2)
end
do
    local tick,ended,orders,siren=nil,nil,0,nil
    run("haunt/client",{
        State={Subscribe=function(_,f) siren=f return ok() end},
        Audio={PlayLocal=function() return ok("pulse") end,Stop=function(s) assert(s=="pulse") end}
    })
    run("haunt/server",{
        Spawns={Find=anchors},Timers={SetInterval=function(_,f) tick=f return ok() end},
        State={Set=siren},AI={Spawn=function() return ok("guard") end,
            Perception=function() return ok({{source="peer"}}) end,
            Order=function(_,order,f)
                assert(order.target=="peer") ended=f orders=orders+1 return ok(orders)
            end}
    })
    tick() tick()
    assert(orders==1)
    ended(ok())
    tick()
    assert(orders==2)
end
do
    local toggle,changed
    run("builder/client",{
        Spawns={Find=anchors},Entities={Create=function() return ok("post") end},
        Input={Register=function(_,_,cb) toggle=cb return ok() end},
        Components={Add=function() return ok("lamp") end,
            Get=function() return ok({revision=5,enabled=true}) end,
            Update=function(h,k,patch) assert(h=="lamp" and k=="light") changed=patch return ok() end}
    })
    toggle("pressed")
    assert(changed.revision==5 and not changed.enabled)
end
do
    local die,hit,before,score,delta
    run("arena/client",{UI={Create=function() return ok("panel") end,
        Patch=function(_,patch) score=patch[1].text end},
        State={Subscribe=function(_,f) die=f return ok() end}})
    local notify=die
    run("arena/server",{NativeEvents={Subscribe=function(_,_,f) die=f return ok() end},
        Damage={OnHit=function(f) hit=f return ok() end},State={Set=notify},
        Entities={Find=ok},Health={Change=function(_,n) delta=n return ok() end},
        Hooks={Before=function(_,_,_,f) before=f return ok() end}})
    assert(before({kind="demo.training"}).action=="cancel")
    hit({target="A",amount=before({kind="frost",amount=40}).patch.amount})
    assert(delta==-25)
    die()
    assert(score=="1")
end
do
    local disposed,sold,restored,released
    run("tailor/client",{Player={GetLocal=function() return ok("A") end,GetId=function() return ok("p1") end},
        Character={Get=function() return ok({body="demo.base"}) end},
        Entities={Create=function() return ok("dummy") end,Destroy=function(id) released=id end},
        Clothing={GetTemplate=function() return ok({id="demo.shirt",revision="v1",slot="upper",images={"demo.stripe","demo.logo"}}) end,
            GetOutfit=function() return ok({body="demo.base",revision=4,layers={},designs={}}) end,
            IsCompatible=function() return ok(true) end,
            PreviewOnMannequin=function(_,draft) assert(#draft.designs[1].layers==2) return ok() end,
            ApplyDesign=function(_,design) assert(design.layers[2].rotation==12) return ok() end,
            ApplyOutfit=function(_,outfit,cb) restored=outfit cb(ok()) return ok() end,
            ValidateDesign=function(_,recipe) return ok(recipe) end},
        Previews={Create=function() return ok("view") end,ShowDesign=ok},
        UI={Confirm=function(_,cb) cb(ok(true)) return ok() end,Destroy=function(v) disposed=v end},
        Notifications={Show=ok},Storage={Write=function(write,cb) sold=write cb(ok()) return ok() end}})
    assert(restored.revision==4 and released=="dummy")
    assert(disposed=="view" and sold.value.price==10 and sold.revision==0)
end
do
    local enter,moved,allowed
    run("housing/server",{Maps={Find=anchors},Instances={Create=function() return ok("home") end,
        Move=function(id,room) assert(room=="home") moved=id return ok() end},
        Permissions={Has=function() return ok(allowed) end},
        Interactions={Register=function(_,_,_,f) enter=f return ok("door") end,Complete=ok}})
    allowed=true
    assert(enter({phase="begin",player="A"}).success)
    allowed=false
    enter({phase="complete",player="A"})
    assert(not moved)
    allowed=true
    enter({phase="complete",player="A"})
    assert(moved=="A")
end
do
    local key,tap,closed,clock
    run("phone/client",{Input={Register=function(_,_,cb) key=cb return ok() end},
        World={GetInfo=function() return ok({time=8.5}) end},
        UI={Create=function(_,cb) tap=cb return ok("phone") end,Focus=ok,
            Patch=function(_,list) clock=list[1].text end,Destroy=function(id) closed=id end}})
    key("pressed") tap({id="refresh"}) tap({id="close"})
    assert(clock=="08:30" and closed=="phone")
end
for _,name in ipairs({"flight","wild"}) do
    local acquired,shot,howl,plays=nil,nil,nil,0
    run(name.."/client",{Player={GetLocal=function() return ok("player") end,
        GetInfo=function() return ok({id="pilot"}) end,
        Possess=function(_,_,_,cb) acquired=cb return ok() end},
        Spawns={Find=anchors},Entities={Create=function() return ok(name) end},
        Animation={GetClip=function(id) return ok({id=id}) end,
            PlayOn=function() plays=plays+1 return ok("task") end},
        Input={Register=function(_,_,cb) howl=cb return ok() end},
        Movement={SetMode=ok},Camera={Create=function() return ok("camera") end,
            Attach=function(_,entity,socket) assert(entity=="flight" and socket=="lens") return ok() end,
            Blend=function(view) shot=view return ok() end}})
    assert(not shot and not howl)
    acquired(ok())
    if name=="flight" then assert(shot=="camera")
    else howl("pressed") howl("pressed") assert(plays==1) end
end
do
    local desk,route,board,check,token,transfer
    run("airport/server",{
        Maps={Find=anchors},Players={Find=ok},Player={GetInfo=function() return ok({character="C"}) end},
        Interactions={Register=function(_,name,_,cb)
            if name=="flight" then desk=cb else board=cb end return ok(name)
        end,Complete=ok},Server={OnConnection=ok},
        Network={SendTo=ok,On=function(topic,_,cb) if topic=="route" then route=cb end return ok() end},
        Timers={SetTimeout=function() return ok("timer") end,Clear=ok},
        Connections={IsAllowed=function(_,_,cb) check=cb return ok() end,
            Request=function(_,_,cb) token=cb return ok() end},
        Travel={Transfer=function(actor,character,ticket,arrival)
            assert(actor=="A" and character=="C" and arrival=="airport.arrival")
            transfer=ticket return ok()
        end}
    })
    local ctx={player="A",phase="begin"}
    assert(desk(ctx).success)
    assert(not route({sender="B"},{booking=1,destination="north"}).success)
    assert(route({sender="A"},{booking=1,destination="north"}).success)
    check(ok(true))
    token(ok({status="approved",token="ticket"}))
    assert(board(ctx).success)
    check(ok(true))
    assert(transfer=="ticket" and not board(ctx).success)
end
do
    local offers,ready,live,reads={},{},{},{}
    local selected,camera,respawn,revoked
    local function retain(k)
        assert(not live[k])
        live[k]=true
        return ok(k)
    end
    local function drop(k)
        assert(live[k],k)
        live[k]=nil
        return ok()
    end
    local api={
        Features={Register=function(slot,offer,cb)
            assert(not offers[slot] and offer.interfaceVersion=="1.0.0")
            offers[slot]=cb
            return ok(slot)
        end},
        Input={Register=function() return retain("inspect") end},
        Runtime={OnReadiness=function(f)
            table.insert(ready,f)
            return retain("watch"..#ready)
        end},
        Player={GetLocal=function() return ok("me") end,
            GetId=function() return ok("id") end,
            GetInfo=function() return ok({transform=pose}) end},
        Character={List=function(id,cb)
            assert(id=="id")
            table.insert(reads,cb)
            return ok("read"..#reads)
        end,Select=function(_,id,cb)
            selected=id
            return ok("select")
        end,Respawn=function(id,where)
            assert(where=="spawn.default")
            respawn=id
            return ok("spawn")
        end},
        Tasks={Cancel=function(t) revoked=t return ok() end},
        Camera={Create=function() return retain("view") end,Follow=ok,
            Blend=function(view) camera=view return ok() end,Destroy=drop},
        Subscriptions={Unsubscribe=drop},
        NativeEvents={Subscribe=function(topic,_,cb)
            assert(topic=="health.died")
            ready.death=cb
            return retain("deaths")
        end},
        UI={Progress=function() return retain("bar") end,Destroy=drop}
    }
    local function loadProvider(file)
        assert(loadfile("proposals/v1/examples/"..file,"t",setmetatable({Forma=api},{__index=_G})))()
    end
    loadProvider("29-providers.lua")
    loadProvider("27-hud.lua")
    local slots={"map","controller","movement","selection","respawn","input","camera","hud"}
    for _,slot in ipairs(slots) do assert(offers[slot](true,1).success) end
    ready[1]({epoch=1,player=true,character=false})
    ready[1]({epoch=2,player=true,character=false})
    assert(revoked=="read1")
    reads[1](ok({{id="stale"}}))
    assert(not selected)
    reads[2](ok({{id="correct"}}))
    assert(selected=="correct")
    ready[2]({epoch=2,player=true,character=true})
    assert(camera=="view")
    ready.death({player="me"})
    assert(respawn=="me")
    for i=#slots,1,-1 do assert(offers[slots[i]](false,1).success) end
    assert(not next(live))
end
print("Creator resource flows passed")

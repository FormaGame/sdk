local function anchor(tag)
    local found=Forma.Maps.Find(tag)
    assert(found.success and found.data[1], "Missing "..tag)
    return found.data[1]
end
local gate, boarding = anchor("airport.departure"), anchor("airport.boarding")
anchor("airport.arrival")
local trips, desk, board = {}
local sequence = 0
local ok = {success=true,code="ok",message=""}
local function refuse(message)
    return {success=false,code="conflict",message=message}
end
local function notify(id,message)
    Forma.Network.SendTo(id,"flight",{message=message})
end
local function character(id)
    local player=Forma.Players.Find(id)
    local info=player.success and Forma.Player.GetInfo(player.data)
    return info and info.success and info.data.character
end
local function drop(id,t,message)
    if trips[id]~=t then return end
    trips[id]=nil
    if t.timer then Forma.Timers.Clear(t.timer) end
    if t.selection then Forma.Interactions.Cancel(desk.data,id) end
    if t.checking then Forma.Interactions.Cancel(board.data,id) end
    if message then notify(id,message) end
end
local function schedule(id,t,delay,cb)
    local timer=Forma.Timers.SetTimeout(delay,function()
        if trips[id]~=t then return end
        t.timer=nil
        cb()
    end)
    if timer.success then t.timer=timer.data else drop(id,t,timer.code) end
end
local function poll(id,t)
    if trips[id]~=t then return end
    if character(id)~=t.character then return drop(id,t,"Character changed") end
    local pending=Forma.Connections.Request(id,t.route,function(r)
        if trips[id]~=t then return end
        if not r.success or r.data.status=="denied" then return drop(id,t,"Admission refused") end
        if r.data.status=="queued" then
            notify(id,"Queue position "..r.data.position)
            schedule(id,t,3000,function() poll(id,t) end)
        elseif r.data.status=="approved" and r.data.token then
            t.token=r.data.token
            notify(id,"Board at the gate within 15 seconds")
            schedule(id,t,15000,function() drop(id,t,"Ticket expired") end)
        else drop(id,t,"Invalid ticket") end
    end)
    if not pending.success then drop(id,t,pending.code) end
end

desk=Forma.Interactions.Register(assert(gate.entity),"flight",3,function(ctx)
    local id=ctx.player
    if ctx.phase=="begin" then
        if trips[id] then return refuse("Booking exists") end
        sequence=sequence+1
        local sent=Forma.Network.SendTo(id,"depart",{open=true,booking=sequence})
        if not sent.success then return sent end
        trips[id]={selection=true,booking=sequence}
    elseif ctx.phase=="cancel" and trips[id] and trips[id].selection then
        trips[id]=nil
    end
    return ok
end)
assert(desk.success)

assert(Forma.Network.On("route",{fields={destination="string",booking="integer"}},function(ctx,p)
    local id=ctx.sender
    local t=trips[id]
    if not t or t.booking~=p.booking or not t.selection then return refuse("No open desk") end
    if p.destination~="north" and p.destination~="coast" then drop(id,t,"Cancelled") return ok end
    t.character=character(id)
    if not t.character then drop(id,t,"Select a character") return ok end
    local near=Forma.Interactions.Complete(desk.data,id)
    if not near.success then drop(id,t,near.code) return near end
    t.selection=false
    t.route=p.destination
    local task=Forma.Connections.IsAllowed(id,t.route,function(r)
        if r.success and r.data then poll(id,t) else drop(id,t,"Not whitelisted") end
    end)
    if not task.success then drop(id,t,task.code) end
    return ok
end).success)

board=Forma.Interactions.Register(assert(boarding.entity),"board",3,function(ctx)
    local id=ctx.player
    local t=trips[id]
    if ctx.phase=="cancel" then
        if t and t.checking then drop(id,t,"Boarding cancelled") end
        return ok
    end
    if ctx.phase~="begin" then return ok end
    if not t or not t.token or t.checking or t.moving then return refuse("No available ticket") end
    t.checking=true
    local check=Forma.Connections.IsAllowed(id,t.route,function(r)
        if trips[id]~=t or not t.checking then return end
        if not r.success or not r.data or character(id)~=t.character then
            return drop(id,t,"Boarding refused")
        end
        local near=Forma.Interactions.Complete(board.data,id)
        if not near.success then return drop(id,t,near.code) end
        t.checking=false
        t.moving=true
        if t.timer then Forma.Timers.Clear(t.timer) t.timer=nil end
        local move=Forma.Travel.Transfer(id,t.character,t.token,"airport.arrival",function(done)
            drop(id,t,not done.success and done.code or nil)
        end)
        if not move.success then drop(id,t,move.code) end
    end)
    if not check.success then drop(id,t,check.code) end
    return ok
end)
assert(board.success)
assert(Forma.Network.On("cancel",{fields={booking="integer"}},function(ctx,p)
    local t=trips[ctx.sender]
    if not t or t.booking~=p.booking or t.moving then return refuse("Cannot cancel") end
    drop(ctx.sender,t,"Cancelled")
    return ok
end).success)
assert(Forma.Server.OnConnection(function(id,online)
    if not online and trips[id] then drop(id,trips[id]) end
end).success)

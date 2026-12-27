local gate = assert(Forma.Maps.Find("airport.departure").data[1])
local trips, desk = {}
local ok = {success=true,code="ok",message=""}
local function notify(id,message)
    Forma.Network.SendTo(id,"flight",{message=message})
end
local function fail(id,trip,message)
    if trips[id] ~= trip then return end
    trips[id] = nil
    if not trip.transferring then Forma.Interactions.Cancel(desk.data,id) end
    notify(id,message .. ". Visit the desk again.")
end
desk = Forma.Interactions.Register(gate.entity,"flight",3,function(ctx)
    if ctx.phase == "begin" then
        if trips[ctx.player] then
            return {success=false,code="conflict",message="Trip already pending"}
        end
        local sent = Forma.Network.SendTo(ctx.player,"depart",{open=true})
        if not sent.success then return sent end
        trips[ctx.player] = {}
    elseif ctx.phase == "cancel" then
        local trip = trips[ctx.player]
        if trip and not trip.transferring then trips[ctx.player] = nil end
    end
    return ok
end)
assert(desk.success)

local function poll(id,trip)
    if trips[id] ~= trip then return end
    local pending = Forma.Connections.Request(id,trip.route,function(reply)
        if trips[id] ~= trip then return end
        if not reply.success or reply.data.status == "denied" then
            return fail(id,trip,"Admission refused")
        end
        if reply.data.status == "queued" then
            notify(id,"Queue position " .. reply.data.position)
            local wait = Forma.Timers.SetTimeout(3000,function() poll(id,trip) end)
            if not wait.success then fail(id,trip,wait.code) end
            return
        end
        if reply.data.status ~= "approved" or not reply.data.token then
            return fail(id,trip,"Invalid ticket")
        end
        local player = Forma.Players.Find(id)
        local info = player.success and Forma.Player.GetInfo(player.data)
        if not info or not info.success or not info.data.character then
            return fail(id,trip,"Select a character")
        end
        local near = Forma.Interactions.Complete(desk.data,id)
        if not near.success then return fail(id,trip,near.code) end
        trip.transferring = true
        local move = Forma.Travel.Transfer(id,info.data.character,reply.data.token,"airport.arrival",function(r)
            if trips[id] ~= trip then return end
            if r.success then trips[id] = nil else fail(id,trip,r.code) end
        end)
        if not move.success then fail(id,trip,move.code) end
    end)
    if not pending.success then fail(id,trip,pending.code) end
end

assert(Forma.Network.On("route",{fields={destination="string"}},function(ctx,p)
    local id = ctx.sender
    local trip = trips[id]
    if not trip or trip.route then return {success=false,code="conflict",message="No open desk"} end
    if p.destination ~= "north" and p.destination ~= "coast" then
        fail(id,trip,"Cancelled")
        return ok
    end
    trip.route = p.destination
    local check = Forma.Connections.IsAllowed(id,trip.route,function(r)
        if r.success and r.data then poll(id,trip) else fail(id,trip,"Not whitelisted") end
    end)
    if not check.success then fail(id,trip,check.code) end
    return ok
end).success)

-- Destination startup gate. Transfer resolves and reserves the first clear anchor at commit.
local arrivals = Forma.Maps.Find("airport.arrival")
assert(arrivals.success and #arrivals.data > 0,"Destination has no arrivals")

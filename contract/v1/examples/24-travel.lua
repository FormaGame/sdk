-- Server, single destination. See airport for queue polling.
local gates = Forma.Maps.Find("airport.departure")
local gate = assert(gates.success and gates.data[1], "Missing departure desk")
local registration, active = nil, {}
registration = Forma.Interactions.Register(assert(gate.entity),"depart",2,function(ctx)
    local id = ctx.player
    active[id] = nil
    if ctx.phase == "begin" then
        local player = Forma.Players.Find(id)
        if not player.success then return player end
        local info = Forma.Player.GetInfo(player.data)
        if not info.success then return info end
        local character = info.data.character
        if not character then return {success=false,code="not_found",message="Select a character"} end
        local attempt = {}
        active[id] = attempt
        local task = Forma.Connections.Request(id,"north",function(r)
            if active[id] ~= attempt then return end
            active[id] = nil
            if not r.success or r.data.status ~= "approved" then
                Forma.Interactions.Cancel(registration.data,id)
                return
            end
            if not Forma.Interactions.Complete(registration.data,id).success then return end
            local move = Forma.Travel.Transfer(id,character,r.data.token,"airport.arrival",
                function(done) Forma.Log.Info(done.code) end)
            if not move.success then Forma.Log.Warn(move.code) end
        end)
        if not task.success then active[id] = nil return task end
    end
    return {success=true,code="ok",message=""}
end)
assert(registration.success)

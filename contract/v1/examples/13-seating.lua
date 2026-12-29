local locations = Forma.Maps.Find("interaction.seat")
local chair = assert(locations.success and locations.data[1], "Missing seat anchor")
local seat, timers = nil, {}
seat = Forma.Interactions.Register(assert(chair.entity),"interaction.seat",1.5,function(ctx)
    local id = ctx.player
    if timers[id] then
        Forma.Timers.Clear(timers[id])
        timers[id] = nil
    end
    if ctx.phase == "begin" then
        local scheduled = Forma.Timers.SetTimeout(5000,function(timer)
            if timers[id] ~= timer then return end
            timers[id] = nil
            Forma.Interactions.Complete(seat.data,id)
        end)
        if not scheduled.success then return scheduled end
        timers[id] = scheduled.data
    end
    return {success=true,code="ok",message=""}
end)
assert(seat.success)

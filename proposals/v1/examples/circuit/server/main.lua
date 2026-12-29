-- A valid lap starts at the grid and passes every checkpoint in catalog ID order.
local lap, track = {}, {}
for _,tag in ipairs({"racing.start","racing.checkpoint","racing.finish"}) do
    local found = Forma.Maps.Find(tag)
    assert(found.success and #found.data > 0)
    for _,anchor in ipairs(found.data) do track[#track+1] = anchor end
end
for i,anchor in ipairs(track) do
    local p = anchor.transform.position
    local box = {min={x=p.x-2,y=p.y-2,z=p.z-1},max={x=p.x+2,y=p.y+2,z=p.z+3}}
    assert(Forma.Zones.Register(box,function(id,inside)
        if not inside then return end
        local player = Forma.Players.Find(id)
        local pawn = player.success and Forma.Player.GetPawn(player.data)
        local car = pawn and pawn.success and Forma.Vehicles.GetState(pawn.data)
        if not car or not car.success or not car.data.seats[1] or car.data.seats[1].player ~= id then
            lap[id] = nil
            return
        end
        local now = Forma.Time.Get()
        if not now.success then return end
        if i == 1 then
            lap[id] = {next=2,start=now.data.monotonicMs,car=pawn.data}
        elseif lap[id] and lap[id].next == i and lap[id].car == pawn.data then
            if i == #track then
                local elapsed = now.data.monotonicMs - lap[id].start
                lap[id] = nil
                Forma.Network.SendTo(id,"lap",{milliseconds=elapsed})
            else
                lap[id].next = i+1
            end
        else
            lap[id] = nil
        end
    end).success)
end
assert(Forma.Server.OnConnection(function(id,joined) if not joined then lap[id]=nil end end).success)

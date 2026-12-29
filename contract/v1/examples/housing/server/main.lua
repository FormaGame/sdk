-- One private unit in the fixture map. The host grants housing.owner to its tenant.
local door = Forma.Maps.Find("housing.interior")
assert(door.success and door.data[1])
local room = Forma.Instances.Create("demo.apartment")
assert(room.success)
local entrance
entrance = Forma.Interactions.Register(assert(door.data[1].entity),"enter",2,function(ctx)
    if ctx.phase=="begin" then
        local granted = Forma.Permissions.Has("housing.owner",ctx.player)
        if not granted.success or not granted.data then
            return {success=false,code="permission_denied",message="Private residence"}
        end
        return Forma.Interactions.Complete(entrance.data,ctx.player)
    elseif ctx.phase=="complete" then
        local permitted = Forma.Permissions.Has("housing.owner",ctx.player)
        if permitted.success and permitted.data then
            local moved = Forma.Instances.Move(ctx.player,room.data)
            if not moved.success then Forma.Log.Warn(moved.code) end
        end
    end
    return {success=true,code="ok",message=""}
end)
assert(entrance.success)

local desks = Forma.Maps.Find("civic.desk")
assert(desks.success and desks.data[1])
local job
local shifts = {}
job = Forma.Interactions.RegisterProfile(assert(desks.data[1].entity),"demo.clock",
    {label="Clock in",holdMs=750,radius=2,slots=1,defaultAction=true},function(ctx)
        if ctx.phase == "begin" then
            local permit = Forma.Permissions.Has("civic.work",ctx.player)
            if not permit.success or not permit.data then
                return {success=false,code="permission_denied",message="Shift unavailable"}
            end
            return Forma.Interactions.Complete(job.data,ctx.player)
        end
        if ctx.phase == "complete" then
            -- Server-private membership. Never publish a roster through State.
            local permit = Forma.Permissions.Has("civic.work",ctx.player)
            if permit.success and permit.data and not shifts[ctx.player] then
                shifts[ctx.player] = true
                Forma.Log.Info("Shift started")
            end
        end
        return {success=true,code="ok",message=""}
    end)
assert(job.success)
assert(Forma.Server.OnConnection(function(id,joined) if not joined then shifts[id]=nil end end).success)

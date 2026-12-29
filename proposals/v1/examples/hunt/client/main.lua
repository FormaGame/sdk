-- Standalone. One running round per resource.
local current, saving
local function close(round)
    if current ~= round then return end
    current = nil
    if round.timer then Forma.Timers.Clear(round.timer) end
    for _,item in ipairs(round.items) do
        Forma.Interactions.Unregister(item.hook)
        if item.entity then Forma.Entities.Destroy(item.entity) end
    end
end

local function finish(round)
    if current ~= round then return end
    close(round)
    Forma.Notifications.Show("Final score " .. round.score,3000)
    local key = {scope="player",subject=round.player,name="best"}
    saving = true
    local function saved(result)
        saving = false
        if not result.success then Forma.Log.Warn(result.code) end
    end
    local read = Forma.Storage.Read(key,function(r)
        if not r.success and r.code ~= "missing_key" then return saved(r) end
        local old = r.data or {value=0,revision=0}
        if (old.value or 0) >= round.score then return saved({success=true}) end
        local write = Forma.Storage.Write({key=key,value=round.score,revision=old.revision},saved)
        if not write.success then saved(write) end
    end)
    if not read.success then saved(read) end
end

local function start()
    if saving then return {success=false,code="conflict",message="Saving score"} end
    if current then close(current) end
    local points = Forma.Maps.Find("hunt.token")
    if not points.success then return points end
    if #points.data == 0 then
        return {success=false,code="not_found",message="No token anchors"}
    end
    local me = Forma.Player.GetLocal()
    if not me.success then return me end
    local info = Forma.Player.GetInfo(me.data)
    if not info.success then return info end
    if #points.data > 128 then return {success=false,code="quota_exceeded",message="Too many anchors"} end
    local round = {score=0,left=30,items={},player=info.data.id}
    current = round
    for _,point in ipairs(points.data) do
        local token = Forma.Entities.Create("demo.token",point.transform)
        if not token.success then close(round) return token end
        local snapshot = Forma.Entities.GetInfo(token.data)
        if not snapshot.success then
            Forma.Entities.Destroy(token.data)
            close(round)
            return snapshot
        end
        local item = {entity=token.data}
        local hook = Forma.Interactions.Register(snapshot.data.id,"collect",2,function(ctx)
            if current == round and ctx.phase == "begin" and not item.taken then
                local result = Forma.Interactions.Complete(item.hook,ctx.player)
                if not result.success then return result end
                item.taken = true
                local hidden = Forma.Interactions.SetAvailable(item.hook,false)
                if not hidden.success then Forma.Log.Warn(hidden.code) end
                local removed = Forma.Entities.Destroy(item.entity)
                if removed.success then item.entity = nil else Forma.Log.Warn(removed.code) end
                round.score = round.score+1
                Forma.Notifications.Show("Found " .. round.score .. "/" .. #round.items,800)
                if round.score == #round.items then finish(round) end
            end
            return {success=true,code="ok",message=""}
        end)
        if not hook.success then Forma.Entities.Destroy(token.data) close(round) return hook end
        item.hook = hook.data
        table.insert(round.items,item)
    end
    local timer = Forma.Timers.SetInterval(1000,function()
        if current ~= round then return end
        round.left = round.left-1
        if round.left == 0 then finish(round)
        else Forma.Notifications.Show(round.left .. " ticks left",900) end
    end)
    if not timer.success then close(round) return timer end
    round.timer = timer.data
    return {success=true,code="ok",message="Collect all tokens in 30 ticks. Run hunt to restart."}
end
assert(Forma.Commands.Register("hunt",{description="Start or restart the hunt",execute=start}).success)
assert(Forma.Resources.OnStop(function() if current then close(current) end end).success)

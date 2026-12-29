-- demo.pilot, standalone. Startup only declares offers. Work runs after activation.
local function success() return {success=true,code="ok",message=""} end
-- A cooked map profile resolves a map and spawn before world startup.
assert(Forma.Features.Register("map",{interfaceVersion="1.0.0",profile="demo.island"},success).success)
assert(Forma.Features.Register("controller",{interfaceVersion="1.0.0",profile="demo.walker"},success).success)
assert(Forma.Features.Register("movement",{interfaceVersion="1.0.0",profile="demo.jog"},success).success)

local input
assert(Forma.Features.Register("input",{interfaceVersion="1.0.0"},function(active)
    if active then
        local r=Forma.Input.Register("inspect",{keyboard="I",gamepad="X"},function(phase)
            if phase=="pressed" then
                local target=Forma.Interactions.GetFocus()
                if target.success and target.data.entity then
                    Forma.Notifications.Show(target.data.entity,1500)
                end
            end
        end)
        if not r.success then return r end
        input=r.data
    elseif input then
        Forma.Subscriptions.Unsubscribe(input)
        input=nil
    end
    return success()
end).success)

-- Wait for readiness, since activation precedes the local pawn.
local function watch(slot)
    local pending, view, selection, currentEpoch
    local function clear()
        if view then Forma.Camera.Destroy(view) view=nil end
    end
    local function ready(state)
        if currentEpoch ~= state.epoch or not state.player or (state.character and slot=="selection") then
            clear()
            if pending then Forma.Tasks.Cancel(pending) pending=nil end
            if selection then Forma.Tasks.Cancel(selection) selection=nil end
        end
        currentEpoch=state.epoch
        if not state.player then return end
        local player=Forma.Player.GetLocal()
        if not player.success then return end
        if slot=="camera" then
            if not state.character then clear() return end
            local info=Forma.Player.GetInfo(player.data)
            if view or not info.success then return end
            local created=Forma.Camera.Create(info.data.transform,70)
            if not created.success then return end
            view=created.data
            if not Forma.Camera.Follow(view,player.data,"third").success or
                not Forma.Camera.Blend(view,250).success then clear() end
        elseif not state.character and not pending and not selection then
            local controls=Forma.Player.GetId(player.data)
            if not controls.success then return end
            local queued
            queued=Forma.Character.List(controls.data,function(roster)
                if pending~=queued.data then return end
                pending=nil
                if not roster.success or not roster.data[1] then return end
                local chosen
                chosen=Forma.Character.Select(player.data,roster.data[1].id,function()
                    if selection==chosen.data then selection=nil end
                end)
                if chosen.success then selection=chosen.data end
            end)
            if queued.success then pending=queued.data end
        end
    end
    local sub
    return function(active)
        if active then
            local r=Forma.Runtime.OnReadiness(ready)
            if not r.success then return r end
            sub=r.data
        else
            if sub then Forma.Subscriptions.Unsubscribe(sub) sub=nil end
            if pending then Forma.Tasks.Cancel(pending) pending=nil end
            if selection then Forma.Tasks.Cancel(selection) selection=nil end
            clear()
        end
        return success()
    end
end
assert(Forma.Features.Register("camera",{interfaceVersion="1.0.0"},watch("camera")).success)
assert(Forma.Features.Register("selection",{interfaceVersion="1.0.0"},watch("selection")).success)

local deaths
assert(Forma.Features.Register("respawn",{interfaceVersion="1.0.0"},function(active)
    if active then
        local r=Forma.NativeEvents.Subscribe("health.died",{},function(e)
            if not e.player then return end
            local queued=Forma.Character.Respawn(e.player,"spawn.default",function(done)
                if not done.success then Forma.Log.Warn(done.code) end
            end)
            if not queued.success then Forma.Log.Warn(queued.code) end
        end)
        if not r.success then return r end
        deaths=r.data
    elseif deaths then
        Forma.Subscriptions.Unsubscribe(deaths)
        deaths=nil
    end
    return success()
end).success)

assert(Forma.Features.Register("combat",{interfaceVersion="1.0.0"},success).success)
assert(Forma.Features.Register("damage",{interfaceVersion="1.0.0"},success).success)
assert(Forma.Features.Register("weather",{interfaceVersion="1.0.0"},success).success)
assert(Forma.Features.Register("minimap",{interfaceVersion="1.0.0"},success).success)

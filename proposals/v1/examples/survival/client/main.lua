-- Survival gameplay: Lua-owned hunger/thirst/temperature rules composed with StatusEffects, Weather, and Health.
assert(Forma.StatusEffects.Register({
    id = "hypothermia",
    durationMs = 30000,
    tickIntervalMs = 2000,
    maxStacks = 3,
    stackPolicy = "stack",
    tags = {"cold", "environmental"}
}).success)

local tickTimer = Forma.Timers.SetInterval(5000, function()
    local localP = Forma.Player.GetLocal()
    if not localP.success then return end
    local pawn = Forma.Player.GetPawn(localP.data)
    local info = Forma.Player.GetInfo(localP.data)
    if not pawn.success or not info.success then return end
    local w = Forma.Weather.GetLocalState(info.data.transform.position)
    if w.success and w.data.temperatureC < 0 then
        Forma.StatusEffects.Apply(pawn.data, "hypothermia", 1)
    else
        Forma.Health.SetRegeneration(pawn.data, {ratePerSecond = 1.5, delayMs = 3000, enabled = true})
    end
end)

Forma.Resources.OnStop(function()
    if tickTimer.success then Forma.Timers.Clear(tickTimer.data) end
end)

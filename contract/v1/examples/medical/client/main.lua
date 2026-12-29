-- Medical response: bleeding status effect, incapacitation, and paramedic revival flow.
assert(Forma.StatusEffects.Register({
    id = "bleeding",
    durationMs = 20000,
    tickIntervalMs = 2000,
    maxStacks = 5,
    stackPolicy = "stack",
    tags = {"injury"}
}).success)

local sub = Forma.NativeEvents.Subscribe("health.incapacitated", {}, function(ev)
    Forma.Log.Info("Medical alert for entity " .. ev.entity .. ": " .. ev.reason)
end)

local reviveCmd = Forma.Commands.Register("revive", {
    description = "Revive the local character",
    arguments = {},
    execute = function()
        local p = Forma.Player.GetLocal()
        if not p.success then return p end
        local pawn = Forma.Player.GetPawn(p.data)
        if not pawn.success then return pawn end
        Forma.StatusEffects.Remove(pawn.data, "bleeding")
        return Forma.Health.Revive(pawn.data, 60)
    end
})

Forma.Resources.OnStop(function()
    if sub.success then Forma.Subscriptions.Unsubscribe(sub.data) end
    if reviveCmd.success then Forma.Commands.Unregister("revive") end
end)

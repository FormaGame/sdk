-- Standalone fixture. Start after world readiness and possession.
local player = Forma.Player.GetLocal()
assert(player.success)
local pawn = Forma.Player.GetPawn(player.data)
assert(pawn.success)
local snapshot = Forma.Entities.GetInfo(pawn.data)
assert(snapshot.success)
local filter = {entity=snapshot.data.id}
local shield = Forma.Hooks.Before("damage.apply",10,filter,function(ctx)
    if ctx.kind ~= "demo.frost" then return {action="pass"} end
    return {action="patch",patch={amount=ctx.amount * 0.5}}
end)
assert(shield.success)
local health = Forma.NativeEvents.Subscribe("health.changed",filter,function(event)
    Forma.Log.Info("Health "..event.current)
end)
if not health.success then
    Forma.Hooks.Remove(shield.data)
    error(health.code)
end
assert(Forma.Resources.OnStop(function()
    Forma.Subscriptions.Unsubscribe(health.data)
    Forma.Hooks.Remove(shield.data)
end).success)

-- Score counts confirmed eliminations across this instance. Do not apply a hit twice.
local score = 0
assert(Forma.NativeEvents.Subscribe("health.died",{},function()
    score = score + 1
    Forma.State.Set("eliminations",score)
end).success)
assert(Forma.Damage.OnHit(function(hit)
    local target = Forma.Entities.Find(hit.target)
    if not target.success then return end
    local changed = Forma.Health.Change(target.data,-hit.amount)
    if not changed.success then Forma.Log.Warn(changed.code) end
end).success)
assert(Forma.Hooks.Before("damage.apply",5,{},function(ctx)
    if ctx.kind=="demo.training" then return {action="cancel"} end
    return {action="patch",patch={amount=math.min(25,ctx.amount)}}
end).success)

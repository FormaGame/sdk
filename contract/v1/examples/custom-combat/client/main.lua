-- Custom non-lethal tag blaster, simulated projectiles, melee parry, and damage hook interception.
assert(Forma.Weapons.RegisterDefinition({
    id = "tag.blaster",
    asset = "demo.tagger",
    slot = "primary",
    fireModes = {"single"},
    magazineCapacity = 12,
    cooldownMs = 250,
    nonLethal = true
}).success)

local hook = Forma.Hooks.Before("damage.apply", 50, {}, function(ctx)
    if ctx.kind == "tag.paint" then
        return {action = "patch", patch = {amount = 0}}
    end
    return {action = "pass"}
end)

local fireCmd = Forma.Commands.Register("tag.shoot", {
    description = "Fire a non-lethal paint projectile",
    arguments = {},
    execute = function()
        local p = Forma.Player.GetLocal()
        if not p.success then return p end
        local pawn = Forma.Player.GetPawn(p.data)
        local info = Forma.Player.GetInfo(p.data)
        if not pawn.success or not info.success then return {success = false, code = "not_found", message = "No pawn"} end
        return Forma.Weapons.SpawnProjectile(pawn.data, {
            asset = "demo.paintball",
            origin = info.data.transform.position,
            velocity = {x = 25, y = 0, z = 2},
            gravityScale = 0.5,
            lifetimeMs = 3000,
            damageKind = "tag.paint",
            damageAmount = 10
        })
    end
})

Forma.Resources.OnStop(function()
    if hook.success then Forma.Hooks.Remove(hook.data) end
    if fireCmd.success then Forma.Commands.Unregister("tag.shoot") end
end)

-- Custom movement and parkour: registers profile with double-jump/wallrun support, modifiers, and traversal.
local profile = {
    mode = "parkour",
    walk = 2.0,
    jog = 3.6,
    run = 5.5,
    sprint = 9.0,
    jumpSpeed = 7.2,
    maxJumps = 2,
    jumpHoldMs = 180,
    acceleration = 22.0,
    braking = 24.0,
    gravityScale = 0.95,
    airControl = 0.55,
    friction = 7.5,
    stepHeight = 0.6,
    slopeDegrees = 52.0,
    facing = "velocity"
}
Forma.Movement.RegisterProfile("demo.parkour", profile)

local modHandle
local localP = Forma.Player.GetLocal()
if localP.success then
    local pawn = Forma.Player.GetPawn(localP.data)
    if pawn.success then
        Forma.Movement.ApplyProfile(pawn.data, profile)
        local mod = Forma.Movement.AddModifier(pawn.data, {
            id = "adrenaline",
            speedMultiplier = 1.15,
            jumpMultiplier = 1.1,
            gravityMultiplier = 1.0,
            airControlOffset = 0.1,
            priority = 10,
            durationMs = 8000
        })
        if mod.success then modHandle = mod.data end
    end
end

Forma.Resources.OnStop(function()
    if modHandle then Forma.Movement.RemoveModifier(modHandle) end
    local p = Forma.Player.GetLocal()
    if p.success then
        local pawn = Forma.Player.GetPawn(p.data)
        if pawn.success then Forma.Movement.ResetProfile(pawn.data) end
    end
end)

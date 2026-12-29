-- Police interaction: server-authoritative dispatch channel, detain freeze, emergency lights, and audit log.
assert(Forma.Voice.CreateChannel({
    channel = "police.dispatch",
    kind = "radio",
    maxMembers = 64,
    spatial = false
}).success)

local detainHook = Forma.Commands.Register("detain", {
    description = "Detain a suspect player",
    arguments = {{name = "target", type = "string", required = true}},
    execute = function(ctx)
        local isOfficer = Forma.Permissions.HasRole("police", ctx.player)
        if not isOfficer.success or not isOfficer.data then
            return {success = false, code = "permission_denied", message = "Officer role required"}
        end
        local targetId = tostring(ctx.args.target)
        local frozen = Forma.Player.SetFrozen(targetId, true)
        if frozen.success then
            Forma.Server.Audit("police.detain", targetId, {by = ctx.player or "console"})
        end
        return frozen
    end
})

Forma.Resources.OnStop(function()
    Forma.Voice.DestroyChannel("police.dispatch")
    if detainHook.success then Forma.Commands.Unregister("detain") end
end)

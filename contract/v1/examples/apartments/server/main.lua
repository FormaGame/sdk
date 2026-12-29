-- Private apartment instances: isolate players into per-owner server routing instances with custom interior config.
local activeInstances = {}

local cmd = Forma.Commands.Register("apt.enter", {
    description = "Enter private apartment instance",
    arguments = {},
    execute = function(ctx)
        if not ctx.player then
            return {success = false, code = "invalid_arguments", message = "Player required"}
        end
        local inst = Forma.Instances.Create("demo.apartment")
        if not inst.success then return inst end
        activeInstances[ctx.player] = inst.data
        Forma.Instances.Configure(inst.data, {
            visible = false,
            populationEnabled = false,
            requiredPermission = "housing.owner"
        })
        Forma.Interiors.Configure({interior = "apt.01", enabled = true, variant = "modern"})
        return Forma.Instances.Move(ctx.player, inst.data)
    end
})

Forma.Resources.OnStop(function()
    if cmd.success then Forma.Commands.Unregister("apt.enter") end
    for playerId, inst in pairs(activeInstances) do
        Forma.Instances.RemovePlayer(playerId)
        Forma.Instances.Destroy(inst)
    end
end)

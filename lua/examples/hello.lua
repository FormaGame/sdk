local result = Forma.Commands.Register("hello", {
    description = "Say hello",
    execute = function(ctx)
        return {success = true, code = "ok", message = "Hello from " .. ctx.resource}
    end
})
if not result.success then error(result.message) end

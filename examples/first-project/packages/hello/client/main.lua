-- Minimal Hello World resource demonstrating lifecycle, logging, and command registration.
local running = true
Forma.Resources.OnStart(function()
    Forma.Log.Info("Hello from demo.hello")
end)
Forma.Resources.OnStop(function()
    running = false
    Forma.Commands.Unregister("hello")
    Forma.Log.Info("demo.hello stopped cleanly")
end)
assert(Forma.Commands.Register("hello", {
    description = "Print a greeting",
    arguments = {},
    execute = function()
        if not running then return {success = false, code = "resource_stopping", message = "Stopping"} end
        Forma.Log.Info("Welcome to Forma!")
        return {success = true, code = "ok", message = "Greeted"}
    end
}).success)

local result = Forma.Commands.Execute("example add", {5, 10})
if not result.success then Forma.Log.Warn(result.message) end

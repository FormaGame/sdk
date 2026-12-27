local current = Forma.Resources.GetCurrent()
assert(Forma.Resources.OnStart(function() Forma.Log.Info(current.id .. " started") end).success)
assert(Forma.Resources.OnStop(function() Forma.Log.Info(current.id .. " stopped") end).success)

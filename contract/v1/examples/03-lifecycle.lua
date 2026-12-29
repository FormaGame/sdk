local id = Forma.Resources.GetCurrent().id
assert(Forma.Resources.OnStart(function() Forma.Log.Info(id .. " ready") end).success)
assert(Forma.Resources.OnStop(function() Forma.Log.Info(id .. " stopping") end).success)

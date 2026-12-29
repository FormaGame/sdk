local listener = Forma.Events.On("round.end",function() Forma.Log.Info("End") end)
assert(listener.success)
assert(Forma.Resources.OnStop(function() Forma.Events.Off(listener.data) end).success)

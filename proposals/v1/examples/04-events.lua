assert(Forma.Events.Once("round.end",function(score) Forma.Log.Info("Score " .. score) end).success)
assert(Forma.Events.Emit("round.end",5).data.delivered == 1)
assert(Forma.Events.Emit("round.end",6).data.delivered == 0)

local left = 3
assert(Forma.Timers.SetInterval(1000,function(timer)
    left = left - 1
    if left == 0 then Forma.Timers.Clear(timer) end
    Forma.Log.Info(tostring(left))
end).success)

local spawn = Forma.Spawns.Find("haunt.guard")
assert(spawn.success and spawn.data[1])
local guard = Forma.AI.Spawn("demo.guard",spawn.data[1].transform,
    {behaviour="demo.wait",faction="ghost",perception="demo.sight",crowd="demo.solo"})
assert(guard.success)
local chase
assert(Forma.Timers.SetInterval(500,function()
    if chase then return end
    local seen = Forma.AI.Perception(guard.data)
    if not seen.success or not seen.data[1] then return end
    local task = Forma.AI.Order(guard.data,{kind="pursue",target=seen.data[1].source,distance=2},function(r)
        chase = nil
        Forma.State.Set("alarm",false)
    end)
    if task.success then chase=task.data Forma.State.Set("alarm",true) end
end).success)

local player=Forma.Player.GetLocal()
assert(player.success)
local actor=Forma.Player.GetInfo(player.data)
local spawn=Forma.Spawns.Find("wild.den")
assert(actor.success and spawn.success and spawn.data[1])
local wolf=Forma.Entities.Create("demo.wolf",spawn.data[1].transform)
assert(wolf.success)
local possession=Forma.Player.Possess(actor.data.id,wolf.data,"demo.canine",function(r)
    if not r.success then Forma.Entities.Destroy(wolf.data) return end
    local clip=Forma.Animation.GetClip("demo.howl")
    if not clip.success then return end
    local track
    assert(Forma.Input.Register("howl",{keyboard="H",gamepad="X"},function(phase)
        if phase~="pressed" or track then return end
        local task=Forma.Animation.PlayOn(wolf.data,clip.data.id,
            {layer="upper",rate=1,loop=false,blendMs=120},function() track=nil end)
        if task.success then track=task.data end
    end).success)
end)
if not possession.success then Forma.Entities.Destroy(wolf.data) end

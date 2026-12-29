local pad = Forma.Spawns.Find("build.pad")
assert(pad.success and pad.data[1])
local prop = Forma.Entities.Create("demo.post",pad.data[1].transform)
assert(prop.success)
local added = Forma.Components.Add(prop.data,"light",{
    color={r=1,g=0.8,b=0.5,a=1},intensity=320,range=6
})
if not added.success then Forma.Entities.Destroy(prop.data) error(added.code) end
assert(Forma.Input.Register("toggle",{keyboard="L",gamepad="Y"},function(phase)
    if phase ~= "pressed" then return end
    local current = Forma.Components.Get(added.data)
    if not current.success then return end
    local result = Forma.Components.Update(added.data,"light",{
        revision=current.data.revision,enabled=not current.data.enabled
    })
    if not result.success then Forma.Log.Warn(result.code) end
end).success)

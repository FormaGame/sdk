local design = Forma.Textures.Compose({"demo.cotton","demo.stripes","mybrand.logo"})
local stand = Forma.Previews.Create("demo.mannequin")
if design.success and stand.success then
    assert(Forma.Previews.Apply(stand.data,"shirt",design.data).success)
end

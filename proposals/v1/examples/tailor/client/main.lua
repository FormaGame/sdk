local player = Forma.Player.GetLocal()
assert(player.success)
local current = Forma.Character.Get(player.data)
local template = Forma.Clothing.GetTemplate("demo.shirt")
assert(current.success and template.success)
local design = Forma.Clothing.ValidateDesign(current.data.body,{
    template=template.data.id,revision=template.data.revision,slot=template.data.slot,
    tint={r=0.15,g=0.5,b=0.85,a=1},layers={}
})
assert(design.success)
local preview = Forma.Previews.Create(current.data.body,current.data)
assert(preview.success)
local drawn = Forma.Previews.ShowDesign(preview.data,design.data)
if not drawn.success then Forma.UI.Destroy(preview.data) error(drawn.code) end
local ask = Forma.UI.Confirm("List this design for 10 credits?",function(reply)
    Forma.UI.Destroy(preview.data)
    if not reply.success or not reply.data then return end
    local saved = Forma.Storage.Write({key={scope="resource",name="listing.blue"},revision=0,
        value={design=design.data,price=10}},function(result)
        Forma.Notifications.Show(result.success and "Listed" or result.code,2000)
    end)
    if not saved.success then Forma.Log.Warn(saved.code) end
end)
if not ask.success then Forma.UI.Destroy(preview.data) error(ask.code) end

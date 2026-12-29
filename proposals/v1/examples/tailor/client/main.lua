local player = Forma.Player.GetLocal()
assert(player.success)
local current = Forma.Character.Get(player.data)
local template = Forma.Clothing.GetTemplate("demo.shirt")
assert(current.success and template.success)
local id = assert(Forma.Player.GetId(player.data).data)
local original = assert(Forma.Clothing.GetOutfit(id).data)
local fit = Forma.Clothing.IsCompatible(current.data.body, template.data.slot, template.data.id)
assert(fit.success and fit.data)
local pattern = assert(template.data.images[1])
local logo = assert(template.data.images[2])
local design = Forma.Clothing.ValidateDesign(current.data.body,{
    template=template.data.id,revision=template.data.revision,slot=template.data.slot,
    tint={r=0.15,g=0.5,b=0.85,a=1},layers={
        {image=pattern,offset={x=0.5,y=0.5},scale={x=1,y=1},rotation=0},
        {image=logo,offset={x=0.38,y=0.24},scale={x=0.15,y=0.15},rotation=12}
    }
})
assert(design.success)
local pose = {position={x=2,y=0,z=0},rotation={pitch=0,yaw=180,roll=0},scale={x=1,y=1,z=1}}
local mannequin = assert(Forma.Entities.Create("demo.mannequin",pose).data)
local shown = Forma.Clothing.PreviewOnMannequin(mannequin,{
    body=original.body,revision=original.revision,layers=original.layers,designs={design.data}
})
if not shown.success then Forma.Entities.Destroy(mannequin) error(shown.code) end
local preview = Forma.Previews.Create(current.data.body,current.data)
if not preview.success then Forma.Entities.Destroy(mannequin) error(preview.code) end
local drawn = Forma.Previews.ShowDesign(preview.data,design.data)
if not drawn.success then Forma.Entities.Destroy(mannequin) Forma.UI.Destroy(preview.data) error(drawn.code) end
local ask = Forma.UI.Confirm("List this design for 10 credits?",function(reply)
    Forma.Entities.Destroy(mannequin)
    Forma.UI.Destroy(preview.data)
    if not reply.success or not reply.data then return end
    local saved = Forma.Storage.Write({key={scope="resource",name="listing.blue"},revision=0,
        value={design=design.data,price=10}},function(result)
        if not result.success then Forma.Log.Warn(result.code) return end
        Forma.Notifications.Show("Listed",2000)
        local applied = Forma.Clothing.ApplyDesign(player.data,design.data)
        if not applied.success then Forma.Log.Warn(applied.code) return end
        local function restore()
            local task = Forma.Clothing.ApplyOutfit(id,original,function(done)
                if not done.success then Forma.Log.Warn(done.code) end
            end)
            if not task.success then Forma.Log.Warn(task.code) end
        end
        local prompt = Forma.UI.Confirm("Finish preview and restore outfit?",restore)
        if not prompt.success then restore() end
    end)
    if not saved.success then Forma.Log.Warn(saved.code) end
end)
if not ask.success then Forma.Entities.Destroy(mannequin) Forma.UI.Destroy(preview.data) error(ask.code) end

-- Farming simulator: crop batch spawning, polygonal field zone, sun check, and harvest interaction.
local spawned = {}
local fieldZone = Forma.Zones.RegisterShape({
    id = "farm.field.north",
    kind = "polygon",
    center = {x = 20, y = 20, z = 0},
    polygon = {{x = 10, y = 10}, {x = 30, y = 10}, {x = 30, y = 30}, {x = 10, y = 30}},
    minZ = -2,
    maxZ = 10
}, function(playerId, inside)
    if inside then Forma.Log.Info("Entered crop field: " .. playerId) end
end)

local batch = Forma.Entities.CreateBatch({
    {asset = "forma.crop.wheat", pose = {position = {x = 15, y = 15, z = 0}, rotation = {pitch = 0, yaw = 0, roll = 0}, scale = {x = 1, y = 1, z = 1}}, tags = {"crop"}},
    {asset = "forma.crop.wheat", pose = {position = {x = 17, y = 15, z = 0}, rotation = {pitch = 0, yaw = 0, roll = 0}, scale = {x = 1, y = 1, z = 1}}, tags = {"crop"}}
})
if batch.success then spawned = batch.data end

local sun = Forma.Environment.GetSunState()
if sun.success and sun.data.daylight > 0.2 then
    Forma.Log.Info("Daylight suitable for crop growth")
end

local harvest = Forma.Interactions.RegisterByTag("crop", {
    label = "Harvest wheat", holdMs = 500, radius = 2.0, slots = 1, defaultAction = true
}, function(ctx)
    return {success = true, code = "ok", message = "Harvested " .. ctx.target}
end)

Forma.Resources.OnStop(function()
    if fieldZone.success then Forma.Zones.Remove(fieldZone.data) end
    if harvest.success then Forma.Interactions.Unregister(harvest.data) end
    for _, ent in ipairs(spawned) do Forma.Entities.Destroy(ent) end
end)

-- Vehicle customization garage: discover compatible parts, preview, apply, and restore.
local spawn = {position = {x = 0, y = 0, z = 0.5}, rotation = {pitch = 0, yaw = 0, roll = 0}, scale = {x = 1, y = 1, z = 1}}
local veh = Forma.Vehicles.Create("demo.coupe", spawn)
if veh.success then
    local catalog = Forma.Vehicles.GetCustomizationCatalog("demo.coupe")
    if catalog.success then
        local draft = {
            primaryPaint = {r = 0.85, g = 0.12, b = 0.15, a = 1},
            secondaryPaint = {r = 0.08, g = 0.08, b = 0.1, a = 1},
            paintFinish = "pearlescent",
            windowTint = 0.65,
            dirtLevel = 0.0
        }
        Forma.Vehicles.PreviewVisuals(veh.data, draft)
        Forma.Vehicles.SetVisuals(veh.data, draft)
        Forma.Vehicles.SetPlate(veh.data, "GARAGE1", "sport")
    end
end

Forma.Resources.OnStop(function()
    if veh.success then
        Forma.Vehicles.RestoreVisuals(veh.data)
        Forma.Entities.Destroy(veh.data)
    end
end)

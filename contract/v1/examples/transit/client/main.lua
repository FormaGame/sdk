-- Public transportation: register bus class, spawn bus & AI driver, queue route stops.
assert(Forma.Vehicles.RegisterDefinition({
    id = "transit.bus",
    asset = "demo.bus",
    class = "bus",
    seatCount = 24,
    maxSpeedKph = 80
}).success)

local busPose = {position = {x = 0, y = 10, z = 0.5}, rotation = {pitch = 0, yaw = 0, roll = 0}, scale = {x = 1, y = 1, z = 1}}
local bus = Forma.Vehicles.Create("demo.bus", busPose)
local driver = Forma.AI.Spawn("demo.npc.driver", busPose, {
    behaviour = "demo.driver",
    faction = "civic",
    perception = "demo.sight",
    crowd = "demo.solo"
})

if bus.success and driver.success then
    Forma.AI.QueueSequence(driver.data, {
        {kind = "driveTo", route = {{x = 0, y = 10, z = 0}, {x = 80, y = 10, z = 0}}},
        {kind = "wait", distance = 0}
    }, 10, function(res)
        Forma.Log.Info("Bus route cycle complete: " .. tostring(res.success))
    end)
end

Forma.Resources.OnStop(function()
    if driver.success then Forma.AI.Despawn(driver.data) end
    if bus.success then Forma.Entities.Destroy(bus.data) end
end)

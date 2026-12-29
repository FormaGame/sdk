-- The fixture has a signed demo.touring envelope and a non-default baseline.
local pose = {position={x=5,y=0,z=0.5}, rotation={pitch=0,yaw=0,roll=0}, scale={x=1,y=1,z=1}}
local car = Forma.Vehicles.Create("demo.coupe", pose)
if not car.success then return end
local preview
local function restore()
    if preview then
        local result = Forma.Subscriptions.Unsubscribe(preview)
        if not result.success then return false end
        preview = nil
    end
    return true
end
Forma.Resources.OnStop(function()
    restore()
    Forma.Entities.Destroy(car.data)
end)

local baseline = Forma.VehicleHandling.Get(car.data)
if not baseline.success then return end
local draft = {}
for field, value in pairs(baseline.data) do draft[field] = value end
local changes = {torque=540, maxRpm=8400, suspensionStiffness=48000, rideHeight=-0.03,
                 tirePressurePsi=29, brakeBias=0.58, downforce=0.85}
for field, value in pairs(changes) do draft[field] = value end
local check = Forma.VehicleHandling.Validate("demo.coupe", draft)
if not check.success or not check.data.valid then return end
local applied = Forma.VehicleHandling.Apply(car.data, "demo.touring", draft)
if not applied.success then return end
preview = applied.data
for field, value in pairs(changes) do
    local current = Forma.VehicleHandling.GetProperty(car.data, field)
    if not current.success or math.abs(current.data - value) > 0.00001 then
        restore()
        return
    end
end
Forma.Log.Info("Tuning preview active until resource stop")

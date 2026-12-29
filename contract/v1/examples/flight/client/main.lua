local localPlayer=Forma.Player.GetLocal()
assert(localPlayer.success)
local info=Forma.Player.GetInfo(localPlayer.data)
local pad=Forma.Spawns.Find("flight.pad")
assert(info.success and pad.success and pad.data[1])
local drone=Forma.Entities.Create("demo.drone",pad.data[1].transform)
assert(drone.success)
local function release()
    local c=Forma.Controls.Get(info.data.id)
    if c.success then
        local owned=Forma.Entities.GetInfo(drone.data)
        if owned.success and c.data.pawn==owned.data.id then
            if not Forma.Player.Unpossess(info.data.id,c.data.epoch).success then return end
        end
    end
    Forma.Entities.Destroy(drone.data)
end
local task=Forma.Player.Possess(info.data.id,drone.data,"demo.flight",function(r)
    if not r.success then return release() end
    local mode=Forma.Movement.SetMode(localPlayer.data,"fly")
    if not mode.success then return release() end
    local camera=Forma.Camera.Create(pad.data[1].transform,75)
    if not camera.success then return release() end
    local offset={position={x=0,y=0,z=0},rotation={pitch=0,yaw=0,roll=0},scale={x=1,y=1,z=1}}
    local lens=Forma.Camera.Attach(camera.data,drone.data,"lens",offset)
    if not lens.success or not Forma.Camera.Blend(camera.data,200).success then
        Forma.Camera.Destroy(camera.data)
        release()
    end
end)
if not task.success then release() end

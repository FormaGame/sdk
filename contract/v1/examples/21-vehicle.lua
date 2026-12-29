local car = Forma.Maps.Find("vehicle.taxi").data[1]
local handle = Forma.Entities.Find(car.entity).data
local id = Forma.Player.GetInfo(Forma.Player.GetLocal().data).data.id
if Forma.Vehicles.GetState(handle).data.seats[1].state == "available" then
    local enter = Forma.Vehicles.Enter(handle,1,id)
    if not enter.success then Forma.Log.Warn(enter.code) end
end

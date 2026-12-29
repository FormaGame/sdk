local bounds = {min={x=0,y=0,z=0},max={x=10,y=10,z=3}}
assert(Forma.Zones.Register(bounds,function(id,inside)
    Forma.Log.Info(id .. (inside and " entered" or " left"))
end).success)

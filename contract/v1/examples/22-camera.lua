local pose = Forma.Maps.Find("camera.start").data[1].transform
local view = Forma.Camera.Create(pose,65).data
assert(Forma.Camera.Blend(view,300).success)
assert(Forma.Timers.SetTimeout(3000,function() Forma.Camera.Restore(view) Forma.Camera.Destroy(view) end).success)

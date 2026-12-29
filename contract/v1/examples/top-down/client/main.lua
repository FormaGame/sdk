-- Top-down / isometric camera experience with cursor click-to-world raycast.
local cam
local created = Forma.Camera.Create({
    position = {x = 0, y = 0, z = 18},
    rotation = {pitch = -75, yaw = 0, roll = 0},
    scale = {x = 1, y = 1, z = 1}
}, 55)

if created.success then
    cam = created.data
    Forma.Camera.SetMode(cam, "topDown")
    Forma.Camera.Configure(cam, {
        mode = "topDown",
        fov = 55,
        zoom = 1.0,
        cameraLag = 8.0,
        collisionTest = false
    })
    Forma.Camera.Blend(cam, 300)
    Forma.Cursor.SetVisible(true)
end

local sub = Forma.Input.Register("select.tile", {keyboard = "MouseLeft", gamepad = "A"}, function(phase)
    if phase == "pressed" then
        local ray = Forma.Screen.Deproject({x = 640, y = 360})
        if ray.success then
            local dest = {
                x = ray.data.origin.x + ray.data.direction.x * 100,
                y = ray.data.origin.y + ray.data.direction.y * 100,
                z = ray.data.origin.z + ray.data.direction.z * 100
            }
            Forma.Physics.Raycast(ray.data.origin, dest)
        end
    end
end)

Forma.Resources.OnStop(function()
    if sub.success then Forma.Subscriptions.Unsubscribe(sub.data) end
    Forma.Cursor.SetVisible(false)
    if cam then
        Forma.Camera.Restore(cam)
        Forma.Camera.Destroy(cam)
    end
end)

assert(Forma.Input.Register("map",{keyboard="M",gamepad="North"},function(phase)
    if phase == "pressed" then Forma.Notifications.Show("Map requested",1000) end
end).success)

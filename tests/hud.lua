local log, callback, refused = {}
Forma = {
    Log = {Info = function(message) log[#log + 1] = message end},
    Features = {Register = function(slot, descriptor, handler)
        assert(slot == "hud" and descriptor.interfaceVersion == "1.0.0")
        if refused then return {success=false, code="permission_denied"} end
        callback = handler
        return {success=true}
    end}
}
dofile("examples/hud-provider/client/main.lua")
assert(callback(true, 1).success and callback(false, 2).success)
assert(log[1]=="HUD acquired 1" and log[2]=="HUD released 2")
refused = true
dofile("examples/hud-provider/client/main.lua")
assert(log[3]=="HUD registration refused permission_denied")

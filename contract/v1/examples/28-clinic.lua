-- demo.clinic selects the clinic entrance semantic before registering.
local places = Forma.Maps.Find("clinic.entry")
assert(places.success and places.data[1])
local spawn = places.data[1].semantic
local registration = Forma.Hooks.Replace("character.respawn",{},function(ctx)
    if ctx.spawn == spawn then return {action="pass"} end
    return {action="patch",patch={spawn=spawn}}
end)
assert(registration.success)

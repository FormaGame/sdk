local routes = {"north","coast"}
local active
assert(Forma.Network.On("depart",{fields={open="boolean",booking="integer"}},function(_,p)
    local booking=p.booking
    active=booking
    local prompt = Forma.UI.Select("Destination",routes,function(choice)
        if active~=booking then return end
        Forma.Network.Send("route",{booking=booking,destination=choice.success and routes[choice.data] or ""})
    end)
    if not prompt.success then Forma.Network.Send("cancel",{booking=booking}) end
    return {success=prompt.success,code=prompt.code,message=prompt.message}
end).success)
assert(Forma.Network.On("flight",{fields={message="string"}},function(_,p)
    return Forma.Notifications.Show(p.message,3000)
end).success)
assert(Forma.Commands.Register("cancelflight",{description="Cancel the pending flight",execute=function()
    if not active then return {success=false,code="conflict",message="No booking"} end
    return Forma.Network.Send("cancel",{booking=active})
end}).success)

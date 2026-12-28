local routes = {"north","coast"}
assert(Forma.Network.On("depart",{fields={open="boolean"}},function()
    local prompt = Forma.UI.Select("Destination",routes,function(choice)
        Forma.Network.Send("route",{destination=choice.success and routes[choice.data] or ""})
    end)
    return {success=prompt.success,code=prompt.code,message=prompt.message}
end).success)
assert(Forma.Network.On("flight",{fields={message="string"}},function(_,p)
    return Forma.Notifications.Show(p.message,3000)
end).success)
assert(Forma.Commands.Register("cancelflight",{description="Cancel the pending flight",execute=function()
    return Forma.Network.Send("cancel",{})
end}).success)

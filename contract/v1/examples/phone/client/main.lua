local phone
local function close()
    if phone then Forma.UI.Destroy(phone) phone=nil end
end
assert(Forma.Input.Register("phone",{keyboard="P",gamepad="Y"},function(phase)
    if phase~="pressed" or phone then return end
    local panel = Forma.UI.Create({title="Phone",elements={
        {id="body",kind="column"},
        {id="time",parent="body",kind="label",text="World clock"},
        {id="refresh",parent="body",kind="button",text="Refresh"},
        {id="close",parent="body",kind="button",text="Close"}
    }},function(event)
        if event.id=="close" then close()
        elseif event.id=="refresh" then
            local snapshot=Forma.World.GetInfo()
            if snapshot.success then
                local minutes=math.floor(snapshot.data.time*60)
                Forma.UI.Patch(phone,{{id="time",text=string.format("%02d:%02d",minutes//60,minutes%60)}})
            end
        end
    end)
    if not panel.success then return end
    phone=panel.data
    if not Forma.UI.Focus(phone,true).success then close() end
end).success)

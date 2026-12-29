-- Consume two wood and create one plank in one conditional transaction.
local busy = false
local function finish(result)
    busy = false
    Forma.Notifications.Show(result.success and "Plank made" or result.code,2000)
end
local function pending(r)
    if not r.success then finish(r) end
end
assert(Forma.Input.Register("craft",{keyboard="C",gamepad="X"},function(phase)
    if phase ~= "pressed" or busy then return end
    busy = true
    local wood = {scope="resource",name="wood"}
    local plank = {scope="resource",name="plank"}
    pending(Forma.Storage.Read(wood,function(a)
        if not a.success then return finish(a) end
        if (a.data.value or 0) < 2 then return finish({success=false,code="Need two wood"}) end
        pending(Forma.Storage.Read(plank,function(b)
            if not b.success then return finish(b) end
            pending(Forma.Storage.Transaction({
                {key=wood,revision=a.data.revision,value=a.data.value-2},
                {key=plank,revision=b.data.revision,value=(b.data.value or 0)+1}
            },finish))
        end))
    end))
end).success)

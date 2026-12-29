local id = Forma.Player.GetInfo(Forma.Player.GetLocal().data).data.id
local key = {scope="player",subject=id,name="visits"}
assert(Forma.Storage.Read(key,function(r)
    if not r.success and r.code ~= "missing_key" then return end
    local old = r.data or {revision=0,value=0}
    local write = {key=key,revision=old.revision,value=(old.value or 0)+1}
    local queued = Forma.Storage.Write(write,function(saved)
        if not saved.success then Forma.Log.Warn(saved.code) end
    end)
    if not queued.success then Forma.Log.Warn(queued.code) end
end).success)

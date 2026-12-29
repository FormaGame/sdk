local atm = Forma.Maps.Find("banking.atm").data[1]
local hook
hook = Forma.Interactions.Register(atm.entity,"balance",2,function(ctx)
    if ctx.phase == "begin" then
        local allowed = Forma.Permissions.Has("bank.read",ctx.player)
        if not allowed.data then return {success=false,code="permission_denied",message="Locked"} end
        local r = Forma.Storage.Read({scope="player",subject=ctx.player,name="balance"},function(result)
            if result.success then Forma.Notifications.Show("Balance " .. result.data.value,3000) end
        end)
        if not r.success then return r end
        return Forma.Interactions.Complete(hook.data,ctx.player)
    end
    return {success=true,code="ok",message=""}
end)

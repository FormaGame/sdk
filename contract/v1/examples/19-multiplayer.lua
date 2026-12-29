-- Client paired with 19-server.lua
local pending = Forma.Network.Request("ping",{n=7},function(reply)
    if reply.success then Forma.Log.Info("Echo " .. reply.data.n) end
end)
assert(pending.success)

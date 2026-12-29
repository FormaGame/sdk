-- Authoritative banking & inventory persistence with atomic transactions, CAS, and idempotency.
local function transferFunds(fromPlayer, toPlayer, amount, fromRev, toRev, fromBal, toBal)
    if amount <= 0 or fromBal < amount then
        return {success = false, code = "conflict", message = "Insufficient funds"}
    end
    return Forma.Storage.Transaction({
        {key = {scope = "player", subject = fromPlayer, name = "bank.balance"}, revision = fromRev, value = fromBal - amount},
        {key = {scope = "player", subject = toPlayer, name = "bank.balance"}, revision = toRev, value = toBal + amount}
    }, function(res)
        if not res.success then
            Forma.Log.Warn("Concurrent bank transfer conflict: " .. res.code)
        end
    end)
end

local watchSub = Forma.Storage.Watch("player", "bank.", function(key, rev)
    Forma.Log.Info("Bank revision updated: " .. key.name .. " rev " .. tostring(rev))
end)

local cmd = Forma.Commands.Register("bank.demo", {
    description = "Run atomic transfer demo",
    arguments = {},
    execute = function()
        return transferFunds("p1", "p2", 50, 1, 1, 200, 100)
    end
})

Forma.Resources.OnStop(function()
    if watchSub.success then Forma.Subscriptions.Unsubscribe(watchSub.data) end
    if cmd.success then Forma.Commands.Unregister("bank.demo") end
end)

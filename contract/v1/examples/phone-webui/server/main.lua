-- Smartphone WebUI server: validates SMS payload and forwards to target player.
local sub = Forma.Network.On("phone.sms", {fields = {to = "string", body = "string"}}, function(ctx, payload)
    if not ctx.sender or #payload.to == 0 or #payload.to > 128 or #payload.body == 0 or #payload.body > 512 then
        return {success=false, code="invalid_arguments", message="Invalid SMS"}
    end
    local recipient = payload.to
    return Forma.Network.SendTo(recipient, "phone.inbox", {
        from = ctx.sender,
        body = payload.body
    })
end)

Forma.Resources.OnStop(function()
    if sub.success then Forma.Subscriptions.Unsubscribe(sub.data) end
end)

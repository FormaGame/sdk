-- Smartphone WebUI client: mounts local TypeScript bundle with typed request/response bridge.
local view
local open = false
local subMsg, subErr, subKey, inbox

local created = Forma.WebUI.Create("ui/phone.html")
if created.success then
    view = created.data
    Forma.WebUI.Configure(view, {
        position = {x = 0.72, y = 0.18},
        size = {x = 380, y = 720},
        opacity = 0.98,
        layer = 30
    })
    subErr = Forma.WebUI.OnError(view, function(code, msg)
        Forma.Log.Warn("Phone WebUI error " .. code .. ": " .. msg)
    end)
    Forma.WebUI.SetVisible(view, false)
    inbox = Forma.Network.On("phone.inbox", {fields = {from = "string", body = "string"}}, function(_, payload)
        return Forma.WebUI.Send(view, "phone.inbox", payload)
    end)
    subMsg = Forma.WebUI.On(view, "phone.sendSms", function(payload)
        return Forma.Network.Send("phone.sms", payload)
    end)
end

subKey = Forma.Input.Register("phone.toggle", {keyboard = "P", gamepad = "DPadUp"}, function(phase)
    if phase == "pressed" and view then
        open = not open
        Forma.WebUI.SetVisible(view, open)
        Forma.WebUI.SetFocus(view, open, open)
    end
end)

Forma.Resources.OnStop(function()
    if inbox and inbox.success then Forma.Subscriptions.Unsubscribe(inbox.data) end
    if subKey and subKey.success then Forma.Subscriptions.Unsubscribe(subKey.data) end
    if subMsg and subMsg.success then Forma.Subscriptions.Unsubscribe(subMsg.data) end
    if subErr and subErr.success then Forma.Subscriptions.Unsubscribe(subErr.data) end
    if view then
        Forma.WebUI.SetFocus(view, false, false)
        Forma.WebUI.Destroy(view)
    end
end)

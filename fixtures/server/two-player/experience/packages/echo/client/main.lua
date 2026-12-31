local request = Forma.Network.Request(EchoTopic, {text="ready"}, function(result)
    Forma.Log.Info(result.success and "Echo received" or result.code)
end)
if not request.success then Forma.Log.Info(request.code) end

local subscription = Forma.Network.On(EchoTopic, {fields={text="string"}}, function(context, payload)
    return {success=true, code="ok", message="", data={text=payload.text}}
end)
assert(subscription.success, subscription.code)

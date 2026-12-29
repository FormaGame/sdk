assert(Forma.Network.On("ping",{fields={n="integer"}},function(ctx,p)
    Forma.Log.Info("Echo for " .. ctx.sender)
    return {success=true,code="ok",message="",data={n=p.n}}
end).success)

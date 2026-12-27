local target = Forma.Maps.Find("museum.art").data[1]
local token
token = Forma.Interactions.Register(target.entity,"inspect",2,function(ctx)
    if ctx.phase == "begin" then
        Forma.Log.Info(ctx.player .. " inspected artwork")
        return Forma.Interactions.Complete(token.data,ctx.player)
    end
    return {success=true,code="ok",message=""}
end)
assert(token.success)

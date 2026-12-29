assert(Forma.Commands.Register("greet", {
    description="Welcome a visitor",
    arguments={{name="who", type="string", optional=true, default="friend"}},
    execute=function(ctx)
        return {success=true,code="ok",message="Hello " .. ctx.args.who}
    end
}).success)

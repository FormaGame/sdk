-- Select one page at a time in a future presentation harness.
local views, preview = {}, nil
local function open(name,focus)
    local page = assert(Forma.WebUI.Create("ui/"..name..".html").data)
    views[name]=page
    assert(Forma.WebUI.OnReady(page,function()
        if name=="notification" then
            assert(Forma.WebUI.Send(page,"notice",{text="Checkpoint saved"}).success)
        elseif name=="inventory" then
            assert(Forma.WebUI.Send(page,"items",{items={"Map","Compass"}}).success)
        elseif name=="phone" then
            local result=Forma.WebUI.Request(page,"clock",{},function(r)
                if r.success and r.data then Forma.Log.Info(r.data.time) end
            end)
            if not result.success then Forma.Log.Warn(result.code) end
        end
    end).success)
    if name=="phone" then
        assert(Forma.WebUI.On(page,"contact",function(p)
            if type(p)~="table" or p.id~="desk" then
                return {success=false,code="invalid_arguments",message="Unknown contact"}
            end
            return {success=true,code="ok",message="Front desk",data={extension="101"}}
        end).success)
    elseif name=="mannequin" then
        preview=assert(Forma.Previews.Create("demo.mannequin").data)
        assert(Forma.WebUI.On(page,"tint",function(p)
            if type(p)~="table" or (p.color~="red" and p.color~="blue") then
                return {success=false,code="invalid_arguments",message="Invalid tint"}
            end
            local tint={r=0,g=0,b=0,a=1}
            if p.color=="red" then tint.r=1 else tint.b=1 end
            return Forma.Previews.ShowDesign(preview,{template="demo.shirt",revision="1.0.0",
                slot="shirt",tint=tint,layers={}})
        end).success)
    end
    assert(Forma.WebUI.Open(page,focus).success)
end
assert(Forma.Resources.OnStart(function()
    open("notification",false)
    open("phone",true) -- replace phone with inventory or mannequin to try another page
end).success)
assert(Forma.Resources.OnStop(function()
    for _,page in pairs(views) do Forma.UI.Destroy(page) end
    if preview then Forma.UI.Destroy(preview) end
end).success)

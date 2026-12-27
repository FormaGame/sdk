local page = Forma.WebUI.Create("ui/shop.html").data
assert(Forma.WebUI.On(page,"ready",function()
    return Forma.WebUI.Send(page,"stock",{count=3})
end).success)
assert(Forma.WebUI.Open(page,true).success)

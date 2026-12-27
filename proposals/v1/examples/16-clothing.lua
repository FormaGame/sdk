local avatar = Forma.Character.Get(Forma.Player.GetLocal().data).data
if Forma.Clothing.IsCompatible(avatar.body,"head","demo.cap").data then
    avatar.slots.head = "demo.cap"
    assert(Forma.Previews.Create(avatar.body,avatar).success)
end

-- demo.voice, server. Server-authoritative voice channel routing provider.
local function success() return {success=true,code="ok",message=""} end
assert(Forma.Features.Register("voice",{interfaceVersion="1.0.0"},function(active)
    if active then
        local created = Forma.Voice.CreateChannel({channel="radio.global",kind="radio",maxMembers=32,spatial=false})
        if not created.success and created.code ~= "duplicate_registration" then return created end
    end
    return success()
end).success)

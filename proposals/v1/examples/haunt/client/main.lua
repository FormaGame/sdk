local alarm
assert(Forma.State.Subscribe("alarm",function(_,active)
    if alarm then Forma.Audio.Stop(alarm) alarm=nil end
    if active then
        local r=Forma.Audio.PlayLocal("demo.pulse",{pitch=1,loop=true,fadeMs=300,category="effects"})
        if r.success then alarm=r.data end
    end
end).success)

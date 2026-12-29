assert(Forma.Network.On("lap",{fields={milliseconds="integer"}},function(_,lap)
    return Forma.Notifications.Show("Lap "..lap.milliseconds.." ms",3000)
end).success)

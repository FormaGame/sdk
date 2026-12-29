local start = Forma.Spawns.Find("spawn.default")
if start.success and start.data[1] then
    local box = Forma.Entities.Create("demo.crate",start.data[1].transform)
    if not box.success then Forma.Log.Warn(box.code) end
end

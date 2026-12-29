-- demo.store declares demo.catalog as a direct dependency
if Forma.Resources.IsRunning("demo.catalog") and Forma.Exports.Has("demo.catalog","quote").data then
    local quote = Forma.Exports.Call("demo.catalog","quote","cap")
    if quote.success then Forma.Log.Info("Cap price " .. quote.data.price) end
end

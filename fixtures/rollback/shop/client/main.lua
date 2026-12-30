local result = Forma.NativeEvents.Subscribe("resource.failed", {resource="demo.catalog"}, function(event)
    assert(event.resource == "demo.catalog")
    for key in pairs(event) do assert(key == "resource" or key == "code") end
    Forma.Log.Info("Catalog rollback " .. event.code)
end)
assert(result.success, result.code)

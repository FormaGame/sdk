local check = Forma.Permissions.Has("arena.build")
if check.success and check.data then Forma.Log.Info("Building allowed") end

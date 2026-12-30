-- Multiplayer lobby: connection deferral, progress updates, team assignment, and game phase transition.
local subConn = Forma.Connections.OnRequest(function(ctx, payload)
    Forma.Connections.Defer(ctx.requestId, "Checking lobby capacity...")
    Forma.Connections.SetProgress(ctx.requestId, "Assigning team", 0.7)
    return Forma.Connections.Decide(ctx.requestId, true)
end)

local subJoin = Forma.NativeEvents.Subscribe("player.joined", {}, function(ev)
    Forma.Player.SetTeam(ev.player, "blue")
    Forma.Network.SendToGroup("blue", "lobby.welcome", {player = ev.player})
end)

local state = Forma.Game.GetState()
if state.success and state.data.phase == "finished" then
    Forma.Game.SetPhase("lobby", state.data.revision)
end

Forma.Resources.OnStop(function()
    if subConn.success then Forma.Subscriptions.Unsubscribe(subConn.data) end
    if subJoin.success then Forma.Subscriptions.Unsubscribe(subJoin.data) end
end)

-- Dynamic weather, calendar freeze/speed, local fog volume, sky config, and lightning cue.
Forma.Environment.SetCalendar({
    year = 2026, month = 10, day = 31, hour = 21.5, timeScale = 2.0, frozen = false
})
Forma.Environment.SetSky({
    cloudCoverage = 0.85,
    atmosphericDensity = 1.3,
    visibilityMetres = 600,
    skyTint = {r = 0.25, g = 0.3, b = 0.45, a = 1}
})
Forma.Weather.SetPreset("storm", true)
local zone = Forma.Weather.RegisterZone({
    id = "harbor.fog",
    bounds = {min = {x = -50, y = -50, z = -5}, max = {x = 50, y = 50, z = 30}},
    state = {profile = "forma.weather.fog", rain = 0.4, snow = 0, fog = 0.9, wind = {x = 6, y = 2, z = 0}},
    priority = 10
})
Forma.Weather.TriggerLightning({x = 120, y = 40, z = 60}, 0.9)

Forma.Resources.OnStop(function()
    if zone.success then Forma.Subscriptions.Unsubscribe(zone.data) end
    Forma.Weather.SetPreset("clear", false)
end)

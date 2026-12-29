-- Custom character creator using MetaHuman discovery, appearance feature patches, and expressions.
local previewView
local function setupCreator(playerId, bodyAsset)
    local channels = Forma.Appearance.GetChannels(bodyAsset)
    if not channels.success then return channels end
    local presets = Forma.Character.ListPresets(bodyAsset)
    if not presets.success then return presets end
    local pv = Forma.Previews.Create(bodyAsset)
    if pv.success then previewView = pv.data end
    return Forma.Appearance.SetFeature(playerId, {
        heightScale = 1.04,
        skinTone = {r = 0.72, g = 0.56, b = 0.44, a = 1},
        eyeColor = {r = 0.2, g = 0.55, b = 0.8, a = 1},
        hairColor = {r = 0.14, g = 0.1, b = 0.08, a = 1},
        makeupOpacity = 0.25
    })
end

local localP = Forma.Player.GetLocal()
if localP.success then
    local pid = Forma.Player.GetId(localP.data)
    if pid.success then
        setupCreator(pid.data, "forma.body.default")
        local pawn = Forma.Player.GetPawn(localP.data)
        if pawn.success then
            Forma.Appearance.SetExpression(pawn.data, {preset = "smile", weight = 0.7, blendMs = 250})
        end
    end
end

Forma.Resources.OnStop(function()
    if previewView then Forma.UI.Destroy(previewView) end
end)

-- NPC traffic, pedestrians, shopkeeper, delivery driver, companion, and hostile guard profiles.
assert(Forma.AI.SetPopulation({
    pedestrianDensity = 0.6,
    trafficDensity = 0.5,
    maxActiveNpcs = 40,
    maxActiveVehicles = 20
}).success)

local profiles = {
    shopkeeper = {behaviour = "demo.shopkeeper", faction = "civilian", perception = "demo.sight", crowd = "demo.solo"},
    delivery = {behaviour = "demo.delivery", faction = "civilian", perception = "demo.sight", crowd = "demo.traffic"},
    companion = {behaviour = "demo.companion", faction = "ally", perception = "demo.sight", crowd = "demo.solo"},
    hostile = {behaviour = "demo.hostile", faction = "raider", perception = "demo.sight", crowd = "demo.squad"}
}
for id, prof in pairs(profiles) do
    Forma.AI.RegisterProfile(id, prof)
end
Forma.AI.SetRelation("ally", "raider", "hostile")

local link = Forma.Navigation.AddDynamicLink({
    id = "market.crosswalk",
    start = {x = 0, y = 0, z = 0},
    finish = {x = 8, y = 0, z = 0},
    bidirectional = true,
    cost = 1.0
})

Forma.Resources.OnStop(function()
    if link.success then Forma.Subscriptions.Unsubscribe(link.data) end
end)

-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "PaleHedgeFight",
    MapType = "Combat",
    MapZone = "Forest",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "Caught by the Patrol",
    Description = "Two masked fencers turn as one. Their rapiers come up together.",
    NightDescription = "Two masked fencers turn as one. Their rapiers come up together.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Base = { "Lost Fencer" },
        BaseByParty = { 2, 2, 3, 4 },
        Enemies = {
            ["Lost Fencer"] = {
                Priority = 1
            }
        }
    },
    Readiness = {
        Spotted = {
            FoesFirst = true,
            Eyebrow = "The Pale Hedge",
            Banner = "The patrol saw you. They strike first.",
            Colour = Color3.fromRGB(186, 156, 255)
        },
        Challenged = {
            PartyFirst = true,
            Eyebrow = "The Pale Hedge",
            Banner = "You caught the patrol unawares. You strike first.",
            Colour = Color3.fromRGB(186, 156, 255)
        }
    }
};
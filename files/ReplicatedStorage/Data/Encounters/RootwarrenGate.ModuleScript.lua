-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Rootwarren",
    MapVariant = "SapGate",
    MapType = "Combat",
    MapName = "Into the Rootwarren",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    CardStyle = "Boss",
    MinProgress = 3,
    MaxProgress = 7,
    Weight = 15,
    Unique = true,
    MinEnemies = 2,
    Description = "A great root, hollowed out from inside. Sap seals the way in. Once you\'re through, there\'s no turning back until you reach its heart.",
    NightDescription = "A great root, hollowed out from inside. Something moves behind the sap that seals it. There\'s no turning back once you\'re through.",
    ShortDescription = "A great root, hollowed out from inside. Once you\'re through, there\'s no turning back.",
    NightShortDescription = "A great root, hollowed out from inside. Something moves behind the sap. There\'s no turning back.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    ForceWithFlags = { "WarrenWay" },
    EnemyData = {
        Guaranteed = { "Rootbound Delver", "Lurecrawler" },
        Enemies = {
            Lurecrawler = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 29, Name: Effect
    end
};
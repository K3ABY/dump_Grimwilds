-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "The Glowveins",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 99,
    MaxProgress = 99,
    Weight = 0,
    MinEnemies = 2,
    Description = "Black water laps at a mudbank under roots that glow from within. Something pale hangs among them.",
    NightDescription = "Black water laps at a mudbank under roots that glow from within. Something pale hangs among them.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Lurecrawler", "Rootbound Delver" },
        Enemies = {
            Lurecrawler = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 23, Name: Effect
    end
};
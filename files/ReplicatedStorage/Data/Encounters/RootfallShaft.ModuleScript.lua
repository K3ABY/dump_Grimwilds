-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootfallBreach",
    MapType = "Combat",
    MapName = "Rootfall Shaft",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 0,
    MaxProgress = 6,
    Weight = 12,
    MinEnemies = 2,
    Description = "Daylight still leaks down the torn earth here. A delver is digging where he shouldn\'t, and something pale hangs above him.",
    NightDescription = "No daylight now. Only a pick, ringing in the dark.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Rootbound Delver" },
        Enemies = {
            Wickmoth = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 2,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Blightroot Tendril"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Veinheart = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
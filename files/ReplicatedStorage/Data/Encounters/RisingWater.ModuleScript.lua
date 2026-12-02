-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "Rising Water",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    Weight = 10,
    MinEnemies = 2,
    Description = "The black water is climbing the shelf. Whatever lives in it is climbing with it.",
    NightDescription = "Water laps at the stone in the dark, higher than it was.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = {},
        Enemies = {
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Stillwater Wraith"] = {
                Priority = 2,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Lanternback Eel"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Silt Crayback"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
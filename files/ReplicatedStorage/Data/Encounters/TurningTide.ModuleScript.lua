-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootfallBreach",
    MapType = "Combat",
    MapName = "The Turning Tide",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 4,
    Weight = 10,
    MinEnemies = 2,
    Description = "The rootlight is flickering, teal to violet and back. The tide is about to turn.",
    NightDescription = "The dark is thinning at the edges. Somewhere, the rootlight is waking.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Stillwater Wraith"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Silt Crayback"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Wickmoth = {
                Priority = 2,
                LevelAddition = 0
            },
            Lampwhelk = {
                Priority = 1,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Lanternback Eel"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
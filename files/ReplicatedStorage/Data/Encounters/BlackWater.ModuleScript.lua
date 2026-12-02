-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "MurkwyrmWallow",
    MapType = "Combat",
    MapName = "Black Water",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 5,
    Weight = 10,
    MinEnemies = 2,
    Description = "Black water fills a bend of the old river, flat as glass. Two shapes stand in it up to the waist, waiting.",
    NightDescription = "The water is black and very still. You can hear it breathing.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Stillwater Wraith", "Stillwater Wraith" },
        Escorts = { "Mirethirst Leech" },
        Enemies = {
            ["Mirethirst Leech"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Stillwater Wraith"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Lanternback Eel"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
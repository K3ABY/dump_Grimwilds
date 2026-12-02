-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "ForestWolfDen",
    MapType = "Combat",
    MapName = "Hollowed Grove",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 6,
    Weight = 12,
    Difficulty = 3,
    Description = "The rot is thick here. Wolves and spiders hunt side by side, silent, eyes glowing green.",
    NightDescription = "Green eyes in the dark. Lots of them.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            Puffcap = {
                Priority = 2,
                LevelAddition = 0
            },
            Wolf = {
                Priority = 3,
                LevelAddition = 0
            },
            Spider = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Hollowed Stag"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Carrion Raven"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mossback Snapper"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 40, Name: Effect
    end
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "The Silt Beds",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 3,
    Weight = 10,
    MinEnemies = 2,
    Description = "Pale shells shift under the silt where the water goes still. Something clicks.",
    NightDescription = "The silt is moving in the dark, and the clicking is closer.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Silt Crayback" },
        Enemies = {
            ["Mirethirst Leech"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Silt Crayback"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Stillwater Wraith"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Lanternback Eel"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
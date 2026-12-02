-- Decompiled with Potassium's decompiler.

return {
    Music = "KnellWaves",
    MapIdentifier = "Saintsmire",
    MapType = "Combat",
    MapZone = "HollowBelow",
    Enabled = false,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "The Field Wakes",
    Arena = "Field",
    MinEnemies = 3,
    Description = "Every grave-candle goes out at once, and the Mawsworn who broke the Last Watch come up out of the mud.",
    NightDescription = "Every grave-candle goes out at once, and the Mawsworn who broke the Last Watch come up out of the mud.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    EnemyData = {
        Guaranteed = { "Mawsworn Warden" },
        Enemies = {
            ["Mawsworn Fang"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mawsworn Acolyte"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
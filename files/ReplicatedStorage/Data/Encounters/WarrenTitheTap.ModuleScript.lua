-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Rootwarren",
    MapType = "Combat",
    MapName = "The Tithe Tap",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    ForceOnly = true,
    MinEnemies = 2,
    Description = "Violet chalk on the heartwood, and iron taps driven deep into it. The Mawsworn are bleeding the root for Vael.",
    NightDescription = "Violet chalk on the heartwood, and iron taps driven deep into it. The Mawsworn are bleeding the root for Vael.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Mawsworn Acolyte", "Mawsworn Warden" },
        Enemies = {
            ["Mawsworn Fang"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mawsworn Acolyte"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};
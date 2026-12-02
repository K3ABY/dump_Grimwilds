-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "BlightedDepths",
    MapType = "Combat",
    MapName = "Withering Haze",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 8,
    Weight = 10,
    MinEnemies = 3,
    Description = "Grey-violet spores hang so thick down here you can taste them. Somewhere in the haze, buds are swelling.",
    NightDescription = "The haze glows faintly violet in the dark, and it\'s getting thicker.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Blightroot Tendril", "Blightroot Tendril" },
        Enemies = {
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Lampwhelk = {
                Priority = 2,
                LevelAddition = 0
            },
            Veinheart = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Amberback Thrall"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
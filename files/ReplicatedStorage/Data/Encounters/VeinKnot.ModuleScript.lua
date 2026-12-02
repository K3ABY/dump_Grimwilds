-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "BlightedDepths",
    MapType = "Combat",
    MapName = "The Vein Knot",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 6,
    Weight = 10,
    MinEnemies = 3,
    Description = "A knot of roots pulses around a pale bulb in the black pool. Every root here is tied to it.",
    NightDescription = "The bulb in the pool beats like a heart, and the roots beat with it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Veinheart", "Blightroot Tendril" },
        Enemies = {
            ["Rootbound Delver"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Amberback Thrall"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Blightroot Tendril"] = {
                Priority = 2,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
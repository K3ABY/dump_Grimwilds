-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "BlightedDepths",
    MapType = "Combat",
    MapName = "Blighted Sink",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 7,
    Weight = 10,
    MinEnemies = 2,
    Description = "The roots turn grey-violet and brittle where the water pools. What\'s left of the delvers grows out of it.",
    NightDescription = "Violet spores drift over the sink, and the roots are moving.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Blightroot Tendril" },
        Enemies = {
            Lampwhelk = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Blightroot Tendril"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Silt Crayback"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Veinheart = {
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
            ["Amberback Thrall"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 27, Name: Effect
    end
};
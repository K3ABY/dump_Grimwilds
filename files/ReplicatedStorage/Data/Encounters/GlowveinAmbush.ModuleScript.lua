-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "Glowvein Ambush",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 6,
    Weight = 9,
    MinEnemies = 2,
    Description = "The root veins here are bright enough to read by. Something has learned that travellers stop to look.",
    NightDescription = "The glow dims as you pass. Something is between you and it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Lurecrawler" },
        Enemies = {
            Lurecrawler = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 2,
                LevelAddition = 0
            },
            Wickmoth = {
                Priority = 1,
                LevelAddition = 0
            },
            Veinheart = {
                Priority = 1,
                LevelAddition = 0
            },
            Lampwhelk = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Silt Crayback"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
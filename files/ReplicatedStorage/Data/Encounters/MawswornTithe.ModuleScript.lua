-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "Tithe Takers",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 5,
    Weight = 8,
    MinEnemies = 3,
    Description = "The Mawsworn are wading the shallows with a leech on a cord, collecting a tithe from anyone who comes through.",
    NightDescription = "Masks in the water, and a leech the size of a dog straining at its cord.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    EnemyData = {
        Guaranteed = { "Mawsworn Fang", "Mirethirst Leech" },
        Enemies = {
            ["Mawsworn Acolyte"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Mawsworn Fang"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "OldGrizzle",
    MapType = "Combat",
    MapName = "Old Grizzle\'s Hollow",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    CardStyle = "Boss",
    MinProgress = 5,
    Weight = 20,
    Unique = true,
    Difficulty = 4,
    Description = "Hunters say a bear the size of a cart dens among the hives. Arrows still jut from its back, and they don\'t seem to bother it.",
    NightDescription = "Broken hives, and claw marks higher than a man.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -24,
        Yaw = -6
    },
    EnemyData = {
        Boss = "Old Grizzle",
        Guaranteed = { "Old Grizzle" },
        Escorts = { "Wolf" },
        Enemies = {
            Wolf = {
                Priority = 3,
                LevelAddition = 0
            },
            Bear = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 33, Name: Effect
    end
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "MotherSpiderNest",
    MapType = "Combat",
    MapName = "Mother Spider\'s Nest",
    MapZone = "Forest",
    Category = "Hostile",
    NightDescription = "The webs grow thick enough to walk on.",
    EncounterType = "Filler",
    CardStyle = "Boss",
    MinProgress = 3,
    Unique = true,
    Description = "The webs here are thicker than rope. Something enormous is guarding her brood.",
    Difficulty = 4,
    Weight = 15,
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -24,
        Yaw = -6
    },
    EnemyData = {
        Boss = "Mother Spider",
        Guaranteed = { "Mother Spider" },
        Escorts = { "Spider" },
        Enemies = {
            Spider = {
                Priority = 4,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 29, Name: Effect
    end
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Waystation",
    MapType = "Combat",
    MapName = "The Waystation",
    Arena = "Yard",
    MapZone = "Forest",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Filler",
    CardStyle = "Boss",
    Unique = true,
    Difficulty = 4,
    Description = "Vane the Red and his crew, in the roadhouse yard.",
    NightDescription = "Vane the Red and his crew, in the roadhouse yard.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -17,
        Yaw = -6
    },
    EnemyData = {
        Boss = "Vane the Red",
        Guaranteed = { "Vane the Red" },
        Base = { "Vane the Red" },
        Escorts = { "Bandit Brute" },
        Enemies = {
            ["Bandit Brute"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Cutthroat"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Crossbowman"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Snatch Gob"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 43, Name: Effect
    end
};
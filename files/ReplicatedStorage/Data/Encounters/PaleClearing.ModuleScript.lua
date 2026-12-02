-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "PaleClearing",
    MapType = "Combat",
    MapName = "Pale Clearing",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 4,
    Weight = 10,
    Difficulty = 3,
    Description = "A stag stands at the edge of the clearing, too still. Moss hangs from its antlers, and something green glows where its ribs should be.",
    NightDescription = "Two green lights at head height. Watching.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -24,
        Yaw = -6
    },
    EnemyData = {
        Guaranteed = { "Hollowed Stag" },
        Enemies = {
            Wolf = {
                Priority = 2,
                LevelAddition = 0
            },
            Spider = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Carrion Raven"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 33, Name: Effect
    end
};
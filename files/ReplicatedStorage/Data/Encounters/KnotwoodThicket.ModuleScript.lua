-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Knotwood Thicket",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 3,
    MaxProgress = 11,
    Weight = 8,
    MinEnemies = 2,
    Description = "Old stumps crowd the path, more of them than you passed on the way in. One has a knot on its back that wasn\'t there a moment ago.",
    NightDescription = "Something out among the stumps is creaking, and it isn\'t the wind.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Knurling" },
        Enemies = {
            Knurling = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 0
            },
            Wolf = {
                Priority = 2,
                LevelAddition = 0
            },
            Puffcap = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
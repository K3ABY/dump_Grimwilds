-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "PaleClearing",
    MapType = "Combat",
    MapName = "Rotting Pack",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 5,
    Weight = 8,
    MinEnemies = 2,
    Description = "The rot has taken a whole pack. A hollowed stag leads them, and the spiders follow.",
    NightDescription = "Green light under the trees, and something that should be dead is breathing.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            Puffcap = {
                Priority = 2,
                LevelAddition = 0
            },
            Wolf = {
                Priority = 2,
                LevelAddition = 0
            },
            Spider = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Hollowed Stag"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 23, Name: Effect
    end
};
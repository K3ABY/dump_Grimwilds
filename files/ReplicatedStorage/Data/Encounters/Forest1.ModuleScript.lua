-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Shrine Robbers",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    Unique = true,
    MinProgress = 0,
    MaxProgress = 5,
    MinEnemies = 2,
    Description = "Bandits have pried the relic out of a roadside shrine. One of them is already edging toward the trees with it.",
    NightDescription = "Torchlight by a broken shrine. Someone is running.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Bandit Thief" },
        Enemies = {
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "The Hired Hedge-Mage",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 3,
    Weight = 8,
    MinEnemies = 2,
    Description = "A bandit crew has paid a hedge-mage to guard their road. The trail glitters with fresh wards.",
    NightDescription = "Blue light flickers between the trees, and someone is counting coins.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            Wizard = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Thief"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};
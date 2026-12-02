-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Poachers\' Camp",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    Weight = 8,
    MinEnemies = 2,
    Description = "Poachers have made camp with a pack of half-starved hounds. They don\'t like visitors.",
    NightDescription = "Campfire smoke and the rattle of chains.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Wolf = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};
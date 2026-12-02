-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "ForestWolfDen",
    MapType = "Combat",
    MapName = "Night Hunters",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 3,
    Weight = 8,
    MinEnemies = 2,
    Description = "Wolves and spiders have found the same trail, and they\'ve both found you.",
    NightDescription = "Eyes in the dark. Too many of them, and not all in pairs.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            Wolf = {
                Priority = 2,
                LevelAddition = 0
            },
            Spider = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 21, Name: Effect
    end
};
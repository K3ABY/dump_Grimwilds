-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "ForestWolfDen",
    MapType = "Combat",
    MapName = "Scavengers\' Feast",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 1,
    MaxProgress = 8,
    Weight = 9,
    MinEnemies = 2,
    Description = "Wolves have dragged down a stag, and the ravens are already circling for their share. Neither wants to share it with you.",
    NightDescription = "Snarling and the beat of wings over a fresh kill.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            Wolf = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Carrion Raven"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mossback Snapper"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 23, Name: Effect
    end
};
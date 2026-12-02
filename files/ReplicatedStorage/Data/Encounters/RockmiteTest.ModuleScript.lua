-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Rockmite Test",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 99,
    MaxProgress = 99,
    Weight = 0,
    MinEnemies = 2,
    Description = "Test.",
    NightDescription = "Test.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Rockmite" },
        Enemies = {
            Rockmite = {
                Priority = 1,
                LevelAddition = 6
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};
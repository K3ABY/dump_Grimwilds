-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "HoneyForest",
    MapType = "Combat",
    MapName = "Honey Thieves",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    Weight = 8,
    MinEnemies = 2,
    Description = "Goblins are robbing a hollow full of honey. The bear it belongs to has just noticed.",
    NightDescription = "Cackling, buzzing, and a very angry growl.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            ["Snatch Gob"] = {
                Priority = 3,
                LevelAddition = 0
            },
            Bear = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 21, Name: Effect
    end
};
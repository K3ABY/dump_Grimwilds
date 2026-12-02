-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "AlphasDen",
    MapType = "Combat",
    MapName = "The Alpha\'s Den",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    CardStyle = "Boss",
    MinProgress = 4,
    Weight = 7,
    Unique = true,
    Difficulty = 4,
    Description = "The den has gone quiet. Every wolf in the forest has stopped howling, as if something bigger is listening.",
    NightDescription = "Two eyes in the den mouth. Only one of them catches the light.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Boss = "Dire Wolf",
        Guaranteed = { "Dire Wolf" },
        Escorts = { "Wolf" },
        Enemies = {
            Wolf = {
                Priority = 3,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 28, Name: Effect
    end
};
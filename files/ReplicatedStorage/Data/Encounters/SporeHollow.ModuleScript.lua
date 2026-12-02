-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "Spore Hollow",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    MaxProgress = 10,
    Weight = 9,
    MinEnemies = 2,
    Description = "Toadstools stand in a loose ring around a dead wolf. Some of them are standing a little too straight.",
    NightDescription = "The mushrooms here glow, and a few of them are walking.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Puffcap" },
        Enemies = {
            Puffcap = {
                Priority = 3,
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
            ["Mossback Snapper"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
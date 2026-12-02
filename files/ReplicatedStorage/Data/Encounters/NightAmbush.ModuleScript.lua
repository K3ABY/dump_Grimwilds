-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Ambush",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 4,
    Weight = 7,
    Description = "Fresh tracks, bandit and wolf together. Someone has trained the pack to hunt travellers.",
    NightDescription = "Eyes in the dark. Too many to count.",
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
                Priority = 3,
                LevelAddition = 0
            },
            ["Carrion Raven"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};
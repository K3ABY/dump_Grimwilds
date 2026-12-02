-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "The Lookout",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 3,
    Description = "A bandit camp on the hillside, and a lookout up on the bank with an alarm bell. Every ring brings another blade.",
    NightDescription = "Many campfires. One bell.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    BackRow = { "Bandit Thief" },
    Solo = {
        BackRowCounts = true
    },
    EnemyData = {
        Enemies = {
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Snatch Gob"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
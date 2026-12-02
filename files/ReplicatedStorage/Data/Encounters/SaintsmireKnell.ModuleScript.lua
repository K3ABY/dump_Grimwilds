-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Saintsmire",
    MapType = "Combat",
    MapZone = "HollowBelow",
    Enabled = false,
    Category = "Hostile",
    EncounterType = "Fight",
    CardStyle = "Boss",
    MapName = "The Knell",
    Arena = "Nave",
    MinEnemies = 2,
    Summons = "PaladinSummons",
    SummonsOffer = false,
    SummonsBlockFlag = "SaintsmireLost",
    MinDread = 15,
    Difficulty = 5,
    UnlockWhy = "Beat the Knell in the Saintsmire",
    Description = "A bell tolls outside, though the chapel\'s tower is empty. Something huge is carrying its bell back to it.",
    NightDescription = "A bell tolls outside, though the chapel\'s tower is empty. Something huge is carrying its bell back to it.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Boss = "The Knell",
        Guaranteed = { "The Knell" },
        Enemies = {
            ["Mawsworn Fang"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mawsworn Warden"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mawsworn Acolyte"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 34, Name: Effect
    end
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "HoneyForest",
    MapType = "Combat",
    MapName = "Honey Forest",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 0,
    Description = "The apiary is wrecked and the air is thick with bees. Whatever did this is still here, and it is still hungry.",
    NightDescription = "Sweet air, and something heavy breathing.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            Bear = {
                Priority = 7,
                LevelAddition = 0
            },
            ["Snatch Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Thief"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },
    BonusDrops = {
        Bear = { {
                Item = "Honeycomb",
                Chance = 0.35
            } }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
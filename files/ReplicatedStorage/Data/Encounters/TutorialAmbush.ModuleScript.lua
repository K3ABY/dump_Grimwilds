-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Roadside Ambush",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    Tutorial = true,
    ForceOnly = true,
    NoTrail = true,
    Unique = true,
    Weight = 0,
    MinProgress = 99,
    MinEnemies = 1,
    Description = "A goblin waits on the old road. Something bigger is moving in the trees behind it.",
    NightDescription = "Eyes on the road ahead.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Snatch Gob" },
        Enemies = {
            ["Snatch Gob"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },
    Waves = {
        Count = 2,
        Text = { "A goblin blocks the road.", "A cutthroat and a bear come out of the trees." },
        Final = {
            Extra = 0,
            Pool = {
                ["Bandit Cutthroat"] = {
                    Priority = 1,
                    LevelAddition = 0
                }
            }
        }
    },

    Effect = function() -- Line: 38, Name: Effect
    end
};
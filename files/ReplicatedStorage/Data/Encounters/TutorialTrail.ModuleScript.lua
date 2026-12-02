-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Wolf Trail",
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
    Description = "Fresh tracks cross the path. A lone wolf, and heavier prints behind it.",
    NightDescription = "Something is following the tracks too.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Wolf" },
        Enemies = {
            Wolf = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },
    Waves = {
        Count = 2,
        Text = { "A wolf on the trail.", "A cutthroat and a bear come out of the trees." },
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
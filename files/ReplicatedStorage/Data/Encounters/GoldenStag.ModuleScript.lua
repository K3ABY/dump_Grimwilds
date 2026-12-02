-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "The Golden Stag",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    Weight = 7,
    Unique = true,
    Difficulty = 3,
    MinEnemies = 3,
    Description = "A stag with antlers of beaten gold grazes in a sunlit clearing. Two wolves pace beside it like hounds. It will not stay long.",
    NightDescription = "Something gold glints between the trees, and two pairs of eyes glint beside it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Golden Stag" },
        Escorts = { "Wolf", "Wolf" },
        Enemies = {
            Wolf = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
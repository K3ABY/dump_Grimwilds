-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Still Shallows",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    MaxProgress = 11,
    Weight = 9,
    MinEnemies = 2,
    Description = "The stream runs slow and green here. A mossy boulder sits in the shallows with a sapling growing out of it, and the boulder has a beak.",
    NightDescription = "Something in the dark shallows clacks its beak, and the reeds go quiet.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Mossback Snapper" },
        Enemies = {
            ["Mossback Snapper"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Wolf = {
                Priority = 3,
                LevelAddition = 0
            },
            Puffcap = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Carrion Raven"] = {
                Priority = 2,
                LevelAddition = 0
            },
            Spider = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
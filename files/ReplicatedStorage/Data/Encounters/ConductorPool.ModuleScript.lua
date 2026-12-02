-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "The Conductor\'s Pool",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 1,
    MaxProgress = 6,
    Weight = 10,
    MinEnemies = 2,
    Description = "A great rootlight bulb sways in a still pool. Something long is coiled around its stalk, and the light pulses in time with it.",
    NightDescription = "In the dark, the bulb is the only light. It brightens every time the water moves.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    EnemyData = {
        Guaranteed = { "Lanternback Eel" },
        Enemies = {
            ["Lanternback Eel"] = {
                Priority = 3,
                LevelAddition = 0
            },
            Lampwhelk = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Stillwater Wraith"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Silt Crayback"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 28, Name: Effect
    end
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "The Lamp-eaters",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 6,
    Weight = 10,
    MinEnemies = 2,
    Description = "Old delver lamps line the gallery wall, and something slow is eating them one by one.",
    NightDescription = "Only a few lamps are still lit down here. The dark is crawling toward you.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Lampwhelk", "Stillwater Wraith" },
        Enemies = {
            ["Silt Crayback"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Lampwhelk = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Stillwater Wraith"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Lanternback Eel"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
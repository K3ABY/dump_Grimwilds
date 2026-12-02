-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootfallBreach",
    MapType = "Combat",
    MapName = "Mirethirst Shallows",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 1,
    MaxProgress = 7,
    Weight = 10,
    MinEnemies = 2,
    Description = "The way on is under ankle-deep black water, and the water is full of small, patient mouths.",
    NightDescription = "Something brushes past your boots in the dark water. Then something else.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Mirethirst Leech" },
        Enemies = {
            ["Mirethirst Leech"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 2,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Silt Crayback"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Veinheart = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
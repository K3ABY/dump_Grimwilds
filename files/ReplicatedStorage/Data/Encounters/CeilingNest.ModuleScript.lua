-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootfallBreach",
    MapType = "Combat",
    MapName = "The Ceiling Nest",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    MaxProgress = 9,
    Weight = 10,
    MinEnemies = 2,
    Description = "Teal lights hang in the dark above the shaft floor, very still. Nothing on the ground is looking up.",
    NightDescription = "Two small lights hang in the black overhead. They sway when you move.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Wickmoth = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Stillwater Wraith"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
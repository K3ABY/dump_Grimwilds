-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootfallBreach",
    MapVariant = "LurePools",
    MapType = "Combat",
    MapName = "Lure Pools",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 0,
    MaxProgress = 5,
    Weight = 10,
    MinEnemies = 2,
    Description = "Still pools under the roots, and soft teal lights hanging over them. Too many lights.",
    NightDescription = "The lights over the water are moving.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Lurecrawler" },
        Enemies = {
            Lurecrawler = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Blightroot Tendril"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Wickmoth = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
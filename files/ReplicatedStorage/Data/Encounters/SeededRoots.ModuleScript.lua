-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "DrownedGalleries",
    MapVariant = "SeededRoots",
    MapType = "Combat",
    MapName = "Seeded Roots",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 4,
    Weight = 10,
    MinEnemies = 2,
    Description = "Delvers kneel in the mud, pressing something into it. Where they\'ve been, roots are already rising.",
    NightDescription = "Picks scrape in the dark. The ground behind them is moving.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Rootbound Delver", "Blightroot Tendril" },
        Enemies = {
            Veinheart = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Amberback Thrall"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Blightroot Tendril"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 27, Name: Effect
    end
};
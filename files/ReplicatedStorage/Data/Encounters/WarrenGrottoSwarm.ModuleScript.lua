-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Rootwarren",
    MapVariant = "Grotto",
    MapType = "Combat",
    MapZone = "HollowBelow",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "The Grotto Swarms",
    Description = "The light carried. Wings fill the hollow.",
    NightDescription = "The light carried. Wings fill the hollow.",
    MinEnemies = 2,
    EnemyData = {
        Base = { "Wickmoth", "Lurecrawler" },
        Guaranteed = { "Wickmoth", "Lurecrawler" },
        Enemies = {
            Wickmoth = {
                Priority = 3,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Brood-Mother"] = {
                Priority = 0,
                LevelAddition = 0
            }
        }
    }
};
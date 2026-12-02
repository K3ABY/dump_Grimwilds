-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Rootwarren",
    MapType = "Combat",
    MapName = "Still Digging",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    ForceOnly = true,
    MinEnemies = 2,
    Description = "Picks ring somewhere ahead. A delver crew is still cutting at the wall, and they haven\'t seen you.",
    NightDescription = "Picks ring somewhere ahead. A delver crew is still cutting at the wall, and they haven\'t seen you.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Rootbound Delver" },
        Escorts = { "Rootbound Delver" },
        Enemies = {
            ["Rootbound Delver"] = {
                Priority = 2,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};
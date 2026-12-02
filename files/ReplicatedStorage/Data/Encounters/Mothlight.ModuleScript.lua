-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "Mothlight",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    Weight = 10,
    MinEnemies = 2,
    Period = "Day",
    Description = "Dust hangs in the glow like snow. Something big is circling the brightest vein, and more wings are up in the dark.",
    NightDescription = "Dust hangs in the dark. Wings are moving somewhere above you.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Waves = {
        Count = 2,
        RestHeal = 0.05,
        Extra = { 0, 0 },
        Pool = {
            Wickmoth = {
                Priority = 4,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            }
        },
        Text = { "Something big is circling the glow.", "More moths drift down out of the dark, drawn to your light." }
    },
    EnemyData = {
        Guaranteed = { "Wickmoth" },
        Enemies = {
            Wickmoth = {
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
            }
        }
    },

    Effect = function() -- Line: 39, Name: Effect
    end
};
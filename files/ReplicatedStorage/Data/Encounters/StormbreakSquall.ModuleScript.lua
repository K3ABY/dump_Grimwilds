-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Stormbreak",
    MapType = "Combat",
    MapZone = "HollowBelow",
    Enabled = false,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "The Squall",
    Arena = "Field",
    MinEnemies = 3,
    Description = "The storm breaks over the sinkhole, and the black pool starts to glow from underneath.",
    NightDescription = "The storm breaks over the sinkhole, and the black pool starts to glow from underneath.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    EnemyData = {
        Base = { "Stormback Eel" },
        Guaranteed = { "Stormback Eel" },
        Enemies = {
            ["Stormback Eel"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 23, Name: Effect
    end
};
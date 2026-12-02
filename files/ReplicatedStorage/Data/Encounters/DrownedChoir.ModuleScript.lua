-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "BlightedDepths",
    MapVariant = "DrownedChoir",
    MapType = "Combat",
    MapName = "The Drowned Choir",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 5,
    Weight = 10,
    MinEnemies = 2,
    Period = "Night",
    Description = "Voices come up from the still water, singing something without words.",
    NightDescription = "In the Gloom, the still water sings. Shapes stand in it, swaying to the song.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Stillwater Wraith", "Stillwater Wraith" },
        Enemies = {
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Stillwater Wraith"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Lanternback Eel"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Lampwhelk = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Silt Crayback"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 27, Name: Effect
    end
};
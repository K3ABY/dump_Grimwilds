-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "DrownedGalleries",
    MapType = "Combat",
    MapName = "The Kindling",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 4,
    Weight = 9,
    MinEnemies = 3,
    Description = "Violet chalk on the gallery floor, drawn fresh. Someone is chanting over it in the dark.",
    NightDescription = "The circle on the floor is already glowing. The chant hasn\'t stopped since you came down.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    EnemyData = {
        Guaranteed = { "Mawsworn Acolyte", "Mawsworn Warden" },
        Enemies = {
            ["Mawsworn Acolyte"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Mawsworn Fang"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
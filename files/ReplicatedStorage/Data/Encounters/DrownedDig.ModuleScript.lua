-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "DrownedGalleries",
    MapType = "Combat",
    MapName = "The Drowned Dig",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 4,
    Weight = 10,
    MinEnemies = 2,
    Description = "An old delver works, half under water. Its crew never left; the roots took them where they stood.",
    NightDescription = "Picks in the flooded dark, keeping time.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Rootbound Delver" },
        Enemies = {
            Lampwhelk = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Amberback Thrall"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Blightroot Tendril"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Veinheart = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
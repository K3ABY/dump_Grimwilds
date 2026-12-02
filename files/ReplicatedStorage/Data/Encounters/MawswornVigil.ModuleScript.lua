-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "Vigil Line",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 6,
    Weight = 9,
    MinEnemies = 3,
    Period = "Night",
    Description = "A line of masked figures stands across the vein, lanterns raised, keeping watch over a circle.",
    NightDescription = "In the Gloom the Mawsworn keep their vigil. One mark of their circle is already lit.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    EnemyData = {
        Guaranteed = { "Mawsworn Warden", "Mawsworn Acolyte" },
        Enemies = {
            ["Mawsworn Fang"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mawsworn Acolyte"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
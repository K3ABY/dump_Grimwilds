-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "The Bone Court",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    CardStyle = "Boss",
    MinProgress = 6,
    MaxProgress = 9,
    Weight = 8,
    Unique = true,
    Difficulty = 5,
    MinEnemies = 2,
    Description = "Violet chalk circles the vein floor. At its head a tall figure in a bone mask leans on a scythe, and the chanting stops when you step in.",
    NightDescription = "In the Gloom the circle is already burning. The tall one in the bone mask lifts his scythe, and the chant begins.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    Waves = {
        Count = 1,
        Extra = 1
    },
    EnemyData = {
        Boss = { "The Ossarch" },
        Guaranteed = { "The Ossarch", "Mawsworn Acolyte" },
        Escorts = { "Mawsworn Acolyte" },
        Enemies = {
            ["Mawsworn Fang"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 29, Name: Effect
    end
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "Moth to the Flame",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 5,
    Weight = 10,
    MinEnemies = 2,
    Description = "A lamp still burns somewhere ahead, deep in a snail\'s shell. Every moth in the gallery is circling it.",
    NightDescription = "One lamp is still lit in the dark, and the moths won\'t leave it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Lampwhelk", "Wickmoth" },
        Enemies = {
            Wickmoth = {
                Priority = 4,
                LevelAddition = 0
            },
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};
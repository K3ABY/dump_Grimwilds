-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "Carrion Roost",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    Weight = 8,
    Description = "A dead wolf lies across the trail, and the ravens picking at it are the size of dogs. One by one, they look up at you.",
    NightDescription = "Wings beating somewhere overhead. Something out here is feeding.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Carrion Raven" },
        Enemies = {
            ["Carrion Raven"] = {
                Priority = 4,
                LevelAddition = 0
            },
            Wolf = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Mossback Snapper"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 31, Name: Effect
    end
};
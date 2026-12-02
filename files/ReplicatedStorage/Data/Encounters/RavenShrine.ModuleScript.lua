-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "Raven Shrine",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 4,
    Weight = 7,
    MinEnemies = 2,
    Description = "A hedge-mage has made a ruined shrine into a roost. The ravens answer to her.",
    NightDescription = "A voice chanting, and wings answering it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            ["Carrion Raven"] = {
                Priority = 3,
                LevelAddition = 0
            },
            Wizard = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 21, Name: Effect
    end
};
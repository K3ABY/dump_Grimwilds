-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "SpiderForest",
    MapType = "Combat",
    MapName = "Webbed Cart",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 1,
    MaxProgress = 8,
    Weight = 9,
    MinEnemies = 2,
    Description = "A cart lies wrapped in silk, and goblins are hacking at it for the cargo. The spiders are coming back for it too.",
    NightDescription = "Something is chewing through silk in the dark.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            Spider = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Snatch Gob"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};
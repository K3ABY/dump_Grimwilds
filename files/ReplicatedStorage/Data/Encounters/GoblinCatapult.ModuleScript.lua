-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Goblin Catapult",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 3,
    Weight = 8,
    Difficulty = 3,
    MinEnemies = 2,
    Description = "Goblins have dragged a catapult onto the ridge. It\'s pointed at the road, and now at you. Kill the crew and it stops.",
    NightDescription = "A creak of rope and timber in the dark, then a whistle overhead.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            ["Snatch Gob"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Tall Gob"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Pot Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Dart Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Brew Gob"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Goblin Warren",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 2,
    Weight = 8,
    Description = "Goblins have dug into the roots of a dead oak. They\'re hoarding something shiny.",
    NightDescription = "Cackling from under the roots.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            ["Snatch Gob"] = {
                Priority = 4,
                LevelAddition = 0
            },
            ["Tall Gob"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Pot Gob"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Dart Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Brew Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Thief"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
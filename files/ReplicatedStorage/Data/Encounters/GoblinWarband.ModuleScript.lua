-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "Goblin Warband",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 5,
    Weight = 7,
    Difficulty = 3,
    MinEnemies = 2,
    Description = "A goblin warband is camped across the path, and the biggest of them is dragging a sword taller than it is.",
    NightDescription = "A fire, a lot of cackling, and one voice louder than the rest.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Grub Gob" },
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
            }
        }
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
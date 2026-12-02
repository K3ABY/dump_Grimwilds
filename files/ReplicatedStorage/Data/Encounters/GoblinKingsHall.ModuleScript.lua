-- Decompiled with Potassium's decompiler.

return {
    Enabled = false,
    MapIdentifier = "KingsHall",
    MapVariant = "Hall",
    MapType = "Combat",
    MapName = "The Goblin King\'s Hall",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    ForceOnly = true,
    Description = "A heap of stolen gold, and something fat and crowned sitting on top of it.",
    NightDescription = "A heap of stolen gold, and something fat and crowned sitting on top of it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Boss = "Goblin King",
        Guaranteed = { "Goblin King" },
        Escorts = { "Grub Gob" },
        Enemies = {
            ["Pot Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Brew Gob"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 24, Name: Effect
    end
};
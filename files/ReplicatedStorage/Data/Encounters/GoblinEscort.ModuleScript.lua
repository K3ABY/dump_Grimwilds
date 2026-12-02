-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Goblin Escort",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    MinProgress = 5,
    Weight = 5,
    Unique = true,
    MinEnemies = 3,
    Description = "A goblin with a bulging sack, and two big friends making sure nobody gets near it.",
    NightDescription = "Coins jingle somewhere ahead, and something big is walking beside them.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    EnemyData = {
        Guaranteed = { "Snatch Gob", "Grub Gob" },
        Escorts = { "Brew Gob" },
        Enemies = {}
    },

    Effect = function() -- Line: 22, Name: Effect
    end
};
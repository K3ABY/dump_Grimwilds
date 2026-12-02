-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "The Grim Huntsman",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Fight",
    MinDread = 10,
    MinProgress = 99,
    Weight = 0,
    Unique = true,
    MinEnemies = 1,
    Description = "His lantern sways a road behind you. Turn and face him.",
    NightDescription = "A lantern between the trees, one road back. Turn and face him.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Waves = {
        Count = 1,
        Extra = -1
    },
    EnemyData = {
        Guaranteed = { "Grim Huntsman" },
        Escorts = { "Wolf", "Wolf" },
        Enemies = {}
    },

    Effect = function() -- Line: 23, Name: Effect
    end
};
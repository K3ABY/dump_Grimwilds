-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Glowveins",
    MapType = "Combat",
    MapName = "The Lampless",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Fight",
    MinDread = 10,
    MinProgress = 99,
    Weight = 0,
    Unique = true,
    MinEnemies = 1,
    Description = "Something without a light follows a road behind you. Turn and face it.",
    NightDescription = "Footsteps in the dark, one road back. Turn and face it.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Waves = {
        Count = 1,
        Extra = -1
    },
    EnemyData = {
        Guaranteed = { "The Lampless" },
        Escorts = { "Rootbound Delver", "Rootbound Delver" },
        Enemies = {}
    },

    Effect = function() -- Line: 23, Name: Effect
    end
};
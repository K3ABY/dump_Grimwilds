-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "HeartTree",
    MapType = "Combat",
    MapZone = "Forest",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Fight",
    CardStyle = "Boss",
    MapName = "The Crownthief\'s Nest",
    Arena = "Crown",
    Difficulty = 5,
    Description = "The crown of the Heart Tree, where Sable has built his nest of stolen gold.",
    NightDescription = "The crown of the Heart Tree, where Sable has built his nest of stolen gold.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Boss = { "Sorrel", "Sable" },
        Guaranteed = { "Sorrel", "Sable" },
        Base = { "Sorrel", "Sable" },
        BaseByParty = { 2, 2, 2, 2 },
        Enemies = {}
    },
    Readiness = {
        Called = {
            PartyFirst = true
        },
        Landed = {
            FoesFirst = true
        }
    }
};
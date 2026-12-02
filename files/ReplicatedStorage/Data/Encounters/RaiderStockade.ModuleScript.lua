-- Decompiled with Potassium's decompiler.

return {
    AutoPath = true,
    MapIdentifier = "Waystation",
    MapType = "Gather",
    MapName = "The Waystation",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Boss",
    MinProgress = 2,
    Weight = 20,
    Unique = true,
    NoRematch = true,
    Difficulty = 4,
    CampVendor = "Merchant",
    GameInEncounter = false,
    Description = "The Red Rags hold a roadhouse on the forest road. Their leader, Vane the Red, keeps to the inside.",
    NightDescription = "Lit windows in a roadhouse on the forest road. Crossbowmen watch the yard from the balcony.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Gather = {
        Kind = "Waystation",
        Module = "Waystation",
        NoFullAmbush = true,
        Lair = "WaystationYard",
        Arenas = {
            Lair = "Yard"
        },
        Active = {}
    }
};
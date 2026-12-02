-- Decompiled with Potassium's decompiler.

return {
    AutoPath = true,
    MapIdentifier = "Waystation",
    MapType = "Gather",
    MapZone = "Forest",
    Enabled = false,
    ForceOnly = true,
    Pending = true,
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Boss",
    Unique = true,
    NoRematch = true,
    MapName = "The Waystation",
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
-- Decompiled with Potassium's decompiler.

return {
    AutoPath = true,
    MapIdentifier = "CovensCave",
    MapType = "Gather",
    MapZone = "Forest",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Boss",
    Unique = true,
    NoRematch = true,
    TimeOverride = "Night",
    MapName = "Coven\'s Cave",
    GameInEncounter = false,
    Description = "Under the hedges the coven dug deep. Somewhere below, something chained is breathing.",
    NightDescription = "Under the hedges the coven dug deep. Somewhere below, something chained is breathing.",
    Gather = {
        Kind = "CovensCave",
        Module = "CovensCave",
        NoFullAmbush = true,
        Ambush = "CovensCaveThralls",
        Lair = "CovensCaveLair",
        Den = "EmberEaterDen",
        Resume = {
            Ambush = "Garden",
            Den = "Den"
        },
        Arenas = {
            Ambush = "Den"
        },
        Stealth = {},
        Active = {}
    }
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "HedgewoodKnoll",
    MapType = "Gather",
    MapZone = "Forest",
    Enabled = true,
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Boss",
    Weight = 20,
    MinProgress = 5,
    MaxProgress = 11,
    Unique = true,
    Summons = "WitchsEmber",
    SummonsGrant = false,
    NoRematch = true,
    MinDread = 15,
    MinCamps = 2,
    TimeOverride = "Night",
    MapName = "The Hedgewood",
    GameInEncounter = false,
    Description = "Poppets hang from the hedges and turn slowly, though there is no wind. Somewhere past the thorns, someone is stirring a pot.",
    NightDescription = "Poppets hang from the hedges and turn slowly, though there is no wind. Somewhere past the thorns, someone is stirring a pot.",
    Gather = {
        Kind = "Hedgewood",
        Ambush = "HedgewoodCaught",
        Gate = "HedgewoodCaught",
        Module = "Hedgewood",
        NoFullAmbush = true,
        Active = {
            Wicker = { 3, 4 },
            Herb = { 3, 5 },
            Poppet = { 3, 5 },
            Glint = { 3, 5 }
        },
        Chances = {
            Mandrake = 0.6,
            HexStone = 0.45
        },
        Stealth = {}
    }
};
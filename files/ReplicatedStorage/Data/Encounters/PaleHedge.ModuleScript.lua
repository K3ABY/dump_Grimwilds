-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "PaleHedge",
    MapType = "Gather",
    MapZone = "Forest",
    Enabled = false,
    ForceOnly = true,
    Category = "Passive",
    EncounterType = "Gather",
    Unique = true,
    Summons = "MistSummons",
    SummonsGrant = false,
    SummonsMinDread = 15,
    SummonsMinProgress = 5,
    MapName = "The Pale Hedge",
    GameInEncounter = false,
    Description = "A rusted gate in an old estate wall. Beyond it, a hedge maze drowns in pale mist.",
    NightDescription = "The gate hangs open. Somewhere in the white maze, something large is breathing.",
    Gather = {
        Kind = "PaleHedge",
        Module = "PaleHedge",
        Gate = "PaleHedgeStarved",
        NoFullAmbush = true,
        Arenas = {
            Gate = "Gate"
        }
    }
};
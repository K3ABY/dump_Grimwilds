-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Rootwarren",
    MapVariant = "Grotto",
    MapType = "Gather",
    MapName = "Glowcap Grotto",
    MapZone = "HollowBelow",
    Category = "Passive",
    EncounterType = "Gather",
    ForceOnly = true,
    GameInEncounter = false,
    Description = "A side hollow carpeted in glowcaps, some of them taller than a man. The light carries a long way down here.",
    NightDescription = "A side hollow carpeted in glowcaps, some of them taller than a man. The light carries a long way down here.",
    Gather = {
        Kind = "Grotto",
        Ambush = "WarrenGrottoSwarm",
        Active = {
            Glowcap = { 10, 12 },
            GreatCap = { 3, 3 },
            Glint = { 5, 7 },
            DelverTools = { 1, 1 }
        },
        Arenas = {
            Ambush = "Swarm"
        }
    }
};
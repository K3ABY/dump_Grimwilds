-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Stormbreak",
    MapType = "Gather",
    MapZone = "HollowBelow",
    Enabled = true,
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Boss",
    Weight = 12,
    MinProgress = 5,
    Unique = true,
    Summons = "StormSummons",
    SummonsGrant = false,
    SummonsMinDread = 15,
    SummonsMinProgress = 5,
    MapName = "The Stormbreak",
    GameInEncounter = false,
    Description = "A sinkhole open to the sky, flooded knee-deep. A rock spire stands in the middle with an iron rod on top, and the storm keeps finding it.",
    NightDescription = "In the Gloom the only light in the sinkhole is the lightning, and the flowers that glow after it.",
    Gather = {
        Kind = "Stormbreak",
        Module = "Stormbreak",
        Ambush = "StormbreakSquall",
        Gate = "StormbreakDraw",
        Active = {
            Bulb = { 6, 8 },
            Reed = { 6, 8 },
            Bloom = { 5, 7 },
            Tree = { 2, 3 },
            Glass = { 2, 3 }
        },
        Arenas = {
            Ambush = "Field",
            Gate = "Spire"
        },
        Chains = {
            Ambush = {},
            Gate = {}
        }
    }
};
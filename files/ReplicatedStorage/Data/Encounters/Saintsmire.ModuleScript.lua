-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Saintsmire",
    MapType = "Gather",
    MapZone = "HollowBelow",
    Enabled = true,
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Boss",
    Weight = 12,
    MinProgress = 5,
    Unique = true,
    Summons = "PaladinSummons",
    SummonsGrant = false,
    SummonsMinDread = 15,
    SummonsMinProgress = 5,
    MapName = "The Saintsmire",
    GameInEncounter = false,
    Description = "An old battlefield sunk into the Hollow. Swords still stand in the mud where they fell, and on a rise in the middle a ruined chapel glows faintly gold.",
    NightDescription = "In the Gloom the grave-candles burn on the old battlefield, and the sealed chapel\'s light is the only warm thing for a long way.",
    Gather = {
        Kind = "Saintsmire",
        Module = "Saintsmire",
        Ambush = "SaintsmireRisen",
        Gate = "SaintsmireWatch",
        ChainHeal = 0.25,
        Active = {
            Blade = { 2, 3 },
            Bones = { 2, 3 },
            Shield = { 1, 2 },
            Banner = { 1, 2 },
            Glint = { 2, 3 }
        },
        Chances = {
            RelicBlade = 0.3,
            Reliquary = 0.6
        },
        Door = {
            Priest = 15,
            Warrior = 15,
            Dread = 15,
            Healing = 500,
            Condemned = 10
        },
        Arenas = {
            Ambush = "Field",
            Gate = "Nave"
        },
        Chains = {
            Ambush = {},
            Gate = { "SaintsmireKnell" }
        }
    }
};
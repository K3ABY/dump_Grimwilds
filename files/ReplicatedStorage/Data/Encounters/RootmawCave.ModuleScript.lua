-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootmawCave",
    MapType = "Gather",
    MapZone = "Forest",
    Enabled = true,
    Category = "Passive",
    EncounterType = "Gather",
    Weight = 25,
    MinProgress = 4,
    MaxProgress = 11,
    Unique = true,
    MapName = "Rootmaw Cave",
    GameInEncounter = false,
    Description = "A cave gapes under the roots of a fallen oak. Something has been digging here.",
    NightDescription = "Cold air breathes out from under the roots. Something down there is still digging.",
    Gather = {
        PuffcapChance = 0.7,
        WardStoneChance = 0.45,
        Ambush = "RootmawAmbush",
        Module = "Rootmaw",
        Active = {
            Vein = { 6, 8 },
            Glint = { 4, 6 },
            Glowcap = { 3, 4 },
            WebSack = { 2, 4 },
            Carcass = { 1, 1 },
            Deep = { 1, 2 },
            Geode = { 1, 1 },
            Remains = { 1, 1 },
            Puffcap = { 1, 2 },
            WardStone = { 1, 1 }
        },
        VeinKinds = {
            Coal = 42,
            Iron = 48,
            Deep = 10
        }
    }
};
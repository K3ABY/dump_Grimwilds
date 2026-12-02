-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "HeartTree",
    MapType = "Gather",
    MapZone = "Forest",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Gather",
    CardStyle = "Boss",
    Weight = 20,
    MinProgress = 3,
    Unique = true,
    NoRematch = true,
    MapName = "The Heart Tree",
    GameInEncounter = false,
    Description = "The Heart of the Grimwood, with a Sylvan town built up its trunk. The top of the tree is rotting. Sable the Crownthief has taken the crown for his nest, and his sick brother lies in it.",
    NightDescription = "Lanterns burn in the lower town. The houses above them are dark, and Sable is out hunting.",
    Gather = {
        Kind = "HeartTree",
        Module = "HeartTree",
        Ambush = "HeartTreeCrown",
        Gate = "HeartTreeCrown",
        Active = {
            Cache = { 7, 10 },
            Glint = { 5, 8 },
            Hoard = { 1, 2 }
        },
        Arenas = {
            Ambush = "Crown",
            Gate = "Crown"
        }
    }
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootmawCave",
    MapType = "Cave",
    MapZone = "Forest",
    Enabled = false,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "The Rootmaw Wakes",
    Description = "The noise carried. The floor splits, and something huge chews its way up toward the light.",
    NightDescription = "The noise carried. The floor splits, and something huge chews its way up toward the light.",
    MinEnemies = 2,
    Arena = "Ambush",
    EnemyData = {
        Boss = "Rootmaw",
        Base = { "Rootmaw" },
        Guaranteed = { "Rootmaw" },
        Enemies = {
            Rockmite = {
                Priority = 5
            },
            Spider = {
                Priority = 1
            }
        }
    }
};
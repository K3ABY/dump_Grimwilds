-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootmawCave",
    MapType = "Cave",
    MapZone = "Forest",
    Enabled = false,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "The Old Snapper",
    Description = "It was never a boulder. The hoard shifts as the shell rises out of it.",
    NightDescription = "It was never a boulder. The hoard shifts as the shell rises out of it.",
    MinEnemies = 2,
    Arena = "Sleeper",
    EnemyData = {
        Base = { "Mossback Snapper" },
        Guaranteed = { "Mossback Snapper" },
        Enemies = {
            Spider = {
                Priority = 2
            },
            Puffcap = {
                Priority = 2
            }
        }
    }
};
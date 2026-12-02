-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "SunkenVault",
    MapVariant = "Sealed",
    MapType = "Combat",
    MapName = "The Sealed Delver Cache",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    Unique = true,
    FlagDelay = 1,
    ForceWhenReady = true,
    MinEnemies = 2,
    Description = "The delver\'s key fits a vault door under the old works. Roots have grown over the lock, and something down there still guards it.",
    NightDescription = "The key is cold in your hand. Behind the vault door, the roots are pulsing.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    RequiresFlags = { "DelverKey" },
    EnemyData = {
        Guaranteed = { "Rootbound Delver", "Rootbound Delver" },
        Enemies = {
            ["Rootbound Delver"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Blightroot Tendril"] = {
                Priority = 1,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
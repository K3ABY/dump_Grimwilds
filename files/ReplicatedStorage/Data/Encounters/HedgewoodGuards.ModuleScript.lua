-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "HedgewoodKnoll",
    MapType = "Combat",
    MapZone = "Forest",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "The Coven Gate",
    Arena = "Door",
    TimeOverride = "Night",
    Description = "The Thralls raise their billhooks. The twine on their arms creaks as they come.",
    NightDescription = "The Thralls raise their billhooks. The twine on their arms creaks as they come.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Base = { "Twine-Bound Thrall" },
        BaseByParty = { 2, 3, 4, 4 },
        Enemies = {
            ["Twine-Bound Thrall"] = {
                Priority = 1
            }
        }
    },
    Readiness = {
        Spotted = {
            FoesFirst = true,
            Banner = "A Thrall saw you. They strike first."
        },
        Hunted = {
            FoesFirst = true,
            Banner = "The witch-lights died, and the Thralls found you in the dark."
        }
    }
};
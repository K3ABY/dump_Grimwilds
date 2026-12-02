-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "TitheHold",
    MapType = "Combat",
    MapZone = "HollowBelow",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "Caught in the Hold",
    Arena = "Square",
    Description = "Masks turn toward you. The patrol closes in.",
    NightDescription = "Masks turn toward you. The patrol closes in.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Guaranteed = { "Mawsworn Warden", "Mawsworn Fang" },
        Enemies = {
            ["Mawsworn Warden"] = {
                Priority = 1
            },
            ["Mawsworn Fang"] = {
                Priority = 1
            },
            ["Mawsworn Coilhook"] = {
                Priority = 1
            },
            ["Mawsworn Acolyte"] = {
                Priority = 2
            }
        }
    },
    Readiness = {
        Caught = {
            FoesFirst = true
        }
    }
};
-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "TitheHold",
    MapType = "Combat",
    MapZone = "HollowBelow",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Fight",
    CardStyle = "Boss",
    MapName = "The Rite Is Kept",
    Arena = "Altar",
    Difficulty = 5,
    Description = "The Tithe-Keeper lifts the bowl over the chasm. Below, something long and scaled turns toward the light.",
    NightDescription = "The Tithe-Keeper lifts the bowl over the chasm. Below, something long and scaled turns toward the light.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Boss = { "The Tithe-Keeper", "Chasmjaw" },
        Guaranteed = { "The Tithe-Keeper", "Chasmjaw" },
        Base = { "The Tithe-Keeper", "Chasmjaw", "Mawsworn Acolyte", "Mawsworn Coilhook" },
        BaseByParty = { 2, 3, 4, 4 },
        Enemies = {
            ["Mawsworn Acolyte"] = {
                Priority = 1
            },
            ["Mawsworn Warden"] = {
                Priority = 1
            },
            ["Mawsworn Coilhook"] = {
                Priority = 1
            }
        }
    },
    Readiness = {
        Unseen = {
            PartyFirst = true,
            FoeMana = 0
        },
        Seen = {},
        Lockdown = {
            FoesFirst = true
        },
        Rite = {
            FoesFirst = true
        }
    }
};
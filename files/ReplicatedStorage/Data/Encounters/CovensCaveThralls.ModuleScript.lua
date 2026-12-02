-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Twine-Bound Thrall"] = {
        Priority = 1
    }
};

return {
    MapIdentifier = "CovensCaveFight",
    MapType = "Combat",
    MapZone = "Forest",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "Caught in the Warren",
    TimeOverride = "Night",
    Description = "The Thralls close in from the dark, billhooks raised.",
    NightDescription = "The Thralls close in from the dark, billhooks raised.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Base = { "Twine-Bound Thrall" },
        BaseByParty = { 2, 2, 3, 3 },
        Enemies = v1
    },
    Waves = {
        Count = 4,
        RestHeal = 0.1,
        CountsByParty = { { 2, 2, 3, 3 }, { 2, 3, 3, 3 }, { 3, 3, 4, 4 }, { 3, 4, 4, 4 } },
        Pool = v1,
        Text = { nil, "More Thralls come out of the dark", "The Thralls keep coming" },
        Final = {
            Text = "The Wicker Warden",
            Lead = { "Wicker Warden" },
            Pool = v1
        }
    },
    Readiness = {
        Spotted = {
            FoesFirst = true,
            Banner = "A Thrall saw you. They strike first."
        },
        Hunted = {
            FoesFirst = true,
            Banner = "The Thralls found you in the dark."
        }
    }
};
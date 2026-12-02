-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Snatch Gob"] = {
        Priority = 3,
        LevelAddition = 0
    },
    ["Pot Gob"] = {
        Priority = 3,
        LevelAddition = 0
    },
    ["Dart Gob"] = {
        Priority = 3,
        LevelAddition = 0
    },
    ["Tall Gob"] = {
        Priority = 3,
        LevelAddition = 0
    },
    ["Brew Gob"] = {
        Priority = 2,
        LevelAddition = 0
    }
};
local v2 = { "The gate gives. The warband floods the yard.", "More of them pour through the gate.", "Their biggest pile in behind the rest.", "Warboss Gutsnort rides through the gate." };
local v3 = {
    Text = "Warboss Gutsnort rides through the gate.",
    Boss = "Warboss Gutsnort",
    Lead = { "Warboss Gutsnort" },
    Pool = {
        ["Dart Gob"] = {
            Priority = 2,
            LevelAddition = 0
        },
        ["Grub Gob"] = {
            Priority = 1,
            LevelAddition = 0
        }
    }
};

return {
    MapIdentifier = "GoblinFortCharge",
    MapType = "Combat",
    MapZone = "Forest",
    Enabled = false,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "The Breach",
    Arena = "Yard",
    MinEnemies = 3,
    Description = "The warband broke through the gate. Hold the yard against wave after wave, then their Warboss.",
    NightDescription = "The warband broke through the gate. Hold the yard against wave after wave, then their Warboss.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -18,
        Yaw = -6
    },
    EnemyData = {
        Enemies = v1,
        Base = { "Tall Gob", "Pot Gob", "Brew Gob", "Snatch Gob" },
        BaseByParty = { 3, 4, 4, 4 }
    },
    Waves = {
        Count = 4,
        RestHeal = 0.1,
        PartyCount = { 4, 4, 4, 4 },
        CountsByParty = { { 3, 3, 3, 1 }, { 4, 4, 4, 2 }, { 4, 4, 4, 2 }, { 4, 4, 4, 3 } },
        Text = v2,
        Groups = {
            {
                Text = "More of them pour through the gate.",
                Lead = { "Grub Gob", "Tall Gob" },
                Pool = v1
            },
            {
                Text = "Their biggest pile in behind the rest.",
                Lead = { "Grub Gob", "Grub Gob", "Brew Gob" },
                Pool = {
                    ["Dart Gob"] = {
                        Priority = 2,
                        LevelAddition = 0
                    },
                    ["Tall Gob"] = {
                        Priority = 1,
                        LevelAddition = 0
                    }
                }
            }
        },
        Final = v3
    },
    Solo = {
        Waves = {
            Count = 4,
            RestHeal = 0.12,
            Outnumbered = true,
            Counts = { 3, 3, 3, 1 },
            Text = v2,
            Groups = {
                {
                    Text = "More of them pour through the gate.",
                    Lead = { "Grub Gob", "Tall Gob" },
                    Pool = v1
                },
                {
                    Text = "Their biggest piles in behind the rest.",
                    Lead = { "Grub Gob", "Brew Gob" },
                    Pool = {
                        ["Dart Gob"] = {
                            Priority = 2,
                            LevelAddition = 0
                        }
                    }
                }
            },
            Final = v3
        }
    }
};
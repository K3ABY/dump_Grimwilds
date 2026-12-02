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
        Priority = 2,
        LevelAddition = 0
    },
    ["Brew Gob"] = {
        Priority = 2,
        LevelAddition = 0
    }
};
local v2 = { "The gate crashes in. The warband waits in the pit.", "More of them drop off the wall walk.", "The war drum booms. Their biggest bruisers wade in." };
local v3 = {
    {
        Text = "More of them drop off the wall walk.",
        Lead = { "Grub Gob", "Dart Gob" },
        Pool = v1
    }
};

return {
    MapIdentifier = "GoblinFortCharge",
    MapType = "Combat",
    MapZone = "Forest",
    Enabled = false,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "The Mud Pit",
    Arena = "Yard",
    MinEnemies = 3,
    Description = "The gate is down. The whole warband waits for you in the mud pit, and someone\'s found the powder store.",
    NightDescription = "The gate is down. The whole warband waits for you in the mud pit, and someone\'s found the powder store.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = v1,
        Base = { "Pot Gob", "Tall Gob", "Brew Gob", "Snatch Gob" },
        BaseByParty = { 3, 4, 4, 4 }
    },
    Waves = {
        Count = 3,
        RestHeal = 0.1,
        PartyCount = { 3, 3, 3, 3 },
        CountsByParty = { { 3, 3, 3 }, { 4, 4, 4 }, { 4, 4, 4 }, { 4, 4, 4 } },
        Text = v2,
        Groups = v3,
        Final = {
            Text = "The war drum booms. Their biggest bruisers wade in.",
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
    Solo = {
        Waves = {
            Count = 3,
            RestHeal = 0.12,
            Outnumbered = true,
            Counts = { 3, 3, 3 },
            Text = v2,
            Groups = v3,
            Final = {
                Text = "The war drum booms. Their biggest bruiser wades in.",
                Lead = { "Grub Gob", "Brew Gob" },
                Pool = {
                    ["Dart Gob"] = {
                        Priority = 2,
                        LevelAddition = 0
                    }
                }
            }
        }
    }
};
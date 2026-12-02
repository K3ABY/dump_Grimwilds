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
        Priority = 1,
        LevelAddition = 0
    }
};
local v2 = { "Too slow. The goblins pour out to meet you.", "More of them come over the ditch.", "The ground shakes. Something big is coming." };
local v3 = {
    {
        Text = "More of them come over the ditch.",
        Lead = { "Tall Gob", "Brew Gob" },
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
    MapName = "The Goblin Horde",
    Arena = "Field",
    MinEnemies = 3,
    Description = "The gate stays shut. The whole fort comes out to meet you on the field.",
    NightDescription = "The gate stays shut. The whole fort comes out to meet you on the field.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = v1,
        Base = { "Snatch Gob", "Pot Gob", "Dart Gob", "Brew Gob" },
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
            Text = "The ground shakes. A Grub Gob shoulders through the pack.",
            Lead = { "Grub Gob", "Brew Gob" },
            Pool = {
                ["Dart Gob"] = {
                    Priority = 2,
                    LevelAddition = 0
                },
                ["Tall Gob"] = {
                    Priority = 2,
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
                Text = "The ground shakes. A Grub Gob shoulders through the pack.",
                Lead = { "Grub Gob" },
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
        }
    }
};
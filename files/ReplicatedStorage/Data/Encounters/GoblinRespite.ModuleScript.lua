-- Decompiled with Potassium's decompiler.

local v1 = { {
        Text = "Archers on the ledges.",
        Pool = {
            ["Dart Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Pot Gob"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    }, {
        Text = "A shaman and her circle.",
        Pool = {
            ["Brew Gob"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Pot Gob"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Snatch Gob"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    }, {
        Text = "A scrap-armoured rush.",
        Pool = {
            ["Pot Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Snatch Gob"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    } };
local v2 = {
    Text = "The King\'s own guard.",
    Pool = {
        ["Pot Gob"] = {
            Priority = 2,
            LevelAddition = 0
        },
        ["Brew Gob"] = {
            Priority = 1,
            LevelAddition = 0
        },
        ["Dart Gob"] = {
            Priority = 1,
            LevelAddition = 0
        }
    }
};

return {
    Enabled = false,
    MapIdentifier = "KingsWarren",
    MapType = "Combat",
    MapName = "The King\'s Warren",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    Unique = true,
    ForceWhenReady = true,
    Description = "The scrawled map ends at a cave mouth. Coins glint in the dark.",
    NightDescription = "The scrawled map ends at a cave mouth. Someone inside is counting.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    RequiresFlags = { "GoblinMap" },
    Waves = {
        RestHeal = 0.1,
        Count = { 3, 5 },
        Extra = { 0, 1 },
        Text = { "The warren\'s lookouts." },
        Groups = v1,
        Final = v2
    },
    Solo = {
        Waves = {
            Count = 3,
            RestHeal = 0.15,
            Outnumbered = true,
            Extra = { 0, 0 },
            Text = { "The warren\'s lookouts." },
            Groups = v1,
            Final = v2
        }
    },
    EnemyData = {
        Enemies = {
            ["Snatch Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Tall Gob"] = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Pot Gob"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 64, Name: Effect
    end
};
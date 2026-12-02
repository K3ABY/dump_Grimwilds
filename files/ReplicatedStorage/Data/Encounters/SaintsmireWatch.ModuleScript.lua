-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Mawsworn Fang"] = {
        Priority = 3,
        LevelAddition = 0
    },
    ["Mawsworn Coilhook"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Mawsworn Acolyte"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Mawsworn Warden"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Stillwater Wraith"] = {
        Priority = 2,
        LevelAddition = 0
    }
};

return {
    Music = "KnellWaves",
    MusicHold = true,
    MapIdentifier = "Saintsmire",
    MapType = "Combat",
    MapZone = "HollowBelow",
    Enabled = false,
    Category = "Hostile",
    EncounterType = "Fight",
    MapName = "The Last Watch",
    Arena = "Nave",
    OpeningCover = true,
    Description = "The seal is broken. Inside the chapel a knight in tarnished gold kneels at the altar, and behind you the Mawsworn are already crossing the field.",
    NightDescription = "The seal is broken. Inside the chapel a knight in tarnished gold kneels at the altar, and behind you the Mawsworn are already crossing the field.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Enemies = {
            ["Mawsworn Fang"] = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Mawsworn Coilhook"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mawsworn Acolyte"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mawsworn Warden"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },
    Waves = {
        Count = 3,
        RestHeal = 0.1,
        PartyCount = { 3, 3, 4, 4 },
        Pool = v1,
        Text = { "The Mawsworn reach the chapel doors.", "More lanterns come across the field.", "The last of them are here. Something heavy is moving behind them." }
    },
    Solo = {
        Waves = {
            Count = 2,
            RestHeal = 0.1,
            Pool = v1,
            Text = { "The Mawsworn reach the chapel doors.", "The last of them are here. Something heavy is moving behind them." }
        }
    }
};
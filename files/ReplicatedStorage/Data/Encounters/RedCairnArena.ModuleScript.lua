-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RedCairnAmphitheatre",
    MapType = "Combat",
    MapName = "The Red Cairn",
    Enabled = false,
    Category = "Hostile",
    EncounterType = "Fight",
    SummonsOffer = false,
    MinProgress = 99,
    MaxProgress = 99,
    Weight = 0,
    Description = "Hrolf\'s warband pours into the ring. He wants a show.",
    NightDescription = "Hrolf\'s warband pours into the ring. He wants a show.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -24,
        Yaw = -6
    },
    EnemyData = {
        Base = { "Cairn Whelp", "Cairn Whelp", "Shieldthane", "Cairn Whelp" },
        Guaranteed = { "Cairn Whelp", "Cairn Whelp", "Shieldthane", "Cairn Whelp" },
        Enemies = {}
    },
    Readiness = {
        Proven = {
            PartyFirst = true
        }
    },
    Arena = {
        Clock = 150,
        Grace = 2,
        SlowTime = 1.3,
        Pack = "Cairn Whelp",
        MinPack = 2,
        Target = { 20, 26, 33, 39 },
        Weights = {
            ["Cairn Whelp"] = 6,
            Shieldthane = 3,
            ["Young Bearsark"] = 3,
            Hornblower = 2
        },
        Caps = {
            Shieldthane = 1,
            ["Young Bearsark"] = 1,
            Hornblower = 1
        },
        Banner = {
            Eyebrow = "THE RED CAIRN",
            Title = "Show Him Some Fun",
            Flavour = "Cut down %d of the warband before the time runs out."
        },
        Outcome = {
            Won = {
                Eyebrow = "HROLF RISES",
                Title = "That Was Quite a Show",
                Flavour = "The warband falls back to the stands. The big man is coming down himself."
            },
            Failed = {
                Eyebrow = "TIME",
                Title = "Not Good Enough",
                Flavour = "Hrolf waves the warband off and turns his back on the ring."
            }
        }
    },

    Effect = function() -- Line: 40, Name: Effect
    end
};
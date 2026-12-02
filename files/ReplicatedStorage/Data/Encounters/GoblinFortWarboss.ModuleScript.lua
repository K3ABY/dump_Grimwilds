-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "GoblinFortCharge",
    MapType = "Combat",
    MapZone = "Forest",
    MapName = "The Warboss Charges",
    Arena = "Yard",
    Enabled = false,
    ForceOnly = true,
    Category = "Hostile",
    EncounterType = "Filler",
    CardStyle = "Boss",
    Unique = true,
    Difficulty = 4,
    Description = "The walls held. Warboss Gutsnort charges the gate himself.",
    NightDescription = "The walls held. Warboss Gutsnort charges the gate himself.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -18,
        Yaw = -6
    },
    EnemyData = {
        Boss = "Warboss Gutsnort",
        Guaranteed = { "Warboss Gutsnort" },
        Base = { "Warboss Gutsnort", "Grub Gob", "Dart Gob" },
        BaseByParty = { 1, 2, 2, 3 },
        Escorts = { "Grub Gob", "Dart Gob" },
        Enemies = {
            ["Grub Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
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
};
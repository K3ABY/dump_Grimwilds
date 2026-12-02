-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "SunkenVault",
    MapType = "Combat",
    MapZone = "HollowBelow",
    MapName = "The Sunken Barrow",
    Category = "Hostile",
    EncounterType = "Filler",
    CardStyle = "Boss",
    ForceOnly = true,
    Unique = true,
    Summons = "BarrowSummons",
    SummonsMinProgress = 5,
    MinDread = 15,
    Difficulty = 5,
    UnlockWhy = "Beat the Barrow King in the Sunken Barrow",
    Description = "A burial mound sunk into the Hollow. Grave slabs ring a chamber lit by cold blue lanterns, and on a throne of piled bones a crowned lich holds up a lantern full of souls.",
    NightDescription = "In the Gloom every lantern in the barrow is lit. The dead stand in rows along the walls, and the crowned one on the bone throne is already watching the door.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -22,
        Yaw = -4
    },
    EnemyData = {
        Boss = "The Barrow King",
        Guaranteed = { "The Barrow King" },
        Enemies = {}
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
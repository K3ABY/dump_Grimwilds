-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "ForestWolfDen",
    MapType = "Combat",
    MapName = "The Pale Den",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Filler",
    ForceOnly = true,
    Unique = true,
    Summons = "SilverHowl",
    MinDread = 15,
    MinCamps = 2,
    Difficulty = 5,
    MinEnemies = 1,
    UnlockWhy = "Bring the Pale Mother to heel",
    UnlockImage = "rbxassetid://71015172194789",
    Description = "Pale tracks in the frost lead to a den under a fallen oak. Something big and white is waiting at its mouth, and it has been watching you for a while.",
    NightDescription = "A white shape sits under the moon at the mouth of the den. When it howls, the whole wood answers.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Boss = "Pale Mother",
        Guaranteed = { "Pale Mother", "Wolf", "Wolf" },
        Enemies = {}
    },

    Effect = function() -- Line: 26, Name: Effect
    end
};
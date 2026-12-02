-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "Rootwarren",
    MapVariant = "HeartChamber",
    MapType = "Combat",
    MapName = "The Heart Chamber",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Filler",
    CardStyle = "Boss",
    ForceOnly = true,
    Difficulty = 5,
    MinEnemies = 2,
    Description = "The tunnel ends at the Heart of the root. The foreman who ordered it dug is still here, and the Heart has grown into him.",
    NightDescription = "The tunnel ends at the Heart of the root. The foreman who ordered it dug is still here, and the Heart has grown into him.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    EnemyData = {
        Boss = { "The Rootbound Foreman" },
        Guaranteed = { "The Rootbound Foreman" },
        Escorts = { "Rootbound Delver" },
        Enemies = {
            ["Rootbound Delver"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 25, Name: Effect
    end
};
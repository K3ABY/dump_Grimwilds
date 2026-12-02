-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "AscendingRoot",
    MapVariant = "Still",
    MapType = "Combat",
    MapName = "The Ascending Root",
    MapZone = "HollowBelow",
    Category = "Hostile",
    EncounterType = "Boss",
    CardStyle = "Undercoil",
    Difficulty = 5,
    MinEnemies = 1,
    TimeOverride = "Night",
    Description = "At the bottom of the Hollow the great root climbs out of the black water, and something has coiled itself all the way up it.",
    NightDescription = "At the bottom of the Hollow the great root climbs out of the black water, and something has coiled itself all the way up it.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -24,
        Yaw = -6
    },
    BossStats = {
        MaxHealth = 1.8,
        Damage = 1.5
    },
    DialogueTree = {
        SceneImage = "rbxassetid://109108447517280",
        Dialogue = "The root is scaled from the water to the dark. Two horns turn toward you, and the throat beneath them glows like a lantern. Inside the light, a robed shape raises its hands. The serpent lowers its head.",
        Options = { {
                Text = "Draw your weapons"
            } }
    },
    EnemyData = {
        Boss = { "Undercoil" },
        Guaranteed = { "Undercoil" },
        Enemies = {}
    },

    Effect = function() -- Line: 33, Name: Effect
    end
};
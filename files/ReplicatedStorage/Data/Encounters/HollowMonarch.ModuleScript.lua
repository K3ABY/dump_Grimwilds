-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "HollowMonarch",
    MapType = "Combat",
    MapName = "Heart of the Grimwood",
    MapZone = "Forest",
    Category = "Hostile",
    EncounterType = "Boss",
    CardStyle = "Grimwood",
    Difficulty = 5,
    MinEnemies = 1,
    TimeOverride = "Night",
    Description = "The oldest trees of the Grimwood once stood guard here. Two of them still do, and the rot wears them both.",
    NightDescription = "The oldest trees of the Grimwood once stood guard here. Two of them still do, and the rot wears them both.",
    MusicDay = "ForestCombatNight",
    MusicNight = "ForestCombatNight",
    Camera = {
        Pitch = -24,
        Yaw = -6
    },
    DialogueTree = {
        SceneImage = "rbxassetid://88522285929358",
        Dialogue = "At the heart of the Grimwood, a crowned stag skull lifts a lantern that burns a faint, wrong violet. Behind him, something the size of a cottage tears its roots out of the earth. The Monarch raises his lantern. Behind him, the Colossus lowers its head.",
        Options = { {
                Text = "Draw your weapons"
            } }
    },
    EnemyData = {
        Boss = { "Hollow Monarch", "Blightroot Colossus" },
        Guaranteed = { "Hollow Monarch", "Blightroot Colossus" },
        Enemies = {
            Wolf = {
                Priority = 2,
                LevelAddition = 0
            },
            Spider = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 40, Name: Effect
    end
};
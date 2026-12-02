-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Silt Crayback"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Mirethirst Leech"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Lanternback Eel"] = {
        Priority = 1,
        LevelAddition = 0
    }
};

return {
    MapIdentifier = "DeepLineMap",
    MapType = "Combat",
    MapName = "The Deep Line",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 1,
    MaxProgress = 6,
    Weight = 8,
    Unique = true,
    MinEnemies = 2,
    Description = "A silt diver needs someone to hold his line.",
    NightDescription = "A silt diver needs someone to hold his line.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Speaker = "Silt Diver",
        Say = "Hold my line and I\'ll split what I bring up.",
        Dialogue = "A diver stands at the bow of his skiff. His line runs down into a glow under the black water.",
        Scene = {
            Set = "DeepLine"
        },
        Options = { {
                Text = "Hold his line",
                Target = "Winch",
                Beat = "Dive",
                Reward = "Reward: his haul, bigger the deeper he gets",
                BeatCaption = "He goes over the side. The line pays out, and something else starts up.",
                Outcome = "Line"
            }, {
                Text = "Rob his skiff",
                Target = "Sacks",
                Beat = "Rob",
                Reward = "Reward: his sacks (gold and a cache roll)",
                BeatCaption = "He turns on you, gaff up. Something big stirs under the skiff.",
                Outcome = "Rob"
            } }
    },
    Outcomes = {
        Line = {
            Guaranteed = { "Lanternback Eel" }
        },
        Rob = {
            Guaranteed = { "Silt Diver", "Silt Crayback" },
            Items = { {
                    Item = "Gold",
                    Quantity = { 60, 90 }
                } }
        }
    },
    EnemyData = {
        Line = v1,
        Rob = {
            ["Silt Crayback"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Mirethirst Leech"] = {
                Priority = 1,
                LevelAddition = 0
            }
        },
        Enemies = v1
    },

    Effect = function() -- Line: 72, Name: Effect
    end
};
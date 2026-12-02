-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Bandit Thief"] = {
        Priority = 1,
        LevelAddition = 0
    }
};

return {
    MapIdentifier = "Forest2",
    MapType = "Combat",
    MapName = "The Picked Camp",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinDread = 10,
    MinProgress = 2,
    MaxProgress = 11,
    Weight = 7,
    Unique = true,
    MinEnemies = 2,
    Description = "The last camp before yours, torn apart. A survivor waves you down.",
    NightDescription = "A trampled campfire, and someone crying beside it. A flare burns on the ridge.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Say = "\"They took everything! They went that way!\"",
        Dialogue = "A flare burns on the ridge.",
        Scene = {
            Set = "PickedCamp"
        },
        Options = { {
                Text = "Chase the raiders",
                Target = "Flare",
                Beat = "Chase",
                Dialogue = "The raiders turn. Their captain draws.",
                Options = { {
                        Text = "Fight",
                        Beat = "Ambush",
                        Outcome = "Chased"
                    } }
            }, {
                Text = "Guard their things",
                Target = "Camp",
                Beat = "Guard",
                Say = "\"Stay the night? I\'ll repay you.\"",
                Dialogue = "At your next camp: a potion each, or 100 gold.",
                Options = { {
                        Text = "Keep watch",
                        Target = "Fire",
                        Beat = "Watch",
                        Outcome = "Guarded"
                    } }
            } }
    },
    Outcomes = {
        Chased = {
            DreadRelic = 3,
            DreadSource = "PickedCamp",
            Items = { {
                    Item = "Gold",
                    Quantity = { 30, 45 }
                } }
        },
        Guarded = {
            NoCombat = true,
            DreadPrice = "Guard",
            DreadRelic = 2,
            DreadSource = "PickedCamp"
        }
    },
    EnemyData = {
        Guaranteed = { "Lookout Captain" },
        Chased = v1,
        Enemies = v1
    },

    Effect = function() -- Line: 63, Name: Effect
    end
};
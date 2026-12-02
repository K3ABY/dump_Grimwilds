-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "DrownedGalleries",
    MapType = "Combat",
    MapName = "The Hungry Edge",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 3,
    MaxProgress = 8,
    Weight = 8,
    Unique = true,
    MinEnemies = 2,
    Description = "A sword in a dead delver\'s hand. It wants a new one.",
    NightDescription = "A sword in a dead delver\'s hand. It wants a new one.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A drowned delver stands neck-deep in the black water, a bone-wrapped sword held up out of it. The blade hums as you come close.",
        Scene = {
            Set = "HungryEdge"
        },
        Options = { {
                Text = "Reach for it",
                Target = "Blade",
                Beat = "Reach",
                MarkChoosers = true,
                Reward = "Reward: the blade\'s Hunger, for whoever hurts him most",
                BeatCaption = "The blade wakes. He rises to meet whoever wants it.",
                Outcome = "Reach"
            }, {
                Text = "Break it",
                Target = "Stone",
                Beat = "Break",
                Reward = "Reward: 90-130 gold and a cache roll, but he hits harder",
                BeatCaption = "Stone rings on bone. The hunger has nowhere to go but into him.",
                Outcome = "Break"
            } }
    },
    Outcomes = {
        Reach = {},
        Break = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 90, 130 }
                } }
        }
    },
    EnemyData = {
        Guaranteed = { "Edgebound", "Amberback Thrall" },
        Enemies = {
            Veinheart = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Rootbound Delver"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 61, Name: Effect
    end
};
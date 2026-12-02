-- Decompiled with Potassium's decompiler.

return {
    MapIdentifier = "RootShrine",
    MapType = "Combat",
    MapName = "The Undying Lamp",
    MapZone = "HollowBelow",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 1,
    MaxProgress = 4,
    Weight = 8,
    Unique = true,
    Pending = true,
    MinEnemies = 2,
    Description = "A delver lamp still burns down here. Keep it lit.",
    NightDescription = "A delver lamp still burns down here. Keep it lit.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    Solo = {
        MinEnemies = 2
    },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Claim = 1,
        Dialogue = "A delver lamp still burns on an old altar, ringed with dead moths. Something big moves in the dark past its light. The first to take it carries it.",
        Scene = {
            Set = "UndyingLamp"
        },
        Options = { {
                Text = "Take the lamp",
                Target = "Lamp",
                Beat = "Take",
                Reward = "Reward: keep it lit through 4 fights and it\'s yours",
                BeatCaption = "The flame leans toward you. Out in the dark, a teal light leans too.",
                Outcome = "Take"
            }, {
                Text = "Snuff it",
                Target = "Snuffer",
                Beat = "Snuff",
                Reward = "Reward: 2 Lamp-glass, 2 Glimmerdust and 50-80 gold",
                BeatCaption = "The flame dies. Now the only light down here is hers.",
                Outcome = "Snuff"
            } }
    },
    Outcomes = {
        Take = {},
        Snuff = {
            Items = { {
                    Item = "Lamp-glass",
                    Quantity = 2
                }, {
                    Item = "Glimmerdust",
                    Quantity = 2
                }, {
                    Item = "Gold",
                    Quantity = { 50, 80 }
                } }
        }
    },
    EnemyData = {
        Guaranteed = { "Lampmother", "Wickmoth" },
        Enemies = {
            Wickmoth = {
                Priority = 3,
                LevelAddition = 0
            },
            Lurecrawler = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },

    Effect = function() -- Line: 64, Name: Effect
    end
};
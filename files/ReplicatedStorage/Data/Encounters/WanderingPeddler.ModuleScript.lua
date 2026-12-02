-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Hired Blade"] = {
        Priority = 2,
        LevelAddition = 0
    }
};

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Wandering Peddler",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 1,
    MaxProgress = 10,
    Weight = 9,
    Unique = true,
    Pending = true,
    Description = "A peddler\'s cart sits axle-deep in the mud. He\'s shouting for help, and his two hired blades look bored.",
    NightDescription = "A lantern swinging from a stuck cart.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Speaker = "Peddler",
        Say = "Help an old man out of the muck?",
        Dialogue = "A cart sunk to the axles in black mud. Its hired blades lean on it, bored.",
        Scene = {
            Set = "WanderingPeddler"
        },
        Options = { {
                Text = "Push the cart free",
                Target = "Wheel",
                Beat = "Push",
                Dialogue = "The wheel comes loose with a sucking pop. Then the trees fill with bandits: the ones who sank it.",
                Options = { {
                        Text = "Fight beside the blades",
                        Target = "Blades",
                        Beat = "Bandits",
                        Outcome = "Help"
                    } }
            }, {
                Text = "Rob the peddler",
                Target = "Goods",
                Beat = "Rob",
                Dialogue = "\"Should\'ve known.\" He ducks behind the cart, and his blades stop looking bored.",
                Options = { {
                        Text = "Fight",
                        Target = "Blades",
                        Beat = "Ambush",
                        Outcome = "Rob"
                    } }
            } }
    },
    Outcomes = {
        Help = {
            CampVendor = "Merchant",
            MinEnemies = 3,
            SetFlags = { "PeddlerFriend" },
            Allies = { {
                    Name = "Hired Blade",
                    Count = 2,
                    Label = "BLADE",
                    HealthScale = 1.3,
                    Actions = { "Strike", "Thrust", "BladeThrow" }
                } },
            Items = { {
                    Item = "Cloth",
                    Quantity = { 1, 2 }
                } }
        },
        Rob = {
            MinEnemies = 1,
            SetFlags = { "RobbedPeddler" },
            BackRow = { "Hired Blade" }
        }
    },
    EnemyData = {
        Help = {
            ["Bandit Thief"] = {
                Priority = 2,
                LevelAddition = 0
            },
            ["Bandit Duelist"] = {
                Priority = 2,
                LevelAddition = 0
            }
        },
        Rob = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "A cart loaded with sacks and crates is sunk to the axles in black mud. Its owner, a wiry peddler, waves you over. \"Help an old man out of the muck and I\'ll make it worth your while. I set up shop wherever there\'s a fire.\"",
            Options = { {
                    Text = "Push the cart free",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "It takes all of you, but the wheels finally come loose with a sucking pop. The peddler grins and tosses you a bolt of cloth. \"Where are you camping? I\'ll follow you in.\"",
                    Options = { {
                            Text = "Lead the way",
                            Outcome = "Help"
                        } }
                }, {
                    Text = "Rob the peddler",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "The peddler\'s smile drops. \"Should\'ve known.\" His hired blades stop looking bored.",
                    Options = { {
                            Text = "Fight",
                            Outcome = "Rob"
                        } }
                } }
        },
        Outcomes = {
            Help = {
                NoCombat = true,
                CampVendor = "Merchant",
                SetFlags = { "PeddlerFriend" },
                Items = { {
                        Item = "Cloth",
                        Quantity = { 1, 2 }
                    } }
            },
            Rob = {
                SetFlags = { "RobbedPeddler" },
                Items = { {
                        Item = "Gold",
                        Quantity = { 50, 80 }
                    }, {
                        Item = "Iron",
                        Quantity = { 1, 2 }
                    }, {
                        Item = "Hide",
                        Quantity = { 1, 2 }
                    } }
            }
        },
        EnemyData = {
            Rob = {
                ["Bandit Thief"] = {
                    Priority = 2,
                    LevelAddition = 0
                },
                ["Bandit Duelist"] = {
                    Priority = 2,
                    LevelAddition = 0
                }
            },
            Enemies = {
                ["Bandit Thief"] = {
                    Priority = 2,
                    LevelAddition = 0
                },
                ["Bandit Duelist"] = {
                    Priority = 2,
                    LevelAddition = 0
                }
            }
        }
    },

    Effect = function() -- Line: 102, Name: Effect
    end
}, script.Name);
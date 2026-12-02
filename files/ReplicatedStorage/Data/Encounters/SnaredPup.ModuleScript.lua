-- Decompiled with Potassium's decompiler.

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "Snared Pup",
    MapZone = "Forest",
    Category = "Passive",
    EncounterType = "Event",
    MinProgress = 1,
    MaxProgress = 9,
    Weight = 8,
    Unique = true,
    Pending = true,
    Description = "Wolf pups are caught in a trapper\'s snares, whimpering. The trapper is still there.",
    NightDescription = "A thin whimpering in the brush, and a man whistling.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "Grey pups strain at wire snares staked across the clearing, hind legs rubbed raw. Pelts hang drying on a rack, and a man in a wolfskin mantle is whetting a knife beside them. \"Mind the wire,\" he says. \"Those are spoken for.\"",
        Scene = {
            Set = "SnaredPup"
        },
        Options = { {
                Text = "Free the pups",
                Target = "Pups",
                Beat = "Free",
                Dialogue = "You kneel at the first snare. The whetstone stops. \"That\'s my wire, and that\'s my coin.\" He takes up the line, and the pups\' heads come round to you.",
                Options = { {
                        Text = "Go for the Trapper",
                        Target = "Trapper",
                        Beat = "Leash",
                        Outcome = "Free"
                    } }
            }, {
                Text = "Buy a pelt",
                Target = "Knife",
                Beat = "Knife",
                Dialogue = "He grins and pulls the knife from the stump. \"Pick one. I\'ll take a bit off for the trouble.\" Before you can, a long howl rolls out of the trees. Their mother has found the camp, and the trapper is already running.",
                Options = { {
                        Text = "Defend yourself",
                        Target = "Pups",
                        Beat = "Howl",
                        Outcome = "Pelt"
                    } }
            } }
    },
    Outcomes = {
        Free = {
            MinEnemies = 3,
            SetFlags = { "WolfFriend" },
            Guaranteed = { "Trapper", "Snared Pup" }
        },
        Pelt = {
            MinEnemies = 2,
            SetFlags = { "PupSlain" },
            Items = { {
                    Item = "Hide",
                    Quantity = 2
                }, {
                    Item = "Fang",
                    Quantity = 1
                } },
            WeightBonus = {
                ForestWolfDen = 15
            }
        }
    },
    EnemyData = {
        Free = {
            ["Snared Pup"] = {
                Priority = 4,
                LevelAddition = 0
            }
        },
        Pelt = {
            Wolf = {
                Priority = 4,
                LevelAddition = 1
            }
        },
        Enemies = {
            Wolf = {
                Priority = 4,
                LevelAddition = 0
            }
        }
    },
    Live = {
        Description = "A wolf pup is caught in a hunter\'s snare, whimpering. Its mother can\'t be far.",
        NightDescription = "A thin whimpering in the brush.",
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "A grey pup thrashes in a wire snare, its hind leg bloodied. It goes still when it sees you, too tired to fight.",
            Options = { {
                    Text = "Free the pup",
                    Rolls = { {
                            Weight = 65,
                            Dialogue = "The wire comes loose and the pup limps into the brush. A moment later you hear a low answering howl, and the forest feels a little less hostile.",
                            Options = { {
                                    Text = "Move on",
                                    Outcome = "Freed"
                                } }
                        }, {
                            Weight = 35,
                            Dialogue = "As the wire comes loose, a huge grey shape bursts from the trees. The mother doesn\'t know you were helping.",
                            Options = { {
                                    Text = "Defend yourself",
                                    Outcome = "Mother"
                                } }
                        } }
                }, {
                    Text = "Take the pelt",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "It\'s quick. The pelt is small but fine, and somewhere deeper in the wood, the pack starts howling.",
                    Options = { {
                            Text = "Move on",
                            Outcome = "Pelt"
                        } }
                } }
        },
        Outcomes = {
            Freed = {
                NoCombat = true,
                BoonName = "WildGrace",
                SetFlags = { "WolfFriend" },
                StatBonus = {
                    DodgeChance = 2
                }
            },
            Mother = {
                BoonName = "WildGrace",
                SetFlags = { "WolfFriend" },
                StatBonus = {
                    DodgeChance = 2
                },
                Items = { {
                        Item = "Fang",
                        Quantity = { 1, 2 }
                    } }
            },
            Pelt = {
                NoCombat = true,
                SetFlags = { "PupSlain" },
                Items = { {
                        Item = "Hide",
                        Quantity = 2
                    }, {
                        Item = "Fang",
                        Quantity = 1
                    } },
                WeightBonus = {
                    ForestWolfDen = 15
                }
            }
        },
        EnemyData = {
            Mother = {
                Wolf = {
                    Priority = 4,
                    LevelAddition = 1
                }
            },
            Enemies = {
                Wolf = {
                    Priority = 4,
                    LevelAddition = 0
                }
            }
        }
    },

    Effect = function() -- Line: 142, Name: Effect
    end
}, script.Name);
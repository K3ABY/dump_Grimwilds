-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Bandit Thief"] = {
        Priority = 3,
        LevelAddition = 0
    },
    ["Bandit Duelist"] = {
        Priority = 2,
        LevelAddition = 0
    }
};
local v2 = {
    {
        Text = "Wolves slink out of the trees, drawn by the smell of salt pork.",
        Pool = {
            Wolf = {
                Priority = 3,
                LevelAddition = 0
            },
            ["Carrion Raven"] = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },
    {
        Text = "Goblins in honey-sticky rags, and the bear they\'ve been robbing.",
        Pool = {
            ["Snatch Gob"] = {
                Priority = 2,
                LevelAddition = 0
            },
            Bear = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },
    {
        Text = "Something drags a crate into the ferns. Spiders, and they\'re hungry.",
        Pool = {
            Spider = {
                Priority = 1,
                LevelAddition = 0
            }
        }
    },
    {
        Text = "A hedge-mage the bandits paid off arrives with his ravens.",
        Pool = {
            Wizard = {
                Priority = 1,
                LevelAddition = 0
            },
            ["Carrion Raven"] = {
                Priority = 2,
                LevelAddition = 0
            }
        }
    },
    {
        Text = "Another bandit crew heard the shouting and wants a share.",
        Pool = v1
    }
};
local v3 = {
    ["Bandit Thief"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Bandit Duelist"] = {
        Priority = 2,
        LevelAddition = 0
    },
    Wizard = {
        Priority = 1,
        LevelAddition = 0
    }
};

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "The Tipped Caravan",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    Pending = true,
    MinProgress = 3,
    MaxProgress = 11,
    Weight = 7,
    Unique = true,
    Difficulty = 5,
    Description = "A merchant wagon lies on its side across the road with its wheels in the air. Someone is shouting behind it.",
    NightDescription = "Spilled lanterns on the road, and a wagon on its side.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "A caravan wagon lies on its side across the road, its axle sawn through and its cargo strewn halfway to the creek. The driver sits wedged against the wagon bed with a broken spoke in his fist. \"They\'ll be back,\" he rasps. \"Bandits first, then whatever smells the salt pork. Stand with me and you can take your pick of the cargo.\"",
        Scene = {
            Set = "TippedCaravan"
        },
        Options = { {
                Text = "Help the caravan",
                Target = "Driver",
                Beat = "Help",
                Dialogue = "You put your backs to the wagon. The driver grins through the blood. \"Here they come.\"",
                Options = { {
                        Text = "Hold the line",
                        Target = "Bandit",
                        Outcome = "Defend"
                    } }
            }, {
                Text = "Loot the spilled cargo",
                Target = "Crate",
                Beat = "Loot",
                Rolls = { {
                        Weight = 55,
                        Dialogue = "You fill your packs from the split crate. You\'re halfway to the ferns when a bandit steps out of the trees, looking at what you\'re carrying.",
                        Options = { {
                                Text = "Fight",
                                Target = "Bandit",
                                Beat = "Caught",
                                Outcome = "Loot"
                            } }
                    }, {
                        Weight = 45,
                        Dialogue = "You\'re elbow-deep in a crate when a bandit steps out of the trees and sees you holding his loot.",
                        Options = { {
                                Text = "Fight",
                                Target = "Bandit",
                                Beat = "Caught",
                                Outcome = "Caught"
                            } }
                    } }
            } }
    },
    Outcomes = {
        Defend = {
            LootTable = "CaravanReward",
            CampVendor = "Merchant",
            Waves = {
                RestHeal = 0.1,
                Count = { 3, 5 },
                Extra = { 0, 1 },
                Text = { "The bandits who cut the axle come back for the cargo." },
                Groups = v2,
                Final = {
                    Text = "The bandits come back with everyone they have left.",
                    Extra = 2,
                    Pool = v3
                }
            },
            Solo = {
                Waves = {
                    RestHeal = 0.15,
                    Outnumbered = true,
                    Count = { 3, 4 },
                    Extra = { 0, 0 },
                    Text = { "The bandits who cut the axle come back for the cargo." },
                    Groups = v2,
                    Final = {
                        Text = "The bandits come back with everyone they have left.",
                        Extra = 1,
                        Pool = v3
                    }
                }
            },
            SceneProps = { {
                    Prop = "Tipped Caravan",
                    Position = Vector3.new(3, 0, 34),
                    Yaw = 200
                } },
            WaveBonus = {
                From = 3,
                LootTable = "CaravanBonus",
                Gold = { 20, 30 }
            },
            SetFlags = { "CaravanSaved" }
        },
        Loot = {
            Waves = false,
            LootTable = "CaravanBonus",
            SetFlags = { "RobbedCaravan" },
            SceneProps = { {
                    Prop = "Tipped Caravan",
                    Position = Vector3.new(3, 0, 34),
                    Yaw = 200
                } },
            Items = { {
                    Item = "Gold",
                    Quantity = { 30, 50 }
                } }
        },
        Caught = {
            Waves = false,
            LootTable = "CaravanBonus",
            SetFlags = { "RobbedCaravan" },
            SceneProps = { {
                    Prop = "Tipped Caravan",
                    Position = Vector3.new(3, 0, 34),
                    Yaw = 200
                } },
            Items = { {
                    Item = "Gold",
                    Quantity = { 40, 60 }
                } }
        }
    },
    EnemyData = {
        Defend = v1,
        Loot = v1,
        Caught = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "A caravan wagon lies on its side across the road. The axle has been sawn through, and crates, barrels and sacks are strewn halfway to the creek. The driver sits wedged against the wagon bed with blood in his eyes and a broken spoke in his fist. \"They\'ll be back,\" he rasps. \"Bandits first, then whatever smells the salt pork. Stand with me until it\'s over and you can take your pick of the cargo.\"",
            Options = { {
                    Text = "Help the caravan",
                    Dialogue = "You put your backs to the wagon. The driver grins through the blood. \"Here they come.\"",
                    Options = { {
                            Text = "Hold the line",
                            Outcome = "Defend"
                        } }
                }, {
                    Text = "Loot the spilled cargo",
                    Rolls = { {
                            Weight = 55,
                            Dialogue = "While the driver shouts at the treeline, you fill your packs from a split crate and slip back into the ferns.",
                            Options = { {
                                    Text = "Slip away",
                                    Outcome = "Loot"
                                } }
                        }, {
                            Weight = 45,
                            Dialogue = "You\'re elbow-deep in a crate when a bandit steps out of the trees and sees you holding his loot.",
                            Options = { {
                                    Text = "Fight",
                                    Outcome = "Caught"
                                } }
                        } }
                } }
        },
        Outcomes = {
            Defend = {
                LootTable = "CaravanReward",
                CampVendor = "Merchant",
                Waves = {
                    RestHeal = 0.1,
                    Count = { 3, 5 },
                    Extra = { 0, 1 },
                    Text = { "The bandits who cut the axle come back for the cargo." },
                    Groups = v2,
                    Final = {
                        Text = "The bandits come back with everyone they have left.",
                        Extra = 2,
                        Pool = v3
                    }
                },
                Solo = {
                    Waves = {
                        RestHeal = 0.15,
                        Outnumbered = true,
                        Count = { 3, 4 },
                        Extra = { 0, 0 },
                        Text = { "The bandits who cut the axle come back for the cargo." },
                        Groups = v2,
                        Final = {
                            Text = "The bandits come back with everyone they have left.",
                            Extra = 1,
                            Pool = v3
                        }
                    }
                },
                SceneProps = { {
                        Prop = "Tipped Caravan",
                        Position = Vector3.new(3, 0, 34),
                        Yaw = 200
                    } },
                WaveBonus = {
                    From = 3,
                    LootTable = "CaravanBonus",
                    Gold = { 20, 30 }
                },
                SetFlags = { "CaravanSaved" }
            },
            Loot = {
                NoCombat = true,
                LootTable = "CaravanBonus",
                SetFlags = { "RobbedCaravan" },
                Items = { {
                        Item = "Gold",
                        Quantity = { 30, 50 }
                    } }
            },
            Caught = {
                Waves = false,
                LootTable = "CaravanBonus",
                SetFlags = { "RobbedCaravan" },
                SceneProps = { {
                        Prop = "Tipped Caravan",
                        Position = Vector3.new(3, 0, 34),
                        Yaw = 200
                    } },
                Items = { {
                        Item = "Gold",
                        Quantity = { 40, 60 }
                    } }
            }
        },
        EnemyData = {
            Defend = v1,
            Caught = v1,
            Enemies = v1
        }
    },

    Effect = function() -- Line: 241, Name: Effect
    end
}, script.Name);
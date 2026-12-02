-- Decompiled with Potassium's decompiler.

local v1 = {
    Spider = {
        Priority = 4,
        LevelAddition = 0
    }
};

local function fight(p2) -- Line: 7
    return {
        {
            Text = "Fight",
            Target = "Water",
            Beat = "Ambush",
            Outcome = p2
        }
    };
end;

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest3",
    MapType = "Combat",
    MapName = "Wishing Well",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    MinProgress = 3,
    MaxProgress = 11,
    Weight = 7,
    Unique = true,
    Pending = true,
    MinEnemies = 2,
    Description = "An old stone well in a clearing, its rim worn smooth by generations of hands. Coins glint far below.",
    NightDescription = "A ring of stones in a moonlit clearing.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Dialogue = "Coins glint far down the well. Something pale looks back up at you.",
        Scene = {
            Set = "WishingWell"
        },
        Options = {
            {
                Text = "Toss in a coin",
                Target = "Water",
                Beat = "Toss",
                MarkChoosers = true,
                PartyCost = 12,
                Broke = {
                    Dialogue = "You turn out your pockets: not enough gold between you for a wish. Down in the dark, something starts to climb anyway.",
                    Reward = "Too poor: the toss costs 12 gold between the party",
                    Options = { {
                            Text = "Fight",
                            Target = "Water",
                            Beat = "Ambush",
                            Outcome = "Poor"
                        } }
                },
                Rolls = { {
                        Weight = 55,
                        Dialogue = "A cool mist rises out of the well and your wounds close. The eyes rise with it.",
                        Upfront = "Blessing",
                        Reward = "The party paid 12 gold. Reward: the whole party heals 30%",
                        Options = { {
                                Text = "Fight",
                                Target = "Water",
                                Beat = "Ambush",
                                Outcome = "Blessing"
                            } }
                    }, {
                        Weight = 45,
                        Dialogue = "For a heartbeat luck is on your side. Then the eyes start to climb.",
                        Upfront = "Fortune",
                        Reward = "The party paid 12 gold. Reward: +3% crit and +2% dodge for the rest of the run",
                        Options = { {
                                Text = "Fight",
                                Target = "Water",
                                Beat = "Ambush",
                                Outcome = "Fortune"
                            } }
                    } }
            },
            {
                Text = "Climb down for the coins",
                Target = "Rope",
                Beat = "Climb",
                MarkChoosers = true,
                Dialogue = "Fists full of coins, halfway up the rope, the walls start to move.",
                Upfront = "Climb",
                Reward = "Reward: 45 to 70 gold each. Whoever climbed starts the fight down the well",
                Options = { {
                        Text = "Fight",
                        Target = "Water",
                        Beat = "Ambush",
                        Outcome = "Climb"
                    } }
            },
            {
                Text = "Lower the bucket",
                Target = "Bucket",
                Beat = "Bucket",
                MarkChoosers = true,
                Dialogue = "The bucket comes up heavy with coins and wet silk. Something is on the rope.",
                Upfront = "Bucket",
                Reward = "Reward: 20 to 35 gold each",
                Options = { {
                        Text = "Fight",
                        Target = "Water",
                        Beat = "Ambush",
                        Outcome = "Bucket"
                    } }
            }
        }
    },
    Outcomes = {
        Blessing = {
            HealPercent = 0.3
        },
        Fortune = {
            BoonName = "WellFortune",
            StatBonus = {
                CritChance = 3,
                DodgeChance = 2
            }
        },
        Climb = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 45, 70 }
                } }
        },
        Bucket = {
            Items = { {
                    Item = "Gold",
                    Quantity = { 20, 35 }
                } }
        }
    },
    EnemyData = {
        Guaranteed = { "Well Spider" },
        Blessing = v1,
        Fortune = v1,
        Climb = v1,
        Bucket = v1,
        Poor = v1,
        Enemies = v1
    },
    Live = {
        Category = "Passive",
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "The well is deep. Far below, coins catch the light, and something else too: a faint pale shimmer on the water.",
            Options = {
                {
                    Text = "Toss in a coin",
                    Rolls = { {
                            Weight = 45,
                            Dialogue = "The coin falls a long time. Nothing happens. You feel slightly foolish.",
                            Options = { {
                                    Text = "Move on",
                                    Outcome = "Nothing"
                                } }
                        }, {
                            Weight = 35,
                            Dialogue = "The coin strikes the water and a cool mist rises up out of the well, washing over you. Your wounds close.",
                            Options = { {
                                    Text = "Breathe it in",
                                    Outcome = "Blessing"
                                } }
                        }, {
                            Weight = 20,
                            Dialogue = "The shimmer on the water brightens as your coin sinks, and for a heartbeat you are certain that luck is on your side.",
                            Options = { {
                                    Text = "Move on",
                                    Outcome = "Fortune"
                                } }
                        } }
                },
                {
                    Text = "Climb down for the coins",
                    Rolls = { {
                            Weight = 50,
                            Dialogue = "The rope holds. You come back up soaked to the waist with both fists full of old coins.",
                            Options = { {
                                    Text = "Count them",
                                    Outcome = "Coins"
                                } }
                        }, {
                            Weight = 50,
                            Dialogue = "Halfway down, you notice the walls are moving. The well is full of spiders.",
                            Options = { {
                                    Text = "Fight your way out",
                                    Outcome = "Spiders"
                                } }
                        } }
                }
            }
        },
        Outcomes = {
            Nothing = {
                NoCombat = true,
                GoldCost = 10
            },
            Blessing = {
                NoCombat = true,
                GoldCost = 10,
                HealPercent = 0.5
            },
            Fortune = {
                NoCombat = true,
                GoldCost = 10,
                BoonName = "WellFortune",
                StatBonus = {
                    CritChance = 3,
                    DodgeChance = 2
                }
            },
            Coins = {
                NoCombat = true,
                Items = { {
                        Item = "Gold",
                        Quantity = { 45, 70 }
                    } }
            },
            Spiders = {
                Items = { {
                        Item = "Gold",
                        Quantity = { 45, 70 }
                    } }
            }
        },
        EnemyData = {
            Spiders = {
                Spider = {
                    Priority = 4,
                    LevelAddition = 0
                }
            },
            Enemies = {
                Spider = {
                    Priority = 4,
                    LevelAddition = 0
                }
            }
        }
    },

    Effect = function() -- Line: 149, Name: Effect
    end
}, script.Name);
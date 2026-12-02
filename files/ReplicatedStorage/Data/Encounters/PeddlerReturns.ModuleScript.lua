-- Decompiled with Potassium's decompiler.

local v1 = {
    ["Bandit Thief"] = {
        Priority = 2,
        LevelAddition = 0
    },
    ["Bandit Duelist"] = {
        Priority = 2,
        LevelAddition = 0
    }
};
local v2 = { {
        Name = "Hired Blade",
        Count = 2,
        Label = "BLADE",
        HealthScale = 1.3,
        Actions = { "Strike", "Thrust", "BladeThrow" }
    } };

local function bandits(p3) -- Line: 12
    return {
        {
            Text = "Bandits!",
            Target = "Blades",
            Beat = "Bandits",
            Outcome = p3
        }
    };
end;

return require(game.ReplicatedStorage.Classes.PendingVersion)({
    MapIdentifier = "Forest1",
    MapType = "Combat",
    MapName = "A Familiar Cart",
    MapZone = "Forest",
    Category = "Neutral",
    EncounterType = "Event",
    Unique = true,
    Pending = true,
    FlagDelay = 3,
    ForceWhenReady = true,
    MinEnemies = 3,
    Description = "The peddler you pulled out of the mud is back, waving from his cart. He looks like he has something for you.",
    NightDescription = "A familiar lantern swinging from a cart.",
    MusicDay = "ForestCombatDay",
    MusicNight = "ForestCombatNight",
    RequiresFlags = { "PeddlerFriend" },
    DialogueTree = {
        SceneImage = "rbxassetid://79907816071954",
        Speaker = "Peddler",
        Say = "There they are! My heroes of the mud!",
        Dialogue = "The peddler hops down from his cart. \"I\'ve been saving something for you. And if you\'ve got a moment, I\'ve a bottle that needs sharing.\"",
        Scene = {
            Set = "PeddlerReturns"
        },
        Options = {
            {
                Text = "Accept his gift",
                Target = "Goods",
                Beat = "Gift",
                Rolls = { {
                        Weight = 45,
                        Dialogue = "He presses a folded pattern into your hands. \"A crafter owed me. Now I owe y-\" His blades are already on their feet. The bandits are back.",
                        Upfront = "Pattern",
                        Reward = "Reward: the Bearhide Mantle Pattern",
                        Options = { {
                                Text = "Bandits!",
                                Target = "Blades",
                                Beat = "Bandits",
                                Outcome = "Pattern"
                            } }
                    }, {
                        Weight = 35,
                        Dialogue = "He tips a gemstone into your palm. \"Don\'t sell it to anyone but-\" Branches snap in the trees. The same bandits, back for the cart.",
                        Upfront = "Gem",
                        Reward = "Reward: a gemstone each",
                        Options = { {
                                Text = "Bandits!",
                                Target = "Blades",
                                Beat = "Bandits",
                                Outcome = "Gem"
                            } }
                    }, {
                        Weight = 20,
                        Dialogue = "He hands you a heavy bundle of iron, hide and cloth. Then he freezes. \"Oh, not again.\" The bandits are back.",
                        Upfront = "Bundle",
                        Reward = "Reward: 3 iron, 2 hide and 2 cloth each",
                        Options = { {
                                Text = "Bandits!",
                                Target = "Blades",
                                Beat = "Bandits",
                                Outcome = "Bundle"
                            } }
                    } }
            },
            {
                Text = "Share a drink",
                Target = "Peddler",
                Beat = "Toast",
                Dialogue = "The stuff burns all the way down and leaves you feeling unstoppable. Just in time: the bandits who sank his cart are coming out of the trees.",
                Upfront = "Toast",
                Reward = "Paid 15 gold each. Reward: +10% damage for the next 3 fights, and he sets up shop at your next camp",
                Options = { {
                        Text = "Bandits!",
                        Target = "Blades",
                        Beat = "Bandits",
                        Outcome = "Toast"
                    } }
            }
        }
    },
    Outcomes = {
        Pattern = {
            Allies = v2,
            Items = { {
                    Item = "Bearhide Mantle Pattern",
                    Quantity = 1
                } }
        },
        Gem = {
            LootTable = "OreGems",
            Allies = v2
        },
        Bundle = {
            Allies = v2,
            Items = { {
                    Item = "Iron",
                    Quantity = 3
                }, {
                    Item = "Hide",
                    Quantity = 2
                }, {
                    Item = "Cloth",
                    Quantity = 2
                } }
        },
        Toast = {
            GoldCost = 15,
            CampVendor = "Merchant",
            BoonName = "PeddlersToast",
            Duration = 3,
            Allies = v2,
            StatBonus = {
                PhysDamage = 10,
                MagicDamage = 10
            }
        }
    },
    EnemyData = {
        Pattern = v1,
        Gem = v1,
        Bundle = v1,
        Toast = v1,
        Enemies = v1
    },
    Live = {
        DialogueTree = {
            SceneImage = "rbxassetid://79907816071954",
            Dialogue = "\"There they are! My heroes of the mud!\" The peddler hops down from his cart. \"I\'ve been saving something for you. And if you\'ve got a moment, I\'ve a bottle that needs sharing.\"",
            Options = { {
                    Text = "Accept his gift",
                    Rolls = { {
                            Weight = 45,
                            Dialogue = "He presses a folded pattern into your hands. \"A crafter owed me. Now I owe you.\"",
                            Options = { {
                                    Text = "Thank him",
                                    Outcome = "Pattern"
                                } }
                        }, {
                            Weight = 35,
                            Dialogue = "He opens a little velvet pouch and tips a gemstone into your palm. \"Don\'t sell it to anyone but me.\"",
                            Options = { {
                                    Text = "Thank him",
                                    Outcome = "Gem"
                                } }
                        }, {
                            Weight = 20,
                            Dialogue = "He hands you a heavy bundle: iron, hide, cloth, all good quality. \"Surplus. Take it before I change my mind.\"",
                            Options = { {
                                    Text = "Thank him",
                                    Outcome = "Bundle"
                                } }
                        } }
                }, {
                    Text = "Share a drink",
                    SceneImage = "rbxassetid://79907816071954",
                    Dialogue = "The bottle costs you a few coins for the cups, but the stuff inside burns all the way down and leaves you feeling unstoppable. \"I\'ll see you at the next fire,\" he says.",
                    Options = { {
                            Text = "To the road",
                            Outcome = "Toast"
                        } }
                } }
        },
        Outcomes = {
            Pattern = {
                NoCombat = true,
                Items = { {
                        Item = "Bearhide Mantle Pattern",
                        Quantity = 1
                    } }
            },
            Gem = {
                NoCombat = true,
                LootTable = "OreGems"
            },
            Bundle = {
                NoCombat = true,
                Items = { {
                        Item = "Iron",
                        Quantity = 3
                    }, {
                        Item = "Hide",
                        Quantity = 2
                    }, {
                        Item = "Cloth",
                        Quantity = 2
                    } }
            },
            Toast = {
                NoCombat = true,
                GoldCost = 15,
                CampVendor = "Merchant",
                BoonName = "PeddlersToast",
                Duration = 3,
                StatBonus = {
                    PhysDamage = 10,
                    MagicDamage = 10
                }
            }
        },
        EnemyData = {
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

    Effect = function() -- Line: 183, Name: Effect
    end
}, script.Name);
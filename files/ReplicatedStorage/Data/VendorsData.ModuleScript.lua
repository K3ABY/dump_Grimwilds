-- Decompiled with Potassium's decompiler.

local ItemsData = require(script.Parent.ItemsData);
local u1 = {
    Merchant = {
        DisplayName = "Wandering Trader",
        Description = "A peddler working the forest roads, pack heavy with whatever the Grimwood gives up.",
        VendorClass = "Merchant",
        NPC = "Trader",
        ButtonTitle = "TRADE",
        InteractText = "Trade",
        GearCount = 1,
        TrophyCount = 2,
        Gold = {
            Min = 144,
            Max = 288
        },
        PoolCount = {
            Min = 3,
            Max = 4
        },
        GearPool = {
            {
                ItemId = 250,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 259,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 275,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 32,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 34,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 36,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 2
            },
            {
                ItemId = 63,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 66,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 70,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 79,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 629,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 95,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 103,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 2
            },
            {
                ItemId = 105,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 2
            },
            {
                ItemId = 107,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 2
            },
            {
                ItemId = 109,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 2
            },
            {
                ItemId = 91,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 97,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 119,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 167,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 183,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 143,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            },
            {
                ItemId = 199,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 2
            },
            {
                ItemId = 201,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 2
            },
            {
                ItemId = 203,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 2
            },
            {
                ItemId = 205,
                Quantity = 1,
                BuyPrice = 120,
                Weight = 1
            },
            {
                ItemId = 207,
                Quantity = 1,
                BuyPrice = 120,
                Weight = 1
            }
        },
        Zones = {
            HollowBelow = {
                GearPool = {
                    {
                        ItemId = 523,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 1
                    },
                    {
                        ItemId = 527,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 1
                    },
                    {
                        ItemId = 531,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 1
                    },
                    {
                        ItemId = 535,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 1
                    },
                    {
                        ItemId = 539,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 1
                    },
                    {
                        ItemId = 543,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 1
                    },
                    {
                        ItemId = 547,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 1
                    },
                    {
                        ItemId = 637,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 1
                    },
                    {
                        ItemId = 503,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 2
                    },
                    {
                        ItemId = 505,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 2
                    },
                    {
                        ItemId = 507,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 2
                    },
                    {
                        ItemId = 509,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 2
                    },
                    {
                        ItemId = 511,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 2
                    },
                    {
                        ItemId = 513,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 2
                    },
                    {
                        ItemId = 515,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 2
                    },
                    {
                        ItemId = 519,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 2
                    },
                    {
                        ItemId = 497,
                        Quantity = 1,
                        BuyPrice = 400,
                        Weight = 2
                    }
                },
                Inventory = { {
                        ItemId = 123,
                        MaxQuantity = 6,
                        BuyPrice = 35,
                        Quantity = {
                            Min = 2,
                            Max = 3
                        }
                    }, {
                        ItemId = 125,
                        MaxQuantity = 6,
                        BuyPrice = 30,
                        Quantity = {
                            Min = 2,
                            Max = 3
                        }
                    }, {
                        ItemId = 299,
                        MaxQuantity = 15,
                        BuyPrice = 30,
                        Quantity = {
                            Min = 3,
                            Max = 5
                        }
                    }, {
                        ItemId = 17,
                        MaxQuantity = 20,
                        BuyPrice = 22,
                        Quantity = {
                            Min = 3,
                            Max = 5
                        }
                    }, {
                        ItemId = 49,
                        MaxQuantity = 10,
                        BuyPrice = 35,
                        Weight = 3,
                        Quantity = {
                            Min = 2,
                            Max = 3
                        }
                    }, {
                        ItemId = 432,
                        MaxQuantity = 10,
                        BuyPrice = 40,
                        Weight = 3,
                        Quantity = {
                            Min = 2,
                            Max = 3
                        }
                    }, {
                        ItemId = 302,
                        MaxQuantity = 6,
                        BuyPrice = 60,
                        Weight = 2,
                        Quantity = {
                            Min = 1,
                            Max = 2
                        }
                    }, {
                        ItemId = 303,
                        MaxQuantity = 6,
                        BuyPrice = 60,
                        Weight = 2,
                        Quantity = {
                            Min = 1,
                            Max = 2
                        }
                    }, {
                        ItemId = 16,
                        MaxQuantity = 20,
                        BuyPrice = 6,
                        Weight = 2,
                        Quantity = {
                            Min = 3,
                            Max = 6
                        }
                    }, {
                        ItemId = 2,
                        MaxQuantity = 20,
                        BuyPrice = 12,
                        Weight = 2,
                        Quantity = {
                            Min = 3,
                            Max = 5
                        }
                    }, {
                        ItemId = 5,
                        MaxQuantity = 20,
                        BuyPrice = 14,
                        Weight = 2,
                        Quantity = {
                            Min = 4,
                            Max = 6
                        }
                    } }
            }
        },
        TrophyPools = {
            HollowBelow = { {
                    ItemId = 434,
                    Quantity = 1,
                    BuyPrice = 120,
                    Weight = 2
                }, {
                    ItemId = 435,
                    Quantity = 1,
                    BuyPrice = 120,
                    Weight = 2
                }, {
                    ItemId = 436,
                    Quantity = 1,
                    BuyPrice = 140,
                    Weight = 1
                }, {
                    ItemId = 437,
                    Quantity = 1,
                    BuyPrice = 140,
                    Weight = 1
                }, {
                    ItemId = 301,
                    Quantity = 1,
                    BuyPrice = 90,
                    Weight = 2
                }, {
                    ItemId = 236,
                    Quantity = 1,
                    BuyPrice = 110,
                    Weight = 2
                }, {
                    ItemId = 430,
                    Quantity = 2,
                    BuyPrice = 45,
                    Weight = 2
                }, {
                    ItemId = 431,
                    Quantity = 2,
                    BuyPrice = 45,
                    Weight = 2
                } }
        },
        TrophyPool = { {
                ItemId = 28,
                Quantity = 1,
                BuyPrice = 90,
                Weight = 1
            }, {
                ItemId = 7,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 59,
                Quantity = 1,
                BuyPrice = 90,
                Weight = 1
            }, {
                ItemId = 233,
                Quantity = 2,
                BuyPrice = 35,
                Weight = 1
            }, {
                ItemId = 280,
                Quantity = 2,
                BuyPrice = 40,
                Weight = 1
            }, {
                ItemId = 289,
                Quantity = 1,
                BuyPrice = 90,
                Weight = 1
            }, {
                ItemId = 60,
                Quantity = 1,
                BuyPrice = 90,
                Weight = 1
            }, {
                ItemId = 4,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 19,
                Quantity = 1,
                BuyPrice = 120,
                Weight = 1
            }, {
                ItemId = 58,
                Quantity = 1,
                BuyPrice = 120,
                Weight = 1
            }, {
                ItemId = 21,
                Quantity = 1,
                BuyPrice = 70,
                Weight = 1
            }, {
                ItemId = 22,
                Quantity = 1,
                BuyPrice = 90,
                Weight = 1
            } },
        Inventory = {
            {
                ItemId = 123,
                MaxQuantity = 6,
                BuyPrice = 35,
                SellPrice = 12,
                Quantity = {
                    Min = 2,
                    Max = 3
                }
            },
            {
                ItemId = 125,
                MaxQuantity = 6,
                BuyPrice = 30,
                SellPrice = 10,
                Quantity = {
                    Min = 2,
                    Max = 3
                }
            },
            {
                ItemId = 16,
                MaxQuantity = 20,
                BuyPrice = 6,
                SellPrice = 2,
                Quantity = {
                    Min = 3,
                    Max = 6
                }
            },
            {
                ItemId = 58,
                Quantity = 1,
                BuyPrice = 150,
                SellPrice = 25,
                Weight = 2
            },
            {
                ItemId = 5,
                MaxQuantity = 20,
                BuyPrice = 14,
                SellPrice = 5,
                Quantity = {
                    Min = 4,
                    Max = 6
                }
            },
            {
                ItemId = 2,
                MaxQuantity = 20,
                BuyPrice = 12,
                SellPrice = 5,
                Quantity = {
                    Min = 3,
                    Max = 5
                }
            },
            {
                ItemId = 3,
                MaxQuantity = 30,
                BuyPrice = 8,
                SellPrice = 3,
                Quantity = {
                    Min = 5,
                    Max = 8
                }
            },
            {
                ItemId = 17,
                MaxQuantity = 20,
                BuyPrice = 22,
                SellPrice = 9,
                Quantity = {
                    Min = 3,
                    Max = 5
                }
            },
            {
                ItemId = 39,
                Quantity = 1,
                BuyPrice = 110,
                SellPrice = 40,
                Weight = 3
            },
            {
                ItemId = 42,
                Quantity = 1,
                BuyPrice = 110,
                SellPrice = 40,
                Weight = 3
            },
            {
                ItemId = 15,
                Quantity = 1,
                BuyPrice = 80,
                SellPrice = 30,
                Weight = 2
            },
            {
                ItemId = 18,
                Quantity = 1,
                BuyPrice = 150,
                SellPrice = 25,
                Weight = 2
            },
            {
                ItemId = 20,
                Quantity = 1,
                BuyPrice = 150,
                SellPrice = 25,
                Weight = 2
            },
            {
                ItemId = 7,
                MaxQuantity = 6,
                BuyPrice = 40,
                SellPrice = 15,
                Weight = 3,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            },
            {
                ItemId = 6,
                MaxQuantity = 15,
                BuyPrice = 12,
                SellPrice = 5,
                Weight = 4,
                Quantity = {
                    Min = 3,
                    Max = 6
                }
            },
            {
                ItemId = 8,
                MaxQuantity = 15,
                BuyPrice = 12,
                SellPrice = 5,
                Weight = 3,
                Quantity = {
                    Min = 3,
                    Max = 5
                }
            },
            {
                ItemId = 9,
                MaxQuantity = 10,
                BuyPrice = 25,
                SellPrice = 10,
                Weight = 3,
                Quantity = {
                    Min = 1,
                    Max = 3
                }
            },
            {
                ItemId = 21,
                MaxQuantity = 6,
                BuyPrice = 55,
                SellPrice = 22,
                Weight = 1,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            },
            {
                ItemId = 49,
                MaxQuantity = 8,
                BuyPrice = 35,
                SellPrice = 12,
                Weight = 2,
                Quantity = {
                    Min = 1,
                    Max = 3
                }
            }
        }
    },
    HeartBaker = {
        DisplayName = "Bryony\'s Bakehouse",
        Description = "Warm bread, stew and honeycake, baked over Heartwood coals.",
        VendorClass = "Merchant",
        ButtonTitle = "TRADE",
        PoolCount = 1,
        Gold = {
            Min = 80,
            Max = 140
        },
        Inventory = { {
                ItemId = 401,
                MaxQuantity = 6,
                BuyPrice = 30,
                Quantity = {
                    Min = 2,
                    Max = 3
                }
            }, {
                ItemId = 123,
                MaxQuantity = 4,
                BuyPrice = 35,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 49,
                MaxQuantity = 6,
                BuyPrice = 35,
                Weight = 1,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 432,
                MaxQuantity = 6,
                BuyPrice = 40,
                Weight = 1,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            } }
    },
    HeartPantry = {
        DisplayName = "Fennel\'s Pantry",
        Description = "Dried meat, pickled roots and whatever the hunters bring up the stair.",
        VendorClass = "Merchant",
        ButtonTitle = "TRADE",
        PoolCount = 1,
        Gold = {
            Min = 80,
            Max = 140
        },
        Inventory = { {
                ItemId = 401,
                MaxQuantity = 6,
                BuyPrice = 30,
                Quantity = {
                    Min = 2,
                    Max = 3
                }
            }, {
                ItemId = 125,
                MaxQuantity = 4,
                BuyPrice = 30,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 5,
                MaxQuantity = 20,
                BuyPrice = 14,
                Weight = 1,
                Quantity = {
                    Min = 3,
                    Max = 5
                }
            }, {
                ItemId = 2,
                MaxQuantity = 20,
                BuyPrice = 12,
                Weight = 1,
                Quantity = {
                    Min = 3,
                    Max = 5
                }
            } }
    },
    HeartDraper = {
        DisplayName = "Hazel\'s Drapery",
        Description = "Bolts of leaf-dyed cloth, fey thread and silk from the brood lofts.",
        VendorClass = "Merchant",
        ButtonTitle = "TRADE",
        PoolCount = 1,
        GearCount = 1,
        Gold = {
            Min = 100,
            Max = 180
        },
        GearPool = { {
                ItemId = 119,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 259,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 97,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            } },
        Inventory = { {
                ItemId = 2,
                MaxQuantity = 20,
                BuyPrice = 12,
                Quantity = {
                    Min = 3,
                    Max = 5
                }
            }, {
                ItemId = 4,
                MaxQuantity = 6,
                BuyPrice = 60,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 21,
                MaxQuantity = 6,
                BuyPrice = 55,
                Weight = 1,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 42,
                Quantity = 1,
                BuyPrice = 110,
                Weight = 1
            } }
    },
    HeartWeaver = {
        DisplayName = "Wynn\'s Loom",
        Description = "Rootbound cord, woven mantles and soft boots for the bridges.",
        VendorClass = "Merchant",
        ButtonTitle = "TRADE",
        PoolCount = 1,
        GearCount = 1,
        Gold = {
            Min = 100,
            Max = 180
        },
        GearPool = { {
                ItemId = 34,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 103,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 97,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            } },
        Inventory = { {
                ItemId = 299,
                MaxQuantity = 15,
                BuyPrice = 30,
                Quantity = {
                    Min = 3,
                    Max = 5
                }
            }, {
                ItemId = 4,
                MaxQuantity = 6,
                BuyPrice = 60,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 39,
                Quantity = 1,
                BuyPrice = 110,
                Weight = 1
            }, {
                ItemId = 21,
                MaxQuantity = 6,
                BuyPrice = 55,
                Weight = 1,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            } }
    },
    HeartPotter = {
        DisplayName = "Tamsin\'s Pots",
        Description = "Stoppered tonics and witchroot brews in fired clay.",
        VendorClass = "Merchant",
        ButtonTitle = "TRADE",
        PoolCount = 1,
        Gold = {
            Min = 80,
            Max = 140
        },
        Inventory = { {
                ItemId = 125,
                MaxQuantity = 6,
                BuyPrice = 30,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 297,
                MaxQuantity = 4,
                BuyPrice = 45,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 9,
                MaxQuantity = 10,
                BuyPrice = 25,
                Weight = 1,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 16,
                MaxQuantity = 20,
                BuyPrice = 6,
                Weight = 1,
                Quantity = {
                    Min = 3,
                    Max = 6
                }
            } }
    },
    HeartHerbalist = {
        DisplayName = "Sorrel\'s Herbs",
        Description = "Glowcap, glowsap and healing draughts, picked fresh off the bark.",
        VendorClass = "Merchant",
        ButtonTitle = "TRADE",
        PoolCount = 1,
        Gold = {
            Min = 80,
            Max = 140
        },
        Inventory = { {
                ItemId = 123,
                MaxQuantity = 6,
                BuyPrice = 35,
                Quantity = {
                    Min = 2,
                    Max = 3
                }
            }, {
                ItemId = 49,
                MaxQuantity = 8,
                BuyPrice = 35,
                Quantity = {
                    Min = 2,
                    Max = 3
                }
            }, {
                ItemId = 432,
                MaxQuantity = 10,
                BuyPrice = 40,
                Weight = 1,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 299,
                MaxQuantity = 15,
                BuyPrice = 30,
                Weight = 1,
                Quantity = {
                    Min = 3,
                    Max = 5
                }
            } }
    },
    HeartSmith = {
        DisplayName = "Dunric\'s Forge",
        Description = "Iron hauled up from the root mines and hammered on a Heartwood anvil.",
        VendorClass = "Merchant",
        ButtonTitle = "TRADE",
        PoolCount = 1,
        GearCount = 2,
        Gold = {
            Min = 120,
            Max = 220
        },
        GearPool = { {
                ItemId = 63,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 66,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 70,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 250,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 32,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 199,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 105,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 109,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            } },
        Inventory = { {
                ItemId = 17,
                MaxQuantity = 20,
                BuyPrice = 22,
                Quantity = {
                    Min = 3,
                    Max = 5
                }
            }, {
                ItemId = 16,
                MaxQuantity = 20,
                BuyPrice = 6,
                Quantity = {
                    Min = 3,
                    Max = 6
                }
            }, {
                ItemId = 3,
                MaxQuantity = 30,
                BuyPrice = 8,
                Weight = 1,
                Quantity = {
                    Min = 4,
                    Max = 6
                }
            }, {
                ItemId = 15,
                Quantity = 1,
                BuyPrice = 80,
                Weight = 1
            } }
    },
    HeartTavern = {
        DisplayName = "The Hollow Cup",
        Description = "Stew, strong drink and the odd trinket left behind by travellers.",
        VendorClass = "Merchant",
        ButtonTitle = "TRADE",
        GearCount = 1,
        Gold = {
            Min = 100,
            Max = 180
        },
        GearPool = { {
                ItemId = 207,
                Quantity = 1,
                BuyPrice = 120,
                Weight = 1
            }, {
                ItemId = 201,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 203,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            }, {
                ItemId = 275,
                Quantity = 1,
                BuyPrice = 60,
                Weight = 1
            } },
        Inventory = { {
                ItemId = 401,
                MaxQuantity = 6,
                BuyPrice = 30,
                Quantity = {
                    Min = 2,
                    Max = 3
                }
            }, {
                ItemId = 123,
                MaxQuantity = 4,
                BuyPrice = 35,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            }, {
                ItemId = 125,
                MaxQuantity = 4,
                BuyPrice = 30,
                Quantity = {
                    Min = 1,
                    Max = 2
                }
            } }
    },
    SellValues = { 2, 6, 15, 30, 60 },
    EquipmentSellMultiplier = 1.5,
    UnsellableClasses = { "Gold", "CraftItem", "ProductItem" }
};

function u1.FindEntry(p2, p3) -- Line: 401
    -- upvalues: u1 (copy)
    local v4 = u1[p2];

    for _, v in v4 and v4.Inventory or {} do
        if v.ItemId == p3 then
            return v;
        end;
    end;
end;

function u1.GetSellPrice(p5, p6) -- Line: 410
    -- upvalues: ItemsData (copy), u1 (copy)
    local v7 = ItemsData[p6];

    if not v7 or table.find(u1.UnsellableClasses, v7.Class) then
        return nil;
    end;

    local v8 = u1.FindEntry(p5, p6);

    if v8 and v8.SellPrice then
        return v8.SellPrice;
    end;

    if v7.SellPrice_ then
        return v7.SellPrice_;
    end;

    local v9 = u1.SellValues[v7.Tier or 1] or u1.SellValues[1];

    if v7.IsEquipment then
        v9 = math.round(v9 * u1.EquipmentSellMultiplier) or v9;
    end;

    return v9;
end;

function u1.GetBuyPrice(p10, p11) -- Line: 422
    -- upvalues: ItemsData (copy), u1 (copy)
    local v12 = ItemsData[p11];
    local v13 = u1.FindEntry(p10, p11);

    if v13 and v13.BuyPrice then
        return v13.BuyPrice;
    end;

    if v12 and v12.BuyPrice_ then
        return v12.BuyPrice_;
    end;

    local SellPrice = u1.GetSellPrice(p10, p11);

    return SellPrice and SellPrice * 3 or 0;
end;

return u1;
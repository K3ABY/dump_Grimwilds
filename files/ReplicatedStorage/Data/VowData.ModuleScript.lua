-- Decompiled with Potassium's decompiler.

local ExpansionGate = require(script.Parent.ExpansionGate);
local u1 = {
    XPPerDread = 0.05,
    XPDreadCap = 40,
    GoldPerDread = 0,
    RuneBase = 20,
    RunePerDread = 4,
    RunesPerCamp = 3,
    RunesPerTrophy = 5,
    ExtraSeals = {},
    Groups = { {
            Id = "Wilds",
            Name = "The Wilds",
            Text = "Make every fight harder"
        }, {
            Id = "Road",
            Name = "The Road",
            Text = "Make the journey harder"
        }, {
            Id = "Trophy",
            Name = "Reckonings",
            Text = "Won from optional bosses. They apply in both zones"
        }, {
            Id = "Eclipse",
            Name = "The Eclipse",
            Text = "Change what you fight"
        } },
    Bosses = {
        OldGrizzle = {
            Name = "Old Grizzle",
            Zone = "Forest",
            Order = 1
        },
        AlphasDen = {
            Name = "The Alpha\'s Den",
            Zone = "Forest",
            Order = 2
        },
        MotherSpiderNest = {
            Name = "Mother Spider\'s Nest",
            Zone = "Forest",
            Order = 3
        },
        RaiderStockade = {
            Name = "the Waystation",
            Zone = "Forest",
            Order = 4
        },
        TrollBridge = {
            Name = "the Bridge Troll",
            Zone = "Forest",
            Order = 5,
            Outcomes = {
                Fight = true,
                Caught = true,
                Unseen = true
            }
        },
        MurkwyrmWallow = {
            Name = "Murkwyrm\'s Wallow",
            Zone = "HollowBelow",
            Order = 6
        },
        GloomhangDark = {
            Name = "the Hanging Dark",
            Zone = "HollowBelow",
            Order = 7
        },
        OssarchCourt = {
            Name = "the Ossarch",
            Zone = "HollowBelow",
            Order = 8
        },
        RootwarrenHeart = {
            Name = "the Rootwarren Heart",
            Zone = "HollowBelow",
            Order = 9
        }
    },
    Spoils = { {
            Dread = 3,
            Id = "EliteRolls",
            Text = "Elites roll their loot twice"
        }, {
            Dread = 6,
            Id = "BossRareRoll",
            Text = "Optional bosses give an extra rare roll"
        }, {
            Dread = 10,
            Id = "RichMerchant",
            Text = "The Merchant visits 60% of camps with 2 gear pieces"
        }, {
            Dread = 15,
            Id = "VowkeeperCache",
            Text = "A Vowkeeper\'s cache waits at the last camp"
        }, {
            Dread = 30,
            Id = "EmberReserve",
            Text = "One more boon burn from the first Hollow boss"
        }, {
            Dread = 50,
            Id = "VowkeeperHoard",
            Text = "A Vowkeeper\'s cache at both zones\' last camps"
        } },
    Feats = { {
            Dread = 1,
            Id = "Seal",
            Text = "unlocks the wax seal charm"
        }, {
            Dread = 5,
            Id = "Bronze",
            Text = "unlocks the bronze trim"
        }, {
            Dread = 10,
            Id = "Silver",
            Text = "the silver trim unlock, the title Oathbound and 1 race reroll",
            Title = "Oathbound",
            Rerolls = 1
        }, {
            Dread = 15,
            Id = "Gold",
            Text = "unlocks the gold trim"
        }, {
            Dread = 20,
            Id = "Blight",
            Text = "the blight trim unlock, the title Grimsworn and 1 race reroll",
            Title = "Grimsworn",
            Rerolls = 1
        }, {
            Dread = 25,
            Id = "Molten",
            Text = "unlocks the molten trim and the title The Undying"
        }, {
            Dread = 30,
            Id = "Dreadfire",
            Text = "the dreadfire trim unlock, the title The Abyssal and 1 race reroll",
            Rerolls = 1,
            Backfill = true
        }, {
            Dread = 35,
            Id = "BlackSun",
            Text = "unlocks the black sun trim"
        }, {
            Dread = 40,
            Id = "Eternal",
            Text = "the eternal trim unlock, the title The Eternal and 1 race reroll",
            Rerolls = 1,
            Backfill = true
        } },
    Merge = {
        PursuerGap = "Min",
        PursuerAffix = "Flag",
        HuntsmanBelow = "Flag",
        ChampionEvery = "Replace",
        EnemyHealth = "Multiply",
        EnemyDamage = "Multiply",
        BossHealth = "Multiply",
        BossDamage = "Multiply",
        KindHealth = "MultiplyKeys",
        EnemyInitiative = "Add",
        ExtraEnemies = "Add",
        EliteChanceMultiplier = "Multiply",
        EliteHealth = "Multiply",
        EliteNoBonusGold = "Flag",
        EliteFallRamp = "Replace",
        NightEnemyLevel = "Add",
        NightLevelFrom = "Min",
        XPMult = "Multiply",
        CategoryWeights = "MultiplyPeriods",
        HiddenPaths = "Flag",
        CampHeal = "Multiply",
        PotionPower = "Multiply",
        PotionLimit = "Min",
        HeroMaxHealth = "Multiply",
        EffectLength = "AddKeys",
        Ambush = "Replace",
        PriceMultiplier = "Multiply",
        EnemyLevel = "Add",
        EnemyLevelSteps = "Replace",
        EnemyRamp = "Add",
        PostFightHeal = "Multiply",
        MaterialMult = "Multiply",
        AllOrNothing = "Flag",
        DeepRewardScale = "Multiply",
        HollowLevel = "Add",
        HollowGloom = "Flag",
        HollowBossHealth = "Multiply",
        HollowBossDamage = "Multiply",
        EliteBlock = "Add",
        Reinforce = "Replace",
        GuardianHealth = "Multiply",
        GuardianDamage = "Multiply",
        EliteAffixes = "Max",
        AffixPool = "AddKeys",
        RegularAffixChance = "Max",
        BlackSun = "Max",
        ShadowHeir = "Flag",
        StolenLight = "Flag"
    },
    Vows = {
        {
            Id = "Thornhide",
            Name = "Thornhide",
            Group = "Wilds",
            Image = "rbxassetid://112529188655810",
            Ranks = { {
                    Dread = 1,
                    Text = "Enemies have +10% health",
                    Short = "ENEMY HEALTH +10%",
                    Effects = {
                        EnemyHealth = 1.1
                    }
                }, {
                    Dread = 1,
                    Text = "Enemies have +20% health",
                    Short = "ENEMY HEALTH +20%",
                    Effects = {
                        EnemyHealth = 1.2
                    }
                }, {
                    Dread = 1,
                    Text = "Enemies have +30% health",
                    Short = "ENEMY HEALTH +30%",
                    Effects = {
                        EnemyHealth = 1.3
                    },
                    Unlock = {
                        Clear = 8
                    }
                } }
        },
        {
            Id = "SharpenedFangs",
            Name = "Sharpened Fangs",
            Group = "Wilds",
            Image = "rbxassetid://123786082460606",
            Ranks = { {
                    Dread = 1,
                    Text = "Enemies deal +10% damage",
                    Short = "ENEMY DAMAGE +10%",
                    Effects = {
                        EnemyDamage = 1.1
                    }
                }, {
                    Dread = 1,
                    Text = "Enemies deal +20% damage",
                    Short = "ENEMY DAMAGE +20%",
                    Effects = {
                        EnemyDamage = 1.2
                    }
                }, {
                    Dread = 1,
                    Text = "Enemies deal +30% damage",
                    Short = "ENEMY DAMAGE +30%",
                    Effects = {
                        EnemyDamage = 1.3
                    },
                    Unlock = {
                        Clear = 8
                    }
                } }
        },
        {
            Id = "SwarmingWilds",
            Name = "Swarming Wilds",
            Group = "Wilds",
            Image = "rbxassetid://104664841248592",
            Ranks = { {
                    Dread = 2,
                    Text = "An extra enemy joins after the first one falls. It gives no XP",
                    Short = "+1 ENEMY JOINS MID-FIGHT",
                    Effects = {
                        ExtraEnemies = 1,
                        ReinforceNoXP = true
                    },
                    Unlock = {
                        Clear = 3
                    }
                } }
        },
        {
            Id = "GildedHunt",
            Name = "Gilded Hunt",
            Group = "Wilds",
            Image = "rbxassetid://112359478750394",
            Ranks = { {
                    Dread = 1,
                    Text = "Elites ×2, +50% health, +15% damage, no bonus gold",
                    Short = "ELITES ×2, +50% HEALTH",
                    Effects = {
                        EliteChanceMultiplier = 2,
                        EliteHealth = 1.5,
                        EliteDamage = 1.15,
                        EliteNoBonusGold = true
                    },
                    Unlock = {
                        Clear = 5
                    }
                } }
        },
        {
            Id = "ColdEmbers",
            Name = "Cold Embers",
            Group = "Road",
            Image = "rbxassetid://93809551456793",
            Ranks = { {
                    Dread = 1,
                    Text = "Camps heal 30% less",
                    Short = "CAMP HEALING -30%",
                    Effects = {
                        CampHeal = 0.7
                    }
                }, {
                    Dread = 2,
                    Text = "Camps heal half as much",
                    Short = "CAMP HEALING HALVED",
                    Effects = {
                        CampHeal = 0.5
                    },
                    Unlock = {
                        Clear = 10
                    }
                } }
        },
        {
            Id = "DeeperWoods",
            Name = "Deeper Woods",
            Group = "Road",
            Image = "rbxassetid://131845597787648",
            Ranks = { {
                    Dread = 2,
                    Text = "More fights, 20% less XP from kills",
                    Short = "MORE FIGHTS, -20% XP",
                    Effects = {
                        XPMult = 0.8,
                        CategoryWeights = {
                            Day = {
                                Hostile = 2
                            },
                            Night = {
                                Hostile = 2
                            }
                        }
                    }
                } }
        },
        {
            Id = "GrimwoodFog",
            Name = "Grimwood Fog",
            Group = "Road",
            Image = "rbxassetid://96768070880694",
            Ranks = { {
                    Dread = 1,
                    Text = "One path hidden, night enemies +1 level from night 3",
                    Short = "A PATH HIDDEN, NIGHTS +1 LEVEL",
                    Effects = {
                        HiddenPaths = true,
                        NightEnemyLevel = 1,
                        NightLevelFrom = 5
                    },
                    Unlock = {
                        Clear = 8
                    }
                } }
        },
        {
            Id = "SpoiledSupplies",
            Name = "Spoiled Supplies",
            Group = "Road",
            Image = "rbxassetid://102471932742611",
            Ranks = { {
                    Dread = 1,
                    Text = "Potions work 20% less, carry 2 of each",
                    Short = "WEAKER POTIONS",
                    Effects = {
                        PotionPower = 0.8,
                        PotionLimit = 2
                    },
                    Unlock = {
                        Clear = 10
                    }
                } }
        },
        {
            Id = "WaningLight",
            Name = "Waning Light",
            Group = "Road",
            Image = "rbxassetid://105192345976350",
            Ranks = { {
                    Dread = 2,
                    Text = "Heroes have 6% less max health",
                    Short = "HERO HEALTH -6%",
                    Effects = {
                        HeroMaxHealth = 0.94
                    },
                    Unlock = {
                        Clear = 15
                    }
                } }
        },
        {
            Id = "GrizzledWilds",
            Name = "Grizzled Wilds",
            Group = "Trophy",
            Zone = "Forest",
            Image = "rbxassetid://136355897370371",
            Ranks = { {
                    Dread = 1,
                    Text = "Beasts have +30% health (not bosses)",
                    Short = "BEAST HEALTH +30%",
                    Effects = {
                        KindHealth = {
                            Beast = 1.3
                        }
                    },
                    Unlock = {
                        Boss = "OldGrizzle"
                    }
                } }
        },
        {
            Id = "PriceOnHeads",
            Name = "Price on Your Heads",
            Group = "Trophy",
            Zone = "Forest",
            Image = "rbxassetid://88530027770305",
            Ranks = { {
                    Dread = 2,
                    Text = "Bandits join about 1 in 3 day fights",
                    Short = "BANDIT AMBUSHES",
                    Effects = {
                        Ambush = {
                            Chance = 0.33,
                            Period = "Day",
                            Pool = { "Bandit Thief", "Bandit Duelist" }
                        }
                    },
                    Unlock = {
                        Boss = "RaiderStockade"
                    }
                } }
        },
        {
            Id = "TrollsToll",
            Name = "Troll\'s Toll",
            Group = "Trophy",
            Zone = "Forest",
            Image = "rbxassetid://102785791301998",
            Ranks = { {
                    Dread = 1,
                    Text = "Merchant prices +50%",
                    Short = "PRICES +50%",
                    Effects = {
                        PriceMultiplier = 1.5
                    },
                    Unlock = {
                        Boss = "TrollBridge"
                    }
                } }
        },
        {
            Id = "CrownedInRot",
            Name = "Crowned in Rot",
            Group = "Trophy",
            Zone = "Forest",
            Image = "rbxassetid://126264535839962",
            Ranks = { {
                    Dread = 2,
                    Text = "Bosses have +15% health and +8% damage",
                    Short = "BOSSES +15% HEALTH, +8% DAMAGE",
                    Effects = {
                        BossHealth = 1.15,
                        BossDamage = 1.08
                    },
                    Unlock = {
                        Label = "Beat Old Grizzle, the Raider Stockade and the Bridge Troll",
                        Bosses = { "OldGrizzle", "RaiderStockade", "TrollBridge" }
                    }
                } }
        },
        {
            Id = "MireFed",
            Name = "Mire-Fed",
            Group = "Trophy",
            Zone = "HollowBelow",
            Image = "rbxassetid://117789817227618",
            Ranks = { {
                    Dread = 1,
                    Text = "Soaked and Mired on you last a turn longer",
                    Short = "SOAKED, MIRED LAST LONGER",
                    Effects = {
                        EffectLength = {
                            Soaked = 1,
                            Mired = 1
                        }
                    },
                    Unlock = {
                        Boss = "MurkwyrmWallow"
                    }
                } }
        },
        {
            Id = "CourtSits",
            Name = "The Court Sits",
            Group = "Trophy",
            Zone = "HollowBelow",
            Image = "rbxassetid://100887131746283",
            Ranks = { {
                    Dread = 1,
                    Text = "Elites have +10 block chance",
                    Short = "ELITES +10 BLOCK",
                    Effects = {
                        EliteBlock = 10
                    },
                    Unlock = {
                        Boss = "OssarchCourt"
                    }
                } }
        },
        {
            Id = "ShiftChange",
            Name = "Shift Change",
            Group = "Trophy",
            Zone = "HollowBelow",
            Image = "rbxassetid://77510177548799",
            Ranks = { {
                    Dread = 1,
                    Text = "A Rootbound Delver joins about 1 in 4 fights",
                    Short = "DELVERS JOIN FIGHTS",
                    Effects = {
                        Reinforce = {
                            Chance = 0.25,
                            Pool = { "Rootbound Delver" }
                        }
                    },
                    Unlock = {
                        Boss = "RootwarrenHeart"
                    }
                } }
        },
        {
            Id = "CrownedInGloom",
            Name = "Crowned in Gloom",
            Group = "Trophy",
            Zone = "HollowBelow",
            Image = "rbxassetid://89708612625004",
            Ranks = { {
                    Dread = 2,
                    Text = "Hollow optional bosses have +15% health and +8% damage",
                    Short = "GUARDIANS +15% HEALTH, +8% DAMAGE",
                    Effects = {
                        GuardianHealth = 1.15,
                        GuardianDamage = 1.08
                    },
                    Unlock = {
                        Label = "Beat Murkwyrm, the Ossarch and the Rootwarren Heart",
                        Bosses = { "MurkwyrmWallow", "OssarchCourt", "RootwarrenHeart" }
                    }
                } }
        },
        {
            Id = "ElderWilds",
            Name = "Elder Wilds",
            Group = "Wilds",
            Image = "rbxassetid://75587146017012",
            Ranks = { {
                    Dread = 2,
                    Text = "Enemies are 1 level higher from day 3 (not bosses)",
                    Short = "ENEMIES +1 LEVEL FROM DAY 3",
                    Effects = {
                        EnemyLevelSteps = { {
                                From = 4,
                                Levels = 1
                            } }
                    },
                    Unlock = {
                        Clear = 10
                    }
                }, {
                    Dread = 3,
                    Text = "Enemies +1 level from day 2, +2 from day 4 (not bosses)",
                    Short = "ENEMIES +1 DAY 2, +2 DAY 4",
                    Effects = {
                        EnemyLevelSteps = { {
                                From = 2,
                                Levels = 1
                            }, {
                                From = 6,
                                Levels = 2
                            } }
                    },
                    Unlock = {
                        Clear = 25
                    }
                } }
        },
        {
            Id = "Bloodscent",
            Name = "Bloodscent",
            Group = "Wilds",
            Image = "rbxassetid://84950027051074",
            Ranks = { {
                    Dread = 2,
                    Text = "Enemies hit 1.5% harder each round (max +15%)",
                    Short = "ENEMY DAMAGE +1.5% A ROUND",
                    Effects = {
                        EnemyRamp = 1.5,
                        EnemyRampCap = 15
                    },
                    Unlock = {
                        Clear = 8
                    }
                } }
        },
        {
            Id = "NoRespite",
            Name = "No Respite",
            Group = "Road",
            Image = "rbxassetid://99167070598916",
            Ranks = { {
                    Dread = 1,
                    Text = "Half healing after fights",
                    Short = "HALF HEALING AFTER FIGHTS",
                    Effects = {
                        PostFightHeal = 0.5
                    },
                    Unlock = {
                        Clear = 5
                    }
                } }
        },
        {
            Id = "PickedClean",
            Name = "Picked Clean",
            Group = "Road",
            Image = "rbxassetid://85688165362237",
            Ranks = { {
                    Dread = 1,
                    Text = "Kills drop 40% fewer materials",
                    Short = "40% FEWER MATERIALS",
                    Effects = {
                        MaterialMult = 0.6
                    },
                    Unlock = {
                        Clear = 3
                    }
                } }
        },
        {
            Id = "DeepOath",
            Name = "Deep Oath",
            Group = "Road",
            Zone = "HollowBelow",
            Image = "rbxassetid://76682252308668",
            Ranks = { {
                    Dread = 1,
                    Text = "Nothing is kept at the Descent. Clear the Hollow for +25% Runes",
                    Short = "NOTHING KEPT, +25% RUNES",
                    Effects = {
                        AllOrNothing = true,
                        DeepRewardScale = 1.25
                    },
                    Unlock = {
                        Clear = 8
                    }
                } }
        },
        {
            Id = "DeepPressure",
            Name = "Deep Pressure",
            Group = "Wilds",
            Zone = "HollowBelow",
            Image = "rbxassetid://107472766250708",
            Ranks = { {
                    Dread = 1,
                    Text = "Enemies in the Hollow are 1 level higher (not bosses)",
                    Short = "HOLLOW ENEMIES +1 LEVEL",
                    Effects = {
                        HollowLevel = 1
                    },
                    Unlock = {
                        Clear = 10
                    }
                }, {
                    Dread = 1,
                    Text = "Enemies in the Hollow are 2 levels higher (not bosses)",
                    Short = "HOLLOW ENEMIES +2 LEVELS",
                    Effects = {
                        HollowLevel = 2
                    },
                    Unlock = {
                        Clear = 25
                    }
                } }
        },
        {
            Id = "EndlessGloom",
            Name = "Endless Gloom",
            Group = "Road",
            Zone = "HollowBelow",
            Image = "rbxassetid://110465795950458",
            Ranks = { {
                    Dread = 2,
                    Text = "Every road in the Hollow is Gloom",
                    Short = "THE HOLLOW IS ALWAYS GLOOM",
                    Effects = {
                        HollowGloom = true
                    },
                    Unlock = {
                        Clear = 20
                    }
                } }
        },
        {
            Id = "StirredDepths",
            Name = "Stirred Depths",
            Group = "Wilds",
            Zone = "HollowBelow",
            Image = "rbxassetid://121647328211626",
            Ranks = { {
                    Dread = 2,
                    Text = "Bosses in the Hollow have +35% health and +15% damage",
                    Short = "HOLLOW BOSSES +35% HEALTH, +15% DAMAGE",
                    Effects = {
                        HollowBossHealth = 1.35,
                        HollowBossDamage = 1.15
                    },
                    Unlock = {
                        Clear = 20
                    }
                } }
        },
        {
            Id = "Branded",
            Name = "Branded",
            Group = "Eclipse",
            Image = "rbxassetid://99957521688735",
            Ranks = { {
                    Dread = 2,
                    Text = "Every elite carries a Dread affix",
                    Short = "EVERY ELITE HAS AN AFFIX",
                    Effects = {
                        EliteAffixes = 1
                    },
                    Unlock = {
                        Clear = 25
                    }
                }, {
                    Dread = 2,
                    Text = "Elites carry two Dread affixes",
                    Short = "ELITES HAVE TWO AFFIXES",
                    Effects = {
                        EliteAffixes = 2
                    },
                    Unlock = {
                        Clear = 40
                    }
                } }
        },
        {
            Id = "OldGrudges",
            Name = "Old Grudges",
            Group = "Eclipse",
            Image = "rbxassetid://114679159807715",
            Ranks = { {
                    Dread = 2,
                    Text = "Affixes can roll Tithing, Defiant, Tolling and Adaptive",
                    Short = "TITHING, DEFIANT, TOLLING, ADAPTIVE",
                    Effects = {
                        AffixPool = {
                            Tithing = 1,
                            Defiant = 1,
                            Tolling = 1,
                            Adaptive = 1
                        }
                    },
                    Unlock = {
                        Clear = 30
                    }
                }, {
                    Dread = 1,
                    Text = "Affixes can roll Deathless",
                    Short = "ALL FIVE GRUDGE AFFIXES",
                    Effects = {
                        AffixPool = {
                            Tithing = 1,
                            Defiant = 1,
                            Tolling = 1,
                            Adaptive = 1,
                            Deathless = 1
                        }
                    },
                    Unlock = {
                        Clear = 45
                    }
                } }
        },
        {
            Id = "MarkedPack",
            Name = "Marked Pack",
            Group = "Eclipse",
            Image = "rbxassetid://118333235166025",
            Ranks = { {
                    Dread = 2,
                    Text = "1 in 4 regular enemies roll a Dread affix",
                    Short = "1 IN 4 FOES HAVE AN AFFIX",
                    Effects = {
                        RegularAffixChance = 0.25
                    },
                    Unlock = {
                        Clear = 35
                    }
                }, {
                    Dread = 2,
                    Text = "1 in 2 regular enemies roll a Dread affix",
                    Short = "1 IN 2 FOES HAVE AN AFFIX",
                    Effects = {
                        RegularAffixChance = 0.5
                    },
                    Unlock = {
                        Clear = 50
                    }
                } }
        },
        {
            Id = "HuntGrows",
            Name = "The Hunt Grows",
            Group = "Eclipse",
            Image = "rbxassetid://84877443271471",
            Ranks = { {
                    Dread = 1,
                    Text = "The Pursuer starts 2 roads behind you, not 3",
                    Short = "PURSUER STARTS 2 ROADS BEHIND",
                    Effects = {
                        PursuerGap = 2
                    },
                    Unlock = {
                        Clear = 25
                    }
                }, {
                    Dread = 1,
                    Text = "The Pursuer joins with a Dread affix",
                    Short = "PURSUER JOINS WITH AN AFFIX",
                    Effects = {
                        PursuerGap = 2,
                        PursuerAffix = true
                    },
                    Unlock = {
                        Clear = 45
                    }
                }, {
                    Dread = 2,
                    Text = "The Grim Huntsman follows you into the Hollow",
                    Short = "THE HUNTSMAN FOLLOWS BELOW",
                    Effects = {
                        PursuerGap = 2,
                        PursuerAffix = true,
                        HuntsmanBelow = true
                    },
                    Unlock = {
                        Clear = 55
                    }
                } }
        },
        {
            Id = "ChampionsRoad",
            Name = "Champion\'s Road",
            Group = "Eclipse",
            Image = "rbxassetid://99687934472476",
            Ranks = { {
                    Dread = 2,
                    Text = "Once a zone, a Dread Champion takes an elite\'s place",
                    Short = "A DREAD CHAMPION EACH ZONE",
                    Effects = {
                        ChampionEvery = "Zone"
                    },
                    Unlock = {
                        Clear = 50
                    }
                }, {
                    Dread = 1,
                    Text = "A Dread Champion waits once a day",
                    Short = "A DREAD CHAMPION EACH DAY",
                    Effects = {
                        ChampionEvery = "Day"
                    },
                    Unlock = {
                        Clear = 55
                    }
                } }
        }
    },
    Reprice = {
        ChampionsRoad = { 4, 2 },
        GildedHunt = { 2 },
        HuntGrows = { 2, 2, 3 },
        MarkedPack = { 3, 3 },
        EndlessGloom = { 4 },
        NoRespite = { 2 },
        CrownedInGloom = { 3 }
    },
    Reworks = {
        ColdEmbers = { {
                Text = "At each camp you either rest or use a station, not both",
                Short = "REST OR WORK AT CAMP",
                Effects = {
                    CampChoice = true
                }
            }, {
                Text = "Rest or use a station at camp, and camps heal 30% less",
                Short = "REST OR WORK, CAMP HEALING -30%",
                Effects = {
                    CampChoice = true,
                    CampHeal = 0.7
                }
            } },
        WaningLight = { {
                Text = "Heroes lose 3% max health after each fight, given back at camp",
                Short = "-3% MAX HEALTH EACH FIGHT",
                Effects = {
                    WaningLight = 3
                }
            } },
        SpoiledSupplies = { {
                Text = "Potions take effect at the start of your next turn",
                Short = "POTIONS ACT NEXT TURN",
                Effects = {
                    SpoiledPotions = true
                }
            } },
        NoRespite = { {
                Text = "Healing after a fight is halved unless you won it in 3 rounds or fewer",
                Short = "SLOW WINS HEAL HALF",
                Effects = {
                    PostFightHeal = 0.5,
                    QuickWinRounds = 3
                }
            } },
        PickedClean = { {
                Text = "Enemies that crit steal a consumable. Kill them before the fight ends to get it back",
                Short = "CRITS STEAL CONSUMABLES",
                Effects = {
                    CritSteal = true
                }
            } },
        GildedHunt = { {
                Text = "Elites ×2, +50% health, no bonus gold. Each fallen elite gives the rest +10% damage (up to 30%)",
                Short = "ELITES ×2, FALLEN ELITES ENRAGE THE PACK",
                Effects = {
                    EliteChanceMultiplier = 2,
                    EliteHealth = 1.5,
                    EliteNoBonusGold = true,
                    EliteFallRamp = {
                        Per = 10,
                        Max = 30
                    }
                }
            } },
        GrizzledWilds = { {
                Text = "Beasts below half health deal 25% more damage (not bosses)",
                Short = "WOUNDED BEASTS +25% DAMAGE",
                Effects = {
                    KindFrenzy = {
                        Beast = 1.25
                    }
                }
            } },
        CrownedInRot = { {
                Text = "Grimwood bosses fight one Dread tier higher",
                Short = "GRIMWOOD BOSSES ONE TIER UP",
                Effects = {
                    BossTierUpForest = true
                }
            } },
        CrownedInGloom = { {
                Text = "Hollow bosses fight one Dread tier higher",
                Short = "HOLLOW BOSSES ONE TIER UP",
                Effects = {
                    BossTierUpHollow = true
                }
            } },
        CourtSits = { {
                Text = "Elites Guard the first time each one is hit",
                Short = "ELITES GUARD THE FIRST HIT",
                Effects = {
                    EliteFirstGuard = true
                }
            } }
    },
    Retired = { "DeepPressure" },
    NewVows = {
        {
            Id = "BlackSun",
            Name = "Black Sun",
            Group = "Eclipse",
            Image = "rbxassetid://80394268534223",
            Ranks = { {
                    Dread = 2,
                    Text = "Every night fight brings an Eclipse weather",
                    Short = "NIGHTS BRING ECLIPSE WEATHER",
                    Effects = {
                        BlackSun = 1
                    },
                    Unlock = {
                        Clear = 55
                    }
                }, {
                    Dread = 1,
                    Text = "Day fights bring an Eclipse weather half the time too",
                    Short = "ECLIPSE WEATHER BY DAY TOO",
                    Effects = {
                        BlackSun = 2
                    },
                    Unlock = {
                        Clear = 60
                    }
                } }
        },
        {
            Id = "ShadowHeir",
            Name = "Shadow Heir",
            Group = "Eclipse",
            Image = "rbxassetid://121692966206859",
            Ranks = { {
                    Dread = 3,
                    Text = "When an elite falls, the strongest enemy left takes its Dread affixes",
                    Short = "FALLEN ELITES PASS ON THEIR AFFIXES",
                    Effects = {
                        ShadowHeir = true
                    },
                    Unlock = {
                        Clear = 60
                    }
                } }
        },
        {
            Id = "StolenLight",
            Name = "Stolen Light",
            Group = "Eclipse",
            Image = "rbxassetid://123995580705192",
            Ranks = { {
                    Dread = 2,
                    Text = "An enemy that crits a hero steals one of their buffs",
                    Short = "CRITS STEAL A BUFF",
                    Effects = {
                        StolenLight = true
                    },
                    Unlock = {
                        Clear = 50
                    }
                } }
        }
    },
    ExtraRanks = {
        ElderWilds = { {
                Dread = 2,
                Text = "Enemies +1 level from day 2, +2 from day 4, and the Hollow\'s are 2 more (not bosses)",
                Short = "ENEMIES +1/+2, HOLLOW +2 MORE",
                Effects = {
                    HollowLevel = 2,
                    EnemyLevelSteps = { {
                            From = 2,
                            Levels = 1
                        }, {
                            From = 6,
                            Levels = 2
                        } }
                },
                Unlock = {
                    Clear = 30
                }
            } }
    }
};

if ExpansionGate.On() then
    for _, v in u1.Vows do
        local v2 = u1.Reprice[v.Id];
        local v3;

        if v2 then
            v3 = v;

            for i, v4 in v2 do
                v3.Ranks[i].Dread = v4;
            end;
        else
            v3 = v;
        end;

        local v4 = u1.Reworks[v3.Id];

        if v4 then
            for i, v5 in v4 do
                local v6 = i;

                for i2, v7 in v5 do
                    v3.Ranks[v6][i2] = v7;
                end;
            end;
        end;

        for _, v5 in u1.ExtraRanks[v3.Id] or {} do
            table.insert(v3.Ranks, v5);
        end;
    end;

    for i = #u1.Vows, 1, -1 do
        local v7;

        if table.find(u1.Retired, u1.Vows[i].Id) then
            table.remove(u1.Vows, i);
            v7 = i;
        else
            v7 = i;
        end;
    end;

    for _, v in u1.NewVows do
        table.insert(u1.Vows, v);
    end;
end;

u1.ById = {};
u1.SealTiers = {};

for i, v in u1.Vows do
    v.Order = i;
    u1.ById[v.Id] = v;

    for _, v2 in v.Ranks do
        local v8 = v2.Unlock and v2.Unlock.Clear;

        if v8 and not table.find(u1.SealTiers, v8) then
            table.insert(u1.SealTiers, v8);
        end;
    end;
end;

for _, v in u1.ExtraSeals do
    if not table.find(u1.SealTiers, v) then
        table.insert(u1.SealTiers, v);
    end;
end;

table.sort(u1.SealTiers);
u1.UnknownImage = "rbxassetid://87218071160057";
u1.ZoneNames = {
    HollowBelow = "the Hollow Below"
};
u1.ForestClearBelow = 15;

function u1.ClearPlace(p9) -- Line: 534
    -- upvalues: u1 (copy)
    return (tonumber(p9) or 0) < u1.ForestClearBelow and "the Grimwood" or "the Hollow";
end;

u1.SealImage = "rbxassetid://132864503011794";

function u1.Get(p10) -- Line: 539
    -- upvalues: u1 (copy)
    return u1.ById[p10];
end;

function u1.RankDread(p11, p12) -- Line: 543
    local v13 = 0;

    for i = 1, math.min(p12 or 0, #p11.Ranks) do
        v13 = v13 + p11.Ranks[i].Dread;
        local _ = i;
    end;

    return v13;
end;

function u1.MaxDread() -- Line: 551
    -- upvalues: u1 (copy)
    local v14 = 0;

    for _, v in u1.Vows do
        v14 = v14 + u1.RankDread(v, #v.Ranks);
    end;

    return v14;
end;

u1.Forced = { {
        Id = "ElderWilds",
        Rank = 1,
        From = 30
    } };

function u1.ForcedRanks(p15) -- Line: 563
    -- upvalues: u1 (copy)
    local v16 = {};

    for _, v in u1.Forced do
        local v17 = v;
        local v18 = 0;

        for i, v2 in p15 or {} do
            local v19 = u1.ById[i];

            if v19 and (i ~= v17.Id and type(v2) == "number") then
                v18 = v18 + u1.RankDread(v19, v2);
            end;
        end;

        if v17.From <= v18 then
            v16[v17.Id] = math.max(v16[v17.Id] or 0, v17.Rank);
        end;
    end;

    return v16;
end;

function u1.WithForced(p20) -- Line: 580
    -- upvalues: u1 (copy)
    local v21 = {};

    for i, v in p20 or {} do
        v21[i] = v;
    end;

    for i, v in u1.ForcedRanks(p20) do
        if (tonumber(v21[i]) or 0) < v then
            v21[i] = v;
        end;
    end;

    return v21;
end;

function u1.GetDread(p22) -- Line: 593
    -- upvalues: u1 (copy)
    local v23 = 0;

    for i, v in u1.WithForced(p22) do
        local v24 = u1.ById[i];

        if v24 then
            v23 = v23 + u1.RankDread(v24, v);
        end;
    end;

    return v23;
end;

function u1.Count(p25) -- Line: 604
    -- upvalues: u1 (copy)
    local v26 = 0;

    for i, v in u1.WithForced(p25) do
        if u1.ById[i] and v > 0 then
            v26 = v26 + 1;
        end;
    end;

    return v26;
end;

function u1.BossesBeaten(p27, p28) -- Line: 614
    -- upvalues: u1 (copy)
    local v29 = p27 and (p27.Statistics and p27.Statistics.Bosses) or {};
    local v30 = 0;

    for i, v in u1.Bosses do
        if (not p28 or v.Zone == p28) and (v29[i] or 0) > 0 then
            v30 = v30 + 1;
        end;
    end;

    return v30;
end;

function u1.LockText(p31) -- Line: 625
    -- upvalues: u1 (copy)
    local v32 = p31 or {};

    if v32.Label then
        return v32.Label;
    end;

    if v32.Clear then
        return "Clear " .. u1.ClearPlace(v32.Clear) .. " at Dread " .. v32.Clear;
    end;

    if not v32.Boss then
        return v32.Trophies and "Beat all five forest bosses" or (not v32.Zone and "Clear the Grimwood once" or "Clear " .. (u1.ZoneNames[v32.Zone] or v32.Zone) .. " once");
    end;

    local v33 = u1.Bosses[v32.Boss];

    return v32.Boss == "TrollBridge" and "Fight and beat the Bridge Troll" or "Beat " .. (v33 and v33.Name or v32.Boss);
end;

function u1.Seal(p34, p35) -- Line: 645
    if p34 then
        p34 = p34.Vows;
    end;

    if type(p34) ~= "table" or p35 == nil then
        return 0;
    end;

    local v36 = type(p34.Seals) == "table" and (p34.Seals or {}) or {};
    local v37 = type(p34.Best) == "table" and (p34.Best or {}) or {};

    return v36[p35] or v37[p35] or 0;
end;

function u1.NextSeal(p38) -- Line: 655
    -- upvalues: u1 (copy)
    for _, v in u1.SealTiers do
        if (p38 or 0) < v then
            return v;
        end;
    end;

    return nil;
end;

function u1.SealLadder() -- Line: 664
    -- upvalues: u1 (copy)
    local table_clone_ret = table.clone(u1.SealTiers);
    local success, result = pcall(require, script.Parent:FindFirstChild("SkillNodes"));

    if success and type(result) == "table" then
        for _, v in result.OathSeals or {} do
            if not table.find(table_clone_ret, v) then
                table.insert(table_clone_ret, v);
            end;
        end;
    end;

    table.sort(table_clone_ret);

    return table_clone_ret;
end;

u1.SealsPerClear = 2;

function u1.BreakSeal(p39, p40) -- Line: 680
    -- upvalues: u1 (copy)
    local v41 = p39 or 0;
    local v42 = p40 or 0;

    if v42 <= v41 then
        return v41;
    end;

    local v43 = 0;
    local v44 = nil;

    for _, v in u1.SealLadder() do
        if v41 < v then
            v43 = v43 + 1;

            if u1.SealsPerClear <= v43 then
                v44 = v;
                break;
            end;

            v44 = v;
        end;
    end;

    if v44 and u1.SealsPerClear <= v43 then
        return math.min(v42, v44);
    end;

    return v42;
end;

function u1.IsRankUnlocked(p45, p46, p47, p48) -- Line: 703
    -- upvalues: u1 (copy)
    local v49 = p46.Ranks[p47];

    if not v49 then
        return false, "That rank doesn\'t exist.";
    end;

    if not (p45 and (p45.Vows or {}) or {}).Opened then
        return false, "Clear the Grimwood once to open the Vow board";
    end;

    local Unlock = v49.Unlock;

    if not Unlock then
        return true;
    end;

    if Unlock.Clear and u1.Seal(p45, p48) < Unlock.Clear then
        return false, u1.LockText(Unlock);
    end;

    if Unlock.Boss and ((p45.Statistics and (p45.Statistics.Bosses or {}) or {})[Unlock.Boss] or 0) <= 0 then
        return false, u1.LockText(Unlock);
    end;

    if type(Unlock.Bosses) == "table" then
        local v50 = p45.Statistics and (p45.Statistics.Bosses or {}) or {};

        for _, v in Unlock.Bosses do
            if (v50[v] or 0) <= 0 then
                return false, u1.LockText(Unlock);
            end;
        end;
    end;

    if Unlock.Trophies and u1.BossesBeaten(p45, Unlock.TrophyZone) < Unlock.Trophies then
        return false, u1.LockText(Unlock);
    end;

    if Unlock.Zone then
        local v51 = p45.Statistics and type(p45.Statistics.ZoneClears) == "table" and (p45.Statistics.ZoneClears or {}) or {};

        if (tonumber(v51[Unlock.Zone]) or 0) <= 0 then
            return false, u1.LockText(Unlock);
        end;
    end;

    return true;
end;

function u1.IsUnlocked(p52, p53, p54, p55) -- Line: 745
    -- upvalues: u1 (copy)
    local v56 = u1.ById[p53];

    if not v56 then
        return false, "Unknown vow.";
    end;

    for i = 1, p54 or 1 do
        local v57, v58 = u1.IsRankUnlocked(p52, v56, i, p55);

        if not v57 then
            return false, v58;
        end;

        local _ = i;
    end;

    return true;
end;

function u1.MaxRank(p59, p60, p61) -- Line: 759
    -- upvalues: u1 (copy)
    local v62 = 0;

    for i = 1, #p60.Ranks do
        if not u1.IsRankUnlocked(p59, p60, i, p61) then
            break;
        end;

        v62 = i;
        local v63 = v62;
        local v64 = v62;
        v62 = v63;
        v64 = v63;
    end;

    return v62;
end;

function u1.IsCarried(p65, p66, p67) -- Line: 770
    -- upvalues: u1 (copy)
    local v68 = u1.ForcedRanks(p66);

    for i, v in p66 or {} do
        if type(v) == "number" and ((v68[i] or 0) < v and not u1.IsUnlocked(p65, i, v, p67)) then
            return true;
        end;
    end;

    return false;
end;

function u1.Clean(p69, p70, p71) -- Line: 780
    -- upvalues: u1 (copy)
    local v72 = {};

    if type(p70) ~= "table" then
        return v72;
    end;

    for i, v in p70 do
        local v73;

        if type(i) == "string" then
            v73 = u1.ById[i];
        else
            v73 = false;
        end;

        if v73 and type(v) == "number" then
            local math_floor_ret = math.floor(v);
            local math_clamp_ret = math.clamp(math_floor_ret, 0, #v73.Ranks);

            if p69 then
                math_clamp_ret = math.min(math_clamp_ret, u1.MaxRank(p69, v73, p71));
            end;

            if math_clamp_ret > 0 then
                v72[i] = math_clamp_ret;
            end;
        end;
    end;

    return v72;
end;

u1.DreadTax = {
    HealthScale = 1.1,
    DamageScale = 0.9,
    PerDread = {
        Health = 0.006,
        Damage = 0.005
    },
    Layers = { {
            Dread = 3,
            Health = 0.01,
            Damage = 0.005
        }, {
            Dread = 5,
            Health = 0.015,
            Damage = 0.0075
        }, {
            Dread = 8,
            Health = 0.02,
            Damage = 0.01
        }, {
            Dread = 10,
            Health = 0.03,
            Damage = 0.025
        }, {
            Dread = 15,
            Health = 0.05,
            Damage = 0.048
        }, {
            Dread = 20,
            Health = 0.08,
            Damage = 0.066
        }, {
            Dread = 25,
            Health = 0.1,
            Damage = 0.081
        }, {
            Dread = 30,
            Health = 0.14,
            Damage = 0.107
        } }
};
u1.ExpansionLayers = { {
        Dread = 25,
        Health = 0.048,
        Damage = 0.052
    }, {
        Dread = 30,
        Health = 0.062,
        Damage = 0.063
    }, {
        Dread = 35,
        Health = 0.061,
        Damage = 0.063
    }, {
        Dread = 40,
        Health = 0.065,
        Damage = 0.067
    }, {
        Dread = 45,
        Health = 0.072,
        Damage = 0.075
    }, {
        Dread = 50,
        Health = 0.078,
        Damage = 0.08
    }, {
        Dread = 55,
        Health = 0.083,
        Damage = 0.085
    }, {
        Dread = 60,
        Health = 0.089,
        Damage = 0.091
    } };

if ExpansionGate.On() then
    for _, v in u1.ExpansionLayers do
        table.insert(u1.DreadTax.Layers, v);
    end;
end;

function u1.GetDreadTax(p74) -- Line: 832
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(p74 or 0, 0);
    local DreadTax = u1.DreadTax;
    local v75 = 1 + DreadTax.PerDread.Health * math_max_ret;
    local v76 = 1 + DreadTax.PerDread.Damage * math_max_ret;

    for _, v in DreadTax.Layers do
        if v.Dread <= math_max_ret then
            v75 = v75 + v.Health;
            v76 = v76 + v.Damage;
        end;
    end;

    return 1 + (v75 - 1) * (DreadTax.HealthScale or 1), 1 + (v76 - 1) * (DreadTax.DamageScale or 1);
end;

function u1.BuildModifiers(p77) -- Line: 848
    -- upvalues: u1 (copy)
    local v78 = u1.WithForced(p77);
    local v79 = {};

    for _, v in u1.Vows do
        local v80;

        if v78 then
            v80 = v78[v.Id];
        else
            v80 = v78;
        end;

        if v80 then
            v80 = v.Ranks[v80];
        end;

        if v80 then
            for i, v2 in v80.Effects do
                local v81 = u1.Merge[i] or "Replace";

                if v81 == "Multiply" then
                    v79[i] = (v79[i] or 1) * v2;
                elseif v81 == "Add" then
                    v79[i] = (v79[i] or 0) + v2;
                elseif v81 == "Min" then
                    v79[i] = math.min(v79[i] or (1 / 0), v2);
                elseif v81 == "Max" then
                    v79[i] = math.max(v79[i] or (-1 / 0), v2);
                elseif v81 == "Flag" then
                    v79[i] = v79[i] or v2;
                elseif v81 == "MultiplyKeys" or v81 == "AddKeys" then
                    v79[i] = v79[i] or {};
                    local v82 = i;

                    for i2, v3 in v2 do
                        if v81 == "MultiplyKeys" then
                            v79[v82][i2] = (v79[v82][i2] or 1) * v3;
                        else
                            v79[v82][i2] = (v79[v82][i2] or 0) + v3;
                        end;
                    end;
                elseif v81 == "MultiplyPeriods" then
                    v79[i] = v79[i] or {};
                    local v83 = i;

                    for i2, v3 in v2 do
                        v79[v83][i2] = v79[v83][i2] or {};
                        local v84 = i2;

                        for i3, v4 in v3 do
                            v79[v83][v84][i3] = (v79[v83][v84][i3] or 1) * v4;
                        end;
                    end;
                else
                    v79[i] = v2;
                end;
            end;
        end;
    end;

    local DreadTax, v85 = u1.GetDreadTax(u1.GetDread(v78));

    if DreadTax ~= 1 then
        v79.EnemyHealth = (v79.EnemyHealth or 1) * DreadTax;
    end;

    if v85 ~= 1 then
        v79.EnemyDamage = (v79.EnemyDamage or 1) * v85;
    end;

    return v79;
end;

function u1.GetRewards(p86) -- Line: 900
    -- upvalues: u1 (copy)
    local v87 = p86 or 0;
    local v88 = {};

    for _, v in u1.Spoils do
        if v.Dread <= v87 then
            v88[v.Id] = true;
        end;
    end;

    return {
        Dread = v87,
        XP = 1 + u1.XPPerDread * math.min(v87, u1.XPDreadCap),
        Gold = 1 + u1.GoldPerDread * v87,
        Runes = u1.RuneBase + u1.RunePerDread * v87,
        Spoils = v88
    };
end;

function u1.RoadRunes(p89, p90) -- Line: 917
    -- upvalues: u1 (copy)
    return (p89 or 0) * u1.RunesPerCamp + (p90 or 0) * u1.RunesPerTrophy;
end;

function u1.GetFeat(p91) -- Line: 921
    -- upvalues: u1 (copy)
    local v92 = nil;

    for _, v in u1.Feats do
        if (p91 or 0) >= v.Dread then
            v92 = v;
        end;
    end;

    return v92;
end;

function u1.NextFeat(p93) -- Line: 931
    -- upvalues: u1 (copy)
    for _, v in u1.Feats do
        if (p93 or 0) < v.Dread then
            return v;
        end;
    end;

    return nil;
end;

function u1.Encode(p94) -- Line: 940
    -- upvalues: u1 (copy)
    local v95 = {};

    for _, v in u1.Vows do
        local v96;

        if p94 then
            v96 = p94[v.Id];
        else
            v96 = p94;
        end;

        if v96 and v96 > 0 then
            table.insert(v95, v.Id .. "=" .. v96);
        end;
    end;

    return table.concat(v95, ",");
end;

function u1.Decode(p97) -- Line: 951
    -- upvalues: u1 (copy)
    local v98 = {};

    if type(p97) ~= "string" then
        return v98;
    end;

    if p97:lower() == "all" then
        for _, v in u1.Vows do
            v98[v.Id] = #v.Ranks;
        end;

        return v98;
    end;

    for i in p97:gmatch("[^,]+") do
        local v99, v100 = i:match("^%s*([%w]+)%s*=?%s*(%d*)%s*$");

        if v99 and u1.ById[v99] then
            v98[v99] = tonumber(v100) or 1;
        end;
    end;

    return u1.Clean(nil, v98);
end;

function u1.Describe(p101) -- Line: 971
    -- upvalues: u1 (copy)
    local v102 = u1.WithForced(p101);
    local v103 = {};

    for _, v in u1.Vows do
        local v104;

        if v102 then
            v104 = v102[v.Id];
        else
            v104 = v102;
        end;

        local v105;

        if v104 then
            v105 = v.Ranks[v104];
        else
            v105 = v104;
        end;

        if v105 then
            local v106 = {
                Id = v.Id,
                Name = v.Name .. (#v.Ranks > 1 and (" " .. ({ "I", "II", "III" })[v104] or "") or ""),
                Rank = v104,
                Text = v105.Text,
                Short = v105.Short,
                Image = v.Image,
                Dread = u1.RankDread(v, v104)
            };
            table.insert(v103, v106);
        end;
    end;

    return v103;
end;

return u1;
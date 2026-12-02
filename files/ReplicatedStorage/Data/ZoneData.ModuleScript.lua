-- Decompiled with Potassium's decompiler.

return {
    Forest = {
        ZoneName = "The Grimwood",
        BossEncounter = "HollowMonarch",
        BossProgress = 12,
        NextZone = "HollowBelow",
        DescentEncounter = "HollowDescent",
        ClearRuneScale = 1,
        VictoryTitle = "THE GRIMWOOD IS CLEANSED",
        VictoryLine = "The Heart of the Grimwood is still. The forest breathes again.",
        OmenCount = 1,
        TimeWeights = {
            Day = {
                Hostile = 1,
                Neutral = 1.6,
                Passive = 1.6
            },
            Night = {
                Hostile = 1.6,
                Neutral = 0.7,
                Passive = 0.5
            }
        },
        Omens = {
            BloodMoon = {
                Name = "Blood Moon",
                Description = "The moon rises red, and something walks under it.",
                Boon = "Killing the Moon-marked foe heals the party 15%",
                Bane = "Nights turn hostile more often, and the marked foe hits 25% harder",
                Sigil = 119341228001015,
                Colour = Color3.fromRGB(194, 69, 58),
                CategoryWeights = {
                    Night = {
                        Hostile = 1.5
                    }
                },
                WeatherWeights = {
                    FullMoon = 3
                },
                MoonMark = {
                    Damage = 25,
                    Heal = 0.15
                },
                Touches = {
                    Night = { "Hostile" }
                }
            },
            RestlessWilds = {
                Name = "Restless Wilds",
                Description = "Something has the forest on edge.",
                Boon = "Elites drop double gold",
                Bane = "Elites appear far more often",
                Sigil = 129041715973132,
                EliteChanceMultiplier = 1.6,
                EliteGold = 2,
                Colour = Color3.fromRGB(224, 164, 58)
            },
            TradersFair = {
                Name = "Trader\'s Fair",
                Description = "Traders work every road, and they know you need them.",
                Boon = "A trader at every camp, with an extra piece of gear",
                Bane = "Trader prices +25%",
                Sigil = 83037023406280,
                VendorChance = 1,
                PriceMultiplier = 1.25,
                RareWares = true,
                Colour = Color3.fromRGB(196, 150, 86)
            },
            RotBloom = {
                Name = "Rot Bloom",
                Description = "The rot is spreading, and the hollowed places draw near.",
                Boon = "Hollowed Grove fights show up more and pay double gold",
                Bane = "Rot weather is common, and poisoned foes appear more",
                Sigil = 103489004456589,
                Colour = Color3.fromRGB(150, 196, 84),
                WeatherWeights = {
                    RotBloom = 3
                },
                VariantWeights = {
                    Poison = 2
                },
                EncounterWeights = {
                    HollowedGrove = 12
                },
                EncounterGold = {
                    HollowedGrove = 2
                },
                Touches = {
                    Encounters = { "HollowedGrove" }
                }
            },
            KindredSpirits = {
                Name = "Kindred Spirits",
                Description = "You set out with a strong sense of purpose.",
                Boon = "The party heals 10% after every fight won",
                Bane = "Enemies hit 10% harder",
                Sigil = 80114668110447,
                PostFightHeal = 10,
                EnemyDamagePercent = 10,
                Colour = Color3.fromRGB(142, 196, 220)
            },
            ShroudedSeason = {
                Name = "Shrouded Season",
                Description = "The fog never quite lifts this time of year.",
                Boon = "The party always moves first in Fog",
                Bane = "Fog rolls in on most fights, and foes in Fog dodge more",
                Sigil = 96188455865760,
                WeatherChance = 0.7,
                FogFirst = true,
                FogEnemyDodge = 10,
                Colour = Color3.fromRGB(200, 214, 226),
                WeatherWeights = {
                    Fog = 8
                }
            },
            PackGathers = {
                Name = "The Pack Gathers",
                Description = "Howls carry from every ridge.",
                Boon = "Every pack cleared gives a pelt worth gold",
                Bane = "Wolf packs show up far more, and they howl more",
                Sigil = 86241420612059,
                HowlChance = 0.7,
                Colour = Color3.fromRGB(176, 170, 160),
                EncounterWeights = {
                    AlphasDen = 8,
                    ForestWolfDen = 9,
                    NightHunters = 8,
                    RottingPack = 7
                },
                Pelt = {
                    Share = 0.75
                },
                Touches = {
                    Encounters = { "AlphasDen", "ForestWolfDen", "NightHunters", "RottingPack" }
                }
            },
            HallowedRoad = {
                Name = "Hallowed Road",
                Description = "Old candles still burn along the road.",
                Boon = "Shrines and blessing events show up more, and camps heal 15% more",
                Bane = "Enemies come Warded more often",
                Sigil = 122406318626150,
                CampHealBonus = 0.15,
                Colour = Color3.fromRGB(242, 213, 140),
                EncounterWeights = {
                    WaysideShrine = 9,
                    WardStone = 8,
                    DivineElk = 7,
                    WishingWell = 7
                },
                VariantWeights = {
                    Warded = 2.5
                },
                Touches = {
                    Encounters = { "WaysideShrine", "WardStone", "DivineElk", "WishingWell" }
                }
            }
        },
        CampVendors = {
            Chance = 0.4,
            PityCamps = 2,
            Pool = {
                Merchant = 1
            }
        }
    },
    HollowBelow = {
        ZoneName = "The Hollow Below",
        BossEncounter = "AscendingRoot",
        BossProgress = 12,
        ClearRuneScale = 1.5,
        CampDrafts = true,
        DreadScale = 1.35,
        PartyDreadScale = 1.8,
        VictoryTitle = "THE HOLLOW IS CLEARED",
        VictoryLine = "The great root climbs toward a green-gold light. Whatever waits above, the Hollow Below is behind you.",
        OmenCount = 1,
        LevelSteps = { {
                From = 1,
                Levels = 2
            }, {
                From = 5,
                Levels = 3
            }, {
                From = 9,
                Levels = 4
            } },
        Tide = {
            Day = "GLOW",
            Night = "GLOOM",
            DayStart = "THE GLOW RISES",
            NightStart = "THE GLOOM SETS IN",
            DayColour = Color3.fromRGB(150, 236, 206),
            NightColour = Color3.fromRGB(176, 160, 230)
        },
        TimeWeights = {
            Day = {
                Hostile = 1,
                Neutral = 1.4,
                Passive = 1.4
            },
            Night = {
                Hostile = 1.6,
                Neutral = 0.7,
                Passive = 0.5
            }
        },
        Omens = {
            RootlightWane = {
                Name = "Rootlight Wane",
                Description = "The roots burn low, and the Gloom lingers.",
                Boon = "Gloom fights pay 50% more gold",
                Bane = "The Gloom lasts longer, and its fights are more hostile",
                Sigil = 133682886228592,
                LongNights = true,
                NightGold = 1.5,
                Colour = Color3.fromRGB(150, 236, 206),
                CategoryWeights = {
                    Night = {
                        Hostile = 1.5
                    }
                },
                Touches = {
                    Night = { "Hostile" }
                }
            },
            RestlessDeep = {
                Name = "Restless Deep",
                Description = "Something below has woken.",
                Boon = "Elites can drop a Delver\'s Key that opens a sealed cache",
                Bane = "Elites appear far more often",
                Sigil = 121410838952725,
                EliteChanceMultiplier = 1.6,
                DelverKeyChance = 0.25,
                Colour = Color3.fromRGB(224, 164, 58)
            },
            DelversMarket = {
                Name = "Delvers\' Market",
                Description = "The last delvers still trade in the dark.",
                Boon = "A delver trader at every camp, with an extra piece of gear",
                Bane = "Trader prices +25%",
                Sigil = 87904710310045,
                VendorChance = 1,
                PriceMultiplier = 1.25,
                RareWares = true,
                Colour = Color3.fromRGB(196, 150, 86)
            },
            QuietRoots = {
                Name = "Quiet Roots",
                Description = "Little moves in the Hollow, but what does is hungry.",
                Boon = "More quiet stops: events, delvers and sapwells",
                Bane = "The fights you do take bring one extra foe",
                Sigil = 118031185641229,
                ExtraFoe = 1,
                Colour = Color3.fromRGB(120, 170, 160),
                CategoryWeights = {
                    Day = {
                        Neutral = 1.6,
                        Passive = 1.6
                    },
                    Night = {
                        Neutral = 1.6,
                        Passive = 1.6
                    }
                }
            },
            BlightTide = {
                Name = "Blight Tide",
                Description = "The blight rises through the roots the longer you linger.",
                Boon = "Fights won in four rounds or fewer pay 50% more gold",
                Bane = "Enemies grow 5% stronger every round of a fight",
                Sigil = 137871290244222,
                Colour = Color3.fromRGB(170, 204, 92),
                BlightRamp = {
                    PerRound = 5,
                    FastRounds = 4,
                    GoldShare = 0.5
                }
            },
            FloodedStrata = {
                Name = "Flooded Strata",
                Description = "The black water is high, and it turns up lost delver coin.",
                Boon = "Gold +30%",
                Bane = "Black-water fights show up more, and heroes start them Soaked",
                Sigil = 133204891383007,
                GoldMultiplier = 1.3,
                Colour = Color3.fromRGB(92, 140, 170),
                EncounterWeights = {
                    BlackWater = 8,
                    DrownedChoir = 8,
                    MirethirstShallows = 8,
                    MurkwyrmWallow = 6,
                    RisingWater = 8,
                    TurningTide = 8,
                    SiltBeds = 6
                },
                SoakedIn = { "BlackWater", "DrownedChoir", "MirethirstShallows", "MurkwyrmWallow", "RisingWater", "TurningTide", "SiltBeds" },
                Touches = {
                    Encounters = { "BlackWater", "DrownedChoir", "MirethirstShallows", "MurkwyrmWallow", "RisingWater", "TurningTide", "SiltBeds" }
                }
            },
            MawswornGather = {
                Name = "The Mawsworn Gather",
                Description = "Violet sigils mark the way down.",
                Boon = "Break their rite before it completes and they drop their tithe: 50% more gold",
                Bane = "Mawsworn fights show up far more, and their rite is stronger",
                Sigil = 106026911630207,
                RiteBoost = true,
                RiteTithe = 0.5,
                Colour = Color3.fromRGB(176, 140, 255),
                EncounterWeights = {
                    MawswornKindling = 9,
                    MawswornTithe = 8,
                    MawswornVigil = 9
                },
                Touches = {
                    Encounters = { "MawswornKindling", "MawswornTithe", "MawswornVigil" }
                }
            }
        },
        CampVendors = {
            Chance = 0.4,
            PityCamps = 2,
            Pool = {
                Merchant = 1
            }
        }
    },
    WanderingOmens = {
        RedThirst = {
            Name = "Red Thirst",
            Description = "Every blade feels hungrier on this road.",
            Boon = "The party deals 5% more damage",
            Bane = "The party takes 10% more damage",
            Sigil = 72864771646294,
            PartyDamagePercent = 5,
            PartyTakenPercent = 10,
            Colour = Color3.fromRGB(214, 70, 70)
        },
        HuntersMoon = {
            Name = "Hunter\'s Moon",
            Description = "A pale moon, and every bounty hunter out under it.",
            Boon = "Bounty rewards +25%",
            Bane = "Hostile stops show up more often",
            Sigil = 101741996556044,
            BountyMultiplier = 1.25,
            Colour = Color3.fromRGB(214, 220, 236),
            CategoryWeights = {
                Day = {
                    Hostile = 1.35
                },
                Night = {
                    Hostile = 1.35
                }
            }
        },
        QuietRoad = {
            Name = "A Quiet Road",
            Description = "Clear skies, and nothing much stirring.",
            Boon = "No weather, and fewer elites",
            Bane = "Enemies carry 40% less gold",
            Sigil = 81156985818338,
            NoWeather = true,
            EliteChanceMultiplier = 0.6,
            GoldMultiplier = 0.6,
            Colour = Color3.fromRGB(170, 200, 150)
        }
    }
};
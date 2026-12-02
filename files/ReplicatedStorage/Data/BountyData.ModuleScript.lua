-- Decompiled with Potassium's decompiler.

local u13 = {
    OffersPerVisit = 3,
    ReachAhead = 1,
    AbandonShare = 0.4,
    AbandonMin = 20,
    DifficultyColours = {
        Color3.fromRGB(126, 217, 87),
        Color3.fromRGB(190, 214, 80),
        Color3.fromRGB(250, 204, 21),
        Color3.fromRGB(242, 130, 50),
        Color3.fromRGB(230, 60, 50)
    },
    DifficultyNames = { "Easy", "Fair", "Hard", "Grim", "Deadly" },
    Kinds = {
        Kill = "HUNT",
        Clear = "CLEAR"
    },
    Skew = {
        Kill = 1.5,
        Event = 0.4,
        Clear = 2.5
    },
    Zones = {
        Forest = {
            SilkAndVenom = {
                Title = "Silk and Venom",
                Description = "The camp\'s snares keep coming up wrapped in silk. Thin out the spiders before they nest any closer.",
                Objective = "Slay {Goal} {spider|spiders}",
                Type = "Kill",
                Portrait = "Spider",
                Difficulty = 2,
                Weight = 10,
                Targets = { "Spider", "Mother Spider", "Spiderling" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 90,
                    XP = 60,
                    Items = { {
                            Item = "Venom Gland",
                            Quantity = 1
                        } }
                }
            },
            RoadWardens = {
                Title = "Road Wardens",
                Description = "Bandits have been prying ward-stones out of the roadside shrines. Make them regret it.",
                Objective = "Slay {Goal} {bandit|bandits}",
                Type = "Kill",
                Portrait = "Bandit Duelist",
                Difficulty = 2,
                Weight = 10,
                Targets = { "Bandit Thief", "Bandit Duelist", "Bandit Brute", "Bandit Cutthroat", "Bandit Crossbowman", "Vane the Red" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 110,
                    XP = 60,
                    Items = { {
                            Item = "Iron",
                            Quantity = 2
                        } }
                }
            },
            WolfCull = {
                Title = "Wolf Cull",
                Description = "The packs have grown bold and hungry. The hunters want their numbers brought down.",
                Objective = "Slay {Goal} {wolf|wolves}",
                Type = "Kill",
                Portrait = "Wolf",
                Difficulty = 2,
                Weight = 10,
                Targets = { "Wolf", "Dire Wolf" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 90,
                    XP = 60,
                    Items = { {
                            Item = "Fang",
                            Quantity = 2
                        } }
                }
            },
            Greenskins = {
                Title = "Greenskins",
                Description = "Goblins keep raiding the supply crates. Send them a message they\'ll understand.",
                Objective = "Slay {Goal} {goblin|goblins}",
                Type = "Kill",
                Portrait = "Snatch Gob",
                Difficulty = 2,
                Weight = 9,
                Targets = { "Snatch Gob", "Pot Gob", "Dart Gob", "Brew Gob", "Grub Gob", "Tall Gob" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 90,
                    XP = 60,
                    Items = { {
                            Item = "Scrap",
                            Quantity = 3
                        } }
                }
            },
            BearPelts = {
                Title = "Bear Pelts",
                Description = "A trader two camps over pays well for thick pelts, and asks no questions.",
                Objective = "Slay {Goal} {bear|bears}",
                Type = "Kill",
                Portrait = "Bear",
                Difficulty = 3,
                Weight = 8,
                Targets = { "Bear", "Old Grizzle" },
                Goal = {
                    Base = 1,
                    PerPlayer = 0.5
                },
                Rewards = {
                    Gold = 120,
                    XP = 80,
                    Items = { {
                            Item = "Hide",
                            Quantity = 3
                        } }
                }
            },
            HedgeMage = {
                Title = "The Hedge-Mage",
                Description = "Someone in green robes mutters spells at the trees. Whatever he\'s doing, the rot spreads faster where he\'s been.",
                Objective = "Slay {Goal} {wizard|wizards}",
                Type = "Kill",
                Portrait = "Wizard",
                Difficulty = 3,
                MinProgress = 2,
                Weight = 6,
                Targets = { "Wizard" },
                Goal = {
                    Base = 1,
                    PerPlayer = 0.5
                },
                Rewards = {
                    Gold = 110,
                    XP = 80,
                    Items = { {
                            Item = "Cloth",
                            Quantity = 2
                        } }
                }
            },
            ChiefsHead = {
                Title = "The Red Rags",
                Description = "The Red Rags hold the Waystation on the forest road, and every caravan pays them or burns. Bring down their leader, Vane the Red.",
                Objective = "Take the Waystation",
                Type = "Clear",
                Encounter = "RaiderStockade",
                Portrait = "Vane the Red",
                Difficulty = 4,
                MinProgress = 1,
                Weight = 7,
                Rewards = {
                    Gold = 180,
                    XP = 120,
                    ClassItems = {
                        Berserker = "Headsman\'s Greatsword"
                    },
                    Items = { {
                            Item = "Ward Stone",
                            Quantity = 1
                        } }
                }
            },
            BroodBurning = {
                Title = "Brood Burning",
                Description = "The Mother Spider\'s brood is spreading through the Grimwood. Burn out the nest.",
                Objective = "Destroy the Mother Spider\'s nest",
                Type = "Clear",
                Encounter = "MotherSpiderNest",
                Portrait = "Mother Spider",
                Difficulty = 4,
                MinProgress = 1,
                Weight = 7,
                Rewards = {
                    Gold = 180,
                    XP = 120,
                    ClassItems = {
                        Berserker = "Headsman\'s Greatsword"
                    },
                    Items = { {
                            Item = "Brood Silk",
                            Quantity = 2
                        } }
                }
            },
            TheOldBear = {
                Title = "The Old Bear",
                Description = "Old Grizzle has killed three hunters this season. The last one asked us to finish it.",
                Objective = "Put down Old Grizzle",
                Type = "Clear",
                Encounter = "OldGrizzle",
                Portrait = "Old Grizzle",
                Difficulty = 4,
                MinProgress = 1,
                Weight = 7,
                Rewards = {
                    Gold = 180,
                    XP = 120,
                    ClassItems = {
                        Berserker = "Headsman\'s Greatsword"
                    },
                    Items = { {
                            Item = "Bear Hide",
                            Quantity = 1
                        } }
                }
            },
            CarrionCount = {
                Title = "Carrion Count",
                Description = "The ravens follow every fight and pick the camp\'s dead clean before they\'re buried. Thin the flock.",
                Objective = "Slay {Goal} {raven|ravens}",
                Type = "Kill",
                Portrait = "Carrion Raven",
                Difficulty = 2,
                MinProgress = 1,
                Weight = 9,
                Targets = { "Carrion Raven" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 90,
                    XP = 60,
                    Items = { {
                            Item = "Raven Feather",
                            Quantity = 2
                        } }
                }
            },
            CrackedShells = {
                Title = "Cracked Shells",
                Description = "Something in the shallows drags waders under and doesn\'t let go. The fishers want it cracked open.",
                Objective = "Slay {Goal} {snapper|snappers}",
                Type = "Kill",
                Portrait = "Mossback Snapper",
                Difficulty = 3,
                MinProgress = 1,
                Weight = 8,
                Targets = { "Mossback Snapper" },
                Goal = {
                    Base = 1,
                    PerPlayer = 0.5
                },
                Rewards = {
                    Gold = 120,
                    XP = 80,
                    Items = { {
                            Item = "Amber",
                            Quantity = 1
                        } }
                }
            },
            SporeSeason = {
                Title = "Spore Season",
                Description = "Puffcaps are spreading past the old trail markers. Burst them before the whole road turns to rot.",
                Objective = "Burst {Goal} {puffcap|puffcaps}",
                Type = "Kill",
                Portrait = "Puffcap",
                Difficulty = 2,
                MinProgress = 1,
                Weight = 9,
                Targets = { "Puffcap" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 90,
                    XP = 60,
                    Items = { {
                            Item = "Hollow Splinter",
                            Quantity = 2
                        } }
                }
            },
            KnottedWood = {
                Title = "Knurling Cull",
                Description = "The Knotwood has started walking. Woodcutters won\'t go in until the knurlings are put back in the ground.",
                Objective = "Fell {Goal} {knurling|knurlings}",
                Type = "Kill",
                Portrait = "Knurling",
                Difficulty = 2,
                MinProgress = 2,
                Weight = 8,
                Targets = { "Knurling" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 100,
                    XP = 60,
                    Items = { {
                            Item = "Knotwood",
                            Quantity = 2
                        } }
                }
            },
            PaleAntlers = {
                Title = "Pale Antlers",
                Description = "The hollowed stags walk with nothing behind their eyes. The rangers say they were never meant to get up again.",
                Objective = "Put down {Goal} hollowed {stag|stags}",
                Type = "Kill",
                Portrait = "Hollowed Stag",
                Difficulty = 3,
                MinProgress = 3,
                Weight = 8,
                Targets = { "Hollowed Stag" },
                Goal = {
                    Base = 1,
                    PerPlayer = 0.5
                },
                Rewards = {
                    Gold = 130,
                    XP = 80,
                    Items = { {
                            Item = "Hollow Splinter",
                            Quantity = 3
                        } }
                }
            },
            TheAlpha = {
                Title = "The Alpha",
                Description = "A dire wolf leads the packs now. Kill the alpha and the rest will scatter.",
                Objective = "Bring down the alpha in its den",
                Type = "Clear",
                Encounter = "AlphasDen",
                Portrait = "Dire Wolf",
                Difficulty = 4,
                MinProgress = 3,
                Weight = 7,
                Rewards = {
                    Gold = 180,
                    XP = 120,
                    ClassItems = {
                        Berserker = "Headsman\'s Greatsword"
                    },
                    Items = { {
                            Item = "Alpha Pelt",
                            Quantity = 1
                        } }
                }
            },
            GoldenAntlers = {
                Title = "Golden Antlers",
                Description = "A stag with antlers of gold has been seen in the deep wood. A collector in the capital has already named a price.",
                Objective = "Hunt down the Golden Stag",
                Type = "Clear",
                Encounter = "GoldenStag",
                Portrait = "Golden Stag",
                Difficulty = 3,
                MinProgress = 1,
                Weight = 6,
                Rewards = {
                    Gold = 160,
                    XP = 100,
                    Items = { {
                            Item = "Hide",
                            Quantity = 3
                        } }
                }
            },
            TrollToll = {
                Title = "Troll Toll",
                Description = "The troll under the old bridge charges whatever it likes. Nobody has paid in steel yet.",
                Objective = "Slay the Bridge Troll",
                Type = "Kill",
                Portrait = "Bridge Troll",
                Difficulty = 4,
                MinProgress = 3,
                Weight = 6,
                Targets = { "Bridge Troll" },
                Encounters = { "TrollBridge" },
                Goal = {
                    Base = 1,
                    PerPlayer = 0
                },
                Rewards = {
                    Gold = 180,
                    XP = 120,
                    ClassItems = {
                        Berserker = "Headsman\'s Greatsword"
                    },
                    Items = { {
                            Item = "Troll Tusk",
                            Quantity = 1
                        } }
                }
            },
            WakeTheRootmaw = {
                Title = "Wake the Rootmaw",
                Description = "The miners in the cave hear something huge breathing under the ore. Wake it and kill it before it wakes on its own.",
                Objective = "Slay the Rootmaw",
                Type = "Kill",
                Portrait = "Rootmaw",
                Difficulty = 4,
                MinProgress = 3,
                Weight = 6,
                Targets = { "Rootmaw" },
                Encounters = { "RootmawCave" },
                Goal = {
                    Base = 1,
                    PerPlayer = 0
                },
                Rewards = {
                    Gold = 200,
                    XP = 140,
                    ClassItems = {
                        Berserker = "Headsman\'s Greatsword"
                    },
                    Items = { {
                            Item = "Rootmaw Fang",
                            Quantity = 1
                        } }
                }
            },
            TheHexMaw = {
                Title = "The HexMaw",
                Description = "The coven strings Thralls in a cave beneath the Hedgewood, and something in the well below is eating them. Go down and shut its maw.",
                Objective = "Shut the HexMaw",
                Type = "Kill",
                Portrait = "HexMaw",
                Difficulty = 4,
                MinProgress = 4,
                Weight = 6,
                Targets = { "HexMaw" },
                Encounters = { "Hedgewood" },
                Goal = {
                    Base = 1,
                    PerPlayer = 0
                },
                Rewards = {
                    Gold = 200,
                    XP = 140,
                    ClassItems = {
                        Berserker = "Headsman\'s Greatsword"
                    },
                    Items = { {
                            Item = "Wicker Twine",
                            Quantity = 2
                        } }
                }
            }
        },
        HollowBelow = {
            FalseLights = {
                Title = "False Lights",
                Description = "Lurecrawlers hang their bulbs over the black pools and the lost walk right in. Cut the lights out.",
                Objective = "Slay {Goal} {lurecrawler|lurecrawlers}",
                Type = "Kill",
                Portrait = "Lurecrawler",
                Difficulty = 2,
                Weight = 10,
                Targets = { "Lurecrawler" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 150,
                    XP = 90,
                    Items = { {
                            Item = "Lure Bulb",
                            Quantity = 2
                        } }
                }
            },
            LeechSeason = {
                Title = "Leech Season",
                Description = "Half the camp has come back from the shallows pale and shaking. Burn the leeches out of the water.",
                Objective = "Slay {Goal} {leech|leeches}",
                Type = "Kill",
                Portrait = "Mirethirst Leech",
                Difficulty = 2,
                Weight = 10,
                Targets = { "Mirethirst Leech" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 140,
                    XP = 90,
                    Items = { {
                            Item = "Mirehide",
                            Quantity = 2
                        } }
                }
            },
            Rootbound = {
                Title = "Rootbound",
                Description = "The delvers who went down for ore came back wrapped in roots. Lay them to rest.",
                Objective = "Lay {Goal} {delver|delvers} to rest",
                Type = "Kill",
                Portrait = "Rootbound Delver",
                Difficulty = 2,
                Weight = 10,
                Targets = { "Rootbound Delver" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 150,
                    XP = 90,
                    Items = { {
                            Item = "Rootbound Fibre",
                            Quantity = 2
                        } }
                }
            },
            DrownedVoices = {
                Title = "Drowned Voices",
                Description = "Something sings under the still water, and whoever answers it doesn\'t come back. Silence the wraiths.",
                Objective = "Silence {Goal} {wraith|wraiths}",
                Type = "Kill",
                Portrait = "Stillwater Wraith",
                Difficulty = 3,
                MinProgress = 1,
                Weight = 8,
                Targets = { "Stillwater Wraith" },
                Goal = {
                    Base = 1,
                    PerPlayer = 0.5
                },
                Rewards = {
                    Gold = 170,
                    XP = 110,
                    Items = { {
                            Item = "Stillwater Veil",
                            Quantity = 1
                        } }
                }
            },
            BlightWeeding = {
                Title = "Blight Weeding",
                Description = "Blightroot is creeping up the walls toward the camp. Tear out the tendrils before they reach the fire.",
                Objective = "Tear out {Goal} {tendril|tendrils}",
                Type = "Kill",
                Portrait = "Blightroot Tendril",
                Difficulty = 2,
                Weight = 10,
                Targets = { "Blightroot Tendril" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 140,
                    XP = 90,
                    Items = { {
                            Item = "Blightseed",
                            Quantity = 2
                        } }
                }
            },
            Snuffers = {
                Title = "Snuffers",
                Description = "The lampwhelks crawl up and swallow the camp\'s lanterns whole. Crack their shells before the dark spreads.",
                Objective = "Crack {Goal} {lampwhelk|lampwhelks}",
                Type = "Kill",
                Portrait = "Lampwhelk",
                Difficulty = 3,
                MinProgress = 3,
                Weight = 8,
                Targets = { "Lampwhelk" },
                Goal = {
                    Base = 1,
                    PerPlayer = 0.5
                },
                Rewards = {
                    Gold = 160,
                    XP = 100,
                    Items = { {
                            Item = "Lamp-glass",
                            Quantity = 2
                        } }
                }
            },
            MothDust = {
                Title = "Moth Dust",
                Description = "Wickmoth dust gets in the lungs and the eyes. Clear the swarms off the paths.",
                Objective = "Swat {Goal} {wickmoth|wickmoths}",
                Type = "Kill",
                Portrait = "Wickmoth",
                Difficulty = 2,
                Weight = 9,
                Targets = { "Wickmoth" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 140,
                    XP = 90,
                    Items = { {
                            Item = "Glimmerdust",
                            Quantity = 2
                        } }
                }
            },
            BreakTheMasks = {
                Title = "Break the Masks",
                Description = "Vael\'s Mawsworn have been seen carrying the camp\'s missing down into the deep. Break their masks and their rite.",
                Objective = "Slay {Goal} Mawsworn",
                Type = "Kill",
                Portrait = "Mawsworn Acolyte",
                Difficulty = 3,
                MinProgress = 3,
                Weight = 9,
                Targets = { "Mawsworn Acolyte", "Mawsworn Warden", "Mawsworn Fang", "Mawsworn Coilhook" },
                Goal = {
                    Base = 2,
                    PerPlayer = 1
                },
                Rewards = {
                    Gold = 180,
                    XP = 110,
                    Items = { {
                            Item = "Rite Chalk",
                            Quantity = 2
                        } }
                }
            },
            TheHangingDark = {
                Title = "The Hanging Dark",
                Description = "Something in the roof thorns watches the road and swallows whoever stops. Find it in the dark and cut it down.",
                Objective = "Bring down the Thornseer",
                Type = "Clear",
                Encounter = "GloomhangDark",
                Portrait = "Thornseer",
                Difficulty = 4,
                MinProgress = 4,
                Weight = 7,
                Rewards = {
                    Gold = 260,
                    XP = 170,
                    Items = { {
                            Item = "Gloomhang Hook",
                            Quantity = 1
                        } }
                }
            },
            ThreeHeads = {
                Title = "Three Heads",
                Description = "The wallow keeps swallowing rafts, and the survivors swear it bit them three times at once. Kill the Murkwyrm.",
                Objective = "Slay the Murkwyrm in its wallow",
                Type = "Clear",
                Encounter = "MurkwyrmWallow",
                Portrait = "Murkwyrm",
                Difficulty = 5,
                MinProgress = 4,
                Weight = 6,
                Rewards = {
                    Gold = 280,
                    XP = 180,
                    Items = { {
                            Item = "Murkwyrm Scale",
                            Quantity = 1
                        } }
                }
            },
            TheBoneCourt = {
                Title = "The Bone Court",
                Description = "The Mawsworn bow to something that sits on a throne of bone. End its court.",
                Objective = "Break the Ossarch\'s court",
                Type = "Clear",
                Encounter = "OssarchCourt",
                Portrait = "The Ossarch",
                Difficulty = 4,
                MinProgress = 5,
                Weight = 6,
                Rewards = {
                    Gold = 280,
                    XP = 180,
                    Items = { {
                            Item = "Marrow Plate",
                            Quantity = 1
                        } }
                }
            }
        }
    },

    GetGoal = function(p1, p2) -- Line: 527, Name: GetGoal
        if p1.Type == "Clear" then
            return 1;
        end;

        local v3 = p1.Goal or {
            Base = 1
        };
        local v4 = v3.Base or 1;
        local v5 = (v3.PerPlayer or 0) * (math.clamp(p2 or 1, 1, 4) - 1) + 0.001;

        return v4 + math.floor(v5);
    end,

    FormatObjective = function(p6, u7, p8) -- Line: 533, Name: FormatObjective
        local v11 = (p6.Objective or ""):gsub("{(%a+)|(%a+)}", function(p9, p10) -- Line: 534
            -- upvalues: u7 (copy)
            return u7 == 1 and p9 and p9 or p10;
        end);
        local u12 = tostring(u7);

        if p8 then
            u12 = string.format("<font color=\"rgb(%d,%d,%d)\">%s</font>", math.floor(p8.R * 255), math.floor(p8.G * 255), math.floor(p8.B * 255), u12);
        end;

        return v11:gsub("{Goal}", function() -- Line: 541
            -- upvalues: u12 (ref)
            return u12;
        end);
    end
};

function u13.GetDifficultyColour(p14) -- Line: 546
    -- upvalues: u13 (copy)
    return u13.DifficultyColours[math.clamp(p14 or 1, 1, 5)];
end;

function u13.GetTargetShare(p15, p16) -- Line: 550
    if not (p15 and (p15.Type == "Kill" and (p16 and type(p16.EnemyData) == "table"))) then
        return 0;
    end;

    local EnemyData = p16.EnemyData;
    local v17 = p15.Targets or {};
    local v18 = 0;

    for _, v in ipairs(EnemyData.Guaranteed or {}) do
        if table.find(v17, v) then
            v18 = v18 + 0.5;
        end;
    end;

    local Enemies = EnemyData.Enemies;

    if type(Enemies) == "table" then
        local v19 = 0;
        local v20 = 0;

        for i, v in pairs(Enemies) do
            local v21 = type(v) == "table" and (v.Priority or 1) or 0;
            v19 = v19 + v21;

            if table.find(v17, i) then
                v20 = v20 + v21;
            end;
        end;

        if v19 > 0 then
            v18 = v18 + v20 / v19;
        end;
    end;

    return math.min(v18, 1);
end;

function u13.NamesEncounter(p22, p23) -- Line: 577
    local v24;

    if p22 == nil or type(p22.Encounters) ~= "table" then
        v24 = false;
    else
        v24 = table.find(p22.Encounters, p23) ~= nil;
    end;

    return v24;
end;

function u13.AbandonFee(p25) -- Line: 581
    -- upvalues: u13 (copy)
    local AbandonMin = u13.AbandonMin;
    local v26 = math.floor((p25 and (p25.Rewards and p25.Rewards.Gold) or 0) * u13.AbandonShare / 5 + 0.5) * 5;

    return math.max(AbandonMin, v26);
end;

function u13.GetEncounterSkew(p27, p28, p29) -- Line: 586
    -- upvalues: u13 (copy)
    if not (p27 and p29) then
        return 1;
    end;

    if p27.Type == "Clear" then
        return p27.Encounter == p28 and u13.Skew.Clear or 1;
    end;

    if u13.NamesEncounter(p27, p28) then
        return u13.Skew.Clear;
    end;

    local TargetShare = u13.GetTargetShare(p27, p29);

    return TargetShare <= 0 and 1 or 1 + u13.Skew.Kill * (p29.EncounterType == "Event" and (u13.Skew.Event or 1) or 1) * TargetShare;
end;

function u13.FindsTargets(p30, p31, p32) -- Line: 600
    -- upvalues: u13 (copy)
    if not (p30 and p32) then
        return false;
    end;

    if p30.Type == "Clear" then
        return p30.Encounter == p31;
    end;

    if u13.NamesEncounter(p30, p31) then
        return true;
    end;

    local v33;

    if p32.EncounterType == "Event" then
        v33 = false;
    else
        v33 = u13.GetTargetShare(p30, p32) > 0;
    end;

    return v33;
end;

function u13.FormatRewards(p34) -- Line: 611
    local v35 = p34.Rewards or {};
    local v36 = {};

    if v35.Gold and v35.Gold > 0 then
        table.insert(v36, {
            Kind = "Gold",
            Label = "Gold",
            Amount = v35.Gold
        });
    end;

    if v35.XP and v35.XP > 0 then
        table.insert(v36, {
            Kind = "XP",
            Label = "XP",
            Amount = v35.XP
        });
    end;

    for _, v in ipairs(v35.Items or {}) do
        table.insert(v36, {
            Kind = "Item",
            Amount = v.Quantity or 1,
            Label = v.Item
        });
    end;

    return v36;
end;

return u13;
-- Decompiled with Potassium's decompiler.

local u1 = {
    Stages = {
        {
            Name = "Calm",
            From = 0,
            Colour = Color3.fromRGB(150, 196, 168)
        },
        {
            Name = "Stirring",
            From = 40,
            Colour = Color3.fromRGB(240, 178, 122)
        },
        {
            Name = "Waking",
            From = 75,
            Colour = Color3.fromRGB(232, 96, 82)
        }
    },
    AmbushAt = 100,
    Lantern = 210,
    LanternLow = 45,
    DarkNoise = 2.5,
    PartyNoise = { 1, 0.8, 0.7, 0.62 },
    Strike = {
        Approach = 0.8,
        Window = 0.11,
        Linger = 0.22,
        Gap = 0.3,
        Cooldown = 0.4,
        Impact = 0.26,
        SwingSpeed = 1.7,
        Streak = 2,
        MaxMiners = 2
    },
    Veins = {
        Coal = {
            Name = "Coal Seam",
            Prompt = "Mine the Coal Seam",
            HP = 6,
            Clean = 2,
            Glancing = 1,
            Break = "VeinCoal",
            Noise = 1,
            BreakNoise = 3,
            Colour = Color3.fromRGB(40, 44, 52),
            Glow = Color3.fromRGB(255, 150, 86),
            Material = Enum.Material.Basalt
        },
        Iron = {
            Name = "Iron Vein",
            Prompt = "Mine the Iron Vein",
            HP = 6,
            Clean = 2,
            Glancing = 1,
            Break = "VeinIron",
            Noise = 1,
            BreakNoise = 3,
            Colour = Color3.fromRGB(176, 112, 74),
            Glow = Color3.fromRGB(232, 112, 66),
            Material = Enum.Material.CorrodedMetal
        },
        Deep = {
            Name = "Deep Vein",
            Prompt = "Mine the Deep Vein",
            HP = 8,
            Clean = 2,
            Glancing = 1,
            Break = "VeinDeep",
            Noise = 1.2,
            BreakNoise = 4,
            WakesAt = 2,
            Chunk = {
                Item = "Iron"
            },
            Colour = Color3.fromRGB(78, 124, 150),
            Glow = Color3.fromRGB(64, 170, 230),
            Material = Enum.Material.CrackedLava
        },
        Great = {
            Name = "The Great Vein",
            Prompt = "Mine the Great Vein",
            HP = 40,
            Clean = 2,
            Glancing = 1,
            ChunkOnClean = true,
            Break = "GreatVein",
            Noise = 2,
            BreakNoise = 20,
            Miners = 4,
            Chunk = {
                Table = "GreatVeinChunk"
            },
            Colour = Color3.fromRGB(70, 66, 74),
            Glow = Color3.fromRGB(255, 196, 92),
            Material = Enum.Material.CrackedLava
        },
        Seam = {
            Name = "Gouged Seam",
            Prompt = "Mine the Gouged Seam",
            HP = 8,
            Clean = 2,
            Glancing = 1,
            Break = "RootmawSeam",
            Noise = 1,
            BreakNoise = 3,
            Colour = Color3.fromRGB(96, 76, 60),
            Glow = Color3.fromRGB(255, 160, 84),
            Material = Enum.Material.CrackedLava
        },
        Quartz = {
            Name = "Quartz Vein",
            Prompt = "Mine the Quartz Vein",
            HP = 10,
            Clean = 2,
            Glancing = 1,
            Break = "TitheQuartz",
            Noise = 1.5,
            BreakNoise = 6,
            Chunk = {
                Item = "Quartz"
            },
            Colour = Color3.fromRGB(214, 206, 220),
            Glow = Color3.fromRGB(236, 226, 246),
            Material = Enum.Material.Glass
        },
        Geode = {
            Name = "Geode",
            Prompt = "Crack the Geode",
            HP = 12,
            Clean = 2,
            Glancing = 1,
            Break = "Geode",
            Noise = 2,
            BreakNoise = 8,
            Chunk = {
                Table = "GeodeChunk"
            },
            Colour = Color3.fromRGB(122, 108, 140),
            Glow = Color3.fromRGB(214, 160, 255)
        },
        Wall = {
            Name = "Cracked Wall",
            Prompt = "Break the Cracked Wall",
            HP = 8,
            Clean = 2,
            Glancing = 1,
            Noise = 1.5,
            BreakNoise = 10,
            Opens = true,
            Colour = Color3.fromRGB(110, 104, 96),
            Glow = Color3.fromRGB(255, 220, 170)
        }
    },
    Noise = {
        Clean = 1.5,
        Glancing = 4
    },
    Forage = {
        Glowcap = {
            Prompt = "Pick the Glowcaps",
            Hold = 0.8,
            Loot = "ForageGlowcap",
            Noise = 0.5,
            Glow = 8
        },
        GreatCap = {
            Prompt = "Cut the Great Glowcap",
            Hold = 1.6,
            Loot = "GrottoGreatCap",
            Noise = 16,
            Glow = 25,
            Darkens = true
        },
        DelverTools = {
            Prompt = "Search the Dropped Tools",
            Hold = 1.2,
            Loot = "GrottoTools",
            Noise = 4
        },
        SunkenCart = {
            Prompt = "Search the Cart",
            Hold = 1.4,
            Loot = "GrottoCart",
            Noise = 2
        },
        Puffcap = {
            Prompt = "Pick the Glowcaps",
            Hold = 0.8,
            Noise = 25,
            Spores = true,
            Ambush = "Puffcap"
        },
        Carcass = {
            Prompt = "Skin the Carcass",
            Hold = 1.6,
            Loot = "ForageCarcass",
            Noise = 1
        },
        WebSack = {
            Prompt = "Cut Open the Web Sack",
            Hold = 1,
            Loot = "ForageWebSack",
            Noise = 2,
            BurstChance = 0.3,
            BurstNoise = 18,
            Ambush = "Spiderling"
        },
        Glint = {
            Prompt = "Pick It Up",
            Hold = 0,
            Loot = "ForageGlint",
            Noise = 0,
            Range = 5
        },
        Remains = {
            Prompt = "Search the Remains",
            Hold = 1.2,
            Loot = "ProspectorSatchel",
            Noise = 0,
            MapChance = 0.5,
            Flag = "ProspectorMap"
        },
        Cache = {
            Prompt = "Open the Cache",
            Hold = 1.2,
            Loot = "HiddenCache",
            Noise = 3
        },
        WardStone = {
            Prompt = "Pry Out the Ward Stone",
            Hold = 1.6,
            Loot = "StolenWardStone",
            Noise = 4,
            FinderOnly = true
        },
        WickerBundle = {
            Prompt = "Gather the Wicker",
            Hold = 1,
            Loot = "ForageWicker",
            Noise = 1
        },
        Witchroot = {
            Prompt = "Dig Up the Witchroot",
            Hold = 1.2,
            Loot = "ForageWitchroot",
            Noise = 0.5
        },
        Nightshade = {
            Prompt = "Pick the Nightshade",
            Hold = 0.8,
            Loot = "ForageNightshade",
            Noise = 0.5
        },
        Mandrake = {
            Prompt = "Dig Up the Witchroot",
            Hold = 1.2,
            Loot = "ForageMandrake",
            Noise = 25,
            Result = "Shriek"
        },
        Poppet = {
            Prompt = "Cut Down the Poppet",
            Hold = 1,
            Loot = "ForagePoppet",
            Noise = 2
        },
        Cauldron = {
            Prompt = "Stir the Cauldron",
            Hold = 1.6,
            Loot = "CauldronBrew",
            Noise = 2,
            BurstChance = 0.3,
            BurstNoise = 18
        },
        HexStone = {
            Prompt = "Pry Out the Hex Stone",
            Hold = 1.6,
            Loot = "HexStone",
            Noise = 4,
            FinderOnly = true
        },
        HangmansBough = {
            Prompt = "Cut a Bough from the Hanging Tree",
            Hold = 1.6,
            Loot = "HangmansBough",
            Noise = 4
        },
        StandingBlade = {
            Prompt = "Pull the Blade Free",
            Hold = 1,
            Loot = "ForageBlade",
            Noise = 2
        },
        RelicBlade = {
            Prompt = "Pull the Relic Blade Free",
            Hold = 1.6,
            Loot = "RelicBlade",
            Noise = 6
        },
        BoneDrift = {
            Prompt = "Search the Bones",
            Hold = 1.2,
            Loot = "ForageBones",
            Noise = 4
        },
        FallenShield = {
            Prompt = "Pry Up the Shield",
            Hold = 1.2,
            Loot = "ForageShield",
            Noise = 2
        },
        TornBanner = {
            Prompt = "Cut Down the Banner",
            Hold = 1,
            Loot = "ForageBanner",
            Noise = 1.5
        },
        Reliquary = {
            Prompt = "Open the Reliquary",
            Hold = 1.8,
            Loot = "SaintReliquary",
            Noise = 5,
            FinderOnly = true
        },
        Crate = {
            Prompt = "Pry Open the Crates",
            Hold = 1.2,
            Loot = "FortCrate",
            Noise = 0
        },
        Barrel = {
            Prompt = "Search the Barrels",
            Hold = 1,
            Loot = "FortBarrel",
            Noise = 0
        },
        Cart = {
            Prompt = "Empty the Ore Cart",
            Hold = 1.4,
            Loot = "FortCart",
            Noise = 0
        },
        Sacks = {
            Prompt = "Cut Open the Sacks",
            Hold = 0.9,
            Loot = "FortSacks",
            Noise = 0
        },
        Rack = {
            Prompt = "Raid the Weapon Rack",
            Hold = 1.2,
            Loot = "FortRack",
            Noise = 0
        },
        Pot = {
            Prompt = "Raid the Stewpot",
            Hold = 0.9,
            Loot = "FortPot",
            Noise = 0
        },
        Strongbox = {
            Prompt = "Break the Strongbox",
            Hold = 1.8,
            Loot = "FortStrongbox",
            Noise = 0
        },
        WarChest = {
            Prompt = "Open the War Chest",
            Hold = 1.8,
            Loot = "FortWarChest",
            Noise = 0
        },
        Stormbulb = {
            Prompt = "Pick the Stormbulbs",
            Hold = 0.8,
            Loot = "ForageStormbulb",
            Noise = 1
        },
        Glassreed = {
            Prompt = "Snap Off the Glassreeds",
            Hold = 1,
            Loot = "ForageGlassreed",
            Noise = 2
        },
        Arcbloom = {
            Prompt = "Pick the Arcbloom",
            Hold = 1,
            Loot = "ForageArcbloom",
            Noise = 1.5
        },
        StruckTree = {
            Prompt = "Strip the Struck Tree",
            Hold = 1.4,
            Loot = "StruckTree",
            Noise = 3
        },
        Stormglass = {
            Prompt = "Pry Out the Stormglass",
            Hold = 1.4,
            Loot = "StormglassNode",
            Noise = 4
        },
        StrikeGlass = {
            Prompt = "Grab the Stormglass",
            Hold = 0.6,
            Loot = "StrikeStormglass",
            Noise = 2,
            FinderOnly = true
        }
    },
    Ring = {
        Prompt = "Grip the Ring",
        Release = "Let Go",
        Solo = "Pull the Ring",
        Hold = 1,
        Range = 9,
        Radius = 11
    },
    Sleeper = {
        Prompt = "Wake the Snapper",
        Hold = 1.5,
        Hoard = "SnapperHoard"
    },
    Exit = {
        Prompt = "Leave the Cave",
        Stay = "Stay in the Cave",
        Hold = 0.5,
        Radius = 18
    },
    Meter = "Disturbance",
    Lights = "Lantern",
    Kinds = {
        Hedgewood = {
            Meter = "The Coven\'s Eye",
            Lights = "Wisps",
            Lantern = 210,
            LanternLow = 45,
            Ambience = "HedgewoodAmbience",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Unseen",
                    From = 0,
                    Colour = Color3.fromRGB(150, 196, 140)
                },
                {
                    Name = "Watched",
                    From = 40,
                    Colour = Color3.fromRGB(214, 222, 112)
                },
                {
                    Name = "Roused",
                    From = 75,
                    Colour = Color3.fromRGB(170, 255, 110)
                }
            },
            Exit = {
                Prompt = "Turn Back",
                Stay = "Stay in the Grove",
                Hold = 0.5,
                Radius = 18
            },
            Gate = {
                Prompt = "Pass the Thorn Gate",
                Stay = "Step Back from the Gate",
                Hold = 0.5,
                Radius = 18
            },
            StageBanners = {
                [2] = "The Coven\'s Eye turns your way",
                [3] = "The coven is roused"
            },
            Heralds = {
                Ambush = {
                    Kicker = "THE COVEN COMES FOR YOU",
                    Title = "Thralls Swarm"
                }
            },
            LightText = {
                Low = "The witch-lights are fading",
                Out = "The witch-lights are gone"
            },
            Stealth = {
                Key = {
                    Prompt = "Take the Key",
                    Hold = 0.6
                },
                Piece = {
                    Prompt = "Pick Up",
                    Hold = 0.4
                },
                Deadfall = {
                    Prompt = "Rig the Deadfall",
                    Hold = 2
                },
                IronKey = {
                    Prompt = "Take the Iron Key",
                    Hold = 0.5
                }
            }
        },
        PaleHedge = {
            Meter = "The Pall",
            Lights = "None",
            Lantern = 360,
            LanternLow = 60,
            RegroupRate = 0.2777777777777778,
            Wind = false,
            Dust = false,
            Ambience = false,
            Music = false,
            Stages = {
                {
                    Name = "Clear",
                    From = 0,
                    Colour = Color3.fromRGB(196, 200, 214)
                },
                {
                    Name = "Veiled",
                    From = 40,
                    Colour = Color3.fromRGB(176, 164, 214)
                },
                {
                    Name = "Lost",
                    From = 75,
                    Colour = Color3.fromRGB(150, 128, 206)
                }
            },
            Exit = {
                Prompt = "Turn Back",
                Stay = "Stay in the Maze",
                Hold = 0.6,
                Radius = 16
            },
            Gate = {
                Prompt = "Speak to the Master",
                Stay = "Step Back",
                Hold = 0.8,
                Radius = 12
            },
            StageBanners = {
                [2] = "The mist thickens",
                [3] = "You are lost in the Pall"
            },
            Heralds = {
                Ambush = {
                    Kicker = "THE PALL CLOSES IN",
                    Title = "The Starved"
                }
            },
            Eerie = {
                Every = { 22, 50 },
                Sounds = { {
                        Name = "OwlHoot",
                        Volume = 0.55,
                        Speed = 0.85,
                        Near = 50,
                        Far = 90
                    }, {
                        Name = "CaveCreak",
                        Volume = 0.8,
                        Speed = 0.8,
                        Near = 25,
                        Far = 55
                    }, {
                        Name = "WardenCreak",
                        Volume = 0.7,
                        Speed = 0.7,
                        Near = 25,
                        Far = 55
                    }, {
                        Name = "KnellToll",
                        Volume = 0.35,
                        Speed = 0.6,
                        Near = 120,
                        Far = 180
                    }, {
                        Name = "WitchLightFade",
                        Volume = 0.5,
                        Speed = 0.7,
                        Near = 15,
                        Far = 35
                    } }
            }
        },
        CovensCave = {
            Meter = "The Torch",
            Lights = "None",
            Lantern = 300,
            LanternLow = 60,
            Ambience = "CovenCaveBed",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Bright",
                    From = 0,
                    Colour = Color3.fromRGB(122, 214, 110)
                },
                {
                    Name = "Dimming",
                    From = 50,
                    Colour = Color3.fromRGB(214, 196, 120)
                },
                {
                    Name = "Guttering",
                    From = 80,
                    Colour = Color3.fromRGB(226, 120, 80)
                }
            },
            Exit = {
                Prompt = "Enter the Well",
                Stay = "Step Back",
                Hold = 0.8,
                Radius = 12
            },
            StageBanners = {
                [2] = "The torch is dimming",
                [3] = "The torch is guttering"
            },
            Heralds = {
                Ambush = {
                    Kicker = "THE CAVE COMES FOR YOU",
                    Title = "Thralls Swarm"
                }
            },
            LightText = {
                Low = "One minute of light left",
                Out = "The torch goes out"
            }
        },
        Waystation = {
            Meter = "",
            Lights = "None",
            Lantern = 100000,
            LanternLow = 0,
            Tablet = false,
            Ambience = false,
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "",
                    From = 0,
                    Colour = Color3.fromRGB(236, 72, 54)
                }
            }
        },
        GoblinCharge = {
            Meter = "The Goblins Rally",
            Music = "ForestCombat",
            RegroupRate = 1.6666666666666667,
            Lights = "None",
            Lantern = 100000,
            LanternLow = 0,
            Ambience = false,
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Unseen",
                    From = 0,
                    Colour = Color3.fromRGB(214, 196, 150)
                },
                {
                    Name = "Spotted",
                    From = 40,
                    Colour = Color3.fromRGB(240, 170, 96)
                },
                {
                    Name = "Horns",
                    From = 75,
                    Colour = Color3.fromRGB(232, 96, 72)
                }
            },
            StageBanners = {
                [2] = "Alarm bells. They\'ve seen you",
                [3] = "War horns. Get to the gate"
            },
            Heralds = {
                Ambush = {
                    Kicker = "TOO SLOW",
                    Title = "The Goblin Horde"
                },
                Gate = {
                    Kicker = "THE GATE GIVES WAY",
                    Title = "Take the Fort"
                }
            },
            LightText = {
                Low = "",
                Out = ""
            },
            Charge = {
                StartDelay = 4,
                GateZ = -62,
                GateHalf = 18,
                EndDelay = 2.5,
                LateDamage = 0.3,
                CloseDelay = 1.5,
                LateText = "The horns sound. %s didn\'t make it in time",
                StartText = "Reach the fort gate before the horns. Mind the traps",
                ReachText = "%s made it to the gate",
                FallText = "%s fell on the trail",
                FieldClear = {
                    HalfX = 36,
                    MinZ = -130,
                    MaxZ = -84
                },
                Cutscene = {
                    Open = 1.8,
                    Run = 2.6,
                    Close = 1,
                    Hold = 0.6
                }
            }
        },
        GoblinSack = {
            Meter = "The Goblins Regroup",
            RegroupRate = 0.8333333333333334,
            Lights = "None",
            Lantern = 100000,
            LanternLow = 0,
            Ambience = false,
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Scattered",
                    From = 0,
                    Colour = Color3.fromRGB(214, 196, 150)
                },
                {
                    Name = "Regrouping",
                    From = 55,
                    Colour = Color3.fromRGB(240, 170, 96)
                },
                {
                    Name = "Horns",
                    From = 85,
                    Colour = Color3.fromRGB(232, 96, 72)
                }
            },
            StageBanners = {
                [2] = "Horns in the trees. They\'re regrouping",
                [3] = "War drums. Grab what you can"
            },
            Heralds = {
                Leave = {
                    Kicker = "TIME\'S UP",
                    Title = "The Goblins Regroup"
                }
            },
            LightText = {
                Low = "",
                Out = ""
            },
            Sack = {
                StartText = "The fort is yours. Grab what you can before they regroup",
                GateDelay = 1.5,
                GateSwing = 0.05
            }
        },
        GoblinSiege = {
            Meter = "The Warband",
            Music = "ForestCombat",
            RegroupRate = 1.25,
            Lights = "None",
            Lantern = 100000,
            LanternLow = 0,
            Ambience = false,
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Gathering",
                    From = 0,
                    Colour = Color3.fromRGB(214, 196, 150)
                },
                {
                    Name = "Charging",
                    From = 35,
                    Colour = Color3.fromRGB(240, 170, 96)
                },
                {
                    Name = "All Out",
                    From = 70,
                    Colour = Color3.fromRGB(232, 96, 72)
                }
            },
            StageBanners = {
                [2] = "War drums. They\'re charging",
                [3] = "The whole warband is coming"
            },
            Heralds = {
                Breach = {
                    Kicker = "THE GATE IS OVERRUN",
                    Title = "Hold the Yard"
                },
                Held = {
                    Kicker = "THE WALLS HOLD",
                    Title = "The Warboss Charges"
                }
            },
            LightText = {
                Low = "",
                Out = ""
            },
            Siege = {
                StartDelay = 3,
                DeckY = 20.5,
                StandBack = 3.4,
                CameraSide = 0.15,
                CameraY = 64,
                CameraBack = 3,
                LookSide = 0.1,
                LookZ = -160,
                Radius = 7.5,
                Flight = 0.5,
                Reload = 1.6,
                HalfX = 52,
                MinZ = -300,
                MaxZ = -64,
                GateX = 0.12,
                Wobble = 7,
                GroupMin = 1,
                GroupMax = 4,
                GroupGap = 0.35,
                MaxAlive = 26,
                GapStart = 2.2,
                GapEnd = 0.9,
                StopAt = 0.93,
                SpawnPerHero = 0.45,
                SoloSpawn = 0.85,
                BreachBase = 6,
                BreachPerHero = 3,
                StartText = "To the cannons! Don\'t let %d goblins reach the gate",
                BreachText = "Goblins at the gate: %d/%d",
                LaneX = { -38, -19, 0, 19, 38 },
                LaneZ = { -300, -255, -210, -165, -125, -95, -75, -64 },
                Kinds = { {
                        Name = "Dart Gob",
                        Speed = 15,
                        Health = 1,
                        Weight = 1,
                        Chance = 0.4
                    }, {
                        Name = "Tall Gob",
                        Speed = 12,
                        Health = 1,
                        Weight = 1,
                        Chance = 0.45
                    }, {
                        Name = "Grub Gob",
                        Speed = 8.5,
                        Health = 2,
                        Weight = 2,
                        Chance = 0.15
                    } }
            }
        },
        HeartTree = {
            Meter = "Sable\'s Return",
            RegroupRate = 0.47619047619047616,
            Lights = "None",
            Lantern = 900,
            LanternLow = 0,
            Ambience = "HeartCanopy",
            WakeSound = "CorvinCaw",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Far",
                    From = 0,
                    Colour = Color3.fromRGB(176, 206, 150)
                },
                {
                    Name = "Circling",
                    From = 50,
                    Colour = Color3.fromRGB(232, 196, 118)
                },
                {
                    Name = "Close",
                    From = 80,
                    Colour = Color3.fromRGB(226, 108, 84)
                }
            },
            Exit = {
                Prompt = "Turn Back",
                Stay = "Stay on the Tree",
                Hold = 0.5,
                Radius = 14
            },
            Gate = {
                Prompt = "Call Sable Down",
                Stay = "Step Back",
                Hold = 1,
                Radius = 16
            },
            StageBanners = {
                [2] = "Wings over the canopy",
                [3] = "Sable is coming back"
            },
            Heralds = {
                Ambush = {
                    Kicker = "SABLE RETURNS",
                    Title = "The Crownthief\'s Nest"
                },
                Gate = {
                    Kicker = "CALLED DOWN",
                    Title = "The Crownthief\'s Nest"
                }
            },
            LightText = {
                Low = "",
                Out = ""
            },
            Heart = {
                FallStart = 14,
                FallSpeed = -34,
                FallMin = 20,
                RingDamage = 0.08,
                MaxDamage = 0.25,
                FallNoise = 4,
                RingNoise = 3,
                Getup = 1.1,
                FallText = "%s fell",
                FallAgainText = "%s fell again",
                Rings = { 0, 72, 150, 225, 300, 370 },
                Lift = {
                    CrankHold = 2.2,
                    LeverHold = 0.6,
                    LeverCooldown = 25,
                    Noise = 2,
                    Timeout = 16
                },
                Fling = {
                    Hold = 0.4,
                    Time = 1.45,
                    Miss = 0.3,
                    Noise = 2,
                    Cooldown = 2,
                    MissBy = { 11, 16 }
                },
                Soft = {
                    PerBridge = 2,
                    Chance = 0.6,
                    From = 225,
                    Delay = 0.3,
                    Respawn = 8,
                    Drop = 26
                },
                Skybolt = {
                    Hold = 1,
                    LoadHold = 2,
                    CrankHold = 5,
                    CrankNoise = 8,
                    CarryScale = 0.7
                },
                Larder = {
                    Hold = 3,
                    Noise = 10
                },
                Chimes = {
                    Hold = 1.2,
                    Noise = 9
                },
                Clutch = {
                    Hold = 1,
                    Noise = 4
                },
                Braces = {
                    Hold = 5,
                    Saws = 2,
                    Noise = 5
                },
                Holdouts = {
                    Hold = 3,
                    Noise = 6,
                    Loot = "HiddenCache"
                },
                Gust = {
                    First = 40,
                    Warn = 3,
                    Last = 1.6,
                    Push = 54,
                    Lift = 16,
                    Ragdoll = 1.4,
                    ShelterRange = 80,
                    RailGrip = 3.5,
                    WarnText = "Leaves stream across %s. Get behind the trunk or hold a rail!",
                    Leaves = "rbxassetid://81555552820534",
                    Every = { { 55, 70 }, { 40, 50 }, { 28, 36 } },
                    Rings = { {
                            Name = "the Hall ring",
                            Low = 128,
                            High = 205
                        }, {
                            Name = "the Upper Town",
                            Low = 205,
                            High = 280
                        }, {
                            Name = "the Rot Boughs",
                            Low = 280,
                            High = 352
                        } }
                },
                Brood = {
                    Scale = 0.55,
                    Range = 30,
                    Below = 34,
                    Above = 8,
                    First = 8,
                    Cooldown = 16,
                    PlayerGrace = 7,
                    Windup = 0.7,
                    Dive = 0.9,
                    Past = 0.7,
                    Back = 1.8,
                    HitRadius = 5.5,
                    Push = 38,
                    Lift = 14,
                    Ragdoll = 1.2,
                    IdleClip = "rbxassetid://128164026352214",
                    FlyClip = "rbxassetid://115492905508298"
                }
            }
        },
        TitheHold = {
            Meter = "The Rite",
            Lights = "None",
            Lantern = 600,
            LanternLow = 60,
            Ambience = "CaveAmbience",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Chanting",
                    From = 0,
                    Colour = Color3.fromRGB(176, 140, 255)
                },
                {
                    Name = "Swelling",
                    From = 50,
                    Colour = Color3.fromRGB(206, 132, 255)
                },
                {
                    Name = "Near",
                    From = 80,
                    Colour = Color3.fromRGB(255, 120, 196)
                }
            },
            Exit = {
                Prompt = "Slip Out",
                Stay = "Stay in the Hold",
                Hold = 0.6,
                Radius = 14
            },
            Gate = {
                Prompt = "Climb to the Altar",
                Stay = "Step Back",
                Hold = 0.8,
                Radius = 12
            },
            StageBanners = {
                [2] = "The chant swells",
                [3] = "The Rite is nearly done"
            },
            Heralds = {
                Ambush = {
                    Kicker = "THE HOLD COMES FOR YOU",
                    Title = "The Tithe-Keeper"
                }
            },
            LightText = {
                Low = "The Rite is nearly done",
                Out = "The Rite is done"
            },
            PartyNoise = { 1, 0.8, 0.7, 0.62 },
            Tithe = {
                Verse = 12,
                Silence = 6,
                VerseNoise = 0.5,
                SilenceNoise = 2,
                MaskTime = 45,
                MaskRefill = 90,
                MaskLoot = 0.2,
                MaskJump = 0.15,
                MaskRun = 0.6,
                MaskClose = 0.3,
                BellCost = 30,
                Ledger = 60,
                ChestBonus = 0.025,
                CatchLimit = { 1, 1, 2, 2 },
                PatrolRoster = { 2, 2, 3, 3 }
            }
        },
        TrollCrossing = {
            Meter = "The Troll\'s Sleep",
            Lights = "None",
            Lantern = 900,
            LanternLow = 0,
            Ambience = "None",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Snoring",
                    From = 0,
                    Colour = Color3.fromRGB(150, 184, 160)
                },
                {
                    Name = "Stirring",
                    From = 45,
                    Colour = Color3.fromRGB(214, 196, 120)
                },
                {
                    Name = "Waking",
                    From = 80,
                    Colour = Color3.fromRGB(226, 120, 80)
                }
            },
            Exit = {
                Prompt = "Turn Back",
                Stay = "Stay on the Road",
                Hold = 0.5,
                Radius = 14
            },
            Gate = {
                Prompt = "Slip Off the Bridge",
                Stay = "Step Back onto the Bridge",
                Hold = 0.6,
                Radius = 14
            },
            StageBanners = {
                [2] = "Under the bridge, the snoring stops",
                [3] = "The troll is waking"
            },
            Heralds = {
                Ambush = {
                    Kicker = "THE TOLL IS DUE",
                    Title = "The Troll Climbs Out"
                }
            },
            LightText = {
                Low = "",
                Out = ""
            }
        },
        RedCairn = {
            Meter = "Hrolf\'s Patience",
            Lights = "None",
            Lantern = 900,
            LanternLow = 0,
            RegroupRate = 0.15,
            Ambience = "None",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Watching",
                    From = 0,
                    Colour = Color3.fromRGB(214, 196, 150)
                },
                {
                    Name = "Restless",
                    From = 55,
                    Colour = Color3.fromRGB(240, 150, 90)
                },
                {
                    Name = "Bored",
                    From = 85,
                    Colour = Color3.fromRGB(220, 70, 60)
                }
            },
            Exit = {
                Prompt = "Turn Back",
                Stay = "Stay in the Ring",
                Hold = 0.5,
                Radius = 18
            },
            Gate = {
                Prompt = "Answer Hrolf\'s Challenge",
                Stay = "Step Back from the Cairn",
                Hold = 1.2,
                Radius = 18
            },
            StageBanners = {
                [2] = "The warband is getting restless",
                [3] = "Hrolf is getting bored"
            },
            Heralds = {
                Ambush = {
                    Kicker = "HROLF LOSES PATIENCE",
                    Title = "The Warband Throws You Out"
                },
                Gate = {
                    Kicker = "HROLF THE BEARSARK",
                    Title = "Show Me Some Fun"
                }
            },
            Feats = {
                Retry = 3,
                Jeer = 8,
                JeerText = "The warband jeers at %s",
                Lift = {
                    Prompt = "Lift the Stone",
                    Time = 15,
                    MinTime = 4.8,
                    Band = 0.21,
                    Rise = 2.4,
                    Fall = 2,
                    MaxSpeed = 0.9,
                    Fill = 0.19,
                    Drain = 0.17,
                    Bonus = 20,
                    Done = "%s lifts the cairn stone",
                    Boon = "+20 s in the ring",
                    BandSpeed = { 0.2, 0.44 },
                    TurnEvery = { 1.2, 2.6 }
                },
                Wrestle = {
                    Prompt = "Arm Wrestle the Thane",
                    Time = 60,
                    MinTime = 3,
                    Spin = 321,
                    SpinUp = 0.05,
                    SpinMax = 1.5,
                    Zone = 29,
                    Slack = 4,
                    Hit = 0.068,
                    Miss = 0.12,
                    OffBeat = 0.08,
                    Pull = 0.04,
                    Cowed = 0.1,
                    Done = "%s pins the Shieldthane",
                    Boon = "the party strikes first and the warband comes in cowed",
                    Ahead = { 120, 300 }
                },
                Run = {
                    Prompt = "Run the Rim",
                    Time = 28,
                    Lap = 350,
                    Home = 9,
                    FirstThrow = 1.5,
                    Warn = 0.85,
                    Radius = 4.5,
                    Lead = 1,
                    MaxLead = 14,
                    Spread = 1.5,
                    Ragdoll = 1.7,
                    Knock = 26,
                    Lift = 18,
                    Bonus = 15,
                    Done = "%s runs the rim",
                    Boon = "+15 s in the ring",
                    Throw = { 0.85, 1.3 }
                }
            },
            LightText = {
                Low = "",
                Out = ""
            }
        },
        Saintsmire = {
            Music = "KnellExploration",
            Meter = "The Restless Dead",
            Lights = "Wisps",
            Lantern = 210,
            LanternLow = 45,
            GateCheck = "Saintsmire",
            Ambience = "SaintsmireFieldLoop",
            WakeSound = "SaintsmireCandlesOut",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Still",
                    From = 0,
                    Colour = Color3.fromRGB(196, 206, 214)
                },
                {
                    Name = "Stirring",
                    From = 40,
                    Colour = Color3.fromRGB(190, 160, 240)
                },
                {
                    Name = "Risen",
                    From = 75,
                    Colour = Color3.fromRGB(170, 120, 255)
                }
            },
            Exit = {
                Prompt = "Turn Back",
                Stay = "Stay on the Field",
                Hold = 0.5,
                Radius = 18
            },
            Gate = {
                Prompt = "Open the Sealed Door",
                Stay = "Step Back from the Door",
                Hold = 1.2,
                Radius = 18
            },
            StageBanners = {
                [2] = "The dead are stirring",
                [3] = "The dead have risen"
            },
            Heralds = {
                Ambush = {
                    Kicker = "THE FIELD WAKES",
                    Title = "The Mawsworn Come"
                }
            },
            LightText = {
                Low = "The grave-candles are guttering",
                Out = "The grave-candles are out"
            }
        },
        Stormbreak = {
            Meter = "The Storm",
            RegroupRate = 0.8333333333333334,
            Lights = "Wisps",
            Lantern = 210,
            LanternLow = 45,
            Ambience = "StormbreakFieldLoop",
            WakeSound = "StormThunder",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Rumbling",
                    From = 0,
                    Colour = Color3.fromRGB(196, 202, 186)
                },
                {
                    Name = "Breaking",
                    From = 40,
                    Colour = Color3.fromRGB(255, 214, 110)
                },
                {
                    Name = "Raging",
                    From = 75,
                    Colour = Color3.fromRGB(255, 196, 58)
                }
            },
            Exit = {
                Prompt = "Turn Back",
                Stay = "Stay in the Storm",
                Hold = 0.5,
                Radius = 18
            },
            StageBanners = {
                [2] = "The storm is breaking",
                [3] = "The storm is raging"
            },
            Heralds = {
                Ambush = {
                    Kicker = "THE WATER COMES ALIVE",
                    Title = "The Squall"
                },
                Gate = {
                    Kicker = "DRAW!",
                    Title = "The Stormslinger"
                }
            },
            LightText = {
                Low = "The stormbulbs are dimming",
                Out = "The stormbulbs have gone dark"
            },
            Strikes = {
                ResetText = "%s was thrown off the climb",
                Safe = 22,
                GlassChance = 0.35,
                GlassLife = 14,
                GlassText = "Stormglass where it struck",
                HitText = "%s was struck",
                Field = {
                    Aimed = 0.35,
                    Spread = 6,
                    Radius = 8,
                    Warn = 1.2,
                    Damage = 0.1,
                    Noise = 5,
                    Ragdoll = 1.5,
                    Knock = 22,
                    Every = { 2.4, 3.6 }
                },
                Climb = {
                    Aimed = 0.7,
                    Spread = 3,
                    Radius = 5,
                    Height = 5,
                    Warn = 1.1,
                    Damage = 0.2,
                    Noise = 3,
                    Ragdoll = 1.2,
                    Knock = 34,
                    Reset = true,
                    Every = { 1.2, 1.8 }
                },
                Lead = {
                    Lead = 1,
                    Every = { 7, 9 }
                },
                Ramp = {
                    WarnMin = 0.3,
                    WarnBy = 0.75,
                    Freq = { { 0, 1 }, { 0.5, 4 }, { 0.75, 7.5 } },
                    Bolts = { { 0.5, 2 }, { 0.75, 3 } },
                    Size = { { 0, 1 }, { 0.75, 3 } }
                },
                StageEvery = { 1, 0.8, 0.62 }
            },
            Puzzle = {
                Rod = {
                    Prompt = "Take the Rod",
                    DropPrompt = "Set It Down",
                    Hold = 0.4,
                    Warn = 0.9,
                    Radius = 5,
                    Height = 6,
                    Damage = 0.12,
                    Noise = 3,
                    Ragdoll = 1.1,
                    Knock = 26,
                    RestRadius = 6,
                    RestWarn = 1.4,
                    TakeText = "The storm finds you",
                    DropText = "%s lost the rod",
                    Every = { 1.3, 1.8 },
                    Rest = { 7, 11 },
                    Scatter = {
                        Near = 3,
                        Far = 14,
                        Ahead = 0.4,
                        Radius = 3.5,
                        Height = 6,
                        Warn = 0.9,
                        Damage = 0.12,
                        Noise = 3,
                        Ragdoll = 1.1,
                        Knock = 26,
                        Every = { 0.25, 0.4 }
                    }
                },
                Glyph = {
                    Radius = 3.5,
                    ChargeText = "The glyph drinks the lightning"
                },
                Chest = {
                    Prompt = "Open",
                    Hold = 0.8,
                    Loot = "StormbreakStrongbox",
                    Noise = 4,
                    Banner = "The spire\'s hoard"
                },
                Door = {
                    OpenText = "The spire splits open",
                    Bolt = 0.9,
                    Sink = 14.5,
                    Time = 3,
                    Calm = 30,
                    CalmText = "The storm eases"
                },
                Vane = {
                    Prompt = "Turn the Vane",
                    Hold = 0.4,
                    Turn = 0.35,
                    Delay = 0,
                    Noise = 2,
                    PointText = "It points to the heart",
                    AlignText = "The vanes point to the spire\'s heart. Get to the bridge!"
                },
                Bolt = {
                    Warn = 2,
                    Radius = 29,
                    Shape = "Summit",
                    Height = 16,
                    Damage = 1,
                    Kill = true,
                    Knock = 40,
                    Ragdoll = 1.6,
                    Noise = 8,
                    EndDelay = 2.5,
                    WarnText = "The storm gathers over the spire. Get clear!",
                    KillText = "%s was struck down",
                    SurviveText = "%s cheats the storm"
                },
                Draw = {
                    Prompt = "Draw!",
                    Hold = 0.3,
                    Range = 12,
                    Turn = 0.45,
                    Beat = 1.8,
                    SpawnText = "A gunslinger steps out of the lightning"
                }
            }
        },
        Grotto = {
            Meter = "The Warren Stirs",
            Lights = "None",
            Lantern = 900,
            LanternLow = 0,
            RegroupRate = 0.3,
            PocketText = "Something glitters in the dark",
            RosterCap = 4,
            Ambience = "GrottoAmbience",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Still",
                    From = 0,
                    Colour = Color3.fromRGB(150, 236, 206)
                },
                {
                    Name = "Stirring",
                    From = 45,
                    Colour = Color3.fromRGB(214, 222, 140)
                },
                {
                    Name = "Swarming",
                    From = 80,
                    Colour = Color3.fromRGB(240, 170, 110)
                }
            },
            Glow = {
                Max = 100,
                StirPer = 0.004,
                Eat = 8,
                Damage = 0.05,
                Levels = { 30, 60, 90 }
            },
            Lures = {
                Spot = "Glowcap",
                Noise = 30,
                Glow = 15,
                Item = "Lure Bulb",
                Ambush = "Lurecrawler",
                Count = { { 1, 2 }, { 2, 3 }, { 2, 3 }, { 2, 3 } }
            },
            Cut = {
                Prompt = "Cut at the Stalk",
                Hold = 1.6,
                Noise = 1
            },
            Secrets = {
                Plugs = {
                    Prompt = "Pull the Stopper",
                    Hold = 1.4,
                    Noise = 3,
                    WrongNoise = 12,
                    Drain = -6.8,
                    DrainTime = 6,
                    Banner = "The pool drains away"
                },
                Plug = {
                    Prompt = "Pull the Stopper",
                    Hold = 1.4
                },
                Mother = {
                    Name = "Brood-Mother",
                    Ring = 22,
                    Close = 9,
                    MoveRate = 3,
                    CloseRate = 6,
                    Decay = 2,
                    WakeAt = 100,
                    BaitTime = 20,
                    Warn = { 45, 75 }
                },
                Hoard = {
                    Prompt = "Take the Hoard",
                    Hold = 3,
                    Wake = 20,
                    Loot = "BroodHoard"
                },
                Bait = {
                    Prompt = "Hang a Lure Bulb",
                    Hold = 1,
                    Item = "Lure Bulb",
                    NeedText = "You need a Lure Bulb"
                },
                Seam = {
                    Prompt = "Break the Seam",
                    Hold = 2.5,
                    Noise = 14,
                    NeedText = "It needs a pick",
                    PickText = "You found a delver\'s pick"
                },
                Strongbox = {
                    Prompt = "Break the Strongbox",
                    Hold = 1.8,
                    Noise = 2,
                    Loot = "GrottoStrongbox",
                    Brew = 0.18,
                    Banner = "A flask of Delver\'s Brew"
                },
                Moth = {
                    AfterPicks = 3,
                    Perches = 6,
                    Near = 9,
                    Wait = 25,
                    Fly = 1.6,
                    Banner = "A gold moth flutters up",
                    RoostText = "The moth leads up into the dark"
                },
                Roost = {
                    Prompt = "Gather the Moth Dust",
                    Hold = 1.4,
                    Loot = "GrottoRoost",
                    Dust = 0.18,
                    Banner = "Mothdust. The moths lose your scent"
                }
            },
            Exit = {
                Prompt = "Leave the Grotto",
                Stay = "Stay in the Grotto",
                Hold = 0.5,
                Radius = 14
            },
            StageBanners = {
                [2] = "Wings in the dark. Something smells the light",
                [3] = "The moths are coming"
            },
            Heralds = {
                Ambush = {
                    Kicker = "THE MOTHS FIND THE LIGHT",
                    Title = "The Grotto Swarms"
                }
            },
            LightText = {
                Low = "",
                Out = ""
            }
        },
        GoblinFort = {
            Meter = "The Goblins Regroup",
            Lights = "None",
            Lantern = 900,
            LanternLow = 0,
            RegroupRate = 0.42,
            Ambience = "None",
            Wind = false,
            Dust = false,
            Stages = {
                {
                    Name = "Scattered",
                    From = 0,
                    Colour = Color3.fromRGB(214, 196, 150)
                },
                {
                    Name = "Regrouping",
                    From = 55,
                    Colour = Color3.fromRGB(240, 170, 96)
                },
                {
                    Name = "Horns",
                    From = 85,
                    Colour = Color3.fromRGB(232, 96, 72)
                }
            },
            Exit = {
                Prompt = "Man the Gate",
                Stay = "Step Off the Gate",
                Hold = 0.5,
                Radius = 16
            },
            Gate = {
                Prompt = "Man the Gate",
                Stay = "Step Off the Gate",
                Hold = 0.5,
                Radius = 16
            },
            StageBanners = {
                [2] = "Horns in the trees. They\'re regrouping",
                [3] = "War drums. They\'re coming back"
            },
            Heralds = {
                Ambush = {
                    Kicker = "THE HORNS SOUND",
                    Title = "Hold the Fort"
                },
                Ring = {
                    Kicker = "GREED TAKES HOLD",
                    Title = "Fight for the Ring"
                },
                Champion = {
                    Kicker = "THE RING WON\'T LET GO",
                    Title = "The Goblin Champion"
                }
            },
            LightText = {
                Low = "",
                Out = ""
            }
        }
    },
    RootmawSecrets = {
        Ladder = {
            Prompt = "Take the Rope Ladder",
            Hold = 0.8,
            PickText = "You shoulder the rope ladder",
            NeedText = "Someone is already carrying it"
        },
        Anchor = {
            Prompt = "Hang the Rope Ladder",
            Hold = 2,
            Noise = 2,
            NeedText = "Iron hooks jut from the ledge above. A rope ladder could hang from them",
            TieText = "Hooked on",
            Banner = "The ladder hangs from the prospector\'s ledge"
        },
        Lockbox = {
            Prompt = "Force the Strongbox",
            Hold = 1.8,
            Noise = 3,
            Loot = "RootmawStrongbox",
            Lantern = 45,
            CueText = "A prospector\'s notebook",
            Banner = "Prospector\'s Notes. Your lanterns last longer this run"
        },
        Burrow = {
            Prompt = "Bait the Burrow",
            Hold = 1.2,
            Item = "Game Meat",
            NeedText = "It smells of meat. You have none",
            Freeze = 40,
            Warn = 10,
            Back = 25,
            CueText = "The earth shifts and falls away",
            Banner = "The Rootmaw leaves to feed. The cave goes still",
            WarnText = "Something is coming back down the burrow",
            BackText = "The Rootmaw is home",
            CaughtText = "The Rootmaw finds you in its larder"
        },
        Nest = {
            Prompt = "Dig Through the Nest",
            Hold = 2.5,
            Noise = 0,
            Loot = "RootmawNest",
            CueText = "Gnawed ore and old bones",
            Banner = "Rootmaw Musk. Beasts lose their first turn next fight"
        },
        Wheel = {
            Prompt = "Turn the Valve",
            Hold = 1,
            Noise = 2,
            CueText = "The falls run dry",
            Banner = "The falls run dry. Something glitters behind them",
            HintText = "Chalk on the wall: all three to one spout, and the falls run dry"
        },
        Ward = {
            Prompt = "Set the Ward Stone",
            Hold = 2,
            Item = "Ward Stone",
            Drop = 30,
            Scale = 0.5,
            NeedText = "The socket is empty. It needs a Ward Stone",
            CueText = "The circle wakes",
            Banner = "The ward wakes. The cave settles"
        },
        Passes = {
            From = 2,
            Length = 34,
            Width = 3.5,
            Speed = 16,
            Warn = 1.6,
            Knock = 1.5,
            Noise = 6,
            Seam = 30,
            SeamText = "It tore open a seam",
            CollapseText = "The seam caves in",
            First = { 20, 35 },
            Every = { 60, 90 }
        }
    }
};
local u2 = {};

function u1.For(p3) -- Line: 772
    -- upvalues: u1 (copy), u2 (copy)
    local u4;

    if p3 then
        u4 = u1.Kinds[p3];
    else
        u4 = p3;
    end;

    if not u4 then
        return u1;
    end;

    if not u2[p3] then
        u2[p3] = setmetatable({}, {
            __index = function(p5, p6) -- Line: 778, Name: __index
                -- upvalues: u4 (copy), u1 (ref)
                local v7 = u4[p6];

                if v7 == nil then
                    v7 = u1[p6];
                end;

                return v7;
            end
        });
    end;

    return u2[p3];
end;

function u1.StageFor(p8, p9) -- Line: 789
    -- upvalues: u1 (copy)
    local v10 = 1;

    for i, v in ipairs(u1.For(p9).Stages) do
        if v.From <= p8 then
            v10 = i;
        end;
    end;

    return v10;
end;

return u1;
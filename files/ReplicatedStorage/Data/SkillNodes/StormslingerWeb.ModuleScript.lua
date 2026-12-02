-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Gunslinger", "Stormcaller" },
    StartLinks = { "SI0", "SI1", "SI2", "SI3", "SI4", "SI5" },
    Nodes = {
        SI0 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "SCYG", "SF21", "SGK", "SI1", "SI5", "Start" }
        },
        SI1 = {
            Name = "FLETCH",
            Title = "Gunpowder",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "SF24", "SGK", "SI0", "SI2", "Start" }
        },
        SI2 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "SF15", "SF8", "SI1", "SI3", "SSK", "Start" }
        },
        SI3 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "SARG", "SF25", "SI2", "SI4", "SSK", "Start" }
        },
        SI4 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "SF26", "SF27", "SI3", "SI5", "Start" }
        },
        SI5 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-171, 99),
            Links = { "SF28", "SF29", "SI0", "SI4", "Start" }
        },
        SHMG = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "SF13", "SF21", "SHMW1", "SL1" }
        },
        SHMW1 = {
            Name = "FLETCH",
            Title = "Gunpowder",
            Description = "+1% physical damage",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "SF22", "SF23", "SHMG", "T3U" }
        },
        SHMW2 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-792, 223),
            Links = { "SF22", "SF3", "T3U" }
        },
        OFF7 = {
            Name = "STORMCLOUD",
            Title = "Static Build",
            Description = "The first new enemy you hit each fight gives 1 more Discharge",
            NodeType = "Special",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Perks = {
                StaticBuild = 1
            },
            Position = Vector2.new(-1017, 21),
            Links = { "SF3", "SF4", "SHMX", "T3U" }
        },
        SHMW4 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-809, -214),
            Links = { "SF23", "SF4", "T3U" }
        },
        T3U = {
            Name = "FLETCH",
            Title = "Hammer Down",
            Description = "Fan the Hammer also leaves your whole party Charged, like Live Wire. If any of those counters fires, you keep your Discharge through the reload.",
            NodeType = "Milestone",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Grants = {
                Upgrade = "HammerDown"
            },
            Position = Vector2.new(-795, 4),
            Links = { "OFF7", "SHMW1", "SHMW2", "SHMW4" }
        },
        SHMX = {
            Name = "FLETCH",
            Title = "Hot Lead",
            Description = "Fan the Hammer\'s shots ramp by 0.25 for each Discharge instead of 0.15.",
            NodeType = "Milestone",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Grants = {
                Upgrade = "HotLead"
            },
            Position = Vector2.new(-974, 248),
            Links = { "OFF7" }
        },
        SCYG = {
            Name = "FLETCH",
            Title = "Gunpowder",
            Description = "+1% physical damage",
            Side = "Gunslinger",
            Cluster = "Cylinder",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "SCYW1", "SF13", "SI0", "SQDG" }
        },
        SCYW1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Gunslinger",
            Cluster = "Cylinder",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-402, -457),
            Links = { "SCYG", "SCYW4", "SF14", "T3P" }
        },
        SCYW2 = {
            Name = "CHAMBER",
            Title = "Tap the Chamber",
            Description = "Focus also reloads you, and keeps your Discharge. That reload doesn\'t prime Hair Trigger",
            Side = "Gunslinger",
            Cluster = "Cylinder",
            Perks = {
                FocusReload = 1
            },
            Position = Vector2.new(-685, -423),
            Links = { "SCYW3", "SF14" }
        },
        SCYW3 = {
            Name = "CHAMBER",
            Title = "Slick Hands",
            Description = "Every reload restores 5 mana.",
            NodeType = "Special",
            Side = "Gunslinger",
            Cluster = "Cylinder",
            Grants = {
                Passive = "SlickHands"
            },
            Position = Vector2.new(-847, -400),
            Links = { "SCYW2" }
        },
        SCYW4 = {
            Name = "EYE",
            Title = "Killing Shot",
            Description = "+6% critical damage",
            Side = "Gunslinger",
            Cluster = "Cylinder",
            Stats = {
                CritDamage = 6
            },
            Position = Vector2.new(-417, -645),
            Links = { "SCYW1" }
        },
        T3P = {
            Name = "FOCUS",
            Title = "Speedloader",
            Description = "Your cylinder holds 8 rounds instead of 6.",
            NodeType = "Milestone",
            Side = "Gunslinger",
            Cluster = "Cylinder",
            Grants = {
                Passive = "Speedloader"
            },
            Position = Vector2.new(-576, -579),
            Links = { "SCYW1", "SCYX" }
        },
        SCYX = {
            Name = "EYE",
            Title = "Itchy Finger",
            Description = "Your first skill after a reload gets +15% crit chance on top of your usual chance.",
            NodeType = "Milestone",
            Side = "Gunslinger",
            Cluster = "Cylinder",
            Grants = {
                Passive = "ItchyFinger"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T3P" }
        },
        SQDG = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Gunslinger",
            Cluster = "Quickdraw",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-112, -426),
            Links = { "SCYG", "SF16", "SF24", "SQDW1" }
        },
        SQDW1 = {
            Name = "FLETCH",
            Title = "Gunpowder",
            Description = "+1% physical damage",
            Side = "Gunslinger",
            Cluster = "Quickdraw",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(18, -577),
            Links = { "SQDG", "T1U" }
        },
        SQDW2 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Gunslinger",
            Cluster = "Quickdraw",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "SF30", "SQDW3" }
        },
        SQDW3 = {
            Name = "EYE",
            Title = "Second Barrel",
            Description = "If Twin Shot\'s first shot crits, its second shot deals 25% more.",
            NodeType = "Special",
            Side = "Gunslinger",
            Cluster = "Quickdraw",
            Grants = {
                Passive = "SecondBarrel"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "SQDW2", "SQDW4", "T1P" }
        },
        SQDW4 = {
            Name = "FLETCH",
            Title = "Barbed Fletching",
            Description = "+3% physical damage",
            Side = "Gunslinger",
            Cluster = "Quickdraw",
            Stats = {
                PhysDamage = 3
            },
            Position = Vector2.new(160, -1086),
            Links = { "SQDW3" }
        },
        T1U = {
            Name = "EYE",
            Title = "Double Tap",
            Description = "Twin Shot now generates 5 mana.",
            NodeType = "Milestone",
            Side = "Gunslinger",
            Cluster = "Quickdraw",
            Grants = {
                Upgrade = "DoubleTap"
            },
            Position = Vector2.new(-88, -711),
            Links = { "SF30", "SQDW1" }
        },
        T1P = {
            Name = "ARC",
            Title = "Overcharge",
            Description = "Gaining Discharge while it\'s full gives you +10% critical chance and +20% critical damage this turn and the next.",
            NodeType = "Milestone",
            Side = "Gunslinger",
            Cluster = "Quickdraw",
            Grants = {
                Passive = "StormOvercharge"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "SQDW3" }
        },
        SGRG = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "SF15", "SF16", "SF7", "SGRW1" }
        },
        SGRW1 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(447, -443),
            Links = { "SF17", "SF18", "SGRG", "T2P" }
        },
        SGRW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(363, -765),
            Links = { "SF1", "SF17", "SF19" }
        },
        DEF7 = {
            Name = "WARD",
            Title = "Lightning Rod",
            Description = "While Charged, you take 10% less damage",
            NodeType = "Special",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Perks = {
                ChargedGuard = 10
            },
            Position = Vector2.new(744, -698),
            Links = { "SF1", "SF2", "SGRX", "T2P" }
        },
        SGRW4 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(759, -369),
            Links = { "SF18", "SF2", "SF20" }
        },
        T2P = {
            Name = "WARD",
            Title = "Live Current",
            Description = "When Live Wire\'s counter fires, you gain 1 Discharge.",
            NodeType = "Milestone",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Grants = {
                Passive = "LiveCurrent"
            },
            Position = Vector2.new(597, -596),
            Links = { "DEF7", "SF19", "SF20", "SGRW1" }
        },
        SGRX = {
            Name = "WARD",
            Title = "Double Charge",
            Description = "Your Charge holds for a second counter before it fades. Only the first counter brings your turn closer.",
            NodeType = "Milestone",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Grants = {
                Upgrade = "DoubleCharge"
            },
            Position = Vector2.new(877, -509),
            Links = { "DEF7" }
        },
        SARG = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Arc",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "SARW1", "SF7", "SF8", "SI3", "STEG" }
        },
        SARW1 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Arc",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "SARG", "SARW3", "SF10", "SF9" }
        },
        SARW2 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Arc",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "SF11", "SF9" }
        },
        SARW3 = {
            Name = "ARC",
            Title = "Static Cling",
            Description = "Arc Round leaves its first target Shocked for 1 turn.",
            NodeType = "Special",
            Side = "Stormcaller",
            Cluster = "Arc",
            Grants = {
                Upgrade = "StaticCling"
            },
            Position = Vector2.new(787, 0),
            Links = { "SARW1", "T2U" }
        },
        SARW4 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Arc",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(789, 232),
            Links = { "SF10", "SF12" }
        },
        T2U = {
            Name = "ARC",
            Title = "Forked Arc",
            Description = "Arc Round arcs to two enemies instead of one.",
            NodeType = "Milestone",
            Side = "Stormcaller",
            Cluster = "Arc",
            Grants = {
                Upgrade = "ForkedArc"
            },
            Position = Vector2.new(1002, 0),
            Links = { "SARW3", "SARX", "SF11", "SF12" }
        },
        SARX = {
            Name = "ARC",
            Title = "Clean Arc",
            Description = "Arc Round\'s arcs deal full damage instead of 75%.",
            NodeType = "Milestone",
            Side = "Stormcaller",
            Cluster = "Arc",
            Grants = {
                Upgrade = "CleanArc"
            },
            Position = Vector2.new(1043, 193),
            Links = { "T2U" }
        },
        STEG = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Tempest",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(322, 322),
            Links = { "SARG", "SF25", "SL2", "STEW1" }
        },
        STEW1 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Tempest",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "SF31", "STEG", "STEW4", "T4P" }
        },
        STEW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Stormcaller",
            Cluster = "Tempest",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(685, 423),
            Links = { "SF31", "STEW3" }
        },
        STEW3 = {
            Name = "STORMCLOUD",
            Title = "Crackle",
            Description = "Thunderclap strikes each enemy a second time for 30% of its damage.",
            NodeType = "Special",
            Side = "Stormcaller",
            Cluster = "Tempest",
            Grants = {
                Upgrade = "Crackle"
            },
            Position = Vector2.new(847, 400),
            Links = { "STEW2" }
        },
        STEW4 = {
            Name = "CON",
            Title = "Iron Constitution",
            Description = "+3 Constitution",
            Side = "Stormcaller",
            Cluster = "Tempest",
            Bonuses = {
                Constitution = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "STEW1" }
        },
        T4P = {
            Name = "ARC",
            Title = "Eye of the Storm",
            Description = "Stormbringer\'s storm lasts 1 more turn.",
            NodeType = "Milestone",
            Side = "Stormcaller",
            Cluster = "Tempest",
            Grants = {
                Passive = "EyeOfTheStorm"
            },
            Position = Vector2.new(576, 579),
            Links = { "STEW1", "T4U" }
        },
        T4U = {
            Name = "ARC",
            Title = "Thunderhead",
            Description = "Thunderclap pushes enemies back two turns instead of one.",
            NodeType = "Milestone",
            Side = "Stormcaller",
            Cluster = "Tempest",
            Grants = {
                Upgrade = "Thunderhead"
            },
            Position = Vector2.new(685, 772),
            Links = { "T4P" }
        },
        SWFG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "SF27", "SF33", "SL2", "SWFW1" }
        },
        SWFW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(-1, 626),
            Links = { "PRO6", "SF34", "SF35", "SWFG" }
        },
        SWFW2 = {
            Name = "PURSE",
            Title = "Pyre Tithe",
            Description = "Each card you burn heals you 5% of your max health and gives 15 gold.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                PyreTithe = 5,
                PyreGold = 15
            },
            Position = Vector2.new(283, 802),
            Links = { "SF34", "SF36", "SF5" }
        },
        SWFW3 = {
            Name = "EYE",
            Title = "Keen Eye",
            Description = "The first boon draft after every other camp always has a Rare or better card.",
            NodeType = "Special",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                CampRare = 1
            },
            Position = Vector2.new(-28, 1019),
            Links = { "PRO6", "SF36", "SF37", "SWFX" }
        },
        SWFW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-280, 795),
            Links = { "SF35", "SF37", "SF6" }
        },
        PRO6 = {
            Name = "POTION",
            Title = "Field Rations",
            Description = "Potions are 15% stronger",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                PotionPower = 15
            },
            Position = Vector2.new(-1, 841),
            Links = { "SF5", "SF6", "SWFW1", "SWFW3" }
        },
        SWFX = {
            Name = "ASH",
            Title = "Ash Reading",
            Description = "When you burn a card, a new card takes its place, with a 20% chance to be one rarity higher.",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                AshReading = 20
            },
            Position = Vector2.new(-257, 983),
            Links = { "SWFW3" }
        },
        STPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "SF29", "SF33", "SL1", "STPW1" }
        },
        STPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "STPC", "STPG" }
        },
        STPW2 = {
            Name = "EYE",
            Title = "Fresh Sights",
            Description = "In Flow, +6% damage to enemies you haven\'t hit since your last reload",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowFresh = 6
            },
            Position = Vector2.new(-742, 605),
            Links = { "SF32", "STPW3" }
        },
        STPW3 = {
            Name = "PEAK",
            Title = "Peak",
            Description = "Each Peak takes 1 turn off your longest cooldown, and your Flow restarts at 25.",
            NodeType = "Special",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakCooldown = 1,
                PeakRestart = 25
            },
            Position = Vector2.new(-714, 780),
            Links = { "RHY5", "STPW2", "STPW4" }
        },
        STPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "STPW3" }
        },
        STPC = {
            Name = "FLOW",
            Title = "In Stride",
            Description = "Deal up to 6% more damage, the higher your Flow",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                InStride = 6
            },
            Position = Vector2.new(-436, 581),
            Links = { "SF32", "STPW1" }
        },
        RHY5 = {
            Name = "STORMCLOUD",
            Title = "Static Crest",
            Description = "Each Peak gives you 1 Discharge",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakDischarge = 1
            },
            Position = Vector2.new(-567, 951),
            Links = { "STPW3" }
        },
        SL1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "SF28", "SHMG", "STPG" }
        },
        SL2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "SF26", "STEG", "SWFG" }
        },
        SGK = {
            Name = "FLETCH",
            Title = "Cold Iron",
            Description = "Your physical damage is 15% higher and your magic damage 25% lower.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Gunslinger",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 15,
                MagicDamage = -25
            },
            Grants = {
                Passive = "ColdIron"
            },
            RequiresSide = {
                Side = "Gunslinger",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "SI0", "SI1" }
        },
        SSK = {
            Name = "STORMCLOUD",
            Title = "Stormborn",
            Description = "Your magic damage is 15% higher and your physical damage 25% lower.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Stormcaller",
            Cluster = "Hub",
            Stats = {
                MagicDamage = 15,
                PhysDamage = -25
            },
            Grants = {
                Passive = "Stormborn"
            },
            RequiresSide = {
                Side = "Stormcaller",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "SI2", "SI3" }
        },
        SF1 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(557, -738),
            Links = { "DEF7", "SGRW2" }
        },
        SF2 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "DEF7", "SGRW4" }
        },
        SF3 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "OFF7", "SHMW2" }
        },
        SF4 = {
            Name = "FLETCH",
            Title = "Gunpowder",
            Description = "+1% physical damage",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "OFF7", "SHMW4" }
        },
        SF5 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(143, 789),
            Links = { "PRO6", "SWFW2" }
        },
        SF6 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-140, 772),
            Links = { "PRO6", "SWFW4" }
        },
        SF7 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Arc",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "SARG", "SGRG" }
        },
        SF8 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Arc",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "SARG", "SI2" }
        },
        SF9 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Arc",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(699, -114),
            Links = { "SARW1", "SARW2" }
        },
        SF10 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Arc",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(699, 114),
            Links = { "SARW1", "SARW4" }
        },
        SF11 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Arc",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(878, -112),
            Links = { "SARW2", "T2U" }
        },
        SF12 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Arc",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(878, 112),
            Links = { "SARW4", "T2U" }
        },
        SF13 = {
            Name = "FLETCH",
            Title = "Gunpowder",
            Description = "+1% physical damage",
            Side = "Gunslinger",
            Cluster = "Cylinder",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "SCYG", "SHMG" }
        },
        SF14 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Gunslinger",
            Cluster = "Cylinder",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-539, -405),
            Links = { "SCYW1", "SCYW2" }
        },
        SF15 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "SGRG", "SI2" }
        },
        SF16 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(99, -410),
            Links = { "SGRG", "SQDG" }
        },
        SF17 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(365, -568),
            Links = { "SGRW1", "SGRW2" }
        },
        SF18 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(563, -349),
            Links = { "SGRW1", "SGRW4" }
        },
        SF19 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(455, -657),
            Links = { "SGRW2", "T2P" }
        },
        SF20 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Stormcaller",
            Cluster = "Grounded",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(640, -447),
            Links = { "SGRW4", "T2P" }
        },
        SF21 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "SHMG", "SI0" }
        },
        SF22 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-695, 113),
            Links = { "SHMW1", "SHMW2" }
        },
        SF23 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Gunslinger",
            Cluster = "Hammer",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-702, -112),
            Links = { "SHMW1", "SHMW4" }
        },
        SF24 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Gunslinger",
            Cluster = "Quickdraw",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(0, -328),
            Links = { "SI1", "SQDG" }
        },
        SF25 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Stormcaller",
            Cluster = "Tempest",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(247, 211),
            Links = { "SI3", "STEG" }
        },
        SF26 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "SI4", "SL2" }
        },
        SF27 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "SI4", "SWFG" }
        },
        SF28 = {
            Name = "FLETCH",
            Title = "Gunpowder",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "SI5", "SL1" }
        },
        SF29 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "SI5", "STPG" }
        },
        SF30 = {
            Name = "FLETCH",
            Title = "Gunpowder",
            Description = "+1% physical damage",
            Side = "Gunslinger",
            Cluster = "Quickdraw",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-13, -856),
            Links = { "SQDW2", "T1U" }
        },
        SF31 = {
            Name = "ARC",
            Title = "Live Rounds",
            Description = "+1% magic damage",
            Side = "Stormcaller",
            Cluster = "Tempest",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "STEW1", "STEW2" }
        },
        SF32 = {
            Name = "FLETCH",
            Title = "Gunpowder",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "STPC", "STPW2" }
        },
        SF33 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "STPG", "SWFG" }
        },
        SF34 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(144, 663),
            Links = { "SWFW1", "SWFW2" }
        },
        SF35 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-149, 647),
            Links = { "SWFW1", "SWFW4" }
        },
        SF36 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(124, 918),
            Links = { "SWFW2", "SWFW3" }
        },
        SF37 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-135, 901),
            Links = { "SWFW3", "SWFW4" }
        }
    }
};
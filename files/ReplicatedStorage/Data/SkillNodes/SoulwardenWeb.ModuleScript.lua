-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Jailer", "Gravecaller" },
    StartLinks = { "SWI0", "SWI1", "SWI2", "SWI3", "SWI4", "SWI5" },
    Nodes = {
        SWI0 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "SWF17", "SWHNG", "SWI1", "SWI5", "SWRK", "Start" }
        },
        SWI1 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "SWF14", "SWI0", "SWI2", "SWRK", "Start" }
        },
        SWI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "SWF21", "SWF8", "SWI1", "SWI3", "SWKK", "Start" }
        },
        SWI3 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "SWF22", "SWI2", "SWI4", "SWKK", "SWSNG", "Start" }
        },
        SWI4 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "SWF23", "SWF24", "SWI3", "SWI5", "Start" }
        },
        SWI5 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-171, 99),
            Links = { "SWF25", "SWF26", "SWI0", "SWI4", "Start" }
        },
        SWGSG = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Jailer",
            Cluster = "Shackles",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "SWF16", "SWF17", "SWGSW1", "SWL1" }
        },
        SWGSW1 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Jailer",
            Cluster = "Shackles",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "SWF18", "SWF19", "SWGSG", "T1U" }
        },
        SWGSW2 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Jailer",
            Cluster = "Shackles",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-792, 223),
            Links = { "SWF18", "SWF3", "T1U" }
        },
        OFF7 = {
            Name = "BINDECHO",
            Title = "Binding Echo",
            Description = "When you Imbue yourself, your next move adds 1 Soul Chain to every enemy it hits, and your next Unburden keeps its chains.",
            NodeType = "Special",
            Side = "Jailer",
            Cluster = "Shackles",
            Perks = {
                BindingEcho = 1
            },
            Position = Vector2.new(-1017, 21),
            Links = { "SWF3", "SWF4", "SWGSX", "T1U" }
        },
        SWGSW4 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Jailer",
            Cluster = "Shackles",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-809, -214),
            Links = { "SWF19", "SWF4", "T1U" }
        },
        T1U = {
            Name = "HEAVYBOW",
            Title = "Volley of the Dead",
            Description = "Empowered, each of your Heavy Bow Marksman\'s three Soulshot bolts that lands adds a Soul Chain.",
            NodeType = "Milestone",
            Side = "Jailer",
            Cluster = "Shackles",
            Grants = {
                Passive = "VolleyOfTheDead"
            },
            Position = Vector2.new(-795, 4),
            Links = { "OFF7", "SWGSW1", "SWGSW2", "SWGSW4" }
        },
        SWGSX = {
            Name = "LEGION",
            Title = "Legion",
            Description = "Ghastly Armament\'s order lasts 3 turns instead of 2, and its spear adds 2 Soul Chains.",
            NodeType = "Milestone",
            Side = "Jailer",
            Cluster = "Shackles",
            Grants = {
                Upgrade = "Legion"
            },
            Position = Vector2.new(-974, 248),
            Links = { "OFF7" }
        },
        SWHNG = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Jailer",
            Cluster = "Links",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "SWCHG", "SWF16", "SWHNW1", "SWI0" }
        },
        SWHNW1 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Jailer",
            Cluster = "Links",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-402, -457),
            Links = { "SWF20", "SWHNG", "SWHNW4", "T2U" }
        },
        SWHNW2 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Jailer",
            Cluster = "Links",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-685, -423),
            Links = { "SWF20", "SWHNW3" }
        },
        SWHNW3 = {
            Name = "MARKSOUL",
            Title = "Marked Souls",
            Description = "Your whole party deals 3% more damage to an enemy for each of your Soul Chains on it.",
            NodeType = "Special",
            Side = "Jailer",
            Cluster = "Links",
            Perks = {
                MarkedSouls = 3
            },
            Position = Vector2.new(-847, -400),
            Links = { "SWHNW2" }
        },
        SWHNW4 = {
            Name = "CRIT",
            Title = "Cruel Edge",
            Description = "+6% critical damage",
            Side = "Jailer",
            Cluster = "Links",
            Stats = {
                CritDamage = 6
            },
            Position = Vector2.new(-417, -645),
            Links = { "SWHNW1" }
        },
        T2U = {
            Name = "TAUT",
            Title = "Taut Links",
            Description = "Enemies can hold 4 of your Soul Chains instead of 3.",
            NodeType = "Milestone",
            Side = "Jailer",
            Cluster = "Links",
            Perks = {
                TautLinks = 1
            },
            Position = Vector2.new(-576, -579),
            Links = { "SWHNW1", "SWHNX" }
        },
        SWHNX = {
            Name = "WEAVER",
            Title = "Chain Weaver",
            Description = "Grave Union fuses your dead into the Chain Weaver instead of the Grave Colossus or the Pale Reaper: its fang lashes chain two enemies, its halo shreds and Rends the heavily chained without breaking their chains, and while it stands every chain counts as one and a half.",
            NodeType = "Milestone",
            Side = "Jailer",
            Cluster = "Links",
            Grants = {
                Upgrade = "ChainWeaver"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T2U" }
        },
        SWCHG = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Jailer",
            Cluster = "Rupture",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-112, -426),
            Links = { "SWCHW1", "SWF14", "SWF7", "SWHNG" }
        },
        SWCHW1 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Jailer",
            Cluster = "Rupture",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(18, -577),
            Links = { "SWCHG", "T3U" }
        },
        SWCHW2 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Jailer",
            Cluster = "Rupture",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "SWCHW3", "SWF15" }
        },
        SWCHW3 = {
            Name = "RATTLE",
            Title = "Rattling Chains",
            Description = "Rend leaves every enemy it hits Weak for 1 turn.",
            NodeType = "Special",
            Side = "Jailer",
            Cluster = "Rupture",
            Grants = {
                Upgrade = "RattlingChains"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "SWCHW2", "SWCHW4", "T4U" }
        },
        SWCHW4 = {
            Name = "ARC",
            Title = "Surging Power",
            Description = "+3% magic damage",
            Side = "Jailer",
            Cluster = "Rupture",
            Stats = {
                MagicDamage = 3
            },
            Position = Vector2.new(160, -1086),
            Links = { "SWCHW3" }
        },
        T3U = {
            Name = "REAPDUE",
            Title = "Reaper\'s Due",
            Description = "Rend deals 2 per chain instead of 1.5, and 10% of the damage it deals restores your Soul Force.",
            NodeType = "Milestone",
            Side = "Jailer",
            Cluster = "Rupture",
            Grants = {
                Upgrade = "ReapersDue"
            },
            Position = Vector2.new(-88, -711),
            Links = { "SWCHW1", "SWF15" }
        },
        T4U = {
            Name = "RITES",
            Title = "Last Rites",
            Description = "Rend finishes a non-boss enemy it leaves below 10% health if it held 3 or more of your Soul Chains.",
            NodeType = "Milestone",
            Side = "Jailer",
            Cluster = "Rupture",
            Perks = {
                LastRites = 10
            },
            Position = Vector2.new(-271, -1073),
            Links = { "SWCHW3" }
        },
        SWBWG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "SWBWW1", "SWF7", "SWF8", "SWF9" }
        },
        SWBWW1 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(447, -443),
            Links = { "DEF7", "SWBWG", "SWF12", "SWF13" }
        },
        SWBWW2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(363, -765),
            Links = { "SWF1", "SWF10", "SWF12" }
        },
        SWBWS = {
            Name = "SOULEDGE",
            Title = "Soul Edge",
            Description = "Your summons deal 10% more damage.",
            NodeType = "Special",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Perks = {
                SummonDamage = 10
            },
            Position = Vector2.new(744, -698),
            Links = { "DEF7", "SWF10", "SWF11", "T1P" }
        },
        SWBWW4 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(759, -369),
            Links = { "SWF11", "SWF13", "SWF2" }
        },
        DEF7 = {
            Name = "THORNWALL",
            Title = "Thornwall",
            Description = "While your Tower Shield Knight\'s Shieldwall is up, enemies that hit your party take 10% of that damage back as thorns.",
            NodeType = "Milestone",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Perks = {
                Thornwall = 10
            },
            Position = Vector2.new(597, -596),
            Links = { "SWBWS", "SWBWW1", "SWF1", "SWF2" }
        },
        T1P = {
            Name = "GREAT",
            Title = "Grave Hunger",
            Description = "Each enemy your dead kill gives them 5% more damage for the rest of the fight, up to 15%.",
            NodeType = "Milestone",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Grants = {
                Passive = "GraveHunger"
            },
            Position = Vector2.new(877, -509),
            Links = { "SWBWS" }
        },
        SWSNG = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Gravecaller",
            Cluster = "Volley",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "SWF21", "SWF9", "SWI3", "SWSNW1", "SWTHG" }
        },
        SWSNW1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Volley",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "SWF27", "SWF28", "SWSNG", "SWSNW3" }
        },
        SWSNW2 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Gravecaller",
            Cluster = "Volley",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "SWF27", "SWF29" }
        },
        SWSNW3 = {
            Name = "TETHER",
            Title = "Long Tether",
            Description = "Your Trapper\'s bola keeps its enemies Tangled for 1 more turn.",
            NodeType = "Special",
            Side = "Gravecaller",
            Cluster = "Volley",
            Perks = {
                LongTether = 1
            },
            Position = Vector2.new(787, 0),
            Links = { "SWSNW1", "T2P" }
        },
        SWSNW4 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Gravecaller",
            Cluster = "Volley",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(789, 232),
            Links = { "SWF28", "SWF30" }
        },
        T2P = {
            Name = "SHAREPAIN",
            Title = "Shared Pain",
            Description = "40% of the damage a Tangled enemy takes passes to its partner, up from 25%.",
            NodeType = "Milestone",
            Side = "Gravecaller",
            Cluster = "Volley",
            Perks = {
                SharedPain = 40
            },
            Position = Vector2.new(1002, 0),
            Links = { "SWF29", "SWF30", "SWSNW3", "SWSNX" }
        },
        SWSNX = {
            Name = "FLETCH",
            Title = "Heavy Draw",
            Description = "Your Marksman\'s Soulshot deals 25% more to an enemy below half health.",
            NodeType = "Milestone",
            Side = "Gravecaller",
            Cluster = "Volley",
            Perks = {
                HeavyDraw = 25
            },
            Position = Vector2.new(1043, 193),
            Links = { "T2P" }
        },
        SWTHG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Threads",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(322, 322),
            Links = { "SWF22", "SWL2", "SWSNG", "SWTHW1" }
        },
        SWTHW1 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Gravecaller",
            Cluster = "Threads",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "SWF31", "SWTHG", "SWTHW4", "T3P" }
        },
        SWTHW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Gravecaller",
            Cluster = "Threads",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(685, 423),
            Links = { "SWF31", "SWTHW3" }
        },
        SWTHW3 = {
            Name = "HEAVYUNION",
            Title = "Heavy Union",
            Description = "Your mega minion has 25% more Soul Force.",
            NodeType = "Special",
            Side = "Gravecaller",
            Cluster = "Threads",
            Perks = {
                HeavyUnion = 25
            },
            Position = Vector2.new(847, 400),
            Links = { "SWTHW2" }
        },
        SWTHW4 = {
            Name = "CON",
            Title = "Iron Constitution",
            Description = "+3 Constitution",
            Side = "Gravecaller",
            Cluster = "Threads",
            Bonuses = {
                Constitution = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "SWTHW1" }
        },
        T3P = {
            Name = "UNIONRITE",
            Title = "Union Rite",
            Description = "When you fuse your dead with Grave Union, every ally gains a ward worth 25% of the Soul Force you fuse.",
            NodeType = "Milestone",
            Side = "Gravecaller",
            Cluster = "Threads",
            Perks = {
                UnionRite = 25
            },
            Position = Vector2.new(576, 579),
            Links = { "SWTHW1", "T4P" }
        },
        T4P = {
            Name = "COMMAND",
            Title = "Commanding Echo",
            Description = "When you Imbue yourself, your next command strikes twice, and your dead mend 10% of their Soul Force.",
            NodeType = "Milestone",
            Side = "Gravecaller",
            Cluster = "Threads",
            Perks = {
                CommandingEcho = 1
            },
            Position = Vector2.new(685, 772),
            Links = { "T3P" }
        },
        SWWFG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "SWF24", "SWF33", "SWL2", "SWWFW1" }
        },
        SWWFW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(-1, 626),
            Links = { "PRO6", "SWF34", "SWF35", "SWWFG" }
        },
        SWWFW2 = {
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
            Links = { "SWF34", "SWF36", "SWF5" }
        },
        SWWFW3 = {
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
            Links = { "PRO6", "SWF36", "SWF37", "SWWFX" }
        },
        SWWFW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-280, 795),
            Links = { "SWF35", "SWF37", "SWF6" }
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
            Links = { "SWF5", "SWF6", "SWWFW1", "SWWFW3" }
        },
        SWWFX = {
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
            Links = { "SWWFW3" }
        },
        SWTPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "SWF26", "SWF33", "SWL1", "SWTPW1" }
        },
        SWTPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "SWTPC", "SWTPG" }
        },
        SWTPW2 = {
            Name = "SOUL",
            Title = "Soul Step",
            Description = "In Flow, your summons deal 8% more damage",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSummon = 8
            },
            Position = Vector2.new(-742, 605),
            Links = { "SWF32", "SWTPW3" }
        },
        SWTPW3 = {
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
            Links = { "RHY5", "SWTPW2", "SWTPW4" }
        },
        SWTPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "SWTPW3" }
        },
        SWTPC = {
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
            Links = { "SWF32", "SWTPW1" }
        },
        RHY5 = {
            Name = "THREAD",
            Title = "Soul Crest",
            Description = "Each Peak adds a Soul Chain to your last target",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakChain = 1
            },
            Position = Vector2.new(-567, 951),
            Links = { "SWTPW3" }
        },
        SWL1 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "SWF25", "SWGSG", "SWTPG" }
        },
        SWL2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "SWF23", "SWTHG", "SWWFG" }
        },
        SWRK = {
            Name = "KNELL",
            Title = "Death Knell",
            Description = "Rend hits an enemy holding 3 or more of your Soul Chains a second time for half. Rend costs 10 more mana.",
            NodeType = "Keystone",
            Side = "Jailer",
            Cluster = "Hub",
            Grants = {
                Upgrade = "DeathKnell"
            },
            RequiresSide = {
                Side = "Jailer",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "SWI0", "SWI1" }
        },
        SWKK = {
            Name = "GRAVELORD",
            Title = "Grave Lord",
            Description = "Empower works at full strength on your mega minion, and Grave Union lasts 3 more turns. Grave Union costs 10 more mana.",
            NodeType = "Keystone",
            Side = "Gravecaller",
            Cluster = "Hub",
            Grants = {
                Upgrade = "GraveLord"
            },
            RequiresSide = {
                Side = "Gravecaller",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "SWI2", "SWI3" }
        },
        SWF1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(455, -657),
            Links = { "DEF7", "SWBWW2" }
        },
        SWF2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(640, -447),
            Links = { "DEF7", "SWBWW4" }
        },
        SWF3 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Jailer",
            Cluster = "Shackles",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "OFF7", "SWGSW2" }
        },
        SWF4 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Jailer",
            Cluster = "Shackles",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "OFF7", "SWGSW4" }
        },
        SWF5 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(143, 789),
            Links = { "PRO6", "SWWFW2" }
        },
        SWF6 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-140, 772),
            Links = { "PRO6", "SWWFW4" }
        },
        SWF7 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(99, -410),
            Links = { "SWBWG", "SWCHG" }
        },
        SWF8 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "SWBWG", "SWI2" }
        },
        SWF9 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "SWBWG", "SWSNG" }
        },
        SWF10 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(557, -738),
            Links = { "SWBWS", "SWBWW2" }
        },
        SWF11 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "SWBWS", "SWBWW4" }
        },
        SWF12 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(365, -568),
            Links = { "SWBWW1", "SWBWW2" }
        },
        SWF13 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Vanguard",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(563, -349),
            Links = { "SWBWW1", "SWBWW4" }
        },
        SWF14 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Jailer",
            Cluster = "Rupture",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(0, -328),
            Links = { "SWCHG", "SWI1" }
        },
        SWF15 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Jailer",
            Cluster = "Rupture",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-13, -856),
            Links = { "SWCHW2", "T3U" }
        },
        SWF16 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Jailer",
            Cluster = "Shackles",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-390, -161),
            Links = { "SWGSG", "SWHNG" }
        },
        SWF17 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Jailer",
            Cluster = "Shackles",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "SWGSG", "SWI0" }
        },
        SWF18 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Jailer",
            Cluster = "Shackles",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-695, 113),
            Links = { "SWGSW1", "SWGSW2" }
        },
        SWF19 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Jailer",
            Cluster = "Shackles",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-702, -112),
            Links = { "SWGSW1", "SWGSW4" }
        },
        SWF20 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Jailer",
            Cluster = "Links",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-539, -405),
            Links = { "SWHNW1", "SWHNW2" }
        },
        SWF21 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Gravecaller",
            Cluster = "Volley",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "SWI2", "SWSNG" }
        },
        SWF22 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Threads",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(247, 211),
            Links = { "SWI3", "SWTHG" }
        },
        SWF23 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "SWI4", "SWL2" }
        },
        SWF24 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "SWI4", "SWWFG" }
        },
        SWF25 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "SWI5", "SWL1" }
        },
        SWF26 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "SWI5", "SWTPG" }
        },
        SWF27 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Gravecaller",
            Cluster = "Volley",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(699, -114),
            Links = { "SWSNW1", "SWSNW2" }
        },
        SWF28 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Gravecaller",
            Cluster = "Volley",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(699, 114),
            Links = { "SWSNW1", "SWSNW4" }
        },
        SWF29 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Gravecaller",
            Cluster = "Volley",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(878, -112),
            Links = { "SWSNW2", "T2P" }
        },
        SWF30 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Gravecaller",
            Cluster = "Volley",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(878, 112),
            Links = { "SWSNW4", "T2P" }
        },
        SWF31 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Gravecaller",
            Cluster = "Threads",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "SWTHW1", "SWTHW2" }
        },
        SWF32 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "SWTPC", "SWTPW2" }
        },
        SWF33 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "SWTPG", "SWWFG" }
        },
        SWF34 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(144, 663),
            Links = { "SWWFW1", "SWWFW2" }
        },
        SWF35 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-149, 647),
            Links = { "SWWFW1", "SWWFW4" }
        },
        SWF36 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(124, 918),
            Links = { "SWWFW2", "SWWFW3" }
        },
        SWF37 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-135, 901),
            Links = { "SWWFW3", "SWWFW4" }
        }
    }
};
-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Inferno", "Hearthward" },
    StartLinks = { "DVI0", "DVI1", "DVI2", "DVI3", "DVI4", "DVI5" },
    Nodes = {
        DVI0 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "DVF3", "DVFK", "DVI1", "DVI5", "DVSWG", "Start" }
        },
        DVI1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "DVF23", "DVFK", "DVI0", "DVI2", "Start" }
        },
        DVI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "DVF13", "DVF18", "DVHK", "DVI1", "DVI3", "Start" }
        },
        DVI3 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(171, 99),
            Links = { "DVF9", "DVHK", "DVHTG", "DVI2", "DVI4", "Start" }
        },
        DVI4 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "DVF25", "DVF26", "DVI3", "DVI5", "Start" }
        },
        DVI5 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-171, 99),
            Links = { "DVF27", "DVF28", "DVI0", "DVI4", "Start" }
        },
        DVBRG = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Inferno",
            Cluster = "Brand",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "DVBRW1", "DVF3", "DVF4", "DVL1" }
        },
        DVBRW1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Inferno",
            Cluster = "Brand",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "DVBRG", "DVF5", "DVF6", "T2U" }
        },
        DVBRW2 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Inferno",
            Cluster = "Brand",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-792, 223),
            Links = { "DVF5", "DVF7", "T2U" }
        },
        T1U = {
            Name = "SPARK",
            Title = "First Spark",
            Description = "Hex Jab adds 2 Witchburn instead of 1 to a target that isn\'t burning.",
            NodeType = "Special",
            Side = "Inferno",
            Cluster = "Brand",
            Grants = {
                Upgrade = "FirstSpark"
            },
            Position = Vector2.new(-1017, 21),
            Links = { "DVBRX", "DVF7", "DVF8", "T2U" }
        },
        DVBRW4 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Inferno",
            Cluster = "Brand",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-809, -214),
            Links = { "DVF6", "DVF8", "T2U" }
        },
        T2U = {
            Name = "WILDFIRE",
            Title = "Wildfire",
            Description = "Witchbrand leaps when its target already had 2 Witchburn instead of 3, and the leap adds 2.",
            NodeType = "Milestone",
            Side = "Inferno",
            Cluster = "Brand",
            Grants = {
                Upgrade = "Wildfire"
            },
            Position = Vector2.new(-795, 4),
            Links = { "DVBRW1", "DVBRW2", "DVBRW4", "T1U" }
        },
        DVBRX = {
            Name = "WILDFIRE",
            Title = "Forest Fire",
            Description = "When Witchbrand leaps, it also reaches every other enemy that\'s already burning.",
            NodeType = "Milestone",
            Side = "Inferno",
            Cluster = "Brand",
            Grants = {
                Upgrade = "ForestFire"
            },
            Position = Vector2.new(-974, 248),
            Links = { "T1U" }
        },
        DVSWG = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Inferno",
            Cluster = "Sweep",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "DVF4", "DVHXG", "DVI0", "DVSWW1" }
        },
        DVSWW1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Inferno",
            Cluster = "Sweep",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-402, -457),
            Links = { "DVF29", "DVSWG", "DVSWW4", "T3U" }
        },
        DVSWW2 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Inferno",
            Cluster = "Sweep",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-685, -423),
            Links = { "DVF29", "OFF7" }
        },
        OFF7 = {
            Name = "WITCH",
            Title = "Witchfire",
            Description = "Witchburn you put on enemies deals 10% more damage",
            NodeType = "Special",
            Side = "Inferno",
            Cluster = "Sweep",
            Perks = {
                WitchburnPower = 10
            },
            Position = Vector2.new(-847, -400),
            Links = { "DVSWW2" }
        },
        DVSWW4 = {
            Name = "FIST",
            Title = "Bonebreaker",
            Description = "+6% critical damage",
            Side = "Inferno",
            Cluster = "Sweep",
            Stats = {
                CritDamage = 6
            },
            Position = Vector2.new(-417, -645),
            Links = { "DVSWW1" }
        },
        T3U = {
            Name = "BONFIRE",
            Title = "Bonfire",
            Description = "Pyre Sweep adds 2 Witchburn instead of 1 to enemies that are already burning.",
            NodeType = "Milestone",
            Side = "Inferno",
            Cluster = "Sweep",
            Grants = {
                Upgrade = "Bonfire"
            },
            Position = Vector2.new(-576, -579),
            Links = { "DVSWW1", "DVSWX" }
        },
        DVSWX = {
            Name = "BONFIRE",
            Title = "Fan the Flames",
            Description = "If Pyre Sweep hits 3 or more burning enemies, its cooldown is 1 turn shorter.",
            NodeType = "Milestone",
            Side = "Inferno",
            Cluster = "Sweep",
            Grants = {
                Upgrade = "FanTheFlames"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T3U" }
        },
        DVHXG = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Inferno",
            Cluster = "Hexfire",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-112, -426),
            Links = { "DVF12", "DVF23", "DVHXW1", "DVSWG" }
        },
        DVHXW1 = {
            Name = "FIST",
            Title = "Hard Knuckles",
            Description = "+2% critical damage",
            Side = "Inferno",
            Cluster = "Hexfire",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(18, -577),
            Links = { "DVHXG", "T4U" }
        },
        DVHXW2 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Inferno",
            Cluster = "Hexfire",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "DVF24", "DVHXW3" }
        },
        DVHXW3 = {
            Name = "BRIGHT",
            Title = "Flare",
            Description = "In Hexflame, your critical hits add 1 Witchburn.",
            NodeType = "Special",
            Side = "Inferno",
            Cluster = "Hexfire",
            Grants = {
                Passive = "DevourFlare"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "DVHXW2", "DVHXW4", "DVHXX" }
        },
        DVHXW4 = {
            Name = "CRIT",
            Title = "Honed Edge",
            Description = "+3% critical chance",
            Side = "Inferno",
            Cluster = "Hexfire",
            Stats = {
                CritChance = 3
            },
            Position = Vector2.new(160, -1086),
            Links = { "DVHXW3" }
        },
        T4U = {
            Name = "BRIGHT",
            Title = "Burn Bright",
            Description = "Hexflame gives 8% more damage for each stack on you instead of 6%.",
            NodeType = "Milestone",
            Side = "Inferno",
            Cluster = "Hexfire",
            Grants = {
                Upgrade = "BurnBright"
            },
            Position = Vector2.new(-88, -711),
            Links = { "DVF24", "DVHXW1" }
        },
        DVHXX = {
            Name = "BRIGHT",
            Title = "Fever Pitch",
            Description = "In Hexflame, gain 5 mana at the start of your turn.",
            NodeType = "Milestone",
            Side = "Inferno",
            Cluster = "Hexfire",
            Grants = {
                Passive = "FeverPitch"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "DVHXW3" }
        },
        DVFTG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Feast",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "DVF11", "DVF12", "DVF13", "DVFTW1" }
        },
        DVFTW1 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Hearthward",
            Cluster = "Feast",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(447, -443),
            Links = { "DVF14", "DVF15", "DVFTG", "T3P" }
        },
        DVFTW2 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Hearthward",
            Cluster = "Feast",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(363, -765),
            Links = { "DVF1", "DVF14", "DVF16" }
        },
        DEF7 = {
            Name = "DEVOUR",
            Title = "Hearthfire",
            Description = "Devour the Flame heals 10% more",
            NodeType = "Special",
            Side = "Hearthward",
            Cluster = "Feast",
            Perks = {
                DevourHeal = 10
            },
            Position = Vector2.new(744, -698),
            Links = { "DVF1", "DVF2", "T1P", "T3P" }
        },
        DVFTW4 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Hearthward",
            Cluster = "Feast",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(759, -369),
            Links = { "DVF15", "DVF17", "DVF2" }
        },
        T3P = {
            Name = "COALS",
            Title = "Live Coals",
            Description = "Devour the Flame leaves 1 Witchburn on each enemy it draws from.",
            NodeType = "Milestone",
            Side = "Hearthward",
            Cluster = "Feast",
            Grants = {
                Passive = "LiveCoals"
            },
            Position = Vector2.new(597, -596),
            Links = { "DEF7", "DVF16", "DVF17", "DVFTW1" }
        },
        T1P = {
            Name = "SMOULDER",
            Title = "Smoulder",
            Description = "Witchburn you put on enemies lasts 1 turn longer.",
            NodeType = "Milestone",
            Side = "Hearthward",
            Cluster = "Feast",
            Grants = {
                Passive = "Smoulder"
            },
            Position = Vector2.new(877, -509),
            Links = { "DEF7" }
        },
        DVHTG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Hearth",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "DVCNG", "DVF11", "DVF18", "DVHTW1", "DVI3" }
        },
        DVHTW1 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Hearthward",
            Cluster = "Hearth",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "DVF19", "DVF20", "DVHTG", "DVHTW3" }
        },
        DVHTW2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Hearth",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "DVF19", "DVF21" }
        },
        DVHTW3 = {
            Name = "ASHEN",
            Title = "Banked Fire",
            Description = "Kindle lasts 3 turns instead of 2.",
            NodeType = "Special",
            Side = "Hearthward",
            Cluster = "Hearth",
            Grants = {
                Upgrade = "BankedFire"
            },
            Position = Vector2.new(787, 0),
            Links = { "DVHTW1", "T2P" }
        },
        DVHTW4 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Hearthward",
            Cluster = "Hearth",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(789, 232),
            Links = { "DVF20", "DVF22" }
        },
        T2P = {
            Name = "ASHEN",
            Title = "Ashen Hide",
            Description = "Kindle cuts the damage you take by 25% instead of 15%.",
            NodeType = "Milestone",
            Side = "Hearthward",
            Cluster = "Hearth",
            Grants = {
                Passive = "AshenHide"
            },
            Position = Vector2.new(1002, 0),
            Links = { "DVF21", "DVF22", "DVHTW3", "DVHTX" }
        },
        DVHTX = {
            Name = "ASHEN",
            Title = "Hearthguard",
            Description = "Enemies that hit you while you\'re Kindled catch 2 Witchburn instead of 1.",
            NodeType = "Milestone",
            Side = "Hearthward",
            Cluster = "Hearth",
            Grants = {
                Upgrade = "Hearthguard"
            },
            Position = Vector2.new(1043, 193),
            Links = { "T2P" }
        },
        DVCNG = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Hearthward",
            Cluster = "Cinder",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(322, 322),
            Links = { "DVCNW1", "DVF9", "DVHTG", "DVL2" }
        },
        DVCNW1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Cinder",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "DVCNG", "DVCNW4", "DVF10", "T4P" }
        },
        DVCNW2 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Hearthward",
            Cluster = "Cinder",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(685, 423),
            Links = { "DVCNW3", "DVF10" }
        },
        DVCNW3 = {
            Name = "ASH",
            Title = "Fireproof",
            Description = "Your own Witchburn in Hexflame deals 15% less damage to you",
            NodeType = "Special",
            Side = "Hearthward",
            Cluster = "Cinder",
            Perks = {
                SelfBurnCut = 15
            },
            Position = Vector2.new(847, 400),
            Links = { "DVCNW2" }
        },
        DVCNW4 = {
            Name = "FAITH",
            Title = "Zealous Faith",
            Description = "+3 Faith",
            Side = "Hearthward",
            Cluster = "Cinder",
            Bonuses = {
                Faith = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "DVCNW1" }
        },
        T4P = {
            Name = "PYREWARD",
            Title = "Pyrewarden",
            Description = "In Hexflame, your self-burn stops climbing at 3 stacks instead of 5.",
            NodeType = "Milestone",
            Side = "Hearthward",
            Cluster = "Cinder",
            Grants = {
                Passive = "Pyrewarden"
            },
            Position = Vector2.new(576, 579),
            Links = { "DVCNW1", "DVCNX" }
        },
        DVCNX = {
            Name = "PYREWARD",
            Title = "Cooling Ash",
            Description = "When Hexflame ends, you heal 10% of your max health.",
            NodeType = "Milestone",
            Side = "Hearthward",
            Cluster = "Cinder",
            Grants = {
                Passive = "CoolingAsh"
            },
            Position = Vector2.new(685, 772),
            Links = { "T4P" }
        },
        DVWFG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "DVF26", "DVF31", "DVL2", "DVWFW1" }
        },
        DVWFW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(2, 604),
            Links = { "DVF32", "DVF33", "DVWFG", "PRO6" }
        },
        DVWFW2 = {
            Name = "PURSE",
            Title = "Pyre Tithe",
            Description = "Each card you burn heals you 5% of your max health and gives 15 gold.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                PyreTithe = 5,
                PyreGold = 15
            },
            Position = Vector2.new(214, 809),
            Links = { "DVF32", "DVF34", "PRO6" }
        },
        DVWFW3 = {
            Name = "EYE",
            Title = "Keen Eye",
            Description = "The first boon draft after every other camp always has a Rare or better card.",
            NodeType = "Special",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                CampRare = 1
            },
            Position = Vector2.new(-21, 1017),
            Links = { "DVF34", "DVF35", "DVWFX", "PRO6" }
        },
        DVWFW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-223, 792),
            Links = { "DVF33", "DVF35", "PRO6" }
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
            Position = Vector2.new(-4, 795),
            Links = { "DVWFW1", "DVWFW2", "DVWFW3", "DVWFW4" }
        },
        DVWFX = {
            Name = "ASH",
            Title = "Ash Reading",
            Description = "When you burn a card, a new card takes its place, with a 20% chance to be one rarity higher.",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                AshReading = 20
            },
            Position = Vector2.new(-248, 974),
            Links = { "DVWFW3" }
        },
        DVTPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "DVF28", "DVF31", "DVL1", "DVTPW1" }
        },
        DVTPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "DVTPC", "DVTPG" }
        },
        DVTPW2 = {
            Name = "WITCH",
            Title = "Ember Step",
            Description = "In Flow, +6% damage to burning enemies",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowBurning = 6
            },
            Position = Vector2.new(-742, 605),
            Links = { "DVF30", "DVTPW3" }
        },
        DVTPW3 = {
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
            Links = { "DVTPW2", "DVTPW4", "RHY5" }
        },
        DVTPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "DVTPW3" }
        },
        DVTPC = {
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
            Links = { "DVF30", "DVTPW1" }
        },
        RHY5 = {
            Name = "ASH",
            Title = "Ember Crest",
            Description = "Each Peak adds 1 Witchburn to every burning enemy",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakBurn = 1
            },
            Position = Vector2.new(-567, 951),
            Links = { "DVTPW3" }
        },
        DVL1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "DVBRG", "DVF27", "DVTPG" }
        },
        DVL2 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "DVCNG", "DVF25", "DVWFG" }
        },
        DVFK = {
            Name = "INFERNO",
            Title = "Immolation",
            Description = "In Hexflame, your self-burn climbs by 2 each turn, and Witchburn you put on enemies adds 2 more stacks instead of 1.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Inferno",
            Cluster = "Hub",
            Grants = {
                Passive = "Immolation"
            },
            RequiresSide = {
                Side = "Inferno",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "DVI0", "DVI1" }
        },
        DVHK = {
            Name = "HEARTHWARD",
            Title = "Witchhide",
            Description = "Enemies that hit you catch 1 Witchburn. Hits from enemies that aren\'t burning deal 10% more to you.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Hearthward",
            Cluster = "Hub",
            Grants = {
                Passive = "Witchhide"
            },
            RequiresSide = {
                Side = "Hearthward",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "DVI2", "DVI3" }
        },
        DVF1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Feast",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(557, -738),
            Links = { "DEF7", "DVFTW2" }
        },
        DVF2 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Hearthward",
            Cluster = "Feast",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "DEF7", "DVFTW4" }
        },
        DVF3 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Inferno",
            Cluster = "Brand",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "DVBRG", "DVI0" }
        },
        DVF4 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Inferno",
            Cluster = "Brand",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "DVBRG", "DVSWG" }
        },
        DVF5 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Inferno",
            Cluster = "Brand",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-695, 113),
            Links = { "DVBRW1", "DVBRW2" }
        },
        DVF6 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Inferno",
            Cluster = "Brand",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-702, -112),
            Links = { "DVBRW1", "DVBRW4" }
        },
        DVF7 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Inferno",
            Cluster = "Brand",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "DVBRW2", "T1U" }
        },
        DVF8 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Inferno",
            Cluster = "Brand",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "DVBRW4", "T1U" }
        },
        DVF9 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Hearthward",
            Cluster = "Cinder",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(247, 211),
            Links = { "DVCNG", "DVI3" }
        },
        DVF10 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Cinder",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "DVCNW1", "DVCNW2" }
        },
        DVF11 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Hearthward",
            Cluster = "Feast",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "DVFTG", "DVHTG" }
        },
        DVF12 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Hearthward",
            Cluster = "Feast",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(99, -410),
            Links = { "DVFTG", "DVHXG" }
        },
        DVF13 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Feast",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "DVFTG", "DVI2" }
        },
        DVF14 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Hearthward",
            Cluster = "Feast",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(365, -568),
            Links = { "DVFTW1", "DVFTW2" }
        },
        DVF15 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Hearthward",
            Cluster = "Feast",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(563, -349),
            Links = { "DVFTW1", "DVFTW4" }
        },
        DVF16 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Hearthward",
            Cluster = "Feast",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(455, -657),
            Links = { "DVFTW2", "T3P" }
        },
        DVF17 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Feast",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(640, -447),
            Links = { "DVFTW4", "T3P" }
        },
        DVF18 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Hearth",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "DVHTG", "DVI2" }
        },
        DVF19 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Hearthward",
            Cluster = "Hearth",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(699, -114),
            Links = { "DVHTW1", "DVHTW2" }
        },
        DVF20 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Hearth",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(699, 114),
            Links = { "DVHTW1", "DVHTW4" }
        },
        DVF21 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Hearthward",
            Cluster = "Hearth",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(878, -112),
            Links = { "DVHTW2", "T2P" }
        },
        DVF22 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Hearthward",
            Cluster = "Hearth",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(878, 112),
            Links = { "DVHTW4", "T2P" }
        },
        DVF23 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Inferno",
            Cluster = "Hexfire",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(0, -328),
            Links = { "DVHXG", "DVI1" }
        },
        DVF24 = {
            Name = "FIST",
            Title = "Hard Knuckles",
            Description = "+2% critical damage",
            Side = "Inferno",
            Cluster = "Hexfire",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-13, -856),
            Links = { "DVHXW2", "T4U" }
        },
        DVF25 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "DVI4", "DVL2" }
        },
        DVF26 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "DVI4", "DVWFG" }
        },
        DVF27 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "DVI5", "DVL1" }
        },
        DVF28 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "DVI5", "DVTPG" }
        },
        DVF29 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Inferno",
            Cluster = "Sweep",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-539, -405),
            Links = { "DVSWW1", "DVSWW2" }
        },
        DVF30 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "DVTPC", "DVTPW2" }
        },
        DVF31 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "DVTPG", "DVWFG" }
        },
        DVF32 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(112, 702),
            Links = { "DVWFW1", "DVWFW2" }
        },
        DVF33 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-113, 695),
            Links = { "DVWFW1", "DVWFW4" }
        },
        DVF34 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(98, 903),
            Links = { "DVWFW2", "DVWFW3" }
        },
        DVF35 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-116, 890),
            Links = { "DVWFW3", "DVWFW4" }
        }
    }
};
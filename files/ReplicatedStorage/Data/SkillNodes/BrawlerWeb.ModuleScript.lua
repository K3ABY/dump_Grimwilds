-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Slugger", "Ironjaw" },
    StartLinks = { "BRI0", "BRI1", "BRI2", "BRI3", "BRI4", "BRI5" },
    Nodes = {
        BRI0 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "BRF2", "BRHVG", "BRI1", "BRI5", "BRSK", "Start" }
        },
        BRI1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "BRF14", "BRI0", "BRI2", "BRSK", "Start" }
        },
        BRI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "BRF15", "BRF7", "BRI1", "BRI3", "BRIK", "Start" }
        },
        BRI3 = {
            Name = "DODGE",
            Title = "Slip",
            Description = "+1% dodge chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "BRCHG", "BRF16", "BRI2", "BRI4", "BRIK", "Start" }
        },
        BRI4 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "BRF17", "BRF18", "BRI3", "BRI5", "Start" }
        },
        BRI5 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-171, 99),
            Links = { "BRF19", "BRF20", "BRI0", "BRI4", "Start" }
        },
        BRCBG = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slugger",
            Cluster = "Combo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "BRCBW1", "BRF1", "BRF2", "BRL1" }
        },
        BRCBW1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slugger",
            Cluster = "Combo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-603, 2),
            Links = { "BRCBG", "BRF3", "BRF4", "T1U" }
        },
        BRCBW2 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Slugger",
            Cluster = "Combo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-793, 225),
            Links = { "BRF3", "BRF5", "T1U" }
        },
        OFF7 = {
            Name = "WARM",
            Title = "Warmed Up",
            Description = "Start each fight with 1 Momentum",
            NodeType = "Special",
            Side = "Slugger",
            Cluster = "Combo",
            Perks = {
                StartMomentum = 1
            },
            Position = Vector2.new(-1019, 23),
            Links = { "BRCBX", "BRF5", "BRF6", "T1U" }
        },
        BRCBW4 = {
            Name = "ONETWO",
            Title = "Set Up",
            Description = "When a Jab lands, your next Haymaker or Uppercut on that enemy deals 15% more.",
            NodeType = "Special",
            Side = "Slugger",
            Cluster = "Combo",
            Grants = {
                Passive = "BrawlSetUp"
            },
            Position = Vector2.new(-809, -225),
            Links = { "BRF4", "BRF6", "T1U" }
        },
        T1U = {
            Name = "ONETWO",
            Title = "One-Two",
            Description = "Jab builds 2 Momentum instead of 1.",
            NodeType = "Milestone",
            Side = "Slugger",
            Cluster = "Combo",
            Grants = {
                Upgrade = "OneTwo"
            },
            Position = Vector2.new(-795, 5),
            Links = { "BRCBW1", "BRCBW2", "BRCBW4", "OFF7" }
        },
        BRCBX = {
            Name = "FIST",
            Title = "Pressure",
            Description = "While you hold 3 or more Momentum, Jab can\'t be dodged.",
            NodeType = "Milestone",
            Side = "Slugger",
            Cluster = "Combo",
            Grants = {
                Passive = "BrawlPressure"
            },
            Position = Vector2.new(-974, 250),
            Links = { "OFF7" }
        },
        BRHVG = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Slugger",
            Cluster = "Heavy",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "BRF1", "BRHVW1", "BRI0", "BRRMG" }
        },
        BRHVW1 = {
            Name = "FIST",
            Title = "Hard Knuckles",
            Description = "+2% critical damage",
            Side = "Slugger",
            Cluster = "Heavy",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-402, -457),
            Links = { "BRF13", "BRHVG", "BRHVW4", "T4P" }
        },
        BRHVW2 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slugger",
            Cluster = "Heavy",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-685, -423),
            Links = { "BRF13", "BRHVW3" }
        },
        BRHVW3 = {
            Name = "FIST",
            Title = "Wind Up",
            Description = "Focusing builds 2 Momentum",
            NodeType = "Special",
            Side = "Slugger",
            Cluster = "Heavy",
            Perks = {
                FocusMomentum = 2
            },
            Position = Vector2.new(-847, -400),
            Links = { "BRHVW2" }
        },
        BRHVW4 = {
            Name = "CRIT",
            Title = "Honed Edge",
            Description = "+3% critical chance",
            Side = "Slugger",
            Cluster = "Heavy",
            Stats = {
                CritChance = 3
            },
            Position = Vector2.new(-417, -645),
            Links = { "BRHVW1" }
        },
        T4P = {
            Name = "UNSTOP",
            Title = "Unstoppable",
            Description = "Momentum can build to 7 instead of 5 (8 while Limitless), so a Limitless Haymaker can hit for 27.",
            NodeType = "Milestone",
            Side = "Slugger",
            Cluster = "Heavy",
            Grants = {
                Passive = "Unstoppable"
            },
            Position = Vector2.new(-576, -579),
            Links = { "BRHVW1", "BRHVX" }
        },
        BRHVX = {
            Name = "UNSTOP",
            Title = "Wrecking Ball",
            Description = "A Haymaker that spends 5 or more Momentum leaves the target Sundered for 2 turns.",
            NodeType = "Milestone",
            Side = "Slugger",
            Cluster = "Heavy",
            Grants = {
                Passive = "BrawlWreckingBall"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T4P" }
        },
        BRRMG = {
            Name = "FIST",
            Title = "Hard Knuckles",
            Description = "+2% critical damage",
            Side = "Slugger",
            Cluster = "Rumble",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-112, -426),
            Links = { "BRF14", "BRF22", "BRHVG", "BRRMW1" }
        },
        BRRMW1 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slugger",
            Cluster = "Rumble",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(18, -577),
            Links = { "BRRMG", "T3U" }
        },
        BRRMW2 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slugger",
            Cluster = "Rumble",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "BRF23", "BRRMW3" }
        },
        BRRMW3 = {
            Name = "AFTER",
            Title = "Groundswell",
            Description = "Ground Pound deals 8% more for each enemy it hits, up to 32%.",
            NodeType = "Special",
            Side = "Slugger",
            Cluster = "Rumble",
            Grants = {
                Passive = "BrawlGroundswell"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "BRRMW2", "BRRMW4", "T3P" }
        },
        BRRMW4 = {
            Name = "FIST",
            Title = "Bonebreaker",
            Description = "+6% critical damage",
            Side = "Slugger",
            Cluster = "Rumble",
            Stats = {
                CritDamage = 6
            },
            Position = Vector2.new(160, -1086),
            Links = { "BRRMW3" }
        },
        T3U = {
            Name = "AFTER",
            Title = "Aftershock",
            Description = "Ground Pound also leaves every enemy it hits Weak for their next turn.",
            NodeType = "Milestone",
            Side = "Slugger",
            Cluster = "Rumble",
            Grants = {
                Upgrade = "Aftershock"
            },
            Position = Vector2.new(-88, -711),
            Links = { "BRF23", "BRRMW1" }
        },
        T3P = {
            Name = "ADREN",
            Title = "Adrenaline",
            Description = "When your attack finishes an enemy, gain 2 Momentum and 5 mana.",
            NodeType = "Milestone",
            Side = "Slugger",
            Cluster = "Rumble",
            Grants = {
                Passive = "Adrenaline"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "BRRMW3" }
        },
        BRSLG = {
            Name = "DODGE",
            Title = "Slip",
            Description = "+1% dodge chance",
            Side = "Ironjaw",
            Cluster = "Slip",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "BRF15", "BRF22", "BRF8", "BRSLW1" }
        },
        BRSLW1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Ironjaw",
            Cluster = "Slip",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(447, -443),
            Links = { "BRF24", "BRF25", "BRSLG", "T2U" }
        },
        BRSLW2 = {
            Name = "DODGE",
            Title = "Slip",
            Description = "+1% dodge chance",
            Side = "Ironjaw",
            Cluster = "Slip",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(363, -765),
            Links = { "BRF24", "BRF26", "BRF27" }
        },
        DEF7 = {
            Name = "COUNTER",
            Title = "Hard Counter",
            Description = "Slip Counter hits back for 3 more damage",
            NodeType = "Special",
            Side = "Ironjaw",
            Cluster = "Slip",
            Perks = {
                CounterDamage = 3
            },
            Position = Vector2.new(744, -698),
            Links = { "BRF26", "BRF28", "BRSLX", "T2U" }
        },
        BRSLW4 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Ironjaw",
            Cluster = "Slip",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(759, -369),
            Links = { "BRF25", "BRF28", "BRF29" }
        },
        T2U = {
            Name = "ROPE",
            Title = "Rope-a-Dope",
            Description = "Slip Counter cuts and answers the first two attacks aimed at you, not just the first.",
            NodeType = "Milestone",
            Side = "Ironjaw",
            Cluster = "Slip",
            Grants = {
                Upgrade = "RopeADope"
            },
            Position = Vector2.new(597, -596),
            Links = { "BRF27", "BRF29", "BRSLW1", "DEF7" }
        },
        BRSLX = {
            Name = "COUNTER",
            Title = "Make Them Pay",
            Description = "Slip Counter\'s counter also Dazes the attacker.",
            NodeType = "Milestone",
            Side = "Ironjaw",
            Cluster = "Slip",
            Grants = {
                Upgrade = "MakeThemPay"
            },
            Position = Vector2.new(877, -509),
            Links = { "DEF7" }
        },
        BRCHG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Ironjaw",
            Cluster = "Chin",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "BRCHW1", "BRF7", "BRF8", "BRI3", "BRLRG" }
        },
        BRCHW1 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Ironjaw",
            Cluster = "Chin",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(604, 0),
            Links = { "BRCHG", "BRCHW3", "BRF10", "BRF9" }
        },
        BRCHW2 = {
            Name = "BLOCK",
            Title = "Forearm Guard",
            Description = "+1% block chance",
            Side = "Ironjaw",
            Cluster = "Chin",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(789, -230),
            Links = { "BRF11", "BRF9" }
        },
        BRCHW3 = {
            Name = "GUARD",
            Title = "Covered Up",
            Description = "While you Guard, blocks stop an extra 10% of the damage",
            Side = "Ironjaw",
            Cluster = "Chin",
            Perks = {
                GuardBlock = 10
            },
            Position = Vector2.new(789, 0),
            Links = { "BRCHW1", "T2P" }
        },
        BRCHW4 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Ironjaw",
            Cluster = "Chin",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(789, 230),
            Links = { "BRF10", "BRF12" }
        },
        T2P = {
            Name = "CHIN",
            Title = "Iron Chin",
            Description = "While you have 3 or more Momentum, you take 10% less damage.",
            NodeType = "Milestone",
            Side = "Ironjaw",
            Cluster = "Chin",
            Grants = {
                Passive = "IronChin"
            },
            Position = Vector2.new(1001, 0),
            Links = { "BRCHW3", "BRF11", "BRF12", "T1P" }
        },
        T1P = {
            Name = "GRUDGE",
            Title = "Grudge",
            Description = "Once between camps, when a hit drops you below half health, gain 3 Momentum.",
            NodeType = "Milestone",
            Side = "Ironjaw",
            Cluster = "Chin",
            Grants = {
                Passive = "Grudge"
            },
            Position = Vector2.new(1043, 193),
            Links = { "T2P" }
        },
        BRLRG = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Ironjaw",
            Cluster = "Last Round",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(322, 322),
            Links = { "BRCHG", "BRF16", "BRL2", "BRLRW1" }
        },
        BRLRW1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Ironjaw",
            Cluster = "Last Round",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "BRF21", "BRLRG", "BRLRW4", "T4U" }
        },
        BRLRW2 = {
            Name = "BLOCK",
            Title = "Forearm Guard",
            Description = "+1% block chance",
            Side = "Ironjaw",
            Cluster = "Last Round",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(685, 423),
            Links = { "BRF21", "BRLRW3" }
        },
        BRLRW3 = {
            Name = "WARM",
            Title = "Stay Loose",
            Description = "Guarding or Focusing doesn\'t cost you your Momentum",
            NodeType = "Special",
            Side = "Ironjaw",
            Cluster = "Last Round",
            Perks = {
                KeepMomentum = 1
            },
            Position = Vector2.new(847, 400),
            Links = { "BRLRW2" }
        },
        BRLRW4 = {
            Name = "CON",
            Title = "Iron Constitution",
            Description = "+3 Constitution",
            Side = "Ironjaw",
            Cluster = "Last Round",
            Bonuses = {
                Constitution = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "BRLRW1" }
        },
        T4U = {
            Name = "OVERTIME",
            Title = "Overtime",
            Description = "Limitless lasts 1 more turn, and you keep the extra Momentum stack when it ends.",
            NodeType = "Milestone",
            Side = "Ironjaw",
            Cluster = "Last Round",
            Grants = {
                Upgrade = "Overtime"
            },
            Position = Vector2.new(576, 579),
            Links = { "BRLRW1", "BRLRX" }
        },
        BRLRX = {
            Name = "OVERTIME",
            Title = "Answer the Bell",
            Description = "Limitbreaker also readies Slip Counter.",
            NodeType = "Milestone",
            Side = "Ironjaw",
            Cluster = "Last Round",
            Grants = {
                Upgrade = "AnswerTheBell"
            },
            Position = Vector2.new(685, 772),
            Links = { "T4U" }
        },
        BRWFG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "BRF18", "BRF31", "BRL2", "BRWFW1" }
        },
        BRWFW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(2, 604),
            Links = { "BRF32", "BRF33", "BRWFG", "PRO6" }
        },
        BRWFW2 = {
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
            Links = { "BRF32", "BRF34", "PRO6" }
        },
        BRWFW3 = {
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
            Links = { "BRF34", "BRF35", "BRWFX", "PRO6" }
        },
        BRWFW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-223, 792),
            Links = { "BRF33", "BRF35", "PRO6" }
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
            Links = { "BRWFW1", "BRWFW2", "BRWFW3", "BRWFW4" }
        },
        BRWFX = {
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
            Links = { "BRWFW3" }
        },
        BRTPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "BRF20", "BRF31", "BRL1", "BRTPW1" }
        },
        BRTPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "BRTPC", "BRTPG" }
        },
        BRTPW2 = {
            Name = "FIST",
            Title = "Combination",
            Description = "In Flow, moves that spend Momentum deal 1 more for each stack spent",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowMomentum = 1
            },
            Position = Vector2.new(-742, 605),
            Links = { "BRF30", "BRTPW3" }
        },
        BRTPW3 = {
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
            Links = { "BRTPW2", "BRTPW4", "RHY5" }
        },
        BRTPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "BRTPW3" }
        },
        BRTPC = {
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
            Links = { "BRF30", "BRTPW1" }
        },
        RHY5 = {
            Name = "WARM",
            Title = "Flurry",
            Description = "Each Peak builds 2 Momentum",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakMomentum = 2
            },
            Position = Vector2.new(-567, 951),
            Links = { "BRTPW3" }
        },
        BRL1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "BRCBG", "BRF19", "BRTPG" }
        },
        BRL2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "BRF17", "BRLRG", "BRWFG" }
        },
        BRSK = {
            Name = "SLUGGER",
            Title = "Go for Broke",
            Description = "Haymaker deals 25% more to a Dazed target, and costs 10 more mana.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Slugger",
            Cluster = "Hub",
            Grants = {
                Upgrade = "GoForBroke"
            },
            RequiresSide = {
                Side = "Slugger",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "BRI0", "BRI1" }
        },
        BRIK = {
            Name = "IRONJAW",
            Title = "Stonewall",
            Description = "Slip Counter stays up for 3 turns or until its counters are used. Its cooldown is 5 turns instead of 3.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Ironjaw",
            Cluster = "Hub",
            Grants = {
                Upgrade = "Stonewall"
            },
            RequiresSide = {
                Side = "Ironjaw",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "BRI2", "BRI3" }
        },
        BRF1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slugger",
            Cluster = "Combo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "BRCBG", "BRHVG" }
        },
        BRF2 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slugger",
            Cluster = "Combo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "BRCBG", "BRI0" }
        },
        BRF3 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Slugger",
            Cluster = "Combo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-696, 115),
            Links = { "BRCBW1", "BRCBW2" }
        },
        BRF4 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slugger",
            Cluster = "Combo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-700, -109),
            Links = { "BRCBW1", "BRCBW4" }
        },
        BRF5 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slugger",
            Cluster = "Combo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-891, 117),
            Links = { "BRCBW2", "OFF7" }
        },
        BRF6 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Slugger",
            Cluster = "Combo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-905, -94),
            Links = { "BRCBW4", "OFF7" }
        },
        BRF7 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Ironjaw",
            Cluster = "Chin",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "BRCHG", "BRI2" }
        },
        BRF8 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Ironjaw",
            Cluster = "Chin",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "BRCHG", "BRSLG" }
        },
        BRF9 = {
            Name = "BLOCK",
            Title = "Forearm Guard",
            Description = "+1% block chance",
            Side = "Ironjaw",
            Cluster = "Chin",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(709, -105),
            Links = { "BRCHW1", "BRCHW2" }
        },
        BRF10 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Ironjaw",
            Cluster = "Chin",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(709, 105),
            Links = { "BRCHW1", "BRCHW4" }
        },
        BRF11 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Ironjaw",
            Cluster = "Chin",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(870, -104),
            Links = { "BRCHW2", "T2P" }
        },
        BRF12 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Ironjaw",
            Cluster = "Chin",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(870, 104),
            Links = { "BRCHW4", "T2P" }
        },
        BRF13 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Slugger",
            Cluster = "Heavy",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-539, -405),
            Links = { "BRHVW1", "BRHVW2" }
        },
        BRF14 = {
            Name = "FIST",
            Title = "Hard Knuckles",
            Description = "+2% critical damage",
            Side = "Slugger",
            Cluster = "Rumble",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(0, -328),
            Links = { "BRI1", "BRRMG" }
        },
        BRF15 = {
            Name = "DODGE",
            Title = "Slip",
            Description = "+1% dodge chance",
            Side = "Ironjaw",
            Cluster = "Slip",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "BRI2", "BRSLG" }
        },
        BRF16 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Ironjaw",
            Cluster = "Last Round",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(247, 211),
            Links = { "BRI3", "BRLRG" }
        },
        BRF17 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "BRI4", "BRL2" }
        },
        BRF18 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "BRI4", "BRWFG" }
        },
        BRF19 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "BRI5", "BRL1" }
        },
        BRF20 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "BRI5", "BRTPG" }
        },
        BRF21 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Ironjaw",
            Cluster = "Last Round",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "BRLRW1", "BRLRW2" }
        },
        BRF22 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slugger",
            Cluster = "Rumble",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(99, -410),
            Links = { "BRRMG", "BRSLG" }
        },
        BRF23 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slugger",
            Cluster = "Rumble",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-13, -856),
            Links = { "BRRMW2", "T3U" }
        },
        BRF24 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Ironjaw",
            Cluster = "Slip",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(365, -568),
            Links = { "BRSLW1", "BRSLW2" }
        },
        BRF25 = {
            Name = "DODGE",
            Title = "Slip",
            Description = "+1% dodge chance",
            Side = "Ironjaw",
            Cluster = "Slip",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(563, -349),
            Links = { "BRSLW1", "BRSLW4" }
        },
        BRF26 = {
            Name = "HP",
            Title = "Iron Gut",
            Description = "+1 max health",
            Side = "Ironjaw",
            Cluster = "Slip",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(557, -738),
            Links = { "BRSLW2", "DEF7" }
        },
        BRF27 = {
            Name = "DODGE",
            Title = "Slip",
            Description = "+1% dodge chance",
            Side = "Ironjaw",
            Cluster = "Slip",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(455, -657),
            Links = { "BRSLW2", "T2U" }
        },
        BRF28 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Ironjaw",
            Cluster = "Slip",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "BRSLW4", "DEF7" }
        },
        BRF29 = {
            Name = "DODGE",
            Title = "Slip",
            Description = "+1% dodge chance",
            Side = "Ironjaw",
            Cluster = "Slip",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(640, -447),
            Links = { "BRSLW4", "T2U" }
        },
        BRF30 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "BRTPC", "BRTPW2" }
        },
        BRF31 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "BRTPG", "BRWFG" }
        },
        BRF32 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(112, 702),
            Links = { "BRWFW1", "BRWFW2" }
        },
        BRF33 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-113, 695),
            Links = { "BRWFW1", "BRWFW4" }
        },
        BRF34 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(98, 903),
            Links = { "BRWFW2", "BRWFW3" }
        },
        BRF35 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-116, 890),
            Links = { "BRWFW3", "BRWFW4" }
        }
    }
};
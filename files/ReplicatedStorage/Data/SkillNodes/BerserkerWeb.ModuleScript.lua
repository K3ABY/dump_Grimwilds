-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Wrath", "Bloodbound" },
    StartLinks = { "BI0", "BI1", "BI2", "BI3", "BI4", "BI5" },
    Nodes = {
        BI0 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "BF6", "BI1", "BI5", "BQKG", "BWK", "Start" }
        },
        BI1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "BF3", "BI0", "BI2", "BWK", "Start" }
        },
        BI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "BBK", "BF7", "BF8", "BI1", "BI3", "Start" }
        },
        BI3 = {
            Name = "RAGE",
            Title = "Fury",
            Description = "Hits you land build 1 more Rage",
            Side = "Core",
            Cluster = "Hub",
            Perks = {
                RageOnHit = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "BBK", "BF1", "BI2", "BI4", "BTHG", "Start" }
        },
        BI4 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "BF10", "BF9", "BI3", "BI5", "Start" }
        },
        BI5 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-171, 99),
            Links = { "BF11", "BF12", "BI0", "BI4", "Start" }
        },
        BRUG = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Wrath",
            Cluster = "Ruin",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "BF18", "BF6", "BL1", "BRUW1" }
        },
        BRUW1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Wrath",
            Cluster = "Ruin",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "BF20", "BF21", "BRUG", "T4U" }
        },
        BRUW2 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Wrath",
            Cluster = "Ruin",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-792, 223),
            Links = { "BF20", "BF22", "T4U" }
        },
        OFF7 = {
            Name = "PHYS",
            Title = "Heavy Edge",
            Description = "+4% physical damage",
            NodeType = "Special",
            Side = "Wrath",
            Cluster = "Ruin",
            Stats = {
                PhysDamage = 4
            },
            Position = Vector2.new(-1017, 21),
            Links = { "BF22", "BF23", "BRUX", "T4U" }
        },
        BRUW4 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Wrath",
            Cluster = "Ruin",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-809, -214),
            Links = { "BF21", "BF23", "T4U" }
        },
        T4U = {
            Name = "CARNAGE",
            Title = "Carnage",
            Description = "Wrathfall keeps half the Rage it spent, up to 50.",
            NodeType = "Milestone",
            Side = "Wrath",
            Cluster = "Ruin",
            Grants = {
                Upgrade = "Carnage"
            },
            Position = Vector2.new(-795, 4),
            Links = { "BRUW1", "BRUW2", "BRUW4", "OFF7" }
        },
        BRUX = {
            Name = "CARNAGE",
            Title = "Mounting Wrath",
            Description = "Each Wrathfall this fight makes your next one deal 10% more, up to 20%.",
            NodeType = "Milestone",
            Side = "Wrath",
            Cluster = "Ruin",
            Grants = {
                Upgrade = "MountingWrath"
            },
            Position = Vector2.new(-974, 248),
            Links = { "OFF7" }
        },
        BQKG = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Wrath",
            Cluster = "Quake",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "BF18", "BHUG", "BI0", "BQKW1" }
        },
        BQKW1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Wrath",
            Cluster = "Quake",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-402, -457),
            Links = { "BF19", "BQKG", "BQKW4", "T3U" }
        },
        BQKW2 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Wrath",
            Cluster = "Quake",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-685, -423),
            Links = { "BF19", "BQKW3" }
        },
        BQKW3 = {
            Name = "FAULT",
            Title = "Tremor",
            Description = "Earthsplitter\'s bonus counts every 20 Rage you hold instead of 25.",
            NodeType = "Special",
            Side = "Wrath",
            Cluster = "Quake",
            Grants = {
                Upgrade = "Tremor"
            },
            Position = Vector2.new(-847, -400),
            Links = { "BQKW2" }
        },
        BQKW4 = {
            Name = "CRIT",
            Title = "Honed Edge",
            Description = "+3% critical chance",
            Side = "Wrath",
            Cluster = "Quake",
            Stats = {
                CritChance = 3
            },
            Position = Vector2.new(-417, -645),
            Links = { "BQKW1" }
        },
        T3U = {
            Name = "FAULT",
            Title = "Faultline",
            Description = "Earthsplitter\'s fissure erupts again at the start of each enemy\'s next turn for half damage.",
            NodeType = "Milestone",
            Side = "Wrath",
            Cluster = "Quake",
            Grants = {
                Upgrade = "Faultline"
            },
            Position = Vector2.new(-576, -579),
            Links = { "BQKW1", "BQKX" }
        },
        BQKX = {
            Name = "FAULT",
            Title = "Broken Ground",
            Description = "After Earthsplitter, your next Wrathfall deals 10% more.",
            NodeType = "Milestone",
            Side = "Wrath",
            Cluster = "Quake",
            Grants = {
                Upgrade = "BrokenGround"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T3U" }
        },
        BHUG = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Wrath",
            Cluster = "Hunger",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-113, -426),
            Links = { "BF3", "BF4", "BHUW1", "BQKG" }
        },
        BHUW1 = {
            Name = "RAGE",
            Title = "Smoulder",
            Description = "Keep a quarter of your Rage between fights",
            NodeType = "Special",
            Side = "Wrath",
            Cluster = "Hunger",
            Perks = {
                RageCarry = 25
            },
            Position = Vector2.new(27, -584),
            Links = { "BHUG", "T2P" }
        },
        BHUW2 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Wrath",
            Cluster = "Hunger",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(102, -948),
            Links = { "BF5", "BHUW3" }
        },
        BHUW3 = {
            Name = "RAGE",
            Title = "Headtaker",
            Description = "When you finish an enemy, Wrathfall\'s cooldown is 1 turn shorter. Once per turn.",
            NodeType = "Special",
            Side = "Wrath",
            Cluster = "Hunger",
            Grants = {
                Upgrade = "Headtaker"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "BHUW2", "BHUW4", "T4P" }
        },
        BHUW4 = {
            Name = "CRIT",
            Title = "Cruel Edge",
            Description = "+6% critical damage",
            Side = "Wrath",
            Cluster = "Hunger",
            Stats = {
                CritDamage = 6
            },
            Position = Vector2.new(160, -1086),
            Links = { "BHUW3" }
        },
        T2P = {
            Name = "RAGE",
            Title = "Feed the Fire",
            Description = "Finishing an enemy gives 25 Rage, and an active Bloodraged lasts 1 more turn.",
            NodeType = "Milestone",
            Side = "Wrath",
            Cluster = "Hunger",
            Grants = {
                Passive = "FeedTheFire"
            },
            Position = Vector2.new(-99, -716),
            Links = { "BF5", "BHUW1" }
        },
        T4P = {
            Name = "RAGE",
            Title = "Unquenchable",
            Description = "Rage builds up to 150 instead of 100.",
            NodeType = "Milestone",
            Side = "Wrath",
            Cluster = "Hunger",
            Grants = {
                Passive = "Unquenchable"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "BHUW3" }
        },
        BSCG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodbound",
            Cluster = "Scar",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(290, -352),
            Links = { "BF24", "BF4", "BF7", "BSCW1" }
        },
        BSCW1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodbound",
            Cluster = "Scar",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(425, -422),
            Links = { "BF25", "BF26", "BSCG", "DEF7" }
        },
        BSCW2 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Bloodbound",
            Cluster = "Scar",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(377, -761),
            Links = { "BF25", "BF27", "BF28" }
        },
        BSCW3 = {
            Name = "SCAR",
            Title = "Repayment",
            Description = "Hits you land pay off Blood Debt worth 35% of their damage instead of 25%",
            NodeType = "Special",
            Side = "Bloodbound",
            Cluster = "Scar",
            Perks = {
                PayShare = 10
            },
            Position = Vector2.new(732, -699),
            Links = { "BF27", "BF29", "DEF7", "T1P" }
        },
        BSCW4 = {
            Name = "POTION",
            Title = "Strong Drink",
            Description = "Drinking a potion clears your Blood Debt",
            NodeType = "Special",
            Side = "Bloodbound",
            Cluster = "Scar",
            Perks = {
                PotionDebt = 1
            },
            Position = Vector2.new(734, -379),
            Links = { "BF26", "BF29", "DEF7" }
        },
        DEF7 = {
            Name = "SCAR",
            Title = "Scar Tissue",
            Description = "Blood Debt drains over 3 turns instead of 2",
            NodeType = "Milestone",
            Side = "Bloodbound",
            Cluster = "Scar",
            Perks = {
                DebtTurns = 1
            },
            Position = Vector2.new(581, -536),
            Links = { "BF28", "BSCW1", "BSCW3", "BSCW4" }
        },
        T1P = {
            Name = "RAGE",
            Title = "Pain Engine",
            Description = "Rage from health you lose is 50% higher, and below half health your Rage armour doubles.",
            NodeType = "Milestone",
            Side = "Bloodbound",
            Cluster = "Scar",
            Grants = {
                Passive = "PainEngine"
            },
            Position = Vector2.new(872, -514),
            Links = { "BSCW3" }
        },
        BTHG = {
            Name = "LEECH",
            Title = "Leech",
            Description = "+1% lifesteal",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Stats = {
                Lifesteal = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "BF24", "BF8", "BFRG", "BI3", "BTHW1" }
        },
        BTHW1 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(604, 0),
            Links = { "BF30", "BF31", "BTHG", "BTHW3" }
        },
        BTHW2 = {
            Name = "LEECH",
            Title = "Leech",
            Description = "+1% lifesteal",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Stats = {
                Lifesteal = 1
            },
            Position = Vector2.new(789, -230),
            Links = { "BF30", "BF32" }
        },
        BTHW3 = {
            Name = "HP",
            Title = "Shallow Cut",
            Description = "Bloodletting costs 8% of your health instead of 10%",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Perks = {
                BloodrageCost = -2
            },
            Position = Vector2.new(789, 0),
            Links = { "BTHW1", "T2U" }
        },
        BTHW4 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(789, 230),
            Links = { "BF31", "BF33" }
        },
        T2U = {
            Name = "THIRST",
            Title = "Deep Thirst",
            Description = "Bloodthirst costs 30 Rage and heals for 35% of the damage plus 10% of your missing health.",
            NodeType = "Milestone",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Grants = {
                Upgrade = "DeepThirst"
            },
            Position = Vector2.new(1001, 0),
            Links = { "BF32", "BF33", "BTHW3", "BTHX" }
        },
        BTHX = {
            Name = "THIRST",
            Title = "Blood Feast",
            Description = "Bloodthirst also heals the ally with the lowest health for 25% of what it heals you.",
            NodeType = "Milestone",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Grants = {
                Upgrade = "BloodFeast"
            },
            Position = Vector2.new(1043, 193),
            Links = { "T2U" }
        },
        BFRG = {
            Name = "CRIT",
            Title = "Cleave",
            Description = "+2% critical damage",
            Side = "Bloodbound",
            Cluster = "Frenzy",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(322, 322),
            Links = { "BF1", "BFRW1", "BL2", "BTHG" }
        },
        BFRW1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Bloodbound",
            Cluster = "Frenzy",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "BF2", "BFRG", "BFRW4", "T1U" }
        },
        BFRW2 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Bloodbound",
            Cluster = "Frenzy",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(685, 423),
            Links = { "BF2", "BFRW3" }
        },
        BFRW3 = {
            Name = "SCAR",
            Title = "Blood for Blood",
            Description = "While Bloodraged, your hits deal 15% more to an enemy that hit you since your last turn.",
            NodeType = "Special",
            Side = "Bloodbound",
            Cluster = "Frenzy",
            Grants = {
                Passive = "BloodForBlood"
            },
            Position = Vector2.new(847, 400),
            Links = { "BFRW2" }
        },
        BFRW4 = {
            Name = "CRIT",
            Title = "Honed Edge",
            Description = "+3% critical chance",
            Side = "Bloodbound",
            Cluster = "Frenzy",
            Stats = {
                CritChance = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "BFRW1" }
        },
        T1U = {
            Name = "OVERHAND",
            Title = "Overhand",
            Description = "Reckless Slashes gets +0.8 damage for every 5 Rage you\'re holding instead of 10.",
            NodeType = "Milestone",
            Side = "Bloodbound",
            Cluster = "Frenzy",
            Grants = {
                Upgrade = "Overhand"
            },
            Position = Vector2.new(576, 579),
            Links = { "BFRW1", "T3P" }
        },
        T3P = {
            Name = "DEATH",
            Title = "Death Wish",
            Description = "While Bloodraged, your attacks can\'t be dodged.",
            NodeType = "Milestone",
            Side = "Bloodbound",
            Cluster = "Frenzy",
            Grants = {
                Passive = "DeathWish"
            },
            Position = Vector2.new(685, 772),
            Links = { "T1U" }
        },
        BPRG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "BF10", "BF13", "BL2", "BPRW1" }
        },
        BPRW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(2, 604),
            Links = { "BF14", "BF15", "BPRG", "PRO6" }
        },
        BPRW2 = {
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
            Links = { "BF14", "BF16", "PRO6" }
        },
        BPRW3 = {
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
            Links = { "BF16", "BF17", "BPRX", "PRO6" }
        },
        BPRW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-223, 792),
            Links = { "BF15", "BF17", "PRO6" }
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
            Links = { "BPRW1", "BPRW2", "BPRW3", "BPRW4" }
        },
        BPRX = {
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
            Links = { "BPRW3" }
        },
        BTPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "BF12", "BF13", "BL1", "BTPW1" }
        },
        BTPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "BTPC", "BTPG" }
        },
        BTPW2 = {
            Name = "RAGE",
            Title = "War Rhythm",
            Description = "In Flow, hits you land build 2 more Rage",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRage = 2
            },
            Position = Vector2.new(-742, 605),
            Links = { "BF34", "BTPW3" }
        },
        BTPW3 = {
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
            Links = { "BTPW2", "BTPW4", "RHY5" }
        },
        BTPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "BTPW3" }
        },
        BTPC = {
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
            Links = { "BF34", "BTPW1" }
        },
        RHY5 = {
            Name = "RAGE",
            Title = "Blood Drum",
            Description = "Each Peak gives you 15 Rage",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakRage = 15
            },
            Position = Vector2.new(-567, 951),
            Links = { "BTPW3" }
        },
        BL1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "BF11", "BRUG", "BTPG" }
        },
        BL2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "BF9", "BFRG", "BPRG" }
        },
        BWK = {
            Name = "WRATH",
            Title = "Rampage",
            Description = "Wrathfall\'s cooldown is 1 turn shorter. After Wrathfall you\'re Vulnerable until your next turn.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Wrath",
            Cluster = "Hub",
            Grants = {
                Upgrade = "Rampage"
            },
            RequiresSide = {
                Side = "Wrath",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "BI0", "BI1" }
        },
        BBK = {
            Name = "BLOODBOUND",
            Title = "Blood Ledger",
            Description = "Blood Debt builds from every hit you take, not only while Bloodraged. Your Rage armour is halved.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Bloodbound",
            Cluster = "Hub",
            Grants = {
                Passive = "BloodLedger"
            },
            RequiresSide = {
                Side = "Bloodbound",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "BI2", "BI3" }
        },
        BF1 = {
            Name = "CRIT",
            Title = "Cleave",
            Description = "+2% critical damage",
            Side = "Bloodbound",
            Cluster = "Frenzy",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(247, 211),
            Links = { "BFRG", "BI3" }
        },
        BF2 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Bloodbound",
            Cluster = "Frenzy",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "BFRW1", "BFRW2" }
        },
        BF3 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Wrath",
            Cluster = "Hunger",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(0, -328),
            Links = { "BHUG", "BI1" }
        },
        BF4 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Wrath",
            Cluster = "Hunger",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(98, -411),
            Links = { "BHUG", "BSCG" }
        },
        BF5 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Wrath",
            Cluster = "Hunger",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(1, -844),
            Links = { "BHUW2", "T2P" }
        },
        BF6 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Wrath",
            Cluster = "Ruin",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "BI0", "BRUG" }
        },
        BF7 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodbound",
            Cluster = "Scar",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "BI2", "BSCG" }
        },
        BF8 = {
            Name = "LEECH",
            Title = "Leech",
            Description = "+1% lifesteal",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Stats = {
                Lifesteal = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "BI2", "BTHG" }
        },
        BF9 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "BI4", "BL2" }
        },
        BF10 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "BI4", "BPRG" }
        },
        BF11 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "BI5", "BL1" }
        },
        BF12 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "BI5", "BTPG" }
        },
        BF13 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "BPRG", "BTPG" }
        },
        BF14 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(112, 702),
            Links = { "BPRW1", "BPRW2" }
        },
        BF15 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-113, 695),
            Links = { "BPRW1", "BPRW4" }
        },
        BF16 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(98, 903),
            Links = { "BPRW2", "BPRW3" }
        },
        BF17 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-116, 890),
            Links = { "BPRW3", "BPRW4" }
        },
        BF18 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Wrath",
            Cluster = "Quake",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "BQKG", "BRUG" }
        },
        BF19 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Wrath",
            Cluster = "Quake",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-539, -405),
            Links = { "BQKW1", "BQKW2" }
        },
        BF20 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Wrath",
            Cluster = "Ruin",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-695, 113),
            Links = { "BRUW1", "BRUW2" }
        },
        BF21 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Wrath",
            Cluster = "Ruin",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-702, -112),
            Links = { "BRUW1", "BRUW4" }
        },
        BF22 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Wrath",
            Cluster = "Ruin",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "BRUW2", "OFF7" }
        },
        BF23 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Wrath",
            Cluster = "Ruin",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "BRUW4", "OFF7" }
        },
        BF24 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodbound",
            Cluster = "Scar",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "BSCG", "BTHG" }
        },
        BF25 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Bloodbound",
            Cluster = "Scar",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(385, -566),
            Links = { "BSCW1", "BSCW2" }
        },
        BF26 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodbound",
            Cluster = "Scar",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(571, -390),
            Links = { "BSCW1", "BSCW4" }
        },
        BF27 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodbound",
            Cluster = "Scar",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(572, -739),
            Links = { "BSCW2", "BSCW3" }
        },
        BF28 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Bloodbound",
            Cluster = "Scar",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(475, -656),
            Links = { "BSCW2", "DEF7" }
        },
        BF29 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodbound",
            Cluster = "Scar",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(726, -540),
            Links = { "BSCW3", "BSCW4" }
        },
        BF30 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(709, -105),
            Links = { "BTHW1", "BTHW2" }
        },
        BF31 = {
            Name = "LEECH",
            Title = "Leech",
            Description = "+1% lifesteal",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Stats = {
                Lifesteal = 1
            },
            Position = Vector2.new(709, 105),
            Links = { "BTHW1", "BTHW4" }
        },
        BF32 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(870, -104),
            Links = { "BTHW2", "T2U" }
        },
        BF33 = {
            Name = "LEECH",
            Title = "Leech",
            Description = "+1% lifesteal",
            Side = "Bloodbound",
            Cluster = "Thirst",
            Stats = {
                Lifesteal = 1
            },
            Position = Vector2.new(870, 104),
            Links = { "BTHW4", "T2U" }
        },
        BF34 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "BTPC", "BTPW2" }
        }
    }
};
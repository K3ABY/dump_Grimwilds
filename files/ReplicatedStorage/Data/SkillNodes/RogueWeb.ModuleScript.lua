-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Nightblade", "Bloodtrail" },
    StartLinks = { "RI0", "RI1", "RI2", "RI3", "RI4", "RI5" },
    Nodes = {
        RI0 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "RF5", "RI1", "RI5", "RNK", "RVLG", "Start" }
        },
        RI1 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(0, -198),
            Links = { "RF11", "RI0", "RI2", "RNK", "Start" }
        },
        RI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "RBK", "RF14", "RF20", "RI1", "RI3", "Start" }
        },
        RI3 = {
            Name = "DODGE",
            Title = "Light Feet",
            Description = "+1% dodge chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "RBK", "RF9", "RHMG", "RI2", "RI4", "Start" }
        },
        RI4 = {
            Name = "HP",
            Title = "Wiry",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "RF21", "RF22", "RI3", "RI5", "Start" }
        },
        RI5 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+1% critical chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-171, 99),
            Links = { "RF23", "RF24", "RI0", "RI4", "Start" }
        },
        RAMG = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Ambush",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "RAMW1", "RF5", "RF6", "RL1" }
        },
        RAMW1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Ambush",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "RAMG", "RF7", "RF8", "T2U" }
        },
        RAMW2 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Nightblade",
            Cluster = "Ambush",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-792, 223),
            Links = { "RF1", "RF7", "T2U" }
        },
        OFF7 = {
            Name = "EYE",
            Title = "Killer\'s Eye",
            Description = "+1% critical chance",
            NodeType = "Special",
            Side = "Nightblade",
            Cluster = "Ambush",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-1017, 21),
            Links = { "RAMX", "RF1", "RF2", "T2U" }
        },
        RAMW4 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Ambush",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-809, -214),
            Links = { "RF2", "RF8", "T2U" }
        },
        T2U = {
            Name = "AMBUSH",
            Title = "Twist the Knife",
            Description = "Backstab from Stealth adds 2 stacks of Bleed.",
            NodeType = "Milestone",
            Side = "Nightblade",
            Cluster = "Ambush",
            Grants = {
                Upgrade = "TwistTheKnife"
            },
            Position = Vector2.new(-795, 4),
            Links = { "OFF7", "RAMW1", "RAMW2", "RAMW4" }
        },
        RAMX = {
            Name = "AMBUSH",
            Title = "Cheap Shot",
            Description = "Backstab from Stealth strikes again for 40% of its damage.",
            NodeType = "Milestone",
            Side = "Nightblade",
            Cluster = "Ambush",
            Grants = {
                Passive = "CheapShot"
            },
            Position = Vector2.new(-974, 248),
            Links = { "OFF7" }
        },
        RVLG = {
            Name = "DODGE",
            Title = "Light Feet",
            Description = "+1% dodge chance",
            Side = "Nightblade",
            Cluster = "Veil",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "REXG", "RF6", "RI0", "RVLW1" }
        },
        RVLW1 = {
            Name = "HP",
            Title = "Wiry",
            Description = "+1 max health",
            Side = "Nightblade",
            Cluster = "Veil",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-400, -463),
            Links = { "RF33", "RVLG", "RVLW4", "T2P" }
        },
        RVLW2 = {
            Name = "SHADE",
            Title = "Smoke and Mirrors",
            Description = "While Focused you have +25% dodge chance",
            NodeType = "Special",
            Side = "Nightblade",
            Cluster = "Veil",
            Perks = {
                FocusDodge = 25
            },
            Position = Vector2.new(-682, -432),
            Links = { "DEF7", "RF33" }
        },
        DEF7 = {
            Name = "SHADE",
            Title = "Shade",
            Description = "+1% dodge chance",
            NodeType = "Special",
            Side = "Nightblade",
            Cluster = "Veil",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(-855, -398),
            Links = { "RVLW2" }
        },
        RVLW4 = {
            Name = "DODGE",
            Title = "Wind Step",
            Description = "+3% dodge chance",
            Side = "Nightblade",
            Cluster = "Veil",
            Stats = {
                DodgeChance = 3
            },
            Position = Vector2.new(-417, -645),
            Links = { "RVLW1" }
        },
        T2P = {
            Name = "SHADOW",
            Title = "Shadowstep",
            Description = "Entering Stealth Primes you and takes 1 turn off Backstab\'s cooldown.",
            NodeType = "Milestone",
            Side = "Nightblade",
            Cluster = "Veil",
            Grants = {
                Passive = "Shadowstep"
            },
            Position = Vector2.new(-578, -580),
            Links = { "RVLW1", "RVLX" }
        },
        RVLX = {
            Name = "SHADOW",
            Title = "Vanishing Act",
            Description = "Backstab from Stealth takes 1 turn off Stealth\'s cooldown.",
            NodeType = "Milestone",
            Side = "Nightblade",
            Cluster = "Veil",
            Grants = {
                Passive = "VanishingAct"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T2P" }
        },
        REXG = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+1% critical chance",
            Side = "Nightblade",
            Cluster = "Execution",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-112, -426),
            Links = { "REXW1", "RF11", "RF12", "RVLG" }
        },
        REXW1 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Nightblade",
            Cluster = "Execution",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(18, -577),
            Links = { "REXG", "T4U" }
        },
        REXW2 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Execution",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "REXW3", "RF13" }
        },
        REXW3 = {
            Name = "DEATH",
            Title = "Clean Sweep",
            Description = "When Thousand Cuts finishes an enemy, your other cooldowns are 1 turn shorter.",
            NodeType = "Special",
            Side = "Nightblade",
            Cluster = "Execution",
            Grants = {
                Passive = "CleanSweep"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "REXW2", "REXW4", "REXX" }
        },
        REXW4 = {
            Name = "EYE",
            Title = "Hawk Eye",
            Description = "+3% critical chance",
            Side = "Nightblade",
            Cluster = "Execution",
            Stats = {
                CritChance = 3
            },
            Position = Vector2.new(160, -1086),
            Links = { "REXW3" }
        },
        T4U = {
            Name = "DEATH",
            Title = "Death by a Thousand",
            Description = "Thousand Cuts executes enemies below 40% health from Stealth, up from 30%.",
            NodeType = "Milestone",
            Side = "Nightblade",
            Cluster = "Execution",
            Grants = {
                Upgrade = "DeathByAThousand"
            },
            Position = Vector2.new(-88, -711),
            Links = { "REXW1", "RF13" }
        },
        REXX = {
            Name = "DEATH",
            Title = "Last Rites",
            Description = "Thousand Cuts deals 25% more damage.",
            NodeType = "Milestone",
            Side = "Nightblade",
            Cluster = "Execution",
            Grants = {
                Passive = "LastRites"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "REXW3" }
        },
        RLCG = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "RF12", "RF15", "RF20", "RLCW1" }
        },
        RLCW1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(447, -443),
            Links = { "RF25", "RF26", "RLCG", "T1U" }
        },
        RLCW2 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(363, -765),
            Links = { "RF25", "RF27", "RF28" }
        },
        RLCW3 = {
            Name = "HEMO",
            Title = "Open Artery",
            Description = "Your Bleed deals 25% more to enemies below half health.",
            NodeType = "Special",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Perks = {
                BleedLow = 25
            },
            Position = Vector2.new(744, -698),
            Links = { "RF27", "RF29", "T1P", "T1U" }
        },
        RLCW4 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(759, -369),
            Links = { "RF26", "RF29", "RF30" }
        },
        T1U = {
            Name = "DEEP",
            Title = "Deep Cuts",
            Description = "Pin Pointed Strikes\' last strike applies 2 stacks of Bleed.",
            NodeType = "Milestone",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Grants = {
                Upgrade = "DeepCuts"
            },
            Position = Vector2.new(597, -596),
            Links = { "RF28", "RF30", "RLCW1", "RLCW3" }
        },
        T1P = {
            Name = "CUTTHROAT",
            Title = "Cutthroat",
            Description = "Critical hits on a Bleeding enemy have a 50% chance to add a stack of Bleed.",
            NodeType = "Milestone",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Grants = {
                Passive = "Cutthroat"
            },
            Position = Vector2.new(877, -509),
            Links = { "RLCW3" }
        },
        RHMG = {
            Name = "HP",
            Title = "Wiry",
            Description = "+1 max health",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "RBSG", "RF14", "RF15", "RHMW1", "RI3" }
        },
        RHMW1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "RF16", "RF17", "RHMG", "RHMW3" }
        },
        RHMW2 = {
            Name = "HP",
            Title = "Wiry",
            Description = "+1 max health",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "RF16", "RF18" }
        },
        RHMW3 = {
            Name = "POTION",
            Title = "Shrapnel Pouch",
            Description = "Start each run with 2 Shrapnel Pots",
            NodeType = "Special",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Perks = {
                StartingShrapnel = 2
            },
            Position = Vector2.new(787, 0),
            Links = { "RHMW1", "T4P" }
        },
        RHMW4 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(789, 232),
            Links = { "RF17", "RF19" }
        },
        T4P = {
            Name = "HEMO",
            Title = "Exsanguinate",
            Description = "+25% damage against enemies at max Bleed stacks.",
            NodeType = "Milestone",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Grants = {
                Passive = "Hemorrhage"
            },
            Position = Vector2.new(1002, 0),
            Links = { "RF18", "RF19", "RHMW3", "RHMX" }
        },
        RHMX = {
            Name = "HEMO",
            Title = "Deep Veins",
            Description = "Your Hemorrhages deal 20% more damage.",
            NodeType = "Milestone",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Grants = {
                Passive = "DeepVeins"
            },
            Position = Vector2.new(1043, 193),
            Links = { "T4P" }
        },
        RBSG = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Bloodtrail",
            Cluster = "Bloodscent",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(322, 322),
            Links = { "RBSW1", "RF9", "RHMG", "RL2" }
        },
        RBSW1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Bloodscent",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "RBSG", "RBSW4", "RF10", "T3U" }
        },
        RBSW2 = {
            Name = "HP",
            Title = "Wiry",
            Description = "+1 max health",
            Side = "Bloodtrail",
            Cluster = "Bloodscent",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(685, 423),
            Links = { "RBSW3", "RF10" }
        },
        RBSW3 = {
            Name = "MANA",
            Title = "Seep",
            Description = "Each of your Bleed ticks restores 1 mana, up to 4 a round.",
            NodeType = "Special",
            Side = "Bloodtrail",
            Cluster = "Bloodscent",
            Perks = {
                BleedMana = 1
            },
            Position = Vector2.new(847, 400),
            Links = { "RBSW2" }
        },
        RBSW4 = {
            Name = "EYE",
            Title = "Hawk Eye",
            Description = "+3% critical chance",
            Side = "Bloodtrail",
            Cluster = "Bloodscent",
            Stats = {
                CritChance = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "RBSW1" }
        },
        T3U = {
            Name = "KNIVES",
            Title = "Serrated Knives",
            Description = "The first Fan of Blades knife at each enemy in a volley applies 2 Bleed instead of 1.",
            NodeType = "Milestone",
            Side = "Bloodtrail",
            Cluster = "Bloodscent",
            Grants = {
                Upgrade = "FanOfKnives"
            },
            Position = Vector2.new(576, 579),
            Links = { "RBSW1", "T3P" }
        },
        T3P = {
            Name = "SCENT",
            Title = "Blood Scent",
            Description = "Heal for 15% of the Bleed damage you deal.",
            NodeType = "Milestone",
            Side = "Bloodtrail",
            Cluster = "Bloodscent",
            Grants = {
                Passive = "BloodScent"
            },
            Position = Vector2.new(685, 772),
            Links = { "T3U" }
        },
        RWFG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "RF22", "RF32", "RL2", "RWFW1" }
        },
        RWFW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(-1, 626),
            Links = { "PRO6", "RF34", "RF35", "RWFG" }
        },
        RWFW2 = {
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
            Links = { "RF3", "RF34", "RF36" }
        },
        RWFW3 = {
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
            Links = { "PRO6", "RF36", "RF37", "RWFX" }
        },
        RWFW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-280, 795),
            Links = { "RF35", "RF37", "RF4" }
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
            Links = { "RF3", "RF4", "RWFW1", "RWFW3" }
        },
        RWFX = {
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
            Links = { "RWFW3" }
        },
        RTPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "RF24", "RF32", "RL1", "RTPW1" }
        },
        RTPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "RTPC", "RTPG" }
        },
        RTPW2 = {
            Name = "CRIT",
            Title = "Flowing Cuts",
            Description = "In Flow, +4% critical chance",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowCrit = 4
            },
            Position = Vector2.new(-742, 605),
            Links = { "RF31", "RTPW3" }
        },
        RTPW3 = {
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
            Links = { "RHY5", "RTPW2", "RTPW4" }
        },
        RTPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "RTPW3" }
        },
        RTPC = {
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
            Links = { "RF31", "RTPW1" }
        },
        RHY5 = {
            Name = "SHADE",
            Title = "Blade Dance",
            Description = "Each Peak slips you into Stealth until your next turn",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakStealth = 1
            },
            Position = Vector2.new(-567, 951),
            Links = { "RTPW3" }
        },
        RL1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "RAMG", "RF23", "RTPG" }
        },
        RL2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "RBSG", "RF21", "RWFG" }
        },
        RNK = {
            Name = "SHADOW",
            Title = "Coiled Strike",
            Description = "Entering Stealth makes you Coiled, and each of your turns that starts in Stealth adds a stack, up to 3. Your next attack from Stealth deals 25% more damage for each stack. Stealth no longer gives you dodge.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Nightblade",
            Cluster = "Hub",
            Grants = {
                Passive = "CoiledStrike"
            },
            RequiresSide = {
                Side = "Nightblade",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "RI0", "RI1" }
        },
        RBK = {
            Name = "HEMO",
            Title = "Floodgate",
            Description = "Each Hemorrhage short of a Major one deals two Bleed ticks instead of one. Your Bleed stacks up to 2 lower.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Bloodtrail",
            Cluster = "Hub",
            Grants = {
                Passive = "Floodgate"
            },
            RequiresSide = {
                Side = "Bloodtrail",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "RI2", "RI3" }
        },
        RF1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Ambush",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "OFF7", "RAMW2" }
        },
        RF2 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Ambush",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "OFF7", "RAMW4" }
        },
        RF3 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(143, 789),
            Links = { "PRO6", "RWFW2" }
        },
        RF4 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-140, 772),
            Links = { "PRO6", "RWFW4" }
        },
        RF5 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Nightblade",
            Cluster = "Ambush",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-314, -50),
            Links = { "RAMG", "RI0" }
        },
        RF6 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Ambush",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "RAMG", "RVLG" }
        },
        RF7 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Ambush",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-695, 113),
            Links = { "RAMW1", "RAMW2" }
        },
        RF8 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Ambush",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-702, -112),
            Links = { "RAMW1", "RAMW4" }
        },
        RF9 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Bloodtrail",
            Cluster = "Bloodscent",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(247, 211),
            Links = { "RBSG", "RI3" }
        },
        RF10 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Bloodscent",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "RBSW1", "RBSW2" }
        },
        RF11 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+1% critical chance",
            Side = "Nightblade",
            Cluster = "Execution",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(0, -328),
            Links = { "REXG", "RI1" }
        },
        RF12 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Nightblade",
            Cluster = "Execution",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(99, -410),
            Links = { "REXG", "RLCG" }
        },
        RF13 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Nightblade",
            Cluster = "Execution",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-13, -856),
            Links = { "REXW2", "T4U" }
        },
        RF14 = {
            Name = "HP",
            Title = "Wiry",
            Description = "+1 max health",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "RHMG", "RI2" }
        },
        RF15 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "RHMG", "RLCG" }
        },
        RF16 = {
            Name = "HP",
            Title = "Wiry",
            Description = "+1 max health",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(699, -114),
            Links = { "RHMW1", "RHMW2" }
        },
        RF17 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(699, 114),
            Links = { "RHMW1", "RHMW4" }
        },
        RF18 = {
            Name = "HP",
            Title = "Wiry",
            Description = "+1 max health",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(878, -112),
            Links = { "RHMW2", "T4P" }
        },
        RF19 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Bloodtrail",
            Cluster = "Hemorrhage",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(878, 112),
            Links = { "RHMW4", "T4P" }
        },
        RF20 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "RI2", "RLCG" }
        },
        RF21 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "RI4", "RL2" }
        },
        RF22 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "RI4", "RWFG" }
        },
        RF23 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-296, 137),
            Links = { "RI5", "RL1" }
        },
        RF24 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "RI5", "RTPG" }
        },
        RF25 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(365, -568),
            Links = { "RLCW1", "RLCW2" }
        },
        RF26 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(563, -349),
            Links = { "RLCW1", "RLCW4" }
        },
        RF27 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(557, -738),
            Links = { "RLCW2", "RLCW3" }
        },
        RF28 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(455, -657),
            Links = { "RLCW2", "T1U" }
        },
        RF29 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "RLCW3", "RLCW4" }
        },
        RF30 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Bloodtrail",
            Cluster = "Lacerate",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(640, -447),
            Links = { "RLCW4", "T1U" }
        },
        RF31 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-599, 582),
            Links = { "RTPC", "RTPW2" }
        },
        RF32 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "RTPG", "RWFG" }
        },
        RF33 = {
            Name = "DODGE",
            Title = "Light Feet",
            Description = "+1% dodge chance",
            Side = "Nightblade",
            Cluster = "Veil",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(-528, -391),
            Links = { "RVLW1", "RVLW2" }
        },
        RF34 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(144, 663),
            Links = { "RWFW1", "RWFW2" }
        },
        RF35 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-149, 647),
            Links = { "RWFW1", "RWFW4" }
        },
        RF36 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(124, 918),
            Links = { "RWFW2", "RWFW3" }
        },
        RF37 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-135, 901),
            Links = { "RWFW3", "RWFW4" }
        }
    }
};
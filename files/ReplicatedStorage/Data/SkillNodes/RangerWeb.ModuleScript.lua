-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Marksman", "Skirmisher" },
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
            Links = { "RF9", "RI1", "RI5", "RLDG", "RMK", "Start" }
        },
        RI1 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "RF10", "RI0", "RI2", "RMK", "Start" }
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
            Links = { "RF11", "RF12", "RI1", "RI3", "RSK", "Start" }
        },
        RI3 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "RF7", "RI2", "RI4", "RSK", "RVOG", "Start" }
        },
        RI4 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "RF13", "RF14", "RI3", "RI5", "Start" }
        },
        RI5 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-171, 99),
            Links = { "RF15", "RF16", "RI0", "RI4", "Start" }
        },
        RQUG = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Marksman",
            Cluster = "Quarry",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "RF17", "RF9", "RL1", "RQUW1" }
        },
        RQUW1 = {
            Name = "EYE",
            Title = "Spotter",
            Description = "Focusing Marks the enemy with the most health",
            Side = "Marksman",
            Cluster = "Quarry",
            Perks = {
                FocusMark = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "RF21", "RF22", "RQUG", "T1U" }
        },
        RQUW2 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Marksman",
            Cluster = "Quarry",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-792, 223),
            Links = { "RF21", "RF3", "T1U" }
        },
        OFF7 = {
            Name = "BLOOD",
            Title = "First Blood",
            Description = "Your first shot each fight that Marks adds 2 Marks",
            NodeType = "Special",
            Side = "Marksman",
            Cluster = "Quarry",
            Perks = {
                FirstBlood = 1
            },
            Position = Vector2.new(-1017, 21),
            Links = { "RF3", "RF4", "RQUX", "T1U" }
        },
        RQUW4 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Marksman",
            Cluster = "Quarry",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-809, -214),
            Links = { "RF22", "RF4", "T1U" }
        },
        T1U = {
            Name = "NOCK",
            Title = "Double Nock",
            Description = "Quick Shot looses two arrows for 3 damage each, and both add a Mark.",
            NodeType = "Milestone",
            Side = "Marksman",
            Cluster = "Quarry",
            Grants = {
                Upgrade = "DoubleNock"
            },
            Position = Vector2.new(-795, 4),
            Links = { "OFF7", "RQUW1", "RQUW2", "RQUW4" }
        },
        RQUX = {
            Name = "NOCK",
            Title = "Draw a Bead",
            Description = "Quick Shot deals 30% more to an enemy that already has full Marks.",
            NodeType = "Milestone",
            Side = "Marksman",
            Cluster = "Quarry",
            Grants = {
                Upgrade = "DrawABead"
            },
            Position = Vector2.new(-974, 248),
            Links = { "OFF7" }
        },
        RLDG = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Marksman",
            Cluster = "Long Draw",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "RF17", "RI0", "RLDW1", "RPAG" }
        },
        RLDW1 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Marksman",
            Cluster = "Long Draw",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-402, -457),
            Links = { "RF18", "RLDG", "RLDW4", "T3P" }
        },
        RLDW2 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Marksman",
            Cluster = "Long Draw",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-685, -423),
            Links = { "RF18", "RLDW3" }
        },
        RLDW3 = {
            Name = "EYE",
            Title = "Steady Gaze",
            Description = "Steady Aim also gives 15% more critical damage.",
            NodeType = "Special",
            Side = "Marksman",
            Cluster = "Long Draw",
            Grants = {
                Passive = "SteadyGaze"
            },
            Position = Vector2.new(-847, -400),
            Links = { "RLDW2" }
        },
        RLDW4 = {
            Name = "FLETCH",
            Title = "Barbed Fletching",
            Description = "+3% physical damage",
            Side = "Marksman",
            Cluster = "Long Draw",
            Stats = {
                PhysDamage = 3
            },
            Position = Vector2.new(-417, -645),
            Links = { "RLDW1" }
        },
        T3P = {
            Name = "EXPOSED",
            Title = "Exposed",
            Description = "Each Mark you put on an enemy also cuts its dodge and block chance by 5%.",
            NodeType = "Milestone",
            Side = "Marksman",
            Cluster = "Long Draw",
            Grants = {
                Passive = "Exposed"
            },
            Position = Vector2.new(-576, -579),
            Links = { "RLDW1", "RLDX" }
        },
        RLDX = {
            Name = "EXPOSED",
            Title = "Killshot",
            Description = "Marked for Death\'s Headshot deals 2x damage instead of 1.75x.",
            NodeType = "Milestone",
            Side = "Marksman",
            Cluster = "Long Draw",
            Grants = {
                Upgrade = "Killshot"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T3P" }
        },
        RPAG = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Marksman",
            Cluster = "Patience",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-112, -426),
            Links = { "RF10", "RF19", "RLDG", "RPAW1" }
        },
        RPAW1 = {
            Name = "FOCUS",
            Title = "Take Aim",
            Description = "After you Focus, your next turn deals 10% more damage",
            Side = "Marksman",
            Cluster = "Patience",
            Perks = {
                FocusPower = 10
            },
            Position = Vector2.new(18, -577),
            Links = { "RPAG", "T1P" }
        },
        RPAW2 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Marksman",
            Cluster = "Patience",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "RF20", "RPAW3" }
        },
        RPAW3 = {
            Name = "FOCUS",
            Title = "Held Breath",
            Description = "After you Focus, your next Aimed Shot or Marked for Death gets +15% crit chance on top of your usual chance.",
            NodeType = "Special",
            Side = "Marksman",
            Cluster = "Patience",
            Grants = {
                Passive = "HeldBreath"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "RPAW2", "RPAW4", "T4P" }
        },
        RPAW4 = {
            Name = "EYE",
            Title = "Killing Shot",
            Description = "+6% critical damage",
            Side = "Marksman",
            Cluster = "Patience",
            Stats = {
                CritDamage = 6
            },
            Position = Vector2.new(160, -1086),
            Links = { "RPAW3" }
        },
        T1P = {
            Name = "PREDATOR",
            Title = "Predator",
            Description = "You deal 15% more damage to enemies below half health.",
            NodeType = "Milestone",
            Side = "Marksman",
            Cluster = "Patience",
            Grants = {
                Passive = "Predator"
            },
            Position = Vector2.new(-88, -711),
            Links = { "RF20", "RPAW1" }
        },
        T4P = {
            Name = "FOCUS",
            Title = "Hunter\'s Focus",
            Description = "Killing an enemy with Marked for Death halves its cooldown.",
            NodeType = "Milestone",
            Side = "Marksman",
            Cluster = "Patience",
            Grants = {
                Passive = "HuntersFocus"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "RPAW3" }
        },
        RSNG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Skirmisher",
            Cluster = "Snares",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "RF11", "RF19", "RF23", "RSNW1" }
        },
        RSNW1 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Skirmisher",
            Cluster = "Snares",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(447, -443),
            Links = { "RF24", "RF25", "RSNG", "T2U" }
        },
        RSNW2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Skirmisher",
            Cluster = "Snares",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(363, -765),
            Links = { "RF1", "RF24", "RF26" }
        },
        DEF7 = {
            Name = "TRAP",
            Title = "Trapper",
            Description = "Bear Trap deals 3 more damage",
            NodeType = "Special",
            Side = "Skirmisher",
            Cluster = "Snares",
            Perks = {
                TrapDamage = 3
            },
            Position = Vector2.new(744, -698),
            Links = { "RF1", "RF2", "RSNX", "T2U" }
        },
        RSNW4 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Skirmisher",
            Cluster = "Snares",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(759, -369),
            Links = { "RF2", "RF25", "RF27" }
        },
        T2U = {
            Name = "CRIPPLE",
            Title = "Crippling Snare",
            Description = "Bear Trap also leaves the enemy Weak for 2 turns.",
            NodeType = "Milestone",
            Side = "Skirmisher",
            Cluster = "Snares",
            Grants = {
                Upgrade = "CripplingSnare"
            },
            Position = Vector2.new(597, -596),
            Links = { "DEF7", "RF26", "RF27", "RSNW1" }
        },
        RSNX = {
            Name = "TRAP",
            Title = "Twin Jaws",
            Description = "When your Bear Trap snaps, it also hits the enemy beside the target for half damage.",
            NodeType = "Milestone",
            Side = "Skirmisher",
            Cluster = "Snares",
            Grants = {
                Upgrade = "TwinJaws"
            },
            Position = Vector2.new(877, -509),
            Links = { "DEF7" }
        },
        RVOG = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Skirmisher",
            Cluster = "Volley",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "RF12", "RF23", "RFWG", "RI3", "RVOW1" }
        },
        RVOW1 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Skirmisher",
            Cluster = "Volley",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "RF30", "RF31", "RVOG", "RVOW3" }
        },
        RVOW2 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Skirmisher",
            Cluster = "Volley",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "RF30", "RF32" }
        },
        RVOW3 = {
            Name = "FLETCH",
            Title = "Thick Rain",
            Description = "Arrow Rain\'s barrages have a 50% chance to Mark instead of 30%.",
            NodeType = "Special",
            Side = "Skirmisher",
            Cluster = "Volley",
            Perks = {
                ArrowMark = 50
            },
            Position = Vector2.new(787, 0),
            Links = { "RVOW1", "T3U" }
        },
        RVOW4 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Skirmisher",
            Cluster = "Volley",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(789, 232),
            Links = { "RF31", "RF33" }
        },
        T3U = {
            Name = "STORM",
            Title = "Arrow Storm",
            Description = "Arrow Rain falls in 5 barrages instead of 3.",
            NodeType = "Milestone",
            Side = "Skirmisher",
            Cluster = "Volley",
            Grants = {
                Upgrade = "ArrowStorm"
            },
            Position = Vector2.new(1002, 0),
            Links = { "RF32", "RF33", "RVOW3", "T4U" }
        },
        T4U = {
            Name = "QUARRY",
            Title = "Next Quarry",
            Description = "When an enemy at 3 Marks dies, its Marks move to another enemy, up to 3.",
            NodeType = "Milestone",
            Side = "Skirmisher",
            Cluster = "Volley",
            Grants = {
                Upgrade = "NextQuarry"
            },
            Position = Vector2.new(1043, 193),
            Links = { "T3U" }
        },
        RFWG = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Skirmisher",
            Cluster = "Footwork",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(322, 322),
            Links = { "RF7", "RFWW1", "RL2", "RVOG" }
        },
        RFWW1 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Skirmisher",
            Cluster = "Footwork",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "RF8", "RFWG", "RFWW4", "T2P" }
        },
        RFWW2 = {
            Name = "MANA",
            Title = "Draw Breath",
            Description = "Focus restores 3 more mana",
            Side = "Skirmisher",
            Cluster = "Footwork",
            Perks = {
                FocusMana = 3
            },
            Position = Vector2.new(685, 423),
            Links = { "RF8", "RFWW3" }
        },
        RFWW3 = {
            Name = "DODGE",
            Title = "Featherstep",
            Description = "Once a round, an attack you dodge takes 1 turn off Fall Back\'s cooldown.",
            NodeType = "Special",
            Side = "Skirmisher",
            Cluster = "Footwork",
            Grants = {
                Passive = "Featherstep"
            },
            Position = Vector2.new(847, 400),
            Links = { "RFWW2" }
        },
        RFWW4 = {
            Name = "HP",
            Title = "Deep Reserves",
            Description = "+3 max health",
            Side = "Skirmisher",
            Cluster = "Footwork",
            Stats = {
                MaxHealth = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "RFWW1" }
        },
        T2P = {
            Name = "SURVIVE",
            Title = "Survivalist",
            Description = "The first time each fight a hit drops you below half health, you become Evasive and heal 4 + 1 per level.",
            NodeType = "Milestone",
            Side = "Skirmisher",
            Cluster = "Footwork",
            Grants = {
                Passive = "Survivalist"
            },
            Position = Vector2.new(576, 579),
            Links = { "RFWW1", "RFWX" }
        },
        RFWX = {
            Name = "DODGE",
            Title = "Hit and Run",
            Description = "After Fall Back, your next Bear Trap or Arrow Rain costs no mana.",
            NodeType = "Milestone",
            Side = "Skirmisher",
            Cluster = "Footwork",
            Grants = {
                Upgrade = "HitAndRun"
            },
            Position = Vector2.new(685, 772),
            Links = { "T2P" }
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
            Links = { "RF14", "RF29", "RL2", "RWFW1" }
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
            Links = { "RF34", "RF36", "RF5" }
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
            Links = { "RF35", "RF37", "RF6" }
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
            Links = { "RF5", "RF6", "RWFW1", "RWFW3" }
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
            Links = { "RF16", "RF29", "RL1", "RTPW1" }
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
            Name = "EYE",
            Title = "Draw and Loose",
            Description = "In Flow, +6% damage to Marked enemies",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowMarked = 6
            },
            Position = Vector2.new(-742, 605),
            Links = { "RF28", "RTPW3" }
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
            Links = { "RF28", "RTPW1" }
        },
        RHY5 = {
            Name = "BLOOD",
            Title = "Hunter\'s Peak",
            Description = "Each Peak adds a Mark to your last target",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakMark = 1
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
            Links = { "RF15", "RQUG", "RTPG" }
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
            Links = { "RF13", "RFWG", "RWFG" }
        },
        RMK = {
            Name = "MARKSMAN",
            Title = "Single Quarry",
            Description = "Your shots deal 15% more to the enemy you shot on your last turn and 15% less to every other enemy.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Marksman",
            Cluster = "Hub",
            Grants = {
                Passive = "SingleQuarry"
            },
            RequiresSide = {
                Side = "Marksman",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "RI0", "RI1" }
        },
        RSK = {
            Name = "SKIRMISHER",
            Title = "Kite",
            Description = "While you\'re Evasive, your attacks deal 20% more. While you\'re not, you take 15% more damage.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Skirmisher",
            Cluster = "Hub",
            Grants = {
                Passive = "Kite"
            },
            RequiresSide = {
                Side = "Skirmisher",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "RI2", "RI3" }
        },
        RF1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Skirmisher",
            Cluster = "Snares",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(557, -738),
            Links = { "DEF7", "RSNW2" }
        },
        RF2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Skirmisher",
            Cluster = "Snares",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "DEF7", "RSNW4" }
        },
        RF3 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Marksman",
            Cluster = "Quarry",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "OFF7", "RQUW2" }
        },
        RF4 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Marksman",
            Cluster = "Quarry",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "OFF7", "RQUW4" }
        },
        RF5 = {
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
        RF6 = {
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
        RF7 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Skirmisher",
            Cluster = "Footwork",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(247, 211),
            Links = { "RFWG", "RI3" }
        },
        RF8 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Skirmisher",
            Cluster = "Footwork",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "RFWW1", "RFWW2" }
        },
        RF9 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Marksman",
            Cluster = "Quarry",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "RI0", "RQUG" }
        },
        RF10 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Marksman",
            Cluster = "Patience",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(0, -328),
            Links = { "RI1", "RPAG" }
        },
        RF11 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Skirmisher",
            Cluster = "Snares",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "RI2", "RSNG" }
        },
        RF12 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Skirmisher",
            Cluster = "Volley",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "RI2", "RVOG" }
        },
        RF13 = {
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
        RF14 = {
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
        RF15 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "RI5", "RL1" }
        },
        RF16 = {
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
        RF17 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Marksman",
            Cluster = "Long Draw",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "RLDG", "RQUG" }
        },
        RF18 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Marksman",
            Cluster = "Long Draw",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-539, -405),
            Links = { "RLDW1", "RLDW2" }
        },
        RF19 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Marksman",
            Cluster = "Patience",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(99, -410),
            Links = { "RPAG", "RSNG" }
        },
        RF20 = {
            Name = "EYE",
            Title = "Sharp Eye",
            Description = "+2% critical damage",
            Side = "Marksman",
            Cluster = "Patience",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-13, -856),
            Links = { "RPAW2", "T1P" }
        },
        RF21 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Marksman",
            Cluster = "Quarry",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-695, 113),
            Links = { "RQUW1", "RQUW2" }
        },
        RF22 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Marksman",
            Cluster = "Quarry",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-702, -112),
            Links = { "RQUW1", "RQUW4" }
        },
        RF23 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Skirmisher",
            Cluster = "Snares",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "RSNG", "RVOG" }
        },
        RF24 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Skirmisher",
            Cluster = "Snares",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(365, -568),
            Links = { "RSNW1", "RSNW2" }
        },
        RF25 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Skirmisher",
            Cluster = "Snares",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(563, -349),
            Links = { "RSNW1", "RSNW4" }
        },
        RF26 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Skirmisher",
            Cluster = "Snares",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(455, -657),
            Links = { "RSNW2", "T2U" }
        },
        RF27 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Skirmisher",
            Cluster = "Snares",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(640, -447),
            Links = { "RSNW4", "T2U" }
        },
        RF28 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "RTPC", "RTPW2" }
        },
        RF29 = {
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
        RF30 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Skirmisher",
            Cluster = "Volley",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(699, -114),
            Links = { "RVOW1", "RVOW2" }
        },
        RF31 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Skirmisher",
            Cluster = "Volley",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(699, 114),
            Links = { "RVOW1", "RVOW4" }
        },
        RF32 = {
            Name = "FLETCH",
            Title = "Fletching",
            Description = "+1% physical damage",
            Side = "Skirmisher",
            Cluster = "Volley",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(878, -112),
            Links = { "RVOW2", "T3U" }
        },
        RF33 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Skirmisher",
            Cluster = "Volley",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(878, 112),
            Links = { "RVOW4", "T3U" }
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
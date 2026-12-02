-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Slayer", "Guardian" },
    StartLinks = { "WI0", "WI1", "WI2", "WI3", "WI4", "WI5" },
    Nodes = {
        WI0 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "Start", "WF13", "WI1", "WI5", "WSK", "WWSG" }
        },
        WI1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "Start", "WF11", "WI0", "WI2", "WSK" }
        },
        WI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "Start", "WF25", "WF29", "WGK", "WI1", "WI3" }
        },
        WI3 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "Start", "WF30", "WGK", "WHGG", "WI2", "WI4" }
        },
        WI4 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "Start", "WF17", "WF31", "WI3", "WI5" }
        },
        WI5 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-171, 99),
            Links = { "Start", "WF32", "WF33", "WI0", "WI4" }
        },
        WEDG = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slayer",
            Cluster = "Edge",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "WEDW1", "WF13", "WF14", "WL1" }
        },
        WEDW1 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slayer",
            Cluster = "Edge",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "T2P", "WEDG", "WF15", "WF16" }
        },
        WEDW2 = {
            Name = "CRIT",
            Title = "Cleave",
            Description = "+2% critical damage",
            Side = "Slayer",
            Cluster = "Edge",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-792, 223),
            Links = { "T2P", "WF15", "WF2" }
        },
        OFF7 = {
            Name = "CRIT",
            Title = "Brutal Blows",
            Description = "+8% critical damage",
            NodeType = "Special",
            Side = "Slayer",
            Cluster = "Edge",
            Stats = {
                CritDamage = 8
            },
            Position = Vector2.new(-1017, 21),
            Links = { "T2P", "WEDX", "WF2", "WF3" }
        },
        WEDW4 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slayer",
            Cluster = "Edge",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-809, -214),
            Links = { "T2P", "WF16", "WF3" }
        },
        T2P = {
            Name = "SURGE",
            Title = "Action Surge",
            Description = "Strike follows up with a second hit for 20% of its damage.",
            NodeType = "Milestone",
            Side = "Slayer",
            Cluster = "Edge",
            Grants = {
                Passive = "ActionSurge"
            },
            Position = Vector2.new(-795, 4),
            Links = { "OFF7", "WEDW1", "WEDW2", "WEDW4" }
        },
        WEDX = {
            Name = "EDGE",
            Title = "Follow Through",
            Description = "After you land a critical hit, your next Strike can\'t be dodged.",
            NodeType = "Milestone",
            Side = "Slayer",
            Cluster = "Edge",
            Grants = {
                Passive = "FollowThrough"
            },
            Position = Vector2.new(-974, 248),
            Links = { "OFF7" }
        },
        WWSG = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slayer",
            Cluster = "Wide Swing",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "WBWG", "WF14", "WI0", "WWSW1" }
        },
        WWSW1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Slayer",
            Cluster = "Wide Swing",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-396, -449),
            Links = { "WF38", "WF9", "WWSG", "WWSW4" }
        },
        WWSW2 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slayer",
            Cluster = "Wide Swing",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-670, -426),
            Links = { "WF38", "WWSW3" }
        },
        WWSW3 = {
            Name = "SPIN",
            Title = "Reaping Spin",
            Description = "Whirlwind Slashes leaves every enemy it hits Vulnerable for 2 turns.",
            NodeType = "Special",
            Side = "Slayer",
            Cluster = "Wide Swing",
            Grants = {
                Upgrade = "ReapingSpin"
            },
            Position = Vector2.new(-844, -400),
            Links = { "WWSW2" }
        },
        WWSW4 = {
            Name = "CRIT",
            Title = "Honed Edge",
            Description = "+3% critical chance",
            Side = "Slayer",
            Cluster = "Wide Swing",
            Stats = {
                CritChance = 3
            },
            Position = Vector2.new(-417, -643),
            Links = { "WWSW1" }
        },
        T3U = {
            Name = "TEMPEST",
            Title = "Tempest",
            Description = "Whirlwind spins after the second cost 7 mana instead of 10.",
            NodeType = "Milestone",
            Side = "Slayer",
            Cluster = "Wide Swing",
            Grants = {
                Upgrade = "Tempest"
            },
            Position = Vector2.new(-607, -645),
            Links = { "WF9", "WWSX" }
        },
        WWSX = {
            Name = "STORM",
            Title = "Bladestorm",
            Description = "When Whirlwind Slashes hits 3 or more enemies, its cooldown is 1 turn shorter.",
            NodeType = "Milestone",
            Side = "Slayer",
            Cluster = "Wide Swing",
            Grants = {
                Upgrade = "Bladestorm"
            },
            Position = Vector2.new(-786, -688),
            Links = { "T3U" }
        },
        WBWG = {
            Name = "EYE",
            Title = "Whetted",
            Description = "+2% critical damage",
            Side = "Slayer",
            Cluster = "Bladework",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-113, -426),
            Links = { "WBWW1", "WF11", "WF12", "WWSG" }
        },
        WBWW1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Slayer",
            Cluster = "Bladework",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(18, -577),
            Links = { "T4U", "WBWG" }
        },
        WBWW2 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slayer",
            Cluster = "Bladework",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "WBWW3", "WF10" }
        },
        WBWW3 = {
            Name = "CUT",
            Title = "Cut Them Down",
            Description = "Charged Strike deals 25% more damage to enemies below half health.",
            NodeType = "Special",
            Side = "Slayer",
            Cluster = "Bladework",
            Grants = {
                Upgrade = "CutThemDown"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "WBWW2", "WBWW4", "WBWX" }
        },
        WBWW4 = {
            Name = "STR",
            Title = "Ox Strength",
            Description = "+3 Strength",
            Side = "Slayer",
            Cluster = "Bladework",
            Bonuses = {
                Strength = 3
            },
            Position = Vector2.new(160, -1086),
            Links = { "WBWW3" }
        },
        T4U = {
            Name = "EXECUTE",
            Title = "Executioner",
            Description = "Retribution\'s second slash deals 50% more damage to enemies below 40% health.",
            NodeType = "Milestone",
            Side = "Slayer",
            Cluster = "Bladework",
            Grants = {
                Upgrade = "Executioner"
            },
            Position = Vector2.new(-88, -711),
            Links = { "WBWW1", "WF10" }
        },
        WBWX = {
            Name = "KILL",
            Title = "Clean Kill",
            Description = "When Retribution kills an enemy, its cooldown is 2 turns shorter.",
            NodeType = "Milestone",
            Side = "Slayer",
            Cluster = "Bladework",
            Grants = {
                Upgrade = "CleanKill"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "WBWW3" }
        },
        WSWG = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "WF12", "WF26", "WF29", "WSWW1" }
        },
        WSWW1 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(425, -422),
            Links = { "DEF7", "WF35", "WF36", "WSWG" }
        },
        WSWW2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(377, -761),
            Links = { "WF1", "WF35", "WF7" }
        },
        T3P = {
            Name = "HOLD",
            Title = "Hold the Line",
            Description = "While you Guard, enemies are far more likely to target you. Every block restores 3 mana.",
            NodeType = "Special",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Grants = {
                Passive = "HoldTheLine"
            },
            Position = Vector2.new(732, -699),
            Links = { "DEF7", "T1P", "WF7", "WF8" }
        },
        WSWW4 = {
            Name = "GUARD",
            Title = "Steel Nerves",
            Description = "Guarding also shakes off your longest harmful effect",
            NodeType = "Special",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Perks = {
                GuardCleanse = 1
            },
            Position = Vector2.new(734, -379),
            Links = { "DEF7", "WF36", "WF8" }
        },
        DEF7 = {
            Name = "WALL",
            Title = "Iron Wall",
            Description = "Blocks stop an extra 4% of the damage, and you start each run with a Scrap Buckler",
            NodeType = "Milestone",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Stats = {
                BlockAmount = 4
            },
            Perks = {
                StartingBuckler = 1
            },
            Position = Vector2.new(581, -536),
            Links = { "T3P", "WF1", "WSWW1", "WSWW4" }
        },
        T1P = {
            Name = "RIPOSTE",
            Title = "Riposte",
            Description = "After you block an attack, your next Strike deals 50% more damage.",
            NodeType = "Milestone",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Grants = {
                Passive = "Riposte"
            },
            Position = Vector2.new(872, -514),
            Links = { "T3P" }
        },
        WHGG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "WF25", "WF26", "WHGW1", "WI3", "WRPG" }
        },
        WHGW1 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "WF27", "WF28", "WHGG", "WHGW3" }
        },
        WHGW2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "WF23", "WF27" }
        },
        WHGW3 = {
            Name = "RALLY",
            Title = "Rallying Breath",
            Description = "Second Wind restores 10 mana instead of 5 and heals each ally for half as much.",
            NodeType = "Milestone",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Grants = {
                Upgrade = "RallyingBreath"
            },
            Position = Vector2.new(787, 0),
            Links = { "WHGC", "WHGW1" }
        },
        WHGW4 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(789, 232),
            Links = { "WF24", "WF28" }
        },
        WHGC = {
            Name = "SHOULDER",
            Title = "Shoulder the Blow",
            Description = "Once a fight, when an ally drops below half health, you Taunt every enemy for 1 turn.",
            NodeType = "Milestone",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Grants = {
                Passive = "ShoulderTheBlow"
            },
            Position = Vector2.new(1002, 0),
            Links = { "T4P", "WF23", "WF24", "WHGW3" }
        },
        T4P = {
            Name = "STAND",
            Title = "Last Stand",
            Description = "Once between camps, a hit that would kill you leaves you at 1 health instead.",
            NodeType = "Milestone",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Grants = {
                Passive = "LastStand"
            },
            Position = Vector2.new(1043, 193),
            Links = { "WHGC" }
        },
        WRPG = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Guardian",
            Cluster = "Reprisal",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(322, 322),
            Links = { "WF30", "WHGG", "WL2", "WRPW1" }
        },
        WRPW1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Guardian",
            Cluster = "Reprisal",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(388, 450),
            Links = { "WF34", "WF6", "WRPG", "WRPW4" }
        },
        WRPW2 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Guardian",
            Cluster = "Reprisal",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(679, 421),
            Links = { "WF34", "WRPW3" }
        },
        WRPW3 = {
            Name = "RETORT",
            Title = "Heavy Retort",
            Description = "Retribution\'s first slash leaves the target Sundered for 2 turns.",
            NodeType = "Special",
            Side = "Guardian",
            Cluster = "Reprisal",
            Grants = {
                Upgrade = "HeavyRetort"
            },
            Position = Vector2.new(844, 400),
            Links = { "WRPW2" }
        },
        WRPW4 = {
            Name = "STR",
            Title = "Ox Strength",
            Description = "+3 Strength",
            Side = "Guardian",
            Cluster = "Reprisal",
            Bonuses = {
                Strength = 3
            },
            Position = Vector2.new(417, 643),
            Links = { "WRPW1" }
        },
        T1U = {
            Name = "SUNDER",
            Title = "Sundering Blow",
            Description = "Charged Strike also leaves the target Sundered, dealing 10% less damage on its next turn.",
            NodeType = "Milestone",
            Side = "Guardian",
            Cluster = "Reprisal",
            Grants = {
                Upgrade = "SunderingBlow"
            },
            Position = Vector2.new(647, 605),
            Links = { "WF6", "WRPX" }
        },
        WRPX = {
            Name = "GRIT",
            Title = "Hard Won",
            Description = "Grit\'s cap rises from 30% to 40%.",
            NodeType = "Milestone",
            Side = "Guardian",
            Cluster = "Reprisal",
            Perks = {
                GritCap = 10
            },
            Position = Vector2.new(688, 785),
            Links = { "T1U" }
        },
        WENG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "WENW1", "WF17", "WF18", "WL2" }
        },
        WENW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(-1, 626),
            Links = { "PRO6", "WENG", "WF19", "WF20" }
        },
        WENW2 = {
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
            Links = { "WF19", "WF21", "WF4" }
        },
        WENW3 = {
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
            Links = { "PRO6", "T2U", "WF21", "WF22" }
        },
        WENW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-280, 795),
            Links = { "WF20", "WF22", "WF5" }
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
            Links = { "WENW1", "WENW3", "WF4", "WF5" }
        },
        T2U = {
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
            Links = { "WENW3" }
        },
        WTPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "WF18", "WF33", "WL1", "WTPW1" }
        },
        WTPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "WTPC", "WTPG" }
        },
        WTPW2 = {
            Name = "BLOCK",
            Title = "Shield Rhythm",
            Description = "In Flow, +6% block chance",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowBlock = 6
            },
            Position = Vector2.new(-742, 605),
            Links = { "WF37", "WTPW3" }
        },
        WTPW3 = {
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
            Links = { "RHY5", "WTPW2", "WTPW4" }
        },
        WTPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "WTPW3" }
        },
        WTPC = {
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
            Links = { "WF37", "WTPW1" }
        },
        RHY5 = {
            Name = "WALL",
            Title = "Iron Tempo",
            Description = "Each Peak Primes your next attack",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakPrime = 15
            },
            Position = Vector2.new(-567, 951),
            Links = { "WTPW3" }
        },
        WL1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "WEDG", "WF32", "WTPG" }
        },
        WL2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "WENG", "WF31", "WRPG" }
        },
        WSK = {
            Name = "SLAYER",
            Title = "No Quarter",
            Description = "When your attack kills an enemy, strike again at once for half a Strike\'s damage (once per turn). Your blocks stop 15% less damage.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Slayer",
            Cluster = "Hub",
            Stats = {
                BlockAmount = -15
            },
            Grants = {
                Passive = "NoQuarter"
            },
            RequiresSide = {
                Side = "Slayer",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "WI0", "WI1" }
        },
        WGK = {
            Name = "GUARDIAN",
            Title = "Bear the Brunt",
            Description = "Retribution adds twice the damage you blocked, and its cap rises from 20 to 30. Retribution\'s cooldown is 1 turn longer.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Guardian",
            Cluster = "Hub",
            Grants = {
                Passive = "BearTheBrunt"
            },
            RequiresSide = {
                Side = "Guardian",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "WI2", "WI3" }
        },
        WF1 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(475, -656),
            Links = { "DEF7", "WSWW2" }
        },
        WF2 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slayer",
            Cluster = "Edge",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "OFF7", "WEDW2" }
        },
        WF3 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slayer",
            Cluster = "Edge",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "OFF7", "WEDW4" }
        },
        WF4 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(143, 789),
            Links = { "PRO6", "WENW2" }
        },
        WF5 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-140, 772),
            Links = { "PRO6", "WENW4" }
        },
        WF6 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Guardian",
            Cluster = "Reprisal",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(504, 533),
            Links = { "T1U", "WRPW1" }
        },
        WF7 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(573, -739),
            Links = { "T3P", "WSWW2" }
        },
        WF8 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(726, -540),
            Links = { "T3P", "WSWW4" }
        },
        WF9 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slayer",
            Cluster = "Wide Swing",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-528, -505),
            Links = { "T3U", "WWSW1" }
        },
        WF10 = {
            Name = "EYE",
            Title = "Whetted",
            Description = "+2% critical damage",
            Side = "Slayer",
            Cluster = "Bladework",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-13, -856),
            Links = { "T4U", "WBWW2" }
        },
        WF11 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Slayer",
            Cluster = "Bladework",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(0, -328),
            Links = { "WBWG", "WI1" }
        },
        WF12 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slayer",
            Cluster = "Bladework",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(99, -411),
            Links = { "WBWG", "WSWG" }
        },
        WF13 = {
            Name = "CRIT",
            Title = "Cleave",
            Description = "+2% critical damage",
            Side = "Slayer",
            Cluster = "Edge",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-314, -50),
            Links = { "WEDG", "WI0" }
        },
        WF14 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Slayer",
            Cluster = "Edge",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "WEDG", "WWSG" }
        },
        WF15 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slayer",
            Cluster = "Edge",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-695, 113),
            Links = { "WEDW1", "WEDW2" }
        },
        WF16 = {
            Name = "CRIT",
            Title = "Keen Edge",
            Description = "+1% critical chance",
            Side = "Slayer",
            Cluster = "Edge",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-702, -112),
            Links = { "WEDW1", "WEDW4" }
        },
        WF17 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "WENG", "WI4" }
        },
        WF18 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "WENG", "WTPG" }
        },
        WF19 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(144, 663),
            Links = { "WENW1", "WENW2" }
        },
        WF20 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-149, 647),
            Links = { "WENW1", "WENW4" }
        },
        WF21 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(124, 918),
            Links = { "WENW2", "WENW3" }
        },
        WF22 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-135, 901),
            Links = { "WENW3", "WENW4" }
        },
        WF23 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(881, -114),
            Links = { "WHGC", "WHGW2" }
        },
        WF24 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(881, 114),
            Links = { "WHGC", "WHGW4" }
        },
        WF25 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "WHGG", "WI2" }
        },
        WF26 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "WHGG", "WSWG" }
        },
        WF27 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(696, -116),
            Links = { "WHGW1", "WHGW2" }
        },
        WF28 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Guardian",
            Cluster = "Hold Ground",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(696, 116),
            Links = { "WHGW1", "WHGW4" }
        },
        WF29 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "WI2", "WSWG" }
        },
        WF30 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Guardian",
            Cluster = "Reprisal",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(247, 211),
            Links = { "WI3", "WRPG" }
        },
        WF31 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "WI4", "WL2" }
        },
        WF32 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "WI5", "WL1" }
        },
        WF33 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "WI5", "WTPG" }
        },
        WF34 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Guardian",
            Cluster = "Reprisal",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(532, 405),
            Links = { "WRPW1", "WRPW2" }
        },
        WF35 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(385, -566),
            Links = { "WSWW1", "WSWW2" }
        },
        WF36 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Guardian",
            Cluster = "Shieldwall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(571, -390),
            Links = { "WSWW1", "WSWW4" }
        },
        WF37 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "WTPC", "WTPW2" }
        },
        WF38 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Slayer",
            Cluster = "Wide Swing",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-529, -377),
            Links = { "WWSW1", "WWSW2" }
        }
    }
};
-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Haven", "Crusader" },
    StartLinks = { "AI0", "AI1", "AI2", "AI3", "AI4", "AI5" },
    Nodes = {
        AI0 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "ACK", "AF1", "AI1", "AI5", "ASGG", "Start" }
        },
        AI1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "ACK", "AF7", "AI0", "AI2", "Start" }
        },
        AI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "AF8", "AF9", "AHK", "AI1", "AI3", "Start" }
        },
        AI3 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "AF10", "AHK", "AI2", "AI4", "ASWG", "Start" }
        },
        AI4 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "AF11", "AF12", "AI3", "AI5", "Start" }
        },
        AI5 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-171, 99),
            Links = { "AF13", "AF14", "AI0", "AI4", "Start" }
        },
        AFVG = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Crusader",
            Cluster = "Fervor",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "AF1", "AF2", "AFVW1", "AL1" }
        },
        AFVW1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Crusader",
            Cluster = "Fervor",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "AF3", "AF4", "AFVG", "T2U" }
        },
        AFVW2 = {
            Name = "LONGSWORD",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Crusader",
            Cluster = "Fervor",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-792, 223),
            Links = { "AF3", "AF5", "T2U" }
        },
        OFF7 = {
            Name = "ZEAL",
            Title = "Radiant Edge",
            Description = "Zeal\'s damage bonus is 25% instead of 20%",
            NodeType = "Special",
            Side = "Crusader",
            Cluster = "Fervor",
            Perks = {
                ZealBonus = 5
            },
            Position = Vector2.new(-1017, 21),
            Links = { "AF5", "AF6", "T2U", "T3P" }
        },
        AFVW4 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Crusader",
            Cluster = "Fervor",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-809, -214),
            Links = { "AF4", "AF6", "T2U" }
        },
        T2U = {
            Name = "TWINEDGE",
            Title = "Twin Edge",
            Description = "On a turn you switch stance, Hallowed Cut strikes twice for 60% each.",
            NodeType = "Milestone",
            Side = "Crusader",
            Cluster = "Fervor",
            Grants = {
                Upgrade = "TwinEdge"
            },
            Position = Vector2.new(-795, 4),
            Links = { "AFVW1", "AFVW2", "AFVW4", "OFF7" }
        },
        T3P = {
            Name = "VANGUARD",
            Title = "Vanguard",
            Description = "After a switch, your next Rebuke or Smiting Blow costs no mana.",
            NodeType = "Milestone",
            Side = "Crusader",
            Cluster = "Fervor",
            Grants = {
                Passive = "Vanguard"
            },
            Position = Vector2.new(-974, 248),
            Links = { "OFF7" }
        },
        ASGG = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Crusader",
            Cluster = "Sigil",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "AF2", "AI0", "AJDG", "ASGW1" }
        },
        ASGW1 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Crusader",
            Cluster = "Sigil",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-402, -457),
            Links = { "AF18", "ASGG", "ASGW4", "T3U" }
        },
        ASGW2 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Crusader",
            Cluster = "Sigil",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-685, -423),
            Links = { "AF18", "ASGS" }
        },
        ASGS = {
            Name = "HOLY",
            Title = "Humbling Ground",
            Description = "Consecrate\'s hit leaves every enemy it strikes with Weakness for 2 turns.",
            NodeType = "Special",
            Side = "Crusader",
            Cluster = "Sigil",
            Perks = {
                ConsecrateWeaken = 2
            },
            Position = Vector2.new(-847, -400),
            Links = { "ASGW2" }
        },
        ASGW4 = {
            Name = "LONGSWORD",
            Title = "Greater Keen Edge",
            Description = "+6% critical damage",
            Side = "Crusader",
            Cluster = "Sigil",
            Stats = {
                CritDamage = 6
            },
            Position = Vector2.new(-417, -645),
            Links = { "ASGW1" }
        },
        T3U = {
            Name = "BLAZING",
            Title = "Blazing Sigil",
            Description = "Consecrate heals and sets Holy Flame on every pulse, at 60% each, whatever your stance.",
            NodeType = "Milestone",
            Side = "Crusader",
            Cluster = "Sigil",
            Grants = {
                Upgrade = "BlazingSigil"
            },
            Position = Vector2.new(-576, -579),
            Links = { "ASGW1", "ASGX" }
        },
        ASGX = {
            Name = "HOLY",
            Title = "Pyrebrand",
            Description = "When an enemy burning with your Holy Flame dies, the flame leaps to another enemy.",
            NodeType = "Milestone",
            Side = "Crusader",
            Cluster = "Sigil",
            Grants = {
                Passive = "Pyrebrand"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T3U" }
        },
        AJDG = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Crusader",
            Cluster = "Judgement",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-112, -426),
            Links = { "AF15", "AF7", "AJDW1", "ASGG" }
        },
        AJDW1 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Crusader",
            Cluster = "Judgement",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(18, -577),
            Links = { "AJDG", "T4U" }
        },
        AJDW2 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Crusader",
            Cluster = "Judgement",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "AF16", "AJDS" }
        },
        AJDS = {
            Name = "STEP",
            Title = "Measured Step",
            Description = "Guarding also flips your stance",
            NodeType = "Special",
            Side = "Crusader",
            Cluster = "Judgement",
            Perks = {
                GuardFlip = 1
            },
            Position = Vector2.new(-47, -1056),
            Links = { "AJDW2", "AJDW4", "AJDX" }
        },
        AJDW4 = {
            Name = "LONGSWORD",
            Title = "Greater Keen Edge",
            Description = "+6% critical damage",
            Side = "Crusader",
            Cluster = "Judgement",
            Stats = {
                CritDamage = 6
            },
            Position = Vector2.new(160, -1086),
            Links = { "AJDS" }
        },
        T4U = {
            Name = "MERCILESS",
            Title = "Merciless",
            Description = "Final Judgement\'s Zeal verdict kills a non-boss target under 20% health outright, and a kill gives back 15 mana.",
            NodeType = "Milestone",
            Side = "Crusader",
            Cluster = "Judgement",
            Grants = {
                Upgrade = "Merciless"
            },
            Position = Vector2.new(-88, -711),
            Links = { "AF16", "AJDW1" }
        },
        AJDX = {
            Name = "ZEAL",
            Title = "Second Verdict",
            Description = "After Final Judgement, your next Smiting Blow deals 50% more.",
            NodeType = "Milestone",
            Side = "Crusader",
            Cluster = "Judgement",
            Grants = {
                Upgrade = "SecondVerdict"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "AJDS" }
        },
        AVWG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Haven",
            Cluster = "Vow",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "AF15", "AF19", "AF9", "AVWW1" }
        },
        AVWW1 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Haven",
            Cluster = "Vow",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(447, -443),
            Links = { "AF28", "AF29", "AVWG", "T1P" }
        },
        AVWW2 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Haven",
            Cluster = "Vow",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(363, -765),
            Links = { "AF26", "AF28", "AF30" }
        },
        AVWS = {
            Name = "SHELTER",
            Title = "Steadfast Vow",
            Description = "Oath of Arms lasts 1 more of your turns.",
            NodeType = "Special",
            Side = "Haven",
            Cluster = "Vow",
            Perks = {
                OathTurns = 1
            },
            Position = Vector2.new(744, -698),
            Links = { "AF26", "AF27", "T1P", "T4P" }
        },
        AVWW4 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Haven",
            Cluster = "Vow",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(759, -369),
            Links = { "AF27", "AF29", "AF31" }
        },
        T1P = {
            Name = "SWORN",
            Title = "Sworn Shield",
            Description = "Oath of Arms on an ally also gives it to you.",
            NodeType = "Milestone",
            Side = "Haven",
            Cluster = "Vow",
            Grants = {
                Passive = "SwornShield"
            },
            Position = Vector2.new(597, -596),
            Links = { "AF30", "AF31", "AVWS", "AVWW1" }
        },
        T4P = {
            Name = "BEARER",
            Title = "Shieldbearer",
            Description = "Once per fight, when you or an ally drops below 40% health, you switch to Aegis, paying out twice, and swear Oath of Arms over them, for free.",
            NodeType = "Milestone",
            Side = "Haven",
            Cluster = "Vow",
            Grants = {
                Passive = "Shieldbearer"
            },
            Position = Vector2.new(877, -509),
            Links = { "AVWS" }
        },
        ASWG = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Haven",
            Cluster = "Steelward",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "AF19", "AF8", "AI3", "ARKG", "ASWW1" }
        },
        ASWW1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Haven",
            Cluster = "Steelward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "AF20", "AF21", "ASWG", "ASWS" }
        },
        ASWW2 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Haven",
            Cluster = "Steelward",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "AF20", "AF22" }
        },
        ASWS = {
            Name = "BLOCK",
            Title = "Deep Brace",
            Description = "Hallowed Cut\'s Braced cuts 20% of the damage instead of 10%.",
            NodeType = "Special",
            Side = "Haven",
            Cluster = "Steelward",
            Perks = {
                BracedCut = 10
            },
            Position = Vector2.new(787, 0),
            Links = { "ASWW1", "DEF7" }
        },
        ASWW4 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Haven",
            Cluster = "Steelward",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(789, 232),
            Links = { "AF21", "AF23" }
        },
        DEF7 = {
            Name = "SHELTER",
            Title = "Lightward",
            Description = "Steeled cuts 20% of the damage instead of 15%",
            NodeType = "Milestone",
            Side = "Haven",
            Cluster = "Steelward",
            Perks = {
                SteeledCut = 5
            },
            Position = Vector2.new(1002, 0),
            Links = { "AF22", "AF23", "ASWS", "T2P" }
        },
        T2P = {
            Name = "UNSHAKEN",
            Title = "Unshaken",
            Description = "Switching into Aegis makes you Steeled for 1 of your turns.",
            NodeType = "Milestone",
            Side = "Haven",
            Cluster = "Steelward",
            Grants = {
                Passive = "Unshaken"
            },
            Position = Vector2.new(1043, 193),
            Links = { "DEF7" }
        },
        ARKG = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Haven",
            Cluster = "Reckoning",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(322, 322),
            Links = { "AF10", "AL2", "ARKW1", "ASWG" }
        },
        ARKW1 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Haven",
            Cluster = "Reckoning",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "AF17", "ARKG", "ARKW4", "T1U" }
        },
        ARKW2 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Haven",
            Cluster = "Reckoning",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(685, 423),
            Links = { "AF17", "ARKS" }
        },
        ARKS = {
            Name = "GUARD",
            Title = "Challenge",
            Description = "Rebuke cast in Aegis makes you Taunting until your next turn.",
            NodeType = "Special",
            Side = "Haven",
            Cluster = "Reckoning",
            Perks = {
                RebukeTaunt = 1
            },
            Position = Vector2.new(847, 400),
            Links = { "ARKW2" }
        },
        ARKW4 = {
            Name = "CON",
            Title = "Iron Constitution",
            Description = "+3 Constitution",
            Side = "Haven",
            Cluster = "Reckoning",
            Bonuses = {
                Constitution = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "ARKW1" }
        },
        T1U = {
            Name = "SHELTERSMITE",
            Title = "Smite from Shelter",
            Description = "Smiting Blow deals 4 more when cast in Aegis.",
            NodeType = "Milestone",
            Side = "Haven",
            Cluster = "Reckoning",
            Grants = {
                Upgrade = "SmiteFromShelter"
            },
            Position = Vector2.new(576, 579),
            Links = { "ARKW1", "ARKX" }
        },
        ARKX = {
            Name = "MEND",
            Title = "Holy Resolve",
            Description = "Hallowed Cut cast in Aegis also heals you for 4% of your max health.",
            NodeType = "Milestone",
            Side = "Haven",
            Cluster = "Reckoning",
            Grants = {
                Upgrade = "HolyResolve"
            },
            Position = Vector2.new(685, 772),
            Links = { "T1U" }
        },
        AWFG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "AF12", "AF25", "AL2", "AWFW1" }
        },
        AWFW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(2, 604),
            Links = { "AF32", "AF33", "AWFG", "PRO6" }
        },
        AWFW2 = {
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
            Links = { "AF32", "AF34", "PRO6" }
        },
        AWFW3 = {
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
            Links = { "AF34", "AF35", "AWFX", "PRO6" }
        },
        AWFW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-223, 792),
            Links = { "AF33", "AF35", "PRO6" }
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
            Links = { "AWFW1", "AWFW2", "AWFW3", "AWFW4" }
        },
        AWFX = {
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
            Links = { "AWFW3" }
        },
        ATPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "AF14", "AF25", "AL1", "ATPW1" }
        },
        ATPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "ATPC", "ATPG" }
        },
        ATPW2 = {
            Name = "ZEAL",
            Title = "Steady Stance",
            Description = "In Flow, your stance\'s bonus is a quarter stronger",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowStance = 25
            },
            Position = Vector2.new(-742, 605),
            Links = { "AF24", "ATPW3" }
        },
        ATPW3 = {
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
            Links = { "ATPW2", "ATPW4", "RHY5" }
        },
        ATPW4 = {
            Name = "FLOW",
            Title = "Steady Heart",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "ATPW3" }
        },
        ATPC = {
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
            Links = { "AF24", "ATPW1" }
        },
        RHY5 = {
            Name = "SHELTER",
            Title = "Twin Vigil",
            Description = "Each Peak gives you your other stance\'s bonus too, until your next turn",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakVigil = 1
            },
            Position = Vector2.new(-567, 951),
            Links = { "ATPW3" }
        },
        AL1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "AF13", "AFVG", "ATPG" }
        },
        AL2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "AF11", "ARKG", "AWFG" }
        },
        ACK = {
            Name = "ZEAL",
            Title = "Holy Wrath",
            Description = "In Zeal, your attacks get +15% critical chance. In Zeal, you take 10% more damage.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Crusader",
            Cluster = "Hub",
            Grants = {
                Passive = "HolyWrath"
            },
            RequiresSide = {
                Side = "Crusader",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "AI0", "AI1" }
        },
        AHK = {
            Name = "SHELTER",
            Title = "Living Shield",
            Description = "Turning to Aegis makes you Taunting. While Taunting, each hit you take heals the most wounded other ally for 10% of its damage. You deal 15% less damage in Aegis.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Haven",
            Cluster = "Hub",
            Grants = {
                Passive = "LivingShield"
            },
            RequiresSide = {
                Side = "Haven",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "AI2", "AI3" }
        },
        AF1 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Crusader",
            Cluster = "Fervor",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "AFVG", "AI0" }
        },
        AF2 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Crusader",
            Cluster = "Fervor",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "AFVG", "ASGG" }
        },
        AF3 = {
            Name = "LONGSWORD",
            Title = "Keen Edge",
            Description = "+2% critical damage",
            Side = "Crusader",
            Cluster = "Fervor",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-695, 113),
            Links = { "AFVW1", "AFVW2" }
        },
        AF4 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Crusader",
            Cluster = "Fervor",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-702, -112),
            Links = { "AFVW1", "AFVW4" }
        },
        AF5 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Crusader",
            Cluster = "Fervor",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "AFVW2", "OFF7" }
        },
        AF6 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Crusader",
            Cluster = "Fervor",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "AFVW4", "OFF7" }
        },
        AF7 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Crusader",
            Cluster = "Judgement",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(0, -328),
            Links = { "AI1", "AJDG" }
        },
        AF8 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Haven",
            Cluster = "Steelward",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "AI2", "ASWG" }
        },
        AF9 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Haven",
            Cluster = "Vow",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "AI2", "AVWG" }
        },
        AF10 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Haven",
            Cluster = "Reckoning",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(247, 211),
            Links = { "AI3", "ARKG" }
        },
        AF11 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "AI4", "AL2" }
        },
        AF12 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "AI4", "AWFG" }
        },
        AF13 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "AI5", "AL1" }
        },
        AF14 = {
            Name = "STR",
            Title = "Strength",
            Description = "+1 Strength",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Strength = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "AI5", "ATPG" }
        },
        AF15 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Crusader",
            Cluster = "Judgement",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(99, -410),
            Links = { "AJDG", "AVWG" }
        },
        AF16 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Crusader",
            Cluster = "Judgement",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-13, -856),
            Links = { "AJDW2", "T4U" }
        },
        AF17 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Haven",
            Cluster = "Reckoning",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "ARKW1", "ARKW2" }
        },
        AF18 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Crusader",
            Cluster = "Sigil",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-539, -405),
            Links = { "ASGW1", "ASGW2" }
        },
        AF19 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Haven",
            Cluster = "Steelward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "ASWG", "AVWG" }
        },
        AF20 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Haven",
            Cluster = "Steelward",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(699, -114),
            Links = { "ASWW1", "ASWW2" }
        },
        AF21 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Haven",
            Cluster = "Steelward",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(699, 114),
            Links = { "ASWW1", "ASWW4" }
        },
        AF22 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Haven",
            Cluster = "Steelward",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(878, -112),
            Links = { "ASWW2", "DEF7" }
        },
        AF23 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Haven",
            Cluster = "Steelward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(878, 112),
            Links = { "ASWW4", "DEF7" }
        },
        AF24 = {
            Name = "PHYS",
            Title = "Heavy Hands",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "ATPC", "ATPW2" }
        },
        AF25 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "ATPG", "AWFG" }
        },
        AF26 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Haven",
            Cluster = "Vow",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(557, -738),
            Links = { "AVWS", "AVWW2" }
        },
        AF27 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Haven",
            Cluster = "Vow",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "AVWS", "AVWW4" }
        },
        AF28 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Haven",
            Cluster = "Vow",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(365, -568),
            Links = { "AVWW1", "AVWW2" }
        },
        AF29 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Haven",
            Cluster = "Vow",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(563, -349),
            Links = { "AVWW1", "AVWW4" }
        },
        AF30 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Haven",
            Cluster = "Vow",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(455, -657),
            Links = { "AVWW2", "T1P" }
        },
        AF31 = {
            Name = "BLOCK",
            Title = "Shield Arm",
            Description = "+1% block chance",
            Side = "Haven",
            Cluster = "Vow",
            Stats = {
                BlockChance = 1
            },
            Position = Vector2.new(640, -447),
            Links = { "AVWW4", "T1P" }
        },
        AF32 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(112, 702),
            Links = { "AWFW1", "AWFW2" }
        },
        AF33 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-113, 695),
            Links = { "AWFW1", "AWFW4" }
        },
        AF34 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(98, 903),
            Links = { "AWFW2", "AWFW3" }
        },
        AF35 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-116, 890),
            Links = { "AWFW3", "AWFW4" }
        }
    }
};
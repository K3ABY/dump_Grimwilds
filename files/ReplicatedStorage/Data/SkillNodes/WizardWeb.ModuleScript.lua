-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Frost", "Arcane" },
    StartLinks = { "ZI0", "ZI1", "ZI2", "ZI3", "ZI4", "ZI5" },
    Nodes = {
        ZI0 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "Start", "ZAK", "ZCAG", "ZF15", "ZI1", "ZI5" }
        },
        ZI1 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "Start", "ZAK", "ZF24", "ZI0", "ZI2" }
        },
        ZI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "Start", "ZF20", "ZF25", "ZFK", "ZI1", "ZI3" }
        },
        ZI3 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "Start", "ZCLG", "ZF26", "ZFK", "ZI2", "ZI4" }
        },
        ZI4 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "Start", "ZF27", "ZF28", "ZI3", "ZI5" }
        },
        ZI5 = {
            Name = "CRIT",
            Title = "Keen Mind",
            Description = "+1% critical chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-171, 99),
            Links = { "Start", "ZF29", "ZF30", "ZI0", "ZI4" }
        },
        ZCHG = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Arcane",
            Cluster = "Charge",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-457, 0),
            Links = { "ZCHW1", "ZF13", "ZF15", "ZL1" }
        },
        ZCHW1 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Arcane",
            Cluster = "Charge",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-626, 3),
            Links = { "T4P", "ZCHG", "ZF18", "ZF19" }
        },
        ZCHW2 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Arcane",
            Cluster = "Charge",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-796, 281),
            Links = { "ZF11", "ZF16", "ZF18" }
        },
        ZCHS = {
            Name = "ARC",
            Title = "Gathered Power",
            Description = "Focusing raises your next Overcharge\'s cap by 0.25x",
            NodeType = "Special",
            Side = "Arcane",
            Cluster = "Charge",
            Perks = {
                FocusCharge = 1
            },
            Position = Vector2.new(-1019, 29),
            Links = { "T4P", "ZCHX", "ZF16", "ZF17" }
        },
        ZCHW4 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Arcane",
            Cluster = "Charge",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-799, -281),
            Links = { "ZF12", "ZF17", "ZF19" }
        },
        T4P = {
            Name = "OVER",
            Title = "Overload",
            Description = "An Overcharge that reaches its cap builds 2 Arcane Charges instead of 1.",
            NodeType = "Milestone",
            Side = "Arcane",
            Cluster = "Charge",
            Grants = {
                Passive = "Overcharge"
            },
            Position = Vector2.new(-841, 3),
            Links = { "ZCHS", "ZCHW1", "ZF11", "ZF12" }
        },
        ZCHX = {
            Name = "OVER",
            Title = "Unbound",
            Description = "An Overcharged spell\'s cooldown is 1 turn shorter.",
            NodeType = "Milestone",
            Side = "Arcane",
            Cluster = "Charge",
            Grants = {
                Upgrade = "Unbound"
            },
            Position = Vector2.new(-984, 258),
            Links = { "ZCHS" }
        },
        ZCAG = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "ZCAW1", "ZF13", "ZI0", "ZLYG" }
        },
        ZCAW1 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-396, -449),
            Links = { "ZCAG", "ZCAW4", "ZF14", "ZF5" }
        },
        ZCAW2 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-670, -426),
            Links = { "OFF7", "ZF14" }
        },
        OFF7 = {
            Name = "ARC",
            Title = "Arcane Mastery",
            Description = "+4% magic damage",
            NodeType = "Special",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Stats = {
                MagicDamage = 4
            },
            Position = Vector2.new(-850, -415),
            Links = { "ZCAW2" }
        },
        ZCAW4 = {
            Name = "CRIT",
            Title = "Honed Edge",
            Description = "+3% critical chance",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Stats = {
                CritChance = 3
            },
            Position = Vector2.new(-417, -643),
            Links = { "ZCAW1" }
        },
        T1P = {
            Name = "ECHO",
            Title = "Arcane Echo",
            Description = "Arcane Bolt is followed by an echo that hits for 25% of its damage.",
            NodeType = "Milestone",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Grants = {
                Passive = "ArcaneEcho"
            },
            Position = Vector2.new(-607, -645),
            Links = { "T4U", "ZF5" }
        },
        T4U = {
            Name = "SINGULAR",
            Title = "Singularity",
            Description = "When Arcane Annihilation\'s barrage ends, the circles collapse into one beam that strikes the enemy with the most health for 8 magic damage, plus 2 for each Arcane Charge spent, and restores 1 mana for each Arcane Charge spent.",
            NodeType = "Milestone",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Grants = {
                Upgrade = "Singularity"
            },
            Position = Vector2.new(-786, -688),
            Links = { "T1P" }
        },
        ZLYG = {
            Name = "MANA",
            Title = "Clear Mind",
            Description = "Focus restores 3 more mana",
            Side = "Arcane",
            Cluster = "Ley",
            Perks = {
                FocusMana = 3
            },
            Position = Vector2.new(-112, -426),
            Links = { "ZCAG", "ZF24", "ZF31", "ZLYW1" }
        },
        ZLYW1 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Arcane",
            Cluster = "Ley",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(18, -577),
            Links = { "T2U", "ZLYG" }
        },
        ZLYW2 = {
            Name = "POTION",
            Title = "Tonic Pouch",
            Description = "Start each run with a Mana Tonic",
            Side = "Arcane",
            Cluster = "Ley",
            Perks = {
                StartingTonic = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "ZF8", "ZLYS" }
        },
        ZLYS = {
            Name = "MANA",
            Title = "Ley Tap",
            Description = "While you are Overflowing, your spells deal 10% more damage.",
            NodeType = "Special",
            Side = "Arcane",
            Cluster = "Ley",
            Grants = {
                Passive = "LeyTap"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "ZLYW2", "ZLYW4", "ZLYX" }
        },
        ZLYW4 = {
            Name = "INT",
            Title = "Keen Mind",
            Description = "+3 Intelligence",
            Side = "Arcane",
            Cluster = "Ley",
            Bonuses = {
                Intelligence = 3
            },
            Position = Vector2.new(160, -1086),
            Links = { "ZLYS" }
        },
        T2U = {
            Name = "FOCUS",
            Title = "Focused Overflow",
            Description = "While you\'re Overflowing, Overcharge has no mana requirement.",
            NodeType = "Milestone",
            Side = "Arcane",
            Cluster = "Ley",
            Grants = {
                Upgrade = "FocusedSiphon"
            },
            Position = Vector2.new(-88, -711),
            Links = { "ZF8", "ZLYW1" }
        },
        ZLYX = {
            Name = "MANA",
            Title = "Wellspring",
            Description = "Arcane Overflow lasts 1 more of your turns.",
            NodeType = "Milestone",
            Side = "Arcane",
            Cluster = "Ley",
            Grants = {
                Upgrade = "Wellspring"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "ZLYS" }
        },
        ZWAG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Frost",
            Cluster = "Ward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "ZF21", "ZF25", "ZF31", "ZWAW1" }
        },
        ZWAW1 = {
            Name = "WARD",
            Title = "Warding Runes",
            Description = "Wards you raise absorb 1 more damage",
            Side = "Frost",
            Cluster = "Ward",
            Perks = {
                WardPower = 1
            },
            Position = Vector2.new(447, -443),
            Links = { "DEF7", "ZF36", "ZF37", "ZWAG" }
        },
        ZWAW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Frost",
            Cluster = "Ward",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(363, -765),
            Links = { "ZF1", "ZF36", "ZF9" }
        },
        T3U = {
            Name = "PURIFY",
            Title = "Purifying Ward",
            Description = "Arcane Barrier wards for 1 more, plus 0.5 per level, and clears one harmful effect from everyone it wards.",
            NodeType = "Special",
            Side = "Frost",
            Cluster = "Ward",
            Grants = {
                Upgrade = "PurifyingWard"
            },
            Position = Vector2.new(744, -698),
            Links = { "DEF7", "T2P", "ZF10", "ZF9" }
        },
        ZWAW4 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Frost",
            Cluster = "Ward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(759, -369),
            Links = { "ZF10", "ZF2", "ZF37" }
        },
        DEF7 = {
            Name = "WARD",
            Title = "Runeweaver",
            Description = "Wards you raise absorb 2 more damage",
            NodeType = "Milestone",
            Side = "Frost",
            Cluster = "Ward",
            Perks = {
                WardPower = 2
            },
            Position = Vector2.new(597, -596),
            Links = { "T3U", "ZF1", "ZF2", "ZWAW1" }
        },
        T2P = {
            Name = "MSHIELD",
            Title = "Mana Shield",
            Description = "While you have mana, 30% of the damage you take is paid from your mana instead, at 2 mana per point.",
            NodeType = "Milestone",
            Side = "Frost",
            Cluster = "Ward",
            Grants = {
                Passive = "ManaShield"
            },
            Position = Vector2.new(877, -509),
            Links = { "T3U" }
        },
        ZCLG = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Frost",
            Cluster = "Chill",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "ZCLW1", "ZF20", "ZF21", "ZI3", "ZSTG" }
        },
        ZCLW1 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Frost",
            Cluster = "Chill",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "ZCLG", "ZCLS", "ZF22", "ZF23" }
        },
        ZCLW2 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Frost",
            Cluster = "Chill",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "ZF22", "ZF6" }
        },
        ZCLS = {
            Name = "FREEZE",
            Title = "Splinter",
            Description = "When Frost Lance hits a Frozen enemy, the enemy beside it gains a stack of Chilled.",
            NodeType = "Special",
            Side = "Frost",
            Cluster = "Chill",
            Grants = {
                Upgrade = "Splinter"
            },
            Position = Vector2.new(787, 0),
            Links = { "T1U", "ZCLW1" }
        },
        ZCLW4 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Frost",
            Cluster = "Chill",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(789, 232),
            Links = { "ZF23", "ZF7" }
        },
        T1U = {
            Name = "FREEZE",
            Title = "Deep Freeze",
            Description = "Frost Lance adds 2 stacks of Chilled instead of 1.",
            NodeType = "Milestone",
            Side = "Frost",
            Cluster = "Chill",
            Grants = {
                Upgrade = "DeepFreeze"
            },
            Position = Vector2.new(1002, 0),
            Links = { "T3P", "ZCLS", "ZF6", "ZF7" }
        },
        T3P = {
            Name = "FROST",
            Title = "Frostbite",
            Description = "Your attacks deal 6% more damage to Chilled enemies for each stack. Frozen enemies count as 3 stacks.",
            NodeType = "Milestone",
            Side = "Frost",
            Cluster = "Chill",
            Grants = {
                Passive = "Frostbite"
            },
            Position = Vector2.new(1043, 193),
            Links = { "T1U" }
        },
        ZSTG = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Frost",
            Cluster = "Storm",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(322, 322),
            Links = { "ZCLG", "ZF26", "ZL2", "ZSTW1" }
        },
        ZSTW1 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Frost",
            Cluster = "Storm",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(388, 450),
            Links = { "ZF32", "ZF33", "ZSTG", "ZSTW4" }
        },
        ZSTW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Frost",
            Cluster = "Storm",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(679, 421),
            Links = { "ZF33", "ZSTS" }
        },
        ZSTS = {
            Name = "FROST",
            Title = "Squall",
            Description = "Blizzard\'s cooldown is 1 turn shorter.",
            NodeType = "Special",
            Side = "Frost",
            Cluster = "Storm",
            Grants = {
                Upgrade = "Squall"
            },
            Position = Vector2.new(844, 400),
            Links = { "ZSTW2" }
        },
        ZSTW4 = {
            Name = "ARC",
            Title = "Surging Power",
            Description = "+3% magic damage",
            Side = "Frost",
            Cluster = "Storm",
            Stats = {
                MagicDamage = 3
            },
            Position = Vector2.new(417, 643),
            Links = { "ZSTW1" }
        },
        ZSTC = {
            Name = "FROST",
            Title = "Snowblind",
            Description = "Blizzard\'s first strike leaves every enemy Blinded for 2 turns.",
            NodeType = "Milestone",
            Side = "Frost",
            Cluster = "Storm",
            Grants = {
                Upgrade = "Snowblind"
            },
            Position = Vector2.new(647, 605),
            Links = { "ZF32", "ZSTX" }
        },
        ZSTX = {
            Name = "FROST",
            Title = "Glacial Wake",
            Description = "Blizzard\'s last strike leaves every enemy it hits Sundered for 2 turns.",
            NodeType = "Milestone",
            Side = "Frost",
            Cluster = "Storm",
            Grants = {
                Upgrade = "GlacialWake"
            },
            Position = Vector2.new(688, 785),
            Links = { "ZSTC" }
        },
        ZWFG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "ZF28", "ZF35", "ZL2", "ZWFW1" }
        },
        ZWFW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(-1, 626),
            Links = { "PRO6", "ZF38", "ZF39", "ZWFG" }
        },
        ZWFW2 = {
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
            Links = { "ZF3", "ZF38", "ZF40" }
        },
        ZWFW3 = {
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
            Links = { "PRO6", "ZF40", "ZF41", "ZWFX" }
        },
        ZWFW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-280, 795),
            Links = { "ZF39", "ZF4", "ZF41" }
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
            Links = { "ZF3", "ZF4", "ZWFW1", "ZWFW3" }
        },
        ZWFX = {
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
            Links = { "ZWFW3" }
        },
        ZTPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "ZF30", "ZF35", "ZL1", "ZTPW1" }
        },
        ZTPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "ZTPC", "ZTPG" }
        },
        ZTPW2 = {
            Name = "MANA",
            Title = "Spell Weave",
            Description = "In Flow, spells give back 3 mana",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowManaBack = 3
            },
            Position = Vector2.new(-742, 605),
            Links = { "ZF34", "ZTPW3" }
        },
        ZTPW3 = {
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
            Links = { "RHY5", "ZTPW2", "ZTPW4" }
        },
        ZTPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "ZTPW3" }
        },
        ZTPC = {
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
            Links = { "ZF34", "ZTPW1" }
        },
        RHY5 = {
            Name = "ARC",
            Title = "Arcane Crest",
            Description = "Each Peak lets your next Overcharge ignore its mana requirement",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakCharge = 1
            },
            Position = Vector2.new(-567, 951),
            Links = { "ZTPW3" }
        },
        ZL1 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "ZCHG", "ZF29", "ZTPG" }
        },
        ZL2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "ZF27", "ZSTG", "ZWFG" }
        },
        ZAK = {
            Name = "ARC",
            Title = "Font of Power",
            Description = "Overcharge gains 3% for each mana beyond the cost instead of 2%. Your max mana is 15 lower.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Arcane",
            Cluster = "Hub",
            Stats = {
                MaxMana = -15
            },
            Perks = {
                OverchargePer = 1
            },
            RequiresSide = {
                Side = "Arcane",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "ZI0", "ZI1" }
        },
        ZFK = {
            Name = "FROST",
            Title = "Rime Mantle",
            Description = "Enemies that hit you gain a stack of Chilled (once per enemy each turn). Frost Lance deals 15% less damage.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Frost",
            Cluster = "Hub",
            Grants = {
                Passive = "RimeMantle"
            },
            RequiresSide = {
                Side = "Frost",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "ZI2", "ZI3" }
        },
        ZF1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Frost",
            Cluster = "Ward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(455, -657),
            Links = { "DEF7", "ZWAW2" }
        },
        ZF2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Frost",
            Cluster = "Ward",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(640, -447),
            Links = { "DEF7", "ZWAW4" }
        },
        ZF3 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(143, 789),
            Links = { "PRO6", "ZWFW2" }
        },
        ZF4 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-140, 772),
            Links = { "PRO6", "ZWFW4" }
        },
        ZF5 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-528, -505),
            Links = { "T1P", "ZCAW1" }
        },
        ZF6 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Frost",
            Cluster = "Chill",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(878, -112),
            Links = { "T1U", "ZCLW2" }
        },
        ZF7 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Frost",
            Cluster = "Chill",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(878, 112),
            Links = { "T1U", "ZCLW4" }
        },
        ZF8 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Arcane",
            Cluster = "Ley",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-13, -856),
            Links = { "T2U", "ZLYW2" }
        },
        ZF9 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Frost",
            Cluster = "Ward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(557, -738),
            Links = { "T3U", "ZWAW2" }
        },
        ZF10 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Frost",
            Cluster = "Ward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "T3U", "ZWAW4" }
        },
        ZF11 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Arcane",
            Cluster = "Charge",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-772, 140),
            Links = { "T4P", "ZCHW2" }
        },
        ZF12 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Arcane",
            Cluster = "Charge",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-788, -141),
            Links = { "T4P", "ZCHW4" }
        },
        ZF13 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "ZCAG", "ZCHG" }
        },
        ZF14 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Arcane",
            Cluster = "Cataclysm",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-529, -377),
            Links = { "ZCAW1", "ZCAW2" }
        },
        ZF15 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Arcane",
            Cluster = "Charge",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "ZCHG", "ZI0" }
        },
        ZF16 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Arcane",
            Cluster = "Charge",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-901, 136),
            Links = { "ZCHS", "ZCHW2" }
        },
        ZF17 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Arcane",
            Cluster = "Charge",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-917, -124),
            Links = { "ZCHS", "ZCHW4" }
        },
        ZF18 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Arcane",
            Cluster = "Charge",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-647, 151),
            Links = { "ZCHW1", "ZCHW2" }
        },
        ZF19 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Arcane",
            Cluster = "Charge",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-661, -142),
            Links = { "ZCHW1", "ZCHW4" }
        },
        ZF20 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Frost",
            Cluster = "Chill",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "ZCLG", "ZI2" }
        },
        ZF21 = {
            Name = "DODGE",
            Title = "Blink Step",
            Description = "+1% dodge chance",
            Side = "Frost",
            Cluster = "Chill",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "ZCLG", "ZWAG" }
        },
        ZF22 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Frost",
            Cluster = "Chill",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(699, -114),
            Links = { "ZCLW1", "ZCLW2" }
        },
        ZF23 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Frost",
            Cluster = "Chill",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(699, 114),
            Links = { "ZCLW1", "ZCLW4" }
        },
        ZF24 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Arcane",
            Cluster = "Ley",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(0, -328),
            Links = { "ZI1", "ZLYG" }
        },
        ZF25 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Frost",
            Cluster = "Ward",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "ZI2", "ZWAG" }
        },
        ZF26 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Frost",
            Cluster = "Storm",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(247, 211),
            Links = { "ZI3", "ZSTG" }
        },
        ZF27 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "ZI4", "ZL2" }
        },
        ZF28 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "ZI4", "ZWFG" }
        },
        ZF29 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "ZI5", "ZL1" }
        },
        ZF30 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "ZI5", "ZTPG" }
        },
        ZF31 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Arcane",
            Cluster = "Ley",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(99, -410),
            Links = { "ZLYG", "ZWAG" }
        },
        ZF32 = {
            Name = "INT",
            Title = "Intelligence",
            Description = "+1 Intelligence",
            Side = "Frost",
            Cluster = "Storm",
            Bonuses = {
                Intelligence = 1
            },
            Position = Vector2.new(504, 533),
            Links = { "ZSTC", "ZSTW1" }
        },
        ZF33 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Frost",
            Cluster = "Storm",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(532, 405),
            Links = { "ZSTW1", "ZSTW2" }
        },
        ZF34 = {
            Name = "ARC",
            Title = "Spellcraft",
            Description = "+1% magic damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                MagicDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "ZTPC", "ZTPW2" }
        },
        ZF35 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "ZTPG", "ZWFG" }
        },
        ZF36 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Frost",
            Cluster = "Ward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(365, -568),
            Links = { "ZWAW1", "ZWAW2" }
        },
        ZF37 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Frost",
            Cluster = "Ward",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(563, -349),
            Links = { "ZWAW1", "ZWAW4" }
        },
        ZF38 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(144, 663),
            Links = { "ZWFW1", "ZWFW2" }
        },
        ZF39 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-149, 647),
            Links = { "ZWFW1", "ZWFW4" }
        },
        ZF40 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(124, 918),
            Links = { "ZWFW2", "ZWFW3" }
        },
        ZF41 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-135, 901),
            Links = { "ZWFW3", "ZWFW4" }
        }
    }
};
-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Grace", "Judgment" },
    StartLinks = { "PI0", "PI1", "PI2", "PI3", "PI4", "PI5" },
    Nodes = {
        PI0 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "PDFG", "PF15", "PI1", "PI5", "PJK", "Start" }
        },
        PI1 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "PF19", "PI0", "PI2", "PJK", "Start" }
        },
        PI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "PF20", "PF5", "PGK", "PI1", "PI3", "Start" }
        },
        PI3 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(171, 99),
            Links = { "PF12", "PGK", "PI2", "PI4", "PMNG", "Start" }
        },
        PI4 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "PF21", "PF22", "PI3", "PI5", "Start" }
        },
        PI5 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-171, 99),
            Links = { "PF23", "PF24", "PI0", "PI4", "Start" }
        },
        PCHG = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Judgment",
            Cluster = "Chains",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "PCHW1", "PF14", "PF15", "PL1" }
        },
        PCHW1 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Judgment",
            Cluster = "Chains",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "PCHG", "PF16", "PF17", "T4P" }
        },
        PCHW2 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Judgment",
            Cluster = "Chains",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-792, 223),
            Links = { "PF16", "PF3", "T4P" }
        },
        OFF7 = {
            Name = "PURIFY",
            Title = "Purifier",
            Description = "+10% holy damage to Hollowed enemies",
            NodeType = "Special",
            Side = "Judgment",
            Cluster = "Chains",
            Perks = {
                HollowedHoly = 10
            },
            Position = Vector2.new(-1017, 21),
            Links = { "PCHX", "PF3", "PF4", "T4P" }
        },
        PCHW4 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Judgment",
            Cluster = "Chains",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-809, -214),
            Links = { "PF17", "PF4", "T4P" }
        },
        T4P = {
            Name = "BALANCE",
            Title = "Equilibrium",
            Description = "Mercy\'s heal and Wrath\'s strike both work whichever aspect you\'re in: your holy damage heals the most wounded ally, and your heals hit that ally\'s last attacker. Other aspect bonuses still follow your current aspect.",
            NodeType = "Milestone",
            Side = "Judgment",
            Cluster = "Chains",
            Grants = {
                Passive = "Equilibrium"
            },
            Position = Vector2.new(-795, 4),
            Links = { "OFF7", "PCHW1", "PCHW2", "PCHW4" }
        },
        PCHX = {
            Name = "MANA",
            Title = "Absolution",
            Description = "When an enemy you Condemned dies, you regain 15 mana.",
            NodeType = "Milestone",
            Side = "Judgment",
            Cluster = "Chains",
            Grants = {
                Passive = "Absolution"
            },
            Position = Vector2.new(-974, 248),
            Links = { "OFF7" }
        },
        PDFG = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Judgment",
            Cluster = "Dawnfire",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "PDFW1", "PF14", "PI0", "PSCG" }
        },
        PDFW1 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Judgment",
            Cluster = "Dawnfire",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-402, -457),
            Links = { "PDFG", "PDFW4", "PF18", "T3U" }
        },
        PDFW2 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Judgment",
            Cluster = "Dawnfire",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-685, -423),
            Links = { "PDFS", "PF18" }
        },
        PDFS = {
            Name = "HOLY",
            Title = "Kindled Ring",
            Description = "Radiance cast in Wrath has its cooldown cut by 1 turn.",
            NodeType = "Special",
            Side = "Judgment",
            Cluster = "Dawnfire",
            Perks = {
                KindledRing = 1
            },
            Position = Vector2.new(-847, -400),
            Links = { "PDFW2" }
        },
        PDFW4 = {
            Name = "HOLY",
            Title = "Searing Light",
            Description = "+3% holy damage",
            Side = "Judgment",
            Cluster = "Dawnfire",
            Stats = {
                HolyDamage = 3
            },
            Position = Vector2.new(-417, -645),
            Links = { "PDFW1" }
        },
        T3U = {
            Name = "BLIND",
            Title = "Blinding Radiance",
            Description = "Radiance also Blinds every enemy it hits for 1 turn, giving their attacks a 35% chance to miss.",
            NodeType = "Milestone",
            Side = "Judgment",
            Cluster = "Dawnfire",
            Grants = {
                Upgrade = "BlindingRadiance"
            },
            Position = Vector2.new(-576, -579),
            Links = { "PDFW1", "PDFX" }
        },
        PDFX = {
            Name = "HOLY",
            Title = "Sunburst",
            Description = "Radiance deals 15% more for each enemy it hits beyond the first, up to 45%.",
            NodeType = "Milestone",
            Side = "Judgment",
            Cluster = "Dawnfire",
            Grants = {
                Upgrade = "Sunburst"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T3U" }
        },
        PSCG = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Judgment",
            Cluster = "Scourge",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-112, -426),
            Links = { "PDFG", "PF19", "PF7", "PSCW1" }
        },
        PSCW1 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Judgment",
            Cluster = "Scourge",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(18, -577),
            Links = { "PSCG", "T1P" }
        },
        PSCW2 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Judgment",
            Cluster = "Scourge",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "PF31", "PSCS" }
        },
        PSCS = {
            Name = "FAITH",
            Title = "Relentless Light",
            Description = "Each Smite you land on the same enemy deals 15% more than the last, up to 45%. Smiting another enemy starts over.",
            NodeType = "Special",
            Side = "Judgment",
            Cluster = "Scourge",
            Perks = {
                RelentlessSmite = 15
            },
            Position = Vector2.new(-47, -1056),
            Links = { "PSCW2", "PSCW4", "PSCX" }
        },
        PSCW4 = {
            Name = "HOLY",
            Title = "Searing Light",
            Description = "+3% holy damage",
            Side = "Judgment",
            Cluster = "Scourge",
            Stats = {
                HolyDamage = 3
            },
            Position = Vector2.new(160, -1086),
            Links = { "PSCS" }
        },
        T1P = {
            Name = "BEARING",
            Title = "Holy Bearing",
            Description = "In Mercy your heals are 15% stronger. In Wrath you take 15% less damage.",
            NodeType = "Milestone",
            Side = "Judgment",
            Cluster = "Scourge",
            Grants = {
                Passive = "HolyBearing"
            },
            Position = Vector2.new(-88, -711),
            Links = { "PF31", "PSCW1" }
        },
        PSCX = {
            Name = "HOLY",
            Title = "Lightfall",
            Description = "Smite deals 1% more for every 1% of health its target is missing, up to 30%.",
            NodeType = "Milestone",
            Side = "Judgment",
            Cluster = "Scourge",
            Grants = {
                Upgrade = "Lightfall"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "PSCS" }
        },
        PAGG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Grace",
            Cluster = "Afterglow",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "PAGW1", "PF5", "PF6", "PF7" }
        },
        PAGW1 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Afterglow",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(447, -443),
            Links = { "DEF7", "PAGG", "PF10", "PF11" }
        },
        PAGW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Grace",
            Cluster = "Afterglow",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(363, -765),
            Links = { "PF1", "PF10", "PF8" }
        },
        PAGS = {
            Name = "LIGHT",
            Title = "Reflected Glow",
            Description = "When Afterglow wards an ally, you gain half that ward too.",
            NodeType = "Special",
            Side = "Grace",
            Cluster = "Afterglow",
            Perks = {
                AfterglowShare = 50
            },
            Position = Vector2.new(744, -698),
            Links = { "DEF7", "PF8", "PF9", "T3P" }
        },
        PAGW4 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Afterglow",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(759, -369),
            Links = { "PF11", "PF2", "PF9" }
        },
        DEF7 = {
            Name = "LIGHT",
            Title = "Lightbearer",
            Description = "Afterglow can ward 1 more per heal",
            NodeType = "Milestone",
            Side = "Grace",
            Cluster = "Afterglow",
            Perks = {
                AfterglowCap = 1
            },
            Position = Vector2.new(597, -596),
            Links = { "PAGS", "PAGW1", "PF1", "PF2" }
        },
        T3P = {
            Name = "DEVOTION",
            Title = "Devotion",
            Description = "Every spell you cast that heals refunds 4 mana.",
            NodeType = "Milestone",
            Side = "Grace",
            Cluster = "Afterglow",
            Grants = {
                Passive = "Devotion"
            },
            Position = Vector2.new(877, -509),
            Links = { "PAGS" }
        },
        PMNG = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Mending",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(457, 0),
            Links = { "PBLG", "PF20", "PF6", "PI3", "PMNW1" }
        },
        PMNW1 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Grace",
            Cluster = "Mending",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "PF25", "PF26", "PMNG", "PMNS" }
        },
        PMNW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Grace",
            Cluster = "Mending",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "PF25", "PF27" }
        },
        PMNS = {
            Name = "DEVOUT",
            Title = "Quiet Mercy",
            Description = "Mend cast in Mercy costs 5 less mana.",
            NodeType = "Special",
            Side = "Grace",
            Cluster = "Mending",
            Perks = {
                MercyMendCut = 5
            },
            Position = Vector2.new(787, 0),
            Links = { "PMNW1", "T1U" }
        },
        PMNW4 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Mending",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(789, 232),
            Links = { "PF26", "PF28" }
        },
        T1U = {
            Name = "LINGER",
            Title = "Lingering Grace",
            Description = "Mend also heals 2 + 0.5 per level at the start of the target\'s next 2 turns.",
            NodeType = "Milestone",
            Side = "Grace",
            Cluster = "Mending",
            Grants = {
                Upgrade = "LingeringGrace"
            },
            Position = Vector2.new(1002, 0),
            Links = { "PF27", "PF28", "PMNS", "T2P" }
        },
        T2P = {
            Name = "SAVING",
            Title = "Saving Grace",
            Description = "Once between camps, when you or an ally would go down, they\'re left at 1 health and healed for 5 + 1 per level.",
            NodeType = "Milestone",
            Side = "Grace",
            Cluster = "Mending",
            Grants = {
                Passive = "SavingGrace"
            },
            Position = Vector2.new(1043, 193),
            Links = { "T1U" }
        },
        PBLG = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Blessing",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(322, 322),
            Links = { "PBLW1", "PF12", "PL2", "PMNG" }
        },
        PBLW1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Grace",
            Cluster = "Blessing",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "PBLG", "PBLW4", "PF13", "T2U" }
        },
        PBLW2 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Grace",
            Cluster = "Blessing",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(685, 423),
            Links = { "PBLS", "PF13" }
        },
        PBLS = {
            Name = "LIGHT",
            Title = "Vigil",
            Description = "Focusing heals every ally for 3% of their max health",
            NodeType = "Special",
            Side = "Grace",
            Cluster = "Blessing",
            Perks = {
                FocusPartyHeal = 3
            },
            Position = Vector2.new(847, 400),
            Links = { "PBLW2" }
        },
        PBLW4 = {
            Name = "HP",
            Title = "Deep Reserves",
            Description = "+3 max health",
            Side = "Grace",
            Cluster = "Blessing",
            Stats = {
                MaxHealth = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "PBLW1" }
        },
        T2U = {
            Name = "AEGIS",
            Title = "Aegis",
            Description = "Blessed allies also take 15% less damage.",
            NodeType = "Milestone",
            Side = "Grace",
            Cluster = "Blessing",
            Grants = {
                Upgrade = "Aegis"
            },
            Position = Vector2.new(576, 579),
            Links = { "PBLW1", "T4U" }
        },
        T4U = {
            Name = "REKINDLE",
            Title = "Rekindle",
            Description = "Second Dawn raises them at 70% health.",
            NodeType = "Milestone",
            Side = "Grace",
            Cluster = "Blessing",
            Grants = {
                Upgrade = "Rekindle"
            },
            Position = Vector2.new(685, 772),
            Links = { "T2U" }
        },
        PWFG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "PF22", "PF33", "PL2", "PWFW1" }
        },
        PWFW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(-1, 626),
            Links = { "PF34", "PF35", "PRO6", "PWFG" }
        },
        PWFW2 = {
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
            Links = { "PF29", "PF34", "PF36" }
        },
        PWFW3 = {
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
            Links = { "PF36", "PF37", "PRO6", "PWFX" }
        },
        PWFW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-280, 795),
            Links = { "PF30", "PF35", "PF37" }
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
            Links = { "PF29", "PF30", "PWFW1", "PWFW3" }
        },
        PWFX = {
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
            Links = { "PWFW3" }
        },
        PTPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "PF24", "PF33", "PL1", "PTPW1" }
        },
        PTPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "PTPC", "PTPG" }
        },
        PTPW2 = {
            Name = "HOLY",
            Title = "Hymn",
            Description = "In Flow, +8% holy damage",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowHoly = 8
            },
            Position = Vector2.new(-742, 605),
            Links = { "PF32", "PTPW3" }
        },
        PTPW3 = {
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
            Links = { "PTPW2", "PTPW4", "RHY5" }
        },
        PTPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "PTPW3" }
        },
        PTPC = {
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
            Links = { "PF32", "PTPW1" }
        },
        RHY5 = {
            Name = "LIGHT",
            Title = "Litany",
            Description = "Each Peak gives your next spell both the Mercy and the Wrath bonus",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakLitany = 1
            },
            Position = Vector2.new(-567, 951),
            Links = { "PTPW3" }
        },
        PL1 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "PCHG", "PF23", "PTPG" }
        },
        PL2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "PBLG", "PF21", "PWFG" }
        },
        PJK = {
            Name = "HOLY",
            Title = "Wrathful Light",
            Description = "In Wrath, your holy damage is 20% stronger. In Wrath, your heals are 30% weaker.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Judgment",
            Cluster = "Hub",
            Grants = {
                Passive = "WrathfulLight"
            },
            RequiresSide = {
                Side = "Judgment",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "PI0", "PI1" }
        },
        PGK = {
            Name = "DEVOUT",
            Title = "Ceaseless Prayer",
            Description = "Mend\'s cooldown is 1 turn shorter. Mend costs 25 mana instead of 15.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Grace",
            Cluster = "Hub",
            Grants = {
                Upgrade = "CeaselessPrayer"
            },
            RequiresSide = {
                Side = "Grace",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "PI2", "PI3" }
        },
        PF1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Grace",
            Cluster = "Afterglow",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(455, -657),
            Links = { "DEF7", "PAGW2" }
        },
        PF2 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Afterglow",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(640, -447),
            Links = { "DEF7", "PAGW4" }
        },
        PF3 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Judgment",
            Cluster = "Chains",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "OFF7", "PCHW2" }
        },
        PF4 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Judgment",
            Cluster = "Chains",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "OFF7", "PCHW4" }
        },
        PF5 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Grace",
            Cluster = "Afterglow",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "PAGG", "PI2" }
        },
        PF6 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Afterglow",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(382, -177),
            Links = { "PAGG", "PMNG" }
        },
        PF7 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Grace",
            Cluster = "Afterglow",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(99, -410),
            Links = { "PAGG", "PSCG" }
        },
        PF8 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Afterglow",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(557, -738),
            Links = { "PAGS", "PAGW2" }
        },
        PF9 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Grace",
            Cluster = "Afterglow",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "PAGS", "PAGW4" }
        },
        PF10 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Afterglow",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(365, -568),
            Links = { "PAGW1", "PAGW2" }
        },
        PF11 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Grace",
            Cluster = "Afterglow",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(563, -349),
            Links = { "PAGW1", "PAGW4" }
        },
        PF12 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Blessing",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(247, 211),
            Links = { "PBLG", "PI3" }
        },
        PF13 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Grace",
            Cluster = "Blessing",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "PBLW1", "PBLW2" }
        },
        PF14 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Judgment",
            Cluster = "Chains",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-390, -161),
            Links = { "PCHG", "PDFG" }
        },
        PF15 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Judgment",
            Cluster = "Chains",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "PCHG", "PI0" }
        },
        PF16 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Judgment",
            Cluster = "Chains",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-695, 113),
            Links = { "PCHW1", "PCHW2" }
        },
        PF17 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Judgment",
            Cluster = "Chains",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-702, -112),
            Links = { "PCHW1", "PCHW4" }
        },
        PF18 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Judgment",
            Cluster = "Dawnfire",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-539, -405),
            Links = { "PDFW1", "PDFW2" }
        },
        PF19 = {
            Name = "CRIT",
            Title = "Sharp Mind",
            Description = "+2% critical damage",
            Side = "Judgment",
            Cluster = "Scourge",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(0, -328),
            Links = { "PI1", "PSCG" }
        },
        PF20 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Mending",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(297, -55),
            Links = { "PI2", "PMNG" }
        },
        PF21 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "PI4", "PL2" }
        },
        PF22 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "PI4", "PWFG" }
        },
        PF23 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "PI5", "PL1" }
        },
        PF24 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "PI5", "PTPG" }
        },
        PF25 = {
            Name = "FAITH",
            Title = "Faith",
            Description = "+1 Faith",
            Side = "Grace",
            Cluster = "Mending",
            Bonuses = {
                Faith = 1
            },
            Position = Vector2.new(699, -114),
            Links = { "PMNW1", "PMNW2" }
        },
        PF26 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Grace",
            Cluster = "Mending",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(699, 114),
            Links = { "PMNW1", "PMNW4" }
        },
        PF27 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Mending",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(878, -112),
            Links = { "PMNW2", "T1U" }
        },
        PF28 = {
            Name = "DEVOUT",
            Title = "Devout",
            Description = "+2% healing",
            Side = "Grace",
            Cluster = "Mending",
            Stats = {
                Healing = 2
            },
            Position = Vector2.new(878, 112),
            Links = { "PMNW4", "T1U" }
        },
        PF29 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(143, 789),
            Links = { "PRO6", "PWFW2" }
        },
        PF30 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-140, 772),
            Links = { "PRO6", "PWFW4" }
        },
        PF31 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Judgment",
            Cluster = "Scourge",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-13, -856),
            Links = { "PSCW2", "T1P" }
        },
        PF32 = {
            Name = "HOLY",
            Title = "Holy Fire",
            Description = "+1% holy damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                HolyDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "PTPC", "PTPW2" }
        },
        PF33 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "PTPG", "PWFG" }
        },
        PF34 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(144, 663),
            Links = { "PWFW1", "PWFW2" }
        },
        PF35 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-149, 647),
            Links = { "PWFW1", "PWFW4" }
        },
        PF36 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(124, 918),
            Links = { "PWFW2", "PWFW3" }
        },
        PF37 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-135, 901),
            Links = { "PWFW3", "PWFW4" }
        }
    }
};
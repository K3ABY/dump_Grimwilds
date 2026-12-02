-- Decompiled with Potassium's decompiler.

return {
    Sides = { "Swordmaster", "Fogwarden" },
    StartLinks = { "MI0", "MI1", "MI2", "MI3", "MI4", "MI5" },
    Nodes = {
        MI0 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-171, -99),
            Links = { "MF10", "MI1", "MI5", "MSK", "MSLG", "Start" }
        },
        MI1 = {
            Name = "FLETCH",
            Title = "Sharp Point",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(0, -198),
            Links = { "MF3", "MI0", "MI2", "MSK", "Start" }
        },
        MI2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(171, -99),
            Links = { "MF11", "MF6", "MFK", "MI1", "MI3", "Start" }
        },
        MI3 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(171, 99),
            Links = { "MF12", "MFK", "MHNG", "MI2", "MI4", "Start" }
        },
        MI4 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 198),
            Links = { "MF13", "MF14", "MI3", "MI5", "Start" }
        },
        MI5 = {
            Name = "CRIT",
            Title = "Measured",
            Description = "+1% critical chance",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-171, 99),
            Links = { "MF15", "MF16", "MI0", "MI4", "Start" }
        },
        MTHG = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-457, 0),
            Links = { "MF10", "MF23", "ML1", "MTHW1" }
        },
        MTHW1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-604, -2),
            Links = { "MF25", "MF26", "MTHG", "T1U" }
        },
        MTHW2 = {
            Name = "EYE",
            Title = "Fine Edge",
            Description = "+2% critical damage",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-792, 223),
            Links = { "MF25", "MF27", "T1U" }
        },
        OFF7 = {
            Name = "EYE",
            Title = "Steel in the Fog",
            Description = "Veil of Blades gives critical damage equal to 120% of your dodge chance instead of 100%",
            NodeType = "Special",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Perks = {
                VeilBoost = 20
            },
            Position = Vector2.new(-1017, 21),
            Links = { "MF27", "MF28", "MTHX", "T1U" }
        },
        MTHW4 = {
            Name = "CRIT",
            Title = "Measured",
            Description = "+1% critical chance",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-809, -214),
            Links = { "MF26", "MF28", "T1U" }
        },
        T1U = {
            Name = "CRIT",
            Title = "Keen Mist",
            Description = "Your critical hits give you 4 Mist.",
            NodeType = "Milestone",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Grants = {
                Upgrade = "KeenMist"
            },
            Position = Vector2.new(-795, 4),
            Links = { "MTHW1", "MTHW2", "MTHW4", "OFF7" }
        },
        MTHX = {
            Name = "SHADE",
            Title = "Sure Footing",
            Description = "Each Riposte counter gives you 8 Mist.",
            NodeType = "Milestone",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Grants = {
                Passive = "SureFooting"
            },
            Position = Vector2.new(-974, 248),
            Links = { "OFF7" }
        },
        MSLG = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Swordmaster",
            Cluster = "Salle",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(-322, -322),
            Links = { "MCPG", "MF23", "MI0", "MSLW1" }
        },
        MSLW1 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Swordmaster",
            Cluster = "Salle",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-402, -457),
            Links = { "MF24", "MSLG", "MSLW4", "T2U" }
        },
        MSLW2 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Swordmaster",
            Cluster = "Salle",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(-685, -423),
            Links = { "MF24", "MSLW3" }
        },
        MSLW3 = {
            Name = "WARD",
            Title = "Measured Thrust",
            Description = "Lunge deals 10% more for each Riposte counter you have left.",
            NodeType = "Special",
            Side = "Swordmaster",
            Cluster = "Salle",
            Grants = {
                Passive = "MeasuredThrust"
            },
            Position = Vector2.new(-847, -400),
            Links = { "MSLW2" }
        },
        MSLW4 = {
            Name = "DODGE",
            Title = "Wind Step",
            Description = "+3% dodge chance",
            Side = "Swordmaster",
            Cluster = "Salle",
            Stats = {
                DodgeChance = 3
            },
            Position = Vector2.new(-417, -645),
            Links = { "MSLW1" }
        },
        T2U = {
            Name = "WARD",
            Title = "Ready Point",
            Description = "Riposte\'s stance holds 1 more counter, and its counter deals 10 instead of 8.",
            NodeType = "Milestone",
            Side = "Swordmaster",
            Cluster = "Salle",
            Grants = {
                Upgrade = "ReadyPoint"
            },
            Position = Vector2.new(-576, -579),
            Links = { "MSLW1", "MSLX" }
        },
        MSLX = {
            Name = "WARD",
            Title = "Press the Attack",
            Description = "After a Riposte counter, your next Lunge or Flicker deals 25% more.",
            NodeType = "Milestone",
            Side = "Swordmaster",
            Cluster = "Salle",
            Grants = {
                Passive = "PressTheAttack"
            },
            Position = Vector2.new(-772, -685),
            Links = { "T2U" }
        },
        MCPG = {
            Name = "EYE",
            Title = "Fine Edge",
            Description = "+2% critical damage",
            Side = "Swordmaster",
            Cluster = "Coup",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-112, -426),
            Links = { "MCPW1", "MF3", "MF4", "MSLG" }
        },
        MCPW1 = {
            Name = "CRIT",
            Title = "Measured",
            Description = "+1% critical chance",
            Side = "Swordmaster",
            Cluster = "Coup",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(18, -577),
            Links = { "MCPG", "T3U" }
        },
        MCPW2 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Swordmaster",
            Cluster = "Coup",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(106, -939),
            Links = { "MCPW3", "MF5" }
        },
        MCPW3 = {
            Name = "EYE",
            Title = "Final Bow",
            Description = "When Pale Requiem finishes an enemy, its cooldown is ready again.",
            NodeType = "Special",
            Side = "Swordmaster",
            Cluster = "Coup",
            Grants = {
                Passive = "FinalBow"
            },
            Position = Vector2.new(-47, -1056),
            Links = { "MCPW2", "MCPW4", "T4U" }
        },
        MCPW4 = {
            Name = "EYE",
            Title = "Killing Shot",
            Description = "+6% critical damage",
            Side = "Swordmaster",
            Cluster = "Coup",
            Stats = {
                CritDamage = 6
            },
            Position = Vector2.new(160, -1086),
            Links = { "MCPW3" }
        },
        T3U = {
            Name = "FLETCH",
            Title = "Flurry of Steel",
            Description = "If a Flicker thrust crits, Flicker adds a fourth thrust.",
            NodeType = "Milestone",
            Side = "Swordmaster",
            Cluster = "Coup",
            Grants = {
                Upgrade = "FlurryOfSteel"
            },
            Position = Vector2.new(-88, -711),
            Links = { "MCPW1", "MF5" }
        },
        T4U = {
            Name = "EYE",
            Title = "Last Breath",
            Description = "Pale Requiem deals 0.45 per Mist instead of 0.35, and gives back 25 Mist if it kills.",
            NodeType = "Milestone",
            Side = "Swordmaster",
            Cluster = "Coup",
            Grants = {
                Upgrade = "LastBreath"
            },
            Position = Vector2.new(-271, -1073),
            Links = { "MCPW3" }
        },
        MPLG = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Pall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(291, -352),
            Links = { "MF11", "MF4", "MF7", "MPLW1" }
        },
        MPLW1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Pall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(447, -443),
            Links = { "MF17", "MF18", "MPLG", "T1P" }
        },
        MPLW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Fogwarden",
            Cluster = "Pall",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(363, -765),
            Links = { "MF17", "MF19", "MF20" }
        },
        MPLW3 = {
            Name = "SHADE",
            Title = "Gather the Fog",
            Description = "Focus also gives you 15 Mist",
            NodeType = "Special",
            Side = "Fogwarden",
            Cluster = "Pall",
            Perks = {
                FocusMist = 15
            },
            Position = Vector2.new(744, -698),
            Links = { "MF19", "MF21", "T1P", "T4P" }
        },
        MPLW4 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Pall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(759, -369),
            Links = { "MF18", "MF21", "MF22" }
        },
        T1P = {
            Name = "SHADE",
            Title = "Low Cloud",
            Description = "The Mist fades 4 at the end of your turn instead of 8.",
            NodeType = "Milestone",
            Side = "Fogwarden",
            Cluster = "Pall",
            Grants = {
                Passive = "LowCloud"
            },
            Position = Vector2.new(597, -596),
            Links = { "MF20", "MF22", "MPLW1", "MPLW3" }
        },
        T4P = {
            Name = "SHADE",
            Title = "Whiteout",
            Description = "At Whiteout the party also gets +10% critical chance, and the field\'s damage bonus is 24% instead of 16%.",
            NodeType = "Milestone",
            Side = "Fogwarden",
            Cluster = "Pall",
            Grants = {
                Passive = "PaleWhiteout"
            },
            Position = Vector2.new(877, -509),
            Links = { "MPLW3" }
        },
        MHNG = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(457, 0),
            Links = { "MF6", "MF7", "MHNW1", "MI3", "MVWG" }
        },
        MHNW1 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(605, 0),
            Links = { "MF8", "MF9", "MHNG", "MHNW3" }
        },
        MHNW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(789, -232),
            Links = { "MF1", "MF8" }
        },
        MHNW3 = {
            Name = "SHADE",
            Title = "Fog Lantern",
            Description = "At the start of your turn, gain 5 Mist for each ally below half health.",
            NodeType = "Special",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Grants = {
                Passive = "FogLantern"
            },
            Position = Vector2.new(787, 0),
            Links = { "DEF7", "MHNW1" }
        },
        MHNW4 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(789, 232),
            Links = { "MF2", "MF9" }
        },
        DEF7 = {
            Name = "WARD",
            Title = "Mistskin",
            Description = "While the field is at Thick Fog or higher, you take 10% less damage",
            NodeType = "Milestone",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Perks = {
                MistSkin = 10
            },
            Position = Vector2.new(1002, 0),
            Links = { "MF1", "MF2", "MHNW3", "MHNX" }
        },
        MHNX = {
            Name = "SHADE",
            Title = "Lost in the Fog",
            Description = "Haunted enemies miss 2.5% more often for each Mist tier the field has reached.",
            NodeType = "Milestone",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Grants = {
                Passive = "LostInTheFog"
            },
            Position = Vector2.new(1043, 193),
            Links = { "DEF7" }
        },
        MVWG = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Fogwarden",
            Cluster = "Veilward",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(322, 322),
            Links = { "MF12", "MHNG", "ML2", "MVWW1" }
        },
        MVWW1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Fogwarden",
            Cluster = "Veilward",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(402, 457),
            Links = { "MF31", "MVWG", "MVWW4", "T3P" }
        },
        MVWW2 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Fogwarden",
            Cluster = "Veilward",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(685, 423),
            Links = { "MF31", "MVWW3" }
        },
        MVWW3 = {
            Name = "WARD",
            Title = "Pallid Ward",
            Description = "When Enshrouded ends, you are Warded for 10% of your max health.",
            NodeType = "Special",
            Side = "Fogwarden",
            Cluster = "Veilward",
            Grants = {
                Passive = "PallidWard"
            },
            Position = Vector2.new(847, 400),
            Links = { "MVWW2" }
        },
        MVWW4 = {
            Name = "DODGE",
            Title = "Wind Step",
            Description = "+3% dodge chance",
            Side = "Fogwarden",
            Cluster = "Veilward",
            Stats = {
                DodgeChance = 3
            },
            Position = Vector2.new(417, 645),
            Links = { "MVWW1" }
        },
        T3P = {
            Name = "DODGE",
            Title = "Wide Shroud",
            Description = "Shrouding costs 25 Mist instead of 40, and both swapped allies get +10% dodge chance while it lasts.",
            NodeType = "Milestone",
            Side = "Fogwarden",
            Cluster = "Veilward",
            Grants = {
                Passive = "WideShroud"
            },
            Position = Vector2.new(576, 579),
            Links = { "MVWW1", "T2P" }
        },
        T2P = {
            Name = "EYE",
            Title = "Shared Veil",
            Description = "Your allies gain critical damage equal to half their dodge chance, a smaller Veil of Blades.",
            NodeType = "Milestone",
            Side = "Fogwarden",
            Cluster = "Veilward",
            Grants = {
                Passive = "SharedVeil"
            },
            Position = Vector2.new(685, 772),
            Links = { "T3P" }
        },
        MWFG = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 457),
            Links = { "MF14", "MF30", "ML2", "MWFW1" }
        },
        MWFW1 = {
            Name = "MEND",
            Title = "Catch Breath",
            Description = "Guarding heals 4% of your max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                GuardHeal = 4
            },
            Position = Vector2.new(2, 604),
            Links = { "MF32", "MF33", "MWFG", "PRO6" }
        },
        MWFW2 = {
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
            Links = { "MF32", "MF34", "PRO6" }
        },
        MWFW3 = {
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
            Links = { "MF34", "MF35", "MWFX", "PRO6" }
        },
        MWFW4 = {
            Name = "WARM",
            Title = "Kindling",
            Description = "Start each run with 1 boon burn, and you can hold 1 more.",
            Side = "Core",
            Cluster = "Wayfarer",
            Perks = {
                Kindling = 1
            },
            Position = Vector2.new(-223, 792),
            Links = { "MF33", "MF35", "PRO6" }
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
            Links = { "MWFW1", "MWFW2", "MWFW3", "MWFW4" }
        },
        MWFX = {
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
            Links = { "MWFW3" }
        },
        MTPG = {
            Name = "BEAT",
            Title = "Find the Flow",
            Description = "Unlocks Flow. Land hits, block, dodge and change moves to fill it; getting hit, missing or being stunned drains it. At 50 you\'re In Flow, at 100 you Peak.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowUnlock = 1
            },
            Position = Vector2.new(-322, 322),
            Links = { "MF16", "MF30", "ML1", "MTPW1" }
        },
        MTPW1 = {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowRate = 25
            },
            Position = Vector2.new(-459, 400),
            Links = { "MTPC", "MTPG" }
        },
        MTPW2 = {
            Name = "DODGE",
            Title = "Pale Step",
            Description = "In Flow, +3% dodge chance",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowDodge = 3
            },
            Position = Vector2.new(-742, 605),
            Links = { "MF29", "MTPW3" }
        },
        MTPW3 = {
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
            Links = { "MTPW2", "MTPW4", "RHY5" }
        },
        MTPW4 = {
            Name = "FLOW",
            Title = "Unshaken",
            Description = "Getting hit drains half as much Flow.",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                FlowSteady = 50
            },
            Position = Vector2.new(-882, 655),
            Links = { "MTPW3" }
        },
        MTPC = {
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
            Links = { "MF29", "MTPW1" }
        },
        RHY5 = {
            Name = "SHADE",
            Title = "Mistcrest",
            Description = "Each Peak gives you 10 Mist",
            NodeType = "Milestone",
            Side = "Core",
            Cluster = "Tempo",
            Perks = {
                PeakMist = 10
            },
            Position = Vector2.new(-567, 951),
            Links = { "MTPW3" }
        },
        ML1 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-421, 175),
            Links = { "MF15", "MTHG", "MTPG" }
        },
        ML2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(175, 421),
            Links = { "MF13", "MVWG", "MWFG" }
        },
        MSK = {
            Name = "WARD",
            Title = "Fencer\'s Rhythm",
            Description = "Riposte doesn\'t use your turn, and it has its own free use on top of your one free move each turn. Its stance holds 1 fewer counter.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Swordmaster",
            Cluster = "Hub",
            Grants = {
                Upgrade = "FencersRhythm"
            },
            RequiresSide = {
                Side = "Swordmaster",
                Points = 15
            },
            Position = Vector2.new(-167, -289),
            Links = { "MI0", "MI1" }
        },
        MFK = {
            Name = "SHADE",
            Title = "Shepherd of Mist",
            Description = "The Mist\'s damage bonus is always as strong as when you fight alone. Lunge, Flicker and Pale Requiem deal 15% less.",
            NodeType = "Keystone",
            Choice = "Keystone",
            Side = "Fogwarden",
            Cluster = "Hub",
            Grants = {
                Passive = "ShepherdOfMist"
            },
            RequiresSide = {
                Side = "Fogwarden",
                Points = 15
            },
            Position = Vector2.new(324, 87),
            Links = { "MI2", "MI3" }
        },
        MF1 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(878, -112),
            Links = { "DEF7", "MHNW2" }
        },
        MF2 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(878, 112),
            Links = { "DEF7", "MHNW4" }
        },
        MF3 = {
            Name = "EYE",
            Title = "Fine Edge",
            Description = "+2% critical damage",
            Side = "Swordmaster",
            Cluster = "Coup",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(0, -328),
            Links = { "MCPG", "MI1" }
        },
        MF4 = {
            Name = "CRIT",
            Title = "Measured",
            Description = "+1% critical chance",
            Side = "Swordmaster",
            Cluster = "Coup",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(99, -410),
            Links = { "MCPG", "MPLG" }
        },
        MF5 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Swordmaster",
            Cluster = "Coup",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-13, -856),
            Links = { "MCPW2", "T3U" }
        },
        MF6 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(297, -55),
            Links = { "MHNG", "MI2" }
        },
        MF7 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(382, -177),
            Links = { "MHNG", "MPLG" }
        },
        MF8 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(699, -114),
            Links = { "MHNW1", "MHNW2" }
        },
        MF9 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Haunting",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(699, 114),
            Links = { "MHNW1", "MHNW4" }
        },
        MF10 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-314, -50),
            Links = { "MI0", "MTHG" }
        },
        MF11 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Pall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(247, -211),
            Links = { "MI2", "MPLG" }
        },
        MF12 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Fogwarden",
            Cluster = "Veilward",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(247, 211),
            Links = { "MI3", "MVWG" }
        },
        MF13 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Hub",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(88, 310),
            Links = { "MI4", "ML2" }
        },
        MF14 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(0, 328),
            Links = { "MI4", "MWFG" }
        },
        MF15 = {
            Name = "FLETCH",
            Title = "Sharp Point",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Hub",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-296, 137),
            Links = { "MI5", "ML1" }
        },
        MF16 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-247, 211),
            Links = { "MI5", "MTPG" }
        },
        MF17 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Pall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(365, -568),
            Links = { "MPLW1", "MPLW2" }
        },
        MF18 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Fogwarden",
            Cluster = "Pall",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(563, -349),
            Links = { "MPLW1", "MPLW4" }
        },
        MF19 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Pall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(557, -738),
            Links = { "MPLW2", "MPLW3" }
        },
        MF20 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Pall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(455, -657),
            Links = { "MPLW2", "T1P" }
        },
        MF21 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Fogwarden",
            Cluster = "Pall",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(732, -537),
            Links = { "MPLW3", "MPLW4" }
        },
        MF22 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Fogwarden",
            Cluster = "Pall",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(640, -447),
            Links = { "MPLW4", "T1P" }
        },
        MF23 = {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Side = "Swordmaster",
            Cluster = "Salle",
            Stats = {
                DodgeChance = 1
            },
            Position = Vector2.new(-390, -161),
            Links = { "MSLG", "MTHG" }
        },
        MF24 = {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Side = "Swordmaster",
            Cluster = "Salle",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-539, -405),
            Links = { "MSLW1", "MSLW2" }
        },
        MF25 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-695, 113),
            Links = { "MTHW1", "MTHW2" }
        },
        MF26 = {
            Name = "EYE",
            Title = "Fine Edge",
            Description = "+2% critical damage",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Stats = {
                CritDamage = 2
            },
            Position = Vector2.new(-702, -112),
            Links = { "MTHW1", "MTHW4" }
        },
        MF27 = {
            Name = "CRIT",
            Title = "Measured",
            Description = "+1% critical chance",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Stats = {
                CritChance = 1
            },
            Position = Vector2.new(-890, 116),
            Links = { "MTHW2", "OFF7" }
        },
        MF28 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Swordmaster",
            Cluster = "Thrust",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(-903, -98),
            Links = { "MTHW4", "OFF7" }
        },
        MF29 = {
            Name = "FLETCH",
            Title = "Sharp Point",
            Description = "+1% physical damage",
            Side = "Core",
            Cluster = "Tempo",
            Stats = {
                PhysDamage = 1
            },
            Position = Vector2.new(-599, 582),
            Links = { "MTPC", "MTPW2" }
        },
        MF30 = {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Side = "Core",
            Cluster = "Tempo",
            Bonuses = {
                Constitution = 1
            },
            Position = Vector2.new(-161, 390),
            Links = { "MTPG", "MWFG" }
        },
        MF31 = {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Side = "Fogwarden",
            Cluster = "Veilward",
            Bonuses = {
                Dexterity = 1
            },
            Position = Vector2.new(539, 405),
            Links = { "MVWW1", "MVWW2" }
        },
        MF32 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(112, 702),
            Links = { "MWFW1", "MWFW2" }
        },
        MF33 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-113, 695),
            Links = { "MWFW1", "MWFW4" }
        },
        MF34 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(98, 903),
            Links = { "MWFW2", "MWFW3" }
        },
        MF35 = {
            Name = "HP",
            Title = "Thick Skin",
            Description = "+1 max health",
            Side = "Core",
            Cluster = "Wayfarer",
            Stats = {
                MaxHealth = 1
            },
            Position = Vector2.new(-116, 890),
            Links = { "MWFW3", "MWFW4" }
        }
    }
};
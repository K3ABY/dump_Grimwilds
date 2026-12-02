-- Decompiled with Potassium's decompiler.

local u1 = {
    DraftSize = 3,
    FreeRerolls = 1,
    RarePerRoad = 0.5,
    RelicPerRoad = 0.15,
    Bargains = {
        Max = 3,
        FromRoad = 5,
        Weight = 0.15,
        PerDraft = 1
    },
    Pacts = {
        Blood = {
            Label = "BLOOD PACT",
            Rule = "Only one Blood Pact a run"
        }
    },
    PickStates = {
        Voting = true,
        Camp = true,
        Gather = true,
        Loading = true
    },
    Rarities = {
        Common = {
            Order = 1,
            Label = "Common"
        },
        Rare = {
            Order = 2,
            Label = "Rare"
        },
        Relic = {
            Order = 3,
            Label = "Relic"
        },
        Legendary = {
            Order = 4,
            Label = "Legendary"
        }
    },
    Odds = {
        Opening = {
            Common = 65,
            Rare = 35,
            Legendary = 0
        },
        LevelUp = {
            Common = 85,
            Rare = 14,
            Legendary = 1
        },
        Elite = {
            Common = 70,
            Rare = 27,
            Legendary = 3
        },
        Guardian = {
            Common = 55,
            Rare = 38,
            Legendary = 7,
            RareFloor = true
        },
        Crown = {
            Common = 0,
            Rare = 0,
            Legendary = 100
        },
        Debt = {
            Common = 0,
            Rare = 0,
            Relic = 100,
            Legendary = 0
        },
        Wish = {
            Common = 50,
            Rare = 45,
            Legendary = 5
        },
        Trophy = {
            Common = 0,
            Rare = 75,
            Legendary = 25,
            RareFloor = true
        }
    },
    ZoneOdds = {
        HollowBelow = {
            LevelUp = {
                Common = 78,
                Rare = 17,
                Relic = 4,
                Legendary = 1
            },
            Camp = {
                Common = 78,
                Rare = 17,
                Relic = 4,
                Legendary = 1
            },
            Opening = {
                Common = 65,
                Rare = 35,
                Relic = 0,
                Legendary = 0
            },
            Elite = {
                Common = 62,
                Rare = 28,
                Relic = 8,
                Legendary = 2
            },
            Guardian = {
                Common = 35,
                Rare = 40,
                Relic = 18,
                Legendary = 7,
                RareFloor = true
            },
            Descent = {
                Common = 0,
                Rare = 62,
                Relic = 33,
                Legendary = 5,
                RelicFloor = true,
                ZoneOnly = true
            },
            Trophy = {
                Common = 0,
                Rare = 45,
                Relic = 35,
                Legendary = 20,
                RareFloor = true,
                RelicFloor = true
            },
            Crown = {
                Common = 0,
                Rare = 0,
                Relic = 0,
                Legendary = 100
            }
        }
    },
    ForestWeight = 0.5,
    ClassScaling = {
        Warrior = { "Physical" },
        Berserker = { "Physical" },
        Brawler = { "Physical" },
        Devourer = { "Physical", "Healing" },
        Paladin = { "Physical", "Holy", "Healing" },
        Priest = { "Holy", "Healing" },
        Rogue = { "Physical" },
        Ranger = { "Physical" },
        Mistwalker = { "Physical" },
        Stormslinger = { "Physical", "Magic" },
        Wizard = { "Magic" },
        Soulwarden = { "Magic" }
    },
    TrophyBosses = { "Rootmaw", "Hollow Monarch", "Blightroot Colossus", "The Ossarch", "Murkwyrm", "Thornseer", "Undercoil", "The Tithe-Keeper", "Sable" },
    Capstones = {
        Offense = "OFF7",
        Defense = "DEF7",
        Rhythm = "RHY5",
        Provisions = "PRO6"
    },
    List = {
        {
            Id = "WhetstoneOil",
            Name = "Whetstone Oil",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "+{PhysDamage}% physical damage",
            Tags = { "Physical" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            },
            Stats = {
                PhysDamage = 4
            }
        },
        {
            Id = "KindledFocus",
            Name = "Kindled Focus",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "+{HolyDamage}% holy damage",
            Tags = { "Holy" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            },
            Stats = {
                HolyDamage = 4
            }
        },
        {
            Id = "ThickenedSkin",
            Name = "Thickened Skin",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            HealthPercent = 6,
            Description = "+{HealthPercent}% max health",
            Tags = { "Health" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "DeepWell",
            Name = "Deep Well",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            ManaPercent = 8,
            Description = "+{ManaPercent}% max mana and +{ManaRegen} mana regen",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Stats = {
                ManaRegen = 1
            }
        },
        {
            Id = "TrueStrike",
            Name = "True Strike",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "+{CritChance}% crit chance",
            Tags = { "Crit" },
            Unlock = {
                Start = true
            },
            Stats = {
                CritChance = 2
            }
        },
        {
            Id = "WickedEdge",
            Name = "Wicked Edge",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "+{CritDamage}% crit damage",
            Tags = { "Crit" },
            Unlock = {
                Start = true
            },
            Stats = {
                CritDamage = 6
            }
        },
        {
            Id = "FleetFoot",
            Name = "Fleet Foot",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "+{DodgeChance}% dodge",
            Tags = { "Dodge" },
            Unlock = {
                Start = true
            },
            Stats = {
                DodgeChance = 2
            }
        },
        {
            Id = "IronGrip",
            Name = "Iron Grip",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "+{BlockChance}% block chance and +{BlockAmount} block amount",
            Tags = { "Block" },
            Unlock = {
                Start = true
            },
            Stats = {
                BlockChance = 3,
                BlockAmount = 4
            }
        },
        {
            Id = "QuickDraw",
            Name = "Quick Draw",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 2,
            Description = "+{InitiativeBonus} initiative",
            Tags = { "Opener" },
            Unlock = {
                Start = true
            },
            Stats = {
                InitiativeBonus = 10
            }
        },
        {
            Id = "OpeningBlow",
            Name = "Opening Blow",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Your first attack each fight deals +{Bonus}%",
            Tags = { "Opener" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 10
            }
        },
        {
            Id = "PatchedUp",
            Name = "Patched Up",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            PostFightHeal = 3,
            Description = "Heal {PostFightHeal}% of max health after each fight",
            Tags = { "Heal" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "SteadyHands",
            Name = "Steady Hands",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Guarding restores {Mana} mana",
            Tags = { "Guard", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 3
            }
        },
        {
            Id = "Stubborn",
            Name = "Stubborn",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "{Chance}% chance to shrug off a harmful effect as it lands",
            Tags = { "Status" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 8
            }
        },
        {
            Id = "Forager",
            Name = "Forager",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 2,
            Description = "+{Materials} material from each forage, vein and gather node",
            Tags = { "Gold" },
            Unlock = {
                Start = true
            },
            Values = {
                Materials = 1
            }
        },
        {
            Id = "WarmedUp",
            Name = "Warmed Up",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "From your third turn in a fight on, you deal +{Bonus}% damage",
            Tags = { "Physical", "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 4
            }
        },
        {
            Id = "Grit",
            Name = "Grit",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Take {Cut}% less damage while under half health",
            Tags = { "LowHealth" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 4
            }
        },
        {
            Id = "Payback",
            Name = "Payback",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Bonus}% damage to the last enemy that hit you",
            Tags = { "Physical", "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 5
            }
        },
        {
            Id = "CatchBreath",
            Name = "Catch Your Breath",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Restore {Mana} mana at the start of each fight",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 4
            }
        },
        {
            Id = "Braced",
            Name = "Braced",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Take {Cut}% less damage while Guarding",
            Tags = { "Guard", "Block" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 5
            }
        },
        {
            Id = "MercyStroke",
            Name = "Mercy Stroke",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "+{Bonus}% damage to enemies under {Below}% health",
            Tags = { "Execute" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 25,
                Below = 30
            }
        },
        {
            Id = "Opportunist",
            Name = "Opportunist",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "+{Bonus}% damage to enemies with any harmful effect",
            Tags = { "Status" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 15
            }
        },
        {
            Id = "DrainTouch",
            Name = "Drain Touch",
            Pool = "Shared",
            Rarity = "Rare",
            Ranks = 2,
            Description = "{Lifesteal}% lifesteal",
            Tags = { "Heal" },
            Unlock = {
                Start = true
            },
            Stats = {
                Lifesteal = 2
            }
        },
        {
            Id = "Counterweight",
            Name = "Counterweight",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "After you block, your next attack deals +{Bonus}%",
            Tags = { "Block" },
            Unlock = {
                Node = "DEF7"
            },
            Values = {
                Bonus = 15
            }
        },
        {
            Id = "ArcaneThirst",
            Name = "Arcane Thirst",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Kills restore {Mana} mana",
            Tags = { "Mana", "Execute" },
            Unlock = {
                Node = "RHY5"
            },
            Values = {
                Mana = 10
            }
        },
        {
            Id = "SecondHelping",
            Name = "Second Helping",
            Pool = "Shared",
            Rarity = "Rare",
            Description = "Healing potions heal {Bonus}% more",
            Tags = { "Heal" },
            Unlock = {
                Node = "PRO6"
            },
            Values = {
                Bonus = 50
            }
        },
        {
            Id = "BountyHunter",
            Name = "Bounty Hunter",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "+{Bonus}% damage to elites, guardians and bosses",
            Tags = { "Elite" },
            Unlock = {
                Node = "OFF7"
            },
            Values = {
                Bonus = 12
            }
        },
        {
            Id = "Scavenger",
            Name = "Scavenger",
            Pool = "Shared",
            Rarity = "Rare",
            Description = "Kills drop {Bonus}% more materials and gold",
            Tags = { "Gold" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Bandit Thief", "Bandit Duelist", "Bandit Brute", "Bandit Cutthroat", "Bandit Crossbowman" }
            },
            Values = {
                Bonus = 25
            }
        },
        {
            Id = "ShoulderToShoulder",
            Name = "Shoulder to Shoulder",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "+{Bonus}% damage to a target an ally hit since your last turn (solo: +{Solo}% damage)",
            Tags = { "Ally" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Wolf" }
            },
            Values = {
                Bonus = 15,
                Solo = 8
            }
        },
        {
            Id = "EmberHeart",
            Name = "Ember Heart",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Once a fight, dropping under {Below}% health makes you Rallied for {Turns} turns",
            Tags = { "LowHealth" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Old Grizzle" }
            },
            Values = {
                Below = 30,
                Turns = 2
            }
        },
        {
            Id = "Shrug",
            Name = "Shrug",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "The first harmful effect on you each fight falls off at once",
            Tags = { "Status" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Mother Spider" }
            }
        },
        {
            Id = "DuelingStep",
            Name = "Dueling Step",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "After you dodge, your next attack gets +{Crit}% crit chance",
            Tags = { "Dodge", "Crit" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Carrion Raven" }
            },
            Values = {
                Crit = 40
            }
        },
        {
            Id = "Encore",
            Name = "Encore",
            Pool = "Shared",
            Rarity = "Legendary",
            Description = "The first skill you cast each fight that costs mana is free (not your final move)",
            Tags = { "Opener" },
            Unlock = {
                Oath = "VI"
            }
        },
        {
            Id = "Relentless",
            Name = "Relentless",
            Pool = "Shared",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Each turn in a row you attack the same target: +{Bonus}% damage, up to +{Cap}%",
            Tags = { "Physical", "Magic" },
            Unlock = {
                Oath = "VI"
            },
            Values = {
                Bonus = 6,
                Cap = 30
            }
        },
        {
            Id = "Spared",
            Name = "Spared",
            Pool = "Shared",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Once per run, a lethal hit leaves you at 1 health and Warded for {Ward}% of max health",
            Tags = { "LowHealth" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Hollow Monarch", "Blightroot Colossus" }
            },
            Values = {
                Ward = 20
            }
        },
        {
            Id = "TwinFates",
            Name = "Twin Fates",
            Pool = "Shared",
            Rarity = "Legendary",
            DraftBonus = 1,
            Description = "Every later draft this run shows 4 cards",
            Tags = {},
            Unlock = {
                Wilds = "TwinFates"
            }
        },
        {
            Id = "KillingEdge",
            Name = "Killing Edge",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Crits deal +{Bonus}% and restore {Mana} mana",
            Paired = {
                TrueStrike = 3,
                WickedEdge = 1
            },
            Tags = { "Crit" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 12,
                Mana = 3
            }
        },
        {
            Id = "IronBastion",
            Name = "Iron Bastion",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Blocks send {Reflect}% of the hit back",
            Paired = {
                IronGrip = 1,
                Counterweight = 1
            },
            Tags = { "Block" },
            Unlock = {
                Start = true
            },
            Values = {
                Reflect = 30
            }
        },
        {
            Id = "Undying",
            Name = "Undying",
            Pool = "Shared",
            Rarity = "Legendary",
            Description = "Lifesteal past full health becomes a ward, up to {Cap}% of max health",
            Paired = {
                DrainTouch = 1,
                PatchedUp = 1
            },
            Tags = { "Heal" },
            Unlock = {
                Start = true
            },
            Values = {
                Cap = 5
            }
        },
        {
            Id = "HeavyPurse",
            Name = "Heavy Purse",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "+{Bonus}% damage for every 100 gold you hold, up to +{Cap}%",
            Paired = {
                Scavenger = 1,
                Forager = 1
            },
            Tags = { "Gold" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 2,
                Cap = 10
            }
        },
        {
            Id = "BrittleFury",
            Name = "Brittle Fury",
            Pool = "Bargain",
            Rarity = "Rare",
            Bargain = true,
            Pact = "Blood",
            Hooks = true,
            Description = "+{Damage}% damage dealt",
            Cost = "Take {Taken}% more damage",
            Tags = { "Physical", "Magic" },
            Unlock = {
                Oath = "I"
            },
            Stats = {
                Damage = 30
            },
            Values = {
                Taken = 35
            }
        },
        {
            Id = "HungrySteel",
            Name = "Hungry Steel",
            Pool = "Bargain",
            Rarity = "Rare",
            Bargain = true,
            Pact = "Blood",
            HealthPercent = -25,
            Description = "+{Damage}% damage",
            Cost = "{HealthPercent}% max health",
            Tags = { "Physical", "Magic" },
            Unlock = {
                Oath = "I"
            },
            Stats = {
                Damage = 25
            }
        },
        {
            Id = "Spendthrift",
            Name = "Spendthrift",
            Pool = "Bargain",
            Rarity = "Rare",
            Bargain = true,
            Hooks = true,
            Description = "Skills cost {Cut}% less mana",
            Cost = "-{Regen}% mana regen",
            Tags = { "Mana" },
            Unlock = {
                Oath = "I"
            },
            Values = {
                Cut = 40,
                Regen = 40
            }
        },
        {
            Id = "GamblersCoin",
            Name = "Gambler\'s Coin",
            Pool = "Bargain",
            Rarity = "Rare",
            Bargain = true,
            Hooks = true,
            Description = "+{CritDamage}% crit damage",
            Cost = "Hits that don\'t crit deal {Weak}% less",
            Tags = { "Crit" },
            Unlock = {
                Oath = "I"
            },
            Stats = {
                CritDamage = 25
            },
            Values = {
                Weak = 15
            }
        },
        {
            Id = "CursedHoard",
            Name = "Cursed Hoard",
            Pool = "Bargain",
            Rarity = "Rare",
            Bargain = true,
            Hooks = true,
            Description = "Double gold and materials from fights",
            Cost = "Enemies deal {Taken}% more damage to you for the rest of the run",
            Tags = { "Gold" },
            Unlock = {
                Oath = "IV"
            },
            Values = {
                Taken = 10
            }
        },
        {
            Id = "RecklessPace",
            Name = "Reckless Pace",
            Pool = "Bargain",
            Rarity = "Rare",
            Bargain = true,
            Hooks = true,
            Description = "You act first every round",
            Cost = "Start every fight at {Start}% health",
            Tags = { "Opener" },
            Unlock = {
                Oath = "IV"
            },
            Stats = {
                InitiativeBonus = 300
            },
            Values = {
                Start = 75
            }
        },
        {
            Id = "HeavyCrown",
            Name = "Heavy Crown",
            Pool = "Bargain",
            Rarity = "Rare",
            Bargain = true,
            HealthPercent = -20,
            OnPickDraft = "Crown",
            Description = "Take a free Legendary draft right now",
            Cost = "{HealthPercent}% max health",
            Tags = {},
            Unlock = {
                Oath = "IV"
            }
        },
        {
            Id = "LastLight",
            Name = "Last Light",
            Pool = "Bargain",
            Rarity = "Legendary",
            Bargain = true,
            Hooks = true,
            Description = "+{Bonus}% damage while under half health",
            Cost = "Healing on you is cut by {Heal}%",
            Tags = { "LowHealth" },
            Unlock = {
                Wilds = "LastLight"
            },
            Values = {
                Bonus = 50,
                Heal = 40
            }
        },
        {
            Id = "PactOfAsh",
            Name = "Pact of Ash",
            Pool = "Bargain",
            Rarity = "Legendary",
            Bargain = true,
            Hooks = true,
            Description = "Skills cost no mana on your first 2 turns of each fight",
            Cost = "After turn 2, you get {Regen}% less mana regen and skills cost {Extra}% more",
            Tags = { "Mana" },
            Unlock = {
                Wilds = "PactOfAsh"
            },
            Values = {
                Extra = 25,
                Regen = 50
            }
        },
        {
            Id = "BlackCandle",
            Name = "Black Candle",
            Pool = "Bargain",
            Rarity = "Legendary",
            Bargain = true,
            Pact = "Blood",
            Hooks = true,
            Description = "+{Damage}% damage",
            Cost = "After every fight you win, lose {Loss}% max health for the rest of the run",
            Tags = { "Physical", "Magic" },
            Unlock = {
                Wilds = "BlackCandle"
            },
            Stats = {
                Damage = 35
            },
            Values = {
                Loss = 4,
                Cap = 80
            }
        },
        {
            Id = "Overreach",
            Name = "Overreach",
            Pool = "Bargain",
            Rarity = "Legendary",
            Bargain = true,
            Hooks = true,
            Description = "+1 rank on every boon you hold that has ranks, even past III",
            Cost = "Enemies deal {Taken}% more damage to you",
            Tags = {},
            Unlock = {
                Wilds = "Overreach"
            },
            Values = {
                Taken = 30
            }
        },
        {
            Id = "HeavyHand",
            Name = "Heavy Hand",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Charged Strike on an already Vulnerable enemy refunds {Mana} mana",
            Tags = { "Mana", "Vulnerable" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = { 3, 5, 7 }
            }
        },
        {
            Id = "HonedStrike",
            Name = "Honed Strike",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Strike gets +{Crit}% crit chance, and its crits make the target Vulnerable for 1 turn",
            Tags = { "Crit", "Vulnerable" },
            Unlock = {
                Start = true
            },
            Values = {
                Crit = 5
            }
        },
        {
            Id = "ShieldDrill",
            Name = "Shield Drill",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Defensive Strike\'s Guard blocks {Block} more",
            Tags = { "Guard", "Block" },
            Unlock = {
                Start = true
            },
            Values = {
                Block = 10
            }
        },
        {
            Id = "LongBreath",
            Name = "Long Breath",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Second Wind heals {Heal}% more and restores {Mana} more mana",
            Tags = { "Heal", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Heal = 15,
                Mana = 5
            }
        },
        {
            Id = "CleavingArc",
            Name = "Cleaving Arc",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Description = "Whirlwind\'s extra spins cost {Cut} less mana",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 1
            }
        },
        {
            Id = "Shatterguard",
            Name = "Shatterguard",
            Pool = "Warrior",
            Rarity = "Rare",
            Hooks = true,
            Description = "Retribution on a Vulnerable enemy makes Vulnerable last 1 more turn",
            Tags = { "Vulnerable" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "StandFirm",
            Name = "Stand Firm",
            Pool = "Warrior",
            Rarity = "Rare",
            Hooks = true,
            Description = "While Taunting, you take {Cut}% less damage",
            Tags = { "Taunt", "Guard" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 15
            }
        },
        {
            Id = "Retaliate",
            Name = "Retaliate",
            Pool = "Warrior",
            Rarity = "Rare",
            Description = "When Steadfast blocks, you hit back with a free Strike",
            Tags = { "Block" },
            Unlock = {
                ClassLevel = 5
            }
        },
        {
            Id = "RallyingRoar",
            Name = "Rallying Roar",
            Pool = "Warrior",
            Rarity = "Rare",
            Hooks = true,
            Description = "Warrior\'s Spirit also Rallies every ally for {Turns} turn",
            Tags = { "Ally", "LowHealth" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Turns = 1
            }
        },
        {
            Id = "HardLesson",
            Name = "Hard Lesson",
            Pool = "Warrior",
            Rarity = "Rare",
            Description = "Damage you block counts {Share}% more toward Retribution",
            Tags = { "Block" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "Warlord",
            Name = "Warlord",
            Pool = "Warrior",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Charged Strike also makes the enemies beside it Vulnerable, and allies deal +{Bonus}% to Vulnerable enemies",
            Tags = { "Vulnerable", "Ally" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Bonus = 10
            }
        },
        {
            Id = "Bastion",
            Name = "Bastion",
            Pool = "Warrior",
            Rarity = "Legendary",
            Description = "Steadfast blocks the first attack from each enemy each fight, not just the first one",
            Tags = { "Block", "Guard" },
            Unlock = {
                Oath = "V"
            }
        },
        {
            Id = "Breaker",
            Name = "Breaker",
            Pool = "Warrior",
            Rarity = "Rare",
            Hooks = true,
            Description = "Charged Strike on a Vulnerable target always crits",
            Paired = {
                HeavyHand = 1,
                Shatterguard = 1
            },
            Tags = { "Vulnerable", "Crit" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "WhirlingEdge",
            Name = "Whirling Edge",
            Pool = "Warrior",
            Rarity = "Rare",
            Hooks = true,
            Description = "Whirlwind\'s spins get +{Crit}% crit chance, and each crit refunds {Mana} mana",
            Paired = {
                CleavingArc = 1,
                HonedStrike = 1
            },
            Tags = { "Crit", "Mana" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Crit = 10,
                Mana = 3
            }
        },
        {
            Id = "RazorKiss",
            Name = "Razor Kiss",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Your Bleed deals +{Bonus}%",
            Tags = { "Bleed" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 10
            }
        },
        {
            Id = "QuickHands",
            Name = "Quick Hands",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Pinpointed Strikes costs {Cut} less mana",
            Tags = { "Bleed", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 3
            }
        },
        {
            Id = "LingeringShade",
            Name = "Lingering Shade",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Leaving Stealth gives +{Dodge}% dodge for 1 turn",
            Tags = { "Stealth", "Dodge" },
            Unlock = {
                Start = true
            },
            Values = {
                Dodge = 10
            }
        },
        {
            Id = "Cutpurse",
            Name = "Cutpurse",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Backstab steals {Mana} mana from the target and gives it to you",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = { 3, 5, 7 }
            }
        },
        {
            Id = "Poised",
            Name = "Poised",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "When Footwork dodges, your next attack deals +{Bonus}%",
            Tags = { "Dodge" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 7
            }
        },
        {
            Id = "OpenWound",
            Name = "Open Wound",
            Pool = "Rogue",
            Rarity = "Rare",
            Hooks = true,
            Description = "Enemies with {Stacks}+ Bleed stacks take +{Bonus}% damage from everyone",
            Tags = { "Bleed", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 20,
                Stacks = 4
            }
        },
        {
            Id = "FannedOut",
            Name = "Deep Sheath",
            Pool = "Rogue",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Fan of Blades holds {Cap} more charges, and you start each fight with {Start} extra charge",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Cap = 2,
                Start = 1
            }
        },
        {
            Id = "Ghostblade",
            Name = "Ghostblade",
            Pool = "Rogue",
            Rarity = "Rare",
            Hooks = true,
            Description = "The first hit of your next attack from Stealth always crits",
            Tags = { "Stealth", "Crit" },
            Unlock = {
                ClassLevel = 5
            }
        },
        {
            Id = "VipersKiss",
            Name = "Viper\'s Kiss",
            Pool = "Rogue",
            Rarity = "Rare",
            Hooks = true,
            Description = "Strike also Poisons the target for {Turns} turns",
            Tags = { "Status" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Turns = 2
            }
        },
        {
            Id = "SecondShadow",
            Name = "Second Shadow",
            Pool = "Rogue",
            Rarity = "Rare",
            Hooks = true,
            Description = "Your first Stealth each fight costs no mana",
            Tags = { "Stealth", "Mana" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "FinalCut",
            Name = "Final Cut",
            Pool = "Rogue",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Thousand Cuts costs {Cut} less mana. If it kills, you get its mana back and slip into Stealth",
            Tags = { "Stealth", "Execute" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Cut = 15
            }
        },
        {
            Id = "Phantom",
            Name = "Phantom",
            Pool = "Rogue",
            Rarity = "Legendary",
            Hooks = true,
            Description = "While in Stealth you take {Cut}% less damage",
            Tags = { "Stealth", "Dodge" },
            Unlock = {
                Oath = "V"
            },
            Values = {
                Cut = 35
            }
        },
        {
            Id = "OneMoreForTheRoad",
            Name = "One More for the Road",
            Pool = "Rogue",
            Rarity = "Legendary",
            Hooks = true,
            Description = "When you throw a full {Cap}-charge Fan of Blades, you follow up with a free Backstab on the enemy that took the most knives",
            Tags = { "Physical" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Cap = 5
            }
        },
        {
            Id = "CrimsonFan",
            Name = "Crimson Fan",
            Pool = "Rogue",
            Rarity = "Rare",
            Hooks = true,
            Description = "Fan of Blades knives deal +{Per}% per Bleed stack on each target",
            Paired = {
                RazorKiss = 1,
                FannedOut = 1
            },
            Tags = { "Bleed" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Per = 2
            }
        },
        {
            Id = "PickpocketsPrize",
            Name = "Pickpocket\'s Prize",
            Pool = "Rogue",
            Rarity = "Rare",
            Hooks = true,
            Description = "Crits out of Stealth steal one buff from the target and give it to you for 2 turns",
            Paired = {
                Ghostblade = 1,
                Cutpurse = 1
            },
            Tags = { "Stealth", "Crit" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "ShadeStep",
            Name = "Shade Step",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Entering Stealth restores {Mana} mana",
            Tags = { "Stealth", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 3
            }
        },
        {
            Id = "SleightOfHand",
            Name = "Sleight of Hand",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Strike has a {Chance}% chance to add 1 Fan of Blades charge",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "SappingWounds",
            Name = "Sapping Wounds",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Description = "Enemies carrying {Stacks} or more of your Bleed stacks deal {Cut}% less damage",
            Tags = { "Bleed" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 3,
                Stacks = { 3, 3, 3 }
            }
        },
        {
            Id = "FadeOut",
            Name = "Fade Out",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "After a Backstab, +{Dodge}% dodge until your next turn",
            Tags = { "Dodge" },
            Unlock = {
                Start = true
            },
            Values = {
                Dodge = 5
            }
        },
        {
            Id = "SmokeTrail",
            Name = "Smoke Trail",
            Pool = "Rogue",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Attacking out of Stealth Blinds the target for 1 turn ({Miss}% miss chance)",
            Tags = { "Stealth", "Status" },
            Unlock = {
                Start = true
            },
            Values = {
                Miss = { 10, 15, 20 }
            }
        },
        {
            Id = "BleedOut",
            Name = "Bleed Out",
            Pool = "Rogue",
            Rarity = "Rare",
            Hooks = true,
            Description = "Fan of Blades on a Bleeding enemy deals all of its remaining Bleed at once and clears it",
            Tags = { "Bleed" },
            Unlock = {
                ClassLevel = 5
            }
        },
        {
            Id = "ThousandWounds",
            Name = "Thousand Wounds",
            Pool = "Rogue",
            Rarity = "Rare",
            Description = "Thousand Cuts started from Stealth strikes with 1 more dash",
            Tags = { "Stealth", "Physical" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "LongShadow",
            Name = "Long Shadow",
            Pool = "Rogue",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "Your Stealth lasts 1 more turn",
            Tags = { "Stealth" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "Gloomblade",
            Name = "Gloomblade",
            Pool = "Rogue",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Each Hemorrhage you cause spreads {Stacks} Bleed stacks to the enemy beside it",
            Tags = { "Bleed" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Stacks = 2
            }
        },
        {
            Id = "LoadedGlove",
            Name = "Loaded Glove",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Haymaker on a Dazed enemy restores {Mana} mana",
            Tags = { "Mana", "Daze" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 4
            }
        },
        {
            Id = "DoubleJab",
            Name = "Double Jab",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Jab has a {Chance}% chance to build 1 more Momentum",
            Tags = { "Momentum" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "CornerMan",
            Name = "Corner Man",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 2,
            Hooks = true,
            Description = "Start each fight with {Stacks} Momentum",
            Tags = { "Momentum" },
            Unlock = {
                Start = true
            },
            Values = {
                Stacks = 1
            }
        },
        {
            Id = "GroundShaker",
            Name = "Ground Shaker",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Ground Pound restores {Mana} mana for each enemy it hits",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 1
            }
        },
        {
            Id = "BobAndWeave",
            Name = "Bob and Weave",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Dodge}% dodge while you hold 3+ Momentum",
            Tags = { "Dodge", "Momentum" },
            Unlock = {
                Start = true
            },
            Values = {
                Dodge = 3
            }
        },
        {
            Id = "DirtyBoxing",
            Name = "Dirty Boxing",
            Pool = "Brawler",
            Rarity = "Rare",
            Hooks = true,
            Description = "Uppercut on a Dazed target also Weakens it for 1 turn",
            Tags = { "Daze", "Status" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "Shockwave",
            Name = "Shockwave",
            Pool = "Brawler",
            Rarity = "Rare",
            Hooks = true,
            Description = "Spending 5+ Momentum on Haymaker Dazes the enemies beside the target",
            Tags = { "Daze", "Momentum" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "Showboat",
            Name = "Showboat",
            Pool = "Brawler",
            Rarity = "Rare",
            Hooks = true,
            Description = "Spending 5+ Momentum Taunts every enemy for 1 turn and wards you for {Ward}% of max health ({SoloWard}% solo). Once every {Every} turns",
            Tags = { "Taunt", "Guard" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Ward = 10,
                SoloWard = 5,
                Every = 3
            }
        },
        {
            Id = "Clinch",
            Name = "Clinch",
            Pool = "Brawler",
            Rarity = "Rare",
            Hooks = true,
            Description = "Uppercut on a Dazed target also Roots it for 1 turn",
            Tags = { "Daze", "Root" },
            Unlock = {
                ClassLevel = 5
            }
        },
        {
            Id = "ComboBreaker",
            Name = "Combo Breaker",
            Pool = "Brawler",
            Rarity = "Rare",
            Hooks = true,
            Description = "A dodged or blocked Haymaker gives back the Momentum it spent",
            Tags = { "Momentum" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "TitleFight",
            Name = "Title Fight",
            Pool = "Brawler",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Limitbreaker lasts 1 more turn and its cooldown is 1 longer; Haymaker can\'t be blocked while you\'re Limitless",
            Tags = { "Momentum", "Crit" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "Earthshaker",
            Name = "Earthshaker",
            Pool = "Brawler",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Ground Pound builds 2 Momentum per enemy hit, and at max Momentum it Dazes everything it hits",
            Tags = { "Daze", "Momentum" },
            Unlock = {
                Oath = "V"
            }
        },
        {
            Id = "Knockout",
            Name = "Knockout",
            Pool = "Brawler",
            Rarity = "Rare",
            Hooks = true,
            Description = "Haymaker on a Dazed target always crits",
            Paired = {
                LoadedGlove = 1,
                DirtyBoxing = 1
            },
            Tags = { "Daze", "Crit" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "Flurry",
            Name = "Flurry",
            Pool = "Brawler",
            Rarity = "Rare",
            Hooks = true,
            Description = "Jab lands one more punch while you hold 3+ Momentum",
            Paired = {
                DoubleJab = 1,
                BobAndWeave = 1
            },
            Tags = { "Momentum" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "BitterCold",
            Name = "Bitter Cold",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Chilled enemies take +{Bonus}% damage from you",
            Tags = { "Chill" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 3
            }
        },
        {
            Id = "SiphonMastery",
            Name = "Overflow Mastery",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Arcane Overflow also restores {Mana} mana at once",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 5
            }
        },
        {
            Id = "FocusedBolt",
            Name = "Focused Bolt",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "An Overcharged Arcane Bolt has a {Chance}% chance to give 1 extra Arcane Charge",
            Tags = { "Charge" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 20
            }
        },
        {
            Id = "BarrierWeave",
            Name = "Barrier Weave",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Arcane Barrier absorbs {Bonus}% more",
            Tags = { "Ward", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 20
            }
        },
        {
            Id = "GlacialArmor",
            Name = "Glacial Armor",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Spellward absorbs {Bonus}% more",
            Tags = { "Ward" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 20
            }
        },
        {
            Id = "GlacialSpike",
            Name = "Glacial Spike",
            Pool = "Wizard",
            Rarity = "Rare",
            Hooks = true,
            Description = "Frost Lance adds a second stack of Chilled",
            Tags = { "Chill" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "ArcaneSurplus",
            Name = "Arcane Surplus",
            Pool = "Wizard",
            Rarity = "Rare",
            Hooks = true,
            Description = "Start each fight with {Stacks} Arcane Charge",
            Tags = { "Charge" },
            Unlock = {
                Start = true
            },
            Values = {
                Stacks = 1
            }
        },
        {
            Id = "Shatterpoint",
            Name = "Shatterpoint",
            Pool = "Wizard",
            Rarity = "Rare",
            Hooks = true,
            Description = "Arcane Bolt on a Frozen enemy deals double damage and shatters the ice",
            Tags = { "Chill", "Charge" },
            Unlock = {
                ClassLevel = 5
            }
        },
        {
            Id = "Whiteout",
            Name = "Whiteout",
            Pool = "Wizard",
            Rarity = "Rare",
            Hooks = true,
            Description = "Every later Blizzard strike has a {Chance}% chance to add Chilled",
            Tags = { "Chill" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Chance = 25
            }
        },
        {
            Id = "EmpoweringWard",
            Name = "Empowering Ward",
            Pool = "Wizard",
            Rarity = "Rare",
            Hooks = true,
            Description = "Allies Warded by Arcane Barrier deal +{Bonus}% damage while the ward holds",
            Tags = { "Ward", "Ally" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Bonus = 10
            }
        },
        {
            Id = "Starfall",
            Name = "Starfall",
            Pool = "Wizard",
            Rarity = "Legendary",
            Description = "Arcane Annihilation fires 1 more volley for every {Per} Arcane Charge spent",
            Tags = { "Charge" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Per = 3
            }
        },
        {
            Id = "AbsoluteZero",
            Name = "Absolute Zero",
            Pool = "Wizard",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Your hits deal +{Bonus}% to Frozen enemies",
            Tags = { "Chill" },
            Unlock = {
                Oath = "V"
            },
            Values = {
                Bonus = 20
            }
        },
        {
            Id = "DeepWinter",
            Name = "Deep Winter",
            Pool = "Wizard",
            Rarity = "Rare",
            Hooks = true,
            Description = "Bosses can be frozen by your Chill, at {Stacks} stacks",
            Paired = {
                BitterCold = 1,
                GlacialSpike = 1
            },
            Tags = { "Chill" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Stacks = 5
            }
        },
        {
            Id = "ArcaneTorrent",
            Name = "Arcane Torrent",
            Pool = "Wizard",
            Rarity = "Rare",
            Hooks = true,
            Description = "An Overcharged Arcane Bolt fires a second bolt at {Share}% power",
            Paired = {
                FocusedBolt = 1,
                ArcaneSurplus = 1
            },
            Tags = { "Charge" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "SwiftArrows",
            Name = "Swift Arrows",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Quick Shot has a {Chance}% chance to add 2 Marks instead of 1",
            Tags = { "Mark" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "PatientDraw",
            Name = "Patient Draw",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Aimed Shot and Marked for Death deal +{Per}% more per Mark spent",
            Tags = { "Mark" },
            Unlock = {
                Start = true
            },
            Values = {
                Per = 4
            }
        },
        {
            Id = "Tumble",
            Name = "Tumble",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Fall Back\'s Evasive also gives +{Dodge}% dodge",
            Tags = { "Dodge" },
            Unlock = {
                Start = true
            },
            Values = {
                Dodge = 10
            }
        },
        {
            Id = "SpringSteel",
            Name = "Spring Steel",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "When Bear Trap snaps, each enemy beside the target has a {Chance}% chance to be Rooted for 1 turn",
            Tags = { "Root" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 20
            }
        },
        {
            Id = "EagleEye",
            Name = "Eagle Eye",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Steady Aim gives +{Crit}% more crit chance",
            Tags = { "Crit" },
            Unlock = {
                Start = true
            },
            Values = {
                Crit = 2
            }
        },
        {
            Id = "HuntersCall",
            Name = "Hunter\'s Call",
            Pool = "Ranger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Allies deal +{Per}% damage per Mark on the target",
            Tags = { "Mark", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Per = 4
            }
        },
        {
            Id = "SplitShot",
            Name = "Split Shot",
            Pool = "Ranger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Quick Shot also hits the enemy beside the target for {Share}% damage",
            Tags = { "Mark" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "Cloudburst",
            Name = "Cloudburst",
            Pool = "Ranger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Arrow Rain falls in {Extra} more barrage",
            Tags = { "Physical" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Extra = 1
            }
        },
        {
            Id = "PartingShot",
            Name = "Parting Shot",
            Pool = "Ranger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Fall Back looses a second arrow",
            Tags = { "Mark", "Dodge" },
            Unlock = {
                ClassLevel = 5
            }
        },
        {
            Id = "Tripline",
            Name = "Tripline",
            Pool = "Ranger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Bear Trap\'s Trapped lasts 1 more turn",
            Tags = { "Root" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "KillOrder",
            Name = "Kill Order",
            Pool = "Ranger",
            Rarity = "Legendary",
            Hooks = true,
            Description = "When Marked for Death kills, the target\'s Marks spread to every other enemy",
            Tags = { "Mark", "Execute" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "Apex",
            Name = "Apex",
            Pool = "Ranger",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Marks can stack 2 higher, and Marked for Death headshots at the new max",
            Tags = { "Mark" },
            Unlock = {
                Oath = "V"
            },
            Perks = {
                ExtraMarks = 2
            }
        },
        {
            Id = "Volley",
            Name = "Volley",
            Pool = "Ranger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Quick Shot fires a second arrow. The second arrow doesn\'t add a Mark",
            Paired = {
                SwiftArrows = 1,
                SplitShot = 1
            },
            Tags = { "Mark" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "PinnedDown",
            Name = "Pinned Down",
            Pool = "Ranger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Rooted or Trapped enemies take +{Bonus}% from your shots",
            Paired = {
                SpringSteel = 1,
                Tripline = 1
            },
            Tags = { "Root" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Bonus = 20
            }
        },
        {
            Id = "GentleHands",
            Name = "Gentle Hands",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Mend has a {Chance}% chance to give 1 extra Blessing",
            Tags = { "Heal", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "HarshLight",
            Name = "Harsh Light",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Smite restores {Mana} mana",
            Tags = { "Holy", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 2
            }
        },
        {
            Id = "FerventBlessing",
            Name = "Fervent Blessing",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Bless gives {Bonus}% more damage",
            Tags = { "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 3
            }
        },
        {
            Id = "HeavyChains",
            Name = "Heavy Chains",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Condemn\'s heal is {Bonus}% stronger",
            Tags = { "Heal", "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 20
            }
        },
        {
            Id = "BrighterGlow",
            Name = "Brighter Glow",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Afterglow can ward {AfterglowCap} more per heal",
            Tags = { "Ward", "Heal" },
            Unlock = {
                Start = true
            },
            Perks = {
                AfterglowCap = 1
            }
        },
        {
            Id = "TurningTide",
            Name = "Turning Tide",
            Pool = "Priest",
            Rarity = "Rare",
            Hooks = true,
            Description = "Changing aspect makes your next spell {Bonus}% stronger",
            Tags = { "Aspect" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 20
            }
        },
        {
            Id = "SharedLight",
            Name = "Shared Light",
            Pool = "Priest",
            Rarity = "Rare",
            Hooks = true,
            Description = "Mend also heals the lowest-health ally for {Share}% as much",
            Tags = { "Heal", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 40
            }
        },
        {
            Id = "Purge",
            Name = "Purge",
            Pool = "Priest",
            Rarity = "Rare",
            Hooks = true,
            Description = "Bless cleanses every harmful effect",
            Tags = { "Status", "Ally" },
            Unlock = {
                ClassLevel = 5
            }
        },
        {
            Id = "HallowedGround",
            Name = "Hallowed Ground",
            Pool = "Priest",
            Rarity = "Rare",
            Hooks = true,
            Description = "Radiance\'s Sear lasts {Turns} more turn",
            Tags = { "Holy", "Ally" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Turns = 1
            }
        },
        {
            Id = "Choir",
            Name = "Choir",
            Pool = "Priest",
            Rarity = "Legendary",
            Description = "Radiance hits a second time at {Share}% strength",
            Tags = { "Holy" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Share = 25
            }
        },
        {
            Id = "TwofoldLight",
            Name = "Twofold Light",
            Pool = "Priest",
            Rarity = "Legendary",
            Hooks = true,
            Description = "In Wrath, Smite also hits a second enemy for {Share}%. In Mercy, Mend also heals a second ally for {Share}%",
            Tags = { "Aspect" },
            Unlock = {
                Oath = "V"
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "EvenScales",
            Name = "Even Scales",
            Pool = "Priest",
            Rarity = "Rare",
            Hooks = true,
            Description = "Smite heals the lowest ally for {Share}% of its damage",
            Paired = {
                GentleHands = 1,
                HarshLight = 1
            },
            Tags = { "Aspect", "Heal" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Share = 25
            }
        },
        {
            Id = "IronFaith",
            Name = "Iron Faith",
            Pool = "Priest",
            Rarity = "Rare",
            Hooks = true,
            Description = "Condemn spreads to an enemy beside the target",
            Paired = {
                HeavyChains = 1,
                TurningTide = 1
            },
            Tags = { "Holy" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "HeavySwing",
            Name = "Heavy Swing",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Hew has a {Chance}% chance to hit again (no extra Rage)",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 10
            }
        },
        {
            Id = "Kindling",
            Name = "Kindling",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Hew builds {Rage} more Rage",
            Tags = { "Rage" },
            Unlock = {
                Start = true
            },
            Values = {
                Rage = 2
            }
        },
        {
            Id = "SeethingBlade",
            Name = "Seething Blade",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Each Reckless Slashes hit builds {Rage} Rage",
            Tags = { "Rage" },
            Unlock = {
                Start = true
            },
            Values = {
                Rage = 1
            }
        },
        {
            Id = "Hardened",
            Name = "Hardened",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Your Rage armour is {Bonus}% stronger",
            Tags = { "Rage", "Health" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 17
            }
        },
        {
            Id = "RedMist",
            Name = "Red Mist",
            Pool = "Berserker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Bloodletting also gives +{Crit}% crit chance",
            Tags = { "Rage", "Crit" },
            Unlock = {
                Start = true
            },
            Values = {
                Crit = 10
            }
        },
        {
            Id = "Quake",
            Name = "Quake",
            Pool = "Berserker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Earthsplitter Dazes the target for 1 turn",
            Tags = { "Daze" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "Savor",
            Name = "Savor",
            Pool = "Berserker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Bloodthirst heals {Heal}% more and builds {Rage} Rage back",
            Tags = { "Rage", "Heal" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Heal = 10,
                Rage = 10
            }
        },
        {
            Id = "FuryUnbound",
            Name = "Fury Unbound",
            Pool = "Berserker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Rage from your hits is {Bonus}% higher while Bloodraged",
            Tags = { "Rage" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Bonus = 50
            }
        },
        {
            Id = "Worldbreaker",
            Name = "Worldbreaker",
            Pool = "Berserker",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Wrathfall also strikes every other enemy for {Share}% of its damage",
            Tags = { "Rage" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Share = 25
            }
        },
        {
            Id = "Gorge",
            Name = "Gorge",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Description = "Bloodthirst costs {Cut} less Rage",
            Tags = { "Rage" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 5
            }
        },
        {
            Id = "ScarTissue",
            Name = "Scar Tissue",
            Pool = "Berserker",
            Rarity = "Rare",
            Hooks = true,
            Description = "When Bloodraged wears off, heal {Heal}% of your max health",
            Tags = { "Rage", "Heal" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Heal = 10
            }
        },
        {
            Id = "Bloodstorm",
            Name = "Bloodstorm",
            Pool = "Berserker",
            Rarity = "Legendary",
            Hooks = true,
            Description = "While Bloodraged, Reckless Slashes ends with a fourth strike for {Share}% of its damage",
            Tags = { "Rage", "Physical" },
            Unlock = {
                Oath = "V"
            },
            Values = {
                Share = 35
            }
        },
        {
            Id = "Glutton",
            Name = "Glutton",
            Pool = "Berserker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Bloodthirst\'s healing past full health becomes Rage: {Per} for every 1% of max health",
            Paired = {
                Gorge = 1,
                Savor = 1
            },
            Tags = { "Rage", "Heal" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Per = 1
            }
        },
        {
            Id = "EndlessFury",
            Name = "Endless Fury",
            Pool = "Berserker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Wrathfall leaves {Rage} Rage behind",
            Paired = {
                Kindling = 1,
                FuryUnbound = 1
            },
            Tags = { "Rage" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Rage = 20
            }
        },
        {
            Id = "HexKnuckles",
            Name = "Hex Knuckles",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Each Hex Jab punch has a {Chance}% chance to add 1 more Witchburn",
            Tags = { "Witchburn" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "BrandDeep",
            Name = "Brand Deep",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Witchbrand on a target at its Witchburn cap refunds {Mana} mana",
            Tags = { "Witchburn", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = { 3, 5, 7 }
            }
        },
        {
            Id = "SweepingEmbers",
            Name = "Sweeping Embers",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Pyre Sweep has a {Chance}% chance per enemy to add 1 more Witchburn",
            Tags = { "Witchburn" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "HungryHands",
            Name = "Hungry Hands",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Devour the Flame heals +{Heal}%",
            Tags = { "Heal" },
            Unlock = {
                Start = true
            },
            Values = {
                Heal = 8
            }
        },
        {
            Id = "SlowBurn",
            Name = "Slow Burn",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Your Witchburn ticks deal +{Bonus}%",
            Tags = { "Witchburn" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 6
            }
        },
        {
            Id = "DeepHex",
            Name = "Deep Hex",
            Pool = "Devourer",
            Rarity = "Rare",
            Hooks = true,
            Description = "Your Witchburn makes enemies take {Vulnerability}% more damage per stack instead of 5%",
            Tags = { "Witchburn", "Vulnerable" },
            Unlock = {
                Start = true
            },
            Values = {
                Vulnerability = 6
            }
        },
        {
            Id = "EmberFeast",
            Name = "Ember Feast",
            Pool = "Devourer",
            Rarity = "Rare",
            Hooks = true,
            Description = "Devour the Flame gives back {Mana} mana for each enemy it draws from",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 3
            }
        },
        {
            Id = "StokeThePyre",
            Name = "Stoke the Pyre",
            Pool = "Devourer",
            Rarity = "Rare",
            Hooks = true,
            Description = "Your Witchburn can stack {Stacks} higher on enemies (6, or 8 in Hexflame)",
            Tags = { "Witchburn" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Stacks = 1
            }
        },
        {
            Id = "LeapingFlame",
            Name = "Leaping Flame",
            Pool = "Devourer",
            Rarity = "Rare",
            Hooks = true,
            Description = "When an enemy dies with your Witchburn on it, half its stacks (rounded up) leap to the nearest enemy",
            Tags = { "Witchburn" },
            Unlock = {
                ClassLevel = 5
            }
        },
        {
            Id = "LastSupper",
            Name = "Last Supper",
            Pool = "Devourer",
            Rarity = "Rare",
            Hooks = true,
            Description = "Devour the Flame heals {Heal}% more while you\'re below a third of your health",
            Tags = { "Heal", "LowHealth" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Heal = 50
            }
        },
        {
            Id = "UndyingPyre",
            Name = "Undying Pyre",
            Pool = "Devourer",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Devour the Flame no longer puts out Hexflame: your self-burn drops to 1 stack instead",
            Tags = { "Witchburn", "LowHealth" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "Conflagration",
            Name = "Conflagration",
            Pool = "Devourer",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Your Witchburn ticks also burn each enemy beside the target for {Share}% of the tick",
            Tags = { "Witchburn" },
            Unlock = {
                Oath = "V"
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "CovenFeast",
            Name = "Coven Feast",
            Pool = "Devourer",
            Rarity = "Rare",
            Hooks = true,
            Description = "Ember Hunger can save you {Uses} times per fight instead of once",
            Paired = {
                HungryHands = 1,
                LastSupper = 1
            },
            Tags = { "Heal", "LowHealth" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Uses = 2
            }
        },
        {
            Id = "BrandOfRuin",
            Name = "Brand of Ruin",
            Pool = "Devourer",
            Rarity = "Rare",
            Hooks = true,
            Description = "Witchbrand always crits a target at its Witchburn cap",
            Paired = {
                BrandDeep = 1,
                DeepHex = 1
            },
            Tags = { "Crit", "Witchburn" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "SmoulderingWard",
            Name = "Smouldering Ward",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Description = "Devour the Flame wards you for {Ward} per stack it draws, up to 15% of your max health",
            Tags = { "Ward", "Witchburn" },
            Unlock = {
                Start = true
            },
            Values = {
                Ward = 1
            }
        },
        {
            Id = "FireEater",
            Name = "Fire Eater",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Per}% damage for each of your own Hexflame stacks",
            Tags = { "Witchburn", "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Per = 1
            }
        },
        {
            Id = "EmberWard",
            Name = "Ember Ward",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Description = "Allies take {Cut}% less damage from enemies carrying 3 or more of your Witchburn",
            Tags = { "Witchburn", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 2
            }
        },
        {
            Id = "Tinder",
            Name = "Tinder",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Your first Witchburn on each enemy each fight adds {Stacks} more",
            Tags = { "Witchburn" },
            Unlock = {
                Start = true
            },
            Values = {
                Stacks = 1
            }
        },
        {
            Id = "Smokescreen",
            Name = "Smokescreen",
            Pool = "Devourer",
            Rarity = "Common",
            Ranks = 3,
            Description = "Enemies carrying 4 or more of your Witchburn have a {Chance}% chance to miss",
            Tags = { "Witchburn" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 5
            }
        },
        {
            Id = "Flashpoint",
            Name = "Flashpoint",
            Pool = "Devourer",
            Rarity = "Rare",
            Hooks = true,
            Description = "When your burn brings an enemy to its Witchburn cap, it takes {Damage} damage per stack at once",
            Tags = { "Witchburn" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Damage = 5
            }
        },
        {
            Id = "AshenFeast",
            Name = "Ashen Feast",
            Pool = "Devourer",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Devour the Flame also heals every ally for {Share}% of what it heals you",
            Tags = { "Heal", "Ally" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Share = 25
            }
        },
        {
            Id = "SpreadingHex",
            Name = "Spreading Hex",
            Pool = "Devourer",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Witchbrand\'s leap happens at any stack count",
            Tags = { "Witchburn" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "BurningBlood",
            Name = "Burning Blood",
            Pool = "Devourer",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "In Hexflame, your hits heal you 1 for each Witchburn stack on the target, up to {Max}",
            Tags = { "Heal", "Witchburn" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Max = 5
            }
        },
        {
            Id = "EternalPyre",
            Name = "Eternal Pyre",
            Pool = "Devourer",
            Rarity = "Legendary",
            Description = "Devour the Flame heals in full past its stack cap, and its cooldown is 1 turn shorter",
            Tags = { "Heal" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "FreeHexcraft",
            Name = "Free Hexcraft",
            Pool = "Devourer",
            Rarity = "Legendary",
            Description = "In Hexflame, Witchbrand and Pyre Sweep cost no mana",
            Tags = { "Witchburn", "Mana" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "HallowedEdge",
            Name = "Hallowed Edge",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Hallowed Cut has a {Chance}% chance to set Holy Flame",
            Tags = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "MightySmite",
            Name = "Mighty Smite",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Smiting Blow has a {Chance}% chance to end the stance gem\'s rest",
            Tags = { "Stance" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 20
            }
        },
        {
            Id = "FaithfulShield",
            Name = "Faithful Oath",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Oath of Arms is +{Bonus}% stronger",
            Tags = { "Ally", "Stance" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 12
            }
        },
        {
            Id = "BlessedEarth",
            Name = "Blessed Earth",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Oath of Arms restores {Mana} mana to each ally it lands on",
            Tags = { "Ally", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 2
            }
        },
        {
            Id = "BrightEdge",
            Name = "Bright Edge",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Zeal\'s damage bonus is {Bonus}% higher",
            Tags = { "Stance" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 3
            }
        },
        {
            Id = "IronVow",
            Name = "Iron Vow",
            Pool = "Paladin",
            Rarity = "Rare",
            Hooks = true,
            Description = "Rebuke\'s Weakness cuts {Percent}% of the target\'s damage instead of 20% and lasts a turn longer",
            Tags = { "Status" },
            Unlock = {
                Start = true
            },
            Values = {
                Percent = 30
            }
        },
        {
            Id = "SpreadingLight",
            Name = "Spreading Light",
            Pool = "Paladin",
            Rarity = "Rare",
            Hooks = true,
            Description = "Oath of Arms also goes on the most wounded other ally",
            Tags = { "Ally", "Stance" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "RighteousFury",
            Name = "Righteous Fury",
            Pool = "Paladin",
            Rarity = "Rare",
            Hooks = true,
            Description = "Your charged hit lasts for {Hits} hits",
            Tags = { "Holy", "Stance" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Hits = 2
            }
        },
        {
            Id = "SwiftJudgement",
            Name = "Gathering Judgement",
            Pool = "Paladin",
            Rarity = "Rare",
            Hooks = true,
            Description = "Switching stance with the gem stores a charge, up to {Max}. Your next Final Judgement spends them for +{Bonus}% damage each",
            Tags = { "Stance" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Bonus = 15,
                Max = 3
            }
        },
        {
            Id = "AnsweredPrayer",
            Name = "Answered Prayer",
            Pool = "Paladin",
            Rarity = "Rare",
            Hooks = true,
            Description = "Oath of Arms gives back its mana when cast on an ally below half health",
            Tags = { "Ally", "Mana" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "Undivided",
            Name = "Undivided",
            Pool = "Paladin",
            Rarity = "Legendary",
            Hooks = true,
            Description = "After you change stance, you keep the old stance\'s bonus too until your next turn",
            Tags = { "Stance" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "AvatarOfJudgement",
            Name = "Avatar of Judgement",
            Pool = "Paladin",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Final Judgement passes both verdicts: your stance\'s first, then the other at {Share}% power",
            Tags = { "Holy", "Stance" },
            Unlock = {
                Oath = "V"
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "SearingWard",
            Name = "Searing Rebuke",
            Pool = "Paladin",
            Rarity = "Rare",
            Hooks = true,
            Description = "An enemy you\'ve made Weak takes {Damage} holy damage every time it attacks",
            Paired = {
                FaithfulShield = 1,
                IronVow = 1
            },
            Tags = { "Status", "Holy" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Damage = 3
            }
        },
        {
            Id = "CrownOfZeal",
            Name = "Crown of Zeal",
            Pool = "Paladin",
            Rarity = "Rare",
            Hooks = true,
            Description = "Your charged hit also deals its holy bonus to every other enemy",
            Paired = {
                BrightEdge = 1,
                RighteousFury = 1
            },
            Tags = { "Holy", "Stance" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "BitingLinks",
            Name = "Biting Links",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Your Soul Chains give your dead {Bonus}% more damage per chain",
            Tags = { "Chains", "Bound" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 2
            }
        },
        {
            Id = "SnappingLinks",
            Name = "Snapping Links",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Rend restores {Mana} mana for each Soul Chain it uses up, up to {Cap}",
            Tags = { "Chains", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 1,
                Cap = { 10, 10, 10 }
            }
        },
        {
            Id = "Haunting",
            Name = "Haunting",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "While Ghastly Armament\'s order holds, each ordered strike that lands mends that summon for {Mend}% of its Soul Force",
            Tags = { "Bound" },
            Unlock = {
                Start = true
            },
            Values = {
                Mend = 2
            }
        },
        {
            Id = "LastErrand",
            Name = "Last Errand",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "When a summon\'s Soul Force runs out, it makes one last strike at the last enemy that hit you, at {Share}% power",
            Tags = { "Bound" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = { 40, 70, 100 }
            }
        },
        {
            Id = "VividEcho",
            Name = "Vivid Echo",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Soul Imbue also wards the ally for {Ward}% of your max Soul Force",
            Tags = { "Bound", "Ally", "Ward" },
            Unlock = {
                Start = true
            },
            Values = {
                Ward = 5
            }
        },
        {
            Id = "PassingChains",
            Name = "Passing Chains",
            Pool = "Soulwarden",
            Rarity = "Rare",
            Hooks = true,
            Description = "When an enemy holding your Soul Chains dies, its chains jump to the nearest enemy",
            Tags = { "Chains" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "DeadWeight",
            Name = "Dead Weight",
            Pool = "Soulwarden",
            Rarity = "Rare",
            Hooks = true,
            Description = "An enemy holding {Need} of your Soul Chains deals {Cut}% less damage",
            Tags = { "Chains" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 10,
                Need = 3
            }
        },
        {
            Id = "WatchfulDead",
            Name = "Watchful Dead",
            Pool = "Soulwarden",
            Rarity = "Rare",
            Hooks = true,
            Description = "When an enemy your Knight has Weakened attacks, your Marksman shoots it for {Share}% of a Soul Arrow, once a turn",
            Tags = { "Bound", "Ally" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "RestlessReturn",
            Name = "Restless Return",
            Pool = "Soulwarden",
            Rarity = "Rare",
            Hooks = true,
            Description = "A fallen summon comes back Empowered for {Turns} of your turns, and returning costs {Cut} less mana",
            Tags = { "Bound" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Turns = 2,
                Cut = 5
            }
        },
        {
            Id = "EchoOfTheDead",
            Name = "Echo of the Dead",
            Pool = "Soulwarden",
            Rarity = "Rare",
            Hooks = true,
            Description = "Soul Imbue\'s afterimage adds {Chains} more Soul Chain to each enemy it hits",
            Tags = { "Bound", "Ally" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Chains = 1
            }
        },
        {
            Id = "GraveLevy",
            Name = "Soul Lord",
            Pool = "Soulwarden",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Empower lights up both of your dead at once, each in the form you last picked for it, but Empower costs {Mana} more mana",
            Tags = { "Bound" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Mana = 10
            }
        },
        {
            Id = "ChainsWithoutEnd",
            Name = "Chains Without End",
            Pool = "Soulwarden",
            Rarity = "Legendary",
            Hooks = true,
            Description = "While your mega minion stands, Unburden\'s cooldown is 1 and it costs no mana",
            Tags = { "Chains" },
            Unlock = {
                Oath = "V"
            }
        },
        {
            Id = "GraveShackles",
            Name = "Grave Shackles",
            Pool = "Soulwarden",
            Rarity = "Rare",
            Hooks = true,
            Description = "Rend leaves 1 Soul Chain behind on each enemy it hits",
            Paired = {
                BitingLinks = 1,
                SnappingLinks = 1
            },
            Tags = { "Chains" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "UnquietDead",
            Name = "Unquiet Dead",
            Pool = "Soulwarden",
            Rarity = "Rare",
            Hooks = true,
            Description = "When your Knight or Marksman falls, the other is Empowered for {Turns} of your turns and its Soul Force is restored to full",
            Paired = {
                LastErrand = 1,
                RestlessReturn = 1
            },
            Tags = { "Bound" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Turns = 2
            }
        },
        {
            Id = "LeadenLinks",
            Name = "Leaden Links",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Description = "Enemies holding {Need} or more of your Soul Chains have {Cut} less dodge and block chance",
            Tags = { "Chains" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 5,
                Need = { 2, 2, 2 }
            }
        },
        {
            Id = "LanternOil",
            Name = "Lantern Oil",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Description = "When Lantern Lash hits an enemy already full of your Soul Chains, {Chance}% chance to add one to the nearest other enemy",
            Tags = { "Chains" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 25
            }
        },
        {
            Id = "LoosenedBonds",
            Name = "Loosened Bonds",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Description = "Release has a {Chance}% chance to clear one debuff from each ally it wards",
            Tags = { "Chains", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 25
            }
        },
        {
            Id = "SpectralTithe",
            Name = "Spectral Tithe",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Description = "When one of your dead lands a killing blow, it mends {Mend}% of its Soul Force",
            Tags = { "Bound" },
            Unlock = {
                Start = true
            },
            Values = {
                Mend = 5
            }
        },
        {
            Id = "LanternsWarmth",
            Name = "Lantern\'s Warmth",
            Pool = "Soulwarden",
            Rarity = "Common",
            Ranks = 3,
            Description = "Empowering one of your dead mends the other for {Mend}% of its Soul Force",
            Tags = { "Bound" },
            Unlock = {
                Start = true
            },
            Values = {
                Mend = 5
            }
        },
        {
            Id = "WholeAgain",
            Name = "Whole Again",
            Pool = "Soulwarden",
            Rarity = "Rare",
            Description = "When Grave Union ends, your Knight and Marksman return at full Soul Force",
            Tags = { "Bound" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "UnfadingLinks",
            Name = "Unfading Links",
            Pool = "Soulwarden",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Your Soul Chains don\'t wear off on their own",
            Tags = { "Chains" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "IronVigil",
            Name = "Iron Vigil",
            Pool = "Soulwarden",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Empowered lasts 1 more turn on your dead and your mega minion",
            Tags = { "Bound" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "SwiftRising",
            Name = "Swift Rising",
            Pool = "Soulwarden",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Your fallen dead return 1 turn sooner",
            Tags = { "Bound" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "TwoGraves",
            Name = "Two Graves",
            Pool = "Soulwarden",
            Rarity = "Legendary",
            Description = "Grave Union raises both the Grave Colossus and the Pale Reaper, each with {Weak} less Soul Force and damage. With the Chain Weaver, it rises alone with {Strong} more instead",
            Tags = { "Bound" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Weak = "a third",
                Strong = "a third"
            }
        },
        {
            Id = "Everbound",
            Name = "Everbound",
            Pool = "Soulwarden",
            Rarity = "Legendary",
            Description = "Rend doesn\'t use up your Soul Chains, but its cooldown is {Cooldown} turns longer",
            Tags = { "Chains" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Cooldown = 2
            }
        },
        {
            Id = "SteadyPistols",
            Name = "Steady Pistols",
            Pool = "Stormslinger",
            Rarity = "Common",
            Ranks = 3,
            Description = "Twin Shot has a {Chance}% chance to use no rounds",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "HotBarrels",
            Name = "Hot Barrels",
            Pool = "Stormslinger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Fan the Hammer deals +{Bonus}%",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 10
            }
        },
        {
            Id = "LiveRound",
            Name = "Live Round",
            Pool = "Stormslinger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Arc Round refunds {Mana} mana when it arcs",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = { 3, 5, 7 }
            }
        },
        {
            Id = "RollingThunder",
            Name = "Rolling Thunder",
            Pool = "Stormslinger",
            Rarity = "Common",
            Ranks = 3,
            Description = "Thunderclap has a {Chance}% chance to push each enemy it hits back 1 more place",
            Tags = { "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 10
            }
        },
        {
            Id = "ReturnFire",
            Name = "Return Fire",
            Pool = "Stormslinger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Live Wire\'s counter deals +{Bonus}%",
            Tags = { "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 20
            }
        },
        {
            Id = "StaticStep",
            Name = "Static Step",
            Pool = "Stormslinger",
            Rarity = "Rare",
            Hooks = true,
            IconOf = "StaticCharge",
            Description = "Dodging an attack gives you {Stacks} Discharge, once a turn",
            Tags = { "Discharge" },
            Unlock = {
                Start = true
            },
            Values = {
                Stacks = 1
            }
        },
        {
            Id = "StaticCharge",
            Name = "Static Charge",
            Pool = "Stormslinger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Start each fight with {Stacks} Discharge",
            Tags = { "Discharge" },
            Unlock = {
                Start = true
            },
            Values = {
                Stacks = 1
            }
        },
        {
            Id = "ChainArc",
            Name = "Chain Arc",
            Pool = "Stormslinger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Arc Round arcs to {Arcs} more enemy",
            Tags = { "Magic" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Arcs = 1
            }
        },
        {
            Id = "StormSurge",
            Name = "Storm Surge",
            Pool = "Stormslinger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Your storm lightning is {Share}% of each hit\'s base damage instead of 57.5%",
            Tags = { "Magic" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Share = 75
            }
        },
        {
            Id = "Ozone",
            Name = "Ozone",
            Pool = "Stormslinger",
            Rarity = "Rare",
            Hooks = true,
            Description = "You deal +{Bonus}% damage for each Discharge stack",
            Tags = { "Discharge" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Bonus = 2
            }
        },
        {
            Id = "RideTheLightning",
            Name = "Ride the Lightning",
            Pool = "Stormslinger",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Thunderstrike no longer ends the storm",
            Tags = { "Magic" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "EndlessVolley",
            Name = "Endless Volley",
            Pool = "Stormslinger",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Fan the Hammer reloads when the cylinder runs dry and keeps firing until it has fired your cylinder\'s full capacity of rounds. That reload doesn\'t cost Discharge",
            Tags = { "Physical" },
            Unlock = {
                Oath = "V"
            }
        },
        {
            Id = "Thunderhammer",
            Name = "Thunderhammer",
            Pool = "Stormslinger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Fan the Hammer\'s last shot calls lightning down on its target for that shot\'s damage as magic damage",
            Paired = {
                HotBarrels = 1,
                StaticStep = 1
            },
            Tags = { "Magic" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "Conductor",
            Name = "Conductor",
            Pool = "Stormslinger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Live Wire\'s counter strikes every enemy",
            Paired = {
                ReturnFire = 1,
                StaticCharge = 1
            },
            Tags = { "Magic" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "StaticField",
            Name = "Static Field",
            Pool = "Stormslinger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Enemies hit by your lightning have a {Chance}% chance to miss their next attack",
            Tags = { "Magic", "Status" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 5
            }
        },
        {
            Id = "Insulated",
            Name = "Insulated",
            Pool = "Stormslinger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "While Charged, you take {Cut}% less damage",
            Tags = { "Guard" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 3
            }
        },
        {
            Id = "StormLash",
            Name = "Storm Lash",
            Pool = "Stormslinger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Kills during Stormbringer give 1 Discharge",
            Tags = { "Discharge", "Execute" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "LongStorm",
            Name = "Long Storm",
            Pool = "Stormslinger",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "Stormbringer lasts 1 more turn",
            Tags = { "Magic" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "BottomlessCylinder",
            Name = "Bottomless Cylinder",
            Pool = "Stormslinger",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Outside Stormbringer, each Discharge stack pulls your next turn a little closer",
            Tags = { "Discharge" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Per = 1
            }
        },
        {
            Id = "GatheringClouds",
            Name = "Gathering Clouds",
            Pool = "Stormslinger",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "At the start of your turn with 3 or more Discharge, lightning strikes a random enemy for {Damage} per Discharge",
            Tags = { "Magic", "Discharge" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Damage = 5
            }
        },
        {
            Id = "LivingBattery",
            Name = "Living Battery",
            Pool = "Stormslinger",
            Rarity = "Legendary",
            Description = "Thunderstrike only spends half your Discharge",
            Tags = { "Discharge" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "RollingFog",
            Name = "Rolling Fog",
            Pool = "Mistwalker",
            Rarity = "Common",
            Hooks = true,
            Description = "The Mist fades {Fade} less at the end of your turn",
            Tags = { "Mist" },
            Unlock = {
                Start = true
            },
            Values = {
                Fade = 3
            }
        },
        {
            Id = "DewCatcher",
            Name = "Dew Catcher",
            Pool = "Mistwalker",
            Rarity = "Common",
            Hooks = true,
            Description = "Dew Point can give up to {Max} Mist a round instead of 12",
            Tags = { "Mist" },
            Unlock = {
                Start = true
            },
            Values = {
                Max = 20
            }
        },
        {
            Id = "FinePoint",
            Name = "Fine Point",
            Pool = "Mistwalker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Lunge deals {Bonus} more damage",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 2
            }
        },
        {
            Id = "SharpReply",
            Name = "Sharp Reply",
            Pool = "Mistwalker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Riposte\'s counter deals {Bonus} more damage",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 3
            }
        },
        {
            Id = "ColdHands",
            Name = "Cold Hands",
            Pool = "Mistwalker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Haunt\'s wisp stabs for {Bonus} more and gives {Mist} more Mist",
            Tags = { "Mist" },
            Unlock = {
                Start = true
            },
            Values = {
                Mist = 3,
                Bonus = 2
            }
        },
        {
            Id = "PallBearer",
            Name = "Pall Bearer",
            Pool = "Mistwalker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Enshrouded and Shrouding cost {Mist} less Mist",
            Tags = { "Mist" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Mist = 10
            }
        },
        {
            Id = "MistMantle",
            Name = "Mist Mantle",
            Pool = "Mistwalker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Allies take {Cut}% less damage for each Mist tier reached, up to 12% at Whiteout",
            Tags = { "Mist" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Cut = 3
            }
        },
        {
            Id = "GleamingEdge",
            Name = "Gleaming Edge",
            Pool = "Mistwalker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Veil of Blades also gives critical chance equal to {Share}% of your dodge chance",
            Tags = { "Crit" },
            Unlock = {
                ClassLevel = 5
            },
            Values = {
                Share = 20
            }
        },
        {
            Id = "ThinAir",
            Name = "Thin Air",
            Pool = "Mistwalker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Once per turn, dodging an attack takes {Turns} turn off Flicker\'s cooldown",
            Tags = { "Physical" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Turns = 1
            }
        },
        {
            Id = "SecondHaunt",
            Name = "Second Haunt",
            Pool = "Mistwalker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Haunt also marks the nearest other enemy",
            Tags = { "Mist" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "PaleCertainty",
            Name = "Pale Certainty",
            Pool = "Mistwalker",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Pale Requiem always crits",
            Tags = { "Crit" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "EndlessFog",
            Name = "Endless Fog",
            Pool = "Mistwalker",
            Rarity = "Legendary",
            Hooks = true,
            Description = "The Mist doesn\'t fade while it\'s at Whiteout",
            Tags = { "Mist" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "WispBlade",
            Name = "Wisp Blade",
            Pool = "Mistwalker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Each Flicker thrust on a Haunted enemy also sets off the wisp\'s stab",
            Paired = {
                ColdHands = 1,
                ThinAir = 1
            },
            Tags = { "Physical" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "SharedShadow",
            Name = "Shared Shadow",
            Pool = "Mistwalker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Allies swapped by Shrouding dodge the first hit aimed at them each round",
            Paired = {
                PallBearer = 1,
                MistMantle = 1
            },
            Tags = { "Mist" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "ParryStance",
            Name = "Parry Stance",
            Pool = "Mistwalker",
            Rarity = "Common",
            Ranks = 3,
            Description = "While in Riposte\'s stance, +{Block}% block chance",
            Tags = { "Block" },
            Unlock = {
                Start = true
            },
            Values = {
                Block = 3
            }
        },
        {
            Id = "ThrustAndTide",
            Name = "Thrust and Tide",
            Pool = "Mistwalker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Each Flicker thrust that lands gives {Mist} Mist",
            Tags = { "Mist" },
            Unlock = {
                Start = true
            },
            Values = {
                Mist = 2
            }
        },
        {
            Id = "FogBank",
            Name = "Fog Bank",
            Pool = "Mistwalker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Start each fight with {Mist} Mist",
            Tags = { "Mist" },
            Unlock = {
                Start = true
            },
            Values = {
                Mist = 10
            }
        },
        {
            Id = "CloakOfFog",
            Name = "Cloak of Fog",
            Pool = "Mistwalker",
            Rarity = "Common",
            Ranks = 3,
            Description = "Allies swapped by Shrouding take {Cut}% less damage while swapped",
            Tags = { "Mist", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 3
            }
        },
        {
            Id = "GraveChill",
            Name = "Grave Chill",
            Pool = "Mistwalker",
            Rarity = "Common",
            Ranks = 3,
            Description = "Haunted enemies deal {Cut}% less damage",
            Tags = { "Mist" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 2
            }
        },
        {
            Id = "FalseOpening",
            Name = "False Opening",
            Pool = "Mistwalker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Lunge always crits an enemy that attacked you since your last turn",
            Tags = { "Crit" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "BladedMist",
            Name = "Bladed Mist",
            Pool = "Mistwalker",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Pale Requiem leaves {Share}% of the Mist it spent",
            Tags = { "Mist" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Share = 25
            }
        },
        {
            Id = "EchoingThrust",
            Name = "Echoing Thrust",
            Pool = "Mistwalker",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "If all three Flicker thrusts land, the last one strikes again for {Share}%",
            Tags = { "Physical" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "PaleWatch",
            Name = "Pale Watch",
            Pool = "Mistwalker",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "At Whiteout, the healthiest enemy is Haunted at the start of your turn",
            Tags = { "Mist" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "WaltzOfBlades",
            Name = "Waltz of Blades",
            Pool = "Mistwalker",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Each dodge gives your next Flicker 1 more thrust, up to {Max}",
            Tags = { "Dodge", "Physical" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Max = 3
            }
        },
        {
            Id = "Outmatched",
            Name = "Outmatched",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            IconOf = "BountyHunter",
            Description = "+{Bonus}% damage for each level a target is above your run level, up to 3 levels",
            Tags = { "Physical", "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 2,
                Cap = 3
            }
        },
        {
            Id = "Stonehide",
            Name = "Stonehide",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            IconOf = "ThickenedSkin",
            Description = "Take {Cut}% less damage for each level an attacker is above your run level, up to 3 levels",
            Tags = { "Health" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 2,
                Cap = 3
            }
        },
        {
            Id = "Sapblood",
            Name = "Sapblood",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            IconOf = "PatchedUp",
            Description = "Kills heal you for {Heal}% of max health",
            Tags = { "Heal", "Execute" },
            Unlock = {
                Start = true
            },
            Values = {
                Heal = 2
            }
        },
        {
            Id = "Oilskin",
            Name = "Oilskin",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            IconOf = "Shrug",
            Description = "Soaked, Mired and Blighted on you last 1 turn less, and each one that lands wards you for {Ward}% of max health",
            Tags = { "Status", "Ward" },
            Unlock = {
                Start = true
            },
            Values = {
                Ward = 3
            }
        },
        {
            Id = "ProspectorsPick",
            Name = "Prospector\'s Pick",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            IconOf = "WhetstoneOil",
            Description = "+{Bonus}% damage to enemies that are Warded, Shelled or Guarding",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 10
            }
        },
        {
            Id = "Riptide",
            Name = "Riptide",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            Hooks = true,
            IconOf = "Opportunist",
            Description = "Your hits Soak the target for 1 turn, and you deal +{Bonus}% to Soaked enemies",
            Tags = { "Status" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 15
            }
        },
        {
            Id = "RootSnare",
            Name = "Root Snare",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            Hooks = true,
            IconOf = "HockBite",
            Description = "The first enemy to hit you each fight is Rooted and Weakened for 1 turn",
            Tags = { "Root", "Guard" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "Moored",
            Name = "Moored",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            Hooks = true,
            IconOf = "Stubborn",
            Description = "You can\'t be Mired, Dazed or Rooted",
            Tags = { "Guard", "Status" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "TwinTides",
            Name = "Twin Tides",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            MinClass = 5,
            Hooks = true,
            IconOf = "EmberHeart",
            Description = "In the Glow you deal +{Bonus}% damage. In the Gloom you take {Cut}% less damage",
            Tags = { "Tide" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 10,
                Cut = 10
            }
        },
        {
            Id = "Blightcaller",
            Name = "Blightcaller",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            MinClass = 10,
            Hooks = true,
            IconOf = "VipersKiss",
            Description = "Your hits Blight the target for 2 turns, and you deal +{Bonus}% to Blighted enemies",
            Tags = { "Status" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Blightroot Tendril" }
            },
            Values = {
                Bonus = 10
            }
        },
        {
            Id = "Undercurrent",
            Name = "Undercurrent",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 5,
            Hooks = true,
            IconOf = "OpenWound",
            Description = "Harmful effects you put on enemies last 1 turn longer",
            Tags = { "Status" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "HeldFast",
            Name = "Held Fast",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 10,
            Hooks = true,
            IconOf = "DuelingStep",
            Description = "+{Crit}% crit chance against Rooted, Mired or Frozen enemies",
            Tags = { "Crit", "Root" },
            Unlock = {
                Start = true
            },
            Values = {
                Crit = 20
            }
        },
        {
            Id = "DrownedBell",
            Name = "Drowned Bell",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 10,
            Hooks = true,
            IconOf = "Quake",
            Description = "Every {Every}th hit you land on the same enemy tolls: +{Bonus}% damage, and it\'s Dazed",
            Tags = { "Daze" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Stillwater Wraith" }
            },
            Values = {
                Bonus = 20,
                Every = 4
            }
        },
        {
            Id = "Rootpulse",
            Name = "Rootpulse",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            IconOf = "ArcaneThirst",
            Description = "Every fourth turn in a fight, your skills cost no mana and deal +{Bonus}%",
            Tags = { "Mana", "Physical", "Magic" },
            Unlock = {
                Wilds = "Rootpulse"
            },
            Values = {
                Bonus = 15,
                Every = 4
            }
        },
        {
            Id = "Taproot",
            Name = "Taproot",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Legendary",
            Hooks = true,
            IconOf = "Relentless",
            Description = "+{Per}% damage and max health for every Hollow road you walk after taking this, up to +{Cap}%",
            Tags = { "Health" },
            Unlock = {
                Wilds = "Taproot"
            },
            Values = {
                Per = 2,
                Cap = 20
            }
        },
        {
            Id = "DelversLamp",
            Name = "Delver\'s Lamp",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            IconOf = "OpeningBlow",
            Description = "+{Bonus}% damage to enemies that act after you this round",
            Tags = { "Opener" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 4
            }
        },
        {
            Id = "CaveEcho",
            Name = "Cave Echo",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            IconOf = "Encore",
            Description = "Your basic attack has a {Chance}% chance to strike again for half damage",
            Tags = { "Physical", "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 10
            }
        },
        {
            Id = "Rockfall",
            Name = "Rockfall",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Bonus}% damage to Dazed or Rooted enemies",
            Tags = { "Daze", "Root" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 6
            }
        },
        {
            Id = "Stillwater",
            Name = "Stillwater",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Once a turn, dodging or blocking an attack restores {Mana} mana",
            Tags = { "Dodge", "Block", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 3
            }
        },
        {
            Id = "Mudlark",
            Name = "Mudlark",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            IconOf = "Oilskin",
            Description = "+{Bonus}% damage to Soaked, Mired or Blighted enemies",
            Tags = { "Status" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 5
            }
        },
        {
            Id = "SapwellDraught",
            Name = "Sapwell Draught",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            MinClass = 5,
            IconOf = "SecondHelping",
            Description = "Healing potions also ward you for {Ward}% of what they heal",
            Tags = { "Heal", "Ward" },
            Unlock = {
                Start = true
            },
            Values = {
                Ward = 50
            }
        },
        {
            Id = "HoodedLantern",
            Name = "Hooded Lantern",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            MinClass = 5,
            Hooks = true,
            IconOf = "LastLight",
            Description = "Each fight, the enemy with the most health starts Vulnerable for {Vuln} turn and Rooted for {Turns} turns",
            Tags = { "Vulnerable", "Root" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Lurecrawler" }
            },
            Values = {
                Vuln = 1,
                Turns = 2
            }
        },
        {
            Id = "SpelunkersHaul",
            Name = "Spelunker\'s Haul",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            IconOf = "Scavenger",
            Description = "Elites and bosses drop {Bonus}% more gold and materials",
            Tags = { "Gold" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 50
            }
        },
        {
            Id = "BoneMask",
            Name = "Bone Mask",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            MinClass = 10,
            Hooks = true,
            IconOf = "Shrug",
            Description = "+{Dodge}% dodge chance each fight, until the first time you dodge",
            Tags = { "Dodge" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Thornseer" }
            },
            Values = {
                Dodge = 20
            }
        },
        {
            Id = "SlipBeneath",
            Name = "Slip Beneath",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Rare",
            MinClass = 10,
            Hooks = true,
            IconOf = "FleetFoot",
            Description = "Once a fight, dropping under {Below}% health makes you Evasive for {Turns} turns and heals you for {Heal}% of max health",
            Tags = { "LowHealth", "Dodge" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Murkwyrm" }
            },
            Values = {
                Below = 35,
                Turns = 2,
                Heal = 10
            }
        },
        {
            Id = "Wildgrowth",
            Name = "Wildgrowth",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 20,
            IconOf = "Forager",
            Description = "At every other camp from the Hollow on, a random boon you hold that has ranks gains one",
            Tags = { "Health" },
            Unlock = {
                Tier = 1,
                Bestiary = { "Undercoil" }
            }
        },
        {
            Id = "RingingEdge",
            Name = "Ringing Edge",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 20,
            IconOf = "KillingEdge",
            Description = "Cave Echo\'s strikes deal full damage and can crit",
            Paired = {
                WickedEdge = 1,
                CaveEcho = 1
            },
            Tags = { "Crit" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "GraveTide",
            Name = "Grave Tide",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 15,
            Hooks = true,
            IconOf = "CleavingArc",
            Description = "Your first attack each fight also hits the enemy beside the target for {Share}% damage",
            Paired = {
                OpeningBlow = 1,
                DelversLamp = 1
            },
            Tags = { "Opener" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "SaplingWard",
            Name = "Sapling Ward",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 15,
            Hooks = true,
            IconOf = "IronBastion",
            Description = "Kills also ward you for {Ward}% of max health",
            Paired = {
                PatchedUp = 1,
                Sapblood = 1
            },
            Tags = { "Heal", "Ward" },
            Unlock = {
                Start = true
            },
            Values = {
                Ward = 4
            }
        },
        {
            Id = "BoneBell",
            Name = "Bone Bell",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 15,
            Hooks = true,
            IconOf = "Counterweight",
            Description = "When you dodge or block an attack, the attacker is Weakened and Dazed for 1 turn",
            Paired = {
                IronGrip = 1,
                BoneMask = 1
            },
            Tags = { "Block", "Daze" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "Gloomwalker",
            Name = "Gloomwalker",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Legendary",
            MinClass = 15,
            Hooks = true,
            IconOf = "DuelingStep",
            Description = "In the Gloom you start each fight in Stealth, and your first attack crits for +{Bonus}%. In the Glow your first attack crits",
            Tags = { "Stealth", "Crit", "Tide" },
            Unlock = {
                Wilds = "Gloomwalker"
            },
            Values = {
                Bonus = 25
            }
        },
        {
            Id = "RootlightCrown",
            Name = "Rootlight Crown",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Legendary",
            MinClass = 20,
            IconOf = "HeavyCrown",
            Description = "+{Per}% damage and max health for every Relic you hold, up to +{Cap}%",
            Tags = { "Health" },
            Unlock = {
                Tier = 3,
                Bestiary = { "Undercoil" }
            },
            Values = {
                Per = 4,
                Cap = 20
            }
        },
        {
            Id = "DrownedOath",
            Name = "Drowned Oath",
            Pool = "Bargain",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Bargain = true,
            Hooks = true,
            IconOf = "TwinFates",
            Description = "+{CritChance}% crit chance and +{CritDamage}% crit damage",
            Cost = "You\'re always Soaked (dodge halved) and take {Taken}% more damage while Soaked",
            Tags = { "Crit" },
            Unlock = {
                Tier = 1,
                Bestiary = { "Undercoil" }
            },
            Stats = {
                CritChance = 10,
                CritDamage = 30
            },
            Values = {
                Taken = 10
            }
        },
        {
            Id = "RotGraft",
            Name = "Rot Graft",
            Pool = "Bargain",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Bargain = true,
            Hooks = true,
            IconOf = "Undying",
            HealthPercent = 25,
            Description = "+{HealthPercent}% max health",
            Cost = "You\'re always Blighted (healing on you halved)",
            Tags = { "Health" },
            Unlock = {
                Tier = 1,
                Bestiary = { "Undercoil" }
            }
        },
        {
            Id = "DeepDebt",
            Name = "Deep Debt",
            Pool = "Bargain",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Bargain = true,
            Hooks = true,
            IconOf = "GamblersCoin",
            OnPickDraft = "Debt",
            Description = "Take a free Relic draft right now",
            Cost = "{Cut}% less damage for your next {Fights} fights",
            Tags = {},
            Unlock = {
                Tier = 1,
                Bestiary = { "Undercoil" }
            },
            Values = {
                Cut = 20,
                Fights = 3
            }
        },
        {
            Id = "LanternOfVael",
            Name = "Lantern of Vael",
            Pool = "Bargain",
            Zone = "HollowBelow",
            Rarity = "Legendary",
            Bargain = true,
            Hooks = true,
            IconOf = "PactOfAsh",
            Description = "Your skills cost no mana",
            Cost = "Each skill costs 1% of your max health for every {Per} mana it would have cost",
            NotFor = { "Berserker" },
            Tags = { "Mana" },
            Unlock = {
                Wilds = "LanternOfVael"
            },
            Values = {
                Per = 3
            }
        },
        {
            Id = "RootAndRuin",
            Name = "Root and Ruin",
            Pool = "Warrior",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            IconOf = "CleavingArc",
            Description = "Retribution\'s hits also strike every other enemy for {Share}% damage",
            Tags = { "Physical" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Share = 40
            }
        },
        {
            Id = "PressTheAdvantage",
            Name = "Press the Advantage",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Crit}% crit chance against Vulnerable enemies",
            Tags = { "Crit", "Vulnerable" },
            Unlock = {
                Start = true
            },
            Values = {
                Crit = 4
            }
        },
        {
            Id = "CleaversReach",
            Name = "Cleaver\'s Reach",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Each Whirlwind spin has a {Chance}% chance to make its target Vulnerable for 1 turn",
            Tags = { "Vulnerable" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "PaidInKind",
            Name = "Paid in Kind",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Description = "Retribution also adds {Share}% of the damage you dealt since your last turn",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 10
            }
        },
        {
            Id = "BattleRhythm",
            Name = "Battle Rhythm",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Each Whirlwind spin restores {Mana} mana",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 1
            }
        },
        {
            Id = "WarCry",
            Name = "War Cry",
            Pool = "Warrior",
            Rarity = "Common",
            Ranks = 3,
            Description = "While you\'re Taunting, your allies deal +{Bonus}% damage",
            Tags = { "Taunt", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 3
            }
        },
        {
            Id = "Bash",
            Name = "Bash",
            Pool = "Warrior",
            Rarity = "Rare",
            Hooks = true,
            Description = "Charged Strike on an already Vulnerable enemy Dazes it for 1 turn",
            Tags = { "Vulnerable", "Status" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "IronTide",
            Name = "Iron Tide",
            Pool = "Warrior",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Damage you block or take keeps building toward Retribution across turns until you use it, and Retribution\'s bonus can reach {Cap}% of your max health",
            Tags = { "Block" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Cap = 50
            }
        },
        {
            Id = "Cyclone",
            Name = "Cyclone",
            Pool = "Warrior",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Whirlwind\'s spins hit every enemy, not just the ones beside your target",
            Tags = { "Physical" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "Warpath",
            Name = "Warpath",
            Pool = "Warrior",
            Rarity = "Legendary",
            Hooks = true,
            Description = "A kill makes your next Charged Strike this fight free, and it hits every enemy",
            Tags = { "Physical", "Mana" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "Grudgebearer",
            Name = "Grudgebearer",
            Pool = "Warrior",
            Rarity = "Legendary",
            Description = "Retribution also adds {Share}% of the damage your allies took since your last turn",
            Tags = { "Ally" },
            Unlock = {
                ClassLevel = 20
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "SunlessStep",
            Name = "Sunless Step",
            Pool = "Rogue",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            IconOf = "SecondShadow",
            Description = "Stealth costs {Cut} less mana, and your first hit out of Stealth adds {Stacks} Bleed stacks",
            Tags = { "Stealth", "Bleed" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Cut = 5,
                Stacks = 2
            }
        },
        {
            Id = "SecondWave",
            Name = "Second Wave",
            Pool = "Brawler",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            IconOf = "HeavyHand",
            Description = "Haymaker spending {Need}+ Momentum hits the enemies beside the target for {Share}% and gives back {Keep} Momentum",
            Tags = { "Momentum" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Need = 5,
                Share = 25,
                Keep = 2
            }
        },
        {
            Id = "CounterRhythm",
            Name = "Counter Rhythm",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Slip Counter\'s counter builds {Stacks} more Momentum",
            Tags = { "Momentum" },
            Unlock = {
                Start = true
            },
            Values = {
                Stacks = 1
            }
        },
        {
            Id = "LightOnYourFeet",
            Name = "Light on Your Feet",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "When you dodge, {Chance}% chance to build 1 Momentum",
            Tags = { "Dodge", "Momentum" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 20
            }
        },
        {
            Id = "BodyShots",
            Name = "Body Shots",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Jab makes the target deal {Cut}% less damage until it has taken its next turn",
            Tags = { "Status" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 2
            }
        },
        {
            Id = "KeepSwinging",
            Name = "Keep Swinging",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Uppercut restores {Mana} mana",
            Tags = { "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 3
            }
        },
        {
            Id = "CrowdPleaser",
            Name = "Crowd Pleaser",
            Pool = "Brawler",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Spending 5 or more Momentum gives your allies +{Bonus}% damage for 1 turn",
            Tags = { "Momentum", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 3
            }
        },
        {
            Id = "TightGuard",
            Name = "Tight Guard",
            Pool = "Brawler",
            Rarity = "Rare",
            Hooks = true,
            Description = "Once Slip Counter\'s stance is used up, the next attack on you before your turn is cut too",
            Tags = { "Guard" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "OverTheLimit",
            Name = "Over the Limit",
            Pool = "Brawler",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "While Limitless, Jab and Uppercut cost no mana and build double Momentum",
            Tags = { "Momentum", "Mana" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "Ringside",
            Name = "Ringside",
            Pool = "Brawler",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "When an ally Dazes or Roots an enemy, you build {Stacks} Momentum (once a turn)",
            Tags = { "Momentum", "Ally" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Stacks = 2
            }
        },
        {
            Id = "Champion",
            Name = "Champion",
            Pool = "Brawler",
            Rarity = "Legendary",
            Description = "Your Momentum cap is {Cap} higher",
            Tags = { "Momentum" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Cap = 3
            }
        },
        {
            Id = "Prizefighter",
            Name = "Prizefighter",
            Pool = "Brawler",
            Rarity = "Legendary",
            Description = "Haymaker spends only half your Momentum (rounded down) but hits as if it spent all of it",
            Tags = { "Momentum", "Physical" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "BlackIce",
            Name = "Black Ice",
            Pool = "Wizard",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            IconOf = "Shatterguard",
            Description = "Frost Lance adds an extra Chill stack to Soaked enemies, and enemies you Chill are also Soaked",
            Tags = { "Chill", "Status" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "ColdSnap",
            Name = "Cold Snap",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Description = "When an enemy you Chilled becomes Frozen, restore {Mana} mana",
            Tags = { "Chill", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 4
            }
        },
        {
            Id = "DeepCurrent",
            Name = "Deep Current",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Description = "While Overflowing, Overcharging costs {Cut}% less mana",
            Tags = { "Mana", "Charge" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 10
            }
        },
        {
            Id = "NumbingCold",
            Name = "Numbing Cold",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Description = "Enemies Chilled by you deal {Cut}% less damage",
            Tags = { "Chill" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 2
            }
        },
        {
            Id = "StaticWard",
            Name = "Static Ward",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Description = "When an enemy breaks one of your wards, {Chance}% chance to Chill it",
            Tags = { "Ward", "Chill" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 20
            }
        },
        {
            Id = "StoredPower",
            Name = "Stored Power",
            Pool = "Wizard",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Per}% magic damage for each Arcane Charge you hold",
            Tags = { "Magic", "Charge" },
            Unlock = {
                Start = true
            },
            Values = {
                Per = 1
            }
        },
        {
            Id = "Brittle",
            Name = "Brittle",
            Pool = "Wizard",
            Rarity = "Rare",
            Hooks = true,
            Description = "Shattering a Frozen enemy splashes {Share}% of the hit onto the enemies beside it",
            Tags = { "Chill" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "SharedCurrent",
            Name = "Shared Current",
            Pool = "Wizard",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "Arcane Barrier also restores {Mana} mana to each ally it wards",
            Tags = { "Ward", "Mana", "Ally" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Mana = 10
            }
        },
        {
            Id = "SpreadingRime",
            Name = "Spreading Rime",
            Pool = "Wizard",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "At the start of a Frozen enemy\'s turn, the enemies beside it are Chilled",
            Tags = { "Chill" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "Archmage",
            Name = "Archmage",
            Pool = "Wizard",
            Rarity = "Legendary",
            Hooks = true,
            Description = "Every {Every}th spell you cast is Overcharged for free",
            Tags = { "Charge", "Mana" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Every = 4
            }
        },
        {
            Id = "IceAge",
            Name = "Ice Age",
            Pool = "Wizard",
            Rarity = "Legendary",
            Description = "Blizzard doesn\'t break your Freezes, and enemies you Froze take double damage from Blizzard",
            Tags = { "Chill" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "Glowshot",
            Name = "Glowshot",
            Pool = "Ranger",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            IconOf = "HuntersCall",
            Description = "Marked enemies can\'t dodge. Aimed Shot spending {Need}+ Marks also hits the enemy beside for {Share}%",
            Tags = { "Mark" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Need = 3,
                Share = 60
            }
        },
        {
            Id = "QuiverRefill",
            Name = "Quiver Refill",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Each Mark you spend restores {Mana} mana",
            Tags = { "Mark", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 1
            }
        },
        {
            Id = "Lure",
            Name = "Lure",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Description = "Bear Trap has a {Chance}% chance to push the target\'s turn back 1 more place",
            Tags = { "Root" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 10
            }
        },
        {
            Id = "WindReader",
            Name = "Wind Reader",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Description = "Arrow Rain\'s Mark chance is {Chance}% higher",
            Tags = { "Mark" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 10
            }
        },
        {
            Id = "HuntingParty",
            Name = "Hunting Party",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Description = "When an ally hits a Marked enemy, {Chance}% chance to add a Mark",
            Tags = { "Mark", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 15
            }
        },
        {
            Id = "Pin",
            Name = "Pin",
            Pool = "Ranger",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Aimed Shot on the enemy you shot last turn gives back {Marks} of the Marks it spent",
            Tags = { "Mark" },
            Unlock = {
                Start = true
            },
            Values = {
                Marks = 1
            }
        },
        {
            Id = "PassThrough",
            Name = "Pass Through",
            Pool = "Ranger",
            Rarity = "Rare",
            Hooks = true,
            Description = "Damage past a kill from Aimed Shot or Marked for Death carries to the nearest enemy",
            Tags = { "Mark", "Execute" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "Caltrops",
            Name = "Caltrops",
            Pool = "Ranger",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "Once a round, an enemy that attacks you while you\'re Evasive is Rooted for 1 turn",
            Tags = { "Dodge", "Root" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "SnareField",
            Name = "Snare Field",
            Pool = "Ranger",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Bear Trap also sets a trap under every other enemy, which snaps for {Share}%",
            Tags = { "Root" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "QuarrysEnd",
            Name = "Quarry\'s End",
            Pool = "Ranger",
            Rarity = "Legendary",
            Description = "Marked for Death costs {Cut} less mana for each Mark on the target",
            Tags = { "Mark", "Mana" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Cut = 5
            }
        },
        {
            Id = "StormOfArrows",
            Name = "Storm of Arrows",
            Pool = "Ranger",
            Rarity = "Legendary",
            Description = "Arrow Rain\'s barrages always add a Mark, and enemies at max Marks take double damage from it",
            Tags = { "Mark", "Physical" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "PsalmOfTheDeep",
            Name = "Psalm of the Deep",
            Pool = "Priest",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            IconOf = "Choir",
            Description = "Radiance also cleanses a harmful effect from every ally and gives them +{Bonus}% damage for {Turns} turns",
            Tags = { "Holy", "Ally" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Bonus = 10,
                Turns = 2
            }
        },
        {
            Id = "SteadyFaith",
            Name = "Steady Faith",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "In Mercy, you take {Cut}% less damage",
            Tags = { "Aspect" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 3
            }
        },
        {
            Id = "WrathfulEye",
            Name = "Wrathful Eye",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "In Wrath, +{Crit}% crit chance",
            Tags = { "Aspect", "Crit" },
            Unlock = {
                Start = true
            },
            Values = {
                Crit = 3
            }
        },
        {
            Id = "Benediction",
            Name = "Benediction",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Description = "Blessed allies take {Cut}% less damage",
            Tags = { "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 2
            }
        },
        {
            Id = "GratefulHearts",
            Name = "Grateful Hearts",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Description = "Each Blessing you spend restores {Mana} mana",
            Tags = { "Mana", "Ally" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 2
            }
        },
        {
            Id = "SearingGaze",
            Name = "Searing Gaze",
            Pool = "Priest",
            Rarity = "Common",
            Ranks = 3,
            Description = "Seared enemies deal {Cut}% less damage",
            Tags = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 2
            }
        },
        {
            Id = "AbidingLight",
            Name = "Abiding Light",
            Pool = "Priest",
            Rarity = "Rare",
            Description = "Blessed lasts 1 more turn at every Blessing count",
            Tags = { "Ally" },
            Unlock = {
                ClassLevel = 5
            }
        },
        {
            Id = "Abundance",
            Name = "Abundance",
            Pool = "Priest",
            Rarity = "Rare",
            Description = "Mend on an ally at full health also gives them a Blessing",
            Tags = { "Heal", "Ally" },
            Unlock = {
                ClassLevel = 10
            }
        },
        {
            Id = "TwinAspect",
            Name = "Twin Aspect",
            Pool = "Priest",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Radiance hits Condemned enemies a second time",
            Tags = { "Holy" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "Sunwell",
            Name = "Sunwell",
            Pool = "Priest",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "While Exalted, Bless costs no mana",
            Tags = { "Mana", "Ally" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "UnboundChains",
            Name = "Unbound Chains",
            Pool = "Priest",
            Rarity = "Legendary",
            Description = "Condemn chains every enemy at once (only the target takes the hit)",
            Tags = { "Holy" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "EverlastingGlow",
            Name = "Everlasting Glow",
            Pool = "Priest",
            Rarity = "Legendary",
            Description = "Your Afterglow wards have no cap and last until they break",
            Tags = { "Ward", "Heal" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "FrenziedDepths",
            Name = "Frenzied Depths",
            Pool = "Berserker",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            IconOf = "EndlessFury",
            Description = "While Bloodraged, each kill adds 1 turn of Bloodrage",
            Tags = { "Rage", "Execute" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "RisingFury",
            Name = "Rising Fury",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Start each fight with {Rage} Rage",
            Tags = { "Rage" },
            Unlock = {
                Start = true
            },
            Values = {
                Rage = 10
            }
        },
        {
            Id = "SeeingRed",
            Name = "Seeing Red",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Crit}% crit chance while your Rage is full",
            Tags = { "Rage", "Crit" },
            Unlock = {
                Start = true
            },
            Values = {
                Crit = 5
            }
        },
        {
            Id = "RollingQuake",
            Name = "Rolling Quake",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Enemies Earthsplitter hits take {Damage} damage at the start of their next turn",
            Tags = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Damage = 2
            }
        },
        {
            Id = "Spite",
            Name = "Spite",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Description = "Each Blood Debt drain gives you {Rage} Rage",
            Tags = { "Rage" },
            Unlock = {
                Start = true
            },
            Values = {
                Rage = 2
            }
        },
        {
            Id = "BloodiedHide",
            Name = "Bloodied Hide",
            Pool = "Berserker",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "While Bloodraged, each hit you take builds {Rage} Rage",
            Tags = { "Rage", "Health" },
            Unlock = {
                Start = true
            },
            Values = {
                Rage = 1
            }
        },
        {
            Id = "ScentOfTheKill",
            Name = "Scent of the Kill",
            Pool = "Berserker",
            Rarity = "Rare",
            Hooks = true,
            Description = "Hits on enemies below half health build {Bonus}% more Rage",
            Tags = { "Rage", "Execute" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Bonus = 50
            }
        },
        {
            Id = "RedDebt",
            Name = "Red Debt",
            Pool = "Berserker",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "The Blood Debt Bloodthirst clears is dealt to its target as extra damage",
            Tags = { "Physical", "Heal" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "SecondFault",
            Name = "Second Fault",
            Pool = "Berserker",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "Earthsplitter strikes each enemy it hit again at the start of your next turn for {Share}% of the damage",
            Tags = { "Physical" },
            Unlock = {
                ClassLevel = 25
            },
            Values = {
                Share = 50
            }
        },
        {
            Id = "BoundlessRage",
            Name = "Boundless Rage",
            Pool = "Berserker",
            Rarity = "Legendary",
            Description = "Your Rage cap is {Cap} higher, and Reckless Slashes and your Rage armour keep scaling past 100",
            Tags = { "Rage" },
            Unlock = {
                ClassLevel = 15
            },
            Values = {
                Cap = 50
            }
        },
        {
            Id = "DeathFromAbove",
            Name = "Death From Above",
            Pool = "Berserker",
            Rarity = "Legendary",
            Description = "A Wrathfall that kills gives back all the Rage it spent (Carnage doesn\'t add to it)",
            Tags = { "Rage", "Execute" },
            Unlock = {
                ClassLevel = 20
            }
        },
        {
            Id = "SteadyPulse",
            Name = "Steady Pulse",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            IconOf = "SteadyHands",
            Description = "+{Bonus}% damage while you\'re above 70% health",
            Tags = { "Physical", "Magic" },
            Unlock = {
                Req = {
                    Type = "clears",
                    Count = 3
                }
            },
            Values = {
                Bonus = 3
            }
        },
        {
            Id = "GrimTally",
            Name = "Grim Tally",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            IconOf = "BountyHunter",
            Description = "+1% damage for every {Per} enemies you kill this run, up to +{Cap}%",
            Tags = { "Execute" },
            Unlock = {
                Req = {
                    Type = "slain",
                    Count = 500
                }
            },
            Values = {
                Per = 3,
                Cap = 15
            }
        },
        {
            Id = "SharedFire",
            Name = "Shared Fire",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            IconOf = "ShoulderToShoulder",
            Description = "+{Bonus}% damage and {Cut}% less damage taken for each other living hero (solo: +{Solo}% damage)",
            Tags = { "Ally" },
            Unlock = {
                Req = {
                    Type = "runs",
                    Count = 10
                }
            },
            Values = {
                Bonus = 2,
                Cut = 2,
                Solo = 8
            }
        },
        {
            Id = "Thornmail",
            Name = "Thornmail",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            IconOf = "IronGrip",
            Description = "When you block or dodge an attack, the attacker takes {Share}% of it back",
            Tags = { "Block", "Dodge" },
            Unlock = {
                Req = {
                    Type = "clear",
                    Dread = 5
                }
            },
            Values = {
                Share = 30
            }
        },
        {
            Id = "WayfarersLuck",
            Name = "Wayfarer\'s Luck",
            Pool = "Shared",
            Rarity = "Rare",
            IconOf = "GamblersCoin",
            Description = "Draft cards are {Rare}% more likely to be Rare and {Relic}% more likely to be a Relic",
            Tags = { "Gold" },
            Unlock = {
                Req = {
                    Type = "clears",
                    Count = 10
                }
            },
            Values = {
                Rare = 6,
                Relic = 2
            }
        },
        {
            Id = "WickermothersThread",
            Name = "Contagion",
            Pool = "Shared",
            Rarity = "Legendary",
            Hooks = true,
            IconOf = "Shrug",
            Description = "When an enemy dies with harmful effects you put on it, those effects spread to every other enemy",
            Tags = { "Status" },
            Unlock = {
                Tier = 3,
                Bestiary = { "The Ember-Eater" }
            }
        },
        {
            Id = "Sawtooth",
            Name = "Sawtooth",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "In a physical skill that hits more than once, every hit after the first deals +{Bonus}%",
            Tags = { "Physical" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 4
            }
        },
        {
            Id = "FirstCut",
            Name = "First Cut",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Bonus}% physical damage to enemies above {Above}% health",
            Tags = { "Physical" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 5,
                Above = { 75, 75, 75 }
            }
        },
        {
            Id = "CallusedHands",
            Name = "Callused Hands",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Your first physical hit each turn deals +{Bonus}%",
            Tags = { "Physical" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 3
            }
        },
        {
            Id = "Fracture",
            Name = "Fracture",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Each physical hit makes the enemy take +{Per}% physical damage for the rest of the fight, up to +{Cap}%",
            Tags = { "Physical", "Vulnerable" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Per = 2,
                Cap = 10
            }
        },
        {
            Id = "PiercingStrikes",
            Name = "Piercing Strikes",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Your physical hits ignore {Share}% of an enemy\'s block and wards",
            Tags = { "Physical", "Block" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 25
            }
        },
        {
            Id = "StaggeringBlow",
            Name = "Staggering Blow",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Physical crits make the target Weak for 1 turn",
            Tags = { "Physical", "Crit", "Status" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "SweepingBlow",
            Name = "Sweeping Blow",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Single-target physical hits splash {Share}% of their damage onto an enemy beside the target",
            Tags = { "Physical" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 15
            }
        },
        {
            Id = "DeepWound",
            Name = "Deep Wound",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 10,
            Hooks = true,
            Description = "A physical hit that deals {Threshold}% or more of the target\'s max health makes it Vulnerable for 1 turn",
            Tags = { "Physical", "Vulnerable" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Threshold = 15
            }
        },
        {
            Id = "Juggernaut",
            Name = "Juggernaut",
            Pool = "Shared",
            Rarity = "Legendary",
            MinClass = 15,
            Hooks = true,
            Description = "Each physical hit you land this fight gives +{Per}% physical damage, up to +{Cap}%",
            Tags = { "Physical" },
            Scaling = { "Physical" },
            Unlock = {
                Start = true
            },
            Values = {
                Per = 1,
                Cap = 20
            }
        },
        {
            Id = "ArcaneFocus",
            Name = "Arcane Focus",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "+{MagicDamage}% magic damage",
            Tags = { "Magic" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            },
            Stats = {
                MagicDamage = 4
            }
        },
        {
            Id = "Spellthread",
            Name = "Spellthread",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Magic hits restore {Mana} mana, once per skill",
            Tags = { "Magic", "Mana" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 1
            }
        },
        {
            Id = "DeepReserves",
            Name = "Deep Reserves",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Per}% magic damage for every 10 mana you hold, up to +{Cap}%",
            Tags = { "Magic", "Mana" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Per = { 1, 1, 1 },
                Cap = { 8, 12, 16 }
            }
        },
        {
            Id = "WideWeave",
            Name = "Wide Weave",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Magic skills that hit more than one enemy deal +{Bonus}%",
            Tags = { "Magic" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 6
            }
        },
        {
            Id = "FocusCrystal",
            Name = "Focus Crystal",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Skills that cost {Cost} or more mana deal +{Bonus}% magic damage",
            Tags = { "Magic", "Mana" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 12,
                Cost = 20
            }
        },
        {
            Id = "ManaLeech",
            Name = "Mana Leech",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Magic hits drain {Mana} mana from the target and give it to you",
            Tags = { "Magic", "Mana" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 2
            }
        },
        {
            Id = "Unravel",
            Name = "Unravel",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Magic hits take 1 turn off one of the target\'s buffs",
            Tags = { "Magic", "Status" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "SpellSap",
            Name = "Spell Sap",
            Pool = "Shared",
            Rarity = "Rare",
            Description = "Magic hits deal double damage to wards and shells",
            Tags = { "Magic", "Ward" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "RivenSky",
            Name = "Riven Sky",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 10,
            Hooks = true,
            Description = "Every fourth magic skill you cast also strikes a random enemy for {Share}% of its damage",
            Tags = { "Magic" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Every = 4,
                Share = 40
            }
        },
        {
            Id = "ManaMantle",
            Name = "Mana Mantle",
            Pool = "Shared",
            Rarity = "Legendary",
            MinClass = 15,
            Hooks = true,
            Description = "{Share}% of the damage you take is paid from your mana instead, and +{Bonus}% magic damage while above half mana",
            Tags = { "Magic", "Mana" },
            Scaling = { "Magic" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 30,
                Bonus = 10
            }
        },
        {
            Id = "SearingLight",
            Name = "Searing Light",
            Pool = "Shared",
            Rarity = "Common",
            Hooks = true,
            Description = "Your holy hits leave the target Seared for 1 turn",
            Tags = { "Holy", "Status" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "ZealotsBrand",
            Name = "Zealot\'s Brand",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Bonus}% holy damage to the enemy with the most health",
            Tags = { "Holy" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 6
            }
        },
        {
            Id = "DawnPrayer",
            Name = "Dawn Prayer",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Your first holy hit each fight also heals the lowest-health ally for {Share}% of its damage",
            Tags = { "Holy", "Heal" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = { 50, 75, 100 }
            }
        },
        {
            Id = "AvengingLight",
            Name = "Avenging Light",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "+{Bonus}% holy damage to an enemy that hit an ally since your last turn",
            Tags = { "Holy", "Ally" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 6
            }
        },
        {
            Id = "JudgingLight",
            Name = "Judging Light",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Holy crits make the target Vulnerable for 1 turn",
            Tags = { "Holy", "Crit", "Vulnerable" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "RadiantWard",
            Name = "Radiant Ward",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Holy hits ward you for {Share}% of the damage they deal, up to {Cap}% of your max health",
            Tags = { "Holy", "Ward" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 10,
                Cap = 15
            }
        },
        {
            Id = "CleansingFire",
            Name = "Cleansing Fire",
            Pool = "Shared",
            Rarity = "Rare",
            Hooks = true,
            Description = "Holy hits have a {Chance}% chance to cleanse a harmful effect from the ally carrying the most",
            Tags = { "Holy", "Status", "Ally" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Chance = 25
            }
        },
        {
            Id = "HaloOfEmbers",
            Name = "Halo of Embers",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 10,
            Hooks = true,
            Description = "When a holy hit kills an enemy, every other enemy takes holy damage equal to {Share}% of its max health",
            Tags = { "Holy", "Execute" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 10
            }
        },
        {
            Id = "Sunbearer",
            Name = "Sunbearer",
            Pool = "Shared",
            Rarity = "Legendary",
            MinClass = 15,
            Hooks = true,
            Description = "Every third holy skill you cast also hits every other enemy for {Share}% of its damage",
            Tags = { "Holy" },
            Scaling = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Every = 3,
                Share = 40
            }
        },
        {
            Id = "TenderMercies",
            Name = "Tender Mercies",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "+{Healing}% healing done",
            Tags = { "Heal" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            },
            Stats = {
                Healing = 6
            }
        },
        {
            Id = "SwiftMending",
            Name = "Swift Mending",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "Your heals on targets below {Below}% health are {Bonus}% stronger",
            Tags = { "Heal", "LowHealth" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 12,
                Below = { 50, 50, 50 }
            }
        },
        {
            Id = "MutualAid",
            Name = "Mutual Aid",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "When you heal an ally, you heal for {Share}% as much",
            Tags = { "Heal", "Ally" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            },
            Values = {
                Share = 10
            }
        },
        {
            Id = "BedsideManner",
            Name = "Bedside Manner",
            Pool = "Shared",
            Rarity = "Common",
            Ranks = 3,
            Description = "Healing an ally gives them +{Bonus}% damage for 1 turn",
            Tags = { "Heal", "Ally" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = { 5, 8, 11 }
            }
        },
        {
            Id = "Brimming",
            Name = "Brimming",
            Pool = "Shared",
            Rarity = "Rare",
            Description = "Healing past full health becomes a ward, up to {Cap}% of the target\'s max health",
            Tags = { "Heal", "Ward" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            },
            Values = {
                Cap = 10
            }
        },
        {
            Id = "LingeringCare",
            Name = "Lingering Care",
            Pool = "Shared",
            Rarity = "Rare",
            Description = "Your heals also heal {Heal}% of max health at the start of the target\'s next turn",
            Tags = { "Heal" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            },
            Values = {
                Heal = 3
            }
        },
        {
            Id = "PurifyingTouch",
            Name = "Purifying Touch",
            Pool = "Shared",
            Rarity = "Rare",
            Description = "Your heals remove one harmful effect from the target, once a turn",
            Tags = { "Heal", "Status" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "Triage",
            Name = "Triage",
            Pool = "Shared",
            Rarity = "Rare",
            Description = "Your first heal each fight is doubled",
            Tags = { "Heal" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            }
        },
        {
            Id = "Lifewell",
            Name = "Lifewell",
            Pool = "Shared",
            Zone = "HollowBelow",
            Rarity = "Relic",
            MinClass = 10,
            Description = "Every fourth heal you cast also heals every other ally for {Share}% as much",
            Tags = { "Heal", "Ally" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            },
            Values = {
                Every = 4,
                Share = 30
            }
        },
        {
            Id = "FontOfLife",
            Name = "Font of Life",
            Pool = "Shared",
            Rarity = "Legendary",
            MinClass = 15,
            Description = "Healing you do is {Bonus}% stronger, and every heal wards the target for {Ward}% of its max health",
            Tags = { "Heal", "Ward" },
            Scaling = { "Healing" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 25,
                Ward = 5
            }
        },
        {
            Id = "ConsecratedSteel",
            Name = "Consecrated Steel",
            Pool = "Paladin",
            Rarity = "Rare",
            Hooks = true,
            Description = "Your physical hits also get {Share}% of your holy damage bonus",
            Tags = { "Physical", "Holy" },
            Unlock = {
                ClassLevel = 10
            },
            Values = {
                Share = 25
            }
        },
        {
            Id = "ZealousStrikes",
            Name = "Zealous Strikes",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "In Zeal, your first hit each turn gets +{Crit}% crit chance",
            Tags = { "Stance", "Crit" },
            Unlock = {
                Start = true
            },
            Values = {
                Crit = 5
            }
        },
        {
            Id = "AegisRecovery",
            Name = "Aegis Recovery",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "In Aegis, being hit restores {Mana} mana (once a turn)",
            Tags = { "Stance", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 2
            }
        },
        {
            Id = "SmotheringFlame",
            Name = "Smothering Flame",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Description = "Enemies burning with your Holy Flame deal {Cut}% less damage",
            Tags = { "Holy" },
            Unlock = {
                Start = true
            },
            Values = {
                Cut = 2
            }
        },
        {
            Id = "MartyrsResolve",
            Name = "Martyr\'s Resolve",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Description = "When an ally under your Oath is hit, restore {Mana} mana",
            Tags = { "Ally", "Mana" },
            Unlock = {
                Start = true
            },
            Values = {
                Mana = 1
            }
        },
        {
            Id = "TurningBlade",
            Name = "Turning Blade",
            Pool = "Paladin",
            Rarity = "Common",
            Ranks = 3,
            Hooks = true,
            Description = "Turning to Zeal gives you +{Bonus}% damage until your next turn",
            Tags = { "Stance" },
            Unlock = {
                Start = true
            },
            Values = {
                Bonus = 3
            }
        },
        {
            Id = "SanctifiedGround",
            Name = "Sanctified Ground",
            Pool = "Paladin",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Hooks = true,
            Description = "Consecrate lasts 2 more turns",
            Tags = { "Holy" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "SharedVow",
            Name = "Shared Vow",
            Pool = "Paladin",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "Oath of Arms on two allies lasts as long as on one",
            Tags = { "Ally" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "BurningVerdict",
            Name = "Burning Verdict",
            Pool = "Paladin",
            Zone = "HollowBelow",
            Rarity = "Relic",
            Description = "When your Holy Flame wears off an enemy, it bursts for one more tick of holy damage on the enemies beside it",
            Tags = { "Holy" },
            Unlock = {
                ClassLevel = 25
            }
        },
        {
            Id = "Paragon",
            Name = "Paragon",
            Pool = "Paladin",
            Rarity = "Legendary",
            Description = "Switching into Zeal with the stance gem doesn\'t start its rest",
            Tags = { "Stance" },
            Unlock = {
                ClassLevel = 15
            }
        },
        {
            Id = "EternalOath",
            Name = "Eternal Oath",
            Pool = "Paladin",
            Rarity = "Legendary",
            Description = "Your Oath of Arms doesn\'t run out while you\'re alive, but only one ally besides you can hold it",
            Tags = { "Ally", "Stance" },
            Unlock = {
                ClassLevel = 20
            }
        }
    },
    Icons = {
        AbidingLight = 71470748473470,
        Abundance = 132636963686438,
        AegisRecovery = 121503515701028,
        ArcaneFocus = 92772331100279,
        Archmage = 83920921636582,
        AshenFeast = 90298067732339,
        AvengingLight = 111486273531345,
        Bash = 86388528242639,
        BattleRhythm = 91361675370100,
        BedsideManner = 113988919690068,
        Benediction = 91762258705366,
        BleedOut = 98013112577829,
        BloodiedHide = 126006693893834,
        BodyShots = 133505348736042,
        BoundlessRage = 100445340288309,
        BottomlessCylinder = 114739843412439,
        Brimming = 76667513923183,
        Brittle = 114398517551477,
        BurningBlood = 107431042437305,
        BurningVerdict = 135000218344439,
        CallusedHands = 82911863175063,
        Caltrops = 76092423066615,
        Champion = 76953117751287,
        CleansingFire = 136856609411164,
        CleaversReach = 134812910301716,
        ColdSnap = 95764112289721,
        ConsecratedSteel = 102126708500772,
        CounterRhythm = 122835112081202,
        CrowdPleaser = 73165182128922,
        Cyclone = 81113429312891,
        DawnPrayer = 88696127127265,
        DeathFromAbove = 140173275392256,
        DeepCurrent = 76447871233144,
        DeepReserves = 112544279177831,
        DeepWound = 119223052489039,
        DewCatcher = 136385785042043,
        EmberWard = 139874143004331,
        EternalOath = 131263966824229,
        EternalPyre = 109795977626883,
        EverlastingGlow = 92473157996822,
        FadeOut = 87084442092498,
        FireEater = 124881926304904,
        FirstCut = 107806068748818,
        Flashpoint = 132923153010143,
        FocusCrystal = 136877998551305,
        FontOfLife = 107096578655182,
        Fracture = 77693183543990,
        FreeHexcraft = 113280195124503,
        GatheringClouds = 75816748716012,
        GleamingEdge = 115850858447549,
        Gloomblade = 109466413640705,
        GratefulHearts = 78099060462311,
        Grudgebearer = 126602487539786,
        HaloOfEmbers = 105060774084906,
        HuntingParty = 135635581922299,
        IceAge = 118062227820296,
        Insulated = 113298838736680,
        IronTide = 80626285079748,
        JudgingLight = 88623924810874,
        Juggernaut = 127990048062621,
        KeepSwinging = 95293019544029,
        Lifewell = 129448416578417,
        LightOnYourFeet = 129655944473279,
        LingeringCare = 122651696588179,
        LivingBattery = 90326454150599,
        LongShadow = 104243770889402,
        LongStorm = 139065558453063,
        Lure = 87498288818755,
        ManaLeech = 80094001935011,
        ManaMantle = 79540756412433,
        MartyrsResolve = 110089225448746,
        MutualAid = 102358567702103,
        NumbingCold = 83722284366025,
        OverTheLimit = 119254131924752,
        PaidInKind = 114424739753697,
        Paragon = 109164677557905,
        PassThrough = 111915461642296,
        PiercingStrikes = 138151299730762,
        Pin = 100002829133382,
        PressTheAdvantage = 134171870711711,
        Prizefighter = 71158441413720,
        PurifyingTouch = 91511613027357,
        QuarrysEnd = 79613760252930,
        QuiverRefill = 102924786564492,
        RadiantWard = 135067194501629,
        RedDebt = 70898073056083,
        Ringside = 138520284215790,
        RisingFury = 80752701978432,
        RivenSky = 80376499339317,
        RollingQuake = 101477062798013,
        SanctifiedGround = 139528112326915,
        SappingWounds = 86414636107976,
        Sawtooth = 108571892744457,
        ScentOfTheKill = 139779066362840,
        SearingGaze = 99906847372173,
        SearingLight = 74771679745361,
        SecondFault = 132931477535686,
        SeeingRed = 72547309596369,
        ShadeStep = 133253234313050,
        SharedCurrent = 137472802918772,
        SharedVow = 75611279670942,
        SleightOfHand = 76209389723499,
        SmokeTrail = 79206487007276,
        Smokescreen = 130051101925774,
        SmotheringFlame = 112229132282105,
        SmoulderingWard = 79918338755566,
        SnareField = 73132980675115,
        SpellSap = 86147528381202,
        Spellthread = 115669929037571,
        Spite = 82844343388493,
        SpreadingHex = 115533756768881,
        SpreadingRime = 121412345008869,
        StaggeringBlow = 112102943278158,
        StaticField = 136900017529537,
        StaticWard = 85424487219514,
        SteadyFaith = 71728363721394,
        StoredPower = 92853989187431,
        StormLash = 130593911704231,
        StormOfArrows = 134197898110509,
        Sunbearer = 70991708982822,
        Sunwell = 132762233559289,
        SweepingBlow = 108378375514220,
        SwiftMending = 82432149986954,
        TenderMercies = 79582954983874,
        ThousandWounds = 109196551959867,
        TightGuard = 127978871638010,
        Tinder = 89834635511686,
        Triage = 116832138403470,
        TurningBlade = 80703605990712,
        TwinAspect = 106713552168372,
        UnboundChains = 133767939989688,
        Unravel = 96422134712990,
        WarCry = 109908373074691,
        Warpath = 102295076453057,
        WideWeave = 117698162404639,
        WindReader = 83676588616509,
        WrathfulEye = 72613026787518,
        ZealotsBrand = 122027626895376,
        ZealousStrikes = 103795886037681,
        BladedMist = 99408828548002,
        CloakOfFog = 98304046260362,
        ColdHands = 103937082876206,
        EchoingThrust = 121165121088210,
        EndlessFog = 138487414376030,
        FalseOpening = 115999042879662,
        FinePoint = 132609298088689,
        FogBank = 120616538986205,
        GraveChill = 123054026100437,
        MistMantle = 98173390737002,
        PaleCertainty = 100860058183369,
        PaleWatch = 73073090723726,
        PallBearer = 78591317148852,
        ParryStance = 82781877705705,
        RollingFog = 121291227486871,
        SecondHaunt = 71287547538687,
        SharedShadow = 73872338425584,
        SharpReply = 94887495483630,
        ThinAir = 135031456114572,
        ThrustAndTide = 91769367996496,
        WaltzOfBlades = 131087315758750,
        WispBlade = 105439596790243,
        BitingLinks = 130846394997154,
        SnappingLinks = 115418619075832,
        Haunting = 110870924226274,
        LastErrand = 87414193982367,
        VividEcho = 77088600858518,
        LeadenLinks = 125310080016271,
        LanternOil = 124541170542451,
        LoosenedBonds = 125882213000431,
        SpectralTithe = 85212345648580,
        LanternsWarmth = 77162981415923,
        PassingChains = 74233129669645,
        DeadWeight = 119311628124010,
        WatchfulDead = 99038299655640,
        RestlessReturn = 121676584338571,
        EchoOfTheDead = 124832544016993,
        GraveShackles = 77773699286060,
        UnquietDead = 107454816817834,
        WholeAgain = 98294071563145,
        UnfadingLinks = 115708986088636,
        IronVigil = 124244260188632,
        SwiftRising = 117342061996151,
        GraveLevy = 79876259717210,
        ChainsWithoutEnd = 103632795093293,
        TwoGraves = 135549837111105,
        Everbound = 124827024409477,
        OneMoreForTheRoad = 84058656017968,
        ChainArc = 104716620183453,
        Conductor = 134320617833750,
        EndlessVolley = 73543165425050,
        HotBarrels = 135245418768917,
        LiveRound = 138189338151130,
        Ozone = 94950008002083,
        ReturnFire = 86522414600876,
        RideTheLightning = 121123905449859,
        RollingThunder = 94799124464934,
        StaticCharge = 102560686399792,
        SteadyPistols = 100996000692688,
        StormSurge = 73188284592259,
        Thunderhammer = 80228460490085,
        BrandDeep = 71005160364588,
        BrandOfRuin = 75302241461132,
        Conflagration = 139751345834438,
        CovenFeast = 103352049011140,
        DeepHex = 124853303562993,
        EmberFeast = 97089444785638,
        HexKnuckles = 84903278910536,
        HungryHands = 131261992757240,
        LastSupper = 134556812139364,
        LeapingFlame = 102380746691622,
        SlowBurn = 117474919123932,
        StokeThePyre = 134731906465897,
        SweepingEmbers = 88392926804045,
        UndyingPyre = 101058199044593,
        MightySmite = 134655763673752,
        HallowedEdge = 111935604738281,
        FaithfulShield = 87092024782811,
        BlessedEarth = 82231834425131,
        SpreadingLight = 129325261954121,
        SwiftJudgement = 96498896510112,
        BrightEdge = 130048034551783,
        IronVow = 121600071967292,
        RighteousFury = 81129913301824,
        CrownOfZeal = 102023253885309,
        SearingWard = 71797130748210,
        Undivided = 91710971971239,
        AnsweredPrayer = 111739501785775,
        AvatarOfJudgement = 97451257810205,
        WarmedUp = 79712780904483,
        Grit = 106916111523021,
        Payback = 93883806534087,
        CatchBreath = 78206595374159,
        Braced = 129213305766487,
        Rockfall = 88331292382146,
        Stillwater = 72921948876962,
        WhetstoneOil = 95230076867629,
        KindledFocus = 92661801963475,
        ThickenedSkin = 140619108290669,
        DeepWell = 73507682357416,
        TrueStrike = 124758198238684,
        WickedEdge = 112971361119921,
        FleetFoot = 108786092791458,
        IronGrip = 117495103288422,
        QuickDraw = 120869595575126,
        OpeningBlow = 118193842415688,
        PatchedUp = 108735771544519,
        SteadyHands = 70989331443104,
        Stubborn = 127021946653927,
        Forager = 71418347143525,
        MercyStroke = 88278338522876,
        Opportunist = 84768207328362,
        DrainTouch = 84270363356892,
        Counterweight = 118037399650671,
        ArcaneThirst = 98607897166583,
        SecondHelping = 138216110488543,
        BountyHunter = 129582643081914,
        Scavenger = 111311117443223,
        ShoulderToShoulder = 105713051903829,
        EmberHeart = 71571038586806,
        Shrug = 81807032167784,
        DuelingStep = 135012585802175,
        Encore = 113706522487138,
        Relentless = 75354808063137,
        Spared = 117978170088356,
        TwinFates = 88929501999062,
        KillingEdge = 97364311328591,
        IronBastion = 116646315419330,
        Undying = 136341579564196,
        HeavyPurse = 75842096177226,
        BrittleFury = 90355488415196,
        HungrySteel = 95232640038011,
        Spendthrift = 115773804709945,
        GamblersCoin = 119613098348705,
        CursedHoard = 112889611960432,
        RecklessPace = 131191264055961,
        HeavyCrown = 77362246318783,
        LastLight = 124168121597089,
        PactOfAsh = 110945927834670,
        BlackCandle = 81965204571074,
        Overreach = 126627086428591,
        HeavyHand = 97399843228206,
        HonedStrike = 120262673840495,
        ShieldDrill = 94338232851429,
        LongBreath = 94785332498004,
        CleavingArc = 70924390487733,
        Shatterguard = 118943568851292,
        StandFirm = 82635451970410,
        Retaliate = 88453813514439,
        RallyingRoar = 133457424214045,
        HardLesson = 72898421665710,
        Warlord = 103875733273268,
        Bastion = 84836910643896,
        Breaker = 125169361830222,
        WhirlingEdge = 122446040822543,
        RazorKiss = 85889305845682,
        QuickHands = 73265623621240,
        LingeringShade = 120148376825846,
        Cutpurse = 136555589586788,
        Poised = 109957875226507,
        OpenWound = 135671577273776,
        FannedOut = 75710828986097,
        Ghostblade = 98024222438304,
        VipersKiss = 130435095394171,
        SecondShadow = 130918717851549,
        FinalCut = 94390762568066,
        Phantom = 84911179825496,
        CrimsonFan = 97110553574779,
        PickpocketsPrize = 85291942152286,
        LoadedGlove = 104342390324868,
        DoubleJab = 83425921077468,
        CornerMan = 138643482935246,
        GroundShaker = 76624647158146,
        BobAndWeave = 106767574104100,
        DirtyBoxing = 99737499722071,
        Shockwave = 92722548801965,
        Showboat = 118107902719674,
        Clinch = 89363004478449,
        ComboBreaker = 107580300214432,
        TitleFight = 106698481356118,
        Earthshaker = 133423905339609,
        Knockout = 82329519984345,
        Flurry = 108621522342765,
        BitterCold = 102756877883804,
        SiphonMastery = 92222076880303,
        FocusedBolt = 71516151231740,
        BarrierWeave = 97401021959617,
        GlacialArmor = 105066954405431,
        GlacialSpike = 74824471923835,
        ArcaneSurplus = 124559780298878,
        Shatterpoint = 94770358263347,
        Whiteout = 97067268133062,
        EmpoweringWard = 114274970598297,
        Starfall = 139000321014190,
        AbsoluteZero = 92793978881870,
        DeepWinter = 110669499345302,
        ArcaneTorrent = 107852304053470,
        SwiftArrows = 123859459322101,
        PatientDraw = 86295545953035,
        Tumble = 72410145267696,
        SpringSteel = 73994557793902,
        EagleEye = 132757495358196,
        HuntersCall = 136123489125527,
        SplitShot = 135532226642563,
        Cloudburst = 120164700288251,
        PartingShot = 72818341187717,
        Tripline = 111638659262554,
        KillOrder = 101656980234990,
        Apex = 83665059844001,
        Volley = 130709052362644,
        PinnedDown = 109840478716136,
        GentleHands = 135370860761066,
        HarshLight = 115427795628978,
        FerventBlessing = 134877714480584,
        HeavyChains = 85878545997081,
        BrighterGlow = 96876507589865,
        TurningTide = 80262230696142,
        SharedLight = 86435655480331,
        Purge = 99117291763763,
        HallowedGround = 120653072731333,
        Choir = 120246251706289,
        TwofoldLight = 104626227328959,
        EvenScales = 122813973532654,
        IronFaith = 115665186615537,
        HeavySwing = 133853652505393,
        Kindling = 134731906465897,
        SeethingBlade = 81281875877566,
        Hardened = 88413370618156,
        RedMist = 133506615525398,
        Quake = 107899730486720,
        Savor = 102292234593598,
        FuryUnbound = 79571304763535,
        Worldbreaker = 76860782922458,
        EndlessFury = 135619175275259,
        Gorge = 105337147036573,
        ScarTissue = 120198344998562,
        Bloodstorm = 83874298354750,
        Glutton = 113104187916319,
        KeenFangs = 75346743357831,
        ShaggyCoat = 74420710050416,
        GoodDog = 77620718032861,
        HuntingHorn = 73565681863665,
        LeadTheHunt = 75368146515880,
        Bristle = 113038326349952,
        HockBite = 115452926110199,
        ScentTrail = 82841483842621,
        SpiritPack = 106384572421262,
        OneBreath = 114241868029958,
        Outmatched = 73289906378253,
        Stonehide = 120131823781575,
        Sapblood = 114997923401539,
        Oilskin = 77972964254219,
        ProspectorsPick = 130023117999109,
        Riptide = 103068666212148,
        RootSnare = 102592977149433,
        Moored = 90139229997098,
        TwinTides = 95357127081469,
        Blightcaller = 132242038744152,
        Undercurrent = 78829826004218,
        HeldFast = 113937483487515,
        DrownedBell = 86042779871545,
        Rootpulse = 100923404687552,
        Taproot = 136856472171038,
        DelversLamp = 89500141733995,
        CaveEcho = 88240928882730,
        SapwellDraught = 80553842844905,
        HoodedLantern = 124853303562993,
        SpelunkersHaul = 73811814508008,
        BoneMask = 77064998572800,
        SlipBeneath = 107892081144494,
        Wildgrowth = 125253529934084,
        RingingEdge = 93493680747261,
        GraveTide = 114765160856821,
        SaplingWard = 84660393640165,
        BoneBell = 136771663588477,
        Gloomwalker = 132703233016654,
        RootlightCrown = 132393586649517,
        DrownedOath = 76122112661966,
        RotGraft = 129167793973157,
        DeepDebt = 111956857270711,
        LanternOfVael = 78947155104254,
        RootAndRuin = 116577446776418,
        SunlessStep = 126520496103159,
        SecondWave = 88109699816954,
        BlackIce = 73025541352181,
        Glowshot = 105142003815513,
        PsalmOfTheDeep = 94202105443472,
        FrenziedDepths = 134545329032900,
        HollowHound = 129131474870287,
        SteadyPulse = 88924256755833,
        GrimTally = 113803911569894,
        SharedFire = 76617223321918,
        Thornmail = 88502191412269,
        WayfarersLuck = 123927361075563,
        WickermothersThread = 90700712189923
    },
    ById = {}
};

for i, v in u1.List do
    v.Order = i;
    local v2 = u1.Icons[v.Id] or v.IconOf and u1.Icons[v.IconOf];
    v.Icon = v2 and "rbxassetid://" .. v2 or "";
    v.Ranks = v.Ranks or 1;
    local v3;

    if v.Hooks then
        v3 = "Boon" .. v.Id or nil;
    else
        v3 = nil;
    end;

    v.Passive = v3;
    u1.ById[v.Id] = v;
end;

function u1.Get(p4) -- Line: 952
    -- upvalues: u1 (copy)
    return u1.ById[p4];
end;

function u1.ScalesFor(p5, p6) -- Line: 956
    -- upvalues: u1 (copy)
    if not (p6 and p6.Scaling) then
        return true;
    end;

    local v7 = u1.ClassScaling[p5 or ""];

    if not v7 then
        return false;
    end;

    for _, v in p6.Scaling do
        if table.find(v7, v) then
            return true;
        end;
    end;

    return false;
end;

function u1.Rank(p8, p9) -- Line: 966
    -- upvalues: u1 (copy)
    local v10 = p8 and (p8[p9] or 0) or 0;
    local v11 = u1.ById[p9];

    if v10 > 0 and (v11 and (v11.Ranks > 1 and (p9 ~= "Overreach" and (p8.Overreach or 0) > 0))) then
        v10 = v10 + 1;
    end;

    return v10;
end;

function u1.Value(p12, p13, p14) -- Line: 975
    -- upvalues: u1 (copy)
    local v15 = u1.ById[p12];

    if not v15 then
        return 0;
    end;

    local v16 = v15.Values and v15.Values[p13] or v15.Stats and v15.Stats[p13] or (v15.Perks and v15.Perks[p13] or (v15[p13] or 0));

    if type(v16) ~= "table" or #v16 <= 0 then
        if type(v16) == "number" then
            return v16 * math.max(p14 or 1, 1);
        end;

        return v16;
    end;

    local math_max_ret = math.max(p14 or 1, 1);

    if math_max_ret <= #v16 then
        return v16[math_max_ret];
    end;

    return v16[#v16] + (math_max_ret - #v16) * (v16[#v16] - (v16[#v16 - 1] or 0));
end;

local function fill(p17, u18, u19) -- Line: 988
    -- upvalues: u1 (copy)
    return string.gsub(p17 or "", "{(%w+)}", function(p20) -- Line: 989
        -- upvalues: u1 (ref), u18 (copy), u19 (copy)
        local v21 = u1.Value(u18, p20, u19);

        if type(v21) ~= "number" then
            return tostring(v21);
        end;

        local v22 = math.round(v21 * 10) / 10;

        return tostring(v22);
    end);
end;

function u1.ForgeScale(p23, p24) -- Line: 998
    return 1;
end;

function u1.Describe(u25, u26) -- Line: 1002
    -- upvalues: u1 (copy)
    local v27 = u1.ById[u25];

    if not v27 then
        return "", nil;
    end;

    local string_gsub_ret = string.gsub(v27.Description or "", "{(%w+)}", function(p28) -- Line: 989
        -- upvalues: u1 (ref), u25 (copy), u26 (copy)
        local v29 = u1.Value(u25, p28, u26);

        if type(v29) ~= "number" then
            return tostring(v29);
        end;

        local v30 = math.round(v29 * 10) / 10;

        return tostring(v30);
    end);
    local v31;

    if v27.Cost then
        v31 = string.gsub(v27.Cost or "", "{(%w+)}", function(p32) -- Line: 989
            -- upvalues: u1 (ref), u25 (copy), u26 (copy)
            local v33 = u1.Value(u25, p32, u26);

            if type(v33) ~= "number" then
                return tostring(v33);
            end;

            local v34 = math.round(v33 * 10) / 10;

            return tostring(v34);
        end) or nil;
    else
        v31 = nil;
    end;

    return string_gsub_ret, v31;
end;

function u1.PactOf(p35) -- Line: 1008
    -- upvalues: u1 (copy)
    local v36 = u1.ById[p35];

    return v36 and (v36.Pact and u1.Pacts[v36.Pact]) or nil;
end;

function u1.BargainsHeld(p37) -- Line: 1013
    -- upvalues: u1 (copy)
    local v38 = 0;

    for i, v in p37 or {} do
        local v39 = u1.ById[i];

        if v39 and (v39.Bargain and (tonumber(v) or 0) > 0) then
            v38 = v38 + 1;
        end;
    end;

    return v38;
end;

function u1.Rules(p40, p41) -- Line: 1024
    -- upvalues: u1 (copy)
    local v42 = u1.ById[p40];
    local v43 = {};

    if not (v42 and v42.Bargain) then
        return v43;
    end;

    local v44 = u1.PactOf(p40);

    if v44 then
        table.insert(v43, v44.Rule);
    end;

    if p41 and (not p41[p40] and u1.BargainsHeld(p41) == u1.Bargains.Max - 1) then
        table.insert(v43, "Your last bargain this run");
    end;

    return v43;
end;

function u1.Tooltip(p45, p46) -- Line: 1038
    -- upvalues: u1 (copy)
    local v47, v48 = u1.Describe(p45, p46);

    if v48 then
        v47 = v47 .. "\n<font color=\"#ff8a7a\">" .. v48 .. "</font>";
    end;

    return v47;
end;

return u1;
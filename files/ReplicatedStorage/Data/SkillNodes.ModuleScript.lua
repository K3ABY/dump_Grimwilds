-- Decompiled with Potassium's decompiler.

local ExpansionGate = require(script.Parent.ExpansionGate);
local u1 = {
    MaxLevel = 25,
    BaseXP = 850,
    LevelGrowth = 1.092,
    PostCapGrowth = 1.28,
    GrindBase = 27100,
    GrindJump = 1.2,
    GrindGrowth = 1.02,
    Tiers = { 5, 10, 15, 20 },
    TierNames = { "I", "II", "III", "IV" },
    Branches = {
        Offense = {
            Title = "Offense",
            Direction = Vector2.new(-0.94, -0.34)
        },
        Defense = {
            Title = "Defense",
            Direction = Vector2.new(0.94, -0.34)
        },
        Rhythm = {
            Title = "Rhythm",
            Direction = Vector2.new(-0.94, 0.34)
        },
        Provisions = {
            Title = "Tactics",
            Direction = Vector2.new(0.94, 0.34)
        }
    }
};
local u2 = {
    Offense = "OFF",
    Defense = "DEF",
    Rhythm = "RHY",
    Provisions = "PRO"
};
local u3 = { -165, -300, 165, 300 };
local u4 = {
    BINDECHO = "rbxassetid://109504161535009",
    COMMAND = "rbxassetid://71990625719867",
    GRAVELORD = "rbxassetid://104158101459184",
    HEAVYUNION = "rbxassetid://89161189257530",
    KNELL = "rbxassetid://107147501893006",
    MARKSOUL = "rbxassetid://131370518712734",
    RATTLE = "rbxassetid://98335660187012",
    REAPDUE = "rbxassetid://137655521759461",
    RITES = "rbxassetid://132319869952300",
    SHAREPAIN = "rbxassetid://102571006099359",
    SOULEDGE = "rbxassetid://114591976158008",
    TAUT = "rbxassetid://85845274722199",
    TETHER = "rbxassetid://79916676149886",
    THORNWALL = "rbxassetid://91392833353953",
    UNIONRITE = "rbxassetid://118730287514433",
    WEAVER = "rbxassetid://103430947781969",
    SOUL = "rbxassetid://96929378019745",
    THREAD = "rbxassetid://71351453502892",
    RETURN = "rbxassetid://120452570179079",
    STR = "rbxassetid://103528054958762",
    PHYS = "rbxassetid://115991272979754",
    CRIT = "rbxassetid://135310091423972",
    DEX = "rbxassetid://110438731158988",
    EYE = "rbxassetid://80921965131940",
    CON = "rbxassetid://79460536644773",
    HP = "rbxassetid://122772733853943",
    BLOCK = "rbxassetid://84927873599356",
    WALL = "rbxassetid://85032248155345",
    DODGE = "rbxassetid://76876616037629",
    SHADE = "rbxassetid://116169565492967",
    REGEN = "rbxassetid://84101369913409",
    MEND = "rbxassetid://102450203434022",
    MANA = "rbxassetid://73549928335339",
    CAMP = "rbxassetid://85242800479839",
    GOLD = "rbxassetid://94510568255709",
    PURSE = "rbxassetid://133465456607870",
    TRADE = "rbxassetid://83657427791381",
    ORE = "rbxassetid://134095812874912",
    XP = "rbxassetid://128865271209656",
    INT = "rbxassetid://105429355389589",
    ARC = "rbxassetid://116632855216318",
    STORMCLOUD = "rbxassetid://131489975023821",
    CHAMBER = "rbxassetid://136573845748304",
    WARD = "rbxassetid://108116914709654",
    FIST = "rbxassetid://100186803268526",
    WARM = "rbxassetid://91522411887365",
    COUNTER = "rbxassetid://120452570179079",
    FAITH = "rbxassetid://76831919448684",
    HOLY = "rbxassetid://76831919448684",
    PURIFY = "rbxassetid://108116914709654",
    DEVOUT = "rbxassetid://102450203434022",
    LIGHT = "rbxassetid://108116914709654",
    FLETCH = "rbxassetid://115991272979754",
    BLOOD = "rbxassetid://135310091423972",
    TRAP = "rbxassetid://116169565492967",
    GUARD = "rbxassetid://84927873599356",
    FOCUS = "rbxassetid://80921965131940",
    BEAT = "rbxassetid://101020591861357",
    FLOW = "rbxassetid://116331034043275",
    PEAK = "rbxassetid://80112090935540",
    POTION = "rbxassetid://118963889061740",
    RAGE = "rbxassetid://100020264139556",
    LEECH = "rbxassetid://133733896090441",
    FANG = "rbxassetid://135310091423972",
    COAT = "rbxassetid://85032248155345",
    WHISTLE = "rbxassetid://73549928335339",
    SCAR = "rbxassetid://123060304640715",
    WITCH = "rbxassetid://89795764732732",
    DEVOUR = "rbxassetid://96448930290294",
    ASH = "rbxassetid://119894039900272",
    ZEAL = "rbxassetid://92722676072754",
    SHELTER = "rbxassetid://104624127080931",
    STEP = "rbxassetid://70449995917627",
    LONGSWORD = "rbxassetid://72371045611916",
    TEMPER = "rbxassetid://120119069476020"
};
local u5 = {
    Rhythm = { {
            Name = "BEAT",
            Title = "Keep the Beat",
            Description = "Flow builds 25% faster",
            Perks = {
                FlowRate = 25
            }
        }, "Step", {
            Name = "FLOW",
            Title = "In Stride",
            Description = "Deal up to 6% more damage, the higher your Flow",
            Perks = {
                InStride = 6
            }
        }, {
            Name = "PEAK",
            Title = "Peak",
            Description = "Each Peak takes 1 turn off your longest cooldown",
            Perks = {
                PeakCooldown = 1
            }
        }, "Cadence" }
};
local u6 = {
    Warrior = {
        Step = {
            Name = "BLOCK",
            Title = "Shield Rhythm",
            Description = "In Flow, +6% block chance",
            Perks = {
                FlowBlock = 6
            }
        },
        Cadence = {
            Name = "WALL",
            Title = "Iron Tempo",
            Description = "Each Peak Primes your next attack",
            NodeType = "Special",
            Perks = {
                PeakPrime = 15
            }
        }
    },
    Rogue = {
        Step = {
            Name = "CRIT",
            Title = "Flowing Cuts",
            Description = "In Flow, +4% critical chance",
            Perks = {
                FlowCrit = 4
            }
        },
        Cadence = {
            Name = "SHADE",
            Title = "Blade Dance",
            Description = "Each Peak slips you into Stealth until your next turn",
            NodeType = "Special",
            Perks = {
                PeakStealth = 1
            }
        }
    },
    Wizard = {
        Step = {
            Name = "MANA",
            Title = "Spell Weave",
            Description = "In Flow, spells give back 3 mana",
            Perks = {
                FlowManaBack = 3
            }
        },
        Cadence = {
            Name = "ARC",
            Title = "Arcane Crest",
            Description = "Each Peak lets your next Overcharge ignore its mana requirement",
            NodeType = "Special",
            Perks = {
                PeakCharge = 1
            }
        }
    },
    Brawler = {
        Step = {
            Name = "FIST",
            Title = "Combination",
            Description = "In Flow, moves that spend Momentum deal 1 more for each stack spent",
            Perks = {
                FlowMomentum = 1
            }
        },
        Cadence = {
            Name = "WARM",
            Title = "Flurry",
            Description = "Each Peak builds 2 Momentum",
            NodeType = "Special",
            Perks = {
                PeakMomentum = 2
            }
        }
    },
    Priest = {
        Step = {
            Name = "HOLY",
            Title = "Hymn",
            Description = "In Flow, +8% holy damage",
            Perks = {
                FlowHoly = 8
            }
        },
        Cadence = {
            Name = "LIGHT",
            Title = "Litany",
            Description = "Each Peak gives your next spell both the Mercy and the Wrath bonus",
            NodeType = "Special",
            Perks = {
                PeakLitany = 1
            }
        }
    },
    Ranger = {
        Step = {
            Name = "EYE",
            Title = "Draw and Loose",
            Description = "In Flow, +6% damage to Marked enemies",
            Perks = {
                FlowMarked = 6
            }
        },
        Cadence = {
            Name = "BLOOD",
            Title = "Hunter\'s Peak",
            Description = "Each Peak adds a Mark to your last target",
            NodeType = "Special",
            Perks = {
                PeakMark = 1
            }
        }
    },
    Berserker = {
        Step = {
            Name = "RAGE",
            Title = "War Rhythm",
            Description = "In Flow, hits you land build 2 more Rage",
            Perks = {
                FlowRage = 2
            }
        },
        Cadence = {
            Name = "RAGE",
            Title = "Blood Drum",
            Description = "Each Peak gives you 15 Rage",
            NodeType = "Special",
            Perks = {
                PeakRage = 15
            }
        }
    },
    Soulwarden = {
        Step = {
            Name = "SOUL",
            Title = "Soul Step",
            Description = "In Flow, your summons deal 8% more damage",
            Perks = {
                FlowSummon = 8
            }
        },
        Cadence = {
            Name = "THREAD",
            Title = "Soul Crest",
            Description = "Each Peak adds a Soul Chain to your last target",
            NodeType = "Special",
            Perks = {
                PeakChain = 1
            }
        }
    },
    Stormslinger = {
        Step = {
            Name = "EYE",
            Title = "Fresh Sights",
            Description = "In Flow, +6% damage to enemies you haven\'t hit since your last reload",
            Perks = {
                FlowFresh = 6
            }
        },
        Cadence = {
            Name = "STORMCLOUD",
            Title = "Static Crest",
            Description = "Each Peak gives you 1 Discharge",
            NodeType = "Special",
            Perks = {
                PeakDischarge = 1
            }
        }
    },
    Mistwalker = {
        Step = {
            Name = "DODGE",
            Title = "Pale Step",
            Description = "In Flow, +3% dodge chance",
            Perks = {
                FlowDodge = 3
            }
        },
        Cadence = {
            Name = "SHADE",
            Title = "Mistcrest",
            Description = "Each Peak gives you 10 Mist",
            NodeType = "Special",
            Perks = {
                PeakMist = 10
            }
        }
    },
    Devourer = {
        Step = {
            Name = "WITCH",
            Title = "Ember Step",
            Description = "In Flow, +6% damage to burning enemies",
            Perks = {
                FlowBurning = 6
            }
        },
        Cadence = {
            Name = "ASH",
            Title = "Ember Crest",
            Description = "Each Peak adds 1 Witchburn to every burning enemy",
            NodeType = "Special",
            Perks = {
                PeakBurn = 1
            }
        }
    },
    Paladin = {
        Step = {
            Name = "ZEAL",
            Title = "Steady Stance",
            Description = "In Flow, your stance\'s bonus is a quarter stronger",
            Perks = {
                FlowStance = 25
            }
        },
        Cadence = {
            Name = "SHELTER",
            Title = "Twin Vigil",
            Description = "Each Peak gives you your other stance\'s bonus too, until your next turn",
            NodeType = "Special",
            Perks = {
                PeakVigil = 1
            }
        }
    }
};

local function rhythmFor(p7) -- Line: 166
    -- upvalues: u6 (copy), u5 (copy)
    local v8 = u6[p7] or {};
    local v9 = {};

    for _, v in u5.Rhythm do
        if type(v) == "string" then
            if v8[v] then
                table.insert(v9, v8[v]);
            end;
        else
            table.insert(v9, v);
        end;
    end;

    return v9;
end;

local v10 = {
    Warrior = {
        Offense = { {
                Name = "STR",
                Title = "Strength",
                Description = "+1 Strength",
                Bonuses = {
                    Strength = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Hands",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "STR",
                Title = "Strength",
                Description = "+1 Strength",
                Bonuses = {
                    Strength = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Hands",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "CRIT",
                Title = "Cleave",
                Description = "+1% critical damage",
                Stats = {
                    CritDamage = 1
                }
            }, {
                Name = "CRIT",
                Title = "Cleave",
                Description = "+1% critical damage",
                Stats = {
                    CritDamage = 1
                }
            }, {
                Name = "CRIT",
                Title = "Brutal Blows",
                Description = "+5% critical damage",
                NodeType = "Special",
                Stats = {
                    CritDamage = 5
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Thick Skin",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "BLOCK",
                Title = "Shield Arm",
                Description = "+1% block chance",
                Stats = {
                    BlockChance = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Thick Skin",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "BLOCK",
                Title = "Shield Arm",
                Description = "+1% block chance",
                Stats = {
                    BlockChance = 1
                }
            }, {
                Name = "WALL",
                Title = "Iron Wall",
                Description = "Blocks stop an extra 4% of the damage, and you start each run with a Scrap Buckler",
                NodeType = "Special",
                Stats = {
                    BlockAmount = 4
                },
                Perks = {
                    StartingBuckler = 1
                }
            } },
        Tactics = { {
                Name = "MEND",
                Title = "Catch Breath",
                Description = "Guarding heals 2% of your max health",
                Perks = {
                    GuardHeal = 2
                }
            }, {
                Name = "MANA",
                Title = "Breather",
                Description = "Guarding restores 3 mana",
                Perks = {
                    GuardMana = 3
                }
            }, {
                Name = "MEND",
                Title = "Catch Breath",
                Description = "Guarding heals 2% of your max health",
                Perks = {
                    GuardHeal = 2
                }
            }, {
                Name = "POTION",
                Title = "Field Rations",
                Description = "Potions are 15% stronger",
                Perks = {
                    PotionPower = 15
                }
            }, {
                Name = "MANA",
                Title = "Breather",
                Description = "Guarding restores 3 mana",
                Perks = {
                    GuardMana = 3
                }
            }, {
                Name = "GUARD",
                Title = "Steel Nerves",
                Description = "Guarding also shakes off your longest harmful effect",
                NodeType = "Special",
                Perks = {
                    GuardCleanse = 1
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "RIPOSTE",
                    Title = "Riposte",
                    Description = "After you block an attack, your next Strike deals 50% more damage.",
                    Passive = "Riposte"
                },
                Upgrade = {
                    Name = "SUNDER",
                    Title = "Sundering Blow",
                    Description = "Charged Strike also leaves the target Sundered, dealing 10% less damage on its next turn.",
                    Upgrade = "SunderingBlow"
                }
            },
            {
                Passive = {
                    Name = "SURGE",
                    Title = "Action Surge",
                    Description = "Strike follows up with a second hit for 20% of its damage.",
                    Passive = "ActionSurge"
                },
                Upgrade = {
                    Name = "RALLY",
                    Title = "Rallying Breath",
                    Description = "Second Wind restores 10 mana instead of 5 and heals each ally for half as much.",
                    Upgrade = "RallyingBreath"
                }
            },
            {
                Passive = {
                    Name = "HOLD",
                    Title = "Hold the Line",
                    Description = "While you Guard, enemies are far more likely to target you. Every block restores 3 mana.",
                    Passive = "HoldTheLine"
                },
                Upgrade = {
                    Name = "TEMPEST",
                    Title = "Tempest",
                    Description = "Whirlwind spins after the second cost 7 mana instead of 10.",
                    Upgrade = "Tempest"
                }
            },
            {
                Passive = {
                    Name = "STAND",
                    Title = "Last Stand",
                    Description = "Once between camps, a hit that would kill you leaves you at 1 health instead.",
                    Passive = "LastStand"
                },
                Upgrade = {
                    Name = "EXECUTE",
                    Title = "Executioner",
                    Description = "Retribution\'s second slash deals 50% more damage to enemies below 40% health.",
                    Upgrade = "Executioner"
                }
            }
        }
    },
    Rogue = {
        Offense = { {
                Name = "DEX",
                Title = "Dexterity",
                Description = "+1 Dexterity",
                Bonuses = {
                    Dexterity = 1
                }
            }, {
                Name = "CRIT",
                Title = "Keen Edge",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "DEX",
                Title = "Dexterity",
                Description = "+1 Dexterity",
                Bonuses = {
                    Dexterity = 1
                }
            }, {
                Name = "CRIT",
                Title = "Keen Edge",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "CRIT",
                Title = "Keen Edge",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "CRIT",
                Title = "Keen Edge",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "EYE",
                Title = "Killer\'s Eye",
                Description = "+1% critical chance",
                NodeType = "Special",
                Stats = {
                    CritChance = 1
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Wiry",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Wiry",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DODGE",
                Title = "Light Feet",
                Description = "+1% dodge chance",
                Stats = {
                    DodgeChance = 1
                }
            }, {
                Name = "HP",
                Title = "Wiry",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "SHADE",
                Title = "Shade",
                Description = "+1% dodge chance",
                NodeType = "Special",
                Stats = {
                    DodgeChance = 1
                }
            } },
        Tactics = { {
                Name = "DODGE",
                Title = "Quick Reflexes",
                Description = "+5 initiative",
                Stats = {
                    InitiativeBonus = 5
                }
            }, {
                Name = "FOCUS",
                Title = "Patient Blade",
                Description = "After you Focus, your next turn deals 10% more damage",
                Perks = {
                    FocusPower = 10
                }
            }, {
                Name = "POTION",
                Title = "Shrapnel Pouch",
                Description = "Start each run with 2 Shrapnel Pots",
                Perks = {
                    StartingShrapnel = 2
                }
            }, {
                Name = "FOCUS",
                Title = "Patient Blade",
                Description = "After you Focus, your next turn deals 10% more damage",
                Perks = {
                    FocusPower = 10
                }
            }, {
                Name = "POTION",
                Title = "Sharp Shrapnel",
                Description = "Potions and Shrapnel Pots are 20% stronger",
                Perks = {
                    PotionPower = 20
                }
            }, {
                Name = "SHADE",
                Title = "Smoke and Mirrors",
                Description = "While Focused you have +25% dodge chance",
                NodeType = "Special",
                Perks = {
                    FocusDodge = 25
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "CUTTHROAT",
                    Title = "Cutthroat",
                    Description = "Critical hits on a Bleeding enemy have a 50% chance to add a stack of Bleed.",
                    Passive = "Cutthroat"
                },
                Upgrade = {
                    Name = "DEEP",
                    Title = "Deep Cuts",
                    Description = "Pin Pointed Strikes\' last strike applies 2 stacks of Bleed.",
                    Upgrade = "DeepCuts"
                }
            },
            {
                Passive = {
                    Name = "SHADOW",
                    Title = "Shadowstep",
                    Description = "Entering Stealth Primes you and takes 1 turn off Backstab\'s cooldown.",
                    Passive = "Shadowstep"
                },
                Upgrade = {
                    Name = "AMBUSH",
                    Title = "Twist the Knife",
                    Description = "Backstab from Stealth adds 2 stacks of Bleed.",
                    Upgrade = "TwistTheKnife"
                }
            },
            {
                Passive = {
                    Name = "SCENT",
                    Title = "Blood Scent",
                    Description = "Heal for 15% of the Bleed damage you deal.",
                    Passive = "BloodScent"
                },
                Upgrade = {
                    Name = "KNIVES",
                    Title = "Serrated Knives",
                    Description = "The first Fan of Blades knife at each enemy in a volley applies 2 Bleed instead of 1.",
                    Upgrade = "FanOfKnives"
                }
            },
            {
                Passive = {
                    Name = "HEMO",
                    Title = "Exsanguinate",
                    Description = "+25% damage against enemies at max Bleed stacks.",
                    Passive = "Hemorrhage"
                },
                Upgrade = {
                    Name = "DEATH",
                    Title = "Death by a Thousand",
                    Description = "Thousand Cuts executes enemies below 40% health from Stealth, up from 30%.",
                    Upgrade = "DeathByAThousand"
                }
            }
        }
    },
    Wizard = {
        Offense = { {
                Name = "INT",
                Title = "Intelligence",
                Description = "+1 Intelligence",
                Bonuses = {
                    Intelligence = 1
                }
            }, {
                Name = "ARC",
                Title = "Spellcraft",
                Description = "+1% magic damage",
                Stats = {
                    MagicDamage = 1
                }
            }, {
                Name = "INT",
                Title = "Intelligence",
                Description = "+1 Intelligence",
                Bonuses = {
                    Intelligence = 1
                }
            }, {
                Name = "ARC",
                Title = "Spellcraft",
                Description = "+1% magic damage",
                Stats = {
                    MagicDamage = 1
                }
            }, {
                Name = "CRIT",
                Title = "Sharp Mind",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "CRIT",
                Title = "Sharp Mind",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "ARC",
                Title = "Arcane Mastery",
                Description = "+4% magic damage",
                NodeType = "Special",
                Stats = {
                    MagicDamage = 4
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "WARD",
                Title = "Warding Runes",
                Description = "Wards you raise absorb 1 more damage",
                Perks = {
                    WardPower = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DODGE",
                Title = "Blink Step",
                Description = "+1% dodge chance",
                Stats = {
                    DodgeChance = 1
                }
            }, {
                Name = "WARD",
                Title = "Runeweaver",
                Description = "Wards you raise absorb 2 more damage",
                NodeType = "Special",
                Perks = {
                    WardPower = 2
                }
            } },
        Tactics = { {
                Name = "MANA",
                Title = "Clear Mind",
                Description = "Focus restores 3 more mana",
                Perks = {
                    FocusMana = 3
                }
            }, {
                Name = "FOCUS",
                Title = "Steady Focus",
                Description = "While Focused you take 8% less extra damage",
                Perks = {
                    FocusSteady = 8
                }
            }, {
                Name = "MANA",
                Title = "Clear Mind",
                Description = "Focus restores 3 more mana",
                Perks = {
                    FocusMana = 3
                }
            }, {
                Name = "POTION",
                Title = "Tonic Pouch",
                Description = "Start each run with a Mana Tonic",
                Perks = {
                    StartingTonic = 1
                }
            }, {
                Name = "FOCUS",
                Title = "Steady Focus",
                Description = "While Focused you take 8% less extra damage",
                Perks = {
                    FocusSteady = 8
                }
            }, {
                Name = "ARC",
                Title = "Gathered Power",
                Description = "Focusing raises your next Overcharge\'s cap by 0.25x",
                NodeType = "Special",
                Perks = {
                    FocusCharge = 1
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "ECHO",
                    Title = "Arcane Echo",
                    Description = "Arcane Bolt is followed by an echo that hits for 25% of its damage.",
                    Passive = "ArcaneEcho"
                },
                Upgrade = {
                    Name = "FREEZE",
                    Title = "Deep Freeze",
                    Description = "Frost Lance adds 2 stacks of Chilled instead of 1.",
                    Upgrade = "DeepFreeze"
                }
            },
            {
                Passive = {
                    Name = "MSHIELD",
                    Title = "Mana Shield",
                    Description = "While you have mana, 30% of the damage you take is paid from your mana instead, at 2 mana per point.",
                    Passive = "ManaShield"
                },
                Upgrade = {
                    Name = "FOCUS",
                    Title = "Focused Overflow",
                    Description = "While you\'re Overflowing, Overcharge has no mana requirement.",
                    Upgrade = "FocusedSiphon"
                }
            },
            {
                Passive = {
                    Name = "FROST",
                    Title = "Frostbite",
                    Description = "Your attacks deal 6% more damage to Chilled enemies for each stack. Frozen enemies count as 3 stacks.",
                    Passive = "Frostbite"
                },
                Upgrade = {
                    Name = "PURIFY",
                    Title = "Purifying Ward",
                    Description = "Arcane Barrier wards for 1 more, plus 0.5 per level, and clears one harmful effect from everyone it wards.",
                    Upgrade = "PurifyingWard"
                }
            },
            {
                Passive = {
                    Name = "OVER",
                    Title = "Overload",
                    Description = "An Overcharge that reaches its cap builds 2 Arcane Charges instead of 1.",
                    Passive = "Overcharge"
                },
                Upgrade = {
                    Name = "SINGULAR",
                    Title = "Singularity",
                    Description = "When Arcane Annihilation\'s barrage ends, the circles collapse into one beam that strikes the enemy with the most health for 8 magic damage, plus 2 for each Arcane Charge spent, and restores 1 mana for each Arcane Charge spent.",
                    Upgrade = "Singularity"
                }
            }
        }
    },
    Brawler = {
        Offense = { {
                Name = "STR",
                Title = "Strength",
                Description = "+1 Strength",
                Bonuses = {
                    Strength = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Hands",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "STR",
                Title = "Strength",
                Description = "+1 Strength",
                Bonuses = {
                    Strength = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Hands",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "FIST",
                Title = "Hard Knuckles",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "FIST",
                Title = "Hard Knuckles",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "WARM",
                Title = "Warmed Up",
                Description = "Start each fight with 1 Momentum",
                NodeType = "Special",
                Perks = {
                    StartMomentum = 1
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Iron Gut",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DODGE",
                Title = "Slip",
                Description = "+1% dodge chance",
                Stats = {
                    DodgeChance = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Iron Gut",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "BLOCK",
                Title = "Forearm Guard",
                Description = "+1% block chance",
                Stats = {
                    BlockChance = 1
                }
            }, {
                Name = "COUNTER",
                Title = "Hard Counter",
                Description = "Slip Counter hits back for 3 more damage",
                NodeType = "Special",
                Perks = {
                    CounterDamage = 3
                }
            } },
        Tactics = { {
                Name = "GUARD",
                Title = "Covered Up",
                Description = "While you Guard, blocks stop an extra 10% of the damage",
                Perks = {
                    GuardBlock = 10
                }
            }, {
                Name = "WARM",
                Title = "Stay Loose",
                Description = "Guarding or Focusing doesn\'t cost you your Momentum",
                Perks = {
                    KeepMomentum = 1
                }
            }, {
                Name = "MEND",
                Title = "Catch Breath",
                Description = "Guarding heals 2% of your max health",
                Perks = {
                    GuardHeal = 2
                }
            }, {
                Name = "POTION",
                Title = "Field Rations",
                Description = "Potions are 15% stronger",
                Perks = {
                    PotionPower = 15
                }
            }, {
                Name = "MEND",
                Title = "Catch Breath",
                Description = "Guarding heals 2% of your max health",
                Perks = {
                    GuardHeal = 2
                }
            }, {
                Name = "FIST",
                Title = "Wind Up",
                Description = "Focusing builds 2 Momentum",
                NodeType = "Special",
                Perks = {
                    FocusMomentum = 2
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "GRUDGE",
                    Title = "Grudge",
                    Description = "Once between camps, when a hit drops you below half health, gain 3 Momentum.",
                    Passive = "Grudge"
                },
                Upgrade = {
                    Name = "ONETWO",
                    Title = "One-Two",
                    Description = "Jab builds 2 Momentum instead of 1.",
                    Upgrade = "OneTwo"
                }
            },
            {
                Passive = {
                    Name = "CHIN",
                    Title = "Iron Chin",
                    Description = "While you have 3 or more Momentum, you take 10% less damage.",
                    Passive = "IronChin"
                },
                Upgrade = {
                    Name = "ROPE",
                    Title = "Rope-a-Dope",
                    Description = "Slip Counter cuts and answers the first two attacks aimed at you, not just the first.",
                    Upgrade = "RopeADope"
                }
            },
            {
                Passive = {
                    Name = "ADREN",
                    Title = "Adrenaline",
                    Description = "When your attack finishes an enemy, gain 2 Momentum and 5 mana.",
                    Passive = "Adrenaline"
                },
                Upgrade = {
                    Name = "AFTER",
                    Title = "Aftershock",
                    Description = "Ground Pound also leaves every enemy it hits Weak for their next turn.",
                    Upgrade = "Aftershock"
                }
            },
            {
                Passive = {
                    Name = "UNSTOP",
                    Title = "Unstoppable",
                    Description = "Momentum can build to 7 instead of 5 (8 while Limitless), so a Limitless Haymaker can hit for 27.",
                    Passive = "Unstoppable"
                },
                Upgrade = {
                    Name = "OVERTIME",
                    Title = "Overtime",
                    Description = "Limitless lasts 1 more turn, and you keep the extra Momentum stack when it ends.",
                    Upgrade = "Overtime"
                }
            }
        }
    },
    Priest = {
        Offense = { {
                Name = "FAITH",
                Title = "Faith",
                Description = "+1 Faith",
                Bonuses = {
                    Faith = 1
                }
            }, {
                Name = "HOLY",
                Title = "Holy Fire",
                Description = "+1% holy damage",
                Stats = {
                    HolyDamage = 1
                }
            }, {
                Name = "FAITH",
                Title = "Faith",
                Description = "+1 Faith",
                Bonuses = {
                    Faith = 1
                }
            }, {
                Name = "HOLY",
                Title = "Holy Fire",
                Description = "+1% holy damage",
                Stats = {
                    HolyDamage = 1
                }
            }, {
                Name = "CRIT",
                Title = "Sharp Mind",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "CRIT",
                Title = "Sharp Mind",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "PURIFY",
                Title = "Purifier",
                Description = "+10% holy damage to Hollowed enemies",
                NodeType = "Special",
                Perks = {
                    HollowedHoly = 10
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DEVOUT",
                Title = "Devout",
                Description = "+2% healing",
                Stats = {
                    Healing = 2
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DEVOUT",
                Title = "Devout",
                Description = "+2% healing",
                Stats = {
                    Healing = 2
                }
            }, {
                Name = "LIGHT",
                Title = "Lightbearer",
                Description = "Afterglow can ward 1 more per heal",
                NodeType = "Special",
                Perks = {
                    AfterglowCap = 1
                }
            } },
        Tactics = { {
                Name = "MANA",
                Title = "Quiet Prayer",
                Description = "Focus restores 3 more mana",
                Perks = {
                    FocusMana = 3
                }
            }, {
                Name = "POTION",
                Title = "Field Medic",
                Description = "Potions are 15% stronger",
                Perks = {
                    PotionPower = 15
                }
            }, {
                Name = "FOCUS",
                Title = "Steady Focus",
                Description = "While Focused you take 10% less extra damage",
                Perks = {
                    FocusSteady = 10
                }
            }, {
                Name = "POTION",
                Title = "Field Medic",
                Description = "Potions are 15% stronger",
                Perks = {
                    PotionPower = 15
                }
            }, {
                Name = "POTION",
                Title = "Packed Satchel",
                Description = "Start each run with a Healing Draught",
                Perks = {
                    StartingDraught = 1
                }
            }, {
                Name = "LIGHT",
                Title = "Vigil",
                Description = "Focusing heals every ally for 3% of their max health",
                NodeType = "Special",
                Perks = {
                    FocusPartyHeal = 3
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "BEARING",
                    Title = "Holy Bearing",
                    Description = "In Mercy your heals are 15% stronger. In Wrath you take 15% less damage.",
                    Passive = "HolyBearing"
                },
                Upgrade = {
                    Name = "LINGER",
                    Title = "Lingering Grace",
                    Description = "Mend also heals 2 + 0.5 per level at the start of the target\'s next 2 turns.",
                    Upgrade = "LingeringGrace"
                }
            },
            {
                Passive = {
                    Name = "SAVING",
                    Title = "Saving Grace",
                    Description = "Once between camps, when you or an ally would go down, they\'re left at 1 health and healed for 5 + 1 per level.",
                    Passive = "SavingGrace"
                },
                Upgrade = {
                    Name = "AEGIS",
                    Title = "Aegis",
                    Description = "Blessed allies also take 15% less damage.",
                    Upgrade = "Aegis"
                }
            },
            {
                Passive = {
                    Name = "DEVOTION",
                    Title = "Devotion",
                    Description = "Every spell you cast that heals refunds 4 mana.",
                    Passive = "Devotion"
                },
                Upgrade = {
                    Name = "BLIND",
                    Title = "Blinding Radiance",
                    Description = "Radiance also Blinds every enemy it hits for 1 turn, giving their attacks a 35% chance to miss.",
                    Upgrade = "BlindingRadiance"
                }
            },
            {
                Passive = {
                    Name = "BALANCE",
                    Title = "Equilibrium",
                    Description = "Mercy\'s heal and Wrath\'s strike both work whichever aspect you\'re in: your holy damage heals the most wounded ally, and your heals hit that ally\'s last attacker. Other aspect bonuses still follow your current aspect.",
                    Passive = "Equilibrium"
                },
                Upgrade = {
                    Name = "REKINDLE",
                    Title = "Rekindle",
                    Description = "Second Dawn raises them at 70% health.",
                    Upgrade = "Rekindle"
                }
            }
        }
    },
    Ranger = {
        Offense = { {
                Name = "DEX",
                Title = "Dexterity",
                Description = "+1 Dexterity",
                Bonuses = {
                    Dexterity = 1
                }
            }, {
                Name = "FLETCH",
                Title = "Fletching",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "DEX",
                Title = "Dexterity",
                Description = "+1 Dexterity",
                Bonuses = {
                    Dexterity = 1
                }
            }, {
                Name = "FLETCH",
                Title = "Fletching",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "EYE",
                Title = "Keen Eye",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "EYE",
                Title = "Keen Eye",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "BLOOD",
                Title = "First Blood",
                Description = "Your first shot each fight that Marks adds 2 Marks",
                NodeType = "Special",
                Perks = {
                    FirstBlood = 1
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DODGE",
                Title = "Light Step",
                Description = "+1% dodge chance",
                Stats = {
                    DodgeChance = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DODGE",
                Title = "Light Step",
                Description = "+1% dodge chance",
                Stats = {
                    DodgeChance = 1
                }
            }, {
                Name = "TRAP",
                Title = "Trapper",
                Description = "Bear Trap deals 3 more damage",
                NodeType = "Special",
                Perks = {
                    TrapDamage = 3
                }
            } },
        Tactics = { {
                Name = "MANA",
                Title = "Draw Breath",
                Description = "Focus restores 3 more mana",
                Perks = {
                    FocusMana = 3
                }
            }, {
                Name = "DODGE",
                Title = "Quick Reflexes",
                Description = "+5 initiative",
                Stats = {
                    InitiativeBonus = 5
                }
            }, {
                Name = "FOCUS",
                Title = "Take Aim",
                Description = "After you Focus, your next turn deals 10% more damage",
                Perks = {
                    FocusPower = 10
                }
            }, {
                Name = "FOCUS",
                Title = "Steady Focus",
                Description = "While Focused you take 10% less extra damage",
                Perks = {
                    FocusSteady = 10
                }
            }, {
                Name = "FOCUS",
                Title = "Take Aim",
                Description = "After you Focus, your next turn deals 10% more damage",
                Perks = {
                    FocusPower = 10
                }
            }, {
                Name = "EYE",
                Title = "Spotter",
                Description = "Focusing Marks the enemy with the most health",
                NodeType = "Special",
                Perks = {
                    FocusMark = 1
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "PREDATOR",
                    Title = "Predator",
                    Description = "You deal 15% more damage to enemies below half health.",
                    Passive = "Predator"
                },
                Upgrade = {
                    Name = "NOCK",
                    Title = "Double Nock",
                    Description = "Quick Shot looses two arrows for 3 damage each, and both add a Mark.",
                    Upgrade = "DoubleNock"
                }
            },
            {
                Passive = {
                    Name = "SURVIVE",
                    Title = "Survivalist",
                    Description = "The first time each fight a hit drops you below half health, you become Evasive and heal 4 + 1 per level.",
                    Passive = "Survivalist"
                },
                Upgrade = {
                    Name = "CRIPPLE",
                    Title = "Crippling Snare",
                    Description = "Bear Trap also leaves the enemy Weak for 2 turns.",
                    Upgrade = "CripplingSnare"
                }
            },
            {
                Passive = {
                    Name = "EXPOSED",
                    Title = "Exposed",
                    Description = "Each Mark you put on an enemy also cuts its dodge and block chance by 5%.",
                    Passive = "Exposed"
                },
                Upgrade = {
                    Name = "STORM",
                    Title = "Arrow Storm",
                    Description = "Arrow Rain falls in 5 barrages instead of 3.",
                    Upgrade = "ArrowStorm"
                }
            },
            {
                Passive = {
                    Name = "FOCUS",
                    Title = "Hunter\'s Focus",
                    Description = "Killing an enemy with Marked for Death halves its cooldown.",
                    Passive = "HuntersFocus"
                },
                Upgrade = {
                    Name = "QUARRY",
                    Title = "Next Quarry",
                    Description = "When an enemy at 3 Marks dies, its Marks move to another enemy, up to 3.",
                    Upgrade = "NextQuarry"
                }
            }
        }
    },
    Berserker = {
        Offense = { {
                Name = "STR",
                Title = "Strength",
                Description = "+1 Strength",
                Bonuses = {
                    Strength = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Hands",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "STR",
                Title = "Strength",
                Description = "+1 Strength",
                Bonuses = {
                    Strength = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Hands",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "CRIT",
                Title = "Cleave",
                Description = "+1% critical damage",
                Stats = {
                    CritDamage = 1
                }
            }, {
                Name = "CRIT",
                Title = "Cleave",
                Description = "+1% critical damage",
                Stats = {
                    CritDamage = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Edge",
                Description = "+4% physical damage",
                NodeType = "Special",
                Stats = {
                    PhysDamage = 4
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Thick Skin",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "LEECH",
                Title = "Leech",
                Description = "+1% lifesteal",
                Stats = {
                    Lifesteal = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Thick Skin",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "LEECH",
                Title = "Leech",
                Description = "+1% lifesteal",
                Stats = {
                    Lifesteal = 1
                }
            }, {
                Name = "SCAR",
                Title = "Scar Tissue",
                Description = "Blood Debt drains over 3 turns instead of 2",
                NodeType = "Special",
                Perks = {
                    DebtTurns = 1
                }
            } },
        Tactics = { {
                Name = "RAGE",
                Title = "Short Fuse",
                Description = "Hits you land build 1 more Rage",
                Perks = {
                    RageOnHit = 1
                }
            }, {
                Name = "POTION",
                Title = "Field Rations",
                Description = "Potions are 15% stronger",
                Perks = {
                    PotionPower = 15
                }
            }, {
                Name = "RAGE",
                Title = "Short Fuse",
                Description = "Hits you land build 1 more Rage",
                Perks = {
                    RageOnHit = 1
                }
            }, {
                Name = "HP",
                Title = "Thick Blood",
                Description = "Bloodletting costs 8% of your health instead of 10%",
                Perks = {
                    BloodrageCost = -2
                }
            }, {
                Name = "MANA",
                Title = "Breather",
                Description = "Guarding restores 3 mana",
                Perks = {
                    GuardMana = 3
                }
            }, {
                Name = "RAGE",
                Title = "Smoulder",
                Description = "Keep a quarter of your Rage between fights",
                NodeType = "Special",
                Perks = {
                    RageCarry = 25
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "RAGE",
                    Title = "Pain Engine",
                    Description = "Rage from health you lose is 50% higher, and below half health your Rage armour doubles.",
                    Passive = "PainEngine"
                },
                Upgrade = {
                    Name = "OVERHAND",
                    Title = "Overhand",
                    Description = "Reckless Slashes gets +0.8 damage for every 5 Rage you\'re holding instead of 10.",
                    Upgrade = "Overhand"
                }
            },
            {
                Passive = {
                    Name = "FEED",
                    Title = "Feed the Fire",
                    Description = "Finishing an enemy gives 25 Rage, and an active Bloodraged lasts 1 more turn.",
                    Passive = "FeedTheFire"
                },
                Upgrade = {
                    Name = "THIRST",
                    Title = "Deep Thirst",
                    Description = "Bloodthirst costs 30 Rage and heals for 35% of the damage plus 10% of your missing health.",
                    Upgrade = "DeepThirst"
                }
            },
            {
                Passive = {
                    Name = "DEATH",
                    Title = "Death Wish",
                    Description = "While Bloodraged, your attacks can\'t be dodged.",
                    Passive = "DeathWish"
                },
                Upgrade = {
                    Name = "FAULT",
                    Title = "Faultline",
                    Description = "Earthsplitter\'s fissure erupts again at the start of each enemy\'s next turn for half damage.",
                    Upgrade = "Faultline"
                }
            },
            {
                Passive = {
                    Name = "UNQUENCH",
                    Title = "Unquenchable",
                    Description = "Rage builds up to 150 instead of 100.",
                    Passive = "Unquenchable"
                },
                Upgrade = {
                    Name = "CARNAGE",
                    Title = "Carnage",
                    Description = "Wrathfall keeps half the Rage it spent, up to 50.",
                    Upgrade = "Carnage"
                }
            }
        }
    },
    Stormslinger = {
        Offense = { {
                Name = "DEX",
                Title = "Dexterity",
                Description = "+1 Dexterity",
                Bonuses = {
                    Dexterity = 1
                }
            }, {
                Name = "FLETCH",
                Title = "Gunpowder",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "INT",
                Title = "Intelligence",
                Description = "+1 Intelligence",
                Bonuses = {
                    Intelligence = 1
                }
            }, {
                Name = "ARC",
                Title = "Live Rounds",
                Description = "+1% magic damage",
                Stats = {
                    MagicDamage = 1
                }
            }, {
                Name = "EYE",
                Title = "Keen Eye",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "EYE",
                Title = "Keen Eye",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "STORMCLOUD",
                Title = "Static Build",
                Description = "The first new enemy you hit each fight gives 1 more Discharge",
                NodeType = "Special",
                Perks = {
                    StaticBuild = 1
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DODGE",
                Title = "Light Step",
                Description = "+1% dodge chance",
                Stats = {
                    DodgeChance = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DODGE",
                Title = "Light Step",
                Description = "+1% dodge chance",
                Stats = {
                    DodgeChance = 1
                }
            }, {
                Name = "WARD",
                Title = "Lightning Rod",
                Description = "While Charged, you take 10% less damage",
                NodeType = "Special",
                Perks = {
                    ChargedGuard = 10
                }
            } },
        Tactics = { {
                Name = "MANA",
                Title = "Draw Breath",
                Description = "Focus restores 3 more mana",
                Perks = {
                    FocusMana = 3
                }
            }, {
                Name = "DODGE",
                Title = "Quick Reflexes",
                Description = "+5 initiative",
                Stats = {
                    InitiativeBonus = 5
                }
            }, {
                Name = "FOCUS",
                Title = "Take Aim",
                Description = "After you Focus, your next turn deals 10% more damage",
                Perks = {
                    FocusPower = 10
                }
            }, {
                Name = "FOCUS",
                Title = "Steady Focus",
                Description = "While Focused you take 10% less extra damage",
                Perks = {
                    FocusSteady = 10
                }
            }, {
                Name = "FOCUS",
                Title = "Take Aim",
                Description = "After you Focus, your next turn deals 10% more damage",
                Perks = {
                    FocusPower = 10
                }
            }, {
                Name = "CHAMBER",
                Title = "Tap the Chamber",
                Description = "Focus also reloads you, and keeps your Discharge. That reload doesn\'t prime Hair Trigger",
                NodeType = "Special",
                Perks = {
                    FocusReload = 1
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "ARC",
                    Title = "Overcharge",
                    Description = "Gaining Discharge while it\'s full gives you +10% critical chance and +20% critical damage this turn and the next.",
                    Passive = "StormOvercharge"
                },
                Upgrade = {
                    Name = "EYE",
                    Title = "Double Tap",
                    Description = "Twin Shot now generates 5 mana.",
                    Upgrade = "DoubleTap"
                }
            },
            {
                Passive = {
                    Name = "WARD",
                    Title = "Live Current",
                    Description = "When Live Wire\'s counter fires, you gain 1 Discharge.",
                    Passive = "LiveCurrent"
                },
                Upgrade = {
                    Name = "ARC",
                    Title = "Forked Arc",
                    Description = "Arc Round arcs to two enemies instead of one.",
                    Upgrade = "ForkedArc"
                }
            },
            {
                Passive = {
                    Name = "FOCUS",
                    Title = "Speedloader",
                    Description = "Your cylinder holds 8 rounds instead of 6.",
                    Passive = "Speedloader"
                },
                Upgrade = {
                    Name = "FLETCH",
                    Title = "Hammer Down",
                    Description = "Fan the Hammer also leaves your whole party Charged, like Live Wire. If any of those counters fires, you keep your Discharge through the reload.",
                    Upgrade = "HammerDown"
                }
            },
            {
                Passive = {
                    Name = "ARC",
                    Title = "Eye of the Storm",
                    Description = "Stormbringer\'s storm lasts 1 more turn.",
                    Passive = "EyeOfTheStorm"
                },
                Upgrade = {
                    Name = "ARC",
                    Title = "Thunderhead",
                    Description = "Thunderclap pushes enemies back two turns instead of one.",
                    Upgrade = "Thunderhead"
                }
            }
        }
    },
    Devourer = {
        Offense = { {
                Name = "STR",
                Title = "Strength",
                Description = "+1 Strength",
                Bonuses = {
                    Strength = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Hands",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "STR",
                Title = "Strength",
                Description = "+1 Strength",
                Bonuses = {
                    Strength = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Hands",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "FIST",
                Title = "Hard Knuckles",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "FIST",
                Title = "Hard Knuckles",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "WITCH",
                Title = "Witchfire",
                Description = "Witchburn you put on enemies deals 10% more damage",
                NodeType = "Special",
                Perks = {
                    WitchburnPower = 10
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "FAITH",
                Title = "Faith",
                Description = "+1 Faith",
                Bonuses = {
                    Faith = 1
                }
            }, {
                Name = "HP",
                Title = "Iron Gut",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "FAITH",
                Title = "Faith",
                Description = "+1 Faith",
                Bonuses = {
                    Faith = 1
                }
            }, {
                Name = "DEVOUT",
                Title = "Devout",
                Description = "+2% healing",
                Stats = {
                    Healing = 2
                }
            }, {
                Name = "DEVOUR",
                Title = "Hearthfire",
                Description = "Devour the Flame heals 10% more",
                NodeType = "Special",
                Perks = {
                    DevourHeal = 10
                }
            } },
        Tactics = { {
                Name = "MANA",
                Title = "Breather",
                Description = "Guarding restores 3 mana",
                Perks = {
                    GuardMana = 3
                }
            }, {
                Name = "POTION",
                Title = "Field Rations",
                Description = "Potions are 15% stronger",
                Perks = {
                    PotionPower = 15
                }
            }, {
                Name = "MEND",
                Title = "Catch Breath",
                Description = "Guarding heals 2% of your max health",
                Perks = {
                    GuardHeal = 2
                }
            }, {
                Name = "MANA",
                Title = "Breather",
                Description = "Guarding restores 3 mana",
                Perks = {
                    GuardMana = 3
                }
            }, {
                Name = "POTION",
                Title = "Packed Satchel",
                Description = "Start each run with a Healing Draught",
                Perks = {
                    StartingDraught = 1
                }
            }, {
                Name = "ASH",
                Title = "Fireproof",
                Description = "Your own Witchburn in Hexflame deals 15% less damage to you",
                NodeType = "Special",
                Perks = {
                    SelfBurnCut = 15
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "SMOULDER",
                    Title = "Smoulder",
                    Description = "Witchburn you put on enemies lasts 1 turn longer.",
                    Passive = "Smoulder"
                },
                Upgrade = {
                    Name = "SPARK",
                    Title = "First Spark",
                    Description = "Hex Jab adds 2 Witchburn instead of 1 to a target that isn\'t burning.",
                    Upgrade = "FirstSpark"
                }
            },
            {
                Passive = {
                    Name = "ASHEN",
                    Title = "Ashen Hide",
                    Description = "Kindle cuts the damage you take by 25% instead of 15%.",
                    Passive = "AshenHide"
                },
                Upgrade = {
                    Name = "WILDFIRE",
                    Title = "Wildfire",
                    Description = "Witchbrand leaps when its target already had 2 Witchburn instead of 3, and the leap adds 2.",
                    Upgrade = "Wildfire"
                }
            },
            {
                Passive = {
                    Name = "COALS",
                    Title = "Live Coals",
                    Description = "Devour the Flame leaves 1 Witchburn on each enemy it draws from.",
                    Passive = "LiveCoals"
                },
                Upgrade = {
                    Name = "BONFIRE",
                    Title = "Bonfire",
                    Description = "Pyre Sweep adds 2 Witchburn instead of 1 to enemies that are already burning.",
                    Upgrade = "Bonfire"
                }
            },
            {
                Passive = {
                    Name = "PYREWARD",
                    Title = "Pyrewarden",
                    Description = "In Hexflame, your self-burn stops climbing at 3 stacks instead of 5.",
                    Passive = "Pyrewarden"
                },
                Upgrade = {
                    Name = "BRIGHT",
                    Title = "Burn Bright",
                    Description = "Hexflame gives 8% more damage for each stack on you instead of 6%.",
                    Upgrade = "BurnBright"
                }
            }
        }
    },
    Paladin = {
        Offense = { {
                Name = "STR",
                Title = "Strength",
                Description = "+1 Strength",
                Bonuses = {
                    Strength = 1
                }
            }, {
                Name = "PHYS",
                Title = "Heavy Hands",
                Description = "+1% physical damage",
                Stats = {
                    PhysDamage = 1
                }
            }, {
                Name = "FAITH",
                Title = "Faith",
                Description = "+1 Faith",
                Bonuses = {
                    Faith = 1
                }
            }, {
                Name = "HOLY",
                Title = "Holy Fire",
                Description = "+1% holy damage",
                Stats = {
                    HolyDamage = 1
                }
            }, {
                Name = "LONGSWORD",
                Title = "Keen Edge",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "LONGSWORD",
                Title = "Keen Edge",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "ZEAL",
                Title = "Radiant Edge",
                Description = "Zeal\'s damage bonus is 25% instead of 20%",
                NodeType = "Special",
                Perks = {
                    ZealBonus = 5
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "BLOCK",
                Title = "Shield Arm",
                Description = "+1% block chance",
                Stats = {
                    BlockChance = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DEVOUT",
                Title = "Devout",
                Description = "+2% healing",
                Stats = {
                    Healing = 2
                }
            }, {
                Name = "SHELTER",
                Title = "Lightward",
                Description = "Steeled cuts 20% of the damage instead of 15%",
                NodeType = "Special",
                Perks = {
                    SteeledCut = 5
                }
            } },
        Tactics = { {
                Name = "MANA",
                Title = "Breather",
                Description = "Guarding restores 3 mana",
                Perks = {
                    GuardMana = 3
                }
            }, {
                Name = "MEND",
                Title = "Catch Breath",
                Description = "Guarding heals 2% of your max health",
                Perks = {
                    GuardHeal = 2
                }
            }, {
                Name = "POTION",
                Title = "Field Rations",
                Description = "Potions are 15% stronger",
                Perks = {
                    PotionPower = 15
                }
            }, {
                Name = "MANA",
                Title = "Breather",
                Description = "Guarding restores 3 mana",
                Perks = {
                    GuardMana = 3
                }
            }, {
                Name = "POTION",
                Title = "Packed Satchel",
                Description = "Start each run with a Healing Draught",
                Perks = {
                    StartingDraught = 1
                }
            }, {
                Name = "STEP",
                Title = "Measured Step",
                Description = "Guarding also flips your stance",
                NodeType = "Special",
                Perks = {
                    GuardFlip = 1
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "SWORN",
                    Title = "Sworn Shield",
                    Description = "Oath of Arms on an ally also gives it to you.",
                    Passive = "SwornShield"
                },
                Upgrade = {
                    Name = "SHELTERSMITE",
                    Title = "Smite from Shelter",
                    Description = "Smiting Blow deals 4 more when cast in Aegis.",
                    Upgrade = "SmiteFromShelter"
                }
            },
            {
                Passive = {
                    Name = "UNSHAKEN",
                    Title = "Unshaken",
                    Description = "Switching into Aegis makes you Steeled for 1 of your turns.",
                    Passive = "Unshaken"
                },
                Upgrade = {
                    Name = "TWINEDGE",
                    Title = "Twin Edge",
                    Description = "On a turn you switch stance, Hallowed Cut strikes twice for 60% each.",
                    Upgrade = "TwinEdge"
                }
            },
            {
                Passive = {
                    Name = "VANGUARD",
                    Title = "Vanguard",
                    Description = "After a switch, your next Rebuke or Smiting Blow costs no mana.",
                    Passive = "Vanguard"
                },
                Upgrade = {
                    Name = "BLAZING",
                    Title = "Blazing Sigil",
                    Description = "Consecrate heals and sets Holy Flame on every pulse, at 60% each, whatever your stance.",
                    Upgrade = "BlazingSigil"
                }
            },
            {
                Passive = {
                    Name = "BEARER",
                    Title = "Shieldbearer",
                    Description = "Once per fight, when you or an ally drops below 40% health, you switch to Aegis, paying out twice, and swear Oath of Arms over them, for free.",
                    Passive = "Shieldbearer"
                },
                Upgrade = {
                    Name = "MERCILESS",
                    Title = "Merciless",
                    Description = "Final Judgement\'s Zeal verdict kills a non-boss target under 20% health outright, and a kill gives back 15 mana.",
                    Upgrade = "Merciless"
                }
            }
        }
    },
    Soulwarden = {
        Offense = { {
                Name = "INT",
                Title = "Intelligence",
                Description = "+1 Intelligence",
                Bonuses = {
                    Intelligence = 1
                }
            }, {
                Name = "ARC",
                Title = "Spellcraft",
                Description = "+1% magic damage",
                Stats = {
                    MagicDamage = 1
                }
            }, {
                Name = "INT",
                Title = "Intelligence",
                Description = "+1 Intelligence",
                Bonuses = {
                    Intelligence = 1
                }
            }, {
                Name = "ARC",
                Title = "Spellcraft",
                Description = "+1% magic damage",
                Stats = {
                    MagicDamage = 1
                }
            }, {
                Name = "CRIT",
                Title = "Sharp Mind",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "CRIT",
                Title = "Sharp Mind",
                Description = "+2% critical damage",
                Stats = {
                    CritDamage = 2
                }
            }, {
                Name = "SOUL",
                Title = "Soul Edge",
                Description = "Your summons deal 10% more damage",
                NodeType = "Special",
                Perks = {
                    SummonDamage = 10
                }
            } },
        Defense = { {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DODGE",
                Title = "Blink Step",
                Description = "+1% dodge chance",
                Stats = {
                    DodgeChance = 1
                }
            }, {
                Name = "CON",
                Title = "Constitution",
                Description = "+1 Constitution",
                Bonuses = {
                    Constitution = 1
                }
            }, {
                Name = "HP",
                Title = "Hardy",
                Description = "+1 max health",
                Stats = {
                    MaxHealth = 1
                }
            }, {
                Name = "DODGE",
                Title = "Blink Step",
                Description = "+1% dodge chance",
                Stats = {
                    DodgeChance = 1
                }
            }, {
                Name = "THREAD",
                Title = "Grave Pull",
                Description = "When a summon falls, the enemy that broke it becomes Vulnerable for 1 turn",
                NodeType = "Special",
                Perks = {
                    GravePull = 1
                }
            } },
        Tactics = { {
                Name = "MANA",
                Title = "Breather",
                Description = "Guarding restores 3 mana",
                Perks = {
                    GuardMana = 3
                }
            }, {
                Name = "POTION",
                Title = "Field Rations",
                Description = "Potions are 15% stronger",
                Perks = {
                    PotionPower = 15
                }
            }, {
                Name = "MEND",
                Title = "Catch Breath",
                Description = "Guarding heals 2% of your max health",
                Perks = {
                    GuardHeal = 2
                }
            }, {
                Name = "MANA",
                Title = "Breather",
                Description = "Guarding restores 3 mana",
                Perks = {
                    GuardMana = 3
                }
            }, {
                Name = "POTION",
                Title = "Packed Satchel",
                Description = "Start each run with a Healing Draught",
                Perks = {
                    StartingDraught = 1
                }
            }, {
                Name = "RETURN",
                Title = "Quick Return",
                Description = "Once per fight, a fallen summon returns for free",
                NodeType = "Special",
                Perks = {
                    FreeReturn = 1
                }
            } },
        Milestones = {
            {
                Passive = {
                    Name = "TOWER",
                    Title = "Tower Shield",
                    Description = "Empowered, your Knight takes up a tower shield. Its share of Soul Force grows to 80% of your max health and it hits 20% softer, and Invoke makes it stand before the party: until your next turn the Knight takes 20% of each hit, then everyone takes 20% less, and enemies that hit them take 10% of that damage back as thorns.",
                    Passive = "SoulBulwark"
                },
                Upgrade = {
                    Name = "GREAT",
                    Title = "Greatsword",
                    Description = "Empowered, your Knight takes up a greatsword. Soul Slash deals 50% more and cleaves the enemies beside its target for half, and Invoke becomes a stab that rends the target\'s Soul Chains: 1.5 more damage per chain, then they detonate as Unburden. Its share of Soul Force shrinks to 50%.",
                    Upgrade = "SoulGreatsword"
                }
            },
            {
                Passive = {
                    Name = "TRAPPER",
                    Title = "Trapper",
                    Description = "Empowered, your Marksman carries a soul bola. Invoke throws it, tying the target to the nearest other enemy for 2 turns: Soul Chains and 25% of the damage they take pass between them. Its share of Soul Force grows to 50%. Its arrows hit 20% softer.",
                    Passive = "SoulTrapper"
                },
                Upgrade = {
                    Name = "HEAVYBOW",
                    Title = "Heavy Bow",
                    Description = "Empowered, your Marksman draws a heavy bow. Its arrows deal 50% more, but its share of Soul Force shrinks to 35%.",
                    Upgrade = "SoulHeavyBow"
                }
            },
            {
                Passive = {
                    Name = "MENDING",
                    Title = "Breaking Point",
                    Description = "When a summon\'s Soul Force breaks, it bursts for 25% of that summon\'s share as magic damage to every enemy.",
                    Passive = "BreakingPoint"
                },
                Upgrade = {
                    Name = "REAPER",
                    Title = "Reaper\'s Due",
                    Description = "Rend deals 2 per chain instead of 1.5, and 10% of the damage it deals restores your Soul Force.",
                    Upgrade = "ReapersDue"
                }
            },
            {
                Passive = {
                    Name = "BURDEN",
                    Title = "Shared Burden",
                    Description = "While both of your summons stand, you take 5% less damage.",
                    Passive = "SharedBurden"
                },
                Upgrade = {
                    Name = "LEGION",
                    Title = "Legion",
                    Description = "Ghastly Armament\'s order lasts 3 turns instead of 2, and its spear adds 2 chains.",
                    Upgrade = "Legion"
                }
            }
        }
    }
};
local v11 = { {
        Id = "I",
        Seal = 3,
        Runes = 50,
        Picks = { "Might", "Vigor" }
    }, {
        Id = "II",
        Seal = 5,
        Runes = 75,
        Picks = "Seconds"
    }, {
        Id = "III",
        Seal = 8,
        Runes = 120,
        Picks = "Augments"
    }, {
        Id = "IV",
        Seal = 10,
        Runes = 160,
        Picks = { "Ruin", "Iron" }
    }, {
        Id = "V",
        Seal = 15,
        Runes = 300,
        Picks = "Paths",
        Kind = "Path",
        Description = "+5% damage and +5% max health",
        HealthPercent = 5,
        Stats = {
            Damage = 5
        }
    }, {
        Id = "VI",
        Seal = 20,
        Runes = 450,
        Picks = "Passives",
        Description = "+8% damage and +8% max health",
        HealthPercent = 8,
        Stats = {
            Damage = 8
        }
    } };

if ExpansionGate.On() then
    table.insert(v11, {
        Id = "VII",
        Seal = 40,
        Runes = 550,
        Picks = "Seventh",
        Expansion = true
    });
    table.insert(v11, {
        Id = "VIII",
        Seal = 50,
        Runes = 800,
        Picks = "Eighth",
        Expansion = true
    });
    table.insert(v11, {
        Id = "IX",
        Seal = 60,
        Runes = 1100,
        Picks = "Ninth",
        Expansion = true,
        Description = "+6% damage and +6% max health",
        HealthPercent = 6,
        Stats = {
            Damage = 6
        }
    });

    for i, v in { 5, 10, 15, 20, 25, 30 } do
        v11[i].Seal = v;
    end;
end;

v10.Mistwalker = {
    Offense = { {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Bonuses = {
                Dexterity = 1
            }
        }, {
            Name = "FLETCH",
            Title = "Fine Point",
            Description = "+1% physical damage",
            Stats = {
                PhysDamage = 1
            }
        }, {
            Name = "DEX",
            Title = "Dexterity",
            Description = "+1 Dexterity",
            Bonuses = {
                Dexterity = 1
            }
        }, {
            Name = "CRIT",
            Title = "Measured",
            Description = "+1% critical chance",
            Stats = {
                CritChance = 1
            }
        }, {
            Name = "EYE",
            Title = "Keen Eye",
            Description = "+2% critical damage",
            Stats = {
                CritDamage = 2
            }
        }, {
            Name = "EYE",
            Title = "Keen Eye",
            Description = "+2% critical damage",
            Stats = {
                CritDamage = 2
            }
        }, {
            Name = "EYE",
            Title = "Steel in the Fog",
            Description = "Veil of Blades gives critical damage equal to 120% of your dodge chance instead of 100%",
            NodeType = "Special",
            Perks = {
                VeilBoost = 20
            }
        } },
    Defense = { {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Bonuses = {
                Constitution = 1
            }
        }, {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Stats = {
                MaxHealth = 1
            }
        }, {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Stats = {
                DodgeChance = 1
            }
        }, {
            Name = "CON",
            Title = "Constitution",
            Description = "+1 Constitution",
            Bonuses = {
                Constitution = 1
            }
        }, {
            Name = "HP",
            Title = "Hardy",
            Description = "+1 max health",
            Stats = {
                MaxHealth = 1
            }
        }, {
            Name = "DODGE",
            Title = "Light Step",
            Description = "+1% dodge chance",
            Stats = {
                DodgeChance = 1
            }
        }, {
            Name = "WARD",
            Title = "Mistskin",
            Description = "While the field is at Thick Fog or higher, you take 10% less damage",
            NodeType = "Special",
            Perks = {
                MistSkin = 10
            }
        } },
    Tactics = { {
            Name = "MANA",
            Title = "Draw Breath",
            Description = "Focus restores 3 more mana",
            Perks = {
                FocusMana = 3
            }
        }, {
            Name = "DODGE",
            Title = "Quick Reflexes",
            Description = "+5 initiative",
            Stats = {
                InitiativeBonus = 5
            }
        }, {
            Name = "FOCUS",
            Title = "Take Aim",
            Description = "After you Focus, your next turn deals 10% more damage",
            Perks = {
                FocusPower = 10
            }
        }, {
            Name = "FOCUS",
            Title = "Steady Focus",
            Description = "While Focused you take 10% less extra damage",
            Perks = {
                FocusSteady = 10
            }
        }, {
            Name = "FOCUS",
            Title = "Take Aim",
            Description = "After you Focus, your next turn deals 10% more damage",
            Perks = {
                FocusPower = 10
            }
        }, {
            Name = "SHADE",
            Title = "Gather the Fog",
            Description = "Focus also gives you 15 Mist",
            NodeType = "Special",
            Perks = {
                FocusMist = 15
            }
        } },
    Milestones = {
        {
            Passive = {
                Name = "SHADE",
                Title = "Low Cloud",
                Description = "The Mist fades 4 at the end of your turn instead of 8.",
                Passive = "LowCloud"
            },
            Upgrade = {
                Name = "CRIT",
                Title = "Keen Mist",
                Description = "Your critical hits give you 4 Mist.",
                Upgrade = "KeenMist"
            }
        },
        {
            Passive = {
                Name = "EYE",
                Title = "Shared Veil",
                Description = "Your allies gain critical damage equal to half their dodge chance, a smaller Veil of Blades.",
                Passive = "SharedVeil"
            },
            Upgrade = {
                Name = "WARD",
                Title = "Ready Point",
                Description = "Riposte\'s stance holds 1 more counter, and its counter deals 10 instead of 8.",
                Upgrade = "ReadyPoint"
            }
        },
        {
            Passive = {
                Name = "DODGE",
                Title = "Wide Shroud",
                Description = "Shrouding costs 25 Mist instead of 40, and both swapped allies get +10% dodge chance while it lasts.",
                Passive = "WideShroud"
            },
            Upgrade = {
                Name = "FLETCH",
                Title = "Flurry of Steel",
                Description = "If a Flicker thrust crits, Flicker adds a fourth thrust.",
                Upgrade = "FlurryOfSteel"
            }
        },
        {
            Passive = {
                Name = "SHADE",
                Title = "Whiteout",
                Description = "At Whiteout the party also gets +10% critical chance, and the field\'s damage bonus is 24% instead of 16%.",
                Passive = "PaleWhiteout"
            },
            Upgrade = {
                Name = "EYE",
                Title = "Last Breath",
                Description = "Pale Requiem deals 0.45 per Mist instead of 0.35, and gives back 25 Mist if it kills.",
                Upgrade = "LastBreath"
            }
        }
    }
};

local function perpendicular(p12) -- Line: 1123
    return Vector2.new(-p12.Y, p12.X);
end;

local function addBranch(p13, p14, p15) -- Line: 1127
    -- upvalues: u1 (copy), u2 (copy), u4 (copy)
    local v16 = u1.Branches[p14];
    local v17 = u2[p14];
    local v18 = "Start";

    for i, v in ipairs(p15) do
        local v19 = v17 .. i;
        local table_clone_ret = table.clone(v);
        local v20 = 130 + (i - 1) * 92 + (table_clone_ret.NodeType == "Special" and 10 or 0);
        local v21 = table_clone_ret.NodeType == "Special" and 0 or (i % 2 == 0 and 12 or -12);
        table_clone_ret.Branch = p14;
        table_clone_ret.Icon = u4[table_clone_ret.Name];
        table_clone_ret.Dependencies = { v18 };
        local Direction = v16.Direction;
        table_clone_ret.Position = v16.Direction * v20 + Vector2.new(-Direction.Y, Direction.X) * v21;
        p13[v19] = table_clone_ret;
        v18 = v19;
    end;
end;

local function addMilestones(p22, p23) -- Line: 1145
    -- upvalues: u3 (copy), u1 (copy)
    for i, v in ipairs(p23) do
        local v24 = u3[i];
        local v25 = "T" .. i;
        local v26 = i;
        local v27 = v;

        for i2, v2 in pairs({
            Passive = "P",
            Upgrade = "U"
        }) do
            local table_clone_ret = table.clone(v27[i2]);
            local v28 = table_clone_ret[i2];
            table_clone_ret[i2] = nil;
            table_clone_ret.Grants = {
                [i2] = v28
            };
            table_clone_ret.Kind = i2;
            table_clone_ret.NodeType = "Milestone";
            table_clone_ret.Tier = v26;
            table_clone_ret.Choice = v25;
            table_clone_ret.RequiresSpent = u1.Tiers[v26];
            table_clone_ret.Dependencies = { "Start" };
            table_clone_ret.LineFrom = (v26 == 2 or v26 == 4) and ("T" .. v26 - 1 .. v2 or "Start") or "Start";
            table_clone_ret.Position = Vector2.new(i2 == "Passive" and -62 or 62, v24);
            p22[v25 .. v2] = table_clone_ret;
        end;
    end;
end;

local v29 = {
    Warrior = {
        Seconds = { "Keen", "Shield" },
        Paths = { {
                Id = "Bulwark",
                Title = "Oath of the Bulwark",
                Description = "When you block a hit, strike back for half the damage you blocked.",
                Passive = "OathBulwark",
                Tag = "BUILD PATH"
            }, {
                Id = "Warlord",
                Title = "Oath of the Warlord",
                Description = "Warrior\'s Spirit cries out a second time when a hit leaves you at a quarter health or less.",
                Tag = "BUILD PATH",
                IconPassive = "WarriorsSpirit",
                Perks = {
                    SpiritCharges = 1
                }
            } },
        Augments = { {
                Id = "UnyieldingCharge",
                Title = "Unyielding Charge",
                Description = "Charged Strike costs 10 mana and can\'t be dodged.",
                Upgrade = "UnyieldingCharge"
            }, {
                Id = "WideGuard",
                Title = "Wide Guard",
                Description = "Defensive Strike also hits a second enemy for half damage.",
                Upgrade = "WideGuard"
            } },
        Passives = { {
                Id = "Oathkeeper",
                Title = "Oathkeeper",
                Description = "Once per encounter, a hit worth more than a quarter of your max health deals half.",
                Passive = "Oathkeeper"
            }, {
                Id = "Onslaught",
                Title = "Onslaught",
                Description = "You deal 20% more damage to enemies above half health.",
                Passive = "Onslaught"
            } },
        Seventh = { {
                Id = "OathWall",
                Title = "Oath of the Wall",
                Description = "Enemies that hit you while you\'re Taunting are Sundered for 2 turns.",
                Passive = "OathWall",
                Tag = "GUARDIAN"
            }, {
                Id = "OathBlade",
                Title = "Oath of the Blade",
                Description = "+20% critical damage against Vulnerable enemies.",
                Passive = "OathBlade",
                Tag = "SLAYER"
            } },
        Eighth = { {
                Id = "OathAnvil",
                Title = "Oath of the Anvil",
                Description = "Hits you block while Taunting build 25% more Grit.",
                Passive = "OathAnvil",
                Tag = "GUARDIAN"
            }, {
                Id = "OathSlaughter",
                Title = "Oath of Slaughter",
                Description = "Each kill this fight gives you 5% more damage, up to 15%.",
                Passive = "OathSlaughter",
                Tag = "SLAYER"
            } },
        Ninth = { {
                Id = "OathIronWill",
                Title = "Oath of Iron Will",
                Description = "When Warrior\'s Spirit cries out, Defensive Strike is ready again.",
                Passive = "OathIronWill",
                Tag = "GUARDIAN"
            }, {
                Id = "OathEnding",
                Title = "Oath of Ending",
                Description = "Retribution\'s second slash always crits enemies below 40% health.",
                Passive = "OathEnding",
                Tag = "SLAYER"
            } }
    },
    Rogue = {
        Seconds = { {
                Id = "Blood",
                Title = "Blood Oath",
                Description = "Your Bleed deals 15% more damage",
                Tag = "CLASS OATH",
                Icon = "BLOOD",
                Perks = {
                    BleedPower = 15
                }
            }, {
                Id = "Shadow",
                Title = "Shadow Oath",
                Description = "+5% dodge chance",
                Icon = "DODGE",
                Stats = {
                    DodgeChance = 5
                }
            } },
        Paths = { {
                Id = "RedHand",
                Title = "Oath of the Red Hand",
                Description = "Your Bleed deals 30% more damage.",
                Tag = "BUILD PATH",
                IconPassive = "Hemorrhage",
                Perks = {
                    BleedPower = 30
                }
            }, {
                Id = "Ambush",
                Title = "Oath of the Ambush",
                Description = "Attacks you make from Stealth deal 30% more damage.",
                Passive = "OathAmbush",
                Tag = "BUILD PATH"
            } },
        Augments = { {
                Id = "VeilOfNight",
                Title = "Veil of Night",
                Description = "Stealth lasts 3 turns instead of 2 and clears one harmful effect from you when you enter it.",
                Upgrade = "VeilOfNight"
            }, {
                Id = "OpenVeins",
                Title = "Open Veins",
                Description = "Backstab deals 1.5 more damage for each stack of Bleed on the target.",
                Upgrade = "OpenVeins"
            } },
        Passives = { {
                Id = "Unseen",
                Title = "Unseen",
                Description = "When your attack finishes an enemy, you slip into Stealth until your next turn.",
                Passive = "Unseen"
            }, {
                Id = "RedTide",
                Title = "Red Tide",
                Description = "When a Bleeding enemy dies, its Bleed stacks pass to a random enemy still standing.",
                Passive = "RedTide"
            } },
        Seventh = { {
                Id = "OathWeepingWound",
                Title = "Oath of the Weeping Wound",
                Description = "Pin Pointed Strikes deals 5% more for each Bleed stack on the target.",
                Passive = "OathWeepingWound",
                Tag = "BLOODTRAIL"
            }, {
                Id = "OathQuietStep",
                Title = "Oath of the Quiet Step",
                Description = "Slipping into Stealth takes 1 turn off Thousand Cuts\' cooldown.",
                Passive = "OathQuietStep",
                Tag = "NIGHTBLADE"
            } },
        Eighth = { {
                Id = "OathCrimsonTally",
                Title = "Oath of the Crimson Tally",
                Description = "The first time each enemy reaches full Bleed in a fight, gain a Fan of Blades charge.",
                Passive = "OathCrimsonTally",
                Tag = "BLOODTRAIL"
            }, {
                Id = "OathHiddenEdge",
                Title = "Oath of the Hidden Edge",
                Description = "Your attacks from Stealth have +15% critical chance.",
                Passive = "OathHiddenEdge",
                Tag = "NIGHTBLADE"
            } },
        Ninth = { {
                Id = "OathDeluge",
                Title = "Oath of the Deluge",
                Description = "Your Bleed deals 2% more for each stack on the target.",
                Passive = "OathDeluge",
                Tag = "BLOODTRAIL"
            }, {
                Id = "OathAssassin",
                Title = "Oath of the Assassin",
                Description = "Thousand Cuts started from Stealth deals 20% more with every cut.",
                Passive = "OathAssassin",
                Tag = "NIGHTBLADE"
            } }
    },
    Brawler = {
        Seconds = { {
                Id = "Bell",
                Title = "Oath of the Bell",
                Description = "Start each fight with 1 Momentum",
                Tag = "CLASS OATH",
                Icon = "WARM",
                Perks = {
                    StartMomentum = 1
                }
            }, {
                Id = "Slip",
                Title = "Slip Oath",
                Description = "+5% dodge chance",
                Icon = "DODGE",
                Stats = {
                    DodgeChance = 5
                }
            } },
        Paths = { {
                Id = "Knockout",
                Title = "Oath of the Knockout",
                Description = "Moves that spend Momentum deal 5% more damage for each stack spent.",
                Passive = "OathKnockout",
                Tag = "BUILD PATH"
            }, {
                Id = "Counter",
                Title = "Oath of the Counter",
                Description = "Attacks you dodge or block build 1 more Momentum.",
                Passive = "OathCounter",
                Tag = "BUILD PATH"
            } },
        Augments = { {
                Id = "BellRinger",
                Title = "Bell Ringer",
                Description = "Haymaker Dazes when it spends 2 or more Momentum instead of 3, and the Daze lasts a turn longer.",
                Upgrade = "BellRinger"
            }, {
                Id = "LiverShot",
                Title = "Glass Jaw",
                Description = "Uppercut also leaves the target Vulnerable for 2 turns.",
                Upgrade = "LiverShot"
            } },
        Passives = { {
                Id = "UnbrokenRhythm",
                Title = "Unbroken Rhythm",
                Description = "You no longer lose Momentum when a turn ends without an attack.",
                Passive = "UnbrokenRhythm"
            }, {
                Id = "Heavyweight",
                Title = "Heavyweight",
                Description = "Each stack of Momentum gives you 4% more damage.",
                Passive = "Heavyweight"
            } },
        Seventh = { {
                Id = "OathCutman",
                Title = "Oath of the Cutman",
                Description = "When Slip Counter\'s counter lands, you heal 4% of your max health.",
                Passive = "OathCutman",
                Tag = "IRONJAW"
            }, {
                Id = "OathHaymaker",
                Title = "Oath of the Haymaker",
                Description = "A Haymaker that spends 5 or more Momentum gets +20% critical chance.",
                Passive = "OathHaymaker",
                Tag = "SLUGGER"
            } },
        Eighth = { {
                Id = "OathLongCount",
                Title = "Oath of the Long Count",
                Description = "Once per fight, when a hit drops you below a quarter of your health, you become Limitless through your next turn.",
                Passive = "OathLongCount",
                Tag = "IRONJAW"
            }, {
                Id = "OathBarrage",
                Title = "Oath of the Barrage",
                Description = "While you hold 4 or more Momentum, Jab gets +10% critical chance.",
                Passive = "OathBarrage",
                Tag = "SLUGGER"
            } },
        Ninth = { {
                Id = "OathUnbowed",
                Title = "Oath of the Unbowed",
                Description = "While you\'re Limitless, Slip Counter\'s counter strikes twice.",
                Passive = "OathUnbowed",
                Tag = "IRONJAW"
            }, {
                Id = "OathMainEvent",
                Title = "Oath of the Main Event",
                Description = "Uppercut on a Dazed target builds 2 more Momentum.",
                Passive = "OathMainEvent",
                Tag = "SLUGGER"
            } }
    },
    Wizard = {
        Seconds = { {
                Id = "Insight",
                Title = "Oath of Insight",
                Description = "+10 max mana",
                Icon = "MANA",
                Stats = {
                    MaxMana = 10
                }
            }, {
                Id = "Ward",
                Title = "Ward Oath",
                Description = "Wards you raise absorb 3 more damage",
                Tag = "CLASS OATH",
                Icon = "WARD",
                Perks = {
                    WardPower = 3
                }
            } },
        Paths = { {
                Id = "Rime",
                Title = "Oath of Rime",
                Description = "Enemies you Chill freeze one stack sooner.",
                Passive = "OathRime",
                Tag = "BUILD PATH"
            }, {
                Id = "Arcane",
                Title = "Oath of the Arcane",
                Description = "Your first Overcharge each fight is charged, as if you held 3 Arcane Charges.",
                Tag = "BUILD PATH",
                IconPassive = "Overcharge",
                Perks = {
                    StartCharge = 1
                }
            } },
        Augments = { {
                Id = "Permafrost",
                Title = "Permafrost",
                Description = "Blizzard strikes one extra time.",
                Upgrade = "Permafrost"
            }, {
                Id = "Resonance",
                Title = "Resonance",
                Description = "After an Overcharge, your mana regeneration is doubled on your next turn.",
                Upgrade = "Resonance"
            } },
        Passives = { {
                Id = "Shatter",
                Title = "Shatter",
                Description = "When a Frozen enemy shatters, the ice bursts and adds a stack of Chilled to every other enemy.",
                Passive = "Shatter"
            }, {
                Id = "LeyConduit",
                Title = "Ley Conduit",
                Description = "A charged Overcharge keeps 1 Arcane Charge.",
                Passive = "LeyConduit"
            } },
        Seventh = { {
                Id = "OathLingeringIce",
                Title = "Oath of Lingering Ice",
                Description = "When an enemy you Chilled thaws, it keeps a stack of Chilled.",
                Tag = "FROST",
                IconPassive = "Frostbite",
                Perks = {
                    ThawChill = 1
                }
            }, {
                Id = "OathLey",
                Title = "Oath of the Ley",
                Description = "Each Arcane Charge you hold raises your mana regeneration by 5%.",
                Tag = "ARCANE",
                IconPassive = "ArcaneAttunement",
                Perks = {
                    ChargeRegen = 5
                }
            } },
        Eighth = { {
                Id = "OathLongFreeze",
                Title = "Oath of the Long Freeze",
                Description = "Enemies you freeze stay Frozen 1 turn longer.",
                Tag = "FROST",
                IconPassive = "Frostbite",
                Perks = {
                    FreezeLength = 1
                }
            }, {
                Id = "OathAnnihilator",
                Title = "Oath of the Annihilator",
                Description = "Arcane Annihilation\'s cooldown is 1 turn shorter.",
                Upgrade = "OathAnnihilator",
                Tag = "ARCANE",
                IconAction = "ArcaneCataclysm"
            } },
        Ninth = { {
                Id = "OathFrozenThrone",
                Title = "Oath of the Frozen Throne",
                Description = "Your Chilled weakens enemies by 8% a stack instead of 6%.",
                Tag = "FROST",
                IconPassive = "Frostbite",
                Perks = {
                    ChillPower = 2
                }
            }, {
                Id = "OathInfinity",
                Title = "Oath of Infinity",
                Description = "Each Arcane Charge raises your magic damage half again as much.",
                Tag = "ARCANE",
                IconPassive = "ArcaneAttunement",
                Perks = {
                    ChargePower = 50
                }
            } }
    },
    Priest = {
        Seconds = { {
                Id = "Wrath",
                Title = "Oath of Wrath",
                Description = "+8% holy damage",
                Icon = "HOLY",
                Stats = {
                    HolyDamage = 8
                }
            }, {
                Id = "Mercy",
                Title = "Oath of Mercy",
                Description = "+8% healing",
                Icon = "DEVOUT",
                Stats = {
                    Healing = 8
                }
            } },
        Paths = { {
                Id = "Dawn",
                Title = "Oath of the Dawn",
                Description = "Afterglow wards up to 2 more from each heal.",
                Tag = "BUILD PATH",
                IconPassive = "Afterglow",
                Perks = {
                    AfterglowCap = 2
                }
            }, {
                Id = "Judgment",
                Title = "Oath of Judgment",
                Description = "Your holy damage is 25% stronger against Condemned enemies.",
                Passive = "OathJudgment",
                Tag = "BUILD PATH"
            } },
        Augments = { {
                Id = "WideMercy",
                Title = "Wide Mercy",
                Description = "Mend also heals the most wounded other ally for half as much.",
                Upgrade = "WideMercy"
            }, {
                Id = "BindingChains",
                Title = "Binding Chains",
                Description = "Condemn lasts a turn longer.",
                Upgrade = "BindingChains"
            } },
        Passives = { {
                Id = "ShiftingLight",
                Title = "Shifting Light",
                Description = "Changing aspect restores 5 mana.",
                Passive = "ShiftingLight"
            }, {
                Id = "UnbrokenFaith",
                Title = "Unbroken Faith",
                Description = "Mercy heals 25% and Wrath strikes for 35%, up from 15% and 25%.",
                Passive = "UnbrokenFaith"
            } },
        Seventh = { {
                Id = "OathPlenty",
                Title = "Oath of Plenty",
                Description = "You can hold 4 Blessings instead of 3, and each fight starts with 2.",
                Tag = "GRACE",
                IconAction = "Bless",
                Perks = {
                    BlessCap = 1,
                    BlessStart = 1
                }
            }, {
                Id = "OathBrand",
                Title = "Oath of the Brand",
                Description = "In Wrath, Condemn\'s chains strike back 30% of the damage they stored instead of 20%.",
                Tag = "JUDGMENT",
                IconAction = "CondemnWrath",
                Perks = {
                    CondemnShare = 0.1
                }
            } },
        Eighth = { {
                Id = "OathStillness",
                Title = "Oath of Stillness",
                Description = "Focusing gives you a Blessing.",
                Tag = "GRACE",
                IconAction = "Bless",
                Perks = {
                    FocusBlessing = 1
                }
            }, {
                Id = "OathPenance",
                Title = "Oath of Penance",
                Description = "Enemies you Condemn deal 10% less damage while they\'re Condemned.",
                Tag = "JUDGMENT",
                IconAction = "CondemnMercy",
                Perks = {
                    CondemnWeaken = 10
                }
            } },
        Ninth = { {
                Id = "OathDawnlight",
                Title = "Oath of Dawnlight",
                Description = "Dawnbreak keeps you Exalted 1 turn longer.",
                Tag = "GRACE",
                IconAction = "Dawnbreak",
                Perks = {
                    DawnTurns = 1
                }
            }, {
                Id = "OathZenith",
                Title = "Oath of the Zenith",
                Description = "In Wrath, your holy damage gets +15% critical chance against Condemned enemies.",
                Tag = "JUDGMENT",
                IconPassive = "MercyAndWrath",
                Perks = {
                    ZenithCrit = 15
                }
            } }
    },
    Ranger = {
        Seconds = { {
                Id = "Trapper",
                Title = "Trapper\'s Oath",
                Description = "Bear Trap deals 4 more damage",
                Tag = "CLASS OATH",
                Icon = "TRAP",
                Perks = {
                    TrapDamage = 4
                }
            }, {
                Id = "Fleet",
                Title = "Fleet Oath",
                Description = "+5% dodge chance",
                Icon = "DODGE",
                Stats = {
                    DodgeChance = 5
                }
            } },
        Paths = { {
                Id = "Hawk",
                Title = "Oath of the Hawk",
                Description = "Aimed Shot and Marked for Death deal 1 more damage for each Mark they spend.",
                Tag = "BUILD PATH",
                IconAction = "AimedShot",
                Perks = {
                    AimedPerMark = 1
                }
            }, {
                Id = "Thicket",
                Title = "Oath of the Thicket",
                Description = "Bear Trap costs 10 mana and its Trapped lasts a turn longer.",
                Upgrade = "OathThicket",
                Tag = "BUILD PATH"
            } },
        Augments = { {
                Id = "PiercingShot",
                Title = "Piercing Shot",
                Description = "Aimed Shot also hits an enemy beside the target for half damage.",
                Upgrade = "PiercingShot"
            }, {
                Id = "BarbedTrap",
                Title = "Barbed Trap",
                Description = "Bear Trap also leaves 2 stacks of Bleed.",
                Upgrade = "BarbedTrap"
            } },
        Passives = { {
                Id = "PatientHunter",
                Title = "Patient Hunter",
                Description = "Your Marks last 5 of the enemy\'s turns without a new one instead of 3.",
                Passive = "PatientHunter"
            }, {
                Id = "Deadeye",
                Title = "Deadeye",
                Description = "Every Headshot restores 15 mana.",
                Passive = "Deadeye"
            } },
        Seventh = { {
                Id = "OathBead",
                Title = "Oath of the Bead",
                Description = "Aimed Shot gets +10% crit chance on top of your usual chance against an enemy with full Marks.",
                Passive = "OathBead",
                Tag = "MARKSMAN"
            }, {
                Id = "OathSnare",
                Title = "Oath of the Snare",
                Description = "Bear Trap pushes its target back 1 more turn.",
                Upgrade = "OathSnare",
                Tag = "SKIRMISHER"
            } },
        Eighth = { {
                Id = "OathHuntsEnd",
                Title = "Oath of the Hunt\'s End",
                Description = "A Marked for Death Headshot leaves the target Vulnerable for 2 turns.",
                Upgrade = "OathHuntsEnd",
                Tag = "MARKSMAN"
            }, {
                Id = "OathSquall",
                Title = "Oath of the Squall",
                Description = "Arrow Rain restores 2 mana for each Mark it adds.",
                Upgrade = "OathSquall",
                Tag = "SKIRMISHER"
            } },
        Ninth = { {
                Id = "OathTalon",
                Title = "Oath of the Talon",
                Description = "Your shots get 4% more critical damage for each Mark on the target.",
                Passive = "OathTalon",
                Tag = "MARKSMAN"
            }, {
                Id = "OathQuiver",
                Title = "Oath of the Endless Quiver",
                Description = "Arrow Rain\'s cooldown is 1 turn shorter.",
                Upgrade = "OathQuiver",
                Tag = "SKIRMISHER"
            } }
    },
    Berserker = {
        Seconds = { {
                Id = "Embers",
                Title = "Oath of Embers",
                Description = "Start each fight with 15 Rage",
                Tag = "CLASS OATH",
                Icon = "RAGE",
                Perks = {
                    StartRage = 15
                }
            }, {
                Id = "Leech",
                Title = "Leech Oath",
                Description = "+3% lifesteal",
                Icon = "LEECH",
                Stats = {
                    Lifesteal = 3
                }
            } },
        Paths = { {
                Id = "Pyre",
                Title = "Oath of the Pyre",
                Description = "Bloodraged lasts 1 more turn.",
                Tag = "BUILD PATH",
                IconPassive = "Rage",
                Perks = {
                    BloodrageTurns = 1
                }
            }, {
                Id = "Cairn",
                Title = "Oath of the Cairn",
                Description = "Wrathfall needs 65 Rage instead of 75 and can\'t be blocked.",
                Upgrade = "OathCairn",
                Tag = "BUILD PATH"
            } },
        Augments = { {
                Id = "BloodPrice",
                Title = "Blood Price",
                Description = "Bloodthirst can be used short of Rage; the missing Rage is paid in health, 1% of your max health for every 2 Rage.",
                Upgrade = "BloodPrice"
            }, {
                Id = "Rupture",
                Title = "Rupture",
                Description = "Earthsplitter leaves every enemy it hits Sundered for 2 turns.",
                Upgrade = "Rupture"
            } },
        Passives = { {
                Id = "RedHarvest",
                Title = "Red Harvest",
                Description = "Each enemy you finish gives you 10% more damage for the rest of the fight, up to 30%.",
                Passive = "RedHarvest"
            }, {
                Id = "UndyingFury",
                Title = "Undying Fury",
                Description = "While you\'re below half health and Bloodraged, 45% of each hit you take becomes Blood Debt instead of 30%.",
                Passive = "UndyingFury"
            } },
        Seventh = { {
                Id = "OathScars",
                Title = "Oath of Scars",
                Description = "Each hit you take while Bloodraged gives you 2% more damage until it ends, up to 20%.",
                Passive = "OathScars",
                Tag = "BLOODBOUND"
            }, {
                Id = "OathComet",
                Title = "Oath of the Comet",
                Description = "At full Rage, Wrathfall gets +50% crit chance instead of +35%.",
                Upgrade = "OathComet",
                Tag = "WRATH"
            } },
        Eighth = { {
                Id = "OathOpenWound",
                Title = "Oath of the Open Wound",
                Description = "Bloodletting also clears your harmful effects.",
                Upgrade = "OathOpenWound",
                Tag = "BLOODBOUND"
            }, {
                Id = "OathFury",
                Title = "Oath of Fury",
                Description = "Your Rage builds up to 20 higher.",
                Tag = "WRATH",
                IconPassive = "Rage",
                Perks = {
                    RageCap = 20
                }
            } },
        Ninth = { {
                Id = "OathLastDrop",
                Title = "Oath of the Last Drop",
                Description = "Bloodthirst deals 1% more damage for every 1% of health you\'re missing, up to 40%.",
                Upgrade = "OathLastDrop",
                Tag = "BLOODBOUND"
            }, {
                Id = "OathFallingSky",
                Title = "Oath of the Falling Sky",
                Description = "Wrathfall\'s bonus counts every 3 Rage instead of 4.",
                Upgrade = "OathFallingSky",
                Tag = "WRATH"
            } }
    },
    Mistwalker = {
        Seconds = { {
                Id = "Fog",
                Title = "Oath of the Fog",
                Description = "Start each fight with 20 Mist",
                Tag = "CLASS OATH",
                Icon = "SHADE",
                Perks = {
                    StartMist = 20
                }
            }, {
                Id = "Duelist",
                Title = "Duelist\'s Oath",
                Description = "+5% critical chance",
                Icon = "CRIT",
                Stats = {
                    CritChance = 5
                }
            } },
        Paths = { {
                Id = "Pall",
                Title = "Oath of the Pall",
                Description = "The Mist\'s tiers come 10 Mist sooner: Haze at 15, Fog at 40, Thick Fog at 65, Whiteout at 90.",
                Tag = "BUILD PATH",
                IconAction = "Shroud",
                Perks = {
                    MistLead = 10
                }
            }, {
                Id = "Duel",
                Title = "Oath of the Duel",
                Description = "Lunge, Flicker and Pale Requiem deal 20% more to Haunted enemies.",
                Tag = "BUILD PATH",
                IconAction = "PaleRequiem",
                Perks = {
                    HauntedBonus = 20
                }
            } },
        Augments = { {
                Id = "LongShroud",
                Title = "Long Shroud",
                Description = "Shrouding lasts 3 of your turns instead of 2.",
                Upgrade = "LongShroud"
            }, {
                Id = "LingeringHaunt",
                Title = "Lingering Haunt",
                Description = "Haunt lasts 3 turns, and its wisp stabs for 4.",
                Upgrade = "LingeringHaunt"
            } },
        Passives = { {
                Id = "FogOfWar",
                Title = "Fog of War",
                Description = "While the field is at Thick Fog or higher, enemies deal 10% less damage.",
                Passive = "FogOfWar"
            }, {
                Id = "UnseenBlade",
                Title = "Unseen Blade",
                Description = "Your first hit after Enshrouded ends is a sure crit and deals 30% more.",
                Passive = "UnseenBlade"
            } },
        Seventh = { {
                Id = "OathHearthFog",
                Title = "Oath of the Hearth Fog",
                Description = "At the start of your turn, while the field is at Thick Fog or higher, every ally heals 3% of their max health.",
                Passive = "OathHearthFog",
                Tag = "FOGWARDEN"
            }, {
                Id = "OathSalle",
                Title = "Oath of the Salle",
                Description = "+20% critical damage while you hold Riposte\'s stance.",
                Passive = "OathSalle",
                Tag = "SWORDMASTER"
            } },
        Eighth = { {
                Id = "OathFogbound",
                Title = "Oath of the Fogbound",
                Description = "Haunt\'s cooldown is 1 turn shorter.",
                Upgrade = "OathFogbound",
                Tag = "FOGWARDEN"
            }, {
                Id = "OathRisingReply",
                Title = "Oath of the Rising Reply",
                Description = "Each Riposte counter in a stance deals 25% more than the one before it.",
                Passive = "OathRisingReply",
                Tag = "SWORDMASTER"
            } },
        Ninth = { {
                Id = "OathWhiteWall",
                Title = "Oath of the White Wall",
                Description = "The first time each fight the field reaches Whiteout, every ally is cleansed of one harmful effect.",
                Passive = "OathWhiteWall",
                Tag = "FOGWARDEN"
            }, {
                Id = "OathLastWord",
                Title = "Oath of the Last Word",
                Description = "Pale Requiem can spend up to 150 Mist.",
                Upgrade = "OathLastWord",
                Tag = "SWORDMASTER"
            } }
    },
    Stormslinger = {
        Seconds = { {
                Id = "Thunder",
                Title = "Oath of Thunder",
                Description = "Your storm lightning deals 20% more damage",
                Tag = "CLASS OATH",
                Icon = "STORMCLOUD",
                Perks = {
                    StormPower = 20
                }
            }, {
                Id = "Quickdraw",
                Title = "Quickdraw Oath",
                Description = "+5% critical chance",
                Icon = "EYE",
                Stats = {
                    CritChance = 5
                }
            } },
        Paths = { {
                Id = "Gun",
                Title = "Oath of the Gun",
                Description = "Twin Shot and Fan the Hammer deal 1 more magic damage with every shot.",
                Tag = "BUILD PATH",
                IconAction = "FanTheHammer",
                Perks = {
                    GunMagic = 1
                }
            }, {
                Id = "Tempest",
                Title = "Oath of the Tempest",
                Description = "Stormbringer costs 20 mana instead of 30, and its cooldown is 3 instead of 4.",
                Upgrade = "OathTempest",
                Tag = "BUILD PATH",
                IconAction = "Stormbringer"
            } },
        Augments = { {
                Id = "GroundingWire",
                Title = "Grounding Wire",
                Description = "Live Wire\'s counter also leaves the attacker Shocked.",
                Upgrade = "GroundingWire"
            }, {
                Id = "Ricochet",
                Title = "Ricochet",
                Description = "Twin Shot\'s second shot goes to an enemy you haven\'t hit yet, if there is one.",
                Upgrade = "Ricochet"
            } },
        Passives = { {
                Id = "LastSpark",
                Title = "Last Spark",
                Description = "When you lose your Discharge, a random enemy takes 1 magic damage for each stack lost.",
                Passive = "LastSpark"
            }, {
                Id = "Bounty",
                Title = "Bounty",
                Description = "Your kills outside the storm give 1 Discharge.",
                Passive = "Bounty"
            } },
        Seventh = { {
                Id = "OathDraw",
                Title = "Oath of the Draw",
                Description = "When you start Twin Shot with 3 or fewer rounds, it fires a third shot.",
                Upgrade = "OathDraw",
                Tag = "GUNSLINGER"
            }, {
                Id = "OathEndlessSky",
                Title = "Oath of the Endless Sky",
                Description = "In the storm, Thunderstrike can be recast at 4 Discharge instead of 5.",
                Upgrade = "OathEndlessSky",
                Tag = "STORMCALLER"
            } },
        Eighth = { {
                Id = "OathSmokingBarrel",
                Title = "Oath of the Smoking Barrel",
                Description = "Fan the Hammer\'s cooldown is 1 turn shorter.",
                Upgrade = "OathSmokingBarrel",
                Tag = "GUNSLINGER"
            }, {
                Id = "OathLiveLine",
                Title = "Oath of the Live Line",
                Description = "Live Wire costs no mana.",
                Upgrade = "OathLiveLine",
                Tag = "STORMCALLER"
            } },
        Ninth = { {
                Id = "OathIronSights",
                Title = "Oath of the Iron Sights",
                Description = "At 3 or more Discharge, Twin Shot and Fan the Hammer get +10% crit chance on top of your usual chance.",
                Passive = "OathIronSights",
                Tag = "GUNSLINGER"
            }, {
                Id = "OathStormKing",
                Title = "Oath of the Storm King",
                Description = "Your storm lightning can crit.",
                Passive = "OathStormKing",
                Tag = "STORMCALLER"
            } }
    },
    Devourer = {
        Seconds = { {
                Id = "Coven",
                Title = "Oath of the Coven",
                Description = "Witchburn you put on enemies deals 10% more damage",
                Tag = "CLASS OATH",
                Icon = "WITCH",
                Perks = {
                    WitchburnPower = 10
                }
            }, {
                Id = "Ash",
                Title = "Ash Oath",
                Description = "Enemies with your Witchburn deal 5% less damage",
                Icon = "ASH",
                Perks = {
                    BurnWeaken = 5
                }
            } },
        Paths = { {
                Id = "Hearth",
                Title = "Oath of the Hearth",
                Description = "Devour the Flame heals 15% more.",
                Tag = "BUILD PATH",
                IconAction = "DevourTheFlame",
                Perks = {
                    DevourHeal = 15
                }
            }, {
                Id = "Witchfire",
                Title = "Oath of the Witchfire",
                Description = "Hexflame costs 20 mana instead of 30, and its cooldown after you Devour is 3 turns instead of 4.",
                Upgrade = "OathWitchfire",
                Tag = "BUILD PATH"
            } },
        Augments = { {
                Id = "Backdraft",
                Title = "Backdraft",
                Description = "Kindle also adds 1 Witchburn to every enemy.",
                Upgrade = "Backdraft"
            }, {
                Id = "Cinderfall",
                Title = "Cinderfall",
                Description = "Pyre Sweep deals 1 more damage to each enemy for every Witchburn already on it.",
                Upgrade = "Cinderfall"
            } },
        Passives = { {
                Id = "Cinderskin",
                Title = "Cinderskin",
                Description = "You take 3% less damage for each burning enemy, up to 12%.",
                Passive = "Cinderskin"
            }, {
                Id = "PyreHeart",
                Title = "Pyre Heart",
                Description = "When an enemy dies with your Witchburn on it, you heal 1 for each stack.",
                Passive = "PyreHeart"
            } },
        Seventh = { {
                Id = "OathCoal",
                Title = "Oath of the Coal",
                Description = "When Devour the Flame draws 8 or more Witchburn, your longest cooldown other than Hexflame is 1 turn shorter.",
                Passive = "OathCoal",
                Tag = "HEARTHWARD"
            }, {
                Id = "OathSpark",
                Title = "Oath of the Spark",
                Description = "Hex Jab gets +15% critical chance against enemies with 3 or more Witchburn.",
                Passive = "OathSpark",
                Tag = "INFERNO"
            } },
        Eighth = { {
                Id = "OathCinderWall",
                Title = "Oath of the Cinder Wall",
                Description = "In Hexflame, enemy hits deal 10% less damage to you.",
                Passive = "OathCinderWall",
                Tag = "HEARTHWARD"
            }, {
                Id = "OathBlaze",
                Title = "Oath of the Blaze",
                Description = "Each enemy that dies with your Witchburn on it gives you 4% more damage for the rest of the fight, up to 20%.",
                Passive = "OathBlaze",
                Tag = "INFERNO"
            } },
        Ninth = { {
                Id = "OathUndyingHearth",
                Title = "Oath of the Undying Hearth",
                Description = "When Ember Hunger saves you, it also wards you for 15% of your max health.",
                Passive = "OathUndyingHearth",
                Tag = "HEARTHWARD"
            }, {
                Id = "OathBlackFlame",
                Title = "Oath of the Black Flame",
                Description = "Your Witchburn deals 20% more to enemies at their Witchburn cap.",
                Passive = "OathBlackFlame",
                Tag = "INFERNO"
            } }
    },
    Paladin = {
        Seconds = { {
                Id = "Sun",
                Title = "Sun Oath",
                Description = "Your charged hit deals 40% more instead of 25%",
                Tag = "CLASS OATH",
                Icon = "TEMPER",
                Perks = {
                    ZealousBonus = 15
                }
            }, {
                Id = "Ward",
                Title = "Hearth Oath",
                Description = "The heal when you turn to Aegis is 50% stronger",
                Icon = "MEND",
                Perks = {
                    TemperHeal = 50
                }
            } },
        Paths = { {
                Id = "Sentinel",
                Title = "Oath of the Sentinel",
                Description = "Consecrate lasts 2 turns longer and pulses once when cast.",
                Upgrade = "OathSentinel",
                Tag = "BUILD PATH",
                IconAction = "Consecrate"
            }, {
                Id = "Crusade",
                Title = "Oath of the Crusade",
                Description = "Final Judgement costs 30 mana instead of 35, and its cooldown is 3 instead of 4.",
                Upgrade = "OathCrusade",
                Tag = "BUILD PATH",
                IconAction = "FinalJudgement"
            } },
        Augments = { {
                Id = "HallowedCharge",
                Title = "Hallowed Rebuke",
                Description = "Rebuke cast from Zeal also leaves the target Vulnerable for 2 turns.",
                Upgrade = "HallowedCharge"
            }, {
                Id = "RighteousArc",
                Title = "Righteous Arc",
                Description = "Smiting Blow also hits each enemy beside the target for half damage.",
                Upgrade = "RighteousArc"
            } },
        Passives = { {
                Id = "Dawnguard",
                Title = "Dawnguard",
                Description = "Turning to Aegis clears one harmful effect from you and one from the most wounded ally.",
                Passive = "Dawnguard"
            }, {
                Id = "Sunfall",
                Title = "Sunfall",
                Description = "Zeal\'s damage bonus also splashes half to each enemy beside the target.",
                Passive = "Sunfall"
            } },
        Seventh = { {
                Id = "OathKeep",
                Title = "Oath of the Keep",
                Description = "When you start Taunting, you\'re Warded for 6% of your max health.",
                Tag = "HAVEN",
                IconAction = "OathOfArms",
                Perks = {
                    TauntWard = 6
                }
            }, {
                Id = "OathLance",
                Title = "Oath of the Lance",
                Description = "Smiting Blow deals 3 more when cast in Zeal.",
                Tag = "CRUSADER",
                IconAction = "SmitingBlow",
                Perks = {
                    LanceBonus = 3
                }
            } },
        Eighth = { {
                Id = "OathRefuge",
                Title = "Oath of Refuge",
                Description = "When you turn to Aegis and its heal lands on an ally, you\'re healed for half as much too.",
                Tag = "HAVEN",
                IconPassive = "AegisAndZeal",
                Perks = {
                    RefugeShare = 50
                }
            }, {
                Id = "OathTorch",
                Title = "Oath of the Torch",
                Description = "Holy Flame you set deals 25% more damage.",
                Tag = "CRUSADER",
                IconAction = "Consecrate",
                Perks = {
                    FlamePower = 25
                }
            } },
        Ninth = { {
                Id = "OathLongWatch",
                Title = "Oath of the Long Watch",
                Description = "Your Taunting lasts a round longer.",
                Tag = "HAVEN",
                IconAction = "Rebuke",
                Perks = {
                    TauntTurns = 1
                }
            }, {
                Id = "OathDawnblade",
                Title = "Oath of the Dawnblade",
                Description = "Hallowed Cut\'s holy damage in Zeal is doubled.",
                Tag = "CRUSADER",
                IconAction = "HallowedCut",
                Perks = {
                    DawnbladeHoly = 100
                }
            } }
    },
    Soulwarden = {
        Seconds = { {
                Id = "Lantern",
                Title = "Oath of the Lantern",
                Description = "Your summons deal 10% more damage",
                Tag = "CLASS OATH",
                Icon = "SOUL",
                Perks = {
                    SummonDamage = 10
                }
            }, {
                Id = "Thread",
                Title = "Oath of the Thread",
                Description = "Your Soul Force is 15% larger",
                Icon = "THREAD",
                Perks = {
                    ThreadSize = 15
                }
            } },
        Paths = { {
                Id = "Grave",
                Title = "Oath of the Grave",
                Description = "Grave Union lasts 1 more turn.",
                Upgrade = "OathGrave",
                Tag = "BUILD PATH",
                IconAction = "GraveUnion"
            }, {
                Id = "Vigil",
                Title = "Oath of the Vigil",
                Description = "Empower lasts 3 of your turns instead of 2.",
                Upgrade = "OathVigil",
                Tag = "BUILD PATH",
                IconAction = "Empower"
            } },
        Augments = { {
                Id = "HeavyChains",
                Title = "Heavy Chains",
                Description = "When both summons strike on Ghastly Assault\'s command, it adds 2 chains instead of 1.",
                Upgrade = "HeavyChains"
            }, {
                Id = "SwiftReturn",
                Title = "Swift Return",
                Description = "A fallen summon returns 1 turn sooner.",
                Upgrade = "SwiftReturn"
            } },
        Passives = { {
                Id = "SoulHarvest",
                Title = "Soul Harvest",
                Description = "When an enemy with your Soul Chains dies, you gain 5 mana for each chain.",
                Passive = "SoulHarvest"
            }, {
                Id = "GraveWard",
                Title = "Grave Ward",
                Description = "When one of your summons falls, you gain a ward worth 20% of your max health.",
                Passive = "GraveWard"
            } },
        Seventh = { {
                Id = "OathPall",
                Title = "Oath of the Pall",
                Description = "Your dead restore 5% of their Soul Force at the start of each of your turns.",
                Tag = "GRAVECALLER",
                IconPassive = "BoundDead",
                Perks = {
                    PallMend = 5
                }
            }, {
                Id = "OathReaping",
                Title = "Oath of Reaping",
                Description = "Rend deals 25% more to enemies below half health.",
                Upgrade = "OathReaping",
                Tag = "JAILER",
                IconAction = "Unburden"
            } },
        Eighth = { {
                Id = "OathHush",
                Title = "Oath of the Hush",
                Description = "While Grave Union is up, you take 10% less damage.",
                Tag = "GRAVECALLER",
                IconAction = "GraveUnion",
                Perks = {
                    ScapeGuard = 10
                }
            }, {
                Id = "OathSpear",
                Title = "Oath of the Spear",
                Description = "Ghastly Armament\'s spear deals 50% more.",
                Upgrade = "OathSpear",
                Tag = "JAILER",
                IconAction = "GhastlyArmament"
            } },
        Ninth = { {
                Id = "OathWake",
                Title = "Oath of the Wake",
                Description = "Every fight starts with both of your dead Empowered for 1 of your turns.",
                Tag = "GRAVECALLER",
                IconAction = "Empower",
                Perks = {
                    WakeEmpower = 1
                }
            }, {
                Id = "OathOssuary",
                Title = "Oath of the Ossuary",
                Description = "Rend deals 0.5 more per chain.",
                Upgrade = "OathOssuary",
                Tag = "JAILER",
                IconAction = "Unburden"
            } }
    }
};
local v30 = {
    Might = {
        Title = "Oath of Might",
        Description = "+3% damage",
        Stats = {
            Damage = 3
        }
    },
    Vigor = {
        Title = "Oath of Vigor",
        Description = "+3% max health",
        HealthPercent = 3
    },
    Keen = {
        Title = "Keen Oath",
        Description = "+5% critical chance",
        Stats = {
            CritChance = 5
        }
    },
    Shield = {
        Title = "Shield Oath",
        Description = "+5% block chance",
        Stats = {
            BlockChance = 5
        }
    },
    Ruin = {
        Title = "Oath of Ruin",
        Description = "+6% damage",
        Stats = {
            Damage = 6
        }
    },
    Iron = {
        Title = "Oath of Iron",
        Description = "+6% max health",
        HealthPercent = 6
    }
};

for i, v in pairs(v10) do
    local v31 = {
        Start = {
            Name = "Start",
            Description = "Every path starts here.",
            Title = i,
            Position = Vector2.zero
        }
    };
    addBranch(v31, "Offense", v.Offense);
    addBranch(v31, "Defense", v.Defense);
    addBranch(v31, "Rhythm", (rhythmFor(i)));
    addBranch(v31, "Provisions", v.Tactics);
    addMilestones(v31, v.Milestones);
    u1[i] = v31;
end;

local v32 = {
    Warrior = require(script:WaitForChild("WarriorWeb")),
    Berserker = require(script:WaitForChild("BerserkerWeb")),
    Wizard = require(script:WaitForChild("WizardWeb")),
    Rogue = require(script:WaitForChild("RogueWeb")),
    Mistwalker = require(script:WaitForChild("MistwalkerWeb")),
    Ranger = require(script:WaitForChild("RangerWeb")),
    Stormslinger = require(script:WaitForChild("StormslingerWeb")),
    Brawler = require(script:WaitForChild("BrawlerWeb")),
    Devourer = require(script:WaitForChild("DevourerWeb")),
    Priest = require(script:WaitForChild("PriestWeb")),
    Paladin = require(script:WaitForChild("PaladinWeb")),
    Soulwarden = require(script:WaitForChild("SoulwardenWeb"))
};

local function webSide(p33) -- Line: 1194
    return p33.NodeType ~= "Keystone" and p33.Side or nil;
end;

u1.WebTrees = {};
u1.WebSides = {};
u1.BonusLevels = {};

if ExpansionGate.On() then
    u1.CapSteps = { {
            Seal = 40,
            Cap = 34
        }, {
            Seal = 50,
            Cap = 37
        }, {
            Seal = 60,
            Cap = 40
        } };
    u1.BonusLevels = { 33, 35, 37, 40 };
    u1.GrindFrom = u1.MaxLevel + 6;
    u1.MaxCap = 40;
    u1.Branches.Slayer = {
        Title = "Slayer",
        Direction = Vector2.new(-0.7, -0.7)
    };
    u1.Branches.Guardian = {
        Title = "Guardian",
        Direction = Vector2.new(0.7, -0.3)
    };
    u1.Branches.Core = {
        Title = "Core",
        Direction = Vector2.new(0, 1)
    };
    u1.Branches.Wrath = {
        Title = "Wrath",
        Direction = Vector2.new(-0.7, -0.7)
    };
    u1.Branches.Bloodbound = {
        Title = "Bloodbound",
        Direction = Vector2.new(0.7, -0.3)
    };
    u1.Branches.Marksman = {
        Title = "Marksman",
        Direction = Vector2.new(-0.7, -0.7)
    };
    u1.Branches.Skirmisher = {
        Title = "Skirmisher",
        Direction = Vector2.new(0.7, -0.3)
    };
    u1.Branches.Gunslinger = {
        Title = "Gunslinger",
        Direction = Vector2.new(-0.7, -0.7)
    };
    u1.Branches.Stormcaller = {
        Title = "Stormcaller",
        Direction = Vector2.new(0.7, -0.3)
    };
    u1.Branches.Grace = {
        Title = "Grace",
        Direction = Vector2.new(0.7, -0.3)
    };
    u1.Branches.Judgment = {
        Title = "Judgment",
        Direction = Vector2.new(-0.7, -0.7)
    };
    u1.Branches.Inferno = {
        Title = "Inferno",
        Direction = Vector2.new(-0.7, -0.7)
    };
    u1.Branches.Hearthward = {
        Title = "Hearthward",
        Direction = Vector2.new(0.7, -0.3)
    };
    u1.Branches.Slugger = {
        Title = "Slugger",
        Direction = Vector2.new(-0.7, -0.7)
    };
    u1.Branches.Ironjaw = {
        Title = "Ironjaw",
        Direction = Vector2.new(0.7, -0.3)
    };
    u1.Branches.Haven = {
        Title = "Haven",
        Direction = Vector2.new(0.7, -0.3)
    };
    u1.Branches.Crusader = {
        Title = "Crusader",
        Direction = Vector2.new(-0.7, -0.7)
    };

    for i, v in v32 do
        local v34 = {
            Start = {
                Name = "Start",
                Description = "Every path starts here.",
                Title = i,
                Position = Vector2.zero,
                Links = v.StartLinks
            }
        };
        local v35 = v;
        local v36 = i;

        for i2, v2 in v.Nodes do
            local table_clone_ret = table.clone(v2);
            table_clone_ret.Icon = u4[table_clone_ret.Name];
            table_clone_ret.Dependencies = { "Start" };
            table_clone_ret.Branch = table_clone_ret.Side;

            if table_clone_ret.Grants then
                table_clone_ret.Kind = table_clone_ret.Grants.Upgrade and "Upgrade" or "Passive";
            end;

            v34[i2] = table_clone_ret;
        end;

        u1[v36] = v34;
        u1.WebTrees[v36] = true;
        u1.WebSides[v36] = v35.Sides;

        for i2, v2 in v35.Sides or {} do
            u1.Branches[v2] = u1.Branches[v2] or {
                Title = v2,
                Direction = i2 == 1 and Vector2.new(-0.7, -0.7) or Vector2.new(0.7, -0.3)
            };
        end;
    end;
end;

function u1.IsWeb(p37) -- Line: 1246
    -- upvalues: u1 (copy)
    return u1.WebTrees[p37] == true;
end;

function u1.SidePoints(p38, p39, p40) -- Line: 1250
    -- upvalues: u1 (copy)
    local v41 = u1[p38];
    local v42 = 0;

    for i, v in p39 or {} do
        local v43;

        if v then
            if v41 then
                v43 = v41[i];
            else
                v43 = v41;
            end;
        else
            v43 = v;
        end;

        if type(v43) == "table" and v43.Dependencies then
            local v44;

            if v43.NodeType == "Keystone" then
                v44 = nil;
            else
                v44 = v43.Side or nil;
            end;

            if v44 == p40 then
                v42 = v42 + 1;
            end;
        end;
    end;

    return v42;
end;

function u1.Connected(p45, p46) -- Line: 1262
    -- upvalues: u1 (copy)
    local v47 = u1[p45];
    local v48 = { "Start" };
    local v49 = {
        Start = true
    };

    while #v48 > 0 do
        local table_remove_ret = table.remove(v48);

        for _, v in v47[table_remove_ret] and (v47[table_remove_ret].Links or {}) or {} do
            if not v49[v] and p46[v] then
                v49[v] = true;
                table.insert(v48, v);
            end;
        end;
    end;

    for i, v in p46 do
        if v and not v49[i] then
            return false;
        end;
    end;

    return true;
end;

u1.Oaths = {};
u1.OathSeals = {};

for _, v in v11 do
    table.insert(u1.OathSeals, v.Seal);
end;

u1.MaxCap = u1.CapSteps and u1.MaxCap or u1.MaxLevel + #v11;

for i in pairs(v10) do
    local v50 = v29[i] or {};
    local v51 = {};

    for _, v in v11 do
        local v52 = #v51 + 1;
        local v53 = v.Expansion and not v50[v.Picks];
        local v54 = {
            Id = v.Id,
            Order = v52,
            Seal = v.Seal,
            Runes = v.Runes,
            Kind = v.Kind
        };
        v54.Description = v.Description and v.Description .. " at Dread " .. v.Seal .. "+";
        v54.Stats = v.Stats;
        v54.HealthPercent = v.HealthPercent;
        v54.Picks = {};

        if type(v.Picks) == "string" then
            for _, v2 in v50[v.Picks] or {} do
                local v55;

                if type(v2) == "string" then
                    v55 = table.clone(v30[v2]);
                    v55.Id = v2;
                else
                    v55 = table.clone(v2);
                end;

                if type(v55.Icon) == "string" and u4[v55.Icon] then
                    v55.Icon = u4[v55.Icon];
                    v55.IconPixel = true;
                end;

                table.insert(v54.Picks, v55);
            end;
        else
            for _, v2 in v.Picks do
                local table_clone_ret = table.clone(v30[v2]);
                table_clone_ret.Id = v2;
                table.insert(v54.Picks, table_clone_ret);
            end;
        end;

        if not v53 then
            v51[v52] = v54;
        end;
    end;

    u1.Oaths[i] = v51;
end;

function u1.XPForLevel(p56) -- Line: 1325
    -- upvalues: u1 (copy)
    local v57 = u1.GrindFrom or u1.MaxCap;

    if v57 < p56 then
        return math.floor(u1.GrindBase * u1.GrindJump * u1.GrindGrowth ^ (p56 - v57 - 1) / 50 + 0.5) * 50;
    end;

    local v58 = u1.BaseXP * u1.LevelGrowth ^ (math.min(p56, u1.MaxLevel) - 1);

    if u1.MaxLevel < p56 then
        v58 = v58 * u1.PostCapGrowth ^ (p56 - u1.MaxLevel);
    end;

    return math.floor(v58 / 50 + 0.5) * 50;
end;

function u1.LevelCap(p59) -- Line: 1338
    -- upvalues: u1 (copy)
    local MaxLevel = u1.MaxLevel;

    for i, v in u1.OathSeals do
        if v <= (p59 or 0) and (not u1.CapSteps or i <= 6) then
            MaxLevel = MaxLevel + 1;
        end;
    end;

    for _, v in u1.CapSteps or {} do
        if (p59 or 0) >= v.Seal then
            MaxLevel = math.max(MaxLevel, v.Cap);
        end;
    end;

    return u1.MaxCap <= MaxLevel and (1 / 0) or MaxLevel;
end;

function u1.PointLevel(p60) -- Line: 1356
    -- upvalues: u1 (copy)
    local math_min_ret = math.min(p60 or 0, u1.MaxCap);

    for _, v in u1.BonusLevels do
        if v <= (p60 or 0) then
            math_min_ret = math_min_ret + 1;
        end;
    end;

    return math_min_ret;
end;

function u1.CapSeals() -- Line: 1366
    -- upvalues: u1 (copy)
    local table_clone_ret = table.clone(u1.OathSeals);

    for _, v in u1.CapSteps or {} do
        if not table.find(table_clone_ret, v.Seal) then
            table.insert(table_clone_ret, v.Seal);
        end;
    end;

    table.sort(table_clone_ret);

    return table_clone_ret;
end;

function u1.NextCapSeal(p61) -- Line: 1377
    -- upvalues: u1 (copy)
    for _, v in u1.CapSeals() do
        if (p61 or 0) < v then
            return v;
        end;
    end;

    return nil;
end;

function u1.GetOathSlot(p62, p63) -- Line: 1386
    -- upvalues: u1 (copy)
    for _, v in u1.Oaths[p62] or {} do
        if v.Id == p63 then
            return v;
        end;
    end;

    return nil;
end;

function u1.GetOathPick(p64, p65, p66) -- Line: 1395
    -- upvalues: u1 (copy)
    local OathSlot = u1.GetOathSlot(p64, p65);

    if not OathSlot then
        return nil;
    end;

    for _, v in OathSlot.Picks do
        if v.Id == p66 then
            return OathSlot, v;
        end;
    end;

    return OathSlot, nil;
end;

function u1.CountOaths(p67, p68) -- Line: 1406
    -- upvalues: u1 (copy)
    local v69 = 0;

    for i, v in p68 or {} do
        local _, v70 = u1.GetOathPick(p67, i, v);

        if v70 then
            v69 = v69 + 1;
        end;
    end;

    return v69;
end;

function u1.GetOathEffects(p71, p72, p73) -- Line: 1417
    -- upvalues: u1 (copy)
    local v74 = {
        HealthPercent = 0,
        Stats = {},
        Upgrades = {},
        Passives = {},
        Perks = {}
    };

    for i, v in p72 or {} do
        local OathPick, v75 = u1.GetOathPick(p71, i, v);

        if v75 then
            local v76 = { v75 };

            if p73 == nil or (OathPick.Seal or 0) <= p73 then
                table.insert(v76, OathPick);
            end;

            for _, v2 in v76 do
                local v77 = v2;

                for i2, v3 in v2.Stats or {} do
                    v74.Stats[i2] = (v74.Stats[i2] or 0) + v3;
                end;

                v74.HealthPercent = v74.HealthPercent + (v77.HealthPercent or 0);

                for i2, v3 in v77.Perks or {} do
                    v74.Perks[i2] = (v74.Perks[i2] or 0) + v3;
                end;
            end;

            if v75.Upgrade then
                v74.Upgrades[v75.Upgrade] = true;
            end;

            if v75.Passive then
                table.insert(v74.Passives, v75.Passive);
            end;
        end;
    end;

    table.sort(v74.Passives);

    return v74;
end;

local u78 = {
    II = {
        Keen = 1,
        Shield = 2
    },
    V = {
        Grim = 1
    },
    VI = {
        RallyingOath = 2
    }
};

function u1.MigrateOaths(p79, p80) -- Line: 1449
    -- upvalues: u1 (copy), u78 (copy)
    local v81 = {};

    for i, v in p80 or {} do
        local OathPick, v82 = u1.GetOathPick(p79, i, v);

        if v82 then
            v81[i] = v;
        elseif OathPick then
            local v83 = u78[i] and u78[i][v];

            if v83 then
                v83 = OathPick.Picks[v83];
            end;

            if v83 then
                v81[i] = v83.Id;
            end;
        end;
    end;

    return v81;
end;

function u1.IsNode(p84, p85) -- Line: 1466
    -- upvalues: u1 (copy)
    local v86 = u1[p84];
    local v87;

    if type(v86) == "table" then
        v87 = v86[p85];
    else
        v87 = false;
    end;

    local v88;

    if type(v87) == "table" then
        v88 = v87.Dependencies ~= nil;
    else
        v88 = false;
    end;

    return v88;
end;

function u1.CountUnlocked(p89, p90) -- Line: 1472
    -- upvalues: u1 (copy)
    local v91 = 0;

    if not p90 then
        return v91;
    end;

    for i, v in p90 do
        if v and u1.IsNode(p89, i) then
            v91 = v91 + 1;
        end;
    end;

    return v91;
end;

function u1.Sum(p92, p93, p94) -- Line: 1483
    -- upvalues: u1 (copy)
    local v95 = u1[p92];
    local v96 = {};

    if not p93 then
        return v96;
    end;

    for i, v in p93 do
        local v97 = v and u1.IsNode(p92, i) and v95[i];

        if v97 and v97[p94] then
            for i2, v2 in v97[p94] do
                v96[i2] = (v96[i2] or 0) + v2;
            end;
        end;
    end;

    return v96;
end;

function u1.GetBonuses(p98, p99) -- Line: 1498
    -- upvalues: u1 (copy)
    return u1.Sum(p98, p99, "Bonuses");
end;

function u1.GetStats(p100, p101) -- Line: 1502
    -- upvalues: u1 (copy)
    return u1.Sum(p100, p101, "Stats");
end;

function u1.GetPerks(p102, p103) -- Line: 1506
    -- upvalues: u1 (copy)
    return u1.Sum(p102, p103, "Perks");
end;

function u1.GetGrants(p104, p105) -- Line: 1510
    -- upvalues: u1 (copy)
    local v106 = u1[p104];
    local v107 = {
        Passives = {},
        Upgrades = {}
    };

    if not p105 then
        return v107;
    end;

    for i, v in p105 do
        local v108 = v and u1.IsNode(p104, i) and v106[i];

        if v108 and v108.Grants then
            if v108.Grants.Passive then
                table.insert(v107.Passives, v108.Grants.Passive);
            end;

            if v108.Grants.Upgrade then
                v107.Upgrades[v108.Grants.Upgrade] = true;
            end;
        end;
    end;

    table.sort(v107.Passives);

    return v107;
end;

function u1.ChoiceTaken(p109, p110, p111) -- Line: 1529
    -- upvalues: u1 (copy)
    local v112 = u1[p109];
    local v113;

    if v112 then
        v113 = v112[p111];
    else
        v113 = v112;
    end;

    if not (v113 and (v113.Choice and p110)) then
        return nil;
    end;

    for i, v in p110 do
        local v114;

        if v then
            if i == p111 then
                v114 = false;
            else
                v114 = v112[i];
            end;
        else
            v114 = v;
        end;

        if type(v114) == "table" and v114.Choice == v113.Choice then
            return i;
        end;
    end;

    return nil;
end;

function u1.GetState(p115, p116, p117, p118) -- Line: 1542
    -- upvalues: u1 (copy)
    local v119 = u1[p115];
    local v120;

    if v119 then
        v120 = v119[p117];
    else
        v120 = v119;
    end;

    if type(v120) ~= "table" then
        return "Missing";
    end;

    if not v120.Dependencies then
        return "Root";
    end;

    local v121 = p116 or {};

    if v121[p117] then
        return "Unlocked";
    end;

    if not u1.WebTrees[p115] then
        if v120.ComingSoon then
            return "ComingSoon";
        end;

        for _, v in v120.Dependencies do
            local v122 = v119[v];

            if v122 and (v122.Dependencies and not v121[v]) then
                return "Locked";
            end;
        end;

        if u1.ChoiceTaken(p115, v121, p117) then
            return "ChoiceTaken";
        end;

        local v123 = u1.CountUnlocked(p115, v121);

        return v120.RequiresSpent and v123 < v120.RequiresSpent and "TierLocked" or ((p118 or 0) <= v123 and "NoPoints" or "Available");
    end;

    local v124 = false;

    for _, v in v120.Links or {} do
        if v == "Start" or v121[v] then
            v124 = true;
            break;
        end;
    end;

    return v124 and (u1.ChoiceTaken(p115, v121, p117) and "ChoiceTaken" or (v120.RequiresSide and u1.SidePoints(p115, v121, v120.RequiresSide.Side) < v120.RequiresSide.Points and "TierLocked" or ((p118 or 0) <= u1.CountUnlocked(p115, v121) and "NoPoints" or "Available"))) or "Locked";
end;

function u1.IsValid(p125, p126, p127) -- Line: 1577
    -- upvalues: u1 (copy)
    local v128 = u1[p125];

    if not v128 then
        return false;
    end;

    if u1.WebTrees[p125] then
        local v129 = 0;

        for i, v in p126 do
            if v then
                local v130 = v128[i];

                if not u1.IsNode(p125, i) then
                    return false;
                end;

                if u1.ChoiceTaken(p125, p126, i) then
                    return false;
                end;

                if v130.RequiresSide and u1.SidePoints(p125, p126, v130.RequiresSide.Side) < v130.RequiresSide.Points then
                    return false;
                end;

                v129 = v129 + 1;
            end;
        end;

        if (p127 or 0) < v129 then
            return false;
        end;

        return u1.Connected(p125, p126);
    end;

    local v131 = {};
    local v132 = 0;

    for i, v in p126 do
        if v then
            local v133 = v128[i];

            if not u1.IsNode(p125, i) then
                return false;
            end;

            for _, v2 in v133.Dependencies do
                local v134 = v128[v2];

                if v134 and (v134.Dependencies and not p126[v2]) then
                    return false;
                end;
            end;

            if u1.ChoiceTaken(p125, p126, i) then
                return false;
            end;

            if v133.RequiresSpent then
                table.insert(v131, v133.RequiresSpent);
            else
                v132 = v132 + 1;
            end;
        end;
    end;

    if p127 < v132 + #v131 then
        return false;
    end;

    table.sort(v131);

    for i, v in v131 do
        if v132 + i - 1 < v then
            return false;
        end;
    end;

    return true;
end;

return u1;
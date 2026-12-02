-- Decompiled with Potassium's decompiler.

local EffectData = require(script.Parent.EffectData);
local BalanceData = require(script.Parent.BalanceData);
local u1 = {
    Attributes = {
        Strength = {
            PhysDamage = 3,
            CritDamage = 1
        },
        Constitution = {
            MaxHealth = 2,
            Health = 2,
            BlockChance = 0.3
        },
        Dexterity = {
            PhysDamage = 2.25,
            CritChance = 0.3,
            DodgeChance = 0.2,
            InitiativeBonus = 1
        },
        Intelligence = {
            MaxMana = 2,
            Mana = 2,
            MagicDamage = 2,
            ManaRegen = 1.5
        },
        Faith = {
            Healing = 1.5,
            MaxMana = 1,
            Mana = 1,
            HolyDamage = 2,
            ManaRegen = 1
        }
    },
    Stats = {
        Damage = "Damage",
        PhysDamage = "Physical Damage",
        CritChance = "Critical Chance",
        CritDamage = "Critical Damage",
        MagicDamage = "Magic Damage",
        HolyDamage = "Holy Damage",
        DodgeChance = "Dodge Chance",
        BlockChance = "Block Chance",
        BlockAmount = "Block Amount",
        Healing = "Healing",
        Lifesteal = "Lifesteal",
        Health = "Health",
        MaxHealth = "Max Health",
        Mana = "Mana",
        MaxMana = "Max Mana",
        ManaRegen = "Mana Regen",
        Threat = "Threat",
        InitiativeBonus = "Initiative"
    },
    Flat = {
        Health = true,
        MaxHealth = true,
        Mana = true,
        MaxMana = true,
        Threat = true,
        InitiativeBonus = true
    },
    Descriptions = {
        Health = {
            Text = "Hit {Zero:Damage} and you\'re down until the party makes camp, where you get back up with {Revive:Heal} health.",
            Values = {
                Zero = 0,
                Revive = math.round(BalanceData.ReviveHealth * 100) .. "%"
            }
        },
        MaxHealth = {
            Text = "The most health you can have. {Constitution} raises it.",
            Values = {
                Constitution = "Constitution"
            }
        },
        Mana = {
            Text = "Spent on most skills. You get {Regen:Mana} back at the start of each of your turns.",
            Values = {
                Regen = 10
            }
        },
        MaxMana = {
            Text = "The most mana you can hold. {Intelligence} and {Faith} raise it.",
            Values = {
                Intelligence = "Intelligence",
                Faith = "Faith"
            }
        },
        ManaRegen = {
            Text = "Extra mana at the start of each turn, on top of the usual {Base:Mana}. You get none on your first turn of a fight.",
            Values = {
                Base = 10
            }
        },
        Damage = {
            Text = "Multiplies all the damage you deal. {Base} is normal.",
            Values = {
                Base = "100%"
            }
        },
        PhysDamage = {
            Text = "Extra damage on physical attacks, on top of {Damage}.",
            Values = {
                Damage = "Damage"
            }
        },
        MagicDamage = {
            Text = "Extra damage on magic attacks, on top of {Damage}.",
            Values = {
                Damage = "Damage"
            }
        },
        HolyDamage = {
            Text = "Extra damage on holy attacks, on top of {Damage}. {Faith} raises it.",
            Values = {
                Damage = "Damage",
                Faith = "Faith"
            }
        },
        CritChance = {
            Text = "Chance for an attack to land a critical hit. Past {Knee}, each point counts for less, and it never reaches {Cap}. A sure crit always lands.",
            Values = {
                Knee = BalanceData.SoftKnee.CritChance .. "%",
                Cap = BalanceData.StatCaps.CritChance .. "%"
            }
        },
        CritDamage = {
            Text = "How much harder a critical hit lands. Past {Knee}, each point counts for less, and it never reaches {Cap}.",
            Values = {
                Knee = BalanceData.SoftKnee.CritDamage .. "%",
                Cap = BalanceData.StatCaps.CritDamage .. "%"
            }
        },
        DodgeChance = {
            Text = "Chance to take no damage from an attack. Halved against attackers in {@Stealth}. Past {Knee}, each point counts for less, and it never reaches {Cap}.",
            Values = {
                Knee = BalanceData.SoftKnee.DodgeChance .. "%",
                Cap = BalanceData.StatCaps.DodgeChance .. "%"
            }
        },
        BlockChance = {
            Text = "Chance to block an attack you didn\'t dodge. Halved against attackers in {@Stealth}. Past {Knee}, each point counts for less, and it never reaches {Cap}, but {@Guard} blocks every hit.",
            Values = {
                Knee = BalanceData.SoftKnee.BlockChance .. "%",
                Cap = BalanceData.StatCaps.BlockChance .. "%"
            }
        },
        BlockAmount = {
            Text = "How much damage a block stops. Past {Knee}, each point counts for less, and it never reaches {Cap}.",
            Values = {
                Knee = BalanceData.SoftKnee.BlockAmount .. "%",
                Cap = BalanceData.StatCaps.BlockAmount .. "%"
            }
        },
        Healing = {
            Text = "Makes your heals stronger. {Faith} raises it.",
            Values = {
                Faith = "Faith"
            }
        },
        Lifesteal = {
            Text = "Each hit heals a share of your max health. Stronger moves heal more."
        },
        Threat = {
            Text = "How likely enemies are to attack you. Everyone starts at {Base}, and at {Double} you draw twice the attacks. {@Taunting} raises it, {@Stealth} lowers it.",
            Values = {
                Base = 100,
                Double = 200
            }
        },
        InitiativeBonus = {
            Text = "Added to your {Roll} roll at the start of each fight. The highest total goes first. {Dexterity} raises it.",
            Values = {
                Roll = "1-100",
                Dexterity = "Dexterity"
            }
        }
    }
};

function u1.FormatDescription(p2) -- Line: 154
    -- upvalues: u1 (copy), EffectData (copy)
    local v3 = u1.Descriptions[p2];

    return not v3 and "" or EffectData.FormatTemplate(v3.Text, v3.Values);
end;

u1.AttributeInfo = {
    Strength = {
        Role = "Physical power",
        Flavour = "The weight behind every swing. Warriors and Brawlers are built on it."
    },
    Constitution = {
        Role = "Survival",
        Flavour = "Grit and toughness. The longer you stand, the harder the forest has to work."
    },
    Dexterity = {
        Role = "Precision and evasion",
        Flavour = "Quick hands and quicker feet. Strike the gap before they see you move."
    },
    Intelligence = {
        Role = "Arcane power",
        Flavour = "Study, focus and a sharp mind. Every spell draws on what you know."
    },
    Faith = {
        Role = "Healing and devotion",
        Flavour = "Belief made real. It mends wounds and gives weight to holy power."
    }
};

return u1;
-- Decompiled with Potassium's decompiler.

local v1 = {
    Idle = "SwordIdle"
};
local v2 = {
    Idle = "DaggerIdle",
    Strike = "DaggerStrike"
};
local v3 = {
    Idle = "StaffIdle",
    Block = "StaffBlock"
};
local v4 = {
    Idle = "FistIdle",
    Block = "FistBlock"
};
local v5 = {
    Idle = "PriestIdle",
    Block = "TomeBlock"
};
local v6 = {
    Idle = "RangerIdle",
    Block = "BowBlock"
};
local v7 = {
    Idle = "GreatswordIdle",
    Block = "GreatswordBlock"
};
local v8 = {
    Idle = "LanternIdle",
    Block = "LanternBlock"
};

return {
    ["Thane Sword"] = {
        WeaponType = "Sword",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v1
    },
    ["Brute Morningstar"] = {
        WeaponType = "Sword",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v1
    },
    ["Cutthroat Daggers"] = {
        WeaponType = "Dagger",
        Model = "Dagger",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v2
    },
    ["Bandit Crossbow"] = {
        WeaponType = "Bow",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v6
    },
    ["Whelp Hatchet"] = {
        WeaponType = "Sword",
        BaseDamage = 8,
        Stats = {},
        Actions = {},
        Animations = v1
    },
    ["Bearsark Greatsword"] = {
        WeaponType = "Greatsword",
        BaseDamage = 12,
        Stats = {},
        Actions = {},
        Animations = v7
    },
    ["Pennant Spear"] = {
        WeaponType = "Spear",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    Sword = {
        WeaponType = "Sword",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v1
    },
    Dagger = {
        WeaponType = "Dagger",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v2
    },
    ["Emerald Dagger"] = {
        WeaponType = "Dagger",
        BaseDamage = 12,
        Stats = {
            CritChance = 3
        },
        Actions = {},
        Animations = v2
    },
    ["Ruby Sword"] = {
        WeaponType = "Sword",
        BaseDamage = 12,
        Stats = {
            BlockChance = 2
        },
        Actions = {},
        Animations = v1
    },
    Grizzlebrand = {
        WeaponType = "Sword",
        Model = "Ruby Sword",
        BaseDamage = 14,
        Stats = {
            CritDamage = 15,
            PhysDamage = 3
        },
        Actions = {},
        Animations = v1
    },
    ["Venomfang Dagger"] = {
        WeaponType = "Dagger",
        Model = "Emerald Dagger",
        BaseDamage = 13,
        Stats = {
            CritChance = 5,
            CritDamage = 9
        },
        Actions = {},
        Animations = v2
    },
    Staff = {
        WeaponType = "Staff",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Holy Tome"] = {
        WeaponType = "Tome",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v5
    },
    ["Hunting Bow"] = {
        WeaponType = "Bow",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v6
    },
    ["Twin Flintlocks"] = {
        WeaponType = "Flintlocks",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = {
            Idle = "StormslingerIdle"
        }
    },
    ["Tinker\'s Flintlocks"] = {
        WeaponType = "Flintlocks",
        Model = "Tinker\'s Flintlocks",
        BaseDamage = 11,
        Stats = {
            InitiativeBonus = 3
        },
        Actions = {},
        Animations = {
            Idle = "StormslingerIdle"
        }
    },
    ["Amberpan Flintlocks"] = {
        WeaponType = "Flintlocks",
        Model = "Amberpan Flintlocks",
        BaseDamage = 12,
        Stats = {
            CritChance = 2
        },
        Actions = {},
        Animations = {
            Idle = "StormslingerIdle"
        }
    },
    ["Grizzlebore Flintlocks"] = {
        WeaponType = "Flintlocks",
        Model = "Grizzlebore Flintlocks",
        BaseDamage = 14,
        Stats = {
            CritChance = 2,
            MaxHealth = 2
        },
        Actions = {},
        Animations = {
            Idle = "StormslingerIdle"
        }
    },
    ["Orebore Flintlocks"] = {
        WeaponType = "Flintlocks",
        Model = "Orebore Flintlocks",
        BaseDamage = 14,
        Stats = {
            PhysDamage = 2,
            CritDamage = 6
        },
        Actions = {},
        Animations = {
            Idle = "StormslingerIdle"
        }
    },
    ["Stormglass Flintlocks"] = {
        WeaponType = "Flintlocks",
        Model = "Stormglass Flintlocks",
        BaseDamage = 15,
        Stats = {
            MagicDamage = 3,
            CritChance = 2
        },
        Actions = {},
        Animations = {
            Idle = "StormslingerIdle"
        }
    },
    Fists = {
        WeaponType = "Fists",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v4
    },
    ["Smith\'s Sword"] = {
        WeaponType = "Sword",
        Model = "Smith\'s Sword",
        BaseDamage = 11,
        Stats = {
            MaxHealth = 2
        },
        Actions = {},
        Animations = v1
    },
    ["Chieftain\'s Broadsword"] = {
        WeaponType = "Sword",
        Model = "Ruby Sword",
        BaseDamage = 13,
        Stats = {
            BlockChance = 2,
            MaxHealth = 3,
            Threat = 150
        },
        Actions = {},
        Animations = v1
    },
    ["Warboss\'s Knuckles"] = {
        WeaponType = "Fists",
        Model = "Warboss\'s Knuckles",
        BaseDamage = 13,
        Stats = {
            CritChance = 3,
            MaxHealth = 2
        },
        Actions = {},
        Animations = v4
    },
    ["Warboss\'s Burning Knuckles"] = {
        WeaponType = "Fists",
        Model = "Warboss\'s Burning Knuckles",
        BaseDamage = 13,
        Stats = {
            CritChance = 3,
            MaxHealth = 2
        },
        Actions = {},
        Animations = v4
    },
    ["Warboss\'s Standard-Pole"] = {
        WeaponType = "Longsword",
        Model = "Iron Longsword",
        BaseDamage = 16,
        Stats = {
            BlockChance = 2,
            HolyDamage = 3,
            MaxHealth = 3
        },
        Actions = {},
        Animations = {
            Block = "GreatswordBlock",
            Idle = "GreatswordIdle"
        }
    },
    ["Gob-Staff"] = {
        WeaponType = "Staff",
        Model = "Goblin Skull Staff",
        BaseDamage = 15,
        Stats = {
            MagicDamage = 5,
            CritChance = 2
        },
        Actions = {},
        Animations = v3
    },
    ["Hog-Caller"] = {
        WeaponType = "Bow",
        Model = "Stagbone Bow",
        BaseDamage = 15,
        Stats = {
            CritChance = 3,
            CritDamage = 8
        },
        Actions = {},
        Animations = v6
    },
    ["Highwayman Scimitars"] = {
        WeaponType = "Sword",
        BaseDamage = 13,
        Stats = {},
        Actions = {},
        Animations = v1
    },
    ["Highwayman\'s Scimitar"] = {
        WeaponType = "Rapier",
        Model = "Highwayman\'s Scimitar",
        BaseDamage = 13,
        Stats = {
            CritChance = 3,
            DodgeChance = 2
        },
        Actions = {},
        Animations = {}
    },
    ["Crownthief\'s Talon"] = {
        WeaponType = "Dagger",
        Model = "Crownthief\'s Talon",
        BaseDamage = 13,
        Stats = {
            CritChance = 4,
            CritDamage = 8
        },
        Actions = {},
        Animations = v2
    },
    ["Sorrel\'s Psalter"] = {
        WeaponType = "Tome",
        Model = "Sorrel\'s Psalter",
        BaseDamage = 14,
        Stats = {
            Healing = 6,
            HolyDamage = 3
        },
        Actions = {},
        Animations = v5
    },
    ["Curved Dagger"] = {
        WeaponType = "Dagger",
        Model = "Dagger",
        BaseDamage = 11,
        Stats = {
            CritChance = 2
        },
        Actions = {},
        Animations = v2
    },
    ["Gloomthorn Stiletto"] = {
        WeaponType = "Dagger",
        Model = "Dagger",
        BaseDamage = 13,
        Stats = {
            Lifesteal = 2,
            DodgeChance = 1
        },
        Actions = {},
        Animations = v2
    },
    ["Iron Knuckles"] = {
        WeaponType = "Fists",
        Model = "Iron Knuckles",
        BaseDamage = 11,
        Stats = {
            CritChance = 1
        },
        Actions = {},
        Animations = v4
    },
    ["Amber Cestus"] = {
        WeaponType = "Fists",
        Model = "Amber Cestus",
        BaseDamage = 12,
        Stats = {
            MaxHealth = 2,
            CritChance = 1
        },
        Actions = {},
        Animations = v4
    },
    ["Grizzleclaw Gauntlet"] = {
        WeaponType = "Fists",
        Model = "Grizzleclaw Gauntlet",
        BaseDamage = 14,
        Stats = {
            PhysDamage = 3,
            CritDamage = 12
        },
        Actions = {},
        Animations = v4
    },
    ["Tuskbreaker Knuckles"] = {
        WeaponType = "Fists",
        Model = "Tuskbreaker Knuckles",
        BaseDamage = 13,
        Stats = {
            MaxHealth = 3,
            DodgeChance = 1
        },
        Actions = {},
        Animations = v4
    },
    ["Plunderer\'s Knuckles"] = {
        WeaponType = "Fists",
        Model = "Plunderer\'s Knuckles",
        BaseDamage = 13,
        Stats = {
            CritChance = 2,
            PhysDamage = 2
        },
        Actions = {},
        Animations = v4
    },
    ["Hedgewood Staff"] = {
        WeaponType = "Staff",
        Model = "Hedgewood Staff",
        BaseDamage = 11,
        Stats = {
            MaxMana = 6
        },
        Actions = {},
        Animations = v3
    },
    ["Sapphire Staff"] = {
        WeaponType = "Staff",
        Model = "Staff",
        BaseDamage = 12,
        Stats = {
            MagicDamage = 3
        },
        Actions = {},
        Animations = v3
    },
    ["Runestone Staff"] = {
        WeaponType = "Staff",
        Model = "Runestone Staff",
        BaseDamage = 13,
        Stats = {
            MaxMana = 6,
            ManaRegen = 6
        },
        Actions = {},
        Animations = v3
    },
    ["Feywoven Staff"] = {
        WeaponType = "Staff",
        Model = "Feywoven Staff",
        BaseDamage = 13,
        Stats = {
            MagicDamage = 5,
            CritChance = 1
        },
        Actions = {},
        Animations = v3
    },
    ["Pilgrim\'s Psalter"] = {
        WeaponType = "Tome",
        Model = "Pilgrim\'s Psalter",
        BaseDamage = 11,
        Stats = {
            Healing = 5,
            MaxMana = 4
        },
        Actions = {},
        Animations = v5
    },
    ["Wardstone Codex"] = {
        WeaponType = "Tome",
        Model = "Wardstone Codex",
        BaseDamage = 13,
        Stats = {
            HolyDamage = 5,
            CritChance = 1
        },
        Actions = {},
        Animations = v5
    },
    ["Hornback Recurve"] = {
        WeaponType = "Bow",
        Model = "Hornback Recurve",
        BaseDamage = 12,
        Stats = {
            CritChance = 2
        },
        Actions = {},
        Animations = v6
    },
    ["Fangstring Shortbow"] = {
        WeaponType = "Bow",
        Model = "Fangstring Shortbow",
        BaseDamage = 11,
        Stats = {
            CritChance = 1,
            InitiativeBonus = 3
        },
        Actions = {},
        Animations = v6
    },
    ["Deepvein Longsword"] = {
        WeaponType = "Longsword",
        Model = "Hollowbane Longsword",
        BaseDamage = 15,
        Stats = {
            HolyDamage = 3,
            BlockChance = 2
        },
        Actions = {},
        Animations = v7
    },
    ["Stagbone Bow"] = {
        WeaponType = "Bow",
        Model = "Stagbone Bow",
        BaseDamage = 13,
        Stats = {
            CritDamage = 9,
            InitiativeBonus = 5
        },
        Actions = {},
        Animations = v6
    },
    Veinsplitter = {
        WeaponType = "Sword",
        Model = "Veinsplitter",
        BaseDamage = 14,
        Stats = {
            BlockAmount = 6,
            MaxHealth = 3
        },
        Actions = {},
        Animations = v1
    },
    ["Maw Crushers"] = {
        WeaponType = "Fists",
        Model = "Maw Crushers",
        BaseDamage = 14,
        Stats = {
            CritChance = 2,
            MaxHealth = 3
        },
        Actions = {},
        Animations = v4
    },
    ["Ember-Eater\'s Wraps"] = {
        WeaponType = "Fists",
        Model = "Ember-Eater\'s Wraps",
        BaseDamage = 14,
        Stats = {
            MaxHealth = 4,
            PhysDamage = 3
        },
        Actions = {},
        Animations = v4
    },
    ["Hrolf\'s Oathblade"] = {
        WeaponType = "Greatsword",
        BaseDamage = 14,
        Stats = {
            Lifesteal = 3,
            PhysDamage = 3
        },
        Actions = {},
        Animations = v7
    },
    ["Hewer\'s Claymore"] = {
        WeaponType = "Greatsword",
        BaseDamage = 11,
        Model = "Hewer\'s Claymore",
        Stats = {
            MaxHealth = 2
        },
        Actions = {},
        Animations = v7
    },
    ["Wolfjaw Greatsword"] = {
        WeaponType = "Greatsword",
        BaseDamage = 12,
        Model = "Wolfjaw Greatsword",
        Stats = {
            Lifesteal = 2
        },
        Actions = {},
        Animations = v7
    },
    ["Headsman\'s Greatsword"] = {
        WeaponType = "Greatsword",
        BaseDamage = 13,
        Model = "Headsman\'s Greatsword",
        Stats = {
            CritChance = 2,
            PhysDamage = 2,
            MaxHealth = 2
        },
        Actions = {},
        Animations = v7
    },
    ["Grizzle Reaver"] = {
        WeaponType = "Greatsword",
        BaseDamage = 14,
        Model = "Grizzle Reaver",
        Stats = {
            CritDamage = 12,
            MaxHealth = 3
        },
        Actions = {},
        Animations = v7
    },
    Trollhewer = {
        WeaponType = "Greatsword",
        BaseDamage = 14,
        Model = "Trollhewer",
        Stats = {
            MaxHealth = 5,
            PhysDamage = 2
        },
        Actions = {},
        Animations = v7
    },
    ["Iron Greatsword"] = {
        WeaponType = "Greatsword",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v7
    },
    ["Iron Longsword"] = {
        WeaponType = "Longsword",
        Model = "Iron Longsword",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v7
    },
    ["Squire\'s Longsword"] = {
        WeaponType = "Longsword",
        Model = "Squire\'s Longsword",
        BaseDamage = 11,
        Stats = {
            MaxHealth = 2
        },
        Actions = {},
        Animations = v7
    },
    ["Amberlight Longsword"] = {
        WeaponType = "Longsword",
        Model = "Amberlight Longsword",
        BaseDamage = 12,
        Stats = {
            HolyDamage = 2
        },
        Actions = {},
        Animations = v7
    },
    ["Sunforged Longsword"] = {
        WeaponType = "Longsword",
        Model = "Sunforged Longsword",
        BaseDamage = 13,
        Stats = {
            BlockChance = 2,
            MaxHealth = 3,
            Threat = 150
        },
        Actions = {},
        Animations = v7
    },
    ["Hollowbane Longsword"] = {
        WeaponType = "Longsword",
        Model = "Hollowbane Longsword",
        BaseDamage = 14,
        Stats = {
            CritDamage = 10,
            HolyDamage = 3
        },
        Actions = {},
        Animations = v7
    },
    ["Orelight Longsword"] = {
        WeaponType = "Longsword",
        Model = "Orelight Longsword",
        BaseDamage = 14,
        Stats = {
            BlockAmount = 6,
            MaxHealth = 3
        },
        Actions = {},
        Animations = v7
    },
    ["Soul Lantern"] = {
        WeaponType = "Lantern",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v8
    },
    ["Gravewick Lantern"] = {
        WeaponType = "Lantern",
        Model = "Gravewick Lantern",
        BaseDamage = 11,
        Stats = {
            MaxHealth = 3
        },
        Actions = {},
        Animations = v8
    },
    ["Ravenbone Lantern"] = {
        WeaponType = "Lantern",
        Model = "Ravenbone Lantern",
        BaseDamage = 12,
        Stats = {
            MagicDamage = 3
        },
        Actions = {},
        Animations = v8
    },
    ["Wardstone Lantern"] = {
        WeaponType = "Lantern",
        Model = "Wardstone Lantern",
        BaseDamage = 13,
        Stats = {
            MaxHealth = 4,
            MaxMana = 4
        },
        Actions = {},
        Animations = v8
    },
    ["Feyfire Lantern"] = {
        WeaponType = "Lantern",
        Model = "Feyfire Lantern",
        BaseDamage = 13,
        Stats = {
            CritChance = 1,
            MagicDamage = 5
        },
        Actions = {},
        Animations = v8
    },
    ["Deepvein Lantern"] = {
        WeaponType = "Lantern",
        Model = "Deepvein Lantern",
        BaseDamage = 15,
        Stats = {
            MagicDamage = 4,
            MaxMana = 6
        },
        Actions = {},
        Animations = v8
    },
    Barrowlight = {
        WeaponType = "Lantern",
        Model = "Barrowlight",
        BaseDamage = 15,
        Stats = {
            MagicDamage = 5,
            MaxHealth = 4
        },
        Actions = {},
        Animations = v8
    },
    ["Soul Blade"] = {
        WeaponType = "Sword",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v1
    },
    ["Soul Staff"] = {
        WeaponType = "Staff",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Goblin Shiv"] = {
        WeaponType = "Dagger",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v2
    },
    ["Goblin Spear"] = {
        WeaponType = "Spear",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Goblin Skull Staff"] = {
        WeaponType = "Staff",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Goblin Greatsword"] = {
        WeaponType = "Greatsword",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v7
    },
    ["Goblin Scepter"] = {
        WeaponType = "Staff",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Rune Crook"] = {
        WeaponType = "Staff",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Pole Lantern"] = {
        WeaponType = "Staff",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Fang Glaive"] = {
        WeaponType = "Staff",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Tithe-Keeper Crook"] = {
        WeaponType = "Staff",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Tithe-Keeper\'s Crook"] = {
        WeaponType = "Staff",
        Model = "Tithe-Keeper Crook",
        BaseDamage = 15,
        Stats = {
            MagicDamage = 5,
            MaxHealth = 4
        },
        Actions = {},
        Animations = v3
    },
    ["Ossarch Scythe"] = {
        WeaponType = "Staff",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v3
    },
    ["Fang Knife"] = {
        WeaponType = "Dagger",
        BaseDamage = 10,
        Stats = {},
        Actions = {},
        Animations = v2
    },
    ["Deepvein Sword"] = {
        WeaponType = "Sword",
        Model = "Deepvein Sword",
        BaseDamage = 15,
        Stats = {
            PhysDamage = 3,
            BlockChance = 2
        },
        Actions = {},
        Animations = v1
    },
    ["Thornheart Blade"] = {
        WeaponType = "Sword",
        Model = "Thornheart Blade",
        BaseDamage = 16,
        Stats = {
            PhysDamage = 4,
            CritDamage = 12
        },
        Actions = {},
        Animations = v1
    },
    ["Deepvein Greatsword"] = {
        WeaponType = "Greatsword",
        Model = "Deepvein Greatsword",
        BaseDamage = 15,
        Stats = {
            PhysDamage = 3,
            MaxHealth = 4
        },
        Actions = {},
        Animations = v7
    },
    Heartsplitter = {
        WeaponType = "Greatsword",
        Model = "Grizzle Reaver",
        BaseDamage = 16,
        Stats = {
            PhysDamage = 4,
            Lifesteal = 2,
            MaxHealth = 3
        },
        Actions = {},
        Animations = v7
    },
    ["Deepvein Knuckles"] = {
        WeaponType = "Fists",
        Model = "Deepvein Knuckles",
        BaseDamage = 15,
        Stats = {
            CritChance = 2,
            MaxHealth = 5
        },
        Actions = {},
        Animations = v4
    },
    ["Rootbound Fist"] = {
        WeaponType = "Fists",
        Model = "Rootbound Fist",
        BaseDamage = 16,
        Stats = {
            PhysDamage = 4,
            CritDamage = 12
        },
        Actions = {},
        Animations = v4
    },
    ["Deepvein Staff"] = {
        WeaponType = "Staff",
        Model = "Runestone Staff",
        BaseDamage = 15,
        Stats = {
            MagicDamage = 4,
            MaxMana = 6
        },
        Actions = {},
        Animations = v3
    },
    ["Heartwood Staff"] = {
        WeaponType = "Staff",
        Model = "Heartwood Staff",
        BaseDamage = 16,
        Stats = {
            MagicDamage = 7,
            CritChance = 1
        },
        Actions = {},
        Animations = v3
    },
    ["Lantern Psalter"] = {
        WeaponType = "Tome",
        Model = "Lantern Psalter",
        BaseDamage = 15,
        Stats = {
            Healing = 6,
            MaxMana = 6
        },
        Actions = {},
        Animations = v5
    },
    ["Monarch\'s Testament"] = {
        WeaponType = "Tome",
        Model = "Monarch\'s Testament",
        BaseDamage = 16,
        Stats = {
            HolyDamage = 6,
            Healing = 6
        },
        Actions = {},
        Animations = v5
    },
    ["Deepvein Recurve"] = {
        WeaponType = "Bow",
        Model = "Deepvein Recurve",
        BaseDamage = 15,
        Stats = {
            CritChance = 3,
            InitiativeBonus = 5,
            CritDamage = 4
        },
        Actions = {},
        Animations = v6
    },
    Widowmaker = {
        WeaponType = "Bow",
        Model = "Widowmaker",
        BaseDamage = 16,
        Stats = {
            CritChance = 4,
            CritDamage = 12
        },
        Actions = {},
        Animations = v6
    },
    ["Deepvein Stiletto"] = {
        WeaponType = "Dagger",
        Model = "Deepvein Stiletto",
        BaseDamage = 15,
        Stats = {
            CritChance = 4,
            DodgeChance = 1
        },
        Actions = {},
        Animations = v2
    },
    ["Rootfang Dagger"] = {
        WeaponType = "Dagger",
        Model = "Rootfang Dagger",
        BaseDamage = 16,
        Stats = {
            CritChance = 5,
            CritDamage = 10,
            PhysDamage = 2
        },
        Actions = {},
        Animations = v2
    },
    Rapier = {
        WeaponType = "Rapier",
        Model = "Rapier",
        BaseDamage = 11,
        Stats = {
            DodgeChance = 1
        },
        Actions = {},
        Animations = {}
    },
    Gutstring = {
        WeaponType = "Bow",
        Model = "Gutstring",
        BaseDamage = 14,
        Stats = {
            CritChance = 3,
            CritDamage = 10
        },
        Actions = {},
        Animations = v6
    },
    ["Hangman\'s Longbow"] = {
        WeaponType = "Bow",
        Model = "Hangman\'s Longbow",
        BaseDamage = 13,
        Stats = {
            DodgeChance = 1,
            InitiativeBonus = 5
        },
        Actions = {},
        Animations = v6
    },
    ["Book of Names"] = {
        WeaponType = "Tome",
        Model = "Wardstone Codex",
        BaseDamage = 14,
        Stats = {
            Healing = 6,
            HolyDamage = 3
        },
        Actions = {},
        Animations = v5
    },
    ["Wickerbound Hymnal"] = {
        WeaponType = "Tome",
        Model = "Pilgrim\'s Psalter",
        BaseDamage = 12,
        Stats = {
            HolyDamage = 2,
            MaxMana = 3
        },
        Actions = {},
        Animations = v5
    },
    ["Cinderheart Gauntlets"] = {
        WeaponType = "Fists",
        Model = "Grizzleclaw Gauntlet",
        BaseDamage = 14,
        Stats = {
            CritChance = 2,
            PhysDamage = 3
        },
        Actions = {},
        Animations = v4
    },
    ["Mandrake Staff"] = {
        WeaponType = "Staff",
        Model = "Runestone Staff",
        BaseDamage = 14,
        Stats = {
            MagicDamage = 4,
            ManaRegen = 4
        },
        Actions = {},
        Animations = v3
    },
    ["Warden\'s Hookblade"] = {
        WeaponType = "Dagger",
        Model = "Warden\'s Hookblade",
        BaseDamage = 14,
        Stats = {
            CritChance = 3,
            Lifesteal = 2
        },
        Actions = {},
        Animations = v2
    },
    ["Well-Chain Lantern"] = {
        WeaponType = "Lantern",
        Model = "Well-Chain Lantern",
        BaseDamage = 14,
        Stats = {
            MagicDamage = 4,
            MaxHealth = 3
        },
        Actions = {},
        Animations = v8
    },
    ["Witch-Hunter\'s Flintlocks"] = {
        WeaponType = "Flintlocks",
        Model = "Witch-Hunter\'s Flintlocks",
        BaseDamage = 14,
        Stats = {
            CritDamage = 6,
            InitiativeBonus = 3
        },
        Actions = {},
        Animations = {
            Idle = "StormslingerIdle"
        }
    },
    ["Wayfarer\'s Rapier"] = {
        BaseDamage = 11,
        Model = "Rapier",
        WeaponType = "Rapier",
        Actions = {},
        Animations = {},
        Stats = {
            CritChance = 2,
            DodgeChance = 1
        }
    },
    ["Silkguard Rapier"] = {
        BaseDamage = 12,
        Model = "Silkguard Rapier",
        WeaponType = "Rapier",
        Actions = {},
        Animations = {},
        Stats = {
            DodgeChance = 3
        }
    },
    ["Moonlit Rapier"] = {
        BaseDamage = 13,
        Model = "Rapier",
        WeaponType = "Rapier",
        Actions = {},
        Animations = {},
        Stats = {
            CritChance = 4,
            CritDamage = 6,
            DodgeChance = 1
        }
    },
    ["Deepvein Rapier"] = {
        BaseDamage = 15,
        Model = "Rapier",
        WeaponType = "Rapier",
        Actions = {},
        Animations = {},
        Stats = {
            CritChance = 3,
            DodgeChance = 2
        }
    },
    ["Stillwater Rapier"] = {
        BaseDamage = 14,
        Model = "Rapier",
        WeaponType = "Rapier",
        Actions = {},
        Animations = {},
        Stats = {
            CritChance = 2,
            DodgeChance = 3
        }
    },
    ["Mistheart Rapier"] = {
        BaseDamage = 16,
        Model = "Mistheart Rapier",
        WeaponType = "Rapier",
        Actions = {},
        Animations = {},
        Stats = {
            CritChance = 4,
            CritDamage = 8,
            DodgeChance = 2
        }
    },
    ["Dawnheart Longsword"] = {
        BaseDamage = 16,
        Model = "Sunforged Longsword",
        WeaponType = "Longsword",
        Actions = {},
        Animations = {
            Block = "GreatswordBlock",
            Idle = "GreatswordIdle"
        },
        Stats = {
            BlockChance = 2,
            HolyDamage = 4,
            MaxHealth = 4
        }
    },
    ["Heartwood Lantern"] = {
        BaseDamage = 16,
        Model = "Heartwood Lantern",
        WeaponType = "Lantern",
        Actions = {},
        Animations = {
            Block = "LanternBlock",
            Idle = "LanternIdle"
        },
        Stats = {
            MagicDamage = 6,
            MaxHealth = 5
        }
    },
    ["Deepstorm Flintlocks"] = {
        BaseDamage = 16,
        Model = "Deepstorm Flintlocks",
        WeaponType = "Flintlocks",
        Actions = {},
        Animations = {
            Idle = "StormslingerIdle"
        },
        Stats = {
            CritChance = 3,
            MagicDamage = 4
        }
    }
};
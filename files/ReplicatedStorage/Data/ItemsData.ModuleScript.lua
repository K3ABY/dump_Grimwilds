-- Decompiled with Potassium's decompiler.

local v1 = {
    [1] = {
        ItemId = 1,
        Name = "Gold",
        ItemName = "Gold",
        Description_ = "The main currency used in these lands.",
        Class = "Gold",
        Category = "Gold",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [2] = {
        ItemId = 2,
        Name = "Cloth",
        ItemName = "Cloth",
        Description_ = "A simple piece of cloth, used in many crafting recipes.",
        Class = "Cloth",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [3] = {
        ItemId = 3,
        Name = "Scrap",
        ItemName = "Scrap",
        Description_ = "A simple piece of scrap, used in many crafting recipes.",
        Class = "Scrap",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [4] = {
        ItemId = 4,
        Name = "Fey Cloth",
        ItemName = "Fey Cloth",
        Description_ = "A magical piece of cloth, infused with fey mana.",
        Class = "FeyCloth",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [5] = {
        ItemId = 5,
        Name = "Hide",
        ItemName = "Hide",
        Description_ = "Animal hide...",
        Class = "Hide",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [6] = {
        ItemId = 6,
        Name = "Claws",
        ItemName = "Claws",
        Description_ = "Animal claws...",
        Class = "Claws",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [7] = {
        ItemId = 7,
        Name = "Bear Hide",
        ItemName = "Bear Hide",
        Description_ = "A tougher hide, from bears.",
        Class = "BearHide",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [8] = {
        ItemId = 8,
        Name = "Fang",
        ItemName = "Fang",
        Description_ = "A fang...",
        Class = "Fang",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [9] = {
        ItemId = 9,
        Name = "Poison Sac",
        ItemName = "Poison Sac",
        Description_ = "Poison sac!!",
        Class = "PoisonSac",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [10] = {
        ItemId = 10,
        Name = "Draconic Thread",
        ItemName = "Draconic Thread",
        Description_ = "A fiery thread, obtained only through the forges of hell.",
        Class = "DraconicThread",
        Category = "Materials",
        Tier = 5,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [11] = {
        ItemId = 11,
        Name = "Ironbound Plate Craft",
        ItemName = "Ironbound Plate",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 12,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Hide = 1,
            Iron = 6,
            Scrap = 4,
            ["Ward Stone"] = 1
        }
    },
    [12] = {
        ItemId = 12,
        Name = "Ironbound Plate",
        ItemName = "Ironbound Plate",
        Description_ = "Riveted iron plate over a hide coat, belted at the waist.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Bulwark",
        Model_ = "IronChestplate",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" },
        Stats_ = {
            BlockChance = 3,
            MaxHealth = 15,
            PhysDamage = 3
        }
    },
    [13] = {
        ItemId = 13,
        Name = "Iron Helmet Craft",
        ItemName = "Iron Helmet",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 14,
        RecipeItemId = 15,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Iron = 2,
            Scrap = 2
        }
    },
    [14] = {
        ItemId = 14,
        Name = "Iron Helmet",
        ItemName = "Iron Helmet",
        Description_ = "",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        Model_ = "IronHelmet",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" },
        Stats_ = {
            MaxHealth = 4,
            PhysDamage = 3
        }
    },
    [15] = {
        ItemId = 15,
        Name = "Iron Helmet Schema",
        ItemName = "Iron Helmet Schema",
        Description_ = "",
        Class = "",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        ItemImage_ = ""
    },
    [16] = {
        ItemId = 16,
        Name = "Coal",
        ItemName = "Coal",
        Description_ = "A lump of coal, mined from the depths. Used in crafting and as fuel.",
        Class = "",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [17] = {
        ItemId = 17,
        Name = "Iron",
        ItemName = "Iron",
        Description_ = "A chunk of raw iron ore. Smelts into sturdy metal for weapons and armor.",
        Class = "",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [18] = {
        ItemId = 18,
        Name = "Ruby",
        ItemName = "Ruby",
        Description_ = "A deep red gemstone, pried from a rare vein.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [19] = {
        ItemId = 19,
        Name = "Sapphire",
        ItemName = "Sapphire",
        Description_ = "A brilliant blue gemstone, cold to the touch.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [20] = {
        ItemId = 20,
        Name = "Emerald",
        ItemName = "Emerald",
        Description_ = "A vivid green gemstone that glows faintly.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [21] = {
        ItemId = 21,
        Name = "Brood Silk",
        ItemName = "Brood Silk",
        Description_ = "Thick, shimmering silk spun by the Mother Spider, far tougher than common spider silk.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [22] = {
        ItemId = 22,
        Name = "Brood Fang",
        ItemName = "Brood Fang",
        Description_ = "A massive fang torn from the Mother Spider, still slick with venom.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [23] = {
        ItemId = 23,
        Name = "Venom Gland",
        ItemName = "Venom Gland",
        Description_ = "The Mother Spider\'s venom gland, heavy and pulsing.",
        Class = "",
        Category = "Materials",
        Tier = 4,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [24] = {
        ItemId = 24,
        Name = "Emerald Dagger Craft",
        ItemName = "Emerald Dagger",
        Description_ = "An upgraded dagger with a longer, fullered blade and a brass guard set with an emerald. Hits a little harder and finds weak points more often.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 25,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Iron = 4,
            Emerald = 1,
            Hide = 2,
            Scrap = 3
        }
    },
    [25] = {
        ItemId = 25,
        Name = "Emerald Dagger",
        ItemName = "Emerald Dagger",
        Description_ = "An upgraded dagger with a longer, fullered blade and a brass guard set with an emerald. Hits a little harder and finds weak points more often.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Emerald Dagger",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" }
    },
    [26] = {
        ItemId = 26,
        Name = "Ruby Sword Craft",
        ItemName = "Ruby Sword",
        Description_ = "An upgraded sword with a longer, fullered blade and a brass guard set with a ruby. Hits a little harder and turns aside blows more often.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 27,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Iron = 6,
            Ruby = 1,
            Hide = 2,
            Scrap = 3
        }
    },
    [27] = {
        ItemId = 27,
        Name = "Ruby Sword",
        ItemName = "Ruby Sword",
        Description_ = "An upgraded sword with a longer, fullered blade and a brass guard set with a ruby. Hits a little harder and turns aside blows more often.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Ruby Sword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" }
    },
    [28] = {
        ItemId = 28,
        Name = "Ward Stone",
        ItemName = "Ward Stone",
        Description_ = "A shrine stone carved with old warding runes. It still hums faintly, pushing back against the rot. The bandits were prying these loose to sell.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [29] = {
        ItemId = 29,
        Name = "Heartwood",
        ItemName = "Heartwood",
        Description_ = "A living core of heartwood from the Heart Tree. Still warm, still growing, with a thin violet vein running through it.",
        Class = "",
        Category = "Materials",
        Tier = 4,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [591] = {
        ItemId = 591,
        Name = "Heartwood Core",
        ItemName = "Heartwood Core",
        Description_ = "A living core cut from the Rootwarren\'s Heart. It can awaken a piece of gear of tier 3 or higher.",
        Class = "",
        Category = "Materials",
        Tier = 4,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [30] = {
        ItemId = 30,
        Name = "Hollow Splinter",
        ItemName = "Hollow Splinter",
        Description_ = "A shard of rot-blackened wood that glows a sickly green.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [31] = {
        ItemId = 31,
        Name = "Scrap Buckler Craft",
        ItemName = "Scrap Buckler",
        Description_ = "A small round shield hammered together from bandit scrap and lashed with hide.",
        Class = "CraftItem",
        Category = "OffHand",
        Tier = 1,
        CraftItemId = 32,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Scrap = 4,
            Hide = 1,
            Fang = 1
        }
    },
    [32] = {
        ItemId = 32,
        Name = "Scrap Buckler",
        ItemName = "Scrap Buckler",
        Description_ = "A small round shield hammered together from bandit scrap and lashed with hide.",
        Class = "Equipment",
        Category = "OffHand",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        Kind_ = "Shield",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockChance = 4,
            BlockAmount = 8
        },
        Classes_ = { "Warrior" }
    },
    [33] = {
        ItemId = 33,
        Name = "Softstep Boots Craft",
        ItemName = "Softstep Boots",
        Description_ = "",
        Class = "CraftItem",
        Category = "Boots",
        Tier = 1,
        CraftItemId = 34,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Fang = 1,
            Hide = 3
        }
    },
    [34] = {
        ItemId = 34,
        Name = "Softstep Boots",
        ItemName = "Softstep Boots",
        Description_ = "Soft-soled boots of layered hide, stitched to make no sound on the forest floor.",
        Class = "Equipment",
        Category = "Boots",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 2,
            InitiativeBonus = 8,
            MaxHealth = 1
        }
    },
    [35] = {
        ItemId = 35,
        Name = "Claw Band Craft",
        ItemName = "Claw Band",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 1,
        CraftItemId = 36,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Claws = 3,
            Fang = 1,
            Iron = 1
        }
    },
    [36] = {
        ItemId = 36,
        Name = "Claw Band",
        ItemName = "Claw Band",
        Description_ = "A band of hammered iron set with a single sharpened claw.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 1,
            CritDamage = 8
        }
    },
    [37] = {
        ItemId = 37,
        Name = "Bearhide Mantle Craft",
        ItemName = "Bearhide Mantle",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 2,
        CraftItemId = 38,
        RecipeItemId = 39,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Bear Hide"] = 2,
            Claws = 2,
            Cloth = 1,
            Fang = 2
        }
    },
    [38] = {
        ItemId = 38,
        Name = "Bearhide Mantle",
        ItemName = "Bearhide Mantle",
        Description_ = "A heavy mantle cut from bear hide, trimmed with claws at the shoulders.",
        Class = "Equipment",
        Category = "Back",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockAmount = 9,
            BlockChance = 4
        }
    },
    [39] = {
        ItemId = 39,
        Name = "Bearhide Mantle Pattern",
        ItemName = "Bearhide Mantle Pattern",
        Description_ = "A tanner\'s pattern for a warrior\'s mantle. Unlocks the Bearhide Mantle recipe.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [40] = {
        ItemId = 40,
        Name = "Silk Cowl Craft",
        ItemName = "Silk Cowl",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 41,
        RecipeItemId = 42,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Brood Silk"] = 2,
            Cloth = 2,
            Fang = 2
        }
    },
    [41] = {
        ItemId = 41,
        Name = "Silk Cowl",
        ItemName = "Silk Cowl",
        Description_ = "A close-fitting hood woven from brood silk.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" },
        Stats_ = {
            CritChance = 4,
            CritDamage = 8,
            DodgeChance = 1
        }
    },
    [42] = {
        ItemId = 42,
        Name = "Silk Cowl Pattern",
        ItemName = "Silk Cowl Pattern",
        Description_ = "A weaver\'s pattern for working brood silk. Unlocks the Silk Cowl recipe.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [43] = {
        ItemId = 43,
        Name = "Grizzlebrand Craft",
        ItemName = "Grizzlebrand",
        Description_ = "A sword with a grip wrapped in Old Grizzle\'s hide and a rot splinter set in the pommel.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 44,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Iron = 5,
            ["Bear Hide"] = 2,
            ["Hollow Splinter"] = 2,
            Scrap = 3
        }
    },
    [44] = {
        ItemId = 44,
        Name = "Grizzlebrand",
        ItemName = "Grizzlebrand",
        Description_ = "A sword with a grip wrapped in Old Grizzle\'s hide and a rot splinter set in the pommel.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Grizzlebrand",
        Passive_ = "WpnGrizzlebrand",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" }
    },
    [45] = {
        ItemId = 45,
        Name = "Venomfang Dagger Craft",
        ItemName = "Venomfang Dagger",
        Description_ = "A dagger built around the Mother Spider\'s fang, its hollow edge kept wet with venom.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 46,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Iron = 3,
            ["Brood Fang"] = 1,
            ["Poison Sac"] = 2,
            Scrap = 3
        }
    },
    [46] = {
        ItemId = 46,
        Name = "Venomfang Dagger",
        ItemName = "Venomfang Dagger",
        Description_ = "A dagger built around the Mother Spider\'s fang, its hollow edge kept wet with venom.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Venomfang Dagger",
        Passive_ = "WpnVenomfang",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" }
    },
    [47] = {
        ItemId = 47,
        Name = "Wardstone Talisman Craft",
        ItemName = "Wardstone Talisman",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 3,
        CraftItemId = 48,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Iron = 2,
            Scrap = 3,
            ["Ward Stone"] = 1
        }
    },
    [48] = {
        ItemId = 48,
        Name = "Wardstone Talisman",
        ItemName = "Wardstone Talisman",
        Description_ = "A Ward Stone set in an iron frame and hung from a belt. The runes still hum against the rot.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Healing = 13
        }
    },
    [49] = {
        ItemId = 49,
        Name = "Glowcap",
        ItemName = "Glowcap",
        Description_ = "A pale mushroom that glows faintly in the dark.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [50] = {
        ItemId = 50,
        Name = "Grizzle\'s Fang Necklace",
        ItemName = "Grizzle\'s Fang Necklace",
        Description_ = "A cord strung with one of Old Grizzle\'s fangs, still stained.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigGrizzleFang",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 5
        }
    },
    [51] = {
        ItemId = 51,
        Name = "Mother\'s Silk Shroud",
        ItemName = "Mother\'s Silk Shroud",
        Description_ = "A shimmering cloak of brood silk.",
        Class = "Equipment",
        Category = "Back",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigSilkShroud",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 3
        }
    },
    [52] = {
        ItemId = 52,
        Name = "Plunderer\'s Purse",
        ItemName = "Plunderer\'s Purse",
        Description_ = "Vane the Red\'s own coin belt.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigPlunder",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Lifesteal = 2
        }
    },
    [53] = {
        ItemId = 53,
        Name = "Hollowheart Charm Craft",
        ItemName = "Hollowheart Charm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 54,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            ["Hollow Splinter"] = 3,
            ["Ward Stone"] = 1
        }
    },
    [54] = {
        ItemId = 54,
        Name = "Hollowheart Charm",
        ItemName = "Hollowheart Charm",
        Description_ = "A splinter of rot bound inside a ward-stone cage.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "HollowHunger",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 5,
            Lifesteal = 2.5
        }
    },
    [55] = {
        ItemId = 55,
        Name = "Grizzled Bearhide Craft",
        ItemName = "Grizzled Bearhide",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 56,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Bear Hide"] = 1,
            Claws = 3,
            Fang = 3,
            Hide = 4
        }
    },
    [56] = {
        ItemId = 56,
        Name = "Grizzled Bearhide",
        ItemName = "Grizzled Bearhide",
        Description_ = "A bear\'s whole hide, claws still on, lashed over iron rings.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Overbear",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" },
        Stats_ = {
            CritDamage = 10,
            MaxHealth = 10,
            PhysDamage = 5
        }
    },
    [57] = {
        ItemId = 57,
        Name = "Elk Horn",
        ItemName = "Elk Horn",
        Description_ = "A horn of pale bone ringed in gold, given by the divine elk you saved. Blow it on your turn in battle and the elk answers once, healing every hero for 40% of their maximum health. The horn crumbles after.",
        Class = "",
        Category = "Potions",
        Tier = 4,
        Quantity = 1,
        QuantityLimit = 5,
        CombatAction_ = "ElkCall",
        ItemImage_ = ""
    },
    [58] = {
        ItemId = 58,
        Name = "Amber",
        ItemName = "Amber",
        Description_ = "Old resin gone hard and golden, with a gnat caught inside.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [59] = {
        ItemId = 59,
        Name = "Alpha Pelt",
        ItemName = "Alpha Pelt",
        Description_ = "The Dire Wolf\'s grey pelt, thick and scarred.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [60] = {
        ItemId = 60,
        Name = "Troll Tusk",
        ItemName = "Troll Tusk",
        Description_ = "A yellowed tusk pried from the Bridge Troll\'s jaw.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [61] = {
        ItemId = 61,
        Name = "Raven Feather",
        ItemName = "Raven Feather",
        Description_ = "A long black flight feather from a carrion raven.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [62] = {
        ItemId = 62,
        Name = "Smith\'s Sword Craft",
        ItemName = "Smith\'s Sword",
        Description_ = "A plain sword of forest iron.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 63,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Coal = 2,
            Hide = 1,
            Iron = 4,
            Scrap = 3
        }
    },
    [63] = {
        ItemId = 63,
        Name = "Smith\'s Sword",
        ItemName = "Smith\'s Sword",
        Description_ = "A plain sword of forest iron, a little heavier than the blade you started with.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Smith\'s Sword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" }
    },
    [64] = {
        ItemId = 64,
        Name = "Chieftain\'s Broadsword",
        ItemName = "Chieftain\'s Broadsword",
        Description_ = "A broadsword from the Red Rags\' strongbox, notched from a hundred toll disputes.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Chieftain\'s Broadsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" }
    },
    [65] = {
        ItemId = 65,
        Name = "Curved Dagger Craft",
        ItemName = "Curved Dagger",
        Description_ = "A wicked curved blade with a fang-wrapped grip.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 66,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Fang = 3,
            Hide = 1,
            Iron = 3,
            Scrap = 3
        }
    },
    [66] = {
        ItemId = 66,
        Name = "Curved Dagger",
        ItemName = "Curved Dagger",
        Description_ = "A wicked curved blade with a fang-wrapped grip.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Curved Dagger",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" }
    },
    [67] = {
        ItemId = 67,
        Name = "Gloomthorn Stiletto Craft",
        ItemName = "Gloomthorn Stiletto",
        Description_ = "A thin black blade grown from rot-hardened wood.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 68,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            ["Fey Cloth"] = 1,
            ["Hollow Splinter"] = 3,
            Iron = 3,
            Scrap = 3
        }
    },
    [68] = {
        ItemId = 68,
        Name = "Gloomthorn Stiletto",
        ItemName = "Gloomthorn Stiletto",
        Description_ = "A thin black blade grown from rot-hardened wood.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Gloomthorn Stiletto",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" }
    },
    [69] = {
        ItemId = 69,
        Name = "Iron Knuckles Craft",
        ItemName = "Iron Knuckles",
        Description_ = "Iron rings riveted over the wraps.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 70,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Iron = 3,
            Scrap = 2
        }
    },
    [70] = {
        ItemId = 70,
        Name = "Iron Knuckles",
        ItemName = "Iron Knuckles",
        Description_ = "Iron rings riveted over the wraps.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Iron Knuckles",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [71] = {
        ItemId = 71,
        Name = "Amber Cestus Craft",
        ItemName = "Amber Cestus",
        Description_ = "Leather and iron bound around a fist-sized lump of amber.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 72,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Hide = 2,
            Iron = 4,
            Scrap = 3
        }
    },
    [72] = {
        ItemId = 72,
        Name = "Amber Cestus",
        ItemName = "Amber Cestus",
        Description_ = "Leather and iron bound around a fist-sized lump of amber.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Amber Cestus",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [73] = {
        ItemId = 73,
        Name = "Grizzleclaw Gauntlet Craft",
        ItemName = "Grizzleclaw Gauntlet",
        Description_ = "Old Grizzle\'s claws set into a bearhide gauntlet.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 74,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Bear Hide"] = 2,
            Claws = 4,
            ["Hollow Splinter"] = 1,
            Iron = 3,
            Fang = 2
        }
    },
    [74] = {
        ItemId = 74,
        Name = "Grizzleclaw Gauntlet",
        ItemName = "Grizzleclaw Gauntlet",
        Description_ = "Old Grizzle\'s claws set into a bearhide gauntlet.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Grizzleclaw Gauntlet",
        Passive_ = "WpnGrizzleclaw",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [75] = {
        ItemId = 75,
        Name = "Tuskbreaker Knuckles Craft",
        ItemName = "Tuskbreaker Knuckles",
        Description_ = "Knuckles carved from the Bridge Troll\'s tusk.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 76,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Hide = 2,
            Iron = 3,
            ["Troll Tusk"] = 1,
            Scrap = 3
        }
    },
    [76] = {
        ItemId = 76,
        Name = "Tuskbreaker Knuckles",
        ItemName = "Tuskbreaker Knuckles",
        Description_ = "Knuckles carved from the Bridge Troll\'s tusk.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Tuskbreaker Knuckles",
        Passive_ = "WpnTuskbreaker",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [77] = {
        ItemId = 77,
        Name = "Plunderer\'s Knuckles",
        ItemName = "Plunderer\'s Knuckles",
        Description_ = "Gold-plated knuckles from Vane the Red\'s stash.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Plunderer\'s Knuckles",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [78] = {
        ItemId = 78,
        Name = "Hedgewood Staff Craft",
        ItemName = "Hedgewood Staff",
        Description_ = "A crooked hedgewood staff with glowcaps tied to its head.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 79,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Glowcap = 2,
            Iron = 1,
            Scrap = 3
        }
    },
    [79] = {
        ItemId = 79,
        Name = "Hedgewood Staff",
        ItemName = "Hedgewood Staff",
        Description_ = "A crooked hedgewood staff with glowcaps tied to its head.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Hedgewood Staff",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" }
    },
    [80] = {
        ItemId = 80,
        Name = "Sapphire Staff Craft",
        ItemName = "Sapphire Staff",
        Description_ = "A banded staff crowned with a cold sapphire.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 81,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Iron = 2,
            Sapphire = 1,
            Scrap = 3
        }
    },
    [81] = {
        ItemId = 81,
        Name = "Sapphire Staff",
        ItemName = "Sapphire Staff",
        Description_ = "A banded staff crowned with a cold sapphire.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Sapphire Staff",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" }
    },
    [82] = {
        ItemId = 82,
        Name = "Runestone Staff Craft",
        ItemName = "Runestone Staff",
        Description_ = "A shrine ward stone bound to an iron haft.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 83,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Coal = 1,
            Iron = 3,
            ["Ward Stone"] = 1,
            Scrap = 3
        }
    },
    [83] = {
        ItemId = 83,
        Name = "Runestone Staff",
        ItemName = "Runestone Staff",
        Description_ = "A shrine ward stone bound to an iron haft.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Runestone Staff",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" }
    },
    [84] = {
        ItemId = 84,
        Name = "Feywoven Staff Craft",
        ItemName = "Feywoven Staff",
        Description_ = "Fey cloth wound around a pale staff and trimmed with raven feathers.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 85,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Fey Cloth"] = 3,
            Glowcap = 2,
            ["Raven Feather"] = 2
        }
    },
    [85] = {
        ItemId = 85,
        Name = "Feywoven Staff",
        ItemName = "Feywoven Staff",
        Description_ = "Fey cloth wound around a pale staff and trimmed with raven feathers.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Feywoven Staff",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" }
    },
    [86] = {
        ItemId = 86,
        Name = "Pit Fighter\'s Garb Craft",
        ItemName = "Pit Fighter\'s Garb",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 87,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            Fang = 2,
            Hide = 5,
            ["Rockmite Shell"] = 2
        }
    },
    [87] = {
        ItemId = 87,
        Name = "Pit Fighter\'s Garb",
        ItemName = "Pit Fighter\'s Garb",
        Description_ = "Wrapped hide and shell-plated shoulders from the fighting pits.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "HardToHit",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" },
        Stats_ = {
            DodgeChance = 3,
            MaxHealth = 13,
            PhysDamage = 4
        }
    },
    [90] = {
        ItemId = 90,
        Name = "Fanged Headwrap Craft",
        ItemName = "Fanged Headwrap",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 91,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Fang = 3
        }
    },
    [91] = {
        ItemId = 91,
        Name = "Fanged Headwrap",
        ItemName = "Fanged Headwrap",
        Description_ = "A cloth headwrap strung with fangs.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" },
        Stats_ = {
            CritChance = 2,
            CritDamage = 5,
            MaxHealth = 3
        }
    },
    [92] = {
        ItemId = 92,
        Name = "Feywoven Robes Craft",
        ItemName = "Feywoven Robes",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 93,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 5,
            ["Fey Cloth"] = 1,
            Glowcap = 2,
            ["Raven Feather"] = 1
        }
    },
    [93] = {
        ItemId = 93,
        Name = "Feywoven Robes",
        ItemName = "Feywoven Robes",
        Description_ = "Hedge-mage robes rewoven with fey cloth.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Leyline",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" },
        Stats_ = {
            MagicDamage = 8,
            MaxHealth = 4,
            MaxMana = 15
        }
    },
    [94] = {
        ItemId = 94,
        Name = "Hedge-Mage\'s Hat Craft",
        ItemName = "Hedge-Mage\'s Hat",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 95,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            ["Raven Feather"] = 1
        }
    },
    [95] = {
        ItemId = 95,
        Name = "Hedge-Mage\'s Hat",
        ItemName = "Hedge-Mage\'s Hat",
        Description_ = "A wide, floppy hat with a raven feather in the band.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" },
        Stats_ = {
            MagicDamage = 3,
            ManaRegen = 4,
            MaxMana = 3
        }
    },
    [96] = {
        ItemId = 96,
        Name = "Spellbound Sash Craft",
        ItemName = "Spellbound Sash",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 1,
        CraftItemId = 97,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            ["Fey Cloth"] = 1,
            Glowcap = 1
        }
    },
    [97] = {
        ItemId = 97,
        Name = "Spellbound Sash",
        ItemName = "Spellbound Sash",
        Description_ = "A fey cloth sash stitched with glowing thread.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            ManaRegen = 9
        }
    },
    [98] = {
        ItemId = 98,
        Name = "Trollhide Bulwark Craft",
        ItemName = "Trollhide Bulwark",
        Description_ = "A tower shield of troll hide stretched over iron, with the tusk mounted as a boss.",
        Class = "CraftItem",
        Category = "OffHand",
        Tier = 3,
        CraftItemId = 99,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Hide = 3,
            Iron = 2,
            ["Troll Tusk"] = 1,
            Fang = 2
        }
    },
    [99] = {
        ItemId = 99,
        Name = "Trollhide Bulwark",
        ItemName = "Trollhide Bulwark",
        Description_ = "A tower shield of troll hide stretched over iron, with the tusk mounted as a boss.",
        Class = "Equipment",
        Category = "OffHand",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Kind_ = "Shield",
        Passive_ = "WpnTrollhide",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockAmount = 10,
            BlockChance = 4,
            Threat = 200
        },
        Classes_ = { "Warrior" }
    },
    [100] = {
        ItemId = 100,
        Name = "Packleader\'s Cloak Craft",
        ItemName = "Packleader\'s Cloak",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 2,
        CraftItemId = 101,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Alpha Pelt"] = 1,
            Fang = 2,
            Hide = 2
        }
    },
    [101] = {
        ItemId = 101,
        Name = "Packleader\'s Cloak",
        ItemName = "Packleader\'s Cloak",
        Description_ = "The Dire Wolf\'s pelt worn as a cloak, its jaw over your brow.",
        Class = "Equipment",
        Category = "Back",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 6,
            MaxHealth = 1
        }
    },
    [102] = {
        ItemId = 102,
        Name = "Travel Boots Craft",
        ItemName = "Travel Boots",
        Description_ = "",
        Class = "CraftItem",
        Category = "Boots",
        Tier = 1,
        CraftItemId = 103,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Fang = 1,
            Hide = 2
        }
    },
    [103] = {
        ItemId = 103,
        Name = "Travel Boots",
        ItemName = "Travel Boots",
        Description_ = "Sturdy hide boots made for long roads.",
        Class = "Equipment",
        Category = "Boots",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 1,
            InitiativeBonus = 6,
            MaxHealth = 3
        }
    },
    [104] = {
        ItemId = 104,
        Name = "Coalforged Belt Craft",
        ItemName = "Coalforged Belt",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 1,
        CraftItemId = 105,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Coal = 2,
            Hide = 1,
            Iron = 2,
            Scrap = 2
        }
    },
    [105] = {
        ItemId = 105,
        Name = "Coalforged Belt",
        ItemName = "Coalforged Belt",
        Description_ = "A wide belt with plates hammered out over a coal fire.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Healing = 9
        }
    },
    [106] = {
        ItemId = 106,
        Name = "Fang Charm Craft",
        ItemName = "Fang Charm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 1,
        CraftItemId = 107,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Fang = 3
        }
    },
    [107] = {
        ItemId = 107,
        Name = "Fang Charm",
        ItemName = "Fang Charm",
        Description_ = "Three wolf fangs on a cord.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 8
        }
    },
    [108] = {
        ItemId = 108,
        Name = "Iron Band Craft",
        ItemName = "Iron Band",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 1,
        CraftItemId = 109,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Iron = 2,
            Scrap = 2
        }
    },
    [109] = {
        ItemId = 109,
        Name = "Iron Band",
        ItemName = "Iron Band",
        Description_ = "A plain iron ring, hammered out at the camp forge.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritDamage = 5,
            PhysDamage = 3
        }
    },
    [110] = {
        ItemId = 110,
        Name = "Ruby Ring Craft",
        ItemName = "Ruby Ring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 2,
        CraftItemId = 111,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Iron = 2,
            Ruby = 1,
            Scrap = 3
        }
    },
    [111] = {
        ItemId = 111,
        Name = "Ruby Ring",
        ItemName = "Ruby Ring",
        Description_ = "An iron ring set with a ruby.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritDamage = 4,
            PhysDamage = 5
        }
    },
    [112] = {
        ItemId = 112,
        Name = "Sapphire Ring Craft",
        ItemName = "Sapphire Ring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 2,
        CraftItemId = 113,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Iron = 2,
            Sapphire = 1,
            Scrap = 3
        }
    },
    [113] = {
        ItemId = 113,
        Name = "Sapphire Ring",
        ItemName = "Sapphire Ring",
        Description_ = "An iron ring set with a sapphire.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 1,
            MagicDamage = 5
        }
    },
    [114] = {
        ItemId = 114,
        Name = "Emerald Ring Craft",
        ItemName = "Emerald Ring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 2,
        CraftItemId = 115,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Emerald = 1,
            Iron = 2,
            Scrap = 3
        }
    },
    [115] = {
        ItemId = 115,
        Name = "Emerald Ring",
        ItemName = "Emerald Ring",
        Description_ = "An iron ring set with an emerald.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 4,
            CritDamage = 8
        }
    },
    [116] = {
        ItemId = 116,
        Name = "Amber Ring Craft",
        ItemName = "Amber Ring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 2,
        CraftItemId = 117,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Coal = 1,
            Iron = 2,
            Scrap = 3
        }
    },
    [117] = {
        ItemId = 117,
        Name = "Amber Ring",
        ItemName = "Amber Ring",
        Description_ = "An iron ring set with amber.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 1,
            CritDamage = 4,
            HolyDamage = 4
        }
    },
    [118] = {
        ItemId = 118,
        Name = "Raven-Feather Cloak Craft",
        ItemName = "Raven-Feather Cloak",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 1,
        CraftItemId = 119,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            ["Raven Feather"] = 3
        }
    },
    [119] = {
        ItemId = 119,
        Name = "Raven-Feather Cloak",
        ItemName = "Raven-Feather Cloak",
        Description_ = "A short cloak sewn with black raven feathers.",
        Class = "Equipment",
        Category = "Back",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 4,
            MaxHealth = 1
        }
    },
    [120] = {
        ItemId = 120,
        Name = "Widow\'s Band Craft",
        ItemName = "Widow\'s Band",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 3,
        CraftItemId = 121,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Brood Silk"] = 1,
            Iron = 1,
            Scrap = 3,
            ["Venom Gland"] = 1
        }
    },
    [121] = {
        ItemId = 121,
        Name = "Widow\'s Band",
        ItemName = "Widow\'s Band",
        Description_ = "A silk-wrapped ring with a hollow stone full of the Mother Spider\'s venom. Your Strike leaves poison behind.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Envenom",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 3
        }
    },
    [122] = {
        ItemId = 122,
        Name = "Healing Draught Craft",
        ItemName = "Healing Draught",
        Description_ = "A cloudy draught of crushed glowcap.",
        Class = "CraftItem",
        Category = "Potions",
        Tier = 1,
        CraftItemId = 123,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Glowcap = 1
        }
    },
    [123] = {
        ItemId = 123,
        Name = "Healing Draught",
        ItemName = "Healing Draught",
        Description_ = "A cloudy draught of crushed glowcap. Drink it on your turn in battle to heal 30% of your maximum health.",
        Class = "",
        Category = "Potions",
        Tier = 1,
        Quantity = 1,
        QuantityLimit = 3,
        CombatAction_ = "HealingDraught",
        ItemImage_ = ""
    },
    [247] = {
        ItemId = 247,
        Name = "Honeycomb",
        ItemName = "Honeycomb",
        Description_ = "A dripping slab of wild comb, still warm from the hive. Eat it on your turn in battle to heal 30% of your maximum health.",
        Class = "",
        Category = "Potions",
        Tier = 1,
        Quantity = 1,
        QuantityLimit = 3,
        CombatAction_ = "HealingDraught",
        ItemImage_ = "rbxassetid://128085997317942"
    },
    [124] = {
        ItemId = 124,
        Name = "Mana Tonic Craft",
        ItemName = "Mana Tonic",
        Description_ = "A bitter blue tonic that fizzes on the tongue.",
        Class = "CraftItem",
        Category = "Potions",
        Tier = 1,
        CraftItemId = 125,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Glowcap = 2
        }
    },
    [125] = {
        ItemId = 125,
        Name = "Mana Tonic",
        ItemName = "Mana Tonic",
        Description_ = "A bitter blue tonic that fizzes on the tongue. Drink it on your turn in battle to restore 30 mana.",
        Class = "",
        Category = "Potions",
        Tier = 1,
        Quantity = 1,
        QuantityLimit = 3,
        CombatAction_ = "ManaTonic",
        ItemImage_ = ""
    },
    [126] = {
        ItemId = 126,
        Name = "Antivenom Craft",
        ItemName = "Antivenom",
        Description_ = "A spider\'s own poison, boiled down into an antidote.",
        Class = "CraftItem",
        Category = "Potions",
        Tier = 2,
        CraftItemId = 127,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Glowcap = 1,
            ["Poison Sac"] = 1
        }
    },
    [127] = {
        ItemId = 127,
        Name = "Antivenom",
        ItemName = "Antivenom",
        Description_ = "A spider\'s own poison, boiled down into an antidote. Drink it on your turn in battle to clear Poison and Bleed.",
        Class = "",
        Category = "Potions",
        Tier = 2,
        Quantity = 1,
        QuantityLimit = 3,
        CombatAction_ = "Antivenom",
        ItemImage_ = ""
    },
    [128] = {
        ItemId = 128,
        Name = "Shrapnel Pot Craft",
        ItemName = "Shrapnel Pot",
        Description_ = "A clay pot packed with scrap and coal dust.",
        Class = "CraftItem",
        Category = "Potions",
        Tier = 1,
        CraftItemId = 129,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Coal = 1,
            Scrap = 2
        }
    },
    [129] = {
        ItemId = 129,
        Name = "Shrapnel Pot",
        ItemName = "Shrapnel Pot",
        Description_ = "A clay pot packed with scrap and coal dust. Throw it on your turn in battle to deal 5 damage to every enemy.",
        Class = "",
        Category = "Potions",
        Tier = 1,
        Quantity = 1,
        QuantityLimit = 3,
        CombatAction_ = "ShrapnelPot",
        ItemImage_ = ""
    },
    [130] = {
        ItemId = 130,
        Disabled_ = true,
        Name = "Rousing Salts Craft",
        ItemName = "Rousing Salts",
        Description_ = "Sharp-smelling salts.",
        Class = "CraftItem",
        Category = "Potions",
        Tier = 2,
        CraftItemId = 131,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            ["Fey Cloth"] = 2,
            Glowcap = 3
        }
    },
    [131] = {
        ItemId = 131,
        Disabled_ = true,
        Name = "Rousing Salts",
        ItemName = "Rousing Salts",
        Description_ = "Sharp-smelling salts. Use them on your turn in battle to revive a fallen ally at 25% health. You can only carry one.",
        Class = "",
        Category = "Potions",
        Tier = 2,
        Quantity = 1,
        QuantityLimit = 1,
        FixedLimit = true,
        CombatAction_ = "RousingSalts",
        ItemImage_ = ""
    },
    [850] = {
        ItemId = 850,
        Name = "Blasting Charge",
        ItemName = "Blasting Charge",
        Description_ = "A powder charge from Harold, wrapped in oilcloth with a short fuse. Throw it on your turn in battle to deal 12 damage to every enemy. You can only carry one.",
        Class = "",
        Category = "Potions",
        Tier = 3,
        Quantity = 1,
        QuantityLimit = 1,
        FixedLimit = true,
        CombatAction_ = "BlastingCharge",
        ItemImage_ = "rbxassetid://118194705057875"
    },
    [136] = {
        ItemId = 136,
        Name = "Nightshade Leathers Craft",
        ItemName = "Nightshade Leathers",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 137,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Hide = 4,
            Nightshade = 3,
            ["Poison Sac"] = 2
        }
    },
    [137] = {
        ItemId = 137,
        Name = "Nightshade Leathers",
        ItemName = "Nightshade Leathers",
        Description_ = "Dark leathers steeped in nightshade.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SlipAway",
        Model_ = "NightshadeLeathers",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" },
        Stats_ = {
            CritChance = 4,
            DodgeChance = 4,
            InitiativeBonus = 5,
            MaxHealth = 6,
            PhysDamage = 3
        }
    },
    [142] = {
        ItemId = 142,
        Name = "Bloodletter\'s Mask Craft",
        ItemName = "Bloodletter\'s Mask",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 143,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Fang = 2,
            Hide = 2
        }
    },
    [143] = {
        ItemId = 143,
        Name = "Bloodletter\'s Mask",
        ItemName = "Bloodletter\'s Mask",
        Description_ = "A stitched hide mask with a fang across the mouth.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" },
        Stats_ = {
            CritChance = 1,
            MaxHealth = 4,
            PhysDamage = 3
        }
    },
    [144] = {
        ItemId = 144,
        Name = "Cutthroat\'s Leathers Craft",
        ItemName = "Cutthroat\'s Leathers",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 145,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Brood Fang"] = 1,
            Cloth = 2,
            Fang = 2,
            Hide = 5
        }
    },
    [145] = {
        ItemId = 145,
        Name = "Cutthroat\'s Leathers",
        ItemName = "Cutthroat\'s Leathers",
        Description_ = "Close-cut leathers with a brood fang sewn into each knife loop.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "LingeringCuts",
        Model_ = "CutthroatsLeathers",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" },
        Stats_ = {
            CritChance = 3,
            DodgeChance = 1,
            MaxHealth = 8,
            PhysDamage = 6
        }
    },
    [150] = {
        ItemId = 150,
        Name = "Rimeward Circlet Craft",
        ItemName = "Rimeward Circlet",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 151,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Iron = 1,
            Sapphire = 1,
            Scrap = 3
        }
    },
    [151] = {
        ItemId = 151,
        Name = "Rimeward Circlet",
        ItemName = "Rimeward Circlet",
        Description_ = "A thin iron band set with a pale sapphire, rimed with frost.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "HelmRimeward",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" },
        Stats_ = {
            InitiativeBonus = 5,
            MagicDamage = 4,
            MaxMana = 5
        }
    },
    [152] = {
        ItemId = 152,
        Name = "Rimeward Robes Craft",
        ItemName = "Rimeward Robes",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 153,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 5,
            Glowcap = 1,
            ["Raven Feather"] = 1,
            Sapphire = 1
        }
    },
    [153] = {
        ItemId = 153,
        Name = "Rimeward Robes",
        ItemName = "Rimeward Robes",
        Description_ = "Pale robes stitched with frost-blue fey thread.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Hoarfrost",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" },
        Stats_ = {
            MagicDamage = 6,
            ManaRegen = 6,
            MaxHealth = 9,
            MaxMana = 3
        }
    },
    [158] = {
        ItemId = 158,
        Name = "Ironjaw Headguard Craft",
        ItemName = "Ironjaw Headguard",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 159,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Hide = 2,
            Iron = 2,
            ["Rockmite Shell"] = 2
        }
    },
    [159] = {
        ItemId = 159,
        Name = "Ironjaw Headguard",
        ItemName = "Ironjaw Headguard",
        Description_ = "A padded headguard with an iron jaw plate.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" },
        Stats_ = {
            BlockChance = 1,
            MaxHealth = 4,
            PhysDamage = 3
        }
    },
    [160] = {
        ItemId = 160,
        Name = "Tuskbreaker Garb Craft",
        ItemName = "Tuskbreaker Garb",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 161,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Claws = 2,
            Fang = 3,
            Hide = 4,
            ["Troll Tusk"] = 1
        }
    },
    [161] = {
        ItemId = 161,
        Name = "Tuskbreaker Garb",
        ItemName = "Tuskbreaker Garb",
        Description_ = "A bear-hide vest with a troll\'s tusk bound across the chest.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Bonebreaker",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" },
        Stats_ = {
            CritDamage = 8,
            MaxHealth = 9,
            PhysDamage = 6
        }
    },
    [596] = {
        ItemId = 596,
        Name = "Pyrebound Wraps Craft",
        ItemName = "Pyrebound Wraps",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 597,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            Glowcap = 2,
            Hide = 5,
            ["Wicker Twine"] = 2
        }
    },
    [597] = {
        ItemId = 597,
        Name = "Pyrebound Wraps",
        ItemName = "Pyrebound Wraps",
        Description_ = "Hide wraps bound tight with the Wickermother\'s green twine.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SharedPyre",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Devourer" },
        Stats_ = {
            BlockChance = 3,
            MaxHealth = 13,
            PhysDamage = 3
        }
    },
    [598] = {
        ItemId = 598,
        Name = "Hexbrand Garb Craft",
        ItemName = "Hexbrand Garb",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 599,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Claws = 2,
            Fang = 3,
            Hide = 4,
            ["Hex Stone"] = 1
        }
    },
    [599] = {
        ItemId = 599,
        Name = "Hexbrand Garb",
        ItemName = "Hexbrand Garb",
        Description_ = "A scorched leather vest with a coven\'s hex stone stitched over the heart.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "HungryFlame",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Devourer" },
        Stats_ = {
            CritDamage = 8,
            MaxHealth = 9,
            PhysDamage = 6
        }
    },
    [162] = {
        ItemId = 162,
        Name = "Tusk Torc Craft",
        ItemName = "Tusk Torc",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 163,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Iron = 2,
            Scrap = 3,
            ["Troll Tusk"] = 1
        }
    },
    [163] = {
        ItemId = 163,
        Name = "Tusk Torc",
        ItemName = "Tusk Torc",
        Description_ = "The Bridge Troll\'s tusk bent into an iron torc.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 8,
            MaxMana = 6
        }
    },
    [166] = {
        ItemId = 166,
        Name = "Lightkeeper\'s Cowl Craft",
        ItemName = "Lightkeeper\'s Cowl",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 167,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Glowcap = 1
        }
    },
    [167] = {
        ItemId = 167,
        Name = "Lightkeeper\'s Cowl",
        ItemName = "Lightkeeper\'s Cowl",
        Description_ = "A pale cowl with glowcap stitching at the brow.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" },
        Stats_ = {
            Healing = 6,
            MaxHealth = 3,
            MaxMana = 5
        }
    },
    [168] = {
        ItemId = 168,
        Name = "Lightkeeper\'s Vestments Craft",
        ItemName = "Lightkeeper\'s Vestments",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 169,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Cloth = 5,
            Glowcap = 2,
            Hide = 2
        }
    },
    [169] = {
        ItemId = 169,
        Name = "Lightkeeper\'s Vestments",
        ItemName = "Lightkeeper\'s Vestments",
        Description_ = "Plain vestments worn soft by long vigils.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Sanctuary",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" },
        Stats_ = {
            Healing = 11,
            ManaRegen = 5,
            MaxHealth = 9,
            MaxMana = 5
        }
    },
    [170] = {
        ItemId = 170,
        Name = "Lightkeeper\'s Cord Craft",
        ItemName = "Lightkeeper\'s Cord",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 2,
        CraftItemId = 171,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Cloth = 1,
            ["Fey Cloth"] = 1
        }
    },
    [171] = {
        ItemId = 171,
        Name = "Lightkeeper\'s Cord",
        ItemName = "Lightkeeper\'s Cord",
        Description_ = "A knotted cord with an amber bead for every life saved.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Healing = 8,
            ManaRegen = 6
        }
    },
    [174] = {
        ItemId = 174,
        Name = "Inquisitor\'s Hood Craft",
        ItemName = "Inquisitor\'s Hood",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 175,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Cloth = 2,
            Iron = 1,
            ["Raven Feather"] = 1
        }
    },
    [175] = {
        ItemId = 175,
        Name = "Inquisitor\'s Hood",
        ItemName = "Inquisitor\'s Hood",
        Description_ = "A deep black hood with an iron clasp.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "HelmInquisitor",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" },
        Stats_ = {
            CritChance = 1,
            HolyDamage = 4,
            MaxMana = 5
        }
    },
    [176] = {
        ItemId = 176,
        Name = "Inquisitor\'s Coat Craft",
        ItemName = "Inquisitor\'s Coat",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 177,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            Iron = 3,
            Scrap = 4,
            ["Ward Stone"] = 1
        }
    },
    [177] = {
        ItemId = 177,
        Name = "Inquisitor\'s Coat",
        ItemName = "Inquisitor\'s Coat",
        Description_ = "A long coat with iron plates sewn under the lining.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Verdict",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" },
        Stats_ = {
            CritChance = 1,
            HolyDamage = 8,
            MaxHealth = 9
        }
    },
    [178] = {
        ItemId = 178,
        Name = "Inquisitor\'s Signet Craft",
        ItemName = "Inquisitor\'s Signet",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 2,
        CraftItemId = 179,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            Iron = 1,
            Scrap = 3,
            ["Ward Stone"] = 1
        }
    },
    [179] = {
        ItemId = 179,
        Name = "Inquisitor\'s Signet",
        ItemName = "Inquisitor\'s Signet",
        Description_ = "A heavy iron signet with a ward stone pressed into the face.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritDamage = 4,
            HolyDamage = 5
        }
    },
    [182] = {
        ItemId = 182,
        Name = "Hawkeye Hood Craft",
        ItemName = "Hawkeye Hood",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 183,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Fang = 1,
            Hide = 2,
            ["Raven Feather"] = 1
        }
    },
    [183] = {
        ItemId = 183,
        Name = "Hawkeye Hood",
        ItemName = "Hawkeye Hood",
        Description_ = "A short hood that keeps the sun out of your eyes.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "HelmHawkeye",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" },
        Stats_ = {
            CritChance = 4,
            InitiativeBonus = 5,
            MaxHealth = 3
        }
    },
    [184] = {
        ItemId = 184,
        Name = "Falconer\'s Leathers Craft",
        ItemName = "Falconer\'s Leathers",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 185,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Fang = 2,
            Hide = 4,
            ["Raven Feather"] = 3
        }
    },
    [185] = {
        ItemId = 185,
        Name = "Falconer\'s Leathers",
        ItemName = "Falconer\'s Leathers",
        Description_ = "Trim hunting leathers with a mantle of black feathers, cut free at the bow arm.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "CalledShot",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" },
        Stats_ = {
            CritChance = 4,
            CritDamage = 10,
            InitiativeBonus = 5,
            MaxHealth = 8,
            PhysDamage = 3
        }
    },
    [190] = {
        ItemId = 190,
        Name = "Stalker\'s Mask Craft",
        ItemName = "Stalker\'s Mask",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 191,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Brood Silk"] = 1,
            Cloth = 1,
            Fang = 2,
            Hide = 2
        }
    },
    [191] = {
        ItemId = 191,
        Name = "Stalker\'s Mask",
        ItemName = "Stalker\'s Mask",
        Description_ = "A moss-dyed mask with brood silk over the eyes.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" },
        Stats_ = {
            DodgeChance = 2,
            MaxHealth = 3,
            PhysDamage = 3
        }
    },
    [192] = {
        ItemId = 192,
        Name = "Silkstalker Leathers Craft",
        ItemName = "Silkstalker Leathers",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 193,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Brood Silk"] = 1,
            Cloth = 2,
            Fang = 2,
            Hide = 4
        }
    },
    [193] = {
        ItemId = 193,
        Name = "Silkstalker Leathers",
        ItemName = "Silkstalker Leathers",
        Description_ = "Moss-dyed leathers lined with brood silk.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Tripwire",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" },
        Stats_ = {
            DodgeChance = 4,
            InitiativeBonus = 5,
            MaxHealth = 11,
            PhysDamage = 3
        }
    },
    [194] = {
        ItemId = 194,
        Name = "Pelt-Wrapped Boots Craft",
        ItemName = "Pelt-Wrapped Boots",
        Description_ = "",
        Class = "CraftItem",
        Category = "Boots",
        Tier = 2,
        CraftItemId = 195,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Alpha Pelt"] = 1,
            Cloth = 1,
            Fang = 2,
            Hide = 2
        }
    },
    [195] = {
        ItemId = 195,
        Name = "Pelt-Wrapped Boots",
        ItemName = "Pelt-Wrapped Boots",
        Description_ = "Boots wrapped in the Dire Wolf\'s pelt.",
        Class = "Equipment",
        Category = "Boots",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearGrit",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 1,
            InitiativeBonus = 6,
            MaxHealth = 3
        }
    },
    [198] = {
        ItemId = 198,
        Name = "Iron Studs Craft",
        ItemName = "Iron Studs",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 1,
        CraftItemId = 199,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Iron = 1,
            Scrap = 1
        }
    },
    [199] = {
        ItemId = 199,
        Name = "Iron Studs",
        ItemName = "Iron Studs",
        Description_ = "A pair of plain iron studs.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 5
        }
    },
    [200] = {
        ItemId = 200,
        Name = "Glowcap Drops Craft",
        ItemName = "Glowcap Drops",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 1,
        CraftItemId = 201,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Glowcap = 1
        }
    },
    [201] = {
        ItemId = 201,
        Name = "Glowcap Drops",
        ItemName = "Glowcap Drops",
        Description_ = "Dried glowcaps set in wire.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 1,
            MaxMana = 8
        }
    },
    [202] = {
        ItemId = 202,
        Name = "Fang Earring Craft",
        ItemName = "Fang Earring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 1,
        CraftItemId = 203,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Fang = 2,
            Scrap = 1
        }
    },
    [203] = {
        ItemId = 203,
        Name = "Fang Earring",
        ItemName = "Fang Earring",
        Description_ = "A wolf fang hung from a scrap hoop.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritDamage = 3,
            PhysDamage = 3
        }
    },
    [204] = {
        ItemId = 204,
        Name = "Sapphire Earring Craft",
        ItemName = "Sapphire Earring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 2,
        CraftItemId = 205,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Iron = 1,
            Sapphire = 1,
            Scrap = 3
        }
    },
    [205] = {
        ItemId = 205,
        Name = "Sapphire Earring",
        ItemName = "Sapphire Earring",
        Description_ = "A cut sapphire on an iron hook.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MagicDamage = 4,
            MaxMana = 3
        }
    },
    [206] = {
        ItemId = 206,
        Name = "Amber Drop Craft",
        ItemName = "Amber Drop",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 2,
        CraftItemId = 207,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Iron = 1,
            Scrap = 3
        }
    },
    [207] = {
        ItemId = 207,
        Name = "Amber Drop",
        ItemName = "Amber Drop",
        Description_ = "A warm amber drop with a seed caught inside.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            HolyDamage = 3,
            MaxHealth = 4
        }
    },
    [208] = {
        ItemId = 208,
        Name = "Raven-Quill Earring Craft",
        ItemName = "Raven-Quill Earring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 2,
        CraftItemId = 209,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Iron = 1,
            ["Raven Feather"] = 2,
            Scrap = 3
        }
    },
    [209] = {
        ItemId = 209,
        Name = "Raven-Quill Earring",
        ItemName = "Raven-Quill Earring",
        Description_ = "A raven quill tipped in iron.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 3,
            MagicDamage = 3
        }
    },
    [210] = {
        ItemId = 210,
        Name = "Fey-Silver Hoops Craft",
        ItemName = "Fey-Silver Hoops",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 2,
        CraftItemId = 211,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Fey Cloth"] = 1,
            ["Hollow Splinter"] = 1,
            Iron = 2,
            Scrap = 3
        }
    },
    [211] = {
        ItemId = 211,
        Name = "Fey-Silver Hoops",
        ItemName = "Fey-Silver Hoops",
        Description_ = "Thin hoops of iron washed in fey silver.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            HolyDamage = 3,
            MagicDamage = 3
        }
    },
    [224] = {
        ItemId = 224,
        Name = "Pilgrim\'s Psalter Craft",
        ItemName = "Pilgrim\'s Psalter",
        Description_ = "A traveller\'s psalter with iron corners.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 225,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            Glowcap = 1,
            Iron = 1,
            Scrap = 3
        }
    },
    [225] = {
        ItemId = 225,
        Name = "Pilgrim\'s Psalter",
        ItemName = "Pilgrim\'s Psalter",
        Description_ = "A traveller\'s psalter with iron corners.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Pilgrim\'s Psalter",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" }
    },
    [226] = {
        ItemId = 226,
        Name = "Wardstone Codex Craft",
        ItemName = "Wardstone Codex",
        Description_ = "A heavy codex with a ward stone set in its cover.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 227,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Iron = 2,
            ["Ward Stone"] = 1,
            Scrap = 3
        }
    },
    [227] = {
        ItemId = 227,
        Name = "Wardstone Codex",
        ItemName = "Wardstone Codex",
        Description_ = "A heavy codex with a ward stone set in its cover.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Wardstone Codex",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" }
    },
    [228] = {
        ItemId = 228,
        Name = "Hornback Recurve Craft",
        ItemName = "Hornback Recurve",
        Description_ = "A recurve bow backed with horn.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 229,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Claws = 2,
            Hide = 2,
            Iron = 2,
            Fang = 2
        }
    },
    [229] = {
        ItemId = 229,
        Name = "Hornback Recurve",
        ItemName = "Hornback Recurve",
        Description_ = "A recurve bow backed with horn.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Hornback Recurve",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" }
    },
    [230] = {
        ItemId = 230,
        Name = "Stagbone Bow Craft",
        ItemName = "Stagbone Bow",
        Description_ = "A longbow carved from a Hollowed Stag\'s antler.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 231,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Hide = 3,
            ["Hollow Splinter"] = 2,
            Iron = 1,
            Fang = 2
        }
    },
    [231] = {
        ItemId = 231,
        Name = "Stagbone Bow",
        ItemName = "Stagbone Bow",
        Description_ = "A longbow carved from a Hollowed Stag\'s antler.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Stagbone Bow",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" }
    },
    [232] = {
        ItemId = 232,
        Name = "Game Meat",
        ItemName = "Game Meat",
        Description_ = "A fresh cut from a beast. Cook it at the Stewpot.",
        Class = "",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [233] = {
        ItemId = 233,
        Name = "Rockmite Shell",
        ItemName = "Rockmite Shell",
        Description_ = "A curved plate of ore-flecked stone pried off a Rockmite. Light for how hard it is.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [234] = {
        ItemId = 234,
        Name = "Ore Plate",
        ItemName = "Ore Plate",
        Description_ = "A slab of stone and raw ore torn from the Rootmaw\'s hide.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [235] = {
        ItemId = 235,
        Name = "Rootmaw Fang",
        ItemName = "Rootmaw Fang",
        Description_ = "A fang as long as a forearm, worn smooth from chewing through rock.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [236] = {
        ItemId = 236,
        Name = "Deepvein Crystal",
        ItemName = "Deepvein Crystal",
        Description_ = "A pale blue crystal that grows where the Rootmaw has fed.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [237] = {
        ItemId = 237,
        Name = "Veinsplitter Craft",
        ItemName = "Veinsplitter",
        Description_ = "A heavy blade cut from one of the Rootmaw\'s ore plates, with one of its fangs for a pommel.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 238,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Ore Plate"] = 2,
            ["Rootmaw Fang"] = 1,
            Iron = 4,
            Coal = 2
        }
    },
    [238] = {
        ItemId = 238,
        Name = "Veinsplitter",
        ItemName = "Veinsplitter",
        Description_ = "A heavy blade cut from one of the Rootmaw\'s ore plates, with one of its fangs for a pommel.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Veinsplitter",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" }
    },
    [239] = {
        ItemId = 239,
        Name = "Maw Crushers Craft",
        ItemName = "Maw Crushers",
        Description_ = "Knuckles set with the Rootmaw\'s fangs on a bar of its ore hide.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 240,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Rootmaw Fang"] = 2,
            ["Ore Plate"] = 1,
            Iron = 3,
            Hide = 1
        }
    },
    [240] = {
        ItemId = 240,
        Name = "Maw Crushers",
        ItemName = "Maw Crushers",
        Description_ = "Knuckles set with the Rootmaw\'s fangs on a bar of its ore hide.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Maw Crushers",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [241] = {
        ItemId = 241,
        Name = "Rockshell Charm Craft",
        ItemName = "Rockshell Charm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 1,
        CraftItemId = 242,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Iron = 1,
            ["Rockmite Shell"] = 2
        }
    },
    [242] = {
        ItemId = 242,
        Name = "Rockshell Charm",
        ItemName = "Rockshell Charm",
        Description_ = "A Rockmite shell plate hung on a cord.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 8
        }
    },
    [243] = {
        ItemId = 243,
        Name = "Orehide Girdle Craft",
        ItemName = "Orehide Girdle",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 2,
        CraftItemId = 244,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Hide = 2,
            ["Ore Plate"] = 1,
            ["Rockmite Shell"] = 2
        }
    },
    [244] = {
        ItemId = 244,
        Name = "Orehide Girdle",
        ItemName = "Orehide Girdle",
        Description_ = "A hide belt riveted with Rockmite shell and a strip of the Rootmaw\'s ore plate.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Healing = 5,
            Lifesteal = 3
        }
    },
    [245] = {
        ItemId = 245,
        Name = "Deepvein Ring Craft",
        ItemName = "Deepvein Ring",
        Description_ = "An iron band holding a Deepvein Crystal over a sapphire.",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 3,
        CraftItemId = 246,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Sapphire = 1,
            Iron = 1
        }
    },
    [246] = {
        ItemId = 246,
        Name = "Deepvein Ring",
        ItemName = "Deepvein Ring",
        Description_ = "An iron band holding a Deepvein Crystal over a sapphire.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MagicDamage = 3,
            MaxMana = 4,
            ManaRegen = 4
        }
    },
    [595] = {
        ItemId = 595,
        Name = "Ember-Eater\'s Wraps",
        ItemName = "Ember-Eater\'s Wraps",
        Description_ = "Thread-bound hand wraps taken from the Wickermother\'s brawler.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Ember-Eater\'s Wraps",
        Passive_ = "WpnEmberEater",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Devourer" }
    },
    [248] = {
        ItemId = 248,
        Name = "Hrolf\'s Oathblade",
        ItemName = "Hrolf\'s Oathblade",
        Description_ = "Hrolf\'s own greatsword, chipped on the stones of the Red Cairn, with a red binding at its base.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Hrolf\'s Oathblade",
        Passive_ = "WpnHrolfOathblade",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" }
    },
    [249] = {
        ItemId = 249,
        Name = "Hewer\'s Claymore Craft",
        ItemName = "Hewer\'s Claymore",
        Description_ = "A plain claymore of forest iron, notched along both edges.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 250,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Scrap = 3,
            Iron = 4,
            Coal = 2,
            Hide = 1
        }
    },
    [250] = {
        ItemId = 250,
        Name = "Hewer\'s Claymore",
        ItemName = "Hewer\'s Claymore",
        Description_ = "A plain claymore of forest iron, notched along both edges.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Hewer\'s Claymore",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" }
    },
    [251] = {
        ItemId = 251,
        Name = "Wolfjaw Greatsword Craft",
        ItemName = "Wolfjaw Greatsword",
        Description_ = "A saw-backed greatsword with wolf fangs set along the guard and an alpha\'s pelt on the grip.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 252,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            ["Alpha Pelt"] = 1,
            Fang = 3,
            Hide = 2,
            Iron = 3
        }
    },
    [252] = {
        ItemId = 252,
        Name = "Wolfjaw Greatsword",
        ItemName = "Wolfjaw Greatsword",
        Description_ = "A saw-backed greatsword with wolf fangs set along the guard and an alpha\'s pelt on the grip.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Wolfjaw Greatsword",
        Passive_ = "WpnWolfjaw",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" }
    },
    [253] = {
        ItemId = 253,
        Name = "Grizzle Reaver Craft",
        ItemName = "Grizzle Reaver",
        Description_ = "A broad blade that widens to a cleaver tip, with bear claws on the guard and Old Grizzle\'s hide on the grip.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 254,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Scrap = 3,
            ["Hollow Splinter"] = 2,
            ["Bear Hide"] = 2,
            Iron = 5
        }
    },
    [254] = {
        ItemId = 254,
        Name = "Grizzle Reaver",
        ItemName = "Grizzle Reaver",
        Description_ = "A broad blade that widens to a cleaver tip, with bear claws on the guard and Old Grizzle\'s hide on the grip.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Grizzle Reaver",
        Passive_ = "WpnGrizzleReaver",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" }
    },
    [255] = {
        ItemId = 255,
        Name = "Trollhewer Craft",
        ItemName = "Trollhewer",
        Description_ = "A crude slab of iron with the troll\'s tusk lashed along its back as a hooked spine.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 256,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Troll Tusk"] = 1,
            Iron = 5,
            Hide = 2,
            Coal = 2
        }
    },
    [256] = {
        ItemId = 256,
        Name = "Trollhewer",
        ItemName = "Trollhewer",
        Description_ = "A crude slab of iron with the troll\'s tusk lashed along its back as a hooked spine.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Trollhewer",
        Passive_ = "WpnTrollhewer",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" }
    },
    [257] = {
        ItemId = 257,
        Name = "Headsman\'s Greatsword",
        ItemName = "Headsman\'s Greatsword",
        Description_ = "A square-tipped executioner\'s blade, paid out by the Bounty Keeper. A torn bounty notice is still tied to the grip.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Headsman\'s Greatsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" }
    },
    [258] = {
        ItemId = 258,
        Name = "Wolfskin Hood Craft",
        ItemName = "Wolfskin Hood",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 259,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Fang = 2,
            Hide = 2
        }
    },
    [259] = {
        ItemId = 259,
        Name = "Wolfskin Hood",
        ItemName = "Wolfskin Hood",
        Description_ = "A hood cut from a wolf\'s head and neck, the snout still over the brow.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "HelmWolfskin",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" },
        Stats_ = {
            CritChance = 1,
            MaxHealth = 5,
            PhysDamage = 1
        }
    },
    [260] = {
        ItemId = 260,
        Name = "Alpha Wolfskin Craft",
        ItemName = "Alpha Wolfskin",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 261,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Alpha Pelt"] = 1,
            Fang = 3,
            Hide = 5,
            Scrap = 2
        }
    },
    [261] = {
        ItemId = 261,
        Name = "Alpha Wolfskin",
        ItemName = "Alpha Wolfskin",
        Description_ = "The pelt of a pack\'s alpha, worn with its head on your shoulder.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WolfsHunger",
        Model_ = "AlphaWolfskin",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" },
        Stats_ = {
            CritChance = 1,
            Lifesteal = 1,
            MaxHealth = 13,
            PhysDamage = 4
        }
    },
    [266] = {
        ItemId = 266,
        Name = "Bloodsworn Helm Craft",
        ItemName = "Bloodsworn Helm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 267,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Bear Hide"] = 1,
            Claws = 2,
            Iron = 3
        }
    },
    [267] = {
        ItemId = 267,
        Name = "Bloodsworn Helm",
        ItemName = "Bloodsworn Helm",
        Description_ = "An iron cap under a crest of bear hide, the brow painted red.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" },
        Stats_ = {
            CritChance = 1,
            MaxHealth = 5,
            PhysDamage = 3
        }
    },
    [268] = {
        ItemId = 268,
        Name = "Bloodsworn Hauberk Craft",
        ItemName = "Bloodsworn Hauberk",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 269,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Bear Hide"] = 1,
            Claws = 3,
            Hide = 2,
            Iron = 6
        }
    },
    [269] = {
        ItemId = 269,
        Name = "Bloodsworn Hauberk",
        ItemName = "Bloodsworn Hauberk",
        Description_ = "A sleeveless coat of quilted crimson wool, its high collar plated in blackened iron.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "RedTithe",
        Model_ = "BloodswornHauberk",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" },
        Stats_ = {
            Lifesteal = 1,
            MaxHealth = 13,
            PhysDamage = 5
        }
    },
    [272] = {
        ItemId = 272,
        Name = "Bloodsworn Torc Craft",
        ItemName = "Bloodsworn Torc",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 273,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Alpha Pelt"] = 1,
            Fang = 3,
            Iron = 2
        }
    },
    [273] = {
        ItemId = 273,
        Name = "Bloodsworn Torc",
        ItemName = "Bloodsworn Torc",
        Description_ = "A twisted iron torc hung with an alpha wolf\'s fangs.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 11
        }
    },
    [274] = {
        ItemId = 274,
        Name = "Ember Knot Craft",
        ItemName = "Ember Knot",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 1,
        CraftItemId = 275,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Coal = 2,
            Iron = 1
        }
    },
    [275] = {
        ItemId = 275,
        Name = "Ember Knot",
        ItemName = "Ember Knot",
        Description_ = "A ruby wound in red cord around an iron band.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 1,
            PhysDamage = 3
        }
    },
    [276] = {
        ItemId = 276,
        Name = "Carrion Charm Craft",
        ItemName = "Carrion Charm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 277,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Hide = 2,
            ["Raven Feather"] = 3
        }
    },
    [277] = {
        ItemId = 277,
        Name = "Carrion Charm",
        ItemName = "Carrion Charm",
        Description_ = "Raven feathers and a picked-clean knucklebone on a cord.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 10,
            MaxMana = 2
        }
    },
    [278] = {
        ItemId = 278,
        Name = "Cinder Torc Craft",
        ItemName = "Cinder Torc",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 279,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 2,
            Iron = 1,
            ["Ward Stone"] = 1
        }
    },
    [279] = {
        ItemId = 279,
        Name = "Cinder Torc",
        ItemName = "Cinder Torc",
        Description_ = "A blackened iron torc with a chip of ward stone at the throat.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 9,
            MaxMana = 4
        }
    },
    [280] = {
        ItemId = 280,
        Name = "Wicker Twine",
        ItemName = "Wicker Twine",
        Description_ = "Green-dyed twine unpicked from the Wickermother\'s poppets.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [281] = {
        ItemId = 281,
        Name = "Name Ribbon",
        ItemName = "Name Ribbon",
        Description_ = "A strip of cloth with a stranger\'s name stitched into it, cut from one of the Wickermother\'s poppets. Burn it in her fight to snap your effigy\'s thread or take your name back.",
        Class = "",
        Category = "Potions",
        Tier = 3,
        Quantity = 1,
        QuantityLimit = 3,
        CombatAction_ = "BurnNameRibbon",
        ItemImage_ = ""
    },
    [282] = {
        ItemId = 282,
        Name = "Wickerheart Charm",
        ItemName = "Wickerheart Charm",
        Description_ = "A thumb-sized poppet with a witchfire knot for a heart, taken from the Wickermother\'s basket.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Wickerheart",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 4
        }
    },
    [283] = {
        ItemId = 283,
        Name = "Knotwood",
        ItemName = "Knotwood",
        Description_ = "A burl knot torn off a Knurling. The grain runs in tight rings and it splinters rather than breaks.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [284] = {
        ItemId = 284,
        Name = "Knotwood Mantle Craft",
        ItemName = "Knotwood Mantle",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 1,
        CraftItemId = 285,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Hide = 1,
            Knotwood = 3
        }
    },
    [285] = {
        ItemId = 285,
        Name = "Knotwood Mantle",
        ItemName = "Knotwood Mantle",
        Description_ = "Knurling bark stitched over hide, with a Knotwood burl at each shoulder.",
        Class = "Equipment",
        Category = "Back",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockAmount = 6,
            BlockChance = 3
        }
    },
    [286] = {
        ItemId = 286,
        Name = "Witchroot",
        ItemName = "Witchroot",
        Description_ = "A knotted black root that only grows where a hedge-witch has spilled something.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [287] = {
        ItemId = 287,
        Name = "Nightshade",
        ItemName = "Nightshade",
        Description_ = "Dusky purple berries, used by poisoners and healers alike.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [288] = {
        ItemId = 288,
        Name = "Mandrake Root",
        ItemName = "Mandrake Root",
        Description_ = "A root shaped like a little screaming man.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [289] = {
        ItemId = 289,
        Name = "Hex Stone",
        ItemName = "Hex Stone",
        Description_ = "A river stone scratched with a coven\'s mark.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [290] = {
        ItemId = 290,
        Name = "Witchroot Pendant Craft",
        ItemName = "Witchroot Pendant",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 1,
        CraftItemId = 291,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            ["Wicker Twine"] = 1,
            Witchroot = 2
        }
    },
    [291] = {
        ItemId = 291,
        Name = "Witchroot Pendant",
        ItemName = "Witchroot Pendant",
        Description_ = "A knot of witchroot strung on green twine.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 1,
            MaxMana = 13
        }
    },
    [292] = {
        ItemId = 292,
        Name = "Nightshade Drop Craft",
        ItemName = "Nightshade Drop",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 2,
        CraftItemId = 293,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Nightshade = 2,
            Scrap = 1,
            ["Wicker Twine"] = 1
        }
    },
    [293] = {
        ItemId = 293,
        Name = "Nightshade Drop",
        ItemName = "Nightshade Drop",
        Description_ = "A single nightshade berry dried hard and set in a wire cage.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 3,
            CritDamage = 8
        }
    },
    [294] = {
        ItemId = 294,
        Name = "Hexstone Ring Craft",
        ItemName = "Hexstone Ring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 2,
        CraftItemId = 295,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Hex Stone"] = 1,
            Iron = 1,
            ["Mandrake Root"] = 1,
            ["Wicker Twine"] = 2
        }
    },
    [295] = {
        ItemId = 295,
        Name = "Hexstone Ring",
        ItemName = "Hexstone Ring",
        Description_ = "A hex stone bound to the finger with twine and a sliver of mandrake.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritDamage = 8,
            MagicDamage = 4
        }
    },
    [296] = {
        ItemId = 296,
        Name = "Witchroot Draught Craft",
        ItemName = "Witchroot Draught",
        Description_ = "Black witchroot steeped with a pinch of nightshade.",
        Class = "CraftItem",
        Category = "Potions",
        Tier = 2,
        CraftItemId = 297,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Witchroot = 2,
            Nightshade = 1
        }
    },
    [297] = {
        ItemId = 297,
        Name = "Witchroot Draught",
        ItemName = "Witchroot Draught",
        Description_ = "Black witchroot steeped with a pinch of nightshade. Drink it on your turn in battle to heal 15% of your maximum health and restore 15 mana.",
        Class = "",
        Category = "Potions",
        Tier = 2,
        Quantity = 1,
        QuantityLimit = 3,
        CombatAction_ = "WitchrootDraught",
        ItemImage_ = ""
    },
    [298] = {
        ItemId = 298,
        Name = "Lure Bulb",
        ItemName = "Lure Bulb",
        Description_ = "The glowing bulb off a Lurecrawler\'s stalk. It keeps a faint teal light for days after it\'s cut.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [299] = {
        ItemId = 299,
        Name = "Rootbound Fibre",
        ItemName = "Rootbound Fibre",
        Description_ = "Tough root fibre pulled off a Rootbound Delver.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [300] = {
        ItemId = 300,
        Name = "Glimmerdust",
        ItemName = "Glimmerdust",
        Description_ = "Fine scale-dust shaken off a Wickmoth\'s wings.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [301] = {
        ItemId = 301,
        Name = "Lamp-glass",
        ItemName = "Lamp-glass",
        Description_ = "A pane of old delver lamp-glass, half dissolved inside a Lampwhelk\'s shell.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [302] = {
        ItemId = 302,
        Name = "Coilscale",
        ItemName = "Coilscale",
        Description_ = "A shed serpent scale the Mawsworn stitch to their stoles.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [554] = {
        ItemId = 554,
        Name = "Marrow Plate",
        ItemName = "Marrow Plate",
        Description_ = "A plate of bone that grew over the Ossarch while the Rite burned.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [555] = {
        ItemId = 555,
        Name = "Shed Coilskin",
        ItemName = "Shed Coilskin",
        Description_ = "A long ribbon of the Undercoil\'s shed skin. The scales are still violet underneath, and the iron bands left pale rings in it.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [556] = {
        ItemId = 556,
        Name = "Rune-mask Shard",
        ItemName = "Rune-mask Shard",
        Description_ = "A carved piece of Magister Vael\'s bone mask. The runes on it are still faintly lit.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [303] = {
        ItemId = 303,
        Name = "Rite Chalk",
        ItemName = "Rite Chalk",
        Description_ = "Violet chalk the Acolytes draw their circles with. It glows faintly wherever it touches stone.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [400] = {
        ItemId = 400,
        Name = "Hunter\'s Stew Recipe",
        ItemName = "Hunter\'s Stew",
        Description_ = "Game meat and glowcap, left to bubble at the edge of the fire.",
        Class = "CraftItem",
        Category = "Meals",
        Tier = 1,
        CraftItemId = 401,
        Level = 1,
        Station_ = "Stewpot",
        ItemImage_ = "",
        Ingredients = {
            ["Game Meat"] = 2,
            Glowcap = 1
        }
    },
    [401] = {
        ItemId = 401,
        Name = "Hunter\'s Stew",
        ItemName = "Hunter\'s Stew",
        Description_ = "Game meat and glowcap, left to bubble at the edge of the fire.",
        Class = "",
        Category = "Meals",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 1,
        Meal_ = "Stew",
        ItemImage_ = ""
    },
    [402] = {
        ItemId = 402,
        Name = "Spit Roast Recipe",
        ItemName = "Spit Roast",
        Description_ = "Turned slow over the coals until the fat crackles.",
        Class = "CraftItem",
        Category = "Meals",
        Tier = 1,
        CraftItemId = 403,
        Level = 1,
        Station_ = "Stewpot",
        ItemImage_ = "",
        Ingredients = {
            ["Game Meat"] = 3
        }
    },
    [403] = {
        ItemId = 403,
        Name = "Spit Roast",
        ItemName = "Spit Roast",
        Description_ = "Turned slow over the coals until the fat crackles.",
        Class = "",
        Category = "Meals",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 1,
        Meal_ = "Roast",
        ItemImage_ = ""
    },
    [404] = {
        ItemId = 404,
        Name = "Glowcap Broth Recipe",
        ItemName = "Glowcap Broth",
        Description_ = "A thin, faintly glowing broth.",
        Class = "CraftItem",
        Category = "Meals",
        Tier = 1,
        CraftItemId = 405,
        Level = 1,
        Station_ = "Stewpot",
        ItemImage_ = "",
        Ingredients = {
            ["Game Meat"] = 1,
            Glowcap = 2
        }
    },
    [405] = {
        ItemId = 405,
        Name = "Glowcap Broth",
        ItemName = "Glowcap Broth",
        Description_ = "A thin, faintly glowing broth.",
        Class = "",
        Category = "Meals",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 1,
        Meal_ = "Broth",
        ItemImage_ = ""
    },
    [406] = {
        ItemId = 406,
        Name = "Scrawled Goblin Map",
        ItemName = "Scrawled Goblin Map",
        Description_ = "Dropped by a fleeing goblin thief. A crude map to a cave, with a crown drawn over it.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 1,
        ItemImage_ = ""
    },
    [407] = {
        ItemId = 407,
        Name = "Goblin Banner",
        ItemName = "Goblin Banner",
        Description_ = "The Goblin King\'s war banner. Plant it on your turn in battle and his goblins fight for you. It falls apart after.",
        Class = "",
        Category = "Potions",
        Tier = 4,
        Quantity = 1,
        QuantityLimit = 5,
        CombatAction_ = "GoblinBanner",
        ItemImage_ = ""
    },
    [408] = {
        ItemId = 408,
        Name = "King\'s Coin Necklace",
        ItemName = "King\'s Coin Necklace",
        Description_ = "Bone, teeth and stolen coins on a cord, taken off the Goblin King\'s neck.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Hoarder",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 5
        }
    },
    [409] = {
        ItemId = 409,
        Name = "Ring of Greed",
        ItemName = "Ring of Greed",
        Description_ = "A ring pried off a dead man\'s finger in a goblin treasure hall.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Cursed = true,
        Passive_ = "Greed",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {}
    },
    [410] = {
        ItemId = 410,
        Name = "Bearhide Hood Craft",
        ItemName = "Bearhide Hood",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 411,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Bear Hide"] = 1,
            Claws = 2,
            Hide = 2
        }
    },
    [411] = {
        ItemId = 411,
        Name = "Bearhide Hood",
        ItemName = "Bearhide Hood",
        Description_ = "A bear\'s scalp worn as a hood, the ears still on.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" },
        Stats_ = {
            CritChance = 1,
            MaxHealth = 4,
            PhysDamage = 3
        }
    },
    [412] = {
        ItemId = 412,
        Name = "Oathkeeper\'s Medal Craft",
        ItemName = "Oathkeeper\'s Medal",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 413,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Coal = 1,
            Iron = 2
        }
    },
    [413] = {
        ItemId = 413,
        Name = "Oathkeeper\'s Medal",
        ItemName = "Oathkeeper\'s Medal",
        Description_ = "An iron medal stamped with a broken shield.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 9,
            MaxMana = 4
        }
    },
    [414] = {
        ItemId = 414,
        Name = "Leyknot Pendant Craft",
        ItemName = "Leyknot Pendant",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 415,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Fey Cloth"] = 1,
            Sapphire = 1,
            Witchroot = 2
        }
    },
    [415] = {
        ItemId = 415,
        Name = "Leyknot Pendant",
        ItemName = "Leyknot Pendant",
        Description_ = "A sapphire knotted in witchroot.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 3,
            MaxMana = 16
        }
    },
    [416] = {
        ItemId = 416,
        Name = "Pilgrim\'s Locket Craft",
        ItemName = "Pilgrim\'s Locket",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 417,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Cloth = 1,
            Glowcap = 2
        }
    },
    [417] = {
        ItemId = 417,
        Name = "Pilgrim\'s Locket",
        ItemName = "Pilgrim\'s Locket",
        Description_ = "An amber locket worn smooth by a pilgrim\'s thumb.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 4,
            MaxMana = 14
        }
    },
    [418] = {
        ItemId = 418,
        Name = "Hunter\'s Tooth Craft",
        ItemName = "Hunter\'s Tooth",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 419,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Alpha Pelt"] = 1,
            Fang = 2
        }
    },
    [419] = {
        ItemId = 419,
        Name = "Hunter\'s Tooth",
        ItemName = "Hunter\'s Tooth",
        Description_ = "An alpha\'s tooth on a hide thong.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 10,
            MaxMana = 2
        }
    },
    [420] = {
        ItemId = 420,
        Name = "Thornhide Mantle Craft",
        ItemName = "Thornhide Mantle",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 2,
        CraftItemId = 421,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Bear Hide"] = 2,
            Claws = 3,
            Fang = 2,
            Iron = 2
        }
    },
    [421] = {
        ItemId = 421,
        Name = "Thornhide Mantle",
        ItemName = "Thornhide Mantle",
        Description_ = "A hide mantle studded with claws, points out.",
        Class = "Equipment",
        Category = "Back",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Thorns",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockAmount = 5
        }
    },
    [430] = {
        ItemId = 430,
        Name = "Mirehide",
        ItemName = "Mirehide",
        Description_ = "Slick hide off a Mire Leech.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [431] = {
        ItemId = 431,
        Name = "Stillwater Veil",
        ItemName = "Stillwater Veil",
        Description_ = "A torn strip of a Stillwater Wraith.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [432] = {
        ItemId = 432,
        Name = "Glowsap",
        ItemName = "Glowsap",
        Description_ = "Pale sap bled from a Blightroot Tendril. It glows faintly when shaken.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [433] = {
        ItemId = 433,
        Name = "Blightseed",
        ItemName = "Blightseed",
        Description_ = "A hard black seed from the Hollow\'s blighted roots.",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [434] = {
        ItemId = 434,
        Name = "Crayback Plate",
        ItemName = "Crayback Plate",
        Description_ = "A plate off a Silt Crayback\'s back.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [435] = {
        ItemId = 435,
        Name = "Veinheart Bulb",
        ItemName = "Veinheart Bulb",
        Description_ = "The Veinheart\'s swollen bulb.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [436] = {
        ItemId = 436,
        Name = "Gloomhang Hook",
        ItemName = "Thornseer Husk",
        Description_ = "A bone-white husk peeled from the Thornseer\'s eye, hard as horn.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [437] = {
        ItemId = 437,
        Name = "Murkwyrm Scale",
        ItemName = "Murkwyrm Scale",
        Description_ = "A dark scale shed by the Murkwyrm.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [440] = {
        ItemId = 440,
        Name = "Silt-Shell Cuirass Craft",
        ItemName = "Silt-Shell Cuirass",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 441,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Crayback Plate"] = 1,
            Hide = 2,
            Iron = 4,
            ["Rootbound Fibre"] = 6
        }
    },
    [441] = {
        ItemId = 441,
        Name = "Silt-Shell Cuirass",
        ItemName = "Silt-Shell Cuirass",
        Description_ = "Iron plate laced over root fibre and crayback shell.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearDelversGrit",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" },
        Stats_ = {
            BlockChance = 4,
            MaxHealth = 18,
            PhysDamage = 4
        }
    },
    [442] = {
        ItemId = 442,
        Name = "Wyrmscale Brigandine Craft",
        ItemName = "Wyrmscale Brigandine",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 443,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Fang = 3,
            Mirehide = 4,
            ["Murkwyrm Scale"] = 1,
            ["Rootbound Fibre"] = 3
        }
    },
    [443] = {
        ItemId = 443,
        Name = "Wyrmscale Brigandine",
        ItemName = "Wyrmscale Brigandine",
        Description_ = "Mirehide over mail, scaled with Murkwyrm.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Overbear",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" },
        Stats_ = {
            CritDamage = 13,
            MaxHealth = 14,
            PhysDamage = 7
        }
    },
    [444] = {
        ItemId = 444,
        Name = "Gloomhook Pelt Craft",
        ItemName = "Gloomhook Pelt",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 445,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Fang = 3,
            ["Gloomhang Hook"] = 1,
            Mirehide = 5,
            ["Rootbound Fibre"] = 2
        }
    },
    [445] = {
        ItemId = 445,
        Name = "Gloomhook Pelt",
        ItemName = "Gloomhook Pelt",
        Description_ = "A wolfskin dyed in Hollow gloom, pinned shut with a Thornseer\'s thorn.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WolfsHunger",
        Model_ = "GloomhookPelt",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" },
        Stats_ = {
            CritChance = 2,
            Lifesteal = 1,
            MaxHealth = 18,
            PhysDamage = 5
        }
    },
    [446] = {
        ItemId = 446,
        Name = "Veinheart Mail Craft",
        ItemName = "Veinheart Mail",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 447,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Glowsap = 2,
            Iron = 5,
            ["Rootbound Fibre"] = 4,
            ["Veinheart Bulb"] = 1
        }
    },
    [447] = {
        ItemId = 447,
        Name = "Veinheart Mail",
        ItemName = "Veinheart Mail",
        Description_ = "An open boar-hide vest hung with chains, a Veinheart bulb glowing at the chest and tusks at the kilt.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearBloodInWater",
        Model_ = "VeinheartMail",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" },
        Stats_ = {
            Lifesteal = 1,
            MaxHealth = 18,
            PhysDamage = 7
        }
    },
    [448] = {
        ItemId = 448,
        Name = "Lampglass Wraps Craft",
        ItemName = "Lampglass Wraps",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 449,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            ["Lamp-glass"] = 1,
            ["Lure Bulb"] = 2,
            Mirehide = 5
        }
    },
    [449] = {
        ItemId = 449,
        Name = "Lampglass Wraps",
        ItemName = "Lampglass Wraps",
        Description_ = "Leech hide wrapped tight for the pit.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearUndertow",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" },
        Stats_ = {
            DodgeChance = 4,
            MaxHealth = 17,
            PhysDamage = 5
        }
    },
    [450] = {
        ItemId = 450,
        Name = "Crayclaw Harness Craft",
        ItemName = "Crayclaw Harness",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 451,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Crayback Plate"] = 1,
            Iron = 3,
            Mirehide = 4,
            ["Rootbound Fibre"] = 3
        }
    },
    [451] = {
        ItemId = 451,
        Name = "Crayclaw Harness",
        ItemName = "Crayclaw Harness",
        Description_ = "Crayback plate strapped over the knuckles and chest.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Bonebreaker",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" },
        Stats_ = {
            CritDamage = 11,
            MaxHealth = 12,
            PhysDamage = 8
        }
    },
    [452] = {
        ItemId = 452,
        Name = "Stillwater Raiment Craft",
        ItemName = "Stillwater Raiment",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 453,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            ["Deepvein Crystal"] = 1,
            Glimmerdust = 2,
            ["Stillwater Veil"] = 4
        }
    },
    [453] = {
        ItemId = 453,
        Name = "Stillwater Raiment",
        ItemName = "Stillwater Raiment",
        Description_ = "Robes cut from a wraith\'s veil.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearStillwater",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" },
        Stats_ = {
            MagicDamage = 11,
            MaxHealth = 5,
            MaxMana = 18
        }
    },
    [454] = {
        ItemId = 454,
        Name = "Veinfrost Shroud Craft",
        ItemName = "Veinfrost Shroud",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 455,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            Glowsap = 2,
            ["Stillwater Veil"] = 4,
            ["Veinheart Bulb"] = 1
        }
    },
    [455] = {
        ItemId = 455,
        Name = "Veinfrost Shroud",
        ItemName = "Veinfrost Shroud",
        Description_ = "Rimeward robes drowned in the Hollow and dried cold. The frost bites deeper.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Hoarfrost",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" },
        Stats_ = {
            MagicDamage = 8,
            ManaRegen = 8,
            MaxHealth = 12,
            MaxMana = 4
        }
    },
    [456] = {
        ItemId = 456,
        Name = "Lampbearer\'s Surplice Craft",
        ItemName = "Lampbearer\'s Surplice",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 457,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            Glowsap = 4,
            ["Lamp-glass"] = 1,
            ["Stillwater Veil"] = 3
        }
    },
    [457] = {
        ItemId = 457,
        Name = "Lampbearer\'s Surplice",
        ItemName = "Lampbearer\'s Surplice",
        Description_ = "Vestments stitched with glowsap thread.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearGlowsap",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" },
        Stats_ = {
            Healing = 15,
            ManaRegen = 7,
            MaxHealth = 12,
            MaxMana = 7
        }
    },
    [458] = {
        ItemId = 458,
        Name = "Bonebinder\'s Cassock Craft",
        ItemName = "Bonebinder\'s Cassock",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 459,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Gloomhang Hook"] = 1,
            Iron = 4,
            ["Rootbound Fibre"] = 3,
            ["Stillwater Veil"] = 3
        }
    },
    [459] = {
        ItemId = 459,
        Name = "Bonebinder\'s Cassock",
        ItemName = "Bonebinder\'s Cassock",
        Description_ = "An inquisitor\'s coat plated with Thornseer husk.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Verdict",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" },
        Stats_ = {
            CritChance = 1,
            HolyDamage = 11,
            MaxHealth = 12
        }
    },
    [460] = {
        ItemId = 460,
        Name = "Lurelight Jerkin Craft",
        ItemName = "Lurelight Jerkin",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 461,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Fang = 2,
            Glimmerdust = 2,
            ["Lure Bulb"] = 3,
            Mirehide = 4
        }
    },
    [461] = {
        ItemId = 461,
        Name = "Lurelight Jerkin",
        ItemName = "Lurelight Jerkin",
        Description_ = "Leathers lit by a lure bulb at the collar.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearLurelight",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" },
        Stats_ = {
            CritChance = 5,
            CritDamage = 12,
            InitiativeBonus = 7,
            MaxHealth = 9,
            PhysDamage = 4
        }
    },
    [462] = {
        ItemId = 462,
        Name = "Murkskin Jerkin Craft",
        ItemName = "Murkskin Jerkin",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 463,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Mirehide = 5,
            ["Murkwyrm Scale"] = 1,
            ["Rootbound Fibre"] = 3
        }
    },
    [463] = {
        ItemId = 463,
        Name = "Murkskin Jerkin",
        ItemName = "Murkskin Jerkin",
        Description_ = "Mirehide leathers scaled with Murkwyrm.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Tripwire",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" },
        Stats_ = {
            DodgeChance = 5,
            InitiativeBonus = 7,
            MaxHealth = 15,
            PhysDamage = 4
        }
    },
    [464] = {
        ItemId = 464,
        Name = "Gloamweave Garb Craft",
        ItemName = "Gloamweave Garb",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 465,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Blightseed = 2,
            Cloth = 3,
            Glimmerdust = 2,
            Mirehide = 4
        }
    },
    [465] = {
        ItemId = 465,
        Name = "Gloamweave Garb",
        ItemName = "Gloamweave Garb",
        Description_ = "Leathers dyed in Hollow gloom and seeded with blight.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearGloomshade",
        Model_ = "GloamweaveGarb",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" },
        Stats_ = {
            CritChance = 5,
            DodgeChance = 5,
            InitiativeBonus = 7,
            MaxHealth = 8,
            PhysDamage = 4
        }
    },
    [466] = {
        ItemId = 466,
        Name = "Leechfang Vest Craft",
        ItemName = "Leechfang Vest",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 467,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Fang = 3,
            Mirehide = 5,
            ["Rootbound Fibre"] = 2,
            ["Veinheart Bulb"] = 1
        }
    },
    [467] = {
        ItemId = 467,
        Name = "Leechfang Vest",
        ItemName = "Leechfang Vest",
        Description_ = "Leech-hide leathers with a Veinheart bulb sewn in.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "LingeringCuts",
        Model_ = "LeechfangVest",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" },
        Stats_ = {
            CritChance = 4,
            DodgeChance = 1,
            MaxHealth = 11,
            PhysDamage = 8
        }
    },
    [468] = {
        ItemId = 468,
        Name = "Silt-Shell Helm Craft",
        ItemName = "Silt-Shell Helm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 469,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Iron = 3,
            ["Rootbound Fibre"] = 2
        }
    },
    [469] = {
        ItemId = 469,
        Name = "Silt-Shell Helm",
        ItemName = "Silt-Shell Helm",
        Description_ = "A delver\'s dented iron helm.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" },
        Stats_ = {
            MaxHealth = 6,
            PhysDamage = 4
        }
    },
    [470] = {
        ItemId = 470,
        Name = "Wyrmscale Coif Craft",
        ItemName = "Wyrmscale Coif",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 471,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Fang = 2,
            Iron = 1,
            Mirehide = 2
        }
    },
    [471] = {
        ItemId = 471,
        Name = "Wyrmscale Coif",
        ItemName = "Wyrmscale Coif",
        Description_ = "A hood of mirehide with a bear\'s brow.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" },
        Stats_ = {
            CritChance = 1,
            MaxHealth = 5,
            PhysDamage = 4
        }
    },
    [472] = {
        ItemId = 472,
        Name = "Gloomhook Skullcap Craft",
        ItemName = "Gloomhook Skullcap",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 473,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Fang = 2,
            Hide = 1,
            Mirehide = 2
        }
    },
    [473] = {
        ItemId = 473,
        Name = "Gloomhook Skullcap",
        ItemName = "Gloomhook Skullcap",
        Description_ = "A wolf\'s head hood gone grey in the Hollow.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" },
        Stats_ = {
            CritChance = 2,
            MaxHealth = 7,
            PhysDamage = 2
        }
    },
    [474] = {
        ItemId = 474,
        Name = "Veinheart Greathelm Craft",
        ItemName = "Veinheart Greathelm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 475,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Glowsap = 1,
            Iron = 3,
            ["Rootbound Fibre"] = 1
        }
    },
    [475] = {
        ItemId = 475,
        Name = "Veinheart Greathelm",
        ItemName = "Veinheart Greathelm",
        Description_ = "An iron helm with glowsap in its seams.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" },
        Stats_ = {
            CritChance = 1,
            MaxHealth = 6,
            PhysDamage = 4
        }
    },
    [476] = {
        ItemId = 476,
        Name = "Lampglass Headband Craft",
        ItemName = "Lampglass Headband",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 477,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Mirehide = 3
        }
    },
    [477] = {
        ItemId = 477,
        Name = "Lampglass Headband",
        ItemName = "Lampglass Headband",
        Description_ = "Leech hide wrapped tight around the brow.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" },
        Stats_ = {
            CritChance = 3,
            CritDamage = 6,
            MaxHealth = 5
        }
    },
    [478] = {
        ItemId = 478,
        Name = "Crayclaw Visor Craft",
        ItemName = "Crayclaw Visor",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 479,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Crayback Plate"] = 1,
            Iron = 2
        }
    },
    [479] = {
        ItemId = 479,
        Name = "Crayclaw Visor",
        ItemName = "Crayclaw Visor",
        Description_ = "A headguard hammered from crayback plate.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" },
        Stats_ = {
            BlockChance = 1,
            MaxHealth = 6,
            PhysDamage = 4
        }
    },
    [480] = {
        ItemId = 480,
        Name = "Stillwater Diadem Craft",
        ItemName = "Stillwater Diadem",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 481,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            ["Stillwater Veil"] = 2
        }
    },
    [481] = {
        ItemId = 481,
        Name = "Stillwater Diadem",
        ItemName = "Stillwater Diadem",
        Description_ = "A cowl of wraith veil.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" },
        Stats_ = {
            MagicDamage = 4,
            ManaRegen = 6,
            MaxMana = 7
        }
    },
    [482] = {
        ItemId = 482,
        Name = "Veinfrost Crown Craft",
        ItemName = "Veinfrost Crown",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 483,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            ["Stillwater Veil"] = 2
        }
    },
    [483] = {
        ItemId = 483,
        Name = "Veinfrost Crown",
        ItemName = "Veinfrost Crown",
        Description_ = "A cold circlet pulled from black water.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" },
        Stats_ = {
            InitiativeBonus = 7,
            MagicDamage = 5,
            MaxMana = 7
        }
    },
    [484] = {
        ItemId = 484,
        Name = "Lampbearer\'s Veil Craft",
        ItemName = "Lampbearer\'s Veil",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 485,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Glowsap = 2
        }
    },
    [485] = {
        ItemId = 485,
        Name = "Lampbearer\'s Veil",
        ItemName = "Lampbearer\'s Veil",
        Description_ = "A cowl that glows faintly when you heal.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" },
        Stats_ = {
            Healing = 8,
            MaxHealth = 4,
            MaxMana = 7
        }
    },
    [486] = {
        ItemId = 486,
        Name = "Bonebinder\'s Mitre Craft",
        ItemName = "Bonebinder\'s Mitre",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 487,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Iron = 2,
            ["Stillwater Veil"] = 2
        }
    },
    [487] = {
        ItemId = 487,
        Name = "Bonebinder\'s Mitre",
        ItemName = "Bonebinder\'s Mitre",
        Description_ = "An inquisitor\'s hood with bone toggles.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" },
        Stats_ = {
            CritChance = 1,
            HolyDamage = 5,
            MaxMana = 7
        }
    },
    [488] = {
        ItemId = 488,
        Name = "Lurelight Cap Craft",
        ItemName = "Lurelight Cap",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 489,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Lure Bulb"] = 2,
            Mirehide = 2
        }
    },
    [489] = {
        ItemId = 489,
        Name = "Lurelight Cap",
        ItemName = "Lurelight Cap",
        Description_ = "A hood with a lure bulb at the brow.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" },
        Stats_ = {
            CritChance = 5,
            InitiativeBonus = 7,
            MaxHealth = 4
        }
    },
    [490] = {
        ItemId = 490,
        Name = "Murkskin Mask Craft",
        ItemName = "Murkskin Mask",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 491,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Mirehide = 3,
            ["Rootbound Fibre"] = 1
        }
    },
    [491] = {
        ItemId = 491,
        Name = "Murkskin Mask",
        ItemName = "Murkskin Mask",
        Description_ = "A mirehide mask for waiting in the reeds.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" },
        Stats_ = {
            DodgeChance = 2,
            MaxHealth = 4,
            PhysDamage = 4
        }
    },
    [492] = {
        ItemId = 492,
        Name = "Leechfang Mask Craft",
        ItemName = "Leechfang Mask",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 493,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Fang = 2,
            Mirehide = 2
        }
    },
    [493] = {
        ItemId = 493,
        Name = "Leechfang Mask",
        ItemName = "Leechfang Mask",
        Description_ = "A mask lined with leech teeth.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" },
        Stats_ = {
            CritChance = 1,
            MaxHealth = 5,
            PhysDamage = 4
        }
    },
    [494] = {
        ItemId = 494,
        Name = "Gloamweave Cowl Craft",
        ItemName = "Gloamweave Cowl",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 495,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Blightseed = 1,
            Cloth = 2,
            Glimmerdust = 1
        }
    },
    [495] = {
        ItemId = 495,
        Name = "Gloamweave Cowl",
        ItemName = "Gloamweave Cowl",
        Description_ = "A black cowl dyed in Hollow gloom.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" },
        Stats_ = {
            CritChance = 5,
            CritDamage = 8,
            DodgeChance = 1
        }
    },
    [496] = {
        ItemId = 496,
        Name = "Delver\'s Treads Craft",
        ItemName = "Delver\'s Treads",
        Description_ = "",
        Class = "CraftItem",
        Category = "Boots",
        Tier = 3,
        CraftItemId = 497,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Hide = 2,
            Iron = 1,
            ["Rootbound Fibre"] = 3
        }
    },
    [497] = {
        ItemId = 497,
        Name = "Delver\'s Treads",
        ItemName = "Delver\'s Treads",
        Description_ = "Iron-shod treads made for long climbs down.",
        Class = "Equipment",
        Category = "Boots",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 2,
            InitiativeBonus = 9,
            MaxHealth = 4
        }
    },
    [498] = {
        ItemId = 498,
        Name = "Mirewalkers Craft",
        ItemName = "Mirewalkers",
        Description_ = "",
        Class = "CraftItem",
        Category = "Boots",
        Tier = 3,
        CraftItemId = 499,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Lure Bulb"] = 1,
            Mirehide = 3,
            ["Murkwyrm Scale"] = 1
        }
    },
    [499] = {
        ItemId = 499,
        Name = "Mirewalkers",
        ItemName = "Mirewalkers",
        Description_ = "Mirehide boots scaled with Murkwyrm.",
        Class = "Equipment",
        Category = "Boots",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearMirewalk",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 1,
            InitiativeBonus = 7,
            MaxHealth = 5
        }
    },
    [500] = {
        ItemId = 500,
        Name = "Rootbreaker Greaves Craft",
        ItemName = "Rootbreaker Greaves",
        Description_ = "",
        Class = "CraftItem",
        Category = "Boots",
        Tier = 3,
        CraftItemId = 501,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Crayback Plate"] = 1,
            Iron = 2,
            ["Rootbound Fibre"] = 4
        }
    },
    [501] = {
        ItemId = 501,
        Name = "Rootbreaker Greaves",
        ItemName = "Rootbreaker Greaves",
        Description_ = "Iron greaves with crayback shins.",
        Class = "Equipment",
        Category = "Boots",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearRootbreak",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 1,
            InitiativeBonus = 5,
            MaxHealth = 6
        }
    },
    [502] = {
        ItemId = 502,
        Name = "Deepvein Pendant Craft",
        ItemName = "Deepvein Pendant",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 503,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Iron = 2
        }
    },
    [503] = {
        ItemId = 503,
        Name = "Deepvein Pendant",
        ItemName = "Deepvein Pendant",
        Description_ = "A Deepvein Crystal on an iron chain.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 14
        }
    },
    [504] = {
        ItemId = 504,
        Name = "Glowsap Phial Craft",
        ItemName = "Glowsap Phial",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 505,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Glowsap = 3,
            ["Lamp-glass"] = 1
        }
    },
    [505] = {
        ItemId = 505,
        Name = "Glowsap Phial",
        ItemName = "Glowsap Phial",
        Description_ = "A lamp-glass phial of glowsap.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 4,
            MaxMana = 18
        }
    },
    [506] = {
        ItemId = 506,
        Name = "Stillwater Band Craft",
        ItemName = "Stillwater Band",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 3,
        CraftItemId = 507,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            ["Stillwater Veil"] = 2
        }
    },
    [507] = {
        ItemId = 507,
        Name = "Stillwater Band",
        ItemName = "Stillwater Band",
        Description_ = "A ring of wraith veil wound over a Deepvein Crystal.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 1,
            MagicDamage = 6
        }
    },
    [508] = {
        ItemId = 508,
        Name = "Bonelight Ring Craft",
        ItemName = "Bonelight Ring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 3,
        CraftItemId = 509,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Lamp-glass"] = 1,
            ["Rootbound Fibre"] = 2
        }
    },
    [509] = {
        ItemId = 509,
        Name = "Bonelight Ring",
        ItemName = "Bonelight Ring",
        Description_ = "A lamp-glass ring wrapped in root fibre.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 1,
            CritDamage = 5,
            HolyDamage = 5
        }
    },
    [510] = {
        ItemId = 510,
        Name = "Lurelight Charm Craft",
        ItemName = "Lurelight Charm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 3,
        CraftItemId = 511,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Glimmerdust = 1,
            ["Lure Bulb"] = 2
        }
    },
    [511] = {
        ItemId = 511,
        Name = "Lurelight Charm",
        ItemName = "Lurelight Charm",
        Description_ = "A lure bulb on a hook.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 3,
            PhysDamage = 2
        }
    },
    [512] = {
        ItemId = 512,
        Name = "Veinglass Stud Craft",
        ItemName = "Veinglass Stud",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 3,
        CraftItemId = 513,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            ["Lamp-glass"] = 1
        }
    },
    [513] = {
        ItemId = 513,
        Name = "Veinglass Stud",
        ItemName = "Veinglass Stud",
        Description_ = "A lamp-glass stud with a sliver of Deepvein Crystal.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 8,
            MaxMana = 4
        }
    },
    [514] = {
        ItemId = 514,
        Name = "Veil Mantle Craft",
        ItemName = "Veil Mantle",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 3,
        CraftItemId = 515,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            ["Stillwater Veil"] = 3
        }
    },
    [515] = {
        ItemId = 515,
        Name = "Veil Mantle",
        ItemName = "Veil Mantle",
        Description_ = "A mantle of wraith veil.",
        Class = "Equipment",
        Category = "Back",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockAmount = 3,
            BlockChance = 3,
            DodgeChance = 4
        }
    },
    [516] = {
        ItemId = 516,
        Name = "Crayback Shell Cloak Craft",
        ItemName = "Crayback Shell Cloak",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 3,
        CraftItemId = 517,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Crayback Plate"] = 1,
            ["Rootbound Fibre"] = 3
        }
    },
    [517] = {
        ItemId = 517,
        Name = "Crayback Shell Cloak",
        ItemName = "Crayback Shell Cloak",
        Description_ = "A crayback\'s whole shell worn on the back.",
        Class = "Equipment",
        Category = "Back",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockAmount = 10,
            BlockChance = 6
        }
    },
    [518] = {
        ItemId = 518,
        Name = "Rootbound Belt Craft",
        ItemName = "Rootbound Belt",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 3,
        CraftItemId = 519,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Hide = 2,
            ["Rootbound Fibre"] = 3
        }
    },
    [519] = {
        ItemId = 519,
        Name = "Rootbound Belt",
        ItemName = "Rootbound Belt",
        Description_ = "A belt of root fibre.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Healing = 9,
            ManaRegen = 6
        }
    },
    [520] = {
        ItemId = 520,
        Name = "Leechhide Girdle Craft",
        ItemName = "Leechhide Girdle",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 3,
        CraftItemId = 521,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Mirehide = 3,
            ["Veinheart Bulb"] = 1
        }
    },
    [521] = {
        ItemId = 521,
        Name = "Leechhide Girdle",
        ItemName = "Leechhide Girdle",
        Description_ = "A girdle of leech hide with a Veinheart bulb.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Healing = 7,
            Lifesteal = 3
        }
    },
    [522] = {
        ItemId = 522,
        Name = "Deepvein Sword Craft",
        ItemName = "Deepvein Sword",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 523,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Iron = 4,
            ["Rootbound Fibre"] = 2
        }
    },
    [523] = {
        ItemId = 523,
        Name = "Deepvein Sword",
        ItemName = "Deepvein Sword",
        Description_ = "A sword with a Deepvein Crystal set in the guard.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Deepvein Sword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" }
    },
    [524] = {
        ItemId = 524,
        Name = "Thornheart Blade Craft",
        ItemName = "Thornheart Blade",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 525,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Heartwood = 1,
            Iron = 4,
            ["Rootbound Fibre"] = 3
        }
    },
    [525] = {
        ItemId = 525,
        Name = "Thornheart Blade",
        ItemName = "Thornheart Blade",
        Description_ = "A blade grown around a sliver of the Monarch\'s heartwood.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Thornheart Blade",
        Passive_ = "WpnThornheart",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Warrior" }
    },
    [526] = {
        ItemId = 526,
        Name = "Deepvein Greatsword Craft",
        ItemName = "Deepvein Greatsword",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 527,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Iron = 5,
            ["Rootbound Fibre"] = 2
        }
    },
    [527] = {
        ItemId = 527,
        Name = "Deepvein Greatsword",
        ItemName = "Deepvein Greatsword",
        Description_ = "A greatsword with a vein of crystal down the fuller.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Deepvein Greatsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" }
    },
    [528] = {
        ItemId = 528,
        Name = "Heartsplitter Craft",
        ItemName = "Heartsplitter",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 529,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Heartwood = 1,
            Iron = 4,
            Mirehide = 2
        }
    },
    [529] = {
        ItemId = 529,
        Name = "Heartsplitter",
        ItemName = "Heartsplitter",
        Description_ = "A heartwood greatsword.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Heartsplitter",
        Passive_ = "WpnHeartsplitter",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Berserker" }
    },
    [530] = {
        ItemId = 530,
        Name = "Deepvein Knuckles Craft",
        ItemName = "Deepvein Knuckles",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 531,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Iron = 3,
            Mirehide = 2
        }
    },
    [531] = {
        ItemId = 531,
        Name = "Deepvein Knuckles",
        ItemName = "Deepvein Knuckles",
        Description_ = "Iron knuckles set with Deepvein Crystal.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Deepvein Knuckles",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [532] = {
        ItemId = 532,
        Name = "Rootbound Fist Craft",
        ItemName = "Rootbound Fist",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 533,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            Heartwood = 1,
            Mirehide = 2,
            ["Rootbound Fibre"] = 4
        }
    },
    [533] = {
        ItemId = 533,
        Name = "Rootbound Fist",
        ItemName = "Rootbound Fist",
        Description_ = "A gauntlet of heartwood and root fibre.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Rootbound Fist",
        Passive_ = "WpnRootboundFist",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [534] = {
        ItemId = 534,
        Name = "Deepvein Staff Craft",
        ItemName = "Deepvein Staff",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 535,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Glowcap = 2,
            ["Stillwater Veil"] = 2
        }
    },
    [535] = {
        ItemId = 535,
        Name = "Deepvein Staff",
        ItemName = "Deepvein Staff",
        Description_ = "A staff topped with a Deepvein Crystal.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Deepvein Staff",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" }
    },
    [536] = {
        ItemId = 536,
        Name = "Heartwood Staff Craft",
        ItemName = "Heartwood Staff",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 537,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 2,
            Heartwood = 1,
            ["Stillwater Veil"] = 2
        }
    },
    [537] = {
        ItemId = 537,
        Name = "Heartwood Staff",
        ItemName = "Heartwood Staff",
        Description_ = "A staff carved from the Monarch\'s heartwood.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Heartwood Staff",
        Passive_ = "WpnHeartwoodStaff",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" }
    },
    [538] = {
        ItemId = 538,
        Name = "Lantern Psalter Craft",
        ItemName = "Lantern Psalter",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 539,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            ["Lamp-glass"] = 1,
            ["Stillwater Veil"] = 2
        }
    },
    [539] = {
        ItemId = 539,
        Name = "Lantern Psalter",
        ItemName = "Lantern Psalter",
        Description_ = "A psalter with a lamp-glass lantern on its spine.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Lantern Psalter",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" }
    },
    [540] = {
        ItemId = 540,
        Name = "Monarch\'s Testament Craft",
        ItemName = "Monarch\'s Testament",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 541,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            Glowsap = 2,
            Heartwood = 1,
            ["Stillwater Veil"] = 2
        }
    },
    [541] = {
        ItemId = 541,
        Name = "Monarch\'s Testament",
        ItemName = "Monarch\'s Testament",
        Description_ = "A testament bound in the Monarch\'s heartwood.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Monarch\'s Testament",
        Passive_ = "WpnMonarch",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" }
    },
    [542] = {
        ItemId = 542,
        Name = "Deepvein Recurve Craft",
        ItemName = "Deepvein Recurve",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 543,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Mirehide = 2,
            ["Rootbound Fibre"] = 2
        }
    },
    [543] = {
        ItemId = 543,
        Name = "Deepvein Recurve",
        ItemName = "Deepvein Recurve",
        Description_ = "A recurve with crystal-set limbs.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Deepvein Recurve",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" }
    },
    [544] = {
        ItemId = 544,
        Name = "Widowmaker Craft",
        ItemName = "Widowmaker",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 545,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Heartwood = 1,
            ["Lure Bulb"] = 2,
            Mirehide = 2
        }
    },
    [545] = {
        ItemId = 545,
        Name = "Widowmaker",
        ItemName = "Widowmaker",
        Description_ = "A heartwood bow.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Widowmaker",
        Passive_ = "WpnWidowmaker",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" }
    },
    [546] = {
        ItemId = 546,
        Name = "Deepvein Stiletto Craft",
        ItemName = "Deepvein Stiletto",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 547,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Fang = 2,
            Mirehide = 2
        }
    },
    [547] = {
        ItemId = 547,
        Name = "Deepvein Stiletto",
        ItemName = "Deepvein Stiletto",
        Description_ = "A thin stiletto with a crystal pommel.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Deepvein Stiletto",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" }
    },
    [548] = {
        ItemId = 548,
        Name = "Rootfang Dagger Craft",
        ItemName = "Rootfang Dagger",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 549,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            Blightseed = 1,
            Fang = 2,
            Heartwood = 1,
            Mirehide = 2
        }
    },
    [549] = {
        ItemId = 549,
        Name = "Rootfang Dagger",
        ItemName = "Rootfang Dagger",
        Description_ = "A heartwood dagger with a blightseed in the pommel.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Rootfang Dagger",
        Passive_ = "WpnRootfang",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" }
    },
    [550] = {
        ItemId = 550,
        Name = "Delver\'s Lamp",
        ItemName = "Delver\'s Lamp",
        Description_ = "The Lost Delver\'s lamp, still lit.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 9,
            MaxMana = 6
        }
    },
    [551] = {
        ItemId = 551,
        Name = "Sunken Signet",
        ItemName = "Sunken Signet",
        Description_ = "A signet pulled from the sapwell.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 5,
            CritDamage = 10
        }
    },
    [552] = {
        ItemId = 552,
        Name = "Wyrmtooth Charm",
        ItemName = "Wyrmtooth Charm",
        Description_ = "Three teeth on a wet cord, one from each of Murkwyrm\'s heads.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "ThreeJaws",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 8
        }
    },
    [553] = {
        ItemId = 553,
        Name = "Gloom-Eye Ring",
        ItemName = "Gloom-Eye Ring",
        Description_ = "A band of dark hook-horn set with a clouded eye.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Unblinking",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 5
        }
    },
    [557] = {
        ItemId = 557,
        Name = "Swindler\'s Hoop",
        ItemName = "Swindler\'s Hoop",
        Description_ = "A gold hoop with a coin and two green stones, off the Swindler\'s ear.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SwindlersHoop",
        CombatAction_ = "SwindlerHire",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 3
        }
    },
    [558] = {
        ItemId = 558,
        Name = "Silver Eye",
        ItemName = "Silver Eye",
        Description_ = "An almond of old silver round a pale stone, taken off Silvereye\'s strand.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SilverEye",
        CombatAction_ = "SilverEyeMark",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritDamage = 10
        }
    },
    [654] = {
        ItemId = 654,
        Name = "Wayside Ward",
        ItemName = "Wayside Ward",
        Description_ = "A chip of ward-stone on moss-green cord, from the wolf that kept the wayside shrine.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WaysideWard",
        ItemImage_ = "rbxassetid://103016627885733",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 4
        }
    },
    [655] = {
        ItemId = 655,
        Name = "Wishing Coin",
        ItemName = "Wishing Coin",
        Description_ = "A green-gold coin pried off the well spider\'s back, holed and hung on a thong.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WishingCoin",
        ItemImage_ = "rbxassetid://82652987234122",
        UniqueId = "",
        Stats_ = {
            CritChance = 2
        }
    },
    [666] = {
        ItemId = 666,
        Name = "Blade\'s Cowl",
        ItemName = "Blade\'s Cowl",
        Description_ = "A hired blade\'s plum hood, still smelling of road mud.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "BladeCowl",
        Model_ = "BladesCowl",
        ItemImage_ = "rbxassetid://72926699410413",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 3,
            CritChance = 2
        }
    },
    [667] = {
        ItemId = 667,
        Name = "Oathbound Signet",
        ItemName = "Oathbound Signet",
        Description_ = "A dead knight\'s ring, the ward rune worn almost smooth.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigOathSignet",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 3,
            BlockChance = 2
        }
    },
    [668] = {
        ItemId = 668,
        Name = "Pocket Cap",
        ItemName = "Pocket Cap",
        Description_ = "A pale cap picked from the fairy ring, still faintly glowing.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "PocketCap",
        CombatAction_ = "PocketCap",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Healing = 6
        }
    },
    [669] = {
        ItemId = 669,
        Name = "Thornbound Bracer",
        ItemName = "Thornbound Bracer",
        Description_ = "A forearm guard cut from the wagon\'s bramble. The thorns grew back through the leather, pointing out.",
        Class = "Equipment",
        Category = "OffHand",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "Thornbound",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockChance = 3,
            BlockAmount = 5
        }
    },
    [670] = {
        ItemId = 670,
        Name = "Hermit\'s Knot",
        ItemName = "Hermit\'s Knot",
        Description_ = "A cord of plaited bark the hermit wore at his throat.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "HermitPatience",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 2,
            BlockChance = 2
        }
    },
    [590] = {
        ItemId = 590,
        Name = "Delver\'s Key",
        ItemName = "Delver\'s Key",
        Description_ = "A heavy iron key from the delver you cut free. He told you where the vault is.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 1,
        ItemImage_ = ""
    },
    [592] = {
        ItemId = 592,
        Name = "Delver\'s Chalk Map",
        ItemName = "Delver\'s Chalk Map",
        Description_ = "A map scratched in chalk by the delver you cut free. It shows the way into the root his shift dug into. Used up when you go in.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 1,
        ItemImage_ = ""
    },
    [593] = {
        ItemId = 593,
        Name = "Foreman\'s Shift Ledger",
        ItemName = "Foreman\'s Shift Ledger",
        Description_ = "A delver\'s copy of the foreman\'s shift ledger. It names the root they dug into, and the order he always calls first. Used up when you go in.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 1,
        ItemImage_ = ""
    },
    [594] = {
        ItemId = 594,
        Name = "Spinelight",
        ItemName = "Spinelight",
        Description_ = "A lantern bulb off a Lanternback Eel\'s neck.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [600] = {
        ItemId = 600,
        Name = "Heartamber",
        ItemName = "Heartamber",
        Description_ = "The amber knot from an Amberback Thrall\'s chest. Something small and old is caught inside it.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [601] = {
        ItemId = 601,
        Name = "Dawnwarden Plate Craft",
        ItemName = "Dawnwarden Plate",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 602,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Iron = 5,
            Scrap = 3,
            ["Ward Stone"] = 1
        }
    },
    [602] = {
        ItemId = 602,
        Name = "Dawnwarden Plate",
        ItemName = "Dawnwarden Plate",
        Description_ = "Steel plate washed pale gold, with a sun stamped over the heart.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WardensLight",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" },
        Stats_ = {
            BlockChance = 3,
            HolyDamage = 1,
            MaxHealth = 13,
            PhysDamage = 2
        }
    },
    [603] = {
        ItemId = 603,
        Name = "Zealot\'s Tabard Craft",
        ItemName = "Zealot\'s Tabard",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 604,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Amber = 2,
            Cloth = 2,
            Hide = 3,
            Iron = 3
        }
    },
    [604] = {
        ItemId = 604,
        Name = "Zealot\'s Tabard",
        ItemName = "Zealot\'s Tabard",
        Description_ = "An ivory tabard over light mail, scorched at the hem.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "TabardUnbowed",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" },
        Stats_ = {
            CritDamage = 3,
            HolyDamage = 4,
            MaxHealth = 9,
            PhysDamage = 4
        }
    },
    [605] = {
        ItemId = 605,
        Name = "Dawnwarden Helm Craft",
        ItemName = "Dawnwarden Helm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 606,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Iron = 3,
            Scrap = 2
        }
    },
    [606] = {
        ItemId = 606,
        Name = "Dawnwarden Helm",
        ItemName = "Dawnwarden Helm",
        Description_ = "A rounded steel helm with a narrow sun-slit visor.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" },
        Stats_ = {
            BlockChance = 1,
            HolyDamage = 2,
            MaxHealth = 5
        }
    },
    [607] = {
        ItemId = 607,
        Name = "Zealot\'s Coif Craft",
        ItemName = "Zealot\'s Coif",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 608,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Hide = 1,
            Iron = 1
        }
    },
    [608] = {
        ItemId = 608,
        Name = "Zealot\'s Coif",
        ItemName = "Zealot\'s Coif",
        Description_ = "A mail coif under a scorched ivory hood.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" },
        Stats_ = {
            CritDamage = 1,
            HolyDamage = 2,
            MaxHealth = 3,
            PhysDamage = 2
        }
    },
    [609] = {
        ItemId = 609,
        Name = "Squire\'s Longsword Craft",
        ItemName = "Squire\'s Longsword",
        Description_ = "A plain two-handed blade of forest iron.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 610,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Coal = 2,
            Iron = 4
        }
    },
    [610] = {
        ItemId = 610,
        Name = "Squire\'s Longsword",
        ItemName = "Squire\'s Longsword",
        Description_ = "A plain two-handed blade of forest iron, its grip worn smooth.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Squire\'s Longsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" }
    },
    [611] = {
        ItemId = 611,
        Name = "Amberlight Longsword Craft",
        ItemName = "Amberlight Longsword",
        Description_ = "A longsword with a drop of amber set in the crossguard.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 612,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Hide = 1,
            Iron = 5
        }
    },
    [612] = {
        ItemId = 612,
        Name = "Amberlight Longsword",
        ItemName = "Amberlight Longsword",
        Description_ = "A longsword with a drop of amber set in the crossguard.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Amberlight Longsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" }
    },
    [613] = {
        ItemId = 613,
        Name = "Sunforged Longsword",
        ItemName = "Sunforged Longsword",
        Description_ = "A knight\'s blade Vane the Red took as a toll, with a sun on its guard.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Sunforged Longsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" }
    },
    [614] = {
        ItemId = 614,
        Name = "Hollowbane Longsword Craft",
        ItemName = "Hollowbane Longsword",
        Description_ = "A longsword quenched over a rot splinter, its grip bound in Old Grizzle\'s hide.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 615,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Bear Hide"] = 2,
            ["Hollow Splinter"] = 2,
            Iron = 5
        }
    },
    [615] = {
        ItemId = 615,
        Name = "Hollowbane Longsword",
        ItemName = "Hollowbane Longsword",
        Description_ = "A longsword quenched over a rot splinter, its grip bound in Old Grizzle\'s hide.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Hollowbane Longsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" }
    },
    [616] = {
        ItemId = 616,
        Name = "Orelight Longsword Craft",
        ItemName = "Orelight Longsword",
        Description_ = "A longsword cut from a Rootmaw ore plate, with one of its fangs for a pommel.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 617,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 2,
            Iron = 4,
            ["Ore Plate"] = 2,
            ["Rootmaw Fang"] = 1
        }
    },
    [617] = {
        ItemId = 617,
        Name = "Orelight Longsword",
        ItemName = "Orelight Longsword",
        Description_ = "A longsword cut from a Rootmaw ore plate, with one of its fangs for a pommel.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Orelight Longsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" }
    },
    [618] = {
        ItemId = 618,
        Name = "Templar\'s Sunmedal Craft",
        ItemName = "Templar\'s Sunmedal",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 619,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Cloth = 1,
            Iron = 2
        }
    },
    [619] = {
        ItemId = 619,
        Name = "Templar\'s Sunmedal",
        ItemName = "Templar\'s Sunmedal",
        Description_ = "A brass sun on a red ribbon, worn by knights to mark their oath.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 8,
            MaxMana = 6
        }
    },
    [620] = {
        ItemId = 620,
        Name = "Threadbound Shroud Craft",
        ItemName = "Threadbound Shroud",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 621,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Brood Silk"] = 1,
            Cloth = 5,
            Glowcap = 2,
            Hide = 2
        }
    },
    [621] = {
        ItemId = 621,
        Name = "Threadbound Shroud",
        ItemName = "Threadbound Shroud",
        Description_ = "A grey grave-shroud stitched over and over with pale thread.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearStitchedSoul",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" },
        Stats_ = {
            BlockChance = 2,
            MagicDamage = 4,
            MaxHealth = 12,
            MaxMana = 3
        }
    },
    [622] = {
        ItemId = 622,
        Name = "Gravecaller\'s Robes Craft",
        ItemName = "Gravecaller\'s Robes",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 623,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 4,
            Fang = 2,
            Glowcap = 1,
            Hide = 2,
            ["Raven Feather"] = 3
        }
    },
    [623] = {
        ItemId = 623,
        Name = "Gravecaller\'s Robes",
        ItemName = "Gravecaller\'s Robes",
        Description_ = "Black robes trimmed with raven feathers.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearGraspingDark",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" },
        Stats_ = {
            CritChance = 2,
            MagicDamage = 7,
            MaxHealth = 6,
            MaxMana = 6
        }
    },
    [624] = {
        ItemId = 624,
        Name = "Thread-Warden\'s Hood Craft",
        ItemName = "Thread-Warden\'s Hood",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 625,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Fang = 1,
            Hide = 2
        }
    },
    [625] = {
        ItemId = 625,
        Name = "Thread-Warden\'s Hood",
        ItemName = "Thread-Warden\'s Hood",
        Description_ = "A heavy hood of stitched hide, pulled low over the eyes.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" },
        Stats_ = {
            BlockChance = 1,
            MagicDamage = 2,
            MaxHealth = 5
        }
    },
    [626] = {
        ItemId = 626,
        Name = "Gravecaller\'s Cowl Craft",
        ItemName = "Gravecaller\'s Cowl",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 627,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Glowcap = 1,
            ["Raven Feather"] = 1
        }
    },
    [627] = {
        ItemId = 627,
        Name = "Gravecaller\'s Cowl",
        ItemName = "Gravecaller\'s Cowl",
        Description_ = "A soft black cowl with a raven feather tucked at the brow.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" },
        Stats_ = {
            MagicDamage = 4,
            MaxHealth = 2,
            MaxMana = 3
        }
    },
    [628] = {
        ItemId = 628,
        Name = "Gravewick Lantern Craft",
        ItemName = "Gravewick Lantern",
        Description_ = "A tin lantern with a glowcap for a wick.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 629,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Glowcap = 2,
            Iron = 1,
            Scrap = 3
        }
    },
    [629] = {
        ItemId = 629,
        Name = "Gravewick Lantern",
        ItemName = "Gravewick Lantern",
        Description_ = "A tin lantern with a glowcap for a wick.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Gravewick Lantern",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" }
    },
    [630] = {
        ItemId = 630,
        Name = "Ravenbone Lantern Craft",
        ItemName = "Ravenbone Lantern",
        Description_ = "An iron lantern hung from a raven\'s bone.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 631,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Iron = 2,
            ["Raven Feather"] = 2,
            Scrap = 3
        }
    },
    [631] = {
        ItemId = 631,
        Name = "Ravenbone Lantern",
        ItemName = "Ravenbone Lantern",
        Description_ = "An iron lantern hung from a raven\'s bone.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Ravenbone Lantern",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" }
    },
    [632] = {
        ItemId = 632,
        Name = "Wardstone Lantern Craft",
        ItemName = "Wardstone Lantern",
        Description_ = "A heavy iron lantern caged around a Ward Stone.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 633,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Coal = 1,
            Iron = 3,
            Scrap = 3,
            ["Ward Stone"] = 1
        }
    },
    [633] = {
        ItemId = 633,
        Name = "Wardstone Lantern",
        ItemName = "Wardstone Lantern",
        Description_ = "A heavy iron lantern caged around a Ward Stone.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Wardstone Lantern",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" }
    },
    [634] = {
        ItemId = 634,
        Name = "Feyfire Lantern Craft",
        ItemName = "Feyfire Lantern",
        Description_ = "Fey cloth stretched over a frame of feathers.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 635,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Fey Cloth"] = 3,
            Glowcap = 2,
            ["Raven Feather"] = 2
        }
    },
    [635] = {
        ItemId = 635,
        Name = "Feyfire Lantern",
        ItemName = "Feyfire Lantern",
        Description_ = "Fey cloth stretched over a frame of feathers.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Feyfire Lantern",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" }
    },
    [636] = {
        ItemId = 636,
        Name = "Deepvein Lantern Craft",
        ItemName = "Deepvein Lantern",
        Description_ = "A lantern with a Deepvein Crystal for a flame.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 637,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Glowcap = 2,
            ["Stillwater Veil"] = 2
        }
    },
    [637] = {
        ItemId = 637,
        Name = "Deepvein Lantern",
        ItemName = "Deepvein Lantern",
        Description_ = "A lantern with a Deepvein Crystal for a flame.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Deepvein Lantern",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" }
    },
    [638] = {
        ItemId = 638,
        Name = "Barrowlight",
        ItemName = "Barrowlight",
        Description_ = "The Barrow King\'s own lantern, a pale crystal caged in barrow iron.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Barrowlight",
        Passive_ = "WpnBarrowlight",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" }
    },
    [639] = {
        ItemId = 639,
        Name = "Bone-Thread Locket Craft",
        ItemName = "Bone-Thread Locket",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 2,
        CraftItemId = 640,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Brood Silk"] = 1,
            Cloth = 1,
            Fang = 2
        }
    },
    [640] = {
        ItemId = 640,
        Name = "Bone-Thread Locket",
        ItemName = "Bone-Thread Locket",
        Description_ = "A small bone locket bound shut with brood silk.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 10,
            MaxMana = 2
        }
    },
    [641] = {
        ItemId = 641,
        Name = "Barrow-Crown Shard",
        ItemName = "Barrow-Crown Shard",
        Description_ = "A sliver of the Barrow King\'s crown on a cord.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigBarrowCrown",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 5
        }
    },
    [642] = {
        ItemId = 642,
        Name = "Stormglass Coat Craft",
        ItemName = "Stormglass Coat",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 643,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 4,
            Glowcap = 1,
            Hide = 3,
            Iron = 2,
            Sapphire = 1
        }
    },
    [643] = {
        ItemId = 643,
        Name = "Stormglass Coat",
        ItemName = "Stormglass Coat",
        Description_ = "A long oilcloth coat sewn with glass beads that hum before a storm.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GroundingRod",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" },
        Stats_ = {
            MagicDamage = 7,
            MaxHealth = 9,
            MaxMana = 5
        }
    },
    [644] = {
        ItemId = 644,
        Name = "Stormglass Stetson Craft",
        ItemName = "Stormglass Stetson",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 645,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Glowcap = 1,
            Hide = 2,
            Iron = 1
        }
    },
    [645] = {
        ItemId = 645,
        Name = "Stormglass Stetson",
        ItemName = "Stormglass Stetson",
        Description_ = "A wide-brimmed gambler\'s hat wound with copper wire, a vial of trapped lightning tucked in the band.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Model_ = "StormglassStetson",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" },
        Stats_ = {
            MagicDamage = 3,
            MaxHealth = 3,
            MaxMana = 4
        }
    },
    [646] = {
        ItemId = 646,
        Name = "Courier\'s Duster Craft",
        ItemName = "Courier\'s Duster",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 647,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Glimmerdust = 2,
            ["Lure Bulb"] = 2,
            Mirehide = 4,
            ["Rootbound Fibre"] = 3,
            Spinelight = 1
        }
    },
    [647] = {
        ItemId = 647,
        Name = "Courier\'s Duster",
        ItemName = "Courier\'s Duster",
        Description_ = "A mire-hide duster with deep pockets for spare rounds.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "FastHands",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" },
        Stats_ = {
            CritChance = 5,
            InitiativeBonus = 7,
            MaxHealth = 14,
            PhysDamage = 4
        }
    },
    [648] = {
        ItemId = 648,
        Name = "Courier\'s Last Round Craft",
        ItemName = "Courier\'s Last Round",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 649,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Hide = 1,
            ["Lamp-glass"] = 1
        }
    },
    [649] = {
        ItemId = 649,
        Name = "Courier\'s Last Round",
        ItemName = "Courier\'s Last Round",
        Description_ = "A single silver round on a worn leather cord, scratched with tally marks.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            InitiativeBonus = 5,
            MaxHealth = 9,
            MaxMana = 4
        }
    },
    [650] = {
        ItemId = 650,
        Name = "Alms Charm",
        ItemName = "Alms Charm",
        Description_ = "A wax-sealed tithe tag on a cord.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "AlmsCharm",
        ItemImage_ = "rbxassetid://103028195994262",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 8
        }
    },
    [651] = {
        ItemId = 651,
        Name = "Lookout\'s Spyglass",
        ItemName = "Lookout\'s Spyglass",
        Description_ = "A dented brass spyglass off the raiders\' captain.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "LookoutSpyglass",
        ItemImage_ = "rbxassetid://72305875157655",
        UniqueId = "",
        Stats_ = {
            InitiativeBonus = 5
        }
    },
    [652] = {
        ItemId = 652,
        Name = "Drowned Handbell",
        ItemName = "Drowned Handbell",
        Description_ = "A small iron bell, crusted with salt.",
        Class = "Equipment",
        Category = "Back",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "DrownedHandbell",
        CombatAction_ = "WardensBellRing",
        Signature_ = true,
        ItemImage_ = "rbxassetid://127626426522640",
        UniqueId = "",
        Stats_ = {
            MaxMana = 6
        }
    },
    [653] = {
        ItemId = 653,
        Name = "Stormglass",
        ItemName = "Stormglass",
        Description_ = "Swamp sand fused into pale glass where lightning hit the mud.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = "rbxassetid://97992002705501"
    },
    [671] = {
        ItemId = 671,
        Name = "Eclipse Shard",
        ItemName = "Eclipse Shard",
        Description_ = "A sliver of black glass that only breaks off something killed under a heavy Dread. Used at the Craft bench to temper gear.",
        Class = "",
        Category = "Materials",
        Tier = 4,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = "rbxassetid://122295368783847"
    },
    [672] = {
        ItemId = 672,
        Name = "Vowbrand",
        ItemName = "Vowbrand",
        Description_ = "A brand still hot from a boss\'s last breath. At the Eclipse Forge it burns one of the run\'s sworn vows into a piece of gear, or burns a new one over the old.",
        Class = "",
        Category = "Materials",
        Tier = 4,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = "rbxassetid://80347388116265"
    },
    [656] = {
        ItemId = 656,
        Name = "Tinker\'s Flintlocks Craft",
        ItemName = "Tinker\'s Flintlocks",
        Description_ = "A matched pair of plain iron flintlocks.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 657,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Coal = 2,
            Iron = 4
        }
    },
    [657] = {
        ItemId = 657,
        Name = "Tinker\'s Flintlocks",
        ItemName = "Tinker\'s Flintlocks",
        Description_ = "A matched pair of plain iron flintlocks, filed true by a tinker.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Tinker\'s Flintlocks",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" }
    },
    [658] = {
        ItemId = 658,
        Name = "Amberpan Flintlocks Craft",
        ItemName = "Amberpan Flintlocks",
        Description_ = "Flintlocks with amber set in their priming pans.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 659,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Amber = 1,
            Hide = 1,
            Iron = 5
        }
    },
    [659] = {
        ItemId = 659,
        Name = "Amberpan Flintlocks",
        ItemName = "Amberpan Flintlocks",
        Description_ = "Flintlocks with amber set in their priming pans.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Amberpan Flintlocks",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" }
    },
    [660] = {
        ItemId = 660,
        Name = "Grizzlebore Flintlocks Craft",
        ItemName = "Grizzlebore Flintlocks",
        Description_ = "Heavy-bored flintlocks with grips wrapped in Old Grizzle\'s hide.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 661,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Bear Hide"] = 2,
            ["Hollow Splinter"] = 2,
            Iron = 5
        }
    },
    [661] = {
        ItemId = 661,
        Name = "Grizzlebore Flintlocks",
        ItemName = "Grizzlebore Flintlocks",
        Description_ = "Heavy-bored flintlocks with grips wrapped in Old Grizzle\'s hide.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Grizzlebore Flintlocks",
        Passive_ = "WpnGrizzlebore",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" }
    },
    [662] = {
        ItemId = 662,
        Name = "Orebore Flintlocks Craft",
        ItemName = "Orebore Flintlocks",
        Description_ = "Flintlocks with barrels bored from a Rootmaw ore plate.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 663,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 2,
            Iron = 4,
            ["Ore Plate"] = 2,
            ["Rootmaw Fang"] = 1
        }
    },
    [663] = {
        ItemId = 663,
        Name = "Orebore Flintlocks",
        ItemName = "Orebore Flintlocks",
        Description_ = "Flintlocks with barrels bored from a Rootmaw ore plate and a fang for each hammer.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Orebore Flintlocks",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" }
    },
    [664] = {
        ItemId = 664,
        Name = "Stormglass Flintlocks Craft",
        ItemName = "Stormglass Flintlocks",
        Description_ = "Flintlocks with stormglass set behind each flint.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 665,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Hide = 2,
            Iron = 4,
            Stormglass = 2
        }
    },
    [665] = {
        ItemId = 665,
        Name = "Stormglass Flintlocks",
        ItemName = "Stormglass Flintlocks",
        Description_ = "Flintlocks with stormglass set behind each flint.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Stormglass Flintlocks",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" }
    },
    [673] = {
        ItemId = 673,
        Name = "Hangman\'s Bough",
        ItemName = "Hangman\'s Bough",
        Description_ = "",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [674] = {
        ItemId = 674,
        Name = "Thrall Sackcloth",
        ItemName = "Thrall Sackcloth",
        Description_ = "",
        Class = "",
        Category = "Materials",
        Tier = 1,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [675] = {
        ItemId = 675,
        Name = "Witchfire Wick",
        ItemName = "Witchfire Wick",
        Description_ = "",
        Class = "",
        Category = "Materials",
        Tier = 2,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [676] = {
        ItemId = 676,
        Name = "Warden\'s Hook",
        ItemName = "Warden\'s Hook",
        Description_ = "",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [677] = {
        ItemId = 677,
        Name = "Eater\'s Ember",
        ItemName = "Eater\'s Ember",
        Description_ = "",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [678] = {
        ItemId = 678,
        Name = "Hex-Knot Heart",
        ItemName = "Hex-Knot Heart",
        Description_ = "",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [679] = {
        ItemId = 679,
        Name = "Gutstring",
        ItemName = "Gutstring",
        Description_ = "",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Gutstring",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" }
    },
    [680] = {
        ItemId = 680,
        Name = "Hangman\'s Longbow Craft",
        ItemName = "Hangman\'s Longbow",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 681,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Hangman\'s Bough"] = 1,
            Hide = 2,
            Iron = 1,
            ["Wicker Twine"] = 3
        }
    },
    [681] = {
        ItemId = 681,
        Name = "Hangman\'s Longbow",
        ItemName = "Hangman\'s Longbow",
        Description_ = "",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Hangman\'s Longbow",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" }
    },
    [682] = {
        ItemId = 682,
        Name = "Book of Names Craft",
        ItemName = "Book of Names",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 683,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Fey Cloth"] = 1,
            ["Hex-Knot Heart"] = 1,
            ["Name Ribbon"] = 3
        }
    },
    [683] = {
        ItemId = 683,
        Name = "Book of Names",
        ItemName = "Book of Names",
        Description_ = "",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Book of Names",
        Passive_ = "WpnBookOfNames",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" }
    },
    [684] = {
        ItemId = 684,
        Name = "Wickerbound Hymnal Craft",
        ItemName = "Wickerbound Hymnal",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 685,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            ["Wicker Twine"] = 2,
            Witchroot = 1
        }
    },
    [685] = {
        ItemId = 685,
        Name = "Wickerbound Hymnal",
        ItemName = "Wickerbound Hymnal",
        Description_ = "",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Wickerbound Hymnal",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" }
    },
    [686] = {
        ItemId = 686,
        Name = "Cinderheart Gauntlets Craft",
        ItemName = "Cinderheart Gauntlets",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 687,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            ["Eater\'s Ember"] = 1,
            Hide = 2,
            Iron = 3
        }
    },
    [687] = {
        ItemId = 687,
        Name = "Cinderheart Gauntlets",
        ItemName = "Cinderheart Gauntlets",
        Description_ = "",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Cinderheart Gauntlets",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [688] = {
        ItemId = 688,
        Name = "Mandrake Staff Craft",
        ItemName = "Mandrake Staff",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 689,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Hangman\'s Bough"] = 1,
            ["Hex-Knot Heart"] = 1,
            ["Mandrake Root"] = 2
        }
    },
    [689] = {
        ItemId = 689,
        Name = "Mandrake Staff",
        ItemName = "Mandrake Staff",
        Description_ = "",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Mandrake Staff",
        Passive_ = "WpnMandrake",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" }
    },
    [690] = {
        ItemId = 690,
        Name = "Warden\'s Hookblade Craft",
        ItemName = "Warden\'s Hookblade",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 691,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Iron = 2,
            ["Thrall Sackcloth"] = 2,
            ["Warden\'s Hook"] = 1
        }
    },
    [691] = {
        ItemId = 691,
        Name = "Warden\'s Hookblade",
        ItemName = "Warden\'s Hookblade",
        Description_ = "",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Warden\'s Hookblade",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" }
    },
    [692] = {
        ItemId = 692,
        Name = "Well-Chain Lantern Craft",
        ItemName = "Well-Chain Lantern",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 693,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Hex-Knot Heart"] = 1,
            Iron = 3,
            ["Witchfire Wick"] = 1
        }
    },
    [693] = {
        ItemId = 693,
        Name = "Well-Chain Lantern",
        ItemName = "Well-Chain Lantern",
        Description_ = "",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Well-Chain Lantern",
        Passive_ = "WpnWellChain",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" }
    },
    [694] = {
        ItemId = 694,
        Name = "Witch-Hunter\'s Flintlocks Craft",
        ItemName = "Witch-Hunter\'s Flintlocks",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 695,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Coal = 1,
            ["Hex Stone"] = 1,
            Iron = 3,
            ["Witchfire Wick"] = 1
        }
    },
    [695] = {
        ItemId = 695,
        Name = "Witch-Hunter\'s Flintlocks",
        ItemName = "Witch-Hunter\'s Flintlocks",
        Description_ = "",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Witch-Hunter\'s Flintlocks",
        Passive_ = "WpnWitchHunter",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" }
    },
    [696] = {
        ItemId = 696,
        Name = "Witch-Hunter\'s Hat Craft",
        ItemName = "Witch-Hunter\'s Hat",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 697,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Hide = 2,
            ["Thrall Sackcloth"] = 2,
            ["Wicker Twine"] = 1
        }
    },
    [697] = {
        ItemId = 697,
        Name = "Witch-Hunter\'s Hat",
        ItemName = "Witch-Hunter\'s Hat",
        Description_ = "",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" },
        Stats_ = {
            CritChance = 2,
            MaxHealth = 3,
            PhysDamage = 2
        }
    },
    [698] = {
        ItemId = 698,
        Name = "Name-Ribbon Sash Craft",
        ItemName = "Name-Ribbon Sash",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 2,
        CraftItemId = 699,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            ["Name Ribbon"] = 2
        }
    },
    [699] = {
        ItemId = 699,
        Name = "Name-Ribbon Sash",
        ItemName = "Name-Ribbon Sash",
        Description_ = "",
        Class = "Equipment",
        Category = "Waist",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Healing = 6,
            MaxMana = 4
        }
    },
    [700] = {
        ItemId = 700,
        Name = "Witchfire Wick Earring Craft",
        ItemName = "Witchfire Wick Earring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 2,
        CraftItemId = 701,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Scrap = 1,
            ["Witchfire Wick"] = 1
        }
    },
    [701] = {
        ItemId = 701,
        Name = "Witchfire Wick Earring",
        ItemName = "Witchfire Wick Earring",
        Description_ = "",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 2,
            HolyDamage = 3
        }
    },
    [702] = {
        ItemId = 702,
        Name = "Cauldron-Iron Ring Craft",
        ItemName = "Cauldron-Iron Ring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 2,
        CraftItemId = 703,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            ["Hex Stone"] = 1,
            Iron = 1,
            Witchroot = 2
        }
    },
    [703] = {
        ItemId = 703,
        Name = "Cauldron-Iron Ring",
        ItemName = "Cauldron-Iron Ring",
        Description_ = "",
        Class = "Equipment",
        Category = "Rings",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MagicDamage = 3,
            ManaRegen = 3
        }
    },
    [704] = {
        ItemId = 704,
        Name = "Sackcloth Shroud Craft",
        ItemName = "Sackcloth Shroud",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 2,
        CraftItemId = 705,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            ["Thrall Sackcloth"] = 3,
            ["Wicker Twine"] = 1
        }
    },
    [705] = {
        ItemId = 705,
        Name = "Sackcloth Shroud",
        ItemName = "Sackcloth Shroud",
        Description_ = "",
        Class = "Equipment",
        Category = "Back",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockChance = 2,
            DodgeChance = 3
        }
    },
    [706] = {
        ItemId = 706,
        Name = "Emberheart Torc Craft",
        ItemName = "Emberheart Torc",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 707,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            ["Eater\'s Ember"] = 1,
            Iron = 1
        }
    },
    [707] = {
        ItemId = 707,
        Name = "Emberheart Torc",
        ItemName = "Emberheart Torc",
        Description_ = "",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 6
        }
    },
    [708] = {
        ItemId = 708,
        Name = "Warden\'s Pyre Mantle Craft",
        ItemName = "Warden\'s Pyre Mantle",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 3,
        CraftItemId = 709,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Hide = 2,
            ["Warden\'s Hook"] = 1,
            ["Wicker Twine"] = 2
        }
    },
    [709] = {
        ItemId = 709,
        Name = "Warden\'s Pyre Mantle",
        ItemName = "Warden\'s Pyre Mantle",
        Description_ = "",
        Class = "Equipment",
        Category = "Back",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockAmount = 6,
            BlockChance = 3
        }
    },
    [710] = {
        ItemId = 710,
        Name = "HexMaw\'s Eye",
        ItemName = "HexMaw\'s Eye",
        Description_ = "",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigHexEye",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 5
        }
    },
    [711] = {
        ItemId = 711,
        Name = "Clucksworth\'s Lucky Feather",
        ItemName = "Clucksworth\'s Lucky Feather",
        Description_ = "",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 2,
            InitiativeBonus = 5
        }
    },
    [712] = {
        ItemId = 712,
        Name = "Tithe Ash",
        ItemName = "Tithe Ash",
        Description_ = "Grey ash scraped from the Tithe-Keeper\'s bone censer.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [713] = {
        ItemId = 713,
        Name = "Tithe-Coin Chain",
        ItemName = "Tithe-Coin Chain",
        Description_ = "Tithe coins from the Hold, strung on a chain.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearTitheChain",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 5
        }
    },
    [714] = {
        ItemId = 714,
        Name = "Tithe-Keeper\'s Crook",
        ItemName = "Tithe-Keeper\'s Crook",
        Description_ = "The Tithe-Keeper\'s rune crook, with his bone censer hung from the hook.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Tithe-Keeper\'s Crook",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" }
    },
    [715] = {
        ItemId = 715,
        Name = "Quartz",
        ItemName = "Quartz",
        Description_ = "Milky quartz cut from the Tithe Hold\'s quarry.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [716] = {
        ItemId = 716,
        Name = "Quartz Signet Craft",
        ItemName = "Quartz Signet",
        Description_ = "A heavy iron signet set with a polished slab of quartz.",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 3,
        CraftItemId = 717,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Quartz = 2,
            Iron = 1,
            Coilscale = 1
        }
    },
    [717] = {
        ItemId = 717,
        Name = "Quartz Signet",
        ItemName = "Quartz Signet",
        Description_ = "A heavy iron signet set with a polished slab of quartz.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MagicDamage = 3,
            CritChance = 3,
            CritDamage = 5
        }
    },
    [718] = {
        ItemId = 718,
        Name = "Warding Quartz Craft",
        ItemName = "Warding Quartz",
        Description_ = "A shard of quartz scored with rite chalk.",
        Class = "CraftItem",
        Category = "Potions",
        Tier = 3,
        CraftItemId = 719,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Quartz = 1,
            ["Rite Chalk"] = 1
        }
    },
    [719] = {
        ItemId = 719,
        Name = "Warding Quartz",
        ItemName = "Warding Quartz",
        Description_ = "A shard of quartz scored with rite chalk. Break it on your turn in battle to clear one debuff from every hero.",
        Class = "",
        Category = "Potions",
        Tier = 3,
        Quantity = 1,
        QuantityLimit = 2,
        CombatAction_ = "WardingQuartz",
        ItemImage_ = ""
    },
    [720] = {
        ItemId = 720,
        Name = "Quartz Lens Craft",
        ItemName = "Quartz Lens",
        Description_ = "A ground quartz lens on an iron chain, with a Deepvein Crystal at its heart. Casters see through it.",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 721,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Quartz = 2,
            ["Deepvein Crystal"] = 1,
            Iron = 1
        }
    },
    [721] = {
        ItemId = 721,
        Name = "Quartz Lens",
        ItemName = "Quartz Lens",
        Description_ = "A ground quartz lens on an iron chain, with a Deepvein Crystal at its heart. Casters see through it.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MagicDamage = 3,
            HolyDamage = 3,
            ManaRegen = 4
        }
    },
    [722] = {
        ItemId = 722,
        Name = "Grizzle\'s Broken Fang",
        ItemName = "Grizzle\'s Broken Fang",
        Description_ = "A fang snapped off in the fight, still rooted in a scrap of gum.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [723] = {
        ItemId = 723,
        Name = "Alpha\'s Silver Tooth",
        ItemName = "Alpha\'s Silver Tooth",
        Description_ = "A pale tooth from the Dire Wolf, bright as moonlight.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [724] = {
        ItemId = 724,
        Name = "Mother\'s Silk Gland",
        ItemName = "Mother\'s Silk Gland",
        Description_ = "A gland that still weeps brood silk.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [725] = {
        ItemId = 725,
        Name = "Troll\'s Toll Coin",
        ItemName = "Troll\'s Toll Coin",
        Description_ = "A worn coin the Bridge Troll kept for himself.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [726] = {
        ItemId = 726,
        Name = "Chief\'s Coin Pouch",
        ItemName = "Chief\'s Coin Pouch",
        Description_ = "Vane the Red\'s own pouch, the drawstring cut.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [727] = {
        ItemId = 727,
        Name = "Goblin King\'s Signet",
        ItemName = "Goblin King\'s Signet",
        Description_ = "A crude gold signet, far too big for a goblin finger.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [728] = {
        ItemId = 728,
        Name = "Hrolf\'s Torc Ring",
        ItemName = "Hrolf\'s Torc Ring",
        Description_ = "A twisted iron ring from Hrolf\'s torc.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [729] = {
        ItemId = 729,
        Name = "Broken Oath-Seal",
        ItemName = "Broken Oath-Seal",
        Description_ = "The wax seal of an oath the Fallen Knight broke.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [730] = {
        ItemId = 730,
        Name = "HexMaw\'s Cinder Eye",
        ItemName = "HexMaw\'s Cinder Eye",
        Description_ = "A coal-black eye that still smoulders.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [731] = {
        ItemId = 731,
        Name = "Wicker Heart-Knot",
        ItemName = "Wicker Heart-Knot",
        Description_ = "The knot at the centre of the Wickermother\'s weave.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [732] = {
        ItemId = 732,
        Name = "Spent Storm Cartridge",
        ItemName = "Spent Storm Cartridge",
        Description_ = "A blackened cartridge that still crackles.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [733] = {
        ItemId = 733,
        Name = "Thornseer\'s Eye",
        ItemName = "Thornseer\'s Eye",
        Description_ = "A pale eye on a hooked stalk.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [734] = {
        ItemId = 734,
        Name = "Murkwyrm\'s Tooth",
        ItemName = "Murkwyrm\'s Tooth",
        Description_ = "A tooth as long as a hand, slick with silt.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [735] = {
        ItemId = 735,
        Name = "Barrow-Crown Fragment",
        ItemName = "Barrow-Crown Fragment",
        Description_ = "A shard of the Barrow King\'s crown, cold to touch.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [736] = {
        ItemId = 736,
        Name = "Drowned Bell-Rope",
        ItemName = "Drowned Bell-Rope",
        Description_ = "A sodden length of rope from the Bellwarden\'s bell.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [737] = {
        ItemId = 737,
        Name = "Foreman\'s Pay Chit",
        ItemName = "Foreman\'s Pay Chit",
        Description_ = "An iron chit stamped with the Foreman\'s mark.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [738] = {
        ItemId = 738,
        Name = "Tithe Ledger Page",
        ItemName = "Tithe Ledger Page",
        Description_ = "A page torn from the Tithe-Keeper\'s ledger.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [739] = {
        ItemId = 739,
        Name = "Knell\'s Clapper",
        ItemName = "Knell\'s Clapper",
        Description_ = "The iron clapper of the Knell\'s bell.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [740] = {
        ItemId = 740,
        Name = "Ossarch\'s Knucklebone",
        ItemName = "Ossarch\'s Knucklebone",
        Description_ = "A knucklebone the size of a fist.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [741] = {
        ItemId = 741,
        Name = "Undercoil\'s Last Scale",
        ItemName = "Undercoil\'s Last Scale",
        Description_ = "The last scale the Undercoil shed.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [742] = {
        ItemId = 742,
        Name = "Alphafang",
        ItemName = "Alphafang",
        Description_ = "An earring made from the Dire Wolf\'s tooth.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigAlphafang",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 3
        }
    },
    [743] = {
        ItemId = 743,
        Name = "Toll Stone",
        ItemName = "Toll Stone",
        Description_ = "A belt hung with a flat stone and the troll\'s coin.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigTollStone",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 6
        }
    },
    [744] = {
        ItemId = 744,
        Name = "Bearsark\'s Torc",
        ItemName = "Bearsark\'s Torc",
        Description_ = "A twisted iron torc from Hrolf\'s neck.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigBearsarkTorc",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 6
        }
    },
    [745] = {
        ItemId = 745,
        Name = "Hot Barrel Holster",
        ItemName = "Hot Barrel Holster",
        Description_ = "A scorched holster that never quite cools.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigHotBarrel",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            InitiativeBonus = 4
        }
    },
    [746] = {
        ItemId = 746,
        Name = "Knell\'s Tongue",
        ItemName = "Knell\'s Tongue",
        Description_ = "A sliver of the Knell\'s clapper, hung from a hook.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigKnellTongue",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 3,
            MaxMana = 4
        }
    },
    [747] = {
        ItemId = 747,
        Name = "Foreman\'s Rivet",
        ItemName = "Foreman\'s Rivet",
        Description_ = "A ring hammered from the Foreman\'s rivets.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigForemanRivet",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            PhysDamage = 2,
            MagicDamage = 2
        }
    },
    [748] = {
        ItemId = 748,
        Name = "Bone Ward",
        ItemName = "Bone Ward",
        Description_ = "A mantle of knucklebones laced on cord.",
        Class = "Equipment",
        Category = "Back",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigBoneWard",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            BlockChance = 2,
            MaxHealth = 4
        }
    },
    [749] = {
        ItemId = 749,
        Name = "Shed Coilscale",
        ItemName = "Shed Coilscale",
        Description_ = "A cloak of shed coilscale, light as paper.",
        Class = "Equipment",
        Category = "Back",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigShedCoilscale",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 2,
            MaxHealth = 4
        }
    },
    [750] = {
        ItemId = 750,
        Name = "Grizzle\'s Fang Necklace Craft",
        ItemName = "Grizzle\'s Fang Necklace",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 50,
        Level = 2,
        Reveal_ = "Grizzle\'s Broken Fang",
        ItemImage_ = "",
        Ingredients = {
            ["Grizzle\'s Broken Fang"] = 1,
            Hide = 3,
            Fang = 2,
            Gold = 250
        }
    },
    [751] = {
        ItemId = 751,
        Name = "Alphafang Craft",
        ItemName = "Alphafang",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 3,
        CraftItemId = 742,
        Level = 2,
        Reveal_ = "Alpha\'s Silver Tooth",
        ItemImage_ = "",
        Ingredients = {
            ["Alpha\'s Silver Tooth"] = 1,
            Fang = 3,
            Iron = 1,
            Gold = 250
        }
    },
    [752] = {
        ItemId = 752,
        Name = "Mother\'s Silk Shroud Craft",
        ItemName = "Mother\'s Silk Shroud",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 3,
        CraftItemId = 51,
        Level = 2,
        Reveal_ = "Mother\'s Silk Gland",
        ItemImage_ = "",
        Ingredients = {
            ["Mother\'s Silk Gland"] = 1,
            Cloth = 3,
            ["Poison Sac"] = 1,
            Gold = 250
        }
    },
    [753] = {
        ItemId = 753,
        Name = "Toll Stone Craft",
        ItemName = "Toll Stone",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 3,
        CraftItemId = 743,
        Level = 2,
        Reveal_ = "Troll\'s Toll Coin",
        ItemImage_ = "",
        Ingredients = {
            ["Troll\'s Toll Coin"] = 1,
            Scrap = 3,
            Iron = 2,
            Gold = 250
        }
    },
    [754] = {
        ItemId = 754,
        Name = "Plunderer\'s Purse Craft",
        ItemName = "Plunderer\'s Purse",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 3,
        CraftItemId = 52,
        Level = 2,
        Reveal_ = "Chief\'s Coin Pouch",
        ItemImage_ = "",
        Ingredients = {
            ["Chief\'s Coin Pouch"] = 1,
            Hide = 2,
            Cloth = 2,
            Gold = 250
        }
    },
    [755] = {
        ItemId = 755,
        Name = "King\'s Coin Necklace Craft",
        ItemName = "King\'s Coin Necklace",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 408,
        Level = 2,
        Reveal_ = "Goblin King\'s Signet",
        ItemImage_ = "",
        Ingredients = {
            ["Goblin King\'s Signet"] = 1,
            Iron = 2,
            Scrap = 2,
            Gold = 250
        }
    },
    [756] = {
        ItemId = 756,
        Name = "Bearsark\'s Torc Craft",
        ItemName = "Bearsark\'s Torc",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 744,
        Level = 2,
        Reveal_ = "Hrolf\'s Torc Ring",
        ItemImage_ = "",
        Ingredients = {
            ["Hrolf\'s Torc Ring"] = 1,
            Iron = 3,
            Hide = 2,
            Gold = 250
        }
    },
    [757] = {
        ItemId = 757,
        Name = "Oathbound Signet Craft",
        ItemName = "Oathbound Signet",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 3,
        CraftItemId = 667,
        Level = 2,
        Reveal_ = "Broken Oath-Seal",
        ItemImage_ = "",
        Ingredients = {
            ["Broken Oath-Seal"] = 1,
            Iron = 2,
            ["Ward Stone"] = 1,
            Gold = 250
        }
    },
    [758] = {
        ItemId = 758,
        Name = "HexMaw\'s Eye Craft",
        ItemName = "HexMaw\'s Eye",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 710,
        Level = 2,
        Reveal_ = "HexMaw\'s Cinder Eye",
        ItemImage_ = "",
        Ingredients = {
            ["HexMaw\'s Cinder Eye"] = 1,
            ["Wicker Twine"] = 2,
            ["Witchfire Wick"] = 1,
            Gold = 250
        }
    },
    [759] = {
        ItemId = 759,
        Name = "Wickerheart Charm Craft",
        ItemName = "Wickerheart Charm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 282,
        Level = 2,
        Reveal_ = "Wicker Heart-Knot",
        ItemImage_ = "",
        Ingredients = {
            ["Wicker Heart-Knot"] = 1,
            ["Wicker Twine"] = 3,
            Cloth = 1,
            Gold = 250
        }
    },
    [760] = {
        ItemId = 760,
        Name = "Hot Barrel Holster Craft",
        ItemName = "Hot Barrel Holster",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 3,
        CraftItemId = 745,
        Level = 2,
        Reveal_ = "Spent Storm Cartridge",
        ItemImage_ = "",
        Ingredients = {
            ["Spent Storm Cartridge"] = 1,
            Hide = 2,
            Iron = 2,
            Gold = 250
        }
    },
    [761] = {
        ItemId = 761,
        Name = "Gloom-Eye Ring Craft",
        ItemName = "Gloom-Eye Ring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 3,
        CraftItemId = 553,
        Level = 3,
        Reveal_ = "Thornseer\'s Eye",
        ItemImage_ = "",
        Ingredients = {
            ["Thornseer\'s Eye"] = 1,
            ["Deepvein Crystal"] = 1,
            Mirehide = 2,
            Gold = 400
        }
    },
    [762] = {
        ItemId = 762,
        Name = "Wyrmtooth Charm Craft",
        ItemName = "Wyrmtooth Charm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 552,
        Level = 3,
        Reveal_ = "Murkwyrm\'s Tooth",
        ItemImage_ = "",
        Ingredients = {
            ["Murkwyrm\'s Tooth"] = 1,
            ["Deepvein Crystal"] = 1,
            Mirehide = 2,
            Gold = 400
        }
    },
    [763] = {
        ItemId = 763,
        Name = "Barrow-Crown Shard Craft",
        ItemName = "Barrow-Crown Shard",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 641,
        Level = 3,
        Reveal_ = "Barrow-Crown Fragment",
        ItemImage_ = "",
        Ingredients = {
            ["Barrow-Crown Fragment"] = 1,
            ["Rootbound Fibre"] = 2,
            Iron = 1,
            Gold = 400
        }
    },
    [764] = {
        ItemId = 764,
        Name = "Drowned Handbell Craft",
        ItemName = "Drowned Handbell",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 3,
        CraftItemId = 652,
        Level = 3,
        Reveal_ = "Drowned Bell-Rope",
        ItemImage_ = "",
        Ingredients = {
            ["Drowned Bell-Rope"] = 1,
            ["Stillwater Veil"] = 2,
            Iron = 1,
            Gold = 400
        }
    },
    [765] = {
        ItemId = 765,
        Name = "Foreman\'s Rivet Craft",
        ItemName = "Foreman\'s Rivet",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 3,
        CraftItemId = 747,
        Level = 3,
        Reveal_ = "Foreman\'s Pay Chit",
        ItemImage_ = "",
        Ingredients = {
            ["Foreman\'s Pay Chit"] = 1,
            Iron = 2,
            ["Rootbound Fibre"] = 2,
            Gold = 400
        }
    },
    [766] = {
        ItemId = 766,
        Name = "Tithe-Coin Chain Craft",
        ItemName = "Tithe-Coin Chain",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 713,
        Level = 3,
        Reveal_ = "Tithe Ledger Page",
        ItemImage_ = "",
        Ingredients = {
            ["Tithe Ledger Page"] = 1,
            Quartz = 1,
            Iron = 1,
            Gold = 400
        }
    },
    [767] = {
        ItemId = 767,
        Name = "Knell\'s Tongue Craft",
        ItemName = "Knell\'s Tongue",
        Description_ = "",
        Class = "CraftItem",
        Category = "Earrings",
        Tier = 3,
        CraftItemId = 746,
        Level = 3,
        Reveal_ = "Knell\'s Clapper",
        ItemImage_ = "",
        Ingredients = {
            ["Knell\'s Clapper"] = 1,
            ["Deepvein Crystal"] = 1,
            Iron = 2,
            Gold = 400
        }
    },
    [768] = {
        ItemId = 768,
        Name = "Bone Ward Craft",
        ItemName = "Bone Ward",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 3,
        CraftItemId = 748,
        Level = 3,
        Reveal_ = "Ossarch\'s Knucklebone",
        ItemImage_ = "",
        Ingredients = {
            ["Ossarch\'s Knucklebone"] = 1,
            ["Marrow Plate"] = 1,
            Mirehide = 2,
            Gold = 400
        }
    },
    [769] = {
        ItemId = 769,
        Name = "Shed Coilscale Craft",
        ItemName = "Shed Coilscale",
        Description_ = "",
        Class = "CraftItem",
        Category = "Back",
        Tier = 3,
        CraftItemId = 749,
        Level = 3,
        Reveal_ = "Undercoil\'s Last Scale",
        ItemImage_ = "",
        Ingredients = {
            ["Undercoil\'s Last Scale"] = 1,
            Coilscale = 2,
            ["Deepvein Crystal"] = 1,
            Gold = 400
        }
    },
    [770] = {
        ItemId = 770,
        Name = "Wayfarer\'s Rapier Craft",
        ItemName = "Wayfarer\'s Rapier",
        Description_ = "A plain rapier with a cup hilt of beaten iron.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 771,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Iron = 4,
            Scrap = 3,
            Hide = 1
        }
    },
    [771] = {
        ItemId = 771,
        Name = "Wayfarer\'s Rapier",
        ItemName = "Wayfarer\'s Rapier",
        Description_ = "A plain rapier with a cup hilt of beaten iron.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Wayfarer\'s Rapier",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" }
    },
    [772] = {
        ItemId = 772,
        Name = "Silkguard Rapier Craft",
        ItemName = "Silkguard Rapier",
        Description_ = "A rapier whose guard is wound in brood silk.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 773,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Brood Silk"] = 2,
            Iron = 3,
            Scrap = 2
        }
    },
    [773] = {
        ItemId = 773,
        Name = "Silkguard Rapier",
        ItemName = "Silkguard Rapier",
        Description_ = "A rapier whose guard is wound in brood silk.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Silkguard Rapier",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" }
    },
    [774] = {
        ItemId = 774,
        Name = "Moonlit Rapier Craft",
        ItemName = "Moonlit Rapier",
        Description_ = "A pale rapier with a grip of the Dire Wolf\'s pelt.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 775,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Alpha Pelt"] = 1,
            Iron = 4,
            Fang = 2
        }
    },
    [775] = {
        ItemId = 775,
        Name = "Moonlit Rapier",
        ItemName = "Moonlit Rapier",
        Description_ = "A pale rapier with a grip of the Dire Wolf\'s pelt.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WpnMoonlitRapier",
        Weapon_ = "Moonlit Rapier",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" }
    },
    [776] = {
        ItemId = 776,
        Name = "Deepvein Rapier Craft",
        ItemName = "Deepvein Rapier",
        Description_ = "A thin rapier with a crystal set in the pommel.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 777,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Iron = 3,
            Mirehide = 2
        }
    },
    [777] = {
        ItemId = 777,
        Name = "Deepvein Rapier",
        ItemName = "Deepvein Rapier",
        Description_ = "A thin rapier with a crystal set in the pommel.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Deepvein Rapier",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" }
    },
    [778] = {
        ItemId = 778,
        Name = "Stillwater Rapier Craft",
        ItemName = "Stillwater Rapier",
        Description_ = "A rapier quenched in the still water of the Hollow.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 779,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Stillwater Veil"] = 2,
            Iron = 3,
            Fang = 1
        }
    },
    [779] = {
        ItemId = 779,
        Name = "Stillwater Rapier",
        ItemName = "Stillwater Rapier",
        Description_ = "A rapier quenched in the still water of the Hollow.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WpnStillwaterRapier",
        Weapon_ = "Stillwater Rapier",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" }
    },
    [780] = {
        ItemId = 780,
        Name = "Mistheart Rapier Craft",
        ItemName = "Mistheart Rapier",
        Description_ = "A heartwood rapier that sheds a thin grey mist.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 781,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            Heartwood = 1,
            ["Deepvein Crystal"] = 1,
            Iron = 3,
            Mirehide = 1
        }
    },
    [781] = {
        ItemId = 781,
        Name = "Mistheart Rapier",
        ItemName = "Mistheart Rapier",
        Description_ = "A heartwood rapier that sheds a thin grey mist.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WpnMistheart",
        Weapon_ = "Mistheart Rapier",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" }
    },
    [782] = {
        ItemId = 782,
        Name = "Dawnheart Longsword Craft",
        ItemName = "Dawnheart Longsword",
        Description_ = "A longsword with a heartwood grip and a dawn-gold edge.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 783,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            Heartwood = 1,
            Iron = 4,
            ["Rootbound Fibre"] = 3,
            Glowsap = 1
        }
    },
    [783] = {
        ItemId = 783,
        Name = "Dawnheart Longsword",
        ItemName = "Dawnheart Longsword",
        Description_ = "A longsword with a heartwood grip and a dawn-gold edge.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WpnDawnheart",
        Weapon_ = "Dawnheart Longsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" }
    },
    [784] = {
        ItemId = 784,
        Name = "Heartwood Lantern Craft",
        ItemName = "Heartwood Lantern",
        Description_ = "A lantern of carved heartwood with a soul-flame inside.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 785,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            Heartwood = 1,
            ["Deepvein Crystal"] = 1,
            Glowsap = 2
        }
    },
    [785] = {
        ItemId = 785,
        Name = "Heartwood Lantern",
        ItemName = "Heartwood Lantern",
        Description_ = "A lantern of carved heartwood with a soul-flame inside.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WpnHeartwoodLantern",
        Weapon_ = "Heartwood Lantern",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" }
    },
    [786] = {
        ItemId = 786,
        Name = "Deepstorm Flintlocks Craft",
        ItemName = "Deepstorm Flintlocks",
        Description_ = "Two flintlocks with heartwood stocks and crystal pans.",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 4,
        CraftItemId = 787,
        Level = 4,
        ItemImage_ = "",
        Ingredients = {
            Heartwood = 1,
            ["Deepvein Crystal"] = 1,
            Iron = 3,
            Spinelight = 1
        }
    },
    [787] = {
        ItemId = 787,
        Name = "Deepstorm Flintlocks",
        ItemName = "Deepstorm Flintlocks",
        Description_ = "Two flintlocks with heartwood stocks and crystal pans.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 4,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WpnDeepstorm",
        Weapon_ = "Deepstorm Flintlocks",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" }
    },
    [788] = {
        ItemId = 788,
        Name = "Fogweave Doublet Craft",
        ItemName = "Fogweave Doublet",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 789,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            Hide = 3,
            ["Brood Silk"] = 1,
            Fang = 2
        }
    },
    [789] = {
        ItemId = 789,
        Name = "Fogweave Doublet",
        ItemName = "Fogweave Doublet",
        Description_ = "A grey doublet that seems to blur at the edges.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearFogweave",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" },
        Stats_ = {
            CritChance = 3,
            DodgeChance = 5,
            InitiativeBonus = 5,
            MaxHealth = 6,
            PhysDamage = 3
        }
    },
    [790] = {
        ItemId = 790,
        Name = "Fogweave Hood Craft",
        ItemName = "Fogweave Hood",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 2,
        CraftItemId = 791,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Hide = 1,
            Fang = 1
        }
    },
    [791] = {
        ItemId = 791,
        Name = "Fogweave Hood",
        ItemName = "Fogweave Hood",
        Description_ = "A grey hood that hides the eyes.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" },
        Stats_ = {
            CritChance = 3,
            CritDamage = 6,
            DodgeChance = 2
        }
    },
    [792] = {
        ItemId = 792,
        Name = "Duelist\'s Coat Craft",
        ItemName = "Duelist\'s Coat",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 2,
        CraftItemId = 793,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            Hide = 4,
            Cloth = 2,
            Iron = 2,
            Fang = 1
        }
    },
    [793] = {
        ItemId = 793,
        Name = "Duelist\'s Coat",
        ItemName = "Duelist\'s Coat",
        Description_ = "A fitted coat with a padded sword arm.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearDuelist",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" },
        Stats_ = {
            CritChance = 4,
            DodgeChance = 2,
            MaxHealth = 8,
            PhysDamage = 5
        }
    },
    [794] = {
        ItemId = 794,
        Name = "Duelist\'s Hat Craft",
        ItemName = "Duelist\'s Hat",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 795,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Hide = 1
        }
    },
    [795] = {
        ItemId = 795,
        Name = "Duelist\'s Hat",
        ItemName = "Duelist\'s Hat",
        Description_ = "A wide hat with a single feather.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" },
        Stats_ = {
            CritChance = 1,
            MaxHealth = 4,
            PhysDamage = 3
        }
    },
    [796] = {
        ItemId = 796,
        Name = "Mirewraith Shroud Craft",
        ItemName = "Mirewraith Shroud",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 797,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Mirehide = 4,
            Cloth = 3,
            Glimmerdust = 2,
            ["Stillwater Veil"] = 1
        }
    },
    [797] = {
        ItemId = 797,
        Name = "Mirewraith Shroud",
        ItemName = "Mirewraith Shroud",
        Description_ = "A shroud of Hollow gauze that drifts like fog.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearMirewraith",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" },
        Stats_ = {
            CritChance = 4,
            DodgeChance = 6,
            InitiativeBonus = 7,
            MaxHealth = 8,
            PhysDamage = 4
        }
    },
    [798] = {
        ItemId = 798,
        Name = "Mirewraith Veil Craft",
        ItemName = "Mirewraith Veil",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 799,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Glimmerdust = 1,
            ["Stillwater Veil"] = 1
        }
    },
    [799] = {
        ItemId = 799,
        Name = "Mirewraith Veil",
        ItemName = "Mirewraith Veil",
        Description_ = "A veil of grey gauze.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" },
        Stats_ = {
            CritChance = 4,
            CritDamage = 8,
            DodgeChance = 2
        }
    },
    [800] = {
        ItemId = 800,
        Name = "Silt-Duelist\'s Jack Craft",
        ItemName = "Silt-Duelist\'s Jack",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 801,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Mirehide = 5,
            ["Rootbound Fibre"] = 2,
            Fang = 3,
            ["Crayback Plate"] = 1
        }
    },
    [801] = {
        ItemId = 801,
        Name = "Silt-Duelist\'s Jack",
        ItemName = "Silt-Duelist\'s Jack",
        Description_ = "A silt-stained jack with crayback plates sewn in.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearSiltDuelist",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" },
        Stats_ = {
            CritChance = 4,
            DodgeChance = 2,
            MaxHealth = 11,
            PhysDamage = 7
        }
    },
    [802] = {
        ItemId = 802,
        Name = "Silt-Duelist\'s Cap Craft",
        ItemName = "Silt-Duelist\'s Cap",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 803,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Mirehide = 2,
            Fang = 1,
            ["Rootbound Fibre"] = 1
        }
    },
    [803] = {
        ItemId = 803,
        Name = "Silt-Duelist\'s Cap",
        ItemName = "Silt-Duelist\'s Cap",
        Description_ = "A close cap of oiled mirehide.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" },
        Stats_ = {
            CritChance = 2,
            MaxHealth = 5,
            PhysDamage = 4
        }
    },
    [804] = {
        ItemId = 804,
        Name = "Sunken Aegis Plate Craft",
        ItemName = "Sunken Aegis Plate",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 805,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Crayback Plate"] = 1,
            Iron = 4,
            ["Rootbound Fibre"] = 5,
            ["Stillwater Veil"] = 1
        }
    },
    [805] = {
        ItemId = 805,
        Name = "Sunken Aegis Plate",
        ItemName = "Sunken Aegis Plate",
        Description_ = "Plate pulled from the Hollow\'s drowned shrines, scoured bright.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearSunkenAegis",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" },
        Stats_ = {
            BlockChance = 4,
            HolyDamage = 3,
            MaxHealth = 18,
            PhysDamage = 2
        }
    },
    [806] = {
        ItemId = 806,
        Name = "Sunken Aegis Helm Craft",
        ItemName = "Sunken Aegis Helm",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 807,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Iron = 3,
            ["Rootbound Fibre"] = 2
        }
    },
    [807] = {
        ItemId = 807,
        Name = "Sunken Aegis Helm",
        ItemName = "Sunken Aegis Helm",
        Description_ = "A barred helm green with old water.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" },
        Stats_ = {
            BlockChance = 1,
            HolyDamage = 3,
            MaxHealth = 6
        }
    },
    [808] = {
        ItemId = 808,
        Name = "Lamplit Tabard Craft",
        ItemName = "Lamplit Tabard",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 809,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Lamp-glass"] = 1,
            Iron = 3,
            Mirehide = 3,
            Glowsap = 2
        }
    },
    [809] = {
        ItemId = 809,
        Name = "Lamplit Tabard",
        ItemName = "Lamplit Tabard",
        Description_ = "A tabard over mail, with a lamp-glass sun on the chest.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearLamplit",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" },
        Stats_ = {
            CritDamage = 4,
            HolyDamage = 7,
            MaxHealth = 12,
            PhysDamage = 4
        }
    },
    [810] = {
        ItemId = 810,
        Name = "Lamplit Coif Craft",
        ItemName = "Lamplit Coif",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 811,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Glowsap = 1,
            Iron = 1
        }
    },
    [811] = {
        ItemId = 811,
        Name = "Lamplit Coif",
        ItemName = "Lamplit Coif",
        Description_ = "A mail coif with a glowing brow-band.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" },
        Stats_ = {
            CritDamage = 2,
            HolyDamage = 4,
            MaxHealth = 4,
            PhysDamage = 2
        }
    },
    [812] = {
        ItemId = 812,
        Name = "Mourner\'s Cerements Craft",
        ItemName = "Mourner\'s Cerements",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 813,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            ["Stillwater Veil"] = 3,
            Glimmerdust = 2,
            ["Deepvein Crystal"] = 1
        }
    },
    [813] = {
        ItemId = 813,
        Name = "Mourner\'s Cerements",
        ItemName = "Mourner\'s Cerements",
        Description_ = "Grave wrappings stitched with the names of the dead.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearMourner",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" },
        Stats_ = {
            MagicDamage = 10,
            MaxHealth = 8,
            MaxMana = 12
        }
    },
    [814] = {
        ItemId = 814,
        Name = "Mourner\'s Hood Craft",
        ItemName = "Mourner\'s Hood",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 815,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            ["Stillwater Veil"] = 2
        }
    },
    [815] = {
        ItemId = 815,
        Name = "Mourner\'s Hood",
        ItemName = "Mourner\'s Hood",
        Description_ = "A deep black hood.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" },
        Stats_ = {
            MagicDamage = 5,
            MaxHealth = 3,
            MaxMana = 6
        }
    },
    [816] = {
        ItemId = 816,
        Name = "Deepbound Wraps Craft",
        ItemName = "Deepbound Wraps",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 817,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            ["Rootbound Fibre"] = 3,
            Glowsap = 2,
            ["Veinheart Bulb"] = 1
        }
    },
    [817] = {
        ItemId = 817,
        Name = "Deepbound Wraps",
        ItemName = "Deepbound Wraps",
        Description_ = "Wraps bound with root fibre, heavy as a burial.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearDeepbound",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" },
        Stats_ = {
            BlockChance = 2,
            MagicDamage = 6,
            MaxHealth = 16,
            MaxMana = 5
        }
    },
    [818] = {
        ItemId = 818,
        Name = "Deepbound Cowl Craft",
        ItemName = "Deepbound Cowl",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 819,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            ["Rootbound Fibre"] = 2
        }
    },
    [819] = {
        ItemId = 819,
        Name = "Deepbound Cowl",
        ItemName = "Deepbound Cowl",
        Description_ = "A cowl laced shut with root fibre.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Soulwarden" },
        Stats_ = {
            BlockChance = 1,
            MagicDamage = 3,
            MaxHealth = 7
        }
    },
    [820] = {
        ItemId = 820,
        Name = "Hexbrand Hood Craft",
        ItemName = "Hexbrand Hood",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 821,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Fang = 2
        }
    },
    [821] = {
        ItemId = 821,
        Name = "Hexbrand Hood",
        ItemName = "Hexbrand Hood",
        Description_ = "A singed hood marked with a witch\'s brand.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Devourer" },
        Stats_ = {
            CritChance = 2,
            CritDamage = 5,
            MaxHealth = 3
        }
    },
    [822] = {
        ItemId = 822,
        Name = "Pyrebound Cowl Craft",
        ItemName = "Pyrebound Cowl",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 1,
        CraftItemId = 823,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 2,
            Hide = 2,
            ["Wicker Twine"] = 1
        }
    },
    [823] = {
        ItemId = 823,
        Name = "Pyrebound Cowl",
        ItemName = "Pyrebound Cowl",
        Description_ = "A cowl bound with charred wicker.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 1,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Devourer" },
        Stats_ = {
            BlockChance = 1,
            MaxHealth = 4,
            PhysDamage = 2
        }
    },
    [824] = {
        ItemId = 824,
        Name = "Embersoaked Harness Craft",
        ItemName = "Embersoaked Harness",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 825,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Crayback Plate"] = 1,
            Iron = 3,
            Mirehide = 4,
            Glowsap = 2
        }
    },
    [825] = {
        ItemId = 825,
        Name = "Embersoaked Harness",
        ItemName = "Embersoaked Harness",
        Description_ = "A harness that smells of smoke and swamp.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearEmbersoaked",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Devourer" },
        Stats_ = {
            CritDamage = 10,
            MaxHealth = 12,
            PhysDamage = 8
        }
    },
    [826] = {
        ItemId = 826,
        Name = "Embersoaked Hood Craft",
        ItemName = "Embersoaked Hood",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 827,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Mirehide = 2,
            Glowsap = 1
        }
    },
    [827] = {
        ItemId = 827,
        Name = "Embersoaked Hood",
        ItemName = "Embersoaked Hood",
        Description_ = "A hood with ember-burnt edges.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Devourer" },
        Stats_ = {
            BlockChance = 1,
            MaxHealth = 6,
            PhysDamage = 4
        }
    },
    [828] = {
        ItemId = 828,
        Name = "Ashveil Wraps Craft",
        ItemName = "Ashveil Wraps",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 829,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            Mirehide = 5,
            ["Rootbound Fibre"] = 2,
            ["Lamp-glass"] = 1
        }
    },
    [829] = {
        ItemId = 829,
        Name = "Ashveil Wraps",
        ItemName = "Ashveil Wraps",
        Description_ = "Ash-grey wraps over a lamp-glass charm.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearAshveil",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Devourer" },
        Stats_ = {
            BlockChance = 3,
            MaxHealth = 17,
            PhysDamage = 5
        }
    },
    [830] = {
        ItemId = 830,
        Name = "Ashveil Headwrap Craft",
        ItemName = "Ashveil Headwrap",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 831,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 1,
            Mirehide = 3
        }
    },
    [831] = {
        ItemId = 831,
        Name = "Ashveil Headwrap",
        ItemName = "Ashveil Headwrap",
        Description_ = "An ash-grey headwrap.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Devourer" },
        Stats_ = {
            CritChance = 3,
            CritDamage = 6,
            MaxHealth = 5
        }
    },
    [832] = {
        ItemId = 832,
        Name = "Thunderwick Coat Craft",
        ItemName = "Thunderwick Coat",
        Description_ = "",
        Class = "CraftItem",
        Category = "Chest",
        Tier = 3,
        CraftItemId = 833,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Cloth = 3,
            Mirehide = 3,
            Spinelight = 1,
            Glimmerdust = 2
        }
    },
    [833] = {
        ItemId = 833,
        Name = "Thunderwick Coat",
        ItemName = "Thunderwick Coat",
        Description_ = "A long coat threaded with copper wick.",
        Class = "Equipment",
        Category = "Chest",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearThunderwick",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" },
        Stats_ = {
            CritChance = 2,
            MagicDamage = 8,
            MaxHealth = 12,
            MaxMana = 6
        }
    },
    [834] = {
        ItemId = 834,
        Name = "Thunderwick Hat Craft",
        ItemName = "Thunderwick Hat",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 835,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Mirehide = 2,
            Glimmerdust = 1
        }
    },
    [835] = {
        ItemId = 835,
        Name = "Thunderwick Hat",
        ItemName = "Thunderwick Hat",
        Description_ = "A flat hat with a copper band.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" },
        Stats_ = {
            MagicDamage = 5,
            MaxHealth = 4,
            MaxMana = 5
        }
    },
    [836] = {
        ItemId = 836,
        Name = "Courier\'s Stetson Craft",
        ItemName = "Courier\'s Stetson",
        Description_ = "",
        Class = "CraftItem",
        Category = "Helmets",
        Tier = 3,
        CraftItemId = 837,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            Mirehide = 2,
            ["Lure Bulb"] = 2
        }
    },
    [837] = {
        ItemId = 837,
        Name = "Courier\'s Stetson",
        ItemName = "Courier\'s Stetson",
        Description_ = "A dusty stetson with a courier\'s badge.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Stormslinger" },
        Stats_ = {
            CritChance = 4,
            InitiativeBonus = 6,
            MaxHealth = 4
        }
    },
    [838] = {
        ItemId = 838,
        Name = "Chasm Hook",
        ItemName = "Chasm Hook",
        Description_ = "A bone sickle hook broken off the Chasmjaw\'s forelimb.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = "rbxassetid://93209019612206"
    },
    [839] = {
        ItemId = 839,
        Name = "Chasmjaw\'s Bit Ring",
        ItemName = "Chasmjaw\'s Bit Ring",
        Description_ = "One of the iron rings from the bit through the Chasmjaw\'s mouth, worn as a ring.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearChasmBit",
        Signature_ = true,
        ItemImage_ = "rbxassetid://132939895515024",
        UniqueId = "",
        Stats_ = {
            CritChance = 1,
            CritDamage = 6
        }
    },
    [840] = {
        ItemId = 840,
        Name = "Starved Antler Shard",
        ItemName = "Starved Antler Shard",
        Description_ = "A bone shard snapped off the Starved\'s antler crown. It is always cold.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = "rbxassetid://105708561054489"
    },
    [841] = {
        ItemId = 841,
        Name = "Old Master\'s Sword-Knot",
        ItemName = "Old Master\'s Sword-Knot",
        Description_ = "The lavender sword-knot off the old master\'s hilt, still damp with mist.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigOldMaster",
        Signature_ = true,
        ItemImage_ = "rbxassetid://77156698398011",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 2,
            MaxHealth = 4
        }
    },
    [842] = {
        ItemId = 842,
        Name = "Old Master\'s Sword-Knot Craft",
        ItemName = "Old Master\'s Sword-Knot",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 3,
        CraftItemId = 841,
        Level = 2,
        Reveal_ = "Starved Antler Shard",
        ItemImage_ = "",
        Ingredients = {
            ["Starved Antler Shard"] = 1,
            ["Fey Cloth"] = 2,
            Cloth = 2,
            Gold = 250
        }
    },
    [843] = {
        ItemId = 843,
        Name = "Fangstring Shortbow Craft",
        ItemName = "Fangstring Shortbow",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 2,
        CraftItemId = 844,
        Level = 1,
        ItemImage_ = "",
        Ingredients = {
            Fang = 3,
            Hide = 2,
            Iron = 1
        }
    },
    [844] = {
        ItemId = 844,
        Name = "Fangstring Shortbow",
        ItemName = "Fangstring Shortbow",
        Description_ = "A short hunting bow with a wolf fang lashed to each tip.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 2,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Fangstring Shortbow",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" }
    },
    [845] = {
        ItemId = 845,
        Name = "Deepvein Longsword Craft",
        ItemName = "Deepvein Longsword",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 846,
        Level = 3,
        ItemImage_ = "",
        Ingredients = {
            ["Deepvein Crystal"] = 1,
            Iron = 5,
            ["Rootbound Fibre"] = 2
        }
    },
    [846] = {
        ItemId = 846,
        Name = "Deepvein Longsword",
        ItemName = "Deepvein Longsword",
        Description_ = "A holy longsword with a Deepvein Crystal set in the guard.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Deepvein Longsword",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" }
    },
    [847] = {
        ItemId = 847,
        Name = "Highwayman\'s Cape",
        ItemName = "Highwayman\'s Cape",
        Description_ = "Vane the Red\'s own cape, oxblood wool gone ragged at the hem.",
        Class = "Equipment",
        Category = "Back",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigHighwaymanCape",
        Signature_ = true,
        Model_ = "HighwaymansCape",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            DodgeChance = 2,
            MaxHealth = 4
        }
    },
    [848] = {
        ItemId = 848,
        Name = "Highwayman\'s Hat",
        ItemName = "Highwayman\'s Hat",
        Description_ = "Vane\'s wide-brimmed hat, the brass band scratched, the feather still bright.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigHighwaymanHat",
        Signature_ = true,
        Model_ = "HighwaymansHat",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 3,
            DodgeChance = 2
        }
    },
    [849] = {
        ItemId = 849,
        Name = "Highwayman\'s Scimitar",
        ItemName = "Highwayman\'s Scimitar",
        Description_ = "One of Vane\'s two scimitars, a red rag knotted at the hilt.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Highwayman\'s Scimitar",
        Passive_ = "WpnHighwaymanScimitar",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Mistwalker" }
    },
    [870] = {
        ItemId = 870,
        Name = "Warboss\'s Banner",
        ItemName = "Warboss\'s Banner",
        Description_ = "Warboss Gutsnort\'s war banner: red cloth with a boar skull, on an iron pole with tusk ends.",
        Class = "Equipment",
        Category = "Back",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigWarbossBanner",
        Signature_ = true,
        Model_ = "WarbossBanner",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 4,
            BlockChance = 2
        }
    },
    [871] = {
        ItemId = 871,
        Name = "Warboss\'s Helm",
        ItemName = "Warboss\'s Helm",
        Description_ = "Gutsnort\'s horned iron helm, riveted at the brow, with two bone horns.",
        Class = "Equipment",
        Category = "Helmets",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigWarbossHelm",
        Signature_ = true,
        Model_ = "WarbossHelm",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 4,
            BlockChance = 2
        }
    },
    [872] = {
        ItemId = 872,
        Name = "Warboss\'s Knuckles",
        ItemName = "Warboss\'s Knuckles",
        Description_ = "Gutsnort\'s knuckles, cut from the same wood as his club: iron-banded, spiked and set with boar tusks.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Warboss\'s Knuckles",
        Passive_ = "WpnWarbossKnuckles",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [873] = {
        ItemId = 873,
        Name = "Warboss\'s Burning Knuckles",
        ItemName = "Warboss\'s Burning Knuckles",
        Description_ = "Gutsnort\'s knuckles, soaked in pitch and burning.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Warboss\'s Burning Knuckles",
        Passive_ = "WpnWarbossKnucklesBurning",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Brawler" }
    },
    [874] = {
        ItemId = 874,
        Name = "Warboss\'s Tusk",
        ItemName = "Warboss\'s Tusk",
        Description_ = "A yellowed tusk off Warboss Gutsnort\'s war hog. Goblin smiths would kill for it.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99,
        ItemImage_ = ""
    },
    [875] = {
        ItemId = 875,
        Name = "Warboss\'s Standard-Pole Craft",
        ItemName = "Warboss\'s Standard-Pole",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 876,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Warboss\'s Tusk"] = 1,
            Iron = 3,
            Cloth = 2,
            Hide = 1
        }
    },
    [876] = {
        ItemId = 876,
        Name = "Warboss\'s Standard-Pole",
        ItemName = "Warboss\'s Standard-Pole",
        Description_ = "The spearhead off his war banner, hafted short enough to swing. The red tassel still hangs from it.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Warboss\'s Standard-Pole",
        Passive_ = "WpnStandardPole",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Paladin" }
    },
    [877] = {
        ItemId = 877,
        Name = "Gob-Staff Craft",
        ItemName = "Gob-Staff",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 878,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Warboss\'s Tusk"] = 1,
            Cloth = 2,
            Scrap = 3,
            Iron = 1
        }
    },
    [878] = {
        ItemId = 878,
        Name = "Gob-Staff",
        ItemName = "Gob-Staff",
        Description_ = "A real wizard\'s staff the Warboss used as a walking stick. Someone daubed war paint on the orb.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Gob-Staff",
        Passive_ = "WpnGobStaff",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Wizard" }
    },
    [879] = {
        ItemId = 879,
        Name = "Hog-Caller Craft",
        ItemName = "Hog-Caller",
        Description_ = "",
        Class = "CraftItem",
        Category = "Weapons",
        Tier = 3,
        CraftItemId = 880,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Warboss\'s Tusk"] = 1,
            Hide = 2,
            Scrap = 2,
            Cloth = 1
        }
    },
    [880] = {
        ItemId = 880,
        Name = "Hog-Caller",
        ItemName = "Hog-Caller",
        Description_ = "A recurve bow tipped with tusk, a battered war horn hanging off the grip.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Hog-Caller",
        Passive_ = "WpnHogCaller",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Ranger" }
    },
    [881] = {
        ItemId = 881,
        Name = "War Horn Craft",
        ItemName = "War Horn",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 3,
        CraftItemId = 882,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Warboss\'s Tusk"] = 1,
            Hide = 1,
            Iron = 2
        }
    },
    [882] = {
        ItemId = 882,
        Name = "War Horn",
        ItemName = "War Horn",
        Description_ = "The Warboss\'s war horn on a belt strap. One blast and every goblin in earshot charges.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearWarHorn",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Initiative = 3,
            MaxHealth = 2
        }
    },
    [883] = {
        ItemId = 883,
        Name = "Hog-Rider\'s Stirrups Craft",
        ItemName = "Hog-Rider\'s Stirrups",
        Description_ = "",
        Class = "CraftItem",
        Category = "Boots",
        Tier = 3,
        CraftItemId = 884,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Warboss\'s Tusk"] = 1,
            Iron = 3,
            Hide = 2
        }
    },
    [884] = {
        ItemId = 884,
        Name = "Hog-Rider\'s Stirrups",
        ItemName = "Hog-Rider\'s Stirrups",
        Description_ = "Iron stirrup boots with rowel spurs, made for staying in the saddle.",
        Class = "Equipment",
        Category = "Boots",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearStirrups",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            Initiative = 2,
            BlockChance = 1
        }
    },
    [885] = {
        ItemId = 885,
        Name = "Rein Ring Craft",
        ItemName = "Rein Ring",
        Description_ = "",
        Class = "CraftItem",
        Category = "Rings",
        Tier = 3,
        CraftItemId = 886,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Warboss\'s Tusk"] = 1,
            Iron = 2,
            Scrap = 2
        }
    },
    [886] = {
        ItemId = 886,
        Name = "Rein Ring",
        ItemName = "Rein Ring",
        Description_ = "An iron rein ring off the war hog\'s bridle, worn as a band.",
        Class = "Equipment",
        Category = "Rings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "GearReinRing",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            CritChance = 2
        }
    },
    [887] = {
        ItemId = 887,
        Name = "Warboss\'s Rations Craft",
        ItemName = "Warboss\'s Rations",
        Description_ = "",
        Class = "CraftItem",
        Category = "Waist",
        Tier = 3,
        CraftItemId = 888,
        Level = 2,
        ItemImage_ = "",
        Ingredients = {
            ["Warboss\'s Tusk"] = 1,
            Cloth = 1,
            Hide = 1,
            Scrap = 1
        }
    },
    [888] = {
        ItemId = 888,
        Name = "Warboss\'s Rations",
        ItemName = "Warboss\'s Rations",
        Description_ = "A grubby sack of goblin snacks. Best not to ask what\'s in them.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "WarbossRations",
        CombatAction_ = "WarbossRations",
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 3
        }
    },
    [889] = {
        ItemId = 889,
        Name = "Sable\'s Gilded Twig",
        ItemName = "Sable\'s Gilded Twig",
        Description_ = "A gold-wrapped twig from Sable\'s counterfeit crown.",
        Class = "",
        Category = "Materials",
        Tier = 3,
        IsEquipment = false,
        Equipped = false,
        Quantity = 1,
        QuantityLimit = 99999,
        ItemImage_ = ""
    },
    [890] = {
        ItemId = 890,
        Name = "Sable\'s Hoard Chain",
        ItemName = "Sable\'s Hoard Chain",
        Description_ = "One of Sable\'s gold chains, strung with stolen coins.",
        Class = "Equipment",
        Category = "Neck",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SigHoardChain",
        Signature_ = true,
        ItemImage_ = "",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 5
        }
    },
    [891] = {
        ItemId = 891,
        Name = "Sable\'s Hoard Chain Craft",
        ItemName = "Sable\'s Hoard Chain",
        Description_ = "",
        Class = "CraftItem",
        Category = "Neck",
        Tier = 3,
        CraftItemId = 890,
        Level = 2,
        Reveal_ = "Sable\'s Gilded Twig",
        ItemImage_ = "",
        Ingredients = {
            ["Sable\'s Gilded Twig"] = 1,
            ["Raven Feather"] = 3,
            ["Fey Cloth"] = 2,
            Gold = 250
        }
    },
    [892] = {
        ItemId = 892,
        Name = "Crownthief\'s Talon",
        ItemName = "Crownthief\'s Talon",
        Description_ = "A dagger made from one of Sable\'s talons, the grip wound with gold wire.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Crownthief\'s Talon",
        Passive_ = "WpnCrownthiefTalon",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Rogue" }
    },
    [893] = {
        ItemId = 893,
        Name = "Sorrel\'s Psalter",
        ItemName = "Sorrel\'s Psalter",
        Description_ = "Sorrel\'s book of Elowen\'s teachings, its pages edged with blight.",
        Class = "Equipment",
        Category = "Weapons",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Weapon_ = "Sorrel\'s Psalter",
        Passive_ = "WpnSorrelPsalter",
        ItemImage_ = "",
        UniqueId = "",
        Classes_ = { "Priest" }
    },
    [894] = {
        ItemId = 894,
        Name = "Silt Lung",
        ItemName = "Silt Lung",
        Description_ = "A smooth grey stone from a silt diver\'s hood, wired to hang from the ear.",
        Class = "Equipment",
        Category = "Earrings",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "SiltLung",
        ItemImage_ = "rbxassetid://74720122035307",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 3
        }
    },
    [895] = {
        ItemId = 895,
        Name = "Undying Lamp",
        ItemName = "Undying Lamp",
        Description_ = "A delver\'s belt lamp. The flame inside hasn\'t gone out since the first delvers came down.",
        Class = "Equipment",
        Category = "Waist",
        Tier = 3,
        IsEquipment = true,
        Equipped = false,
        Passive_ = "UndyingLamp",
        ItemImage_ = "rbxassetid://127458953357071",
        UniqueId = "",
        Stats_ = {
            MaxHealth = 3
        }
    },
    NameToId = {}
};

for i, v in pairs(v1) do
    if type(i) == "number" and not v1.NameToId[v.Name] then
        v1.NameToId[v.Name] = i;
    end;
end;

return v1;
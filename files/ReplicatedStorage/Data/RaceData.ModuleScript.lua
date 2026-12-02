-- Decompiled with Potassium's decompiler.

local function rgb(p1, p2, p3) -- Line: 1
    return Color3.fromRGB(p1, p2, p3);
end;

local v4 = {
    Color3.fromRGB(29, 26, 31),
    Color3.fromRGB(59, 42, 32),
    Color3.fromRGB(106, 74, 50),
    Color3.fromRGB(138, 79, 46),
    Color3.fromRGB(160, 69, 42),
    Color3.fromRGB(216, 184, 120),
    Color3.fromRGB(184, 176, 160),
    rgb(232, 228, 220)
};
local u5 = {
    Rarities = {
        Common = {
            Order = 1,
            Odds = 51.5,
            Colour = Color3.fromRGB(207, 198, 178)
        },
        Uncommon = {
            Order = 2,
            Odds = 27,
            Colour = Color3.fromRGB(126, 217, 87)
        },
        Rare = {
            Order = 3,
            Odds = 14,
            Colour = Color3.fromRGB(95, 164, 255)
        },
        Epic = {
            Order = 4,
            Odds = 5,
            Colour = Color3.fromRGB(186, 104, 255)
        },
        Legendary = {
            Order = 5,
            Odds = 2,
            Colour = Color3.fromRGB(255, 193, 77)
        },
        Mythic = {
            Order = 6,
            Odds = 0.5,
            Colour = Color3.fromRGB(255, 77, 46)
        },
        Exotic = {
            Order = 7,
            Odds = 0,
            Unrollable = true,
            Colour = Color3.fromRGB(126, 236, 255)
        }
    },
    RarityOrder = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" },
    FreeRolls = 5,
    Sigils = {
        Corvin = 109173641159853,
        Wyrmkin = 81614746728386,
        Duskborn = 100749702363753,
        Fallen = 100271259166856,
        Felari = 84217591452103,
        Hellsworn = 121383015635180,
        Kitsune = 105586233097983,
        Feyborn = 139615215966143,
        Gloamkin = 108269333614671,
        Hollowborn = 139823384236752,
        Human = 132980873705475,
        Revenant = 84658143476341,
        Runeborn = 70962068402211,
        Stoneborn = 108453221176159,
        Sylvan = 75061798531724,
        Vargr = 74767321636859,
        Vespertil = 110625813691890,
        Lichborn = 97679046728916,
        Starforged = 98875714516464
    },
    ClassIcons = {
        Ranger = 88521045679888,
        Priest = 124604523083946
    },
    RarePity = 25,
    EpicPity = 60,
    LegendaryPity = 150,
    MythicPity = 350,
    VariantPity = 15,
    Renamed = {
        Drakeblood = "Wyrmkin"
    },
    Default = "Human",
    Dev = {
        GroupId = 16762062,
        MinRank = 200,
        UserIds = {}
    },
    Clothing = {
        Shirt = 102132571018882,
        Pants = 82860932499431,
        Tunic = Color3.fromRGB(59, 63, 76),
        Trousers = Color3.fromRGB(43, 40, 48),
        Boots = Color3.fromRGB(58, 42, 32)
    },
    ClassClothing = {
        Warrior = {
            Shirt = 97048872456495,
            Pants = 112130952134554
        },
        Rogue = {
            Shirt = 118572055379437,
            Pants = 88707963938072
        },
        Wizard = {
            Shirt = 135501586603505,
            Pants = 103792761589798
        },
        Brawler = {
            Shirt = 134176717455720,
            Pants = 81619742141694
        },
        Ranger = {
            Shirt = 118490960044604,
            Pants = 139941573125189
        },
        Priest = {
            Shirt = 77109709153921,
            Pants = 128279942910651
        },
        Berserker = {
            Shirt = 125011468048550,
            Pants = 113745078435911
        },
        Paladin = {
            Shirt = 99379584926287,
            Pants = 123198864450706
        },
        Devourer = {
            Shirt = 134233313724225,
            Pants = 94258372592839
        },
        Soulwarden = {
            Shirt = 136601907183425,
            Pants = 77237742966580
        },
        Stormslinger = {
            Shirt = 110978668544261,
            Pants = 90031894595957
        },
        Mistwalker = {
            Shirt = 139894829242397,
            Pants = 77112810146552
        }
    },
    Races = {
        Human = {
            Order = 1,
            Rarity = "Common",
            Epithet = "The blank canvas.",
            Trait = {
                Name = "Jack of All Trades",
                Description = "The first time you use each move in a fight, its damage, healing and wards are 10% stronger."
            },
            Boon = {
                Name = "Dig Deep",
                Description = "The first time each fight you drop below 40% health, you shake off your longest harmful status and heal 8% of your max health."
            },
            Passives = { "JackOfAllTrades", "DigDeep" },
            Leans = {},
            Skin = {
                Color3.fromRGB(246, 217, 196),
                Color3.fromRGB(236, 193, 159),
                Color3.fromRGB(227, 181, 145),
                Color3.fromRGB(201, 142, 102),
                Color3.fromRGB(168, 105, 63),
                Color3.fromRGB(125, 74, 43),
                rgb(85, 50, 30)
            },
            Hair = v4,
            Eyes = {
                Color3.fromRGB(107, 74, 46),
                Color3.fromRGB(138, 106, 58),
                Color3.fromRGB(95, 138, 74),
                Color3.fromRGB(79, 127, 184),
                Color3.fromRGB(138, 149, 160),
                rgb(58, 42, 34)
            },
            Accessories = {},
            Markings = { "None", "Freckles", "Cheek Scar" }
        },
        Stoneborn = {
            Order = 2,
            Rarity = "Common",
            Epithet = "Quarry folk.",
            Trait = {
                Name = "Hardening",
                Description = "Each hit you take adds 1 Stone, up to 5. Each Stone cuts hit damage by 2%. Stone resets each fight."
            },
            Boon = {
                Name = "Unmoved",
                Description = "The first time each fight you\'d be Dazed, Shocked, Frozen, Rooted, Trapped or Mossbound, you resist it."
            },
            Passives = { "Hardening", "Unmoved" },
            Leans = { "Warrior", "Brawler" },
            Skin = {
                Color3.fromRGB(201, 141, 106),
                Color3.fromRGB(185, 132, 102),
                Color3.fromRGB(163, 115, 90),
                Color3.fromRGB(143, 134, 128),
                rgb(122, 119, 116)
            },
            Hair = v4,
            Eyes = { Color3.fromRGB(217, 154, 58), Color3.fromRGB(184, 105, 58), rgb(224, 176, 80) },
            Accessories = {},
            Markings = { "None", "Soot", "Rune Scars" },
            Scale = {
                Height = 0.9,
                Width = 1.1,
                Depth = 1.05
            }
        },
        Sylvan = {
            Order = 3,
            Rarity = "Common",
            Epithet = "Forest folk.",
            AccessoryLabel = "Ears",
            AccessoryUsesSkin = true,
            Trait = {
                Name = "Leaf on the Wind",
                Description = "Once per fight, the first enemy hit that would deal 20% or more of your max health is dodged."
            },
            Boon = {
                Name = "Briarstep",
                Description = "When you dodge an enemy\'s hit, it\'s Brambled for 2 turns (15% less dodge and block)."
            },
            Passives = { "LeafOnTheWind", "Briarstep" },
            Leans = { "Ranger", "Rogue" },
            Skin = {
                Color3.fromRGB(246, 224, 204),
                Color3.fromRGB(239, 214, 189),
                Color3.fromRGB(226, 198, 162),
                Color3.fromRGB(205, 180, 140),
                rgb(176, 154, 112)
            },
            Hair = v4,
            Eyes = { Color3.fromRGB(108, 192, 112), Color3.fromRGB(155, 208, 96), rgb(216, 181, 74) },
            Accessories = { "Long Ears", "Swept Ears", "Short Ears" },
            Markings = { "None", "Leaf Veins" },
            Scale = {
                Height = 1.05,
                Width = 0.94,
                Depth = 0.96
            }
        },
        Vargr = {
            Order = 4,
            Rarity = "Uncommon",
            Epithet = "Wolfkin.",
            Pupil = "Slit",
            AccessoryLabel = "Ears",
            AccessoryUsesHair = true,
            Trait = {
                Name = "Scent of Prey",
                Description = "Your hits deal 12% more damage to enemies below half health."
            },
            Boon = {
                Name = "Pack Howl",
                Description = "Once per fight, when you drop below half health, you and every ally gain Rallied for 2 turns."
            },
            Passives = { "ScentOfPrey", "PackHowl" },
            Leans = { "Brawler", "Rogue" },
            Skin = {
                Color3.fromRGB(236, 200, 168),
                Color3.fromRGB(217, 169, 136),
                Color3.fromRGB(191, 138, 102),
                Color3.fromRGB(156, 108, 74),
                rgb(122, 82, 54)
            },
            Hair = {
                Color3.fromRGB(138, 138, 142),
                Color3.fromRGB(90, 90, 96),
                Color3.fromRGB(29, 26, 31),
                Color3.fromRGB(154, 90, 50),
                rgb(200, 192, 176)
            },
            Eyes = { Color3.fromRGB(232, 193, 58), Color3.fromRGB(240, 168, 48), rgb(216, 208, 112) },
            Accessories = { "Upright Ears", "Tufted Ears", "Torn Ear" },
            Extras = { "WolfTail" },
            Markings = { "None", "Muzzle Stripe" }
        },
        Gloamkin = {
            Order = 5,
            Rarity = "Uncommon",
            Epithet = "From the woods where light doesn\'t reach.",
            Pupil = "None",
            MarkingLabel = "Ink Markings",
            Effect = "Smoke",
            Trait = {
                Name = "Deep Ambush",
                Description = "Your first attack each fight deals 20% more damage."
            },
            Boon = {
                Name = "Shadowmeld",
                Description = "If you haven\'t been hit since your last turn, your next attack deals 8% more damage."
            },
            Passives = { "DeepAmbush", "Shadowmeld" },
            Leans = { "Rogue", "Ranger" },
            Skin = {
                Color3.fromRGB(163, 163, 171),
                Color3.fromRGB(141, 142, 152),
                Color3.fromRGB(125, 127, 138),
                Color3.fromRGB(102, 106, 120),
                rgb(82, 86, 102)
            },
            Hair = {
                Color3.fromRGB(29, 26, 31),
                Color3.fromRGB(52, 46, 64),
                Color3.fromRGB(88, 84, 104),
                rgb(200, 196, 214)
            },
            Eyes = { Color3.fromRGB(201, 182, 240), Color3.fromRGB(184, 160, 232), rgb(220, 208, 248) },
            Accessories = {},
            Markings = { "Ink Tears", "Ink Mask", "Ink Lines" }
        },
        Feyborn = {
            Order = 6,
            Rarity = "Uncommon",
            Epithet = "Changelings from the fey woods.",
            Pupil = "Fey",
            AccessoryLabel = "Ears",
            AccessoryUsesSkin = true,
            Effect = "Sparkles",
            Trait = {
                Name = "Withering Touch",
                Description = "Your hits on an enemy carrying a harmful status you put on it deal 6% more damage."
            },
            Boon = {
                Name = "Lingering Hex",
                Description = "The first harmful status you apply each encounter lasts 1 extra turn."
            },
            Leans = { "Rogue", "Wizard" },
            Skin = {
                Color3.fromRGB(200, 176, 222),
                Color3.fromRGB(178, 150, 204),
                Color3.fromRGB(152, 172, 130),
                Color3.fromRGB(178, 196, 154),
                Color3.fromRGB(152, 198, 192),
                rgb(114, 162, 160)
            },
            Hair = {
                Color3.fromRGB(234, 218, 244),
                Color3.fromRGB(124, 88, 154),
                Color3.fromRGB(98, 128, 84),
                Color3.fromRGB(198, 234, 228),
                Color3.fromRGB(240, 200, 124),
                rgb(58, 46, 70)
            },
            Eyes = {
                Color3.fromRGB(255, 255, 255),
                Color3.fromRGB(236, 214, 255),
                Color3.fromRGB(214, 255, 240),
                rgb(255, 222, 238)
            },
            Accessories = { "Curled Ears" },
            AlwaysMarkings = { "Glowcaps" },
            Markings = {},
            Passives = { "WitheringTouch", "LingeringHex" }
        },
        Duskborn = {
            Order = 7,
            Rarity = "Rare",
            Epithet = "Moon-touched.",
            MarkingLabel = "Forehead Mark",
            Effect = "Motes",
            Trait = {
                Name = "Moonbank",
                Description = "Healing past your max health, and half the damage your wards absorb, is stored as Moonlight, up to 20% of your max health. It fades when the fight ends."
            },
            Boon = {
                Name = "Crescent",
                Description = "With Moonlight of at least 5% of your max health, your next attack spends it all as bonus magic damage."
            },
            Stats = {
                Healing = 15
            },
            Passives = { "Moonbank", "Crescent" },
            Leans = { "Wizard", "Priest" },
            Skin = {
                Color3.fromRGB(213, 221, 233),
                Color3.fromRGB(196, 207, 223),
                Color3.fromRGB(185, 196, 214),
                Color3.fromRGB(162, 175, 198),
                rgb(140, 154, 180)
            },
            Hair = {
                Color3.fromRGB(223, 230, 242),
                Color3.fromRGB(199, 208, 226),
                Color3.fromRGB(242, 242, 246),
                rgb(169, 184, 216)
            },
            Eyes = { Color3.fromRGB(169, 212, 255), Color3.fromRGB(196, 226, 255), rgb(143, 192, 255) },
            Accessories = {},
            Markings = { "Crescent", "Full Moon", "Twin Stars" },
            AlwaysMarkings = { "Star Freckles" }
        },
        Hollowborn = {
            Order = 8,
            Rarity = "Rare",
            Epithet = "Half-claimed by the grove.",
            AccessoryLabel = "Antlers",
            MarkingLabel = "Bark",
            Effect = "Spores",
            Trait = {
                Name = "Rotfed Roots",
                Description = "Immune to Rot, and Poison deals 50% less damage to you. At the start of your turn, heal 1% of your max health for each enemy carrying Rot, up to 3%."
            },
            Boon = {
                Name = "Spore Bloom",
                Description = "Enemies that hit you have a 20% chance to gain 1 stack of Rot."
            },
            Passives = { "RotfedRoots", "SporeBloom" },
            Leans = { "Warrior", "Priest" },
            Skin = {
                Color3.fromRGB(152, 163, 135),
                Color3.fromRGB(127, 134, 112),
                Color3.fromRGB(113, 116, 88),
                Color3.fromRGB(110, 96, 74),
                rgb(90, 75, 58)
            },
            Hair = {
                Color3.fromRGB(79, 95, 56),
                Color3.fromRGB(106, 122, 68),
                Color3.fromRGB(62, 74, 48),
                rgb(122, 106, 72)
            },
            Eyes = { Color3.fromRGB(181, 194, 74), Color3.fromRGB(157, 176, 64), rgb(200, 208, 96) },
            Accessories = { "Branch Antlers", "Twig Crown", "Stag Nubs" },
            Markings = { "Bark Cracks", "Moss Patches" }
        },
        Wyrmkin = {
            Order = 14.5,
            Rarity = "Legendary",
            Size = 1.08,
            Signature = true,
            Epithet = "Dragon-blooded. The scales decide what kind.",
            Pupil = "Slit",
            EyeGlow = true,
            AccessoryLabel = "Horns",
            ExtraLabel = "Tail",
            MarkingTint = true,
            VariantLabel = "Scales",
            VariantNoun = "Scale",
            VariantIcon = 130667242248437,
            Trait = {
                Name = "Wyrmblood",
                Description = "Your scale\'s element ends 1 turn sooner on you, and you deal up to 20% more damage to foes suffering it: the more stacks or turns of it they have, the bigger the bonus. Shadowscale at night and Dawnscale by day deal 15% more damage and take 15% less. Foes suffering your element deal 5% less damage to you."
            },
            Boon = {
                Name = "Dragon\'s Breath",
                Description = "Breathe your element on a foe for 9 damage. No mana, every 3 turns. When a foe suffering your element dies, the breath is ready again. Your attacks have a 20% chance to apply your element (not Shadowscale or Dawnscale)."
            },
            Passives = { "Wyrmblood", "DragonsPresence", "Rekindle", "BreathImbuement" },
            Actions = { "WyrmBreath" },
            Leans = { "Warrior", "Brawler" },
            Skin = {
                Color3.fromRGB(240, 205, 176),
                Color3.fromRGB(226, 176, 140),
                Color3.fromRGB(217, 160, 122),
                Color3.fromRGB(185, 128, 92),
                Color3.fromRGB(147, 96, 63),
                rgb(106, 65, 40)
            },
            Hair = v4,
            Eyes = { rgb(255, 168, 40) },
            Accessories = { "Crescent Horns", "Short Horns", "Great Horns", "Ram Horns" },
            ExtraOptions = { "Ridgeback", "Wyrmblade", "Sail" },
            AlwaysMarkings = { "Twin Fangs" },
            Markings = { "Ridge Marks", "Membrane Fin", "Swept Liner", "Thorn Fan" },
            Variants = {
                {
                    Name = "Red",
                    Title = "Cinderscale",
                    Element = "Fire",
                    Breath = "Burning",
                    Odds = 28,
                    Immune = { "Burning", "Witchflame", "Scorched" },
                    Tint = Color3.fromRGB(196, 44, 52),
                    Eye = Color3.fromRGB(255, 140, 40),
                    Skin = {
                        Color3.fromRGB(236, 172, 160),
                        Color3.fromRGB(222, 136, 124),
                        Color3.fromRGB(204, 102, 94),
                        Color3.fromRGB(178, 72, 70),
                        Color3.fromRGB(146, 48, 54),
                        rgb(110, 32, 40)
                    }
                },
                {
                    Name = "Blue",
                    Title = "Rimescale",
                    Element = "Frost",
                    Breath = "Chilled",
                    Odds = 28,
                    Immune = { "Chilled", "Frozen" },
                    Tint = Color3.fromRGB(58, 112, 198),
                    Eye = Color3.fromRGB(130, 215, 255),
                    Skin = {
                        Color3.fromRGB(196, 214, 240),
                        Color3.fromRGB(162, 190, 230),
                        Color3.fromRGB(126, 160, 214),
                        Color3.fromRGB(94, 130, 194),
                        Color3.fromRGB(68, 100, 166),
                        rgb(46, 70, 128)
                    }
                },
                {
                    Name = "Purple",
                    Title = "Venomscale",
                    Element = "Poison",
                    Breath = "Poison",
                    Odds = 28,
                    Immune = { "Poison" },
                    Tint = Color3.fromRGB(118, 62, 168),
                    Eye = Color3.fromRGB(196, 255, 96),
                    Skin = {
                        Color3.fromRGB(216, 194, 238),
                        Color3.fromRGB(190, 162, 224),
                        Color3.fromRGB(162, 126, 204),
                        Color3.fromRGB(136, 94, 182),
                        Color3.fromRGB(108, 66, 150),
                        rgb(80, 46, 114)
                    }
                },
                {
                    Name = "Black",
                    Title = "Shadowscale",
                    Element = "Shadow",
                    Breath = "Blinded",
                    Hour = "Night",
                    Odds = 8,
                    Rare = true,
                    Immune = { "Blinded" },
                    Tint = Color3.fromRGB(54, 48, 62),
                    Eye = Color3.fromRGB(255, 60, 72),
                    Skin = {
                        Color3.fromRGB(112, 106, 120),
                        Color3.fromRGB(94, 88, 102),
                        Color3.fromRGB(78, 72, 88),
                        Color3.fromRGB(64, 58, 74),
                        Color3.fromRGB(50, 46, 58),
                        rgb(36, 33, 42)
                    }
                },
                {
                    Name = "White",
                    Title = "Dawnscale",
                    Element = "Light",
                    Breath = "Blinded",
                    Hour = "Day",
                    Odds = 8,
                    Rare = true,
                    Immune = { "Blinded" },
                    Tint = Color3.fromRGB(230, 224, 212),
                    Eye = Color3.fromRGB(255, 214, 110),
                    Skin = {
                        Color3.fromRGB(250, 248, 244),
                        Color3.fromRGB(242, 239, 232),
                        Color3.fromRGB(232, 228, 218),
                        Color3.fromRGB(220, 215, 204),
                        Color3.fromRGB(206, 201, 190),
                        rgb(190, 185, 174)
                    }
                }
            }
        },
        Felari = {
            Order = 10,
            Rarity = "Rare",
            Epithet = "Cat-folk of the Grimwood\'s high boughs.",
            Pupil = "Slit",
            AccessoryLabel = "Ears",
            AccessoryUsesHair = true,
            Trait = {
                Name = "Pounce",
                Description = "Your first hit on each enemy deals 10% more damage."
            },
            Boon = {
                Name = "Stalk",
                Description = "Each hit in a row on the same enemy deals 5% more damage, up to +20%. Switching targets starts it over."
            },
            Leans = { "Rogue", "Ranger", "Brawler" },
            Skin = {
                Color3.fromRGB(246, 217, 196),
                Color3.fromRGB(236, 193, 159),
                Color3.fromRGB(214, 170, 130),
                Color3.fromRGB(184, 136, 98),
                Color3.fromRGB(140, 96, 64),
                rgb(98, 66, 44)
            },
            Hair = {
                Color3.fromRGB(232, 168, 92),
                Color3.fromRGB(196, 120, 56),
                Color3.fromRGB(29, 26, 31),
                Color3.fromRGB(232, 228, 220),
                Color3.fromRGB(138, 138, 142),
                rgb(106, 74, 50)
            },
            Eyes = {
                Color3.fromRGB(156, 226, 92),
                Color3.fromRGB(255, 186, 64),
                Color3.fromRGB(120, 200, 255),
                rgb(240, 214, 96)
            },
            Accessories = { "Cat Ears", "Lynx Tufts", "Notched Ear" },
            Extras = { "FelariTail" },
            AlwaysMarkings = { "Whisker Marks" },
            Markings = {},
            Passives = { "Pounce", "Stalk" }
        },
        Corvin = {
            Order = 11,
            Rarity = "Epic",
            Epithet = "Folk who share their souls with the Grimwood\'s crows.",
            EyeGlow = 2,
            Pupil = "Crow",
            AccessoryLabel = "Feathers",
            AccessoryUsesHair = true,
            VariantLabel = "Familiar",
            VariantNoun = "Familiar",
            Trait = {
                Name = "Carrion",
                Description = "+20% damage to enemies below half health. Bloodhunt: +8% crit chance against Bleeding enemies."
            },
            Boon = {
                Name = "Pick the Wounded",
                Description = "The first time each enemy drops below half health, your crow dives at it for 3 damage and 2 stacks of Bleed."
            },
            Leans = { "Rogue", "Ranger" },
            Skin = {
                Color3.fromRGB(238, 216, 200),
                Color3.fromRGB(232, 196, 168),
                Color3.fromRGB(212, 168, 134),
                Color3.fromRGB(174, 126, 94),
                Color3.fromRGB(126, 86, 62),
                rgb(90, 60, 44)
            },
            Hair = {
                Color3.fromRGB(22, 22, 26),
                Color3.fromRGB(34, 34, 48),
                Color3.fromRGB(54, 50, 58),
                Color3.fromRGB(88, 82, 92),
                rgb(42, 32, 32)
            },
            Eyes = { rgb(255, 255, 255) },
            Accessories = { "Hair Feathers", "None" },
            Extras = { "CorvinMantle", "CorvinCrow" },
            AlwaysMarkings = { "Feather Tears" },
            Markings = {},
            Passives = { "Carrion", "PickTheWounded", "Bloodhunt" },
            Variants = {
                {
                    Name = "Crow",
                    Title = "Crow",
                    Odds = 55,
                    Tint = Color3.fromRGB(40, 40, 48),
                    Eye = Color3.fromRGB(255, 255, 255)
                },
                {
                    Name = "Goose",
                    Title = "Goosevin",
                    Odds = 15,
                    Rare = true,
                    Goose = true,
                    Hair = {
                        Color3.fromRGB(240, 236, 228),
                        Color3.fromRGB(214, 210, 202),
                        Color3.fromRGB(232, 150, 64),
                        Color3.fromRGB(196, 112, 44),
                        Color3.fromRGB(150, 150, 154),
                        rgb(96, 96, 102)
                    },
                    Extras = { "CorvinMantle", "CorvinGoose" },
                    AlwaysMarkings = { "Feather Tears White" },
                    Tint = Color3.fromRGB(244, 242, 236),
                    Eye = Color3.fromRGB(255, 255, 255),
                    Boon = {
                        Name = "Pick the Wounded",
                        Description = "The first time each enemy drops below half health, your goose dives at it for 3 damage and 2 stacks of Bleed, then circles it honking: Distracted for 2 turns, 5% more crit chance against it."
                    }
                },
                {
                    Name = "Owl",
                    Title = "Owlvin",
                    Odds = 30,
                    Owl = true,
                    Hair = {
                        Color3.fromRGB(150, 106, 66),
                        Color3.fromRGB(118, 82, 50),
                        Color3.fromRGB(186, 150, 104),
                        Color3.fromRGB(206, 176, 130),
                        Color3.fromRGB(96, 64, 40),
                        rgb(70, 48, 32)
                    },
                    Extras = { "CorvinMantle", "CorvinOwl" },
                    AlwaysMarkings = { "Feather Tears Brown" },
                    Tint = Color3.fromRGB(150, 106, 66),
                    Eye = Color3.fromRGB(255, 255, 255),
                    Boon = {
                        Name = "Pick the Wounded",
                        Description = "The first time each enemy drops below half health, your owl dives at it for 3 damage and 2 stacks of Bleed, then steals a bite of their food and brings it back to heal you for 4% of your max health."
                    }
                },
                {
                    Name = "SuperGoose",
                    Title = "Super Goosevin",
                    Odds = 0,
                    Hidden = true,
                    Goose = true,
                    Geese = 3,
                    Hair = {
                        Color3.fromRGB(240, 236, 228),
                        Color3.fromRGB(214, 210, 202),
                        Color3.fromRGB(232, 150, 64),
                        Color3.fromRGB(196, 112, 44),
                        Color3.fromRGB(150, 150, 154),
                        rgb(96, 96, 102)
                    },
                    Extras = { "CorvinMantle", "CorvinGoose", "CorvinGooseL", "CorvinGooseR" },
                    AlwaysMarkings = { "Feather Tears White" },
                    Tint = Color3.fromRGB(244, 242, 236),
                    Eye = Color3.fromRGB(255, 255, 255),
                    Boon = {
                        Name = "Pick the Wounded",
                        Description = "The first time each enemy drops below half health, your geese dive at it: the first for 3 damage and 2 stacks of Bleed, the other two for 1.5 each, then all three circle it honking: Distracted for 2 turns, 5% more crit chance against it."
                    }
                },
                {
                    Name = "Turkey",
                    Title = "Gobblevin",
                    Odds = 5,
                    Rare = true,
                    Limited = true,
                    Turkey = true,
                    Starts = 1795582800,
                    Expires = 1796792400,
                    Hair = { Color3.fromRGB(112, 76, 46), Color3.fromRGB(142, 62, 36), rgb(60, 58, 60) },
                    Extras = { "CorvinMantle", "CorvinTurkey" },
                    AlwaysMarkings = { "Feather Tears Brown" },
                    Tint = Color3.fromRGB(112, 76, 46),
                    Eye = Color3.fromRGB(255, 255, 255),
                    Boon = {
                        Name = "Pick the Wounded",
                        Description = "The first time each enemy drops below half health, your turkey dives at it for 3 damage and 2 stacks of Bleed, then flies a cornucopia back that heals every ally for 2% of their max health and leaves them Well Fed until your next turn: 5% more damage dealt and 5% less taken."
                    }
                }
            }
        },
        Vespertil = {
            Order = 12,
            Rarity = "Epic",
            Epithet = "Bat-blooded hunters who wake at dusk.",
            Pupil = "Vesp",
            EyeGlow = true,
            AccessoryLabel = "Ears",
            VariantLabel = "Bloodlines",
            VariantNoun = "Bloodline",
            Trait = {
                Name = "Night-Blooded",
                Description = "At night you deal 10% more damage and take 5% less."
            },
            Boon = {
                Name = "Blood Drinker",
                Description = "Hitting a Bleeding enemy heals you for 2% of the damage. You also gain the skill Bite."
            },
            Leans = { "Rogue", "Brawler", "Warrior" },
            Skin = {
                Color3.fromRGB(240, 232, 236),
                Color3.fromRGB(228, 220, 224),
                Color3.fromRGB(214, 204, 212),
                Color3.fromRGB(196, 186, 198),
                Color3.fromRGB(176, 168, 184),
                rgb(150, 142, 160)
            },
            Hair = {
                Color3.fromRGB(22, 18, 24),
                Color3.fromRGB(44, 30, 42),
                Color3.fromRGB(92, 24, 36),
                Color3.fromRGB(62, 58, 72),
                rgb(210, 206, 214)
            },
            Eyes = { Color3.fromRGB(255, 255, 255), rgb(255, 214, 220) },
            Accessories = { "Furry Ears" },
            AlwaysMarkings = { "Blood Veins", "Twin Fangs" },
            Markings = {},
            Passives = { "NightBlooded", "BloodDrinker" },
            Actions = { "Bite" },
            Variants = { {
                    Name = "Fledgling",
                    Title = "Fledgling",
                    Odds = 89
                }, {
                    Name = "Elder",
                    Title = "Elder",
                    Odds = 10,
                    Rare = true,
                    Extras = { "Wings" },
                    Passives = { "Enthrall" }
                }, {
                    Name = "Royal",
                    Title = "Royal",
                    Odds = 1,
                    Rare = true,
                    ExtraLabel = "Circlet",
                    Extras = { "Wings", "Tail" },
                    Passives = { "Enthrall", "BatSwarm" },
                    Accessories = { "Twin Cuffs", "Wide Cuff", "Climber", "Furry Ears" },
                    ExtraOptions = { "Crescent Drop", "Crescent", "Ruby Moon", "Peaked", "None" }
                } }
        },
        Revenant = {
            Order = 13,
            Rarity = "Legendary",
            Epithet = "Came back wrong.",
            Signature = true,
            EyeGlow = true,
            Pupil = "None",
            MarkingLabel = "Scars",
            Effect = "Revenant",
            Trait = {
                Name = "Death\'s Door",
                Description = "The lower your health, the more damage you deal and the less you take from enemy hits, up to 15% each at 10% health or lower."
            },
            Boon = {
                Name = "Deathless",
                Description = "Once per run, a lethal hit leaves you at 25% health instead, and you gain Rallied (+25% damage) for 3 turns."
            },
            Stats = {},
            Passives = { "DeathsDoor", "Deathless" },
            Leans = { "Warrior", "Brawler" },
            Skin = {
                Color3.fromRGB(226, 226, 222),
                Color3.fromRGB(207, 208, 204),
                Color3.fromRGB(189, 191, 188),
                rgb(170, 174, 174)
            },
            Hair = {
                Color3.fromRGB(42, 42, 48),
                Color3.fromRGB(29, 26, 31),
                Color3.fromRGB(200, 204, 210),
                rgb(232, 236, 240)
            },
            Eyes = { Color3.fromRGB(110, 180, 255), Color3.fromRGB(78, 142, 246), rgb(152, 206, 255) },
            Accessories = {},
            Extras = { "ShackleR", "ShackleL" },
            Markings = { "Stitched Scar", "Twin Scars", "Cross Stitch" },
            AlwaysMarkings = { "Veins" },
            Variants = {
                {
                    Name = "Risen",
                    Title = "Risen",
                    Odds = 70
                },
                {
                    Name = "Experiment",
                    Title = "Experiment",
                    Odds = 15,
                    Rare = true,
                    Size = 1.05,
                    ExtraLabel = "Bolts",
                    Effect = false,
                    Skin = {
                        Color3.fromRGB(150, 150, 153),
                        Color3.fromRGB(128, 128, 130),
                        Color3.fromRGB(108, 108, 112),
                        rgb(88, 88, 92)
                    },
                    Eye = Color3.fromRGB(110, 225, 120),
                    Extras = { "Barbed Wire" },
                    ExtraOptions = { "Back Bolts", "Neck Bolts" },
                    Passives = { "ShockingReanimation" },
                    RemovePassives = { "Deathless" },
                    Boon = {
                        Name = "Shocking Reanimation",
                        Description = "Once per run, a lethal hit leaves you at 25% health instead, and you gain Rallied (+25% damage) for 3 turns. Green lightning strikes you and every enemy takes 5 magic damage, with a 50% chance to push its turn back."
                    }
                },
                {
                    Name = "Vengeful",
                    Title = "Vengeful",
                    Odds = 15,
                    Rare = true,
                    Size = 0.97,
                    ExtraLabel = "Seal",
                    Effect = false,
                    EyePalette = {
                        Color3.fromRGB(230, 40, 30),
                        Color3.fromRGB(255, 85, 30),
                        Color3.fromRGB(255, 135, 40),
                        rgb(185, 20, 20)
                    },
                    Faces = {
                        Eyes = { "Narrow", "Default" },
                        Brows = { "Stern", "Slit", "Thick" },
                        Mouths = { "Frown", "Line", "Fang" }
                    },
                    Extras = { "Vengeful Shackles" },
                    ExtraOptions = { "Chest Seal", "Heart Seal" },
                    Passives = { "Vengeance" },
                    RemovePassives = { "Deathless" },
                    Boon = {
                        Name = "Burning Vengeance",
                        Description = "Once per run, a lethal hit brings you back at 1 health as a vengeful spirit for 2 turns: you can\'t die and deal +40% damage. Land a killing blow to heal 35% of your max health and lose the bonus. If you haven\'t killed anything by the end of your second turn, you die."
                    }
                }
            }
        },
        Runeborn = {
            Order = 14,
            Rarity = "Legendary",
            Size = 0.9,
            Epithet = "Taken apart by a binding spell and rewritten in runes.",
            Signature = true,
            Pupil = "Rune",
            EyeGlow = true,
            Trait = {
                Name = "Deep Runes",
                Description = "Every ward you gain is 10% stronger and lasts 1 turn longer."
            },
            Boon = {
                Name = "Runestone Charge",
                Description = "Each enemy hit you take lights one of your 3 runestones, one per hit. When all three are lit, you gain a ward worth 10% of your max health for 3 turns, and the stones rest for 2 turns."
            },
            Leans = {},
            Skin = {
                Color3.fromRGB(178, 176, 172),
                Color3.fromRGB(156, 154, 150),
                Color3.fromRGB(134, 133, 130),
                Color3.fromRGB(112, 111, 109),
                Color3.fromRGB(92, 91, 90),
                rgb(72, 72, 72)
            },
            Hair = {
                Color3.fromRGB(222, 226, 238),
                Color3.fromRGB(152, 158, 182),
                Color3.fromRGB(40, 40, 60),
                Color3.fromRGB(92, 82, 152),
                Color3.fromRGB(70, 140, 170),
                rgb(29, 26, 31)
            },
            Eyes = { Color3.fromRGB(128, 222, 255), Color3.fromRGB(176, 156, 255), rgb(110, 190, 255) },
            Accessories = {},
            Extras = { "RuneStones", "RuneBracerR", "RuneBracerL" },
            Markings = { "Rune Circlet", "Rune Channels", "Rune Sigil", "Rune Half-Mark" },
            Stats = {},
            Passives = { "DeepRunes", "RunestoneCharge" },
            Variants = {
                {
                    Name = "Runeward",
                    Title = "Runeward",
                    Odds = 23.75
                },
                {
                    Name = "RuneRage",
                    Title = "RuneRage",
                    Odds = 23.75,
                    Eye = Color3.fromRGB(255, 80, 60),
                    Extras = { "RuneStones Red", "RuneBracerR Red", "RuneBracerL Red" },
                    Passives = { "SharpRunes", "RuneRage" },
                    RemovePassives = { "DeepRunes", "RunestoneCharge" },
                    Trait = {
                        Name = "Sharp Runes",
                        Description = "Every damage buff you gain is 10% stronger and lasts 1 turn longer."
                    },
                    Boon = {
                        Name = "Rune Rage",
                        Description = "Each hit you land on an enemy lights one of your 3 runestones, one per hit. When all three are lit, you gain Rune Rage: +10% damage for 2 turns, and the stones rest for 2 turns."
                    }
                },
                {
                    Name = "RuneFleet",
                    Title = "RuneFleet",
                    Odds = 23.75,
                    Eye = Color3.fromRGB(70, 235, 120),
                    Extras = { "RuneStones Green", "RuneBracerR Green", "RuneBracerL Green" },
                    Passives = { "SwiftRunes", "RuneHaste" },
                    RemovePassives = { "DeepRunes", "RunestoneCharge" },
                    Trait = {
                        Name = "Swift Runes",
                        Description = "Every dodge or speed buff you gain is 10% stronger and lasts 1 turn longer."
                    },
                    Boon = {
                        Name = "Rune Haste",
                        Description = "Each enemy attack you dodge lights one of your 3 runestones. When all three are lit, your next turn comes right away, and the stones rest for 2 turns."
                    }
                },
                {
                    Name = "RuneMend",
                    Title = "RuneMend",
                    Odds = 23.75,
                    Eye = Color3.fromRGB(255, 205, 60),
                    Extras = { "RuneStones Yellow", "RuneBracerR Yellow", "RuneBracerL Yellow" },
                    Passives = { "KindredRunes", "RuneRadiance" },
                    RemovePassives = { "DeepRunes", "RunestoneCharge" },
                    Trait = {
                        Name = "Kindred Runes",
                        Description = "Every buff you give, to an ally or yourself, is 10% stronger and lasts 1 turn longer."
                    },
                    Boon = {
                        Name = "Rune Radiance",
                        Description = "Each enemy hit on you or an ally lights one of your 3 runestones. When all three are lit, you and every ally heal for 3% of max health and are cleansed of one harmful effect, and the stones rest for 2 turns."
                    }
                },
                {
                    Name = "RunePrism",
                    Title = "RunePrism",
                    Odds = 5,
                    Rare = true,
                    Eye = Color3.fromRGB(150, 200, 255),
                    MarkGradient = {
                        Color3.fromRGB(60, 160, 255),
                        Color3.fromRGB(60, 230, 110),
                        Color3.fromRGB(255, 200, 40),
                        rgb(255, 70, 50)
                    },
                    EyePair = { Color3.fromRGB(60, 160, 255), rgb(255, 70, 50) },
                    Extras = { "RuneStones Prism", "RuneBracerR Prism", "RuneBracerL Prism" },
                    Passives = { "Spectrum", "Overflow", "PrismaticCharge" },
                    RemovePassives = { "DeepRunes", "RunestoneCharge" },
                    Trait = {
                        Name = "Spectrum",
                        Description = "Each colour among your lit runestones gives a bonus while lit: blue +3% block, red +3% damage, green +3% dodge, yellow +3% healing received."
                    },
                    Boon = {
                        Name = "Prismatic Charge",
                        Description = "Your 4 runestones start blank. Getting hit lights one blue, landing a hit red (once a turn), dodging green, and every second hit on an ally yellow. When all four are lit, 1 to 4 random effects from those colours fire, and the stones rest for 2 turns."
                    }
                }
            }
        },
        Fallen = {
            Order = 15,
            Rarity = "Exotic",
            Hidden = true,
            DevOnly = true,
            Epithet = "A fallen angel.",
            Trait = {
                Name = "Grace",
                Description = "Every fight opens in Grace: a halo ward of 20% of your max health and +8% dodge."
            },
            Boon = {
                Name = "Fall from Grace",
                Description = "When the ward breaks or you drop below half health, you Fall for the rest of the fight: +25% damage, +10% crit and undodgeable hits, but you take 10% more damage. Your halo bursts as it breaks, striking every enemy."
            },
            Signature = true,
            Leans = { "Rogue", "Ranger", "Wizard" },
            Skin = { Color3.fromRGB(236, 224, 216), Color3.fromRGB(226, 214, 206), rgb(214, 202, 196) },
            Hair = { Color3.fromRGB(29, 26, 31), Color3.fromRGB(242, 238, 230), rgb(214, 196, 150) },
            Eyes = {
                Color3.fromRGB(240, 176, 72),
                Color3.fromRGB(255, 240, 200),
                Color3.fromRGB(226, 44, 56),
                Color3.fromRGB(226, 230, 240),
                rgb(176, 126, 255)
            },
            Pupil = "Halo",
            PupilLabel = "Pupils",
            Pupils = { "Halo", "Eclipse", "Lumen", "Broken Halo" },
            EyeGlow = true,
            AccessoryLabel = "Halo",
            Accessories = { "Cracked Halo", "Thorned Halo", "Shattered Halo", "Eclipse Halo" },
            ToggleLabel = "Adornments",
            Toggles = { "Thorn Bracer", "Gilded Blindfold", "Feather Mantle" },
            TrimLabel = "Gilding",
            Trims = {
                {
                    Name = "Gold",
                    Base = Color3.fromRGB(254, 186, 76),
                    Glow = Color3.fromRGB(255, 214, 140)
                },
                {
                    Name = "Crimson",
                    Base = Color3.fromRGB(214, 36, 52),
                    Glow = Color3.fromRGB(255, 64, 80)
                },
                {
                    Name = "White",
                    Base = Color3.fromRGB(238, 236, 232),
                    Glow = Color3.fromRGB(255, 248, 236)
                }
            },
            Extras = { "FallenWings" },
            TintLabel = "Sclera",
            Tints = { Color3.fromRGB(255, 255, 255), rgb(34, 26, 30) },
            TintSclera = true,
            Markings = { "Kintsugi", "Gilded Tears", "Halo Brand", "Seraph Lines", "Feather Veil", "None" },
            Stats = {},
            Passives = { "FallFromGrace" },
            Actions = { "ShatterGrace" },
            Size = 1.05,
            CardFrame = 127776541906302,
            CardSlice = 48,
            CardArt = 91010572982442,
            CardColour = Color3.fromRGB(220, 40, 72),
            SigilColour = Color3.fromRGB(255, 118, 130)
        },
        Hellsworn = {
            Order = 16,
            Rarity = "Mythic",
            Epithet = "Sworn beneath the roots. Still burning.",
            Signature = true,
            Pupil = "Demon",
            PupilLabel = "Pupils",
            NoEyeGlint = true,
            EyeGlow = true,
            AccessoryLabel = "Horns",
            ExtraLabel = "Tail",
            TintLabel = "Sclera",
            TintSclera = true,
            Effect = "Hellsworn",
            VariantLabel = "Forms",
            VariantNoun = "Form",
            Trait = {
                Name = "Kindling",
                Description = "Every hit you land stokes your Embers by 15% of its damage, 30% against Scorched enemies; health you lose stokes them by 7.5% of it; a killing blow adds 33%. Works during Hellform too (up to half full)."
            },
            Boon = {
                Name = "Hellform",
                Description = "Damage you deal and take stokes your Embers. When they are full, you erupt for 3 turns: +20% damage, your hits Scorch, and +2.5% critical chance."
            },
            Leans = { "Warrior", "Brawler", "Wizard" },
            Skin = { Color3.fromRGB(92, 88, 88), rgb(98, 26, 24) },
            Hair = {
                Color3.fromRGB(24, 18, 16),
                Color3.fromRGB(46, 40, 40),
                Color3.fromRGB(232, 228, 220),
                Color3.fromRGB(150, 32, 28),
                rgb(90, 28, 26)
            },
            Eyes = {
                Color3.fromRGB(255, 206, 46),
                Color3.fromRGB(255, 106, 42),
                Color3.fromRGB(255, 170, 60),
                Color3.fromRGB(230, 52, 40),
                rgb(255, 222, 170)
            },
            Pupils = { "Demon", "Slit" },
            Accessories = { "Classic Crescent", "Ram Sweep", "Wide Crescent", "Swept Back" },
            ExtraOptions = { "Barbed", "Heart Spade", "Arrowhead", "None" },
            Extras = { "Wings" },
            Tints = { Color3.fromRGB(36, 26, 26), rgb(214, 66, 30) },
            Markings = { "Hellsigil", "Hellsigil Ember", "Rift Veins", "Rift Veins Ember", "Thorn Crown", "Thorn Crown Ember" },
            Passives = { "Kindling", "Hellform" },
            Actions = { "Hellbrand" },
            Variants = { {
                    Name = "Fiend",
                    Title = "Fiend",
                    Odds = 74.5,
                    Size = 1,
                    EmberFill = 0.35,
                    Passives = { "BankedEmbers" }
                }, {
                    Name = "Archfiend",
                    Title = "Archfiend",
                    Odds = 22.5,
                    Rare = true,
                    Size = 1.05,
                    EmberFill = 0.35,
                    Passives = { "BankedEmbers", "BrimstoneLash" }
                }, {
                    Name = "Primeval",
                    Title = "Primeval Fiend",
                    Odds = 3,
                    Rare = true,
                    Size = 1.1,
                    EmberFill = 0.35,
                    Passives = { "BankedEmbers", "BrimstoneLash", "PrimevalEruption" }
                } }
        },
        Starforged = {
            Order = 17,
            Rarity = "Mythic",
            Hidden = true,
            Epithet = "Touched by a fallen star.",
            Signature = true,
            CardFrame = 99233321328226,
            Pupil = "None",
            PupilLabel = "Eyes",
            NoFace = true,
            VariantLabel = "Black Holes",
            VariantNoun = "Black Hole",
            Trait = {
                Name = "Accretion",
                Description = "Hits you land feed your black hole 15% of their damage as Mass, and health you lose feeds it 35%. It is full at 30% of your max health."
            },
            Boon = {
                Name = "Event Horizon",
                Description = "When your Mass is full, your black hole flares for 3 turns: you heal 15% of your max health, it swallows 20% of every hit you take, your hits have a 25% chance to Shock, and Singularity spends no Mass."
            },
            CardColour = Color3.fromRGB(150, 172, 255),
            SigilColour = Color3.fromRGB(236, 240, 255),
            Leans = { "Wizard", "Rogue", "Priest" },
            Skin = {
                Color3.fromRGB(14, 14, 22),
                Color3.fromRGB(16, 24, 62),
                Color3.fromRGB(62, 20, 23),
                rgb(53, 31, 56)
            },
            Hair = {
                Color3.fromRGB(14, 14, 22),
                Color3.fromRGB(16, 24, 62),
                Color3.fromRGB(62, 20, 23),
                rgb(53, 31, 56)
            },
            Eyes = { rgb(240, 244, 255) },
            Pupils = { "Starlight Orbs", "Twin Stars" },
            PupilArt = {
                ["Starlight Orbs"] = 124039619811102,
                ["Twin Stars"] = 80261943314876
            },
            Markings = {},
            Passives = { "Accretion", "EventHorizon", "Supernova" },
            Actions = { "Singularity" },
            Variants = { {
                    Name = "Nascent",
                    Title = "Nascent",
                    Odds = 74.5
                }, {
                    Name = "Stellar",
                    Title = "Stellar",
                    Odds = 22.5,
                    Rare = true,
                    Passives = { "PointOfNoReturn" }
                }, {
                    Name = "Supermassive",
                    Title = "Supermassive",
                    Odds = 3,
                    Rare = true,
                    Passives = { "PointOfNoReturn", "StolenStarlight" }
                } }
        },
        Kitsune = {
            Order = 18,
            Rarity = "Mythic",
            Signature = true,
            Epithet = "Fox spirits of the old roads. Every tail is a century.",
            Trait = {
                Name = "Foxfire",
                Description = "Damage you take or your doubles soak, healing you give and hits you land on Beguiled foes fill your Foxfire; Foxfire Lantern adds 20%. You also keep 2 illusion doubles that each absorb 8% of a hit and burst into wisps at the attacker."
            },
            Boon = {
                Name = "Moon Veil",
                Description = "At full Foxfire your tails close a veil of moonlight around you for 3 turns: you take 20% less damage, allies take 10% less, your hits Beguile foes, and each of your turns heals the most wounded hero for 4% of their max health."
            },
            Passives = { "FoxDoubles", "Foxfire", "MoonVeil" },
            Actions = { "FoxfireLantern" },
            Leans = { "Rogue", "Wizard", "Priest" },
            Skin = {
                Color3.fromRGB(250, 230, 214),
                Color3.fromRGB(240, 212, 190),
                Color3.fromRGB(226, 188, 158),
                Color3.fromRGB(200, 156, 122),
                Color3.fromRGB(150, 106, 78),
                rgb(106, 72, 52)
            },
            Hair = {
                Color3.fromRGB(34, 29, 46),
                Color3.fromRGB(242, 238, 248),
                Color3.fromRGB(242, 216, 156),
                Color3.fromRGB(196, 120, 56),
                Color3.fromRGB(29, 26, 31),
                Color3.fromRGB(106, 74, 50),
                rgb(184, 176, 160)
            },
            Eyes = { rgb(255, 191, 74) },
            Pupil = "Fox Slit",
            PupilLabel = "Pupils",
            Pupils = { "Fox Slit", "Moon Pupil", "Wisp Pupil" },
            EyeGlow = true,
            AccessoryLabel = "Ears",
            Accessories = { "Kitsune Ears", "Swept Ears", "Shrine Cord" },
            Extras = { "Tails" },
            TintLabel = "Tail Colour",
            TintDefault = true,
            TintParts = "Tails",
            TintLooks = {
                ["Kitsune Ears"] = "EarColours",
                ["Swept Ears"] = "EarColours",
                ["Shrine Cord"] = "CordColours"
            },
            TintNames = { "Default", "Red", "Orange", "Yellow", "Green", "Blue", "Indigo", "Violet" },
            Tints = {
                Color3.fromRGB(255, 255, 255),
                Color3.fromRGB(214, 34, 44),
                Color3.fromRGB(242, 122, 30),
                Color3.fromRGB(244, 204, 40),
                Color3.fromRGB(56, 186, 78),
                Color3.fromRGB(44, 120, 236),
                Color3.fromRGB(72, 58, 204),
                rgb(150, 68, 232)
            },
            AlwaysMarkings = { "Fox Liner" },
            Markings = { "Inari Dots", "Wisp Brands", "Crescent Brow" },
            CardFrame = 95128349981409,
            CardColour = Color3.fromRGB(255, 77, 46),
            SigilColour = Color3.fromRGB(255, 210, 106),
            VariantLabel = "Tails",
            VariantNoun = "Tails",
            Variants = {
                {
                    Name = "Black",
                    Title = "Genko",
                    Odds = 74.5,
                    Tails = 3,
                    Size = 0.9,
                    Passives = { "KindledWisps" },
                    Tint = Color3.fromRGB(34, 29, 46),
                    Eye = Color3.fromRGB(255, 191, 74),
                    TipColour = Color3.fromRGB(208, 34, 44)
                },
                {
                    Name = "White",
                    Title = "Byakko",
                    Odds = 22.5,
                    Rare = true,
                    Tails = 6,
                    Size = 0.95,
                    Passives = { "KindledWisps", "LingeringReflection" },
                    Actions = { "InariBlessing" },
                    Tint = Color3.fromRGB(244, 240, 248),
                    Eye = Color3.fromRGB(255, 92, 127),
                    TipColour = Color3.fromRGB(255, 146, 198)
                },
                {
                    Name = "Celestial",
                    Title = "Tenko",
                    Odds = 3,
                    Rare = true,
                    Tails = 9,
                    Passives = { "KindledWisps", "LingeringReflection", "HallOfMirrors" },
                    Actions = { "InariBlessing" },
                    Tint = Color3.fromRGB(246, 224, 168),
                    Eye = Color3.fromRGB(255, 227, 154),
                    TipColour = Color3.fromRGB(112, 64, 238)
                }
            }
        },
        Masquerader = {
            Order = 17,
            Rarity = "Legendary",
            Epithet = "Carved for a stage long gone. Still performing.",
            Signature = true,
            EyeGlow = true,
            Pupil = "None",
            NoFace = true,
            SkinMaterial = "Wood",
            AccessoryLabel = "Mask",
            ExtraLabel = "Hat",
            Hidden = true,
            DevOnly = true,
            Trait = {
                Name = "The Show",
                Description = "Your turns play out in four acts: the Hook, the Buildup, the Climax and the Finale."
            },
            Boon = {
                Name = "Marionette",
                Description = "Tie an enemy with your strings. If it falls soon after, it rises as your puppet."
            },
            Passives = { "Acts", "Marionette" },
            Actions = { "Marionette" },
            Leans = { "Warrior", "Priest", "Rogue" },
            Skin = {
                Color3.fromRGB(201, 166, 112),
                Color3.fromRGB(172, 124, 74),
                Color3.fromRGB(140, 90, 52),
                Color3.fromRGB(112, 72, 44),
                Color3.fromRGB(78, 54, 38),
                rgb(52, 38, 30)
            },
            Hair = {
                Color3.fromRGB(42, 29, 22),
                Color3.fromRGB(24, 20, 18),
                Color3.fromRGB(122, 36, 48),
                Color3.fromRGB(226, 214, 190),
                rgb(90, 64, 44)
            },
            Eyes = {
                Color3.fromRGB(255, 196, 107),
                Color3.fromRGB(159, 208, 255),
                Color3.fromRGB(255, 150, 170),
                rgb(250, 240, 210)
            },
            Accessories = { "Comedy", "Tragedy", "Skull", "Plague", "Jester", "Comedy Half", "Tragedy Half" },
            ExtraOptions = { "Jester Cap", "Top Hat", "Wide Brim", "Tricorn", "None" },
            Extras = { "Strings" },
            Markings = {}
        },
        Lichborn = {
            Order = 19,
            Rarity = "Exotic",
            Hidden = true,
            DevOnly = true,
            Epithet = "A dragon\'s soul that would not stay dead.",
            Pupil = "None",
            NoFace = true,
            HideHead = true,
            CardFrame = 122801168381064,
            Size = 1.1,
            Trait = {
                Name = "Grave Harvest",
                Description = "Every hit you land gathers your Soulfire by 15% of its damage, 30% against Soulburned enemies; health you lose gathers 7.5% of it; a killing blow adds 33%. Works during Lichform too (up to half full)."
            },
            Boon = {
                Name = "Lichform",
                Description = "Damage you deal and take gathers your Soulfire. When it is full, you ascend for 4 turns: +20% damage, your hits Soulburn, and you heal for 5% of the damage you deal. Soulfire starts each fight 20% full, your tail lashes back at attackers, and Lichform ends in a Soul Nova."
            },
            Leans = { "Wizard", "Warrior", "Priest" },
            Skin = {
                Color3.fromRGB(163, 162, 165),
                Color3.fromRGB(120, 124, 118),
                Color3.fromRGB(214, 208, 190),
                rgb(96, 112, 100)
            },
            Hair = { rgb(24, 24, 24) },
            Eyes = { rgb(110, 255, 160) },
            Accessories = {},
            Extras = { "LichSkull", "ShackleL", "ShackleR", "LichTail", "LichWings", "LichAura" },
            CardColour = Color3.fromRGB(110, 255, 160),
            Markings = {},
            Stats = {},
            Passives = { "LichHarvest", "Lichform", "Phylactery", "GraveLash", "SoulNova" },
            Actions = { "Soulbrand" }
        }
    }
};

function u5.Resolve(p6) -- Line: 615
    -- upvalues: u5 (copy)
    return u5.Renamed[p6] or p6;
end;

function u5.Get(p7) -- Line: 619
    -- upvalues: u5 (copy)
    return u5.Races[p7] or (u5.Races[u5.Resolve(p7)] or u5.Races[u5.Default]);
end;

function u5.Rollable() -- Line: 623
    -- upvalues: u5 (copy)
    local v8 = {};

    for i, v in u5.Races do
        if not v.Hidden then
            table.insert(v8, i);
        end;
    end;

    table.sort(v8, function(p9, p10) -- Line: 630
        -- upvalues: u5 (ref)
        return u5.Races[p9].Order < u5.Races[p10].Order;
    end);

    return v8;
end;

function u5.ByRarity(p11) -- Line: 636
    -- upvalues: u5 (copy)
    local v12 = {};

    for _, v in u5.Rollable() do
        if u5.Races[v].Rarity == p11 then
            table.insert(v12, v);
        end;
    end;

    return v12;
end;

function u5.HasPool(p13) -- Line: 646
    -- upvalues: u5 (copy)
    return #u5.ByRarity(p13) > 0;
end;

function u5.RollTier(p14, p15) -- Line: 650
    -- upvalues: u5 (copy)
    local Order = u5.Rarities[p15].Order;
    local v16 = 0;
    local v17 = "Common";

    for _, v in u5.RarityOrder do
        local v18 = u5.Rarities[v];

        if Order <= v18.Order and u5.HasPool(v) then
            v16 = v16 + v18.Odds;
            v17 = v;
        end;
    end;

    local v19 = p14:NextNumber(0, v16);

    for _, v in u5.RarityOrder do
        local v20 = u5.Rarities[v];

        if Order <= v20.Order and u5.HasPool(v) then
            v19 = v19 - v20.Odds;

            if v19 < 0 then
                return v;
            end;
        end;
    end;

    return v17;
end;

function u5.Roll(p21, p22, p23, p24, p25) -- Line: 674
    -- upvalues: u5 (copy)
    local v26 = p21 or Random.new();
    local v27 = (p25 or 0) + 1 >= u5.MythicPity and u5.HasPool("Mythic") and "Mythic" or ((p23 or 0) + 1 >= u5.LegendaryPity and "Legendary" or ((p24 or 0) + 1 >= u5.EpicPity and "Epic" or ((p22 or 0) + 1 >= u5.RarePity and "Rare" or "Common")));
    local v28 = u5.RollTier(v26, v27);
    local v29 = u5.ByRarity(v28);

    return v29[v26:NextInteger(1, #v29)], v28;
end;

function u5.HasVariants(p30) -- Line: 691
    -- upvalues: u5 (copy)
    local v31 = u5.Races[p30];
    local v32;

    if v31 == nil or v31.Variants == nil then
        v32 = false;
    else
        v32 = #v31.Variants > 0;
    end;

    return v32;
end;

function u5.ShowsVariants(p33) -- Line: 696
    -- upvalues: u5 (copy)
    local v34 = u5.HasVariants(p33) and not u5.Races[p33].VariantsDev;

    return v34;
end;

function u5.Variant(p35, p36) -- Line: 700
    -- upvalues: u5 (copy)
    local v37 = u5.Races[p35];

    if not (v37 and v37.Variants) then
        return nil, nil;
    end;

    for i, v in v37.Variants do
        if v.Name == p36 then
            return v, i;
        end;
    end;

    return nil, nil;
end;

function u5.EyePalette(p38, p39) -- Line: 712
    -- upvalues: u5 (copy)
    local v40 = u5.Get(p38);

    if v40.Variants and v40.Variants[1] then
        return (u5.Variant(u5.Resolve(p38), p39) or v40.Variants[1]).EyePalette or v40.Eyes;
    end;

    return v40.Eyes;
end;

function u5.FaceOptions(p41, p42, p43) -- Line: 721
    -- upvalues: u5 (copy)
    local v44 = u5.Get(p41);

    if not (v44.Variants and v44.Variants[1]) then
        return nil;
    end;

    local v45 = u5.Variant(u5.Resolve(p41), p42) or v44.Variants[1];

    return v45.Faces and v45.Faces[p43] or nil;
end;

function u5.SkinPalette(p46, p47) -- Line: 730
    -- upvalues: u5 (copy)
    local v48 = u5.Get(p46);

    if v48.Variants and v48.Variants[1] then
        return (u5.Variant(u5.Resolve(p46), p47) or v48.Variants[1]).Skin or v48.Skin;
    end;

    return v48.Skin;
end;

function u5.HairPalette(p49, p50) -- Line: 739
    -- upvalues: u5 (copy)
    local v51 = u5.Get(p49);

    if v51.Variants and v51.Variants[1] then
        return (u5.Variant(u5.Resolve(p49), p50) or v51.Variants[1]).Hair or v51.Hair;
    end;

    return v51.Hair;
end;

function u5.VariantRollable(p52) -- Line: 748
    if p52.Hidden then
        return false;
    end;

    local os_time_ret = os.time();

    if p52.Starts and os_time_ret < p52.Starts then
        return false;
    end;

    return (not p52.Expires or p52.Expires > os_time_ret) and true or false;
end;

function u5.VariantOdds(p53) -- Line: 762
    -- upvalues: u5 (copy)
    local v54 = u5.Races[p53];
    local v55 = {};

    if not (v54 and v54.Variants) then
        return v55;
    end;

    local v56 = 0;

    for _, v in v54.Variants do
        if u5.VariantRollable(v) then
            v56 = v56 + v.Odds;
        end;
    end;

    for _, v in v54.Variants do
        if u5.VariantRollable(v) then
            table.insert(v55, {
                Name = v.Name,
                Title = v.Title,
                Rare = v.Rare == true,
                Limited = v.Limited == true,
                Odds = v56 > 0 and (v.Odds / v56 * 100 or 0) or 0
            });
        end;
    end;

    return v55;
end;

function u5.RollVariant(p57, p58, p59) -- Line: 779
    -- upvalues: u5 (copy)
    local v60 = u5.Races[p58];

    if not (v60 and (v60.Variants and not v60.VariantsDev)) then
        return nil, false;
    end;

    local v61 = p57 or Random.new();
    local v62;

    if p59 == nil then
        v62 = false;
    else
        v62 = p59 + 1 >= u5.VariantPity;
    end;

    local v63 = 0;
    local v64 = nil;

    for _, v in v60.Variants do
        if u5.VariantRollable(v) and (not v62 or v.Rare) then
            v63 = v63 + v.Odds;
            v64 = v;
        end;
    end;

    if not v64 then
        return v60.Variants[1].Name, v60.Variants[1].Rare == true;
    end;

    local v65 = v61:NextNumber(0, v63);

    for _, v in v60.Variants do
        if u5.VariantRollable(v) and (not v62 or v.Rare) then
            v65 = v65 - v.Odds;

            if v65 < 0 then
                return v.Name, v.Rare == true;
            end;
        end;
    end;

    return v64.Name, v64.Rare == true;
end;

function u5.Leans(p66, p67) -- Line: 805
    -- upvalues: u5 (copy)
    local v68 = u5.Races[p66];
    local v69;

    if v68 == nil then
        v69 = false;
    else
        v69 = table.find(v68.Leans, p67) ~= nil;
    end;

    return v69;
end;

return u5;
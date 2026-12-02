-- Decompiled with Potassium's decompiler.

return {
    Warrior = {
        Order = 1,
        Role = "Frontline",
        WeaponName = "Sword",
        Attributes = "Strength / Constitution",
        Icon = "rbxassetid://126126724086617",
        Glyph = "rbxassetid://88377271157318",
        Description = "Holds the line with sword and shield. Hits hard, shrugs off punishment and keeps the party standing.",
        Weapon = "Sword",
        Colour = Color3.fromRGB(232, 112, 95),
        Subclasses = {
            {
                Id = "Berserker",
                Name = "Berserker",
                Unlock = "Beat Hrolf at the Red Cairn",
                Colour = Color3.fromRGB(176, 34, 52)
            }
        },
        Actions = {
            Strike = {
                LevelRequired = 0,
                Order = 1
            },
            ChargedStrike = {
                LevelRequired = 0,
                Order = 2
            },
            DefensiveStrike = {
                LevelRequired = 2,
                Order = 3
            },
            Whirlwind = {
                LevelRequired = 4,
                Order = 4
            },
            Retribution = {
                LevelRequired = 5,
                Order = 5
            },
            SecondWind = {
                LevelRequired = 2,
                Order = 6
            }
        },
        Passives = {
            Steadfast = {
                LevelRequired = 0,
                Order = 1
            },
            Grit = {
                LevelRequired = 1,
                Order = 2
            },
            WarriorsSpirit = {
                LevelRequired = 3,
                Order = 3
            }
        },
        StatBonuses = {
            MaxHealth = 2,
            BlockChance = 3
        }
    },
    Rogue = {
        Order = 2,
        Role = "Skirmisher",
        WeaponName = "Dagger",
        Attributes = "Dexterity",
        Icon = "rbxassetid://73018128294255",
        Glyph = "rbxassetid://124063439011984",
        Description = "Works from the shadows with a dagger. Fragile if caught, but stacks bleeds, slips out of sight and finishes what the rest of the party starts.",
        Weapon = "Dagger",
        Colour = Color3.fromRGB(111, 208, 140),
        Subclasses = {
            {
                Id = "Mistwalker",
                Name = "Mistwalker",
                Unlock = "Beat the Starved in the Pale Hedge",
                Colour = Color3.fromRGB(206, 198, 232)
            }
        },
        Actions = {
            Strike = {
                LevelRequired = 0,
                Order = 1
            },
            Stealth = {
                LevelRequired = 2,
                Order = 2
            },
            Backstab = {
                LevelRequired = 0,
                Order = 3
            },
            PinPointedStrikes = {
                LevelRequired = 2,
                Order = 4
            },
            FanOfBlades = {
                LevelRequired = 4,
                Order = 5
            },
            ThousandCuts = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            Footwork = {
                LevelRequired = 0,
                Order = 1
            },
            SerratedEdge = {
                LevelRequired = 3,
                Order = 2
            }
        },
        StatBonuses = {
            MaxHealth = 3,
            DodgeChance = 5,
            CritChance = 2
        }
    },
    Wizard = {
        Order = 3,
        Role = "Arcanist",
        WeaponName = "Staff",
        Attributes = "Intelligence",
        Icon = "rbxassetid://103193421757601",
        Glyph = "rbxassetid://100775698222714",
        Description = "Bends arcane force through a gnarled staff from the back line. Easy to break when caught, but chills whole packs of enemies, wards the party and ends fights with a pillar of light.",
        Weapon = "Staff",
        Colour = Color3.fromRGB(110, 150, 255),
        Subclasses = {
            {
                Id = "Soulwarden",
                Name = "Soulwarden",
                Unlock = "Beat the Barrow King",
                Colour = Color3.fromRGB(78, 190, 214)
            }
        },
        Actions = {
            ArcaneBolt = {
                LevelRequired = 0,
                Order = 1
            },
            FrostLance = {
                LevelRequired = 0,
                Order = 2
            },
            ArcaneBarrier = {
                LevelRequired = 2,
                Order = 3
            },
            ManaSiphon = {
                LevelRequired = 2,
                Order = 4
            },
            Blizzard = {
                LevelRequired = 4,
                Order = 5
            },
            ArcaneCataclysm = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            Spellward = {
                LevelRequired = 0,
                Order = 1
            },
            Overcharging = {
                LevelRequired = 0,
                Order = 2
            },
            ArcaneAttunement = {
                LevelRequired = 3,
                Order = 3
            }
        },
        StatBonuses = {
            MaxMana = 15,
            ManaRegen = 20
        }
    },
    Brawler = {
        Order = 4,
        Role = "Striker",
        WeaponName = "Fists",
        Attributes = "Strength",
        Icon = "rbxassetid://117516116853214",
        Glyph = "rbxassetid://126336464098039",
        Description = "Fights with bare fists and quick feet. Trades blows to build Momentum, slips an enemy\'s swing to hit straight back, then cashes it all in on one crushing blow.",
        Weapon = "Fists",
        Colour = Color3.fromRGB(240, 160, 60),
        Subclasses = {
            {
                Id = "Devourer",
                Name = "Devourer",
                Unlock = "Beat the Ember-Eater",
                Colour = Color3.fromRGB(162, 232, 60)
            }
        },
        Actions = {
            Jab = {
                LevelRequired = 0,
                Order = 1
            },
            Haymaker = {
                LevelRequired = 0,
                Order = 2
            },
            Uppercut = {
                LevelRequired = 2,
                Order = 3
            },
            SlipCounter = {
                LevelRequired = 2,
                Order = 4
            },
            GroundPound = {
                LevelRequired = 4,
                Order = 5
            },
            Limitbreaker = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            Momentum = {
                LevelRequired = 0,
                Order = 1
            },
            ShakeItOff = {
                LevelRequired = 3,
                Order = 2
            }
        },
        StatBonuses = {
            MaxHealth = 2,
            CritChance = 2
        }
    },
    Priest = {
        Order = 5,
        Role = "Mender",
        WeaponName = "Tome",
        Attributes = "Faith",
        Icon = "rbxassetid://115786897694087",
        Glyph = "rbxassetid://76831919448684",
        Description = "Reads from a holy tome on the back line. Heals, blesses and cleanses the party, and turns between Mercy and Wrath so every spell does double duty: holy light that mends allies, and heals that strike back.",
        Weapon = "Holy Tome",
        Colour = Color3.fromRGB(245, 222, 150),
        Subclasses = {
            {
                Id = "Paladin",
                Name = "Paladin",
                Unlock = "Beat the Knell in the Saintsmire",
                Colour = Color3.fromRGB(226, 178, 84)
            }
        },
        Actions = {
            Smite = {
                LevelRequired = 0,
                Order = 1
            },
            Mend = {
                LevelRequired = 0,
                Order = 2
            },
            Bless = {
                LevelRequired = 2,
                Order = 3
            },
            Condemn = {
                LevelRequired = 2,
                Order = 4
            },
            CondemnMercy = {
                LevelRequired = 2,
                Order = 4
            },
            CondemnWrath = {
                LevelRequired = 2,
                Order = 4
            },
            Radiance = {
                LevelRequired = 4,
                Order = 5
            },
            Dawnbreak = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            MercyAndWrath = {
                LevelRequired = 0,
                Order = 1
            },
            Afterglow = {
                LevelRequired = 3,
                Order = 2
            }
        },
        StatBonuses = {
            MaxMana = 10,
            ManaRegen = 15
        }
    },
    Ranger = {
        Order = 6,
        Role = "Marksman",
        WeaponName = "Bow",
        Attributes = "Dexterity",
        Icon = "rbxassetid://82628655761404",
        Glyph = "rbxassetid://110438731158988",
        Description = "Looses arrows from the back line. Every shot Marks its prey so the whole party hits harder, then the Ranger cashes the Marks in on an Aimed Shot or holds them for a Headshot.",
        Weapon = "Hunting Bow",
        Colour = Color3.fromRGB(164, 204, 104),
        Subclasses = {
            {
                Id = "Stormslinger",
                Name = "Stormslinger",
                Unlock = "Beat the Stormslinger on the Stormbreak spire",
                Colour = Color3.fromRGB(255, 226, 74)
            }
        },
        Actions = {
            QuickShot = {
                LevelRequired = 0,
                Order = 1
            },
            AimedShot = {
                LevelRequired = 0,
                Order = 2
            },
            FallBack = {
                LevelRequired = 2,
                Order = 3
            },
            BearTrap = {
                LevelRequired = 2,
                Order = 4
            },
            ArrowRain = {
                LevelRequired = 4,
                Order = 5
            },
            MarkedForDeath = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            MarkedPrey = {
                LevelRequired = 0,
                Order = 1
            },
            SteadyAim = {
                LevelRequired = 3,
                Order = 2
            },
            Quiver = {
                LevelRequired = 0,
                Order = 3
            }
        },
        StatBonuses = {
            MaxHealth = 4,
            CritChance = 3,
            InitiativeBonus = 10
        }
    },
    Berserker = {
        Order = 7,
        Parent = "Warrior",
        Role = "Ravager",
        WeaponName = "Greatsword",
        Attributes = "Strength / Constitution",
        Icon = "rbxassetid://101172144477873",
        Glyph = "rbxassetid://93765786217060",
        Description = "Trades the sword for a two-handed greatsword and fights on Rage, built from the hits it lands and the health it loses, then spent on heavy blows.",
        Weapon = "Iron Greatsword",
        Colour = Color3.fromRGB(176, 34, 52),
        Actions = {
            Hew = {
                LevelRequired = 0,
                Order = 1
            },
            RecklessSwing = {
                LevelRequired = 0,
                Order = 2
            },
            Bloodthirst = {
                LevelRequired = 2,
                Order = 3
            },
            Bloodrage = {
                LevelRequired = 2,
                Order = 4
            },
            Earthsplitter = {
                LevelRequired = 4,
                Order = 5
            },
            Wrathfall = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            Rage = {
                LevelRequired = 0,
                Order = 1
            },
            BoilingOver = {
                LevelRequired = 3,
                Order = 2
            }
        },
        StatBonuses = {
            MaxHealth = 4,
            BlockChance = -5
        }
    },
    Stormslinger = {
        Order = 12,
        Parent = "Ranger",
        Role = "Skirmisher",
        WeaponName = "Flintlocks",
        Attributes = "Dexterity / Intelligence",
        Icon = "rbxassetid://100372484859915",
        Glyph = "rbxassetid://140639801774790",
        Description = "A gunslinger who never stands still. Every new move and every new target builds Discharge, pulling your next turn forward, but an empty cylinder forces a reload that throws it all away.",
        Weapon = "Twin Flintlocks",
        Colour = Color3.fromRGB(255, 226, 74),
        Animations = {
            Idle = "StormslingerIdle"
        },
        Actions = {
            TwinShot = {
                LevelRequired = 0,
                Order = 1
            },
            LiveWire = {
                LevelRequired = 0,
                Order = 2
            },
            ArcRound = {
                LevelRequired = 2,
                Order = 3
            },
            FanTheHammer = {
                LevelRequired = 2,
                Order = 4
            },
            Thunderclap = {
                LevelRequired = 4,
                Order = 5
            },
            Stormbringer = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            Discharge = {
                LevelRequired = 0,
                Order = 1
            },
            HairTrigger = {
                LevelRequired = 3,
                Order = 2
            }
        },
        StatBonuses = {
            MaxHealth = 2,
            InitiativeBonus = 5
        }
    },
    Soulwarden = {
        Order = 9,
        Parent = "Wizard",
        Role = "Soulkeeper",
        WeaponName = "Lantern",
        Attributes = "Intelligence",
        Icon = "rbxassetid://108326754731594",
        Glyph = "rbxassetid://125237978530541",
        Description = "Keeps the dead instead of the arcane. Your bound dead fight at your command, your lantern chains what it strikes, and every soul you reap feeds it.",
        Weapon = "Soul Lantern",
        Colour = Color3.fromRGB(78, 190, 214),
        Actions = {
            LanternLash = {
                LevelRequired = 0,
                Order = 1
            },
            GhastlyArmament = {
                LevelRequired = 0,
                Order = 2
            },
            Invoke = {
                LevelRequired = 0,
                Order = 3
            },
            InvokeKnight = {
                LevelRequired = 0,
                Order = 3
            },
            InvokeMarksman = {
                LevelRequired = 0,
                Order = 3
            },
            InvokeBoth = {
                LevelRequired = 0,
                Order = 3
            },
            Empower = {
                LevelRequired = 2,
                Order = 4
            },
            EmpowerGreatsword = {
                LevelRequired = 2,
                Order = 4
            },
            EmpowerBulwark = {
                LevelRequired = 2,
                Order = 4
            },
            EmpowerHeavyBow = {
                LevelRequired = 2,
                Order = 4
            },
            EmpowerTrapper = {
                LevelRequired = 2,
                Order = 4
            },
            Unburden = {
                LevelRequired = 2,
                Order = 5
            },
            UnburdenRend = {
                LevelRequired = 2,
                Order = 5
            },
            UnburdenRelease = {
                LevelRequired = 2,
                Order = 5
            },
            SoulImbue = {
                LevelRequired = 4,
                Order = 6
            },
            GraveUnion = {
                LevelRequired = 5,
                Order = 7
            },
            GraveUnionColossus = {
                LevelRequired = 5,
                Order = 7
            },
            GraveUnionReaper = {
                LevelRequired = 5,
                Order = 7
            },
            GraveUnionWeaver = {
                LevelRequired = 5,
                Order = 7
            },
            InvokeMega = {
                LevelRequired = 5,
                Order = 7
            },
            EmpowerMega = {
                LevelRequired = 5,
                Order = 7
            },
            EmpowerMegaTwin = {
                LevelRequired = 5,
                Order = 7
            }
        },
        Passives = {
            SoulSiphon = {
                LevelRequired = 0,
                Order = 1
            },
            SoulChains = {
                LevelRequired = 0,
                Order = 2
            },
            BoundDead = {
                LevelRequired = 0,
                Order = 3
            }
        },
        StatBonuses = {
            MaxHealth = -12,
            MaxMana = 30
        }
    },
    Devourer = {
        Order = 10,
        Parent = "Brawler",
        Role = "Frontline",
        WeaponName = "Fists",
        Attributes = "Strength / Faith",
        Icon = "rbxassetid://77663582925520",
        Glyph = "rbxassetid://89795764732732",
        Description = "A pit fighter whose fists never stopped burning. Brands enemies with green Witchburn, then devours every stack at once to heal. In Hexflame it burns itself for more damage.",
        Weapon = "Fists",
        SharesGear = "ExceptArmor",
        Animations = {
            Idle = "DevourerIdle"
        },
        Colour = Color3.fromRGB(162, 232, 60),
        Actions = {
            HexJab = {
                LevelRequired = 0,
                Order = 1
            },
            DevourTheFlame = {
                LevelRequired = 0,
                Order = 2
            },
            Witchbrand = {
                LevelRequired = 2,
                Order = 3
            },
            Kindle = {
                LevelRequired = 2,
                Order = 4
            },
            PyreSweep = {
                LevelRequired = 4,
                Order = 5
            },
            Hexflame = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            Witchburn = {
                LevelRequired = 0,
                Order = 1
            },
            EmberHunger = {
                LevelRequired = 3,
                Order = 2
            }
        },
        StatBonuses = {
            MaxHealth = 3,
            CritChance = 2
        }
    },
    Paladin = {
        Order = 11,
        Parent = "Priest",
        Role = "Templar",
        WeaponName = "Longsword",
        Attributes = "Strength / Faith",
        Icon = "rbxassetid://140414674158250",
        Glyph = "rbxassetid://72371045611916",
        Description = "A holy knight with a two-handed longsword. Swears oaths over allies, rebukes enemies, and turns between Aegis, where it holds firm, and Zeal, where it strikes with holy fire.",
        Weapon = "Iron Longsword",
        Animations = {
            Idle = "PaladinIdle"
        },
        Colour = Color3.fromRGB(226, 178, 84),
        Actions = {
            HallowedCut = {
                LevelRequired = 0,
                Order = 1
            },
            OathOfArms = {
                LevelRequired = 0,
                Order = 2
            },
            SmitingBlow = {
                LevelRequired = 2,
                Order = 3
            },
            Rebuke = {
                LevelRequired = 2,
                Order = 4
            },
            Consecrate = {
                LevelRequired = 4,
                Order = 5
            },
            FinalJudgement = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            AegisAndZeal = {
                LevelRequired = 0,
                Order = 1
            },
            Tempered = {
                LevelRequired = 3,
                Order = 2
            }
        },
        StatBonuses = {
            MaxHealth = 3,
            BlockChance = 2,
            MaxMana = 5
        }
    },
    Mistwalker = {
        Order = 13,
        Parent = "Rogue",
        Role = "Skirmisher",
        WeaponName = "Rapier",
        Attributes = "Dexterity",
        Icon = "rbxassetid://130760100501673",
        Glyph = "rbxassetid://74978856393056",
        Description = "A rapier duelist who wins by not being hit. Every dodge and thrust thickens a mist that guards the whole party, and Enshrouded slips you out of reach before the big blow lands.",
        Weapon = "Rapier",
        Animations = {
            Idle = "MistwalkerIdle",
            Lunge = "MistLunge",
            Block = "MistBlock"
        },
        Colour = Color3.fromRGB(206, 198, 232),
        Actions = {
            Lunge = {
                LevelRequired = 0,
                Order = 1
            },
            Riposte = {
                LevelRequired = 0,
                Order = 2
            },
            Flick = {
                LevelRequired = 2,
                Order = 3
            },
            Flicker = {
                LevelRequired = 2,
                Order = 3
            },
            Mistflicker = {
                LevelRequired = 2,
                Order = 3
            },
            Haunt = {
                LevelRequired = 2,
                Order = 4
            },
            Shroud = {
                LevelRequired = 4,
                Order = 5
            },
            Enshrouded = {
                LevelRequired = 4,
                Order = 5
            },
            Shrouding = {
                LevelRequired = 4,
                Order = 5
            },
            PaleRequiem = {
                LevelRequired = 5,
                Order = 6
            }
        },
        Passives = {
            Mist = {
                LevelRequired = 0,
                Order = 1
            },
            Fogborn = {
                LevelRequired = 0,
                Order = 2
            },
            DewPoint = {
                LevelRequired = 3,
                Order = 3
            }
        },
        StatBonuses = {
            MaxHealth = -3,
            DodgeChance = 5,
            CritChance = 2
        }
    }
};
-- Decompiled with Potassium's decompiler.

local u1 = {
    Stormglass = {
        Name = "Stormglass",
        Pieces = { "Stormglass Coat", "Stormglass Stetson" },
        Bonuses = {
            [2] = {
                Passive = "GatheringStorm",
                Stats = {
                    MagicDamage = 3
                }
            }
        }
    },
    Courier = {
        Name = "Courier\'s",
        Pieces = { "Courier\'s Duster", "Courier\'s Last Round", "Courier\'s Stetson" },
        Bonuses = {
            [2] = {
                Passive = "DeadMansRound"
            },
            [3] = {
                Passive = "SetCourierShot",
                Stats = {
                    InitiativeBonus = 5
                }
            }
        }
    },
    Ironbound = {
        Name = "Ironbound",
        Pieces = { "Ironbound Plate", "Iron Helmet" },
        Bonuses = {
            [2] = {
                Passive = "SetIronbound"
            }
        }
    },
    Bearhide = {
        Name = "Bearhide",
        Pieces = { "Grizzled Bearhide", "Bearhide Hood" },
        Bonuses = {
            [2] = {
                Passive = "SetBearhide"
            }
        }
    },
    SiltShell = {
        Name = "Silt-Shell",
        Pieces = { "Silt-Shell Cuirass", "Silt-Shell Helm" },
        Bonuses = {
            [2] = {
                Passive = "SetSiltShell"
            }
        }
    },
    Wyrmscale = {
        Name = "Wyrmscale",
        Pieces = { "Wyrmscale Brigandine", "Wyrmscale Coif" },
        Bonuses = {
            [2] = {
                Passive = "SetWyrmscale"
            }
        }
    },
    Wolfskin = {
        Name = "Wolfskin",
        Pieces = { "Alpha Wolfskin", "Wolfskin Hood" },
        Bonuses = {
            [2] = {
                Passive = "SetWolfskin"
            }
        }
    },
    Bloodsworn = {
        Name = "Bloodsworn",
        Pieces = { "Bloodsworn Hauberk", "Bloodsworn Helm" },
        Bonuses = {
            [2] = {
                Passive = "SetBloodsworn"
            }
        }
    },
    Gloomhook = {
        Name = "Gloomhook",
        Pieces = { "Gloomhook Pelt", "Gloomhook Skullcap" },
        Bonuses = {
            [2] = {
                Passive = "SetGloomhook"
            }
        }
    },
    Veinheart = {
        Name = "Veinheart",
        Pieces = { "Veinheart Mail", "Veinheart Greathelm" },
        Bonuses = {
            [2] = {
                Passive = "SetVeinheart"
            }
        }
    },
    PitFighter = {
        Name = "Pit Fighter\'s",
        Pieces = { "Pit Fighter\'s Garb", "Fanged Headwrap" },
        Bonuses = {
            [2] = {
                Passive = "SetPitFighter"
            }
        }
    },
    Tuskbreaker = {
        Name = "Tuskbreaker",
        Pieces = { "Tuskbreaker Garb", "Ironjaw Headguard" },
        Bonuses = {
            [2] = {
                Passive = "SetTuskbreaker"
            }
        }
    },
    Crayclaw = {
        Name = "Crayclaw",
        Pieces = { "Crayclaw Harness", "Crayclaw Visor" },
        Bonuses = {
            [2] = {
                Passive = "SetCrayclaw"
            }
        }
    },
    Lampglass = {
        Name = "Lampglass",
        Pieces = { "Lampglass Wraps", "Lampglass Headband" },
        Bonuses = {
            [2] = {
                Passive = "SetLampglass"
            }
        }
    },
    Cutthroat = {
        Name = "Cutthroat\'s",
        Pieces = { "Cutthroat\'s Leathers", "Bloodletter\'s Mask" },
        Bonuses = {
            [2] = {
                Passive = "SetCutthroat"
            }
        }
    },
    Nightshade = {
        Name = "Nightshade",
        Pieces = { "Nightshade Leathers", "Silk Cowl" },
        Bonuses = {
            [2] = {
                Passive = "SetNightshade"
            }
        }
    },
    Gloamweave = {
        Name = "Gloamweave",
        Pieces = { "Gloamweave Garb", "Gloamweave Cowl" },
        Bonuses = {
            [2] = {
                Passive = "SetGloamweave"
            }
        }
    },
    Leechfang = {
        Name = "Leechfang",
        Pieces = { "Leechfang Vest", "Leechfang Mask" },
        Bonuses = {
            [2] = {
                Passive = "SetLeechfang"
            }
        }
    },
    Falconer = {
        Name = "Falconer\'s",
        Pieces = { "Falconer\'s Leathers", "Hawkeye Hood" },
        Bonuses = {
            [2] = {
                Passive = "SetFalconer"
            }
        }
    },
    Silkstalker = {
        Name = "Silkstalker",
        Pieces = { "Silkstalker Leathers", "Stalker\'s Mask" },
        Bonuses = {
            [2] = {
                Passive = "SetSilkstalker"
            }
        }
    },
    Lurelight = {
        Name = "Lurelight",
        Pieces = { "Lurelight Jerkin", "Lurelight Cap" },
        Bonuses = {
            [2] = {
                Passive = "SetLurelight",
                Stats = {
                    InitiativeBonus = 5
                }
            }
        }
    },
    Murkskin = {
        Name = "Murkskin",
        Pieces = { "Murkskin Jerkin", "Murkskin Mask" },
        Bonuses = {
            [2] = {
                Passive = "SetMurkskin"
            }
        }
    },
    Feywoven = {
        Name = "Feywoven",
        Pieces = { "Feywoven Robes", "Hedge-Mage\'s Hat" },
        Bonuses = {
            [2] = {
                Passive = "SetFeywoven"
            }
        }
    },
    Rimeward = {
        Name = "Rimeward",
        Pieces = { "Rimeward Robes", "Rimeward Circlet" },
        Bonuses = {
            [2] = {
                Passive = "SetRimeward"
            }
        }
    },
    Stillwater = {
        Name = "Stillwater",
        Pieces = { "Stillwater Raiment", "Stillwater Diadem" },
        Bonuses = {
            [2] = {
                Passive = "SetStillwater"
            }
        }
    },
    Veinfrost = {
        Name = "Veinfrost",
        Pieces = { "Veinfrost Shroud", "Veinfrost Crown" },
        Bonuses = {
            [2] = {
                Passive = "SetVeinfrost"
            }
        }
    },
    Lightkeeper = {
        Name = "Lightkeeper\'s",
        Pieces = { "Lightkeeper\'s Vestments", "Lightkeeper\'s Cowl" },
        Bonuses = {
            [2] = {
                Passive = "SetLightkeeper"
            }
        }
    },
    Inquisitor = {
        Name = "Inquisitor\'s",
        Pieces = { "Inquisitor\'s Coat", "Inquisitor\'s Hood" },
        Bonuses = {
            [2] = {
                Passive = "SetInquisitor"
            }
        }
    },
    Bonebinder = {
        Name = "Bonebinder\'s",
        Pieces = { "Bonebinder\'s Cassock", "Bonebinder\'s Mitre" },
        Bonuses = {
            [2] = {
                Passive = "SetBonebinder"
            }
        }
    },
    Lampbearer = {
        Name = "Lampbearer\'s",
        Pieces = { "Lampbearer\'s Surplice", "Lampbearer\'s Veil" },
        Bonuses = {
            [2] = {
                Passive = "SetLampbearer"
            }
        }
    },
    Dawnwarden = {
        Name = "Dawnwarden",
        Pieces = { "Dawnwarden Plate", "Dawnwarden Helm" },
        Bonuses = {
            [2] = {
                Passive = "SetDawnwarden"
            }
        }
    },
    Zealot = {
        Name = "Zealot\'s",
        Pieces = { "Zealot\'s Tabard", "Zealot\'s Coif" },
        Bonuses = {
            [2] = {
                Passive = "SetZealot"
            }
        }
    },
    Gravecaller = {
        Name = "Gravecaller\'s",
        Pieces = { "Gravecaller\'s Robes", "Gravecaller\'s Cowl" },
        Bonuses = {
            [2] = {
                Passive = "SetGravecaller"
            }
        }
    },
    Threadbound = {
        Name = "Threadbound",
        Pieces = { "Threadbound Shroud", "Thread-Warden\'s Hood" },
        Bonuses = {
            [2] = {
                Passive = "SetThreadbound"
            }
        }
    },
    Hexbrand = {
        Name = "Hexbrand",
        Pieces = { "Hexbrand Garb", "Hexbrand Hood" },
        Bonuses = {
            [2] = {
                Passive = "SetHexbrand"
            }
        }
    },
    Pyrebound = {
        Name = "Pyrebound",
        Pieces = { "Pyrebound Wraps", "Pyrebound Cowl" },
        Bonuses = {
            [2] = {
                Passive = "SetPyrebound"
            }
        }
    },
    Fogweave = {
        Name = "Fogweave",
        Pieces = { "Fogweave Doublet", "Fogweave Hood" },
        Bonuses = {
            [2] = {
                Passive = "SetFogweave"
            }
        }
    },
    Duelist = {
        Name = "Duelist\'s",
        Pieces = { "Duelist\'s Coat", "Duelist\'s Hat" },
        Bonuses = {
            [2] = {
                Passive = "SetDuelist"
            }
        }
    },
    Mirewraith = {
        Name = "Mirewraith",
        Pieces = { "Mirewraith Shroud", "Mirewraith Veil" },
        Bonuses = {
            [2] = {
                Passive = "SetMirewraith"
            }
        }
    },
    SiltDuelist = {
        Name = "Silt-Duelist\'s",
        Pieces = { "Silt-Duelist\'s Jack", "Silt-Duelist\'s Cap" },
        Bonuses = {
            [2] = {
                Passive = "SetSiltDuelist"
            }
        }
    },
    SunkenAegis = {
        Name = "Sunken Aegis",
        Pieces = { "Sunken Aegis Plate", "Sunken Aegis Helm" },
        Bonuses = {
            [2] = {
                Passive = "SetSunkenAegis"
            }
        }
    },
    Lamplit = {
        Name = "Lamplit",
        Pieces = { "Lamplit Tabard", "Lamplit Coif" },
        Bonuses = {
            [2] = {
                Passive = "SetLamplit"
            }
        }
    },
    Mourner = {
        Name = "Mourner\'s",
        Pieces = { "Mourner\'s Cerements", "Mourner\'s Hood" },
        Bonuses = {
            [2] = {
                Passive = "SetMourner"
            }
        }
    },
    Deepbound = {
        Name = "Deepbound",
        Pieces = { "Deepbound Wraps", "Deepbound Cowl" },
        Bonuses = {
            [2] = {
                Passive = "SetDeepbound"
            }
        }
    },
    Embersoaked = {
        Name = "Embersoaked",
        Pieces = { "Embersoaked Harness", "Embersoaked Hood" },
        Bonuses = {
            [2] = {
                Passive = "SetEmbersoaked"
            }
        }
    },
    Ashveil = {
        Name = "Ashveil",
        Pieces = { "Ashveil Wraps", "Ashveil Headwrap" },
        Bonuses = {
            [2] = {
                Passive = "SetAshveil"
            }
        }
    },
    Thunderwick = {
        Name = "Thunderwick",
        Pieces = { "Thunderwick Coat", "Thunderwick Hat" },
        Bonuses = {
            [2] = {
                Passive = "SetThunderwick"
            }
        }
    },
    GrizzlesHoard = {
        Name = "Grizzle\'s Hoard",
        Pieces = { "Grizzle\'s Fang Necklace", "Bearhide Mantle", "Pelt-Wrapped Boots" },
        Bonuses = {
            [2] = {
                Stats = {
                    MaxHealth = 6
                }
            },
            [3] = {
                Passive = "SetHibernate"
            }
        }
    },
    MoonlitPack = {
        Name = "Moonlit Pack",
        Pieces = { "Alphafang", "Packleader\'s Cloak", "Hunter\'s Tooth" },
        Bonuses = {
            [2] = {
                Stats = {
                    CritChance = 3
                }
            },
            [3] = {
                Passive = "SetPackHunt"
            }
        }
    },
    Deepwalker = {
        Name = "Deepwalker",
        Pieces = { "Delver\'s Lamp", "Delver\'s Treads", "Rootbound Belt", "Crayback Shell Cloak" },
        Bonuses = {
            [2] = {
                Stats = {
                    InitiativeBonus = 5
                }
            },
            [3] = {
                Passive = "SetDeepwalkerTread"
            },
            [4] = {
                Passive = "SetSecondBreath"
            }
        }
    }
};

function u1.GetSet(p2) -- Line: 408
    -- upvalues: u1 (copy)
    for i, v in pairs(u1) do
        if type(v) == "table" and (v.Pieces and table.find(v.Pieces, p2)) then
            return i, v;
        end;
    end;
end;

return u1;
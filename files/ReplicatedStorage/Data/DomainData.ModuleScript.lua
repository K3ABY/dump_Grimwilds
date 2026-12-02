-- Decompiled with Potassium's decompiler.

local v1 = {
    Kinds = {
        Volley = {
            Name = "Archers on the Wall",
            Tag = "ARCHERS",
            Text = "Archers line the palisade. Whoever they mark is shot next round.",
            Boss = "Bandit Chief",
            Move = "ChiefArchersOnTheWall",
            Every = 2,
            SoloEvery = 3,
            Damage = 3,
            MarkSound = "AimGlint",
            Colour = Color3.fromRGB(226, 150, 96),
            Grade = {
                Saturation = -0.05,
                Contrast = 0.06,
                Brightness = -0.02,
                TintColor = Color3.fromRGB(255, 232, 210)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 4,
                    Rise = 0.25,
                    LightEmission = 1,
                    Color = Color3.fromRGB(255, 160, 90),
                    Size = { 0.06, 0.14 },
                    Transparency = { 0.35, 0.2, 1 },
                    Lifetime = { 3, 5 },
                    Speed = { 0.2, 0.6 }
                }
            }
        },
        Bolts = {
            Name = "Bolts from the Rampart",
            Tag = "RAMPART",
            Text = "Crossbowmen on the balcony take aim at a hero. The bolt lands next round. Guard to block it.",
            Boss = "Vane the Red",
            Move = "VaneBoltsFromTheRampart",
            Every = 2,
            SoloEvery = 2,
            Damage = 5,
            MarkSound = "AimGlint",
            Colour = Color3.fromRGB(236, 72, 54),
            Grade = {
                Saturation = -0.05,
                Contrast = 0.06,
                Brightness = -0.02,
                TintColor = Color3.fromRGB(255, 230, 214)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 3,
                    Rise = 0.25,
                    LightEmission = 1,
                    Color = Color3.fromRGB(255, 120, 90),
                    Size = { 0.06, 0.13 },
                    Transparency = { 0.35, 0.2, 1 },
                    Lifetime = { 3, 5 },
                    Speed = { 0.2, 0.6 }
                }
            }
        },
        Moon = {
            Name = "Moonhowl",
            Tag = "MOONHOWL",
            Text = "The Dire Wolf howls the moon up. Every wolf is Moonmad.",
            Boss = "Dire Wolf",
            Move = "DireWolfMoonhowl",
            Percent = 20,
            Colour = Color3.fromRGB(176, 196, 255),
            Grade = {
                Saturation = -0.18,
                Contrast = 0.06,
                Brightness = -0.02,
                TintColor = Color3.fromRGB(196, 210, 255)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 5,
                    Rise = -0.08,
                    LightEmission = 1,
                    Color = Color3.fromRGB(205, 220, 255),
                    Size = { 0.08, 0.18 },
                    Transparency = { 0.3, 0.1, 1 },
                    Lifetime = { 4, 7 },
                    Speed = { 0.1, 0.4 }
                }
            }
        },
        Hives = {
            Name = "Shake the Hives",
            Tag = "HIVES",
            Text = "Hives hang loose overhead. Whoever is marked gets one on the head next round.",
            Boss = "Old Grizzle",
            Move = "GrizzleShakeTheHives",
            Every = 2,
            Damage = 2,
            PoisonLength = 3,
            HoneyLength = 4,
            HoneyHeal = 35,
            MarkSound = "BeeSting",
            Colour = Color3.fromRGB(240, 186, 80),
            Grade = {
                Saturation = 0.04,
                Contrast = 0.04,
                Brightness = 0,
                TintColor = Color3.fromRGB(255, 238, 200)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 6,
                    Rise = 0,
                    LightEmission = 0.4,
                    Color = Color3.fromRGB(255, 200, 90),
                    Size = { 0.05, 0.1 },
                    Transparency = { 0.3, 0.15, 1 },
                    Lifetime = { 3, 5 },
                    Speed = { 0.4, 1.2 }
                }
            }
        },
        Bramble = {
            Name = "Bramblewild",
            Tag = "BRAMBLEWILD",
            Text = "Brambles creep across the ground. Witchfire sets them alight.",
            Boss = "Wickermother",
            Move = "WickerBramblewild",
            Every = 2,
            Length = 3,
            Dodge = 15,
            Block = 15,
            BleedLength = 2,
            FlameLength = 3,
            MarkSound = "ThornPrick",
            Colour = Color3.fromRGB(168, 222, 128),
            Igniters = {
                Witchfire = true,
                WickerLash = true
            },
            Grade = {
                Saturation = -0.12,
                Contrast = 0.08,
                Brightness = -0.03,
                TintColor = Color3.fromRGB(226, 244, 214)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 6,
                    Rise = 0.12,
                    LightEmission = 0.8,
                    Color = Color3.fromRGB(168, 230, 120),
                    Size = { 0.06, 0.14 },
                    Transparency = { 0.3, 0.15, 1 },
                    Lifetime = { 4, 7 },
                    Speed = { 0.1, 0.4 }
                }
            }
        },
        Brood = {
            Name = "Brood Ceiling",
            Tag = "BROOD",
            Text = "Silk hangs from above. Webs drop on whoever is marked, and the brood comes down with them.",
            Boss = "Mother Spider",
            Move = "MotherBroodCeiling",
            Every = 2,
            WebLength = 3,
            MaxBrood = 2,
            SoloMaxBrood = 0,
            Summon = "Spiderling",
            MarkSound = "WickerPull",
            Colour = Color3.fromRGB(214, 210, 196),
            Grade = {
                Saturation = -0.22,
                Contrast = 0.05,
                Brightness = -0.02,
                TintColor = Color3.fromRGB(232, 232, 236)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 4,
                    Rise = -0.1,
                    LightEmission = 0.3,
                    Color = Color3.fromRGB(236, 232, 220),
                    Size = { 0.05, 0.1 },
                    Transparency = { 0.4, 0.25, 1 },
                    Lifetime = { 5, 8 },
                    Speed = { 0.1, 0.3 }
                }
            }
        },
        Grove = {
            Name = "The Grove Wakes",
            Tag = "GROVE",
            Text = "The grove answers its king. Roots grip whoever is marked, and the stags come.",
            Boss = "Hollow Monarch",
            Move = "MonarchGroveWakes",
            Every = 2,
            RootLength = 3,
            StagEvery = 4,
            Summon = "Hollowed Stag",
            MarkSound = "GroveTear",
            Colour = Color3.fromRGB(186, 170, 208),
            Grade = {
                Saturation = -0.1,
                Contrast = 0.06,
                Brightness = -0.02,
                TintColor = Color3.fromRGB(232, 226, 246)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 5,
                    Rise = 0.1,
                    LightEmission = 0.8,
                    Color = Color3.fromRGB(196, 176, 236),
                    Size = { 0.07, 0.16 },
                    Transparency = { 0.3, 0.15, 1 },
                    Lifetime = { 5, 8 },
                    Speed = { 0.1, 0.35 }
                },
                {
                    Texture = "rbxassetid://104048734112598",
                    Rate = 2,
                    Rise = 0.02,
                    LightEmission = 0,
                    Color = Color3.fromRGB(96, 90, 120),
                    Size = { 9, 14 },
                    Transparency = { 0.93, 0.88, 1 },
                    Lifetime = { 8, 12 },
                    Speed = { 0.3, 0.8 }
                }
            }
        },
        Toll = {
            Name = "Toll Due",
            Tag = "TOLL",
            Text = "The troll wants paying. Whoever it marks must hit it before the toll comes due.",
            Boss = "Bridge Troll",
            Move = "BridgeTrollTollDue",
            Every = 2,
            SoloEvery = 3,
            FirstDelay = 2,
            Gold = 15,
            HealPercent = 5,
            Damage = 2,
            MarkSound = "TollMark",
            Colour = Color3.fromRGB(236, 204, 120),
            Grade = {
                Saturation = -0.04,
                Contrast = 0.05,
                Brightness = -0.01,
                TintColor = Color3.fromRGB(255, 242, 220)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 3,
                    Rise = 0.15,
                    LightEmission = 1,
                    Color = Color3.fromRGB(255, 214, 120),
                    Size = { 0.05, 0.11 },
                    Transparency = { 0.4, 0.2, 1 },
                    Lifetime = { 3, 5 },
                    Speed = { 0.1, 0.4 }
                }
            }
        },
        Shoring = {
            Name = "Old Shoring",
            Tag = "SHORING",
            Text = "The delvers\' shoring is rotten. Timbers come down on whoever is marked. Guard to step clear.",
            Boss = "The Rootbound Foreman",
            Move = "ForemanOldShoring",
            Every = 2,
            SoloEvery = 3,
            Percent = 20,
            DelverPercent = 40,
            MarkSound = "CaveRumble",
            Colour = Color3.fromRGB(226, 188, 128),
            Grade = {
                Saturation = -0.06,
                Contrast = 0.06,
                Brightness = -0.02,
                TintColor = Color3.fromRGB(255, 240, 218)
            },
            Particles = {
                {
                    Texture = "rbxassetid://104048734112598",
                    Rate = 3,
                    Rise = -0.12,
                    LightEmission = 0,
                    Color = Color3.fromRGB(176, 160, 136),
                    Size = { 0.4, 0.9 },
                    Transparency = { 0.75, 0.6, 1 },
                    Lifetime = { 4, 6 },
                    Speed = { 0.05, 0.2 }
                }
            }
        },
        Larder = {
            Name = "Strung Larder",
            Tag = "LARDER",
            Text = "Thralls hang from every chain. Whoever is marked has one dropped on them, and it gets up.",
            Boss = "HexMaw",
            Move = "HexMawStrungLarder",
            Every = 2,
            Damage = 2,
            Witchburn = 1,
            MaxSummon = 2,
            SoloMaxSummon = 1,
            Summon = "Strung Thrall",
            MarkSound = "ChainRattle",
            Colour = Color3.fromRGB(115, 255, 40),
            Grade = {
                Saturation = -0.08,
                Contrast = 0.08,
                Brightness = -0.03,
                TintColor = Color3.fromRGB(226, 255, 214)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 4,
                    Rise = 0.12,
                    LightEmission = 0.8,
                    Color = Color3.fromRGB(130, 255, 70),
                    Size = { 0.05, 0.12 },
                    Transparency = { 0.35, 0.2, 1 },
                    Lifetime = { 4, 7 },
                    Speed = { 0.1, 0.4 }
                }
            }
        },
        Deep = {
            Name = "Drip of the Deep",
            Tag = "THE DEEP",
            Text = "Black water gathers in the roots. Whoever is marked is drenched next round.",
            Boss = "Thornseer",
            Move = "ThornseerDrip",
            Every = 2,
            Damage = 2,
            SoakLength = 2,
            MarkSound = "ApplyPoison",
            Colour = Color3.fromRGB(110, 190, 176),
            Grade = {
                Saturation = -0.1,
                Contrast = 0.06,
                Brightness = -0.03,
                TintColor = Color3.fromRGB(220, 242, 236)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 4,
                    Rise = -0.15,
                    LightEmission = 0.6,
                    Color = Color3.fromRGB(140, 230, 206),
                    Size = { 0.05, 0.12 },
                    Transparency = { 0.35, 0.2, 1 },
                    Lifetime = { 4, 6 },
                    Speed = { 0.1, 0.4 }
                },
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 3,
                    Rise = 0.08,
                    LightEmission = 0.4,
                    Color = Color3.fromRGB(170, 210, 110),
                    Size = { 0.04, 0.09 },
                    Transparency = { 0.45, 0.3, 1 },
                    Lifetime = { 5, 8 },
                    Speed = { 0.05, 0.25 }
                }
            }
        },
        Blightwater = {
            Name = "Blightwater",
            Tag = "BLIGHTWATER",
            Text = "Blight drips from its jaws. Whoever is marked is Venomed, and its gaze seeks the Venomed.",
            Boss = "Undercoil",
            Move = "UndercoilBlightwater",
            DreadPassive = "DreadBlightwater",
            Every = 2,
            VenomLength = 3,
            MarkSound = "ApplyPoison",
            Colour = Color3.fromRGB(150, 220, 120),
            Grade = {
                Saturation = -0.08,
                Contrast = 0.06,
                Brightness = -0.03,
                TintColor = Color3.fromRGB(226, 246, 214)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 4,
                    Rise = -0.15,
                    LightEmission = 0.6,
                    Color = Color3.fromRGB(160, 226, 120),
                    Size = { 0.05, 0.12 },
                    Transparency = { 0.35, 0.2, 1 },
                    Lifetime = { 4, 6 },
                    Speed = { 0.1, 0.4 }
                }
            }
        }
    }
};
v1.Kinds.Tithe = {
    Name = "The Tithe Rite",
    Tag = "TITHE",
    Text = "The bowl turns toward whoever has taken the most. Guard before it collects, or pay.",
    Boss = "The Tithe-Keeper",
    Move = "KeeperTitheRite",
    Every = 2,
    SoloEvery = 3,
    FirstDelay = 2,
    Damage = 2.5,
    SoloDamage = 5,
    SoloTithe = 2,
    RefuseStrip = 2,
    FourDamage = 3.5,
    HealPercent = 3,
    MarkSound = "TollMark",
    Colour = Color3.fromRGB(226, 186, 104),
    Grade = {
        Saturation = -0.06,
        Contrast = 0.07,
        Brightness = -0.03,
        TintColor = Color3.fromRGB(246, 232, 255)
    },
    Particles = {
        {
            Texture = "rbxassetid://126550609346300",
            Rate = 3,
            Rise = 0.15,
            LightEmission = 1,
            Color = Color3.fromRGB(236, 200, 120),
            Size = { 0.05, 0.11 },
            Transparency = { 0.4, 0.2, 1 },
            Lifetime = { 3, 5 },
            Speed = { 0.1, 0.4 }
        },
        {
            Texture = "rbxassetid://126550609346300",
            Rate = 3,
            Rise = 0.1,
            LightEmission = 0.8,
            Color = Color3.fromRGB(176, 140, 255),
            Size = { 0.05, 0.1 },
            Transparency = { 0.45, 0.25, 1 },
            Lifetime = { 4, 6 },
            Speed = { 0.1, 0.3 }
        }
    }
};
v1.ByBoss = {};
v1.ByMove = {};

for i, v in pairs(v1.Kinds) do
    v.Key = i;
    v1.ByBoss[v.Boss] = i;
    v1.ByMove[v.Move] = i;
end;

function v1.Targets(p2) -- Line: 248
    return p2 >= 3 and 2 or 1;
end;

return v1;
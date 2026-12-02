-- Decompiled with Potassium's decompiler.

local VowData = require(script.Parent.VowData);
local u1 = {
    Styles = {
        Plain = {
            Colour = Color3.fromRGB(214, 202, 176)
        },
        Gilded = {
            Colour = Color3.fromRGB(255, 205, 120),
            Gradient = { Color3.fromRGB(255, 232, 170), Color3.fromRGB(214, 146, 52) },
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.09,
                Angle = 18,
                Palette = {
                    Color3.fromRGB(214, 146, 52),
                    Color3.fromRGB(240, 182, 84),
                    Color3.fromRGB(255, 222, 146),
                    Color3.fromRGB(255, 242, 204),
                    Color3.fromRGB(255, 222, 146),
                    Color3.fromRGB(240, 182, 84),
                    Color3.fromRGB(214, 146, 52),
                    Color3.fromRGB(214, 146, 52)
                }
            }
        },
        Shimmer = {
            Colour = Color3.fromRGB(255, 214, 140),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.12,
                Marquee = true,
                Palette = { Color3.fromRGB(214, 140, 56), Color3.fromRGB(255, 214, 130), Color3.fromRGB(214, 140, 56) }
            }
        },
        Spotlight = {
            Colour = Color3.fromRGB(255, 210, 120),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.14,
                Angle = 14,
                Marquee = true,
                Palette = {
                    Color3.fromRGB(190, 104, 30),
                    Color3.fromRGB(255, 196, 88),
                    Color3.fromRGB(255, 238, 176),
                    Color3.fromRGB(255, 196, 88)
                },
                Rim = {
                    Cycle = true,
                    Span = 1,
                    Speed = 0.3,
                    Palette = {
                        Color3.fromRGB(40, 20, 6),
                        Color3.fromRGB(40, 20, 6),
                        Color3.fromRGB(40, 20, 6),
                        Color3.fromRGB(40, 20, 6),
                        Color3.fromRGB(176, 104, 28)
                    }
                }
            }
        },
        Finale = {
            Colour = Color3.fromRGB(255, 184, 150),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.1,
                Encore = true,
                Palette = {
                    Color3.fromRGB(255, 206, 120),
                    Color3.fromRGB(255, 156, 132),
                    Color3.fromRGB(255, 232, 186),
                    Color3.fromRGB(255, 156, 132)
                }
            }
        },
        Prism = {
            Colour = Color3.fromRGB(240, 170, 220),
            Effect = {
                Cycle = true,
                Span = 0.8,
                Speed = 0.24,
                Palette = {
                    Color3.fromRGB(255, 206, 110),
                    Color3.fromRGB(255, 124, 156),
                    Color3.fromRGB(184, 128, 255),
                    Color3.fromRGB(104, 218, 255)
                },
                Band = {
                    Width = 0.07,
                    Speed = 0.42,
                    Strength = 0.8,
                    Rest = 0.4,
                    Colour = Color3.fromRGB(255, 255, 255)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.8,
                    Speed = 0.24,
                    Palette = {
                        Color3.fromRGB(70, 34, 10),
                        Color3.fromRGB(72, 16, 40),
                        Color3.fromRGB(44, 24, 84),
                        Color3.fromRGB(14, 50, 72)
                    }
                }
            }
        },
        Supporter = {
            Colour = Color3.fromRGB(240, 186, 96),
            Gradient = { Color3.fromRGB(255, 226, 150), Color3.fromRGB(196, 120, 40) }
        },
        Founder = {
            Colour = Color3.fromRGB(255, 200, 110),
            Effect = {
                Cycle = true,
                Span = 0.5,
                Speed = 0.18,
                Palette = {
                    Color3.fromRGB(232, 140, 40),
                    Color3.fromRGB(255, 214, 120),
                    Color3.fromRGB(255, 246, 210),
                    Color3.fromRGB(255, 214, 120)
                },
                Band = {
                    Width = 0.08,
                    Speed = 0.45,
                    Colour = Color3.fromRGB(255, 255, 240)
                }
            }
        },
        Frost = {
            Colour = Color3.fromRGB(196, 238, 255),
            Font = Font.new("rbxasset://fonts/families/Sarpanch.json", Enum.FontWeight.Heavy),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.12,
                Angle = 10,
                Palette = {
                    Color3.fromRGB(84, 156, 222),
                    Color3.fromRGB(176, 230, 255),
                    Color3.fromRGB(246, 252, 255),
                    Color3.fromRGB(128, 200, 246)
                },
                Band = {
                    Width = 0.06,
                    Speed = 0.4,
                    Strength = 0.9,
                    Rest = 0.6,
                    Colour = Color3.fromRGB(255, 255, 255)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.9,
                    Speed = 0.2,
                    Palette = {
                        Color3.fromRGB(6, 26, 52),
                        Color3.fromRGB(6, 26, 52),
                        Color3.fromRGB(70, 156, 214),
                        Color3.fromRGB(6, 26, 52)
                    }
                }
            }
        },
        Rune = {
            Colour = Color3.fromRGB(150, 228, 255)
        },
        Dread = {
            Colour = Color3.fromRGB(226, 92, 64)
        },
        Pyre = {
            Colour = Color3.fromRGB(255, 136, 64),
            Effect = {
                Angle = 90,
                Flicker = 0.22,
                Speed = 1.6,
                Palette = {
                    Color3.fromRGB(255, 240, 180),
                    Color3.fromRGB(255, 178, 64),
                    Color3.fromRGB(232, 84, 32),
                    Color3.fromRGB(150, 28, 16)
                },
                Rim = {
                    Angle = 90,
                    Flicker = 0.35,
                    Speed = 2.2,
                    Palette = { Color3.fromRGB(110, 34, 8), Color3.fromRGB(48, 10, 4), Color3.fromRGB(20, 4, 2) }
                }
            }
        },
        Abyss = {
            Colour = Color3.fromRGB(120, 220, 230),
            Effect = {
                Cycle = true,
                Span = 0.55,
                Speed = 0.09,
                Angle = -8,
                Palette = {
                    Color3.fromRGB(36, 140, 160),
                    Color3.fromRGB(150, 244, 240),
                    Color3.fromRGB(116, 90, 214),
                    Color3.fromRGB(60, 190, 210)
                },
                Band = {
                    Width = 0.05,
                    Speed = 0.26,
                    Strength = 0.65,
                    Rest = 0.9,
                    Colour = Color3.fromRGB(226, 255, 255)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.7,
                    Speed = 0.12,
                    Palette = {
                        Color3.fromRGB(4, 26, 34),
                        Color3.fromRGB(24, 104, 122),
                        Color3.fromRGB(4, 26, 34),
                        Color3.fromRGB(46, 30, 96)
                    }
                }
            }
        },
        Eclipse = {
            Colour = Color3.fromRGB(255, 120, 90),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.11,
                Angle = 6,
                Palette = {
                    Color3.fromRGB(196, 34, 40),
                    Color3.fromRGB(246, 82, 56),
                    Color3.fromRGB(255, 184, 110),
                    Color3.fromRGB(246, 82, 56)
                },
                Band = {
                    Width = 0.06,
                    Speed = 0.32,
                    Strength = 1,
                    Rest = 0.7,
                    Colour = Color3.fromRGB(255, 250, 232)
                },
                Rim = {
                    Cycle = true,
                    Span = 1,
                    Speed = 0.4,
                    Palette = { Color3.fromRGB(16, 2, 4), Color3.fromRGB(16, 2, 4), Color3.fromRGB(150, 24, 18) }
                }
            }
        },
        Hollow = {
            Colour = Color3.fromRGB(200, 200, 208),
            Font = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Heavy),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.1,
                Angle = 8,
                Palette = {
                    Color3.fromRGB(6, 6, 8),
                    Color3.fromRGB(42, 42, 50),
                    Color3.fromRGB(6, 6, 8),
                    Color3.fromRGB(6, 6, 8),
                    Color3.fromRGB(18, 18, 22)
                },
                Glow = {
                    Transparency = 0.3,
                    Flicker = 0.06,
                    Width = 1.35,
                    Height = 2.4,
                    Colour = Color3.fromRGB(0, 0, 0)
                },
                Rift = {
                    Every = 0.018,
                    Life = 0.85,
                    Swirl = 1.8,
                    Reach = 0.5,
                    Height = 1.05,
                    Length = 0.38,
                    Width = 0.045,
                    Transparency = 0,
                    Surge = 2.5,
                    Palette = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(225, 225, 235), Color3.fromRGB(150, 150, 162) },
                    Wisp = {
                        Every = 0.11,
                        Life = 1.5,
                        Size = 1.7,
                        Transparency = 0.72,
                        Colour = Color3.fromRGB(0, 0, 0)
                    },
                    Halo = {
                        Transparency = 0.8,
                        Width = 1.8,
                        Height = 3.4,
                        Beat = 0.15,
                        Colour = Color3.fromRGB(225, 225, 235)
                    }
                },
                Beat = {
                    Period = 3.4,
                    Gap = 0.6,
                    Rise = 0.3,
                    Fall = 0.6,
                    Second = 0.62,
                    Body = 0.14,
                    Edge = 0.5
                },
                Rim = {
                    Cycle = true,
                    Span = 0.8,
                    Speed = 0.18,
                    Palette = {
                        Color3.fromRGB(150, 150, 160),
                        Color3.fromRGB(232, 232, 238),
                        Color3.fromRGB(150, 150, 160),
                        Color3.fromRGB(96, 96, 106)
                    }
                }
            }
        },
        Sunless = {
            Colour = Color3.fromRGB(226, 222, 214),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.1,
                Angle = 8,
                Palette = {
                    Color3.fromRGB(40, 40, 46),
                    Color3.fromRGB(150, 148, 156),
                    Color3.fromRGB(236, 232, 224),
                    Color3.fromRGB(150, 148, 156)
                },
                Band = {
                    Width = 0.06,
                    Speed = 0.34,
                    Strength = 0.9,
                    Rest = 0.7,
                    Colour = Color3.fromRGB(255, 255, 255)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.9,
                    Speed = 0.2,
                    Palette = {
                        Color3.fromRGB(8, 8, 10),
                        Color3.fromRGB(8, 8, 10),
                        Color3.fromRGB(120, 118, 126),
                        Color3.fromRGB(8, 8, 10)
                    }
                }
            }
        },
        Corona = {
            Colour = Color3.fromRGB(196, 170, 255),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.12,
                Angle = 6,
                Palette = {
                    Color3.fromRGB(92, 44, 176),
                    Color3.fromRGB(201, 168, 255),
                    Color3.fromRGB(244, 236, 255),
                    Color3.fromRGB(138, 84, 230)
                },
                Band = {
                    Width = 0.06,
                    Speed = 0.36,
                    Strength = 0.95,
                    Rest = 0.6,
                    Colour = Color3.fromRGB(250, 246, 255)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.9,
                    Speed = 0.22,
                    Palette = {
                        Color3.fromRGB(14, 6, 30),
                        Color3.fromRGB(14, 6, 30),
                        Color3.fromRGB(110, 60, 200),
                        Color3.fromRGB(14, 6, 30)
                    }
                }
            }
        },
        Sundered = {
            Colour = Color3.fromRGB(240, 138, 98),
            Effect = {
                Cycle = true,
                Span = 0.55,
                Speed = 0.13,
                Angle = 12,
                Palette = {
                    Color3.fromRGB(123, 31, 22),
                    Color3.fromRGB(240, 138, 98),
                    Color3.fromRGB(255, 240, 222),
                    Color3.fromRGB(194, 54, 31)
                },
                Band = {
                    Width = 0.05,
                    Speed = 0.5,
                    Strength = 1,
                    Rest = 0.5,
                    Colour = Color3.fromRGB(255, 246, 236)
                },
                Rim = {
                    Cycle = true,
                    Span = 1,
                    Speed = 0.35,
                    Palette = {
                        Color3.fromRGB(40, 6, 4),
                        Color3.fromRGB(40, 6, 4),
                        Color3.fromRGB(170, 40, 24),
                        Color3.fromRGB(40, 6, 4)
                    }
                }
            }
        },
        BloodMoon = {
            Colour = Color3.fromRGB(216, 39, 58),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.09,
                Angle = -6,
                Palette = {
                    Color3.fromRGB(107, 11, 20),
                    Color3.fromRGB(216, 39, 58),
                    Color3.fromRGB(255, 155, 132),
                    Color3.fromRGB(163, 16, 31)
                },
                Band = {
                    Width = 0.07,
                    Speed = 0.3,
                    Strength = 0.85,
                    Rest = 0.8,
                    Colour = Color3.fromRGB(255, 228, 220)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.9,
                    Speed = 0.18,
                    Palette = {
                        Color3.fromRGB(24, 2, 6),
                        Color3.fromRGB(24, 2, 6),
                        Color3.fromRGB(120, 10, 22),
                        Color3.fromRGB(24, 2, 6)
                    }
                }
            }
        },
        Lich = {
            Colour = Color3.fromRGB(150, 255, 190),
            Font = Font.new("rbxasset://fonts/families/AccanthisADFStd.json", Enum.FontWeight.Bold),
            Effect = {
                Angle = 90,
                Flicker = 0.12,
                Speed = 0.7,
                Palette = {
                    Color3.fromRGB(255, 255, 255),
                    Color3.fromRGB(225, 255, 235),
                    Color3.fromRGB(130, 255, 180),
                    Color3.fromRGB(50, 210, 115),
                    Color3.fromRGB(18, 110, 56),
                    Color3.fromRGB(8, 56, 30)
                },
                Flames = {
                    Every = 0.016,
                    Life = 0.65,
                    Rise = 16,
                    Size = 0.85,
                    Transparency = 0.15,
                    Palette = {
                        Color3.fromRGB(235, 255, 240),
                        Color3.fromRGB(150, 255, 190),
                        Color3.fromRGB(60, 220, 120),
                        Color3.fromRGB(20, 120, 60)
                    }
                },
                Embers = {
                    Every = 0.12,
                    Life = 1.3,
                    Rise = 26,
                    Size = 0.18,
                    Transparency = 0.1,
                    Palette = {
                        Color3.fromRGB(255, 255, 255),
                        Color3.fromRGB(170, 255, 200),
                        Color3.fromRGB(70, 230, 130),
                        Color3.fromRGB(20, 110, 55)
                    }
                },
                Burn = {
                    Every = 0.03,
                    Life = 0.6,
                    Rise = 8,
                    Size = 0.55,
                    Transparency = 0.5,
                    Palette = { Color3.fromRGB(240, 255, 245), Color3.fromRGB(140, 255, 185), Color3.fromRGB(50, 210, 110) }
                },
                Glow = {
                    Transparency = 0.82,
                    Flicker = 0.03,
                    Width = 1.4,
                    Height = 2.6,
                    Colour = Color3.fromRGB(60, 230, 120)
                },
                Rim = {
                    Angle = 90,
                    Flicker = 0.15,
                    Speed = 0.8,
                    Palette = {
                        Color3.fromRGB(120, 255, 170),
                        Color3.fromRGB(40, 190, 100),
                        Color3.fromRGB(10, 70, 36),
                        Color3.fromRGB(4, 24, 12)
                    }
                }
            }
        },
        Totality = {
            Colour = Color3.fromRGB(240, 240, 246),
            Effect = {
                Angle = 90,
                Palette = { Color3.fromRGB(255, 253, 246), Color3.fromRGB(236, 236, 244), Color3.fromRGB(190, 194, 212) },
                Glow = {
                    Transparency = 0.8,
                    Flicker = 0.14,
                    Breathe = 3.4,
                    Width = 1.45,
                    Height = 2.5,
                    Colour = Color3.fromRGB(214, 222, 255)
                },
                Rim = {
                    Angle = 90,
                    Palette = { Color3.fromRGB(10, 10, 16), Color3.fromRGB(26, 26, 36) }
                }
            }
        },
        TotalityCrowned = {
            Colour = Color3.fromRGB(240, 240, 246),
            Effect = {
                Angle = 90,
                Palette = { Color3.fromRGB(255, 253, 246), Color3.fromRGB(236, 236, 244), Color3.fromRGB(190, 194, 212) },
                Glow = {
                    Transparency = 0.78,
                    Flicker = 0.16,
                    Breathe = 3.4,
                    Width = 1.5,
                    Height = 2.6,
                    Colour = Color3.fromRGB(214, 222, 255)
                },
                Rim = {
                    Angle = 90,
                    Palette = { Color3.fromRGB(10, 10, 16), Color3.fromRGB(26, 26, 36) }
                },
                Glyphs = {
                    Image = "rbxassetid://70746351167085",
                    Size = 0.8,
                    Gap = 0.55,
                    Breathe = 3.4,
                    Dim = 0.25,
                    Rect = { 444, 739, 13, 13 }
                }
            }
        },
        LastVow = {
            Colour = Color3.fromRGB(214, 190, 255),
            Effect = {
                Cycle = true,
                Span = 0.9,
                Speed = 0.08,
                Palette = {
                    Color3.fromRGB(255, 207, 122),
                    Color3.fromRGB(255, 122, 138),
                    Color3.fromRGB(176, 124, 255),
                    Color3.fromRGB(106, 216, 255),
                    Color3.fromRGB(246, 241, 226)
                },
                Band = {
                    Width = 0.06,
                    Speed = 0.38,
                    Strength = 0.9,
                    Rest = 0.5,
                    Colour = Color3.fromRGB(255, 255, 255)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.8,
                    Speed = 0.16,
                    Palette = {
                        Color3.fromRGB(10, 4, 22),
                        Color3.fromRGB(60, 30, 110),
                        Color3.fromRGB(10, 4, 22),
                        Color3.fromRGB(10, 4, 22)
                    }
                }
            }
        },
        Starless = {
            Colour = Color3.fromRGB(200, 206, 232),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.05,
                Angle = 8,
                Palette = {
                    Color3.fromRGB(52, 62, 108),
                    Color3.fromRGB(136, 150, 204),
                    Color3.fromRGB(214, 222, 248),
                    Color3.fromRGB(84, 96, 150)
                },
                Band = {
                    Width = 0.035,
                    Speed = 0.22,
                    Strength = 1,
                    Rest = 1.6,
                    Colour = Color3.fromRGB(240, 244, 255)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.8,
                    Speed = 0.1,
                    Palette = {
                        Color3.fromRGB(70, 82, 130),
                        Color3.fromRGB(156, 170, 220),
                        Color3.fromRGB(70, 82, 130),
                        Color3.fromRGB(44, 52, 90)
                    }
                }
            }
        },
        Shadowborn = {
            Colour = Color3.fromRGB(176, 150, 220),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.07,
                Angle = -10,
                Palette = {
                    Color3.fromRGB(46, 22, 72),
                    Color3.fromRGB(120, 84, 180),
                    Color3.fromRGB(196, 170, 236),
                    Color3.fromRGB(84, 52, 130)
                },
                Glow = {
                    Transparency = 0.45,
                    Breathe = 2.8,
                    Width = 1.5,
                    Height = 2.6,
                    Colour = Color3.fromRGB(40, 10, 70)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.9,
                    Speed = 0.18,
                    Palette = {
                        Color3.fromRGB(12, 4, 22),
                        Color3.fromRGB(12, 4, 22),
                        Color3.fromRGB(70, 40, 110),
                        Color3.fromRGB(12, 4, 22)
                    }
                }
            }
        },
        Lightthief = {
            Colour = Color3.fromRGB(196, 190, 176),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.06,
                Angle = 12,
                Palette = {
                    Color3.fromRGB(92, 90, 86),
                    Color3.fromRGB(150, 146, 138),
                    Color3.fromRGB(92, 90, 86),
                    Color3.fromRGB(120, 117, 110)
                },
                Band = {
                    Width = 0.16,
                    Speed = 0.3,
                    Strength = 1,
                    Rest = 0.6,
                    Colour = Color3.fromRGB(255, 206, 110)
                },
                Rim = {
                    Cycle = true,
                    Span = 1,
                    Speed = 0.3,
                    Palette = {
                        Color3.fromRGB(24, 22, 18),
                        Color3.fromRGB(24, 22, 18),
                        Color3.fromRGB(150, 112, 40),
                        Color3.fromRGB(24, 22, 18)
                    }
                }
            }
        },
        Voidbound = {
            Colour = Color3.fromRGB(220, 214, 255),
            Effect = {
                Cycle = true,
                Span = 0.6,
                Speed = 0.08,
                Angle = 6,
                Palette = {
                    Color3.fromRGB(44, 34, 84),
                    Color3.fromRGB(104, 86, 176),
                    Color3.fromRGB(196, 186, 255),
                    Color3.fromRGB(66, 52, 120)
                },
                Glow = {
                    Transparency = 0.25,
                    Breathe = 3,
                    Width = 1.45,
                    Height = 2.5,
                    Colour = Color3.fromRGB(0, 0, 0)
                },
                Rim = {
                    Cycle = true,
                    Span = 0.7,
                    Speed = 0.35,
                    Palette = {
                        Color3.fromRGB(110, 84, 255),
                        Color3.fromRGB(244, 240, 255),
                        Color3.fromRGB(110, 84, 255),
                        Color3.fromRGB(40, 24, 110)
                    }
                }
            }
        },
        Dawnless = {
            Colour = Color3.fromRGB(230, 190, 180),
            Effect = {
                Cycle = true,
                Span = 0.9,
                Speed = 0.04,
                Angle = 90,
                Palette = {
                    Color3.fromRGB(60, 44, 62),
                    Color3.fromRGB(150, 104, 124),
                    Color3.fromRGB(224, 170, 150),
                    Color3.fromRGB(255, 214, 160),
                    Color3.fromRGB(224, 170, 150),
                    Color3.fromRGB(150, 104, 124)
                },
                Band = {
                    Width = 0.05,
                    Speed = 0.18,
                    Strength = 0.6,
                    Rest = 1.2,
                    Colour = Color3.fromRGB(255, 236, 206)
                },
                Rim = {
                    Cycle = true,
                    Span = 1,
                    Speed = 0.12,
                    Palette = {
                        Color3.fromRGB(26, 16, 26),
                        Color3.fromRGB(26, 16, 26),
                        Color3.fromRGB(110, 70, 80),
                        Color3.fromRGB(26, 16, 26)
                    }
                }
            }
        }
    },
    Tiers = {
        Gilded = {
            Name = "Gilded",
            Price = 349
        },
        Shimmer = {
            Name = "Animated",
            Price = 999
        }
    },
    List = {
        {
            Id = "Wanderer",
            Text = "The Wanderer",
            Family = "Earned",
            Style = "Plain",
            How = "Set out 25 times",
            Need = {
                Runs = 25
            }
        },
        {
            Id = "Sworn",
            Text = "The Sworn",
            Family = "Earned",
            Style = "Dread",
            How = "Clear Dread 5",
            Need = {
                Dread = 5
            }
        },
        {
            Id = "Dreadbound",
            Text = "The Dreadbound",
            Family = "Earned",
            Style = "Dread",
            How = "Clear Dread 10",
            Need = {
                Dread = 10
            }
        },
        {
            Id = "Unbroken",
            Text = "The Unbroken",
            Family = "Earned",
            Style = "Dread",
            How = "Clear Dread 15",
            Need = {
                Dread = 15
            }
        },
        {
            Id = "Grim",
            Text = "The Grim",
            Family = "Earned",
            Style = "Pyre",
            How = "Clear Dread 20",
            Need = {
                Dread = 20
            }
        },
        {
            Id = "Undying",
            Text = "The Undying",
            Family = "Earned",
            Style = "Pyre",
            How = "Clear Dread 25",
            Need = {
                Dread = 25
            }
        },
        {
            Id = "Abyssal",
            Text = "The Abyssal",
            Family = "Earned",
            Style = "Abyss",
            How = "Clear Dread 30",
            Need = {
                Dread = 30
            }
        },
        {
            Id = "Lightless",
            Text = "The Lightless",
            Family = "Earned",
            Style = "Sunless",
            How = "Clear Dread 35",
            Need = {
                Dread = 35
            }
        },
        {
            Id = "Eternal",
            Text = "The Eternal",
            Family = "Earned",
            Style = "Eclipse",
            How = "Clear Dread 40",
            Need = {
                Dread = 40
            }
        },
        {
            Id = "Eclipsed",
            Text = "The Eclipsed",
            Family = "Earned",
            Style = "Corona",
            How = "Clear Dread 45",
            Need = {
                Dread = 45
            }
        },
        {
            Id = "Sundered",
            Text = "The Sundered",
            Family = "Earned",
            Style = "Sundered",
            How = "Clear Dread 50",
            Need = {
                Dread = 50
            }
        },
        {
            Id = "Moonslain",
            Text = "The Moonslain",
            Family = "Earned",
            Style = "BloodMoon",
            How = "Clear Dread 55",
            Need = {
                Dread = 55
            }
        },
        {
            Id = "Starless",
            Text = "The Starless",
            Family = "Earned",
            Style = "Starless",
            How = "Clear Dread 60",
            Need = {
                Dread = 60
            }
        },
        {
            Id = "Shadowborn",
            Text = "The Shadowborn",
            Family = "Earned",
            Style = "Shadowborn",
            How = "Clear Dread 65",
            Need = {
                Dread = 65
            }
        },
        {
            Id = "Lightthief",
            Text = "The Lightthief",
            Family = "Earned",
            Style = "Lightthief",
            How = "Clear Dread 70",
            Need = {
                Dread = 70
            }
        },
        {
            Id = "Voidbound",
            Text = "The Voidbound",
            Family = "Earned",
            Style = "Voidbound",
            How = "Clear Dread 75",
            Need = {
                Dread = 75
            }
        },
        {
            Id = "Dawnless",
            Text = "The Dawnless",
            Family = "Earned",
            Style = "Dawnless",
            How = "Clear Dread 80",
            Need = {
                Dread = 80
            }
        },
        {
            Id = "Allsworn",
            Text = "The Allsworn",
            Family = "Earned",
            Style = "LastVow",
            Need = {
                Dread = VowData.MaxDread()
            },
            How = "Clear Dread " .. VowData.MaxDread() .. ", every vow sworn"
        },
        {
            Id = "Sunsworn",
            Text = "Sunsworn",
            Family = "Earned",
            Style = "Totality",
            How = "Count 25 Totality marks",
            Need = {
                Totality = "TitleSunsworn"
            }
        },
        {
            Id = "BlackSunCrowned",
            Text = "Black Sun Crowned",
            Family = "Earned",
            Style = "TotalityCrowned",
            Need = {
                Totality = "TitleBlackSunCrowned"
            },
            How = "Take Totality\'s top spot at Dread " .. VowData.MaxDread() .. " in three weeks"
        },
        {
            Id = "Supporter",
            Text = "Supporter",
            Family = "Pass",
            Style = "Supporter",
            How = "Supporter\'s Seal"
        },
        {
            Id = "Warden",
            Text = "Warden",
            Family = "Pass",
            Style = "Rune",
            How = "Warden\'s Hoard"
        },
        {
            Id = "Founder",
            Text = "Founder",
            Family = "Pass",
            Style = "Founder",
            How = "Founder\'s Hoard"
        },
        {
            Id = "Headliner",
            Text = "The Headliner",
            Family = "Shop",
            Style = "Gilded",
            Tier = "Gilded"
        },
        {
            Id = "Impresario",
            Text = "The Impresario",
            Family = "Shop",
            Style = "Gilded",
            Tier = "Gilded"
        },
        {
            Id = "Gilded",
            Text = "The Gilded",
            Family = "Shop",
            Style = "Gilded",
            Tier = "Gilded"
        },
        {
            Id = "Showstopper",
            Text = "The Showstopper",
            Family = "Shop",
            Style = "Spotlight",
            Tier = "Shimmer"
        },
        {
            Id = "GrandFinale",
            Text = "The Grand Finale",
            Family = "Shop",
            Style = "Finale",
            Tier = "Shimmer"
        },
        {
            Id = "Developer",
            Text = "Developer",
            Family = "Dev",
            Style = "Prism",
            How = "Grimwilds developers"
        },
        {
            Id = "KingOfMotion",
            Text = "King of Motion",
            Family = "Dev",
            Style = "Frost",
            How = "Given to 5Bones5",
            Users = { 17050013 }
        },
        {
            Id = "TheHollow",
            Text = "The Hollow",
            Family = "Dev",
            Style = "Hollow",
            How = "Owner",
            Users = { 35052842 }
        },
        {
            Id = "TheLich",
            Text = "The Lich",
            Family = "Dev",
            Style = "Lich",
            How = "Given to 5Bones5",
            Users = { 17050013 }
        }
    },
    DevRank = 200,
    DevGroup = 16762062,
    ById = {}
};

for i, v in u1.List do
    v.Order = i;
    u1.ById[v.Id] = v;
end;

function u1.Get(p2) -- Line: 208
    -- upvalues: u1 (copy)
    return type(p2) == "string" and u1.ById[p2] or nil;
end;

function u1.StyleOf(p3) -- Line: 212
    -- upvalues: u1 (copy)
    local v4 = u1.Get(p3);

    return v4 and u1.Styles[v4.Style] or nil;
end;

function u1.Clean(p5) -- Line: 217
    -- upvalues: u1 (copy)
    local v6 = type(p5.Titles) == "table" and (p5.Titles or {}) or {};
    p5.Titles = v6;
    local v7 = {};

    if type(v6.Owned) == "table" then
        for i, v in v6.Owned do
            if v == true and u1.Get(i) then
                v7[i] = true;
            end;
        end;
    end;

    v6.Owned = v7;

    if type(v6.Worn) ~= "string" then
        v6.Worn = "";
    end;

    return v6;
end;

function u1.Earned(p8, p9) -- Line: 235
    local Need = p9.Need;

    if not Need then
        return false;
    end;

    if Need.Dread then
        local v10 = type(p8.Vows) == "table" and (p8.Vows or {}) or {};

        if (tonumber(v10.BestDread) or 0) < Need.Dread then
            return false;
        end;
    end;

    if Need.Runs then
        local v11 = type(p8.Statistics) == "table" and (p8.Statistics or {}) or {};

        if (tonumber(v11.Runs) or 0) < Need.Runs then
            return false;
        end;
    end;

    if Need.Totality then
        local v12 = type(p8.Totality) == "table" and (p8.Totality or {}) or {};

        if not (type(v12.Unlocks) == "table" and (v12.Unlocks or {}) or {})[Need.Totality] then
            return false;
        end;
    end;

    return true;
end;

function u1.Has(p13, p14) -- Line: 254
    -- upvalues: u1 (copy)
    local v15 = u1.Get(p14);

    if not v15 then
        return false;
    end;

    if v15.Family == "Earned" then
        return u1.Earned(p13, v15);
    end;

    local v16 = type(p13.Titles) == "table" and (p13.Titles or {}) or {};
    local v17;

    if type(v16.Owned) == "table" then
        v17 = v16.Owned[p14] == true;
    else
        v17 = false;
    end;

    return v17;
end;

function u1.Worn(p18) -- Line: 264
    -- upvalues: u1 (copy)
    local Worn = (type(p18.Titles) == "table" and (p18.Titles or {}) or {}).Worn;

    return (type(Worn) ~= "string" or (Worn == "" or not u1.Has(p18, Worn))) and "" or Worn;
end;

function u1.Summary(p19) -- Line: 273
    -- upvalues: u1 (copy)
    u1.Clean(p19);
    local v20 = {};

    for _, v in u1.List do
        if u1.Has(p19, v.Id) then
            v20[v.Id] = true;
        end;
    end;

    return {
        Owned = v20,
        Worn = u1.Worn(p19)
    };
end;

return u1;
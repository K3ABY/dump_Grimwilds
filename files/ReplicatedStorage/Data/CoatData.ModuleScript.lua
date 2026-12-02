-- Decompiled with Potassium's decompiler.

local function rgb(p1, p2, p3) -- Line: 1
    return Color3.fromRGB(p1, p2, p3);
end;

local u4 = {
    Bear = {
        {
            Name = "Black",
            Weight = 38,
            Colors = {}
        },
        {
            Name = "Brown",
            Weight = 26,
            Colors = {
                Fur = Color3.fromRGB(92, 62, 42),
                FurDark = Color3.fromRGB(66, 44, 30),
                FurDeep = Color3.fromRGB(44, 30, 22),
                FurLight = Color3.fromRGB(128, 92, 62),
                Muzzle = Color3.fromRGB(166, 128, 88),
                MuzzleDark = Color3.fromRGB(124, 92, 62),
                EarIn = Color3.fromRGB(90, 62, 52)
            }
        },
        {
            Name = "Cinnamon",
            Weight = 18,
            Colors = {
                Fur = Color3.fromRGB(140, 90, 56),
                FurDark = Color3.fromRGB(104, 66, 42),
                FurDeep = Color3.fromRGB(72, 46, 30),
                FurLight = Color3.fromRGB(176, 126, 82),
                Muzzle = Color3.fromRGB(196, 156, 108),
                MuzzleDark = Color3.fromRGB(150, 112, 72),
                EarIn = Color3.fromRGB(120, 76, 62)
            }
        },
        {
            Name = "Blonde",
            Weight = 10,
            Colors = {
                Fur = Color3.fromRGB(196, 160, 108),
                FurDark = Color3.fromRGB(160, 126, 82),
                FurDeep = Color3.fromRGB(118, 92, 60),
                FurLight = Color3.fromRGB(222, 192, 140),
                Muzzle = Color3.fromRGB(214, 184, 140),
                MuzzleDark = Color3.fromRGB(170, 140, 100),
                EarIn = Color3.fromRGB(150, 110, 92)
            }
        },
        {
            Name = "Glacier",
            Weight = 5,
            Colors = {
                Fur = Color3.fromRGB(84, 94, 108),
                FurDark = Color3.fromRGB(60, 68, 80),
                FurDeep = Color3.fromRGB(40, 46, 54),
                FurLight = Color3.fromRGB(124, 136, 152),
                Muzzle = Color3.fromRGB(150, 140, 124),
                MuzzleDark = Color3.fromRGB(112, 104, 92),
                EarIn = Color3.fromRGB(96, 82, 80)
            }
        },
        {
            Name = "Spirit",
            Weight = 3,
            Colors = {
                Fur = Color3.fromRGB(222, 214, 196),
                FurDark = Color3.fromRGB(190, 182, 164),
                FurDeep = Color3.fromRGB(150, 142, 126),
                FurLight = Color3.fromRGB(238, 232, 218),
                Muzzle = Color3.fromRGB(206, 190, 160),
                MuzzleDark = Color3.fromRGB(170, 154, 126),
                EarIn = Color3.fromRGB(180, 150, 140)
            }
        }
    },
    ["Pale Mother"] = {
        {
            Name = "Pale",
            Weight = 1,
            Colors = {
                Fur = Color3.fromRGB(224, 230, 236),
                FurDark = Color3.fromRGB(192, 200, 212),
                FurDeep = Color3.fromRGB(150, 160, 176),
                FurLight = Color3.fromRGB(238, 241, 245),
                Grizzle = Color3.fromRGB(244, 246, 250),
                Cream = Color3.fromRGB(248, 248, 250),
                CreamDark = Color3.fromRGB(212, 218, 226),
                EarIn = Color3.fromRGB(176, 150, 158),
                Eye = Color3.fromRGB(150, 205, 255)
            }
        }
    },
    Wolf = {
        {
            Name = "Timber",
            Weight = 35,
            Colors = {
                Fur = Color3.fromRGB(116, 108, 98),
                FurDark = Color3.fromRGB(76, 70, 64),
                FurDeep = Color3.fromRGB(50, 46, 43),
                FurLight = Color3.fromRGB(158, 138, 110),
                Grizzle = Color3.fromRGB(176, 170, 160),
                Cream = Color3.fromRGB(202, 192, 172),
                CreamDark = Color3.fromRGB(166, 156, 138),
                EarIn = Color3.fromRGB(98, 72, 66)
            }
        },
        {
            Name = "Tawny",
            Weight = 25,
            Colors = {
                Fur = Color3.fromRGB(150, 124, 86),
                FurDark = Color3.fromRGB(108, 88, 64),
                FurDeep = Color3.fromRGB(72, 60, 46),
                FurLight = Color3.fromRGB(184, 156, 112),
                Grizzle = Color3.fromRGB(196, 182, 156),
                Cream = Color3.fromRGB(214, 202, 176),
                CreamDark = Color3.fromRGB(178, 164, 136),
                EarIn = Color3.fromRGB(120, 86, 70)
            }
        },
        {
            Name = "Russet",
            Weight = 22,
            Colors = {
                Fur = Color3.fromRGB(134, 88, 62),
                FurDark = Color3.fromRGB(92, 60, 44),
                FurDeep = Color3.fromRGB(60, 40, 32),
                FurLight = Color3.fromRGB(172, 124, 86),
                Grizzle = Color3.fromRGB(190, 164, 138),
                Cream = Color3.fromRGB(210, 192, 166),
                CreamDark = Color3.fromRGB(172, 150, 124),
                EarIn = Color3.fromRGB(112, 66, 58)
            }
        },
        {
            Name = "Arctic",
            Weight = 12,
            Colors = {
                Fur = Color3.fromRGB(206, 204, 196),
                FurDark = Color3.fromRGB(176, 174, 168),
                FurDeep = Color3.fromRGB(142, 140, 136),
                FurLight = Color3.fromRGB(220, 214, 202),
                Grizzle = Color3.fromRGB(230, 228, 222),
                Cream = Color3.fromRGB(236, 234, 226),
                CreamDark = Color3.fromRGB(200, 196, 186),
                EarIn = Color3.fromRGB(150, 118, 112)
            }
        },
        {
            Name = "Black",
            Weight = 6,
            Colors = {
                Fur = Color3.fromRGB(36, 34, 34),
                FurDark = Color3.fromRGB(26, 25, 25),
                FurDeep = Color3.fromRGB(16, 15, 15),
                FurLight = Color3.fromRGB(54, 51, 48),
                Grizzle = Color3.fromRGB(92, 90, 88),
                Cream = Color3.fromRGB(70, 67, 64),
                CreamDark = Color3.fromRGB(50, 48, 46),
                EarIn = Color3.fromRGB(56, 42, 40),
                Eye = Color3.fromRGB(214, 156, 50)
            }
        }
    },
    Spider = {
        {
            Name = "Bark",
            Weight = 40,
            Colors = {}
        },
        {
            Name = "Ash",
            Weight = 26,
            Colors = {
                Carapace = Color3.fromRGB(92, 88, 84),
                CarapaceDark = Color3.fromRGB(50, 48, 46),
                Stripe = Color3.fromRGB(170, 166, 158),
                Abdomen = Color3.fromRGB(88, 84, 80),
                AbdomenDark = Color3.fromRGB(58, 55, 52),
                Chevron = Color3.fromRGB(34, 32, 31),
                Hair = Color3.fromRGB(148, 144, 136),
                Leg = Color3.fromRGB(80, 77, 74),
                LegLight = Color3.fromRGB(112, 108, 102),
                LegDark = Color3.fromRGB(42, 40, 39)
            }
        },
        {
            Name = "Moss",
            Weight = 18,
            Colors = {
                Carapace = Color3.fromRGB(78, 82, 52),
                CarapaceDark = Color3.fromRGB(44, 48, 32),
                Stripe = Color3.fromRGB(150, 160, 104),
                Abdomen = Color3.fromRGB(74, 80, 50),
                AbdomenDark = Color3.fromRGB(48, 54, 34),
                Chevron = Color3.fromRGB(32, 36, 24),
                Hair = Color3.fromRGB(128, 138, 90),
                Leg = Color3.fromRGB(70, 74, 48),
                LegLight = Color3.fromRGB(100, 106, 68),
                LegDark = Color3.fromRGB(38, 42, 28)
            }
        },
        {
            Name = "Ember",
            Weight = 10,
            Colors = {
                Carapace = Color3.fromRGB(34, 30, 30),
                CarapaceDark = Color3.fromRGB(20, 18, 18),
                Stripe = Color3.fromRGB(196, 104, 40),
                Abdomen = Color3.fromRGB(36, 32, 31),
                AbdomenDark = Color3.fromRGB(24, 21, 21),
                Chevron = Color3.fromRGB(170, 82, 32),
                Hair = Color3.fromRGB(120, 70, 40),
                Leg = Color3.fromRGB(38, 34, 33),
                LegLight = Color3.fromRGB(52, 46, 44),
                LegDark = Color3.fromRGB(186, 96, 38),
                EyeGlow = Color3.fromRGB(200, 90, 36),
                EyeDim = Color3.fromRGB(150, 70, 30)
            }
        },
        {
            Name = "Ghost",
            Weight = 6,
            Colors = {
                Carapace = Color3.fromRGB(196, 190, 176),
                CarapaceDark = Color3.fromRGB(120, 112, 102),
                Stripe = Color3.fromRGB(232, 228, 216),
                Abdomen = Color3.fromRGB(200, 194, 182),
                AbdomenDark = Color3.fromRGB(150, 142, 130),
                Chevron = Color3.fromRGB(70, 62, 58),
                Hair = Color3.fromRGB(226, 222, 210),
                Leg = Color3.fromRGB(186, 180, 166),
                LegLight = Color3.fromRGB(214, 208, 196),
                LegDark = Color3.fromRGB(96, 90, 84),
                EyeGlow = Color3.fromRGB(140, 184, 196),
                EyeDim = Color3.fromRGB(90, 120, 130)
            }
        }
    }
};
u4.Spiderling = u4.Spider;

function u4.Roll(p5, p6) -- Line: 153
    -- upvalues: u4 (copy)
    local v7 = u4[p5];

    if type(v7) ~= "table" or #v7 == 0 then
        return nil;
    end;

    local v8 = 0;

    for _, v in ipairs(v7) do
        v8 = v8 + (v.Weight or 0);
    end;

    if v8 <= 0 then
        return nil;
    end;

    local v9 = (p6 or Random.new()):NextNumber() * v8;

    for _, v in ipairs(v7) do
        v9 = v9 - (v.Weight or 0);

        if v9 <= 0 then
            return v;
        end;
    end;

    return v7[#v7];
end;

function u4.Find(p10, p11) -- Line: 171
    -- upvalues: u4 (copy)
    for _, v in ipairs(u4[p10] or {}) do
        if v.Name == p11 then
            return v;
        end;
    end;

    return nil;
end;

function u4.Apply(p12, p13) -- Line: 180
    if not (p12 and p13) then
        return;
    end;

    for _, descendant in ipairs(p12:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v14 = p13.Colors[descendant:GetAttribute("Mat")];

            if v14 then
                descendant.Color = v14;
            end;
        end;
    end;

    p12:SetAttribute("Coat", p13.Name);
end;

return u4;
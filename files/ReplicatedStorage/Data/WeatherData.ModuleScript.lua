-- Decompiled with Potassium's decompiler.

local Color3_fromRGB_ret = Color3.fromRGB(176, 132, 255);
local u1 = {
    Chance = 0.3,
    SkyZones = {
        Forest = true
    },
    DreadChance = { {
            Dread = 25,
            Chance = 0.4
        }, {
            Dread = 40,
            Chance = 0.5
        }, {
            Dread = 55,
            Chance = 0.6
        } },
    Kinds = {
        Fog = {
            Name = "Fog",
            Tag = "FOG",
            Text = "A thick fog rolls in. Everyone dodges more.",
            Weight = 1,
            Dodge = 5,
            Colour = Color3.fromRGB(200, 214, 226),
            Dread = {
                MinDread = 30,
                Text = "A smothering fog. Everyone dodges more, heroes block less, and the back row is lost in it.",
                HeroBlock = -5,
                HideBackRow = 1
            },
            Grade = {
                Saturation = -0.3,
                Contrast = -0.16,
                Brightness = 0.03,
                TintColor = Color3.fromRGB(228, 234, 240)
            },
            Particles = {
                {
                    Texture = "rbxassetid://104048734112598",
                    Rate = 7,
                    Rise = 0.02,
                    LightEmission = 0,
                    Color = Color3.fromRGB(222, 228, 234),
                    Size = { 10, 17 },
                    Transparency = { 0.86, 0.78, 1 },
                    Lifetime = { 9, 13 },
                    Speed = { 0.4, 1.1 }
                }
            }
        },
        FullMoon = {
            Name = "Full Moon",
            Tag = "FULL MOON",
            Text = "The moon is full. Wolves are enraged and hit harder.",
            Weight = 1,
            NightOnly = true,
            Omen = "BloodMoon",
            OmenWeight = 3,
            WolfDamage = 1.3,
            Colour = Color3.fromRGB(176, 196, 255),
            Dread = {
                MinDread = 40,
                Name = "Hunter\'s Moon",
                Tag = "HUNTER\'S MOON",
                Text = "The hunter\'s moon. Every beast is enraged and hits harder.",
                AllBeasts = true
            },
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
        RotBloom = {
            Name = "Rot Bloom",
            Tag = "ROT BLOOM",
            Text = "Spores fill the air. Rot eats at everyone each turn.",
            Weight = 1,
            Omen = "RotBloom",
            OmenWeight = 3,
            RotPercent = 3,
            Colour = Color3.fromRGB(176, 204, 92),
            Dread = {
                MinDread = 30,
                Text = "Spores fill the air. Rot eats at all but the rotting.",
                SparesRotting = true
            },
            Grade = {
                Saturation = -0.12,
                Contrast = 0.04,
                Brightness = -0.01,
                TintColor = Color3.fromRGB(226, 240, 200)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 16,
                    Rise = 0.18,
                    LightEmission = 0.6,
                    Color = Color3.fromRGB(190, 214, 96),
                    Size = { 0.12, 0.28 },
                    Transparency = { 0.25, 0.1, 1 },
                    Lifetime = { 5, 8 },
                    Speed = { 0.15, 0.5 }
                },
                {
                    Texture = "rbxassetid://104048734112598",
                    Rate = 3,
                    Rise = 0.02,
                    LightEmission = 0,
                    Color = Color3.fromRGB(122, 146, 62),
                    Size = { 9, 14 },
                    Transparency = { 0.92, 0.86, 1 },
                    Lifetime = { 8, 12 },
                    Speed = { 0.3, 0.8 }
                }
            }
        },
        FadingLight = {
            Name = "Fading Light",
            Tag = "FADING LIGHT",
            Eyebrow = "Eclipse",
            Text = "The sun dims each round, and healing fades with it.",
            Weight = 1,
            MinDread = 35,
            Eclipse = true,
            HealStep = 10,
            MaxStep = 4,
            Colour = Color3_fromRGB_ret,
            Grade = {
                Saturation = -0.12,
                Contrast = 0.04,
                Brightness = -0.02,
                TintColor = Color3.fromRGB(226, 214, 255)
            },
            DeepGrade = {
                Saturation = -0.38,
                Contrast = 0.12,
                Brightness = -0.14,
                TintColor = Color3.fromRGB(176, 150, 236)
            },
            Particles = {
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 6,
                    Rise = -0.04,
                    LightEmission = 1,
                    Color = Color3.fromRGB(196, 168, 255),
                    Size = { 0.08, 0.16 },
                    Transparency = { 0.35, 0.15, 1 },
                    Lifetime = { 5, 8 },
                    Speed = { 0.1, 0.35 }
                },
                {
                    Texture = "rbxassetid://104048734112598",
                    Rate = 3,
                    Rise = 0.02,
                    LightEmission = 0,
                    Color = Color3.fromRGB(110, 90, 160),
                    Size = { 10, 16 },
                    Transparency = { 0.92, 0.88, 1 },
                    Lifetime = { 9, 13 },
                    Speed = { 0.3, 0.8 }
                }
            }
        },
        EmberFall = {
            Name = "Ember Fall",
            Tag = "EMBER FALL",
            Eyebrow = "Eclipse",
            Text = "Violet embers fall each round. Guard or burn.",
            Weight = 1,
            MinDread = 45,
            Eclipse = true,
            EmberBurn = 1,
            EmberFrom = 2,
            Colour = Color3_fromRGB_ret,
            Grade = {
                Saturation = -0.16,
                Contrast = 0.08,
                Brightness = -0.05,
                TintColor = Color3.fromRGB(214, 196, 255)
            },
            Particles = {
                {
                    Texture = "rbxassetid://109421161871902",
                    Rate = 20,
                    Rise = -1.2,
                    Lift = 16,
                    Direction = "Bottom",
                    Spread = 35,
                    Drag = 0.1,
                    LightEmission = 1,
                    Color = Color3.fromRGB(190, 130, 255),
                    Size = { 0.3, 0.1 },
                    Transparency = { 0.1, 0.2, 1 },
                    Lifetime = { 4, 6 },
                    Speed = { 2, 4 }
                },
                {
                    Texture = "rbxassetid://109421161871902",
                    Rate = 3,
                    Rise = -1,
                    Lift = 16,
                    Direction = "Bottom",
                    Spread = 30,
                    Drag = 0.1,
                    LightEmission = 1,
                    Color = Color3.fromRGB(226, 176, 255),
                    Size = { 0.55, 0.14 },
                    Transparency = { 0, 0.15, 1 },
                    Lifetime = { 4, 6 },
                    Speed = { 1.5, 3 }
                }
            }
        },
        Totality = {
            Name = "Totality",
            Tag = "TOTALITY",
            Eyebrow = "Eclipse",
            Text = "Full dark. Only the nearest foe can be seen.",
            Weight = 0.5,
            MinDread = 55,
            Eclipse = true,
            DarkRounds = 2,
            MaxStep = 1,
            Colour = Color3_fromRGB_ret,
            Grade = {
                Saturation = -0.18,
                Contrast = 0.06,
                Brightness = -0.04,
                TintColor = Color3.fromRGB(214, 200, 255)
            },
            DeepGrade = {
                Saturation = -0.45,
                Contrast = 0.14,
                Brightness = -0.18,
                TintColor = Color3.fromRGB(128, 112, 204)
            },
            Particles = {
                {
                    Texture = "rbxassetid://104048734112598",
                    Rate = 5,
                    Rise = 0.02,
                    LightEmission = 0,
                    Color = Color3.fromRGB(46, 34, 78),
                    Size = { 11, 17 },
                    Transparency = { 0.86, 0.8, 1 },
                    Lifetime = { 9, 13 },
                    Speed = { 0.3, 0.8 }
                },
                {
                    Texture = "rbxassetid://126550609346300",
                    Rate = 3,
                    Rise = -0.03,
                    LightEmission = 1,
                    Color = Color3.fromRGB(168, 128, 255),
                    Size = { 0.06, 0.12 },
                    Transparency = { 0.4, 0.2, 1 },
                    Lifetime = { 5, 8 },
                    Speed = { 0.1, 0.3 }
                }
            }
        }
    }
};

function u1.ChanceAt(p2) -- Line: 239
    -- upvalues: u1 (copy)
    local Chance = u1.Chance;

    for _, v in ipairs(u1.DreadChance) do
        if (p2 or 0) >= v.Dread then
            Chance = math.max(Chance, v.Chance);
        end;
    end;

    return Chance;
end;

function u1.Resolve(p3, p4) -- Line: 249
    -- upvalues: u1 (copy)
    local v5 = u1.Kinds[p3];

    if not v5 then
        return nil, false;
    end;

    local Dread = v5.Dread;

    if not Dread or (p4 or 0) < Dread.MinDread then
        return v5, false;
    end;

    local table_clone_ret = table.clone(v5);

    for i, v in pairs(Dread) do
        table_clone_ret[i] = v;
    end;

    table_clone_ret.Dread = nil;

    return table_clone_ret, true;
end;

function u1.Pool(p6, p7, p8) -- Line: 266
    -- upvalues: u1 (copy)
    local v9 = 0;
    local v10 = {};

    for i, v in pairs(u1.Kinds) do
        if (not v.NightOnly or p7) and (p6 or 0) >= (v.MinDread or 0) then
            local v11 = (v.Weight or 1) * (p8 and (p8[i] or 1) or 1);

            if v11 > 0 then
                v9 = v9 + v11;
                table.insert(v10, { i, v11 });
            end;
        end;
    end;

    table.sort(v10, function(p12, p13) -- Line: 277
        return p12[1] < p13[1];
    end);

    return v10, v9;
end;

function u1.Pick(p14, p15) -- Line: 283
    local v16 = math.random() * p15;

    for _, v in ipairs(p14) do
        v16 = v16 - v[2];

        if v16 <= 0 then
            return v[1];
        end;
    end;

    return p14[#p14] and p14[#p14][1];
end;

return u1;
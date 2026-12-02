-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local HttpService = game:GetService("HttpService");
local GuildCrestData = require(ReplicatedStorage.Data.GuildCrestData);
local BannerLook = require(ReplicatedStorage.Classes.BannerLook);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(240, 198, 112);
local Color3_fromRGB_ret2 = Color3.fromRGB(244, 234, 210);
local u1 = {
    Period = 3.4,
    Min = 0.15,
    Max = 0.95
};
local u2 = {
    Period = 2.6,
    Min = 0.4,
    Max = 1
};
local Color3_fromRGB_ret3 = Color3.fromRGB(8, 6, 6);
local u3 = {
    Crowned = { Color3.fromRGB(255, 246, 206), Color3.fromRGB(112, 72, 22) },
    Laureled = { Color3.fromRGB(248, 250, 255), Color3.fromRGB(58, 62, 74) },
    Banded = { Color3.fromRGB(244, 210, 156), Color3.fromRGB(82, 46, 22) },
    Marked = { Color3.fromRGB(200, 199, 208), Color3.fromRGB(38, 37, 44) }
};
local u4 = {};

local function guildSprite(p5, p6) -- Line: 24
    -- upvalues: GuildCrestData (copy)
    local v7 = GuildCrestData.Sprite(p6);

    if not v7 then
        return nil;
    end;

    p5.Image = GuildCrestData.SheetOf(v7);
    p5.ImageRectOffset = Vector2.new(v7[1], v7[2]);
    p5.ImageRectSize = Vector2.new(v7[3], v7[4]);
    p5.ResampleMode = Enum.ResamplerMode.Pixelated;

    return v7;
end;

local function fadeSequence(p8) -- Line: 34
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, p8[1]),
        ColorSequenceKeypoint.new(0.08, p8[1]),
        ColorSequenceKeypoint.new(0.92, p8[2]),
        ColorSequenceKeypoint.new(1, p8[2])
    });
end;

local function numeralText(p9, p10) -- Line: 43
    -- upvalues: GuildCrestData (copy)
    local v11 = GuildCrestData.Numeral(p9);
    local v12 = -1;

    for i in string.gmatch(v11, ".") do
        local v13 = GuildCrestData.Sprite("Num_" .. i);
        v12 = v12 + ((v13 and v13[3] or 3) + 1);
    end;

    if p10 < v12 then
        v11 = tostring(p9);
    end;

    return v11;
end;

local function spritePart(p14, p15, p16) -- Line: 56
    -- upvalues: GuildCrestData (copy)
    if p14 then
        p14 = GuildCrestData.Sprite(p14);
    end;

    if not p14 then
        return nil;
    end;

    local v17 = {
        Image = GuildCrestData.SheetOf(p14),
        Offset = Vector2.new(p14[1], p14[2]),
        Size = Vector2.new(p14[3], p14[4]),
        At = p15 + Vector2.new(p14[5], p14[6])
    };

    for i, v in p16 or {} do
        v17[i] = v;
    end;

    return v17;
end;

local function numeralParts(p18, p19, p20, p21, p22, p23) -- Line: 66
    -- upvalues: GuildCrestData (copy), spritePart (copy)
    local v24 = {};
    local v25 = -1;

    for i in string.gmatch(p19, ".") do
        local v26 = GuildCrestData.Sprite("Num_" .. i);

        if v26 then
            table.insert(v24, { "Num_" .. i, v26[3] });
            v25 = v25 + (v26[3] + 1);
        end;
    end;

    local math_floor_ret = math.floor(p20.X - v25 / 2);

    for _, v in v24 do
        if p22 then
            local v27 = spritePart(v[1], Vector2.new(math_floor_ret, p20.Y - 1), {
                Colour = p22,
                Z = p23
            });
            table.insert(p18, v27);
        end;

        local v28 = spritePart(v[1], Vector2.new(math_floor_ret, p20.Y - 2), {
            Colour = p21,
            Z = p23 + 1
        });
        table.insert(p18, v28);
        math_floor_ret = math_floor_ret + (v[2] + 1);
    end;
end;

function u4.Decode(p29) -- Line: 86
    -- upvalues: HttpService (copy)
    if type(p29) == "table" then
        return p29;
    end;

    if type(p29) ~= "string" or p29 == "" then
        return nil;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p29);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    return result;
end;

function u4.Dye(p30) -- Line: 93
    -- upvalues: GuildCrestData (copy), BannerLook (copy)
    local v31 = GuildCrestData.Fade(p30);

    if v31 then
        return v31[1]:Lerp(v31[2], 0.5);
    end;

    return GuildCrestData.Colour(p30) or BannerLook.DyeColour(GuildCrestData.Look(p30));
end;

local function paintSigil(p32, p33, p34) -- Line: 105
    -- upvalues: BannerLook (copy), GuildCrestData (copy), guildSprite (copy)
    BannerLook.Animate(p32, nil);

    if not GuildCrestData.Own("Sigil", p33) then
        return BannerLook.Sprite(p32, "Sigil_" .. p33);
    end;

    local v35 = GuildCrestData.Get("Sigil", p33);

    if not v35.Feat then
        local Anim = v35.Anim;
        local v36 = Anim and Anim.Prefix and GuildCrestData.Frames(Anim.Prefix);

        if not (v36 and (#v36 > 0 and guildSprite(p32, v36[1]))) then
            return guildSprite(p32, "Sigil_" .. p33) ~= nil;
        end;

        BannerLook.Animate(p32, {
            Mode = "Flip",
            Fixed = true,
            Frames = v36,
            Rate = Anim.Rate,
            Resolve = guildSprite
        });

        return true;
    end;

    local FeatSprite = GuildCrestData.FeatSprite;
    local v37 = {
        Sigil = p33
    };

    if p34 then
        p34 = p34.G;
    end;

    v37.G = p34;
    local v38 = FeatSprite("Sigil", v37);
    local v39;

    if v38 == nil then
        v39 = false;
    else
        v39 = guildSprite(p32, v38) ~= nil;
    end;

    return v39;
end;

local function sigilColour(p40) -- Line: 124
    -- upvalues: GuildCrestData (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy)
    local v41 = GuildCrestData.Get("Sigil", p40);

    return v41 and (v41.Anim or v41.Untinted) and Color3_new_ret or Color3_fromRGB_ret2;
end;

local function paintSigilGlow(p42, p43, p44) -- Line: 129
    -- upvalues: GuildCrestData (copy), BannerLook (copy)
    if p42:GetAttribute("BaseColour") == nil then
        p42:SetAttribute("BaseColour", p42.ImageColor3);
        p42:SetAttribute("BaseTransparency", p42.ImageTransparency);
    end;

    local v45 = GuildCrestData.Get("Sigil", p43);
    local v46 = v45 and v45.Anim and v45.Anim.Glow;

    if v45 and v45.Feat then
        v46 = GuildCrestData.GlowColours[GuildCrestData.Variant(p44, v45)];
    end;

    if v46 then
        p42.ImageColor3 = v46;
        p42.Visible = true;
        BannerLook.Animate(p42, {
            Mode = "Breathe",
            Period = 3.2,
            Min = 0.15,
            Max = 0.55,
            Holder = p42.Parent
        });

        return;
    end;

    BannerLook.Animate(p42, nil);
    p42.ImageColor3 = p42:GetAttribute("BaseColour");
    p42.ImageTransparency = p42:GetAttribute("BaseTransparency");
    p42.Visible = p43 == "Boss";
end;

local function guildLayer(p47, p48, p49, p50, p51, p52, p53) -- Line: 151
    -- upvalues: GuildCrestData (copy), BannerLook (copy), guildSprite (copy), Color3_new_ret (copy)
    local v54 = p47:FindFirstChild(p48);

    if p49 then
        p49 = p53 ~= nil and { p49 } or GuildCrestData.Frames(p49);
    end;

    local v55 = p49 and p49[1] and GuildCrestData.Sprite(p49[1]);

    if not v55 then
        if v54 then
            v54.Visible = false;
            BannerLook.Animate(v54, nil);
        end;

        return;
    end;

    if not v54 then
        v54 = Instance.new("ImageLabel");
        v54.Name = p48;
        v54.BackgroundTransparency = 1;
        v54.BorderSizePixel = 0;
        v54.Parent = p47;
    end;

    guildSprite(v54, p49[1]);
    v54.ImageColor3 = Color3_new_ret;
    v54.ImageTransparency = 0;
    v54.ZIndex = p51;
    v54.Size = UDim2.fromOffset(v55[3] * p52, v55[4] * p52);
    v54.Position = UDim2.fromOffset(v55[5] * p52, v55[6] * p52);
    v54.Visible = true;

    if p53 == "Static" then
        BannerLook.Animate(v54, nil);

        return;
    end;

    if p53 then
        BannerLook.Animate(v54, {
            Mode = "Breathe",
            Period = p53.Period,
            Min = p53.Min,
            Max = p53.Max,
            Holder = p47
        });

        return;
    end;

    BannerLook.Animate(v54, {
        Mode = "Flip",
        Fixed = true,
        Frames = p49,
        Rate = p50,
        Resolve = guildSprite
    });
end;

local function paintPieces(p56, p57, p58) -- Line: 185
    -- upvalues: GuildCrestData (copy), u4 (copy), fadeSequence (copy), Color3_new_ret (copy), guildSprite (copy), guildLayer (copy), u1 (copy), u2 (copy)
    local Look = p56.Look;
    local v59 = p57.End or "Swallow";
    local v60 = GuildCrestData.Shape(v59);
    local v61 = GuildCrestData.Fade(p57);
    local v62 = u4.Dye(p57);
    local Color3_new_ret2 = Color3.new(v62.R * 0.5, v62.G * 0.5, v62.B * 0.5);
    local BannerCloth = Look:FindFirstChild("BannerCloth");

    if v61 and BannerCloth then
        local Fade = BannerCloth:FindFirstChild("Fade");

        if not Fade then
            Fade = Instance.new("UIGradient");
            Fade.Name = "Fade";
            Fade.Rotation = 90;
            Fade.Parent = BannerCloth;
        end;

        Fade.Color = fadeSequence(v61);
        BannerCloth.ImageColor3 = Color3_new_ret;
        local BannerPattern = Look:FindFirstChild("BannerPattern");

        if BannerPattern then
            BannerPattern.ImageColor3 = Color3_new_ret2;
        end;
    elseif BannerCloth and GuildCrestData.Colour(p57) then
        BannerCloth.ImageColor3 = v62;
    end;

    local GuildPattern = Look:FindFirstChild("GuildPattern");
    local v63 = GuildCrestData.Get("Pattern", p57.Pattern);
    local v64, v65 = GuildCrestData.FeatSprite("Pattern", p57);

    if not v64 then
        if GuildCrestData.Own("Pattern", p57.Pattern) then
            v64 = GuildCrestData.EndSprite("Pattern_" .. p57.Pattern, v59) or nil;
        else
            v64 = nil;
        end;
    end;

    local v66;

    if v64 then
        v66 = GuildCrestData.Sprite(v64);
    else
        v66 = v64;
    end;

    if v66 then
        if not GuildPattern then
            GuildPattern = Instance.new("ImageLabel");
            GuildPattern.Name = "GuildPattern";
            GuildPattern.BackgroundTransparency = 1;
            GuildPattern.BorderSizePixel = 0;
            GuildPattern.Parent = Look;
        end;

        guildSprite(GuildPattern, v64);
        GuildPattern.ZIndex = p56.ZIndex + 1;
        GuildPattern.Size = UDim2.fromOffset(v66[3] * p58, v66[4] * p58);
        GuildPattern.Position = UDim2.fromOffset((4 + v66[5]) * p58, (18 + v66[6]) * p58);

        if v63.Untinted then
            Color3_new_ret2 = Color3_new_ret or Color3_new_ret2;
        end;

        GuildPattern.ImageColor3 = Color3_new_ret2;
        GuildPattern.Visible = true;
    elseif GuildPattern then
        GuildPattern.Visible = false;
    end;

    local v67 = GuildCrestData.Own("End", v59);
    local v68, v69 = GuildCrestData.FeatSprite("Trim", p57, v59);
    local v70 = (GuildCrestData.Own("Trim", p57.Trim) or v67) and Look:FindFirstChild("BannerTrim");
    local v71 = v70 and (v68 or (GuildCrestData.EndSprite("Trim_" .. p57.Trim, v59) or GuildCrestData.EndSprite("Trim_Brass", v59)));

    if v71 then
        guildSprite(v70, v71);
    end;

    if v67 and BannerCloth then
        guildSprite(BannerCloth, "Cloth_" .. v60);
    end;

    local v72, v73 = GuildCrestData.FeatSprite("End", p57);
    guildLayer(Look, "GuildPatternGlow", v65, nil, p56.ZIndex + 2, p58, v65 and u1 or nil);
    guildLayer(Look, "GuildFeatTrimGlow", v69, nil, p56.ZIndex + 4, p58, v69 and u1 or nil);
    guildLayer(Look, "GuildFeatHem", v72, nil, p56.ZIndex + 5, p58, v72 and "Static" or nil);
    guildLayer(Look, "GuildFeatHemGlow", v73, nil, p56.ZIndex + 6, p58, v73 and u1 or nil);
    local v74, v75 = GuildCrestData.FeatSprite("Frame", p57, v59);
    guildLayer(Look, "GuildSmoulder", v74, nil, p56.ZIndex + 6, p58, v74 and "Static" or nil);
    guildLayer(Look, "GuildSmoulderGlow", v75, nil, p56.ZIndex + 7, p58, v75 and u2 or nil);
    local Anim = (GuildCrestData.Get("Trim", p57.Trim) or {}).Anim;

    if v63 then
        v63 = v63.Anim;
    end;

    local Anim2 = (GuildCrestData.Get("End", v59) or {}).Anim;
    local v76;

    if v63 then
        v76 = v63.Prefix;
    else
        v76 = v63;
    end;

    if v63 then
        v63 = v63.Rate;
    end;

    guildLayer(Look, "GuildPatternFx", v76, v63, p56.ZIndex + 2, p58);
    local v77;

    if Anim then
        v77 = Anim.Corona;
    else
        v77 = Anim;
    end;

    local v78;

    if Anim then
        v78 = Anim.Rate;
    else
        v78 = Anim;
    end;

    guildLayer(Look, "GuildCorona", v77, v78, p56.ZIndex + 2, p58);
    local v79;

    if Anim then
        v79 = Anim.Glow;
    else
        v79 = Anim;
    end;

    guildLayer(Look, "GuildTrimGlow", v79, nil, p56.ZIndex + 4, p58, Anim);
    local v80;

    if Anim2 then
        v80 = Anim2.Prefix;
    else
        v80 = Anim2;
    end;

    if Anim2 then
        Anim2 = Anim2.Rate;
    end;

    guildLayer(Look, "GuildHem", v80, Anim2, p56.ZIndex + 5, p58);
end;

local function paintFrame(p81, p82, p83) -- Line: 263
    -- upvalues: BannerLook (copy)
    local v84 = p82.Frame == "Gilded";
    local GildBack = p81:FindFirstChild("GildBack");

    if GildBack then
        GildBack.Visible = v84;
    end;

    local Gild = p81:FindFirstChild("Gild");

    if not Gild then
        return;
    end;

    Gild.Visible = v84;

    if Gild:GetAttribute("BaseImage") ~= nil then
        Gild.Image = Gild:GetAttribute("BaseImage");
        Gild.ImageRectOffset = Vector2.zero;
        Gild.ImageRectSize = Vector2.zero;
        Gild.SliceCenter = Gild:GetAttribute("BaseSlice");
        Gild.SliceScale = Gild:GetAttribute("BaseScale");
        Gild.ImageColor3 = Gild:GetAttribute("BaseColour");
    end;

    local DreadGlow = Gild:FindFirstChild("DreadGlow");

    if DreadGlow then
        BannerLook.Animate(DreadGlow, nil);
        DreadGlow:Destroy();
    end;
end;

local function paintFinials(p85, p86, p87) -- Line: 287
    -- upvalues: GuildCrestData (copy), guildSprite (copy), Color3_new_ret (copy), BannerLook (copy)
    local v88, v89 = GuildCrestData.FinialArt(p86);

    for _, v in { "L", "R" } do
        local v90 = p85:FindFirstChild("Finial" .. v);

        if v90 and v90:IsA("ImageLabel") then
            if v90:GetAttribute("BaseImage") == nil then
                v90:SetAttribute("BaseImage", v90.Image);
                v90:SetAttribute("BaseSize", v90.Size);
                v90:SetAttribute("BasePosition", v90.Position);
            end;

            local Attribute = v90:GetAttribute("BaseSize");
            local Attribute2 = v90:GetAttribute("BasePosition");
            local FinialGlow = v90:FindFirstChild("FinialGlow");
            local v91;

            if v88 then
                v91 = guildSprite(v90, v88 .. "_" .. v);
            else
                v91 = v88;
            end;

            if v91 then
                local Vector2_new_ret = Vector2.new(Attribute2.X.Offset + Attribute.X.Offset / 2, Attribute2.Y.Offset + Attribute.Y.Offset / 2);
                local v92 = Vector2.new(v91[3], v91[4]) * p87;
                v90.Size = UDim2.fromOffset(v92.X, v92.Y);
                v90.Position = UDim2.fromOffset(math.floor(Vector2_new_ret.X - v92.X / 2), (math.floor(Vector2_new_ret.Y - v92.Y / 2)));
                v90.ImageColor3 = Color3_new_ret;

                if v89 then
                    if not FinialGlow then
                        FinialGlow = Instance.new("ImageLabel");
                        FinialGlow.Name = "FinialGlow";
                        FinialGlow.BackgroundTransparency = 1;
                        FinialGlow.BorderSizePixel = 0;
                        FinialGlow.Size = UDim2.fromScale(1, 1);
                        FinialGlow.Parent = v90;
                    end;

                    guildSprite(FinialGlow, v89 .. "_" .. v);
                    FinialGlow.ZIndex = v90.ZIndex;
                    FinialGlow.Visible = true;
                    BannerLook.Animate(FinialGlow, {
                        Mode = "Breathe",
                        Period = 3.4,
                        Min = 0.15,
                        Max = 0.95,
                        Holder = p85
                    });
                elseif FinialGlow then
                    FinialGlow.Visible = false;
                    BannerLook.Animate(FinialGlow, nil);
                end;
            else
                v90.Image = v90:GetAttribute("BaseImage");
                v90.ImageRectOffset = Vector2.zero;
                v90.ImageRectSize = Vector2.zero;
                v90.Size = Attribute;
                v90.Position = Attribute2;

                if FinialGlow then
                    FinialGlow.Visible = false;
                    BannerLook.Animate(FinialGlow, nil);
                end;
            end;
        end;
    end;
end;

local function paintRod(u93, p94, p95, u96) -- Line: 337
    -- upvalues: GuildCrestData (copy), u3 (copy), spritePart (copy), numeralParts (copy), numeralText (copy), Color3_fromRGB_ret3 (copy), BannerLook (copy), guildSprite (copy)
    local v97 = GuildCrestData.SeasonShow(p95);
    local v98 = {};

    if v97 and v97.Kind == "Plate" then
        local v99 = v97.List[1];
        local v100 = u3[v99.Tier] or u3.Marked;
        local Vector2_new_ret = Vector2.new(42, 116);
        local v101 = spritePart("Plate_" .. v99.Tier, Vector2_new_ret, {
            Z = 0
        });
        table.insert(v98, v101);

        if v99.Tier == "Crowned" then
            local v102 = spritePart("PlateGlow_Crowned", Vector2_new_ret, {
                Z = 1,
                Breathe = {
                    Period = 3.2,
                    Min = 0.1,
                    Max = 0.9
                }
            });
            table.insert(v98, v102);
        end;

        numeralParts(v98, numeralText(v99.Season, 15), Vector2_new_ret, v100[1], Color3_fromRGB_ret3, 2);
    end;

    BannerLook.Pieces(p94.Look, "GuildSeasonPlate", v98, {
        Scale = u96,
        ZIndex = p94.ZIndex + 7,
        Holder = p94.Look
    });
    local Rod = u93:FindFirstChild("Rod");

    if not Rod then
        return;
    end;

    local Vector2_new_ret = Vector2.new(Rod.Position.X.Offset + Rod.Size.X.Offset / 2, Rod.Position.Y.Offset + Rod.Size.Y.Offset / 2);
    local v103 = {};
    local v104, v105 = GuildCrestData.FeatSprite("Rod", p95);

    if v104 then
        local v106 = spritePart(v104, Vector2.zero, {
            Z = 2
        });
        table.insert(v103, v106);

        if v105 then
            local v107 = spritePart(v105, Vector2.zero, {
                Z = 3,
                Breathe = {
                    Period = 3,
                    Min = 0.15,
                    Max = 0.9
                }
            });
            table.insert(v103, v107);
        end;
    end;

    local function finial(p108, p109) -- Line: 362
        -- upvalues: u93 (copy), Vector2_new_ret (copy), u96 (copy)
        local v110 = u93:FindFirstChild(p108);

        if v110 then
            return Vector2.new(math.floor((v110.Position.X.Offset + v110.Size.X.Offset / 2 - Vector2_new_ret.X) / u96), (math.floor((v110.Position.Y.Offset + v110.Size.Y.Offset - Vector2_new_ret.Y) / u96)));
        end;

        return p109;
    end;

    if v97 and v97.Kind == "Coins" then
        local v111 = finial("FinialR", Vector2.new(49, 5));
        local v112 = v111.Y - 1;

        for i = #v97.List, 1, -1 do
            local v113 = v97.List[i];
            local v114 = u3[v113.Tier] or u3.Marked;
            local v115 = spritePart("Link", Vector2.new(v111.X, v112), {
                Z = 0
            });
            table.insert(v103, v115);
            local v116 = v112 + 4;
            local Vector2_new_ret2 = Vector2.new(v111.X, v116 + 7);
            local v117 = spritePart("Coin_" .. v113.Tier, Vector2_new_ret2, {
                Z = 1
            });
            table.insert(v103, v117);

            if v113.Tier == "Crowned" then
                local v118 = spritePart("CoinGlow_Crowned", Vector2_new_ret2, {
                    Z = 2,
                    Breathe = {
                        Period = 3.4,
                        Min = 0.1,
                        Max = 0.85,
                        Phase = i * 0.7
                    }
                });
                table.insert(v103, v118);
            end;

            numeralParts(v103, numeralText(v113.Season, 9), Vector2_new_ret2, v114[2], v114[1], 3);
            v112 = v116 + 14;
            local _ = i;
        end;
    elseif v97 and v97.Kind == "Ribbons" then
        local v119 = finial("FinialL", Vector2.new(-49, 5));

        for i, v in v97.List do
            local v120 = spritePart("Ribbon_" .. v.Tier .. "_1", Vector2.new(v119.X + (#v97.List > 1 and (i == 1 and -3 or 3) or 0), v119.Y + 3), {
                Z = 0,
                Frames = GuildCrestData.Frames("Ribbon_" .. v.Tier .. "_"),
                Rate = i == 1 and 9 or 11,
                Resolve = guildSprite
            });
            table.insert(v103, v120);
        end;

        local v121 = v97.List[#v97.List];

        if v121 then
            local v122 = spritePart("Knot_" .. v121.Tier, Vector2.new(v119.X, v119.Y + 3), {
                Z = 2
            });
            table.insert(v103, v122);
        end;
    end;

    BannerLook.Pieces(u93, "GuildRodPieces", v103, {
        Scale = u96,
        ZIndex = Rod.ZIndex + 2,
        Origin = Vector2_new_ret
    });
end;

function u4.Paint(p123, p124, p125, p126) -- Line: 397
    -- upvalues: GuildCrestData (copy), u4 (copy), BannerLook (copy), paintPieces (copy), paintSigil (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy), paintSigilGlow (copy), paintFrame (copy), paintFinials (copy), paintRod (copy)
    local v127 = GuildCrestData.Clean(u4.Decode(p124), p125, p126);
    local Cloth = p123:FindFirstChild("Cloth", true);

    if not Cloth then
        return v127;
    end;

    local v128 = GuildCrestData.Look(v127);
    local v129 = Cloth.Size.X.Offset / 84;
    BannerLook.Compose(Cloth.Look, v128, {
        Spot = "L",
        Scale = v129,
        ZIndex = Cloth.ZIndex,
        AuraSpec = GuildCrestData.AuraSpec(v127)
    });
    paintPieces(Cloth, v127, v129);
    local Sigil = Cloth:FindFirstChild("Sigil");

    if Sigil then
        BannerLook.Animate(Sigil, nil);

        if v127.Sigil == "Boss" or not paintSigil(Sigil, v127.Sigil, v127) then
            Sigil.Image = "rbxassetid://71133144051659";
            Sigil.ImageRectOffset = Vector2.zero;
            Sigil.ImageRectSize = Vector2.zero;
            Sigil.ImageColor3 = Color3_fromRGB_ret;
        else
            local v130 = GuildCrestData.Get("Sigil", v127.Sigil);
            Sigil.ImageColor3 = v130 and (v130.Anim or v130.Untinted) and Color3_new_ret or Color3_fromRGB_ret2;
        end;
    end;

    local SigilGlow = Cloth:FindFirstChild("SigilGlow");

    if SigilGlow then
        paintSigilGlow(SigilGlow, v127.Sigil, v127);
    end;

    local v131;

    if GuildCrestData.Own("End", v127.End) then
        v131 = GuildCrestData.Tassels(v127);
    else
        v131 = BannerLook.Tassels(v128);
    end;

    for _, descendant in p123:GetDescendants() do
        if descendant.Name == "TasselL" or descendant.Name == "TasselR" then
            descendant.Visible = v131 == "Corners";
        elseif descendant.Name == "TasselMid" then
            descendant.Visible = v131 == "Middle";
        end;
    end;

    paintFrame(p123, v127, v129);
    paintFinials(p123, v127, v129);
    paintRod(p123, Cloth, v127, v129);

    return v127;
end;

return u4;
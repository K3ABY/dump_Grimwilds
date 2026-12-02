-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TitleData = require(ReplicatedStorage.Data.TitleData);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(255, 236, 180);
local Color3_fromRGB_ret2 = Color3.fromRGB(110, 70, 30);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 150, 160);
local Color3_fromRGB_ret4 = Color3.fromRGB(34, 34, 40);
local Color3_fromRGB_ret5 = Color3.fromRGB(110, 110, 122);
local u1 = {
    { Color3.fromRGB(255, 236, 214), Color3.fromRGB(255, 170, 150), Color3.fromRGB(214, 120, 110) },
    { Color3.fromRGB(255, 240, 196), Color3.fromRGB(246, 204, 112), Color3.fromRGB(214, 150, 56) }
};
local u2 = {};
local u3 = {};
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = setmetatable({}, {
    __mode = "k"
});
local u6 = nil;
local u7 = 0;

local function along(p8, p9) -- Line: 32
    local v10 = #p8;

    if v10 == 1 then
        return p8[1];
    end;

    local v11 = math.clamp(p9, 0, 1) * (v10 - 1);
    local math_floor_ret = math.floor(v11);
    local math_min_ret = math.min(math_floor_ret, v10 - 2);

    return p8[math_min_ret + 1]:Lerp(p8[math_min_ret + 2], v11 - math_min_ret);
end;

local function around(p12, p13) -- Line: 42
    local v14 = #p12;
    local v15 = p13 % 1 * v14;
    local math_floor_ret = math.floor(v15);

    return p12[math_floor_ret % v14 + 1]:Lerp(p12[(math_floor_ret + 1) % v14 + 1], v15 - math_floor_ret);
end;

local function sample(p16, p17, p18, p19) -- Line: 49
    -- upvalues: along (copy), around (copy)
    if p16.Flicker then
        local v20 = math.noise(p17 * 2.3, p18 * (p16.Speed or 2), p19) * p16.Flicker;

        return along(p16.Palette, p17 + v20);
    end;

    if p16.Cycle or p16.Band then
        return around(p16.Palette, p17 * (p16.Span or 0.5) - p18 * (p16.Speed or 0.12));
    end;

    return along(p16.Palette, p17);
end;

local function build(p21, p22, p23) -- Line: 60
    -- upvalues: sample (copy)
    local v24 = {};
    table.insert(v24, 0);
    table.insert(v24, 0.1);
    table.insert(v24, 0.2);
    table.insert(v24, 0.3);
    table.insert(v24, 0.4);
    table.insert(v24, 0.5);
    table.insert(v24, 0.6);
    table.insert(v24, 0.7);
    table.insert(v24, 0.8);
    table.insert(v24, 0.9);
    table.insert(v24, 1);
    table.sort(v24);
    local v25 = -1;
    local v26 = {};

    for _, v in v24 do
        if v - v25 > 0.003 or v == 1 then
            local v27 = sample(p21, v, p22, p23);

            if v ~= 1 or (#v26 <= 0 or v26[#v26].Time < 1) then
                table.insert(v26, ColorSequenceKeypoint.new(v, v27));
                v25 = v;
            end;
        end;
    end;

    return ColorSequence.new(v26);
end;

local function bounds(p28) -- Line: 81
    local AbsoluteSize = p28.AbsoluteSize;
    local TextBounds = p28.TextBounds;
    local v29 = TextBounds.X / math.max(AbsoluteSize.X, 1);
    local math_clamp_ret = math.clamp(v29, 0, 1);
    local v30 = TextBounds.Y / math.max(AbsoluteSize.Y, 1);

    return math_clamp_ret, math.clamp(v30, 0, 1), TextBounds.X / math.max(TextBounds.Y, 1);
end;

local function centre(p31, p32, p33) -- Line: 87
    local v34 = 0.5;
    local v35 = 0.5;

    if p31.TextXAlignment == Enum.TextXAlignment.Left then
        v34 = p32 / 2;
    elseif p31.TextXAlignment == Enum.TextXAlignment.Right then
        v34 = 1 - p32 / 2;
    end;

    if p31.TextYAlignment == Enum.TextYAlignment.Top then
        return v34, p33 / 2;
    end;

    if p31.TextYAlignment == Enum.TextYAlignment.Bottom then
        v35 = 1 - p33 / 2;
    end;

    return v34, v35;
end;

local function beatAt(p36, p37) -- Line: 102
    local u38 = p37 % (p36.Period or 2.6);
    local u39 = p36.Rise or 0.22;
    local u40 = p36.Fall or 0.7;

    local function pulse(p41) -- Line: 107
        -- upvalues: u38 (copy), u39 (copy), u40 (copy)
        local v42 = u38 - p41;

        if v42 < 0 or u39 + u40 < v42 then
            return 0;
        end;

        if v42 < u39 then
            return math.sin(v42 / u39 * 3.141592653589793 / 2) ^ 2;
        end;

        return math.cos((v42 - u39) / u40 * 3.141592653589793 / 2) ^ 2;
    end;

    local v43 = u38 - 0;
    local v44;

    if v43 < 0 or u39 + u40 < v43 then
        v44 = 0;
    elseif v43 < u39 then
        v44 = math.sin(v43 / u39 * 3.141592653589793 / 2) ^ 2;
    else
        v44 = math.cos((v43 - u39) / u40 * 3.141592653589793 / 2) ^ 2;
    end;

    local v45 = u38 - (p36.Gap or 0.3);
    local v46;

    if v45 < 0 or u39 + u40 < v45 then
        v46 = 0;
    elseif v45 < u39 then
        v46 = math.sin(v45 / u39 * 3.141592653589793 / 2) ^ 2;
    else
        v46 = math.cos((v45 - u39) / u40 * 3.141592653589793 / 2) ^ 2;
    end;

    return math.clamp(v44 + v46 * (p36.Second or 0.6), 0, 1);
end;

local function brighten(p47, p48, p49) -- Line: 118
    if p49 <= 0.01 then
        return p47;
    end;

    local v50 = {};

    for _, v in p47.Keypoints do
        table.insert(v50, ColorSequenceKeypoint.new(v.Time, v.Value:Lerp(p48, p49)));
    end;

    return ColorSequence.new(v50);
end;

local function pixel(p51, p52) -- Line: 127
    local Frame = Instance.new("Frame");
    Frame.Name = p52;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromOffset(2, 2);
    Frame.ZIndex = p51.ZIndex;
    Frame.Parent = p51;

    return Frame;
end;

local function marquee(p53, p54, p55) -- Line: 137
    -- upvalues: centre (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local AbsoluteSize = p53.AbsoluteSize;
    local TextBounds = p53.TextBounds;
    local v56 = TextBounds.X / math.max(AbsoluteSize.X, 1);
    local math_clamp_ret = math.clamp(v56, 0, 1);
    local v57 = TextBounds.Y / math.max(AbsoluteSize.Y, 1);
    local math_clamp_ret2 = math.clamp(v57, 0, 1);
    local v58 = TextBounds.X / math.max(TextBounds.Y, 1);
    local math_floor_ret = math.floor(v58 * 14 / 7);
    local math_max_ret = math.max(3, math_floor_ret);
    local Row = p54.Row;

    if not Row then
        Row = Instance.new("Frame");
        Row.Name = "TitleMarquee";
        Row.BackgroundTransparency = 1;
        Row.AnchorPoint = Vector2.new(0.5, 0);
        Row.ZIndex = p53.ZIndex;
        Row.Parent = p53;
        p54.Row = Row;
        p54.Bulbs = {};
    end;

    local v59, v60 = centre(p53, math_clamp_ret, math_clamp_ret2);
    Row.Position = UDim2.new(v59, 0, v60 + math_clamp_ret2 / 2, 1);
    Row.Size = UDim2.new(math_clamp_ret, 0, 0, 2);

    for i = #p54.Bulbs + 1, math_max_ret do
        local Bulbs = p54.Bulbs;
        local Frame = Instance.new("Frame");
        Frame.Name = "Bulb";
        Frame.BorderSizePixel = 0;
        Frame.Size = UDim2.fromOffset(2, 2);
        Frame.ZIndex = Row.ZIndex;
        Frame.Parent = Row;
        table.insert(Bulbs, Frame);
        local _ = i;
    end;

    local math_floor_ret2 = math.floor(p55 / 0.16);

    for i, v in p54.Bulbs do
        v.Visible = i <= math_max_ret;

        if i <= math_max_ret then
            local v61 = (i + math_floor_ret2) % 3 == 0;
            v.Position = UDim2.new((i - 0.5) / math_max_ret, -1, 0, 0);
            v.BackgroundColor3 = v61 and Color3_fromRGB_ret or Color3_fromRGB_ret2;
            v.BackgroundTransparency = v61 and 0 or 0.4;
        end;
    end;
end;

local function encore(p62, p63, p64) -- Line: 169
    -- upvalues: centre (copy), u1 (copy)
    local math_min_ret = math.min(p64 - (p63.Last or p64), 0.1);
    p63.Last = p64;
    p63.Sparks = p63.Sparks or {};
    p63.Spare = p63.Spare or {};

    if (p63.NextPop or 0) <= p64 then
        p63.NextPop = p64 + 0.9 + math.random() * 0.8;
        local AbsoluteSize = p62.AbsoluteSize;
        local TextBounds = p62.TextBounds;
        local v65 = TextBounds.X / math.max(AbsoluteSize.X, 1);
        local math_clamp_ret = math.clamp(v65, 0, 1);
        local v66 = TextBounds.Y / math.max(AbsoluteSize.Y, 1);
        local math_clamp_ret2 = math.clamp(v66, 0, 1);
        local _ = TextBounds.X / math.max(TextBounds.Y, 1);
        local v67, v68 = centre(p62, math_clamp_ret, math_clamp_ret2);
        local v69 = (math.random() - 0.5) * math_clamp_ret * 0.8;
        local v70 = v68 - math_clamp_ret2 / 2;
        local v71 = -3 - math.random() * 6;
        local v72 = u1[math.random(#u1)];

        for i = 1, 10 do
            local v73 = i / 10 * 3.141592653589793 * 2;
            local table_remove_ret = table.remove(p63.Spare);

            if not table_remove_ret then
                table_remove_ret = Instance.new("Frame");
                table_remove_ret.Name = "TitleSpark";
                table_remove_ret.BorderSizePixel = 0;
                table_remove_ret.Size = UDim2.fromOffset(2, 2);
                table_remove_ret.ZIndex = p62.ZIndex;
                table_remove_ret.Parent = p62;
            end;

            local Sparks = p63.Sparks;
            local v74 = {
                X = 0,
                Age = 0,
                Frame = table_remove_ret,
                Sx = v67 + v69,
                Sy = v70,
                Y = v71,
                Vx = math.cos(v73) * 26,
                Vy = math.sin(v73) * 26,
                Palette = v72
            };
            table.insert(Sparks, v74);
            local _ = i;
        end;
    end;

    for i = #p63.Sparks, 1, -1 do
        local v75 = p63.Sparks[i];
        v75.Age = v75.Age + math_min_ret;
        local v76 = v75.Age / 0.7;
        local v77;

        if v76 >= 1 then
            v75.Frame.Visible = false;
            table.insert(p63.Spare, v75.Frame);
            table.remove(p63.Sparks, i);
            v77 = i;
        else
            v75.Vy = v75.Vy + math_min_ret * 30;
            v75.X = v75.X + v75.Vx * math_min_ret;
            v75.Y = v75.Y + v75.Vy * math_min_ret;
            v75.Frame.Visible = true;
            v75.Frame.Position = UDim2.new(v75.Sx, math.round(v75.X), v75.Sy, (math.round(v75.Y)));
            local Frame = v75.Frame;
            local Palette = v75.Palette;
            local v78 = #v75.Palette;
            local v79 = math.floor(v76 * #v75.Palette) + 1;
            Frame.BackgroundColor3 = Palette[math.min(v78, v79)];
            v75.Frame.BackgroundTransparency = 1 - math.round((1 - v76) * 4) / 4;
            v77 = i;
        end;
    end;
end;

local function void(p80, p81, p82) -- Line: 208
    -- upvalues: centre (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), Color3_fromRGB_ret4 (copy)
    local Void = p81.Effect.Void;
    local math_min_ret = math.min(p82 - (p81.VoidLast or p82), 0.1);
    p81.VoidLast = p82;
    p81.Motes = p81.Motes or {};
    p81.MoteSpare = p81.MoteSpare or {};
    local AbsoluteSize = p80.AbsoluteSize;
    local TextBounds = p80.TextBounds;
    local v83 = TextBounds.X / math.max(AbsoluteSize.X, 1);
    local math_clamp_ret = math.clamp(v83, 0, 1);
    local v84 = TextBounds.Y / math.max(AbsoluteSize.Y, 1);
    local math_clamp_ret2 = math.clamp(v84, 0, 1);
    local _ = TextBounds.X / math.max(TextBounds.Y, 1);
    local v85, v86 = centre(p80, math_clamp_ret, math_clamp_ret2);

    if (p81.NextMote or 0) <= p82 then
        p81.NextMote = p82 + (Void.Every or 0.09) * (0.6 + math.random() * 0.8);
        local v87 = math.random() < 0.5 and -1 or 1;
        local v88 = v85 + (math.random() - 0.5) * math_clamp_ret * 1.15;
        local v89 = v86 + v87 * math_clamp_ret2 * (0.65 + math.random() * 0.55);
        local table_remove_ret = table.remove(p81.MoteSpare);

        if not table_remove_ret then
            table_remove_ret = Instance.new("Frame");
            table_remove_ret.Name = "TitleMote";
            table_remove_ret.BorderSizePixel = 0;
            table_remove_ret.Size = UDim2.fromOffset(2, 2);
            table_remove_ret.ZIndex = p80.ZIndex;
            table_remove_ret.Parent = p80;
        end;

        local v90 = math.random() < 0.4 and 2 or (Void.Size or 2);
        table_remove_ret.Size = UDim2.fromOffset(v90, v90);
        local Motes = p81.Motes;
        local v91 = {
            Age = 0,
            Frame = table_remove_ret,
            Sx = v88,
            Sy = v89,
            Tx = v85 + (v88 - v85) * 0.55,
            Ty = v86 + (math.random() - 0.5) * math_clamp_ret2 * 0.3,
            Life = (Void.Life or 1.1) * (0.8 + math.random() * 0.4),
            Sway = math.random() * 6.28
        };
        table.insert(Motes, v91);
    end;

    for i = #p81.Motes, 1, -1 do
        local v92 = p81.Motes[i];
        v92.Age = v92.Age + math_min_ret;
        local v93 = v92.Age / v92.Life;
        local v94;

        if v93 >= 1 then
            v92.Frame.Visible = false;
            table.insert(p81.MoteSpare, v92.Frame);
            table.remove(p81.Motes, i);
            v94 = i;
        else
            local v95 = v93 * v93;
            local v96 = v92.Sx + (v92.Tx - v92.Sx) * v95;
            local v97 = v92.Sy + (v92.Ty - v92.Sy) * v95;
            local v98 = math.sin(v92.Sway + p82 * 3) * (1 - v93) * 2;
            v92.Frame.Visible = true;
            v92.Frame.Position = UDim2.new(v96, math.round(v98), v97, 0);
            v92.Frame.BackgroundColor3 = v93 < 0.5 and Color3_fromRGB_ret3:Lerp(Color3_new_ret, v93 * 2) or Color3_new_ret:Lerp(Color3_fromRGB_ret4, (v93 - 0.5) * 2);
            local Frame = v92.Frame;
            local v99 = math.sin(3.141592653589793 * v93) * 4;
            Frame.BackgroundTransparency = 1 - math.round(v99) / 4;
            v94 = i;
        end;
    end;
end;

local u100 = setmetatable({}, {
    __mode = "k"
});

local function laidOut(p101) -- Line: 257
    return p101:FindFirstChildWhichIsA("UIGridStyleLayout") ~= nil;
end;

local function fireBox(p102) -- Line: 261
    -- upvalues: u100 (copy)
    local v103 = u100[p102];

    if v103 and v103.Parent then
        return v103;
    end;

    local Parent = p102.Parent;
    local v104 = p102;

    while Parent:FindFirstChildWhichIsA("UIGridStyleLayout") ~= nil and (Parent.Parent and Parent.Parent:IsA("GuiBase2d")) do
        p102 = Parent;
        Parent = Parent.Parent;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "TitleFire";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.zero;
    Frame.ZIndex = p102.ZIndex - 1;
    Frame:SetAttribute("Scale", 1);
    Frame.Parent = Parent;
    u100[v104] = Frame;

    return Frame;
end;

local function sprite(p105, p106) -- Line: 281
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "TitleFlame";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = p106;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.75);
    ImageLabel.ZIndex = p105.ZIndex;
    ImageLabel.Parent = p105;

    return ImageLabel;
end;

local function burn(p107, p108, p109) -- Line: 292
    -- upvalues: fireBox (copy), centre (copy)
    local Effect = p108.Effect;
    local v110 = fireBox(p107);

    if v110.Size.X.Offset > 1 and v110.AbsoluteSize.X > 0 then
        v110:SetAttribute("Scale", (math.clamp(v110.AbsoluteSize.X / v110.Size.X.Offset, 0.05, 20)));
    end;

    local v111 = v110:GetAttribute("Scale") or 1;
    local v112 = v110.Parent:IsA("GuiObject") and v110.Parent.AbsolutePosition or Vector2.zero;
    local v113 = (p107.AbsolutePosition - v112) / v111;
    local v114 = p107.AbsoluteSize / v111;
    v110.Position = UDim2.fromOffset(v113.X, v113.Y);
    v110.Size = UDim2.fromOffset(math.max(v114.X, 1), (math.max(v114.Y, 1)));
    v110.Visible = true;
    local math_min_ret = math.min(p109 - (p108.FireLast or p109), 0.1);
    p108.FireLast = p109;
    local AbsoluteSize = p107.AbsoluteSize;
    local TextBounds = p107.TextBounds;
    local v115 = TextBounds.X / math.max(AbsoluteSize.X, 1);
    local math_clamp_ret = math.clamp(v115, 0, 1);
    local v116 = TextBounds.Y / math.max(AbsoluteSize.Y, 1);
    local math_clamp_ret2 = math.clamp(v116, 0, 1);
    local _ = TextBounds.X / math.max(TextBounds.Y, 1);
    local v117, v118 = centre(p107, math_clamp_ret, math_clamp_ret2);
    local math_max_ret = math.max(math_clamp_ret2 * v114.Y, 1);
    local v119 = math_clamp_ret * v114.X;
    p108.Fire = p108.Fire or {};
    p108.FireSpare = p108.FireSpare or {
        Flame = {},
        Ember = {}
    };
    local Glow = Effect.Glow;

    if Glow then
        local FireGlow = p108.FireGlow;

        if not FireGlow or FireGlow.Parent ~= v110 then
            FireGlow = Instance.new("ImageLabel");
            FireGlow.Name = "TitleFlame";
            FireGlow.BackgroundTransparency = 1;
            FireGlow.Image = "rbxassetid://4509687978";
            FireGlow.AnchorPoint = Vector2.new(0.5, 0.75);
            FireGlow.ZIndex = v110.ZIndex;
            FireGlow.Parent = v110;
            FireGlow.Name = "TitleGlow";
            FireGlow.AnchorPoint = Vector2.new(0.5, 0.5);
            p108.FireGlow = FireGlow;
        end;

        local v120 = Glow.Breathe and math.sin(p109 / Glow.Breathe * 3.141592653589793 * 2) * 0.5 + 0.5 or math.noise(p109 * 3, p108.Seed) * 0.5 + 0.5;
        FireGlow.Position = UDim2.new(v117, 0, v118, 0);
        FireGlow.Size = UDim2.fromOffset(v119 * (Glow.Width or 1.5), math_max_ret * (Glow.Height or 2.4));
        FireGlow.ImageColor3 = Glow.Colour;
        FireGlow.ImageTransparency = (Glow.Transparency or 0.8) + v120 * (Glow.Flicker or 0.08);
    end;

    for _, v in { "Flames", "Embers" } do
        local v121 = Effect[v];
        local v122 = v .. "Next";

        if v121 and (p108[v122] or 0) <= p109 then
            p108[v122] = p109 + (v121.Every or 0.05) * (0.6 + math.random() * 0.8);
            local v123 = v == "Flames";
            local table_remove_ret = table.remove(p108.FireSpare[v123 and "Flame" or "Ember"]);

            if not table_remove_ret then
                table_remove_ret = Instance.new("ImageLabel");
                table_remove_ret.Name = "TitleFlame";
                table_remove_ret.BackgroundTransparency = 1;
                table_remove_ret.Image = v123 and "rbxassetid://11534281007" or "rbxassetid://4509687978";
                table_remove_ret.AnchorPoint = Vector2.new(0.5, 0.75);
                table_remove_ret.ZIndex = v110.ZIndex;
                table_remove_ret.Parent = v110;
            end;

            local v124 = math_max_ret * (v121.Size or 0.6) * (0.7 + math.random() * 0.6);
            table_remove_ret.Size = UDim2.fromOffset(v124, v124);
            table_remove_ret.Rotation = v123 and (math.random() - 0.5) * 24 or 0;
            table_remove_ret.ImageTransparency = 1;
            table_remove_ret.Visible = true;
            local v125 = v117 + (math.random() - 0.5) * math_clamp_ret * (v123 and 0.92 or 1.05);
            local v126 = v123 and v118 - math_clamp_ret2 * (math.random() * 0.32 - 0.1) or v118 - math_clamp_ret2 * (0.15 + math.random() * 0.3);
            local Fire = p108.Fire;
            local v127 = {
                Age = 0,
                Item = table_remove_ret,
                Flame = v123,
                Spec = v121,
                Sx = v125,
                Sy = v126,
                Life = (v121.Life or 0.6) * (0.75 + math.random() * 0.5),
                Speed = (v121.Rise or 16) * math_max_ret / 30 * (0.7 + math.random() * 0.6),
                Sway = math.random() * 6.28,
                Drift = (math.random() - 0.5) * 2
            };
            table.insert(Fire, v127);
        end;
    end;

    for i = #p108.Fire, 1, -1 do
        local v128 = p108.Fire[i];
        v128.Age = v128.Age + math_min_ret;
        local v129 = v128.Age / v128.Life;
        local v130;

        if v129 >= 1 then
            v128.Item.Visible = false;
            table.insert(p108.FireSpare[v128.Flame and "Flame" or "Ember"], v128.Item);
            table.remove(p108.Fire, i);
            v130 = i;
        else
            local Item = v128.Item;
            local v131 = v128.Spec.Transparency or 0.15;
            local v132 = (math.sin(v128.Sway + p109 * 3) * 0.15 + v128.Drift * v129 * 0.3) * math_max_ret;
            Item.Position = UDim2.new(v128.Sx, v132 * (v128.Flame and 0.2 or 1), v128.Sy, -v128.Speed * v128.Age);
            local Palette = v128.Spec.Palette;
            local v133 = #Palette;
            local v134;

            if v133 == 1 then
                v134 = Palette[1];
            else
                local v135 = math.clamp(v129, 0, 1) * (v133 - 1);
                local math_floor_ret = math.floor(v135);
                local math_min_ret2 = math.min(math_floor_ret, v133 - 2);
                v134 = Palette[math_min_ret2 + 1]:Lerp(Palette[math_min_ret2 + 2], v135 - math_min_ret2);
            end;

            Item.ImageColor3 = v134;

            if v128.Flame then
                local math_floor_ret = math.floor(v129 * 16);
                local math_min_ret2 = math.min(15, math_floor_ret);
                Item.ImageRectSize = Vector2.new(128, 128);
                Item.ImageRectOffset = Vector2.new(math_min_ret2 % 4 * 128, math.floor(math_min_ret2 / 4) * 128);
                Item.ImageTransparency = v131 + (1 - v131) * v129 * v129;
                v130 = i;
            else
                Item.ImageTransparency = 1 - (v129 < 0.15 and v129 / 0.15 or (1 - v129) / 0.85) * (1 - v131);
                v130 = i;
            end;
        end;
    end;

    local Burn = Effect.Burn;

    if Burn then
        local BurnLayer = p108.BurnLayer;

        if not BurnLayer or BurnLayer.Parent ~= p107 then
            BurnLayer = Instance.new("Frame");
            BurnLayer.Name = "TitleBurn";
            BurnLayer.BackgroundTransparency = 1;
            BurnLayer.Size = UDim2.fromScale(1, 1);
            BurnLayer.ZIndex = p107.ZIndex + 1;
            BurnLayer.Parent = p107;
            p108.BurnLayer = BurnLayer;
            p108.Burning = {};
            p108.BurnSpare = {};
        end;

        local v136 = p107.AbsoluteSize.Y / math.max(p107.AbsoluteSize.X, 1);

        if (p108.BurnNext or 0) <= p109 then
            p108.BurnNext = p109 + (Burn.Every or 0.04) * (0.6 + math.random() * 0.8);
            local table_remove_ret = table.remove(p108.BurnSpare);

            if not table_remove_ret then
                table_remove_ret = Instance.new("ImageLabel");
                table_remove_ret.Name = "TitleFlame";
                table_remove_ret.BackgroundTransparency = 1;
                table_remove_ret.Image = "rbxassetid://11534281007";
                table_remove_ret.AnchorPoint = Vector2.new(0.5, 0.75);
                table_remove_ret.ZIndex = BurnLayer.ZIndex;
                table_remove_ret.Parent = BurnLayer;
            end;

            local v137 = math_clamp_ret2 * (Burn.Size or 0.5) * (0.7 + math.random() * 0.6);
            table_remove_ret.Size = UDim2.fromScale(v137 * v136, v137);
            table_remove_ret.Rotation = (math.random() - 0.5) * 20;
            table_remove_ret.ImageTransparency = 1;
            table_remove_ret.Visible = true;
            local Burning = p108.Burning;
            local v138 = {
                Age = 0,
                Item = table_remove_ret,
                Sx = v117 + (math.random() - 0.5) * math_clamp_ret * 0.92,
                Sy = v118 + math_clamp_ret2 * (math.random() * 0.55 - 0.3),
                Life = (Burn.Life or 0.5) * (0.75 + math.random() * 0.5),
                Speed = (Burn.Rise or 8) / 30 * math_clamp_ret2 * (0.7 + math.random() * 0.6)
            };
            table.insert(Burning, v138);
        end;

        local v139 = Burn.Transparency or 0.35;

        for i = #p108.Burning, 1, -1 do
            local v140 = p108.Burning[i];
            v140.Age = v140.Age + math_min_ret;
            local v141 = v140.Age / v140.Life;
            local v142;

            if v141 >= 1 then
                v140.Item.Visible = false;
                table.insert(p108.BurnSpare, v140.Item);
                table.remove(p108.Burning, i);
                v142 = i;
            else
                local Item = v140.Item;
                local math_floor_ret = math.floor(v141 * 16);
                local math_min_ret2 = math.min(15, math_floor_ret);
                Item.Position = UDim2.fromScale(v140.Sx, v140.Sy - v140.Speed * v140.Age);
                local Palette = Burn.Palette;
                local v143 = #Palette;
                local v144;

                if v143 == 1 then
                    v144 = Palette[1];
                else
                    local v145 = math.clamp(v141, 0, 1) * (v143 - 1);
                    local math_floor_ret2 = math.floor(v145);
                    local math_min_ret3 = math.min(math_floor_ret2, v143 - 2);
                    v144 = Palette[math_min_ret3 + 1]:Lerp(Palette[math_min_ret3 + 2], v145 - math_min_ret3);
                end;

                Item.ImageColor3 = v144;
                Item.ImageRectSize = Vector2.new(128, 128);
                Item.ImageRectOffset = Vector2.new(math_min_ret2 % 4 * 128, math.floor(math_min_ret2 / 4) * 128);
                Item.ImageTransparency = v139 + (1 - v139) * v141 * v141;
                v142 = i;
            end;
        end;
    end;
end;

local function rift(p146, p147, p148) -- Line: 423
    -- upvalues: u100 (copy), centre (copy), beatAt (copy), Color3_new_ret (copy)
    local Rift = p147.Effect.Rift;
    local v149 = u100[p146];

    if not v149 then
        return;
    end;

    local math_min_ret = math.min(p148 - (p147.RiftLast or p148), 0.1);
    p147.RiftLast = p148;
    local AbsoluteSize = p146.AbsoluteSize;
    local TextBounds = p146.TextBounds;
    local v150 = TextBounds.X / math.max(AbsoluteSize.X, 1);
    local math_clamp_ret = math.clamp(v150, 0, 1);
    local v151 = TextBounds.Y / math.max(AbsoluteSize.Y, 1);
    local math_clamp_ret2 = math.clamp(v151, 0, 1);
    local _ = TextBounds.X / math.max(TextBounds.Y, 1);
    local v152, v153 = centre(p146, math_clamp_ret, math_clamp_ret2);
    local math_max_ret = math.max(math_clamp_ret2 * v149.Size.Y.Offset, 1);
    local math_max_ret2 = math.max(math_clamp_ret * v149.Size.X.Offset, 1);
    local Beat = p147.Effect.Beat;
    local v154 = Beat and (beatAt(Beat, p148 + p147.Seed) or 0) or 0;
    local v155 = math_max_ret2 * (Rift.Reach or 0.62) + math_max_ret * 0.4;
    local v156 = math_max_ret * (Rift.Height or 1.5);
    p147.Rifts = p147.Rifts or {};
    p147.RiftSpare = p147.RiftSpare or {
        Streak = {},
        Wisp = {}
    };

    if p147.FireGlow and p147.FireGlow.Parent == v149 then
        p147.FireGlow.ZIndex = v149.ZIndex + 1;
    end;

    local Halo = Rift.Halo;

    if Halo then
        local RiftHalo = p147.RiftHalo;

        if not RiftHalo or RiftHalo.Parent ~= v149 then
            RiftHalo = Instance.new("ImageLabel");
            RiftHalo.Name = "TitleFlame";
            RiftHalo.BackgroundTransparency = 1;
            RiftHalo.Image = "rbxassetid://4509687978";
            RiftHalo.AnchorPoint = Vector2.new(0.5, 0.75);
            RiftHalo.ZIndex = v149.ZIndex;
            RiftHalo.Parent = v149;
            RiftHalo.Name = "TitleHalo";
            RiftHalo.AnchorPoint = Vector2.new(0.5, 0.5);
            p147.RiftHalo = RiftHalo;
        end;

        RiftHalo.ZIndex = v149.ZIndex;
        RiftHalo.Position = UDim2.new(v152, 0, v153, 0);
        RiftHalo.Size = UDim2.fromOffset(math_max_ret2 * (Halo.Width or 1.7), math_max_ret * (Halo.Height or 3.4));
        RiftHalo.ImageColor3 = Halo.Colour or Color3_new_ret;
        RiftHalo.ImageTransparency = math.clamp((Halo.Transparency or 0.8) - v154 * (Halo.Beat or 0.12), 0, 1);
    end;

    for i, v in {
        Streak = Rift,
        Wisp = Rift.Wisp
    } do
        local v157 = "Rift" .. i;

        if (p147[v157] or 0) <= p148 then
            p147[v157] = p148 + (v.Every or 0.04) / (1 + v154 * (Rift.Surge or 2)) * (0.6 + math.random() * 0.8);
            local v158 = i == "Streak";
            local table_remove_ret = table.remove(p147.RiftSpare[i]);

            if not table_remove_ret then
                if v158 then
                    table_remove_ret = Instance.new("Frame");
                    table_remove_ret.Name = "TitleStreak";
                    table_remove_ret.BorderSizePixel = 0;
                    table_remove_ret.AnchorPoint = Vector2.new(0.5, 0.5);
                    local UIGradient = Instance.new("UIGradient");
                    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.7, 0.25), NumberSequenceKeypoint.new(1, 0) });
                    UIGradient.Parent = table_remove_ret;
                    table_remove_ret.Parent = v149;
                else
                    table_remove_ret = Instance.new("ImageLabel");
                    table_remove_ret.Name = "TitleFlame";
                    table_remove_ret.BackgroundTransparency = 1;
                    table_remove_ret.Image = "rbxassetid://4509687978";
                    table_remove_ret.AnchorPoint = Vector2.new(0.5, 0.75);
                    table_remove_ret.ZIndex = v149.ZIndex;
                    table_remove_ret.Parent = v149;
                    table_remove_ret.Name = "TitleWisp";
                    table_remove_ret.AnchorPoint = Vector2.new(0.5, 0.5);
                end;
            end;

            table_remove_ret.ZIndex = v149.ZIndex + (v158 and 3 or 2);
            table_remove_ret.Visible = false;
            local v159 = math.random() * 3.141592653589793 * 2;
            local v160 = v158 and 1 + math.random() * 0.25 or 0.75 + math.random() * 0.2;
            local v161 = (math.random() - 0.5) * math_max_ret2 * 0.8;
            local v162 = (math.random() - 0.5) * math_max_ret * 0.4;
            local Rifts = p147.Rifts;
            local v163 = {
                Age = 0,
                Item = table_remove_ret,
                Kind = i,
                Spec = v,
                Sx = math.cos(v159) * v155 * v160 - v161,
                Sy = math.sin(v159) * v156 * v160 - v162,
                Tx = v161,
                Ty = v162,
                Life = (v.Life or 0.9) * (0.75 + math.random() * 0.5),
                Turn = (Rift.Swirl or 1.4) * (0.7 + math.random() * 0.6),
                Size = (v.Size or 1) * (0.7 + math.random() * 0.6)
            };
            table.insert(Rifts, v163);
        end;
    end;

    for i = #p147.Rifts, 1, -1 do
        local v164 = p147.Rifts[i];
        v164.Age = v164.Age + math_min_ret;
        local v165 = v164.Age / v164.Life;
        local v166;

        if v165 >= 1 then
            v164.Item.Visible = false;
            table.insert(p147.RiftSpare[v164.Kind], v164.Item);
            table.remove(p147.Rifts, i);
            v166 = i;
        else
            local Item = v164.Item;
            local v167 = v164.Kind == "Streak";
            local v168 = v165 ^ (v167 and 2.2 or 1.4);
            local v169 = v164.Turn * v168;
            local v170 = 1 - v168;
            local math_cos_ret = math.cos(v169);
            local math_sin_ret = math.sin(v169);
            local v171 = v164.Tx + (v164.Sx * math_cos_ret - v164.Sy * math_sin_ret) * v170;
            local v172 = v164.Ty + (v164.Sx * math_sin_ret + v164.Sy * math_cos_ret) * v170;
            local v173 = v164.Spec.Transparency or 0.1;
            local v174 = v165 < 0.2 and v165 / 0.2 or (v165 > 0.85 and ((1 - v165) / 0.15 or 1) or 1);
            Item.Visible = true;
            Item.Position = UDim2.new(v152, math.round(v171), v153, (math.round(v172)));

            if v167 then
                local v175 = v171 - (v164.Px or v171);
                local v176 = v172 - (v164.Py or v172);

                if v175 * v175 + v176 * v176 > 0.01 then
                    local math_atan2_ret = math.atan2(v176, v175);
                    Item.Rotation = math.deg(math_atan2_ret);
                elseif not v164.Px then
                    local math_atan2_ret = math.atan2(-v164.Sy, -v164.Sx);
                    Item.Rotation = math.deg(math_atan2_ret);
                end;

                local UDim2_fromOffset = UDim2.fromOffset;
                local math_max_ret3 = math.max(2, math_max_ret * (Rift.Length or 0.45) * v164.Size * (0.25 + v168 * 1.5));
                local math_round_ret = math.round(math_max_ret * (Rift.Width or 0.045));
                Item.Size = UDim2_fromOffset(math_max_ret3, (math.max(1, math_round_ret)));
                local Palette = Rift.Palette;
                local v177 = #Palette;
                local v178;

                if v177 == 1 then
                    v178 = Palette[1];
                else
                    local v179 = math.clamp(v165, 0, 1) * (v177 - 1);
                    local math_floor_ret = math.floor(v179);
                    local math_min_ret2 = math.min(math_floor_ret, v177 - 2);
                    v178 = Palette[math_min_ret2 + 1]:Lerp(Palette[math_min_ret2 + 2], v179 - math_min_ret2);
                end;

                Item.BackgroundColor3 = v178;
                Item.BackgroundTransparency = 1 - v174 * (1 - v173);
            else
                local v180 = math_max_ret * v164.Size * (1 - v168 * 0.7);
                Item.Size = UDim2.fromOffset(v180, v180);
                Item.ImageColor3 = v164.Spec.Colour or Color3.new(0, 0, 0);
                Item.ImageTransparency = 1 - v174 * (1 - v173);
            end;

            v164.Px = v171;
            v164.Py = v172;
            v166 = i;
        end;
    end;
end;

local function glyphs(p181, p182, p183) -- Line: 530
    -- upvalues: u100 (copy), centre (copy)
    local Glyphs = p182.Effect.Glyphs;
    local v184 = u100[p181];

    if not v184 then
        return;
    end;

    local v185 = p181;
    local v186 = 1;

    while p181 and not p181:IsA("LayerCollector") do
        local v187 = p181:FindFirstChildOfClass("UIScale");

        if v187 then
            v186 = v186 * v187.Scale;
        end;

        p181 = p181.Parent;
    end;

    local AbsoluteSize = v185.AbsoluteSize;
    local v188 = v185.TextBounds * v186;
    local v189 = v188.X / math.max(AbsoluteSize.X, 1);
    local math_clamp_ret = math.clamp(v189, 0, 1);
    local v190 = v188.Y / math.max(AbsoluteSize.Y, 1);
    local math_clamp_ret2 = math.clamp(v190, 0, 1);
    local v191, v192 = centre(v185, math_clamp_ret, math_clamp_ret2);
    local v193 = math_clamp_ret2 * (Glyphs.Size or 0.8);
    local v194 = v193 * AbsoluteSize.Y / math.max(AbsoluteSize.X, 1);
    local v195 = v194 * (Glyphs.Gap or 0.3);
    local v196 = Glyphs.Breathe and (math.sin(p183 / Glyphs.Breathe * 3.141592653589793 * 2) * 0.5 + 0.5 or 1) or 1;
    p182.Glyphs = p182.Glyphs or {};

    for i, v in { -1, 1 } do
        local v197 = p182.Glyphs[i];

        if not v197 or v197.Parent ~= v184 then
            v197 = Instance.new("ImageLabel");
            v197.Name = "TitleGlyph";
            v197.BackgroundTransparency = 1;
            v197.AnchorPoint = Vector2.new(0.5, 0.5);
            v197.Image = Glyphs.Image;
            v197.ImageRectOffset = Vector2.new(Glyphs.Rect[1], Glyphs.Rect[2]);
            v197.ImageRectSize = Vector2.new(Glyphs.Rect[3], Glyphs.Rect[4]);
            v197.ResampleMode = Enum.ResamplerMode.Pixelated;
            v197.Parent = v184;
            p182.Glyphs[i] = v197;
        end;

        v197.ZIndex = v184.ZIndex + 2;
        v197.Size = UDim2.fromScale(v194, v193);
        v197.Position = UDim2.fromScale(v191 + v * (math_clamp_ret / 2 + v195 + v194 / 2), v192);
        v197.ImageTransparency = (Glyphs.Dim or 0.25) * (1 - v196);
    end;
end;

local function guiSeen(p198, p199) -- Line: 574
    if p198.AbsoluteSize.X < 1 then
        return false;
    end;

    local v200 = p198;

    while p198 do
        if p198:IsA("LayerCollector") then
            if not p198.Enabled then
                return false;
            end;

            if p198:IsA("ScreenGui") then
                if p199 then
                    p199 = p199.ViewportSize;
                end;

                local AbsolutePosition = v200.AbsolutePosition;
                local AbsoluteSize = v200.AbsoluteSize;

                return not (p199 and (AbsolutePosition.X > p199.X or (AbsolutePosition.Y > p199.Y or (AbsolutePosition.X + AbsoluteSize.X < 0 or AbsolutePosition.Y + AbsoluteSize.Y < -60))));
            end;

            local v201 = p198.Adornee or p198.Parent;
            local v202 = nil;

            if v201 and v201:IsA("BasePart") then
                v202 = v201.Position;
            elseif v201 and v201:IsA("Attachment") then
                v202 = v201.WorldPosition;
            end;

            if v202 and p199 then
                local v203 = (1 / 0);

                if p198:IsA("SurfaceGui") then
                    v203 = math.min(p198.MaxDistance > 0 and p198.MaxDistance or 90, 90);
                elseif p198:IsA("BillboardGui") and p198.MaxDistance > 0 then
                    v203 = p198.MaxDistance;
                end;

                local v204 = v202 - p199.CFrame.Position;

                if v203 < v204.Magnitude then
                    return false;
                end;

                if v204:Dot(p199.CFrame.LookVector) < -12 then
                    return false;
                end;
            end;

            return true;
        end;

        if p198:IsA("GuiObject") and not p198.Visible then
            return false;
        end;

        p198 = p198.Parent;
    end;

    return false;
end;

local function step() -- Line: 614
    -- upvalues: u7 (ref), u3 (copy), guiSeen (copy), beatAt (copy), brighten (copy), build (copy), Color3_fromRGB_ret5 (copy), Color3_new_ret (copy), marquee (copy), encore (copy), void (copy), burn (copy), rift (copy), glyphs (copy), u100 (copy), u6 (ref)
    local os_clock_ret = os.clock();

    if os_clock_ret - u7 < 0.03333333333333333 then
        return;
    end;

    u7 = os_clock_ret;

    for i, v in u3 do
        if i.Parent then
            if i.Visible and (v.SeenAt or 0) <= os_clock_ret then
                v.SeenAt = os_clock_ret + 0.2;
                v.Seen = guiSeen(i, workspace.CurrentCamera);
            end;

            if not i.Visible or v.Seen then
                if i.Visible then
                    local v205 = v.Effect.Beat and (beatAt(v.Effect.Beat, os_clock_ret + v.Seed) or 0) or 0;
                    v.Gradient.Color = brighten(build(v.Effect, os_clock_ret, v.Seed), Color3_fromRGB_ret5, v205 * (v.Effect.Beat and (v.Effect.Beat.Body or 0.16) or 0.16));

                    if v.Rim then
                        v.Rim.Color = brighten(build(v.Effect.Rim, os_clock_ret, v.Seed), Color3_new_ret, v205 * (v.Effect.Beat and (v.Effect.Beat.Edge or 0.6) or 0.6));
                    end;

                    if v.Effect.Marquee then
                        marquee(i, v, os_clock_ret);
                    end;

                    if v.Effect.Encore then
                        encore(i, v, os_clock_ret);
                    end;

                    if v.Effect.Void then
                        void(i, v, os_clock_ret);
                    end;

                    if v.Effect.Flames or (v.Effect.Embers or (v.Effect.Glow or (v.Effect.Burn or v.Effect.Rift))) then
                        burn(i, v, os_clock_ret);
                    end;

                    if v.Effect.Rift then
                        rift(i, v, os_clock_ret);
                    end;

                    if v.Effect.Glyphs then
                        glyphs(i, v, os_clock_ret);
                    end;
                elseif u100[i] then
                    u100[i].Visible = false;
                end;
            end;
        else
            u3[i] = nil;
        end;
    end;

    if next(u3) == nil and u6 then
        u6:Disconnect();
        u6 = nil;
    end;
end;

function u2.Clear(p206) -- Line: 664
    -- upvalues: u3 (copy), u100 (copy), u5 (copy)
    u3[p206] = nil;

    if u100[p206] then
        u100[p206]:Destroy();
        u100[p206] = nil;
    end;

    if u5[p206] then
        p206.FontFace = u5[p206];
        u5[p206] = nil;
    end;

    local TitleGradient = p206:FindFirstChild("TitleGradient");

    if TitleGradient then
        TitleGradient:Destroy();
    end;

    for _, child in p206:GetChildren() do
        if child.Name == "TitleMarquee" or (child.Name == "TitleSpark" or (child.Name == "TitleMote" or (child.Name == "TitleBurn" or child.Name == "TitleGlyph"))) then
            child:Destroy();
        end;
    end;

    local v207 = p206:FindFirstChildOfClass("UIStroke");

    if v207 then
        local TitleRim = v207:FindFirstChild("TitleRim");

        if TitleRim then
            TitleRim:Destroy();
        end;

        local Attribute = v207:GetAttribute("TitleBase");

        if typeof(Attribute) == "Color3" then
            v207.Color = Attribute;
        end;

        v207:SetAttribute("TitleBase", nil);
    end;
end;

function u2.Apply(u208, p209) -- Line: 697
    -- upvalues: TitleData (copy), u2 (copy), u5 (copy), Color3_new_ret (copy), build (copy), u3 (copy), u4 (copy), u100 (copy), u6 (ref), RunService (copy), step (copy)
    local v210 = TitleData.Get(p209);
    u2.Clear(u208);

    if not v210 then
        u208.Text = "";
        u208.Visible = false;

        return false;
    end;

    local v211 = TitleData.Styles[v210.Style] or TitleData.Styles.Plain;
    u208.Text = v210.Text;
    u208.Visible = true;

    if v211.Font then
        u5[u208] = u208.FontFace;
        u208.FontFace = v211.Font;
    end;

    if not (v211.Gradient or v211.Effect) then
        u208.TextColor3 = v211.Colour;

        return true;
    end;

    u208.TextColor3 = Color3_new_ret;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "TitleGradient";
    local Effect = v211.Effect;

    if not Effect then
        UIGradient.Color = ColorSequence.new(v211.Gradient[1], v211.Gradient[2]);
        UIGradient.Rotation = 90;
        UIGradient.Parent = u208;

        return true;
    end;

    local v212 = math.random() * 50;
    local os_clock_ret = os.clock();
    UIGradient.Rotation = Effect.Angle or 0;
    UIGradient.Color = build(Effect, os_clock_ret, v212);
    UIGradient.Parent = u208;
    local v213 = {
        Gradient = UIGradient,
        Effect = Effect,
        Seed = v212
    };
    local v214 = u208:FindFirstChildOfClass("UIStroke");

    if v214 and Effect.Rim then
        v214:SetAttribute("TitleBase", v214.Color);
        v214.Color = Color3_new_ret;
        local UIGradient2 = Instance.new("UIGradient");
        UIGradient2.Name = "TitleRim";
        UIGradient2.Rotation = Effect.Rim.Angle or 0;
        UIGradient2.Color = build(Effect.Rim, os_clock_ret, v212);
        UIGradient2.Parent = v214;
        v213.Rim = UIGradient2;
    end;

    u3[u208] = v213;

    if not u4[u208] then
        u4[u208] = true;
        u208.Destroying:Connect(function() -- Line: 746
            -- upvalues: u3 (ref), u208 (copy), u100 (ref)
            u3[u208] = nil;

            if u100[u208] then
                u100[u208]:Destroy();
                u100[u208] = nil;
            end;
        end);
    end;

    if not u6 then
        u6 = RunService.Heartbeat:Connect(step);
    end;

    return true;
end;

function u2.Text(p215) -- Line: 760
    -- upvalues: TitleData (copy)
    local v216 = TitleData.Get(p215);

    return v216 and v216.Text or "";
end;

return u2;
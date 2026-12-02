-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local u1 = {
    Color3.fromRGB(255, 212, 121),
    Color3.fromRGB(255, 179, 71),
    Color3.fromRGB(255, 122, 74),
    Color3.fromRGB(255, 241, 194)
};
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local v2 = { Color3.fromRGB(255, 233, 196), Color3.fromRGB(255, 176, 102), Color3.fromRGB(226, 112, 46) };
local v3 = { Color3.fromRGB(255, 214, 204), Color3.fromRGB(255, 122, 98), Color3.fromRGB(196, 46, 34) };
local v4 = { Color3.fromRGB(255, 246, 216), Color3.fromRGB(255, 212, 121), Color3.fromRGB(200, 134, 42) };
local _ = { Color3.fromRGB(176, 158, 146), Color3.fromRGB(98, 80, 72), Color3.fromRGB(46, 34, 30) };
local v5 = { Color3.fromRGB(255, 244, 200), Color3.fromRGB(255, 166, 72), Color3.fromRGB(210, 74, 28) };
local v6 = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 224, 138), Color3.fromRGB(255, 106, 20) };
local v7 = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 243, 192), Color3.fromRGB(255, 179, 71) };
local _ = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(196, 232, 255), Color3.fromRGB(63, 139, 255) };
local v8 = { Color3.fromRGB(255, 244, 200), Color3.fromRGB(255, 212, 121), Color3.fromRGB(255, 122, 42) };
local _ = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(191, 230, 255), Color3.fromRGB(90, 168, 255) };
Color3.fromRGB(110, 92, 82);
local Color3_fromRGB_ret = Color3.fromRGB(255, 122, 26);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 224, 160);
local u9 = {
    Flame = {
        Stride = 80,
        Fire = Vector2.new(32, 32),
        Blue = Vector2.new(352, 32),
        Size = Vector2.new(48, 80)
    },
    WingL = {
        Fire = Vector2.new(32, 144),
        Blue = Vector2.new(320, 144),
        Size = Vector2.new(112, 80)
    },
    WingR = {
        Fire = Vector2.new(176, 144),
        Blue = Vector2.new(464, 144),
        Size = Vector2.new(112, 80)
    },
    Crown = {
        Fire = Vector2.new(32, 256),
        Blue = Vector2.new(144, 256),
        Size = Vector2.new(80, 32)
    }
};
local u10 = {
    Bone = "rbxassetid://71713411517117",
    Red = "rbxassetid://114119257328878",
    Gold = "rbxassetid://89959122305948"
};

for _, v in u9 do
    v.Crimson = v.Fire;
    v.Gold = v.Fire;
    v.Hell = v.Fire;
    v.Star = v.Fire;
    v.World = v.Fire;
    v.Phoenix = v.Fire;
    v.BlackSun = v.Fire;
    v.Eclipse = v.Fire;
end;

u9.Crown.World = u9.Crown.Blue;
local u11 = {
    HornL = { Vector2.new(32, 32), Vector2.new(40, 64) },
    HornR = { Vector2.new(104, 32), Vector2.new(40, 64) },
    Halo = { Vector2.new(176, 32), Vector2.new(112, 36) },
    TailL = { Vector2.new(320, 32), Vector2.new(104, 52) },
    TailR = { Vector2.new(456, 32), Vector2.new(104, 52) },
    Star = { Vector2.new(592, 32), Vector2.new(28, 28) },
    Sun = { Vector2.new(652, 32), Vector2.new(176, 176) }
};
local u12 = {
    WingL = Vector2.new(0.9107142857142857, 0.775),
    WingR = Vector2.new(0.08928571428571429, 0.775)
};
u12.WingL2 = u12.WingL;
u12.WingR2 = u12.WingR;
local v13 = { Color3.fromRGB(255, 240, 228), Color3.fromRGB(255, 150, 130), Color3.fromRGB(214, 30, 40) };
local v14 = { Color3.fromRGB(255, 255, 240), Color3.fromRGB(255, 236, 160), Color3.fromRGB(240, 170, 40) };
local v15 = { Color3.fromRGB(255, 250, 236), Color3.fromRGB(255, 196, 120), Color3.fromRGB(232, 70, 40) };
local v16 = { Color3.fromRGB(255, 250, 232), Color3.fromRGB(255, 176, 92), Color3.fromRGB(196, 66, 30) };
local v17 = { Color3.fromRGB(255, 212, 121), Color3.fromRGB(255, 154, 58) };
local v18 = { Color3.fromRGB(255, 230, 220), Color3.fromRGB(255, 110, 96), Color3.fromRGB(220, 30, 40) };
local v19 = { Color3.fromRGB(255, 255, 230), Color3.fromRGB(255, 226, 130), Color3.fromRGB(240, 170, 40) };
local v20 = {
    Color3.fromRGB(222, 92, 34),
    Color3.fromRGB(255, 128, 44),
    Color3.fromRGB(255, 240, 176),
    Color3.fromRGB(255, 128, 44)
};
local u21 = {
    [26] = {
        Name = "Ember",
        Colours = v2,
        Stroke = Color3.fromRGB(42, 15, 6)
    },
    [27] = {
        Name = "Kindled",
        GlowAlpha = 0.5,
        Colours = v2,
        Stroke = Color3.fromRGB(42, 15, 6),
        Glow = Color3.fromRGB(255, 138, 58)
    },
    [28] = {
        Name = "Blooded",
        GlowAlpha = 0.5,
        Light = "Quiet",
        Colours = v3,
        Stroke = Color3.fromRGB(37, 6, 6),
        Glow = Color3.fromRGB(255, 74, 58)
    },
    [29] = {
        Name = "Thorned",
        GlowAlpha = 0.55,
        Light = "Quiet",
        Thorn = "Bone",
        Colours = v3,
        Stroke = Color3.fromRGB(37, 6, 6),
        Glow = Color3.fromRGB(255, 74, 58)
    },
    [30] = {
        Name = "Gilded",
        GlowAlpha = 0.55,
        Light = "Quiet",
        Thorn = "Red",
        Colours = v4,
        Stroke = Color3.fromRGB(42, 22, 6),
        Glow = Color3.fromRGB(255, 106, 58)
    },
    [31] = {
        Name = "Crowned",
        GlowAlpha = 0.7,
        Light = "Quiet",
        Thorn = "Gold",
        Embers = true,
        Pulse = true,
        Colours = v4,
        Stroke = Color3.fromRGB(58, 10, 6),
        Glow = Color3.fromRGB(255, 179, 71)
    },
    [35] = {
        Name = "Branded",
        GlowAlpha = 0.45,
        Pulse = true,
        Thorn = "Bone",
        Embers = true,
        Colours = v16,
        Stroke = Color3.fromRGB(30, 8, 4),
        Glow = Color3.fromRGB(255, 106, 26),
        ThornTint = Color3.fromRGB(150, 128, 118),
        EmberColours = { Color3.fromRGB(255, 179, 71), Color3.fromRGB(255, 122, 42) }
    },
    [40] = {
        Name = "Flamecrest",
        GlowAlpha = 0.65,
        Pulse = true,
        Light = "Forge",
        Thorn = "Red",
        FlameRow = "Fire",
        Embers = true,
        Colours = v5,
        Stroke = Color3.fromRGB(42, 10, 4),
        Glow = Color3.fromRGB(255, 122, 42),
        EmberColours = { Color3.fromRGB(255, 212, 121), Color3.fromRGB(255, 122, 42) }
    },
    [45] = {
        Name = "Ashen",
        GlowAlpha = 0.5,
        Pulse = true,
        Thorn = "Bone",
        Heat = true,
        FlameRow = "Fire",
        Ash = true,
        Smoke = true,
        Colours = v5,
        Stroke = Color3.fromRGB(40, 12, 6),
        Glow = Color3.fromRGB(255, 90, 26),
        ThornTint = Color3.fromRGB(196, 180, 170),
        HeatStops = v20
    },
    [50] = {
        Name = "Forgestruck",
        GlowAlpha = 0.5,
        Pulse = true,
        Tight = true,
        Bar = true,
        Anvil = "Plain",
        Embers = true,
        Colours = v6,
        Stroke = Color3.fromRGB(58, 12, 4),
        Glow = Color3.fromRGB(255, 138, 42),
        Aura = Color3.fromRGB(255, 106, 26),
        EmberColours = v17
    },
    [55] = {
        Name = "Hearthbound",
        GlowAlpha = 0.55,
        Pulse = true,
        Tight = true,
        Light = "Forge",
        Bar = true,
        Anvil = "Runed",
        Embers = true,
        Colours = v6,
        Stroke = Color3.fromRGB(58, 12, 4),
        Glow = Color3.fromRGB(255, 138, 42),
        Aura = Color3.fromRGB(255, 106, 26),
        EmberColours = { Color3.fromRGB(255, 232, 160), Color3.fromRGB(255, 154, 58) }
    },
    [60] = {
        Name = "Phoenix",
        GlowAlpha = 0.5,
        Tight = true,
        Pulse = true,
        Light = "WhiteHeat",
        Wings = "Fire",
        Embers = true,
        Colours = v7,
        Stroke = Color3.fromRGB(90, 26, 6),
        Glow = Color3.fromRGB(255, 179, 71),
        Aura = Color3.fromRGB(255, 138, 42),
        EmberColours = v8
    },
    [65] = {
        Name = "Cinderwing",
        GlowAlpha = 0.5,
        Tight = true,
        Pulse = true,
        Light = "WhiteHeat",
        Wings = "Fire",
        Ash = true,
        Smoke = true,
        Embers = true,
        Colours = v5,
        Stroke = Color3.fromRGB(58, 14, 4),
        Glow = Color3.fromRGB(255, 138, 42),
        Aura = Color3.fromRGB(255, 106, 26),
        EmberColours = v8
    },
    [70] = {
        Name = "Sunwing",
        GlowAlpha = 0.5,
        Tight = true,
        Pulse = true,
        Light = "WhiteHeat",
        Wings = "Gold",
        FlameRow = "Gold",
        Embers = true,
        Colours = v14,
        Stroke = Color3.fromRGB(70, 34, 4),
        Glow = Color3.fromRGB(255, 220, 120),
        Aura = Color3.fromRGB(255, 196, 60),
        EmberColours = v19
    },
    [75] = {
        Name = "Pyreking",
        GlowAlpha = 0.5,
        Tight = true,
        Pulse = true,
        Light = "WhiteHeat",
        Wings = "Fire",
        Crown = "Fire",
        Pyre = "Fire",
        Embers = true,
        Colours = v7,
        Stroke = Color3.fromRGB(74, 10, 4),
        Glow = Color3.fromRGB(255, 179, 71),
        Aura = Color3.fromRGB(255, 122, 42),
        EmberColours = v8
    },
    [80] = {
        Name = "Scorchcrown",
        GlowAlpha = 0.5,
        Tight = true,
        Pulse = true,
        Light = "WhiteHeat",
        Wings = "Fire",
        Crown = "Crimson",
        Pyre = "Crimson",
        Embers = true,
        Colours = v7,
        Stroke = Color3.fromRGB(74, 6, 6),
        Glow = Color3.fromRGB(255, 120, 90),
        Aura = Color3.fromRGB(230, 40, 40),
        EmberColours = v18
    },
    [90] = {
        Name = "Ruinflame",
        GlowAlpha = 0.5,
        Tight = true,
        Pulse = true,
        Light = "WhiteHeat",
        Wings = "Crimson",
        Crown = "Crimson",
        Pyre = "Crimson",
        Ash = true,
        Embers = true,
        Colours = v15,
        Stroke = Color3.fromRGB(64, 4, 6),
        Glow = Color3.fromRGB(255, 90, 80),
        Aura = Color3.fromRGB(214, 30, 40),
        EmberColours = v18
    },
    [125] = {
        Name = "Hellfire",
        GlowAlpha = 0.6,
        Tight = true,
        Pulse = true,
        Light = "Undying",
        Wings = "Hell",
        Wings2 = "Hell",
        WingFlap = 7,
        WingSpeed = 2.6,
        Horns = true,
        Pyre = "Hell",
        Smoke = true,
        Ash = true,
        Embers = true,
        Colours = { Color3.fromRGB(255, 248, 244), Color3.fromRGB(255, 160, 150), Color3.fromRGB(214, 44, 64) },
        Stroke = Color3.fromRGB(44, 4, 20),
        Glow = Color3.fromRGB(255, 70, 90),
        Aura = Color3.fromRGB(190, 20, 60),
        EmberColours = { Color3.fromRGB(255, 220, 200), Color3.fromRGB(255, 120, 90), Color3.fromRGB(220, 40, 70) }
    },
    [150] = {
        Name = "Starforged",
        GlowAlpha = 0.6,
        Tight = true,
        Pulse = true,
        Light = "WhiteHeat",
        Wings = "Star",
        WingScale = 1.15,
        WingTilt = 16,
        WingFlap = 6,
        WingSpeed = 2.2,
        Halo = true,
        Stars = true,
        Colours = { Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 244, 200), Color3.fromRGB(240, 180, 60) },
        Stroke = Color3.fromRGB(80, 44, 4),
        Glow = Color3.fromRGB(255, 236, 160),
        Aura = Color3.fromRGB(255, 210, 90)
    },
    [175] = {
        Name = "Firebird",
        GlowAlpha = 0.55,
        Tight = true,
        Pulse = true,
        Light = "Undying",
        Wings = "Phoenix",
        WingScale = 1.35,
        WingTilt = 18,
        WingFlap = 12,
        WingSpeed = 3.4,
        Crown = "Phoenix",
        CrownScale = 1.35,
        Pyre = "Phoenix",
        Embers = true,
        Colours = { Color3.fromRGB(255, 255, 240), Color3.fromRGB(255, 214, 120), Color3.fromRGB(230, 60, 40) },
        Stroke = Color3.fromRGB(60, 10, 4),
        Glow = Color3.fromRGB(255, 150, 70),
        Aura = Color3.fromRGB(255, 110, 40),
        EmberColours = { Color3.fromRGB(255, 250, 220), Color3.fromRGB(255, 190, 80), Color3.fromRGB(240, 70, 40) }
    },
    [200] = {
        Name = "Black Sun",
        GlowAlpha = 0.55,
        Tight = true,
        Pulse = true,
        Light = "WhiteHeat",
        Wings = "Eclipse",
        WingScale = 1.2,
        WingTilt = 4,
        Wings2 = "BlackSun",
        Crown = "BlackSun",
        CrownScale = 1.25,
        Pyre = "BlackSun",
        Sun = true,
        Embers = true,
        Colours = { Color3.fromRGB(245, 240, 255), Color3.fromRGB(200, 185, 250), Color3.fromRGB(125, 92, 210) },
        Stroke = Color3.fromRGB(5, 3, 9),
        Glow = Color3.fromRGB(150, 120, 240),
        Aura = Color3.fromRGB(90, 60, 180),
        EmberColours = { Color3.fromRGB(235, 228, 255), Color3.fromRGB(176, 156, 232), Color3.fromRGB(125, 92, 210) }
    },
    [100] = {
        Name = "Undying",
        GlowAlpha = 0.55,
        Tight = true,
        Pulse = true,
        Light = "Undying",
        Wings = "Crimson",
        Wings2 = "Crimson",
        Crown = "Crimson",
        Pyre = "Crimson",
        Smoke = true,
        Ash = true,
        Embers = true,
        Colours = v13,
        Stroke = Color3.fromRGB(48, 2, 6),
        Glow = Color3.fromRGB(255, 80, 80),
        Aura = Color3.fromRGB(200, 20, 34),
        EmberColours = v18
    }
};
local u22 = {};
local u23 = {
    Crimson = "rbxassetid://134050242841719",
    Gold = "rbxassetid://72615755406672",
    Hell = "rbxassetid://90359112726777",
    Star = "rbxassetid://79506687211851",
    World = "rbxassetid://79506687211851",
    Phoenix = "rbxassetid://104651975834761",
    BlackSun = "rbxassetid://113935796261417",
    Eclipse = "rbxassetid://108445505259139"
};
local u24 = {
    Plain = {
        Image = "rbxassetid://94616850208539",
        W = 28,
        H = 11,
        Spread = 0.55
    },
    Runed = {
        Image = "rbxassetid://81337932378917",
        W = 42,
        H = 16,
        Spread = 0.85
    }
};

for i in u21 do
    table.insert(u22, i);
end;

table.sort(u22);
local u25 = {
    Tiers = u21,
    Threshold = 25
};
local u26 = {};
local u27 = nil;
local u28 = 0;
local u29 = 0;
local u30 = 0;

function u25.GetTier(p31) -- Line: 125
    -- upvalues: u25 (copy), u22 (copy), u21 (copy)
    local v32 = tonumber(p31);

    if not v32 or v32 <= u25.Threshold then
        return nil;
    end;

    local v33 = nil;

    for _, v in u22 do
        if v <= v32 then
            v33 = u21[v];
        end;
    end;

    return v33;
end;

u25.Levels = u22;

function u25.Free(p34) -- Line: 139
    -- upvalues: u21 (copy)
    local v35;

    if type(p34) == "number" and p34 < 0 then
        v35 = u21[-p34] ~= nil;
    else
        v35 = false;
    end;

    return v35;
end;

function u25.TierOf(p36) -- Line: 143
    -- upvalues: u21 (copy)
    if type(p36) ~= "number" then
        return nil;
    end;

    local math_abs_ret = math.abs(p36);

    return u21[math_abs_ret] and math_abs_ret and math_abs_ret or nil;
end;

function u25.Resolve(p37, p38) -- Line: 149
    -- upvalues: u25 (copy), u21 (copy)
    if u25.Free(p38) then
        return u21[-p38];
    end;

    local v39 = tonumber(p37);

    if not v39 or v39 <= u25.Threshold then
        return nil;
    end;

    if type(p38) == "number" and (u21[p38] and p38 <= v39) then
        return u21[p38];
    end;

    return u25.GetTier(v39);
end;

local function hideLabel(p40) -- Line: 161
    if not p40:FindFirstChild("MarkHide") then
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Name = "MarkHide";
        UIGradient.Transparency = NumberSequence.new(1);
        UIGradient.Parent = p40;
    end;

    for _, child in p40:GetChildren() do
        if child:IsA("UIStroke") and child:GetAttribute("MarkStroke") == nil then
            child:SetAttribute("MarkStroke", child.Enabled);
            child.Enabled = false;
        end;
    end;
end;

local function restoreLabel(p41) -- Line: 177
    local MarkHide = p41:FindFirstChild("MarkHide");

    if MarkHide then
        MarkHide:Destroy();
    end;

    local Attribute = p41:GetAttribute("MarkAuto");

    if Attribute then
        local Attribute2 = p41:GetAttribute("MarkWidth");

        if Attribute2 then
            p41.Size = UDim2.new(p41.Size.X.Scale, Attribute2, p41.Size.Y.Scale, p41.Size.Y.Offset);
        end;

        p41.AutomaticSize = Enum.AutomaticSize[Attribute];
        p41:SetAttribute("MarkAuto", nil);
        p41:SetAttribute("MarkWidth", nil);
    end;

    for _, child in p41:GetChildren() do
        if child:IsA("UIStroke") and child:GetAttribute("MarkStroke") ~= nil then
            child.Enabled = child:GetAttribute("MarkStroke");
            child:SetAttribute("MarkStroke", nil);
        end;
    end;
end;

local function copyText(p42, p43) -- Line: 200
    p43.FontFace = p42.FontFace;
    p43.TextSize = p42.TextSize;
    p43.TextScaled = p42.TextScaled;
    p43.TextXAlignment = p42.TextXAlignment;
    p43.TextYAlignment = p42.TextYAlignment;
    p43.RichText = p42.RichText;
    p43.LineHeight = p42.LineHeight;
    p43.TextWrapped = false;
    p43.Text = p42.Text;
end;

local function strokeThickness(p44) -- Line: 212
    for _, child in p44:GetChildren() do
        if child:IsA("UIStroke") then
            return math.max(child.Thickness, 1);
        end;
    end;

    return p44.TextSize >= 24 and 2 or 1;
end;

local function newText(p45, p46, p47) -- Line: 221
    -- upvalues: Color3_new_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p45;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.ZIndex = p47;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.FontFace = p46.FontFace;
    TextLabel.TextSize = p46.TextSize;
    TextLabel.TextScaled = p46.TextScaled;
    TextLabel.TextXAlignment = p46.TextXAlignment;
    TextLabel.TextYAlignment = p46.TextYAlignment;
    TextLabel.RichText = p46.RichText;
    TextLabel.LineHeight = p46.LineHeight;
    TextLabel.TextWrapped = false;
    TextLabel.Text = p46.Text;

    return TextLabel;
end;

local function newSprite(p48, p49, p50) -- Line: 232
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p48;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = "rbxassetid://101995532091400";
    ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.ZIndex = p49;
    ImageLabel.Parent = p50;

    return ImageLabel;
end;

local function newExtra(p51, p52, p53) -- Line: 244
    -- upvalues: u11 (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = p51;
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = "rbxassetid://101995532091400";
    ImageLabel.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.ZIndex = p52;
    ImageLabel.Parent = p53;
    ImageLabel.Image = "rbxassetid://99228530013395";
    local v54 = u11[p51];
    ImageLabel.ImageRectOffset = v54[1];
    ImageLabel.ImageRectSize = v54[2];

    return ImageLabel;
end;

local function newDot(p55, p56, p57, p58) -- Line: 253
    local Frame = Instance.new("Frame");
    Frame.Name = p55;
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p58;
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = p56;
    Frame.Parent = p57;

    return Frame;
end;

local function newFolder(p59, p60, p61) -- Line: 265
    local Frame = Instance.new("Frame");
    Frame.Name = p59;
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = p60;
    Frame.Visible = false;
    Frame.Parent = p61;

    return Frame;
end;

local function build(p62) -- Line: 276
    -- upvalues: u9 (copy), u12 (copy), Color3_new_ret (copy), strokeThickness (copy), Color3_new_ret2 (copy), u1 (copy), u11 (copy)
    local ZIndex = p62.ZIndex;
    local Frame = Instance.new("Frame");
    Frame.Name = "LevelMark";
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.ZIndex = ZIndex;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Glow";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Image = "rbxassetid://133481358746904";
    ImageLabel.ImageTransparency = 1;
    ImageLabel.ZIndex = ZIndex;
    ImageLabel.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Back";
    Frame2.BackgroundTransparency = 1;
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.ZIndex = ZIndex;
    Frame2.Visible = false;
    Frame2.Parent = Frame;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Smoke";
    Frame3.BackgroundTransparency = 1;
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.ZIndex = ZIndex;
    Frame3.Visible = false;
    Frame3.Parent = Frame2;

    for i = 1, 5 do
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Puff" .. i;
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Image = "rbxassetid://133481358746904";
        ImageLabel2.ImageColor3 = Color3.fromRGB(90, 80, 76);
        ImageLabel2.ImageTransparency = 1;
        ImageLabel2.ZIndex = ZIndex;
        ImageLabel2.Parent = Frame3;
        local _ = i;
    end;

    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Pyre";
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.fromScale(1, 1);
    Frame4.ZIndex = ZIndex;
    Frame4.Visible = false;
    Frame4.Parent = Frame2;

    for i = 1, 10 do
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Flame" .. i;
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = "rbxassetid://101995532091400";
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Default;
        ImageLabel2.ImageTransparency = 1;
        ImageLabel2.ZIndex = ZIndex;
        ImageLabel2.Parent = Frame4;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 1);
        ImageLabel2.ImageRectSize = u9.Flame.Size;
        local _ = i;
    end;

    for _, v in { "WingL2", "WingR2", "WingL", "WingR" } do
        local Frame5 = Instance.new("Frame");
        Frame5.Name = v;
        Frame5.BackgroundTransparency = 1;
        Frame5.Size = UDim2.fromScale(1, 1);
        Frame5.ZIndex = ZIndex;
        Frame5.Visible = false;
        Frame5.Parent = Frame2;
        Frame5.AnchorPoint = Vector2.new(0.5, 0.5);
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Sprite";
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = "rbxassetid://101995532091400";
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Default;
        ImageLabel2.ImageTransparency = 1;
        ImageLabel2.ZIndex = ZIndex;
        ImageLabel2.Parent = Frame5;
        ImageLabel2.Size = UDim2.fromScale(0.5, 0.5);
        local v63 = u12[v];
        ImageLabel2.Position = UDim2.fromScale(0.5 - 0.5 * v63.X, 0.5 - 0.5 * v63.Y);
        ImageLabel2.ImageRectSize = u9[v:gsub("2", "")].Size;
    end;

    local Frame5 = Instance.new("Frame");
    Frame5.Name = "Aura";
    Frame5.BackgroundTransparency = 1;
    Frame5.Size = UDim2.fromScale(1, 1);
    Frame5.ZIndex = ZIndex;
    Frame5.Visible = false;
    Frame5.Parent = Frame;

    for _, v in { "Wide", "Near" } do
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = v;
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.ZIndex = ZIndex;
        TextLabel.TextColor3 = Color3_new_ret;
        TextLabel.FontFace = p62.FontFace;
        TextLabel.TextSize = p62.TextSize;
        TextLabel.TextScaled = p62.TextScaled;
        TextLabel.TextXAlignment = p62.TextXAlignment;
        TextLabel.TextYAlignment = p62.TextYAlignment;
        TextLabel.RichText = p62.RichText;
        TextLabel.LineHeight = p62.LineHeight;
        TextLabel.TextWrapped = false;
        TextLabel.Text = p62.Text;
        TextLabel.TextTransparency = 1;
        local UIStroke = Instance.new("UIStroke");
        UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
        UIStroke.Transparency = 1;
        UIStroke.Parent = TextLabel;
        TextLabel.Parent = Frame5;
    end;

    for _, v in { "ThornL", "ThornR" } do
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = v;
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(v == "ThornL" and 1 or 0, 0.5);
        ImageLabel2.ScaleType = Enum.ScaleType.Stretch;
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel2.Rotation = v == "ThornR" and 180 or 0;
        ImageLabel2.Visible = false;
        ImageLabel2.ZIndex = ZIndex + 1;
        ImageLabel2.Parent = Frame;
    end;

    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = "Number";
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Size = UDim2.fromScale(1, 1);
    TextLabel.ZIndex = ZIndex + 1;
    TextLabel.TextColor3 = Color3_new_ret;
    TextLabel.FontFace = p62.FontFace;
    TextLabel.TextSize = p62.TextSize;
    TextLabel.TextScaled = p62.TextScaled;
    TextLabel.TextXAlignment = p62.TextXAlignment;
    TextLabel.TextYAlignment = p62.TextYAlignment;
    TextLabel.RichText = p62.RichText;
    TextLabel.LineHeight = p62.LineHeight;
    TextLabel.TextWrapped = false;
    TextLabel.Text = p62.Text;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Parent = TextLabel;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Thickness = strokeThickness(p62);
    UIStroke.LineJoinMode = Enum.LineJoinMode.Miter;
    UIStroke.Parent = TextLabel;
    TextLabel.Parent = Frame;
    local TextLabel2 = Instance.new("TextLabel");
    TextLabel2.Name = "Temper";
    TextLabel2.BackgroundTransparency = 1;
    TextLabel2.Size = UDim2.fromScale(1, 1);
    TextLabel2.ZIndex = ZIndex + 2;
    TextLabel2.TextColor3 = Color3_new_ret;
    TextLabel2.FontFace = p62.FontFace;
    TextLabel2.TextSize = p62.TextSize;
    TextLabel2.TextScaled = p62.TextScaled;
    TextLabel2.TextXAlignment = p62.TextXAlignment;
    TextLabel2.TextYAlignment = p62.TextYAlignment;
    TextLabel2.RichText = p62.RichText;
    TextLabel2.LineHeight = p62.LineHeight;
    TextLabel2.TextWrapped = false;
    TextLabel2.Text = p62.Text;
    TextLabel2.TextTransparency = 1;
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Name = "Rise";
    UIGradient2.Rotation = -90;
    UIGradient2.Parent = TextLabel2;
    TextLabel2.Visible = false;
    TextLabel2.Parent = Frame;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "Front";
    Frame6.BackgroundTransparency = 1;
    Frame6.Size = UDim2.fromScale(1, 1);
    Frame6.ZIndex = ZIndex + 2;
    Frame6.Visible = false;
    Frame6.Parent = Frame;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "Bar";
    Frame7.AnchorPoint = Vector2.new(0.5, 0);
    Frame7.BorderSizePixel = 0;
    Frame7.BackgroundColor3 = Color3_new_ret2;
    Frame7.BackgroundTransparency = 1;
    Frame7.Visible = false;
    Frame7.ZIndex = ZIndex + 2;
    Frame7.Parent = Frame6;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "Metal";
    Frame8.BorderSizePixel = 0;
    Frame8.BackgroundColor3 = Color3_new_ret;
    Frame8.BackgroundTransparency = 1;
    Frame8.ZIndex = ZIndex + 2;
    Frame8.Parent = Frame7;
    local UIGradient3 = Instance.new("UIGradient");
    UIGradient3.Name = "Heat";
    UIGradient3.Parent = Frame8;
    local Frame9 = Instance.new("Frame");
    Frame9.Name = "Shine";
    Frame9.BorderSizePixel = 0;
    Frame9.BackgroundColor3 = Color3.fromRGB(255, 236, 190);
    Frame9.BackgroundTransparency = 1;
    Frame9.ZIndex = ZIndex + 2;
    Frame9.Parent = Frame7;

    for _, v in { "CapL", "CapR" } do
        local Frame10 = Instance.new("Frame");
        Frame10.Name = v;
        Frame10.BorderSizePixel = 0;
        Frame10.BackgroundColor3 = Color3.fromRGB(74, 58, 52);
        Frame10.BackgroundTransparency = 1;
        Frame10.ZIndex = ZIndex + 2;
        Frame10.Parent = Frame7;
    end;

    local Frame10 = Instance.new("Frame");
    Frame10.Name = "Flames";
    Frame10.BackgroundTransparency = 1;
    Frame10.Size = UDim2.fromScale(1, 1);
    Frame10.ZIndex = ZIndex + 2;
    Frame10.Visible = false;
    Frame10.Parent = Frame6;

    for i = 1, 10 do
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Flame" .. i;
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.Image = "rbxassetid://101995532091400";
        ImageLabel2.ResampleMode = Enum.ResamplerMode.Default;
        ImageLabel2.ImageTransparency = 1;
        ImageLabel2.ZIndex = ZIndex + 2;
        ImageLabel2.Parent = Frame10;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 1);
        ImageLabel2.ImageRectSize = u9.Flame.Size;
        local _ = i;
    end;

    local Frame11 = Instance.new("Frame");
    Frame11.Name = "Crown";
    Frame11.BackgroundTransparency = 1;
    Frame11.Size = UDim2.fromScale(1, 1);
    Frame11.ZIndex = ZIndex + 2;
    Frame11.Visible = false;
    Frame11.Parent = Frame6;
    Frame11.AnchorPoint = Vector2.new(0.5, 1);
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Band";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.Image = "rbxassetid://101995532091400";
    ImageLabel2.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel2.ImageTransparency = 1;
    ImageLabel2.ZIndex = ZIndex + 2;
    ImageLabel2.Parent = Frame11;
    ImageLabel2.Size = UDim2.fromScale(1, 1);
    ImageLabel2.ImageRectSize = u9.Crown.Size;

    for i = 1, 3 do
        local ImageLabel3 = Instance.new("ImageLabel");
        ImageLabel3.Name = "Flame" .. i;
        ImageLabel3.BackgroundTransparency = 1;
        ImageLabel3.Image = "rbxassetid://101995532091400";
        ImageLabel3.ResampleMode = Enum.ResamplerMode.Default;
        ImageLabel3.ImageTransparency = 1;
        ImageLabel3.ZIndex = ZIndex + 2;
        ImageLabel3.Parent = Frame11;
        ImageLabel3.AnchorPoint = Vector2.new(0.5, 1);
        ImageLabel3.ImageRectSize = u9.Flame.Size;
        local _ = i;
    end;

    local Frame12 = Instance.new("Frame");
    Frame12.Name = "Sparks";
    Frame12.BackgroundTransparency = 1;
    Frame12.Size = UDim2.fromScale(1, 1);
    Frame12.ZIndex = ZIndex + 2;
    Frame12.Visible = false;
    Frame12.Parent = Frame6;

    for i = 1, 7 do
        local Frame13 = Instance.new("Frame");
        Frame13.Name = "Spark" .. i;
        Frame13.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame13.BorderSizePixel = 0;
        Frame13.BackgroundColor3 = Color3_new_ret;
        Frame13.BackgroundTransparency = 1;
        Frame13.ZIndex = ZIndex + 2;
        Frame13.Parent = Frame12;
        local _ = i;
    end;

    local Frame13 = Instance.new("Frame");
    Frame13.Name = "Ash";
    Frame13.BackgroundTransparency = 1;
    Frame13.Size = UDim2.fromScale(1, 1);
    Frame13.ZIndex = ZIndex + 2;
    Frame13.Visible = false;
    Frame13.Parent = Frame6;

    for i = 1, 9 do
        local Color3_fromRGB_ret3 = Color3.fromRGB(138, 129, 122);
        local Frame14 = Instance.new("Frame");
        Frame14.Name = "Flake" .. i;
        Frame14.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame14.BorderSizePixel = 0;
        Frame14.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame14.BackgroundTransparency = 1;
        Frame14.ZIndex = ZIndex + 2;
        Frame14.Parent = Frame13;
        local _ = i;
    end;

    local Frame14 = Instance.new("Frame");
    Frame14.Name = "Embers";
    Frame14.BackgroundTransparency = 1;
    Frame14.Size = UDim2.fromScale(1, 1);
    Frame14.ZIndex = ZIndex + 2;
    Frame14.Visible = false;
    Frame14.Parent = Frame;

    for i = 1, 6 do
        local v64 = u1[(i - 1) % #u1 + 1];
        local Frame15 = Instance.new("Frame");
        Frame15.Name = "Spark" .. i;
        Frame15.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame15.BorderSizePixel = 0;
        Frame15.BackgroundColor3 = v64;
        Frame15.BackgroundTransparency = 1;
        Frame15.ZIndex = ZIndex + 2;
        Frame15.Parent = Frame14;
        local _ = i;
    end;

    local Frame15 = Instance.new("Frame");
    Frame15.Name = "Rear";
    Frame15.BackgroundTransparency = 1;
    Frame15.Size = UDim2.fromScale(1, 1);
    Frame15.ZIndex = ZIndex;
    Frame15.Visible = false;
    Frame15.Parent = Frame;
    local ImageLabel3 = Instance.new("ImageLabel");
    ImageLabel3.Name = "Sun";
    ImageLabel3.BackgroundTransparency = 1;
    ImageLabel3.Image = "rbxassetid://101995532091400";
    ImageLabel3.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel3.ImageTransparency = 1;
    ImageLabel3.ZIndex = ZIndex;
    ImageLabel3.Parent = Frame15;
    ImageLabel3.Image = "rbxassetid://99228530013395";
    local Sun = u11.Sun;
    ImageLabel3.ImageRectOffset = Sun[1];
    ImageLabel3.ImageRectSize = Sun[2];

    for _, v in { "HornL", "HornR", "TailL", "TailR" } do
        local ImageLabel4 = Instance.new("ImageLabel");
        ImageLabel4.Name = v;
        ImageLabel4.BackgroundTransparency = 1;
        ImageLabel4.Image = "rbxassetid://101995532091400";
        ImageLabel4.ResampleMode = Enum.ResamplerMode.Default;
        ImageLabel4.ImageTransparency = 1;
        ImageLabel4.ZIndex = ZIndex;
        ImageLabel4.Parent = Frame15;
        ImageLabel4.Image = "rbxassetid://99228530013395";
        local v65 = u11[v];
        ImageLabel4.ImageRectOffset = v65[1];
        ImageLabel4.ImageRectSize = v65[2];
    end;

    local Frame16 = Instance.new("Frame");
    Frame16.Name = "Fore";
    Frame16.BackgroundTransparency = 1;
    Frame16.Size = UDim2.fromScale(1, 1);
    Frame16.ZIndex = ZIndex + 2;
    Frame16.Visible = false;
    Frame16.Parent = Frame;
    local ImageLabel4 = Instance.new("ImageLabel");
    ImageLabel4.Name = "Halo";
    ImageLabel4.BackgroundTransparency = 1;
    ImageLabel4.Image = "rbxassetid://101995532091400";
    ImageLabel4.ResampleMode = Enum.ResamplerMode.Default;
    ImageLabel4.ImageTransparency = 1;
    ImageLabel4.ZIndex = ZIndex + 2;
    ImageLabel4.Parent = Frame16;
    ImageLabel4.Image = "rbxassetid://99228530013395";
    local Halo = u11.Halo;
    ImageLabel4.ImageRectOffset = Halo[1];
    ImageLabel4.ImageRectSize = Halo[2];
    local Frame17 = Instance.new("Frame");
    Frame17.Name = "Stars";
    Frame17.BackgroundTransparency = 1;
    Frame17.Size = UDim2.fromScale(1, 1);
    Frame17.ZIndex = ZIndex + 2;
    Frame17.Visible = false;
    Frame17.Parent = Frame16;

    for i = 1, 8 do
        local ImageLabel5 = Instance.new("ImageLabel");
        ImageLabel5.Name = "Star";
        ImageLabel5.BackgroundTransparency = 1;
        ImageLabel5.Image = "rbxassetid://101995532091400";
        ImageLabel5.ResampleMode = Enum.ResamplerMode.Default;
        ImageLabel5.ImageTransparency = 1;
        ImageLabel5.ZIndex = ZIndex + 2;
        ImageLabel5.Parent = Frame17;
        ImageLabel5.Image = "rbxassetid://99228530013395";
        local Star = u11.Star;
        ImageLabel5.ImageRectOffset = Star[1];
        ImageLabel5.ImageRectSize = Star[2];
        ImageLabel5.Name = "Star" .. i;
        local _ = i;
    end;

    local ImageLabel5 = Instance.new("ImageLabel");
    ImageLabel5.Name = "Anvil";
    ImageLabel5.BackgroundTransparency = 1;
    ImageLabel5.AnchorPoint = Vector2.new(0.5, 0);
    ImageLabel5.ResampleMode = Enum.ResamplerMode.Pixelated;
    ImageLabel5.Visible = false;
    ImageLabel5.ZIndex = ZIndex + 1;
    ImageLabel5.Parent = Frame;
    Frame.Parent = p62;

    return Frame;
end;

local u66 = { "Number", "Temper", "Glow", "ThornL", "ThornR", "Embers", "Back", "Aura", "Front", "Anvil", "Rear", "Fore" };

local function intact(p67) -- Line: 458
    -- upvalues: u66 (copy)
    local Label = p67.Label;
    local Mark = p67.Mark;

    if not (Label and (Label.Parent and (Mark and Mark.Parent == Label))) then
        return false;
    end;

    for _, v in u66 do
        if not Mark:FindFirstChild(v) then
            return false;
        end;
    end;

    return true;
end;

local function release(p68) -- Line: 467
    -- upvalues: u26 (copy)
    local v69 = u26[p68];

    if not v69 then
        return;
    end;

    for _, v in v69.Connections do
        v:Disconnect();
    end;

    u26[p68] = nil;
end;

local function uiScale(p70) -- Line: 476
    local v71 = 1;

    while p70 and not p70:IsA("LayerCollector") do
        local v72 = p70:FindFirstChildOfClass("UIScale");

        if v72 then
            v71 = v71 * v72.Scale;
        end;

        p70 = p70.Parent;
    end;

    return math.max(v71, 0.05);
end;

local function layout(p73) -- Line: 489
    -- upvalues: intact (copy), uiScale (copy), u12 (copy), u24 (copy)
    if not intact(p73) then
        return;
    end;

    local Label = p73.Label;
    local Mark = p73.Mark;
    local Tier = p73.Tier;
    local AbsoluteSize = Label.AbsoluteSize;

    if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
        return;
    end;

    local Number = Mark.Number;
    local TextBounds = Number.TextBounds;

    if TextBounds.X < 1 then
        return;
    end;

    local v74 = TextBounds.Y * 0.82;
    local v75 = uiScale(Label);
    local v76 = v74 * 0.42;
    local v77 = v74 * 0.84;
    local v78 = v74 * 0.1;
    local v79 = 0;

    if not p73.Small then
        if Tier.Wings then
            v79 = v74 * 0.85 * 1.4 * (Tier.WingScale or 1) * u12.WingL.X + v74 * 0.05;
        elseif Tier.Thorn then
            v79 = v76 + v78;
        end;
    end;

    local v80 = 0;

    if v79 > 0 then
        if Label.TextXAlignment == Enum.TextXAlignment.Right then
            v79 = -v79;
        elseif Label.TextXAlignment ~= Enum.TextXAlignment.Left then
            v79 = v80;
        end;
    else
        v79 = v80;
    end;

    local v81;

    if Label.TextXAlignment == Enum.TextXAlignment.Left then
        v81 = TextBounds.X / 2 + v79;
    elseif Label.TextXAlignment == Enum.TextXAlignment.Right then
        v81 = AbsoluteSize.X - TextBounds.X / 2 + v79;
    else
        v81 = AbsoluteSize.X / 2;
    end;

    local v82;

    if Label.TextYAlignment == Enum.TextYAlignment.Top then
        v82 = TextBounds.Y / 2;
    elseif Label.TextYAlignment == Enum.TextYAlignment.Bottom then
        v82 = AbsoluteSize.Y - TextBounds.Y / 2;
    else
        v82 = AbsoluteSize.Y / 2;
    end;

    local v83 = 1 / AbsoluteSize.X;
    local v84 = 1 / AbsoluteSize.Y;
    Number.Position = UDim2.fromScale(v79 * v83, 0);
    Mark.Temper.Position = Number.Position;

    for _, child in Mark.Aura:GetChildren() do
        child.Position = Number.Position;
    end;

    Mark.Glow.Position = UDim2.fromScale(v81 * v83, v82 * v84);

    if Tier.Tight then
        local v85 = math.max(TextBounds.X * 1.25, v74 * 2.6) * v83;
        p73.GlowW = v85;
        p73.GlowH = v74 * 1.7 * v84;
    else
        local v86 = math.max(TextBounds.X * 1.5, v74 * 3.4) * v83;
        p73.GlowW = v86;
        p73.GlowH = v74 * 2.2 * v84;
    end;

    Mark.Glow.Size = UDim2.fromScale(p73.GlowW, p73.GlowH);

    for _, v in { "ThornL", "ThornR" } do
        local v87 = Mark[v];
        v87.Position = UDim2.fromScale((v == "ThornL" and v81 - TextBounds.X / 2 - v78 or v81 + TextBounds.X / 2 + v78) * v83, (v82 + v74 * 0.02) * v84);
        v87.Size = UDim2.fromScale(v76 * v83, v77 * v84);
    end;

    p73.CentreX = v81 * v83;
    p73.CentreY = v82 * v84;
    p73.SpanX = TextBounds.X * v83;
    p73.SpanY = v74 * v84;
    p73.Px = {
        X = v81,
        Y = v82,
        W = TextBounds.X,
        F = v74,
        SX = v83,
        SY = v84
    };
    local math_floor_ret = math.floor(v74 / 11 / v75 + 0.5);
    p73.SparkSize = math.max(2, math_floor_ret);
    p73.TemperLo = math.clamp(1 - (v82 + TextBounds.Y / 2) * v84, 0, 1);
    p73.TemperHi = math.clamp(1 - (v82 - TextBounds.Y / 2) * v84, 0, 1);

    if Tier.Aura then
        Mark.Aura.Wide.UIStroke.Thickness = math.clamp(v74 * 0.14 / v75, 1, 4);
        Mark.Aura.Near.UIStroke.Thickness = math.clamp(v74 * 0.08 / v75, 1, 2);
    end;

    if Tier.Wings and not p73.Small then
        local v88 = v74 * 0.85 * (Tier.WingScale or 1);
        local v89 = v88 * 1.4;

        for _, v in { "WingL", "WingR" } do
            local v90 = Mark.Back[v];
            v90.Position = UDim2.fromScale((v == "WingL" and v81 - TextBounds.X / 2 - v74 * 0.05 or v81 + TextBounds.X / 2 + v74 * 0.05) * v83, (v82 + v74 * 0.08) * v84);
            v90.Size = UDim2.fromScale(v89 * 2 * v83, v88 * 2 * v84);
        end;

        if Tier.Wings2 then
            for _, v in { "WingL2", "WingR2" } do
                local v91 = Mark.Back[v];
                v91.Position = UDim2.fromScale((v == "WingL2" and v81 - TextBounds.X / 2 + v74 * 0.08 or v81 + TextBounds.X / 2 - v74 * 0.08) * v83, (v82 - v74 * 0.5) * v84);
                v91.Size = UDim2.fromScale(v89 * 1.55 * v83, v88 * 1.55 * v84);
            end;
        end;
    end;

    if Tier.Bar and not p73.Small then
        local Bar = Mark.Front.Bar;
        local v92 = (TextBounds.X + v74 * 0.5) / v75;
        local math_floor_ret2 = math.floor(v74 * 0.13 / v75 + 0.5);
        local math_max_ret = math.max(3, math_floor_ret2);
        local math_floor_ret3 = math.floor(math_max_ret * 0.2 + 0.5);
        local math_max_ret2 = math.max(1, math_floor_ret3);
        Bar.Position = UDim2.fromScale(v81 * v83, (v82 + v74 * 0.4) * v84);
        Bar.Size = UDim2.fromOffset(v92, math_max_ret);
        Bar.Metal.Position = UDim2.fromOffset(math_max_ret2, math_max_ret2);
        Bar.Metal.Size = UDim2.new(1, -math_max_ret2 * 2, 1, -math_max_ret2 * 2);
        Bar.Shine.Position = UDim2.new(0.25, 0, 0, math_max_ret2);
        local Shine = Bar.Shine;
        local UDim2_new = UDim2.new;
        local math_floor_ret4 = math.floor(math_max_ret * 0.22);
        Shine.Size = UDim2_new(0.5, 0, 0, (math.max(1, math_floor_ret4)));
        local math_floor_ret5 = math.floor(v74 * 0.08 / v75 + 0.5);
        local math_max_ret3 = math.max(2, math_floor_ret5);
        Bar.CapL.Position = UDim2.fromOffset(0, -math_max_ret2);
        Bar.CapL.Size = UDim2.new(0, math_max_ret3, 1, math_max_ret2 * 2);
        Bar.CapR.Position = UDim2.new(1, -math_max_ret3, 0, -math_max_ret2);
        Bar.CapR.Size = UDim2.new(0, math_max_ret3, 1, math_max_ret2 * 2);
    end;

    if Tier.Anvil and not p73.Small then
        local v93 = u24[Tier.Anvil];
        local v94 = (TextBounds.X + v74 * v93.Spread) / v75;
        Mark.Anvil.Position = UDim2.fromScale(v81 * v83, (v82 + v74 * 0.46) * v84);
        Mark.Anvil.Size = UDim2.fromOffset(v94, v94 * v93.H / v93.W);
    end;

    if Tier.Crown and not p73.Small then
        local v95 = v74 * 0.62 * (Tier.CrownScale or 1);
        Mark.Front.Crown.Size = UDim2.fromScale(v95 * v83, v95 / 2.5 * v84);
        p73.CrownY = v82 - v74 * 0.52 - (v95 - v74 * 0.62) / 2.5;
    end;

    if not p73.Small then
        local Rear = Mark.Rear;
        local Fore = Mark.Fore;

        if Tier.Sun then
            local v96 = v74 * 2.6;
            Rear.Sun.AnchorPoint = Vector2.new(0.5, 0.5);
            Rear.Sun.Position = UDim2.fromScale(v81 * v83, v82 * v84);
            Rear.Sun.Size = UDim2.fromScale(v96 * v83, v96 * v84);
        end;

        if Tier.Horns then
            local v97 = v74 * 0.95;

            for _, v in { "HornL", "HornR" } do
                local v98 = Rear[v];
                v98.AnchorPoint = Vector2.new(0.5, 1);
                v98.Position = UDim2.fromScale((v81 + (v == "HornL" and -1 or 1) * TextBounds.X * 0.3) * v83, (v82 - v74 * 0.22) * v84);
                v98.Size = UDim2.fromScale(v97 * 0.625 * v83, v97 * v84);
            end;
        end;

        if Tier.Tail then
            local v99 = v74 * 1.7;

            for _, v in { "TailL", "TailR" } do
                local v100 = Rear[v];
                v100.AnchorPoint = Vector2.new(v == "TailL" and 1 or 0, 0);
                v100.Position = UDim2.fromScale((v81 + (v == "TailL" and -1 or 1) * v74 * 0.15) * v83, (v82 + v74 * 0.18) * v84);
                v100.Size = UDim2.fromScale(v99 * v83, v99 * 0.5 * v84);
            end;
        end;

        if Tier.Halo then
            local math_max_ret = math.max(v74 * 1.5, TextBounds.X * 0.55);
            Fore.Halo.AnchorPoint = Vector2.new(0.5, 0.5);
            Fore.Halo.Size = UDim2.fromScale(math_max_ret * v83, math_max_ret * 9 / 28 * v84);
            p73.HaloY = v82 - v74 * 0.78;
        end;
    end;

    p73.Ready = true;
end;

local function fitWidth(u101) -- Line: 645
    -- upvalues: TextService (copy), u26 (copy)
    local Label = u101.Label;
    local Attribute = Label:GetAttribute("MarkAuto");

    if not (Attribute and (Attribute == "X" or Attribute == "XY")) then
        return;
    end;

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = Label.Text;
    GetTextBoundsParams.Font = Label.FontFace;
    GetTextBoundsParams.Size = Label.TextSize;
    GetTextBoundsParams.Width = 10000;
    GetTextBoundsParams.RichText = Label.RichText;
    task.spawn(function() -- Line: 655
        -- upvalues: TextService (ref), GetTextBoundsParams (copy), Label (copy), u26 (ref), u101 (copy)
        local success, result = pcall(function() -- Line: 656
            -- upvalues: TextService (ref), GetTextBoundsParams (ref)
            return TextService:GetTextBoundsAsync(GetTextBoundsParams);
        end);

        if not (success and (Label.Parent and u26[Label] == u101)) then
            return;
        end;

        local Tier = u101.Tier;
        local v102 = Tier and (Tier.Thorn or Tier.Wings) and not u101.Small and (math.ceil(Label.TextSize * (Tier.Wings and 2 or 0.9)) or 0) or 0;
        local Size = Label.Size;
        Label.Size = UDim2.new(Size.X.Scale, math.ceil(result.X) + v102 + 2, Size.Y.Scale, Size.Y.Offset);
    end);
end;

local function sequence(p103) -- Line: 668
    return ColorSequence.new({ ColorSequenceKeypoint.new(0, p103[1]), ColorSequenceKeypoint.new(0.5, p103[2]), ColorSequenceKeypoint.new(1, p103[3]) });
end;

local function moltenSequence(p104, p105) -- Line: 676
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v106 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, p105);
    local v107 = { ColorSequenceKeypoint.new(0, p104[1]), ColorSequenceKeypoint.new(0.22, p104[2]) };

    for _, v in { 0.3, 0.52, 0.74 } do
        table.insert(v107, ColorSequenceKeypoint.new(v - 0.055, p104[1]:Lerp(p104[2], 0.5 + v * 0.5)));
        table.insert(v107, ColorSequenceKeypoint.new(v, v106));
        table.insert(v107, ColorSequenceKeypoint.new(v + 0.055, p104[2]:Lerp(p104[3], v)));
    end;

    table.insert(v107, ColorSequenceKeypoint.new(1, p104[3]));

    return ColorSequence.new(v107);
end;

local u108 = {
    Color3.fromRGB(90, 26, 12),
    Color3.fromRGB(255, 106, 26),
    Color3.fromRGB(255, 240, 176),
    Color3.fromRGB(255, 106, 26)
};

local function heatColour(p109, p110) -- Line: 692
    -- upvalues: u108 (copy)
    local v111 = p110 or u108;
    local v112 = p109 % 1 * #v111;
    local math_floor_ret = math.floor(v112);

    return v111[math_floor_ret % #v111 + 1]:Lerp(v111[(math_floor_ret + 1) % #v111 + 1], v112 - math_floor_ret);
end;

local function heatSequence(p113, p114) -- Line: 700
    -- upvalues: heatColour (copy)
    local v115 = {};

    for i = 0, 8 do
        local v116 = i / 8;
        table.insert(v115, ColorSequenceKeypoint.new(v116, heatColour(v116 * 0.85 + p113, p114)));
        local _ = i;
    end;

    return ColorSequence.new(v115);
end;

local function setRect(p117, p118, p119, p120) -- Line: 709
    -- upvalues: u9 (copy), u23 (copy)
    local v121 = u9[p118];
    p117.ImageRectOffset = v121[p119] + Vector2.new((p120 or 0) * (v121.Stride or v121.Size.X), 0);
    p117.Image = u23[p119] or "rbxassetid://101995532091400";
end;

local function style(p122) -- Line: 716
    -- upvalues: moltenSequence (copy), sequence (copy), strokeThickness (copy), u10 (copy), Color3_new_ret (copy), u1 (copy), u9 (copy), u23 (copy), u24 (copy), layout (copy), fitWidth (copy)
    local Mark = p122.Mark;
    local Tier = p122.Tier;
    local Label = p122.Label;
    local Number = Mark.Number;
    Number.FontFace = Label.FontFace;
    Number.TextSize = Label.TextSize;
    Number.TextScaled = Label.TextScaled;
    Number.TextXAlignment = Label.TextXAlignment;
    Number.TextYAlignment = Label.TextYAlignment;
    Number.RichText = Label.RichText;
    Number.LineHeight = Label.LineHeight;
    Number.TextWrapped = false;
    Number.Text = Label.Text;
    local Temper = Mark.Temper;
    Temper.FontFace = Label.FontFace;
    Temper.TextSize = Label.TextSize;
    Temper.TextScaled = Label.TextScaled;
    Temper.TextXAlignment = Label.TextXAlignment;
    Temper.TextYAlignment = Label.TextYAlignment;
    Temper.RichText = Label.RichText;
    Temper.LineHeight = Label.LineHeight;
    Temper.TextWrapped = false;
    Temper.Text = Label.Text;
    Number.UIGradient.Rotation = Tier.Molten and 75 or 90;
    Number.UIGradient.Color = Tier.Molten and moltenSequence(Tier.Colours, 0.5) or sequence(Tier.Colours);
    Number.UIStroke.Color = Tier.Stroke;
    Number.UIStroke.Thickness = strokeThickness(Label);
    Mark.Glow.Visible = Tier.Glow ~= nil;

    if Tier.Glow then
        Mark.Glow.ImageColor3 = Tier.Glow;
    end;

    local v123;

    if Tier.Light == nil then
        v123 = false;
    else
        v123 = Tier.Light ~= "Quiet";
    end;

    Mark.Temper.Visible = v123;
    Mark.Temper.TextTransparency = 1;
    local v124;

    if Label.TextSize < 16 then
        v124 = not Label.TextScaled;
    else
        v124 = false;
    end;

    p122.Small = v124;
    local v125 = not p122.Small;
    local v126;

    if Tier.Thorn == nil then
        v126 = false;
    else
        v126 = v125;
    end;

    Mark.ThornL.Visible = v126;
    local v127;

    if Tier.Thorn == nil then
        v127 = false;
    else
        v127 = v125;
    end;

    Mark.ThornR.Visible = v127;

    if Tier.Thorn then
        Mark.ThornL.Image = u10[Tier.Thorn];
        Mark.ThornR.Image = u10[Tier.Thorn];
        Mark.ThornL.ImageColor3 = Tier.ThornTint or Color3_new_ret;
        Mark.ThornR.ImageColor3 = Tier.ThornTint or Color3_new_ret;
    end;

    local v128;

    if Tier.Embers == true then
        v128 = v125;
    else
        v128 = false;
    end;

    Mark.Embers.Visible = v128;
    local v129 = Tier.EmberColours or u1;

    for i, child in Mark.Embers:GetChildren() do
        child.BackgroundColor3 = v129[(i - 1) % #v129 + 1];
    end;

    Mark.Aura.Visible = Tier.Aura ~= nil;

    for _, child in Mark.Aura:GetChildren() do
        child.FontFace = Label.FontFace;
        child.TextSize = Label.TextSize;
        child.TextScaled = Label.TextScaled;
        child.TextXAlignment = Label.TextXAlignment;
        child.TextYAlignment = Label.TextYAlignment;
        child.RichText = Label.RichText;
        child.LineHeight = Label.LineHeight;
        child.TextWrapped = false;
        child.Text = Label.Text;

        if Tier.Aura then
            child.TextColor3 = Tier.Aura;
            child.UIStroke.Color = Tier.Aura;
        end;
    end;

    local Back = Mark.Back;
    local Front = Mark.Front;
    local v130;

    if v125 then
        v130 = (Tier.Pyre or (Tier.Wings or Tier.Smoke)) ~= nil;
    else
        v130 = v125;
    end;

    Back.Visible = v130;
    Back.Smoke.Visible = Tier.Smoke == true;
    Back.Pyre.Visible = Tier.Pyre ~= nil;
    Back.WingL.Visible = Tier.Wings ~= nil;
    Back.WingR.Visible = Tier.Wings ~= nil;
    Back.WingL2.Visible = Tier.Wings2 ~= nil;
    Back.WingR2.Visible = Tier.Wings2 ~= nil;

    if Tier.Wings then
        local Sprite = Back.WingL.Sprite;
        local Wings = Tier.Wings;
        local WingL = u9.WingL;
        Sprite.ImageRectOffset = WingL[Wings] + Vector2.new(0 * (WingL.Stride or WingL.Size.X), 0);
        Sprite.Image = u23[Wings] or "rbxassetid://101995532091400";
        local Sprite2 = Back.WingR.Sprite;
        local Wings2 = Tier.Wings;
        local WingR = u9.WingR;
        Sprite2.ImageRectOffset = WingR[Wings2] + Vector2.new(0 * (WingR.Stride or WingR.Size.X), 0);
        Sprite2.Image = u23[Wings2] or "rbxassetid://101995532091400";
    end;

    if Tier.Wings2 then
        local Sprite = Back.WingL2.Sprite;
        local Wings2 = Tier.Wings2;
        local WingL = u9.WingL;
        Sprite.ImageRectOffset = WingL[Wings2] + Vector2.new(0 * (WingL.Stride or WingL.Size.X), 0);
        Sprite.Image = u23[Wings2] or "rbxassetid://101995532091400";
        local Sprite2 = Back.WingR2.Sprite;
        local Wings22 = Tier.Wings2;
        local WingR = u9.WingR;
        Sprite2.ImageRectOffset = WingR[Wings22] + Vector2.new(0 * (WingR.Stride or WingR.Size.X), 0);
        Sprite2.Image = u23[Wings22] or "rbxassetid://101995532091400";
    end;

    local v131;

    if v125 then
        v131 = (Tier.Bar or Tier.FlameRow or (Tier.Crown or Tier.Ash)) ~= nil;
    else
        v131 = v125;
    end;

    Front.Visible = v131;
    local v132;

    if Tier.Bar == true then
        v132 = not Tier.Anvil;
    else
        v132 = false;
    end;

    Front.Bar.Visible = v132;
    local v133;

    if Tier.Anvil == nil then
        v133 = false;
    else
        v133 = v125;
    end;

    Mark.Anvil.Visible = v133;

    if Tier.Anvil then
        Mark.Anvil.Image = u24[Tier.Anvil].Image;
    end;

    Front.Sparks.Visible = Tier.Bar == true;
    Front.Flames.Visible = Tier.FlameRow ~= nil;
    Front.Crown.Visible = Tier.Crown ~= nil;
    Front.Ash.Visible = Tier.Ash == true;
    local v134;

    if v125 then
        v134 = (Tier.Horns or (Tier.Tail or Tier.Sun)) ~= nil;
    else
        v134 = v125;
    end;

    Mark.Rear.Visible = v134;
    Mark.Rear.Sun.Visible = Tier.Sun ~= nil;

    if v125 then
        v125 = (Tier.Halo or Tier.Stars) ~= nil;
    end;

    Mark.Fore.Visible = v125;
    Mark.Rear.HornL.Visible = Tier.Horns ~= nil;
    Mark.Rear.HornR.Visible = Tier.Horns ~= nil;
    Mark.Rear.TailL.Visible = Tier.Tail ~= nil;
    Mark.Rear.TailR.Visible = Tier.Tail ~= nil;
    Mark.Fore.Halo.Visible = Tier.Halo ~= nil;
    Mark.Fore.Stars.Visible = Tier.Stars ~= nil;

    if Tier.Crown then
        local Band = Front.Crown.Band;
        local Crown = Tier.Crown;
        local Crown2 = u9.Crown;
        Band.ImageRectOffset = Crown2[Crown] + Vector2.new(0 * (Crown2.Stride or Crown2.Size.X), 0);
        Band.Image = u23[Crown] or "rbxassetid://101995532091400";
    end;

    layout(p122);
    fitWidth(p122);
end;

local function hash(p135) -- Line: 796
    local v136 = math.sin(p135 * 127.1 + 311.7) * 43758.5453;

    return v136 - math.floor(v136);
end;

local function placeFlame(p137, p138, p139, p140, p141, p142, p143, p144, p145) -- Line: 801
    -- upvalues: u9 (copy), u23 (copy)
    local Px = p145.Px;
    local Flame = u9.Flame;
    p137.ImageRectOffset = Flame[p138] + Vector2.new((p139 or 0) * (Flame.Stride or Flame.Size.X), 0);
    p137.Image = u23[p138] or "rbxassetid://101995532091400";
    p137.Position = UDim2.fromScale(p140 * Px.SX, p141 * Px.SY);
    p137.Size = UDim2.fromScale(p142 * Px.SX, p143 * Px.SY);
    p137.ImageTransparency = p144;
end;

local function animateExtras(p146, p147, p148, p149) -- Line: 809
    -- upvalues: moltenSequence (copy), heatSequence (copy), placeFlame (copy), u9 (copy), u23 (copy)
    local Mark = p146.Mark;
    local Tier = p146.Tier;
    local Px = p146.Px;
    local F = Px.F;
    local X = Px.X;
    local Y = Px.Y;
    local W = Px.W;
    local v150 = X - W / 2;

    if Tier.Molten then
        Mark.Number.UIGradient.Color = moltenSequence(Tier.Colours, math.sin(p147 * 2.4) * 0.5 + 0.5);
    end;

    if Tier.Heat then
        Mark.Number.UIGradient.Color = heatSequence(-p147 * 0.5, Tier.HeatStops);
    end;

    if Tier.Aura then
        local v151 = math.sin(p147 * 6.3) * 0.3 * math.sin(p147 * 2.9 + 1) + 0.7;
        local Wide = Mark.Aura.Wide;
        local Near = Mark.Aura.Near;
        Wide.TextTransparency = 1 - p148 * 0.16 * v151;
        Wide.UIStroke.Transparency = 1 - p148 * 0.16 * v151;
        Near.TextTransparency = 1 - p148 * 0.38 * v151;
        Near.UIStroke.Transparency = 1 - p148 * 0.38 * v151;
    end;

    if p146.Small then
        return;
    end;

    local Back = Mark.Back;
    local Front = Mark.Front;

    if Tier.Wings then
        local v152 = (Tier.WingTilt or 0) + math.sin(p147 * (Tier.WingSpeed or 3)) * (Tier.WingFlap or 9);
        Back.WingL.Rotation = v152;
        Back.WingR.Rotation = -v152;
        Back.WingL.Sprite.ImageTransparency = p149;
        Back.WingR.Sprite.ImageTransparency = p149;

        if Tier.Wings2 then
            local v153 = math.sin(p147 * 3 - 0.9) * 12;
            Back.WingL2.Rotation = v153 + 34;
            Back.WingR2.Rotation = -34 - v153;
            Back.WingL2.Sprite.ImageTransparency = p149;
            Back.WingR2.Sprite.ImageTransparency = p149;
        end;
    end;

    if Tier.Pyre then
        local math_floor_ret = math.floor(W / (F * 0.3) + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret, 4, 10);

        for i, child in Back.Pyre:GetChildren() do
            if math_clamp_ret < i then
                child.ImageTransparency = 1;
            else
                local v154 = (i - 0.5) / math_clamp_ret;
                local v155 = F * (math.sin(v154 * 3.141592653589793) * 0.5 + 0.95) * (math.sin(p147 * 6.5 + i * 2.1) * 0.22 + 0.78);
                local v156 = math.sin(i * 127.1 + 311.7) * 43758.5453;
                local v157 = v155 * (0.8 + 0.2 * (v156 - math.floor(v156)));
                local v158 = math.floor(p147 * 9 + i * 1.7) % 4;
                placeFlame(child, Tier.Pyre, v158, v150 + W * v154 + math.sin(p147 * 1.3 + i) * F * 0.03, Y + F * 0.36, v157 * 0.6, v157, p149, p146);
            end;
        end;
    end;

    if Tier.Smoke then
        for i, child in Back.Smoke:GetChildren() do
            local v159 = (p147 * 0.22 + i / 5) % 1;
            local v160 = F * (0.3 + v159 * 0.6);
            local UDim2_fromScale = UDim2.fromScale;
            local v161 = math.sin((i * 3 + 1) * 127.1 + 311.7) * 43758.5453;
            child.Position = UDim2_fromScale((v150 + W * (v161 - math.floor(v161)) + math.sin(v159 * 4 + i) * F * 0.2) * Px.SX, (Y - F * 0.4 - v159 * F * 1.1) * Px.SY);
            child.Size = UDim2.fromScale(v160 * Px.SX, v160 * Px.SY);
            child.ImageTransparency = 1 - p148 * 0.55 * (1 - v159);
        end;
    end;

    if Tier.FlameRow then
        local math_floor_ret = math.floor(W / (F * 0.2) + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret, 4, 10);

        for i, child in Front.Flames:GetChildren() do
            if math_clamp_ret < i then
                child.ImageTransparency = 1;
            else
                local v162 = (i - 0.5) / math_clamp_ret;
                local v163 = v162 > 0.32 and 1 or 0.6;
                local v164 = (math.sin(p147 * 8 + i * 1.9) * 0.5 + 0.5) * 0.2;
                local v165 = math.sin(i * 127.1 + 311.7) * 43758.5453;
                local v166 = F * v163 * (0.3 + v164 * (0.6 + 0.4 * (v165 - math.floor(v165))));
                local v167 = math.floor(p147 * 10 + i * 1.3) % 4;
                placeFlame(child, Tier.FlameRow, v167, v150 + W * v162, Y - F * (v163 < 1 and 0.12 or 0.3), v166 * 0.6, v166, p149, p146);
            end;
        end;
    end;

    if Tier.Crown then
        local Crown = Front.Crown;
        local v168 = math.sin(p147 * 1.8) * F * 0.05;
        local v169 = F * 0.62 * (Tier.CrownScale or 1);
        local v170 = v169 / 2.5;
        Crown.Position = UDim2.fromScale(X * Px.SX, (p146.CrownY + v168) * Px.SY);
        Crown.Band.ImageTransparency = p149;

        for i = 1, 3 do
            local v171 = Crown["Flame" .. i];
            local v172 = ({ 0.2, 0.5, 0.8 })[i];
            local v173 = F * (i == 2 and 0.34 or 0.24) * (math.sin(p147 * 9 + i * 2.3) * 0.25 + 0.75);
            local Crown2 = Tier.Crown;
            local v174 = math.floor(p147 * 10 + i) % 4;
            local Flame = u9.Flame;
            v171.ImageRectOffset = Flame[Crown2] + Vector2.new((v174 or 0) * (Flame.Stride or Flame.Size.X), 0);
            v171.Image = u23[Crown2] or "rbxassetid://101995532091400";
            v171.Position = UDim2.fromScale(v172, 0.175);
            v171.Size = UDim2.fromScale(v173 * 0.6 / v169, v173 / v170);
            v171.ImageTransparency = p149;
            local _ = i;
        end;
    end;

    if Tier.Bar then
        local Bar = Front.Bar;
        local v175 = math.sin(p147 * 1.8) * 0.15 + 0.75;
        local v176 = Color3.fromRGB(255, 106, 20):Lerp(Color3.fromRGB(255, 240, 176), (math.clamp(v175 - 0.4, 0, 1)));
        Bar.BackgroundTransparency = p149;
        Bar.Metal.BackgroundTransparency = p149;
        Mark.Anvil.ImageTransparency = p149;
        Bar.Metal.Heat.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(42, 26, 20)),
            ColorSequenceKeypoint.new(0.18, Color3.fromRGB(122, 42, 16)),
            ColorSequenceKeypoint.new(0.5, v176),
            ColorSequenceKeypoint.new(0.82, Color3.fromRGB(122, 42, 16)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(42, 26, 20))
        });
        Bar.Shine.BackgroundTransparency = 1 - p148 * (v175 * 0.3 + 0.35);
        Bar.CapL.BackgroundTransparency = p149;
        Bar.CapR.BackgroundTransparency = p149;
        local v177 = Y + F * 0.4;

        for i, child in Front.Sparks:GetChildren() do
            local v178 = math.sin((i + 40) * 127.1 + 311.7) * 43758.5453;
            local v179 = 0.9 + (v178 - math.floor(v178)) * 0.5;
            local v180 = math.sin(i * 127.1 + 311.7) * 43758.5453;
            local v181 = (p147 + (v180 - math.floor(v180)) * 7) / (v179 * 1.6);
            local math_floor_ret = math.floor(v181);
            local v182 = (v181 - math_floor_ret) * 1.6;

            if v182 > 1 then
                child.BackgroundTransparency = 1;
            else
                local v183 = math.sin((i * 3 + math_floor_ret) * 127.1 + 311.7) * 43758.5453;
                local v184 = v183 - math.floor(v183) < 0.5 and -1 or 1;
                local v185 = math.sin((i * 7 + math_floor_ret) * 127.1 + 311.7) * 43758.5453;
                local v186 = X + (v185 - math.floor(v185) - 0.5) * W * 0.7;
                local v187 = math.sin((i + math_floor_ret * 5) * 127.1 + 311.7) * 43758.5453;
                local v188 = v184 * F * (0.4 + (v187 - math.floor(v187)) * 0.8);
                local v189 = math.sin((i * 2 + math_floor_ret) * 127.1 + 311.7) * 43758.5453;
                local v190 = -F * (1.1 + (v189 - math.floor(v189)) * 0.7);
                local v191 = v182 * v179;
                child.Size = UDim2.fromOffset(p146.SparkSize, p146.SparkSize);
                child.Position = UDim2.fromScale((v186 + v188 * v191) * Px.SX, (v177 + v190 * v191 + F * 2.2 * v191 * v191) * Px.SY);
                child.BackgroundColor3 = v182 < 0.35 and Color3.fromRGB(255, 244, 208) or (v182 < 0.7 and Color3.fromRGB(255, 196, 90) or Color3.fromRGB(255, 122, 42));
                child.BackgroundTransparency = 1 - p148 * (1 - v182);
            end;
        end;
    end;

    if Tier.Ash then
        for i, child in Front.Ash:GetChildren() do
            local v192 = (p147 * 0.3 + i / 9) % 1;
            local v193 = math.sin((i + 11) * 127.1 + 311.7) * 43758.5453;
            local v194 = v150 - F * 0.3 + (W + F * 0.6) * (v193 - math.floor(v193)) + math.sin(v192 * 5 + i) * F * 0.15;
            child.Size = UDim2.fromOffset(p146.SparkSize + 1, p146.SparkSize);
            child.Position = UDim2.fromScale(v194 * Px.SX, (Y + F * 0.5 - v192 * F * 1.4) * Px.SY);
            child.BackgroundTransparency = 1 - p148 * math.sin(v192 * 3.141592653589793);
        end;
    end;

    if Tier.Sun then
        Mark.Rear.Sun.Rotation = p147 * 10;
        Mark.Rear.Sun.ImageTransparency = p149;
    end;

    if Tier.Horns then
        for _, v in { "HornL", "HornR" } do
            Mark.Rear[v].Rotation = (v == "HornL" and -1 or 1) * (math.sin(p147 * 1.4) * 2 + 10);
            Mark.Rear[v].ImageTransparency = p149;
        end;
    end;

    if Tier.Tail then
        for _, v in { "TailL", "TailR" } do
            Mark.Rear[v].Rotation = (v == "TailL" and -1 or 1) * math.sin(p147 * 2.2) * 5;
            Mark.Rear[v].ImageTransparency = p149;
        end;
    end;

    if Tier.Halo then
        local Halo = Mark.Fore.Halo;
        Halo.Position = UDim2.fromScale(X * Px.SX, (p146.HaloY + math.sin(p147 * 1.6) * F * 0.05) * Px.SY);
        Halo.ImageTransparency = p149;
    end;

    if Tier.Stars then
        for i, child in Mark.Fore.Stars:GetChildren() do
            local v195 = (p147 * 0.28 + i / 8) % 1;
            local v196 = math.sin((i + 23) * 127.1 + 311.7) * 43758.5453;
            local v197 = v150 - F * 0.4 + (W + F * 0.8) * (v196 - math.floor(v196)) + math.sin(v195 * 4 + i) * F * 0.12;
            local v198 = math.sin((i + 5) * 127.1 + 311.7) * 43758.5453;
            local v199 = F * (0.16 + 0.08 * (v198 - math.floor(v198))) * (math.sin(p147 * 7 + i * 2) * 0.3 + 0.7);
            child.AnchorPoint = Vector2.new(0.5, 0.5);
            child.Position = UDim2.fromScale(v197 * Px.SX, (Y + F * 0.4 - v195 * F * 1.5) * Px.SY);
            child.Size = UDim2.fromScale(v199 * Px.SX, v199 * Px.SY);
            child.ImageTransparency = 1 - p148 * math.sin(v195 * 3.141592653589793);
        end;
    end;
end;

local u200 = {
    Forge = {
        Cycle = 4,
        Rise = 1.5,
        Hold = 0.6,
        Cool = 0.8,
        Reach = 1,
        Peak = 0.75
    },
    WhiteHeat = {
        Cycle = 2.6,
        Rise = 0.9,
        Hold = 0.5,
        Cool = 0.8,
        Reach = 1.35,
        Peak = 0.9,
        White = true
    }
};
local Color3_fromRGB_ret3 = Color3.fromRGB(232, 100, 40);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 196, 96);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 248, 226);
local ColorSequence_new_ret = ColorSequence.new(Color3.fromRGB(255, 110, 92));

local function quarter(p201) -- Line: 994
    local v202 = math.clamp(p201, 0, 1) * 4;

    return math.round(v202) / 4;
end;

local function drift(p203, p204) -- Line: 998
    return math.sin(p203 * 1.7 + p204) * 0.5 + math.sin(p203 * 3.1 + p204 * 2.3) * 0.3 + math.sin(p203 * 7.3 + p204 * 0.7) * 0.2;
end;

local function temperLevel(p205, p206) -- Line: 1002
    local v207 = p206 % p205.Cycle;

    if v207 < p205.Rise then
        return v207 / p205.Rise;
    end;

    local v208 = v207 - p205.Rise;

    if v208 < p205.Hold then
        return 1;
    end;

    local v209 = v208 - p205.Hold;

    return v209 >= p205.Cool and 0 or 1 - v209 / p205.Cool;
end;

local function heatTint(p210, p211) -- Line: 1012
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy)
    if p211 and p210 > 0.6 then
        return Color3_fromRGB_ret5;
    end;

    if p210 > 0.3 then
        return Color3_fromRGB_ret4;
    end;

    return Color3_fromRGB_ret3;
end;

local function paintTemper(p212, p213, p214, p215) -- Line: 1018
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy)
    local v216 = p212.TemperLo or 0;
    local math_max_ret = math.max((p212.TemperHi or 1) - v216, 0.01);
    local v217 = { 0 };

    for i = 0, 10 do
        local v218 = v216 + math_max_ret * i / 10;
        local v219;

        if v217[#v217] + 0.005 < v218 and v218 < 0.995 then
            table.insert(v217, v218);
            v219 = i;
        else
            v219 = i;
        end;
    end;

    table.insert(v217, 1);
    local v220 = {};
    local v221 = {};

    for _, v in v217 do
        local v222 = p214 * p215.Reach - (v - v216) / math_max_ret;
        local v223;

        if p215.White and v222 > 0.6 then
            v223 = Color3_fromRGB_ret5;
        elseif v222 > 0.3 then
            v223 = Color3_fromRGB_ret4;
        else
            v223 = Color3_fromRGB_ret3;
        end;

        table.insert(v220, ColorSequenceKeypoint.new(v, v223));
        local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
        local v224 = math.clamp(v222 * 2, 0, 1) * 4;
        local v225 = 1 - math.round(v224) / 4 * p215.Peak;
        table.insert(v221, NumberSequenceKeypoint_new(v, v225));
    end;

    p213.Color = ColorSequence.new(v220);
    p213.Transparency = NumberSequence.new(v221);
end;

local function guiSeen(p226, p227) -- Line: 1039
    if p226.AbsoluteSize.X < 1 then
        return false;
    end;

    local v228 = p226;

    while p226 do
        if p226:IsA("LayerCollector") then
            if not p226.Enabled then
                return false;
            end;

            if p226:IsA("ScreenGui") then
                if p227 then
                    p227 = p227.ViewportSize;
                end;

                local AbsolutePosition = v228.AbsolutePosition;
                local AbsoluteSize = v228.AbsoluteSize;

                return not (p227 and (AbsolutePosition.X > p227.X or (AbsolutePosition.Y > p227.Y or (AbsolutePosition.X + AbsoluteSize.X < 0 or AbsolutePosition.Y + AbsoluteSize.Y < -60))));
            end;

            local v229 = p226.Adornee or p226.Parent;
            local v230 = nil;

            if v229 and v229:IsA("BasePart") then
                v230 = v229.Position;
            elseif v229 and v229:IsA("Attachment") then
                v230 = v229.WorldPosition;
            end;

            if v230 and p227 then
                local v231 = (1 / 0);

                if p226:IsA("SurfaceGui") then
                    v231 = math.min(p226.MaxDistance > 0 and p226.MaxDistance or 90, 90);
                elseif p226:IsA("BillboardGui") and p226.MaxDistance > 0 then
                    v231 = p226.MaxDistance;
                end;

                local v232 = v230 - p227.CFrame.Position;

                if v231 < v232.Magnitude then
                    return false;
                end;

                if v232:Dot(p227.CFrame.LookVector) < -12 then
                    return false;
                end;
            end;

            return true;
        end;

        if p226:IsA("GuiObject") and not p226.Visible then
            return false;
        end;

        if p226 ~= v228 and (p226:IsA("GuiObject") and p226.ClipsDescendants) then
            local AbsolutePosition = p226.AbsolutePosition;
            local AbsoluteSize = p226.AbsoluteSize;
            local AbsolutePosition2 = v228.AbsolutePosition;
            local AbsoluteSize2 = v228.AbsoluteSize;

            if AbsolutePosition2.X > AbsolutePosition.X + AbsoluteSize.X or (AbsolutePosition2.Y > AbsolutePosition.Y + AbsoluteSize.Y or (AbsolutePosition2.X + AbsoluteSize2.X < AbsolutePosition.X or AbsolutePosition2.Y + AbsoluteSize2.Y < AbsolutePosition.Y)) then
                return false;
            end;
        end;

        p226 = p226.Parent;
    end;

    return false;
end;

local function animate(p233) -- Line: 1086
    -- upvalues: u29 (ref), u28 (ref), u30 (ref), u26 (copy), intact (copy), layout (copy), guiSeen (copy), u200 (copy), paintTemper (copy), ColorSequence_new_ret (copy), animateExtras (copy), u27 (ref)
    u29 = u29 + p233;

    if u29 < 0.03333333333333333 then
        return;
    end;

    local math_min_ret = math.min(u29, 0.25);
    u29 = 0;
    u28 = u28 + math_min_ret;
    local os_clock_ret = os.clock();
    local v234 = u30 <= os_clock_ret;

    if v234 then
        u30 = os_clock_ret + 0.2;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i, v in u26 do
        local Mark = v.Mark;
        local v235 = v234 or v.Seen == nil;
        local v236, v237, v238, v239, v240, v241, v242, v243, v244, v245, v246, v247, v248, v249, v250, v251, v252, v253, v254, v255, v256, v257, v258, v259, v260, v261, v262, v263, v264, v265, v266;

        if v235 then
            if intact(v) then
                if v.Ready then
                    if v235 then
                        v.Seen = guiSeen(Mark, workspace_CurrentCamera);
                    end;

                    if v.Seen then
                        v236 = v.Tier;
                        v237 = i.TextTransparency;
                        v238 = 1 - v237;
                        v239 = u28 + v.Phase;
                        Mark.Number.TextTransparency = v237;
                        Mark.Number.UIStroke.Transparency = v237;

                        if v236.Thorn and not v.Small then
                            Mark.ThornL.ImageTransparency = v237;
                            Mark.ThornR.ImageTransparency = v237;
                        end;

                        v240 = v236.Light;
                        v241 = u200[v240];
                        v242 = 0;
                        v243 = 0;

                        if v241 then
                            v244 = v239 % v241.Cycle;

                            if v244 < v241.Rise then
                                v242 = v244 / v241.Rise;
                            else
                                v245 = v244 - v241.Rise;

                                if v245 < v241.Hold then
                                    v242 = 1;
                                else
                                    v246 = v245 - v241.Hold;

                                    if v246 < v241.Cool then
                                        v242 = 1 - v246 / v241.Cool;
                                    else
                                        v242 = 0;
                                    end;
                                end;
                            end;
                        elseif v240 == "Undying" then
                            v247 = v239 % 1.6;
                            v248 = 1 - math.abs(v247 - 0.1) / 0.12;
                            v249 = math.max(0, v248);
                            v250 = 1 - math.abs(v247 - 0.38) / 0.12;
                            v251 = v249 + math.max(0, v250) * 0.7;
                            v243 = math.min(1, v251);
                        end;

                        if v236.Glow then
                            v252 = nil;

                            if v240 == "Quiet" then
                                v253 = math.sin(v239 * 1.3) * 0.25 + 0.6;
                                v254 = v239 * 0.7;
                                v255 = v.Phase;
                                v256 = v253 + 0.2 * (math.sin(v254 * 1.7 + v255) * 0.5 + math.sin(v254 * 3.1 + v255 * 2.3) * 0.3 + math.sin(v254 * 7.3 + v255 * 0.7) * 0.2);
                                v257 = math.clamp(v256, 0.2, 1);
                                v252 = 1 + 0.05 * (v257 - 0.6);
                            elseif v240 == "Undying" then
                                v257 = v243 * 0.5 + 0.5;
                                v252 = v243 * 0.12 + 1;
                            elseif v236.Pulse then
                                v258 = math.sin(v239 * 3.9) * 0.38 + 0.62;
                                v257 = math.min(1, v258 * (v241 and (v242 * 0.3 + 0.8 or 1) or 1));
                                v252 = math.sin(v239 * 3.9) * 0.08 + 1;
                            else
                                v257 = math.sin(v239 * 2.1) * 0.22 + 0.78;
                            end;

                            Mark.Glow.ImageTransparency = 1 - v238 * v236.GlowAlpha * v257;

                            if v252 then
                                Mark.Glow.Size = UDim2.fromScale(v.GlowW * v252, v.GlowH * v252);
                            end;
                        end;

                        if v241 then
                            Mark.Temper.TextTransparency = v242 > 0 and v237 and v237 or 1;

                            if v242 > 0 then
                                paintTemper(v, Mark.Temper.Rise, v242, v241);
                            end;
                        elseif v240 == "Undying" then
                            Mark.Temper.TextTransparency = v243 > 0 and v237 and v237 or 1;

                            if v243 > 0 then
                                Mark.Temper.Rise.Color = ColorSequence_new_ret;
                                v259 = Mark.Temper.Rise;
                                v260 = NumberSequence.new;
                                v261 = math.clamp(v243, 0, 1) * 4;
                                v259.Transparency = v260(1 - math.round(v261) / 4 * 0.75);
                            end;
                        end;

                        if v240 == "Undying" then
                            v.EmberT = (v.EmberT or v.Phase) + math_min_ret * (v243 * 4 + 1);
                            v262 = v.EmberT;
                        else
                            v262 = v239;
                        end;

                        if v236.Embers and not v.Small then
                            v263 = v;

                            for i2, child in Mark.Embers:GetChildren() do
                                v264 = v263.Seeds[i2];

                                if v264 then
                                    v265 = (v262 + v264.Offset) % 2.4 / 2.4;
                                    v266 = v265 < 0.12 and v265 / 0.12 or (1 - v265) / 0.88;
                                    child.Size = UDim2.fromOffset(v263.SparkSize, v263.SparkSize);
                                    child.Position = UDim2.fromScale(v263.CentreX + (v264.X - 0.5) * v263.SpanX + v264.Drift * v265 * v263.SpanY, v263.CentreY + (v264.Y - 0.5) * v263.SpanY * 0.6 - v265 * v263.SpanY * v264.Rise);
                                    child.BackgroundTransparency = 1 - v238 * v266;
                                end;
                            end;
                        else
                            v263 = v;
                        end;

                        animateExtras(v263, v239, v238, v237);
                    end;
                else
                    layout(v);

                    if v.Ready then
                        if v235 then
                            v.Seen = guiSeen(Mark, workspace_CurrentCamera);
                        end;

                        if v.Seen then
                            v236 = v.Tier;
                            v237 = i.TextTransparency;
                            v238 = 1 - v237;
                            v239 = u28 + v.Phase;
                            Mark.Number.TextTransparency = v237;
                            Mark.Number.UIStroke.Transparency = v237;

                            if v236.Thorn and not v.Small then
                                Mark.ThornL.ImageTransparency = v237;
                                Mark.ThornR.ImageTransparency = v237;
                            end;

                            v240 = v236.Light;
                            v241 = u200[v240];
                            v242 = 0;
                            v243 = 0;

                            if v241 then
                                v244 = v239 % v241.Cycle;

                                if v244 < v241.Rise then
                                    v242 = v244 / v241.Rise;
                                else
                                    v245 = v244 - v241.Rise;

                                    if v245 < v241.Hold then
                                        v242 = 1;
                                    else
                                        v246 = v245 - v241.Hold;

                                        if v246 < v241.Cool then
                                            v242 = 1 - v246 / v241.Cool;
                                        else
                                            v242 = 0;
                                        end;
                                    end;
                                end;
                            elseif v240 == "Undying" then
                                v247 = v239 % 1.6;
                                v248 = 1 - math.abs(v247 - 0.1) / 0.12;
                                v249 = math.max(0, v248);
                                v250 = 1 - math.abs(v247 - 0.38) / 0.12;
                                v251 = v249 + math.max(0, v250) * 0.7;
                                v243 = math.min(1, v251);
                            end;

                            if v236.Glow then
                                v252 = nil;

                                if v240 == "Quiet" then
                                    v253 = math.sin(v239 * 1.3) * 0.25 + 0.6;
                                    v254 = v239 * 0.7;
                                    v255 = v.Phase;
                                    v256 = v253 + 0.2 * (math.sin(v254 * 1.7 + v255) * 0.5 + math.sin(v254 * 3.1 + v255 * 2.3) * 0.3 + math.sin(v254 * 7.3 + v255 * 0.7) * 0.2);
                                    v257 = math.clamp(v256, 0.2, 1);
                                    v252 = 1 + 0.05 * (v257 - 0.6);
                                elseif v240 == "Undying" then
                                    v257 = v243 * 0.5 + 0.5;
                                    v252 = v243 * 0.12 + 1;
                                elseif v236.Pulse then
                                    v258 = math.sin(v239 * 3.9) * 0.38 + 0.62;
                                    v257 = math.min(1, v258 * (v241 and (v242 * 0.3 + 0.8 or 1) or 1));
                                    v252 = math.sin(v239 * 3.9) * 0.08 + 1;
                                else
                                    v257 = math.sin(v239 * 2.1) * 0.22 + 0.78;
                                end;

                                Mark.Glow.ImageTransparency = 1 - v238 * v236.GlowAlpha * v257;

                                if v252 then
                                    Mark.Glow.Size = UDim2.fromScale(v.GlowW * v252, v.GlowH * v252);
                                end;
                            end;

                            if v241 then
                                Mark.Temper.TextTransparency = v242 > 0 and v237 and v237 or 1;

                                if v242 > 0 then
                                    paintTemper(v, Mark.Temper.Rise, v242, v241);
                                end;
                            elseif v240 == "Undying" then
                                Mark.Temper.TextTransparency = v243 > 0 and v237 and v237 or 1;

                                if v243 > 0 then
                                    Mark.Temper.Rise.Color = ColorSequence_new_ret;
                                    v259 = Mark.Temper.Rise;
                                    v260 = NumberSequence.new;
                                    v261 = math.clamp(v243, 0, 1) * 4;
                                    v259.Transparency = v260(1 - math.round(v261) / 4 * 0.75);
                                end;
                            end;

                            if v240 == "Undying" then
                                v.EmberT = (v.EmberT or v.Phase) + math_min_ret * (v243 * 4 + 1);
                                v262 = v.EmberT;
                            else
                                v262 = v239;
                            end;

                            if v236.Embers and not v.Small then
                                v263 = v;

                                for i2, child in Mark.Embers:GetChildren() do
                                    v264 = v263.Seeds[i2];

                                    if v264 then
                                        v265 = (v262 + v264.Offset) % 2.4 / 2.4;
                                        v266 = v265 < 0.12 and v265 / 0.12 or (1 - v265) / 0.88;
                                        child.Size = UDim2.fromOffset(v263.SparkSize, v263.SparkSize);
                                        child.Position = UDim2.fromScale(v263.CentreX + (v264.X - 0.5) * v263.SpanX + v264.Drift * v265 * v263.SpanY, v263.CentreY + (v264.Y - 0.5) * v263.SpanY * 0.6 - v265 * v263.SpanY * v264.Rise);
                                        child.BackgroundTransparency = 1 - v238 * v266;
                                    end;
                                end;
                            else
                                v263 = v;
                            end;

                            animateExtras(v263, v239, v238, v237);
                        end;
                    end;
                end;
            else
                local v267 = u26[i];

                if v267 then
                    for _, v9 in v267.Connections do
                        v9:Disconnect();
                    end;

                    u26[i] = nil;
                end;
            end;
        elseif Mark and Mark.Parent == i then
            if v.Ready then
                if v235 then
                    v.Seen = guiSeen(Mark, workspace_CurrentCamera);
                end;

                if v.Seen then
                    v236 = v.Tier;
                    v237 = i.TextTransparency;
                    v238 = 1 - v237;
                    v239 = u28 + v.Phase;
                    Mark.Number.TextTransparency = v237;
                    Mark.Number.UIStroke.Transparency = v237;

                    if v236.Thorn and not v.Small then
                        Mark.ThornL.ImageTransparency = v237;
                        Mark.ThornR.ImageTransparency = v237;
                    end;

                    v240 = v236.Light;
                    v241 = u200[v240];
                    v242 = 0;
                    v243 = 0;

                    if v241 then
                        v244 = v239 % v241.Cycle;

                        if v244 < v241.Rise then
                            v242 = v244 / v241.Rise;
                        else
                            v245 = v244 - v241.Rise;

                            if v245 < v241.Hold then
                                v242 = 1;
                            else
                                v246 = v245 - v241.Hold;

                                if v246 < v241.Cool then
                                    v242 = 1 - v246 / v241.Cool;
                                else
                                    v242 = 0;
                                end;
                            end;
                        end;
                    elseif v240 == "Undying" then
                        v247 = v239 % 1.6;
                        v248 = 1 - math.abs(v247 - 0.1) / 0.12;
                        v249 = math.max(0, v248);
                        v250 = 1 - math.abs(v247 - 0.38) / 0.12;
                        v251 = v249 + math.max(0, v250) * 0.7;
                        v243 = math.min(1, v251);
                    end;

                    if v236.Glow then
                        v252 = nil;

                        if v240 == "Quiet" then
                            v253 = math.sin(v239 * 1.3) * 0.25 + 0.6;
                            v254 = v239 * 0.7;
                            v255 = v.Phase;
                            v256 = v253 + 0.2 * (math.sin(v254 * 1.7 + v255) * 0.5 + math.sin(v254 * 3.1 + v255 * 2.3) * 0.3 + math.sin(v254 * 7.3 + v255 * 0.7) * 0.2);
                            v257 = math.clamp(v256, 0.2, 1);
                            v252 = 1 + 0.05 * (v257 - 0.6);
                        elseif v240 == "Undying" then
                            v257 = v243 * 0.5 + 0.5;
                            v252 = v243 * 0.12 + 1;
                        elseif v236.Pulse then
                            v258 = math.sin(v239 * 3.9) * 0.38 + 0.62;
                            v257 = math.min(1, v258 * (v241 and (v242 * 0.3 + 0.8 or 1) or 1));
                            v252 = math.sin(v239 * 3.9) * 0.08 + 1;
                        else
                            v257 = math.sin(v239 * 2.1) * 0.22 + 0.78;
                        end;

                        Mark.Glow.ImageTransparency = 1 - v238 * v236.GlowAlpha * v257;

                        if v252 then
                            Mark.Glow.Size = UDim2.fromScale(v.GlowW * v252, v.GlowH * v252);
                        end;
                    end;

                    if v241 then
                        Mark.Temper.TextTransparency = v242 > 0 and v237 and v237 or 1;

                        if v242 > 0 then
                            paintTemper(v, Mark.Temper.Rise, v242, v241);
                        end;
                    elseif v240 == "Undying" then
                        Mark.Temper.TextTransparency = v243 > 0 and v237 and v237 or 1;

                        if v243 > 0 then
                            Mark.Temper.Rise.Color = ColorSequence_new_ret;
                            v259 = Mark.Temper.Rise;
                            v260 = NumberSequence.new;
                            v261 = math.clamp(v243, 0, 1) * 4;
                            v259.Transparency = v260(1 - math.round(v261) / 4 * 0.75);
                        end;
                    end;

                    if v240 == "Undying" then
                        v.EmberT = (v.EmberT or v.Phase) + math_min_ret * (v243 * 4 + 1);
                        v262 = v.EmberT;
                    else
                        v262 = v239;
                    end;

                    if v236.Embers and not v.Small then
                        v263 = v;

                        for i2, child in Mark.Embers:GetChildren() do
                            v264 = v263.Seeds[i2];

                            if v264 then
                                v265 = (v262 + v264.Offset) % 2.4 / 2.4;
                                v266 = v265 < 0.12 and v265 / 0.12 or (1 - v265) / 0.88;
                                child.Size = UDim2.fromOffset(v263.SparkSize, v263.SparkSize);
                                child.Position = UDim2.fromScale(v263.CentreX + (v264.X - 0.5) * v263.SpanX + v264.Drift * v265 * v263.SpanY, v263.CentreY + (v264.Y - 0.5) * v263.SpanY * 0.6 - v265 * v263.SpanY * v264.Rise);
                                child.BackgroundTransparency = 1 - v238 * v266;
                            end;
                        end;
                    else
                        v263 = v;
                    end;

                    animateExtras(v263, v239, v238, v237);
                end;
            else
                layout(v);

                if v.Ready then
                    if v235 then
                        v.Seen = guiSeen(Mark, workspace_CurrentCamera);
                    end;

                    if v.Seen then
                        v236 = v.Tier;
                        v237 = i.TextTransparency;
                        v238 = 1 - v237;
                        v239 = u28 + v.Phase;
                        Mark.Number.TextTransparency = v237;
                        Mark.Number.UIStroke.Transparency = v237;

                        if v236.Thorn and not v.Small then
                            Mark.ThornL.ImageTransparency = v237;
                            Mark.ThornR.ImageTransparency = v237;
                        end;

                        v240 = v236.Light;
                        v241 = u200[v240];
                        v242 = 0;
                        v243 = 0;

                        if v241 then
                            v244 = v239 % v241.Cycle;

                            if v244 < v241.Rise then
                                v242 = v244 / v241.Rise;
                            else
                                v245 = v244 - v241.Rise;

                                if v245 < v241.Hold then
                                    v242 = 1;
                                else
                                    v246 = v245 - v241.Hold;

                                    if v246 < v241.Cool then
                                        v242 = 1 - v246 / v241.Cool;
                                    else
                                        v242 = 0;
                                    end;
                                end;
                            end;
                        elseif v240 == "Undying" then
                            v247 = v239 % 1.6;
                            v248 = 1 - math.abs(v247 - 0.1) / 0.12;
                            v249 = math.max(0, v248);
                            v250 = 1 - math.abs(v247 - 0.38) / 0.12;
                            v251 = v249 + math.max(0, v250) * 0.7;
                            v243 = math.min(1, v251);
                        end;

                        if v236.Glow then
                            v252 = nil;

                            if v240 == "Quiet" then
                                v253 = math.sin(v239 * 1.3) * 0.25 + 0.6;
                                v254 = v239 * 0.7;
                                v255 = v.Phase;
                                v256 = v253 + 0.2 * (math.sin(v254 * 1.7 + v255) * 0.5 + math.sin(v254 * 3.1 + v255 * 2.3) * 0.3 + math.sin(v254 * 7.3 + v255 * 0.7) * 0.2);
                                v257 = math.clamp(v256, 0.2, 1);
                                v252 = 1 + 0.05 * (v257 - 0.6);
                            elseif v240 == "Undying" then
                                v257 = v243 * 0.5 + 0.5;
                                v252 = v243 * 0.12 + 1;
                            elseif v236.Pulse then
                                v258 = math.sin(v239 * 3.9) * 0.38 + 0.62;
                                v257 = math.min(1, v258 * (v241 and (v242 * 0.3 + 0.8 or 1) or 1));
                                v252 = math.sin(v239 * 3.9) * 0.08 + 1;
                            else
                                v257 = math.sin(v239 * 2.1) * 0.22 + 0.78;
                            end;

                            Mark.Glow.ImageTransparency = 1 - v238 * v236.GlowAlpha * v257;

                            if v252 then
                                Mark.Glow.Size = UDim2.fromScale(v.GlowW * v252, v.GlowH * v252);
                            end;
                        end;

                        if v241 then
                            Mark.Temper.TextTransparency = v242 > 0 and v237 and v237 or 1;

                            if v242 > 0 then
                                paintTemper(v, Mark.Temper.Rise, v242, v241);
                            end;
                        elseif v240 == "Undying" then
                            Mark.Temper.TextTransparency = v243 > 0 and v237 and v237 or 1;

                            if v243 > 0 then
                                Mark.Temper.Rise.Color = ColorSequence_new_ret;
                                v259 = Mark.Temper.Rise;
                                v260 = NumberSequence.new;
                                v261 = math.clamp(v243, 0, 1) * 4;
                                v259.Transparency = v260(1 - math.round(v261) / 4 * 0.75);
                            end;
                        end;

                        if v240 == "Undying" then
                            v.EmberT = (v.EmberT or v.Phase) + math_min_ret * (v243 * 4 + 1);
                            v262 = v.EmberT;
                        else
                            v262 = v239;
                        end;

                        if v236.Embers and not v.Small then
                            v263 = v;

                            for i2, child in Mark.Embers:GetChildren() do
                                v264 = v263.Seeds[i2];

                                if v264 then
                                    v265 = (v262 + v264.Offset) % 2.4 / 2.4;
                                    v266 = v265 < 0.12 and v265 / 0.12 or (1 - v265) / 0.88;
                                    child.Size = UDim2.fromOffset(v263.SparkSize, v263.SparkSize);
                                    child.Position = UDim2.fromScale(v263.CentreX + (v264.X - 0.5) * v263.SpanX + v264.Drift * v265 * v263.SpanY, v263.CentreY + (v264.Y - 0.5) * v263.SpanY * 0.6 - v265 * v263.SpanY * v264.Rise);
                                    child.BackgroundTransparency = 1 - v238 * v266;
                                end;
                            end;
                        else
                            v263 = v;
                        end;

                        animateExtras(v263, v239, v238, v237);
                    end;
                end;
            end;
        else
            local v268 = u26[i];

            if v268 then
                for _, v9 in v268.Connections do
                    v9:Disconnect();
                end;

                u26[i] = nil;
            end;
        end;
    end;

    if next(u26) == nil and u27 then
        u27:Disconnect();
        u27 = nil;
    end;
end;

local function ensureLoop() -- Line: 1193
    -- upvalues: u27 (ref), RunService (copy), animate (copy)
    if u27 then
        return;
    end;

    u27 = RunService.Heartbeat:Connect(animate);
end;

function u25.Apply(u269, p270, p271) -- Line: 1198
    -- upvalues: u25 (copy), u26 (copy), restoreLabel (copy), hideLabel (copy), intact (copy), build (copy), layout (copy), fitWidth (copy), style (copy), u27 (ref), RunService (copy), animate (copy)
    if not u269 then
        return;
    end;

    local v272 = u25.Resolve(p270, p271);
    local v273 = u26[u269];

    if v272 then
        hideLabel(u269);

        if u269.AutomaticSize ~= Enum.AutomaticSize.None then
            u269:SetAttribute("MarkAuto", u269.AutomaticSize.Name);
            u269:SetAttribute("MarkWidth", u269.Size.X.Offset);
            u269.AutomaticSize = Enum.AutomaticSize.None;
        end;

        local LevelMark = u269:FindFirstChild("LevelMark");

        if LevelMark and not intact({
            Label = u269,
            Mark = LevelMark
        }) then
            LevelMark:Destroy();
            LevelMark = nil;
        end;

        local v274 = LevelMark or build(u269);
        local u275 = v273;

        if not u275 then
            u275 = {
                Label = u269,
                Mark = v274,
                Phase = math.random() * 6,
                Connections = {},
                Seeds = {}
            };

            for i = 1, 6 do
                u275.Seeds[i] = {
                    Offset = (i - 1) / 6 * 2.4 + math.random() * 0.3,
                    X = math.random(),
                    Y = math.random(),
                    Drift = (math.random() - 0.5) * 0.5,
                    Rise = 0.9 + math.random() * 0.5
                };
                local _ = i;
            end;

            local Connections = u275.Connections;
            local PropertyChangedSignal = u269:GetPropertyChangedSignal("AbsoluteSize");
            table.insert(Connections, PropertyChangedSignal:Connect(function() -- Line: 1231
                -- upvalues: layout (ref), u275 (ref)
                layout(u275);
            end));
            local Connections2 = u275.Connections;
            local PropertyChangedSignal2 = u269:GetPropertyChangedSignal("Text");
            table.insert(Connections2, PropertyChangedSignal2:Connect(function() -- Line: 1234
                -- upvalues: intact (ref), u275 (ref), u269 (copy), layout (ref), fitWidth (ref)
                if not intact(u275) then
                    return;
                end;

                u275.Mark.Number.Text = u269.Text;
                u275.Mark.Temper.Text = u269.Text;

                for _, child in u275.Mark.Aura:GetChildren() do
                    child.Text = u269.Text;
                end;

                layout(u275);
                fitWidth(u275);
            end));
            table.insert(u275.Connections, u269.Destroying:Connect(function() -- Line: 1244
                -- upvalues: u269 (copy), u26 (ref)
                local v276 = u269;
                local v277 = u26[v276];

                if not v277 then
                    return;
                end;

                for _, v in v277.Connections do
                    v:Disconnect();
                end;

                u26[v276] = nil;
            end));
            local Connections3 = u275.Connections;
            local PropertyChangedSignal3 = v274.Number:GetPropertyChangedSignal("TextBounds");
            table.insert(Connections3, PropertyChangedSignal3:Connect(function() -- Line: 1247
                -- upvalues: layout (ref), u275 (ref)
                layout(u275);
            end));
            u26[u269] = u275;
        end;

        u275.Mark = v274;
        u275.Tier = v272;
        u275.Ready = false;
        u275.Seen = nil;
        style(u275);

        if not u27 then
            u27 = RunService.Heartbeat:Connect(animate);
        end;

        return v274;
    end;

    if v273 then
        local v278 = u26[u269];

        if v278 then
            for _, v in v278.Connections do
                v:Disconnect();
            end;

            u26[u269] = nil;
        end;
    end;

    local LevelMark = u269:FindFirstChild("LevelMark");

    if LevelMark then
        LevelMark:Destroy();
    end;

    restoreLabel(u269);
end;

return u25;
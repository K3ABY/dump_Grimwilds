-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local ContentProvider = game:GetService("ContentProvider");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Ambience = require(ReplicatedStorage.Data.Ambience);
local ActionData = require(ReplicatedStorage.Data.ActionData);
local PassiveData = require(ReplicatedStorage.Data.PassiveData);
local ClassData = require(ReplicatedStorage.Data.ClassData);
local UI = ReplicatedStorage:WaitForChild("Storage"):WaitForChild("UI");
local LocalPlayer = Players.LocalPlayer;
local Random_new_ret = Random.new();
local Font_new_ret = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://12187606624", Enum.FontWeight.Bold);
local Font_new_ret3 = Font.new("rbxassetid://12187606624", Enum.FontWeight.Regular, Enum.FontStyle.Italic);
local Color3_fromRGB_ret = Color3.fromRGB(244, 234, 210);
local Color3_fromRGB_ret2 = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret3 = Color3.fromRGB(214, 204, 180);
local Color3_fromRGB_ret4 = Color3.fromRGB(214, 205, 184);
local Color3_fromRGB_ret5 = Color3.fromRGB(168, 160, 144);
local Color3_fromRGB_ret6 = Color3.fromRGB(240, 205, 120);
local Color3_fromRGB_ret7 = Color3.fromRGB(196, 132, 52);
local Color3_fromRGB_ret8 = Color3.fromRGB(240, 168, 104);
local Color3_fromRGB_ret9 = Color3.fromRGB(196, 160, 255);
local Color3_fromRGB_ret10 = Color3.fromRGB(10, 8, 6);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 244, 222);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret12 = Color3.fromRGB(64, 61, 56);
local Vector2_new_ret = Vector2.new(1920, 1080);
local Vector2_new_ret2 = Vector2.new(960, 282);
local u1 = {
    Points = {
        Tag = "Stat Points",
        Template = "SkillCardTemplate",
        Accent = Color3_fromRGB_ret6
    },
    Action = {
        Tag = "New Active",
        Template = "SkillCardTemplate",
        Accent = Color3_fromRGB_ret8
    },
    Passive = {
        Tag = "New Passive",
        Template = "PassiveCardTemplate",
        Accent = Color3_fromRGB_ret9
    }
};
local u2 = { "One", "Two", "Three", "Four", "Five", "Six" };
local u3 = { "LevelUpRiser", "LevelUpGust", "LevelUpSparkle", "LevelUpBoom", "LevelUpChime", "LevelUpShine", "LevelUpTail", "LevelUpPoint", "LevelUpUnlock", "LevelUp" };
local u4 = {};
u4.__index = u4;

local function tween(p5, p6, p7, p8, p9, p10, p11, p12) -- Line: 87
    -- upvalues: TweenService (copy)
    local v13 = TweenService:Create(p5, TweenInfo.new(p6, p8 or Enum.EasingStyle.Quad, p9 or Enum.EasingDirection.Out, p11 or 0, p12 or false, p10 or 0), p7);
    v13:Play();

    return v13;
end;

local function make(p14, p15, p16) -- Line: 94
    local Instance_new_ret = Instance.new(p14);

    if Instance_new_ret:IsA("GuiObject") then
        Instance_new_ret.BorderSizePixel = 0;
        Instance_new_ret.BackgroundTransparency = 1;
    end;

    for i, v in pairs(p16 or {}) do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Parent = p15;

    return Instance_new_ret;
end;

local function corner(p17, p18) -- Line: 107
    -- upvalues: make (copy)
    return make("UICorner", p17, {
        CornerRadius = p18 or UDim.new(1, 0)
    });
end;

local function stroke(p19, p20, p21, p22, p23) -- Line: 111
    -- upvalues: make (copy)
    return make("UIStroke", p19, {
        Color = p20,
        Thickness = p21 or 1,
        Transparency = p22 or 0,
        ApplyStrokeMode = p23 and Enum.ApplyStrokeMode.Contextual or Enum.ApplyStrokeMode.Border
    });
end;

local function sequence(p24) -- Line: 120
    local v25 = {};

    for _, v in ipairs(p24) do
        table.insert(v25, NumberSequenceKeypoint.new(v[1], v[2]));
    end;

    return NumberSequence.new(v25);
end;

local function offset(p26) -- Line: 128
    return UDim2.fromOffset(p26.X, p26.Y);
end;

local function hex(p27) -- Line: 132
    return string.format("#%02x%02x%02x", math.round(p27.R * 255), math.round(p27.G * 255), (math.round(p27.B * 255)));
end;

local function asImage(p28) -- Line: 136
    if type(p28) == "number" then
        return "rbxassetid://" .. p28;
    end;

    if type(p28) ~= "string" or p28 == "" then
        return nil;
    end;

    if string.match(p28, "^%d+$") then
        return "rbxassetid://" .. p28;
    end;

    return p28;
end;

local function find(p29, p30) -- Line: 151
    for i in string.gmatch(p30, "[^%.]+") do
        if p29 then
            p29 = p29:FindFirstChild(i);
        end;
    end;

    return p29;
end;

local function label(p31, p32) -- Line: 159
    -- upvalues: make (copy), Color3_fromRGB_ret (copy), Font_new_ret2 (copy)
    local v33 = make("TextLabel", p31, {
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        TextSize = 16,
        RichText = false,
        TextColor3 = Color3_fromRGB_ret,
        FontFace = Font_new_ret2
    });

    for i, v in pairs(p32) do
        v33[i] = v;
    end;

    return v33;
end;

local function hideLook(p34) -- Line: 176
    local u35 = {};

    local function save(p36) -- Line: 178
        -- upvalues: u35 (copy)
        local v37 = {};

        if p36:IsA("GuiObject") and p36.BackgroundTransparency < 1 then
            v37.BackgroundTransparency = p36.BackgroundTransparency;
        end;

        if p36:IsA("ImageLabel") or p36:IsA("ImageButton") then
            v37.ImageTransparency = p36.ImageTransparency;
        elseif p36:IsA("TextLabel") or p36:IsA("TextButton") then
            v37.TextTransparency = p36.TextTransparency;
        elseif p36:IsA("UIStroke") then
            v37.Transparency = p36.Transparency;
        end;

        if next(v37) then
            u35[p36] = v37;

            for i in pairs(v37) do
                p36[i] = 1;
            end;
        end;
    end;

    save(p34);

    for _, descendant in ipairs(p34:GetDescendants()) do
        save(descendant);
    end;

    return u35;
end;

local function showLook(p38, p39, p40) -- Line: 204
    -- upvalues: tween (copy)
    for i, v in pairs(p38) do
        local v41 = i;
        local v42 = {};

        for i2, v2 in pairs(v) do
            if v2 < 1 then
                v42[i2] = v2;
            end;
        end;

        if next(v42) then
            tween(v41, p39, v42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, p40);
        end;
    end;
end;

local function fadeTree(p43, p44) -- Line: 219
    -- upvalues: tween (copy)
    for _, descendant in ipairs(p43:GetDescendants()) do
        local v45 = {};

        if descendant:IsA("GuiObject") and descendant.BackgroundTransparency < 1 then
            v45.BackgroundTransparency = 1;
        end;

        if descendant:IsA("TextLabel") then
            v45.TextTransparency = 1;
        elseif descendant:IsA("ImageLabel") then
            v45.ImageTransparency = 1;
        elseif descendant:IsA("UIStroke") then
            v45.Transparency = 1;
        end;

        if next(v45) then
            tween(descendant, p44, v45, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        end;
    end;
end;

local u46 = nil;
local u47 = {};

local function soundTemplate(p48) -- Line: 243
    -- upvalues: u47 (copy), Ambience (copy), u46 (ref), SoundService (copy)
    if u47[p48] then
        return u47[p48];
    end;

    local v49 = Ambience.Sounds[p48];

    if not v49 then
        return nil;
    end;

    if not u46 then
        u46 = Instance.new("Folder");
        u46.Name = "LevelUpSounds";
        u46.Parent = SoundService;
    end;

    local Sound = Instance.new("Sound");
    Sound.Name = p48;

    for i, v in pairs(v49) do
        Sound[i] = v;
    end;

    Sound.Parent = u46;
    u47[p48] = Sound;

    return Sound;
end;

local function playSound(p50, p51) -- Line: 266
    -- upvalues: soundTemplate (copy), SoundService (copy)
    local v52 = soundTemplate(p50);

    if not v52 then
        return nil;
    end;

    local u53 = v52:Clone();

    for i, v in pairs(p51 or {}) do
        u53[i] = v;
    end;

    u53.Parent = SoundService;
    u53:Play();

    if p51 and p51.TimePosition then
        u53.TimePosition = p51.TimePosition;
    end;

    local task_delay = task.delay;
    local v54 = (v52.TimeLength > 0 and v52.TimeLength or 6) / math.max(u53.PlaybackSpeed, 0.1) + 0.5;
    task_delay(math.min(v54, 12), function() -- Line: 281
        -- upvalues: u53 (copy)
        u53:Destroy();
    end);

    return u53;
end;

local function playEndingIn(p55, p56) -- Line: 289
    -- upvalues: soundTemplate (copy), playSound (copy)
    local v57 = soundTemplate(p55);

    if not v57 then
        return;
    end;

    playSound(p55, {
        TimePosition = math.max(0, (v57.TimeLength > 0 and v57.TimeLength or 4) - p56)
    });
end;

local function duckMusic(p58) -- Line: 299
    -- upvalues: LocalPlayer (copy), Ambience (copy), tween (copy)
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);

    if not (success and (type(result) == "table" and result.ActiveMusic)) then
        return;
    end;

    for i in pairs(result.ActiveMusic) do
        local u59 = result.Music and result.Music[i];
        local v60 = Ambience.Music[i];
        local u61 = v60 and v60.Sound and v60.Sound.Volume;

        if u59 and (u61 and not (result.MusicTweens and result.MusicTweens[i])) then
            tween(u59, 0.25, {
                Volume = u61 * 0.35
            });
            task.delay(p58, function() -- Line: 310
                -- upvalues: result (copy), i (copy), tween (ref), u59 (copy), u61 (copy)
                if result.ActiveMusic[i] and not (result.MusicTweens and result.MusicTweens[i]) then
                    tween(u59, 1.4, {
                        Volume = u61
                    }, Enum.EasingStyle.Sine);
                end;
            end);
        end;
    end;
end;

local function cameraShake(p62, p63) -- Line: 319
    -- upvalues: LocalPlayer (copy)
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.FXHandler);

    if success and (type(result) == "table" and result.CameraShake) then
        pcall(result.CameraShake, result, p62, p63);
    end;
end;

local function streak(p64, p65, p66, p67, p68, p69, p70, p71) -- Line: 329
    -- upvalues: make (copy), sequence (copy), tween (copy)
    local Vector2_new_ret3 = Vector2.new(math.cos(p66), (math.sin(p66)));
    local u72 = make("Frame", p64, {
        BackgroundTransparency = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(p65.X, p65.Y),
        Size = UDim2.fromOffset(p71 or 3, p68),
        Rotation = math.deg(p66) + 90,
        BackgroundColor3 = p70
    });
    make("UICorner", u72, {
        CornerRadius = UDim.new(1, 0)
    });
    make("UIGradient", u72, {
        Rotation = 90,
        Transparency = sequence({ { 0, 0 }, { 1, 1 } })
    });
    local v73 = p65 + Vector2_new_ret3 * p67;
    tween(u72, p69, {
        Position = UDim2.fromOffset(v73.X, v73.Y),
        Size = UDim2.fromOffset((p71 or 3) * 0.6, p68 * 0.25)
    }, Enum.EasingStyle.Quint);
    tween(u72, p69 * 0.55, {
        BackgroundTransparency = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, p69 * 0.45);
    task.delay(p69 + 0.05, function() -- Line: 344
        -- upvalues: u72 (copy)
        u72:Destroy();
    end);
end;

local function gatherGlint(p74, p75, p76, p77, p78, p79) -- Line: 350
    -- upvalues: make (copy), Random_new_ret (copy), sequence (copy), tween (copy)
    local Vector2_new_ret3 = Vector2.new(math.cos(p76), (math.sin(p76)));
    local v80 = p75 + Vector2_new_ret3 * p77;
    local u81 = make("Frame", p74, {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(v80.X, v80.Y),
        Size = UDim2.fromOffset(2, Random_new_ret:NextNumber(14, 30)),
        Rotation = math.deg(p76 + 3.141592653589793) + 90,
        BackgroundColor3 = p79
    });
    make("UICorner", u81, {
        CornerRadius = UDim.new(1, 0)
    });
    make("UIGradient", u81, {
        Rotation = 90,
        Transparency = sequence({ { 0, 0 }, { 1, 1 } })
    });
    local v82 = {};
    local v83 = p75 + Vector2_new_ret3 * 24;
    v82.Position = UDim2.fromOffset(v83.X, v83.Y);
    tween(u81, p78, v82, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    tween(u81, p78 * 0.35, {
        BackgroundTransparency = 0.05
    });
    tween(u81, p78 * 0.25, {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(2, 4)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, p78 * 0.75);
    task.delay(p78 + 0.05, function() -- Line: 366
        -- upvalues: u81 (copy)
        u81:Destroy();
    end);
end;

local function ember(p84, p85, p86, p87, p88, p89) -- Line: 372
    -- upvalues: make (copy), Random_new_ret (copy), tween (copy)
    local u90 = make("Frame", p84, {
        Rotation = 45,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(p85.X, p85.Y),
        Size = UDim2.fromOffset(p89, p89),
        BackgroundColor3 = p88
    });
    local v91 = make("ImageLabel", u90, {
        Image = "rbxassetid://6679618752",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(6, 6),
        ImageColor3 = p88
    });
    local v92 = Random_new_ret:NextNumber(-40, 40);
    local v93 = {};
    local v94 = p85 + Vector2.new(v92, -p86);
    v93.Position = UDim2.fromOffset(v94.X, v94.Y);
    v93.Rotation = 45 + Random_new_ret:NextNumber(-120, 120);
    tween(u90, p87, v93, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    tween(u90, p87 * 0.25, {
        BackgroundTransparency = 0.1
    });
    tween(v91, p87 * 0.25, {
        ImageTransparency = 0.55
    });
    tween(u90, p87 * 0.4, {
        BackgroundTransparency = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, p87 * 0.6);
    tween(v91, p87 * 0.4, {
        ImageTransparency = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, p87 * 0.6);
    task.delay(p87 + 0.05, function() -- Line: 395
        -- upvalues: u90 (copy)
        u90:Destroy();
    end);
end;

local function shockRing(p95, p96, p97, p98, u99, p100, u101, p102) -- Line: 400
    -- upvalues: make (copy), tween (copy)
    local u103 = make("Frame", p95, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(p96.X, p96.Y),
        Size = UDim2.fromOffset(p98, p98)
    });
    make("UICorner", u103, {
        CornerRadius = UDim.new(1, 0)
    });
    local u104 = make("UIStroke", u103, {
        Transparency = 1,
        Color = p97,
        Thickness = p100 or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    });
    task.delay(p102 or 0, function() -- Line: 408
        -- upvalues: u103 (copy), u104 (copy), tween (ref), u101 (copy), u99 (copy)
        if not u103.Parent then
            return;
        end;

        u104.Transparency = 0.05;
        tween(u103, u101, {
            Size = UDim2.fromOffset(u99, u99)
        }, Enum.EasingStyle.Quint);
        tween(u104, u101, {
            Thickness = 0,
            Transparency = 1
        }, Enum.EasingStyle.Quad);
        task.delay(u101 + 0.05, function() -- Line: 415
            -- upvalues: u103 (ref)
            u103:Destroy();
        end);
    end);
end;

local function bloom(p105, p106, p107, p108, p109, p110, p111) -- Line: 422
    -- upvalues: make (copy), tween (copy)
    local u112 = make("ImageLabel", p105, {
        Image = "rbxassetid://6679618752",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(p106.X, p106.Y),
        Size = UDim2.fromOffset(p108, p108),
        ImageColor3 = p107,
        ImageTransparency = p110
    });
    tween(u112, p111, {
        ImageTransparency = 1,
        Size = UDim2.fromOffset(p109, p109)
    }, Enum.EasingStyle.Quad);
    task.delay(p111 + 0.05, function() -- Line: 432
        -- upvalues: u112 (copy)
        u112:Destroy();
    end);
end;

local function shakeFrame(u113, u114, u115, u116) -- Line: 438
    -- upvalues: Random_new_ret (copy), RunService (copy)
    local os_clock_ret = os.clock();
    local u117 = Random_new_ret:NextNumber(0, 1000);
    local u118 = nil;
    u118 = RunService.RenderStepped:Connect(function() -- Line: 442
        -- upvalues: os_clock_ret (copy), u116 (copy), u113 (copy), u114 (copy), u118 (ref), u115 (copy), u117 (copy)
        local v119 = (os.clock() - os_clock_ret) / u116;

        if v119 >= 1 or not u113.Parent then
            u113.Position = u114;
            u118:Disconnect();

            return;
        end;

        local v120 = u115 * (1 - v119) ^ 2;
        local v121 = os.clock() * 40;
        u113.Position = u114 + UDim2.fromOffset(math.noise(v121, u117) * v120 * 2, math.noise(u117, v121) * v120 * 2);
    end);

    return u118;
end;

local function fillFallback(p122, p123, p124, p125) -- Line: 460
    -- upvalues: find (copy)
    local v126 = find(p122, "Content.Header.SkillName");

    if v126 then
        v126.Text = p124.Name or p123;
    end;

    local v127 = find(p122, "Content.Description");

    if v127 then
        local success, result = pcall(p125.FormatDescription, p123);
        v127.RichText = true;
        v127.Text = success and result and result or (p124.Description or "");
    end;

    local v128 = p124.Image or p124.Icon;

    if type(v128) == "number" then
        v128 = "rbxassetid://" .. v128;
    elseif type(v128) == "string" and v128 ~= "" then
        if string.match(v128, "^%d+$") then
            v128 = "rbxassetid://" .. v128;
        end;
    else
        v128 = nil;
    end;

    local v129 = find(p122, "Socket.Icon");
    local v130 = find(p122, "Socket.Monogram");

    if v129 then
        v129.Image = v128 or "";
        v129.Visible = v128 ~= nil;
    end;

    if v130 then
        v130.Visible = v128 == nil;
        v130.Text = string.upper((string.sub(p124.Name or p123, 1, 1)));
    end;

    for _, v in ipairs({ "Content.Header.Well", "Content.Header.Source" }) do
        local v131 = find(p122, v);

        if v131 then
            v131.Visible = false;
        end;
    end;
end;

function u4.BuildCard(p132, p133, p134, p135) -- Line: 492
    -- upvalues: u1 (copy), UI (copy), find (copy), Color3_fromRGB_ret6 (copy), ActionData (copy), PassiveData (copy), fillFallback (copy), make (copy), hideLook (copy)
    local v136 = u1[p134.Kind];
    local v137;

    if v136 then
        v137 = UI:FindFirstChild(v136.Template);
    else
        v137 = v136;
    end;

    if not v137 then
        return nil;
    end;

    local v138 = v137:Clone();
    v138.Name = p134.Kind .. "Card";
    v138.AnchorPoint = Vector2.new(0.5, 0);
    v138.Size = UDim2.fromOffset(400, 0);
    v138.AutomaticSize = Enum.AutomaticSize.Y;

    if p134.Kind == "Points" then
        local v139 = p135.StatPoints or 3;
        local math_max_ret = math.max((p135.Level or 1) - (p135.From or 0), 1);
        local v140 = p135.Unspent or v139;
        local v141 = p132.UI and p132.UI.PlayerClient and p132.UI.PlayerClient.State == "Camp";
        local v142 = find(v138, "Content.Header.SkillName");

        if v142 then
            v142.Text = "Ready to Spend";
        end;

        local v143 = find(v138, "Content.Header.Well");

        if v143 then
            v143.Visible = false;
        end;

        local v144 = find(v138, "Content.Description");

        if v144 then
            v144.RichText = true;
            local v145 = Color3_fromRGB_ret6;
            local v146 = Color3_fromRGB_ret6;
            v144.Text = string.format("<font color=\"%s\"><b>+%d</b></font> %s, <font color=\"%s\"><b>%d</b></font> unspent in total. %s", string.format("#%02x%02x%02x", math.round(v145.R * 255), math.round(v145.G * 255), (math.round(v145.B * 255))), v139, math_max_ret > 1 and "from " .. math_max_ret .. " levels" or "this level", string.format("#%02x%02x%02x", math.round(v146.R * 255), math.round(v146.G * 255), (math.round(v146.B * 255))), v140, v141 and "Open your attributes to spend them." or "Spend them at camp.");
        end;

        local v147 = find(v138, "Socket.Icon");

        if v147 then
            v147.Visible = false;
        end;

        local v148 = find(v138, "Socket.Monogram");

        if v148 then
            v148.Visible = true;
            v148.Text = "";
            v148.TextColor3 = Color3_fromRGB_ret6;
        end;
    else
        local v149 = p134.Kind == "Action" and ActionData or PassiveData;
        local v150 = v149[p134.Name] or {
            Name = p134.Name
        };
        local v151;

        if p132.UI and p132.UI.FillSkillCard then
            v151 = pcall(p132.UI.FillSkillCard, p132.UI, v138, p134.Kind, p134.Name, v150, v149);
        else
            v151 = false;
        end;

        if not v151 then
            fillFallback(v138, p134.Name, v150, v149);
        end;
    end;

    local Socket = v138:FindFirstChild("Socket");
    local v152;

    if Socket then
        v152 = Socket:FindFirstChild("Icon");
    else
        v152 = Socket;
    end;

    local v153;

    if Socket then
        v153 = Socket:FindFirstChild("Monogram");
    else
        v153 = Socket;
    end;

    local v154;

    if v152 and v152.Visible then
        v154 = v152 or v153;
    else
        v154 = v153;
    end;

    local v155 = {
        Frame = v138,
        Entry = p134,
        Kind = v136,
        Gains = p135,
        Plate = v138:FindFirstChild("Plate"),
        Studs = v138:FindFirstChild("Studs"),
        Socket = Socket,
        Face = v154
    };
    local v156;

    if v154 then
        v156 = v154:IsA("ImageLabel") and v154.ImageColor3 or v154.TextColor3;
    else
        v156 = v154;
    end;

    v155.FaceColour = v156;

    if Socket then
        Socket = Socket:FindFirstChild("Gem");
    end;

    v155.Gem = Socket;
    v155.Monogram = v153;

    if v154 then
        v155.FaceScale = make("UIScale", v154, {
            Scale = 1
        });
    end;

    v155.Saved = hideLook(v138);
    local LevelTagTemplate = UI:FindFirstChild("LevelTagTemplate");

    if LevelTagTemplate then
        local v157 = LevelTagTemplate:Clone();
        v157.Name = "LevelTag";
        local Label = v157:FindFirstChild("Label");

        if Label then
            Label.Text = v136.Tag;
            Label.TextColor3 = v136.Accent;
        end;

        v157.Parent = v138;
        v155.Tag = v157;
        v155.TagColour = v157.ImageColor3;
        v155.TagScale = make("UIScale", v157, {
            Scale = 1
        });
        v155.TagSaved = hideLook(v157);
    end;

    v138.Parent = p133;

    return v155;
end;

function u4.RevealCard(p158, u159, u160, u161) -- Line: 589
    -- upvalues: playSound (copy), tween (copy), showLook (copy), Color3_fromRGB_ret11 (copy), Color3_new_ret (copy), bloom (copy), Random_new_ret (copy), streak (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret12 (copy)
    local Accent = u159.Kind.Accent;
    local SocketAt = u159.SocketAt;
    playSound("LevelUpGust", {
        Volume = 0.22,
        PlaybackSpeed = 1.45
    });
    local Frame = u159.Frame;
    local v162 = {};
    local Rest = u159.Rest;
    v162.Position = UDim2.fromOffset(Rest.X, Rest.Y);
    tween(Frame, 0.55, v162, Enum.EasingStyle.Quint);
    tween(u159.Scale, 0.6, {
        Scale = 1.12
    }, Enum.EasingStyle.Back);
    showLook(u159.Saved, 0.4, 0);

    if u159.Plate then
        local ImageColor3 = u159.Plate.ImageColor3;
        u159.Plate.ImageColor3 = Color3_fromRGB_ret11;
        tween(u159.Plate, 0.8, {
            ImageColor3 = ImageColor3
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.1);
    end;

    if u159.Studs then
        for _, child in ipairs(u159.Studs:GetChildren()) do
            if child:IsA("ImageLabel") then
                local ImageColor3 = child.ImageColor3;
                child.ImageColor3 = Color3_new_ret;
                tween(child, 0.8, {
                    ImageColor3 = ImageColor3
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.1);
            end;
        end;
    end;

    if u159.Tag then
        task.delay(0.16, function() -- Line: 615
            -- upvalues: u161 (copy), showLook (ref), u159 (copy), tween (ref)
            if not u161() then
                return;
            end;

            showLook(u159.TagSaved, 0.08, 0);
            u159.TagScale.Scale = 1.8;
            tween(u159.TagScale, 0.16, {
                Scale = 1
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        end);
        task.delay(0.32, function() -- Line: 623
            -- upvalues: u161 (copy), u159 (copy), Color3_fromRGB_ret11 (ref), tween (ref), bloom (ref), u160 (copy), Accent (copy), Random_new_ret (ref), streak (ref)
            if not u161() then
                return;
            end;

            u159.Tag.ImageColor3 = Color3_fromRGB_ret11;
            tween(u159.Tag, 0.7, {
                ImageColor3 = u159.TagColour
            }, Enum.EasingStyle.Quad);
            u159.TagScale.Scale = 0.94;
            tween(u159.TagScale, 0.25, {
                Scale = 1
            }, Enum.EasingStyle.Back);
            local v163 = u159.Rest + Vector2.new(0, 1.12);
            local v164 = u159.Tag.Size.X.Offset * 1.12 / 2;
            bloom(u160, v163, Accent, 80, 200, 0.5, 0.45);

            for _, v in ipairs({ -1, 1 }) do
                local v165 = v;

                for i = 1, 4 do
                    local v166 = (v165 < 0 and 3.141592653589793 or 0) + Random_new_ret:NextNumber(-0.35, 0.35);
                    streak(u160, v163 + Vector2.new(v165 * (v164 - 6), Random_new_ret:NextNumber(-4, 4)), v166, Random_new_ret:NextNumber(40, 90), Random_new_ret:NextNumber(8, 14), Random_new_ret:NextNumber(0.3, 0.45), Random_new_ret:NextNumber() < 0.5 and Accent or Color3_fromRGB_ret11, 2);
                    local _ = i;
                end;
            end;
        end);
    end;

    if u159.Entry.Kind ~= "Points" then
        local Face = u159.Face;

        if Face then
            if Face:IsA("ImageLabel") then
                Face.ImageColor3 = Color3_fromRGB_ret12;
            else
                Face.TextColor3 = Color3_fromRGB_ret12;
            end;
        end;

        task.delay(0.32, function() -- Line: 681
            -- upvalues: u161 (copy), Face (copy), u159 (copy), Color3_new_ret (ref), tween (ref), playSound (ref), SocketAt (copy), bloom (ref), u160 (copy), Accent (copy), Random_new_ret (ref), streak (ref), Color3_fromRGB_ret11 (ref)
            if not u161() then
                return;
            end;

            if Face then
                local v167 = Face:IsA("ImageLabel") and {
                    ImageColor3 = u159.FaceColour
                } or {
                    TextColor3 = u159.FaceColour
                };

                if Face:IsA("ImageLabel") then
                    Face.ImageColor3 = Color3_new_ret;
                else
                    Face.TextColor3 = Color3_new_ret;
                end;

                tween(Face, 0.6, v167, Enum.EasingStyle.Quad);
            end;

            if u159.FaceScale then
                u159.FaceScale.Scale = 1.3;
                tween(u159.FaceScale, 0.45, {
                    Scale = 1
                }, Enum.EasingStyle.Back);
            end;

            if u159.Socket then
                local ImageColor3 = u159.Socket.ImageColor3;
                u159.Socket.ImageColor3 = Color3_new_ret;
                tween(u159.Socket, 0.6, {
                    ImageColor3 = ImageColor3
                });
            end;

            if u159.Gem then
                local Size = u159.Gem.Size;
                tween(u159.Gem, 0.18, {
                    Size = UDim2.fromOffset(Size.X.Offset * 1.9, Size.Y.Offset * 1.9)
                }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, 1, true);
            end;

            playSound("LevelUpUnlock");

            if SocketAt then
                bloom(u160, SocketAt, Accent, 90, 220, 0.15, 0.8);
                bloom(u160, SocketAt, Color3_new_ret, 60, 120, 0.35, 0.35);

                for i = 1, 12 do
                    local v168 = i / 12 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.2, 0.2);
                    streak(u160, SocketAt + Vector2.new(math.cos(v168), (math.sin(v168))) * 30, v168, Random_new_ret:NextNumber(60, 110), Random_new_ret:NextNumber(12, 20), Random_new_ret:NextNumber(0.45, 0.65), i % 2 == 0 and Accent or Color3_fromRGB_ret11, 2);
                    local _ = i;
                end;
            end;
        end);

        return;
    end;

    local Monogram = u159.Monogram;

    if not Monogram then
        return;
    end;

    local u169 = u159.Gains.StatPoints or 3;
    local math_clamp_ret = math.clamp(u169, 1, 6);

    for i = 1, math_clamp_ret do
        task.delay((i - 1) * 0.12 + 0.24, function() -- Line: 651
            -- upvalues: u161 (copy), Monogram (copy), u169 (copy), i (copy), math_clamp_ret (copy), u159 (copy), tween (ref), playSound (ref), SocketAt (copy), bloom (ref), u160 (copy), Color3_fromRGB_ret6 (ref), streak (ref), Random_new_ret (ref)
            if not u161() then
                return;
            end;

            Monogram.Text = "+" .. math.round(u169 * i / math_clamp_ret);

            if u159.FaceScale then
                u159.FaceScale.Scale = 1.45;
                tween(u159.FaceScale, 0.28, {
                    Scale = 1
                }, Enum.EasingStyle.Back);
            end;

            playSound("LevelUpPoint", {
                PlaybackSpeed = (i - 1) * 0.12 + 1
            });

            if SocketAt then
                bloom(u160, SocketAt, Color3_fromRGB_ret6, 70, 130, 0.45, 0.4);

                for i2 = 1, 4 do
                    streak(u160, SocketAt, Random_new_ret:NextNumber(-2.9845130209103035, -0.15707963267948966), Random_new_ret:NextNumber(46, 86), 10, 0.45, Color3_fromRGB_ret6, 2);
                    local _ = i2;
                end;
            end;
        end);
        local _ = i;
    end;
end;

function u4.new(p170) -- Line: 721
    -- upvalues: u4 (copy), u3 (copy), soundTemplate (copy), ContentProvider (copy), UI (copy)
    local v171 = setmetatable({}, u4);
    v171.UI = p170;
    v171.Queue = {};
    v171.Playing = false;
    task.spawn(function() -- Line: 728
        -- upvalues: u3 (ref), soundTemplate (ref), ContentProvider (ref), UI (ref)
        local u172 = {};

        for _, v in ipairs(u3) do
            local v173 = soundTemplate(v);

            if v173 then
                table.insert(u172, v173);
            end;
        end;

        pcall(function() -- Line: 736
            -- upvalues: ContentProvider (ref), u172 (copy)
            ContentProvider:PreloadAsync(u172);
        end);
        pcall(function() -- Line: 739
            -- upvalues: ContentProvider (ref), UI (ref)
            ContentProvider:PreloadAsync({
                "rbxassetid://6679618752",
                "rbxassetid://131056736988985",
                "rbxassetid://86170462725501",
                "rbxassetid://78039850241808",
                "rbxassetid://137268786068203",
                "rbxassetid://139849498316878",
                "rbxassetid://126794637506001",
                UI:FindFirstChild("LevelTagTemplate")
            });
        end);
    end);

    return v171;
end;

local function merge(p174, p175) -- Line: 747
    p174.From = math.min(p174.From or (p175.From or 0), p175.From or (p174.From or 0));
    p174.Level = math.max(p174.Level or 0, p175.Level or 0);
    p174.StatPoints = (p174.StatPoints or 0) + (p175.StatPoints or 0);
    p174.Unspent = p175.Unspent or p174.Unspent;
    p174.Class = p175.Class or p174.Class;
    p174.Actions = p174.Actions or {};
    p174.Passives = p174.Passives or {};

    for _, v in ipairs(p175.Actions or {}) do
        table.insert(p174.Actions, v);
    end;

    for _, v in ipairs(p175.Passives or {}) do
        table.insert(p174.Passives, v);
    end;
end;

function u4.Show(u176, p177) -- Line: 763
    -- upvalues: merge (copy)
    if type(p177) ~= "table" then
        return;
    end;

    table.insert(u176.Queue, p177);

    if u176.Playing then
        return;
    end;

    u176.Playing = true;
    task.spawn(function() -- Line: 772
        -- upvalues: u176 (copy), merge (ref)
        local PlayerGui = game.Players.LocalPlayer:FindFirstChild("PlayerGui");
        local os_clock_ret = os.clock();

        while os.clock() - os_clock_ret < 40 and (PlayerGui and PlayerGui:FindFirstChild("UnderCinematic") or (workspace:GetAttribute("CutsceneHold") or workspace:GetAttribute("CutscenePending"))) do
            task.wait(0.2);
        end;

        while #u176.Queue > 0 do
            local table_remove_ret = table.remove(u176.Queue, 1);

            while #u176.Queue > 0 do
                merge(table_remove_ret, table.remove(u176.Queue, 1));
            end;

            local success, result = pcall(u176.Play, u176, table_remove_ret);

            if not success then
                warn("[LevelUp] screen failed:", result);

                if u176.Gui then
                    u176.Gui:Destroy();
                    u176.Gui = nil;
                end;
            end;
        end;

        u176.Playing = false;
    end);
end;

function u4.Play(u178, p179) -- Line: 798
    -- upvalues: ClassData (copy), Color3_fromRGB_ret6 (copy), make (copy), LocalPlayer (copy), Color3_fromRGB_ret10 (copy), sequence (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), Color3_fromRGB_ret11 (copy), Random_new_ret (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), label (copy), Font_new_ret (copy), Color3_new_ret (copy), Color3_fromRGB_ret7 (copy), u2 (copy), Font_new_ret3 (copy), Color3_fromRGB_ret5 (copy), RunService (copy), duckMusic (copy), playEndingIn (copy), playSound (copy), tween (copy), gatherGlint (copy), shockRing (copy), Color3_fromRGB_ret8 (copy), streak (copy), ember (copy), fadeTree (copy)
    local v180 = p179.From or (p179.Level or 1) - 1;
    local v181 = p179.Level or v180 + 1;
    local v182 = ClassData[p179.Class];
    local v183 = v182 and typeof(v182.Colour) == "Color3" and v182.Colour or Color3_fromRGB_ret6;
    local v184 = {};

    if (p179.StatPoints or 0) > 0 then
        table.insert(v184, {
            Kind = "Points"
        });
    end;

    for _, v in ipairs(p179.Actions or {}) do
        table.insert(v184, {
            Kind = "Action",
            Name = v
        });
    end;

    for _, v in ipairs(p179.Passives or {}) do
        table.insert(v184, {
            Kind = "Passive",
            Name = v
        });
    end;

    local u185 = true;
    local u186 = true;

    local function alive() -- Line: 817
        -- upvalues: u185 (ref)
        return u185;
    end;

    local v187 = {};
    local u188 = make("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"), {
        Name = "LevelUpUI",
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        DisplayOrder = 60,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    });
    u178.Gui = u188;
    local v189 = make("Frame", u188, {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_fromRGB_ret10
    });
    make("UIGradient", v189, {
        Rotation = 90,
        Transparency = sequence({ { 0, 0 }, { 0.3, 0.55 }, { 0.62, 0.6 }, { 1, 0.05 } })
    });
    local v190 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    };
    local v191 = Vector2_new_ret;
    v190.Size = UDim2.fromOffset(v191.X, v191.Y);
    local v192 = make("Frame", u188, v190);
    local u193 = make("UIScale", v192, {
        Scale = 1
    });

    local function refit() -- Line: 843
        -- upvalues: u188 (copy), u193 (copy), Vector2_new_ret (ref)
        local AbsoluteSize = u188.AbsoluteSize;

        if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then
            u193.Scale = math.min(AbsoluteSize.X / Vector2_new_ret.X, AbsoluteSize.Y / Vector2_new_ret.Y);
        end;
    end;

    local AbsoluteSize = u188.AbsoluteSize;

    if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then
        u193.Scale = math.min(AbsoluteSize.X / Vector2_new_ret.X, AbsoluteSize.Y / Vector2_new_ret.Y);
    end;

    local PropertyChangedSignal = u188:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(v187, PropertyChangedSignal:Connect(refit));
    local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
    local u194 = make("Frame", v192, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2_fromScale_ret,
        Size = UDim2.fromScale(1, 1)
    });
    local v195 = make("UIScale", u194, {
        Scale = 1
    });
    local v196 = {
        Image = "rbxassetid://6679618752",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5)
    };
    local v197 = Vector2_new_ret2;
    v196.Position = UDim2.fromOffset(v197.X, v197.Y);
    v196.Size = UDim2.fromOffset(40, 40);
    v196.ImageColor3 = Color3_fromRGB_ret6;
    local u198 = make("ImageLabel", u194, v196);
    local v199 = {
        Image = "rbxassetid://6679618752",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5)
    };
    local v200 = Vector2_new_ret2;
    v199.Position = UDim2.fromOffset(v200.X, v200.Y);
    v199.Size = UDim2.fromOffset(0, 0);
    v199.ImageColor3 = Color3_fromRGB_ret11;
    local v201 = make("ImageLabel", u194, v199);
    local v202 = {
        AnchorPoint = Vector2.new(0.5, 0.5)
    };
    local v203 = Vector2_new_ret2;
    v202.Position = UDim2.fromOffset(v203.X, v203.Y);
    v202.Size = UDim2.fromOffset(0, 0);
    local v204 = make("Frame", u194, v202);
    local v205 = make("UIScale", v204, {
        Scale = 0.2
    });
    local v206 = {};

    for i = 1, 20 do
        local v207 = Random_new_ret:NextNumber(300, 560);
        local v208 = make("Frame", v204, {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(Random_new_ret:NextNumber(3, 13), v207 * 2),
            Rotation = (i - 1) * 18 + Random_new_ret:NextNumber(-6, 6),
            BackgroundColor3 = i % 3 == 0 and Color3_fromRGB_ret or Color3_fromRGB_ret6
        });
        make("UIGradient", v208, {
            Rotation = 90,
            Transparency = sequence({ { 0, 1 }, { 0.5, 0.1 }, { 0.502, 1 }, { 1, 1 } })
        });
        table.insert(v206, v208);
        local _ = i;
    end;

    local v209 = {
        Image = "rbxassetid://131056736988985",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5)
    };
    local v210 = Vector2_new_ret2;
    v209.Position = UDim2.fromOffset(v210.X, v210.Y);
    v209.Size = UDim2.fromOffset(270, 270);
    v209.ImageColor3 = Color3_fromRGB_ret6;
    local v211 = make("ImageLabel", u194, v209);
    local v212 = make("UIScale", v211, {
        Scale = 0.6
    });
    local v213 = {
        Image = "rbxassetid://86170462725501",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5)
    };
    local v214 = Vector2_new_ret2;
    v213.Position = UDim2.fromOffset(v214.X, v214.Y);
    v213.Size = UDim2.fromOffset(320, 320);
    v213.ImageColor3 = v183;
    local v215 = make("ImageLabel", u194, v213);
    local v216 = make("Frame", u194, {
        Size = UDim2.fromScale(1, 1)
    });
    local v217 = {
        AnchorPoint = Vector2.new(0.5, 0.5)
    };
    local v218 = Vector2_new_ret2;
    v217.Position = UDim2.fromOffset(v218.X, v218.Y);
    v217.Size = UDim2.fromOffset(168, 168);
    local u219 = make("Frame", u194, v217);
    local v220 = make("UIScale", u219, {
        Scale = 0.3
    });
    local v221 = make("ImageLabel", u219, {
        Image = "rbxassetid://78039850241808",
        ImageTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        ImageColor3 = Color3_fromRGB_ret3
    });
    local v222;

    if type(p179.Class) == "string" then
        v222 = ClassData[p179.Class] or nil;
    else
        v222 = nil;
    end;

    local v223 = v222 and v222.Colour and v222.Colour:Lerp(Color3_fromRGB_ret, 0.35) or Color3_fromRGB_ret4;
    local v224 = make("CanvasGroup", u219, {
        GroupTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 1, 2),
        Size = UDim2.fromOffset(280, 58)
    });
    make("Frame", v224, {
        BackgroundTransparency = 0.08,
        Position = UDim2.fromOffset(5, 5),
        Size = UDim2.new(1, -10, 1, -10),
        BackgroundColor3 = Color3.fromRGB(20, 17, 22)
    });
    make("ImageLabel", v224, {
        Image = "rbxassetid://137268786068203",
        SliceScale = 0.3,
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(52, 28, 68, 36),
        ImageColor3 = Color3_fromRGB_ret2
    });
    local v225 = make("Frame", v224, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(0, 40),
        AutomaticSize = Enum.AutomaticSize.X
    });
    make("UIListLayout", v225, {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder
    });

    if v222 and v222.Icon then
        make("ImageLabel", v225, {
            LayoutOrder = 1,
            Size = UDim2.fromOffset(30, 30),
            Image = v222.Icon,
            ImageColor3 = v223
        });
    end;

    make("UIStroke", label(v225, {
        LayoutOrder = 2,
        TextSize = 36,
        TextTransparency = 0,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 40),
        FontFace = Font_new_ret,
        TextColor3 = v223,
        Text = type(p179.Class) == "string" and (p179.Class or "Level") or "Level"
    }), {
        Thickness = 1.5,
        Transparency = 0.2,
        Color = Color3_fromRGB_ret10,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual or Enum.ApplyStrokeMode.Border
    });

    local function numberLabel(p226) -- Line: 979
        -- upvalues: label (ref), u219 (copy), Font_new_ret (ref), Color3_new_ret (ref), make (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret10 (ref)
        local v227 = label(u219, {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, -2),
            Size = UDim2.fromScale(1, 0.8),
            FontFace = Font_new_ret,
            TextSize = p226 >= 10 and 70 or 84,
            TextColor3 = Color3_new_ret,
            Text = tostring(p226)
        });
        make("UIGradient", v227, {
            Rotation = 90,
            Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret), ColorSequenceKeypoint.new(0.6, Color3_fromRGB_ret6), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret7) })
        });

        return v227, make("UIStroke", v227, {
            Thickness = 2.5,
            Transparency = 1,
            Color = Color3_fromRGB_ret10,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual or Enum.ApplyStrokeMode.Border
        }), make("UIScale", v227, {
            Scale = 1
        });
    end;

    local v228, v229, v230 = numberLabel(v180);
    local v231, v232, v233 = numberLabel(v181);
    v233.Scale = 2.2;
    local Vector2_new_ret3 = Vector2.new(960, 468);
    local v234 = label(u194, {
        TextSize = 108,
        Text = "Level Up",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(Vector2_new_ret3.X, Vector2_new_ret3.Y),
        Size = UDim2.fromOffset(1000, 120),
        FontFace = Font_new_ret,
        TextColor3 = Color3_new_ret
    });
    make("UIGradient", v234, {
        Rotation = 90,
        Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret), ColorSequenceKeypoint.new(0.55, Color3_fromRGB_ret6), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret7) })
    });
    local v235 = make("UIStroke", v234, {
        Thickness = 3,
        Transparency = 1,
        Color = Color3_fromRGB_ret10,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual or Enum.ApplyStrokeMode.Border
    });
    local v236 = make("UIScale", v234, {
        Scale = 2.6
    });
    local v237 = v181 - v180 > 1 and (string.format("%s levels", u2[v181 - v180] or tostring(v181 - v180)) or "") or "";
    local v238 = label(u194, {
        TextSize = 23,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(960, 538),
        Size = UDim2.fromOffset(900, 28),
        FontFace = Font_new_ret3,
        TextColor3 = Color3_fromRGB_ret5,
        Text = v237
    });
    local v239 = make("Frame", u194, {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(960, 576),
        Size = UDim2.fromOffset(18, 18)
    });
    local v240 = make("ImageLabel", v239, {
        Image = "rbxassetid://139849498316878",
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(360, 30),
        ImageColor3 = Color3_fromRGB_ret2,
        ResampleMode = Enum.ResamplerMode.Pixelated
    });
    local v241 = make("UIScale", v240, {
        Scale = 0
    });
    local v242 = {};

    for _, v in ipairs({ -1, 1 }) do
        local v243 = make("ImageLabel", v239, {
            Image = "rbxassetid://126794637506001",
            AnchorPoint = Vector2.new(v < 0 and 1 or 0, 0.5),
            Position = UDim2.new(0.5, v * 178, 0.5, 0),
            Size = UDim2.fromOffset(0, 4),
            ImageColor3 = Color3_fromRGB_ret2,
            ResampleMode = Enum.ResamplerMode.Pixelated
        });
        make("UIGradient", v243, {
            Transparency = v < 0 and sequence({ { 0, 1 }, { 0.75, 0 }, { 1, 0 } }) or sequence({ { 0, 0 }, { 0.25, 0 }, { 1, 1 } })
        });
        table.insert(v242, v243);
    end;

    local v244 = make("Frame", u194, {
        Size = UDim2.fromScale(1, 1)
    });
    local u245 = make("Frame", u194, {
        Size = UDim2.fromScale(1, 1)
    });
    local v246 = {};

    for _, v in ipairs(v184) do
        local success, result = pcall(u178.BuildCard, u178, v244, v, p179);

        if success and result then
            table.insert(v246, result);
        elseif not success then
            warn("[LevelUp] card failed:", result);
        end;
    end;

    local v247 = make("Frame", u188, {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3_fromRGB_ret11
    });
    RunService.Heartbeat:Wait();

    if not u188.Parent then
        return;
    end;

    local math_max_ret = math.max(u193.Scale, 0.01);
    local v248 = 1;
    local v249 = 612;

    while v248 <= #v246 do
        local math_min_ret = math.min(3, #v246 - v248 + 1);
        local v250 = math_min_ret * 448.00000000000006 + (math_min_ret - 1) * 22;
        local v251 = 0;

        for i = 0, math_min_ret - 1 do
            local v252 = v246[v248 + i];
            local v253 = v252.Frame.AbsoluteSize.Y / math_max_ret * 1.12;
            v251 = math.max(v251, v253);
            v252.Rest = Vector2.new(960 - v250 / 2 + i * 470.00000000000006 + 224.00000000000003, v249);
            local Frame = v252.Frame;
            local v254 = v252.Rest + Vector2.new(0, 26);
            Frame.Position = UDim2.fromOffset(v254.X, v254.Y);
            v252.Scale = make("UIScale", v252.Frame, {
                Scale = 0.9856000000000001
            });
            local v255;

            if v252.Socket then
                local Socket = v252.Socket;
                v252.SocketAt = v252.Rest + Vector2.new((Socket.Position.X.Offset + Socket.Size.X.Offset / 2 - 200) * 1.12, v253 / 2);
                v255 = i;
            else
                v255 = i;
            end;
        end;

        v249 = v249 + (v251 + 22);
        v248 = v248 + math_min_ret;
    end;

    local v256 = #v246 * 0.22 + 1 + 3.1;
    duckMusic(v256 + 0.3);
    playEndingIn("LevelUpRiser", 0.45);
    playSound("LevelUpGust");
    playSound("LevelUpSparkle");
    tween(v189, 0.35, {
        BackgroundTransparency = 0.18
    });
    tween(u198, 0.45, {
        ImageTransparency = 0.25,
        Size = UDim2.fromOffset(200, 200)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    tween(v220, 0.35, {
        Scale = 0.85
    }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0.04);
    tween(v221, 0.25, {
        ImageTransparency = 0
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.04);
    tween(v228, 0.25, {
        TextTransparency = 0
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.06);
    tween(v229, 0.25, {
        Transparency = 0.2
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.06);

    for i = 1, 26 do
        local u257 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local u258 = Random_new_ret:NextNumber(0, 0.1575);
        task.delay(u258, function() -- Line: 1129
            -- upvalues: u185 (ref), gatherGlint (ref), u245 (copy), Vector2_new_ret2 (ref), u257 (copy), Random_new_ret (ref), u258 (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret (ref)
            if u185 then
                gatherGlint(u245, Vector2_new_ret2, u257, Random_new_ret:NextNumber(260, 520), 0.45 - u258, Random_new_ret:NextNumber() < 0.7 and Color3_fromRGB_ret6 or Color3_fromRGB_ret);
            end;
        end);
        local _ = i;
    end;

    tween(v234, 0.2, {
        TextTransparency = 0
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0.25);
    tween(v236, 0.2, {
        Scale = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0.25);
    task.delay(0.26, playSound, "LevelUpBoom");
    task.delay(0.30000000000000004, playSound, "LevelUpChime");
    task.wait(0.45);

    if not u188.Parent then
        return;
    end;

    playSound("LevelUpShine");
    playSound("LevelUp");
    playSound("LevelUpTail");
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.FXHandler);

    if success and (type(result) == "table" and result.CameraShake) then
        pcall(result.CameraShake, result, 0.35, 0.45);
    end;

    local os_clock_ret = os.clock();
    local u259 = Random_new_ret:NextNumber(0, 1000);
    local u260 = nil;
    local u261 = 0.38;
    local u262 = 9;
    u260 = RunService.RenderStepped:Connect(function() -- Line: 442
        -- upvalues: os_clock_ret (copy), u261 (copy), u194 (copy), UDim2_fromScale_ret (copy), u260 (ref), u262 (copy), u259 (copy)
        local v263 = (os.clock() - os_clock_ret) / u261;

        if v263 >= 1 or not u194.Parent then
            u194.Position = UDim2_fromScale_ret;
            u260:Disconnect();

            return;
        end;

        local v264 = u262 * (1 - v263) ^ 2;
        local v265 = os.clock() * 40;
        u194.Position = UDim2_fromScale_ret + UDim2.fromOffset(math.noise(v265, u259) * v264 * 2, math.noise(u259, v265) * v264 * 2);
    end);
    table.insert(v187, u260);
    v247.BackgroundTransparency = 0.5;
    tween(v247, 0.5, {
        BackgroundTransparency = 1
    });
    v235.Transparency = 0.15;
    local u266 = label(u194, {
        TextSize = 108,
        TextTransparency = 0.35,
        Text = "Level Up",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(Vector2_new_ret3.X, Vector2_new_ret3.Y),
        Size = UDim2.fromOffset(1000, 120),
        FontFace = Font_new_ret,
        TextColor3 = Color3_fromRGB_ret6
    });
    tween(make("UIScale", u266, {
        Scale = 1
    }), 0.6, {
        Scale = 1.4
    }, Enum.EasingStyle.Quint);
    tween(u266, 0.6, {
        TextTransparency = 1
    });
    task.delay(0.65, function() -- Line: 1174
        -- upvalues: u266 (copy)
        u266:Destroy();
    end);
    tween(v230, 0.22, {
        Scale = 0.4
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    tween(v228, 0.18, {
        TextTransparency = 1
    });
    tween(v229, 0.18, {
        Transparency = 1
    });
    v231.TextTransparency = 0;
    v232.Transparency = 0.2;
    tween(v233, 0.5, {
        Scale = 1
    }, Enum.EasingStyle.Back);
    v220.Scale = 1.18;
    tween(v220, 0.6, {
        Scale = 1
    }, Enum.EasingStyle.Back);
    v221.ImageColor3 = Color3_fromRGB_ret11;
    tween(v221, 0.8, {
        ImageColor3 = Color3_fromRGB_ret3
    });
    tween(v224, 0.35, {
        GroupTransparency = 0
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.1);
    u198.Size = UDim2.fromOffset(700, 700);
    u198.ImageTransparency = 0;
    tween(u198, 1.1, {
        ImageTransparency = 0.38,
        Size = UDim2.fromOffset(580, 580)
    }, Enum.EasingStyle.Quint);
    v201.Size = UDim2.fromOffset(320, 320);
    v201.ImageTransparency = 0;
    tween(v201, 0.9, {
        ImageTransparency = 0.55,
        Size = UDim2.fromOffset(190, 190)
    }, Enum.EasingStyle.Quint);
    tween(v205, 0.9, {
        Scale = 1
    }, Enum.EasingStyle.Quint);

    for _, v in ipairs(v206) do
        v.BackgroundTransparency = 0.25;
        tween(v, 1.2, {
            BackgroundTransparency = Random_new_ret:NextNumber(0.62, 0.82)
        }, Enum.EasingStyle.Quad);
    end;

    tween(v204, v256 - 0.45 + 0.6, {
        Rotation = 34
    }, Enum.EasingStyle.Linear);
    v211.ImageTransparency = 0.05;
    tween(v211, 0.9, {
        ImageTransparency = 0.5
    });
    tween(v212, 0.7, {
        Scale = 1
    }, Enum.EasingStyle.Back);
    tween(v211, v256 - 0.45 + 0.6, {
        Rotation = 70
    }, Enum.EasingStyle.Linear);
    tween(v215, 0.6, {
        ImageTransparency = 0.78
    });
    tween(v215, v256 - 0.45 + 0.6, {
        Rotation = -45
    }, Enum.EasingStyle.Linear);
    shockRing(v216, Vector2_new_ret2, Color3_fromRGB_ret11, 140, 760, 5, 0.75, 0);
    shockRing(v216, Vector2_new_ret2, Color3_fromRGB_ret6, 140, 560, 3, 0.65, 0.07);
    shockRing(v216, Vector2_new_ret2, v183, 160, 400, 2, 0.6, 0.15);

    for i = 1, 40 do
        local v267 = i / 40 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.08, 0.08);
        streak(u245, Vector2_new_ret2 + Vector2.new(math.cos(v267), (math.sin(v267))) * 60, v267, Random_new_ret:NextNumber(220, 520), Random_new_ret:NextNumber(20, 46), Random_new_ret:NextNumber(0.6, 1.05), i % 4 == 0 and Color3_fromRGB_ret or (i % 4 == 2 and Color3_fromRGB_ret8 or Color3_fromRGB_ret6), Random_new_ret:NextNumber(2, 4));
        local _ = i;
    end;

    task.delay(1.1, function() -- Line: 1224
        -- upvalues: u185 (ref), tween (ref), u198 (copy)
        if u185 then
            tween(u198, 1.4, {
                ImageTransparency = 0.48,
                Size = UDim2.fromOffset(640, 640)
            }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, -1, true);
        end;
    end);
    task.spawn(function() -- Line: 1231
        -- upvalues: u186 (ref), u185 (ref), ember (ref), u245 (copy), Random_new_ret (ref), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret8 (ref)
        while u186 and u185 do
            ember(u245, Vector2.new(Random_new_ret:NextNumber(560, 1360), Random_new_ret:NextNumber(420, 820)), Random_new_ret:NextNumber(160, 320), Random_new_ret:NextNumber(1.6, 2.6), Random_new_ret:NextNumber() < 0.75 and Color3_fromRGB_ret6 or Color3_fromRGB_ret8, Random_new_ret:NextNumber(3, 6));
            task.wait(0.07);
        end;
    end);
    task.wait(0.3);
    tween(v238, 0.5, {
        TextTransparency = 0.05
    });
    tween(v240, 0.3, {
        ImageTransparency = 0
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.1);
    tween(v241, 0.45, {
        Scale = 1
    }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0.1);

    for _, v in ipairs(v242) do
        tween(v, 0.6, {
            Size = UDim2.fromOffset(150, 4)
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0.05);
    end;

    task.wait(0.25000000000000006);

    for i, v in ipairs(v246) do
        task.delay((i - 1) * 0.22, function() -- Line: 1250
            -- upvalues: u185 (ref), u178 (copy), v (copy), u245 (copy), alive (copy)
            if u185 then
                u178:RevealCard(v, u245, alive);
            end;
        end);
    end;

    task.wait(v256 - 1);
    u186 = false;
    fadeTree(u194, 0.5);
    tween(v189, 0.65, {
        BackgroundTransparency = 1
    });
    tween(v195, 0.5, {
        Scale = 0.95
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    tween(u194, 0.5, {
        Position = UDim2_fromScale_ret - UDim2.fromOffset(0, 24)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    tween(v205, 0.5, {
        Scale = 0.6
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    task.wait(0.7);
    u185 = false;

    for _, v in ipairs(v187) do
        v:Disconnect();
    end;

    u188:Destroy();

    if u178.Gui == u188 then
        u178.Gui = nil;
    end;
end;

return u4;
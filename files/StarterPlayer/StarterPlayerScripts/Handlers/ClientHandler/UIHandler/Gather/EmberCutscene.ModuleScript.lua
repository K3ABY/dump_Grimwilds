-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local Sounds = ReplicatedStorage.Storage.FX.Sounds;
local LocalPlayer = Players.LocalPlayer;
local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(115, 255, 40);
local Color3_fromRGB_ret2 = Color3.fromRGB(239, 230, 210);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 255, 60);
local Font_new_ret = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Heavy);
local u2 = { {
        Time = 4.55,
        Side = "Right"
    }, {
        Time = 5.75,
        Side = "Left"
    } };
local u3 = { 8, 16 };
local u4 = {
    Brightness = 2.2,
    Range = 11,
    Colour = Color3.fromRGB(140, 255, 70)
};
local u5 = {
    Offset = Vector3.new(0, 2, 6),
    Brightness = 0.9,
    Range = 14,
    Colour = Color3.fromRGB(255, 196, 150)
};
local u6 = {
    {
        Time = 0,
        Position = Vector3.new(7, 2.5, 13),
        Look = Vector3.new(0, -0.5, -1.5),
        Fov = 50
    },
    {
        Time = 2.4,
        Position = Vector3.new(5.5, 2, 10.5),
        Look = Vector3.new(0, -0.3, -1.5),
        Fov = 47,
        Ease = "Smooth"
    },
    {
        Time = 2.4,
        Cut = true,
        Position = Vector3.new(0, -1.8, 7.5),
        Look = "Chest",
        Fov = 55
    },
    {
        Time = 4.1,
        Position = Vector3.new(0, -1.4, 6.5),
        Look = "Chest",
        Fov = 52,
        Ease = "Smooth"
    },
    {
        Time = 4.1,
        Cut = true,
        Position = Vector3.new(-5.5, 3, 3.5),
        Look = "RightWrist",
        Fov = 38
    },
    {
        Time = 5.1,
        Position = Vector3.new(-5, 2.6, 3.2),
        Look = "RightWrist",
        Fov = 36,
        Ease = "Smooth"
    },
    {
        Time = 5.1,
        Cut = true,
        Position = Vector3.new(5.5, 3, 3.5),
        Look = "LeftWrist",
        Fov = 38
    },
    {
        Time = 6.3,
        Position = Vector3.new(5, 2.6, 3.2),
        Look = "LeftWrist",
        Fov = 36,
        Ease = "Smooth"
    },
    {
        Time = 6.3,
        Cut = true,
        Position = Vector3.new(0, 1, 8.5),
        Look = "Chest",
        Fov = 50
    },
    {
        Time = 7.7,
        Position = Vector3.new(0, 1.1, 7),
        Look = "Chest",
        Fov = 48,
        Ease = "Smooth"
    },
    {
        Time = 7.7,
        Cut = true,
        Position = Vector3.new(0, 1, 4.2),
        Look = "Head",
        Fov = 46
    },
    {
        Time = 8.15,
        Position = Vector3.new(0, 1.4, 3.5),
        Look = "Head",
        Fov = 42,
        Ease = "Out"
    },
    {
        Time = 9.6,
        Position = Vector3.new(0, 1.45, 3.1),
        Look = "Head",
        Fov = 40,
        Ease = "Smooth"
    }
};
local u7 = { {
        From = 0,
        To = 2.4,
        Start = 0.02,
        Finish = 0.03
    }, {
        From = 2.4,
        To = 4.1,
        Start = 0.05,
        Finish = 0.07
    }, {
        From = 7.05,
        To = 8.1,
        Start = 0.12,
        Finish = 0.05
    } };
local u8 = { {
        Time = 4.55,
        Size = 0.4
    }, {
        Time = 5.75,
        Size = 0.45
    }, {
        Time = 7.05,
        Size = 0.6
    } };
local u9 = { {
        Time = 0,
        Sound = "HexMawDrone",
        Until = 8.1,
        Gain = 0.8
    }, {
        Time = 1.6,
        Sound = "ChainRattle",
        Volume = 0.6,
        Speed = 0.8,
        Spatial = true
    }, {
        Time = 2.45,
        Sound = "ChainRattle",
        Volume = 1,
        Speed = 0.85,
        Spatial = true
    }, {
        Time = 2.5,
        Sound = "CaveStones",
        Volume = 0.35,
        Speed = 1.1,
        Spatial = true
    }, {
        Time = 3.1,
        Sound = "ChainRattle",
        Volume = 1,
        Speed = 0.9,
        Spatial = true
    }, {
        Time = 4.35,
        Sound = "ChainRattle",
        Volume = 1.2,
        Speed = 1.1,
        Spatial = true
    }, {
        Time = 4.55,
        Sound = "ChainSnap",
        Volume = 1.3,
        Speed = 0.85,
        Spatial = true
    }, {
        Time = 4.55,
        Sound = "HexChainBreak",
        Gain = 0.7
    }, {
        Time = 5.55,
        Sound = "ChainRattle",
        Volume = 1.2,
        Speed = 1.05,
        Spatial = true
    }, {
        Time = 5.75,
        Sound = "ChainSnap",
        Volume = 1.3,
        Speed = 0.8,
        Spatial = true
    }, {
        Time = 5.75,
        Sound = "HexChainBreak",
        Gain = 0.8
    }, {
        Time = 6.6,
        Sound = "DevourerKindle",
        Gain = 0.9
    }, {
        Time = 7.05,
        Sound = "DevourerHexflame",
        Gain = 1.1
    }, {
        Time = 8.17,
        Sound = "HexMawBraam",
        Real = true
    } };

local function findBoss(p10) -- Line: 88
    local v11 = nil;
    local v12 = nil;

    for _, descendant in workspace:GetDescendants() do
        if descendant:IsA("Model") and (descendant.Name == "EmberAwaken" and descendant:FindFirstChild("Head")) then
            local Magnitude = (descendant:GetPivot().Position - p10).Magnitude;

            if not v11 or Magnitude < v12 then
                v12 = Magnitude;
                v11 = descendant;
            end;
        end;
    end;

    return v11;
end;

local function findProp(p13) -- Line: 101
    for _, descendant in workspace:GetDescendants() do
        if descendant:IsA("Model") and (descendant.Name == "ShackledEmberEater" and (descendant:GetPivot().Position - p13).Magnitude < 12) then
            return descendant;
        end;
    end;

    return nil;
end;

local function scaleSequence(p14, p15) -- Line: 110
    local v16 = {};

    for _, v in p14.Keypoints do
        table.insert(v16, NumberSequenceKeypoint.new(v.Time, v.Value * p15, v.Envelope * p15));
    end;

    return NumberSequence.new(v16);
end;

local function burst(p17, p18, p19, p20, p21, p22) -- Line: 118
    -- upvalues: ReplicatedStorage (copy), Debris (copy), scaleSequence (copy)
    local v23 = p17 == "Devourer" and ReplicatedStorage.Storage.FX.Skills:FindFirstChild("Devourer") or ReplicatedStorage.Storage.FX:FindFirstChild(p17);

    if v23 then
        v23 = v23:FindFirstChild(p18);
    end;

    if not v23 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "EmberBurst";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p19;
    Part.Parent = workspace;
    Debris:AddItem(Part, 8);
    local v24 = v23:Clone();

    if v24:IsA("BasePart") then
        v24.Anchored = true;
        v24.CanCollide = false;
        v24.CanQuery = false;
        v24.Transparency = 1;
        v24.CFrame = p19;
    elseif v24:IsA("Model") then
        for _, descendant in v24:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true;
                descendant.CanCollide = false;
            end;
        end;

        v24:PivotTo(p19);
    end;

    v24.Parent = Part;

    for _, descendant in v24:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Size = scaleSequence(descendant.Size, p20);
            descendant.TimeScale = p22 and 0.15 or 1;
            table.insert(p21, descendant);
            local u25 = descendant:GetAttribute("EmitCount") or 1;
            local v26 = descendant:GetAttribute("EmitDelay") or 0;

            if u25 > 0 then
                task.delay(v26, function() -- Line: 160
                    -- upvalues: descendant (copy), u25 (copy)
                    if descendant.Parent then
                        descendant:Emit(u25);
                    end;
                end);
            end;
        end;
    end;
end;

local function ease(p27, p28) -- Line: 170
    if p27 == "Smooth" then
        return p28 * p28 * (3 - 2 * p28);
    end;

    if p27 == "Out" then
        return 1 - (1 - p28) ^ 3;
    end;

    return p28;
end;

local function resolve(p29, p30, u31) -- Line: 179
    if typeof(p29) == "Vector3" then
        return p30 + p29;
    end;

    local function part(p32) -- Line: 183
        -- upvalues: u31 (copy)
        local v33 = u31 and u31.Parent and u31:FindFirstChild(p32);

        return v33;
    end;

    if p29 == "RightWrist" then
        local v34 = u31 and u31.Parent and u31:FindFirstChild("Right Arm");

        return v34 and v34.CFrame * Vector3.new(0, -0.85, 0) or p30 + Vector3.new(-1.5, 2, -1.5);
    end;

    if p29 == "LeftWrist" then
        local v35 = u31 and u31.Parent and u31:FindFirstChild("Left Arm");

        return v35 and v35.CFrame * Vector3.new(0, -0.85, 0) or p30 + Vector3.new(1.5, 2, -1.5);
    end;

    if p29 == "Head" then
        local v36 = u31 and u31.Parent and u31:FindFirstChild("Head");

        return v36 and v36.Position or p30 + Vector3.new(0, 1.5, 0);
    end;

    local v37 = u31 and u31.Parent and u31:FindFirstChild("Torso");

    if v37 then
        p30 = v37.Position or p30;
    end;

    return p30;
end;

local function shotAt(p38, p39, p40) -- Line: 200
    -- upvalues: u6 (copy), resolve (copy)
    local v41 = u6[1];

    for i = 2, #u6 do
        local v42 = u6[i];

        if p38 < v42.Time then
            local v43 = resolve(v41.Look, p39, p40);

            if v42.Cut then
                return p39 + v41.Position, v43, v41.Fov;
            end;

            local Ease = v42.Ease;
            local v44 = (p38 - v41.Time) / math.max(v42.Time - v41.Time, 0.001);
            local math_clamp_ret = math.clamp(v44, 0, 1);

            if Ease == "Smooth" then
                math_clamp_ret = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            elseif Ease == "Out" then
                math_clamp_ret = 1 - (1 - math_clamp_ret) ^ 3;
            end;

            return p39 + v41.Position:Lerp(v42.Position, math_clamp_ret), v43:Lerp(resolve(v42.Look, p39, p40), math_clamp_ret), v41.Fov + (v42.Fov - v41.Fov) * math_clamp_ret;
        end;

        v41 = v42;
        local _ = i;
    end;

    return p39 + v41.Position, resolve(v41.Look, p39, p40), v41.Fov;
end;

local function shakeAt(p45) -- Line: 217
    -- upvalues: u7 (copy), u8 (copy)
    local v46 = 0;

    for _, v in u7 do
        if v.From <= p45 and p45 < v.To then
            v46 = v.Start + (v.Finish - v.Start) * (p45 - v.From) / (v.To - v.From);
        end;
    end;

    for _, v in u8 do
        local v47 = p45 - v.Time;

        if v47 >= 0 and v47 < 0.6 then
            v46 = v46 + v.Size * (1 - v47 / 0.6) ^ 2;
        end;
    end;

    return v46;
end;

local function warp(p48) -- Line: 233
    if p48 < 8.12 then
        return p48;
    end;

    if p48 < 9.319999999999999 then
        return 8.12 + (p48 - 8.12) * 0.15;
    end;

    return p48 - 1.02;
end;

local function makeCard(p49) -- Line: 242
    -- upvalues: Color3_fromRGB_ret3 (copy), Font_new_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "NameCard";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.77);
    Frame.Size = UDim2.fromScale(0.7, 0.3);
    Frame.Rotation = -3;
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 3;
    Frame.Visible = false;
    Frame.Parent = p49;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Band";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(0, 0.58);
    Frame2.BackgroundColor3 = Color3.fromRGB(8, 10, 7);
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 3;
    Frame2.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.18, 0.12),
        NumberSequenceKeypoint.new(0.82, 0.12),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Parent = Frame2;

    for _, v in { 0, 1 } do
        local Frame3 = Instance.new("Frame");
        Frame3.AnchorPoint = Vector2.new(0.5, v);
        Frame3.Position = UDim2.fromScale(0.5, v);
        Frame3.Size = UDim2.new(1, 0, 0, 3);
        Frame3.BackgroundColor3 = Color3_fromRGB_ret3;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 4;
        Frame3.Parent = Frame2;
        UIGradient:Clone().Parent = Frame3;
    end;

    local function label(p50, p51, p52, p53) -- Line: 278
        -- upvalues: Font_new_ret (ref), Frame (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = p50;
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel.Position = UDim2.new(0.5, p52, 0.5, p52);
        TextLabel.Size = UDim2.fromScale(0, 0);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.Text = "The Ember-Eater";
        TextLabel.TextColor3 = p51;
        TextLabel.TextSize = 100;
        TextLabel.TextTransparency = 1;
        TextLabel.ZIndex = p53;
        TextLabel.Parent = Frame;
        local UIScale2 = Instance.new("UIScale");
        UIScale2.Parent = TextLabel;

        return TextLabel, UIScale2;
    end;

    local v54, v55 = label("Shadow", Color3.new(0, 0, 0), 5, 5);
    local v56, v57 = label("Title", Color3_fromRGB_ret2, 0, 7);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret3;
    UIStroke.Thickness = 3;
    UIStroke.Transparency = 1;
    UIStroke.Parent = v56;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Flames";
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.5);
    Frame3.BackgroundTransparency = 1;
    Frame3.Parent = v56;
    local u58 = {};
    local Random_new_ret = Random.new();

    local function lick(p59) -- Line: 311
        -- upvalues: Color3_fromRGB_ret (ref), Frame3 (copy), u58 (copy), Random_new_ret (copy)
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.AnchorPoint = Vector2.new(0.5, 1);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxassetid://15413764911";
        ImageLabel.ImageColor3 = Color3_fromRGB_ret;
        ImageLabel.ImageTransparency = 1;
        ImageLabel.ImageRectSize = Vector2.new(256, 256);
        ImageLabel.ZIndex = p59 and 8 or 6;
        ImageLabel.Parent = Frame3;
        local v60 = {
            Image = ImageLabel,
            Front = p59,
            X = 0.05 + ((p59 and #u58 - 18 or #u58) + Random_new_ret:NextNumber(0.15, 0.85)) / (p59 and 9 or 18) * 0.9,
            Width = Random_new_ret:NextNumber(0.1, 0.14) * (p59 and 0.7 or 1),
            Height = Random_new_ret:NextNumber(0.8, 1.05) * (p59 and 0.55 or 1),
            Base = p59 and 0.92 or 0.7,
            Rate = Random_new_ret:NextNumber(18, 26),
            Phase = Random_new_ret:NextNumber(0, 16),
            Sway = Random_new_ret:NextNumber(0, 6.28),
            Alpha = p59 and 0.35 or 0
        };
        table.insert(u58, v60);
    end;

    for i = 1, 18 do
        lick(false);
        local _ = i;
    end;

    for i = 1, 9 do
        lick(true);
        local _ = i;
    end;

    return {
        Card = Frame,
        Scale = UIScale,
        Band = Frame2,
        Title = v56,
        Shadow = v54,
        Stroke = UIStroke,
        Grows = { v57, v55 },
        Flames = Frame3,
        Licks = u58
    };
end;

local function stepFlames(p61, p62) -- Line: 334
    local TextBounds = p61.Title.TextBounds;
    p61.Flames.Size = UDim2.fromOffset(TextBounds.X, TextBounds.Y);

    for _, v in p61.Licks do
        local v63 = math.floor(p62 * v.Rate + v.Phase) % 16;
        v.Image.ImageRectOffset = Vector2.new(v63 % 4, (math.floor(v63 / 4))) * 256;
        local v64 = math.sin(p62 * 9 + v.Sway) * 0.12 + 1;
        v.Image.Size = UDim2.fromOffset(TextBounds.X * v.Width, TextBounds.Y * v.Height * v64);
        v.Image.Position = UDim2.fromScale(v.X, v.Base);
        v.Image.Rotation = math.sin(p62 * 3 + v.Sway) * 4;
    end;
end;

local function showCard(u65) -- Line: 347
    -- upvalues: RunService (copy), stepFlames (copy), TweenService (copy)
    u65.Card.Visible = true;
    local v66 = workspace.CurrentCamera.ViewportSize.Y / 560;

    for _, v in u65.Grows do
        v.Scale = v66;
    end;

    u65.Clock = os.clock();
    u65.Step = RunService.RenderStepped:Connect(function() -- Line: 354
        -- upvalues: u65 (copy), stepFlames (ref)
        if u65.Card.Parent then
            stepFlames(u65, os.clock() - u65.Clock);

            return;
        end;

        u65.Step:Disconnect();
    end);

    for _, v in u65.Licks do
        TweenService:Create(v.Image, TweenInfo.new(0.3), {
            ImageTransparency = v.Alpha
        }):Play();
    end;

    u65.Scale.Scale = 2.3;
    local TweenInfo_new_ret = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    TweenService:Create(u65.Scale, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    TweenService:Create(u65.Title, TweenInfo_new_ret, {
        TextTransparency = 0
    }):Play();
    TweenService:Create(u65.Shadow, TweenInfo_new_ret, {
        TextTransparency = 0.35
    }):Play();
    TweenService:Create(u65.Stroke, TweenInfo_new_ret, {
        Transparency = 0.15
    }):Play();
    TweenService:Create(u65.Band, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1.18, 0.58)
    }):Play();
end;

local function hideCard(p67) -- Line: 373
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    TweenService:Create(p67.Scale, TweenInfo_new_ret, {
        Scale = 1.12
    }):Play();
    TweenService:Create(p67.Title, TweenInfo_new_ret, {
        TextTransparency = 1
    }):Play();
    TweenService:Create(p67.Shadow, TweenInfo_new_ret, {
        TextTransparency = 1
    }):Play();
    TweenService:Create(p67.Stroke, TweenInfo_new_ret, {
        Transparency = 1
    }):Play();
    TweenService:Create(p67.Band, TweenInfo_new_ret, {
        BackgroundTransparency = 1
    }):Play();

    for _, v in p67.Licks do
        TweenService:Create(v.Image, TweenInfo_new_ret, {
            ImageTransparency = 1
        }):Play();
    end;

    for _, child in p67.Band:GetChildren() do
        if child:IsA("Frame") then
            TweenService:Create(child, TweenInfo_new_ret, {
                BackgroundTransparency = 1
            }):Play();
        end;
    end;
end;

local function fadeHeroes(p68) -- Line: 390
    -- upvalues: Players (copy)
    for _, v in Players:GetPlayers() do
        local Character = v.Character;

        for _, v2 in Character and Character:GetDescendants() or {} do
            if v2:IsA("BasePart") or v2:IsA("Decal") then
                v2.LocalTransparencyModifier = p68;
            end;
        end;
    end;
end;

local function makeBars() -- Line: 401
    -- upvalues: LocalPlayer (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "EmberCutscene";
    ScreenGui.DisplayOrder = 50;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    ScreenGui.ResetOnSpawn = false;
    local v69 = {};

    for _, v in { true, false } do
        local Frame = Instance.new("Frame");
        Frame.BackgroundColor3 = Color3.new(0, 0, 0);
        Frame.BorderSizePixel = 0;
        Frame.AnchorPoint = Vector2.new(0, v and 0 or 1);
        Frame.Position = UDim2.fromScale(0, v and 0 or 1);
        Frame.Size = UDim2.fromScale(1, 0);
        Frame.Parent = ScreenGui;
        table.insert(v69, Frame);
    end;

    local Frame = Instance.new("Frame");
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 2;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");

    return ScreenGui, v69, Frame;
end;

local function setupShackles(p70) -- Line: 430
    local v71;

    if p70 then
        v71 = p70:FindFirstChild("Shackles");
    else
        v71 = p70;
    end;

    local v72;

    if p70 then
        v72 = p70:FindFirstChild("Torso");
    else
        v72 = p70;
    end;

    if not (v71 and v72) then
        return {};
    end;

    local RightVector = v72.CFrame.RightVector;
    local v73 = {
        Right = {
            Parts = {},
            Links = {},
            Cuff = {}
        },
        Left = {
            Parts = {},
            Links = {},
            Cuff = {}
        }
    };

    for _, descendant in v71:GetDescendants() do
        if descendant:IsA("BasePart") then
            local v74 = (descendant.Position - v72.Position):Dot(RightVector) > 0 and v73.Right or v73.Left;
            table.insert(v74.Parts, descendant);

            if descendant.Name == "CuffEye" then
                v74.Eye = descendant;
            elseif descendant.Name == "Staple" then
                v74.Staple = descendant;
            elseif descendant.Name == "WallPlate" then
                v74.Plate = descendant;
            end;
        end;
    end;

    for i, v in v73 do
        local v75 = p70:FindFirstChild(i .. " Arm");

        if v75 and (v.Eye and (v.Staple and v.Plate)) then
            v.Name = i;
            local Position = v.Staple.Position;
            local Position2 = v.Eye.Position;
            local CFrame_lookAt_ret = CFrame.lookAt(Position, Position2);
            v.Rest = (Position2 - Position).Magnitude;
            local v76 = v;

            for _, v2 in v.Parts do
                if v2.Name == "Link" then
                    local v77 = CFrame_lookAt_ret:ToObjectSpace(v2.CFrame);
                    local Links = v76.Links;
                    local v78 = {
                        Part = v2
                    };
                    local v79 = -v77.Position.Z / math.max(v76.Rest, 0.01);
                    v78.Along = math.clamp(v79, 0, 1);
                    v78.Side = Vector3.new(v77.Position.X, v77.Position.Y, 0);
                    v78.Turn = v77 - v77.Position;
                    table.insert(Links, v78);
                elseif v2.Name == "Cuff" or (v2.Name == "CuffLip" or (v2.Name == "CuffEye" or v2.Name == "Rivet" and (v2.Position - v76.Eye.Position).Magnitude < (v2.Position - v76.Plate.Position).Magnitude)) then
                    local Cuff = v76.Cuff;
                    local v80 = {
                        Part = v2,
                        Offset = v75.CFrame:ToObjectSpace(v2.CFrame)
                    };
                    table.insert(Cuff, v80);
                end;
            end;
        else
            v73[i] = nil;
        end;
    end;

    return v73;
end;

local function stepShackles(p81, p82) -- Line: 473
    for i, v in p81 do
        local v83 = p82:FindFirstChild(i .. " Arm");

        if v83 then
            local v84 = v;

            for _, v2 in v.Cuff do
                v2.Part.CFrame = v83.CFrame * v2.Offset;
            end;

            if not v84.Broken then
                local Position = v84.Staple.Position;
                local Position2 = v84.Eye.Position;
                local Magnitude = (Position2 - Position).Magnitude;
                local CFrame_lookAt_ret = CFrame.lookAt(Position, Position2);
                local v85 = v84.Rest / math.max(Magnitude, 0.01);
                local v86 = math.clamp(v85, 0, 1) ^ 2;
                local math_max_ret = math.max(v84.Rest - Magnitude, 0);

                for _, v2 in v84.Links do
                    local v87 = Position:Lerp(Position2, v2.Along) + CFrame_lookAt_ret:VectorToWorldSpace(v2.Side * v86);
                    local v88 = math_max_ret * 0.6 * math.sin(3.141592653589793 * v2.Along);
                    local v89 = v87 - Vector3.new(0, v88, 0);
                    v2.Part.CFrame = CFrame.new(v89) * CFrame_lookAt_ret.Rotation * v2.Turn;
                end;
            end;
        end;
    end;
end;

local function snapChain(p90, p91, p92) -- Line: 497
    -- upvalues: burst (copy), u3 (copy), TweenService (copy), Debris (copy)
    if not p90 or p90.Broken then
        return;
    end;

    p90.Broken = true;
    burst("Hex", "ChainSnap", CFrame.new(p90.Eye.Position), 0.8, p91, p92);
    local Random_new_ret = Random.new();

    for _, v in p90.Links do
        local Part = v.Part;
        local u93 = Part:Clone();
        u93.Anchored = false;
        u93.CanCollide = true;
        u93.CanQuery = false;
        u93.CanTouch = false;
        u93.Massless = false;
        u93.Parent = workspace;
        local v94 = Part.Position - p90.Staple.Position;
        local Vector3_new_ret = Vector3.new(v94.X, 0, v94.Z);
        local v95 = ((Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 1)) + Vector3.new(0, 0, 0.6)) * Random_new_ret:NextNumber(u3[1], u3[2]);
        local v96 = Random_new_ret:NextNumber(4, 10);
        u93.AssemblyLinearVelocity = v95 + Vector3.new(0, v96, 0);
        local v97 = Random_new_ret:NextNumber(-1, 1);
        local v98 = Random_new_ret:NextNumber(-1, 1);
        u93.AssemblyAngularVelocity = Vector3.new(v97, v98, Random_new_ret:NextNumber(-1, 1)) * 20;
        Part.LocalTransparencyModifier = 1;
        task.delay(2.2, function() -- Line: 518
            -- upvalues: u93 (copy), TweenService (ref), Debris (ref)
            if u93.Parent then
                TweenService:Create(u93, TweenInfo.new(0.8), {
                    Transparency = 1
                }):Play();
                Debris:AddItem(u93, 0.9);
            end;
        end);
    end;
end;

local function ignite(p99, p100, p101, p102) -- Line: 527
    -- upvalues: ReplicatedStorage (copy), u4 (copy), TweenService (copy), burst (copy)
    if not p99 then
        return;
    end;

    local Devourer = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("Devourer");

    if Devourer then
        Devourer = Devourer:FindFirstChild("Aura");
    end;

    for _, v in { "Left Arm", "Right Arm" } do
        local v103 = p99:FindFirstChild(v);

        if v103 then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "HexAura";
            Attachment.Position = Vector3.new(0, -0.6, 0);
            Attachment.Parent = v103;

            for _, v2 in Devourer and (Devourer:GetChildren() or {}) or {} do
                if v2:IsA("ParticleEmitter") then
                    local v104 = v2:Clone();
                    v104.Enabled = true;
                    v104.Parent = Attachment;
                    table.insert(p100, v104);
                end;
            end;

            local PointLight = Instance.new("PointLight");
            PointLight.Color = u4.Colour;
            PointLight.Range = u4.Range;
            PointLight.Brightness = 0;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment;
            TweenService:Create(PointLight, TweenInfo.new(0.25), {
                Brightness = u4.Brightness
            }):Play();
            table.insert(p102, Attachment);
            burst("Devourer", "BurstSmall", CFrame.lookAt(v103.CFrame * Vector3.new(0, -0.85, 0), v103.CFrame * Vector3.new(0, -0.85, 0) + Vector3.new(0, 1, 0)), 0.4, p100, p101);
        end;
    end;

    local Torso = p99:FindFirstChild("Torso");

    if Torso then
        burst("Devourer", "Up", CFrame.new(Torso.Position - Vector3.new(0, 1.6, 0)), 0.55, p100, p101);
    end;
end;

function u1.Play(u105) -- Line: 563
    -- upvalues: u1 (copy), LocalPlayer (copy), makeBars (copy), TweenService (copy), u5 (copy), GameSpeed (copy), makeCard (copy), findProp (copy), setupShackles (copy), Debris (copy), fadeHeroes (copy), RunService (copy), findBoss (copy), stepShackles (copy), showCard (copy), hideCard (copy), u2 (copy), snapChain (copy), ignite (copy), u9 (copy), Sounds (copy), shotAt (copy), shakeAt (copy)
    if u1.Running or (typeof(u105) ~= "table" or typeof(u105.Centre) ~= "Vector3") then
        return;
    end;

    u1.Running = true;
    local Centre = u105.Centre;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local FieldOfView = workspace_CurrentCamera.FieldOfView;
    local u106 = {};

    for _, child in LocalPlayer:WaitForChild("PlayerGui"):GetChildren() do
        if child:IsA("ScreenGui") and child.Enabled then
            child.Enabled = false;
            table.insert(u106, child);
        end;
    end;

    local function unhide() -- Line: 576
        -- upvalues: u106 (copy)
        for _, v in u106 do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        table.clear(u106);
    end;

    local u107, u108, u109 = makeBars();

    for _, v in u108 do
        TweenService:Create(v, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1, 0.11)
        }):Play();
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Centre + Vector3.new(0, 1, 0);
    Attachment.Parent = workspace.Terrain;
    local Part = Instance.new("Part");
    Part.Name = "EmberFill";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Position = Centre + u5.Offset;
    Part.Parent = workspace;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u5.Colour;
    PointLight.Brightness = u5.Brightness;
    PointLight.Range = u5.Range;
    PointLight.Shadows = false;
    PointLight.Parent = Part;
    local u110 = GameSpeed.Get();
    local u111;

    if typeof(u105.Start) == "number" then
        local v112 = workspace:GetServerTimeNow() - u105.Start;
        u111 = math.clamp(v112, 0, 1) or 0;
    else
        u111 = 0;
    end;

    local os_clock_ret = os.clock();
    local u113 = {};
    local u114 = {};
    local u115 = false;
    local Effects = game:GetService("SoundService"):FindFirstChild("Effects");
    local u116 = makeCard(u107);
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "EmberCutsceneGrade";
    ColorCorrectionEffect.Parent = game:GetService("Lighting");
    local u117 = false;
    local u118 = false;
    local u119 = false;
    local u120 = false;
    local u121 = false;
    local u122 = {};
    local u123 = {};
    local u124 = {};
    local u125;

    if typeof(u105.Model) == "Instance" then
        u125 = u105.Model or nil;
    else
        u125 = nil;
    end;

    local u126 = typeof(u105.Prop) == "Instance" and u105.Prop or findProp(Centre);
    local u127 = setupShackles(u126);
    local u128 = false;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    local u129 = nil;

    local function finish() -- Line: 624
        -- upvalues: u129 (ref), u105 (copy), workspace_CurrentCamera (copy), FieldOfView (copy), LocalPlayer (ref), Debris (ref), Attachment (copy), Part (copy), ColorCorrectionEffect (copy), fadeHeroes (ref), u106 (copy), TweenService (ref), u109 (copy), u107 (copy), u108 (copy), u1 (ref)
        if u129 then
            u129:Disconnect();
            u129 = nil;
        end;

        local u130 = u105.Lair == true;
        pcall(function() -- Line: 630
            -- upvalues: workspace_CurrentCamera (ref), FieldOfView (ref), u130 (copy), LocalPlayer (ref)
            workspace_CurrentCamera.FieldOfView = FieldOfView;

            if u130 then
                return;
            end;

            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChildOfClass("Humanoid");
            end;

            if Character then
                workspace_CurrentCamera.CameraSubject = Character;
            end;
        end);
        Debris:AddItem(Attachment, 6);
        Part:Destroy();
        ColorCorrectionEffect:Destroy();
        fadeHeroes(0);

        for _, v in u106 do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        table.clear(u106);
        local u131 = TweenService:Create(u109, TweenInfo.new(0.8), {
            BackgroundTransparency = 1
        });
        u131.Completed:Connect(function() -- Line: 648
            -- upvalues: u107 (ref)
            u107:Destroy();
        end);

        for _, v in u108 do
            v.Size = UDim2.fromScale(1, 0);
        end;

        if u130 then
            u109.BackgroundTransparency = 0;
            u107.DisplayOrder = -10;
        end;

        task.delay(u130 and 1.5 or 0.6, function() -- Line: 658
            -- upvalues: u131 (copy)
            u131:Play();
        end);
        u1.Running = false;
    end;

    task.delay(GameSpeed.Time(10.62) + 3, function() -- Line: 663
        -- upvalues: u129 (ref), finish (copy), ColorCorrectionEffect (copy), Part (copy), u106 (copy), u107 (copy)
        if u129 then
            finish();
        end;

        if ColorCorrectionEffect.Parent then
            ColorCorrectionEffect:Destroy();
        end;

        if Part.Parent then
            Part:Destroy();
        end;

        for _, v in u106 do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        table.clear(u106);

        if u107.Parent then
            u107:Destroy();
        end;
    end);
    u129 = RunService.RenderStepped:Connect(function() -- Line: 678
        -- upvalues: u111 (copy), os_clock_ret (copy), u110 (copy), u125 (ref), findBoss (ref), Centre (copy), u128 (ref), u126 (copy), stepShackles (ref), u127 (copy), u117 (ref), TweenService (ref), ColorCorrectionEffect (copy), u122 (copy), u118 (ref), showCard (ref), u116 (copy), u120 (ref), u119 (ref), hideCard (ref), u2 (ref), u124 (copy), snapChain (ref), u121 (ref), ignite (ref), u123 (copy), u9 (ref), Sounds (ref), u113 (copy), Attachment (copy), Effects (copy), u107 (copy), Debris (ref), u114 (copy), u115 (ref), GameSpeed (ref), u109 (copy), finish (copy), fadeHeroes (ref), shotAt (ref), shakeAt (ref), workspace_CurrentCamera (copy)
        local v132 = (u111 + os.clock() - os_clock_ret) * u110;
        local v133;

        if v132 < 8.12 then
            v133 = v132;
        elseif v132 < 9.319999999999999 then
            v133 = 8.12 + (v132 - 8.12) * 0.15;
        else
            v133 = v132 - 1.02;
        end;

        if not (u125 and u125.Parent) then
            u125 = findBoss(Centre);
        end;

        local v134 = u125 and u125.Parent and (u125:GetPivot().Position - Centre).Magnitude < 10;

        if v134 and (not u128 and u126) then
            u128 = true;
            local Shackles = u126:FindFirstChild("Shackles");

            for _, descendant in u126:GetDescendants() do
                if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and not (Shackles and descendant:IsDescendantOf(Shackles)) then
                    descendant.LocalTransparencyModifier = 1;
                end;
            end;
        end;

        if v134 then
            stepShackles(u127, u125);
        end;

        if not u117 and v132 >= 8.12 then
            u117 = true;
            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Saturation = -0.45,
                Contrast = 0.3,
                TintColor = Color3.fromRGB(215, 255, 200)
            }):Play();

            for _, v in u122 do
                if v.Parent then
                    v.TimeScale = 0.15;
                end;
            end;
        end;

        if not u118 and v132 >= 8.17 then
            u118 = true;
            showCard(u116);
        end;

        if not u120 and v132 >= 9.319999999999999 then
            u120 = true;
            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.new(1, 1, 1)
            }):Play();

            for _, v in u122 do
                if v.Parent then
                    v.TimeScale = 1;
                end;
            end;
        end;

        if not u119 and v132 >= 9.769999999999998 then
            u119 = true;
            hideCard(u116);
        end;

        local v135 = u117 and not u120;

        for i, v in u2 do
            if not u124[i] and v.Time <= v133 then
                u124[i] = true;
                snapChain(u127[v.Side], u122, v135);
            end;
        end;

        if not u121 and v133 >= 7.05 then
            u121 = true;
            ignite(u125, u122, v135, u123);
        end;

        for i, v in u9 do
            local v136 = Sounds:FindFirstChild(v.Sound);
            local v137 = v136 and (v136:GetAttribute("Lead") or 0) or 0;

            if not u113[i] and (v.Real and v132 and v132 or v133) >= v.Time - v137 then
                u113[i] = true;

                if v136 then
                    local v138 = v136:Clone();
                    v138.Volume = v.Volume or v136.Volume * (v.Gain or 1);
                    v138.PlaybackSpeed = v.Speed or 1;

                    if v.Spatial then
                        v138.Parent = Attachment;
                    else
                        v138.SoundGroup = Effects;
                        v138.Parent = u107;
                    end;

                    v138:Play();
                    Debris:AddItem(v138, 14);
                    table.insert(u114, {
                        Sound = v138,
                        Until = v.Until
                    });
                end;
            end;
        end;

        for _, v in u114 do
            if v.Until and (v.Until <= v133 and v.Sound.Parent) then
                v.Until = nil;
                TweenService:Create(v.Sound, TweenInfo.new(0.6), {
                    Volume = 0
                }):Play();
            end;
        end;

        if not u115 and v133 >= 9.2 then
            u115 = true;
            TweenService:Create(u109, TweenInfo.new(GameSpeed.Time(0.40000000000000036)), {
                BackgroundTransparency = 0
            }):Play();

            for _, v in u114 do
                if v.Sound.Parent and v.Sound.IsPlaying then
                    TweenService:Create(v.Sound, TweenInfo.new(GameSpeed.Time(0.40000000000000036) + 0.6), {
                        Volume = 0
                    }):Play();
                end;
            end;
        end;

        if v132 >= 10.62 then
            finish();

            return;
        end;

        fadeHeroes(1);
        local v139, v140, v141 = shotAt(v133, Centre, v134 and u125 or nil);
        local v142 = shakeAt(v133);
        local v143 = v132 - 8.12 - 0.05;

        if v143 >= 0 and v143 < 0.35 then
            v142 = v142 + 0.3 * (1 - v143 / 0.35) ^ 2;
        end;

        local v144 = math.noise(v132 * 9, 0.3) * v142;
        local v145 = math.noise(v132 * 9, 4.1) * v142;
        local v146 = math.noise(v132 * 9, 8.7) * v142 * 0.5;
        local Vector3_new_ret = Vector3.new(v144, v145, v146);
        workspace_CurrentCamera.CFrame = CFrame.lookAt(v139 + Vector3_new_ret, v140 + Vector3_new_ret * 0.6);
        workspace_CurrentCamera.FieldOfView = v141;
    end);
end;

return u1;
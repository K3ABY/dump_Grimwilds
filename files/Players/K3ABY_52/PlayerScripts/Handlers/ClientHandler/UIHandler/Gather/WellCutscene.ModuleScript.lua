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
local u2 = {
    {
        Time = 0,
        Position = Vector3.new(0, 11, 38),
        Look = Vector3.new(0, 5, 0),
        Fov = 60
    },
    {
        Time = 2.4,
        Position = Vector3.new(0, 8, 27),
        Look = Vector3.new(0, 5, 0),
        Fov = 54,
        Ease = "Smooth"
    },
    {
        Time = 2.4,
        Cut = true,
        Position = Vector3.new(0, 8, 26.5),
        Look = Vector3.new(-8.5, 5.5, 8.5),
        Fov = 43
    },
    {
        Time = 6.2,
        Position = Vector3.new(-2, 7.4, 23),
        Look = Vector3.new(-8.5, 6.5, 8.5),
        Fov = 37,
        Ease = "Smooth"
    },
    {
        Time = 6.2,
        Cut = true,
        Position = Vector3.new(0, 8, 26.5),
        Look = Vector3.new(8.5, 5.5, 8.5),
        Fov = 43
    },
    {
        Time = 10,
        Position = Vector3.new(2, 7.4, 23),
        Look = Vector3.new(8.5, 6.5, 8.5),
        Fov = 37,
        Ease = "Smooth"
    },
    {
        Time = 10,
        Cut = true,
        Position = Vector3.new(0, 3.6, 28.5),
        Look = Vector3.new(0, 8, 0),
        Fov = 64
    },
    {
        Time = 11,
        Position = Vector3.new(0, 3.5, 27),
        Look = Vector3.new(0, 9, 0),
        Fov = 61,
        Ease = "Smooth"
    },
    {
        Time = 11.6,
        Position = Vector3.new(0, 3, 34),
        Look = Vector3.new(0, 16, 0),
        Fov = 72,
        Ease = "Out"
    },
    {
        Time = 13.8,
        Position = Vector3.new(0, 10, 26),
        Look = Vector3.new(0, 16, 0),
        Fov = 60,
        Ease = "Smooth"
    },
    {
        Time = 14.4,
        Position = Vector3.new(0, 10.3, 25),
        Look = Vector3.new(0, 16, 0),
        Fov = 59
    }
};
local u3 = { {
        From = 0,
        To = 2.4,
        Start = 0.04,
        Finish = 0.12
    }, {
        From = 2.4,
        To = 10,
        Start = 0.05,
        Finish = 0.06
    }, {
        From = 10,
        To = 11,
        Start = 0.08,
        Finish = 0.22
    }, {
        From = 11,
        To = 11.6,
        Start = 0.25,
        Finish = 0.25
    }, {
        From = 11.6,
        To = 12.1,
        Start = 0.1,
        Finish = 0.1
    }, {
        From = 12.1,
        To = 13.8,
        Start = 0.45,
        Finish = 0.15
    } };
local u4 = { {
        Time = 5.6,
        Size = 0.35
    }, {
        Time = 9.6,
        Size = 0.35
    }, {
        Time = 11.6,
        Size = 0.9
    }, {
        Time = 12.15,
        Size = 0.6
    } };
local u5 = {
    {
        Time = 0,
        Sound = "HexMawDrone",
        Until = 11.7
    },
    {
        Time = 0.5,
        Sound = "HexMawStir1"
    },
    {
        Time = 2.4,
        Sound = "HexMawChain1"
    },
    {
        Time = 3.5,
        Sound = "HexMawCreep1"
    },
    {
        Time = 5.6,
        Sound = "HexMawSlam1"
    },
    {
        Time = 5.6,
        Sound = "CaveStones",
        Volume = 0.6,
        Speed = 0.9,
        Spatial = true
    },
    {
        Time = 6,
        Sound = "HexMawStir2"
    },
    {
        Time = 6.4,
        Sound = "HexMawChain2"
    },
    {
        Time = 7.5,
        Sound = "HexMawCreep2"
    },
    {
        Time = 8.65,
        Sound = "HexMawRiser"
    },
    {
        Time = 9.6,
        Sound = "HexMawSlam2"
    },
    {
        Time = 9.6,
        Sound = "CaveStones",
        Volume = 0.6,
        Speed = 0.85,
        Spatial = true
    },
    {
        Time = 10,
        Sound = "HexMawChain3",
        Gain = 1.1
    },
    {
        Time = 11,
        Sound = "HexMawPull"
    },
    {
        Time = 11.55,
        Sound = "ChainSnap",
        Volume = 1,
        Speed = 0.8,
        Spatial = true
    },
    {
        Time = 11.6,
        Sound = "HexMawBoom",
        Slow = true
    },
    {
        Time = 11.6,
        Sound = "CaveStones",
        Volume = 1,
        Speed = 0.7,
        Spatial = true
    },
    {
        Time = 12.1,
        Sound = "HexMawRoar",
        Slow = true
    },
    {
        Time = 12.12,
        Sound = "HexMawRoarLow",
        Speed = 0.9,
        Slow = true
    },
    {
        Time = 12.2,
        Sound = "HexMawSwell",
        Real = true
    },
    {
        Time = 12.3,
        Sound = "HexMawBraam",
        Real = true
    },
    {
        Time = 12.3,
        Sound = "HexMawIgnite",
        Real = true,
        Gain = 0.9
    }
};
local u6 = { {
        Time = 11.55,
        Holder = "ChainSnap",
        At = "Chains",
        Scale = 1.3
    }, {
        Time = 11.6,
        Holder = "RoarGround",
        At = "Floor",
        Scale = 1.5
    }, {
        Time = 11.6,
        Holder = "Slam",
        At = "Floor",
        Scale = 1.6
    }, {
        Time = 12.1,
        Holder = "Roar",
        At = "Maw",
        Scale = 1.6
    }, {
        Time = 12.15,
        Holder = "RoarGround",
        At = "Floor",
        Scale = 1.9
    } };

local function findBoss(p7) -- Line: 101
    local v8 = nil;
    local v9 = nil;

    for _, descendant in workspace:GetDescendants() do
        if descendant:IsA("Model") and (descendant.Name == "HexMaw" and descendant:FindFirstChild("Head")) then
            local Magnitude = (descendant:GetPivot().Position - p7).Magnitude;

            if not v8 or Magnitude < v9 then
                v9 = Magnitude;
                v8 = descendant;
            end;
        end;
    end;

    return v8;
end;

local function burst(p10, p11, p12, p13, p14) -- Line: 114
    -- upvalues: ReplicatedStorage (copy), Debris (copy)
    local Hex = ReplicatedStorage.Storage.FX:FindFirstChild("Hex");

    if Hex then
        Hex = Hex:FindFirstChild(p10);
    end;

    if not Hex then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "WellBurst";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p11;
    Part.Parent = workspace;
    Debris:AddItem(Part, 12);
    local v15 = Hex:Clone();
    v15.Parent = Part;

    for _, descendant in v15:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local u16 = descendant;
            local v17 = {};

            for _, v in descendant.Size.Keypoints do
                table.insert(v17, NumberSequenceKeypoint.new(v.Time, v.Value * p12, v.Envelope * p12));
            end;

            u16.Size = NumberSequence.new(v17);
            u16.TimeScale = p14 and 0.12 or 1;
            table.insert(p13, u16);
            local u18 = u16:GetAttribute("EmitCount") or 1;
            local v19 = u16:GetAttribute("EmitDelay") or 0;

            if u18 > 0 then
                task.delay(v19, function() -- Line: 145
                    -- upvalues: u16 (copy), u18 (copy)
                    if u16.Parent then
                        u16:Emit(u18);
                    end;
                end);
            end;
        end;
    end;
end;

local u20 = { {
        Time = 0,
        Scale = 1
    }, {
        Time = 2,
        Scale = 0.35
    }, {
        Time = 10,
        Scale = 0.4
    }, {
        Time = 11,
        Scale = 0.6
    }, {
        Time = 11.6,
        Scale = 2.6
    }, {
        Time = 12.2,
        Scale = 1.6
    }, {
        Time = 13.8,
        Scale = 1.3
    }, {
        Time = 14.4,
        Scale = 1.3
    } };

local function ease(p21, p22) -- Line: 166
    if p21 == "Smooth" then
        return p22 * p22 * (3 - 2 * p22);
    end;

    if p21 == "Out" then
        return 1 - (1 - p22) ^ 3;
    end;

    return p22;
end;

local function shotAt(p23) -- Line: 175
    -- upvalues: u2 (copy)
    local v24 = u2[1];

    for i = 2, #u2 do
        local v25 = u2[i];

        if p23 < v25.Time then
            if v25.Cut then
                return v24.Position, v24.Look, v24.Fov;
            end;

            local Ease = v25.Ease;
            local v26 = (p23 - v24.Time) / math.max(v25.Time - v24.Time, 0.001);
            local math_clamp_ret = math.clamp(v26, 0, 1);

            if Ease == "Smooth" then
                math_clamp_ret = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            elseif Ease == "Out" then
                math_clamp_ret = 1 - (1 - math_clamp_ret) ^ 3;
            end;

            return v24.Position:Lerp(v25.Position, math_clamp_ret), v24.Look:Lerp(v25.Look, math_clamp_ret), v24.Fov + (v25.Fov - v24.Fov) * math_clamp_ret;
        end;

        v24 = v25;
        local _ = i;
    end;

    return v24.Position, v24.Look, v24.Fov;
end;

local function shakeAt(p27) -- Line: 191
    -- upvalues: u3 (copy), u4 (copy)
    local v28 = 0;

    for _, v in u3 do
        if v.From <= p27 and p27 < v.To then
            v28 = v.Start + (v.Finish - v.Start) * (p27 - v.From) / (v.To - v.From);
        end;
    end;

    for _, v in u4 do
        local v29 = p27 - v.Time;

        if v29 >= 0 and v29 < 0.6 then
            v28 = v28 + v.Size * (1 - v29 / 0.6) ^ 2;
        end;
    end;

    return v28;
end;

local function glowAt(p30) -- Line: 207
    -- upvalues: u20 (copy)
    local v31 = u20[1];

    for i = 2, #u20 do
        local v32 = u20[i];

        if p30 < v32.Time then
            local v33 = (p30 - v31.Time) / math.max(v32.Time - v31.Time, 0.001);

            return v31.Scale + (v32.Scale - v31.Scale) * v33;
        end;

        v31 = v32;
        local _ = i;
    end;

    return v31.Scale;
end;

local function wellLights() -- Line: 220
    local v34 = {};
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("CovensCave");
    end;

    local v35 = Map and (Map:FindFirstChild("Parts") and Map.Parts:FindFirstChild("Polish")) and Map.Parts.Polish:FindFirstChild("Well");

    for _, v in v35 and (v35:GetDescendants() or {}) or {} do
        if v:IsA("Light") and (v.Name == "WellLight" or v.Name == "ShaftLight") then
            table.insert(v34, {
                Light = v,
                Brightness = v.Brightness
            });
        end;
    end;

    return v34, v35;
end;

local function warp(p36) -- Line: 233
    if p36 < 12.25 then
        return p36;
    end;

    if p36 < 13.65 then
        return 12.25 + (p36 - 12.25) * 0.12;
    end;

    return p36 - 1.232;
end;

local function makeCard(p37) -- Line: 242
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
    Frame.Parent = p37;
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

    local function label(p38, p39, p40, p41) -- Line: 278
        -- upvalues: Font_new_ret (ref), Frame (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = p38;
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel.Position = UDim2.new(0.5, p40, 0.5, p40);
        TextLabel.Size = UDim2.fromScale(0, 0);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.Text = "The HexMaw";
        TextLabel.TextColor3 = p39;
        TextLabel.TextSize = 100;
        TextLabel.TextTransparency = 1;
        TextLabel.ZIndex = p41;
        TextLabel.Parent = Frame;
        local UIScale2 = Instance.new("UIScale");
        UIScale2.Parent = TextLabel;

        return TextLabel, UIScale2;
    end;

    local v42, v43 = label("Shadow", Color3.new(0, 0, 0), 5, 5);
    local v44, v45 = label("Title", Color3_fromRGB_ret2, 0, 7);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret3;
    UIStroke.Thickness = 3;
    UIStroke.Transparency = 1;
    UIStroke.Parent = v44;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Flames";
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.5);
    Frame3.BackgroundTransparency = 1;
    Frame3.Parent = v44;
    local u46 = {};
    local Random_new_ret = Random.new();

    local function lick(p47) -- Line: 311
        -- upvalues: Color3_fromRGB_ret (ref), Frame3 (copy), u46 (copy), Random_new_ret (copy)
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.AnchorPoint = Vector2.new(0.5, 1);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxassetid://15413764911";
        ImageLabel.ImageColor3 = Color3_fromRGB_ret;
        ImageLabel.ImageTransparency = 1;
        ImageLabel.ImageRectSize = Vector2.new(256, 256);
        ImageLabel.ZIndex = p47 and 8 or 6;
        ImageLabel.Parent = Frame3;
        local v48 = {
            Image = ImageLabel,
            Front = p47,
            X = 0.05 + ((p47 and #u46 - 18 or #u46) + Random_new_ret:NextNumber(0.15, 0.85)) / (p47 and 9 or 18) * 0.9,
            Width = Random_new_ret:NextNumber(0.1, 0.14) * (p47 and 0.7 or 1),
            Height = Random_new_ret:NextNumber(0.8, 1.05) * (p47 and 0.55 or 1),
            Base = p47 and 0.92 or 0.7,
            Rate = Random_new_ret:NextNumber(18, 26),
            Phase = Random_new_ret:NextNumber(0, 16),
            Sway = Random_new_ret:NextNumber(0, 6.28),
            Alpha = p47 and 0.35 or 0
        };
        table.insert(u46, v48);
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
        Title = v44,
        Shadow = v42,
        Stroke = UIStroke,
        Grows = { v45, v43 },
        Flames = Frame3,
        Licks = u46
    };
end;

local function stepFlames(p49, p50) -- Line: 334
    local TextBounds = p49.Title.TextBounds;
    p49.Flames.Size = UDim2.fromOffset(TextBounds.X, TextBounds.Y);

    for _, v in p49.Licks do
        local v51 = math.floor(p50 * v.Rate + v.Phase) % 16;
        v.Image.ImageRectOffset = Vector2.new(v51 % 4, (math.floor(v51 / 4))) * 256;
        local v52 = math.sin(p50 * 9 + v.Sway) * 0.12 + 1;
        v.Image.Size = UDim2.fromOffset(TextBounds.X * v.Width, TextBounds.Y * v.Height * v52);
        v.Image.Position = UDim2.fromScale(v.X, v.Base);
        v.Image.Rotation = math.sin(p50 * 3 + v.Sway) * 4;
    end;
end;

local function showCard(u53) -- Line: 347
    -- upvalues: RunService (copy), stepFlames (copy), TweenService (copy)
    u53.Card.Visible = true;
    local v54 = workspace.CurrentCamera.ViewportSize.Y / 560;

    for _, v in u53.Grows do
        v.Scale = v54;
    end;

    u53.Clock = os.clock();
    u53.Step = RunService.RenderStepped:Connect(function() -- Line: 354
        -- upvalues: u53 (copy), stepFlames (ref)
        if u53.Card.Parent then
            stepFlames(u53, os.clock() - u53.Clock);

            return;
        end;

        u53.Step:Disconnect();
    end);

    for _, v in u53.Licks do
        TweenService:Create(v.Image, TweenInfo.new(0.3), {
            ImageTransparency = v.Alpha
        }):Play();
    end;

    u53.Scale.Scale = 2.3;
    local TweenInfo_new_ret = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    TweenService:Create(u53.Scale, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    TweenService:Create(u53.Title, TweenInfo_new_ret, {
        TextTransparency = 0
    }):Play();
    TweenService:Create(u53.Shadow, TweenInfo_new_ret, {
        TextTransparency = 0.35
    }):Play();
    TweenService:Create(u53.Stroke, TweenInfo_new_ret, {
        Transparency = 0.15
    }):Play();
    TweenService:Create(u53.Band, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1.18, 0.58)
    }):Play();
end;

local function hideCard(p55) -- Line: 373
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    TweenService:Create(p55.Scale, TweenInfo_new_ret, {
        Scale = 1.12
    }):Play();
    TweenService:Create(p55.Title, TweenInfo_new_ret, {
        TextTransparency = 1
    }):Play();
    TweenService:Create(p55.Shadow, TweenInfo_new_ret, {
        TextTransparency = 1
    }):Play();
    TweenService:Create(p55.Stroke, TweenInfo_new_ret, {
        Transparency = 1
    }):Play();
    TweenService:Create(p55.Band, TweenInfo_new_ret, {
        BackgroundTransparency = 1
    }):Play();

    for _, v in p55.Licks do
        TweenService:Create(v.Image, TweenInfo_new_ret, {
            ImageTransparency = 1
        }):Play();
    end;

    for _, child in p55.Band:GetChildren() do
        if child:IsA("Frame") then
            TweenService:Create(child, TweenInfo_new_ret, {
                BackgroundTransparency = 1
            }):Play();
        end;
    end;
end;

local function fadeHeroes(p56) -- Line: 390
    -- upvalues: Players (copy)
    for _, v in Players:GetPlayers() do
        local Character = v.Character;

        for _, v2 in Character and Character:GetDescendants() or {} do
            if v2:IsA("BasePart") or v2:IsA("Decal") then
                v2.LocalTransparencyModifier = p56;
            end;
        end;
    end;
end;

local function makeBars() -- Line: 401
    -- upvalues: LocalPlayer (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "WellCutscene";
    ScreenGui.DisplayOrder = 50;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    ScreenGui.ResetOnSpawn = false;
    local v57 = {};

    for _, v in { true, false } do
        local Frame = Instance.new("Frame");
        Frame.BackgroundColor3 = Color3.new(0, 0, 0);
        Frame.BorderSizePixel = 0;
        Frame.AnchorPoint = Vector2.new(0, v and 0 or 1);
        Frame.Position = UDim2.fromScale(0, v and 0 or 1);
        Frame.Size = UDim2.fromScale(1, 0);
        Frame.Parent = ScreenGui;
        table.insert(v57, Frame);
    end;

    local Frame = Instance.new("Frame");
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 2;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");

    return ScreenGui, v57, Frame;
end;

local function startMusic(p58, p59) -- Line: 430
    -- upvalues: LocalPlayer (copy), u1 (copy), ReplicatedStorage (copy), RunService (copy)
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);

    if not (success and (result and result.StartAt)) then
        return;
    end;

    result:Preload("HexMawStandard");
    local u60 = 12.3 / p58 - p59 - 8.35;
    task.delay(math.max(u60, 0), function() -- Line: 435
        -- upvalues: u1 (ref), u60 (copy), ReplicatedStorage (ref), result (copy), RunService (ref)
        if not u1.Running then
            return;
        end;

        local math_max_ret = math.max(-u60, 0);
        local os_clock_ret = os.clock();
        local HexMawStandard = require(ReplicatedStorage.Data.Ambience).Music.HexMawStandard;
        local v61;

        if HexMawStandard then
            v61 = HexMawStandard.IntroVolume;
        else
            v61 = HexMawStandard;
        end;

        local u62 = result:StartAt("HexMawStandard", math_max_ret, v61);

        if not u62 then
            return;
        end;

        if HexMawStandard and HexMawStandard.IntroVolume then
            task.spawn(function() -- Line: 443
                -- upvalues: HexMawStandard (copy), u62 (copy), result (ref)
                local v63 = HexMawStandard.Sound.LoopRegion and HexMawStandard.Sound.LoopRegion.Min or 8.35;
                local v64 = os.clock() + 60;

                while u62.IsPlaying and (u62.TimePosition < v63 and os.clock() < v64) do
                    task.wait(0.1);
                end;

                if result.ActiveMusic.HexMawStandard and u62.Volume > (HexMawStandard.Sound.Volume or 0.5) then
                    result:FadeMusic("HexMawStandard", HexMawStandard.Sound.Volume or 0.5);
                end;
            end);
        end;

        local v65 = os.clock() + 2;

        while u62.TimePosition <= math_max_ret + 0.001 and os.clock() < v65 do
            RunService.Heartbeat:Wait();
        end;

        task.wait(0.5);
        local v66 = math_max_ret + (os.clock() - os_clock_ret);

        if u62.IsPlaying and (v66 < 7.35 and math.abs(u62.TimePosition - v66) > 0.06) then
            u62.TimePosition = v66;
        end;
    end);
end;

function u1.Play(u67) -- Line: 466
    -- upvalues: u1 (copy), wellLights (copy), LocalPlayer (copy), makeBars (copy), TweenService (copy), GameSpeed (copy), startMusic (copy), makeCard (copy), Debris (copy), fadeHeroes (copy), RunService (copy), showCard (copy), hideCard (copy), u5 (copy), Sounds (copy), u6 (copy), findBoss (copy), burst (copy), shotAt (copy), shakeAt (copy), glowAt (copy)
    if u1.Running or (typeof(u67) ~= "table" or typeof(u67.Centre) ~= "Vector3") then
        return;
    end;

    u1.Running = true;
    local Centre = u67.Centre;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local FieldOfView = workspace_CurrentCamera.FieldOfView;
    local u68 = wellLights();
    local u69 = {};

    for _, child in LocalPlayer:WaitForChild("PlayerGui"):GetChildren() do
        if child:IsA("ScreenGui") and child.Enabled then
            child.Enabled = false;
            table.insert(u69, child);
        end;
    end;

    local function unhide() -- Line: 480
        -- upvalues: u69 (copy)
        for _, v in u69 do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        table.clear(u69);
    end;

    local u70, u71, u72 = makeBars();

    for _, v in u71 do
        TweenService:Create(v, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1, 0.11)
        }):Play();
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Centre + Vector3.new(0, 4, 0);
    Attachment.Parent = workspace.Terrain;
    local u73 = GameSpeed.Get();
    local u74;

    if typeof(u67.Start) == "number" then
        local v75 = workspace:GetServerTimeNow() - u67.Start;
        u74 = math.clamp(v75, 0, 1) or 0;
    else
        u74 = 0;
    end;

    local os_clock_ret = os.clock();

    if u67.Lair == true then
        startMusic(u73, u74);
    end;

    local u76 = {};
    local u77 = {};
    local u78 = false;
    local Effects = game:GetService("SoundService"):FindFirstChild("Effects");
    local u79 = makeCard(u70);
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "WellCutsceneGrade";
    ColorCorrectionEffect.Parent = game:GetService("Lighting");
    local u80 = false;
    local u81 = false;
    local u82 = false;
    local u83 = false;
    local u84 = {};
    local u85 = {};
    local u86 = {};
    local u87 = nil;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    local u88 = nil;

    local function finish() -- Line: 513
        -- upvalues: u88 (ref), u68 (copy), u67 (copy), workspace_CurrentCamera (copy), FieldOfView (copy), LocalPlayer (ref), Debris (ref), Attachment (copy), ColorCorrectionEffect (copy), fadeHeroes (ref), u69 (copy), TweenService (ref), u72 (copy), u70 (copy), u71 (copy), u1 (ref)
        if u88 then
            u88:Disconnect();
            u88 = nil;
        end;

        for _, v in u68 do
            v.Light.Brightness = v.Brightness;
        end;

        local u89 = u67.Lair == true;
        pcall(function() -- Line: 522
            -- upvalues: workspace_CurrentCamera (ref), FieldOfView (ref), u89 (copy), LocalPlayer (ref)
            workspace_CurrentCamera.FieldOfView = FieldOfView;

            if u89 then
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
        ColorCorrectionEffect:Destroy();
        fadeHeroes(0);

        for _, v in u69 do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        table.clear(u69);
        local u90 = TweenService:Create(u72, TweenInfo.new(0.8), {
            BackgroundTransparency = 1
        });
        u90.Completed:Connect(function() -- Line: 539
            -- upvalues: u70 (ref)
            u70:Destroy();
        end);

        for _, v in u71 do
            v.Size = UDim2.fromScale(1, 0);
        end;

        if u89 then
            u72.BackgroundTransparency = 0;
            u70.DisplayOrder = -10;
        end;

        task.delay(u89 and 1.5 or 0.6, function() -- Line: 549
            -- upvalues: u90 (copy)
            u90:Play();
        end);
        u1.Running = false;
    end;

    task.delay(GameSpeed.Time(15.632) + 3, function() -- Line: 554
        -- upvalues: u88 (ref), finish (copy), ColorCorrectionEffect (copy), u69 (copy), u70 (copy)
        if u88 then
            finish();
        end;

        if ColorCorrectionEffect.Parent then
            ColorCorrectionEffect:Destroy();
        end;

        for _, v in u69 do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        table.clear(u69);

        if u70.Parent then
            u70:Destroy();
        end;
    end);
    u88 = RunService.RenderStepped:Connect(function() -- Line: 566
        -- upvalues: u74 (copy), os_clock_ret (copy), u73 (copy), u80 (ref), TweenService (ref), ColorCorrectionEffect (copy), u86 (copy), u84 (copy), u81 (ref), showCard (ref), u79 (copy), u83 (ref), u82 (ref), hideCard (ref), u5 (ref), u76 (copy), Sounds (ref), Attachment (copy), Effects (copy), u70 (copy), Debris (ref), u77 (copy), u6 (ref), u85 (copy), u87 (ref), findBoss (ref), Centre (copy), workspace_CurrentCamera (copy), burst (ref), u78 (ref), GameSpeed (ref), u72 (copy), finish (copy), fadeHeroes (ref), shotAt (ref), shakeAt (ref), glowAt (ref), u68 (copy)
        local v91 = (u74 + os.clock() - os_clock_ret) * u73;
        local v92;

        if v91 < 12.25 then
            v92 = v91;
        elseif v91 < 13.65 then
            v92 = 12.25 + (v91 - 12.25) * 0.12;
        else
            v92 = v91 - 1.232;
        end;

        if not u80 and v91 >= 12.25 then
            u80 = true;
            local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            TweenService:Create(ColorCorrectionEffect, TweenInfo_new_ret, {
                Saturation = -0.45,
                Contrast = 0.3,
                TintColor = Color3.fromRGB(215, 255, 200)
            }):Play();

            for _, v in u86 do
                if v.Parent then
                    v.TimeScale = 0.12;
                end;
            end;

            for _, v in u84 do
                if v.Sound.Parent then
                    TweenService:Create(v.Sound, TweenInfo_new_ret, {
                        PlaybackSpeed = v.Speed * 0.4
                    }):Play();
                end;
            end;
        end;

        if not u81 and v91 >= 12.3 then
            u81 = true;
            showCard(u79);
        end;

        if not u83 and v91 >= 13.65 then
            u83 = true;
            local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            TweenService:Create(ColorCorrectionEffect, TweenInfo_new_ret, {
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.new(1, 1, 1)
            }):Play();

            for _, v in u86 do
                if v.Parent then
                    v.TimeScale = 1;
                end;
            end;

            for _, v in u84 do
                if v.Sound.Parent then
                    TweenService:Create(v.Sound, TweenInfo_new_ret, {
                        PlaybackSpeed = v.Speed
                    }):Play();
                end;
            end;
        end;

        if not u82 and v91 >= 14.15 then
            u82 = true;
            hideCard(u79);
        end;

        for i, v in u5 do
            if not u76[i] and (v.Real and v91 and v91 or v92) >= v.Time then
                u76[i] = true;
                local v93 = Sounds:FindFirstChild(v.Sound);

                if v93 then
                    local v94 = v93:Clone();
                    v94.Volume = v.Volume or v93.Volume * (v.Gain or 1);
                    v94.PlaybackSpeed = v.Speed or 1;

                    if v.Spatial then
                        v94.Parent = Attachment;
                    else
                        v94.SoundGroup = Effects;
                        v94.Parent = u70;
                    end;

                    v94:Play();
                    Debris:AddItem(v94, 12);
                    table.insert(u77, {
                        Sound = v94,
                        Until = v.Until
                    });

                    if v.Slow then
                        table.insert(u84, {
                            Sound = v94,
                            Speed = v94.PlaybackSpeed
                        });

                        if u80 and not u83 then
                            v94.PlaybackSpeed = v94.PlaybackSpeed * 0.4;
                        end;
                    end;
                end;
            end;
        end;

        for i, v in u6 do
            if not u85[i] and v.Time <= v92 then
                u85[i] = true;
                u87 = u87 or findBoss(Centre);
                local v95 = u80 and not u83;

                if v.At == "Maw" then
                    local v96 = u87 and u87:FindFirstChild("Head");

                    if v96 then
                        local Head_MawGlow = u87:FindFirstChild("Head_MawGlow", true);
                        local v97 = Head_MawGlow and (Head_MawGlow:IsA("BasePart") and Head_MawGlow.Position) or v96.Position;
                        burst(v.Holder, CFrame.new(v97 + (workspace_CurrentCamera.CFrame.Position - v97).Unit * 6), v.Scale, u86, v95);
                    end;
                elseif v.At == "Chains" then
                    local v98 = v;

                    for _, v2 in { -1, 1 } do
                        burst(v98.Holder, CFrame.new(Centre + Vector3.new(v2 * 8.5, 14, 8.5)), v98.Scale, u86, v95);
                    end;
                else
                    burst(v.Holder, CFrame.new(Centre + Vector3.new(0, 0.3, 0)), v.Scale, u86, v95);
                end;
            end;
        end;

        for _, v in u77 do
            if v.Until and (v.Until <= v92 and v.Sound.Parent) then
                v.Until = nil;
                TweenService:Create(v.Sound, TweenInfo.new(0.6), {
                    Volume = 0
                }):Play();
            end;
        end;

        if not u78 and v92 >= 13.8 then
            u78 = true;
            TweenService:Create(u72, TweenInfo.new(GameSpeed.Time(0.5999999999999996)), {
                BackgroundTransparency = 0
            }):Play();

            for _, v in u77 do
                if v.Sound.Parent and v.Sound.IsPlaying then
                    TweenService:Create(v.Sound, TweenInfo.new(GameSpeed.Time(0.5999999999999996) + 0.6), {
                        Volume = 0
                    }):Play();
                end;
            end;
        end;

        if v91 >= 15.632 then
            finish();

            return;
        end;

        fadeHeroes(1);
        local v99, v100, v101 = shotAt(v92);
        local v102 = shakeAt(v92);
        local v103 = v91 - 12.25 - 0.05;

        if v103 >= 0 and v103 < 0.35 then
            v102 = v102 + 0.35 * (1 - v103 / 0.35) ^ 2;
        end;

        local v104 = math.noise(v91 * 9, 0.3) * v102;
        local v105 = math.noise(v91 * 9, 4.1) * v102;
        local v106 = math.noise(v91 * 9, 8.7) * v102 * 0.5;
        local Vector3_new_ret = Vector3.new(v104, v105, v106);
        workspace_CurrentCamera.CFrame = CFrame.lookAt(Centre + v99 + Vector3_new_ret, Centre + v100 + Vector3_new_ret * 0.6);
        workspace_CurrentCamera.FieldOfView = v101;
        local v107 = glowAt(v92) * (1 + math.noise(v92 * 6, 2.2) * 0.25);

        for _, v in u68 do
            v.Light.Brightness = v.Brightness * math.max(v107, 0);
        end;
    end);
end;

return u1;
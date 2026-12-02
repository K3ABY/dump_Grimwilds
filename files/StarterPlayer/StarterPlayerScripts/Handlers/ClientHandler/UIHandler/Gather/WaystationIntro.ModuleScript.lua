-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local SoundService = game:GetService("SoundService");
local Lighting = game:GetService("Lighting");
local Debris = game:GetService("Debris");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local AnimationData = require(ReplicatedStorage.Data.AnimationData);
local FX = ReplicatedStorage.Storage.FX;
local LocalPlayer = Players.LocalPlayer;
local u1 = {};
local u2 = { 58, 86, 114, 142, 170, 198, 226 };
local Color3_fromRGB_ret = Color3.fromRGB(255, 34, 24);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 176, 110);
local Color3_fromRGB_ret3 = Color3.fromRGB(196, 44, 36);
local Color3_fromRGB_ret4 = Color3.fromRGB(239, 230, 210);
local Color3_new_ret = Color3.new(0, 0, 0);

local function smooth(p3) -- Line: 62
    return p3 * p3 * (3 - 2 * p3);
end;

local function phase(p4, p5, p6) -- Line: 66
    return math.clamp((p4 - p5) / (p6 - p5), 0, 1);
end;

local function warp(p7) -- Line: 70
    if p7 < 5.75 then
        return p7;
    end;

    if p7 < 7.1 then
        return 5.75 + (p7 - 5.75) * 0.12;
    end;

    return p7 - 1.1880000000000002;
end;

local function snapshot(p8, p9) -- Line: 79
    for _, descendant in p8:GetDescendants() do
        if not (p9 and descendant:IsDescendantOf(p9)) then
            if descendant:IsA("GuiObject") and descendant:GetAttribute("BaseBg") == nil then
                descendant:SetAttribute("BaseBg", descendant.BackgroundTransparency);

                if descendant:IsA("ImageLabel") then
                    descendant:SetAttribute("BaseImage", descendant.ImageTransparency);
                elseif descendant:IsA("TextLabel") then
                    descendant:SetAttribute("BaseText", descendant.TextTransparency);
                end;
            elseif descendant:IsA("UIStroke") and descendant:GetAttribute("BaseStroke") == nil then
                descendant:SetAttribute("BaseStroke", descendant.Transparency);
            end;
        end;
    end;
end;

local function fadeTo(p10, p11, p12, p13) -- Line: 97
    -- upvalues: TweenService (copy)
    for _, descendant in p10:GetDescendants() do
        if not (p13 and descendant:IsDescendantOf(p13)) then
            local v14 = {};

            if descendant:IsA("GuiObject") then
                local Attribute = descendant:GetAttribute("BaseBg");

                if Attribute then
                    v14.BackgroundTransparency = Attribute + (1 - Attribute) * p11;
                end;

                local Attribute2 = descendant:GetAttribute("BaseImage");

                if Attribute2 then
                    v14.ImageTransparency = Attribute2 + (1 - Attribute2) * p11;
                end;

                local Attribute3 = descendant:GetAttribute("BaseText");

                if Attribute3 then
                    v14.TextTransparency = Attribute3 + (1 - Attribute3) * p11;
                end;
            else
                local v15 = descendant:IsA("UIStroke") and descendant:GetAttribute("BaseStroke");

                if v15 then
                    v14.Transparency = v15 + (1 - v15) * p11;
                end;
            end;

            if next(v14) then
                if p12 then
                    TweenService:Create(descendant, p12, v14):Play();
                else
                    local v16 = descendant;

                    for i, v in v14 do
                        v16[i] = v;
                    end;
                end;
            end;
        end;
    end;
end;

local function textWidth(u17, u18, u19) -- Line: 134
    -- upvalues: TextService (copy)
    local success, result = pcall(function() -- Line: 135
        -- upvalues: u18 (copy), u17 (copy), u19 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u18;
        GetTextBoundsParams.Font = u17.FontFace;
        GetTextBoundsParams.Size = u17.TextSize;
        GetTextBoundsParams.Width = u19;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);

    return success and result.X or #u18 * 46;
end;

local function dressCard(p20) -- Line: 146
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), TextService (copy)
    local Body = p20.Body;
    Body.Band.Grain.ImageColor3 = Color3_fromRGB_ret3:Lerp(Color3_new_ret, 0.55);
    Body.Band.Glow.ImageColor3 = Color3_fromRGB_ret3;
    Body.BorderBottom.Glow.ImageColor3 = Color3_fromRGB_ret3;
    Body.BorderTop.Visible = false;
    Body.BorderBottom.Visible = false;
    Body.Seal.Visible = false;
    Body.Title.Position = UDim2.new(0.5, 0, Body.Title.Position.Y.Scale, Body.Title.Position.Y.Offset);
    Body.Shadow.Position = UDim2.new(0.5, 7, Body.Shadow.Position.Y.Scale, Body.Shadow.Position.Y.Offset);
    Body.Eyebrow.Position = UDim2.new(0.5, 0, Body.Eyebrow.Position.Y.Scale, Body.Eyebrow.Position.Y.Offset);
    Body.Title.Edge.Color = Color3_fromRGB_ret3:Lerp(Color3_new_ret, 0.35);
    Body.Title.Sheen.Color = ColorSequence.new(Color3_fromRGB_ret4, Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret4, 0.55));
    local Seal = Body.Seal;
    Seal.Halo.ImageColor3 = Color3_fromRGB_ret2;
    Seal.Ring.ImageColor3 = Color3_fromRGB_ret3;
    Seal.Iris.Eye.ImageColor3 = Color3_fromRGB_ret2;

    for _, child in Seal:GetChildren() do
        if child.Name == "Stud" then
            child.ImageColor3 = Color3_fromRGB_ret3;
        end;
    end;

    Body.Motes.WispTemplate.ImageColor3 = Color3_fromRGB_ret3;
    Body.Motes.MoteTemplate.ImageColor3 = Color3_fromRGB_ret2;
    Body.Title.Text = "Vane the Red";
    Body.Shadow.Text = "Vane the Red";
    local Title = Body.Title;
    local u21 = "Vane the Red";
    local u22 = 4000;
    local success, result = pcall(function() -- Line: 135
        -- upvalues: u21 (copy), Title (copy), u22 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u21;
        GetTextBoundsParams.Font = Title.FontFace;
        GetTextBoundsParams.Size = Title.TextSize;
        GetTextBoundsParams.Width = u22;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);
    local v23 = (success and result.X or 552) * 1.75;
    Body.Seal.Position = UDim2.new(0.5, 0 - v23 / 2 - 84, 0.5, 0);
    Body.Motes.Size = UDim2.fromOffset(v23 + 120, 170);
    Body.Motes.Position = UDim2.new(0.5, 0, 0.5, 0);
    local Eyebrow = Body.Eyebrow;
    Eyebrow.Text = "Leader of the Red Rags";
    local u24 = "Leader of the Red Rags";
    local u25 = 2000;
    local success2, result2 = pcall(function() -- Line: 135
        -- upvalues: u24 (copy), Eyebrow (copy), u25 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u24;
        GetTextBoundsParams.Font = Eyebrow.FontFace;
        GetTextBoundsParams.Size = Eyebrow.TextSize;
        GetTextBoundsParams.Width = u25;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);
    local v26 = (success2 and result2.X or 1012) / 2 + 22;
    Eyebrow.Size = UDim2.fromOffset(math.max(300, v26 * 2 + 28), Eyebrow.Size.Y.Offset);

    if Eyebrow:FindFirstChild("StudLeft") then
        Eyebrow.StudLeft.Position = UDim2.new(0.5, -v26, 0.5, 3);
    end;

    if Eyebrow:FindFirstChild("StudRight") then
        Eyebrow.StudRight.Position = UDim2.new(0.5, v26, 0.5, 3);
    end;
end;

local function spawnMotes(p27, p28, p29) -- Line: 190
    local Motes = p27.Body.Motes;
    local Random_new_ret = Random.new();
    local v30 = {};

    for i = 1, p28 do
        local v31 = Motes.WispTemplate:Clone();
        v31.Name = "Wisp";
        v31.Visible = true;
        v31.Parent = Motes;
        local v32 = {
            Wisp = true,
            Alpha = 0.7,
            Image = v31,
            X = (i - Random_new_ret:NextNumber(0.1, 0.9)) / p28,
            Y = Random_new_ret:NextNumber(0.45, 0.85),
            Size = Random_new_ret:NextNumber(0.7, 1.1),
            Drift = Random_new_ret:NextNumber(-0.05, 0.05),
            Rise = Random_new_ret:NextNumber(0.12, 0.25),
            Spin = Random_new_ret:NextNumber(-20, 20),
            Phase = Random_new_ret:NextNumber(),
            Speed = Random_new_ret:NextNumber(0.22, 0.32)
        };
        table.insert(v30, v32);
        local _ = i;
    end;

    for i = 1, p29 do
        local v33 = Motes.MoteTemplate:Clone();
        v33.Name = "Mote";
        v33.Visible = true;
        v33.Parent = Motes;
        local v34 = {
            Wisp = false,
            Spin = 0,
            Alpha = 0.15,
            Image = v33,
            X = Random_new_ret:NextNumber(0.02, 0.98),
            Y = Random_new_ret:NextNumber(0.55, 0.95),
            Size = Random_new_ret:NextNumber(0.6, 1.2),
            Drift = Random_new_ret:NextNumber(-0.02, 0.02),
            Rise = Random_new_ret:NextNumber(0.5, 0.9),
            Phase = Random_new_ret:NextNumber(),
            Speed = Random_new_ret:NextNumber(0.4, 0.7)
        };
        table.insert(v30, v34);
        local _ = i;
    end;

    return v30;
end;

local function stepMotes(p35, p36, p37) -- Line: 211
    for _, v in p35 do
        local v38 = (p36 * v.Speed + v.Phase) % 1;
        local v39 = math.min(v38 / 0.25, 1) * math.min((1 - v38) / 0.35, 1);

        if v.Wisp then
            local v40 = 120 * v.Size * (0.8 + v38 * 0.6);
            v.Image.Size = UDim2.fromOffset(v40 * 1.6, v40);
            v.Image.Rotation = v.Spin * v38;
        else
            local v41 = 11 * v.Size * (1 - v38 * 0.5);
            v.Image.Size = UDim2.fromOffset(v41, v41);
        end;

        v.Image.Position = UDim2.fromScale(v.X + v.Drift * v38, v.Y - v.Rise * v38);
        v.Image.ImageTransparency = 1 - (1 - v.Alpha) * v39 * p37;
    end;
end;

local function openCard(p42) -- Line: 228
    -- upvalues: fadeTo (copy), TweenService (copy)
    local Body = p42.Body;
    p42.Visible = true;
    p42.Fit.Scale = workspace.CurrentCamera.ViewportSize.Y / 1080;
    fadeTo(p42, 1, nil, Body.Motes);
    fadeTo(p42, 0, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), Body.Motes);
    Body.Slam.Scale = 2.3;
    TweenService:Create(Body.Slam, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    Body.Band.Size = UDim2.new(0, 0, 0, 132);
    TweenService:Create(Body.Band, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, 0, 0, 132)
    }):Play();
    local BorderBottom = Body.BorderBottom;
    local Attribute = BorderBottom:GetAttribute("Home");

    if Attribute then
        BorderBottom.Position = Attribute + UDim2.fromOffset(0, 26);
        TweenService:Create(BorderBottom, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = Attribute
        }):Play();
    end;

    Body.Seal.Iris.Size = UDim2.fromScale(0.78, 0.06);
    Body.Seal.Ring.Rotation = -90;
    TweenService:Create(Body.Seal.Ring, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Rotation = 0
    }):Play();
    task.delay(0.12, function() -- Line: 247
        -- upvalues: TweenService (ref), Body (copy)
        TweenService:Create(Body.Seal.Iris, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(0.78, 0.78)
        }):Play();
    end);
end;

local function closeCard(p43) -- Line: 252
    -- upvalues: fadeTo (copy), TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    fadeTo(p43, 1, TweenInfo_new_ret, p43.Body.Motes);
    TweenService:Create(p43.Body.Slam, TweenInfo_new_ret, {
        Scale = p43.Body.Slam.Scale * 1.08
    }):Play();
end;

local function findSound(p44) -- Line: 258
    -- upvalues: FX (copy)
    local v45 = FX;

    for _, v in string.split(p44, ".") do
        if v45 then
            v45 = v45:FindFirstChild(v);
        end;
    end;

    if not (v45 and (v45:IsA("Sound") and v45)) then
        v45 = nil;
    end;

    return v45;
end;

local function loadTrack(p46, p47, p48, p49) -- Line: 266
    if p46 then
        p46 = p46:FindFirstChildOfClass("Humanoid");
    end;

    if p46 then
        p46 = p46:FindFirstChildOfClass("Animator");
    end;

    if not (p46 and p47) then
        return nil;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. p47;
    local success, result = pcall(p46.LoadAnimation, p46, Animation);

    if not success then
        return nil;
    end;

    result.Priority = p48;
    result.Looped = p49 == true;

    return result;
end;

local function doorRig(p50, p51) -- Line: 279
    if not (p50 and p50.Parent) then
        return nil;
    end;

    local BoundingBox, v52 = p50:GetBoundingBox();
    local v53 = (BoundingBox.Position - p51.Position):Dot(p51.RightVector) >= 0 and 1 or -1;
    local v54 = BoundingBox.Position + p51.RightVector * v53 * math.max(v52.X, v52.Z) / 2;

    return {
        Model = p50,
        Pivot = p50:GetPivot(),
        Hinge = v54,
        Turn = -v53
    };
end;

function u1.Play(p55) -- Line: 287
    -- upvalues: u1 (copy), ReplicatedStorage (copy), doorRig (copy), loadTrack (copy), AnimationData (copy), LocalPlayer (copy), snapshot (copy), TweenService (copy), Color3_new_ret (copy), dressCard (copy), spawnMotes (copy), Lighting (copy), Color3_fromRGB_ret (copy), SoundService (copy), GameSpeed (copy), findSound (copy), Debris (copy), RunService (copy), u2 (copy), openCard (copy), closeCard (copy), stepMotes (copy)
    if u1.Running or (typeof(p55) ~= "table" or typeof(p55.Vane) ~= "Instance") then
        return;
    end;

    local v56 = p55.Points or {};
    local VaneDoor = v56.VaneDoor;

    if typeof(VaneDoor) ~= "CFrame" then
        return;
    end;

    local BossCinematic = ReplicatedStorage.Storage.UI:FindFirstChild("BossCinematic");

    if not BossCinematic then
        return;
    end;

    u1.Running = true;
    local Vane = p55.Vane;
    local u57 = Vane:FindFirstChild("Torso") or Vane:FindFirstChild("HumanoidRootPart");
    local LookVector = VaneDoor.LookVector;
    local RightVector = VaneDoor.RightVector;
    local u58 = v56.VaneStep and v56.VaneStep.Position.Y or VaneDoor.Position.Y - 1.5;
    local u59 = {};

    for _, v in ipairs(p55.Doors or {}) do
        local v60 = doorRig(v, VaneDoor);

        if v60 then
            table.insert(u59, v60);
        end;
    end;

    local v61;

    if typeof(p55.Thug) == "Instance" then
        v61 = p55.Thug or nil;
    else
        v61 = nil;
    end;

    local u62;

    if v61 then
        u62 = v61:FindFirstChild("HumanoidRootPart");
    else
        u62 = v61;
    end;

    local u63;

    if u62 then
        u63 = u62.CFrame;
    else
        u63 = u62;
    end;

    local v64 = v61 and (v61:GetAttribute("IntroLift") or 3) or 3;
    local u65 = VaneDoor:PointToWorldSpace((Vector3.new(-1.600000023841858, u58 - VaneDoor.Position.Y, -14.600000381469727))) + Vector3.new(0, 1, 0) * v64;
    local u66;

    if u63 then
        u66 = Vector3.new(u65.X - u63.Position.X, 0, u65.Z - u63.Position.Z).Unit or LookVector;
    else
        u66 = LookVector;
    end;

    local u67 = loadTrack(Vane, AnimationData.VaneIntroKickOut, Enum.AnimationPriority.Action, false);
    local u68 = loadTrack(v61, AnimationData.BanditCutthroatHit, Enum.AnimationPriority.Action, false);
    local u69 = loadTrack(v61, AnimationData.BanditCutthroatDeathPose, Enum.AnimationPriority.Action2, true);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local FieldOfView = workspace_CurrentCamera.FieldOfView;
    local u70 = {};

    for _, child in LocalPlayer:WaitForChild("PlayerGui"):GetChildren() do
        if child:IsA("ScreenGui") and child.Enabled then
            child.Enabled = false;
            table.insert(u70, child);
        end;
    end;

    local u71 = BossCinematic:Clone();
    u71.Name = "WaystationIntro";
    u71.DisplayOrder = 50;
    snapshot(u71.NameCard, u71.NameCard.Body.Motes);
    u71.FallenCard.Visible = false;
    u71.NameCard.Visible = false;
    local u72 = { u71.BarTop, u71.BarBottom };

    for _, v in u72 do
        v.Size = UDim2.fromScale(1, 0);
        TweenService:Create(v, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1, 0.11)
        }):Play();
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "Cover";
    Frame.BackgroundColor3 = Color3_new_ret;
    Frame.BorderSizePixel = 0;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 20;
    Frame.Parent = u71;
    local NameCard = u71.NameCard;
    dressCard(NameCard);
    local u73 = spawnMotes(NameCard, 5, 22);
    u71.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "WaystationIntroGrade";
    ColorCorrectionEffect.Parent = Lighting;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(150, 128, 102));
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.2), NumberSequenceKeypoint.new(1, 4) });
    ParticleEmitter.Lifetime = NumberRange.new(0.6, 1.1);
    ParticleEmitter.Speed = NumberRange.new(3, 7);
    ParticleEmitter.SpreadAngle = Vector2.new(80, 20);
    ParticleEmitter.Drag = 4;
    ParticleEmitter.Acceleration = Vector3.new(0, 1.5, 0);
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Parent = Attachment;
    local Head = Vane:FindFirstChild("Head");
    local u74;

    if Head then
        u74 = Head:FindFirstChild("GWFace_Iris");
    else
        u74 = Head;
    end;

    local u75;

    if u74 then
        u75 = u74.Color3;
    else
        u75 = u74;
    end;

    local u76;

    if Head then
        u76 = Instance.new("Attachment");
    else
        u76 = Head;
    end;

    local u77, u78;

    if u76 then
        u76.Name = "IntroEye";
        u76.Position = Vector3.new(0.3, 0.12, -0.76) * (Head.Size.Y / 1.5);
        u76.Parent = Head;
        u77 = Instance.new("PointLight");
        u77.Color = Color3_fromRGB_ret;
        u77.Range = 2.5;
        u77.Brightness = 0;
        u77.Shadows = false;
        u77.Parent = u76;
        u78 = Instance.new("BillboardGui");
        u78.Size = UDim2.fromScale(0.55, 0.55);
        u78.LightInfluence = 0;
        u78.Adornee = u76;
        u78.Parent = u76;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Flare";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.Image = NameCard.Body.Band.Glow.Image;
        ImageLabel.ImageColor3 = Color3_fromRGB_ret;
        ImageLabel.ImageTransparency = 1;
        ImageLabel.Parent = u78;
    else
        u77 = nil;
        u78 = nil;
    end;

    local u79 = nil;
    local Effects = SoundService:FindFirstChild("Effects");
    local u80 = GameSpeed.Get();
    local u81;

    if typeof(p55.Start) == "number" then
        local v82 = workspace:GetServerTimeNow() - p55.Start;
        u81 = math.clamp(v82, 0, 1) or 0;
    else
        u81 = 0;
    end;

    local os_clock_ret = os.clock();
    local u83 = {};
    local u84 = {};
    local u85 = false;
    local u86 = false;
    local u87 = false;
    local u88 = 0;
    local u89 = nil;
    local u90 = 0;
    local u91 = 0;
    local u92 = 1;
    local u93;

    if u57 then
        u93 = u57.Position;
    end;

    local os_clock_ret2 = os.clock();
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

    local function play(p94, p95, p96, p97) -- Line: 407
        -- upvalues: findSound (ref), Effects (copy), u71 (copy), Debris (ref), u84 (copy)
        local v98 = findSound(p94);

        if not v98 then
            return nil;
        end;

        local v99 = v98:Clone();
        v99.Volume = v98.Volume * (p96 or 1);
        v99.PlaybackSpeed = p97 or 1;

        if p95 then
            v99.Parent = p95;
        else
            v99.SoundGroup = Effects;
            v99.Parent = u71;
        end;

        v99:Play();
        Debris:AddItem(v99, v99.TimeLength / math.max(v99.PlaybackSpeed, 0.05) + 2);
        table.insert(u84, v99);

        return v99;
    end;

    local function shake(p100, p101) -- Line: 424
        -- upvalues: u90 (ref), u91 (ref), u92 (ref)
        u90 = os.clock() + p101;
        u91 = p100;
        u92 = p101;
    end;

    local function once(p102, p103, p104, p105) -- Line: 427
        -- upvalues: u83 (copy)
        if not u83[p102] and p103 <= p104 then
            u83[p102] = true;
            local success, result = pcall(p105);

            if not success then
                warn("[WaystationIntro] " .. p102 .. ": " .. tostring(result));
            end;
        end;
    end;

    local u106 = nil;

    local function finish() -- Line: 437
        -- upvalues: u106 (ref), workspace_CurrentCamera (copy), FieldOfView (copy), u67 (copy), u68 (copy), u69 (copy), u59 (copy), u62 (copy), u63 (copy), u70 (copy), ColorCorrectionEffect (copy), Debris (ref), Attachment (copy), u76 (copy), u74 (copy), u75 (copy), NameCard (copy), u72 (copy), Frame (copy), u71 (copy), TweenService (ref), u1 (ref)
        if u106 then
            u106:Disconnect();
            u106 = nil;
        end;

        pcall(function() -- Line: 442
            -- upvalues: workspace_CurrentCamera (ref), FieldOfView (ref)
            workspace_CurrentCamera.FieldOfView = FieldOfView;
        end);

        for _, v in { u67, u68, u69 } do
            if v then
                v:Stop(0.2);
            end;
        end;

        for _, v in u59 do
            if v.Model.Parent then
                v.Model:PivotTo(v.Pivot);
            end;
        end;

        if u62 and (u62.Parent and u63) then
            u62.CFrame = u63;
        end;

        for _, v in u70 do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        table.clear(u70);
        ColorCorrectionEffect:Destroy();
        Debris:AddItem(Attachment, 2);

        if u76 then
            u76:Destroy();
        end;

        if u74 and u75 then
            u74.Color3 = u75;
        end;

        NameCard.Visible = false;

        for _, v in u72 do
            v.Size = UDim2.fromScale(1, 0);
        end;

        Frame.BackgroundTransparency = 0;
        u71.DisplayOrder = -10;
        task.delay(1.6, function() -- Line: 478
            -- upvalues: TweenService (ref), Frame (ref), u71 (ref)
            local v107 = TweenService:Create(Frame, TweenInfo.new(0.8), {
                BackgroundTransparency = 1
            });
            v107.Completed:Connect(function() -- Line: 480
                -- upvalues: u71 (ref)
                u71:Destroy();
            end);
            v107:Play();
        end);
        u1.Running = false;
    end;

    task.delay(GameSpeed.Time(8.338000000000001) + 3, function() -- Line: 487
        -- upvalues: u106 (ref), finish (copy), u71 (copy), ColorCorrectionEffect (copy)
        if u106 then
            finish();
        end;

        if u71.Parent then
            u71:Destroy();
        end;

        if ColorCorrectionEffect.Parent then
            ColorCorrectionEffect:Destroy();
        end;
    end);

    local function doorAngle(p108) -- Line: 498
        if p108 < 1.5499999999999998 then
            return 0;
        end;

        local v109 = p108 - 1.5499999999999998;

        if v109 < 0.14 then
            local v110 = v109 / 0.14;

            return 116 * (1 - (1 - v110) * (1 - v110));
        end;

        local v111 = v109 - 0.14;

        return math.exp(-v111 * 6) * 12 * math.cos(v111 * 20) + 104;
    end;

    local function thugAt(p112) -- Line: 510
        -- upvalues: u63 (copy), u65 (copy), u66 (copy)
        if not u63 then
            return nil;
        end;

        if p112 < 1.5499999999999998 then
            return u63;
        end;

        local v113 = p112 - 1.5499999999999998;

        if v113 >= 0.55 then
            local math_min_ret = math.min((v113 - 0.55) / 0.45, 1);

            return CFrame.new(u65 + u66 * 1.4 * (1 - (1 - math_min_ret) * (1 - math_min_ret))) * u63.Rotation;
        end;

        local v114 = v113 / 0.55;
        local v115 = u63.Position:Lerp(u65, 1 - (1 - v114) * (1 - v114) * 0.35 - (1 - v114) * 0.65) + Vector3.new(0, 1, 0) * (10.4 * v114 * (1 - v114));

        return CFrame.new(v115) * u63.Rotation * CFrame.Angles(math.rad(70 * v114), 0, 0);
    end;

    u106 = RunService.RenderStepped:Connect(function() -- Line: 526
        -- upvalues: os_clock_ret2 (ref), u81 (copy), os_clock_ret (copy), u80 (copy), finish (copy), u59 (copy), thugAt (copy), u62 (copy), u67 (copy), u83 (copy), play (copy), u57 (copy), u90 (ref), u91 (ref), u92 (ref), u68 (copy), GameSpeed (ref), u69 (copy), Attachment (copy), u65 (copy), u58 (copy), ParticleEmitter (copy), TweenService (ref), u2 (ref), u79 (ref), u76 (copy), u77 (ref), u78 (ref), u74 (copy), u75 (copy), Color3_fromRGB_ret (ref), u85 (ref), ColorCorrectionEffect (copy), u89 (ref), openCard (ref), NameCard (copy), u86 (ref), closeCard (ref), u88 (ref), stepMotes (ref), u73 (copy), u87 (ref), Frame (copy), u93 (ref), VaneDoor (copy), LookVector (copy), RightVector (copy), workspace_CurrentCamera (copy)
        local os_clock_ret3 = os.clock();
        local math_min_ret = math.min(os_clock_ret3 - os_clock_ret2, 0.1);
        os_clock_ret2 = os_clock_ret3;
        local v116 = (u81 + os_clock_ret3 - os_clock_ret) * u80;

        if v116 >= 8.338000000000001 then
            finish();

            return;
        end;

        local v117;

        if v116 < 5.75 then
            v117 = v116;
        elseif v116 < 7.1 then
            v117 = 5.75 + (v116 - 5.75) * 0.12;
        else
            v117 = v116 - 1.1880000000000002;
        end;

        local v118;

        if v117 < 1.5499999999999998 then
            v118 = 0;
        else
            local v119 = v117 - 1.5499999999999998;

            if v119 < 0.14 then
                local v120 = v119 / 0.14;
                v118 = 116 * (1 - (1 - v120) * (1 - v120));
            else
                local v121 = v119 - 0.14;
                v118 = math.exp(-v121 * 6) * 12 * math.cos(v121 * 20) + 104;
            end;
        end;

        for _, v in u59 do
            if v.Model.Parent then
                v.Model:PivotTo(CFrame.new(v.Hinge) * CFrame.Angles(0, math.rad(v118) * v.Turn, 0) * CFrame.new(-v.Hinge) * v.Pivot);
            end;
        end;

        local v122 = thugAt(v117);

        if v122 and u62.Parent then
            u62.CFrame = v122;
        end;

        local function v123() -- Line: 546
            -- upvalues: u67 (ref), u80 (ref)
            if u67 then
                u67:Play(0.15, 1, u80);
            end;
        end;

        if not u83.KickOut and v117 >= 1.2 then
            u83.KickOut = true;
            local success, result = pcall(v123);

            if not success then
                warn("[WaystationIntro] " .. "KickOut" .. ": " .. tostring(result));
            end;
        end;

        local function v124() -- Line: 551
            -- upvalues: play (ref), u62 (ref), u57 (ref), u90 (ref), u91 (ref), u92 (ref), u68 (ref), u80 (ref), GameSpeed (ref)
            play("Sounds.BrawlPunchHeavy", u62 or u57, 1.1, 0.85);
            play("Sounds.WaystationKick", u62 or u57, 1);
            u90 = os.clock() + 0.4;
            u91 = 0.45;
            u92 = 0.4;

            if u68 then
                u68:Play(0.04, 1, u80);
                task.delay(GameSpeed.Time(0.08), function() -- Line: 557
                    -- upvalues: u68 (ref)
                    if u68.IsPlaying then
                        u68:AdjustSpeed(0);
                    end;
                end);
            end;
        end;

        if not u83.Kick and v117 >= 1.5499999999999998 then
            u83.Kick = true;
            local success, result = pcall(v124);

            if not success then
                warn("[WaystationIntro] " .. "Kick" .. ": " .. tostring(result));
            end;
        end;

        local function v125() -- Line: 564
            -- upvalues: u68 (ref), u69 (ref), u80 (ref), Attachment (ref), u65 (ref), u58 (ref), ParticleEmitter (ref), play (ref), u62 (ref), u90 (ref), u91 (ref), u92 (ref)
            if u68 then
                u68:Stop(0.12);
            end;

            if u69 then
                u69:Play(0.12, 1, u80);
            end;

            Attachment.WorldPosition = Vector3.new(u65.X, u58 + 0.4, u65.Z);
            ParticleEmitter:Emit(16);
            play("Sounds.WaystationThud", u62, 1);
            u90 = os.clock() + 0.3;
            u91 = 0.25;
            u92 = 0.3;
        end;

        if not u83.Land and v117 >= 2.0999999999999996 then
            u83.Land = true;
            local success, result = pcall(v125);

            if not success then
                warn("[WaystationIntro] " .. "Land" .. ": " .. tostring(result));
            end;
        end;

        local function v127() -- Line: 576
            -- upvalues: play (ref), u57 (ref), GameSpeed (ref), TweenService (ref)
            local u126 = play("Sounds.WaystationSteps", u57);

            if u126 then
                u126.Looped = true;
                task.delay(GameSpeed.Time(3.1999999999999997), function() -- Line: 580
                    -- upvalues: TweenService (ref), u126 (copy)
                    TweenService:Create(u126, TweenInfo.new(0.3), {
                        Volume = 0
                    }):Play();
                end);
            end;
        end;

        if not u83.Steps and v117 >= 1.8666666666666667 then
            u83.Steps = true;
            local success, result = pcall(v127);

            if not success then
                warn("[WaystationIntro] " .. "Steps" .. ": " .. tostring(result));
            end;
        end;

        for i, v in u2 do
            local v128 = "Twirl" .. i;

            local function v129() -- Line: 586
                -- upvalues: play (ref), u57 (ref), i (copy)
                play("Sounds.DaggerSwing", u57, 0.55, i % 2 == 0 and 1.08 or 0.96);
            end;

            if not u83[v128] and 1.2 + v / 60 <= v117 then
                u83[v128] = true;
                local success, result = pcall(v129);

                if not success then
                    warn("[WaystationIntro] " .. v128 .. ": " .. tostring(result));
                end;
            end;
        end;

        local function v130() -- Line: 590
            -- upvalues: play (ref)
            play("Sounds.HexMawRiser", nil, 0.7, 1.05);
        end;

        if not u83.Riser and v116 >= 2.79 then
            u83.Riser = true;
            local success, result = pcall(v130);

            if not success then
                warn("[WaystationIntro] " .. "Riser" .. ": " .. tostring(result));
            end;
        end;

        local function v131() -- Line: 593
            -- upvalues: u79 (ref), play (ref)
            u79 = os.clock();
            play("Skills.SilverEyeMark.Start.EyeGlint", nil, 1, 0.9);
        end;

        if not u83.Flash and v116 >= 5.55 then
            u83.Flash = true;
            local success, result = pcall(v131);

            if not success then
                warn("[WaystationIntro] " .. "Flash" .. ": " .. tostring(result));
            end;
        end;

        if u79 and u76 then
            local v132 = (os.clock() - u79) / math.max(u80, 0.05);
            local v133 = v132 < 0.08 and v132 / 0.08 or math.max(0, 1 - (v132 - 0.45) / 0.55);

            if v132 > 1 then
                v133 = 0;
                u79 = nil;
            end;

            u77.Brightness = 4 * v133;
            u78.Flare.ImageTransparency = 1 - v133;
            u78.Size = UDim2.fromScale(0.55 + 0.35 * v133, 0.55 + 0.35 * v133);

            if u74 and u75 then
                u74.Color3 = u75:Lerp(Color3_fromRGB_ret, v133);
            end;
        end;

        if not u85 and v116 >= 5.75 then
            u85 = true;
            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Saturation = -0.4,
                Contrast = 0.22,
                TintColor = Color3.fromRGB(255, 214, 204)
            }):Play();

            if u67 then
                u67:AdjustSpeed(u80 * 0.12);
            end;

            u90 = os.clock() + 0.35;
            u91 = 0.3;
            u92 = 0.35;
            u89 = os.clock();
            openCard(NameCard);
            play("Sounds.HexMawSwell", nil, 1);
            play("Sounds.HexMawBraam", nil, 0.8, 0.92);
        end;

        if u85 and (not u86 and v116 >= 7.1) then
            u86 = true;
            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.new(1, 1, 1)
            }):Play();

            if u67 then
                u67:AdjustSpeed(u80);
            end;
        end;

        local function v134() -- Line: 631
            -- upvalues: closeCard (ref), NameCard (ref), u89 (ref)
            closeCard(NameCard);
            u89 = nil;
        end;

        if not u83.CardOut and v117 >= 6.75 then
            u83.CardOut = true;
            local success, result = pcall(v134);

            if not success then
                warn("[WaystationIntro] " .. "CardOut" .. ": " .. tostring(result));
            end;
        end;

        if u89 then
            u88 = math.min(u88 + 0.08, 1);
            stepMotes(u73, os.clock() - u89, u88);
        end;

        if not u87 and v117 >= 6.75 then
            u87 = true;
            TweenService:Create(Frame, TweenInfo.new(GameSpeed.Time(0.40000000000000036)), {
                BackgroundTransparency = 0
            }):Play();
        end;

        if u57 and u57.Parent then
            u93 = u93 + (u57.Position - u93) * (1 - math.exp(-math_min_ret * 9));
        end;

        local v135, v136, v137;

        if v117 < 2.75 then
            local math_clamp_ret = math.clamp((v117 - 0) / 2.75, 0, 1);
            local v138 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            v135 = VaneDoor * Vector3.new(4.2 - 0.5 * v138, 2.4, -25 + 1.5 * v138);
            v136 = VaneDoor * Vector3.new(0, 2.6, -2);
            v137 = 50;
        else
            local math_clamp_ret = math.clamp((v117 - 4.566666666666666) / 1.1833333333333336, 0, 1);
            local v139 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            local v140 = math.clamp((v116 - 5.75) / 0.25, 0, 1) * (1 - math.clamp((v117 - 5.912) / 1.2380000000000004, 0, 1));
            v135 = u93 + LookVector * (11 - 1.5 * v139) + RightVector * (1.8 - 0.4 * v139) + Vector3.new(0, 1, 0) * (0.6 + 0.5 * v139);
            v136 = u93 + Vector3.new(0, 1, 0) * (0.5 + 0.95 * v139);
            v137 = 42 - 12 * v139 - 4 * v140;
        end;

        if os.clock() < u90 then
            local v141 = u91 * (u90 - os.clock()) / u92;
            local math_noise_ret = math.noise(v116 * 9, 0.3);
            local math_noise_ret2 = math.noise(v116 * 9, 4.1);
            local v142 = math.noise(v116 * 9, 8.7) * 0.5;
            local v143 = Vector3.new(math_noise_ret, math_noise_ret2, v142) * v141;
            v135 = v135 + v143;
            v136 = v136 + v143 * 0.6;
        end;

        workspace_CurrentCamera.CFrame = CFrame.lookAt(v135, v136);
        workspace_CurrentCamera.FieldOfView = v137;
    end);
end;

u1.Total = 8.338000000000001;

return u1;
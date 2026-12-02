-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local Debris = game:GetService("Debris");
local Lighting = game:GetService("Lighting");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local Sounds = ReplicatedStorage.Storage.FX.Sounds;
local LocalPlayer = Players.LocalPlayer;
local u1 = { "Game", "SkillPreview", "StatusPreview", "ItemActions" };
local u2 = { "Enemies", "Allies", "Players" };
local u3 = {
    EyeHL = true,
    EyeHR = true,
    EyeVL = true,
    EyeVR = true
};
local Color3_fromRGB_ret = Color3.fromRGB(220, 224, 232);
local Color3_fromRGB_ret2 = Color3.fromRGB(206, 210, 220);
local Color3_fromRGB_ret3 = Color3.fromRGB(160, 196, 238);
local Color3_fromRGB_ret4 = Color3.fromRGB(236, 230, 214);
local Color3_fromRGB_ret5 = Color3.fromRGB(150, 172, 206);
local Font_new_ret = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Heavy);
local u4 = { { -46.2, 3, 1, 7 }, { -46.2, 3, 8, 7 }, { -46.2, 3, 15, 7 }, { -46.2, 3, 22, 7 }, { -46.2, 9, 5, 8 }, { -46.2, 9, 18, 8 } };
local u5 = { { -49, 21.8, 4 }, { -49, 21.8, 12 }, { -49, 21.8, 20 } };
local u6 = { { -40, 1.4, 6 }, { -40, 1.4, 14 }, { -34, 1.2, 10 } };
local u7 = { Vector3.new(-45, 13.4, 11.2), Vector3.new(-45, 13.4, 12.8) };
local u8 = {
    Hedges = true,
    HedgeDetail = true
};
local v9 = {};
local u10 = nil;

local function smooth(p11) -- Line: 53
    local math_clamp_ret = math.clamp(p11, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function stageClient() -- Line: 58
    -- upvalues: LocalPlayer (copy)
    local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts");

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("ClientHandler", true);
    end;

    local success, result = pcall(require, PlayerScripts);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    return result;
end;

local function stageCamera(p12) -- Line: 65
    local v13;

    if p12 and p12.GetStageCamera then
        local v14;
        v14, v13 = pcall(p12.GetStageCamera, p12);

        if not (v14 and (typeof(v13) == "CFrame" and v13)) then
            v13 = nil;
        end;
    else
        v13 = nil;
    end;

    if not (v13 or (not p12 or typeof(p12.StageCamera) ~= "CFrame")) then
        v13 = p12.StageCamera;
    end;

    if not v13 then
        local Map = workspace:FindFirstChild("Map");

        if Map then
            Map = Map:FindFirstChild("CameraPart", true);
        end;

        v13 = Map and Map.CFrame or nil;
    end;

    return v13;
end;

local function fighterGui(p15) -- Line: 82
    -- upvalues: u2 (copy)
    for _, v in ipairs(u2) do
        local v16 = workspace:FindFirstChild(v);

        if v16 and (p15:IsDescendantOf(v16) or p15.Adornee and p15.Adornee:IsDescendantOf(v16)) then
            return true;
        end;
    end;

    return false;
end;

local function hideHud() -- Line: 92
    -- upvalues: LocalPlayer (copy), u1 (copy), fighterGui (copy)
    local PlayerGui = LocalPlayer.PlayerGui;
    local MainUI = PlayerGui:FindFirstChild("MainUI");

    if MainUI then
        MainUI = MainUI:FindFirstChild("UI");
    end;

    local v17 = {};

    for _, v in ipairs(u1) do
        local v18;

        if MainUI then
            v18 = MainUI:FindFirstChild(v);
        else
            v18 = MainUI;
        end;

        if v18 and (v18:IsA("GuiObject") and v18.Visible) then
            v18.Visible = false;
            table.insert(v17, v18);
        end;
    end;

    for _, v in ipairs({
        PlayerGui,
        workspace:FindFirstChild("Enemies"),
        workspace:FindFirstChild("Allies"),
        workspace:FindFirstChild("Players")
    }) do
        for _, v2 in ipairs(v and v:GetDescendants() or {}) do
            if v2:IsA("BillboardGui") and (v2.Enabled and fighterGui(v2)) then
                v2.Enabled = false;
                table.insert(v17, v2);
            end;
        end;
    end;

    return v17;
end;

local function restoreHud(p19) -- Line: 115
    for _, v in ipairs(p19 or {}) do
        if v.Parent then
            if v:IsA("BillboardGui") then
                v.Enabled = true;
            else
                v.Visible = true;
            end;
        end;
    end;
end;

local function sound(p20, p21, p22, p23) -- Line: 127
    -- upvalues: Sounds (copy), Debris (copy)
    local v24 = Sounds:FindFirstChild(p20);

    if not (v24 and p21) then
        return nil;
    end;

    local v25 = v24:Clone();
    v25.Volume = p22 or v24.Volume;
    v25.PlaybackSpeed = p23 or 1;
    v25.Parent = p21;
    v25:Play();
    Debris:AddItem(v25, v25.TimeLength / math.max(v25.PlaybackSpeed, 0.05) + 2);

    return v25;
end;

local function anchorAt(p26, p27) -- Line: 141
    -- upvalues: Debris (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p26;
    Attachment.Parent = workspace.Terrain;

    if p27 then
        Debris:AddItem(Attachment, p27);
    end;

    return Attachment;
end;

local function emitter(p28, p29) -- Line: 151
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://97541009960492";
    ParticleEmitter.Color = ColorSequence.new(p29.Colour or Color3_fromRGB_ret2);
    ParticleEmitter.LightEmission = p29.Light or 0.15;
    ParticleEmitter.LightInfluence = p29.Influence or 0.7;
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, p29.Alpha or 0.45),
        NumberSequenceKeypoint.new(0.75, p29.Alpha or 0.45),
        NumberSequenceKeypoint.new(1, 1)
    });
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p29.From or 4), NumberSequenceKeypoint.new(1, p29.To or 10) });
    ParticleEmitter.Lifetime = NumberRange.new(p29.Life or 3, (p29.Life or 3) * 1.4);
    ParticleEmitter.Speed = NumberRange.new(p29.Speed or 2, (p29.Speed or 2) * 1.6);
    ParticleEmitter.SpreadAngle = Vector2.new(p29.Spread or 25, p29.Spread or 25);
    ParticleEmitter.Acceleration = p29.Accel or Vector3.new(0, 0, 0);
    ParticleEmitter.Drag = p29.Drag or 0.6;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-12, 12);
    ParticleEmitter.EmissionDirection = p29.Direction or Enum.NormalId.Front;
    ParticleEmitter.Rate = p29.Rate or 0;
    ParticleEmitter.ZOffset = p29.ZOffset or 0;
    ParticleEmitter.Parent = p28;

    if p29.Burst then
        ParticleEmitter:Emit(p29.Burst);
    end;

    return ParticleEmitter;
end;

local function makeBubble(p30) -- Line: 176
    -- upvalues: ReplicatedStorage (copy)
    local EventBubbleTemplate = ReplicatedStorage.Storage.UI:FindFirstChild("EventBubbleTemplate");

    if not EventBubbleTemplate then
        return nil;
    end;

    local v31 = EventBubbleTemplate:Clone();
    v31.Name = "MasterBubble";
    v31.AnchorPoint = Vector2.new(0, 1);
    v31.Visible = false;
    v31.ZIndex = 4;

    for _, descendant in ipairs(v31:GetDescendants()) do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = 4;
        end;
    end;

    v31.Parent = p30;

    return v31;
end;

local function textWidth(u32, u33) -- Line: 195
    -- upvalues: TextService (copy)
    local success, result = pcall(function() -- Line: 196
        -- upvalues: u33 (copy), u32 (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u33;
        GetTextBoundsParams.Font = u32.FontFace;
        GetTextBoundsParams.Size = u32.TextSize;
        GetTextBoundsParams.Width = 2000;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);

    return success and result.X or #u33 * u32.TextSize * 0.5;
end;

local function sayLine(u34, u35) -- Line: 207
    -- upvalues: TextService (copy)
    if not u34 then
        return;
    end;

    local Text = u34:FindFirstChild("Text");

    if not Text then
        return;
    end;

    local UDim2_fromOffset = UDim2.fromOffset;
    local success, result = pcall(function() -- Line: 196
        -- upvalues: u35 (copy), Text (copy), TextService (ref)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = u35;
        GetTextBoundsParams.Font = Text.FontFace;
        GetTextBoundsParams.Size = Text.TextSize;
        GetTextBoundsParams.Width = 2000;

        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);
    local v36 = math.ceil(success and result.X or #u35 * Text.TextSize * 0.5) + 48;
    u34.Size = UDim2_fromOffset(math.clamp(v36, 150, 600), 58);
    Text.Text = u35;
    Text.MaxVisibleGraphemes = 0;
    u34.Visible = true;
    local u37 = (u34:GetAttribute("Token") or 0) + 1;
    u34:SetAttribute("Token", u37);
    task.spawn(function() -- Line: 221
        -- upvalues: u35 (copy), u34 (copy), u37 (copy), Text (copy)
        local v38 = 0;

        while v38 < #u35 and u34:GetAttribute("Token") == u37 do
            v38 = v38 + 1;
            Text.MaxVisibleGraphemes = v38;
            task.wait(0.022222222222222223);
        end;

        Text.MaxVisibleGraphemes = -1;
    end);
end;

local function placeBubble(p39, p40) -- Line: 232
    if not (p39 and (p39.Visible and p40)) then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v41, v42 = workspace_CurrentCamera:WorldToViewportPoint(p40.Position + Vector3.new(0, 0.6, 0));
    local ViewportSize = workspace_CurrentCamera.ViewportSize;

    if not v42 then
        p39.Position = UDim2.fromOffset(ViewportSize.X * 0.5, ViewportSize.Y * 0.3);

        return;
    end;

    local Y = p39.AbsoluteSize.Y;
    local math_clamp_ret = math.clamp(v41.X + 60, 12, ViewportSize.X - p39.AbsoluteSize.X - 12);
    local math_clamp_ret2 = math.clamp(v41.Y + 10, ViewportSize.Y * 0.11 + Y + 10, ViewportSize.Y * 0.89 - 10);
    p39.Position = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
end;

local function makeCard(p43, u44) -- Line: 250
    -- upvalues: Color3_fromRGB_ret5 (copy), Font_new_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "NameCard";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.77);
    Frame.Size = UDim2.fromScale(0.7, 0.3);
    Frame.Rotation = -3;
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 3;
    Frame.Visible = false;
    Frame.Parent = p43;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Band";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(0, 0.58);
    Frame2.BackgroundColor3 = Color3.fromRGB(9, 10, 14);
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 3;
    Frame2.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.18, 0.15),
        NumberSequenceKeypoint.new(0.82, 0.15),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Parent = Frame2;

    for _, v in { 0, 1 } do
        local Frame3 = Instance.new("Frame");
        Frame3.AnchorPoint = Vector2.new(0.5, v);
        Frame3.Position = UDim2.fromScale(0.5, v);
        Frame3.Size = UDim2.new(1, 0, 0, 3);
        Frame3.BackgroundColor3 = Color3_fromRGB_ret5;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 4;
        Frame3.Parent = Frame2;
        UIGradient:Clone().Parent = Frame3;
    end;

    local function label(p45, p46, p47, p48) -- Line: 286
        -- upvalues: Font_new_ret (ref), u44 (copy), Frame (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = p45;
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel.Position = UDim2.new(0.5, p47, 0.5, p47);
        TextLabel.Size = UDim2.fromScale(0, 0);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.Text = u44;
        TextLabel.TextColor3 = p46;
        TextLabel.TextSize = 100;
        TextLabel.TextTransparency = 1;
        TextLabel.ZIndex = p48;
        TextLabel.Parent = Frame;
        local UIScale2 = Instance.new("UIScale");
        UIScale2.Parent = TextLabel;

        return TextLabel, UIScale2;
    end;

    local v49, v50 = label("Shadow", Color3.new(0, 0, 0), 5, 5);
    local v51, v52 = label("Title", Color3_fromRGB_ret4, 0, 7);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret5;
    UIStroke.Thickness = 3;
    UIStroke.Transparency = 1;
    UIStroke.Parent = v51;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Fog";
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.5);
    Frame3.BackgroundTransparency = 1;
    Frame3.Parent = v51;
    local u53 = {};
    local Random_new_ret = Random.new();

    local function wisp(p54) -- Line: 319
        -- upvalues: Color3_fromRGB_ret (ref), Frame3 (copy), u53 (copy), Random_new_ret (copy)
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxasset://textures/particles/smoke_main.dds";
        ImageLabel.ImageColor3 = Color3_fromRGB_ret;
        ImageLabel.ImageTransparency = 1;
        ImageLabel.ZIndex = p54 and 8 or 6;
        ImageLabel.Parent = Frame3;
        local v55 = {
            Image = ImageLabel,
            X = ((p54 and #u53 - 16 or #u53) + Random_new_ret:NextNumber(0.1, 0.9)) / (p54 and 8 or 16) * 1.1 - 0.05,
            Y = p54 and Random_new_ret:NextNumber(0.55, 0.9) or Random_new_ret:NextNumber(0.3, 0.85),
            Size = Random_new_ret:NextNumber(0.55, 0.85) * (p54 and 0.75 or 1),
            Drift = Random_new_ret:NextNumber(0.04, 0.09) * (Random_new_ret:NextNumber() < 0.5 and -1 or 1),
            Rise = Random_new_ret:NextNumber(0.05, 0.12),
            Spin = Random_new_ret:NextNumber(-25, 25),
            Phase = Random_new_ret:NextNumber(0, 1),
            Alpha = p54 and 0.55 or 0.3
        };
        table.insert(u53, v55);
    end;

    for i = 1, 16 do
        wisp(false);
        local _ = i;
    end;

    for i = 1, 8 do
        wisp(true);
        local _ = i;
    end;

    return {
        Shown = 0,
        Card = Frame,
        Scale = UIScale,
        Band = Frame2,
        Title = v51,
        Shadow = v49,
        Stroke = UIStroke,
        Grows = { v52, v50 },
        Fog = Frame3,
        Wisps = u53
    };
end;

local function stepWisps(p56, p57) -- Line: 351
    local TextBounds = p56.Title.TextBounds;
    p56.Fog.Size = UDim2.fromOffset(TextBounds.X, TextBounds.Y);

    for _, v in p56.Wisps do
        local v58 = (p57 * 0.35 + v.Phase) % 1;
        local v59 = math.min(v58 / 0.25, 1) * math.min((1 - v58) / 0.35, 1);
        local v60 = TextBounds.Y * v.Size * (0.8 + v58 * 0.6);
        v.Image.Size = UDim2.fromOffset(v60 * 1.6, v60);
        v.Image.Position = UDim2.fromScale(v.X + v.Drift * v58, v.Y - v.Rise * v58);
        v.Image.Rotation = v.Spin * v58;
        v.Image.ImageTransparency = 1 - (1 - v.Alpha) * v59 * p56.Shown;
    end;
end;

local function showCard(u61) -- Line: 366
    -- upvalues: RunService (copy), stepWisps (copy), TweenService (copy)
    u61.Card.Visible = true;
    local v62 = workspace.CurrentCamera.ViewportSize.Y / 560;

    for _, v in u61.Grows do
        v.Scale = v62;
    end;

    local os_clock_ret = os.clock();
    u61.Step = RunService.RenderStepped:Connect(function() -- Line: 373
        -- upvalues: u61 (copy), stepWisps (ref), os_clock_ret (copy)
        if u61.Card.Parent then
            stepWisps(u61, os.clock() - os_clock_ret);

            return;
        end;

        u61.Step:Disconnect();
    end);
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 0;
    NumberValue.Changed:Connect(function(p63) -- Line: 382
        -- upvalues: u61 (copy)
        u61.Shown = p63;
    end);
    u61.ShownValue = NumberValue;
    TweenService:Create(NumberValue, TweenInfo.new(0.35), {
        Value = 1
    }):Play();
    u61.Scale.Scale = 2.3;
    local TweenInfo_new_ret = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    TweenService:Create(u61.Scale, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    TweenService:Create(u61.Title, TweenInfo_new_ret, {
        TextTransparency = 0
    }):Play();
    TweenService:Create(u61.Shadow, TweenInfo_new_ret, {
        TextTransparency = 0.35
    }):Play();
    TweenService:Create(u61.Stroke, TweenInfo_new_ret, {
        Transparency = 0.2
    }):Play();
    TweenService:Create(u61.Band, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1.18, 0.58)
    }):Play();
end;

local function hideCard(p64) -- Line: 396
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    TweenService:Create(p64.Scale, TweenInfo_new_ret, {
        Scale = 1.12
    }):Play();
    TweenService:Create(p64.Title, TweenInfo_new_ret, {
        TextTransparency = 1
    }):Play();
    TweenService:Create(p64.Shadow, TweenInfo_new_ret, {
        TextTransparency = 1
    }):Play();
    TweenService:Create(p64.Stroke, TweenInfo_new_ret, {
        Transparency = 1
    }):Play();
    TweenService:Create(p64.Band, TweenInfo_new_ret, {
        BackgroundTransparency = 1
    }):Play();

    if p64.ShownValue then
        TweenService:Create(p64.ShownValue, TweenInfo_new_ret, {
            Value = 0
        }):Play();
    end;

    for _, child in p64.Band:GetChildren() do
        if child:IsA("Frame") then
            TweenService:Create(child, TweenInfo_new_ret, {
                BackgroundTransparency = 1
            }):Play();
        end;
    end;
end;

local function setBossHidden(p65, p66, p67) -- Line: 413
    -- upvalues: u3 (copy)
    for _, descendant in ipairs(p65:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            local v68;

            if p67 then
                v68 = u3[descendant.Name];
            else
                v68 = p67;
            end;

            descendant.LocalTransparencyModifier = p66 and not v68 and 1 or 0;
        end;
    end;
end;

local function eyeLights(p69, p70) -- Line: 422
    -- upvalues: u7 (copy), Color3_fromRGB_ret3 (copy)
    local v71 = {};

    for _, v in ipairs(u7) do
        local Part = Instance.new("Part");
        Part.Name = "StarvedEyeGlow";
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.7, 0.7, 0.7);
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret3;
        Part.Transparency = 1;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Position = p69 + v;
        Part.Parent = p70;
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret3;
        PointLight.Range = 12;
        PointLight.Brightness = 0;
        PointLight.Shadows = false;
        PointLight.Parent = Part;
        table.insert(v71, {
            Eye = Part,
            Light = PointLight
        });
    end;

    return v71;
end;

local function leafBurst(p72, p73) -- Line: 450
    -- upvalues: TweenService (copy), Debris (copy), emitter (copy)
    local Random_new_ret = Random.new();

    for i = 1, 10 do
        local Part = Instance.new("Part");
        local v74 = Random_new_ret:NextNumber(0.8, 2);
        local v75 = Random_new_ret:NextNumber(0.8, 2);
        Part.Size = Vector3.new(v74, v75, Random_new_ret:NextNumber(0.8, 2));
        Part.Color = p72.Color;
        Part.Material = p72.Material;
        Part.CanQuery = false;
        Part.CanTouch = false;
        local CFrame_new = CFrame.new;
        local Position = p72.Position;
        local v76 = Random_new_ret:NextNumber(-1, 1) * p72.Size.X * 0.4;
        local v77 = Random_new_ret:NextNumber(-0.4, 0.4) * p72.Size.Y;
        local v78 = Random_new_ret:NextNumber(-0.45, 0.45) * p72.Size.Z;
        Part.CFrame = CFrame_new(Position + Vector3.new(v76, v77, v78));
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v79 = p73 * Random_new_ret:NextNumber(20, 45);
        local v80 = Random_new_ret:NextNumber(6, 20);
        Part.AssemblyLinearVelocity = v79 + Vector3.new(0, v80, Random_new_ret:NextNumber(-12, 12));
        local v81 = Random_new_ret:NextNumber(-10, 10);
        local v82 = Random_new_ret:NextNumber(-10, 10);
        Part.AssemblyAngularVelocity = Vector3.new(v81, v82, Random_new_ret:NextNumber(-10, 10));
        task.delay(4, function() -- Line: 463
            -- upvalues: Part (copy), TweenService (ref)
            if Part.Parent then
                TweenService:Create(Part, TweenInfo.new(1), {
                    Transparency = 1
                }):Play();
            end;
        end);
        Debris:AddItem(Part, 5);
        local _ = i;
    end;

    local Position = p72.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    Debris:AddItem(Attachment, 5);
    Attachment.WorldCFrame = CFrame.lookAt(p72.Position, p72.Position + p73);
    emitter(Attachment, {
        From = 2,
        To = 5,
        Life = 1.4,
        Speed = 18,
        Spread = 60,
        Drag = 3,
        Alpha = 0.3,
        Burst = 24,
        Influence = 1,
        Light = 0,
        Colour = Color3.fromRGB(70, 96, 64)
    });
end;

local function shatter(p83, p84) -- Line: 475
    -- upvalues: u8 (copy), leafBurst (copy), TweenService (copy), Debris (copy)
    for _, v in ipairs(p83) do
        if v.Parent and u8[v.Parent.Name] then
            v.LocalTransparencyModifier = 1;

            if v.Name == "Hedge" or v.Name == "Post" then
                leafBurst(v, p84);
            end;
        elseif v.Parent then
            v.LocalTransparencyModifier = 1;
            local u85 = v:Clone();

            for _, child in ipairs(u85:GetChildren()) do
                if not (child:IsA("SpecialMesh") or child:IsA("SurfaceAppearance")) then
                    child:Destroy();
                end;
            end;

            u85.Anchored = false;
            u85.CanCollide = true;
            u85.CanQuery = false;
            u85.CanTouch = false;
            u85.LocalTransparencyModifier = 0;
            u85.Transparency = v.Transparency;
            u85.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local Random_new_ret = Random.new();
            local v86 = p84 * Random_new_ret:NextNumber(30, 55);
            local v87 = Random_new_ret:NextNumber(-10, 10);
            local v88 = Random_new_ret:NextNumber(8, 22);
            u85.AssemblyLinearVelocity = v86 + Vector3.new(v87, v88, Random_new_ret:NextNumber(-14, 14));
            local v89 = Random_new_ret:NextNumber(-8, 8);
            local v90 = Random_new_ret:NextNumber(-8, 8);
            u85.AssemblyAngularVelocity = Vector3.new(v89, v90, Random_new_ret:NextNumber(-8, 8));
            task.delay(4, function() -- Line: 501
                -- upvalues: u85 (copy), TweenService (ref)
                if u85.Parent then
                    TweenService:Create(u85, TweenInfo.new(1), {
                        Transparency = 1
                    }):Play();
                end;
            end);
            Debris:AddItem(u85, 5);
        end;
    end;
end;

local function grade() -- Line: 511
    -- upvalues: Lighting (copy)
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "StarvedIntroGrade";
    ColorCorrectionEffect.Parent = Lighting;

    return ColorCorrectionEffect;
end;

function v9.StarvedIntro(u91) -- Line: 518
    -- upvalues: u10 (ref), LocalPlayer (copy), hideHud (copy), makeBubble (copy), makeCard (copy), Lighting (copy), setBossHidden (copy), eyeLights (copy), restoreHud (copy), Debris (copy), TweenService (copy), RunService (copy), sayLine (copy), u4 (copy), emitter (copy), GameSpeed (copy), u6 (copy), u5 (copy), Sounds (copy), shatter (copy), showCard (copy), hideCard (copy), stageCamera (copy), placeBubble (copy)
    if u10 or type(u91) ~= "table" then
        return;
    end;

    local Master = u91.Master;
    local Boss = u91.Boss;
    local Times = u91.Times;
    local Lines = u91.Lines;

    if not (Master and (Boss and (type(Times) == "table" and type(Lines) == "table"))) then
        return;
    end;

    local Centre = u91.Centre;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local FieldOfView = workspace_CurrentCamera.FieldOfView;
    local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts");

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("ClientHandler", true);
    end;

    local success, result = pcall(require, PlayerScripts);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    if result and result.SetStageHold then
        pcall(result.SetStageHold, result, true);
    end;

    local u92 = {
        Cleanups = {}
    };
    u10 = u92;
    local u93 = hideHud();
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "StarvedIntro";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 38;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local u94 = {};

    for _, v in { true, false } do
        local Frame = Instance.new("Frame");
        Frame.BackgroundColor3 = Color3.new(0, 0, 0);
        Frame.BorderSizePixel = 0;
        Frame.AnchorPoint = Vector2.new(0, v and 0 or 1);
        Frame.Position = UDim2.fromScale(0, v and 0 or 1);
        Frame.Size = UDim2.fromScale(1, 0.11);
        Frame.Parent = ScreenGui;
        table.insert(u94, Frame);
    end;

    local u95 = makeBubble(ScreenGui);
    local u96 = makeCard(ScreenGui, u91.Title or "The Starved");
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "StarvedIntroGrade";
    ColorCorrectionEffect.Parent = Lighting;
    local Head = Master:FindFirstChild("Head");
    local HumanoidRootPart = Boss:FindFirstChild("HumanoidRootPart");
    setBossHidden(Boss, true);
    local Folder = Instance.new("Folder");
    Folder.Name = "StarvedIntroFog";
    Folder.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u97 = eyeLights(Centre, Folder);
    local u98 = {};
    local u99 = {};
    local u100 = u91.Rate or 0.15;
    local u101 = {};
    local u102 = nil;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

    local function world(p103) -- Line: 570
        -- upvalues: Centre (copy)
        return Centre + p103;
    end;

    local u104 = {};

    local function once(p105, p106, p107) -- Line: 574
        -- upvalues: u104 (copy)
        if not u104[p105] and p106 <= workspace:GetServerTimeNow() then
            u104[p105] = true;
            local success2, result2 = pcall(p107);

            if not success2 then
                warn("[StarvedIntro] " .. p105 .. ": " .. tostring(result2));
            end;
        end;
    end;

    local u108 = 0;
    local u109 = 0;

    local function shake(p110, p111) -- Line: 584
        -- upvalues: u109 (ref), u108 (ref)
        u109 = p110;
        u108 = os.clock() + p111;
    end;

    local u112 = false;
    local u113 = nil;
    local u114 = nil;

    local function finish() -- Line: 590
        -- upvalues: u112 (ref), setBossHidden (ref), Boss (copy), u97 (copy), restoreHud (ref), u93 (copy), Folder (copy), Debris (ref), u92 (copy), u94 (copy), TweenService (ref), u95 (copy), ScreenGui (copy), ColorCorrectionEffect (copy), workspace_CurrentCamera (copy), FieldOfView (copy), result (copy), u10 (ref)
        if u112 then
            return;
        end;

        u112 = true;
        setBossHidden(Boss, false);

        for _, v in ipairs(u97) do
            v.Eye:Destroy();
        end;

        restoreHud(u93);

        for _, descendant in ipairs(Folder:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        Debris:AddItem(Folder, 8);
        local table_clone_ret = table.clone(u92.Cleanups);
        table.clear(u92.Cleanups);
        task.spawn(function() -- Line: 608
            -- upvalues: Boss (ref), table_clone_ret (copy), Debris (ref)
            local os_clock_ret = os.clock();

            while Boss and (Boss:IsDescendantOf(workspace) and (not Boss:GetAttribute("Dead") and os.clock() - os_clock_ret < 900)) do
                task.wait(0.5);
            end;

            for _, v in ipairs(table_clone_ret) do
                for _, descendant in ipairs(v:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;

                Debris:AddItem(v, 8);
            end;
        end);
        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        for _, v in u94 do
            TweenService:Create(v, TweenInfo_new_ret, {
                Size = UDim2.fromScale(1, 0)
            }):Play();
        end;

        if u95 then
            u95.Visible = false;
        end;

        task.delay(1, function() -- Line: 629
            -- upvalues: ScreenGui (ref)
            ScreenGui:Destroy();
        end);
        ColorCorrectionEffect:Destroy();
        workspace_CurrentCamera.FieldOfView = FieldOfView;

        if result and result.SetStageHold then
            pcall(result.SetStageHold, result, false);
        end;

        if result and result.RefreshStageCamera then
            pcall(result.RefreshStageCamera, result, 0.3);
        end;

        u10 = nil;
    end;

    local task_delay = task.delay;
    local v115 = Times.End - workspace:GetServerTimeNow();
    task_delay(math.max(v115, 0) + 1 + 6, function() -- Line: 642
        -- upvalues: u10 (ref), u92 (copy), RunService (ref), finish (copy)
        if u10 == u92 then
            pcall(function() -- Line: 644
                -- upvalues: RunService (ref)
                RunService:UnbindFromRenderStep("StarvedIntroCamera");
            end);
            finish();
        end;
    end);
    local At = Lines[1].At;
    RunService:BindToRenderStep("StarvedIntroCamera", Enum.RenderPriority.Last.Value + 10, function() -- Line: 649
        -- upvalues: Lines (copy), sayLine (ref), u95 (copy), Master (copy), u104 (copy), Times (copy), u4 (ref), Centre (copy), emitter (ref), u98 (copy), u101 (copy), u92 (copy), TweenService (ref), GameSpeed (ref), u6 (ref), u99 (copy), u5 (ref), ScreenGui (copy), Sounds (ref), Debris (ref), u97 (copy), setBossHidden (ref), Boss (copy), u91 (copy), shatter (ref), u109 (ref), u108 (ref), HumanoidRootPart (copy), RunService (ref), u102 (ref), ColorCorrectionEffect (copy), u100 (copy), showCard (ref), u96 (copy), hideCard (ref), At (copy), stageCamera (ref), result (copy), u113 (ref), workspace_CurrentCamera (copy), u114 (ref), finish (copy), placeBubble (ref), Head (copy)
        local ServerTimeNow = workspace:GetServerTimeNow();

        for i, v in ipairs(Lines) do
            local v116 = "Line" .. i;

            local function v119() -- Line: 652
                -- upvalues: sayLine (ref), u95 (ref), v (copy), i (copy), Lines (ref), Master (ref)
                sayLine(u95, v.Text);

                if i == #Lines then
                    local v117 = Master:FindFirstChildOfClass("Humanoid");

                    if v117 then
                        v117 = v117:FindFirstChildOfClass("Animator");
                    end;

                    local Attribute = Master:GetAttribute("GiveAnim");

                    if v117 and Attribute then
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. tostring(Attribute);
                        local v118 = v117:LoadAnimation(Animation);
                        v118.Priority = Enum.AnimationPriority.Action;
                        v118:Play(0.2, 1, 0.8);
                    end;
                end;
            end;

            if not u104[v116] and v.At <= workspace:GetServerTimeNow() then
                u104[v116] = true;
                local success2, result2 = pcall(v119);

                if not success2 then
                    warn("[StarvedIntro] " .. v116 .. ": " .. tostring(result2));
                end;
            end;
        end;

        local function v130() -- Line: 668
            -- upvalues: u95 (ref), u4 (ref), Centre (ref), emitter (ref), u98 (ref), u101 (ref), u92 (ref), TweenService (ref), GameSpeed (ref), u6 (ref), u99 (ref), u5 (ref), ScreenGui (ref), Sounds (ref), Debris (ref)
            if u95 then
                u95.Visible = false;
            end;

            for _, v in ipairs(u4) do
                local v120 = Centre + Vector3.new(v[1], v[2], v[3]);
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v120;
                Attachment.Parent = workspace.Terrain;
                Attachment.Parent = workspace.Terrain;
                local v121 = emitter(Attachment, {
                    Life = 4,
                    Speed = 4,
                    Spread = 35,
                    Accel = Vector3.new(2.2, 0, 0),
                    Alpha = 0.4,
                    Rate = 0,
                    Burst = 0,
                    From = v[4] * 0.6,
                    To = v[4] * 1.4
                });
                Attachment.WorldCFrame = CFrame.lookAt(Attachment.WorldPosition, Attachment.WorldPosition + Vector3.new(1, 0, 0));
                table.insert(u98, v121);
                table.insert(u101, v121);
                table.insert(u92.Cleanups, Attachment);
                TweenService:Create(v121, TweenInfo.new(GameSpeed.Time(1.2)), {
                    Rate = 9
                }):Play();
            end;

            for _, v in ipairs(u6) do
                local v122 = Centre + Vector3.new(v[1], v[2], v[3]);
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v122;
                Attachment.Parent = workspace.Terrain;
                Attachment.WorldCFrame = CFrame.lookAt(Attachment.WorldPosition, Attachment.WorldPosition + Vector3.new(1, 0, 0));
                local u123 = emitter(Attachment, {
                    From = 3,
                    To = 9,
                    Life = 3.5,
                    Speed = 5,
                    Spread = 30,
                    Accel = Vector3.new(0, 0.2, 0),
                    Alpha = 0.5,
                    Drag = 0.8,
                    Rate = 0
                });
                table.insert(u99, u123);
                table.insert(u101, u123);
                table.insert(u92.Cleanups, Attachment);
                task.delay(GameSpeed.Time(0.8), function() -- Line: 689
                    -- upvalues: u123 (copy), TweenService (ref), GameSpeed (ref)
                    if u123.Parent then
                        TweenService:Create(u123, TweenInfo.new(GameSpeed.Time(1)), {
                            Rate = 6
                        }):Play();
                    end;
                end);
            end;

            for _, v in ipairs(u5) do
                local v124 = Centre + Vector3.new(v[1], v[2], v[3]);
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v124;
                Attachment.Parent = workspace.Terrain;
                Attachment.WorldCFrame = CFrame.lookAt(Attachment.WorldPosition, Attachment.WorldPosition + Vector3.new(1, -0.3, 0));
                local v125 = emitter(Attachment, {
                    From = 5,
                    To = 12,
                    Life = 4,
                    Speed = 3,
                    Spread = 30,
                    Accel = Vector3.new(1.5, -1.6, 0),
                    Alpha = 0.45,
                    Rate = 0
                });
                table.insert(u101, v125);
                table.insert(u92.Cleanups, Attachment);
                TweenService:Create(v125, TweenInfo.new(GameSpeed.Time(1.4)), {
                    Rate = 5
                }):Play();
            end;

            local v126 = ScreenGui;
            local StarvedMistRise = Sounds:FindFirstChild("StarvedMistRise");

            if StarvedMistRise and v126 then
                local v127 = StarvedMistRise:Clone();
                v127.Volume = 1.2;
                v127.PlaybackSpeed = 0.7;
                v127.Parent = v126;
                v127:Play();
                Debris:AddItem(v127, v127.TimeLength / math.max(v127.PlaybackSpeed, 0.05) + 2);
            end;

            local v128 = ScreenGui;
            local StarvedGrowl = Sounds:FindFirstChild("StarvedGrowl");

            if StarvedGrowl then
                if not v128 then
                    return;
                end;

                local v129 = StarvedGrowl:Clone();
                v129.Volume = 3;
                v129.PlaybackSpeed = 0.8;
                v129.Parent = v128;
                v129:Play();
                Debris:AddItem(v129, v129.TimeLength / math.max(v129.PlaybackSpeed, 0.05) + 2);
            end;
        end;

        if not u104.Fog and Times.Fog <= workspace:GetServerTimeNow() then
            u104.Fog = true;
            local success2, result2 = pcall(v130);

            if not success2 then
                warn("[StarvedIntro] " .. "Fog" .. ": " .. tostring(result2));
            end;
        end;

        local v131 = Times.Fog + GameSpeed.Time(1.6);

        local function v134() -- Line: 706
            -- upvalues: u97 (ref), TweenService (ref), GameSpeed (ref), ScreenGui (ref), Sounds (ref), Debris (ref)
            for _, v in ipairs(u97) do
                TweenService:Create(v.Light, TweenInfo.new(GameSpeed.Time(0.6)), {
                    Brightness = 4
                }):Play();
                TweenService:Create(v.Eye, TweenInfo.new(GameSpeed.Time(0.6)), {
                    Transparency = 0
                }):Play();
            end;

            local v132 = ScreenGui;
            local StarvedSnarl = Sounds:FindFirstChild("StarvedSnarl");

            if StarvedSnarl then
                if not v132 then
                    return;
                end;

                local v133 = StarvedSnarl:Clone();
                v133.Volume = 2.6;
                v133.PlaybackSpeed = 0.75;
                v133.Parent = v132;
                v133:Play();
                Debris:AddItem(v133, v133.TimeLength / math.max(v133.PlaybackSpeed, 0.05) + 2);
            end;
        end;

        if not u104.Eyes and v131 <= workspace:GetServerTimeNow() then
            u104.Eyes = true;
            local success2, result2 = pcall(v134);

            if not success2 then
                warn("[StarvedIntro] " .. "Eyes" .. ": " .. tostring(result2));
            end;
        end;

        local function v141() -- Line: 713
            -- upvalues: setBossHidden (ref), Boss (ref), u97 (ref), u91 (ref), shatter (ref), Centre (ref), Debris (ref), emitter (ref), ScreenGui (ref), Sounds (ref), u109 (ref), u108 (ref), HumanoidRootPart (ref), Times (ref), RunService (ref)
            setBossHidden(Boss, false);

            for _, v in ipairs(u97) do
                v.Eye.Transparency = 1;
                v.Light.Enabled = false;
            end;

            shatter(type(u91.Break) == "table" and u91.Break or {}, Vector3.new(1, 0, 0));
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Centre + Vector3.new(-44.4, 4, 12);
            Attachment.Parent = workspace.Terrain;
            Debris:AddItem(Attachment, 6);
            Attachment.WorldCFrame = CFrame.lookAt(Attachment.WorldPosition, Attachment.WorldPosition + Vector3.new(1, 0, 0));
            emitter(Attachment, {
                From = 3,
                To = 9,
                Life = 1.6,
                Speed = 22,
                Spread = 55,
                Drag = 3,
                Alpha = 0.35,
                Burst = 40,
                Colour = Color3.fromRGB(196, 192, 184)
            });
            emitter(Attachment, {
                From = 6,
                To = 14,
                Life = 2.4,
                Speed = 9,
                Spread = 70,
                Drag = 2,
                Alpha = 0.4,
                Burst = 26
            });
            local v135 = ScreenGui;
            local StarvedBriarBurst = Sounds:FindFirstChild("StarvedBriarBurst");

            if StarvedBriarBurst and v135 then
                local v136 = StarvedBriarBurst:Clone();
                v136.Volume = 3.6;
                v136.PlaybackSpeed = 1;
                v136.Parent = v135;
                v136:Play();
                Debris:AddItem(v136, v136.TimeLength / math.max(v136.PlaybackSpeed, 0.05) + 2);
            end;

            local v137 = ScreenGui;
            local StarvedCollapse = Sounds:FindFirstChild("StarvedCollapse");

            if StarvedCollapse and v137 then
                local v138 = StarvedCollapse:Clone();
                v138.Volume = 2.2;
                v138.PlaybackSpeed = 0.85;
                v138.Parent = v137;
                v138:Play();
                Debris:AddItem(v138, v138.TimeLength / math.max(v138.PlaybackSpeed, 0.05) + 2);
            end;

            u109 = 0.9;
            u108 = os.clock() + 0.6;

            if HumanoidRootPart then
                local Outside = u91.Outside;
                local Home = u91.Home;
                local math_max_ret = math.max((Times.Land - Times.Burst) * 0.85, 0.1);
                local os_clock_ret = os.clock();
                local u139 = nil;
                u139 = RunService.RenderStepped:Connect(function() -- Line: 733
                    -- upvalues: os_clock_ret (copy), math_max_ret (copy), HumanoidRootPart (ref), Outside (copy), Home (copy), u139 (ref)
                    local v140 = (os.clock() - os_clock_ret) / math_max_ret;
                    local math_min_ret = math.min(v140, 1);

                    if HumanoidRootPart.Parent then
                        HumanoidRootPart.CFrame = Outside:Lerp(Home, math_min_ret);
                    end;

                    if math_min_ret >= 1 then
                        u139:Disconnect();
                    end;
                end);
            end;
        end;

        if not u104.Burst and Times.Burst <= workspace:GetServerTimeNow() then
            u104.Burst = true;
            local success2, result2 = pcall(v141);

            if not success2 then
                warn("[StarvedIntro] " .. "Burst" .. ": " .. tostring(result2));
            end;
        end;

        local function v145() -- Line: 745
            -- upvalues: ScreenGui (ref), Sounds (ref), Debris (ref), u109 (ref), u108 (ref), u91 (ref), emitter (ref)
            local v142 = ScreenGui;
            local StarvedBriarSlam = Sounds:FindFirstChild("StarvedBriarSlam");

            if StarvedBriarSlam and v142 then
                local v143 = StarvedBriarSlam:Clone();
                v143.Volume = 3.2;
                v143.PlaybackSpeed = 1;
                v143.Parent = v142;
                v143:Play();
                Debris:AddItem(v143, v143.TimeLength / math.max(v143.PlaybackSpeed, 0.05) + 2);
            end;

            u109 = 0.6;
            u108 = os.clock() + 0.45;
            local v144 = u91.Home.Position - Vector3.new(0, 7, 0);
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v144;
            Attachment.Parent = workspace.Terrain;
            Debris:AddItem(Attachment, 5);
            Attachment.WorldCFrame = CFrame.lookAt(Attachment.WorldPosition, Attachment.WorldPosition + Vector3.new(0, 1, 0));
            emitter(Attachment, {
                From = 4,
                To = 12,
                Life = 1.8,
                Speed = 12,
                Spread = 85,
                Drag = 3,
                Alpha = 0.4,
                Burst = 30,
                Colour = Color3.fromRGB(190, 186, 178)
            });
        end;

        if not u104.Land and Times.Land <= workspace:GetServerTimeNow() then
            u104.Land = true;
            local success2, result2 = pcall(v145);

            if not success2 then
                warn("[StarvedIntro] " .. "Land" .. ": " .. tostring(result2));
            end;
        end;

        local v146 = Times.Land + GameSpeed.Time(0.2);

        local function v150() -- Line: 753
            -- upvalues: u102 (ref), ScreenGui (ref), Sounds (ref), Debris (ref), Boss (ref), emitter (ref), u101 (ref), GameSpeed (ref)
            local v147 = ScreenGui;
            local StarvedScream = Sounds:FindFirstChild("StarvedScream");
            local v148;

            if StarvedScream and v147 then
                v148 = StarvedScream:Clone();
                v148.Volume = 1.6;
                v148.PlaybackSpeed = 1;
                v148.Parent = v147;
                v148:Play();
                Debris:AddItem(v148, v148.TimeLength / math.max(v148.PlaybackSpeed, 0.05) + 2);
            else
                v148 = nil;
            end;

            u102 = v148;
            local Head2 = Boss:FindFirstChild("Head");

            if Head2 then
                local Position = Head2.Position;
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                Debris:AddItem(Attachment, 4);
                Attachment.WorldCFrame = CFrame.lookAt(Head2.Position, Head2.Position + Head2.CFrame.LookVector);
                local u149 = emitter(Attachment, {
                    From = 1.5,
                    To = 7,
                    Life = 1.2,
                    Speed = 16,
                    Spread = 30,
                    Drag = 4,
                    Alpha = 0.3,
                    Rate = 40
                });
                table.insert(u101, u149);
                task.delay(GameSpeed.Time(1.4), function() -- Line: 761
                    -- upvalues: u149 (copy)
                    if u149.Parent then
                        u149.Enabled = false;
                    end;
                end);
            end;
        end;

        if not u104.Roar and v146 <= workspace:GetServerTimeNow() then
            u104.Roar = true;
            local success2, result2 = pcall(v150);

            if not success2 then
                warn("[StarvedIntro] " .. "Roar" .. ": " .. tostring(result2));
            end;
        end;

        local function v153() -- Line: 768
            -- upvalues: TweenService (ref), ColorCorrectionEffect (ref), u101 (ref), u100 (ref), u102 (ref), u109 (ref), u108 (ref), showCard (ref), u96 (ref), ScreenGui (ref), Sounds (ref), Debris (ref)
            local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            TweenService:Create(ColorCorrectionEffect, TweenInfo_new_ret, {
                Saturation = -0.4,
                Contrast = 0.2,
                TintColor = Color3.fromRGB(215, 225, 240)
            }):Play();

            for _, v in ipairs(u101) do
                if v.Parent then
                    v.TimeScale = u100;
                end;
            end;

            if u102 and u102.Parent then
                TweenService:Create(u102, TweenInfo_new_ret, {
                    PlaybackSpeed = 0.4
                }):Play();
            end;

            u109 = 0.35;
            u108 = os.clock() + 0.35;
            showCard(u96);
            local v151 = ScreenGui;
            local HexMawBraam = Sounds:FindFirstChild("HexMawBraam");

            if HexMawBraam then
                if not v151 then
                    return;
                end;

                local v152 = HexMawBraam:Clone();
                v152.Volume = 1.6;
                v152.PlaybackSpeed = 0.85;
                v152.Parent = v151;
                v152:Play();
                Debris:AddItem(v152, v152.TimeLength / math.max(v152.PlaybackSpeed, 0.05) + 2);
            end;
        end;

        if not u104.Slow and Times.Slow <= workspace:GetServerTimeNow() then
            u104.Slow = true;
            local success2, result2 = pcall(v153);

            if not success2 then
                warn("[StarvedIntro] " .. "Slow" .. ": " .. tostring(result2));
            end;
        end;

        local function v154() -- Line: 783
            -- upvalues: TweenService (ref), ColorCorrectionEffect (ref), u101 (ref), u102 (ref)
            local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            TweenService:Create(ColorCorrectionEffect, TweenInfo_new_ret, {
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.new(1, 1, 1)
            }):Play();

            for _, v in ipairs(u101) do
                if v.Parent then
                    v.TimeScale = 1;
                end;
            end;

            if u102 and u102.Parent then
                TweenService:Create(u102, TweenInfo_new_ret, {
                    PlaybackSpeed = 1
                }):Play();
            end;
        end;

        if not u104.SlowEnd and Times.SlowEnd <= workspace:GetServerTimeNow() then
            u104.SlowEnd = true;
            local success2, result2 = pcall(v154);

            if not success2 then
                warn("[StarvedIntro] " .. "SlowEnd" .. ": " .. tostring(result2));
            end;
        end;

        local function v155() -- Line: 795
            -- upvalues: hideCard (ref), u96 (ref)
            hideCard(u96);
        end;

        if not u104.CardOut and Times.CardOut <= workspace:GetServerTimeNow() then
            u104.CardOut = true;
            local success2, result2 = pcall(v155);

            if not success2 then
                warn("[StarvedIntro] " .. "CardOut" .. ": " .. tostring(result2));
            end;
        end;

        local v156, v157, v158;

        if ServerTimeNow < Times.Fog then
            local v159 = (ServerTimeNow - At) / math.max(Times.Fog - At, 1);
            local math_clamp_ret = math.clamp(v159, 0, 1);
            v156 = Centre + (Vector3.new(5.2, 3.8, 16.5)):Lerp(Vector3.new(4.6, 3.6, 18), math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v157 = Centre + Vector3.new(0.07, 2.6, 26.1);
            v158 = 40;
        elseif ServerTimeNow < Times.Land then
            local v160 = (ServerTimeNow - Times.Fog) / math.max(Times.Land - Times.Fog, 0.5);
            local math_clamp_ret = math.clamp(v160, 0, 1);
            v156 = Centre + (Vector3.new(-12, 6.5, -9)):Lerp(Vector3.new(-15.5, 6.2, -5.5), math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v157 = Centre + Vector3.new(-44, 7.5, 12);

            if Times.Burst < ServerTimeNow and HumanoidRootPart then
                local v161 = (ServerTimeNow - Times.Burst) / math.max(Times.Land - Times.Burst, 0.1);
                local math_clamp_ret2 = math.clamp(v161, 0, 1);
                v157 = v157:Lerp(HumanoidRootPart.Position + Vector3.new(0, 3, 0), math.sin(3.141592653589793 * math_clamp_ret2) * 0.3);
            end;

            v158 = 52;
        else
            local Head2 = Boss:FindFirstChild("Head");
            local Home = u91.Home;
            v156 = Home.Position + Home.LookVector * 21 + Home.RightVector * 5 + Vector3.new(0, -1.5, 0);
            v157 = Head2 and Head2.Position + Vector3.new(0, -2, 0) or Home.Position + Vector3.new(0, 4, 0);
            v158 = 44;
        end;

        local CFrame_lookAt_ret = CFrame.lookAt(v156, v157);

        if Times.End <= ServerTimeNow then
            local v162 = stageCamera(result);

            if not u113 then
                u113 = workspace_CurrentCamera.CFrame;
                u114 = os.clock();
                hideCard(u96);
            end;

            local v163 = (os.clock() - u114) / 1;
            local math_clamp_ret = math.clamp(v163, 0, 1);
            local v164 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

            if v162 then
                workspace_CurrentCamera.CFrame = u113:Lerp(v162, v164);
            end;

            if v164 >= 1 then
                pcall(function() -- Line: 835
                    -- upvalues: RunService (ref)
                    RunService:UnbindFromRenderStep("StarvedIntroCamera");
                end);
                finish();
            end;

            return;
        end;

        local v165 = os.clock() >= u108 and 0 or u109 * ((u108 - os.clock()) / 0.6);
        local os_clock_ret = os.clock();
        local math_noise_ret = math.noise(os_clock_ret * 9, 0.3);
        local math_noise_ret2 = math.noise(os_clock_ret * 9, 4.1);
        local v166 = math.noise(os_clock_ret * 9, 8.7) * 0.5;
        workspace_CurrentCamera.CFrame = CFrame_lookAt_ret + Vector3.new(math_noise_ret, math_noise_ret2, v166) * v165;
        workspace_CurrentCamera.FieldOfView = v158;
        placeBubble(u95, Head);
    end);
end;

local Color3_fromRGB_ret6 = Color3.fromRGB(206, 198, 232);
local u167 = {
    Talk = {
        From = Vector3.new(4.9, 3.6, 17.4),
        To = Vector3.new(4.3, 3.4, 18.5),
        Look = Vector3.new(0.07, 2.5, 26.1),
        Fov = 36
    },
    Close = {
        From = Vector3.new(3.5, 3.2, 19.3),
        To = Vector3.new(3.1, 3.1, 20),
        Look = Vector3.new(0.2, 2.3, 25.8),
        Fov = 36
    },
    Wide = {
        From = Vector3.new(-4.6, 4.4, 15.2),
        To = Vector3.new(-3.9, 4.6, 16.4),
        Look = Vector3.new(0.4, 2.4, 24.6),
        Fov = 40
    }
};
local u168 = nil;
local u169 = setmetatable({}, {
    __mode = "k"
});

local function relinquishTrack(p170, p171) -- Line: 875
    -- upvalues: u169 (copy)
    if u169[p170] then
        return u169[p170];
    end;

    local v172;

    if p170 then
        v172 = p170:FindFirstChildOfClass("Humanoid");
    else
        v172 = p170;
    end;

    if v172 then
        v172 = v172:FindFirstChildOfClass("Animator");
    end;

    if not (v172 and p171) then
        return nil;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. tostring(p171);
    local v173 = v172:LoadAnimation(Animation);
    v173.Priority = Enum.AnimationPriority.Action2;
    v173.Looped = false;
    u169[p170] = v173;

    return v173;
end;

local function rapierParts(p174) -- Line: 893
    local v175 = {};

    for _, v in ipairs(p174 and p174:GetDescendants() or {}) do
        if v:IsA("BasePart") then
            table.insert(v175, v);
        end;
    end;

    return v175;
end;

local function setFade(p176, p177) -- Line: 903
    for _, v in ipairs(p176) do
        if v.Parent then
            v.LocalTransparencyModifier = p177;
        end;
    end;
end;

local function rotationBetween(p178, p179) -- Line: 911
    local v180 = p178:Dot(p179);
    local math_clamp_ret = math.clamp(v180, -1, 1);
    local v181 = p178:Cross(p179);

    if v181.Magnitude >= 0.00001 then
        return CFrame.fromAxisAngle(v181.Unit, (math.acos(math_clamp_ret)));
    end;

    if math_clamp_ret > 0 then
        return CFrame.identity;
    end;

    local v182 = math.abs(p178.X) < 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);

    return CFrame.fromAxisAngle(p178:Cross(v182).Unit, 3.141592653589793);
end;

local function bladeCopy(p183) -- Line: 924
    local v184 = p183:Clone();
    v184.Name = "MastersBlade";

    for _, descendant in ipairs(v184:GetDescendants()) do
        if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 1;
        end;
    end;

    return v184;
end;

local function wisps(p185, p186) -- Line: 941
    -- upvalues: emitter (copy), Color3_fromRGB_ret6 (copy)
    local v187 = emitter(p185, p186);
    v187.Color = ColorSequence.new(p186.Colour or Color3_fromRGB_ret6);

    return v187;
end;

function v9.StarvedFell(p188) -- Line: 947
    -- upvalues: relinquishTrack (copy), Lighting (copy), TweenService (copy), Debris (copy), Sounds (copy), emitter (copy)
    if type(p188) ~= "table" then
        return;
    end;

    if p188.Master then
        pcall(relinquishTrack, p188.Master, p188.Anim);
    end;

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "StarvedFellGrade";
    ColorCorrectionEffect.Saturation = -0.6;
    ColorCorrectionEffect.Contrast = 0.3;
    ColorCorrectionEffect.Brightness = 0.08;
    ColorCorrectionEffect.TintColor = Color3.fromRGB(220, 226, 240);
    ColorCorrectionEffect.Parent = Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Saturation = 0,
        Contrast = 0,
        Brightness = 0,
        TintColor = Color3.new(1, 1, 1)
    }):Play();
    Debris:AddItem(ColorCorrectionEffect, 2);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local StarvedCollapse = Sounds:FindFirstChild("StarvedCollapse");

    if StarvedCollapse and workspace_CurrentCamera then
        local v189 = StarvedCollapse:Clone();
        v189.Volume = 2.4;
        v189.PlaybackSpeed = 0.8;
        v189.Parent = workspace_CurrentCamera;
        v189:Play();
        Debris:AddItem(v189, v189.TimeLength / math.max(v189.PlaybackSpeed, 0.05) + 2);
    end;

    local v190 = p188.Boss and p188.Boss:FindFirstChild("HumanoidRootPart");

    if v190 then
        local Position = v190.Position;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Position;
        Attachment.Parent = workspace.Terrain;
        Debris:AddItem(Attachment, 5);
        Attachment.WorldCFrame = CFrame.lookAt(v190.Position, v190.Position + Vector3.new(0, 1, 0));
        emitter(Attachment, {
            From = 5,
            To = 14,
            Life = 2.4,
            Speed = 6,
            Spread = 80,
            Drag = 2,
            Alpha = 0.45,
            Burst = 30
        });
    end;
end;

function v9.StarvedOutro(p191) -- Line: 972
    -- upvalues: u168 (ref), LocalPlayer (copy), hideHud (copy), TweenService (copy), makeBubble (copy), rapierParts (copy), bladeCopy (copy), rotationBetween (copy), relinquishTrack (copy), restoreHud (copy), RunService (copy), sayLine (copy), GameSpeed (copy), Sounds (copy), Debris (copy), emitter (copy), Color3_fromRGB_ret6 (copy), u167 (copy), stageCamera (copy), placeBubble (copy)
    if u168 or type(p191) ~= "table" then
        return;
    end;

    local Master = p191.Master;
    local Times = p191.Times;
    local Lines = p191.Lines;

    if not (Master and (type(Times) == "table" and type(Lines) == "table")) then
        return;
    end;

    local u192 = {};
    u168 = u192;
    local Centre = p191.Centre;

    local function _(p193) -- Line: 983
        -- upvalues: Centre (copy)
        return Centre + p193;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local FieldOfView = workspace_CurrentCamera.FieldOfView;
    local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts");

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("ClientHandler", true);
    end;

    local success, result = pcall(require, PlayerScripts);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    if result and result.SetStageHold then
        pcall(result.SetStageHold, result, true);
    end;

    local u194 = hideHud();
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "StarvedOutro";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 38;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local u195 = {};

    for _, v in { true, false } do
        local Frame = Instance.new("Frame");
        Frame.BackgroundColor3 = Color3.new(0, 0, 0);
        Frame.BorderSizePixel = 0;
        Frame.AnchorPoint = Vector2.new(0, v and 0 or 1);
        Frame.Position = UDim2.fromScale(0, v and 0 or 1);
        Frame.Size = UDim2.fromScale(1, 0);
        Frame.Parent = ScreenGui;
        TweenService:Create(Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1, 0.11)
        }):Play();
        table.insert(u195, Frame);
    end;

    local u196 = makeBubble(ScreenGui);
    local Head = Master:FindFirstChild("Head");
    local Torso = Master:FindFirstChild("Torso");
    local u197 = Master:FindFirstChild("Right Arm");
    local v198 = Master:FindFirstChild("Impaling Rapier");
    local u199 = rapierParts(v198);
    local u200 = {};

    for _, descendant in ipairs(Master:GetDescendants()) do
        if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and (not (v198 and descendant:IsDescendantOf(v198)) and descendant.Name ~= "HumanoidRootPart") then
            table.insert(u200, descendant);
        end;
    end;

    local u201 = nil;
    local u202 = {};
    local u203 = nil;
    local u204 = nil;
    local v205 = nil;

    if v198 then
        local Main = v198:FindFirstChild("Main");
        local Blade = v198:FindFirstChild("Blade");

        if Main and Blade then
            u203 = Main.CFrame:VectorToObjectSpace((Blade.Position - Main.Position).Unit);
            local Hilt = v198:FindFirstChild("Hilt");
            v205 = Hilt and Main.CFrame:VectorToObjectSpace(Hilt.CFrame.LookVector) or nil;
            u201 = bladeCopy(v198);
            u201.Parent = Master.Parent;
            u202 = rapierParts(u201);
            u204 = u201:GetPivot():ToObjectSpace(u201:FindFirstChild("Main").CFrame);
        end;
    end;

    local u206 = nil;

    local function presentCFrame() -- Line: 1039
        -- upvalues: u197 (copy), u203 (ref), Master (copy), rotationBetween (ref), u204 (ref)
        if not (u197 and u203) then
            return nil;
        end;

        local v207 = u197.CFrame:PointToWorldSpace(Vector3.new(0, -1, 0));
        local HumanoidRootPart = Master:FindFirstChild("HumanoidRootPart");
        local v208 = HumanoidRootPart and HumanoidRootPart.CFrame.LookVector or Vector3.new(0, 0, -1);
        local Vector3_new_ret = Vector3.new(v208.X, 0, v208.Z);
        local Unit = (Vector3.new(0, 0.85, 0) + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, -1)) * 0.45).Unit;

        return CFrame.new(v207) * rotationBetween(u203, Unit) * u204:Inverse();
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { Master, workspace:FindFirstChild("Players") or Master, workspace:FindFirstChild("Enemies") or Master };
    local v209 = workspace:Raycast(Centre + Vector3.new(0.9, 0, 22.6) + Vector3.new(0, 8, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local u210 = v209 and v209.Position.Y or (Centre + Vector3.new(0.9, 0, 22.6)).Y - 1;
    local v211 = Centre + Vector3.new(0.9, 0, 22.6);
    local v212 = u210;
    local v213 = Master.Parent and Master.Parent.Parent;

    for _, v in ipairs(v213 and v213:GetDescendants() or {}) do
        if v:IsA("BasePart") and (v.Transparency < 1 and not (v:IsDescendantOf(Master) or u201 and v:IsDescendantOf(u201))) then
            local v214 = v.Position.Y + v.Size.Y / 2;

            if u210 < v214 and v214 < v212 + 0.6 then
                local v215 = v.CFrame:PointToObjectSpace((Vector3.new(v211.X, v.Position.Y, v211.Z)));

                if math.abs(v215.X) <= v.Size.X / 2 and math.abs(v215.Z) <= v.Size.Z / 2 then
                    u210 = v214;
                end;
            end;
        end;
    end;

    local u216 = {};

    if u201 then
        local Pivot = u201:GetPivot();

        for _, v in ipairs(u202) do
            if v.Transparency < 1 then
                local v217 = Pivot:ToObjectSpace(v.CFrame);
                local v218 = v.Size / 2;

                for _, v2 in { -1, 1 } do
                    local v219 = v2;

                    for _, v3 in { -1, 1 } do
                        local v220 = v3;

                        for _, v4 in { -1, 1 } do
                            local Vector3_new_ret = Vector3.new(v218.X * v219, v218.Y * v220, v218.Z * v4);
                            table.insert(u216, v217:PointToWorldSpace(Vector3_new_ret));
                        end;
                    end;
                end;
            end;
        end;
    end;

    local function onFloor(p221, p222) -- Line: 1092
        -- upvalues: u216 (copy), u210 (ref)
        local v223 = (1 / 0);

        for _, v in ipairs(u216) do
            local Y = p221:PointToWorldSpace(v).Y;
            v223 = math.min(v223, Y);
        end;

        if v223 == (1 / 0) then
            return p221;
        end;

        local v224 = u210 + 0.03 - v223;

        if p222 or v224 > 0 then
            return p221 + Vector3.new(0, v224, 0);
        end;

        return p221;
    end;

    local u225;

    if u201 and (u203 and v205) then
        local v226 = v205 - u203 * v205:Dot(u203);
        local v227 = v226.Magnitude > 0.01 and v226.Unit or Vector3.new(0, 1, 0);
        local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), u203, v227, u203:Cross(v227));
        local Unit = (Vector3.new(-0.96, 0, -0.28)).Unit;
        local CFrame_fromMatrix_ret2 = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit, Vector3.new(0, 1, 0), Unit:Cross(Vector3.new(0, 1, 0)));
        local Vector3_new_ret = Vector3.new((Centre + Vector3.new(0.9, 0, 22.6)).X, u210, (Centre + Vector3.new(0.9, 0, 22.6)).Z);
        u225 = onFloor(CFrame.new(Vector3_new_ret) * CFrame_fromMatrix_ret2 * CFrame_fromMatrix_ret:Inverse() * u204:Inverse(), true);
    else
        u225 = nil;
    end;

    local u228 = relinquishTrack(Master, p191.Anim);
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    local u229 = {};

    local function _(p230, p231, p232) -- Line: 1120
        -- upvalues: u229 (copy)
        if not u229[p230] and p231 <= workspace:GetServerTimeNow() then
            u229[p230] = true;
            local success2, result2 = pcall(p232);

            if not success2 then
                warn("[StarvedOutro] " .. p230 .. ": " .. tostring(result2));
            end;
        end;
    end;

    local u233 = {
        Phase = "Held"
    };
    local u234 = {};
    local u235 = false;
    local u236 = nil;
    local u237 = nil;

    local function u238() -- Line: 1133
        -- upvalues: u235 (ref), restoreHud (ref), u194 (copy), u195 (copy), TweenService (ref), u196 (copy), ScreenGui (copy), workspace_CurrentCamera (copy), FieldOfView (copy), result (copy), u168 (ref)
        if u235 then
            return;
        end;

        u235 = true;
        restoreHud(u194);

        for _, v in u195 do
            TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(1, 0)
            }):Play();
        end;

        if u196 then
            u196.Visible = false;
        end;

        task.delay(1, function() -- Line: 1145
            -- upvalues: ScreenGui (ref)
            ScreenGui:Destroy();
        end);
        workspace_CurrentCamera.FieldOfView = FieldOfView;

        if result and result.SetStageHold then
            pcall(result.SetStageHold, result, false);
        end;

        if result and result.RefreshStageCamera then
            pcall(result.RefreshStageCamera, result, 0.3);
        end;

        u168 = nil;
    end;

    local task_delay = task.delay;
    local v239 = Times.End - workspace:GetServerTimeNow();
    task_delay(math.max(v239, 0) + 1 + 6, function() -- Line: 1157
        -- upvalues: u168 (ref), u192 (copy), RunService (ref), u238 (copy)
        if u168 == u192 then
            pcall(function() -- Line: 1159
                -- upvalues: RunService (ref)
                RunService:UnbindFromRenderStep("StarvedOutroCamera");
            end);
            u238();
        end;
    end);

    local function shot(p240, p241) -- Line: 1163
        -- upvalues: Centre (copy)
        local From = p240.From;
        local To = p240.To;
        local math_clamp_ret = math.clamp(p241, 0, 1);

        return Centre + From:Lerp(To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), Centre + p240.Look, p240.Fov;
    end;

    RunService:BindToRenderStep("StarvedOutroCamera", Enum.RenderPriority.Last.Value + 10, function() -- Line: 1166
        -- upvalues: Times (copy), Lines (copy), sayLine (ref), u196 (copy), u229 (copy), u228 (copy), GameSpeed (ref), ScreenGui (copy), Sounds (ref), Debris (ref), Torso (copy), emitter (ref), Color3_fromRGB_ret6 (ref), u199 (copy), u233 (copy), u201 (ref), u206 (ref), TweenService (ref), Master (copy), u234 (copy), u225 (ref), u202 (ref), u200 (copy), presentCFrame (copy), onFloor (copy), u167 (ref), Centre (copy), stageCamera (ref), result (copy), u236 (ref), workspace_CurrentCamera (copy), u237 (ref), RunService (ref), u238 (copy), placeBubble (ref), Head (copy)
        local ServerTimeNow = workspace:GetServerTimeNow();
        local Anim = Times.Anim;

        for i, v in ipairs(Lines) do
            local v242 = "Line" .. i;

            local function v243() -- Line: 1170
                -- upvalues: sayLine (ref), u196 (ref), v (copy)
                sayLine(u196, v.Text);
            end;

            if not u229[v242] and v.At <= workspace:GetServerTimeNow() then
                u229[v242] = true;
                local success2, result2 = pcall(v243);

                if not success2 then
                    warn("[StarvedOutro] " .. v242 .. ": " .. tostring(result2));
                end;
            end;
        end;

        local function v244() -- Line: 1174
            -- upvalues: u196 (ref), u228 (ref)
            if u196 then
                u196.Visible = false;
            end;

            if u228 then
                u228:Play(0.25, 1, 1);
            end;
        end;

        if not u229.Anim and Anim <= workspace:GetServerTimeNow() then
            u229.Anim = true;
            local success2, result2 = pcall(v244);

            if not success2 then
                warn("[StarvedOutro] " .. "Anim" .. ": " .. tostring(result2));
            end;
        end;

        local v245 = Anim + GameSpeed.Time(0.55);

        local function v248() -- Line: 1182
            -- upvalues: ScreenGui (ref), Sounds (ref), Debris (ref)
            local v246 = ScreenGui;
            local HolyThump = Sounds:FindFirstChild("HolyThump");

            if HolyThump then
                if not v246 then
                    return;
                end;

                local v247 = HolyThump:Clone();
                v247.Volume = 0.8;
                v247.PlaybackSpeed = 0.6;
                v247.Parent = v246;
                v247:Play();
                Debris:AddItem(v247, v247.TimeLength / math.max(v247.PlaybackSpeed, 0.05) + 2);
            end;
        end;

        if not u229.Grip and v245 <= workspace:GetServerTimeNow() then
            u229.Grip = true;
            local success2, result2 = pcall(v248);

            if not success2 then
                warn("[StarvedOutro] " .. "Grip" .. ": " .. tostring(result2));
            end;
        end;

        local v249 = Anim + GameSpeed.Time(1.2);

        local function v256() -- Line: 1185
            -- upvalues: ScreenGui (ref), Sounds (ref), Debris (ref), Torso (ref), emitter (ref), Color3_fromRGB_ret6 (ref), u199 (ref), u233 (ref)
            local v250 = ScreenGui;
            local StarvedMistRise = Sounds:FindFirstChild("StarvedMistRise");

            if StarvedMistRise and v250 then
                local v251 = StarvedMistRise:Clone();
                v251.Volume = 1.8;
                v251.PlaybackSpeed = 1.1;
                v251.Parent = v250;
                v251:Play();
                Debris:AddItem(v251, v251.TimeLength / math.max(v251.PlaybackSpeed, 0.05) + 2);
            end;

            if Torso then
                local Position = Torso.Position;
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                Debris:AddItem(Attachment, 4);
                Attachment.WorldCFrame = CFrame.lookAt(Torso.Position, Torso.Position + Torso.CFrame.LookVector);
                local v252 = {
                    From = 1.5,
                    To = 6,
                    Life = 1.8,
                    Speed = 7,
                    Spread = 50,
                    Drag = 2,
                    Alpha = 0.3,
                    Burst = 26
                };
                emitter(Attachment, v252).Color = ColorSequence.new(v252.Colour or Color3_fromRGB_ret6);
            end;

            for _, v in ipairs(u199) do
                if v.Name == "Blade" then
                    local v253 = v;

                    for i = -2, 2 do
                        local v254 = v253.CFrame:PointToWorldSpace((Vector3.new(0, i * v253.Size.Y / 5, 0)));
                        local Attachment = Instance.new("Attachment");
                        Attachment.WorldPosition = v254;
                        Attachment.Parent = workspace.Terrain;
                        Debris:AddItem(Attachment, 4);
                        local v255 = {
                            From = 0.6,
                            To = 2.6,
                            Life = 1.4,
                            Speed = 1.5,
                            Spread = 180,
                            Drag = 1,
                            Alpha = 0.25,
                            Burst = 8,
                            Accel = Vector3.new(0, 1.2, 0)
                        };
                        emitter(Attachment, v255).Color = ColorSequence.new(v255.Colour or Color3_fromRGB_ret6);
                        local _ = i;
                    end;
                end;
            end;

            u233.Dissolving = os.clock();
        end;

        if not u229.Dissolve and v249 <= workspace:GetServerTimeNow() then
            u229.Dissolve = true;
            local success2, result2 = pcall(v256);

            if not success2 then
                warn("[StarvedOutro] " .. "Dissolve" .. ": " .. tostring(result2));
            end;
        end;

        local v257 = Anim + GameSpeed.Time(2.95);

        local function v262() -- Line: 1202
            -- upvalues: u201 (ref), u233 (ref), ScreenGui (ref), Sounds (ref), Debris (ref), u206 (ref), Color3_fromRGB_ret6 (ref), TweenService (ref), GameSpeed (ref), emitter (ref)
            if not u201 then
                return;
            end;

            u233.Phase = "Forming";
            local v258 = ScreenGui;
            local VeinShimmer = Sounds:FindFirstChild("VeinShimmer");

            if VeinShimmer and v258 then
                local v259 = VeinShimmer:Clone();
                v259.Volume = 1.2;
                v259.PlaybackSpeed = 1;
                v259.Parent = v258;
                v259:Play();
                Debris:AddItem(v259, v259.TimeLength / math.max(v259.PlaybackSpeed, 0.05) + 2);
            end;

            local Main = u201:FindFirstChild("Main");
            u206 = Instance.new("PointLight");
            u206.Color = Color3_fromRGB_ret6;
            u206.Range = 9;
            u206.Brightness = 0;
            u206.Shadows = false;
            u206.Parent = Main;
            TweenService:Create(u206, TweenInfo.new(GameSpeed.Time(0.5)), {
                Brightness = 2.2
            }):Play();
            local v260 = {
                From = 0.4,
                To = 1.8,
                Life = 1,
                Speed = 1,
                Spread = 180,
                Drag = 1,
                Alpha = 0.2,
                Burst = 18,
                Accel = Vector3.new(0, 1, 0),
                Light = 0.6
            };
            local v261 = emitter(Main, v260);
            v261.Color = ColorSequence.new(v260.Colour or Color3_fromRGB_ret6);
            v261.Rate = 6;
            u233.Glint = v261;
            u233.Forming = os.clock();
        end;

        if not u229.Reform and v257 <= workspace:GetServerTimeNow() then
            u229.Reform = true;
            local success2, result2 = pcall(v262);

            if not success2 then
                warn("[StarvedOutro] " .. "Reform" .. ": " .. tostring(result2));
            end;
        end;

        local v263 = Anim + GameSpeed.Time(3.91);

        local function v264() -- Line: 1221
            -- upvalues: u228 (ref)
            if u228 and u228.IsPlaying then
                u228:AdjustSpeed(0);
            end;
        end;

        if not u229.Freeze and v263 <= workspace:GetServerTimeNow() then
            u229.Freeze = true;
            local success2, result2 = pcall(v264);

            if not success2 then
                warn("[StarvedOutro] " .. "Freeze" .. ": " .. tostring(result2));
            end;
        end;

        local function v272() -- Line: 1226
            -- upvalues: u196 (ref), ScreenGui (ref), Sounds (ref), Debris (ref), Master (ref), emitter (ref), Color3_fromRGB_ret6 (ref), u234 (ref), u233 (ref)
            if u196 then
                u196.Visible = false;
            end;

            local v265 = ScreenGui;
            local WitchLightFade = Sounds:FindFirstChild("WitchLightFade");

            if WitchLightFade and v265 then
                local v266 = WitchLightFade:Clone();
                v266.Volume = 1.4;
                v266.PlaybackSpeed = 0.8;
                v266.Parent = v265;
                v266:Play();
                Debris:AddItem(v266, v266.TimeLength / math.max(v266.PlaybackSpeed, 0.05) + 2);
            end;

            local v267 = ScreenGui;
            local StolenSoulFade = Sounds:FindFirstChild("StolenSoulFade");

            if StolenSoulFade and v267 then
                local v268 = StolenSoulFade:Clone();
                v268.Volume = 0.9;
                v268.PlaybackSpeed = 0.9;
                v268.Parent = v267;
                v268:Play();
                Debris:AddItem(v268, v268.TimeLength / math.max(v268.PlaybackSpeed, 0.05) + 2);
            end;

            for _, v in ipairs({ "Torso", "Head", "Right Arm", "Left Arm", "Right Leg", "Left Leg" }) do
                local v269 = Master:FindFirstChild(v);

                if v269 then
                    local Attachment = Instance.new("Attachment");
                    Attachment.Parent = v269;
                    local v270 = {
                        From = 1,
                        To = 3.5,
                        Life = 2.2,
                        Speed = 1.2,
                        Spread = 180,
                        Drag = 0.8,
                        Alpha = 0.3,
                        Rate = 0,
                        Accel = Vector3.new(0, 2.4, 0),
                        Light = 0.35
                    };
                    local v271 = emitter(Attachment, v270);
                    v271.Color = ColorSequence.new(v270.Colour or Color3_fromRGB_ret6);
                    v271.Rate = v == "Torso" and 34 or 16;
                    table.insert(u234, v271);
                end;
            end;

            u233.Fading = os.clock();
        end;

        if not u229.Fade and Times.Fade <= workspace:GetServerTimeNow() then
            u229.Fade = true;
            local success2, result2 = pcall(v272);

            if not success2 then
                warn("[StarvedOutro] " .. "Fade" .. ": " .. tostring(result2));
            end;
        end;

        local v273 = Times.Drop - GameSpeed.Time(0.3);

        local function v274() -- Line: 1244
            -- upvalues: u234 (ref)
            for _, v in ipairs(u234) do
                v.Rate = 0;
                v:Emit(10);
            end;
        end;

        if not u229.FadeEnd and v273 <= workspace:GetServerTimeNow() then
            u229.FadeEnd = true;
            local success2, result2 = pcall(v274);

            if not success2 then
                warn("[StarvedOutro] " .. "FadeEnd" .. ": " .. tostring(result2));
            end;
        end;

        local function v275() -- Line: 1250
            -- upvalues: u201 (ref), u225 (ref), u233 (ref)
            if not (u201 and u225) then
                return;
            end;

            u233.Phase = "Dropping";
            u233.From = u201:GetPivot();
            u233.At = os.clock();
        end;

        if not u229.Drop and Times.Drop <= workspace:GetServerTimeNow() then
            u229.Drop = true;
            local success2, result2 = pcall(v275);

            if not success2 then
                warn("[StarvedOutro] " .. "Drop" .. ": " .. tostring(result2));
            end;
        end;

        if u233.Dissolving then
            local v276 = (os.clock() - u233.Dissolving) / GameSpeed.Time(0.55);
            local math_clamp_ret = math.clamp(v276, 0, 1);
            local v277 = math_clamp_ret * math_clamp_ret;

            for _, v in ipairs(u199) do
                if v.Parent then
                    v.LocalTransparencyModifier = v277;
                end;
            end;
        end;

        if u233.Forming then
            local v278 = (os.clock() - u233.Forming) / GameSpeed.Time(0.5);
            local math_clamp_ret = math.clamp(v278, 0, 1);
            local v279 = (1 - math_clamp_ret) ^ 2;

            for _, v in ipairs(u202) do
                if v.Parent then
                    v.LocalTransparencyModifier = v279;
                end;
            end;
        end;

        if u233.Fading then
            local v280 = (os.clock() - u233.Fading) / GameSpeed.Time(2.2);
            local math_clamp_ret = math.clamp(v280, 0, 1);
            local v281 = 1 - math.cos(math_clamp_ret * 3.141592653589793 / 2);

            for _, v in ipairs(u200) do
                if v.Parent then
                    v.LocalTransparencyModifier = v281;
                end;
            end;
        end;

        if u201 and u233.Phase == "Forming" then
            local v282 = presentCFrame();

            if v282 then
                u201:PivotTo(v282);
            end;
        elseif u201 and u233.Phase == "Dropping" then
            local v283 = (os.clock() - u233.At) / GameSpeed.Time(0.8);
            local math_clamp_ret = math.clamp(v283, 0, 1);
            local v284 = math.sin(3.141592653589793 * math_clamp_ret) * 0.6;
            u201:PivotTo((onFloor(u233.From:Lerp(u225, 1 - (1 - math_clamp_ret) ^ 3) + Vector3.new(0, v284, 0), false)));

            if math_clamp_ret >= 1 then
                u233.Phase = "Rest";
                u201:PivotTo(u225);
                local v285 = ScreenGui;
                local HolyThump = Sounds:FindFirstChild("HolyThump");

                if HolyThump and v285 then
                    local v286 = HolyThump:Clone();
                    v286.Volume = 1.2;
                    v286.PlaybackSpeed = 0.8;
                    v286.Parent = v285;
                    v286:Play();
                    Debris:AddItem(v286, v286.TimeLength / math.max(v286.PlaybackSpeed, 0.05) + 2);
                end;

                local v287 = ScreenGui;
                local ManaChime = Sounds:FindFirstChild("ManaChime");

                if ManaChime and v287 then
                    local v288 = ManaChime:Clone();
                    v288.Volume = 0.8;
                    v288.PlaybackSpeed = 0.85;
                    v288.Parent = v287;
                    v288:Play();
                    Debris:AddItem(v288, v288.TimeLength / math.max(v288.PlaybackSpeed, 0.05) + 2);
                end;

                if u206 then
                    TweenService:Create(u206, TweenInfo.new(0.6), {
                        Brightness = 1.4,
                        Range = 7
                    }):Play();
                end;
            end;
        end;

        local v289, v290, v291;

        if ServerTimeNow < Anim + GameSpeed.Time(0.4) then
            local Talk = u167.Talk;
            local v292 = (ServerTimeNow - Times.Start) / math.max(Anim - Times.Start, 1);
            local From = Talk.From;
            local To = Talk.To;
            local math_clamp_ret = math.clamp(v292, 0, 1);
            v289 = Centre + From:Lerp(To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v290 = Centre + Talk.Look;
            v291 = Talk.Fov;
        elseif ServerTimeNow < Anim + GameSpeed.Time(2.3) then
            local Close = u167.Close;
            local v293 = (ServerTimeNow - Anim) / GameSpeed.Time(2.3);
            local From = Close.From;
            local To = Close.To;
            local math_clamp_ret = math.clamp(v293, 0, 1);
            v289 = Centre + From:Lerp(To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v290 = Centre + Close.Look;
            v291 = Close.Fov;
        elseif ServerTimeNow < Times.Drop then
            local Wide = u167.Wide;
            local v294 = ServerTimeNow - Anim - GameSpeed.Time(2.3);
            local v295 = Times.Drop - Anim - GameSpeed.Time(2.3);
            local v296 = v294 / math.max(v295, 1);
            local From = Wide.From;
            local To = Wide.To;
            local math_clamp_ret = math.clamp(v296, 0, 1);
            v289 = Centre + From:Lerp(To, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v290 = Centre + Wide.Look;
            v291 = Wide.Fov;
        else
            local v297 = u225 and u225.Position or Centre + Vector3.new(0.9, 0, 22.6);
            local v298 = (ServerTimeNow - Times.Drop) / math.max(Times.End - Times.Drop, 0.5);
            local math_clamp_ret = math.clamp(v298, 0, 1);
            local v299 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            v289 = Centre + u167.Wide.To + Vector3.new(0.4 * v299, -0.5 * v299, 0.9 * v299);
            local v300 = Centre + u167.Wide.Look;
            local math_clamp_ret2 = math.clamp(v299 * 2.2, 0, 1);
            v290 = v300:Lerp(v297 + Vector3.new(0, 0.4, 0), math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            v291 = u167.Wide.Fov - 4 * v299;
        end;

        local CFrame_lookAt_ret = CFrame.lookAt(v289, v290);

        if Times.End > ServerTimeNow then
            workspace_CurrentCamera.CFrame = CFrame_lookAt_ret;
            workspace_CurrentCamera.FieldOfView = v291;
            placeBubble(u196, Head);

            return;
        end;

        local v301 = stageCamera(result);

        if not u236 then
            u236 = workspace_CurrentCamera.CFrame;
            u237 = os.clock();
        end;

        local v302 = (os.clock() - u237) / 1;
        local math_clamp_ret = math.clamp(v302, 0, 1);
        local v303 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

        if v301 then
            workspace_CurrentCamera.CFrame = u236:Lerp(v301, v303);
        end;

        if v303 >= 1 then
            pcall(function() -- Line: 1317
                -- upvalues: RunService (ref)
                RunService:UnbindFromRenderStep("StarvedOutroCamera");
            end);
            u238();
        end;
    end);
end;

function v9.StarvedCard(p304) -- Line: 1328
    -- upvalues: LocalPlayer (copy), makeCard (copy), showCard (copy), Sounds (copy), Debris (copy), hideCard (copy)
    local v305 = type(p304) == "table" and (p304.Title or "Hunger Satiated") or "Hunger Satiated";
    local v306 = type(p304) == "table" and (tonumber(p304.Hold) or 2.8) or 2.8;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "StarvedCard";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 60;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local v307 = makeCard(ScreenGui, v305);
    v307.Card.Position = UDim2.fromScale(0.5, 0.46);
    showCard(v307);
    local VictorySting = Sounds:FindFirstChild("VictorySting");

    if VictorySting and ScreenGui then
        local v308 = VictorySting:Clone();
        v308.Volume = 1;
        v308.PlaybackSpeed = 1;
        v308.Parent = ScreenGui;
        v308:Play();
        Debris:AddItem(v308, v308.TimeLength / math.max(v308.PlaybackSpeed, 0.05) + 2);
    end;

    task.wait(v306);
    hideCard(v307);
    Debris:AddItem(ScreenGui, 0.6);
end;

return v9;
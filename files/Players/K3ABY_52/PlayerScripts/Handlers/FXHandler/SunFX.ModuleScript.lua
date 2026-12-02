-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local SoundService = game:GetService("SoundService");
local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(178, 124, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(214, 196, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(246, 236, 255);
Color3.fromRGB(150, 96, 230);
local Color3_fromRGB_ret4 = Color3.fromRGB(238, 230, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(250, 244, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 230, 200);
local v1 = {};

local function client() -- Line: 27
    return require(script.Parent.Parent.ClientHandler);
end;

local function kit(p2) -- Line: 31
    -- upvalues: FX (copy)
    for _, v in { "Sun", "Under", "Gloom" } do
        local v3 = FX:FindFirstChild(v);

        if v3 then
            v3 = v3:FindFirstChild(p2);
        end;

        if v3 and not v3:IsA("Folder") then
            return v3;
        end;
    end;

    return nil;
end;

local function soundOf(p4) -- Line: 42
    -- upvalues: FX (copy)
    local Sun = FX:FindFirstChild("Sun");

    if Sun then
        Sun = Sun:FindFirstChild("Sounds");
    end;

    if Sun then
        Sun = Sun:FindFirstChild(p4);
    end;

    return Sun;
end;

local function rootOf(p5) -- Line: 48
    if p5 then
        p5 = p5:FindFirstChild("HumanoidRootPart");
    end;

    return p5;
end;

local function posOf(p6) -- Line: 52
    if typeof(p6) == "Vector3" then
        return p6;
    end;

    if p6 and p6:IsA("Attachment") then
        return p6.WorldPosition;
    end;

    if p6 then
        p6 = p6.Position;
    end;

    return p6;
end;

local function speedFactor() -- Line: 62
    -- upvalues: GameSpeed (copy)
    local v7 = GameSpeed.Time(1);

    return 1 / math.max(v7, 0.01);
end;

local function point(p8, p9) -- Line: 66
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p8;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p9 or 3) + 0.5);

    return Attachment;
end;

local function towardCamera(p10, p11) -- Line: 74
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return p10;
    end;

    local v12 = (workspace_CurrentCamera.CFrame.Position - p10) * Vector3.new(1, 0, 1);

    if v12.Magnitude < 0.01 then
        return p10;
    end;

    return p10 + v12.Unit * p11;
end;

local function scaled(p13, p14) -- Line: 86
    local v15 = {};

    for _, v in ipairs(p13.Keypoints) do
        table.insert(v15, NumberSequenceKeypoint.new(v.Time, v.Value * p14, v.Envelope * p14));
    end;

    return NumberSequence.new(v15);
end;

local function fire(p16, p17, p18) -- Line: 94
    -- upvalues: kit (copy), GameSpeed (copy), scaled (copy)
    local v19 = kit(p16);

    if not (v19 and (p17 and (p17.Parent and v19:IsA("ParticleEmitter")))) then
        return nil;
    end;

    local v20 = p18 or {};
    local u21 = v19:Clone();
    local v22 = GameSpeed.Time(1);
    local v23 = 1 / math.max(v22, 0.01);

    if v20.Scale then
        u21.Size = scaled(u21.Size, v20.Scale);
    end;

    if v20.Life then
        u21.Lifetime = NumberRange.new(GameSpeed.Time(v20.Life));
    else
        u21.Lifetime = NumberRange.new(GameSpeed.Time(u21.Lifetime.Min), GameSpeed.Time(u21.Lifetime.Max));
    end;

    local v24 = v20.Velocity or v20.Speed;

    if v24 then
        u21.Speed = NumberRange.new(v24[1] * v23, v24[2] * v23);
    else
        u21.Speed = NumberRange.new(u21.Speed.Min * v23, u21.Speed.Max * v23);
    end;

    u21.Acceleration = u21.Acceleration * v23 * v23;

    if v20.Colour then
        u21.Color = ColorSequence.new(v20.Colour);
    end;

    if v20.Spread then
        u21.SpreadAngle = Vector2.new(v20.Spread, v20.Spread);
    end;

    if v20.Direction then
        u21.EmissionDirection = v20.Direction;
    end;

    if v20.Shape then
        u21.Shape = v20.Shape;
        u21.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
        u21.ShapeInOut = v20.ShapeInOut or Enum.ParticleEmitterShapeInOut.Outward;
    end;

    if v20.ZOffset then
        u21.ZOffset = v20.ZOffset;
    end;

    u21:SetAttribute("SpeedScaled", true);
    u21.Parent = p17;
    local Max = u21.Lifetime.Max;

    if v20.Rate then
        u21.Rate = v20.Rate * v23;
        u21.Enabled = true;

        if v20.For then
            GameSpeed.Delay(v20.For, function() -- Line: 141
                -- upvalues: u21 (copy)
                u21.Enabled = false;
            end);
            game.Debris:AddItem(u21, GameSpeed.Time(v20.For) + Max + 0.5);

            return u21;
        end;
    else
        u21.Enabled = false;
        u21:Emit(v20.Count or 1);
        game.Debris:AddItem(u21, Max + 0.5);
    end;

    return u21;
end;

local function light(p25, p26, p27, p28, u29, p30) -- Line: 154
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if not (p25 and p25.Parent) then
        return nil;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = p26;
    PointLight.Range = p28;
    PointLight.Shadows = false;
    PointLight.Parent = p25;

    if not p30 or p30 <= 0 then
        PointLight.Brightness = p27;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(u29 or 0.5), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(u29 or 0.5) + 0.1);

        return PointLight;
    end;

    PointLight.Brightness = 0;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p30), {
        Brightness = p27
    }):Play();
    GameSpeed.Delay(p30, function() -- Line: 166
        -- upvalues: TweenService (ref), PointLight (copy), GameSpeed (ref), u29 (copy)
        TweenService:Create(PointLight, GameSpeed.TweenInfo(u29 or 0.5), {
            Brightness = 0
        }):Play();
    end);
    game.Debris:AddItem(PointLight, GameSpeed.Time(p30 + (u29 or 0.5)) + 0.1);

    return PointLight;
end;

local function flat(p31, p32) -- Line: 178
    -- upvalues: FX (copy), GameSpeed (copy), SoundService (copy)
    local Sun = FX:FindFirstChild("Sun");

    if Sun then
        Sun = Sun:FindFirstChild("Sounds");
    end;

    if Sun then
        Sun = Sun:FindFirstChild(p31);
    end;

    if not Sun then
        return;
    end;

    local u33 = Sun:Clone();
    local v34 = Sun:GetAttribute("Lead") or 0;
    local u35 = GameSpeed.Time(p32 or 0) - v34;
    task.delay(math.max(0, u35), function() -- Line: 186
        -- upvalues: u33 (copy), u35 (copy), SoundService (ref)
        u33.TimePosition = math.max(0, -u35);
        u33.Parent = SoundService;
        u33:Play();
        game.Debris:AddItem(u33, (math.max(3, u33.TimeLength / u33.PlaybackSpeed + 0.5)));
    end);
end;

local function shake(p36, p37, p38) -- Line: 194
    -- upvalues: GameSpeed (copy)
    if p36.CameraShake then
        p36:CameraShake(p37, GameSpeed.Time(p38));
    end;
end;

local function heroes() -- Line: 200
    local Players2 = workspace:FindFirstChild("Players");
    local v39 = {};

    for _, v in ipairs(Players2 and Players2:GetChildren() or {}) do
        if v:IsA("Model") then
            local v40;

            if v then
                v40 = v:FindFirstChild("HumanoidRootPart");
            else
                v40 = v;
            end;

            if v40 and not v:GetAttribute("Dead") then
                table.insert(v39, v);
            end;
        end;
    end;

    return v39;
end;

local function vignette(p41, p42, p43, u44) -- Line: 211
    -- upvalues: Players (copy), kit (copy), TweenService (copy), GameSpeed (copy)
    local v45 = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
    local v46 = kit("DarkVignette");

    if not (v45 and v46) then
        return nil;
    end;

    local v47 = v46:Clone();
    v47.Name = "SunVignette";
    v47.Parent = v45;
    local Shade = v47:FindFirstChild("Shade");

    if not Shade then
        v47:Destroy();

        return nil;
    end;

    Shade.ImageColor3 = Color3.fromRGB(16, 6, 30);
    Shade.ImageTransparency = 1;
    TweenService:Create(Shade, GameSpeed.TweenInfo(p42), {
        ImageTransparency = 1 - p41
    }):Play();

    if p43 then
        GameSpeed.Delay(p42 + p43, function() -- Line: 229
            -- upvalues: TweenService (ref), Shade (copy), GameSpeed (ref), u44 (copy)
            TweenService:Create(Shade, GameSpeed.TweenInfo(u44), {
                ImageTransparency = 1
            }):Play();
        end);
        game.Debris:AddItem(v47, GameSpeed.Time(p42 + p43 + u44) + 0.2);
    end;

    return v47;
end;

local function dropThread(p48, p49) -- Line: 237
    local SunThreads = p48.SunThreads;
    local v50;

    if SunThreads then
        v50 = SunThreads[p49];
    else
        v50 = SunThreads;
    end;

    if not v50 then
        return;
    end;

    SunThreads[p49] = nil;

    for _, v in v50 do
        if v.Parent then
            v:Destroy();
        end;
    end;
end;

local function thread(p51, p52, p53, p54) -- Line: 251
    -- upvalues: kit (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v55 = kit("ChainBeam");

    if not (v55 and p52) then
        return;
    end;

    local SunThreads = p51.SunThreads;
    local v56;

    if SunThreads then
        v56 = SunThreads[p53];
    else
        v56 = SunThreads;
    end;

    if v56 then
        SunThreads[p53] = nil;

        for _, v in v56 do
            if v.Parent then
                v:Destroy();
            end;
        end;
    end;

    p51.SunThreads = p51.SunThreads or {};
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "SunThread" .. p53;
    Attachment.Parent = p52;
    Attachment.WorldPosition = p52.Position + (p54 - p52.Position).Unit * 6.8;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "SunThreadEnd" .. p53;
    Attachment2.WorldPosition = p54;
    Attachment2.Parent = workspace.Terrain;
    local v57 = v55:Clone();
    v57.Name = "SunThreadBeam" .. p53;
    v57.Attachment0 = Attachment;
    v57.Attachment1 = Attachment2;
    v57.Width0 = 1.1;
    v57.Width1 = 0.8;
    v57.LightEmission = 1;
    v57.Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret2);
    v57.Transparency = NumberSequence.new(0.15);
    v57.Parent = workspace.Terrain;
    p51.SunThreads[p53] = { v57, Attachment, Attachment2 };
end;

local function refit(p58) -- Line: 279
    task.delay(p58 or 0.1, function() -- Line: 280
        local ClientHandler = require(script.Parent.Parent.ClientHandler);

        if ClientHandler.RefreshStageCamera then
            pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.8);
        end;
    end);
end;

local function T(p59) -- Line: 288
    -- upvalues: GameSpeed (copy)
    return GameSpeed.Time(p59);
end;

local function after(p60, p61) -- Line: 292
    -- upvalues: GameSpeed (copy)
    return task.delay(GameSpeed.Time(p60), p61);
end;

local function tween(p62, p63, p64, p65, p66) -- Line: 296
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local v67 = TweenService:Create(p62, TweenInfo.new(GameSpeed.Time(p63), p65 or Enum.EasingStyle.Quad, p66 or Enum.EasingDirection.Out), p64);
    v67:Play();

    return v67;
end;

local function facing(p68, p69) -- Line: 302
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return p68;
    end;

    local v70 = workspace_CurrentCamera.CFrame.Position - p68;

    if v70.Magnitude < 0.01 then
        return p68;
    end;

    return p68 + v70.Unit * p69;
end;

local function orbRadius(p71) -- Line: 314
    if p71 then
        p71 = p71:FindFirstChild("Orb", true);
    end;

    return p71 and p71.Size.X / 2 or 7.4;
end;

local function seq(p72, p73) -- Line: 319
    if typeof(p72) == "number" then
        return NumberSequence.new(p72, p73 or p72);
    end;

    local v74 = {};

    for _, v in ipairs(p72) do
        table.insert(v74, NumberSequenceKeypoint.new(v[1], v[2]));
    end;

    return NumberSequence.new(v74);
end;

local function colours(p75, p76) -- Line: 330
    if typeof(p75) == "ColorSequence" then
        return p75;
    end;

    return ColorSequence.new(p75, p76 or p75);
end;

local function emitter(p77, p78) -- Line: 337
    -- upvalues: GameSpeed (copy), seq (copy), T (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter");
    local v79 = GameSpeed.Time(1);
    local v80 = 1 / math.max(v79, 0.01);
    ParticleEmitter.Texture = p78.Texture or "rbxassetid://115611917705787";
    ParticleEmitter.LightEmission = p78.Emission or 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Brightness = p78.Brightness or 1;
    local v81 = p78.Colour or Color3.new(1, 1, 1);
    local ColourEnd = p78.ColourEnd;

    if typeof(v81) ~= "ColorSequence" then
        v81 = ColorSequence.new(v81, ColourEnd or v81);
    end;

    ParticleEmitter.Color = v81;
    ParticleEmitter.Size = p78.Size or NumberSequence.new(1, 1);
    ParticleEmitter.Transparency = p78.Fade or seq({ { 0, 0 }, { 1, 1 } });
    local v82 = p78.Life or { 1, 1 };
    ParticleEmitter.Lifetime = NumberRange.new(GameSpeed.Time(v82[1]), T(v82[2] or v82[1]));
    local v83 = p78.Speed or { 0.01, 0.01 };
    ParticleEmitter.Speed = NumberRange.new(v83[1] * v80, (v83[2] or v83[1]) * v80);
    local v84 = p78.Rotation or { 0, 0 };
    ParticleEmitter.Rotation = NumberRange.new(v84[1], v84[2] or v84[1]);
    local v85 = p78.Spin or { 0, 0 };
    ParticleEmitter.RotSpeed = NumberRange.new(v85[1] * v80, (v85[2] or v85[1]) * v80);
    ParticleEmitter.SpreadAngle = Vector2.new(p78.Spread or 0, p78.Spread or 0);
    ParticleEmitter.EmissionDirection = p78.Direction or Enum.NormalId.Top;
    ParticleEmitter.Orientation = p78.Orientation or Enum.ParticleOrientation.FacingCamera;
    ParticleEmitter.ZOffset = p78.ZOffset or 0;
    ParticleEmitter.LockedToPart = p78.Locked or false;
    ParticleEmitter.Drag = (p78.Drag or 0) * v80;
    ParticleEmitter.Acceleration = (p78.Accel or Vector3.new(0, 0, 0)) * v80 * v80;

    if p78.Squash then
        ParticleEmitter.Squash = p78.Squash;
    end;

    if p78.Shape then
        ParticleEmitter.Shape = p78.Shape;
        ParticleEmitter.ShapeStyle = p78.ShapeStyle or Enum.ParticleEmitterShapeStyle.Surface;
        ParticleEmitter.ShapeInOut = p78.ShapeInOut or Enum.ParticleEmitterShapeInOut.Outward;
    end;

    ParticleEmitter.Rate = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter:SetAttribute("SpeedScaled", true);
    ParticleEmitter.Parent = p77;

    return ParticleEmitter;
end;

local function burst(p86, p87, p88) -- Line: 377
    -- upvalues: emitter (copy)
    local v89 = emitter(p86, p87);
    v89:Emit(p88 or 1);
    game.Debris:AddItem(v89, v89.Lifetime.Max + 0.5);

    return v89;
end;

local function stream(p90, p91, p92, p93) -- Line: 384
    -- upvalues: emitter (copy), GameSpeed (copy)
    local u94 = emitter(p90, p91);
    local v95 = GameSpeed.Time(1);
    u94.Rate = p92 * (1 / math.max(v95, 0.01));
    u94.Enabled = true;

    if p93 then
        task.delay(GameSpeed.Time(p93), function() -- Line: 389
            -- upvalues: u94 (copy)
            u94.Enabled = false;
        end);
        game.Debris:AddItem(u94, GameSpeed.Time(p93) + u94.Lifetime.Max + 0.5);
    end;

    return u94;
end;

local function shell(p96, p97, p98) -- Line: 397
    -- upvalues: GameSpeed (copy)
    local Part = Instance.new("Part");
    Part.Name = "SunShell";
    Part.Shape = Enum.PartType.Ball;
    Part.Size = Vector3.new(1, 1, 1) * p97 * 2;
    Part.CFrame = CFrame.new(p96);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Parent = workspace.Terrain;
    game.Debris:AddItem(Part, GameSpeed.Time(p98 or 3) + 0.5);

    return Part;
end;

local function groundUnder(p99) -- Line: 414
    -- upvalues: heroes (copy)
    local v100 = heroes();
    local v101 = p99.Y - 22;

    if #v100 > 0 then
        local v102 = 0;

        for _, v in ipairs(v100) do
            local v103;

            if v then
                v103 = v:FindFirstChild("HumanoidRootPart");
            else
                v103 = v;
            end;

            v102 = v102 + (v103.Position.Y - 3);
        end;

        v101 = v102 / #v100;
    end;

    return Vector3.new(p99.X, v101 + 0.3, p99.Z);
end;

local function grade() -- Line: 427
    -- upvalues: Lighting (copy)
    local SunGrade = Lighting:FindFirstChild("SunGrade");

    if not SunGrade then
        SunGrade = Instance.new("ColorCorrectionEffect");
        SunGrade.Name = "SunGrade";
        SunGrade.Parent = Lighting;
    end;

    return SunGrade;
end;

local function epoch(p104) -- Line: 437
    local v105 = (p104:GetAttribute("Epoch") or 0) + 1;
    p104:SetAttribute("Epoch", v105);

    return v105;
end;

local function gradeTo(p106, p107, p108) -- Line: 443
    -- upvalues: Lighting (copy), TweenService (copy), GameSpeed (copy)
    local SunGrade = Lighting:FindFirstChild("SunGrade");

    if not SunGrade then
        SunGrade = Instance.new("ColorCorrectionEffect");
        SunGrade.Name = "SunGrade";
        SunGrade.Parent = Lighting;
    end;

    SunGrade:SetAttribute("Epoch", (SunGrade:GetAttribute("Epoch") or 0) + 1);
    local v109 = p108 or Enum.EasingStyle.Quad;
    local v110 = TweenService:Create(SunGrade, TweenInfo.new(GameSpeed.Time(p107), v109 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p106);
    v110:Play();

    return v110;
end;

local function gradeClear(u111, p112) -- Line: 449
    -- upvalues: Lighting (copy), TweenService (copy), GameSpeed (copy)
    local function v115() -- Line: 450
        -- upvalues: Lighting (ref), u111 (copy), TweenService (ref), GameSpeed (ref)
        local SunGrade = Lighting:FindFirstChild("SunGrade");

        if not SunGrade then
            return;
        end;

        local u113 = (SunGrade:GetAttribute("Epoch") or 0) + 1;
        SunGrade:SetAttribute("Epoch", u113);
        local v114 = {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.new(1, 1, 1)
        };
        local Sine = Enum.EasingStyle.Sine;
        TweenService:Create(SunGrade, TweenInfo.new(GameSpeed.Time(u111), Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v114):Play();
        task.delay(GameSpeed.Time(u111 + 0.05), function() -- Line: 457
            -- upvalues: SunGrade (copy), u113 (copy)
            if SunGrade.Parent and SunGrade:GetAttribute("Epoch") == u113 then
                SunGrade:Destroy();
            end;
        end);
    end;

    task.delay(GameSpeed.Time(p112 or 0), v115);
end;

local function blackDisc(p116, p117, p118, p119, u120) -- Line: 465
    -- upvalues: Color3_fromRGB_ret2 (copy), TweenService (copy), GameSpeed (copy)
    local Part = Instance.new("Part");
    Part.Name = "SunEclipse";
    Part.Shape = Enum.PartType.Ball;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3.new(0, 0, 0);
    Part.Size = Vector3.new(1, 1, 1) * p117 * 2;
    Part.CFrame = CFrame.new(p116);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = workspace.Terrain;
    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = Part;
    Highlight.FillTransparency = 1;
    Highlight.OutlineColor = Color3_fromRGB_ret2;
    Highlight.OutlineTransparency = 0;
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
    Highlight.Parent = Part;
    local v121 = {
        Size = Vector3.new(1, 1, 1) * p117 * 2 * p118
    };
    TweenService:Create(Part, TweenInfo.new(GameSpeed.Time(0.15), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v121):Play();

    local function v122() -- Line: 487
        -- upvalues: Part (copy), u120 (copy), TweenService (ref), GameSpeed (ref), Highlight (copy)
        TweenService:Create(Part, TweenInfo.new(GameSpeed.Time(u120), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1
        }):Play();
        TweenService:Create(Highlight, TweenInfo.new(GameSpeed.Time(u120), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            OutlineTransparency = 1
        }):Play();
    end;

    task.delay(GameSpeed.Time(p119), v122);
    game.Debris:AddItem(Part, GameSpeed.Time(p119 + u120) + 0.2);

    return Part;
end;

local function cross(p123) -- Line: 495
    -- upvalues: seq (copy)
    return seq({
        { 0, 1 },
        { 0.25, p123 },
        { 0.75, p123 },
        { 1, 1 }
    });
end;

local function hideOrb(p124, p125) -- Line: 499
    for _, descendant in ipairs(p124:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name == "Orb" or descendant.Name == "Seams") then
            descendant.LocalTransparencyModifier = p125 and 1 or 0;
        end;
    end;
end;

local function stopBuild(p126, p127) -- Line: 507
    -- upvalues: TweenService (copy), GameSpeed (copy), T (copy), Lighting (copy)
    local SunBuild = p126.SunBuild;
    p126.SunBuild = nil;

    if not SunBuild then
        return;
    end;

    SunBuild.Live = false;

    if SunBuild.Conn then
        SunBuild.Conn:Disconnect();
    end;

    for _, v in ipairs(SunBuild.Things or {}) do
        if typeof(v) == "Instance" and v.Parent then
            if v:IsA("ParticleEmitter") then
                v.Enabled = false;
                game.Debris:AddItem(v, 1);
            elseif v:IsA("ScreenGui") then
                local Shade = v:FindFirstChild("Shade");

                if Shade then
                    TweenService:Create(Shade, TweenInfo.new(GameSpeed.Time(0.3), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        ImageTransparency = 1
                    }):Play();
                end;

                game.Debris:AddItem(v, T(0.35));
            else
                v:Destroy();
            end;
        end;
    end;

    if SunBuild.Graded and not p127 then
        local u128 = 0.4;

        local function v131() -- Line: 450
            -- upvalues: Lighting (ref), u128 (copy), TweenService (ref), GameSpeed (ref)
            local SunGrade = Lighting:FindFirstChild("SunGrade");

            if not SunGrade then
                return;
            end;

            local u129 = (SunGrade:GetAttribute("Epoch") or 0) + 1;
            SunGrade:SetAttribute("Epoch", u129);
            local v130 = {
                Brightness = 0,
                Contrast = 0,
                Saturation = 0,
                TintColor = Color3.new(1, 1, 1)
            };
            local Sine = Enum.EasingStyle.Sine;
            TweenService:Create(SunGrade, TweenInfo.new(GameSpeed.Time(u128), Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v130):Play();
            task.delay(GameSpeed.Time(u128 + 0.05), function() -- Line: 457
                -- upvalues: SunGrade (copy), u129 (copy)
                if SunGrade.Parent and SunGrade:GetAttribute("Epoch") == u129 then
                    SunGrade:Destroy();
                end;
            end);
        end;

        task.delay(GameSpeed.Time(0), v131);
    end;
end;

local function newBuild(p132, p133, p134) -- Line: 538
    -- upvalues: stopBuild (copy)
    local SunBuild = p132.SunBuild;

    if SunBuild and SunBuild.Sun == p133 then
        SunBuild.Level = p134;

        return SunBuild, false;
    end;

    stopBuild(p132);
    local v135 = {
        Live = true,
        Sun = p133,
        Level = p134,
        Things = {}
    };
    p132.SunBuild = v135;

    return v135, true;
end;

local function keep(p136, p137) -- Line: 550
    table.insert(p136.Things, p137);

    return p137;
end;

local function levelOf(p138) -- Line: 555
    return p138 <= 1 and 4 or (p138 == 2 and 3 or (p138 == 3 and 2 or 1));
end;

local function watchBuild(u139, u140, u141) -- Line: 566
    -- upvalues: RunService (copy), stopBuild (copy), GameSpeed (copy)
    local os_clock_ret = os.clock();
    u140.Conn = RunService.Heartbeat:Connect(function(p142) -- Line: 568
        -- upvalues: u140 (copy), u139 (copy), stopBuild (ref), u141 (copy), GameSpeed (ref), os_clock_ret (copy)
        if u140.Live and (u140.Sun.Parent and not u140.Sun:GetAttribute("Dead")) then
            u141(p142 * GameSpeed.Get(), os.clock() - os_clock_ret);

            return;
        end;

        if u139.SunBuild == u140 then
            stopBuild(u139);

            return;
        end;

        u140.Conn:Disconnect();
    end);
end;

local u143 = { {
        Halo = 2.2,
        HaloFade = 0.8,
        Rays = 1.95,
        RaysFade = 0.8,
        Thin = 2.2,
        ThinFade = 1
    }, {
        Halo = 2.7,
        HaloFade = 0.65,
        Rays = 2.15,
        RaysFade = 0.6,
        Thin = 2.5,
        ThinFade = 0.85
    }, {
        Halo = 3.3,
        HaloFade = 0.48,
        Rays = 2.45,
        RaysFade = 0.38,
        Thin = 2.95,
        ThinFade = 0.55
    }, {
        Halo = 4.2,
        HaloFade = 0.3,
        Rays = 2.9,
        RaysFade = 0.1,
        Thin = 3.6,
        ThinFade = 0.25
    } };

local function inward(p144) -- Line: 588
    p144.Shape = Enum.ParticleEmitterShape.Sphere;
    p144.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
    p144.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward;

    return p144;
end;

local function streakSpec(p145, p146, p147, p148, p149) -- Line: 595
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), seq (copy)
    return {
        Texture = "rbxassetid://78693795783310",
        Brightness = 3,
        Colour = p147 or Color3_fromRGB_ret4,
        ColourEnd = p148 or Color3_fromRGB_ret,
        Size = seq({
            { 0, (p149 or 0.9) * 0.4 },
            { 0.5, p149 or 0.9 },
            { 1, 0.2 }
        }),
        Fade = seq({ { 0, 1 }, { 0.2, 0.1 }, { 0.85, 0.2 }, { 1, 1 } }),
        Life = { p146 },
        Speed = { p145 / p146 * 0.92, p145 / p146 },
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        Rotation = { 90 },
        Squash = NumberSequence.new(-1.3, -1.3)
    };
end;

local function suction(p150, p151, p152, p153) -- Line: 599
    -- upvalues: shell (copy), streakSpec (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), emitter (copy), fire (copy)
    local v154 = shell(p150.Position, p151, p153 + 1);
    local v155 = streakSpec(p151, p153, Color3_fromRGB_ret4, Color3_fromRGB_ret, 1.8);
    v155.Shape = Enum.ParticleEmitterShape.Sphere;
    v155.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
    v155.ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward;
    local v156 = emitter(v154, v155);
    v156:Emit(p152 or 1);
    game.Debris:AddItem(v156, v156.Lifetime.Max + 0.5);
    fire("HexSmoke", v154, {
        Scale = 1.6,
        Count = math.ceil(p152 / 6),
        Life = p153,
        Speed = { p151 / p153 * 0.8, p151 / p153 },
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward
    });

    return v154;
end;

local function flareOut(p157, p158, p159, p160) -- Line: 606
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), seq (copy), emitter (copy), Color3_fromRGB_ret4 (copy)
    local v161 = emitter(p157, {
        Texture = "rbxassetid://119037817561106",
        Brightness = 2.2,
        ZOffset = -2,
        Colour = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret5), ColorSequenceKeypoint.new(0.4, Color3_fromRGB_ret2), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret) }),
        Size = seq({
            { 0, p158 * 1.3 },
            { 0.3, p158 * p159 * 0.6 },
            { 1, p158 * p159 }
        }),
        Fade = seq({ { 0, 0 }, { 0.6, 0.35 }, { 1, 1 } }),
        Life = { p160 },
        Rotation = { 0, 360 },
        Spin = { -30, 30 }
    });
    v161:Emit(1);
    game.Debris:AddItem(v161, v161.Lifetime.Max + 0.5);
    local v162 = emitter(p157, {
        Texture = "rbxassetid://107547749625595",
        Brightness = 2,
        ZOffset = -2,
        Colour = Color3_fromRGB_ret4,
        ColourEnd = Color3_fromRGB_ret,
        Size = seq({
            { 0, p158 * 1.5 },
            { 1, p158 * p159 * 1.25 }
        }),
        Fade = seq({ { 0, 0 }, { 0.7, 0.4 }, { 1, 1 } }),
        Life = { p160 * 1.2 },
        Rotation = { 0, 360 },
        Spin = { -50, 50 }
    });
    v162:Emit(1);
    game.Debris:AddItem(v162, v162.Lifetime.Max + 0.5);
end;

local function groundWave(p163, p164, p165, p166, p167) -- Line: 611
    -- upvalues: groundUnder (copy), GameSpeed (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), seq (copy), emitter (copy), fire (copy)
    local v168 = groundUnder(p163);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v168;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p165 + 0.5 or 3) + 0.5);
    local v169 = emitter(Attachment, {
        Brightness = 2,
        Texture = p166 or "rbxassetid://74465832351499",
        Colour = p167 or Color3_fromRGB_ret2,
        ColourEnd = Color3_fromRGB_ret,
        Size = seq({
            { 0, 2 },
            { 1, p164 }
        }),
        Fade = seq({ { 0, 0.05 }, { 0.6, 0.3 }, { 1, 1 } }),
        Life = { p165 },
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        Direction = Enum.NormalId.Top
    });
    v169:Emit(1);
    game.Debris:AddItem(v169, v169.Lifetime.Max + 0.5);
    fire("DustRing", Attachment, {
        Count = 1,
        Scale = p164 / 6,
        Life = p165 * 1.2,
        Colour = Color3.fromRGB(46, 34, 66)
    });

    return Attachment;
end;

local function heroHits(p170) -- Line: 618
    -- upvalues: heroes (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), seq (copy), emitter (copy), TweenService (copy)
    for _, v in ipairs((heroes())) do
        local Torso = v:FindFirstChild("Torso");

        if not Torso then
            if v then
                Torso = v:FindFirstChild("HumanoidRootPart");
            else
                Torso = v;
            end;
        end;

        if Torso then
            local Position = Torso.Position;
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v171 = workspace_CurrentCamera.CFrame.Position - Position;

                if v171.Magnitude >= 0.01 then
                    Position = Position + v171.Unit * 1;
                end;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Position;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
            fire("HexBurst", Attachment, {
                Scale = 1.5 * p170
            });
            local v172 = emitter(Attachment, {
                Texture = "rbxassetid://107547749625595",
                Brightness = 2,
                Colour = Color3_fromRGB_ret5,
                ColourEnd = Color3_fromRGB_ret,
                Size = seq({
                    { 0, 1 },
                    { 1, 5 * p170 }
                }),
                Fade = seq({ { 0, 0 }, { 1, 1 } }),
                Life = { 0.45 },
                Rotation = { 0, 360 }
            });
            v172:Emit(1);
            game.Debris:AddItem(v172, v172.Lifetime.Max + 0.5);
            local v173 = Color3_fromRGB_ret;

            if Attachment then
                if Attachment.Parent then
                    local PointLight = Instance.new("PointLight");
                    PointLight.Color = v173;
                    PointLight.Range = 16;
                    PointLight.Shadows = false;
                    PointLight.Parent = Attachment;
                    PointLight.Brightness = 3;
                    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                        Brightness = 0
                    }):Play();
                    game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
                end;
            end;
        end;
    end;
end;

local function dawn(u174, p175) -- Line: 630
    -- upvalues: Color3_fromRGB_ret6 (copy), Lighting (copy), TweenService (copy), GameSpeed (copy), heroes (copy), groundUnder (copy), T (copy), fire (copy)
    local function v186() -- Line: 631
        -- upvalues: Color3_fromRGB_ret6 (ref), Lighting (ref), TweenService (ref), GameSpeed (ref), heroes (ref), groundUnder (ref), u174 (copy), T (ref), fire (ref)
        local v176 = {
            Brightness = 0.14,
            Saturation = 0.12,
            Contrast = -0.04,
            TintColor = Color3_fromRGB_ret6
        };
        local Sine = Enum.EasingStyle.Sine;
        local SunGrade = Lighting:FindFirstChild("SunGrade");

        if not SunGrade then
            SunGrade = Instance.new("ColorCorrectionEffect");
            SunGrade.Name = "SunGrade";
            SunGrade.Parent = Lighting;
        end;

        SunGrade:SetAttribute("Epoch", (SunGrade:GetAttribute("Epoch") or 0) + 1);
        local v177 = Sine or Enum.EasingStyle.Quad;
        TweenService:Create(SunGrade, TweenInfo.new(GameSpeed.Time(0.6), v177 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v176):Play();
        local u178 = 1.7;

        local function v181() -- Line: 450
            -- upvalues: Lighting (ref), u178 (copy), TweenService (ref), GameSpeed (ref)
            local SunGrade2 = Lighting:FindFirstChild("SunGrade");

            if not SunGrade2 then
                return;
            end;

            local u179 = (SunGrade2:GetAttribute("Epoch") or 0) + 1;
            SunGrade2:SetAttribute("Epoch", u179);
            local v180 = {
                Brightness = 0,
                Contrast = 0,
                Saturation = 0,
                TintColor = Color3.new(1, 1, 1)
            };
            local Sine2 = Enum.EasingStyle.Sine;
            TweenService:Create(SunGrade2, TweenInfo.new(GameSpeed.Time(u178), Sine2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v180):Play();
            task.delay(GameSpeed.Time(u178 + 0.05), function() -- Line: 457
                -- upvalues: SunGrade2 (copy), u179 (copy)
                if SunGrade2.Parent and SunGrade2:GetAttribute("Epoch") == u179 then
                    SunGrade2:Destroy();
                end;
            end);
        end;

        task.delay(GameSpeed.Time(0.7), v181);
        local v182 = heroes();
        local v183 = groundUnder(u174.Position);

        if #v182 > 0 then
            local v184 = Vector3.new(0, 0, 0);

            for _, v in ipairs(v182) do
                local v185;

                if v then
                    v185 = v:FindFirstChild("HumanoidRootPart");
                else
                    v185 = v;
                end;

                v184 = v184 + v185.Position;
            end;

            v183 = (v183 + Vector3.new(v184.X / #v182, v183.Y, v184.Z / #v182)) / 2;
        end;

        local Part = Instance.new("Part");
        Part.Name = "SunDawn";
        Part.Size = Vector3.new(60, 1, 60);
        Part.CFrame = CFrame.new(v183);
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Parent = workspace.Terrain;
        game.Debris:AddItem(Part, T(5));
        fire("Mote", Part, {
            Rate = 70,
            For = 1.6,
            Scale = 2.2,
            Spread = 25,
            Colour = Color3_fromRGB_ret6,
            Speed = { 3, 7 },
            Direction = Enum.NormalId.Top
        });
    end;

    task.delay(GameSpeed.Time(p175), v186);
end;

function v1.SunRise(p187, p188) -- Line: 658
    -- upvalues: flat (copy), GameSpeed (copy), vignette (copy), light (copy), Color3_fromRGB_ret (copy), fire (copy), Color3_fromRGB_ret2 (copy), TweenService (copy)
    local v189;

    if p188 then
        v189 = p188.Sun;
    else
        v189 = p188;
    end;

    if v189 then
        v189 = v189:FindFirstChild("HumanoidRootPart");
    end;

    local v190;

    if p188 then
        v190 = p188.Serpent;
    else
        v190 = p188;
    end;

    if not v189 then
        return;
    end;

    local v191 = (p188.Time or 2.6) + 0.6;
    local v192 = v189.Position + Vector3.new(0, 30, 0);
    local Vector3_new_ret = Vector3.new(v192.X, v192.Y - 25, v192.Z);
    flat("Rumble", 0);
    flat("Rise", p188.Time or 2.6);

    if p187.CameraShake then
        p187:CameraShake(0.45, GameSpeed.Time(v191));
    end;

    vignette(0.45, 0.8, v191, 1.2);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Vector3_new_ret + Vector3.new(0, 0.5, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(v191 + 2 or 3) + 0.5);
    light(Attachment, Color3_fromRGB_ret, 4, 40, 1.4, v191);
    fire("Mote", Attachment, {
        Rate = 40,
        Spread = 40,
        For = v191,
        Colour = Color3_fromRGB_ret2,
        Velocity = { 6, 14 },
        Direction = Enum.NormalId.Top
    });
    fire("HexSmoke", Attachment, {
        Rate = 6,
        Scale = 2.2,
        For = v191 * 0.8
    });
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = Vector3_new_ret + Vector3.new(0, 0.15, 0);
    Attachment2.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment2, GameSpeed.Time(3) + 0.5);
    fire("RuneRing", Attachment2, {
        Scale = 3.2,
        Life = v191
    });

    if v190 then
        local u193 = {};

        for _, descendant in ipairs(v190:GetDescendants()) do
            if descendant:IsA("BasePart") and (descendant.Transparency < 1 and descendant.Size.Magnitude > 6) then
                table.insert(u193, descendant.Position);
            end;
        end;

        for i = 1, math.min(#u193, 10) do
            GameSpeed.Delay(i * 0.12, function() -- Line: 685
                -- upvalues: u193 (copy), i (copy), GameSpeed (ref), fire (ref)
                local v194 = u193[i];
                local Attachment3 = Instance.new("Attachment");
                Attachment3.WorldPosition = v194;
                Attachment3.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment3, GameSpeed.Time(2.5) + 0.5);
                fire("HexSmoke", Attachment3, {
                    Scale = 1.6
                });
                fire("DarkWisp", Attachment3, {
                    Scale = 1.4
                });
            end);
            local _ = i;
        end;
    end;

    local SunGlow = v189:FindFirstChild("SunGlow");

    if SunGlow then
        SunGlow.Brightness = 0;
        TweenService:Create(SunGlow, GameSpeed.TweenInfo(v191, Enum.EasingStyle.Quad), {
            Brightness = 2.2
        }):Play();
    end;
end;

function v1.SunTethers(u195, p196) -- Line: 699
    -- upvalues: flat (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret (copy), TweenService (copy), kit (copy), thread (copy)
    local v197;

    if p196 then
        v197 = p196.Sun;
    else
        v197 = p196;
    end;

    local u198;

    if v197 then
        u198 = v197:FindFirstChild("HumanoidRootPart");
    else
        u198 = v197;
    end;

    if not u198 then
        return;
    end;

    task.delay(0.1, function() -- Line: 280
        local ClientHandler = require(script.Parent.Parent.ClientHandler);

        if ClientHandler.RefreshStageCamera then
            pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.8);
        end;
    end);
    flat("Tether", 0);

    for i, v in ipairs(p196.Knots or {}) do
        local u199 = p196.Bulbs and p196.Bulbs[v];

        if u199 then
            GameSpeed.Delay(0.08 * i, function() -- Line: 710
                -- upvalues: u199 (copy), GameSpeed (ref), fire (ref), Color3_fromRGB_ret (ref), TweenService (ref), u198 (copy), kit (ref), thread (ref), u195 (copy), v (copy)
                local v200 = u199;
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v201 = (workspace_CurrentCamera.CFrame.Position - v200) * Vector3.new(1, 0, 1);

                    if v201.Magnitude >= 0.01 then
                        v200 = v200 + v201.Unit * 1;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v200;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
                fire("HexBurst", Attachment, {
                    Scale = 1.3
                });
                fire("RuneShards", Attachment, {
                    Count = 14
                });
                local v202 = Color3_fromRGB_ret;

                if Attachment and Attachment.Parent then
                    local PointLight = Instance.new("PointLight");
                    PointLight.Color = v202;
                    PointLight.Range = 18;
                    PointLight.Shadows = false;
                    PointLight.Parent = Attachment;
                    PointLight.Brightness = 3;
                    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                        Brightness = 0
                    }):Play();
                    game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
                end;

                local Attachment2 = Instance.new("Attachment");
                Attachment2.Parent = u198;
                local Attachment3 = Instance.new("Attachment");
                Attachment3.WorldPosition = u199;
                Attachment3.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment3, GameSpeed.Time(1.5) + 0.5);
                local v203 = kit("ChainBeam");

                if v203 then
                    local v204 = v203:Clone();
                    v204.Attachment0 = Attachment2;
                    v204.Attachment1 = Attachment3;
                    v204.Parent = workspace.Terrain;
                    game.Debris:AddItem(v204, GameSpeed.Time(0.5));
                end;

                game.Debris:AddItem(Attachment2, GameSpeed.Time(0.6));
                thread(u195, u198, v, u199);
            end);
        end;
    end;

    if u195.CameraShake then
        u195:CameraShake(0.6, GameSpeed.Time(0.35));
    end;

    u195:SunWatch(v197);
end;

function v1.SunKnotHit(p205, p206) -- Line: 735
    -- upvalues: GameSpeed (copy), fire (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    local v207;

    if p206 then
        v207 = p206.Point;
    else
        v207 = p206;
    end;

    if not v207 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local v208 = (workspace_CurrentCamera.CFrame.Position - v207) * Vector3.new(1, 0, 1);

        if v208.Magnitude >= 0.01 then
            v207 = v207 + v208.Unit * 0.8;
        end;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v207;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
    fire("RuneShards", Attachment, {
        Count = 8
    });
    fire("GazeFlare", Attachment, {
        Scale = 0.6 + (p206.Fraction or 0) * 0.6
    });
    local v209 = Color3_fromRGB_ret;

    if Attachment then
        if not Attachment.Parent then
            return;
        end;

        local PointLight = Instance.new("PointLight");
        PointLight.Color = v209;
        PointLight.Range = 12;
        PointLight.Shadows = false;
        PointLight.Parent = Attachment;
        PointLight.Brightness = 2.2;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.35), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(0.35) + 0.1);
    end;
end;

function v1.SunSnap(p210, p211) -- Line: 746
    -- upvalues: flat (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret3 (copy), TweenService (copy), Color3_fromRGB_ret2 (copy)
    local v212;

    if p211 then
        v212 = p211.Point;
    else
        v212 = p211;
    end;

    if not v212 then
        return;
    end;

    flat("Snap", 0);
    local Knot = p211.Knot;
    local SunThreads = p210.SunThreads;
    local v213;

    if SunThreads then
        v213 = SunThreads[Knot];
    else
        v213 = SunThreads;
    end;

    if v213 then
        SunThreads[Knot] = nil;

        for _, v in v213 do
            if v.Parent then
                v:Destroy();
            end;
        end;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local v214 = (workspace_CurrentCamera.CFrame.Position - v212) * Vector3.new(1, 0, 1);

        if v214.Magnitude >= 0.01 then
            v212 = v212 + v214.Unit * 1;
        end;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v212;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
    fire("GazeFlare", Attachment, {
        Scale = 2.4
    });
    fire("HexBurst", Attachment, {
        Scale = 2
    });
    fire("RuneShards", Attachment, {
        Count = 30,
        Scale = 1.6,
        Velocity = { 18, 34 }
    });
    fire("BoneChips", Attachment, {
        Count = 18,
        Scale = 1.6,
        Colour = Color3.fromRGB(96, 74, 60)
    });
    local v215 = Color3_fromRGB_ret3;

    if Attachment and Attachment.Parent then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = v215;
        PointLight.Range = 34;
        PointLight.Shadows = false;
        PointLight.Parent = Attachment;
        PointLight.Brightness = 5;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.7), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(0.7) + 0.1);
    end;

    if p211.Snap then
        local Snap = p211.Snap;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = Snap;
        Attachment2.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(2) + 0.5);
        fire("RuneShards", Attachment2, {
            Count = 16,
            Colour = Color3_fromRGB_ret2
        });
        fire("HexSmoke", Attachment2, {
            Scale = 1.2
        });
    end;

    local v216 = p211.Last and 1 or 0.7;

    if p210.CameraShake then
        p210:CameraShake(v216, GameSpeed.Time(0.4));
    end;
end;

function v1.SunTick(u217, p218) -- Line: 767
    -- upvalues: flat (copy), newBuild (copy), u143 (copy), Color3_fromRGB_ret4 (copy), emitter (copy), GameSpeed (copy), Color3_fromRGB_ret2 (copy), seq (copy), cross (copy), Color3_fromRGB_ret5 (copy), RunService (copy), stopBuild (copy), Color3_fromRGB_ret (copy), light (copy), Lighting (copy), TweenService (copy), vignette (copy)
    local v219;

    if p218 then
        v219 = p218.Sun;
    else
        v219 = p218;
    end;

    local u220;

    if v219 then
        u220 = v219:FindFirstChild("HumanoidRootPart");
    else
        u220 = v219;
    end;

    if not u220 then
        return;
    end;

    local v221 = p218.Count or 9;
    local v222 = v221 <= 1 and 4 or (v221 == 2 and 3 or (v221 == 3 and 2 or 1));
    local v223;

    if v219 then
        v223 = v219:FindFirstChild("Orb", true);
    else
        v223 = v219;
    end;

    local u224 = v223 and v223.Size.X / 2 or 7.4;
    flat("Tick", 0);
    local u225, v226 = newBuild(u217, v219, v222);
    local v227 = u143[v222];

    if v226 then
        u225.Now = table.clone(u143[math.max(v222 - 1, 1)]);
        local Attachment = Instance.new("Attachment");
        table.insert(u225.Things, Attachment);
        Attachment.Parent = u220;
        local v228 = emitter(Attachment, {
            Texture = "rbxassetid://115611917705787",
            Brightness = 1.3,
            ZOffset = -4,
            Colour = Color3_fromRGB_ret4,
            ColourEnd = Color3_fromRGB_ret4,
            Size = NumberSequence.new(1, 1),
            Fade = NumberSequence.new(1, 1),
            Life = { 0.8 }
        });
        local v229 = GameSpeed.Time(1);
        v228.Rate = 2.5 * (1 / math.max(v229, 0.01));
        v228.Enabled = true;
        table.insert(u225.Things, v228);
        u225.Halo = v228;
        local v230 = emitter(Attachment, {
            Texture = "rbxassetid://119037817561106",
            Brightness = 1.6,
            ZOffset = -3,
            Colour = Color3_fromRGB_ret4,
            Size = NumberSequence.new(1, 1),
            Fade = NumberSequence.new(1, 1),
            Life = { 0.8 },
            Rotation = { 0, 360 },
            Spin = { 5 }
        });
        local v231 = GameSpeed.Time(1);
        v230.Rate = 2.5 * (1 / math.max(v231, 0.01));
        v230.Enabled = true;
        table.insert(u225.Things, v230);
        u225.Rays = v230;
        local v232 = emitter(Attachment, {
            Texture = "rbxassetid://107547749625595",
            Brightness = 1.8,
            ZOffset = -3,
            Colour = Color3_fromRGB_ret2,
            Size = NumberSequence.new(1, 1),
            Fade = NumberSequence.new(1, 1),
            Life = { 0.8 },
            Rotation = { 0, 360 },
            Spin = { -9 }
        });
        local v233 = GameSpeed.Time(1);
        v232.Rate = 2.5 * (1 / math.max(v233, 0.01));
        v232.Enabled = true;
        table.insert(u225.Things, v232);
        u225.Thin = v232;
        u225.Beads = 0;
        u225.Pulses = 0;
        u225.PulseIn = 0;
        local u234 = 0;

        local function u246(p235) -- Line: 790
            -- upvalues: u234 (ref), u143 (ref), u225 (copy), seq (ref), u224 (copy), cross (ref), u220 (copy), GameSpeed (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret2 (ref), emitter (ref), flat (ref)
            u234 = u234 + p235;
            local v236 = u143[u225.Level];
            local math_min_ret = math.min(p235 * 2.2, 1);

            for i, v in pairs(v236) do
                local Now = u225.Now;
                Now[i] = Now[i] + (v - u225.Now[i]) * math_min_ret;
            end;

            local v237 = u225.Level >= 4 and math.sin(u234 * 11) * 0.08 or 0;
            u225.Halo.Size = seq(u224 * u225.Now.Halo);
            u225.Halo.Transparency = cross((math.clamp(u225.Now.HaloFade + v237, 0, 1)));
            u225.Rays.Size = seq(u224 * u225.Now.Rays);
            u225.Rays.Transparency = cross((math.clamp(u225.Now.RaysFade + v237, 0, 1)));
            u225.Thin.Size = seq(u224 * u225.Now.Thin);
            u225.Thin.Transparency = cross(u225.Now.ThinFade);

            if u225.Level >= 4 then
                local v238 = u225;
                v238.Beads = v238.Beads - p235;

                if u225.Beads <= 0 then
                    u225.Beads = 0.22 + math.random() * 0.2;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local v239 = math.random() * 3.141592653589793 * 2;
                    local v240 = (workspace_CurrentCamera.CFrame.RightVector * math.cos(v239) + workspace_CurrentCamera.CFrame.UpVector * math.sin(v239)) * u224 * 0.98;
                    local v241 = u220.Position + v240;
                    local workspace_CurrentCamera2 = workspace.CurrentCamera;

                    if workspace_CurrentCamera2 then
                        local v242 = workspace_CurrentCamera2.CFrame.Position - v241;

                        if v242.Magnitude >= 0.01 then
                            v241 = v241 + v242.Unit * 2;
                        end;
                    end;

                    local Attachment2 = Instance.new("Attachment");
                    Attachment2.WorldPosition = v241;
                    Attachment2.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment2, GameSpeed.Time(1) + 0.5);
                    local v243 = emitter(Attachment2, {
                        Texture = "rbxassetid://107547749625595",
                        Brightness = 2.2,
                        Colour = Color3_fromRGB_ret5,
                        ColourEnd = Color3_fromRGB_ret2,
                        Size = seq({ { 0, 0.5 }, { 0.3, 2.6 }, { 1, 0 } }),
                        Fade = seq({ { 0, 0.2 }, { 1, 1 } }),
                        Life = { 0.45 },
                        Rotation = { 0, 360 }
                    });
                    v243:Emit(1);
                    game.Debris:AddItem(v243, v243.Lifetime.Max + 0.5);
                end;

                if u225.Pulses > 0 then
                    local v244 = u225;
                    v244.PulseIn = v244.PulseIn - p235;

                    if u225.PulseIn <= 0 then
                        local v245 = u225;
                        v245.Pulses = v245.Pulses - 1;
                        u225.PulseIn = 2.6;
                        flat("CountdownPulse", 0);
                    end;
                end;
            end;
        end;

        local os_clock_ret = os.clock();
        u225.Conn = RunService.Heartbeat:Connect(function(p247) -- Line: 568
            -- upvalues: u225 (copy), u217 (copy), stopBuild (ref), u246 (copy), GameSpeed (ref), os_clock_ret (copy)
            if u225.Live and (u225.Sun.Parent and not u225.Sun:GetAttribute("Dead")) then
                u246(p247 * GameSpeed.Get(), os.clock() - os_clock_ret);

                return;
            end;

            if u217.SunBuild == u225 then
                stopBuild(u217);

                return;
            end;

            u225.Conn:Disconnect();
        end);
    end;

    u225.Level = v222;

    if v222 >= 4 and not u225.Pulsing then
        u225.Pulsing = true;
        u225.Pulses = 6;
        u225.PulseIn = 0.45;
    end;

    local Position = u220.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(1.2) + 0.5);
    local v248 = emitter(Attachment, {
        Texture = "rbxassetid://119037817561106",
        Brightness = 2,
        ZOffset = -2,
        Colour = Color3_fromRGB_ret5,
        ColourEnd = Color3_fromRGB_ret,
        Size = seq({
            { 0, u224 * v227.Rays },
            { 1, u224 * (v227.Rays + 0.9) }
        }),
        Fade = seq({ { 0, 0.2 }, { 1, 1 } }),
        Life = { 0.7 },
        Rotation = { 0, 360 }
    });
    v248:Emit(1);
    game.Debris:AddItem(v248, v248.Lifetime.Max + 0.5);
    light(Attachment, Color3_fromRGB_ret4, 2 + v222, 50, 0.6, 0.1);

    if v222 >= 4 then
        u225.Graded = true;
        local v249 = {
            Brightness = -0.12,
            Saturation = -0.45,
            Contrast = 0.15,
            TintColor = Color3.fromRGB(232, 222, 255)
        };
        local SunGrade = Lighting:FindFirstChild("SunGrade");

        if not SunGrade then
            SunGrade = Instance.new("ColorCorrectionEffect");
            SunGrade.Name = "SunGrade";
            SunGrade.Parent = Lighting;
        end;

        SunGrade:SetAttribute("Epoch", (SunGrade:GetAttribute("Epoch") or 0) + 1);
        local Quad = Enum.EasingStyle.Quad;
        TweenService:Create(SunGrade, TweenInfo.new(GameSpeed.Time(1), Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v249):Play();
        local v250 = vignette(0.4, 1);
        table.insert(u225.Things, v250);

        if u217.CameraShake then
            u217:CameraShake(0.45, GameSpeed.Time(0.4));
        end;
    end;
end;

function v1.SunTotality(u251, p252) -- Line: 842
    -- upvalues: stopBuild (copy), flat (copy), GameSpeed (copy), suction (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), seq (copy), emitter (copy), light (copy), Lighting (copy), TweenService (copy), vignette (copy), blackDisc (copy), flareOut (copy), Color3_fromRGB_ret5 (copy), groundWave (copy), heroHits (copy)
    if p252 then
        p252 = p252.Sun;
    end;

    local u253;

    if p252 then
        u253 = p252:FindFirstChild("HumanoidRootPart");
    else
        u253 = p252;
    end;

    if not u253 then
        return;
    end;

    stopBuild(u251, true);

    if p252 then
        p252 = p252:FindFirstChild("Orb", true);
    end;

    local u254 = p252 and p252.Size.X / 2 or 7.4;
    flat("Totality", 0.9);
    local Position = u253.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
    suction(u253, 44, 110, 0.6);
    local v255 = emitter(Attachment, {
        Texture = "rbxassetid://119037817561106",
        Brightness = 2,
        ZOffset = -2,
        Colour = Color3_fromRGB_ret4,
        ColourEnd = Color3_fromRGB_ret,
        Size = seq({
            { 0, u254 * 4.2 },
            { 1, u254 * 1.9 }
        }),
        Fade = seq({ { 0, 1 }, { 0.3, 0.2 }, { 1, 0 } }),
        Life = { 0.6 },
        Spin = { -40 }
    });
    v255:Emit(1);
    game.Debris:AddItem(v255, v255.Lifetime.Max + 0.5);
    light(Attachment, Color3_fromRGB_ret, 5, 70, 0.1, 0.55);
    local v256 = {
        Brightness = -0.18,
        Saturation = -0.4,
        Contrast = 0.1,
        TintColor = Color3.fromRGB(222, 210, 255)
    };
    local Quad = Enum.EasingStyle.Quad;
    local SunGrade = Lighting:FindFirstChild("SunGrade");

    if not SunGrade then
        SunGrade = Instance.new("ColorCorrectionEffect");
        SunGrade.Name = "SunGrade";
        SunGrade.Parent = Lighting;
    end;

    SunGrade:SetAttribute("Epoch", (SunGrade:GetAttribute("Epoch") or 0) + 1);
    local v257 = Quad or Enum.EasingStyle.Quad;
    TweenService:Create(SunGrade, TweenInfo.new(GameSpeed.Time(0.6), v257 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v256):Play();

    if u251.CameraShake then
        u251:CameraShake(0.4, GameSpeed.Time(0.6));
    end;

    local function v263() -- Line: 857
        -- upvalues: Lighting (ref), TweenService (ref), GameSpeed (ref), vignette (ref), blackDisc (ref), u253 (copy), u254 (copy), flareOut (ref), Attachment (copy), emitter (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref), seq (ref), u251 (copy)
        local v258 = {
            Brightness = -0.48,
            Saturation = -0.85,
            Contrast = 0.4,
            TintColor = Color3.fromRGB(206, 190, 255)
        };
        local SunGrade2 = Lighting:FindFirstChild("SunGrade");

        if not SunGrade2 then
            SunGrade2 = Instance.new("ColorCorrectionEffect");
            SunGrade2.Name = "SunGrade";
            SunGrade2.Parent = Lighting;
        end;

        SunGrade2:SetAttribute("Epoch", (SunGrade2:GetAttribute("Epoch") or 0) + 1);
        local Quad2 = Enum.EasingStyle.Quad;
        TweenService:Create(SunGrade2, TweenInfo.new(GameSpeed.Time(0.08), Quad2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v258):Play();
        vignette(0.88, 0.08, 0.9, 0.9);
        blackDisc(u253.Position, u254 * 1.08, 1.25, 1, 0.3);
        flareOut(Attachment, u254, 7, 0.95);
        local v259 = emitter(Attachment, {
            Texture = "rbxassetid://78693795783310",
            Brightness = 2.4,
            Spread = 180,
            Colour = Color3_fromRGB_ret5,
            ColourEnd = Color3_fromRGB_ret,
            Size = seq({ { 0, 2.2 }, { 1, 0.4 } }),
            Fade = seq({ { 0, 0 }, { 0.7, 0.3 }, { 1, 1 } }),
            Life = { 0.5 },
            Speed = { 70, 110 },
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Rotation = { 90 },
            Squash = NumberSequence.new(-1.8, -1.8)
        });
        v259:Emit(46);
        game.Debris:AddItem(v259, v259.Lifetime.Max + 0.5);
        local v260 = Attachment;
        local v261 = Color3_fromRGB_ret;

        if v260 and v260.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v261;
            PointLight.Range = 60;
            PointLight.Shadows = false;
            PointLight.Parent = v260;
            PointLight.Brightness = 4;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(1.2), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(1.2) + 0.1);
        end;

        local v262 = u251;

        if v262.CameraShake then
            v262:CameraShake(1.4, GameSpeed.Time(0.8));
        end;
    end;

    task.delay(GameSpeed.Time(0.6), v263);

    local function v264() -- Line: 868
        -- upvalues: groundWave (ref), u253 (copy)
        groundWave(u253.Position, 75, 0.45);
    end;

    task.delay(GameSpeed.Time(0.7), v264);

    local function v265() -- Line: 871
        -- upvalues: heroHits (ref)
        heroHits(1.2);
    end;

    task.delay(GameSpeed.Time(0.9), v265);
    local u266 = 1;

    local function v269() -- Line: 450
        -- upvalues: Lighting (ref), u266 (copy), TweenService (ref), GameSpeed (ref)
        local SunGrade2 = Lighting:FindFirstChild("SunGrade");

        if not SunGrade2 then
            return;
        end;

        local u267 = (SunGrade2:GetAttribute("Epoch") or 0) + 1;
        SunGrade2:SetAttribute("Epoch", u267);
        local v268 = {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.new(1, 1, 1)
        };
        local Sine = Enum.EasingStyle.Sine;
        TweenService:Create(SunGrade2, TweenInfo.new(GameSpeed.Time(u266), Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v268):Play();
        task.delay(GameSpeed.Time(u266 + 0.05), function() -- Line: 457
            -- upvalues: SunGrade2 (copy), u267 (copy)
            if SunGrade2.Parent and SunGrade2:GetAttribute("Epoch") == u267 then
                SunGrade2:Destroy();
            end;
        end);
    end;

    task.delay(GameSpeed.Time(1.05), v269);
end;

function v1.SunCollapse(u270, u271) -- Line: 877
    -- upvalues: stopBuild (copy), flat (copy), TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret (copy), light (copy), hideOrb (copy), RunService (copy), Color3_fromRGB_ret5 (copy), fire (copy), Color3_fromRGB_ret2 (copy), seq (copy), emitter (copy), flareOut (copy), Lighting (copy), Color3_fromRGB_ret6 (copy), heroes (copy), groundUnder (copy), T (copy)
    if u271 then
        u271 = u271.Sun;
    end;

    local u272;

    if u271 then
        u272 = u271:FindFirstChild("HumanoidRootPart");
    else
        u272 = u271;
    end;

    if not u272 then
        return;
    end;

    stopBuild(u270, true);

    for i in u270.SunThreads or {} do
        local SunThreads = u270.SunThreads;
        SunThreads = SunThreads;
        local v273;

        if SunThreads then
            v273 = SunThreads[i];
        else
            v273 = SunThreads;
        end;

        if v273 then
            SunThreads[i] = nil;

            for _, v in v273 do
                if v.Parent then
                    v:Destroy();
                end;
            end;
        end;
    end;

    local v274;

    if u271 then
        v274 = u271:FindFirstChild("Orb", true);
    else
        v274 = u271;
    end;

    local u275 = v274 and v274.Size.X / 2 or 7.4;
    local Position = u272.Position;
    flat("Collapse", 1.05);
    local SunGlow = u272:FindFirstChild("SunGlow");

    if SunGlow then
        TweenService:Create(SunGlow, TweenInfo.new(GameSpeed.Time(1.05), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = 0
        }):Play();
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "SunShards";
    Folder.Parent = workspace.Terrain;
    game.Debris:AddItem(Folder, GameSpeed.Time(1.4) + 0.5);
    local Part = Instance.new("Part");
    Part.Name = "SunCore";
    Part.Shape = Enum.PartType.Ball;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Size = Vector3.new(1, 1, 1) * u275 * 1.8;
    Part.CFrame = CFrame.new(Position);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 0.15;
    Part.Parent = Folder;
    light(Part, Color3_fromRGB_ret, 6, 60, 0.3, 1);
    local u276 = {};

    for i = 0, 25 do
        local v277 = 1 - i / 25 * 2;
        local math_sqrt_ret = math.sqrt(1 - v277 * v277);
        local v278 = 2.399963229728653 * i;
        local v279 = math.cos(v278) * math_sqrt_ret;
        local v280 = math.sin(v278) * math_sqrt_ret;
        local Vector3_new_ret = Vector3.new(v279, v277, v280);
        local Part2 = Instance.new("Part");
        Part2.Name = "Shard";
        Part2.Material = Enum.Material.SmoothPlastic;
        Part2.Color = Color3.fromRGB(16, 12, 22);
        Part2.Size = Vector3.new(u275 * 0.78, u275 * 0.78, 0.9);
        Part2.CFrame = CFrame.lookAt(Position + Vector3_new_ret * (u275 - 0.35), Position + Vector3_new_ret * (u275 + 5));
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Parent = Folder;
        local Part3 = Instance.new("Part");
        Part3.Name = "Edge";
        Part3.Material = Enum.Material.Neon;
        Part3.Color = Color3_fromRGB_ret;
        Part3.Size = Part2.Size * Vector3.new(1.06, 1.06, 0.35);
        Part3.CFrame = Part2.CFrame * CFrame.new(0, 0, 0.45);
        Part3.Anchored = true;
        Part3.CanCollide = false;
        Part3.CanQuery = false;
        Part3.CanTouch = false;
        Part3.CastShadow = false;
        Part3.Transparency = 0.2;
        Part3.Parent = Folder;
        local v281 = {
            Part = Part2,
            Edge = Part3,
            Normal = Vector3_new_ret,
            Spin = CFrame.Angles((math.random() - 0.5) * 1.4, (math.random() - 0.5) * 1.4, (math.random() - 0.5) * 1.4),
            Out = u275 * (0.25 + math.random() * 0.55)
        };
        table.insert(u276, v281);
        local _ = i;
    end;

    hideOrb(u271, true);
    local u282 = 0;
    local u283 = nil;
    u283 = RunService.Heartbeat:Connect(function(p284) -- Line: 951
        -- upvalues: u282 (ref), GameSpeed (ref), Folder (copy), u283 (ref), u276 (copy), u275 (copy), Position (copy), Part (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret5 (ref)
        u282 = u282 + p284 * GameSpeed.Get();

        if not Folder.Parent then
            u283:Disconnect();

            return;
        end;

        local v285, v286;

        if u282 < 0.8 then
            v285 = 1 - (1 - u282 / 0.8) ^ 3;
            v286 = 1;
        elseif u282 < 1.05 then
            local v287 = (u282 - 0.8) / 0.25;
            v285 = 1 - v287 * v287 * 1.6;
            v286 = 1 - v287 * v287;
        else
            v285 = -0.6;
            v286 = 0;
        end;

        for _, v in ipairs(u276) do
            local v288 = u275 - 0.35 + v.Out * v285;
            local v289 = v.Spin:Lerp(CFrame.identity, 1 - math.clamp(v285, 0, 1));
            local v290 = CFrame.lookAt(Position + v.Normal * v288, Position + v.Normal * (v288 + 5)) * v289;
            v.Part.CFrame = v290;
            v.Part.Size = Vector3.new(u275 * 0.78 * v286 + 0.01, u275 * 0.78 * v286 + 0.01, 0.9 * v286 + 0.01);
            v.Edge.CFrame = v290 * CFrame.new(0, 0, 0.45 * v286);
            v.Edge.Size = v.Part.Size * Vector3.new(1.06, 1.06, 0.35);
            v.Edge.Transparency = (1 - math.clamp(v285, 0, 1)) * 0.6 + 0.2;
        end;

        local v291 = u282 < 0.8 and math.sin(u282 * 30) * 0.15 + 1 or math.max(1 - (u282 - 0.8) / 0.25, 0);
        Part.Size = Vector3.new(1, 1, 1) * math.max(u275 * 1.8 * v291, 0.05);
        Part.Color = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret5, (math.clamp(u282 / 0.9, 0, 1)));
    end);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(4) + 0.5);

    for i = 1, 6 do
        local function v297() -- Line: 986
            -- upvalues: Position (copy), u275 (copy), GameSpeed (ref), fire (ref)
            local v292 = math.random() - 0.5;
            local v293 = math.random() - 0.5;
            local v294 = math.random() - 0.5;
            local v295 = Position + Vector3.new(v292, v293, v294).Unit * u275;
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v296 = workspace_CurrentCamera.CFrame.Position - v295;

                if v296.Magnitude >= 0.01 then
                    v295 = v295 + v296.Unit * 1;
                end;
            end;

            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = v295;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(1) + 0.5);
            fire("GazeFlare", Attachment2, {
                Scale = 1
            });
            fire("RuneShards", Attachment2, {
                Count = 6
            });
        end;

        task.delay(GameSpeed.Time(i * 0.1 + 0.1), v297);
        local _ = i;
    end;

    if u270.CameraShake then
        u270:CameraShake(0.5, GameSpeed.Time(0.8));
    end;

    local function v307() -- Line: 994
        -- upvalues: Attachment (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret2 (ref), seq (ref), u275 (copy), emitter (ref), flareOut (ref), fire (ref), TweenService (ref), GameSpeed (ref), Lighting (ref), u270 (copy)
        local v298 = emitter(Attachment, {
            Texture = "rbxassetid://107547749625595",
            Brightness = 3,
            ZOffset = 1,
            Colour = Color3_fromRGB_ret5,
            ColourEnd = Color3_fromRGB_ret2,
            Size = seq({
                { 0, u275 * 0.5 },
                { 0.2, u275 * 5 },
                { 1, u275 * 6 }
            }),
            Fade = seq({ { 0, 0 }, { 1, 1 } }),
            Life = { 0.5 },
            Rotation = { 0, 360 }
        });
        v298:Emit(1);
        game.Debris:AddItem(v298, v298.Lifetime.Max + 0.5);
        flareOut(Attachment, u275, 6, 0.8);
        fire("BoneChips", Attachment, {
            Count = 50,
            Scale = 2.2,
            Speed = { 22, 44 },
            Colour = Color3.fromRGB(22, 16, 30)
        });
        local v299 = Attachment;
        local v300 = Color3_fromRGB_ret2;

        if v299 and v299.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v300;
            PointLight.Range = 70;
            PointLight.Shadows = false;
            PointLight.Parent = v299;
            PointLight.Brightness = 4;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(1.3), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(1.3) + 0.1);
        end;

        local v301 = {
            Brightness = 0.1,
            Contrast = -0.05
        };
        local SunGrade = Lighting:FindFirstChild("SunGrade");

        if not SunGrade then
            SunGrade = Instance.new("ColorCorrectionEffect");
            SunGrade.Name = "SunGrade";
            SunGrade.Parent = Lighting;
        end;

        SunGrade:SetAttribute("Epoch", (SunGrade:GetAttribute("Epoch") or 0) + 1);
        local Quad = Enum.EasingStyle.Quad;
        TweenService:Create(SunGrade, TweenInfo.new(GameSpeed.Time(0.06), Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v301):Play();
        local u302 = 0.35;

        local function v305() -- Line: 450
            -- upvalues: Lighting (ref), u302 (copy), TweenService (ref), GameSpeed (ref)
            local SunGrade2 = Lighting:FindFirstChild("SunGrade");

            if not SunGrade2 then
                return;
            end;

            local u303 = (SunGrade2:GetAttribute("Epoch") or 0) + 1;
            SunGrade2:SetAttribute("Epoch", u303);
            local v304 = {
                Brightness = 0,
                Contrast = 0,
                Saturation = 0,
                TintColor = Color3.new(1, 1, 1)
            };
            local Sine = Enum.EasingStyle.Sine;
            TweenService:Create(SunGrade2, TweenInfo.new(GameSpeed.Time(u302), Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v304):Play();
            task.delay(GameSpeed.Time(u302 + 0.05), function() -- Line: 457
                -- upvalues: SunGrade2 (copy), u303 (copy)
                if SunGrade2.Parent and SunGrade2:GetAttribute("Epoch") == u303 then
                    SunGrade2:Destroy();
                end;
            end);
        end;

        task.delay(GameSpeed.Time(0.1), v305);
        local v306 = u270;

        if v306.CameraShake then
            v306:CameraShake(1.3, GameSpeed.Time(0.6));
        end;
    end;

    task.delay(GameSpeed.Time(1.05), v307);

    local function v308() -- Line: 1003
        -- upvalues: u271 (copy), hideOrb (ref)
        if u271.Parent then
            hideOrb(u271, false);
        end;
    end;

    task.delay(GameSpeed.Time(3.3), v308);

    local function v319() -- Line: 631
        -- upvalues: Color3_fromRGB_ret6 (ref), Lighting (ref), TweenService (ref), GameSpeed (ref), heroes (ref), groundUnder (ref), u272 (copy), T (ref), fire (ref)
        local v309 = {
            Brightness = 0.14,
            Saturation = 0.12,
            Contrast = -0.04,
            TintColor = Color3_fromRGB_ret6
        };
        local Sine = Enum.EasingStyle.Sine;
        local SunGrade = Lighting:FindFirstChild("SunGrade");

        if not SunGrade then
            SunGrade = Instance.new("ColorCorrectionEffect");
            SunGrade.Name = "SunGrade";
            SunGrade.Parent = Lighting;
        end;

        SunGrade:SetAttribute("Epoch", (SunGrade:GetAttribute("Epoch") or 0) + 1);
        local v310 = Sine or Enum.EasingStyle.Quad;
        TweenService:Create(SunGrade, TweenInfo.new(GameSpeed.Time(0.6), v310 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v309):Play();
        local u311 = 1.7;

        local function v314() -- Line: 450
            -- upvalues: Lighting (ref), u311 (copy), TweenService (ref), GameSpeed (ref)
            local SunGrade2 = Lighting:FindFirstChild("SunGrade");

            if not SunGrade2 then
                return;
            end;

            local u312 = (SunGrade2:GetAttribute("Epoch") or 0) + 1;
            SunGrade2:SetAttribute("Epoch", u312);
            local v313 = {
                Brightness = 0,
                Contrast = 0,
                Saturation = 0,
                TintColor = Color3.new(1, 1, 1)
            };
            local Sine2 = Enum.EasingStyle.Sine;
            TweenService:Create(SunGrade2, TweenInfo.new(GameSpeed.Time(u311), Sine2 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v313):Play();
            task.delay(GameSpeed.Time(u311 + 0.05), function() -- Line: 457
                -- upvalues: SunGrade2 (copy), u312 (copy)
                if SunGrade2.Parent and SunGrade2:GetAttribute("Epoch") == u312 then
                    SunGrade2:Destroy();
                end;
            end);
        end;

        task.delay(GameSpeed.Time(0.7), v314);
        local v315 = heroes();
        local v316 = groundUnder(u272.Position);

        if #v315 > 0 then
            local v317 = Vector3.new(0, 0, 0);

            for _, v in ipairs(v315) do
                local v318;

                if v then
                    v318 = v:FindFirstChild("HumanoidRootPart");
                else
                    v318 = v;
                end;

                v317 = v317 + v318.Position;
            end;

            v316 = (v316 + Vector3.new(v317.X / #v315, v316.Y, v317.Z / #v315)) / 2;
        end;

        local Part2 = Instance.new("Part");
        Part2.Name = "SunDawn";
        Part2.Size = Vector3.new(60, 1, 60);
        Part2.CFrame = CFrame.new(v316);
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.Transparency = 1;
        Part2.Parent = workspace.Terrain;
        game.Debris:AddItem(Part2, T(5));
        fire("Mote", Part2, {
            Rate = 70,
            For = 1.6,
            Scale = 2.2,
            Spread = 25,
            Colour = Color3_fromRGB_ret6,
            Speed = { 3, 7 },
            Direction = Enum.NormalId.Top
        });
    end;

    task.delay(GameSpeed.Time(1.45), v319);
    task.delay(3.2, function() -- Line: 280
        local ClientHandler = require(script.Parent.Parent.ClientHandler);

        if ClientHandler.RefreshStageCamera then
            pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.8);
        end;
    end);
end;

function v1.SunWatch(u320, u321) -- Line: 1012
    -- upvalues: fire (copy), Color3_fromRGB_ret2 (copy), RunService (copy), GameSpeed (copy)
    u320.SunWatched = u320.SunWatched or {};

    if not u321 or u320.SunWatched[u321] then
        return;
    end;

    local v322;

    if u321 then
        v322 = u321:FindFirstChild("HumanoidRootPart");
    else
        v322 = u321;
    end;

    if not v322 then
        return;
    end;

    u320.SunWatched[u321] = true;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "SunAura";
    Attachment.Parent = v322;
    local u323 = fire("Mote", Attachment, {
        Rate = 7,
        Spread = 180,
        Colour = Color3_fromRGB_ret2,
        Velocity = { 1, 3 }
    });
    local u324 = fire("DarkWisp", Attachment, {
        Rate = 1.2,
        Scale = 2
    });
    local SunGlow = v322:FindFirstChild("SunGlow");
    local os_clock_ret = os.clock();
    local u325 = nil;
    u325 = RunService.Heartbeat:Connect(function() -- Line: 1030
        -- upvalues: u321 (copy), u325 (ref), u320 (copy), u323 (copy), u324 (copy), SunGlow (copy), os_clock_ret (copy), GameSpeed (ref)
        if u321.Parent and not u321:GetAttribute("Dead") then
            if SunGlow then
                local v326 = (u321:GetAttribute("Totality") or 9) <= 1 and 7 or 3;
                local v327 = (os.clock() - os_clock_ret) * v326 * GameSpeed.Get();
                SunGlow.Brightness = math.sin(v327) * 0.8 + 2.2;
            end;

            return;
        end;

        u325:Disconnect();

        for i in u320.SunThreads or {} do
            local SunThreads = u320.SunThreads;
            local v328;

            if SunThreads then
                v328 = SunThreads[i];
            else
                v328 = SunThreads;
            end;

            if v328 then
                SunThreads[i] = nil;

                for _, v in v328 do
                    if v.Parent then
                        v:Destroy();
                    end;
                end;
            end;
        end;

        u320.SunWatched[u321] = nil;

        if u323 then
            u323.Enabled = false;
        end;

        if u324 then
            u324.Enabled = false;
        end;
    end);
end;

function v1.SunStage(p329, p330, p331) -- Line: 1049
    if p330 == "Rise" then
        p329:SunRise(p331);

        return;
    end;

    if p330 == "Tethers" then
        p329:SunTethers(p331);

        return;
    end;

    if p330 == "KnotHit" then
        p329:SunKnotHit(p331);

        return;
    end;

    if p330 == "Snap" then
        p329:SunSnap(p331);

        return;
    end;

    if p330 == "Tick" then
        p329:SunTick(p331);

        return;
    end;

    if p330 == "Totality" then
        p329:SunTotality(p331);

        return;
    end;

    if p330 == "Collapse" then
        p329:SunCollapse(p331);
    end;
end;

return v1;
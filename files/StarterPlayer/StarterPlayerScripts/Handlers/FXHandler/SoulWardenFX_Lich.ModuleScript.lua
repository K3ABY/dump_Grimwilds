-- Decompiled with Potassium's decompiler.

local function LT(p1) -- Line: 4
    local _, v2, v3 = p1:ToHSV();

    if v2 < 0.08 then
        return Color3.fromHSV(0.39, math.min(1, v2 + 0.1), v3);
    end;

    return Color3.fromHSV(0.39, math.clamp(v2 * 0.9, 0, 1), v3);
end;

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local Lighting = game:GetService("Lighting");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
local _, v4, v5 = Color3.fromRGB(165, 222, 255):ToHSV();
local u6;

if v4 < 0.08 then
    u6 = Color3.fromHSV(0.39, math.min(1, v4 + 0.1), v5);
else
    u6 = Color3.fromHSV(0.39, math.clamp(v4 * 0.9, 0, 1), v5);
end;

local _, v7, v8 = Color3.fromRGB(92, 172, 255):ToHSV();
local u9;

if v7 < 0.08 then
    u9 = Color3.fromHSV(0.39, math.min(1, v7 + 0.1), v8);
else
    u9 = Color3.fromHSV(0.39, math.clamp(v7 * 0.9, 0, 1), v8);
end;

local _, v10, v11 = Color3.fromRGB(52, 112, 222):ToHSV();
local u12;

if v10 < 0.08 then
    u12 = Color3.fromHSV(0.39, math.min(1, v10 + 0.1), v11);
else
    u12 = Color3.fromHSV(0.39, math.clamp(v10 * 0.9, 0, 1), v11);
end;

local _, v13, v14 = Color3.fromRGB(150, 212, 255):ToHSV();
local u15;

if v13 < 0.08 then
    u15 = Color3.fromHSV(0.39, math.min(1, v13 + 0.1), v14);
else
    u15 = Color3.fromHSV(0.39, math.clamp(v13 * 0.9, 0, 1), v14);
end;

local u16 = {};

local function folder() -- Line: 31
    local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

    if not SoulWardenFX then
        SoulWardenFX = Instance.new("Folder");
        SoulWardenFX.Name = "SoulWardenFX";
        SoulWardenFX.Archivable = false;
        SoulWardenFX.Parent = workspace;
    end;

    return SoulWardenFX;
end;

local function kit() -- Line: 42
    -- upvalues: FX (copy)
    return FX.SoulLich:FindFirstChild("Kit");
end;

local function bodyOf(p17) -- Line: 46
    if p17 then
        p17 = p17:FindFirstChild("Torso") or p17:FindFirstChild("UpperTorso") or (p17:FindFirstChild("HumanoidRootPart") or p17.PrimaryPart);
    end;

    return p17;
end;

local function lanternPoint(p18) -- Line: 50
    if not p18 then
        return nil;
    end;

    for _, descendant in ipairs(p18:GetDescendants()) do
        if descendant.Name == "SoulCore" and descendant:IsA("Bone") then
            return descendant.TransformedWorldCFrame.Position;
        end;
    end;

    local LeftGrip = p18:FindFirstChild("LeftGrip");

    if LeftGrip then
        return LeftGrip.Position - Vector3.new(0, 1.2, 0);
    end;

    local v19 = p18:FindFirstChild("Left Arm");
    local v20 = v19 and v19.CFrame * Vector3.new(0, -1, 0);

    if not v20 then
        if p18 then
            v20 = p18:FindFirstChild("Torso") or p18:FindFirstChild("UpperTorso") or (p18:FindFirstChild("HumanoidRootPart") or p18.PrimaryPart);
        else
            v20 = p18;
        end;

        if v20 then
            if p18 then
                p18 = p18:FindFirstChild("Torso") or p18:FindFirstChild("UpperTorso") or (p18:FindFirstChild("HumanoidRootPart") or p18.PrimaryPart);
            end;

            v20 = p18.Position;
        end;
    end;

    return v20;
end;

local function handPoint(p21) -- Line: 67
    local v22;

    if p21 then
        v22 = p21:FindFirstChild("Right Arm");
    else
        v22 = p21;
    end;

    local v23 = v22 and v22.CFrame * Vector3.new(0, -1.15, 0);

    if not v23 then
        if p21 then
            v23 = p21:FindFirstChild("Torso") or p21:FindFirstChild("UpperTorso") or (p21:FindFirstChild("HumanoidRootPart") or p21.PrimaryPart);
        else
            v23 = p21;
        end;

        if v23 then
            if p21 then
                p21 = p21:FindFirstChild("Torso") or p21:FindFirstChild("UpperTorso") or (p21:FindFirstChild("HumanoidRootPart") or p21.PrimaryPart);
            end;

            v23 = p21.Position;
        end;
    end;

    return v23;
end;

local function groundBelow(p24, p25) -- Line: 72
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p25 or {};
    local v26 = workspace:Raycast(p24 + Vector3.new(0, 2, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);

    return v26 and v26.Position or p24 - Vector3.new(0, 3, 0);
end;

local function ignoreList() -- Line: 80
    local v27 = {};
    local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

    if not SoulWardenFX then
        SoulWardenFX = Instance.new("Folder");
        SoulWardenFX.Name = "SoulWardenFX";
        SoulWardenFX.Archivable = false;
        SoulWardenFX.Parent = workspace;
    end;

    v27[1] = SoulWardenFX;

    for _, v in ipairs({ "Players", "Enemies", "Allies" }) do
        local v28 = workspace:FindFirstChild(v);

        if v28 then
            table.insert(v27, v28);
        end;
    end;

    return v27;
end;

local function part(p29, p30, p31, p32, p33) -- Line: 91
    local Part = Instance.new("Part");
    Part.Shape = p29 or Enum.PartType.Block;
    Part.Size = p30;
    Part.Color = p31;
    Part.Transparency = p32;
    Part.Material = Enum.Material.Neon;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part:SetAttribute("BaseTransparency", p32);
    local v34 = p33 or workspace:FindFirstChild("SoulWardenFX");

    if not v34 then
        v34 = Instance.new("Folder");
        v34.Name = "SoulWardenFX";
        v34.Archivable = false;
        v34.Parent = workspace;
    end;

    Part.Parent = v34;

    return Part;
end;

local function holder(p35, p36) -- Line: 108
    -- upvalues: FX (copy)
    local v37 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild(p35);

    if not (v37 and v37:IsA("Attachment")) then
        return nil;
    end;

    local v38 = v37:Clone();
    v38.Archivable = false;
    v38.Parent = workspace.Terrain;
    v38.WorldPosition = p36;

    return v38;
end;

local function burst(p39, p40) -- Line: 120
    if not p39 then
        return;
    end;

    for i, v in pairs(p40) do
        local v41 = p39:FindFirstChild(i);

        if v41 and (v41:IsA("ParticleEmitter") and v > 0) then
            v41:Emit(v);
        end;
    end;
end;

local function setRates(p42, p43) -- Line: 132
    if not p42 then
        return;
    end;

    for i, v in pairs(p43) do
        local v44 = p42:FindFirstChild(i);

        if v44 and v44:IsA("ParticleEmitter") then
            v44.Rate = v;
        end;
    end;
end;

local function emitter(p45, p46) -- Line: 144
    -- upvalues: u9 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = p46.Texture or "rbxassetid://131254716151829";

    if p46.Flipbook then
        ParticleEmitter.FlipbookLayout = p46.Flipbook;
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot;
    end;

    ParticleEmitter.Color = ColorSequence.new(p46.Colour or u9, p46.EndColour or (p46.Colour or u9));
    ParticleEmitter.LightEmission = p46.Light or 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Brightness = p46.Brightness or 1.5;
    ParticleEmitter.Size = p46.Size or NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Transparency = p46.Transparency or NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = p46.Lifetime or NumberRange.new(0.4, 0.8);
    ParticleEmitter.Speed = p46.Speed or NumberRange.new(1, 3);
    ParticleEmitter.SpreadAngle = p46.Spread or Vector2.new(180, 180);
    ParticleEmitter.Rotation = p46.Rotation or NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = p46.RotSpeed or NumberRange.new(-60, 60);
    ParticleEmitter.Acceleration = p46.Acceleration or Vector3.new(0, 0, 0);
    ParticleEmitter.Drag = p46.Drag or 0;
    ParticleEmitter.LockedToPart = p46.Locked or false;
    ParticleEmitter.ZOffset = p46.ZOffset or 0;
    ParticleEmitter.Rate = p46.Rate or 0;
    ParticleEmitter:SetAttribute("SpeedScaled", true);

    if p46.Shape then
        ParticleEmitter.Shape = p46.Shape;
        ParticleEmitter.ShapeStyle = p46.ShapeStyle or Enum.ParticleEmitterShapeStyle.Volume;
    end;

    ParticleEmitter.Parent = p45;

    return ParticleEmitter;
end;

local function mistSettings(p47, p48, p49) -- Line: 176
    -- upvalues: u9 (copy), u12 (copy)
    return {
        Texture = "rbxassetid://71439129372484",
        Light = 0.6,
        Brightness = 1,
        Flipbook = Enum.ParticleFlipbookLayout.Grid4x4,
        Colour = u9,
        EndColour = u12,
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p48 * 0.5), NumberSequenceKeypoint.new(1, p48) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.7), NumberSequenceKeypoint.new(1, 1) }),
        Lifetime = NumberRange.new(p49 * 0.7, p49),
        Speed = NumberRange.new(0.2, 0.8),
        Rate = p47
    };
end;

local function moteSettings(p50, p51) -- Line: 192
    -- upvalues: u6 (copy), u9 (copy)
    return {
        Texture = "rbxassetid://131254716151829",
        Flipbook = Enum.ParticleFlipbookLayout.Grid2x2,
        Colour = u6,
        EndColour = u9,
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p51), NumberSequenceKeypoint.new(1, 0) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
        Lifetime = NumberRange.new(0.3, 0.7),
        Speed = NumberRange.new(0.5, 2.5),
        Rate = p50
    };
end;

local function setVisibility(p52, p53) -- Line: 206
    for _, v in ipairs(p52) do
        if v.Parent then
            v.Transparency = 1 - (1 - (v:GetAttribute("BaseTransparency") or 0)) * p53;
        end;
    end;
end;

local function light(p54, p55, p56) -- Line: 215
    -- upvalues: u9 (copy)
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u9;
    PointLight.Brightness = p55;
    PointLight.Range = p56;
    PointLight.Shadows = false;
    PointLight.Parent = p54;

    return PointLight;
end;

local function trail(p57, p58, p59, p60, p61) -- Line: 225
    -- upvalues: u6 (copy), u12 (copy)
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = p58;
    Trail.Attachment1 = p59;
    Trail.Texture = "rbxassetid://124148073761082";
    Trail.TextureMode = Enum.TextureMode.Stretch;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.Brightness = 2;
    Trail.FaceCamera = true;
    Trail.Lifetime = p60;
    Trail.MinLength = 0.05;
    Trail.Color = ColorSequence.new(u6, u12);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.6, 0.55), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, p61 or 0) });
    Trail.Parent = p57;

    return Trail;
end;

local function attachment(p62, p63) -- Line: 244
    local Attachment = Instance.new("Attachment");
    Attachment.Position = p63 or Vector3.new(0, 0, 0);
    Attachment.Parent = p62;

    return Attachment;
end;

local function flash(p64, p65, p66, p67, p68) -- Line: 251
    -- upvalues: GameSpeed (copy), emitter (copy), u6 (copy), u12 (copy), FX (copy), Debris (copy)
    local math_max_ret = math.max(p68 or 0.35, 0.2);
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p64;
    local v69 = GameSpeed.Time(p67 or 0.35);
    emitter(Attachment, {
        Texture = "rbxassetid://80076016664284",
        Light = 1,
        Brightness = 2,
        Colour = p66 or u6,
        EndColour = u12,
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p65 * 0.35), NumberSequenceKeypoint.new(0.3, p65 * 0.55), NumberSequenceKeypoint.new(1, p65 * 0.6) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, math_max_ret), NumberSequenceKeypoint.new(1, 1) }),
        Lifetime = NumberRange.new(v69),
        Speed = NumberRange.new(0),
        RotSpeed = NumberRange.new(0)
    }):Emit(1);
    local v70 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit") and FX.SoulLich:FindFirstChild("Kit").Hit:FindFirstChild("Burst");

    if v70 and p65 >= 2 then
        local v71 = v70:Clone();
        v71.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p65 * 0.3), NumberSequenceKeypoint.new(1, p65 * 0.55) });
        v71.Lifetime = NumberRange.new(v69 * 1.2);
        v71.Color = ColorSequence.new(p66 or u6, u12);
        v71:SetAttribute("SpeedScaled", true);
        v71.Parent = Attachment;
        v71:Emit(1);
    end;

    Debris:AddItem(Attachment, v69 * 1.3 + 0.1);

    return Attachment;
end;

local function shockRing(p72, p73, p74, p75, p76) -- Line: 286
    -- upvalues: FX (copy), GameSpeed (copy), u6 (copy), u9 (copy), u12 (copy), Debris (copy)
    local v77 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Ground") and FX.SoulLich:FindFirstChild("Kit").Ground:FindFirstChild("Ring");

    if not v77 then
        return;
    end;

    local v78 = p75 and (p76 and (p76.Magnitude > 0.01 and p76.Unit)) or Vector3.new(0, 1, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    local v79 = math.abs(v78.Y) > 0.95 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    Attachment.WorldCFrame = CFrame.lookAt(p72, p72 + v79) * CFrame.Angles(0, 0, 0);
    Attachment.WorldCFrame = CFrame.fromMatrix(p72, v79:Cross(v78).Unit, v78);
    local v80 = GameSpeed.Time(p74);

    for _, v in ipairs({
        { p73, 0.05, u6 },
        { p73 * 1.25, 0.45, u9 }
    }) do
        local v81 = v77:Clone();
        v81.EmissionDirection = Enum.NormalId.Top;
        v81.Lifetime = NumberRange.new(v80);
        v81.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, v[1] * 0.12), NumberSequenceKeypoint.new(0.35, v[1] * 0.4), NumberSequenceKeypoint.new(1, v[1] * 0.5) });
        v81.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v[2]), NumberSequenceKeypoint.new(0.6, 0.35 + v[2] * 0.5), NumberSequenceKeypoint.new(1, 1) });
        v81.Color = ColorSequence.new(v[3], u12);
        v81:SetAttribute("SpeedScaled", true);
        v81.Parent = Attachment;
        v81:Emit(1);
    end;

    Debris:AddItem(Attachment, v80 + 0.2);
end;

local function hitBurst(p82, p83) -- Line: 313
    -- upvalues: holder (copy), burst (copy), Debris (copy), GameSpeed (copy), flash (copy), u6 (copy), u9 (copy)
    local v84 = p83 or 1;
    local v85 = holder("Hit", p82);
    burst(v85, {
        Burst = 1,
        Shards = math.round(18 * v84),
        Smoke = math.round(4 * v84)
    });

    if v85 then
        Debris:AddItem(v85, GameSpeed.Time(2.5));
    end;

    flash(p82, 3.2 * v84, u6, 0.3, 0.1);
    flash(p82, 5 * v84, u9, 0.45, 0.55);
end;

local function track(u86, u87, u88) -- Line: 324
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u89 = GameSpeed.Clock();
    local u90 = nil;
    u90 = RunService.Heartbeat:Connect(function() -- Line: 327
        -- upvalues: GameSpeed (ref), u89 (copy), u86 (copy), u90 (ref), u88 (copy), u87 (copy)
        local v91 = GameSpeed.Clock() - u89;

        if u86 > v91 then
            u87(v91);

            return;
        end;

        u90:Disconnect();

        if u88 then
            u88();
        end;
    end);

    return u90;
end;

local function ease(p92) -- Line: 341
    local math_clamp_ret = math.clamp(p92, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function oval(p93, p94, p95, p96) -- Line: 346
    -- upvalues: part (copy)
    local v97 = part(Enum.PartType.Block, p93, p94, p95, p96);
    local SpecialMesh = Instance.new("SpecialMesh");
    SpecialMesh.MeshType = Enum.MeshType.Sphere;
    SpecialMesh.Parent = v97;

    return v97;
end;

local _, v98, v99 = Color3.fromRGB(226, 246, 255):ToHSV();
local u100;

if v98 < 0.08 then
    u100 = Color3.fromHSV(0.39, math.min(1, v98 + 0.1), v99);
else
    u100 = Color3.fromHSV(0.39, math.clamp(v98 * 0.9, 0, 1), v99);
end;

local function wedge(p101, p102, p103, p104) -- Line: 356
    local WedgePart = Instance.new("WedgePart");
    WedgePart.Size = p101;
    WedgePart.Color = p102;
    WedgePart.Transparency = p103;
    WedgePart.Material = Enum.Material.Neon;
    WedgePart.Anchored = true;
    WedgePart.CanCollide = false;
    WedgePart.CanQuery = false;
    WedgePart.CanTouch = false;
    WedgePart.CastShadow = false;
    WedgePart:SetAttribute("BaseTransparency", p103);
    local v105 = p104 or workspace:FindFirstChild("SoulWardenFX");

    if not v105 then
        v105 = Instance.new("Folder");
        v105.Name = "SoulWardenFX";
        v105.Archivable = false;
        v105.Parent = workspace;
    end;

    WedgePart.Parent = v105;

    return WedgePart;
end;

local function buildSpear() -- Line: 372
    -- upvalues: part (copy), u6 (copy), wedge (copy), u100 (copy), u9 (copy), u15 (copy)
    local Model = Instance.new("Model");
    Model.Name = "SoulSpear";
    local v106 = part(Enum.PartType.Block, Vector3.new(0.1, 0.1, 0.1), u6, 1, Model);
    v106:SetAttribute("BaseTransparency", 1);
    Model.PrimaryPart = v106;
    local u107 = {};

    local function add(p108, p109) -- Line: 379
        -- upvalues: Model (copy), u107 (copy)
        p108.Parent = Model;
        p108.CFrame = p109;
        table.insert(u107, p108);

        return p108;
    end;

    local function blade(p110, p111, p112, p113, p114, p115) -- Line: 385
        -- upvalues: wedge (ref), Model (copy), u107 (copy)
        local v116 = wedge(Vector3.new(p113, p112, p111), p114, p115);
        local v117 = p110 * CFrame.new(0, p112 / 2, -p111 / 2);
        v116.Parent = Model;
        v116.CFrame = v117;
        table.insert(u107, v116);
        local v118 = wedge(Vector3.new(p113, p112, p111), p114, p115);
        local v119 = p110 * CFrame.new(0, -p112 / 2, -p111 / 2) * CFrame.Angles(0, 0, 3.141592653589793);
        v118.Parent = Model;
        v118.CFrame = v119;
        table.insert(u107, v118);
    end;

    local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
    local CFrame_Angles_ret2 = CFrame.Angles(0, 0, 1.5707963267948966);
    local CFrame_Angles_ret3 = CFrame.Angles(0, 3.141592653589793, 0);

    local function lozenge(p120, p121, p122, p123, p124, p125, p126) -- Line: 392
        -- upvalues: blade (copy), CFrame_Angles_ret3 (copy)
        blade(p120, p121, p123, p124, p125, p126);
        blade(p120 * CFrame_Angles_ret3, p122, p123, p124, p125, p126);
    end;

    local CFrame_new_ret = CFrame.new(0, 0, -2.3);
    local v127 = u100;
    blade(CFrame_new_ret, 3.1, 0.15, 0.05, v127, 0.02);
    blade(CFrame_new_ret * CFrame_Angles_ret3, 1.25, 0.15, 0.05, v127, 0.02);
    local v128 = CFrame.new(0, 0, -2.3) * CFrame_Angles_ret2;
    local v129 = u100;
    blade(v128, 2.8, 0.06, 0.04, v129, 0.15);
    blade(v128 * CFrame_Angles_ret3, 1, 0.06, 0.04, v129, 0.15);
    local CFrame_new_ret2 = CFrame.new(0, 0, -2.2);
    local v130 = u9;
    blade(CFrame_new_ret2, 3.3, 0.3, 0.02, v130, 0.88);
    blade(CFrame_new_ret2 * CFrame_Angles_ret3, 1.6, 0.3, 0.02, v130, 0.88);
    local v131 = CFrame.new(0, 0, -2.2) * CFrame_Angles_ret2;
    local v132 = u9;
    blade(v131, 3, 0.15, 0.02, v132, 0.9);
    blade(v131 * CFrame_Angles_ret3, 1.4, 0.15, 0.02, v132, 0.9);
    local v133 = {
        {
            0.16,
            -3.2,
            2,
            -1.5,
            u100,
            0.35,
            false
        },
        {
            0.24,
            -2.75,
            1.5,
            -3,
            u15,
            0.5,
            false
        },
        {
            0.11,
            -2.7,
            2.9,
            -1.2,
            u15,
            0.42,
            true
        },
        {
            0.19,
            -2.4,
            2.3,
            -2.2,
            u100,
            0.5,
            true
        },
        {
            0.27,
            -2.15,
            1.7,
            -3.5,
            u15,
            0.55,
            true
        },
        {
            0.34,
            -1.95,
            1.15,
            -5,
            u100,
            0.62,
            true
        }
    };

    for _, v in ipairs({ 1, -1 }) do
        local v134 = v;

        for i, v2 in ipairs(v133) do
            local CFrame_new_ret3 = CFrame.new(0, v2[1] * v134, v2[2] + (v134 == 1 and 0 or 0.12) * (i % 2));

            if v2[7] then
                CFrame_new_ret3 = CFrame_new_ret3 * CFrame_Angles_ret3;
            end;

            blade(CFrame_new_ret3 * CFrame.Angles(math.rad(v2[4] * v134 * (v2[7] and 1 or -1) * -1), 0, 0), v2[3], 0.03, 0.025, v2[5], v2[6]);
        end;

        blade(CFrame.new(0.09 * v134, 0, -2.5) * CFrame_Angles_ret2 * CFrame_Angles_ret3 * CFrame.Angles(math.rad(-2 * v134), 0, 0), 2.1, 0.03, 0.025, u15, 0.45);
        blade(CFrame.new(0.16 * v134, 0, -2.2) * CFrame_Angles_ret2 * CFrame_Angles_ret3 * CFrame.Angles(math.rad(-3.5 * v134), 0, 0), 1.3, 0.03, 0.025, u100, 0.55);
    end;

    local v135 = part(Enum.PartType.Cylinder, Vector3.new(5.9, 0.09, 0.09), u100, 0.05);
    local v136 = CFrame.new(0, 0, 0.65) * CFrame_Angles_ret;
    v135.Parent = Model;
    v135.CFrame = v136;
    table.insert(u107, v135);
    local v137 = part(Enum.PartType.Cylinder, Vector3.new(5.6, 0.26, 0.26), u9, 0.86);
    local v138 = CFrame.new(0, 0, 0.55) * CFrame_Angles_ret;
    v137.Parent = Model;
    v137.CFrame = v138;
    table.insert(u107, v137);

    for i, v in ipairs({ { 0.07, 0.04, -0.6, 2.6 }, { -0.06, 0.05, 1.2, 2.2 }, { 0.03, -0.08, 2.4, 1.6 }, { -0.05, -0.06, -1.3, 1.4 } }) do
        local Vector3_new_ret = Vector3.new(0.035, 0.035, v[4]);
        local v139 = part(Enum.PartType.Block, Vector3_new_ret, i % 2 == 0 and u15 or u100, 0.35, nil);
        local SpecialMesh = Instance.new("SpecialMesh");
        SpecialMesh.MeshType = Enum.MeshType.Sphere;
        SpecialMesh.Parent = v139;
        local CFrame_new_ret3 = CFrame.new(v[1], v[2], v[3]);
        v139.Parent = Model;
        v139.CFrame = CFrame_new_ret3;
        table.insert(u107, v139);
    end;

    blade(CFrame.new(0, 0, 3.55) * CFrame_Angles_ret3, 0.75, 0.08, 0.04, u100, 0.1);
    blade(CFrame.new(0, 0, 3.55) * CFrame_Angles_ret3 * CFrame_Angles_ret2, 0.75, 0.08, 0.04, u100, 0.1);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, -4.2);
    Attachment.Parent = v106;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, 0, 0.6);
    Attachment2.Parent = v106;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = Vector3.new(0, 0.5, -2.5);
    Attachment3.Parent = v106;
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Position = Vector3.new(0, -0.5, -2.5);
    Attachment4.Parent = v106;
    local Attachment5 = Instance.new("Attachment");
    Attachment5.Position = Vector3.new(0, 0.18, 3.1);
    Attachment5.Parent = v106;
    local Attachment6 = Instance.new("Attachment");
    Attachment6.Position = Vector3.new(0, -0.18, 3.1);
    Attachment6.Parent = v106;
    local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

    if not SoulWardenFX then
        SoulWardenFX = Instance.new("Folder");
        SoulWardenFX.Name = "SoulWardenFX";
        SoulWardenFX.Archivable = false;
        SoulWardenFX.Parent = workspace;
    end;

    Model.Parent = SoulWardenFX;

    return Model, u107, {
        Head = Attachment,
        Middle = Attachment2,
        Top = Attachment3,
        Bottom = Attachment4,
        TailTop = Attachment5,
        TailBottom = Attachment6,
        Root = v106
    };
end;

local function stickPoint(p140, p141, p142) -- Line: 438
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { p140 };
    local v143 = p142.Position - p141;
    local v144;

    if v143.Magnitude > 0.1 then
        v144 = workspace:Raycast(p141, v143 * 1.5, RaycastParams_new_ret);
    else
        v144 = false;
    end;

    if v144 then
        return v144.Position;
    end;

    return p142.Position - v143.Unit * 0.6;
end;

function u16.SoulCue(p145, p146, p147, p148) -- Line: 450
    -- upvalues: FX (copy)
    if p147 then
        local HumanoidRootPart = p147:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            p147 = HumanoidRootPart;
        elseif p147 then
            p147 = p147:FindFirstChild("Torso") or p147:FindFirstChild("UpperTorso") or (p147:FindFirstChild("HumanoidRootPart") or p147.PrimaryPart);
        end;
    end;

    if p147 then
        p145:PlayOnBeat(FX.Sounds:FindFirstChild(p146), p147, p148 or 0);
    end;
end;

function u16.SoulSpear(p149, u150, u151, p152, p153, p154) -- Line: 457
    -- upvalues: buildSpear (copy), setVisibility (copy), emitter (copy), mistSettings (copy), moteSettings (copy), u9 (copy), part (copy), u12 (copy), trail (copy), lanternPoint (copy), stickPoint (copy), hitBurst (copy), shockRing (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy), RunService (copy)
    local u155;

    if u151 then
        u155 = u151:FindFirstChild("Torso") or u151:FindFirstChild("UpperTorso") or (u151:FindFirstChild("HumanoidRootPart") or u151.PrimaryPart);
    else
        u155 = u151;
    end;

    if not (u150 and u155) then
        return;
    end;

    local u156 = p152 or 3.8;
    local u157 = p153 or 0.22;
    local u158 = p154 or 0.45;
    local math_max_ret = math.max(u158 + 0.4, u156 - 1.05);
    p149:SoulCue("SoulwardenSpearDraw", u150, u158);
    p149:SoulCue("SoulwardenSpearThrow", u150, u156);
    p149:SoulCue("SoulwardenSpearImpact", u151, u156 + u157);
    local u159, u160, v161 = buildSpear();
    setVisibility(u160, 0);
    local CFrame_new = CFrame.new;
    local v162;

    if u150 then
        v162 = u150:FindFirstChild("Right Arm");
    else
        v162 = u150;
    end;

    local v163 = v162 and v162.CFrame * Vector3.new(0, -1.15, 0);

    if not v163 then
        if u150 then
            v163 = u150:FindFirstChild("Torso") or u150:FindFirstChild("UpperTorso") or (u150:FindFirstChild("HumanoidRootPart") or u150.PrimaryPart);
        else
            v163 = u150;
        end;

        if v163 then
            local v164;

            if u150 then
                v164 = u150:FindFirstChild("Torso") or u150:FindFirstChild("UpperTorso") or (u150:FindFirstChild("HumanoidRootPart") or u150.PrimaryPart);
            else
                v164 = u150;
            end;

            v163 = v164.Position;
        end;
    end;

    u159:PivotTo(CFrame_new(v163));
    local u165 = emitter(v161.Head, (mistSettings(0, 1.6, 0.9)));
    local u166 = emitter(v161.Head, (moteSettings(0, 0.22)));
    local u167 = emitter(v161.Middle, (mistSettings(0, 0.9, 0.6)));
    u167.Shape = Enum.ParticleEmitterShape.Box;
    local Root = v161.Root;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u9;
    PointLight.Brightness = 0;
    PointLight.Range = 10;
    PointLight.Shadows = false;
    PointLight.Parent = Root;
    local u168 = part(Enum.PartType.Ball, Vector3.new(0.2, 0.2, 0.2), u9, 0.6);
    local PointLight2 = Instance.new("PointLight");
    PointLight2.Color = u9;
    PointLight2.Brightness = 0;
    PointLight2.Range = 12;
    PointLight2.Shadows = false;
    PointLight2.Parent = u168;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = u168;
    local u169 = emitter(Attachment, (mistSettings(0, 1.2, 0.8)));
    local Beam = Instance.new("Beam");
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, 0, 0);
    Attachment2.Parent = u168;
    Beam.Attachment0 = Attachment2;
    Beam.Attachment1 = v161.Head;
    Beam.Texture = "rbxassetid://123637617050913";
    Beam.TextureLength = 3;
    Beam.TextureSpeed = 2.5;
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.Brightness = 1.2;
    Beam.FaceCamera = true;
    Beam.Color = ColorSequence.new(u9, u12);
    Beam.Width0 = 0.35;
    Beam.Width1 = 0.18;
    Beam.Transparency = NumberSequence.new(1);
    Beam.Parent = Attachment2;
    local u170 = { trail(v161.Root, v161.Top, v161.Bottom, 0.32, 0), (trail(v161.Root, v161.TailTop, v161.TailBottom, 0.22, 0)) };

    for _, v in ipairs(u170) do
        v.Enabled = false;
    end;

    local u171 = Vector3.new(0, 0, -1);
    local u172 = nil;
    local u173 = nil;
    local u174 = false;
    local u175 = u156 + u157 + 3;

    local function u194(p176) -- Line: 507
        -- upvalues: lanternPoint (ref), u150 (copy), u155 (copy), u168 (copy), u156 (ref), u158 (ref), math_max_ret (copy), setVisibility (ref), u160 (copy), u171 (ref), u159 (copy), Beam (copy), PointLight2 (copy), u169 (copy), u165 (copy), u167 (copy), u166 (copy), PointLight (copy), u157 (ref), u172 (ref), u170 (copy), u173 (ref), stickPoint (ref), u151 (copy), hitBurst (ref), shockRing (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), u174 (ref)
        local v177 = lanternPoint(u150) or u155.Position;
        local v178 = u150;
        local v179;

        if v178 then
            v179 = v178:FindFirstChild("Right Arm");
        else
            v179 = v178;
        end;

        local v180 = v179 and v179.CFrame * Vector3.new(0, -1.15, 0);

        if not v180 then
            if v178 then
                v180 = v178:FindFirstChild("Torso") or v178:FindFirstChild("UpperTorso") or (v178:FindFirstChild("HumanoidRootPart") or v178.PrimaryPart);
            else
                v180 = v178;
            end;

            if v180 then
                if v178 then
                    v178 = v178:FindFirstChild("Torso") or v178:FindFirstChild("UpperTorso") or (v178:FindFirstChild("HumanoidRootPart") or v178.PrimaryPart);
                end;

                v180 = v178.Position;
            end;
        end;

        u168.Position = v177;

        if p176 >= u156 then
            if p176 >= u156 + u157 then
                if not u173 then
                    for _, v in ipairs(u170) do
                        v.Enabled = false;
                    end;

                    u165.Rate = 5;
                    u166.Rate = 4;
                    u167.Rate = 6;
                    PointLight.Brightness = 1.5;
                    local v181 = stickPoint(u151, u172 or u155.Position - u171 * 6, u155) + u171 * 1.4;
                    local CFrame_lookAt_ret = CFrame.lookAt(v181 - u171 * 5.4, v181);
                    u173 = u155.CFrame:ToObjectSpace(CFrame_lookAt_ret);
                    hitBurst(v181 - u171 * 1.4, 1.3);
                    shockRing(v181 - u171 * 1.4, 5, 0.4, true, -u171);
                    local v182 = holder("Hit", u155.Position);
                    burst(v182, {
                        Slash = 1
                    });

                    if v182 then
                        Debris:AddItem(v182, GameSpeed.Time(2));
                    end;
                end;

                if u155.Parent then
                    u159:PivotTo(u155.CFrame * u173);
                end;

                local math_clamp_ret = math.clamp((p176 - u156 - u157 - 2.2) / 0.6, 0, 1);
                local v183 = 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                setVisibility(u160, v183);

                if v183 <= 0 and not u174 then
                    u174 = true;
                    u165.Rate = 0;
                    u166.Rate = 0;
                    u167.Rate = 0;
                    u165:Emit(6);
                end;

                return;
            end;

            if not u172 then
                u172 = u159:GetPivot().Position;

                for _, v in ipairs(u170) do
                    v.Enabled = true;
                end;

                Beam.Transparency = NumberSequence.new(1);
                u168.Transparency = 1;
                PointLight2.Brightness = 0;
                u169.Rate = 0;
                u165.Rate = 70;
                u167.Rate = 40;
                u166.Rate = 60;
                PointLight.Brightness = 4;
                setVisibility(u160, 1);
            end;

            local v184 = u155.Parent and u155.Position or u172;
            local v185 = v184 - u172;

            if v185.Magnitude > 0.05 then
                u171 = v185.Unit;
            end;

            local math_clamp_ret = math.clamp((p176 - u156) / u157, 0, 1);
            local v186 = u172:Lerp(v184, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            u159:PivotTo(CFrame.lookAt(v186 - u171 * 5.4, v186));

            return;
        end;

        local math_clamp_ret = math.clamp((p176 - u158) / (math_max_ret - u158), 0, 1);
        local v187 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        local math_clamp_ret2 = math.clamp((p176 - u158) / 0.5, 0, 1);
        setVisibility(u160, math_clamp_ret2 * (0.25 + 0.75 * v187));
        local v188 = v177 - v180;
        local v189 = u155.Position - v180;
        local math_clamp_ret3 = math.clamp((p176 - math_max_ret) / 0.6, 0, 1);
        local v190 = math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
        local v191 = v188.Magnitude > 0.05 and v188.Unit or u171;

        if v189.Magnitude > 0.05 then
            v191 = v191:Lerp(v189.Unit, v190);
        end;

        if v191.Magnitude > 0.01 then
            u171 = v191.Unit;
        end;

        local v192 = (1 - v187) * 2.4 * (1 - v190);
        u159:PivotTo(CFrame.lookAt(v180 + u171 * v192, v180 + u171 * (v192 + 1)));
        local v193 = math_clamp_ret2 * (1 - v190);
        Beam.Transparency = NumberSequence.new(1 - 0.5 * v193);
        u168.Size = Vector3.new(1, 1, 1) * (0.3 + 0.5 * v193);
        u168.Transparency = 1 - 0.4 * v193;
        PointLight2.Brightness = 3 * v193;
        u169.Rate = 18 * v193;
        u165.Rate = 6 + 10 * v187;
        u167.Rate = math_clamp_ret2 * 14;
        u166.Rate = 10 * v187;
        PointLight.Brightness = 2 * v187;
    end;

    local function u195() -- Line: 593
        -- upvalues: u159 (copy), u168 (copy)
        u159:Destroy();
        u168:Destroy();
    end;

    local u196 = GameSpeed.Clock();
    local u197 = nil;
    u197 = RunService.Heartbeat:Connect(function() -- Line: 327
        -- upvalues: GameSpeed (ref), u196 (copy), u175 (copy), u197 (ref), u195 (copy), u194 (copy)
        local v198 = GameSpeed.Clock() - u196;

        if u175 > v198 then
            u194(v198);

            return;
        end;

        u197:Disconnect();

        if u195 then
            u195();
        end;
    end);
end;

local function halo(p199, p200, p201, p202, p203) -- Line: 599
    -- upvalues: emitter (copy), u12 (copy)
    p199.Transparency = 1;
    p199:SetAttribute("BaseTransparency", 1);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = p199;

    return emitter(Attachment, {
        Texture = "rbxassetid://80076016664284",
        Light = 1,
        Brightness = 1.6,
        Locked = true,
        Colour = p201,
        EndColour = u12,
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p200), NumberSequenceKeypoint.new(1, p200 * 1.15) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, p202), NumberSequenceKeypoint.new(1, 1) }),
        Lifetime = NumberRange.new(0.18, 0.26),
        Speed = NumberRange.new(0),
        RotSpeed = NumberRange.new(-90, 90),
        Rate = p203 or 30
    });
end;

local function buildOrb(p204) -- Line: 619
    -- upvalues: part (copy), u6 (copy), u9 (copy), u12 (copy), halo (copy), emitter (copy), moteSettings (copy), mistSettings (copy), trail (copy)
    local v205 = part(Enum.PartType.Ball, Vector3.new(1, 1, 1) * p204, u6, 0.3);
    local v206 = part(Enum.PartType.Ball, Vector3.new(1, 1, 1) * p204 * 1.7, u9, 0.62);
    local v207 = part(Enum.PartType.Ball, Vector3.new(1, 1, 1) * p204 * 2.6, u12, 0.86);
    local v208 = halo(v206, 2.2, u9, 0.25, 30);
    v207.Transparency = 1;
    v207:SetAttribute("BaseTransparency", 1);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = v205;
    local v209 = emitter(Attachment, (moteSettings(0, 0.18)));
    v209.Speed = NumberRange.new(0.3, 1.2);
    local v210 = emitter(Attachment, (mistSettings(0, 1, 0.6)));
    local Vector3_new_ret = Vector3.new(0, p204 * 0.5, 0);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3_new_ret or Vector3.new(0, 0, 0);
    Attachment2.Parent = v205;
    local Vector3_new_ret2 = Vector3.new(0, -p204 * 0.5, 0);
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = Vector3_new_ret2 or Vector3.new(0, 0, 0);
    Attachment3.Parent = v205;
    local v211 = trail(v205, Attachment2, Attachment3, 0.35, 0);
    v211.Enabled = false;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u9;
    PointLight.Brightness = 2;
    PointLight.Range = 10;
    PointLight.Shadows = false;
    PointLight.Parent = v205;

    return {
        ShellGlow = v208,
        Core = v205,
        Shell = v206,
        Halo = v207,
        Motes = v209,
        Mist = v210,
        Tail = v211,
        Light = PointLight,
        Top = Attachment2,
        Bottom = Attachment3
    };
end;

local function placeOrb(p212, p213, p214, p215) -- Line: 638
    p212.Core.Size = Vector3.new(1, 1, 1) * p214;
    p212.Shell.Size = Vector3.new(1, 1, 1) * p214 * (math.sin(p215 * 9) * 0.12 + 1.7);
    p212.Halo.Size = Vector3.new(1, 1, 1) * p214 * (math.sin(p215 * 5) * 0.2 + 2.6);
    p212.Core.CFrame = CFrame.new(p213) * CFrame.Angles(0, p215 * 3, 0);
    p212.Shell.CFrame = CFrame.new(p213) * CFrame.Angles(p215 * 2, 0, p215);
    p212.Halo.Position = p213;
    p212.Top.Position = Vector3.new(0, p214 * 0.45, 0);
    p212.Bottom.Position = Vector3.new(0, -p214 * 0.45, 0);
end;

local function destroyOrb(p216) -- Line: 649
    for _, v in ipairs({ "Core", "Shell", "Halo" }) do
        if p216[v] then
            p216[v]:Destroy();
        end;
    end;
end;

function u16.SoulOrb(p217, u218, p219, p220, p221, p222, p223) -- Line: 657
    -- upvalues: buildOrb (copy), holder (copy), lanternPoint (copy), setRates (copy), placeOrb (copy), burst (copy), flash (copy), u6 (copy), hitBurst (copy), shockRing (copy), groundBelow (copy), ignoreList (copy), Debris (copy), GameSpeed (copy), destroyOrb (copy), RunService (copy)
    local u224;

    if p219 then
        u224 = p219:FindFirstChild("Torso") or p219:FindFirstChild("UpperTorso") or (p219:FindFirstChild("HumanoidRootPart") or p219.PrimaryPart);
    else
        u224 = p219;
    end;

    if not (u218 and u224) then
        return;
    end;

    local u225 = p220 or 1.9;
    local u226 = p221 or 0.3;
    local u227 = p222 or 0.25;
    local u228 = p223 or 0.35;
    p217:SoulCue("SoulwardenOrbGather", u218, u225);
    p217:SoulCue("SoulwardenOrbToss", u218, u225);
    p217:SoulCue("SoulwardenOrbImpact", p219, u225 + u226 + u227);
    local u229 = buildOrb(0.1);
    u229.ShellGlow.Rate = 0;
    local u230 = holder("Charge", lanternPoint(u218) or u224.Position);
    local u231 = {
        Tongues = 70,
        Glow = 22,
        Core = 26
    };

    local function feed(p232, p233) -- Line: 673
        -- upvalues: u230 (copy), setRates (ref)
        if u230 then
            u230.WorldPosition = p232;
            setRates(u230, {
                Tongues = 70 * p233,
                Glow = 22 * p233,
                Core = 26 * p233
            });
        end;
    end;

    local u234 = holder("Gather", lanternPoint(u218) or u224.Position);
    local u235 = nil;
    local u236 = nil;
    local u237 = false;
    local u238 = u225 + u226 + u227 + 0.1;

    local function u249(p239) -- Line: 682
        -- upvalues: lanternPoint (ref), u218 (copy), u224 (copy), u225 (ref), u228 (ref), placeOrb (ref), u229 (copy), u230 (copy), setRates (ref), u231 (copy), u234 (copy), burst (ref), u226 (ref), u236 (ref), u235 (ref), flash (ref), u6 (ref), u227 (ref), u237 (ref), hitBurst (ref), shockRing (ref), groundBelow (ref), ignoreList (ref), holder (ref), Debris (ref), GameSpeed (ref)
        local v240 = lanternPoint(u218) or u224.Position;
        local v241 = u218;
        local v242;

        if v241 then
            v242 = v241:FindFirstChild("Right Arm");
        else
            v242 = v241;
        end;

        local v243 = v242 and v242.CFrame * Vector3.new(0, -1.15, 0);

        if not v243 then
            if v241 then
                v243 = v241:FindFirstChild("Torso") or v241:FindFirstChild("UpperTorso") or (v241:FindFirstChild("HumanoidRootPart") or v241.PrimaryPart);
            else
                v243 = v241;
            end;

            if v243 then
                if v241 then
                    v241 = v241:FindFirstChild("Torso") or v241:FindFirstChild("UpperTorso") or (v241:FindFirstChild("HumanoidRootPart") or v241.PrimaryPart);
                end;

                v243 = v241.Position;
            end;
        end;

        if p239 < u225 then
            local math_clamp_ret = math.clamp((p239 - u228) / (u225 - u228 - 0.2), 0, 1);
            local v244 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            local math_clamp_ret2 = math.clamp((p239 - u228 - 0.6) / 0.6, 0, 1);
            local v245 = v240:Lerp(v243, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            placeOrb(u229, v245, 0.08 + 0.62 * v244, p239);

            if u230 then
                u230.WorldPosition = v245;
                setRates(u230, {
                    Tongues = u231.Tongues * v244,
                    Glow = u231.Glow * v244,
                    Core = u231.Core * v244
                });
            end;

            u229.Motes.Rate = 30 * v244;
            u229.ShellGlow.Rate = 30 * v244;
            u229.Mist.Rate = 10 * v244;
            u229.Light.Brightness = 1 + 3 * v244;

            if u234 then
                u234.WorldPosition = v245;
                burst(u234, {
                    Motes = v244 > 0 and 1 or 0
                });
            end;
        elseif p239 < u225 + u226 then
            if not u236 then
                u236 = u229.Core.Position;
                u235 = u236 + Vector3.new(0, 6.5, 0) + (u224.Position - u236) * 0.25;
                u229.Tail.Enabled = true;
                u229.Motes.Rate = 50;
                flash(u236, 2.4, u6, 0.25, 0.2);
            end;

            placeOrb(u229, u236:Lerp(u235, 1 - (1 - (p239 - u225) / u226) ^ 3), 0.7, p239);
            local Position = u229.Core.Position;

            if u230 then
                u230.WorldPosition = Position;
                setRates(u230, {
                    Tongues = u231.Tongues * 1,
                    Glow = u231.Glow * 1,
                    Core = u231.Core * 1
                });
            end;
        else
            local math_clamp_ret = math.clamp((p239 - u225 - u226) / u227, 0, 1);
            local v246 = u224.Parent and u224.Position or u235;
            local v247 = u235 + Vector3.new(0, 1.5, 0);
            placeOrb(u229, u235:Lerp(v247, math_clamp_ret):Lerp(v247:Lerp(v246, math_clamp_ret), math_clamp_ret * math_clamp_ret), 0.7 - math_clamp_ret * 0.2, p239);
            local Position = u229.Core.Position;

            if u230 then
                u230.WorldPosition = Position;
                setRates(u230, {
                    Tongues = u231.Tongues * 1,
                    Glow = u231.Glow * 1,
                    Core = u231.Core * 1
                });
            end;

            if math_clamp_ret >= 1 and not u237 then
                u237 = true;
                hitBurst(v246, 1.2);
                shockRing(groundBelow(v246, (ignoreList())) + Vector3.new(0, 0.15, 0), 9, 0.6);
                local v248 = holder("Ground", groundBelow(v246, (ignoreList())) + Vector3.new(0, 0.05, 0));
                burst(v248, {
                    Ring = 1,
                    Sparks = 30,
                    Tongues = 12,
                    Column = 8
                });

                if v248 then
                    Debris:AddItem(v248, GameSpeed.Time(2.5));
                end;
            end;
        end;
    end;

    local function u250() -- Line: 729
        -- upvalues: u237 (ref), u224 (copy), hitBurst (ref), u229 (copy), destroyOrb (ref), u234 (copy), Debris (ref), u230 (copy), setRates (ref)
        if not u237 and u224.Parent then
            hitBurst(u224.Position, 1.2);
        end;

        u229.Motes.Rate = 0;
        u229.Mist.Rate = 0;
        u229.Tail.Enabled = false;
        task.delay(0.05, function() -- Line: 736
            -- upvalues: destroyOrb (ref), u229 (ref)
            destroyOrb(u229);
        end);

        if u234 then
            Debris:AddItem(u234, 1);
        end;

        if u230 then
            setRates(u230, {
                Tongues = 0,
                Glow = 0,
                Core = 0
            });
            Debris:AddItem(u230, 1);
        end;
    end;

    local u251 = GameSpeed.Clock();
    local u252 = nil;
    u252 = RunService.Heartbeat:Connect(function() -- Line: 327
        -- upvalues: GameSpeed (ref), u251 (copy), u238 (copy), u252 (ref), u250 (copy), u249 (copy)
        local v253 = GameSpeed.Clock() - u251;

        if u238 > v253 then
            u249(v253);

            return;
        end;

        u252:Disconnect();

        if u250 then
            u250();
        end;
    end);
end;

local function buildWisp(p254) -- Line: 749
    -- upvalues: part (copy), u6 (copy), u15 (copy), halo (copy), trail (copy), u12 (copy), emitter (copy), moteSettings (copy), u9 (copy)
    local v255 = p254 or 1;
    local v256 = part(Enum.PartType.Ball, Vector3.new(0.34, 0.34, 0.34) * v255, u6, 0.25);
    local v257 = part(Enum.PartType.Ball, Vector3.new(0.7, 0.7, 0.7) * v255, u15, 0.6);
    halo(v257, 1.3 * v255, u15, 0.25, 26);
    local Vector3_new_ret = Vector3.new(0, 0.17 * v255, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3_new_ret or Vector3.new(0, 0, 0);
    Attachment.Parent = v256;
    local Vector3_new_ret2 = Vector3.new(0, -0.17 * v255, 0);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3_new_ret2 or Vector3.new(0, 0, 0);
    Attachment2.Parent = v256;
    local v258 = trail(v256, Attachment, Attachment2, 0.5, 0);
    v258.Color = ColorSequence.new(u6, u15);
    v258.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 0.55), NumberSequenceKeypoint.new(1, 0) });
    local Vector3_new_ret3 = Vector3.new(0, 0.32 * v255, 0);
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = Vector3_new_ret3 or Vector3.new(0, 0, 0);
    Attachment3.Parent = v256;
    local Vector3_new_ret4 = Vector3.new(0, -0.32 * v255, 0);
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Position = Vector3_new_ret4 or Vector3.new(0, 0, 0);
    Attachment4.Parent = v256;
    local v259 = trail(v256, Attachment3, Attachment4, 0.3, 0);
    v259.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) });
    v259.Color = ColorSequence.new(u15, u12);
    local Attachment5 = Instance.new("Attachment");
    Attachment5.Position = Vector3.new(0, 0, 0);
    Attachment5.Parent = v256;
    local v260 = emitter(Attachment5, (moteSettings(22, 0.12 * v255)));
    v260.Speed = NumberRange.new(0.2, 0.8);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u9;
    PointLight.Brightness = 1.6;
    PointLight.Range = 7;
    PointLight.Shadows = false;
    PointLight.Parent = v256;

    return {
        Head = v256,
        Shell = v257,
        Motes = v260,
        Light = PointLight,
        Tails = { v258, v259 }
    };
end;

local function placeWisp(p261, p262, p263) -- Line: 770
    p261.Head.Position = p262;
    p261.Shell.Position = p262;
    p261.Shell.Size = Vector3.new(1, 1, 1) * (p261.Shell:GetAttribute("Base") or p261.Shell.Size.X) * (math.sin(p263 * 14) * 0.12 + 1);
end;

local function endWisp(p264) -- Line: 776
    -- upvalues: Debris (copy)
    p264.Motes.Rate = 0;

    for _, v in ipairs(p264.Tails) do
        v.Enabled = false;
    end;

    p264.Head.Transparency = 1;
    p264.Shell.Transparency = 1;
    p264.Light.Enabled = false;
    Debris:AddItem(p264.Head, 1);
    Debris:AddItem(p264.Shell, 0.1);
end;

function u16.SoulWispShot(p265, u266, p267, p268, p269) -- Line: 788
    -- upvalues: GameSpeed (copy), lanternPoint (copy), flash (copy), u6 (copy), buildWisp (copy), endWisp (copy), u15 (copy), holder (copy), burst (copy), Debris (copy), RunService (copy)
    local u270;

    if p267 then
        u270 = p267:FindFirstChild("Torso") or p267:FindFirstChild("UpperTorso") or (p267:FindFirstChild("HumanoidRootPart") or p267.PrimaryPart);
    else
        u270 = p267;
    end;

    if not (u266 and u270) then
        return;
    end;

    local v271 = p268 or 1.45;
    local u272 = p269 or 0.35;
    local u273 = p267 == u266;
    p265:SoulCue("SoulwardenWispShot", u266, v271 + u272 * 0.5);
    GameSpeed.Delay(math.max(0, v271 - 0.35), function() -- Line: 797
        -- upvalues: lanternPoint (ref), u266 (copy), flash (ref), u6 (ref)
        local v274 = lanternPoint(u266);

        if v274 then
            flash(v274, 1.4, u6, 0.3, 0.3);
        end;
    end);
    GameSpeed.Delay(v271, function() -- Line: 803
        -- upvalues: lanternPoint (ref), u266 (copy), u270 (copy), buildWisp (ref), flash (ref), u6 (ref), u273 (copy), u272 (ref), endWisp (ref), u15 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), RunService (ref)
        local u275 = lanternPoint(u266) or u270.Position;
        local u276 = buildWisp(1);
        u276.Shell:SetAttribute("Base", u276.Shell.Size.X);
        flash(u275, 2, u6, 0.25, 0.15);
        local u277 = u266:FindFirstChild("HumanoidRootPart") and u266.HumanoidRootPart.CFrame.RightVector or Vector3.new(1, 0, 0);
        local u278 = u273 and u272 + 0.35 or u272;

        local function u286(p279) -- Line: 810
            -- upvalues: u278 (copy), u270 (ref), u275 (copy), u273 (ref), u277 (copy), u276 (copy)
            local v280 = p279 / u278;
            local v281 = u270.Parent and u270.Position or u275;
            local v282 = u273 and math.sin(v280 * 3.141592653589793) * 4 or math.sin(v280 * 3.141592653589793) * 1.4;
            local v283 = math.sin(v280 * 3.141592653589793 * 3) * 0.45 * (1 - v280);
            local math_clamp_ret = math.clamp(v280, 0, 1);
            local v284 = u275:Lerp(v281, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)) + Vector3.new(0, v282, 0) + u277 * v283;

            if u273 then
                v284 = v284 + u277 * math.sin(v280 * 3.141592653589793) * 2;
            end;

            local v285 = u276;
            v285.Head.Position = v284;
            v285.Shell.Position = v284;
            v285.Shell.Size = Vector3.new(1, 1, 1) * (v285.Shell:GetAttribute("Base") or v285.Shell.Size.X) * (math.sin(p279 * 14) * 0.12 + 1);
        end;

        local function u289() -- Line: 820
            -- upvalues: endWisp (ref), u276 (copy), u270 (ref), flash (ref), u15 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
            endWisp(u276);

            if u270.Parent then
                flash(u270.Position, 2.6, u15, 0.35, 0.3);
                local v287 = holder("Echo", u270.Position);
                burst(v287, {
                    Flare = 1
                });

                if v287 then
                    Debris:AddItem(v287, GameSpeed.Time(1.5));
                end;

                local v288 = holder("Hit", u270.Position);
                burst(v288, {
                    Shards = 16
                });

                if v288 then
                    Debris:AddItem(v288, GameSpeed.Time(2));
                end;
            end;
        end;

        local u290 = GameSpeed.Clock();
        local u291 = nil;
        u291 = RunService.Heartbeat:Connect(function() -- Line: 327
            -- upvalues: GameSpeed (ref), u290 (copy), u278 (copy), u291 (ref), u289 (copy), u286 (copy)
            local v292 = GameSpeed.Clock() - u290;

            if u278 > v292 then
                u286(v292);

                return;
            end;

            u291:Disconnect();

            if u289 then
                u289();
            end;
        end);
    end);
end;

function u16.SoulClap(p293, u294, p295) -- Line: 839
    -- upvalues: GameSpeed (copy), lanternPoint (copy), flash (copy), u6 (copy), u9 (copy), shockRing (copy), groundBelow (copy), ignoreList (copy), holder (copy), burst (copy), Debris (copy), part (copy), TweenService (copy)
    if not u294 then
        return;
    end;

    p293:SoulCue("SoulwardenClap", u294, p295 or 1.5);
    GameSpeed.Delay(p295 or 1.5, function() -- Line: 844
        -- upvalues: u294 (copy), lanternPoint (ref), flash (ref), u6 (ref), u9 (ref), shockRing (ref), groundBelow (ref), ignoreList (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), part (ref), TweenService (ref)
        local v296 = u294;
        local v297;

        if v296 then
            v297 = v296:FindFirstChild("Right Arm");
        else
            v297 = v296;
        end;

        local v298 = v297 and v297.CFrame * Vector3.new(0, -1.15, 0);

        if not v298 then
            if v296 then
                v298 = v296:FindFirstChild("Torso") or v296:FindFirstChild("UpperTorso") or (v296:FindFirstChild("HumanoidRootPart") or v296.PrimaryPart);
            else
                v298 = v296;
            end;

            if v298 then
                if v296 then
                    v296 = v296:FindFirstChild("Torso") or v296:FindFirstChild("UpperTorso") or (v296:FindFirstChild("HumanoidRootPart") or v296.PrimaryPart);
                end;

                v298 = v296.Position;
            end;
        end;

        local HumanoidRootPart = u294:FindFirstChild("HumanoidRootPart");

        if not (v298 and HumanoidRootPart) then
            return;
        end;

        local v299 = v298:Lerp(lanternPoint(u294) or v298, 0.15) + HumanoidRootPart.CFrame.LookVector * 0.3;
        flash(v299, 2.2, u6, 0.22, 0.05);
        flash(v299, 4.2, u9, 0.4, 0.55);
        shockRing(v299, 7, 0.45, true, HumanoidRootPart.CFrame.LookVector);
        shockRing(groundBelow(HumanoidRootPart.Position, (ignoreList())) + Vector3.new(0, 0.12, 0), 8, 0.6);
        local v300 = holder("Hit", v299);
        burst(v300, {
            Shards = 26,
            Smoke = 4
        });

        if v300 then
            Debris:AddItem(v300, GameSpeed.Time(2));
        end;

        local v301 = part(Enum.PartType.Ball, Vector3.new(0.2, 0.2, 0.2), u6, 1);
        v301.Position = v299;
        local PointLight = Instance.new("PointLight");
        PointLight.Color = u9;
        PointLight.Brightness = 6;
        PointLight.Range = 16;
        PointLight.Shadows = false;
        PointLight.Parent = v301;
        TweenService:Create(PointLight, TweenInfo.new(GameSpeed.Time(0.5)), {
            Brightness = 0
        }):Play();
        Debris:AddItem(v301, GameSpeed.Time(0.6));
    end);
end;

local function fadeRay(u302, u303) -- Line: 868
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u304 = GameSpeed.Clock();
    local u305 = nil;
    u305 = RunService.Heartbeat:Connect(function() -- Line: 871
        -- upvalues: GameSpeed (ref), u304 (copy), u302 (copy), u305 (ref), u303 (copy)
        local v306 = (GameSpeed.Clock() - u304 - 0.08) / 0.45;

        if v306 < 1 and u302.Parent then
            if v306 > 0 then
                u302.Width0 = u303 * (1 - v306);
                u302.Width1 = u303 * 0.6 * (1 - v306);
            end;

            return;
        end;

        u305:Disconnect();

        if u302.Parent then
            u302.Enabled = false;
        end;
    end);
end;

function u16.SoulLanternBurst(p307, u308, p309, p310, u311) -- Line: 887
    -- upvalues: part (copy), u6 (copy), u9 (copy), halo (copy), emitter (copy), moteSettings (copy), mistSettings (copy), holder (copy), lanternPoint (copy), setRates (copy), Debris (copy), flash (copy), u12 (copy), shockRing (copy), TweenService (copy), GameSpeed (copy), burst (copy), RunService (copy)
    if not u308 then
        return;
    end;

    local u312 = p309 or 2.45;
    p307:SoulCue("SoulwardenLanternFlare", u308, u312);
    p307:SoulCue("SoulwardenLanternBurst", u308, u312);
    local u313 = p310 or 1.5;

    for i, v in ipairs(u311 or {}) do
        p307:SoulCue("ChainSnap", v, u312 + 0.04 + i * 0.06);
    end;

    local u314 = part(Enum.PartType.Ball, Vector3.new(0.3, 0.3, 0.3), u6, 1);
    local u315 = part(Enum.PartType.Ball, Vector3.new(0.6, 0.6, 0.6), u9, 1);
    local u316 = halo(u315, 3.2, u9, 0.2, 0);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u9;
    PointLight.Brightness = 0;
    PointLight.Range = 18;
    PointLight.Shadows = false;
    PointLight.Parent = u314;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = u314;
    local u317 = emitter(Attachment, (moteSettings(0, 0.2)));
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, 0, 0);
    Attachment2.Parent = u314;
    local u318 = emitter(Attachment2, (mistSettings(0, 1.4, 0.7)));
    local u319 = holder("Charge", lanternPoint(u308) or Vector3.new(0, 0, 0));
    local u320 = u312;

    local function u324(p321) -- Line: 905
        -- upvalues: lanternPoint (ref), u308 (copy), u313 (ref), u312 (ref), u314 (copy), u315 (copy), u316 (copy), PointLight (copy), u317 (copy), u318 (copy), u319 (copy), setRates (ref)
        local v322 = lanternPoint(u308);

        if not v322 then
            return;
        end;

        local math_clamp_ret = math.clamp((p321 - u313) / (u312 - u313), 0, 1);
        local v323 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        u314.Position = v322;
        u315.Position = v322;
        u314.Size = Vector3.new(1, 1, 1) * (0.3 + 0.9 * v323);
        u315.Size = Vector3.new(1, 1, 1) * (0.6 + 2.2 * v323) * (math.sin(p321 * 20) * 0.08 + 1);
        u314.Transparency = 1 - 0.6 * v323;
        u315.Transparency = 1;
        u316.Rate = 40 * v323;
        PointLight.Brightness = 4 * v323;
        u317.Rate = 40 * v323;
        u318.Rate = 14 * v323;

        if u319 then
            u319.WorldPosition = v322;
            setRates(u319, {
                Tongues = 90 * v323,
                Glow = 26 * v323,
                Core = 30 * v323
            });
        end;
    end;

    local function u332() -- Line: 925
        -- upvalues: lanternPoint (ref), u308 (copy), u314 (copy), u319 (copy), setRates (ref), Debris (ref), u315 (copy), flash (ref), u6 (ref), u9 (ref), u12 (ref), shockRing (ref), part (ref), TweenService (ref), GameSpeed (ref), holder (ref), burst (ref), u311 (copy), RunService (ref)
        local v325 = lanternPoint(u308) or u314.Position;

        if u319 then
            setRates(u319, {
                Tongues = 0,
                Glow = 0,
                Core = 0
            });
            Debris:AddItem(u319, 1);
        end;

        u314:Destroy();
        u315:Destroy();
        flash(v325, 6, u6, 0.3, 0);
        flash(v325, 11, u9, 0.55, 0.45);
        flash(v325, 16, u12, 0.8, 0.75);
        shockRing(v325, 22, 0.7);
        local v326 = part(Enum.PartType.Ball, Vector3.new(0.2, 0.2, 0.2), u6, 1);
        v326.Position = v325;
        local PointLight2 = Instance.new("PointLight");
        PointLight2.Color = u9;
        PointLight2.Brightness = 12;
        PointLight2.Range = 40;
        PointLight2.Shadows = false;
        PointLight2.Parent = v326;
        TweenService:Create(PointLight2, TweenInfo.new(GameSpeed.Time(0.9)), {
            Brightness = 0
        }):Play();
        Debris:AddItem(v326, GameSpeed.Time(1));
        local v327 = holder("Hit", v325);
        burst(v327, {
            Burst = 1,
            Shards = 60,
            Smoke = 10
        });

        if v327 then
            Debris:AddItem(v327, GameSpeed.Time(2.5));
        end;

        for _, v in ipairs(u311 or {}) do
            local v328;

            if v then
                v328 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
            else
                v328 = v;
            end;

            if v328 then
                local Attachment3 = Instance.new("Attachment");
                Attachment3.WorldPosition = v325;
                Attachment3.Parent = workspace.Terrain;
                local Attachment4 = Instance.new("Attachment");
                Attachment4.WorldPosition = v328.Position;
                Attachment4.Parent = workspace.Terrain;

                for _, v2 in ipairs({ 0.35, 1.2 }) do
                    local Beam = Instance.new("Beam");
                    Beam.Attachment0 = Attachment3;
                    Beam.Attachment1 = Attachment4;
                    Beam.Texture = "rbxassetid://123637617050913";
                    Beam.TextureLength = 4;
                    Beam.TextureSpeed = 6;
                    Beam.LightEmission = 1;
                    Beam.LightInfluence = 0;
                    Beam.Brightness = v2 < 1 and 3 or 1.5;
                    Beam.FaceCamera = true;
                    Beam.Width0 = v2;
                    Beam.Width1 = v2 * 0.6;
                    Beam.Color = ColorSequence.new(u6, u9);
                    Beam.Transparency = NumberSequence.new(v2 < 1 and 0.05 or 0.55);
                    Beam.Parent = Attachment3;
                    local u329 = GameSpeed.Clock();
                    local u330 = nil;
                    u330 = RunService.Heartbeat:Connect(function() -- Line: 871
                        -- upvalues: GameSpeed (ref), u329 (copy), Beam (copy), u330 (ref), v2 (copy)
                        local v331 = (GameSpeed.Clock() - u329 - 0.08) / 0.45;

                        if v331 < 1 and Beam.Parent then
                            if v331 > 0 then
                                Beam.Width0 = v2 * (1 - v331);
                                Beam.Width1 = v2 * 0.6 * (1 - v331);
                            end;

                            return;
                        end;

                        u330:Disconnect();

                        if Beam.Parent then
                            Beam.Enabled = false;
                        end;
                    end);
                end;

                Debris:AddItem(Attachment3, GameSpeed.Time(0.7));
                Debris:AddItem(Attachment4, GameSpeed.Time(0.7));
            end;
        end;
    end;

    local u333 = GameSpeed.Clock();
    local u334 = nil;
    u334 = RunService.Heartbeat:Connect(function() -- Line: 327
        -- upvalues: GameSpeed (ref), u333 (copy), u320 (copy), u334 (ref), u332 (copy), u324 (copy)
        local v335 = GameSpeed.Clock() - u333;

        if u320 > v335 then
            u324(v335);

            return;
        end;

        u334:Disconnect();

        if u332 then
            u332();
        end;
    end);
end;

function u16.SoulRaiseWisp(p336, u337, u338, p339, p340) -- Line: 981
    -- upvalues: GameSpeed (copy), lanternPoint (copy), holder (copy), burst (copy), Debris (copy), flash (copy), u6 (copy), buildWisp (copy), groundBelow (copy), ignoreList (copy), endWisp (copy), shockRing (copy), RunService (copy)
    if not u337 then
        return;
    end;

    local u341 = p339 or 2.5;
    local u342 = p340 or 3.2;
    p336:SoulCue("SoulwardenWispShot", u337, u341 + 0.2);
    local v343;

    if u338 then
        v343 = u338[1] or u337;
    else
        v343 = u337;
    end;

    p336:SoulCue("SoulwardenRise", v343, u342);
    GameSpeed.Delay(math.max(0, u341 - 0.9), function() -- Line: 989
        -- upvalues: lanternPoint (ref), u337 (copy), holder (ref), burst (ref), Debris (ref)
        local v344 = lanternPoint(u337);
        local v345 = v344 and holder("Gather", v344);

        if v345 then
            burst(v345, {
                Motes = 14
            });
            Debris:AddItem(v345, 1.5);
        end;
    end);
    GameSpeed.Delay(u341, function() -- Line: 999
        -- upvalues: lanternPoint (ref), u337 (copy), flash (ref), u6 (ref), u338 (copy), buildWisp (ref), u342 (ref), u341 (ref), groundBelow (ref), ignoreList (ref), endWisp (ref), shockRing (ref), GameSpeed (ref), RunService (ref)
        local u346 = lanternPoint(u337);

        if not u346 then
            return;
        end;

        flash(u346, 2.2, u6, 0.3, 0.15);
        local u347 = {};

        for _, v in ipairs(u338 or {}) do
            local v348;

            if v then
                v348 = v:FindFirstChild("HumanoidRootPart");
            else
                v348 = v;
            end;

            if v348 then
                table.insert(u347, v348);
            end;
        end;

        if #u347 == 0 then
            return;
        end;

        local u349 = {};
        local u350 = {};

        for i, v in ipairs(u347) do
            local v351 = buildWisp(1.15);
            v351.Shell:SetAttribute("Base", v351.Shell.Size.X);
            u349[i] = v351;
            u350[i] = u346 + Vector3.new(0, 4.5, 0) + (v.Position - u346) * 0.35;
        end;

        local u352 = u342 - u341;
        local u353 = u352 * 0.45;

        local function u359(p354) -- Line: 1025
            -- upvalues: u349 (copy), u347 (copy), groundBelow (ref), ignoreList (ref), u353 (copy), u346 (copy), u350 (copy), u352 (copy)
            for i, v in ipairs(u349) do
                local v355 = groundBelow(u347[i].Position, (ignoreList()));
                local v356;

                if p354 < u353 then
                    local v357 = u346:Lerp(u350[i], 1 - (1 - p354 / u353) ^ 2);
                    local v358 = math.sin(p354 * 12 + i) * 0.25;
                    v356 = v357 + Vector3.new(v358, 0, 0);
                else
                    v356 = u350[i]:Lerp(v355 - Vector3.new(0, 0.5, 0), ((p354 - u353) / (u352 - u353)) ^ 2);
                end;

                v.Head.Position = v356;
                v.Shell.Position = v356;
                v.Shell.Size = Vector3.new(1, 1, 1) * (v.Shell:GetAttribute("Base") or v.Shell.Size.X) * (math.sin(p354 * 14) * 0.12 + 1);
            end;
        end;

        local function u361() -- Line: 1039
            -- upvalues: u349 (copy), endWisp (ref), groundBelow (ref), u347 (copy), ignoreList (ref), flash (ref), u6 (ref), shockRing (ref)
            for i, v in ipairs(u349) do
                endWisp(v);
                local v360 = groundBelow(u347[i].Position, (ignoreList()));
                flash(v360 + Vector3.new(0, 0.3, 0), 3, u6, 0.3, 0.2);
                shockRing(v360 + Vector3.new(0, 0.12, 0), 7, 0.55);
            end;
        end;

        local u362 = GameSpeed.Clock();
        local u363 = nil;
        u363 = RunService.Heartbeat:Connect(function() -- Line: 327
            -- upvalues: GameSpeed (ref), u362 (copy), u352 (copy), u363 (ref), u361 (copy), u359 (copy)
            local v364 = GameSpeed.Clock() - u362;

            if u352 > v364 then
                u359(v364);

                return;
            end;

            u363:Disconnect();

            if u361 then
                u361();
            end;
        end);
    end);
end;

function u16.SoulBlockShield(p365, u366) -- Line: 1050
    -- upvalues: FX (copy), part (copy), u9 (copy), u6 (copy), u12 (copy), emitter (copy), moteSettings (copy), flash (copy), shockRing (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy), RunService (copy)
    local u367;

    if u366 then
        u367 = u366:FindFirstChild("HumanoidRootPart");
    else
        u367 = u366;
    end;

    if not u367 then
        return;
    end;

    local LookVector = u367.CFrame.LookVector;
    p365:PlaySkillSound(FX.Sounds:FindFirstChild("SoulwardenShield"), u367);

    local function placement() -- Line: 1057
        -- upvalues: u366 (copy), u367 (copy), LookVector (copy)
        local v368 = u366;
        local v369;

        if v368 then
            v369 = v368:FindFirstChild("Right Arm");
        else
            v369 = v368;
        end;

        local v370 = v369 and v369.CFrame * Vector3.new(0, -1.15, 0);

        if not v370 then
            if v368 then
                v370 = v368:FindFirstChild("Torso") or v368:FindFirstChild("UpperTorso") or (v368:FindFirstChild("HumanoidRootPart") or v368.PrimaryPart);
            else
                v370 = v368;
            end;

            if v370 then
                if v368 then
                    v368 = v368:FindFirstChild("Torso") or v368:FindFirstChild("UpperTorso") or (v368:FindFirstChild("HumanoidRootPart") or v368.PrimaryPart);
                end;

                v370 = v368.Position;
            end;
        end;

        local v371 = (v370 or u367.Position) + LookVector * 0.55 + Vector3.new(0, 0.35, 0);

        return CFrame.lookAt(v371, v371 + LookVector);
    end;

    local u372 = part(Enum.PartType.Cylinder, Vector3.new(0.08, 0.1, 0.1), u9, 0.52);
    local u373 = part(Enum.PartType.Cylinder, Vector3.new(0.05, 0.1, 0.1), u6, 0.2);
    local u374 = part(Enum.PartType.Cylinder, Vector3.new(0.1, 0.1, 0.1), u12, 0.55);
    local u375 = part(Enum.PartType.Ball, Vector3.new(0.05, 0.05, 0.05), u6, 0.05);
    local u376 = {
        u372,
        u373,
        u374,
        u375
    };
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = u375;
    local u377 = emitter(Attachment, (moteSettings(18, 0.14)));
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u9;
    PointLight.Brightness = 2.5;
    PointLight.Range = 8;
    PointLight.Shadows = false;
    PointLight.Parent = u375;
    local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
    local u378 = false;

    local function u388(p379) -- Line: 1072
        -- upvalues: u366 (copy), u367 (copy), LookVector (copy), u372 (copy), CFrame_Angles_ret (copy), u373 (copy), u374 (copy), u375 (copy), PointLight (copy), u378 (ref), flash (ref), u6 (ref), shockRing (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        local v380 = u366;
        local v381;

        if v380 then
            v381 = v380:FindFirstChild("Right Arm");
        else
            v381 = v380;
        end;

        local v382 = v381 and v381.CFrame * Vector3.new(0, -1.15, 0);

        if not v382 then
            if v380 then
                v382 = v380:FindFirstChild("Torso") or v380:FindFirstChild("UpperTorso") or (v380:FindFirstChild("HumanoidRootPart") or v380.PrimaryPart);
            else
                v382 = v380;
            end;

            if v382 then
                if v380 then
                    v380 = v380:FindFirstChild("Torso") or v380:FindFirstChild("UpperTorso") or (v380:FindFirstChild("HumanoidRootPart") or v380.PrimaryPart);
                end;

                v382 = v380.Position;
            end;
        end;

        local v383 = (v382 or u367.Position) + LookVector * 0.55 + Vector3.new(0, 0.35, 0);
        local CFrame_lookAt_ret = CFrame.lookAt(v383, v383 + LookVector);
        local math_clamp_ret = math.clamp(p379 / 0.12, 0, 1);
        local v384 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        local math_clamp_ret2 = math.clamp((p379 - 0.12 - 0.45) / 0.25, 0, 1);
        local v385 = 1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
        local v386 = 2.3 * (0.4 + 0.6 * v384);
        u372.CFrame = CFrame_lookAt_ret * CFrame_Angles_ret;
        u373.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, 0.05) * CFrame_Angles_ret;
        u374.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, -0.03) * CFrame_Angles_ret;
        u375.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, -0.08);
        u372.Size = Vector3.new(0.08, v386, v386);
        u373.Size = Vector3.new(0.05, v386 * 1.08, v386 * 1.08);
        u374.Size = Vector3.new(0.1, v386 * 0.55, v386 * 0.55);
        u375.Size = Vector3.new(0.32, 0.32, 0.32) * v384;
        u372.Transparency = 1 - 0.48 * v385;
        u373.Transparency = 1 - 0.28 * v385;
        u374.Transparency = 1 - 0.5 * v385;
        u375.Transparency = 1 - 0.95 * v385;
        PointLight.Brightness = 2.5 * v385;

        if p379 > 0.12 and not u378 then
            u378 = true;
            flash(CFrame_lookAt_ret.Position, 2.6, u6, 0.25, 0.3);
            shockRing(CFrame_lookAt_ret.Position, 3.6, 0.35, true, LookVector);
            local v387 = holder("Hit", CFrame_lookAt_ret.Position);
            burst(v387, {
                Shards = 14
            });

            if v387 then
                Debris:AddItem(v387, GameSpeed.Time(1.5));
            end;
        end;
    end;

    local function u389() -- Line: 1100
        -- upvalues: u377 (copy), u376 (copy)
        u377.Rate = 0;

        for _, v in ipairs(u376) do
            v:Destroy();
        end;
    end;

    local u390 = GameSpeed.Clock();
    local u391 = nil;
    local u392 = 0.8200000000000001;
    u391 = RunService.Heartbeat:Connect(function() -- Line: 327
        -- upvalues: GameSpeed (ref), u390 (copy), u392 (copy), u391 (ref), u389 (copy), u388 (copy)
        local v393 = GameSpeed.Clock() - u390;

        if u392 > v393 then
            u388(v393);

            return;
        end;

        u391:Disconnect();

        if u389 then
            u389();
        end;
    end);
end;

function u16.SoulSnap(p394, u395, p396) -- Line: 1108
    -- upvalues: GameSpeed (copy), flash (copy), u6 (copy), u9 (copy), holder (copy), burst (copy), Debris (copy), groundBelow (copy), ignoreList (copy), shockRing (copy)
    if not u395 then
        return;
    end;

    p394:SoulCue("SoulwardenSnap", u395, p396 or 1.7);
    GameSpeed.Delay(p396 or 1.7, function() -- Line: 1113
        -- upvalues: u395 (copy), flash (ref), u6 (ref), u9 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), groundBelow (ref), ignoreList (ref), shockRing (ref)
        local v397 = u395;
        local v398;

        if v397 then
            v398 = v397:FindFirstChild("Right Arm");
        else
            v398 = v397;
        end;

        local v399 = v398 and v398.CFrame * Vector3.new(0, -1.15, 0);

        if not v399 then
            if v397 then
                v399 = v397:FindFirstChild("Torso") or v397:FindFirstChild("UpperTorso") or (v397:FindFirstChild("HumanoidRootPart") or v397.PrimaryPart);
            else
                v399 = v397;
            end;

            if v399 then
                if v397 then
                    v397 = v397:FindFirstChild("Torso") or v397:FindFirstChild("UpperTorso") or (v397:FindFirstChild("HumanoidRootPart") or v397.PrimaryPart);
                end;

                v399 = v397.Position;
            end;
        end;

        local HumanoidRootPart = u395:FindFirstChild("HumanoidRootPart");

        if not (v399 and HumanoidRootPart) then
            return;
        end;

        flash(v399, 1.6, u6, 0.18, 0);
        flash(v399, 3.2, u9, 0.35, 0.5);
        local v400 = holder("Hit", v399);
        burst(v400, {
            Shards = 20
        });

        if v400 then
            Debris:AddItem(v400, GameSpeed.Time(1.5));
        end;

        local u401 = groundBelow(HumanoidRootPart.Position, (ignoreList())) + Vector3.new(0, 0.12, 0);
        shockRing(u401, 40, 1.4);
        GameSpeed.Delay(0.15, function() -- Line: 1128
            -- upvalues: shockRing (ref), u401 (copy)
            shockRing(u401, 28, 1.2);
        end);
    end);
end;

function u16.SoulSiphonDrain(p402, p403, u404) -- Line: 1134
    -- upvalues: FX (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy), flash (copy), u15 (copy), buildWisp (copy), lanternPoint (copy), endWisp (copy), u6 (copy), RunService (copy)
    if p403 then
        p403 = p403:FindFirstChild("Torso") or p403:FindFirstChild("UpperTorso") or (p403:FindFirstChild("HumanoidRootPart") or p403.PrimaryPart);
    end;

    if not (p403 and u404) then
        return;
    end;

    local Position = p403.Position;
    p402:PlaySkillSound(FX.Sounds:FindFirstChild("SoulDrain"), p403);
    local v405 = holder("Hit", Position);
    burst(v405, {
        Shards = 12,
        Smoke = 3
    });

    if v405 then
        Debris:AddItem(v405, GameSpeed.Time(2));
    end;

    flash(Position, 2.4, u15, 0.3, 0.35);
    GameSpeed.Delay(0.15, function() -- Line: 1147
        -- upvalues: buildWisp (ref), Position (copy), lanternPoint (ref), u404 (copy), endWisp (ref), flash (ref), u6 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), RunService (ref)
        local u406 = buildWisp(0.9);
        u406.Shell:SetAttribute("Base", u406.Shell.Size.X);
        local u407 = Position + Vector3.new(0, 3.2, 0);

        local function u417(p408) -- Line: 1152
            -- upvalues: lanternPoint (ref), u404 (ref), Position (ref), u407 (copy), u406 (copy)
            local v409 = p408 / 0.75;
            local v410 = lanternPoint(u404) or Position;
            local v411 = Position:Lerp(u407, v409);
            local v412 = u407:Lerp(v410, v409);
            local v413 = math.sin(p408 * 16) * 0.3 * (1 - v409);
            local v414 = math.cos(p408 * 13) * 0.3 * (1 - v409);
            local Vector3_new_ret = Vector3.new(v413, 0, v414);
            local v415 = u406;
            local math_clamp_ret = math.clamp(v409, 0, 1);
            local v416 = v411:Lerp(v412, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)) + Vector3_new_ret;
            v415.Head.Position = v416;
            v415.Shell.Position = v416;
            v415.Shell.Size = Vector3.new(1, 1, 1) * (v415.Shell:GetAttribute("Base") or v415.Shell.Size.X) * (math.sin(p408 * 14) * 0.12 + 1);
        end;

        local function u420() -- Line: 1159
            -- upvalues: endWisp (ref), u406 (copy), lanternPoint (ref), u404 (ref), flash (ref), u6 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
            endWisp(u406);
            local v418 = lanternPoint(u404);

            if v418 then
                flash(v418, 1.8, u6, 0.3, 0.1);
                local v419 = holder("Hit", v418);
                burst(v419, {
                    Shards = 10
                });

                if v419 then
                    Debris:AddItem(v419, GameSpeed.Time(1.5));
                end;
            end;
        end;

        local u421 = GameSpeed.Clock();
        local u422 = nil;
        local u423 = 0.75;
        u422 = RunService.Heartbeat:Connect(function() -- Line: 327
            -- upvalues: GameSpeed (ref), u421 (copy), u423 (copy), u422 (ref), u420 (copy), u417 (copy)
            local v424 = GameSpeed.Clock() - u421;

            if u423 > v424 then
                u417(v424);

                return;
            end;

            u422:Disconnect();

            if u420 then
                u420();
            end;
        end);
    end);
end;

local u425 = {};

local function arena() -- Line: 1176
    local v426 = Vector3.new(0, 0, 0);
    local v427 = 0;
    local v428 = {};

    for _, v in ipairs({ "Players", "Enemies", "Allies" }) do
        local v429 = workspace:FindFirstChild(v);

        for _, v2 in ipairs(v429 and v429:GetChildren() or {}) do
            local HumanoidRootPart = v2:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                v426 = v426 + HumanoidRootPart.Position;
                v427 = v427 + 1;
                table.insert(v428, HumanoidRootPart.Position);
            end;
        end;
    end;

    if v427 == 0 then
        return nil;
    end;

    local v430 = v426 / v427;
    local v431 = 8;

    for _, v in ipairs(v428) do
        v431 = math.max(v431, ((v - v430) * Vector3.new(1, 0, 1)).Magnitude + 6);
    end;

    return v430, v431;
end;

local function spiritTemplates() -- Line: 1201
    -- upvalues: FX (copy)
    local Spirits = FX.SoulLich:FindFirstChild("Spirits");

    return Spirits and Spirits:GetChildren() or {};
end;

local function startScape() -- Line: 1206
    -- upvalues: u425 (copy), u16 (copy), arena (copy), groundBelow (copy), ignoreList (copy), FX (copy), TweenService (copy), part (copy), u6 (copy), emitter (copy), mistSettings (copy), moteSettings (copy), Lighting (copy), setVisibility (copy), buildWisp (copy), GameSpeed (copy), RunService (copy)
    if u425.Active then
        return;
    end;

    if u16.LichScapeCheck and u16.LichScapeCheck() then
        return u16.LichScapeStart();
    end;

    local v432, v433 = arena();

    if not v432 then
        return;
    end;

    local u434 = groundBelow(v432, (ignoreList()));
    local u435 = {
        Parts = {},
        Emitters = {},
        Spirits = {},
        Wisps = {},
        Connections = {}
    };
    u425.Active = u435;
    local SoulwardenScapeLoop = FX.Sounds:FindFirstChild("SoulwardenScapeLoop");

    if SoulwardenScapeLoop then
        local v436 = SoulwardenScapeLoop:Clone();
        local Volume = v436.Volume;
        v436.Looped = true;
        v436.Volume = 0;
        v436.Parent = game:GetService("SoundService");
        v436:Play();
        TweenService:Create(v436, TweenInfo.new(1.5), {
            Volume = Volume
        }):Play();
        u435.Loop = v436;
    end;

    local v437 = part(Enum.PartType.Block, Vector3.new(v433 * 2.4, 1.2, v433 * 2.4), u6, 1);
    v437.CFrame = CFrame.new(u434 + Vector3.new(0, 0.6, 0));
    table.insert(u435.Parts, v437);
    local v438 = emitter(v437, (mistSettings(0, 9, 7)));
    v438.Shape = Enum.ParticleEmitterShape.Box;
    v438.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    v438.Speed = NumberRange.new(0.2, 0.6);
    v438.SpreadAngle = Vector2.new(180, 10);
    v438.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.3, 0.66),
        NumberSequenceKeypoint.new(0.7, 0.72),
        NumberSequenceKeypoint.new(1, 1)
    });
    v438.Acceleration = Vector3.new(0, 0.05, 0);
    table.insert(u435.Emitters, { v438, 40 });
    local v439 = part(Enum.PartType.Block, Vector3.new(v433 * 2.2, 9, v433 * 2.2), u6, 1);
    v439.CFrame = CFrame.new(u434 + Vector3.new(0, 5, 0));
    table.insert(u435.Parts, v439);
    local v440 = emitter(v439, (moteSettings(0, 0.16)));
    v440.Shape = Enum.ParticleEmitterShape.Box;
    v440.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    v440.Lifetime = NumberRange.new(3, 5);
    v440.Speed = NumberRange.new(0.1, 0.4);
    v440.Acceleration = Vector3.new(0, 0.25, 0);
    v440.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.2),
        NumberSequenceKeypoint.new(0.8, 0.35),
        NumberSequenceKeypoint.new(1, 1)
    });
    table.insert(u435.Emitters, { v440, 30 });
    local v441 = part(Enum.PartType.Block, Vector3.new(v433 * 2.6, 6, v433 * 2.6), u6, 1);
    v441.CFrame = CFrame.new(u434 + Vector3.new(0, 3.5, 0));
    table.insert(u435.Parts, v441);
    local v442 = emitter(v441, (mistSettings(0, 14, 9)));
    v442.Shape = Enum.ParticleEmitterShape.Box;
    v442.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    v442.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 0.9), NumberSequenceKeypoint.new(1, 1) });
    table.insert(u435.Emitters, { v442, 6 });
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "SoulscapeTint";
    ColorCorrectionEffect.Parent = Lighting;
    u435.Tint = ColorCorrectionEffect;
    local TweenInfo_new_ret = TweenInfo.new(1.6);
    local v443 = {
        Saturation = -0.18,
        Contrast = 0.04,
        Brightness = -0.03
    };
    local _, v444, v445 = Color3.fromRGB(214, 232, 255):ToHSV();
    local v446;

    if v444 < 0.08 then
        v446 = Color3.fromHSV(0.39, math.min(1, v444 + 0.1), v445);
    else
        v446 = Color3.fromHSV(0.39, math.clamp(v444 * 0.9, 0, 1), v445);
    end;

    v443.TintColor = v446;
    TweenService:Create(ColorCorrectionEffect, TweenInfo_new_ret, v443):Play();
    local Spirits = FX.SoulLich:FindFirstChild("Spirits");
    local v447 = Spirits and Spirits:GetChildren() or {};
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v448 = workspace_CurrentCamera and ((v432 - workspace_CurrentCamera.CFrame.Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, -1)) or Vector3.new(0, 0, -1);
    local v449 = v448.Magnitude > 0.1 and v448.Unit or Vector3.new(0, 0, -1);
    local Vector3_new_ret = Vector3.new(-v449.Z, 0, v449.X);

    if #v447 > 0 then
        for i = 1, 9 do
            local v450 = v447[(i - 1) % #v447 + 1]:Clone();
            v450.Archivable = false;
            local v451 = (i - 1) * 20 + -80 + (math.random() - 0.5) * 14;
            local math_rad_ret = math.rad(v451);
            local v452 = v433 + 8 + math.random() * 22;
            local v453 = groundBelow(u434 + (v449 * math.cos(math_rad_ret) + Vector3_new_ret * math.sin(math_rad_ret)) * v452 + Vector3.new(0, 6, 0), (ignoreList()));
            local v454 = (v432 - v453) * Vector3.new(1, 0, 1);
            local _ = i;
            local v455 = {};

            for _, descendant in ipairs(v450:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;
                    descendant.CastShadow = false;

                    if descendant.Transparency < 1 then
                        descendant:SetAttribute("BaseTransparency", (math.max(descendant.Transparency, 0.62)));
                        table.insert(v455, descendant);
                    end;
                end;
            end;

            setVisibility(v455, 0);
            local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

            if not SoulWardenFX then
                SoulWardenFX = Instance.new("Folder");
                SoulWardenFX.Name = "SoulWardenFX";
                SoulWardenFX.Archivable = false;
                SoulWardenFX.Parent = workspace;
            end;

            v450.Parent = SoulWardenFX;
            local v456 = 0.85 + math.random() * 0.6;
            v450:ScaleTo(v456);
            local v457 = 3.4 * v456 + math.random() * 1.5;
            local v458 = v453 + Vector3.new(0, v457, 0);
            local CFrame_lookAt_ret = CFrame.lookAt(v458, v458 + (v454.Magnitude > 0.1 and v454.Unit or -v449));
            v450:PivotTo(CFrame_lookAt_ret);
            local Spirits2 = u435.Spirits;
            local v459 = {
                Model = v450,
                Parts = v455,
                Home = CFrame_lookAt_ret,
                Phase = math.random() * 3.141592653589793 * 2,
                Drift = (math.random() - 0.5) * 0.6,
                Cycle = 7 + math.random() * 5,
                Offset = math.random() * 6
            };
            table.insert(Spirits2, v459);
        end;
    end;

    for i = 1, 10 do
        local v460 = buildWisp(0.75);
        v460.Shell:SetAttribute("Base", v460.Shell.Size.X);
        v460.Light.Brightness = 0.8;
        local Wisps = u435.Wisps;
        local v461 = {
            Wisp = v460,
            Phase = math.random() * 3.141592653589793 * 2,
            Speed = 0.25 + math.random() * 0.3,
            Radius = v433 * (0.35 + math.random() * 0.75),
            Height = 2.5 + math.random() * 6,
            Bob = 0.5 + math.random()
        };
        table.insert(Wisps, v461);
        local _ = i;
    end;

    local u462 = GameSpeed.Clock();
    table.insert(u435.Connections, RunService.Heartbeat:Connect(function() -- Line: 1314
        -- upvalues: GameSpeed (ref), u462 (copy), u435 (copy), setVisibility (ref), u434 (copy)
        local v463 = GameSpeed.Clock() - u462;
        local math_clamp_ret = math.clamp(v463 / 1.6, 0, 1);
        local v464 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (u435.FadeOut or 1);

        for _, v in ipairs(u435.Emitters) do
            v[1].Rate = v[2] * v464;
        end;

        for _, v in ipairs(u435.Spirits) do
            if v.Model.Parent then
                local v465 = (v463 + v.Offset) % v.Cycle / v.Cycle;
                local v466 = math.sin(v465 * 3.141592653589793) ^ 0.6;
                setVisibility(v.Parts, v466 * v464);
                local v467 = math.sin(v463 * 0.9 + v.Phase) * 0.35;
                local v468 = v.Drift * math.sin(v463 * 0.25 + v.Phase) * 2;
                v.Model:PivotTo(v.Home * CFrame.new(v468, v467 + v465 * 0.8, 0));
            end;
        end;

        for _, v in ipairs(u435.Wisps) do
            local v469 = v.Phase + v463 * v.Speed;
            local v470 = math.cos(v469) * v.Radius;
            local v471 = v.Height + math.sin(v463 * v.Bob + v.Phase) * 0.8;
            local v472 = math.sin(v469 * 1.3) * v.Radius * 0.8;
            local v473 = u434 + Vector3.new(v470, v471, v472);
            local Wisp = v.Wisp;
            Wisp.Head.Position = v473;
            Wisp.Shell.Position = v473;
            Wisp.Shell.Size = Vector3.new(1, 1, 1) * (Wisp.Shell:GetAttribute("Base") or Wisp.Shell.Size.X) * (math.sin(v463 * 14) * 0.12 + 1);
            v.Wisp.Head.Transparency = 1 - 0.95 * v464;
            v.Wisp.Motes.Rate = 14 * v464;

            for _, v2 in ipairs(v.Wisp.Tails) do
                v2.Enabled = v464 > 0.05;
            end;
        end;
    end));
end;

local function stopScape() -- Line: 1343
    -- upvalues: u16 (copy), u425 (copy), TweenService (copy), Debris (copy), GameSpeed (copy), RunService (copy), endWisp (copy)
    if u16.LichScapeStop then
        u16.LichScapeStop();
    end;

    local Active = u425.Active;

    if not Active or Active.Stopping then
        return;
    end;

    Active.Stopping = true;

    if Active.Loop then
        TweenService:Create(Active.Loop, TweenInfo.new(1.6), {
            Volume = 0
        }):Play();
        Debris:AddItem(Active.Loop, 1.8);
    end;

    local u474 = GameSpeed.Clock();
    local u475 = nil;
    u475 = RunService.Heartbeat:Connect(function() -- Line: 1358
        -- upvalues: GameSpeed (ref), u474 (copy), Active (copy), u475 (ref), endWisp (ref), TweenService (ref), u425 (ref)
        local v476 = (GameSpeed.Clock() - u474) / 1.4;
        Active.FadeOut = 1 - math.clamp(v476, 0, 1);

        if v476 >= 1.6 then
            u475:Disconnect();

            for _, v in ipairs(Active.Connections) do
                v:Disconnect();
            end;

            for _, v in ipairs(Active.Parts) do
                v:Destroy();
            end;

            for _, v in ipairs(Active.Spirits) do
                v.Model:Destroy();
            end;

            for _, v in ipairs(Active.Wisps) do
                endWisp(v.Wisp);
            end;

            if Active.Tint then
                local Tint = Active.Tint;
                local v477 = TweenService:Create(Tint, TweenInfo.new(1), {
                    Saturation = 0,
                    Contrast = 0,
                    Brightness = 0,
                    TintColor = Color3.new(1, 1, 1)
                });
                v477.Completed:Connect(function() -- Line: 1378
                    -- upvalues: Tint (copy)
                    Tint:Destroy();
                end);
                v477:Play();
            end;

            if u425.Active == Active then
                u425.Active = nil;
            end;
        end;
    end);
end;

local _, v478, v479 = Color3.fromRGB(70, 205, 225):ToHSV();
local u480;

if v478 < 0.08 then
    u480 = Color3.fromHSV(0.39, math.min(1, v478 + 0.1), v479);
else
    u480 = Color3.fromHSV(0.39, math.clamp(v478 * 0.9, 0, 1), v479);
end;

local _, v481, v482 = Color3.fromRGB(160, 242, 250):ToHSV();
local u483;

if v481 < 0.08 then
    u483 = Color3.fromHSV(0.39, math.min(1, v481 + 0.1), v482);
else
    u483 = Color3.fromHSV(0.39, math.clamp(v481 * 0.9, 0, 1), v482);
end;

local EchoBuffer = require(script.Parent.SoulWardenFX).EchoBuffer;
local u484 = {
    [Enum.AnimationPriority.Core] = true,
    [Enum.AnimationPriority.Idle] = true,
    [Enum.AnimationPriority.Movement] = true
};

local function echoRecord(u485) -- Line: 1400
    -- upvalues: EchoBuffer (copy), u484 (copy), RunService (copy)
    if EchoBuffer[u485] then
        return;
    end;

    local HumanoidRootPart = u485:WaitForChild("HumanoidRootPart", 10);
    local Humanoid = u485:WaitForChild("Humanoid", 10);

    if Humanoid then
        Humanoid = Humanoid:WaitForChild("Animator", 10);
    end;

    if not (HumanoidRootPart and (Humanoid and not EchoBuffer[u485])) then
        return;
    end;

    local u486 = {
        Path = {},
        Tracks = {}
    };
    EchoBuffer[u485] = u486;
    local u487 = {};
    table.insert(u487, Humanoid.AnimationPlayed:Connect(function(p488) -- Line: 1413
        -- upvalues: u484 (ref), u486 (copy)
        if u484[p488.Priority] or not p488.Animation then
            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        table.insert(u486.Tracks, {
            Track = p488,
            Id = p488.Animation.AnimationId,
            At = ServerTimeNow,
            Priority = p488.Priority,
            Looped = p488.Looped,
            Weight = p488.WeightTarget,
            Speeds = {
                { ServerTimeNow, p488.Speed }
            }
        });
    end));
    table.insert(u487, RunService.Heartbeat:Connect(function() -- Line: 1420
        -- upvalues: u485 (copy), HumanoidRootPart (copy), u487 (copy), EchoBuffer (ref), u486 (copy)
        if not (u485.Parent and HumanoidRootPart.Parent) then
            for _, v in ipairs(u487) do
                v:Disconnect();
            end;

            EchoBuffer[u485] = nil;

            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        local Path = u486.Path;
        Path[#Path + 1] = { ServerTimeNow, HumanoidRootPart.CFrame };

        if #Path > 900 then
            table.move(Path, 201, #Path, 1);

            for i = #Path, #Path - 199, -1 do
                Path[i] = nil;
                local _ = i;
            end;
        end;

        for i = #u486.Tracks, 1, -1 do
            local v489 = u486.Tracks[i];

            if v489.Track.IsPlaying then
                if math.abs(v489.Speeds[#v489.Speeds][2] - v489.Track.Speed) > 0.001 then
                    table.insert(v489.Speeds, { ServerTimeNow, v489.Track.Speed });
                end;
            elseif not v489.Ended then
                v489.Ended = ServerTimeNow;
            end;

            local v490;

            if v489.Ended and ServerTimeNow - v489.Ended > 12 then
                table.remove(u486.Tracks, i);
                v490 = i;
            else
                v490 = i;
            end;
        end;
    end));
end;

local function echoSpeed(p491, p492) -- Line: 1454
    local v493 = 1;

    for _, v in ipairs(p491.Speeds) do
        if v[1] <= p492 then
            v493 = v[2];
        end;
    end;

    return v493;
end;

local u494 = { "LuaSourceContainer", "Sound", "ParticleEmitter", "Beam", "Trail", "Light", "BillboardGui", "SurfaceGui", "Highlight", "Decal", "SurfaceAppearance", "Clothing", "ShirtGraphic", "BodyColors", "ForceField", "ProximityPrompt", "Fire", "Smoke", "Sparkles" };

local function echoGhost(p495) -- Line: 1466
    -- upvalues: u494 (copy), u480 (copy), u483 (copy)
    local Archivable = p495.Archivable;
    p495.Archivable = true;
    local success, result = pcall(p495.Clone, p495);
    p495.Archivable = Archivable;

    if not (success and result) then
        return nil;
    end;

    for _, descendant in ipairs(result:GetDescendants()) do
        local v496 = descendant;

        for _, v in ipairs(u494) do
            if v496:IsA(v) then
                v496:Destroy();
                break;
            end;
        end;
    end;

    local v497 = {};

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v498;

            if descendant.Transparency < 0.95 then
                v498 = descendant.Name ~= "HumanoidRootPart";
            else
                v498 = false;
            end;

            descendant.Anchored = descendant.Name == "HumanoidRootPart";
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.CastShadow = false;
            descendant.Massless = true;
            descendant.Transparency = 1;

            if descendant:IsA("MeshPart") then
                descendant.TextureID = "";
            end;

            if v498 then
                descendant.Material = Enum.Material.Neon;
                descendant.Color = u480;
                descendant:SetAttribute("BaseTransparency", 0.6);
                table.insert(v497, descendant);
            end;
        elseif descendant:IsA("SpecialMesh") then
            descendant.TextureId = "";
            descendant.VertexColor = Vector3.new(1, 1, 1);
        elseif descendant.Name == "GWHairSurface" then
            descendant:Destroy();
        end;
    end;

    local v499 = result:FindFirstChildOfClass("Humanoid");

    if v499 then
        v499.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v499.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
        v499.BreakJointsOnDeath = false;
        v499.RequiresNeck = false;

        for _, v in ipairs(v499:GetPlayingAnimationTracks()) do
            v:Stop(0);
        end;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = u480;
    Highlight.FillTransparency = 1;
    Highlight.OutlineColor = u483;
    Highlight.OutlineTransparency = 1;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = result;
    Highlight.Parent = result;
    result.Name = "SoulEcho";
    result:SetAttribute("SoulEcho", true);
    local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

    if not SoulWardenFX then
        SoulWardenFX = Instance.new("Folder");
        SoulWardenFX.Name = "SoulWardenFX";
        SoulWardenFX.Archivable = false;
        SoulWardenFX.Parent = workspace;
    end;

    result.Parent = SoulWardenFX;

    return result, v497, v499, Highlight;
end;

function u16.SoulEcho(u500, p501, p502, p503, p504, p505, u506, p507) -- Line: 1533
    -- upvalues: EchoBuffer (copy), u480 (copy), echoGhost (copy), emitter (copy), moteSettings (copy), mistSettings (copy), RunService (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy), flash (copy), u483 (copy), part (copy), FX (copy), TweenService (copy), setVisibility (copy)
    if not p507 then
        if p501 then
            p507 = EchoBuffer[p501];
        else
            p507 = p501;
        end;
    end;

    if not (p507 and (p501 and p501:FindFirstChild("HumanoidRootPart"))) then
        if u506 or p501 then
            u500:Afterimage(u506 or p501, u480);
        end;

        return;
    end;

    local v508 = p504 or workspace:GetServerTimeNow();
    local u509 = p503 or v508 - 1.5;
    local u510 = {};

    for _, v in ipairs(p507.Path) do
        if v[1] >= u509 - 0.05 and v[1] <= v508 then
            table.insert(u510, v);
        end;
    end;

    local u511 = {};

    for _, v in ipairs(p507.Tracks) do
        if v.At >= u509 - 0.15 and v.At <= v508 then
            table.insert(u511, v);
        end;
    end;

    if #u510 < 2 then
        u500:Afterimage(u506 or p501, u480);

        return;
    end;

    local u512, u513, v514, u515 = echoGhost(p501);

    if not u512 then
        return;
    end;

    local HumanoidRootPart = u512:FindFirstChild("HumanoidRootPart");

    if v514 then
        v514 = v514:FindFirstChildOfClass("Animator");
    end;

    local u516 = {};

    for i, v in ipairs(u511) do
        if v514 then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = v.Id;
            local success, result = pcall(v514.LoadAnimation, v514, Animation);

            if success and result then
                result.Priority = v.Priority;
                result.Looped = v.Looped;
                u516[i] = result;
            end;
        end;
    end;

    local u517;

    if HumanoidRootPart then
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new(0, 0, 0);
        Attachment.Parent = HumanoidRootPart;
        u517 = emitter(Attachment, (moteSettings(14, 0.16)));
    else
        u517 = HumanoidRootPart;
    end;

    local u518;

    if HumanoidRootPart then
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new(0, 0, 0);
        Attachment.Parent = HumanoidRootPart;
        u518 = emitter(Attachment, (mistSettings(6, 2.2, 0.8)));
    else
        u518 = HumanoidRootPart;
    end;

    local math_max_ret = math.max(0.3, v508 - u509);

    if p505 then
        math_max_ret = math.clamp(p505 + 0.3, 0.3, math_max_ret);
    end;

    local u519 = false;
    local v520 = u510[1][2];
    local u521 = v520.RightVector * 1.8 - v520.LookVector * 0.6;

    if u506 then
        u506 = u506:FindFirstChild("HumanoidRootPart");
    end;

    if u506 then
        u506 = u506.CFrame * v520:Inverse();
    end;

    local function placed(p522) -- Line: 1590
        -- upvalues: u506 (copy), u521 (copy)
        if u506 then
            return u506 * p522;
        end;

        return p522 + u521;
    end;

    local u523 = {};
    local u524 = 1;
    local os_clock_ret = os.clock();

    if HumanoidRootPart then
        local v525 = u510[1][2];
        local v526;

        if u506 then
            v526 = u506 * v525;
        else
            v526 = v525 + u521;
        end;

        HumanoidRootPart.CFrame = v526;
    end;

    local u527 = nil;
    u527 = RunService.Heartbeat:Connect(function() -- Line: 1603
        -- upvalues: os_clock_ret (copy), u509 (ref), math_max_ret (ref), u524 (ref), u510 (copy), HumanoidRootPart (copy), u506 (copy), u521 (copy), u511 (copy), u516 (copy), u523 (copy), u519 (ref), u512 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), flash (ref), u483 (ref), u480 (ref), part (ref), emitter (ref), moteSettings (ref), mistSettings (ref), u500 (copy), FX (ref), u513 (copy), TweenService (ref), u527 (ref), u517 (copy), u518 (copy), setVisibility (ref), u515 (copy)
        local v528 = os.clock() - os_clock_ret;
        local v529 = u509 + math.min(v528, math_max_ret);

        while u524 < #u510 - 1 and u510[u524 + 1][1] < v529 do
            u524 = u524 + 1;
        end;

        local v530 = u510[u524];
        local v531 = u510[math.min(u524 + 1, #u510)];
        local v532 = v531[1] - v530[1];

        if HumanoidRootPart then
            local math_clamp_ret = math.clamp((v528 - math_max_ret) / 0.35, 0, 1);
            local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
            local Vector3_new_ret = Vector3.new(0, 1.1 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)), 0);
            local v533 = v532 > 0 and v530[2]:Lerp(v531[2], (math.clamp((v529 - v530[1]) / v532, 0, 1))) or v530[2];
            local v534;

            if u506 then
                v534 = u506 * v533;
            else
                v534 = v533 + u521;
            end;

            HumanoidRootPart.CFrame = v534 + Vector3_new_ret;
        end;

        for i, v in ipairs(u511) do
            local v535 = u516[i];

            if v535 then
                if u523[i] or v.At > v529 then
                    if u523[i] and v535.IsPlaying then
                        local v536 = v;
                        local v537 = 1;

                        for _, v2 in ipairs(v.Speeds) do
                            if v2[1] <= v529 then
                                v537 = v2[2];
                            end;
                        end;

                        if math.abs(v535.Speed - v537) > 0.001 then
                            v535:AdjustSpeed(v537);
                        end;

                        if v536.Ended and v536.Ended <= v529 then
                            v535:Stop(0.1);
                        end;
                    end;
                else
                    u523[i] = true;
                    local v538 = v.Weight or 1;
                    local v539 = 1;

                    for _, v2 in ipairs(v.Speeds) do
                        if v2[1] <= v529 then
                            v539 = v2[2];
                        end;
                    end;

                    v535:Play(0.05, v538, v539);
                end;
            end;
        end;

        if u519 or math_max_ret > v528 then
            local v540 = math.min(1, v528 / 0.15) * (1 - math.clamp((v528 - math_max_ret) / 0.35, 0, 1));
            setVisibility(u513, v540);
            u515.OutlineTransparency = 1 - v540 * 0.65;

            if u517 then
                u517.Rate = v540 * 14;
                u518.Rate = v540 * 6;
            end;

            if math_max_ret + 0.35 < v528 then
                u527:Disconnect();
                u512:Destroy();
            end;

            return;
        end;

        u519 = true;
        local v541 = u512:FindFirstChild("Torso") or (u512:FindFirstChild("UpperTorso") or HumanoidRootPart);

        if v541 then
            v541 = v541.Position;
        end;

        if v541 then
            local v542 = holder("Body", v541);

            if v542 then
                burst(v542, {
                    Unravel = 28,
                    Sparks = 22,
                    Flare = 1,
                    FireCore = 6
                });
                Debris:AddItem(v542, GameSpeed.Time(2));
            end;

            flash(v541, 3.6, u483, 0.3, 0.3);
            flash(v541, 6, u480, 0.45, 0.7);
            local v543 = part(Enum.PartType.Block, Vector3.new(0.2, 0.2, 0.2), u480, 1);
            v543.Position = v541;
            Debris:AddItem(v543, 3);
            local Attachment = Instance.new("Attachment");
            Attachment.Position = Vector3.new(0, 0, 0);
            Attachment.Parent = v543;
            emitter(Attachment, (moteSettings(0, 0.18))):Emit(26);
            emitter(Attachment, (mistSettings(0, 2.4, 0.9))):Emit(5);
            u500:PlaySkillSound(FX.Sounds:FindFirstChild("SoulwardenEchoFade"), v543);

            for _, v in ipairs(u513) do
                if v.Parent and v.Transparency < 1 then
                    local v544 = v:Clone();
                    local v545 = v;

                    for _, child in ipairs(v544:GetChildren()) do
                        if not child:IsA("DataModelMesh") then
                            child:Destroy();
                        end;
                    end;

                    v544.Anchored = true;
                    v544.CFrame = v545.CFrame;
                    local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

                    if not SoulWardenFX then
                        SoulWardenFX = Instance.new("Folder");
                        SoulWardenFX.Name = "SoulWardenFX";
                        SoulWardenFX.Archivable = false;
                        SoulWardenFX.Parent = workspace;
                    end;

                    v544.Parent = SoulWardenFX;
                    local v546 = v545.Position - v541;
                    local v547 = v546.Magnitude > 0.05 and v546.Unit or Vector3.new(0, 1, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(-40, 40);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(-60, 60);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(-40, 40);
                    local v548 = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                    local v549 = v545.CFrame + v547 * (0.6 + math.random() * 0.6);
                    local v550 = 1.1 + math.random() * 0.9;
                    local v551 = (v549 + Vector3.new(0, v550, 0)) * v548;
                    local v552 = 0.45 + math.random() * 0.25;
                    TweenService:Create(v544, TweenInfo.new(GameSpeed.Time(v552), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        CFrame = v551,
                        Size = v544.Size * 0.3
                    }):Play();
                    Debris:AddItem(v544, GameSpeed.Time(v552 + 0.1));
                end;
            end;
        end;

        u527:Disconnect();

        if u517 then
            u517.Rate = 0;
            u518.Rate = 0;
        end;

        u512:Destroy();
    end);
end;

local u553 = setmetatable({}, {
    __mode = "k"
});

function u16.SoulEchoKeep(p554, p555, p556, p557) -- Line: 1697
    -- upvalues: EchoBuffer (copy), u553 (copy)
    local v558;

    if p555 then
        v558 = EchoBuffer[p555];
    else
        v558 = p555;
    end;

    if not v558 then
        return;
    end;

    local v559 = {};
    local v560 = {};

    for _, v in ipairs(v558.Path) do
        if v[1] >= p556 - 0.05 and v[1] <= p557 then
            table.insert(v559, v);
        end;
    end;

    for _, v in ipairs(v558.Tracks) do
        if v.At >= p556 - 0.15 and v.At <= p557 then
            local v561 = {
                Id = v.Id,
                At = v.At,
                Priority = v.Priority,
                Looped = v.Looped,
                Weight = v.Weight,
                Speeds = table.clone(v.Speeds),
                Ended = v.Ended or p557
            };
            table.insert(v560, v561);
        end;
    end;

    if #v559 >= 2 then
        u553[p555] = {
            Path = v559,
            Tracks = v560,
            Start = p556,
            End = p557
        };
    end;
end;

function u16.StolenSoulEcho(p562, p563, p564, p565, p566) -- Line: 1718
    -- upvalues: u553 (copy), u480 (copy), GameSpeed (copy)
    local v567;

    if p564 then
        v567 = u553[p564];
    else
        v567 = p564;
    end;

    if not (v567 and (p563 and p563:FindFirstChild("HumanoidRootPart"))) then
        if p563 then
            p562:Afterimage(p563, u480);
        end;

        return;
    end;

    local u568 = {};

    for _, descendant in ipairs(p563:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            u568[descendant] = descendant.LocalTransparencyModifier;
            descendant.LocalTransparencyModifier = 1;
        end;
    end;

    local SoulGlow = p563:FindFirstChild("SoulGlow");

    if SoulGlow then
        SoulGlow.Enabled = false;
    end;

    task.delay(GameSpeed.Time((p566 or 0.5) + 0.3 + 0.3), function() -- Line: 1737
        -- upvalues: u568 (copy), SoulGlow (copy)
        for i in pairs(u568) do
            if i.Parent then
                i.LocalTransparencyModifier = 0;
            end;
        end;

        if SoulGlow and SoulGlow.Parent then
            SoulGlow.Enabled = true;
        end;
    end);
    p562:SoulEcho(p564, p565, v567.Start, v567.End, p566, p563, v567);
end;

function u16.SoulEchoHit(p569, p570) -- Line: 1750
    -- upvalues: hitBurst (copy), FX (copy)
    if p570 then
        p570 = p570:FindFirstChild("Torso") or p570:FindFirstChild("UpperTorso") or (p570:FindFirstChild("HumanoidRootPart") or p570.PrimaryPart);
    end;

    if not p570 then
        return;
    end;

    hitBurst(p570.Position, 0.75);
    p569:PlaySkillSound(FX.Sounds:FindFirstChild("SoulwardenOrbImpact"), p570);
end;

local u571 = setmetatable({}, {
    __mode = "k"
});

local function hangLanterns(p572) -- Line: 1763
    -- upvalues: u571 (copy), GameSpeed (copy)
    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return;
    end;

    for _, child in ipairs(Enemies:GetChildren()) do
        if child:GetAttribute("HangingLantern") then
            local BarrowHang = child:FindFirstChild("BarrowHang", true);

            if BarrowHang and BarrowHang.Part0 then
                local v573 = BarrowHang.Part0.CFrame * BarrowHang.C0;
                local v574 = v573.RightVector * Vector3.new(1, 0, 1);

                if v574.Magnitude < 0.05 then
                    v574 = v573.LookVector * Vector3.new(1, 0, 1);
                end;

                local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), v574.Unit, Vector3.new(0, -1, 0));
                local v575 = u571[BarrowHang] or CFrame_fromMatrix_ret;
                local v576 = -p572 * GameSpeed.Get() * 12;
                local v577 = v575:Lerp(CFrame_fromMatrix_ret, 1 - math.exp(v576));
                u571[BarrowHang] = v577;
                BarrowHang.Transform = v573.Rotation:Inverse() * v577;
            end;
        end;
    end;
end;

function u16.SoulWardenWatch(p578) -- Line: 1787
    -- upvalues: RunService (copy), hangLanterns (copy), echoRecord (copy), ReplicatedStorage (copy), GameSpeed (copy), startScape (copy), stopScape (copy)
    RunService.PreSimulation:Connect(hangLanterns);
    local Players = game:GetService("Players");

    local function follow(p579) -- Line: 1790
        -- upvalues: echoRecord (ref)
        p579.CharacterAdded:Connect(function(p580) -- Line: 1791
            -- upvalues: echoRecord (ref)
            task.spawn(echoRecord, p580);
        end);

        if p579.Character then
            task.spawn(echoRecord, p579.Character);
        end;
    end;

    for _, v in ipairs(Players:GetPlayers()) do
        v.CharacterAdded:Connect(function(p581) -- Line: 1791
            -- upvalues: echoRecord (ref)
            task.spawn(echoRecord, p581);
        end);

        if v.Character then
            task.spawn(echoRecord, v.Character);
        end;
    end;

    Players.PlayerAdded:Connect(follow);

    local function refresh() -- Line: 1802
        -- upvalues: ReplicatedStorage (ref), GameSpeed (ref), startScape (ref), stopScape (ref)
        local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

        if GameFolder and GameFolder:GetAttribute("Soulscape") then
            GameSpeed.Delay(0.1, startScape);

            return;
        end;

        stopScape();
    end;

    local u582 = setmetatable({}, {
        __mode = "k"
    });

    local function watch(u583) -- Line: 1811
        -- upvalues: u582 (copy), refresh (copy), stopScape (ref), ReplicatedStorage (ref), GameSpeed (ref), startScape (ref)
        if u582[u583] then
            return;
        end;

        u582[u583] = true;
        u583:GetAttributeChangedSignal("Soulscape"):Connect(refresh);
        u583.AncestryChanged:Connect(function() -- Line: 1817
            -- upvalues: u583 (copy), stopScape (ref)
            if not u583.Parent then
                stopScape();
            end;
        end);
        local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

        if GameFolder and GameFolder:GetAttribute("Soulscape") then
            GameSpeed.Delay(0.1, startScape);

            return;
        end;

        stopScape();
    end;

    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        watch(GameFolder);
    end;

    ReplicatedStorage.ChildAdded:Connect(function(p584) -- Line: 1828
        -- upvalues: watch (copy)
        if p584.Name == "GameFolder" then
            watch(p584);
        end;
    end);
end;

u16.EchoBuffer = EchoBuffer;
u16.LichStartScape = startScape;
u16.LichStopScape = stopScape;

return u16;
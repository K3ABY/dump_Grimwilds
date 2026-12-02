-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local Lighting = game:GetService("Lighting");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(165, 222, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(92, 172, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(52, 112, 222);
local Color3_fromRGB_ret4 = Color3.fromRGB(150, 212, 255);
local u1 = {};

local function folder() -- Line: 21
    local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

    if not SoulWardenFX then
        SoulWardenFX = Instance.new("Folder");
        SoulWardenFX.Name = "SoulWardenFX";
        SoulWardenFX.Archivable = false;
        SoulWardenFX.Parent = workspace;
    end;

    return SoulWardenFX;
end;

local function kit() -- Line: 32
    -- upvalues: FX (copy)
    return FX.Soul:FindFirstChild("Kit");
end;

local function bodyOf(p2) -- Line: 36
    if p2 then
        p2 = p2:FindFirstChild("Torso") or p2:FindFirstChild("UpperTorso") or (p2:FindFirstChild("HumanoidRootPart") or p2.PrimaryPart);
    end;

    return p2;
end;

local function lanternPoint(p3) -- Line: 40
    if not p3 then
        return nil;
    end;

    for _, descendant in ipairs(p3:GetDescendants()) do
        if descendant.Name == "SoulCore" and descendant:IsA("Bone") then
            return descendant.TransformedWorldCFrame.Position;
        end;
    end;

    local LeftGrip = p3:FindFirstChild("LeftGrip");

    if LeftGrip then
        return LeftGrip.Position - Vector3.new(0, 1.2, 0);
    end;

    local v4 = p3:FindFirstChild("Left Arm");
    local v5 = v4 and v4.CFrame * Vector3.new(0, -1, 0);

    if not v5 then
        if p3 then
            v5 = p3:FindFirstChild("Torso") or p3:FindFirstChild("UpperTorso") or (p3:FindFirstChild("HumanoidRootPart") or p3.PrimaryPart);
        else
            v5 = p3;
        end;

        if v5 then
            if p3 then
                p3 = p3:FindFirstChild("Torso") or p3:FindFirstChild("UpperTorso") or (p3:FindFirstChild("HumanoidRootPart") or p3.PrimaryPart);
            end;

            v5 = p3.Position;
        end;
    end;

    return v5;
end;

local function handPoint(p6) -- Line: 57
    local v7;

    if p6 then
        v7 = p6:FindFirstChild("Right Arm");
    else
        v7 = p6;
    end;

    local v8 = v7 and v7.CFrame * Vector3.new(0, -1.15, 0);

    if not v8 then
        if p6 then
            v8 = p6:FindFirstChild("Torso") or p6:FindFirstChild("UpperTorso") or (p6:FindFirstChild("HumanoidRootPart") or p6.PrimaryPart);
        else
            v8 = p6;
        end;

        if v8 then
            if p6 then
                p6 = p6:FindFirstChild("Torso") or p6:FindFirstChild("UpperTorso") or (p6:FindFirstChild("HumanoidRootPart") or p6.PrimaryPart);
            end;

            v8 = p6.Position;
        end;
    end;

    return v8;
end;

local function groundBelow(p9, p10) -- Line: 62
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p10 or {};
    local v11 = workspace:Raycast(p9 + Vector3.new(0, 2, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);

    return v11 and v11.Position or p9 - Vector3.new(0, 3, 0);
end;

local function ignoreList() -- Line: 70
    local v12 = {};
    local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

    if not SoulWardenFX then
        SoulWardenFX = Instance.new("Folder");
        SoulWardenFX.Name = "SoulWardenFX";
        SoulWardenFX.Archivable = false;
        SoulWardenFX.Parent = workspace;
    end;

    v12[1] = SoulWardenFX;

    for _, v in ipairs({ "Players", "Enemies", "Allies" }) do
        local v13 = workspace:FindFirstChild(v);

        if v13 then
            table.insert(v12, v13);
        end;
    end;

    return v12;
end;

local function part(p14, p15, p16, p17, p18) -- Line: 81
    local Part = Instance.new("Part");
    Part.Shape = p14 or Enum.PartType.Block;
    Part.Size = p15;
    Part.Color = p16;
    Part.Transparency = p17;
    Part.Material = Enum.Material.Neon;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part:SetAttribute("BaseTransparency", p17);
    local v19 = p18 or workspace:FindFirstChild("SoulWardenFX");

    if not v19 then
        v19 = Instance.new("Folder");
        v19.Name = "SoulWardenFX";
        v19.Archivable = false;
        v19.Parent = workspace;
    end;

    Part.Parent = v19;

    return Part;
end;

local function holder(p20, p21) -- Line: 98
    -- upvalues: FX (copy)
    local v22 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild(p20);

    if not (v22 and v22:IsA("Attachment")) then
        return nil;
    end;

    local v23 = v22:Clone();
    v23.Archivable = false;
    v23.Parent = workspace.Terrain;
    v23.WorldPosition = p21;

    return v23;
end;

local function burst(p24, p25) -- Line: 110
    if not p24 then
        return;
    end;

    for i, v in pairs(p25) do
        local v26 = p24:FindFirstChild(i);

        if v26 and (v26:IsA("ParticleEmitter") and v > 0) then
            v26:Emit(v);
        end;
    end;
end;

local function setRates(p27, p28) -- Line: 122
    if not p27 then
        return;
    end;

    for i, v in pairs(p28) do
        local v29 = p27:FindFirstChild(i);

        if v29 and v29:IsA("ParticleEmitter") then
            v29.Rate = v;
        end;
    end;
end;

local function emitter(p30, p31) -- Line: 134
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = p31.Texture or "rbxassetid://131254716151829";

    if p31.Flipbook then
        ParticleEmitter.FlipbookLayout = p31.Flipbook;
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot;
    end;

    ParticleEmitter.Color = ColorSequence.new(p31.Colour or Color3_fromRGB_ret2, p31.EndColour or (p31.Colour or Color3_fromRGB_ret2));
    ParticleEmitter.LightEmission = p31.Light or 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Brightness = p31.Brightness or 1.5;
    ParticleEmitter.Size = p31.Size or NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Transparency = p31.Transparency or NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = p31.Lifetime or NumberRange.new(0.4, 0.8);
    ParticleEmitter.Speed = p31.Speed or NumberRange.new(1, 3);
    ParticleEmitter.SpreadAngle = p31.Spread or Vector2.new(180, 180);
    ParticleEmitter.Rotation = p31.Rotation or NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = p31.RotSpeed or NumberRange.new(-60, 60);
    ParticleEmitter.Acceleration = p31.Acceleration or Vector3.new(0, 0, 0);
    ParticleEmitter.Drag = p31.Drag or 0;
    ParticleEmitter.LockedToPart = p31.Locked or false;
    ParticleEmitter.ZOffset = p31.ZOffset or 0;
    ParticleEmitter.Rate = p31.Rate or 0;
    ParticleEmitter:SetAttribute("SpeedScaled", true);

    if p31.Shape then
        ParticleEmitter.Shape = p31.Shape;
        ParticleEmitter.ShapeStyle = p31.ShapeStyle or Enum.ParticleEmitterShapeStyle.Volume;
    end;

    ParticleEmitter.Parent = p30;

    return ParticleEmitter;
end;

local function mistSettings(p32, p33, p34) -- Line: 166
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
    return {
        Texture = "rbxassetid://71439129372484",
        Light = 0.6,
        Brightness = 1,
        Flipbook = Enum.ParticleFlipbookLayout.Grid4x4,
        Colour = Color3_fromRGB_ret2,
        EndColour = Color3_fromRGB_ret3,
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p33 * 0.5), NumberSequenceKeypoint.new(1, p33) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.7), NumberSequenceKeypoint.new(1, 1) }),
        Lifetime = NumberRange.new(p34 * 0.7, p34),
        Speed = NumberRange.new(0.2, 0.8),
        Rate = p32
    };
end;

local function moteSettings(p35, p36) -- Line: 182
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    return {
        Texture = "rbxassetid://131254716151829",
        Flipbook = Enum.ParticleFlipbookLayout.Grid2x2,
        Colour = Color3_fromRGB_ret,
        EndColour = Color3_fromRGB_ret2,
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p36), NumberSequenceKeypoint.new(1, 0) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
        Lifetime = NumberRange.new(0.3, 0.7),
        Speed = NumberRange.new(0.5, 2.5),
        Rate = p35
    };
end;

local function setVisibility(p37, p38) -- Line: 196
    for _, v in ipairs(p37) do
        if v.Parent then
            v.Transparency = 1 - (1 - (v:GetAttribute("BaseTransparency") or 0)) * p38;
        end;
    end;
end;

local function light(p39, p40, p41) -- Line: 205
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Brightness = p40;
    PointLight.Range = p41;
    PointLight.Shadows = false;
    PointLight.Parent = p39;

    return PointLight;
end;

local function trail(p42, p43, p44, p45, p46) -- Line: 215
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = p43;
    Trail.Attachment1 = p44;
    Trail.Texture = "rbxassetid://124148073761082";
    Trail.TextureMode = Enum.TextureMode.Stretch;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.Brightness = 2;
    Trail.FaceCamera = true;
    Trail.Lifetime = p45;
    Trail.MinLength = 0.05;
    Trail.Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret3);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.6, 0.55), NumberSequenceKeypoint.new(1, 1) });
    Trail.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, p46 or 0) });
    Trail.Parent = p42;

    return Trail;
end;

local function attachment(p47, p48) -- Line: 234
    local Attachment = Instance.new("Attachment");
    Attachment.Position = p48 or Vector3.new(0, 0, 0);
    Attachment.Parent = p47;

    return Attachment;
end;

local function flash(p49, p50, p51, p52, p53) -- Line: 241
    -- upvalues: GameSpeed (copy), emitter (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), FX (copy), Debris (copy)
    local math_max_ret = math.max(p53 or 0.35, 0.2);
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p49;
    local v54 = GameSpeed.Time(p52 or 0.35);
    emitter(Attachment, {
        Texture = "rbxassetid://80076016664284",
        Light = 1,
        Brightness = 2,
        Colour = p51 or Color3_fromRGB_ret,
        EndColour = Color3_fromRGB_ret3,
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p50 * 0.35), NumberSequenceKeypoint.new(0.3, p50 * 0.55), NumberSequenceKeypoint.new(1, p50 * 0.6) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, math_max_ret), NumberSequenceKeypoint.new(1, 1) }),
        Lifetime = NumberRange.new(v54),
        Speed = NumberRange.new(0),
        RotSpeed = NumberRange.new(0)
    }):Emit(1);
    local v55 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit") and FX.Soul:FindFirstChild("Kit").Hit:FindFirstChild("Burst");

    if v55 and p50 >= 2 then
        local v56 = v55:Clone();
        v56.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p50 * 0.3), NumberSequenceKeypoint.new(1, p50 * 0.55) });
        v56.Lifetime = NumberRange.new(v54 * 1.2);
        v56.Color = ColorSequence.new(p51 or Color3_fromRGB_ret, Color3_fromRGB_ret3);
        v56:SetAttribute("SpeedScaled", true);
        v56.Parent = Attachment;
        v56:Emit(1);
    end;

    Debris:AddItem(Attachment, v54 * 1.3 + 0.1);

    return Attachment;
end;

local function shockRing(p57, p58, p59, p60, p61) -- Line: 276
    -- upvalues: FX (copy), GameSpeed (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Debris (copy)
    local v62 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Ground") and FX.Soul:FindFirstChild("Kit").Ground:FindFirstChild("Ring");

    if not v62 then
        return;
    end;

    local v63 = p60 and (p61 and (p61.Magnitude > 0.01 and p61.Unit)) or Vector3.new(0, 1, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    local v64 = math.abs(v63.Y) > 0.95 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);
    Attachment.WorldCFrame = CFrame.lookAt(p57, p57 + v64) * CFrame.Angles(0, 0, 0);
    Attachment.WorldCFrame = CFrame.fromMatrix(p57, v64:Cross(v63).Unit, v63);
    local v65 = GameSpeed.Time(p59);

    for _, v in ipairs({
        { p58, 0.05, Color3_fromRGB_ret },
        { p58 * 1.25, 0.45, Color3_fromRGB_ret2 }
    }) do
        local v66 = v62:Clone();
        v66.EmissionDirection = Enum.NormalId.Top;
        v66.Lifetime = NumberRange.new(v65);
        v66.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, v[1] * 0.12), NumberSequenceKeypoint.new(0.35, v[1] * 0.4), NumberSequenceKeypoint.new(1, v[1] * 0.5) });
        v66.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v[2]), NumberSequenceKeypoint.new(0.6, 0.35 + v[2] * 0.5), NumberSequenceKeypoint.new(1, 1) });
        v66.Color = ColorSequence.new(v[3], Color3_fromRGB_ret3);
        v66:SetAttribute("SpeedScaled", true);
        v66.Parent = Attachment;
        v66:Emit(1);
    end;

    Debris:AddItem(Attachment, v65 + 0.2);
end;

local function hitBurst(p67, p68) -- Line: 303
    -- upvalues: holder (copy), burst (copy), Debris (copy), GameSpeed (copy), flash (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v69 = p68 or 1;
    local v70 = holder("Hit", p67);
    burst(v70, {
        Burst = 1,
        Shards = math.round(18 * v69),
        Smoke = math.round(4 * v69)
    });

    if v70 then
        Debris:AddItem(v70, GameSpeed.Time(2.5));
    end;

    flash(p67, 3.2 * v69, Color3_fromRGB_ret, 0.3, 0.1);
    flash(p67, 5 * v69, Color3_fromRGB_ret2, 0.45, 0.55);
end;

local function track(u71, u72, u73) -- Line: 314
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u74 = GameSpeed.Clock();
    local u75 = nil;
    u75 = RunService.Heartbeat:Connect(function() -- Line: 317
        -- upvalues: GameSpeed (ref), u74 (copy), u71 (copy), u75 (ref), u73 (copy), u72 (copy)
        local v76 = GameSpeed.Clock() - u74;

        if u71 > v76 then
            u72(v76);

            return;
        end;

        u75:Disconnect();

        if u73 then
            u73();
        end;
    end);

    return u75;
end;

local function ease(p77) -- Line: 331
    local math_clamp_ret = math.clamp(p77, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function oval(p78, p79, p80, p81) -- Line: 336
    -- upvalues: part (copy)
    local v82 = part(Enum.PartType.Block, p78, p79, p80, p81);
    local SpecialMesh = Instance.new("SpecialMesh");
    SpecialMesh.MeshType = Enum.MeshType.Sphere;
    SpecialMesh.Parent = v82;

    return v82;
end;

local Color3_fromRGB_ret5 = Color3.fromRGB(226, 246, 255);

local function wedge(p83, p84, p85, p86) -- Line: 346
    local WedgePart = Instance.new("WedgePart");
    WedgePart.Size = p83;
    WedgePart.Color = p84;
    WedgePart.Transparency = p85;
    WedgePart.Material = Enum.Material.Neon;
    WedgePart.Anchored = true;
    WedgePart.CanCollide = false;
    WedgePart.CanQuery = false;
    WedgePart.CanTouch = false;
    WedgePart.CastShadow = false;
    WedgePart:SetAttribute("BaseTransparency", p85);
    local v87 = p86 or workspace:FindFirstChild("SoulWardenFX");

    if not v87 then
        v87 = Instance.new("Folder");
        v87.Name = "SoulWardenFX";
        v87.Archivable = false;
        v87.Parent = workspace;
    end;

    WedgePart.Parent = v87;

    return WedgePart;
end;

local function buildSpear() -- Line: 362
    -- upvalues: part (copy), Color3_fromRGB_ret (copy), wedge (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy)
    local Model = Instance.new("Model");
    Model.Name = "SoulSpear";
    local v88 = part(Enum.PartType.Block, Vector3.new(0.1, 0.1, 0.1), Color3_fromRGB_ret, 1, Model);
    v88:SetAttribute("BaseTransparency", 1);
    Model.PrimaryPart = v88;
    local u89 = {};

    local function add(p90, p91) -- Line: 369
        -- upvalues: Model (copy), u89 (copy)
        p90.Parent = Model;
        p90.CFrame = p91;
        table.insert(u89, p90);

        return p90;
    end;

    local function blade(p92, p93, p94, p95, p96, p97) -- Line: 375
        -- upvalues: wedge (ref), Model (copy), u89 (copy)
        local v98 = wedge(Vector3.new(p95, p94, p93), p96, p97);
        local v99 = p92 * CFrame.new(0, p94 / 2, -p93 / 2);
        v98.Parent = Model;
        v98.CFrame = v99;
        table.insert(u89, v98);
        local v100 = wedge(Vector3.new(p95, p94, p93), p96, p97);
        local v101 = p92 * CFrame.new(0, -p94 / 2, -p93 / 2) * CFrame.Angles(0, 0, 3.141592653589793);
        v100.Parent = Model;
        v100.CFrame = v101;
        table.insert(u89, v100);
    end;

    local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
    local CFrame_Angles_ret2 = CFrame.Angles(0, 0, 1.5707963267948966);
    local CFrame_Angles_ret3 = CFrame.Angles(0, 3.141592653589793, 0);

    local function lozenge(p102, p103, p104, p105, p106, p107, p108) -- Line: 382
        -- upvalues: blade (copy), CFrame_Angles_ret3 (copy)
        blade(p102, p103, p105, p106, p107, p108);
        blade(p102 * CFrame_Angles_ret3, p104, p105, p106, p107, p108);
    end;

    local CFrame_new_ret = CFrame.new(0, 0, -2.3);
    local v109 = Color3_fromRGB_ret5;
    blade(CFrame_new_ret, 3.1, 0.15, 0.05, v109, 0.02);
    blade(CFrame_new_ret * CFrame_Angles_ret3, 1.25, 0.15, 0.05, v109, 0.02);
    local v110 = CFrame.new(0, 0, -2.3) * CFrame_Angles_ret2;
    local v111 = Color3_fromRGB_ret5;
    blade(v110, 2.8, 0.06, 0.04, v111, 0.15);
    blade(v110 * CFrame_Angles_ret3, 1, 0.06, 0.04, v111, 0.15);
    local CFrame_new_ret2 = CFrame.new(0, 0, -2.2);
    local v112 = Color3_fromRGB_ret2;
    blade(CFrame_new_ret2, 3.3, 0.3, 0.02, v112, 0.88);
    blade(CFrame_new_ret2 * CFrame_Angles_ret3, 1.6, 0.3, 0.02, v112, 0.88);
    local v113 = CFrame.new(0, 0, -2.2) * CFrame_Angles_ret2;
    local v114 = Color3_fromRGB_ret2;
    blade(v113, 3, 0.15, 0.02, v114, 0.9);
    blade(v113 * CFrame_Angles_ret3, 1.4, 0.15, 0.02, v114, 0.9);
    local v115 = {
        {
            0.16,
            -3.2,
            2,
            -1.5,
            Color3_fromRGB_ret5,
            0.35,
            false
        },
        {
            0.24,
            -2.75,
            1.5,
            -3,
            Color3_fromRGB_ret4,
            0.5,
            false
        },
        {
            0.11,
            -2.7,
            2.9,
            -1.2,
            Color3_fromRGB_ret4,
            0.42,
            true
        },
        {
            0.19,
            -2.4,
            2.3,
            -2.2,
            Color3_fromRGB_ret5,
            0.5,
            true
        },
        {
            0.27,
            -2.15,
            1.7,
            -3.5,
            Color3_fromRGB_ret4,
            0.55,
            true
        },
        {
            0.34,
            -1.95,
            1.15,
            -5,
            Color3_fromRGB_ret5,
            0.62,
            true
        }
    };

    for _, v in ipairs({ 1, -1 }) do
        local v116 = v;

        for i, v2 in ipairs(v115) do
            local CFrame_new_ret3 = CFrame.new(0, v2[1] * v116, v2[2] + (v116 == 1 and 0 or 0.12) * (i % 2));

            if v2[7] then
                CFrame_new_ret3 = CFrame_new_ret3 * CFrame_Angles_ret3;
            end;

            blade(CFrame_new_ret3 * CFrame.Angles(math.rad(v2[4] * v116 * (v2[7] and 1 or -1) * -1), 0, 0), v2[3], 0.03, 0.025, v2[5], v2[6]);
        end;

        blade(CFrame.new(0.09 * v116, 0, -2.5) * CFrame_Angles_ret2 * CFrame_Angles_ret3 * CFrame.Angles(math.rad(-2 * v116), 0, 0), 2.1, 0.03, 0.025, Color3_fromRGB_ret4, 0.45);
        blade(CFrame.new(0.16 * v116, 0, -2.2) * CFrame_Angles_ret2 * CFrame_Angles_ret3 * CFrame.Angles(math.rad(-3.5 * v116), 0, 0), 1.3, 0.03, 0.025, Color3_fromRGB_ret5, 0.55);
    end;

    local v117 = part(Enum.PartType.Cylinder, Vector3.new(5.9, 0.09, 0.09), Color3_fromRGB_ret5, 0.05);
    local v118 = CFrame.new(0, 0, 0.65) * CFrame_Angles_ret;
    v117.Parent = Model;
    v117.CFrame = v118;
    table.insert(u89, v117);
    local v119 = part(Enum.PartType.Cylinder, Vector3.new(5.6, 0.26, 0.26), Color3_fromRGB_ret2, 0.86);
    local v120 = CFrame.new(0, 0, 0.55) * CFrame_Angles_ret;
    v119.Parent = Model;
    v119.CFrame = v120;
    table.insert(u89, v119);

    for i, v in ipairs({ { 0.07, 0.04, -0.6, 2.6 }, { -0.06, 0.05, 1.2, 2.2 }, { 0.03, -0.08, 2.4, 1.6 }, { -0.05, -0.06, -1.3, 1.4 } }) do
        local Vector3_new_ret = Vector3.new(0.035, 0.035, v[4]);
        local v121 = part(Enum.PartType.Block, Vector3_new_ret, i % 2 == 0 and Color3_fromRGB_ret4 or Color3_fromRGB_ret5, 0.35, nil);
        local SpecialMesh = Instance.new("SpecialMesh");
        SpecialMesh.MeshType = Enum.MeshType.Sphere;
        SpecialMesh.Parent = v121;
        local CFrame_new_ret3 = CFrame.new(v[1], v[2], v[3]);
        v121.Parent = Model;
        v121.CFrame = CFrame_new_ret3;
        table.insert(u89, v121);
    end;

    blade(CFrame.new(0, 0, 3.55) * CFrame_Angles_ret3, 0.75, 0.08, 0.04, Color3_fromRGB_ret5, 0.1);
    blade(CFrame.new(0, 0, 3.55) * CFrame_Angles_ret3 * CFrame_Angles_ret2, 0.75, 0.08, 0.04, Color3_fromRGB_ret5, 0.1);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, -4.2);
    Attachment.Parent = v88;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, 0, 0.6);
    Attachment2.Parent = v88;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = Vector3.new(0, 0.5, -2.5);
    Attachment3.Parent = v88;
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Position = Vector3.new(0, -0.5, -2.5);
    Attachment4.Parent = v88;
    local Attachment5 = Instance.new("Attachment");
    Attachment5.Position = Vector3.new(0, 0.18, 3.1);
    Attachment5.Parent = v88;
    local Attachment6 = Instance.new("Attachment");
    Attachment6.Position = Vector3.new(0, -0.18, 3.1);
    Attachment6.Parent = v88;
    local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

    if not SoulWardenFX then
        SoulWardenFX = Instance.new("Folder");
        SoulWardenFX.Name = "SoulWardenFX";
        SoulWardenFX.Archivable = false;
        SoulWardenFX.Parent = workspace;
    end;

    Model.Parent = SoulWardenFX;

    return Model, u89, {
        Head = Attachment,
        Middle = Attachment2,
        Top = Attachment3,
        Bottom = Attachment4,
        TailTop = Attachment5,
        TailBottom = Attachment6,
        Root = v88
    };
end;

local function stickPoint(p122, p123, p124) -- Line: 428
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { p122 };
    local v125 = p124.Position - p123;
    local v126;

    if v125.Magnitude > 0.1 then
        v126 = workspace:Raycast(p123, v125 * 1.5, RaycastParams_new_ret);
    else
        v126 = false;
    end;

    if v126 then
        return v126.Position;
    end;

    return p124.Position - v125.Unit * 0.6;
end;

function u1.SoulCue(p127, p128, p129, p130) -- Line: 440
    -- upvalues: FX (copy)
    if p129 then
        local HumanoidRootPart = p129:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            p129 = HumanoidRootPart;
        elseif p129 then
            p129 = p129:FindFirstChild("Torso") or p129:FindFirstChild("UpperTorso") or (p129:FindFirstChild("HumanoidRootPart") or p129.PrimaryPart);
        end;
    end;

    if p129 then
        p127:PlayOnBeat(FX.Sounds:FindFirstChild(p128), p129, p130 or 0);
    end;
end;

function u1.SoulSpear(p131, u132, u133, p134, p135, p136) -- Line: 447
    -- upvalues: buildSpear (copy), setVisibility (copy), emitter (copy), mistSettings (copy), moteSettings (copy), Color3_fromRGB_ret2 (copy), part (copy), Color3_fromRGB_ret3 (copy), trail (copy), lanternPoint (copy), stickPoint (copy), hitBurst (copy), shockRing (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy), RunService (copy)
    local u137;

    if u133 then
        u137 = u133:FindFirstChild("Torso") or u133:FindFirstChild("UpperTorso") or (u133:FindFirstChild("HumanoidRootPart") or u133.PrimaryPart);
    else
        u137 = u133;
    end;

    if not (u132 and u137) then
        return;
    end;

    local u138 = p134 or 3.8;
    local u139 = p135 or 0.22;
    local u140 = p136 or 0.45;
    local math_max_ret = math.max(u140 + 0.4, u138 - 1.05);
    p131:SoulCue("SoulwardenSpearDraw", u132, u140);
    p131:SoulCue("SoulwardenSpearThrow", u132, u138);
    p131:SoulCue("SoulwardenSpearImpact", u133, u138 + u139);
    local u141, u142, v143 = buildSpear();
    setVisibility(u142, 0);
    local CFrame_new = CFrame.new;
    local v144;

    if u132 then
        v144 = u132:FindFirstChild("Right Arm");
    else
        v144 = u132;
    end;

    local v145 = v144 and v144.CFrame * Vector3.new(0, -1.15, 0);

    if not v145 then
        if u132 then
            v145 = u132:FindFirstChild("Torso") or u132:FindFirstChild("UpperTorso") or (u132:FindFirstChild("HumanoidRootPart") or u132.PrimaryPart);
        else
            v145 = u132;
        end;

        if v145 then
            local v146;

            if u132 then
                v146 = u132:FindFirstChild("Torso") or u132:FindFirstChild("UpperTorso") or (u132:FindFirstChild("HumanoidRootPart") or u132.PrimaryPart);
            else
                v146 = u132;
            end;

            v145 = v146.Position;
        end;
    end;

    u141:PivotTo(CFrame_new(v145));
    local u147 = emitter(v143.Head, (mistSettings(0, 1.6, 0.9)));
    local u148 = emitter(v143.Head, (moteSettings(0, 0.22)));
    local u149 = emitter(v143.Middle, (mistSettings(0, 0.9, 0.6)));
    u149.Shape = Enum.ParticleEmitterShape.Box;
    local Root = v143.Root;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Brightness = 0;
    PointLight.Range = 10;
    PointLight.Shadows = false;
    PointLight.Parent = Root;
    local u150 = part(Enum.PartType.Ball, Vector3.new(0.2, 0.2, 0.2), Color3_fromRGB_ret2, 0.6);
    local PointLight2 = Instance.new("PointLight");
    PointLight2.Color = Color3_fromRGB_ret2;
    PointLight2.Brightness = 0;
    PointLight2.Range = 12;
    PointLight2.Shadows = false;
    PointLight2.Parent = u150;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = u150;
    local u151 = emitter(Attachment, (mistSettings(0, 1.2, 0.8)));
    local Beam = Instance.new("Beam");
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, 0, 0);
    Attachment2.Parent = u150;
    Beam.Attachment0 = Attachment2;
    Beam.Attachment1 = v143.Head;
    Beam.Texture = "rbxassetid://123637617050913";
    Beam.TextureLength = 3;
    Beam.TextureSpeed = 2.5;
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.Brightness = 1.2;
    Beam.FaceCamera = true;
    Beam.Color = ColorSequence.new(Color3_fromRGB_ret2, Color3_fromRGB_ret3);
    Beam.Width0 = 0.35;
    Beam.Width1 = 0.18;
    Beam.Transparency = NumberSequence.new(1);
    Beam.Parent = Attachment2;
    local u152 = { trail(v143.Root, v143.Top, v143.Bottom, 0.32, 0), (trail(v143.Root, v143.TailTop, v143.TailBottom, 0.22, 0)) };

    for _, v in ipairs(u152) do
        v.Enabled = false;
    end;

    local u153 = Vector3.new(0, 0, -1);
    local u154 = nil;
    local u155 = nil;
    local u156 = false;
    local u157 = u138 + u139 + 3;

    local function u176(p158) -- Line: 497
        -- upvalues: lanternPoint (ref), u132 (copy), u137 (copy), u150 (copy), u138 (ref), u140 (ref), math_max_ret (copy), setVisibility (ref), u142 (copy), u153 (ref), u141 (copy), Beam (copy), PointLight2 (copy), u151 (copy), u147 (copy), u149 (copy), u148 (copy), PointLight (copy), u139 (ref), u154 (ref), u152 (copy), u155 (ref), stickPoint (ref), u133 (copy), hitBurst (ref), shockRing (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), u156 (ref)
        local v159 = lanternPoint(u132) or u137.Position;
        local v160 = u132;
        local v161;

        if v160 then
            v161 = v160:FindFirstChild("Right Arm");
        else
            v161 = v160;
        end;

        local v162 = v161 and v161.CFrame * Vector3.new(0, -1.15, 0);

        if not v162 then
            if v160 then
                v162 = v160:FindFirstChild("Torso") or v160:FindFirstChild("UpperTorso") or (v160:FindFirstChild("HumanoidRootPart") or v160.PrimaryPart);
            else
                v162 = v160;
            end;

            if v162 then
                if v160 then
                    v160 = v160:FindFirstChild("Torso") or v160:FindFirstChild("UpperTorso") or (v160:FindFirstChild("HumanoidRootPart") or v160.PrimaryPart);
                end;

                v162 = v160.Position;
            end;
        end;

        u150.Position = v159;

        if p158 >= u138 then
            if p158 >= u138 + u139 then
                if not u155 then
                    for _, v in ipairs(u152) do
                        v.Enabled = false;
                    end;

                    u147.Rate = 5;
                    u148.Rate = 4;
                    u149.Rate = 6;
                    PointLight.Brightness = 1.5;
                    local v163 = stickPoint(u133, u154 or u137.Position - u153 * 6, u137) + u153 * 1.4;
                    local CFrame_lookAt_ret = CFrame.lookAt(v163 - u153 * 5.4, v163);
                    u155 = u137.CFrame:ToObjectSpace(CFrame_lookAt_ret);
                    hitBurst(v163 - u153 * 1.4, 1.3);
                    shockRing(v163 - u153 * 1.4, 5, 0.4, true, -u153);
                    local v164 = holder("Hit", u137.Position);
                    burst(v164, {
                        Slash = 1
                    });

                    if v164 then
                        Debris:AddItem(v164, GameSpeed.Time(2));
                    end;
                end;

                if u137.Parent then
                    u141:PivotTo(u137.CFrame * u155);
                end;

                local math_clamp_ret = math.clamp((p158 - u138 - u139 - 2.2) / 0.6, 0, 1);
                local v165 = 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                setVisibility(u142, v165);

                if v165 <= 0 and not u156 then
                    u156 = true;
                    u147.Rate = 0;
                    u148.Rate = 0;
                    u149.Rate = 0;
                    u147:Emit(6);
                end;

                return;
            end;

            if not u154 then
                u154 = u141:GetPivot().Position;

                for _, v in ipairs(u152) do
                    v.Enabled = true;
                end;

                Beam.Transparency = NumberSequence.new(1);
                u150.Transparency = 1;
                PointLight2.Brightness = 0;
                u151.Rate = 0;
                u147.Rate = 70;
                u149.Rate = 40;
                u148.Rate = 60;
                PointLight.Brightness = 4;
                setVisibility(u142, 1);
            end;

            local v166 = u137.Parent and u137.Position or u154;
            local v167 = v166 - u154;

            if v167.Magnitude > 0.05 then
                u153 = v167.Unit;
            end;

            local math_clamp_ret = math.clamp((p158 - u138) / u139, 0, 1);
            local v168 = u154:Lerp(v166, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            u141:PivotTo(CFrame.lookAt(v168 - u153 * 5.4, v168));

            return;
        end;

        local math_clamp_ret = math.clamp((p158 - u140) / (math_max_ret - u140), 0, 1);
        local v169 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        local math_clamp_ret2 = math.clamp((p158 - u140) / 0.5, 0, 1);
        setVisibility(u142, math_clamp_ret2 * (0.25 + 0.75 * v169));
        local v170 = v159 - v162;
        local v171 = u137.Position - v162;
        local math_clamp_ret3 = math.clamp((p158 - math_max_ret) / 0.6, 0, 1);
        local v172 = math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
        local v173 = v170.Magnitude > 0.05 and v170.Unit or u153;

        if v171.Magnitude > 0.05 then
            v173 = v173:Lerp(v171.Unit, v172);
        end;

        if v173.Magnitude > 0.01 then
            u153 = v173.Unit;
        end;

        local v174 = (1 - v169) * 2.4 * (1 - v172);
        u141:PivotTo(CFrame.lookAt(v162 + u153 * v174, v162 + u153 * (v174 + 1)));
        local v175 = math_clamp_ret2 * (1 - v172);
        Beam.Transparency = NumberSequence.new(1 - 0.5 * v175);
        u150.Size = Vector3.new(1, 1, 1) * (0.3 + 0.5 * v175);
        u150.Transparency = 1 - 0.4 * v175;
        PointLight2.Brightness = 3 * v175;
        u151.Rate = 18 * v175;
        u147.Rate = 6 + 10 * v169;
        u149.Rate = math_clamp_ret2 * 14;
        u148.Rate = 10 * v169;
        PointLight.Brightness = 2 * v169;
    end;

    local function u177() -- Line: 583
        -- upvalues: u141 (copy), u150 (copy)
        u141:Destroy();
        u150:Destroy();
    end;

    local u178 = GameSpeed.Clock();
    local u179 = nil;
    u179 = RunService.Heartbeat:Connect(function() -- Line: 317
        -- upvalues: GameSpeed (ref), u178 (copy), u157 (copy), u179 (ref), u177 (copy), u176 (copy)
        local v180 = GameSpeed.Clock() - u178;

        if u157 > v180 then
            u176(v180);

            return;
        end;

        u179:Disconnect();

        if u177 then
            u177();
        end;
    end);
end;

local function halo(p181, p182, p183, p184, p185) -- Line: 589
    -- upvalues: emitter (copy), Color3_fromRGB_ret3 (copy)
    p181.Transparency = 1;
    p181:SetAttribute("BaseTransparency", 1);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = p181;

    return emitter(Attachment, {
        Texture = "rbxassetid://80076016664284",
        Light = 1,
        Brightness = 1.6,
        Locked = true,
        Colour = p183,
        EndColour = Color3_fromRGB_ret3,
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p182), NumberSequenceKeypoint.new(1, p182 * 1.15) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, p184), NumberSequenceKeypoint.new(1, 1) }),
        Lifetime = NumberRange.new(0.18, 0.26),
        Speed = NumberRange.new(0),
        RotSpeed = NumberRange.new(-90, 90),
        Rate = p185 or 30
    });
end;

local function buildOrb(p186) -- Line: 609
    -- upvalues: part (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), halo (copy), emitter (copy), moteSettings (copy), mistSettings (copy), trail (copy)
    local v187 = part(Enum.PartType.Ball, Vector3.new(1, 1, 1) * p186, Color3_fromRGB_ret, 0.3);
    local v188 = part(Enum.PartType.Ball, Vector3.new(1, 1, 1) * p186 * 1.7, Color3_fromRGB_ret2, 0.62);
    local v189 = part(Enum.PartType.Ball, Vector3.new(1, 1, 1) * p186 * 2.6, Color3_fromRGB_ret3, 0.86);
    local v190 = halo(v188, 2.2, Color3_fromRGB_ret2, 0.25, 30);
    v189.Transparency = 1;
    v189:SetAttribute("BaseTransparency", 1);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = v187;
    local v191 = emitter(Attachment, (moteSettings(0, 0.18)));
    v191.Speed = NumberRange.new(0.3, 1.2);
    local v192 = emitter(Attachment, (mistSettings(0, 1, 0.6)));
    local Vector3_new_ret = Vector3.new(0, p186 * 0.5, 0);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3_new_ret or Vector3.new(0, 0, 0);
    Attachment2.Parent = v187;
    local Vector3_new_ret2 = Vector3.new(0, -p186 * 0.5, 0);
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = Vector3_new_ret2 or Vector3.new(0, 0, 0);
    Attachment3.Parent = v187;
    local v193 = trail(v187, Attachment2, Attachment3, 0.35, 0);
    v193.Enabled = false;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Brightness = 2;
    PointLight.Range = 10;
    PointLight.Shadows = false;
    PointLight.Parent = v187;

    return {
        ShellGlow = v190,
        Core = v187,
        Shell = v188,
        Halo = v189,
        Motes = v191,
        Mist = v192,
        Tail = v193,
        Light = PointLight,
        Top = Attachment2,
        Bottom = Attachment3
    };
end;

local function placeOrb(p194, p195, p196, p197) -- Line: 628
    p194.Core.Size = Vector3.new(1, 1, 1) * p196;
    p194.Shell.Size = Vector3.new(1, 1, 1) * p196 * (math.sin(p197 * 9) * 0.12 + 1.7);
    p194.Halo.Size = Vector3.new(1, 1, 1) * p196 * (math.sin(p197 * 5) * 0.2 + 2.6);
    p194.Core.CFrame = CFrame.new(p195) * CFrame.Angles(0, p197 * 3, 0);
    p194.Shell.CFrame = CFrame.new(p195) * CFrame.Angles(p197 * 2, 0, p197);
    p194.Halo.Position = p195;
    p194.Top.Position = Vector3.new(0, p196 * 0.45, 0);
    p194.Bottom.Position = Vector3.new(0, -p196 * 0.45, 0);
end;

local function destroyOrb(p198) -- Line: 639
    for _, v in ipairs({ "Core", "Shell", "Halo" }) do
        if p198[v] then
            p198[v]:Destroy();
        end;
    end;
end;

function u1.SoulOrb(p199, u200, p201, p202, p203, p204, p205) -- Line: 647
    -- upvalues: buildOrb (copy), holder (copy), lanternPoint (copy), setRates (copy), placeOrb (copy), burst (copy), flash (copy), Color3_fromRGB_ret (copy), hitBurst (copy), shockRing (copy), groundBelow (copy), ignoreList (copy), Debris (copy), GameSpeed (copy), destroyOrb (copy), RunService (copy)
    local u206;

    if p201 then
        u206 = p201:FindFirstChild("Torso") or p201:FindFirstChild("UpperTorso") or (p201:FindFirstChild("HumanoidRootPart") or p201.PrimaryPart);
    else
        u206 = p201;
    end;

    if not (u200 and u206) then
        return;
    end;

    local u207 = p202 or 1.9;
    local u208 = p203 or 0.3;
    local u209 = p204 or 0.25;
    local u210 = p205 or 0.35;
    p199:SoulCue("SoulwardenOrbGather", u200, u207);
    p199:SoulCue("SoulwardenOrbToss", u200, u207);
    p199:SoulCue("SoulwardenOrbImpact", p201, u207 + u208 + u209);
    local u211 = buildOrb(0.1);
    u211.ShellGlow.Rate = 0;
    local u212 = holder("Charge", lanternPoint(u200) or u206.Position);
    local u213 = {
        Tongues = 70,
        Glow = 22,
        Core = 26
    };

    local function feed(p214, p215) -- Line: 663
        -- upvalues: u212 (copy), setRates (ref)
        if u212 then
            u212.WorldPosition = p214;
            setRates(u212, {
                Tongues = 70 * p215,
                Glow = 22 * p215,
                Core = 26 * p215
            });
        end;
    end;

    local u216 = holder("Gather", lanternPoint(u200) or u206.Position);
    local u217 = nil;
    local u218 = nil;
    local u219 = false;
    local u220 = u207 + u208 + u209 + 0.1;

    local function u231(p221) -- Line: 672
        -- upvalues: lanternPoint (ref), u200 (copy), u206 (copy), u207 (ref), u210 (ref), placeOrb (ref), u211 (copy), u212 (copy), setRates (ref), u213 (copy), u216 (copy), burst (ref), u208 (ref), u218 (ref), u217 (ref), flash (ref), Color3_fromRGB_ret (ref), u209 (ref), u219 (ref), hitBurst (ref), shockRing (ref), groundBelow (ref), ignoreList (ref), holder (ref), Debris (ref), GameSpeed (ref)
        local v222 = lanternPoint(u200) or u206.Position;
        local v223 = u200;
        local v224;

        if v223 then
            v224 = v223:FindFirstChild("Right Arm");
        else
            v224 = v223;
        end;

        local v225 = v224 and v224.CFrame * Vector3.new(0, -1.15, 0);

        if not v225 then
            if v223 then
                v225 = v223:FindFirstChild("Torso") or v223:FindFirstChild("UpperTorso") or (v223:FindFirstChild("HumanoidRootPart") or v223.PrimaryPart);
            else
                v225 = v223;
            end;

            if v225 then
                if v223 then
                    v223 = v223:FindFirstChild("Torso") or v223:FindFirstChild("UpperTorso") or (v223:FindFirstChild("HumanoidRootPart") or v223.PrimaryPart);
                end;

                v225 = v223.Position;
            end;
        end;

        if p221 < u207 then
            local math_clamp_ret = math.clamp((p221 - u210) / (u207 - u210 - 0.2), 0, 1);
            local v226 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            local math_clamp_ret2 = math.clamp((p221 - u210 - 0.6) / 0.6, 0, 1);
            local v227 = v222:Lerp(v225, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            placeOrb(u211, v227, 0.08 + 0.62 * v226, p221);

            if u212 then
                u212.WorldPosition = v227;
                setRates(u212, {
                    Tongues = u213.Tongues * v226,
                    Glow = u213.Glow * v226,
                    Core = u213.Core * v226
                });
            end;

            u211.Motes.Rate = 30 * v226;
            u211.ShellGlow.Rate = 30 * v226;
            u211.Mist.Rate = 10 * v226;
            u211.Light.Brightness = 1 + 3 * v226;

            if u216 then
                u216.WorldPosition = v227;
                burst(u216, {
                    Motes = v226 > 0 and 1 or 0
                });
            end;
        elseif p221 < u207 + u208 then
            if not u218 then
                u218 = u211.Core.Position;
                u217 = u218 + Vector3.new(0, 6.5, 0) + (u206.Position - u218) * 0.25;
                u211.Tail.Enabled = true;
                u211.Motes.Rate = 50;
                flash(u218, 2.4, Color3_fromRGB_ret, 0.25, 0.2);
            end;

            placeOrb(u211, u218:Lerp(u217, 1 - (1 - (p221 - u207) / u208) ^ 3), 0.7, p221);
            local Position = u211.Core.Position;

            if u212 then
                u212.WorldPosition = Position;
                setRates(u212, {
                    Tongues = u213.Tongues * 1,
                    Glow = u213.Glow * 1,
                    Core = u213.Core * 1
                });
            end;
        else
            local math_clamp_ret = math.clamp((p221 - u207 - u208) / u209, 0, 1);
            local v228 = u206.Parent and u206.Position or u217;
            local v229 = u217 + Vector3.new(0, 1.5, 0);
            placeOrb(u211, u217:Lerp(v229, math_clamp_ret):Lerp(v229:Lerp(v228, math_clamp_ret), math_clamp_ret * math_clamp_ret), 0.7 - math_clamp_ret * 0.2, p221);
            local Position = u211.Core.Position;

            if u212 then
                u212.WorldPosition = Position;
                setRates(u212, {
                    Tongues = u213.Tongues * 1,
                    Glow = u213.Glow * 1,
                    Core = u213.Core * 1
                });
            end;

            if math_clamp_ret >= 1 and not u219 then
                u219 = true;
                hitBurst(v228, 1.2);
                shockRing(groundBelow(v228, (ignoreList())) + Vector3.new(0, 0.15, 0), 9, 0.6);
                local v230 = holder("Ground", groundBelow(v228, (ignoreList())) + Vector3.new(0, 0.05, 0));
                burst(v230, {
                    Ring = 1,
                    Sparks = 30,
                    Tongues = 12,
                    Column = 8
                });

                if v230 then
                    Debris:AddItem(v230, GameSpeed.Time(2.5));
                end;
            end;
        end;
    end;

    local function u232() -- Line: 719
        -- upvalues: u219 (ref), u206 (copy), hitBurst (ref), u211 (copy), destroyOrb (ref), u216 (copy), Debris (ref), u212 (copy), setRates (ref)
        if not u219 and u206.Parent then
            hitBurst(u206.Position, 1.2);
        end;

        u211.Motes.Rate = 0;
        u211.Mist.Rate = 0;
        u211.Tail.Enabled = false;
        task.delay(0.05, function() -- Line: 726
            -- upvalues: destroyOrb (ref), u211 (ref)
            destroyOrb(u211);
        end);

        if u216 then
            Debris:AddItem(u216, 1);
        end;

        if u212 then
            setRates(u212, {
                Tongues = 0,
                Glow = 0,
                Core = 0
            });
            Debris:AddItem(u212, 1);
        end;
    end;

    local u233 = GameSpeed.Clock();
    local u234 = nil;
    u234 = RunService.Heartbeat:Connect(function() -- Line: 317
        -- upvalues: GameSpeed (ref), u233 (copy), u220 (copy), u234 (ref), u232 (copy), u231 (copy)
        local v235 = GameSpeed.Clock() - u233;

        if u220 > v235 then
            u231(v235);

            return;
        end;

        u234:Disconnect();

        if u232 then
            u232();
        end;
    end);
end;

local function buildWisp(p236) -- Line: 739
    -- upvalues: part (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), halo (copy), trail (copy), Color3_fromRGB_ret3 (copy), emitter (copy), moteSettings (copy), Color3_fromRGB_ret2 (copy)
    local v237 = p236 or 1;
    local v238 = part(Enum.PartType.Ball, Vector3.new(0.34, 0.34, 0.34) * v237, Color3_fromRGB_ret, 0.25);
    local v239 = part(Enum.PartType.Ball, Vector3.new(0.7, 0.7, 0.7) * v237, Color3_fromRGB_ret4, 0.6);
    halo(v239, 1.3 * v237, Color3_fromRGB_ret4, 0.25, 26);
    local Vector3_new_ret = Vector3.new(0, 0.17 * v237, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3_new_ret or Vector3.new(0, 0, 0);
    Attachment.Parent = v238;
    local Vector3_new_ret2 = Vector3.new(0, -0.17 * v237, 0);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3_new_ret2 or Vector3.new(0, 0, 0);
    Attachment2.Parent = v238;
    local v240 = trail(v238, Attachment, Attachment2, 0.5, 0);
    v240.Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret4);
    v240.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 0.55), NumberSequenceKeypoint.new(1, 0) });
    local Vector3_new_ret3 = Vector3.new(0, 0.32 * v237, 0);
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = Vector3_new_ret3 or Vector3.new(0, 0, 0);
    Attachment3.Parent = v238;
    local Vector3_new_ret4 = Vector3.new(0, -0.32 * v237, 0);
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Position = Vector3_new_ret4 or Vector3.new(0, 0, 0);
    Attachment4.Parent = v238;
    local v241 = trail(v238, Attachment3, Attachment4, 0.3, 0);
    v241.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) });
    v241.Color = ColorSequence.new(Color3_fromRGB_ret4, Color3_fromRGB_ret3);
    local Attachment5 = Instance.new("Attachment");
    Attachment5.Position = Vector3.new(0, 0, 0);
    Attachment5.Parent = v238;
    local v242 = emitter(Attachment5, (moteSettings(22, 0.12 * v237)));
    v242.Speed = NumberRange.new(0.2, 0.8);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Brightness = 1.6;
    PointLight.Range = 7;
    PointLight.Shadows = false;
    PointLight.Parent = v238;

    return {
        Head = v238,
        Shell = v239,
        Motes = v242,
        Light = PointLight,
        Tails = { v240, v241 }
    };
end;

local function placeWisp(p243, p244, p245) -- Line: 760
    p243.Head.Position = p244;
    p243.Shell.Position = p244;
    p243.Shell.Size = Vector3.new(1, 1, 1) * (p243.Shell:GetAttribute("Base") or p243.Shell.Size.X) * (math.sin(p245 * 14) * 0.12 + 1);
end;

local function endWisp(p246) -- Line: 766
    -- upvalues: Debris (copy)
    p246.Motes.Rate = 0;

    for _, v in ipairs(p246.Tails) do
        v.Enabled = false;
    end;

    p246.Head.Transparency = 1;
    p246.Shell.Transparency = 1;
    p246.Light.Enabled = false;
    Debris:AddItem(p246.Head, 1);
    Debris:AddItem(p246.Shell, 0.1);
end;

function u1.SoulWispShot(p247, u248, p249, p250, p251) -- Line: 778
    -- upvalues: GameSpeed (copy), lanternPoint (copy), flash (copy), Color3_fromRGB_ret (copy), buildWisp (copy), endWisp (copy), Color3_fromRGB_ret4 (copy), holder (copy), burst (copy), Debris (copy), RunService (copy)
    local u252;

    if p249 then
        u252 = p249:FindFirstChild("Torso") or p249:FindFirstChild("UpperTorso") or (p249:FindFirstChild("HumanoidRootPart") or p249.PrimaryPart);
    else
        u252 = p249;
    end;

    if not (u248 and u252) then
        return;
    end;

    local v253 = p250 or 1.45;
    local u254 = p251 or 0.35;
    local u255 = p249 == u248;
    p247:SoulCue("SoulwardenWispShot", u248, v253 + u254 * 0.5);
    GameSpeed.Delay(math.max(0, v253 - 0.35), function() -- Line: 787
        -- upvalues: lanternPoint (ref), u248 (copy), flash (ref), Color3_fromRGB_ret (ref)
        local v256 = lanternPoint(u248);

        if v256 then
            flash(v256, 1.4, Color3_fromRGB_ret, 0.3, 0.3);
        end;
    end);
    GameSpeed.Delay(v253, function() -- Line: 793
        -- upvalues: lanternPoint (ref), u248 (copy), u252 (copy), buildWisp (ref), flash (ref), Color3_fromRGB_ret (ref), u255 (copy), u254 (ref), endWisp (ref), Color3_fromRGB_ret4 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), RunService (ref)
        local u257 = lanternPoint(u248) or u252.Position;
        local u258 = buildWisp(1);
        u258.Shell:SetAttribute("Base", u258.Shell.Size.X);
        flash(u257, 2, Color3_fromRGB_ret, 0.25, 0.15);
        local u259 = u248:FindFirstChild("HumanoidRootPart") and u248.HumanoidRootPart.CFrame.RightVector or Vector3.new(1, 0, 0);
        local u260 = u255 and u254 + 0.35 or u254;

        local function u268(p261) -- Line: 800
            -- upvalues: u260 (copy), u252 (ref), u257 (copy), u255 (ref), u259 (copy), u258 (copy)
            local v262 = p261 / u260;
            local v263 = u252.Parent and u252.Position or u257;
            local v264 = u255 and math.sin(v262 * 3.141592653589793) * 4 or math.sin(v262 * 3.141592653589793) * 1.4;
            local v265 = math.sin(v262 * 3.141592653589793 * 3) * 0.45 * (1 - v262);
            local math_clamp_ret = math.clamp(v262, 0, 1);
            local v266 = u257:Lerp(v263, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)) + Vector3.new(0, v264, 0) + u259 * v265;

            if u255 then
                v266 = v266 + u259 * math.sin(v262 * 3.141592653589793) * 2;
            end;

            local v267 = u258;
            v267.Head.Position = v266;
            v267.Shell.Position = v266;
            v267.Shell.Size = Vector3.new(1, 1, 1) * (v267.Shell:GetAttribute("Base") or v267.Shell.Size.X) * (math.sin(p261 * 14) * 0.12 + 1);
        end;

        local function u271() -- Line: 810
            -- upvalues: endWisp (ref), u258 (copy), u252 (ref), flash (ref), Color3_fromRGB_ret4 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
            endWisp(u258);

            if u252.Parent then
                flash(u252.Position, 2.6, Color3_fromRGB_ret4, 0.35, 0.3);
                local v269 = holder("Echo", u252.Position);
                burst(v269, {
                    Flare = 1
                });

                if v269 then
                    Debris:AddItem(v269, GameSpeed.Time(1.5));
                end;

                local v270 = holder("Hit", u252.Position);
                burst(v270, {
                    Shards = 16
                });

                if v270 then
                    Debris:AddItem(v270, GameSpeed.Time(2));
                end;
            end;
        end;

        local u272 = GameSpeed.Clock();
        local u273 = nil;
        u273 = RunService.Heartbeat:Connect(function() -- Line: 317
            -- upvalues: GameSpeed (ref), u272 (copy), u260 (copy), u273 (ref), u271 (copy), u268 (copy)
            local v274 = GameSpeed.Clock() - u272;

            if u260 > v274 then
                u268(v274);

                return;
            end;

            u273:Disconnect();

            if u271 then
                u271();
            end;
        end);
    end);
end;

function u1.SoulClap(p275, u276, p277) -- Line: 829
    -- upvalues: GameSpeed (copy), lanternPoint (copy), flash (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), shockRing (copy), groundBelow (copy), ignoreList (copy), holder (copy), burst (copy), Debris (copy), part (copy), TweenService (copy)
    if not u276 then
        return;
    end;

    p275:SoulCue("SoulwardenClap", u276, p277 or 1.5);
    GameSpeed.Delay(p277 or 1.5, function() -- Line: 834
        -- upvalues: u276 (copy), lanternPoint (ref), flash (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), shockRing (ref), groundBelow (ref), ignoreList (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), part (ref), TweenService (ref)
        local v278 = u276;
        local v279;

        if v278 then
            v279 = v278:FindFirstChild("Right Arm");
        else
            v279 = v278;
        end;

        local v280 = v279 and v279.CFrame * Vector3.new(0, -1.15, 0);

        if not v280 then
            if v278 then
                v280 = v278:FindFirstChild("Torso") or v278:FindFirstChild("UpperTorso") or (v278:FindFirstChild("HumanoidRootPart") or v278.PrimaryPart);
            else
                v280 = v278;
            end;

            if v280 then
                if v278 then
                    v278 = v278:FindFirstChild("Torso") or v278:FindFirstChild("UpperTorso") or (v278:FindFirstChild("HumanoidRootPart") or v278.PrimaryPart);
                end;

                v280 = v278.Position;
            end;
        end;

        local HumanoidRootPart = u276:FindFirstChild("HumanoidRootPart");

        if not (v280 and HumanoidRootPart) then
            return;
        end;

        local v281 = v280:Lerp(lanternPoint(u276) or v280, 0.15) + HumanoidRootPart.CFrame.LookVector * 0.3;
        flash(v281, 2.2, Color3_fromRGB_ret, 0.22, 0.05);
        flash(v281, 4.2, Color3_fromRGB_ret2, 0.4, 0.55);
        shockRing(v281, 7, 0.45, true, HumanoidRootPart.CFrame.LookVector);
        shockRing(groundBelow(HumanoidRootPart.Position, (ignoreList())) + Vector3.new(0, 0.12, 0), 8, 0.6);
        local v282 = holder("Hit", v281);
        burst(v282, {
            Shards = 26,
            Smoke = 4
        });

        if v282 then
            Debris:AddItem(v282, GameSpeed.Time(2));
        end;

        local v283 = part(Enum.PartType.Ball, Vector3.new(0.2, 0.2, 0.2), Color3_fromRGB_ret, 1);
        v283.Position = v281;
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret2;
        PointLight.Brightness = 6;
        PointLight.Range = 16;
        PointLight.Shadows = false;
        PointLight.Parent = v283;
        TweenService:Create(PointLight, TweenInfo.new(GameSpeed.Time(0.5)), {
            Brightness = 0
        }):Play();
        Debris:AddItem(v283, GameSpeed.Time(0.6));
    end);
end;

local function fadeRay(u284, u285) -- Line: 858
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u286 = GameSpeed.Clock();
    local u287 = nil;
    u287 = RunService.Heartbeat:Connect(function() -- Line: 861
        -- upvalues: GameSpeed (ref), u286 (copy), u284 (copy), u287 (ref), u285 (copy)
        local v288 = (GameSpeed.Clock() - u286 - 0.08) / 0.45;

        if v288 < 1 and u284.Parent then
            if v288 > 0 then
                u284.Width0 = u285 * (1 - v288);
                u284.Width1 = u285 * 0.6 * (1 - v288);
            end;

            return;
        end;

        u287:Disconnect();

        if u284.Parent then
            u284.Enabled = false;
        end;
    end);
end;

function u1.SoulLanternBurst(p289, u290, p291, p292, u293) -- Line: 877
    -- upvalues: part (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), halo (copy), emitter (copy), moteSettings (copy), mistSettings (copy), holder (copy), lanternPoint (copy), setRates (copy), Debris (copy), flash (copy), Color3_fromRGB_ret3 (copy), shockRing (copy), TweenService (copy), GameSpeed (copy), burst (copy), RunService (copy)
    if not u290 then
        return;
    end;

    local u294 = p291 or 2.45;
    p289:SoulCue("SoulwardenLanternFlare", u290, u294);
    p289:SoulCue("SoulwardenLanternBurst", u290, u294);
    local u295 = p292 or 1.5;

    for i, v in ipairs(u293 or {}) do
        p289:SoulCue("ChainSnap", v, u294 + 0.04 + i * 0.06);
    end;

    local u296 = part(Enum.PartType.Ball, Vector3.new(0.3, 0.3, 0.3), Color3_fromRGB_ret, 1);
    local u297 = part(Enum.PartType.Ball, Vector3.new(0.6, 0.6, 0.6), Color3_fromRGB_ret2, 1);
    local u298 = halo(u297, 3.2, Color3_fromRGB_ret2, 0.2, 0);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Brightness = 0;
    PointLight.Range = 18;
    PointLight.Shadows = false;
    PointLight.Parent = u296;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = u296;
    local u299 = emitter(Attachment, (moteSettings(0, 0.2)));
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, 0, 0);
    Attachment2.Parent = u296;
    local u300 = emitter(Attachment2, (mistSettings(0, 1.4, 0.7)));
    local u301 = holder("Charge", lanternPoint(u290) or Vector3.new(0, 0, 0));
    local u302 = u294;

    local function u306(p303) -- Line: 895
        -- upvalues: lanternPoint (ref), u290 (copy), u295 (ref), u294 (ref), u296 (copy), u297 (copy), u298 (copy), PointLight (copy), u299 (copy), u300 (copy), u301 (copy), setRates (ref)
        local v304 = lanternPoint(u290);

        if not v304 then
            return;
        end;

        local math_clamp_ret = math.clamp((p303 - u295) / (u294 - u295), 0, 1);
        local v305 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        u296.Position = v304;
        u297.Position = v304;
        u296.Size = Vector3.new(1, 1, 1) * (0.3 + 0.9 * v305);
        u297.Size = Vector3.new(1, 1, 1) * (0.6 + 2.2 * v305) * (math.sin(p303 * 20) * 0.08 + 1);
        u296.Transparency = 1 - 0.6 * v305;
        u297.Transparency = 1;
        u298.Rate = 40 * v305;
        PointLight.Brightness = 4 * v305;
        u299.Rate = 40 * v305;
        u300.Rate = 14 * v305;

        if u301 then
            u301.WorldPosition = v304;
            setRates(u301, {
                Tongues = 90 * v305,
                Glow = 26 * v305,
                Core = 30 * v305
            });
        end;
    end;

    local function u314() -- Line: 915
        -- upvalues: lanternPoint (ref), u290 (copy), u296 (copy), u301 (copy), setRates (ref), Debris (ref), u297 (copy), flash (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref), shockRing (ref), part (ref), TweenService (ref), GameSpeed (ref), holder (ref), burst (ref), u293 (copy), RunService (ref)
        local v307 = lanternPoint(u290) or u296.Position;

        if u301 then
            setRates(u301, {
                Tongues = 0,
                Glow = 0,
                Core = 0
            });
            Debris:AddItem(u301, 1);
        end;

        u296:Destroy();
        u297:Destroy();
        flash(v307, 6, Color3_fromRGB_ret, 0.3, 0);
        flash(v307, 11, Color3_fromRGB_ret2, 0.55, 0.45);
        flash(v307, 16, Color3_fromRGB_ret3, 0.8, 0.75);
        shockRing(v307, 22, 0.7);
        local v308 = part(Enum.PartType.Ball, Vector3.new(0.2, 0.2, 0.2), Color3_fromRGB_ret, 1);
        v308.Position = v307;
        local PointLight2 = Instance.new("PointLight");
        PointLight2.Color = Color3_fromRGB_ret2;
        PointLight2.Brightness = 12;
        PointLight2.Range = 40;
        PointLight2.Shadows = false;
        PointLight2.Parent = v308;
        TweenService:Create(PointLight2, TweenInfo.new(GameSpeed.Time(0.9)), {
            Brightness = 0
        }):Play();
        Debris:AddItem(v308, GameSpeed.Time(1));
        local v309 = holder("Hit", v307);
        burst(v309, {
            Burst = 1,
            Shards = 60,
            Smoke = 10
        });

        if v309 then
            Debris:AddItem(v309, GameSpeed.Time(2.5));
        end;

        for _, v in ipairs(u293 or {}) do
            local v310;

            if v then
                v310 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
            else
                v310 = v;
            end;

            if v310 then
                local Attachment3 = Instance.new("Attachment");
                Attachment3.WorldPosition = v307;
                Attachment3.Parent = workspace.Terrain;
                local Attachment4 = Instance.new("Attachment");
                Attachment4.WorldPosition = v310.Position;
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
                    Beam.Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret2);
                    Beam.Transparency = NumberSequence.new(v2 < 1 and 0.05 or 0.55);
                    Beam.Parent = Attachment3;
                    local u311 = GameSpeed.Clock();
                    local u312 = nil;
                    u312 = RunService.Heartbeat:Connect(function() -- Line: 861
                        -- upvalues: GameSpeed (ref), u311 (copy), Beam (copy), u312 (ref), v2 (copy)
                        local v313 = (GameSpeed.Clock() - u311 - 0.08) / 0.45;

                        if v313 < 1 and Beam.Parent then
                            if v313 > 0 then
                                Beam.Width0 = v2 * (1 - v313);
                                Beam.Width1 = v2 * 0.6 * (1 - v313);
                            end;

                            return;
                        end;

                        u312:Disconnect();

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

    local u315 = GameSpeed.Clock();
    local u316 = nil;
    u316 = RunService.Heartbeat:Connect(function() -- Line: 317
        -- upvalues: GameSpeed (ref), u315 (copy), u302 (copy), u316 (ref), u314 (copy), u306 (copy)
        local v317 = GameSpeed.Clock() - u315;

        if u302 > v317 then
            u306(v317);

            return;
        end;

        u316:Disconnect();

        if u314 then
            u314();
        end;
    end);
end;

function u1.SoulRaiseWisp(p318, u319, u320, p321, p322) -- Line: 971
    -- upvalues: GameSpeed (copy), lanternPoint (copy), holder (copy), burst (copy), Debris (copy), flash (copy), Color3_fromRGB_ret (copy), buildWisp (copy), groundBelow (copy), ignoreList (copy), endWisp (copy), shockRing (copy), RunService (copy)
    if not u319 then
        return;
    end;

    local u323 = p321 or 2.5;
    local u324 = p322 or 3.2;
    p318:SoulCue("SoulwardenWispShot", u319, u323 + 0.2);
    local v325;

    if u320 then
        v325 = u320[1] or u319;
    else
        v325 = u319;
    end;

    p318:SoulCue("SoulwardenRise", v325, u324);
    GameSpeed.Delay(math.max(0, u323 - 0.9), function() -- Line: 979
        -- upvalues: lanternPoint (ref), u319 (copy), holder (ref), burst (ref), Debris (ref)
        local v326 = lanternPoint(u319);
        local v327 = v326 and holder("Gather", v326);

        if v327 then
            burst(v327, {
                Motes = 14
            });
            Debris:AddItem(v327, 1.5);
        end;
    end);
    GameSpeed.Delay(u323, function() -- Line: 989
        -- upvalues: lanternPoint (ref), u319 (copy), flash (ref), Color3_fromRGB_ret (ref), u320 (copy), buildWisp (ref), u324 (ref), u323 (ref), groundBelow (ref), ignoreList (ref), endWisp (ref), shockRing (ref), GameSpeed (ref), RunService (ref)
        local u328 = lanternPoint(u319);

        if not u328 then
            return;
        end;

        flash(u328, 2.2, Color3_fromRGB_ret, 0.3, 0.15);
        local u329 = {};

        for _, v in ipairs(u320 or {}) do
            local v330;

            if v then
                v330 = v:FindFirstChild("HumanoidRootPart");
            else
                v330 = v;
            end;

            if v330 then
                table.insert(u329, v330);
            end;
        end;

        if #u329 == 0 then
            return;
        end;

        local u331 = {};
        local u332 = {};

        for i, v in ipairs(u329) do
            local v333 = buildWisp(1.15);
            v333.Shell:SetAttribute("Base", v333.Shell.Size.X);
            u331[i] = v333;
            u332[i] = u328 + Vector3.new(0, 4.5, 0) + (v.Position - u328) * 0.35;
        end;

        local u334 = u324 - u323;
        local u335 = u334 * 0.45;

        local function u341(p336) -- Line: 1015
            -- upvalues: u331 (copy), u329 (copy), groundBelow (ref), ignoreList (ref), u335 (copy), u328 (copy), u332 (copy), u334 (copy)
            for i, v in ipairs(u331) do
                local v337 = groundBelow(u329[i].Position, (ignoreList()));
                local v338;

                if p336 < u335 then
                    local v339 = u328:Lerp(u332[i], 1 - (1 - p336 / u335) ^ 2);
                    local v340 = math.sin(p336 * 12 + i) * 0.25;
                    v338 = v339 + Vector3.new(v340, 0, 0);
                else
                    v338 = u332[i]:Lerp(v337 - Vector3.new(0, 0.5, 0), ((p336 - u335) / (u334 - u335)) ^ 2);
                end;

                v.Head.Position = v338;
                v.Shell.Position = v338;
                v.Shell.Size = Vector3.new(1, 1, 1) * (v.Shell:GetAttribute("Base") or v.Shell.Size.X) * (math.sin(p336 * 14) * 0.12 + 1);
            end;
        end;

        local function u343() -- Line: 1029
            -- upvalues: u331 (copy), endWisp (ref), groundBelow (ref), u329 (copy), ignoreList (ref), flash (ref), Color3_fromRGB_ret (ref), shockRing (ref)
            for i, v in ipairs(u331) do
                endWisp(v);
                local v342 = groundBelow(u329[i].Position, (ignoreList()));
                flash(v342 + Vector3.new(0, 0.3, 0), 3, Color3_fromRGB_ret, 0.3, 0.2);
                shockRing(v342 + Vector3.new(0, 0.12, 0), 7, 0.55);
            end;
        end;

        local u344 = GameSpeed.Clock();
        local u345 = nil;
        u345 = RunService.Heartbeat:Connect(function() -- Line: 317
            -- upvalues: GameSpeed (ref), u344 (copy), u334 (copy), u345 (ref), u343 (copy), u341 (copy)
            local v346 = GameSpeed.Clock() - u344;

            if u334 > v346 then
                u341(v346);

                return;
            end;

            u345:Disconnect();

            if u343 then
                u343();
            end;
        end);
    end);
end;

function u1.SoulBlockShield(p347, u348) -- Line: 1040
    -- upvalues: FX (copy), part (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), emitter (copy), moteSettings (copy), flash (copy), shockRing (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy), RunService (copy)
    local u349;

    if u348 then
        u349 = u348:FindFirstChild("HumanoidRootPart");
    else
        u349 = u348;
    end;

    if not u349 then
        return;
    end;

    local LookVector = u349.CFrame.LookVector;
    p347:PlaySkillSound(FX.Sounds:FindFirstChild("SoulwardenShield"), u349);

    local function placement() -- Line: 1047
        -- upvalues: u348 (copy), u349 (copy), LookVector (copy)
        local v350 = u348;
        local v351;

        if v350 then
            v351 = v350:FindFirstChild("Right Arm");
        else
            v351 = v350;
        end;

        local v352 = v351 and v351.CFrame * Vector3.new(0, -1.15, 0);

        if not v352 then
            if v350 then
                v352 = v350:FindFirstChild("Torso") or v350:FindFirstChild("UpperTorso") or (v350:FindFirstChild("HumanoidRootPart") or v350.PrimaryPart);
            else
                v352 = v350;
            end;

            if v352 then
                if v350 then
                    v350 = v350:FindFirstChild("Torso") or v350:FindFirstChild("UpperTorso") or (v350:FindFirstChild("HumanoidRootPart") or v350.PrimaryPart);
                end;

                v352 = v350.Position;
            end;
        end;

        local v353 = (v352 or u349.Position) + LookVector * 0.55 + Vector3.new(0, 0.35, 0);

        return CFrame.lookAt(v353, v353 + LookVector);
    end;

    local u354 = part(Enum.PartType.Cylinder, Vector3.new(0.08, 0.1, 0.1), Color3_fromRGB_ret2, 0.52);
    local u355 = part(Enum.PartType.Cylinder, Vector3.new(0.05, 0.1, 0.1), Color3_fromRGB_ret, 0.2);
    local u356 = part(Enum.PartType.Cylinder, Vector3.new(0.1, 0.1, 0.1), Color3_fromRGB_ret3, 0.55);
    local u357 = part(Enum.PartType.Ball, Vector3.new(0.05, 0.05, 0.05), Color3_fromRGB_ret, 0.05);
    local u358 = {
        u354,
        u355,
        u356,
        u357
    };
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, 0);
    Attachment.Parent = u357;
    local u359 = emitter(Attachment, (moteSettings(18, 0.14)));
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Brightness = 2.5;
    PointLight.Range = 8;
    PointLight.Shadows = false;
    PointLight.Parent = u357;
    local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
    local u360 = false;

    local function u370(p361) -- Line: 1062
        -- upvalues: u348 (copy), u349 (copy), LookVector (copy), u354 (copy), CFrame_Angles_ret (copy), u355 (copy), u356 (copy), u357 (copy), PointLight (copy), u360 (ref), flash (ref), Color3_fromRGB_ret (ref), shockRing (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        local v362 = u348;
        local v363;

        if v362 then
            v363 = v362:FindFirstChild("Right Arm");
        else
            v363 = v362;
        end;

        local v364 = v363 and v363.CFrame * Vector3.new(0, -1.15, 0);

        if not v364 then
            if v362 then
                v364 = v362:FindFirstChild("Torso") or v362:FindFirstChild("UpperTorso") or (v362:FindFirstChild("HumanoidRootPart") or v362.PrimaryPart);
            else
                v364 = v362;
            end;

            if v364 then
                if v362 then
                    v362 = v362:FindFirstChild("Torso") or v362:FindFirstChild("UpperTorso") or (v362:FindFirstChild("HumanoidRootPart") or v362.PrimaryPart);
                end;

                v364 = v362.Position;
            end;
        end;

        local v365 = (v364 or u349.Position) + LookVector * 0.55 + Vector3.new(0, 0.35, 0);
        local CFrame_lookAt_ret = CFrame.lookAt(v365, v365 + LookVector);
        local math_clamp_ret = math.clamp(p361 / 0.12, 0, 1);
        local v366 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        local math_clamp_ret2 = math.clamp((p361 - 0.12 - 0.45) / 0.25, 0, 1);
        local v367 = 1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
        local v368 = 2.3 * (0.4 + 0.6 * v366);
        u354.CFrame = CFrame_lookAt_ret * CFrame_Angles_ret;
        u355.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, 0.05) * CFrame_Angles_ret;
        u356.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, -0.03) * CFrame_Angles_ret;
        u357.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, -0.08);
        u354.Size = Vector3.new(0.08, v368, v368);
        u355.Size = Vector3.new(0.05, v368 * 1.08, v368 * 1.08);
        u356.Size = Vector3.new(0.1, v368 * 0.55, v368 * 0.55);
        u357.Size = Vector3.new(0.32, 0.32, 0.32) * v366;
        u354.Transparency = 1 - 0.48 * v367;
        u355.Transparency = 1 - 0.28 * v367;
        u356.Transparency = 1 - 0.5 * v367;
        u357.Transparency = 1 - 0.95 * v367;
        PointLight.Brightness = 2.5 * v367;

        if p361 > 0.12 and not u360 then
            u360 = true;
            flash(CFrame_lookAt_ret.Position, 2.6, Color3_fromRGB_ret, 0.25, 0.3);
            shockRing(CFrame_lookAt_ret.Position, 3.6, 0.35, true, LookVector);
            local v369 = holder("Hit", CFrame_lookAt_ret.Position);
            burst(v369, {
                Shards = 14
            });

            if v369 then
                Debris:AddItem(v369, GameSpeed.Time(1.5));
            end;
        end;
    end;

    local function u371() -- Line: 1090
        -- upvalues: u359 (copy), u358 (copy)
        u359.Rate = 0;

        for _, v in ipairs(u358) do
            v:Destroy();
        end;
    end;

    local u372 = GameSpeed.Clock();
    local u373 = nil;
    local u374 = 0.8200000000000001;
    u373 = RunService.Heartbeat:Connect(function() -- Line: 317
        -- upvalues: GameSpeed (ref), u372 (copy), u374 (copy), u373 (ref), u371 (copy), u370 (copy)
        local v375 = GameSpeed.Clock() - u372;

        if u374 > v375 then
            u370(v375);

            return;
        end;

        u373:Disconnect();

        if u371 then
            u371();
        end;
    end);
end;

function u1.SoulSnap(p376, u377, p378) -- Line: 1098
    -- upvalues: GameSpeed (copy), flash (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), holder (copy), burst (copy), Debris (copy), groundBelow (copy), ignoreList (copy), shockRing (copy)
    if not u377 then
        return;
    end;

    p376:SoulCue("SoulwardenSnap", u377, p378 or 1.7);
    GameSpeed.Delay(p378 or 1.7, function() -- Line: 1103
        -- upvalues: u377 (copy), flash (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), groundBelow (ref), ignoreList (ref), shockRing (ref)
        local v379 = u377;
        local v380;

        if v379 then
            v380 = v379:FindFirstChild("Right Arm");
        else
            v380 = v379;
        end;

        local v381 = v380 and v380.CFrame * Vector3.new(0, -1.15, 0);

        if not v381 then
            if v379 then
                v381 = v379:FindFirstChild("Torso") or v379:FindFirstChild("UpperTorso") or (v379:FindFirstChild("HumanoidRootPart") or v379.PrimaryPart);
            else
                v381 = v379;
            end;

            if v381 then
                if v379 then
                    v379 = v379:FindFirstChild("Torso") or v379:FindFirstChild("UpperTorso") or (v379:FindFirstChild("HumanoidRootPart") or v379.PrimaryPart);
                end;

                v381 = v379.Position;
            end;
        end;

        local HumanoidRootPart = u377:FindFirstChild("HumanoidRootPart");

        if not (v381 and HumanoidRootPart) then
            return;
        end;

        flash(v381, 1.6, Color3_fromRGB_ret, 0.18, 0);
        flash(v381, 3.2, Color3_fromRGB_ret2, 0.35, 0.5);
        local v382 = holder("Hit", v381);
        burst(v382, {
            Shards = 20
        });

        if v382 then
            Debris:AddItem(v382, GameSpeed.Time(1.5));
        end;

        local u383 = groundBelow(HumanoidRootPart.Position, (ignoreList())) + Vector3.new(0, 0.12, 0);
        shockRing(u383, 40, 1.4);
        GameSpeed.Delay(0.15, function() -- Line: 1118
            -- upvalues: shockRing (ref), u383 (copy)
            shockRing(u383, 28, 1.2);
        end);
    end);
end;

function u1.SoulSiphonDrain(p384, p385, u386) -- Line: 1124
    -- upvalues: FX (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy), flash (copy), Color3_fromRGB_ret4 (copy), buildWisp (copy), lanternPoint (copy), endWisp (copy), Color3_fromRGB_ret (copy), RunService (copy)
    if p385 then
        p385 = p385:FindFirstChild("Torso") or p385:FindFirstChild("UpperTorso") or (p385:FindFirstChild("HumanoidRootPart") or p385.PrimaryPart);
    end;

    if not (p385 and u386) then
        return;
    end;

    local Position = p385.Position;
    p384:PlaySkillSound(FX.Sounds:FindFirstChild("SoulDrain"), p385);
    local v387 = holder("Hit", Position);
    burst(v387, {
        Shards = 12,
        Smoke = 3
    });

    if v387 then
        Debris:AddItem(v387, GameSpeed.Time(2));
    end;

    flash(Position, 2.4, Color3_fromRGB_ret4, 0.3, 0.35);
    GameSpeed.Delay(0.15, function() -- Line: 1137
        -- upvalues: buildWisp (ref), Position (copy), lanternPoint (ref), u386 (copy), endWisp (ref), flash (ref), Color3_fromRGB_ret (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), RunService (ref)
        local u388 = buildWisp(0.9);
        u388.Shell:SetAttribute("Base", u388.Shell.Size.X);
        local u389 = Position + Vector3.new(0, 3.2, 0);

        local function u399(p390) -- Line: 1142
            -- upvalues: lanternPoint (ref), u386 (ref), Position (ref), u389 (copy), u388 (copy)
            local v391 = p390 / 0.75;
            local v392 = lanternPoint(u386) or Position;
            local v393 = Position:Lerp(u389, v391);
            local v394 = u389:Lerp(v392, v391);
            local v395 = math.sin(p390 * 16) * 0.3 * (1 - v391);
            local v396 = math.cos(p390 * 13) * 0.3 * (1 - v391);
            local Vector3_new_ret = Vector3.new(v395, 0, v396);
            local v397 = u388;
            local math_clamp_ret = math.clamp(v391, 0, 1);
            local v398 = v393:Lerp(v394, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)) + Vector3_new_ret;
            v397.Head.Position = v398;
            v397.Shell.Position = v398;
            v397.Shell.Size = Vector3.new(1, 1, 1) * (v397.Shell:GetAttribute("Base") or v397.Shell.Size.X) * (math.sin(p390 * 14) * 0.12 + 1);
        end;

        local function u402() -- Line: 1149
            -- upvalues: endWisp (ref), u388 (copy), lanternPoint (ref), u386 (ref), flash (ref), Color3_fromRGB_ret (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
            endWisp(u388);
            local v400 = lanternPoint(u386);

            if v400 then
                flash(v400, 1.8, Color3_fromRGB_ret, 0.3, 0.1);
                local v401 = holder("Hit", v400);
                burst(v401, {
                    Shards = 10
                });

                if v401 then
                    Debris:AddItem(v401, GameSpeed.Time(1.5));
                end;
            end;
        end;

        local u403 = GameSpeed.Clock();
        local u404 = nil;
        local u405 = 0.75;
        u404 = RunService.Heartbeat:Connect(function() -- Line: 317
            -- upvalues: GameSpeed (ref), u403 (copy), u405 (copy), u404 (ref), u402 (copy), u399 (copy)
            local v406 = GameSpeed.Clock() - u403;

            if u405 > v406 then
                u399(v406);

                return;
            end;

            u404:Disconnect();

            if u402 then
                u402();
            end;
        end);
    end);
end;

local u407 = {};

local function arena() -- Line: 1166
    local v408 = Vector3.new(0, 0, 0);
    local v409 = 0;
    local v410 = {};

    for _, v in ipairs({ "Players", "Enemies", "Allies" }) do
        local v411 = workspace:FindFirstChild(v);

        for _, v2 in ipairs(v411 and v411:GetChildren() or {}) do
            local HumanoidRootPart = v2:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                v408 = v408 + HumanoidRootPart.Position;
                v409 = v409 + 1;
                table.insert(v410, HumanoidRootPart.Position);
            end;
        end;
    end;

    if v409 == 0 then
        return nil;
    end;

    local v412 = v408 / v409;
    local v413 = 8;

    for _, v in ipairs(v410) do
        v413 = math.max(v413, ((v - v412) * Vector3.new(1, 0, 1)).Magnitude + 6);
    end;

    return v412, v413;
end;

local function spiritTemplates() -- Line: 1191
    -- upvalues: FX (copy)
    local Spirits = FX.Soul:FindFirstChild("Spirits");

    return Spirits and Spirits:GetChildren() or {};
end;

local function startScape() -- Line: 1196
    -- upvalues: u407 (copy), u1 (copy), arena (copy), groundBelow (copy), ignoreList (copy), FX (copy), TweenService (copy), part (copy), Color3_fromRGB_ret (copy), emitter (copy), mistSettings (copy), moteSettings (copy), Lighting (copy), setVisibility (copy), buildWisp (copy), GameSpeed (copy), RunService (copy)
    if u407.Active then
        return;
    end;

    if u1.LichScapeCheck and u1.LichScapeCheck() then
        return u1.LichScapeStart();
    end;

    local v414, v415 = arena();

    if not v414 then
        return;
    end;

    local u416 = groundBelow(v414, (ignoreList()));
    local u417 = {
        Parts = {},
        Emitters = {},
        Spirits = {},
        Wisps = {},
        Connections = {}
    };
    u407.Active = u417;
    local SoulwardenScapeLoop = FX.Sounds:FindFirstChild("SoulwardenScapeLoop");

    if SoulwardenScapeLoop then
        local v418 = SoulwardenScapeLoop:Clone();
        local Volume = v418.Volume;
        v418.Looped = true;
        v418.Volume = 0;
        v418.Parent = game:GetService("SoundService");
        v418:Play();
        TweenService:Create(v418, TweenInfo.new(1.5), {
            Volume = Volume
        }):Play();
        u417.Loop = v418;
    end;

    local v419 = part(Enum.PartType.Block, Vector3.new(v415 * 2.4, 1.2, v415 * 2.4), Color3_fromRGB_ret, 1);
    v419.CFrame = CFrame.new(u416 + Vector3.new(0, 0.6, 0));
    table.insert(u417.Parts, v419);
    local v420 = emitter(v419, (mistSettings(0, 9, 7)));
    v420.Shape = Enum.ParticleEmitterShape.Box;
    v420.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    v420.Speed = NumberRange.new(0.2, 0.6);
    v420.SpreadAngle = Vector2.new(180, 10);
    v420.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.3, 0.66),
        NumberSequenceKeypoint.new(0.7, 0.72),
        NumberSequenceKeypoint.new(1, 1)
    });
    v420.Acceleration = Vector3.new(0, 0.05, 0);
    table.insert(u417.Emitters, { v420, 40 });
    local v421 = part(Enum.PartType.Block, Vector3.new(v415 * 2.2, 9, v415 * 2.2), Color3_fromRGB_ret, 1);
    v421.CFrame = CFrame.new(u416 + Vector3.new(0, 5, 0));
    table.insert(u417.Parts, v421);
    local v422 = emitter(v421, (moteSettings(0, 0.16)));
    v422.Shape = Enum.ParticleEmitterShape.Box;
    v422.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    v422.Lifetime = NumberRange.new(3, 5);
    v422.Speed = NumberRange.new(0.1, 0.4);
    v422.Acceleration = Vector3.new(0, 0.25, 0);
    v422.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.2),
        NumberSequenceKeypoint.new(0.8, 0.35),
        NumberSequenceKeypoint.new(1, 1)
    });
    table.insert(u417.Emitters, { v422, 30 });
    local v423 = part(Enum.PartType.Block, Vector3.new(v415 * 2.6, 6, v415 * 2.6), Color3_fromRGB_ret, 1);
    v423.CFrame = CFrame.new(u416 + Vector3.new(0, 3.5, 0));
    table.insert(u417.Parts, v423);
    local v424 = emitter(v423, (mistSettings(0, 14, 9)));
    v424.Shape = Enum.ParticleEmitterShape.Box;
    v424.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    v424.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 0.9), NumberSequenceKeypoint.new(1, 1) });
    table.insert(u417.Emitters, { v424, 6 });
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "SoulscapeTint";
    ColorCorrectionEffect.Parent = Lighting;
    u417.Tint = ColorCorrectionEffect;
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(1.6), {
        Saturation = -0.18,
        Contrast = 0.04,
        Brightness = -0.03,
        TintColor = Color3.fromRGB(214, 232, 255)
    }):Play();
    local Spirits = FX.Soul:FindFirstChild("Spirits");
    local v425 = Spirits and Spirits:GetChildren() or {};
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v426 = workspace_CurrentCamera and ((v414 - workspace_CurrentCamera.CFrame.Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, -1)) or Vector3.new(0, 0, -1);
    local v427 = v426.Magnitude > 0.1 and v426.Unit or Vector3.new(0, 0, -1);
    local Vector3_new_ret = Vector3.new(-v427.Z, 0, v427.X);

    if #v425 > 0 then
        for i = 1, 9 do
            local v428 = v425[(i - 1) % #v425 + 1]:Clone();
            v428.Archivable = false;
            local v429 = (i - 1) * 20 + -80 + (math.random() - 0.5) * 14;
            local math_rad_ret = math.rad(v429);
            local v430 = v415 + 8 + math.random() * 22;
            local v431 = groundBelow(u416 + (v427 * math.cos(math_rad_ret) + Vector3_new_ret * math.sin(math_rad_ret)) * v430 + Vector3.new(0, 6, 0), (ignoreList()));
            local v432 = (v414 - v431) * Vector3.new(1, 0, 1);
            local _ = i;
            local v433 = {};

            for _, descendant in ipairs(v428:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;
                    descendant.CastShadow = false;

                    if descendant.Transparency < 1 then
                        descendant:SetAttribute("BaseTransparency", (math.max(descendant.Transparency, 0.62)));
                        table.insert(v433, descendant);
                    end;
                end;
            end;

            setVisibility(v433, 0);
            local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

            if not SoulWardenFX then
                SoulWardenFX = Instance.new("Folder");
                SoulWardenFX.Name = "SoulWardenFX";
                SoulWardenFX.Archivable = false;
                SoulWardenFX.Parent = workspace;
            end;

            v428.Parent = SoulWardenFX;
            local v434 = 0.85 + math.random() * 0.6;
            v428:ScaleTo(v434);
            local v435 = 3.4 * v434 + math.random() * 1.5;
            local v436 = v431 + Vector3.new(0, v435, 0);
            local CFrame_lookAt_ret = CFrame.lookAt(v436, v436 + (v432.Magnitude > 0.1 and v432.Unit or -v427));
            v428:PivotTo(CFrame_lookAt_ret);
            local Spirits2 = u417.Spirits;
            local v437 = {
                Model = v428,
                Parts = v433,
                Home = CFrame_lookAt_ret,
                Phase = math.random() * 3.141592653589793 * 2,
                Drift = (math.random() - 0.5) * 0.6,
                Cycle = 7 + math.random() * 5,
                Offset = math.random() * 6
            };
            table.insert(Spirits2, v437);
        end;
    end;

    for i = 1, 10 do
        local v438 = buildWisp(0.75);
        v438.Shell:SetAttribute("Base", v438.Shell.Size.X);
        v438.Light.Brightness = 0.8;
        local Wisps = u417.Wisps;
        local v439 = {
            Wisp = v438,
            Phase = math.random() * 3.141592653589793 * 2,
            Speed = 0.25 + math.random() * 0.3,
            Radius = v415 * (0.35 + math.random() * 0.75),
            Height = 2.5 + math.random() * 6,
            Bob = 0.5 + math.random()
        };
        table.insert(Wisps, v439);
        local _ = i;
    end;

    local u440 = GameSpeed.Clock();
    table.insert(u417.Connections, RunService.Heartbeat:Connect(function() -- Line: 1304
        -- upvalues: GameSpeed (ref), u440 (copy), u417 (copy), setVisibility (ref), u416 (copy)
        local v441 = GameSpeed.Clock() - u440;
        local math_clamp_ret = math.clamp(v441 / 1.6, 0, 1);
        local v442 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (u417.FadeOut or 1);

        for _, v in ipairs(u417.Emitters) do
            v[1].Rate = v[2] * v442;
        end;

        for _, v in ipairs(u417.Spirits) do
            if v.Model.Parent then
                local v443 = (v441 + v.Offset) % v.Cycle / v.Cycle;
                local v444 = math.sin(v443 * 3.141592653589793) ^ 0.6;
                setVisibility(v.Parts, v444 * v442);
                local v445 = math.sin(v441 * 0.9 + v.Phase) * 0.35;
                local v446 = v.Drift * math.sin(v441 * 0.25 + v.Phase) * 2;
                v.Model:PivotTo(v.Home * CFrame.new(v446, v445 + v443 * 0.8, 0));
            end;
        end;

        for _, v in ipairs(u417.Wisps) do
            local v447 = v.Phase + v441 * v.Speed;
            local v448 = math.cos(v447) * v.Radius;
            local v449 = v.Height + math.sin(v441 * v.Bob + v.Phase) * 0.8;
            local v450 = math.sin(v447 * 1.3) * v.Radius * 0.8;
            local v451 = u416 + Vector3.new(v448, v449, v450);
            local Wisp = v.Wisp;
            Wisp.Head.Position = v451;
            Wisp.Shell.Position = v451;
            Wisp.Shell.Size = Vector3.new(1, 1, 1) * (Wisp.Shell:GetAttribute("Base") or Wisp.Shell.Size.X) * (math.sin(v441 * 14) * 0.12 + 1);
            v.Wisp.Head.Transparency = 1 - 0.95 * v442;
            v.Wisp.Motes.Rate = 14 * v442;

            for _, v2 in ipairs(v.Wisp.Tails) do
                v2.Enabled = v442 > 0.05;
            end;
        end;
    end));
end;

local function stopScape() -- Line: 1333
    -- upvalues: u1 (copy), u407 (copy), TweenService (copy), Debris (copy), GameSpeed (copy), RunService (copy), endWisp (copy)
    if u1.LichScapeStop then
        u1.LichScapeStop();
    end;

    local Active = u407.Active;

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

    local u452 = GameSpeed.Clock();
    local u453 = nil;
    u453 = RunService.Heartbeat:Connect(function() -- Line: 1348
        -- upvalues: GameSpeed (ref), u452 (copy), Active (copy), u453 (ref), endWisp (ref), TweenService (ref), u407 (ref)
        local v454 = (GameSpeed.Clock() - u452) / 1.4;
        Active.FadeOut = 1 - math.clamp(v454, 0, 1);

        if v454 >= 1.6 then
            u453:Disconnect();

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
                local v455 = TweenService:Create(Tint, TweenInfo.new(1), {
                    Saturation = 0,
                    Contrast = 0,
                    Brightness = 0,
                    TintColor = Color3.new(1, 1, 1)
                });
                v455.Completed:Connect(function() -- Line: 1368
                    -- upvalues: Tint (copy)
                    Tint:Destroy();
                end);
                v455:Play();
            end;

            if u407.Active == Active then
                u407.Active = nil;
            end;
        end;
    end);
end;

local Color3_fromRGB_ret6 = Color3.fromRGB(70, 205, 225);
local Color3_fromRGB_ret7 = Color3.fromRGB(160, 242, 250);
local u456 = setmetatable({}, {
    __mode = "k"
});
local u457 = {
    [Enum.AnimationPriority.Core] = true,
    [Enum.AnimationPriority.Idle] = true,
    [Enum.AnimationPriority.Movement] = true
};

local function echoRecord(u458) -- Line: 1390
    -- upvalues: u456 (copy), u457 (copy), RunService (copy)
    if u456[u458] then
        return;
    end;

    local HumanoidRootPart = u458:WaitForChild("HumanoidRootPart", 10);
    local Humanoid = u458:WaitForChild("Humanoid", 10);

    if Humanoid then
        Humanoid = Humanoid:WaitForChild("Animator", 10);
    end;

    if not (HumanoidRootPart and (Humanoid and not u456[u458])) then
        return;
    end;

    local u459 = {
        Path = {},
        Tracks = {}
    };
    u456[u458] = u459;
    local u460 = {};
    table.insert(u460, Humanoid.AnimationPlayed:Connect(function(p461) -- Line: 1403
        -- upvalues: u457 (ref), u459 (copy)
        if u457[p461.Priority] or not p461.Animation then
            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        table.insert(u459.Tracks, {
            Track = p461,
            Id = p461.Animation.AnimationId,
            At = ServerTimeNow,
            Priority = p461.Priority,
            Looped = p461.Looped,
            Weight = p461.WeightTarget,
            Speeds = {
                { ServerTimeNow, p461.Speed }
            }
        });
    end));
    table.insert(u460, RunService.Heartbeat:Connect(function() -- Line: 1410
        -- upvalues: u458 (copy), HumanoidRootPart (copy), u460 (copy), u456 (ref), u459 (copy)
        if not (u458.Parent and HumanoidRootPart.Parent) then
            for _, v in ipairs(u460) do
                v:Disconnect();
            end;

            u456[u458] = nil;

            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        local Path = u459.Path;
        Path[#Path + 1] = { ServerTimeNow, HumanoidRootPart.CFrame };

        if #Path > 900 then
            table.move(Path, 201, #Path, 1);

            for i = #Path, #Path - 199, -1 do
                Path[i] = nil;
                local _ = i;
            end;
        end;

        for i = #u459.Tracks, 1, -1 do
            local v462 = u459.Tracks[i];

            if v462.Track.IsPlaying then
                if math.abs(v462.Speeds[#v462.Speeds][2] - v462.Track.Speed) > 0.001 then
                    table.insert(v462.Speeds, { ServerTimeNow, v462.Track.Speed });
                end;
            elseif not v462.Ended then
                v462.Ended = ServerTimeNow;
            end;

            local v463;

            if v462.Ended and ServerTimeNow - v462.Ended > 12 then
                table.remove(u459.Tracks, i);
                v463 = i;
            else
                v463 = i;
            end;
        end;
    end));
end;

local function echoSpeed(p464, p465) -- Line: 1444
    local v466 = 1;

    for _, v in ipairs(p464.Speeds) do
        if v[1] <= p465 then
            v466 = v[2];
        end;
    end;

    return v466;
end;

local u467 = { "LuaSourceContainer", "Sound", "ParticleEmitter", "Beam", "Trail", "Light", "BillboardGui", "SurfaceGui", "Highlight", "Decal", "SurfaceAppearance", "Clothing", "ShirtGraphic", "BodyColors", "ForceField", "ProximityPrompt", "Fire", "Smoke", "Sparkles" };

local function echoGhost(p468) -- Line: 1456
    -- upvalues: u467 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy)
    local Archivable = p468.Archivable;
    p468.Archivable = true;
    local success, result = pcall(p468.Clone, p468);
    p468.Archivable = Archivable;

    if not (success and result) then
        return nil;
    end;

    for _, descendant in ipairs(result:GetDescendants()) do
        local v469 = descendant;

        for _, v in ipairs(u467) do
            if v469:IsA(v) then
                v469:Destroy();
                break;
            end;
        end;
    end;

    local v470 = {};

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v471;

            if descendant.Transparency < 0.95 then
                v471 = descendant.Name ~= "HumanoidRootPart";
            else
                v471 = false;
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

            if v471 then
                descendant.Material = Enum.Material.Neon;
                descendant.Color = Color3_fromRGB_ret6;
                descendant:SetAttribute("BaseTransparency", 0.6);
                table.insert(v470, descendant);
            end;
        elseif descendant:IsA("SpecialMesh") then
            descendant.TextureId = "";
            descendant.VertexColor = Vector3.new(1, 1, 1);
        elseif descendant.Name == "GWHairSurface" then
            descendant:Destroy();
        end;
    end;

    local v472 = result:FindFirstChildOfClass("Humanoid");

    if v472 then
        v472.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v472.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
        v472.BreakJointsOnDeath = false;
        v472.RequiresNeck = false;

        for _, v in ipairs(v472:GetPlayingAnimationTracks()) do
            v:Stop(0);
        end;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3_fromRGB_ret6;
    Highlight.FillTransparency = 1;
    Highlight.OutlineColor = Color3_fromRGB_ret7;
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

    return result, v470, v472, Highlight;
end;

function u1.SoulEcho(u473, p474, p475, p476, p477, p478, u479, p480) -- Line: 1523
    -- upvalues: u456 (copy), Color3_fromRGB_ret6 (copy), echoGhost (copy), emitter (copy), moteSettings (copy), mistSettings (copy), RunService (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy), flash (copy), Color3_fromRGB_ret7 (copy), part (copy), FX (copy), TweenService (copy), setVisibility (copy)
    if not p480 then
        if p474 then
            p480 = u456[p474];
        else
            p480 = p474;
        end;
    end;

    if not (p480 and (p474 and p474:FindFirstChild("HumanoidRootPart"))) then
        if u479 or p474 then
            u473:Afterimage(u479 or p474, Color3_fromRGB_ret6);
        end;

        return;
    end;

    local v481 = p477 or workspace:GetServerTimeNow();
    local u482 = p476 or v481 - 1.5;
    local u483 = {};

    for _, v in ipairs(p480.Path) do
        if v[1] >= u482 - 0.05 and v[1] <= v481 then
            table.insert(u483, v);
        end;
    end;

    local u484 = {};

    for _, v in ipairs(p480.Tracks) do
        if v.At >= u482 - 0.15 and v.At <= v481 then
            table.insert(u484, v);
        end;
    end;

    if #u483 < 2 then
        u473:Afterimage(u479 or p474, Color3_fromRGB_ret6);

        return;
    end;

    local u485, u486, v487, u488 = echoGhost(p474);

    if not u485 then
        return;
    end;

    local HumanoidRootPart = u485:FindFirstChild("HumanoidRootPart");

    if v487 then
        v487 = v487:FindFirstChildOfClass("Animator");
    end;

    local u489 = {};

    for i, v in ipairs(u484) do
        if v487 then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = v.Id;
            local success, result = pcall(v487.LoadAnimation, v487, Animation);

            if success and result then
                result.Priority = v.Priority;
                result.Looped = v.Looped;
                u489[i] = result;
            end;
        end;
    end;

    local u490;

    if HumanoidRootPart then
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new(0, 0, 0);
        Attachment.Parent = HumanoidRootPart;
        u490 = emitter(Attachment, (moteSettings(14, 0.16)));
    else
        u490 = HumanoidRootPart;
    end;

    local u491;

    if HumanoidRootPart then
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new(0, 0, 0);
        Attachment.Parent = HumanoidRootPart;
        u491 = emitter(Attachment, (mistSettings(6, 2.2, 0.8)));
    else
        u491 = HumanoidRootPart;
    end;

    local math_max_ret = math.max(0.3, v481 - u482);

    if p478 then
        math_max_ret = math.clamp(p478 + 0.3, 0.3, math_max_ret);
    end;

    local u492 = false;
    local v493 = u483[1][2];
    local u494 = v493.RightVector * 1.8 - v493.LookVector * 0.6;

    if u479 then
        u479 = u479:FindFirstChild("HumanoidRootPart");
    end;

    if u479 then
        u479 = u479.CFrame * v493:Inverse();
    end;

    local function placed(p495) -- Line: 1580
        -- upvalues: u479 (copy), u494 (copy)
        if u479 then
            return u479 * p495;
        end;

        return p495 + u494;
    end;

    local u496 = {};
    local u497 = 1;
    local os_clock_ret = os.clock();

    if HumanoidRootPart then
        local v498 = u483[1][2];
        local v499;

        if u479 then
            v499 = u479 * v498;
        else
            v499 = v498 + u494;
        end;

        HumanoidRootPart.CFrame = v499;
    end;

    local u500 = nil;
    u500 = RunService.Heartbeat:Connect(function() -- Line: 1593
        -- upvalues: os_clock_ret (copy), u482 (ref), math_max_ret (ref), u497 (ref), u483 (copy), HumanoidRootPart (copy), u479 (copy), u494 (copy), u484 (copy), u489 (copy), u496 (copy), u492 (ref), u485 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), flash (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref), part (ref), emitter (ref), moteSettings (ref), mistSettings (ref), u473 (copy), FX (ref), u486 (copy), TweenService (ref), u500 (ref), u490 (copy), u491 (copy), setVisibility (ref), u488 (copy)
        local v501 = os.clock() - os_clock_ret;
        local v502 = u482 + math.min(v501, math_max_ret);

        while u497 < #u483 - 1 and u483[u497 + 1][1] < v502 do
            u497 = u497 + 1;
        end;

        local v503 = u483[u497];
        local v504 = u483[math.min(u497 + 1, #u483)];
        local v505 = v504[1] - v503[1];

        if HumanoidRootPart then
            local math_clamp_ret = math.clamp((v501 - math_max_ret) / 0.35, 0, 1);
            local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
            local Vector3_new_ret = Vector3.new(0, 1.1 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)), 0);
            local v506 = v505 > 0 and v503[2]:Lerp(v504[2], (math.clamp((v502 - v503[1]) / v505, 0, 1))) or v503[2];
            local v507;

            if u479 then
                v507 = u479 * v506;
            else
                v507 = v506 + u494;
            end;

            HumanoidRootPart.CFrame = v507 + Vector3_new_ret;
        end;

        for i, v in ipairs(u484) do
            local v508 = u489[i];

            if v508 then
                if u496[i] or v.At > v502 then
                    if u496[i] and v508.IsPlaying then
                        local v509 = v;
                        local v510 = 1;

                        for _, v2 in ipairs(v.Speeds) do
                            if v2[1] <= v502 then
                                v510 = v2[2];
                            end;
                        end;

                        if math.abs(v508.Speed - v510) > 0.001 then
                            v508:AdjustSpeed(v510);
                        end;

                        if v509.Ended and v509.Ended <= v502 then
                            v508:Stop(0.1);
                        end;
                    end;
                else
                    u496[i] = true;
                    local v511 = v.Weight or 1;
                    local v512 = 1;

                    for _, v2 in ipairs(v.Speeds) do
                        if v2[1] <= v502 then
                            v512 = v2[2];
                        end;
                    end;

                    v508:Play(0.05, v511, v512);
                end;
            end;
        end;

        if u492 or math_max_ret > v501 then
            local v513 = math.min(1, v501 / 0.15) * (1 - math.clamp((v501 - math_max_ret) / 0.35, 0, 1));
            setVisibility(u486, v513);
            u488.OutlineTransparency = 1 - v513 * 0.65;

            if u490 then
                u490.Rate = v513 * 14;
                u491.Rate = v513 * 6;
            end;

            if math_max_ret + 0.35 < v501 then
                u500:Disconnect();
                u485:Destroy();
            end;

            return;
        end;

        u492 = true;
        local v514 = u485:FindFirstChild("Torso") or (u485:FindFirstChild("UpperTorso") or HumanoidRootPart);

        if v514 then
            v514 = v514.Position;
        end;

        if v514 then
            local v515 = holder("Body", v514);

            if v515 then
                burst(v515, {
                    Unravel = 28,
                    Sparks = 22,
                    Flare = 1,
                    FireCore = 6
                });
                Debris:AddItem(v515, GameSpeed.Time(2));
            end;

            flash(v514, 3.6, Color3_fromRGB_ret7, 0.3, 0.3);
            flash(v514, 6, Color3_fromRGB_ret6, 0.45, 0.7);
            local v516 = part(Enum.PartType.Block, Vector3.new(0.2, 0.2, 0.2), Color3_fromRGB_ret6, 1);
            v516.Position = v514;
            Debris:AddItem(v516, 3);
            local Attachment = Instance.new("Attachment");
            Attachment.Position = Vector3.new(0, 0, 0);
            Attachment.Parent = v516;
            emitter(Attachment, (moteSettings(0, 0.18))):Emit(26);
            emitter(Attachment, (mistSettings(0, 2.4, 0.9))):Emit(5);
            u473:PlaySkillSound(FX.Sounds:FindFirstChild("SoulwardenEchoFade"), v516);

            for _, v in ipairs(u486) do
                if v.Parent and v.Transparency < 1 then
                    local v517 = v:Clone();
                    local v518 = v;

                    for _, child in ipairs(v517:GetChildren()) do
                        if not child:IsA("DataModelMesh") then
                            child:Destroy();
                        end;
                    end;

                    v517.Anchored = true;
                    v517.CFrame = v518.CFrame;
                    local SoulWardenFX = workspace:FindFirstChild("SoulWardenFX");

                    if not SoulWardenFX then
                        SoulWardenFX = Instance.new("Folder");
                        SoulWardenFX.Name = "SoulWardenFX";
                        SoulWardenFX.Archivable = false;
                        SoulWardenFX.Parent = workspace;
                    end;

                    v517.Parent = SoulWardenFX;
                    local v519 = v518.Position - v514;
                    local v520 = v519.Magnitude > 0.05 and v519.Unit or Vector3.new(0, 1, 0);
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(-40, 40);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(-60, 60);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(-40, 40);
                    local v521 = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                    local v522 = v518.CFrame + v520 * (0.6 + math.random() * 0.6);
                    local v523 = 1.1 + math.random() * 0.9;
                    local v524 = (v522 + Vector3.new(0, v523, 0)) * v521;
                    local v525 = 0.45 + math.random() * 0.25;
                    TweenService:Create(v517, TweenInfo.new(GameSpeed.Time(v525), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1,
                        CFrame = v524,
                        Size = v517.Size * 0.3
                    }):Play();
                    Debris:AddItem(v517, GameSpeed.Time(v525 + 0.1));
                end;
            end;
        end;

        u500:Disconnect();

        if u490 then
            u490.Rate = 0;
            u491.Rate = 0;
        end;

        u485:Destroy();
    end);
end;

local u526 = setmetatable({}, {
    __mode = "k"
});

function u1.SoulEchoKeep(p527, p528, p529, p530) -- Line: 1687
    -- upvalues: u456 (copy), u526 (copy)
    local v531;

    if p528 then
        v531 = u456[p528];
    else
        v531 = p528;
    end;

    if not v531 then
        return;
    end;

    local v532 = {};
    local v533 = {};

    for _, v in ipairs(v531.Path) do
        if v[1] >= p529 - 0.05 and v[1] <= p530 then
            table.insert(v532, v);
        end;
    end;

    for _, v in ipairs(v531.Tracks) do
        if v.At >= p529 - 0.15 and v.At <= p530 then
            local v534 = {
                Id = v.Id,
                At = v.At,
                Priority = v.Priority,
                Looped = v.Looped,
                Weight = v.Weight,
                Speeds = table.clone(v.Speeds),
                Ended = v.Ended or p530
            };
            table.insert(v533, v534);
        end;
    end;

    if #v532 >= 2 then
        u526[p528] = {
            Path = v532,
            Tracks = v533,
            Start = p529,
            End = p530
        };
    end;
end;

function u1.StolenSoulEcho(p535, p536, p537, p538, p539) -- Line: 1708
    -- upvalues: u526 (copy), Color3_fromRGB_ret6 (copy), GameSpeed (copy)
    local v540;

    if p537 then
        v540 = u526[p537];
    else
        v540 = p537;
    end;

    if not (v540 and (p536 and p536:FindFirstChild("HumanoidRootPart"))) then
        if p536 then
            p535:Afterimage(p536, Color3_fromRGB_ret6);
        end;

        return;
    end;

    local u541 = {};

    for _, descendant in ipairs(p536:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            u541[descendant] = descendant.LocalTransparencyModifier;
            descendant.LocalTransparencyModifier = 1;
        end;
    end;

    local SoulGlow = p536:FindFirstChild("SoulGlow");

    if SoulGlow then
        SoulGlow.Enabled = false;
    end;

    task.delay(GameSpeed.Time((p539 or 0.5) + 0.3 + 0.3), function() -- Line: 1727
        -- upvalues: u541 (copy), SoulGlow (copy)
        for i in pairs(u541) do
            if i.Parent then
                i.LocalTransparencyModifier = 0;
            end;
        end;

        if SoulGlow and SoulGlow.Parent then
            SoulGlow.Enabled = true;
        end;
    end);
    p535:SoulEcho(p537, p538, v540.Start, v540.End, p539, p536, v540);
end;

function u1.SoulEchoHit(p542, p543) -- Line: 1740
    -- upvalues: hitBurst (copy), FX (copy)
    if p543 then
        p543 = p543:FindFirstChild("Torso") or p543:FindFirstChild("UpperTorso") or (p543:FindFirstChild("HumanoidRootPart") or p543.PrimaryPart);
    end;

    if not p543 then
        return;
    end;

    hitBurst(p543.Position, 0.75);
    p542:PlaySkillSound(FX.Sounds:FindFirstChild("SoulwardenOrbImpact"), p543);
end;

local u544 = setmetatable({}, {
    __mode = "k"
});

local function hangLanterns(p545) -- Line: 1753
    -- upvalues: u544 (copy), GameSpeed (copy)
    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return;
    end;

    for _, child in ipairs(Enemies:GetChildren()) do
        if child:GetAttribute("HangingLantern") then
            local BarrowHang = child:FindFirstChild("BarrowHang", true);

            if BarrowHang and BarrowHang.Part0 then
                local v546 = BarrowHang.Part0.CFrame * BarrowHang.C0;
                local v547 = v546.RightVector * Vector3.new(1, 0, 1);

                if v547.Magnitude < 0.05 then
                    v547 = v546.LookVector * Vector3.new(1, 0, 1);
                end;

                local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), v547.Unit, Vector3.new(0, -1, 0));
                local v548 = u544[BarrowHang] or CFrame_fromMatrix_ret;
                local v549 = -p545 * GameSpeed.Get() * 12;
                local v550 = v548:Lerp(CFrame_fromMatrix_ret, 1 - math.exp(v549));
                u544[BarrowHang] = v550;
                BarrowHang.Transform = v546.Rotation:Inverse() * v550;
            end;
        end;
    end;
end;

function u1.SoulWardenWatch(p551) -- Line: 1777
    -- upvalues: RunService (copy), hangLanterns (copy), echoRecord (copy), ReplicatedStorage (copy), GameSpeed (copy), startScape (copy), stopScape (copy)
    RunService.PreSimulation:Connect(hangLanterns);
    local Players = game:GetService("Players");

    local function follow(p552) -- Line: 1780
        -- upvalues: echoRecord (ref)
        p552.CharacterAdded:Connect(function(p553) -- Line: 1781
            -- upvalues: echoRecord (ref)
            task.spawn(echoRecord, p553);
        end);

        if p552.Character then
            task.spawn(echoRecord, p552.Character);
        end;
    end;

    for _, v in ipairs(Players:GetPlayers()) do
        v.CharacterAdded:Connect(function(p554) -- Line: 1781
            -- upvalues: echoRecord (ref)
            task.spawn(echoRecord, p554);
        end);

        if v.Character then
            task.spawn(echoRecord, v.Character);
        end;
    end;

    Players.PlayerAdded:Connect(follow);

    local function refresh() -- Line: 1792
        -- upvalues: ReplicatedStorage (ref), GameSpeed (ref), startScape (ref), stopScape (ref)
        local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

        if GameFolder and GameFolder:GetAttribute("Soulscape") then
            GameSpeed.Delay(0.1, startScape);

            return;
        end;

        stopScape();
    end;

    local u555 = setmetatable({}, {
        __mode = "k"
    });

    local function watch(u556) -- Line: 1801
        -- upvalues: u555 (copy), refresh (copy), stopScape (ref), ReplicatedStorage (ref), GameSpeed (ref), startScape (ref)
        if u555[u556] then
            return;
        end;

        u555[u556] = true;
        u556:GetAttributeChangedSignal("Soulscape"):Connect(refresh);
        u556.AncestryChanged:Connect(function() -- Line: 1807
            -- upvalues: u556 (copy), stopScape (ref)
            if not u556.Parent then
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

    ReplicatedStorage.ChildAdded:Connect(function(p557) -- Line: 1818
        -- upvalues: watch (copy)
        if p557.Name == "GameFolder" then
            watch(p557);
        end;
    end);
end;

u1.EchoBuffer = u456;

return u1;
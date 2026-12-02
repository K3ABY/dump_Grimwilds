-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(90, 255, 150);
local u1 = CFrame.new(0, 0.9, 0.08) * CFrame.Angles(-0.20943951023931956, 0, 0);
local v2 = {};

local function template(p3) -- Line: 27
    -- upvalues: FX (copy)
    local Lichborn = FX.Skills:FindFirstChild("Lichborn");

    if Lichborn then
        Lichborn = Lichborn:FindFirstChild(p3);
    end;

    return Lichborn;
end;

local function speedUp(p4) -- Line: 32
    -- upvalues: GameSpeed (copy)
    local v5 = GameSpeed.Get();

    for _, descendant in p4:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.TimeScale = v5;
        end;
    end;

    if p4:IsA("ParticleEmitter") then
        p4.TimeScale = v5;
    end;
end;

local function stopAll(p6, p7) -- Line: 44
    -- upvalues: TweenService (copy), GameSpeed (copy)
    for _, v in p6 do
        local v8 = v;

        for _, descendant in v:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            elseif descendant:IsA("PointLight") then
                TweenService:Create(descendant, GameSpeed.TweenInfo(0.4), {
                    Brightness = 0
                }):Play();
            end;
        end;

        if v8:IsA("ParticleEmitter") then
            v8.Enabled = false;
        end;

        game.Debris:AddItem(v8, p7);
    end;
end;

local function skullOf(p9) -- Line: 60
    local v10;

    if p9 then
        v10 = p9:FindFirstChild("LichSkull");
    else
        v10 = p9;
    end;

    local v11 = v10 and (v10:FindFirstChild("Skull") or v10:FindFirstChild("Handle"));

    if v11 then
        p9 = v11;
    elseif p9 then
        p9 = p9:FindFirstChild("Head");
    end;

    return p9;
end;

local function tipAttachment(p12) -- Line: 65
    if p12 then
        p12 = p12:FindFirstChild("LichTail");
    end;

    if p12 then
        p12 = p12:FindFirstChild("TailTip");
    end;

    if p12 then
        p12 = p12:FindFirstChild("GhostFire");
    end;

    return p12;
end;

local function torsoOf(p13) -- Line: 71
    if p13 then
        p13 = p13:FindFirstChild("Torso") or p13:FindFirstChild("UpperTorso");
    end;

    return p13;
end;

function v2.LichbornFlash(p14, p15, p16, p17, p18, p19) -- Line: 75
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p15;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p19 or Color3_fromRGB_ret;
    PointLight.Range = p16;
    PointLight.Brightness = p17;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, GameSpeed.Time(p18) + 0.1);
end;

function v2.LichbornBurst(p20, p21, p22) -- Line: 89
    -- upvalues: FX (copy), speedUp (copy)
    local Lichborn = FX.Skills:FindFirstChild("Lichborn");

    if Lichborn then
        Lichborn = Lichborn:FindFirstChild(p21);
    end;

    if not (Lichborn and p22) then
        return nil;
    end;

    local v23 = p20:PlaceEffect(Lichborn, workspace.Terrain, p22 * Lichborn.CFrame);
    speedUp(v23);
    p20:TriggerEmitters(v23);

    return v23;
end;

local u24 = nil;

local function runCrowns(u25) -- Line: 102
    -- upvalues: u24 (ref), RunService (copy), GameSpeed (copy)
    if u24 then
        return;
    end;

    local u26 = 0;
    u24 = RunService.RenderStepped:Connect(function(p27) -- Line: 107
        -- upvalues: u25 (copy), u24 (ref), u26 (ref), GameSpeed (ref)
        local LichbornCrowns = u25.LichbornCrowns;

        if LichbornCrowns and next(LichbornCrowns) ~= nil then
            u26 = u26 + p27 * GameSpeed.Get();

            for i, v in LichbornCrowns do
                if v.Part.Parent then
                    local v28 = u26 + v.Seed;
                    v.Weld.C0 = v.Offset * CFrame.new(0, math.sin(v28 * 1.4) * 0.06, 0) * CFrame.Angles(math.sin(v28 * 0.9) * 0.035, math.sin(v28 * 0.55) * 0.1, math.cos(v28 * 1.1) * 0.035);
                else
                    LichbornCrowns[i] = nil;
                end;
            end;

            return;
        end;

        u24:Disconnect();
        u24 = nil;
    end);
end;

function v2.LichbornCrownOn(u29, p30) -- Line: 126
    -- upvalues: FX (copy), u1 (copy), TweenService (copy), GameSpeed (copy), speedUp (copy), u24 (ref), RunService (copy)
    u29:LichbornCrownOff(p30, 0);
    local v31;

    if p30 then
        v31 = p30:FindFirstChild("LichSkull");
    else
        v31 = p30;
    end;

    local v32 = v31 and (v31:FindFirstChild("Skull") or v31:FindFirstChild("Handle"));

    if not v32 then
        if p30 then
            v32 = p30:FindFirstChild("Head");
        else
            v32 = p30;
        end;
    end;

    local Lichborn = FX.Skills:FindFirstChild("Lichborn");

    if Lichborn then
        Lichborn = Lichborn:FindFirstChild("Crown");
    end;

    if not (v32 and (Lichborn and Lichborn:IsA("BasePart"))) then
        return;
    end;

    local Scale = p30:GetScale();
    local v33 = u1.Rotation + u1.Position * Scale;
    local v34 = Lichborn:Clone();
    v34.Name = "LichCrown";

    if math.abs(Scale - 1) > 0.001 then
        local Model = Instance.new("Model");
        v34.Parent = Model;
        Model.PrimaryPart = v34;
        Model:ScaleTo(Scale);
        v34.Parent = nil;
        Model:Destroy();
    end;

    v34.CFrame = v32.CFrame * v33;
    local Weld = Instance.new("Weld");
    Weld.Part0 = v32;
    Weld.Part1 = v34;
    Weld.C0 = v33;
    Weld.Parent = v34;

    for _, child in v34:GetChildren() do
        if child:IsA("BasePart") then
            local Transparency = child.Transparency;
            child.Transparency = 1;
            TweenService:Create(child, GameSpeed.TweenInfo(0.25), {
                Transparency = Transparency
            }):Play();
        end;
    end;

    v34.Parent = p30;
    speedUp(v34);
    u29.LichbornCrowns = u29.LichbornCrowns or {};
    u29.LichbornCrowns[p30] = {
        Part = v34,
        Weld = Weld,
        Offset = v33,
        Seed = math.random() * 10
    };

    if u24 then
        return;
    end;

    local u35 = 0;
    u24 = RunService.RenderStepped:Connect(function(p36) -- Line: 107
        -- upvalues: u29 (copy), u24 (ref), u35 (ref), GameSpeed (ref)
        local LichbornCrowns = u29.LichbornCrowns;

        if LichbornCrowns and next(LichbornCrowns) ~= nil then
            u35 = u35 + p36 * GameSpeed.Get();

            for i, v in LichbornCrowns do
                if v.Part.Parent then
                    local v37 = u35 + v.Seed;
                    v.Weld.C0 = v.Offset * CFrame.new(0, math.sin(v37 * 1.4) * 0.06, 0) * CFrame.Angles(math.sin(v37 * 0.9) * 0.035, math.sin(v37 * 0.55) * 0.1, math.cos(v37 * 1.1) * 0.035);
                else
                    LichbornCrowns[i] = nil;
                end;
            end;

            return;
        end;

        u24:Disconnect();
        u24 = nil;
    end);
end;

function v2.LichbornCrownOff(p38, p39, p40) -- Line: 165
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local v41 = p38.LichbornCrowns and p38.LichbornCrowns[p39];

    if not v41 then
        return;
    end;

    p38.LichbornCrowns[p39] = nil;
    local Part = v41.Part;

    if (p40 or 2) <= 0 then
        Part:Destroy();

        return;
    end;

    for _, descendant in Part:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
        elseif descendant:IsA("Beam") then
            TweenService:Create(descendant, GameSpeed.TweenInfo(0.3), {
                Width0 = 0,
                Width1 = 0
            }):Play();
        elseif descendant:IsA("PointLight") then
            TweenService:Create(descendant, GameSpeed.TweenInfo(0.4), {
                Brightness = 0
            }):Play();
        elseif descendant:IsA("BasePart") then
            TweenService:Create(descendant, GameSpeed.TweenInfo(0.5), {
                Transparency = 1
            }):Play();
        elseif descendant:IsA("Highlight") then
            TweenService:Create(descendant, GameSpeed.TweenInfo(0.4), {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
        end;
    end;

    game.Debris:AddItem(Part, GameSpeed.Time(p40 or 2));
end;

function v2.LichbornTipOn(p42, p43) -- Line: 193
    -- upvalues: FX (copy), speedUp (copy)
    p42:LichbornTipOff(p43, 0);
    local v44;

    if p43 then
        v44 = p43:FindFirstChild("LichTail");
    else
        v44 = p43;
    end;

    if v44 then
        v44 = v44:FindFirstChild("TailTip");
    end;

    if v44 then
        v44 = v44:FindFirstChild("GhostFire");
    end;

    local Lichborn = FX.Skills:FindFirstChild("Lichborn");

    if Lichborn then
        Lichborn = Lichborn:FindFirstChild("TailEmbers");
    end;

    if not (v44 and Lichborn) then
        return;
    end;

    local Scale = p43:GetScale();
    local v45 = {};

    for _, child in Lichborn:GetChildren() do
        local v46 = child:Clone();

        if v46:IsA("ParticleEmitter") then
            v46.LockedToPart = true;
            local v47 = {};

            for _, v in v46.Size.Keypoints do
                table.insert(v47, NumberSequenceKeypoint.new(v.Time, v.Value * 0.6 * Scale, v.Envelope * 0.6 * Scale));
            end;

            v46.Size = NumberSequence.new(v47);
        end;

        v46.Parent = v44;
        speedUp(v46);
        table.insert(v45, v46);
    end;

    p42.LichbornTips = p42.LichbornTips or {};
    p42.LichbornTips[p43] = v45;
    local Lichborn2 = FX.Skills:FindFirstChild("Lichborn");

    if Lichborn2 then
        Lichborn2 = Lichborn2:FindFirstChild("Ignite");
    end;

    if Lichborn2 then
        local v48 = p42:PlaceEffect(Lichborn2, workspace.Terrain, CFrame.new(v44.WorldPosition));
        speedUp(v48);
        p42:TriggerEmitters(v48);
    end;

    p42:PlaySound("HellswornIgnite", p43:FindFirstChild("HumanoidRootPart"));
end;

function v2.LichbornTipOff(p49, p50, p51) -- Line: 227
    -- upvalues: stopAll (copy)
    local v52 = p49.LichbornTips and p49.LichbornTips[p50];

    if not v52 then
        return;
    end;

    p49.LichbornTips[p50] = nil;
    stopAll(v52, p51 or 1.5);
end;

local function growPart(p53, p54, p55, p56, p57, p58, p59) -- Line: 236
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Part = Instance.new("Part");
    Part.Shape = p53;
    Part.Material = Enum.Material.Neon;
    Part.Color = p54;
    Part.Transparency = p59;
    Part.Size = p56;
    Part.CFrame = p55;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Anchored = true;
    Part.CastShadow = false;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    TweenService:Create(Part, GameSpeed.TweenInfo(p58, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = p57
    }):Play();
    game.Debris:AddItem(Part, GameSpeed.Time(p58) + 0.1);

    return Part;
end;

function v2.LichbornNova(u60, p61, p62) -- Line: 252
    -- upvalues: GameSpeed (copy), growPart (copy), Players (copy), FX (copy), speedUp (copy)
    local u63;

    if p61 then
        u63 = p61:FindFirstChild("Torso") or p61:FindFirstChild("UpperTorso");
    else
        u63 = p61;
    end;

    if not (u63 and u63.Parent) then
        return;
    end;

    local Scale = p61:GetScale();
    local CFrame2 = u63.CFrame;
    u60:PlaySound("HellswornErupt", u63);
    u60:LichbornBurst("Erupt", CFrame2);
    u60:LichbornBurst("BigErupt", CFrame.new(CFrame2.Position));
    GameSpeed.Delay(0.08, function() -- Line: 262
        -- upvalues: u63 (copy), u60 (copy)
        if u63.Parent then
            u60:LichbornBurst("Erupt", u63.CFrame * CFrame.new(0, -1.2, 0));
        end;
    end);
    growPart(Enum.PartType.Ball, Color3.fromRGB(200, 255, 220), CFrame.new(CFrame2.Position), Vector3.new(1.5, 1.5, 1.5) * Scale, Vector3.new(9, 9, 9) * Scale, 0.35, 0.1);
    growPart(Enum.PartType.Ball, Color3.fromRGB(40, 200, 100), CFrame.new(CFrame2.Position), Vector3.new(2, 2, 2) * Scale, Vector3.new(16, 16, 16) * Scale, 0.5, 0.35);
    local v64 = p61:FindFirstChild("HumanoidRootPart") or u63;
    local v65 = CFrame.new(v64.Position - Vector3.new(0, 2.9 * Scale, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    growPart(Enum.PartType.Cylinder, Color3.fromRGB(110, 255, 160), v65, Vector3.new(0.15, 2, 2) * Scale, Vector3.new(0.15, 26, 26) * Scale, 0.6, 0.25);
    growPart(Enum.PartType.Cylinder, Color3.fromRGB(20, 110, 55), v65 * CFrame.new(0.02, 0, 0), Vector3.new(0.12, 1, 1) * Scale, Vector3.new(0.12, 18, 18) * Scale, 0.75, 0.45);
    u60:LichbornFlash(CFrame2.Position, 40, 4, 0.9);
    u60:CameraShake(Players.LocalPlayer.Character == p61 and 0.9 or 0.55, 0.6);
    local Lichborn = FX.Skills:FindFirstChild("Lichborn");

    if Lichborn then
        Lichborn = Lichborn:FindFirstChild("Soulbrand");
    end;

    for _, v in p62 or {} do
        GameSpeed.Delay(0.22, function() -- Line: 277
            -- upvalues: v (copy), Lichborn (copy), speedUp (ref), u60 (copy)
            local v66 = v and v.Parent and (v:FindFirstChild("Torso") or (v:FindFirstChild("UpperTorso") or v:FindFirstChild("HumanoidRootPart")));

            if not (v66 and Lichborn) then
                return;
            end;

            local v67 = Lichborn.Impact:Clone();
            v67.Parent = workspace.Terrain;
            v67.WorldCFrame = CFrame.new(v66.Position);
            speedUp(v67);
            u60:TriggerEmitters(v67);
            game.Debris:AddItem(v67, 2);
            u60:LichbornFlash(v66.Position, 10, 2, 0.4);
        end);
    end;
end;

local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 110, 50)), ColorSequenceKeypoint.new(0.6, Color3.fromRGB(40, 210, 110)), ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 255, 180)) });

function v2.LichbornLash(u68, p69, p70) -- Line: 299
    -- upvalues: ColorSequence_new_ret (copy), GameSpeed (copy), FX (copy), speedUp (copy), RunService (copy), TweenService (copy)
    if not (p69 and p69.Parent) then
        return;
    end;

    local u71 = p70 and p70.Parent and (p70:FindFirstChild("Torso") or (p70:FindFirstChild("UpperTorso") or p70:FindFirstChild("HumanoidRootPart")));
    local u72;

    if p69 then
        u72 = p69:FindFirstChild("LichTail");
    else
        u72 = p69;
    end;

    if u72 then
        u72 = u72:FindFirstChild("TailTip");
    end;

    if u72 then
        u72 = u72:FindFirstChild("GhostFire");
    end;

    local u73;

    if p69 then
        u73 = p69:FindFirstChild("Torso") or p69:FindFirstChild("UpperTorso");
    else
        u73 = p69;
    end;

    if not (u71 and (u72 or u73)) then
        return;
    end;

    local Scale = p69:GetScale();
    local Position = u71.Position;

    local function tipPosition() -- Line: 311
        -- upvalues: u72 (copy), u73 (copy)
        return u72 and (u72.Parent and u72.WorldPosition) or (u73.CFrame * CFrame.new(0, -0.6, 0.8)).Position;
    end;

    local CFrame_Angles_ret = CFrame.Angles(0, 0, 1.5707963267948966);

    local function attachment() -- Line: 315
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = workspace.Terrain;

        return Attachment;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = workspace.Terrain;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Parent = workspace.Terrain;
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Parent = workspace.Terrain;
    local v74 = u72 and u72.Parent and u72.WorldPosition or (u73.CFrame * CFrame.new(0, -0.6, 0.8)).Position;
    Attachment.WorldCFrame = CFrame.new(v74) * CFrame_Angles_ret;
    Attachment2.WorldCFrame = CFrame.new(v74) * CFrame_Angles_ret;
    local Magnitude = (Position - v74).Magnitude;

    local function whip(p75, p76, p77, p78) -- Line: 325
        -- upvalues: Attachment (copy), Attachment2 (copy), Scale (copy)
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = Attachment;
        Beam.Attachment1 = Attachment2;
        Beam.Texture = "rbxassetid://121080412219910";
        Beam.TextureMode = Enum.TextureMode.Wrap;
        Beam.TextureLength = 1.1 * Scale;
        Beam.TextureSpeed = 3;
        Beam.Color = p77;
        Beam.LightEmission = p78;
        Beam.LightInfluence = 0;
        Beam.Brightness = 1.5;
        Beam.Transparency = NumberSequence.new(0);
        Beam.FaceCamera = true;
        Beam.Segments = 20;
        Beam.Width0 = p75 * Scale;
        Beam.Width1 = p76 * Scale;
        Beam.Parent = workspace.Terrain;

        return Beam;
    end;

    local u79 = whip(0.18, 0.6, ColorSequence_new_ret, 0.75);
    local u80 = whip(0.06, 0.24, ColorSequence.new(Color3.fromRGB(150, 255, 190), Color3.fromRGB(230, 255, 240)), 0.9);
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment3;
    Trail.Attachment1 = Attachment4;
    Trail.Color = ColorSequence.new(Color3.fromRGB(170, 255, 200), Color3.fromRGB(20, 140, 70));
    Trail.Transparency = NumberSequence.new(0.15, 1);
    Trail.Lifetime = GameSpeed.Time(0.14);
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.FaceCamera = true;
    Trail.Parent = workspace.Terrain;
    local Lichborn = FX.Skills:FindFirstChild("Lichborn");

    if Lichborn then
        Lichborn = Lichborn:FindFirstChild("Soulbrand");
    end;

    if Lichborn then
        Lichborn = Lichborn.Ball.Flame:Clone();
    end;

    if Lichborn then
        Lichborn.Size = NumberSequence.new(0.7 * Scale, 0.2 * Scale);
        Lichborn.Rate = 90;
        Lichborn.Parent = Attachment2;
        speedUp(Lichborn);
    end;

    local u81 = {
        Attachment,
        Attachment2,
        Attachment3,
        Attachment4,
        u79,
        u80,
        Trail
    };
    local u82 = 0;
    local u83 = false;
    local u84 = nil;
    u84 = RunService.RenderStepped:Connect(function(p85) -- Line: 366
        -- upvalues: u82 (ref), GameSpeed (ref), Attachment (copy), u84 (ref), u72 (copy), u73 (copy), u71 (copy), Position (ref), CFrame_Angles_ret (copy), Magnitude (copy), Scale (copy), Attachment2 (copy), Attachment3 (copy), Attachment4 (copy), u79 (copy), u80 (copy), u83 (ref), Lichborn (copy), Trail (copy), u68 (copy), TweenService (ref), u81 (copy)
        u82 = u82 + p85 * GameSpeed.Get();

        if not Attachment.Parent then
            u84:Disconnect();

            return;
        end;

        local v86 = u72 and (u72.Parent and u72.WorldPosition) or (u73.CFrame * CFrame.new(0, -0.6, 0.8)).Position;

        if u71.Parent then
            Position = u71.Position;
        end;

        Attachment.WorldCFrame = CFrame.new(v86) * CFrame_Angles_ret;
        local math_clamp_ret = math.clamp(u82 / 0.16, 0, 1);
        local v87 = math_clamp_ret ^ 1.6;
        local v88 = (v86 + Position) / 2 + Vector3.new(0, Magnitude * 0.55 + 1.5 * Scale, 0);
        local v89 = v86:Lerp(v88, v87):Lerp(v88:Lerp(Position, v87), v87);
        Attachment2.WorldCFrame = CFrame.new(v89) * CFrame_Angles_ret;
        local v90 = (Position - v86).Unit:Cross(Vector3.new(0, 1, 0));
        Attachment3.WorldPosition = v89 + Vector3.new(0, 0.22 * Scale, 0);
        Attachment4.WorldPosition = v89 - Vector3.new(0, 0.22 * Scale, 0) + v90 * 0.02;
        local v91 = Magnitude * 0.3 * (1 - math_clamp_ret);
        u79.CurveSize0 = v91;
        u80.CurveSize0 = v91;

        if math_clamp_ret >= 1 and not u83 then
            u83 = true;

            if Lichborn then
                Lichborn.Enabled = false;
            end;

            Trail.Enabled = false;

            if u71.Parent then
                u68:LichbornBurst("Ready", u71.CFrame);
                u68:LichbornFlash(u71.Position, 9, 2, 0.3);
                u68:PlaySound("HellswornPrice", u71);
                u68:PlaySound("MawBoneSnap", u71);
            end;

            for _, v in { u79, u80 } do
                TweenService:Create(v, GameSpeed.TweenInfo(0.22), {
                    Width0 = 0,
                    Width1 = 0
                }):Play();
            end;

            for _, v in u81 do
                game.Debris:AddItem(v, GameSpeed.Time(0.6));
            end;

            GameSpeed.Delay(0.6, function() -- Line: 406
                -- upvalues: u84 (ref)
                u84:Disconnect();
            end);
        end;
    end);
end;

function v2.LichbornForm(u92, u93) -- Line: 413
    -- upvalues: GameSpeed (copy), Players (copy)
    if not (u93 and u93.Parent) then
        return;
    end;

    local v94;

    if u93 then
        v94 = u93:FindFirstChild("LichSkull");
    else
        v94 = u93;
    end;

    local u95 = v94 and (v94:FindFirstChild("Skull") or v94:FindFirstChild("Handle"));

    if not u95 then
        if u93 then
            u95 = u93:FindFirstChild("Head");
        else
            u95 = u93;
        end;
    end;

    u92:PlaySound("HellswornErupt", u95);
    GameSpeed.Delay(0.4, function() -- Line: 419
        -- upvalues: u93 (copy), u92 (copy)
        if u93.Parent then
            u92:LichbornTipOn(u93);
        end;
    end);
    GameSpeed.Delay(0.18, function() -- Line: 424
        -- upvalues: u93 (copy), u95 (copy), u92 (copy), Players (ref)
        if not (u93.Parent and (u95 and u95.Parent)) then
            return;
        end;

        u92:LichbornBurst("Erupt", u95.CFrame);
        u92:LichbornCrownOn(u93);
        u92:LichbornFlash(u95.Position, 12, 2.4, 0.6);

        if Players.LocalPlayer.Character == u93 then
            u92:CameraShake(0.3, 0.3);
        end;
    end);
end;

function v2.LichbornFormEnd(u96, u97) -- Line: 437
    -- upvalues: GameSpeed (copy)
    if not u97 then
        return;
    end;

    u96:LichbornCrownOff(u97, 2);
    local v98;

    if u97 then
        v98 = u97:FindFirstChild("LichSkull");
    else
        v98 = u97;
    end;

    local v99 = v98 and (v98:FindFirstChild("Skull") or v98:FindFirstChild("Handle"));

    if not v99 then
        if u97 then
            v99 = u97:FindFirstChild("Head");
        else
            v99 = u97;
        end;
    end;

    if v99 then
        u96:LichbornBurst("FormEnd", v99.CFrame);
    end;

    GameSpeed.Delay(0.35, function() -- Line: 446
        -- upvalues: u96 (copy), u97 (copy)
        u96:LichbornTipOff(u97, 1.5);
    end);
end;

function v2.LichbornReady(p100, p101) -- Line: 451
    local v102;

    if p101 then
        v102 = p101:FindFirstChild("LichSkull");
    else
        v102 = p101;
    end;

    local v103 = v102 and (v102:FindFirstChild("Skull") or v102:FindFirstChild("Handle"));

    if v103 then
        p101 = v103;
    elseif p101 then
        p101 = p101:FindFirstChild("Head");
    end;

    if not p101 then
        return;
    end;

    p100:LichbornBurst("Ready", p101.CFrame);
    p100:PlaySound("HellswornReady", p101);
end;

function v2.LichbornSoulbrand(u104, u105, u106, p107, p108) -- Line: 465
    -- upvalues: FX (copy), speedUp (copy), RunService (copy), GameSpeed (copy), TweenService (copy), growPart (copy)
    local v109;

    if u105 then
        v109 = u105:FindFirstChild("LichSkull");
    else
        v109 = u105;
    end;

    local u110 = v109 and (v109:FindFirstChild("Skull") or v109:FindFirstChild("Handle"));

    if not u110 then
        if u105 then
            u110 = u105:FindFirstChild("Head");
        else
            u110 = u105;
        end;
    end;

    local Lichborn = FX.Skills:FindFirstChild("Lichborn");

    if Lichborn then
        Lichborn = Lichborn:FindFirstChild("Soulbrand");
    end;

    if not (u110 and Lichborn) then
        return;
    end;

    local Scale = u105:GetScale();
    local u111 = Vector3.new(0, 0.55, 0.1) * Scale;
    local u112 = Vector3.new(0, 1, 0.05) * Scale;
    local u113 = Lichborn:Clone();
    u113.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    speedUp(u113);
    local Ball = u113.Ball;
    local Flame = Ball.Flame;
    local Dark = Ball.Dark;
    local Core = Ball.Core;
    local Sparks = Ball.Sparks;
    local Light = Ball.Light;
    local Tongues = Ball.Tongues;
    local WakeFlame = Ball.WakeFlame;
    local WakeSoot = Ball.WakeSoot;
    local Embers = Ball.Embers;
    local u114 = {};
    local u115 = p107 or 1;
    local u116 = p108 or 0.32;

    for _, v in { Vector3.new(0.62, 0.95, 0.55) * Scale, Vector3.new(-0.62, 0.95, 0.55) * Scale } do
        local v117 = u113.Feed:Clone();
        v117.Parent = u113;
        v117.Stream.Rate = 40;
        v117.Glint.Rate = 20;
        table.insert(u114, {
            Attachment = v117,
            Local = v
        });
    end;

    u113.Feed:Destroy();
    local Inner = u113.Inner;
    local Gather = u113.Gather;
    local Trail = u113.Trail;
    local u118 = Inner:GetAttribute("Diameter") * Scale;
    local u119 = {
        [Flame] = Flame.Size,
        [Dark] = Dark.Size,
        [Core] = Core.Size,
        [Tongues] = Tongues.Size,
        [WakeFlame] = WakeFlame.Size,
        [WakeSoot] = WakeSoot.Size
    };

    local function scaleSizes(p120) -- Line: 495
        -- upvalues: u119 (copy), Scale (copy)
        for i, v in u119 do
            local v121 = {};

            for _, v3 in v.Keypoints do
                table.insert(v121, NumberSequenceKeypoint.new(v3.Time, v3.Value * p120 * Scale));
            end;

            i.Size = NumberSequence.new(v121);
        end;
    end;

    if u105 then
        u105 = u105:FindFirstChild("Torso") or u105:FindFirstChild("UpperTorso");
    end;

    if u105 then
        u105 = u105:FindFirstChild("Neck");
    end;

    local u122;

    if u105 then
        u122 = u105.C0;
    else
        u122 = u105;
    end;

    local function tilt(p123) -- Line: 508
        -- upvalues: u105 (copy), u122 (copy)
        if u105 and u122 then
            u105.C0 = CFrame.new(u122.Position) * CFrame.Angles(p123, 0, 0) * u122.Rotation;
        end;
    end;

    u104:PlaySound("HellswornIgnite", u110);
    local u124 = 0;
    local u125 = false;
    local u126 = nil;
    local u127 = false;
    local u128 = nil;
    u128 = RunService.RenderStepped:Connect(function(p129) -- Line: 517
        -- upvalues: u124 (ref), GameSpeed (ref), u113 (copy), u110 (copy), u128 (ref), u105 (copy), u122 (copy), u115 (ref), u111 (copy), u112 (copy), Scale (copy), Inner (copy), u118 (copy), scaleSizes (copy), Flame (copy), Dark (copy), Core (copy), Sparks (copy), Tongues (copy), Gather (copy), Light (copy), u114 (copy), u125 (ref), u126 (ref), Trail (copy), WakeFlame (copy), WakeSoot (copy), Embers (copy), u104 (copy), u106 (copy), u116 (ref), u127 (ref), TweenService (ref), speedUp (ref), growPart (ref)
        u124 = u124 + p129 * GameSpeed.Get();

        if not (u113.Parent and u110.Parent) then
            u128:Disconnect();

            if u105 and u122 then
                u105.C0 = CFrame.new(u122.Position) * CFrame.Angles(0, 0, 0) * u122.Rotation;
            end;

            return;
        end;

        local v130 = math.sin(u124 * 22) * 0.06 + 1 + math.sin(u124 * 37) * 0.03;

        if u124 >= u115 then
            if not u125 then
                u125 = true;
                u126 = u113.Position;

                for _, v in u114 do
                    v.Attachment.Stream.Enabled = false;
                    v.Attachment.Glint.Enabled = false;
                end;

                scaleSizes(1.1);
                Gather.Enabled = false;
                Trail.Enabled = true;
                Tongues.Rate = 90;
                WakeFlame.Rate = 260;
                WakeSoot.Rate = 50;
                Embers.Rate = 120;
                u104:LichbornFlash(u126, 10, 2, 0.25);
                u104:PlaySound("HellswornPrice", u110);
            end;

            local math_clamp_ret = math.clamp((u124 - u115) / 0.12, 0, 1);
            local math_clamp_ret2 = math.clamp((u124 - u115 - 0.12) / 0.3, 0, 1);
            local v131 = (1 - math_clamp_ret) * 0.2792526803190927 + math_clamp_ret * -0.20943951023931956 * (1 - math_clamp_ret2);

            if u105 and u122 then
                u105.C0 = CFrame.new(u122.Position) * CFrame.Angles(v131, 0, 0) * u122.Rotation;
            end;

            local v132 = u106 and u106.Parent and (u106:FindFirstChild("Torso") or (u106:FindFirstChild("UpperTorso") or u106:FindFirstChild("HumanoidRootPart")));
            local v133 = v132 and v132.Position or u126;
            local math_clamp_ret3 = math.clamp((u124 - u115) / u116, 0, 1);

            if not u127 then
                local v134 = u126:Lerp(v133, math_clamp_ret3) + Vector3.new(0, 0.9 * Scale * 4 * math_clamp_ret3 * (1 - math_clamp_ret3), 0);
                u113.CFrame = CFrame.new(v134);
                Inner.CFrame = u113.CFrame;
                Inner.Size = Vector3.new(1, 1, 1) * u118 * 1.1 * v130;
            end;

            if math_clamp_ret3 >= 1 and not u127 then
                u127 = true;

                for _, v in {
                    Flame,
                    Dark,
                    Core,
                    Sparks,
                    Tongues,
                    WakeFlame,
                    WakeSoot,
                    Embers
                } do
                    v.Enabled = false;
                end;

                Inner.Transparency = 1;
                Trail.Enabled = false;
                TweenService:Create(Light, GameSpeed.TweenInfo(0.2), {
                    Brightness = 0
                }):Play();
                local v135 = u113.Impact:Clone();
                v135.Parent = workspace.Terrain;
                v135.WorldCFrame = CFrame.new(v133);
                speedUp(v135);
                u104:TriggerEmitters(v135);
                game.Debris:AddItem(v135, 2);
                u104:LichbornFlash(v133, 12, 2.6, 0.45);
                local Vector3_new_ret = Vector3.new(u126.X - v133.X, 0, u126.Z - v133.Z);
                local v136 = v133 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit * 0.8 * Scale or Vector3.new(0, 0, 0));
                local v137 = u113.Detonate:Clone();
                v137.Parent = workspace.Terrain;
                v137.WorldCFrame = CFrame.new(v136);
                speedUp(v137);
                u104:TriggerEmitters(v137);
                game.Debris:AddItem(v137, GameSpeed.Time(2.5));
                growPart(Enum.PartType.Ball, Color3.fromRGB(190, 255, 215), CFrame.new(v136), Vector3.new(0.6, 0.6, 0.6) * Scale, Vector3.new(3.2, 3.2, 3.2) * Scale, 0.28, 0.15);
                growPart(Enum.PartType.Ball, Color3.fromRGB(40, 200, 100), CFrame.new(v136), Vector3.new(0.8, 0.8, 0.8) * Scale, Vector3.new(5, 5, 5) * Scale, 0.4, 0.45);
                u104:CameraShake(0.35, 0.3);
                u104:PlaySound("HedgeWitchfireImpact", v132 or u110);
                game.Debris:AddItem(u113, GameSpeed.Time(0.8));
            end;

            if u127 and math_clamp_ret2 >= 1 then
                u128:Disconnect();

                if u105 and u122 then
                    u105.C0 = CFrame.new(u122.Position) * CFrame.Angles(0, 0, 0) * u122.Rotation;
                end;
            end;

            return;
        end;

        local v138 = u124 / u115;
        local v139 = 0.04 + 0.96 * (v138 * v138 * (3 - 2 * v138));
        local v140 = math.min(1, v138 * 1.4) * 3.141592653589793 / 2;
        local v141 = math.sin(v140) * 0.2792526803190927;

        if u105 and u122 then
            u105.C0 = CFrame.new(u122.Position) * CFrame.Angles(v141, 0, 0) * u122.Rotation;
        end;

        local CFrame2 = u110.CFrame;
        local CFrame_new = CFrame.new;
        local v142 = u111:Lerp(u112, v139);
        local v143 = math.sin(u124 * 30) * 0.02 * Scale;
        u113.CFrame = CFrame2 * CFrame_new(v142 + Vector3.new(0, v143, 0));
        u113.Size = Vector3.new(1, 1, 1) * (0.6 + 1.6 * v139) * Scale;
        Inner.Size = Vector3.new(1, 1, 1) * u118 * v139 * v130;
        Inner.CFrame = u113.CFrame;
        scaleSizes(v139);
        Flame.Rate = 30 + 110 * v138;
        Dark.Rate = 12 + 38 * v138;
        Core.Rate = 30;
        Sparks.Rate = 10 + 40 * v138;
        Tongues.Rate = 20 + 70 * v138;
        Gather.Rate = 25 + 55 * v138;
        Light.Range = 3 + 9 * v138;

        for _, v in u114 do
            local v144 = u110.CFrame * v.Local;
            v.Attachment.WorldCFrame = CFrame.lookAt(v144, u113.Position);
            v.Attachment.Stream.Speed = NumberRange.new((u113.Position - v144).Magnitude / 0.22);
        end;
    end);
end;

return v2;
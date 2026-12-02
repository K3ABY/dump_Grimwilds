-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local CharacterAppearance = require(ReplicatedStorage.Classes.CharacterAppearance);
local FX = ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(255, 104, 36);
local v1 = {};
local u2 = nil;
local u3 = {};
local u4 = 0;

local function getRigs() -- Line: 22
    -- upvalues: u2 (ref)
    if not u2 then
        u2 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    return u2;
end;

local function template(p5, p6) -- Line: 29
    -- upvalues: FX (copy)
    local Hellsworn = FX.Skills:FindFirstChild("Hellsworn");

    if Hellsworn then
        Hellsworn = Hellsworn:FindFirstChild(p5);
    end;

    return Hellsworn;
end;

local function speedUp(p7) -- Line: 34
    -- upvalues: GameSpeed (copy)
    local v8 = GameSpeed.Get();

    for _, descendant in p7:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.TimeScale = v8;
        end;
    end;

    if p7:IsA("ParticleEmitter") then
        p7.TimeScale = v8;
    end;
end;

local function stopAll(p9, p10) -- Line: 46
    -- upvalues: TweenService (copy), GameSpeed (copy)
    for _, v in p9 do
        local v11 = v;

        for _, descendant in v:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            elseif descendant:IsA("PointLight") then
                TweenService:Create(descendant, GameSpeed.TweenInfo(0.4), {
                    Brightness = 0
                }):Play();
            end;
        end;

        if v11:IsA("ParticleEmitter") then
            v11.Enabled = false;
        end;

        game.Debris:AddItem(v11, p10);
    end;
end;

local function tipBone(p12) -- Line: 62
    -- upvalues: u2 (ref)
    if not u2 then
        u2 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    local v13 = u2:RigOf(p12);
    local v14;

    if v13 then
        v14 = v13:FindFirstChild("T6", true);
    else
        v14 = v13;
    end;

    if v13 then
        v13 = v13:FindFirstChild("T5", true);
    end;

    if not (v14 and v13) then
        return nil;
    end;

    local HellTip = v14:FindFirstChild("HellTip");

    if not HellTip then
        HellTip = Instance.new("Bone");
        HellTip.Name = "HellTip";
        HellTip.Parent = v14;
        local v15 = v14.WorldPosition - v13.WorldPosition;
        HellTip.WorldPosition = v14.WorldPosition + (v15.Magnitude > 0 and v15.Unit or Vector3.new(0, 1, 0)) * 0.45 * p12:GetScale();
    end;

    return HellTip;
end;

function v1.HellswornFlash(p16, p17, p18, p19, p20, p21) -- Line: 81
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p17;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p21 or Color3_fromRGB_ret;
    PointLight.Range = p18;
    PointLight.Brightness = p19;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p20, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, GameSpeed.Time(p20) + 0.1);
end;

function v1.HellswornBurst(p22, p23, p24, p25) -- Line: 95
    -- upvalues: FX (copy), speedUp (copy)
    local Hellsworn = FX.Skills:FindFirstChild("Hellsworn");

    if Hellsworn then
        Hellsworn = Hellsworn:FindFirstChild(p23);
    end;

    if not (Hellsworn and p24) then
        return nil;
    end;

    local v26 = p22:PlaceEffect(Hellsworn, workspace.Terrain, p24 * Hellsworn.CFrame);
    speedUp(v26);
    p22:TriggerEmitters(v26);

    return v26;
end;

local u27 = nil;

local function runCrowns(u28) -- Line: 108
    -- upvalues: u27 (ref), RunService (copy), GameSpeed (copy)
    if u27 then
        return;
    end;

    local u29 = 0;
    u27 = RunService.RenderStepped:Connect(function(p30) -- Line: 113
        -- upvalues: u28 (copy), u27 (ref), u29 (ref), GameSpeed (ref)
        local HellswornCrowns = u28.HellswornCrowns;

        if HellswornCrowns and next(HellswornCrowns) ~= nil then
            u29 = u29 + p30 * GameSpeed.Get();

            for i, v in HellswornCrowns do
                if v.Part.Parent then
                    local v31 = u29 + v.Seed;
                    v.Weld.C0 = v.Offset * CFrame.new(0, math.sin(v31 * 1.4) * 0.06, 0) * CFrame.Angles(math.sin(v31 * 0.9) * 0.035, math.sin(v31 * 0.55) * 0.1, math.cos(v31 * 1.1) * 0.035);
                else
                    HellswornCrowns[i] = nil;
                end;
            end;

            return;
        end;

        u27:Disconnect();
        u27 = nil;
    end);
end;

function v1.HellswornCrownOn(u32, p33) -- Line: 132
    -- upvalues: FX (copy), TweenService (copy), GameSpeed (copy), speedUp (copy), u27 (ref), RunService (copy)
    u32:HellswornCrownOff(p33, 0);
    local Head = p33:FindFirstChild("Head");
    local Hellsworn = FX.Skills:FindFirstChild("Hellsworn");

    if Hellsworn then
        Hellsworn = Hellsworn:FindFirstChild("Crown");
    end;

    if not (Head and (Hellsworn and Hellsworn:IsA("BasePart"))) then
        return;
    end;

    local Scale = p33:GetScale();
    local v34 = Hellsworn:GetAttribute("Offset") or CFrame.new(0, 0.98, -0.08);
    local v35 = v34.Rotation + v34.Position * Scale;
    local v36 = Hellsworn:Clone();
    v36.Name = "HellCrown";

    if math.abs(Scale - 1) > 0.001 then
        local Model = Instance.new("Model");
        v36.Parent = Model;
        Model.PrimaryPart = v36;
        Model:ScaleTo(Scale);
        v36.Parent = nil;
        Model:Destroy();
    end;

    v36.CFrame = Head.CFrame * v35;
    local Weld = Instance.new("Weld");
    Weld.Part0 = Head;
    Weld.Part1 = v36;
    Weld.C0 = v35;
    Weld.Parent = v36;

    for _, child in v36:GetChildren() do
        if child:IsA("BasePart") then
            local Transparency = child.Transparency;
            child.Transparency = 1;
            TweenService:Create(child, GameSpeed.TweenInfo(0.25), {
                Transparency = Transparency
            }):Play();
        end;
    end;

    v36.Parent = p33;
    speedUp(v36);

    for _, descendant in v36:GetDescendants() do
        if descendant:IsA("Beam") then
            local v37 = descendant:GetAttribute("Width") and descendant:GetAttribute("Width") * Scale or descendant.Width0;
            descendant.Width0 = 0;
            descendant.Width1 = 0;
            TweenService:Create(descendant, GameSpeed.TweenInfo(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Width0 = v37,
                Width1 = v37
            }):Play();
        end;
    end;

    u32.HellswornCrowns = u32.HellswornCrowns or {};
    u32.HellswornCrowns[p33] = {
        Part = v36,
        Weld = Weld,
        Offset = v35,
        Seed = math.random() * 10
    };

    if u27 then
        return;
    end;

    local u38 = 0;
    u27 = RunService.RenderStepped:Connect(function(p39) -- Line: 113
        -- upvalues: u32 (copy), u27 (ref), u38 (ref), GameSpeed (ref)
        local HellswornCrowns = u32.HellswornCrowns;

        if HellswornCrowns and next(HellswornCrowns) ~= nil then
            u38 = u38 + p39 * GameSpeed.Get();

            for i, v in HellswornCrowns do
                if v.Part.Parent then
                    local v40 = u38 + v.Seed;
                    v.Weld.C0 = v.Offset * CFrame.new(0, math.sin(v40 * 1.4) * 0.06, 0) * CFrame.Angles(math.sin(v40 * 0.9) * 0.035, math.sin(v40 * 0.55) * 0.1, math.cos(v40 * 1.1) * 0.035);
                else
                    HellswornCrowns[i] = nil;
                end;
            end;

            return;
        end;

        u27:Disconnect();
        u27 = nil;
    end);
end;

function v1.HellswornCrownOff(p41, p42, p43) -- Line: 180
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local v44 = p41.HellswornCrowns and p41.HellswornCrowns[p42];

    if not v44 then
        return;
    end;

    p41.HellswornCrowns[p42] = nil;
    local Part = v44.Part;

    if (p43 or 2) <= 0 then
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
        end;
    end;

    game.Debris:AddItem(Part, GameSpeed.Time(p43 or 2));
end;

function v1.HellswornTipOn(p45, p46) -- Line: 205
    -- upvalues: tipBone (copy), FX (copy), speedUp (copy)
    p45:HellswornTipOff(p46, 0);
    local v47 = tipBone(p46);
    local Hellsworn = FX.Skills:FindFirstChild("Hellsworn");

    if Hellsworn then
        Hellsworn = Hellsworn:FindFirstChild("TailEmbers");
    end;

    if not Hellsworn then
        Hellsworn = FX.Skills:FindFirstChild("Hellsworn");

        if Hellsworn then
            Hellsworn = Hellsworn:FindFirstChild("TipFire");
        end;
    end;

    if not (v47 and Hellsworn) then
        return;
    end;

    local v48 = {};

    for _, child in Hellsworn:GetChildren() do
        local v49 = child:Clone();
        v49.Parent = v47;
        speedUp(v49);
        table.insert(v48, v49);
    end;

    p45.HellswornTips = p45.HellswornTips or {};
    p45.HellswornTips[p46] = v48;
    local Hellsworn2 = FX.Skills:FindFirstChild("Hellsworn");

    if Hellsworn2 then
        Hellsworn2 = Hellsworn2:FindFirstChild("Ignite");
    end;

    if Hellsworn2 then
        local v50 = p45:PlaceEffect(Hellsworn2, workspace.Terrain, CFrame.new(v47.WorldPosition));
        speedUp(v50);
        p45:TriggerEmitters(v50);
    end;

    p45:PlaySound("HellswornIgnite", p46:FindFirstChild("HumanoidRootPart"));
end;

function v1.HellswornTipOff(p51, p52, p53) -- Line: 230
    -- upvalues: stopAll (copy)
    local v54 = p51.HellswornTips and p51.HellswornTips[p52];

    if not v54 then
        return;
    end;

    p51.HellswornTips[p52] = nil;
    stopAll(v54, p53 or 1.5);
end;

local function growPart(p55, p56, p57, p58, p59, p60, p61) -- Line: 243
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Part = Instance.new("Part");
    Part.Shape = p55;
    Part.Material = Enum.Material.Neon;
    Part.Color = p56;
    Part.Transparency = p61;
    Part.Size = p58;
    Part.CFrame = p57;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Anchored = true;
    Part.CastShadow = false;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    TweenService:Create(Part, GameSpeed.TweenInfo(p60, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = p59
    }):Play();
    game.Debris:AddItem(Part, GameSpeed.Time(p60) + 0.1);

    return Part;
end;

function v1.HellswornEruption(u62, u63, p64) -- Line: 258
    -- upvalues: GameSpeed (copy), growPart (copy), Players (copy), FX (copy), speedUp (copy)
    local u65;

    if u63 then
        u65 = u63:FindFirstChild("Torso") or u63:FindFirstChild("UpperTorso");
    else
        u65 = u63;
    end;

    if not (u65 and u65.Parent) then
        return;
    end;

    local Scale = u63:GetScale();
    local CFrame2 = u65.CFrame;
    u62:PlaySound("HellswornErupt", u65);
    u62:HellswornBurst("Erupt", CFrame2, u63);
    u62:HellswornBurst("BigErupt", CFrame.new(CFrame2.Position), u63);
    GameSpeed.Delay(0.08, function() -- Line: 268
        -- upvalues: u65 (copy), u62 (copy), u63 (copy)
        if u65.Parent then
            u62:HellswornBurst("Erupt", u65.CFrame * CFrame.new(0, -1.2, 0), u63);
        end;
    end);
    growPart(Enum.PartType.Ball, Color3.fromRGB(255, 165, 80), CFrame.new(CFrame2.Position), Vector3.new(1.5, 1.5, 1.5) * Scale, Vector3.new(9, 9, 9) * Scale, 0.35, 0.1);
    growPart(Enum.PartType.Ball, Color3.fromRGB(230, 70, 20), CFrame.new(CFrame2.Position), Vector3.new(2, 2, 2) * Scale, Vector3.new(16, 16, 16) * Scale, 0.5, 0.35);
    local v66 = u63:FindFirstChild("HumanoidRootPart") or u65;
    local v67 = CFrame.new(v66.Position - Vector3.new(0, 2.9 * Scale, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    growPart(Enum.PartType.Cylinder, Color3.fromRGB(255, 110, 40), v67, Vector3.new(0.15, 2, 2) * Scale, Vector3.new(0.15, 26, 26) * Scale, 0.6, 0.25);
    growPart(Enum.PartType.Cylinder, Color3.fromRGB(150, 30, 10), v67 * CFrame.new(0.02, 0, 0), Vector3.new(0.12, 1, 1) * Scale, Vector3.new(0.12, 18, 18) * Scale, 0.75, 0.45);
    u62:HellswornFlash(CFrame2.Position, 40, 4, 0.9);
    u62:CameraShake(Players.LocalPlayer.Character == u63 and 0.9 or 0.55, 0.6);
    local Hellsworn = FX.Skills:FindFirstChild("Hellsworn");

    if Hellsworn then
        Hellsworn = Hellsworn:FindFirstChild("Hellbrand");
    end;

    for _, v in p64 or {} do
        GameSpeed.Delay(0.22, function() -- Line: 286
            -- upvalues: v (copy), Hellsworn (copy), speedUp (ref), u62 (copy)
            local v68 = v and v.Parent and (v:FindFirstChild("Torso") or (v:FindFirstChild("UpperTorso") or v:FindFirstChild("HumanoidRootPart")));

            if not (v68 and Hellsworn) then
                return;
            end;

            local v69 = Hellsworn.Impact:Clone();
            v69.Parent = workspace.Terrain;
            v69.WorldCFrame = CFrame.new(v68.Position);
            speedUp(v69);
            u62:TriggerEmitters(v69);
            game.Debris:AddItem(v69, 2);
            u62:HellswornFlash(v68.Position, 10, 2, 0.4);
        end);
    end;
end;

local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 28, 8)), ColorSequenceKeypoint.new(0.6, Color3.fromRGB(220, 70, 20)), ColorSequenceKeypoint.new(1, Color3.fromRGB(245, 110, 35)) });

function v1.HellswornLash(u70, u71, p72) -- Line: 313
    -- upvalues: u2 (ref), GameSpeed (copy), tipBone (copy), ColorSequence_new_ret (copy), FX (copy), speedUp (copy), RunService (copy), TweenService (copy)
    if not (u71 and u71.Parent) then
        return;
    end;

    if not u2 then
        u2 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    local v73 = u2;
    local v74 = v73:RigOf(u71);

    if v74 then
        v74 = v73:Play(v74, "Lash", 0.06);
    end;

    if v74 then
        v74:AdjustSpeed(GameSpeed.Rate(1.3));
    end;

    local u75 = p72 and p72.Parent and (p72:FindFirstChild("Torso") or (p72:FindFirstChild("UpperTorso") or p72:FindFirstChild("HumanoidRootPart")));
    local u76 = tipBone(u71);
    local u77 = u71:FindFirstChild("Torso") or u71:FindFirstChild("UpperTorso");

    if not (u75 and (u76 or u77)) then
        return;
    end;

    local Scale = u71:GetScale();
    local Position = u75.Position;

    local function tipPosition() -- Line: 331
        -- upvalues: u76 (copy), u77 (copy)
        return u76 and (u76.Parent and u76.WorldPosition) or (u77.CFrame * CFrame.new(0, -0.6, 0.8)).Position;
    end;

    local CFrame_Angles_ret = CFrame.Angles(0, 0, 1.5707963267948966);

    local function attachment() -- Line: 335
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
    local v78 = u76 and u76.Parent and u76.WorldPosition or (u77.CFrame * CFrame.new(0, -0.6, 0.8)).Position;
    Attachment.WorldCFrame = CFrame.new(v78) * CFrame_Angles_ret;
    Attachment2.WorldCFrame = CFrame.new(v78) * CFrame_Angles_ret;
    local Magnitude = (Position - v78).Magnitude;

    local function whip(p79, p80, p81, p82) -- Line: 345
        -- upvalues: Attachment (copy), Attachment2 (copy), Scale (copy)
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = Attachment;
        Beam.Attachment1 = Attachment2;
        Beam.Texture = "rbxassetid://121080412219910";
        Beam.TextureMode = Enum.TextureMode.Wrap;
        Beam.TextureLength = 1.1 * Scale;
        Beam.TextureSpeed = 3;
        Beam.Color = p81;
        Beam.LightEmission = p82;
        Beam.LightInfluence = 0;
        Beam.Brightness = 1.5;
        Beam.Transparency = NumberSequence.new(0);
        Beam.FaceCamera = true;
        Beam.Segments = 20;
        Beam.Width0 = p79 * Scale;
        Beam.Width1 = p80 * Scale;
        Beam.Parent = workspace.Terrain;

        return Beam;
    end;

    local u83 = whip(0.18, 0.6, ColorSequence_new_ret, 0.75);
    local u84 = whip(0.06, 0.24, ColorSequence.new(Color3.fromRGB(240, 100, 35), Color3.fromRGB(255, 150, 70)), 0.9);
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment3;
    Trail.Attachment1 = Attachment4;
    Trail.Color = ColorSequence.new(Color3.fromRGB(255, 160, 70), Color3.fromRGB(170, 35, 10));
    Trail.Transparency = NumberSequence.new(0.15, 1);
    Trail.Lifetime = GameSpeed.Time(0.14);
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.FaceCamera = true;
    Trail.Parent = workspace.Terrain;
    local Hellsworn = FX.Skills:FindFirstChild("Hellsworn");

    if Hellsworn then
        Hellsworn = Hellsworn:FindFirstChild("Hellbrand");
    end;

    if Hellsworn then
        Hellsworn = Hellsworn.Ball.Flame:Clone();
    end;

    if Hellsworn then
        Hellsworn.Size = NumberSequence.new(0.7 * Scale, 0.2 * Scale);
        Hellsworn.Rate = 90;
        Hellsworn.Parent = Attachment2;
        speedUp(Hellsworn);
    end;

    local u85 = {
        Attachment,
        Attachment2,
        Attachment3,
        Attachment4,
        u83,
        u84,
        Trail
    };
    local u86 = 0;
    local u87 = false;
    local u88 = nil;
    u88 = RunService.RenderStepped:Connect(function(p89) -- Line: 386
        -- upvalues: u86 (ref), GameSpeed (ref), Attachment (copy), u88 (ref), u76 (copy), u77 (copy), u75 (copy), Position (ref), CFrame_Angles_ret (copy), Magnitude (copy), Scale (copy), Attachment2 (copy), Attachment3 (copy), Attachment4 (copy), u83 (copy), u84 (copy), u87 (ref), Hellsworn (copy), Trail (copy), u70 (copy), u71 (copy), TweenService (ref), u85 (copy)
        u86 = u86 + p89 * GameSpeed.Get();

        if not Attachment.Parent then
            u88:Disconnect();

            return;
        end;

        local v90 = u76 and (u76.Parent and u76.WorldPosition) or (u77.CFrame * CFrame.new(0, -0.6, 0.8)).Position;

        if u75.Parent then
            Position = u75.Position;
        end;

        Attachment.WorldCFrame = CFrame.new(v90) * CFrame_Angles_ret;
        local math_clamp_ret = math.clamp(u86 / 0.16, 0, 1);
        local v91 = math_clamp_ret ^ 1.6;
        local v92 = (v90 + Position) / 2 + Vector3.new(0, Magnitude * 0.55 + 1.5 * Scale, 0);
        local v93 = v90:Lerp(v92, v91):Lerp(v92:Lerp(Position, v91), v91);
        Attachment2.WorldCFrame = CFrame.new(v93) * CFrame_Angles_ret;
        local v94 = (Position - v90).Unit:Cross(Vector3.new(0, 1, 0));
        Attachment3.WorldPosition = v93 + Vector3.new(0, 0.22 * Scale, 0);
        Attachment4.WorldPosition = v93 - Vector3.new(0, 0.22 * Scale, 0) + v94 * 0.02;
        local v95 = Magnitude * 0.3 * (1 - math_clamp_ret);
        u83.CurveSize0 = v95;
        u84.CurveSize0 = v95;

        if math_clamp_ret >= 1 and not u87 then
            u87 = true;

            if Hellsworn then
                Hellsworn.Enabled = false;
            end;

            Trail.Enabled = false;

            if u75.Parent then
                u70:HellswornBurst("Ready", u75.CFrame, u71);
                u70:HellswornFlash(u75.Position, 9, 2, 0.3);
                u70:PlaySound("HellswornPrice", u75);
            end;

            for _, v in { u83, u84 } do
                TweenService:Create(v, GameSpeed.TweenInfo(0.22), {
                    Width0 = 0,
                    Width1 = 0
                }):Play();
            end;

            for _, v in u85 do
                game.Debris:AddItem(v, GameSpeed.Time(0.6));
            end;

            GameSpeed.Delay(0.6, function() -- Line: 424
                -- upvalues: u88 (ref)
                u88:Disconnect();
            end);
        end;
    end);
end;

function v1.HellswornForm(u96, u97) -- Line: 431
    -- upvalues: u2 (ref), GameSpeed (copy), Players (copy)
    if not (u97 and u97.Parent) then
        return;
    end;

    local Head = u97:FindFirstChild("Head");

    if not u2 then
        u2 = require(script.Parent.Parent:WaitForChild("RaceRigHandler"));
    end;

    local v98 = u2;
    local v99 = v98:RigOf(u97);

    if v99 then
        v99 = v98:Play(v99, "Lash", 0.08);
    end;

    if v99 then
        v99:AdjustSpeed(GameSpeed.Rate(1));
    end;

    u96:PlaySound("HellswornErupt", Head);
    local u100 = false;

    local function ignite() -- Line: 444
        -- upvalues: u100 (ref), u97 (copy), u96 (copy)
        if u100 or not u97.Parent then
            return;
        end;

        u100 = true;
        u96:HellswornTipOn(u97);
    end;

    if v99 then
        local u101 = v99:GetMarkerReachedSignal("Ignite"):Connect(ignite);
        GameSpeed.Delay(0.55, function() -- Line: 453
            -- upvalues: u101 (copy), u100 (ref), u97 (copy), u96 (copy)
            u101:Disconnect();

            if not u100 then
                if not u97.Parent then
                    return;
                end;

                u100 = true;
                u96:HellswornTipOn(u97);
            end;
        end);
    else
        GameSpeed.Delay(0.4, ignite);
    end;

    GameSpeed.Delay(0.18, function() -- Line: 460
        -- upvalues: u97 (copy), Head (copy), u96 (copy), Players (ref)
        if not (u97.Parent and (Head and Head.Parent)) then
            return;
        end;

        u96:HellswornBurst("Erupt", Head.CFrame, u97);
        u96:HellswornCrownOn(u97);
        u96:HellswornFlash(Head.Position, 12, 2.4, 0.6);

        if Players.LocalPlayer.Character == u97 then
            u96:CameraShake(0.3, 0.3);
        end;
    end);
end;

function v1.HellswornFormEnd(u102, u103) -- Line: 473
    -- upvalues: GameSpeed (copy)
    if not u103 then
        return;
    end;

    u102:HellswornCrownOff(u103, 2);
    local Head = u103:FindFirstChild("Head");

    if Head then
        u102:HellswornBurst("FormEnd", Head.CFrame, u103);
    end;

    GameSpeed.Delay(0.35, function() -- Line: 482
        -- upvalues: u102 (copy), u103 (copy)
        u102:HellswornTipOff(u103, 1.5);
    end);
end;

function v1.HellswornPrice(p104, p105) -- Line: 487
    local v106;

    if p105 then
        v106 = p105:FindFirstChild("Torso") or p105:FindFirstChild("UpperTorso");
    else
        v106 = p105;
    end;

    if not v106 then
        return;
    end;

    p104:HellswornBurst("Price", v106.CFrame * CFrame.new(0, 0.3, -0.6), p105);
    p104:PlaySound("HellswornPrice", v106);
end;

function v1.HellswornReady(p107, p108) -- Line: 496
    local v109;

    if p108 then
        v109 = p108:FindFirstChild("Head");
    else
        v109 = p108;
    end;

    if not v109 then
        return;
    end;

    p107:HellswornBurst("Ready", v109.CFrame, p108);
    p107:PlaySound("HellswornReady", v109);
end;

local u110 = {
    ["Classic Crescent"] = Vector3.new(0.314, 0.5, -0.323),
    ["Ram Sweep"] = Vector3.new(0.305, 0.444, -0.5),
    ["Wide Crescent"] = Vector3.new(0.335, 0.5, -0.411),
    ["Swept Back"] = Vector3.new(0.403, 0.453, 0.5)
};

local function hornTips(p111, p112) -- Line: 520
    -- upvalues: u110 (copy)
    local Scale = p111:GetScale();

    for _, child in p111:GetChildren() do
        local v113 = child:IsA("Accessory") and child.Name:gsub(" %(.+%)$", "");

        if v113 then
            v113 = u110[v113];
        end;

        local v114;

        if v113 then
            v114 = child:FindFirstChild("Handle");
        else
            v114 = v113;
        end;

        if v114 then
            local v115 = p112.CFrame:ToObjectSpace(v114.CFrame);
            local Size = v114.Size;

            return v115 * Vector3.new(v113.X * Size.X, v113.Y * Size.Y, v113.Z * Size.Z), v115 * Vector3.new(-v113.X * Size.X, v113.Y * Size.Y, v113.Z * Size.Z);
        end;
    end;

    return Vector3.new(0.45, 1.3, -0.15) * Scale, Vector3.new(-0.45, 1.3, -0.15) * Scale;
end;

function v1.HellswornHellbrand(u116, p117, u118, p119, p120) -- Line: 537
    -- upvalues: FX (copy), hornTips (copy), speedUp (copy), RunService (copy), GameSpeed (copy), TweenService (copy), growPart (copy)
    local u121;

    if p117 then
        u121 = p117:FindFirstChild("Head");
    else
        u121 = p117;
    end;

    local Hellsworn = FX.Skills:FindFirstChild("Hellsworn");

    if Hellsworn then
        Hellsworn = Hellsworn:FindFirstChild("Hellbrand");
    end;

    if not (u121 and Hellsworn) then
        return;
    end;

    local Scale = p117:GetScale();
    local v122, v123 = hornTips(p117, u121);
    local v124 = (v122 + v123) / 2;
    local v125 = math.min(v124.Z, 0) - 0.05 * Scale;
    local Vector3_new_ret = Vector3.new(0, v124.Y * 0.62, v125);
    local Vector3_new_ret2 = Vector3.new(0, v124.Y * 0.62 + 0.32 * Scale, v125);
    local u126 = Hellsworn:Clone();
    u126.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    speedUp(u126);
    local Ball = u126.Ball;
    local Flame = Ball.Flame;
    local Dark = Ball.Dark;
    local Core = Ball.Core;
    local Sparks = Ball.Sparks;
    local Light = Ball.Light;
    local Tongues = Ball.Tongues;
    local WakeFlame = Ball.WakeFlame;
    local WakeSoot = Ball.WakeSoot;
    local Embers = Ball.Embers;
    local u127 = {};
    local u128 = p120 or 0.32;
    local u129 = p119 or 1;

    for _, v in { v122, v123 } do
        local v130 = u126.Feed:Clone();
        v130.Parent = u126;
        v130.Stream.Rate = 40;
        v130.Glint.Rate = 20;
        table.insert(u127, {
            Attachment = v130,
            Local = v
        });
    end;

    u126.Feed:Destroy();
    local Inner = u126.Inner;
    local Gather = u126.Gather;
    local Trail = u126.Trail;
    local u131 = Inner:GetAttribute("Diameter") * Scale;
    local u132 = {
        [Flame] = Flame.Size,
        [Dark] = Dark.Size,
        [Core] = Core.Size,
        [Tongues] = Tongues.Size,
        [WakeFlame] = WakeFlame.Size,
        [WakeSoot] = WakeSoot.Size
    };

    local function scaleSizes(p133) -- Line: 570
        -- upvalues: u132 (copy), Scale (copy)
        for i, v in u132 do
            local v134 = {};

            for _, v2 in v.Keypoints do
                table.insert(v134, NumberSequenceKeypoint.new(v2.Time, v2.Value * p133 * Scale));
            end;

            i.Size = NumberSequence.new(v134);
        end;
    end;

    local u135 = p117:FindFirstChild("Torso") or p117:FindFirstChild("UpperTorso");

    if u135 then
        u135 = u135:FindFirstChild("Neck");
    end;

    local u136;

    if u135 then
        u136 = u135.C0;
    else
        u136 = u135;
    end;

    local function tilt(p137) -- Line: 583
        -- upvalues: u135 (copy), u136 (copy)
        if u135 and u136 then
            u135.C0 = CFrame.new(u136.Position) * CFrame.Angles(p137, 0, 0) * u136.Rotation;
        end;
    end;

    u116:PlaySound("HellswornIgnite", u121);
    local u138 = 0;
    local u139 = false;
    local u140 = nil;
    local u141 = false;
    local u142 = nil;
    u142 = RunService.RenderStepped:Connect(function(p143) -- Line: 592
        -- upvalues: u138 (ref), GameSpeed (ref), u126 (copy), u121 (copy), u142 (ref), u135 (copy), u136 (copy), u129 (ref), Vector3_new_ret (copy), Vector3_new_ret2 (copy), Scale (copy), Inner (copy), u131 (copy), scaleSizes (copy), Flame (copy), Dark (copy), Core (copy), Sparks (copy), Tongues (copy), Gather (copy), Light (copy), u127 (copy), u139 (ref), u140 (ref), Trail (copy), WakeFlame (copy), WakeSoot (copy), Embers (copy), u116 (copy), u118 (copy), u128 (ref), u141 (ref), TweenService (ref), speedUp (ref), growPart (ref)
        u138 = u138 + p143 * GameSpeed.Get();

        if not (u126.Parent and u121.Parent) then
            u142:Disconnect();

            if u135 and u136 then
                u135.C0 = CFrame.new(u136.Position) * CFrame.Angles(0, 0, 0) * u136.Rotation;
            end;

            return;
        end;

        local v144 = math.sin(u138 * 22) * 0.06 + 1 + math.sin(u138 * 37) * 0.03;

        if u138 >= u129 then
            if not u139 then
                u139 = true;
                u140 = u126.Position;

                for _, v in u127 do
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
                u116:HellswornFlash(u140, 10, 2, 0.25);
                u116:PlaySound("HellswornPrice", u121);
            end;

            local math_clamp_ret = math.clamp((u138 - u129) / 0.12, 0, 1);
            local math_clamp_ret2 = math.clamp((u138 - u129 - 0.12) / 0.3, 0, 1);
            local v145 = (1 - math_clamp_ret) * 0.2792526803190927 + math_clamp_ret * -0.20943951023931956 * (1 - math_clamp_ret2);

            if u135 and u136 then
                u135.C0 = CFrame.new(u136.Position) * CFrame.Angles(v145, 0, 0) * u136.Rotation;
            end;

            local v146 = u118 and u118.Parent and (u118:FindFirstChild("Torso") or (u118:FindFirstChild("UpperTorso") or u118:FindFirstChild("HumanoidRootPart")));
            local v147 = v146 and v146.Position or u140;
            local math_clamp_ret3 = math.clamp((u138 - u129) / u128, 0, 1);

            if not u141 then
                local v148 = u140:Lerp(v147, math_clamp_ret3) + Vector3.new(0, 0.9 * Scale * 4 * math_clamp_ret3 * (1 - math_clamp_ret3), 0);
                u126.CFrame = CFrame.new(v148);
                Inner.CFrame = u126.CFrame;
                Inner.Size = Vector3.new(1, 1, 1) * u131 * 1.1 * v144;
            end;

            if math_clamp_ret3 >= 1 and not u141 then
                u141 = true;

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
                local v149 = u126.Impact:Clone();
                v149.Parent = workspace.Terrain;
                v149.WorldCFrame = CFrame.new(v147);
                speedUp(v149);
                u116:TriggerEmitters(v149);
                game.Debris:AddItem(v149, 2);
                u116:HellswornFlash(v147, 12, 2.6, 0.45);
                local Vector3_new_ret3 = Vector3.new(u140.X - v147.X, 0, u140.Z - v147.Z);
                local v150 = v147 + (Vector3_new_ret3.Magnitude > 0.01 and Vector3_new_ret3.Unit * 0.8 * Scale or Vector3.new(0, 0, 0));
                local v151 = u126.Detonate:Clone();
                v151.Parent = workspace.Terrain;
                v151.WorldCFrame = CFrame.new(v150);
                speedUp(v151);
                u116:TriggerEmitters(v151);
                game.Debris:AddItem(v151, GameSpeed.Time(2.5));
                growPart(Enum.PartType.Ball, Color3.fromRGB(255, 165, 80), CFrame.new(v150), Vector3.new(0.6, 0.6, 0.6) * Scale, Vector3.new(3.2, 3.2, 3.2) * Scale, 0.28, 0.15);
                growPart(Enum.PartType.Ball, Color3.fromRGB(230, 70, 20), CFrame.new(v150), Vector3.new(0.8, 0.8, 0.8) * Scale, Vector3.new(5, 5, 5) * Scale, 0.4, 0.45);
                u116:CameraShake(0.35, 0.3);
                u116:PlaySound("HedgeWitchfireImpact", v146 or u121);
                game.Debris:AddItem(u126, GameSpeed.Time(0.8));
            end;

            if u141 and math_clamp_ret2 >= 1 then
                u142:Disconnect();

                if u135 and u136 then
                    u135.C0 = CFrame.new(u136.Position) * CFrame.Angles(0, 0, 0) * u136.Rotation;
                end;
            end;

            return;
        end;

        local v152 = u138 / u129;
        local v153 = 0.04 + 0.96 * (v152 * v152 * (3 - 2 * v152));
        local v154 = math.min(1, v152 * 1.4) * 3.141592653589793 / 2;
        local v155 = math.sin(v154) * 0.2792526803190927;

        if u135 and u136 then
            u135.C0 = CFrame.new(u136.Position) * CFrame.Angles(v155, 0, 0) * u136.Rotation;
        end;

        local CFrame2 = u121.CFrame;
        local CFrame_new = CFrame.new;
        local v156 = Vector3_new_ret:Lerp(Vector3_new_ret2, v153);
        local v157 = math.sin(u138 * 30) * 0.02 * Scale;
        u126.CFrame = CFrame2 * CFrame_new(v156 + Vector3.new(0, v157, 0));
        u126.Size = Vector3.new(1, 1, 1) * (0.6 + 1.6 * v153) * Scale;
        Inner.Size = Vector3.new(1, 1, 1) * u131 * v153 * v144;
        Inner.CFrame = u126.CFrame;
        scaleSizes(v153);
        Flame.Rate = 30 + 110 * v152;
        Dark.Rate = 12 + 38 * v152;
        Core.Rate = 30;
        Sparks.Rate = 10 + 40 * v152;
        Tongues.Rate = 20 + 70 * v152;
        Gather.Rate = 25 + 55 * v152;
        Light.Range = 3 + 9 * v152;

        for _, v in u127 do
            local v158 = u121.CFrame * v.Local;
            local v159 = u126.Position - v158;
            v.Attachment.WorldCFrame = CFrame.lookAt(v158, u126.Position);
            v.Attachment.Stream.Speed = NumberRange.new(v159.Magnitude / 0.22);
        end;
    end);
end;

local function glowGoal(p160) -- Line: 690
    -- upvalues: u4 (ref)
    if p160:GetAttribute("Hellform") then
        return 1;
    end;

    local v161 = p160:GetAttribute("Embers") or 0;

    if v161 >= 1 then
        return math.sin(u4 * 5) * 0.2 + 0.8;
    end;

    return 0.7 * v161;
end;

local function trackGlow(p162) -- Line: 701
    -- upvalues: u3 (copy), u4 (ref), CharacterAppearance (copy)
    if u3[p162] or p162:GetAttribute("Embers") == nil then
        return;
    end;

    local v163 = {};
    local v164;

    if p162:GetAttribute("Hellform") then
        v164 = 1;
    else
        local v165 = p162:GetAttribute("Embers") or 0;

        if v165 >= 1 then
            v164 = math.sin(u4 * 5) * 0.2 + 0.8;
        else
            v164 = 0.7 * v165;
        end;
    end;

    v163.Level = v164;
    u3[p162] = v163;
    CharacterAppearance.SetMarkingGlow(p162, u3[p162].Level);
end;

function v1.HellswornWatch(p166) -- Line: 709
    -- upvalues: trackGlow (copy), RunService (copy), u3 (copy), u4 (ref), GameSpeed (copy), CharacterAppearance (copy)
    local Players2 = workspace:WaitForChild("Players");

    local function hook(u167) -- Line: 711
        -- upvalues: trackGlow (ref)
        trackGlow(u167);
        u167:GetAttributeChangedSignal("Embers"):Connect(function() -- Line: 713
            -- upvalues: trackGlow (ref), u167 (copy)
            trackGlow(u167);
        end);
    end;

    for _, child in Players2:GetChildren() do
        trackGlow(child);
        child:GetAttributeChangedSignal("Embers"):Connect(function() -- Line: 713
            -- upvalues: trackGlow (ref), child (copy)
            trackGlow(child);
        end);
    end;

    Players2.ChildAdded:Connect(hook);
    RunService.Heartbeat:Connect(function(p168) -- Line: 721
        -- upvalues: u3 (ref), u4 (ref), GameSpeed (ref), CharacterAppearance (ref)
        if next(u3) == nil then
            return;
        end;

        u4 = u4 + p168 * GameSpeed.Get();

        for i, v in u3 do
            if i.Parent then
                local Level = v.Level;
                local v169;

                if i:GetAttribute("Hellform") then
                    v169 = 1;
                else
                    local v170 = i:GetAttribute("Embers") or 0;

                    if v170 >= 1 then
                        v169 = math.sin(u4 * 5) * 0.2 + 0.8;
                    else
                        v169 = 0.7 * v170;
                    end;
                end;

                local v171 = v169 - v.Level;
                local v172 = p168 * GameSpeed.Get() * 6;
                v.Level = Level + v171 * math.min(1, v172);

                if math.abs(v.Level - (v.Shown or -1)) > 0.02 then
                    v.Shown = v.Level;
                    CharacterAppearance.SetMarkingGlow(i, v.Level);
                end;
            else
                u3[i] = nil;
            end;
        end;
    end);
end;

return v1;
-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local SoundService = game:GetService("SoundService");
local Players = game:GetService("Players");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local CoilDriver = require(script:WaitForChild("CoilDriver"));
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(178, 124, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(214, 196, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(110, 230, 196);
local Color3_fromRGB_ret4 = Color3.fromRGB(236, 70, 66);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 246, 236);
Color3.fromRGB(220, 150, 84);
local Color3_fromRGB_ret6 = Color3.fromRGB(170, 140, 190);
local Color3_fromRGB_ret7 = Color3.fromRGB(196, 132, 255);
local Color3_fromRGB_ret8 = Color3.fromRGB(236, 222, 190);
local u1 = {
    SkillHooks = {}
};

local function client() -- Line: 29
    return require(script.Parent.Parent.ClientHandler);
end;

local function kit(p2) -- Line: 33
    -- upvalues: FX (copy)
    local UnderRework = FX:FindFirstChild("UnderRework");

    if UnderRework then
        UnderRework = UnderRework:FindFirstChild(p2);
    end;

    if UnderRework then
        return UnderRework;
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild(p2);
    end;

    if Under then
        return Under;
    end;

    local Gloom = FX:FindFirstChild("Gloom");

    if Gloom then
        Gloom = Gloom:FindFirstChild(p2);
    end;

    return Gloom;
end;

local function soundOf(p3) -- Line: 48
    -- upvalues: FX (copy)
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild(p3);
    end;

    return Under;
end;

local function find(p4, p5) -- Line: 54
    if p4 then
        p4 = p4:FindFirstChild(p5, true);
    end;

    return p4;
end;

local function rootOf(p6) -- Line: 58
    if p6 then
        p6 = p6:FindFirstChild("HumanoidRootPart");
    end;

    return p6;
end;

local function posOf(p7) -- Line: 62
    if not p7 then
        return nil;
    end;

    if typeof(p7) == "Vector3" then
        return p7;
    end;

    if p7:IsA("Attachment") then
        return p7.WorldPosition;
    end;

    return p7.Position;
end;

local function speedFactor() -- Line: 75
    -- upvalues: GameSpeed (copy)
    local v8 = GameSpeed.Time(1);

    return 1 / math.max(v8, 0.01);
end;

local function mapParams() -- Line: 79
    local RaycastParams_new_ret = RaycastParams.new();
    local Map = workspace:FindFirstChild("Map");

    if Map then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { Map };

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v9 = {};

    for _, v in { "Enemies", "Players", "Allies", "IgnoreFolder" } do
        local v10 = workspace:FindFirstChild(v);

        if v10 then
            table.insert(v9, v10);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v9;

    return RaycastParams_new_ret;
end;

local function groundBelow(p11) -- Line: 99
    -- upvalues: mapParams (copy)
    local v12 = workspace:Raycast(p11 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));

    return v12 and v12.Position.Y or p11.Y - 3;
end;

local function feetOf(p13) -- Line: 104
    -- upvalues: mapParams (copy)
    if p13 then
        p13 = p13:FindFirstChild("HumanoidRootPart");
    end;

    if not p13 then
        return nil;
    end;

    local Position = p13.Position;
    local X = Position.X;
    local v14 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));

    return Vector3.new(X, v14 and v14.Position.Y or Position.Y - 3, Position.Z);
end;

local function towardCamera(p15, p16) -- Line: 113
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return p15;
    end;

    local v17 = (workspace_CurrentCamera.CFrame.Position - p15) * Vector3.new(1, 0, 1);

    if v17.Magnitude < 0.01 then
        return p15;
    end;

    return p15 + v17.Unit * p16;
end;

local function point(p18, p19, p20) -- Line: 125
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");

    if p20 and (p20 - p18).Magnitude > 0.01 then
        Attachment.WorldCFrame = CFrame.lookAt(p18, p20);
    else
        Attachment.WorldPosition = p18;
    end;

    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p19 or 3) + 0.5);

    return Attachment;
end;

local function scaled(p21, p22) -- Line: 137
    local v23 = {};

    for _, v in ipairs(p21.Keypoints) do
        table.insert(v23, NumberSequenceKeypoint.new(v.Time, v.Value * p22, v.Envelope * p22));
    end;

    return NumberSequence.new(v23);
end;

local function fire(p24, p25, p26) -- Line: 145
    -- upvalues: kit (copy), GameSpeed (copy), scaled (copy)
    local v27 = kit(p24);

    if not (v27 and (p25 and (p25.Parent and v27:IsA("ParticleEmitter")))) then
        return nil;
    end;

    local v28 = p26 or {};
    local u29 = v27:Clone();
    local v30 = GameSpeed.Time(1);
    local v31 = 1 / math.max(v30, 0.01);

    if v28.Size then
        u29.Size = scaled(u29.Size, v28.Size / math.max(u29.Size.Keypoints[1].Value, 0.01));
    elseif v28.Scale then
        u29.Size = scaled(u29.Size, v28.Scale);
    end;

    if v28.Life then
        u29.Lifetime = NumberRange.new(GameSpeed.Time(v28.Life));
    else
        u29.Lifetime = NumberRange.new(GameSpeed.Time(u29.Lifetime.Min), GameSpeed.Time(u29.Lifetime.Max));
    end;

    if v28.Velocity then
        u29.Speed = NumberRange.new(v28.Velocity[1] * v31, v28.Velocity[2] * v31);
    else
        u29.Speed = NumberRange.new(u29.Speed.Min * v31, u29.Speed.Max * v31);
    end;

    u29.Acceleration = u29.Acceleration * v31 * v31;

    if u29.RotSpeed.Max ~= 0 or u29.RotSpeed.Min ~= 0 then
        u29.RotSpeed = NumberRange.new(u29.RotSpeed.Min * v31, u29.RotSpeed.Max * v31);
    end;

    if u29.FlipbookLayout == Enum.ParticleFlipbookLayout.None or u29.FlipbookMode ~= Enum.ParticleFlipbookMode.OneShot then
        if u29.FlipbookLayout ~= Enum.ParticleFlipbookLayout.None then
            u29.FlipbookFramerate = NumberRange.new(u29.FlipbookFramerate.Min * v31, u29.FlipbookFramerate.Max * v31);
        end;
    else
        u29.FlipbookFramerate = NumberRange.new(1);
    end;

    if v28.Colour then
        u29.Color = ColorSequence.new(v28.Colour);
    end;

    if v28.Spread then
        u29.SpreadAngle = Vector2.new(v28.Spread, v28.Spread);
    end;

    if v28.Direction then
        u29.EmissionDirection = v28.Direction;
    end;

    if v28.Rotation then
        u29.Rotation = NumberRange.new(v28.Rotation);
    end;

    if v28.Locked ~= nil then
        u29.LockedToPart = v28.Locked;
    end;

    if v28.Brightness then
        u29.Brightness = v28.Brightness;
    end;

    u29:SetAttribute("SpeedScaled", true);
    u29.Parent = p25;
    local Max = u29.Lifetime.Max;

    if v28.Rate then
        u29.Rate = v28.Rate * v31;
        u29.Enabled = true;

        if v28.For then
            GameSpeed.Delay(v28.For, function() -- Line: 202
                -- upvalues: u29 (copy)
                u29.Enabled = false;
            end);
            game.Debris:AddItem(u29, GameSpeed.Time(v28.For) + Max + 0.5);

            return u29;
        end;
    else
        u29.Enabled = false;
        u29:Emit(v28.Count or 1);
        game.Debris:AddItem(u29, Max + 0.5);
    end;

    return u29;
end;

local function sizeOf(p32) -- Line: 215
    -- upvalues: kit (copy)
    local v33 = kit(p32);

    return v33 and (v33:IsA("ParticleEmitter") and v33.Size.Keypoints[1].Value) or 1;
end;

local function light(p34, p35, p36, p37, u38, p39) -- Line: 220
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if not (p34 and p34.Parent) then
        return nil;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = p35;
    PointLight.Range = p37;
    PointLight.Shadows = false;
    PointLight.Parent = p34;

    if not p39 or p39 <= 0 then
        PointLight.Brightness = p36;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(u38 or 0.5), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(u38 or 0.5) + 0.1);

        return PointLight;
    end;

    PointLight.Brightness = 0;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p39), {
        Brightness = p36
    }):Play();
    GameSpeed.Delay(p39, function() -- Line: 232
        -- upvalues: TweenService (ref), PointLight (copy), GameSpeed (ref), u38 (copy)
        TweenService:Create(PointLight, GameSpeed.TweenInfo(u38 or 0.5), {
            Brightness = 0
        }):Play();
    end);
    game.Debris:AddItem(PointLight, GameSpeed.Time(p39 + (u38 or 0.5)) + 0.1);

    return PointLight;
end;

local function cue(p40, p41, p42, p43) -- Line: 244
    -- upvalues: FX (copy)
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild(p41);
    end;

    if not (Under and p42) then
        return;
    end;

    p40:PlayOnBeat(Under, p42, p43 or 0);
end;

local function flat(p44, p45, p46, p47) -- Line: 252
    -- upvalues: FX (copy), GameSpeed (copy), SoundService (copy)
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild(p45);
    end;

    if not Under then
        return nil;
    end;

    local u48 = Under:Clone();
    u48.RollOffMode = Enum.RollOffMode.Inverse;

    if p47 then
        u48.Volume = p47;
    end;

    local v49 = Under:GetAttribute("Lead") or 0;
    local u50 = GameSpeed.Time(p46 or 0) - v49;
    task.delay(math.max(0, u50), function() -- Line: 264
        -- upvalues: Under (copy), u48 (copy), u50 (copy), SoundService (ref)
        local Attribute = Under:GetAttribute("PitchVariance");

        if Attribute then
            u48.PlaybackSpeed = Under.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
        end;

        u48.TimePosition = math.max(0, -u50);
        u48.Parent = SoundService;
        u48:Play();

        if not u48.Looped then
            game.Debris:AddItem(u48, (math.max(3, u48.TimeLength / u48.PlaybackSpeed + 0.5)));
        end;
    end);

    return u48;
end;

local function heroes() -- Line: 279
    local Players2 = workspace:FindFirstChild("Players");
    local v51 = {};

    for _, v in ipairs(Players2 and Players2:GetChildren() or {}) do
        if v:IsA("Model") then
            local v52;

            if v then
                v52 = v:FindFirstChild("HumanoidRootPart");
            else
                v52 = v;
            end;

            if v52 and not v:GetAttribute("Dead") then
                table.insert(v51, v);
            end;
        end;
    end;

    return v51;
end;

local function sweepOf(p53) -- Line: 290
    -- upvalues: heroes (copy)
    local v54 = {};
    local v55;

    if p53 then
        v55 = p53:FindFirstChild("HumanoidRootPart");
    else
        v55 = p53;
    end;

    if not v55 then
        return v54;
    end;

    table.insert(v54, p53);

    for _, v in ipairs((heroes())) do
        local v56;

        if v then
            v56 = v:FindFirstChild("HumanoidRootPart");
        else
            v56 = v;
        end;

        if v ~= p53 and (v56 and (v56.Position - v55.Position).Magnitude <= 9) then
            table.insert(v54, v);
        end;
    end;

    return v54;
end;

local function bodyOf(p57, p58) -- Line: 306
    local v59 = p57.BodyPart and p57:BodyPart(p58);

    if v59 then
        p58 = v59;
    elseif p58 then
        local Torso = p58:FindFirstChild("Torso");

        if Torso then
            p58 = Torso;
        elseif p58 then
            p58 = p58:FindFirstChild("HumanoidRootPart");
        end;
    end;

    return p58;
end;

local function shake(p60, p61, p62) -- Line: 311
    -- upvalues: GameSpeed (copy)
    if p60.CameraShake then
        p60:CameraShake(p61, GameSpeed.Time(p62));
    end;
end;

local function slitOf(p63) -- Line: 317
    if p63 then
        p63 = p63:FindFirstChild("Head");
    end;

    if not p63 then
        return nil;
    end;

    local FaceFrontAttachment = p63:FindFirstChild("FaceFrontAttachment");

    return (FaceFrontAttachment and FaceFrontAttachment.WorldPosition or p63.Position + p63.CFrame.LookVector * p63.Size.Z * 0.5) + p63.CFrame.UpVector * p63.Size.Y * 0.12 + p63.CFrame.LookVector * 0.25;
end;

local function handOf(p64, p65) -- Line: 327
    local v66 = p65 and "LeftGripAttachment" or "RightGripAttachment";
    local v67;

    if p64 then
        v67 = p64:FindFirstChild(v66, true);
    else
        v67 = p64;
    end;

    if v67 then
        p64 = v67;
    else
        local v68 = p65 and "Left Arm" or "Right Arm";
        local v69;

        if p64 then
            v69 = p64:FindFirstChild(v68, true);
        else
            v69 = p64;
        end;

        if v69 then
            p64 = v69;
        elseif p64 then
            p64 = p64:FindFirstChild("HumanoidRootPart");
        end;
    end;

    return p64;
end;

local function circleOf(p70) -- Line: 331
    -- upvalues: mapParams (copy)
    local v71;

    if p70 then
        v71 = p70:GetAttribute("AimPointCircle");
    else
        v71 = p70;
    end;

    if typeof(v71) == "Vector3" then
        return v71;
    end;

    if p70 then
        p70 = p70:FindFirstChild("HumanoidRootPart");
    end;

    if p70 then
        local X = p70.Position.X;
        local Position = p70.Position;
        local v72 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
        p70 = Vector3.new(X, v72 and v72.Position.Y or Position.Y - 3, p70.Position.Z);
    end;

    return p70;
end;

local function headOf(p73) -- Line: 340
    if p73 then
        local Head = p73:FindFirstChild("Head");

        if Head then
            p73 = Head;
        elseif p73 then
            p73 = p73:FindFirstChild("HumanoidRootPart");
        end;
    end;

    return p73;
end;

local function dustBurst(p74, p75) -- Line: 344
    -- upvalues: GameSpeed (copy), fire (copy)
    local v76 = p74 + Vector3.new(0, 1.1 * p75, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v76;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
    fire("DustBurst", Attachment, {
        Scale = p75
    });

    return Attachment;
end;

local function dustRing(p77, p78) -- Line: 350
    -- upvalues: kit (copy), GameSpeed (copy), fire (copy)
    local v79 = kit("DustRing");
    local v80 = v79 and (v79:IsA("ParticleEmitter") and v79.Size.Keypoints[1].Value) or 1;
    local v81 = p77 + Vector3.new(0, v80 * p78 * 0.6 - 0.2, 0);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v81;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
    fire("DustRing", Attachment, {
        Scale = p78
    });

    return Attachment;
end;

local function grit(p82, p83, p84) -- Line: 357
    -- upvalues: GameSpeed (copy), fire (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p82 + Vector3.new(0, 0.3, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
    fire("Grit", Attachment, {
        Scale = p84 or 1,
        Count = p83
    });

    return Attachment;
end;

local function cracks(p85, p86) -- Line: 363
    -- upvalues: GameSpeed (copy), fire (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p85 + Vector3.new(0, 0.08, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
    fire("Cracks", Attachment, {
        Scale = p86
    });

    return Attachment;
end;

local function rubbleBurst(p87, p88, p89) -- Line: 369
    -- upvalues: GameSpeed (copy), fire (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p87 + Vector3.new(0, 0.6, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
    fire("Rubble", Attachment, {
        Spread = 80,
        Scale = p89 or 1,
        Count = p88,
        Direction = Enum.NormalId.Top,
        Velocity = { 12, 27 }
    });
end;

local function runeRing(p90, p91, p92, p93) -- Line: 374
    -- upvalues: GameSpeed (copy), fire (copy), kit (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p90 + Vector3.new(0, 0.12, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time((p92 or 1.7) + 0.5 or 3) + 0.5);
    local v94 = {};
    local v95 = kit("RuneRing");
    v94.Scale = p91 / (v95 and (v95:IsA("ParticleEmitter") and v95.Size.Keypoints[1].Value) or 1) * 0.574;
    v94.Life = p92;
    v94.Colour = p93;

    return fire("RuneRing", Attachment, v94), Attachment;
end;

local function beam(p96, p97, p98, p99, p100) -- Line: 379
    -- upvalues: kit (copy), GameSpeed (copy), RunService (copy)
    local v101 = kit(p96);

    if not (v101 and (p97 and p98)) then
        return nil;
    end;

    local u102 = v101:Clone();
    u102.Attachment0 = p97;
    u102.Attachment1 = p98;

    if p100 then
        u102.Width0 = p100;
        u102.Width1 = p100;
    end;

    local TextureSpeed = u102.TextureSpeed;
    local v103 = GameSpeed.Time(1);
    u102.TextureSpeed = TextureSpeed * (1 / math.max(v103, 0.01));
    local Transparency = u102.Transparency;
    u102.Parent = workspace.Terrain;
    local v104 = GameSpeed.Time(p99);
    local task_delay = task.delay;
    local v105 = v104 - GameSpeed.Time(0.25);
    task_delay(math.max(0, v105), function() -- Line: 395
        -- upvalues: u102 (copy), GameSpeed (ref), RunService (ref)
        if not u102.Parent then
            return;
        end;

        local os_clock_ret = os.clock();
        local v106 = GameSpeed.Time(0.25);

        while u102.Parent and os.clock() - os_clock_ret < v106 do
            local v107 = (os.clock() - os_clock_ret) / v106;
            u102.Transparency = NumberSequence.new((math.clamp(v107, 0, 1)));
            RunService.RenderStepped:Wait();
        end;

        u102:Destroy();
    end);

    return u102, Transparency;
end;

local function arcPoint(p108, p109, p110, p111, p112) -- Line: 411
    local v113 = 1 - p112;

    return p108 * (v113 * v113 * v113) + p109 * (3 * v113 * v113 * p112) + p110 * (3 * v113 * p112 * p112) + p111 * (p112 * p112 * p112);
end;

local function spray(u114, u115, p116) -- Line: 416
    -- upvalues: point (copy), Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy), fire (copy), scaled (copy), kit (copy), RunService (copy), mapParams (copy)
    local v117 = u115 - u114;
    local Magnitude = v117.Magnitude;

    if Magnitude < 0.5 then
        return;
    end;

    local Unit = v117.Unit;
    local v118 = Unit:Cross(Vector3.new(0, 1, 0));
    local Unit2 = (v118.Magnitude < 0.05 and Vector3.new(1, 0, 0) or v118).Unit:Cross(Unit).Unit;
    local u119 = u114 + Unit2 * Magnitude * 0.16;
    local u120 = u115 + Unit2 * Magnitude * 0.08;
    local v121 = point(u114, (p116 or 0.6) + 3, u115);
    local v122 = Color3_fromRGB_ret;

    if v121 and v121.Parent then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = v122;
        PointLight.Range = 14;
        PointLight.Shadows = false;
        PointLight.Parent = v121;
        PointLight.Brightness = 1.8;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.3), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(0.3) + 0.1);
    end;

    fire("VenomMist", v121, {
        Count = 2,
        Scale = 1.3,
        Spread = 20,
        Direction = Enum.NormalId.Front,
        Velocity = { 4, 9 }
    });
    fire("VenomFog", v121, {
        Count = 14,
        Scale = 0.7,
        Spread = 85,
        Life = 0.8,
        Direction = Enum.NormalId.Front,
        Velocity = { 24, 38 }
    });
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = u114 + Unit * 1.6;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
    fire("SlimeSplash", Attachment, {
        Scale = 0.7
    });
    fire("VenomStreak", v121, {
        Count = 18,
        Spread = 55,
        Scale = 1.8,
        Direction = Enum.NormalId.Front,
        Velocity = { 30, 46 }
    });
    fire("VenomSpeck", v121, {
        Count = 45,
        Spread = 60,
        Scale = 7,
        Brightness = 5,
        Direction = Enum.NormalId.Front,
        Velocity = { 16, 36 }
    });
    fire("VenomDots", v121, {
        Count = 12,
        Spread = 40,
        Direction = Enum.NormalId.Front,
        Velocity = { 12, 24 }
    });
    fire("VenomFog", v121, {
        Count = 6,
        Scale = 0.9,
        Spread = 30,
        Direction = Enum.NormalId.Front,
        Velocity = { Magnitude / 0.9, Magnitude / 0.5 }
    });
    fire("VenomWisp", v121, {
        Count = 9,
        Spread = 12,
        Direction = Enum.NormalId.Front,
        Velocity = { Magnitude / 0.36, Magnitude / 0.24 }
    });
    fire("VenomSpeck", v121, {
        Count = 22,
        Spread = 14,
        Scale = 5.5,
        Brightness = 5,
        Direction = Enum.NormalId.Front,
        Velocity = { Magnitude / 0.4, Magnitude / 0.24 }
    });
    fire("VenomDots", v121, {
        Count = 8,
        Spread = 16,
        Direction = Enum.NormalId.Front,
        Velocity = { Magnitude / 0.5, Magnitude / 0.3 }
    });
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldCFrame = CFrame.lookAt(u114, u115);
    Attachment2.Parent = workspace.Terrain;
    local u123 = fire("VenomFog", Attachment2, {
        Rate = 60,
        For = 0.22,
        Scale = 0.9,
        Spread = 42,
        Direction = Enum.NormalId.Front,
        Velocity = { 3, Magnitude / 1.3 }
    });
    fire("VenomSpeck", Attachment2, {
        Rate = 170,
        For = 0.22,
        Spread = 180,
        Life = 1.5,
        Scale = 5.5,
        Brightness = 5,
        Velocity = { 1, 6 }
    });
    fire("VenomDots", Attachment2, {
        Rate = 45,
        For = 0.22,
        Spread = 180,
        Velocity = { 1, 4 }
    });
    local os_clock_ret = os.clock();
    local u124 = GameSpeed.Time(0.22);
    task.spawn(function() -- Line: 453
        -- upvalues: Attachment2 (copy), os_clock_ret (copy), u124 (copy), u114 (copy), u119 (copy), u120 (copy), u115 (copy), u123 (copy), scaled (ref), kit (ref), RunService (ref), GameSpeed (ref)
        while Attachment2.Parent and os.clock() - os_clock_ret < u124 do
            local v125 = (os.clock() - os_clock_ret) / u124;
            local math_clamp_ret = math.clamp(v125, 0, 1);
            local v126 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
            local v127 = 1 - v126;
            local v128 = u114 * (v127 * v127 * v127) + u119 * (3 * v127 * v127 * v126) + u120 * (3 * v127 * v126 * v126) + u115 * (v126 * v126 * v126);
            local math_min_ret = math.min(v126 + 0.05, 1);
            local v129 = 1 - math_min_ret;
            local v130 = u114 * (v129 * v129 * v129) + u119 * (3 * v129 * v129 * math_min_ret) + u120 * (3 * v129 * math_min_ret * math_min_ret) + u115 * (math_min_ret * math_min_ret * math_min_ret);

            if (v130 - v128).Magnitude > 0.01 then
                Attachment2.WorldCFrame = CFrame.lookAt(v128, v130);
            else
                Attachment2.WorldPosition = v128;
            end;

            if u123 then
                u123.Size = scaled(kit("VenomFog").Size, v126 * 0.5 + 0.9);
            end;

            RunService.RenderStepped:Wait();
        end;

        game.Debris:AddItem(Attachment2, GameSpeed.Time(2.5));
    end);

    for i = 1, 5 do
        local u131 = i / 6;
        GameSpeed.Delay(u131 * 0.22, function() -- Line: 473
            -- upvalues: u114 (copy), u119 (copy), u120 (copy), u115 (copy), u131 (copy), fire (ref), GameSpeed (ref), i (copy)
            local v132 = u131;
            local v133 = 1 - v132;
            local Attachment3 = Instance.new("Attachment");
            Attachment3.WorldPosition = u114 * (v133 * v133 * v133) + u119 * (3 * v133 * v133 * v132) + u120 * (3 * v133 * v132 * v132) + u115 * (v132 * v132 * v132);
            Attachment3.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment3, GameSpeed.Time(3) + 0.5);
            fire("VenomFog", Attachment3, {
                Count = 3,
                Spread = 180,
                Scale = i * 0.12 + 1,
                Velocity = { 2, 6 }
            });
        end);
        local _ = i;
    end;

    GameSpeed.Delay(0.22, function() -- Line: 478
        -- upvalues: point (ref), u115 (copy), Unit (copy), mapParams (ref), fire (ref), GameSpeed (ref), Color3_fromRGB_ret (ref), TweenService (ref)
        local v134 = point(u115, 4, u115 + Unit);
        local v135 = u115;
        local v136 = workspace:Raycast(v135 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
        local v137 = v136 and v136.Position.Y or v135.Y - 3;
        fire("VenomFog", v134, {
            Count = 6,
            Scale = 1.6,
            Spread = 70,
            Life = 3,
            Direction = Enum.NormalId.Top,
            Velocity = { 3, 8 }
        });
        fire("VenomWisp", v134, {
            Count = 8,
            Spread = 180,
            Velocity = { 12, 20 }
        });
        fire("VenomSpeck", v134, {
            Count = 24,
            Spread = 180,
            Scale = 6,
            Brightness = 5,
            Velocity = { 8, 18 }
        });
        fire("VenomSpeck", v134, {
            Count = 32,
            Spread = 180,
            Life = 2.2,
            Scale = 5,
            Brightness = 5,
            Velocity = { 1, 4 }
        });
        fire("VenomStreak", v134, {
            Count = 8,
            Spread = 180,
            Velocity = { 18, 28 }
        });
        fire("VenomDots", v134, {
            Count = 6,
            Spread = 70,
            Direction = Enum.NormalId.Top,
            Velocity = { 6, 12 }
        });

        if v137 then
            local Vector3_new_ret = Vector3.new(u115.X, v137 + 2.6, u115.Z);
            local Attachment3 = Instance.new("Attachment");
            Attachment3.WorldPosition = Vector3_new_ret;
            Attachment3.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment3, GameSpeed.Time(4) + 0.5);
            fire("VenomFog", Attachment3, {
                Count = 12,
                Scale = 1.05,
                Spread = 88,
                Life = 3.2,
                Direction = Enum.NormalId.Top,
                Velocity = { 12, 20 }
            });
        end;

        local v138 = Color3_fromRGB_ret;

        if v134 then
            if not v134.Parent then
                return;
            end;

            local PointLight = Instance.new("PointLight");
            PointLight.Color = v138;
            PointLight.Range = 10;
            PointLight.Shadows = false;
            PointLight.Parent = v134;
            PointLight.Brightness = 0.5;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.4), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.4) + 0.1);
        end;
    end);
end;

local function fxFolder() -- Line: 495
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function quillTrail(p139) -- Line: 499
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret8 (copy)
    local PrimaryPart = p139.PrimaryPart;

    if PrimaryPart then
        local v140 = p139:GetAttribute("Length") or 3.7;
        local Pivot = p139:GetPivot();
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Pivot.Position;
        Attachment.Parent = PrimaryPart;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = Pivot.Position + Pivot.LookVector * v140 * 0.8;
        Attachment2.Parent = PrimaryPart;
        local Trail = Instance.new("Trail");
        Trail.Attachment0 = Attachment;
        Trail.Attachment1 = Attachment2;
        Trail.Lifetime = GameSpeed.Time(0.14);
        Trail.Color = ColorSequence.new(Color3_fromRGB_ret8, Color3.fromRGB(150, 130, 110));
        Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 1) });
        Trail.LightEmission = 0.3;
        Trail.FaceCamera = true;
        Trail.Parent = PrimaryPart;

        return Trail;
    end;
end;

local function sinkQuill(u141, p142) -- Line: 524
    -- upvalues: GameSpeed (copy), RunService (copy)
    GameSpeed.Delay(p142, function() -- Line: 525
        -- upvalues: u141 (copy), GameSpeed (ref), RunService (ref)
        if not u141.Parent then
            return;
        end;

        local Pivot = u141:GetPivot();
        local v143 = (u141:GetAttribute("Length") or 3.7) * 0.8;
        local os_clock_ret = os.clock();
        local v144 = GameSpeed.Time(0.45);

        while u141.Parent and os.clock() - os_clock_ret < v144 do
            local v145 = (os.clock() - os_clock_ret) / v144;
            u141:PivotTo(Pivot + Pivot.LookVector * v143 * v145 * v145);

            for _, child in ipairs(u141:GetChildren()) do
                if child:IsA("BasePart") then
                    child.Transparency = v145;
                end;
            end;

            RunService.RenderStepped:Wait();
        end;

        u141:Destroy();
    end);
end;

local function flyQuill(u146, u147, p148, u149) -- Line: 547
    -- upvalues: kit (copy), quillTrail (copy), GameSpeed (copy), RunService (copy)
    local v150 = kit("UcQuill");

    if not (v150 and v150:IsA("Model")) then
        return;
    end;

    local u151 = v150:Clone();
    local v152 = u147 - u146;
    local Magnitude = v152.Magnitude;

    if Magnitude >= 1 then
        local v153 = Vector3.new(0, 1, 0) * math.min(Magnitude * 0.16, 5);
        local u154 = u146 + v152 * 0.3 + v153;
        local u155 = u146 + v152 * 0.7 + v153 * 0.55;
        u151:PivotTo(CFrame.lookAt(u146, u154));
        u151.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        quillTrail(u151);
        local os_clock_ret = os.clock();
        local u156 = GameSpeed.Time(p148);
        task.spawn(function() -- Line: 566
            -- upvalues: u151 (copy), os_clock_ret (copy), u156 (copy), u146 (copy), u154 (copy), u155 (copy), u147 (copy), RunService (ref), u149 (copy)
            while u151.Parent do
                local v157 = (os.clock() - os_clock_ret) / u156;
                local math_clamp_ret = math.clamp(v157, 0, 1);
                local v158 = 1 - math_clamp_ret;
                local v159 = u146 * (v158 * v158 * v158) + u154 * (3 * v158 * v158 * math_clamp_ret) + u155 * (3 * v158 * math_clamp_ret * math_clamp_ret) + u147 * (math_clamp_ret * math_clamp_ret * math_clamp_ret);
                local math_min_ret = math.min(math_clamp_ret + 0.04, 1);
                local v160 = 1 - math_min_ret;
                local v161 = u146 * (v160 * v160 * v160) + u154 * (3 * v160 * v160 * math_min_ret) + u155 * (3 * v160 * math_min_ret * math_min_ret) + u147 * (math_min_ret * math_min_ret * math_min_ret);

                if math_clamp_ret >= 1 then
                    v161 = v159 + (u147 - u155).Unit;
                end;

                if (v161 - v159).Magnitude > 0.001 then
                    local v162 = u151:GetAttribute("Length") or 3.7;
                    u151:PivotTo(CFrame.lookAt(v159 - (v161 - v159).Unit * v162, v159));
                end;

                if math_clamp_ret >= 1 then
                    break;
                end;

                RunService.RenderStepped:Wait();
            end;

            if u151.Parent then
                u149(u151);
            end;
        end);

        return u151;
    end;
end;

local function tailTip(p163) -- Line: 591
    if p163 then
        p163 = p163:FindFirstChild("Tail13", true);
    end;

    if p163 then
        if not p163 then
            return nil;
        end;

        if typeof(p163) == "Vector3" then
            return p163;
        end;

        if p163:IsA("Attachment") then
            return p163.WorldPosition;
        end;

        p163 = p163.Position;
    end;

    return p163;
end;

function u1.RealTime(p164, p165, p166, p167) -- Line: 596
    local v168 = script:FindFirstChild(p165 == "LastLight" and "LightFX" or "CrownFX");

    if v168 and (p165 == "RootCrown" or p165 == "LastLight") then
        require(v168).Handle(p164, p166, p167);
    end;
end;

function u1.UnderShake(p169, p170, p171) -- Line: 603
    -- upvalues: GameSpeed (copy)
    if p169.CameraShake then
        p169:CameraShake(p170, GameSpeed.Time(p171));
    end;
end;

function u1.SkillHooks.UndercoilBite(u172, p173, u174) -- Line: 607
    -- upvalues: FX (copy), GameSpeed (copy), fire (copy), mapParams (copy), Color3_fromRGB_ret4 (copy), TweenService (copy), rubbleBurst (copy)
    local Attribute = p173:GetAttribute("TailLash");

    if Attribute then
        if p173 then
            Attribute = p173:FindFirstChild("Tail11", true);
        else
            Attribute = p173;
        end;
    end;

    local Head = p173:FindFirstChild("Head");
    local v175 = Attribute and "UcTailSlam" or "UcBite";

    if Attribute then
        p173 = Attribute;
    elseif Head then
        p173 = Head;
    elseif p173 then
        p173 = p173:FindFirstChild("HumanoidRootPart");
    end;

    local v176 = Attribute and 0.5800000000000001 or 0.66;
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild(v175);
    end;

    if Under and p173 then
        u172:PlayOnBeat(Under, p173, v176 or 0);
    end;

    if not Attribute then
        GameSpeed.Delay(0.44000000000000006, function() -- Line: 613
            -- upvalues: u172 (copy), u174 (copy), fire (ref), GameSpeed (ref)
            local v177 = u172;
            local v178 = u174;
            local v179 = v177.BodyPart and v177:BodyPart(v178);

            if v179 then
                v178 = v179;
            elseif v178 then
                local Torso = v178:FindFirstChild("Torso");

                if Torso then
                    v178 = Torso;
                elseif v178 then
                    v178 = v178:FindFirstChild("HumanoidRootPart");
                end;
            end;

            if v178 then
                local v180 = v178.Position + Vector3.new(0, 0.6, 0);
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v181 = (workspace_CurrentCamera.CFrame.Position - v180) * Vector3.new(1, 0, 1);

                    if v181.Magnitude >= 0.01 then
                        v180 = v180 + v181.Unit * 2;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v180;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
                fire("BiteRake", Attachment, {});
            end;
        end);
    end;

    GameSpeed.Delay(0.66, function() -- Line: 620
        -- upvalues: u172 (copy), u174 (copy), mapParams (ref), GameSpeed (ref), Color3_fromRGB_ret4 (ref), Attribute (copy), TweenService (ref), fire (ref), rubbleBurst (ref)
        local v182 = u172;
        local v183 = u174;
        local v184 = v182.BodyPart and v182:BodyPart(v183);

        if v184 then
            v183 = v184;
        elseif v183 then
            local Torso = v183:FindFirstChild("Torso");

            if Torso then
                v183 = Torso;
            elseif v183 then
                v183 = v183:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v185 = u174;

        if v185 then
            v185 = v185:FindFirstChild("HumanoidRootPart");
        end;

        local v186;

        if v185 then
            local Position = v185.Position;
            local X = Position.X;
            local v187 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            v186 = Vector3.new(X, v187 and v187.Position.Y or Position.Y - 3, Position.Z);
        else
            v186 = nil;
        end;

        if not (v183 and v186) then
            return;
        end;

        local Position = v183.Position;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Position;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1) + 0.5);
        local v188 = Color3_fromRGB_ret4;
        local v189 = Attribute and 1.6 or 2.4;

        if Attachment and Attachment.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v188;
            PointLight.Range = 14;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment;
            PointLight.Brightness = v189;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.35), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.35) + 0.1);
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v190;

        if workspace_CurrentCamera then
            local v191 = (workspace_CurrentCamera.CFrame.Position - v186) * Vector3.new(1, 0, 1);

            if v191.Magnitude < 0.01 then
                v190 = v186;
            else
                v190 = v186 + v191.Unit * 0.8;
            end;
        else
            v190 = v186;
        end;

        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = v190 + Vector3.new(0, 0.3, 0);
        Attachment2.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5) + 0.5);
        fire("Grit", Attachment2, {
            Scale = 1,
            Count = Attribute and 26 or 16
        });
        local workspace_CurrentCamera2 = workspace.CurrentCamera;
        local v192;

        if workspace_CurrentCamera2 then
            local v193 = (workspace_CurrentCamera2.CFrame.Position - v186) * Vector3.new(1, 0, 1);

            if v193.Magnitude < 0.01 then
                v192 = v186;
            else
                v192 = v186 + v193.Unit * 0.6;
            end;
        else
            v192 = v186;
        end;

        local v194 = Attribute and 1.15 or 0.7;
        local v195 = v192 + Vector3.new(0, 1.1 * v194, 0);
        local Attachment3 = Instance.new("Attachment");
        Attachment3.WorldPosition = v195;
        Attachment3.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment3, GameSpeed.Time(2) + 0.5);
        fire("DustBurst", Attachment3, {
            Scale = v194
        });

        if Attribute then
            local workspace_CurrentCamera3 = workspace.CurrentCamera;

            if workspace_CurrentCamera3 then
                local v196 = (workspace_CurrentCamera3.CFrame.Position - v186) * Vector3.new(1, 0, 1);

                if v196.Magnitude >= 0.01 then
                    v186 = v186 + v196.Unit * 0.6;
                end;
            end;

            rubbleBurst(v186, 4, 0.8);
        end;

        local v197 = u172;
        local v198 = Attribute and 0.85 or 0.55;
        local v199 = Attribute and 0.38 or 0.28;

        if v197.CameraShake then
            v197:CameraShake(v198, GameSpeed.Time(v199));
        end;
    end);
end;

function u1.SkillHooks.UndercoilVenomWind(p200, p201) -- Line: 636
    -- upvalues: FX (copy)
    local Head = p201:FindFirstChild("Head");

    if Head then
        p201 = Head;
    elseif p201 then
        p201 = p201:FindFirstChild("HumanoidRootPart");
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcVenomDrip");
    end;

    if Under then
        if not p201 then
            return;
        end;

        p200:PlayOnBeat(Under, p201, 0.62);
    end;
end;

function u1.SkillHooks.UndercoilVenom(u202, p203, p204, p205) -- Line: 640
    -- upvalues: FX (copy), sweepOf (copy), GameSpeed (copy), spray (copy), fire (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    local v206 = p205 == "Resumed";
    local v207 = v206 and 0.06 or 0.68;
    local v208 = v206 and 0.28 or 0.9;
    local v209;

    if p203 then
        v209 = p203:FindFirstChild("Mouth", true);
    else
        v209 = p203;
    end;

    local u210 = v209 or p203:FindFirstChild("Head");
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcVenomSpray");
    end;

    if Under and u210 then
        u202:PlayOnBeat(Under, u210, v207 or 0);
    end;

    local v211 = sweepOf(p204);

    for i, v in ipairs(v211) do
        GameSpeed.Delay(v207 + (i - 1) * 0.07, function() -- Line: 648
            -- upvalues: u202 (copy), v (copy), u210 (copy), spray (ref)
            local v212 = u202;
            local v213 = v;
            local v214 = v212.BodyPart and v212:BodyPart(v213);

            if v214 then
                v213 = v214;
            elseif v213 then
                local Torso = v213:FindFirstChild("Torso");

                if Torso then
                    v213 = Torso;
                elseif v213 then
                    v213 = v213:FindFirstChild("HumanoidRootPart");
                end;
            end;

            local v215 = u210;

            if v215 then
                if typeof(v215) ~= "Vector3" then
                    if v215:IsA("Attachment") then
                        v215 = v215.WorldPosition;
                    else
                        v215 = v215.Position;
                    end;
                end;
            else
                v215 = nil;
            end;

            if v213 and v215 then
                spray(v215, v213.Position + Vector3.new(0, 1.5, 0), 0.6);
            end;
        end);
        GameSpeed.Delay(v208 + (i - 1) * 0.05, function() -- Line: 655
            -- upvalues: u202 (copy), v (copy), fire (ref), GameSpeed (ref), Color3_fromRGB_ret (ref), TweenService (ref)
            local v216 = u202;
            local v217 = v;
            local v218 = v216.BodyPart and v216:BodyPart(v217);

            if v218 then
                v217 = v218;
            elseif v217 then
                local Torso = v217:FindFirstChild("Torso");

                if Torso then
                    v217 = Torso;
                elseif v217 then
                    v217 = v217:FindFirstChild("HumanoidRootPart");
                end;
            end;

            if v217 then
                local Position = v217.Position;
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
                fire("VenomFog", Attachment, {
                    Count = 4,
                    Scale = 1.3,
                    Spread = 180,
                    Life = 2,
                    Velocity = { 2, 5 }
                });
                local Position2 = v217.Position;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.WorldPosition = Position2;
                Attachment2.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment2, GameSpeed.Time(2) + 0.5);
                fire("VenomSpeck", Attachment2, {
                    Count = 8,
                    Spread = 180,
                    Velocity = { 4, 10 }
                });
                local Position3 = v217.Position;
                local Attachment3 = Instance.new("Attachment");
                Attachment3.WorldPosition = Position3;
                Attachment3.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment3, GameSpeed.Time(1) + 0.5);
                local v219 = Color3_fromRGB_ret;

                if Attachment3 then
                    if not Attachment3.Parent then
                        return;
                    end;

                    local PointLight = Instance.new("PointLight");
                    PointLight.Color = v219;
                    PointLight.Range = 12;
                    PointLight.Shadows = false;
                    PointLight.Parent = Attachment3;
                    PointLight.Brightness = 0.8;
                    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                        Brightness = 0
                    }):Play();
                    game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
                end;
            end;
        end);
    end;
end;

function u1.SkillHooks.UndercoilGazeWind(p220, p221) -- Line: 666
    -- upvalues: FX (copy)
    local Head = p221:FindFirstChild("Head");

    if Head then
        p221 = Head;
    elseif p221 then
        p221 = p221:FindFirstChild("HumanoidRootPart");
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcGazeCharge");
    end;

    if Under then
        if not p221 then
            return;
        end;

        p220:PlayOnBeat(Under, p221, 0.82);
    end;
end;

function u1.UnderGazeBeam(u222, u223, u224, p225, u226, u227) -- Line: 670
    -- upvalues: GameSpeed (copy), beam (copy), fire (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), mapParams (copy), runeRing (copy)
    GameSpeed.Delay(p225, function() -- Line: 671
        -- upvalues: u222 (copy), u224 (copy), u223 (copy), GameSpeed (ref), beam (ref), u226 (copy), fire (ref), Color3_fromRGB_ret2 (ref), TweenService (ref), mapParams (ref), runeRing (ref), u227 (copy)
        local v228 = u222;
        local u229 = u224;
        local v230 = v228.BodyPart and v228:BodyPart(u229);

        if v230 then
            u229 = v230;
        elseif u229 then
            local Torso = u229:FindFirstChild("Torso");

            if Torso then
                u229 = Torso;
            elseif u229 then
                u229 = u229:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v231 = u223;

        if v231 then
            if typeof(v231) ~= "Vector3" then
                if v231:IsA("Attachment") then
                    v231 = v231.WorldPosition;
                else
                    v231 = v231.Position;
                end;
            end;
        else
            v231 = nil;
        end;

        if not (u229 and v231) then
            return;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v231;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1.2) + 0.5);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Parent = u229;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(1.2));
        beam("GazeBeam", Attachment, Attachment2, 0.55, 2.6 * (u226 or 1));
        fire("GazeFlare", Attachment, {
            Scale = 1.1 * (u226 or 1)
        });
        local v232 = Color3_fromRGB_ret2;

        if Attachment and Attachment.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v232;
            PointLight.Range = 18;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment;
            PointLight.Brightness = 3;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
        end;

        GameSpeed.Delay(0.04, function() -- Line: 684
            -- upvalues: u229 (copy), fire (ref), GameSpeed (ref), Color3_fromRGB_ret2 (ref), TweenService (ref), u224 (ref), mapParams (ref), runeRing (ref), u227 (ref), u222 (ref)
            if not u229.Parent then
                return;
            end;

            local Position = u229.Position;
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v233 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                if v233.Magnitude >= 0.01 then
                    Position = Position + v233.Unit * 0.8;
                end;
            end;

            local Attachment3 = Instance.new("Attachment");
            Attachment3.WorldPosition = Position;
            Attachment3.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment3, GameSpeed.Time(1.5) + 0.5);
            fire("GazeFlare", Attachment3, {
                Scale = 1.3
            });
            local Position2 = u229.Position;
            local Attachment4 = Instance.new("Attachment");
            Attachment4.WorldPosition = Position2;
            Attachment4.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment4, GameSpeed.Time(1) + 0.5);
            local v234 = Color3_fromRGB_ret2;

            if Attachment4 and Attachment4.Parent then
                local PointLight = Instance.new("PointLight");
                PointLight.Color = v234;
                PointLight.Range = 14;
                PointLight.Shadows = false;
                PointLight.Parent = Attachment4;
                PointLight.Brightness = 2.6;
                TweenService:Create(PointLight, GameSpeed.TweenInfo(0.5), {
                    Brightness = 0
                }):Play();
                game.Debris:AddItem(PointLight, GameSpeed.Time(0.5) + 0.1);
            end;

            local v235 = u224;

            if v235 then
                v235 = v235:FindFirstChild("HumanoidRootPart");
            end;

            local v236;

            if v235 then
                local Position3 = v235.Position;
                local X = Position3.X;
                local v237 = workspace:Raycast(Position3 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                v236 = Vector3.new(X, v237 and v237.Position.Y or Position3.Y - 3, Position3.Z);
            else
                v236 = nil;
            end;

            if v236 then
                runeRing(v236, u227 or 11, 1.7, Color3_fromRGB_ret2);
            end;

            local v238 = u222;

            if v238.CameraShake then
                v238:CameraShake(0.35, GameSpeed.Time(0.2));
            end;
        end);
    end);
end;

function u1.SkillHooks.UndercoilGaze(p239, p240, p241, p242) -- Line: 699
    -- upvalues: FX (copy)
    local v243 = p242 == "Resumed" and 0.06 or 0.86;
    local v244;

    if p240 then
        v244 = p240:FindFirstChild("AimEyes", true);
    else
        v244 = p240;
    end;

    local v245 = v244 or p240:FindFirstChild("Head");
    local Head = p240:FindFirstChild("Head");

    if Head then
        p240 = Head;
    elseif p240 then
        p240 = p240:FindFirstChild("HumanoidRootPart");
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcGazeBeam");
    end;

    if Under and p240 then
        p239:PlayOnBeat(Under, p240, v243 or 0);
    end;

    p239:UnderGazeBeam(v245, p241, v243, 1.2);
end;

function u1.SkillHooks.UndercoilCoil(p246, u247) -- Line: 706
    -- upvalues: FX (copy), GameSpeed (copy), mapParams (copy), fire (copy)
    local v248;

    if u247 then
        v248 = u247:FindFirstChild("Front6", true);
    else
        v248 = u247;
    end;

    if not v248 then
        if u247 then
            v248 = u247:FindFirstChild("HumanoidRootPart");
        else
            v248 = u247;
        end;
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcCoilDrag");
    end;

    if Under and v248 then
        p246:PlayOnBeat(Under, v248, 0.1);
    end;

    for _, v in ipairs({ "Front3", "Front5", "Front7", "Front9" }) do
        GameSpeed.Delay(0.2 + math.random() * 0.5, function() -- Line: 709
            -- upvalues: u247 (copy), v (copy), mapParams (ref), GameSpeed (ref), fire (ref)
            local v249 = u247;
            local v250 = v;

            if v249 then
                v249 = v249:FindFirstChild(v250, true);
            end;

            if v249 then
                if v249 then
                    if typeof(v249) ~= "Vector3" then
                        if v249:IsA("Attachment") then
                            v249 = v249.WorldPosition;
                        else
                            v249 = v249.Position;
                        end;
                    end;
                else
                    v249 = nil;
                end;

                local X = v249.X;
                local v251 = workspace:Raycast(v249 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                local v252 = Vector3.new(X, v251 and v251.Position.Y or v249.Y - 3, v249.Z) + Vector3.new(0, 0.605, 0);
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v252;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
                fire("DustBurst", Attachment, {
                    Scale = 0.55
                });
            end;
        end);
    end;
end;

function u1.SkillHooks.UndercoilConstrict(u253, u254) -- Line: 719
    -- upvalues: FX (copy), GameSpeed (copy), mapParams (copy), fire (copy), rubbleBurst (copy), Color3_fromRGB_ret3 (copy), TweenService (copy), heroes (copy), dustRing (copy)
    local v255 = u254:FindFirstChild("Live_Fang") and not u254:GetAttribute("OnCrown") and 0.82 or 0.72;
    local v256;

    if u254 then
        v256 = u254:FindFirstChild("Front6", true);
    else
        v256 = u254;
    end;

    if not v256 then
        if u254 then
            v256 = u254:FindFirstChild("HumanoidRootPart");
        else
            v256 = u254;
        end;
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcConstrict");
    end;

    if Under and v256 then
        u253:PlayOnBeat(Under, v256, v255 or 0);
    end;

    GameSpeed.Delay(v255, function() -- Line: 722
        -- upvalues: u253 (copy), GameSpeed (ref), u254 (copy), mapParams (ref), fire (ref), rubbleBurst (ref), Color3_fromRGB_ret3 (ref), TweenService (ref), heroes (ref), dustRing (ref)
        local v257 = u253;

        if v257.CameraShake then
            v257:CameraShake(1.05, GameSpeed.Time(0.55));
        end;

        for _, v in ipairs({ "Front3", "Front5", "Front7", "Front9" }) do
            local v258 = u254;

            if v258 then
                v258 = v258:FindFirstChild(v, true);
            end;

            if v258 then
                if v258 then
                    if typeof(v258) ~= "Vector3" then
                        if v258:IsA("Attachment") then
                            v258 = v258.WorldPosition;
                        else
                            v258 = v258.Position;
                        end;
                    end;
                else
                    v258 = nil;
                end;

                local X = v258.X;
                local v259 = workspace:Raycast(v258 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                local Vector3_new_ret = Vector3.new(X, v259 and v259.Position.Y or v258.Y - 3, v258.Z);
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Vector3_new_ret + Vector3.new(0, 1.21, 0);
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
                fire("DustBurst", Attachment, {
                    Scale = 1.1
                });
                rubbleBurst(Vector3_new_ret, 6, 0.9);
            end;
        end;

        local v260 = u254;

        if v260 then
            v260 = v260:FindFirstChild("AimCoil", true);
        end;

        if v260 then
            if v260 then
                if typeof(v260) ~= "Vector3" then
                    if v260:IsA("Attachment") then
                        v260 = v260.WorldPosition;
                    else
                        v260 = v260.Position;
                    end;
                end;
            else
                v260 = nil;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v260;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1) + 0.5);
            local v261 = Color3_fromRGB_ret3;

            if Attachment and Attachment.Parent then
                local PointLight = Instance.new("PointLight");
                PointLight.Color = v261;
                PointLight.Range = 26;
                PointLight.Shadows = false;
                PointLight.Parent = Attachment;
                PointLight.Brightness = 2.2;
                TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                    Brightness = 0
                }):Play();
                game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
            end;
        end;

        for _, v in ipairs((heroes())) do
            local v262;

            if v then
                v262 = v:FindFirstChild("HumanoidRootPart");
            else
                v262 = v;
            end;

            local u263;

            if v262 then
                local Position = v262.Position;
                local X = Position.X;
                local v264 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                u263 = Vector3.new(X, v264 and v264.Position.Y or Position.Y - 3, Position.Z);
            else
                u263 = nil;
            end;

            if u263 then
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = u263 + Vector3.new(0, 0.08, 0);
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
                fire("Cracks", Attachment, {
                    Scale = 1.5
                });
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local v265;

                if workspace_CurrentCamera then
                    local v266 = (workspace_CurrentCamera.CFrame.Position - u263) * Vector3.new(1, 0, 1);

                    if v266.Magnitude < 0.01 then
                        v265 = u263;
                    else
                        v265 = u263 + v266.Unit * 0.6;
                    end;
                else
                    v265 = u263;
                end;

                dustRing(v265, 1.7);
                local workspace_CurrentCamera2 = workspace.CurrentCamera;
                local v267;

                if workspace_CurrentCamera2 then
                    local v268 = (workspace_CurrentCamera2.CFrame.Position - u263) * Vector3.new(1, 0, 1);

                    if v268.Magnitude < 0.01 then
                        v267 = u263;
                    else
                        v267 = u263 + v268.Unit * -3;
                    end;
                else
                    v267 = u263;
                end;

                local Attachment2 = Instance.new("Attachment");
                Attachment2.WorldPosition = v267 + Vector3.new(0, 2.09, 0);
                Attachment2.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment2, GameSpeed.Time(2) + 0.5);
                fire("DustBurst", Attachment2, {
                    Scale = 1.9
                });
                GameSpeed.Delay(0.03, function() -- Line: 743
                    -- upvalues: u263 (copy), GameSpeed (ref), fire (ref)
                    local v269 = u263;
                    local workspace_CurrentCamera3 = workspace.CurrentCamera;

                    if workspace_CurrentCamera3 then
                        local v270 = (workspace_CurrentCamera3.CFrame.Position - v269) * Vector3.new(1, 0, 1);

                        if v270.Magnitude >= 0.01 then
                            v269 = v269 + v270.Unit * 0.8;
                        end;
                    end;

                    local Attachment3 = Instance.new("Attachment");
                    Attachment3.WorldPosition = v269 + Vector3.new(0, 1.54, 0);
                    Attachment3.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment3, GameSpeed.Time(2) + 0.5);
                    fire("DustBurst", Attachment3, {
                        Scale = 1.4
                    });
                end);
                rubbleBurst(u263, 12, 1);
                local Attachment3 = Instance.new("Attachment");
                Attachment3.WorldPosition = u263 + Vector3.new(0, 0.3, 0);
                Attachment3.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment3, GameSpeed.Time(1.5) + 0.5);
                fire("Grit", Attachment3, {
                    Scale = 1,
                    Count = 16
                });
                local Attachment4 = Instance.new("Attachment");
                Attachment4.WorldPosition = u263 + Vector3.new(0, 3, 0);
                Attachment4.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment4, GameSpeed.Time(1) + 0.5);
                local v271 = Color3_fromRGB_ret3;

                if Attachment4 then
                    if Attachment4.Parent then
                        local PointLight = Instance.new("PointLight");
                        PointLight.Color = v271;
                        PointLight.Range = 18;
                        PointLight.Shadows = false;
                        PointLight.Parent = Attachment4;
                        PointLight.Brightness = 1.6;
                        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                            Brightness = 0
                        }):Play();
                        game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
                    end;
                end;
            end;
        end;
    end);
end;

function u1.SkillHooks.UndercoilQuillWind(u272, u273) -- Line: 754
    -- upvalues: FX (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret8 (copy), TweenService (copy)
    local v274;

    if u273 then
        v274 = u273:FindFirstChild("Tail13", true);
    else
        v274 = u273;
    end;

    if not v274 then
        if u273 then
            v274 = u273:FindFirstChild("HumanoidRootPart");
        else
            v274 = u273;
        end;
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcQuillRise");
    end;

    if Under and v274 then
        u272:PlayOnBeat(Under, v274, 0.1);
    end;

    GameSpeed.Delay(0.95, function() -- Line: 757
        -- upvalues: u273 (copy), GameSpeed (ref), fire (ref), Color3_fromRGB_ret8 (ref), TweenService (ref), u272 (copy)
        local v275 = u273;

        if v275 then
            v275 = v275:FindFirstChild("Tail13", true);
        end;

        if v275 then
            if v275 then
                if typeof(v275) ~= "Vector3" then
                    if v275:IsA("Attachment") then
                        v275 = v275.WorldPosition;
                    else
                        v275 = v275.Position;
                    end;
                end;
            else
                v275 = nil;
            end;
        end;

        if not v275 then
            return;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v275;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
        fire("BoneChips", Attachment, {
            Count = 12,
            Spread = 180,
            Scale = 0.8,
            Velocity = { 6, 14 }
        });
        local v276 = Color3_fromRGB_ret8;

        if Attachment and Attachment.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v276;
            PointLight.Range = 16;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment;
            PointLight.Brightness = 2.2;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.5), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.5) + 0.1);
        end;

        local v277 = u272;

        if v277.CameraShake then
            v277:CameraShake(0.25, GameSpeed.Time(0.18));
        end;
    end);
end;

function u1.SkillHooks.UndercoilQuill(u278, u279) -- Line: 769
    -- upvalues: heroes (copy), FX (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret8 (copy), TweenService (copy), mapParams (copy), flyQuill (copy), Color3_fromRGB_ret4 (copy), RunService (copy)
    local u280 = {};

    for _, v in ipairs((heroes())) do
        if v:GetAttribute("QuillMarked") then
            table.insert(u280, v);
        end;
    end;

    local v281;

    if u279 then
        v281 = u279:FindFirstChild("Tail13", true);
    else
        v281 = u279;
    end;

    if not v281 then
        if u279 then
            v281 = u279:FindFirstChild("HumanoidRootPart");
        else
            v281 = u279;
        end;
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcQuillFling");
    end;

    if Under and v281 then
        u278:PlayOnBeat(Under, v281, 0.54);
    end;

    GameSpeed.Delay(0.54, function() -- Line: 777
        -- upvalues: u279 (copy), GameSpeed (ref), fire (ref), Color3_fromRGB_ret8 (ref), TweenService (ref), u278 (copy), u280 (copy), mapParams (ref), flyQuill (ref), Color3_fromRGB_ret4 (ref), FX (ref), RunService (ref)
        local u282 = u279;

        if u282 then
            u282 = u282:FindFirstChild("Tail13", true);
        end;

        if u282 then
            if u282 then
                if typeof(u282) ~= "Vector3" then
                    if u282:IsA("Attachment") then
                        u282 = u282.WorldPosition;
                    else
                        u282 = u282.Position;
                    end;
                end;
            else
                u282 = nil;
            end;
        end;

        if not u282 then
            return;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = u282;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
        fire("BoneChips", Attachment, {
            Count = 18,
            Spread = 70,
            Velocity = { 14, 26 }
        });
        local v283 = Color3_fromRGB_ret8;

        if Attachment and Attachment.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v283;
            PointLight.Range = 20;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment;
            PointLight.Brightness = 3;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.4), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.4) + 0.1);
        end;

        local v284 = u278;

        if v284.CameraShake then
            v284:CameraShake(0.4, GameSpeed.Time(0.22));
        end;

        for i, v in ipairs(u280) do
            local v285 = u278;
            local v286 = v285.BodyPart and v285:BodyPart(v);

            if not v286 then
                if v then
                    v286 = v:FindFirstChild("Torso");

                    if not v286 then
                        if v then
                            v286 = v:FindFirstChild("HumanoidRootPart");
                        else
                            v286 = v;
                        end;
                    end;
                else
                    v286 = v;
                end;
            end;

            local v287;

            if v then
                v287 = v:FindFirstChild("HumanoidRootPart");
            else
                v287 = v;
            end;

            local v288;

            if v287 then
                local Position = v287.Position;
                local X = Position.X;
                local v289 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                v288 = Vector3.new(X, v289 and v289.Position.Y or Position.Y - 3, Position.Z);
            else
                v288 = nil;
            end;

            if v286 and v288 then
                local v290 = i;

                for i2 = 1, 4 do
                    local u291 = (v290 - 1) * 0.03 + (i2 - 1) * 0.025;
                    local u292 = i2 <= 2;
                    local v293 = math.random() * 3.141592653589793 * 2;
                    local u294, v295, v296;

                    if u292 then
                        local Position = v286.Position;
                        local v297 = (math.random() - 0.5) * 0.8;
                        local v298 = (math.random() - 0.3) * 0.9;
                        local v299 = (math.random() - 0.5) * 0.8;
                        u294 = Position + Vector3.new(v297, v298, v299);

                        if not u294 then
                            v295 = math.cos(v293) * (1.6 + math.random() * 1.4);
                            v296 = math.sin(v293) * (1.6 + math.random() * 1.4);
                            u294 = v288 + Vector3.new(v295, 0.6, v296);
                        end;
                    else
                        v295 = math.cos(v293) * (1.6 + math.random() * 1.4);
                        v296 = math.sin(v293) * (1.6 + math.random() * 1.4);
                        u294 = v288 + Vector3.new(v295, 0.6, v296);
                    end;

                    GameSpeed.Delay(u291, function() -- Line: 795
                        -- upvalues: flyQuill (ref), u282 (copy), u294 (copy), u291 (copy), u292 (copy), GameSpeed (ref), fire (ref), i2 (copy), Color3_fromRGB_ret4 (ref), TweenService (ref), u278 (ref), FX (ref), mapParams (ref), RunService (ref)
                        flyQuill(u282 + Vector3.new(0, 0.6, 0), u294, 0.32 - u291 * 0.5, function(u300) -- Line: 796
                            -- upvalues: u292 (ref), u294 (ref), GameSpeed (ref), fire (ref), i2 (ref), Color3_fromRGB_ret4 (ref), TweenService (ref), u278 (ref), FX (ref), mapParams (ref), RunService (ref)
                            if u292 then
                                local Attachment2 = Instance.new("Attachment");
                                Attachment2.WorldPosition = u294;
                                Attachment2.Parent = workspace.Terrain;
                                game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5) + 0.5);
                                fire("BoneChips", Attachment2, {
                                    Count = 8,
                                    Spread = 180,
                                    Velocity = { 6, 14 }
                                });

                                if i2 == 1 then
                                    local v301 = Color3_fromRGB_ret4;

                                    if Attachment2 and Attachment2.Parent then
                                        local PointLight = Instance.new("PointLight");
                                        PointLight.Color = v301;
                                        PointLight.Range = 12;
                                        PointLight.Shadows = false;
                                        PointLight.Parent = Attachment2;
                                        PointLight.Brightness = 1.6;
                                        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.35), {
                                            Brightness = 0
                                        }):Play();
                                        game.Debris:AddItem(PointLight, GameSpeed.Time(0.35) + 0.1);
                                    end;

                                    local v302 = u294;
                                    local workspace_CurrentCamera = workspace.CurrentCamera;

                                    if workspace_CurrentCamera then
                                        local v303 = (workspace_CurrentCamera.CFrame.Position - v302) * Vector3.new(1, 0, 1);

                                        if v303.Magnitude >= 0.01 then
                                            v302 = v302 + v303.Unit * 1.2;
                                        end;
                                    end;

                                    local Attachment3 = Instance.new("Attachment");
                                    Attachment3.WorldPosition = v302;
                                    Attachment3.Parent = workspace.Terrain;
                                    game.Debris:AddItem(Attachment3, GameSpeed.Time(1.2) + 0.5);
                                    fire("BiteRake", Attachment3, {
                                        Scale = 0.7
                                    });
                                    local v304 = u278;
                                    local Under2 = FX:FindFirstChild("Under");

                                    if Under2 then
                                        Under2 = Under2:FindFirstChild("Sounds");
                                    end;

                                    if Under2 then
                                        Under2 = Under2:FindFirstChild("UcQuillHit");
                                    end;

                                    if Under2 and Attachment2 then
                                        v304:PlayOnBeat(Under2, Attachment2, 0);
                                    end;
                                end;

                                u300:Destroy();

                                return;
                            end;

                            local X = u294.X;
                            local v305 = u294;
                            local v306 = workspace:Raycast(v305 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                            local Vector3_new_ret = Vector3.new(X, v306 and v306.Position.Y or v305.Y - 3, u294.Z);
                            local Attachment2 = Instance.new("Attachment");
                            Attachment2.WorldPosition = Vector3_new_ret + Vector3.new(0, 0.3, 0);
                            Attachment2.Parent = workspace.Terrain;
                            game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5) + 0.5);
                            fire("Grit", Attachment2, {
                                Scale = 0.6,
                                Count = 6
                            });
                            local Attachment3 = Instance.new("Attachment");
                            Attachment3.WorldPosition = Vector3_new_ret + Vector3.new(0, 0.385, 0);
                            Attachment3.Parent = workspace.Terrain;
                            game.Debris:AddItem(Attachment3, GameSpeed.Time(2) + 0.5);
                            fire("DustBurst", Attachment3, {
                                Scale = 0.35
                            });
                            local Pivot = u300:GetPivot();
                            local v307 = u300:GetAttribute("Length") or 3.7;
                            u300:PivotTo(Pivot + Pivot.LookVector * v307 * 0.35);
                            GameSpeed.Delay(1.4, function() -- Line: 525
                                -- upvalues: u300 (copy), GameSpeed (ref), RunService (ref)
                                if not u300.Parent then
                                    return;
                                end;

                                local Pivot2 = u300:GetPivot();
                                local v308 = (u300:GetAttribute("Length") or 3.7) * 0.8;
                                local os_clock_ret = os.clock();
                                local v309 = GameSpeed.Time(0.45);

                                while u300.Parent and os.clock() - os_clock_ret < v309 do
                                    local v310 = (os.clock() - os_clock_ret) / v309;
                                    u300:PivotTo(Pivot2 + Pivot2.LookVector * v308 * v310 * v310);

                                    for _, child in ipairs(u300:GetChildren()) do
                                        if child:IsA("BasePart") then
                                            child.Transparency = v310;
                                        end;
                                    end;

                                    RunService.RenderStepped:Wait();
                                end;

                                u300:Destroy();
                            end);
                        end);
                    end);
                    local _ = i2;
                end;
            end;
        end;
    end);
end;

function u1.SkillHooks.UndercoilDevourWind(p311, p312) -- Line: 823
    -- upvalues: FX (copy)
    local v313;

    if p312 then
        v313 = p312:FindFirstChild("Neck3", true);
    else
        v313 = p312;
    end;

    if v313 then
        p312 = v313;
    elseif p312 then
        p312 = p312:FindFirstChild("HumanoidRootPart");
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcThroatSwell");
    end;

    if Under then
        if not p312 then
            return;
        end;

        p311:PlayOnBeat(Under, p312, 1.1);
    end;
end;

function u1.SkillHooks.UndercoilDevour(u314, p315) -- Line: 827
    -- upvalues: FX (copy), GameSpeed (copy), heroes (copy), fire (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    local Head = p315:FindFirstChild("Head");

    if Head then
        p315 = Head;
    elseif p315 then
        p315 = p315:FindFirstChild("HumanoidRootPart");
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcDevour");
    end;

    if Under and p315 then
        u314:PlayOnBeat(Under, p315, 0.72);
    end;

    GameSpeed.Delay(0.48, function() -- Line: 830
        -- upvalues: heroes (ref), u314 (copy), fire (ref), GameSpeed (ref)
        local v316 = heroes();
        local v317 = Vector3.new(0, 0, 0);

        for _, v in ipairs(v316) do
            local v318 = u314;
            local v319 = v318.BodyPart and v318:BodyPart(v);

            if not v319 then
                if v then
                    v319 = v:FindFirstChild("Torso");

                    if not v319 then
                        if v then
                            v319 = v:FindFirstChild("HumanoidRootPart");
                        else
                            v319 = v;
                        end;
                    end;
                else
                    v319 = v;
                end;
            end;

            if v319 then
                v317 = v317 + v319.Position;
            end;
        end;

        if #v316 > 0 then
            local v320 = v317 / #v316 + Vector3.new(0, 1, 0);
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v321 = (workspace_CurrentCamera.CFrame.Position - v320) * Vector3.new(1, 0, 1);

                if v321.Magnitude >= 0.01 then
                    v320 = v320 + v321.Unit * 3;
                end;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v320;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
            fire("BiteRake", Attachment, {
                Scale = 1.9
            });
        end;
    end);
    GameSpeed.Delay(0.72, function() -- Line: 843
        -- upvalues: u314 (copy), GameSpeed (ref), heroes (ref), fire (ref), Color3_fromRGB_ret (ref), TweenService (ref)
        local v322 = u314;

        if v322.CameraShake then
            v322:CameraShake(0.9, GameSpeed.Time(0.4));
        end;

        for _, v in ipairs((heroes())) do
            local v323 = u314;
            local v324 = v323.BodyPart and v323:BodyPart(v);

            if not v324 then
                if v then
                    v324 = v:FindFirstChild("Torso");

                    if not v324 then
                        if v then
                            v324 = v:FindFirstChild("HumanoidRootPart");
                        else
                            v324 = v;
                        end;
                    end;
                else
                    v324 = v;
                end;
            end;

            if v324 then
                local Position = v324.Position;
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v325 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                    if v325.Magnitude >= 0.01 then
                        Position = Position + v325.Unit * 1;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
                fire("SlimeSplash", Attachment, {});
                local Position2 = v324.Position;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.WorldPosition = Position2;
                Attachment2.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment2, GameSpeed.Time(1) + 0.5);
                local v326 = Color3_fromRGB_ret;

                if Attachment2 then
                    if Attachment2.Parent then
                        local PointLight = Instance.new("PointLight");
                        PointLight.Color = v326;
                        PointLight.Range = 14;
                        PointLight.Shadows = false;
                        PointLight.Parent = Attachment2;
                        PointLight.Brightness = 2;
                        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.5), {
                            Brightness = 0
                        }):Play();
                        game.Debris:AddItem(PointLight, GameSpeed.Time(0.5) + 0.1);
                    end;
                end;
            end;
        end;
    end);
end;

function u1.SkillHooks.UndercoilVoice(u327, u328, p329, p330) -- Line: 855
    -- upvalues: FX (copy), GameSpeed (copy), mapParams (copy), fire (copy), rubbleBurst (copy), dustRing (copy), Color3_fromRGB_ret3 (copy), TweenService (copy)
    local Head = u328:FindFirstChild("Head");

    if not Head then
        if u328 then
            Head = u328:FindFirstChild("HumanoidRootPart");
        else
            Head = u328;
        end;
    end;

    if p330 == "Hurt" then
        if u328:GetAttribute("Swallowed") then
            return;
        end;

        local Under = FX:FindFirstChild("Under");

        if Under then
            Under = Under:FindFirstChild("Sounds");
        end;

        if Under then
            Under = Under:FindFirstChild("UcHurt");
        end;

        if Under then
            if not Head then
                return;
            end;

            u327:PlayOnBeat(Under, Head, 0);
        end;
    elseif p330 == "Death" then
        local Under = FX:FindFirstChild("Under");

        if Under then
            Under = Under:FindFirstChild("Sounds");
        end;

        if Under then
            Under = Under:FindFirstChild("UcDeath");
        end;

        if Under and Head then
            u327:PlayOnBeat(Under, Head, 0);
        end;

        for i, v in ipairs({ "Neck9", "Neck7", "Neck5", "Neck3", "Neck1", "Front8", "Front5", "Front2" }) do
            GameSpeed.Delay(0.9 + i * 0.16, function() -- Line: 866
                -- upvalues: u328 (copy), v (copy), mapParams (ref), GameSpeed (ref), fire (ref), rubbleBurst (ref)
                local v331 = u328;
                local v332 = v;

                if v331 then
                    v331 = v331:FindFirstChild(v332, true);
                end;

                if v331 then
                    if v331 then
                        if typeof(v331) ~= "Vector3" then
                            if v331:IsA("Attachment") then
                                v331 = v331.WorldPosition;
                            else
                                v331 = v331.Position;
                            end;
                        end;
                    else
                        v331 = nil;
                    end;

                    local X = v331.X;
                    local v333 = workspace:Raycast(v331 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                    local Vector3_new_ret = Vector3.new(X, v333 and v333.Position.Y or v331.Y - 3, v331.Z);
                    local Attachment = Instance.new("Attachment");
                    Attachment.WorldPosition = Vector3_new_ret + Vector3.new(0, 1.32, 0);
                    Attachment.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
                    fire("DustBurst", Attachment, {
                        Scale = 1.2
                    });
                    rubbleBurst(Vector3_new_ret, 5, 0.9);
                end;
            end);
        end;

        GameSpeed.Delay(2.2, function() -- Line: 876
            -- upvalues: u328 (copy), mapParams (ref), u327 (copy), GameSpeed (ref), fire (ref), dustRing (ref), rubbleBurst (ref), Color3_fromRGB_ret3 (ref), TweenService (ref)
            local Head2 = u328:FindFirstChild("Head");

            if not Head2 then
                return;
            end;

            local Position = Head2.Position;
            local X = Position.X;
            local v334 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            local Vector3_new_ret = Vector3.new(X, v334 and v334.Position.Y or Position.Y - 3, Position.Z);
            local v335 = u327;

            if v335.CameraShake then
                v335:CameraShake(1.2, GameSpeed.Time(0.9));
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Vector3_new_ret + Vector3.new(0, 0.08, 0);
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
            fire("Cracks", Attachment, {
                Scale = 1.6
            });
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v336;

            if workspace_CurrentCamera then
                local v337 = (workspace_CurrentCamera.CFrame.Position - Vector3_new_ret) * Vector3.new(1, 0, 1);

                if v337.Magnitude < 0.01 then
                    v336 = Vector3_new_ret;
                else
                    v336 = Vector3_new_ret + v337.Unit * 1;
                end;
            else
                v336 = Vector3_new_ret;
            end;

            dustRing(v336, 2);
            local workspace_CurrentCamera2 = workspace.CurrentCamera;
            local v338;

            if workspace_CurrentCamera2 then
                local v339 = (workspace_CurrentCamera2.CFrame.Position - Vector3_new_ret) * Vector3.new(1, 0, 1);

                if v339.Magnitude < 0.01 then
                    v338 = Vector3_new_ret;
                else
                    v338 = Vector3_new_ret + v339.Unit * 1.5;
                end;
            else
                v338 = Vector3_new_ret;
            end;

            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = v338 + Vector3.new(0, 2.2, 0);
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(2) + 0.5);
            fire("DustBurst", Attachment2, {
                Scale = 2
            });
            rubbleBurst(Vector3_new_ret, 14, 1.1);
            local Attachment3 = Instance.new("Attachment");
            Attachment3.WorldPosition = Vector3_new_ret + Vector3.new(0, 3, 0);
            Attachment3.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment3, GameSpeed.Time(1) + 0.5);
            local v340 = Color3_fromRGB_ret3;

            if Attachment3 then
                if not Attachment3.Parent then
                    return;
                end;

                local PointLight = Instance.new("PointLight");
                PointLight.Color = v340;
                PointLight.Range = 30;
                PointLight.Shadows = false;
                PointLight.Parent = Attachment3;
                PointLight.Brightness = 1.6;
                TweenService:Create(PointLight, GameSpeed.TweenInfo(0.9), {
                    Brightness = 0
                }):Play();
                game.Debris:AddItem(PointLight, GameSpeed.Time(0.9) + 0.1);
            end;
        end);
    end;
end;

function u1.SkillHooks.VaelHexBolt(u341, p342, u343) -- Line: 893
    -- upvalues: FX (copy), point (copy), fire (copy), light (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), TweenService (copy), mapParams (copy), runeRing (copy)
    local u344;

    if p342 then
        u344 = p342:FindFirstChild("RightGripAttachment", true);
    else
        u344 = p342;
    end;

    if not u344 then
        if p342 then
            u344 = p342:FindFirstChild("Right Arm", true);
        else
            u344 = p342;
        end;

        if not u344 then
            if p342 then
                u344 = p342:FindFirstChild("HumanoidRootPart");
            else
                u344 = p342;
            end;
        end;
    end;

    local v345;

    if p342 then
        v345 = p342:FindFirstChild("Right Arm", true);
    else
        v345 = p342;
    end;

    if v345 then
        p342 = v345;
    elseif p342 then
        p342 = p342:FindFirstChild("HumanoidRootPart");
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("VaelBoltCast");
    end;

    if Under and p342 then
        u341:PlayOnBeat(Under, p342, 0.6);
    end;

    local v346;

    if u343 then
        v346 = u343:FindFirstChild("HumanoidRootPart");
    else
        v346 = u343;
    end;

    local Under2 = FX:FindFirstChild("Under");

    if Under2 then
        Under2 = Under2:FindFirstChild("Sounds");
    end;

    if Under2 then
        Under2 = Under2:FindFirstChild("VaelBoltImpact");
    end;

    if Under2 and v346 then
        u341:PlayOnBeat(Under2, v346, 0.95);
    end;

    if u344 then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v347;

        if u344 then
            if typeof(u344) == "Vector3" then
                v347 = u344;
            elseif u344:IsA("Attachment") then
                v347 = u344.WorldPosition;
            else
                v347 = u344.Position;
            end;
        else
            v347 = nil;
        end;

        if workspace_CurrentCamera then
            workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
        end;

        local v348 = point(v347, 1.2, workspace_CurrentCamera);
        fire("RuneRing", v348, {
            Scale = 0.3,
            Life = 0.75,
            Direction = Enum.NormalId.Front
        });
        light(v348, Color3_fromRGB_ret, 2.2, 12, 0.3, 0.55);
    end;

    GameSpeed.Delay(0.6, function() -- Line: 905
        -- upvalues: u344 (copy), u341 (copy), u343 (copy), fire (ref), Color3_fromRGB_ret (ref), TweenService (ref), GameSpeed (ref), mapParams (ref), runeRing (ref)
        local v349 = u344;

        if v349 then
            if typeof(v349) ~= "Vector3" then
                if v349:IsA("Attachment") then
                    v349 = v349.WorldPosition;
                else
                    v349 = v349.Position;
                end;
            end;
        else
            v349 = nil;
        end;

        local v350 = u341;
        local u351 = u343;
        local v352 = v350.BodyPart and v350:BodyPart(u351);

        if v352 then
            u351 = v352;
        elseif u351 then
            local Torso = u351:FindFirstChild("Torso");

            if Torso then
                u351 = Torso;
            elseif u351 then
                u351 = u351:FindFirstChild("HumanoidRootPart");
            end;
        end;

        if not (v349 and u351) then
            return;
        end;

        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = CFrame.new(v349);
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace.Terrain;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;
        fire("HexOrb", Attachment, {
            Rate = 34,
            For = 0.39999999999999997,
            Locked = true
        });
        fire("HexTrail", Attachment, {
            Rate = 90,
            For = 0.37
        });
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret;
        PointLight.Brightness = 2.4;
        PointLight.Range = 12;
        PointLight.Shadows = false;
        PointLight.Parent = Part;
        local v353 = TweenService:Create(Part, GameSpeed.TweenInfo(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            CFrame = CFrame.new(u351.Position)
        });
        v353:Play();
        game.Debris:AddItem(Part, GameSpeed.Time(0.35) + 0.8);
        v353.Completed:Connect(function() -- Line: 933
            -- upvalues: PointLight (copy), u351 (copy), GameSpeed (ref), fire (ref), Color3_fromRGB_ret (ref), TweenService (ref), u343 (ref), mapParams (ref), runeRing (ref), u341 (ref)
            PointLight:Destroy();

            if not u351.Parent then
                return;
            end;

            local Position = u351.Position;
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v354 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                if v354.Magnitude >= 0.01 then
                    Position = Position + v354.Unit * 0.8;
                end;
            end;

            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = Position;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5) + 0.5);
            local Position2 = u351.Position;
            local workspace_CurrentCamera2 = workspace.CurrentCamera;

            if workspace_CurrentCamera2 then
                local v355 = (workspace_CurrentCamera2.CFrame.Position - Position2) * Vector3.new(1, 0, 1);

                if v355.Magnitude >= 0.01 then
                    Position2 = Position2 + v355.Unit * 0.3;
                end;
            end;

            local Attachment3 = Instance.new("Attachment");
            Attachment3.WorldPosition = Position2;
            Attachment3.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment3, GameSpeed.Time(2) + 0.5);
            fire("HexSmoke", Attachment3, {});
            fire("HexBurst", Attachment2, {
                Scale = 1.15
            });
            fire("GazeFlare", Attachment2, {
                Scale = 0.9
            });
            fire("RuneShards", Attachment2, {
                Count = 16
            });
            local v356 = Color3_fromRGB_ret;

            if Attachment2 and Attachment2.Parent then
                local PointLight2 = Instance.new("PointLight");
                PointLight2.Color = v356;
                PointLight2.Range = 20;
                PointLight2.Shadows = false;
                PointLight2.Parent = Attachment2;
                PointLight2.Brightness = 3.4;
                TweenService:Create(PointLight2, GameSpeed.TweenInfo(0.6), {
                    Brightness = 0
                }):Play();
                game.Debris:AddItem(PointLight2, GameSpeed.Time(0.6) + 0.1);
            end;

            local v357 = u343;

            if v357 then
                v357 = v357:FindFirstChild("HumanoidRootPart");
            end;

            local v358;

            if v357 then
                local Position3 = v357.Position;
                local X = Position3.X;
                local v359 = workspace:Raycast(Position3 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                v358 = Vector3.new(X, v359 and v359.Position.Y or Position3.Y - 3, Position3.Z);
            else
                v358 = nil;
            end;

            if v358 then
                runeRing(v358, 6, 0.9, Color3_fromRGB_ret);
            end;

            local v360 = u341;

            if v360.CameraShake then
                v360:CameraShake(0.5, GameSpeed.Time(0.25));
            end;
        end);
    end);
end;

function u1.SkillHooks.VaelVenom(u361, p362, p363) -- Line: 954
    -- upvalues: FX (copy), light (copy), Color3_fromRGB_ret (copy), sweepOf (copy), GameSpeed (copy), spray (copy), fire (copy), TweenService (copy)
    local u364;

    if p362 then
        u364 = p362:FindFirstChild("RightGripAttachment", true);
    else
        u364 = p362;
    end;

    if not u364 then
        if p362 then
            u364 = p362:FindFirstChild("Right Arm", true);
        else
            u364 = p362;
        end;

        if not u364 then
            if p362 then
                u364 = p362:FindFirstChild("HumanoidRootPart");
            else
                u364 = p362;
            end;
        end;
    end;

    local v365;

    if p362 then
        v365 = p362:FindFirstChild("Right Arm", true);
    else
        v365 = p362;
    end;

    if v365 then
        p362 = v365;
    elseif p362 then
        p362 = p362:FindFirstChild("HumanoidRootPart");
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcVenomSpray");
    end;

    if Under and p362 then
        u361:PlayOnBeat(Under, p362, 0.57);
    end;

    if u364 and u364:IsA("Attachment") then
        light(u364, Color3_fromRGB_ret, 1.8, 10, 0.3, 0.4);
    end;

    for i, v in ipairs((sweepOf(p363))) do
        GameSpeed.Delay(0.57 + (i - 1) * 0.07, function() -- Line: 962
            -- upvalues: u361 (copy), v (copy), u364 (copy), spray (ref)
            local v366 = u361;
            local v367 = v;
            local v368 = v366.BodyPart and v366:BodyPart(v367);

            if v368 then
                v367 = v368;
            elseif v367 then
                local Torso = v367:FindFirstChild("Torso");

                if Torso then
                    v367 = Torso;
                elseif v367 then
                    v367 = v367:FindFirstChild("HumanoidRootPart");
                end;
            end;

            local v369 = u364;

            if v369 then
                if typeof(v369) ~= "Vector3" then
                    if v369:IsA("Attachment") then
                        v369 = v369.WorldPosition;
                    else
                        v369 = v369.Position;
                    end;
                end;
            else
                v369 = nil;
            end;

            if v367 and v369 then
                spray(v369, v367.Position + Vector3.new(0, 1.5, 0), 0.6);
            end;
        end);
        GameSpeed.Delay(0.82 + (i - 1) * 0.05, function() -- Line: 969
            -- upvalues: u361 (copy), v (copy), fire (ref), GameSpeed (ref), Color3_fromRGB_ret (ref), TweenService (ref)
            local v370 = u361;
            local v371 = v;
            local v372 = v370.BodyPart and v370:BodyPart(v371);

            if v372 then
                v371 = v372;
            elseif v371 then
                local Torso = v371:FindFirstChild("Torso");

                if Torso then
                    v371 = Torso;
                elseif v371 then
                    v371 = v371:FindFirstChild("HumanoidRootPart");
                end;
            end;

            if v371 then
                local Position = v371.Position;
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v373 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                    if v373.Magnitude >= 0.01 then
                        Position = Position + v373.Unit * 1;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
                fire("VenomCloud", Attachment, {});
                local Position2 = v371.Position;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.WorldPosition = Position2;
                Attachment2.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment2, GameSpeed.Time(1) + 0.5);
                local v374 = Color3_fromRGB_ret;

                if Attachment2 then
                    if not Attachment2.Parent then
                        return;
                    end;

                    local PointLight = Instance.new("PointLight");
                    PointLight.Color = v374;
                    PointLight.Range = 12;
                    PointLight.Shadows = false;
                    PointLight.Parent = Attachment2;
                    PointLight.Brightness = 1.8;
                    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                        Brightness = 0
                    }):Play();
                    game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
                end;
            end;
        end);
    end;
end;

function u1.SkillHooks.VaelGaze(p375, p376, p377) -- Line: 979
    -- upvalues: FX (copy), slitOf (copy), GameSpeed (copy), fire (copy), light (copy), Color3_fromRGB_ret2 (copy)
    local Head = p376:FindFirstChild("Head");
    local v378;

    if Head then
        v378 = Head;
    elseif p376 then
        v378 = p376:FindFirstChild("HumanoidRootPart");
    else
        v378 = p376;
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcGazeCharge");
    end;

    if Under and v378 then
        p375:PlayOnBeat(Under, v378, 0.63);
    end;

    if not Head then
        if p376 then
            Head = p376:FindFirstChild("HumanoidRootPart");
        else
            Head = p376;
        end;
    end;

    local Under2 = FX:FindFirstChild("Under");

    if Under2 then
        Under2 = Under2:FindFirstChild("Sounds");
    end;

    if Under2 then
        Under2 = Under2:FindFirstChild("UcGazeBeam");
    end;

    if Under2 and Head then
        p375:PlayOnBeat(Under2, Head, 0.63);
    end;

    local v379 = slitOf(p376);

    if v379 then
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v379;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1.4300000000000002) + 0.5);
        fire("GazeFlare", Attachment, {
            Scale = 0.6,
            Life = 0.8300000000000001
        });
        light(Attachment, Color3_fromRGB_ret2, 2.6, 14, 0.4, 0.63);
    end;

    p375:UnderGazeBeam(v379, p377, 0.63, 0.9, 5.5);
end;

function u1.SkillHooks.VaelChains(u380, u381, u382) -- Line: 993
    -- upvalues: FX (copy), GameSpeed (copy), mapParams (copy), runeRing (copy), Color3_fromRGB_ret (copy), beam (copy), fire (copy), TweenService (copy)
    local v383;

    if u382 then
        v383 = u382:FindFirstChild("HumanoidRootPart");
    else
        v383 = u382;
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("VaelChains");
    end;

    if Under and v383 then
        u380:PlayOnBeat(Under, v383, 0.7);
    end;

    GameSpeed.Delay(0.2, function() -- Line: 996
        -- upvalues: u382 (copy), mapParams (ref), runeRing (ref), Color3_fromRGB_ret (ref)
        local v384 = u382;

        if v384 then
            v384 = v384:FindFirstChild("HumanoidRootPart");
        end;

        local v385;

        if v384 then
            local Position = v384.Position;
            local X = Position.X;
            local v386 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            v385 = Vector3.new(X, v386 and v386.Position.Y or Position.Y - 3, Position.Z);
        else
            v385 = nil;
        end;

        if v385 then
            runeRing(v385, 5.5, 2.6, Color3_fromRGB_ret);
        end;
    end);
    GameSpeed.Delay(0.7, function() -- Line: 1002
        -- upvalues: u380 (copy), u382 (copy), u381 (copy), mapParams (ref), GameSpeed (ref), beam (ref), fire (ref), Color3_fromRGB_ret (ref), TweenService (ref)
        local v387 = u380;
        local v388 = u382;
        local v389 = v387.BodyPart and v387:BodyPart(v388);

        if v389 then
            v388 = v389;
        elseif v388 then
            local Torso = v388:FindFirstChild("Torso");

            if Torso then
                v388 = Torso;
            elseif v388 then
                v388 = v388:FindFirstChild("HumanoidRootPart");
            end;
        end;

        local v390 = u381;
        local v391;

        if v390 then
            v391 = v390:GetAttribute("AimPointCircle");
        else
            v391 = v390;
        end;

        if typeof(v391) == "Vector3" then
            v390 = v391;
        else
            if v390 then
                v390 = v390:FindFirstChild("HumanoidRootPart");
            end;

            if v390 then
                local X = v390.Position.X;
                local Position = v390.Position;
                local v392 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                v390 = Vector3.new(X, v392 and v392.Position.Y or Position.Y - 3, v390.Position.Z);
            end;
        end;

        if not (v388 and v390) then
            return;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v390 + Vector3.new(0, 0.8, 0);
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Parent = v388;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(2.6));
        beam("ChainBeam", Attachment, Attachment2, 2.2, 1.6);
        local Position = v388.Position;
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            local v393 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

            if v393.Magnitude >= 0.01 then
                Position = Position + v393.Unit * 0.6;
            end;
        end;

        local Attachment3 = Instance.new("Attachment");
        Attachment3.WorldPosition = Position;
        Attachment3.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment3, GameSpeed.Time(1.5) + 0.5);
        fire("HexBurst", Attachment3, {
            Scale = 0.7
        });
        local v394 = Color3_fromRGB_ret;

        if Attachment3 and Attachment3.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v394;
            PointLight.Range = 14;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment3;
            PointLight.Brightness = 2.4;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.5), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.5) + 0.1);
        end;

        local v395 = u380;

        if v395.CameraShake then
            v395:CameraShake(0.3, GameSpeed.Time(0.15));
        end;
    end);
end;

function u1.SkillHooks.VaelVoice(u396, u397, p398, p399) -- Line: 1020
    -- upvalues: FX (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret (copy), TweenService (copy), mapParams (copy), runeRing (copy)
    local Head = u397:FindFirstChild("Head");

    if not Head then
        if u397 then
            Head = u397:FindFirstChild("HumanoidRootPart");
        else
            Head = u397;
        end;
    end;

    if p399 == "Hurt" then
        local Under = FX:FindFirstChild("Under");

        if Under then
            Under = Under:FindFirstChild("Sounds");
        end;

        if Under then
            Under = Under:FindFirstChild("VaelHurt");
        end;

        if Under then
            if not Head then
                return;
            end;

            u396:PlayOnBeat(Under, Head, 0);
        end;
    elseif p399 == "Death" then
        local Under = FX:FindFirstChild("Under");

        if Under then
            Under = Under:FindFirstChild("Sounds");
        end;

        if Under then
            Under = Under:FindFirstChild("VaelDeath");
        end;

        if Under and Head then
            u396:PlayOnBeat(Under, Head, 0);
        end;

        GameSpeed.Delay(0.6, function() -- Line: 1026
            -- upvalues: u397 (copy), GameSpeed (ref), fire (ref), Color3_fromRGB_ret (ref), TweenService (ref), u396 (copy), mapParams (ref), runeRing (ref)
            local v400 = u397;

            if v400 then
                v400 = v400:FindFirstChild("HumanoidRootPart");
            end;

            if not v400 then
                return;
            end;

            local Position = v400.Position;
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Position;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
            fire("HexBurst", Attachment, {
                Scale = 1.8
            });
            fire("RuneShards", Attachment, {
                Count = 24
            });
            fire("BoneChips", Attachment, {
                Count = 14
            });
            local v401 = Color3_fromRGB_ret;

            if Attachment and Attachment.Parent then
                local PointLight = Instance.new("PointLight");
                PointLight.Color = v401;
                PointLight.Range = 30;
                PointLight.Shadows = false;
                PointLight.Parent = Attachment;
                PointLight.Brightness = 4;
                TweenService:Create(PointLight, GameSpeed.TweenInfo(1), {
                    Brightness = 0
                }):Play();
                game.Debris:AddItem(PointLight, GameSpeed.Time(1) + 0.1);
            end;

            local v402 = u396;

            if v402.CameraShake then
                v402:CameraShake(0.8, GameSpeed.Time(0.5));
            end;

            local v403 = u397;
            local v404;

            if v403 then
                v404 = v403:GetAttribute("AimPointCircle");
            else
                v404 = v403;
            end;

            if typeof(v404) == "Vector3" then
                v403 = v404;
            else
                if v403 then
                    v403 = v403:FindFirstChild("HumanoidRootPart");
                end;

                if v403 then
                    local X = v403.Position.X;
                    local Position2 = v403.Position;
                    local v405 = workspace:Raycast(Position2 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                    v403 = Vector3.new(X, v405 and v405.Position.Y or Position2.Y - 3, v403.Position.Z);
                end;
            end;

            if v403 then
                runeRing(v403, 16, 1.6, Color3_fromRGB_ret);
            end;
        end);
    end;
end;

function u1.UnderBroken(p406, p407) -- Line: 1045
    -- upvalues: flat (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret5 (copy), TweenService (copy)
    local v408;

    if p407 then
        v408 = p407.Boss;
    else
        v408 = p407;
    end;

    if p407 then
        p407 = p407.Part;
    end;

    local v409;

    if v408 then
        local v410 = "Aim" .. tostring(p407);

        if v408 then
            v409 = v408:FindFirstChild(v410, true);
        else
            v409 = v408;
        end;
    else
        v409 = v408;
    end;

    if v409 then
        if v409 then
            if typeof(v409) ~= "Vector3" then
                if v409:IsA("Attachment") then
                    v409 = v409.WorldPosition;
                else
                    v409 = v409.Position;
                end;
            end;
        else
            v409 = nil;
        end;

        if v409 then
            v408 = v409;
        elseif v408 then
            v408 = v408:FindFirstChild("Head");

            if v408 then
                if typeof(v408) ~= "Vector3" then
                    if v408:IsA("Attachment") then
                        v408 = v408.WorldPosition;
                    else
                        v408 = v408.Position;
                    end;
                end;
            else
                v408 = nil;
            end;
        end;
    elseif v408 then
        v408 = v408:FindFirstChild("Head");

        if v408 then
            if typeof(v408) ~= "Vector3" then
                if v408:IsA("Attachment") then
                    v408 = v408.WorldPosition;
                else
                    v408 = v408.Position;
                end;
            end;
        else
            v408 = nil;
        end;
    end;

    if not v408 then
        return;
    end;

    flat(p406, "UcBreak", 0);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v408;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
    fire("GazeFlare", Attachment, {
        Scale = 2.2
    });
    fire("DustBurst", Attachment, {
        Scale = 1.6
    });
    fire("BoneChips", Attachment, {
        Count = 26,
        Scale = 2.2,
        Velocity = { 22, 40 }
    });
    fire("RuneShards", Attachment, {
        Count = 16,
        Scale = 2,
        Colour = Color3_fromRGB_ret3,
        Velocity = { 20, 36 }
    });
    local v411 = Color3_fromRGB_ret5;

    if Attachment and Attachment.Parent then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = v411;
        PointLight.Range = 30;
        PointLight.Shadows = false;
        PointLight.Parent = Attachment;
        PointLight.Brightness = 4;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
    end;

    if p406.CameraShake then
        p406:CameraShake(0.75, GameSpeed.Time(0.35));
    end;
end;

local function sanctum() -- Line: 1063
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("Sanctum", true);
    end;

    return Map;
end;

function u1.UnderClench(p412, p413, p414, p415, u416) -- Line: 1068
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("Sanctum", true);
    end;

    if not Map then
        return;
    end;

    local v417 = {};

    for _, descendant in ipairs(Map:GetDescendants()) do
        if descendant:IsA("MeshPart") and (string.match(descendant.Name, "^Wall") or (string.match(descendant.Name, "^Ribs") or (string.match(descendant.Name, "^Spine") or string.match(descendant.Name, "^Veins")))) then
            table.insert(v417, descendant);
        end;
    end;

    for _, v in ipairs(v417) do
        local Attribute = v:GetAttribute("BaseSize");

        if typeof(Attribute) ~= "Vector3" then
            Attribute = v.Size;
            v:SetAttribute("BaseSize", Attribute);
        end;

        local Vector3_new_ret = Vector3.new(Attribute.X * p413, Attribute.Y * (1 - (1 - p413) * 0.6), Attribute.Z);
        TweenService:Create(v, GameSpeed.TweenInfo(p414, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = Vector3_new_ret
        }):Play();
        GameSpeed.Delay(p414 + p415, function() -- Line: 1087
            -- upvalues: v (copy), TweenService (ref), GameSpeed (ref), u416 (copy), Attribute (ref)
            if v.Parent then
                TweenService:Create(v, GameSpeed.TweenInfo(u416, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Size = Attribute
                }):Play();
            end;
        end);
    end;
end;

function u1.UnderVignette(p418, p419, p420, p421, u422) -- Line: 1095
    -- upvalues: Players (copy), kit (copy), TweenService (copy), GameSpeed (copy)
    local v423 = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");
    local v424 = kit("DarkVignette");

    if not (v423 and v424) then
        return;
    end;

    local v425 = v424:Clone();
    v425.Parent = v423;
    local Shade = v425:FindFirstChild("Shade");

    if not Shade then
        v425:Destroy();

        return;
    end;

    Shade.ImageTransparency = 1;
    TweenService:Create(Shade, GameSpeed.TweenInfo(p420), {
        ImageTransparency = 1 - p419
    }):Play();
    GameSpeed.Delay(p420 + p421, function() -- Line: 1110
        -- upvalues: TweenService (ref), Shade (copy), GameSpeed (ref), u422 (copy)
        TweenService:Create(Shade, GameSpeed.TweenInfo(u422), {
            ImageTransparency = 1
        }):Play();
    end);
    game.Debris:AddItem(v425, GameSpeed.Time(p420 + p421 + u422) + 0.2);
end;

function u1.UnderAmbience(p426, p427) -- Line: 1116
    -- upvalues: flat (copy), TweenService (copy), mapParams (copy), fire (copy), Color3_fromRGB_ret6 (copy)
    if p427 then
        if p426.UnderAmbienceSound then
            return;
        end;

        local u428 = flat(p426, "SanctumAmbience", 0);

        if u428 then
            local Volume = u428.Volume;
            u428.Volume = 0;
            p426.UnderAmbienceSound = u428;
            task.delay(0.05, function() -- Line: 1126
                -- upvalues: TweenService (ref), u428 (copy), Volume (copy)
                TweenService:Create(u428, TweenInfo.new(2.5), {
                    Volume = Volume
                }):Play();
            end);
        end;

        local Map = workspace:FindFirstChild("Map");

        if Map then
            Map = Map:FindFirstChild("Sanctum", true);
        end;

        if Map then
            Map = Map:FindFirstChild("Collider", true);
        end;

        local Enemies = workspace:FindFirstChild("Enemies");
        local v429 = nil;

        for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
            if v:GetAttribute("Name") == "Magister Vael" then
                v429 = v;
            end;
        end;

        if v429 then
            local v430;

            if v429 then
                v430 = v429:GetAttribute("AimPointCircle");
            else
                v430 = v429;
            end;

            if typeof(v430) == "Vector3" then
                v429 = v430;
            else
                if v429 then
                    v429 = v429:FindFirstChild("HumanoidRootPart");
                end;

                if v429 then
                    local X = v429.Position.X;
                    local Position = v429.Position;
                    local v431 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                    v429 = Vector3.new(X, v431 and v431.Position.Y or Position.Y - 3, v429.Position.Z);
                end;
            end;
        end;

        if Map and v429 then
            local Part = Instance.new("Part");
            Part.Name = "UnderMotes";
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.Transparency = 1;
            Part.Size = Vector3.new(70, 1, 70);
            Part.CFrame = CFrame.new(v429 + (Map.Position - v429) * Vector3.new(1, 0, 1) * 0.3 + Vector3.new(0, 0.5, 0)) * Map.CFrame.Rotation;
            Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace.Terrain;
            local v432 = fire("Mote", Part, {
                Rate = 10
            });

            if v432 then
                v432.Shape = Enum.ParticleEmitterShape.Box;
                v432.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
                v432.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
            end;

            local Part2 = Instance.new("Part");
            Part2.Name = "UnderDrips";
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.Transparency = 1;
            Part2.Size = Vector3.new(40, 1, 50);
            Part2.CFrame = Part.CFrame + Vector3.new(0, 26, 0);
            Part2.Parent = Part.Parent;
            local v433 = fire("VenomDrop", Part2, {
                Rate = 1.6,
                Colour = Color3_fromRGB_ret6
            });

            if v433 then
                v433.Shape = Enum.ParticleEmitterShape.Box;
                v433.EmissionDirection = Enum.NormalId.Bottom;
            end;

            p426.UnderAmbienceParts = { Part, Part2 };
        end;
    else
        local UnderAmbienceSound = p426.UnderAmbienceSound;
        p426.UnderAmbienceSound = nil;

        if UnderAmbienceSound then
            TweenService:Create(UnderAmbienceSound, TweenInfo.new(1.2), {
                Volume = 0
            }):Play();
            game.Debris:AddItem(UnderAmbienceSound, 1.4);
        end;

        for _, v in ipairs(p426.UnderAmbienceParts or {}) do
            v:Destroy();
        end;

        p426.UnderAmbienceParts = nil;
    end;
end;

function u1.UnderPressingDark(p434) -- Line: 1188
    -- upvalues: flat (copy), heroes (copy), GameSpeed (copy), fire (copy)
    flat(p434, "PressingDark", 0.5);
    p434:UnderVignette(0.82, 0.35, 0.7, 0.8);

    for _, v in ipairs((heroes())) do
        local u435 = p434.BodyPart and p434:BodyPart(v);

        if not u435 then
            if v then
                u435 = v:FindFirstChild("Torso");

                if not u435 then
                    if v then
                        u435 = v:FindFirstChild("HumanoidRootPart");
                    else
                        u435 = v;
                    end;
                end;
            else
                u435 = v;
            end;
        end;

        if u435 then
            GameSpeed.Delay(0.15 + math.random() * 0.2, function() -- Line: 1194
                -- upvalues: fire (ref), u435 (copy), GameSpeed (ref)
                local Position = u435.Position;
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
                fire("DarkWisp", Attachment, {});
            end);
            GameSpeed.Delay(0.5, function() -- Line: 1197
                -- upvalues: fire (ref), u435 (copy), GameSpeed (ref)
                local Position = u435.Position;
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v436 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                    if v436.Magnitude >= 0.01 then
                        Position = Position + v436.Unit * 0.6;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
                fire("DarkWisp", Attachment, {
                    Scale = 0.7
                });
                local Position2 = u435.Position;
                local workspace_CurrentCamera2 = workspace.CurrentCamera;

                if workspace_CurrentCamera2 then
                    local v437 = (workspace_CurrentCamera2.CFrame.Position - Position2) * Vector3.new(1, 0, 1);

                    if v437.Magnitude >= 0.01 then
                        Position2 = Position2 + v437.Unit * 0.4;
                    end;
                end;

                local Attachment2 = Instance.new("Attachment");
                Attachment2.WorldPosition = Position2;
                Attachment2.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment2, GameSpeed.Time(2) + 0.5);
                fire("HexSmoke", Attachment2, {
                    Scale = 0.75
                });
            end);
        end;
    end;
end;

function u1.UnderWalls(u438, p439) -- Line: 1205
    -- upvalues: GameSpeed (copy), flat (copy), heroes (copy), fire (copy), Color3_fromRGB_ret6 (copy)
    if not p439 then
        u438:UnderClench(0.975, 0.35, 0.15, 0.6);

        if u438.CameraShake then
            u438:CameraShake(0.18, GameSpeed.Time(0.5));
        end;

        return;
    end;

    flat(u438, "WallsClose", 0.5);
    u438:UnderClench(0.93, 0.42, 0.25, 0.8);
    GameSpeed.Delay(0.42, function() -- Line: 1213
        -- upvalues: u438 (copy), GameSpeed (ref)
        local v440 = u438;

        if v440.CameraShake then
            v440:CameraShake(0.95, GameSpeed.Time(0.6));
        end;
    end);

    for _, v in ipairs((heroes())) do
        local v441;

        if v then
            v441 = v:FindFirstChild("Head");

            if not v441 then
                if v then
                    v441 = v:FindFirstChild("HumanoidRootPart");
                else
                    v441 = v;
                end;
            end;
        else
            v441 = v;
        end;

        if v441 then
            local v442 = v441.Position + Vector3.new(0, 14, 0);
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v442;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
            fire("VenomDrop", Attachment, {
                Rate = 20,
                For = 0.5,
                Spread = 18,
                Colour = Color3_fromRGB_ret6,
                Direction = Enum.NormalId.Bottom
            });
            GameSpeed.Delay(0.5, function() -- Line: 1221
                -- upvalues: u438 (copy), v (copy), fire (ref), GameSpeed (ref)
                local v443 = u438;
                local v444 = v;
                local v445 = v443.BodyPart and v443:BodyPart(v444);

                if v445 then
                    v444 = v445;
                elseif v444 then
                    local Torso = v444:FindFirstChild("Torso");

                    if Torso then
                        v444 = Torso;
                    elseif v444 then
                        v444 = v444:FindFirstChild("HumanoidRootPart");
                    end;
                end;

                if v444 then
                    local Position = v444.Position;
                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if workspace_CurrentCamera then
                        local v446 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                        if v446.Magnitude >= 0.01 then
                            Position = Position + v446.Unit * 0.8;
                        end;
                    end;

                    local Attachment2 = Instance.new("Attachment");
                    Attachment2.WorldPosition = Position;
                    Attachment2.Parent = workspace.Terrain;
                    game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5) + 0.5);
                    fire("SlimeSplash", Attachment2, {
                        Scale = 0.8
                    });
                end;
            end);
        end;
    end;
end;

function u1.UnderMark(p447, p448) -- Line: 1231
    -- upvalues: mapParams (copy), GameSpeed (copy), FX (copy), runeRing (copy), Color3_fromRGB_ret (copy), slitOf (copy), fire (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), light (copy)
    if p448 then
        p448 = p448.Magister;
    end;

    local v449;

    if p448 then
        if p448 then
            v449 = p448:GetAttribute("AimPointCircle");
        else
            v449 = p448;
        end;

        if typeof(v449) ~= "Vector3" then
            if p448 then
                v449 = p448:FindFirstChild("HumanoidRootPart");
            else
                v449 = p448;
            end;

            if v449 then
                local X = v449.Position.X;
                local Position = v449.Position;
                local v450 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                v449 = Vector3.new(X, v450 and v450.Position.Y or Position.Y - 3, v449.Position.Z);
            end;
        end;
    else
        v449 = p448;
    end;

    if not v449 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v449 + Vector3.new(0, 1, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("VaelRuneMark");
    end;

    if Under and Attachment then
        p447:PlayOnBeat(Under, Attachment, 0);
    end;

    runeRing(v449, 13, 1.3, Color3_fromRGB_ret);
    local v451 = slitOf(p448);

    if v451 then
        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = v451;
        Attachment2.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5) + 0.5);
        fire("GazeFlare", Attachment2, {
            Scale = 0.8
        });
        local v452 = Color3_fromRGB_ret2;

        if Attachment2 and Attachment2.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v452;
            PointLight.Range = 14;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment2;
            PointLight.Brightness = 2.4;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.5), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.5) + 0.1);
        end;
    end;

    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = v449 + Vector3.new(0, 2, 0);
    Attachment2.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5) + 0.5);
    light(Attachment2, Color3_fromRGB_ret, 3, 26, 0.9, 0.15);
end;

function u1.UnderDisrupt(p453, p454) -- Line: 1248
    -- upvalues: mapParams (copy), GameSpeed (copy), FX (copy), fire (copy), runeRing (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    if p454 then
        p454 = p454.Magister;
    end;

    if p454 then
        local v455;

        if p454 then
            v455 = p454:GetAttribute("AimPointCircle");
        else
            v455 = p454;
        end;

        if typeof(v455) == "Vector3" then
            p454 = v455;
        else
            if p454 then
                p454 = p454:FindFirstChild("HumanoidRootPart");
            end;

            if p454 then
                local X = p454.Position.X;
                local Position = p454.Position;
                local v456 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                p454 = Vector3.new(X, v456 and v456.Position.Y or Position.Y - 3, p454.Position.Z);
            end;
        end;
    end;

    if not p454 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p454 + Vector3.new(0, 1.2, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("VaelDisrupt");
    end;

    if Under and Attachment then
        p453:PlayOnBeat(Under, Attachment, 0);
    end;

    fire("HexBurst", Attachment, {
        Scale = 2.6
    });
    fire("RuneShards", Attachment, {
        Count = 26,
        Spread = 70,
        Direction = Enum.NormalId.Top
    });
    runeRing(p454, 15, 0.6, Color3_fromRGB_ret5);
    local v457 = Color3_fromRGB_ret;

    if Attachment and Attachment.Parent then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = v457;
        PointLight.Range = 30;
        PointLight.Shadows = false;
        PointLight.Parent = Attachment;
        PointLight.Brightness = 4;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
    end;

    if p453.CameraShake then
        p453:CameraShake(0.7, GameSpeed.Time(0.3));
    end;
end;

function u1.UnderSpit(u458) -- Line: 1263
    -- upvalues: flat (copy), GameSpeed (copy), heroes (copy), mapParams (copy), fire (copy), dustRing (copy)
    flat(u458, "UcSpit", 0.85);
    GameSpeed.Delay(0.85, function() -- Line: 1265
        -- upvalues: u458 (copy), GameSpeed (ref), heroes (ref), mapParams (ref), fire (ref), dustRing (ref)
        local v459 = u458;

        if v459.CameraShake then
            v459:CameraShake(0.7, GameSpeed.Time(0.35));
        end;

        for _, v in ipairs((heroes())) do
            local v460 = u458;
            local v461 = v460.BodyPart and v460:BodyPart(v);

            if not v461 then
                if v then
                    v461 = v:FindFirstChild("Torso");

                    if not v461 then
                        if v then
                            v461 = v:FindFirstChild("HumanoidRootPart");
                        else
                            v461 = v;
                        end;
                    end;
                else
                    v461 = v;
                end;
            end;

            local v462;

            if v then
                v462 = v:FindFirstChild("HumanoidRootPart");
            else
                v462 = v;
            end;

            local v463;

            if v462 then
                local Position = v462.Position;
                local X = Position.X;
                local v464 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                v463 = Vector3.new(X, v464 and v464.Position.Y or Position.Y - 3, Position.Z);
            else
                v463 = nil;
            end;

            if v461 and v463 then
                local Position = v461.Position;
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v465 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                    if v465.Magnitude >= 0.01 then
                        Position = Position + v465.Unit * 0.8;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
                fire("SlimeSplash", Attachment, {});
                local workspace_CurrentCamera2 = workspace.CurrentCamera;

                if workspace_CurrentCamera2 then
                    local v466 = (workspace_CurrentCamera2.CFrame.Position - v463) * Vector3.new(1, 0, 1);

                    if v466.Magnitude >= 0.01 then
                        v463 = v463 + v466.Unit * 0.4;
                    end;
                end;

                dustRing(v463, 0.9);
            end;
        end;
    end);
end;

local Color3_fromRGB_ret9 = Color3.fromRGB(242, 213, 140);
local Color3_fromRGB_ret10 = Color3.fromRGB(92, 88, 100);

function u1.UnderUnbind(p467, p468) -- Line: 1281
    -- upvalues: u1 (copy), Color3_fromRGB_ret10 (copy), TweenService (copy), GameSpeed (copy)
    if p468 then
        p468 = p468.Boss;
    end;

    if not p468 then
        return;
    end;

    if u1.SkillHooks.UndercoilVoice then
        task.spawn(u1.SkillHooks.UndercoilVoice, p467, p468, nil, "Death");
    end;

    for _, descendant in ipairs(p468:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            local v469 = descendant.Color:Lerp(Color3_fromRGB_ret10, 0.6);

            if descendant.Material == Enum.Material.Neon then
                v469 = Color3.fromRGB(40, 38, 46);
            end;

            TweenService:Create(descendant, GameSpeed.TweenInfo(2.6, Enum.EasingStyle.Sine), {
                Color = v469
            }):Play();
        end;
    end;
end;

function u1.UnderEmerge(p470, p471) -- Line: 1300
    -- upvalues: mapParams (copy), GameSpeed (copy), FX (copy), fire (copy), runeRing (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    if p471 then
        p471 = p471.Magister;
    end;

    if p471 then
        p471 = p471:FindFirstChild("HumanoidRootPart");
    end;

    if not p471 then
        return;
    end;

    task.delay(0.1, function() -- Line: 1306
        local ClientHandler = require(script.Parent.Parent.ClientHandler);

        if ClientHandler.RefreshStageCamera then
            ClientHandler:RefreshStageCamera(0.8);
        end;
    end);
    local Position = p471.Position;
    local X = Position.X;
    local v472 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
    local Vector3_new_ret = Vector3.new(X, v472 and v472.Position.Y or Position.Y - 3, Position.Z);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("VaelDisrupt");
    end;

    if Under and Attachment then
        p470:PlayOnBeat(Under, Attachment, 0);
    end;

    local Under2 = FX:FindFirstChild("Under");

    if Under2 then
        Under2 = Under2:FindFirstChild("Sounds");
    end;

    if Under2 then
        Under2 = Under2:FindFirstChild("VaelRuneMark");
    end;

    if Under2 and Attachment then
        p470:PlayOnBeat(Under2, Attachment, 0.1);
    end;

    fire("HexSmoke", Attachment, {
        Scale = 2.2
    });
    fire("HexBurst", Attachment, {
        Scale = 2
    });
    fire("RuneShards", Attachment, {
        Count = 30,
        Scale = 1.4
    });
    fire("BoneChips", Attachment, {
        Count = 16,
        Scale = 1.4
    });
    runeRing(Vector3_new_ret, 16, 1.6, Color3_fromRGB_ret);
    local v473 = Color3_fromRGB_ret;

    if Attachment and Attachment.Parent then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = v473;
        PointLight.Range = 34;
        PointLight.Shadows = false;
        PointLight.Parent = Attachment;
        PointLight.Brightness = 4;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(1.2), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(1.2) + 0.1);
    end;

    if p470.CameraShake then
        p470:CameraShake(0.8, GameSpeed.Time(0.5));
    end;
end;

function u1.UnderThrash(u474, p475) -- Line: 1326
    -- upvalues: FX (copy), GameSpeed (copy), heroes (copy), mapParams (copy), fire (copy), rubbleBurst (copy)
    if p475 then
        p475 = p475.Boss;
    end;

    local v476;

    if p475 then
        v476 = p475:FindFirstChild("Front6", true);
    else
        v476 = p475;
    end;

    if v476 then
        p475 = v476;
    elseif p475 then
        p475 = p475:FindFirstChild("HumanoidRootPart");
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcConstrict");
    end;

    if Under and p475 then
        u474:PlayOnBeat(Under, p475, 0.5);
    end;

    GameSpeed.Delay(0.5, function() -- Line: 1329
        -- upvalues: u474 (copy), GameSpeed (ref), heroes (ref), mapParams (ref), fire (ref), rubbleBurst (ref)
        local v477 = u474;

        if v477.CameraShake then
            v477:CameraShake(0.7, GameSpeed.Time(0.45));
        end;

        for _, v in ipairs((heroes())) do
            local v478;

            if v then
                v478 = v:FindFirstChild("HumanoidRootPart");
            else
                v478 = v;
            end;

            local v479;

            if v478 then
                local Position = v478.Position;
                local X = Position.X;
                local v480 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                v479 = Vector3.new(X, v480 and v480.Position.Y or Position.Y - 3, Position.Z);
            else
                v479 = nil;
            end;

            if v479 then
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local v481;

                if workspace_CurrentCamera then
                    local v482 = (workspace_CurrentCamera.CFrame.Position - v479) * Vector3.new(1, 0, 1);

                    if v482.Magnitude < 0.01 then
                        v481 = v479;
                    else
                        v481 = v479 + v482.Unit * 0.6;
                    end;
                else
                    v481 = v479;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v481 + Vector3.new(0, 1.1, 0);
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
                fire("DustBurst", Attachment, {
                    Scale = 1
                });
                local Attachment2 = Instance.new("Attachment");
                Attachment2.WorldPosition = v479 + Vector3.new(0, 0.3, 0);
                Attachment2.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5) + 0.5);
                fire("Grit", Attachment2, {
                    Scale = 1,
                    Count = 10
                });
                rubbleBurst(v479, 6, 0.8);
            end;
        end;
    end);
end;

function u1.UnderRebindStart(p483, p484) -- Line: 1342
    -- upvalues: mapParams (copy), GameSpeed (copy), FX (copy), runeRing (copy), Color3_fromRGB_ret9 (copy), light (copy)
    if p484 then
        p484 = p484.Magister;
    end;

    if p484 then
        p484 = p484:FindFirstChild("HumanoidRootPart");
    end;

    if not p484 then
        return;
    end;

    local Position = p484.Position;
    local X = Position.X;
    local v485 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
    local Vector3_new_ret = Vector3.new(X, v485 and v485.Position.Y or Position.Y - 3, Position.Z);
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Vector3_new_ret + Vector3.new(0, 1, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("VaelRuneMark");
    end;

    if Under and Attachment then
        p483:PlayOnBeat(Under, Attachment, 0);
    end;

    runeRing(Vector3_new_ret, 14, 1.8, Color3_fromRGB_ret9);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = Position;
    Attachment2.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment2, GameSpeed.Time(2) + 0.5);
    light(Attachment2, Color3_fromRGB_ret9, 3, 26, 1.2, 0.2);
end;

function u1.UnderRebindFire(u486, p487) -- Line: 1355
    -- upvalues: GameSpeed (copy), FX (copy), fire (copy), Color3_fromRGB_ret9 (copy), light (copy), heroes (copy)
    if p487 then
        p487 = p487.Magister;
    end;

    if p487 then
        p487 = p487:FindFirstChild("HumanoidRootPart");
    end;

    if p487 then
        local Position = p487.Position;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = Position;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
        local Under = FX:FindFirstChild("Under");

        if Under then
            Under = Under:FindFirstChild("Sounds");
        end;

        if Under then
            Under = Under:FindFirstChild("VaelDisrupt");
        end;

        if Under and Attachment then
            u486:PlayOnBeat(Under, Attachment, 0.7);
        end;

        fire("HexBurst", Attachment, {
            Scale = 2.4,
            Colour = Color3_fromRGB_ret9
        });
        light(Attachment, Color3_fromRGB_ret9, 4, 36, 0.9, 0.5);
    end;

    GameSpeed.Delay(0.7, function() -- Line: 1364
        -- upvalues: u486 (copy), GameSpeed (ref), heroes (ref), fire (ref), Color3_fromRGB_ret9 (ref)
        local v488 = u486;

        if v488.CameraShake then
            v488:CameraShake(1, GameSpeed.Time(0.5));
        end;

        for _, v in ipairs((heroes())) do
            local v489 = u486;
            local v490 = v489.BodyPart and v489:BodyPart(v);

            if not v490 then
                if v then
                    v490 = v:FindFirstChild("Torso");

                    if not v490 then
                        if v then
                            v490 = v:FindFirstChild("HumanoidRootPart");
                        else
                            v490 = v;
                        end;
                    end;
                else
                    v490 = v;
                end;
            end;

            if v490 then
                local Position = v490.Position;
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v491 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                    if v491.Magnitude >= 0.01 then
                        Position = Position + v491.Unit * 0.8;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
                fire("HexBurst", Attachment, {
                    Colour = Color3_fromRGB_ret9
                });
                fire("RuneShards", Attachment, {
                    Count = 12,
                    Colour = Color3_fromRGB_ret9
                });
            end;
        end;
    end);
end;

local function rideSeat(p492, p493, p494) -- Line: 1381
    local WorldCFrame = p493.WorldCFrame;
    local v495 = p494 and ((WorldCFrame.Position - p494.WorldCFrame.Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

    if v495.Magnitude < 0.01 then
        v495 = WorldCFrame.UpVector * Vector3.new(1, 0, 1);
    end;

    local v496 = v495.Magnitude > 0.01 and v495.Unit or Vector3.new(0, 0, -1);
    local v497 = v496:Cross(Vector3.new(0, 1, 0));
    local v498 = {};
    local v499 = {};

    for _, descendant in ipairs(p492:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Transparency < 1 and not (descendant.Name:match("^Body_") or descendant.Name:find("Horn"))) then
            v498[descendant] = descendant.CanQuery;
            descendant.CanQuery = true;
            table.insert(v499, descendant);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = v499;
    local v500 = (1 / 0);

    for _, v in ipairs({ -1, 0, 1 }) do
        local v501 = v;

        for _, v2 in ipairs({ -1, 0, 1 }) do
            local v502 = workspace:Raycast(WorldCFrame.Position + v496 * v501 + v497 * v2 + Vector3.new(0, 30, 0), Vector3.new(0, -45, 0), RaycastParams_new_ret);

            if v502 then
                v502 = v502.Position.Y - WorldCFrame.Position.Y;
            end;

            if v502 and (v502 > 0 and v502 < 9) then
                v500 = math.min(v500, v502);
            end;
        end;
    end;

    for i, v in pairs(v498) do
        i.CanQuery = v;
    end;

    return WorldCFrame:PointToObjectSpace(WorldCFrame.Position - v496 * 0.5 + Vector3.new(0, v500 == (1 / 0) and 4.6 or v500, 0));
end;

local function hipOf(p503, p504) -- Line: 1420
    local v505 = (1 / 0);

    for _, descendant in ipairs(p503:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name == "Left Leg" or descendant.Name == "Right Leg") then
            v505 = math.min(v505, descendant.Position.Y - descendant.Size.Y / 2);
        end;
    end;

    return v505 == (1 / 0) and 3 or p504.Position.Y - v505;
end;

function u1.UnderRide(u506, p507) -- Line: 1433
    -- upvalues: rideSeat (copy), hipOf (copy), RunService (copy)
    local u508;

    if p507 then
        u508 = p507.Magister;
    else
        u508 = p507;
    end;

    if p507 then
        p507 = p507.Boss;
    end;

    local u509;

    if u508 then
        u509 = u508:FindFirstChild("HumanoidRootPart");
    else
        u509 = u508;
    end;

    local u510;

    if p507 then
        u510 = p507:FindFirstChild("Head");
    else
        u510 = p507;
    end;

    if u510 then
        u510 = u510:FindFirstChildOfClass("Bone");
    end;

    local v511;

    if p507 then
        v511 = p507:FindFirstChild("Neck9");
    else
        v511 = p507;
    end;

    if v511 then
        v511 = v511:FindFirstChildOfClass("Bone");
    end;

    if not (u509 and u510) then
        return;
    end;

    if u506.RideFollow then
        u506.RideFollow:Disconnect();
    end;

    local Attribute = u508:GetAttribute("RideSeat");
    local Attribute2 = u508:GetAttribute("RideHip");

    if typeof(Attribute) ~= "Vector3" then
        local success, result = pcall(rideSeat, p507, u510, v511);
        Attribute = success and result and result or u510.WorldCFrame:PointToObjectSpace(u510.WorldPosition + Vector3.new(0, 4.6, 0));
    end;

    if type(Attribute2) ~= "number" then
        Attribute2 = hipOf(u508, u509);
    end;

    local v512 = u509.CFrame.LookVector * Vector3.new(1, 0, 1);
    local u513 = v512.Magnitude > 0.01 and v512.Unit or Vector3.new(0, 0, -1);
    u506.RideFollow = RunService.RenderStepped:Connect(function() -- Line: 1457
        -- upvalues: u509 (copy), u510 (copy), u508 (copy), u506 (copy), Attribute (ref), Attribute2 (ref), u513 (ref)
        if u509.Parent and (u510.Parent and u508:GetAttribute("Riding")) then
            local v514 = u510.TransformedWorldCFrame * Attribute + Vector3.new(0, Attribute2, 0);
            u509.CFrame = CFrame.lookAt(v514, v514 + u513);

            return;
        end;

        u506.RideFollow:Disconnect();
        u506.RideFollow = nil;
    end);
end;

function u1.UnderRideEnd(p515, p516) -- Line: 1468
    if p515.RideFollow then
        p515.RideFollow:Disconnect();
        p515.RideFollow = nil;
    end;
end;

function u1.UnderRootWakes(p517, p518) -- Line: 1475
    -- upvalues: mapParams (copy), GameSpeed (copy), FX (copy), runeRing (copy), Color3_fromRGB_ret9 (copy), fire (copy), light (copy)
    if p518 then
        p518 = p518.Hero;
    end;

    if p518 then
        p518 = p518:FindFirstChild("HumanoidRootPart");
    end;

    local v519;

    if p518 then
        local Position = p518.Position;
        local X = Position.X;
        local v520 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
        v519 = Vector3.new(X, v520 and v520.Position.Y or Position.Y - 3, Position.Z);
    else
        v519 = nil;
    end;

    if not v519 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v519 + Vector3.new(0, 1, 0);
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("VaelRuneMark");
    end;

    if Under and Attachment then
        p517:PlayOnBeat(Under, Attachment, 0);
    end;

    runeRing(v519, 7, 1.6, Color3_fromRGB_ret9);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = v519 + Vector3.new(0, 0.5, 0);
    Attachment2.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment2, GameSpeed.Time(3) + 0.5);
    fire("Mote", Attachment2, {
        Rate = 30,
        For = 1.2,
        Spread = 25,
        Colour = Color3_fromRGB_ret9,
        Velocity = { 4, 8 }
    });
    local Attachment3 = Instance.new("Attachment");
    Attachment3.WorldPosition = v519 + Vector3.new(0, 3, 0);
    Attachment3.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment3, GameSpeed.Time(2) + 0.5);
    light(Attachment3, Color3_fromRGB_ret9, 2.4, 14, 1, 0.3);
end;

function u1.UnderHeave(p521) -- Line: 1488
    -- upvalues: GameSpeed (copy), light (copy), Color3_fromRGB_ret9 (copy), fire (copy), rubbleBurst (copy)
    if p521.CameraShake then
        p521:CameraShake(1.1, GameSpeed.Time(0.8));
    end;

    local Map = workspace:FindFirstChild("Map");
    local u522 = nil;

    for _, v in ipairs(Map and Map:GetChildren() or {}) do
        if v:IsA("Model") and v:FindFirstChild("Sanctum") then
            u522 = v;
        end;
    end;

    if not u522 then
        return;
    end;

    local v523 = u522:GetPivot():PointToWorldSpace(Vector3.new(16, 6, 46));
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v523;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(3) + 0.5);
    light(Attachment, Color3_fromRGB_ret9, 4, 60, 2.2, 0.3);

    for i = 1, 4 do
        GameSpeed.Delay(i * 0.2, function() -- Line: 1503
            -- upvalues: u522 (ref), i (copy), GameSpeed (ref), fire (ref), rubbleBurst (ref)
            local v524 = u522:GetPivot():PointToWorldSpace((Vector3.new(i * 18 + -30, 0.2, 30)));
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = v524 + Vector3.new(0, 1.76, 0);
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(2) + 0.5);
            fire("DustBurst", Attachment2, {
                Scale = 1.6
            });
            rubbleBurst(v524, 8, 1);
        end);
        local _ = i;
    end;
end;

function u1.UnderCleared(p525, u526) -- Line: 1511
    -- upvalues: GameSpeed (copy), light (copy), Color3_fromRGB_ret9 (copy)
    if u526 then
        u526 = u526.Boss;
    end;

    if u526 then
        u526 = u526:FindFirstChild("HumanoidRootPart");
    end;

    if u526 then
        u526 = u526.Position;
    end;

    if not u526 then
        return;
    end;

    for i = 0, 5 do
        GameSpeed.Delay(i * 0.25, function() -- Line: 1519
            -- upvalues: light (ref), u526 (copy), i (copy), GameSpeed (ref), Color3_fromRGB_ret9 (ref)
            local v527 = u526 + Vector3.new(0, i * 10 + 8, 0);
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v527;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
            light(Attachment, Color3_fromRGB_ret9, 3, 40, 1.4, 0.3);
        end);
        local _ = i;
    end;
end;

function u1.UnderReveal(u528, u529, p530) -- Line: 1525
    local ClientHandler = require(script.Parent.Parent.ClientHandler);
    local success, result = pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);

    if not success then
        warn("[UnderFX] camera refit failed on " .. u529 .. ": " .. tostring(result));
    end;

    task.wait(0.25);
    local UIHandler = ClientHandler.UIHandler;

    if UIHandler then
        UIHandler:HandleTransitionFade(false);
        local UnderCover = u528.UnderCover;
        task.delay(1.2, function() -- Line: 1536
            -- upvalues: UIHandler (copy), ClientHandler (copy), u528 (copy), UnderCover (copy), u529 (copy)
            local v531 = UIHandler.Wilds and UIHandler.Wilds.Root:FindFirstChild("TransitionScreen");

            if v531 and (v531.Visible and (ClientHandler.State == "Game" and u528.UnderCover == UnderCover)) then
                warn("[UnderFX] wall still down after " .. u529 .. ", lifting");
                UIHandler.Wilds:Wipe(false);
            end;
        end);
    end;

    if u529 == "Inside" then
        u528:UnderAmbience(true);

        return;
    end;

    if not p530 then
        u528:UnderSpit();
    end;
end;

local Color3_fromRGB_ret11 = Color3.fromRGB(150, 112, 220);

local function eyeOf(p532) -- Line: 1555
    -- upvalues: slitOf (copy)
    if not p532 then
        return nil;
    end;

    if p532:GetAttribute("Name") == "Magister Vael" then
        return slitOf(p532);
    end;

    local v533;

    if p532 then
        v533 = p532:FindFirstChild("AimEyes", true);
    else
        v533 = p532;
    end;

    local v534 = v533 or p532:FindFirstChild("Head");

    if not v534 then
        return nil;
    end;

    if typeof(v534) == "Vector3" then
        return v534;
    end;

    if v534:IsA("Attachment") then
        return v534.WorldPosition;
    end;

    return v534.Position;
end;

local function gazeTint(p535) -- Line: 1566
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    return p535 == "Vael" and Color3_fromRGB_ret or Color3_fromRGB_ret2;
end;

function u1.UnderThread(p536, p537, p538, p539, p540) -- Line: 1570
    -- upvalues: GameSpeed (copy), beam (copy)
    local v541 = p536.BodyPart and p536:BodyPart(p538);

    if v541 then
        p538 = v541;
    elseif p538 then
        local Torso = p538:FindFirstChild("Torso");

        if Torso then
            p538 = Torso;
        elseif p538 then
            p538 = p538:FindFirstChild("HumanoidRootPart");
        end;
    end;

    if p537 and p538 then
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = p537;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(p539 + 0.5 or 3) + 0.5);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Parent = p538;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(p539) + 0.5);
        beam("GazeBeam", Attachment, Attachment2, p539, p540);

        return Attachment;
    end;
end;

function u1.UnderGazeLock(u542, p543) -- Line: 1583
    -- upvalues: eyeOf (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), FX (copy), GameSpeed (copy), fire (copy), TweenService (copy), mapParams (copy), runeRing (copy)
    local v544;

    if p543 then
        v544 = p543.Source;
    else
        v544 = p543;
    end;

    local u545 = eyeOf(v544);
    local v546;

    if p543 then
        v546 = p543.Kind;
    else
        v546 = p543;
    end;

    local u547 = v546 == "Vael" and Color3_fromRGB_ret or Color3_fromRGB_ret2;
    local v548;

    if p543 then
        v548 = p543.Source;
    else
        v548 = p543;
    end;

    if v548 then
        v548 = v548:FindFirstChild("HumanoidRootPart");
    end;

    if not v548 then
        if p543 then
            v548 = p543.Source;
        else
            v548 = p543;
        end;
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcGazeLock");
    end;

    if Under and v548 then
        u542:PlayOnBeat(Under, v548, 0);
    end;

    if u545 then
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = u545;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1.2) + 0.5);
        fire("GazeFlare", Attachment, {
            Scale = 0.8,
            Colour = u547
        });

        if Attachment and Attachment.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = u547;
            PointLight.Range = 16;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment;
            PointLight.Brightness = 2.4;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
        end;
    end;

    for i, v in ipairs(p543 and p543.Heroes or {}) do
        GameSpeed.Delay(0.05 + (i - 1) * 0.08, function() -- Line: 1593
            -- upvalues: u542 (copy), u545 (copy), v (copy), fire (ref), GameSpeed (ref), u547 (copy), mapParams (ref), runeRing (ref)
            u542:UnderThread(u545, v, 0.5, 0.9);
            local v549 = u542;
            local v550 = v;
            local v551 = v549.BodyPart and v549:BodyPart(v550);

            if v551 then
                v550 = v551;
            elseif v550 then
                local Torso = v550:FindFirstChild("Torso");

                if Torso then
                    v550 = Torso;
                elseif v550 then
                    v550 = v550:FindFirstChild("HumanoidRootPart");
                end;
            end;

            if v550 then
                local v552 = v550.Position + Vector3.new(0, 1, 0);
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v553 = (workspace_CurrentCamera.CFrame.Position - v552) * Vector3.new(1, 0, 1);

                    if v553.Magnitude >= 0.01 then
                        v552 = v552 + v553.Unit * 0.8;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = v552;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(1.2) + 0.5);
                fire("GazeFlare", Attachment, {
                    Scale = 0.7,
                    Colour = u547
                });
            end;

            local v554 = v;

            if v554 then
                v554 = v554:FindFirstChild("HumanoidRootPart");
            end;

            local v555;

            if v554 then
                local Position = v554.Position;
                local X = Position.X;
                local v556 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
                v555 = Vector3.new(X, v556 and v556.Position.Y or Position.Y - 3, Position.Z);
            else
                v555 = nil;
            end;

            if v555 then
                runeRing(v555, 5, 1.1, u547);
            end;
        end);
    end;
end;

function u1.UnderGazeLand(u557, u558) -- Line: 1607
    -- upvalues: eyeOf (copy), FX (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), Color3_fromRGB_ret (copy)
    local u559;

    if u558 then
        u559 = u558.Hero;
    else
        u559 = u558;
    end;

    local v560;

    if u558 then
        v560 = u558.Source;
    else
        v560 = u558;
    end;

    local v561 = eyeOf(v560);
    u557.GazeLanded = u557.GazeLanded or {};

    if u559 then
        u557.GazeLanded[u559] = os.clock();
    end;

    local v562;

    if u559 then
        v562 = u559:FindFirstChild("HumanoidRootPart");
    else
        v562 = u559;
    end;

    if v562 then
        v560 = v562;
    elseif v560 then
        v560 = v560:FindFirstChild("HumanoidRootPart");
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcGazeBeam");
    end;

    if Under and v560 then
        u557:PlayOnBeat(Under, v560, 0.3);
    end;

    if v561 then
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v561;
        Attachment.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
        fire("GazeFlare", Attachment, {
            Scale = 1.4
        });
        local v563 = Color3_fromRGB_ret2;

        if Attachment and Attachment.Parent then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = v563;
            PointLight.Range = 22;
            PointLight.Shadows = false;
            PointLight.Parent = Attachment;
            PointLight.Brightness = 3.4;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
        end;
    end;

    u557:UnderGazeBeam(v561, u559, 0.3, 1.35, 9);
    GameSpeed.Delay(0.34, function() -- Line: 1622
        -- upvalues: u557 (copy), u559 (copy), GameSpeed (ref), fire (ref), u558 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
        local v564 = u557;
        local v565 = u559;
        local v566 = v564.BodyPart and v564:BodyPart(v565);

        if v566 then
            v565 = v566;
        elseif v565 then
            local Torso = v565:FindFirstChild("Torso");

            if Torso then
                v565 = Torso;
            elseif v565 then
                v565 = v565:FindFirstChild("HumanoidRootPart");
            end;
        end;

        if v565 then
            local Position = v565.Position;
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if workspace_CurrentCamera then
                local v567 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                if v567.Magnitude >= 0.01 then
                    Position = Position + v567.Unit * 0.8;
                end;
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Position;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
            local v568 = {
                Count = 18
            };
            v568.Colour = (u558 and u558.Kind) == "Vael" and Color3_fromRGB_ret or Color3_fromRGB_ret2;
            fire("RuneShards", Attachment, v568);
            local Position2 = v565.Position;
            local workspace_CurrentCamera2 = workspace.CurrentCamera;

            if workspace_CurrentCamera2 then
                local v569 = (workspace_CurrentCamera2.CFrame.Position - Position2) * Vector3.new(1, 0, 1);

                if v569.Magnitude >= 0.01 then
                    Position2 = Position2 + v569.Unit * 0.3;
                end;
            end;

            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = Position2;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(2) + 0.5);
            fire("HexSmoke", Attachment2, {
                Scale = 0.8
            });
        end;

        local v570 = u557;

        if v570.CameraShake then
            v570:CameraShake(0.6, GameSpeed.Time(0.3));
        end;
    end);
end;

function u1.UnderGazeBreak(u571, p572) -- Line: 1633
    -- upvalues: eyeOf (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), FX (copy), GameSpeed (copy), fire (copy), TweenService (copy)
    local v573;

    if p572 then
        v573 = p572.Source;
    else
        v573 = p572;
    end;

    local u574 = eyeOf(v573);
    local v575;

    if p572 then
        v575 = p572.Kind;
    else
        v575 = p572;
    end;

    local u576 = v575 == "Vael" and Color3_fromRGB_ret or Color3_fromRGB_ret2;
    local v577;

    if p572 then
        v577 = p572.Source;
    else
        v577 = p572;
    end;

    if v577 then
        v577 = v577:FindFirstChild("HumanoidRootPart");
    end;

    if not v577 then
        if p572 then
            v577 = p572.Source;
        else
            v577 = p572;
        end;
    end;

    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("UcGazeBeam");
    end;

    if Under and v577 then
        u571:PlayOnBeat(Under, v577, 0.3);
    end;

    for i, v in ipairs(p572 and p572.Heroes or {}) do
        GameSpeed.Delay(0.25 + (i - 1) * 0.06, function() -- Line: 1638
            -- upvalues: u571 (copy), u574 (copy), v (copy), fire (ref), GameSpeed (ref), u576 (copy), TweenService (ref)
            u571:UnderThread(u574, v, 0.35, 1.3);
            local v578 = u571;
            local v579 = v;
            local v580 = v578.BodyPart and v578:BodyPart(v579);

            if v580 then
                v579 = v580;
            elseif v579 then
                local Torso = v579:FindFirstChild("Torso");

                if Torso then
                    v579 = Torso;
                elseif v579 then
                    v579 = v579:FindFirstChild("HumanoidRootPart");
                end;
            end;

            if v579 then
                local Position = v579.Position;
                local workspace_CurrentCamera = workspace.CurrentCamera;

                if workspace_CurrentCamera then
                    local v581 = (workspace_CurrentCamera.CFrame.Position - Position) * Vector3.new(1, 0, 1);

                    if v581.Magnitude >= 0.01 then
                        Position = Position + v581.Unit * 0.8;
                    end;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = Position;
                Attachment.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment, GameSpeed.Time(1.2) + 0.5);
                fire("GazeFlare", Attachment, {
                    Scale = 0.9,
                    Colour = u576
                });
                local Position2 = v579.Position;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.WorldPosition = Position2;
                Attachment2.Parent = workspace.Terrain;
                game.Debris:AddItem(Attachment2, GameSpeed.Time(1) + 0.5);
                local v582 = u576;

                if Attachment2 then
                    if not Attachment2.Parent then
                        return;
                    end;

                    local PointLight = Instance.new("PointLight");
                    PointLight.Color = v582;
                    PointLight.Range = 12;
                    PointLight.Shadows = false;
                    PointLight.Parent = Attachment2;
                    PointLight.Brightness = 1.8;
                    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.4), {
                        Brightness = 0
                    }):Play();
                    game.Debris:AddItem(PointLight, GameSpeed.Time(0.4) + 0.1);
                end;
            end;
        end);
    end;
end;

function u1.UnderGazeLift(p583, p584) -- Line: 1649
    -- upvalues: fire (copy), GameSpeed (copy), Color3_fromRGB_ret2 (copy)
    for _, v in ipairs(p584 and p584.Heroes or {}) do
        local v585;

        if v then
            v585 = v:FindFirstChild("Head");

            if not v585 then
                if v then
                    v585 = v:FindFirstChild("HumanoidRootPart");
                else
                    v585 = v;
                end;
            end;
        else
            v585 = v;
        end;

        if v585 then
            local v586 = v585.Position + Vector3.new(0, 3.2, 0);
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v586;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
            fire("Mote", Attachment, {
                Count = 14,
                Colour = Color3_fromRGB_ret2,
                Velocity = { 2, 5 }
            });
        end;
    end;
end;

local function sizeTween(p587, p588, p589, p590, p591) -- Line: 1658
    -- upvalues: TweenService (copy), GameSpeed (copy)
    TweenService:Create(p587, GameSpeed.TweenInfo(p589, p590 or Enum.EasingStyle.Back, p591 or Enum.EasingDirection.Out), {
        Size = p588
    }):Play();
end;

function u1.GazeMarkShow(p592, p593) -- Line: 1662
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Players (copy), sizeTween (copy), RunService (copy), GameSpeed (copy), Color3_fromRGB_ret5 (copy), TweenService (copy)
    p592.GazeMarks = p592.GazeMarks or {};
    local Attribute = p593:GetAttribute("GazeLocked");
    local v594 = p592.GazeMarks[p593];

    if not Attribute or v594 then
        if not Attribute and v594 then
            p592.GazeMarks[p593] = nil;
            v594.Pulse:Disconnect();
            local v595 = p592.GazeLanded and p592.GazeLanded[p593];

            if v595 and os.clock() - v595 < 1.5 then
                v594.Eye.ImageColor3 = Color3_fromRGB_ret5;
                v594.Halo.ImageColor3 = Color3_fromRGB_ret5;
                v594.Halo.ImageTransparency = 0.1;
                sizeTween(v594.Eye, UDim2.fromScale(1.5, 1.5), 0.22, Enum.EasingStyle.Quad);
                TweenService:Create(v594.Eye, GameSpeed.TweenInfo(0.3), {
                    ImageTransparency = 1
                }):Play();
                TweenService:Create(v594.Halo, GameSpeed.TweenInfo(0.3), {
                    ImageTransparency = 1
                }):Play();
            else
                sizeTween(v594.Eye, UDim2.fromScale(1, 0), 0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                TweenService:Create(v594.Halo, GameSpeed.TweenInfo(0.3), {
                    ImageTransparency = 1
                }):Play();
            end;

            game.Debris:AddItem(v594.Gui, GameSpeed.Time(0.4) + 0.1);
        end;

        return;
    end;

    local Head = p593:FindFirstChild("Head");

    if not Head then
        return;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "HeldGazeMark";
    BillboardGui.Size = UDim2.fromScale(3.6, 2.2);
    BillboardGui.StudsOffset = Vector3.new(0, 3.3, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.ResetOnSpawn = false;
    BillboardGui.Adornee = Head;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Halo";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1.5, 2.2);
    ImageLabel.Image = "rbxassetid://133481358746904";
    ImageLabel.ImageTransparency = 0.5;
    ImageLabel.Parent = BillboardGui;
    local ImageLabel2 = Instance.new("ImageLabel");
    ImageLabel2.Name = "Eye";
    ImageLabel2.BackgroundTransparency = 1;
    ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel2.Size = UDim2.fromScale(1, 0);
    ImageLabel2.Image = "rbxassetid://130281187546402";
    ImageLabel2.ScaleType = Enum.ScaleType.Fit;
    ImageLabel2.Parent = BillboardGui;
    local v596 = Attribute == "Vael" and Color3_fromRGB_ret or Color3_fromRGB_ret2;
    ImageLabel2.ImageColor3 = v596;
    ImageLabel.ImageColor3 = v596;
    BillboardGui.Parent = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui") or workspace.Terrain;
    sizeTween(ImageLabel2, UDim2.fromScale(1, 1), 0.32);
    local os_clock_ret = os.clock();
    local v601 = RunService.Heartbeat:Connect(function() -- Line: 1703
        -- upvalues: BillboardGui (copy), os_clock_ret (copy), GameSpeed (ref), ImageLabel (copy)
        if not BillboardGui.Parent then
            return;
        end;

        local v597 = os.clock() - os_clock_ret;
        local v598 = GameSpeed.Time(1);
        local v599 = v597 / math.max(v598, 0.01);
        ImageLabel.ImageTransparency = math.sin(v599 * 4.2) * 0.22 + 0.38;
        local v600 = math.sin(v599 * 2.1) * 0.12 + 3.3;
        BillboardGui.StudsOffset = Vector3.new(0, v600, 0);
    end);
    p592.GazeMarks[p593] = {
        Gui = BillboardGui,
        Eye = ImageLabel2,
        Halo = ImageLabel,
        Pulse = v601
    };
end;

function u1.QuillMarkShow(p602, p603) -- Line: 1731
    -- upvalues: kit (copy), Color3_fromRGB_ret8 (copy), TweenService (copy), GameSpeed (copy), RunService (copy)
    p602.QuillMarks = p602.QuillMarks or {};
    local Attribute = p603:GetAttribute("QuillMarked");
    local v604 = p602.QuillMarks[p603];

    if not Attribute or v604 then
        if not Attribute and v604 then
            p602.QuillMarks[p603] = nil;
            v604.Pulse:Disconnect();
            v604.Glow:Destroy();

            for _, v in ipairs(v604.Quills) do
                for _, child in ipairs(v:GetChildren()) do
                    if child:IsA("BasePart") then
                        TweenService:Create(child, GameSpeed.TweenInfo(0.25), {
                            Transparency = 1
                        }):Play();
                    end;
                end;
            end;

            game.Debris:AddItem(v604.Holder, GameSpeed.Time(0.3) + 0.1);
        end;

        return;
    end;

    local Head = p603:FindFirstChild("Head");
    local v605 = kit("UcQuill");

    if not (Head and (v605 and v605:IsA("Model"))) then
        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "QuillMark";
    local u606 = {};

    for i = 1, 3 do
        local v607 = v605:Clone();
        v607:ScaleTo(0.5);
        v607.Parent = Folder;
        u606[i] = v607;
        local _ = i;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Head;
    Attachment.Position = Vector3.new(0, 3.2, 0);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret8;
    PointLight.Range = 7;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.3), {
        Brightness = 1.1
    }):Play();
    Folder.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u608 = (v605:GetAttribute("Length") or 3.7) / v605:GetScale() * 0.5;
    local os_clock_ret = os.clock();
    local v621 = RunService.RenderStepped:Connect(function() -- Line: 1763
        -- upvalues: Head (copy), os_clock_ret (copy), GameSpeed (ref), u606 (copy), u608 (copy)
        if not Head.Parent then
            return;
        end;

        local v609 = os.clock() - os_clock_ret;
        local v610 = GameSpeed.Time(1);
        local v611 = v609 / math.max(v610, 0.01);
        local math_clamp_ret = math.clamp(v611 / 0.35, 0, 1);
        local Position = Head.Position;
        local v612 = (1 - math_clamp_ret) * 2.5 + 4.4 + math.sin(v611 * 2.4) * 0.18;
        local v613 = Position + Vector3.new(0, v612, 0);

        for i, v in ipairs(u606) do
            local v614 = v611 * 1.1 + (i - 1) * 3.141592653589793 * 2 / 3;
            local v615 = math.cos(v614) * 0.95;
            local v616 = math.sin(v614) * 0.95;
            local v617 = v613 + Vector3.new(v615, 0, v616);
            local v618 = math.cos(v614) * 0.25;
            local v619 = math.sin(v614) * 0.25;
            local v620 = v617 - Vector3.new(0, 1, 0) - Vector3.new(v618, 0, v619);
            v:PivotTo(CFrame.lookAt(v617 + (v617 - v620).Unit * u608 * 0.5, v620));
        end;
    end);
    p602.QuillMarks[p603] = {
        Holder = Folder,
        Pulse = v621,
        Glow = Attachment,
        Quills = u606
    };
end;

function u1.ChainShow(p622, p623) -- Line: 1793
    -- upvalues: kit (copy), Color3_fromRGB_ret11 (copy), TweenService (copy), GameSpeed (copy), fire (copy), mapParams (copy), RunService (copy)
    p622.ChainLinks = p622.ChainLinks or {};
    local Attribute = p623:GetAttribute("Chained");
    local u624 = p622.ChainLinks[p623];

    if typeof(Attribute) ~= "Vector3" or u624 then
        if typeof(Attribute) ~= "Vector3" and u624 then
            p622.ChainLinks[p623] = nil;
            local u625 = GameSpeed.Time(0.25);
            local os_clock_ret = os.clock();
            task.spawn(function() -- Line: 1834
                -- upvalues: u624 (copy), os_clock_ret (copy), u625 (copy), RunService (ref)
                while u624.Link.Parent and os.clock() - os_clock_ret < u625 do
                    local v626 = (os.clock() - os_clock_ret) / u625;
                    local math_clamp_ret = math.clamp(v626, 0, 1);
                    u624.Link.Transparency = NumberSequence.new(math_clamp_ret);
                    RunService.Heartbeat:Wait();
                end;

                u624.Link:Destroy();
                u624.Grip:Destroy();
                u624.Peg:Destroy();
            end);

            if u624.Ring then
                u624.Ring.Enabled = false;
            end;

            if u624.Bolt then
                u624.Bolt.Enabled = false;
            end;

            if u624.Shackle then
                game.Debris:AddItem(u624.Shackle, 2.5);
            end;

            TweenService:Create(u624.Glow, GameSpeed.TweenInfo(0.25), {
                Brightness = 0
            }):Play();
        end;

        return;
    end;

    local v627 = p622.BodyPart and p622:BodyPart(p623);

    if not v627 then
        if p623 then
            v627 = p623:FindFirstChild("Torso");

            if not v627 then
                if p623 then
                    v627 = p623:FindFirstChild("HumanoidRootPart");
                else
                    v627 = p623;
                end;
            end;
        else
            v627 = p623;
        end;
    end;

    local v628 = kit("ChainBeam");

    if not (v627 and v628) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Attribute;
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = v627;
    local v629 = v628:Clone();
    v629.Attachment0 = Attachment;
    v629.Attachment1 = Attachment2;
    v629.Parent = workspace.Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret11;
    PointLight.Range = 12;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.3), {
        Brightness = 1.6
    }):Play();
    local v630 = fire("GazeFlare", Attachment, {
        Rate = 1.6,
        Scale = 0.42,
        Colour = Color3_fromRGB_ret11
    });
    local v631;

    if p623 then
        v631 = p623:FindFirstChild("HumanoidRootPart");
    else
        v631 = p623;
    end;

    local v632;

    if v631 then
        local Position = v631.Position;
        local X = Position.X;
        local v633 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
        v632 = Vector3.new(X, v633 and v633.Position.Y or Position.Y - 3, Position.Z);
    else
        v632 = nil;
    end;

    local v634;

    if v632 then
        v634 = Instance.new("Attachment");
    else
        v634 = v632;
    end;

    local v635;

    if v634 then
        v634.WorldPosition = v632 + Vector3.new(0, 0.12, 0);
        v634.Parent = workspace.Terrain;
        local v636 = {
            Rate = 0.8
        };
        local v637 = kit("RuneRing");
        v636.Scale = 2.6 / (v637 and (v637:IsA("ParticleEmitter") and v637.Size.Keypoints[1].Value) or 1) * 0.574;
        v636.Colour = Color3_fromRGB_ret11;
        v635 = fire("RuneRing", v634, v636);
    else
        v635 = nil;
    end;

    local Attachment3 = Instance.new("Attachment");
    Attachment3.WorldPosition = Attribute;
    Attachment3.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment3, GameSpeed.Time(1.5) + 0.5);
    fire("RuneShards", Attachment3, {
        Count = 12,
        Spread = 70,
        Colour = Color3_fromRGB_ret11
    });
    p622.ChainLinks[p623] = {
        Peg = Attachment,
        Grip = Attachment2,
        Link = v629,
        Glow = PointLight,
        Ring = v635,
        Bolt = v630,
        Shackle = v634
    };
end;

function u1.UnderChainBind(p638, p639) -- Line: 1857
    -- upvalues: mapParams (copy), fire (copy), GameSpeed (copy), Color3_fromRGB_ret11 (copy), TweenService (copy), runeRing (copy)
    for _, v in ipairs(p639 and p639.Heroes or {}) do
        local Attribute = v:GetAttribute("Chained");
        local v640;

        if v then
            v640 = v:FindFirstChild("HumanoidRootPart");
        else
            v640 = v;
        end;

        local v641;

        if v640 then
            local Position = v640.Position;
            local X = Position.X;
            local v642 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            v641 = Vector3.new(X, v642 and v642.Position.Y or Position.Y - 3, Position.Z);
        else
            v641 = nil;
        end;

        if typeof(Attribute) == "Vector3" then
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Attribute;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
            fire("HexBurst", Attachment, {
                Scale = 0.6
            });
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = Attribute;
            Attachment2.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment2, GameSpeed.Time(1.5) + 0.5);
            local v643 = Color3_fromRGB_ret11;

            if Attachment2 and Attachment2.Parent then
                local PointLight = Instance.new("PointLight");
                PointLight.Color = v643;
                PointLight.Range = 16;
                PointLight.Shadows = false;
                PointLight.Parent = Attachment2;
                PointLight.Brightness = 2.6;
                TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6), {
                    Brightness = 0
                }):Play();
                game.Debris:AddItem(PointLight, GameSpeed.Time(0.6) + 0.1);
            end;
        end;

        if v641 then
            runeRing(v641, 4.2, 1.4, Color3_fromRGB_ret11);
        end;
    end;
end;

function u1.UnderChainSnap(p644, p645) -- Line: 1871
    -- upvalues: GameSpeed (copy), FX (copy), fire (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret5 (copy), TweenService (copy)
    local v646;

    if p645 then
        v646 = p645.Hero;
    else
        v646 = p645;
    end;

    if p645 then
        p645 = p645.Anchor;
    end;

    local v647 = p644.BodyPart and p644:BodyPart(v646);

    if v647 then
        v646 = v647;
    elseif v646 then
        local Torso = v646:FindFirstChild("Torso");

        if Torso then
            v646 = Torso;
        elseif v646 then
            v646 = v646:FindFirstChild("HumanoidRootPart");
        end;
    end;

    local v648 = typeof(p645) == "Vector3" and v646 and v646.Position:Lerp(p645, 0.38);

    if v648 then
        p645 = v648;
    elseif v646 then
        p645 = v646.Position or p645;
    end;

    if typeof(p645) ~= "Vector3" then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p645;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("VaelChainSnap");
    end;

    if Under and Attachment then
        p644:PlayOnBeat(Under, Attachment, 0);
    end;

    local Under2 = FX:FindFirstChild("Under");

    if Under2 then
        Under2 = Under2:FindFirstChild("Sounds");
    end;

    if Under2 then
        Under2 = Under2:FindFirstChild("VaelChainSnap");
    end;

    if not Under2 then
        local Under3 = FX:FindFirstChild("Under");

        if Under3 then
            Under3 = Under3:FindFirstChild("Sounds");
        end;

        if Under3 then
            Under3 = Under3:FindFirstChild("UcBreak");
        end;

        if Under3 and Attachment then
            p644:PlayOnBeat(Under3, Attachment, 0);
        end;
    end;

    fire("RuneShards", Attachment, {
        Count = 24,
        Colour = Color3_fromRGB_ret11,
        Velocity = { 16, 30 }
    });
    fire("HexBurst", Attachment, {
        Scale = 0.75
    });
    fire("ChainBits", Attachment, {
        Count = 7,
        Scale = 1.4,
        Velocity = { 10, 20 }
    });
    local v649 = Color3_fromRGB_ret5;

    if Attachment and Attachment.Parent then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = v649;
        PointLight.Range = 16;
        PointLight.Shadows = false;
        PointLight.Parent = Attachment;
        PointLight.Brightness = 3;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.4), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(0.4) + 0.1);
    end;

    if p644.CameraShake then
        p644:CameraShake(0.35, GameSpeed.Time(0.18));
    end;
end;

function u1.UnderCoilRise(p650, p651) -- Line: 1891
    -- upvalues: heroes (copy), mapParams (copy), runeRing (copy), Color3_fromRGB_ret3 (copy), GameSpeed (copy), fire (copy)
    for _, v in ipairs((heroes())) do
        local v652;

        if v then
            v652 = v:FindFirstChild("HumanoidRootPart");
        else
            v652 = v;
        end;

        local v653;

        if v652 then
            local Position = v652.Position;
            local X = Position.X;
            local v654 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            v653 = Vector3.new(X, v654 and v654.Position.Y or Position.Y - 3, Position.Z);
        else
            v653 = nil;
        end;

        if v653 then
            runeRing(v653, 6.5, 1.6, Color3_fromRGB_ret3);
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = v653 + Vector3.new(0, 0.3, 0);
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
            fire("Grit", Attachment, {
                Scale = 0.7,
                Count = 8
            });
        end;
    end;
end;

function u1.UnderVaelFlee(p655, p656) -- Line: 1901
    -- upvalues: GameSpeed (copy), FX (copy), fire (copy), Color3_fromRGB_ret (copy), TweenService (copy), mapParams (copy), runeRing (copy), Color3_fromRGB_ret5 (copy)
    if p656 then
        p656 = p656.Magister;
    end;

    local v657;

    if p656 then
        v657 = p656:FindFirstChild("HumanoidRootPart");
    else
        v657 = p656;
    end;

    if not v657 then
        return;
    end;

    local Position = v657.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2) + 0.5);
    local Under = FX:FindFirstChild("Under");

    if Under then
        Under = Under:FindFirstChild("Sounds");
    end;

    if Under then
        Under = Under:FindFirstChild("VaelDisrupt");
    end;

    if Under and Attachment then
        p655:PlayOnBeat(Under, Attachment, 0);
    end;

    fire("HexSmoke", Attachment, {
        Scale = 1.8
    });
    fire("RuneShards", Attachment, {
        Count = 26,
        Spread = 70,
        Direction = Enum.NormalId.Top
    });
    fire("HexBurst", Attachment, {
        Scale = 1.4
    });
    local v658 = Color3_fromRGB_ret;

    if Attachment and Attachment.Parent then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = v658;
        PointLight.Range = 26;
        PointLight.Shadows = false;
        PointLight.Parent = Attachment;
        PointLight.Brightness = 3.6;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.8), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(0.8) + 0.1);
    end;

    local v659;

    if p656 then
        v659 = p656:GetAttribute("AimPointCircle");
    else
        v659 = p656;
    end;

    if typeof(v659) == "Vector3" then
        p656 = v659;
    else
        if p656 then
            p656 = p656:FindFirstChild("HumanoidRootPart");
        end;

        if p656 then
            local X = p656.Position.X;
            local Position2 = p656.Position;
            local v660 = workspace:Raycast(Position2 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), (mapParams()));
            p656 = Vector3.new(X, v660 and v660.Position.Y or Position2.Y - 3, p656.Position.Z);
        end;
    end;

    if p656 then
        runeRing(p656, 14, 1, Color3_fromRGB_ret5);
    end;

    if p655.CameraShake then
        p655:CameraShake(0.7, GameSpeed.Time(0.35));
    end;
end;

function u1.HeroMarksWatch(u661) -- Line: 1920
    if u661.HeroMarksWatching then
        return;
    end;

    local Players2 = workspace:FindFirstChild("Players");

    if not Players2 then
        return;
    end;

    u661.HeroMarksWatching = true;

    local function seen(u662) -- Line: 1929
        -- upvalues: u661 (copy)
        if not u662:IsA("Model") then
            return;
        end;

        u662:GetAttributeChangedSignal("GazeLocked"):Connect(function() -- Line: 1933
            -- upvalues: u661 (ref), u662 (copy)
            u661:GazeMarkShow(u662);
        end);
        u662:GetAttributeChangedSignal("Chained"):Connect(function() -- Line: 1936
            -- upvalues: u661 (ref), u662 (copy)
            u661:ChainShow(u662);
        end);
        u662:GetAttributeChangedSignal("QuillMarked"):Connect(function() -- Line: 1939
            -- upvalues: u661 (ref), u662 (copy)
            u661:QuillMarkShow(u662);
        end);
        u661:GazeMarkShow(u662);
        u661:ChainShow(u662);
        u661:QuillMarkShow(u662);
        u662.AncestryChanged:Connect(function() -- Line: 1945
            -- upvalues: u662 (copy), u661 (ref)
            if not u662.Parent then
                local v663 = u661.GazeMarks and u661.GazeMarks[u662];

                if v663 then
                    v663.Pulse:Disconnect();
                    v663.Gui:Destroy();
                    u661.GazeMarks[u662] = nil;
                end;

                local v664 = u661.QuillMarks and u661.QuillMarks[u662];

                if v664 then
                    v664.Pulse:Disconnect();
                    v664.Holder:Destroy();
                    u661.QuillMarks[u662] = nil;
                end;

                local v665 = u661.ChainLinks and u661.ChainLinks[u662];

                if v665 then
                    v665.Link:Destroy();
                    v665.Grip:Destroy();
                    v665.Peg:Destroy();
                    u661.ChainLinks[u662] = nil;
                end;
            end;
        end);
    end;

    Players2.ChildAdded:Connect(seen);

    for _, child in ipairs(Players2:GetChildren()) do
        seen(child);
    end;
end;

function u1.UnderStage(u666, u667, p668) -- Line: 1975
    -- upvalues: flat (copy), u1 (copy)
    local ClientHandler = require(script.Parent.Parent.ClientHandler);

    if u667 == "In" or u667 == "Out" then
        u666.UnderCover = (u666.UnderCover or 0) + 1;
        local UnderCover = u666.UnderCover;
        local u669 = u667 == "In" and "Inside" or "Outside";
        task.delay(5, function() -- Line: 1981
            -- upvalues: u666 (copy), UnderCover (copy), u669 (copy), u667 (copy)
            if u666.UnderCover == UnderCover then
                warn("[UnderFX] no " .. u669 .. " cue after " .. u667 .. ", revealing anyway");
                u666:UnderReveal(u669, true);
            end;
        end);

        if u667 == "In" then
            flat(u666, "SwallowRush", 0.3);
        else
            u666:UnderAmbience(false);
        end;

        if ClientHandler.UIHandler then
            ClientHandler.UIHandler:HandleTransitionFade(true);
        end;
    else
        if u667 == "Inside" or u667 == "Outside" then
            u666.UnderCover = (u666.UnderCover or 0) + 1;
            task.delay(0.15, function() -- Line: 1997
                -- upvalues: u666 (copy), u667 (copy)
                u666:UnderReveal(u667, false);
            end);

            return;
        end;

        if u667 == "Broken" then
            u666:UnderBroken(p668);

            return;
        end;

        if u667 == "PressingDark" then
            u666:UnderPressingDark();

            return;
        end;

        if u667 == "WallsWarn" then
            u666:UnderWalls(false);
            flat(u666, "WallsCreak", 0);

            return;
        end;

        if u667 == "GazeLock" then
            u666:UnderGazeLock(p668);

            return;
        end;

        if u667 == "GazeLand" then
            u666:UnderGazeLand(p668);

            return;
        end;

        if u667 == "GazeBreak" then
            u666:UnderGazeBreak(p668);

            return;
        end;

        if u667 == "GazeLift" then
            u666:UnderGazeLift(p668);

            return;
        end;

        if u667 == "ChainBind" then
            u666:UnderChainBind(p668);

            return;
        end;

        if u667 == "ChainSnap" then
            u666:UnderChainSnap(p668);

            return;
        end;

        if u667 == "CoilRise" then
            u666:UnderCoilRise(p668);

            return;
        end;

        if u667 == "VaelFlee" then
            u666:UnderVaelFlee(p668);

            return;
        end;

        if u667 == "WallsClose" then
            u666:UnderWalls(true);

            return;
        end;

        if u667 == "Mark" then
            u666:UnderMark(p668);

            return;
        end;

        if u667 == "Disrupt" then
            u666:UnderDisrupt(p668);

            return;
        end;

        if u667 == "Unbind" then
            u666:UnderUnbind(p668);

            return;
        end;

        if u667 == "Emerge" then
            u666:UnderEmerge(p668);

            return;
        end;

        if u667 == "Thrash" then
            u666:UnderThrash(p668);

            return;
        end;

        if u667 == "RebindStart" then
            u666:UnderRebindStart(p668);

            return;
        end;

        if u667 == "RebindFire" then
            u666:UnderRebindFire(p668);

            return;
        end;

        if u667 == "RootWakes" then
            u666:UnderRootWakes(p668);

            return;
        end;

        if u667 == "Ride" then
            u666:UnderRide(p668);

            return;
        end;

        if u667 == "RideEnd" then
            u666:UnderRideEnd(p668);

            return;
        end;

        if u667 == "Heave" then
            u666:UnderHeave();

            return;
        end;

        if u667 == "Cleared" then
            u666:UnderCleared(p668);

            return;
        end;

        if u667 == "End" then
            u666:UnderAmbience(false);

            return;
        end;

        if u1.VaelStage and u1.VaelStage[u667] then
            u1.VaelStage[u667](u666, p668 or {});
        end;
    end;
end;

local u670 = {
    Fangs = {
        Spot = "Mouth",
        Brightness = 1.8,
        Range = 16,
        Colour = Color3_fromRGB_ret
    },
    Eyes = {
        Spot = "AimEyes",
        Brightness = 2.4,
        Range = 18,
        Colour = Color3_fromRGB_ret2
    },
    Coil = {
        Spot = "Tail7",
        Fallback = "AimCoil",
        Brightness = 2.2,
        Range = 26,
        Colour = Color3_fromRGB_ret3
    },
    Throat = {
        Spot = "AimThroat",
        Brightness = 2.2,
        Range = 24,
        Colour = Color3_fromRGB_ret
    },
    Rattle = {
        Spot = "Tail13",
        Brightness = 1.5,
        Range = 16,
        Colour = Color3_fromRGB_ret8
    }
};

local function stopGlow(p671) -- Line: 2064
    -- upvalues: TweenService (copy)
    if not p671 then
        return;
    end;

    if p671.Pulse then
        p671.Pulse:Disconnect();
    end;

    for _, v in ipairs(p671.Emitters or {}) do
        if v.Parent then
            v.Enabled = false;
            game.Debris:AddItem(v, 2);
        end;
    end;

    if p671.Light and p671.Light.Parent then
        TweenService:Create(p671.Light, TweenInfo.new(0.35), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(p671.Light, 0.5);
    end;

    if p671.Sound and p671.Sound.Parent then
        TweenService:Create(p671.Sound, TweenInfo.new(0.2), {
            Volume = 0
        }):Play();
        game.Debris:AddItem(p671.Sound, 0.3);
    end;

    for _, v in ipairs(p671.Tinted or {}) do
        if v.Part.Parent then
            TweenService:Create(v.Part, TweenInfo.new(0.35), {
                Color = v.Colour
            }):Play();
            task.delay(0.35, function() -- Line: 2088
                -- upvalues: v (copy)
                if v.Part.Parent then
                    v.Part.Material = v.Material;
                end;
            end);
        end;
    end;
end;

function u1.UnderGlowChanged(p672, p673) -- Line: 2097
    -- upvalues: stopGlow (copy), u670 (copy), RunService (copy), GameSpeed (copy), TweenService (copy), Color3_fromRGB_ret7 (copy), fire (copy), FX (copy)
    p672.UnderGlows = p672.UnderGlows or {};
    local Attribute = p673:GetAttribute("Glowing");
    local v674 = p672.UnderGlows[p673];

    if v674 and v674.Part == Attribute then
        return;
    end;

    p672.UnderGlows[p673] = nil;
    stopGlow(v674);
    local u675;

    if Attribute then
        u675 = u670[Attribute];
    else
        u675 = Attribute;
    end;

    local v676;

    if u675 then
        local Spot = u675.Spot;

        if p673 then
            v676 = p673:FindFirstChild(Spot, true);
        else
            v676 = p673;
        end;

        if not v676 then
            v676 = u675.Fallback;

            if v676 then
                local Fallback = u675.Fallback;

                if p673 then
                    v676 = p673:FindFirstChild(Fallback, true);
                else
                    v676 = p673;
                end;
            end;
        end;
    else
        v676 = u675;
    end;

    if not v676 then
        return;
    end;

    local v677 = {
        Part = Attribute,
        Emitters = {}
    };
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u675.Colour;
    PointLight.Range = u675.Range;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = v676;
    v677.Light = PointLight;
    local os_clock_ret = os.clock();
    v677.Pulse = RunService.Heartbeat:Connect(function() -- Line: 2120
        -- upvalues: os_clock_ret (copy), PointLight (copy), u675 (copy), GameSpeed (ref)
        local v678 = os.clock() - os_clock_ret;
        local math_clamp_ret = math.clamp(v678 / 0.5, 0, 1);
        local v679 = u675.Brightness * math_clamp_ret;
        local v680 = GameSpeed.Time(1);
        local v681 = v678 * 5 / math.max(v680, 0.01);
        PointLight.Brightness = v679 * (math.sin(v681) * 0.25 + 0.75);
    end);

    if Attribute == "Fangs" then
        local Live_Fang = p673:FindFirstChild("Live_Fang");

        if Live_Fang and Live_Fang:IsA("BasePart") then
            v677.Tinted = {
                {
                    Part = Live_Fang,
                    Colour = Live_Fang.Color,
                    Material = Live_Fang.Material
                }
            };
            Live_Fang.Material = Enum.Material.Neon;
            Live_Fang.Color = Color3.fromRGB(236, 228, 255);
            TweenService:Create(Live_Fang, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                Color = Color3_fromRGB_ret7
            }):Play();
        end;

        local Emitters = v677.Emitters;
        local v682 = fire("VenomDrop", v676, {
            Rate = 7,
            Locked = false
        });
        table.insert(Emitters, v682);
        local v683;

        if p673 then
            v683 = p673:FindFirstChild("Snout", true);
        else
            v683 = p673;
        end;

        if v683 then
            local Emitters2 = v677.Emitters;
            local v684 = fire("VenomDrop", v683, {
                Rate = 4
            });
            table.insert(Emitters2, v684);
        end;
    elseif Attribute == "Eyes" then
        local Emitters = v677.Emitters;
        local v685 = fire("GazeFlare", v676, {
            Rate = 1.6,
            Locked = true,
            Scale = 0.9
        });
        table.insert(Emitters, v685);
    elseif Attribute == "Coil" then
        local v686 = p673:FindFirstChild("Tail7") and { "Tail3", "Tail7", "Tail11" } or { "Front4", "Front6", "Front8" };

        for _, v in ipairs(v686) do
            local v687;

            if p673 then
                v687 = p673:FindFirstChild(v, true);
            else
                v687 = p673;
            end;

            if v687 then
                local Emitters = v677.Emitters;
                local v688 = fire("Grit", v687, {
                    Rate = 5,
                    Scale = 0.8
                });
                table.insert(Emitters, v688);
            end;
        end;
    elseif Attribute == "Throat" then
        local v689;

        if p673 then
            v689 = p673:FindFirstChild("Mouth", true);
        else
            v689 = p673;
        end;

        if v689 then
            local Emitters = v677.Emitters;
            local v690 = fire("Suction", v689, {
                Rate = 1.3,
                Locked = true
            });
            table.insert(Emitters, v690);
        end;
    elseif Attribute == "Rattle" then
        local Emitters = v677.Emitters;
        local v691 = fire("BoneChips", v676, {
            Rate = 5,
            Scale = 0.55,
            Spread = 180,
            Velocity = { 2, 6 }
        });
        table.insert(Emitters, v691);
        local Under = FX:FindFirstChild("Under");

        if Under then
            Under = Under:FindFirstChild("Sounds");
        end;

        if Under then
            Under = Under:FindFirstChild("UcQuillRattle");
        end;

        if Under then
            local v692 = Under:Clone();
            v692.Looped = true;
            v692.Parent = v676;
            v692:Play();
            v677.Sound = v692;
        end;
    end;

    p672.UnderGlows[p673] = v677;
end;

function u1.UnderWatchEnemy(u693, u694) -- Line: 2167
    -- upvalues: stopGlow (copy)
    u693.UnderWatched = u693.UnderWatched or {};

    if u693.UnderWatched[u694] or u694:GetAttribute("Name") ~= "Undercoil" then
        return;
    end;

    u693.UnderWatched[u694] = true;
    u694:GetAttributeChangedSignal("Glowing"):Connect(function() -- Line: 2173
        -- upvalues: u693 (copy), u694 (copy)
        u693:UnderGlowChanged(u694);
    end);

    if u694:GetAttribute("Glowing") then
        u693:UnderGlowChanged(u694);
    end;

    u694.AncestryChanged:Connect(function() -- Line: 2179
        -- upvalues: u694 (copy), u693 (copy), stopGlow (ref)
        if not u694.Parent then
            u693.UnderWatched[u694] = nil;
            local v695 = u693.UnderGlows and u693.UnderGlows[u694];

            if v695 then
                u693.UnderGlows[u694] = nil;
                stopGlow(v695);
            end;

            u693:UnderAmbience(false);
        end;
    end);
end;

function u1.VaelHaloWatch(u696, u697) -- Line: 2194
    -- upvalues: RunService (copy), GameSpeed (copy)
    u696.VaelHalos = u696.VaelHalos or {};

    if u696.VaelHalos[u697] or u697:GetAttribute("Name") ~= "Magister Vael" then
        return;
    end;

    local HaloSpin = u697:FindFirstChild("HaloSpin", true);

    if not HaloSpin then
        return;
    end;

    u696.VaelHalos[u697] = true;
    local C0 = HaloSpin.C0;
    local u698 = 0;
    local u699 = nil;
    u699 = RunService.RenderStepped:Connect(function(p700) -- Line: 2207
        -- upvalues: HaloSpin (copy), u697 (copy), u699 (ref), u696 (copy), u698 (ref), GameSpeed (ref), C0 (copy)
        if HaloSpin.Parent and u697.Parent then
            u698 = (u698 + p700 * 0.15707963267948966 * GameSpeed.Get()) % 6.283185307179586;
            HaloSpin.C0 = C0 * CFrame.Angles(0, 0, u698);

            return;
        end;

        u699:Disconnect();
        u696.VaelHalos[u697] = nil;
    end);
end;

local Color3_fromRGB_ret12 = Color3.fromRGB(172, 132, 236);
local Color3_fromRGB_ret13 = Color3.fromRGB(58, 46, 78);
local Color3_fromRGB_ret14 = Color3.fromRGB(236, 120, 150);

local function ritualStones() -- Line: 2222
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("Sanctum", true);
    end;

    if not Map then
        return nil;
    end;

    local v701 = {};

    for i = 1, 3 do
        local v702 = Map:FindFirstChild("RitualStone" .. i .. "_Rune", true);

        if not v702 then
            return nil;
        end;

        local v703 = {
            Rune = v702,
            Light = v702:FindFirstChildOfClass("PointLight"),
            Cracks = {}
        };
        v703.Cracks[1] = Map:FindFirstChild("RitualStone" .. i .. "_Crack" .. 1, true);
        v703.Cracks[2] = Map:FindFirstChild("RitualStone" .. i .. "_Crack" .. 2, true);
        v703.Cracks[3] = Map:FindFirstChild("RitualStone" .. i .. "_Crack" .. 3, true);
        v701[i] = v703;
        local _ = i;
    end;

    return v701;
end;

function u1.PaintRitualStones(p704, p705) -- Line: 2242
    -- upvalues: ritualStones (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret13 (copy), GameSpeed (copy), fire (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    local v706 = ritualStones();

    if not v706 then
        return;
    end;

    local v707 = p705 and p705.Parent and p705:GetAttribute("Walls");
    local v708 = type(v707) == "number" and v707 and v707 or 0;
    p704.RitualCracks = p704.RitualCracks or {};

    for i, v in v706 do
        local v709 = v708 > 0;
        v.Rune.Material = v709 and Enum.Material.Neon or Enum.Material.SmoothPlastic;
        v.Rune.Color = v709 and (v708 == 1 and Color3_fromRGB_ret14 or Color3_fromRGB_ret12) or Color3_fromRGB_ret13;

        if v.Light then
            v.Light.Enabled = v709;
            v.Light.Color = v708 == 1 and Color3_fromRGB_ret14 or Color3_fromRGB_ret12;
        end;

        local v710 = v708 == 1 and 2 or 0;
        local v711 = p704.RitualCracks[i] or 0;
        local v712 = v;

        for i2, v2 in v.Cracks do
            if v2 then
                v2.Transparency = i2 <= v710 and 0 or 1;
            end;
        end;

        if v711 < v710 and v712.Cracks[v710] then
            local Position = v712.Cracks[v710].Position;
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = Position;
            Attachment.Parent = workspace.Terrain;
            game.Debris:AddItem(Attachment, GameSpeed.Time(1.5) + 0.5);
            fire("RuneShards", Attachment, {
                Count = 8,
                Spread = 50,
                Direction = Enum.NormalId.Top
            });
            local v713 = Color3_fromRGB_ret;

            if Attachment and Attachment.Parent then
                local PointLight = Instance.new("PointLight");
                PointLight.Color = v713;
                PointLight.Range = 8;
                PointLight.Shadows = false;
                PointLight.Parent = Attachment;
                PointLight.Brightness = 1.6;
                TweenService:Create(PointLight, GameSpeed.TweenInfo(0.4), {
                    Brightness = 0
                }):Play();
                game.Debris:AddItem(PointLight, GameSpeed.Time(0.4) + 0.1);
            end;
        end;

        p704.RitualCracks[i] = v710;
    end;
end;

function u1.RitualStonesWatch(u714, u715) -- Line: 2274
    u714.RitualWatched = u714.RitualWatched or {};

    if u714.RitualWatched[u715] or u715:GetAttribute("Name") ~= "Magister Vael" then
        return;
    end;

    u714.RitualWatched[u715] = true;
    u714.RitualCracks = {};
    u715:GetAttributeChangedSignal("Walls"):Connect(function() -- Line: 2281, Name: paint
        -- upvalues: u714 (copy), u715 (copy)
        u714:PaintRitualStones(u715);
    end);
    u715.AncestryChanged:Connect(function() -- Line: 2285
        -- upvalues: u715 (copy), u714 (copy)
        if not u715.Parent then
            u714.RitualWatched[u715] = nil;
            u714.RitualCracks = {};
            u714:PaintRitualStones(u715);
        end;
    end);
    u714:PaintRitualStones(u715);
end;

function u1.UnderWatch(u716) -- Line: 2295
    local Enemies = workspace:WaitForChild("Enemies", 30);

    if not Enemies then
        return;
    end;

    Enemies.ChildAdded:Connect(function(u717) -- Line: 2300, Name: seen
        -- upvalues: u716 (copy)
        if u717:IsA("Model") then
            u716:UnderPreloadAnims(u717);
            task.delay(0.2, function() -- Line: 2303
                -- upvalues: u716 (ref), u717 (copy)
                u716:UnderWatchEnemy(u717);
                u716:VaelHaloWatch(u717);
                u716:RitualStonesWatch(u717);
                u716:HeroMarksWatch();
                u716:CrownCoilWatch(u717);
            end);
        end;
    end);

    for _, child in ipairs(Enemies:GetChildren()) do
        if child:IsA("Model") then
            u716:UnderPreloadAnims(child);
            task.delay(0.2, function() -- Line: 2303
                -- upvalues: u716 (copy), child (copy)
                u716:UnderWatchEnemy(child);
                u716:VaelHaloWatch(child);
                u716:RitualStonesWatch(child);
                u716:HeroMarksWatch();
                u716:CrownCoilWatch(child);
            end);
        end;
    end;

    u716:HeroMarksWatch();
end;

function u1.CrownCoilWatch(p718, u719) -- Line: 2319
    -- upvalues: CoilDriver (copy)
    local u720 = nil;

    local function update() -- Line: 2321
        -- upvalues: u719 (copy), u720 (ref), CoilDriver (ref)
        local v721;

        if u719.Parent == nil or u719:GetAttribute("OnCrown") ~= true then
            v721 = false;
        else
            v721 = u719:FindFirstChild("Live_Fang") ~= nil;
        end;

        if v721 and not u720 then
            local RootCrownArena = workspace:FindFirstChild("RootCrownArena");

            if RootCrownArena then
                RootCrownArena = RootCrownArena:FindFirstChild("Below");
            end;

            if RootCrownArena then
                RootCrownArena = RootCrownArena:FindFirstChild("Trunk_Bark");
            end;

            if RootCrownArena then
                u720 = CoilDriver.Attach(u719, {
                    Axis = RootCrownArena.Position
                });
            end;
        elseif not v721 and u720 then
            u720:Detach();
            u720 = nil;
        end;
    end;

    u719:GetAttributeChangedSignal("OnCrown"):Connect(update);
    u719:GetAttributeChangedSignal("CrownSkin"):Connect(function() -- Line: 2336
        -- upvalues: u720 (ref), update (copy)
        if u720 then
            u720:Detach();
            u720 = nil;
        end;

        update();
    end);
    u719.ChildAdded:Connect(function(p722) -- Line: 2343
        -- upvalues: update (copy)
        if p722.Name == "Live_Fang" then
            update();
        end;
    end);
    u719.AncestryChanged:Connect(update);
    update();
end;

local u723 = {};

function u1.UnderPreloadAnims(p724, u725) -- Line: 2354
    -- upvalues: u723 (copy)
    local function load() -- Line: 2355
        -- upvalues: u725 (copy), u723 (ref)
        local Attribute = u725:GetAttribute("PreloadAnims");

        if type(Attribute) ~= "string" or u723[Attribute] then
            return;
        end;

        u723[Attribute] = true;
        local u726 = {};

        for i in string.gmatch(Attribute, "%d+") do
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. i;
            table.insert(u726, Animation);
        end;

        task.spawn(function() -- Line: 2367
            -- upvalues: u726 (copy)
            pcall(function() -- Line: 2368
                -- upvalues: u726 (ref)
                game:GetService("ContentProvider"):PreloadAsync(u726);
            end);
        end);
    end;

    load();
    u725:GetAttributeChangedSignal("PreloadAnims"):Once(load);
end;

local VaelFX = script:FindFirstChild("VaelFX");

if VaelFX then
    local success, result = pcall(function() -- Line: 2379
        -- upvalues: VaelFX (copy), u1 (copy), fire (copy), point (copy), light (copy), cue (copy), flat (copy), shake (copy), kit (copy), sizeOf (copy), rootOf (copy), bodyOf (copy), feetOf (copy), handOf (copy), headOf (copy), slitOf (copy), circleOf (copy), towardCamera (copy), groundBelow (copy), runeRing (copy), beam (copy), heroes (copy), find (copy), posOf (copy)
        require(VaelFX).Bind(u1, {
            fire = fire,
            point = point,
            light = light,
            cue = cue,
            flat = flat,
            shake = shake,
            kit = kit,
            sizeOf = sizeOf,
            rootOf = rootOf,
            bodyOf = bodyOf,
            feetOf = feetOf,
            handOf = handOf,
            headOf = headOf,
            slitOf = slitOf,
            circleOf = circleOf,
            towardCamera = towardCamera,
            groundBelow = groundBelow,
            runeRing = runeRing,
            beam = beam,
            heroes = heroes,
            find = find,
            posOf = posOf
        });
    end);

    if not success then
        warn("[UnderFX] VaelFX bind failed: " .. tostring(result));
    end;
end;

return u1;
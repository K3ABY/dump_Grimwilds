-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local HolyHand = require(game.ReplicatedStorage.Classes.HolyHand);
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(255, 252, 242);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 238, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(246, 212, 140);
local Color3_fromRGB_ret4 = Color3.fromRGB(240, 186, 84);
Color3.fromRGB(236, 244, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(196, 255, 176);
local u1 = {
    Mercy = {
        Transparency = 0.5,
        Brightness = 0.9,
        Page = Color3.fromRGB(240, 246, 255),
        Light = Color3.fromRGB(226, 236, 255)
    },
    Wrath = {
        Transparency = 0.15,
        Brightness = 2,
        Page = Color3.fromRGB(255, 204, 92),
        Light = Color3.fromRGB(255, 196, 96)
    }
};
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 250, 238);
local Color3_fromRGB_ret7 = Color3.fromRGB(206, 213, 226);
local Color3_new_ret = Color3.new(1, 0.8, 0.5);
local Color3_new_ret2 = Color3.new(0.9, 1, 0.9);
local u2 = { {
        Offset = Vector3.new(-2.6, 5.4, 3.8),
        Dir = 1,
        Ground = false,
        H0 = 1,
        H1 = -0.7
    }, {
        Offset = Vector3.new(2.4, 5.9, -3.6),
        Dir = -1,
        Ground = false,
        H0 = 0.8,
        H1 = -0.9
    }, {
        Offset = Vector3.new(3.4, 0, 3.6),
        Dir = -1,
        Ground = true,
        H0 = -1.1,
        H1 = 0.6
    }, {
        Offset = Vector3.new(-3, 0, -3.8),
        Dir = 1,
        Ground = true,
        H0 = -0.9,
        H1 = 0.9
    } };

local function smooth(p3) -- Line: 41
    local math_clamp_ret = math.clamp(p3, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function easeOut(p4, p5) -- Line: 46
    return 1 - (1 - math.clamp(p4, 0, 1)) ^ (p5 or 2);
end;

local function wrathTint(p6) -- Line: 51
    -- upvalues: Color3_new_ret (copy)
    return p6 == "Wrath" and Color3_new_ret or nil;
end;

local function shade(p7, p8) -- Line: 55
    if p8 then
        return Color3.new(p7.R * p8.R, p7.G * p8.G, p7.B * p8.B);
    end;

    return p7;
end;

local function linkFrame(p9, p10, p11) -- Line: 62
    local Unit = (math.abs(p10.Y) > 0.95 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)):Cross(p10).Unit;

    return CFrame.fromMatrix(p9, Unit, p10, Unit:Cross(p10)) * CFrame.Angles(0, p11, 0);
end;

local function samplePath(p12, p13, p14) -- Line: 68
    local v15 = #p13;
    local v16 = 1;

    while v15 - v16 > 1 do
        local v17 = (v16 + v15) // 2;

        if p13[v17] < p14 then
            v16 = v17;
            v17 = v15;
        end;

        v15 = v17;
    end;

    local v18 = p13[v15] - p13[v16];
    local v19 = v18 > 0 and (math.clamp((p14 - p13[v16]) / v18, 0, 1) or 0) or 0;
    local v20 = p12[v15] - p12[v16];
    local v21 = v20.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or v20.Unit;

    return p12[v16]:Lerp(p12[v15], v19), v21;
end;

local v22 = {};

local function holder(p23) -- Line: 91
    -- upvalues: FX (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p23, true);
    end;

    return Priest;
end;

local function ignoreFolder() -- Line: 96
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function newPart(p24, p25) -- Line: 100
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = p24;
    Part.CFrame = p25;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Part;
end;

local function scaleEmitters(p26, p27) -- Line: 114
    if not p27 or p27 == 1 then
        return;
    end;

    for _, descendant in ipairs(p26:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v28 = descendant;
            local v29 = {};

            for _, v in ipairs(descendant.Size.Keypoints) do
                table.insert(v29, NumberSequenceKeypoint.new(v.Time, v.Value * p27, v.Envelope * p27));
            end;

            v28.Size = NumberSequence.new(v29);
            v28.Speed = NumberRange.new(v28.Speed.Min * p27, v28.Speed.Max * p27);
        end;
    end;
end;

local function tint(p30, p31) -- Line: 128
    if not p31 then
        return;
    end;

    for _, descendant in ipairs(p30:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v32 = {};

            for _, v in ipairs(descendant.Color.Keypoints) do
                local Value = v.Value;
                table.insert(v32, ColorSequenceKeypoint.new(v.Time, Color3.new(Value.R * p31.R, Value.G * p31.G, Value.B * p31.B)));
            end;

            descendant.Color = ColorSequence.new(v32);
        end;
    end;
end;

local function setRate(p33, p34) -- Line: 142
    for _, descendant in ipairs(p33:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant.Rate > 0 then
            descendant.Enabled = p34;
        end;
    end;
end;

local function aspectTint(p35) -- Line: 150
    if p35 == "Wrath" then
        return Color3.fromRGB(255, 226, 170);
    end;

    return nil;
end;

function v22.Tome(p36, p37) -- Line: 157
    if not p37 then
        return nil;
    end;

    for _, child in ipairs(p37:GetChildren()) do
        local v38 = child:IsA("Model") and child:FindFirstChild("Off");

        if v38 then
            v38 = v38:FindFirstChild("TomeCenter");
        end;

        if v38 then
            return child, v38;
        end;
    end;

    return nil;
end;

function v22.TomeCenter(p39, p40) -- Line: 169
    local _, v41 = p39:Tome(p40);

    if v41 then
        return v41.WorldPosition, v41;
    end;

    if p40 then
        p40 = p40:FindFirstChild("Left Arm");
    end;

    return p40 and (p40.CFrame * CFrame.new(0, -1, -0.6)).Position or nil;
end;

function v22.RightHand(p42, p43) -- Line: 178
    if p43 then
        p43 = p43:FindFirstChild("Right Arm");
    end;

    return p43 and (p43.CFrame * CFrame.new(0, -1.1, 0)).Position or nil;
end;

function v22.HolyHandWatch(u44) -- Line: 183
    -- upvalues: HolyHand (copy), Players (copy)
    if u44.HolyHands then
        return;
    end;

    local u45 = {};
    u44.HolyHands = u45;

    local function watch(u46) -- Line: 187
        -- upvalues: u45 (copy), u44 (copy), HolyHand (ref)
        local function refresh() -- Line: 188
            -- upvalues: u45 (ref), u46 (copy), u44 (ref), HolyHand (ref)
            local v47 = u45[u46];
            local v48 = u46.Parent and u44:Tome(u46);

            if v48 and not v47 then
                v47 = HolyHand.Attach(u46, u46:GetAttribute("PriestAspect"));
                u45[u46] = v47;
            elseif not v48 and v47 then
                v47:Destroy();
                u45[u46] = nil;
                v47 = nil;
            end;

            if v47 then
                v47:SetActive((u46:GetAttribute("Health") or 1) > 0);
            end;
        end;

        u46.ChildAdded:Connect(function(p49) -- Line: 203
            -- upvalues: refresh (copy), u44 (ref)
            if p49:IsA("Model") then
                task.defer(refresh);

                if p49.Name == "LightWings" then
                    u44:PriestWingsTrack(p49);
                end;
            end;
        end);
        u46.ChildRemoved:Connect(function(p50) -- Line: 211
            -- upvalues: refresh (copy)
            if p50:IsA("Model") then
                task.defer(refresh);
            end;
        end);
        u46:GetAttributeChangedSignal("Health"):Connect(refresh);
        u46:GetAttributeChangedSignal("PriestAspect"):Connect(function() -- Line: 217
            -- upvalues: u45 (ref), u46 (copy)
            local v51 = u45[u46];

            if v51 then
                v51:SetAspect(u46:GetAttribute("PriestAspect"));
            end;
        end);
        u46.AncestryChanged:Connect(function(p52, p53) -- Line: 223
            -- upvalues: u45 (ref), u46 (copy)
            if p53 then
                return;
            end;

            local v54 = u45[u46];

            if v54 then
                v54:Destroy();
                u45[u46] = nil;
            end;
        end);
        local LightWings = u46:FindFirstChild("LightWings");

        if LightWings then
            u44:PriestWingsTrack(LightWings);
        end;

        task.defer(refresh);
    end;

    local function track(p55) -- Line: 237
        -- upvalues: watch (copy)
        if p55.Character then
            watch(p55.Character);
        end;

        p55.CharacterAdded:Connect(watch);
    end;

    for _, v in ipairs(Players:GetPlayers()) do
        if v.Character then
            watch(v.Character);
        end;

        v.CharacterAdded:Connect(watch);
    end;

    Players.PlayerAdded:Connect(track);
end;

function v22.HolyHandFlare(u56, u57, p58, u59) -- Line: 249
    -- upvalues: GameSpeed (copy)
    local v60 = u56.HolyHands and u56.HolyHands[u57];

    if v60 then
        u56:PlaySoundOnBeat("HandFlare", v60.Arm, (math.max(0, p58 or 0)));
    end;

    GameSpeed.Delay(math.max(0, p58 or 0), function() -- Line: 254
        -- upvalues: u56 (copy), u57 (copy), u59 (copy)
        local v61 = u56.HolyHands and u56.HolyHands[u57];

        if v61 then
            v61:Flare(u59);
        end;
    end);
end;

function v22.HolyAt(p62, p63, p64, p65, p66) -- Line: 262
    -- upvalues: FX (copy), scaleEmitters (copy), tint (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p63, true);
    end;

    if not Priest then
        return nil;
    end;

    local v67 = p62:PlaceEffect(Priest, workspace.Terrain, p64 * Priest.CFrame);
    scaleEmitters(v67, p65);
    tint(v67, p66);
    p62:TriggerEmitters(v67);

    return v67;
end;

function v22.HolyOn(p68, p69, p70, p71, p72, p73) -- Line: 272
    -- upvalues: FX (copy), scaleEmitters (copy), tint (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p69, true);
    end;

    if not (Priest and (p70 and p70.Parent)) then
        return nil;
    end;

    local v74 = Priest:Clone();
    scaleEmitters(v74, p72);
    tint(v74, p73);
    v74.Parent = p70;
    v74.WorldCFrame = CFrame.new(p70.Position) * (p71 or CFrame.new());
    game.Debris:AddItem(v74, v74:GetAttribute("Lifetime") or 2);
    p68:TriggerEmitters(v74);

    return v74;
end;

function v22.SphereEmit(p75, p76, u77, p78, u79, p80, p81) -- Line: 285
    -- upvalues: FX (copy), scaleEmitters (copy), tint (copy), GameSpeed (copy), RunService (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p76, true);
    end;

    local v82 = u77();

    if not (Priest and v82) then
        return;
    end;

    local Vector3_new_ret = Vector3.new(p78 * 2, p78 * 2, p78 * 2);
    local CFrame_new_ret = CFrame.new(v82);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3_new_ret;
    Part.CFrame = CFrame_new_ret;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    Part.Shape = Enum.PartType.Ball;

    for _, child in ipairs(Priest:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            local v83 = child:Clone();

            if v83:GetAttribute("EmitDuration") then
                v83:SetAttribute("EmitDuration", u79);
            end;

            v83.Parent = Part;
        end;
    end;

    scaleEmitters(Part, p80);
    tint(Part, p81);
    p75:TriggerEmitters(Part);
    local u84 = GameSpeed.Clock();
    local u85 = nil;
    u85 = RunService.Heartbeat:Connect(function() -- Line: 305
        -- upvalues: u77 (copy), Part (copy), GameSpeed (ref), u84 (copy), u79 (copy), u85 (ref)
        local v86 = u77();

        if v86 then
            Part.CFrame = CFrame.new(v86);
        end;

        if GameSpeed.Clock() - u84 > u79 + 0.6 then
            u85:Disconnect();
            Part:Destroy();
        end;
    end);
end;

function v22.HolyBeam(p87, u88, u89, u90, u91, u92, p93, u94) -- Line: 317
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), GameSpeed (copy), RunService (copy)
    local u95 = u88();
    local CFrame_new_ret = CFrame.new(u95);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame_new_ret;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local CFrame_new_ret2 = CFrame.new(u95);
    local Part2 = Instance.new("Part");
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Transparency = 1;
    Part2.Size = Vector3.new(0.2, 0.2, 0.2);
    Part2.CFrame = CFrame_new_ret2;
    Part2.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local CFrame_new_ret3 = CFrame.new(u95);
    local Part3 = Instance.new("Part");
    Part3.Anchored = true;
    Part3.CanCollide = false;
    Part3.CanQuery = false;
    Part3.CanTouch = false;
    Part3.CastShadow = false;
    Part3.Transparency = 1;
    Part3.Size = Vector3.new(0.2, 0.2, 0.2);
    Part3.CFrame = CFrame_new_ret3;
    Part3.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    Part3.Shape = Enum.PartType.Cylinder;
    Part3.Material = Enum.Material.Neon;
    Part3.Color = p93 and Color3.fromRGB(255, 226, 160) or Color3.fromRGB(255, 248, 232);
    Part3.Transparency = 0.45;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = Part2;
    local v96 = p93 and Color3_fromRGB_ret4 or Color3_fromRGB_ret3;
    local v97 = {
        {
            Texture = "rbxassetid://124981756847171",
            Scale = 1.9,
            Transparency = 0.18,
            Speed = 0,
            Brightness = 1.9,
            Z = 0,
            Colour = v96,
            Mode = Enum.TextureMode.Stretch
        },
        {
            Texture = "rbxassetid://132186837978261",
            Scale = 1.05,
            Transparency = 0.1,
            Speed = -7,
            Brightness = 1.3,
            Z = 0.5,
            Length = 2.6,
            Colour = Color3.fromRGB(255, 246, 226),
            Mode = Enum.TextureMode.Wrap
        },
        {
            Texture = "rbxassetid://124981756847171",
            Scale = 0.75,
            Transparency = 0,
            Speed = 0,
            Brightness = 2,
            Z = 1,
            Colour = Color3_fromRGB_ret,
            Mode = Enum.TextureMode.Stretch
        }
    };
    local u98 = {};

    for _, v in ipairs(v97) do
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = Attachment;
        Beam.Attachment1 = Attachment2;
        Beam.Texture = v.Texture;
        Beam.TextureMode = v.Mode;
        Beam.TextureLength = v.Mode == Enum.TextureMode.Wrap and (u90 * (v.Length or 1) or 1) or 1;
        Beam.TextureSpeed = v.Speed;
        Beam.FaceCamera = true;
        Beam.LightEmission = 1;
        Beam.LightInfluence = 0;
        Beam.Brightness = v.Brightness;
        Beam.Segments = 1;
        Beam.Color = ColorSequence.new(v.Colour);
        Beam.Transparency = NumberSequence.new(v.Transparency);
        Beam.Width0 = 0;
        Beam.Width1 = 0;
        Beam.ZOffset = v.Z;
        Beam.Parent = Part;
        table.insert(u98, {
            Beam = Beam,
            Scale = v.Scale
        });
    end;

    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://78232528130435";
    ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4;
    ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot;
    ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Front;
    ParticleEmitter.Size = NumberSequence.new(u90 * 0.45, u90 * 0.75);
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.7, 0.45), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret, v96);
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Brightness = 2;
    ParticleEmitter.Lifetime = NumberRange.new(0.22);
    ParticleEmitter.Rate = 28;
    ParticleEmitter.Speed = NumberRange.new(60);
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Parent = Attachment;
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Texture = "rbxassetid://90763593059092";
    ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityParallel;
    ParticleEmitter2.Rotation = NumberRange.new(90);
    ParticleEmitter2.Size = NumberSequence.new(0.4, 0.05);
    ParticleEmitter2.Color = ColorSequence.new(Color3_fromRGB_ret, v96);
    ParticleEmitter2.LightEmission = 1;
    ParticleEmitter2.LightInfluence = 0;
    ParticleEmitter2.Brightness = 2;
    ParticleEmitter2.Lifetime = NumberRange.new(0.15, 0.35);
    ParticleEmitter2.Speed = NumberRange.new(8, 18);
    ParticleEmitter2.SpreadAngle = Vector2.new(180, 180);
    ParticleEmitter2.Drag = 3;
    ParticleEmitter2.Rate = 140;
    ParticleEmitter2.Enabled = false;
    ParticleEmitter2.Parent = Part3;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Range = u90 * 6;
    PointLight.Brightness = 0;
    PointLight.Parent = Part2;
    local u99 = GameSpeed.Clock();
    local u100 = false;
    local u101 = nil;
    local u102 = nil;
    u102 = RunService.Heartbeat:Connect(function() -- Line: 401
        -- upvalues: GameSpeed (ref), u99 (copy), u88 (copy), u95 (copy), u101 (ref), u89 (copy), u91 (copy), u90 (copy), u92 (copy), Part (copy), Part2 (copy), u98 (copy), Part3 (copy), PointLight (copy), u100 (ref), ParticleEmitter (copy), ParticleEmitter2 (copy), u94 (copy), u102 (ref)
        local v103 = GameSpeed.Clock() - u99;
        local v104 = u88() or u95;
        local v105 = u101 or u89();
        local math_clamp_ret = math.clamp(v103 / u91, 0, 1);
        local v106 = 1 - (1 - math_clamp_ret) ^ 2;
        local v107 = v104:Lerp(v105, v106);
        local v108;

        if v103 < u91 then
            v108 = u90 * (v106 * 0.65 + 0.35);
        elseif v103 < u91 + u92 then
            v108 = u90 * (math.sin(v103 * 50) * 0.06 + 1 + math.sin(v103 * 21) * 0.04);
        else
            v108 = u90 * (1 - math.clamp((v103 - u91 - u92) / 0.24, 0, 1)) ^ 1.6;
        end;

        if (v105 - v104).Magnitude > 0.05 then
            Part.CFrame = CFrame.lookAt(v104, v105);
        end;

        Part2.CFrame = CFrame.new(v107);

        for _, v in ipairs(u98) do
            v.Beam.Width0 = v108 * v.Scale * 0.6;
            v.Beam.Width1 = v108 * v.Scale;
        end;

        local Magnitude = (v107 - v104).Magnitude;

        if Magnitude > 0.05 then
            Part3.Size = Vector3.new(Magnitude, v108 * 0.3, v108 * 0.3);
            Part3.CFrame = CFrame.lookAt((v104 + v107) / 2, v107) * CFrame.Angles(0, 1.5707963267948966, 0);
        end;

        PointLight.Brightness = 5 * (v108 / u90);

        if math_clamp_ret >= 1 and not u100 then
            u100 = true;
            u101 = v105;
            ParticleEmitter.Speed = NumberRange.new(math.max(Magnitude, 1) / 0.22);
            ParticleEmitter.Enabled = true;
            ParticleEmitter2.Enabled = true;

            if u94 then
                task.spawn(u94, v105);
            end;
        end;

        if u91 + u92 < v103 then
            ParticleEmitter.Enabled = false;
            ParticleEmitter2.Enabled = false;
        end;

        if u91 + u92 + 0.24 <= v103 then
            u102:Disconnect();

            for _, v in ipairs(u98) do
                v.Beam:Destroy();
            end;

            Part3:Destroy();
            game.Debris:AddItem(Part, 0.4);
            game.Debris:AddItem(Part2, 0.1);
        end;
    end);
end;

function v22.HolyFlash(p109, p110, p111, p112, p113, p114) -- Line: 456
    -- upvalues: Color3_fromRGB_ret2 (copy), TweenService (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p110;
    Attachment.Parent = workspace.Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p114 or Color3_fromRGB_ret2;
    PointLight.Range = p111;
    PointLight.Brightness = p112;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p113, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, p113 + 0.2);
end;

function v22.HolyStrike(p115, p116, p117, p118, p119) -- Line: 469
    local v120 = p115:BodyPart(p116);
    local v121;

    if p116 then
        v121 = p116:FindFirstChild("HumanoidRootPart");
    else
        v121 = p116;
    end;

    if not v120 then
        return;
    end;

    p115:HolyAt("HolyImpact", CFrame.new(v120.Position), p117, p118);

    if v121 then
        p115:HolyAt("HolyGround", p115:GroundCFrame(v121, { p116 }), p117, p118);
    end;

    p115:HolyFlash(v120.Position, 14 * (p117 or 1), 4, 0.4);

    if p119 then
        p115:CameraShake(p119, 0.2);
    end;
end;

function v22.SizeScale(p122, p123) -- Line: 483
    if not (p123 and p123:IsA("Model")) then
        return 1;
    end;

    local success, result = pcall(p123.GetExtentsSize, p123);

    return not success and 1 or math.clamp(result.Y / 5.2, 1, 2.2);
end;

function v22.TargetGround(p124, p125) -- Line: 494
    local v126;

    if p125 then
        v126 = p125:FindFirstChild("HumanoidRootPart");
    else
        v126 = p125;
    end;

    if v126 then
        return p124:GroundCFrame(v126, { p125 });
    end;

    return nil;
end;

function v22.Place(u127, p128, u129, p130, u131, p132) -- Line: 502
    -- upvalues: FX (copy), scaleEmitters (copy), tint (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p128, true);
    end;

    if not (Priest and u129) then
        return nil;
    end;

    local u133 = p130 or 1;
    local u134 = p132 or {};
    local u135 = {};

    local function put(p136, p137) -- Line: 510
        -- upvalues: put (copy), u133 (ref), u129 (copy), scaleEmitters (ref), tint (ref), u131 (copy), u134 (ref), u127 (copy), u135 (copy)
        local v138 = p136:GetAttribute("Lifetime") or (p137 or 2);

        if p136:IsA("Folder") then
            for _, child in ipairs(p136:GetChildren()) do
                put(child, v138);
            end;

            return;
        end;

        if not (p136:IsA("Attachment") or p136:IsA("BasePart")) then
            return;
        end;

        local v139 = CFrame.new(p136.CFrame.Position * u133) * p136.CFrame.Rotation;
        local v140 = p136:Clone();

        if v140:IsA("BasePart") then
            v140.Size = p136.Size * u133;
            v140.CFrame = u129 * v139;
            v140.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        else
            v140.Parent = workspace.Terrain;
            v140.WorldCFrame = u129 * v139;
        end;

        scaleEmitters(v140, u133);
        tint(v140, u131);

        for _, descendant in ipairs(v140:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                if u134.NoCracks and descendant:GetAttribute("Crack") then
                    descendant:SetAttribute("EmitCount", nil);
                end;

                local v141 = u134.Counts and u134.Counts[descendant.Name];

                if v141 then
                    descendant:SetAttribute("EmitCount", v141);
                end;
            end;
        end;

        if u134.Prepare then
            u134.Prepare(v140);
        end;

        game.Debris:AddItem(v140, v138);
        u127:TriggerEmitters(v140);
        table.insert(u135, {
            Item = v140,
            Offset = v139
        });
    end;

    put(Priest);

    return u135;
end;

function v22.Follow(p142, u143, u144, u145) -- Line: 555
    -- upvalues: GameSpeed (copy), RunService (copy)
    if not u143 then
        return;
    end;

    local u146 = GameSpeed.Clock();
    local u147 = nil;
    u147 = RunService.Heartbeat:Connect(function() -- Line: 561
        -- upvalues: GameSpeed (ref), u146 (copy), u144 (copy), u143 (copy), u145 (copy), u147 (ref)
        local v148 = GameSpeed.Clock() - u146;
        local v149 = u144(v148);
        local v150 = false;

        for _, v in ipairs(u143) do
            local Item = v.Item;

            if Item.Parent then
                v150 = true;

                if v149 then
                    if Item:IsA("Attachment") then
                        Item.WorldCFrame = v149 * v.Offset;
                    else
                        Item.CFrame = v149 * v.Offset;
                    end;
                end;
            end;
        end;

        if u145 <= v148 or not v150 then
            u147:Disconnect();
        end;
    end);
end;

function v22.GatherAt(p151, u152, u153, p154, p155) -- Line: 584
    -- upvalues: FX (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild("HandGather", true);
    end;

    local v156 = u152();

    if not (Priest and v156) then
        return;
    end;

    local u157 = p154 / (Priest:GetAttribute("Radius") or 2.2);
    p151:Follow(p151:Place("HandGather", CFrame.new(v156), 1, p155, {
        Prepare = function(p158) -- Line: 592, Name: Prepare
            -- upvalues: u157 (copy), u153 (copy)
            if p158:IsA("BasePart") then
                p158.Size = p158.Size * u157;
            end;

            for _, descendant in ipairs(p158:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    if p158:IsA("BasePart") then
                        descendant.Speed = NumberRange.new(descendant.Speed.Min * u157, descendant.Speed.Max * u157);
                    end;

                    if descendant:GetAttribute("EmitDuration") then
                        descendant:SetAttribute("EmitDuration", u153 + (p158:IsA("Attachment") and 0.05 or 0));
                    end;
                end;
            end;
        end
    }), function() -- Line: 608
        -- upvalues: u152 (copy)
        local v159 = u152();

        if v159 then
            v159 = CFrame.new(v159);
        end;

        return v159;
    end, u153 + 0.4);
end;

function v22.PageBloom(p160, p161, p162, p163) -- Line: 614
    local _, v164 = p160:Tome(p161);

    if v164 then
        p160:HolyOn("PageBloom", v164.Parent, CFrame.new(v164.WorldPosition - v164.Parent.Position), p162, p163);
    end;
end;

function v22.HolyRay(p165, p166, u167, u168, u169, u170, u171, u172, p173) -- Line: 621
    -- upvalues: FX (copy), GameSpeed (copy), shade (copy), RunService (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p166, true);
    end;

    local v174 = u167(0);
    local v175 = u168(0);

    if not (Priest and (v174 and v175)) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v174;
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = v175;
    Attachment2.Parent = workspace.Terrain;
    local u176 = Priest:Clone();
    u176.Attachment0 = Attachment;
    u176.Attachment1 = Attachment2;
    u176.TextureSpeed = Priest.TextureSpeed * GameSpeed.Get();

    if p173 then
        u176.Color = ColorSequence.new(shade(Priest.Color.Keypoints[1].Value, p173));
    end;

    u176.Width0 = 0;
    u176.Width1 = 0;
    u176.Parent = Attachment;
    local Texture = Priest.Texture;
    local Attribute = Priest:GetAttribute("AltTexture");
    local u177 = Priest:GetAttribute("Swap") or 0.05;
    local u178 = GameSpeed.Clock();
    local u179 = nil;

    local function update() -- Line: 648
        -- upvalues: GameSpeed (ref), u178 (copy), u169 (copy), Attachment (copy), u179 (ref), Attachment2 (copy), u167 (copy), u168 (copy), u170 (copy), u176 (copy), u171 (copy), u172 (copy), Attribute (copy), u177 (copy), Texture (copy)
        local v180 = GameSpeed.Clock() - u178;

        if u169 <= v180 or not Attachment.Parent then
            if u179 then
                u179:Disconnect();
            end;

            Attachment:Destroy();
            Attachment2:Destroy();

            return;
        end;

        local v181 = v180 / u169;
        local v182 = u167(v180);
        local v183 = u168(v180);

        if v182 then
            Attachment.WorldPosition = v182;
        end;

        if v183 then
            Attachment2.WorldPosition = v183;
        end;

        local math_max_ret = math.max(0, u170(v180, v181));
        u176.Width0 = math_max_ret;
        u176.Width1 = math_max_ret;
        local v184 = u171 and (u171(v180, v181) or 1) or 1;
        local math_clamp_ret = math.clamp(v184, 0, 1);

        if u172 then
            local v185 = {};

            for i = 0, 4 do
                local v186 = i / 4;
                local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                local v187 = math_clamp_ret * u172(v186);
                local v188 = 1 - math.clamp(v187, 0, 1);
                table.insert(v185, NumberSequenceKeypoint_new(v186, v188));
                local _ = i;
            end;

            u176.Transparency = NumberSequence.new(v185);
        else
            u176.Transparency = NumberSequence.new(1 - math_clamp_ret);
        end;

        if Attribute then
            u176.Texture = math.floor(v180 / u177) % 2 == 0 and Texture or Attribute;
        end;
    end;

    update();

    if Attachment.Parent then
        u179 = RunService.Heartbeat:Connect(update);
    end;
end;

function v22.HolyImpact(p189, p190, p191, p192, p193) -- Line: 690
    local v194 = p193 or {};
    local v195 = p189:BodyPart(p190);

    if not v195 then
        return;
    end;

    local v196 = (p191 or 1) * p189:SizeScale(p190);
    local v197 = p189:Place("HolyBurst", CFrame.new(v195.Position), v196, p192, {
        Counts = {
            Sparks = v194.Sparks
        }
    });

    if v194.Wrath and v197 then
        for _, v in ipairs(v197) do
            local WrathEmbers = v.Item:FindFirstChild("WrathEmbers");

            if WrathEmbers then
                WrathEmbers:Emit(WrathEmbers:GetAttribute("WrathCount") or 30);
            end;
        end;
    end;

    local v198 = p189:TargetGround(p190);

    if v198 then
        p189:Place("HolyBurstGround", v198, v196, p192, {
            NoCracks = v194.NoCracks
        });
        p189:Place("HolyBurstDust", v198, v196);
    end;

    p189:HolyFlash(v195.Position, math.min(22 * v196, 60), 7, 0.45, Color3.fromRGB(255, 236, 190));
end;

function v22.PriestSmite(u199, u200, u201, p202, p203) -- Line: 714
    -- upvalues: Color3_new_ret (copy), GameSpeed (copy), Random_new_ret (copy)
    local v204 = p202 or 0.94;
    local u205 = p203 == "Wrath";
    local u206;

    if p203 == "Wrath" then
        u206 = Color3_new_ret or nil;
    else
        u206 = nil;
    end;

    local u207 = u199:SizeScale(u201);
    u199:HolyHandFlare(u200, v204 - 0.02);
    u199:PlaySoundOnBeat("SmiteStrike", u199:BodyPart(u201), v204);
    u199:PlaySoundOnBeat("SmiteCrack", u199:BodyPart(u201), v204);
    GameSpeed.Delay(0.05, function() -- Line: 722
        -- upvalues: u199 (copy), u200 (copy), u206 (copy)
        u199:PageBloom(u200, 1, u206);
    end);
    GameSpeed.Delay(math.max(0, v204 - 0.56), function() -- Line: 725
        -- upvalues: u199 (copy), u200 (copy), u206 (copy)
        u199:GatherAt(function() -- Line: 726
            -- upvalues: u199 (ref), u200 (ref)
            return u199:RightHand(u200);
        end, 0.42, 2.2, u206);
    end);
    GameSpeed.Delay(math.max(0, v204 - 0.49), function() -- Line: 730
        -- upvalues: u199 (copy), u201 (copy), u207 (copy), u206 (copy)
        local v208 = u199:TargetGround(u201);

        if v208 then
            u199:Place("SmiteSeal", v208, u207, u206);
        end;
    end);
    GameSpeed.Delay(math.max(0, v204 - 0.1), function() -- Line: 736
        -- upvalues: u199 (copy), u201 (copy), u207 (copy), u206 (copy)
        local v209 = u199:TargetGround(u201);

        if not v209 then
            return;
        end;

        local Position = v209.Position;
        local u210 = Position + Vector3.new(0, 44, 0);
        u199:HolyRay("SmiteShaft", function() -- Line: 743
            -- upvalues: u210 (copy)
            return u210;
        end, function() -- Line: 745
            -- upvalues: Position (copy)
            return Position;
        end, 0.11, function(p211, p212) -- Line: 747
            -- upvalues: u207 (ref)
            return (0.35 + 0.7 * p212) * u207;
        end, function() -- Line: 749
            return 0.7;
        end, nil, u206);
    end);
    GameSpeed.Delay(v204, function() -- Line: 753
        -- upvalues: u199 (copy), u201 (copy), Random_new_ret (ref), u207 (copy), u206 (copy), u205 (copy)
        local v213 = u199:TargetGround(u201);

        if not v213 then
            return;
        end;

        local Position = v213.Position;
        local v214 = Random_new_ret:NextNumber(-1.2, 1.2);
        local u215 = Position + Vector3.new(v214, 44, Random_new_ret:NextNumber(-1.2, 1.2));
        u199:HolyRay("SmiteBolt", function() -- Line: 760
            -- upvalues: u215 (copy)
            return u215;
        end, function() -- Line: 762
            -- upvalues: Position (copy)
            return Position + Vector3.new(0, 0.3, 0);
        end, 0.34, function(p216, p217) -- Line: 764
            -- upvalues: u207 (ref)
            return 3.6 * u207 * (1 - p217 ^ 1.3);
        end, nil, nil, u206);
        u199:HolyRay("SmiteBoltGlow", function() -- Line: 767
            -- upvalues: u215 (copy)
            return u215;
        end, function() -- Line: 769
            -- upvalues: Position (copy)
            return Position;
        end, 0.3, function(p218, p219) -- Line: 771
            -- upvalues: u207 (ref)
            return 5.2 * u207 * (1 - (1 - (1 - math.clamp(p219, 0, 1)) ^ 1.6));
        end, function() -- Line: 773
            return 0.55;
        end, nil, u206);
        u199:HolyImpact(u201, u205 and 1.12 or 1, u206, {
            Sparks = u205 and 40 or 26,
            Wrath = u205
        });
        u199:Place("SmiteMark", v213, u207, u206);
        u199:CameraShake(0.32, 0.28);
    end);
end;

function v22.HealLand(p220, p221, p222) -- Line: 782
    -- upvalues: Color3_fromRGB_ret5 (copy)
    local v223 = p220:BodyPart(p221);
    local v224;

    if p221 then
        v224 = p221:FindFirstChild("HumanoidRootPart");
    else
        v224 = p221;
    end;

    if v224 then
        p220:HolyAt("HealBloom", p220:GroundCFrame(v224, { p221 }), p222);
    end;

    if v223 then
        p220:HolyAt("HealBody", CFrame.new(v223.Position), p222);
        p220:HolyFlash(v223.Position, 10, 2.5, 0.4, Color3_fromRGB_ret5);
    end;
end;

function v22.MendArc(p225, u226, u227, u228, u229) -- Line: 794
    -- upvalues: FX (copy), scaleEmitters (copy), GameSpeed (copy), RunService (copy)
    local u230 = {};

    local function path(p231, p232, p233) -- Line: 796
        -- upvalues: u228 (copy), u227 (copy), u226 (copy)
        local math_clamp_ret = math.clamp(p231 / u228, 0, 1);
        local v234 = u227() or u226;
        local v235 = u226:Lerp(v234, math_clamp_ret);
        local v236 = math.sin(3.141592653589793 * math_clamp_ret) * 2.4;
        local v237 = v235 + Vector3.new(0, v236, 0);

        if p233 > 0 then
            local v238 = v234 - u226;
            local v239 = v238.Magnitude > 0.01 and v238.Unit or Vector3.new(0, 0, -1);
            local v240 = v239:Cross(Vector3.new(0, 1, 0));
            local v241 = v240.Magnitude > 0.01 and v240.Unit or Vector3.new(1, 0, 0);
            local Unit = v241:Cross(v239).Unit;
            local v242 = math_clamp_ret * 3.141592653589793 * 4 + p232;
            local v243 = p233 * math.sin(3.141592653589793 * math_clamp_ret);
            v237 = v237 + (v241 * math.cos(v242) * v243 + Unit * math.sin(v242) * v243);
        end;

        return v237;
    end;

    for i, v in ipairs({ {
            Trail = "MendTrail",
            Phase = 0,
            Radius = 0
        }, {
            Trail = "MendStrand",
            Phase = 0,
            Radius = 0.55
        }, {
            Trail = "MendStrand",
            Phase = 3.141592653589793,
            Radius = 0.55
        } }) do
        local CFrame_new_ret = CFrame.new(u226);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = CFrame_new_ret;
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local Trail = v.Trail;
        local Priest = FX.Skills:FindFirstChild("Priest");

        if Priest then
            Priest = Priest:FindFirstChild(Trail, true);
        end;

        if Priest then
            local v244 = (Priest:GetAttribute("Width") or 1) * u229;
            local Attachment = Instance.new("Attachment");
            Attachment.Position = Vector3.new(0, v244 / 2, 0);
            Attachment.Parent = Part;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Position = Vector3.new(0, -v244 / 2, 0);
            Attachment2.Parent = Part;
            local v245 = Priest:Clone();
            v245.Attachment0 = Attachment;
            v245.Attachment1 = Attachment2;
            v245.Parent = Part;
        end;

        if i == 1 then
            local Priest2 = FX.Skills:FindFirstChild("Priest");

            if Priest2 then
                Priest2 = Priest2:FindFirstChild("MendHead", true);
            end;

            if Priest2 then
                local v246 = Priest2:Clone();
                scaleEmitters(v246, u229);
                v246.CFrame = CFrame.new();
                v246.Parent = Part;
                p225:TriggerEmitters(v246);
            end;
        end;

        u230[i] = {
            Part = Part,
            Head = v
        };
    end;

    local u247 = GameSpeed.Clock();
    local u248 = nil;
    u248 = RunService.Heartbeat:Connect(function() -- Line: 848
        -- upvalues: GameSpeed (ref), u247 (copy), u228 (copy), u230 (copy), path (copy), u229 (copy), u248 (ref)
        local v249 = GameSpeed.Clock() - u247;
        local math_min_ret = math.min(v249, u228);

        for _, v in ipairs(u230) do
            v.Part.CFrame = CFrame.new((path(math_min_ret, v.Head.Phase, v.Head.Radius * u229)));
        end;

        if u228 <= math_min_ret then
            u248:Disconnect();

            for _, v in ipairs(u230) do
                game.Debris:AddItem(v.Part, 0.8);
            end;
        end;
    end);
end;

function v22.MendLand(p250, p251, u252, p253) -- Line: 862
    local v254 = p250:BodyPart(p251);

    if not v254 then
        return;
    end;

    if not p253 then
        p250:PlaySound("HealLand", v254);
    end;

    p250:Place("MendBody", CFrame.new(v254.Position), u252);
    p250:HolyFlash(v254.Position, 18 * u252, 5, 0.55, Color3.fromRGB(170, 255, 180));
    local v255 = p250:TargetGround(p251);

    if not v255 then
        return;
    end;

    p250:Place("MendBloom", v255, u252);
    local Position = v255.Position;

    for i = 0, 2 do
        local u256 = i * 3.141592653589793 * 2 / 3;
        local v257 = 2 * u252;
        local v258 = u256 + 0;
        local CFrame_new = CFrame.new;
        local v259 = math.cos(v258) * v257;
        local v260 = math.sin(v258) * v257;
        p250:Follow(p250:Place("MendSpiral", CFrame_new(Position + Vector3.new(v259, 0.3 * u252, v260)), u252), function(p261) -- Line: 880, Name: spiral
            -- upvalues: u252 (copy), u256 (copy), Position (copy)
            local v262 = (2 - math.clamp(p261 / 0.75, 0, 1) * 1.1) * u252;
            local v263 = u256 + p261 * 10;
            local CFrame_new2 = CFrame.new;
            local v264 = math.cos(v263) * v262;
            local v265 = math.sin(v263) * v262;

            return CFrame_new2(Position + Vector3.new(v264, (0.3 + p261 * 7.5) * u252, v265));
        end, 0.8);
        local _ = i;
    end;

    p250:HolyRay("MendColumn", function() -- Line: 887
        -- upvalues: Position (copy)
        return Position;
    end, function() -- Line: 889
        -- upvalues: Position (copy), u252 (copy)
        return Position + Vector3.new(0, 11 * u252, 0);
    end, 0.7, function(p266, p267) -- Line: 891
        -- upvalues: u252 (copy)
        return 3.4 * u252 * (p267 < 0.12 and p267 / 0.12 or (1 - (p267 - 0.12) / 0.88) ^ 1.2);
    end, function(p268, p269) -- Line: 893
        return 0.75 * (1 - p269 * 0.5);
    end, function(p270) -- Line: 895
        return 1 - p270;
    end);
end;

function v22.PriestMend(u271, u272, u273, p274, u275) -- Line: 900
    -- upvalues: GameSpeed (copy), Color3_new_ret2 (copy)
    local v276 = p274 or 1.12;
    local math_min_ret = math.min(0.32, v276);
    local u277 = u275 and 0.75 or 1;

    if not u275 then
        u271:HolyHandFlare(u272, v276 - 0.02);
        u271:PlaySoundOnBeat("MendStream", u271:BodyPart(u273), v276);
        GameSpeed.Delay(0.55, function() -- Line: 907
            -- upvalues: u271 (copy), u272 (copy), Color3_new_ret2 (ref)
            u271:PageBloom(u272, 1, Color3_new_ret2);
        end);
    end;

    GameSpeed.Delay(v276 - math_min_ret, function() -- Line: 911
        -- upvalues: u271 (copy), u272 (copy), u275 (copy), u273 (copy), math_min_ret (copy), u277 (copy)
        local v278 = u271:BodyPart(u272);
        local v279 = u275 and (v278 and v278.Position) or u271:TomeCenter(u272);
        local u280 = u271:BodyPart(u273);

        if not (v279 and u280) then
            return;
        end;

        u271:MendArc(v279, function() -- Line: 918
            -- upvalues: u280 (copy)
            return u280.Parent and u280.Position or nil;
        end, math_min_ret, u277);
    end);
    GameSpeed.Delay(v276, function() -- Line: 922
        -- upvalues: u271 (copy), u273 (copy), u277 (copy), u275 (copy)
        u271:MendLand(u273, u277, not u275);
    end);
end;

function v22.StowTome(p281, u282, u283, u284) -- Line: 927
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u285 = p281:Tome(u282);

    if not u285 then
        return;
    end;

    local u286 = GameSpeed.Clock();
    local u287 = {};
    local u288 = false;

    local function setHidden(p289) -- Line: 933
        -- upvalues: u288 (ref), u285 (copy), u287 (copy)
        if p289 == u288 then
            return;
        end;

        u288 = p289;

        if p289 then
            u285:SetAttribute("Stowed", true);

            for _, descendant in ipairs(u285:GetDescendants()) do
                local v290 = descendant:IsA("Light") or (descendant:IsA("Beam") or descendant:IsA("Trail")) or descendant:IsA("ParticleEmitter") and descendant.Rate > 0;

                if v290 and descendant.Enabled then
                    descendant.Enabled = false;
                    table.insert(u287, descendant);
                end;
            end;

            return;
        end;

        u285:SetAttribute("Stowed", nil);

        for _, v in ipairs(u287) do
            if v.Parent then
                v.Enabled = true;
            end;
        end;

        table.clear(u287);
    end;

    local function apply(p291) -- Line: 955
        -- upvalues: u285 (copy), setHidden (copy)
        for _, descendant in ipairs(u285:GetDescendants()) do
            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                descendant.LocalTransparencyModifier = p291;
            end;
        end;

        setHidden(p291 >= 0.5);
    end;

    local u292 = nil;
    u292 = RunService.Heartbeat:Connect(function() -- Line: 964
        -- upvalues: GameSpeed (ref), u286 (copy), u284 (copy), u285 (copy), u282 (copy), u292 (ref), apply (copy), u283 (copy)
        local v293 = GameSpeed.Clock() - u286;

        if u284 + 0.2 <= v293 or u285.Parent ~= u282 then
            u292:Disconnect();
            apply(0);

            return;
        end;

        if v293 < u283 then
            return;
        end;

        local v294 = 1;

        if v293 < u283 + 0.08 then
            v294 = (v293 - u283) / 0.08;
        elseif u284 <= v293 then
            v294 = 1 - (v293 - u284) / 0.2;
        end;

        apply((math.clamp(v294, 0, 1)));
    end);
end;

function v22.PriestBless(u295, u296, p297, p298, p299, p300) -- Line: 982
    -- upvalues: GameSpeed (copy)
    local v301 = p298 or 1.65;
    local v302 = p299 or 0.42;
    u295:HolyHandFlare(u296, v301 - 0.05);
    GameSpeed.Delay(v302, function() -- Line: 987
        -- upvalues: u295 (copy), u296 (copy)
        u295:PageBloom(u296, 1.2);
    end);
    u295:StowTome(u296, v302, p300 or 2.1);
    GameSpeed.Delay(math.max(0, v301 - 0.7), function() -- Line: 991
        -- upvalues: u295 (copy), u296 (copy)
        local function hands() -- Line: 992
            -- upvalues: u295 (ref), u296 (ref)
            local v303 = u295:RightHand(u296);
            local v304 = u296 and u296:FindFirstChild("Left Arm");

            if v304 then
                v304 = (v304.CFrame * CFrame.new(0, -1.1, 0)).Position;
            end;

            if v303 and v304 then
                return CFrame.new((v303 + v304) / 2);
            end;

            return v303 and CFrame.new(v303) or nil;
        end;

        local v305 = hands();

        if v305 then
            u295:Follow(u295:Place("BlessPrayer", v305), hands, 0.75);
        end;
    end);

    if type(p297) == "table" then
        for i, v in ipairs(p297) do
            u295:BlessTarget(v, v301 + (i - 1) * 0.12);
        end;

        return;
    end;

    u295:BlessTarget(p297, v301);
end;

function v22.BlessTarget(u306, u307, p308) -- Line: 1015
    -- upvalues: GameSpeed (copy)
    local u309;

    if u307 then
        u309 = u307:FindFirstChild("Head") or u306:BodyPart(u307);
    else
        u309 = u307;
    end;

    u306:PlaySoundOnBeat("HaloChime", u309, (math.max(0, p308 - 0.35)));
    GameSpeed.Delay(math.max(0, p308 - 0.35), function() -- Line: 1018
        -- upvalues: u309 (copy), u306 (copy)
        if not (u309 and u309.Parent) then
            return;
        end;

        local function halo(p310) -- Line: 1022
            -- upvalues: u309 (ref)
            if not u309.Parent then
                return nil;
            end;

            local CFrame_new = CFrame.new;
            local Position = u309.Position;
            local v311 = 3.4 - 2.6 * (1 - (1 - math.clamp(p310 / 0.35, 0, 1)) ^ 3);

            return CFrame_new(Position + Vector3.new(0, v311, 0));
        end;

        u306:Follow(u306:Place("BlessHaloRing", halo(0)), halo, 1.6);
    end);
    GameSpeed.Delay(p308, function() -- Line: 1030
        -- upvalues: u306 (copy), u307 (copy)
        local v312 = u306:BodyPart(u307);

        if v312 then
            u306:Place("BlessBody", CFrame.new(v312.Position));
            u306:HolyFlash(v312.Position, 18, 5, 0.7, Color3.fromRGB(255, 230, 170));
            u306:PlaySound("Bless", v312);
        end;

        local v313 = u306:TargetGround(u307);

        if not v313 then
            return;
        end;

        local Position = v313.Position;
        local u314 = Position + Vector3.new(0, 34, 0);
        u306:Place("BlessGround", v313);
        u306:HolyRay("BlessShaft", function() -- Line: 1044
            -- upvalues: u314 (copy)
            return u314;
        end, function() -- Line: 1046
            -- upvalues: Position (copy)
            return Position;
        end, 0.8, function(p315, p316) -- Line: 1048
            return 4 * (p315 < 0.08 and p315 / 0.08 or 1 - 0.35 * p316);
        end, function(p317) -- Line: 1050
            return p317 < 0.08 and 1 or (1 - (p317 - 0.08) / 0.72) ^ 1.5;
        end, function(p318) -- Line: 1052
            return 0.3 + 0.7 * p318;
        end);
        u306:HolyRay("BlessSpill", function() -- Line: 1055
            -- upvalues: u314 (copy)
            return u314;
        end, function() -- Line: 1057
            -- upvalues: Position (copy)
            return Position;
        end, 1, function(p319, p320) -- Line: 1059
            return 9 * (0.7 + 0.3 * p320);
        end, function(p321, p322) -- Line: 1061
            return 0.35 * (1 - p322) ^ 1.4;
        end, function(p323) -- Line: 1063
            return p323;
        end);
    end);
end;

function v22.PriestCondemn(u324, u325, u326, p327, p328, u329) -- Line: 1069
    -- upvalues: GameSpeed (copy)
    local u330 = p327 or 0.62;
    local u331 = p328 or 1.17;
    local u332 = u324:SizeScale(u326);
    local v333 = u324:BodyPart(u326);
    u324:HolyHandFlare(u325, u330 - 0.06);
    u324:PlaySoundOnBeat("CondemnBind", v333, u331);
    u324:PlaySoundOnBeat("ChainSnap", v333, u331);
    GameSpeed.Delay(math.max(0, u330 - 0.36), function() -- Line: 1077
        -- upvalues: u324 (copy), u325 (copy)
        u324:PageBloom(u325);
        u324:GatherAt(function() -- Line: 1079
            -- upvalues: u324 (ref), u325 (ref)
            return u324:RightHand(u325);
        end, 0.34, 1.8);
    end);
    GameSpeed.Delay(math.max(0, u330 - 0.07), function() -- Line: 1083
        -- upvalues: u324 (copy), u326 (copy), u332 (copy)
        local v334 = u324:TargetGround(u326);

        if v334 then
            u324:Place("CondemnDraw", v334, u332);
        end;
    end);
    GameSpeed.Delay(math.max(0, u330 - 0.05), function() -- Line: 1089
        -- upvalues: u324 (copy), u326 (copy), u331 (ref), u330 (ref), u329 (copy)
        u324:BindChains(u326, 0.05, u331 - u330 + 0.05, u329);
    end);
    GameSpeed.Delay(u330 + 0.24, function() -- Line: 1092
        -- upvalues: u324 (copy), u326 (copy), u332 (copy)
        local v335 = u324:TargetGround(u326);

        if v335 then
            u324:Place("CondemnMark", v335, u332);
        end;
    end);
    GameSpeed.Delay(u331, function() -- Line: 1098
        -- upvalues: u324 (copy), u326 (copy), u332 (copy)
        local v336 = u324:BodyPart(u326);

        if not v336 then
            return;
        end;

        u324:Place("CondemnSnap", CFrame.new(v336.Position), u332);
        local v337 = u324:TargetGround(u326);

        if v337 then
            u324:Place("CondemnSnapGround", v337, u332);
        end;

        u324:HolyFlash(v336.Position, 20, 6, 0.45, Color3.fromRGB(255, 226, 160));
        u324:CameraShake(0.26, 0.24);
    end);
end;

function v22.BindChains(u338, u339, u340, u341, p342) -- Line: 1113
    -- upvalues: FX (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret6 (copy), GameSpeed (copy), scaleEmitters (copy), u2 (copy), Random_new_ret (copy), RunService (copy), samplePath (copy), linkFrame (copy)
    u338.PriestChains = u338.PriestChains or {};
    local v343 = u338.PriestChains[u339];

    if v343 then
        v343.Stop();
    end;

    local u344;

    if u339 then
        u344 = u339:FindFirstChild("HumanoidRootPart");
    else
        u344 = u339;
    end;

    local u345 = u338:BodyPart(u339);
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild("ChainLink", true);
    end;

    local Priest2 = FX.Skills:FindFirstChild("Priest");

    if Priest2 then
        Priest2 = Priest2:FindFirstChild("ChainThread", true);
    end;

    local v346 = u338:TargetGround(u339);

    if not (u344 and (u345 and (Priest and v346))) then
        return;
    end;

    local u347 = u338:SizeScale(u339);
    local Folder = Instance.new("Folder");
    Folder.Name = "CondemnChains";
    Folder.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u348 = p342 and Color3_fromRGB_ret7 or Priest.Color;
    local u349 = Priest:GetAttribute("FlashColor") or Color3_fromRGB_ret6;
    local u350 = Priest.Size * u347;
    local u351 = 0.6 * u347;
    local Y = v346.Position.Y;
    local Rotation = v346.Rotation;
    local u352 = GameSpeed.Clock();
    local u353 = {
        Pulse = (-1 / 0),
        Root = Folder
    };
    u338.PriestChains[u339] = u353;
    local Priest3 = FX.Skills:FindFirstChild("Priest");

    if Priest3 then
        Priest3 = Priest3:FindFirstChild("ChainSparks", true);
    end;

    local Priest4 = FX.Skills:FindFirstChild("Priest");

    if Priest4 then
        Priest4 = Priest4:FindFirstChild("ChainMotes", true);
    end;

    if Priest3 then
        Priest3 = Priest3:Clone();
    end;

    if Priest4 then
        Priest4 = Priest4:Clone();
    end;

    if Priest3 then
        scaleEmitters(Priest3, u347);
        Priest3.Parent = workspace.Terrain;
    end;

    if Priest4 then
        scaleEmitters(Priest4, u347);
        Priest4.Parent = workspace.Terrain;
    end;

    local function groundFrame() -- Line: 1163
        -- upvalues: u344 (copy), Y (copy), Rotation (copy)
        local Position = u344.Position;

        return CFrame.new(Position.X, Y, Position.Z) * Rotation;
    end;

    local u354 = {};

    local function emitAt(p355, p356, p357) -- Line: 1152
        if not (p355 and p355.Parent) then
            return;
        end;

        p355.WorldPosition = p356;

        for _, child in ipairs(p355:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child:Emit(p357 or 1);
            end;
        end;
    end;

    for i, v in ipairs(u2) do
        local v358 = {
            Fade = -1,
            Spec = v,
            Seed = Random_new_ret:NextNumber(0, 10),
            Delay = (i - 1) * 0.035,
            Links = {},
            Points = {},
            Lengths = {},
            Threads = {},
            Anchors = {}
        };
        local u359, v360;

        if Priest2 then
            u359 = v;
            v360 = i;

            for i2 = 0, 10 do
                local Attachment = Instance.new("Attachment");
                Attachment.WorldPosition = u345.Position;
                Attachment.Parent = workspace.Terrain;
                v358.Anchors[i2 + 1] = Attachment;
                local v361;

                if i2 > 0 then
                    local v362 = Priest2:Clone();
                    v362.Attachment0 = v358.Anchors[i2];
                    v362.Attachment1 = Attachment;
                    v362.Width0 = Priest2.Width0 * u347;
                    v362.Width1 = Priest2.Width1 * u347;
                    v362.TextureSpeed = Priest2.TextureSpeed * GameSpeed.Get();
                    v362.Transparency = NumberSequence.new(1);

                    if p342 then
                        v362.Color = ColorSequence.new(Color3_fromRGB_ret7);
                    end;

                    v362.Parent = Attachment;
                    v358.Threads[i2] = v362;
                    v361 = i2;
                else
                    v361 = i2;
                end;
            end;
        else
            u359 = v;
            v360 = i;
        end;

        u354[v360] = v358;
        local Position = u344.Position;
        local v363 = CFrame.new(Position.X, Y, Position.Z) * Rotation * (u359.Offset * u347);
        local v364;

        if u359.Ground then
            v364 = CFrame.new(v363) * Rotation;
        else
            v364 = CFrame.lookAt(v363, u345.Position) * CFrame.Angles(-1.5707963267948966, 0, 0);
        end;

        u338:Place("ChainPortal", v364, u347, nil, {
            Prepare = function(p365) -- Line: 1201, Name: Prepare
                -- upvalues: u359 (copy)
                local Seal = p365:FindFirstChild("Seal");

                if Seal and Seal:IsA("ParticleEmitter") then
                    Seal.RotSpeed = NumberRange.new(Seal.RotSpeed.Min * u359.Dir);
                end;
            end
        });
    end;

    local function buildPath(p366, p367, p368, u369, p370) -- Line: 1209
        -- upvalues: u347 (copy), u341 (copy)
        local Spec = p366.Spec;
        local v371 = 1.18 * u347;
        local u372;

        if p367 < u341 then
            local math_clamp_ret = math.clamp(p368 / 0.3, 0, 1);
            u372 = v371 * (1.5 - 0.32 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)));
        elseif p367 < u341 + 0.06 then
            u372 = v371 * (1.18 - 0.32 * (p367 - u341) / 0.06);
        else
            local math_clamp_ret = math.clamp((p367 - u341 - 0.06) / 0.4, 0, 1);
            u372 = v371 * (0.86 + 0.12 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)));
        end;

        local math_atan2_ret = math.atan2(p370.Z - u369.Z, p370.X - u369.X);

        local function helixPoint(p373) -- Line: 1221
            -- upvalues: math_atan2_ret (copy), Spec (copy), u347 (ref), u369 (copy), u372 (ref)
            local v374 = math_atan2_ret + Spec.Dir * p373 * 1.25 * 3.141592653589793 * 2;
            local v375 = (Spec.H0 + (Spec.H1 - Spec.H0) * p373) * u347;
            local v376 = u369.X + math.cos(v374) * u372;
            local v377 = u369.Y + v375;
            local v378 = u369.Z + math.sin(v374) * u372;

            return Vector3.new(v376, v377, v378);
        end;

        local v379 = math_atan2_ret + Spec.Dir * 0 * 1.25 * 3.141592653589793 * 2;
        local v380 = (Spec.H0 + (Spec.H1 - Spec.H0) * 0) * u347;
        local v381 = u369.X + math.cos(v379) * u372;
        local v382 = u369.Y + v380;
        local v383 = u369.Z + math.sin(v379) * u372;
        local v384 = Vector3.new(v381, v382, v383) - p370;
        local Magnitude = v384.Magnitude;
        local v385 = Magnitude > 0.001 and (v384 / Magnitude or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
        local v386 = v385:Cross(Vector3.new(0, 1, 0));
        local v387 = v386.Magnitude > 0.01 and v386.Unit or Vector3.new(1, 0, 0);
        local Unit = v387:Cross(v385).Unit;
        local v388;

        if p367 < u341 - 0.1 then
            local math_clamp_ret = math.clamp((p368 - 0.15) / 0.4, 0, 1);
            v388 = 0.55 * (1 - 0.45 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)));
        elseif p367 < u341 then
            v388 = 0.3 * (1 - (p367 - (u341 - 0.1)) / 0.1);
        else
            v388 = math.sin(p367 * 2 + p366.Seed) * 0.03 + 0.05;
        end;

        local v389 = v388 * u347;
        local v390 = (Spec.Ground and 0.4 or -0.7) * u347;

        if u341 <= p367 then
            v390 = v390 * 0.15;
        end;

        local Points = p366.Points;

        for i = 0, 22 do
            local v391 = i / 22;
            local math_sin_ret = math.sin(3.141592653589793 * v391);
            local v392 = math.sin(v391 * 3.141592653589793 * 1.6 - p367 * 7.5 + p366.Seed) * v389 * math_sin_ret;
            local v393 = math.cos(v391 * 3.141592653589793 * 1.2 - p367 * 6 + p366.Seed * 1.7) * v389 * 0.6 * math_sin_ret;
            Points[i + 1] = p370 + v385 * (Magnitude * v391) + v387 * v392 + Unit * (v393 + v390 * math_sin_ret);
            local _ = i;
        end;

        for i = 1, 34 do
            local v394 = i / 34;
            local v395 = math_atan2_ret + Spec.Dir * v394 * 1.25 * 3.141592653589793 * 2;
            local v396 = (Spec.H0 + (Spec.H1 - Spec.H0) * v394) * u347;
            local v397 = u369.X + math.cos(v395) * u372;
            local v398 = u369.Y + v396;
            local v399 = u369.Z + math.sin(v395) * u372;
            Points[i + 23] = Vector3.new(v397, v398, v399);
            local _ = i;
        end;

        local Lengths = p366.Lengths;
        Lengths[1] = 0;

        for i = 2, #Points do
            Lengths[i] = Lengths[i - 1] + (Points[i] - Points[i - 1]).Magnitude;
            local _ = i;
        end;

        return Points, Lengths, Lengths[#Points], Lengths[23];
    end;

    local u400 = nil;

    local function cleanup() -- Line: 1265
        -- upvalues: u400 (ref), Folder (copy), Priest3 (copy), Priest4 (copy), u354 (copy), u338 (copy), u339 (copy), u353 (copy)
        if u400 then
            u400:Disconnect();
        end;

        Folder:Destroy();

        if Priest3 then
            game.Debris:AddItem(Priest3, 1);
        end;

        if Priest4 then
            game.Debris:AddItem(Priest4, 1.5);
        end;

        for _, v in ipairs(u354) do
            for _, v2 in ipairs(v.Anchors) do
                v2:Destroy();
            end;
        end;

        if u338.PriestChains[u339] == u353 then
            u338.PriestChains[u339] = nil;
        end;
    end;

    u353.Stop = cleanup;
    local u401 = nil;
    local u402 = u352;
    local u403 = {};
    local u404 = {};
    u400 = RunService.Heartbeat:Connect(function() -- Line: 1289
        -- upvalues: Folder (copy), u344 (copy), u345 (copy), u339 (copy), cleanup (copy), GameSpeed (ref), u352 (copy), u402 (ref), Y (copy), Rotation (copy), u353 (copy), u341 (copy), u348 (copy), u349 (copy), u401 (ref), u403 (copy), u404 (copy), u354 (copy), u340 (copy), u347 (copy), buildPath (copy), u351 (copy), samplePath (ref), Random_new_ret (ref), Priest (copy), u350 (copy), linkFrame (ref), emitAt (copy), Priest3 (copy), Priest4 (copy)
        if not (Folder.Parent and (u344.Parent and (u345.Parent and u339.Parent))) then
            cleanup();

            return;
        end;

        local v405 = GameSpeed.Clock();
        local v406 = v405 - u352;
        local v407 = v405 - u402;
        u402 = v405;
        local Position = u345.Position;
        local Position2 = u344.Position;
        local v408 = CFrame.new(Position2.X, Y, Position2.Z) * Rotation;
        local ShatterAt = u353.ShatterAt;
        local v409 = ShatterAt and (math.clamp((v406 - ShatterAt) / 0.22, 0, 1) or 0) or 0;
        local v410 = u341 + 0.32;
        local v411 = v405 - u353.Pulse;
        local v412 = v411 < 0.08 and v411 / 0.08 or math.max(0, 1 - (v411 - 0.08) / 0.45);
        local v413;

        if v406 < u341 then
            local math_clamp_ret = math.clamp((v406 - (u341 - 0.18)) / 0.18, 0, 1);
            v413 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * 0.5 or 0;
        else
            v413 = 0;
        end;

        local v414 = u348:Lerp(u349, (math.max(u341 <= v406 and v406 < u341 + 0.18 and (1 - (v406 - u341) / 0.18 or 0) or 0, v413 * 0.6, v412 * 0.8)));
        local v415 = v414 ~= u401;
        u401 = v414;
        table.clear(u403);
        table.clear(u404);

        for _, v in ipairs(u354) do
            local Spec = v.Spec;
            local v416 = v406 - u340 - v.Delay;
            local v417 = {};
            local v418 = 0;
            local v419;

            if v416 >= 0 then
                local v420, v421, v422, v423 = buildPath(v, v406, v416, Position, v408 * (Spec.Offset * u347));
                local v424 = v422 * (1 - (1 - math.clamp(v416 / 0.2, 0, 1)) ^ 2.6);
                local math_floor_ret = math.floor(v422 / u351);
                local v425 = v410 < v406 and (math.clamp((v406 - v410) / 0.38, 0, 1) * v423 or 0) or 0;
                local v426;

                if u341 - 0.06 < v406 then
                    v426 = v406 < u341 + 0.25;
                else
                    v426 = false;
                end;

                v419 = v;

                for i = 0, math_floor_ret - 1 do
                    local v427 = i * u351;

                    if v424 < v427 then
                        break;
                    end;

                    local v428;

                    if v425 <= v427 then
                        local v429, v430 = samplePath(v420, v421, v427);

                        if v426 then
                            local v431 = Random_new_ret:NextNumber(-1, 1);
                            local v432 = Random_new_ret:NextNumber(-1, 1);
                            v429 = v429 + Vector3.new(v431, v432, Random_new_ret:NextNumber(-1, 1)) * 0.03 * u347;
                        end;

                        local v433 = 1 - v409;

                        if v424 - 0.8 * u347 < v427 then
                            v433 = v433 * math.clamp((v424 - v427) / (0.8 * u347), 0.25, 1);
                        end;

                        v418 = v418 + 1;
                        local v434 = v419.Links[v418];

                        if not v434 then
                            local v435 = Priest:Clone();
                            v435.Size = u350;
                            v435.Color = v414;
                            v435.Parent = Folder;
                            v434 = {
                                Size = 1,
                                Part = v435
                            };
                            v419.Links[v418] = v434;
                        end;

                        if math.abs(v434.Size - v433) > 0.02 then
                            v434.Size = v433;
                            v434.Part.Size = u350 * math.max(v433, 0.05);
                        end;

                        if v434.Part.Transparency ~= v409 then
                            v434.Part.Transparency = v409;
                        end;

                        if v415 then
                            v434.Part.Color = v414;
                        end;

                        table.insert(u403, v434.Part);
                        local v436 = linkFrame(v429, v430, i % 2 * 3.141592653589793 / 2 + v419.Seed);
                        table.insert(u404, v436);
                        table.insert(v417, v429);
                        v428 = i;
                    else
                        v428 = i;
                    end;
                end;

                if v424 < v422 and (v416 < 0.25 and #v417 > 0) then
                    emitAt(Priest3, v417[#v417], 2);
                end;

                if u340 + 0.25 < v406 and (v406 < u341 and (#v417 > 0 and Random_new_ret:NextNumber() < v407 * 6)) then
                    emitAt(Priest3, v417[Random_new_ret:NextInteger(1, #v417)], 1);
                end;

                if u341 <= v406 and not v419.Yanked then
                    v419.Yanked = true;

                    for i = 1, 10 do
                        local v437;

                        if #v417 > 0 then
                            emitAt(Priest3, v417[Random_new_ret:NextInteger(1, #v417)], 1);
                            v437 = i;
                        else
                            v437 = i;
                        end;
                    end;
                end;

                if v409 > 0 and not v419.Shattered then
                    v419.Shattered = true;

                    for _, v2 in ipairs(v417) do
                        emitAt(Priest4, v2, 1);
                    end;
                end;
            else
                v419 = v;
            end;

            for i = v418 + 1, #v419.Links do
                local v438 = v419.Links[i];
                local v439;

                if v438.Part.Transparency == 1 then
                    v439 = i;
                else
                    v438.Part.Transparency = 1;
                    v439 = i;
                end;
            end;

            local v440;

            if v416 >= 0 then
                v440 = (v406 < u341 and 0.55 or (v406 < u341 + 0.2 and 1 or 0.3)) * (1 - v409) * math.clamp(v416 / 0.08, 0, 1);

                if u341 + 0.25 < v406 then
                    v440 = v440 * (1 - math.clamp((v406 - v410) / 0.4, 0, 1) * 0.6);
                end;
            else
                v440 = 0;
            end;

            if #v417 > 1 and #v419.Threads > 0 then
                local v441 = { 0 };

                for i = 2, #v417 do
                    v441[i] = v441[i - 1] + (v417[i] - v417[i - 1]).Magnitude;
                    local _ = i;
                end;

                local v442 = v441[#v417];
                local v443 = 1;

                for i = 0, 10 do
                    local v444 = v442 * i / 10;

                    while v443 < #v417 - 1 and v441[v443 + 1] < v444 do
                        v443 = v443 + 1;
                    end;

                    local v445 = v441[v443 + 1] - v441[v443];
                    local v446 = v445 > 0 and (math.clamp((v444 - v441[v443]) / v445, 0, 1) or 0) or 0;
                    v419.Anchors[i + 1].WorldPosition = v417[v443]:Lerp(v417[v443 + 1], v446);
                end;
            else
                v440 = 0;
            end;

            local v447 = math.floor((1 - v440) * 50 + 0.5) / 50;

            if v447 ~= v419.Fade then
                v419.Fade = v447;

                for _, v2 in ipairs(v419.Threads) do
                    v2.Transparency = NumberSequence.new(v447);
                end;
            end;
        end;

        if #u403 > 0 then
            workspace:BulkMoveTo(u403, u404, Enum.BulkMoveMode.FireCFrameChanged);
        end;

        if ShatterAt and ShatterAt + 0.3 < v406 then
            cleanup();
        end;
    end);
    task.spawn(function() -- Line: 1431
        -- upvalues: GameSpeed (ref), u341 (copy), Folder (copy), u339 (copy), u353 (copy), u352 (copy)
        GameSpeed.Wait(u341);
        local v448 = os.clock() + GameSpeed.Time(1.5);

        while Folder.Parent and (os.clock() < v448 and not u339:GetAttribute("Condemned")) do
            task.wait(0.05);
        end;

        if not Folder.Parent then
            return;
        end;

        if u339:GetAttribute("Condemned") then
            while Folder.Parent and (u339.Parent and (u339:GetAttribute("Condemned") and (u339:GetAttribute("Health") or 1) > 0)) do
                task.wait(0.1);
            end;

            u353.ShatterAt = GameSpeed.Clock() - u352;

            return;
        end;

        local v449 = GameSpeed.Clock() - u352;
        u353.ShatterAt = math.max(v449, u341 + 2.35);
    end);
end;

function v22.CondemnPulse(p450, p451) -- Line: 1451
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret7 (copy)
    local v452 = p450:BodyPart(p451);
    local v453 = p450.PriestChains and p450.PriestChains[p451];

    if v453 then
        v453.Pulse = GameSpeed.Clock();
    end;

    if v452 then
        p450:HolyFlash(v452.Position, 16, 5, 0.4, Color3_fromRGB_ret7);
        p450:PlaySound("ChainSnap", v452);
    end;
end;

function v22.CondemnFlare(u454, p455, p456) -- Line: 1463
    -- upvalues: GameSpeed (copy), FX (copy), Color3_fromRGB_ret5 (copy)
    local v457 = u454:BodyPart(p455);

    if v457 then
        u454:HolyAt("CondemnFlare", CFrame.new(v457.Position), 1);
    end;

    local v458 = u454.PriestChains and u454.PriestChains[p455];

    if v458 then
        v458.Pulse = GameSpeed.Clock();
    end;

    local u459 = u454:BodyPart(p456);

    if v457 and u459 then
        u454:PlaySound("MercyMotes", v457);
        local Position = v457.Position;

        local function v460() -- Line: 1475
            -- upvalues: u459 (copy)
            return u459.Position;
        end;

        local Priest = FX.Skills:FindFirstChild("Priest");

        if Priest then
            Priest = Priest:FindFirstChild("MercyStream", true);
        end;

        u454:FlyBolt(Position, v460, 0.3, Priest, "rbxassetid://128346896684400", Color3_fromRGB_ret5, 0.3, 1.2, function() -- Line: 1475
            -- upvalues: u454 (copy), u459 (copy)
            u454:HolyAt("HealBody", CFrame.new(u459.Position), 0.65);
        end);
    end;
end;

function v22.PriestRadiance(u461, u462, u463, u464, p465, p466) -- Line: 1481
    -- upvalues: Color3_new_ret (copy), GameSpeed (copy), FX (copy), RunService (copy), Random_new_ret (copy)
    local v467 = p465 or 1.57;
    local u468 = p466 or 38;
    local v469;

    if u462 then
        v469 = u462:GetAttribute("PriestAspect");
    else
        v469 = u462;
    end;

    local u470;

    if v469 == "Wrath" then
        u470 = Color3_new_ret or nil;
    else
        u470 = nil;
    end;

    local v471 = u461:BodyPart(u462);
    u461:HolyHandFlare(u462, v467 - 0.05, 1.25);
    u461:PlaySoundOnBeat("RadianceCharge", v471, v467);
    u461:PlaySoundOnBeat("RadianceRush", v471, v467);
    GameSpeed.Delay(math.max(0, v467 - 0.95), function() -- Line: 1489
        -- upvalues: u461 (copy), u462 (copy), u470 (copy)
        u461:PageBloom(u462, 1.1, u470);
    end);
    GameSpeed.Delay(math.max(0, v467 - 0.91), function() -- Line: 1492
        -- upvalues: u461 (copy), u462 (copy), u470 (copy)
        local v472 = u461:TargetGround(u462);

        if v472 then
            u461:Place("RadianceDraw", v472, 1, u470);
            u461:Place("RadianceMotes", v472, 1, u470);
        end;

        local u473 = u461:BodyPart(u462);

        if u473 then
            u461:Follow(u461:Place("RadianceGather", CFrame.new(u473.Position), 1, u470), function() -- Line: 1500
                -- upvalues: u473 (copy)
                return u473.Parent and CFrame.new(u473.Position) or nil;
            end, 1);
        end;
    end);
    GameSpeed.Delay(math.max(0, v467 - 0.21), function() -- Line: 1505
        -- upvalues: u461 (copy), u462 (copy), u470 (copy)
        local v474 = u461:TargetGround(u462);

        if v474 then
            u461:Place("RadianceMark", v474, 1, u470);
        end;

        local _, v475 = u461:Tome(u462);

        if v475 then
            u461:HolyOn("RadianceTomeGlow", v475.Parent, CFrame.new(v475.WorldPosition - v475.Parent.Position), 1, u470);
        end;
    end);
    GameSpeed.Delay(v467, function() -- Line: 1515
        -- upvalues: u462 (copy), u461 (copy), u463 (copy), u464 (copy), u468 (ref), u470 (copy), FX (ref), GameSpeed (ref), RunService (ref), Random_new_ret (ref)
        local v476 = u462 and u462:FindFirstChild("HumanoidRootPart");

        if not v476 then
            return;
        end;

        local v477 = u461:GroundCFrame(v476, { u462 });
        local Position = v477.Position;
        local v478 = { v476.Position };
        local u479 = 6;

        for _, v in ipairs({ u463 or {}, u464 or {} }) do
            for _, v2 in ipairs(v) do
                local HumanoidRootPart = v2:FindFirstChild("HumanoidRootPart");

                if HumanoidRootPart then
                    u479 = math.max(u479, (HumanoidRootPart.Position - v476.Position).Magnitude + 3);
                    table.insert(v478, HumanoidRootPart.Position);
                end;
            end;
        end;

        local u480 = u479 / u468;
        local v481 = u461:TomeCenter(u462) or v476.Position;
        u461:Place("RadianceFlare", CFrame.new(v481), 1, u470);
        u461:HolyRay("RadiancePillar", function() -- Line: 1536
            -- upvalues: Position (copy)
            return Position;
        end, function() -- Line: 1538
            -- upvalues: Position (copy)
            return Position + Vector3.new(0, 46, 0);
        end, 0.65, function(p482, p483) -- Line: 1540
            return 5 * (0.6 + 0.4 * (1 - p483));
        end, function(p484, p485) -- Line: 1542
            return (1 - p485) ^ 1.6;
        end, function(p486) -- Line: 1544
            return 1 - p486 * 0.85;
        end, u470);
        u461:HolyRay("RadianceCore", function() -- Line: 1547
            -- upvalues: Position (copy)
            return Position;
        end, function() -- Line: 1549
            -- upvalues: Position (copy)
            return Position + Vector3.new(0, 46, 0);
        end, 0.45, function(p487, p488) -- Line: 1551
            return 1.8 * (1 - p488);
        end, function(p489, p490) -- Line: 1553
            return 1 - p490;
        end, function(p491) -- Line: 1555
            return 1 - p491 * 0.7;
        end);
        u461:Place("RadianceWave", v477, 1, u470, {
            Prepare = function(p492) -- Line: 1559, Name: Prepare
                -- upvalues: u480 (copy), u479 (ref)
                local Wave = p492:FindFirstChild("Wave");
                local Wave2 = p492:FindFirstChild("Wave2");

                if Wave then
                    Wave.Lifetime = NumberRange.new(u480);
                    Wave.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, u479 / 0.93) });
                end;

                if Wave2 then
                    Wave2.Lifetime = NumberRange.new(u480);
                    Wave2.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, u479 / 0.93 * 0.95) });
                end;
            end
        });
        local Priest = FX.Skills:FindFirstChild("Priest");

        if Priest then
            Priest = Priest:FindFirstChild("RadianceDust", true);
        end;

        if Priest then
            local u493 = Priest:Clone();
            u493.Parent = workspace.Terrain;
            game.Debris:AddItem(u493, u480 + 1.2);
            local u494 = {};

            for _, child in ipairs(u493:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    table.insert(u494, child);
                end;
            end;

            local u495 = GameSpeed.Clock();
            local u496 = nil;
            u496 = RunService.Heartbeat:Connect(function() -- Line: 1585
                -- upvalues: GameSpeed (ref), u495 (copy), u480 (copy), u493 (copy), u496 (ref), u468 (ref), Random_new_ret (ref), Position (copy), u494 (copy)
                local v497 = GameSpeed.Clock() - u495;

                if u480 < v497 or not u493.Parent then
                    u496:Disconnect();

                    return;
                end;

                local v498 = v497 * u468;

                for i = 1, 2 do
                    local v499 = Random_new_ret:NextNumber(0, 6.283185307179586);
                    local v500 = math.cos(v499) * v498;
                    local v501 = math.sin(v499) * v498;
                    u493.WorldPosition = Position + Vector3.new(v500, 0.82, v501);
                    local _ = i;

                    for _, v in ipairs(u494) do
                        v:Emit(1);
                    end;
                end;
            end);
        end;

        u461:HolyFlash(v481, 46, 7, 0.6, Color3.fromRGB(255, 236, 190));
        u461:PlaySound("RadianceBurst", v476);
        u461:CameraShake(0.36, 0.32);

        for _, v in ipairs(u463 or {}) do
            local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                GameSpeed.Delay((HumanoidRootPart.Position - v476.Position).Magnitude / u468, function() -- Line: 1607
                    -- upvalues: u461 (ref), v (copy), u470 (ref)
                    u461:HolyImpact(v, 0.68, u470, {
                        NoCracks = true,
                        Sparks = 14
                    });
                end);
            end;
        end;

        for _, v in ipairs(u464 or {}) do
            local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                GameSpeed.Delay(math.min((HumanoidRootPart.Position - v476.Position).Magnitude / u468, 0.4), function() -- Line: 1615
                    -- upvalues: u461 (ref), v (copy)
                    local v502 = u461:TargetGround(v);
                    local v503 = u461:BodyPart(v);

                    if v502 then
                        u461:Place("RadianceBloom", v502);
                    end;

                    if v503 then
                        u461:Place("RadianceGlints", CFrame.new(v503.Position));
                    end;
                end);
            end;
        end;

        local v504 = Vector3.new(0, 0, 0);

        for _, v in ipairs(v478) do
            v504 = v504 + v;
        end;

        local v505 = v504 / #v478;
        local v506 = (v505 - v476.Position) * Vector3.new(1, 0, 1);

        if v506.Magnitude < 0.5 then
            v506 = v476.CFrame.LookVector * Vector3.new(1, 0, 1);
        end;

        if v506.Magnitude > 0.01 then
            local Vector3_new_ret = Vector3.new(v505.X, Position.Y + 9, v505.Z);
            u461:Place("RadianceRain", CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v506.Unit) * CFrame.Angles(0, 1.5707963267948966, 0), 1, u470);
        end;
    end);
end;

function v22.PriestDawnbreak(u507, u508, u509, p510, p511) -- Line: 1643
    -- upvalues: GameSpeed (copy), FX (copy), tint (copy), setRate (copy), Random_new_ret (copy)
    local v512 = p510 or {};
    local v513 = v512.OpenTime or 0.25;
    local u514 = v512.ChargeTime or 0.7;
    local u515 = v512.FireTime or 1.62;
    local u516 = v512.HitTime or 1.72;
    local u517 = v512.BeamEnd or 2.55;
    local u518 = p511 == "Wrath";
    local u519;

    if p511 == "Wrath" then
        u519 = Color3.fromRGB(255, 226, 170);
    else
        u519 = nil;
    end;

    local u520 = u518 and 4.8 or 4.2;
    u507:HolyHandFlare(u508, u515 - 0.04, 1.35);
    u507:PlaySoundOnBeat("DawnbreakCharge", u507:BodyPart(u508), u515 - 0.1);
    GameSpeed.Delay(v513, function() -- Line: 1655
        -- upvalues: u507 (copy), u508 (copy), u519 (copy)
        local _, v521 = u507:Tome(u508);

        if v521 then
            u507:HolyOn("PageFlare", v521.Parent, CFrame.new(v521.WorldPosition - v521.Parent.Position), 1.5, u519);
        end;
    end);
    GameSpeed.Delay(u514, function() -- Line: 1661
        -- upvalues: u507 (copy), u508 (copy), u515 (copy), u514 (copy), u519 (copy)
        u507:SphereEmit("Gather", function() -- Line: 1662
            -- upvalues: u507 (ref), u508 (ref)
            return u507:TomeCenter(u508);
        end, 4, u515 - u514 - 0.05, 1.8, u519);
        local v522 = u508 and u508:FindFirstChild("HumanoidRootPart");

        if v522 then
            u507:HolyAt("HolyGround", u507:GroundCFrame(v522, { u508 }), 1.1, u519);
        end;
    end);
    GameSpeed.Delay(u515 - 0.12, function() -- Line: 1668
        -- upvalues: u508 (copy), FX (ref), tint (ref), u519 (copy), setRate (ref), GameSpeed (ref), u517 (copy), u515 (copy)
        local v523 = u508 and u508:FindFirstChild("HumanoidRootPart");
        local Priest = FX.Skills:FindFirstChild("Priest");

        if Priest then
            Priest = Priest:FindFirstChild("Fan", true);
        end;

        if not (v523 and Priest) then
            return;
        end;

        local u524 = Priest:Clone();
        tint(u524, u519);
        u524.Parent = v523;
        u524.CFrame = CFrame.new(0, 2.2, 2.6);
        setRate(u524, true);
        GameSpeed.Delay(u517 - u515 + 0.12, function() -- Line: 1677
            -- upvalues: setRate (ref), u524 (copy)
            setRate(u524, false);
            game.Debris:AddItem(u524, 1.2);
        end);
    end);
    GameSpeed.Delay(u515, function() -- Line: 1682
        -- upvalues: u507 (copy), u509 (copy), u508 (copy), FX (ref), tint (ref), u519 (copy), setRate (ref), GameSpeed (ref), u517 (copy), u515 (copy), u520 (copy), u516 (copy), u518 (copy)
        local u525 = u507:BodyPart(u509);

        if not u525 then
            return;
        end;

        local function v526() -- Line: 1685
            -- upvalues: u507 (ref), u508 (ref)
            return u507:TomeCenter(u508);
        end;

        local Priest = FX.Skills:FindFirstChild("Priest");

        if Priest then
            Priest = Priest:FindFirstChild("Muzzle", true);
        end;

        local _, v527 = u507:Tome(u508);

        if Priest and v527 then
            local u528 = Priest:Clone();
            tint(u528, u519);
            u528.Parent = v527.Parent;
            u528.WorldCFrame = CFrame.lookAt(v527.WorldPosition, u525.Position);
            setRate(u528, true);
            GameSpeed.Delay(u517 - u515, function() -- Line: 1696
                -- upvalues: setRate (ref), u528 (copy)
                setRate(u528, false);
                game.Debris:AddItem(u528, 1);
            end);
        end;

        u507:HolyBeam(v526, function() -- Line: 1701, Name: throughGoal
            -- upvalues: u507 (ref), u508 (ref), u525 (copy)
            local v529 = u507:TomeCenter(u508);
            local v530 = u525.Position - (v529 or u525.Position);

            if v530.Magnitude < 0.1 then
                return u525.Position;
            end;

            return u525.Position + v530.Unit * 7;
        end, u520, u516 - u515, u517 - u516, u518);
        u507:PlaySound("DawnbreakBeam", u507:BodyPart(u508));
        u507:CameraShake(0.2, 0.2);
    end);
    GameSpeed.Delay(u516, function() -- Line: 1713
        -- upvalues: u507 (copy), u509 (copy), u518 (copy), u519 (copy), u517 (copy), u516 (copy), GameSpeed (ref), Random_new_ret (ref)
        local u531 = u507:BodyPart(u509);
        local v532 = u509 and u509:FindFirstChild("HumanoidRootPart");

        if not u531 then
            return;
        end;

        u507:HolyAt("Blast", CFrame.new(u531.Position), u518 and 1.15 or 1, u519);

        if v532 then
            u507:HolyAt("BlastGround", u507:GroundCFrame(v532, { u509 }), u518 and 1.15 or 1, u519);
        end;

        u507:HolyFlash(u531.Position, 30, 7, 0.8);
        u507:PlaySound("DawnbreakImpact", u531);
        u507:CameraShake(0.5, 0.4);

        for i = 1, math.floor((u517 - u516) / 0.26) do
            GameSpeed.Delay(i * 0.26, function() -- Line: 1726
                -- upvalues: u531 (copy), u507 (ref), Random_new_ret (ref), u519 (ref)
                if u531.Parent then
                    local CFrame_new = CFrame.new;
                    local Position = u531.Position;
                    local v533 = Random_new_ret:NextNumber(-0.6, 0.6);
                    local v534 = Random_new_ret:NextNumber(-0.5, 0.8);
                    u507:HolyAt("HolyImpact", CFrame_new(Position + Vector3.new(v533, v534, 0)), 0.6, u519);
                    u507:CameraShake(0.14, 0.15);
                end;
            end);
            local _ = i;
        end;
    end);
end;

function v22.PriestAspect(p535, p536, p537, p538) -- Line: 1736
    -- upvalues: u1 (copy), TweenService (copy)
    local v539 = p535:Tome(p536);
    local v540 = u1[p537];

    if v539 and v540 then
        for _, descendant in ipairs(v539:GetDescendants()) do
            if descendant:IsA("BasePart") and string.find(descendant.Name, "Glow") then
                TweenService:Create(descendant, TweenInfo.new(0.35), {
                    Color = v540.Page,
                    Transparency = v540.Transparency
                }):Play();
            elseif descendant:IsA("PointLight") then
                TweenService:Create(descendant, TweenInfo.new(0.35), {
                    Color = v540.Light,
                    Brightness = v540.Brightness
                }):Play();
            end;
        end;
    end;

    if p538 then
        local _, v541 = p535:Tome(p536);
        local v542 = p535:BodyPart(p536);
        local v543 = p537 == "Wrath" and "WrathShift" or "MercyShift";

        if v541 and not v539:GetAttribute("Stowed") then
            p535:HolyOn(v543, v541.Parent, CFrame.new(v541.WorldPosition - v541.Parent.Position));
        elseif v542 then
            p535:HolyAt(v543, CFrame.new(v542.Position));
        end;

        p535:PlaySound(v543, v542);
    end;
end;

function v22.MercyMotes(u544, p545, p546, p547) -- Line: 1761
    -- upvalues: GameSpeed (copy), FX (copy), Color3_fromRGB_ret5 (copy)
    local u548 = u544:BodyPart(p545);
    local u549 = u544:BodyPart(p546);

    if not (u548 and u549) then
        return;
    end;

    u544:PlaySound("MercyMotes", u548);
    local u550 = p547 or 0.34;

    for i, v in ipairs({ 0.8, 1.7, 2.6 }) do
        local u551 = (i - 1) * 0.04;
        GameSpeed.Delay(u551, function() -- Line: 1769
            -- upvalues: u544 (copy), u548 (copy), u549 (copy), u550 (ref), u551 (copy), FX (ref), Color3_fromRGB_ret5 (ref), v (copy), i (copy)
            local Position = u548.Position;

            local function v552() -- Line: 1770
                -- upvalues: u549 (ref)
                return u549.Position;
            end;

            local Priest = FX.Skills:FindFirstChild("Priest");

            if Priest then
                Priest = Priest:FindFirstChild("MercyStream", true);
            end;

            u544:FlyBolt(Position, v552, u550 - u551, Priest, "rbxassetid://128346896684400", Color3_fromRGB_ret5, 0.3, v, i == 1 and (function() -- Line: 1770
                -- upvalues: u544 (ref), u549 (ref)
                u544:HolyAt("HealBody", CFrame.new(u549.Position), 0.7);
            end or nil) or nil);
        end);
    end;
end;

function v22.WrathLance(u553, p554, u555, p556) -- Line: 1777
    -- upvalues: FX (copy), Color3_fromRGB_ret4 (copy)
    local v557 = u553:BodyPart(p554);
    local u558 = u553:BodyPart(u555);

    if not (v557 and u558) then
        return;
    end;

    u553:PlaySoundOnBeat("WrathLance", u558, p556 or 0.26);
    local v559 = v557.Position + Vector3.new(0, 0.6, 0);

    local function v560() -- Line: 1782
        -- upvalues: u558 (copy)
        return u558.Position;
    end;

    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild("WrathBolt", true);
    end;

    u553:FlyBolt(v559, v560, p556 or 0.26, Priest, "rbxassetid://128346896684400", Color3_fromRGB_ret4, 0.55, 1.4, function() -- Line: 1782
        -- upvalues: u553 (copy), u555 (copy)
        u553:HolyStrike(u555, 0.6, Color3.fromRGB(255, 226, 170), 0.1);
    end);
end;

function v22.PriestAfterglow(p561, p562) -- Line: 1787
    local v563 = p561:BodyPart(p562);

    if v563 then
        p561:HolyAt("Afterglow", CFrame.new(v563.Position));
        p561:PlaySound("WizWardRaise", v563);
    end;
end;

function v22.PriestLingering(p564, p565) -- Line: 1795
    local v566;

    if p565 then
        v566 = p565:FindFirstChild("HumanoidRootPart");
    else
        v566 = p565;
    end;

    if v566 then
        p564:HolyAt("Lingering", p564:GroundCFrame(v566, { p565 }) * CFrame.new(0, 0.6, 0));
        p564:PlaySound("HealChime", v566);
    end;
end;

function v22.PriestSavingGrace(p567, p568) -- Line: 1803
    local v569 = p567:BodyPart(p568);

    if v569 then
        p567:HolyAt("SavingGrace", CFrame.new(v569.Position));
        p567:PlaySound("SavingGrace", v569);
        p567:HolyFlash(v569.Position, 18, 5, 0.6);
        p567:CameraShake(0.25, 0.25);
    end;
end;

function v22.PriestRekindle(p570, p571) -- Line: 1813
    local v572;

    if p571 then
        v572 = p571:FindFirstChild("HumanoidRootPart");
    else
        v572 = p571;
    end;

    if not v572 then
        return;
    end;

    local v573 = p570:GroundCFrame(v572, { p571 });
    p570:HolyAt("Rekindle", v573 * CFrame.new(0, 6, 0));
    p570:HolyAt("HolyGround", v573, 1.3);
    p570:HealLand(p571, 1.2);
    p570:HolyFlash(v572.Position, 22, 6, 0.8);
end;

function v22.PriestAura(u574, u575, p576, u577, u578, u579) -- Line: 1823
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy), setRate (copy)
    u574.PriestAuras = u574.PriestAuras or {};
    local u580 = p576 .. tostring(u575);

    if u574.PriestAuras[u580] then
        return;
    end;

    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p576, true);
    end;

    if not Priest then
        return;
    end;

    u574.PriestAuras[u580] = true;
    task.spawn(function() -- Line: 1830
        -- upvalues: u575 (copy), u577 (copy), u579 (copy), GameSpeed (ref), u578 (copy), u574 (copy), u580 (copy), Priest (copy), RunService (ref), setRate (ref)
        local v581 = os.clock() + 3;

        while os.clock() < v581 and not u575:GetAttribute(u577) do
            task.wait(0.05);
        end;

        if u579 and u579 > 0 then
            GameSpeed.Wait(u579);
        end;

        local v582, v583 = u578();

        if not (u575:GetAttribute(u577) and v582) then
            u574.PriestAuras[u580] = nil;

            return;
        end;

        local v584 = Priest:Clone();
        local u585 = nil;

        if v584:IsA("Folder") then
            local u586 = {};

            for _, child in ipairs(v584:GetChildren()) do
                if child:IsA("BasePart") then
                    table.insert(u586, {
                        Part = child,
                        Offset = child.CFrame
                    });
                end;
            end;

            local function place() -- Line: 1852
                -- upvalues: u578 (ref), u586 (copy)
                local v587, v588 = u578();

                if not (v587 and v587.Parent) then
                    return;
                end;

                local CFrame_new_ret = CFrame.new((v587.CFrame * (v588 or CFrame.new())).Position);

                for _, v in ipairs(u586) do
                    v.Part.CFrame = CFrame_new_ret * v.Offset;
                end;
            end;

            place();
            v584.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            u585 = RunService.Heartbeat:Connect(place);
        else
            v584.Parent = v582;
            v584.CFrame = v583 or CFrame.new();
        end;

        setRate(v584, true);

        for _, descendant in ipairs(v584:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") and (descendant.Rate > 0 and descendant.Rate < 1) then
                descendant:Emit(1);
            end;
        end;

        while u575.Parent and (v582.Parent and (u575:GetAttribute(u577) and (u575:GetAttribute("Health") or 1) > 0)) do
            task.wait(0.15);
        end;

        setRate(v584, false);
        game.Debris:AddItem(v584, 2.5);

        if u585 then
            task.delay(2.5, function() -- Line: 1879
                -- upvalues: u585 (ref)
                u585:Disconnect();
            end);
        end;

        u574.PriestAuras[u580] = nil;
    end);
end;

local Color3_fromRGB_ret8 = Color3.fromRGB(246, 200, 112);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 196, 96);

local function haloRing(p589, p590, p591) -- Line: 1895
    -- upvalues: Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy)
    local Part = Instance.new("Part");
    Part.Name = "HaloArmRing";
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Massless = true;
    Part.CastShadow = false;
    Part.CFrame = p589.CFrame;
    local Weld = Instance.new("Weld");
    Weld.Part0 = p589;
    Weld.Part1 = Part;
    Weld.C0 = CFrame.new(0, p590, 0);
    Weld.Parent = Part;
    local v592 = {};

    for i = 1, 18 do
        local Part2 = Instance.new("Part");
        Part2.Name = "Seg";
        Part2.Material = Enum.Material.Neon;
        Part2.Color = Color3_fromRGB_ret8;
        Part2.Transparency = 1;
        Part2.Size = Vector3.new(0.29405308, 0.07, 0.07);
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.Massless = true;
        Part2.CastShadow = false;
        local v593 = CFrame.Angles(0, i / 18 * 3.141592653589793 * 2, 0) * CFrame.new(0, 0, -0.78);
        Part2.CFrame = Part.CFrame * v593;
        local Weld2 = Instance.new("Weld");
        Weld2.Part0 = Part;
        Weld2.Part1 = Part2;
        Weld2.C0 = v593;
        Weld2.Parent = Part2;
        Part2.Parent = Part;
        table.insert(v592, Part2);
        local _ = i;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret9;
    PointLight.Range = 3.5;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = Part;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://90763593059092";
    ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret8, Color3_fromRGB_ret9);
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.12), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(0.5, 0.9);
    ParticleEmitter.Speed = NumberRange.new(0.3, 0.8);
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Cylinder;
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Parent = Attachment;
    Attachment.CFrame = CFrame.new();
    Part.Parent = p589;

    return {
        Holder = Part,
        Weld = Weld,
        Segments = v592,
        Light = PointLight,
        Motes = ParticleEmitter,
        Height = p590,
        Phase = p591
    };
end;

function v22.HaloArms(u594, u595) -- Line: 1963
    -- upvalues: haloRing (copy), GameSpeed (copy), TweenService (copy), RunService (copy)
    u594.HaloArmRings = u594.HaloArmRings or {};

    if u594.HaloArmRings[u595] then
        return;
    end;

    u594.HaloArmRings[u595] = true;
    task.spawn(function() -- Line: 1967
        -- upvalues: u595 (copy), haloRing (ref), u594 (copy), GameSpeed (ref), TweenService (ref), RunService (ref)
        local v596 = os.clock() + 3;

        while os.clock() < v596 and not u595:GetAttribute("Haloed") do
            task.wait(0.05);
        end;

        local u597 = {};

        if u595:GetAttribute("Haloed") then
            for i, v in ipairs({ "Right Arm", "Left Arm" }) do
                local v598 = u595:FindFirstChild(v);

                if v598 and v598:IsA("BasePart") then
                    local v599 = haloRing(v598, -0.35, i * 3.141592653589793);
                    table.insert(u597, v599);
                end;
            end;
        end;

        if #u597 > 0 then
            u594.HaloArmRings[u595] = u597;
        end;

        local TweenInfo_new_ret = TweenInfo.new(GameSpeed.Time(0.35), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        for _, v in ipairs(u597) do
            local v600 = v;

            for _, v2 in ipairs(v.Segments) do
                TweenService:Create(v2, TweenInfo_new_ret, {
                    Transparency = 0.05
                }):Play();
            end;

            TweenService:Create(v600.Light, TweenInfo_new_ret, {
                Brightness = 1.4
            }):Play();
            v600.Motes.Rate = 7;
            v600.Motes:Emit(10);
        end;

        local os_clock_ret = os.clock();
        local v604 = RunService.Heartbeat:Connect(function() -- Line: 1994
            -- upvalues: os_clock_ret (copy), u597 (copy)
            local v601 = os.clock() - os_clock_ret;

            for _, v in ipairs(u597) do
                if v.Weld.Parent then
                    local v602 = math.sin(v601 * 2.2 + v.Phase) * 0.06;
                    local v603 = math.sin(v601 * 1.3 + v.Phase) * 0.12;
                    v.Weld.C0 = CFrame.new(0, v.Height + v602, 0) * CFrame.Angles(v603, v601 * 0.9 + v.Phase, 0);
                end;
            end;
        end);

        while u595.Parent and (u595:GetAttribute("Haloed") and not u595:GetAttribute("Dead")) do
            task.wait(0.2);
        end;

        local TweenInfo_new_ret2 = TweenInfo.new(GameSpeed.Time(0.4), Enum.EasingStyle.Quad, Enum.EasingDirection.In);

        for _, v in ipairs(u597) do
            v.Motes.Rate = 0;

            for _, v2 in ipairs(v.Segments) do
                if v2.Parent then
                    TweenService:Create(v2, TweenInfo_new_ret2, {
                        Transparency = 1
                    }):Play();
                end;
            end;

            TweenService:Create(v.Light, TweenInfo_new_ret2, {
                Brightness = 0
            }):Play();
        end;

        task.wait(GameSpeed.Time(0.45));
        v604:Disconnect();

        for _, v in ipairs(u597) do
            game.Debris:AddItem(v.Holder, 1);
        end;

        u594.HaloArmRings[u595] = nil;
    end);
end;

local Color3_fromRGB_ret10 = Color3.fromRGB(255, 244, 214);

function v22.HaloArmFlash(u605, u606) -- Line: 2030
    -- upvalues: GameSpeed (copy), TweenService (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret8 (copy)
    local u607 = u605.HaloArmRings and u605.HaloArmRings[u606];

    if typeof(u606) ~= "Instance" or type(u607) ~= "table" then
        return;
    end;

    u605.HaloFlashToken = u605.HaloFlashToken or {};
    local u608 = (u605.HaloFlashToken[u606] or 0) + 1;
    u605.HaloFlashToken[u606] = u608;
    local TweenInfo_new_ret = TweenInfo.new(GameSpeed.Time(0.12), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local TweenInfo_new_ret2 = TweenInfo.new(GameSpeed.Time(0.65), Enum.EasingStyle.Quad, Enum.EasingDirection.In);

    for _, v in ipairs(u607) do
        local FlashBase = v.FlashBase;

        if not FlashBase then
            FlashBase = {};
            FlashBase.Size = v.Segments[1] and v.Segments[1].Size;
            FlashBase.Range = v.Light.Range;
        end;

        v.FlashBase = FlashBase;
        local v609 = v;

        for _, v2 in ipairs(v.Segments) do
            if v2.Parent then
                local v610 = v609.FlashBase.Size or v2.Size;
                TweenService:Create(v2, TweenInfo_new_ret, {
                    Transparency = 0,
                    Color = Color3_fromRGB_ret10,
                    Size = Vector3.new(v610.X, v610.Y * 1.9, v610.Z * 1.9)
                }):Play();
            end;
        end;

        TweenService:Create(v609.Light, TweenInfo_new_ret, {
            Brightness = 5,
            Range = v609.FlashBase.Range * 2
        }):Play();

        if v609.Motes then
            v609.Motes:Emit(14);
        end;
    end;

    task.delay(GameSpeed.Time(0.35), function() -- Line: 2051
        -- upvalues: u605 (copy), u606 (copy), u608 (copy), u607 (copy), TweenService (ref), TweenInfo_new_ret2 (copy), Color3_fromRGB_ret8 (ref)
        if u605.HaloFlashToken[u606] ~= u608 or not u606:GetAttribute("Haloed") then
            return;
        end;

        for _, v in ipairs(u607) do
            local v611 = v;

            for _, v2 in ipairs(v.Segments) do
                if v2.Parent then
                    TweenService:Create(v2, TweenInfo_new_ret2, {
                        Transparency = 0.05,
                        Color = Color3_fromRGB_ret8,
                        Size = v611.FlashBase.Size or v2.Size
                    }):Play();
                end;
            end;

            TweenService:Create(v611.Light, TweenInfo_new_ret2, {
                Brightness = 1.4,
                Range = v611.FlashBase.Range
            }):Play();
        end;
    end);
end;

function v22.PriestStatus(u612, u613, p614) -- Line: 2064
    local function groundAnchor() -- Line: 2065
        -- upvalues: u613 (copy), u612 (copy)
        local HumanoidRootPart = u613:FindFirstChild("HumanoidRootPart");

        if not HumanoidRootPart then
            return nil;
        end;

        local v615 = u612:GroundCFrame(HumanoidRootPart, { u613 });

        return HumanoidRootPart, HumanoidRootPart.CFrame:ToObjectSpace(v615);
    end;

    if p614 == "Haloed" then
        u612:HaloArms(u613);

        return;
    end;

    if p614 == "Blessed" then
        u612:PriestAura(u613, "BlessedAura", "Blessed", groundAnchor);

        return;
    end;

    if p614 == "Condemned" then
        if not (u612.PriestChains and u612.PriestChains[u613]) then
            u612:BindChains(u613, 0, 0.3, u613:GetAttribute("CondemnKind") == "Wrath");
        end;

        u612:PriestAura(u613, "CondemnSeal", "Condemned", groundAnchor, 2.2);
    end;
end;

return v22;
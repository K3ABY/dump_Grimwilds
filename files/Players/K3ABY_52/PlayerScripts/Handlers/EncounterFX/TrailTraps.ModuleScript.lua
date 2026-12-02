-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local CollectionService = game:GetService("CollectionService");
local Debris = game:GetService("Debris");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local SoundService = game:GetService("SoundService");
local Lighting = game:GetService("Lighting");
local FX = ReplicatedStorage.Storage.FX;
local LocalPlayer = Players.LocalPlayer;
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(255, 92, 58);
local Color3_fromRGB_ret2 = Color3.fromRGB(44, 30, 22);
local Color3_fromRGB_ret3 = Color3.fromRGB(110, 80, 54);
local Color3_fromRGB_ret4 = Color3.fromRGB(104, 80, 44);
local Color3_fromRGB_ret5 = Color3.fromRGB(122, 100, 74);
local math_rad = math.rad;
local v1 = {};
local u2 = {};
local u3 = {};
local Animation = Instance.new("Animation");
local success, result = pcall(require, ReplicatedStorage.Data.AnimationData);

if success then
    if type(result) == "table" then
        success = result.RangerIdle;
    else
        success = false;
    end;
end;

Animation.AnimationId = success and "rbxassetid://" .. tostring(success) or "";

local function idlePose(p4, p5) -- Line: 40
    -- upvalues: math_rad (copy)
    local v6 = p4 + p5;

    return {
        RootJoint = CFrame.new(0, math.sin(v6 * 2) * 0.03, 0) * CFrame.Angles(0, math.sin(v6 * 0.5) * 0.06981317007977318, 0),
        ["Left Shoulder"] = CFrame.Angles(math_rad(math.sin(v6 * 2) * 3 + 14), 0, 0),
        ["Right Shoulder"] = CFrame.Angles(math_rad(math.sin(v6 * 2 + 1) * 4), 0, 0),
        Neck = CFrame.Angles(math_rad(math.sin(v6 * 0.7) * 3), math_rad(math.sin(v6 * 0.4) * 14), 0)
    };
end;

local function aimPose(p7) -- Line: 50
    -- upvalues: math_rad (copy)
    return {
        RootJoint = CFrame.Angles(0, -0.3490658503988659, 0),
        ["Left Shoulder"] = CFrame.Angles(0, 0.20943951023931956, 0) * CFrame.Angles(2.0943951023931953, 0, 0),
        ["Right Shoulder"] = CFrame.Angles(0, math_rad(70 + 35 * p7), 0) * CFrame.Angles(2.0943951023931953, 0, 0),
        Neck = CFrame.Angles(0.2617993877991494, 0.3490658503988659, 0)
    };
end;

local function loosePose() -- Line: 59
    -- upvalues: aimPose (copy)
    local v8 = aimPose(1);
    v8["Right Shoulder"] = CFrame.Angles(0, 2.234021442552742, 0) * CFrame.Angles(1.8849555921538759, 0, 0);

    return v8;
end;

local function blend(p9, p10, p11) -- Line: 65
    local v12 = {};

    for i, v in p9 do
        v12[i] = v:Lerp(p10[i] or v, p11);
    end;

    return v12;
end;

local function ease(p13) -- Line: 73
    local math_clamp_ret = math.clamp(p13, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function nockArrow() -- Line: 78
    -- upvalues: Color3_fromRGB_ret3 (copy)
    local Part = Instance.new("Part");
    Part.Name = "NockArrow";
    Part.Size = Vector3.new(0.07, 0.07, 1.7);
    Part.Color = Color3_fromRGB_ret3;
    Part.Material = Enum.Material.Wood;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;

    return Part;
end;

local function folder() -- Line: 89
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    return TrailTrapFX;
end;

local function anchor(p14) -- Line: 100
    local Part = Instance.new("Part");
    Part.Name = "TrapHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p14);
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    Part.Parent = TrailTrapFX;

    return Part;
end;

local function effectsGroup() -- Line: 111
    -- upvalues: SoundService (copy)
    return SoundService:FindFirstChild("Effects");
end;

local function flatHost() -- Line: 115
    -- upvalues: SoundService (copy)
    local FortFlat = SoundService:FindFirstChild("FortFlat");

    if not FortFlat then
        FortFlat = Instance.new("Folder");
        FortFlat.Name = "FortFlat";
        FortFlat.Archivable = false;
        FortFlat.Parent = SoundService;
    end;

    return FortFlat;
end;

local function sound(p15, p16, p17, p18) -- Line: 126
    -- upvalues: FX (copy), Random_new_ret (copy), SoundService (copy), Debris (copy)
    local v19 = typeof(p15) == "Instance" and p15 and p15 or FX.Sounds:FindFirstChild(p15);

    if v19 then
        local v20 = v19:Clone();
        v20.Volume = v20.Volume * (p17 or 1);
        local Attribute = v19:GetAttribute("PitchVariance");
        v20.PlaybackSpeed = v20.PlaybackSpeed * ((p18 or 1) * (Attribute and Random_new_ret:NextNumber(1 - Attribute, 1 + Attribute) or 1));

        if not v20.SoundGroup then
            v20.SoundGroup = SoundService:FindFirstChild("Effects");
        end;

        local v21 = (v20.TimeLength > 0 and (v20.TimeLength or 4) or 4) / math.max(v20.PlaybackSpeed, 0.05) + 1;

        if p16 == nil or v19:GetAttribute("Flat") then
            local FortFlat = SoundService:FindFirstChild("FortFlat");

            if not FortFlat then
                FortFlat = Instance.new("Folder");
                FortFlat.Name = "FortFlat";
                FortFlat.Archivable = false;
                FortFlat.Parent = SoundService;
            end;

            v20.Parent = FortFlat;
            v20:Play();

            if not v20.Looped then
                Debris:AddItem(v20, v21);
            end;

            return v20;
        end;

        local Part = Instance.new("Part");
        Part.Name = "TrapHost";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = CFrame.new(p16);
        local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

        if not TrailTrapFX then
            TrailTrapFX = Instance.new("Folder");
            TrailTrapFX.Name = "TrailTrapFX";
            TrailTrapFX.Archivable = false;
            TrailTrapFX.Parent = workspace;
        end;

        Part.Parent = TrailTrapFX;
        v20.RollOffMaxDistance = math.max(v20.RollOffMaxDistance, 200);
        v20.Parent = Part;
        v20:Play();
        Debris:AddItem(Part, v21);

        return v20, Part;
    end;
end;

local Color3_fromRGB_ret6 = Color3.fromRGB(126, 90, 54);
local Color3_fromRGB_ret7 = Color3.fromRGB(96, 74, 52);
local Color3_fromRGB_ret8 = Color3.fromRGB(88, 82, 76);
local u22 = {
    Blast = {
        { "Wyrm.Fire.Impact.Burst", 3.2, 6 },
        {
            "Wyrm.Fire.Impact.Licks",
            2.6,
            12,
            Speed = 1.6
        },
        {
            "Wyrm.Fire.Impact.Embers",
            1.6,
            34,
            Speed = 1.9
        },
        {
            "Wyrm.Fire.Impact.Smoke",
            3.4,
            10,
            Life = 2.8,
            Speed = 1.4,
            Color = Color3_fromRGB_ret8
        },
        { "Gloom.DustRing", 1.15, 1 },
        { "Gloom.DustBurst", 2.2, 2 },
        {
            "Gloom.Rubble",
            2.4,
            18,
            SpeedRange = { 28, 52 },
            Spread = 28
        },
        {
            "Gloom.Grit",
            2.2,
            30,
            Speed = 2
        },
        {
            "Combat.BluntGround.Chips",
            3,
            20,
            Speed = 1.8,
            Color = Color3_fromRGB_ret7
        },
        {
            "Combat.BluntHeavy.DustUp",
            5,
            8,
            SpeedRange = { 22, 40 },
            Life = 2.2,
            Spread = 12,
            Color = Color3.fromRGB(120, 100, 78)
        }
    },
    Muzzle = {
        {
            "Wyrm.Fire.Mouth.Licks",
            2,
            10,
            Speed = 1.2
        },
        { "Wyrm.Fire.Mouth.Core", 2.5, 1 },
        { "Wyrm.Fire.Mouth.Embers", 1.6, 16 },
        {
            "Wyrm.Fire.Mouth.Smoke",
            2.6,
            10,
            Life = 2.2,
            Color = Color3_fromRGB_ret8
        },
        { "Wyrm.Fire.Impact.Burst", 1.6, 3 }
    },
    ArrowPuff = { { "Combat.DodgeDust.DustSmall", 1.2, 1 }, { "Gloom.Grit", 0.8, 4 } },
    StrafeKick = {
        { "Combat.DodgeDust.DustSmall", 1.6, 1 },
        { "Gloom.Grit", 1, 6 },
        {
            "Combat.BluntGround.Chips",
            1.2,
            3,
            Color = Color3_fromRGB_ret7
        }
    },
    LogHit = {
        { "Combat.BluntHeavy.Shock", 1.6, 1 },
        { "Combat.BluntHeavy.Impact", 1.4, 1 },
        { "Combat.BluntHeavy.Dust", 1.6, 1 },
        {
            "Combat.BluntGround.Chips",
            2.2,
            16,
            Speed = 1.3,
            Color = Color3_fromRGB_ret6
        }
    },
    LogSweep = { {
            "Gloom.Grit",
            1,
            6,
            Speed = 0.8
        }, { "Combat.DodgeDust.DustSmall", 1.5, 1 } },
    BearSnap = { { "Foreman.PickHit.Sparks", 1.4, 1 }, { "Foreman.PickHit.Chips", 1.5, 10 }, { "Foreman.PickHit.Puff", 1.6, 4 }, { "Gloom.Grit", 0.9, 8 } },
    PitBurst = {
        { "Foreman.RootBurst.Dust", 1.8, 6 },
        { "Gloom.DustBurst", 0.9, 1 },
        {
            "Combat.BluntGround.Chips",
            2,
            14,
            Color = Color3_fromRGB_ret6
        },
        { "Gloom.Grit", 1.2, 12 }
    }
};
local u23 = {};

local function emitterAt(p24) -- Line: 213
    -- upvalues: u23 (copy), FX (copy)
    local v25 = u23[p24];

    if v25 == nil then
        v25 = FX;

        for i in p24:gmatch("[^%.]+") do
            if v25 then
                v25 = v25:FindFirstChild(i);
            end;
        end;

        if not (v25 and (v25:IsA("ParticleEmitter") and v25)) then
            v25 = false;
        end;

        u23[p24] = v25;
    end;

    return v25 or nil;
end;

local function scaleSequence(p26, p27) -- Line: 226
    local v28 = {};

    for _, v in p26.Keypoints do
        table.insert(v28, NumberSequenceKeypoint.new(v.Time, v.Value * p27, v.Envelope * p27));
    end;

    return NumberSequence.new(v28);
end;

local function shapeEmitter(p29, p30, p31) -- Line: 234
    -- upvalues: scaleSequence (copy)
    local v32 = p29:Clone();
    v32.Enabled = false;
    v32.Size = scaleSequence(v32.Size, p30[2] * p31);

    if p30.Speed then
        v32.Speed = NumberRange.new(v32.Speed.Min * p30.Speed, v32.Speed.Max * p30.Speed);
    end;

    if p30.SpeedRange then
        v32.Speed = NumberRange.new(p30.SpeedRange[1] * p31, p30.SpeedRange[2] * p31);
    end;

    if p30.Life then
        v32.Lifetime = NumberRange.new(v32.Lifetime.Min * p30.Life, v32.Lifetime.Max * p30.Life);
    end;

    if p30.Color then
        v32.Color = ColorSequence.new(p30.Color);
    end;

    if p30.Spread then
        v32.SpreadAngle = Vector2.new(p30.Spread, p30.Spread);
    end;

    return v32;
end;

local function emitAt(p33, p34, p35) -- Line: 256
    -- upvalues: u22 (copy), emitterAt (copy), shapeEmitter (copy), Debris (copy)
    local v36 = u22[p33];

    if v36 then
        local v37 = p35 or 1;
        local Part = Instance.new("Part");
        Part.Name = "TrapFXHost";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = p34;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;
        local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

        if not TrailTrapFX then
            TrailTrapFX = Instance.new("Folder");
            TrailTrapFX.Name = "TrailTrapFX";
            TrailTrapFX.Archivable = false;
            TrailTrapFX.Parent = workspace;
        end;

        Part.Parent = TrailTrapFX;
        local v38 = 0;

        for _, v in v36 do
            local v39 = emitterAt(v[1]);

            if v39 then
                local v40 = shapeEmitter(v39, v, v37);
                v40.Parent = Attachment;
                v40:Emit(v[3]);
                v38 = math.max(v38, v40.Lifetime.Max);
            end;
        end;

        Debris:AddItem(Part, v38 + 0.5);

        return Part;
    end;
end;

local function bodyOf(p41) -- Line: 283
    local v42;

    if typeof(p41) == "Instance" then
        v42 = p41:IsA("Player") and p41.Character;
    else
        v42 = false;
    end;

    local v43;

    if v42 then
        v43 = v42:FindFirstChild("Torso") or v42:FindFirstChild("HumanoidRootPart");
    else
        v43 = v42;
    end;

    return v43, v42;
end;

local function dust(p44, p45, p46) -- Line: 288
    -- upvalues: Random_new_ret (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), Debris (copy)
    for i = 1, p45 do
        local Part = Instance.new("Part");
        Part.Name = "TrapDust";
        local v47 = Random_new_ret:NextNumber(0.25, 0.6);
        Part.Size = Vector3.new(v47, v47 * 0.7, v47);
        Part.Color = Color3_fromRGB_ret5:Lerp(Color3_fromRGB_ret2, Random_new_ret:NextNumber(0, 0.5));
        Part.Material = Enum.Material.Ground;
        Part.Anchored = false;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        local CFrame_new = CFrame.new;
        local v48 = Random_new_ret:NextNumber(-0.5, 0.5);
        Part.CFrame = CFrame_new(p44 + Vector3.new(v48, 0.3, Random_new_ret:NextNumber(-0.5, 0.5))) * CFrame.Angles(Random_new_ret:NextNumber(0, 6), Random_new_ret:NextNumber(0, 6), 0);
        local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

        if not TrailTrapFX then
            TrailTrapFX = Instance.new("Folder");
            TrailTrapFX.Name = "TrailTrapFX";
            TrailTrapFX.Archivable = false;
            TrailTrapFX.Parent = workspace;
        end;

        Part.Parent = TrailTrapFX;
        local v49 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v50 = math.cos(v49) * Random_new_ret:NextNumber(3, p46);
        local v51 = Random_new_ret:NextNumber(6, 14);
        local v52 = math.sin(v49) * Random_new_ret:NextNumber(3, p46);
        Part.AssemblyLinearVelocity = Vector3.new(v50, v51, v52);
        local v53 = Random_new_ret:NextNumber(-10, 10);
        local v54 = Random_new_ret:NextNumber(-10, 10);
        Part.AssemblyAngularVelocity = Vector3.new(v53, v54, Random_new_ret:NextNumber(-10, 10));
        task.delay(0.6, function() -- Line: 302
            -- upvalues: Part (copy), TweenService (ref)
            if Part.Parent then
                TweenService:Create(Part, TweenInfo.new(0.4), {
                    Transparency = 1
                }):Play();
            end;
        end);
        Debris:AddItem(Part, 1.1);
        local _ = i;
    end;
end;

local function disc(p55, p56, p57, p58, p59, p60, p61) -- Line: 311
    local Part = Instance.new("Part");
    Part.Name = p55;
    Part.Shape = Enum.PartType.Cylinder;
    Part.Material = p57;
    Part.Color = p56;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(p61, p59, p59);
    Part.CFrame = CFrame.new(p58) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part.Transparency = p60;
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    Part.Parent = TrailTrapFX;

    return Part;
end;

local function ring(p62, p63, p64, p65) -- Line: 325
    -- upvalues: Color3_fromRGB_ret (copy), disc (copy), Color3_fromRGB_ret2 (copy), TweenService (copy)
    local v66 = p65 or Color3_fromRGB_ret;
    local v67 = p62 + Vector3.new(0, 0.12, 0);
    local v68 = disc("VolleyRing", v66, Enum.Material.Neon, v67, p63 * 2, 0.35, 0.06);
    local v69 = disc("VolleyHole", Color3_fromRGB_ret2, Enum.Material.SmoothPlastic, v67 + Vector3.new(0, 0.03, 0), p63 * 2 - 0.8, 0.25, 0.06);
    local v70 = disc("VolleyFill", v66, Enum.Material.Neon, v67 + Vector3.new(0, 0.06, 0), 0.4, 0.7, 0.06);
    TweenService:Create(v70, TweenInfo.new(p64, Enum.EasingStyle.Linear), {
        Transparency = 0.5,
        Size = Vector3.new(0.06, p63 * 2 - 0.8, p63 * 2 - 0.8)
    }):Play();
    TweenService:Create(v68, TweenInfo.new(p64 * 0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Transparency = 0.05
    }):Play();

    return { v68, v69, v70 };
end;

local function arrow() -- Line: 336
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local Part = Instance.new("Part");
    Part.Name = "VolleyArrow";
    Part.Size = Vector3.new(0.11, 0.11, 2.5);
    Part.Color = Color3_fromRGB_ret3;
    Part.Material = Enum.Material.Wood;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    local Part2 = Instance.new("Part");
    Part2.Name = "Fletch";
    Part2.Size = Vector3.new(0.3, 0.03, 0.5);
    Part2.Color = Color3_fromRGB_ret4;
    Part2.Material = Enum.Material.Fabric;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Parent = Part;

    return Part, Part2;
end;

local function fly(u71, u72, u73, u74, u75, u76) -- Line: 353
    -- upvalues: arrow (copy), RunService (copy), TweenService (copy), Debris (copy)
    local u77, u78 = arrow();
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    u77.Parent = TrailTrapFX;

    local function place(p79, p80) -- Line: 356
        -- upvalues: u77 (copy), u78 (copy)
        local v81 = p80.Magnitude > 0.01 and CFrame.lookAt(p79, p79 + p80) or CFrame.new(p79);
        u77.CFrame = v81;
        u78.CFrame = v81 * CFrame.new(0, 0, 1);
    end;

    local function at(p82) -- Line: 361
        -- upvalues: u71 (copy), u72 (copy), u75 (copy)
        return u71:Lerp(u72, p82) + Vector3.new(0, u75 * 4 * p82 * (1 - p82), 0);
    end;

    place(u71, u72 - u71);
    u77.Transparency = 1;
    u78.Transparency = 1;
    local u83 = nil;
    u83 = RunService.Heartbeat:Connect(function() -- Line: 367
        -- upvalues: u73 (copy), u74 (copy), u77 (copy), u78 (copy), u83 (ref), u71 (copy), u72 (copy), u75 (copy), place (copy), u76 (copy), TweenService (ref), Debris (ref)
        local v84 = (os.clock() - u73) / u74;

        if v84 < 0 then
            return;
        end;

        u77.Transparency = 0;
        u78.Transparency = 0;

        if v84 < 1 then
            local v85 = u71:Lerp(u72, v84) + Vector3.new(0, u75 * 4 * v84 * (1 - v84), 0);
            local math_min_ret = math.min(v84 + 0.02, 1);
            place(v85, u71:Lerp(u72, math_min_ret) + Vector3.new(0, u75 * 4 * math_min_ret * (1 - math_min_ret), 0) - (u71:Lerp(u72, v84) + Vector3.new(0, u75 * 4 * v84 * (1 - v84), 0)));

            return;
        end;

        u83:Disconnect();
        local v86 = u71:Lerp(u72, 1) + Vector3.new(0, u75 * 4 * 1 * 0, 0) - (u71:Lerp(u72, 0.97) + Vector3.new(0, u75 * 4 * 0.97 * 0.030000000000000027, 0));
        place(u72 - (v86.Magnitude > 0.01 and (v86.Unit or Vector3.new(0, -1, 0)) or Vector3.new(0, -1, 0)) * 0.9, v86);
        task.delay(u76 or 4, function() -- Line: 376
            -- upvalues: u77 (ref), TweenService (ref), u78 (ref)
            if u77.Parent then
                TweenService:Create(u77, TweenInfo.new(0.6), {
                    Transparency = 1
                }):Play();
                TweenService:Create(u78, TweenInfo.new(0.6), {
                    Transparency = 1
                }):Play();
            end;
        end);
        Debris:AddItem(u77, (u76 or 4) + 1);
    end);
end;

local function archerOf(p87) -- Line: 389
    -- upvalues: u3 (copy)
    local v88;

    if typeof(p87) == "Instance" then
        v88 = p87:FindFirstChild("Archer");
    else
        v88 = false;
    end;

    if v88 then
        v88 = u3[v88];
    end;

    return v88;
end;

local function aimArcher(p89, p90) -- Line: 394
    local Outward = p89.Outward;
    local v91 = (p90 - p89.Rest.Position) * Vector3.new(1, 0, 1);

    if v91.Magnitude < 0.1 then
        return;
    end;

    local Unit = v91.Unit;
    local math_atan2_ret = math.atan2(-Unit.X, -Unit.Z);
    local math_atan2_ret2 = math.atan2(-Outward.X, -Outward.Z);
    p89.YawFrom = p89.Yaw;
    p89.YawTo = math_atan2_ret2 + math.clamp((math_atan2_ret - math_atan2_ret2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, -1.3089969389957472, 1.3089969389957472);
end;

local function launchPoint(p92) -- Line: 407
    local ArrowRest = p92.ArrowRest;

    return ArrowRest and (ArrowRest.Parent and ArrowRest.WorldPosition) or p92.Rest.Position + Vector3.new(0, 1.5, 0);
end;

function v1.TrailVolley(u93, u94, u95, u96, u97, p98) -- Line: 412
    -- upvalues: ring (copy), u3 (copy), aimArcher (copy), sound (copy), Random_new_ret (copy), fly (copy), emitAt (copy), LocalPlayer (copy)
    if typeof(u93) ~= "Vector3" or typeof(u94) ~= "Vector3" then
        return;
    end;

    local u99 = ring(u94, u95, u96);
    local u100;

    if typeof(p98) == "Instance" then
        u100 = p98:FindFirstChild("Archer");
    else
        u100 = false;
    end;

    if u100 then
        u100 = u3[u100];
    end;

    local u101;

    if u100 then
        local math_max_ret = math.max(0, u96 - 0.5);
        u101 = math.min(0.7, math_max_ret);
        aimArcher(u100, u94);
        u100.FromPose = u100.LastPose;
        u100.FromWeight = u100.LastWeight or 0;
        u100.Shot = os.clock();
        u100.ShotRelease = u101;
    else
        u101 = 0;
    end;

    task.delay(u101, function() -- Line: 425
        -- upvalues: u100 (copy), u93 (copy), sound (ref), u96 (copy), u101 (ref), u94 (copy), u97 (copy), Random_new_ret (ref), u95 (copy), fly (ref)
        local v102;

        if u100 then
            local v103 = u100;
            local ArrowRest = v103.ArrowRest;
            v102 = ArrowRest and (ArrowRest.Parent and ArrowRest.WorldPosition) or v103.Rest.Position + Vector3.new(0, 1.5, 0) or u93;
        else
            v102 = u93;
        end;

        sound("FortVolleyRelease", v102, u100 and 0.8 or 1);
        sound("BowRelease", v102, 0.6, 0.95);
        local os_clock_ret = os.clock();
        local v104 = u96 - u101;
        local Magnitude = (u94 - v102).Magnitude;

        for i = 1, u97 or 10 do
            local v105 = (i - 1) / math.max(u97 or 10, 1) * math.min(0.2, v104 * 0.2);
            local v106 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v107 = Random_new_ret:NextNumber();
            local v108 = math.sqrt(v107) * u95 * 0.85;
            local v109 = math.cos(v106) * v108;
            local v110 = math.sin(v106) * v108;
            local v111 = u94 + Vector3.new(v109, 0.1, v110);
            local v112 = Random_new_ret:NextNumber(-0.3, 0.3);
            local v113 = Random_new_ret:NextNumber(0, 0.3);
            fly(v102 + Vector3.new(v112, v113, Random_new_ret:NextNumber(-0.3, 0.3)), v111, os_clock_ret + v105, math.max(0.3, v104 - v105), 8 + Magnitude * 0.18, (u97 or 10) > 12 and 1.8 or 4);
            local _ = i;
        end;
    end);
    task.delay(math.max(0, u96 - 0.5), function() -- Line: 441
        -- upvalues: sound (ref), u94 (copy)
        sound("FortArrowRain", u94, 1);
    end);
    task.delay(u96, function() -- Line: 444
        -- upvalues: u99 (copy), sound (ref), u94 (copy), Random_new_ret (ref), u95 (copy), emitAt (ref), LocalPlayer (ref)
        for _, v in u99 do
            if v.Parent then
                v:Destroy();
            end;
        end;

        sound("FortArrowLand", u94, 1);

        for i = 1, 5 do
            local v114 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v115 = Random_new_ret:NextNumber();
            local v116 = math.sqrt(v115) * u95 * 0.85;
            local CFrame_new = CFrame.new;
            local v117 = math.cos(v114) * v116;
            local v118 = math.sin(v114) * v116;
            emitAt("ArrowPuff", CFrame_new(u94 + Vector3.new(v117, 0.2, v118)));
            local _ = i;
        end;

        local v119 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

        if v119 then
            local Magnitude = (Vector3.new(v119.Position.X, 0, v119.Position.Z) - Vector3.new(u94.X, 0, u94.Z)).Magnitude;

            if u95 < Magnitude and Magnitude < u95 + 8 then
                sound("FortArrowWhizz", nil, 0.9);
            end;
        end;
    end);
end;

local Color3_fromRGB_ret9 = Color3.fromRGB(255, 170, 60);
local Color3_fromRGB_ret10 = Color3.fromRGB(150, 146, 140);
local Color3_fromRGB_ret11 = Color3.fromRGB(30, 24, 20);
local Color3_fromRGB_ret12 = Color3.fromRGB(28, 28, 30);

local function fxSound(...) -- Line: 471
    -- upvalues: ReplicatedStorage (copy)
    local FX2 = ReplicatedStorage.Storage.FX;

    for _, v in { ... } do
        if FX2 then
            FX2 = FX2:FindFirstChild(v);
        end;
    end;

    return FX2;
end;

local function puff(p120, p121, p122, p123) -- Line: 479
    -- upvalues: Color3_fromRGB_ret10 (copy), Random_new_ret (copy), TweenService (copy), Debris (copy)
    for i = 1, p121 do
        local Part = Instance.new("Part");
        Part.Name = "CannonSmoke";
        Part.Shape = Enum.PartType.Ball;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.Color = Color3_fromRGB_ret10;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        local v124 = p122 * Random_new_ret:NextNumber(0.7, 1.3);
        Part.Size = Vector3.new(1, 1, 1) * v124;
        Part.Transparency = 0.25;
        local CFrame_new = CFrame.new;
        local v125 = Random_new_ret:NextNumber(-1, 1);
        local v126 = Random_new_ret:NextNumber(0, 1);
        Part.CFrame = CFrame_new(p120 + Vector3.new(v125, v126, Random_new_ret:NextNumber(-1, 1)) * p122 * 0.4);
        local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

        if not TrailTrapFX then
            TrailTrapFX = Instance.new("Folder");
            TrailTrapFX.Name = "TrailTrapFX";
            TrailTrapFX.Archivable = false;
            TrailTrapFX.Parent = workspace;
        end;

        Part.Parent = TrailTrapFX;
        local v127 = Random_new_ret:NextNumber(-1, 1);
        local v128 = Random_new_ret:NextNumber(0.6, 1) * p123;
        local v129 = Vector3.new(v127, v128, Random_new_ret:NextNumber(-1, 1)) * p122;
        local v130 = Random_new_ret:NextNumber(1.2, 1.9);
        TweenService:Create(Part, TweenInfo.new(v130, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Transparency = 1,
            CFrame = Part.CFrame + v129,
            Size = Vector3.new(1, 1, 1) * v124 * 2.2
        }):Play();
        Debris:AddItem(Part, v130 + 0.1);
        local _ = i;
    end;
end;

local function flash(p131, p132, p133) -- Line: 499
    -- upvalues: Color3_fromRGB_ret9 (copy), TweenService (copy), Debris (copy)
    local Part = Instance.new("Part");
    Part.Name = "CannonFlash";
    Part.Shape = Enum.PartType.Ball;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret9;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(1, 1, 1) * p132 * 0.3;
    Part.Transparency = 0.1;
    Part.CFrame = CFrame.new(p131);
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    Part.Parent = TrailTrapFX;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret9;
    PointLight.Range = p132 * 2.5;
    PointLight.Brightness = 4;
    PointLight.Parent = Part;
    TweenService:Create(Part, TweenInfo.new(p133, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(1, 1, 1) * p132
    }):Play();
    TweenService:Create(PointLight, TweenInfo.new(p133), {
        Brightness = 0
    }):Play();
    Debris:AddItem(Part, p133 + 0.1);
end;

local function shake(p134, p135) -- Line: 520
    -- upvalues: LocalPlayer (copy), RunService (copy), Random_new_ret (copy)
    local Character = LocalPlayer.Character;
    local u136;

    if Character then
        u136 = Character:FindFirstChildOfClass("Humanoid");
    else
        u136 = Character;
    end;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if not (u136 and Character) then
        return;
    end;

    local Magnitude = (Character.Position - p134).Magnitude;

    if p135 * 3.5 < Magnitude then
        return;
    end;

    local u137 = 0.45 * (1 - Magnitude / (p135 * 3.5));
    local os_clock_ret = os.clock();
    local u138 = nil;
    u138 = RunService.RenderStepped:Connect(function() -- Line: 530
        -- upvalues: os_clock_ret (copy), u136 (copy), u138 (ref), u137 (copy), Random_new_ret (ref)
        local v139 = os.clock() - os_clock_ret;

        if v139 > 0.45 or not u136.Parent then
            u136.CameraOffset = Vector3.new(0, 0, 0);
            u138:Disconnect();

            return;
        end;

        local v140 = Random_new_ret:NextNumber(-1, 1);
        local v141 = Random_new_ret:NextNumber(-1, 1);
        u136.CameraOffset = Vector3.new(v140, v141, Random_new_ret:NextNumber(-1, 1)) * (u137 * (1 - v139 / 0.45));
    end);
end;

function v1.FieldCannon(u142, u143, p144, p145, u146, u147) -- Line: 542
    -- upvalues: ring (copy), Color3_fromRGB_ret9 (copy), flash (copy), emitAt (copy), puff (copy), sound (copy), Color3_fromRGB_ret12 (copy), emitterAt (copy), Color3_fromRGB_ret8 (copy), scaleSequence (copy), RunService (copy), Debris (copy)
    if typeof(u142) ~= "Vector3" or typeof(u143) ~= "Vector3" then
        return;
    end;

    local u148 = ring(u143, p144, p145, Color3_fromRGB_ret9);
    local math_max_ret = math.max(0, p145 - u146);
    task.delay(math_max_ret, function() -- Line: 546
        -- upvalues: u147 (copy), u143 (copy), u142 (copy), flash (ref), emitAt (ref), puff (ref), sound (ref), Color3_fromRGB_ret12 (ref), emitterAt (ref), Color3_fromRGB_ret8 (ref), scaleSequence (ref), RunService (ref), u146 (copy), Debris (ref)
        local v149 = typeof(u147) == "Instance" and (u147.Parent and u147:GetPivot().LookVector) or (u143 - u142).Unit;
        flash(u142 + v149 * 0.6, 4, 0.25);
        emitAt("Muzzle", CFrame.lookAt(u142, u142 + v149) * CFrame.Angles(-1.5707963267948966, 0, 0));
        puff(u142 + v149 * 1.2, 3, 2.2, 1);
        sound("FortCannonFire", u142, 1);
        local Part = Instance.new("Part");
        Part.Name = "Cannonball";
        Part.Shape = Enum.PartType.Ball;
        Part.Material = Enum.Material.Metal;
        Part.Color = Color3_fromRGB_ret12;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Size = Vector3.new(1.5, 1.5, 1.5);
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;
        local v150 = emitterAt("Status.Applied.Burning.Smoke");

        if v150 then
            local v151 = v150:Clone();
            v151.Color = ColorSequence.new(Color3_fromRGB_ret8);
            v151.Size = scaleSequence(v151.Size, 1.3);
            v151.Lifetime = NumberRange.new(0.8, 1.2);
            v151.Rate = 45;
            v151.Enabled = true;
            v151.Parent = Attachment;
        end;

        local v152 = emitterAt("Status.Applied.Burning.Flames");

        if v152 then
            local v153 = v152:Clone();
            v153.Size = scaleSequence(v153.Size, 1.2);
            v153.Rate = 25;
            v153.Enabled = true;
            v153.Parent = Attachment;
        end;

        local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

        if not TrailTrapFX then
            TrailTrapFX = Instance.new("Folder");
            TrailTrapFX.Name = "TrailTrapFX";
            TrailTrapFX.Archivable = false;
            TrailTrapFX.Parent = workspace;
        end;

        Part.Parent = TrailTrapFX;
        local u154 = 14 + (u143 - u142).Magnitude * 0.12;
        local os_clock_ret = os.clock();
        local u155 = nil;
        u155 = RunService.Heartbeat:Connect(function() -- Line: 584
            -- upvalues: os_clock_ret (copy), u146 (ref), Part (copy), u155 (ref), Attachment (copy), Debris (ref), u142 (ref), u143 (ref), u154 (copy)
            local v156 = (os.clock() - os_clock_ret) / u146;

            if v156 < 1 and Part.Parent then
                Part.CFrame = CFrame.new(u142:Lerp(u143, v156) + Vector3.new(0, u154 * 4 * v156 * (1 - v156), 0));

                return;
            end;

            u155:Disconnect();
            Part.Transparency = 1;

            for _, child in Attachment:GetChildren() do
                child.Enabled = false;
            end;

            Debris:AddItem(Part, 1.3);
        end);
    end);
    task.delay(math.max(0, p145 - 1.2), function() -- Line: 599
        -- upvalues: sound (ref), u143 (copy)
        sound("FortShellWhistle", u143, 1);
    end);
    task.delay(math.max(0, p145 - 0.17), function() -- Line: 602
        -- upvalues: sound (ref), u143 (copy)
        sound("FortCannonPass", u143, 1);
    end);
    task.delay(p145, function() -- Line: 605
        -- upvalues: u148 (copy)
        for _, v in u148 do
            if v.Parent then
                v:Destroy();
            end;
        end;
    end);
end;

local u157 = 0;

local function shellShock(p158) -- Line: 616
    -- upvalues: u157 (ref), Lighting (copy), SoundService (copy), sound (copy), TweenService (copy)
    u157 = u157 + 1;
    local u159 = u157;
    local u160 = Lighting:FindFirstChild("FortShock") or Instance.new("ColorCorrectionEffect");
    u160.Name = "FortShock";
    u160.Saturation = -0.7 * p158;
    u160.Contrast = 0.2 * p158;
    u160.Brightness = 0.06 * p158;
    u160.TintColor = Color3.fromRGB(255, 236, 220);
    u160.Parent = Lighting;
    local u161 = Lighting:FindFirstChild("FortShockBlur") or Instance.new("BlurEffect");
    u161.Name = "FortShockBlur";
    u161.Size = 10 * p158;
    u161.Parent = Lighting;
    local Effects = SoundService:FindFirstChild("Effects");
    local u162;

    if Effects then
        u162 = Effects:FindFirstChild("FortMuffle") or Instance.new("EqualizerSoundEffect");
    else
        u162 = Effects;
    end;

    if u162 then
        u162.Name = "FortMuffle";
        u162.Priority = 10;
        u162.LowGain = 0;
        u162.MidGain = -14 * p158;
        u162.HighGain = -40 * p158;
        u162.Parent = Effects;
    end;

    sound("FortEarRing", nil, p158);
    task.delay(0.5, function() -- Line: 641
        -- upvalues: u159 (copy), u157 (ref), TweenService (ref), u160 (copy), u161 (copy), u162 (copy)
        if u159 ~= u157 then
            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        TweenService:Create(u160, TweenInfo_new_ret, {
            Saturation = 0,
            Contrast = 0,
            Brightness = 0,
            TintColor = Color3.new(1, 1, 1)
        }):Play();
        TweenService:Create(u161, TweenInfo_new_ret, {
            Size = 0
        }):Play();

        if u162 then
            TweenService:Create(u162, TweenInfo_new_ret, {
                MidGain = 0,
                HighGain = 0
            }):Play();
        end;
    end);
end;

local u163 = 0;

local function nearBlur(p164) -- Line: 654
    -- upvalues: u163 (ref), Lighting (copy), TweenService (copy)
    u163 = u163 + 1;
    local u165 = u163;
    local u166 = Lighting:FindFirstChild("FortNearBlur") or Instance.new("BlurEffect");
    u166.Name = "FortNearBlur";
    u166.Size = 7 * p164;
    u166.Parent = Lighting;
    task.delay(0.25, function() -- Line: 661
        -- upvalues: u165 (copy), u163 (ref), TweenService (ref), u166 (copy)
        if u165 ~= u163 then
            return;
        end;

        TweenService:Create(u166, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = 0
        }):Play();
    end);
end;

function v1.FieldCannonHit(u167, p168) -- Line: 667
    -- upvalues: flash (copy), emitAt (copy), dust (copy), disc (copy), Color3_fromRGB_ret11 (copy), TweenService (copy), Debris (copy), sound (copy), shake (copy), LocalPlayer (copy), shellShock (copy), nearBlur (copy)
    if typeof(u167) ~= "Vector3" then
        return;
    end;

    local v169 = p168 or 10;
    flash(u167 + Vector3.new(0, 1.5, 0), v169 * 1.4, 0.35);
    emitAt("Blast", CFrame.new(u167 + Vector3.new(0, 0.3, 0)), v169 / 10);
    dust(u167, 10, 20);
    local u170 = disc("CannonScorch", Color3_fromRGB_ret11, Enum.Material.SmoothPlastic, u167 + Vector3.new(0, 0.08, 0), v169 * 1.3, 0.12, 0.05);
    task.delay(8, function() -- Line: 674
        -- upvalues: u170 (copy), TweenService (ref)
        if u170.Parent then
            TweenService:Create(u170, TweenInfo.new(3), {
                Transparency = 1
            }):Play();
        end;
    end);
    Debris:AddItem(u170, 11.2);
    sound("FortCannonImpact", u167, 1);
    task.delay(0.2, function() -- Line: 681
        -- upvalues: sound (ref), u167 (copy)
        sound("FortDirtRain", u167, 1);
    end);
    shake(u167, v169 * 1.4);
    local v171 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

    if v171 then
        local Magnitude = (v171.Position - u167).Magnitude;

        if Magnitude < v169 * 1.6 then
            shellShock((math.clamp(1.25 - Magnitude / (v169 * 1.6), 0.45, 1)));

            return;
        end;

        if Magnitude < v169 * 3.5 then
            nearBlur((math.clamp(1.3 - Magnitude / (v169 * 3.5), 0.35, 1)));
        end;
    end;
end;

function v1.FieldStrafe(u172, u173, u174, p175, u176) -- Line: 696
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), Debris (copy), sound (copy), RunService (copy), Random_new_ret (copy), fly (copy), emitAt (copy), LocalPlayer (copy)
    if typeof(u172) ~= "Vector3" or (typeof(u173) ~= "Vector3" or typeof(u174) ~= "Vector3") then
        return;
    end;

    local Magnitude = (u174 - u173).Magnitude;

    if Magnitude < 1 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "StrafeLine";
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.45, 0.06, Magnitude);
    Part.CFrame = CFrame.lookAt((u173 + u174) / 2 + Vector3.new(0, 0.14, 0), u174 + Vector3.new(0, 0.14, 0));
    Part.Transparency = 0.5;
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    Part.Parent = TrailTrapFX;
    TweenService:Create(Part, TweenInfo.new(p175 * 0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Transparency = 0.05
    }):Play();
    Debris:AddItem(Part, p175 + u176 + 0.1);
    task.delay(math.max(0, p175 - 0.25), function() -- Line: 712
        -- upvalues: sound (ref), u172 (copy)
        sound("FortCrossbowRapid", u172, 1);
    end);
    task.delay(p175, function() -- Line: 715
        -- upvalues: sound (ref), u173 (copy), RunService (ref), u176 (copy), Part (copy), u174 (copy), Random_new_ret (ref), u172 (copy), fly (ref), emitAt (ref), LocalPlayer (ref)
        local _, u177 = sound("FortArrowStrafe", u173, 1);
        local os_clock_ret = os.clock();
        local u178 = 0;
        local u179 = false;
        local u180 = nil;
        u180 = RunService.Heartbeat:Connect(function() -- Line: 721
            -- upvalues: os_clock_ret (copy), u176 (ref), u180 (ref), Part (ref), u173 (ref), u174 (ref), u177 (copy), u178 (ref), Random_new_ret (ref), u172 (ref), fly (ref), emitAt (ref), u179 (ref), LocalPlayer (ref), sound (ref)
            local v181 = (os.clock() - os_clock_ret) / u176;

            if v181 >= 1 then
                u180:Disconnect();

                if Part.Parent then
                    Part:Destroy();
                end;

                return;
            end;

            local v182 = u173:Lerp(u174, v181);

            if u177 and u177.Parent then
                u177.CFrame = CFrame.new(v182);
            end;

            if u178 <= os.clock() then
                u178 = os.clock() + 0.055;
                local v183 = Random_new_ret:NextNumber(-0.7, 0.7);
                local u184 = v182 + Vector3.new(v183, 0.1, Random_new_ret:NextNumber(-0.7, 0.7));
                local v185 = Random_new_ret:NextNumber(-1, 1);
                local v186 = Random_new_ret:NextNumber(0, 0.5);
                fly(u172 + Vector3.new(v185, v186, Random_new_ret:NextNumber(-1, 1)), u184, os.clock(), 0.22, 3, 1.4);
                task.delay(0.22, function() -- Line: 739
                    -- upvalues: emitAt (ref), u184 (copy)
                    emitAt("StrafeKick", CFrame.new(u184));
                end);
            end;

            if not u179 then
                local v187 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

                if v187 and (Vector3.new(v187.Position.X, 0, v187.Position.Z) - Vector3.new(v182.X, 0, v182.Z)).Magnitude < 6 then
                    u179 = true;
                    sound("FortArrowWhizz", nil, 1);
                end;
            end;
        end);
    end);
end;

local u188 = nil;

local function smokeBank(p189, p190) -- Line: 756
    -- upvalues: u188 (ref)
    local Part = Instance.new("Part");
    Part.Name = "TrapHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p189);
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    Part.Parent = TrailTrapFX;
    Part.Name = "SmokeBank";
    Part.Parent = u188.Folder;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local v191 = p190:Clone();
    v191.Enabled = true;
    v191.Rate = 1.3;
    v191.Lifetime = NumberRange.new(9, 13);
    v191.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 12), NumberSequenceKeypoint.new(1, 30) });
    v191.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.8),
        NumberSequenceKeypoint.new(0.8, 0.84),
        NumberSequenceKeypoint.new(1, 1)
    });
    v191.Speed = NumberRange.new(0.5, 1.5);
    v191.SpreadAngle = Vector2.new(180, 15);
    v191.Acceleration = Vector3.new(1.2, 0.12, 0.4);
    v191.Color = ColorSequence.new(Color3.fromRGB(112, 106, 100));
    v191.LightEmission = 0;
    v191.RotSpeed = NumberRange.new(-8, 8);
    v191.Drag = 0;
    v191.ZOffset = -1;
    v191.Parent = Attachment;

    return Part;
end;

local function burning(p192) -- Line: 780
    -- upvalues: u188 (ref), emitterAt (copy), scaleSequence (copy), Color3_fromRGB_ret9 (copy)
    local Part = Instance.new("Part");
    Part.Name = "TrapHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p192);
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    Part.Parent = TrailTrapFX;
    Part.Name = "FieldFire";
    Part.Parent = u188.Folder;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;

    for _, v in { { "Status.Applied.Burning.Flames", 2.8, 9 }, { "Status.Applied.Burning.Embers", 1.8, 5 }, { "Status.Applied.Burning.Smoke", 3.6, 3 } } do
        local v193 = emitterAt(v[1]);

        if v193 then
            local v194 = v193:Clone();
            v194.Size = scaleSequence(v194.Size, v[2]);
            v194.Rate = v[3];

            if v[1]:find("Smoke") then
                v194.Lifetime = NumberRange.new(2.4, 3.6);
                v194.Color = ColorSequence.new(Color3.fromRGB(46, 40, 36));
                v194.Acceleration = Vector3.new(0.8, 3, 0.3);
            end;

            v194.Enabled = true;
            v194.Parent = Attachment;
        end;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret9;
    PointLight.Range = 12;
    PointLight.Brightness = 1.4;
    PointLight.Parent = Part;

    return Part;
end;

local function stopMood() -- Line: 809
    -- upvalues: u188 (ref), TweenService (copy), Debris (copy), Lighting (copy), SoundService (copy)
    if not u188 then
        return;
    end;

    local v195 = u188;
    u188 = nil;
    v195.Active = false;

    if v195.Bed and v195.Bed.Parent then
        local Bed = v195.Bed;
        TweenService:Create(Bed, TweenInfo.new(2), {
            Volume = 0
        }):Play();
        Debris:AddItem(Bed, 2.1);
    end;

    if v195.Tint and v195.Tint.Parent then
        local Tint = v195.Tint;
        TweenService:Create(Tint, TweenInfo.new(2), {
            Saturation = 0,
            Contrast = 0,
            TintColor = Color3.new(1, 1, 1)
        }):Play();
        Debris:AddItem(Tint, 2.1);
    end;

    for _, descendant in v195.Folder:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
        elseif descendant:IsA("Light") then
            TweenService:Create(descendant, TweenInfo.new(1.2), {
                Brightness = 0
            }):Play();
        end;
    end;

    Debris:AddItem(v195.Folder, 14);

    for _, v in { "FortShock", "FortShockBlur" } do
        local v196 = Lighting:FindFirstChild(v);

        if v196 then
            v196:Destroy();
        end;
    end;

    local Effects = SoundService:FindFirstChild("Effects");

    if Effects then
        Effects = Effects:FindFirstChild("FortMuffle");
    end;

    if Effects then
        Effects:Destroy();
    end;
end;

function v1.FieldMood(p197, p198, p199, p200, p201) -- Line: 845
    -- upvalues: stopMood (copy), u188 (ref), sound (copy), TweenService (copy), Lighting (copy), emitterAt (copy), Random_new_ret (copy), smokeBank (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), burning (copy)
    if not p197 then
        stopMood();

        return;
    end;

    if u188 or typeof(p198) ~= "CFrame" then
        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "FortMood";
    Folder.Archivable = false;
    Folder.Parent = workspace;
    u188 = {
        Active = true,
        Folder = Folder
    };
    local u202 = u188;
    local v203 = sound("FortBattleBed", nil, 1);

    if v203 then
        local Volume = v203.Volume;
        v203.Volume = 0;
        TweenService:Create(v203, TweenInfo.new(2.5), {
            Volume = Volume
        }):Play();
        u188.Bed = v203;
    end;

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "FortMood";
    ColorCorrectionEffect.Parent = Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(2.5), {
        Saturation = -0.25,
        Contrast = 0.08,
        TintColor = Color3.fromRGB(255, 238, 222)
    }):Play();
    u188.Tint = ColorCorrectionEffect;
    local v204 = emitterAt("Wyrm.Fire.Impact.Smoke");

    if v204 then
        for i = 1, 12 do
            local v205 = Random_new_ret:NextNumber(-p199, p199);
            smokeBank(p198:PointToWorldSpace((Vector3.new(v205, 3, Random_new_ret:NextNumber(p200, p201)))), v204);
            local _ = i;
        end;
    end;

    local v206 = p198:PointToWorldSpace((Vector3.new(0, 30, (p200 + p201) / 2)));
    local Part = Instance.new("Part");
    Part.Name = "TrapHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(v206);
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    Part.Parent = TrailTrapFX;
    Part.Name = "AshFall";
    Part.Size = Vector3.new(p199 * 2, 1, p201 - p200);
    Part.CFrame = p198 * CFrame.new(0, 30, (p200 + p201) / 2);
    Part.Parent = Folder;
    local v207 = emitterAt("Status.Applied.Burning.Embers");

    if v207 then
        for _, v in {
            {
                Color3_fromRGB_ret8,
                0,
                22,
                0.16
            },
            {
                Color3_fromRGB_ret9,
                1,
                8,
                0.1
            }
        } do
            local v208 = v207:Clone();
            v208.Shape = Enum.ParticleEmitterShape.Box;
            v208.Color = ColorSequence.new(v[1]);
            v208.LightEmission = v[2];
            v208.Rate = v[3];
            v208.Size = NumberSequence.new(v[4]);
            v208.Lifetime = NumberRange.new(6, 9);
            v208.Speed = NumberRange.new(0, 0.5);
            v208.Acceleration = Vector3.new(0.8, -1.4, 0.2);
            v208.Drag = 0;
            v208.Enabled = true;
            v208.Parent = Part;
        end;
    end;

    local Map = workspace:FindFirstChild("Map");
    local v209 = 0;

    for _, v in { "Battle", "BattleDetail" } do
        local v210;

        if Map then
            v210 = Map:FindFirstChild(v, true);
        else
            v210 = Map;
        end;

        for _, v2 in v210 and v210:GetChildren() or {} do
            if v209 >= 8 then
                break;
            end;

            local v211 = v2.Name:lower();

            if v2:IsA("Model") and (v211:find("wreck") or (v211:find("cart") or (v211:find("crater") or (v211:find("scorch") or v211:find("impact"))))) then
                local BoundingBox, v212 = v2:GetBoundingBox();
                burning(BoundingBox.Position + Vector3.new(0, v212.Y * 0.3, 0));
                v209 = v209 + 1;
            end;
        end;
    end;

    task.spawn(function() -- Line: 912
        -- upvalues: u202 (copy), Random_new_ret (ref), sound (ref)
        while u202.Active do
            task.wait(Random_new_ret:NextNumber(6, 13));

            if not u202.Active then
                break;
            end;

            sound("FortDistantBarrage", nil, Random_new_ret:NextNumber(0.6, 1));
        end;
    end);
end;

function v1.TrailVolleyHit(p213) -- Line: 921
    -- upvalues: sound (copy)
    local v214;

    if typeof(p213) == "Instance" then
        v214 = p213:IsA("Player") and p213.Character;
    else
        v214 = false;
    end;

    if v214 then
        v214 = v214:FindFirstChild("Torso") or v214:FindFirstChild("HumanoidRootPart");
    end;

    if v214 then
        sound("ArrowThud", v214.Position, 1);
    end;
end;

function v1.TrailTrapSnap(p215) -- Line: 928
    -- upvalues: sound (copy), emitAt (copy)
    if typeof(p215) ~= "Vector3" then
        return;
    end;

    sound("FortBearTrap", p215, 1);
    sound("ChainRattle", p215, 0.7);
    emitAt("BearSnap", CFrame.new(p215 + Vector3.new(0, 0.4, 0)));
end;

function v1.TrailTrapPit(p216) -- Line: 935
    -- upvalues: sound (copy), emitAt (copy)
    if typeof(p216) ~= "Vector3" then
        return;
    end;

    sound("FortSpikePit", p216, 1);
    sound("TrapLand", p216, 0.8);
    emitAt("PitBurst", CFrame.new(p216 + Vector3.new(0, 0.5, 0)));
end;

function v1.TrailSwingHit(p217) -- Line: 942
    -- upvalues: sound (copy), emitAt (copy), shake (copy)
    if typeof(p217) ~= "Vector3" then
        return;
    end;

    sound("BluntThud", p217, 1.2, 0.85);
    sound("FortLogSmash", p217, 1);
    emitAt("LogHit", CFrame.new(p217));
    shake(p217, 6);
end;

function v1.TrailTrapKnock(p218, p219, p220, p221) -- Line: 950
    -- upvalues: LocalPlayer (copy)
    if p218 ~= LocalPlayer then
        return;
    end;

    local Character = LocalPlayer.Character;
    local u222;

    if Character then
        u222 = Character:FindFirstChildOfClass("Humanoid");
    else
        u222 = Character;
    end;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if not (u222 and Character) then
        return;
    end;

    local v223 = typeof(p219) == "Vector3" and p219 and p219 or Vector3.new(0, 0, 1);
    u222:ChangeState(Enum.HumanoidStateType.Physics);
    Character.AssemblyLinearVelocity = v223 * (p220 or 20) + Vector3.new(0, 16, 0);
    Character.AssemblyAngularVelocity = Vector3.new(v223.Z, 0, -v223.X) * 6;
    task.delay(p221 or 1.2, function() -- Line: 960
        -- upvalues: u222 (copy)
        if u222.Parent and u222.Health > 0 then
            u222:ChangeState(Enum.HumanoidStateType.GettingUp);
        end;
    end);
end;

function v1.TrailTrapFell(p224) -- Line: 967
    -- upvalues: sound (copy)
    local v225;

    if typeof(p224) == "Instance" then
        v225 = p224:IsA("Player") and p224.Character;
    else
        v225 = false;
    end;

    if v225 then
        v225 = v225:FindFirstChild("Torso") or v225:FindFirstChild("HumanoidRootPart");
    end;

    if v225 then
        sound("BluntThud", v225.Position, 1, 0.7);
    end;
end;

local function partsOf(p226, p227) -- Line: 974
    if not p226.Parts or os.clock() - (p226.Scanned or 0) > 1 then
        p226.Parts = {};

        for _, descendant in p227:GetDescendants() do
            if descendant:IsA("BasePart") then
                table.insert(p226.Parts, descendant);

                if not p226.Rest[descendant] then
                    p226.Rest[descendant] = descendant.CFrame;
                end;
            end;
        end;

        p226.Scanned = os.clock();
    end;

    return p226.Parts;
end;

local function restore(p228) -- Line: 990
    for i, v in p228.Rest do
        if i.Parent then
            i.CFrame = v;
        end;
    end;
end;

local function track(p229) -- Line: 1000
    -- upvalues: u2 (copy)
    if u2[p229] then
        return;
    end;

    u2[p229] = {
        Side = 0,
        Rest = {}
    };
end;

local function addTrails(p230, p231) -- Line: 1005
    local v232 = 0;
    local v233 = nil;

    for _, v in p230.Parts do
        local v234 = v.Size.X * v.Size.Y * v.Size.Z;

        if v232 < v234 then
            v233 = v;
            v232 = v234;
        end;
    end;

    local v235;

    if v233 then
        v235 = p230.Rest[v233];
    else
        v235 = v233;
    end;

    if not v235 then
        return;
    end;

    local Position = v235.Position;
    local Unit = (Position - p231.Position).Unit;
    local RightVector = p231.RightVector;
    p230.Trails = {};

    for _, v in { -1, 1 } do
        local v236 = Position + RightVector * v * 9.4;
        local Attachment = Instance.new("Attachment");
        Attachment.Position = v235:PointToObjectSpace(v236 - Unit * 0.8);
        Attachment.Parent = v233;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Position = v235:PointToObjectSpace(v236 + Unit * 0.8);
        Attachment2.Parent = v233;
        local Trail = Instance.new("Trail");
        Trail.Attachment0 = Attachment;
        Trail.Attachment1 = Attachment2;
        Trail.Lifetime = 0.22;
        Trail.MinLength = 0.1;
        Trail.LightEmission = 0.2;
        Trail.Color = ColorSequence.new(Color3.fromRGB(235, 225, 210));
        Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) });
        Trail.Parent = v233;
        table.insert(p230.Trails, Attachment);
        table.insert(p230.Trails, Attachment2);
        table.insert(p230.Trails, Trail);
    end;
end;

local function untrack(p237) -- Line: 1042
    -- upvalues: u2 (copy)
    local v238 = u2[p237];

    if v238 then
        for i, v in v238.Rest do
            if i.Parent then
                i.CFrame = v;
            end;
        end;

        for _, v in v238.Trails or {} do
            v:Destroy();
        end;

        u2[p237] = nil;
    end;
end;

local function trackArcher(p239) -- Line: 1053
    -- upvalues: u3 (copy), Color3_fromRGB_ret3 (copy), Animation (copy), Random_new_ret (copy)
    if u3[p239] then
        return;
    end;

    local HumanoidRootPart = p239:WaitForChild("HumanoidRootPart", 5);

    if not HumanoidRootPart then
        return;
    end;

    local v240 = {};
    local v241 = nil;

    for _, descendant in p239:GetDescendants() do
        if descendant:IsA("Motor6D") and descendant.Name == "LeftGrip" then
            v241 = descendant;
        elseif descendant:IsA("Motor6D") and (descendant.Part0 and (descendant.Name == "RootJoint" or (descendant.Name == "Left Shoulder" or (descendant.Name == "Right Shoulder" or descendant.Name == "Neck")))) then
            local v242 = (HumanoidRootPart.CFrame:Inverse() * descendant.Part0.CFrame).Rotation * descendant.C0.Rotation;
            v240[descendant.Name] = {
                Joint = descendant,
                Into = v242,
                Out = v242:Inverse()
            };
        end;
    end;

    local Off = p239:FindFirstChild("Off", true);
    local v243;

    if Off then
        v243 = Off:FindFirstChild("StringNock", true);
    else
        v243 = Off;
    end;

    local Attribute = p239:GetAttribute("Outward");
    local LookVector = HumanoidRootPart.CFrame.LookVector;
    local Part = Instance.new("Part");
    Part.Name = "NockArrow";
    Part.Size = Vector3.new(0.07, 0.07, 1.7);
    Part.Color = Color3_fromRGB_ret3;
    Part.Material = Enum.Material.Wood;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    local TrailTrapFX = workspace:FindFirstChild("TrailTrapFX");

    if not TrailTrapFX then
        TrailTrapFX = Instance.new("Folder");
        TrailTrapFX.Name = "TrailTrapFX";
        TrailTrapFX.Archivable = false;
        TrailTrapFX.Parent = workspace;
    end;

    Part.Parent = TrailTrapFX;
    local u244 = nil;
    local v245 = p239:FindFirstChildOfClass("Humanoid");

    if v245 and Animation.AnimationId ~= "" then
        local v246 = v245:FindFirstChildOfClass("Animator") or Instance.new("Animator");
        v246.Parent = v245;
        local success2, result2 = pcall(v246.LoadAnimation, v246, Animation);

        if success2 and result2 then
            u244 = result2;
            u244.Looped = true;
            u244.Priority = Enum.AnimationPriority.Idle;
            u244:Play(0);
            u244:AdjustSpeed(Random_new_ret:NextNumber(0.92, 1.08));
            task.spawn(function() -- Line: 1085
                -- upvalues: u244 (ref), Random_new_ret (ref)
                local v247 = 0;

                while u244.Length == 0 and v247 < 5 do
                    v247 = v247 + task.wait(0.1);
                end;

                if u244.IsPlaying and u244.Length > 0 then
                    u244.TimePosition = Random_new_ret:NextNumber(0, u244.Length);
                end;
            end);
        end;
    end;

    local v248 = {
        Model = p239,
        Root = HumanoidRootPart,
        Rest = HumanoidRootPart.CFrame,
        Joints = v240,
        Nock = v243
    };

    if v243 then
        v243 = v243.Parent;
    end;

    v248.Riser = v243;

    if Off then
        Off = Off:FindFirstChild("ArrowRest");
    end;

    v248.ArrowRest = Off;
    v248.Hand = p239:FindFirstChild("Right Arm");
    v248.Outward = typeof(Attribute) == "Vector3" and Attribute and Attribute or LookVector;
    v248.Yaw = math.atan2(-LookVector.X, -LookVector.Z);
    v248.Phase = Random_new_ret:NextNumber(0, 20);
    v248.Arrow = Part;
    v248.Grip = v241;
    v248.Track = u244;
    u3[p239] = v248;
end;

local function untrackArcher(p249) -- Line: 1114
    -- upvalues: u3 (copy)
    local v250 = u3[p249];

    if v250 then
        v250.Arrow:Destroy();

        if v250.Track then
            v250.Track:Stop(0);
            v250.Track:Destroy();
        end;

        u3[p249] = nil;
    end;
end;

local function resetArcher(p251) -- Line: 1126
    for _, v in p251.Joints do
        v.Joint.Transform = CFrame.identity;
    end;

    if p251.Grip then
        p251.Grip.Transform = CFrame.identity;
    end;

    if p251.Nock then
        p251.Nock.Transform = CFrame.identity;
    end;

    p251.Touched = false;
end;

local function poseArcher(p252, p253) -- Line: 1139
    -- upvalues: blend (copy), aimPose (copy), idlePose (copy)
    local v254 = nil;
    local v255 = 0;
    local v256 = false;
    local Root = p252.Root;

    if p252.Shot then
        local v257 = p253 - p252.Shot;
        local v258 = p252.ShotRelease or 0.7;
        local math_min_ret = math.min(0.3, v258 * 0.45);
        local v259 = v258 + 0.55;

        if v257 < math_min_ret then
            local math_clamp_ret = math.clamp(v257 / math_min_ret, 0, 1);
            local v260 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            local FromPose = p252.FromPose;
            local v261 = p252.FromWeight or 0;
            v254 = FromPose and blend(FromPose, aimPose(0), v260) or aimPose(0);
            v255 = v261 + (1 - v261) * v260;
        elseif v257 < v258 then
            local v262 = (v257 - math_min_ret) / math.max(v258 - math_min_ret, 0.01);
            local math_clamp_ret = math.clamp(v262, 0, 1);
            v254 = aimPose(math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v255 = 1;
            v256 = true;
        elseif v257 < v258 + 0.12 then
            local v263 = aimPose(1);
            local v264 = aimPose(1);
            v264["Right Shoulder"] = CFrame.Angles(0, 2.234021442552742, 0) * CFrame.Angles(1.8849555921538759, 0, 0);
            local math_clamp_ret = math.clamp((v257 - v258) / 0.12, 0, 1);
            v254 = blend(v263, v264, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            v255 = 1;
        elseif v257 < v259 then
            v254 = aimPose(1);
            v254["Right Shoulder"] = CFrame.Angles(0, 2.234021442552742, 0) * CFrame.Angles(1.8849555921538759, 0, 0);
            v255 = 1;
        elseif v257 < 1.9 then
            v254 = aimPose(1);
            v254["Right Shoulder"] = CFrame.Angles(0, 2.234021442552742, 0) * CFrame.Angles(1.8849555921538759, 0, 0);
            local math_clamp_ret = math.clamp((v257 - v259) / (1.9 - v259), 0, 1);
            v255 = 1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        else
            p252.Shot = nil;
        end;

        if p252.YawTo then
            local YawFrom = p252.YawFrom;
            local v265 = p252.YawTo - p252.YawFrom;
            local math_clamp_ret = math.clamp(v257 / 0.25, 0, 1);
            p252.Yaw = YawFrom + v265 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end;
    end;

    p252.LastPose = v254;
    p252.LastWeight = v255;
    Root.CFrame = CFrame.new(p252.Rest.Position) * CFrame.Angles(0, p252.Yaw, 0);
    local v266;

    if p252.Track then
        v266 = v254;
    else
        v266 = idlePose(p253, p252.Phase);

        if v254 then
            v266 = blend(v266, v254, v255) or v266;
        end;

        v255 = 1;
    end;

    if v266 and v255 > 0 then
        for i, v in p252.Joints do
            local v267 = v266[i];
            local v268 = v267 and v.Out * v267 * v.Into or CFrame.identity;
            local Transform = v.Joint.Transform;

            if i == "RootJoint" then
                v268 = v268 + Transform.Position;
            end;

            v.Joint.Transform = Transform:Lerp(v268, v255);
        end;

        if p252.Grip then
            p252.Grip.Transform = p252.Grip.Transform:Lerp(CFrame.identity, v255);
        end;

        p252.Touched = true;
    end;

    local Nock = p252.Nock;
    local Riser = p252.Riser;
    local Hand = p252.Hand;

    if Nock and (Riser and Hand) then
        if v256 then
            local Position = (Hand.CFrame * CFrame.new(0, -Hand.Size.Y / 2, 0)).Position;
            Nock.Transform = CFrame.new((Riser.WorldCFrame * Nock.CFrame):PointToObjectSpace(Position));
            local v269 = p252.ArrowRest and p252.ArrowRest.WorldPosition;

            if v269 and (v269 - Position).Magnitude > 0.05 then
                p252.Arrow.CFrame = CFrame.lookAt(Position, v269) * CFrame.new(0, 0, -0.85);
                p252.Arrow.Transparency = 0;
            end;

            p252.Touched = true;

            return;
        end;

        if p252.Arrow.Transparency ~= 1 then
            p252.Arrow.Transparency = 1;
        end;
    end;
end;

function v1.Start() -- Line: 1210
    -- upvalues: CollectionService (copy), trackArcher (copy), untrackArcher (copy), RunService (copy), u3 (copy), resetArcher (copy), poseArcher (copy), track (copy), untrack (copy), u2 (copy), partsOf (copy), addTrails (copy), sound (copy), emitAt (copy)
    CollectionService:GetInstanceAddedSignal("HutArcher"):Connect(function(p270) -- Line: 1211
        -- upvalues: trackArcher (ref)
        task.spawn(trackArcher, p270);
    end);
    CollectionService:GetInstanceRemovedSignal("HutArcher"):Connect(untrackArcher);

    for _, v in CollectionService:GetTagged("HutArcher") do
        task.spawn(trackArcher, v);
    end;

    RunService.PreAnimation:Connect(function() -- Line: 1218
        -- upvalues: u3 (ref), resetArcher (ref)
        for _, v in u3 do
            if v.Touched then
                resetArcher(v);
            end;
        end;
    end);
    RunService.PreSimulation:Connect(function() -- Line: 1225
        -- upvalues: u3 (ref), poseArcher (ref)
        if not next(u3) then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
        end;

        local os_clock_ret = os.clock();

        for i, v in u3 do
            if i.Parent then
                if v.Shot or (not workspace_CurrentCamera or (workspace_CurrentCamera - v.Rest.Position).Magnitude < 260) then
                    poseArcher(v, os_clock_ret);
                end;
            else
                local v271 = u3[i];

                if v271 then
                    v271.Arrow:Destroy();

                    if v271.Track then
                        v271.Track:Stop(0);
                        v271.Track:Destroy();
                    end;

                    u3[i] = nil;
                end;
            end;
        end;
    end);
    CollectionService:GetInstanceAddedSignal("TrapSwing"):Connect(track);
    CollectionService:GetInstanceRemovedSignal("TrapSwing"):Connect(untrack);

    for _, v in CollectionService:GetTagged("TrapSwing") do
        if not u2[v] then
            u2[v] = {
                Side = 0,
                Rest = {}
            };
        end;
    end;

    RunService.Heartbeat:Connect(function() -- Line: 1243
        -- upvalues: u2 (ref), partsOf (ref), addTrails (ref), sound (ref), emitAt (ref)
        if not next(u2) then
            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        local workspace_CurrentCamera = workspace.CurrentCamera;

        for i, v in u2 do
            if i.Parent then
                local Attribute = i:GetAttribute("SwingPivot");
                local Attribute2 = i:GetAttribute("SwingStart");
                local Attribute3 = i:GetAttribute("SwingPeriod");
                local Attribute4 = i:GetAttribute("SwingAmp");
                local v272 = partsOf(v, i);

                if typeof(Attribute) == "CFrame" and (Attribute2 and (Attribute3 and Attribute4)) then
                    local v273 = math.rad(Attribute4) * math.sin(6.283185307179586 * (ServerTimeNow - Attribute2) / Attribute3);
                    local v274 = Attribute * CFrame.Angles(v273, 0, 0) * Attribute:Inverse();
                    local v275 = v;

                    for _, v2 in v272 do
                        local v276 = v275.Rest[v2];

                        if v276 and v2.Parent then
                            v2.CFrame = v274 * v276;
                        end;
                    end;

                    v275.Moved = true;

                    if not v275.Trails then
                        addTrails(v275, Attribute);
                    end;

                    local v277 = (ServerTimeNow - Attribute2) / Attribute3;
                    local v278 = math.floor(v277 * 2) + 1;
                    local v279 = (v278 / 2 - v277) * Attribute3;

                    if v279 <= 0.27 and v275.Whooshed ~= v278 then
                        v275.Whooshed = v278;
                        local u280 = Attribute:PointToWorldSpace(Vector3.new(0, -10.6, 0));

                        if workspace_CurrentCamera and (workspace_CurrentCamera.CFrame.Position - u280).Magnitude < 110 then
                            sound("FortLogSwing", u280, 1);
                            task.delay(v279, function() -- Line: 1284
                                -- upvalues: emitAt (ref), u280 (copy)
                                emitAt("LogSweep", CFrame.new(u280 - Vector3.new(0, 4.5, 0)));
                            end);
                        end;
                    end;

                    local math_floor_ret = math.floor(v277 * 2 + 0.5);

                    if v275.Creaked ~= math_floor_ret and (v277 * 2 + 0.5) % 1 < 0.08 then
                        v275.Creaked = math_floor_ret;

                        if workspace_CurrentCamera and (workspace_CurrentCamera.CFrame.Position - Attribute.Position).Magnitude < 60 then
                            sound("FortChainCreak", Attribute.Position, 0.8);
                        end;
                    end;
                elseif v.Moved then
                    for i2, v2 in v.Rest do
                        if i2.Parent then
                            i2.CFrame = v2;
                        end;
                    end;

                    v.Moved = false;
                end;
            else
                u2[i] = nil;
            end;
        end;
    end);
end;

return v1;
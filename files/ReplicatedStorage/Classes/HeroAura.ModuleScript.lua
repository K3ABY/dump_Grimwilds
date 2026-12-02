-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local CollectionService = game:GetService("CollectionService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {
    Loading = true,
    Voting = true
};
local Vector3_new = Vector3.new;
local Color3_fromRGB = Color3.fromRGB;
local u2 = {
    RayCore = Color3_fromRGB(255, 246, 220),
    RayGlow = Color3_fromRGB(255, 186, 92),
    WispHead = Color3_fromRGB(255, 236, 186),
    WispLine = Color3_fromRGB(226, 132, 38),
    Core = Color3_fromRGB(255, 238, 196),
    Dust = Color3_fromRGB(255, 226, 168),
    Haze = Color3_fromRGB(255, 176, 80),
    Floor = Color3_fromRGB(255, 190, 100),
    Light = Color3_fromRGB(255, 208, 140)
};
local u3 = {
    Count = 54,
    Inner = 0.15,
    Spin = 0.15707963267948966,
    Floor = 2.6,
    Squash = 0.3,
    Behind = 0.7,
    Life = { 1.6, 3 },
    Gap = { 0, 0.4 },
    Turn = { 0.13962634015954636, 0.4188790204786391 },
    Width = { 0.28, 0.5 }
};
local u4 = {
    Slots = 3,
    Sweep = 4.363323129985824,
    Segments = 6,
    WidthHead = 0.055,
    WidthTail = 0.018,
    FadeIn = 0.12,
    FadeOut = 0.3,
    Offsets = { 0, 0.55, 1.35 }
};
local u5 = { { 0, 0.65 }, { 0.1, 0.2 }, { 0.28, 0.56 }, { 0.52, 0.88 }, { 1, 1 } };
local u6 = { { 0, 0.85 }, { 0.12, 0.64 }, { 0.35, 0.9 }, { 1, 1 } };
local v7 = {};
local u8 = {};
local u9 = {};
local u10 = false;
local u11 = false;
local u12 = nil;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.IgnoreWater = true;

local function smooth(p13, p14, p15) -- Line: 52
    local math_clamp_ret = math.clamp((p15 - p13) / (p14 - p13), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function fadeSequence(p16, p17) -- Line: 57
    local v18 = {};

    for _, v in p16 do
        table.insert(v18, NumberSequenceKeypoint.new(v[1], 1 - (1 - v[2]) * p17));
    end;

    return NumberSequence.new(v18);
end;

local function wispAlpha(p19) -- Line: 65
    return 1 - 0.97 * p19 ^ 0.8;
end;

local function wispSequence(p20, p21, p22) -- Line: 69
    local v23 = {};

    for i = 0, 4 do
        local v24 = i / 4;
        table.insert(v23, NumberSequenceKeypoint.new(v24, 1 - (1 - (1 - 0.97 * (p20 + (p21 - p20) * v24) ^ 0.8)) * p22));
        local _ = i;
    end;

    return NumberSequence.new(v23);
end;

local function invisiblePart(p25, p26) -- Line: 79
    local Part = Instance.new("Part");
    Part.Name = p25;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.Parent = p26;

    return Part;
end;

local function emitter(p27, p28, p29) -- Line: 94
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = p27;
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;

    for i, v in p29 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = p28;

    return ParticleEmitter;
end;

local function makeWisp(p30, p31) -- Line: 106
    -- upvalues: Vector3_new (copy)
    local v32 = p30:NextNumber(0, 65);
    local math_rad_ret = math.rad(v32 < 1.5 and v32 * 8 or 30 + (v32 - 1.5) * 35 / 63.5);
    local v33 = p30:NextNumber(0, 6.283185307179586);
    local v34 = Vector3_new(math.sin(math_rad_ret) * math.cos(v33), math.cos(math_rad_ret), math.sin(math_rad_ret) * math.sin(v33));

    if p30:NextNumber() < 0.5 then
        v34 = -v34;
    end;

    local Unit = v34:Cross(math.abs(v34.Y) < 0.9 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;

    return {
        Start = p31,
        Duration = p30:NextNumber(1.2, 2.2),
        Plane = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit, v34),
        Radius = p30:NextNumber(2.5, 3.6),
        Drift = p30:NextNumber(-0.3, 0.3),
        Stretch = p30:NextNumber(0.04, 0.12),
        Major = p30:NextNumber(0, 6.283185307179586),
        Speed = p30:NextNumber(11, 15),
        Phase = p30:NextNumber(0, 6.283185307179586),
        Lift = p30:NextNumber(-0.5, 0.6)
    };
end;

local function makeRay(p35, p36) -- Line: 129
    -- upvalues: Vector3_new (copy), u3 (copy)
    local v37 = p35:NextNumber(-0.7, 1);
    local v38 = p35:NextNumber(0, 6.283185307179586);
    local math_sqrt_ret = math.sqrt(1 - v37 * v37);
    local v39 = Vector3_new(math_sqrt_ret * math.cos(v38), v37, math_sqrt_ret * math.sin(v38));
    local Unit = v39:Cross(math.abs(v39.Y) < 0.9 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
    local v40 = v39:Cross(Unit);
    local v41 = p35:NextNumber(0, 6.283185307179586);
    local v42 = p35:NextNumber() < 0.45;

    return {
        Start = p36,
        Duration = p35:NextNumber(u3.Life[1], u3.Life[2]),
        Direction = v39,
        Axis = Unit * math.cos(v41) + v40 * math.sin(v41),
        Turn = p35:NextNumber(u3.Turn[1], u3.Turn[2]) * (p35:NextNumber() < 0.5 and -1 or 1),
        Length = v42 and p35:NextNumber(3.15, 4.5) or p35:NextNumber(1.8, 2.85),
        Width = p35:NextNumber(u3.Width[1], u3.Width[2]),
        Strength = p35:NextNumber(0.62, 1)
    };
end;

local function currentCycle(p43, p44, p45, p46, p47) -- Line: 151
    if p43.Next < p44 - 5 then
        p43.Next = p44;
        p43.Cycle = nil;
    end;

    local Cycle = p43.Cycle;

    while not Cycle or Cycle.Start + Cycle.Duration <= p44 do
        if p44 < p43.Next then
            return nil;
        end;

        Cycle = p45(p43.Rng, p43.Next);
        p43.Cycle = Cycle;
        p43.Next = Cycle.Start + Cycle.Duration + p43.Rng:NextNumber(p46, p47);
    end;

    if p44 < Cycle.Start then
        return nil;
    end;

    return Cycle;
end;

local function orbitRadius(p48, p49, p50) -- Line: 171
    return (p48.Radius + p48.Drift * math.clamp(p50 / p48.Duration, 0, 1)) * (1 + p48.Stretch * math.cos(2 * (p49 - p48.Major)));
end;

local function placeTrail(p51, p52, p53) -- Line: 176
    -- upvalues: u4 (copy), Vector3_new (copy)
    local Segments = u4.Segments;
    local v54 = p52.Phase + p52.Speed * p53;
    local math_clamp_ret = math.clamp(p52.Speed * p53, 0.02, u4.Sweep);
    local v55 = math.tan(math_clamp_ret / Segments / 4) * 1.3333333333333333;
    local v56 = {};

    for i = 0, Segments do
        local v57 = v54 - math_clamp_ret * (1 - i / Segments);
        local v58 = p53 - (v54 - v57) / p52.Speed;
        local v59 = (p52.Radius + p52.Drift * math.clamp(v58 / p52.Duration, 0, 1)) * (1 + p52.Stretch * math.cos(2 * (v57 - p52.Major)));
        local v60 = (p52.Radius + p52.Drift * math.clamp((v58 + 0.01 / p52.Speed) / p52.Duration, 0, 1)) * (1 + p52.Stretch * math.cos(2 * (v57 + 0.01 - p52.Major)));
        local v61 = (v60 - (p52.Radius + p52.Drift * math.clamp((v58 - 0.01 / p52.Speed) / p52.Duration, 0, 1)) * (1 + p52.Stretch * math.cos(2 * (v57 - 0.01 - p52.Major)))) / 0.02;
        local v62 = Vector3_new(math.cos(v57), 0, (math.sin(v57)));
        local v63 = Vector3_new(-math.sin(v57), 0, (math.cos(v57)));
        local v64 = v62 * v61 + v63 * v59;
        p51.Points[i].CFrame = CFrame.fromMatrix(v62 * v59, v64.Unit, Vector3.new(0, 1, 0));
        v56[i] = v55 * v64.Magnitude;
        local _ = i;
    end;

    for i, v in p51.Segments do
        v.Beam.CurveSize0 = v56[i - 1];
        v.Beam.CurveSize1 = v56[i];
    end;
end;

local function build(p65) -- Line: 200
    -- upvalues: u3 (copy), u2 (copy), u4 (copy)
    local os_clock_ret = os.clock();
    local Random_new_ret = Random.new();
    local Folder = Instance.new("Folder");
    Folder.Name = p65;
    local Part = Instance.new("Part");
    Part.Name = "Rays";
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.Parent = Folder;
    local v66 = {};

    for i = 1, u3.Count do
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "RayIn" .. i;
        Attachment.Parent = Part;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Name = "RayOut" .. i;
        Attachment2.Parent = Part;
        local Beam = Instance.new("Beam");
        Beam.Name = "Ray";
        Beam.Attachment0 = Attachment;
        Beam.Attachment1 = Attachment2;
        Beam.FaceCamera = true;
        Beam.Segments = 1;
        Beam.Color = ColorSequence.new(u2.RayCore, u2.RayGlow);
        Beam.LightEmission = 1;
        Beam.LightInfluence = 0;
        Beam.Brightness = 1.875;
        Beam.ZOffset = 0;
        Beam.Enabled = false;
        Beam.Parent = Part;
        local v67 = Beam:Clone();
        v67.Name = "RayGlow";
        v67.Color = ColorSequence.new(u2.RayGlow);
        v67.Brightness = 0.8250000000000001;
        v67.ZOffset = -0.05;
        v67.Parent = Part;
        local Random_new_ret2 = Random.new(Random_new_ret:NextInteger(1, 1073741824));
        local v68 = {
            Inner = Attachment,
            Outer = Attachment2,
            Core = Beam,
            Glow = v67,
            Slot = {
                Rng = Random_new_ret2,
                Next = os_clock_ret - Random_new_ret2:NextNumber(0, u3.Life[2])
            }
        };
        table.insert(v66, v68);
        local _ = i;
    end;

    local v69 = {};

    for i = 1, u4.Slots do
        local Part2 = Instance.new("Part");
        Part2.Name = "Wisp" .. i;
        Part2.Size = Vector3.new(0.2, 0.2, 0.2);
        Part2.Transparency = 1;
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Massless = true;
        Part2.Parent = Folder;
        local v70 = {};

        for i2 = 0, u4.Segments do
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "P" .. i2;
            Attachment.Parent = Part2;
            v70[i2] = Attachment;
            local _ = i2;
        end;

        local v71 = {};

        for i2 = 1, u4.Segments do
            local v72 = (i2 - 1) / u4.Segments;
            local v73 = i2 / u4.Segments;
            local Beam = Instance.new("Beam");
            Beam.Name = "WispLine";
            Beam.Attachment0 = v70[i2 - 1];
            Beam.Attachment1 = v70[i2];
            Beam.FaceCamera = true;
            Beam.Segments = 10;
            Beam.Width0 = u4.WidthTail + (u4.WidthHead - u4.WidthTail) * v72 ^ 1.2;
            Beam.Width1 = u4.WidthTail + (u4.WidthHead - u4.WidthTail) * v73 ^ 1.2;
            Beam.Color = ColorSequence.new(u2.WispLine:Lerp(u2.WispHead, v72 ^ 3), u2.WispLine:Lerp(u2.WispHead, v73 ^ 3));
            Beam.LightEmission = 0.8;
            Beam.LightInfluence = 0;
            Beam.Brightness = 2.6;
            Beam.Enabled = false;
            Beam.Parent = Part2;
            table.insert(v71, {
                Beam = Beam,
                S0 = v72,
                S1 = v73
            });
            local _ = i2;
        end;

        local v74 = {
            Carrier = Part2,
            Points = v70,
            Segments = v71,
            Slot = {
                Rng = Random.new(Random_new_ret:NextInteger(1, 1073741824)),
                Next = os_clock_ret + u4.Offsets[i]
            }
        };
        table.insert(v69, v74);
    end;

    local Part2 = Instance.new("Part");
    Part2.Name = "Core";
    Part2.Size = Vector3.new(0.2, 0.2, 0.2);
    Part2.Transparency = 1;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Massless = true;
    Part2.Parent = Folder;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "Centre";
    Attachment.Parent = Part2;
    local v75 = {
        Texture = "rbxassetid://6679618752",
        Rate = 8,
        Brightness = 1.5,
        ZOffset = 0.6,
        LockedToPart = true,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.5),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.5), NumberSequenceKeypoint.new(1, 1.8) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 0.72), NumberSequenceKeypoint.new(1, 1) }),
        Color = ColorSequence.new(u2.Core)
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "CoreGlow";
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;

    for i, v in v75 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    local v76 = {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Rate = 5,
        Brightness = 1.5,
        ZOffset = 0.8,
        LockedToPart = true,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.5, 0.7),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.1), NumberSequenceKeypoint.new(0.5, 1.5), NumberSequenceKeypoint.new(1, 1.2) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 0.68), NumberSequenceKeypoint.new(1, 1) }),
        Color = ColorSequence.new(u2.RayCore),
        Rotation = NumberRange.new(-12, 12)
    };
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Name = "Flare";
    ParticleEmitter2.LightEmission = 1;
    ParticleEmitter2.LightInfluence = 0;

    for i, v in v76 do
        ParticleEmitter2[i] = v;
    end;

    ParticleEmitter2.Parent = Attachment;
    local v77 = {
        Texture = "rbxasset://textures/particles/explosion01_implosion_main.dds",
        Rate = 4,
        Brightness = 0.8999999999999999,
        ZOffset = 0.5,
        LockedToPart = true,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.8),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 3), NumberSequenceKeypoint.new(1, 3.4) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.8), NumberSequenceKeypoint.new(1, 1) }),
        Color = ColorSequence.new(u2.Haze)
    };
    local ParticleEmitter3 = Instance.new("ParticleEmitter");
    ParticleEmitter3.Name = "CoreBloom";
    ParticleEmitter3.LightEmission = 1;
    ParticleEmitter3.LightInfluence = 0;

    for i, v in v77 do
        ParticleEmitter3[i] = v;
    end;

    ParticleEmitter3.Parent = Attachment;
    local v78 = {
        Texture = "rbxasset://textures/particles/explosion01_implosion_main.dds",
        Rate = 3,
        Brightness = 1.0499999999999998,
        ZOffset = -2,
        LockedToPart = true,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(1.6),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 4.5), NumberSequenceKeypoint.new(1, 5.2) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.86), NumberSequenceKeypoint.new(1, 1) }),
        Color = ColorSequence.new(u2.Haze)
    };
    local ParticleEmitter4 = Instance.new("ParticleEmitter");
    ParticleEmitter4.Name = "Haze";
    ParticleEmitter4.LightEmission = 1;
    ParticleEmitter4.LightInfluence = 0;

    for i, v in v78 do
        ParticleEmitter4[i] = v;
    end;

    ParticleEmitter4.Parent = Attachment;
    local Part3 = Instance.new("Part");
    Part3.Name = "Spray";
    Part3.Size = Vector3.new(0.2, 0.2, 0.2);
    Part3.Transparency = 1;
    Part3.Anchored = true;
    Part3.CanCollide = false;
    Part3.CanQuery = false;
    Part3.CanTouch = false;
    Part3.CastShadow = false;
    Part3.Massless = true;
    Part3.Parent = Folder;
    Part3.Shape = Enum.PartType.Ball;
    Part3.Size = Vector3.new(1.5, 1.5, 1.5);
    local v79 = {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Drag = 0.12,
        Acceleration = Vector3.new(0, 0.06, 0),
        Rate = 9,
        Brightness = 2.6,
        ZOffset = 0.6,
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        Speed = NumberRange.new(0.56, 1.05),
        Lifetime = NumberRange.new(1.8, 2.55),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.12, 0.17, 0.05), NumberSequenceKeypoint.new(1, 0.07) }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.5),
            NumberSequenceKeypoint.new(0.08, 0.05, 0.05),
            NumberSequenceKeypoint.new(0.4, 0.42, 0.15),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Color = ColorSequence.new(u2.Dust),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40)
    };
    local ParticleEmitter5 = Instance.new("ParticleEmitter");
    ParticleEmitter5.Name = "Motes";
    ParticleEmitter5.LightEmission = 1;
    ParticleEmitter5.LightInfluence = 0;

    for i, v in v79 do
        ParticleEmitter5[i] = v;
    end;

    ParticleEmitter5.Parent = Part3;
    local v80 = {
        Texture = "rbxassetid://127715832469762",
        Drag = 0.4,
        Rate = 1.5,
        Brightness = 2,
        ZOffset = 0.6,
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward,
        Speed = NumberRange.new(0.7, 1.2),
        Lifetime = NumberRange.new(0.9, 1.4),
        Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.35, 0.32), NumberSequenceKeypoint.new(1, 0) }),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.3), NumberSequenceKeypoint.new(1, 1) }),
        Color = ColorSequence.new(u2.WispHead),
        Rotation = NumberRange.new(0)
    };
    local ParticleEmitter6 = Instance.new("ParticleEmitter");
    ParticleEmitter6.Name = "Glints";
    ParticleEmitter6.LightEmission = 1;
    ParticleEmitter6.LightInfluence = 0;

    for i, v in v80 do
        ParticleEmitter6[i] = v;
    end;

    ParticleEmitter6.Parent = Part3;
    local Part4 = Instance.new("Part");
    Part4.Name = "Base";
    Part4.Size = Vector3.new(0.2, 0.2, 0.2);
    Part4.Transparency = 1;
    Part4.Anchored = true;
    Part4.CanCollide = false;
    Part4.CanQuery = false;
    Part4.CanTouch = false;
    Part4.CastShadow = false;
    Part4.Massless = true;
    Part4.Parent = Folder;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "Floor";
    Attachment2.Position = Vector3.new(0, 0.06, 0);
    Attachment2.Parent = Part4;
    local v81 = {
        Texture = "rbxasset://textures/particles/explosion01_implosion_main.dds",
        Rate = 2.5,
        LockedToPart = true,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(2),
        Size = NumberSequence.new(5.5),
        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.74), NumberSequenceKeypoint.new(1, 1) }),
        Color = ColorSequence.new(u2.Floor)
    };
    local ParticleEmitter7 = Instance.new("ParticleEmitter");
    ParticleEmitter7.Name = "FloorGlow";
    ParticleEmitter7.LightEmission = 1;
    ParticleEmitter7.LightInfluence = 0;

    for i, v in v81 do
        ParticleEmitter7[i] = v;
    end;

    ParticleEmitter7.Parent = Attachment2;
    local PointLight = Instance.new("PointLight");
    PointLight.Name = "AuraLight";
    PointLight.Color = u2.Light;
    PointLight.Brightness = 0.8999999999999999;
    PointLight.Range = 10;
    PointLight.Shadows = false;
    PointLight.Parent = Part2;

    return {
        OnFloor = true,
        Shown = false,
        Model = Folder,
        Rays = {
            Carrier = Part,
            List = v66
        },
        Wisps = v69,
        Core = Part2,
        Spray = Part3,
        Base = Part4,
        FloorGlow = ParticleEmitter7
    };
end;

local function setShown(p82, p83) -- Line: 394
    -- upvalues: u12 (ref)
    if p82.Shown == p83 then
        return;
    end;

    p82.Shown = p83;
    p82.Model.Parent = p83 and u12 or nil;
end;

local function step(p84, p85, p86, p87) -- Line: 402
    -- upvalues: RaycastParams_new_ret (copy), u12 (ref), u3 (copy), currentCycle (copy), makeRay (copy), fadeSequence (copy), u5 (copy), u6 (copy), makeWisp (copy), u4 (copy), placeTrail (copy), Vector3_new (copy), wispSequence (copy)
    local v88 = p86.Position + Vector3.new(0, -0.15, 0);
    local CFrame_new_ret = CFrame.new(v88);
    p84.Core.CFrame = CFrame_new_ret;
    p84.Spray.CFrame = CFrame_new_ret;
    RaycastParams_new_ret.FilterDescendantsInstances = { p86.Parent, u12 };
    local v89 = workspace:Raycast(p86.Position, Vector3.new(0, -7, 0), RaycastParams_new_ret);
    local Floor = u3.Floor;

    if v89 then
        p84.Base.CFrame = CFrame.new(v89.Position + Vector3.new(0, 0.05, 0));
        Floor = math.max(v88.Y - v89.Position.Y - 0.05, 0.5);
    end;

    if v89 ~= nil ~= p84.OnFloor then
        p84.OnFloor = v89 ~= nil;
        p84.FloorGlow.Enabled = p84.OnFloor;
    end;

    local CFrame_Angles_ret = CFrame.Angles(0, p85 * u3.Spin, 0);
    local Unit = (p87 - v88).Unit;
    local v90 = math.abs(Unit.Y) < 0.98 and ((Vector3.new(0, 1, 0)):Cross(Unit).Unit or Vector3.new(1, 0, 0)) or Vector3.new(1, 0, 0);
    local Unit2 = Unit:Cross(v90).Unit;
    local v91 = v88 - Unit * u3.Behind;
    p84.Rays.Carrier.CFrame = CFrame.new(v91);

    for _, v in p84.Rays.List do
        local v92 = currentCycle(v.Slot, p85, makeRay, u3.Gap[1], u3.Gap[2]);

        if v92 ~= v.Cycle then
            v.Cycle = v92;
            v.Core.Enabled = v92 ~= nil;
            v.Glow.Enabled = v92 ~= nil;

            if v92 then
                v.Core.Width0 = v92.Width * 0.35;
                v.Core.Width1 = v92.Width * 1.3;
                v.Glow.Width0 = v92.Width;
                v.Glow.Width1 = v92.Width * 3;
            end;
        end;

        if v92 then
            local v93 = (p85 - v92.Start) / v92.Duration;
            local v94 = CFrame_Angles_ret:VectorToWorldSpace((CFrame.fromAxisAngle(v92.Axis, v92.Turn * v93):VectorToWorldSpace(v92.Direction)));
            local Unit3 = (v90 * v94:Dot(v90) + Unit2 * v94:Dot(Unit2) + Unit * v94:Dot(Unit) * u3.Squash).Unit;
            local Length = v92.Length;
            local math_clamp_ret = math.clamp((v93 - 0) / 0.35, 0, 1);
            local math_clamp_ret2 = math.clamp((v93 - 0.6) / 0.4, 0, 1);
            local v95 = Length * (0.2 + 0.8 * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2))) * (1 - 0.45 * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2)));

            if Unit3.Y < -0.05 then
                local v96 = math.max(Floor + v91.Y - v88.Y, 0.3) / -Unit3.Y;
                v95 = math.min(v95, v96);
            end;

            local Strength = v92.Strength;
            local math_clamp_ret3 = math.clamp((v93 - 0) / 0.2, 0, 1);
            local math_clamp_ret4 = math.clamp((v93 - 1) / -0.4, 0, 1);
            local v97 = (Unit3:Cross(Unit).Magnitude - 0.1) / 0.24999999999999997;
            local math_clamp_ret5 = math.clamp(v97, 0, 1);
            local v98 = Strength * (math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2)) * (math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2)) * (math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2));
            v.Inner.Position = Unit3 * u3.Inner;
            v.Outer.Position = Unit3 * v95;
            v.Core.Transparency = fadeSequence(u5, v98);
            v.Glow.Transparency = fadeSequence(u6, v98);
        end;
    end;

    for _, v in p84.Wisps do
        local v99 = currentCycle(v.Slot, p85, makeWisp, 0.7, 2);
        local v100;

        if v99 == v.Cycle then
            v100 = v;
        else
            v.Cycle = v99;
            v100 = v;

            for _, v2 in v.Segments do
                v2.Beam.Enabled = v99 ~= nil;
            end;
        end;

        if v99 then
            local v101 = p85 - v99.Start;
            local math_clamp_ret = math.clamp((v101 - 0) / (u4.FadeIn - 0), 0, 1);
            local Duration = v99.Duration;
            local math_clamp_ret2 = math.clamp((v101 - Duration) / (v99.Duration - u4.FadeOut - Duration), 0, 1);
            local v102 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
            placeTrail(v100, v99, v101);
            v100.Carrier.CFrame = CFrame.new(v88 + Vector3_new(0, v99.Lift, 0)) * v99.Plane;

            for _, v2 in v100.Segments do
                v2.Beam.Transparency = wispSequence(v2.S0, v2.S1, v102);
            end;
        end;
    end;
end;

local function drop(p103) -- Line: 473
    -- upvalues: u8 (copy)
    local v104 = u8[p103];

    if v104 then
        u8[p103] = nil;
        v104.Model:Destroy();
    end;
end;

local function sync(p105, p106, p107) -- Line: 481
    -- upvalues: u8 (copy), build (copy)
    if p106 and not u8[p105] then
        u8[p105] = build(p107);

        return;
    end;

    local v108 = not p106 and u8[p105];

    if v108 then
        u8[p105] = nil;
        v108.Model:Destroy();
    end;
end;

local function ownerIsHero(p109) -- Line: 489
    -- upvalues: Players (copy)
    local v110;

    if type(p109) == "number" then
        v110 = Players:GetPlayerByUserId(p109);
    else
        v110 = false;
    end;

    local v111;

    if v110 == nil then
        v111 = false;
    else
        v111 = v110:GetAttribute("HeroAura") == true;
    end;

    return v111;
end;

local function refreshDisplay(p112) -- Line: 494
    -- upvalues: u9 (copy), Players (copy), u8 (copy), build (copy)
    local v113;

    if u9[p112] == true then
        local Attribute = p112:GetAttribute("HeroAuraOwner");
        local v114;

        if type(Attribute) == "number" then
            v114 = Players:GetPlayerByUserId(Attribute);
        else
            v114 = false;
        end;

        if v114 == nil then
            v113 = false;
        else
            v113 = v114:GetAttribute("HeroAura") == true;
        end;
    else
        v113 = false;
    end;

    local v115 = "HeroAuraDisplay_" .. p112.Name;

    if v113 and not u8[p112] then
        u8[p112] = build(v115);

        return;
    end;

    local v116 = not v113 and u8[p112];

    if v116 then
        u8[p112] = nil;
        v116.Model:Destroy();
    end;
end;

local function refreshPlayer(p117) -- Line: 498
    -- upvalues: u8 (copy), build (copy), u9 (copy), Players (copy)
    local v118;

    if p117:GetAttribute("HeroAura") == true then
        v118 = p117.Parent ~= nil;
    else
        v118 = false;
    end;

    local v119 = "HeroAura_" .. p117.UserId;

    if v118 and not u8[p117] then
        u8[p117] = build(v119);
    else
        local v120 = not v118 and u8[p117];

        if v120 then
            u8[p117] = nil;
            v120.Model:Destroy();
        end;
    end;

    for i in u9 do
        local v121;

        if u9[i] == true then
            local Attribute = i:GetAttribute("HeroAuraOwner");
            local v122;

            if type(Attribute) == "number" then
                v122 = Players:GetPlayerByUserId(Attribute);
            else
                v122 = false;
            end;

            if v122 == nil then
                v121 = false;
            else
                v121 = v122:GetAttribute("HeroAura") == true;
            end;
        else
            v121 = false;
        end;

        local v123 = "HeroAuraDisplay_" .. i.Name;

        if v121 and not u8[i] then
            u8[i] = build(v123);
        elseif not v121 then
            local v124 = u8[i];

            if v124 then
                u8[i] = nil;
                v124.Model:Destroy();
            end;
        end;
    end;
end;

local function addDisplay(p125) -- Line: 505
    -- upvalues: u9 (copy), Players (copy), u8 (copy), build (copy)
    if u9[p125] or not p125:IsA("Model") then
        return;
    end;

    u9[p125] = true;
    local v126;

    if u9[p125] == true then
        local Attribute = p125:GetAttribute("HeroAuraOwner");
        local v127;

        if type(Attribute) == "number" then
            v127 = Players:GetPlayerByUserId(Attribute);
        else
            v127 = false;
        end;

        if v127 == nil then
            v126 = false;
        else
            v126 = v127:GetAttribute("HeroAura") == true;
        end;
    else
        v126 = false;
    end;

    local v128 = "HeroAuraDisplay_" .. p125.Name;

    if v126 and not u8[p125] then
        u8[p125] = build(v128);

        return;
    end;

    local v129 = not v126 and u8[p125];

    if v129 then
        u8[p125] = nil;
        v129.Model:Destroy();
    end;
end;

local function removeDisplay(p130) -- Line: 513
    -- upvalues: u9 (copy), u8 (copy)
    u9[p130] = nil;
    local v131 = u8[p130];

    if v131 then
        u8[p130] = nil;
        v131.Model:Destroy();
    end;
end;

local function rootOf(p132) -- Line: 518
    if not p132:IsA("Player") then
        if p132:IsDescendantOf(workspace) then
            return p132:FindFirstChild("HumanoidRootPart");
        end;

        return nil;
    end;

    local Character = p132.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    return Character;
end;

local function watch(u133) -- Line: 529
    -- upvalues: refreshPlayer (copy)
    u133:GetAttributeChangedSignal("HeroAura"):Connect(function() -- Line: 530
        -- upvalues: refreshPlayer (ref), u133 (copy)
        refreshPlayer(u133);
    end);
    refreshPlayer(u133);
end;

local function watchState() -- Line: 536
    -- upvalues: ReplicatedStorage (copy), u10 (ref), u1 (copy)
    local Remotes = ReplicatedStorage:WaitForChild("Remotes", 30);

    if Remotes then
        Remotes = Remotes:WaitForChild("PlayerRequest", 30);
    end;

    if not Remotes then
        return;
    end;

    Remotes.OnClientEvent:Connect(function(p134, p135) -- Line: 542
        -- upvalues: u10 (ref), u1 (ref)
        if p134 == "AddToStateQueue" and type(p135) == "string" then
            u10 = u1[p135] == true;
        end;
    end);
end;

function v7.Start() -- Line: 549
    -- upvalues: u11 (ref), u12 (ref), Players (copy), watch (copy), u8 (copy), u9 (copy), CollectionService (copy), addDisplay (copy), removeDisplay (copy), build (copy), watchState (copy), RunService (copy), u10 (ref), step (copy)
    if u11 then
        return;
    end;

    u11 = true;
    u12 = Instance.new("Folder");
    u12.Name = "HeroAuras";
    u12.Parent = workspace;
    Players.PlayerAdded:Connect(watch);
    Players.PlayerRemoving:Connect(function(p136) -- Line: 558
        -- upvalues: u8 (ref), u9 (ref)
        local v137 = u8[p136];

        if v137 then
            u8[p136] = nil;
            v137.Model:Destroy();
        end;

        for i in u9 do
            if i:GetAttribute("HeroAuraOwner") == p136.UserId then
                local v138 = u8[i];

                if v138 then
                    u8[i] = nil;
                    v138.Model:Destroy();
                end;
            end;
        end;
    end);

    for _, v in Players:GetPlayers() do
        task.spawn(watch, v);
    end;

    CollectionService:GetInstanceAddedSignal("HeroAuraDisplay"):Connect(addDisplay);
    CollectionService:GetInstanceRemovedSignal("HeroAuraDisplay"):Connect(removeDisplay);

    for _, v in CollectionService:GetTagged("HeroAuraDisplay") do
        if not u9[v] then
            if v:IsA("Model") then
                u9[v] = true;
                local v139;

                if u9[v] == true then
                    local Attribute = v:GetAttribute("HeroAuraOwner");
                    local v140;

                    if type(Attribute) == "number" then
                        v140 = Players:GetPlayerByUserId(Attribute);
                    else
                        v140 = false;
                    end;

                    if v140 == nil then
                        v139 = false;
                    else
                        v139 = v140:GetAttribute("HeroAura") == true;
                    end;
                else
                    v139 = false;
                end;

                local v141 = "HeroAuraDisplay_" .. v.Name;

                if v139 and not u8[v] then
                    u8[v] = build(v141);
                elseif not v139 then
                    local v142 = u8[v];

                    if v142 then
                        u8[v] = nil;
                        v142.Model:Destroy();
                    end;
                end;
            end;
        end;
    end;

    task.spawn(watchState);
    RunService.RenderStepped:Connect(function() -- Line: 575
        -- upvalues: u8 (ref), u10 (ref), u12 (ref), step (ref)
        if next(u8) == nil then
            return;
        end;

        local os_clock_ret = os.clock();
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v143 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0);

        for i, v in u8 do
            local v144;

            if i:IsA("Player") then
                v144 = i.Character;

                if v144 then
                    v144 = v144:FindFirstChild("HumanoidRootPart");
                end;
            elseif i:IsDescendantOf(workspace) then
                v144 = i:FindFirstChild("HumanoidRootPart");
            else
                v144 = nil;
            end;

            local v145;

            if v144 == nil then
                v145 = false;
            else
                v145 = not u10 and (v144.Position - v143).Magnitude < 160;
            end;

            if v.Shown ~= v145 then
                v.Shown = v145;
                v.Model.Parent = v145 and u12 or nil;
            end;

            if v145 then
                step(v, os_clock_ret, v144, v143);
            end;
        end;
    end);
end;

return v7;
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
game:GetService("TweenService");
local Debris = game:GetService("Debris");
local SoundService = game:GetService("SoundService");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(112, 74, 44);
local Color3_fromRGB_ret2 = Color3.fromRGB(48, 44, 42);
local Color3_fromRGB_ret3 = Color3.fromRGB(196, 178, 140);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 176, 84);
local v1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});

local function ignoreFolder() -- Line: 21
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function trailTraps() -- Line: 25
    local TrailTraps = script.Parent:FindFirstChild("TrailTraps");
    local success, result = pcall(require, TrailTraps);

    return success and result and result or nil;
end;

local function play(p3, p4, p5) -- Line: 31
    -- upvalues: FX (copy), SoundService (copy), Debris (copy)
    local v6 = FX.Sounds:FindFirstChild(p3);

    if not (v6 and p4) then
        return nil;
    end;

    local v7 = v6:Clone();
    v7.Volume = v7.Volume * (p5 or 1);
    v7.SoundGroup = v7.SoundGroup or SoundService:FindFirstChild("Effects");
    v7.Parent = p4;
    v7:Play();

    if not v7.Looped then
        Debris:AddItem(v7, (v7.TimeLength > 0 and (v7.TimeLength or 3) or 3) + 1);
    end;

    return v7;
end;

local function part(p8, p9, p10, p11, p12) -- Line: 45
    local Part = Instance.new("Part");
    Part.Name = p8;
    Part.Size = p9;
    Part.Color = p10;
    Part.Material = p11;
    Part.Shape = p12 or Enum.PartType.Block;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;

    return Part;
end;

local function buildFallback() -- Line: 56
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local Model = Instance.new("Model");
    Model.Name = "PowderKeg";
    local Wood = Enum.Material.Wood;
    local Cylinder = Enum.PartType.Cylinder;
    local Part = Instance.new("Part");
    Part.Name = "Body";
    Part.Size = Vector3.new(0.5, 1.05, 1.05);
    Part.Color = Color3_fromRGB_ret;
    Part.Material = Wood;
    Part.Shape = Cylinder or Enum.PartType.Block;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = Model;
    Model.PrimaryPart = Part;
    local v13 = {};

    for _, v in { -0.4, 0.4 } do
        local Wood2 = Enum.Material.Wood;
        local Cylinder2 = Enum.PartType.Cylinder;
        local Part2 = Instance.new("Part");
        Part2.Name = "Stave";
        Part2.Size = Vector3.new(0.4, 0.95, 0.95);
        Part2.Color = Color3_fromRGB_ret;
        Part2.Material = Wood2;
        Part2.Shape = Cylinder2 or Enum.PartType.Block;
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Parent = Model;
        local v14 = { Part2, CFrame.new(v, 0, 0) };
        table.insert(v13, v14);
    end;

    for _, v in { -0.52, -0.2, 0.2, 0.52 } do
        local Vector3_new_ret = Vector3.new(0.08, v * v > 0.1 and 1 or 1.1, v * v > 0.1 and 1 or 1.1);
        local Metal = Enum.Material.Metal;
        local Cylinder2 = Enum.PartType.Cylinder;
        local Part2 = Instance.new("Part");
        Part2.Name = "Hoop";
        Part2.Size = Vector3_new_ret;
        Part2.Color = Color3_fromRGB_ret2;
        Part2.Material = Metal;
        Part2.Shape = Cylinder2 or Enum.PartType.Block;
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Parent = Model;
        local v15 = { Part2, CFrame.new(v, 0, 0) };
        table.insert(v13, v15);
    end;

    local Color3_fromRGB_ret5 = Color3.fromRGB(86, 56, 34);
    local Wood2 = Enum.Material.Wood;
    local Cylinder2 = Enum.PartType.Cylinder;
    local Part2 = Instance.new("Part");
    Part2.Name = "Lid";
    Part2.Size = Vector3.new(0.04, 0.82, 0.82);
    Part2.Color = Color3_fromRGB_ret5;
    Part2.Material = Wood2;
    Part2.Shape = Cylinder2 or Enum.PartType.Block;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Parent = Model;
    local v16 = { Part2, CFrame.new(0.61, 0, 0) };
    table.insert(v13, v16);
    local Color3_fromRGB_ret6 = Color3.fromRGB(196, 40, 28);
    local SmoothPlastic = Enum.Material.SmoothPlastic;
    local Cylinder3 = Enum.PartType.Cylinder;
    local Part3 = Instance.new("Part");
    Part3.Name = "Mark";
    Part3.Size = Vector3.new(0.02, 0.36, 0.36);
    Part3.Color = Color3_fromRGB_ret6;
    Part3.Material = SmoothPlastic;
    Part3.Shape = Cylinder3 or Enum.PartType.Block;
    Part3.Anchored = true;
    Part3.CanCollide = false;
    Part3.CanQuery = false;
    Part3.CanTouch = false;
    Part3.CastShadow = false;
    Part3.Parent = Model;
    local v17 = { Part3, CFrame.new(0, 0, -0.55) * CFrame.Angles(0, 1.5707963267948966, 0) };
    table.insert(v13, v17);
    local Fabric = Enum.Material.Fabric;
    local Part4 = Instance.new("Part");
    Part4.Name = "Fuse";
    Part4.Size = Vector3.new(0.45, 0.06, 0.06);
    Part4.Color = Color3_fromRGB_ret3;
    Part4.Material = Fabric;
    Part4.Shape = Enum.PartType.Block;
    Part4.Anchored = true;
    Part4.CanCollide = false;
    Part4.CanQuery = false;
    Part4.CanTouch = false;
    Part4.CastShadow = false;
    Part4.Parent = Model;
    local v18 = { Part4, CFrame.new(0.78, 0.12, 0) * CFrame.Angles(0, 0, 0.5235987755982988) };
    table.insert(v13, v18);
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "Tip";
    Attachment.Position = Vector3.new(0.22, 0, 0);
    Attachment.Parent = Part4;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "Sparks";
    ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret4, Color3.fromRGB(255, 236, 170));
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Lifetime = NumberRange.new(0.12, 0.3);
    ParticleEmitter.Rate = 45;
    ParticleEmitter.Speed = NumberRange.new(2.5, 5);
    ParticleEmitter.SpreadAngle = Vector2.new(70, 70);
    ParticleEmitter.Acceleration = Vector3.new(0, -14, 0);
    ParticleEmitter.EmissionDirection = Enum.NormalId.Right;
    ParticleEmitter.Parent = Attachment;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret4;
    PointLight.Range = 4;
    PointLight.Brightness = 1.2;
    PointLight.Parent = Attachment;
    local Neon = Enum.Material.Neon;
    local Ball = Enum.PartType.Ball;
    local Part5 = Instance.new("Part");
    Part5.Name = "Ember";
    Part5.Size = Vector3.new(0.12, 0.12, 0.12);
    Part5.Color = Color3_fromRGB_ret4;
    Part5.Material = Neon;
    Part5.Shape = Ball or Enum.PartType.Block;
    Part5.Anchored = true;
    Part5.CanCollide = false;
    Part5.CanQuery = false;
    Part5.CanTouch = false;
    Part5.CastShadow = false;
    Part5.Parent = Model;
    local v19 = { Part5, CFrame.new(0.78, 0.12, 0) * CFrame.Angles(0, 0, 0.5235987755982988) * CFrame.new(0.23, 0, 0) };
    table.insert(v13, v19);

    return Model, Part, v13;
end;

local function buildKeg() -- Line: 109
    -- upvalues: FX (copy), buildFallback (copy)
    local PowderKeg = FX:FindFirstChild("PowderKeg");

    if PowderKeg then
        local v20 = PowderKeg:Clone();

        return v20, v20.PrimaryPart, nil, v20:GetAttribute("Height") or 1.35;
    end;

    local v21, v22, v23 = buildFallback();

    return v21, v22, v23, 1.2;
end;

local function place(p24, p25) -- Line: 119
    if not p24.Pieces then
        p24.Model:PivotTo(p25);

        return;
    end;

    p24.Body.CFrame = p25;

    for _, v in p24.Pieces do
        v[1].CFrame = p25 * v[2];
    end;
end;

local function rootOf(p26) -- Line: 130
    if p26 then
        p26 = p26:FindFirstChild("HumanoidRootPart") or p26.PrimaryPart;
    end;

    return p26;
end;

local function groundSpot(p27) -- Line: 134
    local v28;

    if p27 then
        v28 = p27:FindFirstChild("HumanoidRootPart") or p27.PrimaryPart;
    else
        v28 = p27;
    end;

    if not v28 then
        return nil;
    end;

    local v29 = v28.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v30 = v29.Magnitude > 0.1 and v29.Unit or Vector3.new(0, 0, -1);
    local v31 = v28.Position + v30 * 2.9;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p27, workspace:FindFirstChild("IgnoreFolder") or workspace };
    local v32 = workspace:Raycast(v31 + Vector3.new(0, 3, 0), Vector3.new(0, -12, 0), RaycastParams_new_ret);

    return CFrame.new((Vector3.new(v31.X, v32 and v32.Position.Y or v28.Position.Y - 2.6, v31.Z))) * CFrame.Angles(0, math.atan2(-v30.X, -v30.Z), 0);
end;

local function drop(p33) -- Line: 148
    -- upvalues: u2 (copy)
    local v34 = u2[p33];

    if not v34 then
        return nil;
    end;

    u2[p33] = nil;

    if v34.Hiss then
        v34.Hiss:Stop();
    end;

    if v34.Bob then
        v34.Bob:Disconnect();
    end;

    return v34;
end;

function v1.KegLit(p35, p36) -- Line: 161
    -- upvalues: u2 (copy), groundSpot (copy), FX (copy), buildFallback (copy), RunService (copy), play (copy)
    if not p35 then
        return;
    end;

    local v37 = u2[p35];

    if v37 then
        u2[p35] = nil;

        if v37.Hiss then
            v37.Hiss:Stop();
        end;

        if v37.Bob then
            v37.Bob:Disconnect();
        end;
    else
        v37 = nil;
    end;

    if v37 then
        v37.Model:Destroy();
    end;

    local v38 = groundSpot(p35);

    if not v38 then
        return;
    end;

    local PowderKeg = FX:FindFirstChild("PowderKeg");
    local u39, u40, v41, v42;

    if PowderKeg then
        u39 = PowderKeg:Clone();
        u40 = u39.PrimaryPart;
        v41 = u39:GetAttribute("Height") or 1.35;
        v42 = nil;
    else
        u39, u40, v42 = buildFallback();
        v41 = 1.2;
    end;

    if v42 then
        v38 = v38 * CFrame.new(0, 0.6, 0) * CFrame.Angles(0, 0, 1.5707963267948966) or v38;
    end;

    local u43 = {
        Model = u39,
        Body = u40,
        Pieces = v42,
        Rest = v38,
        Centre = v42 and CFrame.identity or CFrame.new(0, v41 / 2, 0)
    };
    local v44 = v38 * CFrame.new(0, 4, 0);

    if u43.Pieces then
        u43.Body.CFrame = v44;

        for _, v in u43.Pieces do
            v[1].CFrame = v44 * v[2];
        end;
    else
        u43.Model:PivotTo(v44);
    end;

    u39.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    u2[p35] = u43;
    local os_clock_ret = os.clock();
    u43.Bob = RunService.RenderStepped:Connect(function() -- Line: 176
        -- upvalues: u39 (copy), os_clock_ret (copy), u43 (copy)
        if not u39.Parent then
            return;
        end;

        local v45 = os.clock() - os_clock_ret;
        local math_clamp_ret = math.clamp(v45 / 0.3, 0, 1);
        local v46 = math_clamp_ret >= 1 and (math.sin(v45 * (u43.Fast and 26 or 12)) * (u43.Fast and 0.09 or 0.04) or 0) or 0;
        local v47 = u43;
        local v48 = u43.Rest * CFrame.new(0, (1 - math_clamp_ret * math_clamp_ret) * 4, 0) * CFrame.Angles(v46, 0, 0);

        if not v47.Pieces then
            v47.Model:PivotTo(v48);

            return;
        end;

        v47.Body.CFrame = v48;

        for _, v in v47.Pieces do
            v[1].CFrame = v48 * v[2];
        end;
    end);
    task.delay(0.3, function() -- Line: 184
        -- upvalues: play (ref), u40 (copy)
        play("BluntThud", u40, 0.5);
    end);
    u43.Hiss = play("MawBrandHiss", u40, 0.6);

    if u43.Hiss then
        u43.Hiss.Looped = true;
    end;
end;

function v1.KegFuse(p49, p50) -- Line: 193
    -- upvalues: u2 (copy)
    local v51 = u2[p49];

    if not v51 then
        return;
    end;

    if p50 <= 1 then
        v51.Fast = true;
        local Sparks = v51.Model:FindFirstChild("Sparks", true);

        if Sparks then
            Sparks.Rate = 140;
        end;

        if v51.Hiss then
            v51.Hiss.PlaybackSpeed = 1.35;
        end;
    end;
end;

function v1.KegClear(p52) -- Line: 208
    -- upvalues: u2 (copy)
    local v53 = u2[p52];

    if v53 then
        u2[p52] = nil;

        if v53.Hiss then
            v53.Hiss:Stop();
        end;

        if v53.Bob then
            v53.Bob:Disconnect();
        end;
    else
        v53 = nil;
    end;

    if v53 then
        v53.Model:Destroy();
    end;
end;

local function blast(p54, p55) -- Line: 215
    -- upvalues: play (copy)
    local TrailTraps = script.Parent:FindFirstChild("TrailTraps");
    local success, result = pcall(require, TrailTraps);
    local v56 = success and result and result or nil;

    if v56 and v56.FieldCannonHit then
        v56.FieldCannonHit(p54, 7 * (p55 or 1));

        return;
    end;

    play("HexMawBoom", workspace.Terrain, 1);
end;

function v1.KegThrow(p57, p58, p59, p60) -- Line: 224
    -- upvalues: u2 (copy), GameSpeed (copy), play (copy), RunService (copy)
    local v61 = u2[p57];

    if v61 then
        u2[p57] = nil;

        if v61.Hiss then
            v61.Hiss:Stop();
        end;

        if v61.Bob then
            v61.Bob:Disconnect();
        end;
    else
        v61 = nil;
    end;

    if not v61 then
        return;
    end;

    local Model = v61.Model;
    local Position = (v61.Rest * v61.Centre).Position;
    local v62 = Vector3.new(0, 0, 0);
    local v63 = 0;

    for _, v in p58 or {} do
        local v64;

        if v then
            v64 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;
        else
            v64 = v;
        end;

        if v64 then
            v62 = v62 + v64.Position;
            v63 = v63 + 1;
        end;
    end;

    if v63 == 0 then
        Model:Destroy();

        return;
    end;

    task.wait(GameSpeed.Time(p59 * 0.85));
    play("FortLogSwing", v61.Body, 0.7);
    local v65 = v62 / v63 - Vector3.new(0, 2.2, 0);
    local v66 = GameSpeed.Time(p59 * 0.15 + p60);
    local math_max_ret = math.max(v66, 0.05);
    local os_clock_ret = os.clock();
    local v67 = ((v65 - Position) * Vector3.new(1, 0, 1)).Unit:Cross(Vector3.new(0, 1, 0));
    local v68 = v67.Magnitude < 0.1 and Vector3.new(1, 0, 0) or v67;
    local Rotation = v61.Rest.Rotation;

    while true do
        local v69 = (os.clock() - os_clock_ret) / math_max_ret;
        local math_clamp_ret = math.clamp(v69, 0, 1);
        local v70 = Position:Lerp(v65, math_clamp_ret) + Vector3.new(0, math_clamp_ret * 36 * (1 - math_clamp_ret), 0);
        local v71 = CFrame.new(v70) * CFrame.fromAxisAngle(v68.Unit, -math_clamp_ret * 3.141592653589793 * 4) * Rotation * v61.Centre:Inverse();

        if v61.Pieces then
            v61.Body.CFrame = v71;

            for _, v in v61.Pieces do
                v[1].CFrame = v71 * v[2];
            end;
        else
            v61.Model:PivotTo(v71);
        end;

        if math_clamp_ret >= 1 then
            Model:Destroy();
            local TrailTraps = script.Parent:FindFirstChild("TrailTraps");
            local success, result = pcall(require, TrailTraps);
            local v72 = success and result and result or nil;

            if v72 and v72.FieldCannonHit then
                v72.FieldCannonHit(v65, 8.75);

                return;
            end;

            play("HexMawBoom", workspace.Terrain, 1);

            return;
        end;

        RunService.RenderStepped:Wait();
    end;
end;

function v1.KegBlow(p73) -- Line: 264
    -- upvalues: u2 (copy), play (copy)
    local v74 = u2[p73];

    if v74 then
        u2[p73] = nil;

        if v74.Hiss then
            v74.Hiss:Stop();
        end;

        if v74.Bob then
            v74.Bob:Disconnect();
        end;
    else
        v74 = nil;
    end;

    if v74 then
        p73 = v74.Body.Position;
        v74.Model:Destroy();
    else
        if p73 then
            p73 = p73:FindFirstChild("HumanoidRootPart") or p73.PrimaryPart;
        end;

        if p73 then
            p73 = p73.Position - Vector3.new(0, 2, 0);
        end;
    end;

    if p73 then
        local TrailTraps = script.Parent:FindFirstChild("TrailTraps");
        local success, result = pcall(require, TrailTraps);
        local v75 = success and result and result or nil;

        if v75 and v75.FieldCannonHit then
            v75.FieldCannonHit(p73, 7);

            return;
        end;

        play("HexMawBoom", workspace.Terrain, 1);
    end;
end;

return v1;
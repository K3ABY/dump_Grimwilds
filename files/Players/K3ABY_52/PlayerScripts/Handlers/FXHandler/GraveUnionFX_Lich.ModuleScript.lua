-- Decompiled with Potassium's decompiler.

local function LT(p1) -- Line: 4
    local _, v2, v3 = p1:ToHSV();

    if v2 < 0.08 then
        return Color3.fromHSV(0.39, math.min(1, v2 + 0.1), v3);
    end;

    return Color3.fromHSV(0.39, math.clamp(v2 * 0.9, 0, 1), v3);
end;

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local u4 = {
    { 0.2816, 0.6739, -0.6784, 0.0791 },
    { 0.2707, 0.678, -0.6777, 0.0879 },
    { 0.2585, 0.6806, -0.6785, 0.098 },
    { 0.2452, 0.6816, -0.6807, 0.1092 },
    { 0.2306, 0.6812, -0.6842, 0.1213 },
    { 0.2149, 0.6792, -0.6888, 0.1342 },
    { 0.1982, 0.6758, -0.6944, 0.1476 },
    { 0.1806, 0.6709, -0.7009, 0.1615 },
    { 0.1621, 0.6646, -0.708, 0.1755 },
    { 0.1429, 0.6568, -0.7157, 0.1897 },
    { 0.1231, 0.6477, -0.7237, 0.2038 },
    { 0.1029, 0.6373, -0.732, 0.2177 },
    { 0.0824, 0.6258, -0.7404, 0.2312 },
    { 0.0619, 0.6131, -0.7487, 0.2443 },
    { 0.0415, 0.5995, -0.7569, 0.2568 },
    { 0.0213, 0.5851, -0.7649, 0.2686 },
    { 0.0018, 0.5702, -0.7725, 0.2797 },
    { 0.0171, -0.5548, 0.7796, -0.29 },
    { 0.0351, -0.5393, 0.7863, -0.2995 },
    { 0.0519, -0.5237, 0.7925, -0.3081 },
    { 0.0675, -0.5085, 0.7982, -0.3159 },
    { 0.0817, -0.4938, 0.8033, -0.3228 },
    { 0.0943, -0.4797, 0.808, -0.3289 },
    { 0.1051, -0.4667, 0.8121, -0.3342 },
    { 0.1141, -0.4547, 0.8158, -0.3387 },
    { 0.1212, -0.4442, 0.819, -0.3425 },
    { 0.0479, -0.4537, 0.8261, -0.3307 },
    { 0.1806, 0.4783, -0.8119, 0.2816 },
    { 0.5393, 0.4523, -0.687, 0.1807 },
    { 0.8755, 0.2697, -0.3959, 0.0634 },
    { 0.9652, -0.1876, -0.1683, 0.0698 },
    { 0.7661, -0.5599, -0.2336, 0.212 },
    { 0.6475, -0.667, -0.2029, 0.3079 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 },
    { 0.6321, -0.6801, -0.1983, 0.3141 }
};
local u5 = { Vector3.new(-0.4362, 4.0924, -1.5156), Vector3.new(-1.0499, 4.4075, -2.3511), Vector3.new(-1.6282, 4.3669, -3.1384), Vector3.new(-2.1358, 3.92, -3.8295), Vector3.new(-2.4939, 3.078, -4.3171) };
local u6 = {};
local v7 = {
    Centre = Vector3.new(-1.1725, 3.8822, -2.5379),
    Size = Vector3.new(3.0592, 3.2658, 4.0896),
    Transparency = 0.5
};
local _, v8, v9 = Color3.fromRGB(82, 124, 174):ToHSV();
local v10;

if v8 < 0.08 then
    v10 = Color3.fromHSV(0.39, math.min(1, v8 + 0.1), v9);
else
    v10 = Color3.fromHSV(0.39, math.clamp(v8 * 0.9, 0, 1), v9);
end;

v7.Colour = v10;
v7.Material = Enum.Material.Neon;
u6.GSBlade = v7;
local v11 = {
    Centre = Vector3.new(-1.3562, 3.3976, -2.7769),
    Size = Vector3.new(2.6039, 2.3033, 3.5226),
    Transparency = 0.5
};
local _, v12, v13 = Color3.fromRGB(82, 124, 174):ToHSV();
local v14;

if v12 < 0.08 then
    v14 = Color3.fromHSV(0.39, math.min(1, v12 + 0.1), v13);
else
    v14 = Color3.fromHSV(0.39, math.clamp(v12 * 0.9, 0, 1), v13);
end;

v11.Colour = v14;
v11.Material = Enum.Material.Neon;
u6.GSEdge = v11;
local v15 = {
    Centre = Vector3.new(-1.347, 4.1642, -2.7688),
    Size = Vector3.new(2.5444, 1.8787, 3.3802),
    Transparency = 0.5
};
local _, v16, v17 = Color3.fromRGB(82, 124, 174):ToHSV();
local v18;

if v16 < 0.08 then
    v18 = Color3.fromHSV(0.39, math.min(1, v16 + 0.1), v17);
else
    v18 = Color3.fromHSV(0.39, math.clamp(v16 * 0.9, 0, 1), v17);
end;

v15.Colour = v18;
v15.Material = Enum.Material.Neon;
u6.GSFuller = v15;
local v19 = {
    Centre = Vector3.new(-0.6648, 1.4504, -1.8149),
    Size = Vector3.new(3.7707, 9.6018, 5.1083),
    Transparency = 0.5
};
local _, v20, v21 = Color3.fromRGB(82, 124, 174):ToHSV();
local v22;

if v20 < 0.08 then
    v22 = Color3.fromHSV(0.39, math.min(1, v20 + 0.1), v21);
else
    v22 = Color3.fromHSV(0.39, math.clamp(v20 * 0.9, 0, 1), v21);
end;

v19.Colour = v22;
v19.Material = Enum.Material.Neon;
u6.GSSteel = v19;
local v23 = {
    Centre = Vector3.new(-0.0058, 1.7254, -0.929),
    Size = Vector3.new(0.7343, 7.1209, 0.7299),
    Transparency = 0.5
};
local _, v24, v25 = Color3.fromRGB(82, 124, 174):ToHSV();
local v26;

if v24 < 0.08 then
    v26 = Color3.fromHSV(0.39, math.min(1, v24 + 0.1), v25);
else
    v26 = Color3.fromHSV(0.39, math.clamp(v24 * 0.9, 0, 1), v25);
end;

v23.Colour = v26;
v23.Material = Enum.Material.Neon;
u6.GSGlow = v23;
local v27 = {
    Centre = Vector3.new(0.043, 2.3513, -0.8786),
    Size = Vector3.new(0.5963, 3.0017, 0.5997),
    Transparency = 0.5
};
local _, v28, v29 = Color3.fromRGB(82, 124, 174):ToHSV();
local v30;

if v28 < 0.08 then
    v30 = Color3.fromHSV(0.39, math.min(1, v28 + 0.1), v29);
else
    v30 = Color3.fromHSV(0.39, math.clamp(v28 * 0.9, 0, 1), v29);
end;

v27.Colour = v30;
v27.Material = Enum.Material.Neon;
u6.GSChain = v27;
local _, v31, v32 = Color3.fromRGB(150, 212, 255):ToHSV();
local u33;

if v31 < 0.08 then
    u33 = Color3.fromHSV(0.39, math.min(1, v31 + 0.1), v32);
else
    u33 = Color3.fromHSV(0.39, math.clamp(v31 * 0.9, 0, 1), v32);
end;

local _, v34, v35 = Color3.fromRGB(165, 222, 255):ToHSV();
local u36;

if v34 < 0.08 then
    u36 = Color3.fromHSV(0.39, math.min(1, v34 + 0.1), v35);
else
    u36 = Color3.fromHSV(0.39, math.clamp(v34 * 0.9, 0, 1), v35);
end;

local _, v37, v38 = Color3.fromRGB(92, 172, 255):ToHSV();
local u39;

if v37 < 0.08 then
    u39 = Color3.fromHSV(0.39, math.min(1, v37 + 0.1), v38);
else
    u39 = Color3.fromHSV(0.39, math.clamp(v37 * 0.9, 0, 1), v38);
end;

local _, v40, v41 = Color3.fromRGB(46, 96, 210):ToHSV();
local u42;

if v40 < 0.08 then
    u42 = Color3.fromHSV(0.39, math.min(1, v40 + 0.1), v41);
else
    u42 = Color3.fromHSV(0.39, math.clamp(v40 * 0.9, 0, 1), v41);
end;

local v43 = {};

local function kit() -- Line: 131
    -- upvalues: FX (copy)
    return FX.SoulLich:FindFirstChild("Kit");
end;

local function bodyOf(p44) -- Line: 135
    if p44 then
        p44 = p44:FindFirstChild("Torso") or p44:FindFirstChild("UpperTorso") or (p44:FindFirstChild("HumanoidRootPart") or p44.PrimaryPart);
    end;

    return p44;
end;

local function rootOf(p45) -- Line: 139
    if p45 then
        local v46 = p45:FindFirstChild("HumanoidRootPart") or p45.PrimaryPart;

        if v46 then
            p45 = v46;
        elseif p45 then
            p45 = p45:FindFirstChild("Torso") or p45:FindFirstChild("UpperTorso") or (p45:FindFirstChild("HumanoidRootPart") or p45.PrimaryPart);
        end;
    end;

    return p45;
end;

local function scaleEmitters(p47, p48) -- Line: 143
    if not p47 or p48 == 1 then
        return;
    end;

    for _, descendant in ipairs(p47:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v49 = descendant;
            local v50 = {};

            for _, v in ipairs(descendant.Size.Keypoints) do
                table.insert(v50, NumberSequenceKeypoint.new(v.Time, v.Value * p48, v.Envelope * p48));
            end;

            v49.Size = NumberSequence.new(v50);
            v49.Speed = NumberRange.new(v49.Speed.Min * p48, v49.Speed.Max * p48);
        end;
    end;
end;

local function holder(p51, p52, p53) -- Line: 159
    -- upvalues: FX (copy), scaleEmitters (copy)
    local v54 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild(p51);

    if not v54 then
        return nil;
    end;

    local v55 = v54:Clone();
    v55.Archivable = false;
    scaleEmitters(v55, p53 or 1);

    if v55:IsA("Attachment") then
        v55.Parent = workspace.Terrain;
        v55.WorldPosition = p52;

        return v55;
    end;

    v55.Position = p52;
    v55.Parent = workspace;

    return v55;
end;

local function burst(p56, p57) -- Line: 177
    if not p56 then
        return;
    end;

    for i, v in pairs(p57) do
        local v58 = v;
        local v59 = i;

        for _, descendant in ipairs(p56:GetDescendants()) do
            if descendant.Name == v59 and (descendant:IsA("ParticleEmitter") and v58 > 0) then
                descendant:Emit(v58);
            end;
        end;
    end;
end;

local function ease(p60) -- Line: 190
    local math_clamp_ret = math.clamp(p60, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function window(p61, p62, p63, p64, p65) -- Line: 195
    local math_clamp_ret = math.clamp((p61 - p62) / (p63 - p62), 0, 1);
    local math_clamp_ret2 = math.clamp((p61 - p64) / (p65 - p64), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
end;

local function clipClock(u66, u67, p68, p69) -- Line: 204
    -- upvalues: GameSpeed (copy)
    local u70 = p68 or GameSpeed.Clock();
    local v71;

    if u66 then
        v71 = u66:FindFirstChild("Animations");
    else
        v71 = u66;
    end;

    if v71 then
        if u67 then
            u67 = v71:FindFirstChild(u67);
        end;
    else
        u67 = v71;
    end;

    if p69 then
        u67 = p69;
    elseif u67 then
        u67 = u67.AnimationId;
    end;

    if u66 then
        u66 = u66:FindFirstChildOfClass("Humanoid");
    end;

    if u66 then
        u66 = u66:FindFirstChildOfClass("Animator");
    end;

    local u72 = {
        Frame = 1,
        Clock = u70
    };

    return function() -- Line: 212
        -- upvalues: GameSpeed (ref), u67 (copy), u66 (copy), u72 (copy), u70 (ref)
        local v73 = GameSpeed.Clock();

        if u67 and (u66 and not u72.Track) then
            local v74 = nil;

            for _, v in ipairs(u66:GetPlayingAnimationTracks()) do
                if v.Animation and (v.Animation.AnimationId == u67 and (not v74 or v.TimePosition < v74.TimePosition)) then
                    v74 = v;
                end;
            end;

            u72.Track = v74;
        end;

        local Track = u72.Track;

        if Track and (Track.IsPlaying and Track.Length > 0) then
            u72.Frame = math.max(u72.Frame, 1 + Track.TimePosition * 60);
            u72.Clock = v73;

            return u72.Frame;
        end;

        if not (u67 and (u66 and (not Track and v73 - u70 < 0.75))) then
            return u72.Frame + (v73 - u72.Clock) * 60;
        end;

        u72.Clock = v73;

        return 1;
    end;
end;

local function frameScheduler(u75, u76) -- Line: 238
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u77 = {};
    local u78 = nil;
    local u79 = GameSpeed.Clock();

    return function(p80, p81, p82) -- Line: 242
        -- upvalues: u77 (copy), u78 (ref), RunService (ref), u75 (copy), u76 (copy), GameSpeed (ref), u79 (copy)
        table.insert(u77, {
            Frame = p80,
            Fn = p82 or p81
        });
        table.sort(u77, function(p83, p84) -- Line: 244
            return p83.Frame < p84.Frame;
        end);

        if not u78 then
            u78 = RunService.Heartbeat:Connect(function() -- Line: 246
                -- upvalues: u75 (ref), u77 (ref), u76 (ref), GameSpeed (ref), u79 (ref), u78 (ref)
                local v85 = u75();

                while u77[1] and u77[1].Frame <= v85 do
                    local table_remove_ret = table.remove(u77, 1);
                    task.spawn(function() -- Line: 250
                        -- upvalues: table_remove_ret (copy), u76 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u76, result);
                        end;
                    end);
                end;

                if not u77[1] or GameSpeed.Clock() - u79 > 15 then
                    u78:Disconnect();
                end;
            end);
        end;
    end;
end;

local function groundBelow(p86, p87) -- Line: 265
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p87;
    local v88 = workspace:Raycast(p86 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);

    return v88 and v88.Position or p86 - Vector3.new(0, 3, 0), v88;
end;

local function frameRotation(p89) -- Line: 273
    -- upvalues: u4 (copy)
    local v90 = (math.clamp(p89, 100, (#u4 - 1) * 2 + 100) - 100) / 2 + 1;
    local math_floor_ret = math.floor(v90);
    local math_min_ret = math.min(math_floor_ret + 1, #u4);
    local v91 = u4[math_floor_ret];
    local v92 = u4[math_min_ret];

    return CFrame.new(0, 0, 0, v91[2], v91[3], v91[4], v91[1]):Lerp(CFrame.new(0, 0, 0, v92[2], v92[3], v92[4], v92[1]), v90 - math_floor_ret);
end;

local function fxPart(p93, p94, p95, p96, p97) -- Line: 283
    local Part = Instance.new("Part");
    Part.Name = p93;
    Part.Shape = p97 or Enum.PartType.Block;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = p96 or Enum.Material.Neon;
    Part.Color = p95;
    Part.Size = p94;
    Part.Transparency = 1;
    Part.Archivable = false;

    return Part;
end;

local function piece(p98, p99, p100) -- Line: 300
    return {
        Part = p98,
        Local = CFrame.new(p99),
        Transparency = p100
    };
end;

local function standInPieces() -- Line: 305
    local v101 = {};
    local v102 = Vector3.new((Vector3.new(0, 6.92, 0)).Magnitude, 0.3, 0.3) * 2.5;
    local _, v103, v104 = Color3.fromRGB(26, 32, 56):ToHSV();
    local v105;

    if v103 < 0.08 then
        v105 = Color3.fromHSV(0.39, math.min(1, v103 + 0.1), v104);
    else
        v105 = Color3.fromHSV(0.39, math.clamp(v103 * 0.9, 0, 1), v104);
    end;

    local Metal = Enum.Material.Metal;
    local Cylinder = Enum.PartType.Cylinder;
    local Part = Instance.new("Part");
    Part.Name = "GSSteel";
    Part.Shape = Cylinder or Enum.PartType.Block;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Metal or Enum.Material.Neon;
    Part.Color = v105;
    Part.Size = v102;
    Part.Transparency = 1;
    Part.Archivable = false;
    local v106 = {
        Transparency = 0.05,
        Part = Part,
        Local = CFrame.new(Vector3.new(0.035, 1.4899999, -0.874))
    };
    v106.Local = v106.Local * CFrame.Angles(0, 0, 1.5707963267948966);
    table.insert(v101, v106);

    local function at(p107) -- Line: 314
        local v108 = 1 - p107;

        return Vector3.new(0.035, 4.35, -0.874) * v108 ^ 3 + Vector3.new(-3.447, 16.199999, -7.458) * v108 * v108 * p107 + Vector3.new(-7.5318003, 14.700001, -13.0194) * v108 * p107 * p107 + Vector3.new(-2.6585, 2.25, -4.5411) * p107 ^ 3;
    end;

    local Unit = (Vector3.new(-0.592, 0, -0.806)):Cross(Vector3.new(0, 1, 0)).Unit;

    for i = 0, 13 do
        local v109 = i / 14;
        local v110 = (i + 1) / 14;
        local v111 = 1 - v109;
        local v112 = Vector3.new(0.035, 4.35, -0.874) * v111 ^ 3 + Vector3.new(-3.447, 16.199999, -7.458) * v111 * v111 * v109 + Vector3.new(-7.5318003, 14.700001, -13.0194) * v111 * v109 * v109 + Vector3.new(-2.6585, 2.25, -4.5411) * v109 ^ 3;
        local v113 = 1 - v110;
        local v114 = Vector3.new(0.035, 4.35, -0.874) * v113 ^ 3 + Vector3.new(-3.447, 16.199999, -7.458) * v113 * v113 * v110 + Vector3.new(-7.5318003, 14.700001, -13.0194) * v113 * v110 * v110 + Vector3.new(-2.6585, 2.25, -4.5411) * v110 ^ 3;
        local Unit2 = (v114 - v112).Unit;
        local Unit3 = Unit:Cross(Unit2).Unit;
        local v115 = (1 - (v109 + v110) / 2) ^ 0.85 * 1.5 + 0.05;
        local v116 = (v112 + v114) / 2 + Unit3 * v115 * 0.1;
        local v117 = Vector3.new(v115, (v114 - v112).Magnitude * 1.1, 0.16) * 2.5;
        local _, v118, v119 = Color3.fromRGB(64, 128, 230):ToHSV();
        local v120, v121, v122;

        if v118 < 0.08 then
            v120, v121, v122 = Color3.fromHSV(0.39, math.min(1, v118 + 0.1), v119);
        else
            v120, v121, v122 = Color3.fromHSV(0.39, math.clamp(v118 * 0.9, 0, 1), v119);
        end;

        local Part2 = Instance.new("Part");
        Part2.Name = "GSBlade";
        Part2.Shape = v122 or Enum.PartType.Block;
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Material = v121 or Enum.Material.Neon;
        Part2.Color = v120;
        Part2.Size = v117;
        Part2.Transparency = 1;
        Part2.Archivable = false;
        local v123 = {
            Transparency = 0.38,
            Part = Part2,
            Local = CFrame.new(v116),
            Local = CFrame.fromMatrix(v116, Unit3, Unit2, Unit)
        };
        table.insert(v101, v123);
        local v124 = (v112 + v114) / 2 - Unit3 * v115 * 0.45;
        local v125 = Vector3.new(0.07, (v114 - v112).Magnitude * 1.1, 0.06) * 2.5;
        local _, v126, v127 = Color3.fromRGB(236, 248, 255):ToHSV();
        local v128, v129, v130;

        if v126 < 0.08 then
            v128, v129, v130 = Color3.fromHSV(0.39, math.min(1, v126 + 0.1), v127);
        else
            v128, v129, v130 = Color3.fromHSV(0.39, math.clamp(v126 * 0.9, 0, 1), v127);
        end;

        local Part3 = Instance.new("Part");
        Part3.Name = "GSEdge";
        Part3.Shape = v130 or Enum.PartType.Block;
        Part3.Anchored = true;
        Part3.CanCollide = false;
        Part3.CanQuery = false;
        Part3.CanTouch = false;
        Part3.CastShadow = false;
        Part3.Material = v129 or Enum.Material.Neon;
        Part3.Color = v128;
        Part3.Size = v125;
        Part3.Transparency = 1;
        Part3.Archivable = false;
        local v131 = {
            Transparency = 0,
            Part = Part3,
            Local = CFrame.new(v124),
            Local = CFrame.fromMatrix(v124, Unit3, Unit2, Unit)
        };
        table.insert(v101, v131);
        local _ = i;
    end;

    return v101;
end;

local function buildGiant() -- Line: 340
    -- upvalues: FX (copy), u6 (copy), standInPieces (copy), u36 (copy), u5 (copy), scaleEmitters (copy), LT (copy), u42 (copy)
    local GraveScythe = FX.SoulLich:FindFirstChild("GraveScythe");
    local Model = Instance.new("Model");
    Model.Name = "GraveScytheGiant";
    Model.Archivable = false;
    local v132 = {};

    if GraveScythe then
        for i, v in pairs(u6) do
            local v133 = GraveScythe:FindFirstChild(i, true);

            if v133 and v133:IsA("BasePart") then
                local v134 = v133:Clone();
                local v135 = v;

                for _, child in ipairs(v134:GetChildren()) do
                    child:Destroy();
                end;

                v134.Anchored = true;
                v134.CanCollide = false;
                v134.CanQuery = false;
                v134.CanTouch = false;
                v134.CastShadow = false;
                v134.Material = v135.Material;
                v134.Color = v135.Colour;
                v134.Size = v135.Size * 2.5;
                v134.Transparency = 1;
                v134.Archivable = false;
                local Transparency = v135.Transparency;
                local v136 = {
                    Part = v134,
                    Local = CFrame.new(v135.Centre),
                    Transparency = Transparency
                };
                v136.Local = v136.Local * CFrame.Angles(0, 3.141592653589793, 0);
                table.insert(v132, v136);
            end;
        end;
    end;

    if #v132 == 0 then
        v132 = standInPieces();
    end;

    local Part = Instance.new("Part");
    Part.Name = "Anchor";
    Part.Shape = Enum.PartType.Block;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = u36;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Archivable = false;
    local v137 = {
        Transparency = 1,
        Part = Part,
        Local = CFrame.new(Vector3.new(0.035, 4.35, -0.874))
    };
    table.insert(v132, v137);

    for _, v in ipairs(v132) do
        v.Part.Parent = Model;
    end;

    local function attach(p138) -- Line: 379
        -- upvalues: Part (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Position = (p138 - Vector3.new(0.035, 4.35, -0.874)) * 2.5;
        Attachment.Parent = Part;

        return Attachment;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = u36;
    PointLight.Range = 24;
    PointLight.Brightness = 0;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(-3.01875, -1.1694998, -4.15975);
    Attachment.Parent = Part;
    PointLight.Parent = Attachment;
    local v139 = {};

    for _, v in ipairs(u5) do
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Position = (v - Vector3.new(0.035, 4.35, -0.874)) * 2.5;
        Attachment2.Parent = Part;
        local v140 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Aura");

        if v140 then
            for _, child in ipairs(v140:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    local v141 = child:Clone();
                    v141.Enabled = true;
                    v141.Rate = 0;
                    v141.Parent = Attachment2;
                    table.insert(v139, {
                        Emitter = v141,
                        Rate = (child.Rate > 0 and child.Rate or 20) * 0.35
                    });
                end;
            end;

            scaleEmitters(Attachment2, 1.3);
        end;
    end;

    local Trail = Instance.new("Trail");
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(-1.0632501, -0.93474984, -1.4477499);
    Attachment2.Parent = Part;
    Trail.Attachment0 = Attachment2;
    local v142 = Vector3.new(-2.5184, 2.9518, -4.3504) + (Vector3.new(-2.1281, -1.0242999, -2.8973)).Unit * 0.3;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = (v142 - Vector3.new(0.035, 4.35, -0.874)) * 2.5;
    Attachment3.Parent = Part;
    Trail.Attachment1 = Attachment3;
    Trail.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, LT(Color3.fromRGB(240, 250, 255))), ColorSequenceKeypoint.new(0.35, u36), ColorSequenceKeypoint.new(1, u42) });
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.5, 0.45), NumberSequenceKeypoint.new(1, 1) });
    Trail.LightEmission = 1;
    Trail.Lifetime = 0.28;
    Trail.MinLength = 0.05;
    Trail.FaceCamera = false;
    Trail.Enabled = false;
    Trail.Parent = Part;
    Model.Parent = workspace;

    return Model, v132, PointLight, v139, Trail, Part;
end;

local function makeSigil(u143) -- Line: 423
    -- upvalues: u36 (copy), u39 (copy), u33 (copy)
    local Model = Instance.new("Model");
    Model.Name = "GraveSigil";
    Model.Archivable = false;
    local u144 = {};

    local function group(p145) -- Line: 428
        -- upvalues: u36 (ref), u143 (copy), Model (copy), u144 (copy)
        local Part = Instance.new("Part");
        Part.Name = "Root";
        Part.Shape = Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = u36;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.CFrame = CFrame.new(u143);
        Part.Parent = Model;
        local v146 = {
            Root = Part,
            Parts = {},
            Spin = p145
        };
        table.insert(u144, v146);

        return v146;
    end;

    local function add(p147, p148, p149, p150, p151, p152) -- Line: 436
        -- upvalues: Model (copy)
        local Part = Instance.new("Part");
        Part.Name = "Line";
        Part.Shape = Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = p150;
        Part.Size = p149;
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.Anchored = false;
        Part.Massless = true;
        Part.CFrame = p147.Root.CFrame * p148;
        local WeldConstraint = Instance.new("WeldConstraint");
        WeldConstraint.Part0 = p147.Root;
        WeldConstraint.Part1 = Part;
        WeldConstraint.Parent = Part;
        Part.Parent = Model;
        table.insert(p147.Parts, {
            Shown = -1,
            Part = Part,
            Order = p151,
            Base = p152
        });
    end;

    local function ring(p153, p154, p155, p156, p157, p158) -- Line: 448
        -- upvalues: add (copy)
        local v159 = 6.283185307179586 * p154 / p155 * 1.06;

        for i = 0, p155 - 1 do
            local v160 = (i + 0.5) / p155 * 3.141592653589793 * 2;
            local v161 = math.cos(v160) * p154;
            local v162 = math.sin(v160) * p154;
            local Vector3_new_ret = Vector3.new(v161, 0, v162);
            local v163 = -math.sin(v160);
            local math_cos_ret = math.cos(v160);
            local Vector3_new_ret2 = Vector3.new(v163, 0, math_cos_ret);
            add(p153, CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + Vector3_new_ret2), Vector3.new(p156, 0.05, v159), p157, i / p155, p158);
            local _ = i;
        end;
    end;

    local v164 = group(0.35);
    ring(v164, 10, 30, 0.34, u36, 0.15);
    ring(v164, 10.9, 30, 0.12, u39, 0.35);

    for i = 0, 11 do
        local v165 = i / 12 * 3.141592653589793 * 2;
        local math_cos_ret = math.cos(v165);
        local math_sin_ret = math.sin(v165);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local v166 = Vector3_new_ret * 16.5 / 2;
        add(v164, CFrame.lookAt(v166, v166 + Vector3_new_ret), Vector3.new(0.16, 0.05, 2.1), u33, i / 12, 0.3);
        local v167 = Vector3_new_ret * 8.950000000000001;
        local Vector3_new_ret2 = Vector3.new(-Vector3_new_ret.Z, 0, Vector3_new_ret.X);
        add(v164, CFrame.lookAt(v167, v167 + Vector3_new_ret2), Vector3.new(0.14, 0.05, i % 2 == 0 and 1.1 or 0.6), u33, i / 12, 0.3);
        local _ = i;
    end;

    local v168 = group(-0.6);
    ring(v168, 6, 22, 0.2, u36, 0.2);
    local v169 = {};

    for i = 0, 5 do
        local v170 = i / 6 * 3.141592653589793 * 2 + 0.5235987755982988;
        local math_cos_ret = math.cos(v170);
        local math_sin_ret = math.sin(v170);
        v169[i] = Vector3.new(math_cos_ret, 0, math_sin_ret) * 10 * 0.6;
        local _ = i;
    end;

    for i = 0, 5 do
        local v171 = v169[i];
        local v172 = v169[(i + 2) % 6];
        add(v168, CFrame.lookAt((v171 + v172) / 2, v172), Vector3.new(0.14, 0.05, (v172 - v171).Magnitude), u39, i / 6, 0.3);
        local _ = i;
    end;

    Model.Parent = workspace;

    return Model, u144;
end;

local u173 = nil;
local u174 = setmetatable({}, {
    __mode = "k"
});
local u175 = setmetatable({}, {
    __mode = "k"
});

local function chain3dTemplate() -- Line: 491
    -- upvalues: FX (copy)
    local v176 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v176 then
        v176 = v176:FindFirstChild("ChainSegment");
    end;

    return v176;
end;

local function chain3dBoneList(p177) -- Line: 496
    local Link01 = p177:FindFirstChild("Link01");
    local v178 = {};

    while Link01 do
        table.insert(v178, Link01);
        Link01 = Link01:FindFirstChildOfClass("Bone");
    end;

    return v178;
end;

local function chain3dRestOf() -- Line: 506
    -- upvalues: u173 (ref), FX (copy), chain3dBoneList (copy)
    if u173 then
        return u173;
    end;

    local v179 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v179 then
        v179 = v179:FindFirstChild("ChainSegment");
    end;

    if not v179 then
        return nil;
    end;

    local v180 = chain3dBoneList(v179);

    if #v180 < 2 then
        return nil;
    end;

    local WorldPosition = v180[1].WorldPosition;
    local Unit = (v180[#v180].WorldPosition - WorldPosition).Unit;
    local v181 = Unit:Cross(Vector3.new(0, 1, 0));

    if v181.Magnitude < 0.01 then
        v181 = Unit:Cross(Vector3.new(1, 0, 0));
    end;

    local Unit2 = v181.Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(WorldPosition, Unit2, Unit);
    local v182 = {
        Span = (v180[#v180].WorldPosition - WorldPosition).Magnitude,
        Part = CFrame_fromMatrix_ret:ToObjectSpace(v179.CFrame),
        Bones = {},
        Alpha = v179.Transparency
    };

    for i, v in ipairs(v180) do
        v182.Bones[i] = {
            Along = (v.WorldPosition - WorldPosition):Dot(Unit),
            Offset = CFrame.fromMatrix(v.WorldPosition, Unit2, Unit):ToObjectSpace(v.WorldCFrame)
        };
    end;

    v182.Span = math.max(v182.Span, v182.Bones[#v182.Bones].Along);
    u173 = v182;

    return v182;
end;

local function chain3dSegment(p183) -- Line: 535
    -- upvalues: FX (copy), chain3dRestOf (copy), u174 (copy), chain3dBoneList (copy)
    local v184 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v184 then
        v184 = v184:FindFirstChild("ChainSegment");
    end;

    if not (v184 and chain3dRestOf()) then
        return nil;
    end;

    local v185 = v184:Clone();
    v185.Archivable = false;
    v185.Anchored = true;
    v185.CanCollide = false;
    v185.CanQuery = false;
    v185.CanTouch = false;
    v185.CastShadow = false;
    v185.Transparency = 1;
    v185.Parent = p183 or workspace.Terrain;
    u174[v185] = chain3dBoneList(v185);

    return v185;
end;

local function chain3dCount(p186) -- Line: 553
    -- upvalues: chain3dRestOf (copy)
    local v187 = chain3dRestOf();
    local v188;

    if v187 then
        local math_floor_ret = math.floor(p186 / v187.Span + 0.5);
        v188 = math.clamp(math_floor_ret, 1, 10) or 0;
    else
        v188 = 0;
    end;

    return v188;
end;

local function chain3dLay(p189, p190, p191, p192) -- Line: 558
    -- upvalues: chain3dRestOf (copy), u174 (copy)
    local v193 = chain3dRestOf();

    if not v193 or #p189 == 0 then
        return;
    end;

    local u194 = { p190(0) };
    local u195 = { 0 };

    for i = 1, 16 do
        u194[i + 1] = p190(i / 16);
        u195[i + 1] = u195[i] + (u194[i + 1] - u194[i]).Magnitude;
        local _ = i;
    end;

    local u196 = u195[#u195];

    if u196 < 0.05 or p191 <= 0 then
        for _, v in ipairs(p189) do
            v.Transparency = 1;
        end;

        return;
    end;

    local v197 = u196 * (1 - math.clamp(p191, 0, 1));
    local v198 = u196 / #p189;
    local v199 = v198 / v193.Span;

    local function frameAt(p200) -- Line: 575
        -- upvalues: u196 (copy), u195 (copy), u194 (copy)
        local math_clamp_ret = math.clamp(p200, 0, u196);
        local v201 = 1;

        while v201 < 16 and u195[v201 + 1] < math_clamp_ret do
            v201 = v201 + 1;
        end;

        local v202 = u195[v201 + 1] - u195[v201];
        local v203 = v202 > 0 and ((math_clamp_ret - u195[v201]) / v202 or 0) or 0;
        local v204 = u194[v201 + 1] - u194[v201];
        local v205 = v204.Magnitude > 0.001 and v204.Unit or Vector3.new(0, 1, 0);
        local v206 = v205:Cross(Vector3.new(0, 1, 0));

        if v206.Magnitude < 0.01 then
            v206 = v205:Cross(Vector3.new(1, 0, 0));
        end;

        return CFrame.fromMatrix(u194[v201]:Lerp(u194[v201 + 1], v203), v206.Unit, v205);
    end;

    local v207 = {};
    local v208 = {};

    for i, v in ipairs(p189) do
        local v209 = (i - 1) * v198 - v197;

        if v209 + v198 <= 0.02 then
            v.Transparency = 1;
        else
            v.Transparency = v193.Alpha;

            if p192 then
                table.insert(v208, v);
                local v210 = frameAt(v209) * v193.Part;
                table.insert(v207, v210);
            else
                v.CFrame = frameAt(v209) * v193.Part;

                for i2, v2 in ipairs(u174[v] or {}) do
                    local v211 = v193.Bones[i2];

                    if v211 then
                        v2.WorldCFrame = frameAt(v209 + v211.Along * v199) * v211.Offset;
                    end;
                end;
            end;
        end;
    end;

    if #v208 > 0 then
        workspace:BulkMoveTo(v208, v207, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end;

local function chainCurve(u212, u213, p214, p215) -- Line: 620
    local u216 = u212:Lerp(u213, 0.5) + Vector3.new(0, p214, 0) + p215 * p214 * 0.35;

    return function(p217) -- Line: 622
        -- upvalues: u212 (copy), u216 (copy), u213 (copy)
        local v218 = 1 - p217;

        return u212 * v218 * v218 + u216 * 2 * v218 * p217 + u213 * p217 * p217;
    end;
end;

local function makeChain(p219, p220, p221) -- Line: 628
    -- upvalues: FX (copy), chain3dRestOf (copy), chain3dSegment (copy)
    local v222 = (p219 - 0.5) / 4 * 3.141592653589793 * 2 + (math.random() - 0.5) * 0.4;
    local math_cos_ret = math.cos(v222);
    local math_sin_ret = math.sin(v222);
    local v223 = p221:VectorToWorldSpace((Vector3.new(math_cos_ret, 0, math_sin_ret)));
    local v224 = p220.Position + v223 * 3.2;
    local v225 = { p220.Parent };
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v225;
    local v226 = workspace:Raycast(v224 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local v227 = (v226 and v226.Position or v224 - Vector3.new(0, 3, 0)) - Vector3.new(0, 0.2, 0);
    local v228 = v223 * 0.6 + Vector3.new(0, p219 % 2 * 0.9 - 0.2, 0);
    local v229 = p220.CFrame:VectorToObjectSpace(v228);
    local Magnitude = (p220.Position + v228 - v227).Magnitude;
    local v230 = math.ceil(Magnitude / 0.6) + 1;
    local math_clamp_ret = math.clamp(v230, 6, 26);
    local v231 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("ChainLink");
    local v232 = {
        Links = {},
        Anchor = v227,
        Contact = v229
    };
    local v233 = -math.sin(v222);
    local math_cos_ret2 = math.cos(v222);
    v232.Side = p221:VectorToWorldSpace((Vector3.new(v233, 0, math_cos_ret2)));
    v232.Born = 12 + (p219 - 1) * 9;
    local v234 = chain3dRestOf();
    local v235;

    if v234 then
        local math_floor_ret = math.floor(Magnitude / v234.Span + 0.5);
        v235 = math.clamp(math_floor_ret, 1, 10) or 0;
    else
        v235 = 0;
    end;

    if v235 <= 0 then
        for i = 1, math_clamp_ret do
            local v236 = v231 and v231:Clone() or Instance.new("Part");
            v236.Archivable = false;
            v236.Size = Vector3.new(0.52, 0.82, 0.12);
            v236.Anchored = true;
            v236.CanCollide = false;
            v236.CanQuery = false;
            v236.CanTouch = false;
            v236.Transparency = 1;
            v236.CFrame = CFrame.new(v227);
            v236.Parent = workspace.Terrain;
            v232.Links[i] = v236;
            local _ = i;
        end;

        return v232;
    end;

    for i = 1, v235 do
        v232.Links[i] = chain3dSegment();
        local _ = i;
    end;

    v232.Is3D = true;

    return v232;
end;

local function placeChain(p237, p238, p239) -- Line: 662
    -- upvalues: chain3dLay (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local math_clamp_ret = math.clamp((p239 - p237.Born) / 22, 0, 1);
    local v240 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

    if v240 <= 0 then
        return;
    end;

    local u241 = p238.CFrame:PointToWorldSpace(p237.Contact);
    local math_clamp_ret2 = math.clamp((p239 - 150) / 15, 0, 1);
    local v242 = (1.6 * (1 - v240) + 0.55) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * 0.85) + math.sin(p239 * 0.09 + p237.Born) * 0.08;
    local Anchor = p237.Anchor;
    local Side = p237.Side;
    local u243 = Anchor:Lerp(u241, 0.5) + Vector3.new(0, v242, 0) + Side * v242 * 0.35;

    local function v246(p244) -- Line: 622
        -- upvalues: Anchor (copy), u243 (copy), u241 (copy)
        local v245 = 1 - p244;

        return Anchor * v245 * v245 + u243 * 2 * v245 * p244 + u241 * p244 * p244;
    end;

    local v247 = #p237.Links;

    if p237.Is3D then
        chain3dLay(p237.Links, v246, v240);
        v247 = 0;
    end;

    for i, v in ipairs(v247 > 0 and (p237.Links or {}) or {}) do
        local v248 = (i - 1) / (v247 - 1);

        if v248 <= v240 then
            local v249 = v246(v248);
            local v250 = v246((math.min(v248 + 0.02, 1)));
            local v251 = (v250 - v249).Magnitude > 0.001 and ((v250 - v249).Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
            local v252 = v251:Cross(Vector3.new(0, 1, 0));
            v.CFrame = CFrame.fromMatrix(v249, (v252.Magnitude < 0.01 and Vector3.new(1, 0, 0) or v252).Unit, v251) * CFrame.Angles(0, i % 2 * 3.141592653589793 / 2, 0);
            v.Transparency = 0.3;
        else
            v.Transparency = 1;
        end;
    end;

    if v240 >= 1 and not p237.Latched then
        p237.Latched = true;
        local v253 = holder("Hit", u241);
        burst(v253, {
            Burst = 1,
            Shards = 8
        });

        if v253 then
            Debris:AddItem(v253, GameSpeed.Time(1.5));
        end;
    end;
end;

local function snapChain(p254, p255) -- Line: 703
    -- upvalues: TweenService (copy), GameSpeed (copy), Debris (copy)
    for _, v in ipairs(p254.Links) do
        if v.Transparency < 1 then
            local v256 = v.Position - (p255 and p255.Position or v.Position);
            local Vector3_new_ret = Vector3.new(v256.X, 0, v256.Z);
            local v257 = v.CFrame + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0)) * (3 + math.random() * 4);
            local v258 = 1.5 + math.random() * 3;
            local v259 = (v257 + Vector3.new(0, v258, 0)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
            TweenService:Create(v, GameSpeed.TweenInfo(0.45 + math.random() * 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                CFrame = v259
            }):Play();
        end;

        Debris:AddItem(v, GameSpeed.Time(1.2));
    end;
end;

local function comet(u260, u261, u262, u263, u264) -- Line: 717
    -- upvalues: holder (copy), GameSpeed (copy), RunService (copy), Debris (copy)
    local u265 = holder("Comet", u260);

    if not u265 then
        if u264 then
            u264();
        end;

        return;
    end;

    local u266 = u265:FindFirstChildWhichIsA("ParticleEmitter");

    if u266 then
        u266.Rate = 90;
    end;

    local u267 = GameSpeed.Clock();
    local u268 = nil;
    u268 = RunService.Heartbeat:Connect(function() -- Line: 731
        -- upvalues: u261 (copy), GameSpeed (ref), u267 (copy), u262 (copy), u260 (copy), u263 (copy), u265 (copy), u268 (ref), u266 (copy), Debris (ref), u264 (copy)
        local v269 = typeof(u261) == "function" and u261() or u261;
        local v270 = (GameSpeed.Clock() - u267) / u262;
        local math_clamp_ret = math.clamp(v270, 0, 1);
        local v271 = 1 - (1 - math_clamp_ret) ^ 2;
        local v272 = u260:Lerp(v269, v271);
        local v273 = math.sin(v271 * 3.141592653589793) * u263;
        local v274 = v272 + Vector3.new(0, v273, 0);
        u265.WorldPosition = v274;

        if math_clamp_ret >= 1 then
            u268:Disconnect();

            if u266 then
                u266.Rate = 0;
            end;

            Debris:AddItem(u265, GameSpeed.Time(0.6));

            if u264 then
                u264(v274);
            end;
        end;
    end);
end;

local function beamBetween(p275, p276, p277) -- Line: 750
    -- upvalues: FX (copy)
    local v278 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Beams") and FX.SoulLich:FindFirstChild("Kit").Beams:FindFirstChild(p275);

    if not v278 then
        return nil;
    end;

    local v279 = v278:Clone();
    v279.Archivable = false;
    v279.Attachment0 = p276;
    v279.Attachment1 = p277;
    v279.Enabled = true;
    v279.Parent = p276;

    return v279, v278.Width0, v278.Width1;
end;

local function terrainAttachment(p280) -- Line: 764
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p280;

    return Attachment;
end;

local function cracks(p281, p282) -- Line: 773
    -- upvalues: u36 (copy), GameSpeed (copy), TweenService (copy), u39 (copy), u42 (copy), Debris (copy)
    local v283 = {};

    for i = 1, 10 do
        local v284 = (i + math.random() * 0.6) / 10 * 3.141592653589793 * 2;
        local math_cos_ret = math.cos(v284);
        local math_sin_ret = math.sin(v284);
        local v285 = p282:VectorToWorldSpace((Vector3.new(math_cos_ret, 0, math_sin_ret)));
        local Vector3_new_ret = Vector3.new(-v285.Z, 0, v285.X);
        local v286 = p281 + v285 * 1.2;
        local v287 = 4 + math.random(0, 2);
        local v288 = 7 + math.random() * 7;
        local _ = i;

        for i2 = 1, v287 do
            local v289 = v288 / v287;
            local v290 = v286 + v285 * v289 + Vector3_new_ret * (math.random() - 0.5) * v289 * 0.8;
            local Vector3_new_ret2 = Vector3.new(0.42 * (1 - (i2 - 1) / v287) + 0.08, 0.05, (v290 - v286).Magnitude + 0.1);
            local Part = Instance.new("Part");
            Part.Name = "Crack";
            Part.Shape = Enum.PartType.Block;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = u36;
            Part.Size = Vector3_new_ret2;
            Part.Transparency = 1;
            Part.Archivable = false;
            Part.CFrame = CFrame.lookAt((v286 + v290) / 2, v290);
            Part.Parent = workspace.Terrain;
            table.insert(v283, {
                Part = Part,
                Delay = (i2 - 1) * 0.035
            });
            v286 = v290;
            local _ = i2;
        end;
    end;

    for _, v in ipairs(v283) do
        GameSpeed.Delay(v.Delay, function() -- Line: 794
            -- upvalues: v (copy), TweenService (ref), GameSpeed (ref), u39 (ref), u42 (ref)
            v.Part.Transparency = 0;
            TweenService:Create(v.Part, GameSpeed.TweenInfo(0.25), {
                Color = u39
            }):Play();
            GameSpeed.Delay(0.9 + math.random() * 0.4, function() -- Line: 797
                -- upvalues: TweenService (ref), v (ref), GameSpeed (ref), u42 (ref)
                TweenService:Create(v.Part, GameSpeed.TweenInfo(0.8), {
                    Transparency = 1,
                    Color = u42
                }):Play();
            end);
        end);
        Debris:AddItem(v.Part, GameSpeed.Time(2.6));
    end;
end;

local function chunks(p291, p292, p293, p294) -- Line: 806
    -- upvalues: GameSpeed (copy), RunService (copy)
    local v295 = p292 and (p292.Instance and p292.Instance:IsA("BasePart")) and p292.Instance.Color;

    if not v295 then
        local _, v296, v297 = Color3.fromRGB(70, 72, 80):ToHSV();

        if v296 < 0.08 then
            v295 = Color3.fromHSV(0.39, math.min(1, v296 + 0.1), v297);
        else
            v295 = Color3.fromHSV(0.39, math.clamp(v296 * 0.9, 0, 1), v297);
        end;
    end;

    local v298 = p292 and (p292.Material ~= Enum.Material.Air and p292.Material ~= Enum.Material.Water) and p292.Material or Enum.Material.Slate;

    if v298 == Enum.Material.Neon or (v298 == Enum.Material.ForceField or v298 == Enum.Material.Glass) then
        v298 = Enum.Material.Slate;
    end;

    local u299 = {};

    for i = 1, p293 or 18 do
        local v300 = (0.35 + math.random() * 0.85) * (p294 or 1);
        local v301 = v300 * (0.6 + math.random() * 0.6);
        local v302 = v300 * (0.7 + math.random() * 0.5);
        local Vector3_new_ret = Vector3.new(v300, v301, v302);
        local _, v303, v304 = Color3.fromRGB(64, 66, 74):ToHSV();
        local v305;

        if v303 < 0.08 then
            v305 = Color3.fromHSV(0.39, math.min(1, v303 + 0.1), v304);
        else
            v305 = Color3.fromHSV(0.39, math.clamp(v303 * 0.9, 0, 1), v304);
        end;

        local v306 = v295:Lerp(v305, 0.45);
        local _, v307, v308 = Color3.new(0, 0, 0):ToHSV();
        local v309;

        if v307 < 0.08 then
            v309 = Color3.fromHSV(0.39, math.min(1, v307 + 0.1), v308);
        else
            v309 = Color3.fromHSV(0.39, math.clamp(v307 * 0.9, 0, 1), v308);
        end;

        local v310 = v306:Lerp(v309, math.random() * 0.3);
        local Part = Instance.new("Part");
        Part.Name = "Chunk";
        Part.Shape = Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = v298 or Enum.Material.Neon;
        Part.Color = v310;
        Part.Size = Vector3_new_ret;
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.Transparency = 0;
        local v311 = math.random() * 3.141592653589793 * 2;
        local math_cos_ret = math.cos(v311);
        local math_sin_ret = math.sin(v311);
        local Vector3_new_ret2 = Vector3.new(math_cos_ret, 0, math_sin_ret);
        Part.CFrame = CFrame.new(p291 + Vector3_new_ret2 * (0.8 + math.random() * 1.5)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
        Part.Parent = workspace.Terrain;
        local v312 = {
            Part = Part,
            Start = Part.CFrame
        };
        local v313 = Vector3_new_ret2 * (10 + math.random() * 16);
        local v314 = 18 + math.random() * 16;
        v312.Velocity = v313 + Vector3.new(0, v314, 0);
        local v315 = math.random() - 0.5;
        local v316 = math.random() - 0.5;
        local v317 = math.random() - 0.5;
        v312.Spin = Vector3.new(v315, v316, v317) * 14;
        v312.Floor = p291.Y + v300 * 0.3;
        table.insert(u299, v312);
        local _ = i;
    end;

    local u318 = GameSpeed.Clock();
    local u319 = nil;
    u319 = RunService.Heartbeat:Connect(function() -- Line: 825
        -- upvalues: GameSpeed (ref), u318 (copy), u299 (copy), u319 (ref)
        local v320 = GameSpeed.Clock() - u318;

        for _, v in ipairs(u299) do
            if v.Part.Parent then
                local v321 = v.Start.Position + v.Velocity * v320 + Vector3.new(0, -60 * v320 * v320, 0);

                if v321.Y < v.Floor then
                    v321 = Vector3.new(v321.X, v.Floor, v321.Z);
                end;

                local v322 = v.Spin * math.min(v320, 0.9);
                v.Part.CFrame = CFrame.new(v321) * v.Start.Rotation * CFrame.Angles(v322.X, v322.Y, v322.Z);

                if v320 > 1.1 then
                    v.Part.Transparency = math.clamp((v320 - 1.1) / 0.5, 0, 1);
                end;
            end;
        end;

        if v320 > 1.65 then
            u319:Disconnect();

            for _, v in ipairs(u299) do
                v.Part:Destroy();
            end;
        end;
    end);
end;

local function shockDome(p323, p324, p325, p326) -- Line: 849
    -- upvalues: TweenService (copy), GameSpeed (copy), Debris (copy)
    local ForceField = Enum.Material.ForceField;
    local Ball = Enum.PartType.Ball;
    local Part = Instance.new("Part");
    Part.Name = "ShockDome";
    Part.Shape = Ball or Enum.PartType.Block;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = ForceField or Enum.Material.Neon;
    Part.Color = p326;
    Part.Size = Vector3.new(3, 3, 3);
    Part.Transparency = 1;
    Part.Archivable = false;
    Part.CFrame = CFrame.new(p323);
    Part.Transparency = 0;
    Part.Parent = workspace.Terrain;
    TweenService:Create(Part, GameSpeed.TweenInfo(p325, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(p324, p324 * 0.55, p324)
    }):Play();
    Debris:AddItem(Part, GameSpeed.Time(p325 + 0.1));
end;

local function screenFlash(p327, p328, p329) -- Line: 858
    -- upvalues: Players (copy), TweenService (copy), GameSpeed (copy), Debris (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    if not LocalPlayer then
        return;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "GraveScytheFlash";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 60;
    ScreenGui.ResetOnSpawn = false;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p327;
    Frame.BackgroundTransparency = p328;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer;
    TweenService:Create(Frame, GameSpeed.TweenInfo(p329, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
    Debris:AddItem(ScreenGui, GameSpeed.Time(p329 + 0.1));
end;

function v43.GraveScythe(u330, p331, u332) -- Line: 880
    -- upvalues: frameRotation (copy), buildGiant (copy), makeChain (copy), u33 (copy), u36 (copy), Lighting (copy), makeSigil (copy), u39 (copy), holder (copy), beamBetween (copy), GameSpeed (copy), clipClock (copy), RunService (copy), placeChain (copy), burst (copy), Debris (copy), comet (copy), TweenService (copy), screenFlash (copy), snapChain (copy), shockDome (copy), cracks (copy), chunks (copy)
    local u333;

    if p331 then
        u333 = p331:FindFirstChild("HumanoidRootPart") or p331.PrimaryPart;

        if not u333 then
            if p331 then
                u333 = p331:FindFirstChild("Torso") or p331:FindFirstChild("UpperTorso") or (p331:FindFirstChild("HumanoidRootPart") or p331.PrimaryPart);
            else
                u333 = p331;
            end;
        end;
    else
        u333 = p331;
    end;

    local u334;

    if u332 then
        u334 = u332:FindFirstChild("Torso") or u332:FindFirstChild("UpperTorso") or (u332:FindFirstChild("HumanoidRootPart") or u332.PrimaryPart);
    else
        u334 = u332;
    end;

    if not (u333 and u334) then
        return;
    end;

    local Vector3_new_ret = Vector3.new(u334.Position.X, u333.Position.Y, u334.Position.Z);

    if (Vector3_new_ret - u333.Position).Magnitude < 0.1 then
        Vector3_new_ret = u333.Position + u333.CFrame.LookVector;
    end;

    local Rotation = CFrame.lookAt(u333.Position, Vector3_new_ret).Rotation;
    local u335 = CFrame.Angles(0, -0.3141592653589793, 0) * Rotation;
    local Position = u334.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u332, p331 };
    local u336 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local u337 = u336 and u336.Position or Position - Vector3.new(0, 3, 0);
    local v338 = u335 * frameRotation(165);
    local u339 = u337 - Vector3.new(0, 2.8, 0) - v338:VectorToWorldSpace(Vector3.new(-6.64625, 5.625, -11.35275));
    local u340 = Rotation:VectorToWorldSpace(Vector3.new(0, 1.5, -4.5));
    local u341, u342, u343, u344, u345, u346 = buildGiant();
    local v347;

    if p331 then
        v347 = p331:FindFirstChild("Torso") or p331:FindFirstChild("UpperTorso") or (p331:FindFirstChild("HumanoidRootPart") or p331.PrimaryPart);
    else
        v347 = p331;
    end;

    local u348 = v347 or u333;
    local v349 = u330.SoulStatuses and u330.SoulStatuses[u332];
    local v350 = v349 and #v349.Loops or 0;
    local u351 = {};

    for i = 1, math.max(4 - v350, 1) do
        u351[i] = makeChain(v350 + i, u334, Rotation);
        local _ = i;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = u33;
    Highlight.OutlineColor = u36;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
    Highlight.Adornee = u332;
    Highlight.Parent = workspace.Terrain;
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "GraveScytheDark";
    ColorCorrectionEffect.Parent = Lighting;
    local u352, u353 = makeSigil(u337 + Vector3.new(0, 0.07, 0));
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u39;
    PointLight.Range = 20;
    PointLight.Brightness = 0;
    PointLight.Parent = u353[1].Root;
    local u354 = holder("Drain", u337 + Vector3.new(0, 0.3, 0), 2);
    local u355;

    if u354 then
        u355 = u354:FindFirstChildWhichIsA("ParticleEmitter");
    else
        u355 = u354;
    end;

    if u355 then
        u355.Enabled = true;
        u355.Rate = 0;
    end;

    local u356 = holder("Aura", u348.Position, 1.3);
    local u357 = {};

    if u356 then
        for _, child in ipairs(u356:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                u357[child] = child.Rate > 0 and (child.Rate or 20) or 20;
                child.Enabled = true;
                child.Rate = 0;
            end;
        end;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = u337 + Vector3.new(0, 80, 0);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Archivable = false;
    Attachment2.Parent = workspace.Terrain;
    Attachment2.WorldPosition = u337 + Vector3.new(0, 10, 0);
    local u358, u359, u360 = beamBetween("Grave", Attachment, Attachment2);
    local u361, u362, u363 = beamBetween("GraveOuter", Attachment, Attachment2);
    local u364 = {};

    local function once(p365, p366, p367, p368) -- Line: 946
        -- upvalues: u364 (copy)
        if not u364[p365] and p366 <= p367 then
            u364[p365] = true;
            task.spawn(p368);
        end;
    end;

    u330:PlaySound("ChainRattle", u334);
    local u369 = clipClock(p331, "GraveScythe", (GameSpeed.Clock()));
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local u370 = "GraveScytheCam" .. tostring(math.random(1, 1000000));
    local u371 = {
        Bound = false,
        Offset = CFrame.new(),
        Fov = workspace_CurrentCamera.FieldOfView
    };

    local function releaseCamera() -- Line: 960
        -- upvalues: u371 (copy), RunService (ref), u370 (copy), workspace_CurrentCamera (copy)
        if u371.Bound then
            u371.Bound = false;
            RunService:UnbindFromRenderStep(u370);
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * u371.Offset:Inverse();
            workspace_CurrentCamera.FieldOfView = u371.Fov;
            u371.Offset = CFrame.new();
        end;
    end;

    if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
        u371.Bound = true;
        RunService:BindToRenderStep(u370, Enum.RenderPriority.Camera.Value + 3, function() -- Line: 971
            -- upvalues: u369 (copy), u371 (copy), RunService (ref), u370 (copy), workspace_CurrentCamera (copy), u337 (copy)
            local v372 = u369();

            if v372 > 217 then
                if u371.Bound then
                    u371.Bound = false;
                    RunService:UnbindFromRenderStep(u370);
                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * u371.Offset:Inverse();
                    workspace_CurrentCamera.FieldOfView = u371.Fov;
                    u371.Offset = CFrame.new();
                end;

                return;
            end;

            local math_clamp_ret = math.clamp((v372 - 85) / 40, 0, 1);
            local math_clamp_ret2 = math.clamp((v372 - 172) / 43, 0, 1);
            local v373 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            local v374 = workspace_CurrentCamera.CFrame * u371.Offset:Inverse();

            if not u371.Target and v373 > 0 then
                local v375 = v374.Position - v374.LookVector * 10 + Vector3.new(0, 2, 0);
                u371.Target = v374:Inverse() * CFrame.lookAt(v375, u337 + Vector3.new(0, 13, 0));
            end;

            local v376 = u371.Target and CFrame.new():Lerp(u371.Target, v373) or CFrame.new();
            workspace_CurrentCamera.CFrame = v374 * v376;
            u371.Offset = v376;
            workspace_CurrentCamera.FieldOfView = u371.Fov + 12 * v373;
        end);
    end;

    local u377 = nil;

    local function cleanup() -- Line: 991
        -- upvalues: u377 (ref), u371 (copy), RunService (ref), u370 (copy), workspace_CurrentCamera (copy), u341 (copy), Highlight (copy), ColorCorrectionEffect (copy), u352 (copy), Attachment (copy), Attachment2 (copy), u354 (copy), u356 (copy), u351 (copy)
        u377:Disconnect();

        if u371.Bound then
            u371.Bound = false;
            RunService:UnbindFromRenderStep(u370);
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * u371.Offset:Inverse();
            workspace_CurrentCamera.FieldOfView = u371.Fov;
            u371.Offset = CFrame.new();
        end;

        u341:Destroy();
        Highlight:Destroy();
        ColorCorrectionEffect:Destroy();
        u352:Destroy();
        Attachment:Destroy();
        Attachment2:Destroy();

        for _, v in ipairs({ u354, u356 }) do
            if v then
                v:Destroy();
            end;
        end;

        for _, v in ipairs(u351) do
            if not v.Snapped then
                for _, v2 in ipairs(v.Links) do
                    v2:Destroy();
                end;
            end;
        end;
    end;

    local function bladePoint(p378, p379) -- Line: 1013
        return p378 * ((Vector3.new(-1.1725, 3.8822, -2.5379) * (1 - p379) + Vector3.new(-2.6585, 2.25, -4.5411) * p379) * 2.5);
    end;

    local u380 = nil;
    u377 = RunService.Heartbeat:Connect(function() -- Line: 1017
        -- upvalues: u380 (ref), cleanup (copy)
        local success, result = pcall(u380);

        if not success then
            warn("[GraveUnionFX] GraveScythe", result);
            cleanup();
        end;
    end);

    u380 = function() -- Line: 1024
        -- upvalues: u369 (copy), u334 (copy), cleanup (copy), u351 (copy), placeChain (ref), ColorCorrectionEffect (copy), u353 (copy), PointLight (copy), u355 (copy), u356 (copy), u357 (copy), u348 (copy), u340 (copy), u335 (copy), frameRotation (ref), u339 (copy), u341 (copy), u342 (copy), u343 (copy), u344 (copy), u345 (copy), Attachment2 (copy), u358 (copy), u359 (copy), u360 (copy), u361 (copy), u362 (copy), u363 (copy), u330 (copy), u346 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), u337 (copy), comet (ref), u364 (copy), TweenService (ref), screenFlash (ref), snapChain (ref), u332 (copy), u333 (copy), shockDome (ref), u36 (ref), u39 (ref), cracks (ref), Rotation (copy), chunks (ref), u336 (copy), beamBetween (ref), Highlight (copy)
        local v381 = u369();

        if not u334.Parent or v381 > 290 then
            cleanup();

            return;
        end;

        if v381 < 165 then
            for _, v in ipairs(u351) do
                placeChain(v, u334, v381);
            end;
        end;

        local math_clamp_ret = math.clamp((v381 - 8) / 92, 0, 1);
        local math_clamp_ret2 = math.clamp((v381 - 182) / 44, 0, 1);
        local v382 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
        local v383 = v381 >= 165 and (math.max(0, 1 - (v381 - 165) / 10) or 0) or 0;
        ColorCorrectionEffect.Brightness = -0.05 * v382 + 0.1 * v383;
        ColorCorrectionEffect.Contrast = 0.08 * v382 + 0.1 * v383;
        ColorCorrectionEffect.Saturation = -0.35 * v382;
        local Color3_new_ret = Color3.new(1, 1, 1);
        local _, v384, v385 = Color3.fromRGB(196, 214, 255):ToHSV();
        local v386;

        if v384 < 0.08 then
            v386 = Color3.fromHSV(0.39, math.min(1, v384 + 0.1), v385);
        else
            v386 = Color3.fromHSV(0.39, math.clamp(v384 * 0.9, 0, 1), v385);
        end;

        ColorCorrectionEffect.TintColor = Color3_new_ret:Lerp(v386, v382);
        local math_clamp_ret3 = math.clamp((v381 - 14) / 56, 0, 1);
        local v387 = math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
        local math_clamp_ret4 = math.clamp((v381 - 150) / 15, 0, 1);
        local v388 = math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4);
        local v389;

        if v381 >= 165 then
            local math_clamp_ret5 = math.clamp((v381 - 165 - 4) / 32, 0, 1);
            v389 = math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5) or 0;
        else
            v389 = 0;
        end;

        local v390 = math.sin(v381 * 0.18) * 0.08;

        for _, v in ipairs(u353) do
            v.Root.CFrame = CFrame.new(v.Root.Position) * CFrame.Angles(0, v381 / 60 * v.Spin * (1 + v388 * 2.5), 0);

            for _, v2 in ipairs(v.Parts) do
                local v391 = 1 - (v2.Order < v387 * 1.0001 and 1 or 0) * (1 - math.clamp(v2.Base - v388 * 0.35 + v390, 0, 1)) * (1 - v389);

                if math.abs(v391 - v2.Shown) > 0.01 then
                    v2.Shown = v391;
                    v2.Part.Transparency = v391;
                end;
            end;
        end;

        PointLight.Brightness = (1.5 + v388 * 4) * v387 * (1 - v389);

        if u355 then
            u355.Rate = 40 * v387 * (1 - v388);
        end;

        if u356 then
            local math_clamp_ret5 = math.clamp((v381 - 20) / 40, 0, 1);
            local math_clamp_ret6 = math.clamp((v381 - 161) / 10, 0, 1);
            local v392 = math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - 2 * math_clamp_ret6));

            for i, v in pairs(u357) do
                i.Rate = v * v392;
            end;

            u356.WorldPosition = u348.Position;
        end;

        local math_clamp_ret5 = math.clamp((v381 - 110) / 25, 0, 1);
        local math_clamp_ret6 = math.clamp((v381 - 188) / 17, 0, 1);
        local v393 = math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - 2 * math_clamp_ret6));
        local v394;

        if v381 > 165 then
            local math_clamp_ret7 = math.clamp((v381 - 165) / 23, 0, 1);
            v394 = 1.4 * (math_clamp_ret7 * math_clamp_ret7 * (3 - 2 * math_clamp_ret7)) or 0;
        else
            v394 = 0;
        end;

        local math_clamp_ret7 = math.clamp((v381 - 188) / 17, 0, 1);
        local math_clamp_ret8 = math.clamp((v381 - 150) / 15, 0, 1);
        local v395 = u335 * frameRotation(v381);
        local u396 = CFrame.new(u339 + u340 * (1 - math_clamp_ret8 * math_clamp_ret8 * (3 - 2 * math_clamp_ret8)) - Vector3.new(0, v394 + 2 * (math_clamp_ret7 * math_clamp_ret7 * (3 - 2 * math_clamp_ret7)), 0)) * v395;

        if u341.Parent then
            for _, v in ipairs(u342) do
                v.Part.CFrame = u396 * CFrame.new(v.Local.Position * 2.5) * v.Local.Rotation;
                v.Part.Transparency = 1 - (1 - v.Transparency) * v393;
            end;

            u343.Brightness = (3 + 5 * v388 * (1 - v389)) * v393;
            local math_clamp_ret9 = math.clamp((v381 - 127) / 12, 0, 1);
            local math_clamp_ret10 = math.clamp((v381 - 188) / 10, 0, 1);
            local v397 = math_clamp_ret9 * math_clamp_ret9 * (3 - 2 * math_clamp_ret9) * (1 - math_clamp_ret10 * math_clamp_ret10 * (3 - 2 * math_clamp_ret10));

            for _, v in ipairs(u344) do
                v.Emitter.Rate = v.Rate * v397;
            end;

            local v398;

            if v381 >= 148 then
                v398 = v381 <= 166;
            else
                v398 = false;
            end;

            u345.Enabled = v398;
        end;

        if v381 > 207 and u341.Parent then
            u341:Destroy();
        end;

        local math_clamp_ret9 = math.clamp((v381 - 98) / 14, 0, 1);
        local math_clamp_ret10 = math.clamp((v381 - 130) / 16, 0, 1);
        local v399 = math_clamp_ret9 * math_clamp_ret9 * (3 - 2 * math_clamp_ret9) * (1 - math_clamp_ret10 * math_clamp_ret10 * (3 - 2 * math_clamp_ret10));
        Attachment2.WorldPosition = u396 * Vector3.new(-4.0457497, 8.48135, -7.84715);

        if u358 then
            u358.Width0 = u359 * 1.4 * v399;
            u358.Width1 = u360 * 2.2 * v399;
            u358.Enabled = v399 > 0.01;
        end;

        if u361 then
            u361.Width0 = u362 * 2 * v399;
            u361.Width1 = u363 * 3.2 * v399;
            u361.Enabled = v399 > 0.01;
        end;

        local function v407() -- Line: 1104
            -- upvalues: u330 (ref), u346 (ref), holder (ref), Attachment2 (ref), burst (ref), Debris (ref), GameSpeed (ref), u341 (ref), u337 (ref), comet (ref), u369 (ref), u339 (ref), u340 (ref), u335 (ref), frameRotation (ref)
            u330:PlaySound("StolenSoulForm", u346);
            u330:PlaySound("SoulwardenRise", u346);
            local v400 = holder("Gather", Attachment2.WorldPosition, 2.5);

            if v400 then
                v400.Parent = workspace;
                burst(v400, {
                    Halo = 3,
                    Core = 2,
                    Motes = 40
                });
                Debris:AddItem(v400, GameSpeed.Time(1.5));
            end;

            for i = 1, 60 do
                GameSpeed.Delay((i - 1) / 60 * 0.5, function() -- Line: 1114
                    -- upvalues: u341 (ref), u337 (ref), comet (ref), u369 (ref), u339 (ref), u340 (ref), u335 (ref), frameRotation (ref)
                    if not u341.Parent then
                        return;
                    end;

                    local math_random_ret = math.random();
                    local v401 = math.random() * 3.141592653589793 * 2;
                    local v402 = 10 + math.random() * 8;
                    local v403 = math.cos(v401) * v402;
                    local v404 = 1 + math.random() * 12;
                    local v405 = math.sin(v401) * v402;
                    comet(u337 + Vector3.new(v403, v404, v405), function() -- Line: 1122
                        -- upvalues: u369 (ref), u339 (ref), u340 (ref), u335 (ref), frameRotation (ref), math_random_ret (copy)
                        local v406 = u369();
                        local CFrame_new = CFrame.new;
                        local math_clamp_ret11 = math.clamp((v406 - 150) / 15, 0, 1);

                        return CFrame_new(u339 + u340 * (1 - math_clamp_ret11 * math_clamp_ret11 * (3 - 2 * math_clamp_ret11))) * u335 * frameRotation(v406) * ((Vector3.new(-1.1725, 3.8822, -2.5379) * (1 - math_random_ret) + Vector3.new(-2.6585, 2.25, -4.5411) * math_random_ret) * 2.5);
                    end, 0.45 + math.random() * 0.35, 2.5);
                end);
                local _ = i;
            end;
        end;

        if not u364.Wisps and v381 >= 100 then
            u364.Wisps = true;
            task.spawn(v407);
        end;

        local function v409() -- Line: 1129
            -- upvalues: holder (ref), u396 (copy), burst (ref), Debris (ref), GameSpeed (ref)
            local v408 = holder("Charge", u396 * Vector3.new(-4.41725, 8.0733, -8.34795), 3);
            burst(v408, {
                Glow = 2,
                Core = 2,
                Tongues = 20
            });

            if v408 then
                Debris:AddItem(v408, GameSpeed.Time(1));
            end;
        end;

        if not u364.Formed and v381 >= 135 then
            u364.Formed = true;
            task.spawn(v409);
        end;

        if v381 >= 150 and (v381 < 165 and u341.Parent) then
            local math_floor_ret = math.floor((v381 - 150) / 2);

            if not u364["Ghost" .. math_floor_ret] then
                u364["Ghost" .. math_floor_ret] = true;

                for _, v in ipairs(u342) do
                    if v.Transparency < 1 then
                        v.Part.Archivable = true;
                        local v410 = v.Part:Clone();
                        v.Part.Archivable = false;
                        v410.Archivable = false;

                        for _, child in ipairs(v410:GetChildren()) do
                            child:Destroy();
                        end;

                        v410.Material = Enum.Material.Neon;
                        local _, v411, v412 = Color3.fromRGB(82, 124, 174):ToHSV();
                        local v413;

                        if v411 < 0.08 then
                            v413 = Color3.fromHSV(0.39, math.min(1, v411 + 0.1), v412);
                        else
                            v413 = Color3.fromHSV(0.39, math.clamp(v411 * 0.9, 0, 1), v412);
                        end;

                        v410.Color = v413;
                        v410.Transparency = 0.7;
                        v410.Parent = workspace.Terrain;
                        TweenService:Create(v410, GameSpeed.TweenInfo(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        Debris:AddItem(v410, GameSpeed.Time(0.35));
                    end;
                end;
            end;
        end;

        local function v414() -- Line: 1160
            -- upvalues: u330 (ref), u346 (ref), u334 (ref)
            u330:PlaySoundOnBeat("ReaperHarvest", u346, 0.21666666666666667);
            u330:PlaySound("CondemnChains", u334);
        end;

        if not u364.Swing and v381 >= 152 then
            u364.Swing = true;
            task.spawn(v414);
        end;

        local function v415() -- Line: 1164
            -- upvalues: u330 (ref), u348 (ref)
            u330:PlaySound("KnellToll", u348);
        end;

        if not u364.Toll and v381 >= 8 then
            u364.Toll = true;
            task.spawn(v415);
        end;

        local function v433() -- Line: 1167
            -- upvalues: u330 (ref), u334 (ref), screenFlash (ref), u351 (ref), snapChain (ref), u332 (ref), holder (ref), u337 (ref), burst (ref), u333 (ref), Debris (ref), GameSpeed (ref), shockDome (ref), u36 (ref), u39 (ref), cracks (ref), Rotation (ref), chunks (ref), u336 (ref), beamBetween (ref), TweenService (ref), Highlight (ref)
            u330:PlaySound("OssScytheHit", u334);
            u330:PlaySound("ColossusSlam", u334);
            u330:PlaySound("StormThunder", u334);
            u330:PlaySound("ChainSnap", u334);
            u330:CameraShake(1.7, 0.7);
            local _, v416, v417 = Color3.fromRGB(210, 235, 255):ToHSV();
            local v418;

            if v416 < 0.08 then
                v418 = Color3.fromHSV(0.39, math.min(1, v416 + 0.1), v417);
            else
                v418 = Color3.fromHSV(0.39, math.clamp(v416 * 0.9, 0, 1), v417);
            end;

            screenFlash(v418, 0.6, 0.35);

            for _, v in ipairs(u351) do
                v.Snapped = true;
                snapChain(v, u334);
            end;

            if u330.SoulStatusRelease then
                u330:SoulStatusRelease(u332);
            end;

            local v419 = holder("Ground", u337 + Vector3.new(0, 0.15, 0), 2.2);
            burst(v419, {
                Ring = 3,
                Tongues = 30,
                Sparks = 40,
                Column = 8
            });
            local v420 = holder("Bolt", u337 + Vector3.new(0, 1.2, 0), 1.8);
            burst(v420, {
                Blast = 2,
                Shock = 2,
                Burst = 3,
                Flash = 1,
                Shards = 40,
                Smoke = 10,
                Burn = 14
            });
            local v421 = holder("Hit", u334.Position + (u333.Position - u334.Position).Unit * 1, 1.5);
            burst(v421, {
                Slash = 1,
                Burst = 2,
                Shards = 22,
                Smoke = 6
            });
            local v422 = holder("Echo", u334.Position, 2);
            burst(v422, {
                Flare = 2,
                Slash = 1
            });
            local v423 = holder("Wither", u337 + Vector3.new(0, 0.5, 0), 1.6);
            burst(v423, {
                Ash = 36
            });

            for _, v in ipairs({
                v419,
                v420,
                v421,
                v422,
                v423
            }) do
                if v then
                    Debris:AddItem(v, GameSpeed.Time(3));
                end;
            end;

            shockDome(u337, 34, 0.6, u36);
            GameSpeed.Delay(0.08, function() -- Line: 1197
                -- upvalues: shockDome (ref), u337 (ref), u39 (ref)
                shockDome(u337, 22, 0.45, u39);
            end);
            cracks(u337 + Vector3.new(0, 0.06, 0), Rotation);
            chunks(u337 + Vector3.new(0, 0.2, 0), u336);
            local Attachment3 = Instance.new("Attachment");
            Attachment3.Archivable = false;
            Attachment3.Parent = workspace.Terrain;
            Attachment3.WorldPosition = u337;
            local Attachment4 = Instance.new("Attachment");
            Attachment4.Archivable = false;
            Attachment4.Parent = workspace.Terrain;
            Attachment4.WorldPosition = u337 + Vector3.new(0, 55, 0);
            local v424, v425, v426 = beamBetween("Grave", Attachment3, Attachment4);
            local v427, v428, v429 = beamBetween("GraveOuter", Attachment3, Attachment4);
            local PointLight2 = Instance.new("PointLight");
            PointLight2.Color = u36;
            PointLight2.Range = 45;
            PointLight2.Brightness = 9;
            PointLight2.Parent = Attachment3;

            for _, v in ipairs({
                {
                    v424,
                    v425,
                    v426,
                    5
                },
                {
                    v427,
                    v428,
                    v429,
                    7
                }
            }) do
                if v[1] then
                    local v430 = v[1];
                    local v431 = v[3] * v[4] * 0.4;
                    v[1].Width0 = v[2] * v[4];
                    v430.Width1 = v431;
                    TweenService:Create(v[1], GameSpeed.TweenInfo(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Width0 = 0,
                        Width1 = 0
                    }):Play();
                end;
            end;

            TweenService:Create(PointLight2, GameSpeed.TweenInfo(0.9), {
                Brightness = 0
            }):Play();
            Debris:AddItem(Attachment3, GameSpeed.Time(1));
            Debris:AddItem(Attachment4, GameSpeed.Time(1));
            Highlight.FillTransparency = 0.2;
            Highlight.OutlineTransparency = 0;
            TweenService:Create(Highlight, GameSpeed.TweenInfo(0.7), {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
            local v432 = holder("Ground", u337 + Vector3.new(0, 0.2, 0), 4.5);
            burst(v432, {
                Ring = 2
            });

            if v432 then
                Debris:AddItem(v432, GameSpeed.Time(2));
            end;
        end;

        if not u364.Slam and v381 >= 165 then
            u364.Slam = true;
            task.spawn(v433);
        end;

        local function v434() -- Line: 1230
            -- upvalues: u330 (ref), u334 (ref)
            u330:PlaySound("OreCrumble", u334);
        end;

        if not u364.Rumble and v381 >= 169 then
            u364.Rumble = true;
            task.spawn(v434);
        end;

        local function v439() -- Line: 1233
            -- upvalues: u330 (ref), u334 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), comet (ref), u348 (ref)
            u330:PlaySound("BarrowSoulRip", u334);
            local v435 = holder("Body", u334.Position, 1.6);
            burst(v435, {
                Flare = 1,
                FireCore = 6,
                Sparks = 20
            });

            if v435 then
                Debris:AddItem(v435, GameSpeed.Time(2));
            end;

            comet(u334.Position + Vector3.new(0, 1, 0), function() -- Line: 1240
                -- upvalues: u348 (ref)
                return u348.Position;
            end, 0.6, 4, function(p436) -- Line: 1240
                -- upvalues: u330 (ref), u348 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
                u330:PlaySound("StolenSoulReturn", u348);
                local v437 = holder("Drain", u348.Position, 1.4);
                burst(v437, {
                    Motes = 26
                });
                local v438 = holder("Echo", u348.Position, 1.4);
                burst(v438, {
                    Flare = 1
                });

                for _, v in ipairs({ v437, v438 }) do
                    if v then
                        Debris:AddItem(v, GameSpeed.Time(2));
                    end;
                end;
            end);
        end;

        if not u364.Rip and v381 >= 171 then
            u364.Rip = true;
            task.spawn(v439);
        end;

        local function v444() -- Line: 1253
            -- upvalues: u341 (ref), u330 (ref), u346 (ref), u396 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), comet (ref), u348 (ref)
            if not u341.Parent then
                return;
            end;

            u330:PlaySound("SoulDissolve", u346);

            for i = 0, 6 do
                local v440 = i / 6;
                local v441 = u396 * ((Vector3.new(-1.1725, 3.8822, -2.5379) * (1 - v440) + Vector3.new(-2.6585, 2.25, -4.5411) * v440) * 2.5);
                local v442 = holder("Body", v441, 1.5);
                burst(v442, {
                    Unravel = 12,
                    Sparks = 8
                });

                if v442 then
                    Debris:AddItem(v442, GameSpeed.Time(2));
                end;

                local v443;

                if i % 2 == 0 then
                    comet(v441, function() -- Line: 1267
                        -- upvalues: u348 (ref)
                        return u348.Position;
                    end, v440 * 0.3 + 0.7, 2.5);
                    v443 = i;
                else
                    v443 = i;
                end;
            end;
        end;

        if not u364.Unravel and v381 >= 188 then
            u364.Unravel = true;
            task.spawn(v444);
        end;
    end;
end;

function v43.ReaperReap(u445, u446, p447) -- Line: 1280
    -- upvalues: LT (copy), clipClock (copy), GameSpeed (copy), RunService (copy), holder (copy), burst (copy), Debris (copy)
    local u448;

    if u446 then
        u448 = u446:FindFirstChild("HumanoidRootPart") or u446.PrimaryPart;

        if not u448 then
            if u446 then
                u448 = u446:FindFirstChild("Torso") or u446:FindFirstChild("UpperTorso") or (u446:FindFirstChild("HumanoidRootPart") or u446.PrimaryPart);
            else
                u448 = u446;
            end;
        end;
    else
        u448 = u446;
    end;

    local v449;

    if u446 then
        v449 = u446:FindFirstChild("RightGrip");
    else
        v449 = u446;
    end;

    if not u448 then
        return;
    end;

    local u450 = typeof(p447) == "Instance" and { p447 } or p447 or {};
    local Torso = u446:FindFirstChild("Torso");
    local u451 = Torso and Torso.Size.Y / 2 or 1;
    local u452, u453;

    if v449 then
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new(0.035, 4.2, -0.874) * u451;
        Attachment.Parent = v449;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Position = Vector3.new(-1.9841, 3.1108, -3.621) * u451;
        Attachment2.Parent = v449;
        u452 = Instance.new("Trail");
        u452.Attachment0 = Attachment;
        u452.Attachment1 = Attachment2;
        local ColorSequence_new = ColorSequence.new;
        local _, v454, v455 = Color3.fromRGB(150, 212, 255):ToHSV();
        local v456;

        if v454 < 0.08 then
            v456 = Color3.fromHSV(0.39, math.min(1, v454 + 0.1), v455);
        else
            v456 = Color3.fromHSV(0.39, math.clamp(v454 * 0.9, 0, 1), v455);
        end;

        u452.Color = ColorSequence_new(v456, LT(Color3.fromRGB(82, 124, 174)));
        u452.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.6, 0.7), NumberSequenceKeypoint.new(1, 1) });
        u452.LightEmission = 1;
        u452.Lifetime = 0.22;
        u452.FaceCamera = false;
        u452.Enabled = false;
        u452.Parent = v449;
        u453 = { Attachment, Attachment2, u452 };
    else
        u453 = {};
        u452 = nil;
    end;

    local u457 = clipClock(u446, "Reap");
    local u458 = {};
    local u459 = nil;
    local u460 = GameSpeed.Clock();
    local u461 = "ReaperReap";

    local function v468(p462, p463, p464) -- Line: 242
        -- upvalues: u458 (copy), u459 (ref), RunService (ref), u457 (copy), u461 (copy), GameSpeed (ref), u460 (copy)
        table.insert(u458, {
            Frame = p462,
            Fn = p464 or p463
        });
        table.sort(u458, function(p465, p466) -- Line: 244
            return p465.Frame < p466.Frame;
        end);

        if not u459 then
            u459 = RunService.Heartbeat:Connect(function() -- Line: 246
                -- upvalues: u457 (ref), u458 (ref), u461 (ref), GameSpeed (ref), u460 (ref), u459 (ref)
                local v467 = u457();

                while u458[1] and u458[1].Frame <= v467 do
                    local table_remove_ret = table.remove(u458, 1);
                    task.spawn(function() -- Line: 250
                        -- upvalues: table_remove_ret (copy), u461 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u461, result);
                        end;
                    end);
                end;

                if not u458[1] or GameSpeed.Clock() - u460 > 15 then
                    u459:Disconnect();
                end;
            end);
        end;
    end;

    v468(32, function() -- Line: 1314
        -- upvalues: u452 (ref), u445 (copy), u448 (copy)
        if u452 then
            u452.Enabled = true;
        end;

        u445:PlaySoundOnBeat("ReaperReapSwing", u448, 0.13333333333333333);
    end);
    v468(40, function() -- Line: 1320
        -- upvalues: u448 (copy), u451 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        local LookVector = u448.CFrame.LookVector;
        local v469 = holder("Echo", u448.Position + Vector3.new(LookVector.X, 0, LookVector.Z).Unit * 4 * u451, 1.6 * u451);
        burst(v469, {
            Slash = 2,
            Flare = 1
        });

        if v469 then
            Debris:AddItem(v469, GameSpeed.Time(1.5));
        end;
    end);
    v468(45, function() -- Line: 1329
        -- upvalues: u445 (copy), u448 (copy), u446 (copy), holder (ref), u451 (copy), burst (ref), Debris (ref), GameSpeed (ref), u450 (ref)
        u445:PlaySound("OssScytheHit", u448);
        u445:CameraShake(0.35, 0.2);
        local Position = u448.Position;
        local v470 = { u446 };
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v470;
        local v471 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
        local LookVector = u448.CFrame.LookVector;
        local v472 = holder("Ground", (v471 and v471.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(LookVector.X, 0, LookVector.Z).Unit * 2.5 * u451 + Vector3.new(0, 0.15, 0), 1.2);
        burst(v472, {
            Ring = 1,
            Tongues = 10,
            Sparks = 12
        });

        if v472 then
            Debris:AddItem(v472, GameSpeed.Time(2));
        end;

        local v473 = {};

        for _, v in ipairs(u450) do
            local v474;

            if v then
                v474 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
            else
                v474 = v;
            end;

            if v474 then
                table.insert(v473, {
                    Body = v474,
                    Distance = (v474.Position - u448.Position).Magnitude
                });
            end;
        end;

        table.sort(v473, function(p475, p476) -- Line: 1347
            return p475.Distance < p476.Distance;
        end);

        for i, v in ipairs(v473) do
            GameSpeed.Delay((i - 1) * 0.05, function() -- Line: 1349
                -- upvalues: v (copy), u448 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
                if not v.Body.Parent then
                    return;
                end;

                local v477 = u448.Position - v.Body.Position;
                local Vector3_new_ret = Vector3.new(v477.X, 0, v477.Z);
                local v478 = holder("Hit", v.Body.Position + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 0.8);
                burst(v478, {
                    Slash = 1,
                    Burst = 1,
                    Shards = 12,
                    Smoke = 3
                });
                local v479 = holder("Echo", v.Body.Position);
                burst(v479, {
                    Slash = 1
                });

                for _, v2 in ipairs({ v478, v479 }) do
                    if v2 then
                        Debris:AddItem(v2, GameSpeed.Time(1.5));
                    end;
                end;
            end);
        end;
    end);
    v468(49, function() -- Line: 1368
        -- upvalues: u452 (ref), u453 (ref), Debris (ref), GameSpeed (ref)
        if u452 then
            u452.Enabled = false;
        end;

        for _, v in ipairs(u453) do
            Debris:AddItem(v, GameSpeed.Time(0.5));
        end;
    end);
end;

local function gripScale(p480) -- Line: 1389
    if p480 then
        p480 = p480:FindFirstChild("Torso");
    end;

    return p480 and p480.Size.Y / 2 or 1;
end;

local function soulTrail(p481, p482, p483, p484) -- Line: 1394
    -- upvalues: LT (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Position = p482 * p484;
    Attachment.Parent = p481;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = p483 * p484;
    Attachment2.Parent = p481;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    local ColorSequence_new = ColorSequence.new;
    local _, v485, v486 = Color3.fromRGB(150, 212, 255):ToHSV();
    local v487;

    if v485 < 0.08 then
        v487 = Color3.fromHSV(0.39, math.min(1, v485 + 0.1), v486);
    else
        v487 = Color3.fromHSV(0.39, math.clamp(v485 * 0.9, 0, 1), v486);
    end;

    Trail.Color = ColorSequence_new(v487, LT(Color3.fromRGB(82, 124, 174)));
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.6, 0.7), NumberSequenceKeypoint.new(1, 1) });
    Trail.LightEmission = 1;
    Trail.Lifetime = 0.24;
    Trail.FaceCamera = false;
    Trail.Enabled = false;
    Trail.Parent = p481;

    return Trail, { Attachment, Attachment2, Trail };
end;

local function flat(p488) -- Line: 1414
    local Vector3_new_ret = Vector3.new(p488.X, 0, p488.Z);

    return Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);
end;

local u489 = { 0.35, 0.65, 0.95 };

local function playingTrack(p490, p491) -- Line: 1428
    local v492;

    if p490 then
        v492 = p490:FindFirstChild("Animations");
    else
        v492 = p490;
    end;

    if v492 then
        v492 = v492:FindFirstChild(p491);
    end;

    if p490 then
        p490 = p490:FindFirstChildOfClass("Humanoid");
    end;

    if p490 then
        p490 = p490:FindFirstChildOfClass("Animator");
    end;

    if not (v492 and p490) then
        return nil;
    end;

    for _, v in ipairs(p490:GetPlayingAnimationTracks()) do
        if v.Animation and v.Animation.AnimationId == v492.AnimationId then
            return v;
        end;
    end;
end;

local function gouge(p493, p494, p495, p496) -- Line: 1443
    -- upvalues: u36 (copy), TweenService (copy), GameSpeed (copy), u39 (copy), u42 (copy), Debris (copy)
    local Vector3_new_ret = Vector3.new(-p494.Z, 0, p494.X);

    for i = 1, 4 do
        local v497 = p493 + p494 * (p495 / 4) + Vector3_new_ret * (math.random() - 0.5) * 0.5;
        local Vector3_new_ret2 = Vector3.new((0.6 - i * 0.1) * p496 / 1.9, 0.05, (v497 - p493).Magnitude + 0.1);
        local Part = Instance.new("Part");
        Part.Name = "Crack";
        Part.Shape = Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = u36;
        Part.Size = Vector3_new_ret2;
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.CFrame = CFrame.lookAt((p493 + v497) / 2, v497);
        Part.Transparency = 0.05;
        Part.Parent = workspace.Terrain;
        TweenService:Create(Part, GameSpeed.TweenInfo(0.25), {
            Color = u39
        }):Play();
        GameSpeed.Delay(0.55, function() -- Line: 1455
            -- upvalues: TweenService (ref), Part (copy), GameSpeed (ref), u42 (ref)
            TweenService:Create(Part, GameSpeed.TweenInfo(0.7), {
                Transparency = 1,
                Color = u42
            }):Play();
        end);
        Debris:AddItem(Part, GameSpeed.Time(1.5));
        p493 = v497;
        local _ = i;
    end;
end;

function v43.ColossusCleave(u498, u499, u500, p501) -- Line: 1463
    -- upvalues: clipClock (copy), GameSpeed (copy), RunService (copy), LT (copy), FX (copy), u489 (copy), scaleEmitters (copy), holder (copy), burst (copy), Debris (copy), playingTrack (copy), gouge (copy), chunks (copy)
    local u502;

    if u499 then
        u502 = u499:FindFirstChild("HumanoidRootPart") or u499.PrimaryPart;

        if not u502 then
            if u499 then
                u502 = u499:FindFirstChild("Torso") or u499:FindFirstChild("UpperTorso") or (u499:FindFirstChild("HumanoidRootPart") or u499.PrimaryPart);
            else
                u502 = u499;
            end;
        end;
    else
        u502 = u499;
    end;

    local u503;

    if u500 then
        u503 = u500:FindFirstChild("Torso") or u500:FindFirstChild("UpperTorso") or (u500:FindFirstChild("HumanoidRootPart") or u500.PrimaryPart);
    else
        u503 = u500;
    end;

    if not (u502 and u503) then
        return;
    end;

    local v504 = typeof(p501) == "Instance" and { p501 } or p501 or {};
    local v505;

    if u499 then
        v505 = u499:FindFirstChild("Torso");
    else
        v505 = u499;
    end;

    local u506 = v505 and v505.Size.Y / 2 or 1;
    local u507 = clipClock(u499, "GraveCleave");
    local u508 = {};
    local u509 = nil;
    local u510 = GameSpeed.Clock();
    local u511 = "ColossusCleave";

    local function v518(p512, p513, p514) -- Line: 242
        -- upvalues: u508 (copy), u509 (ref), RunService (ref), u507 (copy), u511 (copy), GameSpeed (ref), u510 (copy)
        table.insert(u508, {
            Frame = p512,
            Fn = p514 or p513
        });
        table.sort(u508, function(p515, p516) -- Line: 244
            return p515.Frame < p516.Frame;
        end);

        if not u509 then
            u509 = RunService.Heartbeat:Connect(function() -- Line: 246
                -- upvalues: u507 (ref), u508 (ref), u511 (ref), GameSpeed (ref), u510 (ref), u509 (ref)
                local v517 = u507();

                while u508[1] and u508[1].Frame <= v517 do
                    local table_remove_ret = table.remove(u508, 1);
                    task.spawn(function() -- Line: 250
                        -- upvalues: table_remove_ret (copy), u511 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u511, result);
                        end;
                    end);
                end;

                if not u508[1] or GameSpeed.Clock() - u510 > 15 then
                    u509:Disconnect();
                end;
            end);
        end;
    end;

    local RightGrip = u499:FindFirstChild("RightGrip");

    if not RightGrip then
        return;
    end;

    local u519 = {};
    local u520 = {};

    local function bladeLocal(p521) -- Line: 1480
        return (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), p521);
    end;

    local function bladeWorld(p522) -- Line: 1483
        -- upvalues: RightGrip (copy), u506 (copy)
        return RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), p522) * u506);
    end;

    local function _(p523) -- Line: 1486
        -- upvalues: u506 (copy), RightGrip (copy), u519 (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), p523) * u506;
        Attachment.Parent = RightGrip;
        table.insert(u519, Attachment);

        return Attachment;
    end;

    local Trail = Instance.new("Trail");
    local Attachment = Instance.new("Attachment");
    Attachment.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 0.3) * u506;
    Attachment.Parent = RightGrip;
    table.insert(u519, Attachment);
    Trail.Attachment0 = Attachment;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1.05) * u506;
    Attachment2.Parent = RightGrip;
    table.insert(u519, Attachment2);
    Trail.Attachment1 = Attachment2;
    Trail.Texture = "rbxassetid://123637617050913";
    Trail.TextureMode = Enum.TextureMode.Stretch;
    Trail.LightEmission = 0.7;
    Trail.Brightness = 1.3;
    local ColorSequence_new = ColorSequence.new;
    local _, v524, v525 = Color3.fromRGB(175, 214, 250):ToHSV();
    local v526;

    if v524 < 0.08 then
        v526 = Color3.fromHSV(0.39, math.min(1, v524 + 0.1), v525);
    else
        v526 = Color3.fromHSV(0.39, math.clamp(v524 * 0.9, 0, 1), v525);
    end;

    Trail.Color = ColorSequence_new(v526, LT(Color3.fromRGB(56, 96, 168)));
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.5, 0.6), NumberSequenceKeypoint.new(1, 1) });
    Trail.Lifetime = 0.16;
    Trail.MinLength = 0.02;
    Trail.FaceCamera = false;
    Trail.Enabled = false;
    Trail.Parent = RightGrip;
    local Trail2 = Instance.new("Trail");
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 0.78) * u506;
    Attachment3.Parent = RightGrip;
    table.insert(u519, Attachment3);
    Trail2.Attachment0 = Attachment3;
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1.05) * u506;
    Attachment4.Parent = RightGrip;
    table.insert(u519, Attachment4);
    Trail2.Attachment1 = Attachment4;
    Trail2.Texture = "rbxassetid://124148073761082";
    Trail2.TextureMode = Enum.TextureMode.Stretch;
    Trail2.LightEmission = 1;
    Trail2.Brightness = 3;
    Trail2.Color = ColorSequence.new(LT(Color3.fromRGB(238, 248, 255)));
    Trail2.Transparency = NumberSequence.new(0, 1);
    Trail2.Lifetime = 0.1;
    Trail2.MinLength = 0.02;
    Trail2.FaceCamera = false;
    Trail2.Enabled = false;
    Trail2.Parent = RightGrip;
    table.insert(u519, Trail);
    table.insert(u519, Trail2);
    local v527 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit") and FX.SoulLich:FindFirstChild("Kit").Hit:FindFirstChild("Smoke");

    if v527 then
        for _, v in ipairs(u489) do
            local Attachment5 = Instance.new("Attachment");
            Attachment5.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), v) * u506;
            Attachment5.Parent = RightGrip;
            table.insert(u519, Attachment5);
            local v528 = v527:Clone();
            v528.Enabled = true;
            v528.Rate = 0;
            v528.Parent = Attachment5;
            scaleEmitters(Attachment5, 0.8 * u506 / 1.9);
            table.insert(u520, v528);
        end;
    end;

    v518(31, function() -- Line: 1535
        -- upvalues: Trail (copy), Trail2 (copy), u520 (copy)
        Trail.Enabled = true;
        Trail2.Enabled = true;

        for _, v in ipairs(u520) do
            v.Rate = 50;
        end;
    end);
    v518(33, function() -- Line: 1542
        -- upvalues: u498 (copy), u502 (copy), u503 (copy)
        u498:PlaySound("HexLashWhoosh", u502);
        u498:PlaySoundOnBeat("ColossusCleaveHit", u503, 0.11666666666666667);
    end);
    local u529 = {};

    for _, v in ipairs(v504) do
        local v530;

        if v then
            v530 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v530 = v;
        end;

        if v530 then
            table.insert(u529, {
                Body = v530
            });
        end;
    end;

    local function hitBeside(p531) -- Line: 1554
        -- upvalues: RightGrip (copy), u506 (copy), holder (ref), burst (ref), u498 (copy), Debris (ref), GameSpeed (ref)
        if not p531.Body.Parent then
            return;
        end;

        local v532 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 0.7) * u506) - p531.Body.Position;
        local Vector3_new_ret = Vector3.new(v532.X, 0, v532.Z);
        local v533 = holder("Hit", p531.Body.Position + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 0.7, 1.2);
        burst(v533, {
            Slash = 1,
            Burst = 1,
            Shards = 12,
            Smoke = 3
        });
        u498:PlaySound("BluntCrack", p531.Body);

        if v533 then
            Debris:AddItem(v533, GameSpeed.Time(1.5));
        end;
    end;

    v518(35, function() -- Line: 1566
        -- upvalues: GameSpeed (ref), RunService (ref), u502 (copy), RightGrip (copy), u506 (copy), u529 (ref), hitBeside (copy), u507 (copy)
        local u534 = {};
        local u535 = GameSpeed.Clock();
        local u536 = nil;
        u536 = RunService.Heartbeat:Connect(function() -- Line: 1570
            -- upvalues: u502 (ref), RightGrip (ref), u506 (ref), u529 (ref), u534 (copy), hitBeside (ref), u507 (ref), GameSpeed (ref), u535 (copy), u536 (ref)
            local Position = u502.Position;
            local v537 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1) * u506) - Position;
            local Vector3_new_ret = Vector3.new(v537.X, 0, v537.Z);
            local v538 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);

            for i = #u529, 1, -1 do
                local v539 = u529[i];
                local v540 = v539.Body.Position - Position;
                local Vector3_new_ret2 = Vector3.new(v540.X, 0, v540.Z);
                local v541 = Vector3_new_ret2.Magnitude > 0.01 and Vector3_new_ret2.Unit or Vector3.new(0, 0, 0);
                local Y = v538:Cross(v541).Y;
                local v542 = v538:Dot(v541);
                local v543 = u534[v539];

                if v543 and (v542 > 0.4 and math.sign(Y) ~= math.sign(v543)) or v542 > 0.97 then
                    table.remove(u529, i);
                    task.spawn(hitBeside, v539);
                end;

                u534[v539] = Y;
                local _ = i;
            end;

            if u507() > 48 or (GameSpeed.Clock() - u535 > 3 or not RightGrip.Parent) then
                u536:Disconnect();

                for _, v in ipairs(u529) do
                    task.spawn(hitBeside, v);
                end;

                u529 = {};
            end;
        end);
    end);
    local u544 = nil;
    v518(40, function() -- Line: 1595
        -- upvalues: u544 (ref), RightGrip (copy), u506 (copy), u503 (copy), playingTrack (ref), u499 (copy), GameSpeed (ref), u498 (copy), holder (ref), burst (ref), Debris (ref)
        u544 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1) * u506);

        if not u503.Parent then
            return;
        end;

        local u545 = playingTrack(u499, "GraveCleave");

        if u545 then
            local Speed = u545.Speed;
            u545:AdjustSpeed(0);
            GameSpeed.Delay(0.07, function() -- Line: 1605
                -- upvalues: u545 (copy), Speed (copy)
                if u545.IsPlaying then
                    u545:AdjustSpeed(Speed > 0 and Speed or 1);
                end;
            end);
        end;

        u498:PlaySound("OssScytheHit", u503);
        u498:PlaySound("BluntCrack", u503);
        u498:CameraShake(0.85, 0.3);
        local v546 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 0.75) * u506) - u503.Position;
        local Vector3_new_ret = Vector3.new(v546.X, 0, v546.Z);
        local v547 = holder("Hit", u503.Position + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 0.8, 1.7);
        burst(v547, {
            Slash = 1,
            Burst = 2,
            Shards = 24,
            Smoke = 6
        });
        local v548 = holder("Echo", u503.Position, 1.4);
        burst(v548, {
            Flare = 1
        });

        for _, v in ipairs({ v547, v548 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(2));
            end;
        end;
    end);
    v518(43, function() -- Line: 1625
        -- upvalues: RightGrip (copy), u506 (copy), u499 (copy), u500 (copy), u544 (ref), u502 (copy), gouge (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), chunks (ref), u498 (copy), u503 (copy)
        local v549 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1) * u506);
        local v550 = v549 + Vector3.new(0, 1, 0);
        local v551 = { u499, u500 };
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v551;
        local v552 = workspace:Raycast(v550 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
        local v553 = v552 and v552.Position or v550 - Vector3.new(0, 3, 0);
        local v554;

        if u544 then
            local v555 = v549 - u544;
            local Vector3_new_ret = Vector3.new(v555.X, 0, v555.Z);
            v554 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0) or Vector3.new(0, 0, 0);
        else
            v554 = Vector3.new(0, 0, 0);
        end;

        if v554 == Vector3.new(0, 0, 0) then
            local LookVector = u502.CFrame.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
            v554 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);
        end;

        gouge(v553 - v554 * 1.5 * (u506 / 1.9) + Vector3.new(0, 0.06, 0), v554, 5 * u506 / 1.9, u506);
        local v556 = holder("Ground", v553 + Vector3.new(0, 0.15, 0), 1.1);
        burst(v556, {
            Ring = 1,
            Sparks = 10,
            Tongues = 6,
            Column = 2
        });

        if v556 then
            Debris:AddItem(v556, GameSpeed.Time(2));
        end;

        chunks(v553 + Vector3.new(0, 0.2, 0), v552, 7, 0.55);
        u498:PlaySound("OreCrumble", u503);
    end);
    v518(48, function() -- Line: 1643
        -- upvalues: Trail (copy), Trail2 (copy), u520 (copy), u519 (copy), Debris (ref), GameSpeed (ref)
        Trail.Enabled = false;
        Trail2.Enabled = false;

        for _, v in ipairs(u520) do
            v.Rate = 0;
        end;

        for _, v in ipairs(u519) do
            Debris:AddItem(v, GameSpeed.Time(1.2));
        end;
    end);
end;

function v43.ColossusCoffinSlam(u557, u558, u559, p560, p561) -- Line: 1655
    -- upvalues: clipClock (copy), GameSpeed (copy), RunService (copy), holder (copy), burst (copy), Debris (copy), shockDome (copy), u36 (copy), cracks (copy), chunks (copy), u33 (copy), TweenService (copy)
    local u562;

    if u558 then
        u562 = u558:FindFirstChild("HumanoidRootPart") or u558.PrimaryPart;

        if not u562 then
            if u558 then
                u562 = u558:FindFirstChild("Torso") or u558:FindFirstChild("UpperTorso") or (u558:FindFirstChild("HumanoidRootPart") or u558.PrimaryPart);
            else
                u562 = u558;
            end;
        end;
    else
        u562 = u558;
    end;

    if not u562 then
        return;
    end;

    local u563 = p560 or { u559 };
    local u564 = p561 or {};
    local v565;

    if u558 then
        v565 = u558:FindFirstChild("Torso");
    else
        v565 = u558;
    end;

    local u566 = v565 and v565.Size.Y / 2 or 1;
    local u567 = clipClock(u558, "CoffinSlam");
    local u568 = {};
    local u569 = nil;
    local u570 = GameSpeed.Clock();
    local u571 = "ColossusCoffinSlam";

    local function v578(p572, p573, p574) -- Line: 242
        -- upvalues: u568 (copy), u569 (ref), RunService (ref), u567 (copy), u571 (copy), GameSpeed (ref), u570 (copy)
        table.insert(u568, {
            Frame = p572,
            Fn = p574 or p573
        });
        table.sort(u568, function(p575, p576) -- Line: 244
            return p575.Frame < p576.Frame;
        end);

        if not u569 then
            u569 = RunService.Heartbeat:Connect(function() -- Line: 246
                -- upvalues: u567 (ref), u568 (ref), u571 (ref), GameSpeed (ref), u570 (ref), u569 (ref)
                local v577 = u567();

                while u568[1] and u568[1].Frame <= v577 do
                    local table_remove_ret = table.remove(u568, 1);
                    task.spawn(function() -- Line: 250
                        -- upvalues: table_remove_ret (copy), u571 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u571, result);
                        end;
                    end);
                end;

                if not u568[1] or GameSpeed.Clock() - u570 > 15 then
                    u569:Disconnect();
                end;
            end);
        end;
    end;

    local LeftGrip = u558:FindFirstChild("LeftGrip");
    local u579 = nil;
    v578(22, "ColossusCoffinSlam", function() -- Line: 1666
        -- upvalues: u557 (copy), u562 (copy), LeftGrip (copy), u579 (ref), holder (ref), u566 (copy)
        u557:PlaySound("SoulwardenRise", u562);
        u579 = LeftGrip and holder("Aura", LeftGrip.Position, 1.6 * u566 / 2);

        if u579 then
            u579.Parent = LeftGrip;
            u579.Position = Vector3.new(0, 0.42, -1.26) * u566;

            for _, child in ipairs(u579:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = true;
                    child.Rate = (child.Rate > 0 and (child.Rate or 20) or 20) * 1.5;
                end;
            end;
        end;
    end);
    v578(34, "ColossusCoffinSlam", function() -- Line: 1682
        -- upvalues: u557 (copy), u562 (copy), LeftGrip (copy), holder (ref), u566 (copy), burst (ref), Debris (ref), GameSpeed (ref)
        u557:PlaySound("SoulwardenLanternFlare", u562);

        if LeftGrip then
            local v580 = holder("Charge", LeftGrip.CFrame * (Vector3.new(0, 0.42, -1.26) * u566), 1.8);
            burst(v580, {
                Glow = 1,
                Core = 1,
                Tongues = 14
            });

            if v580 then
                Debris:AddItem(v580, GameSpeed.Time(1));
            end;
        end;
    end);
    v578(44, "ColossusCoffinSlam", function() -- Line: 1692
        -- upvalues: u579 (ref), Debris (ref), GameSpeed (ref), LeftGrip (copy), u566 (copy), u562 (copy), u558 (copy), u557 (copy), holder (ref), burst (ref), shockDome (ref), u36 (ref), cracks (ref), chunks (ref)
        if u579 then
            for _, child in ipairs(u579:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Rate = 0;
                end;
            end;

            Debris:AddItem(u579, GameSpeed.Time(1.5));
        end;

        local v581 = LeftGrip and LeftGrip.CFrame * (Vector3.new(0, -1.46, -1.26) * u566);

        if not v581 then
            local Position = u562.Position;
            local LookVector = u562.CFrame.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
            v581 = Position + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 4;
        end;

        local v582 = v581 + Vector3.new(0, 1, 0);
        local v583 = { u558 };
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v583;
        local v584 = workspace:Raycast(v582 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
        local v585 = v584 and v584.Position or v582 - Vector3.new(0, 3, 0);
        u557:PlaySound("KnellSlam", u562);
        u557:PlaySound("ColossusSlam", u562);
        u557:PlaySound("ColossusCoffinSlam", u562);
        u557:CameraShake(1.1, 0.5);
        local v586 = holder("Ground", v585 + Vector3.new(0, 0.15, 0), 2.6);
        burst(v586, {
            Ring = 3,
            Column = 6,
            Tongues = 24,
            Sparks = 30
        });
        local v587 = holder("Bolt", v585 + Vector3.new(0, 0.8, 0), 1.4);
        burst(v587, {
            Blast = 1,
            Shock = 2,
            Smoke = 8,
            Shards = 24
        });

        for _, v in ipairs({ v586, v587 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(3));
            end;
        end;

        shockDome(v585, 30, 0.55, u36);
        local CFrame_lookAt = CFrame.lookAt;
        local Position = u562.Position;
        local Position2 = u562.Position;
        local LookVector = u562.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        cracks(v585 + Vector3.new(0, 0.06, 0), CFrame_lookAt(Position, Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0))).Rotation);
        chunks(v585 + Vector3.new(0, 0.2, 0), v584);
    end);
    v578(46, "ColossusCoffinSlam", function() -- Line: 1720
        -- upvalues: u563 (ref), u562 (copy), GameSpeed (ref), u559 (copy), holder (ref), burst (ref), Debris (ref)
        local v588 = {};

        for _, v in ipairs(u563) do
            local v589;

            if v then
                v589 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
            else
                v589 = v;
            end;

            if v589 then
                table.insert(v588, {
                    Model = v,
                    Body = v589,
                    Distance = (v589.Position - u562.Position).Magnitude
                });
            end;
        end;

        table.sort(v588, function(p590, p591) -- Line: 1729
            return p590.Distance < p591.Distance;
        end);

        for i, v in ipairs(v588) do
            GameSpeed.Delay((i - 1) * 0.07, function() -- Line: 1731
                -- upvalues: v (copy), u559 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
                if not v.Body.Parent then
                    return;
                end;

                local v592 = v.Model == u559;
                local v593 = holder("Hit", v.Body.Position, v592 and 1.5 or 1.1);
                burst(v593, {
                    Smoke = 4,
                    Burst = v592 and 2 or 1,
                    Shards = v592 and 16 or 8,
                    Slash = v592 and 1 or 0
                });
                local Position = v.Body.Position;
                local v594 = { v.Model };
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = v594;
                local v595 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
                local v596 = holder("Ground", (v595 and v595.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.12, 0), 1);
                burst(v596, {
                    Ring = 1,
                    Sparks = 8
                });
                local v597 = holder("Wither", v.Body.Position, 1);
                burst(v597, {
                    Ash = 10
                });

                for _, v2 in ipairs({ v593, v596, v597 }) do
                    if v2 then
                        Debris:AddItem(v2, GameSpeed.Time(2.5));
                    end;
                end;
            end);
        end;
    end);
    v578(52, "ColossusCoffinSlam", function() -- Line: 1751
        -- upvalues: u564 (ref), u557 (copy), u562 (copy), GameSpeed (ref), holder (ref), burst (ref), Debris (ref), u33 (ref), u36 (ref), TweenService (ref)
        if #u564 > 0 then
            u557:PlaySound("SoulwardenShield", u562);
        end;

        for i, v in ipairs(u564) do
            local u598;

            if v then
                u598 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
            else
                u598 = v;
            end;

            if u598 then
                GameSpeed.Delay((i - 1) * 0.06, function() -- Line: 1759
                    -- upvalues: u598 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), u33 (ref), u36 (ref), v (copy), TweenService (ref)
                    if not u598.Parent then
                        return;
                    end;

                    local v599 = holder("Ward", u598.Position, 1.3);
                    burst(v599, {
                        Open = 1,
                        Hold = 1,
                        Ripple = 2,
                        Sparks = 10
                    });

                    if v599 then
                        Debris:AddItem(v599, GameSpeed.Time(2));
                    end;

                    local Highlight = Instance.new("Highlight");
                    Highlight.FillColor = u33;
                    Highlight.OutlineColor = u36;
                    Highlight.FillTransparency = 0.75;
                    Highlight.OutlineTransparency = 0;
                    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
                    Highlight.Adornee = v;
                    Highlight.Parent = workspace.Terrain;
                    TweenService:Create(Highlight, GameSpeed.TweenInfo(0.9), {
                        FillTransparency = 1,
                        OutlineTransparency = 1
                    }):Play();
                    Debris:AddItem(Highlight, GameSpeed.Time(1));
                end);
            end;
        end;
    end);
end;

local function newLinks(p600) -- Line: 1796
    -- upvalues: chain3dRestOf (copy), chain3dSegment (copy), u175 (copy), FX (copy)
    local v601 = math.max(1, p600 - 2) * 0.7;
    local v602 = chain3dRestOf();
    local v603;

    if v602 then
        local math_floor_ret = math.floor(v601 / v602.Span + 0.5);
        v603 = math.clamp(math_floor_ret, 1, 10) or 0;
    else
        v603 = 0;
    end;

    if v603 > 0 then
        local v604 = {};

        for i = 1, v603 do
            v604[i] = chain3dSegment();
            local _ = i;
        end;

        u175[v604] = true;

        return v604;
    end;

    local v605 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("ChainLink");
    local v606 = {};

    for i = 1, p600 do
        local v607 = v605 and v605:Clone() or Instance.new("Part");
        v607.Archivable = false;
        v607.Size = Vector3.new(0.65, 1.025, 0.14999999);
        v607.Anchored = true;
        v607.CanCollide = false;
        v607.CanQuery = false;
        v607.CanTouch = false;
        v607.Transparency = 1;
        v607.Parent = workspace.Terrain;
        v606[i] = v607;
        local _ = i;
    end;

    return v606;
end;

local function layLinks(p608, u609, u610, p611, p612, p613) -- Line: 1823
    -- upvalues: u175 (copy), chain3dLay (copy)
    local v614 = #p608;
    local u615 = u609:Lerp(u610, 0.5) - Vector3.new(0, p611, 0);

    if u175[p608] then
        chain3dLay(p608, function(p616) -- Line: 1827
            -- upvalues: u609 (copy), u615 (copy), u610 (copy)
            local v617 = 1 - p616;

            return u609 * v617 * v617 + u615 * 2 * v617 * p616 + u610 * p616 * p616;
        end, p613 >= 0.99 and 0 or p612);

        return;
    end;

    local function _(p618) -- Line: 1833
        -- upvalues: u609 (copy), u615 (copy), u610 (copy)
        local v619 = 1 - p618;

        return u609 * v619 * v619 + u615 * 2 * v619 * p618 + u610 * p618 * p618;
    end;

    for i, v in ipairs(p608) do
        local v620 = (i - 1) / math.max(v614 - 1, 1);

        if v620 <= p612 then
            local v621 = 1 - v620;
            local v622 = u609 * v621 * v621 + u615 * 2 * v621 * v620 + u610 * v620 * v620;
            local math_min_ret = math.min(v620 + 0.02, 1);
            local v623 = 1 - math_min_ret;
            local v624 = u609 * v623 * v623 + u615 * 2 * v623 * math_min_ret + u610 * math_min_ret * math_min_ret;
            local v625 = (v624 - v622).Magnitude > 0.001 and ((v624 - v622).Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
            local v626 = v625:Cross(Vector3.new(0, 1, 0));
            v.CFrame = CFrame.fromMatrix(v622, (v626.Magnitude < 0.01 and Vector3.new(1, 0, 0) or v626).Unit, v625) * CFrame.Angles(0, i % 2 * 3.141592653589793 / 2, 0);
            v.Transparency = p613;
        else
            v.Transparency = 1;
        end;
    end;
end;

local function hideLocally(p627) -- Line: 1856
    local u628 = {};

    for _, descendant in ipairs(p627:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(u628, { descendant, "LocalTransparencyModifier", 0 });
            descendant.LocalTransparencyModifier = 1;
        elseif (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("PointLight") or descendant:IsA("Highlight"))))) and descendant.Enabled then
            table.insert(u628, { descendant, "Enabled", true });
            descendant.Enabled = false;
        elseif descendant:IsA("Decal") then
            table.insert(u628, { descendant, "Transparency", descendant.Transparency });
            descendant.Transparency = 1;
        elseif (descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui")) and descendant.Enabled then
            table.insert(u628, { descendant, "Enabled", true });
            descendant.Enabled = false;
        end;
    end;

    return function() -- Line: 1874
        -- upvalues: u628 (copy)
        for _, v in ipairs(u628) do
            if v[1].Parent then
                v[1][v[2]] = v[3];
            end;
        end;
    end;
end;

local function holdHidden(p629) -- Line: 1883
    if not (p629 and p629.Parent) then
        return;
    end;

    for _, descendant in ipairs(p629:GetDescendants()) do
        if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant.LocalTransparencyModifier < 1 then
            descendant.LocalTransparencyModifier = 1;
        end;
    end;
end;

local function standIn(p630) -- Line: 1894
    local Archivable = p630.Archivable;
    p630.Archivable = true;
    local v631 = p630:Clone();
    p630.Archivable = Archivable;

    if not v631 then
        return nil;
    end;

    v631.Name = p630.Name .. "FuseCopy";
    v631.Archivable = false;

    for _, descendant in ipairs(v631:GetDescendants()) do
        if descendant:IsA("Script") or (descendant:IsA("LocalScript") or (descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui"))) then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = descendant.Name == "HumanoidRootPart";
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 0;
        end;
    end;

    local HumanoidRootPart = v631:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart then
        HumanoidRootPart.Anchored = true;
    end;

    v631.Parent = workspace;
    local v632 = p630:FindFirstChildOfClass("Humanoid");

    if v632 then
        v632 = v632:FindFirstChildOfClass("Animator");
    end;

    local u633 = v631:FindFirstChildOfClass("Humanoid");

    if u633 then
        u633 = u633:FindFirstChildOfClass("Animator") or Instance.new("Animator", u633);
    end;

    local v634 = 0;

    if v632 and u633 then
        for _, v in ipairs(v632:GetPlayingAnimationTracks()) do
            local v635 = v.Animation and v.Animation.AnimationId;

            if v635 and v635 ~= "" then
                local Animation = Instance.new("Animation");
                Animation.AnimationId = v635;

                if pcall(function() -- Line: 1932
                    -- upvalues: u633 (copy), Animation (copy), v (copy)
                    local v636 = u633:LoadAnimation(Animation);
                    v636.Priority = v.Priority;
                    v636.Looped = v.Looped;
                    v636:Play(0, v.WeightTarget, v.Speed);
                    v636.TimePosition = v.TimePosition;
                end) then
                    v634 = v634 + 1;
                end;
            end;
        end;
    end;

    v631:SetAttribute("FuseMirrored", v634);

    return v631;
end;

local function awaitAlly(p637, p638) -- Line: 1949
    if type(p637) ~= "string" then
        return nil;
    end;

    local os_clock_ret = os.clock();

    while os.clock() - os_clock_ret < (p638 or 1.5) do
        local Allies = workspace:FindFirstChild("Allies");

        if Allies then
            Allies = Allies:FindFirstChild(p637);
        end;

        if Allies and Allies:FindFirstChild("HumanoidRootPart") then
            return Allies;
        end;

        task.wait();
    end;

    return nil;
end;

function v43.GraveUnionFuse(u639, p640, p641, p642, p643, p644, p645) -- Line: 1965
    -- upvalues: awaitAlly (copy), clipClock (copy), GameSpeed (copy), RunService (copy), hideLocally (copy), standIn (copy), holder (copy), newLinks (copy), holdHidden (copy), layLinks (copy), burst (copy), Debris (copy), shockDome (copy), u36 (copy), cracks (copy), u42 (copy), beamBetween (copy), TweenService (copy), snapChain (copy)
    local u646 = p641 or awaitAlly(p645);

    if u646 then
        u639:MegaAura(u646);
    end;

    local u647;

    if p640 then
        u647 = p640:FindFirstChild("HumanoidRootPart") or p640.PrimaryPart;

        if not u647 then
            if p640 then
                u647 = p640:FindFirstChild("Torso") or p640:FindFirstChild("UpperTorso") or (p640:FindFirstChild("HumanoidRootPart") or p640.PrimaryPart);
            else
                u647 = p640;
            end;
        end;
    else
        u647 = p640;
    end;

    u646 = u646;
    local u648;

    if u646 then
        u648 = u646:FindFirstChild("HumanoidRootPart") or u646.PrimaryPart;

        if not u648 then
            if u646 then
                u648 = u646:FindFirstChild("Torso") or u646:FindFirstChild("UpperTorso") or (u646:FindFirstChild("HumanoidRootPart") or u646.PrimaryPart);
            end;
        end;
    end;

    if not (u647 and u648) then
        return;
    end;

    local v649 = p642 or {};
    local u650 = p643 or {};
    local u651 = typeof(p644) == "CFrame" and p644 and p644 or u646:GetPivot();
    local Position = u651.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u646, p640 };
    local v652 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local u653 = v652 and v652.Position or Position - Vector3.new(0, 3, 0);
    u646 = u646;
    local v654;

    if u646 then
        v654 = u646:FindFirstChild("Torso");
    end;

    local u655 = (v654 and v654.Size.Y / 2 or 1) / 1.9;
    local u656 = clipClock(p640, nil, nil, "rbxassetid://118576607350703");
    local u657 = {};
    local u658 = nil;
    local u659 = GameSpeed.Clock();
    local u660 = "GraveUnionFuse";

    local function v667(p661, p662, p663) -- Line: 242
        -- upvalues: u657 (copy), u658 (ref), RunService (ref), u656 (copy), u660 (copy), GameSpeed (ref), u659 (copy)
        table.insert(u657, {
            Frame = p661,
            Fn = p663 or p662
        });
        table.sort(u657, function(p664, p665) -- Line: 244
            return p664.Frame < p665.Frame;
        end);

        if not u658 then
            u658 = RunService.Heartbeat:Connect(function() -- Line: 246
                -- upvalues: u656 (ref), u657 (ref), u660 (ref), GameSpeed (ref), u659 (ref), u658 (ref)
                local v666 = u656();

                while u657[1] and u657[1].Frame <= v666 do
                    local table_remove_ret = table.remove(u657, 1);
                    task.spawn(function() -- Line: 250
                        -- upvalues: table_remove_ret (copy), u660 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u660, result);
                        end;
                    end);
                end;

                if not u657[1] or GameSpeed.Clock() - u659 > 15 then
                    u658:Disconnect();
                end;
            end);
        end;
    end;

    local u668 = {};

    local function track(p669) -- Line: 1984
        -- upvalues: u668 (copy)
        if p669 then
            table.insert(u668, p669);
        end;

        return p669;
    end;

    local u670 = hideLocally(u646);
    local u671 = false;

    local function showMega() -- Line: 1993
        -- upvalues: u671 (ref), u670 (copy)
        u671 = true;
        u670();
    end;

    u639.FusedHidden = u639.FusedHidden or {};
    local v672 = {};
    local u673 = {};

    for _, v in ipairs(v649) do
        local v674 = v and (v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart));

        if v674 then
            local u675 = standIn(v);
            local v676 = hideLocally(v);
            table.insert(v672, v676);

            if u675 then
                if u675 then
                    table.insert(u668, u675);
                end;

                local v678 = {
                    Copy = u675,
                    Start = u675:GetPivot(),

                    Body = function() -- Line: 2007, Name: Body
                        -- upvalues: u675 (copy)
                        local v677 = u675;

                        if v677 then
                            v677 = v677:FindFirstChild("Torso") or v677:FindFirstChild("UpperTorso") or (v677:FindFirstChild("HumanoidRootPart") or v677.PrimaryPart);
                        end;

                        return v677;
                    end
                };
                table.insert(u673, v678);
            end;
        end;
    end;

    u639.FusedHidden[u646] = v672;

    for _, v in ipairs(u650) do
        local RaycastParams_new_ret2 = RaycastParams.new();
        RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret2.FilterDescendantsInstances = { p640, u646 };
        local v679 = workspace:Raycast(v + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret2);
        local v680 = v679 and v679.Position or v - Vector3.new(0, 3, 0);
        local u681 = holder("Gather", v680 + Vector3.new(0, 0.5, 0), 1.6);

        if u681 then
            table.insert(u668, u681);
        end;

        if u681 then
            u681.Parent = workspace;

            for _, descendant in ipairs(u681:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                    descendant.Rate = descendant.Rate > 0 and (descendant.Rate or 20) or 20;
                end;
            end;
        end;

        local v682 = {
            Rise = 3,
            Soul = u681,
            Start = CFrame.new(v680 + Vector3.new(0, 0.5, 0)),

            Body = function() -- Line: 2025, Name: Body
                -- upvalues: u681 (copy)
                return u681;
            end
        };
        table.insert(u673, v682);
    end;

    local function hand() -- Line: 2027
        -- upvalues: u647 (copy)
        local Position2 = u647.Position;
        local LookVector = u647.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

        return Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);
    end;

    local u683 = u653 + Vector3.new(0, 3 * u655, 0);
    local u684 = {};

    for _, v in ipairs(u673) do
        local Position2 = v.Start.Position;
        local Position3 = u647.Position;
        local LookVector = u647.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v685 = math.ceil((Position2 - (Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0))).Magnitude / 0.7) + 2;
        v.Links = newLinks((math.clamp(v685, 8, 30)));
        table.insert(u684, v.Links);
    end;

    local u686;

    if #u673 >= 2 then
        local v687 = math.ceil((u673[1].Start.Position - u673[2].Start.Position).Magnitude / 0.7) + 2;
        u686 = newLinks((math.clamp(v687, 6, 24)));
        table.insert(u684, u686);
    else
        u686 = nil;
    end;

    local u688 = nil;
    local u689 = nil;
    local u690 = nil;
    local u691 = nil;
    local u692 = nil;
    local u693 = nil;

    local function u694() -- Line: 2043
        -- upvalues: u684 (copy), u668 (copy)
        for _, v in ipairs(u684) do
            for _, v2 in ipairs(v) do
                if v2.Parent then
                    v2:Destroy();
                end;
            end;
        end;

        for _, v in ipairs(u668) do
            if v.Parent then
                v:Destroy();
            end;
        end;
    end;

    local function position(p695, p696) -- Line: 2057
        -- upvalues: u683 (copy)
        local Position2 = p695.Start.Position;

        if p695.Rise then
            local Rise = p695.Rise;
            local math_clamp_ret = math.clamp((p696 - 18) / 25, 0, 1);
            Position2 = Position2 + Vector3.new(0, Rise * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), 0);
        end;

        local math_clamp_ret = math.clamp((p696 - 62) / 41, 0, 1);
        local v697 = math_clamp_ret * math_clamp_ret * math_clamp_ret;

        return Position2:Lerp(u683, v697), v697;
    end;

    local u698 = nil;
    u698 = RunService.Heartbeat:Connect(function() -- Line: 2068
        -- upvalues: u656 (copy), u647 (copy), u698 (ref), u694 (copy), u671 (ref), holdHidden (ref), u646 (ref), u673 (copy), u683 (copy), u693 (ref), layLinks (ref), u686 (ref), u688 (ref), u655 (copy), u651 (copy), u689 (ref), u690 (ref), u670 (copy)
        local success, result = pcall(function() -- Line: 2069
            -- upvalues: u656 (ref), u647 (ref), u698 (ref), u694 (ref), u671 (ref), holdHidden (ref), u646 (ref), u673 (ref), u683 (ref), u693 (ref), layLinks (ref), u686 (ref), u688 (ref), u655 (ref), u651 (ref), u689 (ref), u690 (ref)
            local v699 = u656();

            if v699 > 215 or not u647.Parent then
                u698:Disconnect();
                u694();

                return;
            end;

            if not u671 then
                holdHidden(u646);
            end;

            for _, v in ipairs(u673) do
                local Position2 = v.Start.Position;

                if v.Rise then
                    local Rise = v.Rise;
                    local math_clamp_ret = math.clamp((v699 - 18) / 25, 0, 1);
                    Position2 = Position2 + Vector3.new(0, Rise * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), 0);
                end;

                local math_clamp_ret = math.clamp((v699 - 62) / 41, 0, 1);
                local v700 = math_clamp_ret * math_clamp_ret * math_clamp_ret;
                local v701 = Position2:Lerp(u683, v700);

                if v699 < 103 then
                    if v.Copy and v.Copy.Parent then
                        local v702 = u683 - v701;
                        local Vector3_new_ret = Vector3.new(v702.X, 0, v702.Z);
                        local v703 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);
                        local CFrame_Angles_ret = CFrame.Angles(-0.35 * v700, 0, 0);
                        v.Copy:PivotTo(CFrame.lookAt(v701, v701 + ((v703 == Vector3.new(0, 0, 0) or not v703) and Vector3.new(0, 0, 1) or v703)) * CFrame_Angles_ret);
                    elseif v.Soul and v.Soul.Parent then
                        v.Soul.Position = v701 + Vector3.new(0, 1, 0);
                    end;
                end;

                local v704 = v.Body();

                if v704 and v704.Parent then
                    v701 = v704.Position or v701;
                end;

                if v699 < 168 then
                    local math_clamp_ret2 = math.clamp((v699 - 30) / 14, 0, 1);
                    local math_clamp_ret3 = math.clamp((v699 - 62) / 20, 0, 1);
                    local Position3 = u647.Position;
                    local LookVector = u647.CFrame.LookVector;
                    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                    local v705 = Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);

                    if v699 >= 103 and u693 then
                        local v706 = u693;

                        if v706 then
                            v706 = v706:FindFirstChild("Torso") or v706:FindFirstChild("UpperTorso") or (v706:FindFirstChild("HumanoidRootPart") or v706.PrimaryPart);
                        end;

                        v701 = v706 and v706.Position or u683;
                    end;

                    layLinks(v.Links, v705, v701, (1.4 - math_clamp_ret3 * 1.2) * (v705 - v701).Magnitude * 0.12, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2), 0.25);
                end;
            end;

            if u686 and v699 < 103 then
                local v707 = u673[1].Body();
                local v708 = u673[2].Body();

                if v707 and (v708 and (v707.Parent and v708.Parent)) then
                    local Position2 = v707.Position;
                    local Position3 = v708.Position;
                    local math_clamp_ret = math.clamp((v699 - 50) / 10, 0, 1);
                    layLinks(u686, Position2, Position3, 0.6, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret), 0.2);
                end;
            elseif u686 and (v699 >= 103 and u686[1].Parent) then
                for _, v in ipairs(u686) do
                    v.Transparency = 1;
                end;
            end;

            if u688 then
                local math_clamp_ret = math.clamp((v699 - 103) / 8, 0, 1);
                local math_clamp_ret2 = math.clamp((v699 - 176) / 30, 0, 1);
                local v709 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                local math_max_ret = math.max(0.05, 9 * u655 * v709);
                u688.Size = Vector3.new(0.06, math_max_ret, math_max_ret);
                u688.Transparency = 1 - 0.85 * v709;
            end;

            if u693 and u693.Parent then
                local math_clamp_ret = math.clamp((v699 - 110) / 58, 0, 1);
                u693:PivotTo(u651 - Vector3.new(0, 10 * u655 * (1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), 0));
            end;

            if u689 then
                local math_clamp_ret = math.clamp((v699 - 103) / 6, 0, 1);
                local math_clamp_ret2 = math.clamp((v699 - 168) / 14, 0, 1);
                local v710 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                u689.Width0 = 5 * u655 * v710;
                u689.Width1 = 7 * u655 * v710;
                u689.Enabled = v710 > 0.01;

                if u690 then
                    u690.Width0 = 8 * u655 * v710;
                    u690.Width1 = 11 * u655 * v710;
                    u690.Enabled = v710 > 0.01;
                end;
            end;
        end);

        if not success then
            warn("[GraveUnionFX] GraveUnionFuse", result);
            u698:Disconnect();
            u694();
            u671 = true;
            u670();
        end;
    end);
    v667(1, function() -- Line: 2145
        -- upvalues: u639 (copy), u647 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u639:PlaySound("SoulwardenOrbGather", u647);
        local Position2 = u647.Position;
        local LookVector = u647.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v711 = holder("Charge", Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0), 1.6);
        burst(v711, {
            Glow = 2,
            Core = 2,
            Tongues = 16
        });

        if v711 then
            Debris:AddItem(v711, GameSpeed.Time(1.2));
        end;
    end);
    v667(18, function() -- Line: 2153
        -- upvalues: u650 (ref), u639 (copy), u647 (copy)
        if #u650 > 0 then
            u639:PlaySound("StolenSoulForm", u647);
        end;
    end);
    v667(30, function() -- Line: 2158
        -- upvalues: u639 (copy), u647 (copy), u673 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u639:PlaySound("ChainRattle", u647);
        u639:PlaySound("CondemnChains", u647);

        for _, v in ipairs(u673) do
            local v712 = v.Body();

            if v712 then
                local v713 = holder("Hit", v712.Position, 1);
                burst(v713, {
                    Burst = 1,
                    Shards = 8
                });

                if v713 then
                    Debris:AddItem(v713, GameSpeed.Time(1.5));
                end;
            end;
        end;
    end);
    v667(50, function() -- Line: 2172
        -- upvalues: u686 (ref), u639 (copy), u647 (copy)
        if u686 then
            u639:PlaySound("ChainSnap", u647);
        end;
    end);
    v667(62, function() -- Line: 2177
        -- upvalues: u639 (copy), u647 (copy)
        u639:PlaySoundOnBeat("GraveUnionFuse", u647, 0.6833333333333333);
    end);
    v667(103, function() -- Line: 2180
        -- upvalues: u639 (copy), u647 (copy), u673 (copy), holder (ref), u683 (copy), u655 (copy), burst (ref), u653 (copy), Debris (ref), GameSpeed (ref), shockDome (ref), u36 (ref), cracks (ref), u688 (ref), u42 (ref), u668 (copy), u689 (ref), beamBetween (ref), u690 (ref), u691 (ref), TweenService (ref)
        u639:PlaySound("ChainSnap", u647);
        u639:CameraShake(1, 0.45);

        for _, v in ipairs(u673) do
            if v.Copy and v.Copy.Parent then
                v.Copy:Destroy();
            end;

            if v.Soul and v.Soul.Parent then
                v.Soul:Destroy();
            end;
        end;

        local v714 = holder("Bolt", u683, 1.6 * u655);
        burst(v714, {
            Blast = 1,
            Shock = 2,
            Burst = 1,
            Shards = 30,
            Smoke = 8
        });
        local v715 = holder("Ground", u653 + Vector3.new(0, 0.15, 0), 2.4 * u655);
        burst(v715, {
            Ring = 2,
            Column = 2,
            Tongues = 24,
            Sparks = 30
        });

        for _, v in ipairs({ v714, v715 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(3));
            end;
        end;

        shockDome(u683, 16 * u655, 0.5, u36);
        local CFrame_lookAt = CFrame.lookAt;
        local Position2 = u647.Position;
        local Position3 = u647.Position;
        local LookVector = u647.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        cracks(u653 + Vector3.new(0, 0.06, 0), CFrame_lookAt(Position2, Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0))).Rotation);
        local Neon = Enum.Material.Neon;
        local Cylinder = Enum.PartType.Cylinder;
        local Part = Instance.new("Part");
        Part.Name = "Sigil";
        Part.Shape = Cylinder or Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Neon or Enum.Material.Neon;
        Part.Color = u42;
        Part.Size = Vector3.new(0.06, 0.05, 0.05);
        Part.Transparency = 1;
        Part.Archivable = false;

        if Part then
            table.insert(u668, Part);
        end;

        u688 = Part;
        u688.CFrame = CFrame.new(u653 + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
        u688.Parent = workspace.Terrain;
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = u653;

        if Attachment then
            table.insert(u668, Attachment);
        end;

        local v716 = u653 + Vector3.new(0, 34 * u655, 0);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Archivable = false;
        Attachment2.Parent = workspace.Terrain;
        Attachment2.WorldPosition = v716;

        if Attachment2 then
            table.insert(u668, Attachment2);
        end;

        u689 = beamBetween("Grave", Attachment, Attachment2);
        u690 = beamBetween("GraveOuter", Attachment, Attachment2);
        u691 = Instance.new("PointLight");
        u691.Color = u36;
        u691.Range = 22;
        u691.Brightness = 2.5;
        u691.Parent = Attachment;
        TweenService:Create(u691, GameSpeed.TweenInfo(1.6), {
            Brightness = 0
        }):Play();
    end);
    v667(110, function() -- Line: 2217
        -- upvalues: u639 (copy), u648 (copy), u693 (ref), standIn (ref), u646 (ref), u668 (copy), u651 (copy), u655 (copy), u692 (ref), holder (ref)
        u639:PlaySound("SoulwardenRise", u648);
        local v717 = standIn(u646);

        if v717 then
            table.insert(u668, v717);
        end;

        u693 = v717;

        if u693 then
            u693:PivotTo(u651 - Vector3.new(0, 10 * u655, 0));
            local Animations = u693:FindFirstChild("Animations");
            local v718 = u693:FindFirstChildOfClass("Humanoid");

            if v718 then
                v718 = v718:FindFirstChildOfClass("Animator") or Instance.new("Animator", v718);
            end;

            if v718 and (Animations and (Animations:FindFirstChild("Idle") and (u693:GetAttribute("FuseMirrored") or 0) == 0)) then
                local v719 = v718:LoadAnimation(Animations.Idle);
                v719.Looped = true;
                v719:Play(0);
            end;

            local v720 = u693;

            if v720 then
                v720 = v720:FindFirstChild("Torso") or v720:FindFirstChild("UpperTorso") or (v720:FindFirstChild("HumanoidRootPart") or v720.PrimaryPart);
            end;

            u692 = holder("Aura", v720.Position, 1.8 * u655);

            if u692 then
                u692.Parent = v720;
                u692.Position = Vector3.new(0, 0, 0);

                for _, child in ipairs(u692:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = true;
                        child.Rate = (child.Rate > 0 and (child.Rate or 20) or 20) * 2;
                    end;
                end;
            end;
        end;
    end);
    v667(168, function() -- Line: 2245
        -- upvalues: u639 (copy), u648 (copy), u673 (copy), snapChain (ref), u693 (ref), u646 (ref), holder (ref), u655 (copy), burst (ref), Debris (ref), GameSpeed (ref), u692 (ref)
        u639:PlaySound("SoulwardenLanternBurst", u648);
        u639:PlaySound("ChainSnap", u648);
        u639:CameraShake(0.5, 0.25);

        for _, v in ipairs(u673) do
            local v721 = {
                Links = v.Links
            };
            local v722 = u693 or u646;

            if v722 then
                v722 = v722:FindFirstChild("Torso") or v722:FindFirstChild("UpperTorso") or (v722:FindFirstChild("HumanoidRootPart") or v722.PrimaryPart);
            end;

            snapChain(v721, v722);
        end;

        local v723 = u693 or u646;

        if v723 then
            v723 = v723:FindFirstChild("Torso") or v723:FindFirstChild("UpperTorso") or (v723:FindFirstChild("HumanoidRootPart") or v723.PrimaryPart);
        end;

        local v724 = holder("Echo", v723.Position, 2.2 * u655);
        burst(v724, {
            Flare = 2,
            Slash = 1
        });
        local v725 = holder("Drain", v723.Position, 1.8 * u655);
        burst(v725, {
            Motes = 30
        });

        for _, v in ipairs({ v724, v725 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(2));
            end;
        end;

        if u692 then
            for _, child in ipairs(u692:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Rate = 0;
                end;
            end;
        end;
    end);
    v667(172, function() -- Line: 2271
        -- upvalues: u671 (ref), u670 (copy), u693 (ref)
        u671 = true;
        u670();

        if u693 and u693.Parent then
            u693:Destroy();
        end;
    end);
end;

function v43.GraveUnionSplit(u726, u727, u728, p729, p730, p731) -- Line: 2288
    -- upvalues: awaitAlly (copy), clipClock (copy), GameSpeed (copy), RunService (copy), standIn (copy), hideLocally (copy), newLinks (copy), holdHidden (copy), layLinks (copy), holder (copy), burst (copy), Debris (copy), cracks (copy), u42 (copy), beamBetween (copy), shockDome (copy), u36 (copy), TweenService (copy), snapChain (copy)
    local u732;

    if u727 then
        u732 = u727:FindFirstChild("HumanoidRootPart") or u727.PrimaryPart;

        if not u732 then
            if u727 then
                u732 = u727:FindFirstChild("Torso") or u727:FindFirstChild("UpperTorso") or (u727:FindFirstChild("HumanoidRootPart") or u727.PrimaryPart);
            else
                u732 = u727;
            end;
        end;
    else
        u732 = u727;
    end;

    local u733;

    if u728 then
        u733 = u728:FindFirstChild("HumanoidRootPart") or u728.PrimaryPart;

        if not u733 then
            if u728 then
                u733 = u728:FindFirstChild("Torso") or u728:FindFirstChild("UpperTorso") or (u728:FindFirstChild("HumanoidRootPart") or u728.PrimaryPart);
            else
                u733 = u728;
            end;
        end;
    else
        u733 = u728;
    end;

    if not (u732 and u733) then
        return;
    end;

    local v734 = {};
    local v735;

    if type(p731) == "table" then
        v735 = {};

        for i, v in ipairs(p731) do
            local v736 = type(p729) == "table" and p729[i] or awaitAlly(v);

            if v736 then
                table.insert(v735, v736);
                local v737;

                if type(p730) == "table" and typeof(p730[i]) == "CFrame" then
                    v737 = p730[i] or nil;
                else
                    v737 = nil;
                end;

                v734[v736] = v737;
            end;
        end;
    else
        v735 = p729;
    end;

    local v738 = v735 or {};
    local Pivot = u728:GetPivot();
    local Position = u733.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u728, u727 };
    local v739 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local u740 = v739 and v739.Position or Position - Vector3.new(0, 3, 0);
    local v741;

    if u728 then
        v741 = u728:FindFirstChild("Torso");
    else
        v741 = u728;
    end;

    local u742 = (v741 and v741.Size.Y / 2 or 1) / 1.9;
    local u743 = clipClock(u727, nil);
    local u744 = {};
    local u745 = nil;
    local u746 = GameSpeed.Clock();
    local u747 = "GraveUnionSplit";

    local function v754(p748, p749, p750) -- Line: 242
        -- upvalues: u744 (copy), u745 (ref), RunService (ref), u743 (copy), u747 (copy), GameSpeed (ref), u746 (copy)
        table.insert(u744, {
            Frame = p748,
            Fn = p750 or p749
        });
        table.sort(u744, function(p751, p752) -- Line: 244
            return p751.Frame < p752.Frame;
        end);

        if not u745 then
            u745 = RunService.Heartbeat:Connect(function() -- Line: 246
                -- upvalues: u743 (ref), u744 (ref), u747 (ref), GameSpeed (ref), u746 (ref), u745 (ref)
                local v753 = u743();

                while u744[1] and u744[1].Frame <= v753 do
                    local table_remove_ret = table.remove(u744, 1);
                    task.spawn(function() -- Line: 250
                        -- upvalues: table_remove_ret (copy), u747 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u747, result);
                        end;
                    end);
                end;

                if not u744[1] or GameSpeed.Clock() - u746 > 15 then
                    u745:Disconnect();
                end;
            end);
        end;
    end;

    local u755 = {};

    local function _(p756) -- Line: 2314
        -- upvalues: u755 (copy)
        if p756 then
            table.insert(u755, p756);
        end;

        return p756;
    end;

    u726.FusedHidden = u726.FusedHidden or {};

    for _, v in ipairs(u726.FusedHidden[u728] or {}) do
        v();
    end;

    u726.FusedHidden[u728] = nil;
    local u757 = {};
    local u758 = {};

    for _, v in ipairs(v738) do
        local v759 = v and (v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart));

        if v759 then
            local u760 = standIn(v);
            local v761 = hideLocally(v);
            table.insert(u758, v761);

            if u760 then
                if u760 then
                    table.insert(u755, u760);
                end;

                u760:PivotTo(CFrame.new(u740 - Vector3.new(0, 20, 0)));
                local v763 = {
                    Copy = u760,
                    Real = v,
                    Home = v734[v] or v:GetPivot(),

                    Body = function() -- Line: 2337, Name: Body
                        -- upvalues: u760 (copy)
                        local v762 = u760;

                        if v762 then
                            v762 = v762:FindFirstChild("Torso") or v762:FindFirstChild("UpperTorso") or (v762:FindFirstChild("HumanoidRootPart") or v762.PrimaryPart);
                        end;

                        return v762;
                    end
                };
                table.insert(u757, v763);
            end;
        end;
    end;

    local function _() -- Line: 2341
        -- upvalues: u732 (copy)
        local Position2 = u732.Position;
        local LookVector = u732.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

        return Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);
    end;

    local u764 = u740 + Vector3.new(0, 3 * u742, 0);
    local u765 = {};

    for i = 1, 3 do
        local Position2 = u732.Position;
        local LookVector = u732.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v766 = math.ceil((u764 - (Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0))).Magnitude / 0.7) + 2;
        u765[i] = newLinks((math.clamp(v766, 8, 30)));
        local _ = i;
    end;

    for _, v in ipairs(u757) do
        local Position2 = v.Home.Position;
        local Position3 = u732.Position;
        local LookVector = u732.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v767 = math.ceil((Position2 - (Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0))).Magnitude / 0.7) + 2;
        v.Links = newLinks((math.clamp(v767, 8, 30)));
    end;

    local u768;

    if #u757 >= 2 then
        local v769 = math.ceil((u757[1].Home.Position - u757[2].Home.Position).Magnitude / 0.7) + 2;
        u768 = newLinks((math.clamp(v769, 6, 24)));
    else
        u768 = nil;
    end;

    local function allChains() -- Line: 2357
        -- upvalues: u765 (copy), u757 (copy), u768 (ref)
        local table_clone_ret = table.clone(u765);

        for _, v in ipairs(u757) do
            table.insert(table_clone_ret, v.Links);
        end;

        if u768 then
            table.insert(table_clone_ret, u768);
        end;

        return table_clone_ret;
    end;

    local u770 = nil;
    local u771 = nil;
    local u772 = nil;
    local u773 = nil;
    local u774 = nil;
    local u775 = false;

    local function u776() -- Line: 2370
        -- upvalues: u765 (copy), u757 (copy), u768 (ref), u755 (copy), u775 (ref), u758 (copy)
        local l_ipairs = ipairs;
        local table_clone_ret = table.clone(u765);

        for _, v in ipairs(u757) do
            table.insert(table_clone_ret, v.Links);
        end;

        if u768 then
            table.insert(table_clone_ret, u768);
        end;

        for _, v in l_ipairs(table_clone_ret) do
            for _, v2 in ipairs(v) do
                if v2.Parent then
                    v2:Destroy();
                end;
            end;
        end;

        for _, v in ipairs(u755) do
            if v.Parent then
                v:Destroy();
            end;
        end;

        if not u775 then
            for _, v in ipairs(u758) do
                v();
            end;
        end;
    end;

    local function flungAt(p777, p778) -- Line: 2389
        -- upvalues: u764 (copy), u742 (copy)
        local math_clamp_ret = math.clamp((p778 - 72) / 24, 0, 1);
        local v779 = u764:Lerp(p777.Home.Position, 1 - (1 - math_clamp_ret) ^ 3);
        local v780 = math.sin(math_clamp_ret * 3.141592653589793) * 2.5 * u742;

        return v779 + Vector3.new(0, v780, 0), math_clamp_ret;
    end;

    local u781 = nil;
    u781 = RunService.Heartbeat:Connect(function() -- Line: 2398
        -- upvalues: u743 (copy), u732 (copy), u781 (ref), u776 (copy), u775 (ref), u757 (copy), holdHidden (ref), u771 (ref), u728 (copy), u765 (copy), u764 (copy), u742 (copy), layLinks (ref), Pivot (copy), u768 (ref), u772 (ref), u773 (ref), u774 (ref), u770 (ref)
        local success, result = pcall(function() -- Line: 2399
            -- upvalues: u743 (ref), u732 (ref), u781 (ref), u776 (ref), u775 (ref), u757 (ref), holdHidden (ref), u771 (ref), u728 (ref), u765 (ref), u764 (ref), u742 (ref), layLinks (ref), Pivot (ref), u768 (ref), u772 (ref), u773 (ref), u774 (ref)
            local v782 = u743();

            if v782 > 140 or not u732.Parent then
                u781:Disconnect();
                u776();

                return;
            end;

            if not u775 then
                for _, v in ipairs(u757) do
                    holdHidden(v.Real);
                end;
            end;

            if v782 < 72 then
                local v783 = u771 or u728;

                if v783 then
                    v783 = v783:FindFirstChild("Torso") or v783:FindFirstChild("UpperTorso") or (v783:FindFirstChild("HumanoidRootPart") or v783.PrimaryPart);
                end;

                local math_clamp_ret = math.clamp((v782 - 1) / 14, 0, 1);
                local v784 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

                for i, v in ipairs(u765) do
                    local v785 = v783 and v783.Position or u764;
                    local v786 = math.cos(i * 2.1) * 1.4 * u742;
                    local v787 = math.sin(i * 2.1) * 1.4 * u742;
                    local v788 = v785 + Vector3.new(v786, (i - 2) * 1.1 * u742, v787);
                    local math_clamp_ret2 = math.clamp((v782 - 22) / 20, 0, 1);
                    local Position2 = u732.Position;
                    local LookVector = u732.CFrame.LookVector;
                    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                    local v789 = Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);
                    layLinks(v, v789, v788, (1.3 - math_clamp_ret2 * 1.1) * (v789 - v788).Magnitude * 0.12, v784, 0.25);
                end;
            elseif u765[1][1].Transparency < 1 then
                for _, v in ipairs(u765) do
                    for _, v2 in ipairs(v) do
                        v2.Transparency = 1;
                    end;
                end;
            end;

            if u771 and u771.Parent then
                local math_clamp_ret = math.clamp((v782 - 22) / 50, 0, 1);
                local v790 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                u771:PivotTo(Pivot - Vector3.new(0, 10 * u742 * (v790 * v790), 0));
            end;

            if v782 >= 72 then
                for _, v in ipairs(u757) do
                    local math_clamp_ret = math.clamp((v782 - 72) / 24, 0, 1);
                    local v791 = u764:Lerp(v.Home.Position, 1 - (1 - math_clamp_ret) ^ 3);
                    local v792 = math.sin(math_clamp_ret * 3.141592653589793) * 2.5 * u742;
                    local v793 = v791 + Vector3.new(0, v792, 0);

                    if v.Copy.Parent and not u775 then
                        local LookVector = v.Home.LookVector;
                        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                        local v794 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);
                        v.Copy:PivotTo(CFrame.lookAt(v793, v793 + ((v794 == Vector3.new(0, 0, 0) or not v794) and Vector3.new(0, 0, 1) or v794)) * CFrame.Angles(0.35 * (1 - math_clamp_ret), 0, 0));
                    end;

                    local v795 = v.Body();

                    if v795 and v795.Parent then
                        v793 = v795.Position or v793;
                    end;

                    if u775 then
                        local v796 = v.Real and v.Real;

                        if v796 then
                            v796 = v796:FindFirstChild("Torso") or v796:FindFirstChild("UpperTorso") or (v796:FindFirstChild("HumanoidRootPart") or v796.PrimaryPart);
                        end;

                        if v796 then
                            v793 = v796.Position or v793;
                        end;
                    end;

                    local math_clamp_ret2 = math.clamp((v782 - 112) / 16, 0, 1);
                    local Position2 = u732.Position;
                    local LookVector = u732.CFrame.LookVector;
                    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                    local v797 = Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);
                    local math_clamp_ret3 = math.clamp((v782 - 96) / 12, 0, 1);
                    layLinks(v.Links, v797, v793, (math_clamp_ret3 * 1.2 + 0.25) * (v797 - v793).Magnitude * 0.12, 1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2), 0.25);
                end;

                if u768 and (u768[1].Parent and v782 < 96) then
                    local v798 = u757[1].Body();
                    local v799 = u757[2].Body();

                    if v798 and (v799 and (v798.Parent and v799.Parent)) then
                        layLinks(u768, v798.Position, v799.Position, 0.3, 1, 0.2);
                    end;
                end;
            end;

            if u772 then
                local math_clamp_ret = math.clamp((v782 - 14) / 8, 0, 1);
                local math_clamp_ret2 = math.clamp((v782 - 96) / 28, 0, 1);
                local v800 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                local math_max_ret = math.max(0.05, 9 * u742 * v800);
                u772.Size = Vector3.new(0.06, math_max_ret, math_max_ret);
                u772.Transparency = 1 - 0.85 * v800;
            end;

            if u773 then
                local math_clamp_ret = math.clamp((v782 - 14) / 8, 0, 1);
                local math_clamp_ret2 = math.clamp((v782 - 72) / 12, 0, 1);
                local v801 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                u773.Width0 = 5 * u742 * v801;
                u773.Width1 = 7 * u742 * v801;
                u773.Enabled = v801 > 0.01;

                if u774 then
                    u774.Width0 = 8 * u742 * v801;
                    u774.Width1 = 11 * u742 * v801;
                    u774.Enabled = v801 > 0.01;
                end;
            end;
        end);

        if not success then
            warn("[GraveUnionFX] GraveUnionSplit", result);
            u781:Disconnect();
            u776();

            if u770 then
                u770();
            end;
        end;
    end);
    v754(1, function() -- Line: 2487
        -- upvalues: u726 (copy), u732 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u726:PlaySound("ChainRattle", u732);
        u726:PlaySound("CondemnChains", u732);
        local Position2 = u732.Position;
        local LookVector = u732.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v802 = holder("Charge", Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0), 1.4);
        burst(v802, {
            Glow = 2,
            Core = 2,
            Tongues = 12
        });

        if v802 then
            Debris:AddItem(v802, GameSpeed.Time(1));
        end;
    end);
    v754(13, function() -- Line: 2496
        -- upvalues: u728 (copy), holder (ref), u742 (copy), burst (ref), Debris (ref), GameSpeed (ref)
        local v803 = u728;

        if v803 then
            v803 = v803:FindFirstChild("Torso") or v803:FindFirstChild("UpperTorso") or (v803:FindFirstChild("HumanoidRootPart") or v803.PrimaryPart);
        end;

        if v803 then
            v803 = holder("Hit", v803.Position, 1.4 * u742);
        end;

        burst(v803, {
            Burst = 1,
            Shards = 10
        });

        if v803 then
            Debris:AddItem(v803, GameSpeed.Time(1.5));
        end;
    end);
    v754(14, function() -- Line: 2504
        -- upvalues: u726 (copy), u733 (copy), cracks (ref), u740 (copy), u732 (copy), u772 (ref), u42 (ref), u755 (copy), u742 (copy), u773 (ref), beamBetween (ref), u774 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u726:PlaySound("SoulwardenRise", u733);
        local CFrame_lookAt = CFrame.lookAt;
        local Position2 = u732.Position;
        local Position3 = u732.Position;
        local LookVector = u732.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        cracks(u740 + Vector3.new(0, 0.06, 0), CFrame_lookAt(Position2, Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0))).Rotation);
        local Neon = Enum.Material.Neon;
        local Cylinder = Enum.PartType.Cylinder;
        local Part = Instance.new("Part");
        Part.Name = "Sigil";
        Part.Shape = Cylinder or Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Neon or Enum.Material.Neon;
        Part.Color = u42;
        Part.Size = Vector3.new(0.06, 0.05, 0.05);
        Part.Transparency = 1;
        Part.Archivable = false;

        if Part then
            table.insert(u755, Part);
        end;

        u772 = Part;
        u772.CFrame = CFrame.new(u740 + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
        u772.Parent = workspace.Terrain;
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = u740;

        if Attachment then
            table.insert(u755, Attachment);
        end;

        local v804 = u740 + Vector3.new(0, 34 * u742, 0);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Archivable = false;
        Attachment2.Parent = workspace.Terrain;
        Attachment2.WorldPosition = v804;

        if Attachment2 then
            table.insert(u755, Attachment2);
        end;

        u773 = beamBetween("Grave", Attachment, Attachment2);
        u774 = beamBetween("GraveOuter", Attachment, Attachment2);
        local v805 = holder("Ground", u740 + Vector3.new(0, 0.15, 0), 2 * u742);
        burst(v805, {
            Ring = 1,
            Tongues = 16
        });

        if v805 then
            Debris:AddItem(v805, GameSpeed.Time(2));
        end;
    end);
    v754(22, function() -- Line: 2520
        -- upvalues: u726 (copy), u732 (copy), u771 (ref), standIn (ref), u728 (copy), u755 (copy), u770 (ref), hideLocally (ref)
        u726:PlaySoundOnBeat("GraveUnionSplit", u732, 0.8333333333333334);
        local v806 = standIn(u728);

        if v806 then
            table.insert(u755, v806);
        end;

        u771 = v806;
        u770 = hideLocally(u728);

        if u771 then
            local Animations = u771:FindFirstChild("Animations");
            local v807 = u771:FindFirstChildOfClass("Humanoid");

            if v807 then
                v807 = v807:FindFirstChildOfClass("Animator") or Instance.new("Animator", v807);
            end;

            if v807 and (Animations and (Animations:FindFirstChild("Idle") and (u771:GetAttribute("FuseMirrored") or 0) == 0)) then
                local v808 = v807:LoadAnimation(Animations.Idle);
                v808.Looped = true;
                v808:Play(0);
            end;
        end;
    end);
    v754(72, function() -- Line: 2536
        -- upvalues: u726 (copy), u732 (copy), u771 (ref), holder (ref), u764 (copy), u742 (copy), burst (ref), u740 (copy), Debris (ref), GameSpeed (ref), shockDome (ref), u36 (ref), u755 (copy), TweenService (ref)
        u726:PlaySound("ChainSnap", u732);
        u726:CameraShake(0.8, 0.35);

        if u771 and u771.Parent then
            u771:Destroy();
        end;

        local v809 = holder("Bolt", u764, 1.4 * u742);
        burst(v809, {
            Blast = 1,
            Shock = 2,
            Burst = 1,
            Shards = 24,
            Smoke = 6
        });
        local v810 = holder("Ground", u740 + Vector3.new(0, 0.15, 0), 2.2 * u742);
        burst(v810, {
            Ring = 2,
            Column = 2,
            Tongues = 20,
            Sparks = 24
        });

        for _, v in ipairs({ v809, v810 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(3));
            end;
        end;

        shockDome(u764, 14 * u742, 0.45, u36);
        local PointLight = Instance.new("PointLight");
        PointLight.Color = u36;
        PointLight.Range = 20;
        PointLight.Brightness = 2.5;
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = u764;

        if Attachment then
            table.insert(u755, Attachment);
        end;

        PointLight.Parent = Attachment;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(1), {
            Brightness = 0
        }):Play();
    end);
    v754(96, function() -- Line: 2561
        -- upvalues: u726 (copy), u732 (copy), u775 (ref), u757 (copy), u727 (copy), u728 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), u768 (ref), snapChain (ref), u758 (copy)
        u726:PlaySound("ChainSnap", u732);
        u775 = true;

        for _, v in ipairs(u757) do
            local Position2 = v.Home.Position;
            local v811 = { u727, u728, v.Copy };
            local RaycastParams_new_ret2 = RaycastParams.new();
            RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret2.FilterDescendantsInstances = v811;
            local v812 = workspace:Raycast(Position2 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret2);
            local v813 = holder("Ground", (v812 and v812.Position or Position2 - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.15, 0), 1);
            burst(v813, {
                Ring = 1,
                Sparks = 10
            });

            if v813 then
                Debris:AddItem(v813, GameSpeed.Time(1.5));
            end;
        end;

        if u768 then
            snapChain({
                Links = u768
            }, {
                Position = u757[1].Home.Position:Lerp(u757[2].Home.Position, 0.5)
            });
        end;

        for _, v in ipairs(u758) do
            v();
        end;

        for _, v in ipairs(u757) do
            if v.Copy.Parent then
                v.Copy:Destroy();
            end;
        end;
    end);
    v754(112, function() -- Line: 2586
        -- upvalues: u726 (copy), u732 (copy)
        u726:PlaySound("ChainRattle", u732);
    end);
end;

function v43.GraveUnionDrag(u814, p815, u816) -- Line: 2593
    -- upvalues: GameSpeed (copy), RunService (copy), newLinks (copy), layLinks (copy), cracks (copy), u42 (copy), holder (copy), burst (copy), Debris (copy), standIn (copy), hideLocally (copy), TweenService (copy)
    local u817;

    if u816 then
        u817 = u816:FindFirstChild("HumanoidRootPart") or u816.PrimaryPart;

        if not u817 then
            if u816 then
                u817 = u816:FindFirstChild("Torso") or u816:FindFirstChild("UpperTorso") or (u816:FindFirstChild("HumanoidRootPart") or u816.PrimaryPart);
            else
                u817 = u816;
            end;
        end;
    else
        u817 = u816;
    end;

    if not u817 then
        return;
    end;

    local u818;

    if p815 then
        u818 = p815:FindFirstChild("HumanoidRootPart") or p815.PrimaryPart;

        if not u818 then
            if p815 then
                u818 = p815:FindFirstChild("Torso") or p815:FindFirstChild("UpperTorso") or (p815:FindFirstChild("HumanoidRootPart") or p815.PrimaryPart);
            else
                u818 = p815;
            end;
        end;
    else
        u818 = p815;
    end;

    local Pivot = u816:GetPivot();
    local Position = u817.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u816, p815 };
    local v819 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local u820 = v819 and v819.Position or Position - Vector3.new(0, 3, 0);
    u816 = u816;
    local v821;

    if u816 then
        v821 = u816:FindFirstChild("Torso");
    end;

    local u822 = (v821 and v821.Size.Y / 2 or 1) / 1.9;
    local u823 = nil or GameSpeed.Clock();
    local u824 = {
        Frame = 1,
        Clock = u823
    };
    local u825 = nil;
    local u826 = nil;

    local function u829() -- Line: 212
        -- upvalues: GameSpeed (ref), u825 (copy), u826 (copy), u824 (copy), u823 (ref)
        local v827 = GameSpeed.Clock();

        if u825 and (u826 and not u824.Track) then
            local v828 = nil;

            for _, v in ipairs(u826:GetPlayingAnimationTracks()) do
                if v.Animation and (v.Animation.AnimationId == u825 and (not v828 or v.TimePosition < v828.TimePosition)) then
                    v828 = v;
                end;
            end;

            u824.Track = v828;
        end;

        local Track = u824.Track;

        if Track and (Track.IsPlaying and Track.Length > 0) then
            u824.Frame = math.max(u824.Frame, 1 + Track.TimePosition * 60);
            u824.Clock = v827;

            return u824.Frame;
        end;

        if not (u825 and (u826 and (not Track and v827 - u823 < 0.75))) then
            return u824.Frame + (v827 - u824.Clock) * 60;
        end;

        u824.Clock = v827;

        return 1;
    end;

    local u830 = {};
    local u831 = nil;
    local u832 = GameSpeed.Clock();
    local u833 = "GraveUnionDrag";

    local function v840(p834, p835, p836) -- Line: 242
        -- upvalues: u830 (copy), u831 (ref), RunService (ref), u829 (copy), u833 (copy), GameSpeed (ref), u832 (copy)
        table.insert(u830, {
            Frame = p834,
            Fn = p836 or p835
        });
        table.sort(u830, function(p837, p838) -- Line: 244
            return p837.Frame < p838.Frame;
        end);

        if not u831 then
            u831 = RunService.Heartbeat:Connect(function() -- Line: 246
                -- upvalues: u829 (ref), u830 (ref), u833 (ref), GameSpeed (ref), u832 (ref), u831 (ref)
                local v839 = u829();

                while u830[1] and u830[1].Frame <= v839 do
                    local table_remove_ret = table.remove(u830, 1);
                    task.spawn(function() -- Line: 250
                        -- upvalues: table_remove_ret (copy), u833 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u833, result);
                        end;
                    end);
                end;

                if not u830[1] or GameSpeed.Clock() - u832 > 15 then
                    u831:Disconnect();
                end;
            end);
        end;
    end;

    local u841 = {};

    local function _(p842) -- Line: 2605
        -- upvalues: u841 (copy)
        if p842 then
            table.insert(u841, p842);
        end;

        return p842;
    end;

    u814.FusedHidden = u814.FusedHidden or {};

    for _, v in ipairs(u814.FusedHidden[u816] or {}) do
        v();
    end;

    u814.FusedHidden[u816] = nil;
    local v843 = 3.2 * u822;
    local u844 = {};
    local u845 = {};
    local v846;

    if u816 then
        v846 = u816:FindFirstChild("Torso") or u816:FindFirstChild("UpperTorso") or (u816:FindFirstChild("HumanoidRootPart") or u816.PrimaryPart);
    else
        v846 = u816;
    end;

    for i = 1, 4 do
        local v847 = (i - 1) / 4 * 3.141592653589793 * 2 + 0.4;
        local v848 = math.cos(v847) * v843;
        local v849 = math.sin(v847) * v843;
        u844[i] = u820 + Vector3.new(v848, 0.1, v849);
        local v850 = math.ceil((v846 and (v846.Position - u844[i]).Magnitude or 6 * u822) / 0.7) + 2;
        u845[i] = newLinks((math.clamp(v850, 8, 30)));
        local _ = i;
    end;

    local u851 = nil;
    local u852 = nil;

    local function u853() -- Line: 2626
        -- upvalues: u845 (copy), u841 (copy)
        for _, v in ipairs(u845) do
            for _, v2 in ipairs(v) do
                if v2.Parent then
                    v2:Destroy();
                end;
            end;
        end;

        for _, v in ipairs(u841) do
            if v.Parent then
                v:Destroy();
            end;
        end;
    end;

    local u854 = nil;
    u854 = RunService.Heartbeat:Connect(function() -- Line: 2641
        -- upvalues: u829 (copy), u854 (ref), u853 (copy), u851 (ref), u816 (copy), u845 (copy), u820 (copy), u822 (copy), u844 (copy), layLinks (ref), Pivot (copy), u852 (ref)
        local success, result = pcall(function() -- Line: 2642
            -- upvalues: u829 (ref), u854 (ref), u853 (ref), u851 (ref), u816 (ref), u845 (ref), u820 (ref), u822 (ref), u844 (ref), layLinks (ref), Pivot (ref), u852 (ref)
            local v855 = u829();

            if v855 > 126 then
                u854:Disconnect();
                u853();

                return;
            end;

            local v856 = u851 or u816;

            if v856 then
                v856 = v856:FindFirstChild("Torso") or v856:FindFirstChild("UpperTorso") or (v856:FindFirstChild("HumanoidRootPart") or v856.PrimaryPart);
            end;

            if v855 < 84 then
                local math_clamp_ret = math.clamp((v855 - 6) / 10, 0, 1);
                local v857 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                local math_clamp_ret2 = math.clamp((v855 - 18) / 10, 0, 1);

                for i, v in ipairs(u845) do
                    local v858 = v856 and v856.Parent and v856.Position or u820;
                    local v859 = math.cos(i * 1.7) * 0.9 * u822;
                    local v860 = math.sin(i * 1.7) * 0.9 * u822;
                    local v861 = v858 + Vector3.new(v859, (i % 2 == 0 and 0.6 or -0.4) * u822, v860);
                    local v862 = u844[i];
                    layLinks(v, v862, v861, (0.9 - math_clamp_ret2 * 0.8) * (v862 - v861).Magnitude * 0.12, v857, 0.25);
                end;
            elseif u845[1][1] and u845[1][1].Transparency < 1 then
                for _, v in ipairs(u845) do
                    for _, v2 in ipairs(v) do
                        v2.Transparency = 1;
                    end;
                end;
            end;

            if u851 and u851.Parent then
                local math_clamp_ret = math.clamp((v855 - 24) / 60, 0, 1);
                local v863 = math.sin(v855 * 0.9) * 0.08 * (1 - math_clamp_ret);
                u851:PivotTo(Pivot * CFrame.new(0, -10 * u822 * math_clamp_ret * math_clamp_ret, 0) * CFrame.Angles(v863, 0, v863 * 0.6));
            end;

            if u852 then
                local math_clamp_ret = math.clamp((v855 - 1) / 8, 0, 1);
                local math_clamp_ret2 = math.clamp((v855 - 84) / 30, 0, 1);
                local v864 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                local math_max_ret = math.max(0.05, 9 * u822 * v864);
                u852.Size = Vector3.new(0.06, math_max_ret, math_max_ret);
                u852.Transparency = 1 - 0.85 * v864;
            end;
        end);

        if not success then
            warn("[GraveUnionFX] GraveUnionDrag", result);
            u854:Disconnect();
            u853();
        end;
    end);
    v840(1, function() -- Line: 2684
        -- upvalues: u814 (copy), u817 (copy), u818 (copy), Pivot (copy), cracks (ref), u820 (copy), u852 (ref), u42 (ref), u841 (copy), holder (ref), u822 (copy), burst (ref), Debris (ref), GameSpeed (ref)
        u814:PlaySound("SoulwardenRise", u817);
        local v865;

        if u818 then
            local CFrame_lookAt = CFrame.lookAt;
            local Position2 = u818.Position;
            local Position3 = u818.Position;
            local LookVector = u818.CFrame.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
            v865 = CFrame_lookAt(Position2, Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0))).Rotation or Pivot.Rotation;
        else
            v865 = Pivot.Rotation;
        end;

        cracks(u820 + Vector3.new(0, 0.06, 0), v865);
        local Neon = Enum.Material.Neon;
        local Cylinder = Enum.PartType.Cylinder;
        local Part = Instance.new("Part");
        Part.Name = "Sigil";
        Part.Shape = Cylinder or Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Neon or Enum.Material.Neon;
        Part.Color = u42;
        Part.Size = Vector3.new(0.06, 0.05, 0.05);
        Part.Transparency = 1;
        Part.Archivable = false;

        if Part then
            table.insert(u841, Part);
        end;

        u852 = Part;
        u852.CFrame = CFrame.new(u820 + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
        u852.Parent = workspace.Terrain;
        local v866 = holder("Ground", u820 + Vector3.new(0, 0.15, 0), 2 * u822);
        burst(v866, {
            Ring = 1,
            Tongues = 16
        });

        if v866 then
            Debris:AddItem(v866, GameSpeed.Time(2));
        end;
    end);
    v840(6, function() -- Line: 2697
        -- upvalues: u814 (copy), u817 (copy)
        u814:PlaySound("GraveUnionDrag", u817);
        u814:PlaySound("CondemnChains", u817);
    end);
    v840(16, function() -- Line: 2701
        -- upvalues: u816 (copy), holder (ref), u822 (copy), burst (ref), Debris (ref), GameSpeed (ref)
        local v867 = u816;

        if v867 then
            v867 = v867:FindFirstChild("Torso") or v867:FindFirstChild("UpperTorso") or (v867:FindFirstChild("HumanoidRootPart") or v867.PrimaryPart);
        end;

        if v867 then
            v867 = holder("Hit", v867.Position, 1.4 * u822);
        end;

        burst(v867, {
            Burst = 1,
            Shards = 10
        });

        if v867 then
            Debris:AddItem(v867, GameSpeed.Time(1.5));
        end;
    end);
    v840(18, function() -- Line: 2709
        -- upvalues: u851 (ref), standIn (ref), u816 (copy), u841 (copy), hideLocally (ref)
        local v868 = standIn(u816);

        if v868 then
            table.insert(u841, v868);
        end;

        u851 = v868;
        hideLocally(u816);

        if u851 then
            local Animations = u851:FindFirstChild("Animations");
            local v869 = u851:FindFirstChildOfClass("Humanoid");

            if v869 then
                v869 = v869:FindFirstChildOfClass("Animator") or Instance.new("Animator", v869);
            end;

            if v869 and (Animations and (Animations:FindFirstChild("Idle") and (u851:GetAttribute("FuseMirrored") or 0) == 0)) then
                local v870 = v869:LoadAnimation(Animations.Idle);
                v870.Looped = true;
                v870:Play(0);
            end;
        end;
    end);
    v840(84, function() -- Line: 2723
        -- upvalues: u814 (copy), u817 (copy), u851 (ref), holder (ref), u820 (copy), u822 (copy), burst (ref), Debris (ref), GameSpeed (ref), u42 (ref), u841 (copy), TweenService (ref)
        u814:PlaySound("SoulwardenSnap", u817);
        u814:CameraShake(0.5, 0.25);

        if u851 and u851.Parent then
            u851:Destroy();
        end;

        local v871 = holder("Ground", u820 + Vector3.new(0, 0.15, 0), 2 * u822);
        burst(v871, {
            Ring = 1,
            Tongues = 12,
            Sparks = 16
        });

        if v871 then
            Debris:AddItem(v871, GameSpeed.Time(2));
        end;

        local PointLight = Instance.new("PointLight");
        PointLight.Color = u42;
        PointLight.Range = 16;
        PointLight.Brightness = 2;
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = u820 + Vector3.new(0, 1, 0);

        if Attachment then
            table.insert(u841, Attachment);
        end;

        PointLight.Parent = Attachment;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.8), {
            Brightness = 0
        }):Play();
    end);
end;

local u872 = setmetatable({}, {
    __mode = "k"
});
local u873 = {
    Script = true,
    LocalScript = true,
    Humanoid = true,
    ParticleEmitter = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true,
    Highlight = true,
    Attachment = true,
    BillboardGui = true,
    Beam = true,
    Trail = true,
    Sound = true
};
local u874 = {};
local v875 = {
    Start = 0.8,
    Back = 0.7,
    Up = 0.35,
    Light = 1.2
};
local _, v876, v877 = Color3.fromRGB(122, 172, 228):ToHSV();
local v878;

if v876 < 0.08 then
    v878 = Color3.fromHSV(0.39, math.min(1, v876 + 0.1), v877);
else
    v878 = Color3.fromHSV(0.39, math.clamp(v876 * 0.9, 0, 1), v877);
end;

v875.Colour = v878;
local _, v879, v880 = Color3.fromRGB(64, 98, 150):ToHSV();
local v881;

if v879 < 0.08 then
    v881 = Color3.fromHSV(0.39, math.min(1, v879 + 0.1), v880);
else
    v881 = Color3.fromHSV(0.39, math.clamp(v879 * 0.9, 0, 1), v880);
end;

v875.Smoke = v881;
u874.Colossus = v875;
local v882 = {
    Start = 0.75,
    Back = 1,
    Up = 0.45,
    Light = 0.8
};
local _, v883, v884 = Color3.fromRGB(70, 110, 190):ToHSV();
local v885;

if v883 < 0.08 then
    v885 = Color3.fromHSV(0.39, math.min(1, v883 + 0.1), v884);
else
    v885 = Color3.fromHSV(0.39, math.clamp(v883 * 0.9, 0, 1), v884);
end;

v882.Colour = v885;
local _, v886, v887 = Color3.fromRGB(28, 44, 82):ToHSV();
local v888;

if v886 < 0.08 then
    v888 = Color3.fromHSV(0.39, math.min(1, v886 + 0.1), v887);
else
    v888 = Color3.fromHSV(0.39, math.clamp(v886 * 0.9, 0, 1), v887);
end;

v882.Smoke = v888;
u874.Reaper = v882;
local v889 = {
    Start = 0.78,
    Back = 0.85,
    Up = 0.4,
    Light = 1
};
local _, v890, v891 = Color3.fromRGB(96, 150, 214):ToHSV();
local v892;

if v890 < 0.08 then
    v892 = Color3.fromHSV(0.39, math.min(1, v890 + 0.1), v891);
else
    v892 = Color3.fromHSV(0.39, math.clamp(v890 * 0.9, 0, 1), v891);
end;

v889.Colour = v892;
local _, v893, v894 = Color3.fromRGB(40, 64, 112):ToHSV();
local v895;

if v893 < 0.08 then
    v895 = Color3.fromHSV(0.39, math.min(1, v893 + 0.1), v894);
else
    v895 = Color3.fromHSV(0.39, math.clamp(v893 * 0.9, 0, 1), v894);
end;

v889.Smoke = v895;
u874.Weaver = v889;

local function auraNseq(...) -- Line: 2758
    local v896 = { ... };
    local v897 = {};

    for i = 1, #v896, 2 do
        table.insert(v897, NumberSequenceKeypoint.new(v896[i], v896[i + 1]));
        local _ = i;
    end;

    return NumberSequence.new(v897);
end;

local function megaVisible(p898, p899) -- Line: 2767
    local v900;

    if p898.Parent == nil or (p899.Parent == nil or (p899.LocalTransparencyModifier >= 0.5 or (p898:GetAttribute("Health") or 1) <= 0)) then
        v900 = false;
    else
        v900 = not p898:GetAttribute("SoulSnuffed") and not p898:GetAttribute("SoulFused");
    end;

    return v900;
end;

local function spawnEcho(p901, u902, p903) -- Line: 2771
    -- upvalues: u873 (copy), RunService (copy), GameSpeed (copy)
    local Archivable = p901.Archivable;
    p901.Archivable = true;
    local u904 = p901:Clone();
    p901.Archivable = Archivable;

    if not u904 then
        return;
    end;

    u904.Name = "MegaEcho";

    for _, descendant in ipairs(u904:GetDescendants()) do
        if u873[descendant.ClassName] or descendant.Name == "Hem" then
            descendant:Destroy();
        end;
    end;

    local u905 = {};

    for _, descendant in ipairs(u904:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.CastShadow = false;
            descendant.LocalTransparencyModifier = 0;

            if descendant.Transparency < 1 then
                descendant.Color = u902.Colour;
                descendant.Material = Enum.Material.Neon;
                descendant.Transparency = u902.Start;
                table.insert(u905, descendant);
            end;
        elseif descendant:IsA("Decal") then
            descendant:Destroy();
        end;
    end;

    u904.Parent = workspace.Terrain;
    local Pivot = u904:GetPivot();
    local u906 = Pivot.LookVector * -u902.Back * p903 + Vector3.new(0, u902.Up * p903, 0);
    local u907 = 0;
    local u908 = nil;
    u908 = RunService.Heartbeat:Connect(function(p909) -- Line: 2809
        -- upvalues: u907 (ref), GameSpeed (ref), u902 (copy), u904 (copy), u908 (ref), Pivot (copy), u906 (copy), u905 (copy)
        u907 = u907 + p909 * GameSpeed.Get();
        local math_clamp_ret = math.clamp(u907 / (u902.Life or 0.7), 0, 1);

        if not u904.Parent or math_clamp_ret >= 1 then
            u908:Disconnect();
            u904:Destroy();

            return;
        end;

        u904:PivotTo(Pivot + u906 * (1 - (1 - math_clamp_ret) ^ 2));
        local v910 = u902.Start + (1 - u902.Start) * math_clamp_ret;

        for _, v in ipairs(u905) do
            v.Transparency = v910;
        end;
    end);
end;

function v43.MegaAura(p911, u912) -- Line: 2826
    -- upvalues: u872 (copy), u874 (copy), FX (copy), auraNseq (copy), RunService (copy), megaVisible (copy), GameSpeed (copy), spawnEcho (copy)
    if not u912 or u872[u912] then
        return;
    end;

    u872[u912] = true;
    task.spawn(function() -- Line: 2831
        -- upvalues: u912 (copy), u872 (ref), u874 (ref), FX (ref), auraNseq (ref), RunService (ref), megaVisible (ref), GameSpeed (ref), spawnEcho (ref)
        local Torso_Soul = u912:WaitForChild("Torso_Soul", 5);

        if not (Torso_Soul and u912.Parent) then
            u872[u912] = nil;

            return;
        end;

        local v913 = u912:GetAttribute("SoulMega") or (u912:GetAttribute("MegaMinion") == "ChainWeaver" and "Weaver" or nil);
        local v914;

        if v913 == "Reaper" then
            v914 = true;
        elseif v913 == nil and u912:FindFirstChild("Torso_SoulDark") ~= nil then
            v914 = u912:FindFirstChild("Torso_SoulBone") == nil;
        else
            v914 = false;
        end;

        local u915 = u874[v913 == "Weaver" and "Weaver" or (v914 and "Reaper" or "Colossus")];
        local u916 = (u912:GetScale() or 1.9) / 1.9;
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "MegaAuraPoint";
        Attachment.Archivable = false;
        Attachment.Position = Vector3.new(0, -Torso_Soul.Size.Y * 0.5, 0);
        Attachment.Parent = Torso_Soul;
        local u917 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit") and FX.SoulLich:FindFirstChild("Kit").Hit:FindFirstChild("Smoke");

        if u917 then
            u917 = u917:Clone();
        end;

        if u917 then
            u917.Name = "MegaAuraSmoke";
            u917.Archivable = false;
            u917.Enabled = false;
            u917.LockedToPart = false;
            u917.LightInfluence = 0;
            u917.Rate = 8;
            u917.Lifetime = NumberRange.new(1.4, 2);
            u917.Speed = NumberRange.new(0.5 * u916, 1 * u916);
            u917.EmissionDirection = Enum.NormalId.Bottom;
            u917.SpreadAngle = Vector2.new(40, 40);
            u917.Acceleration = Vector3.new(0, 0, 0);
            u917.Size = auraNseq(0, 1.5 * u916, 1, 3 * u916);
            u917.Transparency = auraNseq(0, 0.6, 1, 1);
            u917.Color = ColorSequence.new(u915.Smoke);
            u917.LightEmission = 0.1;
            u917.Parent = Attachment;
        end;

        local PointLight = Instance.new("PointLight");
        PointLight.Name = "MegaAuraLight";
        PointLight.Archivable = false;
        PointLight.Color = u915.Colour;
        PointLight.Range = 12 * u916;
        PointLight.Brightness = u915.Light;
        PointLight.Enabled = false;
        PointLight.Parent = Torso_Soul;
        local u918 = nil;
        local u919 = 0;
        local u920 = nil;
        u920 = RunService.Heartbeat:Connect(function(p921) -- Line: 2877
            -- upvalues: u912 (ref), Torso_Soul (copy), u920 (ref), u872 (ref), megaVisible (ref), u918 (ref), PointLight (copy), u917 (copy), u919 (ref), GameSpeed (ref), spawnEcho (ref), u915 (copy), u916 (copy)
            if not (u912.Parent and Torso_Soul.Parent) then
                u920:Disconnect();
                u872[u912] = nil;

                return;
            end;

            local v922 = megaVisible(u912, Torso_Soul);

            if v922 ~= u918 then
                u918 = v922;
                PointLight.Enabled = v922;

                if u917 then
                    u917.Enabled = v922;
                end;
            end;

            if not v922 then
                u919 = 0;

                return;
            end;

            u919 = u919 + p921 * GameSpeed.Get();

            if u919 >= 1.1 then
                u919 = 0;
                spawnEcho(u912, u915, u916);
            end;
        end);
    end);
end;

local u923 = setmetatable({}, {
    __mode = "k"
});
local u924 = {
    Start = 0.9,
    Back = 0.45,
    Up = 0.15,
    Life = 0.55
};
local _, v925, v926 = Color3.fromRGB(122, 172, 228):ToHSV();
local v927;

if v925 < 0.08 then
    v927 = Color3.fromHSV(0.39, math.min(1, v925 + 0.1), v926);
else
    v927 = Color3.fromHSV(0.39, math.clamp(v925 * 0.9, 0, 1), v926);
end;

u924.Colour = v927;

function v43.SummonEcho(p928, u929) -- Line: 2908
    -- upvalues: u923 (copy), RunService (copy), megaVisible (copy), GameSpeed (copy), spawnEcho (copy), u924 (copy)
    if not u929 or u923[u929] then
        return;
    end;

    u923[u929] = true;
    task.spawn(function() -- Line: 2913
        -- upvalues: u929 (copy), RunService (ref), u923 (ref), megaVisible (ref), GameSpeed (ref), spawnEcho (ref), u924 (ref)
        local Torso_Soul = u929:WaitForChild("Torso_Soul", 5);
        local v930 = 0;

        while Torso_Soul and (u929.Parent and (not u929:GetAttribute("SoulSummon") and v930 < 3)) do
            v930 = v930 + task.wait(0.2);
        end;

        if not (Torso_Soul and (u929.Parent and (u929:GetAttribute("SoulSummon") and not (u929:GetAttribute("MegaMinion") or (u929:GetAttribute("SoulMega") or u929:GetAttribute("SoulKind") == "Mega"))))) then
            return;
        end;

        local u931 = u929:GetScale() or 1;
        local u932 = math.random() * 2.4;
        local u933 = nil;
        u933 = RunService.Heartbeat:Connect(function(p934) -- Line: 2925
            -- upvalues: u929 (ref), Torso_Soul (copy), u933 (ref), u923 (ref), megaVisible (ref), u932 (ref), GameSpeed (ref), spawnEcho (ref), u924 (ref), u931 (copy)
            if not (u929.Parent and Torso_Soul.Parent) then
                u933:Disconnect();
                u923[u929] = nil;

                return;
            end;

            if u929:GetAttribute("Dead") or not megaVisible(u929, Torso_Soul) then
                u932 = 0;

                return;
            end;

            u932 = u932 + p934 * GameSpeed.Get();

            if u932 >= 2.4 then
                u932 = 0;
                spawnEcho(u929, u924, u931);
            end;
        end);
    end);
end;

local _, v935, v936 = Color3.fromRGB(110, 170, 235):ToHSV();
local u937;

if v935 < 0.08 then
    u937 = Color3.fromHSV(0.39, math.min(1, v935 + 0.1), v936);
else
    u937 = Color3.fromHSV(0.39, math.clamp(v935 * 0.9, 0, 1), v936);
end;

local _, v938, v939 = Color3.fromRGB(110, 170, 245):ToHSV();
local u940;

if v938 < 0.08 then
    u940 = Color3.fromHSV(0.39, math.min(1, v938 + 0.1), v939);
else
    u940 = Color3.fromHSV(0.39, math.clamp(v938 * 0.9, 0, 1), v939);
end;

local u941 = {
    L = { "LashL2_Soul", "LashL3_Soul", "LashL4_Soul", "LashLFang_Soul" },
    R = { "LashR2_Soul", "LashR3_Soul", "LashR4_Soul", "LashRFang_Soul" }
};

local function weaverLinkTemplate() -- Line: 2950
    -- upvalues: FX (copy)
    local v942 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("ChainLink");

    return v942;
end;

local function weaverTurn(p943, p944) -- Line: 2954
    local v945 = p943:Cross(p944);
    local v946 = p943:Dot(p944);
    local math_clamp_ret = math.clamp(v946, -1, 1);

    if v945.Magnitude < 0.0001 then
        return math_clamp_ret > 0 and CFrame.new() or CFrame.fromAxisAngle(Vector3.new(0, 1, 0), 3.141592653589793);
    end;

    return CFrame.fromAxisAngle(v945.Unit, (math.acos(math_clamp_ret)));
end;

local function weaverChain(p947, p948) -- Line: 2963
    -- upvalues: FX (copy), chain3dRestOf (copy), chain3dSegment (copy), chain3dLay (copy), u940 (copy)
    return {
        Links = {},
        Scale = p947,
        Fast = p948,

        Lay = function(p949, u950, u951) -- Line: 2965, Name: Lay
            -- upvalues: FX (ref), chain3dRestOf (ref), chain3dSegment (ref), chain3dLay (ref), u940 (ref)
            local v952 = u951 - u950;
            local v953 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Chain3D");

            if v953 then
                v953 = v953:FindFirstChild("ChainSegment");
            end;

            if v953 and chain3dRestOf() then
                local v954;

                if v952.Magnitude > 0.05 then
                    local Magnitude = v952.Magnitude;
                    local v955 = chain3dRestOf();

                    if v955 then
                        local math_floor_ret = math.floor(Magnitude / v955.Span + 0.5);
                        v954 = math.clamp(math_floor_ret, 1, 10) or 0;
                    else
                        v954 = 0;
                    end;

                    if not v954 then
                        v954 = 0;
                    end;
                else
                    v954 = 0;
                end;

                while true do
                    local v956 = #p949.Links < v954 and chain3dSegment(workspace);

                    if not v956 then
                        break;
                    end;

                    table.insert(p949.Links, v956);
                end;

                local v957 = {};

                for i, v in ipairs(p949.Links) do
                    if i <= v954 then
                        table.insert(v957, v);
                    else
                        v.Transparency = 1;
                    end;
                end;

                if #v957 > 0 then
                    chain3dLay(v957, function(p958) -- Line: 2985
                        -- upvalues: u950 (copy), u951 (copy)
                        return u950:Lerp(u951, p958);
                    end, 1, p949.Fast);
                end;

                return;
            end;

            local Magnitude = v952.Magnitude;
            local v959 = 0.38 * p949.Scale;
            local v960;

            if Magnitude > 0.05 then
                local math_floor_ret = math.floor(Magnitude / v959);
                v960 = math.max(1, math_floor_ret) or 0;
            else
                v960 = 0;
            end;

            local v961 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("ChainLink");

            while #p949.Links < v960 and v961 do
                local v962 = v961:Clone();
                v962.Archivable = false;
                v962.Anchored = true;
                v962.CanCollide = false;
                v962.CanQuery = false;
                v962.CanTouch = false;
                v962.CastShadow = false;
                v962.Size = Vector3.new(0.34, 0.54, 0.08) * p949.Scale;
                v962.Color = u940;
                v962.Material = Enum.Material.Neon;
                v962.Transparency = 0;
                v962.Parent = workspace;
                table.insert(p949.Links, v962);
            end;

            if v960 == 0 then
                for _, v in ipairs(p949.Links) do
                    v.Transparency = 1;
                end;

                return;
            end;

            local Unit = v952.Unit;
            local v963 = math.abs(Unit.Y) < 0.95 and Unit:Cross(Vector3.new(0, 1, 0)).Unit or Unit:Cross(Vector3.new(1, 0, 0)).Unit;

            for i, v in ipairs(p949.Links) do
                if i <= v960 then
                    local CFrame_fromMatrix_ret = CFrame.fromMatrix(u950 + Unit * (i - 0.5) * v959, v963, Unit);

                    if i % 2 == 0 then
                        CFrame_fromMatrix_ret = CFrame_fromMatrix_ret * CFrame.Angles(0, 1.5707963267948966, 0);
                    end;

                    v.CFrame = CFrame_fromMatrix_ret;
                    v.Transparency = 0;
                else
                    v.Transparency = 1;
                end;
            end;
        end,

        Destroy = function(p964) -- Line: 3032, Name: Destroy
            for _, v in ipairs(p964.Links) do
                v:Destroy();
            end;

            p964.Links = {};
        end
    };
end;

local function weaverHook(p965, p966, p967, p968) -- Line: 3041
    -- upvalues: weaverTurn (copy)
    local v969 = p965:FindFirstChild(p967 or "Lash" .. p966 .. "Fang_Soul");
    local v970 = p965:FindFirstChild(p968 or "Lash" .. p966 .. "Fang");

    if not (v969 and v970) then
        return nil;
    end;

    local u971 = v970.CFrame:ToObjectSpace(v969.CFrame);
    local v972 = v970.CFrame:VectorToObjectSpace(v969.Position - v970.Position);
    local u973 = v972.Magnitude > 0.001 and v972.Unit or Vector3.new(1, 0, 0);
    local Archivable = v969.Archivable;
    v969.Archivable = true;
    local u974 = v969:Clone();
    v969.Archivable = Archivable;

    for _, child in ipairs(u974:GetChildren()) do
        child:Destroy();
    end;

    u974.Archivable = false;
    u974.Anchored = true;
    u974.CanCollide = false;
    u974.CanQuery = false;
    u974.CanTouch = false;
    u974.LocalTransparencyModifier = 0;
    u974.Transparency = 0;
    u974.Parent = workspace;

    return {
        Part = u974,

        Place = function(p975, p976, p977) -- Line: 3066, Name: Place
            -- upvalues: weaverTurn (ref), u973 (ref), u974 (copy), u971 (copy)
            if p977.Magnitude < 0.001 then
                return;
            end;

            u974.CFrame = CFrame.new(p976) * weaverTurn(u973, p977.Unit) * u971;
        end
    };
end;

local u978 = { 1, 3, 5 };

local function weaverTendrilHide(p979, p980, p981) -- Line: 3078
    local v982 = p979:FindFirstChild("Tendril" .. p980 .. "C_Soul");

    if v982 then
        v982.LocalTransparencyModifier = p981 and 1 or 0;
    end;
end;

local function weaverHide(p983, p984, p985) -- Line: 3085
    -- upvalues: u941 (copy)
    for _, v in ipairs(u941[p984]) do
        local v986 = p983:FindFirstChild(v);

        if v986 then
            v986.LocalTransparencyModifier = p985 and 1 or 0;
        end;
    end;
end;

function v43.WeaverFangLash(u987, u988, p989, p990) -- Line: 3094
    -- upvalues: GameSpeed (copy), RunService (copy), u941 (copy), weaverChain (copy), weaverHook (copy), holder (copy), burst (copy), Debris (copy)
    local u991;

    if u988 then
        u991 = u988:FindFirstChild("HumanoidRootPart") or u988.PrimaryPart;

        if not u991 then
            if u988 then
                u991 = u988:FindFirstChild("Torso") or u988:FindFirstChild("UpperTorso") or (u988:FindFirstChild("HumanoidRootPart") or u988.PrimaryPart);
            else
                u991 = u988;
            end;
        end;
    else
        u991 = u988;
    end;

    local u992;

    if p989 then
        u992 = p989:FindFirstChild("Torso") or p989:FindFirstChild("UpperTorso") or (p989:FindFirstChild("HumanoidRootPart") or p989.PrimaryPart);
    else
        u992 = p989;
    end;

    local v993 = p990 or p989;

    if v993 then
        v993 = v993:FindFirstChild("Torso") or v993:FindFirstChild("UpperTorso") or (v993:FindFirstChild("HumanoidRootPart") or v993.PrimaryPart);
    end;

    if not (u991 and u992) then
        return;
    end;

    local v994 = v993 or u992;
    local u995 = u988:GetScale() or 2;
    local u996 = nil or GameSpeed.Clock();
    local u997;

    if u988 then
        u997 = u988:FindFirstChild("Animations");
    else
        u997 = u988;
    end;

    if u997 then
        u997 = u997:FindFirstChild("FangLash");
    end;

    if u997 then
        u997 = u997.AnimationId;
    end;

    u988 = u988;
    local u998;

    if u988 then
        u998 = u988:FindFirstChildOfClass("Humanoid");
    else
        u998 = u988;
    end;

    if u998 then
        u998 = u998:FindFirstChildOfClass("Animator");
    end;

    local u999 = {
        Frame = 1,
        Clock = u996
    };

    local function u1002() -- Line: 212
        -- upvalues: GameSpeed (ref), u997 (copy), u998 (copy), u999 (copy), u996 (ref)
        local v1000 = GameSpeed.Clock();

        if u997 and (u998 and not u999.Track) then
            local v1001 = nil;

            for _, v in ipairs(u998:GetPlayingAnimationTracks()) do
                if v.Animation and (v.Animation.AnimationId == u997 and (not v1001 or v.TimePosition < v1001.TimePosition)) then
                    v1001 = v;
                end;
            end;

            u999.Track = v1001;
        end;

        local Track = u999.Track;

        if Track and (Track.IsPlaying and Track.Length > 0) then
            u999.Frame = math.max(u999.Frame, 1 + Track.TimePosition * 60);
            u999.Clock = v1000;

            return u999.Frame;
        end;

        if not (u997 and (u998 and (not Track and v1000 - u996 < 0.75))) then
            return u999.Frame + (v1000 - u999.Clock) * 60;
        end;

        u999.Clock = v1000;

        return 1;
    end;

    local u1003 = {};
    local u1004 = nil;
    local u1005 = GameSpeed.Clock();
    local u1006 = "WeaverFangLash";

    local function v1013(p1007, p1008, p1009) -- Line: 242
        -- upvalues: u1003 (copy), u1004 (ref), RunService (ref), u1002 (copy), u1006 (copy), GameSpeed (ref), u1005 (copy)
        table.insert(u1003, {
            Frame = p1007,
            Fn = p1009 or p1008
        });
        table.sort(u1003, function(p1010, p1011) -- Line: 244
            return p1010.Frame < p1011.Frame;
        end);

        if not u1004 then
            u1004 = RunService.Heartbeat:Connect(function() -- Line: 246
                -- upvalues: u1002 (ref), u1003 (ref), u1006 (ref), GameSpeed (ref), u1005 (ref), u1004 (ref)
                local v1012 = u1002();

                while u1003[1] and u1003[1].Frame <= v1012 do
                    local table_remove_ret = table.remove(u1003, 1);
                    task.spawn(function() -- Line: 250
                        -- upvalues: table_remove_ret (copy), u1006 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u1006, result);
                        end;
                    end);
                end;

                if not u1003[1] or GameSpeed.Clock() - u1005 > 15 then
                    u1004:Disconnect();
                end;
            end);
        end;
    end;

    local u1014 = {
        {
            Side = "R",
            Spread = 0,
            Target = u992
        },
        {
            Side = "L",
            Target = v994,
            Spread = u992 == v994 and 0.6 or 0
        }
    };
    local u1015 = nil;

    local function startOf(p1016) -- Line: 3109
        -- upvalues: u988 (copy), u991 (copy)
        local v1017 = u988:FindFirstChild("Lash" .. p1016.Side .. "2");

        return v1017 and v1017.Position or u991.Position;
    end;

    local function goalOf(p1018) -- Line: 3113
        -- upvalues: u988 (copy), u991 (copy), u995 (copy)
        local Target = p1018.Target;

        if not Target.Parent then
            return p1018.Last;
        end;

        local v1019 = u988:FindFirstChild("Lash" .. p1018.Side .. "2");
        local v1020 = ((v1019 and v1019.Position or u991.Position) - Target.Position) * Vector3.new(1, 0, 1);
        local v1021 = v1020.Magnitude > 0.01 and v1020.Unit or Vector3.new(0, 0, 1);
        local Vector3_new_ret = Vector3.new(-v1021.Z, 0, v1021.X);
        p1018.Last = Target.Position + v1021 * 0.45 * (u995 / 2) + Vector3_new_ret * p1018.Spread * (p1018.Side == "L" and 1 or -1);

        return p1018.Last;
    end;

    local function lay(p1022) -- Line: 3125
        -- upvalues: u1014 (copy), u988 (copy), u991 (copy), goalOf (copy)
        for _, v in ipairs(u1014) do
            if v.Chain then
                local v1023 = u988:FindFirstChild("Lash" .. v.Side .. "2");
                local v1024 = v1023 and v1023.Position or u991.Position;
                local v1025 = goalOf(v) or v1024;
                local v1026 = v1024:Lerp(v1025, (math.clamp(p1022, 0, 1)));
                v.Chain:Lay(v1024, v1026);

                if v.Hook then
                    v.Hook:Place(v1026, v1025 - v1024);
                end;
            end;
        end;
    end;

    local u1027 = {
        Reach = 0
    };
    v1013(93, function() -- Line: 3139
        -- upvalues: u987 (copy), u991 (copy)
        u987:PlaySoundOnBeat("WeaverFangLash", u991, 0.11666666666666667);
    end);
    v1013(95, function() -- Line: 3142
        -- upvalues: u1014 (copy), u988 (copy), u941 (ref), weaverChain (ref), u995 (copy), weaverHook (ref), u1015 (ref), RunService (ref), u1002 (copy), u1027 (copy), lay (copy)
        for _, v in ipairs(u1014) do
            local v1028 = u988;
            local v1029 = v;

            for _, v2 in ipairs(u941[v.Side]) do
                local v1030 = v1028:FindFirstChild(v2);

                if v1030 then
                    v1030.LocalTransparencyModifier = 1;
                end;
            end;

            v1029.Chain = weaverChain(u995 / 2);
            v1029.Hook = weaverHook(u988, v1029.Side);
        end;

        u1015 = RunService.Heartbeat:Connect(function() -- Line: 3148
            -- upvalues: u1002 (ref), u1027 (ref), lay (ref)
            local v1031 = u1002();

            if v1031 < 100 then
                u1027.Reach = (v1031 - 95) / 5;
            elseif v1031 < 135 then
                u1027.Reach = 1;
            elseif v1031 < 150 then
                u1027.Reach = 1 - (v1031 - 135) / 15;
            else
                u1027.Reach = 0;
            end;

            lay(u1027.Reach);
        end);
    end);
    v1013(100, function() -- Line: 3162
        -- upvalues: u987 (copy), u992 (copy), u1014 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u987:PlaySound("CondemnChains", u992);
        u987:CameraShake(0.45, 0.2);
        local v1032 = {};

        for _, v in ipairs(u1014) do
            local Target = v.Target;

            if Target.Parent and not v1032[Target] then
                v1032[Target] = true;
                local v1033 = holder("Hit", Target.Position, 1.3);
                burst(v1033, {
                    Slash = 1,
                    Burst = 1,
                    Shards = 14,
                    Smoke = 4
                });

                if v1033 then
                    Debris:AddItem(v1033, GameSpeed.Time(1.6));
                end;
            end;
        end;
    end);
    v1013(135, function() -- Line: 3178
        -- upvalues: u987 (copy), u991 (copy)
        u987:PlaySound("ChainRattle", u991);
    end);
    v1013(150, function() -- Line: 3181
        -- upvalues: u1015 (ref), u1014 (copy), u988 (copy), u941 (ref)
        if u1015 then
            u1015:Disconnect();
        end;

        for _, v in ipairs(u1014) do
            if v.Chain then
                v.Chain:Destroy();
            end;

            if v.Hook then
                v.Hook.Part:Destroy();
            end;

            local v1034 = u988;

            for _, v2 in ipairs(u941[v.Side]) do
                local v1035 = v1034:FindFirstChild(v2);

                if v1035 then
                    v1035.LocalTransparencyModifier = 0;
                end;
            end;
        end;
    end);
    task.delay(GameSpeed.Time(6), function() -- Line: 3195
        -- upvalues: u1015 (ref), u1014 (copy), u988 (copy), u941 (ref)
        if u1015 and u1015.Connected then
            u1015:Disconnect();

            for _, v in ipairs(u1014) do
                if v.Chain then
                    v.Chain:Destroy();
                end;

                if v.Hook and v.Hook.Part.Parent then
                    v.Hook.Part:Destroy();
                end;

                local v1036 = u988;

                for _, v2 in ipairs(u941[v.Side]) do
                    local v1037 = v1036:FindFirstChild(v2);

                    if v1037 then
                        v1037.LocalTransparencyModifier = 0;
                    end;
                end;
            end;
        end;
    end);
end;

function v43.WeaverHaloReel(u1038, u1039, p1040) -- Line: 3211
    -- upvalues: GameSpeed (copy), weaverChain (copy), RunService (copy), u937 (copy), u978 (copy), weaverHook (copy), holder (copy), burst (copy), Debris (copy)
    local u1041;

    if u1039 then
        u1041 = u1039:FindFirstChild("Halo");
    else
        u1041 = u1039;
    end;

    local u1042;

    if u1039 then
        u1042 = u1039:FindFirstChild("HumanoidRootPart") or u1039.PrimaryPart;

        if not u1042 then
            if u1039 then
                u1042 = u1039:FindFirstChild("Torso") or u1039:FindFirstChild("UpperTorso") or (u1039:FindFirstChild("HumanoidRootPart") or u1039.PrimaryPart);
            else
                u1042 = u1039;
            end;
        end;
    else
        u1042 = u1039;
    end;

    if not (u1041 and u1042) then
        return;
    end;

    local u1043 = typeof(p1040) == "Instance" and { p1040 } or p1040;
    local u1044 = u1039:GetScale() or 2;
    local u1045 = GameSpeed.Clock();

    local function now() -- Line: 3222
        -- upvalues: GameSpeed (ref), u1045 (copy)
        return GameSpeed.Clock() - u1045;
    end;

    local u1046 = {
        Char = u1039,
        Chains = {}
    };
    u1038.WeaverWarm = u1046;
    task.spawn(function() -- Line: 3227
        -- upvalues: u1043 (ref), u1042 (copy), u1044 (copy), u1046 (copy), u1038 (copy), weaverChain (ref), RunService (ref)
        local v1047 = math.min(#(u1043 or {}), 4) * 14;
        local Position = u1042.Position;
        local v1048 = 0;

        for _, v in ipairs(u1043 or {}) do
            local v1049;

            if v then
                v1049 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;

                if not v1049 then
                    if v then
                        v1049 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
                    else
                        v1049 = v;
                    end;
                end;
            else
                v1049 = v;
            end;

            if v1049 then
                v1048 = math.max(v1048, (v1049.Position - Position).Magnitude);
            end;
        end;

        local math_max_ret = math.max(v1048 * 1.2, 8 * u1044);
        task.wait();

        while #u1046.Chains < v1047 and (u1038.WeaverWarm == u1046 and u1042.Parent) do
            local v1050 = weaverChain(u1044 / 2, true);
            v1050:Lay(Position, Position + Vector3.new(0, 0, math_max_ret));
            v1050:Lay(Position, Position);
            table.insert(u1046.Chains, v1050);
            RunService.Heartbeat:Wait();
        end;
    end);
    task.delay(GameSpeed.Time(2.4), function() -- Line: 3247
        -- upvalues: u1038 (copy), u1046 (copy)
        if u1038.WeaverWarm == u1046 then
            u1038.WeaverWarm = nil;

            for _, v in ipairs(u1046.Chains) do
                v:Destroy();
            end;
        end;
    end);
    local u1051 = {};
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u937;
    PointLight.Range = 14 * u1044 / 2;
    PointLight.Brightness = 0;
    PointLight.Parent = u1041;
    table.insert(u1051, PointLight);
    local u1052 = {};

    for i = 1, 10 do
        local Part = Instance.new("Part");
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.3, 0.3, 0.3) * u1044 / 2;
        Part.Material = Enum.Material.Neon;
        local _, v1053, v1054 = Color3.fromRGB(190, 225, 255):ToHSV();
        local v1055;

        if v1053 < 0.08 then
            v1055 = Color3.fromHSV(0.39, math.min(1, v1053 + 0.1), v1054);
        else
            v1055 = Color3.fromHSV(0.39, math.clamp(v1053 * 0.9, 0, 1), v1054);
        end;

        Part.Color = v1055;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.Parent = workspace;
        table.insert(u1052, Part);
        table.insert(u1051, Part);
        local _ = i;
    end;

    local v1056 = {};

    for _, v in ipairs(u1043 or {}) do
        local v1057;

        if v then
            v1057 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v1057 = v;
        end;

        if v1057 then
            table.insert(v1056, v1057);
        end;
    end;

    local u1058 = {};

    if #v1056 > 0 then
        for i = 1, math.max(#u978, #v1056) do
            local v1059 = i - #v1056;
            local v1060 = {
                Body = v1056[(i - 1) % #v1056 + 1],
                Tendril = u978[(i - 1) % #u978 + 1],
                Spread = v1059 > 0 and ((v1059 % 2 == 1 and 1 or -1) * math.ceil(v1059 / 2) or 0) or 0
            };
            table.insert(u1058, v1060);
            local _ = i;
        end;
    end;

    local u1061 = {};
    u1038:PlaySound("ChainRattle", u1042);
    u1038:PlaySoundOnBeat("WeaverHaloReel", u1042, 1.6);
    local u1062 = nil;
    u1062 = RunService.Heartbeat:Connect(function() -- Line: 3302
        -- upvalues: GameSpeed (ref), u1045 (copy), u1044 (copy), PointLight (copy), u1052 (copy), u1041 (copy), u1058 (copy), weaverChain (ref), weaverHook (ref), u1039 (copy), u1061 (copy), holder (ref), burst (ref), Debris (ref), u1062 (ref), u1051 (copy)
        local v1063 = GameSpeed.Clock() - u1045;
        local v1064 = v1063 * 9;
        local v1065 = 1.9 * u1044 / 2;
        local v1066 = v1063 * 60;
        local math_clamp_ret = math.clamp((v1066 - 0) / 15, 0, 1);
        local math_clamp_ret2 = math.clamp((v1066 - 90) / 20, 0, 1);
        local v1067 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
        PointLight.Brightness = 3 * v1067;

        for i, v in ipairs(u1052) do
            local v1068 = v1064 + (i - 1) / #u1052 * 3.141592653589793 * 2;
            local Position = u1041.Position;
            local v1069 = math.cos(v1068) * v1065;
            local v1070 = math.sin(v1068 * 3) * 0.3 * u1044 / 2;
            local v1071 = math.sin(v1068) * v1065;
            v.Position = Position + Vector3.new(v1069, v1070, v1071);
            v.Transparency = 1 - 0.85 * v1067;
        end;

        for _, v in ipairs(u1058) do
            if v1063 >= 0.55 and not v.Chain then
                v.Chain = weaverChain(u1044 / 2);
                v.Hook = weaverHook(u1039, "R", "Tendril" .. v.Tendril .. "C_Soul", "Tendril" .. v.Tendril .. "C");
                local v1072 = u1039:FindFirstChild("Tendril" .. v.Tendril .. "C_Soul");

                if v1072 then
                    v1072.LocalTransparencyModifier = 1;
                end;
            end;

            if v.Chain then
                local v1073;

                if v1063 < 0.85 then
                    v1073 = (v1063 - 0.55) / 0.3;
                else
                    v1073 = v1063 < 1.15 and 1 or 1 - (v1063 - 1.15) / 0.45;
                end;

                local math_clamp_ret3 = math.clamp(v1073, 0, 1);
                local v1074 = u1039:FindFirstChild("Tendril" .. v.Tendril .. "C");
                local v1075 = v1074 and v1074.Position or u1041.Position;
                local v1076;

                if v.Body.Parent then
                    v1076 = v.Body.Position or v1075;
                else
                    v1076 = v1075;
                end;

                local v1077 = (v1076 - v1075) * Vector3.new(1, 0, 1);

                if v.Spread ~= 0 and v1077.Magnitude > 0.01 then
                    v1076 = v1076 + Vector3.new(-v1077.Z, 0, v1077.X).Unit * 0.6 * v.Spread * u1044 / 2;
                end;

                local v1078 = v1075:Lerp(v1076, 0.5) + Vector3.new(0, 3 * u1044 / 2 * (1 - math_clamp_ret3 * 0.6), 0);
                local v1079 = v1075 * (1 - math_clamp_ret3) ^ 2 + v1078 * 2 * math_clamp_ret3 * (1 - math_clamp_ret3) + v1076 * math_clamp_ret3 * math_clamp_ret3;
                v.Chain:Lay(v1075, v1079);

                if v.Hook then
                    v.Hook:Place(v1079, v1076 - v1075);
                end;
            end;

            if v1063 >= 0.85 and not v.Bit then
                v.Bit = true;

                if v.Body.Parent and not u1061[v.Body] then
                    u1061[v.Body] = true;
                    local v1080 = holder("Hit", v.Body.Position, 1.1);
                    burst(v1080, {
                        Burst = 1,
                        Shards = 10,
                        Smoke = 3
                    });
                    local Position = v.Body.Position;
                    local v1081 = { u1039 };
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret.FilterDescendantsInstances = v1081;
                    local v1082 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
                    local v1083 = v1082 and v1082.Position or Position - Vector3.new(0, 3, 0);

                    if v1083 then
                        v1083 = holder("Ground", v1083 + Vector3.new(0, 0.15, 0), 0.9);
                    end;

                    burst(v1083, {
                        Ring = 1,
                        Sparks = 8
                    });

                    for _, v2 in ipairs({ v1080, v1083 }) do
                        if v2 then
                            Debris:AddItem(v2, GameSpeed.Time(1.6));
                        end;
                    end;
                end;
            end;
        end;

        if v1063 > 1.65 then
            u1062:Disconnect();

            for _, v in ipairs(u1058) do
                if v.Chain then
                    v.Chain:Destroy();
                end;

                if v.Hook then
                    v.Hook.Part:Destroy();
                end;

                local v1084 = u1039:FindFirstChild("Tendril" .. v.Tendril .. "C_Soul");

                if v1084 then
                    v1084.LocalTransparencyModifier = 0;
                end;
            end;

            for _, v in ipairs(u1051) do
                v:Destroy();
            end;
        end;
    end);
    task.delay(GameSpeed.Time(0.85), function() -- Line: 3377
        -- upvalues: u1038 (copy), u1042 (copy)
        u1038:PlaySound("CondemnChains", u1042);
    end);
end;

local u1085 = { {
        Key = "T3",
        Tendril = 3
    }, {
        Key = "AR",
        Side = "R"
    }, {
        Key = "T1",
        Tendril = 1
    }, {
        Key = "T5",
        Tendril = 5
    }, {
        Key = "AL",
        Side = "L"
    }, {
        Key = "T2",
        Tendril = 2
    }, {
        Key = "T4",
        Tendril = 4
    } };

function v43.WeaverHaloRend(u1086, u1087, p1088, p1089) -- Line: 3397
    -- upvalues: GameSpeed (copy), u937 (copy), u1085 (copy), weaverHide (copy), RunService (copy), weaverChain (copy), weaverHook (copy), u941 (copy), holder (copy), burst (copy), Debris (copy)
    local u1090;

    if u1087 then
        u1090 = u1087:FindFirstChild("Halo");
    else
        u1090 = u1087;
    end;

    local u1091;

    if u1087 then
        u1091 = u1087:FindFirstChild("HumanoidRootPart") or u1087.PrimaryPart;

        if not u1091 then
            if u1087 then
                u1091 = u1087:FindFirstChild("Torso") or u1087:FindFirstChild("UpperTorso") or (u1087:FindFirstChild("HumanoidRootPart") or u1087.PrimaryPart);
            else
                u1091 = u1087;
            end;
        end;
    else
        u1091 = u1087;
    end;

    if not (u1090 and u1091) then
        return;
    end;

    local v1092 = typeof(p1088) == "Instance" and { p1088 } or p1088;
    local v1093 = {};

    for i, v in ipairs(v1092 or {}) do
        local v1094;

        if v then
            v1094 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v1094 = v;
        end;

        if v1094 then
            local v1095 = {
                Body = v1094
            };
            local v1096 = p1089 and (tonumber(p1089[i]) or 3) or 3;
            v1095.Count = math.max(1, v1096);
            table.insert(v1093, v1095);
        end;
    end;

    if #v1093 == 0 then
        return;
    end;

    local u1097 = u1087:GetScale() or 2;
    local u1098 = GameSpeed.Clock();
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u937;
    PointLight.Range = 16 * u1097 / 2;
    PointLight.Brightness = 0;
    PointLight.Parent = u1090;
    local u1099 = 0;
    local u1100 = {};

    for i, v in ipairs(v1093) do
        u1099 = math.max(u1099, v.Count);
        local v1101 = v;
        local v1102 = i;

        for i2 = 1, v.Count do
            local v1103 = i2;

            for i3, v2 in ipairs(u1085) do
                local v1104 = {
                    Source = v2,
                    Body = v1101.Body
                };
                local v1105;

                if v1102 == 1 then
                    v1105 = i3 == 1;
                else
                    v1105 = false;
                end;

                v1104.Sound = v1105;
                v1104.Lead = i3 == #u1085;
                v1104.Burst = v1103;
                v1104.Final = v1103 == v1101.Count;
                v1104.Start = (v1103 - 1) * 0.32 + (i3 - 1) * 0.025;
                v1104.Rise = ((i3 * 3 + v1103) % 5 - 2) * 0.3;
                v1104.Odd = i3 % 2 == 1;
                v1104.Spread = ((i3 * 2 + v1103) % 5 - 2) * 0.26;
                table.insert(u1100, v1104);
            end;
        end;
    end;

    local u1106 = {};
    local WeaverWarm = u1086.WeaverWarm;
    u1086.WeaverWarm = nil;
    local u1107 = WeaverWarm and WeaverWarm.Char == u1087 and (WeaverWarm.Chains or {}) or {};

    local function hide(p1108, p1109) -- Line: 3449
        -- upvalues: u1087 (copy), weaverHide (ref)
        if p1108.Tendril then
            local v1110 = u1087:FindFirstChild("Tendril" .. p1108.Tendril .. "C_Soul");

            if v1110 then
                v1110.LocalTransparencyModifier = p1109 and 1 or 0;
            end;
        else
            weaverHide(u1087, p1108.Side, p1109);
        end;
    end;

    local function origin(p1111) -- Line: 3456
        -- upvalues: u1087 (copy), u1090 (copy)
        local v1112 = p1111.Tendril and u1087:FindFirstChild("Tendril" .. p1111.Tendril .. "C") or u1087:FindFirstChild("Lash" .. (p1111.Side or "R") .. "2");

        return v1112 and v1112.Position or u1090.Position;
    end;

    u1086:PlaySound("ChainRattle", u1091);
    local u1113 = nil;
    u1113 = RunService.Heartbeat:Connect(function() -- Line: 3462
        -- upvalues: GameSpeed (ref), u1098 (copy), PointLight (copy), u1099 (ref), u1100 (copy), u1107 (copy), weaverChain (ref), u1097 (copy), weaverHook (ref), u1087 (copy), u1106 (copy), u941 (ref), u1090 (copy), holder (ref), burst (ref), Debris (ref), u1086 (copy), u1113 (ref), RunService (ref)
        local v1114 = GameSpeed.Clock() - u1098;
        local v1115 = v1114 * 60;
        local v1116 = ((u1099 - 1) * 0.32 + 0.3) * 60;
        local math_clamp_ret = math.clamp((v1115 - 0) / 6, 0, 1);
        local math_clamp_ret2 = math.clamp((v1115 - v1116) / (((u1099 - 1) * 0.32 + 0.75) * 60 - v1116), 0, 1);
        PointLight.Brightness = 3.5 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)));
        local v1117 = false;

        for _, v in ipairs(u1100) do
            local v1118 = v1114 - v.Start;
            local Source = v.Source;

            if v1118 < 0 then
                v1117 = true;
            elseif v1118 <= 0.44 then
                v1117 = true;
                local v1119;

                if v.Chain then
                    v1119 = v;
                else
                    v.Chain = table.remove(u1107) or weaverChain(u1097 / 2, true);

                    if Source.Tendril then
                        v.Hook = weaverHook(u1087, "R", "Tendril" .. Source.Tendril .. "C_Soul", "Tendril" .. Source.Tendril .. "C");
                    else
                        v.Hook = weaverHook(u1087, Source.Side);
                    end;

                    u1106[Source.Key] = (u1106[Source.Key] or 0) + 1;

                    if Source.Tendril then
                        local v1120 = u1087:FindFirstChild("Tendril" .. Source.Tendril .. "C_Soul");

                        if v1120 then
                            v1120.LocalTransparencyModifier = 1;
                            v1119 = v;
                        else
                            v1119 = v;
                        end;
                    else
                        local v1121 = u1087;
                        v1119 = v;

                        for _, v2 in ipairs(u941[Source.Side]) do
                            local v1122 = v1121:FindFirstChild(v2);

                            if v1122 then
                                v1122.LocalTransparencyModifier = 1;
                            end;
                        end;
                    end;
                end;

                local v1123;

                if v1118 < 0.18 then
                    local math_clamp_ret3 = math.clamp(v1118 / 0.18, 0, 1);
                    v1123 = math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
                elseif v1118 < 0.24 then
                    v1123 = 1;
                else
                    local math_clamp_ret3 = math.clamp((v1118 - 0.18 - 0.06) / 0.2, 0, 1);
                    v1123 = 1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
                end;

                local v1124 = Source.Tendril and u1087:FindFirstChild("Tendril" .. Source.Tendril .. "C") or u1087:FindFirstChild("Lash" .. (Source.Side or "R") .. "2");
                local v1125 = v1124 and v1124.Position or u1090.Position;
                local v1126;

                if v1119.Body.Parent then
                    v1126 = v1119.Body.Position or v1125;
                else
                    v1126 = v1125;
                end;

                local v1127 = v1126 + Vector3.new(0, v1119.Rise * u1097 / 2, 0);
                local v1128 = (v1127 - v1125) * Vector3.new(1, 0, 1);

                if v1128.Magnitude > 0.01 then
                    v1127 = v1127 + Vector3.new(-v1128.Z, 0, v1128.X).Unit * v1119.Spread * u1097 / 2;
                end;

                local v1129 = Source.Tendril and 1.6 or 0.6;
                local v1130 = v1125:Lerp(v1127, 0.5) + Vector3.new(0, v1129 * u1097 / 2 * (1 - v1123 * 0.7), 0);
                local v1131 = v1125 * (1 - v1123) ^ 2 + v1130 * 2 * v1123 * (1 - v1123) + v1127 * v1123 * v1123;
                v1119.Chain:Lay(v1125, v1131);

                if v1119.Hook then
                    v1119.Hook:Place(v1131, v1127 - v1125);
                end;

                if v1118 >= 0.18 and not v1119.Bit then
                    v1119.Bit = true;

                    if v1119.Body.Parent then
                        local v1132;

                        if v1119.Odd or v1119.Lead then
                            v1132 = holder("Hit", v1127, 0.5) or nil;
                        else
                            v1132 = nil;
                        end;

                        burst(v1132, {
                            Slash = 1,
                            Burst = 1,
                            Shards = 4
                        });
                        local v1133 = holder("Echo", v1127, 0.4);
                        burst(v1133, {
                            Flare = 1
                        });

                        for _, v2 in ipairs({ v1132, v1133 }) do
                            if v2 then
                                Debris:AddItem(v2, GameSpeed.Time(1.2));
                            end;
                        end;

                        if v1119.Sound then
                            u1086:PlaySound("ChainSnap", v1119.Body);
                        end;

                        if v1119.Lead then
                            local v1134 = 0.45 + 0.12 * (v1119.Burst - 1) + (v1119.Final and 0.2 or 0);
                            local v1135 = holder("Bolt", v1119.Body.Position, v1134);
                            burst(v1135, {
                                Flash = 1,
                                Shock = 1,
                                Shards = v1119.Final and 10 or 5
                            });
                            local Position = v1119.Body.Position;
                            local v1136 = { u1087 };
                            local RaycastParams_new_ret = RaycastParams.new();
                            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                            RaycastParams_new_ret.FilterDescendantsInstances = v1136;
                            local v1137 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
                            local v1138 = v1137 and v1137.Position or Position - Vector3.new(0, 3, 0);

                            if v1138 then
                                v1138 = holder("Ground", v1138 + Vector3.new(0, 0.15, 0), v1134 * 1.4);
                            end;

                            burst(v1138, {
                                Ring = 1,
                                Sparks = v1119.Final and 10 or 5
                            });

                            for _, v2 in ipairs({ v1135, v1138 }) do
                                if v2 then
                                    Debris:AddItem(v2, GameSpeed.Time(1.6));
                                end;
                            end;

                            if v1119.Sound then
                                u1086:CameraShake(0.12 + 0.06 * v1119.Burst, 0.12);
                            end;
                        end;
                    end;
                end;
            elseif v.Chain then
                local v1139 = Source.Tendril and u1087:FindFirstChild("Tendril" .. Source.Tendril .. "C") or u1087:FindFirstChild("Lash" .. (Source.Side or "R") .. "2");
                local v1140 = v1139 and v1139.Position or u1090.Position;
                v.Chain:Lay(v1140, v1140);
                table.insert(u1107, v.Chain);
                v.Chain = nil;

                if v.Hook then
                    v.Hook.Part:Destroy();
                    v.Hook = nil;
                end;

                local v1141 = u1106;
                local Key = Source.Key;
                v1141[Key] = v1141[Key] - 1;

                if u1106[Source.Key] <= 0 then
                    if Source.Tendril then
                        local v1142 = u1087:FindFirstChild("Tendril" .. Source.Tendril .. "C_Soul");

                        if v1142 then
                            v1142.LocalTransparencyModifier = 0;
                        end;
                    else
                        local v1143 = u1087;

                        for _, v2 in ipairs(u941[Source.Side]) do
                            local v1144 = v1143:FindFirstChild(v2);

                            if v1144 then
                                v1144.LocalTransparencyModifier = 0;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if not v1117 and v1114 > 0.44 then
            u1113:Disconnect();
            PointLight:Destroy();
            task.spawn(function() -- Line: 3559
                -- upvalues: u1107 (ref), RunService (ref)
                task.wait(0.3);

                while #u1107 > 0 do
                    local table_remove_ret = table.remove(u1107);

                    if table_remove_ret then
                        table_remove_ret:Destroy();
                    end;

                    local table_remove_ret2 = table.remove(u1107);

                    if table_remove_ret2 then
                        table_remove_ret2:Destroy();
                    end;

                    RunService.Heartbeat:Wait();
                end;
            end);
        end;
    end);
    task.delay(GameSpeed.Time((u1099 - 1) * 0.32 + 0.18 + 0.28), function() -- Line: 3573
        -- upvalues: u1086 (copy), u1091 (copy)
        u1086:PlaySound("CondemnChains", u1091);
    end);
end;

return v43;
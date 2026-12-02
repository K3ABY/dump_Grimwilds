-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = {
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
local u2 = { Vector3.new(-0.4362, 4.0924, -1.5156), Vector3.new(-1.0499, 4.4075, -2.3511), Vector3.new(-1.6282, 4.3669, -3.1384), Vector3.new(-2.1358, 3.92, -3.8295), Vector3.new(-2.4939, 3.078, -4.3171) };
local u3 = {
    GSBlade = {
        Centre = Vector3.new(-1.1725, 3.8822, -2.5379),
        Size = Vector3.new(3.0592, 3.2658, 4.0896),
        Transparency = 0.5,
        Colour = Color3.fromRGB(82, 124, 174),
        Material = Enum.Material.Neon
    },
    GSEdge = {
        Centre = Vector3.new(-1.3562, 3.3976, -2.7769),
        Size = Vector3.new(2.6039, 2.3033, 3.5226),
        Transparency = 0.5,
        Colour = Color3.fromRGB(82, 124, 174),
        Material = Enum.Material.Neon
    },
    GSFuller = {
        Centre = Vector3.new(-1.347, 4.1642, -2.7688),
        Size = Vector3.new(2.5444, 1.8787, 3.3802),
        Transparency = 0.5,
        Colour = Color3.fromRGB(82, 124, 174),
        Material = Enum.Material.Neon
    },
    GSSteel = {
        Centre = Vector3.new(-0.6648, 1.4504, -1.8149),
        Size = Vector3.new(3.7707, 9.6018, 5.1083),
        Transparency = 0.5,
        Colour = Color3.fromRGB(82, 124, 174),
        Material = Enum.Material.Neon
    },
    GSGlow = {
        Centre = Vector3.new(-0.0058, 1.7254, -0.929),
        Size = Vector3.new(0.7343, 7.1209, 0.7299),
        Transparency = 0.5,
        Colour = Color3.fromRGB(82, 124, 174),
        Material = Enum.Material.Neon
    },
    GSChain = {
        Centre = Vector3.new(0.043, 2.3513, -0.8786),
        Size = Vector3.new(0.5963, 3.0017, 0.5997),
        Transparency = 0.5,
        Colour = Color3.fromRGB(82, 124, 174),
        Material = Enum.Material.Neon
    }
};
local Color3_fromRGB_ret = Color3.fromRGB(150, 212, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(165, 222, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(92, 172, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(46, 96, 210);
local v4 = {};

local function kit() -- Line: 121
    -- upvalues: FX (copy)
    return FX.Soul:FindFirstChild("Kit");
end;

local function bodyOf(p5) -- Line: 125
    if p5 then
        p5 = p5:FindFirstChild("Torso") or p5:FindFirstChild("UpperTorso") or (p5:FindFirstChild("HumanoidRootPart") or p5.PrimaryPart);
    end;

    return p5;
end;

local function rootOf(p6) -- Line: 129
    if p6 then
        local v7 = p6:FindFirstChild("HumanoidRootPart") or p6.PrimaryPart;

        if v7 then
            p6 = v7;
        elseif p6 then
            p6 = p6:FindFirstChild("Torso") or p6:FindFirstChild("UpperTorso") or (p6:FindFirstChild("HumanoidRootPart") or p6.PrimaryPart);
        end;
    end;

    return p6;
end;

local function scaleEmitters(p8, p9) -- Line: 133
    if not p8 or p9 == 1 then
        return;
    end;

    for _, descendant in ipairs(p8:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v10 = descendant;
            local v11 = {};

            for _, v in ipairs(descendant.Size.Keypoints) do
                table.insert(v11, NumberSequenceKeypoint.new(v.Time, v.Value * p9, v.Envelope * p9));
            end;

            v10.Size = NumberSequence.new(v11);
            v10.Speed = NumberRange.new(v10.Speed.Min * p9, v10.Speed.Max * p9);
        end;
    end;
end;

local function holder(p12, p13, p14) -- Line: 149
    -- upvalues: FX (copy), scaleEmitters (copy)
    local v15 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild(p12);

    if not v15 then
        return nil;
    end;

    local v16 = v15:Clone();
    v16.Archivable = false;
    scaleEmitters(v16, p14 or 1);

    if v16:IsA("Attachment") then
        v16.Parent = workspace.Terrain;
        v16.WorldPosition = p13;

        return v16;
    end;

    v16.Position = p13;
    v16.Parent = workspace;

    return v16;
end;

local function burst(p17, p18) -- Line: 167
    if not p17 then
        return;
    end;

    for i, v in pairs(p18) do
        local v19 = v;
        local v20 = i;

        for _, descendant in ipairs(p17:GetDescendants()) do
            if descendant.Name == v20 and (descendant:IsA("ParticleEmitter") and v19 > 0) then
                descendant:Emit(v19);
            end;
        end;
    end;
end;

local function ease(p21) -- Line: 180
    local math_clamp_ret = math.clamp(p21, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function window(p22, p23, p24, p25, p26) -- Line: 185
    local math_clamp_ret = math.clamp((p22 - p23) / (p24 - p23), 0, 1);
    local math_clamp_ret2 = math.clamp((p22 - p25) / (p26 - p25), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
end;

local function clipClock(u27, u28, p29, p30) -- Line: 194
    -- upvalues: GameSpeed (copy)
    local u31 = p29 or GameSpeed.Clock();
    local v32;

    if u27 then
        v32 = u27:FindFirstChild("Animations");
    else
        v32 = u27;
    end;

    if v32 then
        if u28 then
            u28 = v32:FindFirstChild(u28);
        end;
    else
        u28 = v32;
    end;

    if p30 then
        u28 = p30;
    elseif u28 then
        u28 = u28.AnimationId;
    end;

    if u27 then
        u27 = u27:FindFirstChildOfClass("Humanoid");
    end;

    if u27 then
        u27 = u27:FindFirstChildOfClass("Animator");
    end;

    local u33 = {
        Frame = 1,
        Clock = u31
    };

    return function() -- Line: 202
        -- upvalues: GameSpeed (ref), u28 (copy), u27 (copy), u33 (copy), u31 (ref)
        local v34 = GameSpeed.Clock();

        if u28 and (u27 and not u33.Track) then
            local v35 = nil;

            for _, v in ipairs(u27:GetPlayingAnimationTracks()) do
                if v.Animation and (v.Animation.AnimationId == u28 and (not v35 or v.TimePosition < v35.TimePosition)) then
                    v35 = v;
                end;
            end;

            u33.Track = v35;
        end;

        local Track = u33.Track;

        if Track and (Track.IsPlaying and Track.Length > 0) then
            u33.Frame = math.max(u33.Frame, 1 + Track.TimePosition * 60);
            u33.Clock = v34;

            return u33.Frame;
        end;

        if not (u28 and (u27 and (not Track and v34 - u31 < 0.75))) then
            return u33.Frame + (v34 - u33.Clock) * 60;
        end;

        u33.Clock = v34;

        return 1;
    end;
end;

local function frameScheduler(u36, u37) -- Line: 228
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u38 = {};
    local u39 = nil;
    local u40 = GameSpeed.Clock();

    return function(p41, p42, p43) -- Line: 232
        -- upvalues: u38 (copy), u39 (ref), RunService (ref), u36 (copy), u37 (copy), GameSpeed (ref), u40 (copy)
        table.insert(u38, {
            Frame = p41,
            Fn = p43 or p42
        });
        table.sort(u38, function(p44, p45) -- Line: 234
            return p44.Frame < p45.Frame;
        end);

        if not u39 then
            u39 = RunService.Heartbeat:Connect(function() -- Line: 236
                -- upvalues: u36 (ref), u38 (ref), u37 (ref), GameSpeed (ref), u40 (ref), u39 (ref)
                local v46 = u36();

                while u38[1] and u38[1].Frame <= v46 do
                    local table_remove_ret = table.remove(u38, 1);
                    task.spawn(function() -- Line: 240
                        -- upvalues: table_remove_ret (copy), u37 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u37, result);
                        end;
                    end);
                end;

                if not u38[1] or GameSpeed.Clock() - u40 > 15 then
                    u39:Disconnect();
                end;
            end);
        end;
    end;
end;

local function groundBelow(p47, p48) -- Line: 255
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p48;
    local v49 = workspace:Raycast(p47 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);

    return v49 and v49.Position or p47 - Vector3.new(0, 3, 0), v49;
end;

local function frameRotation(p50) -- Line: 263
    -- upvalues: u1 (copy)
    local v51 = (math.clamp(p50, 100, (#u1 - 1) * 2 + 100) - 100) / 2 + 1;
    local math_floor_ret = math.floor(v51);
    local math_min_ret = math.min(math_floor_ret + 1, #u1);
    local v52 = u1[math_floor_ret];
    local v53 = u1[math_min_ret];

    return CFrame.new(0, 0, 0, v52[2], v52[3], v52[4], v52[1]):Lerp(CFrame.new(0, 0, 0, v53[2], v53[3], v53[4], v53[1]), v51 - math_floor_ret);
end;

local function fxPart(p54, p55, p56, p57, p58) -- Line: 273
    local Part = Instance.new("Part");
    Part.Name = p54;
    Part.Shape = p58 or Enum.PartType.Block;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = p57 or Enum.Material.Neon;
    Part.Color = p56;
    Part.Size = p55;
    Part.Transparency = 1;
    Part.Archivable = false;

    return Part;
end;

local function piece(p59, p60, p61) -- Line: 290
    return {
        Part = p59,
        Local = CFrame.new(p60),
        Transparency = p61
    };
end;

local function standInPieces() -- Line: 295
    local v62 = {};
    local v63 = Vector3.new((Vector3.new(0, 6.92, 0)).Magnitude, 0.3, 0.3) * 2.5;
    local Color3_fromRGB_ret5 = Color3.fromRGB(26, 32, 56);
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
    Part.Color = Color3_fromRGB_ret5;
    Part.Size = v63;
    Part.Transparency = 1;
    Part.Archivable = false;
    local v64 = {
        Transparency = 0.05,
        Part = Part,
        Local = CFrame.new(Vector3.new(0.035, 1.4899999, -0.874))
    };
    v64.Local = v64.Local * CFrame.Angles(0, 0, 1.5707963267948966);
    table.insert(v62, v64);

    local function at(p65) -- Line: 304
        local v66 = 1 - p65;

        return Vector3.new(0.035, 4.35, -0.874) * v66 ^ 3 + Vector3.new(-3.447, 16.199999, -7.458) * v66 * v66 * p65 + Vector3.new(-7.5318003, 14.700001, -13.0194) * v66 * p65 * p65 + Vector3.new(-2.6585, 2.25, -4.5411) * p65 ^ 3;
    end;

    local Unit = (Vector3.new(-0.592, 0, -0.806)):Cross(Vector3.new(0, 1, 0)).Unit;

    for i = 0, 13 do
        local v67 = i / 14;
        local v68 = (i + 1) / 14;
        local v69 = 1 - v67;
        local v70 = Vector3.new(0.035, 4.35, -0.874) * v69 ^ 3 + Vector3.new(-3.447, 16.199999, -7.458) * v69 * v69 * v67 + Vector3.new(-7.5318003, 14.700001, -13.0194) * v69 * v67 * v67 + Vector3.new(-2.6585, 2.25, -4.5411) * v67 ^ 3;
        local v71 = 1 - v68;
        local v72 = Vector3.new(0.035, 4.35, -0.874) * v71 ^ 3 + Vector3.new(-3.447, 16.199999, -7.458) * v71 * v71 * v68 + Vector3.new(-7.5318003, 14.700001, -13.0194) * v71 * v68 * v68 + Vector3.new(-2.6585, 2.25, -4.5411) * v68 ^ 3;
        local Unit2 = (v72 - v70).Unit;
        local Unit3 = Unit:Cross(Unit2).Unit;
        local v73 = (1 - (v67 + v68) / 2) ^ 0.85 * 1.5 + 0.05;
        local v74 = (v70 + v72) / 2 + Unit3 * v73 * 0.1;
        local v75 = Vector3.new(v73, (v72 - v70).Magnitude * 1.1, 0.16) * 2.5;
        local Color3_fromRGB_ret6, v76, v77 = Color3.fromRGB(64, 128, 230);
        local Part2 = Instance.new("Part");
        Part2.Name = "GSBlade";
        Part2.Shape = v77 or Enum.PartType.Block;
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Material = v76 or Enum.Material.Neon;
        Part2.Color = Color3_fromRGB_ret6;
        Part2.Size = v75;
        Part2.Transparency = 1;
        Part2.Archivable = false;
        local v78 = {
            Transparency = 0.38,
            Part = Part2,
            Local = CFrame.new(v74),
            Local = CFrame.fromMatrix(v74, Unit3, Unit2, Unit)
        };
        table.insert(v62, v78);
        local v79 = (v70 + v72) / 2 - Unit3 * v73 * 0.45;
        local v80 = Vector3.new(0.07, (v72 - v70).Magnitude * 1.1, 0.06) * 2.5;
        local Color3_fromRGB_ret7, v81, v82 = Color3.fromRGB(236, 248, 255);
        local Part3 = Instance.new("Part");
        Part3.Name = "GSEdge";
        Part3.Shape = v82 or Enum.PartType.Block;
        Part3.Anchored = true;
        Part3.CanCollide = false;
        Part3.CanQuery = false;
        Part3.CanTouch = false;
        Part3.CastShadow = false;
        Part3.Material = v81 or Enum.Material.Neon;
        Part3.Color = Color3_fromRGB_ret7;
        Part3.Size = v80;
        Part3.Transparency = 1;
        Part3.Archivable = false;
        local v83 = {
            Transparency = 0,
            Part = Part3,
            Local = CFrame.new(v79),
            Local = CFrame.fromMatrix(v79, Unit3, Unit2, Unit)
        };
        table.insert(v62, v83);
        local _ = i;
    end;

    return v62;
end;

local function buildGiant() -- Line: 330
    -- upvalues: FX (copy), u3 (copy), standInPieces (copy), Color3_fromRGB_ret2 (copy), u2 (copy), scaleEmitters (copy), Color3_fromRGB_ret4 (copy)
    local GraveScythe = FX.Soul:FindFirstChild("GraveScythe");
    local Model = Instance.new("Model");
    Model.Name = "GraveScytheGiant";
    Model.Archivable = false;
    local v84 = {};

    if GraveScythe then
        for i, v in pairs(u3) do
            local v85 = GraveScythe:FindFirstChild(i, true);

            if v85 and v85:IsA("BasePart") then
                local v86 = v85:Clone();
                local v87 = v;

                for _, child in ipairs(v86:GetChildren()) do
                    child:Destroy();
                end;

                v86.Anchored = true;
                v86.CanCollide = false;
                v86.CanQuery = false;
                v86.CanTouch = false;
                v86.CastShadow = false;
                v86.Material = v87.Material;
                v86.Color = v87.Colour;
                v86.Size = v87.Size * 2.5;
                v86.Transparency = 1;
                v86.Archivable = false;
                local Transparency = v87.Transparency;
                local v88 = {
                    Part = v86,
                    Local = CFrame.new(v87.Centre),
                    Transparency = Transparency
                };
                v88.Local = v88.Local * CFrame.Angles(0, 3.141592653589793, 0);
                table.insert(v84, v88);
            end;
        end;
    end;

    if #v84 == 0 then
        v84 = standInPieces();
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
    Part.Color = Color3_fromRGB_ret2;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Transparency = 1;
    Part.Archivable = false;
    local v89 = {
        Transparency = 1,
        Part = Part,
        Local = CFrame.new(Vector3.new(0.035, 4.35, -0.874))
    };
    table.insert(v84, v89);

    for _, v in ipairs(v84) do
        v.Part.Parent = Model;
    end;

    local function attach(p90) -- Line: 369
        -- upvalues: Part (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Position = (p90 - Vector3.new(0.035, 4.35, -0.874)) * 2.5;
        Attachment.Parent = Part;

        return Attachment;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Range = 24;
    PointLight.Brightness = 0;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(-3.01875, -1.1694998, -4.15975);
    Attachment.Parent = Part;
    PointLight.Parent = Attachment;
    local v91 = {};

    for _, v in ipairs(u2) do
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Position = (v - Vector3.new(0.035, 4.35, -0.874)) * 2.5;
        Attachment2.Parent = Part;
        local v92 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Aura");

        if v92 then
            for _, child in ipairs(v92:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    local v93 = child:Clone();
                    v93.Enabled = true;
                    v93.Rate = 0;
                    v93.Parent = Attachment2;
                    table.insert(v91, {
                        Emitter = v93,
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
    local v94 = Vector3.new(-2.5184, 2.9518, -4.3504) + (Vector3.new(-2.1281, -1.0242999, -2.8973)).Unit * 0.3;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = (v94 - Vector3.new(0.035, 4.35, -0.874)) * 2.5;
    Attachment3.Parent = Part;
    Trail.Attachment1 = Attachment3;
    Trail.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 250, 255)), ColorSequenceKeypoint.new(0.35, Color3_fromRGB_ret2), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret4) });
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.5, 0.45), NumberSequenceKeypoint.new(1, 1) });
    Trail.LightEmission = 1;
    Trail.Lifetime = 0.28;
    Trail.MinLength = 0.05;
    Trail.FaceCamera = false;
    Trail.Enabled = false;
    Trail.Parent = Part;
    Model.Parent = workspace;

    return Model, v84, PointLight, v91, Trail, Part;
end;

local function makeSigil(u95) -- Line: 413
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy)
    local Model = Instance.new("Model");
    Model.Name = "GraveSigil";
    Model.Archivable = false;
    local u96 = {};

    local function group(p97) -- Line: 418
        -- upvalues: Color3_fromRGB_ret2 (ref), u95 (copy), Model (copy), u96 (copy)
        local Part = Instance.new("Part");
        Part.Name = "Root";
        Part.Shape = Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret2;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.CFrame = CFrame.new(u95);
        Part.Parent = Model;
        local v98 = {
            Root = Part,
            Parts = {},
            Spin = p97
        };
        table.insert(u96, v98);

        return v98;
    end;

    local function add(p99, p100, p101, p102, p103, p104) -- Line: 426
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
        Part.Color = p102;
        Part.Size = p101;
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.Anchored = false;
        Part.Massless = true;
        Part.CFrame = p99.Root.CFrame * p100;
        local WeldConstraint = Instance.new("WeldConstraint");
        WeldConstraint.Part0 = p99.Root;
        WeldConstraint.Part1 = Part;
        WeldConstraint.Parent = Part;
        Part.Parent = Model;
        table.insert(p99.Parts, {
            Shown = -1,
            Part = Part,
            Order = p103,
            Base = p104
        });
    end;

    local function ring(p105, p106, p107, p108, p109, p110) -- Line: 438
        -- upvalues: add (copy)
        local v111 = 6.283185307179586 * p106 / p107 * 1.06;

        for i = 0, p107 - 1 do
            local v112 = (i + 0.5) / p107 * 3.141592653589793 * 2;
            local v113 = math.cos(v112) * p106;
            local v114 = math.sin(v112) * p106;
            local Vector3_new_ret = Vector3.new(v113, 0, v114);
            local v115 = -math.sin(v112);
            local math_cos_ret = math.cos(v112);
            local Vector3_new_ret2 = Vector3.new(v115, 0, math_cos_ret);
            add(p105, CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + Vector3_new_ret2), Vector3.new(p108, 0.05, v111), p109, i / p107, p110);
            local _ = i;
        end;
    end;

    local v116 = group(0.35);
    ring(v116, 10, 30, 0.34, Color3_fromRGB_ret2, 0.15);
    ring(v116, 10.9, 30, 0.12, Color3_fromRGB_ret3, 0.35);

    for i = 0, 11 do
        local v117 = i / 12 * 3.141592653589793 * 2;
        local math_cos_ret = math.cos(v117);
        local math_sin_ret = math.sin(v117);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local v118 = Vector3_new_ret * 16.5 / 2;
        add(v116, CFrame.lookAt(v118, v118 + Vector3_new_ret), Vector3.new(0.16, 0.05, 2.1), Color3_fromRGB_ret, i / 12, 0.3);
        local v119 = Vector3_new_ret * 8.950000000000001;
        local Vector3_new_ret2 = Vector3.new(-Vector3_new_ret.Z, 0, Vector3_new_ret.X);
        add(v116, CFrame.lookAt(v119, v119 + Vector3_new_ret2), Vector3.new(0.14, 0.05, i % 2 == 0 and 1.1 or 0.6), Color3_fromRGB_ret, i / 12, 0.3);
        local _ = i;
    end;

    local v120 = group(-0.6);
    ring(v120, 6, 22, 0.2, Color3_fromRGB_ret2, 0.2);
    local v121 = {};

    for i = 0, 5 do
        local v122 = i / 6 * 3.141592653589793 * 2 + 0.5235987755982988;
        local math_cos_ret = math.cos(v122);
        local math_sin_ret = math.sin(v122);
        v121[i] = Vector3.new(math_cos_ret, 0, math_sin_ret) * 10 * 0.6;
        local _ = i;
    end;

    for i = 0, 5 do
        local v123 = v121[i];
        local v124 = v121[(i + 2) % 6];
        add(v120, CFrame.lookAt((v123 + v124) / 2, v124), Vector3.new(0.14, 0.05, (v124 - v123).Magnitude), Color3_fromRGB_ret3, i / 6, 0.3);
        local _ = i;
    end;

    Model.Parent = workspace;

    return Model, u96;
end;

local u125 = nil;
local u126 = setmetatable({}, {
    __mode = "k"
});
local u127 = setmetatable({}, {
    __mode = "k"
});

local function chain3dTemplate() -- Line: 481
    -- upvalues: FX (copy)
    local v128 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v128 then
        v128 = v128:FindFirstChild("ChainSegment");
    end;

    return v128;
end;

local function chain3dBoneList(p129) -- Line: 486
    local Link01 = p129:FindFirstChild("Link01");
    local v130 = {};

    while Link01 do
        table.insert(v130, Link01);
        Link01 = Link01:FindFirstChildOfClass("Bone");
    end;

    return v130;
end;

local function chain3dRestOf() -- Line: 496
    -- upvalues: u125 (ref), FX (copy), chain3dBoneList (copy)
    if u125 then
        return u125;
    end;

    local v131 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v131 then
        v131 = v131:FindFirstChild("ChainSegment");
    end;

    if not v131 then
        return nil;
    end;

    local v132 = chain3dBoneList(v131);

    if #v132 < 2 then
        return nil;
    end;

    local WorldPosition = v132[1].WorldPosition;
    local Unit = (v132[#v132].WorldPosition - WorldPosition).Unit;
    local v133 = Unit:Cross(Vector3.new(0, 1, 0));

    if v133.Magnitude < 0.01 then
        v133 = Unit:Cross(Vector3.new(1, 0, 0));
    end;

    local Unit2 = v133.Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(WorldPosition, Unit2, Unit);
    local v134 = {
        Span = (v132[#v132].WorldPosition - WorldPosition).Magnitude,
        Part = CFrame_fromMatrix_ret:ToObjectSpace(v131.CFrame),
        Bones = {},
        Alpha = v131.Transparency
    };

    for i, v in ipairs(v132) do
        v134.Bones[i] = {
            Along = (v.WorldPosition - WorldPosition):Dot(Unit),
            Offset = CFrame.fromMatrix(v.WorldPosition, Unit2, Unit):ToObjectSpace(v.WorldCFrame)
        };
    end;

    v134.Span = math.max(v134.Span, v134.Bones[#v134.Bones].Along);
    u125 = v134;

    return v134;
end;

local function chain3dSegment(p135) -- Line: 525
    -- upvalues: FX (copy), chain3dRestOf (copy), u126 (copy), chain3dBoneList (copy)
    local v136 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v136 then
        v136 = v136:FindFirstChild("ChainSegment");
    end;

    if not (v136 and chain3dRestOf()) then
        return nil;
    end;

    local v137 = v136:Clone();
    v137.Archivable = false;
    v137.Anchored = true;
    v137.CanCollide = false;
    v137.CanQuery = false;
    v137.CanTouch = false;
    v137.CastShadow = false;
    v137.Transparency = 1;
    v137.Parent = p135 or workspace.Terrain;
    u126[v137] = chain3dBoneList(v137);

    return v137;
end;

local function chain3dCount(p138) -- Line: 543
    -- upvalues: chain3dRestOf (copy)
    local v139 = chain3dRestOf();
    local v140;

    if v139 then
        local math_floor_ret = math.floor(p138 / v139.Span + 0.5);
        v140 = math.clamp(math_floor_ret, 1, 10) or 0;
    else
        v140 = 0;
    end;

    return v140;
end;

local function chain3dLay(p141, p142, p143, p144) -- Line: 548
    -- upvalues: chain3dRestOf (copy), u126 (copy)
    local v145 = chain3dRestOf();

    if not v145 or #p141 == 0 then
        return;
    end;

    local u146 = { p142(0) };
    local u147 = { 0 };

    for i = 1, 16 do
        u146[i + 1] = p142(i / 16);
        u147[i + 1] = u147[i] + (u146[i + 1] - u146[i]).Magnitude;
        local _ = i;
    end;

    local u148 = u147[#u147];

    if u148 < 0.05 or p143 <= 0 then
        for _, v in ipairs(p141) do
            v.Transparency = 1;
        end;

        return;
    end;

    local v149 = u148 * (1 - math.clamp(p143, 0, 1));
    local v150 = u148 / #p141;
    local v151 = v150 / v145.Span;

    local function frameAt(p152) -- Line: 565
        -- upvalues: u148 (copy), u147 (copy), u146 (copy)
        local math_clamp_ret = math.clamp(p152, 0, u148);
        local v153 = 1;

        while v153 < 16 and u147[v153 + 1] < math_clamp_ret do
            v153 = v153 + 1;
        end;

        local v154 = u147[v153 + 1] - u147[v153];
        local v155 = v154 > 0 and ((math_clamp_ret - u147[v153]) / v154 or 0) or 0;
        local v156 = u146[v153 + 1] - u146[v153];
        local v157 = v156.Magnitude > 0.001 and v156.Unit or Vector3.new(0, 1, 0);
        local v158 = v157:Cross(Vector3.new(0, 1, 0));

        if v158.Magnitude < 0.01 then
            v158 = v157:Cross(Vector3.new(1, 0, 0));
        end;

        return CFrame.fromMatrix(u146[v153]:Lerp(u146[v153 + 1], v155), v158.Unit, v157);
    end;

    local v159 = {};
    local v160 = {};

    for i, v in ipairs(p141) do
        local v161 = (i - 1) * v150 - v149;

        if v161 + v150 <= 0.02 then
            v.Transparency = 1;
        else
            v.Transparency = v145.Alpha;

            if p144 then
                table.insert(v160, v);
                local v162 = frameAt(v161) * v145.Part;
                table.insert(v159, v162);
            else
                v.CFrame = frameAt(v161) * v145.Part;

                for i2, v2 in ipairs(u126[v] or {}) do
                    local v163 = v145.Bones[i2];

                    if v163 then
                        v2.WorldCFrame = frameAt(v161 + v163.Along * v151) * v163.Offset;
                    end;
                end;
            end;
        end;
    end;

    if #v160 > 0 then
        workspace:BulkMoveTo(v160, v159, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end;

local function chainCurve(u164, u165, p166, p167) -- Line: 610
    local u168 = u164:Lerp(u165, 0.5) + Vector3.new(0, p166, 0) + p167 * p166 * 0.35;

    return function(p169) -- Line: 612
        -- upvalues: u164 (copy), u168 (copy), u165 (copy)
        local v170 = 1 - p169;

        return u164 * v170 * v170 + u168 * 2 * v170 * p169 + u165 * p169 * p169;
    end;
end;

local function makeChain(p171, p172, p173) -- Line: 618
    -- upvalues: FX (copy), chain3dRestOf (copy), chain3dSegment (copy)
    local v174 = (p171 - 0.5) / 4 * 3.141592653589793 * 2 + (math.random() - 0.5) * 0.4;
    local math_cos_ret = math.cos(v174);
    local math_sin_ret = math.sin(v174);
    local v175 = p173:VectorToWorldSpace((Vector3.new(math_cos_ret, 0, math_sin_ret)));
    local v176 = p172.Position + v175 * 3.2;
    local v177 = { p172.Parent };
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v177;
    local v178 = workspace:Raycast(v176 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local v179 = (v178 and v178.Position or v176 - Vector3.new(0, 3, 0)) - Vector3.new(0, 0.2, 0);
    local v180 = v175 * 0.6 + Vector3.new(0, p171 % 2 * 0.9 - 0.2, 0);
    local v181 = p172.CFrame:VectorToObjectSpace(v180);
    local Magnitude = (p172.Position + v180 - v179).Magnitude;
    local v182 = math.ceil(Magnitude / 0.6) + 1;
    local math_clamp_ret = math.clamp(v182, 6, 26);
    local v183 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("ChainLink");
    local v184 = {
        Links = {},
        Anchor = v179,
        Contact = v181
    };
    local v185 = -math.sin(v174);
    local math_cos_ret2 = math.cos(v174);
    v184.Side = p173:VectorToWorldSpace((Vector3.new(v185, 0, math_cos_ret2)));
    v184.Born = 12 + (p171 - 1) * 9;
    local v186 = chain3dRestOf();
    local v187;

    if v186 then
        local math_floor_ret = math.floor(Magnitude / v186.Span + 0.5);
        v187 = math.clamp(math_floor_ret, 1, 10) or 0;
    else
        v187 = 0;
    end;

    if v187 <= 0 then
        for i = 1, math_clamp_ret do
            local v188 = v183 and v183:Clone() or Instance.new("Part");
            v188.Archivable = false;
            v188.Size = Vector3.new(0.52, 0.82, 0.12);
            v188.Anchored = true;
            v188.CanCollide = false;
            v188.CanQuery = false;
            v188.CanTouch = false;
            v188.Transparency = 1;
            v188.CFrame = CFrame.new(v179);
            v188.Parent = workspace.Terrain;
            v184.Links[i] = v188;
            local _ = i;
        end;

        return v184;
    end;

    for i = 1, v187 do
        v184.Links[i] = chain3dSegment();
        local _ = i;
    end;

    v184.Is3D = true;

    return v184;
end;

local function placeChain(p189, p190, p191) -- Line: 652
    -- upvalues: chain3dLay (copy), holder (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local math_clamp_ret = math.clamp((p191 - p189.Born) / 22, 0, 1);
    local v192 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

    if v192 <= 0 then
        return;
    end;

    local u193 = p190.CFrame:PointToWorldSpace(p189.Contact);
    local math_clamp_ret2 = math.clamp((p191 - 150) / 15, 0, 1);
    local v194 = (1.6 * (1 - v192) + 0.55) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2) * 0.85) + math.sin(p191 * 0.09 + p189.Born) * 0.08;
    local Anchor = p189.Anchor;
    local Side = p189.Side;
    local u195 = Anchor:Lerp(u193, 0.5) + Vector3.new(0, v194, 0) + Side * v194 * 0.35;

    local function v198(p196) -- Line: 612
        -- upvalues: Anchor (copy), u195 (copy), u193 (copy)
        local v197 = 1 - p196;

        return Anchor * v197 * v197 + u195 * 2 * v197 * p196 + u193 * p196 * p196;
    end;

    local v199 = #p189.Links;

    if p189.Is3D then
        chain3dLay(p189.Links, v198, v192);
        v199 = 0;
    end;

    for i, v in ipairs(v199 > 0 and (p189.Links or {}) or {}) do
        local v200 = (i - 1) / (v199 - 1);

        if v200 <= v192 then
            local v201 = v198(v200);
            local v202 = v198((math.min(v200 + 0.02, 1)));
            local v203 = (v202 - v201).Magnitude > 0.001 and ((v202 - v201).Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
            local v204 = v203:Cross(Vector3.new(0, 1, 0));
            v.CFrame = CFrame.fromMatrix(v201, (v204.Magnitude < 0.01 and Vector3.new(1, 0, 0) or v204).Unit, v203) * CFrame.Angles(0, i % 2 * 3.141592653589793 / 2, 0);
            v.Transparency = 0.3;
        else
            v.Transparency = 1;
        end;
    end;

    if v192 >= 1 and not p189.Latched then
        p189.Latched = true;
        local v205 = holder("Hit", u193);
        burst(v205, {
            Burst = 1,
            Shards = 8
        });

        if v205 then
            Debris:AddItem(v205, GameSpeed.Time(1.5));
        end;
    end;
end;

local function snapChain(p206, p207) -- Line: 693
    -- upvalues: TweenService (copy), GameSpeed (copy), Debris (copy)
    for _, v in ipairs(p206.Links) do
        if v.Transparency < 1 then
            local v208 = v.Position - (p207 and p207.Position or v.Position);
            local Vector3_new_ret = Vector3.new(v208.X, 0, v208.Z);
            local v209 = v.CFrame + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0)) * (3 + math.random() * 4);
            local v210 = 1.5 + math.random() * 3;
            local v211 = (v209 + Vector3.new(0, v210, 0)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
            TweenService:Create(v, GameSpeed.TweenInfo(0.45 + math.random() * 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                CFrame = v211
            }):Play();
        end;

        Debris:AddItem(v, GameSpeed.Time(1.2));
    end;
end;

local function comet(u212, u213, u214, u215, u216) -- Line: 707
    -- upvalues: holder (copy), GameSpeed (copy), RunService (copy), Debris (copy)
    local u217 = holder("Comet", u212);

    if not u217 then
        if u216 then
            u216();
        end;

        return;
    end;

    local u218 = u217:FindFirstChildWhichIsA("ParticleEmitter");

    if u218 then
        u218.Rate = 90;
    end;

    local u219 = GameSpeed.Clock();
    local u220 = nil;
    u220 = RunService.Heartbeat:Connect(function() -- Line: 721
        -- upvalues: u213 (copy), GameSpeed (ref), u219 (copy), u214 (copy), u212 (copy), u215 (copy), u217 (copy), u220 (ref), u218 (copy), Debris (ref), u216 (copy)
        local v221 = typeof(u213) == "function" and u213() or u213;
        local v222 = (GameSpeed.Clock() - u219) / u214;
        local math_clamp_ret = math.clamp(v222, 0, 1);
        local v223 = 1 - (1 - math_clamp_ret) ^ 2;
        local v224 = u212:Lerp(v221, v223);
        local v225 = math.sin(v223 * 3.141592653589793) * u215;
        local v226 = v224 + Vector3.new(0, v225, 0);
        u217.WorldPosition = v226;

        if math_clamp_ret >= 1 then
            u220:Disconnect();

            if u218 then
                u218.Rate = 0;
            end;

            Debris:AddItem(u217, GameSpeed.Time(0.6));

            if u216 then
                u216(v226);
            end;
        end;
    end);
end;

local function beamBetween(p227, p228, p229) -- Line: 740
    -- upvalues: FX (copy)
    local v230 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Beams") and FX.Soul:FindFirstChild("Kit").Beams:FindFirstChild(p227);

    if not v230 then
        return nil;
    end;

    local v231 = v230:Clone();
    v231.Archivable = false;
    v231.Attachment0 = p228;
    v231.Attachment1 = p229;
    v231.Enabled = true;
    v231.Parent = p228;

    return v231, v230.Width0, v230.Width1;
end;

local function terrainAttachment(p232) -- Line: 754
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p232;

    return Attachment;
end;

local function cracks(p233, p234) -- Line: 763
    -- upvalues: Color3_fromRGB_ret2 (copy), GameSpeed (copy), TweenService (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Debris (copy)
    local v235 = {};

    for i = 1, 10 do
        local v236 = (i + math.random() * 0.6) / 10 * 3.141592653589793 * 2;
        local math_cos_ret = math.cos(v236);
        local math_sin_ret = math.sin(v236);
        local v237 = p234:VectorToWorldSpace((Vector3.new(math_cos_ret, 0, math_sin_ret)));
        local Vector3_new_ret = Vector3.new(-v237.Z, 0, v237.X);
        local v238 = p233 + v237 * 1.2;
        local v239 = 4 + math.random(0, 2);
        local v240 = 7 + math.random() * 7;
        local _ = i;

        for i2 = 1, v239 do
            local v241 = v240 / v239;
            local v242 = v238 + v237 * v241 + Vector3_new_ret * (math.random() - 0.5) * v241 * 0.8;
            local Vector3_new_ret2 = Vector3.new(0.42 * (1 - (i2 - 1) / v239) + 0.08, 0.05, (v242 - v238).Magnitude + 0.1);
            local Part = Instance.new("Part");
            Part.Name = "Crack";
            Part.Shape = Enum.PartType.Block;
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret2;
            Part.Size = Vector3_new_ret2;
            Part.Transparency = 1;
            Part.Archivable = false;
            Part.CFrame = CFrame.lookAt((v238 + v242) / 2, v242);
            Part.Parent = workspace.Terrain;
            table.insert(v235, {
                Part = Part,
                Delay = (i2 - 1) * 0.035
            });
            v238 = v242;
            local _ = i2;
        end;
    end;

    for _, v in ipairs(v235) do
        GameSpeed.Delay(v.Delay, function() -- Line: 784
            -- upvalues: v (copy), TweenService (ref), GameSpeed (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref)
            v.Part.Transparency = 0;
            TweenService:Create(v.Part, GameSpeed.TweenInfo(0.25), {
                Color = Color3_fromRGB_ret3
            }):Play();
            GameSpeed.Delay(0.9 + math.random() * 0.4, function() -- Line: 787
                -- upvalues: TweenService (ref), v (ref), GameSpeed (ref), Color3_fromRGB_ret4 (ref)
                TweenService:Create(v.Part, GameSpeed.TweenInfo(0.8), {
                    Transparency = 1,
                    Color = Color3_fromRGB_ret4
                }):Play();
            end);
        end);
        Debris:AddItem(v.Part, GameSpeed.Time(2.6));
    end;
end;

local function chunks(p243, p244, p245, p246) -- Line: 796
    -- upvalues: GameSpeed (copy), RunService (copy)
    local v247 = p244 and (p244.Instance and p244.Instance:IsA("BasePart")) and p244.Instance.Color or Color3.fromRGB(70, 72, 80);
    local v248 = p244 and (p244.Material ~= Enum.Material.Air and p244.Material ~= Enum.Material.Water) and p244.Material or Enum.Material.Slate;

    if v248 == Enum.Material.Neon or (v248 == Enum.Material.ForceField or v248 == Enum.Material.Glass) then
        v248 = Enum.Material.Slate;
    end;

    local u249 = {};

    for i = 1, p245 or 18 do
        local v250 = (0.35 + math.random() * 0.85) * (p246 or 1);
        local v251 = v250 * (0.6 + math.random() * 0.6);
        local v252 = v250 * (0.7 + math.random() * 0.5);
        local Vector3_new_ret = Vector3.new(v250, v251, v252);
        local v253 = v247:Lerp(Color3.fromRGB(64, 66, 74), 0.45):Lerp(Color3.new(0, 0, 0), math.random() * 0.3);
        local Part = Instance.new("Part");
        Part.Name = "Chunk";
        Part.Shape = Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = v248 or Enum.Material.Neon;
        Part.Color = v253;
        Part.Size = Vector3_new_ret;
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.Transparency = 0;
        local v254 = math.random() * 3.141592653589793 * 2;
        local math_cos_ret = math.cos(v254);
        local math_sin_ret = math.sin(v254);
        local Vector3_new_ret2 = Vector3.new(math_cos_ret, 0, math_sin_ret);
        Part.CFrame = CFrame.new(p243 + Vector3_new_ret2 * (0.8 + math.random() * 1.5)) * CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
        Part.Parent = workspace.Terrain;
        local v255 = {
            Part = Part,
            Start = Part.CFrame
        };
        local v256 = Vector3_new_ret2 * (10 + math.random() * 16);
        local v257 = 18 + math.random() * 16;
        v255.Velocity = v256 + Vector3.new(0, v257, 0);
        local v258 = math.random() - 0.5;
        local v259 = math.random() - 0.5;
        local v260 = math.random() - 0.5;
        v255.Spin = Vector3.new(v258, v259, v260) * 14;
        v255.Floor = p243.Y + v250 * 0.3;
        table.insert(u249, v255);
        local _ = i;
    end;

    local u261 = GameSpeed.Clock();
    local u262 = nil;
    u262 = RunService.Heartbeat:Connect(function() -- Line: 815
        -- upvalues: GameSpeed (ref), u261 (copy), u249 (copy), u262 (ref)
        local v263 = GameSpeed.Clock() - u261;

        for _, v in ipairs(u249) do
            if v.Part.Parent then
                local v264 = v.Start.Position + v.Velocity * v263 + Vector3.new(0, -60 * v263 * v263, 0);

                if v264.Y < v.Floor then
                    v264 = Vector3.new(v264.X, v.Floor, v264.Z);
                end;

                local v265 = v.Spin * math.min(v263, 0.9);
                v.Part.CFrame = CFrame.new(v264) * v.Start.Rotation * CFrame.Angles(v265.X, v265.Y, v265.Z);

                if v263 > 1.1 then
                    v.Part.Transparency = math.clamp((v263 - 1.1) / 0.5, 0, 1);
                end;
            end;
        end;

        if v263 > 1.65 then
            u262:Disconnect();

            for _, v in ipairs(u249) do
                v.Part:Destroy();
            end;
        end;
    end);
end;

local function shockDome(p266, p267, p268, p269) -- Line: 839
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
    Part.Color = p269;
    Part.Size = Vector3.new(3, 3, 3);
    Part.Transparency = 1;
    Part.Archivable = false;
    Part.CFrame = CFrame.new(p266);
    Part.Transparency = 0;
    Part.Parent = workspace.Terrain;
    TweenService:Create(Part, GameSpeed.TweenInfo(p268, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(p267, p267 * 0.55, p267)
    }):Play();
    Debris:AddItem(Part, GameSpeed.Time(p268 + 0.1));
end;

local function screenFlash(p270, p271, p272) -- Line: 848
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
    Frame.BackgroundColor3 = p270;
    Frame.BackgroundTransparency = p271;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = LocalPlayer;
    TweenService:Create(Frame, GameSpeed.TweenInfo(p272, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
    Debris:AddItem(ScreenGui, GameSpeed.Time(p272 + 0.1));
end;

function v4.GraveScythe(u273, p274, u275) -- Line: 870
    -- upvalues: frameRotation (copy), buildGiant (copy), makeChain (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Lighting (copy), makeSigil (copy), Color3_fromRGB_ret3 (copy), holder (copy), beamBetween (copy), GameSpeed (copy), clipClock (copy), RunService (copy), placeChain (copy), burst (copy), Debris (copy), comet (copy), TweenService (copy), screenFlash (copy), snapChain (copy), shockDome (copy), cracks (copy), chunks (copy)
    local u276;

    if p274 then
        u276 = p274:FindFirstChild("HumanoidRootPart") or p274.PrimaryPart;

        if not u276 then
            if p274 then
                u276 = p274:FindFirstChild("Torso") or p274:FindFirstChild("UpperTorso") or (p274:FindFirstChild("HumanoidRootPart") or p274.PrimaryPart);
            else
                u276 = p274;
            end;
        end;
    else
        u276 = p274;
    end;

    local u277;

    if u275 then
        u277 = u275:FindFirstChild("Torso") or u275:FindFirstChild("UpperTorso") or (u275:FindFirstChild("HumanoidRootPart") or u275.PrimaryPart);
    else
        u277 = u275;
    end;

    if not (u276 and u277) then
        return;
    end;

    local Vector3_new_ret = Vector3.new(u277.Position.X, u276.Position.Y, u277.Position.Z);

    if (Vector3_new_ret - u276.Position).Magnitude < 0.1 then
        Vector3_new_ret = u276.Position + u276.CFrame.LookVector;
    end;

    local Rotation = CFrame.lookAt(u276.Position, Vector3_new_ret).Rotation;
    local u278 = CFrame.Angles(0, -0.3141592653589793, 0) * Rotation;
    local Position = u277.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u275, p274 };
    local u279 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local u280 = u279 and u279.Position or Position - Vector3.new(0, 3, 0);
    local v281 = u278 * frameRotation(165);
    local u282 = u280 - Vector3.new(0, 2.8, 0) - v281:VectorToWorldSpace(Vector3.new(-6.64625, 5.625, -11.35275));
    local u283 = Rotation:VectorToWorldSpace(Vector3.new(0, 1.5, -4.5));
    local u284, u285, u286, u287, u288, u289 = buildGiant();
    local v290;

    if p274 then
        v290 = p274:FindFirstChild("Torso") or p274:FindFirstChild("UpperTorso") or (p274:FindFirstChild("HumanoidRootPart") or p274.PrimaryPart);
    else
        v290 = p274;
    end;

    local u291 = v290 or u276;
    local v292 = u273.SoulStatuses and u273.SoulStatuses[u275];
    local v293 = v292 and #v292.Loops or 0;
    local u294 = {};

    for i = 1, math.max(4 - v293, 1) do
        u294[i] = makeChain(v293 + i, u277, Rotation);
        local _ = i;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3_fromRGB_ret;
    Highlight.OutlineColor = Color3_fromRGB_ret2;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
    Highlight.Adornee = u275;
    Highlight.Parent = workspace.Terrain;
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "GraveScytheDark";
    ColorCorrectionEffect.Parent = Lighting;
    local u295, u296 = makeSigil(u280 + Vector3.new(0, 0.07, 0));
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret3;
    PointLight.Range = 20;
    PointLight.Brightness = 0;
    PointLight.Parent = u296[1].Root;
    local u297 = holder("Drain", u280 + Vector3.new(0, 0.3, 0), 2);
    local u298;

    if u297 then
        u298 = u297:FindFirstChildWhichIsA("ParticleEmitter");
    else
        u298 = u297;
    end;

    if u298 then
        u298.Enabled = true;
        u298.Rate = 0;
    end;

    local u299 = holder("Aura", u291.Position, 1.3);
    local u300 = {};

    if u299 then
        for _, child in ipairs(u299:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                u300[child] = child.Rate > 0 and (child.Rate or 20) or 20;
                child.Enabled = true;
                child.Rate = 0;
            end;
        end;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = u280 + Vector3.new(0, 80, 0);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Archivable = false;
    Attachment2.Parent = workspace.Terrain;
    Attachment2.WorldPosition = u280 + Vector3.new(0, 10, 0);
    local u301, u302, u303 = beamBetween("Grave", Attachment, Attachment2);
    local u304, u305, u306 = beamBetween("GraveOuter", Attachment, Attachment2);
    local u307 = {};

    local function once(p308, p309, p310, p311) -- Line: 936
        -- upvalues: u307 (copy)
        if not u307[p308] and p309 <= p310 then
            u307[p308] = true;
            task.spawn(p311);
        end;
    end;

    u273:PlaySound("ChainRattle", u277);
    local u312 = clipClock(p274, "GraveScythe", (GameSpeed.Clock()));
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local u313 = "GraveScytheCam" .. tostring(math.random(1, 1000000));
    local u314 = {
        Bound = false,
        Offset = CFrame.new(),
        Fov = workspace_CurrentCamera.FieldOfView
    };

    local function releaseCamera() -- Line: 950
        -- upvalues: u314 (copy), RunService (ref), u313 (copy), workspace_CurrentCamera (copy)
        if u314.Bound then
            u314.Bound = false;
            RunService:UnbindFromRenderStep(u313);
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * u314.Offset:Inverse();
            workspace_CurrentCamera.FieldOfView = u314.Fov;
            u314.Offset = CFrame.new();
        end;
    end;

    if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
        u314.Bound = true;
        RunService:BindToRenderStep(u313, Enum.RenderPriority.Camera.Value + 3, function() -- Line: 961
            -- upvalues: u312 (copy), u314 (copy), RunService (ref), u313 (copy), workspace_CurrentCamera (copy), u280 (copy)
            local v315 = u312();

            if v315 > 217 then
                if u314.Bound then
                    u314.Bound = false;
                    RunService:UnbindFromRenderStep(u313);
                    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * u314.Offset:Inverse();
                    workspace_CurrentCamera.FieldOfView = u314.Fov;
                    u314.Offset = CFrame.new();
                end;

                return;
            end;

            local math_clamp_ret = math.clamp((v315 - 85) / 40, 0, 1);
            local math_clamp_ret2 = math.clamp((v315 - 172) / 43, 0, 1);
            local v316 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
            local v317 = workspace_CurrentCamera.CFrame * u314.Offset:Inverse();

            if not u314.Target and v316 > 0 then
                local v318 = v317.Position - v317.LookVector * 10 + Vector3.new(0, 2, 0);
                u314.Target = v317:Inverse() * CFrame.lookAt(v318, u280 + Vector3.new(0, 13, 0));
            end;

            local v319 = u314.Target and CFrame.new():Lerp(u314.Target, v316) or CFrame.new();
            workspace_CurrentCamera.CFrame = v317 * v319;
            u314.Offset = v319;
            workspace_CurrentCamera.FieldOfView = u314.Fov + 12 * v316;
        end);
    end;

    local u320 = nil;

    local function cleanup() -- Line: 981
        -- upvalues: u320 (ref), u314 (copy), RunService (ref), u313 (copy), workspace_CurrentCamera (copy), u284 (copy), Highlight (copy), ColorCorrectionEffect (copy), u295 (copy), Attachment (copy), Attachment2 (copy), u297 (copy), u299 (copy), u294 (copy)
        u320:Disconnect();

        if u314.Bound then
            u314.Bound = false;
            RunService:UnbindFromRenderStep(u313);
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * u314.Offset:Inverse();
            workspace_CurrentCamera.FieldOfView = u314.Fov;
            u314.Offset = CFrame.new();
        end;

        u284:Destroy();
        Highlight:Destroy();
        ColorCorrectionEffect:Destroy();
        u295:Destroy();
        Attachment:Destroy();
        Attachment2:Destroy();

        for _, v in ipairs({ u297, u299 }) do
            if v then
                v:Destroy();
            end;
        end;

        for _, v in ipairs(u294) do
            if not v.Snapped then
                for _, v2 in ipairs(v.Links) do
                    v2:Destroy();
                end;
            end;
        end;
    end;

    local function bladePoint(p321, p322) -- Line: 1003
        return p321 * ((Vector3.new(-1.1725, 3.8822, -2.5379) * (1 - p322) + Vector3.new(-2.6585, 2.25, -4.5411) * p322) * 2.5);
    end;

    local u323 = nil;
    u320 = RunService.Heartbeat:Connect(function() -- Line: 1007
        -- upvalues: u323 (ref), cleanup (copy)
        local success, result = pcall(u323);

        if not success then
            warn("[GraveUnionFX] GraveScythe", result);
            cleanup();
        end;
    end);

    u323 = function() -- Line: 1014
        -- upvalues: u312 (copy), u277 (copy), cleanup (copy), u294 (copy), placeChain (ref), ColorCorrectionEffect (copy), u296 (copy), PointLight (copy), u298 (copy), u299 (copy), u300 (copy), u291 (copy), u283 (copy), u278 (copy), frameRotation (ref), u282 (copy), u284 (copy), u285 (copy), u286 (copy), u287 (copy), u288 (copy), Attachment2 (copy), u301 (copy), u302 (copy), u303 (copy), u304 (copy), u305 (copy), u306 (copy), u273 (copy), u289 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), u280 (copy), comet (ref), u307 (copy), TweenService (ref), screenFlash (ref), snapChain (ref), u275 (copy), u276 (copy), shockDome (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref), cracks (ref), Rotation (copy), chunks (ref), u279 (copy), beamBetween (ref), Highlight (copy)
        local v324 = u312();

        if not u277.Parent or v324 > 290 then
            cleanup();

            return;
        end;

        if v324 < 165 then
            for _, v in ipairs(u294) do
                placeChain(v, u277, v324);
            end;
        end;

        local math_clamp_ret = math.clamp((v324 - 8) / 92, 0, 1);
        local math_clamp_ret2 = math.clamp((v324 - 182) / 44, 0, 1);
        local v325 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
        local v326 = v324 >= 165 and (math.max(0, 1 - (v324 - 165) / 10) or 0) or 0;
        ColorCorrectionEffect.Brightness = -0.05 * v325 + 0.1 * v326;
        ColorCorrectionEffect.Contrast = 0.08 * v325 + 0.1 * v326;
        ColorCorrectionEffect.Saturation = -0.35 * v325;
        ColorCorrectionEffect.TintColor = Color3.new(1, 1, 1):Lerp(Color3.fromRGB(196, 214, 255), v325);
        local math_clamp_ret3 = math.clamp((v324 - 14) / 56, 0, 1);
        local v327 = math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
        local math_clamp_ret4 = math.clamp((v324 - 150) / 15, 0, 1);
        local v328 = math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4);
        local v329;

        if v324 >= 165 then
            local math_clamp_ret5 = math.clamp((v324 - 165 - 4) / 32, 0, 1);
            v329 = math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5) or 0;
        else
            v329 = 0;
        end;

        local v330 = math.sin(v324 * 0.18) * 0.08;

        for _, v in ipairs(u296) do
            v.Root.CFrame = CFrame.new(v.Root.Position) * CFrame.Angles(0, v324 / 60 * v.Spin * (1 + v328 * 2.5), 0);

            for _, v2 in ipairs(v.Parts) do
                local v331 = 1 - (v2.Order < v327 * 1.0001 and 1 or 0) * (1 - math.clamp(v2.Base - v328 * 0.35 + v330, 0, 1)) * (1 - v329);

                if math.abs(v331 - v2.Shown) > 0.01 then
                    v2.Shown = v331;
                    v2.Part.Transparency = v331;
                end;
            end;
        end;

        PointLight.Brightness = (1.5 + v328 * 4) * v327 * (1 - v329);

        if u298 then
            u298.Rate = 40 * v327 * (1 - v328);
        end;

        if u299 then
            local math_clamp_ret5 = math.clamp((v324 - 20) / 40, 0, 1);
            local math_clamp_ret6 = math.clamp((v324 - 161) / 10, 0, 1);
            local v332 = math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - 2 * math_clamp_ret6));

            for i, v in pairs(u300) do
                i.Rate = v * v332;
            end;

            u299.WorldPosition = u291.Position;
        end;

        local math_clamp_ret5 = math.clamp((v324 - 110) / 25, 0, 1);
        local math_clamp_ret6 = math.clamp((v324 - 188) / 17, 0, 1);
        local v333 = math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5) * (1 - math_clamp_ret6 * math_clamp_ret6 * (3 - 2 * math_clamp_ret6));
        local v334;

        if v324 > 165 then
            local math_clamp_ret7 = math.clamp((v324 - 165) / 23, 0, 1);
            v334 = 1.4 * (math_clamp_ret7 * math_clamp_ret7 * (3 - 2 * math_clamp_ret7)) or 0;
        else
            v334 = 0;
        end;

        local math_clamp_ret7 = math.clamp((v324 - 188) / 17, 0, 1);
        local math_clamp_ret8 = math.clamp((v324 - 150) / 15, 0, 1);
        local v335 = u278 * frameRotation(v324);
        local u336 = CFrame.new(u282 + u283 * (1 - math_clamp_ret8 * math_clamp_ret8 * (3 - 2 * math_clamp_ret8)) - Vector3.new(0, v334 + 2 * (math_clamp_ret7 * math_clamp_ret7 * (3 - 2 * math_clamp_ret7)), 0)) * v335;

        if u284.Parent then
            for _, v in ipairs(u285) do
                v.Part.CFrame = u336 * CFrame.new(v.Local.Position * 2.5) * v.Local.Rotation;
                v.Part.Transparency = 1 - (1 - v.Transparency) * v333;
            end;

            u286.Brightness = (3 + 5 * v328 * (1 - v329)) * v333;
            local math_clamp_ret9 = math.clamp((v324 - 127) / 12, 0, 1);
            local math_clamp_ret10 = math.clamp((v324 - 188) / 10, 0, 1);
            local v337 = math_clamp_ret9 * math_clamp_ret9 * (3 - 2 * math_clamp_ret9) * (1 - math_clamp_ret10 * math_clamp_ret10 * (3 - 2 * math_clamp_ret10));

            for _, v in ipairs(u287) do
                v.Emitter.Rate = v.Rate * v337;
            end;

            local v338;

            if v324 >= 148 then
                v338 = v324 <= 166;
            else
                v338 = false;
            end;

            u288.Enabled = v338;
        end;

        if v324 > 207 and u284.Parent then
            u284:Destroy();
        end;

        local math_clamp_ret9 = math.clamp((v324 - 98) / 14, 0, 1);
        local math_clamp_ret10 = math.clamp((v324 - 130) / 16, 0, 1);
        local v339 = math_clamp_ret9 * math_clamp_ret9 * (3 - 2 * math_clamp_ret9) * (1 - math_clamp_ret10 * math_clamp_ret10 * (3 - 2 * math_clamp_ret10));
        Attachment2.WorldPosition = u336 * Vector3.new(-4.0457497, 8.48135, -7.84715);

        if u301 then
            u301.Width0 = u302 * 1.4 * v339;
            u301.Width1 = u303 * 2.2 * v339;
            u301.Enabled = v339 > 0.01;
        end;

        if u304 then
            u304.Width0 = u305 * 2 * v339;
            u304.Width1 = u306 * 3.2 * v339;
            u304.Enabled = v339 > 0.01;
        end;

        local function v347() -- Line: 1094
            -- upvalues: u273 (ref), u289 (ref), holder (ref), Attachment2 (ref), burst (ref), Debris (ref), GameSpeed (ref), u284 (ref), u280 (ref), comet (ref), u312 (ref), u282 (ref), u283 (ref), u278 (ref), frameRotation (ref)
            u273:PlaySound("StolenSoulForm", u289);
            u273:PlaySound("SoulwardenRise", u289);
            local v340 = holder("Gather", Attachment2.WorldPosition, 2.5);

            if v340 then
                v340.Parent = workspace;
                burst(v340, {
                    Halo = 3,
                    Core = 2,
                    Motes = 40
                });
                Debris:AddItem(v340, GameSpeed.Time(1.5));
            end;

            for i = 1, 60 do
                GameSpeed.Delay((i - 1) / 60 * 0.5, function() -- Line: 1104
                    -- upvalues: u284 (ref), u280 (ref), comet (ref), u312 (ref), u282 (ref), u283 (ref), u278 (ref), frameRotation (ref)
                    if not u284.Parent then
                        return;
                    end;

                    local math_random_ret = math.random();
                    local v341 = math.random() * 3.141592653589793 * 2;
                    local v342 = 10 + math.random() * 8;
                    local v343 = math.cos(v341) * v342;
                    local v344 = 1 + math.random() * 12;
                    local v345 = math.sin(v341) * v342;
                    comet(u280 + Vector3.new(v343, v344, v345), function() -- Line: 1112
                        -- upvalues: u312 (ref), u282 (ref), u283 (ref), u278 (ref), frameRotation (ref), math_random_ret (copy)
                        local v346 = u312();
                        local CFrame_new = CFrame.new;
                        local math_clamp_ret11 = math.clamp((v346 - 150) / 15, 0, 1);

                        return CFrame_new(u282 + u283 * (1 - math_clamp_ret11 * math_clamp_ret11 * (3 - 2 * math_clamp_ret11))) * u278 * frameRotation(v346) * ((Vector3.new(-1.1725, 3.8822, -2.5379) * (1 - math_random_ret) + Vector3.new(-2.6585, 2.25, -4.5411) * math_random_ret) * 2.5);
                    end, 0.45 + math.random() * 0.35, 2.5);
                end);
                local _ = i;
            end;
        end;

        if not u307.Wisps and v324 >= 100 then
            u307.Wisps = true;
            task.spawn(v347);
        end;

        local function v349() -- Line: 1119
            -- upvalues: holder (ref), u336 (copy), burst (ref), Debris (ref), GameSpeed (ref)
            local v348 = holder("Charge", u336 * Vector3.new(-4.41725, 8.0733, -8.34795), 3);
            burst(v348, {
                Glow = 2,
                Core = 2,
                Tongues = 20
            });

            if v348 then
                Debris:AddItem(v348, GameSpeed.Time(1));
            end;
        end;

        if not u307.Formed and v324 >= 135 then
            u307.Formed = true;
            task.spawn(v349);
        end;

        if v324 >= 150 and (v324 < 165 and u284.Parent) then
            local math_floor_ret = math.floor((v324 - 150) / 2);

            if not u307["Ghost" .. math_floor_ret] then
                u307["Ghost" .. math_floor_ret] = true;

                for _, v in ipairs(u285) do
                    if v.Transparency < 1 then
                        v.Part.Archivable = true;
                        local v350 = v.Part:Clone();
                        v.Part.Archivable = false;
                        v350.Archivable = false;

                        for _, child in ipairs(v350:GetChildren()) do
                            child:Destroy();
                        end;

                        v350.Material = Enum.Material.Neon;
                        v350.Color = Color3.fromRGB(82, 124, 174);
                        v350.Transparency = 0.7;
                        v350.Parent = workspace.Terrain;
                        TweenService:Create(v350, GameSpeed.TweenInfo(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        Debris:AddItem(v350, GameSpeed.Time(0.35));
                    end;
                end;
            end;
        end;

        local function v351() -- Line: 1150
            -- upvalues: u273 (ref), u289 (ref), u277 (ref)
            u273:PlaySoundOnBeat("ReaperHarvest", u289, 0.21666666666666667);
            u273:PlaySound("CondemnChains", u277);
        end;

        if not u307.Swing and v324 >= 152 then
            u307.Swing = true;
            task.spawn(v351);
        end;

        local function v352() -- Line: 1154
            -- upvalues: u273 (ref), u291 (ref)
            u273:PlaySound("KnellToll", u291);
        end;

        if not u307.Toll and v324 >= 8 then
            u307.Toll = true;
            task.spawn(v352);
        end;

        local function v367() -- Line: 1157
            -- upvalues: u273 (ref), u277 (ref), screenFlash (ref), u294 (ref), snapChain (ref), u275 (ref), holder (ref), u280 (ref), burst (ref), u276 (ref), Debris (ref), GameSpeed (ref), shockDome (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref), cracks (ref), Rotation (ref), chunks (ref), u279 (ref), beamBetween (ref), TweenService (ref), Highlight (ref)
            u273:PlaySound("OssScytheHit", u277);
            u273:PlaySound("ColossusSlam", u277);
            u273:PlaySound("StormThunder", u277);
            u273:PlaySound("ChainSnap", u277);
            u273:CameraShake(1.7, 0.7);
            screenFlash(Color3.fromRGB(210, 235, 255), 0.6, 0.35);

            for _, v in ipairs(u294) do
                v.Snapped = true;
                snapChain(v, u277);
            end;

            if u273.SoulStatusRelease then
                u273:SoulStatusRelease(u275);
            end;

            local v353 = holder("Ground", u280 + Vector3.new(0, 0.15, 0), 2.2);
            burst(v353, {
                Ring = 3,
                Tongues = 30,
                Sparks = 40,
                Column = 8
            });
            local v354 = holder("Bolt", u280 + Vector3.new(0, 1.2, 0), 1.8);
            burst(v354, {
                Blast = 2,
                Shock = 2,
                Burst = 3,
                Flash = 1,
                Shards = 40,
                Smoke = 10,
                Burn = 14
            });
            local v355 = holder("Hit", u277.Position + (u276.Position - u277.Position).Unit * 1, 1.5);
            burst(v355, {
                Slash = 1,
                Burst = 2,
                Shards = 22,
                Smoke = 6
            });
            local v356 = holder("Echo", u277.Position, 2);
            burst(v356, {
                Flare = 2,
                Slash = 1
            });
            local v357 = holder("Wither", u280 + Vector3.new(0, 0.5, 0), 1.6);
            burst(v357, {
                Ash = 36
            });

            for _, v in ipairs({
                v353,
                v354,
                v355,
                v356,
                v357
            }) do
                if v then
                    Debris:AddItem(v, GameSpeed.Time(3));
                end;
            end;

            shockDome(u280, 34, 0.6, Color3_fromRGB_ret2);
            GameSpeed.Delay(0.08, function() -- Line: 1187
                -- upvalues: shockDome (ref), u280 (ref), Color3_fromRGB_ret3 (ref)
                shockDome(u280, 22, 0.45, Color3_fromRGB_ret3);
            end);
            cracks(u280 + Vector3.new(0, 0.06, 0), Rotation);
            chunks(u280 + Vector3.new(0, 0.2, 0), u279);
            local Attachment3 = Instance.new("Attachment");
            Attachment3.Archivable = false;
            Attachment3.Parent = workspace.Terrain;
            Attachment3.WorldPosition = u280;
            local Attachment4 = Instance.new("Attachment");
            Attachment4.Archivable = false;
            Attachment4.Parent = workspace.Terrain;
            Attachment4.WorldPosition = u280 + Vector3.new(0, 55, 0);
            local v358, v359, v360 = beamBetween("Grave", Attachment3, Attachment4);
            local v361, v362, v363 = beamBetween("GraveOuter", Attachment3, Attachment4);
            local PointLight2 = Instance.new("PointLight");
            PointLight2.Color = Color3_fromRGB_ret2;
            PointLight2.Range = 45;
            PointLight2.Brightness = 9;
            PointLight2.Parent = Attachment3;

            for _, v in ipairs({
                {
                    v358,
                    v359,
                    v360,
                    5
                },
                {
                    v361,
                    v362,
                    v363,
                    7
                }
            }) do
                if v[1] then
                    local v364 = v[1];
                    local v365 = v[3] * v[4] * 0.4;
                    v[1].Width0 = v[2] * v[4];
                    v364.Width1 = v365;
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
            local v366 = holder("Ground", u280 + Vector3.new(0, 0.2, 0), 4.5);
            burst(v366, {
                Ring = 2
            });

            if v366 then
                Debris:AddItem(v366, GameSpeed.Time(2));
            end;
        end;

        if not u307.Slam and v324 >= 165 then
            u307.Slam = true;
            task.spawn(v367);
        end;

        local function v368() -- Line: 1220
            -- upvalues: u273 (ref), u277 (ref)
            u273:PlaySound("OreCrumble", u277);
        end;

        if not u307.Rumble and v324 >= 169 then
            u307.Rumble = true;
            task.spawn(v368);
        end;

        local function v373() -- Line: 1223
            -- upvalues: u273 (ref), u277 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), comet (ref), u291 (ref)
            u273:PlaySound("BarrowSoulRip", u277);
            local v369 = holder("Body", u277.Position, 1.6);
            burst(v369, {
                Flare = 1,
                FireCore = 6,
                Sparks = 20
            });

            if v369 then
                Debris:AddItem(v369, GameSpeed.Time(2));
            end;

            comet(u277.Position + Vector3.new(0, 1, 0), function() -- Line: 1230
                -- upvalues: u291 (ref)
                return u291.Position;
            end, 0.6, 4, function(p370) -- Line: 1230
                -- upvalues: u273 (ref), u291 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
                u273:PlaySound("StolenSoulReturn", u291);
                local v371 = holder("Drain", u291.Position, 1.4);
                burst(v371, {
                    Motes = 26
                });
                local v372 = holder("Echo", u291.Position, 1.4);
                burst(v372, {
                    Flare = 1
                });

                for _, v in ipairs({ v371, v372 }) do
                    if v then
                        Debris:AddItem(v, GameSpeed.Time(2));
                    end;
                end;
            end);
        end;

        if not u307.Rip and v324 >= 171 then
            u307.Rip = true;
            task.spawn(v373);
        end;

        local function v378() -- Line: 1243
            -- upvalues: u284 (ref), u273 (ref), u289 (ref), u336 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), comet (ref), u291 (ref)
            if not u284.Parent then
                return;
            end;

            u273:PlaySound("SoulDissolve", u289);

            for i = 0, 6 do
                local v374 = i / 6;
                local v375 = u336 * ((Vector3.new(-1.1725, 3.8822, -2.5379) * (1 - v374) + Vector3.new(-2.6585, 2.25, -4.5411) * v374) * 2.5);
                local v376 = holder("Body", v375, 1.5);
                burst(v376, {
                    Unravel = 12,
                    Sparks = 8
                });

                if v376 then
                    Debris:AddItem(v376, GameSpeed.Time(2));
                end;

                local v377;

                if i % 2 == 0 then
                    comet(v375, function() -- Line: 1257
                        -- upvalues: u291 (ref)
                        return u291.Position;
                    end, v374 * 0.3 + 0.7, 2.5);
                    v377 = i;
                else
                    v377 = i;
                end;
            end;
        end;

        if not u307.Unravel and v324 >= 188 then
            u307.Unravel = true;
            task.spawn(v378);
        end;
    end;
end;

function v4.ReaperReap(u379, u380, p381) -- Line: 1270
    -- upvalues: clipClock (copy), GameSpeed (copy), RunService (copy), holder (copy), burst (copy), Debris (copy)
    local u382;

    if u380 then
        u382 = u380:FindFirstChild("HumanoidRootPart") or u380.PrimaryPart;

        if not u382 then
            if u380 then
                u382 = u380:FindFirstChild("Torso") or u380:FindFirstChild("UpperTorso") or (u380:FindFirstChild("HumanoidRootPart") or u380.PrimaryPart);
            else
                u382 = u380;
            end;
        end;
    else
        u382 = u380;
    end;

    local v383;

    if u380 then
        v383 = u380:FindFirstChild("RightGrip");
    else
        v383 = u380;
    end;

    if not u382 then
        return;
    end;

    local u384 = typeof(p381) == "Instance" and { p381 } or p381 or {};
    local Torso = u380:FindFirstChild("Torso");
    local u385 = Torso and Torso.Size.Y / 2 or 1;
    local u386, u387;

    if v383 then
        local Attachment = Instance.new("Attachment");
        Attachment.Position = Vector3.new(0.035, 4.2, -0.874) * u385;
        Attachment.Parent = v383;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Position = Vector3.new(-1.9841, 3.1108, -3.621) * u385;
        Attachment2.Parent = v383;
        u386 = Instance.new("Trail");
        u386.Attachment0 = Attachment;
        u386.Attachment1 = Attachment2;
        u386.Color = ColorSequence.new(Color3.fromRGB(150, 212, 255), Color3.fromRGB(82, 124, 174));
        u386.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.6, 0.7), NumberSequenceKeypoint.new(1, 1) });
        u386.LightEmission = 1;
        u386.Lifetime = 0.22;
        u386.FaceCamera = false;
        u386.Enabled = false;
        u386.Parent = v383;
        u387 = { Attachment, Attachment2, u386 };
    else
        u387 = {};
        u386 = nil;
    end;

    local u388 = clipClock(u380, "Reap");
    local u389 = {};
    local u390 = nil;
    local u391 = GameSpeed.Clock();
    local u392 = "ReaperReap";

    local function v399(p393, p394, p395) -- Line: 232
        -- upvalues: u389 (copy), u390 (ref), RunService (ref), u388 (copy), u392 (copy), GameSpeed (ref), u391 (copy)
        table.insert(u389, {
            Frame = p393,
            Fn = p395 or p394
        });
        table.sort(u389, function(p396, p397) -- Line: 234
            return p396.Frame < p397.Frame;
        end);

        if not u390 then
            u390 = RunService.Heartbeat:Connect(function() -- Line: 236
                -- upvalues: u388 (ref), u389 (ref), u392 (ref), GameSpeed (ref), u391 (ref), u390 (ref)
                local v398 = u388();

                while u389[1] and u389[1].Frame <= v398 do
                    local table_remove_ret = table.remove(u389, 1);
                    task.spawn(function() -- Line: 240
                        -- upvalues: table_remove_ret (copy), u392 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u392, result);
                        end;
                    end);
                end;

                if not u389[1] or GameSpeed.Clock() - u391 > 15 then
                    u390:Disconnect();
                end;
            end);
        end;
    end;

    v399(32, function() -- Line: 1304
        -- upvalues: u386 (ref), u379 (copy), u382 (copy)
        if u386 then
            u386.Enabled = true;
        end;

        u379:PlaySoundOnBeat("ReaperReapSwing", u382, 0.13333333333333333);
    end);
    v399(40, function() -- Line: 1310
        -- upvalues: u382 (copy), u385 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        local LookVector = u382.CFrame.LookVector;
        local v400 = holder("Echo", u382.Position + Vector3.new(LookVector.X, 0, LookVector.Z).Unit * 4 * u385, 1.6 * u385);
        burst(v400, {
            Slash = 2,
            Flare = 1
        });

        if v400 then
            Debris:AddItem(v400, GameSpeed.Time(1.5));
        end;
    end);
    v399(45, function() -- Line: 1319
        -- upvalues: u379 (copy), u382 (copy), u380 (copy), holder (ref), u385 (copy), burst (ref), Debris (ref), GameSpeed (ref), u384 (ref)
        u379:PlaySound("OssScytheHit", u382);
        u379:CameraShake(0.35, 0.2);
        local Position = u382.Position;
        local v401 = { u380 };
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v401;
        local v402 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
        local LookVector = u382.CFrame.LookVector;
        local v403 = holder("Ground", (v402 and v402.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(LookVector.X, 0, LookVector.Z).Unit * 2.5 * u385 + Vector3.new(0, 0.15, 0), 1.2);
        burst(v403, {
            Ring = 1,
            Tongues = 10,
            Sparks = 12
        });

        if v403 then
            Debris:AddItem(v403, GameSpeed.Time(2));
        end;

        local v404 = {};

        for _, v in ipairs(u384) do
            local v405;

            if v then
                v405 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
            else
                v405 = v;
            end;

            if v405 then
                table.insert(v404, {
                    Body = v405,
                    Distance = (v405.Position - u382.Position).Magnitude
                });
            end;
        end;

        table.sort(v404, function(p406, p407) -- Line: 1337
            return p406.Distance < p407.Distance;
        end);

        for i, v in ipairs(v404) do
            GameSpeed.Delay((i - 1) * 0.05, function() -- Line: 1339
                -- upvalues: v (copy), u382 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
                if not v.Body.Parent then
                    return;
                end;

                local v408 = u382.Position - v.Body.Position;
                local Vector3_new_ret = Vector3.new(v408.X, 0, v408.Z);
                local v409 = holder("Hit", v.Body.Position + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 0.8);
                burst(v409, {
                    Slash = 1,
                    Burst = 1,
                    Shards = 12,
                    Smoke = 3
                });
                local v410 = holder("Echo", v.Body.Position);
                burst(v410, {
                    Slash = 1
                });

                for _, v2 in ipairs({ v409, v410 }) do
                    if v2 then
                        Debris:AddItem(v2, GameSpeed.Time(1.5));
                    end;
                end;
            end);
        end;
    end);
    v399(49, function() -- Line: 1358
        -- upvalues: u386 (ref), u387 (ref), Debris (ref), GameSpeed (ref)
        if u386 then
            u386.Enabled = false;
        end;

        for _, v in ipairs(u387) do
            Debris:AddItem(v, GameSpeed.Time(0.5));
        end;
    end);
end;

local function gripScale(p411) -- Line: 1379
    if p411 then
        p411 = p411:FindFirstChild("Torso");
    end;

    return p411 and p411.Size.Y / 2 or 1;
end;

local function soulTrail(p412, p413, p414, p415) -- Line: 1384
    local Attachment = Instance.new("Attachment");
    Attachment.Position = p413 * p415;
    Attachment.Parent = p412;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = p414 * p415;
    Attachment2.Parent = p412;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Color = ColorSequence.new(Color3.fromRGB(150, 212, 255), Color3.fromRGB(82, 124, 174));
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.6, 0.7), NumberSequenceKeypoint.new(1, 1) });
    Trail.LightEmission = 1;
    Trail.Lifetime = 0.24;
    Trail.FaceCamera = false;
    Trail.Enabled = false;
    Trail.Parent = p412;

    return Trail, { Attachment, Attachment2, Trail };
end;

local function flat(p416) -- Line: 1404
    local Vector3_new_ret = Vector3.new(p416.X, 0, p416.Z);

    return Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);
end;

local u417 = { 0.35, 0.65, 0.95 };

local function playingTrack(p418, p419) -- Line: 1418
    local v420;

    if p418 then
        v420 = p418:FindFirstChild("Animations");
    else
        v420 = p418;
    end;

    if v420 then
        v420 = v420:FindFirstChild(p419);
    end;

    if p418 then
        p418 = p418:FindFirstChildOfClass("Humanoid");
    end;

    if p418 then
        p418 = p418:FindFirstChildOfClass("Animator");
    end;

    if not (v420 and p418) then
        return nil;
    end;

    for _, v in ipairs(p418:GetPlayingAnimationTracks()) do
        if v.Animation and v.Animation.AnimationId == v420.AnimationId then
            return v;
        end;
    end;
end;

local function gouge(p421, p422, p423, p424) -- Line: 1433
    -- upvalues: Color3_fromRGB_ret2 (copy), TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Debris (copy)
    local Vector3_new_ret = Vector3.new(-p422.Z, 0, p422.X);

    for i = 1, 4 do
        local v425 = p421 + p422 * (p423 / 4) + Vector3_new_ret * (math.random() - 0.5) * 0.5;
        local Vector3_new_ret2 = Vector3.new((0.6 - i * 0.1) * p424 / 1.9, 0.05, (v425 - p421).Magnitude + 0.1);
        local Part = Instance.new("Part");
        Part.Name = "Crack";
        Part.Shape = Enum.PartType.Block;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret2;
        Part.Size = Vector3_new_ret2;
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.CFrame = CFrame.lookAt((p421 + v425) / 2, v425);
        Part.Transparency = 0.05;
        Part.Parent = workspace.Terrain;
        TweenService:Create(Part, GameSpeed.TweenInfo(0.25), {
            Color = Color3_fromRGB_ret3
        }):Play();
        GameSpeed.Delay(0.55, function() -- Line: 1445
            -- upvalues: TweenService (ref), Part (copy), GameSpeed (ref), Color3_fromRGB_ret4 (ref)
            TweenService:Create(Part, GameSpeed.TweenInfo(0.7), {
                Transparency = 1,
                Color = Color3_fromRGB_ret4
            }):Play();
        end);
        Debris:AddItem(Part, GameSpeed.Time(1.5));
        p421 = v425;
        local _ = i;
    end;
end;

function v4.ColossusCleave(u426, u427, u428, p429) -- Line: 1453
    -- upvalues: clipClock (copy), GameSpeed (copy), RunService (copy), FX (copy), u417 (copy), scaleEmitters (copy), holder (copy), burst (copy), Debris (copy), playingTrack (copy), gouge (copy), chunks (copy)
    local u430;

    if u427 then
        u430 = u427:FindFirstChild("HumanoidRootPart") or u427.PrimaryPart;

        if not u430 then
            if u427 then
                u430 = u427:FindFirstChild("Torso") or u427:FindFirstChild("UpperTorso") or (u427:FindFirstChild("HumanoidRootPart") or u427.PrimaryPart);
            else
                u430 = u427;
            end;
        end;
    else
        u430 = u427;
    end;

    local u431;

    if u428 then
        u431 = u428:FindFirstChild("Torso") or u428:FindFirstChild("UpperTorso") or (u428:FindFirstChild("HumanoidRootPart") or u428.PrimaryPart);
    else
        u431 = u428;
    end;

    if not (u430 and u431) then
        return;
    end;

    local v432 = typeof(p429) == "Instance" and { p429 } or p429 or {};
    local v433;

    if u427 then
        v433 = u427:FindFirstChild("Torso");
    else
        v433 = u427;
    end;

    local u434 = v433 and v433.Size.Y / 2 or 1;
    local u435 = clipClock(u427, "GraveCleave");
    local u436 = {};
    local u437 = nil;
    local u438 = GameSpeed.Clock();
    local u439 = "ColossusCleave";

    local function v446(p440, p441, p442) -- Line: 232
        -- upvalues: u436 (copy), u437 (ref), RunService (ref), u435 (copy), u439 (copy), GameSpeed (ref), u438 (copy)
        table.insert(u436, {
            Frame = p440,
            Fn = p442 or p441
        });
        table.sort(u436, function(p443, p444) -- Line: 234
            return p443.Frame < p444.Frame;
        end);

        if not u437 then
            u437 = RunService.Heartbeat:Connect(function() -- Line: 236
                -- upvalues: u435 (ref), u436 (ref), u439 (ref), GameSpeed (ref), u438 (ref), u437 (ref)
                local v445 = u435();

                while u436[1] and u436[1].Frame <= v445 do
                    local table_remove_ret = table.remove(u436, 1);
                    task.spawn(function() -- Line: 240
                        -- upvalues: table_remove_ret (copy), u439 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u439, result);
                        end;
                    end);
                end;

                if not u436[1] or GameSpeed.Clock() - u438 > 15 then
                    u437:Disconnect();
                end;
            end);
        end;
    end;

    local RightGrip = u427:FindFirstChild("RightGrip");

    if not RightGrip then
        return;
    end;

    local u447 = {};
    local u448 = {};

    local function bladeLocal(p449) -- Line: 1470
        return (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), p449);
    end;

    local function bladeWorld(p450) -- Line: 1473
        -- upvalues: RightGrip (copy), u434 (copy)
        return RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), p450) * u434);
    end;

    local function _(p451) -- Line: 1476
        -- upvalues: u434 (copy), RightGrip (copy), u447 (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), p451) * u434;
        Attachment.Parent = RightGrip;
        table.insert(u447, Attachment);

        return Attachment;
    end;

    local Trail = Instance.new("Trail");
    local Attachment = Instance.new("Attachment");
    Attachment.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 0.3) * u434;
    Attachment.Parent = RightGrip;
    table.insert(u447, Attachment);
    Trail.Attachment0 = Attachment;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1.05) * u434;
    Attachment2.Parent = RightGrip;
    table.insert(u447, Attachment2);
    Trail.Attachment1 = Attachment2;
    Trail.Texture = "rbxassetid://123637617050913";
    Trail.TextureMode = Enum.TextureMode.Stretch;
    Trail.LightEmission = 0.7;
    Trail.Brightness = 1.3;
    Trail.Color = ColorSequence.new(Color3.fromRGB(175, 214, 250), Color3.fromRGB(56, 96, 168));
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.5, 0.6), NumberSequenceKeypoint.new(1, 1) });
    Trail.Lifetime = 0.16;
    Trail.MinLength = 0.02;
    Trail.FaceCamera = false;
    Trail.Enabled = false;
    Trail.Parent = RightGrip;
    local Trail2 = Instance.new("Trail");
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 0.78) * u434;
    Attachment3.Parent = RightGrip;
    table.insert(u447, Attachment3);
    Trail2.Attachment0 = Attachment3;
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1.05) * u434;
    Attachment4.Parent = RightGrip;
    table.insert(u447, Attachment4);
    Trail2.Attachment1 = Attachment4;
    Trail2.Texture = "rbxassetid://124148073761082";
    Trail2.TextureMode = Enum.TextureMode.Stretch;
    Trail2.LightEmission = 1;
    Trail2.Brightness = 3;
    Trail2.Color = ColorSequence.new(Color3.fromRGB(238, 248, 255));
    Trail2.Transparency = NumberSequence.new(0, 1);
    Trail2.Lifetime = 0.1;
    Trail2.MinLength = 0.02;
    Trail2.FaceCamera = false;
    Trail2.Enabled = false;
    Trail2.Parent = RightGrip;
    table.insert(u447, Trail);
    table.insert(u447, Trail2);
    local v452 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit") and FX.Soul:FindFirstChild("Kit").Hit:FindFirstChild("Smoke");

    if v452 then
        for _, v in ipairs(u417) do
            local Attachment5 = Instance.new("Attachment");
            Attachment5.Position = (Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), v) * u434;
            Attachment5.Parent = RightGrip;
            table.insert(u447, Attachment5);
            local v453 = v452:Clone();
            v453.Enabled = true;
            v453.Rate = 0;
            v453.Parent = Attachment5;
            scaleEmitters(Attachment5, 0.8 * u434 / 1.9);
            table.insert(u448, v453);
        end;
    end;

    v446(31, function() -- Line: 1525
        -- upvalues: Trail (copy), Trail2 (copy), u448 (copy)
        Trail.Enabled = true;
        Trail2.Enabled = true;

        for _, v in ipairs(u448) do
            v.Rate = 50;
        end;
    end);
    v446(33, function() -- Line: 1532
        -- upvalues: u426 (copy), u430 (copy), u431 (copy)
        u426:PlaySound("HexLashWhoosh", u430);
        u426:PlaySoundOnBeat("ColossusCleaveHit", u431, 0.11666666666666667);
    end);
    local u454 = {};

    for _, v in ipairs(v432) do
        local v455;

        if v then
            v455 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v455 = v;
        end;

        if v455 then
            table.insert(u454, {
                Body = v455
            });
        end;
    end;

    local function hitBeside(p456) -- Line: 1544
        -- upvalues: RightGrip (copy), u434 (copy), holder (ref), burst (ref), u426 (copy), Debris (ref), GameSpeed (ref)
        if not p456.Body.Parent then
            return;
        end;

        local v457 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 0.7) * u434) - p456.Body.Position;
        local Vector3_new_ret = Vector3.new(v457.X, 0, v457.Z);
        local v458 = holder("Hit", p456.Body.Position + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 0.7, 1.2);
        burst(v458, {
            Slash = 1,
            Burst = 1,
            Shards = 12,
            Smoke = 3
        });
        u426:PlaySound("BluntCrack", p456.Body);

        if v458 then
            Debris:AddItem(v458, GameSpeed.Time(1.5));
        end;
    end;

    v446(35, function() -- Line: 1556
        -- upvalues: GameSpeed (ref), RunService (ref), u430 (copy), RightGrip (copy), u434 (copy), u454 (ref), hitBeside (copy), u435 (copy)
        local u459 = {};
        local u460 = GameSpeed.Clock();
        local u461 = nil;
        u461 = RunService.Heartbeat:Connect(function() -- Line: 1560
            -- upvalues: u430 (ref), RightGrip (ref), u434 (ref), u454 (ref), u459 (copy), hitBeside (ref), u435 (ref), GameSpeed (ref), u460 (copy), u461 (ref)
            local Position = u430.Position;
            local v462 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1) * u434) - Position;
            local Vector3_new_ret = Vector3.new(v462.X, 0, v462.Z);
            local v463 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);

            for i = #u454, 1, -1 do
                local v464 = u454[i];
                local v465 = v464.Body.Position - Position;
                local Vector3_new_ret2 = Vector3.new(v465.X, 0, v465.Z);
                local v466 = Vector3_new_ret2.Magnitude > 0.01 and Vector3_new_ret2.Unit or Vector3.new(0, 0, 0);
                local Y = v463:Cross(v466).Y;
                local v467 = v463:Dot(v466);
                local v468 = u459[v464];

                if v468 and (v467 > 0.4 and math.sign(Y) ~= math.sign(v468)) or v467 > 0.97 then
                    table.remove(u454, i);
                    task.spawn(hitBeside, v464);
                end;

                u459[v464] = Y;
                local _ = i;
            end;

            if u435() > 48 or (GameSpeed.Clock() - u460 > 3 or not RightGrip.Parent) then
                u461:Disconnect();

                for _, v in ipairs(u454) do
                    task.spawn(hitBeside, v);
                end;

                u454 = {};
            end;
        end);
    end);
    local u469 = nil;
    v446(40, function() -- Line: 1585
        -- upvalues: u469 (ref), RightGrip (copy), u434 (copy), u431 (copy), playingTrack (ref), u427 (copy), GameSpeed (ref), u426 (copy), holder (ref), burst (ref), Debris (ref)
        u469 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1) * u434);

        if not u431.Parent then
            return;
        end;

        local u470 = playingTrack(u427, "GraveCleave");

        if u470 then
            local Speed = u470.Speed;
            u470:AdjustSpeed(0);
            GameSpeed.Delay(0.07, function() -- Line: 1595
                -- upvalues: u470 (copy), Speed (copy)
                if u470.IsPlaying then
                    u470:AdjustSpeed(Speed > 0 and Speed or 1);
                end;
            end);
        end;

        u426:PlaySound("OssScytheHit", u431);
        u426:PlaySound("BluntCrack", u431);
        u426:CameraShake(0.85, 0.3);
        local v471 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 0.75) * u434) - u431.Position;
        local Vector3_new_ret = Vector3.new(v471.X, 0, v471.Z);
        local v472 = holder("Hit", u431.Position + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 0.8, 1.7);
        burst(v472, {
            Slash = 1,
            Burst = 2,
            Shards = 24,
            Smoke = 6
        });
        local v473 = holder("Echo", u431.Position, 1.4);
        burst(v473, {
            Flare = 1
        });

        for _, v in ipairs({ v472, v473 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(2));
            end;
        end;
    end);
    v446(43, function() -- Line: 1615
        -- upvalues: RightGrip (copy), u434 (copy), u427 (copy), u428 (copy), u469 (ref), u430 (copy), gouge (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), chunks (ref), u426 (copy), u431 (copy)
        local v474 = RightGrip.CFrame * ((Vector3.new(0.02, -0.21, -0.52)):Lerp(Vector3.new(0.36, -1.71, -3.66), 1) * u434);
        local v475 = v474 + Vector3.new(0, 1, 0);
        local v476 = { u427, u428 };
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v476;
        local v477 = workspace:Raycast(v475 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
        local v478 = v477 and v477.Position or v475 - Vector3.new(0, 3, 0);
        local v479;

        if u469 then
            local v480 = v474 - u469;
            local Vector3_new_ret = Vector3.new(v480.X, 0, v480.Z);
            v479 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0) or Vector3.new(0, 0, 0);
        else
            v479 = Vector3.new(0, 0, 0);
        end;

        if v479 == Vector3.new(0, 0, 0) then
            local LookVector = u430.CFrame.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
            v479 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);
        end;

        gouge(v478 - v479 * 1.5 * (u434 / 1.9) + Vector3.new(0, 0.06, 0), v479, 5 * u434 / 1.9, u434);
        local v481 = holder("Ground", v478 + Vector3.new(0, 0.15, 0), 1.1);
        burst(v481, {
            Ring = 1,
            Sparks = 10,
            Tongues = 6,
            Column = 2
        });

        if v481 then
            Debris:AddItem(v481, GameSpeed.Time(2));
        end;

        chunks(v478 + Vector3.new(0, 0.2, 0), v477, 7, 0.55);
        u426:PlaySound("OreCrumble", u431);
    end);
    v446(48, function() -- Line: 1633
        -- upvalues: Trail (copy), Trail2 (copy), u448 (copy), u447 (copy), Debris (ref), GameSpeed (ref)
        Trail.Enabled = false;
        Trail2.Enabled = false;

        for _, v in ipairs(u448) do
            v.Rate = 0;
        end;

        for _, v in ipairs(u447) do
            Debris:AddItem(v, GameSpeed.Time(1.2));
        end;
    end);
end;

function v4.ColossusCoffinSlam(u482, u483, u484, p485, p486) -- Line: 1645
    -- upvalues: clipClock (copy), GameSpeed (copy), RunService (copy), holder (copy), burst (copy), Debris (copy), shockDome (copy), Color3_fromRGB_ret2 (copy), cracks (copy), chunks (copy), Color3_fromRGB_ret (copy), TweenService (copy)
    local u487;

    if u483 then
        u487 = u483:FindFirstChild("HumanoidRootPart") or u483.PrimaryPart;

        if not u487 then
            if u483 then
                u487 = u483:FindFirstChild("Torso") or u483:FindFirstChild("UpperTorso") or (u483:FindFirstChild("HumanoidRootPart") or u483.PrimaryPart);
            else
                u487 = u483;
            end;
        end;
    else
        u487 = u483;
    end;

    if not u487 then
        return;
    end;

    local u488 = p485 or { u484 };
    local u489 = p486 or {};
    local v490;

    if u483 then
        v490 = u483:FindFirstChild("Torso");
    else
        v490 = u483;
    end;

    local u491 = v490 and v490.Size.Y / 2 or 1;
    local u492 = clipClock(u483, "CoffinSlam");
    local u493 = {};
    local u494 = nil;
    local u495 = GameSpeed.Clock();
    local u496 = "ColossusCoffinSlam";

    local function v503(p497, p498, p499) -- Line: 232
        -- upvalues: u493 (copy), u494 (ref), RunService (ref), u492 (copy), u496 (copy), GameSpeed (ref), u495 (copy)
        table.insert(u493, {
            Frame = p497,
            Fn = p499 or p498
        });
        table.sort(u493, function(p500, p501) -- Line: 234
            return p500.Frame < p501.Frame;
        end);

        if not u494 then
            u494 = RunService.Heartbeat:Connect(function() -- Line: 236
                -- upvalues: u492 (ref), u493 (ref), u496 (ref), GameSpeed (ref), u495 (ref), u494 (ref)
                local v502 = u492();

                while u493[1] and u493[1].Frame <= v502 do
                    local table_remove_ret = table.remove(u493, 1);
                    task.spawn(function() -- Line: 240
                        -- upvalues: table_remove_ret (copy), u496 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u496, result);
                        end;
                    end);
                end;

                if not u493[1] or GameSpeed.Clock() - u495 > 15 then
                    u494:Disconnect();
                end;
            end);
        end;
    end;

    local LeftGrip = u483:FindFirstChild("LeftGrip");
    local u504 = nil;
    v503(22, "ColossusCoffinSlam", function() -- Line: 1656
        -- upvalues: u482 (copy), u487 (copy), LeftGrip (copy), u504 (ref), holder (ref), u491 (copy)
        u482:PlaySound("SoulwardenRise", u487);
        u504 = LeftGrip and holder("Aura", LeftGrip.Position, 1.6 * u491 / 2);

        if u504 then
            u504.Parent = LeftGrip;
            u504.Position = Vector3.new(0, 0.42, -1.26) * u491;

            for _, child in ipairs(u504:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = true;
                    child.Rate = (child.Rate > 0 and (child.Rate or 20) or 20) * 1.5;
                end;
            end;
        end;
    end);
    v503(34, "ColossusCoffinSlam", function() -- Line: 1672
        -- upvalues: u482 (copy), u487 (copy), LeftGrip (copy), holder (ref), u491 (copy), burst (ref), Debris (ref), GameSpeed (ref)
        u482:PlaySound("SoulwardenLanternFlare", u487);

        if LeftGrip then
            local v505 = holder("Charge", LeftGrip.CFrame * (Vector3.new(0, 0.42, -1.26) * u491), 1.8);
            burst(v505, {
                Glow = 1,
                Core = 1,
                Tongues = 14
            });

            if v505 then
                Debris:AddItem(v505, GameSpeed.Time(1));
            end;
        end;
    end);
    v503(44, "ColossusCoffinSlam", function() -- Line: 1682
        -- upvalues: u504 (ref), Debris (ref), GameSpeed (ref), LeftGrip (copy), u491 (copy), u487 (copy), u483 (copy), u482 (copy), holder (ref), burst (ref), shockDome (ref), Color3_fromRGB_ret2 (ref), cracks (ref), chunks (ref)
        if u504 then
            for _, child in ipairs(u504:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Rate = 0;
                end;
            end;

            Debris:AddItem(u504, GameSpeed.Time(1.5));
        end;

        local v506 = LeftGrip and LeftGrip.CFrame * (Vector3.new(0, -1.46, -1.26) * u491);

        if not v506 then
            local Position = u487.Position;
            local LookVector = u487.CFrame.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
            v506 = Position + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 4;
        end;

        local v507 = v506 + Vector3.new(0, 1, 0);
        local v508 = { u483 };
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v508;
        local v509 = workspace:Raycast(v507 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
        local v510 = v509 and v509.Position or v507 - Vector3.new(0, 3, 0);
        u482:PlaySound("KnellSlam", u487);
        u482:PlaySound("ColossusSlam", u487);
        u482:PlaySound("ColossusCoffinSlam", u487);
        u482:CameraShake(1.1, 0.5);
        local v511 = holder("Ground", v510 + Vector3.new(0, 0.15, 0), 2.6);
        burst(v511, {
            Ring = 3,
            Column = 6,
            Tongues = 24,
            Sparks = 30
        });
        local v512 = holder("Bolt", v510 + Vector3.new(0, 0.8, 0), 1.4);
        burst(v512, {
            Blast = 1,
            Shock = 2,
            Smoke = 8,
            Shards = 24
        });

        for _, v in ipairs({ v511, v512 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(3));
            end;
        end;

        shockDome(v510, 30, 0.55, Color3_fromRGB_ret2);
        local CFrame_lookAt = CFrame.lookAt;
        local Position = u487.Position;
        local Position2 = u487.Position;
        local LookVector = u487.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        cracks(v510 + Vector3.new(0, 0.06, 0), CFrame_lookAt(Position, Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0))).Rotation);
        chunks(v510 + Vector3.new(0, 0.2, 0), v509);
    end);
    v503(46, "ColossusCoffinSlam", function() -- Line: 1710
        -- upvalues: u488 (ref), u487 (copy), GameSpeed (ref), u484 (copy), holder (ref), burst (ref), Debris (ref)
        local v513 = {};

        for _, v in ipairs(u488) do
            local v514;

            if v then
                v514 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
            else
                v514 = v;
            end;

            if v514 then
                table.insert(v513, {
                    Model = v,
                    Body = v514,
                    Distance = (v514.Position - u487.Position).Magnitude
                });
            end;
        end;

        table.sort(v513, function(p515, p516) -- Line: 1719
            return p515.Distance < p516.Distance;
        end);

        for i, v in ipairs(v513) do
            GameSpeed.Delay((i - 1) * 0.07, function() -- Line: 1721
                -- upvalues: v (copy), u484 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
                if not v.Body.Parent then
                    return;
                end;

                local v517 = v.Model == u484;
                local v518 = holder("Hit", v.Body.Position, v517 and 1.5 or 1.1);
                burst(v518, {
                    Smoke = 4,
                    Burst = v517 and 2 or 1,
                    Shards = v517 and 16 or 8,
                    Slash = v517 and 1 or 0
                });
                local Position = v.Body.Position;
                local v519 = { v.Model };
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = v519;
                local v520 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
                local v521 = holder("Ground", (v520 and v520.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.12, 0), 1);
                burst(v521, {
                    Ring = 1,
                    Sparks = 8
                });
                local v522 = holder("Wither", v.Body.Position, 1);
                burst(v522, {
                    Ash = 10
                });

                for _, v2 in ipairs({ v518, v521, v522 }) do
                    if v2 then
                        Debris:AddItem(v2, GameSpeed.Time(2.5));
                    end;
                end;
            end);
        end;
    end);
    v503(52, "ColossusCoffinSlam", function() -- Line: 1741
        -- upvalues: u489 (ref), u482 (copy), u487 (copy), GameSpeed (ref), holder (ref), burst (ref), Debris (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), TweenService (ref)
        if #u489 > 0 then
            u482:PlaySound("SoulwardenShield", u487);
        end;

        for i, v in ipairs(u489) do
            local u523;

            if v then
                u523 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
            else
                u523 = v;
            end;

            if u523 then
                GameSpeed.Delay((i - 1) * 0.06, function() -- Line: 1749
                    -- upvalues: u523 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), v (copy), TweenService (ref)
                    if not u523.Parent then
                        return;
                    end;

                    local v524 = holder("Ward", u523.Position, 1.3);
                    burst(v524, {
                        Open = 1,
                        Hold = 1,
                        Ripple = 2,
                        Sparks = 10
                    });

                    if v524 then
                        Debris:AddItem(v524, GameSpeed.Time(2));
                    end;

                    local Highlight = Instance.new("Highlight");
                    Highlight.FillColor = Color3_fromRGB_ret;
                    Highlight.OutlineColor = Color3_fromRGB_ret2;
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

local function newLinks(p525) -- Line: 1786
    -- upvalues: chain3dRestOf (copy), chain3dSegment (copy), u127 (copy), FX (copy)
    local v526 = math.max(1, p525 - 2) * 0.7;
    local v527 = chain3dRestOf();
    local v528;

    if v527 then
        local math_floor_ret = math.floor(v526 / v527.Span + 0.5);
        v528 = math.clamp(math_floor_ret, 1, 10) or 0;
    else
        v528 = 0;
    end;

    if v528 > 0 then
        local v529 = {};

        for i = 1, v528 do
            v529[i] = chain3dSegment();
            local _ = i;
        end;

        u127[v529] = true;

        return v529;
    end;

    local v530 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("ChainLink");
    local v531 = {};

    for i = 1, p525 do
        local v532 = v530 and v530:Clone() or Instance.new("Part");
        v532.Archivable = false;
        v532.Size = Vector3.new(0.65, 1.025, 0.14999999);
        v532.Anchored = true;
        v532.CanCollide = false;
        v532.CanQuery = false;
        v532.CanTouch = false;
        v532.Transparency = 1;
        v532.Parent = workspace.Terrain;
        v531[i] = v532;
        local _ = i;
    end;

    return v531;
end;

local function layLinks(p533, u534, u535, p536, p537, p538) -- Line: 1813
    -- upvalues: u127 (copy), chain3dLay (copy)
    local v539 = #p533;
    local u540 = u534:Lerp(u535, 0.5) - Vector3.new(0, p536, 0);

    if u127[p533] then
        chain3dLay(p533, function(p541) -- Line: 1817
            -- upvalues: u534 (copy), u540 (copy), u535 (copy)
            local v542 = 1 - p541;

            return u534 * v542 * v542 + u540 * 2 * v542 * p541 + u535 * p541 * p541;
        end, p538 >= 0.99 and 0 or p537);

        return;
    end;

    local function _(p543) -- Line: 1823
        -- upvalues: u534 (copy), u540 (copy), u535 (copy)
        local v544 = 1 - p543;

        return u534 * v544 * v544 + u540 * 2 * v544 * p543 + u535 * p543 * p543;
    end;

    for i, v in ipairs(p533) do
        local v545 = (i - 1) / math.max(v539 - 1, 1);

        if v545 <= p537 then
            local v546 = 1 - v545;
            local v547 = u534 * v546 * v546 + u540 * 2 * v546 * v545 + u535 * v545 * v545;
            local math_min_ret = math.min(v545 + 0.02, 1);
            local v548 = 1 - math_min_ret;
            local v549 = u534 * v548 * v548 + u540 * 2 * v548 * math_min_ret + u535 * math_min_ret * math_min_ret;
            local v550 = (v549 - v547).Magnitude > 0.001 and ((v549 - v547).Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
            local v551 = v550:Cross(Vector3.new(0, 1, 0));
            v.CFrame = CFrame.fromMatrix(v547, (v551.Magnitude < 0.01 and Vector3.new(1, 0, 0) or v551).Unit, v550) * CFrame.Angles(0, i % 2 * 3.141592653589793 / 2, 0);
            v.Transparency = p538;
        else
            v.Transparency = 1;
        end;
    end;
end;

local function hideLocally(p552) -- Line: 1846
    local u553 = {};

    for _, descendant in ipairs(p552:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(u553, { descendant, "LocalTransparencyModifier", 0 });
            descendant.LocalTransparencyModifier = 1;
        elseif (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("PointLight") or descendant:IsA("Highlight"))))) and descendant.Enabled then
            table.insert(u553, { descendant, "Enabled", true });
            descendant.Enabled = false;
        elseif descendant:IsA("Decal") then
            table.insert(u553, { descendant, "Transparency", descendant.Transparency });
            descendant.Transparency = 1;
        elseif (descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui")) and descendant.Enabled then
            table.insert(u553, { descendant, "Enabled", true });
            descendant.Enabled = false;
        end;
    end;

    return function() -- Line: 1864
        -- upvalues: u553 (copy)
        for _, v in ipairs(u553) do
            if v[1].Parent then
                v[1][v[2]] = v[3];
            end;
        end;
    end;
end;

local function holdHidden(p554) -- Line: 1873
    if not (p554 and p554.Parent) then
        return;
    end;

    for _, descendant in ipairs(p554:GetDescendants()) do
        if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant.LocalTransparencyModifier < 1 then
            descendant.LocalTransparencyModifier = 1;
        end;
    end;
end;

local function standIn(p555) -- Line: 1884
    local Archivable = p555.Archivable;
    p555.Archivable = true;
    local v556 = p555:Clone();
    p555.Archivable = Archivable;

    if not v556 then
        return nil;
    end;

    v556.Name = p555.Name .. "FuseCopy";
    v556.Archivable = false;

    for _, descendant in ipairs(v556:GetDescendants()) do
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

    local HumanoidRootPart = v556:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart then
        HumanoidRootPart.Anchored = true;
    end;

    v556.Parent = workspace;
    local v557 = p555:FindFirstChildOfClass("Humanoid");

    if v557 then
        v557 = v557:FindFirstChildOfClass("Animator");
    end;

    local u558 = v556:FindFirstChildOfClass("Humanoid");

    if u558 then
        u558 = u558:FindFirstChildOfClass("Animator") or Instance.new("Animator", u558);
    end;

    local v559 = 0;

    if v557 and u558 then
        for _, v in ipairs(v557:GetPlayingAnimationTracks()) do
            local v560 = v.Animation and v.Animation.AnimationId;

            if v560 and v560 ~= "" then
                local Animation = Instance.new("Animation");
                Animation.AnimationId = v560;

                if pcall(function() -- Line: 1922
                    -- upvalues: u558 (copy), Animation (copy), v (copy)
                    local v561 = u558:LoadAnimation(Animation);
                    v561.Priority = v.Priority;
                    v561.Looped = v.Looped;
                    v561:Play(0, v.WeightTarget, v.Speed);
                    v561.TimePosition = v.TimePosition;
                end) then
                    v559 = v559 + 1;
                end;
            end;
        end;
    end;

    v556:SetAttribute("FuseMirrored", v559);

    return v556;
end;

local function awaitAlly(p562, p563) -- Line: 1939
    if type(p562) ~= "string" then
        return nil;
    end;

    local os_clock_ret = os.clock();

    while os.clock() - os_clock_ret < (p563 or 1.5) do
        local Allies = workspace:FindFirstChild("Allies");

        if Allies then
            Allies = Allies:FindFirstChild(p562);
        end;

        if Allies and Allies:FindFirstChild("HumanoidRootPart") then
            return Allies;
        end;

        task.wait();
    end;

    return nil;
end;

function v4.GraveUnionFuse(u564, p565, p566, p567, p568, p569, p570) -- Line: 1955
    -- upvalues: awaitAlly (copy), clipClock (copy), GameSpeed (copy), RunService (copy), hideLocally (copy), standIn (copy), holder (copy), newLinks (copy), holdHidden (copy), layLinks (copy), burst (copy), Debris (copy), shockDome (copy), Color3_fromRGB_ret2 (copy), cracks (copy), Color3_fromRGB_ret4 (copy), beamBetween (copy), TweenService (copy), snapChain (copy)
    local u571 = p566 or awaitAlly(p570);

    if u571 then
        u564:MegaAura(u571);
    end;

    local u572;

    if p565 then
        u572 = p565:FindFirstChild("HumanoidRootPart") or p565.PrimaryPart;

        if not u572 then
            if p565 then
                u572 = p565:FindFirstChild("Torso") or p565:FindFirstChild("UpperTorso") or (p565:FindFirstChild("HumanoidRootPart") or p565.PrimaryPart);
            else
                u572 = p565;
            end;
        end;
    else
        u572 = p565;
    end;

    u571 = u571;
    local u573;

    if u571 then
        u573 = u571:FindFirstChild("HumanoidRootPart") or u571.PrimaryPart;

        if not u573 then
            if u571 then
                u573 = u571:FindFirstChild("Torso") or u571:FindFirstChild("UpperTorso") or (u571:FindFirstChild("HumanoidRootPart") or u571.PrimaryPart);
            end;
        end;
    end;

    if not (u572 and u573) then
        return;
    end;

    local v574 = p567 or {};
    local u575 = p568 or {};
    local u576 = typeof(p569) == "CFrame" and p569 and p569 or u571:GetPivot();
    local Position = u576.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u571, p565 };
    local v577 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local u578 = v577 and v577.Position or Position - Vector3.new(0, 3, 0);
    u571 = u571;
    local v579;

    if u571 then
        v579 = u571:FindFirstChild("Torso");
    end;

    local u580 = (v579 and v579.Size.Y / 2 or 1) / 1.9;
    local u581 = clipClock(p565, nil, nil, "rbxassetid://118576607350703");
    local u582 = {};
    local u583 = nil;
    local u584 = GameSpeed.Clock();
    local u585 = "GraveUnionFuse";

    local function v592(p586, p587, p588) -- Line: 232
        -- upvalues: u582 (copy), u583 (ref), RunService (ref), u581 (copy), u585 (copy), GameSpeed (ref), u584 (copy)
        table.insert(u582, {
            Frame = p586,
            Fn = p588 or p587
        });
        table.sort(u582, function(p589, p590) -- Line: 234
            return p589.Frame < p590.Frame;
        end);

        if not u583 then
            u583 = RunService.Heartbeat:Connect(function() -- Line: 236
                -- upvalues: u581 (ref), u582 (ref), u585 (ref), GameSpeed (ref), u584 (ref), u583 (ref)
                local v591 = u581();

                while u582[1] and u582[1].Frame <= v591 do
                    local table_remove_ret = table.remove(u582, 1);
                    task.spawn(function() -- Line: 240
                        -- upvalues: table_remove_ret (copy), u585 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u585, result);
                        end;
                    end);
                end;

                if not u582[1] or GameSpeed.Clock() - u584 > 15 then
                    u583:Disconnect();
                end;
            end);
        end;
    end;

    local u593 = {};

    local function track(p594) -- Line: 1974
        -- upvalues: u593 (copy)
        if p594 then
            table.insert(u593, p594);
        end;

        return p594;
    end;

    local u595 = hideLocally(u571);
    local u596 = false;

    local function showMega() -- Line: 1983
        -- upvalues: u596 (ref), u595 (copy)
        u596 = true;
        u595();
    end;

    u564.FusedHidden = u564.FusedHidden or {};
    local v597 = {};
    local u598 = {};

    for _, v in ipairs(v574) do
        local v599 = v and (v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart));

        if v599 then
            local u600 = standIn(v);
            local v601 = hideLocally(v);
            table.insert(v597, v601);

            if u600 then
                if u600 then
                    table.insert(u593, u600);
                end;

                local v603 = {
                    Copy = u600,
                    Start = u600:GetPivot(),

                    Body = function() -- Line: 1997, Name: Body
                        -- upvalues: u600 (copy)
                        local v602 = u600;

                        if v602 then
                            v602 = v602:FindFirstChild("Torso") or v602:FindFirstChild("UpperTorso") or (v602:FindFirstChild("HumanoidRootPart") or v602.PrimaryPart);
                        end;

                        return v602;
                    end
                };
                table.insert(u598, v603);
            end;
        end;
    end;

    u564.FusedHidden[u571] = v597;

    for _, v in ipairs(u575) do
        local RaycastParams_new_ret2 = RaycastParams.new();
        RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret2.FilterDescendantsInstances = { p565, u571 };
        local v604 = workspace:Raycast(v + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret2);
        local v605 = v604 and v604.Position or v - Vector3.new(0, 3, 0);
        local u606 = holder("Gather", v605 + Vector3.new(0, 0.5, 0), 1.6);

        if u606 then
            table.insert(u593, u606);
        end;

        if u606 then
            u606.Parent = workspace;

            for _, descendant in ipairs(u606:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                    descendant.Rate = descendant.Rate > 0 and (descendant.Rate or 20) or 20;
                end;
            end;
        end;

        local v607 = {
            Rise = 3,
            Soul = u606,
            Start = CFrame.new(v605 + Vector3.new(0, 0.5, 0)),

            Body = function() -- Line: 2015, Name: Body
                -- upvalues: u606 (copy)
                return u606;
            end
        };
        table.insert(u598, v607);
    end;

    local function hand() -- Line: 2017
        -- upvalues: u572 (copy)
        local Position2 = u572.Position;
        local LookVector = u572.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

        return Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);
    end;

    local u608 = u578 + Vector3.new(0, 3 * u580, 0);
    local u609 = {};

    for _, v in ipairs(u598) do
        local Position2 = v.Start.Position;
        local Position3 = u572.Position;
        local LookVector = u572.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v610 = math.ceil((Position2 - (Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0))).Magnitude / 0.7) + 2;
        v.Links = newLinks((math.clamp(v610, 8, 30)));
        table.insert(u609, v.Links);
    end;

    local u611;

    if #u598 >= 2 then
        local v612 = math.ceil((u598[1].Start.Position - u598[2].Start.Position).Magnitude / 0.7) + 2;
        u611 = newLinks((math.clamp(v612, 6, 24)));
        table.insert(u609, u611);
    else
        u611 = nil;
    end;

    local u613 = nil;
    local u614 = nil;
    local u615 = nil;
    local u616 = nil;
    local u617 = nil;
    local u618 = nil;

    local function u619() -- Line: 2033
        -- upvalues: u609 (copy), u593 (copy)
        for _, v in ipairs(u609) do
            for _, v2 in ipairs(v) do
                if v2.Parent then
                    v2:Destroy();
                end;
            end;
        end;

        for _, v in ipairs(u593) do
            if v.Parent then
                v:Destroy();
            end;
        end;
    end;

    local function position(p620, p621) -- Line: 2047
        -- upvalues: u608 (copy)
        local Position2 = p620.Start.Position;

        if p620.Rise then
            local Rise = p620.Rise;
            local math_clamp_ret = math.clamp((p621 - 18) / 25, 0, 1);
            Position2 = Position2 + Vector3.new(0, Rise * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), 0);
        end;

        local math_clamp_ret = math.clamp((p621 - 62) / 41, 0, 1);
        local v622 = math_clamp_ret * math_clamp_ret * math_clamp_ret;

        return Position2:Lerp(u608, v622), v622;
    end;

    local u623 = nil;
    u623 = RunService.Heartbeat:Connect(function() -- Line: 2058
        -- upvalues: u581 (copy), u572 (copy), u623 (ref), u619 (copy), u596 (ref), holdHidden (ref), u571 (ref), u598 (copy), u608 (copy), u618 (ref), layLinks (ref), u611 (ref), u613 (ref), u580 (copy), u576 (copy), u614 (ref), u615 (ref), u595 (copy)
        local success, result = pcall(function() -- Line: 2059
            -- upvalues: u581 (ref), u572 (ref), u623 (ref), u619 (ref), u596 (ref), holdHidden (ref), u571 (ref), u598 (ref), u608 (ref), u618 (ref), layLinks (ref), u611 (ref), u613 (ref), u580 (ref), u576 (ref), u614 (ref), u615 (ref)
            local v624 = u581();

            if v624 > 215 or not u572.Parent then
                u623:Disconnect();
                u619();

                return;
            end;

            if not u596 then
                holdHidden(u571);
            end;

            for _, v in ipairs(u598) do
                local Position2 = v.Start.Position;

                if v.Rise then
                    local Rise = v.Rise;
                    local math_clamp_ret = math.clamp((v624 - 18) / 25, 0, 1);
                    Position2 = Position2 + Vector3.new(0, Rise * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), 0);
                end;

                local math_clamp_ret = math.clamp((v624 - 62) / 41, 0, 1);
                local v625 = math_clamp_ret * math_clamp_ret * math_clamp_ret;
                local v626 = Position2:Lerp(u608, v625);

                if v624 < 103 then
                    if v.Copy and v.Copy.Parent then
                        local v627 = u608 - v626;
                        local Vector3_new_ret = Vector3.new(v627.X, 0, v627.Z);
                        local v628 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);
                        local CFrame_Angles_ret = CFrame.Angles(-0.35 * v625, 0, 0);
                        v.Copy:PivotTo(CFrame.lookAt(v626, v626 + ((v628 == Vector3.new(0, 0, 0) or not v628) and Vector3.new(0, 0, 1) or v628)) * CFrame_Angles_ret);
                    elseif v.Soul and v.Soul.Parent then
                        v.Soul.Position = v626 + Vector3.new(0, 1, 0);
                    end;
                end;

                local v629 = v.Body();

                if v629 and v629.Parent then
                    v626 = v629.Position or v626;
                end;

                if v624 < 168 then
                    local math_clamp_ret2 = math.clamp((v624 - 30) / 14, 0, 1);
                    local math_clamp_ret3 = math.clamp((v624 - 62) / 20, 0, 1);
                    local Position3 = u572.Position;
                    local LookVector = u572.CFrame.LookVector;
                    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                    local v630 = Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);

                    if v624 >= 103 and u618 then
                        local v631 = u618;

                        if v631 then
                            v631 = v631:FindFirstChild("Torso") or v631:FindFirstChild("UpperTorso") or (v631:FindFirstChild("HumanoidRootPart") or v631.PrimaryPart);
                        end;

                        v626 = v631 and v631.Position or u608;
                    end;

                    layLinks(v.Links, v630, v626, (1.4 - math_clamp_ret3 * 1.2) * (v630 - v626).Magnitude * 0.12, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2), 0.25);
                end;
            end;

            if u611 and v624 < 103 then
                local v632 = u598[1].Body();
                local v633 = u598[2].Body();

                if v632 and (v633 and (v632.Parent and v633.Parent)) then
                    local Position2 = v632.Position;
                    local Position3 = v633.Position;
                    local math_clamp_ret = math.clamp((v624 - 50) / 10, 0, 1);
                    layLinks(u611, Position2, Position3, 0.6, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret), 0.2);
                end;
            elseif u611 and (v624 >= 103 and u611[1].Parent) then
                for _, v in ipairs(u611) do
                    v.Transparency = 1;
                end;
            end;

            if u613 then
                local math_clamp_ret = math.clamp((v624 - 103) / 8, 0, 1);
                local math_clamp_ret2 = math.clamp((v624 - 176) / 30, 0, 1);
                local v634 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                local math_max_ret = math.max(0.05, 9 * u580 * v634);
                u613.Size = Vector3.new(0.06, math_max_ret, math_max_ret);
                u613.Transparency = 1 - 0.85 * v634;
            end;

            if u618 and u618.Parent then
                local math_clamp_ret = math.clamp((v624 - 110) / 58, 0, 1);
                u618:PivotTo(u576 - Vector3.new(0, 10 * u580 * (1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), 0));
            end;

            if u614 then
                local math_clamp_ret = math.clamp((v624 - 103) / 6, 0, 1);
                local math_clamp_ret2 = math.clamp((v624 - 168) / 14, 0, 1);
                local v635 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                u614.Width0 = 5 * u580 * v635;
                u614.Width1 = 7 * u580 * v635;
                u614.Enabled = v635 > 0.01;

                if u615 then
                    u615.Width0 = 8 * u580 * v635;
                    u615.Width1 = 11 * u580 * v635;
                    u615.Enabled = v635 > 0.01;
                end;
            end;
        end);

        if not success then
            warn("[GraveUnionFX] GraveUnionFuse", result);
            u623:Disconnect();
            u619();
            u596 = true;
            u595();
        end;
    end);
    v592(1, function() -- Line: 2135
        -- upvalues: u564 (copy), u572 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u564:PlaySound("SoulwardenOrbGather", u572);
        local Position2 = u572.Position;
        local LookVector = u572.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v636 = holder("Charge", Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0), 1.6);
        burst(v636, {
            Glow = 2,
            Core = 2,
            Tongues = 16
        });

        if v636 then
            Debris:AddItem(v636, GameSpeed.Time(1.2));
        end;
    end);
    v592(18, function() -- Line: 2143
        -- upvalues: u575 (ref), u564 (copy), u572 (copy)
        if #u575 > 0 then
            u564:PlaySound("StolenSoulForm", u572);
        end;
    end);
    v592(30, function() -- Line: 2148
        -- upvalues: u564 (copy), u572 (copy), u598 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u564:PlaySound("ChainRattle", u572);
        u564:PlaySound("CondemnChains", u572);

        for _, v in ipairs(u598) do
            local v637 = v.Body();

            if v637 then
                local v638 = holder("Hit", v637.Position, 1);
                burst(v638, {
                    Burst = 1,
                    Shards = 8
                });

                if v638 then
                    Debris:AddItem(v638, GameSpeed.Time(1.5));
                end;
            end;
        end;
    end);
    v592(50, function() -- Line: 2162
        -- upvalues: u611 (ref), u564 (copy), u572 (copy)
        if u611 then
            u564:PlaySound("ChainSnap", u572);
        end;
    end);
    v592(62, function() -- Line: 2167
        -- upvalues: u564 (copy), u572 (copy)
        u564:PlaySoundOnBeat("GraveUnionFuse", u572, 0.6833333333333333);
    end);
    v592(103, function() -- Line: 2170
        -- upvalues: u564 (copy), u572 (copy), u598 (copy), holder (ref), u608 (copy), u580 (copy), burst (ref), u578 (copy), Debris (ref), GameSpeed (ref), shockDome (ref), Color3_fromRGB_ret2 (ref), cracks (ref), u613 (ref), Color3_fromRGB_ret4 (ref), u593 (copy), u614 (ref), beamBetween (ref), u615 (ref), u616 (ref), TweenService (ref)
        u564:PlaySound("ChainSnap", u572);
        u564:CameraShake(1, 0.45);

        for _, v in ipairs(u598) do
            if v.Copy and v.Copy.Parent then
                v.Copy:Destroy();
            end;

            if v.Soul and v.Soul.Parent then
                v.Soul:Destroy();
            end;
        end;

        local v639 = holder("Bolt", u608, 1.6 * u580);
        burst(v639, {
            Blast = 1,
            Shock = 2,
            Burst = 1,
            Shards = 30,
            Smoke = 8
        });
        local v640 = holder("Ground", u578 + Vector3.new(0, 0.15, 0), 2.4 * u580);
        burst(v640, {
            Ring = 2,
            Column = 2,
            Tongues = 24,
            Sparks = 30
        });

        for _, v in ipairs({ v639, v640 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(3));
            end;
        end;

        shockDome(u608, 16 * u580, 0.5, Color3_fromRGB_ret2);
        local CFrame_lookAt = CFrame.lookAt;
        local Position2 = u572.Position;
        local Position3 = u572.Position;
        local LookVector = u572.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        cracks(u578 + Vector3.new(0, 0.06, 0), CFrame_lookAt(Position2, Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0))).Rotation);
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
        Part.Color = Color3_fromRGB_ret4;
        Part.Size = Vector3.new(0.06, 0.05, 0.05);
        Part.Transparency = 1;
        Part.Archivable = false;

        if Part then
            table.insert(u593, Part);
        end;

        u613 = Part;
        u613.CFrame = CFrame.new(u578 + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
        u613.Parent = workspace.Terrain;
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = u578;

        if Attachment then
            table.insert(u593, Attachment);
        end;

        local v641 = u578 + Vector3.new(0, 34 * u580, 0);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Archivable = false;
        Attachment2.Parent = workspace.Terrain;
        Attachment2.WorldPosition = v641;

        if Attachment2 then
            table.insert(u593, Attachment2);
        end;

        u614 = beamBetween("Grave", Attachment, Attachment2);
        u615 = beamBetween("GraveOuter", Attachment, Attachment2);
        u616 = Instance.new("PointLight");
        u616.Color = Color3_fromRGB_ret2;
        u616.Range = 22;
        u616.Brightness = 2.5;
        u616.Parent = Attachment;
        TweenService:Create(u616, GameSpeed.TweenInfo(1.6), {
            Brightness = 0
        }):Play();
    end);
    v592(110, function() -- Line: 2207
        -- upvalues: u564 (copy), u573 (copy), u618 (ref), standIn (ref), u571 (ref), u593 (copy), u576 (copy), u580 (copy), u617 (ref), holder (ref)
        u564:PlaySound("SoulwardenRise", u573);
        local v642 = standIn(u571);

        if v642 then
            table.insert(u593, v642);
        end;

        u618 = v642;

        if u618 then
            u618:PivotTo(u576 - Vector3.new(0, 10 * u580, 0));
            local Animations = u618:FindFirstChild("Animations");
            local v643 = u618:FindFirstChildOfClass("Humanoid");

            if v643 then
                v643 = v643:FindFirstChildOfClass("Animator") or Instance.new("Animator", v643);
            end;

            if v643 and (Animations and (Animations:FindFirstChild("Idle") and (u618:GetAttribute("FuseMirrored") or 0) == 0)) then
                local v644 = v643:LoadAnimation(Animations.Idle);
                v644.Looped = true;
                v644:Play(0);
            end;

            local v645 = u618;

            if v645 then
                v645 = v645:FindFirstChild("Torso") or v645:FindFirstChild("UpperTorso") or (v645:FindFirstChild("HumanoidRootPart") or v645.PrimaryPart);
            end;

            u617 = holder("Aura", v645.Position, 1.8 * u580);

            if u617 then
                u617.Parent = v645;
                u617.Position = Vector3.new(0, 0, 0);

                for _, child in ipairs(u617:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = true;
                        child.Rate = (child.Rate > 0 and (child.Rate or 20) or 20) * 2;
                    end;
                end;
            end;
        end;
    end);
    v592(168, function() -- Line: 2235
        -- upvalues: u564 (copy), u573 (copy), u598 (copy), snapChain (ref), u618 (ref), u571 (ref), holder (ref), u580 (copy), burst (ref), Debris (ref), GameSpeed (ref), u617 (ref)
        u564:PlaySound("SoulwardenLanternBurst", u573);
        u564:PlaySound("ChainSnap", u573);
        u564:CameraShake(0.5, 0.25);

        for _, v in ipairs(u598) do
            local v646 = {
                Links = v.Links
            };
            local v647 = u618 or u571;

            if v647 then
                v647 = v647:FindFirstChild("Torso") or v647:FindFirstChild("UpperTorso") or (v647:FindFirstChild("HumanoidRootPart") or v647.PrimaryPart);
            end;

            snapChain(v646, v647);
        end;

        local v648 = u618 or u571;

        if v648 then
            v648 = v648:FindFirstChild("Torso") or v648:FindFirstChild("UpperTorso") or (v648:FindFirstChild("HumanoidRootPart") or v648.PrimaryPart);
        end;

        local v649 = holder("Echo", v648.Position, 2.2 * u580);
        burst(v649, {
            Flare = 2,
            Slash = 1
        });
        local v650 = holder("Drain", v648.Position, 1.8 * u580);
        burst(v650, {
            Motes = 30
        });

        for _, v in ipairs({ v649, v650 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(2));
            end;
        end;

        if u617 then
            for _, child in ipairs(u617:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Rate = 0;
                end;
            end;
        end;
    end);
    v592(172, function() -- Line: 2261
        -- upvalues: u596 (ref), u595 (copy), u618 (ref)
        u596 = true;
        u595();

        if u618 and u618.Parent then
            u618:Destroy();
        end;
    end);
end;

function v4.GraveUnionSplit(u651, u652, u653, p654, p655, p656) -- Line: 2278
    -- upvalues: awaitAlly (copy), clipClock (copy), GameSpeed (copy), RunService (copy), standIn (copy), hideLocally (copy), newLinks (copy), holdHidden (copy), layLinks (copy), holder (copy), burst (copy), Debris (copy), cracks (copy), Color3_fromRGB_ret4 (copy), beamBetween (copy), shockDome (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), snapChain (copy)
    local u657;

    if u652 then
        u657 = u652:FindFirstChild("HumanoidRootPart") or u652.PrimaryPart;

        if not u657 then
            if u652 then
                u657 = u652:FindFirstChild("Torso") or u652:FindFirstChild("UpperTorso") or (u652:FindFirstChild("HumanoidRootPart") or u652.PrimaryPart);
            else
                u657 = u652;
            end;
        end;
    else
        u657 = u652;
    end;

    local u658;

    if u653 then
        u658 = u653:FindFirstChild("HumanoidRootPart") or u653.PrimaryPart;

        if not u658 then
            if u653 then
                u658 = u653:FindFirstChild("Torso") or u653:FindFirstChild("UpperTorso") or (u653:FindFirstChild("HumanoidRootPart") or u653.PrimaryPart);
            else
                u658 = u653;
            end;
        end;
    else
        u658 = u653;
    end;

    if not (u657 and u658) then
        return;
    end;

    local v659 = {};
    local v660;

    if type(p656) == "table" then
        v660 = {};

        for i, v in ipairs(p656) do
            local v661 = type(p654) == "table" and p654[i] or awaitAlly(v);

            if v661 then
                table.insert(v660, v661);
                local v662;

                if type(p655) == "table" and typeof(p655[i]) == "CFrame" then
                    v662 = p655[i] or nil;
                else
                    v662 = nil;
                end;

                v659[v661] = v662;
            end;
        end;
    else
        v660 = p654;
    end;

    local v663 = v660 or {};
    local Pivot = u653:GetPivot();
    local Position = u658.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u653, u652 };
    local v664 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local u665 = v664 and v664.Position or Position - Vector3.new(0, 3, 0);
    local v666;

    if u653 then
        v666 = u653:FindFirstChild("Torso");
    else
        v666 = u653;
    end;

    local u667 = (v666 and v666.Size.Y / 2 or 1) / 1.9;
    local u668 = clipClock(u652, nil);
    local u669 = {};
    local u670 = nil;
    local u671 = GameSpeed.Clock();
    local u672 = "GraveUnionSplit";

    local function v679(p673, p674, p675) -- Line: 232
        -- upvalues: u669 (copy), u670 (ref), RunService (ref), u668 (copy), u672 (copy), GameSpeed (ref), u671 (copy)
        table.insert(u669, {
            Frame = p673,
            Fn = p675 or p674
        });
        table.sort(u669, function(p676, p677) -- Line: 234
            return p676.Frame < p677.Frame;
        end);

        if not u670 then
            u670 = RunService.Heartbeat:Connect(function() -- Line: 236
                -- upvalues: u668 (ref), u669 (ref), u672 (ref), GameSpeed (ref), u671 (ref), u670 (ref)
                local v678 = u668();

                while u669[1] and u669[1].Frame <= v678 do
                    local table_remove_ret = table.remove(u669, 1);
                    task.spawn(function() -- Line: 240
                        -- upvalues: table_remove_ret (copy), u672 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u672, result);
                        end;
                    end);
                end;

                if not u669[1] or GameSpeed.Clock() - u671 > 15 then
                    u670:Disconnect();
                end;
            end);
        end;
    end;

    local u680 = {};

    local function _(p681) -- Line: 2304
        -- upvalues: u680 (copy)
        if p681 then
            table.insert(u680, p681);
        end;

        return p681;
    end;

    u651.FusedHidden = u651.FusedHidden or {};

    for _, v in ipairs(u651.FusedHidden[u653] or {}) do
        v();
    end;

    u651.FusedHidden[u653] = nil;
    local u682 = {};
    local u683 = {};

    for _, v in ipairs(v663) do
        local v684 = v and (v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart));

        if v684 then
            local u685 = standIn(v);
            local v686 = hideLocally(v);
            table.insert(u683, v686);

            if u685 then
                if u685 then
                    table.insert(u680, u685);
                end;

                u685:PivotTo(CFrame.new(u665 - Vector3.new(0, 20, 0)));
                local v688 = {
                    Copy = u685,
                    Real = v,
                    Home = v659[v] or v:GetPivot(),

                    Body = function() -- Line: 2327, Name: Body
                        -- upvalues: u685 (copy)
                        local v687 = u685;

                        if v687 then
                            v687 = v687:FindFirstChild("Torso") or v687:FindFirstChild("UpperTorso") or (v687:FindFirstChild("HumanoidRootPart") or v687.PrimaryPart);
                        end;

                        return v687;
                    end
                };
                table.insert(u682, v688);
            end;
        end;
    end;

    local function _() -- Line: 2331
        -- upvalues: u657 (copy)
        local Position2 = u657.Position;
        local LookVector = u657.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

        return Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);
    end;

    local u689 = u665 + Vector3.new(0, 3 * u667, 0);
    local u690 = {};

    for i = 1, 3 do
        local Position2 = u657.Position;
        local LookVector = u657.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v691 = math.ceil((u689 - (Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0))).Magnitude / 0.7) + 2;
        u690[i] = newLinks((math.clamp(v691, 8, 30)));
        local _ = i;
    end;

    for _, v in ipairs(u682) do
        local Position2 = v.Home.Position;
        local Position3 = u657.Position;
        local LookVector = u657.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v692 = math.ceil((Position2 - (Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0))).Magnitude / 0.7) + 2;
        v.Links = newLinks((math.clamp(v692, 8, 30)));
    end;

    local u693;

    if #u682 >= 2 then
        local v694 = math.ceil((u682[1].Home.Position - u682[2].Home.Position).Magnitude / 0.7) + 2;
        u693 = newLinks((math.clamp(v694, 6, 24)));
    else
        u693 = nil;
    end;

    local function allChains() -- Line: 2347
        -- upvalues: u690 (copy), u682 (copy), u693 (ref)
        local table_clone_ret = table.clone(u690);

        for _, v in ipairs(u682) do
            table.insert(table_clone_ret, v.Links);
        end;

        if u693 then
            table.insert(table_clone_ret, u693);
        end;

        return table_clone_ret;
    end;

    local u695 = nil;
    local u696 = nil;
    local u697 = nil;
    local u698 = nil;
    local u699 = nil;
    local u700 = false;

    local function u701() -- Line: 2360
        -- upvalues: u690 (copy), u682 (copy), u693 (ref), u680 (copy), u700 (ref), u683 (copy)
        local l_ipairs = ipairs;
        local table_clone_ret = table.clone(u690);

        for _, v in ipairs(u682) do
            table.insert(table_clone_ret, v.Links);
        end;

        if u693 then
            table.insert(table_clone_ret, u693);
        end;

        for _, v in l_ipairs(table_clone_ret) do
            for _, v2 in ipairs(v) do
                if v2.Parent then
                    v2:Destroy();
                end;
            end;
        end;

        for _, v in ipairs(u680) do
            if v.Parent then
                v:Destroy();
            end;
        end;

        if not u700 then
            for _, v in ipairs(u683) do
                v();
            end;
        end;
    end;

    local function flungAt(p702, p703) -- Line: 2379
        -- upvalues: u689 (copy), u667 (copy)
        local math_clamp_ret = math.clamp((p703 - 72) / 24, 0, 1);
        local v704 = u689:Lerp(p702.Home.Position, 1 - (1 - math_clamp_ret) ^ 3);
        local v705 = math.sin(math_clamp_ret * 3.141592653589793) * 2.5 * u667;

        return v704 + Vector3.new(0, v705, 0), math_clamp_ret;
    end;

    local u706 = nil;
    u706 = RunService.Heartbeat:Connect(function() -- Line: 2388
        -- upvalues: u668 (copy), u657 (copy), u706 (ref), u701 (copy), u700 (ref), u682 (copy), holdHidden (ref), u696 (ref), u653 (copy), u690 (copy), u689 (copy), u667 (copy), layLinks (ref), Pivot (copy), u693 (ref), u697 (ref), u698 (ref), u699 (ref), u695 (ref)
        local success, result = pcall(function() -- Line: 2389
            -- upvalues: u668 (ref), u657 (ref), u706 (ref), u701 (ref), u700 (ref), u682 (ref), holdHidden (ref), u696 (ref), u653 (ref), u690 (ref), u689 (ref), u667 (ref), layLinks (ref), Pivot (ref), u693 (ref), u697 (ref), u698 (ref), u699 (ref)
            local v707 = u668();

            if v707 > 140 or not u657.Parent then
                u706:Disconnect();
                u701();

                return;
            end;

            if not u700 then
                for _, v in ipairs(u682) do
                    holdHidden(v.Real);
                end;
            end;

            if v707 < 72 then
                local v708 = u696 or u653;

                if v708 then
                    v708 = v708:FindFirstChild("Torso") or v708:FindFirstChild("UpperTorso") or (v708:FindFirstChild("HumanoidRootPart") or v708.PrimaryPart);
                end;

                local math_clamp_ret = math.clamp((v707 - 1) / 14, 0, 1);
                local v709 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

                for i, v in ipairs(u690) do
                    local v710 = v708 and v708.Position or u689;
                    local v711 = math.cos(i * 2.1) * 1.4 * u667;
                    local v712 = math.sin(i * 2.1) * 1.4 * u667;
                    local v713 = v710 + Vector3.new(v711, (i - 2) * 1.1 * u667, v712);
                    local math_clamp_ret2 = math.clamp((v707 - 22) / 20, 0, 1);
                    local Position2 = u657.Position;
                    local LookVector = u657.CFrame.LookVector;
                    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                    local v714 = Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);
                    layLinks(v, v714, v713, (1.3 - math_clamp_ret2 * 1.1) * (v714 - v713).Magnitude * 0.12, v709, 0.25);
                end;
            elseif u690[1][1].Transparency < 1 then
                for _, v in ipairs(u690) do
                    for _, v2 in ipairs(v) do
                        v2.Transparency = 1;
                    end;
                end;
            end;

            if u696 and u696.Parent then
                local math_clamp_ret = math.clamp((v707 - 22) / 50, 0, 1);
                local v715 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                u696:PivotTo(Pivot - Vector3.new(0, 10 * u667 * (v715 * v715), 0));
            end;

            if v707 >= 72 then
                for _, v in ipairs(u682) do
                    local math_clamp_ret = math.clamp((v707 - 72) / 24, 0, 1);
                    local v716 = u689:Lerp(v.Home.Position, 1 - (1 - math_clamp_ret) ^ 3);
                    local v717 = math.sin(math_clamp_ret * 3.141592653589793) * 2.5 * u667;
                    local v718 = v716 + Vector3.new(0, v717, 0);

                    if v.Copy.Parent and not u700 then
                        local LookVector = v.Home.LookVector;
                        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                        local v719 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0);
                        v.Copy:PivotTo(CFrame.lookAt(v718, v718 + ((v719 == Vector3.new(0, 0, 0) or not v719) and Vector3.new(0, 0, 1) or v719)) * CFrame.Angles(0.35 * (1 - math_clamp_ret), 0, 0));
                    end;

                    local v720 = v.Body();

                    if v720 and v720.Parent then
                        v718 = v720.Position or v718;
                    end;

                    if u700 then
                        local v721 = v.Real and v.Real;

                        if v721 then
                            v721 = v721:FindFirstChild("Torso") or v721:FindFirstChild("UpperTorso") or (v721:FindFirstChild("HumanoidRootPart") or v721.PrimaryPart);
                        end;

                        if v721 then
                            v718 = v721.Position or v718;
                        end;
                    end;

                    local math_clamp_ret2 = math.clamp((v707 - 112) / 16, 0, 1);
                    local Position2 = u657.Position;
                    local LookVector = u657.CFrame.LookVector;
                    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
                    local v722 = Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0);
                    local math_clamp_ret3 = math.clamp((v707 - 96) / 12, 0, 1);
                    layLinks(v.Links, v722, v718, (math_clamp_ret3 * 1.2 + 0.25) * (v722 - v718).Magnitude * 0.12, 1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2), 0.25);
                end;

                if u693 and (u693[1].Parent and v707 < 96) then
                    local v723 = u682[1].Body();
                    local v724 = u682[2].Body();

                    if v723 and (v724 and (v723.Parent and v724.Parent)) then
                        layLinks(u693, v723.Position, v724.Position, 0.3, 1, 0.2);
                    end;
                end;
            end;

            if u697 then
                local math_clamp_ret = math.clamp((v707 - 14) / 8, 0, 1);
                local math_clamp_ret2 = math.clamp((v707 - 96) / 28, 0, 1);
                local v725 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                local math_max_ret = math.max(0.05, 9 * u667 * v725);
                u697.Size = Vector3.new(0.06, math_max_ret, math_max_ret);
                u697.Transparency = 1 - 0.85 * v725;
            end;

            if u698 then
                local math_clamp_ret = math.clamp((v707 - 14) / 8, 0, 1);
                local math_clamp_ret2 = math.clamp((v707 - 72) / 12, 0, 1);
                local v726 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                u698.Width0 = 5 * u667 * v726;
                u698.Width1 = 7 * u667 * v726;
                u698.Enabled = v726 > 0.01;

                if u699 then
                    u699.Width0 = 8 * u667 * v726;
                    u699.Width1 = 11 * u667 * v726;
                    u699.Enabled = v726 > 0.01;
                end;
            end;
        end);

        if not success then
            warn("[GraveUnionFX] GraveUnionSplit", result);
            u706:Disconnect();
            u701();

            if u695 then
                u695();
            end;
        end;
    end);
    v679(1, function() -- Line: 2477
        -- upvalues: u651 (copy), u657 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u651:PlaySound("ChainRattle", u657);
        u651:PlaySound("CondemnChains", u657);
        local Position2 = u657.Position;
        local LookVector = u657.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local v727 = holder("Charge", Position2 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0)) * 1.2 + Vector3.new(0, 0.8, 0), 1.4);
        burst(v727, {
            Glow = 2,
            Core = 2,
            Tongues = 12
        });

        if v727 then
            Debris:AddItem(v727, GameSpeed.Time(1));
        end;
    end);
    v679(13, function() -- Line: 2486
        -- upvalues: u653 (copy), holder (ref), u667 (copy), burst (ref), Debris (ref), GameSpeed (ref)
        local v728 = u653;

        if v728 then
            v728 = v728:FindFirstChild("Torso") or v728:FindFirstChild("UpperTorso") or (v728:FindFirstChild("HumanoidRootPart") or v728.PrimaryPart);
        end;

        if v728 then
            v728 = holder("Hit", v728.Position, 1.4 * u667);
        end;

        burst(v728, {
            Burst = 1,
            Shards = 10
        });

        if v728 then
            Debris:AddItem(v728, GameSpeed.Time(1.5));
        end;
    end);
    v679(14, function() -- Line: 2494
        -- upvalues: u651 (copy), u658 (copy), cracks (ref), u665 (copy), u657 (copy), u697 (ref), Color3_fromRGB_ret4 (ref), u680 (copy), u667 (copy), u698 (ref), beamBetween (ref), u699 (ref), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u651:PlaySound("SoulwardenRise", u658);
        local CFrame_lookAt = CFrame.lookAt;
        local Position2 = u657.Position;
        local Position3 = u657.Position;
        local LookVector = u657.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        cracks(u665 + Vector3.new(0, 0.06, 0), CFrame_lookAt(Position2, Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0))).Rotation);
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
        Part.Color = Color3_fromRGB_ret4;
        Part.Size = Vector3.new(0.06, 0.05, 0.05);
        Part.Transparency = 1;
        Part.Archivable = false;

        if Part then
            table.insert(u680, Part);
        end;

        u697 = Part;
        u697.CFrame = CFrame.new(u665 + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
        u697.Parent = workspace.Terrain;
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = u665;

        if Attachment then
            table.insert(u680, Attachment);
        end;

        local v729 = u665 + Vector3.new(0, 34 * u667, 0);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Archivable = false;
        Attachment2.Parent = workspace.Terrain;
        Attachment2.WorldPosition = v729;

        if Attachment2 then
            table.insert(u680, Attachment2);
        end;

        u698 = beamBetween("Grave", Attachment, Attachment2);
        u699 = beamBetween("GraveOuter", Attachment, Attachment2);
        local v730 = holder("Ground", u665 + Vector3.new(0, 0.15, 0), 2 * u667);
        burst(v730, {
            Ring = 1,
            Tongues = 16
        });

        if v730 then
            Debris:AddItem(v730, GameSpeed.Time(2));
        end;
    end);
    v679(22, function() -- Line: 2510
        -- upvalues: u651 (copy), u657 (copy), u696 (ref), standIn (ref), u653 (copy), u680 (copy), u695 (ref), hideLocally (ref)
        u651:PlaySoundOnBeat("GraveUnionSplit", u657, 0.8333333333333334);
        local v731 = standIn(u653);

        if v731 then
            table.insert(u680, v731);
        end;

        u696 = v731;
        u695 = hideLocally(u653);

        if u696 then
            local Animations = u696:FindFirstChild("Animations");
            local v732 = u696:FindFirstChildOfClass("Humanoid");

            if v732 then
                v732 = v732:FindFirstChildOfClass("Animator") or Instance.new("Animator", v732);
            end;

            if v732 and (Animations and (Animations:FindFirstChild("Idle") and (u696:GetAttribute("FuseMirrored") or 0) == 0)) then
                local v733 = v732:LoadAnimation(Animations.Idle);
                v733.Looped = true;
                v733:Play(0);
            end;
        end;
    end);
    v679(72, function() -- Line: 2526
        -- upvalues: u651 (copy), u657 (copy), u696 (ref), holder (ref), u689 (copy), u667 (copy), burst (ref), u665 (copy), Debris (ref), GameSpeed (ref), shockDome (ref), Color3_fromRGB_ret2 (ref), u680 (copy), TweenService (ref)
        u651:PlaySound("ChainSnap", u657);
        u651:CameraShake(0.8, 0.35);

        if u696 and u696.Parent then
            u696:Destroy();
        end;

        local v734 = holder("Bolt", u689, 1.4 * u667);
        burst(v734, {
            Blast = 1,
            Shock = 2,
            Burst = 1,
            Shards = 24,
            Smoke = 6
        });
        local v735 = holder("Ground", u665 + Vector3.new(0, 0.15, 0), 2.2 * u667);
        burst(v735, {
            Ring = 2,
            Column = 2,
            Tongues = 20,
            Sparks = 24
        });

        for _, v in ipairs({ v734, v735 }) do
            if v then
                Debris:AddItem(v, GameSpeed.Time(3));
            end;
        end;

        shockDome(u689, 14 * u667, 0.45, Color3_fromRGB_ret2);
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret2;
        PointLight.Range = 20;
        PointLight.Brightness = 2.5;
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = u689;

        if Attachment then
            table.insert(u680, Attachment);
        end;

        PointLight.Parent = Attachment;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(1), {
            Brightness = 0
        }):Play();
    end);
    v679(96, function() -- Line: 2551
        -- upvalues: u651 (copy), u657 (copy), u700 (ref), u682 (copy), u652 (copy), u653 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref), u693 (ref), snapChain (ref), u683 (copy)
        u651:PlaySound("ChainSnap", u657);
        u700 = true;

        for _, v in ipairs(u682) do
            local Position2 = v.Home.Position;
            local v736 = { u652, u653, v.Copy };
            local RaycastParams_new_ret2 = RaycastParams.new();
            RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret2.FilterDescendantsInstances = v736;
            local v737 = workspace:Raycast(Position2 + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret2);
            local v738 = holder("Ground", (v737 and v737.Position or Position2 - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.15, 0), 1);
            burst(v738, {
                Ring = 1,
                Sparks = 10
            });

            if v738 then
                Debris:AddItem(v738, GameSpeed.Time(1.5));
            end;
        end;

        if u693 then
            snapChain({
                Links = u693
            }, {
                Position = u682[1].Home.Position:Lerp(u682[2].Home.Position, 0.5)
            });
        end;

        for _, v in ipairs(u683) do
            v();
        end;

        for _, v in ipairs(u682) do
            if v.Copy.Parent then
                v.Copy:Destroy();
            end;
        end;
    end);
    v679(112, function() -- Line: 2576
        -- upvalues: u651 (copy), u657 (copy)
        u651:PlaySound("ChainRattle", u657);
    end);
end;

function v4.GraveUnionDrag(u739, p740, u741) -- Line: 2583
    -- upvalues: GameSpeed (copy), RunService (copy), newLinks (copy), layLinks (copy), cracks (copy), Color3_fromRGB_ret4 (copy), holder (copy), burst (copy), Debris (copy), standIn (copy), hideLocally (copy), TweenService (copy)
    local u742;

    if u741 then
        u742 = u741:FindFirstChild("HumanoidRootPart") or u741.PrimaryPart;

        if not u742 then
            if u741 then
                u742 = u741:FindFirstChild("Torso") or u741:FindFirstChild("UpperTorso") or (u741:FindFirstChild("HumanoidRootPart") or u741.PrimaryPart);
            else
                u742 = u741;
            end;
        end;
    else
        u742 = u741;
    end;

    if not u742 then
        return;
    end;

    local u743;

    if p740 then
        u743 = p740:FindFirstChild("HumanoidRootPart") or p740.PrimaryPart;

        if not u743 then
            if p740 then
                u743 = p740:FindFirstChild("Torso") or p740:FindFirstChild("UpperTorso") or (p740:FindFirstChild("HumanoidRootPart") or p740.PrimaryPart);
            else
                u743 = p740;
            end;
        end;
    else
        u743 = p740;
    end;

    local Pivot = u741:GetPivot();
    local Position = u742.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u741, p740 };
    local v744 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
    local u745 = v744 and v744.Position or Position - Vector3.new(0, 3, 0);
    u741 = u741;
    local v746;

    if u741 then
        v746 = u741:FindFirstChild("Torso");
    end;

    local u747 = (v746 and v746.Size.Y / 2 or 1) / 1.9;
    local u748 = nil or GameSpeed.Clock();
    local u749 = {
        Frame = 1,
        Clock = u748
    };
    local u750 = nil;
    local u751 = nil;

    local function u754() -- Line: 202
        -- upvalues: GameSpeed (ref), u750 (copy), u751 (copy), u749 (copy), u748 (ref)
        local v752 = GameSpeed.Clock();

        if u750 and (u751 and not u749.Track) then
            local v753 = nil;

            for _, v in ipairs(u751:GetPlayingAnimationTracks()) do
                if v.Animation and (v.Animation.AnimationId == u750 and (not v753 or v.TimePosition < v753.TimePosition)) then
                    v753 = v;
                end;
            end;

            u749.Track = v753;
        end;

        local Track = u749.Track;

        if Track and (Track.IsPlaying and Track.Length > 0) then
            u749.Frame = math.max(u749.Frame, 1 + Track.TimePosition * 60);
            u749.Clock = v752;

            return u749.Frame;
        end;

        if not (u750 and (u751 and (not Track and v752 - u748 < 0.75))) then
            return u749.Frame + (v752 - u749.Clock) * 60;
        end;

        u749.Clock = v752;

        return 1;
    end;

    local u755 = {};
    local u756 = nil;
    local u757 = GameSpeed.Clock();
    local u758 = "GraveUnionDrag";

    local function v765(p759, p760, p761) -- Line: 232
        -- upvalues: u755 (copy), u756 (ref), RunService (ref), u754 (copy), u758 (copy), GameSpeed (ref), u757 (copy)
        table.insert(u755, {
            Frame = p759,
            Fn = p761 or p760
        });
        table.sort(u755, function(p762, p763) -- Line: 234
            return p762.Frame < p763.Frame;
        end);

        if not u756 then
            u756 = RunService.Heartbeat:Connect(function() -- Line: 236
                -- upvalues: u754 (ref), u755 (ref), u758 (ref), GameSpeed (ref), u757 (ref), u756 (ref)
                local v764 = u754();

                while u755[1] and u755[1].Frame <= v764 do
                    local table_remove_ret = table.remove(u755, 1);
                    task.spawn(function() -- Line: 240
                        -- upvalues: table_remove_ret (copy), u758 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u758, result);
                        end;
                    end);
                end;

                if not u755[1] or GameSpeed.Clock() - u757 > 15 then
                    u756:Disconnect();
                end;
            end);
        end;
    end;

    local u766 = {};

    local function _(p767) -- Line: 2595
        -- upvalues: u766 (copy)
        if p767 then
            table.insert(u766, p767);
        end;

        return p767;
    end;

    u739.FusedHidden = u739.FusedHidden or {};

    for _, v in ipairs(u739.FusedHidden[u741] or {}) do
        v();
    end;

    u739.FusedHidden[u741] = nil;
    local v768 = 3.2 * u747;
    local u769 = {};
    local u770 = {};
    local v771;

    if u741 then
        v771 = u741:FindFirstChild("Torso") or u741:FindFirstChild("UpperTorso") or (u741:FindFirstChild("HumanoidRootPart") or u741.PrimaryPart);
    else
        v771 = u741;
    end;

    for i = 1, 4 do
        local v772 = (i - 1) / 4 * 3.141592653589793 * 2 + 0.4;
        local v773 = math.cos(v772) * v768;
        local v774 = math.sin(v772) * v768;
        u769[i] = u745 + Vector3.new(v773, 0.1, v774);
        local v775 = math.ceil((v771 and (v771.Position - u769[i]).Magnitude or 6 * u747) / 0.7) + 2;
        u770[i] = newLinks((math.clamp(v775, 8, 30)));
        local _ = i;
    end;

    local u776 = nil;
    local u777 = nil;

    local function u778() -- Line: 2616
        -- upvalues: u770 (copy), u766 (copy)
        for _, v in ipairs(u770) do
            for _, v2 in ipairs(v) do
                if v2.Parent then
                    v2:Destroy();
                end;
            end;
        end;

        for _, v in ipairs(u766) do
            if v.Parent then
                v:Destroy();
            end;
        end;
    end;

    local u779 = nil;
    u779 = RunService.Heartbeat:Connect(function() -- Line: 2631
        -- upvalues: u754 (copy), u779 (ref), u778 (copy), u776 (ref), u741 (copy), u770 (copy), u745 (copy), u747 (copy), u769 (copy), layLinks (ref), Pivot (copy), u777 (ref)
        local success, result = pcall(function() -- Line: 2632
            -- upvalues: u754 (ref), u779 (ref), u778 (ref), u776 (ref), u741 (ref), u770 (ref), u745 (ref), u747 (ref), u769 (ref), layLinks (ref), Pivot (ref), u777 (ref)
            local v780 = u754();

            if v780 > 126 then
                u779:Disconnect();
                u778();

                return;
            end;

            local v781 = u776 or u741;

            if v781 then
                v781 = v781:FindFirstChild("Torso") or v781:FindFirstChild("UpperTorso") or (v781:FindFirstChild("HumanoidRootPart") or v781.PrimaryPart);
            end;

            if v780 < 84 then
                local math_clamp_ret = math.clamp((v780 - 6) / 10, 0, 1);
                local v782 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                local math_clamp_ret2 = math.clamp((v780 - 18) / 10, 0, 1);

                for i, v in ipairs(u770) do
                    local v783 = v781 and v781.Parent and v781.Position or u745;
                    local v784 = math.cos(i * 1.7) * 0.9 * u747;
                    local v785 = math.sin(i * 1.7) * 0.9 * u747;
                    local v786 = v783 + Vector3.new(v784, (i % 2 == 0 and 0.6 or -0.4) * u747, v785);
                    local v787 = u769[i];
                    layLinks(v, v787, v786, (0.9 - math_clamp_ret2 * 0.8) * (v787 - v786).Magnitude * 0.12, v782, 0.25);
                end;
            elseif u770[1][1] and u770[1][1].Transparency < 1 then
                for _, v in ipairs(u770) do
                    for _, v2 in ipairs(v) do
                        v2.Transparency = 1;
                    end;
                end;
            end;

            if u776 and u776.Parent then
                local math_clamp_ret = math.clamp((v780 - 24) / 60, 0, 1);
                local v788 = math.sin(v780 * 0.9) * 0.08 * (1 - math_clamp_ret);
                u776:PivotTo(Pivot * CFrame.new(0, -10 * u747 * math_clamp_ret * math_clamp_ret, 0) * CFrame.Angles(v788, 0, v788 * 0.6));
            end;

            if u777 then
                local math_clamp_ret = math.clamp((v780 - 1) / 8, 0, 1);
                local math_clamp_ret2 = math.clamp((v780 - 84) / 30, 0, 1);
                local v789 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
                local math_max_ret = math.max(0.05, 9 * u747 * v789);
                u777.Size = Vector3.new(0.06, math_max_ret, math_max_ret);
                u777.Transparency = 1 - 0.85 * v789;
            end;
        end);

        if not success then
            warn("[GraveUnionFX] GraveUnionDrag", result);
            u779:Disconnect();
            u778();
        end;
    end);
    v765(1, function() -- Line: 2674
        -- upvalues: u739 (copy), u742 (copy), u743 (copy), Pivot (copy), cracks (ref), u745 (copy), u777 (ref), Color3_fromRGB_ret4 (ref), u766 (copy), holder (ref), u747 (copy), burst (ref), Debris (ref), GameSpeed (ref)
        u739:PlaySound("SoulwardenRise", u742);
        local v790;

        if u743 then
            local CFrame_lookAt = CFrame.lookAt;
            local Position2 = u743.Position;
            local Position3 = u743.Position;
            local LookVector = u743.CFrame.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
            v790 = CFrame_lookAt(Position2, Position3 + (Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 0))).Rotation or Pivot.Rotation;
        else
            v790 = Pivot.Rotation;
        end;

        cracks(u745 + Vector3.new(0, 0.06, 0), v790);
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
        Part.Color = Color3_fromRGB_ret4;
        Part.Size = Vector3.new(0.06, 0.05, 0.05);
        Part.Transparency = 1;
        Part.Archivable = false;

        if Part then
            table.insert(u766, Part);
        end;

        u777 = Part;
        u777.CFrame = CFrame.new(u745 + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
        u777.Parent = workspace.Terrain;
        local v791 = holder("Ground", u745 + Vector3.new(0, 0.15, 0), 2 * u747);
        burst(v791, {
            Ring = 1,
            Tongues = 16
        });

        if v791 then
            Debris:AddItem(v791, GameSpeed.Time(2));
        end;
    end);
    v765(6, function() -- Line: 2687
        -- upvalues: u739 (copy), u742 (copy)
        u739:PlaySound("GraveUnionDrag", u742);
        u739:PlaySound("CondemnChains", u742);
    end);
    v765(16, function() -- Line: 2691
        -- upvalues: u741 (copy), holder (ref), u747 (copy), burst (ref), Debris (ref), GameSpeed (ref)
        local v792 = u741;

        if v792 then
            v792 = v792:FindFirstChild("Torso") or v792:FindFirstChild("UpperTorso") or (v792:FindFirstChild("HumanoidRootPart") or v792.PrimaryPart);
        end;

        if v792 then
            v792 = holder("Hit", v792.Position, 1.4 * u747);
        end;

        burst(v792, {
            Burst = 1,
            Shards = 10
        });

        if v792 then
            Debris:AddItem(v792, GameSpeed.Time(1.5));
        end;
    end);
    v765(18, function() -- Line: 2699
        -- upvalues: u776 (ref), standIn (ref), u741 (copy), u766 (copy), hideLocally (ref)
        local v793 = standIn(u741);

        if v793 then
            table.insert(u766, v793);
        end;

        u776 = v793;
        hideLocally(u741);

        if u776 then
            local Animations = u776:FindFirstChild("Animations");
            local v794 = u776:FindFirstChildOfClass("Humanoid");

            if v794 then
                v794 = v794:FindFirstChildOfClass("Animator") or Instance.new("Animator", v794);
            end;

            if v794 and (Animations and (Animations:FindFirstChild("Idle") and (u776:GetAttribute("FuseMirrored") or 0) == 0)) then
                local v795 = v794:LoadAnimation(Animations.Idle);
                v795.Looped = true;
                v795:Play(0);
            end;
        end;
    end);
    v765(84, function() -- Line: 2713
        -- upvalues: u739 (copy), u742 (copy), u776 (ref), holder (ref), u745 (copy), u747 (copy), burst (ref), Debris (ref), GameSpeed (ref), Color3_fromRGB_ret4 (ref), u766 (copy), TweenService (ref)
        u739:PlaySound("SoulwardenSnap", u742);
        u739:CameraShake(0.5, 0.25);

        if u776 and u776.Parent then
            u776:Destroy();
        end;

        local v796 = holder("Ground", u745 + Vector3.new(0, 0.15, 0), 2 * u747);
        burst(v796, {
            Ring = 1,
            Tongues = 12,
            Sparks = 16
        });

        if v796 then
            Debris:AddItem(v796, GameSpeed.Time(2));
        end;

        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret4;
        PointLight.Range = 16;
        PointLight.Brightness = 2;
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = u745 + Vector3.new(0, 1, 0);

        if Attachment then
            table.insert(u766, Attachment);
        end;

        PointLight.Parent = Attachment;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.8), {
            Brightness = 0
        }):Play();
    end);
end;

local u797 = setmetatable({}, {
    __mode = "k"
});
local u798 = {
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
local u799 = {
    Colossus = {
        Start = 0.8,
        Back = 0.7,
        Up = 0.35,
        Light = 1.2,
        Colour = Color3.fromRGB(122, 172, 228),
        Smoke = Color3.fromRGB(64, 98, 150)
    },
    Reaper = {
        Start = 0.75,
        Back = 1,
        Up = 0.45,
        Light = 0.8,
        Colour = Color3.fromRGB(70, 110, 190),
        Smoke = Color3.fromRGB(28, 44, 82)
    },
    Weaver = {
        Start = 0.78,
        Back = 0.85,
        Up = 0.4,
        Light = 1,
        Colour = Color3.fromRGB(96, 150, 214),
        Smoke = Color3.fromRGB(40, 64, 112)
    }
};

local function auraNseq(...) -- Line: 2748
    local v800 = { ... };
    local v801 = {};

    for i = 1, #v800, 2 do
        table.insert(v801, NumberSequenceKeypoint.new(v800[i], v800[i + 1]));
        local _ = i;
    end;

    return NumberSequence.new(v801);
end;

local function megaVisible(p802, p803) -- Line: 2757
    local v804;

    if p802.Parent == nil or (p803.Parent == nil or (p803.LocalTransparencyModifier >= 0.5 or (p802:GetAttribute("Health") or 1) <= 0)) then
        v804 = false;
    else
        v804 = not p802:GetAttribute("SoulSnuffed") and not p802:GetAttribute("SoulFused");
    end;

    return v804;
end;

local function spawnEcho(p805, u806, p807) -- Line: 2761
    -- upvalues: u798 (copy), RunService (copy), GameSpeed (copy)
    local Archivable = p805.Archivable;
    p805.Archivable = true;
    local u808 = p805:Clone();
    p805.Archivable = Archivable;

    if not u808 then
        return;
    end;

    u808.Name = "MegaEcho";

    for _, descendant in ipairs(u808:GetDescendants()) do
        if u798[descendant.ClassName] or descendant.Name == "Hem" then
            descendant:Destroy();
        end;
    end;

    local u809 = {};

    for _, descendant in ipairs(u808:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.CastShadow = false;
            descendant.LocalTransparencyModifier = 0;

            if descendant.Transparency < 1 then
                descendant.Color = u806.Colour;
                descendant.Material = Enum.Material.Neon;
                descendant.Transparency = u806.Start;
                table.insert(u809, descendant);
            end;
        elseif descendant:IsA("Decal") then
            descendant:Destroy();
        end;
    end;

    u808.Parent = workspace.Terrain;
    local Pivot = u808:GetPivot();
    local u810 = Pivot.LookVector * -u806.Back * p807 + Vector3.new(0, u806.Up * p807, 0);
    local u811 = 0;
    local u812 = nil;
    u812 = RunService.Heartbeat:Connect(function(p813) -- Line: 2799
        -- upvalues: u811 (ref), GameSpeed (ref), u806 (copy), u808 (copy), u812 (ref), Pivot (copy), u810 (copy), u809 (copy)
        u811 = u811 + p813 * GameSpeed.Get();
        local math_clamp_ret = math.clamp(u811 / (u806.Life or 0.7), 0, 1);

        if not u808.Parent or math_clamp_ret >= 1 then
            u812:Disconnect();
            u808:Destroy();

            return;
        end;

        u808:PivotTo(Pivot + u810 * (1 - (1 - math_clamp_ret) ^ 2));
        local v814 = u806.Start + (1 - u806.Start) * math_clamp_ret;

        for _, v in ipairs(u809) do
            v.Transparency = v814;
        end;
    end);
end;

function v4.MegaAura(p815, u816) -- Line: 2816
    -- upvalues: u797 (copy), u799 (copy), FX (copy), auraNseq (copy), RunService (copy), megaVisible (copy), GameSpeed (copy), spawnEcho (copy)
    if not u816 or u797[u816] then
        return;
    end;

    u797[u816] = true;
    task.spawn(function() -- Line: 2821
        -- upvalues: u816 (copy), u797 (ref), u799 (ref), FX (ref), auraNseq (ref), RunService (ref), megaVisible (ref), GameSpeed (ref), spawnEcho (ref)
        local Torso_Soul = u816:WaitForChild("Torso_Soul", 5);

        if not (Torso_Soul and u816.Parent) then
            u797[u816] = nil;

            return;
        end;

        local v817 = u816:GetAttribute("SoulMega") or (u816:GetAttribute("MegaMinion") == "ChainWeaver" and "Weaver" or nil);
        local v818;

        if v817 == "Reaper" then
            v818 = true;
        elseif v817 == nil and u816:FindFirstChild("Torso_SoulDark") ~= nil then
            v818 = u816:FindFirstChild("Torso_SoulBone") == nil;
        else
            v818 = false;
        end;

        local u819 = u799[v817 == "Weaver" and "Weaver" or (v818 and "Reaper" or "Colossus")];
        local u820 = (u816:GetScale() or 1.9) / 1.9;
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "MegaAuraPoint";
        Attachment.Archivable = false;
        Attachment.Position = Vector3.new(0, -Torso_Soul.Size.Y * 0.5, 0);
        Attachment.Parent = Torso_Soul;
        local u821 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit") and FX.Soul:FindFirstChild("Kit").Hit:FindFirstChild("Smoke");

        if u821 then
            u821 = u821:Clone();
        end;

        if u821 then
            u821.Name = "MegaAuraSmoke";
            u821.Archivable = false;
            u821.Enabled = false;
            u821.LockedToPart = false;
            u821.LightInfluence = 0;
            u821.Rate = 8;
            u821.Lifetime = NumberRange.new(1.4, 2);
            u821.Speed = NumberRange.new(0.5 * u820, 1 * u820);
            u821.EmissionDirection = Enum.NormalId.Bottom;
            u821.SpreadAngle = Vector2.new(40, 40);
            u821.Acceleration = Vector3.new(0, 0, 0);
            u821.Size = auraNseq(0, 1.5 * u820, 1, 3 * u820);
            u821.Transparency = auraNseq(0, 0.6, 1, 1);
            u821.Color = ColorSequence.new(u819.Smoke);
            u821.LightEmission = 0.1;
            u821.Parent = Attachment;
        end;

        local PointLight = Instance.new("PointLight");
        PointLight.Name = "MegaAuraLight";
        PointLight.Archivable = false;
        PointLight.Color = u819.Colour;
        PointLight.Range = 12 * u820;
        PointLight.Brightness = u819.Light;
        PointLight.Enabled = false;
        PointLight.Parent = Torso_Soul;
        local u822 = nil;
        local u823 = 0;
        local u824 = nil;
        u824 = RunService.Heartbeat:Connect(function(p825) -- Line: 2867
            -- upvalues: u816 (ref), Torso_Soul (copy), u824 (ref), u797 (ref), megaVisible (ref), u822 (ref), PointLight (copy), u821 (copy), u823 (ref), GameSpeed (ref), spawnEcho (ref), u819 (copy), u820 (copy)
            if not (u816.Parent and Torso_Soul.Parent) then
                u824:Disconnect();
                u797[u816] = nil;

                return;
            end;

            local v826 = megaVisible(u816, Torso_Soul);

            if v826 ~= u822 then
                u822 = v826;
                PointLight.Enabled = v826;

                if u821 then
                    u821.Enabled = v826;
                end;
            end;

            if not v826 then
                u823 = 0;

                return;
            end;

            u823 = u823 + p825 * GameSpeed.Get();

            if u823 >= 1.1 then
                u823 = 0;
                spawnEcho(u816, u819, u820);
            end;
        end);
    end);
end;

local u827 = setmetatable({}, {
    __mode = "k"
});
local u828 = {
    Start = 0.9,
    Back = 0.45,
    Up = 0.15,
    Life = 0.55,
    Colour = Color3.fromRGB(122, 172, 228)
};

function v4.SummonEcho(p829, u830) -- Line: 2898
    -- upvalues: u827 (copy), RunService (copy), megaVisible (copy), GameSpeed (copy), spawnEcho (copy), u828 (copy)
    if not u830 or u827[u830] then
        return;
    end;

    u827[u830] = true;
    task.spawn(function() -- Line: 2903
        -- upvalues: u830 (copy), RunService (ref), u827 (ref), megaVisible (ref), GameSpeed (ref), spawnEcho (ref), u828 (ref)
        local Torso_Soul = u830:WaitForChild("Torso_Soul", 5);
        local v831 = 0;

        while Torso_Soul and (u830.Parent and (not u830:GetAttribute("SoulSummon") and v831 < 3)) do
            v831 = v831 + task.wait(0.2);
        end;

        if not (Torso_Soul and (u830.Parent and (u830:GetAttribute("SoulSummon") and not (u830:GetAttribute("MegaMinion") or (u830:GetAttribute("SoulMega") or u830:GetAttribute("SoulKind") == "Mega"))))) then
            return;
        end;

        local u832 = u830:GetScale() or 1;
        local u833 = math.random() * 2.4;
        local u834 = nil;
        u834 = RunService.Heartbeat:Connect(function(p835) -- Line: 2915
            -- upvalues: u830 (ref), Torso_Soul (copy), u834 (ref), u827 (ref), megaVisible (ref), u833 (ref), GameSpeed (ref), spawnEcho (ref), u828 (ref), u832 (copy)
            if not (u830.Parent and Torso_Soul.Parent) then
                u834:Disconnect();
                u827[u830] = nil;

                return;
            end;

            if u830:GetAttribute("Dead") or not megaVisible(u830, Torso_Soul) then
                u833 = 0;

                return;
            end;

            u833 = u833 + p835 * GameSpeed.Get();

            if u833 >= 2.4 then
                u833 = 0;
                spawnEcho(u830, u828, u832);
            end;
        end);
    end);
end;

local Color3_fromRGB_ret5 = Color3.fromRGB(110, 170, 235);
local Color3_fromRGB_ret6 = Color3.fromRGB(110, 170, 245);
local u836 = {
    L = { "LashL2_Soul", "LashL3_Soul", "LashL4_Soul", "LashLFang_Soul" },
    R = { "LashR2_Soul", "LashR3_Soul", "LashR4_Soul", "LashRFang_Soul" }
};

local function weaverLinkTemplate() -- Line: 2940
    -- upvalues: FX (copy)
    local v837 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("ChainLink");

    return v837;
end;

local function weaverTurn(p838, p839) -- Line: 2944
    local v840 = p838:Cross(p839);
    local v841 = p838:Dot(p839);
    local math_clamp_ret = math.clamp(v841, -1, 1);

    if v840.Magnitude < 0.0001 then
        return math_clamp_ret > 0 and CFrame.new() or CFrame.fromAxisAngle(Vector3.new(0, 1, 0), 3.141592653589793);
    end;

    return CFrame.fromAxisAngle(v840.Unit, (math.acos(math_clamp_ret)));
end;

local function weaverChain(p842, p843) -- Line: 2953
    -- upvalues: FX (copy), chain3dRestOf (copy), chain3dSegment (copy), chain3dLay (copy), Color3_fromRGB_ret6 (copy)
    return {
        Links = {},
        Scale = p842,
        Fast = p843,

        Lay = function(p844, u845, u846) -- Line: 2955, Name: Lay
            -- upvalues: FX (ref), chain3dRestOf (ref), chain3dSegment (ref), chain3dLay (ref), Color3_fromRGB_ret6 (ref)
            local v847 = u846 - u845;
            local v848 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Chain3D");

            if v848 then
                v848 = v848:FindFirstChild("ChainSegment");
            end;

            if v848 and chain3dRestOf() then
                local v849;

                if v847.Magnitude > 0.05 then
                    local Magnitude = v847.Magnitude;
                    local v850 = chain3dRestOf();

                    if v850 then
                        local math_floor_ret = math.floor(Magnitude / v850.Span + 0.5);
                        v849 = math.clamp(math_floor_ret, 1, 10) or 0;
                    else
                        v849 = 0;
                    end;

                    if not v849 then
                        v849 = 0;
                    end;
                else
                    v849 = 0;
                end;

                while true do
                    local v851 = #p844.Links < v849 and chain3dSegment(workspace);

                    if not v851 then
                        break;
                    end;

                    table.insert(p844.Links, v851);
                end;

                local v852 = {};

                for i, v in ipairs(p844.Links) do
                    if i <= v849 then
                        table.insert(v852, v);
                    else
                        v.Transparency = 1;
                    end;
                end;

                if #v852 > 0 then
                    chain3dLay(v852, function(p853) -- Line: 2975
                        -- upvalues: u845 (copy), u846 (copy)
                        return u845:Lerp(u846, p853);
                    end, 1, p844.Fast);
                end;

                return;
            end;

            local Magnitude = v847.Magnitude;
            local v854 = 0.38 * p844.Scale;
            local v855;

            if Magnitude > 0.05 then
                local math_floor_ret = math.floor(Magnitude / v854);
                v855 = math.max(1, math_floor_ret) or 0;
            else
                v855 = 0;
            end;

            local v856 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("ChainLink");

            while #p844.Links < v855 and v856 do
                local v857 = v856:Clone();
                v857.Archivable = false;
                v857.Anchored = true;
                v857.CanCollide = false;
                v857.CanQuery = false;
                v857.CanTouch = false;
                v857.CastShadow = false;
                v857.Size = Vector3.new(0.34, 0.54, 0.08) * p844.Scale;
                v857.Color = Color3_fromRGB_ret6;
                v857.Material = Enum.Material.Neon;
                v857.Transparency = 0;
                v857.Parent = workspace;
                table.insert(p844.Links, v857);
            end;

            if v855 == 0 then
                for _, v in ipairs(p844.Links) do
                    v.Transparency = 1;
                end;

                return;
            end;

            local Unit = v847.Unit;
            local v858 = math.abs(Unit.Y) < 0.95 and Unit:Cross(Vector3.new(0, 1, 0)).Unit or Unit:Cross(Vector3.new(1, 0, 0)).Unit;

            for i, v in ipairs(p844.Links) do
                if i <= v855 then
                    local CFrame_fromMatrix_ret = CFrame.fromMatrix(u845 + Unit * (i - 0.5) * v854, v858, Unit);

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

        Destroy = function(p859) -- Line: 3022, Name: Destroy
            for _, v in ipairs(p859.Links) do
                v:Destroy();
            end;

            p859.Links = {};
        end
    };
end;

local function weaverHook(p860, p861, p862, p863) -- Line: 3031
    -- upvalues: weaverTurn (copy)
    local v864 = p860:FindFirstChild(p862 or "Lash" .. p861 .. "Fang_Soul");
    local v865 = p860:FindFirstChild(p863 or "Lash" .. p861 .. "Fang");

    if not (v864 and v865) then
        return nil;
    end;

    local u866 = v865.CFrame:ToObjectSpace(v864.CFrame);
    local v867 = v865.CFrame:VectorToObjectSpace(v864.Position - v865.Position);
    local u868 = v867.Magnitude > 0.001 and v867.Unit or Vector3.new(1, 0, 0);
    local Archivable = v864.Archivable;
    v864.Archivable = true;
    local u869 = v864:Clone();
    v864.Archivable = Archivable;

    for _, child in ipairs(u869:GetChildren()) do
        child:Destroy();
    end;

    u869.Archivable = false;
    u869.Anchored = true;
    u869.CanCollide = false;
    u869.CanQuery = false;
    u869.CanTouch = false;
    u869.LocalTransparencyModifier = 0;
    u869.Transparency = 0;
    u869.Parent = workspace;

    return {
        Part = u869,

        Place = function(p870, p871, p872) -- Line: 3056, Name: Place
            -- upvalues: weaverTurn (ref), u868 (ref), u869 (copy), u866 (copy)
            if p872.Magnitude < 0.001 then
                return;
            end;

            u869.CFrame = CFrame.new(p871) * weaverTurn(u868, p872.Unit) * u866;
        end
    };
end;

local u873 = { 1, 3, 5 };

local function weaverTendrilHide(p874, p875, p876) -- Line: 3068
    local v877 = p874:FindFirstChild("Tendril" .. p875 .. "C_Soul");

    if v877 then
        v877.LocalTransparencyModifier = p876 and 1 or 0;
    end;
end;

local function weaverHide(p878, p879, p880) -- Line: 3075
    -- upvalues: u836 (copy)
    for _, v in ipairs(u836[p879]) do
        local v881 = p878:FindFirstChild(v);

        if v881 then
            v881.LocalTransparencyModifier = p880 and 1 or 0;
        end;
    end;
end;

function v4.WeaverFangLash(u882, u883, p884, p885) -- Line: 3084
    -- upvalues: GameSpeed (copy), RunService (copy), u836 (copy), weaverChain (copy), weaverHook (copy), holder (copy), burst (copy), Debris (copy)
    local u886;

    if u883 then
        u886 = u883:FindFirstChild("HumanoidRootPart") or u883.PrimaryPart;

        if not u886 then
            if u883 then
                u886 = u883:FindFirstChild("Torso") or u883:FindFirstChild("UpperTorso") or (u883:FindFirstChild("HumanoidRootPart") or u883.PrimaryPart);
            else
                u886 = u883;
            end;
        end;
    else
        u886 = u883;
    end;

    local u887;

    if p884 then
        u887 = p884:FindFirstChild("Torso") or p884:FindFirstChild("UpperTorso") or (p884:FindFirstChild("HumanoidRootPart") or p884.PrimaryPart);
    else
        u887 = p884;
    end;

    local v888 = p885 or p884;

    if v888 then
        v888 = v888:FindFirstChild("Torso") or v888:FindFirstChild("UpperTorso") or (v888:FindFirstChild("HumanoidRootPart") or v888.PrimaryPart);
    end;

    if not (u886 and u887) then
        return;
    end;

    local v889 = v888 or u887;
    local u890 = u883:GetScale() or 2;
    local u891 = nil or GameSpeed.Clock();
    local u892;

    if u883 then
        u892 = u883:FindFirstChild("Animations");
    else
        u892 = u883;
    end;

    if u892 then
        u892 = u892:FindFirstChild("FangLash");
    end;

    if u892 then
        u892 = u892.AnimationId;
    end;

    u883 = u883;
    local u893;

    if u883 then
        u893 = u883:FindFirstChildOfClass("Humanoid");
    else
        u893 = u883;
    end;

    if u893 then
        u893 = u893:FindFirstChildOfClass("Animator");
    end;

    local u894 = {
        Frame = 1,
        Clock = u891
    };

    local function u897() -- Line: 202
        -- upvalues: GameSpeed (ref), u892 (copy), u893 (copy), u894 (copy), u891 (ref)
        local v895 = GameSpeed.Clock();

        if u892 and (u893 and not u894.Track) then
            local v896 = nil;

            for _, v in ipairs(u893:GetPlayingAnimationTracks()) do
                if v.Animation and (v.Animation.AnimationId == u892 and (not v896 or v.TimePosition < v896.TimePosition)) then
                    v896 = v;
                end;
            end;

            u894.Track = v896;
        end;

        local Track = u894.Track;

        if Track and (Track.IsPlaying and Track.Length > 0) then
            u894.Frame = math.max(u894.Frame, 1 + Track.TimePosition * 60);
            u894.Clock = v895;

            return u894.Frame;
        end;

        if not (u892 and (u893 and (not Track and v895 - u891 < 0.75))) then
            return u894.Frame + (v895 - u894.Clock) * 60;
        end;

        u894.Clock = v895;

        return 1;
    end;

    local u898 = {};
    local u899 = nil;
    local u900 = GameSpeed.Clock();
    local u901 = "WeaverFangLash";

    local function v908(p902, p903, p904) -- Line: 232
        -- upvalues: u898 (copy), u899 (ref), RunService (ref), u897 (copy), u901 (copy), GameSpeed (ref), u900 (copy)
        table.insert(u898, {
            Frame = p902,
            Fn = p904 or p903
        });
        table.sort(u898, function(p905, p906) -- Line: 234
            return p905.Frame < p906.Frame;
        end);

        if not u899 then
            u899 = RunService.Heartbeat:Connect(function() -- Line: 236
                -- upvalues: u897 (ref), u898 (ref), u901 (ref), GameSpeed (ref), u900 (ref), u899 (ref)
                local v907 = u897();

                while u898[1] and u898[1].Frame <= v907 do
                    local table_remove_ret = table.remove(u898, 1);
                    task.spawn(function() -- Line: 240
                        -- upvalues: table_remove_ret (copy), u901 (ref)
                        local success, result = pcall(table_remove_ret.Fn);

                        if not success then
                            warn("[GraveUnionFX] " .. u901, result);
                        end;
                    end);
                end;

                if not u898[1] or GameSpeed.Clock() - u900 > 15 then
                    u899:Disconnect();
                end;
            end);
        end;
    end;

    local u909 = {
        {
            Side = "R",
            Spread = 0,
            Target = u887
        },
        {
            Side = "L",
            Target = v889,
            Spread = u887 == v889 and 0.6 or 0
        }
    };
    local u910 = nil;

    local function startOf(p911) -- Line: 3099
        -- upvalues: u883 (copy), u886 (copy)
        local v912 = u883:FindFirstChild("Lash" .. p911.Side .. "2");

        return v912 and v912.Position or u886.Position;
    end;

    local function goalOf(p913) -- Line: 3103
        -- upvalues: u883 (copy), u886 (copy), u890 (copy)
        local Target = p913.Target;

        if not Target.Parent then
            return p913.Last;
        end;

        local v914 = u883:FindFirstChild("Lash" .. p913.Side .. "2");
        local v915 = ((v914 and v914.Position or u886.Position) - Target.Position) * Vector3.new(1, 0, 1);
        local v916 = v915.Magnitude > 0.01 and v915.Unit or Vector3.new(0, 0, 1);
        local Vector3_new_ret = Vector3.new(-v916.Z, 0, v916.X);
        p913.Last = Target.Position + v916 * 0.45 * (u890 / 2) + Vector3_new_ret * p913.Spread * (p913.Side == "L" and 1 or -1);

        return p913.Last;
    end;

    local function lay(p917) -- Line: 3115
        -- upvalues: u909 (copy), u883 (copy), u886 (copy), goalOf (copy)
        for _, v in ipairs(u909) do
            if v.Chain then
                local v918 = u883:FindFirstChild("Lash" .. v.Side .. "2");
                local v919 = v918 and v918.Position or u886.Position;
                local v920 = goalOf(v) or v919;
                local v921 = v919:Lerp(v920, (math.clamp(p917, 0, 1)));
                v.Chain:Lay(v919, v921);

                if v.Hook then
                    v.Hook:Place(v921, v920 - v919);
                end;
            end;
        end;
    end;

    local u922 = {
        Reach = 0
    };
    v908(93, function() -- Line: 3129
        -- upvalues: u882 (copy), u886 (copy)
        u882:PlaySoundOnBeat("WeaverFangLash", u886, 0.11666666666666667);
    end);
    v908(95, function() -- Line: 3132
        -- upvalues: u909 (copy), u883 (copy), u836 (ref), weaverChain (ref), u890 (copy), weaverHook (ref), u910 (ref), RunService (ref), u897 (copy), u922 (copy), lay (copy)
        for _, v in ipairs(u909) do
            local v923 = u883;
            local v924 = v;

            for _, v2 in ipairs(u836[v.Side]) do
                local v925 = v923:FindFirstChild(v2);

                if v925 then
                    v925.LocalTransparencyModifier = 1;
                end;
            end;

            v924.Chain = weaverChain(u890 / 2);
            v924.Hook = weaverHook(u883, v924.Side);
        end;

        u910 = RunService.Heartbeat:Connect(function() -- Line: 3138
            -- upvalues: u897 (ref), u922 (ref), lay (ref)
            local v926 = u897();

            if v926 < 100 then
                u922.Reach = (v926 - 95) / 5;
            elseif v926 < 135 then
                u922.Reach = 1;
            elseif v926 < 150 then
                u922.Reach = 1 - (v926 - 135) / 15;
            else
                u922.Reach = 0;
            end;

            lay(u922.Reach);
        end);
    end);
    v908(100, function() -- Line: 3152
        -- upvalues: u882 (copy), u887 (copy), u909 (copy), holder (ref), burst (ref), Debris (ref), GameSpeed (ref)
        u882:PlaySound("CondemnChains", u887);
        u882:CameraShake(0.45, 0.2);
        local v927 = {};

        for _, v in ipairs(u909) do
            local Target = v.Target;

            if Target.Parent and not v927[Target] then
                v927[Target] = true;
                local v928 = holder("Hit", Target.Position, 1.3);
                burst(v928, {
                    Slash = 1,
                    Burst = 1,
                    Shards = 14,
                    Smoke = 4
                });

                if v928 then
                    Debris:AddItem(v928, GameSpeed.Time(1.6));
                end;
            end;
        end;
    end);
    v908(135, function() -- Line: 3168
        -- upvalues: u882 (copy), u886 (copy)
        u882:PlaySound("ChainRattle", u886);
    end);
    v908(150, function() -- Line: 3171
        -- upvalues: u910 (ref), u909 (copy), u883 (copy), u836 (ref)
        if u910 then
            u910:Disconnect();
        end;

        for _, v in ipairs(u909) do
            if v.Chain then
                v.Chain:Destroy();
            end;

            if v.Hook then
                v.Hook.Part:Destroy();
            end;

            local v929 = u883;

            for _, v2 in ipairs(u836[v.Side]) do
                local v930 = v929:FindFirstChild(v2);

                if v930 then
                    v930.LocalTransparencyModifier = 0;
                end;
            end;
        end;
    end);
    task.delay(GameSpeed.Time(6), function() -- Line: 3185
        -- upvalues: u910 (ref), u909 (copy), u883 (copy), u836 (ref)
        if u910 and u910.Connected then
            u910:Disconnect();

            for _, v in ipairs(u909) do
                if v.Chain then
                    v.Chain:Destroy();
                end;

                if v.Hook and v.Hook.Part.Parent then
                    v.Hook.Part:Destroy();
                end;

                local v931 = u883;

                for _, v2 in ipairs(u836[v.Side]) do
                    local v932 = v931:FindFirstChild(v2);

                    if v932 then
                        v932.LocalTransparencyModifier = 0;
                    end;
                end;
            end;
        end;
    end);
end;

function v4.WeaverHaloReel(u933, u934, p935) -- Line: 3201
    -- upvalues: GameSpeed (copy), weaverChain (copy), RunService (copy), Color3_fromRGB_ret5 (copy), u873 (copy), weaverHook (copy), holder (copy), burst (copy), Debris (copy)
    local u936;

    if u934 then
        u936 = u934:FindFirstChild("Halo");
    else
        u936 = u934;
    end;

    local u937;

    if u934 then
        u937 = u934:FindFirstChild("HumanoidRootPart") or u934.PrimaryPart;

        if not u937 then
            if u934 then
                u937 = u934:FindFirstChild("Torso") or u934:FindFirstChild("UpperTorso") or (u934:FindFirstChild("HumanoidRootPart") or u934.PrimaryPart);
            else
                u937 = u934;
            end;
        end;
    else
        u937 = u934;
    end;

    if not (u936 and u937) then
        return;
    end;

    local u938 = typeof(p935) == "Instance" and { p935 } or p935;
    local u939 = u934:GetScale() or 2;
    local u940 = GameSpeed.Clock();

    local function now() -- Line: 3212
        -- upvalues: GameSpeed (ref), u940 (copy)
        return GameSpeed.Clock() - u940;
    end;

    local u941 = {
        Char = u934,
        Chains = {}
    };
    u933.WeaverWarm = u941;
    task.spawn(function() -- Line: 3217
        -- upvalues: u938 (ref), u937 (copy), u939 (copy), u941 (copy), u933 (copy), weaverChain (ref), RunService (ref)
        local v942 = math.min(#(u938 or {}), 4) * 14;
        local Position = u937.Position;
        local v943 = 0;

        for _, v in ipairs(u938 or {}) do
            local v944;

            if v then
                v944 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;

                if not v944 then
                    if v then
                        v944 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
                    else
                        v944 = v;
                    end;
                end;
            else
                v944 = v;
            end;

            if v944 then
                v943 = math.max(v943, (v944.Position - Position).Magnitude);
            end;
        end;

        local math_max_ret = math.max(v943 * 1.2, 8 * u939);
        task.wait();

        while #u941.Chains < v942 and (u933.WeaverWarm == u941 and u937.Parent) do
            local v945 = weaverChain(u939 / 2, true);
            v945:Lay(Position, Position + Vector3.new(0, 0, math_max_ret));
            v945:Lay(Position, Position);
            table.insert(u941.Chains, v945);
            RunService.Heartbeat:Wait();
        end;
    end);
    task.delay(GameSpeed.Time(2.4), function() -- Line: 3237
        -- upvalues: u933 (copy), u941 (copy)
        if u933.WeaverWarm == u941 then
            u933.WeaverWarm = nil;

            for _, v in ipairs(u941.Chains) do
                v:Destroy();
            end;
        end;
    end);
    local u946 = {};
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret5;
    PointLight.Range = 14 * u939 / 2;
    PointLight.Brightness = 0;
    PointLight.Parent = u936;
    table.insert(u946, PointLight);
    local u947 = {};

    for i = 1, 10 do
        local Part = Instance.new("Part");
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.3, 0.3, 0.3) * u939 / 2;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3.fromRGB(190, 225, 255);
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Transparency = 1;
        Part.Archivable = false;
        Part.Parent = workspace;
        table.insert(u947, Part);
        table.insert(u946, Part);
        local _ = i;
    end;

    local v948 = {};

    for _, v in ipairs(u938 or {}) do
        local v949;

        if v then
            v949 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v949 = v;
        end;

        if v949 then
            table.insert(v948, v949);
        end;
    end;

    local u950 = {};

    if #v948 > 0 then
        for i = 1, math.max(#u873, #v948) do
            local v951 = i - #v948;
            local v952 = {
                Body = v948[(i - 1) % #v948 + 1],
                Tendril = u873[(i - 1) % #u873 + 1],
                Spread = v951 > 0 and ((v951 % 2 == 1 and 1 or -1) * math.ceil(v951 / 2) or 0) or 0
            };
            table.insert(u950, v952);
            local _ = i;
        end;
    end;

    local u953 = {};
    u933:PlaySound("ChainRattle", u937);
    u933:PlaySoundOnBeat("WeaverHaloReel", u937, 1.6);
    local u954 = nil;
    u954 = RunService.Heartbeat:Connect(function() -- Line: 3292
        -- upvalues: GameSpeed (ref), u940 (copy), u939 (copy), PointLight (copy), u947 (copy), u936 (copy), u950 (copy), weaverChain (ref), weaverHook (ref), u934 (copy), u953 (copy), holder (ref), burst (ref), Debris (ref), u954 (ref), u946 (copy)
        local v955 = GameSpeed.Clock() - u940;
        local v956 = v955 * 9;
        local v957 = 1.9 * u939 / 2;
        local v958 = v955 * 60;
        local math_clamp_ret = math.clamp((v958 - 0) / 15, 0, 1);
        local math_clamp_ret2 = math.clamp((v958 - 90) / 20, 0, 1);
        local v959 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
        PointLight.Brightness = 3 * v959;

        for i, v in ipairs(u947) do
            local v960 = v956 + (i - 1) / #u947 * 3.141592653589793 * 2;
            local Position = u936.Position;
            local v961 = math.cos(v960) * v957;
            local v962 = math.sin(v960 * 3) * 0.3 * u939 / 2;
            local v963 = math.sin(v960) * v957;
            v.Position = Position + Vector3.new(v961, v962, v963);
            v.Transparency = 1 - 0.85 * v959;
        end;

        for _, v in ipairs(u950) do
            if v955 >= 0.55 and not v.Chain then
                v.Chain = weaverChain(u939 / 2);
                v.Hook = weaverHook(u934, "R", "Tendril" .. v.Tendril .. "C_Soul", "Tendril" .. v.Tendril .. "C");
                local v964 = u934:FindFirstChild("Tendril" .. v.Tendril .. "C_Soul");

                if v964 then
                    v964.LocalTransparencyModifier = 1;
                end;
            end;

            if v.Chain then
                local v965;

                if v955 < 0.85 then
                    v965 = (v955 - 0.55) / 0.3;
                else
                    v965 = v955 < 1.15 and 1 or 1 - (v955 - 1.15) / 0.45;
                end;

                local math_clamp_ret3 = math.clamp(v965, 0, 1);
                local v966 = u934:FindFirstChild("Tendril" .. v.Tendril .. "C");
                local v967 = v966 and v966.Position or u936.Position;
                local v968;

                if v.Body.Parent then
                    v968 = v.Body.Position or v967;
                else
                    v968 = v967;
                end;

                local v969 = (v968 - v967) * Vector3.new(1, 0, 1);

                if v.Spread ~= 0 and v969.Magnitude > 0.01 then
                    v968 = v968 + Vector3.new(-v969.Z, 0, v969.X).Unit * 0.6 * v.Spread * u939 / 2;
                end;

                local v970 = v967:Lerp(v968, 0.5) + Vector3.new(0, 3 * u939 / 2 * (1 - math_clamp_ret3 * 0.6), 0);
                local v971 = v967 * (1 - math_clamp_ret3) ^ 2 + v970 * 2 * math_clamp_ret3 * (1 - math_clamp_ret3) + v968 * math_clamp_ret3 * math_clamp_ret3;
                v.Chain:Lay(v967, v971);

                if v.Hook then
                    v.Hook:Place(v971, v968 - v967);
                end;
            end;

            if v955 >= 0.85 and not v.Bit then
                v.Bit = true;

                if v.Body.Parent and not u953[v.Body] then
                    u953[v.Body] = true;
                    local v972 = holder("Hit", v.Body.Position, 1.1);
                    burst(v972, {
                        Burst = 1,
                        Shards = 10,
                        Smoke = 3
                    });
                    local Position = v.Body.Position;
                    local v973 = { u934 };
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret.FilterDescendantsInstances = v973;
                    local v974 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
                    local v975 = v974 and v974.Position or Position - Vector3.new(0, 3, 0);

                    if v975 then
                        v975 = holder("Ground", v975 + Vector3.new(0, 0.15, 0), 0.9);
                    end;

                    burst(v975, {
                        Ring = 1,
                        Sparks = 8
                    });

                    for _, v2 in ipairs({ v972, v975 }) do
                        if v2 then
                            Debris:AddItem(v2, GameSpeed.Time(1.6));
                        end;
                    end;
                end;
            end;
        end;

        if v955 > 1.65 then
            u954:Disconnect();

            for _, v in ipairs(u950) do
                if v.Chain then
                    v.Chain:Destroy();
                end;

                if v.Hook then
                    v.Hook.Part:Destroy();
                end;

                local v976 = u934:FindFirstChild("Tendril" .. v.Tendril .. "C_Soul");

                if v976 then
                    v976.LocalTransparencyModifier = 0;
                end;
            end;

            for _, v in ipairs(u946) do
                v:Destroy();
            end;
        end;
    end);
    task.delay(GameSpeed.Time(0.85), function() -- Line: 3367
        -- upvalues: u933 (copy), u937 (copy)
        u933:PlaySound("CondemnChains", u937);
    end);
end;

local u977 = { {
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

function v4.WeaverHaloRend(u978, u979, p980, p981) -- Line: 3387
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret5 (copy), u977 (copy), weaverHide (copy), RunService (copy), weaverChain (copy), weaverHook (copy), u836 (copy), holder (copy), burst (copy), Debris (copy)
    local u982;

    if u979 then
        u982 = u979:FindFirstChild("Halo");
    else
        u982 = u979;
    end;

    local u983;

    if u979 then
        u983 = u979:FindFirstChild("HumanoidRootPart") or u979.PrimaryPart;

        if not u983 then
            if u979 then
                u983 = u979:FindFirstChild("Torso") or u979:FindFirstChild("UpperTorso") or (u979:FindFirstChild("HumanoidRootPart") or u979.PrimaryPart);
            else
                u983 = u979;
            end;
        end;
    else
        u983 = u979;
    end;

    if not (u982 and u983) then
        return;
    end;

    local v984 = typeof(p980) == "Instance" and { p980 } or p980;
    local v985 = {};

    for i, v in ipairs(v984 or {}) do
        local v986;

        if v then
            v986 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v986 = v;
        end;

        if v986 then
            local v987 = {
                Body = v986
            };
            local v988 = p981 and (tonumber(p981[i]) or 3) or 3;
            v987.Count = math.max(1, v988);
            table.insert(v985, v987);
        end;
    end;

    if #v985 == 0 then
        return;
    end;

    local u989 = u979:GetScale() or 2;
    local u990 = GameSpeed.Clock();
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret5;
    PointLight.Range = 16 * u989 / 2;
    PointLight.Brightness = 0;
    PointLight.Parent = u982;
    local u991 = 0;
    local u992 = {};

    for i, v in ipairs(v985) do
        u991 = math.max(u991, v.Count);
        local v993 = v;
        local v994 = i;

        for i2 = 1, v.Count do
            local v995 = i2;

            for i3, v2 in ipairs(u977) do
                local v996 = {
                    Source = v2,
                    Body = v993.Body
                };
                local v997;

                if v994 == 1 then
                    v997 = i3 == 1;
                else
                    v997 = false;
                end;

                v996.Sound = v997;
                v996.Lead = i3 == #u977;
                v996.Burst = v995;
                v996.Final = v995 == v993.Count;
                v996.Start = (v995 - 1) * 0.32 + (i3 - 1) * 0.025;
                v996.Rise = ((i3 * 3 + v995) % 5 - 2) * 0.3;
                v996.Odd = i3 % 2 == 1;
                v996.Spread = ((i3 * 2 + v995) % 5 - 2) * 0.26;
                table.insert(u992, v996);
            end;
        end;
    end;

    local u998 = {};
    local WeaverWarm = u978.WeaverWarm;
    u978.WeaverWarm = nil;
    local u999 = WeaverWarm and WeaverWarm.Char == u979 and (WeaverWarm.Chains or {}) or {};

    local function hide(p1000, p1001) -- Line: 3439
        -- upvalues: u979 (copy), weaverHide (ref)
        if p1000.Tendril then
            local v1002 = u979:FindFirstChild("Tendril" .. p1000.Tendril .. "C_Soul");

            if v1002 then
                v1002.LocalTransparencyModifier = p1001 and 1 or 0;
            end;
        else
            weaverHide(u979, p1000.Side, p1001);
        end;
    end;

    local function origin(p1003) -- Line: 3446
        -- upvalues: u979 (copy), u982 (copy)
        local v1004 = p1003.Tendril and u979:FindFirstChild("Tendril" .. p1003.Tendril .. "C") or u979:FindFirstChild("Lash" .. (p1003.Side or "R") .. "2");

        return v1004 and v1004.Position or u982.Position;
    end;

    u978:PlaySound("ChainRattle", u983);
    local u1005 = nil;
    u1005 = RunService.Heartbeat:Connect(function() -- Line: 3452
        -- upvalues: GameSpeed (ref), u990 (copy), PointLight (copy), u991 (ref), u992 (copy), u999 (copy), weaverChain (ref), u989 (copy), weaverHook (ref), u979 (copy), u998 (copy), u836 (ref), u982 (copy), holder (ref), burst (ref), Debris (ref), u978 (copy), u1005 (ref), RunService (ref)
        local v1006 = GameSpeed.Clock() - u990;
        local v1007 = v1006 * 60;
        local v1008 = ((u991 - 1) * 0.32 + 0.3) * 60;
        local math_clamp_ret = math.clamp((v1007 - 0) / 6, 0, 1);
        local math_clamp_ret2 = math.clamp((v1007 - v1008) / (((u991 - 1) * 0.32 + 0.75) * 60 - v1008), 0, 1);
        PointLight.Brightness = 3.5 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret) * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)));
        local v1009 = false;

        for _, v in ipairs(u992) do
            local v1010 = v1006 - v.Start;
            local Source = v.Source;

            if v1010 < 0 then
                v1009 = true;
            elseif v1010 <= 0.44 then
                v1009 = true;
                local v1011;

                if v.Chain then
                    v1011 = v;
                else
                    v.Chain = table.remove(u999) or weaverChain(u989 / 2, true);

                    if Source.Tendril then
                        v.Hook = weaverHook(u979, "R", "Tendril" .. Source.Tendril .. "C_Soul", "Tendril" .. Source.Tendril .. "C");
                    else
                        v.Hook = weaverHook(u979, Source.Side);
                    end;

                    u998[Source.Key] = (u998[Source.Key] or 0) + 1;

                    if Source.Tendril then
                        local v1012 = u979:FindFirstChild("Tendril" .. Source.Tendril .. "C_Soul");

                        if v1012 then
                            v1012.LocalTransparencyModifier = 1;
                            v1011 = v;
                        else
                            v1011 = v;
                        end;
                    else
                        local v1013 = u979;
                        v1011 = v;

                        for _, v2 in ipairs(u836[Source.Side]) do
                            local v1014 = v1013:FindFirstChild(v2);

                            if v1014 then
                                v1014.LocalTransparencyModifier = 1;
                            end;
                        end;
                    end;
                end;

                local v1015;

                if v1010 < 0.18 then
                    local math_clamp_ret3 = math.clamp(v1010 / 0.18, 0, 1);
                    v1015 = math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
                elseif v1010 < 0.24 then
                    v1015 = 1;
                else
                    local math_clamp_ret3 = math.clamp((v1010 - 0.18 - 0.06) / 0.2, 0, 1);
                    v1015 = 1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
                end;

                local v1016 = Source.Tendril and u979:FindFirstChild("Tendril" .. Source.Tendril .. "C") or u979:FindFirstChild("Lash" .. (Source.Side or "R") .. "2");
                local v1017 = v1016 and v1016.Position or u982.Position;
                local v1018;

                if v1011.Body.Parent then
                    v1018 = v1011.Body.Position or v1017;
                else
                    v1018 = v1017;
                end;

                local v1019 = v1018 + Vector3.new(0, v1011.Rise * u989 / 2, 0);
                local v1020 = (v1019 - v1017) * Vector3.new(1, 0, 1);

                if v1020.Magnitude > 0.01 then
                    v1019 = v1019 + Vector3.new(-v1020.Z, 0, v1020.X).Unit * v1011.Spread * u989 / 2;
                end;

                local v1021 = Source.Tendril and 1.6 or 0.6;
                local v1022 = v1017:Lerp(v1019, 0.5) + Vector3.new(0, v1021 * u989 / 2 * (1 - v1015 * 0.7), 0);
                local v1023 = v1017 * (1 - v1015) ^ 2 + v1022 * 2 * v1015 * (1 - v1015) + v1019 * v1015 * v1015;
                v1011.Chain:Lay(v1017, v1023);

                if v1011.Hook then
                    v1011.Hook:Place(v1023, v1019 - v1017);
                end;

                if v1010 >= 0.18 and not v1011.Bit then
                    v1011.Bit = true;

                    if v1011.Body.Parent then
                        local v1024;

                        if v1011.Odd or v1011.Lead then
                            v1024 = holder("Hit", v1019, 0.5) or nil;
                        else
                            v1024 = nil;
                        end;

                        burst(v1024, {
                            Slash = 1,
                            Burst = 1,
                            Shards = 4
                        });
                        local v1025 = holder("Echo", v1019, 0.4);
                        burst(v1025, {
                            Flare = 1
                        });

                        for _, v2 in ipairs({ v1024, v1025 }) do
                            if v2 then
                                Debris:AddItem(v2, GameSpeed.Time(1.2));
                            end;
                        end;

                        if v1011.Sound then
                            u978:PlaySound("ChainSnap", v1011.Body);
                        end;

                        if v1011.Lead then
                            local v1026 = 0.45 + 0.12 * (v1011.Burst - 1) + (v1011.Final and 0.2 or 0);
                            local v1027 = holder("Bolt", v1011.Body.Position, v1026);
                            burst(v1027, {
                                Flash = 1,
                                Shock = 1,
                                Shards = v1011.Final and 10 or 5
                            });
                            local Position = v1011.Body.Position;
                            local v1028 = { u979 };
                            local RaycastParams_new_ret = RaycastParams.new();
                            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                            RaycastParams_new_ret.FilterDescendantsInstances = v1028;
                            local v1029 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);
                            local v1030 = v1029 and v1029.Position or Position - Vector3.new(0, 3, 0);

                            if v1030 then
                                v1030 = holder("Ground", v1030 + Vector3.new(0, 0.15, 0), v1026 * 1.4);
                            end;

                            burst(v1030, {
                                Ring = 1,
                                Sparks = v1011.Final and 10 or 5
                            });

                            for _, v2 in ipairs({ v1027, v1030 }) do
                                if v2 then
                                    Debris:AddItem(v2, GameSpeed.Time(1.6));
                                end;
                            end;

                            if v1011.Sound then
                                u978:CameraShake(0.12 + 0.06 * v1011.Burst, 0.12);
                            end;
                        end;
                    end;
                end;
            elseif v.Chain then
                local v1031 = Source.Tendril and u979:FindFirstChild("Tendril" .. Source.Tendril .. "C") or u979:FindFirstChild("Lash" .. (Source.Side or "R") .. "2");
                local v1032 = v1031 and v1031.Position or u982.Position;
                v.Chain:Lay(v1032, v1032);
                table.insert(u999, v.Chain);
                v.Chain = nil;

                if v.Hook then
                    v.Hook.Part:Destroy();
                    v.Hook = nil;
                end;

                local v1033 = u998;
                local Key = Source.Key;
                v1033[Key] = v1033[Key] - 1;

                if u998[Source.Key] <= 0 then
                    if Source.Tendril then
                        local v1034 = u979:FindFirstChild("Tendril" .. Source.Tendril .. "C_Soul");

                        if v1034 then
                            v1034.LocalTransparencyModifier = 0;
                        end;
                    else
                        local v1035 = u979;

                        for _, v2 in ipairs(u836[Source.Side]) do
                            local v1036 = v1035:FindFirstChild(v2);

                            if v1036 then
                                v1036.LocalTransparencyModifier = 0;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if not v1009 and v1006 > 0.44 then
            u1005:Disconnect();
            PointLight:Destroy();
            task.spawn(function() -- Line: 3549
                -- upvalues: u999 (ref), RunService (ref)
                task.wait(0.3);

                while #u999 > 0 do
                    local table_remove_ret = table.remove(u999);

                    if table_remove_ret then
                        table_remove_ret:Destroy();
                    end;

                    local table_remove_ret2 = table.remove(u999);

                    if table_remove_ret2 then
                        table_remove_ret2:Destroy();
                    end;

                    RunService.Heartbeat:Wait();
                end;
            end);
        end;
    end);
    task.delay(GameSpeed.Time((u991 - 1) * 0.32 + 0.18 + 0.28), function() -- Line: 3563
        -- upvalues: u978 (copy), u983 (copy)
        u978:PlaySound("CondemnChains", u983);
    end);
end;

return v4;
-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local u1 = { 1, 0.72, 0.5 };
local u2 = { 1, 0.7, 0.5 };
local u3 = { 70, 46, 32 };
local u4 = { 26, 16, 10 };
local u5 = { 34, 22, 14 };

local function sound(p6) -- Line: 15
    -- upvalues: FX (copy)
    local Sounds = FX:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild(p6);
    end;

    return Sounds;
end;

local u7 = {};
local u8 = setmetatable({}, {
    __mode = "k"
});
local u9 = setmetatable({}, {
    __mode = "k"
});

local function kit(p10) -- Line: 24
    -- upvalues: FX (copy)
    local Knell = FX:FindFirstChild("Knell");

    if Knell then
        Knell = Knell:FindFirstChild(p10);
    end;

    return Knell;
end;

local function animate(u11, u12) -- Line: 29
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u13 = GameSpeed.Clock();
    local u14 = u13;
    local u15 = nil;
    u15 = RunService.Heartbeat:Connect(function() -- Line: 33
        -- upvalues: GameSpeed (ref), u11 (copy), u13 (copy), u14 (ref), u15 (ref), u12 (copy)
        local v16 = GameSpeed.Clock();
        local v17 = u11(v16 - u13, v16 - u14);
        u14 = v16;

        if v17 == false then
            u15:Disconnect();

            if u12 then
                u12();
            end;
        end;
    end);

    return u15;
end;

local function smooth(p18, p19, p20) -- Line: 45
    local math_clamp_ret = math.clamp((p20 - p18) / (p19 - p18), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function bellOf(p21) -- Line: 50
    if p21 then
        p21 = p21:FindFirstChild("Bell");
    end;

    return p21;
end;

local function mouthOffset(p22) -- Line: 54
    return CFrame.new(0, -p22.Size.Y * 0.42, 0) * CFrame.Angles(3.141592653589793, 0, 0);
end;

local function rootOf(p23) -- Line: 58
    if p23 then
        p23 = p23:FindFirstChild("HumanoidRootPart") or p23.PrimaryPart;
    end;

    return p23;
end;

local function bodyOf(p24) -- Line: 62
    if p24 then
        local v25 = p24:FindFirstChild("Torso") or p24:FindFirstChild("UpperTorso");

        if v25 then
            p24 = v25;
        elseif p24 then
            p24 = p24:FindFirstChild("HumanoidRootPart") or p24.PrimaryPart;
        end;
    end;

    return p24;
end;

local function groundUnder(p26) -- Line: 66
    local v27;

    if p26 then
        v27 = p26:FindFirstChild("HumanoidRootPart") or p26.PrimaryPart;
    else
        v27 = p26;
    end;

    if not v27 then
        return nil;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v28 = { p26 };
    local IgnoreFolder = workspace:FindFirstChild("IgnoreFolder");

    if IgnoreFolder then
        table.insert(v28, IgnoreFolder);
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v28;
    local v29 = workspace:Raycast(v27.Position, Vector3.new(0, -40, 0), RaycastParams_new_ret);

    return v29 and v29.Position or v27.Position - Vector3.new(0, 3, 0);
end;

local function mistOf(p30) -- Line: 79
    if p30 then
        p30 = p30:FindFirstChild("KnellMist", true);
    end;

    return p30;
end;

local function setMist(p31, p32) -- Line: 84
    if p31 then
        p31 = p31:FindFirstChild("KnellMist", true);
    end;

    if not p31 then
        return;
    end;

    for _, child in ipairs(p31:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            local v33 = child:GetAttribute("IdleRate") or 0;
            child.Rate = v33 + ((child:GetAttribute("ChargeRate") or 0) - v33) * p32;
        end;
    end;
end;

local function fadeLight(p34, p35) -- Line: 95
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if p34 then
        TweenService:Create(p34, GameSpeed.TweenInfo(p35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = 0
        }):Play();
    end;
end;

local function stopCharge(p36, p37) -- Line: 101
    -- upvalues: u8 (copy), fadeLight (copy), setMist (copy)
    local v38 = u8[p36];

    if not v38 then
        return;
    end;

    u8[p36] = nil;
    v38.connection:Disconnect();

    if v38.hold then
        v38.hold:Destroy();
    end;

    local att = v38.att;

    for _, child in ipairs(att:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Rate = 0;
        end;
    end;

    fadeLight(att:FindFirstChild("Light"), p37 and 0.15 or 0.6);
    setMist(p36, 0);
    game.Debris:AddItem(att, 1.5);
end;

function u7.KnellGather(u39, u40) -- Line: 118
    -- upvalues: FX (copy), stopCharge (copy), u8 (copy), GameSpeed (copy), setMist (copy), RunService (copy)
    local u41;

    if u40 then
        u41 = u40:FindFirstChild("Bell");
    else
        u41 = u40;
    end;

    local Knell = FX:FindFirstChild("Knell");

    if Knell then
        Knell = Knell:FindFirstChild("Charge");
    end;

    if not (u41 and Knell) then
        return;
    end;

    stopCharge(u40, true);
    local v42 = Knell:Clone();
    v42.CFrame = CFrame.new(0, -u41.Size.Y * 0.42, 0) * CFrame.Angles(3.141592653589793, 0, 0);
    v42.Parent = u41;
    local Glow = v42.Glow;
    local Core = v42.Core;
    local Motes = v42.Motes;
    local Light = v42.Light;

    for _, child in ipairs(v42:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Enabled = true;
            child.Rate = 0;
        end;
    end;

    local u43 = {
        att = v42
    };
    u8[u40] = u43;
    local Sounds = FX:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("KnellGather");
    end;

    u39:PlayOnBeat(Sounds, u41, 1.8);
    local Sounds2 = FX:FindFirstChild("Sounds");

    if Sounds2 then
        Sounds2 = Sounds2:FindFirstChild("KnellHold");
    end;

    if Sounds2 then
        GameSpeed.Delay(1.8, function() -- Line: 135
            -- upvalues: u8 (ref), u40 (copy), u43 (copy), u41 (copy), u39 (copy), Sounds2 (copy)
            if u8[u40] ~= u43 or not u41.Parent then
                return;
            end;

            local v44 = u39:PrepareSound(Sounds2, u41);
            v44.Looped = true;
            v44:Play();
            u43.hold = v44;
        end);
    end;

    local function u47(p45) -- Line: 143
        -- upvalues: u40 (copy), u41 (copy), stopCharge (ref), Glow (copy), Core (copy), Motes (copy), Light (copy), setMist (ref)
        if not (u40.Parent and u41.Parent) then
            stopCharge(u40, true);

            return false;
        end;

        local v46;

        if p45 < 1.8 then
            local math_clamp_ret = math.clamp((p45 - 0.6) / 1.2000000000000002, 0, 1);
            v46 = 0.12 + 0.73 * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
        else
            v46 = math.sin(p45 * 3.141592653589793 * 6) * 0.15 + 0.85;
        end;

        Glow.Rate = 26 * v46;
        Core.Rate = v46 > 0.4 and (14 * v46 or 0) or 0;
        Motes.Rate = math.max(0, v46 - 0.35) * 46;
        Light.Brightness = 1.6 * v46;
        setMist(u40, v46);
    end;

    local u48 = GameSpeed.Clock();
    local u49 = u48;
    local u50 = nil;
    local u51 = nil;
    u50 = RunService.Heartbeat:Connect(function() -- Line: 33
        -- upvalues: GameSpeed (ref), u47 (copy), u48 (copy), u49 (ref), u50 (ref), u51 (copy)
        local v52 = GameSpeed.Clock();
        local v53 = u47(v52 - u48, v52 - u49);
        u49 = v52;

        if v53 == false then
            u50:Disconnect();

            if u51 then
                u51();
            end;
        end;
    end);
    u43.connection = u50;
end;

local function hitAt(p54, p55, p56) -- Line: 162
    -- upvalues: FX (copy)
    if p55 then
        local v57 = p55:FindFirstChild("Torso") or p55:FindFirstChild("UpperTorso");

        if v57 then
            p55 = v57;
        elseif p55 then
            p55 = p55:FindFirstChild("HumanoidRootPart") or p55.PrimaryPart;
        end;
    end;

    local Knell = FX:FindFirstChild("Knell");

    if Knell then
        Knell = Knell:FindFirstChild("Hit");
    end;

    if not (p55 and Knell) then
        return;
    end;

    local v58 = Knell:Clone();
    v58.WorldCFrame = CFrame.new(p55.Position);
    v58.Parent = workspace.Terrain;

    for _, child in ipairs(v58:GetChildren()) do
        if child:IsA("ParticleEmitter") and child:GetAttribute("EmitCount") then
            local v59 = child:GetAttribute("EmitCount") * p56;
            local math_round_ret = math.round(v59);
            child:Emit((math.max(1, math_round_ret)));
        end;
    end;

    game.Debris:AddItem(v58, v58:GetAttribute("Lifetime") or 1.5);
end;

local function rollRing(p60, u61, u62, u63) -- Line: 177
    -- upvalues: FX (copy), u2 (copy), u1 (copy), u3 (copy), u4 (copy), u5 (copy), Random_new_ret (copy), GameSpeed (copy), RunService (copy)
    local Knell = FX:FindFirstChild("Knell");

    if Knell then
        Knell = Knell:FindFirstChild("Tide");
    end;

    local Knell2 = FX:FindFirstChild("Knell");

    if Knell2 then
        Knell2 = Knell2:FindFirstChild("Wall");
    end;

    if not (Knell and Knell2) then
        return;
    end;

    local u64 = Knell:Clone();
    u64.WorldCFrame = CFrame.new(u61 + Vector3.new(0, 0.08 + p60 * 0.02, 0));
    u64.Parent = workspace.Terrain;
    local Ring = u64.Ring;
    local u65 = Knell2:Clone();
    u65.Parent = workspace.Terrain;
    local v66 = u2[p60];

    for _, child in ipairs(u65:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            local v67 = child;
            local v68 = {};

            for _, v in ipairs(child.Size.Keypoints) do
                table.insert(v68, NumberSequenceKeypoint.new(v.Time, v.Value * (0.45 + 0.55 * v66)));
            end;

            v67.Size = NumberSequence.new(v68);
            v67.Speed = NumberRange.new(v67.Speed.Min * v66, v67.Speed.Max * v66);
        end;
    end;

    local u69 = u1[p60];
    local u70 = {
        Smoke = 0,
        Glow = 0,
        Embers = 0,
        Dust = 0
    };
    local u71 = {
        Smoke = u3[p60],
        Glow = u4[p60],
        Embers = u5[p60],
        Dust = p60 == 1 and 24 or 0
    };
    Ring:Emit(1);

    local function u85(p72, p73) -- Line: 201
        -- upvalues: u62 (copy), u69 (copy), Ring (copy), u63 (copy), u71 (copy), u70 (copy), u65 (copy), Random_new_ret (ref), u61 (copy), u64 (copy)
        local v74 = p72 / 0.75;
        local v75 = 2 + (u62 - 2) * (1 - (1 - math.min(v74, 1)) ^ 1.4);
        local math_clamp_ret = math.clamp((v74 - 0.72) / 0.28, 0, 1);
        local v76 = (1 - math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) * u69;
        Ring.Size = NumberSequence.new(2 * v75 / 0.86);
        Ring.Transparency = NumberSequence.new(1 - v76);

        if u63 then
            u63(v75);
        end;

        if v74 < 1 then
            for i, v in pairs(u71) do
                local v77 = u70;
                v77[i] = v77[i] + v * p73 * v76 / u69;
                local v78 = u65[i];
                local v79 = i;

                while u70[v79] >= 1 do
                    local v80 = u70;
                    v80[v79] = v80[v79] - 1;
                    local v81 = Random_new_ret:NextNumber(0, 6.283185307179586);
                    local v82 = v75 - Random_new_ret:NextNumber(0, 0.9);
                    local CFrame_new = CFrame.new;
                    local v83 = math.cos(v81) * v82;
                    local v84 = math.sin(v81) * v82;
                    u65.WorldCFrame = CFrame_new(u61 + Vector3.new(v83, 0.2, v84));
                    v78:Emit(1);
                end;
            end;
        end;

        if v74 >= 1.05 then
            u64:Destroy();
            game.Debris:AddItem(u65, 1.2);

            return false;
        end;
    end;

    local u86 = GameSpeed.Clock();
    local u87 = u86;
    local u88 = nil;
    local u89 = nil;
    u88 = RunService.Heartbeat:Connect(function() -- Line: 33
        -- upvalues: GameSpeed (ref), u85 (copy), u86 (copy), u87 (ref), u88 (ref), u89 (copy)
        local v90 = GameSpeed.Clock();
        local v91 = u85(v90 - u86, v90 - u87);
        u87 = v90;

        if v91 == false then
            u88:Disconnect();

            if u89 then
                u89();
            end;
        end;
    end);
end;

function u7.KnellRing(u92, p93, p94) -- Line: 229
    -- upvalues: stopCharge (copy), FX (copy), fadeLight (copy), groundUnder (copy), GameSpeed (copy), rollRing (copy), hitAt (copy)
    local v95;

    if p93 then
        v95 = p93:FindFirstChild("Bell");
    else
        v95 = p93;
    end;

    stopCharge(p93, false);
    local Sounds = FX:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("KnellGreatKnell");
    end;

    local v96;

    if v95 then
        v96 = v95;
    elseif p93 then
        v96 = p93:FindFirstChild("HumanoidRootPart") or p93.PrimaryPart;
    else
        v96 = p93;
    end;

    u92:PlayOnBeat(Sounds, v96, 0);
    local Sounds2 = FX:FindFirstChild("Sounds");

    if Sounds2 then
        Sounds2 = Sounds2:FindFirstChild("KnellWave");
    end;

    local v97;

    if p93 then
        v97 = p93:FindFirstChild("HumanoidRootPart") or p93.PrimaryPart;
    else
        v97 = p93;
    end;

    u92:PlayOnBeat(Sounds2, v97, 0.44999999999999996);

    if v95 then
        local Knell = FX:FindFirstChild("Knell");

        if Knell then
            Knell = Knell:FindFirstChild("Flash");
        end;

        if Knell then
            local Knell2 = FX:FindFirstChild("Knell");

            if Knell2 then
                Knell2 = Knell2:FindFirstChild("Flash");
            end;

            fadeLight(u92:SpawnEffect(Knell2, v95, CFrame.new(0, -v95.Size.Y * 0.42, 0) * CFrame.Angles(3.141592653589793, 0, 0)):FindFirstChild("Light"), 0.5);
        end;
    end;

    if u92.CameraShake then
        u92:CameraShake(0.55, 0.45);
    end;

    local u98 = groundUnder(p93);

    if not u98 then
        return;
    end;

    local u99 = p94 or {};
    local v100 = 12;

    for _, v in ipairs(u99) do
        local v101;

        if v then
            v101 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;
        else
            v101 = v;
        end;

        if v101 then
            local Magnitude = Vector3.new(v101.Position.X - u98.X, 0, v101.Position.Z - u98.Z).Magnitude;
            v100 = math.max(v100, Magnitude);
        end;
    end;

    local u102 = v100 + 4;
    local u103 = {};

    for i = 1, 3 do
        GameSpeed.Delay((i - 1) * 0.11, function() -- Line: 253
            -- upvalues: rollRing (ref), i (copy), u98 (copy), u102 (copy), u99 (ref), u103 (copy), hitAt (ref), u92 (copy)
            rollRing(i, u98, u102, i == 1 and (function(p104) -- Line: 254
                -- upvalues: u99 (ref), u103 (ref), u98 (ref), hitAt (ref), u92 (ref)
                for _, v in ipairs(u99) do
                    local v105;

                    if v then
                        v105 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;
                    else
                        v105 = v;
                    end;

                    if v105 and (not u103[v] and Vector3.new(v105.Position.X - u98.X, 0, v105.Position.Z - u98.Z).Magnitude <= p104) then
                        u103[v] = true;
                        hitAt(u92, v, 1);
                    end;
                end;
            end or nil) or nil);
        end);
        local _ = i;
    end;
end;

function u7.KnellMuffle(p106, p107) -- Line: 270
    -- upvalues: stopCharge (copy), FX (copy)
    local v108;

    if p107 then
        v108 = p107:FindFirstChild("Bell");
    else
        v108 = p107;
    end;

    stopCharge(p107, true);
    local Sounds = FX:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("KnellMuffle");
    end;

    if v108 then
        p107 = v108;
    elseif p107 then
        p107 = p107:FindFirstChild("HumanoidRootPart") or p107.PrimaryPart;
    end;

    p106:PlayOnBeat(Sounds, p107, 0);

    if v108 then
        local Knell = FX:FindFirstChild("Knell");

        if Knell then
            Knell = Knell:FindFirstChild("Muffle");
        end;

        if Knell then
            local Knell2 = FX:FindFirstChild("Knell");

            if Knell2 then
                Knell2 = Knell2:FindFirstChild("Muffle");
            end;

            p106:SpawnEffect(Knell2, v108, CFrame.new(0, -v108.Size.Y * 0.42, 0) * CFrame.Angles(3.141592653589793, 0, 0));
        end;
    end;
end;

function u7.KnellResonate(u109, u110, p111) -- Line: 279
    -- upvalues: u9 (copy), FX (copy), RunService (copy), u7 (copy)
    local v112 = u9[u110];

    if not p111 then
        if v112 then
            u9[u110] = nil;
            v112.connection:Disconnect();

            for _, v in ipairs({ v112.holder.ArcR, v112.holder.ArcL }) do
                v.Arc.Enabled = false;
            end;

            game.Debris:AddItem(v112.holder, 1);
        end;

        return;
    end;

    if v112 or not u110 then
        return;
    end;

    local Knell = FX:FindFirstChild("Knell");

    if Knell then
        Knell = Knell:FindFirstChild("Resonate");
    end;

    local Head = u110:FindFirstChild("Head");

    if not (Knell and Head) then
        return;
    end;

    local v113 = Knell:Clone();
    v113.Parent = workspace.Terrain;
    local ArcR = v113.ArcR;
    local ArcL = v113.ArcL;

    for _, v in ipairs({ ArcR, ArcL }) do
        v.Arc.Enabled = true;
    end;

    local v114 = {
        holder = v113
    };
    u9[u110] = v114;
    local Sounds = FX:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("KnellResonate");
    end;

    u109:PlayOnBeat(Sounds, Head, 0);
    v114.connection = RunService.Heartbeat:Connect(function() -- Line: 293
        -- upvalues: Head (copy), u7 (ref), u109 (copy), u110 (copy), ArcR (copy), ArcL (copy)
        if not Head.Parent then
            u7.KnellResonate(u109, u110, false);

            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local RightVector = workspace_CurrentCamera.CFrame.RightVector;
        local UpVector = workspace_CurrentCamera.CFrame.UpVector;
        local v115 = Head.Position + UpVector * 0.1;
        ArcR.WorldCFrame = CFrame.fromMatrix(v115 + RightVector * 0.85, RightVector, UpVector);
        ArcL.WorldCFrame = CFrame.fromMatrix(v115 - RightVector * 0.85, -RightVector, UpVector);
    end);
end;

function u7.KnellToll(p116, p117, p118) -- Line: 312
    -- upvalues: FX (copy), fadeLight (copy), hitAt (copy), u9 (copy)
    local v119;

    if p117 then
        v119 = p117:FindFirstChild("Bell");
    else
        v119 = p117;
    end;

    local Sounds = FX:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("KnellToll");
    end;

    if v119 then
        p117 = v119;
    elseif p117 then
        p117 = p117:FindFirstChild("HumanoidRootPart") or p117.PrimaryPart;
    end;

    p116:PlayOnBeat(Sounds, p117, 0);

    if v119 then
        local Knell = FX:FindFirstChild("Knell");

        if Knell then
            Knell = Knell:FindFirstChild("Toll");
        end;

        if Knell then
            local Knell2 = FX:FindFirstChild("Knell");

            if Knell2 then
                Knell2 = Knell2:FindFirstChild("Toll");
            end;

            fadeLight(p116:SpawnEffect(Knell2, v119, CFrame.new(0, -v119.Size.Y * 0.42, 0) * CFrame.Angles(3.141592653589793, 0, 0)):FindFirstChild("Light"), 0.4);
        end;
    end;

    for _, v in ipairs(p118 or {}) do
        hitAt(p116, v, 0.45);
        local v120 = u9[v];

        if v120 then
            v120.holder.ArcR.Arc:Emit(2);
            v120.holder.ArcL.Arc:Emit(2);
        end;
    end;
end;

local function frontGround(p121, p122) -- Line: 329
    -- upvalues: groundUnder (copy)
    local v123;

    if p121 then
        v123 = p121:FindFirstChild("HumanoidRootPart") or p121.PrimaryPart;
    else
        v123 = p121;
    end;

    local v124 = groundUnder(p121);

    if not (v123 and v124) then
        return nil;
    end;

    local v125 = v123.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v126 = v125.Magnitude > 0.01 and v125.Unit or Vector3.new(0, 0, -1);

    return Vector3.new(v123.Position.X, v124.Y, v123.Position.Z) + v126 * p122;
end;

function u7.KnellSlam(p127, p128) -- Line: 338
    -- upvalues: frontGround (copy), FX (copy)
    local v129 = frontGround(p128, 5.5);
    local Knell = FX:FindFirstChild("Knell");

    if Knell then
        Knell = Knell:FindFirstChild("Slam");
    end;

    local Sounds = FX:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("KnellSlam");
    end;

    if p128 then
        p128 = p128:FindFirstChild("HumanoidRootPart") or p128.PrimaryPart;
    end;

    p127:PlayOnBeat(Sounds, p128, 0);

    if not (v129 and Knell) then
        return;
    end;

    local v130 = Knell:Clone();
    v130.WorldCFrame = CFrame.new(v129 + Vector3.new(0, 0.1, 0));
    v130.Parent = workspace.Terrain;
    p127:TriggerEmitters(v130);
    game.Debris:AddItem(v130, v130:GetAttribute("Lifetime") or 2);

    if p127.CameraShake then
        p127:CameraShake(0.45, 0.35);
    end;
end;

function u7.KnellCrack(p131, p132) -- Line: 351
    -- upvalues: FX (copy)
    local v133;

    if p132 then
        v133 = p132:FindFirstChild("Belfry");
    else
        v133 = p132;
    end;

    local Knell = FX:FindFirstChild("Knell");

    if Knell then
        Knell = Knell:FindFirstChild("Crack");
    end;

    local Sounds = FX:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("KnellCrack");
    end;

    if v133 then
        p132 = v133;
    elseif p132 then
        p132 = p132:FindFirstChild("HumanoidRootPart") or p132.PrimaryPart;
    end;

    p131:PlayOnBeat(Sounds, p132, 0);

    if not (v133 and Knell) then
        return;
    end;

    local v134 = Knell:Clone();
    v134.WorldCFrame = CFrame.new(v133.Position + Vector3.new(0, v133.Size.Y * 0.5, 0));
    v134.Parent = workspace.Terrain;
    p131:TriggerEmitters(v134);
    game.Debris:AddItem(v134, v134:GetAttribute("Lifetime") or 2.5);

    if p131.CameraShake then
        p131:CameraShake(0.35, 0.4);
    end;
end;

function u7.KnellLash(p135, p136, u137) -- Line: 366
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    if p136 then
        p136 = p136:FindFirstChild("HandR");
    end;

    if u137 then
        local v138 = u137:FindFirstChild("Torso") or u137:FindFirstChild("UpperTorso");

        if v138 then
            u137 = v138;
        elseif u137 then
            u137 = u137:FindFirstChild("HumanoidRootPart") or u137.PrimaryPart;
        end;
    end;

    if not (p136 and u137) then
        return;
    end;

    local Sounds = FX:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("KnellLash");
    end;

    p135:PlayOnBeat(Sounds, p136, 0.14);
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "KnellRopeFrom";
    Attachment.Parent = p136;
    Attachment.Position = Vector3.new(0, -p136.Size.Y * 0.4, 0);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "KnellRopeTip";
    Attachment2.Parent = workspace.Terrain;
    Attachment2.WorldPosition = Attachment.WorldPosition;
    local Beam = Instance.new("Beam");
    Beam.Name = "KnellRope";
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.Color = ColorSequence.new(Color3.fromRGB(92, 70, 48), Color3.fromRGB(64, 48, 34));
    Beam.LightInfluence = 1;
    Beam.Width0 = 0.26;
    Beam.Width1 = 0.2;
    Beam.Segments = 24;
    Beam.FaceCamera = true;
    Beam.Transparency = NumberSequence.new(0);
    Beam.Parent = Attachment;

    local function u142(p139) -- Line: 390
        -- upvalues: Attachment (copy), u137 (copy), Attachment2 (copy), Beam (copy)
        if not (Attachment.Parent and u137.Parent) then
            Attachment:Destroy();
            Attachment2:Destroy();

            return false;
        end;

        local WorldPosition = Attachment.WorldPosition;
        local Position = u137.Position;
        local v140;

        if p139 < 0.14 then
            local v141 = p139 / 0.14;
            Attachment2.WorldPosition = WorldPosition:Lerp(Position, 1 - (1 - v141) ^ 2);
            v140 = 2 * (1 - v141);
        elseif p139 < 0.54 then
            Attachment2.WorldPosition = Position;
            v140 = 0.6 * (1 - (p139 - 0.14) / 0.4);
        else
            local math_min_ret = math.min(1, (p139 - 0.14 - 0.4) / 0.28);
            Attachment2.WorldPosition = Position:Lerp(WorldPosition, math_min_ret * math_min_ret);
            v140 = math_min_ret * 1.2;

            if math_min_ret >= 1 then
                Attachment:Destroy();
                Attachment2:Destroy();

                return false;
            end;
        end;

        Beam.CurveSize0 = -v140;
        Beam.CurveSize1 = v140 * 0.5;
    end;

    local u143 = GameSpeed.Clock();
    local u144 = u143;
    local u145 = nil;
    local u146 = nil;
    u145 = RunService.Heartbeat:Connect(function() -- Line: 33
        -- upvalues: GameSpeed (ref), u142 (copy), u143 (copy), u144 (ref), u145 (ref), u146 (copy)
        local v147 = GameSpeed.Clock();
        local v148 = u142(v147 - u143, v147 - u144);
        u144 = v147;

        if v148 == false then
            u145:Disconnect();

            if u146 then
                u146();
            end;
        end;
    end);
end;

function u7.KnellWatchHero(u149, u150) -- Line: 421
    -- upvalues: u7 (copy)
    u149.KnellHeroes = u149.KnellHeroes or {};

    if u149.KnellHeroes[u150] then
        return;
    end;

    u149.KnellHeroes[u150] = true;

    local function refresh() -- Line: 425
        -- upvalues: u7 (ref), u149 (copy), u150 (copy)
        u7.KnellResonate(u149, u150, u150:GetAttribute("Resonating") == true);
    end;

    u150:GetAttributeChangedSignal("Resonating"):Connect(refresh);

    if u150:GetAttribute("Resonating") then
        u7.KnellResonate(u149, u150, u150:GetAttribute("Resonating") == true);
    end;

    u150.AncestryChanged:Connect(function() -- Line: 432
        -- upvalues: u150 (copy), u149 (copy), u7 (ref)
        if not u150.Parent then
            u149.KnellHeroes[u150] = nil;
            u7.KnellResonate(u149, u150, false);
        end;
    end);
end;

function u7.KnellWatchMob(u151, u152) -- Line: 440
    -- upvalues: u8 (copy), u7 (copy), stopCharge (copy)
    u151.KnellMobs = u151.KnellMobs or {};

    if u151.KnellMobs[u152] then
        return;
    end;

    u151.KnellMobs[u152] = true;
    u152:GetAttributeChangedSignal("Windup"):Connect(function() -- Line: 444
        -- upvalues: u152 (copy), u8 (ref), u7 (ref), u151 (copy), stopCharge (ref)
        if u152:GetAttribute("Windup") == "KnellGreatKnell" then
            if not u8[u152] then
                u7.KnellGather(u151, u152);
            end;
        elseif u8[u152] then
            task.delay(0.6, function() -- Line: 451
                -- upvalues: u8 (ref), u152 (ref), stopCharge (ref)
                if u8[u152] and u152:GetAttribute("Windup") ~= "KnellGreatKnell" then
                    stopCharge(u152, false);
                end;
            end);
        end;
    end);
end;

function u7.KnellWatch(u153) -- Line: 460
    task.spawn(function() -- Line: 461
        -- upvalues: u153 (copy)
        local Players = workspace:WaitForChild("Players", 30);

        if Players then
            Players.ChildAdded:Connect(function(p154) -- Line: 464
                -- upvalues: u153 (ref)
                if p154:IsA("Model") then
                    u153:KnellWatchHero(p154);
                end;
            end);

            for _, child in ipairs(Players:GetChildren()) do
                if child:IsA("Model") then
                    u153:KnellWatchHero(child);
                end;
            end;
        end;
    end);
    task.spawn(function() -- Line: 476
        -- upvalues: u153 (copy)
        local Enemies = workspace:WaitForChild("Enemies", 30);

        if Enemies then
            Enemies.ChildAdded:Connect(function(p155) -- Line: 479
                -- upvalues: u153 (ref)
                if p155:IsA("Model") and (p155:FindFirstChild("Bell") and p155:FindFirstChild("Belfry")) then
                    u153:KnellWatchMob(p155);
                end;
            end);

            for _, child in ipairs(Enemies:GetChildren()) do
                if child:IsA("Model") and (child:FindFirstChild("Bell") and child:FindFirstChild("Belfry")) then
                    u153:KnellWatchMob(child);
                end;
            end;
        end;
    end);
end;

return u7;
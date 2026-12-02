-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(150, 235, 70);
local u1 = {
    Head = 0.8,
    Torso = 1.3,
    ["Left Arm"] = 0.9,
    ["Right Arm"] = 0.9,
    ["Left Leg"] = 0.9,
    ["Right Leg"] = 0.9
};
local v2 = {};

local function scaleSequence(p3, p4) -- Line: 16
    local v5 = {};

    for _, v in ipairs(p3.Keypoints) do
        table.insert(v5, NumberSequenceKeypoint.new(v.Time, v.Value * p4, v.Envelope * p4));
    end;

    return NumberSequence.new(v5);
end;

local function piece(p6, p7, p8) -- Line: 24
    -- upvalues: FX (copy), scaleSequence (copy), Debris (copy), GameSpeed (copy)
    local Devourer = FX.Skills:FindFirstChild("Devourer");

    if Devourer then
        Devourer = Devourer:FindFirstChild(p6);
    end;

    if not Devourer then
        return nil;
    end;

    local v9 = Devourer:Clone();
    v9.Archivable = false;
    local v10 = Devourer:IsA("Model") and Devourer.WorldPivot or Devourer.CFrame;

    for _, descendant in ipairs(v9:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Size = scaleSequence(descendant.Size, p8);
            descendant.Speed = NumberRange.new(descendant.Speed.Min * p8, descendant.Speed.Max * p8);
            descendant.Acceleration = descendant.Acceleration * p8;
        elseif descendant:IsA("Attachment") then
            descendant.Position = descendant.Position * p8;
        elseif descendant:IsA("BasePart") then
            local v11 = v10:ToObjectSpace(descendant.CFrame);
            descendant.Size = descendant.Size * p8;
            descendant.CFrame = p7 * (v11 - v11.Position + v11.Position * p8);
        end;
    end;

    if v9:IsA("BasePart") then
        v9.Size = v9.Size * p8;
        v9.CFrame = p7 * (v10 - v10.Position);
    end;

    v9.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    Debris:AddItem(v9, GameSpeed.Time(3));

    return v9;
end;

function v2.DevourerBurst(p12, p13, p14, p15) -- Line: 55
    -- upvalues: piece (copy)
    local v16 = piece(p13, p14, p15);

    if v16 then
        p12:TriggerEmitters(v16);
    end;

    return v16;
end;

function v2.DevourerFacing(p17, p18, p19, p20) -- Line: 63
    local v21 = p17:BodyPart(p18);

    if not v21 then
        return nil;
    end;

    if p19 then
        p19 = p17:BodyPart(p19);
    end;

    local v22 = p19 and ((p19.Position - v21.Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

    if v22.Magnitude < 0.05 then
        return v21.CFrame;
    end;

    local v23 = v21.Position + v22.Unit * (p20 or 1);

    return CFrame.lookAt(v23, v23 + v22.Unit);
end;

function v2.DevourerHit(p24, p25, p26, p27) -- Line: 77
    local v28 = p24:DevourerFacing(p26, p25);

    if not v28 then
        return;
    end;

    if p27 ~= "Brand" then
        if p27 == "Sweep" then
            p24:DevourerBurst("BurstSmall", v28, 0.3);

            return;
        end;

        p24:DevourerBurst("BurstSmall", v28 * CFrame.new(math.random(-4, 4) / 10, math.random(-3, 3) / 10, 0), 0.38);
        p24:PlaySound("DevourerJab", p24:BodyPart(p26));

        return;
    end;

    p24:DevourerBurst("Burst", v28, 0.6);
    p24:DevourerBurst("Up", v28, 0.5);
    p24:DevourerBurst("Front", v28, 0.35);
    p24:PlaySound("DevourerBrand", p24:BodyPart(p26));
    p24:CameraShake(0.25, 0.15);
end;

function v2.DevourerLeap(u29, u30, u31, p32) -- Line: 96
    -- upvalues: GameSpeed (copy)
    local v33 = u31 and u31[1] and u29:BodyPart(u31[1]);

    if v33 then
        u29:PlaySoundOnBeat("DevourerLeap", v33, p32 or 0.25);
    end;

    GameSpeed.Delay(p32 or 0.25, function() -- Line: 101
        -- upvalues: u31 (copy), u29 (copy), u30 (copy)
        for _, v in ipairs(u31 or {}) do
            local v34 = u29:DevourerFacing(v, u30, 0.6);

            if v34 then
                u29:DevourerBurst("BurstSmall", v34, 0.3);
            end;
        end;
    end);
end;

function v2.DevourerSweep(p35, p36, p37, p38, p39) -- Line: 111
    if p36 then
        p36 = p36:FindFirstChild("HumanoidRootPart");
    end;

    if not (p36 and (p37 and #p37 > 0)) then
        return;
    end;

    local RightVector = p36.CFrame.RightVector;
    local v40 = Vector3.new(0, 0, 0);
    local v41 = 0;
    local v42 = (1 / 0);
    local v43 = (-1 / 0);

    for _, v in ipairs(p37) do
        local v44 = p35:BodyPart(v);

        if v44 then
            v40 = v40 + v44.Position;
            v41 = v41 + 1;
            local v45 = v44.Position:Dot(RightVector);
            v42 = math.min(v42, v45);
            v43 = math.max(v43, v45);
        end;
    end;

    if v41 == 0 then
        return;
    end;

    local v46 = v40 / v41;
    local v47 = (v46 - p36.Position) * Vector3.new(1, 0, 1);

    if v47.Magnitude < 0.05 then
        v47 = p36.CFrame.LookVector * Vector3.new(1, 0, 1);
    end;

    local math_clamp_ret = math.clamp((v43 - v42 + 5) / 12, 0.6, 1.6);
    p35:DevourerBurst("Sweep", CFrame.lookAt(v46, v46 + v47.Unit), math_clamp_ret);
    p35:PlaySound("DevourerSweep", p36);
    p35:CameraShake(0.3, 0.2);
end;

function v2.DevourerBurnTick(p48, p49, p50) -- Line: 144
    local v51 = p48:BodyPart(p49);

    if not v51 then
        return;
    end;

    p48:DevourerBurst("BurstSmall", CFrame.lookAt(v51.Position, v51.Position + Vector3.new(0, 1, 0)), math.clamp(p50 or 1, 1, 7) * 0.03 + 0.2);
    p48:PlaySound("WitchburnTick", v51);
end;

function v2.DevourerGather(p52, p53, p54) -- Line: 153
    local v55 = p52:BodyPart(p53);

    if v55 then
        p52:DevourerBurst("Up", CFrame.new(v55.Position), 0.3);
    end;
end;

function v2.DevourerPull(p56, p57, p58, p59, p60, p61) -- Line: 160
    -- upvalues: FX (copy), scaleSequence (copy), GameSpeed (copy), RunService (copy), Debris (copy)
    local u62 = p56:BodyPart(p57);
    local Devourer = FX.Skills:FindFirstChild("Devourer");

    if Devourer then
        Devourer = Devourer:FindFirstChild("Comet");
    end;

    if not (u62 and Devourer) then
        return;
    end;

    p56:PlaySound("DevourerPull", u62);
    local u63 = {};
    local u64 = p61 or 0.55;

    for i, v in ipairs(p58 or {}) do
        local v65 = p56:BodyPart(v);

        if v65 then
            p56:DevourerBurst("BurstSmall", CFrame.lookAt(v65.Position, v65.Position + Vector3.new(0, 1, 0)), 0.28);
            local v66 = Devourer:Clone();
            v66.Archivable = false;
            v66.Anchored = true;
            v66.Position = v65.Position;
            v66.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local math_clamp_ret = math.clamp((p59 and (p59[i] or 1) or 1) / 5, 0.4, 1.4);

            for _, child in ipairs(v66:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Size = scaleSequence(child.Size, math_clamp_ret * 0.4 + 0.7);
                    child.Enabled = true;
                end;
            end;

            table.insert(u63, {
                Part = v66,
                From = v65.Position,
                Side = (i - (#p58 + 1) / 2) * 1.2
            });
        end;
    end;

    if (p60 or 0) > 0 then
        p56:DevourerBurst("Up", CFrame.new(u62.Position), 0.35);
    end;

    local u67 = GameSpeed.Clock();
    local u68 = nil;
    u68 = RunService.Heartbeat:Connect(function() -- Line: 194
        -- upvalues: GameSpeed (ref), u67 (copy), u64 (ref), u62 (copy), u63 (copy), u68 (ref), Debris (ref)
        local v69 = (GameSpeed.Clock() - u67) / u64;
        local math_clamp_ret = math.clamp(v69, 0, 1);
        local v70 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
        local v71 = u62.Parent and u62.Position or nil;

        for _, v in ipairs(u63) do
            if v71 and v.Part.Parent then
                local v72 = (v71 - v.From):Cross(Vector3.new(0, 1, 0));
                local v73 = (v.From + v71) / 2 + Vector3.new(0, 2.2, 0) + (v72.Magnitude > 0 and (v72.Unit * v.Side or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0));
                v.Part.Position = v.From:Lerp(v73, v70):Lerp(v73:Lerp(v71, v70), v70);
            end;
        end;

        if math_clamp_ret >= 1 then
            u68:Disconnect();

            for _, v in ipairs(u63) do
                for _, child in ipairs(v.Part:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false;
                    end;
                end;

                Debris:AddItem(v.Part, 1);
            end;
        end;
    end);
end;

function v2.DevourerAbsorb(p74, p75, p76) -- Line: 219
    local v77 = p74:BodyPart(p75);

    if not v77 then
        return;
    end;

    local math_clamp_ret = math.clamp((p76 or 1) / 10, 0, 1);
    p74:DevourerBurst("Up", CFrame.new(v77.Position), math_clamp_ret * 0.15 + 0.35);
    p74:DevourerBurst("Ring", CFrame.new(v77.Position + Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, 1.5707963267948966, 0), math_clamp_ret * 0.08 + 0.22);
    p74:PlaySound("DevourerAbsorb", v77);
end;

function v2.DevourerShare(p78, p79, p80) -- Line: 230
    local v81 = p78:BodyPart(p80);

    if v81 then
        p78:DevourerBurst("Up", CFrame.new(v81.Position), 0.3);
    end;
end;

function v2.DevourerKindle(u82, u83, p84) -- Line: 237
    -- upvalues: GameSpeed (copy)
    local v85 = u82:BodyPart(u83);

    if v85 then
        u82:PlaySoundOnBeat("DevourerKindle", v85, p84 or 0.57);
    end;

    GameSpeed.Delay(p84 or 0.57, function() -- Line: 242
        -- upvalues: u82 (copy), u83 (copy)
        local v86 = u82:BodyPart(u83);

        if not v86 then
            return;
        end;

        u82:DevourerBurst("Up", CFrame.new(v86.Position), 0.45);
        u82:DevourerBurst("Ring", CFrame.new(v86.Position + Vector3.new(0, 0.3, 0)) * CFrame.Angles(0, 1.5707963267948966, 0), 0.28);
        u82:DevourerKindleAura(u83);
    end);
end;

function v2.DevourerIgnite(u87, u88, p89) -- Line: 253
    -- upvalues: GameSpeed (copy)
    local v90 = u87:BodyPart(u88);

    if v90 then
        u87:PlaySoundOnBeat("DevourerHexflame", v90, p89 or 1.67);
    end;

    GameSpeed.Delay(p89 or 1.67, function() -- Line: 258
        -- upvalues: u87 (copy), u88 (copy), GameSpeed (ref)
        local v91 = u87:BodyPart(u88);

        if not v91 then
            return;
        end;

        u87:DevourerBurst("Up", CFrame.new(v91.Position - Vector3.new(0, 1.6, 0)), 0.55);

        for i = 0, 3 do
            local math_rad_ret = math.rad(i * 90 + 45);
            local Position = v91.Position;
            local v92 = math.cos(math_rad_ret) * 0.9;
            local v93 = math.sin(math_rad_ret) * 0.9;
            local u94 = Position + Vector3.new(v92, i * 0.5 + -1.5, v93);
            GameSpeed.Delay(i * 0.05, function() -- Line: 267
                -- upvalues: u87 (ref), u94 (copy)
                u87:DevourerBurst("BurstSmall", CFrame.lookAt(u94, u94 + Vector3.new(0, 1, 0)), 0.32);
            end);
            local _ = i;
        end;

        u87:CameraShake(0.35, 0.25);
        u87:DevourerHexAura(u88, true, 1);
    end);
end;

function v2.DevourerHexAura(u95, u96, p97, p98) -- Line: 276
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy), Debris (copy)
    u95.HexAuras = u95.HexAuras or {};

    if not p97 then
        return;
    end;

    if u95.HexAuras[u96] then
        return;
    end;

    local Devourer = FX.Skills:FindFirstChild("Devourer");

    if Devourer then
        Devourer = Devourer:FindFirstChild("Aura");
    end;

    if not (u96 and Devourer) then
        return;
    end;

    local u99 = {
        Holders = {}
    };
    u95.HexAuras[u96] = u99;

    for _, v in ipairs({ "Left Arm", "Right Arm" }) do
        local v100 = u96:FindFirstChild(v);

        if v100 then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "HexAura";
            Attachment.Archivable = false;
            Attachment.Parent = v100;
            Attachment.Position = Vector3.new(0, -0.6, 0);

            for _, child in ipairs(Devourer:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    local v101 = child:Clone();
                    v101.Enabled = true;
                    v101.Parent = Attachment;
                end;
            end;

            table.insert(u99.Holders, Attachment);
        end;
    end;

    local u102 = false;
    local u103 = GameSpeed.Clock();
    local u104 = nil;
    u104 = RunService.Heartbeat:Connect(function() -- Line: 313
        -- upvalues: u96 (copy), u102 (ref), u99 (ref), GameSpeed (ref), u103 (copy), u104 (ref), Debris (ref), u95 (copy)
        local v105 = u96.Parent and u96:GetAttribute("Hexflame") and true or false;

        if v105 then
            u102 = true;
        end;

        local v106 = u96:GetAttribute("HexStacks") or 1;

        for _, v in ipairs(u99.Holders) do
            for _, child in ipairs(v:GetChildren()) do
                if child.Name == "Lick" then
                    child.Rate = 22 * (0.75 + 0.25 * v106);
                end;
            end;
        end;

        if not (v105 or not u102 and GameSpeed.Clock() - u103 <= 3) then
            u104:Disconnect();

            for _, v in ipairs(u99.Holders) do
                for _, child in ipairs(v:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false;
                    end;
                end;

                Debris:AddItem(v, 1);
            end;

            u95.HexAuras[u96] = nil;
        end;
    end);
end;

function v2.DevourerKindleAura(u107, u108) -- Line: 341
    -- upvalues: FX (copy), u1 (copy), scaleSequence (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), RunService (copy), Debris (copy)
    u107.KindleAuras = u107.KindleAuras or {};

    if not u108 or u107.KindleAuras[u108] then
        return;
    end;

    local Devourer = FX.Skills:FindFirstChild("Devourer");
    local v109;

    if Devourer then
        v109 = Devourer:FindFirstChild("Aura");
    else
        v109 = Devourer;
    end;

    if Devourer then
        Devourer = Devourer:FindFirstChild("Comet");
    end;

    if not v109 then
        return;
    end;

    local u110 = {};
    u107.KindleAuras[u108] = u110;

    for i, v in pairs(u1) do
        local v111 = u108:FindFirstChild(i);

        if v111 then
            local v112 = v;

            for _, child in ipairs(v109:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    local v113 = child:Clone();
                    v113.Name = "Kindle" .. child.Name;
                    v113.Archivable = false;
                    v113.Shape = Enum.ParticleEmitterShape.Box;
                    v113.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
                    v113.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
                    v113.ZOffset = 0.4;

                    if child.Name == "Lick" then
                        v113.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9 * v112), NumberSequenceKeypoint.new(0.45, 1.05 * v112), NumberSequenceKeypoint.new(1, 0) });
                        v113.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.7, 0.25), NumberSequenceKeypoint.new(1, 1) });
                        v113.Rate = 26 * v112;
                        v113.Lifetime = NumberRange.new(0.4, 0.65);
                        v113.Speed = NumberRange.new(1, 2.2);
                        v113.Acceleration = Vector3.new(0, 6, 0);
                        v113.Rotation = NumberRange.new(-15, 15);
                        v113.LightEmission = 0.35;
                        v113.Brightness = 2.4;
                    else
                        v113.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.6 * v112), NumberSequenceKeypoint.new(1, 2.1 * v112) });
                        v113.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 1) });
                        v113.Rate = 5;
                    end;

                    v113.Enabled = true;
                    v113.Parent = v111;
                    table.insert(u110, v113);
                end;
            end;

            if Devourer and Devourer:FindFirstChild("Specs") then
                local v114 = Devourer.Specs:Clone();
                v114.Name = "KindleMotes";
                v114.Archivable = false;
                v114.Shape = Enum.ParticleEmitterShape.Box;
                v114.ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface;
                v114.Rate = 5 * v112;
                v114.Speed = NumberRange.new(1, 2.5);
                v114.Acceleration = Vector3.new(0, 3, 0);
                v114.Size = scaleSequence(v114.Size, 0.35);
                v114.ZOffset = 0.4;
                v114.Enabled = true;
                v114.Parent = v111;
                table.insert(u110, v114);
            end;
        end;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Name = "KindleLight";
    PointLight.Archivable = false;
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 8;
    PointLight.Brightness = 0.9;
    PointLight.Shadows = false;
    PointLight.Parent = u108:FindFirstChild("Torso") or u108:FindFirstChild("HumanoidRootPart");
    local u115 = false;
    local u116 = GameSpeed.Clock();
    local u117 = nil;
    u117 = RunService.Heartbeat:Connect(function() -- Line: 414
        -- upvalues: u108 (copy), u115 (ref), PointLight (copy), GameSpeed (ref), u116 (copy), u117 (ref), u110 (copy), Debris (ref), u107 (copy)
        local v118 = u108.Parent and u108:GetAttribute("Kindled") and true or false;

        if v118 then
            u115 = true;
        end;

        if PointLight.Parent then
            local v119 = GameSpeed.Clock() * 9;
            PointLight.Brightness = math.sin(v119) * 0.25 + 0.75;
        end;

        if not (v118 or not u115 and GameSpeed.Clock() - u116 <= 3) then
            u117:Disconnect();

            for _, v in ipairs(u110) do
                v.Enabled = false;
                Debris:AddItem(v, 1);
            end;

            PointLight:Destroy();
            u107.KindleAuras[u108] = nil;
        end;
    end);
end;

function v2.DevourerStatus(p120, p121, p122) -- Line: 434
    if p122 == "Hexflame" then
        p120:DevourerHexAura(p121, true, p121 and p121:GetAttribute("HexStacks") or 1);

        return;
    end;

    if p122 == "Kindled" then
        p120:DevourerKindleAura(p121);
    end;
end;

return v2;
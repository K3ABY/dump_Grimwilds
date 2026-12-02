-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local Color3_fromRGB_ret = Color3.fromRGB(176, 156, 96);
local Color3_fromRGB_ret2 = Color3.fromRGB(120, 116, 108);
local u1 = {
    Poison = {
        Fluff = Color3.fromRGB(110, 196, 70),
        Trail = Color3.fromRGB(170, 226, 130),
        Puff = Color3.fromRGB(196, 214, 170)
    },
    Sleepy = {
        Fluff = Color3.fromRGB(150, 110, 214),
        Trail = Color3.fromRGB(206, 186, 244),
        Puff = Color3.fromRGB(214, 200, 236)
    },
    Big = {
        Fluff = Color3.fromRGB(110, 196, 70),
        Trail = Color3.fromRGB(170, 226, 130),
        Puff = Color3.fromRGB(196, 214, 170)
    }
};
local v2 = {};

local function holder() -- Line: 20
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function muzzle(p3) -- Line: 24
    local v4;

    if p3 then
        v4 = p3:FindFirstChild("Puffer_Blowpipe_Fluff1");
    else
        v4 = p3;
    end;

    if v4 and v4:IsA("BasePart") then
        return v4.Position;
    end;

    local v5;

    if p3 then
        v5 = p3:FindFirstChild("RightGrip");
    else
        v5 = p3;
    end;

    if v5 and v5:IsA("BasePart") then
        return v5.Position;
    end;

    if p3 then
        p3 = p3:FindFirstChild("HumanoidRootPart");
    end;

    return p3 and p3.Position or nil;
end;

local function aim(p6) -- Line: 37
    if p6 then
        p6 = p6:FindFirstChild("Torso") or (p6:FindFirstChild("UpperTorso") or p6:FindFirstChild("HumanoidRootPart"));
    end;

    return p6 and p6.Position or nil;
end;

local function part(p7, p8, p9, p10, p11) -- Line: 42
    local Part = Instance.new("Part");
    Part.Name = p7;
    Part.Size = p8;
    Part.Color = p9;
    Part.Material = p10 or Enum.Material.Wood;

    if p11 then
        Part.Shape = p11;
    end;

    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;

    return Part;
end;

local function makeDart(p12) -- Line: 59
    -- upvalues: u1 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v13 = u1[p12] or u1.Poison;
    local Model = Instance.new("Model");
    Model.Name = "DartGobDart";
    local Part = Instance.new("Part");
    Part.Name = "Shaft";
    Part.Size = Vector3.new(0.096, 0.096, 0.88);
    Part.Color = Color3_fromRGB_ret;
    Part.Material = Enum.Material.Wood;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = Model;
    local Metal = Enum.Material.Metal;
    local Part2 = Instance.new("Part");
    Part2.Name = "Tip";
    Part2.Size = Vector3.new(0.112, 0.112, 0.224);
    Part2.Color = Color3_fromRGB_ret2;
    Part2.Material = Metal or Enum.Material.Wood;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Parent = Model;
    local Fluff = v13.Fluff;
    local Neon = Enum.Material.Neon;
    local Ball = Enum.PartType.Ball;
    local Part3 = Instance.new("Part");
    Part3.Name = "Fluff";
    Part3.Size = Vector3.new(0.32000002, 0.32000002, 0.32000002);
    Part3.Color = Fluff;
    Part3.Material = Neon or Enum.Material.Wood;

    if Ball then
        Part3.Shape = Ball;
    end;

    Part3.Anchored = true;
    Part3.CanCollide = false;
    Part3.CanQuery = false;
    Part3.CanTouch = false;
    Part3.CastShadow = false;
    Part3.Transparency = 0.15;
    Part3.Parent = Model;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0.144, 0.44);
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -0.144, 0.44);
    Attachment2.Parent = Part;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Color = ColorSequence.new(v13.Trail);
    Trail.Transparency = NumberSequence.new(p12 == "Sleepy" and 0.2 or 0.3, 1);
    Trail.Lifetime = p12 == "Sleepy" and 0.35 or 0.2;
    Trail.MinLength = 0;
    Trail.WidthScale = NumberSequence.new(1, 0.2);
    Trail.LightEmission = 0.6;
    Trail.FaceCamera = true;
    Trail.Parent = Part;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = v13.Fluff;
    PointLight.Range = 3;
    PointLight.Brightness = 0.8;
    PointLight.Parent = Part3;
    Model.PrimaryPart = Part;

    return Model, 0.8800000000000001;
end;

local function place(p14, p15, p16) -- Line: 98
    p14.Shaft.CFrame = p16;
    p14.Tip.CFrame = p16 * CFrame.new(0, 0, -p15 / 2 - 0.08000000000000002);
    p14.Fluff.CFrame = p16 * CFrame.new(0, 0, p15 / 2);
end;

local function puff(p17, p18, p19) -- Line: 104
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p17;
    Attachment.Parent = workspace.Terrain;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Color = ColorSequence.new(p18);
    ParticleEmitter.LightEmission = 0.1;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p19 and 0.5 or 0.28), NumberSequenceKeypoint.new(1, p19 and 1.5 or 0.8) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(0.25, 0.45);
    ParticleEmitter.Speed = NumberRange.new(p19 and 4 or 2, p19 and 7 or 3.5);
    ParticleEmitter.SpreadAngle = Vector2.new(p19 and 50 or 25, p19 and 50 or 25);
    ParticleEmitter.Drag = 6;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter:Emit(p19 and 18 or 6);
    game.Debris:AddItem(Attachment, 1);
end;

local function fly(p20, u21, u22, p23, u24) -- Line: 123
    -- upvalues: muzzle (copy), makeDart (copy), RunService (copy), GameSpeed (copy), TweenService (copy)
    local u25 = muzzle(p20);
    local v26;

    if u21 then
        v26 = u21:FindFirstChild("Torso") or (u21:FindFirstChild("UpperTorso") or u21:FindFirstChild("HumanoidRootPart"));
    else
        v26 = u21;
    end;

    local u27 = v26 and v26.Position or nil;

    if not (u25 and u27) then
        return;
    end;

    local u28, u29 = makeDart(p23);
    local u30 = u27 - u25;

    if u30.Magnitude < 0.1 then
        u28:Destroy();

        return;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(u25, u27);
    u28.Shaft.CFrame = CFrame_lookAt_ret;
    u28.Tip.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, -u29 / 2 - 0.08000000000000002);
    u28.Fluff.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, u29 / 2);
    u28.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u31 = p23 == "Sleepy";
    local u32 = 0;
    local u33 = nil;
    u33 = RunService.Heartbeat:Connect(function(p34) -- Line: 138
        -- upvalues: u32 (ref), GameSpeed (ref), u22 (copy), u21 (copy), u27 (copy), u24 (copy), u25 (copy), u31 (copy), u30 (copy), u28 (copy), u29 (copy), u33 (ref), RunService (ref), TweenService (ref)
        u32 = u32 + p34 * GameSpeed.Get();
        local v35 = u32 / math.max(u22, 0.01);
        local math_min_ret = math.min(1, v35);
        local v36 = u21;
        local v37 = v36 and (v36:FindFirstChild("Torso") or (v36:FindFirstChild("UpperTorso") or v36:FindFirstChild("HumanoidRootPart")));
        local v38 = (v37 and v37.Position or nil or u27) + u24;
        local v39 = u25:Lerp(v38, math_min_ret);

        if u31 then
            local v40 = math.sin(math_min_ret * 3.141592653589793) * 0.9 + math.sin(math_min_ret * 3.141592653589793 * 4) * 0.12;
            v39 = v39 + Vector3.new(0, v40, 0);
        end;

        local v41 = v38 - v39;

        if v41.Magnitude < 0.05 then
            v41 = u30;
        end;

        local v42 = u28;
        local v43 = u29;
        local CFrame_lookAt_ret2 = CFrame.lookAt(v39, v39 + v41.Unit);
        v42.Shaft.CFrame = CFrame_lookAt_ret2;
        v42.Tip.CFrame = CFrame_lookAt_ret2 * CFrame.new(0, 0, -v43 / 2 - 0.08000000000000002);
        v42.Fluff.CFrame = CFrame_lookAt_ret2 * CFrame.new(0, 0, v43 / 2);

        if math_min_ret >= 1 then
            u33:Disconnect();
            local u44 = u21 and (u21:FindFirstChild("Torso") or u21:FindFirstChild("HumanoidRootPart"));
            local u45;

            if u44 then
                u45 = u44.CFrame:ToObjectSpace(u28.Shaft.CFrame * CFrame.new(0, 0, -u29 * 0.3));
            else
                u45 = u44;
            end;

            local os_clock_ret = os.clock();
            local u46 = nil;
            u46 = RunService.Heartbeat:Connect(function() -- Line: 158
                -- upvalues: u44 (copy), u28 (ref), u29 (ref), u45 (copy), os_clock_ret (copy), u46 (ref)
                if u44 and (u44.Parent and u28.Parent) then
                    local v47 = u28;
                    local v48 = u29;
                    local v49 = u44.CFrame * u45;
                    v47.Shaft.CFrame = v49;
                    v47.Tip.CFrame = v49 * CFrame.new(0, 0, -v48 / 2 - 0.08000000000000002);
                    v47.Fluff.CFrame = v49 * CFrame.new(0, 0, v48 / 2);
                end;

                if os.clock() - os_clock_ret > 0.9 then
                    u46:Disconnect();
                end;
            end);
            task.delay(0.9, function() -- Line: 166
                -- upvalues: u28 (ref), TweenService (ref)
                for _, child in ipairs(u28:GetChildren()) do
                    if child:IsA("BasePart") then
                        TweenService:Create(child, TweenInfo.new(0.25), {
                            Transparency = 1
                        }):Play();
                    end;
                end;

                game.Debris:AddItem(u28, 0.3);
            end);
        end;
    end);
    task.delay(5, function() -- Line: 176
        -- upvalues: u33 (ref)
        if u33.Connected then
            u33:Disconnect();
        end;
    end);
end;

v2.SkillHooks = {
    DartGobFly = function(p50, u51, u52, p53) -- Line: 184, Name: DartGobFly
        -- upvalues: u1 (copy), muzzle (copy), puff (copy), fly (copy), GameSpeed (copy)
        local string_match_ret, v54, v55 = string.match(tostring(p53 or ""), "([%d%.]+)|(%a+)|(%d+)");
        local u56 = tonumber(string_match_ret) or 0.18;
        local v57 = tonumber(v55) or 1;
        local u58 = v54 or "Poison";
        local v59 = u1[u58] or u1.Poison;
        local v60 = muzzle(u51);

        if v60 then
            puff(v60, v59.Puff, u58 == "Big");
        end;

        if u58 == "Big" and p50.CameraShake then
            p50:CameraShake(0.12, 0.2);
        end;

        for i = 1, v57 do
            local u61;

            if v57 > 1 then
                local v62 = (math.random() - 0.5) * 1.1;
                local v63 = (math.random() - 0.5) * 1.1;
                local v64 = (math.random() - 0.5) * 0.6;
                u61 = Vector3.new(v62, v63, v64) or Vector3.new(0, 0, 0);
            else
                u61 = Vector3.new(0, 0, 0);
            end;

            local v65;

            if i == 1 then
                fly(u51, u52, u56, u58, u61);
                v65 = i;
            else
                GameSpeed.Delay((i - 1) * 0.03, function() -- Line: 201
                    -- upvalues: fly (ref), u51 (copy), u52 (copy), u56 (ref), u58 (ref), u61 (copy)
                    fly(u51, u52, u56, u58, u61);
                end);
                v65 = i;
            end;
        end;
    end
};

return v2;
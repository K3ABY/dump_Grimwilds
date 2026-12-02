-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local v1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = setmetatable({}, {
    __mode = "k"
});
local u6 = setmetatable({}, {
    __mode = "k"
});
local u7 = setmetatable({}, {
    __mode = "k"
});

local function kitStone() -- Line: 17
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefStoneBearer");
end;

local function kitVolley() -- Line: 21
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefFireVolley");
end;

local function fxParent() -- Line: 25
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function isEnemy(p8, p9) -- Line: 29
    if p8:IsA("Model") then
        return p8:GetAttribute("Name") == p9 and true or string.sub(p8.Name, 1, #p9) == p9;
    end;

    return false;
end;

local function findEnemy(p10) -- Line: 37
    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return nil;
    end;

    for _, child in ipairs(Enemies:GetChildren()) do
        local v11;

        if child:IsA("Model") then
            v11 = child:GetAttribute("Name") == p10 and true or string.sub(child.Name, 1, #p10) == p10;
        else
            v11 = false;
        end;

        if v11 and not child:GetAttribute("Dead") then
            return child;
        end;
    end;

    return nil;
end;

local function isDead(p12) -- Line: 50
    if not (p12 and (p12.Parent and not p12:GetAttribute("Dead"))) then
        return true;
    end;

    local v13 = p12:FindFirstChildOfClass("Humanoid");
    local v14;

    if v13 == nil then
        v14 = false;
    else
        v14 = v13.Health <= 0;
    end;

    return v14;
end;

local function claspOf(p15) -- Line: 58
    if p15 then
        p15 = p15:FindFirstChild("WardStone", true);
    end;

    return p15;
end;

local function handOf(p16) -- Line: 62
    if p16 then
        p16 = p16:FindFirstChild("LeftGripAttachment", true);
    end;

    return p16;
end;

local function dimClasp(p17, p18, p19) -- Line: 66
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if p17 then
        p17 = p17:FindFirstChildWhichIsA("PointLight");
    end;

    if not p17 or p17:GetAttribute("StoneDimmed") then
        return;
    end;

    p17:SetAttribute("StoneDimmed", true);
    local v20 = p17.Brightness * p18;

    if p19 > 0 then
        TweenService:Create(p17, GameSpeed.TweenInfo(p19), {
            Brightness = v20
        }):Play();

        return;
    end;

    p17.Brightness = v20;
end;

local function beltCFrame(p21, p22) -- Line: 80
    if p21 then
        p21 = p21:FindFirstChild("Torso");
    end;

    if p21 then
        return p21.CFrame * CFrame.new(p22 * (p21.Size.Y / 2));
    end;

    return nil;
end;

local function placeHolder(p23, p24) -- Line: 88
    local v25 = p23:Clone();
    v25.Archivable = false;
    v25.Parent = workspace.Terrain;
    v25.WorldPosition = p24;

    return v25;
end;

local function emitAll(p26) -- Line: 96
    -- upvalues: GameSpeed (copy)
    for _, descendant in ipairs(p26:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitCount");
            local Attribute2 = descendant:GetAttribute("EmitDelay");

            if Attribute and (Attribute2 and Attribute2 > 0) then
                GameSpeed.Delay(Attribute2, function() -- Line: 102
                    -- upvalues: descendant (copy), Attribute (copy)
                    if descendant.Parent then
                        descendant:Emit(Attribute);
                    end;
                end);
            elseif Attribute then
                descendant:Emit(Attribute);
            end;
        end;
    end;
end;

local function fadeLights(p27, p28) -- Line: 114
    -- upvalues: TweenService (copy), GameSpeed (copy)
    for _, descendant in ipairs(p27:GetDescendants()) do
        if descendant:IsA("PointLight") then
            descendant.Enabled = true;
            TweenService:Create(descendant, GameSpeed.TweenInfo(p28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
        end;
    end;
end;

local function setEmitting(p29, p30) -- Line: 123
    for _, descendant in ipairs(p29:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("PointLight")) then
            descendant.Enabled = p30;
        end;
    end;
end;

local function playOnBeat(p31, p32, p33, p34) -- Line: 131
    -- upvalues: GameSpeed (copy), Debris (copy)
    if not (p31 and p32) then
        return;
    end;

    local u35 = p31:Clone();
    u35.Archivable = false;
    local Attribute = u35:GetAttribute("PitchVariance");

    if Attribute then
        u35.PlaybackSpeed = u35.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
    end;

    if p34 then
        u35.Volume = u35.Volume * p34;
    end;

    u35.Parent = p32;
    local v36 = GameSpeed.Time(p33) - (u35:GetAttribute("Lead") or 0);

    if v36 > 0 then
        task.delay(v36, function() -- Line: 147
            -- upvalues: u35 (copy)
            if u35.Parent then
                u35:Play();
            end;
        end);
    else
        u35.TimePosition = -v36;
        u35:Play();
    end;

    Debris:AddItem(u35, math.max(v36, 0) + math.max(3, u35.TimeLength / u35.PlaybackSpeed + 0.5));
end;

local function soundPoint(p37, p38) -- Line: 159
    -- upvalues: Debris (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p37;
    Debris:AddItem(Attachment, p38);

    return Attachment;
end;

local function bezier(p39, p40, p41, p42, p43) -- Line: 168
    local v44 = 1 - p43;

    return p39 * (v44 * v44 * v44) + p40 * (3 * v44 * v44 * p43) + p41 * (3 * v44 * p43 * p43) + p42 * (p43 * p43 * p43);
end;

local function axisFrame(p45, p46) -- Line: 173
    local v47 = p46.Unit:Dot(Vector3.new(0, 0, 1));
    local v48 = math.abs(v47) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 0, 1);

    return CFrame.fromMatrix(p45, p46.Unit, p46.Unit:Cross(v48).Unit);
end;

function v1.ChiefStoneTell(p49, p50) -- Line: 178
    -- upvalues: ReplicatedStorage (copy), u2 (copy), TweenService (copy), GameSpeed (copy)
    local ChiefStoneBearer = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefStoneBearer");

    if not u2[p50] and ChiefStoneBearer then
        local v51;

        if p50 and (p50.Parent and not p50:GetAttribute("Dead")) then
            local v52 = p50:FindFirstChildOfClass("Humanoid");

            if v52 == nil then
                v51 = false;
            else
                v51 = v52.Health <= 0;
            end;
        else
            v51 = true;
        end;

        if not v51 then
            local Tell = ChiefStoneBearer.Tell;
            local Torso = p50:FindFirstChild("Torso");

            if not Torso then
                return;
            end;

            local Part = Instance.new("Part");
            Part.Name = "StoneBearerGem";
            Part.Archivable = false;
            Part.Size = Tell:GetAttribute("StoneSize");
            Part.Color = Tell:GetAttribute("StoneColour");
            Part.Material = Enum.Material.Neon;
            Part.Transparency = 1;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Massless = true;
            local Attribute = Tell:GetAttribute("Offset");
            local v53;

            if p50 then
                v53 = p50:FindFirstChild("Torso");
            else
                v53 = p50;
            end;

            local v54;

            if v53 then
                v54 = v53.CFrame * CFrame.new(Attribute * (v53.Size.Y / 2));
            else
                v54 = nil;
            end;

            Part.CFrame = v54 * CFrame.Angles(0, 0, 0.7853981633974483);
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = Torso;
            WeldConstraint.Part1 = Part;
            WeldConstraint.Parent = Part;
            Part.Parent = p50;
            local v55 = Tell.Stone:Clone();
            v55.Archivable = false;
            v55.Parent = Part;
            TweenService:Create(Part, GameSpeed.TweenInfo(Tell:GetAttribute("FadeIn")), {
                Transparency = 0.1
            }):Play();
            local Light = v55:FindFirstChild("Light");
            u2[p50] = {
                Clock = 0,
                NextGlint = 1,
                Stone = Part,
                Holder = v55,
                Light = Light,
                Base = Light and Light.Brightness or 0,
                Glint = v55:FindFirstChild("Glint")
            };
        end;
    end;
end;

function v1.ChiefStoneTellEnd(p56, p57, p58) -- Line: 214
    -- upvalues: u2 (copy), setEmitting (copy), TweenService (copy), GameSpeed (copy), Debris (copy)
    local v59 = u2[p57];

    if not v59 then
        return;
    end;

    u2[p57] = nil;
    setEmitting(v59.Holder, false);

    if p58 then
        v59.Stone:Destroy();

        return;
    end;

    TweenService:Create(v59.Stone, GameSpeed.TweenInfo(0.5), {
        Transparency = 1
    }):Play();
    Debris:AddItem(v59.Stone, 1.8);
end;

function v1.ChiefStoneHandoff(u60, p61, u62, p63) -- Line: 229
    -- upvalues: ReplicatedStorage (copy), u3 (copy), playOnBeat (copy), GameSpeed (copy), emitAll (copy), Debris (copy), dimClasp (copy), setEmitting (copy), RunService (copy)
    local ChiefStoneBearer = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefStoneBearer");
    local u64;

    if p61 then
        u64 = p61:FindFirstChild("WardStone", true);
    else
        u64 = p61;
    end;

    u3[u62] = true;
    local u65 = p63 or 0;

    if ChiefStoneBearer and u64 then
        local v66;

        if u62 and (u62.Parent and not u62:GetAttribute("Dead")) then
            local v67 = u62:FindFirstChildOfClass("Humanoid");

            if v67 == nil then
                v66 = false;
            else
                v66 = v67.Health <= 0;
            end;
        else
            v66 = true;
        end;

        if not v66 then
            local Handoff = ChiefStoneBearer.Handoff;
            local Attribute = Handoff:GetAttribute("Start");
            local Attribute2 = Handoff:GetAttribute("Release");
            local Attribute3 = Handoff:GetAttribute("Land");

            if Attribute3 <= u65 then
                local Attribute4 = Handoff:GetAttribute("ClaspDim");

                if u64 then
                    u64 = u64:FindFirstChildWhichIsA("PointLight");
                end;

                if u64 and not u64:GetAttribute("StoneDimmed") then
                    u64:SetAttribute("StoneDimmed", true);
                    u64.Brightness = u64.Brightness * Attribute4;
                end;

                u60:ChiefStoneTell(u62);

                return;
            end;

            local Attribute4 = ChiefStoneBearer.Tell:GetAttribute("Offset");
            local Attribute5 = Handoff:GetAttribute("Fade");
            local Attribute6 = Handoff:GetAttribute("Lift");

            if p61 then
                p61 = p61:FindFirstChild("LeftGripAttachment", true);
            end;

            local u68 = p61 or u64;
            local ChiefStoneHandoff = Handoff:FindFirstChild("ChiefStoneHandoff");

            if ChiefStoneHandoff then
                playOnBeat(ChiefStoneHandoff, u64, ChiefStoneHandoff:GetAttribute("Delay") - u65);
            end;

            GameSpeed.Delay(math.max(0, Attribute - u65), function() -- Line: 255
                -- upvalues: u64 (copy), u62 (copy), u60 (copy), Handoff (copy), emitAll (ref), Debris (ref), dimClasp (ref), u68 (copy), setEmitting (ref), Attribute (copy), u65 (ref), RunService (ref), GameSpeed (ref), Attribute4 (copy), Attribute2 (copy), Attribute6 (copy), Attribute3 (copy), Attribute5 (copy)
                if u64.Parent then
                    local v69 = u62;
                    local v70;

                    if v69 and (v69.Parent and not v69:GetAttribute("Dead")) then
                        local v71 = v69:FindFirstChildOfClass("Humanoid");

                        if v71 == nil then
                            v70 = false;
                        else
                            v70 = v71.Health <= 0;
                        end;
                    else
                        v70 = true;
                    end;

                    if not v70 then
                        local WorldPosition = u64.WorldPosition;
                        local v72 = Handoff.Flare:Clone();
                        v72.Archivable = false;
                        v72.Parent = workspace.Terrain;
                        v72.WorldPosition = WorldPosition;
                        emitAll(v72);
                        Debris:AddItem(v72, 2);
                        dimClasp(u64, Handoff:GetAttribute("ClaspDim"), 0.4);
                        local u73 = Handoff.Head:Clone();
                        u73.Archivable = false;
                        u73.Parent = workspace.Terrain;
                        u73.WorldPosition = u68.WorldPosition;
                        local Attachment = Instance.new("Attachment");
                        Attachment.Archivable = false;
                        Attachment.Parent = workspace.Terrain;
                        local u74 = {};

                        local function cleanup() -- Line: 272
                            -- upvalues: u74 (copy), Attachment (copy), setEmitting (ref), u73 (copy), Debris (ref)
                            for _, v in ipairs(u74) do
                                v.Beam:Destroy();
                            end;

                            Attachment:Destroy();
                            setEmitting(u73, false);
                            Debris:AddItem(u73, 1);
                        end;

                        local math_max_ret = math.max(Attribute, u65);
                        local u75 = nil;
                        local u76 = false;
                        local u77 = nil;
                        u77 = RunService.Heartbeat:Connect(function(p78) -- Line: 284
                            -- upvalues: math_max_ret (ref), GameSpeed (ref), u62 (ref), Attribute4 (ref), u68 (ref), u76 (ref), u77 (ref), cleanup (copy), u60 (ref), Attribute2 (ref), u73 (copy), u75 (ref), Attachment (copy), Handoff (ref), u74 (copy), Attribute6 (ref), Attribute3 (ref), setEmitting (ref), emitAll (ref), Debris (ref), Attribute5 (ref)
                            math_max_ret = math_max_ret + p78 * GameSpeed.Get();
                            local v79 = u62;
                            local v80 = Attribute4;

                            if v79 then
                                v79 = v79:FindFirstChild("Torso");
                            end;

                            local v81;

                            if v79 then
                                v81 = v79.CFrame * CFrame.new(v80 * (v79.Size.Y / 2));
                            else
                                v81 = nil;
                            end;

                            if not (v81 and u68.Parent) then
                                u77:Disconnect();
                                cleanup();
                                u60:ChiefStoneTell(u62);

                                return;
                            end;

                            if not u76 then
                                local v82 = u62;
                                local v83;

                                if v82 and (v82.Parent and not v82:GetAttribute("Dead")) then
                                    local v84 = v82:FindFirstChildOfClass("Humanoid");

                                    if v84 == nil then
                                        v83 = false;
                                    else
                                        v83 = v84.Health <= 0;
                                    end;
                                else
                                    v83 = true;
                                end;

                                if v83 then
                                    u77:Disconnect();
                                    cleanup();
                                    u60:ChiefStoneTell(u62);

                                    return;
                                end;
                            end;

                            if math_max_ret < Attribute2 then
                                u73.WorldPosition = u68.WorldPosition;

                                return;
                            end;

                            if not u75 then
                                u75 = u68.WorldPosition;
                                local v85 = (Vector3.new(0, 1, 0)).Unit:Dot(Vector3.new(0, 0, 1));
                                local v86 = math.abs(v85) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 0, 1);
                                Attachment.WorldCFrame = CFrame.fromMatrix(u75, (Vector3.new(0, 1, 0)).Unit, (Vector3.new(0, 1, 0)).Unit:Cross(v86).Unit);

                                for _, child in ipairs(Handoff.Beams:GetChildren()) do
                                    local v87 = child:Clone();
                                    v87.Archivable = false;
                                    v87.Attachment0 = Attachment;
                                    v87.Attachment1 = u73;
                                    v87.Enabled = true;
                                    v87.Parent = workspace.Terrain;
                                    table.insert(u74, {
                                        Beam = v87,
                                        Base = child.Transparency
                                    });
                                end;
                            end;

                            local v88 = u75;
                            local Position = v81.Position;
                            local v89 = Vector3.new(0, 1, 0) * Attribute6;
                            local math_clamp_ret = math.clamp((math_max_ret - Attribute2) / (Attribute3 - Attribute2), 0, 1);
                            local v90 = 1 - (1 - math_clamp_ret) ^ 2;
                            local v91 = 1 - v90;
                            local v92 = (Vector3.new(-0, -1, -0)).Unit:Dot(Vector3.new(0, 0, 1));
                            local v93 = math.abs(v92) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 0, 1);
                            u73.WorldCFrame = CFrame.fromMatrix(v88 * (v91 * v91 * v91) + (v88 + (Position - v88) * 0.3 + v89) * (3 * v91 * v91 * v90) + (v88 + (Position - v88) * 0.7 + v89 * 0.8) * (3 * v91 * v90 * v90) + Position * (v90 * v90 * v90), (Vector3.new(-0, -1, -0)).Unit, (Vector3.new(-0, -1, -0)).Unit:Cross(v93).Unit);

                            for _, v in ipairs(u74) do
                                v.Beam.CurveSize0 = Attribute6 * v90;
                                v.Beam.CurveSize1 = Attribute6 * 0.8 * v90;
                            end;

                            if math_clamp_ret >= 1 and not u76 then
                                u76 = true;
                                setEmitting(u73, false);
                                local v94 = Handoff.Land:Clone();
                                v94.Archivable = false;
                                v94.Parent = workspace.Terrain;
                                v94.WorldPosition = Position;
                                emitAll(v94);
                                Debris:AddItem(v94, 2);
                                u60:ChiefStoneTell(u62);
                            end;

                            if u76 then
                                local math_clamp_ret2 = math.clamp((math_max_ret - Attribute3) / Attribute5, 0, 1);

                                for _, v in ipairs(u74) do
                                    local v95 = {};

                                    for _, v2 in ipairs(v.Base.Keypoints) do
                                        table.insert(v95, NumberSequenceKeypoint.new(v2.Time, v2.Value + (1 - v2.Value) * math_clamp_ret2));
                                    end;

                                    v.Beam.Transparency = NumberSequence.new(v95);
                                end;

                                if math_clamp_ret2 >= 1 then
                                    u77:Disconnect();
                                    cleanup();
                                end;
                            end;
                        end);

                        return;
                    end;
                end;

                u60:ChiefStoneTell(u62);
            end);

            return;
        end;
    end;

    u60:ChiefStoneTell(u62);
end;

function v1.ChiefStoneLost(p96, p97) -- Line: 347
    -- upvalues: ReplicatedStorage (copy), u4 (copy), u2 (copy), findEnemy (copy), u3 (copy), emitAll (copy), playOnBeat (copy), GameSpeed (copy), Debris (copy)
    local ChiefStoneBearer = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefStoneBearer");

    if not ChiefStoneBearer or u4[p97] then
        return;
    end;

    u4[p97] = true;
    local Lost = ChiefStoneBearer.Lost;
    local v98 = u2[p97];
    local u99 = findEnemy("Bandit Chief");

    if u99 then
        u99 = u99:FindFirstChild("WardStone", true);
    end;

    local v100;

    if v98 and v98.Stone.Parent then
        v100 = v98.Stone.Position;
    elseif u3[p97] or not u99 then
        local Attribute = ChiefStoneBearer.Tell:GetAttribute("Offset");
        local v101;

        if p97 then
            v101 = p97:FindFirstChild("Torso");
        else
            v101 = p97;
        end;

        if v101 then
            v100 = v101.CFrame * CFrame.new(Attribute * (v101.Size.Y / 2));
        else
            v100 = nil;
        end;

        if v100 then
            v100 = v100.Position;
        end;
    else
        v100 = u99.WorldPosition;
    end;

    p96:ChiefStoneTellEnd(p97, true);

    if not v100 then
        return;
    end;

    local v102 = Lost.Break:Clone();
    v102.Archivable = false;
    v102.Parent = workspace.Terrain;
    v102.WorldPosition = v100;
    emitAll(v102);
    playOnBeat(Lost:FindFirstChild("ChiefStoneLost"), v102, 0);
    local Light = v102:FindFirstChild("Light");

    if Light then
        local Brightness = Light.Brightness;
        local Attribute = Lost:GetAttribute("FlickerStep");

        for i, v in ipairs(string.split(Lost:GetAttribute("Flicker"), ",")) do
            GameSpeed.Delay(Attribute * (i - 1), function() -- Line: 378
                -- upvalues: Light (copy), Brightness (copy), v (copy)
                if Light.Parent then
                    Light.Brightness = Brightness * tonumber(v);
                end;
            end);
        end;
    end;

    Debris:AddItem(v102, 2.5);

    if u99 then
        GameSpeed.Delay(Lost.Sputter:GetAttribute("Delay"), function() -- Line: 387
            -- upvalues: u99 (copy), Lost (copy), emitAll (ref), Debris (ref)
            if u99.Parent then
                local WorldPosition = u99.WorldPosition;
                local v103 = Lost.Sputter:Clone();
                v103.Archivable = false;
                v103.Parent = workspace.Terrain;
                v103.WorldPosition = WorldPosition;
                emitAll(v103);
                Debris:AddItem(v103, 2);
            end;
        end);
    end;
end;

local function bonePosition(p104) -- Line: 397
    if p104:IsA("Bone") then
        return p104.TransformedWorldCFrame.Position;
    end;

    return p104.WorldPosition;
end;

local function bowPoints(p105, p106) -- Line: 404
    local HumanoidRootPart = p105:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return nil;
    end;

    local StringNock = p105:FindFirstChild("StringNock", true);
    local BowRiser = p105:FindFirstChild("BowRiser", true);
    local v107;

    if StringNock then
        if StringNock:IsA("Bone") then
            v107 = StringNock.TransformedWorldCFrame.Position;
        else
            v107 = StringNock.WorldPosition;
        end;

        if not v107 then
            v107 = (HumanoidRootPart.CFrame * CFrame.new(0.6, 1, -0.6)).Position;
        end;
    else
        v107 = (HumanoidRootPart.CFrame * CFrame.new(0.6, 1, -0.6)).Position;
    end;

    local v108;

    if BowRiser then
        if BowRiser:IsA("Bone") then
            v108 = BowRiser.TransformedWorldCFrame.Position;
        else
            v108 = BowRiser.WorldPosition;
        end;

        if not v108 then
            v108 = v107 + HumanoidRootPart.CFrame.LookVector * 1.2;
        end;
    else
        v108 = v107 + HumanoidRootPart.CFrame.LookVector * 1.2;
    end;

    if p106 then
        p106 = p106:FindFirstChild("HumanoidRootPart");
    end;

    local v109;

    if p106 then
        v109 = p106.Position;
    else
        v109 = v108 + HumanoidRootPart.CFrame.LookVector * 30 - Vector3.new(0, 6, 0);
    end;

    local Unit = (v109 - v107).Unit;

    return v108 + Unit * 0.35, Unit, v107;
end;

local function stretchArrow(p110, p111) -- Line: 424
    local Shaft = p110:FindFirstChild("Shaft");

    if not (Shaft and p111) then
        return 0;
    end;

    Shaft.Size = Vector3.new(Shaft.Size.X, Shaft.Size.Y, p111);
    Shaft.CFrame = CFrame.new(0, 0, 0.18 + p111 / 2);

    for _, v in ipairs({ "FletchV", "FletchH" }) do
        local v112 = p110:FindFirstChild(v);

        if v112 then
            v112.CFrame = CFrame.new(0, 0, 0.18 + p111 - v112.Size.Z / 2 - 0.02);
        end;
    end;

    return 0.18 + p111;
end;

function v1.ChiefArcherIgnite(p113, u114, p115) -- Line: 441
    -- upvalues: ReplicatedStorage (copy), u6 (copy), u5 (copy), stretchArrow (copy), RunService (copy), bowPoints (copy), playOnBeat (copy), GameSpeed (copy), emitAll (copy), fadeLights (copy), Debris (copy)
    local ChiefFireVolley = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefFireVolley");

    if ChiefFireVolley and u114 then
        local v116;

        if u114 and (u114.Parent and not u114:GetAttribute("Dead")) then
            local v117 = u114:FindFirstChildOfClass("Humanoid");

            if v117 == nil then
                v116 = false;
            else
                v116 = v117.Health <= 0;
            end;
        else
            v116 = true;
        end;

        if not v116 then
            local os_clock_ret = os.clock();

            if u6[u114] and os_clock_ret - u6[u114] < 1 then
                if p115 and u5[u114] then
                    u5[u114].Target = p115;
                end;

                return;
            end;

            u6[u114] = os_clock_ret;
            local Ignite = ChiefFireVolley.Ignite;
            local u118 = ChiefFireVolley.Flight.Arrow:Clone();
            u118.Archivable = false;

            if not Ignite:GetAttribute("ShowNockedArrow") then
                for _, descendant in ipairs(u118:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.Transparency = 1;
                    end;
                end;
            end;

            local u119 = stretchArrow(u118, Ignite:GetAttribute("NockLength"));
            u118.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local u120 = {
                Arrow = u118,
                Target = p115
            };
            u5[u114] = u120;
            local u121 = nil;
            u121 = RunService.Heartbeat:Connect(function() -- Line: 469
                -- upvalues: u5 (ref), u114 (copy), u120 (copy), u118 (copy), u121 (ref), bowPoints (ref), u119 (copy)
                if u5[u114] ~= u120 or not u118.Parent then
                    u121:Disconnect();

                    return;
                end;

                local v122, v123, v124 = bowPoints(u114, u120.Target);

                if v122 then
                    if u119 > 0 then
                        v122 = v124 + v123 * u119 or v122;
                    end;

                    u118:PivotTo(CFrame.lookAt(v122, v122 + v123));
                end;
            end);
            local Fire = u118.PrimaryPart.Fire;
            playOnBeat(Ignite:FindFirstChild("ArcherIgnite"), u118.PrimaryPart, Ignite.ArcherIgnite:GetAttribute("Delay"));
            GameSpeed.Delay(Ignite:GetAttribute("FlareBeat"), function() -- Line: 482
                -- upvalues: u118 (copy), Ignite (copy), Fire (copy), emitAll (ref), fadeLights (ref), Debris (ref)
                if not u118.Parent then
                    return;
                end;

                local WorldPosition = Fire.WorldPosition;
                local v125 = Ignite.Flare:Clone();
                v125.Archivable = false;
                v125.Parent = workspace.Terrain;
                v125.WorldPosition = WorldPosition;
                emitAll(v125);
                fadeLights(v125, 0.6);
                Debris:AddItem(v125, 1.5);

                for _, child in ipairs(Fire:GetChildren()) do
                    if child:IsA("ParticleEmitter") or child:IsA("PointLight") then
                        child.Enabled = true;
                    end;
                end;
            end);
            GameSpeed.Delay(Ignite:GetAttribute("Release") + 0.6, function() -- Line: 496
                -- upvalues: u5 (ref), u114 (copy), u120 (copy), u118 (copy)
                if u5[u114] == u120 then
                    u5[u114] = nil;
                    u118:Destroy();
                end;
            end);
        end;
    end;
end;

local function landPoint(p126, p127, p128, p129) -- Line: 504
    local HumanoidRootPart = p126:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return nil;
    end;

    local Attribute = p129:GetAttribute("LandHigh");
    local Attribute2 = p129:GetAttribute("LandLow");
    local v130 = (p127 - (p128 + 1) / 2) * p129:GetAttribute("Spread");
    local v131 = Attribute - (Attribute - Attribute2) * ((p127 - 1) / math.max(1, p128 - 1));

    return (HumanoidRootPart.CFrame * CFrame.new(v130, v131 - 1, 0)).Position;
end;

local function feetOf(p132) -- Line: 516
    local HumanoidRootPart = p132:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return nil;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p132, workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("IgnoreFolder") or workspace };
    local v133 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -8, 0), RaycastParams_new_ret);

    return v133 and v133.Position or HumanoidRootPart.Position - Vector3.new(0, 3, 0);
end;

function v1.ChiefFireArrow(p134, u135, u136, u137, u138, p139) -- Line: 528
    -- upvalues: ReplicatedStorage (copy), GameSpeed (copy), landPoint (copy), setEmitting (copy), playOnBeat (copy), Debris (copy), RunService (copy), emitAll (copy), fadeLights (copy), feetOf (copy)
    local ChiefFireVolley = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefFireVolley");
    local Flight = ChiefFireVolley.Flight;
    local Impact = ChiefFireVolley.Impact;
    local Attribute = Flight:GetAttribute("FlightTime");
    local Attribute2 = Flight:GetAttribute("Apex");
    GameSpeed.Delay(p139, function() -- Line: 534
        -- upvalues: landPoint (ref), u136 (copy), u137 (copy), u138 (copy), Flight (copy), u135 (copy), setEmitting (ref), playOnBeat (ref), Impact (copy), GameSpeed (ref), Attribute (copy), Debris (ref), Attribute2 (copy), RunService (ref), emitAll (ref), fadeLights (ref), feetOf (ref)
        local u140 = landPoint(u136, u137, u138, Flight);

        if not u140 then
            return;
        end;

        local u141 = Flight.Arrow:Clone();
        u141.Archivable = false;
        u141:PivotTo(CFrame.lookAt(u135, u140));
        u141.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        setEmitting(u141, true);

        if u137 == 1 then
            playOnBeat(Flight:FindFirstChild("FireVolleyFlight"), u141.PrimaryPart, Flight.FireVolleyFlight:GetAttribute("Delay"));
        end;

        local FireArrowImpact = Impact:FindFirstChild("FireArrowImpact");
        local v142 = GameSpeed.Time(Attribute) + 4;
        local Attachment = Instance.new("Attachment");
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = u140;
        Debris:AddItem(Attachment, v142);
        playOnBeat(FireArrowImpact, Attachment, Attribute, u137 > 1 and 0.7 or nil);

        local function at(p143) -- Line: 548
            -- upvalues: u135 (ref), u140 (copy), Attribute2 (ref)
            return u135:Lerp(u140, p143) + Vector3.new(0, 1, 0) * (Attribute2 * 4 * p143 * (1 - p143));
        end;

        local u144 = 0;
        local u145 = nil;
        u145 = RunService.Heartbeat:Connect(function(p146) -- Line: 553
            -- upvalues: u144 (ref), GameSpeed (ref), Attribute (ref), u135 (ref), u140 (copy), Attribute2 (ref), u141 (copy), u145 (ref), setEmitting (ref), Debris (ref), Impact (ref), emitAll (ref), fadeLights (ref), feetOf (ref), u136 (ref)
            u144 = u144 + p146 * GameSpeed.Get();
            local math_clamp_ret = math.clamp(u144 / Attribute, 0, 1);
            local v147 = u135:Lerp(u140, math_clamp_ret) + Vector3.new(0, 1, 0) * (Attribute2 * 4 * math_clamp_ret * (1 - math_clamp_ret));
            local math_min_ret = math.min(1, math_clamp_ret + 0.02);
            local v148 = u135:Lerp(u140, math_min_ret) + Vector3.new(0, 1, 0) * (Attribute2 * 4 * math_min_ret * (1 - math_min_ret));

            if (v148 - v147).Magnitude > 0.001 then
                u141:PivotTo(CFrame.lookAt(v147, v148));
            end;

            if math_clamp_ret < 1 then
                return;
            end;

            u145:Disconnect();
            setEmitting(u141, false);

            for _, descendant in ipairs(u141:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Transparency = 1;
                end;
            end;

            Debris:AddItem(u141, 1.8);
            local v149 = (u135 - u140) * Vector3.new(1, 0, 1);
            local Burst = Impact.Burst;
            local v150 = u140 + (v149.Magnitude > 0 and v149.Unit or Vector3.new(0, 0, 0)) * Impact:GetAttribute("TowardArcher");
            local v151 = Burst:Clone();
            v151.Archivable = false;
            v151.Parent = workspace.Terrain;
            v151.WorldPosition = v150;
            emitAll(v151);
            fadeLights(v151, Impact:GetAttribute("LightFade"));
            Debris:AddItem(v151, 2);
            local v152 = feetOf(u136);

            if v152 then
                local Attribute3 = Impact:GetAttribute("LickJitter");
                local v153 = (math.random() * 2 - 1) * Attribute3;
                local Attribute4 = Impact.Ground:GetAttribute("Lift");
                local v154 = (math.random() * 2 - 1) * Attribute3;
                local Vector3_new_ret = Vector3.new(v153, Attribute4, v154);
                local v155 = Impact.Ground:Clone();
                v155.Archivable = false;
                v155.Parent = workspace.Terrain;
                v155.WorldPosition = v152 + Vector3_new_ret;
                emitAll(v155);
                Debris:AddItem(v155, 2.5);
            end;
        end);
    end);
end;

function v1.ChiefFireVolley(p156, p157) -- Line: 590
    -- upvalues: ReplicatedStorage (copy), findEnemy (copy), u5 (copy), bowPoints (copy), GameSpeed (copy)
    local ChiefFireVolley = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefFireVolley");

    if not ChiefFireVolley then
        return;
    end;

    local v158 = typeof(p157) == "Instance" and { p157 } or p157;
    local Flight = ChiefFireVolley.Flight;
    local u159 = findEnemy("Palisade Archer");
    local v160 = v158[1] and v158[1]:FindFirstChild("HumanoidRootPart");

    if v160 and p156.PlaySoundOnBeat then
        p156:PlaySoundOnBeat("ArrowWhizz", v160, Flight:GetAttribute("WhizzBeat") or 0.2);
    end;

    local Attribute = Flight:GetAttribute("Count");
    local Attribute2 = Flight:GetAttribute("Stagger");
    local Attribute3 = Flight:GetAttribute("FlightTime");
    local v161 = (Flight:GetAttribute("LandAt") or Attribute3) - Attribute3;
    local math_max_ret = math.max(0, v161);
    local u162;

    if u159 then
        u162 = u5[u159];
    else
        u162 = u159;
    end;

    for _, v in ipairs(v158) do
        local v163;

        if u159 then
            if u162 then
                u162.Target = v;
            end;

            v163 = bowPoints(u159, v);
        else
            v163 = nil;
        end;

        local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

        if not v163 and HumanoidRootPart then
            v163 = HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * 30 + Vector3.new(0, 10, 0);
        end;

        if v163 then
            local v164 = v;

            for i = 1, Attribute do
                p156:ChiefFireArrow(v163, v164, i, Attribute, math_max_ret + (i - 1) * Attribute2);
                local _ = i;
            end;
        end;
    end;

    if u162 then
        GameSpeed.Delay(math_max_ret, function() -- Line: 628
            -- upvalues: u5 (ref), u159 (copy), u162 (copy)
            if u5[u159] == u162 then
                u5[u159] = nil;
                u162.Arrow:Destroy();
            end;
        end);
    end;
end;

local function stageOf(...) -- Line: 637
    for i = select("#", ...), 1, -1 do
        local v165 = select(i, ...);

        if type(v165) == "string" then
            return v165, i;
        end;

        local _ = i;
    end;

    return nil;
end;

local function chainHook(p166, p167, u168) -- Line: 647
    local u169 = p166[p167];

    p166[p167] = function(...) -- Line: 649
        -- upvalues: u169 (copy), u168 (copy)
        if u169 then
            u169(...);
        end;

        u168(...);
    end;
end;

function v1.ChiefDreadWatch(u170) -- Line: 657
    -- upvalues: stageOf (copy), u7 (copy), ReplicatedStorage (copy), GameSpeed (copy), u3 (copy), u2 (copy), findEnemy (copy), RunService (copy)
    local v171 = u170.SkillHooks or getmetatable(u170) and getmetatable(u170).SkillHooks;

    if v171 then
        local function u174(...) -- Line: 660
            -- upvalues: stageOf (ref), u7 (ref), u170 (copy)
            if stageOf(...) ~= "Burst" then
                return;
            end;

            for i in pairs(u7) do
                local v172;

                if i and (i.Parent and not i:GetAttribute("Dead")) then
                    local v173 = i:FindFirstChildOfClass("Humanoid");

                    if v173 == nil then
                        v172 = false;
                    else
                        v172 = v173.Health <= 0;
                    end;
                else
                    v172 = true;
                end;

                if v172 then
                    u170:ChiefStoneLost(i);
                else
                    u7[i] = nil;
                    u170:ChiefStoneTellEnd(i);
                end;
            end;
        end;

        local ChiefShatterWard = v171.ChiefShatterWard;

        function v171.ChiefShatterWard(...) -- Line: 649
            -- upvalues: ChiefShatterWard (copy), u174 (copy)
            if ChiefShatterWard then
                ChiefShatterWard(...);
            end;

            u174(...);
        end;
    end;

    local DomainVolley = u170.DomainVolley;

    function u170.DomainVolley(p175, p176, p177, ...) -- Line: 676
        -- upvalues: DomainVolley (copy)
        if p177 == true then
            return p175:ChiefFireVolley(p176);
        end;

        if DomainVolley then
            return DomainVolley(p175, p176, p177, ...);
        end;
    end;

    local u178 = nil;
    pcall(function() -- Line: 686
        -- upvalues: ReplicatedStorage (ref), u178 (ref)
        local AnimationData = require(ReplicatedStorage.Data.AnimationData);
        u178 = string.match(tostring(AnimationData.RangerQuickShot), "%d+");
    end);

    local function markedHero() -- Line: 691
        local Players = workspace:FindFirstChild("Players");

        if not Players then
            return nil;
        end;

        for _, child in ipairs(Players:GetChildren()) do
            if child:GetAttribute("DomainMark") then
                return child;
            end;
        end;

        return nil;
    end;

    local function watchArcher(u179) -- Line: 704
        -- upvalues: ReplicatedStorage (ref), u178 (ref), u170 (copy), markedHero (copy)
        local Humanoid = u179:WaitForChild("Humanoid", 5);

        if Humanoid then
            Humanoid = Humanoid:WaitForChild("Animator", 5);
        end;

        if not Humanoid then
            return;
        end;

        local u180 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefFireVolley") and ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefFireVolley").Ignite:GetAttribute("Animation") or "QuickShot";
        Humanoid.AnimationPlayed:Connect(function(p181) -- Line: 711
            -- upvalues: u180 (copy), u178 (ref), u170 (ref), u179 (copy), markedHero (ref)
            local Animation = p181.Animation;
            local v182;

            if Animation then
                v182 = string.match(Animation.AnimationId, "%d+");
            else
                v182 = Animation;
            end;

            local string_find_ret = string.find(p181.Name, u180, 1, true);

            if string_find_ret then
                Animation = string_find_ret;
            elseif Animation then
                Animation = string.find(Animation.Name, u180, 1, true);
            end;

            if Animation or u178 and v182 == u178 then
                u170:ChiefArcherIgnite(u179, (markedHero()));
            end;
        end);
    end;

    local function lostSoon(u183) -- Line: 721
        -- upvalues: GameSpeed (ref), u7 (ref), u170 (copy)
        GameSpeed.Delay(0.4, function() -- Line: 722
            -- upvalues: u7 (ref), u183 (copy), u170 (ref)
            if u7[u183] then
                u170:ChiefStoneLost(u183);
            end;
        end);
    end;

    local function watchBearer(u184) -- Line: 729
        -- upvalues: u7 (ref), u3 (ref), u2 (ref), findEnemy (ref), GameSpeed (ref), u170 (copy)
        local function refresh() -- Line: 730
            -- upvalues: u184 (copy), u7 (ref), u3 (ref), u2 (ref), findEnemy (ref), GameSpeed (ref), u170 (ref)
            local v185 = u184:GetAttribute("StoneBearer") == true;
            local Attribute = u184:GetAttribute("StoneHandAt");

            if v185 then
                u7[u184] = true;
            end;

            if v185 and Attribute then
                local v186 = u184;
                local v187;

                if v186 and (v186.Parent and not v186:GetAttribute("Dead")) then
                    local v188 = v186:FindFirstChildOfClass("Humanoid");

                    if v188 == nil then
                        v187 = false;
                    else
                        v187 = v188.Health <= 0;
                    end;
                else
                    v187 = true;
                end;

                if v187 then
                    if not v185 and u7[u184] then
                        task.delay(0.2, function() -- Line: 748
                            -- upvalues: u184 (ref), u7 (ref), u170 (ref)
                            local v189 = u184;
                            local v190;

                            if v189 and (v189.Parent and not v189:GetAttribute("Dead")) then
                                local v191 = v189:FindFirstChildOfClass("Humanoid");

                                if v191 == nil then
                                    v190 = false;
                                else
                                    v190 = v191.Health <= 0;
                                end;
                            else
                                v190 = true;
                            end;

                            if not v190 and u184:GetAttribute("StoneBearer") ~= true then
                                u7[u184] = nil;
                                u170:ChiefStoneTellEnd(u184);
                            end;
                        end);
                    end;
                elseif not (u3[u184] or u2[u184]) then
                    local v192 = findEnemy("Bandit Chief");
                    local v193 = workspace:GetServerTimeNow() - Attribute;
                    local v194 = math.max(0, v193) * GameSpeed.Get();

                    if v192 then
                        u170:ChiefStoneHandoff(v192, u184, v194);

                        return;
                    end;

                    u3[u184] = true;
                    u170:ChiefStoneTell(u184);
                end;
            elseif not v185 and u7[u184] then
                task.delay(0.2, function() -- Line: 748
                    -- upvalues: u184 (ref), u7 (ref), u170 (ref)
                    local v189 = u184;
                    local v190;

                    if v189 and (v189.Parent and not v189:GetAttribute("Dead")) then
                        local v191 = v189:FindFirstChildOfClass("Humanoid");

                        if v191 == nil then
                            v190 = false;
                        else
                            v190 = v191.Health <= 0;
                        end;
                    else
                        v190 = true;
                    end;

                    if not v190 and u184:GetAttribute("StoneBearer") ~= true then
                        u7[u184] = nil;
                        u170:ChiefStoneTellEnd(u184);
                    end;
                end);
            end;
        end;

        u184:GetAttributeChangedSignal("StoneBearer"):Connect(refresh);
        u184:GetAttributeChangedSignal("StoneHandAt"):Connect(refresh);
        u184:GetAttributeChangedSignal("Dead"):Connect(function() -- Line: 758
            -- upvalues: u184 (copy), GameSpeed (ref), u7 (ref), u170 (ref)
            if u184:GetAttribute("Dead") then
                local u195 = u184;
                GameSpeed.Delay(0.4, function() -- Line: 722
                    -- upvalues: u7 (ref), u195 (copy), u170 (ref)
                    if u7[u195] then
                        u170:ChiefStoneLost(u195);
                    end;
                end);
            end;
        end);
        local v196 = u184:FindFirstChildOfClass("Humanoid");

        if v196 then
            v196.Died:Connect(function() -- Line: 765
                -- upvalues: u184 (copy), GameSpeed (ref), u7 (ref), u170 (ref)
                local u197 = u184;
                GameSpeed.Delay(0.4, function() -- Line: 722
                    -- upvalues: u7 (ref), u197 (copy), u170 (ref)
                    if u7[u197] then
                        u170:ChiefStoneLost(u197);
                    end;
                end);
            end);
        end;

        u184.AncestryChanged:Connect(function() -- Line: 769
            -- upvalues: u184 (copy), u170 (ref)
            if not u184.Parent then
                u170:ChiefStoneTellEnd(u184, true);
            end;
        end);
        refresh();
    end;

    local function track(p198) -- Line: 777
        -- upvalues: watchArcher (copy), watchBearer (copy)
        if not p198:IsA("Model") then
            return;
        end;

        local v199;

        if p198:IsA("Model") then
            v199 = p198:GetAttribute("Name") == "Palisade Archer" and true or string.sub(p198.Name, 1, 15) == "Palisade Archer";
        else
            v199 = false;
        end;

        if v199 then
            task.spawn(watchArcher, p198);
        end;

        watchBearer(p198);
    end;

    task.spawn(function() -- Line: 787
        -- upvalues: watchArcher (copy), watchBearer (copy), track (copy)
        local Enemies = workspace:WaitForChild("Enemies");

        for _, child in ipairs(Enemies:GetChildren()) do
            if child:IsA("Model") then
                local v200;

                if child:IsA("Model") then
                    v200 = child:GetAttribute("Name") == "Palisade Archer" and true or string.sub(child.Name, 1, 15) == "Palisade Archer";
                else
                    v200 = false;
                end;

                if v200 then
                    task.spawn(watchArcher, child);
                end;

                watchBearer(child);
            end;
        end;

        Enemies.ChildAdded:Connect(track);
    end);
    RunService.Heartbeat:Connect(function(p201) -- Line: 795
        -- upvalues: ReplicatedStorage (ref), u2 (ref), GameSpeed (ref)
        local ChiefStoneBearer = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("ChiefStoneBearer");

        if not ChiefStoneBearer or next(u2) == nil then
            return;
        end;

        local Attribute = ChiefStoneBearer.Tell:GetAttribute("PulseTime");
        local Attribute2 = ChiefStoneBearer.Tell:GetAttribute("GlintEvery");

        for _, v in pairs(u2) do
            v.Clock = v.Clock + p201 * GameSpeed.Get();

            if v.Light then
                v.Light.Brightness = v.Base * (math.sin(v.Clock * 2 * 3.141592653589793 / Attribute) * 0.15 + 0.85);
            end;

            if v.Glint and v.Clock >= v.NextGlint then
                v.NextGlint = v.Clock + Attribute2;
                v.Glint:Emit(1);
            end;
        end;
    end);
end;

return v1;
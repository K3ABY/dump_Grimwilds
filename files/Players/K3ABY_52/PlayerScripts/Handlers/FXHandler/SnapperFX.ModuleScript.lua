-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(176, 214, 120);
local v1 = {};

local function attachmentPosition(p2, p3) -- Line: 17
    local v4;

    if p2 then
        v4 = p2:FindFirstChild(p3, true);
    else
        v4 = p2;
    end;

    if v4 and v4:IsA("Attachment") then
        return v4.WorldPosition;
    end;

    if p2 then
        p2 = p2:FindFirstChild("HumanoidRootPart");
    end;

    if p2 then
        p2 = p2.Position;
    end;

    return p2;
end;

local function setEmitters(p5, p6) -- Line: 26
    for _, descendant in ipairs(p5:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p6;
        end;
    end;
end;

local function carrierPart(p7) -- Line: 34
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = p7;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Part;
end;

local function fly(p8, u9, u10, u11, u12) -- Line: 47
    -- upvalues: setEmitters (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), RunService (copy)
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    Part.CFrame = CFrame.new(u9);
    local u13 = p8:Clone();
    u13.Parent = Part;
    setEmitters(u13, true);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 7;
    PointLight.Brightness = 1.2;
    PointLight.Parent = Part;
    local u14 = GameSpeed.Clock();
    local u15 = nil;
    u15 = RunService.RenderStepped:Connect(function() -- Line: 60
        -- upvalues: GameSpeed (ref), u14 (copy), u11 (copy), u10 (copy), u9 (copy), Part (copy), u12 (copy), u15 (ref), setEmitters (ref), u13 (copy), PointLight (copy)
        local v16 = (GameSpeed.Clock() - u14) / u11;
        local math_clamp_ret = math.clamp(v16, 0, 1);
        local v17 = math_clamp_ret * 0.55 + math_clamp_ret * math_clamp_ret * 0.45;
        local v18 = u10() or u9;
        local CFrame_new = CFrame.new;
        local v19 = u9:Lerp(v18, v17);
        local v20 = math.sin(3.141592653589793 * v17) * u12;
        Part.CFrame = CFrame_new(v19 + Vector3.new(0, v20, 0));

        if math_clamp_ret >= 1 then
            u15:Disconnect();
            setEmitters(u13, false);
            PointLight.Enabled = false;
            game.Debris:AddItem(Part, 1);
        end;
    end);
end;

function v1.SnapperShelter(u21, u22, u23) -- Line: 74
    -- upvalues: FX (copy), GameSpeed (copy), fly (copy)
    u21:SkillEffect("SnapperShelter", u22, u23);
    local SnapperCarrier = FX.Skills:FindFirstChild("SnapperCarrier");

    if not (SnapperCarrier and (u23 and u23 ~= u22)) then
        return;
    end;

    GameSpeed.Delay(0.86, function() -- Line: 80
        -- upvalues: u22 (copy), u21 (copy), u23 (copy), fly (ref), SnapperCarrier (copy)
        local v24 = u22;
        local v25;

        if v24 then
            v25 = v24:FindFirstChild("ShellTop", true);
        else
            v25 = v24;
        end;

        if v25 and v25:IsA("Attachment") then
            v24 = v25.WorldPosition;
        else
            if v24 then
                v24 = v24:FindFirstChild("HumanoidRootPart");
            end;

            if v24 then
                v24 = v24.Position;
            end;
        end;

        local u26 = u21:BodyPart(u23);

        if not (v24 and (u26 and u26.Parent)) then
            return;
        end;

        fly(SnapperCarrier.Moss, v24, function() -- Line: 86
            -- upvalues: u26 (copy)
            return u26.Parent and u26.Position;
        end, 0.24, 1.6);
    end);
end;

function v1.SnapperIntercept(u27, u28, u29) -- Line: 92
    -- upvalues: FX (copy), GameSpeed (copy), fly (copy)
    u27:SkillEffect("SnapperIntercept", u28, u29);
    local SnapperCarrier = FX.Skills:FindFirstChild("SnapperCarrier");

    if not (SnapperCarrier and (u29 and u28)) then
        return;
    end;

    GameSpeed.Delay(0.24, function() -- Line: 98
        -- upvalues: u27 (copy), u29 (copy), u28 (copy), fly (ref), SnapperCarrier (copy)
        local v30 = u27:BodyPart(u29);

        if not (v30 and (v30.Parent and u28.Parent)) then
            return;
        end;

        fly(SnapperCarrier.Moss, v30.Position, function() -- Line: 103
            -- upvalues: u28 (ref)
            local v31 = u28;
            local v32;

            if v31 then
                v32 = v31:FindFirstChild("Chest", true);
            else
                v32 = v31;
            end;

            if v32 and v32:IsA("Attachment") then
                return v32.WorldPosition;
            end;

            if v31 then
                v31 = v31:FindFirstChild("HumanoidRootPart");
            end;

            if v31 then
                v31 = v31.Position;
            end;

            return v31;
        end, 0.26, 0.9);
    end);
end;

function v1.ShelteredAura(u33, u34) -- Line: 109
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy), setEmitters (copy)
    u33.ShelteredAuras = u33.ShelteredAuras or {};
    local u35;

    if u34 then
        u35 = u34:FindFirstChild("HumanoidRootPart");
    else
        u35 = u34;
    end;

    local SnapperCarrier = FX.Skills:FindFirstChild("SnapperCarrier");

    if SnapperCarrier then
        SnapperCarrier = SnapperCarrier:FindFirstChild("Aura");
    end;

    if u33.ShelteredAuras[u34] or not (u35 and SnapperCarrier) then
        return;
    end;

    local _, v36 = u34:GetBoundingBox();
    local v37 = math.max(v36.X, v36.Z) * 0.8;
    local math_clamp_ret = math.clamp(v37, 2.4, 6);
    local u38 = u35.Position.Y - u33:GroundCFrame(u35, { u34 }).Position.Y;
    local Vector3_new_ret = Vector3.new(math_clamp_ret, 0.1, math_clamp_ret);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3_new_ret;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    Part.CFrame = CFrame.new(u35.Position - Vector3.new(0, u38 - 0.12, 0));

    for _, child in ipairs(SnapperCarrier:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            local v39 = child:Clone();
            v39.Rate = child.Rate * math_clamp_ret / 2.4;
            v39.Parent = Part;
            v39.Enabled = true;
        end;
    end;

    u33.ShelteredAuras[u34] = Part;
    local u40 = GameSpeed.Clock();
    local u41 = false;
    local u42 = nil;
    u42 = RunService.Heartbeat:Connect(function() -- Line: 134
        -- upvalues: u34 (copy), u35 (copy), u41 (ref), Part (copy), u38 (copy), GameSpeed (ref), u40 (copy), u42 (ref), setEmitters (ref), u33 (copy)
        local v43 = u34.Parent and (u35.Parent and (u34:GetAttribute("Sheltered") and not u34:GetAttribute("Dead"))) and true or false;

        if v43 then
            u41 = true;
            Part.CFrame = CFrame.new(u35.Position - Vector3.new(0, u38 - 0.12, 0));
        end;

        if not (u34.Parent and (v43 or not u41 and GameSpeed.Clock() - u40 <= 2)) then
            u42:Disconnect();
            setEmitters(Part, false);
            game.Debris:AddItem(Part, 1.5);
            u33.ShelteredAuras[u34] = nil;
        end;
    end);
end;

function v1.SnapperStatus(p44, p45, p46) -- Line: 149
    if p46 == "Sheltered" then
        p44:ShelteredAura(p45);
    end;
end;

return v1;
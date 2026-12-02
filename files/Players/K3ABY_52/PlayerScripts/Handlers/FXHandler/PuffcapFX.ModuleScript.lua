-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(190, 150, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(170, 240, 140);
local v1 = {};

local function attachmentPosition(p2, p3) -- Line: 16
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

local function setEmitters(p5, p6) -- Line: 25
    for _, descendant in ipairs(p5:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p6;
        end;
    end;
end;

local function fly(p7, u8, u9, u10, u11, p12, u13) -- Line: 33
    -- upvalues: setEmitters (copy), GameSpeed (copy), RunService (copy)
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(u8);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u14 = p7:Clone();
    u14.Parent = Part;
    setEmitters(u14, true);
    local u15;

    if p12 then
        u15 = Instance.new("PointLight");
        u15.Color = p12;
        u15.Range = 8;
        u15.Brightness = 1.4;
        u15.Parent = Part;
    else
        u15 = nil;
    end;

    local u16 = GameSpeed.Clock();
    local u17 = nil;
    u17 = RunService.RenderStepped:Connect(function() -- Line: 57
        -- upvalues: GameSpeed (ref), u16 (copy), u10 (copy), u8 (copy), u9 (copy), u11 (copy), Part (copy), u17 (ref), setEmitters (ref), u14 (copy), u15 (ref), u13 (copy)
        local v18 = (GameSpeed.Clock() - u16) / u10;
        local math_clamp_ret = math.clamp(v18, 0, 1);
        local v19 = math_clamp_ret * 0.6 + math_clamp_ret * math_clamp_ret * 0.4;
        local v20 = u8:Lerp(u9(), v19);
        local v21 = math.sin(3.141592653589793 * v19) * u11;
        local v22 = v20 + Vector3.new(0, v21, 0);
        Part.CFrame = CFrame.new(v22);

        if math_clamp_ret >= 1 then
            u17:Disconnect();
            setEmitters(u14, false);

            if u15 then
                u15.Enabled = false;
            end;

            game.Debris:AddItem(Part, 1);

            if u13 then
                u13();
            end;
        end;
    end);
end;

function v1.PuffcapPuff(u23, u24, u25) -- Line: 76
    -- upvalues: FX (copy), GameSpeed (copy), fly (copy), Color3_fromRGB_ret (copy)
    u23:SkillEffect("PuffcapPuff", u24, u25);
    local PuffcapCarrier = FX.Skills:FindFirstChild("PuffcapCarrier");

    if not (PuffcapCarrier and u25) then
        return;
    end;

    GameSpeed.Delay(0.62, function() -- Line: 82
        -- upvalues: u24 (copy), u23 (copy), u25 (copy), fly (ref), PuffcapCarrier (copy), Color3_fromRGB_ret (ref)
        local v26 = u24;
        local v27;

        if v26 then
            v27 = v26:FindFirstChild("Mouth", true);
        else
            v27 = v26;
        end;

        if v27 and v27:IsA("Attachment") then
            v26 = v27.WorldPosition;
        else
            if v26 then
                v26 = v26:FindFirstChild("HumanoidRootPart");
            end;

            if v26 then
                v26 = v26.Position;
            end;
        end;

        local u28 = u23:BodyPart(u25);

        if not (v26 and (u28 and u28.Parent)) then
            return;
        end;

        fly(PuffcapCarrier.Poison, v26, function() -- Line: 88
            -- upvalues: u28 (copy)
            return u28.Position;
        end, 0.38, 0.7, Color3_fromRGB_ret);
    end);
end;

function v1.PuffcapMend(u29, u30, p31) -- Line: 94
    -- upvalues: FX (copy), GameSpeed (copy), fly (copy), Color3_fromRGB_ret2 (copy)
    local u32 = p31 or u30;
    u29:SkillEffect("PuffcapMend", u30, u32);
    local PuffcapCarrier = FX.Skills:FindFirstChild("PuffcapCarrier");

    if not PuffcapCarrier or u32 == u30 then
        return;
    end;

    GameSpeed.Delay(1, function() -- Line: 101
        -- upvalues: u30 (copy), u29 (copy), u32 (ref), fly (ref), PuffcapCarrier (copy), Color3_fromRGB_ret2 (ref)
        local v33 = u30;
        local v34;

        if v33 then
            v34 = v33:FindFirstChild("Vents", true);
        else
            v34 = v33;
        end;

        if v34 and v34:IsA("Attachment") then
            v33 = v34.WorldPosition;
        else
            if v33 then
                v33 = v33:FindFirstChild("HumanoidRootPart");
            end;

            if v33 then
                v33 = v33.Position;
            end;
        end;

        local u35 = u29:BodyPart(u32);

        if not (v33 and (u35 and u35.Parent)) then
            return;
        end;

        fly(PuffcapCarrier.Heal, v33, function() -- Line: 107
            -- upvalues: u35 (copy)
            return u35.Position;
        end, 0.45, 1.6, Color3_fromRGB_ret2);
    end);
end;

function v1.PuffcapBurst(p36, p37, p38) -- Line: 113
    -- upvalues: FX (copy), GameSpeed (copy), fly (copy)
    p36:SkillEffect("PuffcapBurst", p37);
    local PuffcapCarrier = FX.Skills:FindFirstChild("PuffcapCarrier");
    local v39;

    if p37 then
        v39 = p37:FindFirstChild("HumanoidRootPart");
    else
        v39 = p37;
    end;

    if not (PuffcapCarrier and v39) then
        return;
    end;

    local u40 = p36:GroundCFrame(v39, { p37 }).Position + Vector3.new(0, 1, 0);

    for i, v in ipairs(p38 or {}) do
        local u41 = v.Character and v.Character:FindFirstChild("HumanoidRootPart");

        if u41 then
            local u42 = v.Spared and 0.72 or 1;
            GameSpeed.Delay(0.1 + i * 0.05, function() -- Line: 125
                -- upvalues: fly (ref), PuffcapCarrier (copy), u40 (copy), u41 (copy), u42 (copy)
                fly(PuffcapCarrier.Drift, u40, function() -- Line: 126
                    -- upvalues: u40 (ref), u41 (ref), u42 (ref)
                    return u40:Lerp(u41.Position - Vector3.new(0, 1.2, 0), u42);
                end, 0.5, 0.3);
            end);
        end;
    end;
end;

return v1;
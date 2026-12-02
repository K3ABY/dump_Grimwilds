-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local v1 = {};

local function attachmentPosition(p2, p3) -- Line: 13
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

local function cloneKnot(p5) -- Line: 22
    local v6;

    if p5 then
        v6 = p5:FindFirstChild("Knot");
    else
        v6 = p5;
    end;

    if not (v6 and v6:IsA("BasePart")) then
        return nil;
    end;

    local Model = Instance.new("Model");
    Model.Name = "KnurlingThrownKnot";
    local v7 = { v6 };
    local v8 = {};

    for _, descendant in ipairs(p5:GetDescendants()) do
        if descendant:IsA("Weld") and (descendant.Part0 == v6 and descendant.Part1) then
            table.insert(v7, descendant.Part1);
        end;
    end;

    for _, v in ipairs(v7) do
        local v9 = v:Clone();
        local v10 = v;

        for _, child in ipairs(v9:GetChildren()) do
            if not child:IsA("SurfaceAppearance") then
                child:Destroy();
            end;
        end;

        v9.Anchored = true;
        v9.CanCollide = false;
        v9.CanQuery = false;
        v9.CanTouch = false;
        v9.Massless = true;
        v9.Size = v10.Size * 0.85;
        v9.Transparency = 1;
        v9.Parent = Model;
        local v11 = {
            Part = v9,
            Offset = v6.CFrame:ToObjectSpace(v10.CFrame),
            Visible = v10.Transparency < 1 and 0 or 1
        };
        table.insert(v8, v11);
    end;

    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Model, v8;
end;

local function place(p12, p13) -- Line: 57
    for _, v in ipairs(p12) do
        local Offset = v.Offset;
        v.Part.CFrame = p13 * (CFrame.new(Offset.Position * 0.85) * Offset.Rotation);
    end;
end;

local function show(p14) -- Line: 64
    for _, v in ipairs(p14) do
        v.Part.Transparency = v.Visible;
    end;
end;

function v1.KnurlingHurl(u15, u16, u17, u18) -- Line: 70
    -- upvalues: cloneKnot (copy), GameSpeed (copy), RunService (copy), place (copy)
    u15:SkillEffect("KnurlingHurl", u16, u17);
    local u19, u20 = cloneKnot(u16);

    if not u19 then
        return;
    end;

    local HumanoidRootPart = u16:FindFirstChild("HumanoidRootPart");
    local u21 = GameSpeed.Clock();
    local u22 = nil;
    local u23 = nil;
    local u24 = nil;
    local u25 = nil;
    u25 = RunService.Heartbeat:Connect(function() -- Line: 80
        -- upvalues: GameSpeed (ref), u21 (copy), HumanoidRootPart (copy), u19 (copy), u25 (ref), u22 (ref), u20 (copy), u16 (copy), place (ref), u23 (ref), u24 (ref), u17 (copy), u15 (copy), u18 (copy)
        local v26 = GameSpeed.Clock() - u21;

        if not (HumanoidRootPart and (HumanoidRootPart.Parent and u19.Parent)) then
            u25:Disconnect();
            u19:Destroy();

            return;
        end;

        if v26 < 0.7 then
            return;
        end;

        if not u22 then
            for _, v in ipairs(u20) do
                v.Part.Transparency = v.Visible;
            end;

            local v27 = u16;
            local v28;

            if v27 then
                v28 = v27:FindFirstChild("Hand", true);
            else
                v28 = v27;
            end;

            if v28 and v28:IsA("Attachment") then
                v27 = v28.WorldPosition;
            else
                if v27 then
                    v27 = v27:FindFirstChild("HumanoidRootPart");
                end;

                if v27 then
                    v27 = v27.Position;
                end;
            end;

            if v26 < 1.2 then
                place(u20, CFrame.new(v27) * HumanoidRootPart.CFrame.Rotation * CFrame.Angles(v26 * 2, 0, 0));

                return;
            end;

            u22 = true;
            u23 = v27;
            u24 = HumanoidRootPart.CFrame.Rotation;
        end;

        local v29 = u17 and u15:BodyPart(u17);
        local v30 = v29 and (v29.Parent and v29.Position) or u23 + HumanoidRootPart.CFrame.LookVector * 8;
        local math_clamp_ret = math.clamp((v26 - 1.2) / 0.52, 0, 1);
        local v31 = math_clamp_ret * 0.7 + math_clamp_ret * math_clamp_ret * 0.3;
        local v32 = u23:Lerp(v30, v31);
        local v33 = math.sin(3.141592653589793 * v31) * 2.4;
        local v34 = v32 + Vector3.new(0, v33, 0);
        place(u20, CFrame.new(v34) * u24 * CFrame.Angles(-(v26 - 1.2) * 9, 0, 0));

        if math_clamp_ret >= 1 then
            u25:Disconnect();
            u19:Destroy();

            if u17 then
                u15:SkillEffect("KnurlingKnotburst", u16, u17, "Burst");
            end;

            for _, v in ipairs(u18 or {}) do
                u15:SkillEffect("KnurlingKnotburst", u16, v, "Splinter");
            end;
        end;
    end);
end;

return v1;
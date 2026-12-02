-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(115, 255, 40);
local Color3_fromRGB_ret2 = Color3.fromRGB(46, 42, 38);
local v1 = {
    SkillHooks = {}
};
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = setmetatable({}, {
    __mode = "k"
});
local u7 = setmetatable({}, {
    __mode = "k"
});
local u8 = setmetatable({}, {
    __mode = "k"
});

local function boss() -- Line: 19
    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        if v.Name:sub(1, 6) == "HexMaw" and v:FindFirstChild("HumanoidRootPart") then
            return v;
        end;
    end;
end;

local function heroes() -- Line: 28
    local Players = workspace:FindFirstChild("Players");
    local v9 = {};

    for _, v in ipairs(Players and Players:GetChildren() or {}) do
        if v:FindFirstChild("HumanoidRootPart") then
            table.insert(v9, v);
        end;
    end;

    local Allies = workspace:FindFirstChild("Allies");

    for _, v in ipairs(Allies and Allies:GetChildren() or {}) do
        if v:FindFirstChild("HumanoidRootPart") then
            table.insert(v9, v);
        end;
    end;

    return v9;
end;

local function anchorPart(p10, p11) -- Line: 45
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part");
    Part.Name = "HexFX";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p10;
    Part.Parent = workspace;
    Debris:AddItem(Part, p11 or 4);

    return Part;
end;

local function emit(p12, p13, p14, p15) -- Line: 60
    -- upvalues: FX (copy), Debris (copy), GameSpeed (copy)
    local v16 = FX;

    for i in string.gmatch(p12, "[^%.]+") do
        if v16 then
            v16 = v16:FindFirstChild(i);
        end;
    end;

    if not v16 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "HexFX";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p13;
    Part.Parent = workspace;
    Debris:AddItem(Part, 5);
    local v17 = v16:Clone();

    if v17:IsA("BasePart") then
        for _, child in ipairs(v17:GetChildren()) do
            child.Parent = Part;
        end;

        v17:Destroy();
    else
        v17.Parent = Part;
    end;

    for _, descendant in ipairs(Part:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            if p15 then
                descendant.Color = ColorSequence.new(p15);
            end;

            local u18;

            if p14 and p14 ~= 1 then
                u18 = descendant;
                local v19 = {};

                for _, v in ipairs(descendant.Size.Keypoints) do
                    table.insert(v19, NumberSequenceKeypoint.new(v.Time, v.Value * p14, v.Envelope * p14));
                end;

                u18.Size = NumberSequence.new(v19);
            else
                u18 = descendant;
            end;

            u18.Enabled = false;
            local u20 = u18:GetAttribute("EmitCount") or 18;
            local Attribute = u18:GetAttribute("EmitDelay");

            if u20 > 0 then
                if Attribute and Attribute > 0 then
                    task.delay(GameSpeed.Time(Attribute), function() -- Line: 95
                        -- upvalues: u18 (copy), u20 (copy)
                        if u18.Parent then
                            u18:Emit(u20);
                        end;
                    end);
                else
                    u18:Emit(u20);
                end;
            end;
        end;
    end;
end;

local function playSound(p21, u22, p23) -- Line: 108
    -- upvalues: FX (copy), Debris (copy)
    local u24 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild(p21);

    if not (u24 and u22) then
        return;
    end;

    local function go() -- Line: 113
        -- upvalues: u22 (copy), Debris (ref), u24 (copy)
        local v25 = u22;

        if typeof(u22) == "Vector3" or typeof(u22) == "CFrame" then
            local v26 = typeof(u22) == "CFrame" and u22 or CFrame.new(u22);
            v25 = Instance.new("Part");
            v25.Name = "HexFX";
            v25.Anchored = true;
            v25.CanCollide = false;
            v25.CanQuery = false;
            v25.CanTouch = false;
            v25.Transparency = 1;
            v25.Size = Vector3.new(0.2, 0.2, 0.2);
            v25.CFrame = v26;
            v25.Parent = workspace;
            Debris:AddItem(v25, 8);
        end;

        if typeof(v25) ~= "Instance" or not v25.Parent then
            return;
        end;

        local v27 = u24:Clone();
        local Attribute = u24:GetAttribute("PitchVariance");

        if Attribute then
            v27.PlaybackSpeed = v27.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
        end;

        v27.Parent = v25;
        v27:Play();
        local v28 = v27.TimeLength / math.max(v27.PlaybackSpeed, 0.1) + 0.5;
        Debris:AddItem(v27, (math.max(3, v28)));
    end;

    if p23 and p23 > 0 then
        task.delay(p23, go);

        return;
    end;

    go();
end;

local function ground(p29) -- Line: 137
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Map") };
    local v30 = workspace:Raycast(p29 + Vector3.new(0, 6, 0), Vector3.new(0, -30, 0), RaycastParams_new_ret);

    return v30 and v30.Position or p29 - Vector3.new(0, 3, 0);
end;

local function feet(p31) -- Line: 145
    -- upvalues: ground (copy)
    if p31 then
        p31 = p31:FindFirstChild("HumanoidRootPart");
    end;

    return p31 and CFrame.new((ground(p31.Position))) or nil;
end;

local function maw(p32) -- Line: 150
    local v33;

    if p32 then
        v33 = p32:FindFirstChild("Head");
    else
        v33 = p32;
    end;

    if not v33 then
        return nil;
    end;

    local Head_MawGlow = p32:FindFirstChild("Head_MawGlow", true);

    return (Head_MawGlow and Head_MawGlow:IsA("BasePart") and v33.CFrame - v33.Position + Head_MawGlow.Position or v33.CFrame * CFrame.new(0, -1.6, -1.8)) * CFrame.new(0, 0, -6.5);
end;

local function slam(p34, p35) -- Line: 160
    -- upvalues: ground (copy), emit (copy)
    if p34 then
        p34 = p34:FindFirstChild("HumanoidRootPart");
    end;

    local v36 = p34 and CFrame.new((ground(p34.Position))) or nil;

    if v36 then
        emit("Hex.Slam", v36, p35 and 1.25 or 1);
    end;
end;

local function hit(p37, p38) -- Line: 167
    -- upvalues: emit (copy)
    if p37 then
        p37 = p37:FindFirstChild("HumanoidRootPart");
    end;

    if p37 then
        emit("Hex.Hit", p37.CFrame, p38 or 1);
    end;
end;

local function roar(p39, p40) -- Line: 174
    -- upvalues: maw (copy), emit (copy), ground (copy)
    local v41 = maw(p39);

    if p39 then
        p39 = p39:FindFirstChild("HumanoidRootPart");
    end;

    if v41 then
        emit("Hex.Roar", v41, p40 or 1);
    end;

    if p39 then
        emit("Hex.RoarGround", CFrame.new((ground(p39.Position + p39.CFrame.LookVector * 6))), p40 or 1);
    end;
end;

v1.Roar = roar;

function v1.SkillHooks.HexMawRimSlam(p42, p43, p44, p45) -- Line: 187
    -- upvalues: ground (copy), emit (copy), FX (copy), Debris (copy)
    if p45 == "Impact" then
        local v46;

        if p44 then
            v46 = p44:FindFirstChild("HumanoidRootPart");
        else
            v46 = p44;
        end;

        local v47 = v46 and CFrame.new((ground(v46.Position))) or nil;

        if v47 then
            emit("Hex.Slam", v47, 1);
        end;

        if p44 then
            p44 = p44:FindFirstChild("HumanoidRootPart");
        end;

        local u48 = p44 and CFrame.new((ground(p44.Position))) or nil;
        local u49 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexRimSlam");

        if u49 then
            if not u48 then
                return;
            end;

            (function() -- Line: 113, Name: go
                -- upvalues: u48 (copy), Debris (ref), u49 (copy)
                local v50 = u48;

                if typeof(u48) == "Vector3" or typeof(u48) == "CFrame" then
                    local v51 = typeof(u48) == "CFrame" and u48 or CFrame.new(u48);
                    v50 = Instance.new("Part");
                    v50.Name = "HexFX";
                    v50.Anchored = true;
                    v50.CanCollide = false;
                    v50.CanQuery = false;
                    v50.CanTouch = false;
                    v50.Transparency = 1;
                    v50.Size = Vector3.new(0.2, 0.2, 0.2);
                    v50.CFrame = v51;
                    v50.Parent = workspace;
                    Debris:AddItem(v50, 8);
                end;

                if typeof(v50) ~= "Instance" or not v50.Parent then
                    return;
                end;

                local v52 = u49:Clone();
                local Attribute = u49:GetAttribute("PitchVariance");

                if Attribute then
                    v52.PlaybackSpeed = v52.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v52.Parent = v50;
                v52:Play();
                local v53 = v52.TimeLength / math.max(v52.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v52, (math.max(3, v53)));
            end)();
        end;
    end;
end;

function v1.SkillHooks.HexMawClaspedHammer(p54, p55, p56, p57) -- Line: 194
    -- upvalues: playSound (copy), GameSpeed (copy), ground (copy), emit (copy), FX (copy), Debris (copy)
    if p57 == nil then
        if p55 then
            p55 = p55:FindFirstChild("HumanoidRootPart");
        end;

        if p55 then
            playSound("HexHammerClap", p55.CFrame * CFrame.new(0, 14, -12), GameSpeed.Time(0.55));
        end;
    end;

    if p57 == "Slam" then
        local v58;

        if p56 then
            v58 = p56:FindFirstChild("HumanoidRootPart");
        else
            v58 = p56;
        end;

        local v59 = v58 and CFrame.new((ground(v58.Position))) or nil;

        if v59 then
            emit("Hex.Slam", v59, 1.25);
        end;

        local v60;

        if p56 then
            v60 = p56:FindFirstChild("HumanoidRootPart");
        else
            v60 = p56;
        end;

        if v60 then
            emit("Hex.Hit", v60.CFrame, 0.9);
        end;

        if p56 then
            p56 = p56:FindFirstChild("HumanoidRootPart");
        end;

        local u61 = p56 and CFrame.new((ground(p56.Position))) or nil;
        local u62 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexHammerSlam");

        if u62 then
            if not u61 then
                return;
            end;

            (function() -- Line: 113, Name: go
                -- upvalues: u61 (copy), Debris (ref), u62 (copy)
                local v63 = u61;

                if typeof(u61) == "Vector3" or typeof(u61) == "CFrame" then
                    local v64 = typeof(u61) == "CFrame" and u61 or CFrame.new(u61);
                    v63 = Instance.new("Part");
                    v63.Name = "HexFX";
                    v63.Anchored = true;
                    v63.CanCollide = false;
                    v63.CanQuery = false;
                    v63.CanTouch = false;
                    v63.Transparency = 1;
                    v63.Size = Vector3.new(0.2, 0.2, 0.2);
                    v63.CFrame = v64;
                    v63.Parent = workspace;
                    Debris:AddItem(v63, 8);
                end;

                if typeof(v63) ~= "Instance" or not v63.Parent then
                    return;
                end;

                local v65 = u62:Clone();
                local Attribute = u62:GetAttribute("PitchVariance");

                if Attribute then
                    v65.PlaybackSpeed = v65.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v65.Parent = v63;
                v65:Play();
                local v66 = v65.TimeLength / math.max(v65.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v65, (math.max(3, v66)));
            end)();
        end;
    end;
end;

function v1.SkillHooks.HexMawHexbile(p67, u68, u69, p70) -- Line: 208
    -- upvalues: FX (copy), maw (copy), Debris (copy), Color3_fromRGB_ret (copy), emit (copy), playSound (copy), GameSpeed (copy), RunService (copy)
    if p70 ~= "Splash" then
        return;
    end;

    if u69 then
        u69 = u69:FindFirstChild("HumanoidRootPart");
    end;

    local v71 = FX:FindFirstChild("Hex") and FX.Hex:FindFirstChild("FlameStream");
    local v72 = maw(u68);

    if not (v72 and (u69 and v71)) then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "HexFX";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = v72;
    Part.Parent = workspace;
    Debris:AddItem(Part, 4);
    Part.Name = "HexFlameStream";
    local v73 = v71:Clone();
    v73.Parent = Part;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 22;
    PointLight.Brightness = 3;
    PointLight.Parent = Part;
    local u74 = {};

    for _, child in ipairs(v73:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            table.insert(u74, child);
        end;
    end;

    local function aim() -- Line: 233
        -- upvalues: maw (ref), u68 (copy), u69 (copy), Part (copy), u74 (copy)
        local v75 = maw(u68);

        if not (v75 and u69.Parent) then
            return;
        end;

        local v76 = u69.Position + Vector3.new(0, -0.5, 0);
        Part.CFrame = CFrame.lookAt(v75.Position, v76);
        local Magnitude = (v76 - v75.Position).Magnitude;

        for _, v in ipairs(u74) do
            local v77 = Magnitude / 0.42 * (v:GetAttribute("SpeedScale") or 1);
            v.Speed = NumberRange.new(v77 * 0.92, v77 * 1.05);
        end;
    end;

    aim();

    for _, v in ipairs(u74) do
        v.Enabled = true;
    end;

    emit("Hex.Cast", v72, 1.1);
    local u78 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexFlame");

    if u78 and Part then
        (function() -- Line: 113, Name: go
            -- upvalues: Part (copy), Debris (ref), u78 (copy)
            local v79 = Part;

            if typeof(Part) == "Vector3" or typeof(Part) == "CFrame" then
                local v80 = typeof(Part) == "CFrame" and Part or CFrame.new(Part);
                v79 = Instance.new("Part");
                v79.Name = "HexFX";
                v79.Anchored = true;
                v79.CanCollide = false;
                v79.CanQuery = false;
                v79.CanTouch = false;
                v79.Transparency = 1;
                v79.Size = Vector3.new(0.2, 0.2, 0.2);
                v79.CFrame = v80;
                v79.Parent = workspace;
                Debris:AddItem(v79, 8);
            end;

            if typeof(v79) ~= "Instance" or not v79.Parent then
                return;
            end;

            local v81 = u78:Clone();
            local Attribute = u78:GetAttribute("PitchVariance");

            if Attribute then
                v81.PlaybackSpeed = v81.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
            end;

            v81.Parent = v79;
            v81:Play();
            local v82 = v81.TimeLength / math.max(v81.PlaybackSpeed, 0.1) + 0.5;
            Debris:AddItem(v81, (math.max(3, v82)));
        end)();
    end;

    playSound("HexBurn", u69, GameSpeed.Time(0.2));
    local u83 = GameSpeed.Clock();
    local u84 = 0.18;
    local u85 = nil;
    u85 = RunService.RenderStepped:Connect(function() -- Line: 257
        -- upvalues: GameSpeed (ref), u83 (copy), Part (copy), u85 (ref), aim (copy), u84 (ref), u69 (copy), emit (ref), u74 (copy), PointLight (copy)
        local v86 = GameSpeed.Clock() - u83;

        if not Part.Parent then
            u85:Disconnect();

            return;
        end;

        aim();

        if u84 <= v86 and (v86 < 1.1 and u69.Parent) then
            u84 = u84 + 0.2;
            emit("Hex.FlameBurst", u69.CFrame * CFrame.new(0, -1, 0), 0.8);
        end;

        if v86 >= 0.8 then
            for _, v in ipairs(u74) do
                v.Enabled = false;
            end;

            PointLight.Brightness = 1;
        end;

        if v86 >= 1.2000000000000002 then
            u85:Disconnect();

            if u69.Parent then
                emit("Hex.Hit", u69.CFrame * CFrame.new(0, 0, -1), 1.2);
            end;
        end;
    end);
end;

function v1.SkillHooks.HexMawGrip(p87, p88, p89, p90) -- Line: 282
    -- upvalues: emit (copy), FX (copy), Debris (copy), ground (copy), maw (copy), playSound (copy)
    local u91;

    if p89 then
        u91 = p89:FindFirstChild("HumanoidRootPart");
    else
        u91 = p89;
    end;

    if p90 == "Grab" and u91 then
        emit("Hex.Grip", u91.CFrame, 1.4);
        local u92 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexGrab");

        if u92 and u91 then
            (function() -- Line: 113, Name: go
                -- upvalues: u91 (copy), Debris (ref), u92 (copy)
                local v93 = u91;

                if typeof(u91) == "Vector3" or typeof(u91) == "CFrame" then
                    local v94 = typeof(u91) == "CFrame" and u91 or CFrame.new(u91);
                    v93 = Instance.new("Part");
                    v93.Name = "HexFX";
                    v93.Anchored = true;
                    v93.CanCollide = false;
                    v93.CanQuery = false;
                    v93.CanTouch = false;
                    v93.Transparency = 1;
                    v93.Size = Vector3.new(0.2, 0.2, 0.2);
                    v93.CFrame = v94;
                    v93.Parent = workspace;
                    Debris:AddItem(v93, 8);
                end;

                if typeof(v93) ~= "Instance" or not v93.Parent then
                    return;
                end;

                local v95 = u92:Clone();
                local Attribute = u92:GetAttribute("PitchVariance");

                if Attribute then
                    v95.PlaybackSpeed = v95.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v95.Parent = v93;
                v95:Play();
                local v96 = v95.TimeLength / math.max(v95.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v95, (math.max(3, v96)));
            end)();
        end;

        if p89 then
            p89 = p89:FindFirstChild("HumanoidRootPart");
        end;

        local v97 = p89 and CFrame.new((ground(p89.Position))) or nil;

        if v97 then
            emit("Hex.Slam", v97, 1);
        end;
    else
        local v98 = p90 == "Drop" and maw(p88);

        if v98 then
            emit("Hex.Slam", CFrame.new((ground(v98.Position))), 0.7);
            playSound("HexLand", CFrame.new((ground(v98.Position))));
        end;
    end;
end;

function v1.SkillHooks.HexMawSwallow(p99, p100, p101, p102) -- Line: 297
    -- upvalues: maw (copy), emit (copy), FX (copy), Debris (copy)
    local u103 = maw(p100);

    if not u103 then
        return;
    end;

    if p102 == "Gulp" then
        emit("Hex.Gulp", u103, 1);
        local u104 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexGulp");

        if u104 then
            if not u103 then
                return;
            end;

            (function() -- Line: 113, Name: go
                -- upvalues: u103 (copy), Debris (ref), u104 (copy)
                local v105 = u103;

                if typeof(u103) == "Vector3" or typeof(u103) == "CFrame" then
                    local v106 = typeof(u103) == "CFrame" and u103 or CFrame.new(u103);
                    v105 = Instance.new("Part");
                    v105.Name = "HexFX";
                    v105.Anchored = true;
                    v105.CanCollide = false;
                    v105.CanQuery = false;
                    v105.CanTouch = false;
                    v105.Transparency = 1;
                    v105.Size = Vector3.new(0.2, 0.2, 0.2);
                    v105.CFrame = v106;
                    v105.Parent = workspace;
                    Debris:AddItem(v105, 8);
                end;

                if typeof(v105) ~= "Instance" or not v105.Parent then
                    return;
                end;

                local v107 = u104:Clone();
                local Attribute = u104:GetAttribute("PitchVariance");

                if Attribute then
                    v107.PlaybackSpeed = v107.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v107.Parent = v105;
                v107:Play();
                local v108 = v107.TimeLength / math.max(v107.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v107, (math.max(3, v108)));
            end)();
        end;
    elseif p102 == "Digest" or p102 == "Struggle" then
        emit("Hex.Digest", u103, p102 == "Struggle" and 0.8 or 1.1);
        local u109 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild(p102 == "Struggle" and "HexStruggle" or "HexDigest");

        if u109 then
            if not u103 then
                return;
            end;

            (function() -- Line: 113, Name: go
                -- upvalues: u103 (copy), Debris (ref), u109 (copy)
                local v110 = u103;

                if typeof(u103) == "Vector3" or typeof(u103) == "CFrame" then
                    local v111 = typeof(u103) == "CFrame" and u103 or CFrame.new(u103);
                    v110 = Instance.new("Part");
                    v110.Name = "HexFX";
                    v110.Anchored = true;
                    v110.CanCollide = false;
                    v110.CanQuery = false;
                    v110.CanTouch = false;
                    v110.Transparency = 1;
                    v110.Size = Vector3.new(0.2, 0.2, 0.2);
                    v110.CFrame = v111;
                    v110.Parent = workspace;
                    Debris:AddItem(v110, 8);
                end;

                if typeof(v110) ~= "Instance" or not v110.Parent then
                    return;
                end;

                local v112 = u109:Clone();
                local Attribute = u109:GetAttribute("PitchVariance");

                if Attribute then
                    v112.PlaybackSpeed = v112.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v112.Parent = v110;
                v112:Play();
                local v113 = v112.TimeLength / math.max(v112.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v112, (math.max(3, v113)));
            end)();
        end;
    elseif p102 == "Spit" then
        emit("Hex.Spit", u103, 1);
        local u114 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexSpit");

        if u114 then
            if not u103 then
                return;
            end;

            (function() -- Line: 113, Name: go
                -- upvalues: u103 (copy), Debris (ref), u114 (copy)
                local v115 = u103;

                if typeof(u103) == "Vector3" or typeof(u103) == "CFrame" then
                    local v116 = typeof(u103) == "CFrame" and u103 or CFrame.new(u103);
                    v115 = Instance.new("Part");
                    v115.Name = "HexFX";
                    v115.Anchored = true;
                    v115.CanCollide = false;
                    v115.CanQuery = false;
                    v115.CanTouch = false;
                    v115.Transparency = 1;
                    v115.Size = Vector3.new(0.2, 0.2, 0.2);
                    v115.CFrame = v116;
                    v115.Parent = workspace;
                    Debris:AddItem(v115, 8);
                end;

                if typeof(v115) ~= "Instance" or not v115.Parent then
                    return;
                end;

                local v117 = u114:Clone();
                local Attribute = u114:GetAttribute("PitchVariance");

                if Attribute then
                    v117.PlaybackSpeed = v117.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v117.Parent = v115;
                v117:Play();
                local v118 = v117.TimeLength / math.max(v117.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v117, (math.max(3, v118)));
            end)();
        end;
    end;
end;

function v1.SkillHooks.HexMawDevour(p119, p120, p121, p122) -- Line: 314
    -- upvalues: maw (copy), emit (copy), FX (copy), Debris (copy)
    local u123 = maw(p120);

    if not u123 then
        return;
    end;

    if p122 == "Gulp" then
        emit("Hex.Gulp", u123, 1.2);
        emit("Hex.BileSplash", u123, 1.4);
        local u124 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexCrunch");

        if u124 and u123 then
            (function() -- Line: 113, Name: go
                -- upvalues: u123 (copy), Debris (ref), u124 (copy)
                local v125 = u123;

                if typeof(u123) == "Vector3" or typeof(u123) == "CFrame" then
                    local v126 = typeof(u123) == "CFrame" and u123 or CFrame.new(u123);
                    v125 = Instance.new("Part");
                    v125.Name = "HexFX";
                    v125.Anchored = true;
                    v125.CanCollide = false;
                    v125.CanQuery = false;
                    v125.CanTouch = false;
                    v125.Transparency = 1;
                    v125.Size = Vector3.new(0.2, 0.2, 0.2);
                    v125.CFrame = v126;
                    v125.Parent = workspace;
                    Debris:AddItem(v125, 8);
                end;

                if typeof(v125) ~= "Instance" or not v125.Parent then
                    return;
                end;

                local v127 = u124:Clone();
                local Attribute = u124:GetAttribute("PitchVariance");

                if Attribute then
                    v127.PlaybackSpeed = v127.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v127.Parent = v125;
                v127:Play();
                local v128 = v127.TimeLength / math.max(v127.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v127, (math.max(3, v128)));
            end)();
        end;

        local u129 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexGulp");

        if u129 then
            if not u123 then
                return;
            end;

            task.delay(0.12, function() -- Line: 113, Name: go
                -- upvalues: u123 (copy), Debris (ref), u129 (copy)
                local v130 = u123;

                if typeof(u123) == "Vector3" or typeof(u123) == "CFrame" then
                    local v131 = typeof(u123) == "CFrame" and u123 or CFrame.new(u123);
                    v130 = Instance.new("Part");
                    v130.Name = "HexFX";
                    v130.Anchored = true;
                    v130.CanCollide = false;
                    v130.CanQuery = false;
                    v130.CanTouch = false;
                    v130.Transparency = 1;
                    v130.Size = Vector3.new(0.2, 0.2, 0.2);
                    v130.CFrame = v131;
                    v130.Parent = workspace;
                    Debris:AddItem(v130, 8);
                end;

                if typeof(v130) ~= "Instance" or not v130.Parent then
                    return;
                end;

                local v132 = u129:Clone();
                local Attribute = u129:GetAttribute("PitchVariance");

                if Attribute then
                    v132.PlaybackSpeed = v132.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v132.Parent = v130;
                v132:Play();
                local v133 = v132.TimeLength / math.max(v132.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v132, (math.max(3, v133)));
            end);
        end;
    end;
end;

function v1.SkillHooks.HexMawFeedWind(p134, p135, p136, p137) -- Line: 327
    -- upvalues: u3 (ref)
    if p137 == "Lower" and p136 then
        u3(p136);
    end;
end;

function v1.SkillHooks.HexMawFeed(p138, p139, p140, p141) -- Line: 333
    -- upvalues: u4 (ref)
    if p141 == "Hoist" and p140 then
        u4(p138, p139, p140);
    end;
end;

function v1.SkillHooks.HexMawStrungLarder(p142, p143) -- Line: 339
    -- upvalues: maw (copy), emit (copy), FX (copy), Debris (copy)
    local u144 = maw(p143);

    if u144 then
        emit("Hex.Cast", u144, 1.5);
        local u145 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("ChainRattle");

        if u145 then
            if not u144 then
                return;
            end;

            (function() -- Line: 113, Name: go
                -- upvalues: u144 (copy), Debris (ref), u145 (copy)
                local v146 = u144;

                if typeof(u144) == "Vector3" or typeof(u144) == "CFrame" then
                    local v147 = typeof(u144) == "CFrame" and u144 or CFrame.new(u144);
                    v146 = Instance.new("Part");
                    v146.Name = "HexFX";
                    v146.Anchored = true;
                    v146.CanCollide = false;
                    v146.CanQuery = false;
                    v146.CanTouch = false;
                    v146.Transparency = 1;
                    v146.Size = Vector3.new(0.2, 0.2, 0.2);
                    v146.CFrame = v147;
                    v146.Parent = workspace;
                    Debris:AddItem(v146, 8);
                end;

                if typeof(v146) ~= "Instance" or not v146.Parent then
                    return;
                end;

                local v148 = u145:Clone();
                local Attribute = u145:GetAttribute("PitchVariance");

                if Attribute then
                    v148.PlaybackSpeed = v148.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v148.Parent = v146;
                v148:Play();
                local v149 = v148.TimeLength / math.max(v148.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v148, (math.max(3, v149)));
            end)();
        end;
    end;
end;

function v1.SkillHooks.HexMawUnchained(u150, u151) -- Line: 347
    -- upvalues: playSound (copy), GameSpeed (copy), FX (copy), Debris (copy), u2 (ref), emit (copy), ground (copy), roar (copy)
    local u152;

    if u151 then
        u152 = u151:FindFirstChild("HumanoidRootPart");
    else
        u152 = u151;
    end;

    if u152 then
        local v153 = u152.CFrame * CFrame.new(0, 20, 0);
        local v154 = GameSpeed.Time(0.8) - 0.815;
        playSound("HexChainBreak", v153, (math.max(0, v154)));
        local u155 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexMawRoar");

        if u155 and u152 then
            (function() -- Line: 113, Name: go
                -- upvalues: u152 (copy), Debris (ref), u155 (copy)
                local v156 = u152;

                if typeof(u152) == "Vector3" or typeof(u152) == "CFrame" then
                    local v157 = typeof(u152) == "CFrame" and u152 or CFrame.new(u152);
                    v156 = Instance.new("Part");
                    v156.Name = "HexFX";
                    v156.Anchored = true;
                    v156.CanCollide = false;
                    v156.CanQuery = false;
                    v156.CanTouch = false;
                    v156.Transparency = 1;
                    v156.Size = Vector3.new(0.2, 0.2, 0.2);
                    v156.CFrame = v157;
                    v156.Parent = workspace;
                    Debris:AddItem(v156, 8);
                end;

                if typeof(v156) ~= "Instance" or not v156.Parent then
                    return;
                end;

                local v158 = u155:Clone();
                local Attribute = u155:GetAttribute("PitchVariance");

                if Attribute then
                    v158.PlaybackSpeed = v158.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v158.Parent = v156;
                v158:Play();
                local v159 = v158.TimeLength / math.max(v158.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v158, (math.max(3, v159)));
            end)();
        end;

        task.delay(GameSpeed.Time(0.8), function() -- Line: 352
            -- upvalues: u2 (ref), u150 (copy), u151 (copy)
            u2(u150, u151);
        end);
        emit("Hex.Slam", CFrame.new((ground(u152.Position + u152.CFrame.LookVector * 9))), 1.6);
        roar(u151, 1.3);
    end;
end;

function v1.SkillHooks.HexMawDeath(p160, u161) -- Line: 360
    -- upvalues: FX (copy), Debris (copy), GameSpeed (copy), emit (copy), ground (copy)
    if u161 then
        u161 = u161:FindFirstChild("HumanoidRootPart");
    end;

    if u161 then
        local Position = u161.Position;
        local u162 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexDeath");

        if u162 and Position then
            (function() -- Line: 113, Name: go
                -- upvalues: Position (copy), Debris (ref), u162 (copy)
                local v163 = Position;

                if typeof(Position) == "Vector3" or typeof(Position) == "CFrame" then
                    local v164 = typeof(Position) == "CFrame" and Position or CFrame.new(Position);
                    v163 = Instance.new("Part");
                    v163.Name = "HexFX";
                    v163.Anchored = true;
                    v163.CanCollide = false;
                    v163.CanQuery = false;
                    v163.CanTouch = false;
                    v163.Transparency = 1;
                    v163.Size = Vector3.new(0.2, 0.2, 0.2);
                    v163.CFrame = v164;
                    v163.Parent = workspace;
                    Debris:AddItem(v163, 8);
                end;

                if typeof(v163) ~= "Instance" or not v163.Parent then
                    return;
                end;

                local v165 = u162:Clone();
                local Attribute = u162:GetAttribute("PitchVariance");

                if Attribute then
                    v165.PlaybackSpeed = v165.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v165.Parent = v163;
                v165:Play();
                local v166 = v165.TimeLength / math.max(v165.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v165, (math.max(3, v166)));
            end)();
        end;

        task.delay(GameSpeed.Time(1.6), function() -- Line: 364
            -- upvalues: emit (ref), ground (ref), u161 (copy), FX (ref), Debris (ref)
            emit("Hex.Death", CFrame.new(ground(u161.Position) + Vector3.new(0, 3, 0)), 1);
            local u167 = ground(u161.Position);
            local u168 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexMawRoarLow");

            if u168 and u167 then
                (function() -- Line: 113, Name: go
                    -- upvalues: u167 (copy), Debris (ref), u168 (copy)
                    local v169 = u167;

                    if typeof(u167) == "Vector3" or typeof(u167) == "CFrame" then
                        local v170 = typeof(u167) == "CFrame" and u167 or CFrame.new(u167);
                        v169 = Instance.new("Part");
                        v169.Name = "HexFX";
                        v169.Anchored = true;
                        v169.CanCollide = false;
                        v169.CanQuery = false;
                        v169.CanTouch = false;
                        v169.Transparency = 1;
                        v169.Size = Vector3.new(0.2, 0.2, 0.2);
                        v169.CFrame = v170;
                        v169.Parent = workspace;
                        Debris:AddItem(v169, 8);
                    end;

                    if typeof(v169) ~= "Instance" or not v169.Parent then
                        return;
                    end;

                    local v171 = u168:Clone();
                    local Attribute = u168:GetAttribute("PitchVariance");

                    if Attribute then
                        v171.PlaybackSpeed = v171.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                    end;

                    v171.Parent = v169;
                    v171:Play();
                    local v172 = v171.TimeLength / math.max(v171.PlaybackSpeed, 0.1) + 0.5;
                    Debris:AddItem(v171, (math.max(3, v172)));
                end)();
            end;

            emit("Hex.Slam", CFrame.new((ground(u161.Position))), 1.8);
        end);
    end;
end;

local u173 = { { Vector3.new(-8.3, 15, -2.5), Vector3.new(11.2, 55, -4) }, { Vector3.new(8.3, 15, -2.5), Vector3.new(-10.3, 60, -0.7) }, { Vector3.new(0, 15, 1.7), Vector3.new(2.8, 60, 17.9) } };
local u174 = setmetatable({}, {
    __mode = "k"
});

local function chainMesh(p175) -- Line: 383
    if p175 then
        p175 = p175:FindFirstChild("Body");
    end;

    if p175 then
        p175 = p175:FindFirstChild("Body_ChainIron");
    end;

    return p175;
end;

local function makeLink(p176, p177, p178, p179) -- Line: 388
    local Model = Instance.new("Model");
    Model.Name = "HexLink";
    local v180 = nil;

    for _, v in ipairs({ { Vector3.new(0.5, 3.1, 0.5), Vector3.new(0.7, 0, 0) }, { Vector3.new(0.5, 3.1, 0.5), Vector3.new(-0.7, 0, 0) }, { Vector3.new(1.9, 0.5, 0.5), Vector3.new(0, 1.3, 0) }, { Vector3.new(1.9, 0.5, 0.5), Vector3.new(0, -1.3, 0) } }) do
        local Part = Instance.new("Part");
        Part.Size = v[1];
        Part.CFrame = p176 * CFrame.new(v[2]);
        Part.Color = p177;
        Part.Material = p178;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Anchored = true;
        Part.Parent = Model;

        if v180 then
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = v180;
            WeldConstraint.Part1 = Part;
            WeldConstraint.Parent = Part;
        else
            Model.PrimaryPart = Part;
            v180 = Part;
        end;
    end;

    Model.Parent = p179;

    return Model;
end;

u2 = function(p181, p182) -- Line: 423, Name: snapChains
    -- upvalues: u174 (copy), Debris (copy), GameSpeed (copy), u173 (copy), makeLink (copy), emit (copy), RunService (copy), FX (copy), TweenService (copy)
    local v183;

    if p182 then
        v183 = p182:FindFirstChild("Body");
    else
        v183 = p182;
    end;

    if v183 then
        v183 = v183:FindFirstChild("Body_ChainIron");
    end;

    local v184;

    if p182 then
        v184 = p182:FindFirstChild("HumanoidRootPart");
    else
        v184 = p182;
    end;

    if not (v183 and (v184 and not u174[p182])) then
        return;
    end;

    u174[p182] = true;
    v183.LocalTransparencyModifier = 1;
    local Color = v183.Color;
    local Material = v183.Material;
    local Folder = Instance.new("Folder");
    Folder.Name = "HexBrokenChains";
    Folder.Parent = workspace;
    Debris:AddItem(Folder, GameSpeed.Time(7));

    for _, v in ipairs(u173) do
        local v185 = v184.CFrame:PointToWorldSpace(v[1]);
        local v186 = v184.CFrame:PointToWorldSpace(v[2]);
        local Unit = (v186 - v185).Unit;
        local Magnitude = (v186 - v185).Magnitude;
        local v187 = Magnitude * 1.8;
        local v188 = Magnitude * 0.5;
        local Model = Instance.new("Model");
        Model.Name = "HexChainTop";
        Model.Parent = Folder;
        local math_floor_ret = math.floor(v187 / 2.4000000000000004);
        local v189 = v187 / math_floor_ret;

        for i = 0, math_floor_ret - 1 do
            local v190 = i * v189 + v189 / 2;
            local v191 = v185 + Unit * v190;
            local v192 = CFrame.lookAt(v191, v191 + Unit) * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(0, i % 2 * 3.141592653589793 / 2, 0);
            local v193;

            if v190 < v188 then
                local v194 = makeLink(v192, Color, Material, Folder);
                v193 = i;

                for _, child in ipairs(v194:GetChildren()) do
                    child.CanCollide = true;
                    child.Anchored = false;
                end;

                local v195 = (v191 - v184.Position) * Vector3.new(1, 0, 1);
                local v196 = v195.Magnitude > 0.1 and v195.Unit or Vector3.new(1, 0, 0);
                local PrimaryPart = v194.PrimaryPart;
                local v197 = v184.CFrame.LookVector * (18 + math.random() * 16) + v196 * (4 + math.random() * 8);
                local v198 = 12 + math.random() * 12;
                PrimaryPart.AssemblyLinearVelocity = v197 + Vector3.new(0, v198, 0);
                local PrimaryPart2 = v194.PrimaryPart;
                local v199 = math.random() - 0.5;
                local v200 = math.random() - 0.5;
                local v201 = math.random() - 0.5;
                PrimaryPart2.AssemblyAngularVelocity = Vector3.new(v199, v200, v201) * 18;
            else
                makeLink(v192, Color, Material, Model);
                v193 = i;
            end;
        end;

        emit("Hex.ChainSnap", CFrame.new(v185 + Unit * v188), 1.3);
        local Pivot = Model:GetPivot();
        local os_clock_ret = os.clock();
        local u202 = GameSpeed.Time(0.75);
        local u203 = nil;
        u203 = RunService.RenderStepped:Connect(function() -- Line: 472
            -- upvalues: Model (copy), u203 (ref), os_clock_ret (copy), u202 (copy), Pivot (copy), Unit (copy)
            if not Model.Parent then
                u203:Disconnect();

                return;
            end;

            local v204 = (os.clock() - os_clock_ret) / u202;
            local math_clamp_ret = math.clamp(v204, 0, 1);
            local v205 = 1 - (1 - math_clamp_ret) ^ 3;
            Model:PivotTo(Pivot + Unit * (v205 * 55) + Vector3.new(0, v205 * 10, 0));

            if math_clamp_ret >= 1 then
                u203:Disconnect();
                Model:Destroy();
            end;
        end);
    end;

    local u206 = v184.CFrame * CFrame.new(0, 20, 0);
    local u207 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("ChainSnap");

    if u207 and u206 then
        (function() -- Line: 113, Name: go
            -- upvalues: u206 (copy), Debris (ref), u207 (copy)
            local v208 = u206;

            if typeof(u206) == "Vector3" or typeof(u206) == "CFrame" then
                local v209 = typeof(u206) == "CFrame" and u206 or CFrame.new(u206);
                v208 = Instance.new("Part");
                v208.Name = "HexFX";
                v208.Anchored = true;
                v208.CanCollide = false;
                v208.CanQuery = false;
                v208.CanTouch = false;
                v208.Transparency = 1;
                v208.Size = Vector3.new(0.2, 0.2, 0.2);
                v208.CFrame = v209;
                v208.Parent = workspace;
                Debris:AddItem(v208, 8);
            end;

            if typeof(v208) ~= "Instance" or not v208.Parent then
                return;
            end;

            local v210 = u207:Clone();
            local Attribute = u207:GetAttribute("PitchVariance");

            if Attribute then
                v210.PlaybackSpeed = v210.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
            end;

            v210.Parent = v208;
            v210:Play();
            local v211 = v210.TimeLength / math.max(v210.PlaybackSpeed, 0.1) + 0.5;
            Debris:AddItem(v210, (math.max(3, v211)));
        end)();
    end;

    task.delay(GameSpeed.Time(4.5), function() -- Line: 487
        -- upvalues: Folder (copy), TweenService (ref), GameSpeed (ref)
        for _, descendant in ipairs(Folder:GetDescendants()) do
            if descendant:IsA("BasePart") then
                TweenService:Create(descendant, TweenInfo.new(GameSpeed.Time(1.2)), {
                    Transparency = 1
                }):Play();
            end;
        end;
    end);
end;

local function hideChains(p212) -- Line: 496
    if p212 then
        p212 = p212:FindFirstChild("Body");
    end;

    if p212 then
        p212 = p212:FindFirstChild("Body_ChainIron");
    end;

    if p212 and p212.LocalTransparencyModifier ~= 1 then
        p212.LocalTransparencyModifier = 1;
    end;
end;

local function cloneVisual(p213) -- Line: 503
    local v214 = p213:Clone();

    for _, descendant in ipairs(v214:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("Script") or (descendant:IsA("LocalScript") or (descendant:IsA("BillboardGui") or descendant:IsA("Humanoid"))) then
            descendant:Destroy();
        end;
    end;

    v214.Name = "HexFalling";
    v214.Parent = workspace;

    return v214;
end;

u4 = function(p215, u216, p217) -- Line: 521, Name: hoistAndDrop
    -- upvalues: cloneVisual (copy), u5 (ref), playSound (copy), GameSpeed (copy), Debris (copy), RunService (copy), maw (copy), emit (copy), FX (copy)
    if not (u216 and (p217 and p217.Parent)) then
        return;
    end;

    local u218 = ((p217:GetAttribute("HoistOrder") or 1) - 1) * 0.35;
    local u219 = cloneVisual(p217);
    u5(p217, true);
    playSound("HexChainHoist", u219:GetPivot().Position, GameSpeed.Time(u218));
    Debris:AddItem(u219, GameSpeed.Time(3 + u218));
    local Pivot = u219:GetPivot();
    local u220 = GameSpeed.Clock();
    local u221 = u218 + 0.35;
    local u222 = u218 + 0.55;
    local u223 = u218 + 0.97;
    local u224 = math.random() * 3.141592653589793 * 2;
    local u225 = false;
    local u226 = nil;
    u226 = RunService.RenderStepped:Connect(function() -- Line: 538
        -- upvalues: u219 (copy), u225 (ref), u226 (ref), GameSpeed (ref), u220 (copy), u218 (copy), u221 (copy), Pivot (copy), u222 (copy), u223 (copy), maw (ref), u216 (copy), u224 (copy), emit (ref), FX (ref), Debris (ref)
        if not u219.Parent or u225 then
            u226:Disconnect();

            return;
        end;

        local v227 = GameSpeed.Clock() - u220;

        if v227 < u218 then
            return;
        end;

        if v227 >= u221 then
            if v227 < u222 then
                u219:PivotTo(Pivot + Vector3.new(0, 80, 0));
                local LarderChain = u219:FindFirstChild("LarderChain");

                if LarderChain then
                    LarderChain:Destroy();

                    return;
                end;
            else
                if v227 < u223 then
                    local v228 = maw(u216);

                    if not v228 then
                        return;
                    end;

                    local v229 = (v227 - u222) / (u223 - u222);
                    u219:PivotTo(CFrame.new(v228.Position + Vector3.new(0, 55 * (1 - v229 * v229), 0)) * CFrame.Angles(3.141592653589793 + v229 * 2.5, u224, v229 * 1.2));

                    return;
                end;

                u225 = true;
                u226:Disconnect();
                local u230 = maw(u216);
                u219:Destroy();

                if u230 then
                    emit("Hex.Gulp", u230, 1.1);
                    emit("Hex.BileSplash", u230, 1.4);
                    local u231 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexCrunch");

                    if u231 then
                        if not u230 then
                            return;
                        end;

                        (function() -- Line: 113, Name: go
                            -- upvalues: u230 (copy), Debris (ref), u231 (copy)
                            local v232 = u230;

                            if typeof(u230) == "Vector3" or typeof(u230) == "CFrame" then
                                local v233 = typeof(u230) == "CFrame" and u230 or CFrame.new(u230);
                                v232 = Instance.new("Part");
                                v232.Name = "HexFX";
                                v232.Anchored = true;
                                v232.CanCollide = false;
                                v232.CanQuery = false;
                                v232.CanTouch = false;
                                v232.Transparency = 1;
                                v232.Size = Vector3.new(0.2, 0.2, 0.2);
                                v232.CFrame = v233;
                                v232.Parent = workspace;
                                Debris:AddItem(v232, 8);
                            end;

                            if typeof(v232) ~= "Instance" or not v232.Parent then
                                return;
                            end;

                            local v234 = u231:Clone();
                            local Attribute = u231:GetAttribute("PitchVariance");

                            if Attribute then
                                v234.PlaybackSpeed = v234.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                            end;

                            v234.Parent = v232;
                            v234:Play();
                            local v235 = v234.TimeLength / math.max(v234.PlaybackSpeed, 0.1) + 0.5;
                            Debris:AddItem(v234, (math.max(3, v235)));
                        end)();
                    end;
                end;
            end;

            return;
        end;

        local v236 = (v227 - u218) / (u221 - u218);
        u219:PivotTo(Pivot + Vector3.new(0, 60 * v236 * v236, 0));
    end);
end;

u3 = function(u237) -- Line: 577, Name: lowerThrall
    -- upvalues: Color3_fromRGB_ret2 (copy), GameSpeed (copy), FX (copy), Debris (copy), RunService (copy), emit (copy)
    local u238;

    if u237 then
        u238 = u237:FindFirstChild("HumanoidRootPart");
    else
        u238 = u237;
    end;

    if not u238 then
        return;
    end;

    local Pivot = u237:GetPivot();
    local u239 = Pivot.Position.Y + 60;
    local Part = Instance.new("Part");
    Part.Name = "LarderChain";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Material = Enum.Material.Metal;
    Part.Color = Color3_fromRGB_ret2;
    Part.Parent = u237;
    local u240 = GameSpeed.Clock();
    local u241 = Pivot.Position + Vector3.new(0, 10, 0);
    local u242 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("ChainRattle");

    if u242 and u241 then
        (function() -- Line: 113, Name: go
            -- upvalues: u241 (copy), Debris (ref), u242 (copy)
            local v243 = u241;

            if typeof(u241) == "Vector3" or typeof(u241) == "CFrame" then
                local v244 = typeof(u241) == "CFrame" and u241 or CFrame.new(u241);
                v243 = Instance.new("Part");
                v243.Name = "HexFX";
                v243.Anchored = true;
                v243.CanCollide = false;
                v243.CanQuery = false;
                v243.CanTouch = false;
                v243.Transparency = 1;
                v243.Size = Vector3.new(0.2, 0.2, 0.2);
                v243.CFrame = v244;
                v243.Parent = workspace;
                Debris:AddItem(v243, 8);
            end;

            if typeof(v243) ~= "Instance" or not v243.Parent then
                return;
            end;

            local v245 = u242:Clone();
            local Attribute = u242:GetAttribute("PitchVariance");

            if Attribute then
                v245.PlaybackSpeed = v245.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
            end;

            v245.Parent = v243;
            v245:Play();
            local v246 = v245.TimeLength / math.max(v245.PlaybackSpeed, 0.1) + 0.5;
            Debris:AddItem(v245, (math.max(3, v246)));
        end)();
    end;

    local u247 = nil;
    u247 = RunService.RenderStepped:Connect(function() -- Line: 597
        -- upvalues: u237 (copy), Part (copy), u247 (ref), GameSpeed (ref), u240 (copy), Pivot (copy), u238 (copy), u239 (copy), emit (ref)
        if not (u237.Parent and Part.Parent) then
            u247:Disconnect();

            return;
        end;

        local v248 = (GameSpeed.Clock() - u240) / 1.1;
        local math_clamp_ret = math.clamp(v248, 0, 1);
        local v249 = (1 - (1 - (1 - math_clamp_ret) ^ 2)) * 58;

        if math_clamp_ret < 1 then
            u237:PivotTo(Pivot + Vector3.new(0, v249, 0));
        end;

        local v250 = u238.Position + Vector3.new(0, 1.5, 0);
        local Vector3_new_ret = Vector3.new(v250.X, u239, v250.Z);
        local math_max_ret = math.max(0.2, Vector3_new_ret.Y - v250.Y);
        Part.Size = Vector3.new(0.35, math_max_ret, 0.35);
        Part.CFrame = CFrame.new((Vector3_new_ret + v250) / 2);

        if math_clamp_ret >= 1 then
            u237:PivotTo(Pivot);
            u247:Disconnect();
            emit("Hex.Cast", u238.CFrame, 0.6);
        end;
    end);
end;

local function strungDecor() -- Line: 620
    local Map = workspace:FindFirstChild("Map");
    local v251 = {};

    for _, v in ipairs(Map and Map:GetDescendants() or {}) do
        if v:IsA("Model") and v.Name:sub(1, 12) == "StrungThrall" then
            table.insert(v251, v);
        end;
    end;

    return v251;
end;

function v1.DomainLarderDrop(p252, p253) -- Line: 631
    -- upvalues: strungDecor (copy), ground (copy), playSound (copy), GameSpeed (copy), emit (copy), Debris (copy), RunService (copy), TweenService (copy)
    if p253 then
        p253 = p253:FindFirstChild("HumanoidRootPart");
    end;

    if not p253 then
        return;
    end;

    local v254 = strungDecor();
    local u255 = ground(p253.Position);
    local v256 = GameSpeed.Time(0.95) - 0.432;
    playSound("HexBodyDrop", u255, (math.max(0, v256)));

    if #v254 == 0 then
        emit("Hex.Slam", CFrame.new(u255), 0.8);

        return;
    end;

    local u257 = v254[math.random(1, #v254)]:Clone();

    for _, descendant in ipairs(u257:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            local v258 = descendant.Name:lower();

            if v258:find("chain") or (v258:find("plate") or (v258:find("link") or (v258:find("ring") or (v258 == "band" or (v258:find("shackle") or (v258:find("rope") or v258:find("hook"))))))) then
                descendant:Destroy();
            end;
        elseif descendant:IsA("Script") or (descendant:IsA("LocalScript") or descendant:IsA("Light")) then
            descendant:Destroy();
        end;
    end;

    local _, u259 = u257:GetBoundingBox();
    local CFrame_Angles_ret = CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0);
    u257:PivotTo(CFrame.new(u255 + Vector3.new(0, 75, 0)) * CFrame_Angles_ret);
    u257.Parent = workspace;
    Debris:AddItem(u257, 3);
    local os_clock_ret = os.clock();
    local u260 = GameSpeed.Time(0.95);
    local u261 = nil;
    u261 = RunService.RenderStepped:Connect(function() -- Line: 665
        -- upvalues: u257 (copy), u261 (ref), os_clock_ret (copy), u260 (copy), u259 (copy), u255 (copy), CFrame_Angles_ret (copy), emit (ref), TweenService (ref)
        if not u257.Parent then
            u261:Disconnect();

            return;
        end;

        local v262 = (os.clock() - os_clock_ret) / u260;
        local math_clamp_ret = math.clamp(v262, 0, 1);
        u257:PivotTo(CFrame.new(u255 + Vector3.new(0, (1 - math_clamp_ret * math_clamp_ret) * 75 + u259.Y * 0.3, 0)) * CFrame_Angles_ret * CFrame.Angles(math_clamp_ret * 1.3, 0, 0));

        if math_clamp_ret >= 1 then
            u261:Disconnect();
            emit("Hex.Slam", CFrame.new(u255), 0.85);
            emit("Hex.Hit", CFrame.new(u255 + Vector3.new(0, 2, 0)), 1);

            for _, descendant in ipairs(u257:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    TweenService:Create(descendant, TweenInfo.new(0.5), {
                        Transparency = 1
                    }):Play();
                end;
            end;
        end;
    end);
end;

function v1.DomainLarderRise(p263, p264, p265) -- Line: 686
    -- upvalues: emit (copy), ground (copy), FX (copy), Debris (copy)
    if typeof(p265) == "Vector3" then
        emit("Hex.Slam", CFrame.new((ground(p265))), 0.7);
        emit("Hex.Cast", CFrame.new(p265 + Vector3.new(0, 2, 0)), 0.8);
        local u266 = ground(p265);
        local u267 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexLand");

        if u267 then
            if not u266 then
                return;
            end;

            (function() -- Line: 113, Name: go
                -- upvalues: u266 (copy), Debris (ref), u267 (copy)
                local v268 = u266;

                if typeof(u266) == "Vector3" or typeof(u266) == "CFrame" then
                    local v269 = typeof(u266) == "CFrame" and u266 or CFrame.new(u266);
                    v268 = Instance.new("Part");
                    v268.Name = "HexFX";
                    v268.Anchored = true;
                    v268.CanCollide = false;
                    v268.CanQuery = false;
                    v268.CanTouch = false;
                    v268.Transparency = 1;
                    v268.Size = Vector3.new(0.2, 0.2, 0.2);
                    v268.CFrame = v269;
                    v268.Parent = workspace;
                    Debris:AddItem(v268, 8);
                end;

                if typeof(v268) ~= "Instance" or not v268.Parent then
                    return;
                end;

                local v270 = u267:Clone();
                local Attribute = u267:GetAttribute("PitchVariance");

                if Attribute then
                    v270.PlaybackSpeed = v270.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
                end;

                v270.Parent = v268;
                v270:Play();
                local v271 = v270.TimeLength / math.max(v270.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v270, (math.max(3, v271)));
            end)();
        end;
    end;
end;

u5 = function(p272, p273) -- Line: 694, Name: setHidden
    -- upvalues: u7 (copy)
    if not p273 then
        local v274 = u7[p272];
        u7[p272] = nil;

        for _, v in ipairs(v274 or {}) do
            if v.Parent then
                if v:IsA("BillboardGui") then
                    v.Enabled = true;
                else
                    v.LocalTransparencyModifier = 0;
                end;
            end;
        end;

        return;
    end;

    if u7[p272] then
        return;
    end;

    local v275 = {};
    u7[p272] = v275;

    for _, descendant in ipairs(p272:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 1;
            table.insert(v275, descendant);
        elseif descendant:IsA("BillboardGui") and descendant.Enabled then
            descendant.Enabled = false;
            table.insert(v275, descendant);
        end;
    end;
end;

local function goHome(p276) -- Line: 725
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local HumanoidRootPart = p276:FindFirstChild("HumanoidRootPart");
    local Attribute = p276:GetAttribute("StageHome");

    if HumanoidRootPart and typeof(Attribute) == "CFrame" then
        TweenService:Create(HumanoidRootPart, TweenInfo.new(GameSpeed.Time(0.35), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            CFrame = Attribute
        }):Play();
    end;
end;

local function fling(u277, u278, u279, u280, u281) -- Line: 733
    -- upvalues: goHome (copy), u8 (copy), GameSpeed (copy), RunService (copy), emit (copy), ground (copy), FX (copy), Debris (copy), TweenService (copy)
    local HumanoidRootPart = u277:FindFirstChild("HumanoidRootPart");
    local Attribute = u277:GetAttribute("StageHome");

    if not HumanoidRootPart or typeof(Attribute) ~= "CFrame" then
        return goHome(u277);
    end;

    local u282 = {};
    u8[u277] = u282;
    local u283 = GameSpeed.Clock();
    local RightVector = Attribute.RightVector;
    local u284 = nil;
    u284 = RunService.RenderStepped:Connect(function() -- Line: 745
        -- upvalues: u8 (ref), u277 (copy), u282 (copy), HumanoidRootPart (copy), u281 (copy), u284 (ref), GameSpeed (ref), u283 (copy), u280 (copy), u278 (copy), Attribute (copy), u279 (copy), RightVector (copy), emit (ref), ground (ref), FX (ref), Debris (ref), TweenService (ref)
        if u8[u277] ~= u282 or not (HumanoidRootPart.Parent and (u281 >= 1 or u277:GetAttribute("HexSwallowed") ~= true)) then
            if u8[u277] == u282 then
                u8[u277] = nil;
            end;

            u284:Disconnect();

            return;
        end;

        local v285 = (GameSpeed.Clock() - u283) / u280;
        local math_clamp_ret = math.clamp(v285, 0, 1);

        if math_clamp_ret < 1 then
            local v286 = u278:Lerp(Attribute.Position, math_clamp_ret);
            local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(RightVector, -math_clamp_ret * 3.141592653589793 * 2 * u281);
            HumanoidRootPart.CFrame = CFrame.new(v286 + Vector3.new(0, u279 * 4 * math_clamp_ret * (1 - math_clamp_ret), 0)) * CFrame_fromAxisAngle_ret * Attribute.Rotation;

            return;
        end;

        u284:Disconnect();
        u8[u277] = nil;
        HumanoidRootPart.CFrame = Attribute * CFrame.new(0, -0.6, 0);
        emit("Hex.Slam", CFrame.new((ground(Attribute.Position))), 0.45);
        local Position = Attribute.Position;
        local u287 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild("HexLand");

        if u287 and Position then
            (function() -- Line: 113, Name: go
                -- upvalues: Position (copy), Debris (ref), u287 (copy)
                local v288 = Position;

                if typeof(Position) == "Vector3" or typeof(Position) == "CFrame" then
                    local v289 = typeof(Position) == "CFrame" and Position or CFrame.new(Position);
                    v288 = Instance.new("Part");
                    v288.Name = "HexFX";
                    v288.Anchored = true;
                    v288.CanCollide = false;
                    v288.CanQuery = false;
                    v288.CanTouch = false;
                    v288.Transparency = 1;
                    v288.Size = Vector3.new(0.2, 0.2, 0.2);
                    v288.CFrame = v289;
                    v288.Parent = workspace;
                    Debris:AddItem(v288, 8);
                end;

                if typeof(v288) ~= "Instance" or not v288.Parent then
                    return;
                end;

                local v290 = u287:Clone();
                local Attribute2 = u287:GetAttribute("PitchVariance");

                if Attribute2 then
                    v290.PlaybackSpeed = v290.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute2);
                end;

                v290.Parent = v288;
                v290:Play();
                local v291 = v290.TimeLength / math.max(v290.PlaybackSpeed, 0.1) + 0.5;
                Debris:AddItem(v290, (math.max(3, v291)));
            end)();
        end;

        emit("Hex.BileSplash", Attribute * CFrame.new(0, -1.5, 0), 1.2);
        TweenService:Create(HumanoidRootPart, TweenInfo.new(GameSpeed.Time(0.25), Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            CFrame = Attribute
        }):Play();
    end);
end;

local function step() -- Line: 771
    -- upvalues: boss (copy), hideChains (ref), heroes (copy), u6 (copy), u8 (copy), u7 (copy), u5 (ref), GameSpeed (copy), fling (copy), maw (copy), emit (copy), goHome (copy)
    local v292 = boss();

    if v292 and v292:GetAttribute("HexUnchained") then
        hideChains(v292);
    end;

    local v293;

    if v292 then
        v293 = v292:FindFirstChild("RightHand");
    else
        v293 = v292;
    end;

    for _, v in ipairs((heroes())) do
        local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");
        local v294 = v:GetAttribute("HexGripped") == true;
        local v295 = v:GetAttribute("HexSwallowed") == true;
        local Attribute = v:GetAttribute("HexDevoured");

        if Attribute then
            u6[v] = nil;
            u8[v] = nil;

            if u7[v] then
                u5(v, false);
            end;

            if Attribute == "Hold" and (v293 and HumanoidRootPart) then
                local v296 = GameSpeed.Clock() * 3 + #v.Name % 5;
                local Position = (v293.CFrame * CFrame.new(0, -2.4, -1.2)).Position;
                local HumanoidRootPart2 = v292:FindFirstChild("HumanoidRootPart");
                local v297 = HumanoidRootPart2 and HumanoidRootPart2.CFrame.LookVector * Vector3.new(1, 0, 1) or Vector3.new(0, 0, -1);
                HumanoidRootPart.CFrame = CFrame.lookAt(Position, Position + (v297.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v297).Unit) * CFrame.Angles(math.sin(v296) * 0.05 + 0.3, 0, math.sin(v296 * 0.6) * 0.08);
            end;
        else
            if v294 and (v293 and HumanoidRootPart) then
                u6[v] = true;
                local v298 = GameSpeed.Clock() * 11 + #v.Name % 5;
                local Position = (v293.CFrame * CFrame.new(0, -2.2, -1.2)).Position;
                local HumanoidRootPart2 = v292:FindFirstChild("HumanoidRootPart");
                local v299 = HumanoidRootPart2 and HumanoidRootPart2.CFrame.LookVector * Vector3.new(1, 0, 1) or Vector3.new(0, 0, -1);
                HumanoidRootPart.CFrame = CFrame.lookAt(Position, Position + (v299.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v299).Unit) * CFrame.Angles(math.sin(v298) * 0.06 + 0.2, math.sin(v298 * 0.7) * 0.12, math.sin(v298 * 1.3) * 0.09);
            elseif u6[v] and not v294 then
                u6[v] = nil;

                if not v295 and HumanoidRootPart then
                    fling(v, HumanoidRootPart.Position, 4, 0.4, 0.5);
                end;
            end;

            if v295 ~= (u7[v] ~= nil) then
                u5(v, v295);

                if not v295 then
                    local v300 = maw(v292);

                    if v300 and HumanoidRootPart then
                        HumanoidRootPart.CFrame = CFrame.new(v300.Position);
                        emit("Hex.Spit", v300, 1);
                        fling(v, v300.Position, 14, 0.62, 1);
                    else
                        goHome(v);
                    end;
                end;
            end;

            if v295 and HumanoidRootPart then
                local v301 = maw(v292);

                if v301 then
                    HumanoidRootPart.CFrame = CFrame.new(v301.Position);
                end;
            end;
        end;
    end;
end;

local u302 = { { "Right Shoulder", 1.55, 0.55, 0, 0.35, 0.25 }, { "Left Shoulder", -1.55, 0.55, 1.9, -0.35, 0.25 }, { "Right Hip", -0.15, 0.6, 0.6, 0.18, 0.12 }, { "Left Hip", 0.15, 0.6, 2.7, -0.18, 0.12 } };

local function struggle(p303, p304) -- Line: 845
    -- upvalues: u302 (copy)
    local Torso = p303:FindFirstChild("Torso");

    if not Torso then
        return;
    end;

    local v305 = p304 * 9 + #p303.Name % 7 * 0.9;

    for _, v in ipairs(u302) do
        local v306 = Torso:FindFirstChild(v[1]);

        if v306 and v306:IsA("Motor6D") then
            local v307 = v[2] + math.sin(v305 + v[4]) * v[3] + math.sin(v305 * 2.3 + v[4]) * 0.15;
            local v308 = v[5] + math.sin(v305 * 1.7 + v[4]) * v[6];
            v306.Transform = CFrame.Angles(v308, 0, v307);
        end;
    end;

    local Neck = Torso:FindFirstChild("Neck");

    if Neck and Neck:IsA("Motor6D") then
        Neck.Transform = CFrame.Angles(math.sin(v305 * 1.3) * 0.12 + -0.25, 0, math.sin(v305 * 0.8) * 0.45);
    end;
end;

local function struggleAll() -- Line: 866
    -- upvalues: GameSpeed (copy), u6 (copy), struggle (copy)
    local v309 = GameSpeed.Clock();

    for i in pairs(u6) do
        if i.Parent and i:GetAttribute("HexGripped") == true then
            struggle(i, v309);
        end;
    end;
end;

task.spawn(function() -- Line: 875
    -- upvalues: RunService (copy), step (copy), struggleAll (copy)
    RunService.RenderStepped:Connect(function() -- Line: 876
        -- upvalues: step (ref)
        local success, result = pcall(step);

        if not success then
            warn("[HexFX]", result);
        end;
    end);
    RunService.Stepped:Connect(function() -- Line: 882
        -- upvalues: struggleAll (ref)
        local success, result = pcall(struggleAll);

        if not success then
            warn("[HexFX]", result);
        end;
    end);
end);

function v1.HexWell(p310, p311, p312) -- Line: 890
    local WellFX = script:FindFirstChild("WellFX");

    if WellFX then
        require(WellFX).Handle(p310, p311, p312);
    end;
end;

return v1;
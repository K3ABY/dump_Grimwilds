-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local HttpService = game:GetService("HttpService");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(78, 75, 70);
local Color3_fromRGB_ret2 = Color3.fromRGB(72, 54, 40);
local Color3_fromRGB_ret3 = Color3.fromRGB(62, 60, 58);
local Color3_fromRGB_ret4 = Color3.fromRGB(150, 148, 156);
local Color3_fromRGB_ret5 = Color3.fromRGB(226, 230, 236);
local v1 = {};

local function fxFolder() -- Line: 29
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function animate(u2, u3) -- Line: 33
    -- upvalues: RunService (copy), GameSpeed (copy)
    local u4 = 0;
    local u5 = nil;
    u5 = RunService.Heartbeat:Connect(function(p6) -- Line: 36
        -- upvalues: GameSpeed (ref), u4 (ref), u2 (copy), u5 (ref), u3 (copy)
        local v7 = p6 * GameSpeed.Get();
        u4 = u4 + v7;
        local success, result = pcall(u2, u4, v7);

        if not success or result == false then
            u5:Disconnect();

            if u3 then
                u3();
            end;
        end;
    end);

    return u5;
end;

local function hasEffect(p8, p9) -- Line: 48
    -- upvalues: HttpService (copy)
    if p8 then
        p8 = p8:GetAttribute("Effects");
    end;

    if not p8 then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p8);

    if success then
        if type(result) == "table" then
            success = result[p9] ~= nil;
        else
            success = false;
        end;
    end;

    return success;
end;

local function numbers(p10) -- Line: 55
    local v11 = {};

    for _, v in ipairs(p10) do
        table.insert(v11, NumberSequenceKeypoint.new(v[1], v[2]));
    end;

    return NumberSequence.new(v11);
end;

local function emitter(p12, p13) -- Line: 63
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.LightEmission = 0;

    for i, v in pairs(p13) do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = p12;

    return ParticleEmitter;
end;

local function anchorAt(p14, p15) -- Line: 76
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "PursuerFX";
    Attachment.WorldCFrame = p14;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(p15));

    return Attachment;
end;

local function feetY(p16) -- Line: 85
    local v17 = nil;

    for _, v in ipairs({ "Left Leg", "Right Leg" }) do
        local v18 = p16:FindFirstChild(v);

        if v18 then
            local v19 = v18.Position.Y - math.abs(v18.CFrame.UpVector.Y) * 0.5 * v18.Size.Y;

            if v17 then
                v17 = math.min(v17, v19) or v19;
            else
                v17 = v19;
            end;
        end;
    end;

    if v17 then
        return v17;
    end;

    local HumanoidRootPart = p16:FindFirstChild("HumanoidRootPart");

    return HumanoidRootPart and HumanoidRootPart.Position.Y - 3 or 0;
end;

local function newRope(p20, p21, p22) -- Line: 99
    -- upvalues: Color3_fromRGB_ret (copy)
    local Part = Instance.new("Part");
    Part.Name = "PursuerWire";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.1, 0.1, 0.1);
    Part.CFrame = CFrame.new();
    local v23 = {};

    for i = 1, p20 do
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;
        v23[i] = Attachment;
        local _ = i;
    end;

    local v24 = {};

    for i = 1, p22 and p20 and p20 or p20 - 1 do
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = v23[i];
        Beam.Attachment1 = v23[i % p20 + 1];
        Beam.Width0 = p21;
        Beam.Width1 = p21;
        Beam.Color = ColorSequence.new(Color3_fromRGB_ret);
        Beam.LightEmission = 0;
        Beam.LightInfluence = 1;
        Beam.FaceCamera = true;
        Beam.Segments = 1;
        Beam.Transparency = NumberSequence.new(0);
        Beam.Parent = Part;
        v24[i] = Beam;
        local _ = i;
    end;

    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Part, v23, v24;
end;

local function fadeBeams(p25, p26) -- Line: 137
    local NumberSequence_new_ret = NumberSequence.new(p26);

    for _, v in ipairs(p25) do
        v.Transparency = NumberSequence_new_ret;
    end;
end;

local function lineRope(p27, p28, p29, p30, p31, p32, p33, p34) -- Line: 144
    local v35 = #p27;

    for i, v in ipairs(p27) do
        local v36 = (i - 1) / (v35 - 1);
        local v37 = 4 * v36 * (1 - v36);
        local v38 = math.sin(v36 * 3.141592653589793 * (p34 or 1) + p32) * v37;
        v.Position = p28:Lerp(p29, v36) - Vector3.new(0, 1, 0) * p30 * v37 + p33 * p31 * v38;
    end;
end;

local function ringRope(p39, p40, p41, p42, p43, p44, p45, p46) -- Line: 154
    local v47 = #p39;

    for i, v in ipairs(p39) do
        local v48 = (i - 1) / v47 * 3.141592653589793 * 2;
        local v49 = 1 + p45 * math.sin(v48 * 3);
        v.Position = p40 + p41 * math.cos(v48) * p43 * v49 + p42 * math.sin(v48) * p44 * v49 + Vector3.new(0, 1, 0) * (p46 or 0) * math.sin(v48 * 2);
    end;
end;

local function makePeg() -- Line: 163
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
    local Model = Instance.new("Model");
    Model.Name = "SnarePeg";
    local Part = Instance.new("Part");
    Part.Name = "Shaft";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Size = Vector3.new(0.85, 0.17, 0.17);
    Part.Material = Enum.Material.Wood;
    Part.Color = Color3_fromRGB_ret2;
    local Part2 = Instance.new("Part");
    Part2.Name = "Cap";
    Part2.Shape = Enum.PartType.Cylinder;
    Part2.Size = Vector3.new(0.1, 0.27, 0.27);
    Part2.Material = Enum.Material.Metal;
    Part2.Color = Color3_fromRGB_ret3;

    for _, v in ipairs({ Part, Part2 }) do
        v.Anchored = true;
        v.CanCollide = false;
        v.CanQuery = false;
        v.CanTouch = false;
        v.CastShadow = false;
        v.Parent = Model;
    end;

    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Model, Part, Part2;
end;

local function placePeg(p50, p51, p52, p53, p54) -- Line: 190
    local Unit = (Vector3.new(0, 1, 0) + p53 * 0.35).Unit;
    local v55 = p52 + Unit * (0.42 + p54);
    local v56 = v55 - Unit * 0.42;
    p50.CFrame = CFrame.lookAt(v56, v56 + Unit) * CFrame.Angles(0, 1.5707963267948966, 0);
    p51.CFrame = CFrame.lookAt(v55, v55 + Unit) * CFrame.Angles(0, 1.5707963267948966, 0);

    return v55;
end;

local function dustAt(p57, p58, p59) -- Line: 199
    -- upvalues: GameSpeed (copy), numbers (copy)
    local CFrame_new_ret = CFrame.new(p57);
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "PursuerFX";
    Attachment.WorldCFrame = CFrame_new_ret;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(1.5));
    local v60 = {
        Texture = "rbxassetid://74019114506086",
        ZOffset = 0.2,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Size = numbers({ { 0, 1.1 }, { 1, 1.6 } }),
        Transparency = numbers({ { 0, 0.35 }, { 1, 1 } }),
        Color = ColorSequence.new(p59),
        Lifetime = NumberRange.new(0.6)
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.LightEmission = 0;

    for i, v in pairs(v60) do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    local v61 = {
        Texture = "rbxassetid://114864365794236",
        Acceleration = Vector3.new(0, -60, 0),
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(5, 9),
        SpreadAngle = Vector2.new(50, 50),
        Size = numbers({ { 0, 0.16 }, { 1, 0.08 } }),
        Color = ColorSequence.new(Color3.fromRGB(88, 70, 52)),
        Lifetime = NumberRange.new(0.3, 0.5),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-300, 300)
    };
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Rate = 0;
    ParticleEmitter2.Enabled = false;
    ParticleEmitter2.LightInfluence = 0;
    ParticleEmitter2.LightEmission = 0;

    for i, v in pairs(v61) do
        ParticleEmitter2[i] = v;
    end;

    ParticleEmitter2.Parent = Attachment;
    ParticleEmitter:Emit(1);
    ParticleEmitter2:Emit(p58);
end;

function v1.PursuerSound(u62, u63, u64, p65) -- Line: 230
    if not u64 then
        return;
    end;

    if p65 and p65 > 0 then
        task.delay(p65, function() -- Line: 233
            -- upvalues: u64 (copy), u62 (copy), u63 (copy)
            if u64.Parent then
                u62:PlaySound(u63, u64);
            end;
        end);

        return;
    end;

    u62:PlaySound(u63, u64);
end;

function v1.PursuerBeat(p66, p67, p68, p69) -- Line: 243
    -- upvalues: FX (copy), GameSpeed (copy)
    local v70 = FX.Sounds:FindFirstChild(p67);
    local v71 = v70 and v70:GetAttribute("Lead") or 0;
    p66:PursuerSound(p67, p68, GameSpeed.Time(p69) - v71);
end;

function v1.PursuerSnare(p72, p73, u74, p75) -- Line: 249
    -- upvalues: feetY (copy), newRope (copy), GameSpeed (copy), makePeg (copy), dustAt (copy), placePeg (copy), lineRope (copy), ringRope (copy), HttpService (copy), RunService (copy)
    local u76;

    if p73 then
        u76 = p73:FindFirstChild("LeftHand_Wire") or p73:FindFirstChild("Left Arm");
    else
        u76 = p73;
    end;

    if p73 then
        p73 = p73:FindFirstChild("HumanoidRootPart");
    end;

    local u77;

    if u74 then
        u77 = u74:FindFirstChild("HumanoidRootPart");
    else
        u77 = u74;
    end;

    if not (u76 and (p73 and u77)) then
        return;
    end;

    local u78 = p75 or 0.22;
    p72:PursuerSound("HuntsmanSnareToss", p73);
    p72:PursuerBeat("HuntsmanSnareSnap", u77, u78);
    local v79 = (p73.Position - u77.Position) * Vector3.new(1, 0, 1);
    local u80 = v79.Magnitude > 0.1 and v79.Unit or -u77.CFrame.LookVector;
    local Unit = u80:Cross(Vector3.new(0, 1, 0)).Unit;
    local u81 = feetY(u74);

    local function centreNow() -- Line: 261
        -- upvalues: u77 (copy), u81 (copy)
        return Vector3.new(u77.Position.X, u81 + 0.32, u77.Position.Z);
    end;

    local u82, u83, u84 = newRope(16, 0.085, true);
    local u85, u86, u87 = newRope(10, 0.065, false);
    local u88, u89, u90 = newRope(6, 0.065, false);
    local NumberSequence_new_ret = NumberSequence.new(1);

    for _, v in ipairs(u90) do
        v.Transparency = NumberSequence_new_ret;
    end;

    local u91 = {};
    local u92 = "Flight";
    local u93 = 0;
    local u94 = 0;
    local u95 = false;
    local u96 = GameSpeed.Clock();

    local function cleanup() -- Line: 272
        -- upvalues: u82 (copy), u85 (copy), u88 (copy), u91 (copy)
        u82:Destroy();
        u85:Destroy();
        u88:Destroy();

        for _, v in ipairs(u91) do
            v.Model:Destroy();
        end;
    end;

    local function plantPegs(p97) -- Line: 280
        -- upvalues: makePeg (ref), u81 (copy), Unit (copy), u80 (ref), u91 (copy), dustAt (ref)
        for _, v in ipairs({ 1, -1 }) do
            local v98, v99, v100 = makePeg();
            local v101 = Vector3.new(p97.X, u81, p97.Z) + Unit * v * 2.15 + u80 * 0.15 * v;
            table.insert(u91, {
                Rise = 0.45,
                Model = v98,
                Shaft = v99,
                Cap = v100,
                Offset = v101 - p97,
                Sign = v
            });
            dustAt(v101 + Vector3.new(0, 0.05, 0), 5, Color3.fromRGB(132, 116, 96));
        end;
    end;

    local function drawPegs(p102, p103, p104) -- Line: 288
        -- upvalues: u91 (copy), placePeg (ref), Unit (copy)
        local v105 = {};

        for i, v in ipairs(u91) do
            v.Rise = p104 or math.max(0, v.Rise - p103);
            v105[i] = placePeg(v.Shaft, v.Cap, p102 + v.Offset, Unit * v.Sign, v.Rise);
        end;

        return v105;
    end;

    local function drawTies(p106, p107, p108, p109, p110) -- Line: 296
        -- upvalues: lineRope (ref), u86 (copy), Unit (copy), u80 (ref), u89 (copy)
        if not (p106[1] and p106[2]) then
            return;
        end;

        lineRope(u86, p106[1] - Vector3.new(0, 0.12, 0), p107 + Unit * p108, p109, p110, 0, u80, 1);
        lineRope(u89, p106[2] - Vector3.new(0, 0.12, 0), p107 - Unit * p108, p109, -p110, 0, u80, 1);
    end;

    local function u127(p111, p112) -- Line: 301
        -- upvalues: u77 (copy), u82 (copy), u81 (copy), u92 (ref), u78 (ref), u76 (copy), ringRope (ref), u83 (copy), Unit (copy), u80 (ref), lineRope (ref), u86 (copy), u93 (ref), plantPegs (copy), u90 (copy), drawPegs (copy), drawTies (copy), u95 (ref), u74 (copy), HttpService (ref), u94 (ref), GameSpeed (ref), u96 (copy), u84 (copy), u87 (copy), u91 (copy)
        if not (u77.Parent and u82.Parent) then
            return false;
        end;

        local Vector3_new_ret = Vector3.new(u77.Position.X, u81 + 0.32, u77.Position.Z);

        if u92 == "Flight" then
            local v113 = p111 / math.max(u78, 0.05);
            local math_clamp_ret = math.clamp(v113, 0, 1);
            local Position = u76.Position;
            local v114 = Position:Lerp(Vector3_new_ret, math_clamp_ret) + Vector3.new(0, 5.6, 0) * math_clamp_ret * (1 - math_clamp_ret);
            local v115 = math_clamp_ret * 1.35 + 0.25;
            ringRope(u83, v114, Unit, u80, v115, v115 * 0.7, (1 - math_clamp_ret) * 0.08, (1 - math_clamp_ret) * 0.15);
            lineRope(u86, Position, v114 + u80 * v115 * 0.7, (1 - math_clamp_ret) * 0.6, (1 - math_clamp_ret) * 0.3, p111 * 18, Unit, 2);

            if math_clamp_ret >= 1 then
                u92 = "Snap";
                u93 = p111;
                plantPegs(Vector3_new_ret);
                local NumberSequence_new_ret2 = NumberSequence.new(0);

                for _, v in ipairs(u90) do
                    v.Transparency = NumberSequence_new_ret2;
                end;
            end;
        elseif u92 == "Snap" then
            local v116 = p111 - u93;
            local math_clamp_ret = math.clamp(v116 / 0.08, 0, 1);
            local v117 = math.exp(-14 * v116) * math.sin(v116 * 70) * 0.14;
            local v118 = (1 - (1 - math_clamp_ret) ^ 3) * -0.6000000000000001 + 1.6;
            ringRope(u83, Vector3_new_ret, Unit, u80, v118 * 1.25 * (v117 + 1), v118 * 0.8 * (v117 + 1), 0, 0);
            drawTies(drawPegs(Vector3_new_ret, p112 * 8), Vector3_new_ret, v118 * 1.25, 0, math.exp(-10 * v116) * math.sin(v116 * 55) * 0.12);

            if not u95 then
                local v119 = u74;

                if v119 then
                    v119 = v119:GetAttribute("Effects");
                end;

                local v120;

                if v119 then
                    local v121;
                    v120, v121 = pcall(HttpService.JSONDecode, HttpService, v119);

                    if v120 then
                        if type(v121) == "table" then
                            v120 = v121.Rooted ~= nil;
                        else
                            v120 = false;
                        end;
                    end;
                else
                    v120 = false;
                end;

                if v120 then
                    u95 = true;
                end;
            end;

            if v116 > 0.6 then
                u92 = u95 and "Hold" or "Release";
                u94 = p111;
            end;
        elseif u92 == "Hold" then
            ringRope(u83, Vector3_new_ret, Unit, u80, 1.25, 0.8, 0, 0);
            drawTies(drawPegs(Vector3_new_ret, p112 * 8), Vector3_new_ret, 1.25, 0, 0);

            if math.floor(p111 * 5) ~= math.floor((p111 - p112) * 5) then
                local v122 = u74;

                if v122 then
                    v122 = v122:GetAttribute("Effects");
                end;

                local v123;

                if v122 then
                    local v124;
                    v123, v124 = pcall(HttpService.JSONDecode, HttpService, v122);

                    if v123 then
                        if type(v124) == "table" then
                            v123 = v124.Rooted ~= nil;
                        else
                            v123 = false;
                        end;
                    end;
                else
                    v123 = false;
                end;

                if not v123 or GameSpeed.Clock() - u96 > 60 then
                    u92 = "Release";
                    u94 = p111;
                end;
            end;
        elseif u92 == "Release" then
            local math_clamp_ret = math.clamp((p111 - u94) / 0.4, 0, 1);
            local v125 = math_clamp_ret * 0.35 + 1;
            local v126 = Vector3_new_ret - Vector3.new(0, 0.256, 0) * math_clamp_ret;
            ringRope(u83, v126, Unit, u80, v125 * 1.25, v125 * 0.8, math_clamp_ret * 0.06, 0);
            drawTies(drawPegs(Vector3_new_ret, 0, math_clamp_ret * 0.25), v126, v125 * 1.25, math_clamp_ret * 0.2, 0);
            local NumberSequence_new_ret2 = NumberSequence.new(math_clamp_ret);

            for _, v in ipairs(u84) do
                v.Transparency = NumberSequence_new_ret2;
            end;

            local NumberSequence_new_ret3 = NumberSequence.new(math_clamp_ret);

            for _, v in ipairs(u87) do
                v.Transparency = NumberSequence_new_ret3;
            end;

            local NumberSequence_new_ret4 = NumberSequence.new(math_clamp_ret);

            for _, v in ipairs(u90) do
                v.Transparency = NumberSequence_new_ret4;
            end;

            for _, v in ipairs(u91) do
                v.Shaft.Transparency = math_clamp_ret;
                v.Cap.Transparency = math_clamp_ret;
            end;

            if math_clamp_ret >= 1 then
                return false;
            end;
        end;

        return true;
    end;

    local u128 = 0;
    local u129 = nil;
    u129 = RunService.Heartbeat:Connect(function(p130) -- Line: 36
        -- upvalues: GameSpeed (ref), u128 (ref), u127 (copy), u129 (ref), cleanup (copy)
        local v131 = p130 * GameSpeed.Get();
        u128 = u128 + v131;
        local success, result = pcall(u127, u128, v131);

        if not success or result == false then
            u129:Disconnect();

            if cleanup then
                cleanup();
            end;
        end;
    end);
end;

function v1.PursuerThrow(u132, u133, p134, p135, p136, p137) -- Line: 360
    -- upvalues: newRope (copy), lineRope (copy), RunService (copy), GameSpeed (copy)
    local v138;

    if u133 then
        v138 = u133:FindFirstChild("Spear");
    else
        v138 = u133;
    end;

    local u139;

    if u133 then
        u139 = u133:FindFirstChild("RightGrip");
    else
        u139 = u133;
    end;

    if u133 then
        u133 = u133:FindFirstChild("HumanoidRootPart");
    end;

    if p134 then
        p134 = p134:FindFirstChild("HumanoidRootPart");
    end;

    if not (v138 and (u139 and (u133 and p134))) then
        return;
    end;

    local Model = Instance.new("Model");
    Model.Name = "HuntsmanThrownSpear";
    local CFrame2 = u139.CFrame;
    local u140 = {};
    local u141 = {};
    local u142 = p135 or 0.24;
    local u143 = p136 or 0.2;
    local u144 = p137 or 0.38;

    for _, descendant in ipairs(v138:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v145 = descendant:Clone();

            if v145 then
                local v146 = descendant;

                for _, child in ipairs(v145:GetChildren()) do
                    if child:IsA("JointInstance") or (child:IsA("WeldConstraint") or (child:IsA("Sound") or (child:IsA("Trail") or (child:IsA("Attachment") or child:IsA("ParticleEmitter"))))) then
                        child:Destroy();
                    end;
                end;

                local Attribute = v146:GetAttribute("ThrowBase");
                v145.Transparency = Attribute ~= nil and Attribute or v146.Transparency;
                v145:SetAttribute("ThrowBase", nil);
                v145.Anchored = true;
                v145.CanCollide = false;
                v145.CanQuery = false;
                v145.CanTouch = false;
                v145.Parent = Model;
                table.insert(u140, v145);
                table.insert(u141, CFrame2:ToObjectSpace(v146.CFrame));
            end;
        end;
    end;

    if #u140 == 0 then
        return;
    end;

    local v147 = p134.Position + Vector3.new(0, 0.4, 0);
    local Position = u139.Position;
    local Unit = (v147 - Position).Unit;
    local CFrame_lookAt_ret = CFrame.lookAt(Position, v147);
    local CFrame_lookAt_ret2 = CFrame.lookAt(v147 - Unit * 1.2, v147);
    local v148 = Unit:Cross(Vector3.new(0, 1, 0));
    local u149 = v148.Magnitude > 0.01 and v148.Unit or Vector3.new(1, 0, 0);
    local table_create_ret = table.create(#u140);

    local function place(p150) -- Line: 402
        -- upvalues: u141 (copy), table_create_ret (copy), u140 (copy)
        for i, v in ipairs(u141) do
            table_create_ret[i] = p150 * v;
        end;

        workspace:BulkMoveTo(u140, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
    end;

    for i, v in ipairs(u141) do
        table_create_ret[i] = CFrame_lookAt_ret * v;
    end;

    workspace:BulkMoveTo(u140, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u151, u152, u153 = newRope(12, 0.055, false);
    u132:PursuerSound("HuntsmanWireThrow", u133);
    local u154 = u142 + u143;
    local u155 = u154 + u144;
    local u156 = false;
    local u157 = CFrame_lookAt_ret;

    local function u167(p158) -- Line: 416
        -- upvalues: Model (copy), u139 (copy), u142 (ref), u157 (ref), CFrame_lookAt_ret (copy), CFrame_lookAt_ret2 (copy), u141 (copy), table_create_ret (copy), u140 (copy), lineRope (ref), u152 (copy), u149 (ref), u154 (copy), u143 (ref), u155 (copy), u156 (ref), u132 (copy), u133 (copy), u144 (ref), u153 (copy)
        if not (Model.Parent and u139.Parent) then
            return false;
        end;

        local Position2 = u139.Position;

        if p158 < u142 then
            local v159 = p158 / u142;
            u157 = CFrame_lookAt_ret:Lerp(CFrame_lookAt_ret2, v159) + Vector3.new(0, 2, 0) * v159 * (1 - v159);
            local v160 = u157;

            for i, v in ipairs(u141) do
                table_create_ret[i] = v160 * v;
            end;

            workspace:BulkMoveTo(u140, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
            lineRope(u152, u157 * Vector3.new(0, 0.23, 2.78), Position2, 0.45 * (1 - v159) + 0.05, 0.22 * (1 - v159), p158 * 22, u149, 3);
        elseif p158 < u154 then
            u157 = CFrame_lookAt_ret2;
            local v161 = u157;

            for i, v in ipairs(u141) do
                table_create_ret[i] = v161 * v;
            end;

            workspace:BulkMoveTo(u140, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
            local v162 = p158 - u142;
            local v163 = math.exp(-9 * v162) * math.sin(v162 * 60) * 0.16;
            lineRope(u152, u157 * Vector3.new(0, 0.23, 2.78), Position2, math.clamp(v162 / u143, 0, 1) * 0.06 + 0.02, v163, 0, u149, 1);
        else
            if p158 >= u155 then
                return false;
            end;

            if not u156 then
                u156 = true;
                u132:PursuerSound("HuntsmanWireReel", u133);
            end;

            local v164 = (p158 - u154) / u144;
            local v165 = v164 * v164;
            u157 = CFrame_lookAt_ret2:Lerp(u139.CFrame, v165);
            local v166 = u157;

            for i, v in ipairs(u141) do
                table_create_ret[i] = v166 * v;
            end;

            workspace:BulkMoveTo(u140, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
            lineRope(u152, u157 * Vector3.new(0, 0.23, 2.78), Position2, 0.35 * (1 - v165), 0.18 * (1 - v165), -p158 * 30, (Vector3.new(0, 1, 0)):Cross(u149), 2);
            local math_clamp_ret = math.clamp((v164 - 0.75) * 4, 0, 1);
            local NumberSequence_new_ret = NumberSequence.new(math_clamp_ret);

            for _, v in ipairs(u153) do
                v.Transparency = NumberSequence_new_ret;
            end;
        end;

        return true;
    end;

    local function u168() -- Line: 446
        -- upvalues: Model (copy), u151 (copy)
        Model:Destroy();
        u151:Destroy();
    end;

    local u169 = 0;
    local u170 = nil;
    u170 = RunService.Heartbeat:Connect(function(p171) -- Line: 36
        -- upvalues: GameSpeed (ref), u169 (ref), u167 (copy), u170 (ref), u168 (copy)
        local v172 = p171 * GameSpeed.Get();
        u169 = u169 + v172;
        local success, result = pcall(u167, u169, v172);

        if not success or result == false then
            u170:Disconnect();

            if u168 then
                u168();
            end;
        end;
    end);
    game.Debris:AddItem(Model, GameSpeed.Time(u155 + 1) + 4);
    game.Debris:AddItem(u151, GameSpeed.Time(u155 + 1) + 4);
end;

function v1.PursuerLunge(u173, u174) -- Line: 454
    -- upvalues: GameSpeed (copy), numbers (copy), Color3_fromRGB_ret4 (copy)
    local v175;

    if u174 then
        v175 = u174:FindFirstChild("HumanoidRootPart");
    else
        v175 = u174;
    end;

    if not v175 then
        return;
    end;

    u173:PursuerSound("LamplessLungeOut", v175);
    local CFrame_new_ret = CFrame.new(v175.Position);
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "PursuerFX";
    Attachment.WorldCFrame = CFrame_new_ret;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(2.5));
    local v176 = {
        Texture = "rbxassetid://71810493414251",
        Drag = 2.2,
        Acceleration = Vector3.new(0, 0.6, 0),
        ZOffset = 1,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Size = numbers({ { 0, 1.6 }, { 1, 3.2 } }),
        Transparency = numbers({ { 0, 0.15 }, { 0.6, 0.45 }, { 1, 1 } }),
        Lifetime = NumberRange.new(0.9, 1.3),
        Speed = NumberRange.new(1.5, 4.5),
        SpreadAngle = Vector2.new(180, 180)
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.LightEmission = 0;

    for i, v in pairs(v176) do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    local v177 = {
        Texture = "rbxassetid://93545138342424",
        LightInfluence = 0.3,
        Drag = 3,
        ZOffset = 1.4,
        Size = numbers({ { 0, 1.6 }, { 1, 3.4 } }),
        Transparency = numbers({ { 0, 0.2 }, { 0.5, 0.5 }, { 1, 1 } }),
        Color = ColorSequence.new(Color3.fromRGB(84, 82, 94)),
        Lifetime = NumberRange.new(0.8, 1.2),
        Speed = NumberRange.new(2, 4),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-40, 40)
    };
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Rate = 0;
    ParticleEmitter2.Enabled = false;
    ParticleEmitter2.LightInfluence = 0;
    ParticleEmitter2.LightEmission = 0;

    for i, v in pairs(v177) do
        ParticleEmitter2[i] = v;
    end;

    ParticleEmitter2.Parent = Attachment;
    local v178 = {
        Texture = "rbxassetid://114864365794236",
        Drag = 3,
        Acceleration = Vector3.new(0, -8, 0),
        ZOffset = 1,
        Size = numbers({ { 0, 0.14 }, { 1, 0.06 } }),
        Color = ColorSequence.new(Color3.fromRGB(34, 32, 36)),
        Lifetime = NumberRange.new(0.5, 0.9),
        Speed = NumberRange.new(4, 9),
        SpreadAngle = Vector2.new(180, 180),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-200, 200)
    };
    local ParticleEmitter3 = Instance.new("ParticleEmitter");
    ParticleEmitter3.Rate = 0;
    ParticleEmitter3.Enabled = false;
    ParticleEmitter3.LightInfluence = 0;
    ParticleEmitter3.LightEmission = 0;

    for i, v in pairs(v178) do
        ParticleEmitter3[i] = v;
    end;

    ParticleEmitter3.Parent = Attachment;
    local v179 = {
        Texture = "rbxassetid://104048734112598",
        LightInfluence = 0.3,
        Drag = 2.5,
        Acceleration = Vector3.new(0, 0.5, 0),
        ZOffset = 1.5,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.Random,
        Size = numbers({ { 0, 0.2 }, { 1, 0.07 } }),
        Transparency = numbers({ { 0, 0.15 }, { 1, 1 } }),
        Color = ColorSequence.new(Color3.fromRGB(176, 170, 158)),
        Lifetime = NumberRange.new(0.6, 1),
        Speed = NumberRange.new(3, 7),
        SpreadAngle = Vector2.new(180, 180)
    };
    local ParticleEmitter4 = Instance.new("ParticleEmitter");
    ParticleEmitter4.Rate = 0;
    ParticleEmitter4.Enabled = false;
    ParticleEmitter4.LightInfluence = 0;
    ParticleEmitter4.LightEmission = 0;

    for i, v in pairs(v179) do
        ParticleEmitter4[i] = v;
    end;

    ParticleEmitter4.Parent = Attachment;
    ParticleEmitter2:Emit(7);
    ParticleEmitter:Emit(9);
    ParticleEmitter3:Emit(12);
    ParticleEmitter4:Emit(14);
    u173:Afterimage(u174, Color3_fromRGB_ret4);
    GameSpeed.Delay(0.08, function() -- Line: 520
        -- upvalues: u174 (copy), u173 (copy), Color3_fromRGB_ret4 (ref)
        if u174.Parent then
            u173:Afterimage(u174, Color3_fromRGB_ret4);
        end;
    end);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "PursuerTrail";
    Attachment2.Parent = v175;
    local v180 = {
        Texture = "rbxassetid://71810493414251",
        Drag = 2,
        ZOffset = 0.8,
        Rate = 36,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Size = numbers({ { 0, 1.1 }, { 1, 2.3 } }),
        Transparency = numbers({ { 0, 0.3 }, { 1, 1 } }),
        Lifetime = NumberRange.new(0.5, 0.8),
        Speed = NumberRange.new(0.4, 1.2),
        SpreadAngle = Vector2.new(60, 60)
    };
    local ParticleEmitter5 = Instance.new("ParticleEmitter");
    ParticleEmitter5.Rate = 0;
    ParticleEmitter5.Enabled = false;
    ParticleEmitter5.LightInfluence = 0;
    ParticleEmitter5.LightEmission = 0;

    for i, v in pairs(v180) do
        ParticleEmitter5[i] = v;
    end;

    ParticleEmitter5.Parent = Attachment2;
    ParticleEmitter5.Enabled = true;
    GameSpeed.Delay(0.5, function() -- Line: 542
        -- upvalues: ParticleEmitter5 (copy)
        ParticleEmitter5.Enabled = false;
    end);
    game.Debris:AddItem(Attachment2, GameSpeed.Time(0.5) + 1.2);
end;

function v1.PursuerFade(p181, p182) -- Line: 548
    -- upvalues: feetY (copy), GameSpeed (copy), numbers (copy)
    local v183;

    if p182 then
        v183 = p182:FindFirstChild("HumanoidRootPart");
    else
        v183 = p182;
    end;

    if not v183 then
        return;
    end;

    p181:PursuerSound("LamplessFade", v183);
    local v184 = feetY(p182);
    local CFrame_new_ret = CFrame.new(v183.Position.X, v184 + 1.2, v183.Position.Z);
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "PursuerFX";
    Attachment.WorldCFrame = CFrame_new_ret;
    Attachment.Parent = workspace.Terrain;
    game.Debris:AddItem(Attachment, GameSpeed.Time(3));
    local v185 = {
        Texture = "rbxassetid://71810493414251",
        Acceleration = Vector3.new(0, 1.2, 0),
        Drag = 0.6,
        ZOffset = 2.5,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Size = numbers({ { 0, 1.2 }, { 1, 2.8 } }),
        Transparency = numbers({ { 0, 0.6 }, { 0.2, 0.15 }, { 0.65, 0.45 }, { 1, 1 } }),
        Lifetime = NumberRange.new(1.1, 1.5),
        Speed = NumberRange.new(0.8, 1.6),
        SpreadAngle = Vector2.new(20, 20),
        EmissionDirection = Enum.NormalId.Top,
        Rotation = NumberRange.new(-15, 15),
        RotSpeed = NumberRange.new(-25, 25)
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.LightEmission = 0;

    for i, v in pairs(v185) do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    local v186 = {
        Texture = "rbxassetid://93545138342424",
        LightInfluence = 0.3,
        Acceleration = Vector3.new(0.6, 1, 0),
        Drag = 0.8,
        ZOffset = 2.6,
        Size = numbers({ { 0, 0.7 }, { 0.4, 1.5 }, { 1, 2.4 } }),
        Transparency = numbers({ { 0, 1 }, { 0.15, 0.3 }, { 0.7, 0.6 }, { 1, 1 } }),
        Color = ColorSequence.new(Color3.fromRGB(112, 110, 124)),
        Lifetime = NumberRange.new(1, 1.4),
        Speed = NumberRange.new(1.2, 2),
        SpreadAngle = Vector2.new(12, 12),
        EmissionDirection = Enum.NormalId.Top,
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-35, 35)
    };
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Rate = 0;
    ParticleEmitter2.Enabled = false;
    ParticleEmitter2.LightInfluence = 0;
    ParticleEmitter2.LightEmission = 0;

    for i, v in pairs(v186) do
        ParticleEmitter2[i] = v;
    end;

    ParticleEmitter2.Parent = Attachment;
    local v187 = {
        Texture = "rbxassetid://104048734112598",
        LightInfluence = 0.3,
        Acceleration = Vector3.new(0, 0.8, 0),
        Drag = 1,
        ZOffset = 2.7,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.Random,
        Size = numbers({ { 0, 0.18 }, { 1, 0.06 } }),
        Transparency = numbers({ { 0, 0.2 }, { 1, 1 } }),
        Color = ColorSequence.new(Color3.fromRGB(176, 170, 158)),
        Lifetime = NumberRange.new(0.9, 1.3),
        Speed = NumberRange.new(1, 2.4),
        SpreadAngle = Vector2.new(35, 35),
        EmissionDirection = Enum.NormalId.Top
    };
    local ParticleEmitter3 = Instance.new("ParticleEmitter");
    ParticleEmitter3.Rate = 0;
    ParticleEmitter3.Enabled = false;
    ParticleEmitter3.LightInfluence = 0;
    ParticleEmitter3.LightEmission = 0;

    for i, v in pairs(v187) do
        ParticleEmitter3[i] = v;
    end;

    ParticleEmitter3.Parent = Attachment;
    ParticleEmitter2:Emit(5);
    ParticleEmitter3:Emit(14);
    ParticleEmitter:Emit(6);

    for i = 1, 6 do
        local v188 = i / 6 * 3.141592653589793 * 2;
        local math_cos_ret = math.cos(v188);
        local math_sin_ret = math.sin(v188);
        local v189 = Vector3.new(math_cos_ret, 0, math_sin_ret) * 1.6;
        local v190 = Attachment.WorldPosition - Vector3.new(0, 0.9, 0) + v189;
        local CFrame_lookAt_ret = CFrame.lookAt(v190, v190 - v189);
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Name = "PursuerFX";
        Attachment2.WorldCFrame = CFrame_lookAt_ret;
        Attachment2.Parent = workspace.Terrain;
        game.Debris:AddItem(Attachment2, GameSpeed.Time(2));
        local v191 = {
            Texture = "rbxassetid://71810493414251",
            ZOffset = 0.6,
            FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
            FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
            EmissionDirection = Enum.NormalId.Front,
            Size = numbers({ { 0, 1.2 }, { 1, 0.5 } }),
            Transparency = numbers({ { 0, 0.5 }, { 1, 1 } }),
            Lifetime = NumberRange.new(0.45, 0.6),
            Speed = NumberRange.new(2.4, 3),
            SpreadAngle = Vector2.new(10, 10)
        };
        local ParticleEmitter4 = Instance.new("ParticleEmitter");
        ParticleEmitter4.Rate = 0;
        ParticleEmitter4.Enabled = false;
        ParticleEmitter4.LightInfluence = 0;
        ParticleEmitter4.LightEmission = 0;
        local _ = i;

        for i2, v in pairs(v191) do
            ParticleEmitter4[i2] = v;
        end;

        ParticleEmitter4.Parent = Attachment2;
        ParticleEmitter4:Emit(1);
    end;
end;

function v1.PursuerHorn(p192, u193) -- Line: 627
    -- upvalues: GameSpeed (copy), numbers (copy)
    local v194;

    if u193 then
        v194 = u193:FindFirstChild("HumanoidRootPart");
    else
        v194 = u193;
    end;

    if u193 then
        u193 = u193:FindFirstChild("Head");
    end;

    if not (v194 and u193) then
        return;
    end;

    p192:PursuerSound("HuntsmanHornCall", v194, GameSpeed.Time(0.25));
    GameSpeed.Delay(0.35, function() -- Line: 632
        -- upvalues: u193 (copy), numbers (ref), GameSpeed (ref)
        if not u193.Parent then
            return;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.Name = "PursuerBreath";
        Attachment.CFrame = CFrame.new(Vector3.new(0, -0.32, -0.74)) * CFrame.Angles(-0.20943951023931956, 0, 0);
        Attachment.Parent = u193;
        local v195 = {
            Texture = "rbxassetid://94894692818771",
            LightEmission = 1,
            Brightness = 1.6,
            Acceleration = Vector3.new(0, 2.5, 0),
            Drag = 1.5,
            Rate = 36,
            EmissionDirection = Enum.NormalId.Front,
            Orientation = Enum.ParticleOrientation.VelocityParallel,
            Rotation = NumberRange.new(90),
            Size = numbers({ { 0, 0.26 }, { 1, 0.05 } }),
            Transparency = numbers({ { 0, 0.9 }, { 0.15, 0 }, { 1, 1 } }),
            Color = ColorSequence.new(Color3.fromRGB(255, 176, 92), Color3.fromRGB(196, 72, 30)),
            Lifetime = NumberRange.new(0.35, 0.6),
            Speed = NumberRange.new(2.5, 5),
            SpreadAngle = Vector2.new(22, 22)
        };
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Rate = 0;
        ParticleEmitter.Enabled = false;
        ParticleEmitter.LightInfluence = 0;
        ParticleEmitter.LightEmission = 0;

        for i, v in pairs(v195) do
            ParticleEmitter[i] = v;
        end;

        ParticleEmitter.Parent = Attachment;
        local v196 = {
            Texture = "rbxassetid://93545138342424",
            LightInfluence = 0.4,
            Acceleration = Vector3.new(0, 0.8, 0),
            Drag = 1.2,
            Rate = 9,
            ZOffset = 0.4,
            EmissionDirection = Enum.NormalId.Front,
            Size = numbers({ { 0, 0.4 }, { 1, 1.6 } }),
            Transparency = numbers({ { 0, 0.7 }, { 0.3, 0.55 }, { 1, 1 } }),
            Color = ColorSequence.new(Color3.fromRGB(150, 118, 96), Color3.fromRGB(88, 80, 76)),
            Lifetime = NumberRange.new(0.7, 1),
            Speed = NumberRange.new(1.4, 2.4),
            SpreadAngle = Vector2.new(15, 15),
            Rotation = NumberRange.new(0, 360),
            RotSpeed = NumberRange.new(-30, 30)
        };
        local ParticleEmitter2 = Instance.new("ParticleEmitter");
        ParticleEmitter2.Rate = 0;
        ParticleEmitter2.Enabled = false;
        ParticleEmitter2.LightInfluence = 0;
        ParticleEmitter2.LightEmission = 0;

        for i, v in pairs(v196) do
            ParticleEmitter2[i] = v;
        end;

        ParticleEmitter2.Parent = Attachment;
        ParticleEmitter.Enabled = true;
        ParticleEmitter2.Enabled = true;
        GameSpeed.Delay(0.75, function() -- Line: 674
            -- upvalues: ParticleEmitter (copy), ParticleEmitter2 (copy)
            ParticleEmitter.Enabled = false;
            ParticleEmitter2.Enabled = false;
        end);
        game.Debris:AddItem(Attachment, GameSpeed.Time(0.75) + 1.2);
    end);
end;

function v1.PursuerHeard(p197, u198) -- Line: 682
    -- upvalues: numbers (copy), Color3_fromRGB_ret5 (copy), HttpService (copy)
    local v199;

    if u198 then
        v199 = u198:FindFirstChild("Torso") or u198:FindFirstChild("UpperTorso");
    else
        v199 = u198;
    end;

    if not v199 then
        return;
    end;

    for _, child in ipairs(v199:GetChildren()) do
        if child.Name == "PursuerChalk" then
            child:Destroy();
        end;
    end;

    local u200 = {};

    for _, v in ipairs({ Vector3.new(0.75, 0.95, 0), Vector3.new(-0.75, 0.95, 0), Vector3.new(0, 0.3, -0.55) }) do
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "PursuerChalk";
        Attachment.Position = v;
        Attachment.Parent = v199;
        table.insert(u200, Attachment);
    end;

    local u201 = u200[3];
    local v202 = {
        Texture = "rbxassetid://104048734112598",
        LightInfluence = 0.5,
        Drag = 2.5,
        ZOffset = 1.5,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
        FlipbookMode = Enum.ParticleFlipbookMode.Random,
        Size = numbers({ { 0, 0.6 }, { 1, 1.5 } }),
        Transparency = numbers({ { 0, 0.35 }, { 1, 1 } }),
        Color = ColorSequence.new(Color3_fromRGB_ret5),
        Lifetime = NumberRange.new(0.6, 0.9),
        Speed = NumberRange.new(0.8, 1.8),
        SpreadAngle = Vector2.new(180, 180)
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.LightEmission = 0;

    for i, v in pairs(v202) do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = u201;
    local u203 = {};

    for _, v in ipairs(u200) do
        local v204 = {
            Texture = "rbxassetid://104048734112598",
            LightInfluence = 0.4,
            LightEmission = 0.25,
            Acceleration = Vector3.new(0, -0.9, 0),
            ZOffset = 1.5,
            Rate = 5,
            FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2,
            FlipbookMode = Enum.ParticleFlipbookMode.Random,
            Size = numbers({ { 0, 0.45 }, { 1, 0.15 } }),
            Transparency = numbers({ { 0, 0.15 }, { 1, 1 } }),
            Color = ColorSequence.new(Color3_fromRGB_ret5),
            Lifetime = NumberRange.new(1, 1.4),
            Speed = NumberRange.new(0.15, 0.4),
            SpreadAngle = Vector2.new(180, 180)
        };
        local ParticleEmitter2 = Instance.new("ParticleEmitter");
        ParticleEmitter2.Rate = 0;
        ParticleEmitter2.Enabled = false;
        ParticleEmitter2.LightInfluence = 0;
        ParticleEmitter2.LightEmission = 0;

        for i, v2 in pairs(v204) do
            ParticleEmitter2[i] = v2;
        end;

        ParticleEmitter2.Parent = v;
        ParticleEmitter2.Enabled = true;
        table.insert(u203, ParticleEmitter2);
    end;

    ParticleEmitter:Emit(8);
    task.spawn(function() -- Line: 733
        -- upvalues: u201 (copy), u198 (copy), HttpService (ref), u203 (copy), u200 (copy)
        local os_clock_ret = os.clock();
        task.wait(0.5);

        while u201.Parent and (u198.Parent and os.clock() - os_clock_ret < 90) do
            local v205 = u198;

            if v205 then
                v205 = v205:GetAttribute("Effects");
            end;

            local v206;

            if v205 then
                local v207;
                v206, v207 = pcall(HttpService.JSONDecode, HttpService, v205);

                if v206 then
                    if type(v207) == "table" then
                        v206 = v207.Marked ~= nil;
                    else
                        v206 = false;
                    end;
                end;
            else
                v206 = false;
            end;

            if not v206 then
                break;
            end;

            task.wait(0.25);
        end;

        for _, v in ipairs(u203) do
            v.Enabled = false;
        end;

        for _, v in ipairs(u200) do
            game.Debris:AddItem(v, 1.5);
        end;
    end);
end;

return v1;
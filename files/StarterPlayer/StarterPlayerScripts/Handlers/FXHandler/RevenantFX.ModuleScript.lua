-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local FX = game.ReplicatedStorage.Storage.FX;
local v1 = {};

local function alive(p2) -- Line: 8
    local v3 = p2 and p2:IsDescendantOf(workspace) and p2:FindFirstChild("HumanoidRootPart");

    return v3;
end;

local function bezier(p4, p5, p6, p7) -- Line: 12
    local v8 = 1 - p7;

    return p4 * v8 * v8 + p5 * 2 * v8 * p7 + p6 * p7 * p7;
end;

function v1.RevenantDeathless(p9, p10) -- Line: 17
    local v11 = p10 and p10:IsDescendantOf(workspace) and p10:FindFirstChild("HumanoidRootPart");

    if not v11 then
        return;
    end;

    p9:SkillEffect("RevenantDeathless", p10, p10);
end;

function v1.RevenantDrain(p12, p13, p14) -- Line: 24
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy), Debris (copy)
    local v15 = p13 and p13:IsDescendantOf(workspace) and p13:FindFirstChild("HumanoidRootPart");

    if v15 then
        local v16 = p14 and p14:IsDescendantOf(workspace) and p14:FindFirstChild("HumanoidRootPart");

        if v16 then
            local RevenantDrain = FX.Skills:FindFirstChild("RevenantDrain");

            if RevenantDrain then
                RevenantDrain = RevenantDrain:FindFirstChild("Mote");
            end;

            local v17 = p12:BodyPart(p13);
            local u18 = p12:BodyPart(p14);

            if not (RevenantDrain and (v17 and u18)) then
                return;
            end;

            p12:PlaySound("SoulDrain", u18);
            local u19 = RevenantDrain:Clone();
            u19.Parent = workspace.Terrain;
            local Position = v17.Position;
            u19.WorldPosition = Position;
            local u20 = GameSpeed.Time(RevenantDrain:GetAttribute("Duration") or 0.45);
            local u21 = RevenantDrain:GetAttribute("Lift") or 2.2;
            local os_clock_ret = os.clock();
            local u22 = nil;
            u22 = RunService.RenderStepped:Connect(function() -- Line: 44
                -- upvalues: os_clock_ret (copy), u20 (copy), u18 (copy), u22 (ref), u19 (copy), Debris (ref), Position (copy), u21 (copy)
                local v23 = (os.clock() - os_clock_ret) / u20;

                if v23 >= 1 or not u18.Parent then
                    u22:Disconnect();

                    for _, child in u19:GetChildren() do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = false;
                        end;
                    end;

                    Debris:AddItem(u19, 1.5);

                    return;
                end;

                local v24 = v23 * v23 * (3 - 2 * v23);
                local Position2 = u18.Position;
                local v25 = (Position + Position2) / 2 + Vector3.new(0, u21, 0);
                local v26 = 1 - v24;
                u19.WorldPosition = Position * v26 * v26 + v25 * 2 * v26 * v24 + Position2 * v24 * v24;
            end);
        end;
    end;
end;

local Color3_fromRGB_ret = Color3.fromRGB(90, 255, 110);
local Color3_fromRGB_ret2 = Color3.fromRGB(205, 255, 200);
local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret2), ColorSequenceKeypoint.new(0.5, Color3_fromRGB_ret), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret2) });

local function greenBolt(p27, p28, p29, p30, p31) -- Line: 74
    -- upvalues: ColorSequence_new_ret (copy), GameSpeed (copy)
    if not (p27 and p28) then
        return;
    end;

    local v32 = p28 - p27;
    local Magnitude = v32.Magnitude;

    if Magnitude < 0.05 then
        return;
    end;

    local new = require(game.ReplicatedStorage.Classes.LightningBolt).new;
    local v33 = {
        WorldPosition = p27,
        WorldAxis = v32.Unit
    };
    local v34 = {
        WorldPosition = p28,
        WorldAxis = v32.Unit
    };
    local math_floor_ret = math.floor(Magnitude * 1.3);
    local v35 = new(v33, v34, (math.clamp(math_floor_ret, 6, 40)));
    v35.Color = ColorSequence_new_ret;
    v35.Thickness = p29 or 0.22;
    local v36 = p31 or math.clamp(Magnitude * 0.07, 0.3, 2.2);
    v35.MinRadius = 0;
    v35.MaxRadius = v36;
    v35.Frequency = 2;
    v35.AnimationSpeed = 9;
    v35.MinThicknessMultiplier = 0.4;
    v35.MaxThicknessMultiplier = 1;
    v35.FadeLength = 0.3;
    v35.PulseLength = 1.2;
    v35.PulseSpeed = 1.2 / math.max(0.05, p30 or 0.18) * GameSpeed.Get();
end;

local function greenFlash(p37, p38, p39) -- Line: 92
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), Debris (copy)
    if not p37 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Shape = Enum.PartType.Ball;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret2;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(1, 1, 1) * p38;
    Part.Transparency = 0.2;
    Part.CFrame = CFrame.new(p37);
    Part.Parent = workspace.Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = p38 * 6;
    PointLight.Brightness = 3;
    PointLight.Parent = Part;
    local TweenService = game:GetService("TweenService");
    TweenService:Create(Part, GameSpeed.TweenInfo(p39 or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(1, 1, 1) * p38 * 1.8
    }):Play();
    TweenService:Create(PointLight, GameSpeed.TweenInfo(p39 or 0.15), {
        Brightness = 0
    }):Play();
    Debris:AddItem(Part, (p39 or 0.15) + 0.2);
end;

local function greenPiece(p40, p41, p42, p43) -- Line: 114
    -- upvalues: FX (copy), GameSpeed (copy), Debris (copy)
    local Storm = FX:FindFirstChild("Storm");

    if Storm then
        Storm = Storm:FindFirstChild(p40);
    end;

    if not (Storm and p41) then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p41);
    Part.Parent = workspace.Terrain;
    local v44 = Storm:Clone();
    v44.Parent = Part;
    local v45 = 0;

    for _, descendant in v44:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            if p43 and not p43[descendant.Name] then
                descendant:Destroy();
            else
                local u46 = descendant;
                local v47 = {};

                for _, v in descendant.Size.Keypoints do
                    table.insert(v47, NumberSequenceKeypoint.new(v.Time, v.Value * p42, v.Envelope * p42));
                end;

                u46.Size = NumberSequence.new(v47);
                u46.Speed = NumberRange.new(u46.Speed.Min * p42, u46.Speed.Max * p42);
                u46.Acceleration = u46.Acceleration * p42;
                local v48 = {};

                for _, v in u46.Color.Keypoints do
                    local _, _, v49 = v.Value:ToHSV();
                    local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
                    local Time = v.Time;
                    local v50 = v49 < 0.2 and v.Value or Color3.fromHSV(0.34, 0.65, v49);
                    table.insert(v48, ColorSequenceKeypoint_new(Time, v50));
                end;

                u46.Color = ColorSequence.new(v48);
                local u51 = u46:GetAttribute("EmitCount") or 1;
                local v52 = u46:GetAttribute("EmitDelay") or 0;
                v45 = math.max(v45, v52 + u46.Lifetime.Max);
                GameSpeed.Delay(v52, function() -- Line: 149
                    -- upvalues: u46 (copy), u51 (copy)
                    if u46.Parent then
                        u46:Emit(u51);
                    end;
                end);
            end;
        end;
    end;

    Debris:AddItem(Part, v45 + 1);
end;

local function feetOf(p53) -- Line: 159
    local v54;

    if p53 then
        v54 = p53:FindFirstChild("HumanoidRootPart");
    else
        v54 = p53;
    end;

    if not v54 then
        return nil;
    end;

    local v55 = p53:FindFirstChildOfClass("Humanoid");

    return v54.Position - Vector3.new(0, v55 and (v55.HipHeight + v54.Size.Y / 2 or 3) or 3, 0);
end;

local function centreOf(p56) -- Line: 167
    if p56 then
        p56 = p56:FindFirstChild("Torso") or (p56:FindFirstChild("UpperTorso") or p56:FindFirstChild("HumanoidRootPart"));
    end;

    if p56 then
        p56 = p56.Position;
    end;

    return p56;
end;

local function crackleOn(p57, p58, p59) -- Line: 172
    -- upvalues: greenBolt (copy)
    local v60 = {};

    for _, descendant in p57:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Transparency < 0.9 and descendant.Name ~= "HumanoidRootPart") then
            table.insert(v60, descendant);
        end;
    end;

    if #v60 == 0 then
        return;
    end;

    for i = 1, p58 do
        local v61 = v60[math.random(1, #v60)];
        local Position = (v61.CFrame * CFrame.new((math.random() - 0.5) * v61.Size.X, (math.random() - 0.5) * v61.Size.Y, (math.random() - 0.5) * v61.Size.Z)).Position;
        local v62 = math.random() - 0.5;
        local v63 = math.random() - 0.3;
        local v64 = math.random() - 0.5;
        greenBolt(Position, Position + Vector3.new(v62, v63, v64).Unit * (p59 * (0.5 + math.random() * 0.5)), 0.07, 0.12, p59 * 0.25);
        local _ = i;
    end;
end;

local function strikeAt(u65, p66) -- Line: 188
    -- upvalues: greenBolt (copy), greenFlash (copy), greenPiece (copy), GameSpeed (copy), crackleOn (copy)
    local v67;

    if u65 then
        v67 = u65:FindFirstChild("HumanoidRootPart");
    else
        v67 = u65;
    end;

    local v68;

    if v67 then
        local v69 = u65:FindFirstChildOfClass("Humanoid");
        v68 = v67.Position - Vector3.new(0, v69 and (v69.HipHeight + v67.Size.Y / 2 or 3) or 3, 0);
    else
        v68 = nil;
    end;

    if not v68 then
        return;
    end;

    local v70 = (math.random() - 0.5) * 4;
    local v71 = (math.random() - 0.5) * 4;
    local v72 = v68 + Vector3.new(v70, 45, v71);
    greenBolt(v72, v68, 0.6 * p66, 0.3, 3);
    greenBolt(v72, v68, 0.2 * p66, 0.22, 1.5);
    local v73;

    if u65 then
        v73 = u65:FindFirstChild("Torso") or (u65:FindFirstChild("UpperTorso") or u65:FindFirstChild("HumanoidRootPart"));
    else
        v73 = u65;
    end;

    if v73 then
        v73 = v73.Position;
    end;

    greenFlash(v73, 2.4 * p66, 0.18);
    greenPiece("Strike", v68, 0.45 * p66);
    greenPiece("Burst", v68, 0.22 * p66, {
        spex = true,
        Flashhhh = true,
        ["4g"] = true,
        lightningstuffs = true,
        smoke2 = true,
        ["3"] = true
    });
    GameSpeed.Delay(0.15, function() -- Line: 197
        -- upvalues: u65 (copy), crackleOn (ref)
        if u65.Parent then
            crackleOn(u65, 6, 1.6);
        end;
    end);
end;

function v1.RevenantShockingReanimation(u74, u75, u76, p77) -- Line: 204
    -- upvalues: strikeAt (copy), GameSpeed (copy), crackleOn (copy), greenBolt (copy)
    local v78 = u75 and u75:IsDescendantOf(workspace) and u75:FindFirstChild("HumanoidRootPart");

    if not v78 then
        return;
    end;

    pcall(u74.PlaySound, u74, "StormStrike", u75:FindFirstChild("HumanoidRootPart"));
    strikeAt(u75, 1.2);
    GameSpeed.Delay(0.2, function() -- Line: 210
        -- upvalues: u75 (copy), crackleOn (ref)
        if u75.Parent then
            crackleOn(u75, 10, 2.4);
        end;
    end);
    GameSpeed.Delay(p77 or 0.3, function() -- Line: 215
        -- upvalues: u75 (copy), u76 (copy), GameSpeed (ref), greenBolt (ref), strikeAt (ref), u74 (copy)
        local u79 = u75;

        if u79 then
            u79 = u79:FindFirstChild("Torso") or (u79:FindFirstChild("UpperTorso") or u79:FindFirstChild("HumanoidRootPart"));
        end;

        if u79 then
            u79 = u79.Position;
        end;

        for i, v in u76 or {} do
            local v80 = v and v:IsDescendantOf(workspace) and v:FindFirstChild("HumanoidRootPart");

            if v80 then
                GameSpeed.Delay((i - 1) * 0.05, function() -- Line: 219
                    -- upvalues: v (copy), greenBolt (ref), u79 (copy), strikeAt (ref), u74 (ref)
                    local v81 = v;
                    local v82 = v81 and v81:IsDescendantOf(workspace) and v81:FindFirstChild("HumanoidRootPart");

                    if not v82 then
                        return;
                    end;

                    local v83 = v;

                    if v83 then
                        v83 = v83:FindFirstChild("Torso") or (v83:FindFirstChild("UpperTorso") or v83:FindFirstChild("HumanoidRootPart"));
                    end;

                    if v83 then
                        v83 = v83.Position;
                    end;

                    greenBolt(u79, v83, 0.25, 0.25);
                    strikeAt(v, 1);
                    pcall(u74.PlaySound, u74, "StormStrike", v:FindFirstChild("HumanoidRootPart"));
                end);
            end;
        end;
    end);
end;

local u84 = {
    Torso = 1.5,
    Head = 0.7,
    ["Left Arm"] = 1,
    ["Right Arm"] = 1,
    ["Left Leg"] = 0.8,
    ["Right Leg"] = 0.8
};
local u85 = {
    Top = 0.25,
    Front = 0.22,
    Back = 0.2,
    Left = 0.125,
    Right = 0.125
};
local u86 = {};
local u87 = 0;

local function scaledClone(p88, p89) -- Line: 238
    local v90 = p88:Clone();

    if v90:IsA("ParticleEmitter") then
        local v91 = {};

        for _, v in v90.Size.Keypoints do
            table.insert(v91, NumberSequenceKeypoint.new(v.Time, v.Value * p89, v.Envelope * p89));
        end;

        v90.Size = NumberSequence.new(v91);
        v90.Speed = NumberRange.new(v90.Speed.Min * p89, v90.Speed.Max * p89);
        v90.Acceleration = v90.Acceleration * p89;
    end;

    return v90;
end;

local function burstAt(p92, p93, p94, p95) -- Line: 252
    -- upvalues: scaledClone (copy), GameSpeed (copy), Debris (copy)
    if not (p93 and p94) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = p94;
    local v96 = 0;

    for _, child in p93:GetChildren() do
        if child:IsA("ParticleEmitter") then
            local u97 = scaledClone(child, p95);
            u97.Parent = Attachment;
            local v98 = (child:GetAttribute("EmitDelay") or 0) + child.Lifetime.Max;
            v96 = math.max(v96, v98);
            GameSpeed.Delay(child:GetAttribute("EmitDelay") or 0, function() -- Line: 264
                -- upvalues: u97 (copy), child (copy)
                if u97.Parent then
                    u97:Emit(child:GetAttribute("EmitCount") or 1);
                end;
            end);
        end;
    end;

    Debris:AddItem(Attachment, v96 + 0.5);
end;

local function vengefulIgnite(p99, p100) -- Line: 274
    -- upvalues: u86 (copy), FX (copy), u84 (copy), u85 (copy), scaledClone (copy), burstAt (copy)
    if u86[p100] and not u86[p100].Out then
        return;
    end;

    local RevenantVengeful = FX.Skills:FindFirstChild("RevenantVengeful");
    local Torso = p100:FindFirstChild("Torso");

    if not (RevenantVengeful and Torso) then
        return;
    end;

    if u86[p100] then
        for _, v in u86[p100].Items do
            v:Destroy();
        end;
    end;

    local Scale = p100:GetScale();
    local v101 = {};

    for _, v in (RevenantVengeful:GetAttribute("HeadFaces") or "Top,Back,Left,Right"):split(",") do
        v101[v] = true;
    end;

    local v102 = {};

    for _, v in (RevenantVengeful.Smoke:GetAttribute("Parts") or "Head,Torso"):split(",") do
        v102[v] = true;
    end;

    local v103 = {
        Level = 0,
        Items = {},
        Emitters = {}
    };

    for i, v in u84 do
        local v104 = p100:FindFirstChild(i);

        if v104 then
            local v105 = i;
            local v106 = v;

            for _, child in RevenantVengeful.Limb:GetChildren() do
                local v107 = (child:GetAttribute("Faces") or "Top"):split(",");
                local v108 = child;
                local v109 = 0;

                for _, v2 in v107 do
                    if v105 ~= "Head" or v101[v2] then
                        v109 = v109 + (u85[v2] or 0);
                    end;
                end;

                for _, v2 in v107 do
                    if v109 > 0 and (u85[v2] and (v105 ~= "Head" or v101[v2])) then
                        local v110 = scaledClone(v108, Scale);
                        v110.Name = "Vengeful" .. v108.Name .. v2;
                        v110.EmissionDirection = Enum.NormalId[v2];
                        v110.Rate = 0;
                        v110.Enabled = true;
                        v110.Parent = v104;
                        table.insert(v103.Items, v110);
                        table.insert(v103.Emitters, { v110, v108.Rate * v106 * u85[v2] / v109 });
                    end;
                end;
            end;

            if v102[v105] then
                local v111 = scaledClone(RevenantVengeful.Smoke, Scale);
                v111.Name = "VengefulSmoke";
                v111.Rate = 0;
                v111.Enabled = true;
                v111.Parent = v104;
                table.insert(v103.Items, v111);
                table.insert(v103.Emitters, { v111, RevenantVengeful.Smoke.Rate });
            end;
        end;
    end;

    local v112 = RevenantVengeful.Glow:Clone();
    v112.Name = "VengefulGlow";
    v112.Brightness = 0;
    v112.Range = RevenantVengeful.Glow.Range * Scale;
    v112.Enabled = true;
    v112.Parent = Torso;
    table.insert(v103.Items, v112);
    v103.Light = v112;
    v103.LightBrightness = RevenantVengeful.Glow.Brightness;
    u86[p100] = v103;
    burstAt(p99, RevenantVengeful:FindFirstChild("Ignite"), Torso, Scale);
    pcall(p99.PlaySound, p99, "HellswornIgnite", Torso);
    pcall(p99.PlaySound, p99, "HedgeWitchfireImpact", Torso);
end;

local function vengefulDouse(p113, u114) -- Line: 349
    -- upvalues: u86 (copy), FX (copy), burstAt (copy), GameSpeed (copy)
    local u115 = u86[u114];

    if not u115 or u115.Out then
        return;
    end;

    u115.Out = true;
    local RevenantVengeful = FX.Skills:FindFirstChild("RevenantVengeful");
    local Torso = u114:FindFirstChild("Torso");

    if RevenantVengeful and (Torso and u114.Parent) then
        burstAt(p113, RevenantVengeful:FindFirstChild("Douse"), Torso, u114:GetScale());
        pcall(p113.PlaySound, p113, "LanternsSnuff", Torso);
    end;

    local Items = u115.Items;
    GameSpeed.Delay(1.75, function() -- Line: 362
        -- upvalues: u86 (ref), u114 (copy), u115 (copy), Items (copy)
        if u86[u114] == u115 then
            u86[u114] = nil;
        end;

        for _, v in Items do
            v:Destroy();
        end;
    end);
end;

function v1.RevenantVengefulWatch(u116) -- Line: 372
    -- upvalues: GameSpeed (copy), vengefulIgnite (copy), vengefulDouse (copy), RunService (copy), u86 (copy), u87 (ref)
    local Players = workspace:WaitForChild("Players");

    local function sync(u117) -- Line: 374
        -- upvalues: GameSpeed (ref), vengefulIgnite (ref), u116 (copy), vengefulDouse (ref)
        if u117:GetAttribute("Vengeful") then
            GameSpeed.Delay(0.35, function() -- Line: 376
                -- upvalues: u117 (copy), vengefulIgnite (ref), u116 (ref)
                if u117.Parent and u117:GetAttribute("Vengeful") then
                    vengefulIgnite(u116, u117);
                end;
            end);

            return;
        end;

        vengefulDouse(u116, u117);
    end;

    local function hook(u118) -- Line: 385
        -- upvalues: GameSpeed (ref), vengefulIgnite (ref), u116 (copy), vengefulDouse (ref)
        if not u118:IsA("Model") then
            return;
        end;

        if u118:GetAttribute("Vengeful") then
            if u118:GetAttribute("Vengeful") then
                GameSpeed.Delay(0.35, function() -- Line: 376
                    -- upvalues: u118 (copy), vengefulIgnite (ref), u116 (ref)
                    if u118.Parent and u118:GetAttribute("Vengeful") then
                        vengefulIgnite(u116, u118);
                    end;
                end);
            else
                vengefulDouse(u116, u118);
            end;
        end;

        u118:GetAttributeChangedSignal("Vengeful"):Connect(function() -- Line: 392
            -- upvalues: u118 (copy), GameSpeed (ref), vengefulIgnite (ref), u116 (ref), vengefulDouse (ref)
            local u119 = u118;

            if u119:GetAttribute("Vengeful") then
                GameSpeed.Delay(0.35, function() -- Line: 376
                    -- upvalues: u119 (copy), vengefulIgnite (ref), u116 (ref)
                    if u119.Parent and u119:GetAttribute("Vengeful") then
                        vengefulIgnite(u116, u119);
                    end;
                end);

                return;
            end;

            vengefulDouse(u116, u119);
        end);
    end;

    for _, child in Players:GetChildren() do
        hook(child);
    end;

    Players.ChildAdded:Connect(hook);
    RunService.Heartbeat:Connect(function(p120) -- Line: 400
        -- upvalues: u86 (ref), GameSpeed (ref), u87 (ref)
        if next(u86) == nil then
            return;
        end;

        local v121 = p120 * GameSpeed.Get();
        u87 = u87 + v121;

        for i, v in u86 do
            if i.Parent then
                local v122 = v.Out and 0 or 1;
                local v123 = v.Out and 4 or 2.5;

                if v.Level < v122 then
                    v.Level = math.min(v122, v.Level + v121 * v123);
                else
                    v.Level = math.max(v122, v.Level - v121 * v123);
                end;

                local v124;

                if v.Level == v.Shown then
                    v124 = v;
                else
                    v.Shown = v.Level;
                    v124 = v;

                    for _, v2 in v.Emitters do
                        v2[1].Rate = v2[2] * v124.Level;
                    end;
                end;

                if v124.Light then
                    local v125 = math.sin(u87 * 17 + #v124.Items) * 0.12 + 0.82 + math.sin(u87 * 41) * 0.08;
                    v124.Light.Brightness = v124.LightBrightness * v124.Level * v125;
                end;
            else
                u86[i] = nil;
            end;
        end;
    end);
end;

return v1;
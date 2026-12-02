-- Decompiled with Potassium's decompiler.

local function LT(p1) -- Line: 4
    local _, v2, v3 = p1:ToHSV();

    if v2 < 0.08 then
        return Color3.fromHSV(0.39, math.min(1, v2 + 0.1), v3);
    end;

    return Color3.fromHSV(0.39, math.clamp(v2 * 0.9, 0, 1), v3);
end;

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local HttpService = game:GetService("HttpService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local _, v4, v5 = Color3.fromRGB(170, 222, 255):ToHSV();
local u6;

if v4 < 0.08 then
    u6 = Color3.fromHSV(0.39, math.min(1, v4 + 0.1), v5);
else
    u6 = Color3.fromHSV(0.39, math.clamp(v4 * 0.9, 0, 1), v5);
end;

local v7 = {};

local function kit() -- Line: 27
    -- upvalues: FX (copy)
    return FX.SoulLich:FindFirstChild("Kit");
end;

local function bodyOf(p8) -- Line: 31
    if p8 then
        p8 = p8:FindFirstChild("Torso") or p8:FindFirstChild("UpperTorso") or (p8:FindFirstChild("HumanoidRootPart") or p8.PrimaryPart);
    end;

    return p8;
end;

local function holder(p9, p10) -- Line: 35
    -- upvalues: FX (copy)
    local v11 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild(p9);

    if not v11 then
        return nil;
    end;

    local v12 = v11:Clone();
    v12.Archivable = false;
    v12.Parent = workspace.Terrain;
    v12.WorldPosition = p10;

    return v12;
end;

local function burst(p13, p14) -- Line: 47
    for i, v in pairs(p14) do
        local v15 = p13:FindFirstChild(i);

        if v15 and v > 0 then
            v15:Emit(v);
        end;
    end;
end;

local function setRates(p16, p17) -- Line: 56
    for i, v in pairs(p17) do
        local v18 = p16:FindFirstChild(i);

        if v18 then
            v18.Rate = v;
        end;
    end;
end;

local function scaleSize(p19, p20) -- Line: 65
    local v21 = {};

    for _, v in ipairs(p19.Size.Keypoints) do
        table.insert(v21, NumberSequenceKeypoint.new(v.Time, v.Value * p20, v.Envelope * p20));
    end;

    p19.Size = NumberSequence.new(v21);
end;

local function groundBelow(p22, p23) -- Line: 73
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p23;
    local v24 = workspace:Raycast(p22, Vector3.new(0, -12, 0), RaycastParams_new_ret);

    return v24 and v24.Position or p22 - Vector3.new(0, 3, 0);
end;

local function staffPoint(p25) -- Line: 81
    local v26;

    if p25 then
        v26 = p25:FindFirstChild("Head_SoulGem", true);
    else
        v26 = p25;
    end;

    if v26 and v26:IsA("BasePart") then
        return v26.Position;
    end;

    local v27;

    if p25 then
        v27 = p25:FindFirstChild("Right Arm");
    else
        v27 = p25;
    end;

    local v28 = v27 and v27.CFrame * Vector3.new(0, -1.1, 0);

    if not v28 then
        if p25 then
            v28 = p25:FindFirstChild("Torso") or p25:FindFirstChild("UpperTorso") or (p25:FindFirstChild("HumanoidRootPart") or p25.PrimaryPart);
        else
            v28 = p25;
        end;

        if v28 then
            if p25 then
                p25 = p25:FindFirstChild("Torso") or p25:FindFirstChild("UpperTorso") or (p25:FindFirstChild("HumanoidRootPart") or p25.PrimaryPart);
            end;

            v28 = p25.Position;
        end;
    end;

    return v28;
end;

local function arcPoint(p29, p30, p31, p32) -- Line: 90
    local v33 = p29:Lerp(p30, p31);
    local v34 = math.sin(3.141592653589793 * p31) * p32;

    return v33 + Vector3.new(0, v34, 0);
end;

local function tether(u35, u36, u37, u38) -- Line: 94
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Archivable = false;
    Attachment2.Parent = workspace.Terrain;
    local u39 = {};

    for _, v in ipairs({ "TetherOuter", "Tether" }) do
        local v40 = FX.SoulLich:FindFirstChild("Kit").Beams[v]:Clone();
        v40.Archivable = false;
        v40.Attachment0 = Attachment;
        v40.Attachment1 = Attachment2;
        v40.Parent = workspace.Terrain;
        table.insert(u39, {
            Beam = v40,
            Base = v40.Transparency.Keypoints[1].Value
        });
    end;

    local u41 = GameSpeed.Clock();
    local u42 = nil;
    u42 = RunService.Heartbeat:Connect(function() -- Line: 112
        -- upvalues: GameSpeed (ref), u41 (copy), u35 (copy), u36 (copy), Attachment (copy), Attachment2 (copy), u38 (copy), u37 (copy), u39 (copy), u42 (ref)
        local v43 = GameSpeed.Clock() - u41;
        local v44 = u35();
        local v45 = u36();

        if v44 then
            Attachment.WorldPosition = v44;
        end;

        if v45 then
            Attachment2.WorldPosition = v45;
        end;

        local v46 = math.clamp(v43 / (u38 or 0.1), 0, 1) * (1 - math.clamp((v43 - u37) / 0.2, 0, 1));

        for _, v in ipairs(u39) do
            v.Beam.Transparency = NumberSequence.new(1 - (1 - v.Base) * v46);
        end;

        if u37 + 0.2 < v43 then
            u42:Disconnect();

            for _, v in ipairs(u39) do
                v.Beam:Destroy();
            end;

            Attachment:Destroy();
            Attachment2:Destroy();
        end;
    end);
end;

local function fly(u47, u48, u49, u50, u51, u52, u53) -- Line: 136
    -- upvalues: setRates (copy), GameSpeed (copy), RunService (copy), Debris (copy)
    setRates(u47, u52);
    local u54 = GameSpeed.Clock();
    local WorldPosition = u47.WorldPosition;
    local u55 = nil;
    u55 = RunService.Heartbeat:Connect(function() -- Line: 141
        -- upvalues: GameSpeed (ref), u54 (copy), u50 (copy), u48 (copy), u49 (copy), u51 (copy), WorldPosition (ref), u47 (copy), u55 (ref), u52 (copy), setRates (ref), Debris (ref), u53 (copy)
        local v56 = (GameSpeed.Clock() - u54) / u50;
        local math_clamp_ret = math.clamp(v56, 0, 1);
        local v57 = u48();
        local v58 = u49();

        if v57 and v58 then
            local v59 = v57:Lerp(v58, math_clamp_ret);
            local v60 = math.sin(3.141592653589793 * math_clamp_ret) * u51;
            local v61 = v59 + Vector3.new(0, v60, 0);
            local v62 = v61 - WorldPosition;

            if v62.Magnitude > 0.01 then
                u47.WorldCFrame = CFrame.lookAt(v61, v61 + v62);
            else
                u47.WorldPosition = v61;
            end;

            WorldPosition = v61;
        end;

        if math_clamp_ret >= 1 then
            u55:Disconnect();
            local v63 = {};

            for i in pairs(u52) do
                v63[i] = 0;
            end;

            setRates(u47, v63);
            Debris:AddItem(u47, GameSpeed.Time(0.9));

            if u53 then
                u53(u47.WorldPosition);
            end;
        end;
    end);
end;

function v7.SoulSlashHit(u64, u65, u66) -- Line: 169
    -- upvalues: GameSpeed (copy), u6 (copy), FX (copy), burst (copy), Debris (copy)
    if u66 then
        u66 = u66:FindFirstChild("Torso") or u66:FindFirstChild("UpperTorso") or (u66:FindFirstChild("HumanoidRootPart") or u66.PrimaryPart);
    end;

    if not u66 then
        return;
    end;

    if u64.Afterimage and u65 then
        for i = 0, 2 do
            GameSpeed.Delay(i * 0.05, function() -- Line: 176
                -- upvalues: u65 (copy), u64 (copy), u6 (ref)
                if u65.Parent then
                    u64:Afterimage(u65, u6);
                end;
            end);
            local _ = i;
        end;
    end;

    local Position = u66.Position;
    local v67 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit");
    local u68;

    if v67 then
        u68 = v67:Clone();
        u68.Archivable = false;
        u68.Parent = workspace.Terrain;
        u68.WorldPosition = Position;
    else
        u68 = nil;
    end;

    if not u68 then
        return;
    end;

    burst(u68, {
        Slash = 1
    });
    GameSpeed.Delay(0.1, function() -- Line: 188
        -- upvalues: u68 (copy), u66 (copy), burst (ref)
        if u68.Parent then
            u68.WorldPosition = u66.Parent and u66.Position or u68.WorldPosition;
            burst(u68, {
                Burst = 1,
                Shards = 14,
                Smoke = 3
            });
        end;
    end);
    GameSpeed.Delay(0.15, function() -- Line: 194
        -- upvalues: u66 (copy), u68 (copy), FX (ref), burst (ref), Debris (ref), GameSpeed (ref)
        local v69 = u66.Parent and u66.Position or u68.WorldPosition;
        local v70 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Echo");
        local v71;

        if v70 then
            v71 = v70:Clone();
            v71.Archivable = false;
            v71.Parent = workspace.Terrain;
            v71.WorldPosition = v69;
        else
            v71 = nil;
        end;

        if v71 then
            burst(v71, {
                Slash = 1
            });
            Debris:AddItem(v71, GameSpeed.Time(1));
        end;
    end);
    Debris:AddItem(u68, GameSpeed.Time(2.5));
end;

local function hasEffect(p72, p73) -- Line: 204
    -- upvalues: HttpService (copy)
    if p72 then
        p72 = p72:GetAttribute("Effects");
    end;

    if type(p72) ~= "string" then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p72);

    if success then
        if type(result) == "table" then
            success = result[p73] ~= nil;
        else
            success = false;
        end;
    end;

    return success;
end;

function v7.SoulCoverOn(u74, p75, p76, p77) -- Line: 213
    -- upvalues: tether (copy), FX (copy), burst (copy), GameSpeed (copy), setRates (copy), RunService (copy), HttpService (copy), Debris (copy)
    local u78;

    if p76 then
        u78 = p76:FindFirstChild("Torso") or p76:FindFirstChild("UpperTorso") or (p76:FindFirstChild("HumanoidRootPart") or p76.PrimaryPart);
    else
        u78 = p76;
    end;

    local u79;

    if p75 then
        u79 = p75:FindFirstChild("Torso") or p75:FindFirstChild("UpperTorso") or (p75:FindFirstChild("HumanoidRootPart") or p75.PrimaryPart);
    else
        u79 = p75;
    end;

    if not (u78 and u79) then
        return;
    end;

    tether(function() -- Line: 219
        -- upvalues: u79 (copy)
        return u79.Parent and u79.Position;
    end, function() -- Line: 221
        -- upvalues: u78 (copy)
        return u78.Parent and u78.Position;
    end, 0.9);
    u74.SoulWards = u74.SoulWards or {};
    local v80 = u74.SoulWards[p76];

    if v80 then
        v80.Item:Destroy();
        u74.SoulWards[p76] = nil;
    end;

    local v81 = p76:FindFirstChild("HumanoidRootPart") or u78;
    local v82 = u78.Position + v81.CFrame.LookVector * 1.7;
    local v83 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Ward");
    local u84;

    if v83 then
        u84 = v83:Clone();
        u84.Archivable = false;
        u84.Parent = workspace.Terrain;
        u84.WorldPosition = v82;
    else
        u84 = nil;
    end;

    if u84 then
        burst(u84, {
            Open = 1,
            Sparks = 8
        });
        GameSpeed.Delay(0.55, function() -- Line: 234
            -- upvalues: u84 (copy), setRates (ref)
            if u84.Parent then
                setRates(u84, {
                    Hold = 3.4
                });
            end;
        end);
        u74.SoulWards[p76] = {
            Clock = 0,
            Item = u84,
            Root = v81,
            Body = u78
        };

        if not u74.SoulWardLoop then
            u74.SoulWardLoop = RunService.Heartbeat:Connect(function(p85) -- Line: 242
                -- upvalues: u74 (copy), GameSpeed (ref), HttpService (ref), setRates (ref), Debris (ref)
                for i, v in pairs(u74.SoulWards) do
                    v.Clock = v.Clock + p85 * GameSpeed.Get();
                    local v86 = i.Parent and v.Body.Parent and (i:GetAttribute("Health") or 1) > 0;

                    if v86 then
                        if v.Clock > 1 then
                            local v87;

                            if i then
                                v87 = i:GetAttribute("Effects");
                            else
                                v87 = i;
                            end;

                            local v88;

                            if type(v87) == "string" then
                                local v89;
                                v88, v89 = pcall(HttpService.JSONDecode, HttpService, v87);

                                if v88 then
                                    if type(v89) == "table" then
                                        v88 = v89.Covered ~= nil;
                                    else
                                        v88 = false;
                                    end;
                                end;
                            else
                                v88 = false;
                            end;

                            if v88 then
                                v.Item.WorldPosition = v.Body.Position + v.Root.CFrame.LookVector * 1.7;
                            else
                                local v90;

                                if i then
                                    v90 = i:GetAttribute("Effects");
                                else
                                    v90 = i;
                                end;

                                local v91;

                                if type(v90) == "string" then
                                    local v92;
                                    v91, v92 = pcall(HttpService.JSONDecode, HttpService, v90);

                                    if v91 then
                                        if type(v92) == "table" then
                                            v91 = v92.Shieldwall ~= nil;
                                        else
                                            v91 = false;
                                        end;
                                    end;
                                else
                                    v91 = false;
                                end;

                                if v91 then
                                    v.Item.WorldPosition = v.Body.Position + v.Root.CFrame.LookVector * 1.7;
                                else
                                    setRates(v.Item, {
                                        Hold = 0
                                    });
                                    Debris:AddItem(v.Item, GameSpeed.Time(0.7));
                                    u74.SoulWards[i] = nil;
                                end;
                            end;
                        else
                            v.Item.WorldPosition = v.Body.Position + v.Root.CFrame.LookVector * 1.7;
                        end;
                    else
                        setRates(v.Item, {
                            Hold = 0
                        });
                        Debris:AddItem(v.Item, GameSpeed.Time(0.7));
                        u74.SoulWards[i] = nil;
                    end;
                end;
            end);
        end;
    end;

    if p77 then
        local Position = (p75:FindFirstChild("HumanoidRootPart") or u79).Position;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = { p75 };
        local v93 = workspace:Raycast(Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
        local v94 = (v93 and v93.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
        local v95 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Ground");
        local v96;

        if v95 then
            v96 = v95:Clone();
            v96.Archivable = false;
            v96.Parent = workspace.Terrain;
            v96.WorldPosition = v94;
        else
            v96 = nil;
        end;

        if v96 then
            burst(v96, {
                Ring = 1,
                Sparks = 18
            });
            Debris:AddItem(v96, GameSpeed.Time(2));
        end;

        local v97 = p75:FindFirstChild("Head_Glow") or p75:FindFirstChild("Head");

        if v97 then
            local Position2 = v97.Position;
            local v98 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Echo");
            local v99;

            if v98 then
                v99 = v98:Clone();
                v99.Archivable = false;
                v99.Parent = workspace.Terrain;
                v99.WorldPosition = Position2;
            else
                v99 = nil;
            end;

            if v99 then
                burst(v99, {
                    Flare = 2
                });
                Debris:AddItem(v99, GameSpeed.Time(1));
            end;
        end;
    end;
end;

function v7.SoulWardHit(p100, p101) -- Line: 275
    -- upvalues: burst (copy)
    local v102 = p100.SoulWards and p100.SoulWards[p101];

    if v102 and v102.Item.Parent then
        burst(v102.Item, {
            Ripple = 1,
            Sparks = 12
        });
    end;
end;

function v7.SoulArrow(u103, u104, u105, u106, u107, p108, p109, u110) -- Line: 282
    -- upvalues: FX (copy), staffPoint (copy), GameSpeed (copy), setRates (copy), RunService (copy), Debris (copy), scaleSize (copy), burst (copy)
    if u105 then
        u105 = u105:FindFirstChild("Torso") or u105:FindFirstChild("UpperTorso") or (u105:FindFirstChild("HumanoidRootPart") or u105.PrimaryPart);
    end;

    local v111 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Gather");

    if not (u104 and (u105 and v111)) then
        return;
    end;

    local u112 = p108 or 1;
    local u113 = p109 or 0;

    local function bow() -- Line: 290
        -- upvalues: u104 (copy), u103 (copy), staffPoint (ref)
        local v114 = u104 and u104:FindFirstChild("Soul Crossbow");
        local v115 = v114 and v114:FindFirstChild("Main") and v114.Main:FindFirstChild("BoltTip");

        if v115 then
            return v115.WorldPosition;
        end;

        return u103.BowRest and u103:BowRest(u104) or staffPoint(u104);
    end;

    local u116 = v111:Clone();
    u116.Archivable = false;
    u116.Size = Vector3.new(2.4, 2.4, 2.4);
    u116.Position = bow() or u105.Position;
    u116.Parent = workspace;
    local math_max_ret = math.max(0, u106 - 0.55);
    GameSpeed.Delay(math_max_ret, function() -- Line: 305
        -- upvalues: setRates (ref), u116 (copy)
        setRates(u116, {
            Motes = 40
        });
    end);
    local u117 = GameSpeed.Clock();
    local u118 = nil;
    u118 = RunService.Heartbeat:Connect(function() -- Line: 310
        -- upvalues: bow (copy), u116 (copy), GameSpeed (ref), u117 (copy), u106 (copy), u112 (ref), u113 (ref), u118 (ref), setRates (ref), Debris (ref)
        local v119 = bow();

        if v119 then
            u116.Position = v119;
        end;

        if GameSpeed.Clock() - u117 > u106 + (u112 - 1) * u113 then
            u118:Disconnect();
            setRates(u116, {
                Motes = 0
            });
            Debris:AddItem(u116, GameSpeed.Time(0.5));
        end;
    end);
    local u120 = u110 and 1.6 or 1;

    for i = 1, u112 do
        GameSpeed.Delay(u106 + (i - 1) * u113, function() -- Line: 323
            -- upvalues: bow (copy), u105 (copy), FX (ref), u120 (copy), scaleSize (ref), u107 (copy), u110 (copy), burst (ref), Debris (ref), GameSpeed (ref), setRates (ref), RunService (ref)
            local u121 = bow();

            if not (u121 and u105.Parent) then
                return;
            end;

            local v122 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Shot");
            local u123;

            if v122 then
                u123 = v122:Clone();
                u123.Archivable = false;
                u123.Parent = workspace.Terrain;
                u123.WorldPosition = u121;
            else
                u123 = nil;
            end;

            if not u123 then
                return;
            end;

            if u120 ~= 1 then
                for _, child in ipairs(u123:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        scaleSize(child, u120);
                    end;
                end;
            end;

            local v124 = math.random() * 0.6 - 0.3;
            local Vector3_new_ret = Vector3.new(0, v124, 0);

            local function u125() -- Line: 340
                -- upvalues: u121 (copy)
                return u121;
            end;

            local function u126() -- Line: 342
                -- upvalues: u105 (ref), Vector3_new_ret (copy)
                return u105.Parent and u105.Position + Vector3_new_ret;
            end;

            local u127 = u107;
            local u128 = {
                Head = 120,
                Core = 120,
                Shed = 30,
                Trail = u110 and 70 or 40
            };

            local function u132(p129) -- Line: 344
                -- upvalues: FX (ref), burst (ref), u110 (ref), Debris (ref), GameSpeed (ref)
                local v130 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit");
                local v131;

                if v130 then
                    v131 = v130:Clone();
                    v131.Archivable = false;
                    v131.Parent = workspace.Terrain;
                    v131.WorldPosition = p129;
                else
                    v131 = nil;
                end;

                if v131 then
                    burst(v131, {
                        Burst = 1,
                        Shards = u110 and 12 or 8,
                        Smoke = u110 and 2 or 1
                    });
                    Debris:AddItem(v131, GameSpeed.Time(2));
                end;
            end;

            setRates(u123, u128);
            local u133 = GameSpeed.Clock();
            local WorldPosition = u123.WorldPosition;
            local u134 = nil;
            local u135 = 0.6;
            u134 = RunService.Heartbeat:Connect(function() -- Line: 141
                -- upvalues: GameSpeed (ref), u133 (copy), u127 (copy), u125 (copy), u126 (copy), u135 (copy), WorldPosition (ref), u123 (copy), u134 (ref), u128 (copy), setRates (ref), Debris (ref), u132 (copy)
                local v136 = (GameSpeed.Clock() - u133) / u127;
                local math_clamp_ret = math.clamp(v136, 0, 1);
                local v137 = u125();
                local v138 = u126();

                if v137 and v138 then
                    local v139 = v137:Lerp(v138, math_clamp_ret);
                    local v140 = math.sin(3.141592653589793 * math_clamp_ret) * u135;
                    local v141 = v139 + Vector3.new(0, v140, 0);
                    local v142 = v141 - WorldPosition;

                    if v142.Magnitude > 0.01 then
                        u123.WorldCFrame = CFrame.lookAt(v141, v141 + v142);
                    else
                        u123.WorldPosition = v141;
                    end;

                    WorldPosition = v141;
                end;

                if math_clamp_ret >= 1 then
                    u134:Disconnect();
                    local v143 = {};

                    for i2 in pairs(u128) do
                        v143[i2] = 0;
                    end;

                    setRates(u123, v143);
                    Debris:AddItem(u123, GameSpeed.Time(0.9));

                    if u132 then
                        u132(u123.WorldPosition);
                    end;
                end;
            end);
        end);
        local _ = i;
    end;
end;

function v7.SoulCrack(p144, p145) -- Line: 355
    -- upvalues: FX (copy), scaleSize (copy), burst (copy), Debris (copy), GameSpeed (copy)
    if p145 then
        p145 = p145:FindFirstChild("Torso") or p145:FindFirstChild("UpperTorso") or (p145:FindFirstChild("HumanoidRootPart") or p145.PrimaryPart);
    end;

    if not p145 then
        return;
    end;

    local Position = p145.Position;
    local v146 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Bolt");
    local v147;

    if v146 then
        v147 = v146:Clone();
        v147.Archivable = false;
        v147.Parent = workspace.Terrain;
        v147.WorldPosition = Position;
    else
        v147 = nil;
    end;

    if v147 then
        scaleSize(v147.Shock, 0.6);
        burst(v147, {
            Shock = 1,
            Shards = 10
        });
        Debris:AddItem(v147, GameSpeed.Time(1.2));
    end;
end;

function v7.SoulBolt(u148, u149, u150, u151, u152) -- Line: 369
    -- upvalues: staffPoint (copy), FX (copy), setRates (copy), GameSpeed (copy), RunService (copy), Debris (copy), scaleSize (copy), burst (copy)
    if u150 then
        u150 = u150:FindFirstChild("Torso") or u150:FindFirstChild("UpperTorso") or (u150:FindFirstChild("HumanoidRootPart") or u150.PrimaryPart);
    end;

    if not (u149 and u150) then
        return;
    end;

    local v153 = staffPoint(u149) or u150.Position;
    local v154 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Charge");
    local u155;

    if v154 then
        u155 = v154:Clone();
        u155.Archivable = false;
        u155.Parent = workspace.Terrain;
        u155.WorldPosition = v153;
    else
        u155 = nil;
    end;

    if not u155 then
        return;
    end;

    setRates(u155, {
        Tongues = 26,
        Glow = 20,
        Core = 25
    });
    local Gather = FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Gather");

    if Gather then
        Gather = Gather:Clone();
    end;

    if Gather then
        Gather.Archivable = false;
        Gather.Size = Vector3.new(3, 3, 3);
        Gather.Position = u155.WorldPosition;
        Gather.Parent = workspace;
        setRates(Gather, {
            Motes = 45
        });
    end;

    local u156 = GameSpeed.Clock();
    local u157 = nil;
    u157 = RunService.Heartbeat:Connect(function() -- Line: 390
        -- upvalues: staffPoint (ref), u149 (copy), u155 (copy), Gather (copy), GameSpeed (ref), u156 (copy), u151 (copy), u157 (ref), setRates (ref), Debris (ref)
        local v158 = staffPoint(u149);

        if v158 then
            u155.WorldPosition = v158;

            if Gather then
                Gather.Position = v158;
            end;
        end;

        if u151 <= GameSpeed.Clock() - u156 then
            u157:Disconnect();
            setRates(u155, {
                Tongues = 0,
                Glow = 0,
                Core = 0
            });
            Debris:AddItem(u155, GameSpeed.Time(0.6));

            if Gather then
                setRates(Gather, {
                    Motes = 0
                });
                Debris:AddItem(Gather, GameSpeed.Time(0.5));
            end;
        end;
    end);
    GameSpeed.Delay(u151, function() -- Line: 408
        -- upvalues: staffPoint (ref), u149 (copy), u150 (copy), FX (ref), scaleSize (ref), burst (ref), Debris (ref), GameSpeed (ref), u152 (copy), setRates (ref), u148 (copy), RunService (ref)
        local u159 = staffPoint(u149);

        if not (u159 and u150.Parent) then
            return;
        end;

        local v160 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Bolt");
        local v161;

        if v160 then
            v161 = v160:Clone();
            v161.Archivable = false;
            v161.Parent = workspace.Terrain;
            v161.WorldPosition = u159;
        else
            v161 = nil;
        end;

        if v161 then
            scaleSize(v161.Flash, 0.45);
            burst(v161, {
                Flash = 1,
                Shed = 8
            });
            Debris:AddItem(v161, GameSpeed.Time(1));
        end;

        local v162 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Bolt");
        local u163;

        if v162 then
            u163 = v162:Clone();
            u163.Archivable = false;
            u163.Parent = workspace.Terrain;
            u163.WorldPosition = u159;
        else
            u163 = nil;
        end;

        if not u163 then
            return;
        end;

        local function u164() -- Line: 423
            -- upvalues: u159 (copy)
            return u159;
        end;

        local function u165() -- Line: 425
            -- upvalues: u150 (ref)
            return u150.Parent and u150.Position;
        end;

        local u166 = u152;
        local u167 = {
            Comet = 60,
            Head = 60,
            Trail = 40,
            Shed = 30
        };

        local function u171(p168) -- Line: 427
            -- upvalues: FX (ref), burst (ref), setRates (ref), GameSpeed (ref), Debris (ref), u148 (ref)
            local v169 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Bolt");
            local u170;

            if v169 then
                u170 = v169:Clone();
                u170.Archivable = false;
                u170.Parent = workspace.Terrain;
                u170.WorldPosition = p168;
            else
                u170 = nil;
            end;

            if not u170 then
                return;
            end;

            burst(u170, {
                Flash = 1,
                Shock = 1,
                Blast = 1,
                Burst = 1,
                Shards = 26,
                Smoke = 6
            });
            setRates(u170, {
                Burn = 18
            });
            GameSpeed.Delay(0.8, function() -- Line: 434
                -- upvalues: setRates (ref), u170 (copy)
                setRates(u170, {
                    Burn = 0
                });
            end);
            Debris:AddItem(u170, GameSpeed.Time(2.4));

            if u148.CameraShake then
                u148:CameraShake(0.25, 0.25);
            end;
        end;

        setRates(u163, u167);
        local u172 = GameSpeed.Clock();
        local WorldPosition = u163.WorldPosition;
        local u173 = nil;
        local u174 = 1.6;
        u173 = RunService.Heartbeat:Connect(function() -- Line: 141
            -- upvalues: GameSpeed (ref), u172 (copy), u166 (copy), u164 (copy), u165 (copy), u174 (copy), WorldPosition (ref), u163 (copy), u173 (ref), u167 (copy), setRates (ref), Debris (ref), u171 (copy)
            local v175 = (GameSpeed.Clock() - u172) / u166;
            local math_clamp_ret = math.clamp(v175, 0, 1);
            local v176 = u164();
            local v177 = u165();

            if v176 and v177 then
                local v178 = v176:Lerp(v177, math_clamp_ret);
                local v179 = math.sin(3.141592653589793 * math_clamp_ret) * u174;
                local v180 = v178 + Vector3.new(0, v179, 0);
                local v181 = v180 - WorldPosition;

                if v181.Magnitude > 0.01 then
                    u163.WorldCFrame = CFrame.lookAt(v180, v180 + v181);
                else
                    u163.WorldPosition = v180;
                end;

                WorldPosition = v180;
            end;

            if math_clamp_ret >= 1 then
                u173:Disconnect();
                local v182 = {};

                for i in pairs(u167) do
                    v182[i] = 0;
                end;

                setRates(u163, v182);
                Debris:AddItem(u163, GameSpeed.Time(0.9));

                if u171 then
                    u171(u163.WorldPosition);
                end;
            end;
        end);
    end);
end;

function v7.SoulSiphon(p183, u184, u185, p186, u187) -- Line: 445
    -- upvalues: staffPoint (copy), FX (copy), setRates (copy), GameSpeed (copy), Debris (copy), tether (copy), RunService (copy)
    if u185 then
        u185 = u185:FindFirstChild("Torso") or u185:FindFirstChild("UpperTorso") or (u185:FindFirstChild("HumanoidRootPart") or u185.PrimaryPart);
    end;

    if not (u184 and u185) then
        return;
    end;

    local v188 = staffPoint(u184) or u185.Position;
    local v189 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Charge");
    local u190;

    if v189 then
        u190 = v189:Clone();
        u190.Archivable = false;
        u190.Parent = workspace.Terrain;
        u190.WorldPosition = v188;
    else
        u190 = nil;
    end;

    if u190 then
        setRates(u190, {
            Glow = 20,
            Core = 18
        });
        GameSpeed.Delay(p186, function() -- Line: 453
            -- upvalues: setRates (ref), u190 (copy), Debris (ref), GameSpeed (ref)
            setRates(u190, {
                Glow = 0,
                Core = 0
            });
            Debris:AddItem(u190, GameSpeed.Time(0.6));
        end);
    end;

    GameSpeed.Delay(p186, function() -- Line: 458
        -- upvalues: u185 (copy), u187 (copy), tether (ref), staffPoint (ref), u184 (copy), FX (ref), GameSpeed (ref), setRates (ref), RunService (ref), Debris (ref)
        if not u185.Parent then
            return;
        end;

        local u191 = u187 + 1.1;
        tether(function() -- Line: 463
            -- upvalues: staffPoint (ref), u184 (ref)
            return staffPoint(u184);
        end, function() -- Line: 465
            -- upvalues: u185 (ref)
            return u185.Parent and u185.Position;
        end, u191, u187);
        local Position = u185.Position;
        local v192 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Drain");
        local u193;

        if v192 then
            u193 = v192:Clone();
            u193.Archivable = false;
            u193.Parent = workspace.Terrain;
            u193.WorldPosition = Position;
        else
            u193 = nil;
        end;

        if not u193 then
            return;
        end;

        local Motes = u193.Motes;
        Motes.EmissionDirection = Enum.NormalId.Front;
        Motes.SpreadAngle = Vector2.new(8, 8);
        Motes.Lifetime = NumberRange.new(0.6);
        Motes.Drag = 0;
        Motes.Brightness = 2;
        GameSpeed.Delay(u187, function() -- Line: 478
            -- upvalues: setRates (ref), u193 (copy)
            setRates(u193, {
                Motes = 24
            });
        end);
        local u194 = GameSpeed.Clock();
        local u195 = nil;
        u195 = RunService.Heartbeat:Connect(function() -- Line: 483
            -- upvalues: staffPoint (ref), u184 (ref), u185 (ref), u193 (copy), Motes (copy), GameSpeed (ref), u194 (copy), u191 (copy), u195 (ref), setRates (ref), Debris (ref)
            local v196 = staffPoint(u184);

            if u185.Parent and v196 then
                u193.WorldCFrame = CFrame.lookAt(u185.Position, v196);
                local v197 = (v196 - u185.Position).Magnitude / 0.6;
                Motes.Speed = NumberRange.new(v197, v197);
            end;

            if u191 < GameSpeed.Clock() - u194 then
                u195:Disconnect();
                setRates(u193, {
                    Motes = 0
                });
                Debris:AddItem(u193, GameSpeed.Time(0.8));
            end;
        end);
    end);
end;

function v7.SoulSiphonHeal(p198, u199, u200) -- Line: 499
    -- upvalues: tether (copy), staffPoint (copy), GameSpeed (copy), FX (copy), burst (copy), Debris (copy)
    if u200 then
        u200 = u200:FindFirstChild("Torso") or u200:FindFirstChild("UpperTorso") or (u200:FindFirstChild("HumanoidRootPart") or u200.PrimaryPart);
    end;

    if not (u199 and u200) then
        return;
    end;

    tether(function() -- Line: 504
        -- upvalues: staffPoint (ref), u199 (copy)
        return staffPoint(u199);
    end, function() -- Line: 506
        -- upvalues: u200 (copy)
        return u200.Parent and u200.Position;
    end, 0.7);
    GameSpeed.Delay(0.15, function() -- Line: 509
        -- upvalues: u200 (copy), FX (ref), burst (ref), Debris (ref), GameSpeed (ref)
        local Position = u200.Position;
        local v201 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Body");
        local v202;

        if v201 then
            v202 = v201:Clone();
            v202.Archivable = false;
            v202.Parent = workspace.Terrain;
            v202.WorldPosition = Position;
        else
            v202 = nil;
        end;

        if v202 then
            burst(v202, {
                Flare = 1,
                Sparks = 12
            });
            Debris:AddItem(v202, GameSpeed.Time(1.5));
        end;
    end);
end;

local _, v203, v204 = Color3.fromRGB(150, 168, 196):ToHSV();
local u205;

if v203 < 0.08 then
    u205 = Color3.fromHSV(0.39, math.min(1, v203 + 0.1), v204);
else
    u205 = Color3.fromHSV(0.39, math.clamp(v203 * 0.9, 0, 1), v204);
end;

local _, v206, v207 = Color3.fromRGB(170, 222, 255):ToHSV();
local u208;

if v206 < 0.08 then
    u208 = Color3.fromHSV(0.39, math.min(1, v206 + 0.1), v207);
else
    u208 = Color3.fromHSV(0.39, math.clamp(v206 * 0.9, 0, 1), v207);
end;

local function cue(p209, p210, p211, p212) -- Line: 521
    if p209.SoulCue then
        p209:SoulCue(p210, p211, p212 or 0);
    end;
end;

function v7.SoulBash(p213, p214, p215) -- Line: 527
    -- upvalues: FX (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local v216;

    if p215 then
        v216 = p215:FindFirstChild("Torso") or p215:FindFirstChild("UpperTorso") or (p215:FindFirstChild("HumanoidRootPart") or p215.PrimaryPart);
    else
        v216 = p215;
    end;

    if not v216 then
        return;
    end;

    if p213.SoulCue then
        p213:SoulCue("SoulwardenShield", p215, 0);
    end;

    if p213.SoulCue then
        p213:SoulCue("BluntThud", p215, 0);
    end;

    local Position = v216.Position;
    local v217 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit");
    local v218;

    if v217 then
        v218 = v217:Clone();
        v218.Archivable = false;
        v218.Parent = workspace.Terrain;
        v218.WorldPosition = Position;
    else
        v218 = nil;
    end;

    if v218 then
        burst(v218, {
            Burst = 1,
            Shards = 18,
            Smoke = 4
        });
        Debris:AddItem(v218, GameSpeed.Time(2.5));
    end;

    local Position2 = v216.Position;
    local v219 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Bolt");
    local v220;

    if v219 then
        v220 = v219:Clone();
        v220.Archivable = false;
        v220.Parent = workspace.Terrain;
        v220.WorldPosition = Position2;
    else
        v220 = nil;
    end;

    if v220 then
        burst(v220, {
            Shock = 1,
            Flash = 1,
            Shards = 8
        });
        Debris:AddItem(v220, GameSpeed.Time(1.5));
    end;

    local Position3 = v216.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p215 };
    local v221 = workspace:Raycast(Position3, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v222 = (v221 and v221.Position or Position3 - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
    local v223 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Ground");
    local v224;

    if v223 then
        v224 = v223:Clone();
        v224.Archivable = false;
        v224.Parent = workspace.Terrain;
        v224.WorldPosition = v222;
    else
        v224 = nil;
    end;

    if v224 then
        burst(v224, {
            Ring = 1,
            Sparks = 10
        });
        Debris:AddItem(v224, GameSpeed.Time(2));
    end;
end;

function v7.SoulStab(p225, p226, u227, u228) -- Line: 551
    -- upvalues: FX (copy), burst (copy), Debris (copy), GameSpeed (copy)
    if u227 then
        u227 = u227:FindFirstChild("Torso") or u227:FindFirstChild("UpperTorso") or (u227:FindFirstChild("HumanoidRootPart") or u227.PrimaryPart);
    end;

    if not u227 then
        return;
    end;

    local Position = u227.Position;
    local v229 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit");
    local v230;

    if v229 then
        v230 = v229:Clone();
        v230.Archivable = false;
        v230.Parent = workspace.Terrain;
        v230.WorldPosition = Position;
    else
        v230 = nil;
    end;

    if v230 then
        burst(v230, {
            Slash = 1,
            Burst = 1,
            Shards = 16,
            Smoke = 3
        });
        Debris:AddItem(v230, GameSpeed.Time(2.5));
    end;

    local Position2 = u227.Position;
    local v231 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Echo");
    local v232;

    if v231 then
        v232 = v231:Clone();
        v232.Archivable = false;
        v232.Parent = workspace.Terrain;
        v232.WorldPosition = Position2;
    else
        v232 = nil;
    end;

    if v232 then
        burst(v232, {
            Flare = 1,
            Slash = 1
        });
        Debris:AddItem(v232, GameSpeed.Time(1));
    end;

    if (u228 or 0) > 0 then
        GameSpeed.Delay(0.2, function() -- Line: 567
            -- upvalues: u227 (copy), FX (ref), burst (ref), u228 (copy), Debris (ref), GameSpeed (ref)
            local Parent = u227.Parent;

            if Parent then
                local Position3 = u227.Position;
                local v233 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Body");

                if v233 then
                    Parent = v233:Clone();
                    Parent.Archivable = false;
                    Parent.Parent = workspace.Terrain;
                    Parent.WorldPosition = Position3;
                else
                    Parent = nil;
                end;
            end;

            if Parent then
                burst(Parent, {
                    Sparks = 10,
                    Flare = 1,
                    FireCore = 3,
                    Unravel = 10 * u228
                });
                Debris:AddItem(Parent, GameSpeed.Time(2));
            end;
        end);
    end;
end;

function v7.SoulWallProjection(u234, u235) -- Line: 583
    -- upvalues: u6 (copy), FX (copy), burst (copy), Debris (copy), GameSpeed (copy), RunService (copy)
    local v236;

    if u235 then
        v236 = u235:FindFirstChild("HumanoidRootPart");
    else
        v236 = u235;
    end;

    local SoulGear = game.ReplicatedStorage.Storage:FindFirstChild("SoulGear");

    if SoulGear then
        SoulGear = SoulGear:FindFirstChild("Soul Tower Shield");
    end;

    if not (v236 and SoulGear) then
        return;
    end;

    u234.SoulWalls = u234.SoulWalls or {};
    local v237 = u234.SoulWalls[u235];

    if v237 then
        v237.Stop();
    end;

    local u238 = SoulGear:Clone();
    u238.Name = "SoulWallProjection";
    u238:ScaleTo(3.6);
    local u239 = {};

    for _, descendant in u238:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.CastShadow = false;

            if descendant.Transparency < 1 then
                local v240 = {
                    Part = descendant,
                    Goal = math.max(descendant.Transparency, 0.45)
                };
                table.insert(u239, v240);
                descendant.Transparency = 1;
            end;
        end;

        local v241 = descendant:IsA("JointInstance") and descendant;

        if v241 then
            v241:Destroy();
        end;
    end;

    local v242 = v236.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v243 = v242.Magnitude > 0.01 and v242.Unit or Vector3.new(0, 0, -1);
    local _, v244 = u238:GetBoundingBox();
    local Position = v236.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u235 };
    local v245 = workspace:Raycast(Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v246 = v245 and v245.Position or Position - Vector3.new(0, 3, 0);
    local v247 = v246 + v243 * 4.5 + Vector3.new(0, v244.Y * 0.5 - 0.4, 0);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v248;

    if workspace_CurrentCamera then
        local v249 = (workspace_CurrentCamera.CFrame.Position - v247) * Vector3.new(1, 0, 1);

        if v249.Magnitude > 0.01 then
            local Y = v243:Cross(v249.Unit).Y;

            if math.abs(Y) > 0.05 then
                v248 = CFrame.Angles(0, math.sign(Y) * 0.6108652381980153, 0) * v243;
            else
                v248 = v243;
            end;
        else
            v248 = v243;
        end;
    else
        v248 = v243;
    end;

    local u250 = CFrame.lookAt(v247, v247 - v248) * CFrame.Angles(-0.24434609527920614, 0, 0);
    u238:PivotTo(u250);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u6;
    PointLight.Range = 14;
    PointLight.Brightness = 0;
    local v251 = u238:FindFirstChild("Main") or u239[1] and u239[1].Part;
    PointLight.Parent = v251;
    u238.Parent = workspace;
    local v252 = v246 + v243 * 4.5 + Vector3.new(0, 0.05, 0);
    local v253 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Ground");
    local v254;

    if v253 then
        v254 = v253:Clone();
        v254.Archivable = false;
        v254.Parent = workspace.Terrain;
        v254.WorldPosition = v252;
    else
        v254 = nil;
    end;

    if v254 then
        burst(v254, {
            Ring = 2,
            Column = 1,
            Sparks = 30
        });
        Debris:AddItem(v254, GameSpeed.Time(2.5));
    end;

    if u234.SoulCue then
        u234:SoulCue("SoulwardenShield", u235, 0);
    end;

    local u255 = 0;
    local u256 = nil;
    local u257 = nil;
    local u258 = {
        Stop = function() -- Line: 651, Name: Stop
            -- upvalues: u256 (ref), u255 (ref)
            if not u256 then
                u256 = u255;
            end;
        end
    };
    u234.SoulWalls[u235] = u258;
    u257 = RunService.Heartbeat:Connect(function(p259) -- Line: 657
        -- upvalues: u255 (ref), GameSpeed (ref), u256 (ref), u235 (copy), u239 (copy), PointLight (copy), u238 (copy), u250 (copy), u257 (ref), u234 (copy), u258 (copy)
        u255 = u255 + p259 * GameSpeed.Get();

        if not (u256 or u235.Parent and u235:GetAttribute("SoulWall")) and u255 > 1 then
            u256 = u255;
        end;

        local math_clamp_ret = math.clamp(u255 / 0.45, 0, 1);
        local v260 = u256 and math.clamp(1 - (u255 - u256) / 0.45, 0, 1) or 1;
        local v261 = math_clamp_ret * v260;
        local v262 = math.sin(u255 * 2.4) * 0.06;

        for _, v in u239 do
            v.Part.Transparency = 1 - (1 - v.Goal) * v261 * (1 - v262);
        end;

        PointLight.Brightness = 1.6 * v261;
        local v263 = (1 - (1 - math_clamp_ret) ^ 3) * 0.5 - 0.5 + math.sin(u255 * 1.6) * 0.08;
        u238:PivotTo(u250 + Vector3.new(0, v263, 0));

        if u256 and v260 <= 0 then
            u257:Disconnect();
            u238:Destroy();

            if u234.SoulWalls[u235] == u258 then
                u234.SoulWalls[u235] = nil;
            end;
        end;
    end);
end;

function v7.SoulShieldwall(p264, p265, p266) -- Line: 682
    -- upvalues: FX (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local v267;

    if p265 then
        v267 = p265:FindFirstChild("Torso") or p265:FindFirstChild("UpperTorso") or (p265:FindFirstChild("HumanoidRootPart") or p265.PrimaryPart);
    else
        v267 = p265;
    end;

    if not v267 then
        return;
    end;

    p264:SoulWallProjection(p265);

    if p264.SoulCue then
        p264:SoulCue("SoulwardenShield", p265, 0);
    end;

    local Position = v267.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p265 };
    local v268 = workspace:Raycast(Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v269 = (v268 and v268.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
    local v270 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Ground");
    local v271;

    if v270 then
        v271 = v270:Clone();
        v271.Archivable = false;
        v271.Parent = workspace.Terrain;
        v271.WorldPosition = v269;
    else
        v271 = nil;
    end;

    if v271 then
        burst(v271, {
            Ring = 2,
            Column = 1,
            Sparks = 24
        });
        Debris:AddItem(v271, GameSpeed.Time(2.5));
    end;
end;

function v7.SoulBarrierHit(p272, p273, p274, p275) -- Line: 697
    -- upvalues: FX (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local v276;

    if p274 then
        v276 = p274:FindFirstChild("Torso") or p274:FindFirstChild("UpperTorso") or (p274:FindFirstChild("HumanoidRootPart") or p274.PrimaryPart);
    else
        v276 = p274;
    end;

    if p273 then
        p273 = p273:FindFirstChild("Torso") or p273:FindFirstChild("UpperTorso") or (p273:FindFirstChild("HumanoidRootPart") or p273.PrimaryPart);
    end;

    if v276 then
        local v277 = p274:FindFirstChild("HumanoidRootPart") or v276;
        local v278 = v276.Position + v277.CFrame.LookVector * 1.7;
        local v279 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Ward");
        local v280;

        if v279 then
            v280 = v279:Clone();
            v280.Archivable = false;
            v280.Parent = workspace.Terrain;
            v280.WorldPosition = v278;
        else
            v280 = nil;
        end;

        if v280 then
            burst(v280, {
                Ripple = 1,
                Sparks = p275 and 20 or 8
            });
            Debris:AddItem(v280, GameSpeed.Time(1.2));
        end;
    end;

    if p273 and p275 then
        local Position = p273.Position;
        local v281 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Body");
        local v282;

        if v281 then
            v282 = v281:Clone();
            v282.Archivable = false;
            v282.Parent = workspace.Terrain;
            v282.WorldPosition = Position;
        else
            v282 = nil;
        end;

        if v282 then
            burst(v282, {
                Unravel = 24,
                Sparks = 16,
                Flare = 1
            });
            Debris:AddItem(v282, GameSpeed.Time(2));
        end;
    end;
end;

local function smokeAt(p283) -- Line: 717
    -- upvalues: FX (copy), u205 (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local ThousandCuts = FX.Skills:FindFirstChild("ThousandCuts");

    if ThousandCuts then
        ThousandCuts = ThousandCuts:FindFirstChild("Vanish");
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.WorldPosition = p283;
    Attachment.Parent = workspace.Terrain;

    for _, v in ipairs(ThousandCuts and ThousandCuts:GetChildren() or {}) do
        if v:IsA("ParticleEmitter") then
            local v284 = v:Clone();
            v284.Color = ColorSequence.new(u205);
            v284.Parent = Attachment;
            v284:Emit(v.Name == "Smoke" and 18 or (v.Name == "Puffs" and 12 or 6));
        end;
    end;

    local v285 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit");
    local v286;

    if v285 then
        v286 = v285:Clone();
        v286.Archivable = false;
        v286.Parent = workspace.Terrain;
        v286.WorldPosition = p283;
    else
        v286 = nil;
    end;

    if v286 then
        burst(v286, {
            Smoke = 8,
            Shards = 6
        });
        Debris:AddItem(v286, GameSpeed.Time(3));
    end;

    Debris:AddItem(Attachment, GameSpeed.Time(4));
end;

function v7.SoulSmokeBomb(u287, u288, u289, u290, p291, p292) -- Line: 740
    -- upvalues: GameSpeed (copy), u208 (copy), FX (copy), RunService (copy), Debris (copy), smokeAt (copy)
    if u288 then
        u288 = u288:FindFirstChild("Right Arm");
    end;

    local v293;

    if u289 then
        v293 = u289:FindFirstChild("Torso") or u289:FindFirstChild("UpperTorso") or (u289:FindFirstChild("HumanoidRootPart") or u289.PrimaryPart);
    else
        v293 = u289;
    end;

    if not (u288 and v293) then
        return;
    end;

    local v294 = Vector3.new(0, 0, 0);
    local v295 = 0;
    local u296 = p291 or 1.62;
    local u297 = p292 or 2;

    for _, v in ipairs(u290 or {}) do
        local v298;

        if v then
            v298 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v298 = v;
        end;

        if v298 then
            v294 = v294 + v298.Position;
            v295 = v295 + 1;
        end;
    end;

    local u299 = v295 > 0 and v294 / v295 or v293.Position;
    GameSpeed.Delay(u296, function() -- Line: 757
        -- upvalues: u288 (copy), u299 (copy), u290 (copy), u208 (ref), FX (ref), u297 (ref), u296 (ref), RunService (ref), GameSpeed (ref), Debris (ref), u287 (copy), u289 (copy), smokeAt (ref)
        if not u288.Parent then
            return;
        end;

        local u300 = u288.CFrame * Vector3.new(0, -1.1, 0);
        local v301 = u299;
        local v302 = u290 or {};
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v302;
        local v303 = workspace:Raycast(v301, Vector3.new(0, -12, 0), RaycastParams_new_ret);
        local u304 = (v303 and v303.Position or v301 - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.4, 0);
        local Part = Instance.new("Part");
        Part.Archivable = false;
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.6, 0.6, 0.6);
        Part.Material = Enum.Material.Neon;
        Part.Color = u208;
        Part.Transparency = 0.25;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Position = u300;
        Part.Parent = workspace;
        local v305 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Comet");
        local u306;

        if v305 then
            u306 = v305:Clone();
            u306.Archivable = false;
            u306.Parent = workspace.Terrain;
            u306.WorldPosition = u300;
        else
            u306 = nil;
        end;

        for _, v in ipairs(u306 and (u306:GetChildren() or {}) or {}) do
            if v:IsA("ParticleEmitter") then
                v.Enabled = true;
            end;
        end;

        local math_max_ret = math.max(0.1, u297 - u296);
        local u307 = 0;
        local u308 = nil;
        u308 = RunService.Heartbeat:Connect(function(p309) -- Line: 786
            -- upvalues: u307 (ref), GameSpeed (ref), math_max_ret (copy), u300 (copy), u304 (copy), Part (copy), u306 (copy), u308 (ref), Debris (ref), u287 (ref), u289 (ref), smokeAt (ref), u290 (ref)
            u307 = u307 + p309 * GameSpeed.Get();
            local math_clamp_ret = math.clamp(u307 / math_max_ret, 0, 1);
            local v310 = u300:Lerp(u304, math_clamp_ret);
            local v311 = math.sin(3.141592653589793 * math_clamp_ret) * 3.5;
            local v312 = v310 + Vector3.new(0, v311, 0);
            Part.Position = v312;

            if u306 then
                u306.WorldPosition = v312;
            end;

            if math_clamp_ret >= 1 then
                u308:Disconnect();
                Part:Destroy();

                if u306 then
                    Debris:AddItem(u306, GameSpeed.Time(0.6));
                end;

                local v313 = u287;
                local v314 = u289;

                if v313.SoulCue then
                    v313:SoulCue("SoulwardenEchoFade", v314, 0);
                end;

                local v315 = u287;
                local v316 = u289;

                if v315.SoulCue then
                    v315:SoulCue("BluntThud", v316, 0);
                end;

                smokeAt(u304);

                for _, v in ipairs(u290 or {}) do
                    local v317;

                    if v then
                        v317 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
                    else
                        v317 = v;
                    end;

                    if v317 then
                        smokeAt(v317.Position);
                    end;
                end;
            end;
        end);
    end);
end;

local _, v318, v319 = Color3.fromRGB(110, 170, 245):ToHSV();
local u320;

if v318 < 0.08 then
    u320 = Color3.fromHSV(0.39, math.min(1, v318 + 0.1), v319);
else
    u320 = Color3.fromHSV(0.39, math.clamp(v318 * 0.9, 0, 1), v319);
end;

local _, v321, v322 = Color3.fromRGB(80, 140, 225):ToHSV();
local u323;

if v321 < 0.08 then
    u323 = Color3.fromHSV(0.39, math.min(1, v321 + 0.1), v322);
else
    u323 = Color3.fromHSV(0.39, math.clamp(v321 * 0.9, 0, 1), v322);
end;

local u324 = nil;
local u325 = setmetatable({}, {
    __mode = "k"
});

local function chain3dTemplate() -- Line: 828
    -- upvalues: FX (copy)
    local v326 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v326 then
        v326 = v326:FindFirstChild("ChainSegment");
    end;

    return v326;
end;

local function chain3dBoneList(p327) -- Line: 833
    local Link01 = p327:FindFirstChild("Link01");
    local v328 = {};

    while Link01 do
        table.insert(v328, Link01);
        Link01 = Link01:FindFirstChildOfClass("Bone");
    end;

    return v328;
end;

local function chain3dRestOf() -- Line: 843
    -- upvalues: u324 (ref), FX (copy), chain3dBoneList (copy)
    if u324 then
        return u324;
    end;

    local v329 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v329 then
        v329 = v329:FindFirstChild("ChainSegment");
    end;

    if not v329 then
        return nil;
    end;

    local v330 = chain3dBoneList(v329);

    if #v330 < 2 then
        return nil;
    end;

    local WorldPosition = v330[1].WorldPosition;
    local Unit = (v330[#v330].WorldPosition - WorldPosition).Unit;
    local v331 = Unit:Cross(Vector3.new(0, 1, 0));

    if v331.Magnitude < 0.01 then
        v331 = Unit:Cross(Vector3.new(1, 0, 0));
    end;

    local Unit2 = v331.Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(WorldPosition, Unit2, Unit);
    local v332 = {
        Span = (v330[#v330].WorldPosition - WorldPosition).Magnitude,
        Part = CFrame_fromMatrix_ret:ToObjectSpace(v329.CFrame),
        Bones = {},
        Alpha = v329.Transparency
    };

    for i, v in ipairs(v330) do
        v332.Bones[i] = {
            Along = (v.WorldPosition - WorldPosition):Dot(Unit),
            Offset = CFrame.fromMatrix(v.WorldPosition, Unit2, Unit):ToObjectSpace(v.WorldCFrame)
        };
    end;

    v332.Span = math.max(v332.Span, v332.Bones[#v332.Bones].Along);
    u324 = v332;

    return v332;
end;

local function chain3dSegments(p333, p334) -- Line: 872
    -- upvalues: FX (copy), chain3dRestOf (copy), u325 (copy), chain3dBoneList (copy)
    local v335 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v335 then
        v335 = v335:FindFirstChild("ChainSegment");
    end;

    local v336 = {};

    if not (v335 and chain3dRestOf()) then
        return v336;
    end;

    for i = 1, p333 do
        local v337 = v335:Clone();
        v337.Archivable = false;
        v337.Anchored = true;
        v337.CanCollide = false;
        v337.CanQuery = false;
        v337.CanTouch = false;
        v337.CastShadow = false;
        v337.Transparency = 1;
        v337.Parent = p334;
        u325[v337] = chain3dBoneList(v337);
        table.insert(v336, v337);
        local _ = i;
    end;

    return v336;
end;

local function chain3dCount(p338) -- Line: 894
    -- upvalues: chain3dRestOf (copy)
    local v339 = chain3dRestOf();
    local v340;

    if v339 then
        local math_floor_ret = math.floor(p338 / v339.Span + 0.5);
        v340 = math.clamp(math_floor_ret, 1, 10) or 0;
    else
        v340 = 0;
    end;

    return v340;
end;

local function chain3dLay(p341, p342, p343, p344) -- Line: 899
    -- upvalues: chain3dRestOf (copy), u325 (copy)
    local v345 = chain3dRestOf();

    if not v345 or #p341 == 0 then
        return;
    end;

    local u346 = { p342(0) };
    local u347 = { 0 };

    for i = 1, 16 do
        u346[i + 1] = p342(i / 16);
        u347[i + 1] = u347[i] + (u346[i + 1] - u346[i]).Magnitude;
        local _ = i;
    end;

    local u348 = u347[#u347];

    if u348 < 0.05 or p343 <= 0 then
        for _, v in ipairs(p341) do
            v.Transparency = 1;
        end;

        return;
    end;

    local v349 = u348 * (1 - math.clamp(p343, 0, 1));
    local v350 = u348 / #p341;
    local v351 = v350 / v345.Span;
    local v352 = v345.Alpha + (1 - v345.Alpha) * math.clamp(p344 or 0, 0, 1);

    local function frameAt(p353) -- Line: 916
        -- upvalues: u348 (copy), u347 (copy), u346 (copy)
        local math_clamp_ret = math.clamp(p353, 0, u348);
        local v354 = 1;

        while v354 < 16 and u347[v354 + 1] < math_clamp_ret do
            v354 = v354 + 1;
        end;

        local v355 = u347[v354 + 1] - u347[v354];
        local v356 = v355 > 0 and ((math_clamp_ret - u347[v354]) / v355 or 0) or 0;
        local v357 = u346[v354 + 1] - u346[v354];
        local v358 = v357.Magnitude > 0.001 and v357.Unit or Vector3.new(0, 1, 0);
        local v359 = v358:Cross(Vector3.new(0, 1, 0));

        if v359.Magnitude < 0.01 then
            v359 = v358:Cross(Vector3.new(1, 0, 0));
        end;

        return CFrame.fromMatrix(u346[v354]:Lerp(u346[v354 + 1], v356), v359.Unit, v358);
    end;

    for i, v in ipairs(p341) do
        local v360 = (i - 1) * v350 - v349;

        if v360 + v350 <= 0.02 then
            v.Transparency = 1;
        else
            v.Transparency = v352;
            v.CFrame = frameAt(v360) * v345.Part;

            for i2, v2 in ipairs(u325[v] or {}) do
                local v361 = v345.Bones[i2];

                if v361 then
                    v2.WorldCFrame = frameAt(v360 + v361.Along * v351) * v361.Offset;
                end;
            end;
        end;
    end;
end;

local function bolaPart(p362, p363, p364) -- Line: 953
    local Part = Instance.new("Part");
    Part.Archivable = false;
    Part.Shape = Enum.PartType.Ball;
    Part.Size = Vector3.new(1, 1, 1) * p362;
    Part.Material = Enum.Material.Neon;
    Part.Color = p363;
    Part.Transparency = 0.15;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = p364;

    return Part;
end;

local function bolaTrail(p365) -- Line: 970
    -- upvalues: u320 (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, p365.Size.Y * 0.35, 0);
    Attachment.Parent = p365;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -p365.Size.Y * 0.35, 0);
    Attachment2.Parent = p365;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Lifetime = 0.16;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.Color = ColorSequence.new(u320);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 1) });
    Trail.FaceCamera = true;
    Trail.Parent = p365;

    return Attachment;
end;

local function bolaCordBeam(p366, p367, p368) -- Line: 990
    -- upvalues: u320 (copy)
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = p366;
    Beam.Attachment1 = p367;
    Beam.Width0 = 0.07;
    Beam.Width1 = 0.07;
    Beam.FaceCamera = true;
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.Color = ColorSequence.new(u320);
    Beam.Transparency = NumberSequence.new(0.2);
    Beam.Segments = 1;
    Beam.Parent = p368;

    return Beam;
end;

local function waistOf(p369) -- Line: 1006
    return p369.CFrame * CFrame.new(0, -p369.Size.Y * 0.3, 0);
end;

local function ringCurve(u370, u371, u372) -- Line: 1010
    return function(p373) -- Line: 1011
        -- upvalues: u372 (copy), u370 (copy), u371 (copy)
        local v374 = u372 and u370.CFrame * CFrame.new(0, -u370.Size.Y * 0.5 - 1.2, 0);

        if not v374 then
            local v375 = u370;
            v374 = v375.CFrame * CFrame.new(0, -v375.Size.Y * 0.3, 0);
        end;

        local v376 = math.max(u370.Size.X, u370.Size.Z) * 0.62 + 0.2;
        local v377 = u371 + 6.911503837897546 * p373;

        return v374.Position + v374.RightVector * math.cos(v377) * v376 + v374.LookVector * math.sin(v377) * v376 + v374.UpVector * (0.12 - 0.24 * p373);
    end;
end;

local function tetherCurve(u378, u379, u380) -- Line: 1019
    return function(p381) -- Line: 1020
        -- upvalues: u378 (copy), u379 (copy), u380 (copy)
        local v382 = u378;
        local Position = (v382.CFrame * CFrame.new(0, -v382.Size.Y * 0.3, 0)).Position;
        local v383 = u379;
        local Position2 = (v383.CFrame * CFrame.new(0, -v383.Size.Y * 0.3, 0)).Position;
        local Vector3_new_ret = Vector3.new(Position2.X - Position.X, 0, Position2.Z - Position.Z);
        local v384 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
        local v385 = math.max(u378.Size.X, u378.Size.Z) * 0.62 + 0.2;
        local v386 = math.max(u379.Size.X, u379.Size.Z) * 0.62 + 0.2;
        local v387 = Position + v384 * v385;
        local v388 = Position2 - v384 * v386;
        local math_clamp_ret = math.clamp((v388 - v387).Magnitude * 0.12, 0.3, 2);
        local v389 = v384:Cross(Vector3.new(0, 1, 0)) * math.sin(u380 * 2.1) * 0.15;
        local v390 = v387:Lerp(v388, p381);
        local v391 = math_clamp_ret * math.sin(3.141592653589793 * p381);

        return v390 - Vector3.new(0, v391, 0) + v389 * math.sin(3.141592653589793 * p381);
    end;
end;

local function linked(p392, p393) -- Line: 1033
    local v394 = p392 and p392.Parent;

    if v394 then
        if (p392:GetAttribute("Health") or 1) > 0 then
            v394 = p392:GetAttribute("BolaLink") == p393;
        else
            v394 = false;
        end;
    end;

    return v394;
end;

local function bolaGear(p395) -- Line: 1037
    if p395 then
        p395 = p395:FindFirstChild("Soul Bola");
    end;

    return p395;
end;

local function bolaKnotPoint(p396, p397) -- Line: 1041
    if p396 then
        p396 = p396:FindFirstChild("Soul Bola");
    end;

    if p396 then
        p396 = p396:FindFirstChild("BolaKnot");
    end;

    return p396 and p396.Position or p397.CFrame * Vector3.new(0, -1.1, 0);
end;

local function bolaHide(u398, u399, p400, p401) -- Line: 1047
    -- upvalues: GameSpeed (copy), FX (copy), burst (copy), Debris (copy)
    local u402;

    if u399 then
        u402 = u399:FindFirstChild("Soul Bola");
    else
        u402 = u399;
    end;

    if not u402 then
        return;
    end;

    GameSpeed.Delay(p400, function() -- Line: 1052
        -- upvalues: u402 (copy)
        for _, descendant in ipairs(u402:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 1;
            end;
        end;
    end);
    GameSpeed.Delay(p401, function() -- Line: 1059
        -- upvalues: u402 (copy), FX (ref), burst (ref), Debris (ref), GameSpeed (ref), u398 (copy), u399 (copy)
        if not u402.Parent then
            return;
        end;

        for _, descendant in ipairs(u402:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 0;
            end;
        end;

        local BolaKnot = u402:FindFirstChild("BolaKnot");

        if BolaKnot then
            local Position = BolaKnot.Position;
            local v403 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Drain");

            if v403 then
                BolaKnot = v403:Clone();
                BolaKnot.Archivable = false;
                BolaKnot.Parent = workspace.Terrain;
                BolaKnot.WorldPosition = Position;
            else
                BolaKnot = nil;
            end;
        end;

        if BolaKnot then
            burst(BolaKnot, {
                Motes = 12
            });
            Debris:AddItem(BolaKnot, GameSpeed.Time(1.5));
        end;

        local v404 = u398;
        local v405 = u399;

        if v404.SoulCue then
            v404:SoulCue("SoulwardenOrbGather", v405, 0);
        end;
    end);
end;

local function bolaCharge(u406, u407, u408, u409) -- Line: 1078
    -- upvalues: GameSpeed (copy), FX (copy), scaleSize (copy), setRates (copy), u320 (copy), RunService (copy), burst (copy), Debris (copy)
    local u410;

    if u407 then
        u410 = u407:FindFirstChild("Soul Bola");
    else
        u410 = u407;
    end;

    if not u410 then
        return;
    end;

    local u411 = {};
    local u412 = nil;
    local u413 = nil;
    local u414 = nil;

    if u406.SoulCue then
        u406:SoulCue("SoulBolaEmpowered", u407, u409 or 0);
    end;

    GameSpeed.Delay(u408, function() -- Line: 1086
        -- upvalues: u410 (copy), u406 (copy), u407 (copy), FX (ref), scaleSize (ref), setRates (ref), u411 (copy), u320 (ref), u412 (ref), u413 (ref), u409 (copy), u408 (copy), u414 (ref), RunService (ref), GameSpeed (ref)
        if not u410.Parent then
            return;
        end;

        local v415 = u406;
        local v416 = u407;

        if v415.SoulCue then
            v415:SoulCue("SoulwardenOrbGather", v416, 0);
        end;

        for i = 1, 3 do
            local v417 = u410:FindFirstChild("BolaWeight" .. i .. "_BolaWeight") or u410:FindFirstChild("BolaWeight" .. i);
            local v418;

            if v417 then
                local v419 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Charge");

                if v419 then
                    v419 = v419:Clone();
                end;

                if v419 then
                    v419.Archivable = false;
                    v419.Parent = v417;
                    v418 = i;

                    for _, child in ipairs(v419:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            scaleSize(child, 0.55);
                            child.LockedToPart = false;
                        end;
                    end;

                    setRates(v419, {
                        Tongues = 18,
                        Glow = 5,
                        Core = 8
                    });
                    table.insert(u411, v419);
                else
                    v418 = i;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.Position = Vector3.new(0, 0.2, 0);
                Attachment.Parent = v417;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.Position = Vector3.new(0, -0.2, 0);
                Attachment2.Parent = v417;
                local Trail = Instance.new("Trail");
                Trail.Attachment0 = Attachment;
                Trail.Attachment1 = Attachment2;
                Trail.Lifetime = 0.32;
                Trail.LightEmission = 1;
                Trail.LightInfluence = 0;
                Trail.FaceCamera = true;
                Trail.Color = ColorSequence.new(u320);
                Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) });
                Trail.Parent = v417;
                table.insert(u411, Attachment);
                table.insert(u411, Attachment2);
                table.insert(u411, Trail);
            else
                v418 = i;
            end;
        end;

        local BolaKnot = u410:FindFirstChild("BolaKnot");

        if BolaKnot then
            u412 = Instance.new("PointLight");
            u412.Color = u320;
            u412.Range = 10;
            u412.Brightness = 0;
            u412.Parent = BolaKnot;
            local v420 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Gather");

            if v420 then
                v420 = v420:Clone();
            end;

            u413 = v420;

            if u413 then
                u413.Archivable = false;
                u413.Position = BolaKnot.Position;
                u413.Parent = workspace.Terrain;
                setRates(u413, {
                    Motes = 45
                });
            end;

            local math_max_ret = math.max(0.1, u409 - u408);
            local u421 = 0;
            u414 = RunService.Heartbeat:Connect(function(p422) -- Line: 1146
                -- upvalues: u421 (ref), GameSpeed (ref), BolaKnot (copy), u414 (ref), u412 (ref), math_max_ret (copy), u413 (ref)
                u421 = u421 + p422 * GameSpeed.Get();

                if not BolaKnot.Parent then
                    u414:Disconnect();

                    return;
                end;

                if u412 then
                    u412.Brightness = math.clamp(u421 / math_max_ret, 0, 1) * 3;
                end;

                if u413 then
                    u413.Position = BolaKnot.Position;
                end;
            end);
        end;
    end);
    GameSpeed.Delay(u409, function() -- Line: 1161
        -- upvalues: u414 (ref), u410 (copy), FX (ref), burst (ref), Debris (ref), GameSpeed (ref), u406 (copy), u411 (copy), u412 (ref), u413 (ref), setRates (ref)
        if u414 then
            u414:Disconnect();
        end;

        local v423 = u410.Parent and u410:FindFirstChild("BolaKnot");

        if v423 then
            local Position = v423.Position;
            local v424 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Echo");
            local v425;

            if v424 then
                v425 = v424:Clone();
                v425.Archivable = false;
                v425.Parent = workspace.Terrain;
                v425.WorldPosition = Position;
            else
                v425 = nil;
            end;

            if v425 then
                burst(v425, {
                    Flare = 2,
                    Slash = 1
                });
                Debris:AddItem(v425, GameSpeed.Time(1.5));
            end;
        end;

        if u406.CameraShake then
            u406:CameraShake(0.35, 0.2);
        end;

        for _, v in ipairs(u411) do
            v:Destroy();
        end;

        if u412 then
            u412:Destroy();
        end;

        if u413 then
            setRates(u413, {
                Motes = 0
            });
            Debris:AddItem(u413, GameSpeed.Time(1.2));
        end;
    end);
end;

local function bolaShotFX(p426, p427) -- Line: 1189
    -- upvalues: FX (copy), scaleSize (copy), setRates (copy)
    local v428 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Shot");

    if v428 then
        v428 = v428:Clone();
    end;

    if not v428 then
        return;
    end;

    v428.Archivable = false;
    v428.Parent = p426;

    for _, child in ipairs(v428:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            scaleSize(child, 0.6);
        end;
    end;

    setRates(v428, {
        Head = 20 * p427,
        Core = 14 * p427,
        Trail = 30 * p427,
        Shed = 10 * p427
    });
end;

function v7.SoulBola(u429, u430, u431, u432, p433, p434, p435, p436) -- Line: 1205
    -- upvalues: bolaCharge (copy), bolaHide (copy), GameSpeed (copy), u320 (copy), u323 (copy), bolaTrail (copy), bolaCordBeam (copy), bolaShotFX (copy), RunService (copy), FX (copy), burst (copy), Debris (copy), chain3dSegments (copy), chain3dRestOf (copy), chain3dLay (copy)
    local u437;

    if u430 then
        u437 = u430:FindFirstChild("Right Arm");
    else
        u437 = u430;
    end;

    local u438;

    if u431 then
        u438 = u431:FindFirstChild("Torso") or u431:FindFirstChild("UpperTorso") or (u431:FindFirstChild("HumanoidRootPart") or u431.PrimaryPart);
    else
        u438 = u431;
    end;

    if not (u437 and u438) then
        return;
    end;

    local u439;

    if u432 and u432 then
        u439 = u432:FindFirstChild("Torso") or u432:FindFirstChild("UpperTorso") or (u432:FindFirstChild("HumanoidRootPart") or u432.PrimaryPart);
    else
        u439 = u432;
    end;

    local u440 = p433 or 1.62;
    local u441 = p434 or 2;
    local u442 = p435 ~= nil;

    if u442 then
        bolaCharge(u429, u430, p435, u440);
    end;

    if p436 then
        bolaHide(u429, u430, u440, p436);
    end;

    local v443 = u440;

    if u429.SoulCue then
        u429:SoulCue("HuntsmanWireThrow", u430, v443 or 0);
    end;

    local v444 = u440;

    if u429.SoulCue then
        u429:SoulCue("SoulBolaWhirl", u430, v444 or 0);
    end;

    GameSpeed.Delay(u440, function() -- Line: 1223
        -- upvalues: u437 (copy), u438 (copy), u430 (copy), u320 (ref), u442 (copy), u323 (ref), bolaTrail (ref), bolaCordBeam (ref), bolaShotFX (ref), u441 (ref), u440 (ref), u439 (copy), RunService (ref), GameSpeed (ref), u429 (copy), u431 (copy), FX (ref), burst (ref), Debris (ref), chain3dSegments (ref), chain3dRestOf (ref), u432 (copy), chain3dLay (ref)
        if not (u437.Parent and u438.Parent) then
            return;
        end;

        local Folder = Instance.new("Folder");
        Folder.Name = "SoulBola";
        Folder.Archivable = false;
        Folder.Parent = workspace.Terrain;
        local v445 = u430;

        if v445 then
            v445 = v445:FindFirstChild("Soul Bola");
        end;

        if v445 then
            v445 = v445:FindFirstChild("BolaKnot");
        end;

        local u446 = v445 and v445.Position or u437.CFrame * Vector3.new(0, -1.1, 0);
        local Part = Instance.new("Part");
        Part.Archivable = false;
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.22, 0.22, 0.22);
        Part.Material = Enum.Material.Neon;
        Part.Color = u320;
        Part.Transparency = 0.15;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = Folder;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;

        if u442 then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = u320;
            PointLight.Range = 9;
            PointLight.Brightness = 2.5;
            PointLight.Parent = Part;
        end;

        local u447 = {};
        local v448 = {};

        for i = 1, 3 do
            local Part2 = Instance.new("Part");
            Part2.Archivable = false;
            Part2.Shape = Enum.PartType.Ball;
            Part2.Size = Vector3.new(1, 1, 1) * (u442 and 0.42 or 0.34);
            Part2.Material = Enum.Material.Neon;
            Part2.Color = u323;
            Part2.Transparency = 0.15;
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.Parent = Folder;
            u447[i] = Part2;
            v448[i] = bolaTrail(Part2);
            bolaCordBeam(Attachment, v448[i], Folder);
            local v449;

            if u442 then
                bolaShotFX(Part2, 1);
                v449 = i;
            else
                v449 = i;
            end;
        end;

        local math_max_ret = math.max(0.1, u441 - u440);
        local u450 = 0;
        local u451 = "fly";
        local u452 = {};
        local u453 = 0;
        local u454 = 0;
        local u455 = 0;
        local u456 = {};
        local u457 = {};
        local u458 = nil;

        local function landPoint() -- Line: 1259
            -- upvalues: u439 (ref), u438 (ref)
            if u439 and u439.Parent then
                return u438.Position:Lerp(u439.Position, 0.5);
            end;

            return u438.Position;
        end;

        local function finish() -- Line: 1265
            -- upvalues: Folder (copy)
            Folder:Destroy();
        end;

        local u459 = nil;
        u459 = RunService.Heartbeat:Connect(function(p460) -- Line: 1269
            -- upvalues: GameSpeed (ref), u450 (ref), u438 (ref), u459 (ref), Folder (copy), u451 (ref), math_max_ret (copy), u446 (copy), u439 (ref), Part (copy), u447 (copy), u452 (copy), u429 (ref), u431 (ref), u442 (ref), FX (ref), burst (ref), Debris (ref), u456 (copy), chain3dSegments (ref), chain3dRestOf (ref), u457 (ref), u453 (ref), u454 (ref), u458 (ref), u432 (ref), u455 (ref), chain3dLay (ref)
            local v461 = p460 * GameSpeed.Get();
            u450 = u450 + v461;

            if u438.Parent then
                if u451 == "fly" then
                    local math_clamp_ret = math.clamp(u450 / math_max_ret, 0, 1);
                    local v462;

                    if u439 and u439.Parent then
                        v462 = u438.Position:Lerp(u439.Position, 0.5);
                    else
                        v462 = u438.Position;
                    end;

                    local v463 = u446:Lerp(v462, math_clamp_ret);
                    local v464 = math.sin(3.141592653589793 * math_clamp_ret) * 2.2;
                    local v465 = v463 + Vector3.new(0, v464, 0);
                    Part.Position = v465;
                    local v466 = CFrame.new(v465) * CFrame.Angles(0.35, u450 * 16, 0);

                    for i, v in ipairs(u447) do
                        v.Position = (v466 * CFrame.Angles(0, (i - 1) * 3.141592653589793 * 2 / 3, 0) * CFrame.new(0.85, 0, 0)).Position;
                    end;

                    if math_clamp_ret >= 1 then
                        u451 = "split";
                        u450 = 0;

                        for i, v in ipairs(u447) do
                            u452[i] = v.Position;
                        end;

                        local v467 = u429;
                        local v468 = u431;

                        if v467.SoulCue then
                            v467:SoulCue("ChainRattle", v468, 0);

                            return;
                        end;
                    end;
                elseif u451 == "split" then
                    local math_clamp_ret = math.clamp(u450 / 0.18, 0, 1);
                    local v469 = {};
                    local Position = u438.Position;
                    local v470 = u439 and (u439.Parent and u439.Position) or u438.Position;
                    local v471;

                    if u439 and u439.Parent then
                        v471 = u438.Position:Lerp(u439.Position, 0.5);
                    else
                        v471 = u438.Position;
                    end;

                    v469[1], v469[2], v469[3] = Position, v470, v471 - Vector3.new(0, 0.6, 0);

                    for i, v in ipairs(u447) do
                        v.Position = u452[i]:Lerp(v469[i], math_clamp_ret * math_clamp_ret);
                    end;

                    local Position2 = Part.Position;
                    local v472;

                    if u439 and u439.Parent then
                        v472 = u438.Position:Lerp(u439.Position, 0.5);
                    else
                        v472 = u438.Position;
                    end;

                    Part.Position = Position2:Lerp(v472, math_clamp_ret);

                    if math_clamp_ret >= 1 then
                        local v473 = u429;
                        local v474 = u431;

                        if v473.SoulCue then
                            v473:SoulCue("SoulBolaWrap", v474, 0);
                        end;

                        if u442 then
                            local v475 = u429;
                            local v476 = u431;

                            if v475.SoulCue then
                                v475:SoulCue("SoulwardenSpearImpact", v476, 0);
                            end;
                        end;

                        for _, v in ipairs({ u438, u439 }) do
                            if v and v.Parent then
                                local Position3 = v.Position;
                                local v477 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit");
                                local v478;

                                if v477 then
                                    v478 = v477:Clone();
                                    v478.Archivable = false;
                                    v478.Parent = workspace.Terrain;
                                    v478.WorldPosition = Position3;
                                else
                                    v478 = nil;
                                end;

                                if v478 then
                                    burst(v478, {
                                        Burst = 1,
                                        Shards = u442 and 14 or 8
                                    });
                                    Debris:AddItem(v478, GameSpeed.Time(2));
                                end;

                                if u442 then
                                    local Position4 = v.Position;
                                    local v479 = { v.Parent };
                                    local RaycastParams_new_ret = RaycastParams.new();
                                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                                    RaycastParams_new_ret.FilterDescendantsInstances = v479;
                                    local v480 = workspace:Raycast(Position4, Vector3.new(0, -12, 0), RaycastParams_new_ret);
                                    local v481 = v480 and v480.Position or Position4 - Vector3.new(0, 3, 0);
                                    local v482 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Ground");
                                    local v483;

                                    if v482 then
                                        v483 = v482:Clone();
                                        v483.Archivable = false;
                                        v483.Parent = workspace.Terrain;
                                        v483.WorldPosition = v481;
                                    else
                                        v483 = nil;
                                    end;

                                    if v483 then
                                        burst(v483, {
                                            Ring = 2,
                                            Column = 1,
                                            Tongues = 10,
                                            Sparks = 18
                                        });
                                        Debris:AddItem(v483, GameSpeed.Time(2.5));
                                    end;
                                end;
                            end;
                        end;

                        Part:Destroy();

                        for _, v in ipairs(u447) do
                            v:Destroy();
                        end;

                        for _, child in ipairs(Folder:GetChildren()) do
                            if child:IsA("Beam") then
                                child:Destroy();
                            end;
                        end;

                        local v484 = {};
                        local v485 = 6.911503837897546 * (math.max(u438.Size.X, u438.Size.Z) * 0.62 + 0.2);
                        local v486 = chain3dRestOf();
                        local v487;

                        if v486 then
                            local math_floor_ret = math.floor(v485 / v486.Span + 0.5);
                            v487 = math.clamp(math_floor_ret, 1, 10) or 0;
                        else
                            v487 = 0;
                        end;

                        v484.Segments = chain3dSegments(v487, Folder);
                        local u488 = u438;
                        local u489 = u439 == nil;
                        local u490 = 0;

                        function v484.Curve(p491) -- Line: 1011
                            -- upvalues: u489 (copy), u488 (copy), u490 (copy)
                            local v492 = u489 and u488.CFrame * CFrame.new(0, -u488.Size.Y * 0.5 - 1.2, 0);

                            if not v492 then
                                local v493 = u488;
                                v492 = v493.CFrame * CFrame.new(0, -v493.Size.Y * 0.3, 0);
                            end;

                            local v494 = math.max(u488.Size.X, u488.Size.Z) * 0.62 + 0.2;
                            local v495 = u490 + 6.911503837897546 * p491;

                            return v492.Position + v492.RightVector * math.cos(v495) * v494 + v492.LookVector * math.sin(v495) * v494 + v492.UpVector * (0.12 - 0.24 * p491);
                        end;

                        u456[1] = v484;

                        if u439 and u439.Parent then
                            local v496 = {};
                            local v497 = 6.911503837897546 * (math.max(u439.Size.X, u439.Size.Z) * 0.62 + 0.2);
                            local v498 = chain3dRestOf();
                            local v499;

                            if v498 then
                                local math_floor_ret = math.floor(v497 / v498.Span + 0.5);
                                v499 = math.clamp(math_floor_ret, 1, 10) or 0;
                            else
                                v499 = 0;
                            end;

                            v496.Segments = chain3dSegments(v499, Folder);
                            local u500 = u439;
                            local u501 = false;
                            local u502 = 3.141592653589793;

                            function v496.Curve(p503) -- Line: 1011
                                -- upvalues: u501 (copy), u500 (copy), u502 (copy)
                                local v504 = u501 and u500.CFrame * CFrame.new(0, -u500.Size.Y * 0.5 - 1.2, 0);

                                if not v504 then
                                    local v505 = u500;
                                    v504 = v505.CFrame * CFrame.new(0, -v505.Size.Y * 0.3, 0);
                                end;

                                local v506 = math.max(u500.Size.X, u500.Size.Z) * 0.62 + 0.2;
                                local v507 = u502 + 6.911503837897546 * p503;

                                return v504.Position + v504.RightVector * math.cos(v507) * v506 + v504.LookVector * math.sin(v507) * v506 + v504.UpVector * (0.12 - 0.24 * p503);
                            end;

                            u456[2] = v496;
                            local Magnitude = (u438.Position - u439.Position).Magnitude;
                            local v508 = chain3dRestOf();
                            local v509;

                            if v508 then
                                local math_floor_ret = math.floor(Magnitude / v508.Span + 0.5);
                                v509 = math.clamp(math_floor_ret, 1, 10) or 0;
                            else
                                v509 = 0;
                            end;

                            u457 = chain3dSegments(v509, Folder);
                        end;

                        u451 = "wrap";
                        u450 = 0;

                        return;
                    end;
                else
                    local os_clock_ret = os.clock();
                    u453 = u453 + v461;
                    local math_clamp_ret = math.clamp(u453 / 0.24, 0, 1);

                    if u451 == "hold" then
                        u454 = u454 + v461;

                        if u439 then
                            u458 = u458 or u431:GetAttribute("BolaLink");
                            local v510;

                            if u458 == nil then
                                v510 = false;
                            else
                                local v511 = u431;
                                local v512 = u458;
                                v510 = v511 and v511.Parent;

                                if v510 then
                                    if (v511:GetAttribute("Health") or 1) > 0 then
                                        v510 = v511:GetAttribute("BolaLink") == v512;
                                    else
                                        v510 = false;
                                    end;
                                end;

                                if v510 then
                                    local v513 = u432;
                                    local v514 = u458;
                                    v510 = v513 and v513.Parent;

                                    if v510 then
                                        if (v513:GetAttribute("Health") or 1) > 0 then
                                            v510 = v513:GetAttribute("BolaLink") == v514;
                                        else
                                            v510 = false;
                                        end;
                                    end;
                                end;
                            end;

                            if not (v510 or u458 == nil and u454 <= 1.5) then
                                u451 = "fade";
                            end;
                        elseif u454 > 1.4 then
                            u451 = "fade";
                        end;
                    elseif u451 == "fade" then
                        u455 = u455 + v461;

                        if u455 >= 0.25 then
                            u459:Disconnect();

                            for _, v in ipairs({ u438, u439 }) do
                                if v and v.Parent then
                                    local Position = v.Position;
                                    local v515 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit");
                                    local v516;

                                    if v515 then
                                        v516 = v515:Clone();
                                        v516.Archivable = false;
                                        v516.Parent = workspace.Terrain;
                                        v516.WorldPosition = Position;
                                    else
                                        v516 = nil;
                                    end;

                                    if v516 then
                                        burst(v516, {
                                            Shards = 6
                                        });
                                        Debris:AddItem(v516, GameSpeed.Time(1.5));
                                    end;
                                end;
                            end;

                            Folder:Destroy();

                            return;
                        end;
                    elseif math_clamp_ret >= 1 then
                        u451 = "hold";
                    end;

                    local v517 = u451 == "fade" and (u455 / 0.25 or 0) or 0;

                    for i, v in ipairs(u456) do
                        local v518 = i == 1 and u438 or u439;

                        if v518 and v518.Parent then
                            chain3dLay(v.Segments, v.Curve, math_clamp_ret, v517);
                        end;
                    end;

                    if #u457 > 0 and u439.Parent then
                        local u519 = u438;
                        local u520 = u439;
                        chain3dLay(u457, function(p521) -- Line: 1020
                            -- upvalues: u519 (copy), u520 (copy), os_clock_ret (copy)
                            local v522 = u519;
                            local Position = (v522.CFrame * CFrame.new(0, -v522.Size.Y * 0.3, 0)).Position;
                            local v523 = u520;
                            local Position2 = (v523.CFrame * CFrame.new(0, -v523.Size.Y * 0.3, 0)).Position;
                            local Vector3_new_ret = Vector3.new(Position2.X - Position.X, 0, Position2.Z - Position.Z);
                            local v524 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
                            local v525 = math.max(u519.Size.X, u519.Size.Z) * 0.62 + 0.2;
                            local v526 = math.max(u520.Size.X, u520.Size.Z) * 0.62 + 0.2;
                            local v527 = Position + v524 * v525;
                            local v528 = Position2 - v524 * v526;
                            local math_clamp_ret2 = math.clamp((v528 - v527).Magnitude * 0.12, 0.3, 2);
                            local v529 = v524:Cross(Vector3.new(0, 1, 0)) * math.sin(os_clock_ret * 2.1) * 0.15;
                            local v530 = v527:Lerp(v528, p521);
                            local v531 = math_clamp_ret2 * math.sin(3.141592653589793 * p521);

                            return v530 - Vector3.new(0, v531, 0) + v529 * math.sin(3.141592653589793 * p521);
                        end, math.clamp((u453 - 0.12) / 0.24, 0, 1), v517);
                    end;
                end;

                return;
            end;

            u459:Disconnect();
            Folder:Destroy();
        end);
    end);
end;

function v7.SoulBolaShot(u532, u533, u534, p535, p536, p537) -- Line: 1388
    -- upvalues: bolaHide (copy), GameSpeed (copy), u320 (copy), u323 (copy), bolaCordBeam (copy), bolaTrail (copy), RunService (copy), FX (copy), burst (copy), Debris (copy)
    local u538;

    if u533 then
        u538 = u533:FindFirstChild("Right Arm");
    else
        u538 = u533;
    end;

    local u539;

    if u534 then
        u539 = u534:FindFirstChild("Torso") or u534:FindFirstChild("UpperTorso") or (u534:FindFirstChild("HumanoidRootPart") or u534.PrimaryPart);
    else
        u539 = u534;
    end;

    if not (u538 and u539) then
        return;
    end;

    local v540 = p535 or 0.73;
    local u541 = p536 or 0.22;

    if p537 then
        bolaHide(u532, u533, v540, p537);
    end;

    local math_max_ret = math.max(0, v540 - 0.08);

    if u532.SoulCue then
        u532:SoulCue("HuntsmanWireThrow", u533, math_max_ret or 0);
    end;

    if u532.SoulCue then
        u532:SoulCue("SoulBolaWhirl", u533, v540 or 0);
    end;

    GameSpeed.Delay(v540, function() -- Line: 1401
        -- upvalues: u538 (copy), u539 (copy), u533 (copy), u320 (ref), u323 (ref), bolaCordBeam (ref), bolaTrail (ref), RunService (ref), GameSpeed (ref), u541 (ref), FX (ref), burst (ref), Debris (ref), u532 (copy), u534 (copy)
        if not (u538.Parent and u539.Parent) then
            return;
        end;

        local Folder = Instance.new("Folder");
        Folder.Name = "SoulBolaShot";
        Folder.Archivable = false;
        Folder.Parent = workspace.Terrain;
        local v542 = u533;

        if v542 then
            v542 = v542:FindFirstChild("Soul Bola");
        end;

        if v542 then
            v542 = v542:FindFirstChild("BolaKnot");
        end;

        local u543 = v542 and v542.Position or u538.CFrame * Vector3.new(0, -1.1, 0);
        local Part = Instance.new("Part");
        Part.Archivable = false;
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.16, 0.16, 0.16);
        Part.Material = Enum.Material.Neon;
        Part.Color = u320;
        Part.Transparency = 0.15;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = Folder;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;
        local u544 = {};

        for i = 1, 3 do
            local Part2 = Instance.new("Part");
            Part2.Archivable = false;
            Part2.Shape = Enum.PartType.Ball;
            Part2.Size = Vector3.new(0.26, 0.26, 0.26);
            Part2.Material = Enum.Material.Neon;
            Part2.Color = u323;
            Part2.Transparency = 0.15;
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.Parent = Folder;
            u544[i] = Part2;
            bolaCordBeam(Attachment, bolaTrail(Part2), Folder);
            local _ = i;
        end;

        local u545 = 0;
        local u546 = nil;
        u546 = RunService.Heartbeat:Connect(function(p547) -- Line: 1421
            -- upvalues: u545 (ref), GameSpeed (ref), u541 (ref), u539 (ref), u543 (copy), Part (copy), u544 (copy), u546 (ref), Folder (copy), FX (ref), burst (ref), Debris (ref), u532 (ref), u534 (ref)
            u545 = u545 + p547 * GameSpeed.Get();
            local math_clamp_ret = math.clamp(u545 / u541, 0, 1);
            local v548 = u543:Lerp(u539.Parent and u539.Position or u543, math_clamp_ret);
            local v549 = math.sin(3.141592653589793 * math_clamp_ret) * 0.8;
            local v550 = v548 + Vector3.new(0, v549, 0);
            Part.Position = v550;
            local v551 = CFrame.new(v550) * CFrame.Angles(0.3, u545 * 16 * 1.2, 0);

            for i, v in ipairs(u544) do
                v.Position = (v551 * CFrame.Angles(0, (i - 1) * 3.141592653589793 * 2 / 3, 0) * CFrame.new(0.55, 0, 0)).Position;
            end;

            if math_clamp_ret >= 1 then
                u546:Disconnect();
                Folder:Destroy();

                if u539.Parent then
                    local Position = u539.Position;
                    local v552 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit");
                    local v553;

                    if v552 then
                        v553 = v552:Clone();
                        v553.Archivable = false;
                        v553.Parent = workspace.Terrain;
                        v553.WorldPosition = Position;
                    else
                        v553 = nil;
                    end;

                    if v553 then
                        burst(v553, {
                            Burst = 1,
                            Shards = 6
                        });
                        Debris:AddItem(v553, GameSpeed.Time(1.5));
                    end;

                    local v554 = u532;
                    local v555 = u534;

                    if v554.SoulCue then
                        v554:SoulCue("SoulBolaWrap", v555, 0);
                    end;

                    local v556 = u532;
                    local v557 = u534;

                    if v556.SoulCue then
                        v556:SoulCue("ChainRattle", v557, 0);
                    end;
                end;
            end;
        end);
    end);
end;

function v7.SoulBolaEcho(u558, p559, u560) -- Line: 1448
    -- upvalues: u320 (copy), RunService (copy), GameSpeed (copy), FX (copy), burst (copy), Debris (copy)
    if p559 then
        p559 = p559:FindFirstChild("Torso") or p559:FindFirstChild("UpperTorso") or (p559:FindFirstChild("HumanoidRootPart") or p559.PrimaryPart);
    end;

    local u561;

    if u560 then
        u561 = u560:FindFirstChild("Torso") or u560:FindFirstChild("UpperTorso") or (u560:FindFirstChild("HumanoidRootPart") or u560.PrimaryPart);
    else
        u561 = u560;
    end;

    if not (p559 and u561) then
        return;
    end;

    local workspace_Terrain = workspace.Terrain;
    local Part = Instance.new("Part");
    Part.Archivable = false;
    Part.Shape = Enum.PartType.Ball;
    Part.Size = Vector3.new(0.3, 0.3, 0.3);
    Part.Material = Enum.Material.Neon;
    Part.Color = u320;
    Part.Transparency = 0.15;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = workspace_Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u320;
    PointLight.Range = 6;
    PointLight.Brightness = 1.4;
    PointLight.Parent = Part;
    local Position = p559.Position;
    local Position2 = u561.Position;
    local u562 = 0;
    local u563 = nil;
    u563 = RunService.Heartbeat:Connect(function(p564) -- Line: 1463
        -- upvalues: u562 (ref), GameSpeed (ref), Part (copy), Position (copy), u561 (copy), Position2 (copy), u563 (ref), FX (ref), burst (ref), Debris (ref), u558 (copy), u560 (copy)
        u562 = u562 + p564 * GameSpeed.Get();
        local math_clamp_ret = math.clamp(u562 / 0.24, 0, 1);
        local v565 = Position:Lerp(u561.Parent and u561.Position or Position2, math_clamp_ret);
        local v566 = math.sin(3.141592653589793 * math_clamp_ret) * -0.6;
        Part.Position = v565 + Vector3.new(0, v566, 0);

        if math_clamp_ret >= 1 then
            u563:Disconnect();
            Part:Destroy();

            if u561.Parent then
                local Position3 = u561.Position;
                local v567 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Hit");
                local v568;

                if v567 then
                    v568 = v567:Clone();
                    v568.Archivable = false;
                    v568.Parent = workspace.Terrain;
                    v568.WorldPosition = Position3;
                else
                    v568 = nil;
                end;

                if v568 then
                    burst(v568, {
                        Burst = 1,
                        Shards = 5
                    });
                    Debris:AddItem(v568, GameSpeed.Time(1.5));
                end;

                local v569 = u558;
                local v570 = u560;

                if v569.SoulCue then
                    v569:SoulCue("SoulwardenOrbImpact", v570, 0);
                end;
            end;
        end;
    end);
end;

return v7;
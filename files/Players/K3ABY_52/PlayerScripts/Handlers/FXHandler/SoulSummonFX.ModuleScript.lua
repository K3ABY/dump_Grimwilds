-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local HttpService = game:GetService("HttpService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(170, 222, 255);
local v1 = {};

local function kit() -- Line: 17
    -- upvalues: FX (copy)
    return FX.Soul:FindFirstChild("Kit");
end;

local function bodyOf(p2) -- Line: 21
    if p2 then
        p2 = p2:FindFirstChild("Torso") or p2:FindFirstChild("UpperTorso") or (p2:FindFirstChild("HumanoidRootPart") or p2.PrimaryPart);
    end;

    return p2;
end;

local function holder(p3, p4) -- Line: 25
    -- upvalues: FX (copy)
    local v5 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild(p3);

    if not v5 then
        return nil;
    end;

    local v6 = v5:Clone();
    v6.Archivable = false;
    v6.Parent = workspace.Terrain;
    v6.WorldPosition = p4;

    return v6;
end;

local function burst(p7, p8) -- Line: 37
    for i, v in pairs(p8) do
        local v9 = p7:FindFirstChild(i);

        if v9 and v > 0 then
            v9:Emit(v);
        end;
    end;
end;

local function setRates(p10, p11) -- Line: 46
    for i, v in pairs(p11) do
        local v12 = p10:FindFirstChild(i);

        if v12 then
            v12.Rate = v;
        end;
    end;
end;

local function scaleSize(p13, p14) -- Line: 55
    local v15 = {};

    for _, v in ipairs(p13.Size.Keypoints) do
        table.insert(v15, NumberSequenceKeypoint.new(v.Time, v.Value * p14, v.Envelope * p14));
    end;

    p13.Size = NumberSequence.new(v15);
end;

local function groundBelow(p16, p17) -- Line: 63
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p17;
    local v18 = workspace:Raycast(p16, Vector3.new(0, -12, 0), RaycastParams_new_ret);

    return v18 and v18.Position or p16 - Vector3.new(0, 3, 0);
end;

local function staffPoint(p19) -- Line: 71
    local v20;

    if p19 then
        v20 = p19:FindFirstChild("Head_SoulGem", true);
    else
        v20 = p19;
    end;

    if v20 and v20:IsA("BasePart") then
        return v20.Position;
    end;

    local v21;

    if p19 then
        v21 = p19:FindFirstChild("Right Arm");
    else
        v21 = p19;
    end;

    local v22 = v21 and v21.CFrame * Vector3.new(0, -1.1, 0);

    if not v22 then
        if p19 then
            v22 = p19:FindFirstChild("Torso") or p19:FindFirstChild("UpperTorso") or (p19:FindFirstChild("HumanoidRootPart") or p19.PrimaryPart);
        else
            v22 = p19;
        end;

        if v22 then
            if p19 then
                p19 = p19:FindFirstChild("Torso") or p19:FindFirstChild("UpperTorso") or (p19:FindFirstChild("HumanoidRootPart") or p19.PrimaryPart);
            end;

            v22 = p19.Position;
        end;
    end;

    return v22;
end;

local function arcPoint(p23, p24, p25, p26) -- Line: 80
    local v27 = p23:Lerp(p24, p25);
    local v28 = math.sin(3.141592653589793 * p25) * p26;

    return v27 + Vector3.new(0, v28, 0);
end;

local function tether(u29, u30, u31, u32) -- Line: 84
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Archivable = false;
    Attachment2.Parent = workspace.Terrain;
    local u33 = {};

    for _, v in ipairs({ "TetherOuter", "Tether" }) do
        local v34 = FX.Soul:FindFirstChild("Kit").Beams[v]:Clone();
        v34.Archivable = false;
        v34.Attachment0 = Attachment;
        v34.Attachment1 = Attachment2;
        v34.Parent = workspace.Terrain;
        table.insert(u33, {
            Beam = v34,
            Base = v34.Transparency.Keypoints[1].Value
        });
    end;

    local u35 = GameSpeed.Clock();
    local u36 = nil;
    u36 = RunService.Heartbeat:Connect(function() -- Line: 102
        -- upvalues: GameSpeed (ref), u35 (copy), u29 (copy), u30 (copy), Attachment (copy), Attachment2 (copy), u32 (copy), u31 (copy), u33 (copy), u36 (ref)
        local v37 = GameSpeed.Clock() - u35;
        local v38 = u29();
        local v39 = u30();

        if v38 then
            Attachment.WorldPosition = v38;
        end;

        if v39 then
            Attachment2.WorldPosition = v39;
        end;

        local v40 = math.clamp(v37 / (u32 or 0.1), 0, 1) * (1 - math.clamp((v37 - u31) / 0.2, 0, 1));

        for _, v in ipairs(u33) do
            v.Beam.Transparency = NumberSequence.new(1 - (1 - v.Base) * v40);
        end;

        if u31 + 0.2 < v37 then
            u36:Disconnect();

            for _, v in ipairs(u33) do
                v.Beam:Destroy();
            end;

            Attachment:Destroy();
            Attachment2:Destroy();
        end;
    end);
end;

local function fly(u41, u42, u43, u44, u45, u46, u47) -- Line: 126
    -- upvalues: setRates (copy), GameSpeed (copy), RunService (copy), Debris (copy)
    setRates(u41, u46);
    local u48 = GameSpeed.Clock();
    local WorldPosition = u41.WorldPosition;
    local u49 = nil;
    u49 = RunService.Heartbeat:Connect(function() -- Line: 131
        -- upvalues: GameSpeed (ref), u48 (copy), u44 (copy), u42 (copy), u43 (copy), u45 (copy), WorldPosition (ref), u41 (copy), u49 (ref), u46 (copy), setRates (ref), Debris (ref), u47 (copy)
        local v50 = (GameSpeed.Clock() - u48) / u44;
        local math_clamp_ret = math.clamp(v50, 0, 1);
        local v51 = u42();
        local v52 = u43();

        if v51 and v52 then
            local v53 = v51:Lerp(v52, math_clamp_ret);
            local v54 = math.sin(3.141592653589793 * math_clamp_ret) * u45;
            local v55 = v53 + Vector3.new(0, v54, 0);
            local v56 = v55 - WorldPosition;

            if v56.Magnitude > 0.01 then
                u41.WorldCFrame = CFrame.lookAt(v55, v55 + v56);
            else
                u41.WorldPosition = v55;
            end;

            WorldPosition = v55;
        end;

        if math_clamp_ret >= 1 then
            u49:Disconnect();
            local v57 = {};

            for i in pairs(u46) do
                v57[i] = 0;
            end;

            setRates(u41, v57);
            Debris:AddItem(u41, GameSpeed.Time(0.9));

            if u47 then
                u47(u41.WorldPosition);
            end;
        end;
    end);
end;

function v1.SoulSlashHit(u58, u59, u60) -- Line: 159
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret (copy), FX (copy), burst (copy), Debris (copy)
    if u60 then
        u60 = u60:FindFirstChild("Torso") or u60:FindFirstChild("UpperTorso") or (u60:FindFirstChild("HumanoidRootPart") or u60.PrimaryPart);
    end;

    if not u60 then
        return;
    end;

    if u58.Afterimage and u59 then
        for i = 0, 2 do
            GameSpeed.Delay(i * 0.05, function() -- Line: 166
                -- upvalues: u59 (copy), u58 (copy), Color3_fromRGB_ret (ref)
                if u59.Parent then
                    u58:Afterimage(u59, Color3_fromRGB_ret);
                end;
            end);
            local _ = i;
        end;
    end;

    local Position = u60.Position;
    local v61 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit");
    local u62;

    if v61 then
        u62 = v61:Clone();
        u62.Archivable = false;
        u62.Parent = workspace.Terrain;
        u62.WorldPosition = Position;
    else
        u62 = nil;
    end;

    if not u62 then
        return;
    end;

    burst(u62, {
        Slash = 1
    });
    GameSpeed.Delay(0.1, function() -- Line: 178
        -- upvalues: u62 (copy), u60 (copy), burst (ref)
        if u62.Parent then
            u62.WorldPosition = u60.Parent and u60.Position or u62.WorldPosition;
            burst(u62, {
                Burst = 1,
                Shards = 14,
                Smoke = 3
            });
        end;
    end);
    GameSpeed.Delay(0.15, function() -- Line: 184
        -- upvalues: u60 (copy), u62 (copy), FX (ref), burst (ref), Debris (ref), GameSpeed (ref)
        local v63 = u60.Parent and u60.Position or u62.WorldPosition;
        local v64 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Echo");
        local v65;

        if v64 then
            v65 = v64:Clone();
            v65.Archivable = false;
            v65.Parent = workspace.Terrain;
            v65.WorldPosition = v63;
        else
            v65 = nil;
        end;

        if v65 then
            burst(v65, {
                Slash = 1
            });
            Debris:AddItem(v65, GameSpeed.Time(1));
        end;
    end);
    Debris:AddItem(u62, GameSpeed.Time(2.5));
end;

local function hasEffect(p66, p67) -- Line: 194
    -- upvalues: HttpService (copy)
    if p66 then
        p66 = p66:GetAttribute("Effects");
    end;

    if type(p66) ~= "string" then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p66);

    if success then
        if type(result) == "table" then
            success = result[p67] ~= nil;
        else
            success = false;
        end;
    end;

    return success;
end;

function v1.SoulCoverOn(u68, p69, p70, p71) -- Line: 203
    -- upvalues: tether (copy), FX (copy), burst (copy), GameSpeed (copy), setRates (copy), RunService (copy), HttpService (copy), Debris (copy)
    local u72;

    if p70 then
        u72 = p70:FindFirstChild("Torso") or p70:FindFirstChild("UpperTorso") or (p70:FindFirstChild("HumanoidRootPart") or p70.PrimaryPart);
    else
        u72 = p70;
    end;

    local u73;

    if p69 then
        u73 = p69:FindFirstChild("Torso") or p69:FindFirstChild("UpperTorso") or (p69:FindFirstChild("HumanoidRootPart") or p69.PrimaryPart);
    else
        u73 = p69;
    end;

    if not (u72 and u73) then
        return;
    end;

    tether(function() -- Line: 209
        -- upvalues: u73 (copy)
        return u73.Parent and u73.Position;
    end, function() -- Line: 211
        -- upvalues: u72 (copy)
        return u72.Parent and u72.Position;
    end, 0.9);
    u68.SoulWards = u68.SoulWards or {};
    local v74 = u68.SoulWards[p70];

    if v74 then
        v74.Item:Destroy();
        u68.SoulWards[p70] = nil;
    end;

    local v75 = p70:FindFirstChild("HumanoidRootPart") or u72;
    local v76 = u72.Position + v75.CFrame.LookVector * 1.7;
    local v77 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Ward");
    local u78;

    if v77 then
        u78 = v77:Clone();
        u78.Archivable = false;
        u78.Parent = workspace.Terrain;
        u78.WorldPosition = v76;
    else
        u78 = nil;
    end;

    if u78 then
        burst(u78, {
            Open = 1,
            Sparks = 8
        });
        GameSpeed.Delay(0.55, function() -- Line: 224
            -- upvalues: u78 (copy), setRates (ref)
            if u78.Parent then
                setRates(u78, {
                    Hold = 3.4
                });
            end;
        end);
        u68.SoulWards[p70] = {
            Clock = 0,
            Item = u78,
            Root = v75,
            Body = u72
        };

        if not u68.SoulWardLoop then
            u68.SoulWardLoop = RunService.Heartbeat:Connect(function(p79) -- Line: 232
                -- upvalues: u68 (copy), GameSpeed (ref), HttpService (ref), setRates (ref), Debris (ref)
                for i, v in pairs(u68.SoulWards) do
                    v.Clock = v.Clock + p79 * GameSpeed.Get();
                    local v80 = i.Parent and v.Body.Parent and (i:GetAttribute("Health") or 1) > 0;

                    if v80 then
                        if v.Clock > 1 then
                            local v81;

                            if i then
                                v81 = i:GetAttribute("Effects");
                            else
                                v81 = i;
                            end;

                            local v82;

                            if type(v81) == "string" then
                                local v83;
                                v82, v83 = pcall(HttpService.JSONDecode, HttpService, v81);

                                if v82 then
                                    if type(v83) == "table" then
                                        v82 = v83.Covered ~= nil;
                                    else
                                        v82 = false;
                                    end;
                                end;
                            else
                                v82 = false;
                            end;

                            if v82 then
                                v.Item.WorldPosition = v.Body.Position + v.Root.CFrame.LookVector * 1.7;
                            else
                                local v84;

                                if i then
                                    v84 = i:GetAttribute("Effects");
                                else
                                    v84 = i;
                                end;

                                local v85;

                                if type(v84) == "string" then
                                    local v86;
                                    v85, v86 = pcall(HttpService.JSONDecode, HttpService, v84);

                                    if v85 then
                                        if type(v86) == "table" then
                                            v85 = v86.Shieldwall ~= nil;
                                        else
                                            v85 = false;
                                        end;
                                    end;
                                else
                                    v85 = false;
                                end;

                                if v85 then
                                    v.Item.WorldPosition = v.Body.Position + v.Root.CFrame.LookVector * 1.7;
                                else
                                    setRates(v.Item, {
                                        Hold = 0
                                    });
                                    Debris:AddItem(v.Item, GameSpeed.Time(0.7));
                                    u68.SoulWards[i] = nil;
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
                        u68.SoulWards[i] = nil;
                    end;
                end;
            end);
        end;
    end;

    if p71 then
        local Position = (p69:FindFirstChild("HumanoidRootPart") or u73).Position;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = { p69 };
        local v87 = workspace:Raycast(Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
        local v88 = (v87 and v87.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
        local v89 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Ground");
        local v90;

        if v89 then
            v90 = v89:Clone();
            v90.Archivable = false;
            v90.Parent = workspace.Terrain;
            v90.WorldPosition = v88;
        else
            v90 = nil;
        end;

        if v90 then
            burst(v90, {
                Ring = 1,
                Sparks = 18
            });
            Debris:AddItem(v90, GameSpeed.Time(2));
        end;

        local v91 = p69:FindFirstChild("Head_Glow") or p69:FindFirstChild("Head");

        if v91 then
            local Position2 = v91.Position;
            local v92 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Echo");
            local v93;

            if v92 then
                v93 = v92:Clone();
                v93.Archivable = false;
                v93.Parent = workspace.Terrain;
                v93.WorldPosition = Position2;
            else
                v93 = nil;
            end;

            if v93 then
                burst(v93, {
                    Flare = 2
                });
                Debris:AddItem(v93, GameSpeed.Time(1));
            end;
        end;
    end;
end;

function v1.SoulWardHit(p94, p95) -- Line: 265
    -- upvalues: burst (copy)
    local v96 = p94.SoulWards and p94.SoulWards[p95];

    if v96 and v96.Item.Parent then
        burst(v96.Item, {
            Ripple = 1,
            Sparks = 12
        });
    end;
end;

function v1.SoulArrow(u97, u98, u99, u100, u101, p102, p103, u104) -- Line: 272
    -- upvalues: FX (copy), staffPoint (copy), GameSpeed (copy), setRates (copy), RunService (copy), Debris (copy), scaleSize (copy), burst (copy)
    if u99 then
        u99 = u99:FindFirstChild("Torso") or u99:FindFirstChild("UpperTorso") or (u99:FindFirstChild("HumanoidRootPart") or u99.PrimaryPart);
    end;

    local v105 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Gather");

    if not (u98 and (u99 and v105)) then
        return;
    end;

    local u106 = p102 or 1;
    local u107 = p103 or 0;

    local function bow() -- Line: 280
        -- upvalues: u98 (copy), u97 (copy), staffPoint (ref)
        local v108 = u98 and u98:FindFirstChild("Soul Crossbow");
        local v109 = v108 and v108:FindFirstChild("Main") and v108.Main:FindFirstChild("BoltTip");

        if v109 then
            return v109.WorldPosition;
        end;

        return u97.BowRest and u97:BowRest(u98) or staffPoint(u98);
    end;

    local u110 = v105:Clone();
    u110.Archivable = false;
    u110.Size = Vector3.new(2.4, 2.4, 2.4);
    u110.Position = bow() or u99.Position;
    u110.Parent = workspace;
    local math_max_ret = math.max(0, u100 - 0.55);
    GameSpeed.Delay(math_max_ret, function() -- Line: 295
        -- upvalues: setRates (ref), u110 (copy)
        setRates(u110, {
            Motes = 40
        });
    end);
    local u111 = GameSpeed.Clock();
    local u112 = nil;
    u112 = RunService.Heartbeat:Connect(function() -- Line: 300
        -- upvalues: bow (copy), u110 (copy), GameSpeed (ref), u111 (copy), u100 (copy), u106 (ref), u107 (ref), u112 (ref), setRates (ref), Debris (ref)
        local v113 = bow();

        if v113 then
            u110.Position = v113;
        end;

        if GameSpeed.Clock() - u111 > u100 + (u106 - 1) * u107 then
            u112:Disconnect();
            setRates(u110, {
                Motes = 0
            });
            Debris:AddItem(u110, GameSpeed.Time(0.5));
        end;
    end);
    local u114 = u104 and 1.6 or 1;

    for i = 1, u106 do
        GameSpeed.Delay(u100 + (i - 1) * u107, function() -- Line: 313
            -- upvalues: bow (copy), u99 (copy), FX (ref), u114 (copy), scaleSize (ref), u101 (copy), u104 (copy), burst (ref), Debris (ref), GameSpeed (ref), setRates (ref), RunService (ref)
            local u115 = bow();

            if not (u115 and u99.Parent) then
                return;
            end;

            local v116 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Shot");
            local u117;

            if v116 then
                u117 = v116:Clone();
                u117.Archivable = false;
                u117.Parent = workspace.Terrain;
                u117.WorldPosition = u115;
            else
                u117 = nil;
            end;

            if not u117 then
                return;
            end;

            if u114 ~= 1 then
                for _, child in ipairs(u117:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        scaleSize(child, u114);
                    end;
                end;
            end;

            local v118 = math.random() * 0.6 - 0.3;
            local Vector3_new_ret = Vector3.new(0, v118, 0);

            local function u119() -- Line: 330
                -- upvalues: u115 (copy)
                return u115;
            end;

            local function u120() -- Line: 332
                -- upvalues: u99 (ref), Vector3_new_ret (copy)
                return u99.Parent and u99.Position + Vector3_new_ret;
            end;

            local u121 = u101;
            local u122 = {
                Head = 120,
                Core = 120,
                Shed = 30,
                Trail = u104 and 70 or 40
            };

            local function u126(p123) -- Line: 334
                -- upvalues: FX (ref), burst (ref), u104 (ref), Debris (ref), GameSpeed (ref)
                local v124 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit");
                local v125;

                if v124 then
                    v125 = v124:Clone();
                    v125.Archivable = false;
                    v125.Parent = workspace.Terrain;
                    v125.WorldPosition = p123;
                else
                    v125 = nil;
                end;

                if v125 then
                    burst(v125, {
                        Burst = 1,
                        Shards = u104 and 12 or 8,
                        Smoke = u104 and 2 or 1
                    });
                    Debris:AddItem(v125, GameSpeed.Time(2));
                end;
            end;

            setRates(u117, u122);
            local u127 = GameSpeed.Clock();
            local WorldPosition = u117.WorldPosition;
            local u128 = nil;
            local u129 = 0.6;
            u128 = RunService.Heartbeat:Connect(function() -- Line: 131
                -- upvalues: GameSpeed (ref), u127 (copy), u121 (copy), u119 (copy), u120 (copy), u129 (copy), WorldPosition (ref), u117 (copy), u128 (ref), u122 (copy), setRates (ref), Debris (ref), u126 (copy)
                local v130 = (GameSpeed.Clock() - u127) / u121;
                local math_clamp_ret = math.clamp(v130, 0, 1);
                local v131 = u119();
                local v132 = u120();

                if v131 and v132 then
                    local v133 = v131:Lerp(v132, math_clamp_ret);
                    local v134 = math.sin(3.141592653589793 * math_clamp_ret) * u129;
                    local v135 = v133 + Vector3.new(0, v134, 0);
                    local v136 = v135 - WorldPosition;

                    if v136.Magnitude > 0.01 then
                        u117.WorldCFrame = CFrame.lookAt(v135, v135 + v136);
                    else
                        u117.WorldPosition = v135;
                    end;

                    WorldPosition = v135;
                end;

                if math_clamp_ret >= 1 then
                    u128:Disconnect();
                    local v137 = {};

                    for i2 in pairs(u122) do
                        v137[i2] = 0;
                    end;

                    setRates(u117, v137);
                    Debris:AddItem(u117, GameSpeed.Time(0.9));

                    if u126 then
                        u126(u117.WorldPosition);
                    end;
                end;
            end);
        end);
        local _ = i;
    end;
end;

function v1.SoulCrack(p138, p139) -- Line: 345
    -- upvalues: FX (copy), scaleSize (copy), burst (copy), Debris (copy), GameSpeed (copy)
    if p139 then
        p139 = p139:FindFirstChild("Torso") or p139:FindFirstChild("UpperTorso") or (p139:FindFirstChild("HumanoidRootPart") or p139.PrimaryPart);
    end;

    if not p139 then
        return;
    end;

    local Position = p139.Position;
    local v140 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Bolt");
    local v141;

    if v140 then
        v141 = v140:Clone();
        v141.Archivable = false;
        v141.Parent = workspace.Terrain;
        v141.WorldPosition = Position;
    else
        v141 = nil;
    end;

    if v141 then
        scaleSize(v141.Shock, 0.6);
        burst(v141, {
            Shock = 1,
            Shards = 10
        });
        Debris:AddItem(v141, GameSpeed.Time(1.2));
    end;
end;

function v1.SoulBolt(u142, u143, u144, u145, u146) -- Line: 359
    -- upvalues: staffPoint (copy), FX (copy), setRates (copy), GameSpeed (copy), RunService (copy), Debris (copy), scaleSize (copy), burst (copy)
    if u144 then
        u144 = u144:FindFirstChild("Torso") or u144:FindFirstChild("UpperTorso") or (u144:FindFirstChild("HumanoidRootPart") or u144.PrimaryPart);
    end;

    if not (u143 and u144) then
        return;
    end;

    local v147 = staffPoint(u143) or u144.Position;
    local v148 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Charge");
    local u149;

    if v148 then
        u149 = v148:Clone();
        u149.Archivable = false;
        u149.Parent = workspace.Terrain;
        u149.WorldPosition = v147;
    else
        u149 = nil;
    end;

    if not u149 then
        return;
    end;

    setRates(u149, {
        Tongues = 26,
        Glow = 20,
        Core = 25
    });
    local Gather = FX.Soul:FindFirstChild("Kit"):FindFirstChild("Gather");

    if Gather then
        Gather = Gather:Clone();
    end;

    if Gather then
        Gather.Archivable = false;
        Gather.Size = Vector3.new(3, 3, 3);
        Gather.Position = u149.WorldPosition;
        Gather.Parent = workspace;
        setRates(Gather, {
            Motes = 45
        });
    end;

    local u150 = GameSpeed.Clock();
    local u151 = nil;
    u151 = RunService.Heartbeat:Connect(function() -- Line: 380
        -- upvalues: staffPoint (ref), u143 (copy), u149 (copy), Gather (copy), GameSpeed (ref), u150 (copy), u145 (copy), u151 (ref), setRates (ref), Debris (ref)
        local v152 = staffPoint(u143);

        if v152 then
            u149.WorldPosition = v152;

            if Gather then
                Gather.Position = v152;
            end;
        end;

        if u145 <= GameSpeed.Clock() - u150 then
            u151:Disconnect();
            setRates(u149, {
                Tongues = 0,
                Glow = 0,
                Core = 0
            });
            Debris:AddItem(u149, GameSpeed.Time(0.6));

            if Gather then
                setRates(Gather, {
                    Motes = 0
                });
                Debris:AddItem(Gather, GameSpeed.Time(0.5));
            end;
        end;
    end);
    GameSpeed.Delay(u145, function() -- Line: 398
        -- upvalues: staffPoint (ref), u143 (copy), u144 (copy), FX (ref), scaleSize (ref), burst (ref), Debris (ref), GameSpeed (ref), u146 (copy), setRates (ref), u142 (copy), RunService (ref)
        local u153 = staffPoint(u143);

        if not (u153 and u144.Parent) then
            return;
        end;

        local v154 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Bolt");
        local v155;

        if v154 then
            v155 = v154:Clone();
            v155.Archivable = false;
            v155.Parent = workspace.Terrain;
            v155.WorldPosition = u153;
        else
            v155 = nil;
        end;

        if v155 then
            scaleSize(v155.Flash, 0.45);
            burst(v155, {
                Flash = 1,
                Shed = 8
            });
            Debris:AddItem(v155, GameSpeed.Time(1));
        end;

        local v156 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Bolt");
        local u157;

        if v156 then
            u157 = v156:Clone();
            u157.Archivable = false;
            u157.Parent = workspace.Terrain;
            u157.WorldPosition = u153;
        else
            u157 = nil;
        end;

        if not u157 then
            return;
        end;

        local function u158() -- Line: 413
            -- upvalues: u153 (copy)
            return u153;
        end;

        local function u159() -- Line: 415
            -- upvalues: u144 (ref)
            return u144.Parent and u144.Position;
        end;

        local u160 = u146;
        local u161 = {
            Comet = 60,
            Head = 60,
            Trail = 40,
            Shed = 30
        };

        local function u165(p162) -- Line: 417
            -- upvalues: FX (ref), burst (ref), setRates (ref), GameSpeed (ref), Debris (ref), u142 (ref)
            local v163 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Bolt");
            local u164;

            if v163 then
                u164 = v163:Clone();
                u164.Archivable = false;
                u164.Parent = workspace.Terrain;
                u164.WorldPosition = p162;
            else
                u164 = nil;
            end;

            if not u164 then
                return;
            end;

            burst(u164, {
                Flash = 1,
                Shock = 1,
                Blast = 1,
                Burst = 1,
                Shards = 26,
                Smoke = 6
            });
            setRates(u164, {
                Burn = 18
            });
            GameSpeed.Delay(0.8, function() -- Line: 424
                -- upvalues: setRates (ref), u164 (copy)
                setRates(u164, {
                    Burn = 0
                });
            end);
            Debris:AddItem(u164, GameSpeed.Time(2.4));

            if u142.CameraShake then
                u142:CameraShake(0.25, 0.25);
            end;
        end;

        setRates(u157, u161);
        local u166 = GameSpeed.Clock();
        local WorldPosition = u157.WorldPosition;
        local u167 = nil;
        local u168 = 1.6;
        u167 = RunService.Heartbeat:Connect(function() -- Line: 131
            -- upvalues: GameSpeed (ref), u166 (copy), u160 (copy), u158 (copy), u159 (copy), u168 (copy), WorldPosition (ref), u157 (copy), u167 (ref), u161 (copy), setRates (ref), Debris (ref), u165 (copy)
            local v169 = (GameSpeed.Clock() - u166) / u160;
            local math_clamp_ret = math.clamp(v169, 0, 1);
            local v170 = u158();
            local v171 = u159();

            if v170 and v171 then
                local v172 = v170:Lerp(v171, math_clamp_ret);
                local v173 = math.sin(3.141592653589793 * math_clamp_ret) * u168;
                local v174 = v172 + Vector3.new(0, v173, 0);
                local v175 = v174 - WorldPosition;

                if v175.Magnitude > 0.01 then
                    u157.WorldCFrame = CFrame.lookAt(v174, v174 + v175);
                else
                    u157.WorldPosition = v174;
                end;

                WorldPosition = v174;
            end;

            if math_clamp_ret >= 1 then
                u167:Disconnect();
                local v176 = {};

                for i in pairs(u161) do
                    v176[i] = 0;
                end;

                setRates(u157, v176);
                Debris:AddItem(u157, GameSpeed.Time(0.9));

                if u165 then
                    u165(u157.WorldPosition);
                end;
            end;
        end);
    end);
end;

function v1.SoulSiphon(p177, u178, u179, p180, u181) -- Line: 435
    -- upvalues: staffPoint (copy), FX (copy), setRates (copy), GameSpeed (copy), Debris (copy), tether (copy), RunService (copy)
    if u179 then
        u179 = u179:FindFirstChild("Torso") or u179:FindFirstChild("UpperTorso") or (u179:FindFirstChild("HumanoidRootPart") or u179.PrimaryPart);
    end;

    if not (u178 and u179) then
        return;
    end;

    local v182 = staffPoint(u178) or u179.Position;
    local v183 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Charge");
    local u184;

    if v183 then
        u184 = v183:Clone();
        u184.Archivable = false;
        u184.Parent = workspace.Terrain;
        u184.WorldPosition = v182;
    else
        u184 = nil;
    end;

    if u184 then
        setRates(u184, {
            Glow = 20,
            Core = 18
        });
        GameSpeed.Delay(p180, function() -- Line: 443
            -- upvalues: setRates (ref), u184 (copy), Debris (ref), GameSpeed (ref)
            setRates(u184, {
                Glow = 0,
                Core = 0
            });
            Debris:AddItem(u184, GameSpeed.Time(0.6));
        end);
    end;

    GameSpeed.Delay(p180, function() -- Line: 448
        -- upvalues: u179 (copy), u181 (copy), tether (ref), staffPoint (ref), u178 (copy), FX (ref), GameSpeed (ref), setRates (ref), RunService (ref), Debris (ref)
        if not u179.Parent then
            return;
        end;

        local u185 = u181 + 1.1;
        tether(function() -- Line: 453
            -- upvalues: staffPoint (ref), u178 (ref)
            return staffPoint(u178);
        end, function() -- Line: 455
            -- upvalues: u179 (ref)
            return u179.Parent and u179.Position;
        end, u185, u181);
        local Position = u179.Position;
        local v186 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Drain");
        local u187;

        if v186 then
            u187 = v186:Clone();
            u187.Archivable = false;
            u187.Parent = workspace.Terrain;
            u187.WorldPosition = Position;
        else
            u187 = nil;
        end;

        if not u187 then
            return;
        end;

        local Motes = u187.Motes;
        Motes.EmissionDirection = Enum.NormalId.Front;
        Motes.SpreadAngle = Vector2.new(8, 8);
        Motes.Lifetime = NumberRange.new(0.6);
        Motes.Drag = 0;
        Motes.Brightness = 2;
        GameSpeed.Delay(u181, function() -- Line: 468
            -- upvalues: setRates (ref), u187 (copy)
            setRates(u187, {
                Motes = 24
            });
        end);
        local u188 = GameSpeed.Clock();
        local u189 = nil;
        u189 = RunService.Heartbeat:Connect(function() -- Line: 473
            -- upvalues: staffPoint (ref), u178 (ref), u179 (ref), u187 (copy), Motes (copy), GameSpeed (ref), u188 (copy), u185 (copy), u189 (ref), setRates (ref), Debris (ref)
            local v190 = staffPoint(u178);

            if u179.Parent and v190 then
                u187.WorldCFrame = CFrame.lookAt(u179.Position, v190);
                local v191 = (v190 - u179.Position).Magnitude / 0.6;
                Motes.Speed = NumberRange.new(v191, v191);
            end;

            if u185 < GameSpeed.Clock() - u188 then
                u189:Disconnect();
                setRates(u187, {
                    Motes = 0
                });
                Debris:AddItem(u187, GameSpeed.Time(0.8));
            end;
        end);
    end);
end;

function v1.SoulSiphonHeal(p192, u193, u194) -- Line: 489
    -- upvalues: tether (copy), staffPoint (copy), GameSpeed (copy), FX (copy), burst (copy), Debris (copy)
    if u194 then
        u194 = u194:FindFirstChild("Torso") or u194:FindFirstChild("UpperTorso") or (u194:FindFirstChild("HumanoidRootPart") or u194.PrimaryPart);
    end;

    if not (u193 and u194) then
        return;
    end;

    tether(function() -- Line: 494
        -- upvalues: staffPoint (ref), u193 (copy)
        return staffPoint(u193);
    end, function() -- Line: 496
        -- upvalues: u194 (copy)
        return u194.Parent and u194.Position;
    end, 0.7);
    GameSpeed.Delay(0.15, function() -- Line: 499
        -- upvalues: u194 (copy), FX (ref), burst (ref), Debris (ref), GameSpeed (ref)
        local Position = u194.Position;
        local v195 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Body");
        local v196;

        if v195 then
            v196 = v195:Clone();
            v196.Archivable = false;
            v196.Parent = workspace.Terrain;
            v196.WorldPosition = Position;
        else
            v196 = nil;
        end;

        if v196 then
            burst(v196, {
                Flare = 1,
                Sparks = 12
            });
            Debris:AddItem(v196, GameSpeed.Time(1.5));
        end;
    end);
end;

local Color3_fromRGB_ret2 = Color3.fromRGB(150, 168, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(170, 222, 255);

local function cue(p197, p198, p199, p200) -- Line: 511
    if p197.SoulCue then
        p197:SoulCue(p198, p199, p200 or 0);
    end;
end;

function v1.SoulBash(p201, p202, p203) -- Line: 517
    -- upvalues: FX (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local v204;

    if p203 then
        v204 = p203:FindFirstChild("Torso") or p203:FindFirstChild("UpperTorso") or (p203:FindFirstChild("HumanoidRootPart") or p203.PrimaryPart);
    else
        v204 = p203;
    end;

    if not v204 then
        return;
    end;

    if p201.SoulCue then
        p201:SoulCue("SoulwardenShield", p203, 0);
    end;

    if p201.SoulCue then
        p201:SoulCue("BluntThud", p203, 0);
    end;

    local Position = v204.Position;
    local v205 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit");
    local v206;

    if v205 then
        v206 = v205:Clone();
        v206.Archivable = false;
        v206.Parent = workspace.Terrain;
        v206.WorldPosition = Position;
    else
        v206 = nil;
    end;

    if v206 then
        burst(v206, {
            Burst = 1,
            Shards = 18,
            Smoke = 4
        });
        Debris:AddItem(v206, GameSpeed.Time(2.5));
    end;

    local Position2 = v204.Position;
    local v207 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Bolt");
    local v208;

    if v207 then
        v208 = v207:Clone();
        v208.Archivable = false;
        v208.Parent = workspace.Terrain;
        v208.WorldPosition = Position2;
    else
        v208 = nil;
    end;

    if v208 then
        burst(v208, {
            Shock = 1,
            Flash = 1,
            Shards = 8
        });
        Debris:AddItem(v208, GameSpeed.Time(1.5));
    end;

    local Position3 = v204.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p203 };
    local v209 = workspace:Raycast(Position3, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v210 = (v209 and v209.Position or Position3 - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
    local v211 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Ground");
    local v212;

    if v211 then
        v212 = v211:Clone();
        v212.Archivable = false;
        v212.Parent = workspace.Terrain;
        v212.WorldPosition = v210;
    else
        v212 = nil;
    end;

    if v212 then
        burst(v212, {
            Ring = 1,
            Sparks = 10
        });
        Debris:AddItem(v212, GameSpeed.Time(2));
    end;
end;

function v1.SoulStab(p213, p214, u215, u216) -- Line: 541
    -- upvalues: FX (copy), burst (copy), Debris (copy), GameSpeed (copy)
    if u215 then
        u215 = u215:FindFirstChild("Torso") or u215:FindFirstChild("UpperTorso") or (u215:FindFirstChild("HumanoidRootPart") or u215.PrimaryPart);
    end;

    if not u215 then
        return;
    end;

    local Position = u215.Position;
    local v217 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit");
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
            Slash = 1,
            Burst = 1,
            Shards = 16,
            Smoke = 3
        });
        Debris:AddItem(v218, GameSpeed.Time(2.5));
    end;

    local Position2 = u215.Position;
    local v219 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Echo");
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
            Flare = 1,
            Slash = 1
        });
        Debris:AddItem(v220, GameSpeed.Time(1));
    end;

    if (u216 or 0) > 0 then
        GameSpeed.Delay(0.2, function() -- Line: 557
            -- upvalues: u215 (copy), FX (ref), burst (ref), u216 (copy), Debris (ref), GameSpeed (ref)
            local Parent = u215.Parent;

            if Parent then
                local Position3 = u215.Position;
                local v221 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Body");

                if v221 then
                    Parent = v221:Clone();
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
                    Unravel = 10 * u216
                });
                Debris:AddItem(Parent, GameSpeed.Time(2));
            end;
        end);
    end;
end;

function v1.SoulWallProjection(u222, u223) -- Line: 573
    -- upvalues: Color3_fromRGB_ret (copy), FX (copy), burst (copy), Debris (copy), GameSpeed (copy), RunService (copy)
    local v224;

    if u223 then
        v224 = u223:FindFirstChild("HumanoidRootPart");
    else
        v224 = u223;
    end;

    local SoulGear = game.ReplicatedStorage.Storage:FindFirstChild("SoulGear");

    if SoulGear then
        SoulGear = SoulGear:FindFirstChild("Soul Tower Shield");
    end;

    if not (v224 and SoulGear) then
        return;
    end;

    u222.SoulWalls = u222.SoulWalls or {};
    local v225 = u222.SoulWalls[u223];

    if v225 then
        v225.Stop();
    end;

    local u226 = SoulGear:Clone();
    u226.Name = "SoulWallProjection";
    u226:ScaleTo(3.6);
    local u227 = {};

    for _, descendant in u226:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.CastShadow = false;

            if descendant.Transparency < 1 then
                local v228 = {
                    Part = descendant,
                    Goal = math.max(descendant.Transparency, 0.45)
                };
                table.insert(u227, v228);
                descendant.Transparency = 1;
            end;
        end;

        local v229 = descendant:IsA("JointInstance") and descendant;

        if v229 then
            v229:Destroy();
        end;
    end;

    local v230 = v224.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v231 = v230.Magnitude > 0.01 and v230.Unit or Vector3.new(0, 0, -1);
    local _, v232 = u226:GetBoundingBox();
    local Position = v224.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u223 };
    local v233 = workspace:Raycast(Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v234 = v233 and v233.Position or Position - Vector3.new(0, 3, 0);
    local v235 = v234 + v231 * 4.5 + Vector3.new(0, v232.Y * 0.5 - 0.4, 0);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v236;

    if workspace_CurrentCamera then
        local v237 = (workspace_CurrentCamera.CFrame.Position - v235) * Vector3.new(1, 0, 1);

        if v237.Magnitude > 0.01 then
            local Y = v231:Cross(v237.Unit).Y;

            if math.abs(Y) > 0.05 then
                v236 = CFrame.Angles(0, math.sign(Y) * 0.6108652381980153, 0) * v231;
            else
                v236 = v231;
            end;
        else
            v236 = v231;
        end;
    else
        v236 = v231;
    end;

    local u238 = CFrame.lookAt(v235, v235 - v236) * CFrame.Angles(-0.24434609527920614, 0, 0);
    u226:PivotTo(u238);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 14;
    PointLight.Brightness = 0;
    local v239 = u226:FindFirstChild("Main") or u227[1] and u227[1].Part;
    PointLight.Parent = v239;
    u226.Parent = workspace;
    local v240 = v234 + v231 * 4.5 + Vector3.new(0, 0.05, 0);
    local v241 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Ground");
    local v242;

    if v241 then
        v242 = v241:Clone();
        v242.Archivable = false;
        v242.Parent = workspace.Terrain;
        v242.WorldPosition = v240;
    else
        v242 = nil;
    end;

    if v242 then
        burst(v242, {
            Ring = 2,
            Column = 1,
            Sparks = 30
        });
        Debris:AddItem(v242, GameSpeed.Time(2.5));
    end;

    if u222.SoulCue then
        u222:SoulCue("SoulwardenShield", u223, 0);
    end;

    local u243 = 0;
    local u244 = nil;
    local u245 = nil;
    local u246 = {
        Stop = function() -- Line: 641, Name: Stop
            -- upvalues: u244 (ref), u243 (ref)
            if not u244 then
                u244 = u243;
            end;
        end
    };
    u222.SoulWalls[u223] = u246;
    u245 = RunService.Heartbeat:Connect(function(p247) -- Line: 647
        -- upvalues: u243 (ref), GameSpeed (ref), u244 (ref), u223 (copy), u227 (copy), PointLight (copy), u226 (copy), u238 (copy), u245 (ref), u222 (copy), u246 (copy)
        u243 = u243 + p247 * GameSpeed.Get();

        if not (u244 or u223.Parent and u223:GetAttribute("SoulWall")) and u243 > 1 then
            u244 = u243;
        end;

        local math_clamp_ret = math.clamp(u243 / 0.45, 0, 1);
        local v248 = u244 and math.clamp(1 - (u243 - u244) / 0.45, 0, 1) or 1;
        local v249 = math_clamp_ret * v248;
        local v250 = math.sin(u243 * 2.4) * 0.06;

        for _, v in u227 do
            v.Part.Transparency = 1 - (1 - v.Goal) * v249 * (1 - v250);
        end;

        PointLight.Brightness = 1.6 * v249;
        local v251 = (1 - (1 - math_clamp_ret) ^ 3) * 0.5 - 0.5 + math.sin(u243 * 1.6) * 0.08;
        u226:PivotTo(u238 + Vector3.new(0, v251, 0));

        if u244 and v248 <= 0 then
            u245:Disconnect();
            u226:Destroy();

            if u222.SoulWalls[u223] == u246 then
                u222.SoulWalls[u223] = nil;
            end;
        end;
    end);
end;

function v1.SoulShieldwall(p252, p253, p254) -- Line: 672
    -- upvalues: FX (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local v255;

    if p253 then
        v255 = p253:FindFirstChild("Torso") or p253:FindFirstChild("UpperTorso") or (p253:FindFirstChild("HumanoidRootPart") or p253.PrimaryPart);
    else
        v255 = p253;
    end;

    if not v255 then
        return;
    end;

    p252:SoulWallProjection(p253);

    if p252.SoulCue then
        p252:SoulCue("SoulwardenShield", p253, 0);
    end;

    local Position = v255.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p253 };
    local v256 = workspace:Raycast(Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v257 = (v256 and v256.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
    local v258 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Ground");
    local v259;

    if v258 then
        v259 = v258:Clone();
        v259.Archivable = false;
        v259.Parent = workspace.Terrain;
        v259.WorldPosition = v257;
    else
        v259 = nil;
    end;

    if v259 then
        burst(v259, {
            Ring = 2,
            Column = 1,
            Sparks = 24
        });
        Debris:AddItem(v259, GameSpeed.Time(2.5));
    end;
end;

function v1.SoulBarrierHit(p260, p261, p262, p263) -- Line: 687
    -- upvalues: FX (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local v264;

    if p262 then
        v264 = p262:FindFirstChild("Torso") or p262:FindFirstChild("UpperTorso") or (p262:FindFirstChild("HumanoidRootPart") or p262.PrimaryPart);
    else
        v264 = p262;
    end;

    if p261 then
        p261 = p261:FindFirstChild("Torso") or p261:FindFirstChild("UpperTorso") or (p261:FindFirstChild("HumanoidRootPart") or p261.PrimaryPart);
    end;

    if v264 then
        local v265 = p262:FindFirstChild("HumanoidRootPart") or v264;
        local v266 = v264.Position + v265.CFrame.LookVector * 1.7;
        local v267 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Ward");
        local v268;

        if v267 then
            v268 = v267:Clone();
            v268.Archivable = false;
            v268.Parent = workspace.Terrain;
            v268.WorldPosition = v266;
        else
            v268 = nil;
        end;

        if v268 then
            burst(v268, {
                Ripple = 1,
                Sparks = p263 and 20 or 8
            });
            Debris:AddItem(v268, GameSpeed.Time(1.2));
        end;
    end;

    if p261 and p263 then
        local Position = p261.Position;
        local v269 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Body");
        local v270;

        if v269 then
            v270 = v269:Clone();
            v270.Archivable = false;
            v270.Parent = workspace.Terrain;
            v270.WorldPosition = Position;
        else
            v270 = nil;
        end;

        if v270 then
            burst(v270, {
                Unravel = 24,
                Sparks = 16,
                Flare = 1
            });
            Debris:AddItem(v270, GameSpeed.Time(2));
        end;
    end;
end;

local function smokeAt(p271) -- Line: 707
    -- upvalues: FX (copy), Color3_fromRGB_ret2 (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local ThousandCuts = FX.Skills:FindFirstChild("ThousandCuts");

    if ThousandCuts then
        ThousandCuts = ThousandCuts:FindFirstChild("Vanish");
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.WorldPosition = p271;
    Attachment.Parent = workspace.Terrain;

    for _, v in ipairs(ThousandCuts and ThousandCuts:GetChildren() or {}) do
        if v:IsA("ParticleEmitter") then
            local v272 = v:Clone();
            v272.Color = ColorSequence.new(Color3_fromRGB_ret2);
            v272.Parent = Attachment;
            v272:Emit(v.Name == "Smoke" and 18 or (v.Name == "Puffs" and 12 or 6));
        end;
    end;

    local v273 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit");
    local v274;

    if v273 then
        v274 = v273:Clone();
        v274.Archivable = false;
        v274.Parent = workspace.Terrain;
        v274.WorldPosition = p271;
    else
        v274 = nil;
    end;

    if v274 then
        burst(v274, {
            Smoke = 8,
            Shards = 6
        });
        Debris:AddItem(v274, GameSpeed.Time(3));
    end;

    Debris:AddItem(Attachment, GameSpeed.Time(4));
end;

function v1.SoulSmokeBomb(u275, u276, u277, u278, p279, p280) -- Line: 730
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret3 (copy), FX (copy), RunService (copy), Debris (copy), smokeAt (copy)
    if u276 then
        u276 = u276:FindFirstChild("Right Arm");
    end;

    local v281;

    if u277 then
        v281 = u277:FindFirstChild("Torso") or u277:FindFirstChild("UpperTorso") or (u277:FindFirstChild("HumanoidRootPart") or u277.PrimaryPart);
    else
        v281 = u277;
    end;

    if not (u276 and v281) then
        return;
    end;

    local v282 = Vector3.new(0, 0, 0);
    local v283 = 0;
    local u284 = p279 or 1.62;
    local u285 = p280 or 2;

    for _, v in ipairs(u278 or {}) do
        local v286;

        if v then
            v286 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
        else
            v286 = v;
        end;

        if v286 then
            v282 = v282 + v286.Position;
            v283 = v283 + 1;
        end;
    end;

    local u287 = v283 > 0 and v282 / v283 or v281.Position;
    GameSpeed.Delay(u284, function() -- Line: 747
        -- upvalues: u276 (copy), u287 (copy), u278 (copy), Color3_fromRGB_ret3 (ref), FX (ref), u285 (ref), u284 (ref), RunService (ref), GameSpeed (ref), Debris (ref), u275 (copy), u277 (copy), smokeAt (ref)
        if not u276.Parent then
            return;
        end;

        local u288 = u276.CFrame * Vector3.new(0, -1.1, 0);
        local v289 = u287;
        local v290 = u278 or {};
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v290;
        local v291 = workspace:Raycast(v289, Vector3.new(0, -12, 0), RaycastParams_new_ret);
        local u292 = (v291 and v291.Position or v289 - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.4, 0);
        local Part = Instance.new("Part");
        Part.Archivable = false;
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.6, 0.6, 0.6);
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret3;
        Part.Transparency = 0.25;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Position = u288;
        Part.Parent = workspace;
        local v293 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Comet");
        local u294;

        if v293 then
            u294 = v293:Clone();
            u294.Archivable = false;
            u294.Parent = workspace.Terrain;
            u294.WorldPosition = u288;
        else
            u294 = nil;
        end;

        for _, v in ipairs(u294 and (u294:GetChildren() or {}) or {}) do
            if v:IsA("ParticleEmitter") then
                v.Enabled = true;
            end;
        end;

        local math_max_ret = math.max(0.1, u285 - u284);
        local u295 = 0;
        local u296 = nil;
        u296 = RunService.Heartbeat:Connect(function(p297) -- Line: 776
            -- upvalues: u295 (ref), GameSpeed (ref), math_max_ret (copy), u288 (copy), u292 (copy), Part (copy), u294 (copy), u296 (ref), Debris (ref), u275 (ref), u277 (ref), smokeAt (ref), u278 (ref)
            u295 = u295 + p297 * GameSpeed.Get();
            local math_clamp_ret = math.clamp(u295 / math_max_ret, 0, 1);
            local v298 = u288:Lerp(u292, math_clamp_ret);
            local v299 = math.sin(3.141592653589793 * math_clamp_ret) * 3.5;
            local v300 = v298 + Vector3.new(0, v299, 0);
            Part.Position = v300;

            if u294 then
                u294.WorldPosition = v300;
            end;

            if math_clamp_ret >= 1 then
                u296:Disconnect();
                Part:Destroy();

                if u294 then
                    Debris:AddItem(u294, GameSpeed.Time(0.6));
                end;

                local v301 = u275;
                local v302 = u277;

                if v301.SoulCue then
                    v301:SoulCue("SoulwardenEchoFade", v302, 0);
                end;

                local v303 = u275;
                local v304 = u277;

                if v303.SoulCue then
                    v303:SoulCue("BluntThud", v304, 0);
                end;

                smokeAt(u292);

                for _, v in ipairs(u278 or {}) do
                    local v305;

                    if v then
                        v305 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso") or (v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart);
                    else
                        v305 = v;
                    end;

                    if v305 then
                        smokeAt(v305.Position);
                    end;
                end;
            end;
        end);
    end);
end;

local Color3_fromRGB_ret4 = Color3.fromRGB(110, 170, 245);
local Color3_fromRGB_ret5 = Color3.fromRGB(80, 140, 225);
local u306 = nil;
local u307 = setmetatable({}, {
    __mode = "k"
});

local function chain3dTemplate() -- Line: 818
    -- upvalues: FX (copy)
    local v308 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v308 then
        v308 = v308:FindFirstChild("ChainSegment");
    end;

    return v308;
end;

local function chain3dBoneList(p309) -- Line: 823
    local Link01 = p309:FindFirstChild("Link01");
    local v310 = {};

    while Link01 do
        table.insert(v310, Link01);
        Link01 = Link01:FindFirstChildOfClass("Bone");
    end;

    return v310;
end;

local function chain3dRestOf() -- Line: 833
    -- upvalues: u306 (ref), FX (copy), chain3dBoneList (copy)
    if u306 then
        return u306;
    end;

    local v311 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v311 then
        v311 = v311:FindFirstChild("ChainSegment");
    end;

    if not v311 then
        return nil;
    end;

    local v312 = chain3dBoneList(v311);

    if #v312 < 2 then
        return nil;
    end;

    local WorldPosition = v312[1].WorldPosition;
    local Unit = (v312[#v312].WorldPosition - WorldPosition).Unit;
    local v313 = Unit:Cross(Vector3.new(0, 1, 0));

    if v313.Magnitude < 0.01 then
        v313 = Unit:Cross(Vector3.new(1, 0, 0));
    end;

    local Unit2 = v313.Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(WorldPosition, Unit2, Unit);
    local v314 = {
        Span = (v312[#v312].WorldPosition - WorldPosition).Magnitude,
        Part = CFrame_fromMatrix_ret:ToObjectSpace(v311.CFrame),
        Bones = {},
        Alpha = v311.Transparency
    };

    for i, v in ipairs(v312) do
        v314.Bones[i] = {
            Along = (v.WorldPosition - WorldPosition):Dot(Unit),
            Offset = CFrame.fromMatrix(v.WorldPosition, Unit2, Unit):ToObjectSpace(v.WorldCFrame)
        };
    end;

    v314.Span = math.max(v314.Span, v314.Bones[#v314.Bones].Along);
    u306 = v314;

    return v314;
end;

local function chain3dSegments(p315, p316) -- Line: 862
    -- upvalues: FX (copy), chain3dRestOf (copy), u307 (copy), chain3dBoneList (copy)
    local v317 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Chain3D");

    if v317 then
        v317 = v317:FindFirstChild("ChainSegment");
    end;

    local v318 = {};

    if not (v317 and chain3dRestOf()) then
        return v318;
    end;

    for i = 1, p315 do
        local v319 = v317:Clone();
        v319.Archivable = false;
        v319.Anchored = true;
        v319.CanCollide = false;
        v319.CanQuery = false;
        v319.CanTouch = false;
        v319.CastShadow = false;
        v319.Transparency = 1;
        v319.Parent = p316;
        u307[v319] = chain3dBoneList(v319);
        table.insert(v318, v319);
        local _ = i;
    end;

    return v318;
end;

local function chain3dCount(p320) -- Line: 884
    -- upvalues: chain3dRestOf (copy)
    local v321 = chain3dRestOf();
    local v322;

    if v321 then
        local math_floor_ret = math.floor(p320 / v321.Span + 0.5);
        v322 = math.clamp(math_floor_ret, 1, 10) or 0;
    else
        v322 = 0;
    end;

    return v322;
end;

local function chain3dLay(p323, p324, p325, p326) -- Line: 889
    -- upvalues: chain3dRestOf (copy), u307 (copy)
    local v327 = chain3dRestOf();

    if not v327 or #p323 == 0 then
        return;
    end;

    local u328 = { p324(0) };
    local u329 = { 0 };

    for i = 1, 16 do
        u328[i + 1] = p324(i / 16);
        u329[i + 1] = u329[i] + (u328[i + 1] - u328[i]).Magnitude;
        local _ = i;
    end;

    local u330 = u329[#u329];

    if u330 < 0.05 or p325 <= 0 then
        for _, v in ipairs(p323) do
            v.Transparency = 1;
        end;

        return;
    end;

    local v331 = u330 * (1 - math.clamp(p325, 0, 1));
    local v332 = u330 / #p323;
    local v333 = v332 / v327.Span;
    local v334 = v327.Alpha + (1 - v327.Alpha) * math.clamp(p326 or 0, 0, 1);

    local function frameAt(p335) -- Line: 906
        -- upvalues: u330 (copy), u329 (copy), u328 (copy)
        local math_clamp_ret = math.clamp(p335, 0, u330);
        local v336 = 1;

        while v336 < 16 and u329[v336 + 1] < math_clamp_ret do
            v336 = v336 + 1;
        end;

        local v337 = u329[v336 + 1] - u329[v336];
        local v338 = v337 > 0 and ((math_clamp_ret - u329[v336]) / v337 or 0) or 0;
        local v339 = u328[v336 + 1] - u328[v336];
        local v340 = v339.Magnitude > 0.001 and v339.Unit or Vector3.new(0, 1, 0);
        local v341 = v340:Cross(Vector3.new(0, 1, 0));

        if v341.Magnitude < 0.01 then
            v341 = v340:Cross(Vector3.new(1, 0, 0));
        end;

        return CFrame.fromMatrix(u328[v336]:Lerp(u328[v336 + 1], v338), v341.Unit, v340);
    end;

    for i, v in ipairs(p323) do
        local v342 = (i - 1) * v332 - v331;

        if v342 + v332 <= 0.02 then
            v.Transparency = 1;
        else
            v.Transparency = v334;
            v.CFrame = frameAt(v342) * v327.Part;

            for i2, v2 in ipairs(u307[v] or {}) do
                local v343 = v327.Bones[i2];

                if v343 then
                    v2.WorldCFrame = frameAt(v342 + v343.Along * v333) * v343.Offset;
                end;
            end;
        end;
    end;
end;

local function bolaPart(p344, p345, p346) -- Line: 943
    local Part = Instance.new("Part");
    Part.Archivable = false;
    Part.Shape = Enum.PartType.Ball;
    Part.Size = Vector3.new(1, 1, 1) * p344;
    Part.Material = Enum.Material.Neon;
    Part.Color = p345;
    Part.Transparency = 0.15;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = p346;

    return Part;
end;

local function bolaTrail(p347) -- Line: 960
    -- upvalues: Color3_fromRGB_ret4 (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, p347.Size.Y * 0.35, 0);
    Attachment.Parent = p347;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -p347.Size.Y * 0.35, 0);
    Attachment2.Parent = p347;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Lifetime = 0.16;
    Trail.LightEmission = 1;
    Trail.LightInfluence = 0;
    Trail.Color = ColorSequence.new(Color3_fromRGB_ret4);
    Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 1) });
    Trail.FaceCamera = true;
    Trail.Parent = p347;

    return Attachment;
end;

local function bolaCordBeam(p348, p349, p350) -- Line: 980
    -- upvalues: Color3_fromRGB_ret4 (copy)
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = p348;
    Beam.Attachment1 = p349;
    Beam.Width0 = 0.07;
    Beam.Width1 = 0.07;
    Beam.FaceCamera = true;
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.Color = ColorSequence.new(Color3_fromRGB_ret4);
    Beam.Transparency = NumberSequence.new(0.2);
    Beam.Segments = 1;
    Beam.Parent = p350;

    return Beam;
end;

local function waistOf(p351) -- Line: 996
    return p351.CFrame * CFrame.new(0, -p351.Size.Y * 0.3, 0);
end;

local function ringCurve(u352, u353, u354) -- Line: 1000
    return function(p355) -- Line: 1001
        -- upvalues: u354 (copy), u352 (copy), u353 (copy)
        local v356 = u354 and u352.CFrame * CFrame.new(0, -u352.Size.Y * 0.5 - 1.2, 0);

        if not v356 then
            local v357 = u352;
            v356 = v357.CFrame * CFrame.new(0, -v357.Size.Y * 0.3, 0);
        end;

        local v358 = math.max(u352.Size.X, u352.Size.Z) * 0.62 + 0.2;
        local v359 = u353 + 6.911503837897546 * p355;

        return v356.Position + v356.RightVector * math.cos(v359) * v358 + v356.LookVector * math.sin(v359) * v358 + v356.UpVector * (0.12 - 0.24 * p355);
    end;
end;

local function tetherCurve(u360, u361, u362) -- Line: 1009
    return function(p363) -- Line: 1010
        -- upvalues: u360 (copy), u361 (copy), u362 (copy)
        local v364 = u360;
        local Position = (v364.CFrame * CFrame.new(0, -v364.Size.Y * 0.3, 0)).Position;
        local v365 = u361;
        local Position2 = (v365.CFrame * CFrame.new(0, -v365.Size.Y * 0.3, 0)).Position;
        local Vector3_new_ret = Vector3.new(Position2.X - Position.X, 0, Position2.Z - Position.Z);
        local v366 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
        local v367 = math.max(u360.Size.X, u360.Size.Z) * 0.62 + 0.2;
        local v368 = math.max(u361.Size.X, u361.Size.Z) * 0.62 + 0.2;
        local v369 = Position + v366 * v367;
        local v370 = Position2 - v366 * v368;
        local math_clamp_ret = math.clamp((v370 - v369).Magnitude * 0.12, 0.3, 2);
        local v371 = v366:Cross(Vector3.new(0, 1, 0)) * math.sin(u362 * 2.1) * 0.15;
        local v372 = v369:Lerp(v370, p363);
        local v373 = math_clamp_ret * math.sin(3.141592653589793 * p363);

        return v372 - Vector3.new(0, v373, 0) + v371 * math.sin(3.141592653589793 * p363);
    end;
end;

local function linked(p374, p375) -- Line: 1023
    local v376 = p374 and p374.Parent;

    if v376 then
        if (p374:GetAttribute("Health") or 1) > 0 then
            v376 = p374:GetAttribute("BolaLink") == p375;
        else
            v376 = false;
        end;
    end;

    return v376;
end;

local function bolaGear(p377) -- Line: 1027
    if p377 then
        p377 = p377:FindFirstChild("Soul Bola");
    end;

    return p377;
end;

local function bolaKnotPoint(p378, p379) -- Line: 1031
    if p378 then
        p378 = p378:FindFirstChild("Soul Bola");
    end;

    if p378 then
        p378 = p378:FindFirstChild("BolaKnot");
    end;

    return p378 and p378.Position or p379.CFrame * Vector3.new(0, -1.1, 0);
end;

local function bolaHide(u380, u381, p382, p383) -- Line: 1037
    -- upvalues: GameSpeed (copy), FX (copy), burst (copy), Debris (copy)
    local u384;

    if u381 then
        u384 = u381:FindFirstChild("Soul Bola");
    else
        u384 = u381;
    end;

    if not u384 then
        return;
    end;

    GameSpeed.Delay(p382, function() -- Line: 1042
        -- upvalues: u384 (copy)
        for _, descendant in ipairs(u384:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 1;
            end;
        end;
    end);
    GameSpeed.Delay(p383, function() -- Line: 1049
        -- upvalues: u384 (copy), FX (ref), burst (ref), Debris (ref), GameSpeed (ref), u380 (copy), u381 (copy)
        if not u384.Parent then
            return;
        end;

        for _, descendant in ipairs(u384:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 0;
            end;
        end;

        local BolaKnot = u384:FindFirstChild("BolaKnot");

        if BolaKnot then
            local Position = BolaKnot.Position;
            local v385 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Drain");

            if v385 then
                BolaKnot = v385:Clone();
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

        local v386 = u380;
        local v387 = u381;

        if v386.SoulCue then
            v386:SoulCue("SoulwardenOrbGather", v387, 0);
        end;
    end);
end;

local function bolaCharge(u388, u389, u390, u391) -- Line: 1068
    -- upvalues: GameSpeed (copy), FX (copy), scaleSize (copy), setRates (copy), Color3_fromRGB_ret4 (copy), RunService (copy), burst (copy), Debris (copy)
    local u392;

    if u389 then
        u392 = u389:FindFirstChild("Soul Bola");
    else
        u392 = u389;
    end;

    if not u392 then
        return;
    end;

    local u393 = {};
    local u394 = nil;
    local u395 = nil;
    local u396 = nil;

    if u388.SoulCue then
        u388:SoulCue("SoulBolaEmpowered", u389, u391 or 0);
    end;

    GameSpeed.Delay(u390, function() -- Line: 1076
        -- upvalues: u392 (copy), u388 (copy), u389 (copy), FX (ref), scaleSize (ref), setRates (ref), u393 (copy), Color3_fromRGB_ret4 (ref), u394 (ref), u395 (ref), u391 (copy), u390 (copy), u396 (ref), RunService (ref), GameSpeed (ref)
        if not u392.Parent then
            return;
        end;

        local v397 = u388;
        local v398 = u389;

        if v397.SoulCue then
            v397:SoulCue("SoulwardenOrbGather", v398, 0);
        end;

        for i = 1, 3 do
            local v399 = u392:FindFirstChild("BolaWeight" .. i .. "_BolaWeight") or u392:FindFirstChild("BolaWeight" .. i);
            local v400;

            if v399 then
                local v401 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Charge");

                if v401 then
                    v401 = v401:Clone();
                end;

                if v401 then
                    v401.Archivable = false;
                    v401.Parent = v399;
                    v400 = i;

                    for _, child in ipairs(v401:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            scaleSize(child, 0.55);
                            child.LockedToPart = false;
                        end;
                    end;

                    setRates(v401, {
                        Tongues = 18,
                        Glow = 5,
                        Core = 8
                    });
                    table.insert(u393, v401);
                else
                    v400 = i;
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.Position = Vector3.new(0, 0.2, 0);
                Attachment.Parent = v399;
                local Attachment2 = Instance.new("Attachment");
                Attachment2.Position = Vector3.new(0, -0.2, 0);
                Attachment2.Parent = v399;
                local Trail = Instance.new("Trail");
                Trail.Attachment0 = Attachment;
                Trail.Attachment1 = Attachment2;
                Trail.Lifetime = 0.32;
                Trail.LightEmission = 1;
                Trail.LightInfluence = 0;
                Trail.FaceCamera = true;
                Trail.Color = ColorSequence.new(Color3_fromRGB_ret4);
                Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) });
                Trail.Parent = v399;
                table.insert(u393, Attachment);
                table.insert(u393, Attachment2);
                table.insert(u393, Trail);
            else
                v400 = i;
            end;
        end;

        local BolaKnot = u392:FindFirstChild("BolaKnot");

        if BolaKnot then
            u394 = Instance.new("PointLight");
            u394.Color = Color3_fromRGB_ret4;
            u394.Range = 10;
            u394.Brightness = 0;
            u394.Parent = BolaKnot;
            local v402 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Gather");

            if v402 then
                v402 = v402:Clone();
            end;

            u395 = v402;

            if u395 then
                u395.Archivable = false;
                u395.Position = BolaKnot.Position;
                u395.Parent = workspace.Terrain;
                setRates(u395, {
                    Motes = 45
                });
            end;

            local math_max_ret = math.max(0.1, u391 - u390);
            local u403 = 0;
            u396 = RunService.Heartbeat:Connect(function(p404) -- Line: 1136
                -- upvalues: u403 (ref), GameSpeed (ref), BolaKnot (copy), u396 (ref), u394 (ref), math_max_ret (copy), u395 (ref)
                u403 = u403 + p404 * GameSpeed.Get();

                if not BolaKnot.Parent then
                    u396:Disconnect();

                    return;
                end;

                if u394 then
                    u394.Brightness = math.clamp(u403 / math_max_ret, 0, 1) * 3;
                end;

                if u395 then
                    u395.Position = BolaKnot.Position;
                end;
            end);
        end;
    end);
    GameSpeed.Delay(u391, function() -- Line: 1151
        -- upvalues: u396 (ref), u392 (copy), FX (ref), burst (ref), Debris (ref), GameSpeed (ref), u388 (copy), u393 (copy), u394 (ref), u395 (ref), setRates (ref)
        if u396 then
            u396:Disconnect();
        end;

        local v405 = u392.Parent and u392:FindFirstChild("BolaKnot");

        if v405 then
            local Position = v405.Position;
            local v406 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Echo");
            local v407;

            if v406 then
                v407 = v406:Clone();
                v407.Archivable = false;
                v407.Parent = workspace.Terrain;
                v407.WorldPosition = Position;
            else
                v407 = nil;
            end;

            if v407 then
                burst(v407, {
                    Flare = 2,
                    Slash = 1
                });
                Debris:AddItem(v407, GameSpeed.Time(1.5));
            end;
        end;

        if u388.CameraShake then
            u388:CameraShake(0.35, 0.2);
        end;

        for _, v in ipairs(u393) do
            v:Destroy();
        end;

        if u394 then
            u394:Destroy();
        end;

        if u395 then
            setRates(u395, {
                Motes = 0
            });
            Debris:AddItem(u395, GameSpeed.Time(1.2));
        end;
    end);
end;

local function bolaShotFX(p408, p409) -- Line: 1179
    -- upvalues: FX (copy), scaleSize (copy), setRates (copy)
    local v410 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Shot");

    if v410 then
        v410 = v410:Clone();
    end;

    if not v410 then
        return;
    end;

    v410.Archivable = false;
    v410.Parent = p408;

    for _, child in ipairs(v410:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            scaleSize(child, 0.6);
        end;
    end;

    setRates(v410, {
        Head = 20 * p409,
        Core = 14 * p409,
        Trail = 30 * p409,
        Shed = 10 * p409
    });
end;

function v1.SoulBola(u411, u412, u413, u414, p415, p416, p417, p418) -- Line: 1195
    -- upvalues: bolaCharge (copy), bolaHide (copy), GameSpeed (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), bolaTrail (copy), bolaCordBeam (copy), bolaShotFX (copy), RunService (copy), FX (copy), burst (copy), Debris (copy), chain3dSegments (copy), chain3dRestOf (copy), chain3dLay (copy)
    local u419;

    if u412 then
        u419 = u412:FindFirstChild("Right Arm");
    else
        u419 = u412;
    end;

    local u420;

    if u413 then
        u420 = u413:FindFirstChild("Torso") or u413:FindFirstChild("UpperTorso") or (u413:FindFirstChild("HumanoidRootPart") or u413.PrimaryPart);
    else
        u420 = u413;
    end;

    if not (u419 and u420) then
        return;
    end;

    local u421;

    if u414 and u414 then
        u421 = u414:FindFirstChild("Torso") or u414:FindFirstChild("UpperTorso") or (u414:FindFirstChild("HumanoidRootPart") or u414.PrimaryPart);
    else
        u421 = u414;
    end;

    local u422 = p415 or 1.62;
    local u423 = p416 or 2;
    local u424 = p417 ~= nil;

    if u424 then
        bolaCharge(u411, u412, p417, u422);
    end;

    if p418 then
        bolaHide(u411, u412, u422, p418);
    end;

    local v425 = u422;

    if u411.SoulCue then
        u411:SoulCue("HuntsmanWireThrow", u412, v425 or 0);
    end;

    local v426 = u422;

    if u411.SoulCue then
        u411:SoulCue("SoulBolaWhirl", u412, v426 or 0);
    end;

    GameSpeed.Delay(u422, function() -- Line: 1213
        -- upvalues: u419 (copy), u420 (copy), u412 (copy), Color3_fromRGB_ret4 (ref), u424 (copy), Color3_fromRGB_ret5 (ref), bolaTrail (ref), bolaCordBeam (ref), bolaShotFX (ref), u423 (ref), u422 (ref), u421 (copy), RunService (ref), GameSpeed (ref), u411 (copy), u413 (copy), FX (ref), burst (ref), Debris (ref), chain3dSegments (ref), chain3dRestOf (ref), u414 (copy), chain3dLay (ref)
        if not (u419.Parent and u420.Parent) then
            return;
        end;

        local Folder = Instance.new("Folder");
        Folder.Name = "SoulBola";
        Folder.Archivable = false;
        Folder.Parent = workspace.Terrain;
        local v427 = u412;

        if v427 then
            v427 = v427:FindFirstChild("Soul Bola");
        end;

        if v427 then
            v427 = v427:FindFirstChild("BolaKnot");
        end;

        local u428 = v427 and v427.Position or u419.CFrame * Vector3.new(0, -1.1, 0);
        local Part = Instance.new("Part");
        Part.Archivable = false;
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.22, 0.22, 0.22);
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret4;
        Part.Transparency = 0.15;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = Folder;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;

        if u424 then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = Color3_fromRGB_ret4;
            PointLight.Range = 9;
            PointLight.Brightness = 2.5;
            PointLight.Parent = Part;
        end;

        local u429 = {};
        local v430 = {};

        for i = 1, 3 do
            local Part2 = Instance.new("Part");
            Part2.Archivable = false;
            Part2.Shape = Enum.PartType.Ball;
            Part2.Size = Vector3.new(1, 1, 1) * (u424 and 0.42 or 0.34);
            Part2.Material = Enum.Material.Neon;
            Part2.Color = Color3_fromRGB_ret5;
            Part2.Transparency = 0.15;
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.Parent = Folder;
            u429[i] = Part2;
            v430[i] = bolaTrail(Part2);
            bolaCordBeam(Attachment, v430[i], Folder);
            local v431;

            if u424 then
                bolaShotFX(Part2, 1);
                v431 = i;
            else
                v431 = i;
            end;
        end;

        local math_max_ret = math.max(0.1, u423 - u422);
        local u432 = 0;
        local u433 = "fly";
        local u434 = {};
        local u435 = 0;
        local u436 = 0;
        local u437 = 0;
        local u438 = {};
        local u439 = {};
        local u440 = nil;

        local function landPoint() -- Line: 1249
            -- upvalues: u421 (ref), u420 (ref)
            if u421 and u421.Parent then
                return u420.Position:Lerp(u421.Position, 0.5);
            end;

            return u420.Position;
        end;

        local function finish() -- Line: 1255
            -- upvalues: Folder (copy)
            Folder:Destroy();
        end;

        local u441 = nil;
        u441 = RunService.Heartbeat:Connect(function(p442) -- Line: 1259
            -- upvalues: GameSpeed (ref), u432 (ref), u420 (ref), u441 (ref), Folder (copy), u433 (ref), math_max_ret (copy), u428 (copy), u421 (ref), Part (copy), u429 (copy), u434 (copy), u411 (ref), u413 (ref), u424 (ref), FX (ref), burst (ref), Debris (ref), u438 (copy), chain3dSegments (ref), chain3dRestOf (ref), u439 (ref), u435 (ref), u436 (ref), u440 (ref), u414 (ref), u437 (ref), chain3dLay (ref)
            local v443 = p442 * GameSpeed.Get();
            u432 = u432 + v443;

            if u420.Parent then
                if u433 == "fly" then
                    local math_clamp_ret = math.clamp(u432 / math_max_ret, 0, 1);
                    local v444;

                    if u421 and u421.Parent then
                        v444 = u420.Position:Lerp(u421.Position, 0.5);
                    else
                        v444 = u420.Position;
                    end;

                    local v445 = u428:Lerp(v444, math_clamp_ret);
                    local v446 = math.sin(3.141592653589793 * math_clamp_ret) * 2.2;
                    local v447 = v445 + Vector3.new(0, v446, 0);
                    Part.Position = v447;
                    local v448 = CFrame.new(v447) * CFrame.Angles(0.35, u432 * 16, 0);

                    for i, v in ipairs(u429) do
                        v.Position = (v448 * CFrame.Angles(0, (i - 1) * 3.141592653589793 * 2 / 3, 0) * CFrame.new(0.85, 0, 0)).Position;
                    end;

                    if math_clamp_ret >= 1 then
                        u433 = "split";
                        u432 = 0;

                        for i, v in ipairs(u429) do
                            u434[i] = v.Position;
                        end;

                        local v449 = u411;
                        local v450 = u413;

                        if v449.SoulCue then
                            v449:SoulCue("ChainRattle", v450, 0);

                            return;
                        end;
                    end;
                elseif u433 == "split" then
                    local math_clamp_ret = math.clamp(u432 / 0.18, 0, 1);
                    local v451 = {};
                    local Position = u420.Position;
                    local v452 = u421 and (u421.Parent and u421.Position) or u420.Position;
                    local v453;

                    if u421 and u421.Parent then
                        v453 = u420.Position:Lerp(u421.Position, 0.5);
                    else
                        v453 = u420.Position;
                    end;

                    v451[1], v451[2], v451[3] = Position, v452, v453 - Vector3.new(0, 0.6, 0);

                    for i, v in ipairs(u429) do
                        v.Position = u434[i]:Lerp(v451[i], math_clamp_ret * math_clamp_ret);
                    end;

                    local Position2 = Part.Position;
                    local v454;

                    if u421 and u421.Parent then
                        v454 = u420.Position:Lerp(u421.Position, 0.5);
                    else
                        v454 = u420.Position;
                    end;

                    Part.Position = Position2:Lerp(v454, math_clamp_ret);

                    if math_clamp_ret >= 1 then
                        local v455 = u411;
                        local v456 = u413;

                        if v455.SoulCue then
                            v455:SoulCue("SoulBolaWrap", v456, 0);
                        end;

                        if u424 then
                            local v457 = u411;
                            local v458 = u413;

                            if v457.SoulCue then
                                v457:SoulCue("SoulwardenSpearImpact", v458, 0);
                            end;
                        end;

                        for _, v in ipairs({ u420, u421 }) do
                            if v and v.Parent then
                                local Position3 = v.Position;
                                local v459 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit");
                                local v460;

                                if v459 then
                                    v460 = v459:Clone();
                                    v460.Archivable = false;
                                    v460.Parent = workspace.Terrain;
                                    v460.WorldPosition = Position3;
                                else
                                    v460 = nil;
                                end;

                                if v460 then
                                    burst(v460, {
                                        Burst = 1,
                                        Shards = u424 and 14 or 8
                                    });
                                    Debris:AddItem(v460, GameSpeed.Time(2));
                                end;

                                if u424 then
                                    local Position4 = v.Position;
                                    local v461 = { v.Parent };
                                    local RaycastParams_new_ret = RaycastParams.new();
                                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                                    RaycastParams_new_ret.FilterDescendantsInstances = v461;
                                    local v462 = workspace:Raycast(Position4, Vector3.new(0, -12, 0), RaycastParams_new_ret);
                                    local v463 = v462 and v462.Position or Position4 - Vector3.new(0, 3, 0);
                                    local v464 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Ground");
                                    local v465;

                                    if v464 then
                                        v465 = v464:Clone();
                                        v465.Archivable = false;
                                        v465.Parent = workspace.Terrain;
                                        v465.WorldPosition = v463;
                                    else
                                        v465 = nil;
                                    end;

                                    if v465 then
                                        burst(v465, {
                                            Ring = 2,
                                            Column = 1,
                                            Tongues = 10,
                                            Sparks = 18
                                        });
                                        Debris:AddItem(v465, GameSpeed.Time(2.5));
                                    end;
                                end;
                            end;
                        end;

                        Part:Destroy();

                        for _, v in ipairs(u429) do
                            v:Destroy();
                        end;

                        for _, child in ipairs(Folder:GetChildren()) do
                            if child:IsA("Beam") then
                                child:Destroy();
                            end;
                        end;

                        local v466 = {};
                        local v467 = 6.911503837897546 * (math.max(u420.Size.X, u420.Size.Z) * 0.62 + 0.2);
                        local v468 = chain3dRestOf();
                        local v469;

                        if v468 then
                            local math_floor_ret = math.floor(v467 / v468.Span + 0.5);
                            v469 = math.clamp(math_floor_ret, 1, 10) or 0;
                        else
                            v469 = 0;
                        end;

                        v466.Segments = chain3dSegments(v469, Folder);
                        local u470 = u420;
                        local u471 = u421 == nil;
                        local u472 = 0;

                        function v466.Curve(p473) -- Line: 1001
                            -- upvalues: u471 (copy), u470 (copy), u472 (copy)
                            local v474 = u471 and u470.CFrame * CFrame.new(0, -u470.Size.Y * 0.5 - 1.2, 0);

                            if not v474 then
                                local v475 = u470;
                                v474 = v475.CFrame * CFrame.new(0, -v475.Size.Y * 0.3, 0);
                            end;

                            local v476 = math.max(u470.Size.X, u470.Size.Z) * 0.62 + 0.2;
                            local v477 = u472 + 6.911503837897546 * p473;

                            return v474.Position + v474.RightVector * math.cos(v477) * v476 + v474.LookVector * math.sin(v477) * v476 + v474.UpVector * (0.12 - 0.24 * p473);
                        end;

                        u438[1] = v466;

                        if u421 and u421.Parent then
                            local v478 = {};
                            local v479 = 6.911503837897546 * (math.max(u421.Size.X, u421.Size.Z) * 0.62 + 0.2);
                            local v480 = chain3dRestOf();
                            local v481;

                            if v480 then
                                local math_floor_ret = math.floor(v479 / v480.Span + 0.5);
                                v481 = math.clamp(math_floor_ret, 1, 10) or 0;
                            else
                                v481 = 0;
                            end;

                            v478.Segments = chain3dSegments(v481, Folder);
                            local u482 = u421;
                            local u483 = false;
                            local u484 = 3.141592653589793;

                            function v478.Curve(p485) -- Line: 1001
                                -- upvalues: u483 (copy), u482 (copy), u484 (copy)
                                local v486 = u483 and u482.CFrame * CFrame.new(0, -u482.Size.Y * 0.5 - 1.2, 0);

                                if not v486 then
                                    local v487 = u482;
                                    v486 = v487.CFrame * CFrame.new(0, -v487.Size.Y * 0.3, 0);
                                end;

                                local v488 = math.max(u482.Size.X, u482.Size.Z) * 0.62 + 0.2;
                                local v489 = u484 + 6.911503837897546 * p485;

                                return v486.Position + v486.RightVector * math.cos(v489) * v488 + v486.LookVector * math.sin(v489) * v488 + v486.UpVector * (0.12 - 0.24 * p485);
                            end;

                            u438[2] = v478;
                            local Magnitude = (u420.Position - u421.Position).Magnitude;
                            local v490 = chain3dRestOf();
                            local v491;

                            if v490 then
                                local math_floor_ret = math.floor(Magnitude / v490.Span + 0.5);
                                v491 = math.clamp(math_floor_ret, 1, 10) or 0;
                            else
                                v491 = 0;
                            end;

                            u439 = chain3dSegments(v491, Folder);
                        end;

                        u433 = "wrap";
                        u432 = 0;

                        return;
                    end;
                else
                    local os_clock_ret = os.clock();
                    u435 = u435 + v443;
                    local math_clamp_ret = math.clamp(u435 / 0.24, 0, 1);

                    if u433 == "hold" then
                        u436 = u436 + v443;

                        if u421 then
                            u440 = u440 or u413:GetAttribute("BolaLink");
                            local v492;

                            if u440 == nil then
                                v492 = false;
                            else
                                local v493 = u413;
                                local v494 = u440;
                                v492 = v493 and v493.Parent;

                                if v492 then
                                    if (v493:GetAttribute("Health") or 1) > 0 then
                                        v492 = v493:GetAttribute("BolaLink") == v494;
                                    else
                                        v492 = false;
                                    end;
                                end;

                                if v492 then
                                    local v495 = u414;
                                    local v496 = u440;
                                    v492 = v495 and v495.Parent;

                                    if v492 then
                                        if (v495:GetAttribute("Health") or 1) > 0 then
                                            v492 = v495:GetAttribute("BolaLink") == v496;
                                        else
                                            v492 = false;
                                        end;
                                    end;
                                end;
                            end;

                            if not (v492 or u440 == nil and u436 <= 1.5) then
                                u433 = "fade";
                            end;
                        elseif u436 > 1.4 then
                            u433 = "fade";
                        end;
                    elseif u433 == "fade" then
                        u437 = u437 + v443;

                        if u437 >= 0.25 then
                            u441:Disconnect();

                            for _, v in ipairs({ u420, u421 }) do
                                if v and v.Parent then
                                    local Position = v.Position;
                                    local v497 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit");
                                    local v498;

                                    if v497 then
                                        v498 = v497:Clone();
                                        v498.Archivable = false;
                                        v498.Parent = workspace.Terrain;
                                        v498.WorldPosition = Position;
                                    else
                                        v498 = nil;
                                    end;

                                    if v498 then
                                        burst(v498, {
                                            Shards = 6
                                        });
                                        Debris:AddItem(v498, GameSpeed.Time(1.5));
                                    end;
                                end;
                            end;

                            Folder:Destroy();

                            return;
                        end;
                    elseif math_clamp_ret >= 1 then
                        u433 = "hold";
                    end;

                    local v499 = u433 == "fade" and (u437 / 0.25 or 0) or 0;

                    for i, v in ipairs(u438) do
                        local v500 = i == 1 and u420 or u421;

                        if v500 and v500.Parent then
                            chain3dLay(v.Segments, v.Curve, math_clamp_ret, v499);
                        end;
                    end;

                    if #u439 > 0 and u421.Parent then
                        local u501 = u420;
                        local u502 = u421;
                        chain3dLay(u439, function(p503) -- Line: 1010
                            -- upvalues: u501 (copy), u502 (copy), os_clock_ret (copy)
                            local v504 = u501;
                            local Position = (v504.CFrame * CFrame.new(0, -v504.Size.Y * 0.3, 0)).Position;
                            local v505 = u502;
                            local Position2 = (v505.CFrame * CFrame.new(0, -v505.Size.Y * 0.3, 0)).Position;
                            local Vector3_new_ret = Vector3.new(Position2.X - Position.X, 0, Position2.Z - Position.Z);
                            local v506 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
                            local v507 = math.max(u501.Size.X, u501.Size.Z) * 0.62 + 0.2;
                            local v508 = math.max(u502.Size.X, u502.Size.Z) * 0.62 + 0.2;
                            local v509 = Position + v506 * v507;
                            local v510 = Position2 - v506 * v508;
                            local math_clamp_ret2 = math.clamp((v510 - v509).Magnitude * 0.12, 0.3, 2);
                            local v511 = v506:Cross(Vector3.new(0, 1, 0)) * math.sin(os_clock_ret * 2.1) * 0.15;
                            local v512 = v509:Lerp(v510, p503);
                            local v513 = math_clamp_ret2 * math.sin(3.141592653589793 * p503);

                            return v512 - Vector3.new(0, v513, 0) + v511 * math.sin(3.141592653589793 * p503);
                        end, math.clamp((u435 - 0.12) / 0.24, 0, 1), v499);
                    end;
                end;

                return;
            end;

            u441:Disconnect();
            Folder:Destroy();
        end);
    end);
end;

function v1.SoulBolaShot(u514, u515, u516, p517, p518, p519) -- Line: 1378
    -- upvalues: bolaHide (copy), GameSpeed (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), bolaCordBeam (copy), bolaTrail (copy), RunService (copy), FX (copy), burst (copy), Debris (copy)
    local u520;

    if u515 then
        u520 = u515:FindFirstChild("Right Arm");
    else
        u520 = u515;
    end;

    local u521;

    if u516 then
        u521 = u516:FindFirstChild("Torso") or u516:FindFirstChild("UpperTorso") or (u516:FindFirstChild("HumanoidRootPart") or u516.PrimaryPart);
    else
        u521 = u516;
    end;

    if not (u520 and u521) then
        return;
    end;

    local v522 = p517 or 0.73;
    local u523 = p518 or 0.22;

    if p519 then
        bolaHide(u514, u515, v522, p519);
    end;

    local math_max_ret = math.max(0, v522 - 0.08);

    if u514.SoulCue then
        u514:SoulCue("HuntsmanWireThrow", u515, math_max_ret or 0);
    end;

    if u514.SoulCue then
        u514:SoulCue("SoulBolaWhirl", u515, v522 or 0);
    end;

    GameSpeed.Delay(v522, function() -- Line: 1391
        -- upvalues: u520 (copy), u521 (copy), u515 (copy), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret5 (ref), bolaCordBeam (ref), bolaTrail (ref), RunService (ref), GameSpeed (ref), u523 (ref), FX (ref), burst (ref), Debris (ref), u514 (copy), u516 (copy)
        if not (u520.Parent and u521.Parent) then
            return;
        end;

        local Folder = Instance.new("Folder");
        Folder.Name = "SoulBolaShot";
        Folder.Archivable = false;
        Folder.Parent = workspace.Terrain;
        local v524 = u515;

        if v524 then
            v524 = v524:FindFirstChild("Soul Bola");
        end;

        if v524 then
            v524 = v524:FindFirstChild("BolaKnot");
        end;

        local u525 = v524 and v524.Position or u520.CFrame * Vector3.new(0, -1.1, 0);
        local Part = Instance.new("Part");
        Part.Archivable = false;
        Part.Shape = Enum.PartType.Ball;
        Part.Size = Vector3.new(0.16, 0.16, 0.16);
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret4;
        Part.Transparency = 0.15;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = Folder;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;
        local u526 = {};

        for i = 1, 3 do
            local Part2 = Instance.new("Part");
            Part2.Archivable = false;
            Part2.Shape = Enum.PartType.Ball;
            Part2.Size = Vector3.new(0.26, 0.26, 0.26);
            Part2.Material = Enum.Material.Neon;
            Part2.Color = Color3_fromRGB_ret5;
            Part2.Transparency = 0.15;
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.Parent = Folder;
            u526[i] = Part2;
            bolaCordBeam(Attachment, bolaTrail(Part2), Folder);
            local _ = i;
        end;

        local u527 = 0;
        local u528 = nil;
        u528 = RunService.Heartbeat:Connect(function(p529) -- Line: 1411
            -- upvalues: u527 (ref), GameSpeed (ref), u523 (ref), u521 (ref), u525 (copy), Part (copy), u526 (copy), u528 (ref), Folder (copy), FX (ref), burst (ref), Debris (ref), u514 (ref), u516 (ref)
            u527 = u527 + p529 * GameSpeed.Get();
            local math_clamp_ret = math.clamp(u527 / u523, 0, 1);
            local v530 = u525:Lerp(u521.Parent and u521.Position or u525, math_clamp_ret);
            local v531 = math.sin(3.141592653589793 * math_clamp_ret) * 0.8;
            local v532 = v530 + Vector3.new(0, v531, 0);
            Part.Position = v532;
            local v533 = CFrame.new(v532) * CFrame.Angles(0.3, u527 * 16 * 1.2, 0);

            for i, v in ipairs(u526) do
                v.Position = (v533 * CFrame.Angles(0, (i - 1) * 3.141592653589793 * 2 / 3, 0) * CFrame.new(0.55, 0, 0)).Position;
            end;

            if math_clamp_ret >= 1 then
                u528:Disconnect();
                Folder:Destroy();

                if u521.Parent then
                    local Position = u521.Position;
                    local v534 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit");
                    local v535;

                    if v534 then
                        v535 = v534:Clone();
                        v535.Archivable = false;
                        v535.Parent = workspace.Terrain;
                        v535.WorldPosition = Position;
                    else
                        v535 = nil;
                    end;

                    if v535 then
                        burst(v535, {
                            Burst = 1,
                            Shards = 6
                        });
                        Debris:AddItem(v535, GameSpeed.Time(1.5));
                    end;

                    local v536 = u514;
                    local v537 = u516;

                    if v536.SoulCue then
                        v536:SoulCue("SoulBolaWrap", v537, 0);
                    end;

                    local v538 = u514;
                    local v539 = u516;

                    if v538.SoulCue then
                        v538:SoulCue("ChainRattle", v539, 0);
                    end;
                end;
            end;
        end);
    end);
end;

function v1.SoulBolaEcho(u540, p541, u542) -- Line: 1438
    -- upvalues: Color3_fromRGB_ret4 (copy), RunService (copy), GameSpeed (copy), FX (copy), burst (copy), Debris (copy)
    if p541 then
        p541 = p541:FindFirstChild("Torso") or p541:FindFirstChild("UpperTorso") or (p541:FindFirstChild("HumanoidRootPart") or p541.PrimaryPart);
    end;

    local u543;

    if u542 then
        u543 = u542:FindFirstChild("Torso") or u542:FindFirstChild("UpperTorso") or (u542:FindFirstChild("HumanoidRootPart") or u542.PrimaryPart);
    else
        u543 = u542;
    end;

    if not (p541 and u543) then
        return;
    end;

    local workspace_Terrain = workspace.Terrain;
    local Part = Instance.new("Part");
    Part.Archivable = false;
    Part.Shape = Enum.PartType.Ball;
    Part.Size = Vector3.new(0.3, 0.3, 0.3);
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret4;
    Part.Transparency = 0.15;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = workspace_Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret4;
    PointLight.Range = 6;
    PointLight.Brightness = 1.4;
    PointLight.Parent = Part;
    local Position = p541.Position;
    local Position2 = u543.Position;
    local u544 = 0;
    local u545 = nil;
    u545 = RunService.Heartbeat:Connect(function(p546) -- Line: 1453
        -- upvalues: u544 (ref), GameSpeed (ref), Part (copy), Position (copy), u543 (copy), Position2 (copy), u545 (ref), FX (ref), burst (ref), Debris (ref), u540 (copy), u542 (copy)
        u544 = u544 + p546 * GameSpeed.Get();
        local math_clamp_ret = math.clamp(u544 / 0.24, 0, 1);
        local v547 = Position:Lerp(u543.Parent and u543.Position or Position2, math_clamp_ret);
        local v548 = math.sin(3.141592653589793 * math_clamp_ret) * -0.6;
        Part.Position = v547 + Vector3.new(0, v548, 0);

        if math_clamp_ret >= 1 then
            u545:Disconnect();
            Part:Destroy();

            if u543.Parent then
                local Position3 = u543.Position;
                local v549 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Hit");
                local v550;

                if v549 then
                    v550 = v549:Clone();
                    v550.Archivable = false;
                    v550.Parent = workspace.Terrain;
                    v550.WorldPosition = Position3;
                else
                    v550 = nil;
                end;

                if v550 then
                    burst(v550, {
                        Burst = 1,
                        Shards = 5
                    });
                    Debris:AddItem(v550, GameSpeed.Time(1.5));
                end;

                local v551 = u540;
                local v552 = u542;

                if v551.SoulCue then
                    v551:SoulCue("SoulwardenOrbImpact", v552, 0);
                end;
            end;
        end;
    end);
end;

return v1;
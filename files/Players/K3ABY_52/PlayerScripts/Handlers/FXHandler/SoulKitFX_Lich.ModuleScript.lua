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
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local u4 = { 0.35, 2.791592653589793, 1.5707963267948966, 1 };
local u5 = { 0.36, 0.26, 0.44, 0.31 };
local _, v6, v7 = Color3.fromRGB(95, 165, 255):ToHSV();
local u8;

if v6 < 0.08 then
    u8 = Color3.fromHSV(0.39, math.min(1, v6 + 0.1), v7);
else
    u8 = Color3.fromHSV(0.39, math.clamp(v6 * 0.9, 0, 1), v7);
end;

local _, v9, v10 = Color3.fromRGB(235, 248, 255):ToHSV();
local u11;

if v9 < 0.08 then
    u11 = Color3.fromHSV(0.39, math.min(1, v9 + 0.1), v10);
else
    u11 = Color3.fromHSV(0.39, math.clamp(v9 * 0.9, 0, 1), v10);
end;

local _, v12, v13 = Color3.fromRGB(150, 205, 255):ToHSV();
local u14;

if v12 < 0.08 then
    u14 = Color3.fromHSV(0.39, math.min(1, v12 + 0.1), v13);
else
    u14 = Color3.fromHSV(0.39, math.clamp(v12 * 0.9, 0, 1), v13);
end;

local v15 = {};

local function kit() -- Line: 41
    -- upvalues: FX (copy)
    return FX.SoulLich:FindFirstChild("Kit");
end;

local function lichModel(p16) -- Line: 45
    local v17;

    if p16 == nil then
        v17 = false;
    else
        v17 = p16:GetAttribute("LichSoul") == true and true or p16:GetAttribute("SoulChainLich") == true;
    end;

    return v17;
end;

local function kitFor(p18) -- Line: 49
    -- upvalues: FX (copy), kit (copy)
    local v19;

    if p18 == nil then
        v19 = false;
    else
        v19 = p18:GetAttribute("LichSoul") == true and true or p18:GetAttribute("SoulChainLich") == true;
    end;

    if v19 then
        local SoulLich = FX:FindFirstChild("SoulLich");

        if SoulLich then
            SoulLich = SoulLich:FindFirstChild("Kit");
        end;

        if SoulLich then
            return SoulLich;
        end;
    end;

    return kit();
end;

local function greenOf(p20) -- Line: 60
    local _, v21, v22 = p20:ToHSV();

    return Color3.fromHSV(0.39, v21 < 0.08 and math.min(1, v21 + 0.1) or math.clamp(v21 * 0.9, 0, 1), v22);
end;

local function bodyOf(p23) -- Line: 65
    if p23 then
        p23 = p23:FindFirstChild("Torso") or (p23:FindFirstChild("UpperTorso") or p23:FindFirstChild("MainBody") or (p23:FindFirstChild("HumanoidRootPart") or p23.PrimaryPart));
    end;

    return p23;
end;

local function holder(p24, p25, p26) -- Line: 69
    -- upvalues: FX (copy)
    local v27 = p26 or FX.SoulLich:FindFirstChild("Kit");

    if v27 then
        v27 = v27:FindFirstChild(p24);
    end;

    if not v27 then
        return nil;
    end;

    local v28 = v27:Clone();
    v28.Archivable = false;
    v28.Parent = workspace.Terrain;
    v28.WorldPosition = p25;

    return v28;
end;

local function burst(p29, p30) -- Line: 82
    for i, v in pairs(p30) do
        local v31 = p29:FindFirstChild(i);

        if v31 and v > 0 then
            v31:Emit(v);
        end;
    end;
end;

local function setRates(p32, p33) -- Line: 91
    for i, v in pairs(p33) do
        local v34 = p32:FindFirstChild(i);

        if v34 then
            v34.Rate = v;
        end;
    end;
end;

local function lanternPoint(p35) -- Line: 100
    if not p35 then
        return nil;
    end;

    for _, descendant in ipairs(p35:GetDescendants()) do
        if descendant.Name == "SoulCore" and descendant:IsA("Bone") then
            return descendant.TransformedWorldCFrame.Position;
        end;
    end;

    local v36 = p35:FindFirstChild("Left Arm");
    local v37 = v36 and v36.CFrame * Vector3.new(0, -1, 0);

    if not v37 then
        if p35 then
            v37 = p35:FindFirstChild("Torso") or (p35:FindFirstChild("UpperTorso") or p35:FindFirstChild("MainBody") or (p35:FindFirstChild("HumanoidRootPart") or p35.PrimaryPart));
        else
            v37 = p35;
        end;

        if v37 then
            if p35 then
                p35 = p35:FindFirstChild("Torso") or (p35:FindFirstChild("UpperTorso") or p35:FindFirstChild("MainBody") or (p35:FindFirstChild("HumanoidRootPart") or p35.PrimaryPart));
            end;

            v37 = p35.Position;
        end;
    end;

    return v37;
end;

local function groundBelow(p38, p39) -- Line: 113
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p39;
    local v40 = workspace:Raycast(p38, Vector3.new(0, -12, 0), RaycastParams_new_ret);

    return v40 and v40.Position or p38 - Vector3.new(0, 3, 0);
end;

function v15.SoulLash(p41, p42, u43) -- Line: 121
    -- upvalues: FX (copy), burst (copy), GameSpeed (copy), Debris (copy)
    if u43 then
        u43 = u43:FindFirstChild("Torso") or (u43:FindFirstChild("UpperTorso") or u43:FindFirstChild("MainBody") or (u43:FindFirstChild("HumanoidRootPart") or u43.PrimaryPart));
    end;

    if not u43 then
        return;
    end;

    local Position = u43.Position;
    local v44 = nil or FX.SoulLich:FindFirstChild("Kit");

    if v44 then
        v44 = v44:FindFirstChild("Hit");
    end;

    local u45;

    if v44 then
        u45 = v44:Clone();
        u45.Archivable = false;
        u45.Parent = workspace.Terrain;
        u45.WorldPosition = Position;
    else
        u45 = nil;
    end;

    if not u45 then
        return;
    end;

    burst(u45, {
        Slash = 1
    });
    GameSpeed.Delay(0.2, function() -- Line: 131
        -- upvalues: u45 (copy), u43 (copy), burst (ref)
        if u45.Parent then
            u45.WorldPosition = u43.Parent and u43.Position or u45.WorldPosition;
            burst(u45, {
                Burst = 1,
                Shards = 14,
                Smoke = 3
            });
        end;
    end);
    Debris:AddItem(u45, GameSpeed.Time(2.5));
end;

function v15.SoulGravelight(p46, u47, u48, p49, p50) -- Line: 140
    -- upvalues: FX (copy), lanternPoint (copy), setRates (copy), GameSpeed (copy), RunService (copy), burst (copy), Debris (copy)
    if u48 then
        u48 = u48:FindFirstChild("Torso") or (u48:FindFirstChild("UpperTorso") or u48:FindFirstChild("MainBody") or (u48:FindFirstChild("HumanoidRootPart") or u48.PrimaryPart));
    end;

    local v51 = FX.SoulLich:FindFirstChild("Kit") and FX.SoulLich:FindFirstChild("Kit"):FindFirstChild("Gather");

    if not (u48 and (v51 and u47)) then
        return;
    end;

    local u52 = p49 or 1.18;
    local u53 = p50 or 0.26;
    local u54 = v51:Clone();
    u54.Archivable = false;
    u54.Position = lanternPoint(u47) or u48.Position;
    u54.Parent = workspace;
    setRates(u54, {
        Motes = 60
    });
    setRates(u54.Glow, {
        Halo = 20,
        Core = 20
    });
    local u55 = GameSpeed.Clock();
    local u56 = nil;
    local u57 = {};
    local u58 = {};
    local u59 = false;
    u56 = RunService.Heartbeat:Connect(function() -- Line: 158
        -- upvalues: GameSpeed (ref), u55 (copy), lanternPoint (ref), u47 (copy), u54 (copy), u52 (ref), setRates (ref), u57 (copy), u58 (ref), FX (ref), u48 (copy), u53 (ref), u59 (ref), burst (ref), Debris (ref), u56 (ref)
        local v60 = GameSpeed.Clock() - u55;
        local v61 = lanternPoint(u47);

        if v61 then
            u54.Position = v61;
        end;

        if u52 - 0.15 <= v60 and u54.Motes.Rate > 0 then
            setRates(u54, {
                Motes = 0
            });
        end;

        if u52 <= v60 and #u57 == 0 then
            local Attachment = Instance.new("Attachment");
            Attachment.Archivable = false;
            Attachment.Parent = workspace.Terrain;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Archivable = false;
            Attachment2.Parent = workspace.Terrain;
            u58 = { Attachment, Attachment2 };

            for _, v in ipairs({ "GraveOuter", "Grave" }) do
                local v62 = FX.SoulLich:FindFirstChild("Kit").Beams[v]:Clone();
                v62.Archivable = false;
                v62.Attachment0 = Attachment;
                v62.Attachment1 = Attachment2;
                v62.Parent = workspace.Terrain;
                table.insert(u57, {
                    Beam = v62,
                    Width = v62.Width0,
                    Base = v62.Transparency.Keypoints[1].Value
                });
            end;
        end;

        if #u58 == 2 then
            u58[1].WorldPosition = v61 or u58[1].WorldPosition;
            u58[2].WorldPosition = u48.Parent and u48.Position or u58[2].WorldPosition;
            local v63 = math.clamp((v60 - u52) / 0.08, 0, 1) * (1 - math.clamp((v60 - u52 - u53 - 0.15) / 0.15, 0, 1));

            for _, v in ipairs(u57) do
                local v64 = v.Width * (math.sin(v60 * 40) * 0.15 + 0.85) * v63;
                v.Beam.Width0 = v64;
                v.Beam.Width1 = v64;
                v.Beam.Transparency = NumberSequence.new(1 - (1 - v.Base) * v63);
            end;
        end;

        if u52 + u53 <= v60 and not u59 then
            u59 = true;
            setRates(u54.Glow, {
                Halo = 0,
                Core = 0
            });
            local v65 = u48.Parent and u48.Position or u54.Position;
            local v66 = nil or FX.SoulLich:FindFirstChild("Kit");

            if v66 then
                v66 = v66:FindFirstChild("Hit");
            end;

            local v67;

            if v66 then
                v67 = v66:Clone();
                v67.Archivable = false;
                v67.Parent = workspace.Terrain;
                v67.WorldPosition = v65;
            else
                v67 = nil;
            end;

            if v67 then
                burst(v67, {
                    Burst = 1,
                    Shards = 12
                });
                Debris:AddItem(v67, GameSpeed.Time(2));
            end;

            local v68 = u48.Parent and u48.Position or u54.Position;
            local v69 = nil or FX.SoulLich:FindFirstChild("Kit");

            if v69 then
                v69 = v69:FindFirstChild("Drain");
            end;

            local u70;

            if v69 then
                u70 = v69:Clone();
                u70.Archivable = false;
                u70.Parent = workspace.Terrain;
                u70.WorldPosition = v68;
            else
                u70 = nil;
            end;

            if u70 then
                setRates(u70, {
                    Motes = 5
                });
                GameSpeed.Delay(1.5, function() -- Line: 206
                    -- upvalues: setRates (ref), u70 (copy)
                    setRates(u70, {
                        Motes = 0
                    });
                end);
                Debris:AddItem(u70, GameSpeed.Time(3.2));
            end;
        end;

        if u52 + u53 + 0.15 + 0.15 <= v60 then
            u56:Disconnect();

            for _, v in ipairs(u57) do
                v.Beam:Destroy();
            end;

            for _, v in ipairs(u58) do
                v:Destroy();
            end;

            Debris:AddItem(u54, GameSpeed.Time(0.6));
        end;
    end);
end;

function v15.SoulRaiseBurst(p71, p72, p73) -- Line: 225
    -- upvalues: FX (copy), burst (copy), GameSpeed (copy), setRates (copy), Debris (copy)
    local HumanoidRootPart = p72:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return;
    end;

    local Position = HumanoidRootPart.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p72 };
    local v74 = workspace:Raycast(Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v75 = (v74 and v74.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
    local v76 = nil or FX.SoulLich:FindFirstChild("Kit");

    if v76 then
        v76 = v76:FindFirstChild("Ground");
    end;

    local u77;

    if v76 then
        u77 = v76:Clone();
        u77.Archivable = false;
        u77.Parent = workspace.Terrain;
        u77.WorldPosition = v75;
    else
        u77 = nil;
    end;

    if not u77 then
        return;
    end;

    burst(u77, {
        Ring = 1
    });

    for _, v in ipairs({ { 0.15, {
                Tongues = 22
            } }, { 0.25, {
                Column = 16
            } }, { 0.3, {
                Sparks = 26
            } }, { 1, {
                Tongues = 0
            } }, { 1.1, {
                Sparks = 0
            } }, { 1.2, {
                Column = 0
            } } }) do
        GameSpeed.Delay(v[1], function() -- Line: 238
            -- upvalues: u77 (copy), setRates (ref), v (copy)
            if u77.Parent then
                setRates(u77, v[2]);
            end;
        end);
    end;

    Debris:AddItem(u77, GameSpeed.Time(3));

    if p73 then
        p73.Sink = 2.5;
        p73.Fade = 1;
        p73.RaiseClock = 0;
    end;
end;

function v15.SoulSnuffBurst(p78, u79, p80) -- Line: 252
    -- upvalues: FX (copy), GameSpeed (copy), setRates (copy), burst (copy), Debris (copy), RunService (copy)
    if u79 then
        u79 = u79:FindFirstChild("Torso") or (u79:FindFirstChild("UpperTorso") or u79:FindFirstChild("MainBody") or (u79:FindFirstChild("HumanoidRootPart") or u79.PrimaryPart));
    end;

    if not u79 or p80 and p80.Snuffing then
        return;
    end;

    if p80 then
        p80.Snuffing = 0;
    end;

    local u81 = {};

    for _, v in ipairs({ Vector3.new(0, 1.4, 0), Vector3.new(0, 0, 0), Vector3.new(0, -1.6, 0) }) do
        local v82 = u79.CFrame * v;
        local v83 = nil or FX.SoulLich:FindFirstChild("Kit");

        if v83 then
            v83 = v83:FindFirstChild("Body");
        end;

        local v84;

        if v83 then
            v84 = v83:Clone();
            v84.Archivable = false;
            v84.Parent = workspace.Terrain;
            v84.WorldPosition = v82;
        else
            v84 = nil;
        end;

        if v84 then
            table.insert(u81, {
                Item = v84,
                Offset = v
            });
        end;
    end;

    GameSpeed.Delay(0.35, function() -- Line: 267
        -- upvalues: u81 (copy), setRates (ref), burst (ref)
        for _, v in ipairs(u81) do
            setRates(v.Item, {
                Unravel = 12,
                Sparks = 14
            });
            burst(v.Item, {
                Flare = v.Offset.Y == 0 and 1 or 0
            });
        end;
    end);
    GameSpeed.Delay(1.0499999999999998, function() -- Line: 273
        -- upvalues: u81 (copy), setRates (ref), burst (ref), Debris (ref), GameSpeed (ref)
        for _, v in ipairs(u81) do
            setRates(v.Item, {
                Unravel = 0,
                Sparks = 0
            });
            burst(v.Item, {
                Sparks = 2
            });
            Debris:AddItem(v.Item, GameSpeed.Time(1.8));
        end;
    end);
    local u85 = GameSpeed.Clock();
    local u86 = nil;
    u86 = RunService.Heartbeat:Connect(function() -- Line: 282
        -- upvalues: GameSpeed (ref), u85 (copy), u79 (copy), u86 (ref), u81 (copy)
        if GameSpeed.Clock() - u85 > 1.0499999999999998 or not u79.Parent then
            u86:Disconnect();

            return;
        end;

        for _, v in ipairs(u81) do
            if v.Item.Parent then
                v.Item.WorldPosition = u79.CFrame * v.Offset;
            end;
        end;
    end);
end;

function v15.SoulEmpower(p87, u88, u89, p90) -- Line: 296
    -- upvalues: GameSpeed (copy), lanternPoint (copy), FX (copy), setRates (copy), RunService (copy), Debris (copy), burst (copy)
    local u91;

    if u89 then
        u91 = u89:FindFirstChild("Torso") or (u89:FindFirstChild("UpperTorso") or u89:FindFirstChild("MainBody") or (u89:FindFirstChild("HumanoidRootPart") or u89.PrimaryPart));
    else
        u91 = u89;
    end;

    if not (u88 and u91) then
        return;
    end;

    local v92 = p90 or 0.6;
    local math_max_ret = math.max(0, v92 - 0.45 - 0.16);

    for i = 0, 2 do
        GameSpeed.Delay(math_max_ret + i * 0.08, function() -- Line: 304
            -- upvalues: lanternPoint (ref), u88 (copy), u91 (copy), FX (ref), setRates (ref), i (copy), GameSpeed (ref), RunService (ref), Debris (ref)
            local v93 = lanternPoint(u88) or u91.Position;
            local v94 = nil or FX.SoulLich:FindFirstChild("Kit");
            local v95 = v94 and v94:FindFirstChild("Comet");
            local u96;

            if v95 then
                u96 = v95:Clone();
                u96.Archivable = false;
                u96.Parent = workspace.Terrain;
                u96.WorldPosition = v93;
            else
                u96 = nil;
            end;

            if not u96 then
                return;
            end;

            setRates(u96, {
                Trail = 80
            });
            local u97 = (i - 1) * 0.8;
            local u98 = GameSpeed.Clock();
            local u99 = nil;
            u99 = RunService.Heartbeat:Connect(function() -- Line: 313
                -- upvalues: GameSpeed (ref), u98 (copy), lanternPoint (ref), u88 (ref), u96 (copy), u91 (ref), u97 (copy), u99 (ref), setRates (ref), Debris (ref)
                local v100 = (GameSpeed.Clock() - u98) / 0.45;
                local math_clamp_ret = math.clamp(v100, 0, 1);
                local v101 = lanternPoint(u88) or u96.WorldPosition;
                local v102 = u91.Parent and u91.Position or u96.WorldPosition;
                local v103 = (v101 + v102) / 2 + Vector3.new(0, 1.4, 0) + (v102 - v101):Cross(Vector3.new(0, 1, 0)).Unit * u97;
                u96.WorldPosition = v101:Lerp(v103, math_clamp_ret):Lerp(v103:Lerp(v102, math_clamp_ret), math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));

                if math_clamp_ret >= 1 then
                    u99:Disconnect();
                    setRates(u96, {
                        Trail = 0
                    });
                    Debris:AddItem(u96, GameSpeed.Time(0.5));
                end;
            end);
        end);
        local _ = i;
    end;

    GameSpeed.Delay(v92, function() -- Line: 329
        -- upvalues: u91 (copy), FX (ref), burst (ref), setRates (ref), GameSpeed (ref), RunService (ref), Debris (ref), u89 (copy)
        if not u91.Parent then
            return;
        end;

        local Position = u91.Position;
        local v104 = nil or FX.SoulLich:FindFirstChild("Kit");
        local v105 = v104 and v104:FindFirstChild("Body");
        local u106;

        if v105 then
            u106 = v105:Clone();
            u106.Archivable = false;
            u106.Parent = workspace.Terrain;
            u106.WorldPosition = Position;
        else
            u106 = nil;
        end;

        if u106 then
            burst(u106, {
                Flare = 1
            });
            setRates(u106, {
                Fire = 40,
                FireCore = 30,
                Sparks = 30
            });
            local u107 = GameSpeed.Clock();
            local u108 = nil;
            u108 = RunService.Heartbeat:Connect(function() -- Line: 339
                -- upvalues: u91 (ref), u106 (copy), GameSpeed (ref), u107 (copy), u108 (ref), setRates (ref), Debris (ref)
                if u91.Parent then
                    u106.WorldPosition = u91.Position;
                end;

                if GameSpeed.Clock() - u107 > 0.6 then
                    u108:Disconnect();
                    setRates(u106, {
                        Fire = 0,
                        FireCore = 0,
                        Sparks = 0
                    });
                    Debris:AddItem(u106, GameSpeed.Time(1.5));
                end;
            end);
        end;

        local Position2 = (u89:FindFirstChild("HumanoidRootPart") or u91).Position;
        local v109 = { u89 };
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v109;
        local v110 = workspace:Raycast(Position2, Vector3.new(0, -12, 0), RaycastParams_new_ret);
        local v111 = (v110 and v110.Position or Position2 - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
        local v112 = nil or FX.SoulLich:FindFirstChild("Kit");

        if v112 then
            v112 = v112:FindFirstChild("Ground");
        end;

        local v113;

        if v112 then
            v113 = v112:Clone();
            v113.Archivable = false;
            v113.Parent = workspace.Terrain;
            v113.WorldPosition = v111;
        else
            v113 = nil;
        end;

        if v113 then
            burst(v113, {
                Ring = 1
            });
            Debris:AddItem(v113, GameSpeed.Time(2));
        end;
    end);
end;

local function decodeEffects(p114) -- Line: 359
    -- upvalues: HttpService (copy)
    local Attribute = p114:GetAttribute("Effects");

    if type(Attribute) ~= "string" or Attribute == "" then
        return {};
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, Attribute);

    return not (success and (type(result) == "table" and result)) and {} or result;
end;

local function stacksOf(p115, p116) -- Line: 368
    local v117 = p115[p116];

    return type(v117) == "table" and (tonumber(v117.Stacks) or 1) or 0;
end;

local function chainIgnore(p118) -- Line: 376
    local v119 = { p118, workspace.Terrain };

    for _, v in ipairs({ "Enemies", "Allies", "SoulWardenFX", "SoulChains" }) do
        local v120 = workspace:FindFirstChild(v);

        if v120 then
            table.insert(v119, v120);
        end;
    end;

    for _, v in ipairs(game.Players:GetPlayers()) do
        if v.Character then
            table.insert(v119, v.Character);
        end;
    end;

    return v119;
end;

local function chainFolder() -- Line: 392
    local SoulChains = workspace:FindFirstChild("SoulChains");

    if not SoulChains then
        SoulChains = Instance.new("Folder");
        SoulChains.Name = "SoulChains";
        SoulChains.Archivable = false;
        SoulChains.Parent = workspace;
    end;

    return SoulChains;
end;

local function chainCurve(u121, u122, p123, p124, p125) -- Line: 403
    local u126 = (u121 + u122) / 2 + Vector3.new(0, p123, 0) + p125 * p124;

    return function(p127) -- Line: 405
        -- upvalues: u121 (copy), u126 (copy), u122 (copy)
        local v128 = 1 - p127;

        return u121 * v128 * v128 + u126 * 2 * v128 * p127 + u122 * p127 * p127;
    end;
end;

local u129 = nil;

local function boneChain(p130) -- Line: 413
    local Link01 = p130:FindFirstChild("Link01");
    local v131 = {};

    while Link01 do
        table.insert(v131, Link01);
        Link01 = Link01:FindFirstChildOfClass("Bone");
    end;

    return v131;
end;

local function restOf(p132) -- Line: 423
    -- upvalues: u129 (ref), boneChain (copy)
    if u129 then
        return u129;
    end;

    local v133 = boneChain(p132);
    local WorldPosition = v133[1].WorldPosition;
    local Unit = (v133[#v133].WorldPosition - WorldPosition).Unit;
    local v134 = Unit:Cross(Vector3.new(0, 1, 0));

    if v134.Magnitude < 0.01 then
        v134 = Unit:Cross(Vector3.new(1, 0, 0));
    end;

    local Unit2 = v134.Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(WorldPosition, Unit2, Unit);
    u129 = {
        Span = (v133[#v133].WorldPosition - WorldPosition).Magnitude,
        Part = CFrame_fromMatrix_ret:ToObjectSpace(p132.CFrame),
        Bones = {}
    };

    for i, v in ipairs(v133) do
        u129.Bones[i] = {
            Along = (v.WorldPosition - WorldPosition):Dot(Unit),
            Offset = CFrame.fromMatrix(v.WorldPosition, Unit2, Unit):ToObjectSpace(v.WorldCFrame)
        };
    end;

    u129.Span = math.max(u129.Span, u129.Bones[#u129.Bones].Along);

    return u129;
end;

local function emitAll(p135) -- Line: 444
    -- upvalues: GameSpeed (copy)
    for _, child in ipairs(p135:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            local u136 = child:GetAttribute("EmitCount") or 5;
            task.delay(GameSpeed.Time(child:GetAttribute("EmitDelay") or 0), function() -- Line: 448
                -- upvalues: child (copy), u136 (copy)
                if child.Parent then
                    child:Emit(u136);
                end;
            end);
        end;
    end;
end;

local function makeLoop(p137, p138, p139) -- Line: 457
    -- upvalues: FX (copy), u4 (copy), chainIgnore (copy), u5 (copy), restOf (copy), boneChain (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local v140;

    if p137 then
        v140 = p137:FindFirstChild("Torso") or (p137:FindFirstChild("UpperTorso") or p137:FindFirstChild("MainBody") or (p137:FindFirstChild("HumanoidRootPart") or p137.PrimaryPart));
    else
        v140 = p137;
    end;

    local v141 = {
        Age = 0,
        Segments = {},
        Phase = math.random() * 3.141592653589793 * 2,
        Slot = p138
    };
    local v142;

    if p137 == nil then
        v142 = false;
    else
        v142 = p137:GetAttribute("LichSoul") == true and true or p137:GetAttribute("SoulChainLich") == true;
    end;

    local v143;

    if v142 then
        v143 = FX:FindFirstChild("SoulLich");

        if v143 then
            v143 = v143:FindFirstChild("Kit");
        end;

        if not v143 then
            v143 = FX.SoulLich:FindFirstChild("Kit");
        end;
    else
        v143 = FX.SoulLich:FindFirstChild("Kit");
    end;

    local v144;

    if v143 then
        v144 = v143:FindFirstChild("Chain3D");
    else
        v144 = v143;
    end;

    if not (v140 and v144) then
        return v141;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v145 = workspace_CurrentCamera and ((workspace_CurrentCamera.CFrame.Position - v140.Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 1)) or Vector3.new(0, 0, 1);
    local v146 = v145.Magnitude > 0.01 and v145.Unit or Vector3.new(0, 0, 1);
    local v147 = v146:Cross(Vector3.new(0, 1, 0));
    local v148 = u4[(p138 - 1) % #u4 + 1] + (math.random() - 0.5) * 0.25;
    local Unit = (v147 * math.cos(v148) + v146 * math.sin(v148)).Unit;
    local v149 = p139 and (p139.Radius or 1.7) or 1.7;
    local v150 = p139 and p139.Height or 5;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = chainIgnore(p137);
    local v151 = v140.Position + Unit * (v149 + 1.3) + Vector3.new(0, 2, 0);
    local v152 = workspace:Raycast(v151, Vector3.new(0, -14, 0), RaycastParams_new_ret);
    v141.Anchor = (v152 and v152.Position or v151 - Vector3.new(0, v150 * 0.5 + 2, 0)) - Vector3.new(0, 0.3, 0);
    local v153 = v140.Position + Unit * v149 * 0.4;
    local v154 = u5[(p138 - 1) % #u5 + 1] * math.min(v150, 6);
    local v155 = v153 + Vector3.new(0, v154, 0);
    v141.Contact = v140.CFrame:PointToObjectSpace(v155);
    v141.Side = v147 * (p138 % 2 == 0 and -1 or 1);
    local v156 = restOf(v144.ChainSegment);
    local math_floor_ret = math.floor((v155 - v141.Anchor).Magnitude / v156.Span + 0.5);

    for i = 1, math.clamp(math_floor_ret, 1, 6) do
        local v157 = v144.ChainSegment:Clone();
        v157.Archivable = false;
        v157.Anchored = true;
        v157.CanCollide = false;
        v157.CanQuery = false;
        v157.CanTouch = false;
        v157.CFrame = CFrame.new(v141.Anchor);
        local SoulChains = workspace:FindFirstChild("SoulChains");

        if not SoulChains then
            SoulChains = Instance.new("Folder");
            SoulChains.Name = "SoulChains";
            SoulChains.Archivable = false;
            SoulChains.Parent = workspace;
        end;

        v157.Parent = SoulChains;
        v141.Segments[i] = {
            Part = v157,
            Bones = boneChain(v157)
        };
        local _ = i;
    end;

    local v158 = v144.ChainHead:Clone();
    v158.Archivable = false;
    v158.Anchored = true;
    v158.CanCollide = false;
    v158.CanQuery = false;
    v158.CanTouch = false;
    v158.CFrame = CFrame.new(v141.Anchor);
    local SoulChains = workspace:FindFirstChild("SoulChains");

    if not SoulChains then
        SoulChains = Instance.new("Folder");
        SoulChains.Name = "SoulChains";
        SoulChains.Archivable = false;
        SoulChains.Parent = workspace;
    end;

    v158.Parent = SoulChains;
    v141.Head = v158;
    local v159 = v141.Anchor + Vector3.new(0, 0.1, 0);
    local v160 = v143 or FX.SoulLich:FindFirstChild("Kit");

    if v160 then
        v160 = v160:FindFirstChild("Ground");
    end;

    local v161;

    if v160 then
        v161 = v160:Clone();
        v161.Archivable = false;
        v161.Parent = workspace.Terrain;
        v161.WorldPosition = v159;
    else
        v161 = nil;
    end;

    if v161 then
        burst(v161, {
            Ring = 1,
            Tongues = 10,
            Sparks = 10,
            Column = 2
        });
        Debris:AddItem(v161, GameSpeed.Time(2));
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v141.Anchor + Vector3.new(0, 0.35, 0);
    v141.Seep = Attachment;
    local Tongues = v143.Ground:FindFirstChild("Tongues");

    if Tongues then
        local v162 = Tongues:Clone();
        v162.Rate = 6;
        v162.Parent = Attachment;
        v141.SeepEmitter = v162;
    end;

    return v141;
end;

local function dropLoop(p163) -- Line: 524
    -- upvalues: TweenService (copy), GameSpeed (copy), Debris (copy), emitAll (copy)
    for i, v in ipairs(p163.Segments or {}) do
        local Part = v.Part;

        if Part.Parent then
            TweenService:Create(Part, TweenInfo.new(GameSpeed.Time(0.3 + i * 0.05), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
            Debris:AddItem(Part, GameSpeed.Time(0.8));
        end;
    end;

    local Head = p163.Head;

    if Head and Head.Parent then
        for _, descendant in ipairs(Head:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                descendant.Enabled = false;
            end;
        end;

        local CrystalShatter = Head:FindFirstChild("CrystalShatter");

        if CrystalShatter and p163.Stuck then
            emitAll(CrystalShatter);
        end;

        Debris:AddItem(Head, GameSpeed.Time(2.5));
    end;

    if p163.SeepEmitter then
        p163.SeepEmitter.Rate = 0;
    end;

    if p163.Seep then
        Debris:AddItem(p163.Seep, GameSpeed.Time(1.5));
    end;
end;

local function placeLoop(p164, p165, p166, p167) -- Line: 553
    -- upvalues: u129 (ref), emitAll (copy)
    p164.Age = p164.Age + p166;
    local Segments = p164.Segments;

    if #Segments == 0 or not u129 then
        return;
    end;

    local u168 = p165.CFrame:PointToWorldSpace(p164.Contact);
    local math_clamp_ret = math.clamp(p164.Age / 0.3, 0, 1);
    local v169 = 1 - (1 - math_clamp_ret) ^ 3;
    local v170 = math.sin(p167 * 2.6 * 0.6 + p164.Phase) * 0.3;
    local Anchor = p164.Anchor;
    local v171 = (1 - v169) * 1.8 + 0.35 + math.sin(p167 * 2.6 * 0.45 + p164.Phase) * 0.18;
    local Side = p164.Side;
    local u172 = (Anchor + u168) / 2 + Vector3.new(0, v171, 0) + Side * v170;

    local function v175(p173) -- Line: 405
        -- upvalues: Anchor (copy), u172 (copy), u168 (copy)
        local v174 = 1 - p173;

        return Anchor * v174 * v174 + u172 * 2 * v174 * p173 + u168 * p173 * p173;
    end;

    local v176 = (u168 - p164.Anchor).Unit:Cross(p164.Side);
    local u177 = { v175(0) };
    local u178 = { 0 };

    for i = 1, 16 do
        local v179 = i / 16;
        local v180 = math.sin(3.141592653589793 * v179) * 0.22;
        u177[i + 1] = v175(v179) + p164.Side * v180 * math.sin(p167 * 2.6 - v179 * 7 + p164.Phase) + v176 * v180 * 0.6 * math.cos(p167 * 2.6 * 0.8 - v179 * 7 + p164.Phase);
        u178[i + 1] = u178[i] + (u177[i + 1] - u177[i]).Magnitude;
        local _ = i;
    end;

    local u181 = u178[#u178];
    local v182 = u181 * (1 - v169);
    local v183 = u181 / #Segments;
    local v184 = v183 / u129.Span;

    local function frameAt(p185) -- Line: 575
        -- upvalues: u181 (copy), u178 (copy), u177 (copy)
        local math_clamp_ret2 = math.clamp(p185, 0, u181);
        local v186 = 1;

        while v186 < 16 and u178[v186 + 1] < math_clamp_ret2 do
            v186 = v186 + 1;
        end;

        local v187 = u178[v186 + 1] - u178[v186];
        local v188 = v187 > 0 and ((math_clamp_ret2 - u178[v186]) / v187 or 0) or 0;
        local v189 = u177[v186 + 1] - u177[v186];
        local v190 = v189.Magnitude > 0.001 and v189.Unit or Vector3.new(0, 1, 0);
        local v191 = v190:Cross(Vector3.new(0, 1, 0));

        if v191.Magnitude < 0.01 then
            v191 = v190:Cross(Vector3.new(1, 0, 0));
        end;

        return CFrame.fromMatrix(u177[v186]:Lerp(u177[v186 + 1], v188), v191.Unit, v190);
    end;

    for i, v in ipairs(Segments) do
        local v192 = (i - 1) * v183 - v182;
        v.Part.CFrame = frameAt(v192) * u129.Part;

        for i2, v2 in ipairs(v.Bones) do
            local v193 = u129.Bones[i2];
            v2.WorldCFrame = frameAt(v192 + v193.Along * v184) * v193.Offset;
        end;
    end;

    if p164.Head then
        p164.Head.CFrame = frameAt(u181 - v182);
    end;

    if math_clamp_ret >= 1 and not p164.Stuck then
        p164.Stuck = true;
        local v194 = p164.Head and p164.Head:FindFirstChild("Impact");

        if v194 then
            emitAll(v194);
        end;
    end;
end;

function v15.SoulStatusClear(p195, p196, p197) -- Line: 614
    -- upvalues: dropLoop (copy)
    for _, v in ipairs(p197.Loops) do
        dropLoop(v);
    end;

    p197.Loops = {};

    if p197.Ash then
        p197.Ash:Destroy();
        p197.Ash = nil;
    end;

    if p197.Aura then
        p197.Aura:Destroy();
        p197.Aura = nil;
    end;

    p197.Glow = nil;
    p195.SoulStatuses[p196] = nil;
end;

function v15.SoulStatusRefresh(p198, p199) -- Line: 631
    -- upvalues: decodeEffects (copy), makeLoop (copy), dropLoop (copy), FX (copy), setRates (copy), Debris (copy), GameSpeed (copy)
    local v200 = p198.SoulStatuses[p199];

    if not v200 then
        return;
    end;

    local v201;

    if p199 then
        v201 = p199:FindFirstChild("Torso") or (p199:FindFirstChild("UpperTorso") or p199:FindFirstChild("MainBody") or (p199:FindFirstChild("HumanoidRootPart") or p199.PrimaryPart));
    else
        v201 = p199;
    end;

    if not v201 then
        return;
    end;

    local v202 = decodeEffects(p199);
    local v203 = (p199:GetAttribute("Health") or 1) > 0;
    local v204;

    if v203 then
        local SoulChain = v202.SoulChain;
        local v205 = type(SoulChain) == "table" and (tonumber(SoulChain.Stacks) or 1) or 0;
        v204 = math.clamp(v205, 0, 3) or 0;
    else
        v204 = 0;
    end;

    while #v200.Loops < v204 do
        local Loops = v200.Loops;
        local v206 = makeLoop(p199, #v200.Loops + 1, v200);
        table.insert(Loops, v206);
    end;

    while v204 < #v200.Loops do
        dropLoop(table.remove(v200.Loops));
    end;

    local v207;

    if v203 then
        local Withering = v202.Withering;
        v207 = type(Withering) == "table" and (tonumber(Withering.Stacks) or 1) or 0 or 0;
    else
        v207 = 0;
    end;

    if v207 > 0 and not v200.Ash then
        local v208 = FX.SoulLich:FindFirstChild("Kit").Wither.Ash:Clone();
        v208.Name = "WitherAsh";
        v208.Archivable = false;
        v208.Parent = v201;
        v200.Ash = v208;
    end;

    if v200.Ash then
        v200.Ash.Rate = v207 * 3;
    end;

    local v209 = v203 and p199:GetAttribute("SoulModel");

    if v209 then
        local Empowered = v202.Empowered;
        v209 = (type(Empowered) == "table" and (tonumber(Empowered.Stacks) or 1) or 0) > 0;
    end;

    if v209 and not v200.Aura then
        local v210;

        if p199 == nil then
            v210 = false;
        else
            v210 = p199:GetAttribute("LichSoul") == true and true or p199:GetAttribute("SoulChainLich") == true;
        end;

        local v211;

        if v210 then
            v211 = FX:FindFirstChild("SoulLich");

            if v211 then
                v211 = v211:FindFirstChild("Kit");
            end;

            if not v211 then
                v211 = FX.SoulLich:FindFirstChild("Kit");
            end;
        else
            v211 = FX.SoulLich:FindFirstChild("Kit");
        end;

        local v212 = v211.Aura:Clone();
        v212.Archivable = false;
        v212.Parent = v201;
        setRates(v212, {
            Fire = 14,
            FireCore = 7,
            Sparks = 10
        });
        v200.Aura = v212;
        local SoulGlow = p199:FindFirstChild("SoulGlow");

        if SoulGlow then
            local v213 = {
                Clock = 0,
                Item = SoulGlow,
                OutlineColor = SoulGlow.OutlineColor,
                OutlineTransparency = SoulGlow.OutlineTransparency,
                FillColor = SoulGlow.FillColor,
                FillTransparency = SoulGlow.FillTransparency
            };
            local v214;

            if p199 == nil then
                v214 = false;
            else
                v214 = p199:GetAttribute("LichSoul") == true and true or p199:GetAttribute("SoulChainLich") == true;
            end;

            v213.Lich = v214;
            v200.Glow = v213;
        end;
    elseif not v209 and v200.Aura then
        local Aura = v200.Aura;
        v200.Aura = nil;
        setRates(Aura, {
            Fire = 0,
            FireCore = 0,
            Sparks = 0
        });
        Debris:AddItem(Aura, GameSpeed.Time(1));

        if v200.Glow then
            local Glow = v200.Glow;
            v200.Glow = nil;

            if Glow.Item.Parent then
                Glow.Item.OutlineColor = Glow.OutlineColor;
                Glow.Item.OutlineTransparency = Glow.OutlineTransparency;
                Glow.Item.FillColor = Glow.FillColor;
                Glow.Item.FillTransparency = Glow.FillTransparency;
            end;
        end;
    end;

    local ExtentsSize = p199:GetExtentsSize();
    local v215 = math.max(ExtentsSize.X, ExtentsSize.Z) * 0.42;
    v200.Radius = math.clamp(v215, 1.2, 4);
    v200.Height = math.clamp(ExtentsSize.Y, 2, 10);
end;

function v15.SoulStatusTrack(u216, u217) -- Line: 692
    if not u217:IsA("Model") or u216.SoulStatuses[u217] then
        return;
    end;

    u216.SoulStatuses[u217] = {
        Loops = {}
    };
    u217:GetAttributeChangedSignal("Effects"):Connect(function() -- Line: 697
        -- upvalues: u216 (copy), u217 (copy)
        u216:SoulStatusRefresh(u217);
    end);
    u217:GetAttributeChangedSignal("Health"):Connect(function() -- Line: 700
        -- upvalues: u216 (copy), u217 (copy)
        u216:SoulStatusRefresh(u217);
    end);
    task.defer(function() -- Line: 703
        -- upvalues: u216 (copy), u217 (copy)
        u216:SoulStatusRefresh(u217);
    end);
end;

function v15.SoulStatusStep(p218, p219, p220, p221) -- Line: 708
    -- upvalues: u8 (copy), u11 (copy), u14 (copy), placeLoop (copy)
    if p220.Glow and p220.Glow.Item.Parent then
        local Glow = p220.Glow;
        Glow.Clock = Glow.Clock + p221;
        local v222 = math.sin(Glow.Clock * 5) * 0.5 + 0.5;
        local v223 = u8;
        local v224 = u11;
        local v225 = u14;

        if Glow.Lich then
            local _, v226, v227 = v223:ToHSV();
            v223 = Color3.fromHSV(0.39, v226 < 0.08 and math.min(1, v226 + 0.1) or math.clamp(v226 * 0.9, 0, 1), v227);
            local _, v228, v229 = v224:ToHSV();
            v224 = Color3.fromHSV(0.39, v228 < 0.08 and math.min(1, v228 + 0.1) or math.clamp(v228 * 0.9, 0, 1), v229);
            local _, v230, v231 = v225:ToHSV();
            v225 = Color3.fromHSV(0.39, v230 < 0.08 and math.min(1, v230 + 0.1) or math.clamp(v230 * 0.9, 0, 1), v231);
        end;

        Glow.Item.OutlineColor = v223:Lerp(v224, v222);
        Glow.Item.OutlineTransparency = 0.1;
        Glow.Item.FillColor = v225;
        Glow.Item.FillTransparency = 0.5 - v222 * 0.15;
    end;

    if p219 then
        p219 = p219:FindFirstChild("Torso") or (p219:FindFirstChild("UpperTorso") or p219:FindFirstChild("MainBody") or (p219:FindFirstChild("HumanoidRootPart") or p219.PrimaryPart));
    end;

    if not p219 or #p220.Loops == 0 then
        return;
    end;

    local os_clock_ret = os.clock();

    for _, v in ipairs(p220.Loops) do
        placeLoop(v, p219, p221, os_clock_ret);
    end;
end;

function v15.SoulKitWatch(u232) -- Line: 732
    -- upvalues: RunService (copy), GameSpeed (copy)
    u232.SoulStatuses = {};

    for _, v in ipairs({ "Enemies", "Allies" }) do
        task.spawn(function() -- Line: 735
            -- upvalues: v (copy), u232 (copy)
            local v233 = workspace:WaitForChild(v);
            v233.ChildAdded:Connect(function(p234) -- Line: 737
                -- upvalues: u232 (ref)
                u232:SoulStatusTrack(p234);
            end);

            for _, child in ipairs(v233:GetChildren()) do
                u232:SoulStatusTrack(child);
            end;
        end);
    end;

    local Players = game:GetService("Players");

    local function followPlayer(p235) -- Line: 746
        -- upvalues: u232 (copy)
        p235.CharacterAdded:Connect(function(p236) -- Line: 747
            -- upvalues: u232 (ref)
            u232:SoulStatusTrack(p236);
        end);

        if p235.Character then
            u232:SoulStatusTrack(p235.Character);
        end;
    end;

    for _, v in ipairs(Players:GetPlayers()) do
        v.CharacterAdded:Connect(function(p237) -- Line: 747
            -- upvalues: u232 (copy)
            u232:SoulStatusTrack(p237);
        end);

        if v.Character then
            u232:SoulStatusTrack(v.Character);
        end;
    end;

    Players.PlayerAdded:Connect(followPlayer);
    RunService.Heartbeat:Connect(function(p238) -- Line: 758
        -- upvalues: GameSpeed (ref), u232 (copy)
        local v239 = p238 * GameSpeed.Get();

        for i, v in pairs(u232.SoulStatuses) do
            if i.Parent then
                u232:SoulStatusStep(i, v, v239);
            else
                u232:SoulStatusClear(i, v);
            end;
        end;
    end);
end;

return v15;
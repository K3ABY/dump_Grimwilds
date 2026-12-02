-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = { 0.35, 2.791592653589793, 1.5707963267948966, 1 };
local u2 = { 0.36, 0.26, 0.44, 0.31 };
local Color3_fromRGB_ret = Color3.fromRGB(95, 165, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(235, 248, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 205, 255);
local v3 = {};

local function kit() -- Line: 31
    -- upvalues: FX (copy)
    return FX.Soul:FindFirstChild("Kit");
end;

local function lichModel(p4) -- Line: 35
    local v5;

    if p4 == nil then
        v5 = false;
    else
        v5 = p4:GetAttribute("LichSoul") == true and true or p4:GetAttribute("SoulChainLich") == true;
    end;

    return v5;
end;

local function kitFor(p6) -- Line: 39
    -- upvalues: FX (copy), kit (copy)
    local v7;

    if p6 == nil then
        v7 = false;
    else
        v7 = p6:GetAttribute("LichSoul") == true and true or p6:GetAttribute("SoulChainLich") == true;
    end;

    if v7 then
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

local function greenOf(p8) -- Line: 50
    local _, v9, v10 = p8:ToHSV();

    return Color3.fromHSV(0.39, v9 < 0.08 and math.min(1, v9 + 0.1) or math.clamp(v9 * 0.9, 0, 1), v10);
end;

local function bodyOf(p11) -- Line: 55
    if p11 then
        p11 = p11:FindFirstChild("Torso") or (p11:FindFirstChild("UpperTorso") or p11:FindFirstChild("MainBody") or (p11:FindFirstChild("HumanoidRootPart") or p11.PrimaryPart));
    end;

    return p11;
end;

local function holder(p12, p13, p14) -- Line: 59
    -- upvalues: FX (copy)
    local v15 = p14 or FX.Soul:FindFirstChild("Kit");

    if v15 then
        v15 = v15:FindFirstChild(p12);
    end;

    if not v15 then
        return nil;
    end;

    local v16 = v15:Clone();
    v16.Archivable = false;
    v16.Parent = workspace.Terrain;
    v16.WorldPosition = p13;

    return v16;
end;

local function burst(p17, p18) -- Line: 72
    for i, v in pairs(p18) do
        local v19 = p17:FindFirstChild(i);

        if v19 and v > 0 then
            v19:Emit(v);
        end;
    end;
end;

local function setRates(p20, p21) -- Line: 81
    for i, v in pairs(p21) do
        local v22 = p20:FindFirstChild(i);

        if v22 then
            v22.Rate = v;
        end;
    end;
end;

local function lanternPoint(p23) -- Line: 90
    if not p23 then
        return nil;
    end;

    for _, descendant in ipairs(p23:GetDescendants()) do
        if descendant.Name == "SoulCore" and descendant:IsA("Bone") then
            return descendant.TransformedWorldCFrame.Position;
        end;
    end;

    local v24 = p23:FindFirstChild("Left Arm");
    local v25 = v24 and v24.CFrame * Vector3.new(0, -1, 0);

    if not v25 then
        if p23 then
            v25 = p23:FindFirstChild("Torso") or (p23:FindFirstChild("UpperTorso") or p23:FindFirstChild("MainBody") or (p23:FindFirstChild("HumanoidRootPart") or p23.PrimaryPart));
        else
            v25 = p23;
        end;

        if v25 then
            if p23 then
                p23 = p23:FindFirstChild("Torso") or (p23:FindFirstChild("UpperTorso") or p23:FindFirstChild("MainBody") or (p23:FindFirstChild("HumanoidRootPart") or p23.PrimaryPart));
            end;

            v25 = p23.Position;
        end;
    end;

    return v25;
end;

local function groundBelow(p26, p27) -- Line: 103
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p27;
    local v28 = workspace:Raycast(p26, Vector3.new(0, -12, 0), RaycastParams_new_ret);

    return v28 and v28.Position or p26 - Vector3.new(0, 3, 0);
end;

function v3.SoulLash(p29, p30, u31) -- Line: 111
    -- upvalues: FX (copy), burst (copy), GameSpeed (copy), Debris (copy)
    if u31 then
        u31 = u31:FindFirstChild("Torso") or (u31:FindFirstChild("UpperTorso") or u31:FindFirstChild("MainBody") or (u31:FindFirstChild("HumanoidRootPart") or u31.PrimaryPart));
    end;

    if not u31 then
        return;
    end;

    local Position = u31.Position;
    local v32 = nil or FX.Soul:FindFirstChild("Kit");

    if v32 then
        v32 = v32:FindFirstChild("Hit");
    end;

    local u33;

    if v32 then
        u33 = v32:Clone();
        u33.Archivable = false;
        u33.Parent = workspace.Terrain;
        u33.WorldPosition = Position;
    else
        u33 = nil;
    end;

    if not u33 then
        return;
    end;

    burst(u33, {
        Slash = 1
    });
    GameSpeed.Delay(0.2, function() -- Line: 121
        -- upvalues: u33 (copy), u31 (copy), burst (ref)
        if u33.Parent then
            u33.WorldPosition = u31.Parent and u31.Position or u33.WorldPosition;
            burst(u33, {
                Burst = 1,
                Shards = 14,
                Smoke = 3
            });
        end;
    end);
    Debris:AddItem(u33, GameSpeed.Time(2.5));
end;

function v3.SoulGravelight(p34, u35, u36, p37, p38) -- Line: 130
    -- upvalues: FX (copy), lanternPoint (copy), setRates (copy), GameSpeed (copy), RunService (copy), burst (copy), Debris (copy)
    if u36 then
        u36 = u36:FindFirstChild("Torso") or (u36:FindFirstChild("UpperTorso") or u36:FindFirstChild("MainBody") or (u36:FindFirstChild("HumanoidRootPart") or u36.PrimaryPart));
    end;

    local v39 = FX.Soul:FindFirstChild("Kit") and FX.Soul:FindFirstChild("Kit"):FindFirstChild("Gather");

    if not (u36 and (v39 and u35)) then
        return;
    end;

    local u40 = p37 or 1.18;
    local u41 = p38 or 0.26;
    local u42 = v39:Clone();
    u42.Archivable = false;
    u42.Position = lanternPoint(u35) or u36.Position;
    u42.Parent = workspace;
    setRates(u42, {
        Motes = 60
    });
    setRates(u42.Glow, {
        Halo = 20,
        Core = 20
    });
    local u43 = GameSpeed.Clock();
    local u44 = nil;
    local u45 = {};
    local u46 = {};
    local u47 = false;
    u44 = RunService.Heartbeat:Connect(function() -- Line: 148
        -- upvalues: GameSpeed (ref), u43 (copy), lanternPoint (ref), u35 (copy), u42 (copy), u40 (ref), setRates (ref), u45 (copy), u46 (ref), FX (ref), u36 (copy), u41 (ref), u47 (ref), burst (ref), Debris (ref), u44 (ref)
        local v48 = GameSpeed.Clock() - u43;
        local v49 = lanternPoint(u35);

        if v49 then
            u42.Position = v49;
        end;

        if u40 - 0.15 <= v48 and u42.Motes.Rate > 0 then
            setRates(u42, {
                Motes = 0
            });
        end;

        if u40 <= v48 and #u45 == 0 then
            local Attachment = Instance.new("Attachment");
            Attachment.Archivable = false;
            Attachment.Parent = workspace.Terrain;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Archivable = false;
            Attachment2.Parent = workspace.Terrain;
            u46 = { Attachment, Attachment2 };

            for _, v in ipairs({ "GraveOuter", "Grave" }) do
                local v50 = FX.Soul:FindFirstChild("Kit").Beams[v]:Clone();
                v50.Archivable = false;
                v50.Attachment0 = Attachment;
                v50.Attachment1 = Attachment2;
                v50.Parent = workspace.Terrain;
                table.insert(u45, {
                    Beam = v50,
                    Width = v50.Width0,
                    Base = v50.Transparency.Keypoints[1].Value
                });
            end;
        end;

        if #u46 == 2 then
            u46[1].WorldPosition = v49 or u46[1].WorldPosition;
            u46[2].WorldPosition = u36.Parent and u36.Position or u46[2].WorldPosition;
            local v51 = math.clamp((v48 - u40) / 0.08, 0, 1) * (1 - math.clamp((v48 - u40 - u41 - 0.15) / 0.15, 0, 1));

            for _, v in ipairs(u45) do
                local v52 = v.Width * (math.sin(v48 * 40) * 0.15 + 0.85) * v51;
                v.Beam.Width0 = v52;
                v.Beam.Width1 = v52;
                v.Beam.Transparency = NumberSequence.new(1 - (1 - v.Base) * v51);
            end;
        end;

        if u40 + u41 <= v48 and not u47 then
            u47 = true;
            setRates(u42.Glow, {
                Halo = 0,
                Core = 0
            });
            local v53 = u36.Parent and u36.Position or u42.Position;
            local v54 = nil or FX.Soul:FindFirstChild("Kit");

            if v54 then
                v54 = v54:FindFirstChild("Hit");
            end;

            local v55;

            if v54 then
                v55 = v54:Clone();
                v55.Archivable = false;
                v55.Parent = workspace.Terrain;
                v55.WorldPosition = v53;
            else
                v55 = nil;
            end;

            if v55 then
                burst(v55, {
                    Burst = 1,
                    Shards = 12
                });
                Debris:AddItem(v55, GameSpeed.Time(2));
            end;

            local v56 = u36.Parent and u36.Position or u42.Position;
            local v57 = nil or FX.Soul:FindFirstChild("Kit");

            if v57 then
                v57 = v57:FindFirstChild("Drain");
            end;

            local u58;

            if v57 then
                u58 = v57:Clone();
                u58.Archivable = false;
                u58.Parent = workspace.Terrain;
                u58.WorldPosition = v56;
            else
                u58 = nil;
            end;

            if u58 then
                setRates(u58, {
                    Motes = 5
                });
                GameSpeed.Delay(1.5, function() -- Line: 196
                    -- upvalues: setRates (ref), u58 (copy)
                    setRates(u58, {
                        Motes = 0
                    });
                end);
                Debris:AddItem(u58, GameSpeed.Time(3.2));
            end;
        end;

        if u40 + u41 + 0.15 + 0.15 <= v48 then
            u44:Disconnect();

            for _, v in ipairs(u45) do
                v.Beam:Destroy();
            end;

            for _, v in ipairs(u46) do
                v:Destroy();
            end;

            Debris:AddItem(u42, GameSpeed.Time(0.6));
        end;
    end);
end;

function v3.SoulRaiseBurst(p59, p60, p61) -- Line: 215
    -- upvalues: FX (copy), burst (copy), GameSpeed (copy), setRates (copy), Debris (copy)
    local HumanoidRootPart = p60:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return;
    end;

    local Position = HumanoidRootPart.Position;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p60 };
    local v62 = workspace:Raycast(Position, Vector3.new(0, -12, 0), RaycastParams_new_ret);
    local v63 = (v62 and v62.Position or Position - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
    local v64 = nil or FX.Soul:FindFirstChild("Kit");

    if v64 then
        v64 = v64:FindFirstChild("Ground");
    end;

    local u65;

    if v64 then
        u65 = v64:Clone();
        u65.Archivable = false;
        u65.Parent = workspace.Terrain;
        u65.WorldPosition = v63;
    else
        u65 = nil;
    end;

    if not u65 then
        return;
    end;

    burst(u65, {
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
        GameSpeed.Delay(v[1], function() -- Line: 228
            -- upvalues: u65 (copy), setRates (ref), v (copy)
            if u65.Parent then
                setRates(u65, v[2]);
            end;
        end);
    end;

    Debris:AddItem(u65, GameSpeed.Time(3));

    if p61 then
        p61.Sink = 2.5;
        p61.Fade = 1;
        p61.RaiseClock = 0;
    end;
end;

function v3.SoulSnuffBurst(p66, u67, p68) -- Line: 242
    -- upvalues: FX (copy), GameSpeed (copy), setRates (copy), burst (copy), Debris (copy), RunService (copy)
    if u67 then
        u67 = u67:FindFirstChild("Torso") or (u67:FindFirstChild("UpperTorso") or u67:FindFirstChild("MainBody") or (u67:FindFirstChild("HumanoidRootPart") or u67.PrimaryPart));
    end;

    if not u67 or p68 and p68.Snuffing then
        return;
    end;

    if p68 then
        p68.Snuffing = 0;
    end;

    local u69 = {};

    for _, v in ipairs({ Vector3.new(0, 1.4, 0), Vector3.new(0, 0, 0), Vector3.new(0, -1.6, 0) }) do
        local v70 = u67.CFrame * v;
        local v71 = nil or FX.Soul:FindFirstChild("Kit");

        if v71 then
            v71 = v71:FindFirstChild("Body");
        end;

        local v72;

        if v71 then
            v72 = v71:Clone();
            v72.Archivable = false;
            v72.Parent = workspace.Terrain;
            v72.WorldPosition = v70;
        else
            v72 = nil;
        end;

        if v72 then
            table.insert(u69, {
                Item = v72,
                Offset = v
            });
        end;
    end;

    GameSpeed.Delay(0.35, function() -- Line: 257
        -- upvalues: u69 (copy), setRates (ref), burst (ref)
        for _, v in ipairs(u69) do
            setRates(v.Item, {
                Unravel = 12,
                Sparks = 14
            });
            burst(v.Item, {
                Flare = v.Offset.Y == 0 and 1 or 0
            });
        end;
    end);
    GameSpeed.Delay(1.0499999999999998, function() -- Line: 263
        -- upvalues: u69 (copy), setRates (ref), burst (ref), Debris (ref), GameSpeed (ref)
        for _, v in ipairs(u69) do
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
    local u73 = GameSpeed.Clock();
    local u74 = nil;
    u74 = RunService.Heartbeat:Connect(function() -- Line: 272
        -- upvalues: GameSpeed (ref), u73 (copy), u67 (copy), u74 (ref), u69 (copy)
        if GameSpeed.Clock() - u73 > 1.0499999999999998 or not u67.Parent then
            u74:Disconnect();

            return;
        end;

        for _, v in ipairs(u69) do
            if v.Item.Parent then
                v.Item.WorldPosition = u67.CFrame * v.Offset;
            end;
        end;
    end);
end;

function v3.SoulEmpower(p75, u76, u77, p78) -- Line: 286
    -- upvalues: GameSpeed (copy), lanternPoint (copy), FX (copy), setRates (copy), RunService (copy), Debris (copy), burst (copy)
    local u79;

    if u77 then
        u79 = u77:FindFirstChild("Torso") or (u77:FindFirstChild("UpperTorso") or u77:FindFirstChild("MainBody") or (u77:FindFirstChild("HumanoidRootPart") or u77.PrimaryPart));
    else
        u79 = u77;
    end;

    if not (u76 and u79) then
        return;
    end;

    local v80 = p78 or 0.6;
    local math_max_ret = math.max(0, v80 - 0.45 - 0.16);

    for i = 0, 2 do
        GameSpeed.Delay(math_max_ret + i * 0.08, function() -- Line: 294
            -- upvalues: lanternPoint (ref), u76 (copy), u79 (copy), FX (ref), setRates (ref), i (copy), GameSpeed (ref), RunService (ref), Debris (ref)
            local v81 = lanternPoint(u76) or u79.Position;
            local v82 = nil or FX.Soul:FindFirstChild("Kit");
            local v83 = v82 and v82:FindFirstChild("Comet");
            local u84;

            if v83 then
                u84 = v83:Clone();
                u84.Archivable = false;
                u84.Parent = workspace.Terrain;
                u84.WorldPosition = v81;
            else
                u84 = nil;
            end;

            if not u84 then
                return;
            end;

            setRates(u84, {
                Trail = 80
            });
            local u85 = (i - 1) * 0.8;
            local u86 = GameSpeed.Clock();
            local u87 = nil;
            u87 = RunService.Heartbeat:Connect(function() -- Line: 303
                -- upvalues: GameSpeed (ref), u86 (copy), lanternPoint (ref), u76 (ref), u84 (copy), u79 (ref), u85 (copy), u87 (ref), setRates (ref), Debris (ref)
                local v88 = (GameSpeed.Clock() - u86) / 0.45;
                local math_clamp_ret = math.clamp(v88, 0, 1);
                local v89 = lanternPoint(u76) or u84.WorldPosition;
                local v90 = u79.Parent and u79.Position or u84.WorldPosition;
                local v91 = (v89 + v90) / 2 + Vector3.new(0, 1.4, 0) + (v90 - v89):Cross(Vector3.new(0, 1, 0)).Unit * u85;
                u84.WorldPosition = v89:Lerp(v91, math_clamp_ret):Lerp(v91:Lerp(v90, math_clamp_ret), math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));

                if math_clamp_ret >= 1 then
                    u87:Disconnect();
                    setRates(u84, {
                        Trail = 0
                    });
                    Debris:AddItem(u84, GameSpeed.Time(0.5));
                end;
            end);
        end);
        local _ = i;
    end;

    GameSpeed.Delay(v80, function() -- Line: 319
        -- upvalues: u79 (copy), FX (ref), burst (ref), setRates (ref), GameSpeed (ref), RunService (ref), Debris (ref), u77 (copy)
        if not u79.Parent then
            return;
        end;

        local Position = u79.Position;
        local v92 = nil or FX.Soul:FindFirstChild("Kit");
        local v93 = v92 and v92:FindFirstChild("Body");
        local u94;

        if v93 then
            u94 = v93:Clone();
            u94.Archivable = false;
            u94.Parent = workspace.Terrain;
            u94.WorldPosition = Position;
        else
            u94 = nil;
        end;

        if u94 then
            burst(u94, {
                Flare = 1
            });
            setRates(u94, {
                Fire = 40,
                FireCore = 30,
                Sparks = 30
            });
            local u95 = GameSpeed.Clock();
            local u96 = nil;
            u96 = RunService.Heartbeat:Connect(function() -- Line: 329
                -- upvalues: u79 (ref), u94 (copy), GameSpeed (ref), u95 (copy), u96 (ref), setRates (ref), Debris (ref)
                if u79.Parent then
                    u94.WorldPosition = u79.Position;
                end;

                if GameSpeed.Clock() - u95 > 0.6 then
                    u96:Disconnect();
                    setRates(u94, {
                        Fire = 0,
                        FireCore = 0,
                        Sparks = 0
                    });
                    Debris:AddItem(u94, GameSpeed.Time(1.5));
                end;
            end);
        end;

        local Position2 = (u77:FindFirstChild("HumanoidRootPart") or u79).Position;
        local v97 = { u77 };
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = v97;
        local v98 = workspace:Raycast(Position2, Vector3.new(0, -12, 0), RaycastParams_new_ret);
        local v99 = (v98 and v98.Position or Position2 - Vector3.new(0, 3, 0)) + Vector3.new(0, 0.05, 0);
        local v100 = nil or FX.Soul:FindFirstChild("Kit");

        if v100 then
            v100 = v100:FindFirstChild("Ground");
        end;

        local v101;

        if v100 then
            v101 = v100:Clone();
            v101.Archivable = false;
            v101.Parent = workspace.Terrain;
            v101.WorldPosition = v99;
        else
            v101 = nil;
        end;

        if v101 then
            burst(v101, {
                Ring = 1
            });
            Debris:AddItem(v101, GameSpeed.Time(2));
        end;
    end);
end;

local function decodeEffects(p102) -- Line: 349
    -- upvalues: HttpService (copy)
    local Attribute = p102:GetAttribute("Effects");

    if type(Attribute) ~= "string" or Attribute == "" then
        return {};
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, Attribute);

    return not (success and (type(result) == "table" and result)) and {} or result;
end;

local function stacksOf(p103, p104) -- Line: 358
    local v105 = p103[p104];

    return type(v105) == "table" and (tonumber(v105.Stacks) or 1) or 0;
end;

local function chainIgnore(p106) -- Line: 366
    local v107 = { p106, workspace.Terrain };

    for _, v in ipairs({ "Enemies", "Allies", "SoulWardenFX", "SoulChains" }) do
        local v108 = workspace:FindFirstChild(v);

        if v108 then
            table.insert(v107, v108);
        end;
    end;

    for _, v in ipairs(game.Players:GetPlayers()) do
        if v.Character then
            table.insert(v107, v.Character);
        end;
    end;

    return v107;
end;

local function chainFolder() -- Line: 382
    local SoulChains = workspace:FindFirstChild("SoulChains");

    if not SoulChains then
        SoulChains = Instance.new("Folder");
        SoulChains.Name = "SoulChains";
        SoulChains.Archivable = false;
        SoulChains.Parent = workspace;
    end;

    return SoulChains;
end;

local function chainCurve(u109, u110, p111, p112, p113) -- Line: 393
    local u114 = (u109 + u110) / 2 + Vector3.new(0, p111, 0) + p113 * p112;

    return function(p115) -- Line: 395
        -- upvalues: u109 (copy), u114 (copy), u110 (copy)
        local v116 = 1 - p115;

        return u109 * v116 * v116 + u114 * 2 * v116 * p115 + u110 * p115 * p115;
    end;
end;

local u117 = nil;

local function boneChain(p118) -- Line: 403
    local Link01 = p118:FindFirstChild("Link01");
    local v119 = {};

    while Link01 do
        table.insert(v119, Link01);
        Link01 = Link01:FindFirstChildOfClass("Bone");
    end;

    return v119;
end;

local function restOf(p120) -- Line: 413
    -- upvalues: u117 (ref), boneChain (copy)
    if u117 then
        return u117;
    end;

    local v121 = boneChain(p120);
    local WorldPosition = v121[1].WorldPosition;
    local Unit = (v121[#v121].WorldPosition - WorldPosition).Unit;
    local v122 = Unit:Cross(Vector3.new(0, 1, 0));

    if v122.Magnitude < 0.01 then
        v122 = Unit:Cross(Vector3.new(1, 0, 0));
    end;

    local Unit2 = v122.Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(WorldPosition, Unit2, Unit);
    u117 = {
        Span = (v121[#v121].WorldPosition - WorldPosition).Magnitude,
        Part = CFrame_fromMatrix_ret:ToObjectSpace(p120.CFrame),
        Bones = {}
    };

    for i, v in ipairs(v121) do
        u117.Bones[i] = {
            Along = (v.WorldPosition - WorldPosition):Dot(Unit),
            Offset = CFrame.fromMatrix(v.WorldPosition, Unit2, Unit):ToObjectSpace(v.WorldCFrame)
        };
    end;

    u117.Span = math.max(u117.Span, u117.Bones[#u117.Bones].Along);

    return u117;
end;

local function emitAll(p123) -- Line: 434
    -- upvalues: GameSpeed (copy)
    for _, child in ipairs(p123:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            local u124 = child:GetAttribute("EmitCount") or 5;
            task.delay(GameSpeed.Time(child:GetAttribute("EmitDelay") or 0), function() -- Line: 438
                -- upvalues: child (copy), u124 (copy)
                if child.Parent then
                    child:Emit(u124);
                end;
            end);
        end;
    end;
end;

local function makeLoop(p125, p126, p127) -- Line: 447
    -- upvalues: FX (copy), u1 (copy), chainIgnore (copy), u2 (copy), restOf (copy), boneChain (copy), burst (copy), Debris (copy), GameSpeed (copy)
    local v128;

    if p125 then
        v128 = p125:FindFirstChild("Torso") or (p125:FindFirstChild("UpperTorso") or p125:FindFirstChild("MainBody") or (p125:FindFirstChild("HumanoidRootPart") or p125.PrimaryPart));
    else
        v128 = p125;
    end;

    local v129 = {
        Age = 0,
        Segments = {},
        Phase = math.random() * 3.141592653589793 * 2,
        Slot = p126
    };
    local v130;

    if p125 == nil then
        v130 = false;
    else
        v130 = p125:GetAttribute("LichSoul") == true and true or p125:GetAttribute("SoulChainLich") == true;
    end;

    local v131;

    if v130 then
        v131 = FX:FindFirstChild("SoulLich");

        if v131 then
            v131 = v131:FindFirstChild("Kit");
        end;

        if not v131 then
            v131 = FX.Soul:FindFirstChild("Kit");
        end;
    else
        v131 = FX.Soul:FindFirstChild("Kit");
    end;

    local v132;

    if v131 then
        v132 = v131:FindFirstChild("Chain3D");
    else
        v132 = v131;
    end;

    if not (v128 and v132) then
        return v129;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v133 = workspace_CurrentCamera and ((workspace_CurrentCamera.CFrame.Position - v128.Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 1)) or Vector3.new(0, 0, 1);
    local v134 = v133.Magnitude > 0.01 and v133.Unit or Vector3.new(0, 0, 1);
    local v135 = v134:Cross(Vector3.new(0, 1, 0));
    local v136 = u1[(p126 - 1) % #u1 + 1] + (math.random() - 0.5) * 0.25;
    local Unit = (v135 * math.cos(v136) + v134 * math.sin(v136)).Unit;
    local v137 = p127 and (p127.Radius or 1.7) or 1.7;
    local v138 = p127 and p127.Height or 5;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = chainIgnore(p125);
    local v139 = v128.Position + Unit * (v137 + 1.3) + Vector3.new(0, 2, 0);
    local v140 = workspace:Raycast(v139, Vector3.new(0, -14, 0), RaycastParams_new_ret);
    v129.Anchor = (v140 and v140.Position or v139 - Vector3.new(0, v138 * 0.5 + 2, 0)) - Vector3.new(0, 0.3, 0);
    local v141 = v128.Position + Unit * v137 * 0.4;
    local v142 = u2[(p126 - 1) % #u2 + 1] * math.min(v138, 6);
    local v143 = v141 + Vector3.new(0, v142, 0);
    v129.Contact = v128.CFrame:PointToObjectSpace(v143);
    v129.Side = v135 * (p126 % 2 == 0 and -1 or 1);
    local v144 = restOf(v132.ChainSegment);
    local math_floor_ret = math.floor((v143 - v129.Anchor).Magnitude / v144.Span + 0.5);

    for i = 1, math.clamp(math_floor_ret, 1, 6) do
        local v145 = v132.ChainSegment:Clone();
        v145.Archivable = false;
        v145.Anchored = true;
        v145.CanCollide = false;
        v145.CanQuery = false;
        v145.CanTouch = false;
        v145.CFrame = CFrame.new(v129.Anchor);
        local SoulChains = workspace:FindFirstChild("SoulChains");

        if not SoulChains then
            SoulChains = Instance.new("Folder");
            SoulChains.Name = "SoulChains";
            SoulChains.Archivable = false;
            SoulChains.Parent = workspace;
        end;

        v145.Parent = SoulChains;
        v129.Segments[i] = {
            Part = v145,
            Bones = boneChain(v145)
        };
        local _ = i;
    end;

    local v146 = v132.ChainHead:Clone();
    v146.Archivable = false;
    v146.Anchored = true;
    v146.CanCollide = false;
    v146.CanQuery = false;
    v146.CanTouch = false;
    v146.CFrame = CFrame.new(v129.Anchor);
    local SoulChains = workspace:FindFirstChild("SoulChains");

    if not SoulChains then
        SoulChains = Instance.new("Folder");
        SoulChains.Name = "SoulChains";
        SoulChains.Archivable = false;
        SoulChains.Parent = workspace;
    end;

    v146.Parent = SoulChains;
    v129.Head = v146;
    local v147 = v129.Anchor + Vector3.new(0, 0.1, 0);
    local v148 = v131 or FX.Soul:FindFirstChild("Kit");

    if v148 then
        v148 = v148:FindFirstChild("Ground");
    end;

    local v149;

    if v148 then
        v149 = v148:Clone();
        v149.Archivable = false;
        v149.Parent = workspace.Terrain;
        v149.WorldPosition = v147;
    else
        v149 = nil;
    end;

    if v149 then
        burst(v149, {
            Ring = 1,
            Tongues = 10,
            Sparks = 10,
            Column = 2
        });
        Debris:AddItem(v149, GameSpeed.Time(2));
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v129.Anchor + Vector3.new(0, 0.35, 0);
    v129.Seep = Attachment;
    local Tongues = v131.Ground:FindFirstChild("Tongues");

    if Tongues then
        local v150 = Tongues:Clone();
        v150.Rate = 6;
        v150.Parent = Attachment;
        v129.SeepEmitter = v150;
    end;

    return v129;
end;

local function dropLoop(p151) -- Line: 514
    -- upvalues: TweenService (copy), GameSpeed (copy), Debris (copy), emitAll (copy)
    for i, v in ipairs(p151.Segments or {}) do
        local Part = v.Part;

        if Part.Parent then
            TweenService:Create(Part, TweenInfo.new(GameSpeed.Time(0.3 + i * 0.05), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
            Debris:AddItem(Part, GameSpeed.Time(0.8));
        end;
    end;

    local Head = p151.Head;

    if Head and Head.Parent then
        for _, descendant in ipairs(Head:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                descendant.Enabled = false;
            end;
        end;

        local CrystalShatter = Head:FindFirstChild("CrystalShatter");

        if CrystalShatter and p151.Stuck then
            emitAll(CrystalShatter);
        end;

        Debris:AddItem(Head, GameSpeed.Time(2.5));
    end;

    if p151.SeepEmitter then
        p151.SeepEmitter.Rate = 0;
    end;

    if p151.Seep then
        Debris:AddItem(p151.Seep, GameSpeed.Time(1.5));
    end;
end;

local function placeLoop(p152, p153, p154, p155) -- Line: 543
    -- upvalues: u117 (ref), emitAll (copy)
    p152.Age = p152.Age + p154;
    local Segments = p152.Segments;

    if #Segments == 0 or not u117 then
        return;
    end;

    local u156 = p153.CFrame:PointToWorldSpace(p152.Contact);
    local math_clamp_ret = math.clamp(p152.Age / 0.3, 0, 1);
    local v157 = 1 - (1 - math_clamp_ret) ^ 3;
    local v158 = math.sin(p155 * 2.6 * 0.6 + p152.Phase) * 0.3;
    local Anchor = p152.Anchor;
    local v159 = (1 - v157) * 1.8 + 0.35 + math.sin(p155 * 2.6 * 0.45 + p152.Phase) * 0.18;
    local Side = p152.Side;
    local u160 = (Anchor + u156) / 2 + Vector3.new(0, v159, 0) + Side * v158;

    local function v163(p161) -- Line: 395
        -- upvalues: Anchor (copy), u160 (copy), u156 (copy)
        local v162 = 1 - p161;

        return Anchor * v162 * v162 + u160 * 2 * v162 * p161 + u156 * p161 * p161;
    end;

    local v164 = (u156 - p152.Anchor).Unit:Cross(p152.Side);
    local u165 = { v163(0) };
    local u166 = { 0 };

    for i = 1, 16 do
        local v167 = i / 16;
        local v168 = math.sin(3.141592653589793 * v167) * 0.22;
        u165[i + 1] = v163(v167) + p152.Side * v168 * math.sin(p155 * 2.6 - v167 * 7 + p152.Phase) + v164 * v168 * 0.6 * math.cos(p155 * 2.6 * 0.8 - v167 * 7 + p152.Phase);
        u166[i + 1] = u166[i] + (u165[i + 1] - u165[i]).Magnitude;
        local _ = i;
    end;

    local u169 = u166[#u166];
    local v170 = u169 * (1 - v157);
    local v171 = u169 / #Segments;
    local v172 = v171 / u117.Span;

    local function frameAt(p173) -- Line: 565
        -- upvalues: u169 (copy), u166 (copy), u165 (copy)
        local math_clamp_ret2 = math.clamp(p173, 0, u169);
        local v174 = 1;

        while v174 < 16 and u166[v174 + 1] < math_clamp_ret2 do
            v174 = v174 + 1;
        end;

        local v175 = u166[v174 + 1] - u166[v174];
        local v176 = v175 > 0 and ((math_clamp_ret2 - u166[v174]) / v175 or 0) or 0;
        local v177 = u165[v174 + 1] - u165[v174];
        local v178 = v177.Magnitude > 0.001 and v177.Unit or Vector3.new(0, 1, 0);
        local v179 = v178:Cross(Vector3.new(0, 1, 0));

        if v179.Magnitude < 0.01 then
            v179 = v178:Cross(Vector3.new(1, 0, 0));
        end;

        return CFrame.fromMatrix(u165[v174]:Lerp(u165[v174 + 1], v176), v179.Unit, v178);
    end;

    for i, v in ipairs(Segments) do
        local v180 = (i - 1) * v171 - v170;
        v.Part.CFrame = frameAt(v180) * u117.Part;

        for i2, v2 in ipairs(v.Bones) do
            local v181 = u117.Bones[i2];
            v2.WorldCFrame = frameAt(v180 + v181.Along * v172) * v181.Offset;
        end;
    end;

    if p152.Head then
        p152.Head.CFrame = frameAt(u169 - v170);
    end;

    if math_clamp_ret >= 1 and not p152.Stuck then
        p152.Stuck = true;
        local v182 = p152.Head and p152.Head:FindFirstChild("Impact");

        if v182 then
            emitAll(v182);
        end;
    end;
end;

function v3.SoulStatusClear(p183, p184, p185) -- Line: 604
    -- upvalues: dropLoop (copy)
    for _, v in ipairs(p185.Loops) do
        dropLoop(v);
    end;

    p185.Loops = {};

    if p185.Ash then
        p185.Ash:Destroy();
        p185.Ash = nil;
    end;

    if p185.Aura then
        p185.Aura:Destroy();
        p185.Aura = nil;
    end;

    p185.Glow = nil;
    p183.SoulStatuses[p184] = nil;
end;

function v3.SoulStatusRelease(p186, p187) -- Line: 621
    -- upvalues: dropLoop (copy)
    local v188 = p186.SoulStatuses and p186.SoulStatuses[p187];

    if not v188 then
        return;
    end;

    for _, v in ipairs(v188.Loops) do
        v.Stuck = true;
        dropLoop(v);
    end;

    v188.Loops = {};
end;

function v3.SoulStatusRefresh(p189, p190) -- Line: 633
    -- upvalues: decodeEffects (copy), makeLoop (copy), dropLoop (copy), FX (copy), setRates (copy), Debris (copy), GameSpeed (copy)
    local v191 = p189.SoulStatuses[p190];

    if not v191 then
        return;
    end;

    local v192;

    if p190 then
        v192 = p190:FindFirstChild("Torso") or (p190:FindFirstChild("UpperTorso") or p190:FindFirstChild("MainBody") or (p190:FindFirstChild("HumanoidRootPart") or p190.PrimaryPart));
    else
        v192 = p190;
    end;

    local v193 = (p190:GetAttribute("Health") or 1) > 0;

    if not v192 then
        if not v193 then
            p189:SoulStatusRelease(p190);
        end;

        return;
    end;

    local v194 = decodeEffects(p190);
    local v195;

    if v193 then
        local SoulChain = v194.SoulChain;
        local v196 = type(SoulChain) == "table" and (tonumber(SoulChain.Stacks) or 1) or 0;
        v195 = math.clamp(v196, 0, 3) or 0;
    else
        v195 = 0;
    end;

    while #v191.Loops < v195 do
        local Loops = v191.Loops;
        local v197 = makeLoop(p190, #v191.Loops + 1, v191);
        table.insert(Loops, v197);
    end;

    while v195 < #v191.Loops do
        dropLoop(table.remove(v191.Loops));
    end;

    local v198;

    if v193 then
        local Withering = v194.Withering;
        v198 = type(Withering) == "table" and (tonumber(Withering.Stacks) or 1) or 0 or 0;
    else
        v198 = 0;
    end;

    if v198 > 0 and not v191.Ash then
        local v199 = FX.Soul:FindFirstChild("Kit").Wither.Ash:Clone();
        v199.Name = "WitherAsh";
        v199.Archivable = false;
        v199.Parent = v192;
        v191.Ash = v199;
    end;

    if v191.Ash then
        v191.Ash.Rate = v198 * 3;
    end;

    local v200 = v193 and p190:GetAttribute("SoulModel");

    if v200 then
        local Empowered = v194.Empowered;
        v200 = (type(Empowered) == "table" and (tonumber(Empowered.Stacks) or 1) or 0) > 0;
    end;

    if v200 and not v191.Aura then
        local v201;

        if p190 == nil then
            v201 = false;
        else
            v201 = p190:GetAttribute("LichSoul") == true and true or p190:GetAttribute("SoulChainLich") == true;
        end;

        local v202;

        if v201 then
            v202 = FX:FindFirstChild("SoulLich");

            if v202 then
                v202 = v202:FindFirstChild("Kit");
            end;

            if not v202 then
                v202 = FX.Soul:FindFirstChild("Kit");
            end;
        else
            v202 = FX.Soul:FindFirstChild("Kit");
        end;

        local v203 = v202.Aura:Clone();
        v203.Archivable = false;
        v203.Parent = v192;
        setRates(v203, {
            Fire = 14,
            FireCore = 7,
            Sparks = 10
        });
        v191.Aura = v203;
        local SoulGlow = p190:FindFirstChild("SoulGlow");

        if SoulGlow then
            local v204 = {
                Clock = 0,
                Item = SoulGlow,
                OutlineColor = SoulGlow.OutlineColor,
                OutlineTransparency = SoulGlow.OutlineTransparency,
                FillColor = SoulGlow.FillColor,
                FillTransparency = SoulGlow.FillTransparency
            };
            local v205;

            if p190 == nil then
                v205 = false;
            else
                v205 = p190:GetAttribute("LichSoul") == true and true or p190:GetAttribute("SoulChainLich") == true;
            end;

            v204.Lich = v205;
            v191.Glow = v204;
        end;
    elseif not v200 and v191.Aura then
        local Aura = v191.Aura;
        v191.Aura = nil;
        setRates(Aura, {
            Fire = 0,
            FireCore = 0,
            Sparks = 0
        });
        Debris:AddItem(Aura, GameSpeed.Time(1));

        if v191.Glow then
            local Glow = v191.Glow;
            v191.Glow = nil;

            if Glow.Item.Parent then
                Glow.Item.OutlineColor = Glow.OutlineColor;
                Glow.Item.OutlineTransparency = Glow.OutlineTransparency;
                Glow.Item.FillColor = Glow.FillColor;
                Glow.Item.FillTransparency = Glow.FillTransparency;
            end;
        end;
    end;

    local ExtentsSize = p190:GetExtentsSize();
    local v206 = math.max(ExtentsSize.X, ExtentsSize.Z) * 0.42;
    v191.Radius = math.clamp(v206, 1.2, 4);
    v191.Height = math.clamp(ExtentsSize.Y, 2, 10);
end;

function v3.SoulStatusTrack(u207, u208) -- Line: 697
    if not u208:IsA("Model") or u207.SoulStatuses[u208] then
        return;
    end;

    u207.SoulStatuses[u208] = {
        Loops = {}
    };
    u208:GetAttributeChangedSignal("Effects"):Connect(function() -- Line: 702
        -- upvalues: u207 (copy), u208 (copy)
        u207:SoulStatusRefresh(u208);
    end);
    u208:GetAttributeChangedSignal("Health"):Connect(function() -- Line: 705
        -- upvalues: u207 (copy), u208 (copy)
        u207:SoulStatusRefresh(u208);
    end);
    task.defer(function() -- Line: 708
        -- upvalues: u207 (copy), u208 (copy)
        u207:SoulStatusRefresh(u208);
    end);
end;

function v3.SoulStatusStep(p209, p210, p211, p212) -- Line: 713
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), placeLoop (copy)
    if p211.Glow and p211.Glow.Item.Parent then
        local Glow = p211.Glow;
        Glow.Clock = Glow.Clock + p212;
        local v213 = math.sin(Glow.Clock * 5) * 0.5 + 0.5;
        local v214 = Color3_fromRGB_ret;
        local v215 = Color3_fromRGB_ret2;
        local v216 = Color3_fromRGB_ret3;

        if Glow.Lich then
            local _, v217, v218 = v214:ToHSV();
            v214 = Color3.fromHSV(0.39, v217 < 0.08 and math.min(1, v217 + 0.1) or math.clamp(v217 * 0.9, 0, 1), v218);
            local _, v219, v220 = v215:ToHSV();
            v215 = Color3.fromHSV(0.39, v219 < 0.08 and math.min(1, v219 + 0.1) or math.clamp(v219 * 0.9, 0, 1), v220);
            local _, v221, v222 = v216:ToHSV();
            v216 = Color3.fromHSV(0.39, v221 < 0.08 and math.min(1, v221 + 0.1) or math.clamp(v221 * 0.9, 0, 1), v222);
        end;

        Glow.Item.OutlineColor = v214:Lerp(v215, v213);
        Glow.Item.OutlineTransparency = 0.1;
        Glow.Item.FillColor = v216;
        Glow.Item.FillTransparency = 0.5 - v213 * 0.15;
    end;

    if p210 then
        p210 = p210:FindFirstChild("Torso") or (p210:FindFirstChild("UpperTorso") or p210:FindFirstChild("MainBody") or (p210:FindFirstChild("HumanoidRootPart") or p210.PrimaryPart));
    end;

    if not p210 or #p211.Loops == 0 then
        return;
    end;

    local os_clock_ret = os.clock();

    for _, v in ipairs(p211.Loops) do
        placeLoop(v, p210, p212, os_clock_ret);
    end;
end;

function v3.SoulKitWatch(u223) -- Line: 737
    -- upvalues: RunService (copy), GameSpeed (copy)
    u223.SoulStatuses = {};

    for _, v in ipairs({ "Enemies", "Allies" }) do
        task.spawn(function() -- Line: 740
            -- upvalues: v (copy), u223 (copy)
            local v224 = workspace:WaitForChild(v);
            v224.ChildAdded:Connect(function(p225) -- Line: 742
                -- upvalues: u223 (ref)
                u223:SoulStatusTrack(p225);
            end);

            for _, child in ipairs(v224:GetChildren()) do
                u223:SoulStatusTrack(child);
            end;
        end);
    end;

    local Players = game:GetService("Players");

    local function followPlayer(p226) -- Line: 751
        -- upvalues: u223 (copy)
        p226.CharacterAdded:Connect(function(p227) -- Line: 752
            -- upvalues: u223 (ref)
            u223:SoulStatusTrack(p227);
        end);

        if p226.Character then
            u223:SoulStatusTrack(p226.Character);
        end;
    end;

    for _, v in ipairs(Players:GetPlayers()) do
        v.CharacterAdded:Connect(function(p228) -- Line: 752
            -- upvalues: u223 (copy)
            u223:SoulStatusTrack(p228);
        end);

        if v.Character then
            u223:SoulStatusTrack(v.Character);
        end;
    end;

    Players.PlayerAdded:Connect(followPlayer);
    RunService.Heartbeat:Connect(function(p229) -- Line: 763
        -- upvalues: GameSpeed (ref), u223 (copy)
        local v230 = p229 * GameSpeed.Get();

        for i, v in pairs(u223.SoulStatuses) do
            if i.Parent then
                u223:SoulStatusStep(i, v, v230);
            else
                u223:SoulStatusClear(i, v);
            end;
        end;
    end);
end;

return v3;
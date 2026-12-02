-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
Color3.fromRGB(150, 236, 206);
local Color3_fromRGB_ret = Color3.fromRGB(40, 54, 52);
local Color3_fromRGB_ret2 = Color3.fromRGB(28, 40, 38);
local u1 = { { 0.33, 1 }, { 0.58, 0.55 }, { 2.33, 0.8 }, { 2.58, 0.45 } };
local u2 = {
    SkillHooks = {}
};

local function kit(p3) -- Line: 26
    -- upvalues: FX (copy)
    local CrayVein = FX:FindFirstChild("CrayVein");

    if CrayVein then
        CrayVein = CrayVein:FindFirstChild(p3);
    end;

    return CrayVein;
end;

local function ignoreFolder() -- Line: 31
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function animate(u4, u5, u6) -- Line: 35
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u7 = GameSpeed.Clock();
    local u8 = nil;
    u8 = RunService.Heartbeat:Connect(function() -- Line: 38
        -- upvalues: GameSpeed (ref), u7 (copy), u4 (copy), u5 (copy), u8 (ref), u6 (copy)
        local v9 = (GameSpeed.Clock() - u7) / u4;
        local math_clamp_ret = math.clamp(v9, 0, 1);
        local v10 = u5(math_clamp_ret);

        if math_clamp_ret >= 1 or v10 == false then
            u8:Disconnect();

            if u6 then
                u6();
            end;
        end;
    end);

    return u8;
end;

local function find(p11, p12) -- Line: 51
    if p11 then
        p11 = p11:FindFirstChild(p12, true);
    end;

    if not (p11 and (p11:IsA("Attachment") and p11)) then
        p11 = nil;
    end;

    return p11;
end;

local function bodyOf(p13) -- Line: 56
    if p13 then
        p13 = p13:FindFirstChild("Torso") or (p13:FindFirstChild("MainBody") or p13:FindFirstChild("HumanoidRootPart"));
    end;

    return p13;
end;

local function isHeart(p14) -- Line: 60
    local v15 = p14:IsA("Model") and p14.Name:find("^Veinheart") ~= nil;

    return v15;
end;

local function isCray(p16) -- Line: 64
    local v17 = p16:IsA("Model") and p16.Name:find("^Silt Crayback") ~= nil;

    return v17;
end;

local function tealParts(p18) -- Line: 68
    local v19 = {};

    for _, descendant in ipairs(p18:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant:GetAttribute("Mat") == "Teal" and not descendant:GetAttribute("Glimmer")) then
            table.insert(v19, {
                Part = descendant,
                Colour = descendant.Color
            });
        end;
    end;

    return v19;
end;

local function cloneTo(p20, p21) -- Line: 78
    -- upvalues: FX (copy)
    local CrayVein = FX:FindFirstChild("CrayVein");

    if CrayVein then
        CrayVein = CrayVein:FindFirstChild(p20);
    end;

    if CrayVein and p21 then
        local v22 = CrayVein:Clone();
        v22.Parent = p21;

        return v22;
    end;
end;

local function bezier(p23, p24, p25, p26) -- Line: 87
    local v27 = 1 - p26;

    return p23 * v27 * v27 + p24 * 2 * v27 * p26 + p25 * p26 * p26;
end;

function u2.CrayEntry(p28, p29) -- Line: 92
    -- upvalues: tealParts (copy), FX (copy)
    p28.Crays = p28.Crays or {};
    local v30 = p28.Crays[p29];

    if v30 then
        return v30;
    end;

    local v31;

    if p29 then
        v31 = p29:FindFirstChild("SeamFront", true);
    else
        v31 = p29;
    end;

    if not (v31 and (v31:IsA("Attachment") and v31)) then
        v31 = nil;
    end;

    local v32;

    if p29 then
        v32 = p29:FindFirstChild("SeamBack", true);
    else
        v32 = p29;
    end;

    if not (v32 and (v32:IsA("Attachment") and v32)) then
        v32 = nil;
    end;

    if not (v31 and v32) then
        return nil;
    end;

    local v33 = {
        Open = 0,
        Model = p29,
        Seams = tealParts(p29),
        Lights = {},
        Motes = {}
    };

    for _, v in ipairs({ v31, v32 }) do
        local CrayVein = FX:FindFirstChild("CrayVein");

        if CrayVein then
            CrayVein = CrayVein:FindFirstChild("SeamLight");
        end;

        local v34;

        if CrayVein and v then
            v34 = CrayVein:Clone();
            v34.Parent = v;
        else
            v34 = nil;
        end;

        if v34 then
            table.insert(v33.Lights, v34);
        end;

        local CrayVein2 = FX:FindFirstChild("CrayVein");

        if CrayVein2 then
            CrayVein2 = CrayVein2:FindFirstChild("SeamMotes");
        end;

        local v35;

        if CrayVein2 and v then
            v35 = CrayVein2:Clone();
            v35.Parent = v;
        else
            v35 = nil;
        end;

        if v35 then
            v35.Enabled = false;
            table.insert(v33.Motes, v35);
        end;
    end;

    p28.Crays[p29] = v33;

    return v33;
end;

function u2.CraySeams(p36, p37, p38) -- Line: 118
    p37.Open = p38;

    for _, v in ipairs(p37.Lights) do
        v.Brightness = 1.8 * p38;
    end;

    for _, v in ipairs(p37.Seams) do
        if v.Part.Parent then
            v.Part.Color = v.Colour:Lerp(Color3.new(1, 1, 1), 0.35 * p38);
        end;
    end;
end;

function u2.CrayShell(u39, p40) -- Line: 130
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u41 = u39:CrayEntry(p40);

    if not u41 or u41.Dead then
        return;
    end;

    local v42 = p40:GetAttribute("ShellOpen") ~= nil;

    for _, v in ipairs(u41.Motes) do
        v.Enabled = v42;
    end;

    local Open = u41.Open;
    local u43 = v42 and 1 or 0;
    u41.Token = (u41.Token or 0) + 1;
    local Token = u41.Token;
    local u44 = v42 and 0.18 or 0.35;

    local function u46(p45) -- Line: 143
        -- upvalues: u41 (copy), Token (copy), u39 (copy), Open (copy), u43 (copy)
        if u41.Token ~= Token or u41.Dead then
            return false;
        end;

        u39:CraySeams(u41, Open + (u43 - Open) * p45);
    end;

    local u47 = GameSpeed.Clock();
    local u48 = nil;
    local u49 = nil;
    u48 = RunService.Heartbeat:Connect(function() -- Line: 38
        -- upvalues: GameSpeed (ref), u47 (copy), u44 (copy), u46 (copy), u48 (ref), u49 (copy)
        local v50 = (GameSpeed.Clock() - u47) / u44;
        local math_clamp_ret = math.clamp(v50, 0, 1);
        local v51 = u46(math_clamp_ret);

        if math_clamp_ret >= 1 or v51 == false then
            u48:Disconnect();

            if u49 then
                u49();
            end;
        end;
    end);
end;

function u2.HeartEntry(p52, p53) -- Line: 151
    -- upvalues: tealParts (copy), FX (copy)
    p52.Hearts = p52.Hearts or {};
    local v54 = p52.Hearts[p53];

    if v54 then
        return v54;
    end;

    local v55;

    if p53 then
        v55 = p53:FindFirstChild("Core", true);
    else
        v55 = p53;
    end;

    if not (v55 and (v55:IsA("Attachment") and v55)) then
        v55 = nil;
    end;

    if not v55 then
        return nil;
    end;

    local v56 = {
        Boost = 0,
        Model = p53,
        Bulb = tealParts(p53),
        Start = os.clock()
    };
    local CrayVein = FX:FindFirstChild("CrayVein");

    if CrayVein then
        CrayVein = CrayVein:FindFirstChild("BulbLight");
    end;

    local v57;

    if CrayVein and v55 then
        v57 = CrayVein:Clone();
        v57.Parent = v55;
    else
        v57 = nil;
    end;

    v56.Light = v57;
    p52.Hearts[p53] = v56;

    return v56;
end;

function u2.HeartLevel(p58, p59, p60) -- Line: 167
    if p59.Light then
        p59.Light.Brightness = 0.9 * p60;
    end;

    for _, v in ipairs(p59.Bulb) do
        if v.Part.Parent then
            v.Part.Color = v.Colour:Lerp(Color3.new(1, 1, 1), (math.clamp((p60 - 1) * 0.22, 0, 0.5)));
        end;
    end;
end;

function u2.HeartBoost(u61, p62, u63, u64, u65) -- Line: 178
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u66 = u61:HeartEntry(p62);

    if not u66 or u66.Dead then
        return;
    end;

    u66.Token = (u66.Token or 0) + 1;
    local Token = u66.Token;
    u66.Override = true;
    local u67 = u64 + u65;

    local function u70(p68) -- Line: 187
        -- upvalues: u66 (copy), Token (copy), u67 (copy), u64 (copy), u63 (copy), u65 (copy), u61 (copy)
        if u66.Token ~= Token or u66.Dead then
            return false;
        end;

        local v69 = p68 * u67;
        u61:HeartLevel(u66, v69 < u64 and 1 + (u63 - 1) * (v69 / u64) or u63 - (u63 - 1) * ((v69 - u64) / u65));
    end;

    local function u71() -- Line: 194
        -- upvalues: u66 (copy), Token (copy)
        if u66.Token == Token and not u66.Dead then
            u66.Override = false;
        end;
    end;

    local u72 = GameSpeed.Clock();
    local u73 = nil;
    u73 = RunService.Heartbeat:Connect(function() -- Line: 38
        -- upvalues: GameSpeed (ref), u72 (copy), u67 (copy), u70 (copy), u73 (ref), u71 (copy)
        local v74 = (GameSpeed.Clock() - u72) / u67;
        local math_clamp_ret = math.clamp(v74, 0, 1);
        local v75 = u70(math_clamp_ret);

        if math_clamp_ret >= 1 or v75 == false then
            u73:Disconnect();

            if u71 then
                u71();
            end;
        end;
    end);
end;

function u2.CutThread(p76, p77, p78) -- Line: 201
    -- upvalues: GameSpeed (copy), RunService (copy)
    p76.Threads = p76.Threads or {};
    local v79 = p76.Threads[p77];

    if not v79 then
        return;
    end;

    p76.Threads[p77] = nil;
    local Beam = v79.Beam;
    local A0 = v79.A0;
    local A1 = v79.A1;
    local Ring = v79.Ring;
    v79.Cut = true;

    for _, v in ipairs({ v79.RingEmitter, v79.Motes }) do
        if v then
            v.Enabled = false;
        end;
    end;

    local u80 = p78 and 0.12 or 0.3;

    local function u82(p81) -- Line: 215
        -- upvalues: Beam (copy)
        if Beam.Parent then
            Beam.Transparency = NumberSequence.new(0.25 + 0.75 * p81);
        end;
    end;

    local function u83() -- Line: 219
        -- upvalues: Beam (copy), A0 (copy), A1 (copy), Ring (copy)
        Beam:Destroy();
        A0:Destroy();
        A1:Destroy();
        game.Debris:AddItem(Ring, 2);
    end;

    local u84 = GameSpeed.Clock();
    local u85 = nil;
    u85 = RunService.Heartbeat:Connect(function() -- Line: 38
        -- upvalues: GameSpeed (ref), u84 (copy), u80 (copy), u82 (copy), u85 (ref), u83 (copy)
        local v86 = (GameSpeed.Clock() - u84) / u80;
        local math_clamp_ret = math.clamp(v86, 0, 1);
        local v87 = u82(math_clamp_ret);

        if math_clamp_ret >= 1 or v87 == false then
            u85:Disconnect();

            if u83 then
                u83();
            end;
        end;
    end);
end;

function u2.LinkThread(p88, p89, p90, p91) -- Line: 227
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    p88.Threads = p88.Threads or {};
    p88:CutThread(p90, true);
    local v92 = p91 .. "Tip";
    local v93;

    if p89 then
        v93 = p89:FindFirstChild(v92, true);
    else
        v93 = p89;
    end;

    if not (v93 and (v93:IsA("Attachment") and v93)) then
        v93 = nil;
    end;

    if not v93 then
        if p89 then
            v93 = p89:FindFirstChild("Bud1Tip", true);
        else
            v93 = p89;
        end;

        if not (v93 and (v93:IsA("Attachment") and v93)) then
            v93 = nil;
        end;
    end;

    local v94;

    if p90 then
        v94 = p90:FindFirstChild("Torso") or (p90:FindFirstChild("MainBody") or p90:FindFirstChild("HumanoidRootPart"));
    else
        v94 = p90;
    end;

    local HumanoidRootPart = p90:FindFirstChild("HumanoidRootPart");
    local CrayVein = FX:FindFirstChild("CrayVein");

    if CrayVein then
        CrayVein = CrayVein:FindFirstChild("Thread");
    end;

    if not (v93 and (v94 and (HumanoidRootPart and CrayVein))) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "VeinThreadFrom";
    Attachment.Parent = v93.Parent;
    Attachment.WorldCFrame = CFrame.fromMatrix(v93.WorldPosition, Vector3.new(0, -1, 0), Vector3.new(1, 0, 0));
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "VeinThreadTo";
    Attachment2.Parent = v94;
    Attachment2.WorldCFrame = CFrame.fromMatrix(v94.Position, Vector3.new(0, -1, 0), Vector3.new(1, 0, 0));
    local u95 = CrayVein:Clone();
    u95.Attachment0 = Attachment;
    u95.Attachment1 = Attachment2;
    local v96 = (v93.WorldPosition - v94.Position).Magnitude * 0.14;
    u95.CurveSize0 = v96;
    u95.CurveSize1 = -v96;
    u95.Transparency = NumberSequence.new(1);
    u95.Parent = Attachment;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Name = "VeinRing";
    Attachment3.Parent = workspace.Terrain;
    local CrayVein2 = FX:FindFirstChild("CrayVein");

    if CrayVein2 then
        CrayVein2 = CrayVein2:FindFirstChild("LinkRing");
    end;

    local v97;

    if CrayVein2 and Attachment3 then
        v97 = CrayVein2:Clone();
        v97.Parent = Attachment3;
    else
        v97 = nil;
    end;

    local CrayVein3 = FX:FindFirstChild("CrayVein");

    if CrayVein3 then
        CrayVein3 = CrayVein3:FindFirstChild("LinkMotes");
    end;

    local v98;

    if CrayVein3 and Attachment2 then
        v98 = CrayVein3:Clone();
        v98.Parent = Attachment2;
    else
        v98 = nil;
    end;

    local u99 = {
        Beam = u95,
        A0 = Attachment,
        A1 = Attachment2,
        Ring = Attachment3,
        RingEmitter = v97,
        Motes = v98,
        Heart = p89,
        Linked = p90,
        Root = HumanoidRootPart
    };
    p88.Threads[p90] = u99;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v100 = { p90, p89 };

    for _, v in { "Enemies", "Players", "IgnoreFolder" } do
        local v101 = workspace:FindFirstChild(v);

        if v101 then
            table.insert(v100, v101);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v100;
    u99.Params = RaycastParams_new_ret;

    local function u103(p102) -- Line: 271
        -- upvalues: u99 (copy), u95 (copy)
        if u99.Cut then
            return false;
        end;

        local math_clamp_ret = math.clamp(p102, 0.02, 1);
        u95.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.25),
            NumberSequenceKeypoint.new(math.min(math_clamp_ret, 0.98), 0.25),
            NumberSequenceKeypoint.new(math.min(math_clamp_ret + 0.01, 0.99), 1),
            NumberSequenceKeypoint.new(1, p102 >= 1 and 0.25 or 1)
        });
    end;

    local u104 = GameSpeed.Clock();
    local u105 = nil;
    local u106 = 0.2;
    local u107 = nil;
    u105 = RunService.Heartbeat:Connect(function() -- Line: 38
        -- upvalues: GameSpeed (ref), u104 (copy), u106 (copy), u103 (copy), u105 (ref), u107 (copy)
        local v108 = (GameSpeed.Clock() - u104) / u106;
        local math_clamp_ret = math.clamp(v108, 0, 1);
        local v109 = u103(math_clamp_ret);

        if math_clamp_ret >= 1 or v109 == false then
            u105:Disconnect();

            if u107 then
                u107();
            end;
        end;
    end);
end;

function u2.ShareBead(u110, p111, u112) -- Line: 285
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local u113;

    if p111 then
        u113 = p111:FindFirstChild("Torso") or (p111:FindFirstChild("MainBody") or p111:FindFirstChild("HumanoidRootPart"));
    else
        u113 = p111;
    end;

    local u114;

    if u112 then
        u114 = u112:FindFirstChild("Torso") or (u112:FindFirstChild("MainBody") or u112:FindFirstChild("HumanoidRootPart"));
    else
        u114 = u112;
    end;

    local CrayVein = FX:FindFirstChild("CrayVein");

    if CrayVein then
        CrayVein = CrayVein:FindFirstChild("Bead");
    end;

    if not (u113 and (u114 and CrayVein)) then
        return;
    end;

    local v115 = u110.Threads and u110.Threads[p111];
    local u116;

    if v115 then
        u116 = v115.Heart;
    else
        u116 = v115;
    end;

    local u117 = v115 and v115.A0.Parent and v115.A0.WorldPosition;
    local u118 = CrayVein:Clone();
    u118.Position = u113.Position;
    u118.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    local function u122(p119) -- Line: 297
        -- upvalues: u113 (copy), u114 (copy), u117 (copy), u118 (copy)
        if not (u113.Parent and u114.Parent) then
            return false;
        end;

        local v120 = p119 * p119 * (3 - 2 * p119);
        local Position = u113.Position;
        local Position2 = u114.Position;
        local v121 = 1 - v120;
        u118.Position = Position * v121 * v121 + (u117 or (Position + Position2) / 2 + Vector3.new(0, 1.5, 0)) * 2 * v121 * v120 + Position2 * v120 * v120;
    end;

    local function u123() -- Line: 305
        -- upvalues: u118 (copy)
        u118:Destroy();
    end;

    local u124 = GameSpeed.Clock();
    local u125 = nil;
    local u126 = 0.3;
    u125 = RunService.Heartbeat:Connect(function() -- Line: 38
        -- upvalues: GameSpeed (ref), u124 (copy), u126 (copy), u122 (copy), u125 (ref), u123 (copy)
        local v127 = (GameSpeed.Clock() - u124) / u126;
        local math_clamp_ret = math.clamp(v127, 0, 1);
        local v128 = u122(math_clamp_ret);

        if math_clamp_ret >= 1 or v128 == false then
            u125:Disconnect();

            if u123 then
                u123();
            end;
        end;
    end);
    local v129 = u112:IsA("Model") and u112.Name:find("^Veinheart") ~= nil;

    if v129 then
        GameSpeed.Delay(0.26, function() -- Line: 309
            -- upvalues: u110 (copy), u112 (copy)
            u110:HeartBoost(u112, 2.6, 0.06, 0.4);
        end);

        return;
    end;

    if u116 then
        GameSpeed.Delay(0.15, function() -- Line: 313
            -- upvalues: u110 (copy), u116 (copy)
            u110:HeartBoost(u116, 1.8, 0.05, 0.3);
        end);
    end;
end;

function u2.SapGlob(p130, p131, u132) -- Line: 319
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    if p131 then
        p131 = p131:FindFirstChild("Mouth", true);
    end;

    if not (p131 and (p131:IsA("Attachment") and p131)) then
        p131 = nil;
    end;

    if u132 then
        u132 = u132:FindFirstChild("Torso") or (u132:FindFirstChild("MainBody") or u132:FindFirstChild("HumanoidRootPart"));
    end;

    local CrayVein = FX:FindFirstChild("CrayVein");

    if CrayVein then
        CrayVein = CrayVein:FindFirstChild("SapGlob");
    end;

    if not (p131 and (u132 and CrayVein)) then
        return;
    end;

    local u133 = CrayVein:Clone();
    local WorldPosition = p131.WorldPosition;
    u133.Position = WorldPosition;
    u133.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u134 = 2.2 * (0.85 + 0.3 * math.random());

    local function u138(p135) -- Line: 331
        -- upvalues: u132 (copy), u133 (copy), WorldPosition (copy), u134 (copy)
        if not u132.Parent then
            return false;
        end;

        local v136 = WorldPosition:Lerp(u132.Position + Vector3.new(0, 0.3, 0), p135);
        local v137 = math.sin(p135 * 3.141592653589793) * u134;
        u133.Position = v136 + Vector3.new(0, v137, 0);
    end;

    local function u139() -- Line: 337
        -- upvalues: u133 (copy)
        local Trail = u133:FindFirstChild("Trail");

        if Trail then
            Trail.Enabled = false;
        end;

        u133.Transparency = 1;
        game.Debris:AddItem(u133, 0.5);
    end;

    local u140 = GameSpeed.Clock();
    local u141 = nil;
    local u142 = 0.2;
    u141 = RunService.Heartbeat:Connect(function() -- Line: 38
        -- upvalues: GameSpeed (ref), u140 (copy), u142 (copy), u138 (copy), u141 (ref), u139 (copy)
        local v143 = (GameSpeed.Clock() - u140) / u142;
        local math_clamp_ret = math.clamp(v143, 0, 1);
        local v144 = u138(math_clamp_ret);

        if math_clamp_ret >= 1 or v144 == false then
            u141:Disconnect();

            if u139 then
                u139();
            end;
        end;
    end);
end;

function u2.PulseCrack(p145, p146, p147) -- Line: 347
    if not (p145.GroundCrack and p145.HollowGround) then
        return;
    end;

    local HumanoidRootPart = p146:FindFirstChild("HumanoidRootPart");
    local v148;

    if p147 then
        v148 = p147:FindFirstChild("HumanoidRootPart");
    else
        v148 = p147;
    end;

    if not (HumanoidRootPart and v148) then
        return;
    end;

    local Scale = p146:GetScale();
    p145:GroundCrack(p145:HollowGround((HumanoidRootPart.CFrame * CFrame.new(0, 0, -1.6 * Scale)).Position, { p146 }) + Vector3.new(0, 0.06, 0), p145:HollowGround(v148.Position, { p147 }) + Vector3.new(0, 0.06, 0), 0, 0.22, 0.85, 0.4);
end;

function u2.CrayVeinWatchEnemy(u149, u150) -- Line: 362
    if not u150:IsA("Model") then
        return;
    end;

    task.defer(function() -- Line: 366
        -- upvalues: u150 (copy), u149 (copy)
        local v151 = u150;
        local v152 = v151:IsA("Model") and v151.Name:find("^Silt Crayback") ~= nil;

        if v152 then
            u149:CrayEntry(u150);
            u150:GetAttributeChangedSignal("ShellOpen"):Connect(function() -- Line: 369
                -- upvalues: u149 (ref), u150 (ref)
                u149:CrayShell(u150);
            end);

            if u150:GetAttribute("ShellOpen") then
                u149:CrayShell(u150);
            end;
        else
            local v153 = u150;
            local v154 = v153:IsA("Model") and v153.Name:find("^Veinheart") ~= nil;

            if v154 then
                u149:HeartEntry(u150);
            end;
        end;

        u150:GetAttributeChangedSignal("VeinLinked"):Connect(function() -- Line: 378
            -- upvalues: u150 (ref), u149 (ref)
            if not u150:GetAttribute("VeinLinked") then
                u149:CutThread(u150);
            end;
        end);
    end);
end;

function u2.CrayVeinWatch(u155) -- Line: 386
    -- upvalues: u2 (copy), RunService (copy), u1 (copy)
    if u155.SkillHooks then
        for i, v in pairs(u2.SkillHooks) do
            u155.SkillHooks[i] = v;
        end;
    end;

    task.spawn(function() -- Line: 392
        -- upvalues: u155 (copy)
        local Enemies = workspace:WaitForChild("Enemies");
        Enemies.ChildAdded:Connect(function(p156) -- Line: 394
            -- upvalues: u155 (ref)
            u155:CrayVeinWatchEnemy(p156);
        end);

        for _, child in ipairs(Enemies:GetChildren()) do
            u155:CrayVeinWatchEnemy(child);
        end;
    end);
    RunService.Heartbeat:Connect(function() -- Line: 401
        -- upvalues: u155 (copy), u1 (ref)
        local os_clock_ret = os.clock();

        if u155.Hearts then
            for i, v in pairs(u155.Hearts) do
                if i.Parent then
                    if not (v.Dead or v.Override) then
                        local v157 = (os_clock_ret - v.Start) % 4;
                        local v158 = 0;

                        for _, v2 in ipairs(u1) do
                            local v159 = v157 - v2[1];

                            if v159 >= 0 then
                                local v160 = v2[2] * math.exp(-v159 * 7);
                                v158 = math.max(v158, v160);
                            end;
                        end;

                        u155:HeartLevel(v, v158 * 0.9 + 1);
                    end;
                else
                    u155.Hearts[i] = nil;
                end;
            end;
        end;

        if u155.Crays then
            for i in pairs(u155.Crays) do
                if not i.Parent then
                    u155.Crays[i] = nil;
                end;
            end;
        end;

        if u155.Threads then
            for i, v in pairs(u155.Threads) do
                if i.Parent and (v.Heart.Parent and (v.A0.Parent and v.A1.Parent)) then
                    if v.Root.Parent then
                        local v161 = workspace:Raycast(v.Root.Position, Vector3.new(0, -14, 0), v.Params);
                        v.Ring.WorldPosition = Vector3.new(v.Root.Position.X, (v161 and v161.Position.Y or v.Root.Position.Y - 3) + 0.08, v.Root.Position.Z);
                    end;
                else
                    u155:CutThread(i, true);
                end;
            end;
        end;
    end);
end;

function u2.SkillHooks.CraybackHurt(p162, p163, p164, p165) -- Line: 441
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret (copy), RunService (copy)
    if p165 ~= "Death" then
        return;
    end;

    local u166 = p162:CrayEntry(p163);

    if not u166 then
        return;
    end;

    u166.Dead = true;

    for _, v in ipairs(u166.Motes) do
        v.Enabled = false;
    end;

    local u167 = 0;
    GameSpeed.Delay(0.5, function() -- Line: 454
        -- upvalues: u167 (ref), u166 (copy), Color3_fromRGB_ret (ref), GameSpeed (ref), RunService (ref)
        local function u170(p168) -- Line: 455
            -- upvalues: u167 (ref), u166 (ref), Color3_fromRGB_ret (ref)
            u167 = u167 + 1;
            local v169;

            if u167 % 5 < 2 then
                v169 = p168 < 0.9;
            else
                v169 = false;
            end;

            for _, v in ipairs(u166.Lights) do
                v.Brightness = v169 and (1.2 * (1 - p168) or 0) or 0;
            end;

            for _, v in ipairs(u166.Seams) do
                if v.Part.Parent then
                    v.Part.Color = v169 and v.Colour or Color3_fromRGB_ret;
                    v.Part.Material = v169 and Enum.Material.Neon or Enum.Material.SmoothPlastic;
                end;
            end;
        end;

        local function u171() -- Line: 467
            -- upvalues: u166 (ref), Color3_fromRGB_ret (ref)
            for _, v in ipairs(u166.Lights) do
                v.Brightness = 0;
            end;

            for _, v in ipairs(u166.Seams) do
                if v.Part.Parent then
                    v.Part.Color = Color3_fromRGB_ret;
                    v.Part.Material = Enum.Material.SmoothPlastic;
                end;
            end;
        end;

        local u172 = GameSpeed.Clock();
        local u173 = nil;
        local u174 = 0.5;
        u173 = RunService.Heartbeat:Connect(function() -- Line: 38
            -- upvalues: GameSpeed (ref), u172 (copy), u174 (copy), u170 (copy), u173 (ref), u171 (copy)
            local v175 = (GameSpeed.Clock() - u172) / u174;
            local math_clamp_ret = math.clamp(v175, 0, 1);
            local v176 = u170(math_clamp_ret);

            if math_clamp_ret >= 1 or v176 == false then
                u173:Disconnect();

                if u171 then
                    u171();
                end;
            end;
        end);
    end);
end;

function u2.SkillHooks.CraybackShell(p177, p178, p179, p180) -- Line: 481
    -- upvalues: TweenService (copy), GameSpeed (copy)
    if p180 ~= "Open" then
        return;
    end;

    local v181 = p177:CrayEntry(p178);

    if not v181 or v181.Dead then
        return;
    end;

    for _, v in ipairs(v181.Lights) do
        local v182 = v:Clone();
        v182.Brightness = 4;
        v182.Parent = v.Parent;
        TweenService:Create(v182, GameSpeed.TweenInfo(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(v182, GameSpeed.Time(0.5));
    end;
end;

function u2.SkillHooks.VeinheartLink(p183, p184, p185, p186) -- Line: 498
    if not (p184 and (p185 and p186)) then
        return;
    end;

    p183:LinkThread(p184, p185, p186);
    p183:HeartBoost(p184, 1.9, 0.05, 0.35);
end;

function u2.SkillHooks.VeinheartShare(p187, p188, p189) -- Line: 506
    if p188 and p189 then
        p187:ShareBead(p188, p189);
    end;
end;

function u2.SkillHooks.VeinheartSapSpit(u190, u191, u192, p193) -- Line: 512
    -- upvalues: GameSpeed (copy)
    if p193 then
        return;
    end;

    u190:HeartBoost(u191, 1.7, 0.45, 0.35);
    GameSpeed.Delay(0.55, function() -- Line: 517
        -- upvalues: u191 (copy), u190 (copy), u192 (copy)
        if u191.Parent then
            u190:SapGlob(u191, u192);
        end;
    end);
end;

function u2.SkillHooks.VeinheartVeinPulse(u194, p195, p196, p197) -- Line: 524
    -- upvalues: GameSpeed (copy), RunService (copy)
    if p197 == "Hit" then
        u194:PulseCrack(p195, p196);

        return;
    end;

    if p197 then
        return;
    end;

    local u198 = u194:HeartEntry(p195);

    if not u198 then
        return;
    end;

    u198.Token = (u198.Token or 0) + 1;
    local Token = u198.Token;
    u198.Override = true;

    local function u202(p199) -- Line: 540
        -- upvalues: u198 (copy), Token (copy), u194 (copy)
        if u198.Token ~= Token or u198.Dead then
            return false;
        end;

        local v200 = p199 * 1.45;
        local v201;

        if v200 < 0.3 then
            v201 = 1;
        elseif v200 < 0.75 then
            v201 = 1 + 1.2 * (v200 - 0.3) / 0.45;
        else
            v201 = v200 < 0.83 and 3.6 or 3.6 - math.clamp((v200 - 0.75 - 0.08) / 0.6, 0, 1) * 2.6;
        end;

        u194:HeartLevel(u198, v201);
    end;

    local function u203() -- Line: 556
        -- upvalues: u198 (copy), Token (copy)
        if u198.Token == Token and not u198.Dead then
            u198.Override = false;
        end;
    end;

    local u204 = GameSpeed.Clock();
    local u205 = nil;
    local u206 = 1.45;
    u205 = RunService.Heartbeat:Connect(function() -- Line: 38
        -- upvalues: GameSpeed (ref), u204 (copy), u206 (copy), u202 (copy), u205 (ref), u203 (copy)
        local v207 = (GameSpeed.Clock() - u204) / u206;
        local math_clamp_ret = math.clamp(v207, 0, 1);
        local v208 = u202(math_clamp_ret);

        if math_clamp_ret >= 1 or v208 == false then
            u205:Disconnect();

            if u203 then
                u203();
            end;
        end;
    end);
end;

function u2.SkillHooks.VeinheartHurt(u209, p210, p211, p212) -- Line: 563
    -- upvalues: Color3_fromRGB_ret2 (copy), GameSpeed (copy), RunService (copy)
    local u213 = u209:HeartEntry(p210);

    if not u213 or u213.Dead then
        return;
    end;

    if p212 == "Death" then
        u213.Dead = true;
        u213.Override = true;

        for i, v in pairs(u209.Threads or {}) do
            if v.Heart == p210 then
                u209:CutThread(i, true);
            end;
        end;

        local u214 = 0;

        local function u218(p215) -- Line: 577
            -- upvalues: u214 (ref), u209 (copy), u213 (copy)
            local v216 = p215 * 1.75;
            local v217;

            if v216 < 0.75 then
                local math_sin_ret = math.sin(v216 * 18);
                v217 = math.abs(math_sin_ret) * 0.5 + 1;
            elseif v216 < 1.02 then
                v217 = math.clamp((v216 - 0.9 + 0.15) / 0.15, 0, 1) * 2.2 + 1;
            elseif v216 < 1.6 then
                u214 = u214 + 1;
                v217 = u214 % 4 < 2 and 1.4 * (1 - (v216 - 0.9) / 0.7000000000000001) + 0.2 or 0.15;
            else
                v217 = 0;
            end;

            u209:HeartLevel(u213, v217);
        end;

        local function u219() -- Line: 591
            -- upvalues: u213 (copy), Color3_fromRGB_ret2 (ref)
            if u213.Light then
                u213.Light.Enabled = false;
            end;

            for _, v in ipairs(u213.Bulb) do
                if v.Part.Parent then
                    v.Part.Color = Color3_fromRGB_ret2;
                    v.Part.Material = Enum.Material.SmoothPlastic;
                end;
            end;
        end;

        local u220 = GameSpeed.Clock();
        local u221 = nil;
        local u222 = 1.75;
        u221 = RunService.Heartbeat:Connect(function() -- Line: 38
            -- upvalues: GameSpeed (ref), u220 (copy), u222 (copy), u218 (copy), u221 (ref), u219 (copy)
            local v223 = (GameSpeed.Clock() - u220) / u222;
            local math_clamp_ret = math.clamp(v223, 0, 1);
            local v224 = u218(math_clamp_ret);

            if math_clamp_ret >= 1 or v224 == false then
                u221:Disconnect();

                if u219 then
                    u219();
                end;
            end;
        end);

        return;
    end;

    if p212 then
        return;
    end;

    u213.Token = (u213.Token or 0) + 1;
    local Token = u213.Token;
    u213.Override = true;
    local u225 = 0;

    local function u226() -- Line: 611
        -- upvalues: u213 (copy), Token (copy), u225 (ref), u209 (copy)
        if u213.Token ~= Token then
            return false;
        end;

        u225 = u225 + 1;
        u209:HeartLevel(u213, u225 % 4 < 2 and 0.4 or 1.3);
    end;

    local function u227() -- Line: 617
        -- upvalues: u213 (copy), Token (copy)
        if u213.Token == Token and not u213.Dead then
            u213.Override = false;
        end;
    end;

    local u228 = GameSpeed.Clock();
    local u229 = nil;
    local u230 = 0.25;
    u229 = RunService.Heartbeat:Connect(function() -- Line: 38
        -- upvalues: GameSpeed (ref), u228 (copy), u230 (copy), u226 (copy), u229 (ref), u227 (copy)
        local v231 = (GameSpeed.Clock() - u228) / u230;
        local math_clamp_ret = math.clamp(v231, 0, 1);
        local v232 = u226(math_clamp_ret);

        if math_clamp_ret >= 1 or v232 == false then
            u229:Disconnect();

            if u227 then
                u227();
            end;
        end;
    end);
end;

return u2;
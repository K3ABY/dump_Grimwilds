-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local v1 = {};
local u2 = nil;
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = setmetatable({}, {
    __mode = "k"
});
local u6 = setmetatable({}, {
    __mode = "k"
});
local u7 = setmetatable({}, {
    __mode = "k"
});
local u8 = setmetatable({}, {
    __mode = "k"
});
local u9 = setmetatable({}, {
    __mode = "k"
});
local u10 = {
    ["Hollow Monarch"] = true,
    ["Blightroot Colossus"] = true
};

local function kit(p11) -- Line: 22
    -- upvalues: ReplicatedStorage (copy)
    return ReplicatedStorage.Storage.FX.Skills:FindFirstChild(p11);
end;

local function kitSound(p12, p13) -- Line: 26
    -- upvalues: ReplicatedStorage (copy)
    local v14 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild(p12);

    if v14 then
        v14 = v14:FindFirstChild("Sounds");
    end;

    if v14 then
        v14 = v14:FindFirstChild(p13);
    end;

    return v14;
end;

local function sharedSound(p15) -- Line: 32
    -- upvalues: ReplicatedStorage (copy)
    local FX = ReplicatedStorage.Storage.FX;

    for i in string.gmatch(p15, "[^%.]+") do
        if FX then
            FX = FX:FindFirstChild(i);
        end;
    end;

    return FX;
end;

local function nameOf(p16) -- Line: 40
    return p16:GetAttribute("Name") or p16.Name;
end;

local function rootOf(p17) -- Line: 44
    if p17 then
        p17 = p17:FindFirstChild("HumanoidRootPart") or p17.PrimaryPart;
    end;

    return p17;
end;

local function bodyPos(p18, p19) -- Line: 48
    if p18 then
        local v20 = p18:FindFirstChild("Torso") or (p18:FindFirstChild("Chest") or p18:FindFirstChild("Body"));

        if v20 then
            p18 = v20;
        elseif p18 then
            p18 = p18:FindFirstChild("HumanoidRootPart") or p18.PrimaryPart;
        end;
    end;

    if p18 then
        return p18.Position + Vector3.new(0, p19 or 0, 0);
    end;

    return nil;
end;

local function headTop(u21) -- Line: 56
    local v22;

    if u21 then
        v22 = u21:FindFirstChild("Head") or u21:FindFirstChild("Skull", true);
    else
        v22 = u21;
    end;

    if v22 and v22:IsA("BasePart") then
        return v22.Position + Vector3.new(0, v22.Size.Y / 2, 0);
    end;

    local v23, v24, v25 = pcall(function() -- Line: 61
        -- upvalues: u21 (copy)
        return u21:GetBoundingBox();
    end);

    if v23 then
        return v24.Position + Vector3.new(0, v25.Y / 2, 0);
    end;

    return nil;
end;

local function feetOf(u26) -- Line: 70
    local v27, v28, v29 = pcall(function() -- Line: 71
        -- upvalues: u26 (copy)
        return u26:GetBoundingBox();
    end);

    if v27 then
        return v28.Position - Vector3.new(0, v29.Y / 2, 0);
    end;

    return nil;
end;

local function attachmentPos(p30, p31) -- Line: 80
    for _, v in ipairs(p31) do
        local v32;

        if p30 then
            v32 = p30:FindFirstChild(v, true);
        else
            v32 = p30;
        end;

        if v32 and v32:IsA("Attachment") then
            return v32.WorldPosition, v32;
        end;

        if v32 and v32:IsA("BasePart") then
            return v32.Position, nil;
        end;
    end;

    return nil;
end;

local function placeHolder(p33, p34) -- Line: 93
    local v35 = p33:Clone();
    v35.Archivable = false;
    v35.Parent = workspace.Terrain;
    v35.WorldPosition = p34;

    return v35;
end;

local function attachHolder(p36, p37, p38) -- Line: 101
    local v39 = p36:Clone();
    v39.Archivable = false;
    v39.Position = p38 or Vector3.new(0, 0, 0);
    v39.Parent = p37;

    return v39;
end;

local function emitAll(p40) -- Line: 109
    -- upvalues: GameSpeed (copy)
    for _, descendant in ipairs(p40:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitCount");
            local Attribute2 = descendant:GetAttribute("EmitDelay");

            if Attribute and (Attribute2 and Attribute2 > 0) then
                GameSpeed.Delay(Attribute2, function() -- Line: 115
                    -- upvalues: descendant (copy), Attribute (copy)
                    if descendant.Parent then
                        descendant:Emit(Attribute);
                    end;
                end);
            elseif Attribute then
                descendant:Emit(Attribute);
            end;
        end;
    end;
end;

local function flashLights(p41, p42) -- Line: 127
    -- upvalues: TweenService (copy), GameSpeed (copy)
    for _, descendant in ipairs(p41:GetDescendants()) do
        if descendant:IsA("PointLight") then
            descendant.Enabled = true;
            TweenService:Create(descendant, GameSpeed.TweenInfo(p42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
        end;
    end;
end;

local function setEmitting(p43, p44) -- Line: 136
    for _, descendant in ipairs(p43:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant.Rate > 0 or (descendant:IsA("PointLight") or (descendant:IsA("Beam") or descendant:IsA("BillboardGui"))) then
            descendant.Enabled = p44;
        end;
    end;
end;

local function burst(p45, p46, p47, p48) -- Line: 144
    -- upvalues: emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy)
    if not (p45 and p46) then
        return nil;
    end;

    local v49 = p45:Clone();
    v49.Archivable = false;
    v49.Parent = workspace.Terrain;
    v49.WorldPosition = p46;

    if p48 and p48 ~= 1 then
        for _, descendant in ipairs(v49:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local v50 = {};

                for _, v in ipairs(descendant.Size.Keypoints) do
                    table.insert(v50, NumberSequenceKeypoint.new(v.Time, v.Value * p48, v.Envelope * p48));
                end;

                descendant.Size = NumberSequence.new(v50);
            end;
        end;
    end;

    emitAll(v49);
    flashLights(v49, 0.6);
    Debris:AddItem(v49, GameSpeed.Time(p47 or 3));

    return v49;
end;

local function burstLater(u51, u52, p53, u54, u55) -- Line: 166
    -- upvalues: GameSpeed (copy), burst (copy)
    if p53 and p53 > 0 then
        GameSpeed.Delay(p53, function() -- Line: 168
            -- upvalues: burst (ref), u51 (copy), u52 (copy), u54 (copy), u55 (copy)
            burst(u51, u52, u54, u55);
        end);

        return;
    end;

    burst(u51, u52, u54, u55);
end;

local function retire(p56, p57) -- Line: 176
    -- upvalues: setEmitting (copy), Debris (copy)
    if not p56 then
        return;
    end;

    setEmitting(p56, false);
    Debris:AddItem(p56, p57 or 2);
end;

local function stageOf(...) -- Line: 184
    for i = select("#", ...), 1, -1 do
        local v58 = select(i, ...);

        if type(v58) == "string" then
            return v58;
        end;

        local _ = i;
    end;

    return nil;
end;

local function charsOf(...) -- Line: 194
    local v59 = {};

    for i = 1, select("#", ...) do
        local v60 = select(i, ...);
        local v61;

        if typeof(v60) == "Instance" and v60:IsA("Model") then
            table.insert(v59, v60);
            v61 = i;
        else
            v61 = i;
        end;
    end;

    return v59[1], v59[2];
end;

local function chainHook(p62, p63, u64) -- Line: 205
    local u65 = p62[p63];

    p62[p63] = function(...) -- Line: 207
        -- upvalues: u65 (copy), u64 (copy)
        if u65 then
            u65(...);
        end;

        u64(...);
    end;
end;

local function heartbeat(u66) -- Line: 215
    -- upvalues: RunService (copy), GameSpeed (copy)
    local u67 = nil;
    u67 = RunService.Heartbeat:Connect(function(p68) -- Line: 217
        -- upvalues: u66 (copy), GameSpeed (ref), u67 (ref)
        if u66(p68 * GameSpeed.Get()) == false then
            u67:Disconnect();
        end;
    end);

    return u67;
end;

local function ease(p69) -- Line: 225
    local math_clamp_ret = math.clamp(p69, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function backOut(p70, p71) -- Line: 230
    local v72 = p71 or 1.6;
    local v73 = math.clamp(p70, 0, 1) - 1;

    return v73 * v73 * ((v72 + 1) * v73 + v72) + 1;
end;

local function cubic(p74, p75, p76, p77, p78) -- Line: 236
    local v79 = 1 - p78;

    return p74 * (v79 * v79 * v79) + p75 * (3 * v79 * v79 * p78) + p76 * (3 * v79 * p78 * p78) + p77 * (p78 * p78 * p78);
end;

local function axisFrame(p80, p81) -- Line: 241
    local Unit = (p81.Magnitude < 0.0001 and Vector3.new(1, 0, 0) or p81).Unit;
    local v82 = Vector3.new(0, 1, 0) - Unit * Unit:Dot(Vector3.new(0, 1, 0));

    if v82.Magnitude < 0.001 then
        v82 = Vector3.new(0, 0, 1) - Unit * Unit:Dot(Vector3.new(0, 0, 1));
    end;

    return CFrame.fromMatrix(p80, Unit, v82.Unit);
end;

local function setCurve(p83, p84, p85, p86, p87, p88, p89, p90) -- Line: 253
    -- upvalues: axisFrame (copy)
    local math_clamp_ret = math.clamp(p90, 0.001, 1);
    local v91 = p86:Lerp(p87, math_clamp_ret);
    local v92 = v91:Lerp(p87:Lerp(p88, math_clamp_ret), math_clamp_ret);
    local v93 = 1 - math_clamp_ret;
    local v94 = p86 * (v93 * v93 * v93) + p87 * (3 * v93 * v93 * math_clamp_ret) + p88 * (3 * v93 * math_clamp_ret * math_clamp_ret) + p89 * (math_clamp_ret * math_clamp_ret * math_clamp_ret);
    p84.WorldCFrame = axisFrame(p86, v91 - p86);
    p85.WorldCFrame = axisFrame(v94, v94 - v92);
    p83.CurveSize0 = (v91 - p86).Magnitude;
    p83.CurveSize1 = (v94 - v92).Magnitude;

    return v94;
end;

local function newAttachment(p95) -- Line: 266
    local Attachment = Instance.new("Attachment");
    Attachment.Name = p95;
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;

    return Attachment;
end;

local function playOn(p96, p97, p98, p99, p100) -- Line: 274
    if not (p97 and p98) then
        return;
    end;

    local v101;

    if p100 and p100 ~= 1 then
        v101 = p97:Clone();
        v101.Volume = p97.Volume * p100;
    else
        v101 = p97;
    end;

    if p96.PlayOnBeat then
        p96:PlayOnBeat(v101, p98, p99 or 0);
    end;
end;

local function soundPart(p102) -- Line: 288
    -- upvalues: Debris (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "DreadHollowSound";
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p102;
    Debris:AddItem(Attachment, 8);

    return Attachment;
end;

local function enemies() -- Line: 295
    local Enemies = workspace:FindFirstChild("Enemies");

    return Enemies and Enemies:GetChildren() or {};
end;

local function heroes() -- Line: 300
    local Players = workspace:FindFirstChild("Players");
    local v103 = {};

    for _, v in ipairs(Players and Players:GetChildren() or {}) do
        if v:IsA("Model") then
            local v104;

            if v then
                v104 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;
            else
                v104 = v;
            end;

            if v104 then
                table.insert(v103, v);
            end;
        end;
    end;

    return v103;
end;

local function shade(p105, p106, p107, p108) -- Line: 311
    -- upvalues: TweenService (copy), GameSpeed (copy), Debris (copy)
    local v109 = p108 or "DreadHollowShade";
    local v110 = p105:FindFirstChild(v109);

    if p106 <= 0 then
        if v110 then
            TweenService:Create(v110, GameSpeed.TweenInfo(p107), {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
            Debris:AddItem(v110, GameSpeed.Time(p107) + 0.1);
        end;

        return;
    end;

    if not v110 then
        v110 = Instance.new("Highlight");
        v110.Name = v109;
        v110.Archivable = false;
        v110.FillColor = Color3.fromRGB(10, 12, 8);
        v110.OutlineTransparency = 1;
        v110.FillTransparency = 1 - p106;
        v110.DepthMode = Enum.HighlightDepthMode.Occluded;
        v110.Adornee = p105;
        v110.Parent = p105;
    end;

    TweenService:Create(v110, GameSpeed.TweenInfo(p107), {
        FillTransparency = 1 - p106
    }):Play();
end;

local function surfaceY(p111) -- Line: 335
    local Map = workspace:FindFirstChild("Map");
    local v112 = nil;

    for _, v in ipairs(Map and Map:GetChildren() or {}) do
        local Attribute = v:GetAttribute("WaterY");

        if type(Attribute) == "number" then
            v112 = v:GetPivot().Y + Attribute;
        end;
    end;

    if v112 then
        return v112;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("Players") };
    local v113 = workspace:Raycast(p111 + Vector3.new(0, 4, 0), Vector3.new(0, -40, 0), RaycastParams_new_ret);

    return v113 and v113.Position.Y or p111.Y;
end;

function v1.DreadGraftOn(p114, p115, p116) -- Line: 354
    -- upvalues: ReplicatedStorage (copy), u2 (ref), attachmentPos (copy), GameSpeed (copy), burst (copy), emitAll (copy), flashLights (copy), Debris (copy), setCurve (copy), setEmitting (copy), RunService (copy)
    local DreadGraft = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadGraft");

    if not (DreadGraft and (p115 and (p116 and not u2))) then
        return;
    end;

    local _, v117 = attachmentPos(p115, { "Heart" });
    local _, v118 = attachmentPos(p116, { "ChestFront" });

    if not (v117 and v118) then
        return;
    end;

    local u119 = {
        Grow = 0,
        Flash = 0,
        A = p115,
        B = p116,
        From = v117,
        To = v118
    };
    u2 = u119;

    local function hideStand(p120) -- Line: 366
        -- upvalues: u2 (ref), u119 (copy)
        if p120.Name == "GraftRoot" and (p120:IsA("Beam") and u2 == u119) then
            p120.Enabled = false;
        end;
    end;

    for _, child in ipairs(p115:GetChildren()) do
        if child.Name == "GraftRoot" and (child:IsA("Beam") and u2 == u119) then
            child.Enabled = false;
        end;
    end;

    u119.StandConn = p115.ChildAdded:Connect(hideStand);
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "DreadGraftA";
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "DreadGraftB";
    Attachment2.Archivable = false;
    Attachment2.Parent = workspace.Terrain;
    local u121 = DreadGraft.Beams.Root:Clone();
    u121.Archivable = false;
    u121.Attachment0 = Attachment;
    u121.Attachment1 = Attachment2;
    u121.Parent = workspace.Terrain;
    u119.Parts = { Attachment, Attachment2, u121 };
    u119.Beam = u121;
    u119.Base = u121.Brightness;
    local WorldPosition = v117.WorldPosition;
    local v122 = DreadGraft.Tip:Clone();
    v122.Archivable = false;
    v122.Parent = workspace.Terrain;
    v122.WorldPosition = WorldPosition;
    u119.Tip = v122;
    local Parent = v117.Parent;
    local Position = v117.Position;
    local v123 = DreadGraft.Hold:Clone();
    v123.Archivable = false;
    v123.Position = Position or Vector3.new(0, 0, 0);
    v123.Parent = Parent;
    u119.HoldA = v123;
    local Parent2 = v118.Parent;
    local Position2 = v118.Position;
    local v124 = DreadGraft.Hold:Clone();
    v124.Archivable = false;
    v124.Position = Position2 or Vector3.new(0, 0, 0);
    v124.Parent = Parent2;
    u119.HoldB = v124;
    local Attribute = DreadGraft:GetAttribute("CastAt");
    local Attribute2 = DreadGraft:GetAttribute("Grow");
    local Attribute3 = DreadGraft:GetAttribute("Sag");
    local Attribute4 = DreadGraft:GetAttribute("PulseRate");
    local Cast = DreadGraft.Cast;
    local WorldPosition2 = v117.WorldPosition;

    if Attribute and Attribute > 0 then
        local u125 = 2;
        local u126 = nil;
        GameSpeed.Delay(Attribute, function() -- Line: 168
            -- upvalues: burst (ref), Cast (copy), WorldPosition2 (copy), u125 (copy), u126 (copy)
            burst(Cast, WorldPosition2, u125, u126);
        end);
    elseif Cast and WorldPosition2 then
        local v127 = Cast:Clone();
        v127.Archivable = false;
        v127.Parent = workspace.Terrain;
        v127.WorldPosition = WorldPosition2;
        emitAll(v127);
        flashLights(v127, 0.6);
        Debris:AddItem(v127, GameSpeed.Time(2));
    end;

    local DreadGraft2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadGraft");
    local v128 = DreadGraft2 and DreadGraft2:FindFirstChild("Sounds");

    if v128 then
        v128 = v128:FindFirstChild("GraftForm");
    end;

    local Parent3 = v117.Parent;
    local v129 = Attribute + Attribute2;

    if v128 and (Parent3 and p114.PlayOnBeat) then
        p114:PlayOnBeat(v128, Parent3, v129 or 0);
    end;

    local u130 = 0;
    local u131 = false;

    function u119.Curve() -- Line: 396
        -- upvalues: u119 (copy), Attribute3 (copy)
        local WorldPosition3 = u119.From.WorldPosition;
        local WorldPosition4 = u119.To.WorldPosition;
        local v132 = math.min(WorldPosition3.Y, WorldPosition4.Y) - (WorldPosition3 - WorldPosition4).Magnitude * 0.18 * Attribute3;

        return WorldPosition3, Vector3.new(WorldPosition3.X + (WorldPosition4.X - WorldPosition3.X) * 0.2, v132, WorldPosition3.Z + (WorldPosition4.Z - WorldPosition3.Z) * 0.2), Vector3.new(WorldPosition3.X + (WorldPosition4.X - WorldPosition3.X) * 0.75, v132, WorldPosition3.Z + (WorldPosition4.Z - WorldPosition3.Z) * 0.75), WorldPosition4;
    end;

    local function u143(p133) -- Line: 404
        -- upvalues: u2 (ref), u119 (copy), u130 (ref), Attribute (copy), Attribute2 (copy), u121 (copy), setCurve (ref), Attachment (copy), Attachment2 (copy), setEmitting (ref), u131 (ref), Debris (ref), DreadGraft (copy), emitAll (ref), flashLights (ref), GameSpeed (ref), Attribute4 (copy)
        if u2 ~= u119 or not (u119.From.Parent and u119.To.Parent) then
            return false;
        end;

        u130 = u130 + p133;
        local math_clamp_ret = math.clamp((u130 - Attribute) / Attribute2, 0, 1);
        local v134 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        local v135, v136, v137, v138 = u119.Curve();

        if v134 <= 0 then
            u121.Enabled = false;

            return;
        end;

        u121.Enabled = true;
        local v139 = setCurve(u121, Attachment, Attachment2, v135, v136, v137, v138, v134);
        u119.Grow = v134;

        if v134 < 1 then
            u119.Tip.WorldPosition = v139;
            setEmitting(u119.Tip, true);
        elseif not u131 then
            u131 = true;
            local Tip = u119.Tip;

            if Tip then
                setEmitting(Tip, false);
                Debris:AddItem(Tip, 1);
            end;

            u119.Tip = nil;
            local Land = DreadGraft.Land;

            if Land and v138 then
                local v140 = Land:Clone();
                v140.Archivable = false;
                v140.Parent = workspace.Terrain;
                v140.WorldPosition = v138;
                emitAll(v140);
                flashLights(v140, 0.6);
                Debris:AddItem(v140, GameSpeed.Time(2));
            end;

            setEmitting(u119.HoldA, true);
            setEmitting(u119.HoldB, true);
        end;

        u119.Flash = math.max(0, u119.Flash - p133 * 4);
        local v141 = u131 and math.sin(u130 * Attribute4) * 0.5 + 0.5 or 0;
        u121.Brightness = u119.Base * (1 + (DreadGraft:GetAttribute("Flash") - 1) * u119.Flash);

        for _, v in ipairs({ u119.HoldA, u119.HoldB }) do
            local v142;

            if v then
                v142 = v:FindFirstChildWhichIsA("PointLight");
            else
                v142 = v;
            end;

            if v142 then
                v142.Brightness = 0.6 + 0.4 * v141 + 1.2 * u119.Flash;
            end;
        end;
    end;

    local u144 = nil;
    u144 = RunService.Heartbeat:Connect(function(p145) -- Line: 217
        -- upvalues: u143 (copy), GameSpeed (ref), u144 (ref)
        if u143(p145 * GameSpeed.Get()) == false then
            u144:Disconnect();
        end;
    end);
    u119.Loop = u144;
end;

function v1.DreadGraftOff(p146) -- Line: 441
    -- upvalues: u2 (ref), setEmitting (copy), Debris (copy), TweenService (copy), GameSpeed (copy)
    local v147 = u2;

    if not v147 then
        return;
    end;

    u2 = nil;

    if v147.Loop then
        v147.Loop:Disconnect();
    end;

    if v147.StandConn then
        v147.StandConn:Disconnect();
    end;

    local Tip = v147.Tip;

    if Tip then
        setEmitting(Tip, false);
        Debris:AddItem(Tip, 1);
    end;

    local HoldA = v147.HoldA;

    if HoldA then
        setEmitting(HoldA, false);
        Debris:AddItem(HoldA, 2);
    end;

    local HoldB = v147.HoldB;

    if HoldB then
        setEmitting(HoldB, false);
        Debris:AddItem(HoldB, 2);
    end;

    local Beam = v147.Beam;

    if Beam and Beam.Parent then
        TweenService:Create(Beam, GameSpeed.TweenInfo(0.5), {
            Width0 = 0,
            Width1 = 0
        }):Play();
    end;

    for _, v in ipairs(v147.Parts or {}) do
        Debris:AddItem(v, GameSpeed.Time(0.6));
    end;
end;

local function graftBead(p148, p149, u150, u151, p152, u153) -- Line: 465
    -- upvalues: u2 (ref), setEmitting (copy), Debris (copy), RunService (copy), GameSpeed (copy)
    local u154 = u2;

    if not u154 or u154.Grow < 1 then
        if u153 then
            u153();
        end;

        return;
    end;

    local WorldPosition = u154.From.WorldPosition;
    local u155 = p149[p152]:Clone();
    u155.Archivable = false;
    u155.Parent = workspace.Terrain;
    u155.WorldPosition = WorldPosition;
    setEmitting(u155, true);
    local u156 = 0;

    local function u168(p157) -- Line: 476
        -- upvalues: u156 (ref), u151 (copy), u2 (ref), u154 (copy), u155 (copy), setEmitting (ref), Debris (ref), u150 (copy), u153 (copy)
        u156 = u156 + p157;
        local math_clamp_ret = math.clamp(u156 / u151, 0, 1);

        if u2 ~= u154 then
            local v158 = u155;

            if v158 then
                setEmitting(v158, false);
                Debris:AddItem(v158, 1);
            end;

            return false;
        end;

        local v159, v160, v161, v162 = u154.Curve();
        local v163, v164;

        if u150 then
            local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
            v163 = 1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);

            if not v163 then
                v164 = math.clamp(math_clamp_ret, 0, 1);
                v163 = v164 * v164 * (3 - 2 * v164);
            end;
        else
            v164 = math.clamp(math_clamp_ret, 0, 1);
            v163 = v164 * v164 * (3 - 2 * v164);
        end;

        local v165 = 1 - v163;
        u155.WorldPosition = v159 * (v165 * v165 * v165) + v160 * (3 * v165 * v165 * v163) + v161 * (3 * v165 * v163 * v163) + v162 * (v163 * v163 * v163);
        local Flash = u154.Flash;
        local v166 = 1 - math.abs(math_clamp_ret - 0.5) * 2;
        u154.Flash = math.max(Flash, v166);

        if math_clamp_ret >= 1 then
            local v167 = u155;

            if v167 then
                setEmitting(v167, false);
                Debris:AddItem(v167, 1);
            end;

            if u153 then
                u153();
            end;

            return false;
        end;
    end;

    local u169 = nil;
    u169 = RunService.Heartbeat:Connect(function(p170) -- Line: 217
        -- upvalues: u168 (copy), GameSpeed (ref), u169 (ref)
        if u168(p170 * GameSpeed.Get()) == false then
            u169:Disconnect();
        end;
    end);
end;

function v1.DreadGraftSplit(u171, p172, u173) -- Line: 497
    -- upvalues: ReplicatedStorage (copy), attachmentPos (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), u2 (ref), graftBead (copy)
    local DreadGraft = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadGraft");

    if not (DreadGraft and (p172 and u173)) then
        return;
    end;

    local v174 = attachmentPos(p172, { "ChestFront", "Heart" });

    if not v174 then
        local v175;

        if p172 then
            v175 = p172:FindFirstChild("Torso") or (p172:FindFirstChild("Chest") or p172:FindFirstChild("Body"));

            if not v175 then
                if p172 then
                    v175 = p172:FindFirstChild("HumanoidRootPart") or p172.PrimaryPart;
                else
                    v175 = p172;
                end;
            end;
        else
            v175 = p172;
        end;

        if v175 then
            v174 = v175.Position + Vector3.new(0, 0, 0);
        else
            v174 = nil;
        end;
    end;

    local u176 = attachmentPos(u173, { "ChestFront", "Heart" });

    if not u176 then
        local v177;

        if u173 then
            v177 = u173:FindFirstChild("Torso") or (u173:FindFirstChild("Chest") or u173:FindFirstChild("Body"));

            if not v177 then
                if u173 then
                    v177 = u173:FindFirstChild("HumanoidRootPart") or u173.PrimaryPart;
                else
                    v177 = u173;
                end;
            end;
        else
            v177 = u173;
        end;

        if v177 then
            u176 = v177.Position + Vector3.new(0, 0, 0);
        else
            u176 = nil;
        end;
    end;

    if not (v174 and u176) then
        return;
    end;

    local Split = DreadGraft.Split;

    if Split and v174 then
        local v178 = Split:Clone();
        v178.Archivable = false;
        v178.Parent = workspace.Terrain;
        v178.WorldPosition = v174;
        emitAll(v178);
        flashLights(v178, 0.6);
        Debris:AddItem(v178, GameSpeed.Time(2));
    end;

    local DreadGraft2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadGraft");

    if DreadGraft2 then
        DreadGraft2 = DreadGraft2:FindFirstChild("Sounds");
    end;

    if DreadGraft2 then
        DreadGraft2 = DreadGraft2:FindFirstChild("GraftPulse");
    end;

    local v179;

    if p172 then
        v179 = p172:FindFirstChild("HumanoidRootPart") or p172.PrimaryPart;
    else
        v179 = p172;
    end;

    if DreadGraft2 and (v179 and u171.PlayOnBeat) then
        u171:PlayOnBeat(DreadGraft2, v179, 0);
    end;

    local Attribute = DreadGraft:GetAttribute("BeadTime");
    local v180;

    if u2 == nil then
        v180 = false;
    else
        v180 = u2.B == p172;
    end;

    graftBead(u171, DreadGraft, v180, Attribute, "Bead", function() -- Line: 511
        -- upvalues: attachmentPos (ref), u173 (copy), u176 (copy), DreadGraft (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref), u171 (copy), ReplicatedStorage (ref)
        local v181 = attachmentPos(u173, { "ChestFront", "Heart" }) or u176;
        local Partner = DreadGraft.Partner;

        if Partner and v181 then
            local v182 = Partner:Clone();
            v182.Archivable = false;
            v182.Parent = workspace.Terrain;
            v182.WorldPosition = v181;
            emitAll(v182);
            flashLights(v182, 0.6);
            Debris:AddItem(v182, GameSpeed.Time(2));
        end;

        local v183 = u171;
        local DreadGraft3 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadGraft");

        if DreadGraft3 then
            DreadGraft3 = DreadGraft3:FindFirstChild("Sounds");
        end;

        if DreadGraft3 then
            DreadGraft3 = DreadGraft3:FindFirstChild("GraftPulse");
        end;

        local v184 = u173;

        if v184 then
            v184 = v184:FindFirstChild("HumanoidRootPart") or v184.PrimaryPart;
        end;

        if DreadGraft3 then
            if not v184 then
                return;
            end;

            local v185 = DreadGraft3:Clone();
            v185.Volume = DreadGraft3.Volume * 0.7;

            if v183.PlayOnBeat then
                v183:PlayOnBeat(v185, v184, 0);
            end;
        end;
    end);
end;

function v1.DreadGraftMendRoute(p186, p187, p188) -- Line: 519
    -- upvalues: ReplicatedStorage (copy), u2 (ref)
    local v189;

    if ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadGraft") == nil or (u2 == nil or (u2.Grow < 1 or (p187 == nil or (p187:GetAttribute("Grafted") ~= true or p188 == nil)))) then
        v189 = false;
    else
        v189 = p188 <= 0.4;
    end;

    return v189;
end;

function v1.DreadGraftMend(p190, p191, u192, p193) -- Line: 523
    -- upvalues: ReplicatedStorage (copy), u2 (ref), setEmitting (copy), Debris (copy), RunService (copy), GameSpeed (copy), burst (copy)
    local DreadGraft = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadGraft");

    if not p190:DreadGraftMendRoute(u192, p193) then
        return;
    end;

    local u194 = u2.B ~= u192;
    local Attribute = DreadGraft:GetAttribute("StreamTime");
    local u195 = u2;

    if u195 and u195.Grow >= 1 then
        local WorldPosition = u195.From.WorldPosition;
        local u196 = DreadGraft.Stream:Clone();
        u196.Archivable = false;
        u196.Parent = workspace.Terrain;
        u196.WorldPosition = WorldPosition;
        setEmitting(u196, true);
        local u197 = 0;
        local u198 = nil;

        local function u210(p199) -- Line: 476
            -- upvalues: u197 (ref), Attribute (copy), u2 (ref), u195 (copy), u196 (copy), setEmitting (ref), Debris (ref), u194 (copy), u198 (copy)
            u197 = u197 + p199;
            local math_clamp_ret = math.clamp(u197 / Attribute, 0, 1);

            if u2 ~= u195 then
                local v200 = u196;

                if v200 then
                    setEmitting(v200, false);
                    Debris:AddItem(v200, 1);
                end;

                return false;
            end;

            local v201, v202, v203, v204 = u195.Curve();
            local v205, v206;

            if u194 then
                local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
                v205 = 1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);

                if not v205 then
                    v206 = math.clamp(math_clamp_ret, 0, 1);
                    v205 = v206 * v206 * (3 - 2 * v206);
                end;
            else
                v206 = math.clamp(math_clamp_ret, 0, 1);
                v205 = v206 * v206 * (3 - 2 * v206);
            end;

            local v207 = 1 - v205;
            u196.WorldPosition = v201 * (v207 * v207 * v207) + v202 * (3 * v207 * v207 * v205) + v203 * (3 * v207 * v205 * v205) + v204 * (v205 * v205 * v205);
            local Flash = u195.Flash;
            local v208 = 1 - math.abs(math_clamp_ret - 0.5) * 2;
            u195.Flash = math.max(Flash, v208);

            if math_clamp_ret >= 1 then
                local v209 = u196;

                if v209 then
                    setEmitting(v209, false);
                    Debris:AddItem(v209, 1);
                end;

                if u198 then
                    u198();
                end;

                return false;
            end;
        end;

        local u211 = nil;
        u211 = RunService.Heartbeat:Connect(function(p212) -- Line: 217
            -- upvalues: u210 (copy), GameSpeed (ref), u211 (ref)
            if u210(p212 * GameSpeed.Get()) == false then
                u211:Disconnect();
            end;
        end);
    end;

    GameSpeed.Delay(DreadGraft:GetAttribute("PartnerHealAt"), function() -- Line: 531
        -- upvalues: u192 (copy), burst (ref), DreadGraft (copy)
        if u192.Parent then
            local Mend = DreadGraft.Mend;
            local v213 = u192;

            if v213 then
                local v214 = v213:FindFirstChild("Torso") or (v213:FindFirstChild("Chest") or v213:FindFirstChild("Body"));

                if v214 then
                    v213 = v214;
                elseif v213 then
                    v213 = v213:FindFirstChild("HumanoidRootPart") or v213.PrimaryPart;
                end;
            end;

            local v215;

            if v213 then
                v215 = v213.Position + Vector3.new(0, 0.5, 0);
            else
                v215 = nil;
            end;

            burst(Mend, v215, 2.5, 1.2);
        end;
    end);
end;

local function saplingGlow(p216) -- Line: 538
    local v217 = p216:FindFirstChild("Sapling_Heart") or p216:FindFirstChild("Glow");

    if not (v217 and (v217:IsA("BasePart") and v217)) then
        v217 = nil;
    end;

    return v217;
end;

local function fitScale(u218, u219) -- Line: 543
    local Model = u218.Model;

    if not Model.Parent then
        return;
    end;

    if not pcall(function() -- Line: 548
        -- upvalues: Model (copy), u219 (copy), u218 (copy)
        Model:ScaleTo(math.max(u219, 0.01) * u218.BaseScale);
    end) then
        return;
    end;

    local v220, v221, v222 = pcall(function() -- Line: 554
        -- upvalues: Model (copy)
        return Model:GetBoundingBox();
    end);

    if v220 and u218.Ground then
        local v223 = v221.Position.Y - v222.Y / 2;
        Model:PivotTo(Model:GetPivot() + Vector3.new(0, u218.Ground - v223, 0));
    end;
end;

local function stepOf(p224) -- Line: 563
    local Attribute = p224:GetAttribute("Tag");

    if type(Attribute) ~= "string" then
        return 1;
    end;

    if string.find(Attribute, "REGROWING") then
        return 4;
    end;

    local v225 = tonumber(string.match(Attribute, "REGROWS IN (%d+)"));

    return not v225 and 1 or math.clamp(4 - v225, 1, 3);
end;

local function growSapling(u226, u227, u228) -- Line: 578
    -- upvalues: u6 (copy), fitScale (copy), RunService (copy), GameSpeed (copy)
    local u229 = u226.Scale or u227;
    local u230 = 0;
    u226.GrowToken = (u226.GrowToken or 0) + 1;
    local GrowToken = u226.GrowToken;

    local function u234(p231) -- Line: 583
        -- upvalues: u6 (ref), u226 (copy), GrowToken (copy), u230 (ref), u228 (copy), u229 (copy), u227 (copy), fitScale (ref)
        if u6[u226.Model] ~= u226 or u226.GrowToken ~= GrowToken then
            return false;
        end;

        u230 = u230 + p231;
        local math_clamp_ret = math.clamp(u230 / u228, 0, 1);
        local v232 = nil or 1.6;
        local v233 = math.clamp(math_clamp_ret, 0, 1) - 1;
        u226.Scale = u229 + (u227 - u229) * (v233 * v233 * ((v232 + 1) * v233 + v232) + 1);
        fitScale(u226, u226.Scale);

        if math_clamp_ret >= 1 then
            return false;
        end;
    end;

    local u235 = nil;
    u235 = RunService.Heartbeat:Connect(function(p236) -- Line: 217
        -- upvalues: u234 (copy), GameSpeed (ref), u235 (ref)
        if u234(p236 * GameSpeed.Get()) == false then
            u235:Disconnect();
        end;
    end);
end;

function v1.DreadSaplingOn(u237, u238) -- Line: 597
    -- upvalues: ReplicatedStorage (copy), u6 (copy), fitScale (copy), GameSpeed (copy), burst (copy), emitAll (copy), flashLights (copy), Debris (copy), stepOf (copy), RunService (copy), setEmitting (copy)
    local DreadHeartwood = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadHeartwood");

    if not DreadHeartwood or u6[u238] then
        return;
    end;

    local success, result = pcall(function() -- Line: 602
        -- upvalues: u238 (copy)
        return u238:GetScale();
    end);
    local v239, v240, v241 = pcall(function() -- Line: 71
        -- upvalues: u238 (copy)
        return u238:GetBoundingBox();
    end);
    local v242;

    if v239 then
        v242 = v240.Position - Vector3.new(0, v241.Y / 2, 0);
    else
        v242 = nil;
    end;

    local u243 = {
        Step = 0,
        Model = u238,
        BaseScale = success and result and result or 1
    };
    local v244;

    if v242 then
        v244 = v242.Y;
    else
        v244 = v242;
    end;

    u243.Ground = v244;
    u6[u238] = u243;
    local u245 = {};

    for i in string.gmatch(DreadHeartwood:GetAttribute("Steps"), "[^,]+") do
        local v246 = tonumber(i);
        table.insert(u245, v246);
    end;

    local u247 = {};

    for i in string.gmatch(DreadHeartwood:GetAttribute("Beats"), "[^,]+") do
        local v248 = tonumber(i);
        table.insert(u247, v248);
    end;

    u243.Steps = u245;
    u243.Beats = u247;
    u243.Scale = DreadHeartwood:GetAttribute("GrowFrom");
    fitScale(u243, u243.Scale);

    if v242 then
        local Seed = DreadHeartwood.Seed;
        local u249 = v242 + Vector3.new(0, 0.4, 0);
        local Attribute = DreadHeartwood:GetAttribute("SeedAt");

        if Attribute and Attribute > 0 then
            local u250 = 2;
            local u251 = nil;
            GameSpeed.Delay(Attribute, function() -- Line: 168
                -- upvalues: burst (ref), Seed (copy), u249 (copy), u250 (copy), u251 (copy)
                burst(Seed, u249, u250, u251);
            end);
        elseif Seed and u249 then
            local v252 = Seed:Clone();
            v252.Archivable = false;
            v252.Parent = workspace.Terrain;
            v252.WorldPosition = u249;
            emitAll(v252);
            flashLights(v252, 0.6);
            Debris:AddItem(v252, GameSpeed.Time(2));
        end;

        local Sprout = DreadHeartwood.Sprout;
        local u253 = v242 + Vector3.new(0, 1.6, 0);
        local Attribute2 = DreadHeartwood:GetAttribute("SurgeAt");

        if Attribute2 and Attribute2 > 0 then
            local u254 = 2.5;
            local u255 = nil;
            GameSpeed.Delay(Attribute2, function() -- Line: 168
                -- upvalues: burst (ref), Sprout (copy), u253 (copy), u254 (copy), u255 (copy)
                burst(Sprout, u253, u254, u255);
            end);
        elseif Sprout and u253 then
            local v256 = Sprout:Clone();
            v256.Archivable = false;
            v256.Parent = workspace.Terrain;
            v256.WorldPosition = u253;
            emitAll(v256);
            flashLights(v256, 0.6);
            Debris:AddItem(v256, GameSpeed.Time(2.5));
        end;
    end;

    local DreadHeartwood2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadHeartwood");
    local v257 = DreadHeartwood2 and DreadHeartwood2:FindFirstChild("Sounds");

    if v257 then
        v257 = v257:FindFirstChild("HeartwoodSprout");
    end;

    local v258;

    if u238 then
        v258 = u238:FindFirstChild("HumanoidRootPart") or u238.PrimaryPart;
    end;

    local Attribute, v259 = DreadHeartwood:GetAttribute("SurgeAt");

    if v257 and v258 then
        local v260;

        if v259 and v259 ~= 1 then
            v260 = v257:Clone();
            v260.Volume = v257.Volume * v259;
        else
            v260 = v257;
        end;

        if u237.PlayOnBeat then
            u237:PlayOnBeat(v260, v258, Attribute or 0);
        end;
    end;

    GameSpeed.Delay(DreadHeartwood:GetAttribute("GrowAt"), function() -- Line: 625
        -- upvalues: u6 (ref), u238 (copy), u243 (copy), stepOf (ref), u245 (copy), DreadHeartwood (copy), fitScale (ref), RunService (ref), GameSpeed (ref)
        if u6[u238] == u243 then
            u243.Step = stepOf(u238);
            local u261 = u243;
            local u262 = u245[math.min(u243.Step, 3)] or u245[1];
            local Attribute2 = DreadHeartwood:GetAttribute("GrowTime");
            local u263 = u261.Scale or u262;
            local u264 = 0;
            u261.GrowToken = (u261.GrowToken or 0) + 1;
            local GrowToken = u261.GrowToken;

            local function u268(p265) -- Line: 583
                -- upvalues: u6 (ref), u261 (copy), GrowToken (copy), u264 (ref), Attribute2 (copy), u263 (copy), u262 (copy), fitScale (ref)
                if u6[u261.Model] ~= u261 or u261.GrowToken ~= GrowToken then
                    return false;
                end;

                u264 = u264 + p265;
                local math_clamp_ret = math.clamp(u264 / Attribute2, 0, 1);
                local v266 = nil or 1.6;
                local v267 = math.clamp(math_clamp_ret, 0, 1) - 1;
                u261.Scale = u263 + (u262 - u263) * (v267 * v267 * ((v266 + 1) * v267 + v266) + 1);
                fitScale(u261, u261.Scale);

                if math_clamp_ret >= 1 then
                    return false;
                end;
            end;

            local u269 = nil;
            u269 = RunService.Heartbeat:Connect(function(p270) -- Line: 217
                -- upvalues: u268 (copy), GameSpeed (ref), u269 (ref)
                if u268(p270 * GameSpeed.Get()) == false then
                    u269:Disconnect();
                end;
            end);
        end;
    end);
    local v271 = u238:FindFirstChild("Sapling_Heart") or u238:FindFirstChild("Glow");
    local v272 = v271 and (v271:IsA("BasePart") and v271) or nil;

    if v272 then
        local v273 = DreadHeartwood.Heart:Clone();
        v273.Archivable = false;
        v273.Position = Vector3.new(0, 0, 0);
        v273.Parent = v272;
        u243.Heart = v273;
        setEmitting(u243.Heart, true);
    end;

    local u274 = u243.Heart and u243.Heart:FindFirstChildWhichIsA("PointLight");
    local u275 = 0;

    local function u279(p276) -- Line: 638
        -- upvalues: u6 (ref), u238 (copy), u243 (copy), u275 (ref), u274 (copy), u247 (copy)
        if u6[u238] ~= u243 or not u238.Parent then
            return false;
        end;

        u275 = u275 + p276;

        if u274 then
            local v277 = u247[math.clamp(u243.Step, 1, 3)] or 1.2;
            local v278 = u275 % v277 / v277;
            u274.Brightness = (math.exp(-(v278 - 0.1) ^ 2 / 0.003) + math.exp(-(v278 - 0.26) ^ 2 / 0.003) * 0.6) * 1.6 + 0.3;
        end;
    end;

    local u280 = nil;
    u280 = RunService.Heartbeat:Connect(function(p281) -- Line: 217
        -- upvalues: u279 (copy), GameSpeed (ref), u280 (ref)
        if u279(p281 * GameSpeed.Get()) == false then
            u280:Disconnect();
        end;
    end);
    u243.Loop = u280;
    u243.TagConn = u238:GetAttributeChangedSignal("Tag"):Connect(function() -- Line: 650
        -- upvalues: stepOf (ref), u238 (copy), u243 (copy), u245 (copy), u6 (ref), fitScale (ref), RunService (ref), GameSpeed (ref), DreadHeartwood (copy), emitAll (ref), flashLights (ref), Debris (ref), u237 (copy), ReplicatedStorage (ref)
        local v282 = stepOf(u238);

        if u243.Step < v282 and u243.Step > 0 then
            u243.Step = v282;
            local u283 = v282 >= 4 and 1 or u245[v282];
            local u284 = u243;
            local u285 = u284.Scale or u283;
            local u286 = 0;
            u284.GrowToken = (u284.GrowToken or 0) + 1;
            local GrowToken = u284.GrowToken;
            local u287 = 0.45;

            local function u291(p288) -- Line: 583
                -- upvalues: u6 (ref), u284 (copy), GrowToken (copy), u286 (ref), u287 (copy), u285 (copy), u283 (copy), fitScale (ref)
                if u6[u284.Model] ~= u284 or u284.GrowToken ~= GrowToken then
                    return false;
                end;

                u286 = u286 + p288;
                local math_clamp_ret = math.clamp(u286 / u287, 0, 1);
                local v289 = nil or 1.6;
                local v290 = math.clamp(math_clamp_ret, 0, 1) - 1;
                u284.Scale = u285 + (u283 - u285) * (v290 * v290 * ((v289 + 1) * v290 + v289) + 1);
                fitScale(u284, u284.Scale);

                if math_clamp_ret >= 1 then
                    return false;
                end;
            end;

            local u292 = nil;
            u292 = RunService.Heartbeat:Connect(function(p293) -- Line: 217
                -- upvalues: u291 (copy), GameSpeed (ref), u292 (ref)
                if u291(p293 * GameSpeed.Get()) == false then
                    u292:Disconnect();
                end;
            end);
            local u294 = u238;
            local v295, v296, v297 = pcall(function() -- Line: 71
                -- upvalues: u294 (copy)
                return u294:GetBoundingBox();
            end);
            local v298;

            if v295 then
                v298 = v296.Position - Vector3.new(0, v297.Y / 2, 0);
            else
                v298 = nil;
            end;

            if v298 then
                local Step = DreadHeartwood.Step;
                local v299 = v298 + Vector3.new(0, 1.2, 0);

                if Step and v299 then
                    local v300 = Step:Clone();
                    v300.Archivable = false;
                    v300.Parent = workspace.Terrain;
                    v300.WorldPosition = v299;
                    emitAll(v300);
                    flashLights(v300, 0.6);
                    Debris:AddItem(v300, GameSpeed.Time(2));
                end;
            end;

            local v301 = u237;
            local DreadHeartwood3 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadHeartwood");
            local v302 = DreadHeartwood3 and DreadHeartwood3:FindFirstChild("Sounds");

            if v302 then
                v302 = v302:FindFirstChild("HeartwoodTick");
            end;

            local v303 = u238;
            local v304 = v303 and (v303:FindFirstChild("HumanoidRootPart") or v303.PrimaryPart);

            if v302 then
                if not v304 then
                    return;
                end;

                if v301.PlayOnBeat then
                    v301:PlayOnBeat(v302, v304, 0.05);
                end;
            end;
        end;
    end);
end;

function v1.DreadSaplingWither(p305, p306) -- Line: 665
    -- upvalues: ReplicatedStorage (copy), u6 (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), TweenService (copy)
    local DreadHeartwood = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadHeartwood");
    local v307;

    if p306 then
        v307 = u6[p306];
    else
        v307 = p306;
    end;

    if not (DreadHeartwood and p306) then
        return;
    end;

    if v307 and v307.Withered then
        return;
    end;

    if v307 then
        v307.Withered = true;
    end;

    local v308 = p306:FindFirstChild("Sapling_Heart") or p306:FindFirstChild("Glow");

    if not (v308 and (v308:IsA("BasePart") and v308)) then
        v308 = nil;
    end;

    local v309 = v308 and v308.Position;

    if not v309 then
        local v310;

        if p306 then
            v310 = p306:FindFirstChild("Torso") or (p306:FindFirstChild("Chest") or p306:FindFirstChild("Body"));

            if not v310 then
                if p306 then
                    v310 = p306:FindFirstChild("HumanoidRootPart") or p306.PrimaryPart;
                else
                    v310 = p306;
                end;
            end;
        else
            v310 = p306;
        end;

        if v310 then
            v309 = v310.Position + Vector3.new(0, 0, 0);
        else
            v309 = nil;
        end;
    end;

    local Wither = DreadHeartwood.Wither;

    if Wither and v309 then
        local v311 = Wither:Clone();
        v311.Archivable = false;
        v311.Parent = workspace.Terrain;
        v311.WorldPosition = v309;
        emitAll(v311);
        flashLights(v311, 0.6);
        Debris:AddItem(v311, GameSpeed.Time(2.5));
    end;

    local Attribute = DreadHeartwood:GetAttribute("WitherTime");

    for _, descendant in ipairs(p306:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
            TweenService:Create(descendant, GameSpeed.TweenInfo(Attribute), {
                Color = Color3.fromRGB(110, 106, 92),
                Transparency = math.max(descendant.Transparency, 0.4)
            }):Play();
        end;
    end;
end;

function v1.DreadSaplingOff(p312, p313) -- Line: 688
    -- upvalues: u6 (copy), setEmitting (copy), Debris (copy)
    local v314 = u6[p313];

    if not v314 then
        return;
    end;

    u6[p313] = nil;

    if v314.Loop then
        v314.Loop:Disconnect();
    end;

    if v314.TagConn then
        v314.TagConn:Disconnect();
    end;

    local Heart = v314.Heart;

    if not Heart then
        return;
    end;

    setEmitting(Heart, false);
    Debris:AddItem(Heart, 1);
end;

function v1.DreadRegrown(p315, u316) -- Line: 703
    -- upvalues: ReplicatedStorage (copy), u6 (copy), shade (copy), GameSpeed (copy), emitAll (copy), flashLights (copy), Debris (copy), TweenService (copy), RunService (copy)
    local DreadHeartwood = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadHeartwood");

    if not (DreadHeartwood and (u316 and not u316:GetAttribute("DreadRegrowSeen"))) then
        return;
    end;

    u316:SetAttribute("DreadRegrowSeen", true);

    for i, v in pairs(u6) do
        if not v.Withered then
            p315:DreadSaplingWither(i);
        end;
    end;

    local Pivot = u316:GetPivot();
    local success, result = pcall(function() -- Line: 715
        -- upvalues: u316 (copy)
        return u316:GetScale();
    end);
    local u317 = DreadHeartwood:GetAttribute("RiseDepth") * (success and result or 1);
    local Attribute = DreadHeartwood:GetAttribute("RiseAt");
    local Attribute2 = DreadHeartwood:GetAttribute("RiseTime");
    u316:PivotTo(Pivot - Vector3.new(0, u317, 0));
    shade(u316, 0.45, 0.01, "DreadRegrowShade");
    local X = Pivot.Position.X;
    local v318, v319, v320 = pcall(function() -- Line: 71
        -- upvalues: u316 (copy)
        return u316:GetBoundingBox();
    end);
    local v321;

    if v318 then
        v321 = v319.Position - Vector3.new(0, v320.Y / 2, 0);
    else
        v321 = nil;
    end;

    local Vector3_new_ret = Vector3.new(X, (v321 or Pivot.Position).Y + u317, Pivot.Position.Z);
    local u322 = nil;
    GameSpeed.Delay(Attribute - 0.05, function() -- Line: 725
        -- upvalues: DreadHeartwood (copy), Vector3_new_ret (copy), Attribute2 (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref), u322 (ref)
        local Regrow = DreadHeartwood.Regrow;
        local v323 = Vector3_new_ret + Vector3.new(0, 3, 0);
        local v324 = Attribute2 + 2.5;
        local v325;

        if Regrow and v323 then
            v325 = Regrow:Clone();
            v325.Archivable = false;
            v325.Parent = workspace.Terrain;
            v325.WorldPosition = v323;
            emitAll(v325);
            flashLights(v325, 0.6);
            Debris:AddItem(v325, GameSpeed.Time(v324 or 3));
        else
            v325 = nil;
        end;

        if v325 then
            v325 = v325:FindFirstChild("Churn");
        end;

        u322 = v325;

        if u322 then
            u322.Enabled = true;
        end;
    end);
    local DreadHeartwood2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadHeartwood");
    local v326 = DreadHeartwood2 and DreadHeartwood2:FindFirstChild("Sounds");

    if v326 then
        v326 = v326:FindFirstChild("HeartwoodRegrow");
    end;

    local v327;

    if u316 then
        v327 = u316:FindFirstChild("HumanoidRootPart") or u316.PrimaryPart;
    else
        v327 = u316;
    end;

    local v328 = Attribute + 0.25;

    if v326 and (v327 and p315.PlayOnBeat) then
        p315:PlayOnBeat(v326, v327, v328 or 0);
    end;

    local u329 = 0;

    local function u336(p330) -- Line: 734
        -- upvalues: u316 (copy), u329 (ref), Attribute (copy), Attribute2 (copy), Pivot (copy), u317 (copy), u322 (ref), TweenService (ref), GameSpeed (ref), Debris (ref), DreadHeartwood (copy), emitAll (ref), flashLights (ref)
        if not u316.Parent then
            return false;
        end;

        u329 = u329 + p330;
        local math_clamp_ret = math.clamp((u329 - Attribute) / Attribute2, 0, 1);
        local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
        u316:PivotTo(Pivot - Vector3.new(0, u317 * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)), 0));

        if math_clamp_ret >= 1 then
            if u322 then
                u322.Enabled = false;
            end;

            local v331 = u316:FindFirstChild("DreadRegrowShade" or "DreadHollowShade");

            if v331 then
                TweenService:Create(v331, GameSpeed.TweenInfo(0.6), {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                }):Play();
                Debris:AddItem(v331, GameSpeed.Time(0.6) + 0.1);
            end;

            local RegrowHeal = DreadHeartwood.RegrowHeal;
            local v332 = u316;

            if v332 then
                local v333 = v332:FindFirstChild("Torso") or (v332:FindFirstChild("Chest") or v332:FindFirstChild("Body"));

                if v333 then
                    v332 = v333;
                elseif v332 then
                    v332 = v332:FindFirstChild("HumanoidRootPart") or v332.PrimaryPart;
                end;
            end;

            local v334;

            if v332 then
                v334 = v332.Position + Vector3.new(0, 1, 0);
            else
                v334 = nil;
            end;

            if RegrowHeal and v334 then
                local v335 = RegrowHeal:Clone();
                v335.Archivable = false;
                v335.Parent = workspace.Terrain;
                v335.WorldPosition = v334;
                emitAll(v335);
                flashLights(v335, 0.6);
                Debris:AddItem(v335, GameSpeed.Time(2.5));
            end;

            return false;
        end;
    end;

    local u337 = nil;
    u337 = RunService.Heartbeat:Connect(function(p338) -- Line: 217
        -- upvalues: u336 (copy), GameSpeed (ref), u337 (ref)
        if u336(p338 * GameSpeed.Get()) == false then
            u337:Disconnect();
        end;
    end);
end;

function v1.DreadDoubleCall(p339, u340, p341) -- Line: 752
    -- upvalues: ReplicatedStorage (copy), GameSpeed (copy), burst (copy), emitAll (copy), flashLights (copy), Debris (copy), sharedSound (copy), heroes (copy), setEmitting (copy)
    local DreadDoubleShift = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadDoubleShift");

    if not (DreadDoubleShift and u340) then
        return;
    end;

    local Head = u340:FindFirstChild("Head");

    if not Head then
        return;
    end;

    local success, result = pcall(function() -- Line: 761
        -- upvalues: u340 (copy)
        return u340:GetScale();
    end);
    local u342 = success and result and result or 1;
    local u343 = Head.Position + Head.CFrame.LookVector * 0.7 * u342 - workspace.CurrentCamera.CFrame.LookVector * 1.2;
    local Attribute = DreadDoubleShift:GetAttribute("CallAt");
    local Call = DreadDoubleShift.Call;

    if Attribute and Attribute > 0 then
        local u344 = 2;
        GameSpeed.Delay(Attribute, function() -- Line: 168
            -- upvalues: burst (ref), Call (copy), u343 (copy), u344 (copy), u342 (copy)
            burst(Call, u343, u344, u342);
        end);
    else
        burst(Call, u343, 2, u342);
    end;

    local HLamp = u340:FindFirstChild("HLamp", true);

    if HLamp then
        local Lamp = DreadDoubleShift.Lamp;
        local Position = HLamp.Position;

        if Attribute and Attribute > 0 then
            local u345 = 1.5;
            local u346 = nil;
            GameSpeed.Delay(Attribute, function() -- Line: 168
                -- upvalues: burst (ref), Lamp (copy), Position (copy), u345 (copy), u346 (copy)
                burst(Lamp, Position, u345, u346);
            end);
        elseif Lamp and Position then
            local v347 = Lamp:Clone();
            v347.Archivable = false;
            v347.Parent = workspace.Terrain;
            v347.WorldPosition = Position;
            emitAll(v347);
            flashLights(v347, 0.6);
            Debris:AddItem(v347, GameSpeed.Time(1.5));
        end;
    end;

    local DreadDoubleShift2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadDoubleShift");

    if DreadDoubleShift2 then
        DreadDoubleShift2 = DreadDoubleShift2:FindFirstChild("Sounds");
    end;

    if DreadDoubleShift2 then
        DreadDoubleShift2 = DreadDoubleShift2:FindFirstChild("ForemanHorn");
    end;

    if DreadDoubleShift2 and (Head and p339.PlayOnBeat) then
        p339:PlayOnBeat(DreadDoubleShift2, Head, Attribute or 0);
    end;

    local v348 = sharedSound("Foreman.Sounds.Whistle");
    local v349 = Attribute + DreadDoubleShift:GetAttribute("Gap");

    if v348 and (Head and p339.PlayOnBeat) then
        p339:PlayOnBeat(v348, Head, v349 or 0);
    end;

    local Attribute2 = u340:GetAttribute("ForemanOrder");
    local v350;

    if p341 == "Brace" then
        v350 = true;
    elseif type(Attribute2) == "string" then
        v350 = string.find(Attribute2, "Brace") ~= nil;
    else
        v350 = false;
    end;

    if not v350 then
        return;
    end;

    GameSpeed.Delay(Attribute + 0.2, function() -- Line: 780
        -- upvalues: DreadDoubleShift (copy), heroes (ref), setEmitting (ref), GameSpeed (ref), Debris (ref)
        local Trickle = DreadDoubleShift.Trickle;

        for _, v in ipairs((heroes())) do
            local v351;

            if v then
                v351 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;
            else
                v351 = v;
            end;

            if v351 then
                local Position = v351.Position;
                local Attribute3 = Trickle:GetAttribute("Height");
                local v352 = Position + Vector3.new(0, Attribute3, 0);
                local u353 = Trickle:Clone();
                u353.Archivable = false;
                u353.Parent = workspace.Terrain;
                u353.WorldPosition = v352;
                setEmitting(u353, true);
                GameSpeed.Delay(Trickle:GetAttribute("Time"), function() -- Line: 787
                    -- upvalues: u353 (copy), setEmitting (ref), Debris (ref)
                    local v354 = u353;

                    if not v354 then
                        return;
                    end;

                    setEmitting(v354, false);
                    Debris:AddItem(v354, 2);
                end);
            end;
        end;
    end);
end;

function v1.DreadTripleCall(p355, u356) -- Line: 795
    -- upvalues: ReplicatedStorage (copy), sharedSound (copy), GameSpeed (copy), burst (copy), emitAll (copy), flashLights (copy), Debris (copy), heroes (copy), setEmitting (copy)
    local DreadDoubleShift = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadDoubleShift");

    if not (DreadDoubleShift and u356) then
        return;
    end;

    local Head = u356:FindFirstChild("Head");

    if not Head then
        return;
    end;

    local success, result = pcall(function() -- Line: 804
        -- upvalues: u356 (copy)
        return u356:GetScale();
    end);
    local u357 = success and result or 1;
    local v358 = { DreadDoubleShift:GetAttribute("Triple1"), DreadDoubleShift:GetAttribute("Triple2"), DreadDoubleShift:GetAttribute("Triple3") };
    local DreadDoubleShift2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadDoubleShift");

    if DreadDoubleShift2 then
        DreadDoubleShift2 = DreadDoubleShift2:FindFirstChild("Sounds");
    end;

    if DreadDoubleShift2 then
        DreadDoubleShift2 = DreadDoubleShift2:FindFirstChild("ForemanHorn");
    end;

    local v359 = v358[1];

    if DreadDoubleShift2 and (Head and p355.PlayOnBeat) then
        p355:PlayOnBeat(DreadDoubleShift2, Head, v359 or 0);
    end;

    for i = 2, 3 do
        local v360 = sharedSound("Foreman.Sounds.Whistle");
        local v361 = v358[i];

        if v360 and (Head and p355.PlayOnBeat) then
            p355:PlayOnBeat(v360, Head, v361 or 0);
        end;

        GameSpeed.Delay(v358[i], function() -- Line: 812
            -- upvalues: Head (copy), burst (ref), DreadDoubleShift (copy), u357 (ref), i (copy), u356 (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
            if not Head.Parent then
                return;
            end;

            burst(DreadDoubleShift.Call, Head.Position + Head.CFrame.LookVector * 0.7 * u357 - workspace.CurrentCamera.CFrame.LookVector * 1.2, 2, u357);
            local v362 = i == 3 and u356:FindFirstChild("HLamp", true);

            if v362 then
                local Lamp = DreadDoubleShift.Lamp;
                local Position = v362.Position;

                if Lamp then
                    if not Position then
                        return;
                    end;

                    local v363 = Lamp:Clone();
                    v363.Archivable = false;
                    v363.Parent = workspace.Terrain;
                    v363.WorldPosition = Position;
                    emitAll(v363);
                    flashLights(v363, 0.6);
                    Debris:AddItem(v363, GameSpeed.Time(1.5));
                end;
            end;
        end);
        local _ = i;
    end;

    GameSpeed.Delay(v358[2] + 0.2, function() -- Line: 826
        -- upvalues: DreadDoubleShift (copy), heroes (ref), setEmitting (ref), GameSpeed (ref), Debris (ref)
        local Trickle = DreadDoubleShift.Trickle;

        for _, v in ipairs((heroes())) do
            local v364;

            if v then
                v364 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;
            else
                v364 = v;
            end;

            if v364 then
                local Position = v364.Position;
                local Attribute = Trickle:GetAttribute("Height");
                local v365 = Position + Vector3.new(0, Attribute, 0);
                local u366 = Trickle:Clone();
                u366.Archivable = false;
                u366.Parent = workspace.Terrain;
                u366.WorldPosition = v365;
                setEmitting(u366, true);
                GameSpeed.Delay(Trickle:GetAttribute("Time"), function() -- Line: 833
                    -- upvalues: u366 (copy), setEmitting (ref), Debris (ref)
                    local v367 = u366;

                    if not v367 then
                        return;
                    end;

                    setEmitting(v367, false);
                    Debris:AddItem(v367, 2);
                end);
            end;
        end;
    end);
end;

local function deepCurve(p368) -- Line: 841
    local WorldPosition = p368.From.WorldPosition;
    local WorldPosition2 = p368.To.WorldPosition;
    local Lift = p368.Lift;

    return WorldPosition, WorldPosition + Vector3.new(0, Lift, 0) + (WorldPosition2 - WorldPosition) * 0.15, WorldPosition2 + Vector3.new(0, Lift * 1.1, 0) - (WorldPosition2 - WorldPosition) * 0.12, WorldPosition2;
end;

function v1.DreadDeepOn(p369, u370) -- Line: 850
    -- upvalues: ReplicatedStorage (copy), u3 (copy), GameSpeed (copy), burst (copy), emitAll (copy), flashLights (copy), Debris (copy), setCurve (copy), setEmitting (copy), RunService (copy)
    local DreadDeepRoots = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadDeepRoots");

    if not (DreadDeepRoots and (u370 and not u3[u370])) then
        return;
    end;

    local DeepRoot = u370:FindFirstChild("DeepRoot");
    local TetherAttachment = u370:FindFirstChild("TetherAttachment", true);
    local u371 = DeepRoot and DeepRoot:IsA("Beam") and DeepRoot.Attachment1;

    if not (TetherAttachment and u371) then
        return;
    end;

    DeepRoot.Enabled = false;
    local u372 = {
        Grow = 0,
        From = TetherAttachment,
        To = u371,
        Lift = DreadDeepRoots:GetAttribute("Lift")
    };
    u3[u370] = u372;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "DreadDeepA";
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "DreadDeepB";
    Attachment2.Archivable = false;
    Attachment2.Parent = workspace.Terrain;
    local u373 = DreadDeepRoots.Beams.Root:Clone();
    u373.Archivable = false;
    u373.Attachment0 = Attachment;
    u373.Attachment1 = Attachment2;
    u373.TextureSpeed = u373.TextureSpeed * GameSpeed.Get();
    u373.Parent = workspace.Terrain;
    u372.Parts = { Attachment, Attachment2, u373 };
    u372.Beam = u373;
    local WorldPosition = TetherAttachment.WorldPosition;
    local v374 = DreadDeepRoots.Tip:Clone();
    v374.Archivable = false;
    v374.Parent = workspace.Terrain;
    v374.WorldPosition = WorldPosition;
    u372.Tip = v374;
    local Attribute = DreadDeepRoots:GetAttribute("GrowAt");
    local Attribute2 = DreadDeepRoots:GetAttribute("Grow");
    local Attribute3 = DreadDeepRoots:GetAttribute("BeadEvery");
    local Attribute4 = DreadDeepRoots:GetAttribute("BeadTime");
    local Wake = DreadDeepRoots.Wake;
    local WorldPosition2 = TetherAttachment.WorldPosition;

    if Attribute and Attribute > 0 then
        local u375 = 2;
        local u376 = nil;
        GameSpeed.Delay(Attribute, function() -- Line: 168
            -- upvalues: burst (ref), Wake (copy), WorldPosition2 (copy), u375 (copy), u376 (copy)
            burst(Wake, WorldPosition2, u375, u376);
        end);
    elseif Wake and WorldPosition2 then
        local v377 = Wake:Clone();
        v377.Archivable = false;
        v377.Parent = workspace.Terrain;
        v377.WorldPosition = WorldPosition2;
        emitAll(v377);
        flashLights(v377, 0.6);
        Debris:AddItem(v377, GameSpeed.Time(2));
    end;

    local DreadDeepRoots2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadDeepRoots");
    local v378 = DreadDeepRoots2 and DreadDeepRoots2:FindFirstChild("Sounds");

    if v378 then
        v378 = v378:FindFirstChild("DeepRootGrow");
    end;

    local Parent = TetherAttachment.Parent;
    local v379 = Attribute + Attribute2;

    if v378 and (Parent and p369.PlayOnBeat) then
        p369:PlayOnBeat(v378, Parent, v379 or 0);
    end;

    local u380 = 0;
    local u381 = false;
    local u382 = Attribute + Attribute2 + 0.25;
    local Parent2 = u371.Parent;
    local u383 = Parent2 and Parent2:IsA("BasePart") and Parent2.Transparency;

    local function u407(p384) -- Line: 886
        -- upvalues: u3 (ref), u370 (copy), u372 (copy), TetherAttachment (copy), u371 (copy), u380 (ref), Attribute (copy), Attribute2 (copy), u373 (copy), setCurve (ref), Attachment (copy), Attachment2 (copy), setEmitting (ref), u381 (ref), Debris (ref), DreadDeepRoots (copy), emitAll (ref), flashLights (ref), GameSpeed (ref), Parent2 (copy), u383 (copy), u382 (ref), Attribute3 (copy), Attribute4 (copy), RunService (ref)
        if u3[u370] ~= u372 or u372.Snapping then
            return false;
        end;

        if not (TetherAttachment.Parent and u371.Parent) then
            return;
        end;

        u380 = u380 + p384;
        local math_clamp_ret = math.clamp((u380 - Attribute) / Attribute2, 0, 1);
        local v385 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

        if v385 <= 0 then
            u373.Enabled = false;

            return;
        end;

        u373.Enabled = true;
        local v386 = u372;
        local WorldPosition3 = v386.From.WorldPosition;
        local WorldPosition4 = v386.To.WorldPosition;
        local Lift = v386.Lift;
        local v387 = setCurve(u373, Attachment, Attachment2, WorldPosition3, WorldPosition3 + Vector3.new(0, Lift, 0) + (WorldPosition4 - WorldPosition3) * 0.15, WorldPosition4 + Vector3.new(0, Lift * 1.1, 0) - (WorldPosition4 - WorldPosition3) * 0.12, WorldPosition4, v385);
        u372.Grow = v385;

        if v385 < 1 then
            u372.Tip.WorldPosition = v387;
            setEmitting(u372.Tip, true);

            return;
        end;

        if not u381 then
            u381 = true;
            local Tip = u372.Tip;

            if Tip then
                setEmitting(Tip, false);
                Debris:AddItem(Tip, 1);
            end;

            u372.Tip = nil;
            local Anchor = DreadDeepRoots.Anchor;

            if Anchor and WorldPosition4 then
                local v388 = Anchor:Clone();
                v388.Archivable = false;
                v388.Parent = workspace.Terrain;
                v388.WorldPosition = WorldPosition4;
                emitAll(v388);
                flashLights(v388, 0.6);
                Debris:AddItem(v388, GameSpeed.Time(2));
            end;
        end;

        if Parent2 and (Parent2:IsA("BasePart") and u383) then
            local v389 = u380 * DreadDeepRoots:GetAttribute("Throb");
            Parent2.LocalTransparencyModifier = (math.sin(v389) * 0.5 + 0.5) * 0.25;
        end;

        if u382 <= u380 then
            u382 = u380 + Attribute3;
            local u390 = DreadDeepRoots.Bead:Clone();
            u390.Archivable = false;
            u390.Parent = workspace.Terrain;
            u390.WorldPosition = WorldPosition4;
            setEmitting(u390, true);
            local u391 = 0;

            local function u404(p392) -- Line: 922
                -- upvalues: u391 (ref), Attribute4 (ref), u3 (ref), u370 (ref), u372 (ref), TetherAttachment (ref), u371 (ref), u390 (copy), setEmitting (ref), Debris (ref), DreadDeepRoots (ref), emitAll (ref), flashLights (ref), GameSpeed (ref)
                u391 = u391 + p392;
                local math_clamp_ret2 = math.clamp(u391 / Attribute4, 0, 1);

                if u3[u370] ~= u372 or (u372.Snapping or not (TetherAttachment.Parent and u371.Parent)) then
                    local v393 = u390;

                    if v393 then
                        setEmitting(v393, false);
                        Debris:AddItem(v393, 0.5);
                    end;

                    return false;
                end;

                local v394 = u372;
                local WorldPosition5 = v394.From.WorldPosition;
                local WorldPosition6 = v394.To.WorldPosition;
                local Lift2 = v394.Lift;
                local v395 = WorldPosition5 + Vector3.new(0, Lift2, 0) + (WorldPosition6 - WorldPosition5) * 0.15;
                local v396 = WorldPosition6 + Vector3.new(0, Lift2 * 1.1, 0) - (WorldPosition6 - WorldPosition5) * 0.12;
                local math_clamp_ret3 = math.clamp(math_clamp_ret2, 0, 1);
                local v397 = 1 - math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3);
                local v398 = 1 - v397;
                u390.WorldPosition = WorldPosition5 * (v398 * v398 * v398) + v395 * (3 * v398 * v398 * v397) + v396 * (3 * v398 * v397 * v397) + WorldPosition6 * (v397 * v397 * v397);

                if math_clamp_ret2 >= 1 then
                    local v399 = u390;

                    if v399 then
                        setEmitting(v399, false);
                        Debris:AddItem(v399, 0.5);
                    end;

                    local Feed = DreadDeepRoots.Feed;
                    local v400 = u370;

                    if v400 then
                        local v401 = v400:FindFirstChild("Torso") or (v400:FindFirstChild("Chest") or v400:FindFirstChild("Body"));

                        if v401 then
                            v400 = v401;
                        elseif v400 then
                            v400 = v400:FindFirstChild("HumanoidRootPart") or v400.PrimaryPart;
                        end;
                    end;

                    local v402;

                    if v400 then
                        v402 = v400.Position + Vector3.new(0, 0.5, 0);
                    else
                        v402 = nil;
                    end;

                    if Feed and v402 then
                        local v403 = Feed:Clone();
                        v403.Archivable = false;
                        v403.Parent = workspace.Terrain;
                        v403.WorldPosition = v402;
                        emitAll(v403);
                        flashLights(v403, 0.6);
                        Debris:AddItem(v403, GameSpeed.Time(2));
                    end;

                    return false;
                end;
            end;

            local u405 = nil;
            u405 = RunService.Heartbeat:Connect(function(p406) -- Line: 217
                -- upvalues: u404 (copy), GameSpeed (ref), u405 (ref)
                if u404(p406 * GameSpeed.Get()) == false then
                    u405:Disconnect();
                end;
            end);
        end;
    end;

    local u408 = nil;
    u408 = RunService.Heartbeat:Connect(function(p409) -- Line: 217
        -- upvalues: u407 (copy), GameSpeed (ref), u408 (ref)
        if u407(p409 * GameSpeed.Get()) == false then
            u408:Disconnect();
        end;
    end);
    u372.Loop = u408;
end;

function v1.DreadDeepOff(p410, u411, p412, p413) -- Line: 941
    -- upvalues: ReplicatedStorage (copy), u3 (copy), setEmitting (copy), Debris (copy), TweenService (copy), GameSpeed (copy), emitAll (copy), flashLights (copy), burst (copy), setCurve (copy), RunService (copy)
    local DreadDeepRoots = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadDeepRoots");
    local u414 = u3[u411];

    if not u414 then
        return;
    end;

    if u414.Snapping then
        return;
    end;

    u414.Snapping = true;

    if u414.Loop then
        u414.Loop:Disconnect();
    end;

    local Tip = u414.Tip;

    if Tip then
        setEmitting(Tip, false);
        Debris:AddItem(Tip, 0.5);
    end;

    local v415 = u414.To and u414.To.Parent;

    if v415 and v415:IsA("BasePart") then
        v415.LocalTransparencyModifier = 0;
    end;

    local Beam = u414.Beam;
    local u416 = u414.Parts[1];
    local u417 = u414.Parts[2];
    local WorldPosition = u417.WorldPosition;

    if p413 then
        if p413 then
            local v418 = p413:FindFirstChild("Torso") or (p413:FindFirstChild("Chest") or p413:FindFirstChild("Body"));

            if v418 then
                p413 = v418;
            elseif p413 then
                p413 = p413:FindFirstChild("HumanoidRootPart") or p413.PrimaryPart;
            end;
        end;

        local v419;

        if p413 then
            v419 = p413.Position + Vector3.new(0, 0, 0);
        else
            v419 = nil;
        end;

        WorldPosition = v419 or WorldPosition;
    end;

    local function v420() -- Line: 964
        -- upvalues: u3 (ref), u411 (copy), u414 (copy)
        u3[u411] = nil;

        for _, v in ipairs(u414.Parts) do
            v:Destroy();
        end;
    end;

    if not (p412 and DreadDeepRoots) then
        TweenService:Create(Beam, GameSpeed.TweenInfo(0.4), {
            Width0 = 0,
            Width1 = 0
        }):Play();
        GameSpeed.Delay(0.45, v420);

        return;
    end;

    local Snap = DreadDeepRoots.Snap;
    local v421 = WorldPosition;

    if Snap and v421 then
        local v422 = Snap:Clone();
        v422.Archivable = false;
        v422.Parent = workspace.Terrain;
        v422.WorldPosition = v421;
        emitAll(v422);
        flashLights(v422, 0.6);
        Debris:AddItem(v422, GameSpeed.Time(2));
    end;

    local Attribute = DreadDeepRoots:GetAttribute("BackDelay");

    if u414.From.Parent then
        local SnapBack = DreadDeepRoots.SnapBack;
        local WorldPosition2 = u414.From.WorldPosition;

        if Attribute and Attribute > 0 then
            local u423 = 2;
            local u424 = nil;
            GameSpeed.Delay(Attribute, function() -- Line: 168
                -- upvalues: burst (ref), SnapBack (copy), WorldPosition2 (copy), u423 (copy), u424 (copy)
                burst(SnapBack, WorldPosition2, u423, u424);
            end);
        elseif SnapBack and WorldPosition2 then
            local v425 = SnapBack:Clone();
            v425.Archivable = false;
            v425.Parent = workspace.Terrain;
            v425.WorldPosition = WorldPosition2;
            emitAll(v425);
            flashLights(v425, 0.6);
            Debris:AddItem(v425, GameSpeed.Time(2));
        end;
    end;

    if u411.Parent then
        local Highlight = Instance.new("Highlight");
        Highlight.Archivable = false;
        Highlight.FillColor = Color3.fromRGB(220, 255, 240);
        Highlight.FillTransparency = 0.5;
        Highlight.OutlineTransparency = 1;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Parent = u411;
        TweenService:Create(Highlight, GameSpeed.TweenInfo(0.5), {
            FillTransparency = 1
        }):Play();
        Debris:AddItem(Highlight, GameSpeed.Time(0.6));
    end;

    local Attribute2 = DreadDeepRoots:GetAttribute("ShrinkTime");
    local u426 = 0;

    local function u431(p427) -- Line: 993
        -- upvalues: u426 (ref), Attribute2 (copy), u414 (copy), u3 (ref), u411 (copy), WorldPosition (ref), setCurve (ref), Beam (copy), u416 (copy), u417 (copy)
        u426 = u426 + p427;
        local math_clamp_ret = math.clamp(u426 / Attribute2, 0, 1);

        if not u414.From.Parent then
            u3[u411] = nil;

            for _, v in ipairs(u414.Parts) do
                v:Destroy();
            end;

            return false;
        end;

        local WorldPosition2 = u414.From.WorldPosition;
        local v428 = WorldPosition;
        local Lift = u414.Lift;
        local v429 = WorldPosition2 + Vector3.new(0, Lift, 0) + (v428 - WorldPosition2) * 0.15;
        local v430 = v428 + Vector3.new(0, Lift * 1.1, 0) - (v428 - WorldPosition2) * 0.12;
        local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
        setCurve(Beam, u416, u417, WorldPosition2, v429, v430, v428, 1 - 0.85 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)));
        Beam.Transparency = NumberSequence.new(math_clamp_ret * 0.8 + 0.2);

        if math_clamp_ret >= 1 then
            u3[u411] = nil;

            for _, v in ipairs(u414.Parts) do
                v:Destroy();
            end;

            return false;
        end;
    end;

    local u432 = nil;
    u432 = RunService.Heartbeat:Connect(function(p433) -- Line: 217
        -- upvalues: u431 (copy), GameSpeed (ref), u432 (ref)
        if u431(p433 * GameSpeed.Get()) == false then
            u432:Disconnect();
        end;
    end);
end;

local function headPart(p434) -- Line: 1014
    if p434 then
        p434 = p434:FindFirstChild("Head");
    end;

    if not (p434 and (p434:IsA("BasePart") and p434)) then
        p434 = nil;
    end;

    return p434;
end;

function v1.DreadBoneMarkOn(p435, u436) -- Line: 1019
    -- upvalues: ReplicatedStorage (copy), u4 (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), RunService (copy)
    local DreadBoneMark = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadBoneMark");
    local u437;

    if u436 then
        u437 = u436:FindFirstChild("Head");
    else
        u437 = u436;
    end;

    if not (u437 and (u437:IsA("BasePart") and u437)) then
        u437 = nil;
    end;

    if not (DreadBoneMark and (u437 and not u4[u436])) then
        return;
    end;

    local u438 = {};
    u4[u436] = u438;
    local u439 = DreadBoneMark.Fang:Clone();
    u439.Archivable = false;
    u439.Position = Vector3.new(0, 0, 0);
    u439.Parent = u437;
    u438.Holder = u439;
    local Fang = u439:FindFirstChild("Fang");
    local u440;

    if Fang then
        u440 = Fang:FindFirstChild("Image");
    else
        u440 = Fang;
    end;

    local u441 = u439:FindFirstChildWhichIsA("PointLight");
    local Motes = u439:FindFirstChild("Motes");

    if Fang then
        Fang.Enabled = true;
        Fang.Adornee = u439;
    end;

    if u441 then
        u441.Enabled = true;
    end;

    local Pop = DreadBoneMark.Pop;
    local Position = u437.Position;
    local Attribute = DreadBoneMark:GetAttribute("Height");
    local v442 = Position + Vector3.new(0, Attribute, 0);

    if Pop and v442 then
        local v443 = Pop:Clone();
        v443.Archivable = false;
        v443.Parent = workspace.Terrain;
        v443.WorldPosition = v442;
        emitAll(v443);
        flashLights(v443, 0.6);
        Debris:AddItem(v443, GameSpeed.Time(2));
    end;

    local DreadBoneMark2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadBoneMark");

    if DreadBoneMark2 then
        DreadBoneMark2 = DreadBoneMark2:FindFirstChild("Sounds");
    end;

    if DreadBoneMark2 then
        DreadBoneMark2 = DreadBoneMark2:FindFirstChild("BoneMarkTick");
    end;

    local Attribute2, v444 = DreadBoneMark:GetAttribute("PopTime");

    if DreadBoneMark2 and u437 then
        local v445;

        if v444 and v444 ~= 1 then
            v445 = DreadBoneMark2:Clone();
            v445.Volume = DreadBoneMark2.Volume * v444;
        else
            v445 = DreadBoneMark2;
        end;

        if p435.PlayOnBeat then
            p435:PlayOnBeat(v445, u437, Attribute2 or 0);
        end;
    end;

    local Attribute3 = DreadBoneMark:GetAttribute("Radius");
    local Attribute4 = DreadBoneMark:GetAttribute("Speed");
    local Attribute5 = DreadBoneMark:GetAttribute("Height");
    local Attribute6 = DreadBoneMark:GetAttribute("Tilt");
    local Attribute7 = DreadBoneMark:GetAttribute("Fps");
    local Attribute8 = DreadBoneMark:GetAttribute("Front");
    local Attribute9 = DreadBoneMark:GetAttribute("BackTransparency");
    local Attribute10 = DreadBoneMark:GetAttribute("MoteEvery");
    local Attribute11 = DreadBoneMark:GetAttribute("PopTime");
    local u446 = 0;
    local u447 = 0.6;

    local function u458(p448) -- Line: 1053
        -- upvalues: u4 (ref), u436 (copy), u438 (copy), u437 (copy), u446 (ref), Attribute4 (copy), Attribute3 (copy), Attribute5 (copy), Attribute6 (copy), u439 (copy), Attribute8 (copy), Attribute11 (copy), u440 (copy), Attribute7 (copy), Attribute9 (copy), Fang (copy), u441 (copy), u447 (ref), Motes (copy), Attribute10 (copy)
        if u4[u436] ~= u438 or not u437.Parent then
            return false;
        end;

        u446 = u446 + p448;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v449 = -workspace_CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);
        local v450 = v449.Magnitude > 0 and v449.Unit or Vector3.new(0, 0, 1);
        local v451 = u446 * Attribute4;
        local v452 = workspace_CurrentCamera.CFrame.RightVector * math.cos(v451) * Attribute3 + v450 * math.sin(v451) * Attribute3;
        local v453 = Attribute5 + math.sin(v451) * Attribute6;
        local v454 = v452 + Vector3.new(0, v453, 0);
        u439.WorldPosition = u437.Position + v454;
        local v455 = Attribute8 < math.sin(v451);
        local math_clamp_ret = math.clamp(u446 / Attribute11, 0, 1);

        if u440 then
            local v456 = math.floor(u446 * Attribute7) % 16;
            u440.ImageRectOffset = Vector2.new(v456 % 4 * 256, math.floor(v456 / 4) * 256);
            u440.ImageTransparency = v455 and 0 or Attribute9;
        end;

        if Fang then
            local v457 = (math_clamp_ret * 0.4 + 0.6) * 0.75;
            Fang.Size = UDim2.fromScale(v457, v457);
            Fang.Brightness = v455 and 1.15 or 0.7;
        end;

        if u441 then
            u441.Brightness = v455 and 0.7 or 0.25;
        end;

        if u447 <= u446 and Motes then
            u447 = u446 + Attribute10;
            Motes:Emit(1);
        end;
    end;

    local u459 = nil;
    u459 = RunService.Heartbeat:Connect(function(p460) -- Line: 217
        -- upvalues: u458 (copy), GameSpeed (ref), u459 (ref)
        if u458(p460 * GameSpeed.Get()) == false then
            u459:Disconnect();
        end;
    end);
    u438.Loop = u459;
end;

function v1.DreadBoneMarkOff(p461, p462, p463) -- Line: 1087
    -- upvalues: ReplicatedStorage (copy), u4 (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), setEmitting (copy)
    local DreadBoneMark = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadBoneMark");
    local v464 = u4[p462];

    if not v464 then
        return;
    end;

    u4[p462] = nil;

    if v464.Loop then
        v464.Loop:Disconnect();
    end;

    local Holder = v464.Holder;

    if Holder and Holder.Parent then
        if p463 and DreadBoneMark then
            local Break = DreadBoneMark.Break;
            local WorldPosition = Holder.WorldPosition;

            if Break and WorldPosition then
                local v465 = Break:Clone();
                v465.Archivable = false;
                v465.Parent = workspace.Terrain;
                v465.WorldPosition = WorldPosition;
                emitAll(v465);
                flashLights(v465, 0.6);
                Debris:AddItem(v465, GameSpeed.Time(2));
            end;
        end;

        if not Holder then
            return;
        end;

        setEmitting(Holder, false);
        Debris:AddItem(Holder, 0.6);
    end;
end;

function v1.DreadSentenceFan(u466, p467, u468) -- Line: 1106
    -- upvalues: ReplicatedStorage (copy), headTop (copy), sharedSound (copy), GameSpeed (copy), setEmitting (copy), Debris (copy), emitAll (copy), flashLights (copy), u4 (copy), RunService (copy)
    local DreadSentenceMany = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadSentenceMany");

    if not (DreadSentenceMany and (p467 and u468)) then
        return;
    end;

    local v469 = headTop(p467);
    local v470;

    if u468 then
        v470 = u468:FindFirstChild("Torso") or (u468:FindFirstChild("Chest") or u468:FindFirstChild("Body"));

        if not v470 then
            if u468 then
                v470 = u468:FindFirstChild("HumanoidRootPart") or u468.PrimaryPart;
            else
                v470 = u468;
            end;
        end;
    else
        v470 = u468;
    end;

    local u471;

    if v470 then
        u471 = v470.Position + Vector3.new(0, 0.6, 0);
    else
        u471 = nil;
    end;

    if not (v469 and u471) then
        return;
    end;

    local v472 = DreadSentenceMany:GetAttribute("Lift") - 1.2;
    local u473 = v469 + Vector3.new(0, v472, 0);
    local Attribute = DreadSentenceMany:GetAttribute("Launch");
    local Attribute2 = DreadSentenceMany:GetAttribute("Travel");
    local Attribute3 = DreadSentenceMany:GetAttribute("Arc");
    local v474 = Attribute + Attribute2;
    local DreadSentenceMany2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadSentenceMany");

    if DreadSentenceMany2 then
        DreadSentenceMany2 = DreadSentenceMany2:FindFirstChild("Sounds");
    end;

    if DreadSentenceMany2 then
        DreadSentenceMany2 = DreadSentenceMany2:FindFirstChild("OssSentenceMany");
    end;

    local v475;

    if u468 then
        v475 = u468:FindFirstChild("HumanoidRootPart") or u468.PrimaryPart;
    else
        v475 = u468;
    end;

    if DreadSentenceMany2 and (v475 and u466.PlayOnBeat) then
        u466:PlayOnBeat(DreadSentenceMany2, v475, v474 or 0);
    end;

    local v476 = sharedSound("Sounds.OssScytheHit");
    local v477;

    if u468 then
        v477 = u468:FindFirstChild("HumanoidRootPart") or u468.PrimaryPart;
    else
        v477 = u468;
    end;

    if v476 and v477 then
        local v478 = v476:Clone();
        v478.Volume = v476.Volume * 0.7;

        if u466.PlayOnBeat then
            u466:PlayOnBeat(v478, v477, v474 or 0);
        end;
    end;

    GameSpeed.Delay(Attribute, function() -- Line: 1123
        -- upvalues: DreadSentenceMany (copy), u473 (ref), setEmitting (ref), Attribute2 (copy), u468 (copy), u471 (copy), Attribute3 (copy), Debris (ref), emitAll (ref), flashLights (ref), GameSpeed (ref), u4 (ref), u466 (copy), RunService (ref)
        local u479 = DreadSentenceMany.Fan:Clone();
        u479.Archivable = false;
        u479.Parent = workspace.Terrain;
        u479.WorldPosition = u473;
        local Streak = u479:FindFirstChild("Streak");
        setEmitting(u479, true);
        local u480 = 0;

        local function u494(p481) -- Line: 1128
            -- upvalues: u480 (ref), Attribute2 (ref), u468 (ref), u471 (ref), u473 (ref), Attribute3 (ref), u479 (copy), Streak (copy), setEmitting (ref), Debris (ref), DreadSentenceMany (ref), emitAll (ref), flashLights (ref), GameSpeed (ref), u4 (ref), u466 (ref)
            u480 = u480 + p481;
            local math_clamp_ret = math.clamp(u480 / Attribute2, 0, 1);
            local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
            local v482 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
            local v483 = u468;

            if v483 then
                local v484 = v483:FindFirstChild("Torso") or (v483:FindFirstChild("Chest") or v483:FindFirstChild("Body"));

                if v484 then
                    v483 = v484;
                elseif v483 then
                    v483 = v483:FindFirstChild("HumanoidRootPart") or v483.PrimaryPart;
                end;
            end;

            local v485;

            if v483 then
                v485 = v483.Position + Vector3.new(0, 0.6, 0);
            else
                v485 = nil;
            end;

            local v486 = v485 or u471;
            local v487 = u473:Lerp(v486, v482);
            local v488 = Attribute3 * math.sin(3.141592653589793 * v482);
            local v489 = v487 + Vector3.new(0, v488, 0);
            local v490 = v486 - u473;
            u479.WorldCFrame = CFrame.lookAt(v489, v489 + v490);

            if Streak then
                local v491 = workspace.CurrentCamera.CFrame:VectorToObjectSpace(v490);
                local NumberRange_new = NumberRange.new;
                local math_atan2_ret = math.atan2(v491.Y, v491.X);
                Streak.Rotation = NumberRange_new(-math.deg(math_atan2_ret));
            end;

            if math_clamp_ret >= 1 then
                local v492 = u479;

                if v492 then
                    setEmitting(v492, false);
                    Debris:AddItem(v492, 0.5);
                end;

                local Hit = DreadSentenceMany.Hit;

                if Hit and v486 then
                    local v493 = Hit:Clone();
                    v493.Archivable = false;
                    v493.Parent = workspace.Terrain;
                    v493.WorldPosition = v486;
                    emitAll(v493);
                    flashLights(v493, 0.6);
                    Debris:AddItem(v493, GameSpeed.Time(2));
                end;

                if u4[u468] then
                    u466:DreadBoneMarkOff(u468, true);
                end;

                return false;
            end;
        end;

        local u495 = nil;
        u495 = RunService.Heartbeat:Connect(function(p496) -- Line: 217
            -- upvalues: u494 (copy), GameSpeed (ref), u495 (ref)
            if u494(p496 * GameSpeed.Get()) == false then
                u495:Disconnect();
            end;
        end);
    end);
end;

local function partyBack(p497) -- Line: 1153
    if p497 then
        p497 = p497:FindFirstChild("HumanoidRootPart") or p497.PrimaryPart;
    end;

    if not p497 then
        return nil;
    end;

    local l_ipairs = ipairs;
    local Enemies = workspace:FindFirstChild("Enemies");
    local v498 = Vector3.new(0, 0, 0);
    local v499 = 0;

    for _, v in l_ipairs(Enemies and Enemies:GetChildren() or {}) do
        local v500;

        if v then
            v500 = v:FindFirstChild("HumanoidRootPart") or v.PrimaryPart;
        else
            v500 = v;
        end;

        if v500 then
            v498 = v498 + v500.Position;
            v499 = v499 + 1;
        end;
    end;

    local v501 = (v499 > 0 and p497.Position - v498 / v499 or -workspace.CurrentCamera.CFrame.RightVector) * Vector3.new(1, 0, 1);

    return v501.Magnitude > 0.01 and v501.Unit or Vector3.new(1, 0, 0);
end;

local function lurkerPoint(p502, p503) -- Line: 1171
    if p502 then
        p502 = p502.Arm;
    end;

    local v504 = p502 and p502.Parent and p502:FindFirstChild(p503, true);

    return v504 and (v504:IsA("Attachment") and v504.WorldPosition) or nil;
end;

local function cloneArm(p505) -- Line: 1177
    -- upvalues: ReplicatedStorage (copy)
    local DreadLurker = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadLurker");

    if DreadLurker then
        DreadLurker = DreadLurker:FindFirstChild("LurkerArm");
    end;

    if DreadLurker then
        local v506 = DreadLurker:Clone();
        v506.Name = "DreadLurkerArm";
        v506.Archivable = false;

        return v506, true;
    end;

    local l_ipairs = ipairs;
    local Enemies = workspace:FindFirstChild("Enemies");
    local u507 = nil;

    for _, v in l_ipairs(Enemies and Enemies:GetChildren() or {}) do
        if v ~= p505 and v:IsA("Model") and string.find(v:GetAttribute("Name") or v.Name, "Arm") then
            u507 = v;
            break;
        end;
    end;

    if not u507 then
        return nil;
    end;

    local Model = Instance.new("Model");
    Model.Name = "DreadLurkerArm";
    Model.Archivable = false;

    for _, descendant in ipairs(u507:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and descendant.Transparency < 1) then
            local v508 = descendant:Clone();

            for _, child in ipairs(v508:GetChildren()) do
                if not (child:IsA("SurfaceAppearance") or child:IsA("SpecialMesh")) then
                    child:Destroy();
                end;
            end;

            v508.Anchored = true;
            v508.CanCollide = false;
            v508.CanQuery = false;
            v508.CanTouch = false;
            v508.CastShadow = false;
            v508.Parent = Model;
        end;
    end;

    if #Model:GetChildren() == 0 then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 1218
        -- upvalues: u507 (ref)
        return u507:GetPivot();
    end);
    Model.WorldPivot = success and result and result or Model:GetBoundingBox();

    return Model;
end;

local u509 = {
    Reach = "GloomLurkerReach",
    ReachHold = "GloomLurkerReachHold",
    Hook = "GloomLurkerHook",
    Limp = "GloomLurkerLimp"
};

local function lurkerTracks(p510) -- Line: 1229
    -- upvalues: ReplicatedStorage (copy), u509 (copy)
    local v511 = p510:FindFirstChildOfClass("AnimationController");

    if v511 then
        v511 = v511:FindFirstChildOfClass("Animator");
    end;

    if not v511 then
        return nil;
    end;

    v511.PreferLodEnabled = false;
    local AnimationData = require(ReplicatedStorage.Data.AnimationData);
    local v512 = {};

    for i, v in pairs(u509) do
        local v513 = AnimationData[v];

        if v513 then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. v513;
            local success, result = pcall(v511.LoadAnimation, v511, Animation);

            if success and result then
                result.Priority = Enum.AnimationPriority.Action;
                v512[i] = result;
            end;
        end;
    end;

    return next(v512) and v512 and v512 or nil;
end;

local function lurkerPlay(p514, p515, p516, p517) -- Line: 1253
    -- upvalues: GameSpeed (copy)
    local v518 = p514.Tracks and p514.Tracks[p515];

    if not v518 then
        return nil;
    end;

    for i, v in pairs(p514.Tracks) do
        if i ~= p515 and v.IsPlaying then
            v:Stop(p516 or 0.1);
        end;
    end;

    v518.Looped = p517 == true;
    v518:Play(p516 or 0.1);
    v518:AdjustSpeed(p517 and 1 or GameSpeed.Get());

    return v518;
end;

function v1.DreadLurkerWarn(p519, u520, p521) -- Line: 1269
    -- upvalues: ReplicatedStorage (copy), u8 (copy), partyBack (copy), setEmitting (copy), headTop (copy), cloneArm (copy), lurkerTracks (copy), lurkerPlay (copy), GameSpeed (copy), emitAll (copy), flashLights (copy), Debris (copy), RunService (copy)
    local DreadLurker = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadLurker");

    if not (DreadLurker and (u520 and (p521 and not u8[u520]))) then
        return;
    end;

    local v522;

    if p521 then
        v522 = p521:FindFirstChild("HumanoidRootPart") or p521.PrimaryPart;
    else
        v522 = p521;
    end;

    local v523 = partyBack(p521);

    if not (v522 and v523) then
        return;
    end;

    local u524 = {
        Hero = p521,
        Back = v523,
        Holders = {}
    };
    u8[u520] = u524;
    local v525 = (Vector3.new(0, 1, 0)):Cross(v523);
    local Attribute = DreadLurker:GetAttribute("Columns");

    for i = 1, Attribute do
        local v526 = v522.Position + v523 * (DreadLurker:GetAttribute("Back") * 0.55 + i * 0.6) + v525 * ((i - (Attribute + 1) / 2) * 2.4) + Vector3.new(0, 9, 0);
        local v527 = DreadLurker.Warn:Clone();
        v527.Archivable = false;
        v527.Parent = workspace.Terrain;
        v527.WorldPosition = v526;
        setEmitting(v527, true);
        table.insert(u524.Holders, v527);
        local _ = i;
    end;

    local Grit = DreadLurker.Grit;
    local v528 = (headTop(p521) or v522.Position) + Vector3.new(0, 2.5, 0);
    local v529 = Grit:Clone();
    v529.Archivable = false;
    v529.Parent = workspace.Terrain;
    v529.WorldPosition = v528;
    setEmitting(v529, true);
    table.insert(u524.Holders, v529);
    local DreadLurker2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadLurker");

    if DreadLurker2 then
        DreadLurker2 = DreadLurker2:FindFirstChild("Sounds");
    end;

    if DreadLurker2 then
        DreadLurker2 = DreadLurker2:FindFirstChild("LurkerScrape");
    end;

    if DreadLurker2 and (v522 and p519.PlayOnBeat) then
        p519:PlayOnBeat(DreadLurker2, v522, 0.95);
    end;

    local v530, v531 = cloneArm(u520);

    if v530 then
        local v532 = v531 and DreadLurker:GetAttribute("ModelDark") or DreadLurker:GetAttribute("Dark");

        for _, descendant in ipairs(v530:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Color = descendant.Color:Lerp(Color3.new(0, 0, 0), v532);
            end;
        end;

        local v533 = v522.Position + v523 * (v531 and DreadLurker:GetAttribute("ModelBack") or DreadLurker:GetAttribute("Back"));
        local v534 = v531 and DreadLurker:GetAttribute("ModelHeight") or DreadLurker:GetAttribute("Height");
        local v535 = v533 + Vector3.new(0, v534, 0);
        u524.Home = CFrame.lookAt(v535, (Vector3.new(v522.Position.X, v535.Y, v522.Position.Z)));
        v530:PivotTo(u524.Home);
        v530.Parent = workspace.Terrain;
        u524.Arm = v530;

        if v531 then
            u524.Tracks = lurkerTracks(v530);

            if lurkerPlay(u524, "Reach", 0) then
                GameSpeed.Delay(0.9, function() -- Line: 1310
                    -- upvalues: u8 (ref), u520 (copy), u524 (copy), lurkerPlay (ref)
                    if u8[u520] == u524 and not u524.Busy then
                        lurkerPlay(u524, "ReachHold", 0.15, true);
                    end;
                end);
            end;
        end;
    end;

    local u536 = 0;
    local u537 = 0.4;

    local function u545(p538) -- Line: 1320
        -- upvalues: u8 (ref), u520 (copy), u524 (copy), u536 (ref), DreadLurker (copy), u537 (ref), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref)
        if u8[u520] ~= u524 then
            return false;
        end;

        u536 = u536 + p538;

        if u524.Arm and (u524.Home and not (u524.Busy or u524.Tracks)) then
            local v539 = math.sin(u536 * 1.3) * DreadLurker:GetAttribute("Sway");
            u524.Arm:PivotTo(u524.Home * CFrame.new(v539, 0, 0) * CFrame.Angles(0, 0, (math.rad(v539 * 4))));
        end;

        if u524.Arm and u537 <= u536 then
            u537 = u536 + 1.6;
            local v540 = u524;

            if v540 then
                v540 = v540.Arm;
            end;

            local v541 = v540 and v540.Parent and v540:FindFirstChild("HookTip", true);
            local v542 = v541 and (v541:IsA("Attachment") and v541.WorldPosition) or nil;
            local success, result = pcall(function() -- Line: 1332
                -- upvalues: u524 (ref)
                return u524.Arm:GetBoundingBox();
            end);

            if v542 or success then
                local Glint = DreadLurker.Glint;
                local v543 = v542 or result.Position;

                if Glint then
                    if not v543 then
                        return;
                    end;

                    local v544 = Glint:Clone();
                    v544.Archivable = false;
                    v544.Parent = workspace.Terrain;
                    v544.WorldPosition = v543;
                    emitAll(v544);
                    flashLights(v544, 0.6);
                    Debris:AddItem(v544, GameSpeed.Time(1));
                end;
            end;
        end;
    end;

    local u546 = nil;
    u546 = RunService.Heartbeat:Connect(function(p547) -- Line: 217
        -- upvalues: u545 (copy), GameSpeed (ref), u546 (ref)
        if u545(p547 * GameSpeed.Get()) == false then
            u546:Disconnect();
        end;
    end);
    u524.Loop = u546;
end;

function v1.DreadLurkerStrike(u548, u549, p550, u551) -- Line: 1342
    -- upvalues: ReplicatedStorage (copy), u8 (copy), setEmitting (copy), Debris (copy), lurkerPlay (copy), RunService (copy), GameSpeed (copy), burst (copy), emitAll (copy), flashLights (copy), sharedSound (copy)
    local DreadLurker = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadLurker");

    if not (DreadLurker and p550) then
        return;
    end;

    u549 = u549;
    local u552;

    if u549 then
        u552 = u8[u549];
    end;

    if not u552 then
        u548:DreadLurkerWarn(u549, p550);

        if u549 then
            u552 = u8[u549];
        else
            u552 = u549;
        end;
    end;

    local v553;

    if p550 then
        v553 = p550:FindFirstChild("HumanoidRootPart") or p550.PrimaryPart;
    else
        v553 = p550;
    end;

    if not v553 then
        return;
    end;

    local Attribute = DreadLurker:GetAttribute("Reach");

    if u552 then
        u552.Busy = true;

        for _, v in ipairs(u552.Holders) do
            if v then
                setEmitting(v, false);
                Debris:AddItem(v, 1.5);
            end;
        end;

        u552.Holders = {};
    end;

    if p550 then
        local v554 = p550:FindFirstChild("Torso") or (p550:FindFirstChild("Chest") or p550:FindFirstChild("Body"));

        if v554 then
            p550 = v554;
        elseif p550 then
            p550 = p550:FindFirstChild("HumanoidRootPart") or p550.PrimaryPart;
        end;
    end;

    local v555;

    if p550 then
        v555 = p550.Position + Vector3.new(0, 0.2, 0);
    else
        v555 = nil;
    end;

    local u556 = v555 or v553.Position;
    local u557;

    if u552 == nil or u552.Tracks == nil then
        u557 = false;
    else
        u557 = lurkerPlay(u552, u551 and "Limp" or "Hook", 0.1) ~= nil;
    end;

    if u552 and (u552.Arm and (u552.Home and not u557)) then
        local Home = u552.Home;
        local v558 = u556 + u552.Back * 2;
        local v559 = DreadLurker:GetAttribute("ModelLift") or 0;
        local v560 = v558 + Vector3.new(0, v559, 0);
        local CFrame_lookAt_ret = CFrame.lookAt(v560, v560 - u552.Back);
        local u561 = 0;

        local function u563(p562) -- Line: 1371
            -- upvalues: u552 (ref), u561 (ref), Attribute (copy), Home (copy), CFrame_lookAt_ret (copy)
            if not (u552.Arm and u552.Arm.Parent) then
                return false;
            end;

            u561 = u561 + p562;
            local math_clamp_ret = math.clamp(u561 / Attribute, 0, 1);
            u552.Arm:PivotTo(Home:Lerp(CFrame_lookAt_ret, math_clamp_ret * math_clamp_ret));

            if math_clamp_ret >= 1 then
                return false;
            end;
        end;

        local u564 = nil;
        u564 = RunService.Heartbeat:Connect(function(p565) -- Line: 217
            -- upvalues: u563 (copy), GameSpeed (ref), u564 (ref)
            if u563(p565 * GameSpeed.Get()) == false then
                u564:Disconnect();
            end;
        end);
    end;

    if u551 then
        local Caught = DreadLurker.Caught;
        local u566 = u556 - (u552 and u552.Back or Vector3.new(0, 0, 0)) * 1.2;

        if Attribute and Attribute > 0 then
            local u567 = 2;
            local u568 = nil;
            GameSpeed.Delay(Attribute, function() -- Line: 168
                -- upvalues: burst (ref), Caught (copy), u566 (copy), u567 (copy), u568 (copy)
                burst(Caught, u566, u567, u568);
            end);
        elseif Caught and u566 then
            local v569 = Caught:Clone();
            v569.Archivable = false;
            v569.Parent = workspace.Terrain;
            v569.WorldPosition = u566;
            emitAll(v569);
            flashLights(v569, 0.6);
            Debris:AddItem(v569, GameSpeed.Time(2));
        end;

        local v570 = sharedSound("Skills.GloomHoist.Catch.GloomCatch");

        if v570 and (v553 and u548.PlayOnBeat) then
            u548:PlayOnBeat(v570, v553, Attribute or 0);
        end;
    else
        local Rake = DreadLurker.Rake;
        local v571 = Attribute - 0.02;

        if v571 and v571 > 0 then
            local u572 = 2;
            local u573 = nil;
            GameSpeed.Delay(v571, function() -- Line: 168
                -- upvalues: burst (ref), Rake (copy), u556 (copy), u572 (copy), u573 (copy)
                burst(Rake, u556, u572, u573);
            end);
        elseif Rake and u556 then
            local v574 = Rake:Clone();
            v574.Archivable = false;
            v574.Parent = workspace.Terrain;
            v574.WorldPosition = u556;
            emitAll(v574);
            flashLights(v574, 0.6);
            Debris:AddItem(v574, GameSpeed.Time(2));
        end;

        local v575 = sharedSound("Skills.GloomhangHook.GloomHook");

        if v575 and (v553 and u548.PlayOnBeat) then
            u548:PlayOnBeat(v575, v553, Attribute or 0);
        end;
    end;

    GameSpeed.Delay(Attribute + 0.05, function() -- Line: 1390
        -- upvalues: u551 (copy), u548 (copy), u549 (copy), u557 (copy), Attribute (copy)
        if u551 then
            u548:DreadLurkerNumb(u549);

            return;
        end;

        u548:DreadLurkerWithdraw(u549, u557 and math.max(0.5, 1.1 - Attribute - 0.05) or 0.5);
    end);
end;

function v1.DreadLurkerNumb(p576, p577) -- Line: 1399
    -- upvalues: ReplicatedStorage (copy), u8 (copy), setEmitting (copy), Debris (copy), RunService (copy), GameSpeed (copy)
    local DreadLurker = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadLurker");
    local u578;

    if p577 then
        u578 = u8[p577];
    else
        u578 = p577;
    end;

    if not (DreadLurker and u578) then
        return;
    end;

    if u578.Arm and u578.Arm.Parent then
        local v579, v580, v581 = pcall(function() -- Line: 1406
            -- upvalues: u578 (copy)
            return u578.Arm:GetBoundingBox();
        end);

        if v579 then
            local v582;

            if u578 then
                v582 = u578.Arm;
            else
                v582 = u578;
            end;

            local v583 = v582 and v582.Parent and v582:FindFirstChild("HookTip", true);
            local u584 = v583 and (v583:IsA("Attachment") and v583.WorldPosition) or nil or v580.Position - u578.Back * (v581.Magnitude * 0.25);
            local v585;

            if u578 then
                v585 = u578.Arm;
            end;

            local v586 = v585 and v585.Parent and v585:FindFirstChild("Grip", true);
            local u587 = v586 and (v586:IsA("Attachment") and v586.WorldPosition) or nil or v580.Position + u578.Back * (v581.Magnitude * 0.3);
            local u588 = DreadLurker.Numb:Clone();
            u588.Archivable = false;
            u588.Parent = workspace.Terrain;
            u588.WorldPosition = u584;
            setEmitting(u588, true);
            local u589 = 0;

            local function u592(p590) -- Line: 1415
                -- upvalues: u589 (ref), u588 (copy), u584 (copy), u587 (copy), setEmitting (ref), Debris (ref)
                u589 = u589 + p590;
                local math_clamp_ret = math.clamp(u589 / 0.6, 0, 1);
                u588.WorldPosition = u584:Lerp(u587, math_clamp_ret);

                if math_clamp_ret >= 1 then
                    local v591 = u588;

                    if v591 then
                        setEmitting(v591, false);
                        Debris:AddItem(v591, 1);
                    end;

                    return false;
                end;
            end;

            local u593 = nil;
            u593 = RunService.Heartbeat:Connect(function(p594) -- Line: 217
                -- upvalues: u592 (copy), GameSpeed (ref), u593 (ref)
                if u592(p594 * GameSpeed.Get()) == false then
                    u593:Disconnect();
                end;
            end);
        end;

        if u578.Tracks then
            p576:DreadLurkerWithdraw(p577, 0.6);

            return;
        end;

        local Pivot = u578.Arm:GetPivot();
        local v595;

        if u578 then
            v595 = u578.Arm;
        else
            v595 = u578;
        end;

        local v596 = v595 and v595.Parent and v595:FindFirstChild("Grip", true);
        local u597 = v596 and (v596:IsA("Attachment") and v596.WorldPosition) or nil;

        if u597 then
            u597 = CFrame.new(u597) * Pivot.Rotation;
        end;

        local u598;

        if u597 then
            u598 = u597:Inverse() * Pivot;
        else
            u598 = u597;
        end;

        local u599 = DreadLurker:GetAttribute("LimpAngle") or -12;
        local u600 = 0;

        local function u604(p601) -- Line: 1435
            -- upvalues: u578 (copy), u600 (ref), u597 (copy), u599 (copy), u598 (copy), Pivot (copy)
            if not u578.Arm.Parent then
                return false;
            end;

            u600 = u600 + p601;
            local math_clamp_ret = math.clamp(u600 / 0.4, 0, 1);

            if u597 then
                local CFrame_Angles = CFrame.Angles;
                local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
                local v602 = u597 * CFrame_Angles(math.rad(u599 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2))), 0, 0) * u598;
                u578.Arm:PivotTo(v602 + Vector3.new(0, Pivot.Position.Y - v602.Position.Y, 0));
            else
                local Arm = u578.Arm;
                local CFrame_new = CFrame.new;
                local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
                local v603 = Pivot * CFrame_new(0, -1.5 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)), 0);
                local CFrame_Angles = CFrame.Angles;
                local math_clamp_ret3 = math.clamp(math_clamp_ret, 0, 1);
                Arm:PivotTo(v603 * CFrame_Angles(math.rad(-20 * (math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3))), 0, 0));
            end;

            if math_clamp_ret >= 1 then
                return false;
            end;
        end;

        local u605 = nil;
        u605 = RunService.Heartbeat:Connect(function(p606) -- Line: 217
            -- upvalues: u604 (copy), GameSpeed (ref), u605 (ref)
            if u604(p606 * GameSpeed.Get()) == false then
                u605:Disconnect();
            end;
        end);
    end;

    p576:DreadLurkerWithdraw(p577, 0.6);
end;

function v1.DreadLurkerWithdraw(p607, u608, p609) -- Line: 1455
    -- upvalues: ReplicatedStorage (copy), u8 (copy), GameSpeed (copy), setEmitting (copy), Debris (copy), RunService (copy)
    local DreadLurker = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadLurker");
    local u610;

    if u608 then
        u610 = u8[u608];
    else
        u610 = u608;
    end;

    if not u610 then
        return;
    end;

    GameSpeed.Delay(p609 or 0, function() -- Line: 1461
        -- upvalues: u8 (ref), u608 (copy), u610 (copy), setEmitting (ref), Debris (ref), DreadLurker (copy), RunService (ref), GameSpeed (ref)
        if u8[u608] ~= u610 then
            return;
        end;

        u8[u608] = nil;

        if u610.Loop then
            u610.Loop:Disconnect();
        end;

        for _, v in ipairs(u610.Holders) do
            if v then
                setEmitting(v, false);
                Debris:AddItem(v, 1.5);
            end;
        end;

        local Arm = u610.Arm;

        if not (Arm and Arm.Parent) then
            return;
        end;

        local Pivot = Arm:GetPivot();
        local u611 = Pivot + u610.Back * (DreadLurker and DreadLurker:GetAttribute("Back") or 9);
        local u612 = 0;
        local u613 = DreadLurker and DreadLurker:GetAttribute("Withdraw") or 0.6;

        local function u615(p614) -- Line: 1480
            -- upvalues: Arm (copy), u612 (ref), u613 (copy), Pivot (copy), u611 (copy)
            if not Arm.Parent then
                return false;
            end;

            u612 = u612 + p614;
            local math_clamp_ret = math.clamp(u612 / u613, 0, 1);
            local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
            Arm:PivotTo(Pivot:Lerp(u611, math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)));

            for _, descendant in ipairs(Arm:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = math_clamp_ret;
                end;
            end;

            if math_clamp_ret >= 1 then
                Arm:Destroy();

                return false;
            end;
        end;

        local u616 = nil;
        u616 = RunService.Heartbeat:Connect(function(p617) -- Line: 217
            -- upvalues: u615 (copy), GameSpeed (ref), u616 (ref)
            if u615(p617 * GameSpeed.Get()) == false then
                u616:Disconnect();
            end;
        end);
    end);
end;

function v1.DreadDragged(p618, p619) -- Line: 1500
    -- upvalues: ReplicatedStorage (copy), partyBack (copy), setEmitting (copy), sharedSound (copy), GameSpeed (copy), Debris (copy), RunService (copy)
    local DreadLurker = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadLurker");
    local u620;

    if p619 then
        u620 = p619:FindFirstChild("HumanoidRootPart") or p619.PrimaryPart;
    else
        u620 = p619;
    end;

    if not (DreadLurker and u620) then
        return;
    end;

    local u621 = partyBack(p619);
    local u622 = DreadLurker.Drag:Clone();
    u622.Archivable = false;
    u622.Position = Vector3.new(0, -2.6, 0);
    u622.Parent = u620;
    setEmitting(u622, true);
    local v623 = sharedSound("Skills.GloomHoist.Drop.GloomDrop");

    if v623 and (u620 and p618.PlayOnBeat) then
        p618:PlayOnBeat(v623, u620, 0.05);
    end;

    local Attribute = DreadLurker:GetAttribute("Drag");
    GameSpeed.Delay(Attribute, function() -- Line: 1511
        -- upvalues: u622 (copy), setEmitting (ref), Debris (ref)
        local v624 = u622;

        if not v624 then
            return;
        end;

        setEmitting(v624, false);
        Debris:AddItem(v624, 1.5);
    end);

    if not (u620.Anchored and u621) then
        return;
    end;

    local CFrame2 = u620.CFrame;
    local Attribute2 = DreadLurker:GetAttribute("DragDistance");
    local u625 = 0;

    local function u627(p626) -- Line: 1520
        -- upvalues: u620 (copy), u625 (ref), Attribute (copy), Attribute2 (copy), CFrame2 (copy), u621 (copy)
        if not u620.Parent then
            return false;
        end;

        u625 = u625 + p626;
        local math_clamp_ret = math.clamp(u625 / Attribute, 0, 1);
        local math_clamp_ret2 = math.clamp((u625 - Attribute - 0.35) / 0.5, 0, 1);
        local math_clamp_ret3 = math.clamp(math_clamp_ret, 0, 1);
        local math_clamp_ret4 = math.clamp(math_clamp_ret2, 0, 1);
        u620.CFrame = CFrame2 + u621 * (Attribute2 * (math_clamp_ret3 * math_clamp_ret3 * (3 - 2 * math_clamp_ret3) - math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4)));

        if math_clamp_ret2 >= 1 then
            u620.CFrame = CFrame2;

            return false;
        end;
    end;

    local u628 = nil;
    u628 = RunService.Heartbeat:Connect(function(p629) -- Line: 217
        -- upvalues: u627 (copy), GameSpeed (ref), u628 (ref)
        if u627(p629 * GameSpeed.Get()) == false then
            u628:Disconnect();
        end;
    end);
end;

local function eyeFront() -- Line: 1536
    local l_ipairs = ipairs;
    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in l_ipairs(Enemies and Enemies:GetChildren() or {}) do
        local EyeFront = v:FindFirstChild("EyeFront", true);

        if EyeFront and EyeFront:IsA("Attachment") then
            return EyeFront;
        end;
    end;

    return nil;
end;

function v1.DreadSpottedOn(p630, u631) -- Line: 1546
    -- upvalues: ReplicatedStorage (copy), u5 (copy), eyeFront (copy), RunService (copy), GameSpeed (copy), emitAll (copy), flashLights (copy), Debris (copy)
    local DreadSpotted = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadSpotted");
    local u632;

    if u631 then
        u632 = u631:FindFirstChild("Head");
    else
        u632 = u631;
    end;

    if not (u632 and (u632:IsA("BasePart") and u632)) then
        u632 = nil;
    end;

    if not (DreadSpotted and (u632 and not u5[u631])) then
        return;
    end;

    local u633 = {};
    u5[u631] = u633;
    local Attribute = DreadSpotted:GetAttribute("Lift");
    local Sigil = DreadSpotted.Sigil;
    local Vector3_new_ret = Vector3.new(0, u632.Size.Y / 2 + Attribute, 0);
    local u634 = Sigil:Clone();
    u634.Archivable = false;
    u634.Position = Vector3_new_ret or Vector3.new(0, 0, 0);
    u634.Parent = u632;
    u633.Holder = u634;
    local Eye = u634:FindFirstChild("Eye");
    local u635 = u634:FindFirstChildWhichIsA("PointLight");

    if Eye then
        Eye.Adornee = u634;
    end;

    local EyeMark = u632:FindFirstChild("EyeMark");

    if EyeMark and EyeMark:IsA("BillboardGui") then
        u633.Hidden = EyeMark;
        EyeMark.Enabled = false;
    end;

    u633.HeadConn = u632.ChildAdded:Connect(function(p636) -- Line: 1567
        -- upvalues: u633 (copy)
        if p636.Name == "EyeMark" and p636:IsA("BillboardGui") then
            u633.Hidden = p636;
            p636.Enabled = false;
        end;
    end);
    local u637 = eyeFront();
    local Attribute2 = DreadSpotted:GetAttribute("PopAt");

    if u637 then
        local Beams = DreadSpotted:FindFirstChild("Beams");

        if Beams then
            Beams = Beams:FindFirstChild("Shaft");
        end;

        if Beams then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "DreadSpotA";
            Attachment.Archivable = false;
            Attachment.Parent = workspace.Terrain;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Name = "DreadSpotB";
            Attachment2.Archivable = false;
            Attachment2.Parent = workspace.Terrain;
            local u638 = Beams:Clone();
            u638.Archivable = false;
            u638.Attachment0 = Attachment;
            u638.Attachment1 = Attachment2;
            u638.Enabled = true;
            u638.Parent = workspace.Terrain;
            local Attribute3 = DreadSpotted:GetAttribute("ShaftTime");
            local Attribute4 = DreadSpotted:GetAttribute("ShaftOpacity");
            local u639 = 0;

            local function u643(p640) -- Line: 1590
                -- upvalues: u639 (ref), u637 (copy), u632 (copy), Attachment (copy), Attachment2 (copy), u638 (copy), Attribute3 (copy), Attribute4 (copy)
                u639 = u639 + p640;

                if not (u637.Parent and u632.Parent) then
                    Attachment:Destroy();
                    Attachment2:Destroy();
                    u638:Destroy();

                    return false;
                end;

                Attachment.WorldPosition = u637.WorldPosition;
                Attachment2.WorldPosition = u632.Position;
                local v641 = u639 / Attribute3;
                local v642 = math.clamp(v641 / 0.2, 0, 1) * (1 - math.clamp((v641 - 0.6) / 0.4, 0, 1));
                u638.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1 - Attribute4 * v642), NumberSequenceKeypoint.new(1, 1 - Attribute4 * 0.6 * v642) });

                if v641 >= 1 then
                    Attachment:Destroy();
                    Attachment2:Destroy();
                    u638:Destroy();

                    return false;
                end;
            end;

            local u644 = nil;
            u644 = RunService.Heartbeat:Connect(function(p645) -- Line: 217
                -- upvalues: u643 (copy), GameSpeed (ref), u644 (ref)
                if u643(p645 * GameSpeed.Get()) == false then
                    u644:Disconnect();
                end;
            end);
        end;
    end;

    GameSpeed.Delay(Attribute2, function() -- Line: 1612
        -- upvalues: u5 (ref), u631 (copy), u633 (copy), u634 (copy), DreadSpotted (copy), emitAll (ref), flashLights (ref), Debris (ref), GameSpeed (ref), Eye (copy), u635 (copy)
        if u5[u631] ~= u633 or not u634.Parent then
            return;
        end;

        local Pop = DreadSpotted.Pop;
        local WorldPosition = u634.WorldPosition;

        if Pop and WorldPosition then
            local v646 = Pop:Clone();
            v646.Archivable = false;
            v646.Parent = workspace.Terrain;
            v646.WorldPosition = WorldPosition;
            emitAll(v646);
            flashLights(v646, 0.6);
            Debris:AddItem(v646, GameSpeed.Time(1.5));
        end;

        if Eye then
            Eye.Enabled = true;
        end;

        if u635 then
            u635.Enabled = true;
        end;
    end);
    local DreadSpotted2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadSpotted");

    if DreadSpotted2 then
        DreadSpotted2 = DreadSpotted2:FindFirstChild("Sounds");
    end;

    if DreadSpotted2 then
        DreadSpotted2 = DreadSpotted2:FindFirstChild("SpottedMark");
    end;

    if DreadSpotted2 and (u632 and p630.PlayOnBeat) then
        p630:PlayOnBeat(DreadSpotted2, u632, Attribute2 or 0);
    end;

    local Attribute3 = DreadSpotted:GetAttribute("BlinkEvery");
    local Attribute4 = DreadSpotted:GetAttribute("Blink");
    local u647;

    if Eye then
        u647 = Eye.Size;
    else
        u647 = Eye;
    end;

    local u648 = 0;
    local u649 = math.random() * Attribute3;

    local function u654(p650) -- Line: 1630
        -- upvalues: u5 (ref), u631 (copy), u633 (copy), u634 (copy), u648 (ref), Eye (copy), u647 (copy), Attribute2 (copy), u649 (copy), Attribute3 (copy), Attribute4 (copy)
        if u5[u631] ~= u633 or not u634.Parent then
            return false;
        end;

        u648 = u648 + p650;

        if Eye and u647 then
            local v651 = nil or 1.6;
            local v652 = math.clamp((u648 - Attribute2) / 0.25, 0, 1) - 1;
            local v653 = v652 * v652 * ((v651 + 1) * v652 + v651) + 1;
            Eye.Size = UDim2.fromScale(u647.X.Scale * v653, u647.Y.Scale * v653 * ((u648 + u649) % Attribute3 < Attribute4 and 0.35 or 1));
            Eye.Brightness = math.sin(u648 * 2.5) * 0.25 + 1.25;
        end;
    end;

    local u655 = nil;
    u655 = RunService.Heartbeat:Connect(function(p656) -- Line: 217
        -- upvalues: u654 (copy), GameSpeed (ref), u655 (ref)
        if u654(p656 * GameSpeed.Get()) == false then
            u655:Disconnect();
        end;
    end);
    u633.Loop = u655;
end;

function v1.DreadSpottedOff(p657, p658) -- Line: 1645
    -- upvalues: u5 (copy), setEmitting (copy), Debris (copy)
    local v659 = u5[p658];

    if not v659 then
        return;
    end;

    u5[p658] = nil;

    if v659.Loop then
        v659.Loop:Disconnect();
    end;

    if v659.HeadConn then
        v659.HeadConn:Disconnect();
    end;

    if v659.Hidden and v659.Hidden.Parent then
        v659.Hidden.Enabled = true;
    end;

    local Holder = v659.Holder;

    if not Holder then
        return;
    end;

    setEmitting(Holder, false);
    Debris:AddItem(Holder, 0.5);
end;

local function regrowLeft(p660) -- Line: 1663
    local Attribute = p660:GetAttribute("Tag");

    return type(Attribute) == "string" and tonumber(string.match(Attribute, "REGROWS IN (%d+)")) or nil;
end;

local function sunkSpot(p661) -- Line: 1668
    -- upvalues: attachmentPos (copy), surfaceY (copy)
    local v662 = attachmentPos(p661, { "Skull", "Head" });

    if not v662 then
        if p661 then
            local v663 = p661:FindFirstChild("Torso") or (p661:FindFirstChild("Chest") or p661:FindFirstChild("Body"));

            if v663 then
                p661 = v663;
            elseif p661 then
                p661 = p661:FindFirstChild("HumanoidRootPart") or p661.PrimaryPart;
            end;
        end;

        if p661 then
            v662 = p661.Position + Vector3.new(0, 0, 0);
        else
            v662 = nil;
        end;
    end;

    if not v662 then
        return nil;
    end;

    local X = v662.X;
    local v664 = surfaceY(v662);

    return Vector3.new(X, v664, v662.Z);
end;

local function layPips(p665) -- Line: 1676
    -- upvalues: ReplicatedStorage (copy)
    local DreadRegrowth = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadRegrowth");
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Attribute = DreadRegrowth:GetAttribute("PipGap");
    local v666 = #p665.Pips;

    for i, v in ipairs(p665.Pips) do
        v.Offset = workspace_CurrentCamera.CFrame.RightVector * ((i - (v666 + 1) / 2) * Attribute);
    end;
end;

function v1.DreadRegrowthSync(p667, u668) -- Line: 1686
    -- upvalues: ReplicatedStorage (copy), u7 (copy), sunkSpot (copy), setEmitting (copy), layPips (copy), RunService (copy), GameSpeed (copy), Debris (copy), emitAll (copy), flashLights (copy)
    local DreadRegrowth = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadRegrowth");

    if not DreadRegrowth then
        return;
    end;

    local v669;

    if u668:GetAttribute("Submerged") then
        local Attribute = u668:GetAttribute("Tag");
        local v670;

        if type(Attribute) == "string" then
            v670 = tonumber(string.match(Attribute, "REGROWS IN (%d+)")) or nil;
        else
            v670 = nil;
        end;

        v669 = v670 or nil;
    else
        v669 = nil;
    end;

    local u671 = u7[u668];

    if v669 and not u671 then
        local v672 = sunkSpot(u668);

        if not v672 then
            return;
        end;

        local math_clamp_ret = math.clamp(v669 + 1, 1, DreadRegrowth:GetAttribute("Pips"));
        u671 = {
            Spot = v672,
            Pips = {}
        };
        u7[u668] = u671;
        local v673 = DreadRegrowth.Boil:Clone();
        v673.Archivable = false;
        v673.Parent = workspace.Terrain;
        v673.WorldPosition = v672;
        u671.Boil = v673;
        setEmitting(u671.Boil, true);

        for i = 1, math_clamp_ret do
            local v674 = DreadRegrowth.Pip:Clone();
            v674.Archivable = false;
            v674.Parent = workspace.Terrain;
            v674.WorldPosition = v672;
            local Pip = v674:FindFirstChild("Pip");

            if Pip then
                Pip.Adornee = v674;
                Pip.Enabled = true;
            end;

            table.insert(u671.Pips, {
                Holder = v674,
                Phase = i * 1.3
            });
            local _ = i;
        end;

        layPips(u671);
        local Attribute = DreadRegrowth:GetAttribute("PipLift");
        local u675 = 0;

        local function u680(p676) -- Line: 1715
            -- upvalues: u7 (ref), u668 (copy), u671 (ref), u675 (ref), Attribute (copy), DreadRegrowth (copy)
            if u7[u668] ~= u671 then
                return false;
            end;

            u675 = u675 + p676;

            for _, v in ipairs(u671.Pips) do
                if v.Holder.Parent then
                    local Holder = v.Holder;
                    local v677 = u671.Spot + (v.Offset or Vector3.new(0, 0, 0));
                    local v678 = Attribute + math.sin(u675 * 2.2 + v.Phase) * 0.12;
                    Holder.WorldPosition = v677 + Vector3.new(0, v678, 0);
                    local Pip = v.Holder:FindFirstChild("Pip");

                    if Pip then
                        local v679 = DreadRegrowth:GetAttribute("PipSize") * (math.sin(u675 * 4 + v.Phase) * 0.08 + 1);
                        Pip.Size = UDim2.fromScale(v679, v679);
                    end;
                end;
            end;
        end;

        local u681 = nil;
        u681 = RunService.Heartbeat:Connect(function(p682) -- Line: 217
            -- upvalues: u680 (copy), GameSpeed (ref), u681 (ref)
            if u680(p682 * GameSpeed.Get()) == false then
                u681:Disconnect();
            end;
        end);
        u671.Loop = u681;
    end;

    if v669 then
        v669 = math.clamp(v669 + 1, 1, DreadRegrowth:GetAttribute("Pips"));
    end;

    if u671 and (v669 and v669 < #u671.Pips) then
        for i = 1, #u671.Pips - v669 do
            local table_remove_ret = table.remove(u671.Pips);
            local v683;

            if table_remove_ret then
                local WorldPosition = table_remove_ret.Holder.WorldPosition;
                GameSpeed.Delay(0.3, function() -- Line: 1738
                    -- upvalues: table_remove_ret (copy), setEmitting (ref), Debris (ref), DreadRegrowth (copy), WorldPosition (copy), emitAll (ref), flashLights (ref), GameSpeed (ref)
                    local Holder = table_remove_ret.Holder;

                    if Holder then
                        setEmitting(Holder, false);
                        Debris:AddItem(Holder, 0.1);
                    end;

                    local PipPop = DreadRegrowth.PipPop;
                    local v684 = WorldPosition;

                    if PipPop then
                        if not v684 then
                            return;
                        end;

                        local v685 = PipPop:Clone();
                        v685.Archivable = false;
                        v685.Parent = workspace.Terrain;
                        v685.WorldPosition = v684;
                        emitAll(v685);
                        flashLights(v685, 0.6);
                        Debris:AddItem(v685, GameSpeed.Time(1.5));
                    end;
                end);
                v683 = i;
            else
                v683 = i;
            end;
        end;

        local DreadRegrowth2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadRegrowth");
        local v686 = DreadRegrowth2 and DreadRegrowth2:FindFirstChild("Sounds");

        if v686 then
            v686 = v686:FindFirstChild("MurkRegrowBubble");
        end;

        local Spot = u671.Spot;
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "DreadHollowSound";
        Attachment.Archivable = false;
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = Spot;
        Debris:AddItem(Attachment, 8);

        if v686 and (Attachment and p667.PlayOnBeat) then
            p667:PlayOnBeat(v686, Attachment, 0.3);
        end;

        layPips(u671);
    end;
end;

function v1.DreadRegrowthEnd(p687, p688, p689) -- Line: 1749
    -- upvalues: ReplicatedStorage (copy), u7 (copy), TweenService (copy), GameSpeed (copy), setEmitting (copy), Debris (copy), emitAll (copy), flashLights (copy), burst (copy)
    local DreadRegrowth = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadRegrowth");
    local v690 = u7[p688];

    if not (DreadRegrowth and v690) then
        return;
    end;

    u7[p688] = nil;
    local v691 = v690.Boil and v690.Boil:FindFirstChild("Bubbles");

    if p689 and v691 then
        local Attribute = DreadRegrowth:GetAttribute("Ramp");
        TweenService:Create(v691, GameSpeed.TweenInfo(Attribute), {
            Rate = DreadRegrowth:GetAttribute("BoilFast")
        }):Play();
    end;

    for _, v in ipairs(v690.Pips) do
        local WorldPosition = v.Holder.WorldPosition;
        local Holder = v.Holder;

        if Holder then
            setEmitting(Holder, false);
            Debris:AddItem(Holder, 0.1);
        end;

        if p689 then
            local PipPop = DreadRegrowth.PipPop;

            if PipPop then
                if WorldPosition then
                    local v692 = PipPop:Clone();
                    v692.Archivable = false;
                    v692.Parent = workspace.Terrain;
                    v692.WorldPosition = WorldPosition;
                    emitAll(v692);
                    flashLights(v692, 0.6);
                    Debris:AddItem(v692, GameSpeed.Time(1.5));
                end;
            end;
        end;
    end;

    if v690.Loop then
        v690.Loop:Disconnect();
    end;

    local Boil = v690.Boil;

    if Boil then
        setEmitting(Boil, false);
        Debris:AddItem(Boil, 2);
    end;

    if p689 then
        local Attribute = DreadRegrowth:GetAttribute("SecondCrown");
        local Resurface = DreadRegrowth.Resurface;
        local u693 = v690.Spot + Vector3.new(0, 1, 0);
        local u694 = 2.5;
        local u695 = nil;
        GameSpeed.Delay(0.1, function() -- Line: 168
            -- upvalues: burst (ref), Resurface (copy), u693 (copy), u694 (copy), u695 (copy)
            burst(Resurface, u693, u694, u695);
        end);
        local Resurface2 = DreadRegrowth.Resurface;
        local u696 = v690.Spot + workspace.CurrentCamera.CFrame.RightVector * 2 + Vector3.new(0, 0.6, 0);

        if Attribute and Attribute > 0 then
            local u697 = 2.5;
            local u698 = 0.65;
            GameSpeed.Delay(Attribute, function() -- Line: 168
                -- upvalues: burst (ref), Resurface2 (copy), u696 (copy), u697 (copy), u698 (copy)
                burst(Resurface2, u696, u697, u698);
            end);

            return;
        end;

        burst(Resurface2, u696, 2.5, 0.65);
    end;
end;

function v1.DreadBileSpit(p699, u700, u701) -- Line: 1779
    -- upvalues: ReplicatedStorage (copy), attachmentPos (copy), headTop (copy), GameSpeed (copy), setEmitting (copy), Debris (copy), emitAll (copy), flashLights (copy), RunService (copy)
    local DreadBile = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadBile");

    if not (DreadBile and (u700 and u701)) then
        return;
    end;

    local u702 = attachmentPos(u700, { "Mouth" }) or headTop(u700);

    if not u702 then
        return;
    end;

    local Attribute = DreadBile:GetAttribute("Launch");
    local Attribute2 = DreadBile:GetAttribute("Land");
    local Attribute3 = DreadBile:GetAttribute("Arc");
    local u703 = DreadBile.Gather:Clone();
    u703.Archivable = false;
    u703.Parent = workspace.Terrain;
    u703.WorldPosition = u702;
    GameSpeed.Delay(DreadBile:GetAttribute("Gather"), function() -- Line: 1793
        -- upvalues: setEmitting (ref), u703 (copy)
        setEmitting(u703, true);
    end);
    GameSpeed.Delay(Attribute, function() -- Line: 1796
        -- upvalues: u703 (copy), setEmitting (ref), Debris (ref)
        local v704 = u703;

        if not v704 then
            return;
        end;

        setEmitting(v704, false);
        Debris:AddItem(v704, 0.6);
    end);
    local DreadBile2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadBile");

    if DreadBile2 then
        DreadBile2 = DreadBile2:FindFirstChild("Sounds");
    end;

    if DreadBile2 then
        DreadBile2 = DreadBile2:FindFirstChild("GloamBileSplat");
    end;

    local v705;

    if u701 then
        v705 = u701:FindFirstChild("HumanoidRootPart") or u701.PrimaryPart;
    else
        v705 = u701;
    end;

    if DreadBile2 and (v705 and p699.PlayOnBeat) then
        p699:PlayOnBeat(DreadBile2, v705, Attribute2 or 0);
    end;

    GameSpeed.Delay(Attribute, function() -- Line: 1800
        -- upvalues: attachmentPos (ref), u700 (copy), u702 (copy), DreadBile (copy), setEmitting (ref), Attribute2 (copy), Attribute (copy), headTop (ref), u701 (copy), Attribute3 (copy), Debris (ref), emitAll (ref), flashLights (ref), GameSpeed (ref), DreadBile (copy), RunService (ref)
        local u706 = attachmentPos(u700, { "Mouth" }) or u702;
        local u707 = DreadBile.Glob:Clone();
        u707.Archivable = false;
        u707.Parent = workspace.Terrain;
        u707.WorldPosition = u706;
        local Glob = u707:FindFirstChild("Glob");
        setEmitting(u707, true);
        local u708 = Attribute2 - Attribute;
        local u709 = 0;

        local function u721(p710) -- Line: 1807
            -- upvalues: u709 (ref), u708 (copy), headTop (ref), u701 (ref), u706 (copy), Attribute3 (ref), u707 (copy), Glob (copy), setEmitting (ref), Debris (ref), DreadBile (ref), emitAll (ref), flashLights (ref), GameSpeed (ref), DreadBile (ref)
            u709 = u709 + p710;
            local math_clamp_ret = math.clamp(u709 / u708, 0, 1);
            local v711 = headTop(u701) or u706;
            local v712 = u706:Lerp(v711, math_clamp_ret) + Vector3.new(0, Attribute3 * 4 * math_clamp_ret * (1 - math_clamp_ret), 0);
            local v713 = u706:Lerp(v711, (math.min(1, math_clamp_ret + 0.03))) + Vector3.new(0, Attribute3 * 4 * (math_clamp_ret + 0.03) * (1 - math_clamp_ret - 0.03), 0);
            u707.WorldPosition = v712;

            if Glob then
                local v714 = workspace.CurrentCamera.CFrame:VectorToObjectSpace(v713 - v712);
                local NumberRange_new = NumberRange.new;
                local math_atan2_ret = math.atan2(v714.Y, v714.X);
                Glob.Rotation = NumberRange_new(-math.deg(math_atan2_ret));
            end;

            if math_clamp_ret >= 1 then
                local v715 = u707;

                if v715 then
                    setEmitting(v715, false);
                    Debris:AddItem(v715, 0.6);
                end;

                local Splat = DreadBile.Splat;
                local v716 = v711 + Vector3.new(0, 0.2, 0);

                if Splat and v716 then
                    local v717 = Splat:Clone();
                    v717.Archivable = false;
                    v717.Parent = workspace.Terrain;
                    v717.WorldPosition = v716;
                    emitAll(v717);
                    flashLights(v717, 0.6);
                    Debris:AddItem(v717, GameSpeed.Time(2));
                end;

                local v718 = u701;

                if v718 then
                    v718 = v718:FindFirstChild("Head");
                end;

                if not (v718 and (v718:IsA("BasePart") and v718)) then
                    v718 = nil;
                end;

                if v718 then
                    local Drip = DreadBile.Drip;
                    local Vector3_new_ret = Vector3.new(0, -v718.Size.Y * 0.2, 0);
                    local u719 = Drip:Clone();
                    u719.Archivable = false;
                    u719.Position = Vector3_new_ret or Vector3.new(0, 0, 0);
                    u719.Parent = v718;
                    setEmitting(u719, true);
                    GameSpeed.Delay(DreadBile:GetAttribute("DripTime"), function() -- Line: 1826
                        -- upvalues: u719 (copy), setEmitting (ref), Debris (ref)
                        local v720 = u719;

                        if not v720 then
                            return;
                        end;

                        setEmitting(v720, false);
                        Debris:AddItem(v720, 1);
                    end);
                end;

                return false;
            end;
        end;

        local u722 = nil;
        u722 = RunService.Heartbeat:Connect(function(p723) -- Line: 217
            -- upvalues: u721 (copy), GameSpeed (ref), u722 (ref)
            if u721(p723 * GameSpeed.Get()) == false then
                u722:Disconnect();
            end;
        end);
    end);
end;

function v1.DreadBlightDrip(p724, p725, u726) -- Line: 1836
    -- upvalues: ReplicatedStorage (copy), attachmentPos (copy), GameSpeed (copy), setEmitting (copy), Debris (copy), TweenService (copy), headTop (copy), emitAll (copy), flashLights (copy), RunService (copy)
    local DreadBlightwater = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadBlightwater");

    if not (DreadBlightwater and (p725 and u726)) then
        return;
    end;

    local u727, u728 = attachmentPos(p725, { "AimFangs", "Live_Fang", "Jaw" });

    if not u727 then
        return;
    end;

    local Attribute = DreadBlightwater:GetAttribute("Glow");
    local Attribute2 = DreadBlightwater:GetAttribute("Launch");
    local Attribute3 = DreadBlightwater:GetAttribute("Stagger");
    local Attribute4 = DreadBlightwater:GetAttribute("Flight");
    local Attribute5 = DreadBlightwater:GetAttribute("Arc");
    local Attribute6 = DreadBlightwater:GetAttribute("Drops");
    local u729;

    if u728 then
        local Parent = u728.Parent;
        local Position = u728.Position;
        u729 = DreadBlightwater.Fangs:Clone();
        u729.Archivable = false;
        u729.Position = Position or Vector3.new(0, 0, 0);
        u729.Parent = Parent;

        if not u729 then
            u729 = DreadBlightwater.Fangs:Clone();
            u729.Archivable = false;
            u729.Parent = workspace.Terrain;
            u729.WorldPosition = u727;
        end;
    else
        u729 = DreadBlightwater.Fangs:Clone();
        u729.Archivable = false;
        u729.Parent = workspace.Terrain;
        u729.WorldPosition = u727;
    end;

    GameSpeed.Delay(Attribute, function() -- Line: 1852
        -- upvalues: setEmitting (ref), u729 (copy)
        setEmitting(u729, true);
    end);
    GameSpeed.Delay(Attribute2 + Attribute3 * Attribute6 + 0.2, function() -- Line: 1855
        -- upvalues: u729 (copy), setEmitting (ref), Debris (ref)
        local v730 = u729;

        if not v730 then
            return;
        end;

        setEmitting(v730, false);
        Debris:AddItem(v730, 1);
    end);
    local v731 = u729:FindFirstChildWhichIsA("PointLight");

    if v731 then
        v731.Brightness = 0;
        TweenService:Create(v731, GameSpeed.TweenInfo(0.4), {
            Brightness = 1.6
        }):Play();
    end;

    for i = 1, Attribute6 do
        local u732 = i - (Attribute6 + 1) / 2;
        local v733 = Attribute2 + (i - 1) * Attribute3;
        local DreadBlightwater2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadBlightwater");

        if DreadBlightwater2 then
            DreadBlightwater2 = DreadBlightwater2:FindFirstChild("Sounds");
        end;

        if DreadBlightwater2 then
            DreadBlightwater2 = DreadBlightwater2:FindFirstChild("BlightDrip");
        end;

        local v734;

        if u726 then
            v734 = u726:FindFirstChild("HumanoidRootPart") or u726.PrimaryPart;
        else
            v734 = u726;
        end;

        local v735 = v733 + Attribute4;
        local v736 = i == 1 and 1 or 0.7;

        if DreadBlightwater2 and v734 then
            local v737;

            if v736 and v736 ~= 1 then
                v737 = DreadBlightwater2:Clone();
                v737.Volume = DreadBlightwater2.Volume * v736;
            else
                v737 = DreadBlightwater2;
            end;

            if p724.PlayOnBeat then
                p724:PlayOnBeat(v737, v734, v735 or 0);
            end;
        end;

        GameSpeed.Delay(v733, function() -- Line: 1867
            -- upvalues: u728 (copy), u727 (copy), u732 (copy), DreadBlightwater (copy), setEmitting (ref), Attribute4 (copy), headTop (ref), u726 (copy), i (copy), Attribute5 (copy), Debris (ref), emitAll (ref), flashLights (ref), GameSpeed (ref), RunService (ref)
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local u738 = (u728 and (u728.Parent and u728.WorldPosition) or u727) + workspace_CurrentCamera.CFrame.RightVector * u732 * 0.6 + Vector3.new(0, -0.4, 0);
            local u739 = DreadBlightwater.Drop:Clone();
            u739.Archivable = false;
            u739.Parent = workspace.Terrain;
            u739.WorldPosition = u738;
            setEmitting(u739, true);
            local u740 = 0;

            local function u745(p741) -- Line: 1873
                -- upvalues: u740 (ref), Attribute4 (ref), headTop (ref), u726 (ref), u738 (copy), workspace_CurrentCamera (copy), u732 (ref), i (ref), u739 (copy), Attribute5 (ref), setEmitting (ref), Debris (ref), DreadBlightwater (ref), emitAll (ref), flashLights (ref), GameSpeed (ref)
                u740 = u740 + p741;
                local math_clamp_ret = math.clamp(u740 / Attribute4, 0, 1);
                local v742 = (headTop(u726) or u738) + workspace_CurrentCamera.CFrame.RightVector * u732 * 0.45 + Vector3.new(0, (i - 1) * 0.25 + 0.2, 0);
                u739.WorldPosition = u738:Lerp(v742, math_clamp_ret) + Vector3.new(0, Attribute5 * 4 * math_clamp_ret * (1 - math_clamp_ret), 0);

                if math_clamp_ret >= 1 then
                    local v743 = u739;

                    if v743 then
                        setEmitting(v743, false);
                        Debris:AddItem(v743, 0.5);
                    end;

                    local Splash = DreadBlightwater.Splash;

                    if Splash and v742 then
                        local v744 = Splash:Clone();
                        v744.Archivable = false;
                        v744.Parent = workspace.Terrain;
                        v744.WorldPosition = v742;
                        emitAll(v744);
                        flashLights(v744, 0.6);
                        Debris:AddItem(v744, GameSpeed.Time(2));
                    end;

                    return false;
                end;
            end;

            local u746 = nil;
            u746 = RunService.Heartbeat:Connect(function(p747) -- Line: 217
                -- upvalues: u745 (copy), GameSpeed (ref), u746 (ref)
                if u745(p747 * GameSpeed.Get()) == false then
                    u746:Disconnect();
                end;
            end);
        end);
        local _ = i;
    end;

    GameSpeed.Delay(Attribute2 + Attribute4, function() -- Line: 1888
        -- upvalues: u726 (copy), DreadBlightwater (copy), setEmitting (ref), GameSpeed (ref), Debris (ref)
        local v748 = u726;

        if v748 then
            v748 = v748:FindFirstChild("HumanoidRootPart") or v748.PrimaryPart;
        end;

        if not v748 then
            return;
        end;

        local u749 = DreadBlightwater.Linger:Clone();
        u749.Archivable = false;
        u749.Position = Vector3.new(0, 0, 0);
        u749.Parent = v748;
        setEmitting(u749, true);
        GameSpeed.Delay(DreadBlightwater.Linger:GetAttribute("Time"), function() -- Line: 1895
            -- upvalues: u749 (copy), setEmitting (ref), Debris (ref)
            local v750 = u749;

            if not v750 then
                return;
            end;

            setEmitting(v750, false);
            Debris:AddItem(v750, 2);
        end);
    end);
end;

local function magisterHand(p751) -- Line: 1901
    local v752 = p751:FindFirstChild("RightHand", true) or p751:FindFirstChild("Right Arm", true);

    if v752 and v752:IsA("BasePart") then
        return v752.Position - v752.CFrame.UpVector * v752.Size.Y * 0.4;
    end;

    if p751 then
        local v753 = p751:FindFirstChild("Torso") or (p751:FindFirstChild("Chest") or p751:FindFirstChild("Body"));

        if v753 then
            p751 = v753;
        elseif p751 then
            p751 = p751:FindFirstChild("HumanoidRootPart") or p751.PrimaryPart;
        end;
    end;

    if p751 then
        return p751.Position + Vector3.new(0, 1, 0);
    end;

    return nil;
end;

local function sigilModel() -- Line: 1909
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("Sanctum", true);
    end;

    if Map then
        Map = Map:FindFirstChild("SecondCircle");
    end;

    return Map;
end;

function v1.DreadSigilDraw(u754, u755) -- Line: 1915
    -- upvalues: ReplicatedStorage (copy), u9 (copy), magisterHand (copy), setEmitting (copy), Debris (copy), RunService (copy), GameSpeed (copy), burst (copy), emitAll (copy), flashLights (copy)
    local DreadSecondCircle = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadSecondCircle");
    local v756;

    if u755 then
        v756 = u755:GetAttribute("AimPointSigil");
    else
        v756 = u755;
    end;

    if not (DreadSecondCircle and (typeof(v756) == "Vector3" and not u9[u755])) then
        return;
    end;

    local u757 = {
        Point = v756,
        Marks = {},
        Stones = {}
    };
    u9[u755] = u757;
    local Attribute = DreadSecondCircle:GetAttribute("Travel");
    local Attribute2 = DreadSecondCircle:GetAttribute("RiseAt");
    local Attribute3 = DreadSecondCircle:GetAttribute("Rise");
    local Attribute4 = DreadSecondCircle:GetAttribute("RiseTime");
    local u758 = magisterHand(u755);

    if u758 then
        local u759 = DreadSecondCircle.Glyphs:Clone();
        u759.Archivable = false;
        u759.Parent = workspace.Terrain;
        u759.WorldPosition = u758;
        setEmitting(u759, true);
        local u760 = 0;
        local u761 = v756 + Vector3.new(0, 0.6, 0);

        local function u766(p762) -- Line: 1934
            -- upvalues: u760 (ref), Attribute (copy), u759 (copy), u758 (copy), u761 (copy), setEmitting (ref), Debris (ref)
            u760 = u760 + p762;
            local math_clamp_ret = math.clamp((u760 - 0.3) / Attribute, 0, 1);
            local v763 = u758:Lerp(u761, math_clamp_ret);
            local v764 = math.sin(math_clamp_ret * 3.141592653589793) * 3;
            u759.WorldPosition = v763 + Vector3.new(0, v764, 0);

            if math_clamp_ret >= 1 then
                local v765 = u759;

                if v765 then
                    setEmitting(v765, false);
                    Debris:AddItem(v765, 1);
                end;

                return false;
            end;
        end;

        local u767 = nil;
        u767 = RunService.Heartbeat:Connect(function(p768) -- Line: 217
            -- upvalues: u766 (copy), GameSpeed (ref), u767 (ref)
            if u766(p768 * GameSpeed.Get()) == false then
                u767:Disconnect();
            end;
        end);
    end;

    local Rise = DreadSecondCircle.Rise;
    local u769 = v756 + Vector3.new(0, 3, 0);

    if Attribute2 and Attribute2 > 0 then
        local u770 = 2.5;
        local u771 = nil;
        GameSpeed.Delay(Attribute2, function() -- Line: 168
            -- upvalues: burst (ref), Rise (copy), u769 (copy), u770 (copy), u771 (copy)
            burst(Rise, u769, u770, u771);
        end);
    elseif Rise and u769 then
        local v772 = Rise:Clone();
        v772.Archivable = false;
        v772.Parent = workspace.Terrain;
        v772.WorldPosition = u769;
        emitAll(v772);
        flashLights(v772, 0.6);
        Debris:AddItem(v772, GameSpeed.Time(2.5));
    end;

    local DreadSecondCircle2 = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadSecondCircle");
    local v773 = DreadSecondCircle2 and DreadSecondCircle2:FindFirstChild("Sounds");

    if v773 then
        v773 = v773:FindFirstChild("SecondCircle");
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "DreadHollowSound";
    Attachment.Archivable = false;
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v756;
    Debris:AddItem(Attachment, 8);

    if v773 and (Attachment and u754.PlayOnBeat) then
        u754:PlayOnBeat(v773, Attachment, Attribute2 or 0);
    end;

    task.spawn(function() -- Line: 1946
        -- upvalues: u9 (ref), u755 (copy), u757 (copy), Attribute3 (copy), GameSpeed (ref), Attribute2 (copy), Attribute4 (copy), RunService (ref), DreadSecondCircle (copy), burst (ref)
        local u774 = nil;

        for i = 1, 20 do
            u774 = workspace:FindFirstChild("Map");

            if u774 then
                u774 = u774:FindFirstChild("Sanctum", true);
            end;

            if u774 then
                u774 = u774:FindFirstChild("SecondCircle");
            end;

            if u774 then
                break;
            end;

            task.wait(0.1);
            local _ = i;
        end;

        if not u774 or u9[u755] ~= u757 then
            return;
        end;

        local v775 = u774:FindFirstChild("SigilStones_Stone") ~= nil;
        local u776 = {};
        local u777 = {};

        for _, descendant in ipairs(u774:GetDescendants()) do
            if descendant:IsA("BasePart") then
                if not v775 or string.sub(descendant.Name, 1, 12) == "SigilStones_" then
                    u777[descendant] = descendant.CFrame;
                    descendant.CFrame = descendant.CFrame - Vector3.new(0, Attribute3, 0);
                    table.insert(u757.Stones, descendant);
                end;

                if descendant.Material == Enum.Material.Neon then
                    u776[descendant] = descendant.Color;
                    descendant.LocalTransparencyModifier = 1;
                end;
            end;
        end;

        u757.Neon = u776;
        GameSpeed.Delay(Attribute2, function() -- Line: 1975
            -- upvalues: Attribute4 (ref), u777 (copy), Attribute3 (ref), u776 (copy), RunService (ref), GameSpeed (ref), u774 (ref), DreadSecondCircle (ref), burst (ref)
            local u778 = 0;

            local function u780(p779) -- Line: 1977
                -- upvalues: u778 (ref), Attribute4 (ref), u777 (ref), Attribute3 (ref), u776 (ref)
                u778 = u778 + p779;
                local math_clamp_ret = math.clamp(u778 / Attribute4, 0, 1);

                for i, v in pairs(u777) do
                    if i.Parent then
                        local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
                        i.CFrame = v - Vector3.new(0, Attribute3 * (1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2)), 0);
                    end;
                end;

                for i in pairs(u776) do
                    if i.Parent then
                        i.LocalTransparencyModifier = 1 - math.clamp((u778 - Attribute4 * 0.4) / (Attribute4 * 0.8), 0, 1);
                    end;
                end;

                if math_clamp_ret >= 1 and u778 >= Attribute4 * 1.2 then
                    return false;
                end;
            end;

            local u781 = nil;
            u781 = RunService.Heartbeat:Connect(function(p782) -- Line: 217
                -- upvalues: u780 (copy), GameSpeed (ref), u781 (ref)
                if u780(p782 * GameSpeed.Get()) == false then
                    u781:Disconnect();
                end;
            end);
            local v783 = {};

            for _, descendant in ipairs(u774:GetDescendants()) do
                if descendant:IsA("Attachment") and descendant.Name == "StoneTop" then
                    table.insert(v783, descendant.WorldPosition);
                end;
            end;

            if #v783 == 0 then
                for i in pairs(u777) do
                    if i.Size.Y > 1 then
                        local v784 = i.Position + Vector3.new(0, i.Size.Y / 2, 0);
                        table.insert(v783, v784);
                    end;
                end;
            end;

            for i = 1, math.min(#v783, 6) do
                local StoneRise = DreadSecondCircle.StoneRise;
                local u785 = v783[i];
                local u786 = 2;
                local u787 = nil;
                GameSpeed.Delay(0.4, function() -- Line: 168
                    -- upvalues: burst (ref), StoneRise (copy), u785 (copy), u786 (copy), u787 (copy)
                    burst(StoneRise, u785, u786, u787);
                end);
                local _ = i;
            end;
        end);
    end);
    GameSpeed.Delay(DreadSecondCircle:GetAttribute("MarkAt"), function() -- Line: 2012
        -- upvalues: u754 (copy), u755 (copy)
        u754:DreadSigilMarks(u755);
    end);
end;

function v1.DreadSigilMarks(p788, u789) -- Line: 2017
    -- upvalues: ReplicatedStorage (copy), u9 (copy), GameSpeed (copy), setEmitting (copy), RunService (copy)
    local DreadSecondCircle = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadSecondCircle");
    local u790;

    if u789 then
        u790 = u9[u789];
    else
        u790 = u789;
    end;

    if not (DreadSecondCircle and u790) then
        return;
    end;

    local v791 = u789:GetAttribute("SigilMarks") or 0;
    local Attribute = DreadSecondCircle:GetAttribute("MarkSpread");
    local Attribute2 = DreadSecondCircle:GetAttribute("MarkLift");

    while #u790.Marks < v791 do
        local v792 = #u790.Marks + 1;
        local Point = u790.Point;
        local u793 = DreadSecondCircle.Mark:Clone();
        u793.Archivable = false;
        u793.Parent = workspace.Terrain;
        u793.WorldPosition = Point;
        local Glyph = u793:FindFirstChild("Glyph");
        Glyph = Glyph;
        local v794;

        if Glyph then
            v794 = Glyph:FindFirstChild("Image");
        else
            v794 = Glyph;
        end;

        if v794 then
            local v795 = (v792 * 4 + 1) % 16;
            v794.ImageRectOffset = Vector2.new(v795 % 4 * 256, math.floor(v795 / 4) * 256);
        end;

        if Glyph then
            Glyph.Adornee = u793;
        end;

        local u796 = {
            Born = 0,
            Holder = u793,
            Gui = Glyph,
            Index = v792
        };
        table.insert(u790.Marks, u796);
        GameSpeed.Delay((v792 - 1) * DreadSecondCircle:GetAttribute("MarkGap"), function() -- Line: 2040
            -- upvalues: u793 (copy), setEmitting (ref), u796 (copy)
            if u793.Parent then
                setEmitting(u793, true);
                u796.Shown = true;
            end;
        end);
    end;

    if u790.Loop then
        return;
    end;

    local u797 = 0;

    local function u805(p798) -- Line: 2051
        -- upvalues: u9 (ref), u789 (copy), u790 (copy), u797 (ref), Attribute (copy), Attribute2 (copy)
        if u9[u789] ~= u790 then
            return false;
        end;

        u797 = u797 + p798;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v799 = #u790.Marks;

        for i, v in ipairs(u790.Marks) do
            if v.Holder.Parent then
                local v800 = math.sin(u797 * 2 + i * 2) * 0.2;
                local v801 = v.Breaking and (math.random() - 0.5) * 0.15 or 0;
                v.Holder.WorldPosition = u790.Point + workspace_CurrentCamera.CFrame.RightVector * ((v799 > 1 and (((i - 1) / (v799 - 1) - 0.5) * 2 * Attribute or 0) or 0) + v801) + Vector3.new(0, Attribute2 + v800, 0);

                if v.Gui and v.Shown then
                    v.Born = v.Born + p798;
                    local v802 = nil or 1.6;
                    local v803 = math.clamp(v.Born / 0.3, 0, 1) - 1;
                    local v804 = 1.6 * (v803 * v803 * ((v802 + 1) * v803 + v802) + 1);
                    v.Gui.Size = UDim2.fromScale(v804, v804);
                    v.Gui.Brightness = (v.Breaking and 2.6 or 1.5) + math.sin(u797 * 3 + i) * 0.25;
                end;
            end;
        end;
    end;

    local u806 = nil;
    u806 = RunService.Heartbeat:Connect(function(p807) -- Line: 217
        -- upvalues: u805 (copy), GameSpeed (ref), u806 (ref)
        if u805(p807 * GameSpeed.Get()) == false then
            u806:Disconnect();
        end;
    end);
    u790.Loop = u806;
end;

function v1.DreadSigilBreak(u808, p809, p810) -- Line: 2075
    -- upvalues: ReplicatedStorage (copy), u9 (copy), GameSpeed (copy), setEmitting (copy), Debris (copy), emitAll (copy), flashLights (copy), sharedSound (copy)
    local DreadSecondCircle = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadSecondCircle");

    if p809 then
        p809 = u9[p809];
    end;

    if not (DreadSecondCircle and p809) then
        return;
    end;

    local Attribute = DreadSecondCircle:GetAttribute("Jitter");

    for i = 1, p810 do
        local table_remove_ret = table.remove(p809.Marks);
        local v811;

        if table_remove_ret then
            table_remove_ret.Breaking = true;
            GameSpeed.Delay(Attribute, function() -- Line: 2086
                -- upvalues: table_remove_ret (copy), setEmitting (ref), Debris (ref), DreadSecondCircle (copy), emitAll (ref), flashLights (ref), GameSpeed (ref), u808 (copy), sharedSound (ref)
                local WorldPosition = table_remove_ret.Holder.WorldPosition;
                local Holder = table_remove_ret.Holder;

                if Holder then
                    setEmitting(Holder, false);
                    Debris:AddItem(Holder, 0.1);
                end;

                local MarkBreak = DreadSecondCircle.MarkBreak;

                if MarkBreak and WorldPosition then
                    local v812 = MarkBreak:Clone();
                    v812.Archivable = false;
                    v812.Parent = workspace.Terrain;
                    v812.WorldPosition = WorldPosition;
                    emitAll(v812);
                    flashLights(v812, 0.6);
                    Debris:AddItem(v812, GameSpeed.Time(2));
                end;

                local Attachment = Instance.new("Attachment");
                Attachment.Name = "DreadHollowSound";
                Attachment.Archivable = false;
                Attachment.Parent = workspace.Terrain;
                Attachment.WorldPosition = WorldPosition;
                Debris:AddItem(Attachment, 8);
                local v813 = u808;
                local v814 = sharedSound("Under.Sounds.VaelDisrupt");

                if v814 and (Attachment and v813.PlayOnBeat) then
                    v813:PlayOnBeat(v814, Attachment, 0);
                end;

                local v815 = u808;
                local v816 = sharedSound("Under.Sounds.UcBreak");

                if v816 then
                    if not Attachment then
                        return;
                    end;

                    if v815.PlayOnBeat then
                        v815:PlayOnBeat(v816, Attachment, 0.02);
                    end;
                end;
            end);
            v811 = i;
        else
            v811 = i;
        end;
    end;
end;

function v1.DreadSigilErase(p817, p818) -- Line: 2098
    -- upvalues: ReplicatedStorage (copy), u9 (copy), emitAll (copy), flashLights (copy), Debris (copy), GameSpeed (copy), setEmitting (copy), TweenService (copy)
    local DreadSecondCircle = ReplicatedStorage.Storage.FX.Skills:FindFirstChild("DreadSecondCircle");
    local v819;

    if p818 then
        v819 = u9[p818];
    else
        v819 = p818;
    end;

    if not v819 then
        return;
    end;

    u9[p818] = nil;

    if v819.Loop then
        v819.Loop:Disconnect();
    end;

    for _, v in ipairs(v819.Marks) do
        if v.Holder.Parent then
            local MarkBreak = DreadSecondCircle.MarkBreak;
            local WorldPosition = v.Holder.WorldPosition;

            if MarkBreak and WorldPosition then
                local v820 = MarkBreak:Clone();
                v820.Archivable = false;
                v820.Parent = workspace.Terrain;
                v820.WorldPosition = WorldPosition;
                emitAll(v820);
                flashLights(v820, 0.6);
                Debris:AddItem(v820, GameSpeed.Time(2));
            end;

            local Holder = v.Holder;

            if Holder then
                setEmitting(Holder, false);
                Debris:AddItem(Holder, 0.1);
            end;
        end;
    end;

    local Attribute = DreadSecondCircle:GetAttribute("Drain");

    for i, _ in pairs(v819.Neon or {}) do
        if i.Parent then
            TweenService:Create(i, GameSpeed.TweenInfo(Attribute), {
                Color = Color3.fromRGB(70, 66, 74)
            }):Play();
        end;
    end;

    local v821 = 0;

    for _, v in ipairs(v819.Stones) do
        if v.Parent and (v.Size.Y > 1 and v821 < 6) then
            v821 = v821 + 1;
            local Erase = DreadSecondCircle.Erase;
            local v822 = v.Position + Vector3.new(0, v.Size.Y / 2, 0);

            if Erase then
                if v822 then
                    local v823 = Erase:Clone();
                    v823.Archivable = false;
                    v823.Parent = workspace.Terrain;
                    v823.WorldPosition = v822;
                    emitAll(v823);
                    flashLights(v823, 0.6);
                    Debris:AddItem(v823, GameSpeed.Time(2.5));
                end;
            end;
        end;
    end;

    if v821 == 0 then
        local Erase = DreadSecondCircle.Erase;
        local v824 = v819.Point + Vector3.new(0, 1, 0);

        if Erase then
            if not v824 then
                return;
            end;

            local v825 = Erase:Clone();
            v825.Archivable = false;
            v825.Parent = workspace.Terrain;
            v825.WorldPosition = v824;
            emitAll(v825);
            flashLights(v825, 0.6);
            Debris:AddItem(v825, GameSpeed.Time(2.5));
        end;
    end;
end;

local function watchUnit(u826, u827) -- Line: 2132
    -- upvalues: u10 (copy), u2 (ref), u3 (copy), GameSpeed (copy), heroes (copy), u8 (copy), u7 (copy), u9 (copy)
    if not u827:IsA("Model") or u827:GetAttribute("DreadHollowWatched") then
        return;
    end;

    u827:SetAttribute("DreadHollowWatched", true);
    local u828 = u827:GetAttribute("Name") or u827.Name;

    if u10[u828] then
        local function onGraft() -- Line: 2140
            -- upvalues: u827 (copy), u828 (copy), u826 (copy), u2 (ref)
            if not u827:GetAttribute("Grafted") then
                if u2 and (u2.A == u827 or u2.B == u827) then
                    u826:DreadGraftOff();
                end;

                return;
            end;

            if u828 ~= "Hollow Monarch" then
                return;
            end;

            task.spawn(function() -- Line: 2145
                -- upvalues: u827 (ref), u826 (ref)
                for i = 1, 20 do
                    local l_ipairs = ipairs;
                    local Enemies = workspace:FindFirstChild("Enemies");
                    local _ = i;

                    for _, v in l_ipairs(Enemies and Enemies:GetChildren() or {}) do
                        if v ~= u827 and ((v:GetAttribute("Name") or v.Name) == "Blightroot Colossus" and v:GetAttribute("Grafted")) then
                            u826:DreadGraftOn(u827, v);

                            return;
                        end;
                    end;

                    task.wait(0.05);
                end;
            end);
        end;

        u827:GetAttributeChangedSignal("Grafted"):Connect(onGraft);

        if u827:GetAttribute("Grafted") then
            onGraft();
        end;

        u827:GetAttributeChangedSignal("Regrown"):Connect(function() -- Line: 2164
            -- upvalues: u827 (copy), u826 (copy)
            if u827:GetAttribute("Regrown") then
                u826:DreadRegrown(u827);
            end;
        end);

        if u827:GetAttribute("Regrown") then
            task.defer(function() -- Line: 2170
                -- upvalues: u826 (copy), u827 (copy)
                u826:DreadRegrown(u827);
            end);
        end;
    end;

    if string.sub(u828, 1, 17) == "Heartwood Sapling" then
        task.defer(function() -- Line: 2177
            -- upvalues: u826 (copy), u827 (copy)
            u826:DreadSaplingOn(u827);
        end);
    end;

    if u828 == "The Rootbound Foreman" then
        local function onDeep() -- Line: 2183
            -- upvalues: u827 (copy), u826 (copy), u3 (ref), GameSpeed (ref)
            if u827:GetAttribute("DeepRoots") then
                task.spawn(function() -- Line: 2185
                    -- upvalues: u827 (ref), u826 (ref)
                    for i = 1, 20 do
                        if u827:FindFirstChild("DeepRoot") then
                            break;
                        end;

                        task.wait(0.05);
                        local _ = i;
                    end;

                    u826:DreadDeepOn(u827);
                end);

                return;
            end;

            if u3[u827] then
                GameSpeed.Delay(0.2, function() -- Line: 2195
                    -- upvalues: u3 (ref), u827 (ref), u826 (ref)
                    if u3[u827] and not u3[u827].Snapping then
                        u826:DreadDeepOff(u827, false);
                    end;
                end);
            end;
        end;

        u827:GetAttributeChangedSignal("DeepRoots"):Connect(onDeep);

        if u827:GetAttribute("DeepRoots") then
            onDeep();
        end;
    end;

    local Attribute = u827:GetAttribute("Windup");
    u827:GetAttributeChangedSignal("Windup"):Connect(function() -- Line: 2209
        -- upvalues: u827 (copy), Attribute (ref), heroes (ref), u826 (copy), GameSpeed (ref), u8 (ref)
        local Attribute2 = u827:GetAttribute("Windup");
        local v829 = Attribute;
        Attribute = Attribute2;

        if Attribute2 == "GloomLurker" then
            task.spawn(function() -- Line: 2214
                -- upvalues: heroes (ref), u826 (ref), u827 (ref)
                for i = 1, 20 do
                    local _ = i;

                    for _, v in ipairs((heroes())) do
                        if v:GetAttribute("WindupMark") then
                            u826:DreadLurkerWarn(u827, v);

                            return;
                        end;
                    end;

                    task.wait(0.05);
                end;
            end);

            return;
        end;

        if v829 == "GloomLurker" and Attribute2 == nil then
            GameSpeed.Delay(1.5, function() -- Line: 2226
                -- upvalues: u8 (ref), u827 (ref), u826 (ref)
                if u8[u827] and not u8[u827].Busy then
                    u826:DreadLurkerWithdraw(u827, 0);
                end;
            end);
        end;
    end);
    u827:GetAttributeChangedSignal("BoneMarked"):Connect(function() -- Line: 2234
        -- upvalues: u827 (copy), u826 (copy)
        if u827:GetAttribute("BoneMarked") then
            u826:DreadBoneMarkOn(u827);

            return;
        end;

        u826:DreadBoneMarkOff(u827, true);
    end);

    if u827:GetAttribute("BoneMarked") then
        u826:DreadBoneMarkOn(u827);
    end;

    u827:GetAttributeChangedSignal("Spotted"):Connect(function() -- Line: 2245
        -- upvalues: u827 (copy), u826 (copy)
        if u827:GetAttribute("Spotted") then
            u826:DreadSpottedOn(u827);

            return;
        end;

        u826:DreadSpottedOff(u827);
    end);

    if u827:GetAttribute("Spotted") then
        u826:DreadSpottedOn(u827);
    end;

    u827:GetAttributeChangedSignal("LurkerDragged"):Connect(function() -- Line: 2256
        -- upvalues: u827 (copy), u826 (copy)
        if u827:GetAttribute("LurkerDragged") then
            u826:DreadDragged(u827);
        end;
    end);
    local Attribute2 = u827:GetAttribute("Submerged");
    u827:GetAttributeChangedSignal("Tag"):Connect(function() -- Line: 2263
        -- upvalues: u826 (copy), u827 (copy)
        u826:DreadRegrowthSync(u827);
    end);
    u827:GetAttributeChangedSignal("Submerged"):Connect(function() -- Line: 2266
        -- upvalues: u827 (copy), Attribute2 (ref), u826 (copy), u7 (ref)
        local Attribute3 = u827:GetAttribute("Submerged");

        if Attribute2 and not Attribute3 then
            u826:DreadRegrowthEnd(u827, u7[u827] ~= nil);
        end;

        Attribute2 = Attribute3;
    end);
    local Attribute3 = u827:GetAttribute("SigilMarks");
    u827:GetAttributeChangedSignal("AimPointSigil"):Connect(function() -- Line: 2276, Name: onSigil
        -- upvalues: u827 (copy), u826 (copy)
        if typeof(u827:GetAttribute("AimPointSigil")) == "Vector3" then
            u826:DreadSigilDraw(u827);
        end;
    end);

    if typeof(u827:GetAttribute("AimPointSigil")) == "Vector3" then
        u826:DreadSigilDraw(u827);
    end;

    u827:GetAttributeChangedSignal("SigilMarks"):Connect(function() -- Line: 2283
        -- upvalues: u827 (copy), Attribute3 (ref), u826 (copy), GameSpeed (ref), u9 (ref)
        local Attribute4 = u827:GetAttribute("SigilMarks");

        if type(Attribute4) == "number" and (type(Attribute3) == "number" and Attribute4 < Attribute3) then
            if Attribute4 <= 0 then
                u826:DreadSigilBreak(u827, Attribute3 - Attribute4);
                GameSpeed.Delay(0.25, function() -- Line: 2288
                    -- upvalues: u826 (ref), u827 (ref)
                    u826:DreadSigilErase(u827);
                end);
            else
                u826:DreadSigilBreak(u827, Attribute3 - Attribute4);
            end;
        elseif type(Attribute4) == "number" and u9[u827] then
            u826:DreadSigilMarks(u827);
        end;

        Attribute3 = Attribute4;
    end);

    local function gone() -- Line: 2301
        -- upvalues: u826 (copy), u827 (copy), u3 (ref), u8 (ref), u9 (ref), u2 (ref)
        u826:DreadBoneMarkOff(u827, false);
        u826:DreadSpottedOff(u827);
        u826:DreadSaplingOff(u827);
        u826:DreadRegrowthEnd(u827, false);

        if u3[u827] then
            u826:DreadDeepOff(u827, false);
        end;

        if u8[u827] then
            u826:DreadLurkerWithdraw(u827, 0);
        end;

        if u9[u827] then
            u826:DreadSigilErase(u827);
        end;

        if u2 and (u2.A == u827 or u2.B == u827) then
            u826:DreadGraftOff();
        end;
    end;

    u827:GetAttributeChangedSignal("Dead"):Connect(function() -- Line: 2319
        -- upvalues: u827 (copy), gone (copy)
        if u827:GetAttribute("Dead") then
            gone();
        end;
    end);
    local v830 = u827:FindFirstChildOfClass("Humanoid");

    if v830 then
        v830.Died:Connect(gone);
    end;

    u827.AncestryChanged:Connect(function() -- Line: 2328
        -- upvalues: u827 (copy), gone (copy)
        if not u827.Parent then
            gone();
        end;
    end);
end;

function v1.DreadHollowWatch(u831) -- Line: 2335
    -- upvalues: charsOf (copy), stageOf (copy), u3 (copy), watchUnit (copy)
    local v832 = u831.SkillHooks or getmetatable(u831) and getmetatable(u831).SkillHooks;

    if v832 then
        local function u835(...) -- Line: 2338
            -- upvalues: charsOf (ref), stageOf (ref), u831 (copy)
            local v833, v834 = charsOf(...);

            if stageOf(...) == "Split" then
                u831:DreadGraftSplit(v833, v834);
            end;
        end;

        local DreadGraft = v832.DreadGraft;

        function v832.DreadGraft(...) -- Line: 207
            -- upvalues: DreadGraft (copy), u835 (copy)
            if DreadGraft then
                DreadGraft(...);
            end;

            u835(...);
        end;

        local function u837(...) -- Line: 2344
            -- upvalues: charsOf (ref), stageOf (ref), u831 (copy)
            local v836 = charsOf(...);

            if stageOf(...) == "Wither" then
                u831:DreadSaplingWither(v836);
            end;
        end;

        local DreadHeartwood = v832.DreadHeartwood;

        function v832.DreadHeartwood(...) -- Line: 207
            -- upvalues: DreadHeartwood (copy), u837 (copy)
            if DreadHeartwood then
                DreadHeartwood(...);
            end;

            u837(...);
        end;

        local function u839(...) -- Line: 2350
            -- upvalues: charsOf (ref), stageOf (ref), u831 (copy)
            local v838 = charsOf(...);

            if stageOf(...) == "Triple" then
                u831:DreadTripleCall(v838);

                return;
            end;

            u831:DreadDoubleCall(v838, stageOf(...));
        end;

        local DreadDoubleShift = v832.DreadDoubleShift;

        function v832.DreadDoubleShift(...) -- Line: 207
            -- upvalues: DreadDoubleShift (copy), u839 (copy)
            if DreadDoubleShift then
                DreadDoubleShift(...);
            end;

            u839(...);
        end;

        local function u842(...) -- Line: 2358
            -- upvalues: charsOf (ref), stageOf (ref), u831 (copy)
            local v840, v841 = charsOf(...);

            if stageOf(...) == "Snap" then
                u831:DreadDeepOff(v840, true, v841);
            end;
        end;

        local DreadDeepRoots = v832.DreadDeepRoots;

        function v832.DreadDeepRoots(...) -- Line: 207
            -- upvalues: DreadDeepRoots (copy), u842 (copy)
            if DreadDeepRoots then
                DreadDeepRoots(...);
            end;

            u842(...);
        end;

        local function u844(...) -- Line: 2364
            -- upvalues: charsOf (ref), stageOf (ref), u3 (ref), u831 (copy)
            local v843 = charsOf(...);

            if stageOf(...) == "Snap" and (v843 and u3[v843]) then
                u831:DreadDeepOff(v843, true);
            end;
        end;

        local ForemanTether = v832.ForemanTether;

        function v832.ForemanTether(...) -- Line: 207
            -- upvalues: ForemanTether (copy), u844 (copy)
            if ForemanTether then
                ForemanTether(...);
            end;

            u844(...);
        end;

        local function u847(...) -- Line: 2370
            -- upvalues: charsOf (ref), stageOf (ref), u831 (copy)
            local v845, v846 = charsOf(...);

            if stageOf(...) == "Fan" then
                u831:DreadSentenceFan(v845, v846);
            end;
        end;

        local DreadSentenceMany = v832.DreadSentenceMany;

        function v832.DreadSentenceMany(...) -- Line: 207
            -- upvalues: DreadSentenceMany (copy), u847 (copy)
            if DreadSentenceMany then
                DreadSentenceMany(...);
            end;

            u847(...);
        end;

        local function u851(...) -- Line: 2376
            -- upvalues: charsOf (ref), stageOf (ref), u831 (copy)
            local v848, v849 = charsOf(...);
            local v850 = stageOf(...);

            if v850 == "Hook" or v850 == "Caught" then
                u831:DreadLurkerStrike(v848, v849, v850 == "Caught");
            end;
        end;

        local DreadLurker = v832.DreadLurker;

        function v832.DreadLurker(...) -- Line: 207
            -- upvalues: DreadLurker (copy), u851 (copy)
            if DreadLurker then
                DreadLurker(...);
            end;

            u851(...);
        end;

        local MirejawSpit = v832.MirejawSpit;

        function v832.MirejawSpit(p852, p853, p854, ...) -- Line: 2384
            -- upvalues: u831 (copy), MirejawSpit (copy)
            if p853 and (p853:GetAttribute("Name") or p853.Name) == "Gloamjaw" then
                u831:DreadBileSpit(p853, p854);

                return;
            end;

            if MirejawSpit then
                MirejawSpit(p852, p853, p854, ...);
            end;
        end;

        local function u857(...) -- Line: 2391
            -- upvalues: charsOf (ref), stageOf (ref), u831 (copy)
            local v855, v856 = charsOf(...);

            if stageOf(...) == "Drip" then
                u831:DreadBlightDrip(v855, v856);
            end;
        end;

        local DreadBlightwater = v832.DreadBlightwater;

        function v832.DreadBlightwater(...) -- Line: 207
            -- upvalues: DreadBlightwater (copy), u857 (copy)
            if DreadBlightwater then
                DreadBlightwater(...);
            end;

            u857(...);
        end;
    end;

    if u831.GroveMend and not u831.DreadGroveMendWrapped then
        local GroveMend = u831.GroveMend;
        u831.DreadGroveMendWrapped = true;

        function u831.GroveMend(p858, p859, p860, p861, ...) -- Line: 2402
            -- upvalues: GroveMend (copy)
            if p858:DreadGraftMendRoute(p860, p861) then
                p858:DreadGraftMend(p859, p860, p861);

                return;
            end;

            GroveMend(p858, p859, p860, p861, ...);
        end;
    end;

    local function scan(p862) -- Line: 2411
        -- upvalues: watchUnit (ref), u831 (copy)
        for _, child in ipairs(p862:GetChildren()) do
            watchUnit(u831, child);
        end;

        p862.ChildAdded:Connect(function(p863) -- Line: 2415
            -- upvalues: watchUnit (ref), u831 (ref)
            watchUnit(u831, p863);
        end);
    end;

    task.spawn(function() -- Line: 2419
        -- upvalues: scan (copy)
        scan(workspace:WaitForChild("Enemies"));
    end);
    task.spawn(function() -- Line: 2422
        -- upvalues: scan (copy)
        scan(workspace:WaitForChild("Players"));
    end);
end;

return v1;
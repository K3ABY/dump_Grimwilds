-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(150, 236, 206);
local Color3_fromRGB_ret2 = Color3.fromRGB(196, 255, 236);
local Color3_fromRGB_ret3 = Color3.fromRGB(58, 66, 62);
local Color3_fromRGB_ret4 = Color3.fromRGB(46, 58, 58);
local Color3_fromRGB_ret5 = Color3.fromRGB(226, 240, 234);
local v1 = {
    SkillHooks = {}
};

local function kit(p2) -- Line: 32
    -- upvalues: FX (copy)
    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild(p2);
    end;

    return Mire;
end;

local function ignoreFolder() -- Line: 37
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function animate(u3, u4, u5) -- Line: 41
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u6 = GameSpeed.Clock();
    local u7 = nil;
    u7 = RunService.Heartbeat:Connect(function() -- Line: 44
        -- upvalues: GameSpeed (ref), u6 (copy), u3 (copy), u4 (copy), u7 (ref), u5 (copy)
        local v8 = (GameSpeed.Clock() - u6) / u3;
        local math_clamp_ret = math.clamp(v8, 0, 1);
        local v9 = u4(math_clamp_ret);

        if math_clamp_ret >= 1 or v9 == false then
            u7:Disconnect();

            if u5 then
                u5();
            end;
        end;
    end);

    return u7;
end;

local function terrainAttachment(p10) -- Line: 57
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p10;
    Attachment.Parent = workspace.Terrain;

    return Attachment;
end;

local function torsoOf(p11) -- Line: 64
    if p11 then
        p11 = p11:FindFirstChild("Torso") or (p11:FindFirstChild("UpperTorso") or p11:FindFirstChild("HumanoidRootPart"));
    end;

    return p11;
end;

local function find(p12, p13) -- Line: 68
    if p12 then
        p12 = p12:FindFirstChild(p13, true);
    end;

    if not (p12 and (p12:IsA("Attachment") and p12)) then
        p12 = nil;
    end;

    return p12;
end;

local function groundBelow(p14, p15) -- Line: 73
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local table_clone_ret = table.clone(p15 or {});

    for _, v in { "Enemies", "Players", "IgnoreFolder" } do
        local v16 = workspace:FindFirstChild(v);

        if v16 then
            table.insert(table_clone_ret, v16);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
    local v17 = workspace:Raycast(p14 + Vector3.new(0, 1, 0), Vector3.new(0, -16, 0), RaycastParams_new_ret);

    return v17 and v17.Position.Y or p14.Y - 3;
end;

local function setParts(p18, p19) -- Line: 88
    for _, descendant in ipairs(p18:GetDescendants()) do
        if descendant:IsA("BasePart") then
            p19(descendant);
        end;
    end;
end;

local function fadeOut(u20, u21) -- Line: 96
    -- upvalues: setParts (copy), GameSpeed (copy), RunService (copy)
    local u22 = {};
    setParts(u20, function(p23) -- Line: 98
        -- upvalues: u22 (copy)
        u22[p23] = p23.Transparency;
    end);

    local function u25(p24) -- Line: 101
        -- upvalues: u22 (copy)
        for i, v in pairs(u22) do
            if i.Parent then
                i.Transparency = v + (1 - v) * p24;
            end;
        end;
    end;

    local function u26() -- Line: 107
        -- upvalues: u20 (copy)
        u20:Destroy();
    end;

    local u27 = GameSpeed.Clock();
    local u28 = nil;
    u28 = RunService.Heartbeat:Connect(function() -- Line: 44
        -- upvalues: GameSpeed (ref), u27 (copy), u21 (copy), u25 (copy), u28 (ref), u26 (copy)
        local v29 = (GameSpeed.Clock() - u27) / u21;
        local math_clamp_ret = math.clamp(v29, 0, 1);
        local v30 = u25(math_clamp_ret);

        if math_clamp_ret >= 1 or v30 == false then
            u28:Disconnect();

            if u26 then
                u26();
            end;
        end;
    end);
end;

local function isLeech(p31) -- Line: 112
    local v32 = p31:IsA("Model") and p31.Name:find("^Mirethirst Leech") ~= nil;

    return v32;
end;

local function isWraith(p33) -- Line: 116
    local v34 = p33:IsA("Model") and p33.Name:find("^Stillwater Wraith") ~= nil;

    return v34;
end;

function v1.MireLeechEntry(p35, p36) -- Line: 120
    -- upvalues: FX (copy), setParts (copy)
    p35.MireLeeches = p35.MireLeeches or {};
    local v37 = p35.MireLeeches[p36];

    if v37 then
        return v37;
    end;

    local v38;

    if p36 then
        v38 = p36:FindFirstChild("Mouth", true);
    else
        v38 = p36;
    end;

    if not (v38 and (v38:IsA("Attachment") and v38)) then
        v38 = nil;
    end;

    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("LeechDrip");
    end;

    if not (v38 and Mire) then
        return nil;
    end;

    local v39 = Mire:Clone();
    v39.Parent = v38;
    local u40 = {};
    setParts(p36, function(p41) -- Line: 134
        -- upvalues: u40 (copy)
        if p41.Material == Enum.Material.Neon and not p41.Name:find("^Latchling") then
            table.insert(u40, {
                Part = p41,
                Colour = p41.Color
            });
        end;
    end);
    local v42 = {
        Model = p36,
        Drip = v39,
        Veins = u40
    };
    p35.MireLeeches[p36] = v42;

    return v42;
end;

function v1.MireWraithEntry(p43, p44) -- Line: 144
    -- upvalues: FX (copy)
    p43.MireWraiths = p43.MireWraiths or {};
    local v45 = p43.MireWraiths[p44];

    if v45 then
        return v45;
    end;

    local v46;

    if p44 then
        v46 = p44:FindFirstChild("Core", true);
    else
        v46 = p44;
    end;

    if not (v46 and (v46:IsA("Attachment") and v46)) then
        v46 = nil;
    end;

    local v47;

    if p44 then
        v47 = p44:FindFirstChild("Base", true);
    else
        v47 = p44;
    end;

    if not (v47 and (v47:IsA("Attachment") and v47)) then
        v47 = nil;
    end;

    if not (v46 and v47) then
        return nil;
    end;

    local v48 = {
        Model = p44,
        Drips = {}
    };

    for _, v in { "LeftPalm", "RightPalm" } do
        local v49;

        if p44 then
            v49 = p44:FindFirstChild(v, true);
        else
            v49 = p44;
        end;

        if not (v49 and (v49:IsA("Attachment") and v49)) then
            v49 = nil;
        end;

        local Mire = FX:FindFirstChild("Mire");

        if Mire then
            Mire = Mire:FindFirstChild("PalmDrip");
        end;

        if v49 and Mire then
            local v50 = Mire:Clone();
            v50.Parent = v49;
            table.insert(v48.Drips, v50);
        end;
    end;

    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("PoolRipple");
    end;

    if Mire then
        v48.Ripple = Mire:Clone();
        v48.Ripple.Parent = v47;
    end;

    local Mire2 = FX:FindFirstChild("Mire");

    if Mire2 then
        Mire2 = Mire2:FindFirstChild("CoreLight");
    end;

    if Mire2 then
        v48.Light = Mire2:Clone();
        v48.Light.Parent = v46;
    end;

    p43.MireWraiths[p44] = v48;

    return v48;
end;

function v1.MireHeroEntry(p51, p52) -- Line: 178
    p51.MireHeroes = p51.MireHeroes or {};
    local v53 = p51.MireHeroes[p52];

    if not v53 then
        v53 = {
            Char = p52,
            Latchlings = {}
        };
        p51.MireHeroes[p52] = v53;
    end;

    return v53;
end;

function v1.MireSpot(p54, p55, p56) -- Line: 188
    local v57;

    if p55 then
        v57 = p55:FindFirstChild(p56 == 1 and "Left Leg" or "Right Leg");
    else
        v57 = p55;
    end;

    if v57 then
        local Size = v57.Size;
        local v58 = p56 == 1 and -1 or 1;

        return v57, Vector3.new(v58 * 0.3 * Size.X / 2, (p56 == 1 and 0.35 or -0.3) * Size.Y / 2, -Size.Z / 2), Vector3.new(-v58 * 0.35, 0.55, 1).Unit;
    end;

    if p55 then
        p55 = p55:FindFirstChild("Torso") or (p55:FindFirstChild("UpperTorso") or p55:FindFirstChild("HumanoidRootPart"));
    end;

    if not p55 then
        return nil;
    end;

    local Size = p55.Size;

    return p55, p56 == 1 and Vector3.new(0.32 * Size.X / 2, 0.3 * Size.Y / 2, -Size.Z / 2) or Vector3.new(-0.3 * Size.X / 2, -0.45 * Size.Y / 2, -Size.Z / 2), Vector3.new(-0.18 * (p56 == 1 and 1 or -1), 0.45, 1).Unit;
end;

function v1.MireLatchCFrame(p59, p60, p61, p62, p63) -- Line: 208
    local v64 = p60:GetAttribute("MouthZ") or -0.5;
    local CFrame2 = p61.CFrame;
    local v65 = CFrame2:PointToWorldSpace(p62);
    local v66 = CFrame2:VectorToWorldSpace(p63);
    local v67 = v65 - v66 * math.abs(v64) * p60:GetScale();

    if v64 < 0 then
        return CFrame.lookAt(v67, v67 + v66);
    end;

    return CFrame.lookAt(v67, v67 - v66);
end;

function v1.MireAttachLatchling(p68, p69, p70, p71) -- Line: 220
    -- upvalues: FX (copy), setParts (copy)
    local v72, v73, v74 = p68:MireSpot(p69, p70);
    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("Latchling");
    end;

    if not (v72 and (p71 or Mire)) then
        return nil;
    end;

    if not p71 then
        p71 = Mire:Clone();
        p71:ScaleTo(1.3);
    end;

    local PrimaryPart = p71.PrimaryPart;
    setParts(p71, function(p75) -- Line: 231
        p75.Anchored = false;
    end);
    local v76 = p68:MireLatchCFrame(p71, v72, v73, v74);
    p71:PivotTo(v76);
    local Weld = Instance.new("Weld");
    Weld.Name = "LatchWeld";
    Weld.Part0 = v72;
    Weld.Part1 = PrimaryPart;
    Weld.C0 = v72.CFrame:ToObjectSpace(v76);
    Weld.Parent = PrimaryPart;
    p71.Parent = p69;
    local Glow = PrimaryPart:FindFirstChild("Glow");

    if Glow then
        Glow.Brightness = 0.4;
    end;

    return p71;
end;

function v1.MireLatchedChanged(u77, u78) -- Line: 250
    local u79 = u77:MireHeroEntry(u78);
    local v80 = u78:GetAttribute("Latched") or 0;
    local math_clamp_ret = math.clamp(v80, 0, 2);
    local Latchlings = u79.Latchlings;

    while #Latchlings < math_clamp_ret do
        local v81 = #Latchlings + 1;
        local Pending = u79.Pending;
        u79.Pending = nil;

        if not (Pending and Pending.Parent) then
            Pending = u77:MireAttachLatchling(u78, v81);
            u79.LastMadeAt = os.clock();
        end;

        if not Pending then
            break;
        end;

        table.insert(Latchlings, Pending);
    end;

    if math_clamp_ret < #Latchlings then
        local u82 = {};

        while math_clamp_ret < #Latchlings do
            table.insert(u82, table.remove(Latchlings));
        end;

        task.delay(0.1, function() -- Line: 272
            -- upvalues: u79 (copy), u82 (copy), u77 (copy), u78 (copy)
            local DropMode = u79.DropMode;
            local v83 = (not DropMode or os.clock() - (u79.DropAt or 0) >= 1) and "Fall" or DropMode;
            u79.DropMode = nil;

            for i, v in ipairs(u82) do
                u77:MireDropLatchling(u78, v, v83, i);
            end;
        end);
    end;
end;

function v1.MireDropLatchling(p84, u85, u86, u87, p88) -- Line: 285
    -- upvalues: TweenService (copy), GameSpeed (copy), setParts (copy), groundBelow (copy), RunService (copy), fadeOut (copy)
    local u89;

    if u86 then
        u89 = u86.PrimaryPart;
    else
        u89 = u86;
    end;

    if not u89 then
        return;
    end;

    local v90;

    if u85 then
        v90 = u85:FindFirstChild("HumanoidRootPart");
    else
        v90 = u85;
    end;

    local u91 = v90 and (v90.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit or Vector3.new(0, 0, -1);
    local Glow = u89:FindFirstChild("Glow");
    local Trail = u89:FindFirstChild("Trail");
    local v92 = u87 == "Scrape" and 0.3 or 0.45 + (p88 - 1) * 0.12;

    if Glow then
        TweenService:Create(Glow, GameSpeed.TweenInfo(v92 + 0.2), {
            Brightness = 0
        }):Play();
    end;

    GameSpeed.Delay(v92, function() -- Line: 298
        -- upvalues: u86 (copy), u89 (copy), setParts (ref), groundBelow (ref), u85 (copy), u87 (copy), u91 (copy), Trail (copy), GameSpeed (ref), RunService (ref), fadeOut (ref)
        if not u86.Parent then
            return;
        end;

        local CFrame2 = u89.CFrame;
        local LatchWeld = u89:FindFirstChild("LatchWeld");

        if LatchWeld then
            LatchWeld:Destroy();
        end;

        setParts(u86, function(p93) -- Line: 307
            p93.Anchored = true;
        end);
        u86.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local u94 = groundBelow(CFrame2.Position, { u85 }) + 0.2;
        local u95 = u87 == "Scrape" and u91 * 6 + Vector3.new(0, 7, 0) or u91 * 1.2 + Vector3.new(0, 1, 0);
        local v96 = math.random() - 0.5;
        local v97 = math.random() - 0.5;
        local v98 = math.random() - 0.5;
        local Unit = Vector3.new(v96, v97, v98).Unit;
        local u99 = u87 == "Scrape" and 14 or 5;

        if Trail and u87 == "Scrape" then
            Trail.Rate = 24;
        end;

        local u100 = false;
        local u101 = GameSpeed.Clock();
        local u102 = nil;
        u102 = RunService.Heartbeat:Connect(function() -- Line: 321
            -- upvalues: u86 (ref), u102 (ref), GameSpeed (ref), u101 (copy), CFrame2 (copy), u95 (copy), u94 (copy), u100 (ref), Trail (ref), fadeOut (ref), Unit (copy), u99 (copy)
            if not u86.Parent then
                u102:Disconnect();

                return;
            end;

            local v103 = GameSpeed.Clock() - u101;
            local v104 = CFrame2.Position + u95 * v103 + Vector3.new(0, -26 * v103 * v103, 0);

            if v104.Y <= u94 then
                v104 = Vector3.new(v104.X, u94, v104.Z);

                if not u100 then
                    u100 = true;

                    if Trail then
                        Trail.Rate = 0;
                        Trail:Emit(5);
                    end;

                    u102:Disconnect();
                    u86:PivotTo(CFrame.new(v104) * CFrame.Angles(0, math.random() * 6.28, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                    GameSpeed.Delay(0.6, function() -- Line: 339
                        -- upvalues: fadeOut (ref), u86 (ref), GameSpeed (ref)
                        fadeOut(u86, GameSpeed.Time(0.4));
                    end);

                    return;
                end;
            end;

            u86:PivotTo(CFrame.new(v104) * CFrame2.Rotation * CFrame.fromAxisAngle(Unit, v103 * u99));
        end);
    end);
end;

function v1.MireSoakedChanged(p105, p106) -- Line: 350
    -- upvalues: FX (copy), TweenService (copy)
    local v107 = p105:MireHeroEntry(p106);
    local v108;

    if p106:GetAttribute("Soaked") == nil then
        v108 = false;
    else
        v108 = p106:GetAttribute("Soaked") ~= false;
    end;

    if not v108 or v107.Soak then
        if not v108 and v107.Soak then
            local Soak = v107.Soak;
            v107.Soak = nil;

            if Soak.Shade then
                TweenService:Create(Soak.Shade, TweenInfo.new(0.4), {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                }):Play();
                game.Debris:AddItem(Soak.Shade, 0.5);
            end;

            for _, v in ipairs(Soak.Attachments) do
                for _, child in ipairs(v:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false;
                    end;
                end;

                game.Debris:AddItem(v, 1.5);
            end;
        end;

        return;
    end;

    local v109;

    if p106 then
        v109 = p106:FindFirstChild("Torso") or (p106:FindFirstChild("UpperTorso") or p106:FindFirstChild("HumanoidRootPart"));
    else
        v109 = p106;
    end;

    local HumanoidRootPart = p106:FindFirstChild("HumanoidRootPart");

    if not (v109 and HumanoidRootPart) then
        return;
    end;

    local v110 = {};
    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("SoakShade");
    end;

    if Mire then
        v110.Shade = Mire:Clone();
        v110.Shade.Adornee = p106;
        v110.Shade.Parent = p106;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "SoakDripAt";
    Attachment.Position = Vector3.new(0, -0.4, 0);
    Attachment.Parent = v109;
    local Mire2 = FX:FindFirstChild("Mire");

    if Mire2 then
        Mire2 = Mire2:FindFirstChild("SoakDrip");
    end;

    if Mire2 then
        Mire2:Clone().Parent = Attachment;
    end;

    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "SoakFeetAt";
    Attachment2.Position = Vector3.new(0, -(HumanoidRootPart.Size.Y / 2 + 1.95), 0);
    Attachment2.Parent = HumanoidRootPart;
    local Mire3 = FX:FindFirstChild("Mire");

    if Mire3 then
        Mire3 = Mire3:FindFirstChild("SoakRipple");
    end;

    if Mire3 then
        Mire3:Clone().Parent = Attachment2;
    end;

    v110.Attachments = { Attachment, Attachment2 };
    v107.Soak = v110;
end;

function v1.MireWatchHero(u111, u112) -- Line: 402
    u111.MireWatched = u111.MireWatched or {};

    if u111.MireWatched[u112] then
        return;
    end;

    u111.MireWatched[u112] = true;
    u112:GetAttributeChangedSignal("Latched"):Connect(function() -- Line: 408
        -- upvalues: u111 (copy), u112 (copy)
        u111:MireLatchedChanged(u112);
    end);
    u112:GetAttributeChangedSignal("Soaked"):Connect(function() -- Line: 411
        -- upvalues: u111 (copy), u112 (copy)
        u111:MireSoakedChanged(u112);
    end);
    u112.AncestryChanged:Connect(function() -- Line: 414
        -- upvalues: u112 (copy), u111 (copy)
        if not u112.Parent then
            u111.MireWatched[u112] = nil;

            if u111.MireHeroes then
                u111.MireHeroes[u112] = nil;
            end;
        end;
    end);

    if u112:GetAttribute("Latched") then
        u111:MireLatchedChanged(u112);
    end;

    if u112:GetAttribute("Soaked") then
        u111:MireSoakedChanged(u112);
    end;
end;

function v1.MireWatchEnemy(u113, u114) -- Line: 430
    local v115 = u114:IsA("Model") and u114.Name:find("^Mirethirst Leech") ~= nil;

    if v115 then
        task.delay(0.2, function() -- Line: 432
            -- upvalues: u113 (copy), u114 (copy)
            u113:MireLeechEntry(u114);
        end);

        return;
    end;

    local v116 = u114:IsA("Model") and u114.Name:find("^Stillwater Wraith") ~= nil;

    if v116 then
        task.delay(0.2, function() -- Line: 436
            -- upvalues: u113 (copy), u114 (copy)
            u113:MireWraithEntry(u114);
        end);
    end;
end;

function v1.MireWatch(u117) -- Line: 442
    -- upvalues: Players (copy), RunService (copy)
    task.spawn(function() -- Line: 443
        -- upvalues: u117 (copy)
        local Enemies = workspace:WaitForChild("Enemies");
        Enemies.ChildAdded:Connect(function(p118) -- Line: 445
            -- upvalues: u117 (ref)
            u117:MireWatchEnemy(p118);
        end);

        for _, child in ipairs(Enemies:GetChildren()) do
            u117:MireWatchEnemy(child);
        end;
    end);
    task.spawn(function() -- Line: 452
        -- upvalues: u117 (copy)
        local Players2 = workspace:WaitForChild("Players", 30);

        if Players2 then
            Players2.ChildAdded:Connect(function(p119) -- Line: 455
                -- upvalues: u117 (ref)
                if p119:IsA("Model") then
                    u117:MireWatchHero(p119);
                end;
            end);

            for _, child in ipairs(Players2:GetChildren()) do
                if child:IsA("Model") then
                    u117:MireWatchHero(child);
                end;
            end;
        end;
    end);
    Players.PlayerAdded:Connect(function(p120) -- Line: 467, Name: hookPlayer
        -- upvalues: u117 (copy)
        p120.CharacterAdded:Connect(function(p121) -- Line: 468
            -- upvalues: u117 (ref)
            u117:MireWatchHero(p121);
        end);

        if p120.Character then
            u117:MireWatchHero(p120.Character);
        end;
    end);

    for _, v in ipairs(Players:GetPlayers()) do
        v.CharacterAdded:Connect(function(p122) -- Line: 468
            -- upvalues: u117 (copy)
            u117:MireWatchHero(p122);
        end);

        if v.Character then
            u117:MireWatchHero(v.Character);
        end;
    end;

    RunService.Heartbeat:Connect(function() -- Line: 479
        -- upvalues: u117 (copy)
        if u117.MireLeeches then
            for i in pairs(u117.MireLeeches) do
                if not i.Parent then
                    u117.MireLeeches[i] = nil;
                end;
            end;
        end;

        if u117.MireWraiths then
            local os_clock_ret = os.clock();

            for i, v in pairs(u117.MireWraiths) do
                if i.Parent then
                    if v.Light and not (v.Dead or v.Override) then
                        v.Light.Brightness = math.sin(os_clock_ret * 2.2) * 0.12 + 0.45;
                    end;
                else
                    u117.MireWraiths[i] = nil;
                end;
            end;
        end;
    end);
end;

function v1.MireStrings(p123, p124, p125) -- Line: 500
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local v126;

    if p124 then
        v126 = p124:FindFirstChild("Mouth", true);
    else
        v126 = p124;
    end;

    if not (v126 and (v126:IsA("Attachment") and v126)) then
        v126 = nil;
    end;

    if p125 then
        p125 = p125:FindFirstChild("Torso") or (p125:FindFirstChild("UpperTorso") or p125:FindFirstChild("HumanoidRootPart"));
    end;

    local HumanoidRootPart = p124:FindFirstChild("HumanoidRootPart");

    if not (v126 and (p125 and HumanoidRootPart)) then
        return;
    end;

    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("SlimeString");
    end;

    local Unit = ((HumanoidRootPart.Position - p125.Position) * Vector3.new(1, 0, 1)).Unit;
    local u127 = {};
    local u128 = {};

    for i = 1, 3 do
        local v129 = p125.Position + Unit * 0.5 + Vector3.new((i - 2) * 0.25, -1.4 - i * 0.25, 0);
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v129;
        Attachment.Parent = workspace.Terrain;
        Attachment.Axis = Vector3.new(0, -1, 0);
        local v130 = Mire:Clone();
        v130.Attachment0 = v126;
        v130.Attachment1 = Attachment;
        v130.CurveSize1 = -0.3 - i * 0.2;
        v130.Width0 = 0.14 - i * 0.025;
        v130.Width1 = 0.1 - i * 0.02;
        v130.Parent = Attachment;
        table.insert(u127, v130);
        table.insert(u128, Attachment);
        local _ = i;
    end;

    GameSpeed.Delay(0.38, function() -- Line: 524
        -- upvalues: u127 (copy), u128 (copy), GameSpeed (ref), RunService (ref)
        local function u132(p131) -- Line: 525
            -- upvalues: u127 (ref)
            for _, v in ipairs(u127) do
                v.Transparency = NumberSequence.new(p131);
            end;
        end;

        local function u133() -- Line: 529
            -- upvalues: u128 (ref)
            for _, v in ipairs(u128) do
                v:Destroy();
            end;
        end;

        local u134 = GameSpeed.Clock();
        local u135 = nil;
        local u136 = 0.12;
        u135 = RunService.Heartbeat:Connect(function() -- Line: 44
            -- upvalues: GameSpeed (ref), u134 (copy), u136 (copy), u132 (copy), u135 (ref), u133 (copy)
            local v137 = (GameSpeed.Clock() - u134) / u136;
            local math_clamp_ret = math.clamp(v137, 0, 1);
            local v138 = u132(math_clamp_ret);

            if math_clamp_ret >= 1 or v138 == false then
                u135:Disconnect();

                if u133 then
                    u133();
                end;
            end;
        end);
    end);
end;

function v1.SkillHooks.LeechBite(u139, u140, u141) -- Line: 537
    -- upvalues: GameSpeed (copy)
    local u142 = u139:MireLeechEntry(u140);

    if u142 then
        GameSpeed.Delay(0.3, function() -- Line: 540
            -- upvalues: u142 (copy)
            u142.Drip.Rate = 9;
        end);
        GameSpeed.Delay(0.55, function() -- Line: 543
            -- upvalues: u142 (copy)
            u142.Drip.Rate = 0.8;
        end);
    end;

    GameSpeed.Delay(0.6, function() -- Line: 547
        -- upvalues: u140 (copy), u141 (copy), u139 (copy)
        if u140.Parent and (u141 and u141.Parent) then
            u139:MireStrings(u140, u141);
        end;
    end);
end;

function v1.SkillHooks.LeechLatch(u143, u144, u145) -- Line: 554
    -- upvalues: FX (copy), GameSpeed (copy), setParts (copy), fadeOut (copy), RunService (copy)
    local u146;

    if u144 then
        u146 = u144:FindFirstChild("Mouth", true);
    else
        u146 = u144;
    end;

    if not (u146 and (u146:IsA("Attachment") and u146)) then
        u146 = nil;
    end;

    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("Latchling");
    end;

    if not (u146 and (Mire and u145)) then
        return;
    end;

    local u147 = u143:MireHeroEntry(u145);
    GameSpeed.Delay(0.48, function() -- Line: 561
        -- upvalues: u144 (copy), u146 (copy), Mire (copy), setParts (ref), u145 (copy), u143 (copy), u147 (copy), fadeOut (ref), GameSpeed (ref), RunService (ref)
        if not (u144.Parent and u146.Parent) then
            return;
        end;

        local u148 = Mire:Clone();
        local PrimaryPart = u148.PrimaryPart;
        setParts(u148, function(p149) -- Line: 567
            p149.Anchored = true;
        end);
        u148.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local Glow = PrimaryPart:FindFirstChild("Glow");
        local Trail = PrimaryPart:FindFirstChild("Trail");
        local u150 = u148:GetAttribute("MouthZ") or -0.5;

        local function atMouth(p151) -- Line: 574
            -- upvalues: u146 (ref), u150 (copy)
            local WorldCFrame = u146.WorldCFrame;
            local LookVector = WorldCFrame.LookVector;
            local v152 = WorldCFrame.Position + LookVector * math.abs(u150) * p151 * 0.6;

            return CFrame.lookAt(v152, u150 < 0 and v152 - LookVector or v152 + LookVector);
        end;

        u148:ScaleTo(0.3);

        local function u155(p153) -- Line: 582
            -- upvalues: u148 (copy), atMouth (copy), Glow (copy)
            if not u148.Parent then
                return false;
            end;

            local v154 = 0.3 + 1 * p153;
            u148:ScaleTo(v154);
            u148:PivotTo(atMouth(v154));

            if Glow then
                local math_sin_ret = math.sin(p153 * 12);
                Glow.Brightness = math.abs(math_sin_ret) * 1.2 + 0.6;
            end;
        end;

        local function u171() -- Line: 592
            -- upvalues: u148 (copy), u145 (ref), u143 (ref), PrimaryPart (copy), Trail (copy), u147 (ref), fadeOut (ref), GameSpeed (ref), RunService (ref)
            if not (u148.Parent and u145.Parent) then
                u148:Destroy();

                return;
            end;

            u148:ScaleTo(1.3);
            local v156 = (u145:GetAttribute("Latched") or 0) + 1;
            local math_clamp_ret = math.clamp(v156, 1, 2);
            local u157, u158, u159 = u143:MireSpot(u145, math_clamp_ret);

            if not u157 then
                u148:Destroy();

                return;
            end;

            local CFrame2 = PrimaryPart.CFrame;

            if Trail then
                Trail.Rate = 30;
            end;

            local Unit = (Vector3.new(1, 0.3, 0)).Unit;

            local function u164(p160) -- Line: 609
                -- upvalues: u148 (ref), u157 (copy), u143 (ref), u158 (copy), u159 (copy), CFrame2 (copy), Unit (copy)
                if not (u148.Parent and u157.Parent) then
                    return false;
                end;

                local v161 = u143:MireLatchCFrame(u148, u157, u158, u159);
                local v162 = CFrame2.Position:Lerp(v161.Position, p160) + Vector3.new(0, 12.8 * p160 * (1 - p160), 0);
                local v163 = p160 < 0.85 and CFrame2.Rotation * CFrame.fromAxisAngle(Unit, p160 * 14) or v161.Rotation;
                u148:PivotTo(CFrame.new(v162) * v163);
            end;

            local function u165() -- Line: 617
                -- upvalues: Trail (ref), u148 (ref), u145 (ref), u147 (ref), fadeOut (ref), u143 (ref), math_clamp_ret (copy)
                if Trail then
                    Trail.Rate = 0;
                end;

                if not (u148.Parent and u145.Parent) then
                    u148:Destroy();

                    return;
                end;

                local Latchlings = u147.Latchlings;

                if #Latchlings >= 2 or os.clock() - (u147.LastMadeAt or 0) < 0.5 then
                    fadeOut(u148, 0.2);

                    return;
                end;

                u147.Pending = u148;
                u143:MireAttachLatchling(u145, math_clamp_ret, u148);
                task.delay(1.5, function() -- Line: 632
                    -- upvalues: u147 (ref), u148 (ref), fadeOut (ref)
                    if u147.Pending == u148 then
                        u147.Pending = nil;
                        fadeOut(u148, 0.3);
                    end;
                end);

                if (u145:GetAttribute("Latched") or 0) > #Latchlings then
                    u143:MireLatchedChanged(u145);
                end;
            end;

            local u166 = GameSpeed.Clock();
            local u167 = nil;
            local u168 = 0.29999999999999993;
            u167 = RunService.Heartbeat:Connect(function() -- Line: 44
                -- upvalues: GameSpeed (ref), u166 (copy), u168 (copy), u164 (copy), u167 (ref), u165 (copy)
                local v169 = (GameSpeed.Clock() - u166) / u168;
                local math_clamp_ret2 = math.clamp(v169, 0, 1);
                local v170 = u164(math_clamp_ret2);

                if math_clamp_ret2 >= 1 or v170 == false then
                    u167:Disconnect();

                    if u165 then
                        u165();
                    end;
                end;
            end);
        end;

        local u172 = GameSpeed.Clock();
        local u173 = nil;
        local u174 = 0.4;
        u173 = RunService.Heartbeat:Connect(function() -- Line: 44
            -- upvalues: GameSpeed (ref), u172 (copy), u174 (copy), u155 (copy), u173 (ref), u171 (copy)
            local v175 = (GameSpeed.Clock() - u172) / u174;
            local math_clamp_ret = math.clamp(v175, 0, 1);
            local v176 = u155(math_clamp_ret);

            if math_clamp_ret >= 1 or v176 == false then
                u173:Disconnect();

                if u171 then
                    u171();
                end;
            end;
        end);
    end);
end;

function v1.SkillHooks.LeechDrain(u177, p178, u179) -- Line: 646
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    if not p178 then
        return;
    end;

    local v180 = u177:MireHeroEntry(p178);
    local v181;

    if u179 then
        v181 = u179:FindFirstChild("Chest", true);
    else
        v181 = u179;
    end;

    if not (v181 and (v181:IsA("Attachment") and v181)) then
        v181 = nil;
    end;

    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("DrainThread");
    end;

    local u182 = {};

    for _, v in ipairs(v180.Latchlings) do
        if v.PrimaryPart then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "DrainFrom";
            Attachment.Parent = v.PrimaryPart;
            Attachment.WorldAxis = Vector3.new(0, 1, 0);
            local v183 = {
                Attachment = Attachment,
                Glow = v.PrimaryPart:FindFirstChild("Glow")
            };
            table.insert(u182, v183);
        end;
    end;

    if #u182 == 0 then
        if p178 then
            p178 = p178:FindFirstChild("Torso") or (p178:FindFirstChild("UpperTorso") or p178:FindFirstChild("HumanoidRootPart"));
        end;

        if p178 then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "DrainFrom";
            Attachment.Position = Vector3.new(0, 0, -p178.Size.Z / 2);
            Attachment.Parent = p178;
            Attachment.WorldAxis = Vector3.new(0, 1, 0);
            table.insert(u182, {
                Attachment = Attachment
            });
        end;
    end;

    local u184 = {};
    local u185;

    if v181 then
        u185 = Instance.new("Attachment");
        u185.Name = "DrainTo";
        u185.Parent = v181.Parent;
        u185.WorldPosition = v181.WorldPosition;
        u185.WorldAxis = Vector3.new(0, 1, 0);
    else
        u185 = nil;
    end;

    if u185 and Mire then
        for i, v in ipairs(u182) do
            local v186 = Mire:Clone();
            v186.Attachment0 = v.Attachment;
            v186.Attachment1 = u185;
            v186.CurveSize0 = 2.2 + i * 0.8;
            v186.CurveSize1 = -(1.6 + i * 0.5);
            v186.Transparency = NumberSequence.new(1);
            v186.Parent = v.Attachment;
            table.insert(u184, v186);
        end;
    end;

    local function u191(p187) -- Line: 695
        -- upvalues: u184 (copy), u182 (copy)
        local v188 = p187 * 1;
        local v189 = math.clamp((v188 - 0.05) / 0.2, 0, 1) * math.clamp((1 - v188) / 0.22, 0, 1);

        for _, v in ipairs(u184) do
            if v.Parent then
                v.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1 - v189 * 0.75), NumberSequenceKeypoint.new(0.5, 1 - v189 * 0.9), NumberSequenceKeypoint.new(1, 1 - v189 * 0.6) });
            end;
        end;

        local v190 = 3.141592653589793 * math.clamp((v188 - 0.05) / 0.5, 0, 1);
        local math_sin_ret = math.sin(v190);
        local math_max_ret = math.max(0, math_sin_ret);

        for _, v in ipairs(u182) do
            if v.Glow and v.Glow.Parent then
                v.Glow.Brightness = math_max_ret * 2.4 + 0.4;
            end;
        end;
    end;

    local function u192() -- Line: 709
        -- upvalues: u182 (copy), u185 (ref)
        for _, v in ipairs(u182) do
            v.Attachment:Destroy();

            if v.Glow and v.Glow.Parent then
                v.Glow.Brightness = 0.4;
            end;
        end;

        if u185 then
            u185:Destroy();
        end;
    end;

    local u193 = GameSpeed.Clock();
    local u194 = nil;
    local u195 = 1;
    u194 = RunService.Heartbeat:Connect(function() -- Line: 44
        -- upvalues: GameSpeed (ref), u193 (copy), u195 (copy), u191 (copy), u194 (ref), u192 (copy)
        local v196 = (GameSpeed.Clock() - u193) / u195;
        local math_clamp_ret = math.clamp(v196, 0, 1);
        local v197 = u191(math_clamp_ret);

        if math_clamp_ret >= 1 or v197 == false then
            u194:Disconnect();

            if u192 then
                u192();
            end;
        end;
    end);
    GameSpeed.Delay(0.45, function() -- Line: 720
        -- upvalues: u179 (copy), u177 (copy)
        if u179 and u179.Parent then
            u177:MireVeinFlare(u179);
        end;
    end);
end;

function v1.MireVeinFlare(p198, p199) -- Line: 727
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret2 (copy)
    local v200 = p198:MireLeechEntry(p199);

    if not v200 or v200.Dead then
        return;
    end;

    if p199 then
        p199 = p199:FindFirstChild("Chest", true);
    end;

    if not (p199 and (p199:IsA("Attachment") and p199)) then
        p199 = nil;
    end;

    if p199 then
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3_fromRGB_ret;
        PointLight.Brightness = 3;
        PointLight.Range = 10;
        PointLight.Shadows = false;
        PointLight.Parent = p199;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(PointLight, GameSpeed.Time(0.7));
    end;

    for _, v in ipairs(v200.Veins) do
        v.Part.Color = Color3_fromRGB_ret2;
        TweenService:Create(v.Part, GameSpeed.TweenInfo(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Color = v.Colour
        }):Play();
    end;
end;

function v1.SkillHooks.LeechDrop(p201, p202, p203, p204) -- Line: 749
    if not p202 then
        return;
    end;

    local v205 = p201:MireHeroEntry(p202);
    v205.DropMode = p204;
    v205.DropAt = os.clock();
end;

function v1.SkillHooks.LeechHurt(p206, p207, p208, p209) -- Line: 758
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret3 (copy), RunService (copy)
    if p209 ~= "Death" then
        return;
    end;

    local u210 = p206:MireLeechEntry(p207);

    if not u210 then
        return;
    end;

    u210.Dead = true;
    GameSpeed.Delay(0.2, function() -- Line: 767
        -- upvalues: u210 (copy), Color3_fromRGB_ret3 (ref), GameSpeed (ref), RunService (ref)
        local u211 = 0;

        local function u214(p212) -- Line: 769
            -- upvalues: u211 (ref), u210 (ref), Color3_fromRGB_ret3 (ref)
            u211 = u211 + 1;
            local v213;

            if u211 % 5 < 2 then
                v213 = p212 < 0.95;
            else
                v213 = false;
            end;

            for _, v in ipairs(u210.Veins) do
                if v.Part.Parent then
                    v.Part.Color = v213 and v.Colour or v.Colour:Lerp(Color3_fromRGB_ret3, 0.6 + 0.4 * p212);
                end;
            end;
        end;

        local function u215() -- Line: 777
            -- upvalues: u210 (ref), Color3_fromRGB_ret3 (ref)
            for _, v in ipairs(u210.Veins) do
                if v.Part.Parent then
                    v.Part.Color = Color3_fromRGB_ret3;
                    v.Part.Material = Enum.Material.SmoothPlastic;
                end;
            end;
        end;

        local u216 = GameSpeed.Clock();
        local u217 = nil;
        local u218 = 1.3;
        u217 = RunService.Heartbeat:Connect(function() -- Line: 44
            -- upvalues: GameSpeed (ref), u216 (copy), u218 (copy), u214 (copy), u217 (ref), u215 (copy)
            local v219 = (GameSpeed.Clock() - u216) / u218;
            local math_clamp_ret = math.clamp(v219, 0, 1);
            local v220 = u214(math_clamp_ret);

            if math_clamp_ret >= 1 or v220 == false then
                u217:Disconnect();

                if u215 then
                    u215();
                end;
            end;
        end);
    end);
    GameSpeed.Delay(1.4, function() -- Line: 786
        -- upvalues: u210 (copy)
        if u210.Drip then
            u210.Drip.Enabled = false;
        end;
    end);
end;

function v1.SkillHooks.WraithUndertow(p221, p222, p223, p224) -- Line: 793
    -- upvalues: GameSpeed (copy)
    local u225 = p221:MireWraithEntry(p222);

    if p224 == "Reach" then
        if u225 then
            GameSpeed.Delay(0.3, function() -- Line: 797
                -- upvalues: u225 (copy)
                for _, v in ipairs(u225.Drips) do
                    v.Rate = 12;
                end;
            end);
            GameSpeed.Delay(1.2, function() -- Line: 802
                -- upvalues: u225 (copy)
                for _, v in ipairs(u225.Drips) do
                    v.Rate = 2.2;
                end;
            end);
        end;
    elseif p224 == "Grab" then
        p221:MireRibbons(p222, p223);
        p221:MireWrap(p223);
    end;
end;

function v1.MireRibbons(p226, p227, p228) -- Line: 814
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    if p228 then
        p228 = p228:FindFirstChild("Torso") or (p228:FindFirstChild("UpperTorso") or p228:FindFirstChild("HumanoidRootPart"));
    end;

    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("WaterRibbon");
    end;

    if not (p228 and Mire) then
        return;
    end;

    local u229 = {};

    for i, v in ipairs({ "LeftPalm", "RightPalm" }) do
        local v230;

        if p227 then
            v230 = p227:FindFirstChild(v, true);
        else
            v230 = p227;
        end;

        if not (v230 and (v230:IsA("Attachment") and v230)) then
            v230 = nil;
        end;

        if v230 then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "RibbonTo";
            Attachment.Position = Vector3.new(i == 1 and -0.45 or 0.45, i == 1 and 0.3 or -0.2, -p228.Size.Z / 2);
            Attachment.Parent = p228;
            local v231 = Mire:Clone();
            v231.Attachment0 = v230;
            v231.Attachment1 = Attachment;
            v231.CurveSize0 = i == 1 and 1.2 or -1.2;
            v231.Width0 = 0.55;
            v231.Width1 = 0.35;
            v231.Parent = Attachment;
            table.insert(u229, { Attachment, v231 });
        end;
    end;

    local function u235(p232) -- Line: 838
        -- upvalues: u229 (copy)
        local v233 = p232 * 0.53;
        local v234 = math.clamp(v233 / 0.05, 0, 1) * math.clamp((0.53 - v233) / 0.15, 0, 1);

        for _, v in ipairs(u229) do
            v[2].Transparency = NumberSequence.new(1 - v234 * 0.95);
        end;
    end;

    local function u236() -- Line: 844
        -- upvalues: u229 (copy)
        for _, v in ipairs(u229) do
            v[1]:Destroy();
        end;
    end;

    local u237 = GameSpeed.Clock();
    local u238 = nil;
    local u239 = 0.53;
    u238 = RunService.Heartbeat:Connect(function() -- Line: 44
        -- upvalues: GameSpeed (ref), u237 (copy), u239 (copy), u235 (copy), u238 (ref), u236 (copy)
        local v240 = (GameSpeed.Clock() - u237) / u239;
        local math_clamp_ret = math.clamp(v240, 0, 1);
        local v241 = u235(math_clamp_ret);

        if math_clamp_ret >= 1 or v241 == false then
            u238:Disconnect();

            if u236 then
                u236();
            end;
        end;
    end);
end;

function v1.MireWrap(p242, p243) -- Line: 851
    -- upvalues: FX (copy), GameSpeed (copy)
    local v244;

    if p243 then
        v244 = p243:FindFirstChild("Torso") or (p243:FindFirstChild("UpperTorso") or p243:FindFirstChild("HumanoidRootPart"));
    else
        v244 = p243;
    end;

    if p243 then
        p243 = p243:FindFirstChild("HumanoidRootPart");
    end;

    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("WrapRing");
    end;

    local Mire2 = FX:FindFirstChild("Mire");

    if Mire2 then
        Mire2 = Mire2:FindFirstChild("WrapFoam");
    end;

    if not (v244 and (p243 and (Mire and Mire2))) then
        return;
    end;

    local u245 = {};

    for i, v in ipairs({ 0.6, -0.4, -1.6 }) do
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "WrapAt";
        Attachment.Position = Vector3.new(0, v, 0);
        Attachment.Parent = v244;
        local u246 = Mire:Clone();
        local u247 = Mire2:Clone();
        u246.Parent = Attachment;
        u247.Parent = Attachment;
        table.insert(u245, { Attachment, u246, u247 });
        GameSpeed.Delay((i - 1) * 0.04, function() -- Line: 867
            -- upvalues: u246 (copy), u247 (copy)
            u246:Emit(1);
            u247:Emit(1);
            u246.Rate = 7;
            u247.Rate = 7;
        end);
    end;

    GameSpeed.Delay(0.48, function() -- Line: 873
        -- upvalues: u245 (copy)
        for _, v in ipairs(u245) do
            local v248 = v[3];
            v[2].Rate = 0;
            v248.Rate = 0;
            game.Debris:AddItem(v[1], 0.6);
        end;
    end);
end;

function v1.SkillHooks.WraithReflection(p249, p250, p251, p252) -- Line: 881
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), RunService (copy)
    local u253 = p249:MireWraithEntry(p250);

    if p252 ~= "Absorb" then
        if p252 == "Return" then
            local v254 = p250:GetAttribute("ReflectShape") or "Single";

            if v254 == "Single" then
                p249:MireLance(p250, p251);

                return;
            end;

            p249:MireWave(p250, p251, v254 == "Party");
        end;

        return;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3_fromRGB_ret5;
    Highlight.FillTransparency = 1;
    Highlight.OutlineColor = Color3_fromRGB_ret;
    Highlight.OutlineTransparency = 1;
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
    Highlight.Adornee = p250;
    Highlight.Parent = p250;

    local function u258(p255) -- Line: 892
        -- upvalues: Highlight (copy), u253 (copy)
        local v256 = p255 * 0.95;
        local v257 = math.clamp((v256 - 0.3) / 0.15, 0, 1) * math.clamp((0.92 - v256) / 0.1, 0, 1);
        Highlight.FillTransparency = 1 - v257 * ((math.sin(v256 * 22) * 0.5 + 0.5) * 0.08 + 0.1);
        Highlight.OutlineTransparency = 1 - v257 * 0.45;

        if u253 and u253.Light then
            u253.Override = v257 > 0;
            u253.Light.Brightness = v257 * 1.6 + 0.45;
            u253.Light.Range = v257 * 6 + 6;
        end;
    end;

    local function u259() -- Line: 903
        -- upvalues: Highlight (copy), u253 (copy)
        Highlight:Destroy();

        if u253 then
            u253.Override = false;

            if u253.Light then
                u253.Light.Range = 6;
            end;
        end;
    end;

    local u260 = GameSpeed.Clock();
    local u261 = nil;
    local u262 = 0.95;
    u261 = RunService.Heartbeat:Connect(function() -- Line: 44
        -- upvalues: GameSpeed (ref), u260 (copy), u262 (copy), u258 (copy), u261 (ref), u259 (copy)
        local v263 = (GameSpeed.Clock() - u260) / u262;
        local math_clamp_ret = math.clamp(v263, 0, 1);
        local v264 = u258(math_clamp_ret);

        if math_clamp_ret >= 1 or v264 == false then
            u261:Disconnect();

            if u259 then
                u259();
            end;
        end;
    end);
end;

function v1.MireLance(p265, p266, u267) -- Line: 922
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local v268;

    if p266 then
        v268 = p266:FindFirstChild("LeftPalm", true);
    else
        v268 = p266;
    end;

    if not (v268 and (v268:IsA("Attachment") and v268)) then
        v268 = nil;
    end;

    if p266 then
        p266 = p266:FindFirstChild("RightPalm", true);
    end;

    if not (p266 and (p266:IsA("Attachment") and p266)) then
        p266 = nil;
    end;

    if u267 then
        u267 = u267:FindFirstChild("Torso") or (u267:FindFirstChild("UpperTorso") or u267:FindFirstChild("HumanoidRootPart"));
    end;

    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("WaterLance");
    end;

    if not (v268 and (p266 and (u267 and Mire))) then
        return;
    end;

    local v269 = (v268.WorldPosition + p266.WorldPosition) / 2;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v269;
    Attachment.Parent = workspace.Terrain;
    local WorldPosition = Attachment.WorldPosition;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = WorldPosition;
    Attachment2.Parent = workspace.Terrain;
    local u270 = Mire:Clone();
    u270.Attachment0 = Attachment;
    u270.Attachment1 = Attachment2;
    u270.Width0 = 0.8;
    u270.Width1 = 1.7;
    u270.CurveSize0 = 1.4;
    u270.Parent = Attachment;

    local function u274(p271) -- Line: 939
        -- upvalues: u267 (copy), Attachment2 (copy), Attachment (copy), u270 (copy)
        local v272 = p271 * 0.49;
        local v273 = u267.Parent and u267.Position or Attachment2.WorldPosition;
        local math_clamp_ret = math.clamp(v272 / 0.22, 0, 1);
        Attachment2.WorldPosition = Attachment.WorldPosition:Lerp(v273, 1 - (1 - math_clamp_ret) ^ 2);
        local math_clamp_ret2 = math.clamp((v272 - 0.22 - 0.12) / 0.15, 0, 1);

        if math_clamp_ret2 > 0 then
            Attachment.WorldPosition = Attachment.WorldPosition:Lerp(v273, math_clamp_ret2 * 0.5);
        end;

        u270.Transparency = NumberSequence.new(math_clamp_ret2);
    end;

    local function u275() -- Line: 949
        -- upvalues: Attachment (copy), Attachment2 (copy)
        Attachment:Destroy();
        Attachment2:Destroy();
    end;

    local u276 = GameSpeed.Clock();
    local u277 = nil;
    local u278 = 0.49;
    u277 = RunService.Heartbeat:Connect(function() -- Line: 44
        -- upvalues: GameSpeed (ref), u276 (copy), u278 (copy), u274 (copy), u277 (ref), u275 (copy)
        local v279 = (GameSpeed.Clock() - u276) / u278;
        local math_clamp_ret = math.clamp(v279, 0, 1);
        local v280 = u274(math_clamp_ret);

        if math_clamp_ret >= 1 or v280 == false then
            u277:Disconnect();

            if u275 then
                u275();
            end;
        end;
    end);
end;

function v1.MireWave(p281, p282, p283, p284) -- Line: 955
    -- upvalues: FX (copy), groundBelow (copy), GameSpeed (copy), RunService (copy)
    local Mire = FX:FindFirstChild("Mire");

    if Mire then
        Mire = Mire:FindFirstChild("WaterWave");
    end;

    local HumanoidRootPart = p282:FindFirstChild("HumanoidRootPart");
    local v285;

    if p283 then
        v285 = p283:FindFirstChild("HumanoidRootPart");
    else
        v285 = p283;
    end;

    if not (Mire and (HumanoidRootPart and v285)) then
        return;
    end;

    local Scale = p282:GetScale();
    local v286 = (v285.Position - HumanoidRootPart.Position) * Vector3.new(1, 0, 1);
    local u287 = v286.Magnitude > 0.1 and v286.Unit or Vector3.new(1, 0, 0);
    local u288 = groundBelow(v285.Position, { p282, p283 });
    local u289 = p284 and 6.2 or 3.2;
    local u290 = p284 and 3.6 or 2.6;
    local u291 = p284 and 9 or 6;
    local u292 = Mire:Clone();
    u292.Size = Vector3.new(u290, u289 * 0.6, u291);
    u292.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local Crest = u292:FindFirstChild("Crest");
    local u293 = HumanoidRootPart.Position + u287 * 2.2 * Scale;
    local u294 = v285.Position - u287 * (u290 * 0.55);

    local function place(p295, p296, p297, p298) -- Line: 977
        -- upvalues: u292 (copy), u288 (copy), u287 (copy), Crest (copy)
        u292.Size = Vector3.new(p296, p297, p298);
        local Vector3_new_ret = Vector3.new(p295.X, u288 + p297 / 2, p295.Z);
        u292.CFrame = CFrame.fromMatrix(Vector3_new_ret, u287, Vector3.new(0, 1, 0));

        if Crest then
            Crest.Position = Vector3.new(p296 * 0.3, p297 * 0.45, 0);
        end;
    end;

    local function u304(p299) -- Line: 986
        -- upvalues: u293 (copy), u294 (copy), u290 (copy), u289 (copy), u291 (copy), u292 (copy), u288 (copy), u287 (copy), Crest (copy)
        local v300 = 1 - (1 - p299) ^ 2;
        local v301 = u293:Lerp(u294, v300);
        local v302 = u290;
        local v303 = u289 * (0.55 + 0.45 * v300);
        u292.Size = Vector3.new(v302, v303, u291);
        local Vector3_new_ret = Vector3.new(v301.X, u288 + v303 / 2, v301.Z);
        u292.CFrame = CFrame.fromMatrix(Vector3_new_ret, u287, Vector3.new(0, 1, 0));

        if Crest then
            Crest.Position = Vector3.new(v302 * 0.3, v303 * 0.45, 0);
        end;
    end;

    local function u316() -- Line: 989
        -- upvalues: Crest (copy), u292 (copy), u294 (copy), u287 (copy), u290 (copy), u289 (copy), u291 (copy), u288 (copy), GameSpeed (ref), RunService (ref)
        if Crest then
            for _, child in ipairs(Crest:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Rate = 0;
                    child:Emit(10);
                end;
            end;
        end;

        local Transparency = u292.Transparency;

        local function u309(p305) -- Line: 999
            -- upvalues: u294 (ref), u287 (ref), u290 (ref), u289 (ref), u291 (ref), u292 (ref), u288 (ref), Crest (ref), Transparency (copy)
            local v306 = u294 + u287 * p305 * 1.2;
            local v307 = u290 * (1 + 0.4 * p305);
            local v308 = u289 * (1 - 0.8 * p305);
            u292.Size = Vector3.new(v307, v308, u291 * (1 + 0.15 * p305));
            local Vector3_new_ret = Vector3.new(v306.X, u288 + v308 / 2, v306.Z);
            u292.CFrame = CFrame.fromMatrix(Vector3_new_ret, u287, Vector3.new(0, 1, 0));

            if Crest then
                Crest.Position = Vector3.new(v307 * 0.3, v308 * 0.45, 0);
            end;

            u292.Transparency = Transparency + (1 - Transparency) * p305 ^ 1.5;
        end;

        local function u310() -- Line: 1002
            -- upvalues: u292 (ref)
            game.Debris:AddItem(u292, 0.6);
        end;

        local u311 = GameSpeed.Clock();
        local u312 = nil;
        local u313 = 0.4;
        u312 = RunService.Heartbeat:Connect(function() -- Line: 44
            -- upvalues: GameSpeed (ref), u311 (copy), u313 (copy), u309 (copy), u312 (ref), u310 (copy)
            local v314 = (GameSpeed.Clock() - u311) / u313;
            local math_clamp_ret = math.clamp(v314, 0, 1);
            local v315 = u309(math_clamp_ret);

            if math_clamp_ret >= 1 or v315 == false then
                u312:Disconnect();

                if u310 then
                    u310();
                end;
            end;
        end);
    end;

    local u317 = GameSpeed.Clock();
    local u318 = nil;
    local u319 = 0.22;
    u318 = RunService.Heartbeat:Connect(function() -- Line: 44
        -- upvalues: GameSpeed (ref), u317 (copy), u319 (copy), u304 (copy), u318 (ref), u316 (copy)
        local v320 = (GameSpeed.Clock() - u317) / u319;
        local math_clamp_ret = math.clamp(v320, 0, 1);
        local v321 = u304(math_clamp_ret);

        if math_clamp_ret >= 1 or v321 == false then
            u318:Disconnect();

            if u316 then
                u316();
            end;
        end;
    end);
end;

function v1.SkillHooks.WraithHurt(p322, p323, p324, p325) -- Line: 1008
    -- upvalues: setParts (copy), GameSpeed (copy), Color3_fromRGB_ret4 (copy), RunService (copy)
    if p325 ~= "Death" then
        return;
    end;

    local u326 = p322:MireWraithEntry(p323);

    if not u326 then
        return;
    end;

    u326.Dead = true;
    local u327 = nil;
    setParts(p323, function(p328) -- Line: 1018
        -- upvalues: u327 (ref)
        if p328.Material == Enum.Material.Neon and p328.Name:find("Core") then
            u327 = p328;
        end;
    end);
    local u329 = u327 and u327.Color;
    GameSpeed.Delay(0.4, function() -- Line: 1024
        -- upvalues: u326 (copy), u327 (ref), u329 (copy), Color3_fromRGB_ret4 (ref), GameSpeed (ref), RunService (ref)
        local u330 = 0;

        local function u333(p331) -- Line: 1026
            -- upvalues: u330 (ref), u326 (ref), u327 (ref), u329 (ref), Color3_fromRGB_ret4 (ref)
            u330 = u330 + 1;
            local v332;

            if u330 % 4 < 2 then
                v332 = p331 < 0.95;
            else
                v332 = false;
            end;

            if u326.Light then
                u326.Light.Brightness = v332 and (0.6 * (1 - p331) or 0) or 0;
            end;

            if u327 and u327.Parent then
                u327.Color = v332 and u329 or u329:Lerp(Color3_fromRGB_ret4, p331);
            end;
        end;

        local function u334() -- Line: 1035
            -- upvalues: u326 (ref), u327 (ref), Color3_fromRGB_ret4 (ref)
            if u326.Light then
                u326.Light.Enabled = false;
            end;

            if u327 and u327.Parent then
                u327.Color = Color3_fromRGB_ret4;
                u327.Material = Enum.Material.SmoothPlastic;
            end;
        end;

        local u335 = GameSpeed.Clock();
        local u336 = nil;
        local u337 = 1.2;
        u336 = RunService.Heartbeat:Connect(function() -- Line: 44
            -- upvalues: GameSpeed (ref), u335 (copy), u337 (copy), u333 (copy), u336 (ref), u334 (copy)
            local v338 = (GameSpeed.Clock() - u335) / u337;
            local math_clamp_ret = math.clamp(v338, 0, 1);
            local v339 = u333(math_clamp_ret);

            if math_clamp_ret >= 1 or v339 == false then
                u336:Disconnect();

                if u334 then
                    u334();
                end;
            end;
        end);
    end);
    GameSpeed.Delay(1.6, function() -- Line: 1045
        -- upvalues: u326 (copy)
        for _, v in ipairs(u326.Drips) do
            v.Rate = 0.4;
        end;
    end);
    GameSpeed.Delay(2.6, function() -- Line: 1050
        -- upvalues: u326 (copy)
        for _, v in ipairs(u326.Drips) do
            v.Enabled = false;
        end;

        if u326.Ripple then
            u326.Ripple.Enabled = false;
        end;
    end);
end;

return v1;
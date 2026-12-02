-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(150, 236, 206);
local Color3_fromRGB_ret2 = Color3.fromRGB(238, 214, 160);
local Color3_fromRGB_ret3 = Color3.fromRGB(228, 230, 214);
local Color3_fromRGB_ret4 = Color3.fromRGB(44, 56, 56);
local v1 = {
    SkillHooks = {}
};

local function kit(p2) -- Line: 24
    -- upvalues: FX (copy)
    local WickWhelk = FX:FindFirstChild("WickWhelk");

    if WickWhelk then
        WickWhelk = WickWhelk:FindFirstChild(p2);
    end;

    return WickWhelk;
end;

local function ignoreFolder() -- Line: 29
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function animate(u3, u4, u5) -- Line: 33
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u6 = GameSpeed.Clock();
    local u7 = nil;
    u7 = RunService.Heartbeat:Connect(function() -- Line: 36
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

local function torsoOf(p10) -- Line: 49
    if p10 then
        p10 = p10:FindFirstChild("Torso") or (p10:FindFirstChild("UpperTorso") or p10:FindFirstChild("HumanoidRootPart"));
    end;

    return p10;
end;

local function headOf(p11) -- Line: 53
    if p11 then
        local Head = p11:FindFirstChild("Head");

        if Head then
            p11 = Head;
        elseif p11 then
            p11 = p11:FindFirstChild("Torso") or (p11:FindFirstChild("UpperTorso") or p11:FindFirstChild("HumanoidRootPart"));
        end;
    end;

    return p11;
end;

local function find(p12, p13) -- Line: 57
    if p12 then
        p12 = p12:FindFirstChild(p13, true);
    end;

    if not (p12 and (p12:IsA("Attachment") and p12)) then
        p12 = nil;
    end;

    return p12;
end;

local function isMoth(p14) -- Line: 62
    local v15 = p14:IsA("Model") and p14.Name:find("^Wickmoth") ~= nil;

    return v15;
end;

local function isWhelk(p16) -- Line: 66
    local v17 = p16:IsA("Model") and p16.Name:find("^Lampwhelk") ~= nil;

    return v17;
end;

local function cloneTo(p18, p19) -- Line: 70
    -- upvalues: FX (copy)
    local WickWhelk = FX:FindFirstChild("WickWhelk");

    if WickWhelk then
        WickWhelk = WickWhelk:FindFirstChild(p18);
    end;

    if WickWhelk and p19 then
        local v20 = WickWhelk:Clone();
        v20.Parent = p19;

        return v20;
    end;
end;

function v1.WickMothEntry(p21, p22) -- Line: 79
    -- upvalues: FX (copy)
    p21.WickMoths = p21.WickMoths or {};
    local v23 = p21.WickMoths[p22];

    if v23 then
        return v23;
    end;

    local v24;

    if p22 then
        v24 = p22:FindFirstChild("Chest", true);
    else
        v24 = p22;
    end;

    if not (v24 and (v24:IsA("Attachment") and v24)) then
        v24 = nil;
    end;

    if not v24 then
        return nil;
    end;

    local v25 = {
        Model = p22,
        Emitters = {}
    };

    for _, v in { "GlimmerL", "GlimmerR" } do
        local v26;

        if p22 then
            v26 = p22:FindFirstChild(v, true);
        else
            v26 = p22;
        end;

        if not (v26 and (v26:IsA("Attachment") and v26)) then
            v26 = nil;
        end;

        for _, v2 in { "WingDust", "WingFlakes" } do
            local WickWhelk = FX:FindFirstChild("WickWhelk");

            if WickWhelk then
                WickWhelk = WickWhelk:FindFirstChild(v2);
            end;

            local v27;

            if WickWhelk and v26 then
                v27 = WickWhelk:Clone();
                v27.Parent = v26;
            else
                v27 = nil;
            end;

            if v27 then
                table.insert(v25.Emitters, v27);
            end;
        end;
    end;

    local WickWhelk = FX:FindFirstChild("WickWhelk");

    if WickWhelk then
        WickWhelk = WickWhelk:FindFirstChild("MothLight");
    end;

    local v28;

    if WickWhelk and v24 then
        v28 = WickWhelk:Clone();
        v28.Parent = v24;
    else
        v28 = nil;
    end;

    v25.Light = v28;
    p21.WickMoths[p22] = v25;

    return v25;
end;

function v1.WickWhelkEntry(p29, p30) -- Line: 104
    -- upvalues: FX (copy)
    p29.WickWhelks = p29.WickWhelks or {};
    local v31 = p29.WickWhelks[p30];

    if v31 then
        return v31;
    end;

    local v32;

    if p30 then
        v32 = p30:FindFirstChild("Core", true);
    else
        v32 = p30;
    end;

    if not (v32 and (v32:IsA("Attachment") and v32)) then
        v32 = nil;
    end;

    if not v32 then
        return nil;
    end;

    local v33 = {
        Model = p30,
        Lamp = {}
    };
    local WickWhelk = FX:FindFirstChild("WickWhelk");

    if WickWhelk then
        WickWhelk = WickWhelk:FindFirstChild("LampLight");
    end;

    local v34;

    if WickWhelk and v32 then
        v34 = WickWhelk:Clone();
        v34.Parent = v32;
    else
        v34 = nil;
    end;

    v33.Light = v34;
    local v35;

    if p30 then
        v35 = p30:FindFirstChild("Mouth", true);
    else
        v35 = p30;
    end;

    if not (v35 and (v35:IsA("Attachment") and v35)) then
        v35 = nil;
    end;

    local WickWhelk2 = FX:FindFirstChild("WickWhelk");

    if WickWhelk2 then
        WickWhelk2 = WickWhelk2:FindFirstChild("WhelkDrip");
    end;

    local v36;

    if WickWhelk2 and v35 then
        v36 = WickWhelk2:Clone();
        v36.Parent = v35;
    else
        v36 = nil;
    end;

    v33.Drip = v36;

    for _, descendant in ipairs(p30:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant:GetAttribute("Mat") == "Teal" then
            table.insert(v33.Lamp, {
                Part = descendant,
                Colour = descendant.Color
            });
        end;
    end;

    p29.WickWhelks[p30] = v33;

    return v33;
end;

function v1.WickLamp(p37, p38, p39) -- Line: 126
    -- upvalues: Color3_fromRGB_ret4 (copy)
    if p38.Light then
        p38.Light.Brightness = 0.9 * p39;
    end;

    for _, v in ipairs(p38.Lamp) do
        if v.Part.Parent then
            v.Part.Color = p39 <= 0.05 and Color3_fromRGB_ret4 or v.Colour:Lerp(Color3.new(1, 1, 1), (math.clamp((p39 - 1) * 0.35, 0, 0.6)));
            v.Part.Material = p39 <= 0.05 and Enum.Material.SmoothPlastic or Enum.Material.Neon;
        end;
    end;
end;

function v1.WickHushChanged(p40, p41) -- Line: 138
    -- upvalues: FX (copy)
    p40.WickHushes = p40.WickHushes or {};
    local Attribute = p41:GetAttribute("Hushed");
    local v42 = p40.WickHushes[p41];

    if Attribute and not v42 then
        local v43;

        if p41 then
            v43 = p41:FindFirstChild("Head");

            if not v43 then
                if p41 then
                    v43 = p41:FindFirstChild("Torso") or (p41:FindFirstChild("UpperTorso") or p41:FindFirstChild("HumanoidRootPart"));
                else
                    v43 = p41;
                end;
            end;
        else
            v43 = p41;
        end;

        if v43 then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "HushPoint";
            Attachment.Position = Vector3.new(0, 1.1, 0);
            Attachment.Parent = v43;
            local WickWhelk = FX:FindFirstChild("WickWhelk");

            if WickWhelk then
                WickWhelk = WickWhelk:FindFirstChild("HushWisp");
            end;

            if WickWhelk and Attachment then
                WickWhelk:Clone().Parent = Attachment;
            end;

            p40.WickHushes[p41] = Attachment;
        end;
    elseif not Attribute and v42 then
        p40.WickHushes[p41] = nil;

        for _, child in ipairs(v42:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = false;
            end;
        end;

        game.Debris:AddItem(v42, 2);
    end;
end;

function v1.WickWatchHero(u44, u45) -- Line: 163
    u44.WickWatched = u44.WickWatched or {};

    if u44.WickWatched[u45] then
        return;
    end;

    u44.WickWatched[u45] = true;
    u45:GetAttributeChangedSignal("Hushed"):Connect(function() -- Line: 169
        -- upvalues: u44 (copy), u45 (copy)
        u44:WickHushChanged(u45);
    end);
    u45.AncestryChanged:Connect(function() -- Line: 172
        -- upvalues: u45 (copy), u44 (copy)
        if not u45.Parent then
            u44.WickWatched[u45] = nil;

            if u44.WickHushes then
                u44.WickHushes[u45] = nil;
            end;
        end;
    end);

    if u45:GetAttribute("Hushed") then
        u44:WickHushChanged(u45);
    end;
end;

function v1.WickWatchEnemy(u46, u47) -- Line: 185
    local v48 = u47:IsA("Model") and u47.Name:find("^Wickmoth") ~= nil;

    if v48 then
        task.delay(0.2, function() -- Line: 187
            -- upvalues: u46 (copy), u47 (copy)
            u46:WickMothEntry(u47);
        end);

        return;
    end;

    local v49 = u47:IsA("Model") and u47.Name:find("^Lampwhelk") ~= nil;

    if v49 then
        task.delay(0.2, function() -- Line: 191
            -- upvalues: u46 (copy), u47 (copy)
            u46:WickWhelkEntry(u47);
        end);
    end;
end;

function v1.WickWhelkWatch(u50) -- Line: 197
    -- upvalues: Players (copy), RunService (copy)
    task.spawn(function() -- Line: 198
        -- upvalues: u50 (copy)
        local Enemies = workspace:WaitForChild("Enemies");
        Enemies.ChildAdded:Connect(function(p51) -- Line: 200
            -- upvalues: u50 (ref)
            u50:WickWatchEnemy(p51);
        end);

        for _, child in ipairs(Enemies:GetChildren()) do
            u50:WickWatchEnemy(child);
        end;
    end);
    task.spawn(function() -- Line: 207
        -- upvalues: u50 (copy)
        local Players2 = workspace:WaitForChild("Players", 30);

        if Players2 then
            Players2.ChildAdded:Connect(function(p52) -- Line: 210
                -- upvalues: u50 (ref)
                if p52:IsA("Model") then
                    u50:WickWatchHero(p52);
                end;
            end);

            for _, child in ipairs(Players2:GetChildren()) do
                if child:IsA("Model") then
                    u50:WickWatchHero(child);
                end;
            end;
        end;
    end);
    Players.PlayerAdded:Connect(function(p53) -- Line: 222, Name: hookPlayer
        -- upvalues: u50 (copy)
        p53.CharacterAdded:Connect(function(p54) -- Line: 223
            -- upvalues: u50 (ref)
            u50:WickWatchHero(p54);
        end);

        if p53.Character then
            u50:WickWatchHero(p53.Character);
        end;
    end);

    for _, v in ipairs(Players:GetPlayers()) do
        v.CharacterAdded:Connect(function(p55) -- Line: 223
            -- upvalues: u50 (copy)
            u50:WickWatchHero(p55);
        end);

        if v.Character then
            u50:WickWatchHero(v.Character);
        end;
    end;

    RunService.Heartbeat:Connect(function() -- Line: 234
        -- upvalues: u50 (copy)
        local os_clock_ret = os.clock();

        if u50.WickMoths then
            for i, v in pairs(u50.WickMoths) do
                if i.Parent then
                    if v.Light and not v.Dead then
                        v.Light.Brightness = 0.35 * (0.35 + (i:GetAttribute("Glimmer") or 0) * 0.45) + math.sin(os_clock_ret * 2.2) * 0.05;
                    end;
                else
                    u50.WickMoths[i] = nil;
                end;
            end;
        end;

        if u50.WickWhelks then
            for i, v in pairs(u50.WickWhelks) do
                if i.Parent then
                    if v.Light and not (v.Dead or v.Override) then
                        v.Light.Brightness = (math.sin(os_clock_ret * 2) * 0.12 + 0.88) * 0.9;
                    end;
                else
                    u50.WickWhelks[i] = nil;
                end;
            end;
        end;
    end);
end;

function v1.WickBeam(p56, p57, p58, u59, p60, p61, u62, u63, p64) -- Line: 257
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local WickWhelk = FX:FindFirstChild("WickWhelk");

    if WickWhelk then
        WickWhelk = WickWhelk:FindFirstChild("LightWisp");
    end;

    if not (WickWhelk and (p57 and u59)) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "WispFrom";
    Attachment.Position = p58 or Vector3.new(0, 0, 0);
    Attachment.Parent = p57;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "WispTo";
    Attachment2.Parent = u59.Parent;
    Attachment2.WorldPosition = u59.WorldPosition;
    local u65 = WickWhelk:Clone();
    u65.Attachment0 = Attachment;
    u65.Attachment1 = Attachment2;
    u65.Color = ColorSequence.new(p60, p61);
    u65.CurveSize0 = p64 or 3;
    u65.CurveSize1 = -(p64 or 3) * 0.6;
    u65.Parent = Attachment;
    local u66 = u63 + 0.35;

    local function u71(p67) -- Line: 278
        -- upvalues: u66 (copy), u59 (copy), Attachment2 (copy), u62 (copy), u63 (copy), u65 (copy)
        local v68 = p67 * u66;

        if u59.Parent and Attachment2.Parent then
            Attachment2.WorldPosition = u59.WorldPosition;
        end;

        local math_clamp_ret = math.clamp((v68 - u62) / 0.25, 0, 1);
        local v69 = 1 - math.clamp((v68 - u63) / 0.35, 0, 1);
        local math_clamp_ret2 = math.clamp((v68 - u62) / (u63 - u62), 0, 1);
        local v70 = math_clamp_ret * v69;
        u65.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1 - v70 * 0.85), NumberSequenceKeypoint.new(math.clamp(math_clamp_ret2 * 0.8 + 0.15, 0.16, 0.98), 1 - v70 * 0.75), NumberSequenceKeypoint.new(1, 1 - v70 * 0.95 * math_clamp_ret2) });
    end;

    local function u72() -- Line: 292
        -- upvalues: Attachment (copy), Attachment2 (copy)
        Attachment:Destroy();
        Attachment2:Destroy();
    end;

    local u73 = GameSpeed.Clock();
    local u74 = nil;
    u74 = RunService.Heartbeat:Connect(function() -- Line: 36
        -- upvalues: GameSpeed (ref), u73 (copy), u66 (copy), u71 (copy), u74 (ref), u72 (copy)
        local v75 = (GameSpeed.Clock() - u73) / u66;
        local math_clamp_ret = math.clamp(v75, 0, 1);
        local v76 = u71(math_clamp_ret);

        if math_clamp_ret >= 1 or v76 == false then
            u74:Disconnect();

            if u72 then
                u72();
            end;
        end;
    end);
end;

function v1.WickSpotFlare(p77, p78, p79) -- Line: 298
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy)
    for _, v in ipairs(p79 >= 3 and { "Glimmer3L", "Glimmer3R" } or (p79 == 2 and ({ "GlimmerR" } or { "GlimmerL" }) or { "GlimmerL" })) do
        local v80;

        if p78 then
            v80 = p78:FindFirstChild(v, true);
        else
            v80 = p78;
        end;

        if not (v80 and (v80:IsA("Attachment") and v80)) then
            v80 = nil;
        end;

        if v80 then
            local PointLight = Instance.new("PointLight");
            PointLight.Color = Color3_fromRGB_ret;
            PointLight.Brightness = 4;
            PointLight.Range = 9;
            PointLight.Shadows = false;
            PointLight.Parent = v80;
            TweenService:Create(PointLight, GameSpeed.TweenInfo(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(PointLight, GameSpeed.Time(0.8));
        end;
    end;
end;

function v1.SkillHooks.WickmothDrawnToLight(u81, u82, p83, p84) -- Line: 315
    -- upvalues: GameSpeed (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    if p84 == "Absorb" then
        GameSpeed.Delay(0.06, function() -- Line: 317
            -- upvalues: u82 (copy), u81 (copy)
            if u82 and u82.Parent then
                u81:WickSpotFlare(u82, u82:GetAttribute("Glimmer") or 1);
            end;
        end);

        return;
    end;

    if p84 then
        return;
    end;

    if p83 then
        p83 = p83:FindFirstChild("Torso") or (p83:FindFirstChild("UpperTorso") or p83:FindFirstChild("HumanoidRootPart"));
    end;

    if u82 then
        u82 = u82:FindFirstChild("Mouth", true);
    end;

    if not (u82 and (u82:IsA("Attachment") and u82)) then
        u82 = nil;
    end;

    if p83 and u82 then
        u81:WickBeam(p83, Vector3.new(0, 0.2, -0.5), u82, Color3_fromRGB_ret2, Color3_fromRGB_ret, 0.45, 1.25, 4);
    end;
end;

function v1.SkillHooks.LampwhelkFeed(u85, p86, p87) -- Line: 334
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), GameSpeed (copy), RunService (copy)
    local u88 = u85:WickWhelkEntry(p86);

    if p86 then
        p86 = p86:FindFirstChild("Core", true);
    end;

    if not (p86 and (p86:IsA("Attachment") and p86)) then
        p86 = nil;
    end;

    if p87 then
        p87 = p87:FindFirstChild("Mouth", true);
    end;

    if not (p87 and (p87:IsA("Attachment") and p87)) then
        p87 = nil;
    end;

    if p86 and p87 then
        u85:WickBeam(p86.Parent, p86.Position, p87, Color3_fromRGB_ret, Color3_fromRGB_ret2, 0, 0.75, 3);
    end;

    if not u88 or u88.Dead then
        return;
    end;

    u88.Override = true;

    local function u92(p89) -- Line: 345
        -- upvalues: u88 (copy), u85 (copy)
        local v90 = p89 * 1.15;
        local v91 = v90 < 0.15 and 1 + 1.4 * v90 / 0.15 or 2.4 - math.clamp((v90 - 0.15) / 1, 0, 1) * 1.4;

        if not u88.Dead then
            u85:WickLamp(u88, v91);
        end;
    end;

    local function u93() -- Line: 351
        -- upvalues: u88 (copy), u85 (copy)
        u88.Override = false;

        if not u88.Dead then
            u85:WickLamp(u88, 1);
        end;
    end;

    local u94 = GameSpeed.Clock();
    local u95 = nil;
    local u96 = 1.15;
    u95 = RunService.Heartbeat:Connect(function() -- Line: 36
        -- upvalues: GameSpeed (ref), u94 (copy), u96 (copy), u92 (copy), u95 (ref), u93 (copy)
        local v97 = (GameSpeed.Clock() - u94) / u96;
        local math_clamp_ret = math.clamp(v97, 0, 1);
        local v98 = u92(math_clamp_ret);

        if math_clamp_ret >= 1 or v98 == false then
            u95:Disconnect();

            if u93 then
                u93();
            end;
        end;
    end);
end;

function v1.SkillHooks.WickmothFed(p99, p100) -- Line: 359
    if p100 and p100.Parent then
        p99:WickSpotFlare(p100, p100:GetAttribute("Glimmer") or 1);
    end;
end;

function v1.SkillHooks.WickmothHurt(p101, p102, p103, p104) -- Line: 365
    -- upvalues: GameSpeed (copy), TweenService (copy)
    if p104 ~= "Death" and p104 ~= "DeathGlimmer" then
        return;
    end;

    local u105 = p101:WickMothEntry(p102);

    if not u105 then
        return;
    end;

    u105.Dead = true;
    GameSpeed.Delay(1.1, function() -- Line: 374
        -- upvalues: u105 (copy), TweenService (ref), GameSpeed (ref)
        for _, v in ipairs(u105.Emitters) do
            if v.Parent then
                v.Enabled = false;
            end;
        end;

        if u105.Light and u105.Light.Parent then
            TweenService:Create(u105.Light, GameSpeed.TweenInfo(0.5), {
                Brightness = 0
            }):Play();
        end;
    end);
end;

function v1.SkillHooks.LampwhelkShellBash(u106, p107) -- Line: 386
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u108 = u106:WickWhelkEntry(p107);

    if not u108 then
        return;
    end;

    GameSpeed.Delay(0.7, function() -- Line: 391
        -- upvalues: u108 (copy), u106 (copy), GameSpeed (ref), RunService (ref)
        if u108.Dead then
            return;
        end;

        u108.Override = true;

        local function u110(p109) -- Line: 396
            -- upvalues: u106 (ref), u108 (ref)
            u106:WickLamp(u108, 1 + 1.4 * (1 - p109));
        end;

        local function u111() -- Line: 398
            -- upvalues: u108 (ref), u106 (ref)
            u108.Override = false;
            u106:WickLamp(u108, 1);
        end;

        local u112 = GameSpeed.Clock();
        local u113 = nil;
        local u114 = 0.45;
        u113 = RunService.Heartbeat:Connect(function() -- Line: 36
            -- upvalues: GameSpeed (ref), u112 (copy), u114 (copy), u110 (copy), u113 (ref), u111 (copy)
            local v115 = (GameSpeed.Clock() - u112) / u114;
            local math_clamp_ret = math.clamp(v115, 0, 1);
            local v116 = u110(math_clamp_ret);

            if math_clamp_ret >= 1 or v116 == false then
                u113:Disconnect();

                if u111 then
                    u111();
                end;
            end;
        end);
    end);
end;

function v1.SkillHooks.LampwhelkSnuff(u117, p118, p119, p120) -- Line: 405
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), RunService (copy)
    local u121 = u117:WickWhelkEntry(p118);

    if p120 == "Draw" then
        if p119 then
            p119 = p119:FindFirstChild("Torso") or (p119:FindFirstChild("UpperTorso") or p119:FindFirstChild("HumanoidRootPart"));
        end;

        if p118 then
            p118 = p118:FindFirstChild("Core", true);
        end;

        if not (p118 and (p118:IsA("Attachment") and p118)) then
            p118 = nil;
        end;

        if p119 and p118 then
            u117:WickBeam(p119, Vector3.new(0, 0.6, -0.5), p118, Color3_fromRGB_ret3, Color3_fromRGB_ret, 0.6, 1.3, 5);
        end;

        return;
    end;

    if p120 or (not u121 or u121.Dead) then
        return;
    end;

    u121.Override = true;

    local function u125(p122) -- Line: 420
        -- upvalues: u121 (copy), u117 (copy)
        local v123 = p122 * 2.7;
        local v124;

        if v123 < 0.6 then
            v124 = 1;
        elseif v123 < 1.3 then
            v124 = 1 + 0.7 * (v123 - 0.6) / 0.7000000000000001;
        elseif v123 < 1.42 then
            v124 = 2.6;
        elseif v123 < 1.8 then
            v124 = 2.6 - 2.2 * (v123 - 1.3 - 0.12) / 0.38;
        else
            v124 = math.clamp((v123 - 1.3 - 0.5) / 0.9, 0, 1) * 0.6 + 0.4;
        end;

        if not u121.Dead then
            u117:WickLamp(u121, v124);
        end;
    end;

    local function u126() -- Line: 437
        -- upvalues: u121 (copy), u117 (copy)
        u121.Override = false;

        if not u121.Dead then
            u117:WickLamp(u121, 1);
        end;
    end;

    local u127 = GameSpeed.Clock();
    local u128 = nil;
    local u129 = 2.7;
    u128 = RunService.Heartbeat:Connect(function() -- Line: 36
        -- upvalues: GameSpeed (ref), u127 (copy), u129 (copy), u125 (copy), u128 (ref), u126 (copy)
        local v130 = (GameSpeed.Clock() - u127) / u129;
        local math_clamp_ret = math.clamp(v130, 0, 1);
        local v131 = u125(math_clamp_ret);

        if math_clamp_ret >= 1 or v131 == false then
            u128:Disconnect();

            if u126 then
                u126();
            end;
        end;
    end);
end;

function v1.SkillHooks.LampwhelkSlimeSpit(p132, p133, u134, p135) -- Line: 445
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    if p135 ~= "Glob" then
        return;
    end;

    if p133 then
        p133 = p133:FindFirstChild("Mouth", true);
    end;

    if not (p133 and (p133:IsA("Attachment") and p133)) then
        p133 = nil;
    end;

    if u134 then
        u134 = u134:FindFirstChild("Torso") or (u134:FindFirstChild("UpperTorso") or u134:FindFirstChild("HumanoidRootPart"));
    end;

    local WickWhelk = FX:FindFirstChild("WickWhelk");

    if WickWhelk then
        WickWhelk = WickWhelk:FindFirstChild("SlimeGlob");
    end;

    if not (p133 and (u134 and WickWhelk)) then
        return;
    end;

    local WorldPosition = p133.WorldPosition;

    for i = 1, 3 do
        local u136 = WickWhelk:Clone();
        local v137 = 0.28 + 0.12 * math.random();
        u136.Size = Vector3.new(v137, v137, v137);
        u136.Position = WorldPosition;
        u136.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v138 = (math.random() - 0.5) * 1.2;
        local v139 = (math.random() - 0.5) * 1.4;
        local v140 = (math.random() - 0.5) * 0.6;
        local Vector3_new_ret = Vector3.new(v138, v139, v140);
        local u141 = 2.4 * (0.7 + 0.5 * math.random());
        GameSpeed.Delay((i - 1) * 0.03, function() -- Line: 464
            -- upvalues: u134 (copy), Vector3_new_ret (copy), WorldPosition (copy), u141 (copy), u136 (copy), GameSpeed (ref), RunService (ref)
            local function u145(p142) -- Line: 465
                -- upvalues: u134 (ref), Vector3_new_ret (ref), WorldPosition (ref), u141 (ref), u136 (ref)
                if not u134.Parent then
                    return false;
                end;

                local v143 = WorldPosition:Lerp(u134.Position + Vector3_new_ret, p142);
                local v144 = math.sin(p142 * 3.141592653589793) * u141;
                u136.Position = v143 + Vector3.new(0, v144, 0);
            end;

            local function u146() -- Line: 472
                -- upvalues: u136 (ref)
                u136:Destroy();
            end;

            local u147 = GameSpeed.Clock();
            local u148 = nil;
            local u149 = 0.2;
            u148 = RunService.Heartbeat:Connect(function() -- Line: 36
                -- upvalues: GameSpeed (ref), u147 (copy), u149 (copy), u145 (copy), u148 (ref), u146 (copy)
                local v150 = (GameSpeed.Clock() - u147) / u149;
                local math_clamp_ret = math.clamp(v150, 0, 1);
                local v151 = u145(math_clamp_ret);

                if math_clamp_ret >= 1 or v151 == false then
                    u148:Disconnect();

                    if u146 then
                        u146();
                    end;
                end;
            end);
        end);
        local _ = i;
    end;
end;

function v1.SkillHooks.LampwhelkHurt(u152, p153, p154, p155) -- Line: 479
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u156 = u152:WickWhelkEntry(p153);

    if not u156 or u156.Dead then
        return;
    end;

    if p155 == "LampFed" then
        u156.Override = true;

        local function u158(p157) -- Line: 486
            -- upvalues: u152 (copy), u156 (copy)
            u152:WickLamp(u156, 1 + 1.5 * (1 - p157));
        end;

        local function u159() -- Line: 488
            -- upvalues: u156 (copy), u152 (copy)
            u156.Override = false;
            u152:WickLamp(u156, 1);
        end;

        local u160 = GameSpeed.Clock();
        local u161 = nil;
        local u162 = 0.4;
        u161 = RunService.Heartbeat:Connect(function() -- Line: 36
            -- upvalues: GameSpeed (ref), u160 (copy), u162 (copy), u158 (copy), u161 (ref), u159 (copy)
            local v163 = (GameSpeed.Clock() - u160) / u162;
            local math_clamp_ret = math.clamp(v163, 0, 1);
            local v164 = u158(math_clamp_ret);

            if math_clamp_ret >= 1 or v164 == false then
                u161:Disconnect();

                if u159 then
                    u159();
                end;
            end;
        end);

        return;
    end;

    if p155 == "Death" then
        u156.Dead = true;
        local u165 = 0;
        GameSpeed.Delay(0.5, function() -- Line: 497
            -- upvalues: u165 (ref), u152 (copy), u156 (copy), GameSpeed (ref), RunService (ref)
            local function u168(p166) -- Line: 498
                -- upvalues: u165 (ref), u152 (ref), u156 (ref)
                u165 = u165 + 1;
                local v167;

                if u165 % 6 < 3 then
                    v167 = p166 < 0.95;
                else
                    v167 = false;
                end;

                u152:WickLamp(u156, v167 and 1 - p166 * 0.6 or 0.25 * (1 - p166));
            end;

            local function u169() -- Line: 502
                -- upvalues: u152 (ref), u156 (ref)
                u152:WickLamp(u156, 0);

                if u156.Light then
                    u156.Light.Enabled = false;
                end;
            end;

            local u170 = GameSpeed.Clock();
            local u171 = nil;
            local u172 = 1;
            u171 = RunService.Heartbeat:Connect(function() -- Line: 36
                -- upvalues: GameSpeed (ref), u170 (copy), u172 (copy), u168 (copy), u171 (ref), u169 (copy)
                local v173 = (GameSpeed.Clock() - u170) / u172;
                local math_clamp_ret = math.clamp(v173, 0, 1);
                local v174 = u168(math_clamp_ret);

                if math_clamp_ret >= 1 or v174 == false then
                    u171:Disconnect();

                    if u169 then
                        u169();
                    end;
                end;
            end);
        end);
        GameSpeed.Delay(1.5, function() -- Line: 509
            -- upvalues: u156 (copy)
            if u156.Drip then
                u156.Drip.Enabled = false;
            end;
        end);

        return;
    end;

    if p155 then
        return;
    end;

    u156.Override = true;
    local u175 = 0;

    local function u177(p176) -- Line: 521
        -- upvalues: u175 (ref), u152 (copy), u156 (copy)
        u175 = u175 + 1;
        u152:WickLamp(u156, u175 % 4 < 2 and 0.45 or 1);
    end;

    local function u178() -- Line: 524
        -- upvalues: u156 (copy), u152 (copy)
        u156.Override = false;
        u152:WickLamp(u156, 1);
    end;

    local u179 = GameSpeed.Clock();
    local u180 = nil;
    local u181 = 0.25;
    u180 = RunService.Heartbeat:Connect(function() -- Line: 36
        -- upvalues: GameSpeed (ref), u179 (copy), u181 (copy), u177 (copy), u180 (ref), u178 (copy)
        local v182 = (GameSpeed.Clock() - u179) / u181;
        local math_clamp_ret = math.clamp(v182, 0, 1);
        local v183 = u177(math_clamp_ret);

        if math_clamp_ret >= 1 or v183 == false then
            u180:Disconnect();

            if u178 then
                u178();
            end;
        end;
    end);
end;

return v1;
-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 130);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 200, 158);
local Color3_fromRGB_ret3 = Color3.fromRGB(176, 255, 150);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 230, 170);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 226, 160);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 210, 170);
local Color3_new_ret = Color3.new(1, 0.8, 0.5);
local Color3_new_ret2 = Color3.new(1, 0.82, 0.68);
local v1 = {};

local function smooth(p2) -- Line: 24
    local math_clamp_ret = math.clamp(p2, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function gauss(p3, p4) -- Line: 29
    return math.exp(-(p3 * p3) / (p4 * p4));
end;

local function holder(p5) -- Line: 33
    -- upvalues: FX (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p5, true);
    end;

    return Priest;
end;

local function ignoreFolder() -- Line: 38
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function speedLife(p6) -- Line: 42
    -- upvalues: GameSpeed (copy)
    local v7 = GameSpeed.Get();

    for _, descendant in ipairs(p6:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("SpeedLife") then
            descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min / v7, descendant.Lifetime.Max / v7);
        end;
    end;
end;

local function fadeKeys(p8, p9) -- Line: 51
    local v10 = {};

    for _, v in ipairs(p8) do
        table.insert(v10, NumberSequenceKeypoint.new(v[1], 1 - p9 * (1 - v[2])));
    end;

    return NumberSequence.new(v10);
end;

local function readKeys(p11) -- Line: 59
    local v12 = {};

    for _, v in ipairs(p11.Keypoints) do
        table.insert(v12, { v.Time, v.Value });
    end;

    return v12;
end;

local function flat(p13) -- Line: 67
    return CFrame.new(p13);
end;

local function groundAt(p14, p15) -- Line: 71
    local table_clone_ret = table.clone(p15 or {});

    for _, v in { "Enemies", "Players" } do
        local v16 = workspace:FindFirstChild(v);

        if v16 then
            table.insert(table_clone_ret, v16);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
    local v17 = workspace:Raycast(p14, Vector3.new(0, -12, 0), RaycastParams_new_ret);

    return Vector3.new(p14.X, (v17 and v17.Position.Y or p14.Y - 3) + 0.08, p14.Z);
end;

local function wingPoint(p18, p19, p20) -- Line: 86
    local v21 = p18 and p18.Parent and p18:FindFirstChild(p19);

    if not v21 then
        return nil;
    end;

    if p20 then
        p20 = v21:FindFirstChild(p20);
    end;

    return p20 and p20.WorldPosition or v21.Position;
end;

local u22 = nil;

local function restReach() -- Line: 96
    -- upvalues: u22 (ref), FX (copy)
    if u22 then
        return u22;
    end;

    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild("LightWings", true);
    end;

    local u23;

    if Priest then
        u23 = Priest:FindFirstChild("WingRoot");
    else
        u23 = Priest;
    end;

    if not u23 then
        return {};
    end;

    local function worldOf(p24) -- Line: 105
        -- upvalues: u23 (copy)
        local Parent = p24.Parent;

        return Parent:IsA("BasePart") and Parent.CFrame * p24.Position or u23.Position;
    end;

    local v25 = 0;
    local v26 = {};

    for _, descendant in ipairs(Priest:GetDescendants()) do
        if descendant:IsA("Beam") and (descendant.Attachment0 and descendant.Attachment1) then
            local Attachment0 = descendant.Attachment0;
            local Parent = Attachment0.Parent;
            local Magnitude = ((Parent:IsA("BasePart") and Parent.CFrame * Attachment0.Position or u23.Position) - u23.Position).Magnitude;
            local Attachment1 = descendant.Attachment1;
            local Parent2 = Attachment1.Parent;
            local v27 = Parent2:IsA("BasePart") and Parent2.CFrame * Attachment1.Position or u23.Position;
            local math_max_ret = math.max(Magnitude, (v27 - u23.Position).Magnitude * 0.6);
            v25 = math.max(v25, math_max_ret);
            v26[descendant.Parent.Name .. "/" .. descendant.Name] = math_max_ret;
        end;
    end;

    for i, v in pairs(v26) do
        v26[i] = v25 > 0 and (v / v25 or 0.5) or 0.5;
    end;

    u22 = v26;

    return v26;
end;

function v1.DawnState(p28, p29) -- Line: 124
    if p29 then
        p29 = p29:FindFirstChild("LightWings");
    end;

    return p29, p29 and p28.PriestWingSets and p28.PriestWingSets[p29];
end;

function v1.DawnWave(p30, p31, p32, p33, p34, p35) -- Line: 129
    local _, v36 = p30:DawnState(p31);

    if v36 then
        table.insert(v36.Waves, {
            T0 = v36.Age + (p35 or 0),
            Amp = p32,
            Spread = p33 or 0.35,
            Width = p34 or 0.12
        });
    end;
end;

function v1.DawnFlare(p37, p38, p39, p40) -- Line: 136
    local _, v41 = p37:DawnState(p38);

    if v41 then
        table.insert(v41.Flares, {
            T0 = v41.Age,
            Amp = p39,
            Duration = p40 or 1
        });
    end;
end;

function v1.DawnGlow(p42, p43, p44, u45, u46, u47) -- Line: 143
    -- upvalues: GameSpeed (copy), RunService (copy)
    if not (p43 and p43.Parent) then
        return;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = p44;
    Highlight.OutlineColor = p44;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Adornee = p43;
    Highlight.Parent = p43;
    local u48 = GameSpeed.Clock();
    local u49 = nil;
    u49 = RunService.Heartbeat:Connect(function() -- Line: 157
        -- upvalues: GameSpeed (ref), u48 (copy), u46 (copy), u47 (copy), Highlight (copy), u49 (ref), u45 (copy)
        local v50 = GameSpeed.Clock() - u48;

        if u46 + u47 <= v50 or not Highlight.Parent then
            u49:Disconnect();
            Highlight:Destroy();

            return;
        end;

        local v51 = v50 < u46 and v50 / u46 or 1 - (v50 - u46) / u47;
        Highlight.FillTransparency = 1 - u45 * v51;
        Highlight.OutlineTransparency = 1 - math.min(1, u45 * 1.4) * v51;
    end);
end;

function v1.DawnAttach(p52, p53, p54, p55) -- Line: 170
    -- upvalues: FX (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p53, true);
    end;

    if not (Priest and (p54 and p54.Parent)) then
        return nil;
    end;

    local v56 = Priest:Clone();
    v56.CFrame = p55 or Priest.CFrame;
    v56.Parent = p54;
    game.Debris:AddItem(v56, v56:GetAttribute("Lifetime") or 2);
    p52:TriggerEmitters(v56);

    return v56;
end;

function v1.DawnRay(p57, p58, u59, u60, u61, u62, u63, u64, u65) -- Line: 183
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild(p58, true);
    end;

    local v66 = u59(0);
    local v67 = u60(0);

    if not (Priest and (v66 and v67)) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = v66;
    Attachment.Parent = workspace.Terrain;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.WorldPosition = v67;
    Attachment2.Parent = workspace.Terrain;
    local u68 = Priest:Clone();
    u68.Attachment0 = Attachment;
    u68.Attachment1 = Attachment2;
    u68.TextureSpeed = Priest.TextureSpeed * GameSpeed.Get();
    u68.Width0 = 0;
    u68.Width1 = 0;
    u68.Transparency = NumberSequence.new(1);
    u68.Parent = Attachment;
    local u69 = GameSpeed.Clock();
    local u70 = nil;
    local u71 = nil;

    local function update() -- Line: 206
        -- upvalues: GameSpeed (ref), u69 (copy), u61 (copy), Attachment (copy), u71 (ref), Attachment2 (copy), u59 (copy), u60 (copy), u62 (copy), u68 (copy), u63 (copy), u64 (copy), u65 (copy), u70 (ref)
        local v72 = GameSpeed.Clock() - u69;

        if u61 <= v72 or not Attachment.Parent then
            if u71 then
                u71:Disconnect();
            end;

            Attachment:Destroy();
            Attachment2:Destroy();

            return;
        end;

        local v73 = v72 / u61;
        local v74 = u59(v72);
        local v75 = u60(v72);

        if v74 then
            Attachment.WorldPosition = v74;
        end;

        if v75 then
            Attachment2.WorldPosition = v75;
        end;

        local math_max_ret = math.max(0, u62(v72, v73));
        u68.Width0 = math_max_ret;
        u68.Width1 = math_max_ret;
        local v76 = u63(v72, v73);
        local math_clamp_ret = math.clamp(v76, 0, 1);
        local v77 = {};

        for i = 0, 4 do
            local v78 = i / 4;
            local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
            local v79 = u64 and u64(v78) or 1;
            local v80 = 1 - math.clamp(math_clamp_ret * v79, 0, 1);
            table.insert(v77, NumberSequenceKeypoint_new(v78, v80));
            local _ = i;
        end;

        u68.Transparency = NumberSequence.new(v77);
        local v81 = u65 and u65(v72, v73);

        if v81 and v81 ~= u70 then
            u70 = v81;
            u68.Color = ColorSequence.new(v81);
        end;
    end;

    update();

    if Attachment.Parent then
        u71 = RunService.Heartbeat:Connect(update);
    end;
end;

local function auraEmitters(p82, p83) -- Line: 246
    -- upvalues: readKeys (copy), fadeKeys (copy)
    for _, descendant in ipairs(p82:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local v84 = {
                Emitter = descendant
            };

            if descendant.Lifetime.Min >= 4 then
                local Keypoints = descendant.Transparency.Keypoints;
                local Value = Keypoints[math.min(2, #Keypoints)].Value;
                v84.Persist = true;
                v84.Keys = {
                    { 0, 1 },
                    { 0.03, Value },
                    { 0.97, Value },
                    { 1, 1 }
                };
                descendant.Rate = 0;
                descendant.Lifetime = NumberRange.new(20);
            else
                v84.Keys = readKeys(descendant.Transparency);
            end;

            descendant.Enabled = false;
            descendant.Transparency = fadeKeys(v84.Keys, 0);
            table.insert(p83, v84);
        end;
    end;
end;

function v1.DawnAuraCreate(p85, p86) -- Line: 267
    -- upvalues: FX (copy), auraEmitters (copy)
    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild("DawnAura", true);
    end;

    local Head = p86:FindFirstChild("Head");
    local u87 = p85:BodyPart(p86);
    local HumanoidRootPart = p86:FindFirstChild("HumanoidRootPart");

    if not (Priest and (u87 and HumanoidRootPart)) then
        return nil;
    end;

    local u88 = {
        K = 0,
        Target = 1,
        Rate = 1.6666666666666667,
        Items = {},
        Emitters = {},
        NextSwap = os.clock() + 19.4
    };

    local function add(p89, p90) -- Line: 276
        -- upvalues: u88 (copy), auraEmitters (ref)
        p89.Parent = p90;
        table.insert(u88.Items, p89);
        auraEmitters(p89, u88.Emitters);

        return p89;
    end;

    local DawnHalo = Priest:FindFirstChild("DawnHalo");

    if DawnHalo and Head then
        local v91 = DawnHalo:Clone();
        v91.Parent = Head;
        table.insert(u88.Items, v91);
        auraEmitters(v91, u88.Emitters);
    end;

    local DawnBackRays = Priest:FindFirstChild("DawnBackRays");

    if DawnBackRays then
        local v92 = DawnBackRays:Clone();
        v92.Parent = u87;
        table.insert(u88.Items, v92);
        auraEmitters(v92, u88.Emitters);
    end;

    local u93 = HumanoidRootPart.CFrame:ToObjectSpace(p85:GroundCFrame(HumanoidRootPart, { p86 }));
    local DawnAuraGround = Priest:FindFirstChild("DawnAuraGround");

    if DawnAuraGround then
        local v94 = DawnAuraGround:Clone();
        v94.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        table.insert(u88.Items, v94);
        auraEmitters(v94, u88.Emitters);
        u88.Ground = v94;
    end;

    local DawnAuraFeathers = Priest:FindFirstChild("DawnAuraFeathers");

    if DawnAuraFeathers then
        local v95 = DawnAuraFeathers:Clone();
        v95.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        table.insert(u88.Items, v95);
        auraEmitters(v95, u88.Emitters);
        u88.Feathers = v95;
    end;

    function u88.Place() -- Line: 299
        -- upvalues: HumanoidRootPart (copy), u87 (copy), u88 (copy), u93 (copy)
        if not (HumanoidRootPart.Parent and u87.Parent) then
            return;
        end;

        if u88.Ground then
            u88.Ground.CFrame = CFrame.new((HumanoidRootPart.CFrame * u93).Position);
        end;

        if u88.Feathers then
            u88.Feathers.CFrame = CFrame.new(u87.Position + Vector3.new(0, 2.2, 0)) * HumanoidRootPart.CFrame.Rotation;
        end;
    end;

    u88.Place();

    for _, v in ipairs(u88.Emitters) do
        if v.Persist then
            v.Emitter:Emit(1);
        end;
    end;

    return u88;
end;

function v1.DawnAuraStep(p96, p97, p98) -- Line: 319
    -- upvalues: fadeKeys (copy)
    p97.Place();

    if p97.K ~= p97.Target then
        local v99 = p98 * p97.Rate;
        p97.K = p97.Target > p97.K and math.min(p97.Target, p97.K + v99) or math.max(p97.Target, p97.K - v99);
        local v100;

        if p97.Target > 0 then
            v100 = p97.K > 0.3;
        else
            v100 = false;
        end;

        for _, v in ipairs(p97.Emitters) do
            v.Emitter.Transparency = fadeKeys(v.Keys, p97.K);

            if not v.Persist then
                v.Emitter.Enabled = v100;
            end;
        end;
    end;

    if os.clock() >= p97.NextSwap then
        p97.NextSwap = p97.NextSwap + 19.4;

        for _, v in ipairs(p97.Emitters) do
            if v.Persist then
                v.Emitter:Emit(1);
            end;
        end;
    end;

    local v101;

    if p97.Target == 0 then
        v101 = p97.K <= 0;
    else
        v101 = false;
    end;

    return not v101;
end;

function v1.DawnAuraDestroy(p102, p103) -- Line: 343
    for _, v in ipairs(p103.Items) do
        v:Destroy();
    end;

    table.clear(p103.Items);
end;

function v1.DawnLeave(u104, u105) -- Line: 350
    -- upvalues: FX (copy), flat (copy), GameSpeed (copy)
    local Char = u105.Char;

    if Char then
        Char = Char:FindFirstChild("HumanoidRootPart");
    end;

    u105.Mode = "Break";
    u105.ModeTime = 0;
    u105.AuraAt = nil;

    for _, v in ipairs(u105.Beams) do
        v.Crossed = false;
    end;

    if u105.Aura then
        u105.Aura.Target = 0;
        u105.Aura.Rate = 2;
    end;

    local Priest = FX.Skills:FindFirstChild("Priest");

    if Priest then
        Priest = Priest:FindFirstChild("DawnShatter", true);
    end;

    if Priest and not (u105.Shatter and u105.Shatter.Parent) then
        u105.Shatter = Priest:Clone();
        u105.Shatter.Parent = workspace.Terrain;
        game.Debris:AddItem(u105.Shatter, 3.5);
    end;

    if Char then
        u104:PlaySoundOnBeat("DawnFade", Char, 0.05);
    end;

    local Wings = u105.Wings;
    local v106 = Wings and Wings.Parent and Wings:FindFirstChild("WingRoot");
    local v107;

    if v106 then
        v107 = v106.Position;
    else
        v107 = nil;
    end;

    if v107 then
        u104:Place("DawnFadeGlow", flat(v107));
    end;

    GameSpeed.Delay(0.6, function() -- Line: 376
        -- upvalues: u105 (copy), u104 (copy)
        if u105.Mode ~= "Break" then
            return;
        end;

        local RootCFrame = u105.RootCFrame;

        if RootCFrame then
            u104:Place("DawnFadeMotes", RootCFrame);
        end;
    end);
end;

function v1.PriestWingsTrack(u108, u109) -- Line: 387
    -- upvalues: FX (copy), restReach (copy), readKeys (copy), RunService (copy), GameSpeed (copy), Random_new_ret (copy), fadeKeys (copy)
    u108.PriestWingSets = u108.PriestWingSets or {};

    if u108.PriestWingSets[u109] then
        return;
    end;

    local u110 = {
        Age = 0,
        Mode = "Reveal",
        ModeTime = 0,
        Wings = u109,
        Char = u109.Parent,
        Waves = {},
        Flares = {},
        Beams = {}
    };
    u108.PriestWingSets[u109] = u110;
    task.spawn(function() -- Line: 394
        -- upvalues: FX (ref), u109 (copy), u108 (copy), u110 (copy), restReach (ref), readKeys (ref), RunService (ref), GameSpeed (ref), Random_new_ret (ref), fadeKeys (ref)
        local Priest = FX.Skills:FindFirstChild("Priest");

        if Priest then
            Priest = Priest:FindFirstChild("LightWings", true);
        end;

        local v111 = 0;

        for _, v in ipairs(Priest and Priest:GetDescendants() or {}) do
            if v:IsA("Beam") then
                v111 = v111 + 1;
            end;
        end;

        local v112 = os.clock() + 3;
        local v113 = {};

        while u109.Parent do
            v113 = {};

            for _, descendant in ipairs(u109:GetDescendants()) do
                if descendant:IsA("Beam") then
                    table.insert(v113, descendant);
                end;
            end;

            if v111 <= #v113 or v112 < os.clock() then
                break;
            end;

            task.wait();
        end;

        if not u109.Parent then
            u108.PriestWingSets[u109] = nil;

            return;
        end;

        u110.Char = u109.Parent;
        local v114 = restReach();

        for _, v in ipairs(v113) do
            if v:GetAttribute("WingOn") ~= false then
                local Name = v.Parent.Name;
                local v115 = v:GetAttribute("Role") or string.gsub(v.Name, "^C%d+", "");
                local v116 = readKeys(v.Transparency);
                local v117 = v;
                local v118 = true;

                for _, v2 in ipairs(v116) do
                    if v2[2] ~= v116[1][2] then
                        v118 = false;
                    end;
                end;

                local Beams = u110.Beams;
                local v119 = {
                    Alpha = -1,
                    Fw = -1,
                    Fb = -1,
                    Crossed = false,
                    Beam = v117,
                    A0 = v117.Attachment0,
                    A1 = v117.Attachment1,
                    Reach = v114[Name .. "/" .. v117.Name] or 0.5,
                    Role = v115,
                    Side = string.sub(Name, 5, 5),
                    Depth = v115 == "Plume" and 0.9 or 0.6,
                    SideK = v115 == "Plume" and 0.75 or (v115 == "Arch" and 0 or 0.45)
                };
                local v120;

                if v115 == "Strand" then
                    v120 = string.match(Name, "_[PS]%d+$") ~= nil;
                else
                    v120 = false;
                end;

                v119.Flight = v120;
                v119.Keys = v116;
                v119.Uniform = v118 and v116[1][2] or nil;
                v119.Width0 = v117.Width0;
                v119.Width1 = v117.Width1;
                v119.Brightness = v117.Brightness;
                table.insert(Beams, v119);
                v117.Transparency = NumberSequence.new(1);
                v117.Enabled = true;
            end;
        end;

        local u121 = {};
        local u122 = {};

        for _, descendant in ipairs(u109:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("WingOn") ~= false then
                descendant.Enabled = false;
                table.insert(u122, descendant);
            elseif descendant:IsA("Light") and descendant:GetAttribute("WingOn") ~= false then
                table.insert(u121, {
                    Light = descendant,
                    Brightness = descendant.Brightness
                });
                descendant.Brightness = 0;
                descendant.Enabled = true;
            end;
        end;

        local u123 = {};

        for _, v in ipairs({ "R", "L" }) do
            u123[v] = { "Wing" .. v .. "_Shoulder", "Wing" .. v .. "_P1", "Wing" .. v .. "_P6" };
        end;

        local WingRoot = u109:FindFirstChild("WingRoot");
        local u124 = false;
        local u125 = u109:GetAttribute("Leaving") == true;

        if u125 then
            u108:DawnLeave(u110);
        else
            u110.AuraAt = 0.38;
        end;

        local u126 = nil;
        u126 = RunService.Heartbeat:Connect(function(p127) -- Line: 481
            -- upvalues: u109 (ref), u126 (ref), u110 (ref), u108 (ref), GameSpeed (ref), u125 (ref), WingRoot (copy), u123 (copy), Random_new_ret (ref), fadeKeys (ref), u124 (ref), u122 (copy), u121 (copy)
            if not u109.Parent then
                u126:Disconnect();

                if u110.Aura then
                    u108:DawnAuraDestroy(u110.Aura);
                    u110.Aura = nil;
                end;

                u108.PriestWingSets[u109] = nil;

                return;
            end;

            local v128 = p127 * GameSpeed.Get();
            local v129 = u110;
            v129.Age = v129.Age + v128;
            local v130 = u110;
            v130.ModeTime = v130.ModeTime + v128;
            local Age = u110.Age;
            local v131 = u109:GetAttribute("Leaving") == true;

            if v131 ~= u125 then
                u125 = v131;

                if u125 then
                    u108:DawnLeave(u110);
                else
                    u110.Mode = "Reveal";
                    u110.ModeTime = 0;

                    if u110.Aura then
                        u110.Aura.Target = 1;
                        u110.Aura.Rate = 1.6666666666666667;
                    else
                        u110.AuraAt = Age + 0.38;
                    end;
                end;
            end;

            if WingRoot and WingRoot.Parent then
                u110.RootCFrame = WingRoot.CFrame;
            end;

            if u110.AuraAt and u110.AuraAt <= Age then
                u110.AuraAt = nil;
                local Parent = u109.Parent;

                if Parent and not u110.Aura then
                    u110.Aura = u108:DawnAuraCreate(Parent);
                end;
            end;

            if u110.Aura and not u108:DawnAuraStep(u110.Aura, v128) then
                u108:DawnAuraDestroy(u110.Aura);
                u110.Aura = nil;
            end;

            local v132 = 0;

            for i = #u110.Flares, 1, -1 do
                local v133 = u110.Flares[i];
                local v134 = (Age - v133.T0) / v133.Duration;
                local v135;

                if v134 > 1 then
                    table.remove(u110.Flares, i);
                    v135 = i;
                elseif v134 >= 0 then
                    v132 = v132 + v133.Amp * (v134 < 0.15 and v134 / 0.15 or (1 - (v134 - 0.15) / 0.85) ^ 1.6);
                    v135 = i;
                else
                    v135 = i;
                end;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v136 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0);
            local v137 = {};

            for i, v in pairs(u123) do
                local v138 = u109;
                local v139 = v138 and v138.Parent and v138:FindFirstChild(v[1]);
                local v140;

                if v139 then
                    local Root = v139:FindFirstChild("Root");
                    v140 = Root and Root.WorldPosition or v139.Position;
                else
                    v140 = nil;
                end;

                local v141 = u109;
                local v142 = v141 and v141.Parent and v141:FindFirstChild(v[2]);
                local v143;

                if v142 then
                    local Root = v142:FindFirstChild("Root");
                    v143 = Root and Root.WorldPosition or v142.Position;
                else
                    v143 = nil;
                end;

                local v144 = u109;
                local v145 = v144 and v144.Parent and v144:FindFirstChild(v[3]);
                local v146;

                if v145 then
                    local Tip = v145:FindFirstChild("Tip");
                    v146 = Tip and Tip.WorldPosition or v145.Position;
                else
                    v146 = nil;
                end;

                local v147 = 1;

                if v140 and (v143 and v146) then
                    local v148 = (v143 - v140):Cross(v146 - v140);
                    local v149 = v140 - v136;

                    if v148.Magnitude > 0.001 and v149.Magnitude > 0.001 then
                        local v150 = v148.Unit:Dot(v149.Unit);
                        v147 = math.abs(v150);
                    end;
                end;

                local math_clamp_ret = math.clamp((v147 - 0.08) / 0.42, 0, 1);
                v137[i] = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            end;

            local Mode = u110.Mode;
            local ModeTime = u110.ModeTime;
            local v151 = true;

            for _, v in ipairs(u110.Beams) do
                local Reach = v.Reach;
                local A0 = v.A0;
                local A1 = v.A1;
                local v152;

                if A0 and A1 then
                    local WorldPosition = A0.WorldPosition;
                    local v153 = A1.WorldPosition - WorldPosition;
                    local v154 = WorldPosition - v136;
                    local v155;

                    if v153.Magnitude > 0.0001 and v154.Magnitude > 0.0001 then
                        local v156 = v153.Unit:Dot(v154.Unit);
                        v155 = math.abs(v156);
                    else
                        v155 = 1;
                    end;

                    local Depth = v.Depth;
                    local math_clamp_ret = math.clamp((v155 - 0.55) / 0.35, 0, 1);
                    v152 = (1 - Depth * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret))) * (1 - v.SideK * (1 - (v137[v.Side] or 1)));
                else
                    v152 = 1;
                end;

                local v157 = 1;
                local v158 = 1;
                local v159 = 1;

                if Mode == "Reveal" then
                    local v160 = ModeTime - Reach * 0.34;
                    local math_clamp_ret = math.clamp(v160 / 0.38, 0, 1);
                    v157 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                    local v161 = 3.141592653589793 * math.clamp(v160 / 0.38, 0, 1);
                    v158 = 0.3 + 0.7 * v157 + math.sin(v161) * 0.22;
                    local v162 = v160 - 0.1;
                    v159 = 1 + 0.9 * math.exp(-(v162 * v162) / 0.010000000000000002);

                    if v157 < 1 then
                        v151 = false;
                    end;
                elseif Mode == "Break" then
                    local v163 = ModeTime - (1 - Reach) * 0.3;
                    local math_clamp_ret = math.clamp(v163 / 0.24, 0, 1);
                    local v164 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
                    v157 = 1 - v164;
                    v158 = 1 - 0.6 * v164;
                    local v165 = v163 - 0.03;
                    v159 = 1 + 1.2 * math.exp(-(v165 * v165) / 0.0036);

                    if not v.Crossed and v163 >= 0 then
                        v.Crossed = true;
                        local Shatter = u110.Shatter;

                        if v.Flight and (Shatter and (Shatter.Parent and A1)) then
                            Shatter.WorldPosition = A1.WorldPosition;
                            local Feather = Shatter:FindFirstChild("Feather");
                            local Sparks = Shatter:FindFirstChild("Sparks");

                            if Feather and Random_new_ret:NextNumber() < 0.7 then
                                Feather:Emit(1);
                            end;

                            if Sparks then
                                Sparks:Emit(2);
                            end;
                        end;
                    end;
                end;

                local v166 = v;

                for _, v2 in ipairs(u110.Waves) do
                    local v167 = Age - v2.T0 - Reach * v2.Spread;
                    local Width = v2.Width;
                    v159 = v159 + v2.Amp * math.exp(-(v167 * v167) / (Width * Width));
                end;

                local v168 = v159 * (v132 + 1);
                local v169 = v158 * (v132 * 0.14 + 1);
                local v170 = math.floor(v157 * v152 * 50 + 0.5) / 50;
                local Beam = v166.Beam;

                if v170 ~= v166.Alpha then
                    v166.Alpha = v170;

                    if v166.Uniform then
                        Beam.Transparency = NumberSequence.new(1 - v170 * (1 - v166.Uniform));
                    else
                        Beam.Transparency = fadeKeys(v166.Keys, v170);
                    end;
                end;

                if math.abs(v169 - v166.Fw) > 0.004 then
                    v166.Fw = v169;
                    Beam.Width0 = v166.Width0 * v169;
                    Beam.Width1 = v166.Width1 * v169;
                end;

                if math.abs(v168 - v166.Fb) > 0.01 then
                    v166.Fb = v168;
                    Beam.Brightness = v166.Brightness * v168;
                end;
            end;

            if Mode == "Reveal" and v151 then
                u110.Mode = "On";
            end;

            for i = #u110.Waves, 1, -1 do
                local v171 = u110.Waves[i];
                local v172;

                if Age - v171.T0 >= v171.Spread + v171.Width * 4 then
                    table.remove(u110.Waves, i);
                    v172 = i;
                else
                    v172 = i;
                end;
            end;

            local v173;

            if Mode == "Break" then
                v173 = false;
            else
                v173 = Mode ~= "Reveal" and true or ModeTime > 0.398;
            end;

            if v173 ~= u124 then
                u124 = v173;

                for _, v in ipairs(u122) do
                    v.Enabled = v173;
                end;
            end;

            local v174 = 1;

            if Mode == "Break" then
                v174 = math.max(0, 1 - ModeTime / 0.45);
            elseif Mode == "Reveal" then
                local math_clamp_ret = math.clamp(ModeTime / 0.5, 0, 1);
                v174 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            end;

            for _, v in ipairs(u121) do
                v.Light.Brightness = v.Brightness * v174 * (v132 * 0.6 + 1);
            end;
        end);
    end);
end;

function v1.DawnHands(p175, p176) -- Line: 661
    local v177;

    if p176 then
        v177 = p176:FindFirstChild("Left Arm");
    else
        v177 = p176;
    end;

    local v178;

    if p176 then
        v178 = p176:FindFirstChild("Right Arm");
    else
        v178 = p176;
    end;

    if v177 and v178 then
        return ((v177.CFrame * CFrame.new(0, -1.1, 0)).Position + (v178.CFrame * CFrame.new(0, -1.1, 0)).Position) / 2;
    end;

    local v179 = p175:BodyPart(p176);

    if v179 then
        v179 = v179.Position;
    end;

    return v179;
end;

function v1.DawnHandFlare(u180, u181, p182, u183) -- Line: 671
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(math.max(0, p182 or 0), function() -- Line: 672
        -- upvalues: u180 (copy), u181 (copy), u183 (copy)
        local v184 = u180.HolyHands and u180.HolyHands[u181];

        if v184 then
            v184:Flare(u183);
        end;
    end);
end;

function v1.DawnWaitWings(p185, p186, p187) -- Line: 680
    local v188 = os.clock() + (p187 or 0.6);
    local LightWings = p186:FindFirstChild("LightWings");

    while not (LightWings and LightWings:FindFirstChild("WingRoot") or (os.clock() >= v188 or not p186.Parent)) do
        task.wait();
        LightWings = p186:FindFirstChild("LightWings");
    end;

    if not (LightWings and (LightWings:FindFirstChild("WingRoot") and LightWings)) then
        LightWings = nil;
    end;

    return LightWings;
end;

function v1.PriestDawnbreakRise(u189, u190, p191, u192) -- Line: 690
    -- upvalues: GameSpeed (copy), Color3_new_ret (copy), flat (copy), speedLife (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy)
    local v193 = p191 or {};
    local u194;

    if u190 then
        u194 = u190:FindFirstChild("HumanoidRootPart");
    else
        u194 = u190;
    end;

    if not u194 then
        return;
    end;

    local v195 = v193.OpenTime or 0.55;
    local v196 = v193.GatherTime or 0.6;
    local v197 = v193.RiseTime or 1.82;
    local v198 = v197 - 0.05;
    local u199 = v198 - v196;
    local Position = u189:GroundCFrame(u194, { u190 }).Position;

    local function feet() -- Line: 704
        -- upvalues: Position (copy)
        return Position + Vector3.new(0, 0.04, 0);
    end;

    local function sky() -- Line: 707
        -- upvalues: Position (copy)
        return Position + Vector3.new(0, 44, 0);
    end;

    local function hands() -- Line: 710
        -- upvalues: u189 (copy), u190 (copy)
        return u189:DawnHands(u190);
    end;

    u189:PlaySoundOnBeat("DawnRise", u194, v198);
    u189:PlaySoundOnBeat("DawnBurst", u194, v198);
    u189:PlaySoundOnBeat("WingUnfold", u194, v197 + 0.06);
    u189:DawnHandFlare(u190, v198, 1.35);
    GameSpeed.Delay(v195, function() -- Line: 717
        -- upvalues: u189 (copy), u190 (copy), u192 (copy), Color3_new_ret (ref)
        local v200;

        if u192 == "Wrath" then
            v200 = Color3_new_ret or nil;
        else
            v200 = nil;
        end;

        u189:PageBloom(u190, 1.2, v200);
    end);
    GameSpeed.Delay(v196, function() -- Line: 720
        -- upvalues: u189 (copy), flat (ref), Position (copy), speedLife (ref), u199 (copy), hands (copy), sky (copy), feet (copy)
        u189:Place("DawnSealDraw", flat(Position));
        u189:Place("DawnSeal", CFrame.new(Position), 1, nil, {
            Prepare = speedLife
        });
        u189:Place("DawnGatherRing", CFrame.new(Position), 1, nil, {
            Prepare = function(p201) -- Line: 723, Name: Prepare
                -- upvalues: u199 (ref)
                for _, descendant in ipairs(p201:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDuration") then
                        descendant:SetAttribute("EmitDuration", u199);
                    end;
                end;
            end
        });
        u189:GatherAt(hands, u199 - 0.1, 2.6);
        u189:DawnRay("DawnColumn", sky, feet, u199 + 0.06, function(p202, p203) -- Line: 731
            local math_clamp_ret = math.clamp(p203, 0, 1);

            return 0.5 + 1.3 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end, function(p204, p205) -- Line: 733
            local math_clamp_ret = math.clamp(p205 * 1.4, 0, 1);

            return 0.55 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end, function(p206) -- Line: 735
            return 0.15 + 0.85 * p206;
        end);
    end);
    GameSpeed.Delay(v197 - 0.19, function() -- Line: 739
        -- upvalues: u189 (copy), Position (copy), speedLife (ref), u190 (copy)
        u189:Place("DawnInhale", CFrame.new(Position), 1, nil, {
            Prepare = speedLife
        });
        local v207 = u189:DawnHands(u190);

        if v207 then
            u189:Place("DawnInhaleGlow", CFrame.new(v207), 1, nil, {
                Prepare = speedLife
            });
        end;
    end);
    GameSpeed.Delay(v198, function() -- Line: 746
        -- upvalues: u194 (copy), u189 (copy), sky (copy), feet (copy), flat (ref), Position (copy), u190 (copy), Color3_fromRGB_ret4 (ref)
        if not u194.Parent then
            return;
        end;

        u189:DawnRay("DawnShaft", sky, feet, 0.95, function(p208, p209) -- Line: 750
            local v210 = p209 < 0.08 and p209 / 0.08;

            if not v210 then
                local math_clamp_ret = math.clamp((p209 - 0.08) / 0.92, 0, 1);
                v210 = 1 - 0.55 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            end;

            return 6.2 * v210;
        end, function(p211, p212) -- Line: 752
            return p212 < 0.08 and 1 or (1 - (p212 - 0.08) / 0.92) ^ 1.4;
        end, function(p213) -- Line: 754
            return 0.25 + 0.75 * p213;
        end);
        u189:DawnRay("DawnShaftCore", sky, feet, 0.7, function(p214, p215) -- Line: 757
            return 2.3 * (p215 < 0.06 and p215 / 0.06 or 1 - 0.6 * p215);
        end, function(p216, p217) -- Line: 759
            return p217 < 0.06 and 1 or (1 - p217) ^ 1.2;
        end, function(p218) -- Line: 761
            return 0.3 + 0.7 * p218;
        end);
        u189:Place("DawnLeap", flat(Position));
        local v219 = u189:BodyPart(u190);

        if v219 then
            u189:HolyFlash(v219.Position + Vector3.new(0, 1, 0), 30, 7, 0.8, Color3_fromRGB_ret4);
        end;

        u189:CameraShake(0.18, 0.35);
    end);
    GameSpeed.Delay(v197, function() -- Line: 771
        -- upvalues: u189 (copy), u190 (copy), flat (ref)
        local v220 = u189:DawnWaitWings(u190, 0.6);
        local v221 = u189:BodyPart(u190);

        if not v221 then
            return;
        end;

        for _, v in ipairs({ "R", "L" }) do
            local v222 = v220 and v220.Parent and v220:FindFirstChild("Wing" .. v .. "_Elbow");
            local v223;

            if v222 then
                v223 = v222.Position;
            else
                v223 = nil;
            end;

            u189:Place("DawnUnfoldFeathers", flat(v223 or (v221.CFrame * CFrame.new(v == "R" and 1.6 or -1.6, 1, 1)).Position));
        end;

        local v224 = v220 and v220.Parent and v220:FindFirstChild("WingRoot");
        local v225;

        if v224 then
            v225 = v224.Position;
        else
            v225 = nil;
        end;

        u189:Place("DawnUnfoldCore", flat(v225 or (v221.CFrame * CFrame.new(0, 0.72, 0.66)).Position));
    end);
    GameSpeed.Delay(v197 + 0.48 - 0.1, function() -- Line: 784
        -- upvalues: u189 (copy), u190 (copy), Color3_fromRGB_ret5 (ref)
        local v226 = u189:BodyPart(u190);

        if not v226 then
            return;
        end;

        u189:DawnAttach("DawnHaloBurst", v226, CFrame.new(0, 0.9, 0.6));
        u189:HolyFlash(v226.Position + Vector3.new(0, 1.4, 0), 24, 3, 0.9, Color3_fromRGB_ret5);
    end);
end;

function v1.DawnBloom(p227, p228, p229) -- Line: 794
    -- upvalues: Color3_fromRGB_ret3 (copy)
    local v230;

    if p228 then
        v230 = p228:FindFirstChild("HumanoidRootPart");
    else
        v230 = p228;
    end;

    local v231 = p227:BodyPart(p228);

    if not (v230 and v231) then
        return;
    end;

    local Position = p227:GroundCFrame(v230, { p228 }).Position;
    local CFrame_new_ret = CFrame.new(Position);
    p227:Place("DawnBloomGround", CFrame_new_ret, p229);
    p227:Place("DawnBloomRise", CFrame_new_ret, 1, nil, {
        Counts = {
            Motes = math.round(14 * p229),
            Streaks = math.round(6 * p229)
        }
    });
    p227:Place("DawnBloomBody", CFrame.new(v231.Position), p229);
    p227:DawnGlow(p228, Color3_fromRGB_ret3, 0.35 * p229, 0.1, 0.6);
end;

function v1.PriestDawnPulse(u232, p233, p234) -- Line: 807
    -- upvalues: flat (copy), GameSpeed (copy), Color3_fromRGB_ret (copy)
    local v235;

    if p233 then
        v235 = p233:FindFirstChild("HumanoidRootPart");
    else
        v235 = p233;
    end;

    local u236 = u232:BodyPart(p233);

    if not (v235 and u236) then
        return;
    end;

    u232:DawnWave(p233, 1, 0.36, 0.13);
    local LightWings = p233:FindFirstChild("LightWings");
    local v237 = LightWings and LightWings.Parent and LightWings:FindFirstChild("WingRoot");
    local v238;

    if v237 then
        v238 = v237.Position;
    else
        v238 = nil;
    end;

    u232:Place("DawnPulseGlow", flat(v238 or u236.Position));

    for _, v in ipairs({ "R", "L" }) do
        local v239 = v;

        for _, v2 in ipairs({ 3, 6, 9 }) do
            local v240 = LightWings and LightWings.Parent and LightWings:FindFirstChild("Wing" .. v239 .. "_P" .. v2);
            local v241;

            if v240 then
                local Tip = v240:FindFirstChild("Tip");
                v241 = Tip and Tip.WorldPosition or v240.Position;
            else
                v241 = nil;
            end;

            if v241 then
                u232:Place("DawnDrip", flat(v241));
            end;
        end;
    end;

    u232:PlaySoundOnBeat("DawnPulse", v235, 0.16);
    local Position = u232:GroundCFrame(v235, { p233 }).Position;
    local CFrame_new_ret = CFrame.new(Position);
    GameSpeed.Delay(0.16, function() -- Line: 826
        -- upvalues: u232 (copy), CFrame_new_ret (copy), u236 (copy), Color3_fromRGB_ret (ref)
        u232:Place("DawnPulseRing", CFrame_new_ret);
        u232:Place("DawnPulseMotes", CFrame_new_ret);

        if u236.Parent then
            u232:HolyFlash(u236.Position, 18, 2.5, 0.6, Color3_fromRGB_ret);
        end;
    end);
    local table_clone_ret = table.clone(p234 or {});

    if not table.find(table_clone_ret, p233) then
        table.insert(table_clone_ret, p233);
    end;

    for _, v in ipairs(table_clone_ret) do
        local v242;

        if v then
            v242 = v:FindFirstChild("HumanoidRootPart");
        else
            v242 = v;
        end;

        if v242 then
            local u243 = v == p233;
            local v244 = 0.16 + 0.95 * math.clamp(((v242.Position - v235.Position) * Vector3.new(1, 0, 1)).Magnitude / 13, 0, 1) * 0.85;
            GameSpeed.Delay(v244 + (u243 and 0.12 or 0), function() -- Line: 843
                -- upvalues: u232 (copy), v (copy), u243 (copy)
                u232:DawnBloom(v, u243 and 0.75 or 1);
            end);
        end;
    end;
end;

function v1.PriestSecondDawn(u245, u246, u247, p248) -- Line: 850
    -- upvalues: groundAt (copy), GameSpeed (copy), flat (copy), speedLife (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), FX (copy), RunService (copy), Color3_new_ret2 (copy), Color3_fromRGB_ret6 (copy)
    local u249 = (p248 or {}).RaiseTime or 1.12;
    local v250;

    if u246 then
        v250 = u246:FindFirstChild("HumanoidRootPart");
    else
        v250 = u246;
    end;

    local u251;

    if u247 then
        u251 = u247:FindFirstChild("HumanoidRootPart");
    else
        u251 = u247;
    end;

    u247 = u247;
    local v252;

    if u247 then
        v252 = u247:GetAttribute("StageHome");
    else
        v252 = u247;
    end;

    if typeof(v252) == "CFrame" then
        u251 = v252;
    elseif u251 then
        u251 = u251.CFrame;
    end;

    if not (v250 and u251) then
        return;
    end;

    local Position = u251.Position;
    local u253 = groundAt(Position, { u246, u247 });

    local function homeGround() -- Line: 864
        -- upvalues: u253 (copy)
        return u253 + Vector3.new(0, 0.05, 0);
    end;

    local function u254() -- Line: 867
        -- upvalues: u253 (copy)
        return u253 + Vector3.new(0, 40, 0);
    end;

    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(Position);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    game.Debris:AddItem(Part, GameSpeed.Time(u249) + 5);
    u245:PlaySoundOnBeat("DawnShaft", Part, u249);
    u245:PlaySoundOnBeat("DawnRaise", Part, u249);
    u245:DawnHandFlare(u246, u249 - 0.02, 1.25);
    GameSpeed.Delay(0.55, function() -- Line: 883
        -- upvalues: u245 (copy), u246 (copy)
        u245:PageBloom(u246, 1.1);
    end);
    GameSpeed.Delay(0.1, function() -- Line: 886
        -- upvalues: u245 (copy), u246 (copy), flat (ref)
        u245:DawnFlare(u246, 0.45, 1.1);
        local LightWings = u246:FindFirstChild("LightWings");
        local v255 = u245:BodyPart(u246);

        for _, v in ipairs({ "R", "L" }) do
            local v256 = LightWings and LightWings.Parent and LightWings:FindFirstChild("Wing" .. v .. "_Aura");
            local v257;

            if v256 then
                v257 = v256.Position;
            else
                v257 = nil;
            end;

            if v257 then
                u245:Place("DawnTipFeathers", CFrame.new(v257), 1, nil, {
                    Counts = {
                        Feathers = 5
                    },

                    Prepare = function(p258) -- Line: 893, Name: Prepare
                        for _, descendant in ipairs(p258:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Speed = NumberRange.new(1, 2.5);
                                descendant.Acceleration = Vector3.new(0, -0.5, 0);
                                descendant.Lifetime = NumberRange.new(1.6, 2.4);
                            end;
                        end;
                    end
                });
            end;
        end;

        local v259 = LightWings and LightWings.Parent and LightWings:FindFirstChild("WingRoot");
        local v260;

        if v259 then
            v260 = v259.Position;
        else
            v260 = nil;
        end;

        if v260 then
            v255 = v260;
        elseif v255 then
            v255 = v255.Position;
        end;

        if v255 then
            u245:Place("DawnFlareGlow", flat(v255));
        end;
    end);
    GameSpeed.Delay(0.15, function() -- Line: 909
        -- upvalues: u245 (copy), flat (ref), u253 (copy), speedLife (ref)
        u245:Place("DawnHomeDraw", flat(u253));
        u245:Place("DawnHomeSeal", CFrame.new(u253), 1, nil, {
            Prepare = speedLife
        });
    end);
    GameSpeed.Delay(0.2, function() -- Line: 913
        -- upvalues: u249 (copy), u245 (copy), u254 (copy), homeGround (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref), u253 (copy)
        local u261 = (u249 - 0.2) / 2.3;
        u245:DawnRay("DawnMorning", u254, homeGround, 2.3, function(p262, p263) -- Line: 916
            -- upvalues: u261 (copy)
            if p263 < u261 then
                local math_clamp_ret = math.clamp(p263 / u261, 0, 1);

                return 1.2 + 2.4 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            end;

            local v264 = p263 - u261 - 0.04;
            local v265 = 3.6 + 1.6 * math.exp(-(v264 * v264) / 0.0036);
            local math_clamp_ret = math.clamp((p263 - u261) / (1 - u261), 0, 1);

            return v265 - 1.6 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end, function(p266, p267) -- Line: 921
            -- upvalues: u261 (copy)
            if p267 < u261 then
                local math_clamp_ret = math.clamp(p267 / u261, 0, 1);

                return 0.7 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            end;

            local math_clamp_ret = math.clamp((p267 - u261 - 0.1) / (1 - u261 - 0.1), 0, 1);

            return 0.7 * (1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end, function(p268) -- Line: 926
            return 0.12 + 0.88 * p268;
        end, function(p269, p270) -- Line: 928
            -- upvalues: u261 (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret (ref)
            return p270 < u261 and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
        end);
        u245:DawnRay("DawnMorningCore", u254, homeGround, 2.3, function(p271, p272) -- Line: 931
            -- upvalues: u261 (copy)
            if p272 < u261 then
                local math_clamp_ret = math.clamp(p272 / u261, 0, 1);

                return 0.4 + 0.9 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            end;

            local v273 = p272 - u261 - 0.03;
            local v274 = 1.3 + 1 * math.exp(-(v273 * v273) / 0.0025000000000000005);
            local math_clamp_ret = math.clamp((p272 - u261) / (1 - u261), 0, 1);

            return v274 - 1.1 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end, function(p275, p276) -- Line: 936
            -- upvalues: u261 (copy)
            if p276 < u261 then
                local math_clamp_ret = math.clamp(p276 / u261, 0, 1);

                return 0.75 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            end;

            local math_clamp_ret = math.clamp((p276 - u261) / (1 - u261), 0, 1);

            return 0.85 * (1 - math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end, function(p277) -- Line: 941
            return 0.2 + 0.8 * p277;
        end);
        u245:Place("DawnHomeFall", CFrame.new(u253), 1, nil, {
            Prepare = function(p278) -- Line: 944, Name: Prepare
                -- upvalues: u249 (ref)
                for _, descendant in ipairs(p278:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDuration") then
                        descendant:SetAttribute("EmitDuration", u249 - 0.2);
                    end;
                end;
            end
        });
    end);
    GameSpeed.Delay(0.3, function() -- Line: 952
        -- upvalues: FX (ref), u249 (copy), GameSpeed (ref), u253 (copy), RunService (ref), u245 (copy), Position (copy), Color3_new_ret2 (ref)
        local Priest = FX.Skills:FindFirstChild("Priest");

        if Priest then
            Priest = Priest:FindFirstChild("DawnSpiralFeather", true);
        end;

        local u279 = u249 - 0.3;

        if Priest then
            local v280 = GameSpeed.Get();
            local u281 = {};

            for i = 0, 11 do
                local v282 = Priest:Clone();
                local Feather = v282:FindFirstChild("Feather");
                local Motes = v282:FindFirstChild("Motes");

                if Feather then
                    Feather.Lifetime = NumberRange.new(u279 / v280);
                end;

                v282.WorldPosition = u253;
                v282.Parent = workspace.Terrain;
                game.Debris:AddItem(v282, (u279 + 0.3) / v280 + 1);
                table.insert(u281, {
                    Started = false,
                    Stopped = false,
                    Item = v282,
                    Feather = Feather,
                    Motes = Motes,
                    Phase = i / 12 * 3.141592653589793 * 2,
                    Lag = i % 4 * 0.06
                });
                local _ = i;
            end;

            local u283 = GameSpeed.Clock();
            local u284 = nil;
            u284 = RunService.Heartbeat:Connect(function() -- Line: 972
                -- upvalues: GameSpeed (ref), u283 (copy), u281 (copy), u279 (copy), u253 (ref), u284 (ref)
                local v285 = GameSpeed.Clock() - u283;
                local v286 = false;

                for _, v in ipairs(u281) do
                    if v.Item.Parent then
                        v286 = true;
                        local v287 = 1 - (1 - math.clamp((v285 - v.Lag) / u279, 0, 1)) ^ 1.6;
                        local v288 = v.Phase + v287 * 3.141592653589793 * 2.4;
                        local v289 = 1.9 - v287 * 1.15;
                        local Item = v.Item;
                        local v290 = math.cos(v288) * v289;
                        local v291 = math.sin(v288) * v289;
                        Item.WorldPosition = u253 + Vector3.new(v290, v287 * 3.9 + 0.25, v291);

                        if not v.Started and v.Lag <= v285 then
                            v.Started = true;

                            if v.Feather then
                                v.Feather:Emit(1);
                            end;

                            if v.Motes then
                                v.Motes.Enabled = true;
                            end;
                        end;

                        if not v.Stopped and v.Lag + u279 - 0.05 <= v285 then
                            v.Stopped = true;

                            if v.Motes then
                                v.Motes.Enabled = false;
                            end;
                        end;
                    end;
                end;

                if not v286 or u279 + 0.6 < v285 then
                    u284:Disconnect();
                end;
            end);
        end;

        GameSpeed.Delay(0.25, function() -- Line: 1005
            -- upvalues: u245 (ref), Position (ref), u279 (copy), Color3_new_ret2 (ref)
            u245:GatherAt(function() -- Line: 1006
                -- upvalues: Position (ref)
                return Position;
            end, math.max(0.15, u279 - 0.3), 2.4, Color3_new_ret2);
        end);
    end);
    GameSpeed.Delay(u249, function() -- Line: 1011
        -- upvalues: Position (copy), u245 (copy), flat (ref), u253 (copy), u251 (ref), Color3_fromRGB_ret6 (ref), u247 (copy), Color3_fromRGB_ret2 (ref)
        local v292 = Position;
        u245:Place("DawnRaiseBurst", flat(v292));
        u245:Place("DawnRaiseGround", flat(u253));
        u245:Place("DawnRaiseFeathers", flat(v292));
        u245:Place("DawnRaiseMotes", CFrame.new(v292) * u251.Rotation);
        u245:HolyFlash(v292, 26, 7, 0.9, Color3_fromRGB_ret6);
        u245:CameraShake(0.1, 0.25);
        u245:DawnGlow(u247, Color3_fromRGB_ret2, 0.7, 0.03, 1);
    end);
end;

function v1.PriestHoverDrop(u293, u294, u295) -- Line: 1023
    -- upvalues: GameSpeed (copy)
    local u296;

    if u294 then
        u296 = u294:FindFirstChild("HumanoidRootPart");
    else
        u296 = u294;
    end;

    if not u296 then
        return;
    end;

    if not u295 then
        u293:DawnWave(u294, 0.5, -0.3, 0.12);
    end;

    u293:PlaySoundOnBeat("WingDrop", u296, 0.22);
    GameSpeed.Delay(0.22, function() -- Line: 1032
        -- upvalues: u296 (copy), u295 (copy), u293 (copy), u294 (copy)
        if not u296.Parent then
            return;
        end;

        local u297 = u295 and 0.6 or 1;
        local Position = u293:GroundCFrame(u296, { u294 }).Position;
        local CFrame_new_ret = CFrame.new(Position);
        u293:Place("DawnLand", CFrame_new_ret, 1, nil, {
            Prepare = function(p298) -- Line: 1038, Name: Prepare
                -- upvalues: u297 (copy)
                for _, descendant in ipairs(p298:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Brightness = descendant.Brightness * u297;
                    end;
                end;
            end
        });
        u293:Place("DawnLandDust", CFrame_new_ret);
        u293:Place("DawnLandMotes", CFrame_new_ret, 1, nil, {
            Counts = {
                Motes = math.round(16 * u297)
            }
        });
        local LightWings = u294:FindFirstChild("LightWings");

        for _, v in ipairs({ "R", "L" }) do
            local v299 = LightWings and LightWings.Parent and LightWings:FindFirstChild("Wing" .. v .. "_Aura");
            local v300;

            if v299 then
                v300 = v299.Position;
            else
                v300 = nil;
            end;

            if v300 then
                u293:Place("DawnTipFeathers", CFrame.new(v300), 1, nil, {
                    Counts = {
                        Feathers = math.round(4 * u297)
                    },

                    Prepare = function(p301) -- Line: 1051, Name: Prepare
                        for _, descendant in ipairs(p301:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Speed = NumberRange.new(0.8, 2);
                                descendant.Acceleration = Vector3.new(0, -0.6, 0);
                                descendant.Lifetime = NumberRange.new(1.4, 2);
                            end;
                        end;
                    end
                });
            end;
        end;
    end);
end;

function v1.PriestHoverLift(u302, u303) -- Line: 1065
    -- upvalues: GameSpeed (copy), flat (copy)
    local u304;

    if u303 then
        u304 = u303:FindFirstChild("HumanoidRootPart");
    else
        u304 = u303;
    end;

    if not u304 then
        return;
    end;

    u302:PlaySoundOnBeat("WingLift", u304, 0.5);
    GameSpeed.Delay(0.5, function() -- Line: 1071
        -- upvalues: u304 (copy), u302 (copy), u303 (copy), flat (ref)
        if not u304.Parent then
            return;
        end;

        local Position = u302:GroundCFrame(u304, { u303 }).Position;
        local CFrame_new_ret = CFrame.new(Position);
        u302:Place("DawnLift", CFrame_new_ret);
        u302:Place("DawnLiftStreaks", CFrame_new_ret);
        u302:Place("DawnLiftDust", CFrame_new_ret);
        local LightWings = u303:FindFirstChild("LightWings");

        for _, v in ipairs({ "R", "L" }) do
            local v305 = LightWings and LightWings.Parent and LightWings:FindFirstChild("Wing" .. v .. "_P8");
            local v306;

            if v305 then
                local Tip = v305:FindFirstChild("Tip");
                v306 = Tip and Tip.WorldPosition or v305.Position;
            else
                v306 = nil;
            end;

            if v306 then
                u302:Place("DawnTipFeathers", flat(v306));
            end;
        end;

        local v307 = LightWings and LightWings.Parent and LightWings:FindFirstChild("WingRoot");
        local v308;

        if v307 then
            v308 = v307.Position;
        else
            v308 = nil;
        end;

        if v308 then
            u302:Place("DawnRootSparks", flat(v308));
        end;

        u302:DawnWave(u303, 1.5, 0.32, 0.1);
    end);
end;

return v1;
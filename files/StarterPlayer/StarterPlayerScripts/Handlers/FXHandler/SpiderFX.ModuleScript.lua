-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local u1 = { Color3.fromRGB(206, 206, 198), Color3.fromRGB(164, 164, 154), Color3.fromRGB(232, 232, 226) };
local u2 = { Color3.fromRGB(206, 204, 192), Color3.fromRGB(178, 176, 164), Color3.fromRGB(224, 222, 210) };
local Color3_fromRGB_ret = Color3.fromRGB(214, 40, 36);
local u3 = { { 0.15, 0.95 }, { 0.7, 1.45 }, { 1.35, 1.75 }, { 2.05, 1.9 }, { 2.8, 1.88 }, { 3.55, 1.7 }, { 4.25, 1.4 }, { 4.85, 1 }, { 5.3, 0.55 } };
local v4 = {};

local function skillFolder(p5) -- Line: 15
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild(p5);
end;

local function hasEffect(p6, p7) -- Line: 19
    -- upvalues: HttpService (copy)
    if p6 then
        p6 = p6:GetAttribute("Effects");
    end;

    if not p6 then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p6);

    if success then
        success = result[p7] ~= nil;
    end;

    return success;
end;

local function makePart(p8, p9, p10) -- Line: 28
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.Color = p9;
    Part.Size = p8;
    Part.Parent = p10;

    return Part;
end;

local function setEmitters(p11, p12) -- Line: 44
    for _, descendant in ipairs(p11:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and descendant.Rate > 0 then
            descendant.Enabled = p12;
        end;
    end;
end;

local function fxParent() -- Line: 52
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function groundUnder(p13, p14) -- Line: 56
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p14 or {};
    local v15 = workspace:Raycast(p13 + Vector3.new(0, 3, 0), Vector3.new(0, -20, 0), RaycastParams_new_ret);

    if v15 then
        p13 = v15.Position or p13;
    end;

    return p13;
end;

local function playAt(p16, p17, p18) -- Line: 64
    local v19 = p16:PlaceEffect(p17, workspace.Terrain, p18);
    p16:TriggerEmitters(v19);
    local Attribute = p17:GetAttribute("Shake");

    if Attribute then
        p16:CameraShake(Attribute, p17:GetAttribute("ShakeDuration") or 0.25);
    end;

    return v19;
end;

function v4.MotherSilkGlob(p20, u21, p22, p23, u24) -- Line: 74
    -- upvalues: FX (copy), GameSpeed (copy), u1 (copy), setEmitters (copy), RunService (copy)
    local MotherSilkSnare = FX.Skills:FindFirstChild("MotherSilkSnare");

    if MotherSilkSnare then
        MotherSilkSnare = MotherSilkSnare:FindFirstChild("Glob");
    end;

    if u21 then
        u21 = u21:FindFirstChild("Abdomen");
    end;

    if u21 then
        u21 = u21:FindFirstChild("Spinneret");
    end;

    local u25 = p20:BodyPart(p22);

    if not (MotherSilkSnare and (u21 and u25)) then
        return;
    end;

    GameSpeed.Delay(p23 or 0.85, function() -- Line: 83
        -- upvalues: u21 (copy), u25 (copy), u1 (ref), MotherSilkSnare (copy), setEmitters (ref), u24 (copy), GameSpeed (ref), RunService (ref)
        if not (u21.Parent and u25.Parent) then
            return;
        end;

        local WorldPosition = u21.WorldPosition;
        local v26 = u1[3];
        local v27 = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Color = v26;
        Part.Size = Vector3.new(0.85, 0.85, 0.85);
        Part.Parent = v27;
        Part.Shape = Enum.PartType.Ball;
        local v28 = u1[2];
        local Part2 = Instance.new("Part");
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Material = Enum.Material.SmoothPlastic;
        Part2.TopSurface = Enum.SurfaceType.Smooth;
        Part2.BottomSurface = Enum.SurfaceType.Smooth;
        Part2.Color = v28;
        Part2.Size = Vector3.new(0.6, 0.6, 0.6);
        Part2.Parent = Part;
        Part2.Shape = Enum.PartType.Ball;
        local u29 = MotherSilkSnare:Clone();
        u29.Parent = Part;
        setEmitters(u29, true);
        local u30 = u24 or 0.42;
        local u31 = GameSpeed.Clock();
        local u32 = nil;
        u32 = RunService.RenderStepped:Connect(function() -- Line: 98
            -- upvalues: GameSpeed (ref), u31 (copy), u30 (copy), u25 (ref), WorldPosition (copy), Part (copy), Part2 (copy), u32 (ref), setEmitters (ref), u29 (copy)
            local v33 = (GameSpeed.Clock() - u31) / u30;
            local math_clamp_ret = math.clamp(v33, 0, 1);
            local v34 = WorldPosition:Lerp(u25.Parent and u25.Position or WorldPosition, math_clamp_ret);
            local v35 = math.sin(3.141592653589793 * math_clamp_ret) * 5;
            local v36 = v34 + Vector3.new(0, v35, 0);
            local v37 = GameSpeed.Clock() * 40;
            local v38 = math.sin(v37) * 0.12 + 1;
            Part.Size = Vector3.new(v38 * 0.85, 0.85 / v38, 0.85);
            Part.CFrame = CFrame.new(v36);
            Part2.CFrame = Part.CFrame * CFrame.new(0.12, -0.1, 0);

            if math_clamp_ret >= 1 then
                u32:Disconnect();
                setEmitters(u29, false);
                Part.Transparency = 1;
                Part2.Transparency = 1;
                game.Debris:AddItem(Part, 0.6);
            end;
        end);
    end);
end;

function v4.MotherWebbed(u39, u40) -- Line: 117
    -- upvalues: FX (copy), setEmitters (copy), groundUnder (copy), Random_new_ret (copy), u1 (copy), TweenService (copy), GameSpeed (copy), HttpService (copy)
    local MotherSilkSnare = FX.Skills:FindFirstChild("MotherSilkSnare");

    if MotherSilkSnare then
        MotherSilkSnare = MotherSilkSnare:FindFirstChild("Cling");
    end;

    local u41;

    if u40 then
        u41 = u40:FindFirstChild("HumanoidRootPart");
    else
        u41 = u40;
    end;

    if not (MotherSilkSnare and u41) then
        return;
    end;

    u39.WebClings = u39.WebClings or {};

    if u39.WebClings[u40] then
        return;
    end;

    u39.WebClings[u40] = true;
    local u42 = MotherSilkSnare:Clone();
    u42.Parent = u41;
    setEmitters(u42, true);
    local Model = Instance.new("Model");
    Model.Name = "MotherWebbing";
    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v43 = groundUnder(u41.Position, { u40 });
    local Position = u41.Position;
    local u44 = {};

    for i = 1, 7 do
        local v45 = i / 7 * 3.141592653589793 * 2 + Random_new_ret:NextNumber(-0.3, 0.3);
        local v46 = Random_new_ret:NextNumber(0.25, 1.6);
        local v47 = Random_new_ret:NextNumber(1.6, 2.4);
        local Vector3_new_ret = Vector3.new(v47, 0.07, 0.07);
        local v48 = u1[Random_new_ret:NextInteger(1, 3)];
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Color = v48;
        Part.Size = Vector3_new_ret;
        Part.Parent = Model;
        Part.Transparency = 1;
        local CFrame_new = CFrame.new;
        local v49 = math.cos(v45) * 0.75;
        local v50 = math.sin(v45) * 0.75;
        local v51 = CFrame_new(v43 + Vector3.new(v49, v46, v50));
        local CFrame_Angles = CFrame.Angles;
        local v52 = Random_new_ret:NextNumber(-35, 35);
        Part.CFrame = v51 * CFrame_Angles(0, -v45 + 1.5707963267948966, (math.rad(v52)));
        table.insert(u44, Part);
        TweenService:Create(Part, GameSpeed.TweenInfo(0.25), {
            Transparency = 0.15
        }):Play();
        local _ = i;
    end;

    for i = 1, 3 do
        local Vector3_new_ret = Vector3.new(0.14, 1.75 - i * 0.12, 1.75 - i * 0.12);
        local v53 = u1[i];
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.SmoothPlastic;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part.Color = v53;
        Part.Size = Vector3_new_ret;
        Part.Parent = Model;
        Part.Shape = Enum.PartType.Cylinder;
        local CFrame_new_ret = CFrame.new(v43 + Vector3.new(0, i * 0.42 + 0.35, 0));
        local CFrame_Angles = CFrame.Angles;
        local v54 = Random_new_ret:NextNumber(-12, 12);
        local math_rad_ret = math.rad(v54);
        local v55 = 90 + Random_new_ret:NextNumber(-12, 12);
        Part.CFrame = CFrame_new_ret * CFrame_Angles(math_rad_ret, 0, (math.rad(v55)));
        Part.Transparency = 1;
        table.insert(u44, Part);
        TweenService:Create(Part, GameSpeed.TweenInfo(0.25), {
            Transparency = 0.35
        }):Play();
        local _ = i;
    end;

    task.spawn(function() -- Line: 157
        -- upvalues: GameSpeed (ref), u40 (copy), u41 (copy), HttpService (ref), Position (copy), u44 (copy), setEmitters (ref), u42 (copy), TweenService (ref), Model (copy), u39 (copy)
        local v56 = GameSpeed.Clock();
        GameSpeed.Wait(0.5);
        local v57 = false;

        while u40.Parent and (u41.Parent and GameSpeed.Clock() - v56 < 60) do
            local v58 = u40;

            if v58 then
                v58 = v58:GetAttribute("Effects");
            end;

            local v59;

            if v58 then
                local v60;
                v59, v60 = pcall(HttpService.JSONDecode, HttpService, v58);

                if v59 then
                    v59 = v60.Webbed ~= nil;
                end;
            else
                v59 = false;
            end;

            if not v59 then
                break;
            end;

            local v61 = ((u41.Position - Position) * Vector3.new(1, 0, 1)).Magnitude > 4;

            if v61 == v57 then
                v61 = v57;
            else
                for _, v in ipairs(u44) do
                    v.LocalTransparencyModifier = v61 and 1 or 0;
                end;
            end;

            GameSpeed.Wait(0.2);
            v57 = v61;
        end;

        setEmitters(u42, false);
        game.Debris:AddItem(u42, 2);

        for _, v in ipairs(u44) do
            TweenService:Create(v, GameSpeed.TweenInfo(0.4), {
                Transparency = 1
            }):Play();
        end;

        game.Debris:AddItem(Model, 0.5);
        u39.WebClings[u40] = nil;
    end);
end;

function v4.MotherVenomSpray(u62, u63, u64, p65, u66) -- Line: 181
    -- upvalues: FX (copy), GameSpeed (copy), setEmitters (copy), RunService (copy)
    local MotherVenomSpray = FX.Skills:FindFirstChild("MotherVenomSpray");

    if MotherVenomSpray then
        MotherVenomSpray = MotherVenomSpray:FindFirstChild("Stream");
    end;

    local u67;

    if u63 then
        u67 = u63:FindFirstChild("Body");
    else
        u67 = u63;
    end;

    if u67 then
        u67 = u67:FindFirstChild("Mouth");
    end;

    if not (MotherVenomSpray and u67) then
        return;
    end;

    GameSpeed.Delay(p65 or 1, function() -- Line: 189
        -- upvalues: u67 (copy), u64 (copy), u62 (copy), u63 (copy), MotherVenomSpray (copy), u66 (copy), GameSpeed (ref), setEmitters (ref), RunService (ref)
        if not u67.Parent then
            return;
        end;

        local v68 = Vector3.new(0, 0, 0);
        local v69 = 0;

        for _, v in ipairs(u64 or {}) do
            local v70 = u62:BodyPart(v);

            if v70 then
                v68 = v68 + (v70.Position - Vector3.new(0, 1.5, 0));
                v69 = v69 + 1;
            end;
        end;

        local HumanoidRootPart = u63:FindFirstChild("HumanoidRootPart");
        local u71 = v69 > 0 and v68 / v69 or (HumanoidRootPart and HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * 18 or u67.WorldPosition);
        local u72 = MotherVenomSpray:Clone();
        u72.Parent = workspace.Terrain;
        local u73 = u66 or 0.6;
        local u74 = GameSpeed.Clock();

        local function place() -- Line: 207
            -- upvalues: GameSpeed (ref), u74 (copy), u73 (copy), u67 (ref), u72 (copy), u71 (copy)
            local v75 = (GameSpeed.Clock() - u74) / u73;
            local math_clamp_ret = math.clamp(v75, 0, 1);
            local WorldPosition = u67.WorldPosition;
            local v76 = math.cos(math_clamp_ret * 3.141592653589793) * 0.2792526803190927;
            u72.WorldCFrame = CFrame.lookAt(WorldPosition, u71) * CFrame.Angles(0.06981317007977318, v76, 0);
        end;

        place();
        setEmitters(u72, true);
        local u77 = nil;
        u77 = RunService.RenderStepped:Connect(function() -- Line: 216
            -- upvalues: u67 (ref), u77 (ref), setEmitters (ref), u72 (copy), place (copy), GameSpeed (ref), u74 (copy), u73 (copy)
            if u67.Parent then
                place();

                if u73 <= GameSpeed.Clock() - u74 then
                    u77:Disconnect();
                    setEmitters(u72, false);
                end;

                return;
            end;

            u77:Disconnect();
            setEmitters(u72, false);
        end);
        game.Debris:AddItem(u72, u73 + 1.5);
    end);
end;

local function buildCocoon(p78, p79) -- Line: 232
    -- upvalues: u3 (copy), u2 (copy)
    local v80 = {};

    for i, v in ipairs(u3) do
        local v81 = v[1];
        local v82 = v[2];
        local v83 = i == 1 and 0.9 or 0.85;
        local v84 = i;

        for i2 = 1, 4 do
            local v85 = i2 <= 2 and Vector3.new(v82 * 2, v83, v82 * 1.25) or Vector3.new(v82 * 1.25, v83, v82 * 2);

            if i2 % 2 == 0 then
                v85 = Vector3.new(v85.X * 0.98, v83 * 0.96, v85.Z * 0.98);
            end;

            local v86 = u2[(v84 + i2) % 3 + 1];
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.SmoothPlastic;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Color = v86;
            Part.Size = v85 * 0.15;
            Part.Parent = p78;
            Part.Material = Enum.Material.Fabric;
            Part.Transparency = 1;
            local v87 = {
                Part = Part,
                Size = v85,
                CFrame = p79 * CFrame.new(0, v81 + v83 / 2, 0) * CFrame.Angles(0, (i2 <= 2 and 0 or 0.7853981633974483) + (i2 % 2 == 0 and 1.5707963267948966 or 0) + v84 * 0.37, 0),
                Order = v84
            };
            table.insert(v80, v87);
            local _ = i2;
        end;
    end;

    for i = 2, #u3 - 1 do
        local v88 = u3[i];
        local v89 = v88[2];
        local v90 = i;

        for i2 = 1, 2 do
            local v91 = u2[3];
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.SmoothPlastic;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Color = v91;
            Part.Size = Vector3.new(0.05, 0.05, 0.05);
            Part.Parent = p78;
            Part.Material = Enum.Material.Fabric;
            Part.Transparency = 1;
            local v92 = p79 * CFrame.Angles(0, v90 * 1.3 + i2 * 3.141592653589793, 0) * CFrame.new(0, v88[1] + 0.45, -(v89 * 0.93)) * CFrame.Angles(0, 0, (math.rad(i2 == 1 and 28 or -28)));
            local v93 = {
                Band = true,
                Part = Part,
                Size = Vector3.new(v89 * 1.3, 0.16, 0.16),
                CFrame = v92,
                Order = v90
            };
            table.insert(v80, v93);
            local _ = i2;
        end;
    end;

    return v80;
end;

local function hideCharacter(p94, p95) -- Line: 267
    for _, descendant in ipairs(p94:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
            descendant.LocalTransparencyModifier = p95 and 1 or 0;
        elseif descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = p95 and 1 or 0;
        end;
    end;
end;

function v4.MotherCocoonBind(u96, p97, u98, p99, p100) -- Line: 277
    -- upvalues: FX (copy), groundUnder (copy), buildCocoon (copy), hideCharacter (copy), TweenService (copy), GameSpeed (copy), Random_new_ret (copy), setEmitters (copy), u3 (copy), HttpService (copy)
    local MotherCocoon = FX.Skills:FindFirstChild("MotherCocoon");
    local v101;

    if MotherCocoon then
        v101 = MotherCocoon:FindFirstChild("Strands");
    else
        v101 = MotherCocoon;
    end;

    if MotherCocoon then
        MotherCocoon = MotherCocoon:FindFirstChild("Tear");
    end;

    local u102;

    if u98 then
        u102 = u98:FindFirstChild("HumanoidRootPart");
    else
        u102 = u98;
    end;

    if not (v101 and (MotherCocoon and u102)) then
        return;
    end;

    local u103 = p99 or 0.7;
    local u104 = p100 or 1.95;
    u96.Cocoons = u96.Cocoons or {};
    local v105 = u96.Cocoons[u98];

    if v105 and v105.Parent then
        v105:Destroy();
    end;

    local v106 = { u98 };

    if p97 then
        table.insert(v106, p97);
    end;

    local v107 = groundUnder(u102.Position, v106);
    local v108 = u102.CFrame.LookVector * Vector3.new(1, 0, 1);
    local CFrame_lookAt_ret = CFrame.lookAt(v107, v107 + (v108.Magnitude > 0.01 and v108.Unit or Vector3.new(0, 0, -1)));
    local Model = Instance.new("Model");
    Model.Name = "MotherCocoon";
    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    u96.Cocoons[u98] = Model;
    local u109 = buildCocoon(Model, CFrame_lookAt_ret);
    local u110 = v101:Clone();
    u110.Parent = workspace.Terrain;
    u110.WorldCFrame = CFrame_lookAt_ret * CFrame.new(0, 2.6, 0);

    local function burst() -- Line: 308
        -- upvalues: Model (copy), CFrame_lookAt_ret (copy), u96 (copy), MotherCocoon (copy), u102 (copy), hideCharacter (ref), u98 (copy), u109 (copy), TweenService (ref), GameSpeed (ref), Random_new_ret (ref)
        if not Model.Parent then
            return;
        end;

        local v111 = CFrame_lookAt_ret * CFrame.new(0, 2.6, 0);
        u96:TriggerEmitters((u96:PlaceEffect(MotherCocoon, workspace.Terrain, v111)));
        u96:PlaySkillSound(MotherCocoon:FindFirstChild("TearRip"), u102.Parent and u102 or nil);
        hideCharacter(u98, false);

        for _, v in ipairs(u109) do
            local Part = v.Part;
            local v112 = (Part.Position - v111.Position) * Vector3.new(1, 0.4, 1);
            local v113 = v112.Magnitude > 0.01 and v112.Unit or Vector3.new(0, 1, 0);
            TweenService:Create(Part, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1,
                CFrame = Part.CFrame + v113 * Random_new_ret:NextNumber(1.2, 2.4)
            }):Play();
        end;

        game.Debris:AddItem(Model, 0.5);

        if u96.Cocoons[u98] == Model then
            u96.Cocoons[u98] = nil;
        end;
    end;

    GameSpeed.Delay(u103, function() -- Line: 329
        -- upvalues: Model (copy), setEmitters (ref), u110 (copy), u104 (ref), u103 (ref), u3 (ref), u109 (copy), GameSpeed (ref), TweenService (ref), hideCharacter (ref), u98 (copy)
        if not Model.Parent then
            return;
        end;

        setEmitters(u110, true);
        local math_max_ret = math.max(0.2, u104 - u103);
        local v114 = #u3;

        for _, v in ipairs(u109) do
            GameSpeed.Delay((v.Order - 1) / v114 * math_max_ret * 0.92, function() -- Line: 338
                -- upvalues: v (copy), TweenService (ref), GameSpeed (ref)
                if not v.Part.Parent then
                    return;
                end;

                v.Part.CFrame = v.CFrame * CFrame.Angles(0, v.Band and 1.4 or 0.6, 0);
                v.Part.Transparency = 0;
                TweenService:Create(v.Part, GameSpeed.TweenInfo(v.Band and 0.3 or 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = v.Size,
                    CFrame = v.CFrame
                }):Play();
            end);
        end;

        GameSpeed.Delay(math_max_ret * 0.6, function() -- Line: 347
            -- upvalues: Model (ref), hideCharacter (ref), u98 (ref)
            if Model.Parent then
                hideCharacter(u98, true);
            end;
        end);
        GameSpeed.Delay(math_max_ret, function() -- Line: 352
            -- upvalues: setEmitters (ref), u110 (ref)
            setEmitters(u110, false);
            game.Debris:AddItem(u110, 1);
        end);
    end);
    task.spawn(function() -- Line: 358
        -- upvalues: GameSpeed (ref), u104 (ref), u98 (copy), HttpService (ref), Model (copy), Random_new_ret (ref), u109 (copy), CFrame_lookAt_ret (copy), TweenService (ref), burst (copy)
        GameSpeed.Wait(u104 + 0.1);
        local v115 = 0;

        while v115 < 1.5 do
            local v116 = u98;

            if v116 then
                v116 = v116:GetAttribute("Effects");
            end;

            local v117;

            if v116 then
                local v118;
                v117, v118 = pcall(HttpService.JSONDecode, HttpService, v116);

                if v117 then
                    v117 = v118.Cocooned ~= nil;
                end;
            else
                v117 = false;
            end;

            if v117 or not Model.Parent then
                break;
            end;

            GameSpeed.Wait(0.1);
            v115 = v115 + 0.1;
        end;

        local v119 = GameSpeed.Clock() + Random_new_ret:NextNumber(1.2, 2.4);
        local v120 = GameSpeed.Clock();

        while Model.Parent and u98.Parent do
            local v121 = u98;

            if v121 then
                v121 = v121:GetAttribute("Effects");
            end;

            local v122;

            if v121 then
                local v123;
                v122, v123 = pcall(HttpService.JSONDecode, HttpService, v121);

                if v122 then
                    v122 = v123.Cocooned ~= nil;
                end;
            else
                v122 = false;
            end;

            if not v122 or GameSpeed.Clock() - v120 >= 90 then
                break;
            end;

            if v119 <= GameSpeed.Clock() then
                v119 = GameSpeed.Clock() + Random_new_ret:NextNumber(1.5, 3);
                local v124 = Random_new_ret:NextNumber(-6, 6);
                local math_rad_ret = math.rad(v124);

                for _, v in ipairs(u109) do
                    local v125 = CFrame_lookAt_ret * CFrame.Angles(math_rad_ret, 0, math_rad_ret * 0.5) * CFrame_lookAt_ret:ToObjectSpace(v.CFrame);
                    TweenService:Create(v.Part, GameSpeed.TweenInfo(0.12, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true), {
                        CFrame = v125
                    }):Play();
                end;
            end;

            GameSpeed.Wait(0.1);
        end;

        burst();
    end);
end;

function v4.MotherFeedDrain(p126, u127, p128, p129) -- Line: 382
    -- upvalues: FX (copy), GameSpeed (copy), setEmitters (copy), Random_new_ret (copy), RunService (copy)
    local MotherCocoonFeed = FX.Skills:FindFirstChild("MotherCocoonFeed");

    if MotherCocoonFeed then
        MotherCocoonFeed = MotherCocoonFeed:FindFirstChild("Drain");
    end;

    if u127 then
        u127 = u127:FindFirstChild("Body");
    end;

    if u127 then
        u127 = u127:FindFirstChild("Mouth");
    end;

    local u130 = p126:BodyPart(p128);

    if not (MotherCocoonFeed and (u127 and u130)) then
        return;
    end;

    local u131 = p129 or 0.5;

    for i = 1, 3 do
        GameSpeed.Delay((i - 1) * 0.09, function() -- Line: 393
            -- upvalues: u127 (copy), u130 (copy), MotherCocoonFeed (copy), setEmitters (ref), Random_new_ret (ref), GameSpeed (ref), u131 (ref), i (copy), RunService (ref)
            if not (u127.Parent and u130.Parent) then
                return;
            end;

            local Color3_new_ret = Color3.new(1, 1, 1);
            local v132 = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.SmoothPlastic;
            Part.TopSurface = Enum.SurfaceType.Smooth;
            Part.BottomSurface = Enum.SurfaceType.Smooth;
            Part.Color = Color3_new_ret;
            Part.Size = Vector3.new(0.2, 0.2, 0.2);
            Part.Parent = v132;
            Part.Transparency = 1;
            local u133 = MotherCocoonFeed:Clone();
            u133.Parent = Part;
            setEmitters(u133, true);
            local Position = u130.Position;
            local v134 = Random_new_ret:NextNumber(-0.5, 0.5);
            local v135 = Random_new_ret:NextNumber(-0.3, 0.6);
            local u136 = Position + Vector3.new(v134, v135, 0);
            local u137 = GameSpeed.Clock();
            local math_max_ret = math.max(0.15, u131 - (i - 1) * 0.09);
            local u138 = nil;
            u138 = RunService.RenderStepped:Connect(function() -- Line: 406
                -- upvalues: GameSpeed (ref), u137 (copy), math_max_ret (copy), u127 (ref), u136 (copy), Part (copy), u138 (ref), setEmitters (ref), u133 (copy)
                local v139 = (GameSpeed.Clock() - u137) / math_max_ret;
                local math_clamp_ret = math.clamp(v139, 0, 1);
                local CFrame_new = CFrame.new;
                local v140 = u136:Lerp(u127.Parent and u127.WorldPosition or u136, math_clamp_ret * math_clamp_ret);
                local v141 = math.sin(math_clamp_ret * 3.141592653589793) * 0.8;
                Part.CFrame = CFrame_new(v140 + Vector3.new(0, v141, 0));

                if math_clamp_ret >= 1 then
                    u138:Disconnect();
                    setEmitters(u133, false);
                    game.Debris:AddItem(Part, 0.5);
                end;
            end);
        end);
        local _ = i;
    end;
end;

function v4.MotherClutchBurst(u142, u143, p144, p145) -- Line: 421
    -- upvalues: FX (copy), GameSpeed (copy), playAt (copy), TweenService (copy), Color3_fromRGB_ret (copy)
    local MotherClutchBurst = FX.Skills:FindFirstChild("MotherClutchBurst");
    local u146;

    if MotherClutchBurst then
        u146 = MotherClutchBurst:FindFirstChild("Burst");
    else
        u146 = MotherClutchBurst;
    end;

    if MotherClutchBurst then
        MotherClutchBurst = MotherClutchBurst:FindFirstChild("Haze");
    end;

    local u147;

    if u143 then
        u147 = u143:FindFirstChild("EggSac");
    else
        u147 = u143;
    end;

    if u147 then
        u147 = u147:FindFirstChild("SacCore");
    end;

    if not (u146 and u147) then
        return;
    end;

    GameSpeed.Delay(p144 or 1.55, function() -- Line: 430
        -- upvalues: u147 (copy), playAt (ref), u142 (copy), u146 (copy), TweenService (ref), GameSpeed (ref), u143 (copy)
        if not u147.Parent then
            return;
        end;

        playAt(u142, u146, CFrame.new(u147.WorldPosition));
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3.fromRGB(180, 230, 100);
        PointLight.Range = 14;
        PointLight.Brightness = 3;
        PointLight.Shadows = false;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = u147.WorldPosition;
        Attachment.Parent = workspace.Terrain;
        PointLight.Parent = Attachment;
        TweenService:Create(PointLight, GameSpeed.TweenInfo(0.5), {
            Brightness = 0
        }):Play();
        game.Debris:AddItem(Attachment, 0.6);

        for _, child in ipairs(u143:GetChildren()) do
            if child:IsA("BasePart") and child:GetAttribute("Group") == "EggSac" then
                child.LocalTransparencyModifier = 1;
            end;
        end;
    end);
    GameSpeed.Delay(p145 or 1.7, function() -- Line: 452
        -- upvalues: u143 (copy), TweenService (ref), GameSpeed (ref), Color3_fromRGB_ret (ref), u142 (copy), MotherClutchBurst (copy)
        if not u143.Parent or u143:GetAttribute("Dead") then
            return;
        end;

        for _, child in ipairs(u143:GetChildren()) do
            if child:IsA("BasePart") and child:GetAttribute("Mat") == "EyeGlow" then
                TweenService:Create(child, GameSpeed.TweenInfo(0.3), {
                    Color = Color3_fromRGB_ret
                }):Play();
            end;
        end;

        u142:MotherFrenzyHaze(u143, MotherClutchBurst);
    end);
end;

function v4.MotherFrenzyHaze(u148, u149, p150) -- Line: 465
    -- upvalues: setEmitters (copy), GameSpeed (copy)
    local v151;

    if u149 then
        v151 = u149:FindFirstChild("Body");
    else
        v151 = u149;
    end;

    if not (p150 and v151) then
        return;
    end;

    u148.MotherHazes = u148.MotherHazes or {};

    if u148.MotherHazes[u149] then
        return;
    end;

    u148.MotherHazes[u149] = true;
    local u152 = p150:Clone();
    u152.Parent = v151;
    setEmitters(u152, true);
    task.spawn(function() -- Line: 478
        -- upvalues: u149 (copy), GameSpeed (ref), setEmitters (ref), u152 (copy), u148 (copy)
        while u149.Parent and not u149:GetAttribute("Dead") do
            GameSpeed.Wait(0.25);
        end;

        setEmitters(u152, false);
        game.Debris:AddItem(u152, 2);
        u148.MotherHazes[u149] = nil;
    end);
end;

function v4.MotherBroodSpawn(p153, p154, p155) -- Line: 488
    -- upvalues: FX (copy), groundUnder (copy), playAt (copy)
    local MotherClutchBurst = FX.Skills:FindFirstChild("MotherClutchBurst");

    if MotherClutchBurst then
        MotherClutchBurst = MotherClutchBurst:FindFirstChild("Spawn");
    end;

    if not (MotherClutchBurst and p155) then
        return;
    end;

    local v156 = groundUnder(p155, { p154 });
    playAt(p153, MotherClutchBurst, CFrame.new(v156));
end;

return v4;
-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = { "PlateA", "PlateB", "PlateC" };
local u2 = {
    Raw = true,
    RawDark = true,
    SkinDark = true
};
local Color3_fromRGB_ret = Color3.fromRGB(196, 240, 255);
local u3 = {
    Brightness = -0.14,
    Contrast = 0.14,
    Saturation = -0.35,
    TintColor = Color3.fromRGB(186, 200, 236)
};
local v4 = {};

local function plateParts(p5, p6) -- Line: 19
    -- upvalues: u1 (copy), u2 (copy)
    local v7 = u1[p6];
    local v8 = {};

    if not (v7 and p5) then
        return v8;
    end;

    for _, child in ipairs(p5:GetChildren()) do
        if child:IsA("BasePart") and (child.Name == v7 or string.sub(child.Name, 1, #v7 + 1) == v7 .. "_") and not u2[child:GetAttribute("Mat")] then
            table.insert(v8, child);
        end;
    end;

    return v8;
end;

local function groundBelow(p9, p10) -- Line: 31
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = p10;
    local v11 = workspace:Raycast(p9 + Vector3.new(0, 2, 0), Vector3.new(0, -40, 0), RaycastParams_new_ret);

    if v11 then
        v11 = v11.Position.Y;
    end;

    return v11;
end;

local function ignoreList(p12) -- Line: 39
    local v13 = {};

    for _, v in ipairs({ "Enemies", "Players", "IgnoreFolder" }) do
        local v14 = workspace:FindFirstChild(v);

        if v14 then
            table.insert(v13, v14);
        end;
    end;

    if p12 then
        table.insert(v13, p12);
    end;

    return v13;
end;

local function burst(p15, p16, p17) -- Line: 53
    if not p16 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p17;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v18 = p16:Clone();

    for _, child in ipairs(v18:GetChildren()) do
        if child:IsA("Sound") then
            child:Destroy();
        end;
    end;

    v18.Parent = Part;

    for _, descendant in ipairs(v18:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(descendant:GetAttribute("EmitCount") or 6);
        end;
    end;

    for _, child in ipairs(p16:GetChildren()) do
        if child:IsA("Sound") then
            p15:PlaySkillSound(child, Part);
        end;
    end;

    game:GetService("Debris"):AddItem(Part, 4);
end;

local function skillTemplate(p19, p20) -- Line: 84
    -- upvalues: FX (copy)
    local v21 = FX.Skills:FindFirstChild(p19);

    if v21 then
        v21 = v21:FindFirstChild(p20);
    end;

    return v21;
end;

local function fling(u22, u23, u24, u25, u26, u27, u28) -- Line: 89
    -- upvalues: GameSpeed (copy), RunService (copy)
    local Position = u23.Position;
    local u29 = 0;
    local u30 = false;
    local u31 = false;
    local u32 = nil;
    local u33 = GameSpeed.Clock();
    local u34 = nil;
    u34 = RunService.RenderStepped:Connect(function() -- Line: 97
        -- upvalues: GameSpeed (ref), u33 (ref), u31 (ref), u24 (ref), Position (ref), u29 (ref), u25 (ref), u27 (copy), u30 (ref), u32 (ref), u26 (copy), u23 (copy), u22 (copy), u34 (ref), u28 (copy)
        local v35 = GameSpeed.Clock();
        local math_min_ret = math.min(v35 - u33, 0.1);
        u33 = v35;

        if not u31 then
            u24 = u24 - Vector3.new(0, math_min_ret * 80, 0);
            Position = Position + u24 * math_min_ret;
            u29 = u29 + u25 * math_min_ret;

            if u27 and (Position.Y < u27 and u24.Y < 0) then
                Position = Vector3.new(Position.X, u27, Position.Z);

                if u30 then
                    u31 = true;
                    u32 = v35;
                else
                    u30 = true;
                    u24 = Vector3.new(u24.X * 0.35, -u24.Y * 0.28, u24.Z * 0.35);
                    u25 = u25 * 0.4;
                end;
            end;
        end;

        local v36 = CFrame.new(Position) * CFrame.fromAxisAngle(u26, u29) * u23.Rotation;

        for _, v in ipairs(u22) do
            if v.Part.Parent then
                v.Part.CFrame = v36 * v.Offset;
            end;
        end;

        if u31 and v35 - u32 > 0.7 then
            u34:Disconnect();
            u28();
        end;
    end);

    return u34;
end;

local function cloneChunk(p37, p38, p39) -- Line: 131
    local Model = Instance.new("Model");
    Model.Name = p39;
    local v40 = {};

    for _, v in ipairs(p37) do
        local v41 = v:Clone();
        v41:ClearAllChildren();
        v41.Anchored = true;
        v41.CanCollide = false;
        v41.CanQuery = false;
        v41.CanTouch = false;
        v41.Transparency = 0;
        v41.CFrame = v.CFrame;
        v41.Parent = Model;
        local v42 = {
            Part = v41,
            Offset = p38:ToObjectSpace(v.CFrame)
        };
        table.insert(v40, v42);
    end;

    Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Model, v40;
end;

local function fadeOut(p43) -- Line: 151
    -- upvalues: TweenService (copy), GameSpeed (copy)
    for _, child in ipairs(p43:GetChildren()) do
        if child:IsA("BasePart") then
            TweenService:Create(child, GameSpeed.TweenInfo(0.5), {
                Transparency = 1
            }):Play();
        end;
    end;

    game:GetService("Debris"):AddItem(p43, GameSpeed.Time(0.5) + 0.1);
end;

function v4.RootmawPlateHit(p44, p45, p46, p47) -- Line: 160
    -- upvalues: u1 (copy), burst (copy), FX (copy)
    if p45 then
        p45 = p45:FindFirstChild(u1[p46] .. "Top", true);
    end;

    if p45 and p45:IsA("Attachment") then
        local RootmawOre = FX.Skills:FindFirstChild("RootmawOre");

        if RootmawOre then
            RootmawOre = RootmawOre:FindFirstChild("Hit");
        end;

        burst(p44, RootmawOre, p45.WorldCFrame);
    end;
end;

function v4.RootmawPlateBreak(p48, p49, p50) -- Line: 167
    -- upvalues: plateParts (copy), u1 (copy), cloneChunk (copy), burst (copy), FX (copy), ignoreList (copy), fadeOut (copy), GameSpeed (copy), RunService (copy)
    local v51;

    if p49 then
        v51 = p49:FindFirstChild("HumanoidRootPart");
    else
        v51 = p49;
    end;

    local v52 = plateParts(p49, p50);

    if not v51 or #v52 == 0 then
        return;
    end;

    local CFrame2 = (p49:FindFirstChild(u1[p50]) or v52[1]).CFrame;
    local u53, u54 = cloneChunk(v52, CFrame2, "RootmawPlateDebris");

    for _, v in ipairs(v52) do
        v.Transparency = 1;
    end;

    local v55 = p49:FindFirstChild(u1[p50] .. "Top", true);
    local RootmawOre = FX.Skills:FindFirstChild("RootmawOre");
    local v56 = RootmawOre and RootmawOre:FindFirstChild("Break");
    burst(p48, v56, v55 and v55.WorldCFrame or CFrame2);
    local v57 = math.random() < 0.5 and -1 or 1;
    local v58 = Vector3.new(0, 30, 0) + v51.CFrame.RightVector * v57 * math.random(8, 12) - v51.CFrame.LookVector * math.random(2, 5);
    local Unit = (v51.CFrame.LookVector * v57 + Vector3.new(0, 0.3, 0)).Unit;
    local v59 = CFrame2.Position + v58 * Vector3.new(0.9, 0, 0.9);
    local v60 = ignoreList(u53);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v60;
    local u61 = workspace:Raycast(v59 + Vector3.new(0, 2, 0), Vector3.new(0, -40, 0), RaycastParams_new_ret);

    if u61 then
        u61 = u61.Position.Y;
    end;

    local u62 = v58;
    local u63 = 9.42477796076938 * v57;

    if u61 then
        u61 = u61 + 0.6;
    end;

    local function u64() -- Line: 183
        -- upvalues: fadeOut (ref), u53 (copy)
        fadeOut(u53);
    end;

    local Position = CFrame2.Position;
    local u65 = 0;
    local u66 = false;
    local u67 = false;
    local u68 = nil;
    local u69 = GameSpeed.Clock();
    local u70 = nil;
    u70 = RunService.RenderStepped:Connect(function() -- Line: 97
        -- upvalues: GameSpeed (ref), u69 (ref), u67 (ref), u62 (ref), Position (ref), u65 (ref), u63 (ref), u61 (copy), u66 (ref), u68 (ref), Unit (copy), CFrame2 (copy), u54 (copy), u70 (ref), u64 (copy)
        local v71 = GameSpeed.Clock();
        local math_min_ret = math.min(v71 - u69, 0.1);
        u69 = v71;

        if not u67 then
            u62 = u62 - Vector3.new(0, math_min_ret * 80, 0);
            Position = Position + u62 * math_min_ret;
            u65 = u65 + u63 * math_min_ret;

            if u61 and (Position.Y < u61 and u62.Y < 0) then
                Position = Vector3.new(Position.X, u61, Position.Z);

                if u66 then
                    u67 = true;
                    u68 = v71;
                else
                    u66 = true;
                    u62 = Vector3.new(u62.X * 0.35, -u62.Y * 0.28, u62.Z * 0.35);
                    u63 = u63 * 0.4;
                end;
            end;
        end;

        local v72 = CFrame.new(Position) * CFrame.fromAxisAngle(Unit, u65) * CFrame2.Rotation;

        for _, v in ipairs(u54) do
            if v.Part.Parent then
                v.Part.CFrame = v72 * v.Offset;
            end;
        end;

        if u67 and v71 - u68 > 0.7 then
            u70:Disconnect();
            u64();
        end;
    end);
end;

function v4.RootmawPlateRegrow(p73, p74, p75) -- Line: 188
    -- upvalues: plateParts (copy), u1 (copy), burst (copy), FX (copy), Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy)
    local v76 = plateParts(p74, p75);

    if p74 then
        p74 = p74:FindFirstChild(u1[p75]);
    end;

    if p74 then
        local RootmawOre = FX.Skills:FindFirstChild("RootmawOre");

        if RootmawOre then
            RootmawOre = RootmawOre:FindFirstChild("Regrow");
        end;

        burst(p73, RootmawOre, p74.CFrame);
    end;

    for _, v in ipairs(v76) do
        local Color = v.Color;
        v.Color = Color3_fromRGB_ret;
        TweenService:Create(v, GameSpeed.TweenInfo(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Color = Color
        }):Play();
    end;
end;

function v4.RootmawLightsOut(u77, u78, p79) -- Line: 201
    -- upvalues: GameSpeed (copy), burst (copy), FX (copy), ignoreList (copy), fadeOut (copy), RunService (copy)
    GameSpeed.Delay(p79 or 0, function() -- Line: 202
        -- upvalues: u78 (copy), burst (ref), u77 (copy), FX (ref), ignoreList (ref), fadeOut (ref), GameSpeed (ref), RunService (ref)
        local v80 = u78 and u78:FindFirstChild("Lantern_Glass");

        if not (v80 and v80.Parent) then
            return;
        end;

        local CFrame2 = v80.CFrame;
        local RootmawLightsOut = FX.Skills:FindFirstChild("RootmawLightsOut");

        if RootmawLightsOut then
            RootmawLightsOut = RootmawLightsOut:FindFirstChild("Shatter");
        end;

        burst(u77, RootmawLightsOut, CFrame2);

        for i = 1, 7 do
            local Part = Instance.new("Part");
            Part.Name = "LanternShard";
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Glass;
            Part.Color = v80.Color;
            Part.Transparency = 0.2;
            local v81 = math.random(5, 11) / 100;
            local v82 = math.random(5, 14) / 100;
            Part.Size = Vector3.new(v81, v82, 0.03);
            Part.CFrame = CFrame2;
            Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local v83 = i / 7 * 3.141592653589793 * 2;
            local v84 = math.cos(v83) * math.random(6, 11);
            local math_random_ret = math.random(8, 16);
            local v85 = math.sin(v83) * math.random(6, 11);
            local Vector3_new_ret = Vector3.new(v84, math_random_ret, v85);
            local v86 = math.random() - 0.5;
            local v87 = math.random() - 0.5;
            local v88 = math.random() - 0.5;
            local Vector3_new_ret2 = Vector3.new(v86, v87, v88);
            local u89 = Vector3_new_ret2.Magnitude > 0.01 and Vector3_new_ret2.Unit or Vector3.new(0, 1, 0);
            local Position = CFrame2.Position;
            local v90 = ignoreList(Part);
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = v90;
            local v91 = workspace:Raycast(Position + Vector3.new(0, 2, 0), Vector3.new(0, -40, 0), RaycastParams_new_ret);
            local u92 = v91 and v91.Position.Y;
            local Model = Instance.new("Model");
            Part.Parent = Model;
            Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local u93 = {
                {
                    Part = Part,
                    Offset = CFrame.new()
                }
            };
            local u94 = Vector3_new_ret;
            local math_random_ret2 = math.random(600, 1100);
            local math_rad_ret = math.rad(math_random_ret2);

            if u92 then
                u92 = u92 + 0.03;
            end;

            local function u95() -- Line: 229
                -- upvalues: fadeOut (ref), Model (copy)
                fadeOut(Model);
            end;

            local Position2 = CFrame2.Position;
            local u96 = 0;
            local u97 = false;
            local u98 = false;
            local u99 = nil;
            local u100 = GameSpeed.Clock();
            local u101 = nil;
            u101 = RunService.RenderStepped:Connect(function() -- Line: 97
                -- upvalues: GameSpeed (ref), u100 (ref), u98 (ref), u94 (ref), Position2 (ref), u96 (ref), math_rad_ret (ref), u92 (copy), u97 (ref), u99 (ref), u89 (copy), CFrame2 (copy), u93 (copy), u101 (ref), u95 (copy)
                local v102 = GameSpeed.Clock();
                local math_min_ret = math.min(v102 - u100, 0.1);
                u100 = v102;

                if not u98 then
                    u94 = u94 - Vector3.new(0, math_min_ret * 80, 0);
                    Position2 = Position2 + u94 * math_min_ret;
                    u96 = u96 + math_rad_ret * math_min_ret;

                    if u92 and (Position2.Y < u92 and u94.Y < 0) then
                        Position2 = Vector3.new(Position2.X, u92, Position2.Z);

                        if u97 then
                            u98 = true;
                            u99 = v102;
                        else
                            u97 = true;
                            u94 = Vector3.new(u94.X * 0.35, -u94.Y * 0.28, u94.Z * 0.35);
                            math_rad_ret = math_rad_ret * 0.4;
                        end;
                    end;
                end;

                local v103 = CFrame.new(Position2) * CFrame.fromAxisAngle(u89, u96) * CFrame2.Rotation;

                for _, v in ipairs(u93) do
                    if v.Part.Parent then
                        v.Part.CFrame = v103 * v.Offset;
                    end;
                end;

                if u98 and v102 - u99 > 0.7 then
                    u101:Disconnect();
                    u95();
                end;
            end);
            local _ = i;
        end;
    end);
end;

function v4.RootmawDarken(u104, u105) -- Line: 236
    -- upvalues: Lighting (copy), TweenService (copy), u3 (copy)
    if u104.RootmawDark then
        return;
    end;

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "RootmawDark";
    ColorCorrectionEffect.Parent = Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), u3):Play();
    u104.RootmawDark = ColorCorrectionEffect;
    task.spawn(function() -- Line: 243
        -- upvalues: u105 (copy), ColorCorrectionEffect (copy), u104 (copy), TweenService (ref)
        while u105.Parent and (not u105:GetAttribute("Dead") and ColorCorrectionEffect.Parent) do
            task.wait(0.25);
        end;

        if u104.RootmawDark == ColorCorrectionEffect then
            u104.RootmawDark = nil;
        end;

        local v106 = TweenService:Create(ColorCorrectionEffect, TweenInfo.new(2.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Brightness = 0,
            Contrast = 0,
            Saturation = 0,
            TintColor = Color3.new(1, 1, 1)
        });
        v106:Play();
        v106.Completed:Connect(function() -- Line: 252
            -- upvalues: ColorCorrectionEffect (ref)
            ColorCorrectionEffect:Destroy();
        end);
    end);
end;

function v4.RootmawBroodDig(p107, p108, p109) -- Line: 258
    -- upvalues: burst (copy), FX (copy)
    if typeof(p109) ~= "Vector3" then
        return;
    end;

    local RootmawCallBrood = FX.Skills:FindFirstChild("RootmawCallBrood");

    if RootmawCallBrood then
        RootmawCallBrood = RootmawCallBrood:FindFirstChild("Dig");
    end;

    burst(p107, RootmawCallBrood, CFrame.new(p109));
end;

function v4.RootmawWatch(u110) -- Line: 263
    local Enemies = workspace:WaitForChild("Enemies");

    local function watch(u111) -- Line: 265
        -- upvalues: u110 (copy)
        if not u111:IsA("Model") then
            return;
        end;

        local function check() -- Line: 267
            -- upvalues: u111 (copy), u110 (ref)
            if u111:GetAttribute("LightsOut") and not u111:GetAttribute("Dead") then
                u110:RootmawDarken(u111);
            end;
        end;

        u111:GetAttributeChangedSignal("LightsOut"):Connect(check);

        if u111:GetAttribute("LightsOut") and not u111:GetAttribute("Dead") then
            u110:RootmawDarken(u111);
        end;
    end;

    Enemies.ChildAdded:Connect(watch);

    for _, child in ipairs(Enemies:GetChildren()) do
        watch(child);
    end;
end;

return v4;
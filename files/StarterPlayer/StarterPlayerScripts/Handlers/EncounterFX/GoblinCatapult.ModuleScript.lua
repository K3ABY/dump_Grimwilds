-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local v1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});

local function ignoreFolder() -- Line: 18
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function restOf(p3) -- Line: 22
    -- upvalues: u2 (copy)
    if not u2[p3] then
        u2[p3] = p3:GetPivot();
    end;

    return u2[p3];
end;

local function swing(p4, p5, p6, p7, p8, p9) -- Line: 29
    -- upvalues: u2 (copy), TweenService (copy), RunService (copy)
    if not u2[p4] then
        u2[p4] = p4:GetPivot();
    end;

    local v10 = u2[p4];
    local os_clock_ret = os.clock();
    local math_max_ret = math.max(p7, 0.01);

    while true do
        local v11 = (os.clock() - os_clock_ret) / math_max_ret;
        local math_clamp_ret = math.clamp(v11, 0, 1);
        local Value = TweenService:GetValue(math_clamp_ret, p8, p9);
        local v12 = p5 + (p6 - p5) * Value;

        if p4.Parent then
            p4:PivotTo(v10 * CFrame.Angles(math.rad(v12), 0, 0));
        end;

        if math_clamp_ret >= 1 then
            return;
        end;

        RunService.RenderStepped:Wait();
    end;
end;

local function playSound(p13, p14, p15) -- Line: 45
    -- upvalues: FX (copy), Debris (copy)
    local BridgeTrollBoulder = FX.Skills:FindFirstChild("BridgeTrollBoulder");

    if BridgeTrollBoulder then
        BridgeTrollBoulder = BridgeTrollBoulder:FindFirstChild(p14);
    end;

    if BridgeTrollBoulder then
        BridgeTrollBoulder = BridgeTrollBoulder:FindFirstChild(p13);
    end;

    if BridgeTrollBoulder and (BridgeTrollBoulder:IsA("Sound") and p15) then
        local v16 = BridgeTrollBoulder:Clone();
        v16.Parent = p15;
        v16:Play();
        Debris:AddItem(v16, 4);
    end;
end;

local function setShown(p17, p18) -- Line: 57
    if not p17 then
        return;
    end;

    for _, descendant in p17:GetDescendants() do
        if descendant:IsA("BasePart") then
            if p18 then
                descendant.LocalTransparencyModifier = 0;
            else
                descendant.LocalTransparencyModifier = 1;
            end;
        end;
    end;
end;

local function shatter(p19, p20, p21) -- Line: 70
    -- upvalues: Random_new_ret (copy), GameSpeed (copy), TweenService (copy), Debris (copy)
    for i = 1, 9 do
        local Part = Instance.new("Part");
        Part.Name = "CatapultShard";
        local v22 = Random_new_ret:NextNumber(0.3, 0.75);
        local v23 = v22 * Random_new_ret:NextNumber(0.6, 1);
        local v24 = v22 * Random_new_ret:NextNumber(0.6, 1.2);
        Part.Size = Vector3.new(v22, v23, v24);
        Part.Color = p19[Random_new_ret:NextInteger(1, (math.max(#p19, 1)))] or Color3.fromRGB(122, 118, 110);
        Part.Material = Enum.Material.Slate;
        local CFrame_new = CFrame.new;
        local v25 = Random_new_ret:NextNumber(-0.6, 0.6);
        local v26 = Random_new_ret:NextNumber(-0.3, 0.6);
        Part.CFrame = CFrame_new(p20 + Vector3.new(v25, v26, Random_new_ret:NextNumber(-0.6, 0.6))) * CFrame.Angles(Random_new_ret:NextNumber(0, 6), Random_new_ret:NextNumber(0, 6), Random_new_ret:NextNumber(0, 6));
        Part.CanCollide = true;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v27 = Random_new_ret:NextNumber(-1, 1);
        local Vector3_new_ret = Vector3.new(v27, 0, Random_new_ret:NextNumber(-1, 1));
        local v28 = (p21 * 0.6 + Vector3_new_ret).Unit * Random_new_ret:NextNumber(8, 16);
        local v29 = Random_new_ret:NextNumber(8, 15);
        Part.AssemblyLinearVelocity = v28 + Vector3.new(0, v29, 0);
        local v30 = Random_new_ret:NextNumber(-12, 12);
        local v31 = Random_new_ret:NextNumber(-12, 12);
        Part.AssemblyAngularVelocity = Vector3.new(v30, v31, Random_new_ret:NextNumber(-12, 12));
        GameSpeed.Delay(Random_new_ret:NextNumber(1.2, 1.8), function() -- Line: 87
            -- upvalues: Part (copy), TweenService (ref), GameSpeed (ref)
            if Part.Parent then
                TweenService:Create(Part, GameSpeed.TweenInfo(0.5), {
                    Transparency = 1
                }):Play();
            end;
        end);
        Debris:AddItem(Part, 2.6);
        local _ = i;
    end;
end;

local function projectileFrom(p32) -- Line: 96
    -- upvalues: FX (copy)
    local v33;

    if p32 then
        v33 = p32:Clone();
    else
        v33 = FX.Skills:FindFirstChild("BridgeTrollBoulder");

        if v33 then
            v33 = v33:FindFirstChild("TrollBoulder");
        end;

        if v33 then
            v33 = v33:Clone();
        end;

        if v33 then
            v33:ScaleTo(0.8);
        end;
    end;

    if not v33 then
        return nil;
    end;

    for _, descendant in v33:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
            descendant:Destroy();
        end;
    end;

    return v33;
end;

local function launch(p34, u35, p36, p37, u38) -- Line: 123
    -- upvalues: projectileFrom (copy), FX (copy), RunService (copy), Debris (copy), shatter (copy)
    if p36 then
        p36 = p36:FindFirstChild("Torso") or (p36:FindFirstChild("UpperTorso") or p36:FindFirstChild("HumanoidRootPart"));
    end;

    local u39;

    if p36 then
        u39 = projectileFrom(p34);
    else
        u39 = p36;
    end;

    if not u39 then
        return;
    end;

    local Rotation = u39:GetPivot().Rotation;
    u39:PivotTo(CFrame.new(u35) * Rotation);
    u39.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u40 = {};

    for _, descendant in u39:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(u40, descendant.Color);
        end;
    end;

    local BridgeTrollBoulder = FX.Skills:FindFirstChild("BridgeTrollBoulder");

    if BridgeTrollBoulder then
        BridgeTrollBoulder = BridgeTrollBoulder:FindFirstChild("Trail");
    end;

    local u41;

    if BridgeTrollBoulder and u39.PrimaryPart then
        u41 = BridgeTrollBoulder:Clone();
        u41.Parent = u39.PrimaryPart;

        for _, child in u41:GetChildren() do
            if child:IsA("ParticleEmitter") then
                child.Enabled = true;
            end;
        end;
    else
        u41 = nil;
    end;

    local Position = p36.Position;
    local v42 = (Position - u35).Unit:Cross(Vector3.new(0, 1, 0));
    local u43 = v42.Magnitude < 0.1 and Vector3.new(1, 0, 0) or v42;
    local os_clock_ret = os.clock();
    local math_max_ret = math.max(p37, 0.05);
    local u44 = nil;
    u44 = RunService.Heartbeat:Connect(function() -- Line: 156
        -- upvalues: os_clock_ret (copy), math_max_ret (copy), u35 (copy), Position (copy), u38 (copy), u39 (copy), u43 (ref), Rotation (copy), u44 (ref), u41 (ref), Debris (ref), shatter (ref), u40 (copy)
        local v45 = (os.clock() - os_clock_ret) / math_max_ret;
        local math_clamp_ret = math.clamp(v45, 0, 1);
        local v46 = u35:Lerp(Position, math_clamp_ret) + Vector3.new(0, u38 * 4 * math_clamp_ret * (1 - math_clamp_ret), 0);

        if u39.Parent then
            u39:PivotTo(CFrame.new(v46) * CFrame.fromAxisAngle(u43.Unit, -math_clamp_ret * 3.141592653589793 * 3) * Rotation);
        end;

        if math_clamp_ret >= 1 then
            u44:Disconnect();

            if u41 then
                for _, child in u41:GetChildren() do
                    if child:IsA("ParticleEmitter") then
                        child.Enabled = false;
                    end;
                end;

                local WorldCFrame = u41.WorldCFrame;
                u41.Parent = workspace.Terrain;
                u41.WorldCFrame = WorldCFrame;
                Debris:AddItem(u41, 1.5);
            end;

            u39:Destroy();
            shatter(u40, Position, ((Position - u35) * Vector3.new(1, 0, 1)).Unit);
        end;
    end);
end;

function v1.CatapultShot(p47, p48, p49, p50, p51) -- Line: 181
    -- upvalues: GameSpeed (copy), swing (copy), playSound (copy), launch (copy)
    local v52;

    if p47 then
        v52 = p47:FindFirstChild("Arm");
    else
        v52 = p47;
    end;

    if not v52 then
        return;
    end;

    local v53 = v52:GetAttribute("SwingAngle") or 150;
    local Stone = v52:FindFirstChild("Stone");
    local v54 = GameSpeed.Time(p49);
    local v55 = GameSpeed.Time(p50);
    swing(v52, 0, -9, v54 * 0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    playSound("TrollThrow", "Hurl", p47.PrimaryPart);
    swing(v52, -9, v53, v54 * 0.30000000000000004, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local v56 = Stone and Stone:GetPivot().Position or v52:GetPivot().Position;

    if Stone then
        for _, descendant in Stone:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 1;
            end;
        end;
    end;

    for _, v in ipairs(p48 or {}) do
        launch(Stone, v56, v, v55, p51 or 16);
    end;

    task.wait(v55 + GameSpeed.Time(0.4));
    swing(v52, v53, 0, GameSpeed.Time(1.4), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);

    if not Stone then
        return;
    end;

    for _, descendant in Stone:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 0;
        end;
    end;
end;

function v1.CatapultIdle(p57) -- Line: 201
    -- upvalues: TweenService (copy)
    if p57 then
        p57 = p57:FindFirstChild("Flag");
    end;

    if not p57 then
        return;
    end;

    for _, v in p57:IsA("BasePart") and { p57 } or p57:GetDescendants() do
        if v:IsA("BasePart") then
            TweenService:Create(v, TweenInfo.new(0.6), {
                Transparency = 1
            }):Play();
        end;
    end;
end;

return v1;
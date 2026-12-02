-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local FX = ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(226, 92, 64);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 196, 150);
local Color3_fromRGB_ret3 = Color3.fromRGB(128, 120, 108);
local Color3_fromRGB_ret4 = Color3.fromRGB(92, 86, 78);
local u1 = {};

local function folder() -- Line: 15
    local RedCairnFX = workspace:FindFirstChild("RedCairnFX");

    if not RedCairnFX then
        RedCairnFX = Instance.new("Folder");
        RedCairnFX.Name = "RedCairnFX";
        RedCairnFX.Archivable = false;
        RedCairnFX.Parent = workspace;
    end;

    return RedCairnFX;
end;

local function find(p2) -- Line: 26
    -- upvalues: FX (copy)
    local v3 = FX;

    for _, v in string.split(p2, ".") do
        if v3 then
            v3 = v3:FindFirstChild(v);
        end;
    end;

    return v3;
end;

local function sound(p4, p5, p6, p7) -- Line: 34
    -- upvalues: find (copy), Debris (copy)
    local v8 = find(p4);

    if not (v8 and v8:IsA("Sound")) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p5;
    local v9 = v8:Clone();
    v9.Volume = p6 or v9.Volume;
    v9.PlaybackSpeed = p7 or v9.PlaybackSpeed;
    v9.Parent = Attachment;
    v9:Play();
    Debris:AddItem(Attachment, (v9.TimeLength > 0 and (v9.TimeLength or 4) or 4) / math.max(v9.PlaybackSpeed, 0.1) + 1);
end;

local function emit(p10, p11, p12) -- Line: 49
    -- upvalues: find (copy), Debris (copy)
    local v13 = find(p10);

    if not (v13 and v13:IsA("Attachment")) then
        return;
    end;

    local v14 = v13:Clone();
    v14.Parent = workspace.Terrain;
    v14.WorldPosition = p11;
    local v15 = 0;

    for _, descendant in v14:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local v16 = (descendant:GetAttribute("EmitCount") or 6) * (p12 or 1);
            local math_round_ret = math.round(v16);
            descendant:Emit((math.max(1, math_round_ret)));
            v15 = math.max(v15, descendant.Lifetime.Max);
        end;
    end;

    Debris:AddItem(v14, v15 + 1);
end;

local function disc(p17, p18, p19, p20, p21) -- Line: 65
    local Part = Instance.new("Part");
    Part.Name = p17;
    Part.Shape = Enum.PartType.Cylinder;
    Part.Material = Enum.Material.Neon;
    Part.Color = p18;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.06, p19, p19);
    Part.CFrame = CFrame.new(p21 + Vector3.new(0, 0.08, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part.Transparency = p20;
    local RedCairnFX = workspace:FindFirstChild("RedCairnFX");

    if not RedCairnFX then
        RedCairnFX = Instance.new("Folder");
        RedCairnFX.Name = "RedCairnFX";
        RedCairnFX.Archivable = false;
        RedCairnFX.Parent = workspace;
    end;

    Part.Parent = RedCairnFX;

    return Part;
end;

local function rock(p22) -- Line: 79
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local Model = Instance.new("Model");
    Model.Name = "CairnRock";
    local Part = Instance.new("Part");
    Part.Name = "Core";
    Part.Material = Enum.Material.Limestone;
    Part.Color = Color3_fromRGB_ret3;
    Part.Size = Vector3.new(1.7, 1.4, 1.5);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CFrame = CFrame.new(p22);
    Part.Parent = Model;
    local v23 = Part:Clone();
    v23.Name = "Chip";
    v23.Color = Color3_fromRGB_ret4;
    v23.Material = Enum.Material.Slate;
    v23.Size = Vector3.new(1.2, 1.1, 1.3);
    v23.CFrame = Part.CFrame * CFrame.new(0.35, 0.2, -0.2) * CFrame.Angles(0.5, 0.8, 0.3);
    v23.Parent = Model;
    Model.PrimaryPart = Part;
    local RedCairnFX = workspace:FindFirstChild("RedCairnFX");

    if not RedCairnFX then
        RedCairnFX = Instance.new("Folder");
        RedCairnFX.Name = "RedCairnFX";
        RedCairnFX.Archivable = false;
        RedCairnFX.Parent = workspace;
    end;

    Model.Parent = RedCairnFX;

    return Model;
end;

function u1.CairnRock(u24, u25, p26, p27) -- Line: 102
    -- upvalues: disc (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), sound (copy), rock (copy), RunService (copy), emit (copy), Debris (copy)
    if typeof(u24) ~= "Vector3" or typeof(u25) ~= "Vector3" then
        return;
    end;

    local v28 = tonumber(p26) or 1;
    local math_max_ret = math.max(v28, 0.2);
    local v29 = tonumber(p27) or 4;
    local u30 = disc("RockRing", Color3_fromRGB_ret, v29 * 2, 0.5, u25);
    local u31 = disc("RockFill", Color3_fromRGB_ret2, 0.4, 0.55, u25);
    TweenService:Create(u31, TweenInfo.new(math_max_ret, Enum.EasingStyle.Linear), {
        Transparency = 0.35,
        Size = Vector3.new(0.07, v29 * 2 - 0.4, v29 * 2 - 0.4)
    }):Play();
    TweenService:Create(u30, TweenInfo.new(math_max_ret * 0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Transparency = 0.15
    }):Play();
    sound("Sounds.BrawlWhoosh", u24, 0.5, 0.8);
    local u32 = rock(u24);
    local CFrame_Angles_ret = CFrame.Angles(math.random() * 6, math.random() * 6, math.random() * 6);
    local math_max_ret2 = math.max(8, (u25 - u24).Magnitude * 0.3);
    local os_clock_ret = os.clock();
    local u33 = nil;
    u33 = RunService.Heartbeat:Connect(function() -- Line: 116
        -- upvalues: os_clock_ret (copy), math_max_ret (ref), u24 (copy), u25 (copy), math_max_ret2 (copy), CFrame_Angles_ret (ref), u32 (copy), u33 (ref), emit (ref), sound (ref), u30 (copy), u31 (copy), TweenService (ref), Debris (ref)
        local v34 = (os.clock() - os_clock_ret) / math_max_ret;
        local math_clamp_ret = math.clamp(v34, 0, 1);
        local v35 = u24:Lerp(u25, math_clamp_ret) + Vector3.new(0, math_max_ret2 * 4 * math_clamp_ret * (1 - math_clamp_ret), 0);
        CFrame_Angles_ret = CFrame_Angles_ret * CFrame.Angles(0.21, 0.13, 0.08);

        if u32.Parent then
            u32:PivotTo(CFrame.new(v35) * CFrame_Angles_ret);
        end;

        if math_clamp_ret >= 1 then
            u33:Disconnect();
            u32:Destroy();
            emit("Combat.DodgeDust", u25 + Vector3.new(0, 0.4, 0), 1.6);
            emit("OreHit", u25 + Vector3.new(0, 0.5, 0), 1);
            sound("Sounds.BluntThud", u25, 0.8, 0.75);
            sound("Sounds.PickImpact2", u25, 0.55, 0.7);

            for _, v in { u30, u31 } do
                TweenService:Create(v, TweenInfo.new(0.25), {
                    Transparency = 1
                }):Play();
                Debris:AddItem(v, 0.3);
            end;
        end;
    end);
end;

function u1.CairnRockHit(p36, p37, p38, p39, p40) -- Line: 138
    -- upvalues: sound (copy), Players (copy), u1 (copy)
    local v41;

    if typeof(p36) == "Instance" then
        v41 = p36:IsA("Player") and p36.Character;
    else
        v41 = false;
    end;

    if not v41 then
        return;
    end;

    local v42 = typeof(p37) == "Vector3" and p37 and p37 or Vector3.new(0, 0, 1);
    local v43 = v41:FindFirstChild("Torso") or v41:FindFirstChild("HumanoidRootPart");

    if v43 then
        sound("Sounds.BluntThud", v43.Position, 1, 0.9);
    end;

    if p36 ~= Players.LocalPlayer then
        return;
    end;

    local u44 = v41:FindFirstChildOfClass("Humanoid");
    local HumanoidRootPart = v41:FindFirstChild("HumanoidRootPart");

    if not (u44 and HumanoidRootPart) then
        return;
    end;

    u44:ChangeState(Enum.HumanoidStateType.Physics);
    HumanoidRootPart.AssemblyLinearVelocity = v42 * (p38 or 24) + Vector3.new(0, p39 or 16, 0);
    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(v42.Z, 0, -v42.X) * 7;
    local u45 = {};
    u1.Throw = u45;
    task.delay(p40 or 1.2, function() -- Line: 155
        -- upvalues: u1 (ref), u45 (copy), u44 (copy)
        if u1.Throw == u45 then
            u1.Throw = nil;

            if u44.Parent then
                u44:ChangeState(Enum.HumanoidStateType.GettingUp);
            end;
        end;
    end);
end;

return u1;
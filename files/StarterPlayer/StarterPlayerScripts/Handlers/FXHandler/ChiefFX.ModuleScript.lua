-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local FX = ReplicatedStorage:WaitForChild("Storage"):WaitForChild("FX");
local v1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});

local function loopTemplate(p3, p4, p5) -- Line: 12
    -- upvalues: FX (copy)
    local v6 = FX.Skills:FindFirstChild(p3);

    if v6 then
        v6 = v6:FindFirstChild(p4);
    end;

    if v6 then
        v6 = v6:FindFirstChild(p5);
    end;

    return v6;
end;

function v1.ChiefLoop(p7, p8, p9, p10, p11) -- Line: 18
    -- upvalues: u2 (copy)
    u2[p8] = u2[p8] or {};
    local v12 = u2[p8][p9];

    if not p11 or v12 then
        if not p11 and v12 then
            u2[p8][p9] = nil;

            for _, descendant in ipairs(v12:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") or descendant:IsA("Light") then
                    descendant.Enabled = false;
                end;
            end;

            game.Debris:AddItem(v12, 1.5);
        end;

        return;
    end;

    local HumanoidRootPart = p8:FindFirstChild("HumanoidRootPart");

    if not (HumanoidRootPart and p10) then
        return;
    end;

    local v13 = p10:Clone();

    for _, descendant in ipairs(v13:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = true;
        end;
    end;

    local Attribute = p10:GetAttribute("Attach");

    if Attribute then
        Attribute = p8:FindFirstChild(Attribute, true);
    end;

    if Attribute and (Attribute:IsA("Attachment") and (Attribute.Parent and Attribute.Parent:IsA("BasePart"))) then
        v13.Parent = Attribute.Parent;
        v13.CFrame = Attribute.CFrame * p10.CFrame;
    else
        v13.Parent = HumanoidRootPart;
    end;

    u2[p8][p9] = v13;
end;

function v1.ChiefSync(p14, p15) -- Line: 50
    -- upvalues: FX (copy)
    local v16 = p15:GetAttribute("Dead") == true;
    local ChiefTakeThem = FX.Skills:FindFirstChild("ChiefTakeThem");

    if ChiefTakeThem then
        ChiefTakeThem = ChiefTakeThem:FindFirstChild("Mark");
    end;

    if ChiefTakeThem then
        ChiefTakeThem = ChiefTakeThem:FindFirstChild("Aura");
    end;

    local v17;

    if p15:GetAttribute("Hunted") == true then
        v17 = not v16;
    else
        v17 = false;
    end;

    p14:ChiefLoop(p15, "Hunted", ChiefTakeThem, v17);
    local ChiefRiposte = FX.Skills:FindFirstChild("ChiefRiposte");

    if ChiefRiposte then
        ChiefRiposte = ChiefRiposte:FindFirstChild("Stance");
    end;

    if ChiefRiposte then
        ChiefRiposte = ChiefRiposte:FindFirstChild("Edge");
    end;

    local v18;

    if p15:GetAttribute("Riposting") == true then
        v18 = not v16;
    else
        v18 = false;
    end;

    p14:ChiefLoop(p15, "Riposting", ChiefRiposte, v18);
end;

function v1.ChiefVault(u19, u20) -- Line: 56
    -- upvalues: RunService (copy)
    local v21 = {};

    for _, descendant in ipairs(u20:GetDescendants()) do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            table.insert(v21, descendant);
            descendant.LocalTransparencyModifier = 1;
        end;
    end;

    local HumanoidRootPart = u20:WaitForChild("HumanoidRootPart", 3);
    local v22 = 0;

    while u20.Parent and (u20:GetAttribute("Order") == nil and v22 < 1.5) do
        v22 = v22 + task.wait();
    end;

    task.wait();

    for _, v in ipairs(v21) do
        v.LocalTransparencyModifier = 0;
    end;

    if not (HumanoidRootPart and u20.Parent) then
        return;
    end;

    local CFrame2 = HumanoidRootPart.CFrame;
    local u23 = CFrame2 * CFrame.new(0, 7, 9);
    local u24 = u20:GetAttribute("VaultLength") or 0.55;
    local os_clock_ret = os.clock();
    local u25 = nil;
    u25 = RunService.RenderStepped:Connect(function() -- Line: 80
        -- upvalues: os_clock_ret (copy), u24 (copy), HumanoidRootPart (copy), u25 (ref), u23 (copy), CFrame2 (copy), u19 (copy), u20 (copy)
        local v26 = (os.clock() - os_clock_ret) / u24;
        local math_clamp_ret = math.clamp(v26, 0, 1);

        if not HumanoidRootPart.Parent then
            u25:Disconnect();

            return;
        end;

        local v27 = u23.Position:Lerp(CFrame2.Position, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
        local v28 = math.sin(math_clamp_ret * 3.141592653589793) * 3;
        local v29 = v27 + Vector3.new(0, v28, 0);
        HumanoidRootPart.CFrame = CFrame.new(v29) * CFrame2.Rotation;

        if math_clamp_ret >= 1 then
            u25:Disconnect();
            HumanoidRootPart.CFrame = CFrame2;
            u19:SkillEffect("ChiefCallTheCrew", u20, nil, "Land");
        end;
    end);
end;

function v1.ChiefWatchModel(u30, u31) -- Line: 97
    if not u31:IsA("Model") then
        return;
    end;

    local function sync() -- Line: 99
        -- upvalues: u30 (copy), u31 (copy)
        u30:ChiefSync(u31);
    end;

    u31:GetAttributeChangedSignal("Hunted"):Connect(sync);
    u31:GetAttributeChangedSignal("Riposting"):Connect(sync);
    u31:GetAttributeChangedSignal("Dead"):Connect(sync);
    u30:ChiefSync(u31);

    if u31:GetAttribute("VaultAt") then
        task.spawn(u30.ChiefVault, u30, u31);
    end;
end;

function v1.ChiefWatch(u32) -- Line: 111
    for _, v in ipairs({ "Enemies", "Players" }) do
        task.spawn(function() -- Line: 113
            -- upvalues: v (copy), u32 (copy)
            local v33 = workspace:WaitForChild(v, 60);

            if not v33 then
                return;
            end;

            v33.ChildAdded:Connect(function(p34) -- Line: 116
                -- upvalues: u32 (ref)
                u32:ChiefWatchModel(p34);
            end);

            for _, child in ipairs(v33:GetChildren()) do
                u32:ChiefWatchModel(child);
            end;
        end);
    end;
end;

return v1;
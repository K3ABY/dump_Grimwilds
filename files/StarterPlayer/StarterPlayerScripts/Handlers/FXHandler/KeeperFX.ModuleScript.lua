-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = {
    SkillHooks = {}
};
local u2 = {};

local function kit(p3) -- Line: 14
    -- upvalues: FX (copy)
    local KeeperKit = FX.Skills:FindFirstChild("KeeperKit");

    if KeeperKit then
        KeeperKit = KeeperKit:FindFirstChild(p3);
    end;

    return KeeperKit;
end;

local function bodyOf(p4) -- Line: 19
    if p4 then
        p4 = p4:FindFirstChild("Torso") or (p4:FindFirstChild("UpperTorso") or p4:FindFirstChild("HumanoidRootPart"));
    end;

    return p4;
end;

local function retire(p5) -- Line: 23
    if not (p5 and p5.Parent) then
        return;
    end;

    for _, descendant in ipairs(p5:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
        end;
    end;

    game.Debris:AddItem(p5, 1.5);
end;

local function clearDebt(p6) -- Line: 33
    -- upvalues: u2 (copy), retire (copy)
    local v7 = u2[p6];

    if not v7 then
        return;
    end;

    u2[p6] = nil;
    retire(v7.Coin);
    retire(v7.Glow);
end;

function u1.SkillHooks.KeeperDebt(p8, p9, p10, p11) -- Line: 41
    -- upvalues: u2 (copy), retire (copy), FX (copy)
    if p11 ~= "Mark" then
        if p11 == "Break" or p11 == "Clear" then
            local v12 = u2[p9];

            if not v12 then
                return;
            end;

            u2[p9] = nil;
            retire(v12.Coin);
            retire(v12.Glow);
        end;

        return;
    end;

    local v13 = u2[p9];

    if v13 then
        u2[p9] = nil;
        retire(v13.Coin);
        retire(v13.Glow);
    end;

    local v14 = {};

    if p10 then
        p10 = p10:FindFirstChild("Head");
    end;

    local KeeperKit = FX.Skills:FindFirstChild("KeeperKit");

    if KeeperKit then
        KeeperKit = KeeperKit:FindFirstChild("DebtCoin");
    end;

    if p10 and KeeperKit then
        v14.Coin = KeeperKit:Clone();
        v14.Coin.Parent = p10;
    end;

    local CenserTip = p9:FindFirstChild("CenserTip", true);
    local KeeperKit2 = FX.Skills:FindFirstChild("KeeperKit");

    if KeeperKit2 then
        KeeperKit2 = KeeperKit2:FindFirstChild("CenserGlow");
    end;

    if CenserTip and KeeperKit2 then
        v14.Glow = KeeperKit2:Clone();
        v14.Glow.Position = CenserTip.Position;
        v14.Glow.Parent = CenserTip.Parent;
    end;

    u2[p9] = v14;
end;

function u1.SkillHooks.KeeperTaken(p15, p16, p17, p18) -- Line: 64
    -- upvalues: FX (copy)
    if p18 ~= "Crack" then
        return;
    end;

    local HumanoidRootPart = p16:FindFirstChild("HumanoidRootPart");
    local KeeperKit = FX.Skills:FindFirstChild("KeeperKit");

    if KeeperKit then
        KeeperKit = KeeperKit:FindFirstChild("TakenAura");
    end;

    if HumanoidRootPart and (KeeperKit and not HumanoidRootPart:FindFirstChild("TakenAura")) then
        KeeperKit:Clone().Parent = HumanoidRootPart;
    end;
end;

function u1.SkillHooks.KeeperMaw(p19, p20, p21, p22) -- Line: 74
    -- upvalues: FX (copy), GameSpeed (copy), retire (copy)
    if p22 ~= "Breath" then
        return;
    end;

    local Head = p20:FindFirstChild("Head");

    if p21 then
        p21 = p21:FindFirstChild("Torso") or (p21:FindFirstChild("UpperTorso") or p21:FindFirstChild("HumanoidRootPart"));
    end;

    local KeeperKit = FX.Skills:FindFirstChild("KeeperKit");

    if KeeperKit then
        KeeperKit = KeeperKit:FindFirstChild("MawStream");
    end;

    if not (Head and (p21 and KeeperKit)) then
        return;
    end;

    local v23 = Head.Position + Head.CFrame.LookVector * 0.8;
    local Magnitude = (p21.Position - v23).Magnitude;
    local u24 = KeeperKit:Clone();
    u24.Parent = workspace.Terrain;
    u24.WorldCFrame = CFrame.lookAt(v23, p21.Position);
    local v25 = Magnitude / 0.4;

    for _, child in ipairs(u24:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Speed = NumberRange.new(v25 * 0.9, v25 * 1.05);
            child.Lifetime = NumberRange.new(0.42000000000000004, 0.48);
            child.Enabled = true;
        end;
    end;

    GameSpeed.Delay(0.3, function() -- Line: 93
        -- upvalues: retire (ref), u24 (copy)
        retire(u24);
    end);
end;

function u1.SkillHooks.KeeperHungering(p26, p27, u28, p29) -- Line: 98
    -- upvalues: FX (copy), RunService (copy), GameSpeed (copy)
    if p29 ~= "Pull" then
        return;
    end;

    local Head = p27:FindFirstChild("Head");

    if u28 then
        u28 = u28:FindFirstChild("Torso") or (u28:FindFirstChild("UpperTorso") or u28:FindFirstChild("HumanoidRootPart"));
    end;

    local KeeperKit = FX.Skills:FindFirstChild("KeeperKit");

    if KeeperKit then
        KeeperKit = KeeperKit:FindFirstChild("Strand");
    end;

    if not (Head and (u28 and KeeperKit)) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, -0.2, -0.7);
    Attachment.Parent = Head;
    local u30 = {};
    local u31 = {};

    for i = 1, 3 do
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Parent = workspace.Terrain;
        Attachment2.WorldPosition = Head.Position;
        local v32 = KeeperKit:Clone();
        v32.Attachment0 = Attachment;
        v32.Attachment1 = Attachment2;
        v32.CurveSize0 = (i - 2) * 2.4;
        v32.CurveSize1 = -(i - 2) * 1.6;
        v32.Width0 = v32.Width0 * (1.15 - i * 0.15);
        v32.Parent = workspace.Terrain;
        u30[i] = Attachment2;
        u31[i] = v32;
        local _ = i;
    end;

    local os_clock_ret = os.clock();
    local u33 = nil;
    u33 = RunService.Heartbeat:Connect(function() -- Line: 125
        -- upvalues: GameSpeed (ref), os_clock_ret (copy), Head (copy), u28 (copy), u33 (ref), u31 (copy), u30 (copy), Attachment (copy)
        local v34 = GameSpeed.Get and GameSpeed.Get() or 1;
        local v35 = (os.clock() - os_clock_ret) * v34;

        if v35 > 1.62 or not (Head.Parent and u28.Parent) then
            u33:Disconnect();

            for i = 1, 3 do
                u31[i]:Destroy();
                u30[i]:Destroy();
                local _ = i;
            end;

            Attachment:Destroy();

            return;
        end;

        local math_clamp_ret = math.clamp(v35 / 0.22, 0, 1);
        local math_clamp_ret2 = math.clamp((v35 - 0.22 - 1.1) / 0.3, 0, 1);

        for i = 1, 3 do
            local v36 = math.sin(v35 * 9 + i * 2.1) * 0.25;
            u30[i].WorldPosition = Head.Position:Lerp(u28.Position + Vector3.new(0, (i - 2) * 0.35, 0), math_clamp_ret);
            u31[i].CurveSize0 = (i - 2) * 2.4 + v36 * 3;
            u31[i].Transparency = NumberSequence.new(math_clamp_ret2 * 0.95 + 0.05);
            local _ = i;
        end;
    end);
end;

function u1.KeeperWatch(p37) -- Line: 149
    -- upvalues: u1 (copy)
    local v38 = getmetatable(p37) or {};
    local v39 = rawget(v38, "SkillHooks") or p37.SkillHooks;

    if not v39 then
        v39 = {};
        local v40 = getmetatable(p37);

        if v40 then
            v40.SkillHooks = v39;
        else
            p37.SkillHooks = v39;
        end;
    end;

    for i, v in pairs(u1.SkillHooks) do
        v39[i] = v;
    end;
end;

return u1;
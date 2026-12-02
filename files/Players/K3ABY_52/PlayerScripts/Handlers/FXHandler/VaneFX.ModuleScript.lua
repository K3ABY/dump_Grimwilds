-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local u1 = {
    VaneTwinCut = { { "R", 0.2, 0.47 }, { "L", 0.5, 0.77 } },
    VaneFlurry = { { "R", 0.1, 0.3 }, { "L", 0.31, 0.5 }, { "B", 0.52, 0.76 } },
    VaneStandCombo = { { "R", 0.12, 0.3 }, { "L", 0.3, 0.46 }, { "R", 0.46, 0.62 }, { "B", 0.66, 0.92 } },
    VaneRideCall = { { "R", 0.28, 0.72 } },
    Pass = { { "B", 0.04, 0.3 } },
    Counter = { { "B", 0.1, 0.36 } }
};
local v2 = {
    SkillHooks = {}
};
local SkillHooks = v2.SkillHooks;
local u3 = setmetatable({}, {
    __mode = "k"
});

local function blades(p4) -- Line: 21
    local v5 = {
        R = {},
        L = {}
    };

    if p4 then
        p4 = p4:FindFirstChild("Highwayman Scimitars");
    end;

    if not p4 then
        return v5;
    end;

    for _, descendant in ipairs(p4:GetDescendants()) do
        if descendant:IsA("Trail") and (descendant.Name == "VaneTrail" or descendant.Name == "VaneWisp") then
            local Attachment0 = descendant.Attachment0;
            local v6 = v5[Attachment0 and string.sub(Attachment0.Name, -1) or "R"] or v5.R;
            table.insert(v6, descendant);
        end;
    end;

    return v5;
end;

local function setTrails(p7, p8) -- Line: 35
    for _, v in ipairs(p7) do
        if v.Parent then
            v.Enabled = p8;
        end;
    end;
end;

local function swing(p9, p10) -- Line: 43
    -- upvalues: blades (copy), GameSpeed (copy)
    local v11 = blades(p9);

    for _, v in ipairs(p10 or {}) do
        local v12 = v[1];
        local v13 = v[2];
        local v14 = v[3];
        local u15 = v12 == "B" and table.move(v11.L, 1, #v11.L, #v11.R + 1, table.move(v11.R, 1, #v11.R, 1, {})) or v11[v12];
        GameSpeed.Delay(v13, function() -- Line: 48
            -- upvalues: u15 (copy)
            for _, v3 in ipairs(u15) do
                if v3.Parent then
                    v3.Enabled = true;
                end;
            end;
        end);
        GameSpeed.Delay(v14, function() -- Line: 51
            -- upvalues: u15 (copy)
            for _, v3 in ipairs(u15) do
                if v3.Parent then
                    v3.Enabled = false;
                end;
            end;
        end);
    end;
end;

local function dashTrail(u16, p17, p18) -- Line: 57
    -- upvalues: GameSpeed (copy)
    if u16 then
        u16 = u16:FindFirstChild("Torso");
    end;

    if u16 then
        u16 = u16:FindFirstChild("VaneDashTrail");
    end;

    if not u16 then
        return;
    end;

    GameSpeed.Delay(p17, function() -- Line: 61
        -- upvalues: u16 (copy)
        if u16.Parent then
            u16.Enabled = true;
        end;
    end);
    GameSpeed.Delay(p18, function() -- Line: 64
        -- upvalues: u16 (copy)
        if u16.Parent then
            u16.Enabled = false;
        end;
    end);
end;

local function stanceLoop(p19, u20) -- Line: 69
    -- upvalues: u3 (copy), RunService (copy)
    if u3[u20] then
        return;
    end;

    local VaneEnGarde = game.ReplicatedStorage.Storage.FX.Skills:FindFirstChild("VaneEnGarde");

    if VaneEnGarde then
        VaneEnGarde = VaneEnGarde:FindFirstChild("Stance");
    end;

    if VaneEnGarde then
        VaneEnGarde = VaneEnGarde:FindFirstChildOfClass("Attachment");
    end;

    local VaneParry = u20:FindFirstChild("VaneParry", true);

    if not (VaneEnGarde and VaneParry) then
        return;
    end;

    local u21 = VaneEnGarde:Clone();
    u21.Parent = VaneParry.Parent;
    u21.WorldCFrame = VaneParry.WorldCFrame;

    for _, descendant in ipairs(u21:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = true;
        end;
    end;

    u3[u20] = u21;
    local os_clock_ret = os.clock();
    local u22 = nil;
    u22 = RunService.Heartbeat:Connect(function() -- Line: 87
        -- upvalues: u20 (copy), os_clock_ret (copy), u22 (ref), u3 (ref), u21 (copy), VaneParry (copy)
        local Parent = u20.Parent;

        if Parent then
            if u20:GetAttribute("VaneGuard") == true or os.clock() - os_clock_ret < 0.6 then
                Parent = u20:GetAttribute("Dead") ~= true;
            else
                Parent = false;
            end;
        end;

        if Parent and os.clock() - os_clock_ret <= 60 then
            if VaneParry.Parent then
                u21.WorldCFrame = VaneParry.WorldCFrame;
            end;

            return;
        end;

        u22:Disconnect();
        u3[u20] = nil;

        for _, descendant in ipairs(u21:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            elseif descendant:IsA("Light") then
                descendant.Enabled = false;
            end;
        end;

        game.Debris:AddItem(u21, 1);
    end);
end;

local u23 = { "C", "L", "R" };
local u24 = { 84, -44, -12, -6 };
local u25 = {
    L = 1,
    R = -1,
    C = 0
};
local u26 = { 0, 0, 0, 0 };
local u27 = CFrame.new(0, -3.95, -0.26) * CFrame.Angles(0, 3.141592653589793, 0);

local function capeBones(p28) -- Line: 120
    local v29 = {};

    for _, descendant in ipairs(p28:GetDescendants()) do
        if descendant:IsA("Bone") then
            v29[descendant.Name] = descendant;
        end;
    end;

    return v29;
end;

local function headFrame(p30) -- Line: 130
    local v31 = p30 and p30.Parent and p30:FindFirstChild("Head");

    if v31 then
        local LookVector = v31.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

        if Vector3_new_ret.Magnitude < 0.05 then
            Vector3_new_ret = v31.CFrame.UpVector * Vector3.new(1, 0, 1);
        end;

        return CFrame.lookAt(v31.Position, v31.Position + Vector3_new_ret.Unit);
    end;

    local v32 = p30 and p30.Parent and p30:FindFirstChild("HumanoidRootPart");

    if v32 then
        v32 = v32.CFrame * CFrame.new(0, 1, 0);
    end;

    return v32;
end;

local function poseCape(p33, p34, p35, p36) -- Line: 144
    -- upvalues: u23 (copy), u24 (copy), u25 (copy), u26 (copy)
    for _, v in ipairs(u23) do
        local v37 = v;

        for i = 1, 4 do
            local v38 = p33["Cape" .. v37 .. i];
            local v39;

            if v38 then
                local v40 = math.sin(p36 * 18 + i * 0.9 + (v37 == "L" and 0.6 or (v37 == "R" and -0.6 or 0))) * (i * 4 + 8);
                local v41 = math.sin(p36 * 2.4 + i * 0.7) * (i * 0.6 + 1);
                local v42 = i >= 2 and (u25[v37] * u26[i] * p35 or 0) or 0;
                local v43 = i == 1 and (u25[v37] * 22 * p34 or 0) or 0;
                v38.Transform = CFrame.Angles(math.rad(u24[i] * p35 + v40 * p34 + v41 * p35), 0, (math.rad(v42 + v43)));
                v39 = i;
            else
                v39 = i;
            end;
        end;
    end;
end;

function SkillHooks.VaneCapeThrow(p44, p45, u46, p47) -- Line: 160
    -- upvalues: capeBones (copy), RunService (copy), GameSpeed (copy), headFrame (copy), u27 (copy), poseCape (copy)
    local v48 = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u49;

    if type(p47) == "string" then
        u49 = v48:WaitForChild(p47, 2);
    else
        u49 = false;
    end;

    local u50;

    if u49 then
        u50 = u49.PrimaryPart;
    else
        u50 = u49;
    end;

    if not u50 then
        return;
    end;

    local u51 = capeBones(u50);
    local CFrame2 = u50.CFrame;
    local os_clock_ret = os.clock();
    local u52 = {};
    local u53 = nil;

    for _, descendant in ipairs(u49:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            u52[descendant] = descendant.Transparency;
        end;
    end;

    local u54 = nil;
    u54 = RunService.RenderStepped:Connect(function() -- Line: 176
        -- upvalues: u49 (copy), u50 (copy), u54 (ref), os_clock_ret (copy), GameSpeed (ref), headFrame (ref), u46 (copy), u27 (ref), CFrame2 (copy), poseCape (ref), u51 (copy), u53 (ref), u52 (copy)
        if not (u49.Parent and u50.Parent) then
            u54:Disconnect();

            return;
        end;

        local v55 = (os.clock() - os_clock_ret) * GameSpeed.Get();
        local v56 = headFrame(u46);
        local math_clamp_ret = math.clamp(v55 / 0.4, 0, 1);
        local v57 = CFrame2:Lerp(v56 and v56 * u27 or CFrame2, 1 - (1 - math_clamp_ret) ^ 2);

        if math_clamp_ret < 1 then
            local v58 = math.sin(math_clamp_ret * 3.141592653589793) * 3;
            v57 = v57 + Vector3.new(0, v58, 0);
        end;

        u50.CFrame = v57;
        local math_clamp_ret2 = math.clamp((v55 - 0.24) / 0.22, 0, 1);
        local v59 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);

        if math_clamp_ret2 >= 1 then
            local v60 = math.clamp((v55 - 0.24 - 0.22) / 0.3, 0, 1) * 3.141592653589793;
            v59 = math.sin(v60) * 0.08 + 1;
        end;

        poseCape(u51, 1 - v59, v59, v55);

        if v55 > 1.6 then
            u53 = u53 or v55;
            local math_clamp_ret3 = math.clamp((v55 - u53) / 0.5, 0, 1);

            for i, v in pairs(u52) do
                if i.Parent then
                    i.Transparency = v + (1 - v) * math_clamp_ret3;
                end;
            end;

            if math_clamp_ret3 >= 1 then
                u54:Disconnect();
            end;
        end;
    end);
end;

function SkillHooks.VaneTwinCut(p61, p62) -- Line: 212
    -- upvalues: swing (copy), u1 (copy)
    swing(p62, u1.VaneTwinCut);
end;

function SkillHooks.VaneFlurry(p63, p64) -- Line: 216
    -- upvalues: swing (copy), u1 (copy)
    swing(p64, u1.VaneFlurry);
end;

function SkillHooks.VaneStandCombo(p65, p66) -- Line: 220
    -- upvalues: swing (copy), u1 (copy)
    swing(p66, u1.VaneStandCombo);
end;

function SkillHooks.VaneRideCall(p67, p68) -- Line: 224
    -- upvalues: swing (copy), u1 (copy)
    swing(p68, u1.VaneRideCall);
end;

function SkillHooks.VaneRideDown(p69, p70, p71, p72) -- Line: 228
    -- upvalues: swing (copy), u1 (copy), dashTrail (copy)
    if p72 == "Pass" then
        swing(p70, u1.Pass);
        dashTrail(p70, 0.03, 0.3);
    end;
end;

function SkillHooks.VaneEnGarde(u73, u74, p75, p76) -- Line: 235
    -- upvalues: swing (copy), u1 (copy), GameSpeed (copy), stanceLoop (copy)
    if p76 == "Counter" then
        swing(u74, u1.Counter);

        return;
    end;

    if p76 == "Guard" then
        GameSpeed.Delay(0.3, function() -- Line: 239
            -- upvalues: u74 (copy), stanceLoop (ref), u73 (copy)
            if u74.Parent then
                stanceLoop(u73, u74);
            end;
        end);
    end;
end;

return v2;
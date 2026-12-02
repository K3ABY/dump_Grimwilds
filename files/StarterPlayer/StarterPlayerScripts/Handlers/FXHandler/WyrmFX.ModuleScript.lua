-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RaceData = require(game.ReplicatedStorage.Data.RaceData);
local RunService = game:GetService("RunService");
local FX = game.ReplicatedStorage.Storage.FX;
local CFrame_new_ret = CFrame.new(0, -0.2, -0.62);
local u1 = {
    Poison = "Venom"
};
local u2 = { "Stream", "Licks", "Core", "Embers", "Smoke" };
local u3 = { "Stream", "Licks", "Core" };
local v4 = {
    SkillHooks = {}
};

local function elementOf(p5) -- Line: 18
    -- upvalues: RaceData (copy), u1 (copy)
    local Wyrmkin = (RaceData.Races or {}).Wyrmkin;
    local Attribute = p5:GetAttribute("RaceVariant");

    if Wyrmkin and Wyrmkin.Variants then
        for _, v in Wyrmkin.Variants do
            if v.Name == Attribute or v.Title == Attribute then
                return u1[v.Element] or v.Element;
            end;
        end;
    end;

    return "Fire";
end;

local function prepare(p6, p7) -- Line: 32
    local v8 = p6:Clone();

    for _, child in v8:GetChildren() do
        if child:IsA("ParticleEmitter") then
            child.TimeScale = p7;
        end;
    end;

    v8.Parent = workspace.Terrain;

    return v8;
end;

local function emitAll(p9, p10) -- Line: 43
    for _, child in p9:GetChildren() do
        if child:IsA("ParticleEmitter") then
            local Attribute = child:GetAttribute(p10);

            if Attribute and Attribute > 0 then
                child:Emit(Attribute);
            end;
        end;
    end;
end;

local function setEnabled(p11, p12, p13) -- Line: 54
    for _, v in p12 do
        local v14 = p11:FindFirstChild(v);

        if v14 then
            v14.Enabled = p13;
        end;
    end;
end;

function v4.WyrmBreathKit(p15, p16) -- Line: 63
    -- upvalues: FX (copy), elementOf (copy)
    local Wyrm = FX:FindFirstChild("Wyrm");

    if Wyrm then
        Wyrm = Wyrm:FindFirstChild((elementOf(p16))) or Wyrm:FindFirstChild("Fire");
    end;

    return Wyrm;
end;

function v4.WyrmBreathPour(u17, u18, u19) -- Line: 68
    -- upvalues: GameSpeed (copy), prepare (copy), CFrame_new_ret (copy), RunService (copy), u2 (copy), u3 (copy)
    local Head = u18:FindFirstChild("Head");
    local u20 = u17:BodyPart(u19);
    local u21 = u17:WyrmBreathKit(u18);

    if not (Head and (u20 and u21)) then
        return;
    end;

    local u22 = GameSpeed.Get();
    local u23 = prepare(u21.Mouth, u22);

    local function aim() -- Line: 77
        -- upvalues: Head (copy), CFrame_new_ret (ref), u20 (copy)
        local Position = (Head.CFrame * CFrame_new_ret).Position;
        local Position2 = u20.Position;

        return CFrame.lookAt(Position, Position2), (Position2 - Position).Magnitude;
    end;

    local Position = (Head.CFrame * CFrame_new_ret).Position;
    local Position2 = u20.Position;
    local CFrame_lookAt_ret = CFrame.lookAt(Position, Position2);
    local Magnitude = (Position2 - Position).Magnitude;
    u23.WorldCFrame = CFrame_lookAt_ret;
    local Stream = u23:FindFirstChild("Stream");

    if Stream then
        Stream.Speed = NumberRange.new(Magnitude / 0.3);
        Stream.Lifetime = NumberRange.new(0.336);
        Stream:Emit(Stream:GetAttribute("Burst") or 4);
    end;

    local u24 = RunService.RenderStepped:Connect(function() -- Line: 90
        -- upvalues: u23 (copy), Head (copy), u20 (copy), CFrame_new_ret (ref)
        if u23.Parent and (Head.Parent and u20.Parent) then
            local Position3 = (Head.CFrame * CFrame_new_ret).Position;
            local Position4 = u20.Position;
            local CFrame_lookAt_ret2 = CFrame.lookAt(Position3, Position4);
            local _ = (Position4 - Position3).Magnitude;
            u23.WorldCFrame = CFrame_lookAt_ret2;
        end;
    end);

    for _, v in u2 do
        local v25 = u23:FindFirstChild(v);

        if v25 then
            v25.Enabled = true;
        end;
    end;

    local Glow = u23:FindFirstChild("Glow");

    if Glow then
        Glow.Enabled = true;
    end;

    GameSpeed.Delay(0.38, function() -- Line: 100
        -- upvalues: u23 (copy), u3 (ref), Glow (copy), GameSpeed (ref), u2 (ref)
        local v26 = u23;

        for _, v in u3 do
            local v27 = v26:FindFirstChild(v);

            if v27 then
                v27.Enabled = false;
            end;
        end;

        if Glow then
            Glow.Enabled = false;
        end;

        GameSpeed.Delay(0.15, function() -- Line: 105
            -- upvalues: u23 (ref), u2 (ref)
            local v28 = u23;

            for _, v in u2 do
                local v29 = v28:FindFirstChild(v);

                if v29 then
                    v29.Enabled = false;
                end;
            end;
        end);
    end);
    GameSpeed.Delay(2.18, function() -- Line: 109
        -- upvalues: u24 (copy), u23 (copy)
        u24:Disconnect();
        u23:Destroy();
    end);
    GameSpeed.Delay(0.3, function() -- Line: 113
        -- upvalues: u17 (copy), u21 (copy), u18 (copy), u19 (copy), u22 (copy)
        u17:WyrmBreathImpact(u21, u18, u19, u22);
    end);
end;

function v4.WyrmBreathImpact(p30, p31, p32, p33, p34) -- Line: 118
    -- upvalues: prepare (copy), emitAll (copy), GameSpeed (copy)
    local u35 = p30:BodyPart(p33);

    if not (u35 and u35.Parent) then
        return;
    end;

    local u36 = prepare(p31.Impact, p34);
    local u37 = p30:AttackDirection(p33, p32);

    local function place() -- Line: 125
        -- upvalues: u35 (copy), u37 (copy), u36 (copy)
        local v38 = u35.Position - u37 * 0.6;
        u36.WorldCFrame = CFrame.lookAt(v38, v38 + u37);
    end;

    local v39 = u35.Position - u37 * 0.6;
    u36.WorldCFrame = CFrame.lookAt(v39, v39 + u37);
    emitAll(u36, "Burst");
    local Glow = u36:FindFirstChild("Glow");

    if Glow then
        Glow.Enabled = true;
    end;

    for i = 1, 4 do
        GameSpeed.Delay(i * 0.08, function() -- Line: 136
            -- upvalues: u36 (copy), u35 (copy), u37 (copy), emitAll (ref)
            if u36.Parent and u35.Parent then
                local v40 = u35.Position - u37 * 0.6;
                u36.WorldCFrame = CFrame.lookAt(v40, v40 + u37);
                emitAll(u36, "Pulse");
            end;
        end);
        local _ = i;
    end;

    GameSpeed.Delay(0.5, function() -- Line: 143
        -- upvalues: Glow (copy)
        if Glow then
            Glow.Enabled = false;
        end;
    end);
    p30:CameraShake(0.18, 0.3);
    game.Debris:AddItem(u36, GameSpeed.Time(2.58));
end;

function v4.SkillHooks.WyrmBreath(u41, u42, u43) -- Line: 152
    -- upvalues: GameSpeed (copy)
    local v44 = u41:WyrmBreathKit(u42);
    local HumanoidRootPart = u42:FindFirstChild("HumanoidRootPart");

    if v44 then
        v44 = v44:FindFirstChild("Breath");
    end;

    if v44 and HumanoidRootPart then
        u41:PlayOnBeat(v44, HumanoidRootPart, 0.62);
    end;

    GameSpeed.Delay(0.62, function() -- Line: 159
        -- upvalues: u42 (copy), u43 (copy), u41 (copy)
        if u42.Parent and (u43 and u43.Parent) then
            u41:WyrmBreathPour(u42, u43);
        end;
    end);
end;

return v4;
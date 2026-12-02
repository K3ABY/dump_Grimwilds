-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Creak = { "rbxassetid://130227939296126", 0.7 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 },
    Rustle = { "rbxassetid://80777518447737", 1 },
    Draw = { "rbxassetid://72125438596885", 1.1 },
    Pouch = { "rbxassetid://85275364470167", 0.9 }
};

local function play(p3, p4, p5) -- Line: 12
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        p3:Sound(v6[1], v6[2], p5);
    end;
end;

local function setFade(p7, p8) -- Line: 17
    for _, descendant in p7:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p8;
        end;
    end;
end;

local function idle(p9, p10, p11) -- Line: 23
    if p9 then
        p9 = p9:FindFirstChildOfClass("Humanoid");
    end;

    if p9 then
        p9 = p9:FindFirstChildOfClass("Animator") or Instance.new("Animator", p9);
    end;

    if not p9 then
        return nil;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p10;
    local v12 = p9:LoadAnimation(Animation);
    v12.Looped = true;
    v12.Priority = Enum.AnimationPriority.Idle;
    v12:Play(0, 1, p11 or 1);

    return v12;
end;

local function actors(p13, p14, p15) -- Line: 36
    -- upvalues: idle (copy)
    local v16 = {};

    for _, v in p14 do
        local v17 = p13:Actor(v);

        if v17 then
            local v18 = {
                Rig = v17,
                Base = v17:GetPivot()
            };
            local v19;

            if p15 then
                v19 = idle(v17, p15, 0.7 + math.random() * 0.3);
            else
                v19 = p15;
            end;

            v18.Track = v19;
            v16[v] = v18;
        end;
    end;

    return v16;
end;

local function stopAll(p20) -- Line: 47
    for _, v in p20 or {} do
        if v.Track then
            v.Track:Stop(0);
        end;
    end;
end;

local function step(p21, u22, p23, u24, p25, u26) -- Line: 54
    -- upvalues: setFade (copy)
    if not u22 then
        return;
    end;

    local Pivot = u22.Rig:GetPivot();
    local v27 = (p23 - Pivot.Position) * Vector3.new(1, 0, 1);

    if v27.Magnitude < 0.01 then
        return;
    end;

    local Unit = v27.Unit;
    p21:Animate(p25 or 0.5, function(p28) -- Line: 60
        -- upvalues: u22 (copy), Pivot (copy), Unit (ref), u24 (copy), u26 (copy), setFade (ref)
        u22.Rig:PivotTo(Pivot + Unit * u24 * p28);

        if u26 then
            setFade(u22.Rig, u26(p28));
        end;
    end);
end;

local function hop(p29, u30, u31, p32) -- Line: 66
    if not u30 then
        return;
    end;

    local Pivot = u30.Rig:GetPivot();
    p29:Animate(p32 or 0.35, function(p33) -- Line: 69
        -- upvalues: u30 (copy), Pivot (copy), u31 (copy)
        local Rig = u30.Rig;
        local v34 = math.sin(p33 * 3.141592653589793) * (u31 or 0.5);
        Rig:PivotTo(Pivot + Vector3.new(0, v34, 0));
    end);
end;

function v1.Start(p35) -- Line: 74
    -- upvalues: actors (copy)
    local u36 = {};
    p35.Den = u36;
    u36.Rigs = actors(p35, { "GuardA", "GuardB" }, "rbxassetid://128530498227306");
    p35:Loop("Den", function(p37) -- Line: 79
        -- upvalues: u36 (copy)
        for i, v in u36.Rigs do
            if not u36.Moving then
                local v38 = math.sin(p37 * 0.8 + (i == "GuardA" and 0 or 2)) * 0.6;
                v.Rig:PivotTo(v.Base * CFrame.new(v38, 0, 0));
            end;
        end;
    end);
end;

function v1.Node(p39) -- Line: 89
    if p39.CamTo ~= p39.Home then
        p39:MoveCamera(p39.Home, 0.8);
    end;
end;

function v1.Stop(p40) -- Line: 93
    -- upvalues: stopAll (copy)
    stopAll(p40.Den and p40.Den.Rigs);
end;

function Beats.Away(p41) -- Line: 97
    -- upvalues: u2 (copy), step (copy)
    local Den = p41.Den;
    Den.Moving = true;
    p41:FocusOn("Away", 0.5);
    local Rustle = u2.Rustle;

    if Rustle then
        p41:Sound(Rustle[1], Rustle[2], 0.9);
    end;

    p41:MoveCamera(p41.Home, 0.4);
    p41:Spawn(step, p41, Den.Rigs.GuardA, p41.Home.Position, 1.6, 0.6);
    step(p41, Den.Rigs.GuardB, p41.Home.Position, 1.6, 0.6);
    local Thud = u2.Thud;

    if Thud then
        p41:Sound(Thud[1], Thud[2], 0.8);
    end;

    p41:Shake(0.15, 0.3);
end;

function Beats.Raid(p42) -- Line: 109
    -- upvalues: u2 (copy), step (copy)
    local Den = p42.Den;
    Den.Moving = true;
    p42:FocusOn("Den", 0.5);
    local Whoosh = u2.Whoosh;

    if Whoosh then
        p42:Sound(Whoosh[1], Whoosh[2], 0.8);
    end;

    p42:Spawn(step, p42, Den.Rigs.GuardA, p42.Home.Position, 2.4, 0.4);
    step(p42, Den.Rigs.GuardB, p42.Home.Position, 2.4, 0.4);
    p42:Shake(0.25, 0.4);
end;

return v1;
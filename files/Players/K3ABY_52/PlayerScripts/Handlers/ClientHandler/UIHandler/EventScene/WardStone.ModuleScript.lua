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
    p35.Ward = u36;
    u36.Rigs = actors(p35, { "Hollow1", "Hollow2", "Hollow3", "Hollow4" }, "rbxassetid://128530498227306");
    u36.Runes = {};
    local Shrine = p35.Scene.Set:FindFirstChild("Shrine");

    for _, v in Shrine and Shrine:GetChildren() or {} do
        if v:IsA("BasePart") and v.Name == "Rune" then
            table.insert(u36.Runes, v);
        end;
    end;

    local LooseRune = p35.Scene.Set:FindFirstChild("LooseRune");

    if LooseRune then
        LooseRune = LooseRune:FindFirstChild("Rune");
    end;

    u36.Loose = LooseRune;
    u36.LooseBase = u36.Loose and u36.Loose.CFrame;
    local RuneGlow = p35.Scene.Dressing:FindFirstChild("RuneGlow");

    if RuneGlow then
        RuneGlow = RuneGlow:FindFirstChildWhichIsA("Light");
    end;

    u36.Glow = RuneGlow;
    u36.GlowBase = u36.Glow and u36.Glow.Brightness;
    u36.Dim = 0;
    p35:Loop("Ward", function(p37) -- Line: 90
        -- upvalues: u36 (copy)
        local v38 = math.noise(p37 * 3, 0.7) > 0.35 and 0.6 or 0;

        for _, v in u36.Runes do
            v.LocalTransparencyModifier = math.clamp(v38 * 0.5 + u36.Dim, 0, 1);
        end;

        if u36.Glow then
            u36.Glow.Brightness = u36.GlowBase * (1 - v38 * 0.5) * (1 - u36.Dim);
        end;
    end);
end;

function v1.Node(p39) -- Line: 98
    if p39.CamTo ~= p39.Home then
        p39:MoveCamera(p39.Home, 0.8);
    end;
end;

function v1.Stop(p40) -- Line: 102
    -- upvalues: stopAll (copy)
    stopAll(p40.Ward and p40.Ward.Rigs);
end;

local function surge(p41) -- Line: 106
    -- upvalues: u2 (copy), step (copy)
    local Ward = p41.Ward;
    p41:FocusOn("Hollowed", 0.4);
    local Whoosh = u2.Whoosh;

    if Whoosh then
        p41:Sound(Whoosh[1], Whoosh[2], 0.8);
    end;

    for _, v in Ward.Rigs do
        p41:Spawn(step, p41, v, p41.Home.Position, 2, 0.5);
    end;

    task.wait(0.5);
    local Thud = u2.Thud;

    if Thud then
        p41:Sound(Thud[1], Thud[2], 0.7);
    end;

    p41:Shake(0.2, 0.4);
end;

function Beats.Defend(p42) -- Line: 119
    -- upvalues: u2 (copy), surge (copy)
    local Ward = p42.Ward;
    p42:FocusOn("Stone", 0.5);
    local Creak = u2.Creak;

    if Creak then
        p42:Sound(Creak[1], Creak[2], 1.4);
    end;

    if Ward.Glow then
        p42:Animate(0.4, function(p43) -- Line: 124
            -- upvalues: Ward (copy)
            Ward.Glow.Brightness = Ward.GlowBase * (1 + p43 * 2);
        end);
    end;

    surge(p42);
end;

function Beats.Take(p44) -- Line: 130
    -- upvalues: u2 (copy), surge (copy)
    local Ward = p44.Ward;
    p44:FocusOn("Rune", 0.5);
    local Creak = u2.Creak;

    if Creak then
        p44:Sound(Creak[1], Creak[2], 0.8);
    end;

    if Ward.Loose then
        p44:Animate(0.5, function(p45) -- Line: 135
            -- upvalues: Ward (copy)
            Ward.Loose.CFrame = Ward.LooseBase * CFrame.new(0, -0.4 * p45, -0.6 * p45);
            Ward.Loose.LocalTransparencyModifier = p45;
        end);
    end;

    p44:Animate(0.4, function(p46) -- Line: 140
        -- upvalues: Ward (copy)
        Ward.Dim = p46 * 0.8;
    end);
    surge(p44);
end;

return v1;
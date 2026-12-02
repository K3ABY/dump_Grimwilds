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
    -- upvalues: actors (copy), setFade (copy)
    local u36 = {};
    p35.Caravan = u36;
    u36.Rigs = actors(p35, { "Bandit" }, "rbxassetid://119676418504812");

    if u36.Rigs.Bandit then
        setFade(u36.Rigs.Bandit.Rig, 1);
    end;

    local v37 = p35:Target("Crate");
    local v38 = v37 and v37:FindFirstChildWhichIsA("ObjectValue") and v37:FindFirstChildWhichIsA("ObjectValue").Value;
    u36.Crate = v38;
    local v39 = u36.Crate and u36.Crate:GetPivot();
    u36.CrateBase = v39;
    local Lantern = p35.Scene.Dressing:FindFirstChild("Lantern");

    if Lantern then
        Lantern = Lantern:FindFirstChildWhichIsA("Light");
    end;

    u36.Light = Lantern;
    u36.LightBase = u36.Light and u36.Light.Brightness;
    p35:Loop("Caravan", function(p40) -- Line: 85
        -- upvalues: u36 (copy)
        if u36.Light then
            u36.Light.Brightness = u36.LightBase * (0.85 + math.noise(p40 * 6, 0.3) * 0.3);
        end;
    end);
end;

function v1.Node(p41) -- Line: 90
    if p41.CamTo ~= p41.Home then
        p41:MoveCamera(p41.Home, 0.8);
    end;
end;

function v1.Stop(p42) -- Line: 94
    -- upvalues: stopAll (copy)
    stopAll(p42.Caravan and p42.Caravan.Rigs);
end;

local function banditSteps(p43) -- Line: 98
    -- upvalues: u2 (copy), step (copy)
    local Bandit = p43.Caravan.Rigs.Bandit;

    if not Bandit then
        return;
    end;

    p43:FocusOn("Bandit", 0.4);
    local Draw = u2.Draw;

    if Draw then
        p43:Sound(Draw[1], Draw[2], 1);
    end;

    step(p43, Bandit, p43.Home.Position, 1.6, 0.6, function(p44) -- Line: 103
        return 1 - math.min(p44 * 2, 1);
    end);
    p43:Shake(0.12, 0.3);
end;

function Beats.Help(p45) -- Line: 107
    -- upvalues: u2 (copy), banditSteps (copy)
    p45:FocusOn("Driver", 0.5);
    local Creak = u2.Creak;

    if Creak then
        p45:Sound(Creak[1], Creak[2], 1);
    end;

    task.wait(0.5);
    banditSteps(p45);
end;

function Beats.Loot(p46) -- Line: 114
    -- upvalues: u2 (copy)
    local Caravan = p46.Caravan;
    p46:FocusOn("Crate", 0.5);
    local Pouch = u2.Pouch;

    if Pouch then
        p46:Sound(Pouch[1], Pouch[2], 1);
    end;

    if Caravan.Crate and Caravan.CrateBase then
        p46:Animate(0.5, function(p47) -- Line: 119
            -- upvalues: Caravan (copy)
            Caravan.Crate:PivotTo(Caravan.CrateBase * CFrame.Angles(0, 0, math.sin(p47 * 3.141592653589793 * 5) * 0.05 * (1 - p47)));
        end);
    end;
end;

Beats.Caught = banditSteps;

return v1;
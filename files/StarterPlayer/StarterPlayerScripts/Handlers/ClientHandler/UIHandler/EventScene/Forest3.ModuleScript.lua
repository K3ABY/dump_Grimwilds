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
    p35.Turf = u36;
    u36.Rigs = actors(p35, { "BanditA", "BanditB" }, "rbxassetid://119676418504812");

    for i, v in actors(p35, { "GoblinBoss", "GoblinA", "GoblinB" }, "rbxassetid://128295052036451") do
        u36.Rigs[i] = v;
    end;

    u36.Calm = 0;
    p35:Loop("Turf", function(p37) -- Line: 81
        -- upvalues: u36 (copy)
        for i, v in u36.Rigs do
            local v38 = i:find("Goblin") and 1.4 or 0;
            local math_sin_ret = math.sin(p37 * 3 + (#i + v38));
            local v39 = math.max(math_sin_ret, 0) * 0.35 * (1 - u36.Calm);
            v.Rig:PivotTo(v.Base * CFrame.new(0, 0, -v39));
        end;
    end);
end;

function v1.Node(p40) -- Line: 90
    if p40.CamTo ~= p40.Home then
        p40:MoveCamera(p40.Home, 0.8);
    end;
end;

function v1.Stop(p41) -- Line: 94
    -- upvalues: stopAll (copy)
    stopAll(p41.Turf and p41.Turf.Rigs);
end;

local function turnAll(u42, p43, p44) -- Line: 98
    for i, v in u42.Turf.Rigs do
        if not p44 or p44(i) then
            local Pivot = v.Rig:GetPivot();
            local CFrame_lookAt_ret = CFrame.lookAt(Pivot.Position, (Vector3.new(p43.X, Pivot.Position.Y, p43.Z)));
            u42:Spawn(function() -- Line: 104
                -- upvalues: u42 (copy), v (copy), Pivot (copy), CFrame_lookAt_ret (copy)
                u42:Animate(0.35, function(p45) -- Line: 105
                    -- upvalues: v (ref), Pivot (ref), CFrame_lookAt_ret (ref)
                    v.Rig:PivotTo(Pivot:Lerp(CFrame_lookAt_ret, p45));
                end);
                v.Base = CFrame_lookAt_ret;
            end);
        end;
    end;

    task.wait(0.4);
end;

function Beats.Charge(p46) -- Line: 113
    -- upvalues: u2 (copy), turnAll (copy)
    local Turf = p46.Turf;
    p46:FocusOn("Brawl", 0.4);
    local Whoosh = u2.Whoosh;

    if Whoosh then
        p46:Sound(Whoosh[1], Whoosh[2], 1);
    end;

    Turf.Calm = 1;
    turnAll(p46, p46.Home.Position);
    task.wait(0.3);
    Turf.Calm = 0;
    p46:Shake(0.2, 0.35);
end;

function Beats.Wait(p47) -- Line: 124
    -- upvalues: u2 (copy), turnAll (copy)
    local Turf = p47.Turf;
    p47:FocusOn("Brush", 0.5);
    local Rustle = u2.Rustle;

    if Rustle then
        p47:Sound(Rustle[1], Rustle[2], 0.8);
    end;

    local Lantern = p47.Scene.Dressing:FindFirstChild("Lantern");

    if Lantern then
        Lantern = Lantern:FindFirstChildWhichIsA("Light");
    end;

    local u48;

    if Lantern then
        u48 = Lantern.Brightness;
    else
        u48 = Lantern;
    end;

    if Lantern then
        p47:Animate(0.6, function(p49) -- Line: 131
            -- upvalues: Lantern (copy), u48 (copy)
            Lantern.Brightness = u48 * (1 - p49 * 0.5);
        end);
    end;

    p47:MoveCamera(p47.Home, 0.4);
    Turf.Calm = 1;
    turnAll(p47, p47.Home.Position);

    if Lantern then
        Lantern.Brightness = u48;
    end;
end;

function Beats.Side(p50) -- Line: 138
    -- upvalues: u2 (copy), turnAll (copy)
    local Turf = p50.Turf;
    p50:FocusOn("Leader", 0.4);
    local Pouch = u2.Pouch;

    if Pouch then
        p50:Sound(Pouch[1], Pouch[2], 1.3);
    end;

    local GoblinBoss = Turf.Rigs.GoblinBoss;

    if GoblinBoss then
        local Pivot = GoblinBoss.Rig:GetPivot();
        local u51 = 0.6;
        p50:Animate(0.35, function(p52) -- Line: 69
            -- upvalues: GoblinBoss (copy), Pivot (copy), u51 (copy)
            local Rig = GoblinBoss.Rig;
            local v53 = math.sin(p52 * 3.141592653589793) * (u51 or 0.5);
            Rig:PivotTo(Pivot + Vector3.new(0, v53, 0));
        end);
    end;

    Turf.Calm = 1;
    turnAll(p50, p50.Home.Position, function(p54) -- Line: 144
        return p54:find("Goblin") ~= nil;
    end);
    Turf.Calm = 0;
end;

return v1;
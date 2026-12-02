-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Rustle = { "rbxassetid://80777518447737", 1 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 }
};

local function play(p3, p4, p5) -- Line: 11
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        p3:Sound(v6[1], v6[2], p5);
    end;
end;

local function setFade(p7, p8) -- Line: 16
    for _, descendant in p7:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p8;
        end;
    end;
end;

function v1.Start(p9) -- Line: 22
    local v10 = {};
    p9.Pack = v10;
    v10.Wolves = {};

    for i, v in { "Pup", "WolfA", "WolfB", "WolfC" } do
        local v11 = p9:Actor(v);

        if v11 then
            local v12 = {
                Rig = v11,
                Base = v11:GetPivot()
            };
            local v13 = v11:FindFirstChildOfClass("Humanoid");

            if v13 then
                v13 = v13:FindFirstChildOfClass("Animator") or Instance.new("Animator", v13);
            end;

            if v13 then
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://128530498227306";
                v12.Idle = v13:LoadAnimation(Animation);
                v12.Idle.Looped = true;
                v12.Idle:Play(0, 1, 0.55 + i * 0.08);
            end;

            v10.Wolves[v] = v12;
        end;
    end;

    local v14 = p9:Target("Kill");
    v10.Kill = v14;

    if v14 then
        v14 = v14:GetPivot();
    end;

    v10.KillBase = v14;
end;

function v1.Node(p15) -- Line: 44
    if p15.CamTo ~= p15.Home then
        p15:MoveCamera(p15.Home, 0.8);
    end;
end;

function v1.Stop(p16) -- Line: 48
    for _, v in p16.Pack and p16.Pack.Wolves or {} do
        if v.Idle then
            v.Idle:Stop(0);
        end;
    end;
end;

function Beats.Gift(p17) -- Line: 55
    -- upvalues: u2 (copy)
    local Pack = p17.Pack;
    local Pup = Pack.Wolves.Pup;
    p17:FocusOn("Pup", 0.5);
    local Rustle = u2.Rustle;

    if Rustle then
        p17:Sound(Rustle[1], Rustle[2], 1.2);
    end;

    if Pup then
        p17:Animate(0.35, function(p18) -- Line: 61
            -- upvalues: Pup (copy)
            Pup.Rig:PivotTo(Pup.Base * CFrame.new(0, -0.15 * p18, -0.5 * p18) * CFrame.Angles(-0.13962634015954636 * p18, 0, 0));
        end);
    end;

    if Pack.Kill and Pack.KillBase then
        p17:Animate(0.3, function(p19) -- Line: 66
            -- upvalues: Pack (copy)
            local Kill = Pack.Kill;
            local KillBase = Pack.KillBase;
            local v20 = math.sin(p19 * 3.141592653589793) * 0.3;
            Kill:PivotTo(KillBase + Vector3.new(0, v20, -0.6 * p19));
        end);
    end;

    if Pup then
        p17:Animate(0.4, function(p21) -- Line: 71
            -- upvalues: Pup (copy)
            Pup.Rig:PivotTo(Pup.Base * CFrame.new(0, -0.15 * (1 - p21), -0.5 + 0.9 * p21));
        end);
    end;
end;

function Beats.Follow(u22) -- Line: 78
    -- upvalues: u2 (copy)
    local Pack = u22.Pack;
    u22:FocusOn("Pack", 0.5);
    local Rustle = u2.Rustle;

    if Rustle then
        u22:Sound(Rustle[1], Rustle[2], 0.8);
    end;

    for _, v in Pack.Wolves do
        u22:Spawn(function() -- Line: 83
            -- upvalues: u22 (copy), v (copy)
            u22:Animate(0.9, function(p23) -- Line: 84
                -- upvalues: v (ref)
                local math_min_ret = math.min(p23 * 2, 1);
                v.Rig:PivotTo(v.Base * CFrame.Angles(0, 3.141592653589793 * math_min_ret, 0) * CFrame.new(0, 0, math.max(p23 - 0.4, 0) * -2.5));
            end);
        end);
    end;

    task.wait(0.9);
end;

function Beats.Hunt(u24) -- Line: 94
    -- upvalues: u2 (copy), setFade (copy)
    local Pack = u24.Pack;
    u24:MoveCamera(u24.Home, 0.35);
    local Whoosh = u2.Whoosh;

    if Whoosh then
        u24:Sound(Whoosh[1], Whoosh[2], 0.8);
    end;

    for _, v in Pack.Wolves do
        local Pivot = v.Rig:GetPivot();
        local u25 = CFrame.new(v.Base.Position) * CFrame.Angles(0, 1.3962634015954636, 0) * (v.Base - v.Base.Position);
        u24:Spawn(function() -- Line: 101
            -- upvalues: u24 (copy), v (copy), Pivot (copy), u25 (copy), setFade (ref)
            u24:Animate(0.45, function(p26) -- Line: 102
                -- upvalues: v (ref), Pivot (ref), u25 (ref), setFade (ref)
                v.Rig:PivotTo(Pivot:Lerp(u25, p26));
                setFade(v.Rig, 0);
            end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        end);
    end;

    task.wait(0.5);
    local Thud = u2.Thud;

    if Thud then
        u24:Sound(Thud[1], Thud[2], 0.7);
    end;

    u24:Shake(0.25, 0.45);
end;

return v1;
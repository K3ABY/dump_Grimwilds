-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Creak = { "rbxassetid://130227939296126", 0.7 },
    Rustle = { "rbxassetid://80777518447737", 1 },
    Snatch = { "rbxassetid://72125438596885", 1 },
    Thud = { "rbxassetid://119191624488054", 0.9 }
};

local function play(p3, p4, p5) -- Line: 12
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        p3:Sound(v6[1], v6[2], p5);
    end;
end;

function v1.Start(p7) -- Line: 17
    local u8 = {};
    p7.Hut = u8;
    u8.Hermit = p7:Actor("Hermit");
    local v9 = u8.Hermit and u8.Hermit:GetPivot();
    u8.HermitBase = v9;

    if u8.Hermit then
        local v10 = u8.Hermit:FindFirstChildOfClass("Humanoid");

        if v10 then
            v10 = v10:FindFirstChildOfClass("Animator") or Instance.new("Animator", v10);
        end;

        if v10 then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://98331986484028";
            u8.Idle = v10:LoadAnimation(Animation);
            u8.Idle.Looped = true;
            u8.Idle:Play(0, 1, 0.6);
        end;
    end;

    local v11 = p7:Target("Kettle");
    local v12;

    if v11 then
        v12 = v11:FindFirstChild("PotLid");
    else
        v12 = v11;
    end;

    u8.Lid = v12;
    u8.LidBase = u8.Lid and u8.Lid.CFrame;

    if v11 then
        v11 = v11:FindFirstChild("PotKnob");
    end;

    u8.Knob = v11;
    u8.KnobBase = u8.Knob and u8.Knob.CFrame;
    u8.Sticks = {};
    local v13 = p7:Target("Sticks");

    for _, v in v13 and v13:GetChildren() or {} do
        if v:IsA("BasePart") and v.Name == "Stick" then
            table.insert(u8.Sticks, {
                Part = v,
                Base = v.CFrame
            });
        end;
    end;

    local v14 = p7.Scene:FindFirstChild("Dressing") and p7.Scene.Dressing:FindFirstChild("Smoke");

    if v14 then
        v14 = v14:FindFirstChild("Steam");
    end;

    u8.Steam = v14;
    u8.Boil = 0;
    p7:Loop("Hut", function(p15) -- Line: 43
        -- upvalues: u8 (copy)
        local v16 = u8.Boil * math.sin(p15 * 40) * 0.04;

        if u8.Lid then
            local Lid = u8.Lid;
            local LidBase = u8.LidBase;
            local math_max_ret = math.max(v16, 0);
            Lid.CFrame = LidBase + Vector3.new(0, math_max_ret, 0);
        end;

        if u8.Knob then
            local Knob = u8.Knob;
            local KnobBase = u8.KnobBase;
            local math_max_ret = math.max(v16, 0);
            Knob.CFrame = KnobBase + Vector3.new(0, math_max_ret, 0);
        end;
    end);
end;

function v1.Node(p17) -- Line: 50
    if p17.CamTo ~= p17.Home then
        p17:MoveCamera(p17.Home, 0.8);
    end;
end;

function v1.Stop(p18) -- Line: 54
    local Hut = p18.Hut;

    if Hut and Hut.Idle then
        Hut.Idle:Stop(0);
    end;
end;

function Beats.Tea(p19) -- Line: 60
    -- upvalues: u2 (copy)
    local Hut = p19.Hut;
    p19:FocusOn("Kettle", 0.5);
    local Creak = u2.Creak;

    if Creak then
        p19:Sound(Creak[1], Creak[2], 1.4);
    end;

    if Hut.Steam then
        Hut.Steam:Emit(14);
    end;

    p19:Animate(0.8, function(p20) -- Line: 65
        -- upvalues: Hut (copy)
        Hut.Boil = math.sin(p20 * 3.141592653589793);
    end);

    if Hut.Steam then
        Hut.Steam:Emit(10);
    end;
end;

function Beats.Ask(p21) -- Line: 70
    -- upvalues: u2 (copy)
    local Hut = p21.Hut;

    if not (Hut.Hermit and Hut.HermitBase) then
        return;
    end;

    p21:FocusOn("Hermit", 0.5);
    local Rustle = u2.Rustle;

    if Rustle then
        p21:Sound(Rustle[1], Rustle[2], 0.8);
    end;

    p21:Animate(0.6, function(p22) -- Line: 75
        -- upvalues: Hut (copy)
        Hut.Hermit:PivotTo(Hut.HermitBase * CFrame.Angles(0, -0.4363323129985824 * p22, 0));
    end, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
end;

function Beats.Pick(p23) -- Line: 81
    -- upvalues: u2 (copy)
    local Hut = p23.Hut;
    p23:FocusOn("Sticks", 0.5);
    local u24 = Hut.Sticks[1];

    if not u24 then
        return;
    end;

    local Snatch = u2.Snatch;

    if Snatch then
        p23:Sound(Snatch[1], Snatch[2], 1.1);
    end;

    p23:Animate(0.7, function(p25) -- Line: 87
        -- upvalues: u24 (copy)
        local v26 = math.sin(p25 * 3.141592653589793) * 1.6;
        u24.Part.CFrame = u24.Base * CFrame.new(0, 0, 0) + Vector3.new(0, v26, -4 * p25);
        u24.Part.CFrame = u24.Part.CFrame * CFrame.Angles(0, p25 * 3.141592653589793 * 2, 0);
        u24.Part.LocalTransparencyModifier = math.clamp((p25 - 0.6) * 2.5, 0, 1);
    end);
end;

function Beats.Rise(p27) -- Line: 96
    -- upvalues: u2 (copy)
    local Hut = p27.Hut;

    if not (Hut.Hermit and Hut.HermitBase) then
        return;
    end;

    p27:FocusOn("Hermit", 0.4);
    local Pivot = Hut.Hermit:GetPivot();
    local LookVector = Hut.HermitBase.LookVector;
    local Rustle = u2.Rustle;

    if Rustle then
        p27:Sound(Rustle[1], Rustle[2], 1.2);
    end;

    p27:Animate(0.7, function(p28) -- Line: 103
        -- upvalues: Hut (copy), Pivot (copy), LookVector (copy)
        Hut.Hermit:PivotTo(Pivot:Lerp(Hut.HermitBase * CFrame.Angles(0, -0.4363323129985824, 0), p28) + LookVector * 1.4 * p28);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local Thud = u2.Thud;

    if Thud then
        p27:Sound(Thud[1], Thud[2], 1.1);
    end;

    p27:Shake(0.15, 0.3);
end;

return v1;
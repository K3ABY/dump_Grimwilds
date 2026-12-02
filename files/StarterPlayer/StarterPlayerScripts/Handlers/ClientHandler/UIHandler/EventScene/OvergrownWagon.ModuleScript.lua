-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Creak = { "rbxassetid://130227939296126", 0.7 },
    Rustle = { "rbxassetid://80777518447737", 1 },
    Snatch = { "rbxassetid://72125438596885", 1.1 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Rumble = { "rbxassetid://108087747793625", 0.7 }
};

local function play(p3, p4, p5) -- Line: 13
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        p3:Sound(v6[1], v6[2], p5);
    end;
end;

function v1.Start(p7) -- Line: 18
    local u8 = {};
    p7.Wagon = u8;
    u8.Bramble = p7:Actor("Bramble");
    local v9 = u8.Bramble and u8.Bramble:GetPivot();
    u8.BrambleBase = v9;

    if u8.Bramble then
        local v10 = u8.Bramble:FindFirstChildOfClass("Humanoid");

        if v10 then
            v10 = v10:FindFirstChildOfClass("Animator") or Instance.new("Animator", v10);
        end;

        if v10 then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://125021901757433";
            u8.Idle = v10:LoadAnimation(Animation);
            u8.Idle.Looped = true;
            u8.Idle:Play(0, 1, 0.6);
        end;
    end;

    u8.Briars = {};

    for _, child in p7.Scene.Set:GetChildren() do
        if child:IsA("BasePart") and child.Name == "Briar" then
            table.insert(u8.Briars, {
                Part = child,
                Base = child.CFrame
            });
        end;
    end;

    u8.Webs = {};

    for _, v in p7:Target("Webbing") and (p7:Target("Webbing"):GetChildren() or {}) or {} do
        if v:IsA("BasePart") and v.Name == "Web" then
            table.insert(u8.Webs, {
                Part = v,
                Base = v.CFrame
            });
        end;
    end;

    u8.Crates = {};

    for _, v in p7:Target("Crate") and (p7:Target("Crate"):GetChildren() or {}) or {} do
        if v:IsA("Model") then
            local Crates = u8.Crates;
            local v11 = {
                Model = v,
                Base = v:GetPivot()
            };
            table.insert(Crates, v11);
        end;
    end;

    u8.Tension = 0;
    p7:Loop("Wagon", function(p12) -- Line: 44
        -- upvalues: u8 (copy)
        for i, v in u8.Briars do
            local v13 = math.sin(p12 * 1.3 + i) * 0.02 + u8.Tension * math.sin(p12 * 22 + i) * 0.04;
            v.Part.CFrame = v.Base * CFrame.Angles(0, 0, v13);
        end;
    end);
end;

function v1.Node(p14) -- Line: 52
    if p14.CamTo ~= p14.Home then
        p14:MoveCamera(p14.Home, 0.8);
    end;
end;

function v1.Stop(p15) -- Line: 56
    if p15.Wagon and p15.Wagon.Idle then
        p15.Wagon.Idle:Stop(0);
    end;
end;

function Beats.Pry(p16) -- Line: 60
    -- upvalues: u2 (copy)
    local Wagon = p16.Wagon;
    p16:FocusOn("Crate", 0.5);
    local Creak = u2.Creak;

    if Creak then
        p16:Sound(Creak[1], Creak[2], 1.2);
    end;

    local u17 = Wagon.Crates[1];

    if u17 then
        p16:Animate(0.5, function(p18) -- Line: 66
            -- upvalues: u17 (copy)
            u17.Model:PivotTo(u17.Base * CFrame.Angles(0, 0, math.sin(p18 * 3.141592653589793 * 6) * 0.04));
        end);
    end;

    local Rustle = u2.Rustle;

    if Rustle then
        p16:Sound(Rustle[1], Rustle[2], 0.7);
    end;

    p16:Animate(0.5, function(p19) -- Line: 71
        -- upvalues: Wagon (copy)
        Wagon.Tension = p19;
    end);
    p16:Shake(0.12, 0.3);
end;

function Beats.Cut(p20) -- Line: 75
    -- upvalues: u2 (copy)
    local Wagon = p20.Wagon;
    p20:FocusOn("Webbing", 0.5);
    local Snatch = u2.Snatch;

    if Snatch then
        p20:Sound(Snatch[1], Snatch[2], 0.9);
    end;

    p20:Animate(0.7, function(p21) -- Line: 79
        -- upvalues: Wagon (copy)
        for i, v in Wagon.Webs do
            local math_clamp_ret = math.clamp(p21 * 1.4 - (i - 1) * 0.2, 0, 1);
            v.Part.CFrame = v.Base - Vector3.new(0, math_clamp_ret * 2.4 * math_clamp_ret, 0);
            v.Part.LocalTransparencyModifier = math_clamp_ret;
        end;
    end);
    local Rustle = u2.Rustle;

    if Rustle then
        p20:Sound(Rustle[1], Rustle[2], 0.6);
    end;

    p20:Animate(0.4, function(p22) -- Line: 87
        -- upvalues: Wagon (copy)
        Wagon.Tension = p22;
    end);
end;

function Beats.Wake(p23) -- Line: 90
    -- upvalues: u2 (copy)
    local Wagon = p23.Wagon;

    if not (Wagon.Bramble and Wagon.BrambleBase) then
        return;
    end;

    p23:FocusOn("Bramble", 0.4);
    local Rumble = u2.Rumble;

    if Rumble then
        p23:Sound(Rumble[1], Rumble[2], 0.8);
    end;

    local u24 = Wagon.Bramble:GetAttribute("RiseBy") or 4;
    p23:Animate(0.9, function(p25) -- Line: 96
        -- upvalues: Wagon (copy), u24 (copy)
        Wagon.Bramble:PivotTo(Wagon.BrambleBase + Vector3.new(0, u24 * p25, 0));
        Wagon.Tension = 1;
    end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    local Thud = u2.Thud;

    if Thud then
        p23:Sound(Thud[1], Thud[2], 0.7);
    end;

    p23:Shake(0.3, 0.5);
end;

return v1;
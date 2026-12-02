-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Pluck = { "rbxassetid://72125438596885", 1 },
    Rustle = { "rbxassetid://80777518447737", 1 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Rumble = { "rbxassetid://108087747793625", 0.7 }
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
    p7.Ring = u8;
    u8.Host = p7:Actor("Host");
    local v9 = u8.Host and u8.Host:GetPivot();
    u8.HostBase = v9;

    if u8.Host then
        local v10 = u8.Host:FindFirstChildOfClass("Humanoid");

        if v10 then
            v10 = v10:FindFirstChildOfClass("Animator") or Instance.new("Animator", v10);
        end;

        if v10 then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://108626822034868";
            u8.Idle = v10:LoadAnimation(Animation);
            u8.Idle.Looped = true;
            u8.Idle:Play(0, 1, 0.7);
        end;
    end;

    u8.Caps = {};
    local v11 = p7:Target("Ring");

    for _, v in v11 and v11:GetChildren() or {} do
        if v:IsA("Model") then
            local Caps = u8.Caps;
            local v12 = {
                Model = v,
                Base = v:GetPivot()
            };
            table.insert(Caps, v12);
        end;
    end;

    local v13 = p7:Target("Cap");
    u8.Cap = v13 and {
        Model = v13,
        Base = v13:GetPivot()
    };
    u8.Pulse = 0;
    p7:Loop("Ring", function(p14) -- Line: 38
        -- upvalues: u8 (copy)
        for i, v in u8.Caps do
            local v15 = math.sin(p14 * 1.6 + i * 0.9) * (0.02 + u8.Pulse * 0.06);
            v.Model:PivotTo(v.Base * CFrame.new(0, v15, 0));
        end;

        if u8.Trip then
            u8.Trip.TintColor = Color3.new(1, 1, 1):Lerp(Color3.fromHSV(p14 * 0.25 % 1, 0.5, 1), u8.TripAmount or 0);
            u8.Trip.Saturation = 0.6 * (u8.TripAmount or 0);
        end;
    end);
end;

function v1.Node(p16) -- Line: 50
    if p16.CamTo ~= p16.Home then
        p16:MoveCamera(p16.Home, 0.8);
    end;
end;

function v1.Stop(p17) -- Line: 54
    local Ring = p17.Ring;

    if not Ring then
        return;
    end;

    if Ring.Idle then
        Ring.Idle:Stop(0);
    end;

    if Ring.Trip then
        Ring.Trip:Destroy();
        Ring.Trip = nil;
    end;
end;

function Beats.Eat(p18) -- Line: 62
    -- upvalues: u2 (copy)
    local Ring = p18.Ring;
    p18:FocusOn("Cap", 0.5);
    local Pluck = u2.Pluck;

    if Pluck then
        p18:Sound(Pluck[1], Pluck[2], 1.3);
    end;

    if Ring.Cap then
        p18:Animate(0.6, function(p19) -- Line: 67
            -- upvalues: Ring (copy)
            Ring.Cap.Model:PivotTo(Ring.Cap.Base + Vector3.new(0, 0.6 * p19, 0));

            for _, descendant in Ring.Cap.Model:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = p19;
                end;
            end;
        end);
    end;

    Ring.Trip = Instance.new("ColorCorrectionEffect");
    Ring.Trip.Name = "RingSceneTrip";
    Ring.Trip.Parent = game:GetService("Lighting");
    p18:Animate(0.8, function(p20) -- Line: 77
        -- upvalues: Ring (copy)
        Ring.TripAmount = p20;
        Ring.Pulse = p20;
    end);
    p18:Shake(0.08, 0.6);
end;

function Beats.Harvest(p21) -- Line: 85
    -- upvalues: u2 (copy)
    local Ring = p21.Ring;
    p21:FocusOn("Ring", 0.5);
    local Rustle = u2.Rustle;

    if Rustle then
        p21:Sound(Rustle[1], Rustle[2], 1.2);
    end;

    local u22 = {};

    for i, v in Ring.Caps do
        if i % 2 == 0 then
            table.insert(u22, v);
        end;
    end;

    p21:Animate(0.9, function(p23) -- Line: 93
        -- upvalues: u22 (copy), Ring (copy)
        for i, v in u22 do
            local math_clamp_ret = math.clamp(p23 * #u22 - (i - 1), 0, 1);

            for _, descendant in v.Model:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = math_clamp_ret;
                end;
            end;
        end;

        Ring.Pulse = p23;
    end);
end;

function Beats.Wake(p24) -- Line: 104
    -- upvalues: u2 (copy)
    local Ring = p24.Ring;

    if not (Ring.Host and Ring.HostBase) then
        return;
    end;

    p24:FocusOn("Host", 0.4);
    local Rumble = u2.Rumble;

    if Rumble then
        p24:Sound(Rumble[1], Rumble[2], 0.9);
    end;

    local u25 = Ring.Host:GetAttribute("RiseBy") or 6;
    Ring.Pulse = 1;
    p24:Animate(1, function(p26) -- Line: 111
        -- upvalues: Ring (copy), u25 (copy)
        Ring.Host:PivotTo(Ring.HostBase + Vector3.new(0, u25 * p26, 0));
    end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    local Thud = u2.Thud;

    if Thud then
        p24:Sound(Thud[1], Thud[2], 0.6);
    end;

    p24:Shake(0.25, 0.5);
end;

return v1;
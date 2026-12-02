-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {},
    Hover = {}
};
local Beats = v1.Beats;
local Hover = v1.Hover;
local u2 = {
    Pouch = { "rbxassetid://85275364470167", 0.8 },
    Shake = { "rbxassetid://86571610491535", 0.9 },
    Chuckle = { "rbxassetid://140352776828004", 1 },
    Roar = { "rbxassetid://115641632658356", 1 },
    Smash = { "rbxassetid://124512604399992", 1.1 },
    Rustle = { "rbxassetid://80777518447737", 0.8 }
};

local function play(p3, p4, p5) -- Line: 15
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        p3:Sound(v6[1], v6[2], p5);
    end;
end;

function v1.Start(p7) -- Line: 20
    local v8 = {};
    p7.Troll = v8;
    v8.Rig = p7:Actor("Troll");
    local v9 = v8.Rig and v8.Rig:GetPivot();
    v8.Base = v9;

    if v8.Rig then
        local v10 = v8.Rig:FindFirstChildOfClass("Humanoid");

        if v10 then
            v10 = v10:FindFirstChildOfClass("Animator") or Instance.new("Animator", v10);
        end;

        if v10 then
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://88465080704307";
            v8.Idle = v10:LoadAnimation(Animation);
            v8.Idle.Looped = true;
            v8.Idle:Play(0, 1, 0.5);
        end;
    end;

    v8.Purse = p7:Target("Purse");
    v8.PurseParts = {};

    for _, v in v8.Purse and (v8.Purse:GetChildren() or {}) or {} do
        if v:IsA("BasePart") and v.Name ~= "Hit" then
            table.insert(v8.PurseParts, {
                Part = v,
                Base = v.CFrame
            });
        end;
    end;

    v8.Sign = p7:Target("Sign");
    local v11 = v8.Sign and v8.Sign:GetPivot();
    v8.SignBase = v11;
end;

function v1.Node(p12) -- Line: 44
    if p12.CamTo ~= p12.Home then
        p12:MoveCamera(p12.Home, 0.8);
    end;
end;

function v1.Stop(p13) -- Line: 48
    local Troll = p13.Troll;

    if Troll and Troll.Idle then
        Troll.Idle:Stop(0);
    end;
end;

function Hover.Sign(p14, p15) -- Line: 53
    -- upvalues: u2 (copy)
    local Troll = p14.Troll;

    if not (Troll.Sign and Troll.SignBase) then
        return false;
    end;

    local Shake = u2.Shake;

    if Shake then
        p14:Sound(Shake[1], Shake[2], 1.3);
    end;

    p14:Animate(0.35, function(p16) -- Line: 57
        -- upvalues: Troll (copy)
        Troll.Sign:PivotTo(Troll.SignBase * CFrame.Angles(0, 0, math.sin(p16 * 3.141592653589793 * 2) * 0.035 * (1 - p16)));
    end);
    Troll.Sign:PivotTo(Troll.SignBase);

    return true;
end;

function Hover.Troll(p17, p18) -- Line: 64
    -- upvalues: u2 (copy)
    local Troll = p17.Troll;

    if not (Troll.Rig and Troll.Base) then
        return false;
    end;

    local Rustle = u2.Rustle;

    if Rustle then
        p17:Sound(Rustle[1], Rustle[2], 0.6);
    end;

    p17:Animate(0.45, function(p19) -- Line: 68
        -- upvalues: Troll (copy)
        local Rig = Troll.Rig;
        local Base = Troll.Base;
        local v20 = math.sin(p19 * 3.141592653589793) * 0.35;
        Rig:PivotTo(Base + Vector3.new(0, v20, 0));
    end, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    Troll.Rig:PivotTo(Troll.Base);

    return true;
end;

function Beats.Pay(p21) -- Line: 75
    -- upvalues: u2 (copy)
    local Troll = p21.Troll;
    p21:FocusOn("Purse", 0.4);
    local Pouch = u2.Pouch;

    if Pouch then
        p21:Sound(Pouch[1], Pouch[2], 1.1);
    end;

    local u22;

    if Troll.Base then
        u22 = Troll.Base.Position + Troll.Base.LookVector * 1.5 + Vector3.new(0, 1, 0) or nil;
    else
        u22 = nil;
    end;

    if u22 then
        p21:Animate(0.8, function(p23) -- Line: 81
            -- upvalues: Troll (copy), u22 (copy)
            for _, v in Troll.PurseParts do
                local v24 = v.Base.Position:Lerp(u22, p23);
                local Part = v.Part;
                local CFrame_new = CFrame.new;
                local v25 = math.sin(p23 * 3.141592653589793) * 6;
                Part.CFrame = CFrame_new(v24 + Vector3.new(0, v25, 0)) * v.Base.Rotation;
                v.Part.LocalTransparencyModifier = math.clamp((p23 - 0.8) * 5, 0, 1);
            end;
        end);
    end;

    p21:MoveCamera(p21.Home, 0.4);
    local Shake = u2.Shake;

    if Shake then
        p21:Sound(Shake[1], Shake[2], 0.9);
    end;

    task.wait(0.45);
    local Shake2 = u2.Shake;

    if Shake2 then
        p21:Sound(Shake2[1], Shake2[2], 0.8);
    end;

    task.wait(0.3);
    local Chuckle = u2.Chuckle;

    if Chuckle then
        p21:Sound(Chuckle[1], Chuckle[2], 0.9);
    end;

    if Troll.Rig and Troll.Base then
        p21:Animate(0.8, function(p26) -- Line: 97
            -- upvalues: Troll (copy)
            Troll.Rig:PivotTo(Troll.Base * CFrame.new(0, -0.4 * p26, 0.8 * p26) * CFrame.Angles(0.1 * p26, 0, 0));
        end, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    end;
end;

function Beats.Sneak(p27) -- Line: 103
    -- upvalues: u2 (copy)
    local Troll = p27.Troll;
    p27:FocusOn("Parapet", 0.6);
    local Rustle = u2.Rustle;

    if Rustle then
        p27:Sound(Rustle[1], Rustle[2], 0.7);
    end;

    if Troll.Rig and Troll.Base then
        p27:Animate(1, function(p28) -- Line: 108
            -- upvalues: Troll (copy)
            local v29 = math.sin(p28 * 3.141592653589793 * 2) * 0.18;
            Troll.Rig:PivotTo(Troll.Base + Vector3.new(0, -0.5 * p28 + v29, 0));
        end, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    end;
end;

function Beats.Refuse(p30) -- Line: 115
    -- upvalues: u2 (copy)
    local Troll = p30.Troll;
    p30:FocusOn("Sign", 0.35);

    if Troll.Sign and Troll.SignBase then
        local Shake = u2.Shake;

        if Shake then
            p30:Sound(Shake[1], Shake[2], 0.7);
        end;

        p30:Animate(0.3, function(p31) -- Line: 120
            -- upvalues: Troll (copy)
            Troll.Sign:PivotTo(Troll.SignBase * CFrame.Angles(0, 0, math.sin(p31 * 3.141592653589793 * 3) * 0.06 * (1 - p31)));
        end);
    end;

    p30:FocusOn("Troll", 0.35);
    local Roar = u2.Roar;

    if Roar then
        p30:Sound(Roar[1], Roar[2], 1);
    end;

    if Troll.Rig and Troll.Base then
        local Pivot = Troll.Rig:GetPivot();
        p30:Animate(0.6, function(p32) -- Line: 128
            -- upvalues: Troll (copy), Pivot (copy)
            Troll.Rig:PivotTo(Pivot:Lerp(Troll.Base * CFrame.new(0, 0.9, -1.2), p32));
        end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    end;

    local Smash = u2.Smash;

    if Smash then
        p30:Sound(Smash[1], Smash[2], 1);
    end;

    p30:Shake(0.3, 0.5);
end;

return v1;
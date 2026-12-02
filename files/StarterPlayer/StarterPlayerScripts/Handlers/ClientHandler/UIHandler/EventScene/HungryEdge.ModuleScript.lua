-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {},
    Hover = {}
};
local Beats = v1.Beats;
local u2 = {
    Hum = { "rbxassetid://140727936344851", 0.8 },
    Shimmer = { "rbxassetid://76031123285521", 0.6 },
    Knock = { "rbxassetid://87015352274239", 0.7 },
    Crack = { "rbxassetid://94570553916689", 0.9 },
    Whisper = { "rbxassetid://90110507552678", 0.7 },
    Splash = { "rbxassetid://110385681577265", 1.1 },
    Rumble = { "rbxassetid://108087747793625", 0.8 },
    Rise = { "rbxassetid://85425939728944", 0.9 }
};

local function play(p3, p4, p5, p6) -- Line: 18
    -- upvalues: u2 (copy)
    local v7 = u2[p4];

    if v7 then
        p3:Sound(v7[1], v7[2], p5, p6);
    end;
end;

local function clip(p8, p9, p10, p11) -- Line: 25
    if p8 then
        p8 = p8:FindFirstChildOfClass("Humanoid");
    end;

    if not p8 then
        return nil;
    end;

    local v12 = p8:FindFirstChildOfClass("Animator");

    if not v12 then
        v12 = Instance.new("Animator");
        v12.Parent = p8;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p9;
    local v13 = v12:LoadAnimation(Animation);
    v13.Looped = p10 == true;
    v13.Priority = p11 or Enum.AnimationPriority.Action;

    return v13;
end;

local function place(p14, p15, p16, p17) -- Line: 43
    if p14.Edge and p14.EdgeBase then
        p14.Lift = p15;
        p14.Yaw = p16;
        p14.Pitch = p17;
        p14.Edge:PivotTo(p14.EdgeBase * CFrame.new(0, p15 + p14.Bob, 0) * CFrame.Angles(0, p16, 0) * CFrame.Angles(p17, 0, 0));
    end;
end;

function v1.Start(p18) -- Line: 50
    -- upvalues: clip (copy), place (copy)
    local u19 = {
        Lift = 0,
        Yaw = 0,
        Pitch = 0,
        Bob = 0,
        Flare = 0,
        Glow = {},
        Lights = {},
        Ripples = {},
        Stone = {}
    };
    p18.Hunger = u19;
    u19.Edge = p18:Actor("Edgebound");
    local v20 = u19.Edge and u19.Edge:GetPivot();
    u19.EdgeBase = v20;
    local v21 = clip(u19.Edge, "rbxassetid://119940619744979", true, Enum.AnimationPriority.Idle);
    u19.Tracks = { v21 };

    if v21 then
        v21:Play(0);
    end;

    local v22 = p18:Target("Stone");

    if v22 then
        u19.Stone = p18:VisualParts(v22);
    end;

    local Dressing = p18.Scene:FindFirstChild("Dressing");

    for _, v in Dressing and Dressing:GetDescendants() or {} do
        if v:IsA("BasePart") and (v.Name == "Glow" or v.Name == "GlowSoft") then
            table.insert(u19.Glow, { v, v.Transparency, #u19.Glow * 0.9 });
        elseif v:IsA("BasePart") and v.Name == "Ripple" then
            table.insert(u19.Ripples, {
                v,
                v.CFrame,
                v.Size,
                v.Transparency,
                #u19.Ripples * 1.3
            });
        elseif v:IsA("PointLight") then
            table.insert(u19.Lights, {
                v,
                v.Brightness,
                #u19.Lights * 2.1,
                v.Parent.Name == "HungerLight"
            });
        end;
    end;

    p18:Loop("Water", function(p23) -- Line: 74
        -- upvalues: u19 (copy), place (ref)
        local v24 = math.sin(p23 * 1.3) * 0.5 + 0.5;

        for _, v in u19.Lights do
            local v25 = v[4] and v24 * 0.35 + 0.8 or 0.92 + math.noise(p23 * 1.8 + v[3], 0.4) * 0.16;
            v[1].Brightness = v[2] * (v25 + (v[4] and u19.Flare * 1.6 or u19.Flare * 0.3));
        end;

        for _, v in u19.Glow do
            local v26 = math.sin(p23 * 1.3 + v[3]) * 0.08;
            v[1].Transparency = math.clamp(v[2] + v26 - u19.Flare * 0.5, 0, 1);
        end;

        for _, v in u19.Ripples do
            local v27 = (p23 * 0.35 + v[5]) % 1;
            local v28 = 1 + v27 * 0.35;
            v[1].Size = Vector3.new(v[3].X * v28, v[3].Y, v[3].Z * v28);
            v[1].CFrame = v[2];
            v[1].Transparency = v[4] + (1 - v[4]) * v27;
        end;

        if not u19.Busy then
            u19.Bob = math.sin(p23 * 1.05) * 0.035;
            place(u19, u19.Lift, u19.Yaw, u19.Pitch);
        end;
    end);
end;

function v1.Node(p29) -- Line: 98
    if p29.CamTo ~= p29.Home then
        p29:MoveCamera(p29.Home, 0.8);
    end;
end;

function v1.Stop(p30) -- Line: 104
    local Hunger = p30.Hunger;

    if Hunger and Hunger.Tracks then
        for _, v in Hunger.Tracks do
            v:Stop(0);
        end;
    end;
end;

function Beats.Reach(u31) -- Line: 113
    -- upvalues: u2 (copy), place (copy)
    local Hunger = u31.Hunger;
    u31:FocusOn("Blade", 0.6);
    local Hum = u2.Hum;

    if Hum then
        u31:Sound(Hum[1], Hum[2], 0.75, nil);
    end;

    u31:Animate(0.5, function(p32) -- Line: 117
        -- upvalues: Hunger (copy)
        Hunger.Flare = 0.9 * p32;
    end);
    Hunger.Busy = true;
    local Rise = u2.Rise;

    if Rise then
        u31:Sound(Rise[1], Rise[2], 0.85, nil);
    end;

    local Lift = Hunger.Lift;
    local Bob = Hunger.Bob;
    u31:Animate(1.1, function(p33) -- Line: 123
        -- upvalues: Hunger (copy), Bob (copy), place (ref), Lift (copy), u31 (copy), u2 (ref)
        Hunger.Bob = Bob * (1 - p33);
        place(Hunger, Lift + 1.15 * p33, 0, 0.10471975511965978 * p33);

        if p33 > 0.55 and not Hunger.Splashed then
            Hunger.Splashed = true;
            local v34 = u31;
            local Splash = u2.Splash;

            if Splash then
                v34:Sound(Splash[1], Splash[2], 0.9, nil);
            end;
        end;
    end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    u31:Shake(0.14, 0.45);
    local Rumble = u2.Rumble;

    if Rumble then
        u31:Sound(Rumble[1], Rumble[2], 1.1, nil);
    end;

    u31:Animate(0.5, function(p35) -- Line: 133
        -- upvalues: Hunger (copy)
        Hunger.Flare = 0.9 * (1 - p35) + 0.2 * p35;
    end);
end;

function Beats.Break(p36) -- Line: 138
    -- upvalues: u2 (copy), place (copy)
    local Hunger = p36.Hunger;
    p36:FocusOn("Stone", 0.5);
    task.wait(0.25);
    local v37 = Hunger.Stone[1];
    local Crack = u2.Crack;

    if Crack then
        p36:Sound(Crack[1], Crack[2], 0.9, v37);
    end;

    p36:Hop(Hunger.Stone, 0.07, 0, 0.25);
    p36:Shake(0.1, 0.3);
    task.wait(0.35);
    local Whisper = u2.Whisper;

    if Whisper then
        p36:Sound(Whisper[1], Whisper[2], 0.8, nil);
    end;

    Hunger.Busy = true;
    local Lift = Hunger.Lift;
    local Bob = Hunger.Bob;
    local u38;

    if Hunger.EdgeBase and Hunger.Stone[1] then
        local v39 = Hunger.EdgeBase:PointToObjectSpace(Hunger.Stone[1].Position);
        u38 = math.atan2(-v39.X, -v39.Z);
    else
        u38 = 0;
    end;

    p36:Animate(0.9, function(p40) -- Line: 154
        -- upvalues: Hunger (copy), Bob (copy), place (ref), Lift (copy), u38 (ref)
        Hunger.Flare = math.sin(p40 * 3.141592653589793 * 0.5) * 1.1;
        Hunger.Bob = Bob * (1 - p40);
        place(Hunger, Lift + 0.6 * p40, u38 * 0.45 * p40, 0);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local Rumble = u2.Rumble;

    if Rumble then
        p36:Sound(Rumble[1], Rumble[2], 0.9, nil);
    end;

    p36:Shake(0.16, 0.5);
    p36:Animate(0.5, function(p41) -- Line: 161
        -- upvalues: Hunger (copy)
        Hunger.Flare = 1.1 * (1 - p41) + 0.35 * p41;
    end);
end;

function v1.Hover.Blade(u42) -- Line: 166
    -- upvalues: u2 (copy), place (copy)
    local Hunger = u42.Hunger;

    if not Hunger or (Hunger.Busy or Hunger.Swelling) then
        return false;
    end;

    Hunger.Swelling = true;
    local Shimmer = u2.Shimmer;

    if Shimmer then
        u42:Sound(Shimmer[1], Shimmer[2], 1.15, nil);
    end;

    u42:Spawn(function() -- Line: 173
        -- upvalues: u42 (copy), Hunger (copy), place (ref)
        u42:Animate(0.35, function(p43) -- Line: 174
            -- upvalues: Hunger (ref), place (ref)
            local math_sin_ret = math.sin(p43 * 3.141592653589793);
            Hunger.Flare = math_sin_ret * 0.45;
            place(Hunger, math_sin_ret * 0.1, 0, 0);
        end);
        Hunger.Swelling = nil;
    end);

    return true;
end;

function v1.Hover.Stone(p44) -- Line: 184
    -- upvalues: u2 (copy)
    local Hunger = p44.Hunger;

    if not Hunger or Hunger.Busy then
        return false;
    end;

    p44:Hop(Hunger.Stone, 0.04, 0, 0.22);
    local v45 = Hunger.Stone[1];
    local Knock = u2.Knock;

    if Knock then
        p44:Sound(Knock[1], Knock[2], 0.8, v45);
    end;

    return true;
end;

return v1;
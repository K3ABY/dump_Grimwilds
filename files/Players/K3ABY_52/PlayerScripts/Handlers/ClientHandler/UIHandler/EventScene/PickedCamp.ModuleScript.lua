-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Flare = { "rbxassetid://102832525881504", 1 },
    Ignite = { "rbxassetid://129731836568155", 1.2 },
    Rustle = { "rbxassetid://80777518447737", 1 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Pouch = { "rbxassetid://85275364470167", 0.9 }
};

local function play(p3, p4, p5, p6) -- Line: 16
    -- upvalues: u2 (copy)
    local v7 = u2[p4];

    if v7 then
        p3:Sound(v7[1], v7[2], p5, p6);
    end;
end;

local function clip(p8, p9, p10, p11) -- Line: 23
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

local function setFade(p14, p15) -- Line: 41
    for _, descendant in p14:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p15;
        end;
    end;
end;

function v1.Start(p16) -- Line: 49
    -- upvalues: clip (copy)
    local u17 = {};
    p16.Camp = u17;
    u17.Captain = p16:Actor("Captain");
    local v18 = u17.Captain and u17.Captain:GetPivot();
    u17.CaptainBase = v18;
    u17.Survivor = p16:Actor("Survivor");
    local v19 = u17.Survivor and u17.Survivor:GetPivot();
    u17.SurvivorBase = v19;
    u17.FlareParts = {};

    for _, v in { "LeftHand_GlowHot", "LeftHand_Glow" } do
        local v20 = u17.Captain and u17.Captain:FindFirstChild(v);

        if v20 then
            table.insert(u17.FlareParts, v20);
        end;
    end;

    u17.Flare = u17.FlareParts[1];
    local v21 = u17.Flare and u17.Flare:FindFirstChildOfClass("PointLight");
    u17.FlareLight = v21;
    u17.Idle = clip(u17.Captain, "rbxassetid://104367755887891", true, Enum.AnimationPriority.Idle);

    if u17.Idle then
        u17.Idle:Play(0.2, 1, 0.9);
    end;

    local v22 = p16:Target("Fire");
    u17.Fire = {};

    for _, v in v22 and v22:GetDescendants() or {} do
        if v:IsA("Light") then
            table.insert(u17.Fire, { v, v.Brightness });
        end;
    end;

    p16:Loop("Flicker", function(p23) -- Line: 76
        -- upvalues: u17 (copy)
        if u17.FlareLight then
            u17.FlareLight.Brightness = (u17.Hot and 3.2 or 1.6) * (0.8 + math.noise(p23 * 9, 1.3) * 0.4);
        end;

        for i, v in u17.Fire do
            v[1].Brightness = v[2] * (u17.Roar and 2.2 or 1) * (0.88 + math.noise(p23 * 3.1, i) * 0.24);
        end;
    end);
end;

function v1.Node(p24) -- Line: 86
    if p24.CamTo ~= p24.Home then
        p24:MoveCamera(p24.Home, 0.8);
    end;
end;

function v1.Stop(p25) -- Line: 92
    local Camp = p25.Camp;

    if Camp and Camp.Idle then
        Camp.Idle:Stop(0);
    end;
end;

function Beats.Chase(p26) -- Line: 99
    -- upvalues: u2 (copy)
    local Camp = p26.Camp;
    p26:FocusOn("Captain", 0.9);
    Camp.Hot = true;
    local Flare = Camp.Flare;
    local Flare2 = u2.Flare;

    if Flare2 then
        p26:Sound(Flare2[1], Flare2[2], 1, Flare);
    end;

    task.wait(0.4);
    local Rustle = u2.Rustle;

    if Rustle then
        p26:Sound(Rustle[1], Rustle[2], 0.9, nil);
    end;

    if Camp.Captain and Camp.CaptainBase then
        p26:Animate(0.6, function(p27) -- Line: 107
            -- upvalues: Camp (copy)
            Camp.Captain:PivotTo(Camp.CaptainBase * CFrame.Angles(0, math.sin(p27 * 3.141592653589793) * -0.4363323129985824, 0));
        end);
    end;
end;

function Beats.Ambush(p28) -- Line: 113
    -- upvalues: u2 (copy), setFade (copy)
    local Camp = p28.Camp;

    if not (Camp.Captain and Camp.CaptainBase) then
        return;
    end;

    local Whoosh = u2.Whoosh;

    if Whoosh then
        p28:Sound(Whoosh[1], Whoosh[2], 1.1, nil);
    end;

    p28:MoveCamera(p28.Home, 0.4);
    local u29 = (p28.Home.Position - Camp.CaptainBase.Position) * Vector3.new(1, 0, 1);
    p28:Animate(0.9, function(p30) -- Line: 121
        -- upvalues: Camp (copy), u29 (copy), setFade (ref)
        local v31 = -2.4 * p30 + math.sin(p30 * 3.141592653589793) * 1.2;
        local Vector3_new_ret = Vector3.new(0, v31, 0);
        Camp.Captain:PivotTo(Camp.CaptainBase + u29.Unit * 6 * p30 + Vector3_new_ret);
        setFade(Camp.Captain, (math.clamp((p30 - 0.7) / 0.3, 0, 1)));
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local Thud = u2.Thud;

    if Thud then
        p28:Sound(Thud[1], Thud[2], 0.8, nil);
    end;

    p28:Shake(0.3, 0.6);
end;

function Beats.Guard(p32) -- Line: 130
    -- upvalues: u2 (copy)
    local Camp = p32.Camp;
    p32:FocusOn("Camp", 0.7);
    local Pouch = u2.Pouch;

    if Pouch then
        p32:Sound(Pouch[1], Pouch[2], 0.9, nil);
    end;

    if Camp.Survivor and Camp.SurvivorBase then
        p32:Animate(0.5, function(p33) -- Line: 135
            -- upvalues: Camp (copy)
            Camp.Survivor:PivotTo(Camp.SurvivorBase * CFrame.Angles(0, 0.3490658503988659 * p33, 0));
        end);
    end;
end;

function Beats.Watch(p34) -- Line: 141
    -- upvalues: u2 (copy)
    local Camp = p34.Camp;
    p34:MoveCamera(p34.Home, 0.6);
    local Ignite = u2.Ignite;

    if Ignite then
        p34:Sound(Ignite[1], Ignite[2], 0.8, nil);
    end;

    Camp.Roar = true;
    task.wait(0.5);
    Camp.Hot = false;

    if Camp.Flare then
        p34:Animate(0.5, function(p35) -- Line: 149
            -- upvalues: Camp (copy)
            for _, v in Camp.FlareParts do
                v.LocalTransparencyModifier = p35;
            end;

            if Camp.FlareLight then
                Camp.FlareLight.Enabled = p35 < 0.95;
            end;
        end);
    end;

    Camp.Roar = false;
end;

return v1;
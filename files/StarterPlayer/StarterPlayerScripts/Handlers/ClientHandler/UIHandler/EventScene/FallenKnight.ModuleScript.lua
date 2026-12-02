-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Wind = { "rbxassetid://119400532848011", 0.6 },
    Chime = { "rbxassetid://111907630266326", 0.8 },
    Thud = { "rbxassetid://119191624488054", 0.8 },
    Rumble = { "rbxassetid://108087747793625", 0.7 },
    Shimmer = { "rbxassetid://84419255038388", 0.8 }
};
local Color3_fromRGB_ret = Color3.fromRGB(150, 196, 236);

local function play(p3, p4, p5, p6) -- Line: 17
    -- upvalues: u2 (copy)
    local v7 = u2[p4];

    if v7 then
        p3:Sound(v7[1], v7[2], p5, p6);
    end;
end;

local function clip(p8, p9, p10, p11) -- Line: 22
    if p8 then
        p8 = p8:FindFirstChildOfClass("Humanoid");
    end;

    if not p8 then
        return nil;
    end;

    local v12 = p8:FindFirstChildOfClass("Animator") or Instance.new("Animator", p8);
    local Animation = Instance.new("Animation");
    Animation.AnimationId = p9;
    local v13 = v12:LoadAnimation(Animation);
    v13.Looped = p10 == true;
    v13.Priority = p11 or Enum.AnimationPriority.Action;

    return v13;
end;

local function setFade(p14, p15) -- Line: 34
    for _, descendant in p14:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p15;
        end;
    end;
end;

local function wisps(u16, u17, u18) -- Line: 40
    -- upvalues: Color3_fromRGB_ret (copy)
    u16:Spawn(function() -- Line: 41
        -- upvalues: u18 (copy), Color3_fromRGB_ret (ref), u16 (copy), u17 (copy)
        local u19 = {};

        for i = 1, u18 do
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret;
            Part.Shape = Enum.PartType.Ball;
            Part.Size = Vector3.new(0.18, 0.18, 0.18);
            Part.Parent = u16.Scene;
            u19[i] = {
                Part = Part,
                Angle = i / u18 * 3.141592653589793 * 2,
                Rise = 1 + math.random() * 1.5
            };
            local _ = i;
        end;

        u16:Animate(1.2, function(p20) -- Line: 51
            -- upvalues: u19 (copy), u17 (ref)
            for _, v in u19 do
                local v21 = v.Angle + p20 * 6;
                local v22 = 1.2 * (1 - p20 * 0.6);
                local Part = v.Part;
                local v23 = math.cos(v21) * v22;
                local v24 = v.Rise * p20;
                local v25 = math.sin(v21) * v22;
                Part.Position = u17 + Vector3.new(v23, v24, v25);
                v.Part.Transparency = p20;
            end;
        end, Enum.EasingStyle.Linear);

        for _, v in u19 do
            v.Part:Destroy();
        end;
    end);
end;

function v1.Start(p26) -- Line: 63
    -- upvalues: clip (copy), setFade (copy)
    local u27 = {};
    p26.Knight = u27;
    u27.Corpse = p26:Actor("Corpse");
    u27.Ghost = p26:Actor("Knight");
    local v28 = u27.Ghost and u27.Ghost:GetPivot();
    u27.GhostBase = v28;
    u27.Tracks = {};
    local v29 = clip(u27.Corpse, "rbxassetid://77217479915910", true, Enum.AnimationPriority.Action);

    if v29 then
        v29:Play(0);
        table.insert(u27.Tracks, v29);
    end;

    local v30 = clip(u27.Ghost, "rbxassetid://104367755887891", true, Enum.AnimationPriority.Idle);

    if v30 then
        v30:Play(0, 1, 0.7);
        table.insert(u27.Tracks, v30);
    end;

    if u27.Ghost then
        setFade(u27.Ghost, 1);
    end;

    local Cairn = p26.Scene.Dressing:FindFirstChild("Cairn");
    u27.Stones = {};

    for _, v in Cairn and Cairn:GetDescendants() or {} do
        if v:IsA("BasePart") then
            table.insert(u27.Stones, {
                Part = v,
                Base = v.CFrame
            });
            v.LocalTransparencyModifier = 1;
        end;
    end;

    local v31 = p26:Target("Shield");

    for _, v in v31 and v31:GetChildren() or {} do
        if v:IsA("BasePart") and v.Name ~= "Hit" then
            u27.Shield = v;
            u27.ShieldBase = v.CFrame;
        end;
    end;

    local ColdGlow = p26.Scene.Dressing:FindFirstChild("ColdGlow");

    if ColdGlow then
        ColdGlow = ColdGlow:FindFirstChildOfClass("PointLight");
    end;

    u27.Glow = ColdGlow;
    u27.GlowBase = u27.Glow and (u27.Glow.Brightness or 0.6) or 0.6;
    u27.GlowLevel = 1;
    p26:Loop("Knight", function(p32) -- Line: 88
        -- upvalues: u27 (copy)
        if u27.Glow then
            u27.Glow.Brightness = u27.GlowBase * u27.GlowLevel * (0.8 + math.noise(p32 * 3, 1.7) * 0.4);
        end;
    end);
end;

function v1.Node(p33) -- Line: 93
    if p33.CamTo ~= p33.Home then
        p33:MoveCamera(p33.Home, 0.8);
    end;
end;

function v1.Stop(p34) -- Line: 97
    for _, v in p34.Knight and p34.Knight.Tracks or {} do
        v:Stop(0);
    end;
end;

function Beats.Take(u35) -- Line: 101
    -- upvalues: u2 (copy), Color3_fromRGB_ret (copy)
    local Knight = u35.Knight;
    u35:FocusOn("Shield", 0.6);

    if Knight.Shield then
        local Thud = u2.Thud;

        if Thud then
            u35:Sound(Thud[1], Thud[2], 1.2, nil);
        end;

        u35:Animate(0.6, function(p36) -- Line: 106
            -- upvalues: Knight (copy)
            local Shield = Knight.Shield;
            local ShieldBase = Knight.ShieldBase;
            local v37 = math.sin(p36 * 3.141592653589793) * 0.8;
            Shield.CFrame = ShieldBase + Vector3.new(0, v37, -0.6 * p36);
        end);
    end;

    local Wind = u2.Wind;

    if Wind then
        u35:Sound(Wind[1], Wind[2], 0.7, nil);
    end;

    local u38 = Knight.Corpse and (Knight.Corpse:GetPivot().Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local u39 = 10;
    u35:Spawn(function() -- Line: 41
        -- upvalues: u39 (copy), Color3_fromRGB_ret (ref), u35 (copy), u38 (copy)
        local u40 = {};

        for i = 1, u39 do
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret;
            Part.Shape = Enum.PartType.Ball;
            Part.Size = Vector3.new(0.18, 0.18, 0.18);
            Part.Parent = u35.Scene;
            u40[i] = {
                Part = Part,
                Angle = i / u39 * 3.141592653589793 * 2,
                Rise = 1 + math.random() * 1.5
            };
            local _ = i;
        end;

        u35:Animate(1.2, function(p41) -- Line: 51
            -- upvalues: u40 (copy), u38 (ref)
            for _, v in u40 do
                local v42 = v.Angle + p41 * 6;
                local v43 = 1.2 * (1 - p41 * 0.6);
                local Part = v.Part;
                local v44 = math.cos(v42) * v43;
                local v45 = v.Rise * p41;
                local v46 = math.sin(v42) * v43;
                Part.Position = u38 + Vector3.new(v44, v45, v46);
                v.Part.Transparency = p41;
            end;
        end, Enum.EasingStyle.Linear);

        for _, v in u40 do
            v.Part:Destroy();
        end;
    end);
    u35:Animate(0.6, function(p47) -- Line: 112
        -- upvalues: Knight (copy)
        Knight.GlowLevel = 1 + p47 * 3;
    end);
    u35:Shake(0.1, 0.3);
end;

function Beats.Bury(p48) -- Line: 116
    -- upvalues: u2 (copy)
    local Knight = p48.Knight;
    p48:FocusOn("Earth", 0.6);

    for i, v in Knight.Stones do
        local v49 = 0.9 + i * 0.05;
        local Thud = u2.Thud;

        if Thud then
            p48:Sound(Thud[1], Thud[2], v49, nil);
        end;

        v.Part.LocalTransparencyModifier = 0;
        p48:Animate(0.22, function(p50) -- Line: 122
            -- upvalues: v (copy)
            v.Part.CFrame = v.Base + Vector3.new(0, 0.6 * (1 - p50), 0);
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    end;

    local Chime = u2.Chime;

    if Chime then
        p48:Sound(Chime[1], Chime[2], 1, nil);
    end;
end;

function Beats.Rise(p51) -- Line: 129
    -- upvalues: u2 (copy), setFade (copy)
    local Knight = p51.Knight;

    if not (Knight.Ghost and Knight.GhostBase) then
        return;
    end;

    p51:FocusOn("Knight", 0.5);
    local Rumble = u2.Rumble;

    if Rumble then
        p51:Sound(Rumble[1], Rumble[2], 0.8, nil);
    end;

    local Shimmer = u2.Shimmer;

    if Shimmer then
        p51:Sound(Shimmer[1], Shimmer[2], 0.7, nil);
    end;

    p51:Animate(0.9, function(p52) -- Line: 135
        -- upvalues: Knight (copy), setFade (ref)
        Knight.Ghost:PivotTo(Knight.GhostBase - Vector3.new(0, 2.2 * (1 - p52), 0));
        setFade(Knight.Ghost, 1 - p52);
        Knight.GlowLevel = 1 + p52 * 3;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    p51:Shake(0.25, 0.4);
    task.wait(0.2);
    local Pivot = Knight.Ghost:GetPivot();
    local u53 = (p51.Home.Position - Pivot.Position) * Vector3.new(1, 0, 1);
    p51:Animate(0.6, function(p54) -- Line: 144
        -- upvalues: Knight (copy), Pivot (copy), u53 (copy), setFade (ref)
        Knight.Ghost:PivotTo(Pivot + u53.Unit * 5 * p54);
        setFade(Knight.Ghost, (math.clamp((p54 - 0.5) / 0.5, 0, 1)));
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
end;

return v1;
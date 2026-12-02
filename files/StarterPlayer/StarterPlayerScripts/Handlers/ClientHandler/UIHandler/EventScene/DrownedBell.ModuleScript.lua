-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Bell = { "rbxassetid://9113421363", 0.8 },
    Splash = { "rbxassetid://110385681577265", 1.2 },
    Rumble = { "rbxassetid://108087747793625", 0.8 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 },
    Thud = { "rbxassetid://119191624488054", 0.7 },
    Glint = { "rbxassetid://117133157069231", 1 },
    Snatch = { "rbxassetid://72125438596885", 1.4 },
    Creak = { "rbxassetid://130227939296126", 0.6 }
};
local u3 = {
    Dome = true,
    Upper = true,
    Waist = true,
    Flare = true,
    Lip = true,
    Band = true,
    Clapper = true,
    Crown = true
};
local u4 = {
    Pull = true,
    Knot = true
};

local function play(p5, p6, p7, p8) -- Line: 21
    -- upvalues: u2 (copy)
    local v9 = u2[p6];

    if v9 then
        p5:Sound(v9[1], v9[2], p7, p8);
    end;
end;

local function clip(p10, p11, p12, p13) -- Line: 28
    if p10 then
        p10 = p10:FindFirstChildOfClass("Humanoid");
    end;

    if not p10 then
        return nil;
    end;

    local v14 = p10:FindFirstChildOfClass("Animator");

    if not v14 then
        v14 = Instance.new("Animator");
        v14.Parent = p10;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p11;
    local v15 = v14:LoadAnimation(Animation);
    v15.Looped = p12 == true;
    v15.Priority = p13 or Enum.AnimationPriority.Action;

    return v15;
end;

local function setFade(p16, p17) -- Line: 46
    for _, descendant in p16:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p17;
        end;
    end;
end;

function v1.Start(p18) -- Line: 54
    -- upvalues: u3 (copy), u4 (copy), setFade (copy)
    local u19 = {
        Bell = {},
        Rope = {}
    };
    p18.Drowned = u19;
    local v20 = p18:Target("Bell");

    for _, v in v20 and v20:GetDescendants() or {} do
        if v:IsA("BasePart") then
            if u3[v.Name] then
                table.insert(u19.Bell, { v, v.CFrame });
            elseif u4[v.Name] then
                table.insert(u19.Rope, { v, v.CFrame });
            elseif v.Name == "Hanger" then
                u19.Hanger = v.Position;
            end;
        end;
    end;

    local v21 = p18:Target("Glint");

    if v21 then
        v21 = v21:FindFirstChild("Glint") or v21:FindFirstChild("StandInGlint");
    end;

    u19.Glint = v21;
    u19.GlintBase = u19.Glint and u19.Glint.CFrame;
    local v22 = u19.Glint and u19.Glint:FindFirstChildOfClass("PointLight");
    u19.GlintLight = v22;

    if u19.Glint then
        u19.Glint.LocalTransparencyModifier = 1;
    end;

    if u19.GlintLight then
        u19.GlintLight.Enabled = false;
    end;

    u19.Warden = p18:Actor("Bellwarden");
    local v23 = u19.Warden and u19.Warden:GetPivot();
    u19.WardenBase = v23;

    if u19.Warden then
        setFade(u19.Warden, 1);
    end;

    local u24 = {};

    for _, descendant in p18.Scene.Dressing:GetDescendants() do
        if descendant:IsA("PointLight") then
            table.insert(u24, { descendant, descendant.Brightness, #u24 * 3.3 });
        end;
    end;

    p18:Loop("Sway", function(p25) -- Line: 90
        -- upvalues: u24 (copy), u19 (copy)
        for _, v in u24 do
            v[1].Brightness = v[2] * (0.9 + math.noise(p25 * 2.4 + v[3], 0.7) * 0.2);
        end;

        if not u19.Busy and u19.Hanger then
            local CFrame_Angles_ret = CFrame.Angles(math.sin(p25 * 0.9) * 0.05235987755982989, 0, 0);

            for _, v in u19.Bell do
                local v26 = CFrame.new(u19.Hanger):ToObjectSpace(v[2]);
                v[1].CFrame = CFrame.new(u19.Hanger) * CFrame_Angles_ret * v26;
            end;
        end;
    end);
end;

function v1.Node(p27) -- Line: 104
    if p27.CamTo ~= p27.Home then
        p27:MoveCamera(p27.Home, 0.8);
    end;
end;

function v1.Stop(p28) -- Line: 110
    local Drowned = p28.Drowned;

    if Drowned and Drowned.Tracks then
        for _, v in Drowned.Tracks do
            v:Stop(0);
        end;
    end;
end;

function Beats.Ring(p29) -- Line: 119
    -- upvalues: u2 (copy)
    local Drowned = p29.Drowned;
    p29:FocusOn("Bell", 0.6);
    task.wait(0.2);
    Drowned.Busy = true;

    for i = 1, 2 do
        local v30 = i == 1 and 1 or 0.92;
        local Bell = u2.Bell;

        if Bell then
            p29:Sound(Bell[1], Bell[2], v30, nil);
        end;

        p29:Animate(0.55, function(p31) -- Line: 126
            -- upvalues: Drowned (copy)
            local CFrame_Angles_ret = CFrame.Angles(math.sin(p31 * 3.141592653589793 * 2) * 0.4188790204786391 * (1 - p31 * 0.4), 0, 0);

            for _, v in Drowned.Bell do
                local v32 = CFrame.new(Drowned.Hanger):ToObjectSpace(v[2]);
                v[1].CFrame = CFrame.new(Drowned.Hanger) * CFrame_Angles_ret * v32;
            end;
        end, Enum.EasingStyle.Linear);
        local _ = i;
    end;

    Drowned.Busy = false;
    local Splash = u2.Splash;

    if Splash then
        p29:Sound(Splash[1], Splash[2], 0.9, nil);
    end;

    p29:Shake(0.12, 0.6);
end;

function Beats.Rise(p33) -- Line: 139
    -- upvalues: u2 (copy), clip (copy), setFade (copy)
    local Drowned = p33.Drowned;

    if not (Drowned.Warden and Drowned.WardenBase) then
        return;
    end;

    p33:FocusOn("Water", 0.5);
    local Rumble = u2.Rumble;

    if Rumble then
        p33:Sound(Rumble[1], Rumble[2], 1, nil);
    end;

    task.wait(0.15);
    local Splash = u2.Splash;

    if Splash then
        p33:Sound(Splash[1], Splash[2], 1, nil);
    end;

    local v34 = clip(Drowned.Warden, "rbxassetid://125011979914615", false);
    local v35 = clip(Drowned.Warden, "rbxassetid://98875687831993", true, Enum.AnimationPriority.Idle);
    Drowned.Tracks = { v34, v35 };

    if v35 then
        v35:Play(0);
    end;

    if v34 then
        v34:Play(0.1, 1, 1);
    end;

    p33:Animate(1, function(p36) -- Line: 157
        -- upvalues: Drowned (copy), setFade (ref)
        Drowned.Warden:PivotTo(Drowned.WardenBase + Vector3.new(0, 6.3 * p36, 0));
        setFade(Drowned.Warden, 1 - math.clamp(p36 * 2, 0, 1));
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    p33:Shake(0.25, 0.6);
end;

function Beats.Cut(p37) -- Line: 164
    -- upvalues: u2 (copy)
    local Drowned = p37.Drowned;
    p37:FocusOn("Bell", 0.5);
    local Whoosh = u2.Whoosh;

    if Whoosh then
        p37:Sound(Whoosh[1], Whoosh[2], 1.1, nil);
    end;

    task.wait(0.2);
    local Creak = u2.Creak;

    if Creak then
        p37:Sound(Creak[1], Creak[2], 0.8, nil);
    end;

    Drowned.Busy = true;
    p37:Animate(0.9, function(p38) -- Line: 171
        -- upvalues: Drowned (copy)
        local Vector3_new_ret = Vector3.new(0, -7 * p38 * p38, 0);

        for _, v in Drowned.Bell do
            v[1].CFrame = v[2] + Vector3_new_ret;
            v[1].LocalTransparencyModifier = math.clamp((p38 - 0.6) / 0.4, 0, 1);
        end;

        for _, v in Drowned.Rope do
            v[1].CFrame = v[2] + Vector3_new_ret * 0.8;
            v[1].LocalTransparencyModifier = math.clamp((p38 - 0.5) / 0.5, 0, 1);
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local Splash = u2.Splash;

    if Splash then
        p37:Sound(Splash[1], Splash[2], 0.7, nil);
    end;

    p37:MoveCamera(p37.Home, 0.4);

    if Drowned.Glint then
        Drowned.Glint.LocalTransparencyModifier = 0;
        local Glint = u2.Glint;

        if Glint then
            p37:Sound(Glint[1], Glint[2], 1, nil);
        end;
    end;

    if Drowned.GlintLight then
        Drowned.GlintLight.Enabled = true;
    end;
end;

function Beats.Take(p39) -- Line: 193
    -- upvalues: u2 (copy)
    local Drowned = p39.Drowned;

    if not (Drowned.Glint and Drowned.GlintBase) then
        return;
    end;

    local Glint = u2.Glint;

    if Glint then
        p39:Sound(Glint[1], Glint[2], 1.2, nil);
    end;

    local u40 = p39.Home.Position - Drowned.GlintBase.Position;
    p39:Animate(0.7, function(p41) -- Line: 200
        -- upvalues: Drowned (copy), u40 (copy)
        local Glint2 = Drowned.Glint;
        local v42 = Drowned.GlintBase + u40 * 0.25 * p41;
        local v43 = math.sin(p41 * 3.141592653589793) * 0.4;
        Glint2.CFrame = v42 + Vector3.new(0, v43, 0);
        Drowned.Glint.LocalTransparencyModifier = math.clamp((p41 - 0.5) / 0.5, 0, 1);

        if Drowned.GlintLight then
            Drowned.GlintLight.Brightness = 1.2 * (1 - p41);
        end;
    end);
    local Snatch = u2.Snatch;

    if Snatch then
        p39:Sound(Snatch[1], Snatch[2], 1, nil);
    end;
end;

return v1;
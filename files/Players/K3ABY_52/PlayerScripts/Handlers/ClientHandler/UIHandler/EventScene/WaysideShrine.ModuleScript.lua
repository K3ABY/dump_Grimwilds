-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Hum = { "rbxassetid://129731836568155", 0.6 },
    Rustle = { "rbxassetid://80777518447737", 1 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Pouch = { "rbxassetid://85275364470167", 0.9 },
    Coins = { "rbxassetid://124390166306985", 0.6 },
    Shine = { "rbxassetid://74676764530077", 0.45 },
    Knock = { "rbxassetid://119191624488054", 0.4 }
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

local function setFade(p14, p15) -- Line: 43
    for _, descendant in p14:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p15;
        end;
    end;
end;

local function lightOf(p16, p17) -- Line: 51
    local v18 = p16.Scene and p16.Scene:FindFirstChild("Dressing") and p16.Scene.Dressing:FindFirstChild(p17);

    if v18 then
        v18 = v18:FindFirstChildOfClass("PointLight");
    end;

    return v18;
end;

function v1.Start(p19) -- Line: 56
    -- upvalues: clip (copy)
    local u20 = {};
    p19.Shrine = u20;
    u20.Warden = p19:Actor("Warden");
    local v21 = u20.Warden and u20.Warden:GetPivot();
    u20.WardenBase = v21;
    u20.Idle = clip(u20.Warden, "rbxassetid://128530498227306", true, Enum.AnimationPriority.Idle);

    if u20.Idle then
        u20.Idle:Play(0.2, 1, 0.6);
    end;

    local v22 = p19.Scene and p19.Scene:FindFirstChild("Dressing") and p19.Scene.Dressing:FindFirstChild("RuneGlow");

    if v22 then
        v22 = v22:FindFirstChildOfClass("PointLight");
    end;

    u20.Rune = v22;
    u20.RuneBase = u20.Rune and (u20.Rune.Brightness or 1.4) or 1.4;
    local v23 = p19.Scene and p19.Scene:FindFirstChild("Dressing") and p19.Scene.Dressing:FindFirstChild("CandleLight");

    if v23 then
        v23 = v23:FindFirstChildOfClass("PointLight");
    end;

    u20.Candle = v23;
    u20.CandleBase = u20.Candle and (u20.Candle.Brightness or 1.8) or 1.8;
    u20.RuneLevel = 1;
    u20.Runes = {};

    for _, v in p19.Scene and (p19.Scene.Set:GetDescendants() or {}) or {} do
        if v:IsA("BasePart") and v.Name == "Shrine_Rune" then
            table.insert(u20.Runes, v);
        end;
    end;

    local v24 = p19:Target("WardStone");

    if v24 then
        v24 = v24:FindFirstChild("Stone");
    end;

    u20.Stone = v24;

    for _, v in u20.Stone and (u20.Stone:GetDescendants() or {}) or {} do
        if v:IsA("BasePart") and v.Name == "Ward_Rune" then
            table.insert(u20.Runes, v);
        end;
    end;

    u20.Eyes = {};

    for _, v in u20.Warden and (u20.Warden:GetDescendants() or {}) or {} do
        if v:IsA("BasePart") and v.Name == "Skull_Eye" then
            table.insert(u20.Eyes, {
                Part = v,
                Colour = v.Color
            });
            v.Color = Color3.fromRGB(44, 140, 120);
        end;
    end;

    local v25 = u20.Stone and u20.Stone:GetPivot();
    u20.StoneBase = v25;
    local v26 = p19:Target("Bowl");
    u20.Coins = {};

    for _, v in v26 and (v26:GetDescendants() or {}) or {} do
        if v:IsA("BasePart") and string.find(v.Name, "Coin") then
            table.insert(u20.Coins, v);
        end;
    end;

    if v26 then
        v26 = v26:FindFirstChild("GoldGlint", true);
    end;

    u20.Glint = v26;
    u20.GlintBase = u20.Glint and u20.Glint.Brightness;
    p19:Loop("Flicker", function(p27) -- Line: 102
        -- upvalues: u20 (copy)
        if u20.Rune then
            u20.Rune.Brightness = u20.RuneBase * u20.RuneLevel * (0.75 + math.noise(p27 * 5, 2.1) * 0.5);
        end;

        for _, v in u20.Runes do
            v.LocalTransparencyModifier = 1 - math.clamp(u20.RuneLevel, 0, 1);
        end;

        if u20.Candle then
            u20.Candle.Brightness = u20.CandleBase * (0.85 + math.noise(p27 * 8, 0.7) * 0.3);
        end;

        if not u20.Awake then
            local v28 = math.sin(p27 * 1.3) * 0.5 + 0.5;

            for _, v in u20.Eyes do
                v.Part.Color = Color3.fromRGB(44, 140, 120):Lerp(Color3.fromRGB(70, 196, 170), v28);
            end;
        end;
    end);
end;

v1.Hover = {};

function v1.Hover.Bowl(u29) -- Line: 125
    -- upvalues: u2 (copy)
    local Shrine = u29.Shrine;

    for i, v in Shrine.Coins do
        task.delay((i - 1) * 0.04, function() -- Line: 128
            -- upvalues: u29 (copy), v (copy)
            u29:Hop({ v }, 0.24, 22, 0.3);
        end);
    end;

    local Coins = u2.Coins;

    if Coins then
        u29:Sound(Coins[1], Coins[2], 1.1, nil);
    end;

    if Shrine.Glint and Shrine.GlintBase then
        u29:Spawn(function() -- Line: 134
            -- upvalues: u29 (copy), Shrine (copy)
            u29:Animate(0.4, function(p30, p31) -- Line: 135
                -- upvalues: Shrine (ref)
                Shrine.Glint.Brightness = Shrine.GlintBase * (math.sin(p31 * 3.141592653589793) * 1.6 + 1);
            end);
            Shrine.Glint.Brightness = Shrine.GlintBase;
        end);
    end;

    return true;
end;

function v1.Hover.Kneel(u32) -- Line: 145
    -- upvalues: u2 (copy)
    local Shrine = u32.Shrine;

    if Shrine.Swelling then
        return false;
    end;

    Shrine.Swelling = true;
    local Shine = u2.Shine;

    if Shine then
        u32:Sound(Shine[1], Shine[2], 1.15, nil);
    end;

    u32:Spawn(function() -- Line: 150
        -- upvalues: u32 (copy), Shrine (copy)
        u32:Animate(0.5, function(p33, p34) -- Line: 151
            -- upvalues: Shrine (ref)
            Shrine.RuneLevel = math.sin(p34 * 3.141592653589793) * 0.7 + 1;
        end);
        Shrine.RuneLevel = 1;
        Shrine.Swelling = nil;
    end);

    return true;
end;

function v1.Hover.WardStone(u35) -- Line: 161
    -- upvalues: u2 (copy)
    local Shrine = u35.Shrine;

    if not (Shrine.Stone and (Shrine.StoneBase and not Shrine.Rattling)) then
        return false;
    end;

    Shrine.Rattling = true;
    local Knock = u2.Knock;

    if Knock then
        u35:Sound(Knock[1], Knock[2], 1.75, nil);
    end;

    u35:Spawn(function() -- Line: 166
        -- upvalues: u35 (copy), Shrine (copy)
        u35:Animate(0.32, function(p36, p37) -- Line: 167
            -- upvalues: Shrine (ref)
            local v38 = 1 - p37;
            Shrine.Stone:PivotTo(Shrine.StoneBase * CFrame.new(math.sin(p37 * 3.141592653589793 * 6) * 0.04 * v38, 0, math.sin(p37 * 3.141592653589793) * -0.04) * CFrame.Angles(0, 0, math.sin(p37 * 3.141592653589793 * 5) * 0.05235987755982989 * v38));
        end, Enum.EasingStyle.Linear);
        Shrine.Stone:PivotTo(Shrine.StoneBase);
        Shrine.Rattling = nil;
    end);

    return true;
end;

function v1.Hover.Warden(u39) -- Line: 177
    -- upvalues: u2 (copy)
    local Shrine = u39.Shrine;

    if not (Shrine.Warden and (Shrine.WardenBase and not Shrine.Crouching)) then
        return false;
    end;

    Shrine.Crouching = true;
    local Pivot = Shrine.Warden:GetPivot();
    local Rustle = u2.Rustle;

    if Rustle then
        u39:Sound(Rustle[1], Rustle[2], 1.25, nil);
    end;

    u39:Spawn(function() -- Line: 183
        -- upvalues: u39 (copy), Shrine (copy), Pivot (copy)
        u39:Animate(0.3, function(p40, p41) -- Line: 184
            -- upvalues: Shrine (ref), Pivot (ref)
            local math_sin_ret = math.sin(p41 * 3.141592653589793);
            Shrine.Warden:PivotTo(Pivot * CFrame.new(0, math_sin_ret * -0.12, 0) * CFrame.Angles(math_sin_ret * -0.05235987755982989, 0, 0));
        end, Enum.EasingStyle.Linear);
        Shrine.Warden:PivotTo(Pivot);
        Shrine.Crouching = nil;
    end);

    return true;
end;

function v1.Node(p42) -- Line: 194
    if p42.CamTo ~= p42.Home then
        p42:MoveCamera(p42.Home, 0.8);
    end;
end;

function v1.Stop(p43) -- Line: 200
    local Shrine = p43.Shrine;

    if Shrine and Shrine.Idle then
        Shrine.Idle:Stop(0);
    end;
end;

local function openEyes(p44) -- Line: 207
    p44.Awake = true;

    for _, v in p44.Eyes or {} do
        v.Part.Color = v.Colour;
    end;
end;

local function wake(p45, u46) -- Line: 214
    -- upvalues: u2 (copy)
    local Shrine = p45.Shrine;

    if not (Shrine.Warden and Shrine.WardenBase) then
        return;
    end;

    Shrine.Awake = true;

    for _, v in Shrine.Eyes or {} do
        v.Part.Color = v.Colour;
    end;

    local Rustle = u2.Rustle;

    if Rustle then
        p45:Sound(Rustle[1], Rustle[2], 0.8, nil);
    end;

    p45:Animate(0.6, function(p47) -- Line: 219
        -- upvalues: Shrine (copy), u46 (copy)
        local Warden = Shrine.Warden;
        local v48 = Shrine.WardenBase * CFrame.Angles(0, math.rad(u46) * p47, 0);
        local v49 = math.sin(p47 * 3.141592653589793) * 0.08;
        Warden:PivotTo(v48 + Vector3.new(0, v49, 0));
    end);
end;

function Beats.Pray(p50) -- Line: 224
    -- upvalues: u2 (copy), wake (copy)
    local Shrine = p50.Shrine;
    p50:FocusOn("Shrine", 0.9);
    local Hum = u2.Hum;

    if Hum then
        p50:Sound(Hum[1], Hum[2], 0.9, nil);
    end;

    p50:Animate(0.8, function(p51) -- Line: 228
        -- upvalues: Shrine (copy)
        Shrine.RuneLevel = 1 + p51 * 1.4;
    end);
    task.wait(0.3);
    wake(p50, -12);
    p50:Animate(0.4, function(p52) -- Line: 233
        -- upvalues: Shrine (copy)
        Shrine.RuneLevel = 2.4 - p52 * 1.2;
    end);
end;

function Beats.Offerings(p53) -- Line: 238
    -- upvalues: u2 (copy), wake (copy)
    local Shrine = p53.Shrine;
    p53:FocusOn("Bowl", 0.8);
    local Pouch = u2.Pouch;

    if Pouch then
        p53:Sound(Pouch[1], Pouch[2], 1, nil);
    end;

    p53:Animate(0.5, function(p54) -- Line: 242
        -- upvalues: Shrine (copy)
        for _, v in Shrine.Coins do
            v.LocalTransparencyModifier = p54;
        end;
    end);
    task.wait(0.15);
    wake(p53, -18);
end;

function Beats.Pry(p55) -- Line: 251
    -- upvalues: u2 (copy), wake (copy)
    local Shrine = p55.Shrine;
    p55:FocusOn("Shrine", 0.8);

    if Shrine.Stone and Shrine.StoneBase then
        local Thud = u2.Thud;

        if Thud then
            p55:Sound(Thud[1], Thud[2], 1.3, nil);
        end;

        p55:Animate(0.35, function(p56) -- Line: 257
            -- upvalues: Shrine (copy)
            Shrine.Stone:PivotTo(Shrine.StoneBase * CFrame.new(math.sin(p56 * 3.141592653589793 * 6) * 0.03, 0, -0.25 * p56));
        end);
        local Pivot = Shrine.Stone:GetPivot();
        p55:Animate(0.55, function(p57) -- Line: 261
            -- upvalues: Pivot (copy), Shrine (copy)
            local v58 = Pivot.Position + Vector3.new(0.15 * p57, -2.05 * p57 * p57, -0.9 * p57);
            Shrine.Stone:PivotTo(CFrame.new(v58) * Pivot.Rotation * CFrame.Angles(-1.3962634015954636 * p57, 0, 0.2617993877991494 * p57));
        end, Enum.EasingStyle.Linear, Enum.EasingDirection.In);
    end;

    local Hum = u2.Hum;

    if Hum then
        p55:Sound(Hum[1], Hum[2], 0.6, nil);
    end;

    p55:Animate(0.5, function(p59) -- Line: 267
        -- upvalues: Shrine (copy)
        Shrine.RuneLevel = 1 - p59;
    end);
    p55:Shake(0.2, 0.3);
    wake(p55, -22);
end;

function Beats.Wake(p60) -- Line: 274
    -- upvalues: wake (copy)
    wake(p60, -15);
end;

function Beats.Ambush(p61) -- Line: 278
    -- upvalues: u2 (copy), setFade (copy)
    local Shrine = p61.Shrine;

    if not (Shrine.Warden and Shrine.WardenBase) then
        return;
    end;

    local Whoosh = u2.Whoosh;

    if Whoosh then
        p61:Sound(Whoosh[1], Whoosh[2], 1.1, nil);
    end;

    p61:MoveCamera(p61.Home, 0.35);
    local u62 = (p61.Home.Position - Shrine.WardenBase.Position) * Vector3.new(1, 0, 1);
    local Pivot = Shrine.Warden:GetPivot();
    p61:Animate(0.8, function(p63) -- Line: 287
        -- upvalues: Shrine (copy), Pivot (copy), u62 (copy), setFade (ref)
        local v64 = math.sin(p63 * 3.141592653589793) * 1.3;
        local Vector3_new_ret = Vector3.new(0, v64, 0);
        Shrine.Warden:PivotTo(Pivot + u62.Unit * 6.5 * p63 + Vector3_new_ret);
        setFade(Shrine.Warden, (math.clamp((p63 - 0.7) / 0.3, 0, 1)));
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local Thud = u2.Thud;

    if Thud then
        p61:Sound(Thud[1], Thud[2], 0.8, nil);
    end;

    p61:Shake(0.3, 0.6);
end;

return v1;
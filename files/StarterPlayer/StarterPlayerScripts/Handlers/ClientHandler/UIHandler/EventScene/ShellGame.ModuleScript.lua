-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Coin = { "rbxassetid://86571610491535", 0.9 },
    Snatch = { "rbxassetid://72125438596885", 1.8 },
    Pouch = { "rbxassetid://85275364470167", 0.9 },
    Thud = { "rbxassetid://119191624488054", 1 },
    Knock = { "rbxassetid://87015352274239", 0.8 },
    Slide = { "rbxassetid://133689712706697", 0.4 },
    Shriek = { "rbxassetid://101247154579653", 0.7 },
    Horn = { "rbxassetid://126905789641673", 0.7 },
    Rattle = { "rbxassetid://80777518447737", 1.1 }
};

local function play(p3, p4, p5) -- Line: 21
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        p3:Sound(v6[1], v6[2], p5);
    end;
end;

local function cupNames() -- Line: 28
    return { "Cup1", "Cup2", "Cup3" };
end;

local function state(p7) -- Line: 32
    return p7.Shell;
end;

local function setVisible(p8, p9) -- Line: 36
    for _, descendant in p8:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name ~= "Hit" then
            descendant.LocalTransparencyModifier = p9 and 0 or 1;
        end;
    end;
end;

local function smooth(p10) -- Line: 44
    return p10 * p10 * (3 - 2 * p10);
end;

local function shade(p11, p12, p13, p14) -- Line: 48
    for _, v in p11.Body do
        v.LocalTransparencyModifier = p12;
    end;

    for _, v in p11.Eyes do
        v.LocalTransparencyModifier = p13;
    end;

    if p11.Light then
        p11.Light.Enabled = p14 > 0;
        p11.Light.Brightness = p11.Brightness * p14;
    end;
end;

local function cupFrame(p15, p16, p17, p18) -- Line: 61
    local v19 = CFrame.new(p17) * p15.Rot[p16];

    if not p18 or p18 <= 0 then
        return v19;
    end;

    local v20 = p17 + p15.Facing:VectorToWorldSpace(Vector3.new(0, 0, 0.27));
    local v21 = CFrame.new(v20.X, p15.TopY, v20.Z) * p15.Facing;

    return v21 * CFrame.new(0, 0.18 * p18, 0) * CFrame.Angles(1.0122909661567112 * p18, 0, 0) * v21:Inverse() * v19;
end;

local function peaFrame(p22, p23) -- Line: 71
    local v24 = p22.Facing:VectorToWorldSpace(Vector3.new(0, 0, -0.04));

    return CFrame.new(p23.X + v24.X, p22.TopY + 0.06, p23.Z + v24.Z);
end;

local function placeCup(p25, p26, p27, p28) -- Line: 76
    -- upvalues: cupFrame (copy)
    local Shell = p25.Shell;
    local v29 = p25:Target(p26);

    if v29 then
        v29:PivotTo((cupFrame(Shell, p26, p27, p28)));
    end;

    Shell.Pos[p26] = p27;
    Shell.Tilt[p26] = p28 or 0;

    if Shell.Pea == p26 and not Shell.Palmed then
        local Pea = p25.Scene.Pea;
        local v30 = Shell.Facing:VectorToWorldSpace(Vector3.new(0, 0, -0.04));
        Pea.CFrame = CFrame.new(p27.X + v30.X, Shell.TopY + 0.06, p27.Z + v30.Z);
    end;
end;

local function setTilt(u31, u32, u33, p34, p35) -- Line: 89
    -- upvalues: placeCup (copy)
    local Shell = u31.Shell;
    local u36 = Shell.Tilt[u32] or 0;
    u31:Animate(p34, function(p37) -- Line: 92
        -- upvalues: placeCup (ref), u31 (copy), u32 (copy), Shell (copy), u36 (copy), u33 (copy)
        placeCup(u31, u32, Shell.Pos[u32], u36 + (u33 - u36) * p37);
    end, p35 or Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
end;

local function lowerAll(u38, p39) -- Line: 97
    -- upvalues: placeCup (copy), u2 (copy)
    local Shell = u38.Shell;
    local u40 = {};

    for _, v in { "Cup1", "Cup2", "Cup3" } do
        if (Shell.Tilt[v] or 0) > 0.001 then
            table.insert(u40, { v, Shell.Tilt[v] });
        end;
    end;

    if #u40 == 0 then
        return;
    end;

    u38:Animate(p39, function(p41) -- Line: 108
        -- upvalues: u40 (copy), placeCup (ref), u38 (copy), Shell (copy)
        for _, v in u40 do
            placeCup(u38, v[1], Shell.Pos[v[1]], v[2] * (1 - p41));
        end;
    end);
    local Knock = u2.Knock;

    if Knock then
        u38:Sound(Knock[1], Knock[2], 0.9);
    end;
end;

function v1.Start(p42) -- Line: 116
    -- upvalues: setVisible (copy)
    local Scene = p42.Scene;
    local u43 = {
        Slots = {},
        Rot = {},
        Pos = {},
        Tilt = {},
        At = {},
        Facing = Scene.Origin.CFrame.Rotation
    };
    p42.Shell = u43;

    for _, v in { "Cup1", "Cup2", "Cup3" } do
        local v44 = p42:Target(v);
        local Pivot = v44:GetPivot();
        local Attribute = v44:GetAttribute("Slot");
        u43.Slots[Attribute] = Pivot.Position;
        u43.Rot[v] = Pivot.Rotation;
        u43.Pos[v] = Pivot.Position;
        u43.Tilt[v] = 0;
        u43.At[v] = Attribute;
        u43.TopY = v44.Rim.Position.Y;
    end;

    u43.Pea = "Cup2";
    local Pea = Scene.Pea;
    local Cup2 = u43.Pos.Cup2;
    local v45 = u43.Facing:VectorToWorldSpace(Vector3.new(0, 0, -0.04));
    Pea.CFrame = CFrame.new(Cup2.X + v45.X, u43.TopY + 0.06, Cup2.Z + v45.Z);
    local v46 = {};

    for _, child in p42:Target("Coins"):GetChildren() do
        if child:IsA("BasePart") and child.Name ~= "Hit" then
            table.insert(v46, child);
        end;
    end;

    table.sort(v46, function(p47, p48) -- Line: 140
        return p47.Position.Y > p48.Position.Y;
    end);
    u43.Coins = v46;
    local v49 = p42:Target("Purse");

    if v49 then
        u43.PurseBase = v49:GetPivot();
        setVisible(v49, false);
    end;

    local Candle = Scene.Dressing:FindFirstChild("Candle");

    if Candle then
        Candle = Candle:FindFirstChild("Flame");
    end;

    local u50;

    if Candle then
        u50 = Candle:FindFirstChildWhichIsA("PointLight");
    else
        u50 = Candle;
    end;

    if Candle and u50 then
        local Size = Candle.Size;
        local Brightness = u50.Brightness;
        p42:Loop("Candle", function(p51) -- Line: 155
            -- upvalues: u50 (copy), Brightness (copy), Candle (copy), Size (copy)
            local v52 = math.noise(p51 * 2.6, 0.3) * 0.6 + math.noise(p51 * 7.1, 2.2) * 0.4;
            u50.Brightness = Brightness * (0.9 + v52 * 0.22);
            Candle.Size = Vector3.new(Size.X, Size.Y * (0.95 + v52 * 0.12), Size.Z);
        end);
    end;

    u43.Lurkers = {};
    u43.Waking = {};

    for i, child in Scene.Dressing.Eyes:GetChildren() do
        if child:IsA("Model") then
            local v53 = child:FindFirstChildWhichIsA("PointLight", true);
            local v54 = {
                Model = child,
                Base = child:GetPivot(),
                Eyes = {},
                Body = {},
                Light = v53,
                Brightness = v53 and v53.Brightness or 0,
                Phase = i * 1.7
            };

            for _, descendant in child:GetDescendants() do
                if descendant:IsA("BasePart") then
                    table.insert(descendant.Name == "Eye" and v54.Eyes or v54.Body, descendant);
                end;
            end;

            if child:GetAttribute("Wake") then
                for _, v in v54.Body do
                    v.LocalTransparencyModifier = 1;
                end;

                for _, v in v54.Eyes do
                    v.LocalTransparencyModifier = 1;
                end;

                if v54.Light then
                    v54.Light.Enabled = false;
                    v54.Light.Brightness = v54.Brightness * 0;
                end;

                table.insert(u43.Waking, v54);
            else
                table.insert(u43.Lurkers, v54);
            end;
        end;
    end;

    local u55 = 2;
    p42:Loop("Eyes", function(p56) -- Line: 181
        -- upvalues: u43 (copy), u55 (ref)
        if u43.EyesBusy or #u43.Lurkers == 0 then
            return;
        end;

        for _, v in u43.Lurkers do
            v.Model:PivotTo(v.Base * CFrame.new(0, math.sin(p56 * 1.3 + v.Phase) * 0.018, 0) * CFrame.Angles(0, 0, math.sin(p56 * 0.7 + v.Phase) * 0.03));
        end;

        if p56 < u55 then
            return;
        end;

        u55 = p56 + 2 + math.random() * 3;
        local u57 = u43.Lurkers[math.random(1, #u43.Lurkers)];

        for _, v in u57.Eyes do
            v.LocalTransparencyModifier = 1;
        end;

        task.delay(0.13, function() -- Line: 196
            -- upvalues: u57 (copy), u43 (ref)
            for _, v in u57.Eyes do
                if not u43.EyesBusy then
                    v.LocalTransparencyModifier = 0;
                end;
            end;
        end);
    end);
    local v58 = p42:Actor("Goblin");

    if v58 then
        v58 = v58:FindFirstChildOfClass("Humanoid");
    end;

    if v58 then
        v58 = v58:FindFirstChildOfClass("Animator");
    end;

    if v58 then
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://110569118290144";
        local v59 = v58:LoadAnimation(Animation);
        v59.Priority = Enum.AnimationPriority.Action;
        v59:Play(0, 1, 0);
        u43.Pose = v59;
        local v60 = os.clock() + 4;

        while v59.Length <= 0 and os.clock() < v60 do
            task.wait(0.05);
        end;

        v59.TimePosition = 0.68;
        v59:AdjustSpeed(0);
    end;
end;

function v1.Stop(p61) -- Line: 223
    local Shell = p61.Shell;

    if Shell and Shell.Pose then
        Shell.Pose:Stop(0);
    end;
end;

function Beats.Bet(p62) -- Line: 230
    -- upvalues: u2 (copy)
    local Shell = p62.Shell;
    local u63 = Shell.Coins[1];

    if not u63 then
        return;
    end;

    Shell.BetCoin = u63;
    local CFrame2 = u63.CFrame;
    local v64 = Shell.Facing:VectorToWorldSpace(Vector3.new(0, 0, -0.78));
    local u65 = CFrame.new(Shell.Slots[2].X + v64.X + 0.12, Shell.TopY + u63.Size.X / 2 + 0.002, Shell.Slots[2].Z + v64.Z) * CFrame2.Rotation;
    local Coin = u2.Coin;

    if Coin then
        p62:Sound(Coin[1], Coin[2], 1.15);
    end;

    p62:Animate(0.5, function(p66) -- Line: 241
        -- upvalues: CFrame2 (copy), u65 (copy), u63 (copy)
        local v67 = CFrame2.Position:Lerp(u65.Position, p66);
        local v68 = math.sin(p66 * 3.141592653589793) * 0.12;
        local v69 = v67 + Vector3.new(0, v68, 0);
        u63.CFrame = CFrame.new(v69) * CFrame2.Rotation;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local Knock = u2.Knock;

    if Knock then
        p62:Sound(Knock[1], Knock[2], 1.6);
    end;
end;

function Beats.Shuffle(u70, p71) -- Line: 248
    -- upvalues: lowerAll (copy), placeCup (copy), u2 (copy), setTilt (copy)
    local Shell = u70.Shell;
    u70:FocusOn("Cups", 0.7);
    Shell.Palmed = false;
    local v72 = p71.Start or { "Cup1", "Cup2", "Cup3" };

    for i, v in v72 do
        Shell.At[v] = i;
    end;

    lowerAll(u70, 0.25);

    for i, v in v72 do
        placeCup(u70, v, Shell.Slots[i], 0);
    end;

    Shell.Pea = p71.Pea or Shell.Pea;
    local Pea = u70.Scene.Pea;
    Pea.LocalTransparencyModifier = 0;
    local v73 = Shell.Pos[Shell.Pea];
    local v74 = Shell.Facing:VectorToWorldSpace(Vector3.new(0, 0, -0.04));
    Pea.CFrame = CFrame.new(v73.X + v74.X, Shell.TopY + 0.06, v73.Z + v74.Z);
    task.wait(0.05);
    local Knock = u2.Knock;

    if Knock then
        u70:Sound(Knock[1], Knock[2], 1.1);
    end;

    setTilt(u70, Shell.Pea, 0.75, 0.3, Enum.EasingStyle.Back);
    task.wait(0.35);
    setTilt(u70, Shell.Pea, 0, 0.28, Enum.EasingStyle.Quad);
    local Knock2 = u2.Knock;

    if Knock2 then
        u70:Sound(Knock2[1], Knock2[2], 0.95);
    end;

    task.wait((math.max((p71.Lead or 1.3) - 1.05, 0.05)));
    local table_clone_ret = table.clone(v72);
    local v75 = p71.SwapTime or 0.42;

    for i, v in p71.Swaps or {} do
        local v76 = v[1];
        local v77 = v[2];
        local u78 = table_clone_ret[v76];
        local u79 = table_clone_ret[v77];
        local u80 = Shell.Slots[v76];
        local u81 = Shell.Slots[v77];
        local u82 = Shell.Facing:VectorToWorldSpace(Vector3.new(0, 0, -0.34));
        local u83 = -u82;

        if p71.Rigged and i == 2 then
            Shell.Palmed = true;
            Pea.LocalTransparencyModifier = 1;
        end;

        local v84 = 0.9 + math.random() * 0.3;
        local Slide = u2.Slide;

        if Slide then
            u70:Sound(Slide[1], Slide[2], v84);
        end;

        u70:Animate(v75, function(p85) -- Line: 284
            -- upvalues: placeCup (ref), u70 (copy), u78 (copy), u80 (copy), u81 (copy), u82 (copy), u79 (copy), u83 (copy)
            local math_sin_ret = math.sin(p85 * 3.141592653589793);
            placeCup(u70, u78, u80:Lerp(u81, p85) + u82 * math_sin_ret, 0);
            placeCup(u70, u79, u81:Lerp(u80, p85) + u83 * math_sin_ret, 0);
        end, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        table_clone_ret[v76] = u79;
        table_clone_ret[v77] = u78;
        local At = Shell.At;
        Shell.At[u78] = v77;
        At[u79] = v76;
    end;

    for i, v in table_clone_ret do
        placeCup(u70, v, Shell.Slots[i], 0);
    end;

    u70:FocusOn("Cups", 0.01);
end;

function Beats.Reveal(p86, p87) -- Line: 298
    -- upvalues: u2 (copy), setTilt (copy)
    local Shell = p86.Shell;
    local Target = p87.Target;
    local v88 = p87.Time or 3;
    p86:FocusOn("Cups", 0.5);
    task.wait(0.2);
    local Knock = u2.Knock;

    if Knock then
        p86:Sound(Knock[1], Knock[2], 1.05);
    end;

    setTilt(p86, Target, 1, 0.36, Enum.EasingStyle.Back);

    if p87.Found then
        local Coin = u2.Coin;

        if Coin then
            p86:Sound(Coin[1], Coin[2], 1.3);
        end;
    elseif p87.Rigged then
        task.wait(0.55);

        for _, v in { "Cup1", "Cup2", "Cup3" } do
            if v ~= Target then
                p86:Spawn(setTilt, p86, v, 1, 0.34, Enum.EasingStyle.Back);
                local v89 = 0.95 + math.random() * 0.2;
                local Knock2 = u2.Knock;

                if Knock2 then
                    p86:Sound(Knock2[1], Knock2[2], v89);
                end;

                task.wait(0.28);
            end;
        end;

        task.wait(0.45);
        local v90 = p86:Actor("Goblin");

        if v90 then
            v90 = v90:FindFirstChild("Right Arm") or v90:FindFirstChild("Left Arm");
        end;

        local Pea = p86.Scene.Pea;

        if v90 then
            local u91 = (v90.CFrame * CFrame.new(0, -1.05, 0)).Position + Vector3.new(0, 0.35, 0);
            local v92 = Shell.Facing:VectorToWorldSpace(Vector3.new(0, 0, -0.62));
            local v93 = Shell.Slots[2];
            local Vector3_new_ret = Vector3.new(v93.X * 0.7 + u91.X * 0.3 + v92.X, Shell.TopY + 0.06, v93.Z + v92.Z);
            Pea.LocalTransparencyModifier = 0;
            p86:Animate(0.36, function(p94) -- Line: 327
                -- upvalues: Pea (copy), u91 (copy), Vector3_new_ret (copy)
                Pea.CFrame = CFrame.new(u91:Lerp(Vector3_new_ret, p94));
            end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            local Knock2 = u2.Knock;

            if Knock2 then
                p86:Sound(Knock2[1], Knock2[2], 1.9);
            end;

            local u95 = Vector3_new_ret + Vector3.new(0, 0.12, 0);
            p86:Animate(0.2, function(p96) -- Line: 332
                -- upvalues: Pea (copy), Vector3_new_ret (copy), u95 (copy)
                Pea.CFrame = CFrame.new(Vector3_new_ret:Lerp(u95, (math.sin(p96 * 3.141592653589793))));
            end, Enum.EasingStyle.Linear);
        end;
    else
        task.wait(0.95);
        local Knock2 = u2.Knock;

        if Knock2 then
            p86:Sound(Knock2[1], Knock2[2], 1.15);
        end;

        setTilt(p86, Shell.Pea, 1, 0.36, Enum.EasingStyle.Back);
    end;

    task.wait((math.max(v88 - (0.56 + (p87.Found and 0 or (p87.Rigged and 2.5 or 1.31))) - 0.75, 0.1)));
    p86:MoveCamera(p86.Home, 0.7);
end;

local function slideCoins(p97, p98, u99, p100) -- Line: 346
    local Shell = p97.Shell;
    local table_clone_ret = table.clone(Shell.Coins);
    local u101 = {};

    for _, v in table_clone_ret do
        u101[v] = v.CFrame;
    end;

    local u102 = Shell.Facing:VectorToWorldSpace(p98);
    p97:Animate(p100, function(p103) -- Line: 354
        -- upvalues: table_clone_ret (copy), u101 (copy), u102 (copy), u99 (copy)
        for _, v in table_clone_ret do
            local v104 = u101[v] + u102 * p103;
            local math_sin_ret = math.sin(p103 * 3.141592653589793);
            v.CFrame = v104 + Vector3.new(0, math_sin_ret * (u99 and 0.25 or 0.04), 0);

            if u99 then
                v.LocalTransparencyModifier = math.clamp((p103 - 0.45) / 0.55, 0, 1);
            end;
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
end;

function Beats.TakeCoins(p105) -- Line: 365
    -- upvalues: u2 (copy), slideCoins (copy)
    local Coin = u2.Coin;

    if Coin then
        p105:Sound(Coin[1], Coin[2], 1);
    end;

    slideCoins(p105, Vector3.new(0, 0.2, -1.5), true, 0.75);
    local Snatch = u2.Snatch;

    if Snatch then
        p105:Sound(Snatch[1], Snatch[2], 1.1);
    end;
end;

function Beats.PayUp(p106) -- Line: 371
    -- upvalues: u2 (copy)
    local Shell = p106.Shell;
    local u107 = Shell.BetCoin or Shell.Coins[1];

    if not u107 then
        return;
    end;

    local CFrame2 = u107.CFrame;
    local u108 = Shell.Facing:VectorToWorldSpace(Vector3.new(0, 0, 1.2));
    local Snatch = u2.Snatch;

    if Snatch then
        p106:Sound(Snatch[1], Snatch[2], 0.95);
    end;

    p106:Animate(0.55, function(p109) -- Line: 380
        -- upvalues: u107 (copy), CFrame2 (copy), u108 (copy)
        local v110 = math.sin(p109 * 3.141592653589793) * 0.1;
        u107.CFrame = CFrame2 + u108 * p109 + Vector3.new(0, v110, 0);
        u107.LocalTransparencyModifier = math.clamp((p109 - 0.5) / 0.5, 0, 1);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
end;

function Beats.Hushed(u111) -- Line: 386
    -- upvalues: u2 (copy), slideCoins (copy)
    local Shell = u111.Shell;
    Shell.EyesBusy = true;
    u111:Spawn(function() -- Line: 389
        -- upvalues: Shell (copy), u111 (copy)
        local u112 = {};

        for _, v in Shell.Lurkers do
            local v113 = { v, v.Model:GetPivot() };
            table.insert(u112, v113);
        end;

        u111:Animate(0.9, function(p114) -- Line: 394
            -- upvalues: u112 (copy)
            for _, v in u112 do
                local v115 = v[1];
                v115.Model:PivotTo(v[2] * CFrame.new(0, -0.5 * p114, 0.25 * p114));
                local math_clamp_ret = math.clamp(p114 * 1.6, 0, 1);
                local v116 = 1 - p114;

                for _, v2 in v115.Body do
                    v2.LocalTransparencyModifier = p114;
                end;

                for _, v2 in v115.Eyes do
                    v2.LocalTransparencyModifier = math_clamp_ret;
                end;

                if v115.Light then
                    v115.Light.Enabled = v116 > 0;
                    v115.Light.Brightness = v115.Brightness * v116;
                end;
            end;
        end);
    end);
    task.wait(0.35);
    local Coin = u2.Coin;

    if Coin then
        u111:Sound(Coin[1], Coin[2], 0.9);
    end;

    slideCoins(u111, Vector3.new(0, 0, -0.42), false, 0.45);
end;

local function fernModels(p117) -- Line: 407
    local v118 = {};

    for _, child in p117.Scene.Set:GetChildren() do
        if child.Name == "Fern" and child:IsA("Model") then
            local v119 = { child, child:GetPivot() };
            table.insert(v118, v119);
        end;
    end;

    return v118;
end;

function Beats.Whistle(p120) -- Line: 417
    -- upvalues: u2 (copy), fernModels (copy)
    local Shell = p120.Shell;
    Shell.EyesBusy = true;
    local Rattle = u2.Rattle;

    if Rattle then
        p120:Sound(Rattle[1], Rattle[2], 1);
    end;

    p120:Shake(0.05, 1.2);
    local u121 = fernModels(p120);

    for _, v in Shell.Lurkers do
        v.Model:PivotTo(v.Base);
        local v122 = v;

        for _, v2 in v.Body do
            v2.LocalTransparencyModifier = 0;
        end;

        for _, v2 in v122.Eyes do
            v2.LocalTransparencyModifier = 0;
        end;

        if v122.Light then
            v122.Light.Enabled = true;
            v122.Light.Brightness = v122.Brightness * 1;
        end;

        for _, v2 in v122.Eyes do
            v2.Size = v2.Size * 1.25;
        end;
    end;

    local Waking = Shell.Waking;

    for _, v in Waking do
        v.Model:PivotTo(v.Base * CFrame.new(0, -0.55, 0));
    end;

    p120:Animate(1.4, function(p123, p124) -- Line: 434
        -- upvalues: u121 (copy), Waking (copy)
        for i, v in u121 do
            local v125 = math.sin(p124 * 30 + i * 1.7) * 0.05235987755982989 * (1 - p124 * 0.5);
            v[1]:PivotTo(v[2] * CFrame.Angles(v125 * 0.5, 0, v125));
        end;

        for i, v in Waking do
            local v126 = (p124 - (i - 1) / math.max(#Waking, 1) * 0.55) / 0.35;
            local math_clamp_ret = math.clamp(v126, 0, 1);
            local v127 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            v.Model:PivotTo(v.Base * CFrame.new(0, -0.55 * (1 - v127), 0));
            local v128 = 1 - v127;
            local v129 = v127 >= 0.85 and 0 or 1;
            local v130 = v;

            for _, v2 in v.Body do
                v2.LocalTransparencyModifier = v128;
            end;

            for _, v2 in v130.Eyes do
                v2.LocalTransparencyModifier = v129;
            end;

            if v130.Light then
                v130.Light.Enabled = v127 > 0;
                v130.Light.Brightness = v130.Brightness * v127;
            end;
        end;
    end, Enum.EasingStyle.Linear);

    for _, v in u121 do
        v[1]:PivotTo(v[2]);
    end;

    for _, v in Waking do
        v.Model:PivotTo(v.Base);
        local v131 = v;

        for _, v2 in v.Body do
            v2.LocalTransparencyModifier = 0;
        end;

        for _, v2 in v131.Eyes do
            v2.LocalTransparencyModifier = 0;
        end;

        if v131.Light then
            v131.Light.Enabled = true;
            v131.Light.Brightness = v131.Brightness * 1;
        end;

        table.insert(Shell.Lurkers, v131);
    end;

    Shell.Waking = {};
end;

function Beats.Ambush(p132) -- Line: 457
    -- upvalues: u2 (copy), fernModels (copy)
    local Shell = p132.Shell;
    Shell.EyesBusy = true;
    local Horn = u2.Horn;

    if Horn then
        p132:Sound(Horn[1], Horn[2], 1);
    end;

    p132:Shake(0.32, 1);
    local u133 = fernModels(p132);
    local u134 = {};

    for _, v in Shell.Lurkers do
        local v135 = { v, v.Model:GetPivot() };
        table.insert(u134, v135);
    end;

    for _, v in Shell.Waking do
        v.Model:PivotTo(v.Base);
        local v136 = v;

        for _, v2 in v.Body do
            v2.LocalTransparencyModifier = 0;
        end;

        for _, v2 in v136.Eyes do
            v2.LocalTransparencyModifier = 0;
        end;

        if v136.Light then
            v136.Light.Enabled = true;
            v136.Light.Brightness = v136.Brightness * 1;
        end;

        table.insert(u134, { v136, v136.Base });
    end;

    Shell.Waking = {};
    local Position = p132.Home.Position;
    p132:Animate(0.9, function(p137, p138) -- Line: 474
        -- upvalues: u133 (copy), u134 (copy), Position (copy)
        for i, v in u133 do
            local v139 = math.min(p138 * 1.6, 1) * 3.141592653589793;
            local v140 = math.sin(v139) * 0.20943951023931956;
            v[1]:PivotTo(v[2] * CFrame.Angles(i % 2 == 0 and v140 and v140 or -v140, 0, i % 2 == 0 and -v140 * 0.6 or v140 * 0.6));
        end;

        for _, v in u134 do
            local v141 = v[2];
            local v142 = v141.Position:Lerp(Position, 0.45);
            v[1].Model:PivotTo(CFrame.new(v141.Position:Lerp(v142, p137)) * v141.Rotation);
            local math_clamp_ret = math.clamp(p137 * 1.4 - 0.4, 0, 1);
            local v143 = v[1];
            local v144 = 1 - math_clamp_ret;

            for _, v2 in v143.Body do
                v2.LocalTransparencyModifier = math_clamp_ret;
            end;

            for _, v2 in v143.Eyes do
                v2.LocalTransparencyModifier = math_clamp_ret;
            end;

            if v143.Light then
                v143.Light.Enabled = v144 > 0;
                v143.Light.Brightness = v143.Brightness * v144;
            end;
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local Thud = u2.Thud;

    if Thud then
        p132:Sound(Thud[1], Thud[2], 0.8);
    end;
end;

function Beats.Kick(u145) -- Line: 490
    -- upvalues: u2 (copy), setVisible (copy)
    local Shell = u145.Shell;
    local v146 = u145:Target("Crate");

    if not v146 then
        return;
    end;

    local BoundingBox, v147 = v146:GetBoundingBox();
    local v148 = BoundingBox.Position + Shell.Facing:VectorToWorldSpace((Vector3.new(0, -v147.Y / 2, v147.Z / 2)));
    local u149 = CFrame.new(v148) * Shell.Facing;
    local u150 = {
        { v146, v146:GetPivot() }
    };
    local Candle = u145.Scene.Dressing:FindFirstChild("Candle");

    if Candle then
        local v151 = { Candle, Candle:GetPivot() };
        table.insert(u150, v151);
    end;

    for _, v in Shell.Coins do
        table.insert(u150, { v, v.CFrame, true });
    end;

    local u152 = {};

    for _, v in { "Cup1", "Cup2", "Cup3" } do
        local v153 = u145:Target(v);

        if v153 then
            local v154 = { v153, v153:GetPivot(), math.random() * 0.4 - 0.2 };
            table.insert(u152, v154);
        end;
    end;

    local Pea = u145.Scene.Pea;
    local CFrame2 = Pea.CFrame;

    local function tip(p155) -- Line: 516
        -- upvalues: u149 (copy)
        return u149 * CFrame.Angles(p155, 0, 0) * u149:Inverse();
    end;

    local function apply(p156, p157) -- Line: 519
        -- upvalues: u149 (copy), u150 (copy), u152 (copy), Shell (copy), Pea (copy), CFrame2 (copy)
        local v158 = u149 * CFrame.Angles(p156, 0, 0) * u149:Inverse();

        for _, v in u150 do
            if v[3] then
                v[1].CFrame = v158 * v[2];
            else
                v[1]:PivotTo(v158 * v[2]);
            end;
        end;

        for _, v in u152 do
            local v159 = v[2];
            local v160 = CFrame.new(v159.Position.X, Shell.TopY, v159.Position.Z) * Shell.Facing * CFrame.new(0, 0, 0.27);
            local v161 = v160 * CFrame.Angles(1.5009831567151235 * p157, v[3] * p157, 0) * v160:Inverse();
            v[1]:PivotTo(v158 * v161 * v159);
        end;

        Pea.CFrame = v158 * CFrame2;
    end;

    local u162 = u145:Target("Purse");
    local Thud = u2.Thud;

    if Thud then
        u145:Sound(Thud[1], Thud[2], 0.9);
    end;

    u145:Shake(0.18, 0.5);
    u145:Animate(0.16, function(p163) -- Line: 539
        -- upvalues: apply (copy)
        apply(0.22689280275926285 * p163, p163 * 0.4);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

    if u162 then
        setVisible(u162, true);
        local PurseBase = Shell.PurseBase;
        local u164 = Shell.Facing:VectorToWorldSpace(Vector3.new(2.75, 0, -0.85));
        u145:Spawn(function() -- Line: 546
            -- upvalues: u145 (copy), u162 (copy), PurseBase (copy), u164 (copy), u2 (ref)
            u145:Animate(0.5, function(p165) -- Line: 547
                -- upvalues: u162 (ref), PurseBase (ref), u164 (ref)
                local v166 = math.sin(p165 * 3.141592653589793) * 0.22 + 0.22;
                local Vector3_new_ret = Vector3.new(0, v166, 0);
                u162:PivotTo(CFrame.new(PurseBase.Position + u164 * p165 + Vector3_new_ret) * PurseBase.Rotation * CFrame.Angles(0, 0, -1.2566370614359172 * p165) * CFrame.new(0, -0.22, 0));
            end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local v167 = u145;
            local Pouch = u2.Pouch;

            if Pouch then
                v167:Sound(Pouch[1], Pouch[2], 1);
            end;
        end);
    end;

    task.wait(0.05);
    local Shriek = u2.Shriek;

    if Shriek then
        u145:Sound(Shriek[1], Shriek[2], 1.05);
    end;

    u145:Animate(0.22, function(p168) -- Line: 556
        -- upvalues: apply (copy)
        apply(0.22689280275926285, 0.4 + p168 * 0.6);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    u145:Animate(0.45, function(p169) -- Line: 559
        -- upvalues: apply (copy)
        apply(0.22689280275926285 * (1 - p169), 1);
    end, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out);
    local Thud2 = u2.Thud;

    if Thud2 then
        u145:Sound(Thud2[1], Thud2[2], 0.75);
    end;
end;

function Beats.Leave(p170) -- Line: 565
    local v171 = p170:Target("Trail");

    if not v171 then
        return;
    end;

    local BoundingBox = v171:GetBoundingBox();
    p170:MoveCamera(CFrame.lookAt(p170.Home.Position:Lerp(BoundingBox.Position, 0.22) + Vector3.new(0, -0.4, 0), BoundingBox.Position + Vector3.new(0, 0.6, 0)), 1.5);
end;

return v1;
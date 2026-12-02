-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {},
    Hover = {}
};
local Beats = v1.Beats;
local u2 = {
    Splash = { "rbxassetid://110385681577265", 1.2 },
    Rumble = { "rbxassetid://108087747793625", 0.8 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 },
    Creak = { "rbxassetid://130227939296126", 0.6 },
    Coins = { "rbxassetid://124390166306985", 0.7 },
    Line = { "rbxassetid://122591136755058", 0.7 },
    Deeper = { "rbxassetid://111735655411470", 0.8 },
    Rise = { "rbxassetid://85425939728944", 0.9 }
};

local function play(p3, p4, p5, p6) -- Line: 24
    -- upvalues: u2 (copy)
    local v7 = u2[p4];

    if v7 then
        p3:Sound(v7[1], v7[2], p5, p6);
    end;
end;

local function clip(p8, p9, p10, p11) -- Line: 31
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

local function setFade(p14, p15) -- Line: 49
    for _, descendant in p14:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p15;
        end;
    end;
end;

local function burst(p16, p17, p18, p19) -- Line: 57
    if not p17 then
        return;
    end;

    local v20 = p17:Clone();
    v20.Position = p18;
    v20.Parent = p16;

    for _, descendant in v20:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
            local v21 = (descendant:GetAttribute("EmitCount") or 10) * p19;
            local math_round_ret = math.round(v21);
            local math_max_ret = math.max(1, math_round_ret);
            local Attribute = descendant:GetAttribute("EmitDelay");

            if Attribute then
                task.delay(Attribute, function() -- Line: 70
                    -- upvalues: descendant (copy), math_max_ret (copy)
                    if descendant.Parent then
                        descendant:Emit(math_max_ret);
                    end;
                end);
            else
                descendant:Emit(math_max_ret);
            end;
        end;
    end;
end;

local function splash(p22, p23, p24) -- Line: 82
    -- upvalues: burst (copy)
    local FX = game:GetService("ReplicatedStorage").Storage.FX;
    local Part = Instance.new("Part");
    Part.Name = "DiveSplash";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p23);
    Part.Parent = p22.Scene;
    local Eel = FX:FindFirstChild("Eel");
    local v25;

    if Eel then
        v25 = Eel:FindFirstChild("SplashSpray");
    else
        v25 = Eel;
    end;

    burst(Part, v25, Vector3.new(0, 2.2 * p24, 0), p24);

    if Eel then
        Eel = Eel:FindFirstChild("SplashDrops");
    end;

    burst(Part, Eel, Vector3.new(0, 0.3, 0), p24);
    local v26 = FX:FindFirstChild("Skills") and FX.Skills:FindFirstChild("WraithHurt");

    if v26 then
        v26 = v26:FindFirstChild("Death");
    end;

    if v26 then
        v26 = v26:FindFirstChild("Splash");
    end;

    burst(Part, v26, Vector3.new(0, 0.06, 0), p24);
    task.delay(3.5, function() -- Line: 100
        -- upvalues: Part (copy)
        Part:Destroy();
    end);
end;

local function spinDrum(p27, p28) -- Line: 105
    if p27.Drum and p27.DrumBase then
        p27.Drum.CFrame = CFrame.new(p27.DrumBase.Position) * CFrame.fromAxisAngle(p27.Axle, p28) * (p27.DrumBase - p27.DrumBase.Position);
    end;
end;

function v1.Start(p29) -- Line: 111
    -- upvalues: clip (copy)
    local u30 = {
        Bubbles = {},
        Glow = {},
        Lights = {},
        Sacks = {}
    };
    p29.Deep = u30;
    u30.Diver = p29:Actor("Silt Diver");
    local v31 = u30.Diver and u30.Diver:GetPivot();
    u30.DiverBase = v31;
    local v32 = clip(u30.Diver, "rbxassetid://89255693033042", true, Enum.AnimationPriority.Idle);
    u30.Tracks = { v32 };

    if v32 then
        v32:Play(0);
    end;

    u30.DiveTrack = clip(u30.Diver, "rbxassetid://89398499140869", false);

    if u30.DiveTrack then
        table.insert(u30.Tracks, u30.DiveTrack);
    end;

    local v33 = p29:Target("Winch");

    if v33 then
        v33 = v33:FindFirstChild("WinchRope");
    end;

    u30.Drum = v33;
    u30.DrumBase = u30.Drum and u30.Drum.CFrame;
    u30.Axle = p29.Scene.Origin.CFrame.LookVector;
    u30.Spin = 0;
    local v34 = p29:Target("Sacks");

    if v34 then
        u30.Sacks = p29:VisualParts(v34);
    end;

    local Dressing = p29.Scene:FindFirstChild("Dressing");

    for _, v in Dressing and Dressing:GetDescendants() or {} do
        if v:IsA("BasePart") and v.Name == "Bubble" then
            local Bubbles = u30.Bubbles;
            local v35 = {
                v,
                v.CFrame,
                math.random() * 3,
                0.9 + math.random() * 0.8
            };
            table.insert(Bubbles, v35);
        elseif v:IsA("BasePart") and (v.Name == "Glow" or (v.Name == "GlowSoft" or v.Name == "DepthGlow")) then
            table.insert(u30.Glow, { v, v.Transparency, #u30.Glow * 0.7 });
        elseif v:IsA("PointLight") then
            table.insert(u30.Lights, { v, v.Brightness, #u30.Lights * 2.3 });
        end;
    end;

    u30.Flare = 0;
    p29:Loop("Water", function(p36) -- Line: 145
        -- upvalues: u30 (copy)
        for _, v in u30.Lights do
            v[1].Brightness = v[2] * (0.88 + math.noise(p36 * 2.2 + v[3], 0.4) * 0.24 + u30.Flare);
        end;

        for _, v in u30.Glow do
            local v37 = math.sin(p36 * 1.6 + v[3]) * 0.06;
            v[1].Transparency = math.clamp(v[2] + v37 - u30.Flare * 0.4, 0, 1);
        end;

        for _, v in u30.Bubbles do
            local v38 = (p36 * v[4] + v[3]) % 2.2 / 2.2;
            v[1].CFrame = v[2] + Vector3.new(0, v38 * 0.55 * (1 + u30.Flare), 0);
            v[1].LocalTransparencyModifier = v38 > 0.75 and (v38 - 0.75) / 0.25 or 0;
        end;

        if not u30.Busy then
            local v39 = u30;
            v39.Spin = v39.Spin + math.sin(p36 * 0.7) * 0.0025;
            local v40 = u30;
            local Spin = u30.Spin;

            if v40.Drum and v40.DrumBase then
                v40.Drum.CFrame = CFrame.new(v40.DrumBase.Position) * CFrame.fromAxisAngle(v40.Axle, Spin) * (v40.DrumBase - v40.DrumBase.Position);
            end;
        end;
    end);
end;

function v1.Node(p41) -- Line: 165
    if p41.CamTo ~= p41.Home then
        p41:MoveCamera(p41.Home, 0.8);
    end;
end;

function v1.Stop(p42) -- Line: 171
    local Deep = p42.Deep;

    if Deep and Deep.Tracks then
        for _, v in Deep.Tracks do
            v:Stop(0);
        end;
    end;
end;

function Beats.Dive(u43) -- Line: 180
    -- upvalues: u2 (copy), splash (copy), setFade (copy)
    local Deep = u43.Deep;
    u43:FocusOn("Glow", 0.6);
    local Line = u2.Line;

    if Line then
        u43:Sound(Line[1], Line[2], 1, nil);
    end;

    Deep.Busy = true;
    u43:Spawn(function() -- Line: 185
        -- upvalues: Deep (copy), u43 (copy), u2 (ref)
        local Spin = Deep.Spin;
        u43:Animate(1.6, function(p44) -- Line: 187
            -- upvalues: Deep (ref), Spin (copy), u43 (ref), u2 (ref)
            local v45 = Deep;
            local v46 = Spin + p44 * 3.141592653589793 * 3;

            if v45.Drum and v45.DrumBase then
                v45.Drum.CFrame = CFrame.new(v45.DrumBase.Position) * CFrame.fromAxisAngle(v45.Axle, v46) * (v45.DrumBase - v45.DrumBase.Position);
            end;

            if math.floor(p44 * 12) ~= Deep.Click then
                Deep.Click = math.floor(p44 * 12);

                if Deep.Click % 3 == 0 then
                    local v47 = u43;
                    local v48 = 1.5 + Deep.Click * 0.02;
                    local Drum = Deep.Drum;
                    local Creak = u2.Creak;

                    if Creak then
                        v47:Sound(Creak[1], Creak[2], v48, Drum);
                    end;
                end;
            end;
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        Deep.Spin = Spin + 9.42477796076938;
        Deep.Busy = false;
    end);

    if Deep.Diver and Deep.DiverBase then
        local CFrame2 = u43.Scene.Origin.CFrame;
        local u49 = CFrame2 * Vector3.new(-6.9, 0, 6.15);
        local Y = CFrame2.Position.Y;
        local DiverBase = Deep.DiverBase;
        local Position = DiverBase.Position;
        local Vector3_new_ret = Vector3.new(u49.X, Position.Y, u49.Z);
        local Unit = (Vector3_new_ret - Position).Unit;
        local u50 = DiverBase - Position;
        local u51 = CFrame.lookAt(Position, Vector3_new_ret) - Position;
        local u52 = (Vector3_new_ret - Position).Magnitude - 0.84;
        local u53 = Y + 1.3;
        local DiveTrack = Deep.DiveTrack;

        if DiveTrack then
            DiveTrack:Play(0.12);
        end;

        local u54 = false;
        local u55 = false;
        local u56 = false;
        u43:Animate(1.7833333333333332, function(p57, p58) -- Line: 217
            -- upvalues: DiveTrack (copy), u50 (copy), u51 (copy), Position (copy), Unit (copy), u52 (copy), u53 (copy), Deep (copy), u54 (ref), u43 (copy), u2 (ref), u55 (ref), splash (ref), u49 (copy), Y (copy), u56 (ref)
            local v59 = p58 * 1.7833333333333332;
            local v60 = v59 * 60;

            if DiveTrack and (DiveTrack.IsPlaying and v59 >= 1.3033333333333332) then
                DiveTrack:AdjustSpeed(0);
            end;

            local math_clamp_ret = math.clamp(v60 / 20, 0, 1);
            local v61 = u50:Lerp(u51, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
            local v62;

            if v60 <= 22 then
                v62 = Position;
            elseif v60 <= 64 then
                local v63 = (v60 - 22) / 42;
                local v64 = Position + Unit * u52 * v63;
                v62 = Vector3.new(v64.X, Position.Y + (u53 - Position.Y) * v63 * v63 + 2 * v63 * (1 - v63), v64.Z);
            else
                local math_clamp_ret2 = math.clamp((v60 - 64) / 16, 0, 1);
                local v65 = math.max(0, v59 - 1.3333333333333333) / 0.45;
                local v66 = Position + Unit * (u52 + math_clamp_ret2 * 0.7 + v65 * 0.2);
                v62 = Vector3.new(v66.X, u53 - math_clamp_ret2 ^ 1.2 * 4.6 - v65 * 2.8, v66.Z);
            end;

            Deep.Diver:PivotTo(CFrame.new(v62) * v61);

            if v60 >= 27 and not u54 then
                u54 = true;
                local v67 = u43;
                local Whoosh = u2.Whoosh;

                if Whoosh then
                    v67:Sound(Whoosh[1], Whoosh[2], 1.1, nil);
                end;
            end;

            if v60 >= 61 and not u55 then
                u55 = true;
                splash(u43, Vector3.new(u49.X, Y, u49.Z), 1);
                local v68 = u43;
                local Splash = u2.Splash;

                if Splash then
                    v68:Sound(Splash[1], Splash[2], 1, nil);
                end;

                Deep.Flare = 0.8;
                u43:Shake(0.14, 0.35);
            end;

            if v60 >= 77 and not u56 then
                u56 = true;
                splash(u43, Vector3.new(u49.X, Y, u49.Z) + Unit * 0.5, 0.45);
                local v69 = u43;
                local Splash = u2.Splash;

                if Splash then
                    v69:Sound(Splash[1], Splash[2], 1.25, nil);
                end;
            end;
        end, Enum.EasingStyle.Linear);
        setFade(Deep.Diver, 1);
    end;

    local Deeper = u2.Deeper;

    if Deeper then
        u43:Sound(Deeper[1], Deeper[2], 1, nil);
    end;

    u43:Animate(0.6, function(p70) -- Line: 259
        -- upvalues: Deep (copy)
        Deep.Flare = 0.8 * (1 - p70);
    end);
end;

function Beats.Rob(u71) -- Line: 264
    -- upvalues: u2 (copy), clip (copy)
    local Deep = u71.Deep;
    u71:FocusOn("Haul", 0.5);

    for i, v in Deep.Sacks do
        task.delay((i - 1) * 0.03, function() -- Line: 268
            -- upvalues: u71 (copy), v (copy)
            u71:Hop({ v }, 0.16, 6, 0.3);
        end);
    end;

    local Coins = u2.Coins;

    if Coins then
        u71:Sound(Coins[1], Coins[2], 1, nil);
    end;

    task.wait(0.35);

    if Deep.Diver and Deep.DiverBase then
        local u72 = clip(Deep.Diver, "rbxassetid://110543345623766", false);

        if u72 then
            table.insert(Deep.Tracks, u72);
            u72:Play(0.1, 1, 0.9);
            task.delay(0.45, function() -- Line: 279
                -- upvalues: u72 (copy)
                u72:AdjustSpeed(0);
            end);
        end;

        local Position = u71.Scene.Focus.Haul.Position;
        local Position2 = Deep.DiverBase.Position;
        local CFrame_lookAt_ret = CFrame.lookAt(Position2, (Vector3.new(Position.X, Position2.Y, Position.Z)));
        u71:Animate(0.4, function(p73) -- Line: 286
            -- upvalues: Deep (copy), CFrame_lookAt_ret (copy)
            Deep.Diver:PivotTo(Deep.DiverBase:Lerp(CFrame_lookAt_ret, p73));
        end);
    end;

    local Whoosh = u2.Whoosh;

    if Whoosh then
        u71:Sound(Whoosh[1], Whoosh[2], 0.9, nil);
    end;

    task.wait(0.3);
    local Rumble = u2.Rumble;

    if Rumble then
        u71:Sound(Rumble[1], Rumble[2], 1, nil);
    end;

    local Rise = u2.Rise;

    if Rise then
        u71:Sound(Rise[1], Rise[2], 0.9, nil);
    end;

    Deep.Flare = 0.5;
    u71:Shake(0.18, 0.5);
    u71:Animate(0.6, function(p74) -- Line: 296
        -- upvalues: Deep (copy)
        Deep.Flare = 0.5 * (1 - p74);
    end);
end;

function v1.Hover.Winch(u75) -- Line: 301
    -- upvalues: u2 (copy)
    local Deep = u75.Deep;

    if not Deep or (Deep.Busy or Deep.Cranking) then
        return false;
    end;

    Deep.Cranking = true;
    local Drum = Deep.Drum;
    local Creak = u2.Creak;

    if Creak then
        u75:Sound(Creak[1], Creak[2], 1.45, Drum);
    end;

    u75:Spawn(function() -- Line: 308
        -- upvalues: Deep (copy), u75 (copy)
        local Spin = Deep.Spin;
        u75:Animate(0.4, function(p76) -- Line: 310
            -- upvalues: Deep (ref), Spin (copy)
            local v77 = Deep;
            local v78 = Spin + p76 * 3.141592653589793 * 0.6;

            if v77.Drum and v77.DrumBase then
                v77.Drum.CFrame = CFrame.new(v77.DrumBase.Position) * CFrame.fromAxisAngle(v77.Axle, v78) * (v77.DrumBase - v77.DrumBase.Position);
            end;
        end);
        Deep.Spin = Spin + 1.8849555921538759;
        Deep.Cranking = nil;
    end);

    return true;
end;

function v1.Hover.Sacks(u79) -- Line: 319
    -- upvalues: u2 (copy)
    local Deep = u79.Deep;

    if not Deep then
        return false;
    end;

    for i, v in Deep.Sacks do
        task.delay((i - 1) * 0.03, function() -- Line: 325
            -- upvalues: u79 (copy), v (copy)
            u79:Hop({ v }, 0.1, 4, 0.26);
        end);
    end;

    local Coins = u2.Coins;

    if Coins then
        u79:Sound(Coins[1], Coins[2], 1.15, nil);
    end;

    return true;
end;

return v1;
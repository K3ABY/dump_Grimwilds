-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {},
    Hover = {}
};
local Beats = v1.Beats;
local Hover = v1.Hover;
local FX = game.ReplicatedStorage.Storage.FX;
local Maw = FX.Skills:FindFirstChild("Maw");
local Under = FX:FindFirstChild("Under");
local u2 = {
    ["Mawsworn Acolyte"] = "rbxassetid://126593000367537",
    ["Mawsworn Warden"] = "rbxassetid://86308514032647",
    ["Mawsworn Fang"] = "rbxassetid://92572339477435",
    ["Mawsworn Coilhook"] = "rbxassetid://115314860022557"
};
local Color3_fromRGB_ret = Color3.fromRGB(176, 140, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(232, 220, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(70, 44, 128);
local Color3_fromRGB_ret4 = Color3.fromRGB(232, 214, 255);

local function soundOf(p3) -- Line: 21
    -- upvalues: FX (copy), Under (copy)
    local Sun = FX:FindFirstChild("Sun");
    local v4 = FX.Sounds:FindFirstChild(p3) or Sun and Sun.Sounds:FindFirstChild(p3) or Under and Under:FindFirstChild("Sounds") and Under.Sounds:FindFirstChild(p3);

    return v4;
end;

local function play(p5, p6, p7, p8, p9) -- Line: 27
    -- upvalues: soundOf (copy)
    local v10 = soundOf(p6);

    if v10 then
        return p5:Sound(v10.SoundId, (p7 or 1) * v10.Volume, p8, p9);
    end;
end;

local function clip(p11, p12, p13, p14) -- Line: 34
    if p11 then
        p11 = p11:FindFirstChildOfClass("Humanoid");
    end;

    if not (p11 and p12) then
        return nil;
    end;

    local v15 = p11:FindFirstChildOfClass("Animator");

    if not v15 then
        v15 = Instance.new("Animator");
        v15.Parent = p11;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p12;
    local v16 = v15:LoadAnimation(Animation);
    v16.Looped = p13 == true;
    v16.Priority = p14 or Enum.AnimationPriority.Action;

    return v16;
end;

local function holder(p17, p18) -- Line: 52
    local Part = Instance.new("Part");
    Part.Name = "RiteFX";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p18;
    Part.Parent = p17.Scene;

    return Part;
end;

local function burst(p19, p20, p21, p22) -- Line: 66
    if p20 then
        local Part = Instance.new("Part");
        Part.Name = "RiteFX";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(0.2, 0.2, 0.2);
        Part.CFrame = p21;
        Part.Parent = p19.Scene;
        local v23 = p20:Clone();

        if v23:IsA("Attachment") then
            v23.CFrame = CFrame.identity;
            v23.Parent = Part;
        else
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = Part;
            v23.Parent = Attachment;
        end;

        for _, descendant in Part:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
                local v24 = (descendant:GetAttribute("EmitCount") or 12) * (p22 or 1);
                local math_round_ret = math.round(v24);
                descendant:Emit((math.max(1, math_round_ret)));
            end;
        end;

        game.Debris:AddItem(Part, 4);

        return Part;
    end;
end;

local function setSocket(p25, p26, p27) -- Line: 90
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    if not p25 then
        return;
    end;

    if p26 then
        p25.ImageTransparency = 0;
        p25.ImageColor3 = p27 and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
        p25.Size = UDim2.fromScale(p27 and 0.24 or 0.15, p27 and 0.24 or 0.15);

        return;
    end;

    p25.ImageTransparency = 0.55;
    p25.ImageColor3 = Color3_fromRGB_ret3;
    p25.Size = UDim2.fromScale(0.15, 0.15);
end;

local function socketWorld(p28, p29) -- Line: 105
    local v30 = p28.Sockets[p29];

    if not (v30 and p28.Ring) then
        return nil;
    end;

    local X = p28.Ring.Size.X;
    local Vector3_new_ret = Vector3.new((v30.Position.X.Scale - 0.5) * X, 0.2, (v30.Position.Y.Scale - 0.5) * X);

    return p28.Ring.CFrame:PointToWorldSpace((Vector3.new(-Vector3_new_ret.X, Vector3_new_ret.Y, -Vector3_new_ret.Z)));
end;

function v1.Start(p31) -- Line: 115
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), clip (copy), u2 (copy), Maw (copy), soundOf (copy), Color3_fromRGB_ret4 (copy)
    local u32 = {
        Lit = 3,
        Spin = 0,
        SunScale = 1,
        Feed = 0,
        Tracks = {},
        Chants = {},
        Sockets = {}
    };
    p31.Rite = u32;
    local v33 = p31:Target("Circle");

    if v33 then
        v33 = v33:FindFirstChild("RingPlate");
    end;

    u32.Ring = v33;
    local v34 = u32.Ring and u32.Ring:FindFirstChild("Rite");
    local v35;

    if v34 then
        v35 = v34:FindFirstChild("Ring");
    else
        v35 = v34;
    end;

    u32.RingImage = v35;

    for i = 1, 5 do
        local Sockets = u32.Sockets;
        local v36;

        if v34 then
            v36 = v34:FindFirstChild("Socket" .. i);
        else
            v36 = v34;
        end;

        Sockets[i] = v36;
        local v37 = u32.Sockets[i];
        local v38 = i <= u32.Lit;
        local v39;

        if v37 then
            if v38 then
                v37.ImageTransparency = 0;
                v37.ImageColor3 = Color3_fromRGB_ret;
                v37.Size = UDim2.fromScale(0.15, 0.15);
                v39 = i;
            else
                v37.ImageTransparency = 0.55;
                v37.ImageColor3 = Color3_fromRGB_ret3;
                v37.Size = UDim2.fromScale(0.15, 0.15);
                v39 = i;
            end;
        else
            v39 = i;
        end;
    end;

    local v40 = u32.Ring and u32.Ring:FindFirstChild("Thread");
    u32.Thread = v40;
    local v41 = u32.Ring and u32.Ring:FindFirstChild("CircleGlow", true);
    u32.CircleGlow = v41;
    u32.GlowBright = u32.CircleGlow and (u32.CircleGlow.Brightness or 1.6) or 1.6;
    local BlackSun = p31.Scene.Dressing:FindFirstChild("BlackSun");
    u32.Sun = BlackSun;
    local v42;

    if BlackSun then
        v42 = BlackSun:FindFirstChild("Core");
    else
        v42 = BlackSun;
    end;

    u32.Core = v42;
    local v43;

    if BlackSun then
        v43 = BlackSun:FindFirstChild("Orb");
    else
        v43 = BlackSun;
    end;

    u32.Orb = v43;

    if BlackSun then
        BlackSun = BlackSun:FindFirstChild("Seams");
    end;

    u32.Seams = BlackSun;
    u32.SeamColour = u32.Seams and u32.Seams.Color;
    u32.SunParts = {};

    for _, v in { u32.Orb, u32.Seams } do
        if v and u32.Core then
            u32.SunParts[v] = {
                CFrame = u32.Core.CFrame:ToObjectSpace(v.CFrame),
                Size = v.Size
            };
        end;
    end;

    local v44 = u32.Core and u32.Core:FindFirstChild("Corona");
    local v45;

    if v44 then
        v45 = v44:FindFirstChild("Corona");
    else
        v45 = v44;
    end;

    u32.Corona = v45;
    local v46;

    if v44 then
        v46 = v44:FindFirstChild("Glow");
    else
        v46 = v44;
    end;

    u32.CoronaGlow = v46;
    local v47;

    if v44 then
        v47 = v44.Size;
    else
        v47 = v44;
    end;

    u32.CoronaSize = v47;
    u32.CoronaGui = v44;
    local v48 = u32.Core and u32.Core:FindFirstChild("SunGlow");
    u32.SunLight = v48;

    for _, child in p31.Scene.Actors:GetChildren() do
        local v49 = clip(child, u2[child:GetAttribute("Name") or ""] or u2[child:GetAttribute("Kind") or ""], true, Enum.AnimationPriority.Idle);

        if v49 then
            v49:Play(0);
            v49.TimePosition = math.random() * 2;
            table.insert(u32.Tracks, v49);
        end;

        if child.Name ~= "Champion" and (Maw and Maw:FindFirstChild("Chant")) then
            local v50 = child;

            for _, v in { "Left Arm", "Right Arm" } do
                local v51 = v50:FindFirstChild(v);

                if v51 then
                    local v52 = Maw.Chant:Clone();
                    v52.CFrame = CFrame.new(0, -1, 0);
                    v52.Parent = v51;

                    for _, descendant in v52:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    table.insert(u32.Chants, v52);
                end;
            end;
        end;
    end;

    local v53 = soundOf("MawChantHum");

    if v53 and u32.Ring then
        local v54 = v53:Clone();
        v54.Looped = true;
        v54.Volume = 0;
        v54.Parent = u32.Ring;
        v54:Play();
        u32.Hum = v54;
        u32.HumVolume = v53.Volume * 1.6;
        game:GetService("TweenService"):Create(v54, TweenInfo.new(1.2), {
            Volume = u32.HumVolume
        }):Play();
    end;

    p31:Loop("Rite", function(p55, p56) -- Line: 182
        -- upvalues: u32 (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref)
        u32.Spin = (u32.Spin + p56 * (u32.Broken and 0 or 5 + u32.Feed * 30)) % 360;

        if u32.RingImage and not u32.Broken then
            u32.RingImage.Rotation = u32.Spin;
        end;

        local v57 = u32.Sockets[u32.Lit + 1];

        if v57 and not (u32.Broken or u32.Busy) then
            local v58 = math.sin(p55 * 9) * 0.25 + 0.55 + 0.35 * math.noise(p55 * 4, 3.1);
            local math_clamp_ret = math.clamp(v58, 0, 1);
            v57.ImageColor3 = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret4, math_clamp_ret);
            v57.ImageTransparency = 0.3 - math_clamp_ret * 0.3;
        end;

        if u32.CircleGlow and not u32.Broken then
            u32.CircleGlow.Brightness = u32.GlowBright * (math.sin(p55 * 2.2) * 0.15 + 0.85 + u32.Feed * 0.8);
        end;

        if u32.Corona then
            u32.Corona.Rotation = p55 * (6 + u32.Feed * 40) % 360;
        end;

        if u32.CoronaGlow then
            local CoronaGlow = u32.CoronaGlow;
            local v59 = 0.45 - math.sin(p55 * 1.4) * 0.08 - u32.Feed * 0.3;
            CoronaGlow.ImageTransparency = math.clamp(v59, 0, 1);
        end;

        if u32.Core then
            local v60 = CFrame.new(0, math.sin(p55 * 0.8) * 0.12, 0) * CFrame.Angles(0, p55 * 0.15, 0);

            for i, v in u32.SunParts do
                i.Size = v.Size * u32.SunScale;
                i.CFrame = u32.Core.CFrame * v60 * CFrame.new(v.CFrame.Position * u32.SunScale) * v.CFrame.Rotation;
            end;
        end;
    end);
end;

function v1.Node(p61) -- Line: 212
    if p61.CamTo ~= p61.Home then
        p61:MoveCamera(p61.Home, 0.8);
    end;
end;

function v1.Stop(p62) -- Line: 218
    local Rite = p62.Rite;

    if not Rite then
        return;
    end;

    for _, v in Rite.Tracks do
        v:Stop(0);
    end;

    for _, v in Rite.Chants do
        v:Destroy();
    end;

    if Rite.Hum then
        Rite.Hum:Destroy();
    end;

    p62.Rite = nil;
end;

local function chantOff(p63) -- Line: 235
    for _, v in p63.Chants do
        for _, descendant in v:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;
    end;

    if p63.Hum then
        game:GetService("TweenService"):Create(p63.Hum, TweenInfo.new(0.35), {
            Volume = 0
        }):Play();
    end;
end;

function Hover.Circle(u64) -- Line: 248
    -- upvalues: soundOf (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local Rite = u64.Rite;

    if not Rite then
        return false;
    end;

    local v65 = soundOf("MawMarkLight");

    if v65 then
        u64:Sound(v65.SoundId, 0.55 * v65.Volume, 1.15, nil);
    end;

    u64:Spawn(function() -- Line: 254
        -- upvalues: u64 (copy), Rite (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
        u64:Animate(0.4, function(p66, p67) -- Line: 255
            -- upvalues: Rite (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
            local math_sin_ret = math.sin(p67 * 3.141592653589793);

            for i = 1, Rite.Lit do
                local v68 = Rite.Sockets[i];
                local v69;

                if v68 then
                    v68.Size = UDim2.fromScale(math_sin_ret * 0.06 + 0.15, math_sin_ret * 0.06 + 0.15);
                    v68.ImageColor3 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, math_sin_ret);
                    v69 = i;
                else
                    v69 = i;
                end;
            end;

            if Rite.RingImage then
                Rite.RingImage.ImageTransparency = 0.3 - math_sin_ret * 0.2;
            end;
        end, Enum.EasingStyle.Linear);
    end);

    return true;
end;

function Hover.Champion(p70) -- Line: 272
    -- upvalues: Maw (copy), burst (copy), soundOf (copy)
    local v71 = p70:Actor("Champion");

    if v71 then
        v71 = v71:FindFirstChild("Pole Lantern");
    end;

    if v71 then
        v71 = v71:FindFirstChild("LanternGlass");
    end;

    if v71 and Maw then
        burst(p70, Maw:FindFirstChild("LanternGlow"), v71.CFrame, 0.6);
    end;

    local v72 = soundOf("MawLanternHit");

    if v72 then
        p70:Sound(v72.SoundId, 0.35 * v72.Volume, 1.25, nil);
    end;

    return true;
end;

function Hover.Trail(p73, p74) -- Line: 283
    -- upvalues: soundOf (copy)
    p73:Hop(p73:VisualParts(p74), 0.1, 5, 0.3);
    local v75 = soundOf("MawShelterPlant");

    if v75 then
        p73:Sound(v75.SoundId, 0.25 * v75.Volume, 1.2, nil);
    end;

    return true;
end;

function Beats.Break(p76) -- Line: 289
    -- upvalues: soundOf (copy), chantOff (copy), burst (copy), Under (copy), Color3_fromRGB_ret2 (copy), socketWorld (copy), Maw (copy), Color3_fromRGB_ret3 (copy)
    local Rite = p76.Rite;
    p76:FocusOn("Circle", 0.5);
    task.wait(0.35);
    Rite.Busy = true;
    local v77 = soundOf("MawChantBreak");

    if v77 then
        p76:Sound(v77.SoundId, 1 * v77.Volume, nil, nil);
    end;

    chantOff(Rite);
    p76:Shake(0.25, 0.45);
    local v78 = Rite.Ring and Rite.Ring.Position or p76.Home.Position;
    local v79 = Under and Under:FindFirstChild("RuneShards");
    burst(p76, v79, CFrame.new(v78 + Vector3.new(0, 0.4, 0)), 1.6);
    local v80 = Under and Under:FindFirstChild("HexBurst");
    burst(p76, v80, CFrame.new(v78 + Vector3.new(0, 0.6, 0)), 1);

    if Rite.RingImage then
        Rite.RingImage.ImageColor3 = Color3_fromRGB_ret2;
        Rite.RingImage.ImageTransparency = 0;
    end;

    for i = Rite.Lit, 1, -1 do
        local v81 = socketWorld(Rite, i);

        if v81 and Maw then
            burst(p76, Maw:FindFirstChild("SocketFlare"), CFrame.new(v81), 1);
        end;

        local v82 = Rite.Sockets[i];

        if v82 then
            v82.ImageTransparency = 0.55;
            v82.ImageColor3 = Color3_fromRGB_ret3;
            v82.Size = UDim2.fromScale(0.15, 0.15);
        end;

        local v83 = i * 0.06 + 0.9;
        local v84 = soundOf("MawBindSnap");

        if v84 then
            p76:Sound(v84.SoundId, 0.45 * v84.Volume, v83, nil);
        end;

        task.wait(0.12);
        local _ = i;
    end;

    Rite.Broken = true;
    Rite.Lit = 0;
    local v85 = Rite.Sockets[4];

    if v85 then
        v85.ImageTransparency = 0.55;
        v85.ImageColor3 = Color3_fromRGB_ret3;
        v85.Size = UDim2.fromScale(0.15, 0.15);
    end;

    local v86 = soundOf("Snap");

    if v86 then
        p76:Sound(v86.SoundId, 0.9 * v86.Volume, nil, nil);
    end;

    p76:Animate(0.6, function(p87) -- Line: 317
        -- upvalues: Rite (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref)
        if Rite.RingImage then
            Rite.RingImage.ImageColor3 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret3, p87);
            Rite.RingImage.ImageTransparency = p87 * 0.75;
        end;

        if Rite.Thread then
            Rite.Thread.Transparency = NumberSequence.new((math.clamp(0.25 + p87, 0, 1)));
            Rite.Thread.Width0 = 0.75 * (1 - p87);
        end;

        if Rite.CircleGlow then
            Rite.CircleGlow.Brightness = Rite.GlowBright * (1 - p87 * 0.8);
        end;

        if Rite.Seams and Rite.SeamColour then
            Rite.Seams.Color = Rite.SeamColour:Lerp(Color3.fromRGB(40, 28, 60), p87);
        end;

        if Rite.SunLight then
            Rite.SunLight.Brightness = 1.2 * (1 - p87 * 0.7);
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

    if Rite.Thread then
        Rite.Thread.Enabled = false;
    end;

    local v88 = soundOf("Rumble");

    if not v88 then
        return;
    end;

    p76:Sound(v88.SoundId, 0.6 * v88.Volume, 1.1, nil);
end;

function Beats.Rise(u89) -- Line: 342
    -- upvalues: soundOf (copy), Maw (copy), burst (copy)
    local Rite = u89.Rite;
    u89:FocusOn("Champion", 0.45);
    local v90 = u89:Actor("Champion");

    if v90 then
        v90 = v90:FindFirstChild("Pole Lantern");
    end;

    if v90 then
        v90 = v90:FindFirstChild("LanternGlass");
    end;

    task.wait(0.25);
    local v91 = soundOf("MawGloomFlash");

    if v91 then
        u89:Sound(v91.SoundId, 0.9 * v91.Volume, nil, nil);
    end;

    if v90 and Maw then
        burst(u89, Maw:FindFirstChild("Flare"), v90.CFrame, 1);
        burst(u89, Maw:FindFirstChild("LanternGlow"), v90.CFrame, 1);
    end;

    u89:Shake(0.18, 0.35);
    local Position = u89.Home.Position;

    for _, child in u89.Scene.Actors:GetChildren() do
        if child:FindFirstChild("HumanoidRootPart") and child.Name ~= "Champion" then
            local Pivot = child:GetPivot();
            local CFrame_lookAt_ret = CFrame.lookAt(Pivot.Position, (Vector3.new(Position.X, Pivot.Position.Y, Position.Z)));
            u89:Spawn(function() -- Line: 361
                -- upvalues: u89 (copy), child (copy), Pivot (copy), CFrame_lookAt_ret (copy)
                u89:Animate(0.35, function(p92) -- Line: 362
                    -- upvalues: child (ref), Pivot (ref), CFrame_lookAt_ret (ref)
                    child:PivotTo(Pivot:Lerp(CFrame_lookAt_ret, p92));
                end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
            end);
        end;
    end;

    task.wait(0.3);
    local v93 = soundOf("MawCoilRise");

    if v93 then
        u89:Sound(v93.SoundId, 0.6 * v93.Volume, 1.1, nil);
    end;

    Rite.Busy = false;
end;

function Beats.Pass(p94) -- Line: 373
    -- upvalues: soundOf (copy)
    p94:FocusOn("Trail", 0.5);
    task.wait(0.25);
    local v95 = p94:Target("Trail");

    if v95 then
        p94:Hop(p94:VisualParts(v95), 0.08, 4, 0.3);
    end;

    local v96 = soundOf("MawShelterPlant");

    if v96 then
        p94:Sound(v96.SoundId, 0.3 * v96.Volume, 1.1, nil);
    end;

    task.wait(0.3);
    local v97 = soundOf("Tick");

    if not v97 then
        return;
    end;

    p94:Sound(v97.SoundId, 0.8 * v97.Volume, 0.9, nil);
end;

function Beats.Fed(p98) -- Line: 385
    -- upvalues: soundOf (copy), socketWorld (copy), Maw (copy), burst (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Under (copy)
    local Rite = p98.Rite;
    p98:FocusOn("Sun", 0.6);
    task.wait(0.3);
    local v99 = soundOf("Rise");

    if v99 then
        p98:Sound(v99.SoundId, 0.55 * v99.Volume, 1.15, nil);
    end;

    for i = Rite.Lit + 1, math.min(Rite.Lit + 2, #Rite.Sockets) do
        local v100 = socketWorld(Rite, i);

        if v100 and Maw then
            burst(p98, Maw:FindFirstChild("SocketFlare"), CFrame.new(v100), 1);
        end;

        local v101 = Rite.Sockets[i];

        if v101 then
            v101.ImageTransparency = 0;
            v101.ImageColor3 = Color3_fromRGB_ret2 or Color3_fromRGB_ret;
            v101.Size = UDim2.fromScale(0.24, 0.24);
        end;

        local v102 = i * 0.05 + 0.95;
        local v103 = soundOf("MawMarkLight");

        if v103 then
            p98:Sound(v103.SoundId, 0.8 * v103.Volume, v102, nil);
        end;

        task.wait(0.22);
        local _ = i;
    end;

    Rite.Lit = math.min(Rite.Lit + 2, #Rite.Sockets);
    p98:Animate(0.9, function(p104) -- Line: 400
        -- upvalues: Rite (copy)
        Rite.Feed = p104;
        Rite.SunScale = 1 + 0.18 * p104;

        if Rite.Thread then
            Rite.Thread.Width0 = 0.75 + p104 * 0.6;
            Rite.Thread.Width1 = 0.35 + p104 * 0.5;
        end;

        if Rite.SunLight then
            Rite.SunLight.Brightness = 1.2 + p104 * 1.2;
        end;

        if Rite.CoronaGui and Rite.CoronaSize then
            Rite.CoronaGui.Size = UDim2.fromScale(Rite.CoronaSize.X.Scale * (1 + p104 * 0.3), Rite.CoronaSize.Y.Scale * (1 + p104 * 0.3));
        end;
    end, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    local v105 = soundOf("CountdownPulse");

    if v105 then
        p98:Sound(v105.SoundId, 0.8 * v105.Volume, nil, nil);
    end;

    p98:Shake(0.12, 0.4);

    if Rite.Core and Under then
        burst(p98, Under:FindFirstChild("DarkWisp"), Rite.Core.CFrame, 1.2);
    end;
end;

return v1;
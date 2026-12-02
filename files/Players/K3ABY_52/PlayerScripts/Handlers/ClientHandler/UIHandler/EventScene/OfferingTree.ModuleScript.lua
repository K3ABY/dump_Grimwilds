-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Glint = { "rbxassetid://117133157069231", 1 },
    Creak = { "rbxassetid://97841130688168", 1.6 },
    Burst = { "rbxassetid://75656588757205", 2.2 },
    Roots = { "rbxassetid://104626243996186", 2 },
    Lash = { "rbxassetid://92618047241167", 1.6 },
    Snatch = { "rbxassetid://72125438596885", 1.3 },
    Hurt = { "rbxassetid://70891717287646", 1.8 }
};
local Color3_fromRGB_ret = Color3.fromRGB(110, 210, 180);
local Color3_fromRGB_ret2 = Color3.fromRGB(214, 255, 240);

local function play(p3, p4, p5, p6) -- Line: 22
    -- upvalues: u2 (copy)
    local v7 = u2[p4];

    if v7 then
        p3:Sound(v7[1], v7[2], p5, p6);
    end;
end;

local function clip(p8, p9, p10, p11) -- Line: 29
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

local function setHeart(p14, p15) -- Line: 47
    -- upvalues: Color3_fromRGB_ret2 (copy)
    for _, v in p14.Glow do
        v[1].Color = v[2]:Lerp(Color3_fromRGB_ret2, p15);
    end;

    if p14.HeartLight then
        p14.HeartLight.Brightness = p14.HeartBright * (1 + p15 * 2.5);
        p14.HeartLight.Range = p14.HeartRange + p15 * 10;
    end;
end;

function v1.Start(p16) -- Line: 57
    -- upvalues: clip (copy), setHeart (copy)
    local u17 = {
        Glow = {},
        Gifts = {},
        Tracks = {}
    };
    p16.Offering = u17;
    local v18 = p16:Target("Heart");

    for _, v in v18 and (v18:GetDescendants() or {}) or {} do
        if v:IsA("BasePart") and v.Material == Enum.Material.Neon then
            table.insert(u17.Glow, { v, v.Color });
        end;
    end;

    local v19 = p16:Target("Gifts");

    if v19 then
        v19 = v19:FindFirstChild("Pile");
    end;

    for _, v in v19 and v19:GetDescendants() or {} do
        if v:IsA("BasePart") then
            table.insert(u17.Gifts, { v, v.CFrame });
        end;
    end;

    local HeartLight = p16.Scene.Dressing:FindFirstChild("HeartLight");

    if HeartLight then
        HeartLight = HeartLight:FindFirstChildOfClass("PointLight");
    end;

    u17.HeartLight = HeartLight;
    u17.HeartBright = u17.HeartLight and (u17.HeartLight.Brightness or 1) or 1;
    u17.HeartRange = u17.HeartLight and (u17.HeartLight.Range or 16) or 16;

    if v18 then
        v18 = v18:FindFirstChild("Hit");
    end;

    u17.HeartPart = v18;
    u17.Sapling = p16:Actor("Sapling");
    local v20 = clip(u17.Sapling, "rbxassetid://72121629072016", true, Enum.AnimationPriority.Idle);

    if v20 then
        v20:Play(0);
        table.insert(u17.Tracks, v20);
    end;

    local GiftLight = p16.Scene.Dressing:FindFirstChild("GiftLight");

    if GiftLight then
        GiftLight = GiftLight:FindFirstChildOfClass("PointLight");
    end;

    u17.GiftLight = GiftLight;
    u17.GiftBright = u17.GiftLight and (u17.GiftLight.Brightness or 0.7) or 0.7;
    p16:Loop("Breathe", function(p21) -- Line: 87
        -- upvalues: u17 (copy), setHeart (ref)
        if not u17.Busy then
            setHeart(u17, math.sin(p21 * 1.6) * 0.12 + 0.12);
        end;

        if u17.GiftLight and not u17.Taken then
            u17.GiftLight.Brightness = u17.GiftBright * (0.88 + math.noise(p21 * 2.6, 0.4) * 0.24);
        end;
    end);
end;

function v1.Node(p22) -- Line: 97
    if p22.CamTo ~= p22.Home then
        p22:MoveCamera(p22.Home, 0.8);
    end;
end;

function v1.Stop(p23) -- Line: 103
    local Offering = p23.Offering;

    if Offering then
        for _, v in Offering.Tracks do
            v:Stop(0);
        end;

        if Offering.Mote then
            Offering.Mote:Destroy();
        end;
    end;
end;

local function wake(p24, p25, p26) -- Line: 115
    -- upvalues: clip (copy), u2 (copy)
    p24:FocusOn("Sapling", 0.45);
    task.wait(0.15);
    local v27 = clip(p25.Sapling, p26, false);

    if v27 then
        v27:Play(0.1);
        table.insert(p25.Tracks, v27);
    end;

    local Roots = u2.Roots;

    if Roots then
        p24:Sound(Roots[1], Roots[2], 1, nil);
    end;

    task.wait(0.35);
    local Lash = u2.Lash;

    if Lash then
        p24:Sound(Lash[1], Lash[2], 0.95, nil);
    end;

    p24:Shake(0.22, 0.5);
end;

function Beats.Offer(p28) -- Line: 129
    -- upvalues: Color3_fromRGB_ret (copy), u2 (copy), setHeart (copy), wake (copy)
    local Offering = p28.Offering;
    p28:FocusOn("Heart", 0.55);
    local u29 = Offering.HeartPart and Offering.HeartPart.Position or p28.Home.Position;
    local u30 = p28.Home.Position + p28.Home.LookVector * 4 - Vector3.new(0, 1.2, 0);
    local Part = Instance.new("Part");
    Part.Name = "OfferingMote";
    Part.Shape = Enum.PartType.Ball;
    Part.Size = Vector3.new(0.5, 0.5, 0.5);
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.CFrame = CFrame.new(u30);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 7;
    PointLight.Brightness = 1.4;
    PointLight.Parent = Part;
    Part.Parent = p28.Scene;
    Offering.Mote = Part;
    local Glint = u2.Glint;

    if Glint then
        p28:Sound(Glint[1], Glint[2], 0.9, nil);
    end;

    p28:Animate(0.75, function(p31) -- Line: 153
        -- upvalues: Part (copy), u30 (copy), u29 (copy)
        local CFrame_new = CFrame.new;
        local v32 = u30:Lerp(u29, p31);
        local v33 = math.sin(p31 * 3.141592653589793) * 2.2;
        Part.CFrame = CFrame_new(v32 + Vector3.new(0, v33, 0));
    end, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    Part:Destroy();
    Offering.Mote = nil;
    Offering.Busy = true;
    local Burst = u2.Burst;

    if Burst then
        p28:Sound(Burst[1], Burst[2], 1.05, nil);
    end;

    local Creak = u2.Creak;

    if Creak then
        p28:Sound(Creak[1], Creak[2], 0.9, nil);
    end;

    p28:Shake(0.18, 0.4);
    p28:Animate(0.5, function(p34) -- Line: 162
        -- upvalues: setHeart (ref), Offering (copy)
        setHeart(Offering, 1 - p34 * 0.75);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    Offering.Busy = false;
    wake(p28, Offering, "rbxassetid://114411572613941");
end;

function Beats.Gifts(p35) -- Line: 169
    -- upvalues: u2 (copy), wake (copy)
    local Offering = p35.Offering;
    p35:FocusOn("Gifts", 0.5);
    task.wait(0.1);
    local Snatch = u2.Snatch;

    if Snatch then
        p35:Sound(Snatch[1], Snatch[2], 1, nil);
    end;

    Offering.Taken = true;
    local u36 = (p35.Home.Position - (Offering.Gifts[1] and Offering.Gifts[1][2].Position or p35.Home.Position)) * Vector3.new(1, 0, 1);
    p35:Animate(0.6, function(p37) -- Line: 176
        -- upvalues: Offering (copy), u36 (copy)
        for _, v in Offering.Gifts do
            local v38 = v[1];
            local v39 = v[2] + u36 * 0.18 * p37;
            local v40 = math.sin(p37 * 3.141592653589793) * 0.9;
            v38.CFrame = v39 + Vector3.new(0, v40, 0);
            v[1].LocalTransparencyModifier = math.clamp((p37 - 0.45) / 0.55, 0, 1);
        end;

        if Offering.GiftLight then
            Offering.GiftLight.Brightness = Offering.GiftBright * (1 - p37);
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local Hurt = u2.Hurt;

    if Hurt then
        p35:Sound(Hurt[1], Hurt[2], 0.85, nil);
    end;

    wake(p35, Offering, "rbxassetid://89970981934433");
end;

return v1;
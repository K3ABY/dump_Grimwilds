-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Coin = { "rbxassetid://86571610491535", 0.9 },
    Splash = { "rbxassetid://110385681577265", 1 },
    Creak = { "rbxassetid://130227939296126", 0.6 },
    Rustle = { "rbxassetid://80777518447737", 1 },
    Shimmer = { "rbxassetid://84419255038388", 0.8 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Plink = { "rbxassetid://110385681577265", 0.35 },
    CreakSoft = { "rbxassetid://130227939296126", 0.35 }
};
local Color3_fromRGB_ret = Color3.fromRGB(226, 182, 80);

local function play(p3, p4, p5, p6) -- Line: 21
    -- upvalues: u2 (copy)
    local v7 = u2[p4];

    if v7 then
        p3:Sound(v7[1], v7[2], p5, p6);
    end;
end;

local function clip(p8, p9, p10, p11) -- Line: 28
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

local function setFade(p14, p15) -- Line: 46
    for _, descendant in p14:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p15;
        end;
    end;
end;

local function lightOf(p16, p17) -- Line: 54
    local v18 = p16.Scene and p16.Scene:FindFirstChild("Dressing") and p16.Scene.Dressing:FindFirstChild(p17);

    if v18 then
        v18 = v18:FindFirstChildOfClass("PointLight");
    end;

    return v18;
end;

local function fxPart(p19, p20, p21, p22, p23, p24) -- Line: 59
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = p20;
    Part.CFrame = p21;
    Part.Color = p22;
    Part.Material = p23 or Enum.Material.SmoothPlastic;

    if p24 then
        Part.Shape = p24;
    end;

    Part.Parent = p19.Scene;

    return Part;
end;

local function ripple(u25, u26) -- Line: 75
    u25:Spawn(function() -- Line: 76
        -- upvalues: u25 (copy), u26 (copy)
        local u27 = {};

        for i = 1, 18 do
            local CFrame_new_ret = CFrame.new(u26);
            local Color3_fromRGB_ret2 = Color3.fromRGB(170, 220, 210);
            local Neon = Enum.Material.Neon;
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Size = Vector3.new(0.05, 0.03, 0.2);
            Part.CFrame = CFrame_new_ret;
            Part.Color = Color3_fromRGB_ret2;
            Part.Material = Neon or Enum.Material.SmoothPlastic;
            Part.Parent = u25.Scene;
            u27[i] = Part;
            local _ = i;
        end;

        u25:Animate(0.9, function(p28) -- Line: 82
            -- upvalues: u27 (copy), u26 (ref)
            local v29 = 0.15 + p28 * 1.25;
            local v30 = v29 * 3.141592653589793 * 2 / 18 * 0.7;

            for i, v in u27 do
                local math_max_ret = math.max(0.05, v30);
                v.Size = Vector3.new(0.05, 0.03, math_max_ret);
                v.CFrame = CFrame.new(u26) * CFrame.Angles(0, i / 18 * 3.141592653589793 * 2, 0) * CFrame.new(v29, 0, 0);
                v.Transparency = 0.25 + p28 * 0.75;
            end;
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        for _, v in u27 do
            v:Destroy();
        end;
    end);
end;

local function setRope(p31, p32) -- Line: 99
    if p31.Strand and p31.StrandHinge then
        local Position = p31.RopeBase:ToObjectSpace(p32).Position;
        p31.Strand.CFrame = p31.StrandHinge * CFrame.new(0, Position.Y, 0) * CFrame.Angles(0, 0, Position.X * 1.4) * p31.StrandFromHinge;
    end;
end;

local function strandEnd(p33, p34) -- Line: 107
    if not (p33.Strand and p33.StrandHinge) then
        return;
    end;

    local Unit = p33.StrandFromHinge.Position.Unit;
    local math_max_ret = math.max(0.2, (p33.StrandHinge.Position.Y - p34) / -Unit.Y);
    p33.Strand.Size = Vector3.new(math_max_ret, p33.Strand.Size.Y, p33.Strand.Size.Z);
    p33.Strand.CFrame = p33.StrandHinge * CFrame.new(Unit * math_max_ret / 2) * p33.StrandFromHinge.Rotation;
end;

local function strandTo(p35, p36) -- Line: 115
    if not (p35.Strand and p35.StrandHinge) then
        return;
    end;

    local Position = p35.StrandHinge.Position;
    local math_max_ret = math.max(0.2, (Position - p36).Magnitude);
    p35.Strand.Size = Vector3.new(math_max_ret, p35.Strand.Size.Y, p35.Strand.Size.Z);
    p35.Strand.CFrame = CFrame.lookAt((Position + p36) / 2, p36) * CFrame.Angles(0, 1.5707963267948966, 0);
end;

local function moveBucket(p37, p38) -- Line: 124
    -- upvalues: strandTo (copy)
    p37.Bucket:PivotTo(p38);
    strandTo(p37, (p38 * CFrame.new(0, 0.34, 0)).Position);
end;

local function eyesFlare(u39, u40, u41) -- Line: 129
    local Well = u39.Well;
    u39:Spawn(function() -- Line: 131
        -- upvalues: u39 (copy), Well (copy), u40 (copy), u41 (copy)
        u39:Animate(0.3, function(p42) -- Line: 132
            -- upvalues: Well (ref), u40 (ref)
            Well.EyeLevel = 1 + (u40 - 1) * p42;
        end);
        task.wait(u41 or 0.3);
        u39:Animate(0.5, function(p43) -- Line: 136
            -- upvalues: Well (ref), u40 (ref)
            Well.EyeLevel = u40 + (1 - u40) * p43;
        end);
    end);
end;

local function eyesRise(p44, u45, p46) -- Line: 142
    local Well = p44.Well;
    p44:Animate(p46, function(p47) -- Line: 144
        -- upvalues: Well (copy), u45 (copy)
        for i, v in Well.EyeBase do
            i.CFrame = v + Vector3.new(0, u45 * p47, 0);
        end;

        if Well.Body and Well.BodyBase then
            Well.Body.CFrame = Well.BodyBase + Vector3.new(0, u45 * p47, 0);
        end;

        for i, v in Well.ShadeBase or {} do
            i.CFrame = v + Vector3.new(0, u45 * p47, 0);
        end;

        if Well.Spider and Well.SpiderBase then
            Well.Spider:PivotTo(Well.SpiderBase + Vector3.new(0, u45 * 0.6 * p47, 0));
        end;
    end);
end;

function v1.Start(p48) -- Line: 160
    -- upvalues: clip (copy)
    local u49 = {};
    p48.Well = u49;
    u49.Spider = p48:Actor("Spider");
    local v50 = u49.Spider and u49.Spider:GetPivot();
    u49.SpiderBase = v50;

    if u49.Spider then
        local HumanoidRootPart = u49.Spider:FindFirstChild("HumanoidRootPart");
        local v51 = u49.Spider:GetAttribute("FootDrop") or 1.64;
        local Origin = p48.Scene:FindFirstChild("Origin");
        local WishingWell = p48.Scene.Set:FindFirstChild("WishingWell");

        if WishingWell then
            WishingWell = WishingWell:FindFirstChild("WaterSurface");
        end;

        if HumanoidRootPart and (Origin and WishingWell) then
            local v52 = u49.SpiderBase:ToObjectSpace(HumanoidRootPart.CFrame);
            local Position = WishingWell.Position;
            local v53 = Origin.Position.Y + 1.45;
            local CFrame_new_ret = CFrame.new();
            u49.SpiderClimb = CFrame.new(Position.X, Position.Y - 1.25, Position.Z) * CFrame_new_ret * CFrame.Angles(1.0471975511965976, 0, 0) * v52:Inverse();
            u49.SpiderPerch = CFrame.new(Position.X, v53 + v51 * 0.85, Position.Z - 1.15) * CFrame_new_ret * CFrame.Angles(-0.3141592653589793, 0, 0) * v52:Inverse();
            u49.SpiderStand = u49.SpiderPerch;
        end;

        u49.Idle = clip(u49.Spider, "rbxassetid://102027328442525", true, Enum.AnimationPriority.Idle);

        if u49.Idle then
            u49.Idle:Play(0, 1, 0.8);
        end;
    end;

    u49.SpiderEyes = {};

    for _, v in u49.Spider and (u49.Spider:GetDescendants() or {}) or {} do
        if v:IsA("BasePart") and v.Name == "Body_EyeGlow" then
            table.insert(u49.SpiderEyes, v);
        end;
    end;

    u49.Eyes = {};
    u49.EyeBase = {};

    for _, child in p48.Scene.Dressing:GetChildren() do
        if child.Name == "Eye" and child:IsA("BasePart") then
            table.insert(u49.Eyes, child);
            u49.EyeBase[child] = child.CFrame;
        end;
    end;

    u49.Body = p48.Scene.Dressing:FindFirstChild("EyeBody");
    u49.ShadeBase = {};
    u49.ShadeParts = { u49.Body };
    local SpiderShade = p48.Scene.Dressing:FindFirstChild("SpiderShade");

    for _, v in SpiderShade and SpiderShade:GetChildren() or {} do
        if v:IsA("BasePart") then
            u49.ShadeBase[v] = v.CFrame;
            table.insert(u49.ShadeParts, v);
        end;
    end;

    u49.BodyBase = u49.Body and u49.Body.CFrame;
    local v54 = p48.Scene and p48.Scene:FindFirstChild("Dressing") and p48.Scene.Dressing:FindFirstChild("EyeGlow");

    if v54 then
        v54 = v54:FindFirstChildOfClass("PointLight");
    end;

    u49.EyeLight = v54;
    u49.EyeLightBase = u49.EyeLight and (u49.EyeLight.Brightness or 1.4) or 1.4;
    local v55 = p48.Scene and p48.Scene:FindFirstChild("Dressing") and p48.Scene.Dressing:FindFirstChild("Shimmer");

    if v55 then
        v55 = v55:FindFirstChildOfClass("PointLight");
    end;

    u49.Shimmer = v55;
    u49.ShimmerBase = u49.Shimmer and (u49.Shimmer.Brightness or 2) or 2;
    local v56 = p48.Scene and p48.Scene:FindFirstChild("Dressing") and p48.Scene.Dressing:FindFirstChild("CandleLight");

    if v56 then
        v56 = v56:FindFirstChildOfClass("PointLight");
    end;

    u49.Candle = v56;
    u49.CandleBase = u49.Candle and (u49.Candle.Brightness or 1.6) or 1.6;
    u49.EyeLevel = 1;
    u49.EyesShown = 1;
    local WishingWell = p48.Scene.Set:FindFirstChild("WishingWell");

    if WishingWell then
        WishingWell = WishingWell:FindFirstChild("WaterSurface");
    end;

    u49.Water = WishingWell;
    local WishingFrame = p48.Scene.Set:FindFirstChild("WishingFrame");
    local v57;

    if WishingFrame then
        v57 = WishingFrame:FindFirstChild("Frame_RopeCoil") or WishingFrame:FindFirstChild("Frame_Rope");
    else
        v57 = WishingFrame;
    end;

    u49.Rope = v57;
    u49.RopeBase = u49.Rope and u49.Rope.CFrame;
    local v58;

    if WishingFrame then
        v58 = WishingFrame:FindFirstChild("Frame_RopeStrand");
    else
        v58 = WishingFrame;
    end;

    u49.Strand = v58;

    if u49.Strand then
        u49.StrandHinge = CFrame.new(u49.Strand.CFrame * Vector3.new(u49.Strand.Size.X / 2 * (u49.Strand.CFrame.RightVector.Y < 0 and -1 or 1), 0, 0));
        u49.StrandFromHinge = u49.StrandHinge:ToObjectSpace(u49.Strand.CFrame);
    end;

    if WishingFrame then
        WishingFrame = WishingFrame:FindFirstChild("Frame_Spool");
    end;

    u49.Spool = WishingFrame;
    u49.SpoolBase = u49.Spool and u49.Spool.CFrame;
    local v59 = p48:Target("Bucket");

    if v59 then
        v59 = v59:FindFirstChild("BucketModel");
    end;

    u49.Bucket = v59;
    local v60 = u49.Bucket and u49.Bucket:GetPivot();
    u49.BucketBase = v60;
    p48:Loop("Well", function(p61) -- Line: 235
        -- upvalues: u49 (copy)
        local v62 = p61 % 4.3 < 0.12;

        for i, v in u49.Eyes do
            local v63 = math.noise(p61 * 2, i * 0.7) * 0.25;
            v.LocalTransparencyModifier = v62 and 1 or math.clamp(1 - u49.EyesShown + v63 * 0.4, 0, 1);
        end;

        for _, v in u49.ShadeParts do
            v.LocalTransparencyModifier = 1 - u49.EyesShown;
        end;

        for _, v in u49.SpiderEyes do
            v.LocalTransparencyModifier = v62 and 1 or 0;
        end;

        if u49.EyeLight then
            u49.EyeLight.Brightness = u49.EyeLightBase * u49.EyeLevel * u49.EyesShown * (0.8 + math.noise(p61 * 3, 4.2) * 0.4);
        end;

        if u49.Shimmer then
            u49.Shimmer.Brightness = u49.ShimmerBase * (0.75 + math.noise(p61 * 4, 1.3) * 0.5);
        end;

        if u49.Candle then
            u49.Candle.Brightness = u49.CandleBase * (0.85 + math.noise(p61 * 8, 0.7) * 0.3);
        end;
    end);
end;

v1.Hover = {};

function v1.Hover.Water(u64) -- Line: 263
    -- upvalues: u2 (copy)
    local Well = u64.Well;

    if Well.Stirring or not Well.Water then
        return false;
    end;

    Well.Stirring = true;
    local Plink = u2.Plink;

    if Plink then
        u64:Sound(Plink[1], Plink[2], 1.7, nil);
    end;

    local u65 = Well.Water.Position + Vector3.new(0, 0.05, 0);
    u64:Spawn(function() -- Line: 76
        -- upvalues: u64 (copy), u65 (copy)
        local u66 = {};

        for i = 1, 18 do
            local CFrame_new_ret = CFrame.new(u65);
            local Color3_fromRGB_ret2 = Color3.fromRGB(170, 220, 210);
            local Neon = Enum.Material.Neon;
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Size = Vector3.new(0.05, 0.03, 0.2);
            Part.CFrame = CFrame_new_ret;
            Part.Color = Color3_fromRGB_ret2;
            Part.Material = Neon or Enum.Material.SmoothPlastic;
            Part.Parent = u64.Scene;
            u66[i] = Part;
            local _ = i;
        end;

        u64:Animate(0.9, function(p67) -- Line: 82
            -- upvalues: u66 (copy), u65 (ref)
            local v68 = 0.15 + p67 * 1.25;
            local v69 = v68 * 3.141592653589793 * 2 / 18 * 0.7;

            for i, v in u66 do
                local math_max_ret = math.max(0.05, v69);
                v.Size = Vector3.new(0.05, 0.03, math_max_ret);
                v.CFrame = CFrame.new(u65) * CFrame.Angles(0, i / 18 * 3.141592653589793 * 2, 0) * CFrame.new(v68, 0, 0);
                v.Transparency = 0.25 + p67 * 0.75;
            end;
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        for _, v in u66 do
            v:Destroy();
        end;
    end);
    local Well2 = u64.Well;
    local u70 = 1.7;
    local u71 = 0.1;
    u64:Spawn(function() -- Line: 131
        -- upvalues: u64 (copy), Well2 (copy), u70 (copy), u71 (copy)
        u64:Animate(0.3, function(p72) -- Line: 132
            -- upvalues: Well2 (ref), u70 (ref)
            Well2.EyeLevel = 1 + (u70 - 1) * p72;
        end);
        task.wait(u71 or 0.3);
        u64:Animate(0.5, function(p73) -- Line: 136
            -- upvalues: Well2 (ref), u70 (ref)
            Well2.EyeLevel = u70 + (1 - u70) * p73;
        end);
    end);
    task.delay(0.5, function() -- Line: 270
        -- upvalues: Well (copy)
        Well.Stirring = nil;
    end);

    return true;
end;

function v1.Hover.Rope(u74) -- Line: 277
    -- upvalues: u2 (copy), strandTo (copy)
    local Well = u74.Well;

    if Well.Swaying or not (Well.Bucket and Well.BucketBase) then
        return false;
    end;

    Well.Swaying = true;
    local CreakSoft = u2.CreakSoft;

    if CreakSoft then
        u74:Sound(CreakSoft[1], CreakSoft[2], 1.15, nil);
    end;

    u74:Spawn(function() -- Line: 282
        -- upvalues: u74 (copy), Well (copy), strandTo (ref)
        u74:Animate(0.45, function(p75, p76) -- Line: 283
            -- upvalues: Well (ref), strandTo (ref)
            local v77 = math.sin(p76 * 3.141592653589793) * 0.14;
            local v78 = math.sin(p76 * 3.141592653589793 * 3) * 0.08726646259971647 * (1 - p76);
            local v79 = Well;
            local v80 = Well.BucketBase * CFrame.new(0, v77, 0) * CFrame.Angles(v78, 0, 0);
            v79.Bucket:PivotTo(v80);
            strandTo(v79, (v80 * CFrame.new(0, 0.34, 0)).Position);

            if Well.Spool and Well.SpoolBase then
                Well.Spool.CFrame = Well.SpoolBase * CFrame.Angles(math.sin(p76 * 3.141592653589793) * 0.5, 0, 0);
            end;
        end, Enum.EasingStyle.Linear);
        local v81 = Well;
        local BucketBase = Well.BucketBase;
        v81.Bucket:PivotTo(BucketBase);
        strandTo(v81, (BucketBase * CFrame.new(0, 0.34, 0)).Position);

        if Well.Spool and Well.SpoolBase then
            Well.Spool.CFrame = Well.SpoolBase;
        end;

        Well.Swaying = nil;
    end);

    return true;
end;

function v1.Hover.Bucket(u82) -- Line: 301
    -- upvalues: u2 (copy), strandTo (copy)
    local Well = u82.Well;

    if Well.Rocking or not (Well.Bucket and Well.BucketBase) then
        return false;
    end;

    Well.Rocking = true;
    local CreakSoft = u2.CreakSoft;

    if CreakSoft then
        u82:Sound(CreakSoft[1], CreakSoft[2], 1.45, nil);
    end;

    u82:Spawn(function() -- Line: 306
        -- upvalues: u82 (copy), Well (copy), strandTo (ref)
        u82:Animate(0.4, function(p83, p84) -- Line: 307
            -- upvalues: Well (ref), strandTo (ref)
            local v85 = math.sin(p84 * 3.141592653589793 * 3) * 0.12217304763960307 * (1 - p84);
            local v86 = Well;
            local v87 = Well.BucketBase * CFrame.new(0, math.sin(p84 * 3.141592653589793) * 0.08, 0) * CFrame.Angles(0, 0, v85);
            v86.Bucket:PivotTo(v87);
            strandTo(v86, (v87 * CFrame.new(0, 0.34, 0)).Position);
        end, Enum.EasingStyle.Linear);
        local v88 = Well;
        local BucketBase = Well.BucketBase;
        v88.Bucket:PivotTo(BucketBase);
        strandTo(v88, (BucketBase * CFrame.new(0, 0.34, 0)).Position);
        Well.Rocking = nil;
    end);

    return true;
end;

function v1.Node(p89) -- Line: 317
    if p89.CamTo ~= p89.Home then
        p89:MoveCamera(p89.Home, 0.8);
    end;
end;

function v1.Stop(p90) -- Line: 323
    local Well = p90.Well;

    if Well and Well.Idle then
        Well.Idle:Stop(0);
    end;
end;

function Beats.Toss(u91) -- Line: 330
    -- upvalues: Color3_fromRGB_ret (copy), u2 (copy)
    local Well = u91.Well;
    u91:FocusOn("Water", 0.7);

    if not Well.Water then
        return;
    end;

    local Position = Well.Water.Position;
    local u92 = u91.Home.Position + u91.Home.LookVector * 2 - Vector3.new(0, 1.2, 0);
    local CFrame_new_ret = CFrame.new(u92);
    local Metal = Enum.Material.Metal;
    local Cylinder = Enum.PartType.Cylinder;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.05, 0.26, 0.26);
    Part.CFrame = CFrame_new_ret;
    Part.Color = Color3_fromRGB_ret;
    Part.Material = Metal or Enum.Material.SmoothPlastic;

    if Cylinder then
        Part.Shape = Cylinder;
    end;

    Part.Parent = u91.Scene;
    local Coin = u2.Coin;

    if Coin then
        u91:Sound(Coin[1], Coin[2], 1.2, nil);
    end;

    u91:Animate(0.75, function(p93) -- Line: 338
        -- upvalues: u92 (copy), Position (copy), Part (copy)
        local v94 = u92:Lerp(Position + Vector3.new(0, 0.05, 0), p93);
        local v95 = math.sin(p93 * 3.141592653589793) * 1.2;
        local v96 = v94 + Vector3.new(0, v95, 0);
        Part.CFrame = CFrame.new(v96) * CFrame.Angles(p93 * 14, p93 * 5, 1.5707963267948966);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    Part:Destroy();
    local Splash = u2.Splash;

    if Splash then
        u91:Sound(Splash[1], Splash[2], 1.5, nil);
    end;

    local u97 = Position + Vector3.new(0, 0.05, 0);
    u91:Spawn(function() -- Line: 76
        -- upvalues: u91 (copy), u97 (copy)
        local u98 = {};

        for i = 1, 18 do
            local CFrame_new_ret2 = CFrame.new(u97);
            local Color3_fromRGB_ret2 = Color3.fromRGB(170, 220, 210);
            local Neon = Enum.Material.Neon;
            local Part2 = Instance.new("Part");
            Part2.Anchored = true;
            Part2.CanCollide = false;
            Part2.CanQuery = false;
            Part2.CanTouch = false;
            Part2.CastShadow = false;
            Part2.Size = Vector3.new(0.05, 0.03, 0.2);
            Part2.CFrame = CFrame_new_ret2;
            Part2.Color = Color3_fromRGB_ret2;
            Part2.Material = Neon or Enum.Material.SmoothPlastic;
            Part2.Parent = u91.Scene;
            u98[i] = Part2;
            local _ = i;
        end;

        u91:Animate(0.9, function(p99) -- Line: 82
            -- upvalues: u98 (copy), u97 (ref)
            local v100 = 0.15 + p99 * 1.25;
            local v101 = v100 * 3.141592653589793 * 2 / 18 * 0.7;

            for i, v in u98 do
                local math_max_ret = math.max(0.05, v101);
                v.Size = Vector3.new(0.05, 0.03, math_max_ret);
                v.CFrame = CFrame.new(u97) * CFrame.Angles(0, i / 18 * 3.141592653589793 * 2, 0) * CFrame.new(v100, 0, 0);
                v.Transparency = 0.25 + p99 * 0.75;
            end;
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        for _, v in u98 do
            v:Destroy();
        end;
    end);
    task.wait(0.15);
    local Shimmer = u2.Shimmer;

    if Shimmer then
        u91:Sound(Shimmer[1], Shimmer[2], 0.8, nil);
    end;

    local Well2 = u91.Well;
    local u102 = 2.4;
    local u103 = 0.4;
    u91:Spawn(function() -- Line: 131
        -- upvalues: u91 (copy), Well2 (copy), u102 (copy), u103 (copy)
        u91:Animate(0.3, function(p104) -- Line: 132
            -- upvalues: Well2 (ref), u102 (ref)
            Well2.EyeLevel = 1 + (u102 - 1) * p104;
        end);
        task.wait(u103 or 0.3);
        u91:Animate(0.5, function(p105) -- Line: 136
            -- upvalues: Well2 (ref), u102 (ref)
            Well2.EyeLevel = u102 + (1 - u102) * p105;
        end);
    end);
end;

function Beats.Climb(u106) -- Line: 350
    -- upvalues: u2 (copy), strandTo (copy)
    local Well = u106.Well;
    u106:FocusOn("Rope", 0.6);
    local Creak = u2.Creak;

    if Creak then
        u106:Sound(Creak[1], Creak[2], 0.9, nil);
    end;

    if Well.Bucket and (Well.BucketBase and (Well.Water and Well.StrandHinge)) then
        local Position = Well.StrandHinge.Position;
        local u107 = CFrame.new(Position.X, Well.Water.Position.Y + 2.75, Position.Z) * Well.BucketBase.Rotation;
        local u108 = CFrame.new(Position.X, Well.Water.Position.Y + 0.9, Position.Z) * Well.BucketBase.Rotation;
        u106:Animate(0.35, function(p109) -- Line: 358
            -- upvalues: Well (copy), u107 (copy), strandTo (ref)
            local v110 = Well;
            local v111 = Well.BucketBase:Lerp(u107, p109);
            local v112 = math.sin(p109 * 3.141592653589793) * 0.3;
            local v113 = v111 + Vector3.new(0, v112, 0);
            v110.Bucket:PivotTo(v113);
            strandTo(v110, (v113 * CFrame.new(0, 0.34, 0)).Position);
        end);
        u106:Animate(0.6, function(p114) -- Line: 361
            -- upvalues: Well (copy), u107 (copy), u108 (copy), strandTo (ref)
            local v115 = math.sin(p114 * 3.141592653589793 * 5) * 0.12 * (1 - p114 * 0.5);
            local v116 = Well;
            local v117 = u107:Lerp(u108, p114) * CFrame.new(v115, 0, 0) * CFrame.Angles(0, 0, v115 * 0.6);
            v116.Bucket:PivotTo(v117);
            strandTo(v116, (v117 * CFrame.new(0, 0.34, 0)).Position);

            if Well.Spool and Well.SpoolBase then
                Well.Spool.CFrame = Well.SpoolBase * CFrame.Angles(p114 * 4, 0, 0);
            end;
        end);
    end;

    u106:FocusOn("Water", 0.4);
    local Rustle = u2.Rustle;

    if Rustle then
        u106:Sound(Rustle[1], Rustle[2], 0.7, nil);
    end;

    local Well2 = u106.Well;
    local u118 = 2.6;
    local u119 = 0.5;
    u106:Spawn(function() -- Line: 131
        -- upvalues: u106 (copy), Well2 (copy), u118 (copy), u119 (copy)
        u106:Animate(0.3, function(p120) -- Line: 132
            -- upvalues: Well2 (ref), u118 (ref)
            Well2.EyeLevel = 1 + (u118 - 1) * p120;
        end);
        task.wait(u119 or 0.3);
        u106:Animate(0.5, function(p121) -- Line: 136
            -- upvalues: Well2 (ref), u118 (ref)
            Well2.EyeLevel = u118 + (1 - u118) * p121;
        end);
    end);
    local Well3 = u106.Well;
    local u122 = 0.35;
    u106:Animate(0.4, function(p123) -- Line: 144
        -- upvalues: Well3 (copy), u122 (copy)
        for i, v in Well3.EyeBase do
            i.CFrame = v + Vector3.new(0, u122 * p123, 0);
        end;

        if Well3.Body and Well3.BodyBase then
            Well3.Body.CFrame = Well3.BodyBase + Vector3.new(0, u122 * p123, 0);
        end;

        for i, v in Well3.ShadeBase or {} do
            i.CFrame = v + Vector3.new(0, u122 * p123, 0);
        end;

        if Well3.Spider and Well3.SpiderBase then
            Well3.Spider:PivotTo(Well3.SpiderBase + Vector3.new(0, u122 * 0.6 * p123, 0));
        end;
    end);
    u106:Shake(0.15, 0.25);
end;

local u124 = { { 0, 0.035, 0, 10, 0 }, { 0.1, 0.02, 0.06, -18, 40 }, { -0.09, 0.02, 0.07, 22, 110 }, { 0.07, 0.015, -0.1, -14, 200 }, { -0.08, 0.02, -0.08, 16, 300 }, { 0.02, 0.06, -0.02, -8, 150 }, { -0.03, 0.055, 0.05, 12, 260 } };

local function fillBucket(p125) -- Line: 382
    -- upvalues: u124 (copy)
    local Well = p125.Well;

    if Well.BucketFilled or not Well.Bucket then
        return;
    end;

    Well.BucketFilled = true;
    local Pivot = Well.Bucket:GetPivot();
    local v126 = Pivot * CFrame.new(0, -0.01, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Color3_fromRGB_ret2 = Color3.fromRGB(184, 142, 58);
    local Metal = Enum.Material.Metal;
    local Cylinder = Enum.PartType.Cylinder;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.12, 0.44, 0.44);
    Part.CFrame = v126;
    Part.Color = Color3_fromRGB_ret2;
    Part.Material = Metal or Enum.Material.SmoothPlastic;

    if Cylinder then
        Part.Shape = Cylinder;
    end;

    Part.Parent = p125.Scene;
    Part.Name = "Bucket_Heap";
    Part.Parent = Well.Bucket;
    local v127 = { Color3.fromRGB(214, 172, 74), Color3.fromRGB(190, 150, 66), Color3.fromRGB(226, 182, 80) };

    for i, v in u124 do
        local v128 = Pivot * CFrame.new(v[1], v[2], v[3]) * CFrame.Angles(0, math.rad(v[5]), 0) * CFrame.Angles(math.rad(v[4]), 0, 1.5707963267948966);
        local v129 = v127[i % 3 + 1];
        local Metal2 = Enum.Material.Metal;
        local Cylinder2 = Enum.PartType.Cylinder;
        local Part2 = Instance.new("Part");
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Size = Vector3.new(0.05, 0.26, 0.26);
        Part2.CFrame = v128;
        Part2.Color = v129;
        Part2.Material = Metal2 or Enum.Material.SmoothPlastic;

        if Cylinder2 then
            Part2.Shape = Cylinder2;
        end;

        Part2.Parent = p125.Scene;
        Part2.Name = "Bucket_Coin";
        Part2.Parent = Well.Bucket;
    end;
end;

function Beats.Bucket(u130) -- Line: 399
    -- upvalues: strandTo (copy), u2 (copy), fillBucket (copy)
    local Well = u130.Well;
    u130:FocusOn("Bucket", 0.5);

    if not (Well.Bucket and (Well.BucketBase and (Well.Water and Well.StrandHinge))) then
        return;
    end;

    local Position = Well.StrandHinge.Position;
    local u131 = CFrame.new(Position.X, Well.Water.Position.Y + 2.75, Position.Z) * Well.BucketBase.Rotation;
    local u132 = CFrame.new(Position.X, Well.Water.Position.Y - 0.12, Position.Z) * Well.BucketBase.Rotation;

    local function follow() -- Line: 407
        -- upvalues: strandTo (ref), Well (copy)
        strandTo(Well, Well.Bucket:GetPivot().Position + Vector3.new(0, 0.34, 0));
    end;

    local Creak = u2.Creak;

    if Creak then
        u130:Sound(Creak[1], Creak[2], 1.1, nil);
    end;

    u130:Animate(0.45, function(p133) -- Line: 411
        -- upvalues: Well (copy), u131 (copy), strandTo (ref)
        local Bucket = Well.Bucket;
        local v134 = Well.BucketBase:Lerp(u131, p133);
        local v135 = math.sin(p133 * 3.141592653589793) * 0.35;
        Bucket:PivotTo(v134 + Vector3.new(0, v135, 0));
        strandTo(Well, Well.Bucket:GetPivot().Position + Vector3.new(0, 0.34, 0));
    end);
    u130:FocusOn("Water", 0.3);
    u130:Animate(0.55, function(p136) -- Line: 416
        -- upvalues: Well (copy), u131 (copy), u132 (copy), strandTo (ref)
        Well.Bucket:PivotTo(u131:Lerp(u132, p136));
        strandTo(Well, Well.Bucket:GetPivot().Position + Vector3.new(0, 0.34, 0));
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local Splash = u2.Splash;

    if Splash then
        u130:Sound(Splash[1], Splash[2], 1.2, nil);
    end;

    local u137 = Well.Water.Position + Vector3.new(0, 0.05, 0);
    u130:Spawn(function() -- Line: 76
        -- upvalues: u130 (copy), u137 (copy)
        local u138 = {};

        for i = 1, 18 do
            local CFrame_new_ret = CFrame.new(u137);
            local Color3_fromRGB_ret2 = Color3.fromRGB(170, 220, 210);
            local Neon = Enum.Material.Neon;
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Size = Vector3.new(0.05, 0.03, 0.2);
            Part.CFrame = CFrame_new_ret;
            Part.Color = Color3_fromRGB_ret2;
            Part.Material = Neon or Enum.Material.SmoothPlastic;
            Part.Parent = u130.Scene;
            u138[i] = Part;
            local _ = i;
        end;

        u130:Animate(0.9, function(p139) -- Line: 82
            -- upvalues: u138 (copy), u137 (ref)
            local v140 = 0.15 + p139 * 1.25;
            local v141 = v140 * 3.141592653589793 * 2 / 18 * 0.7;

            for i, v in u138 do
                local math_max_ret = math.max(0.05, v141);
                v.Size = Vector3.new(0.05, 0.03, math_max_ret);
                v.CFrame = CFrame.new(u137) * CFrame.Angles(0, i / 18 * 3.141592653589793 * 2, 0) * CFrame.new(v140, 0, 0);
                v.Transparency = 0.25 + p139 * 0.75;
            end;
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        for _, v in u138 do
            v:Destroy();
        end;
    end);
    local Well2 = u130.Well;
    local u142 = 2.4;
    local u143 = 0.3;
    u130:Spawn(function() -- Line: 131
        -- upvalues: u130 (copy), Well2 (copy), u142 (copy), u143 (copy)
        u130:Animate(0.3, function(p144) -- Line: 132
            -- upvalues: Well2 (ref), u142 (ref)
            Well2.EyeLevel = 1 + (u142 - 1) * p144;
        end);
        task.wait(u143 or 0.3);
        u130:Animate(0.5, function(p145) -- Line: 136
            -- upvalues: Well2 (ref), u142 (ref)
            Well2.EyeLevel = u142 + (1 - u142) * p145;
        end);
    end);
    task.wait(0.15);
    fillBucket(u130);
    local Coin = u2.Coin;

    if Coin then
        u130:Sound(Coin[1], Coin[2], 0.9, nil);
    end;

    u130:Animate(0.5, function(p146) -- Line: 426
        -- upvalues: Well (copy), u132 (copy), u131 (copy), strandTo (ref)
        Well.Bucket:PivotTo(u132:Lerp(u131, p146));
        strandTo(Well, Well.Bucket:GetPivot().Position + Vector3.new(0, 0.34, 0));
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
end;

function Beats.Ambush(u147) -- Line: 432
    -- upvalues: u2 (copy), setFade (copy)
    local Well = u147.Well;
    local Whoosh = u2.Whoosh;

    if Whoosh then
        u147:Sound(Whoosh[1], Whoosh[2], 1.1, nil);
    end;

    u147:FocusOn("Spider", 0.45);
    u147:Spawn(function() -- Line: 436
        -- upvalues: u147 (copy), Well (copy)
        u147:Animate(0.35, function(p148) -- Line: 437
            -- upvalues: Well (ref)
            Well.EyesShown = 1 - p148;
        end);
    end);

    if not (Well.Spider and (Well.SpiderClimb and Well.SpiderPerch)) then
        return;
    end;

    local Pivot = Well.Spider:GetPivot();

    if Well.Water then
        local Splash = u2.Splash;

        if Splash then
            u147:Sound(Splash[1], Splash[2], 0.8, nil);
        end;

        local u149 = Well.Water.Position + Vector3.new(0, 0.05, 0);
        u147:Spawn(function() -- Line: 76
            -- upvalues: u147 (copy), u149 (copy)
            local u150 = {};

            for i = 1, 18 do
                local CFrame_new_ret = CFrame.new(u149);
                local Color3_fromRGB_ret2 = Color3.fromRGB(170, 220, 210);
                local Neon = Enum.Material.Neon;
                local Part = Instance.new("Part");
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = false;
                Part.Size = Vector3.new(0.05, 0.03, 0.2);
                Part.CFrame = CFrame_new_ret;
                Part.Color = Color3_fromRGB_ret2;
                Part.Material = Neon or Enum.Material.SmoothPlastic;
                Part.Parent = u147.Scene;
                u150[i] = Part;
                local _ = i;
            end;

            u147:Animate(0.9, function(p151) -- Line: 82
                -- upvalues: u150 (copy), u149 (ref)
                local v152 = 0.15 + p151 * 1.25;
                local v153 = v152 * 3.141592653589793 * 2 / 18 * 0.7;

                for i, v in u150 do
                    local math_max_ret = math.max(0.05, v153);
                    v.Size = Vector3.new(0.05, 0.03, math_max_ret);
                    v.CFrame = CFrame.new(u149) * CFrame.Angles(0, i / 18 * 3.141592653589793 * 2, 0) * CFrame.new(v152, 0, 0);
                    v.Transparency = 0.25 + p151 * 0.75;
                end;
            end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

            for _, v in u150 do
                v:Destroy();
            end;
        end);
    end;

    local Rustle = u2.Rustle;

    if Rustle then
        u147:Sound(Rustle[1], Rustle[2], 0.6, nil);
    end;

    u147:Animate(0.7, function(p154) -- Line: 450
        -- upvalues: Well (copy), Pivot (copy)
        Well.Spider:PivotTo(Pivot:Lerp(Well.SpiderPerch, p154));
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    u147:Shake(0.25, 0.35);
    local Thud = u2.Thud;

    if Thud then
        u147:Sound(Thud[1], Thud[2], 0.8, nil);
    end;

    task.wait(0.35);
    local u155 = (u147.Home.Position - Well.SpiderPerch.Position) * Vector3.new(1, 0, 1);
    local Pivot2 = Well.Spider:GetPivot();
    u147:Animate(0.45, function(p156) -- Line: 458
        -- upvalues: Well (copy), Pivot2 (copy), u155 (copy), setFade (ref)
        local Spider = Well.Spider;
        local v157 = Pivot2 + u155.Unit * 4 * p156;
        local v158 = math.sin(p156 * 3.141592653589793) * 1;
        Spider:PivotTo(v157 + Vector3.new(0, v158, 0));
        setFade(Well.Spider, (math.clamp((p156 - 0.6) / 0.4, 0, 1)));
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
end;

return v1;
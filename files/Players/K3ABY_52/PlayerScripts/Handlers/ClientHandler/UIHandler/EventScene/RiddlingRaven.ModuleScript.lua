-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Idle = "rbxassetid://128164026352214",
    Peck = "rbxassetid://135732104338783",
    Gale = "rbxassetid://115492905508298",
    Hit = "rbxassetid://74939420305174",
    Fly = "rbxassetid://121606368091025"
};
local u3 = {
    Caw = { "rbxassetid://99391436283250", 1.1 },
    Right = { "rbxassetid://113140014214698", 1 },
    Squawk = { "rbxassetid://98015876309890", 0.9 },
    Wrong = { "rbxassetid://80368838950114", 1.2 },
    Wings = { "rbxassetid://138690257021293", 1 },
    Lift = { "rbxassetid://106758333817504", 1.1 },
    Flap = { "rbxassetid://118702026048858", 0.9 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 },
    Coin = { "rbxassetid://86571610491535", 0.9 },
    Pouch = { "rbxassetid://85275364470167", 1 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Snatch = { "rbxassetid://72125438596885", 1.5 },
    Glint = { "rbxassetid://117133157069231", 1 },
    Shimmer = { "rbxassetid://84419255038388", 0.9 }
};
local Color3_fromRGB_ret = Color3.fromRGB(214, 200, 164);
local Color3_fromRGB_ret2 = Color3.fromRGB(176, 232, 150);
local Color3_fromRGB_ret3 = Color3.fromRGB(236, 112, 96);
local u4 = { "Coin", "Trinket", "Hoard" };
local u5 = { "Raven", "Flock1", "Flock2" };

local function feathersSource() -- Line: 36
    local RavenGale = game.ReplicatedStorage.Storage.FX.Skills:FindFirstChild("RavenGale");

    if RavenGale then
        RavenGale = RavenGale:FindFirstChild("Cast");
    end;

    if RavenGale then
        RavenGale = RavenGale:FindFirstChild("Gust1");
    end;

    if RavenGale then
        RavenGale = RavenGale:FindFirstChild("Feathers");
    end;

    return RavenGale;
end;

local function play(p6, p7, p8, p9) -- Line: 44
    -- upvalues: u3 (copy)
    local v10 = u3[p7];

    if v10 then
        p6:Sound(v10[1], v10[2], p8, p9);
    end;
end;

local function state(p11) -- Line: 51
    return p11.Raven;
end;

local function track(p12, p13, p14, p15, p16) -- Line: 55
    -- upvalues: u2 (copy)
    local Raven = p12.Raven;
    Raven.Tracks[p13] = Raven.Tracks[p13] or {};
    local v17 = Raven.Tracks[p13];

    if v17[p14] then
        return v17[p14];
    end;

    local v18 = p13:FindFirstChildOfClass("Humanoid");

    if not v18 then
        return nil;
    end;

    local v19 = v18:FindFirstChildOfClass("Animator");

    if not v19 then
        v19 = Instance.new("Animator");
        v19.Parent = v18;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = u2[p14];
    local v20 = v19:LoadAnimation(Animation);
    v20.Looped = p15 == true;
    v20.Priority = p16 or Enum.AnimationPriority.Action;
    v17[p14] = v20;

    return v20;
end;

local function playClip(p21, p22, p23, p24, p25) -- Line: 80
    -- upvalues: track (copy)
    local v26 = p21.Raven.Rigs[p22];

    if v26 then
        v26 = track(p21, v26.Model, p23);
    end;

    if v26 then
        v26:Play(p25 or 0.12, 1, p24 or 1);
    end;

    return v26;
end;

local function setVisible(p27, p28) -- Line: 90
    for _, descendant in p27:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name ~= "Hit" then
            descendant.LocalTransparencyModifier = p28 and 0 or 1;
        end;
    end;
end;

local function feathers(p29, p30) -- Line: 98
    -- upvalues: feathersSource (copy), Debris (copy)
    local v31 = feathersSource();

    if not v31 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p29;
    local v32 = v31:Clone();
    v32.Parent = Attachment;
    v32:Emit(p30 or 4);
    Debris:AddItem(Attachment, 4);
end;

local function headOf(p33, p34) -- Line: 112
    local v35 = p33.Raven.Rigs[p34];

    if v35 then
        v35 = v35.Model:FindFirstChild("Head");
    end;

    return v35;
end;

local function beakPoint(p36) -- Line: 118
    local Raven = p36.Raven.Rigs.Raven;

    if Raven then
        Raven = Raven.Model:FindFirstChild("Head");
    end;

    if not Raven then
        return p36.Scene.Origin.Position + Vector3.new(0, 6, 0);
    end;

    local BeakTip = Raven:FindFirstChild("BeakTip");

    return BeakTip and BeakTip.WorldPosition or Raven.Position;
end;

local function paint(p37, p38, p39) -- Line: 127
    -- upvalues: TweenService (copy)
    local Raven = p37.Raven;

    if p38 then
        p38 = Raven.Paint[p38];
    end;

    if p38 then
        TweenService:Create(p38, TweenInfo.new(0.25), {
            TextColor3 = p39
        }):Play();
    end;
end;

function v1.Start(p40) -- Line: 135
    -- upvalues: Color3_fromRGB_ret (copy), u4 (copy), setVisible (copy), u5 (copy), track (copy)
    local Scene = p40.Scene;
    local v41 = {
        Away = false,
        Tracks = {},
        Paint = {},
        Prize = {},
        Rigs = {}
    };
    p40.Raven = v41;

    for i = 1, 3 do
        local v42 = p40:Target("Arm" .. i);

        if v42 then
            v42 = v42:FindFirstChild("Paint", true);
        end;

        local v43;

        if v42 then
            v42.Text = "";
            v42.TextColor3 = Color3_fromRGB_ret;
            v41.Paint["Arm" .. i] = v42;
            v43 = i;
        else
            v43 = i;
        end;
    end;

    for _, v in u4 do
        local v44 = p40:Target(v);

        if v44 then
            local v45 = {
                Model = v44,
                Parts = {}
            };

            for _, descendant in v44:GetDescendants() do
                if descendant:IsA("BasePart") and descendant.Name ~= "Hit" then
                    table.insert(v45.Parts, { descendant, descendant.CFrame });
                end;
            end;

            v41.Prize[v] = v45;
            setVisible(v44, false);
        end;
    end;

    local v46 = p40:Target("Rock");

    if v46 then
        v41.RockParts = {};

        for _, descendant in v46:GetDescendants() do
            if descendant:IsA("BasePart") and descendant.Name ~= "Hit" then
                table.insert(v41.RockParts, { descendant, descendant.CFrame });
            end;
        end;
    end;

    for i, v in u5 do
        local v47 = p40:Actor(v);

        if v47 then
            v41.Rigs[v] = {
                Model = v47,
                Base = v47:GetPivot()
            };
            local v48 = track(p40, v47, "Idle", true, Enum.AnimationPriority.Idle);

            if v48 then
                v48:Play(0.2, 1, v == "Raven" and 0.8 or 0.85 + i * 0.08);
            end;
        end;
    end;

    local u49 = {};

    for _, descendant in Scene.Dressing:GetDescendants() do
        if descendant:IsA("PointLight") then
            table.insert(u49, { descendant, descendant.Brightness, #u49 * 3.1 });
        end;
    end;

    p40:Loop("Flicker", function(p50) -- Line: 186
        -- upvalues: u49 (copy)
        for _, v in u49 do
            local v51 = math.noise(p50 * 2.3 + v[3], 0.4) * 0.6 + math.noise(p50 * 6.7, v[3]) * 0.4;
            v[1].Brightness = v[2] * (0.92 + v51 * 0.18);
        end;
    end);
end;

function v1.Stop(p52) -- Line: 194
    local Raven = p52.Raven;

    if not Raven then
        return;
    end;

    for _, v in Raven.Tracks do
        for _, v2 in v do
            v2:Stop(0);
        end;
    end;
end;

function v1.Node(p53, p54) -- Line: 206
    -- upvalues: Color3_fromRGB_ret (copy)
    local Raven = p53.Raven;

    if not Raven then
        return;
    end;

    local v55 = false;

    for _, v in Raven.Paint do
        v.Text = "";
        v.TextColor3 = Color3_fromRGB_ret;
    end;

    for _, v in p54.Options or {} do
        local v56;

        if type(v.Target) == "string" then
            v56 = Raven.Paint[v.Target];
        else
            v56 = false;
        end;

        if v56 then
            v56.Text = v.Text or "";
            v55 = true;
        end;
    end;

    if not v55 then
        if Raven.Away then
            p53:MoveCamera(p53.Home, 0.9);
            Raven.Away = false;
        end;

        return;
    end;

    p53:FocusOn("Sign", 0.9);
    Raven.Away = true;
end;

function Beats.Ask(p57) -- Line: 232
    -- upvalues: u3 (copy), track (copy)
    local Raven = p57.Raven;
    p57:FocusOn("Raven", 0.8);
    Raven.Away = true;
    task.wait(0.15);
    local Raven2 = p57.Raven.Rigs.Raven;

    if Raven2 then
        Raven2 = Raven2.Model:FindFirstChild("Head");
    end;

    local Caw = u3.Caw;

    if Caw then
        p57:Sound(Caw[1], Caw[2], 1, Raven2);
    end;

    local Raven3 = p57.Raven.Rigs.Raven;

    if Raven3 then
        Raven3 = track(p57, Raven3.Model, "Peck");
    end;

    if Raven3 then
        Raven3:Play(0.12, 1, 0.7);
    end;

    p57:Shake(0.03, 0.4);
end;

local function dropParts(p58, u59, u60, p61) -- Line: 242
    local u62 = u59[1] and u59[1][2].Position;

    if not u62 then
        return;
    end;

    local function place(p63) -- Line: 247
        -- upvalues: u59 (copy), u60 (copy), u62 (copy)
        for _, v in u59 do
            local v64 = v[2];
            v[1].CFrame = CFrame.new((u60 + (v64.Position - u62) * 0.2):Lerp(v64.Position, p63)) * v64.Rotation * CFrame.Angles((1 - p63) * 6, (1 - p63) * 3, 0);
        end;
    end;

    place(0);

    for _, v in u59 do
        v[1].LocalTransparencyModifier = 0;
    end;

    p58:Animate(p61, place, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

    for _, v in u59 do
        v[1].CFrame = v[2];
    end;
end;

local function bounce(p65, u66, u67, p68) -- Line: 264
    p65:Animate(p68, function(p69) -- Line: 265
        -- upvalues: u67 (copy), u66 (copy)
        local v70 = math.sin(p69 * 3.141592653589793) * u67;

        for _, v in u66 do
            v[1].CFrame = v[2] + Vector3.new(0, v70, 0);
        end;
    end, Enum.EasingStyle.Linear);

    for _, v in u66 do
        v[1].CFrame = v[2];
    end;
end;

local function right(u71, p72, p73) -- Line: 276
    -- upvalues: paint (copy), Color3_fromRGB_ret2 (copy), u3 (copy), track (copy), dropParts (copy), bounce (copy)
    local Raven = u71.Raven;
    paint(u71, p72.Target, Color3_fromRGB_ret2);
    local Right = u3.Right;

    if Right then
        u71:Sound(Right[1], Right[2], 1, nil);
    end;

    u71:Spawn(function() -- Line: 280
        -- upvalues: u71 (copy), u3 (ref)
        task.wait(0.15);
        local v74 = u71;
        local Raven2 = u71.Raven.Rigs.Raven;

        if Raven2 then
            Raven2 = Raven2.Model:FindFirstChild("Head");
        end;

        local Squawk = u3.Squawk;

        if Squawk then
            v74:Sound(Squawk[1], Squawk[2], 1.05, Raven2);
        end;
    end);
    task.wait(0.35);
    local Raven2 = u71.Raven.Rigs.Raven;

    if Raven2 then
        Raven2 = track(u71, Raven2.Model, "Hit");
    end;

    if Raven2 then
        Raven2:Play(0.12, 1, 0.6);
    end;

    u71:FocusOn("Prize", 0.9);
    Raven.Away = true;
    task.wait(0.3);
    local Raven3 = u71.Raven.Rigs.Raven;

    if Raven3 then
        Raven3 = Raven3.Model:FindFirstChild("Head");
    end;

    local u75;

    if Raven3 then
        local BeakTip = Raven3:FindFirstChild("BeakTip");
        u75 = BeakTip and BeakTip.WorldPosition or Raven3.Position;
    else
        u75 = u71.Scene.Origin.Position + Vector3.new(0, 6, 0);
    end;

    if p73 == 1 then
        local Coin = Raven.Prize.Coin;

        if Coin then
            local Coin2 = u3.Coin;

            if Coin2 then
                u71:Sound(Coin2[1], Coin2[2], 1.2, nil);
            end;

            dropParts(u71, Coin.Parts, u75, 0.55);
            local Coin3 = u3.Coin;

            if Coin3 then
                u71:Sound(Coin3[1], Coin3[2], 0.9, nil);
            end;

            bounce(u71, Coin.Parts, 0.12, 0.2);
        end;
    elseif p73 == 2 then
        local Trinket = Raven.Prize.Trinket;

        if Trinket then
            dropParts(u71, Trinket.Parts, u75, 0.55);
            local Glint = u3.Glint;

            if Glint then
                u71:Sound(Glint[1], Glint[2], 1, nil);
            end;

            bounce(u71, Trinket.Parts, 0.1, 0.18);
            local Glow = Trinket.Model:FindFirstChild("Glow", true);

            if Glow then
                Glow.Enabled = true;
                local Brightness = Glow.Brightness;
                u71:Spawn(function() -- Line: 308
                    -- upvalues: u71 (copy), Glow (copy), Brightness (copy)
                    u71:Animate(0.6, function(p76) -- Line: 309
                        -- upvalues: Glow (ref), Brightness (ref)
                        Glow.Brightness = Brightness * (math.sin(p76 * 3.141592653589793) * 2.5 + 1);
                    end);
                end);
            end;

            local Shimmer = u3.Shimmer;

            if Shimmer then
                u71:Sound(Shimmer[1], Shimmer[2], 1.1, nil);
            end;
        end;
    else
        local Hoard = Raven.Prize.Hoard;

        if Hoard then
            local u77 = {};
            local v78 = {};

            for _, v in Hoard.Parts do
                table.insert(v[1].Name == "Coin" and v78 and v78 or u77, v);
            end;

            for _, v in v78 do
                v[1].LocalTransparencyModifier = 1;
            end;

            local Pouch = u3.Pouch;

            if Pouch then
                u71:Sound(Pouch[1], Pouch[2], 1, nil);
            end;

            dropParts(u71, u77, u75, 0.5);
            local Thud = u3.Thud;

            if Thud then
                u71:Sound(Thud[1], Thud[2], 1.2, nil);
            end;

            for i, v in v78 do
                u71:Spawn(function() -- Line: 330
                    -- upvalues: i (copy), dropParts (ref), u71 (copy), v (copy), u77 (copy), u75 (copy)
                    task.wait(i * 0.06);
                    dropParts(u71, { v }, u77[1] and u77[1][2].Position + Vector3.new(0, 0.3, 0) or u75, 0.25);
                end);

                if i % 2 == 0 then
                    local v79 = 0.9 + i * 0.05;
                    local Coin = u3.Coin;

                    if Coin then
                        u71:Sound(Coin[1], Coin[2], v79, nil);
                    end;
                end;
            end;

            task.wait(#v78 * 0.06 + 0.3);
            local Raven4 = u71.Raven.Rigs.Raven;

            if Raven4 then
                Raven4 = track(u71, Raven4.Model, "Hit");
            end;

            if Raven4 then
                Raven4:Play(0.12, 1, 0.45);
            end;
        end;
    end;
end;

function Beats.Right1(p80, p81) -- Line: 344
    -- upvalues: right (copy)
    right(p80, p81, 1);
end;

function Beats.Right2(p82, p83) -- Line: 348
    -- upvalues: right (copy)
    right(p82, p83, 2);
end;

function Beats.Right3(p84, p85) -- Line: 352
    -- upvalues: right (copy)
    right(p84, p85, 3);
end;

local function ruffle(u86, u87) -- Line: 356
    -- upvalues: track (copy), feathers (copy), u3 (copy)
    local Raven = u86.Raven;

    for i, v in { "Flock1", "Flock2" } do
        local u88 = Raven.Rigs[v];

        if u88 then
            u86:Spawn(function() -- Line: 361
                -- upvalues: i (copy), u86 (copy), v (copy), track (ref), u88 (copy), feathers (ref), u87 (copy)
                task.wait((i - 1) * 0.12);
                local v89 = u86;
                local v90 = v89.Raven.Rigs[v];

                if v90 then
                    v90 = track(v89, v90.Model, "Gale");
                end;

                if v90 then
                    v90:Play(0.08, 1, 1.4);
                end;

                local Body = u88.Model:FindFirstChild("Body");

                if Body then
                    feathers(Body.Position + Vector3.new(0, 0.6, 0), u87);
                end;
            end);
        end;
    end;

    local Wings = u3.Wings;

    if Wings then
        u86:Sound(Wings[1], Wings[2], 1, nil);
    end;

    u86:Spawn(function() -- Line: 372
        -- upvalues: u86 (copy), u3 (ref)
        task.wait(0.2);
        local v91 = u86;
        local Flap = u3.Flap;

        if Flap then
            v91:Sound(Flap[1], Flap[2], 1.1, nil);
        end;
    end);
end;

function Beats.Wrong(p92, p93) -- Line: 378
    -- upvalues: paint (copy), Color3_fromRGB_ret3 (copy), u3 (copy), track (copy), ruffle (copy), feathers (copy)
    local Raven = p92.Raven;
    paint(p92, p93.Target, Color3_fromRGB_ret3);
    local Raven2 = p92.Raven.Rigs.Raven;

    if Raven2 then
        Raven2 = Raven2.Model:FindFirstChild("Head");
    end;

    local Wrong = u3.Wrong;

    if Wrong then
        p92:Sound(Wrong[1], Wrong[2], 1, Raven2);
    end;

    task.wait(0.3);
    p92:MoveCamera(p92.Home, 0.6);
    Raven.Away = false;
    local Raven3 = p92.Raven.Rigs.Raven;

    if Raven3 then
        Raven3 = track(p92, Raven3.Model, "Gale");
    end;

    if Raven3 then
        Raven3:Play(0.08, 1, 1.3);
    end;

    ruffle(p92, 6);
    p92:Shake(0.12, 0.9);
    local Raven4 = p92.Raven.Rigs.Raven;

    if Raven4 then
        Raven4 = Raven4.Model:FindFirstChild("Head");
    end;

    if Raven4 then
        feathers(Raven4.Position, 5);
    end;
end;

function Beats.Rock(u94) -- Line: 394
    -- upvalues: u3 (copy), ruffle (copy)
    local u95 = u94.Raven.RockParts or {};
    local Raven = u94.Raven.Rigs.Raven;

    if Raven then
        Raven = Raven.Model:FindFirstChild("Head");
    end;

    if #u95 == 0 or not Raven then
        return;
    end;

    local u96 = u95[1][2];
    local u97 = Raven.Position + u94.Home.RightVector * 2.4 + Vector3.new(0, 0.8, 0);
    local u98 = u97 + (u97 - u96.Position).Unit * 6 + Vector3.new(0, -3, 0);
    local Whoosh = u3.Whoosh;

    if Whoosh then
        u94:Sound(Whoosh[1], Whoosh[2], 1.2, nil);
    end;

    u94:Animate(0.45, function(p99) -- Line: 405
        -- upvalues: u96 (copy), u97 (copy), u95 (copy)
        local v100 = u96.Position:Lerp(u97, p99);
        local v101 = math.sin(p99 * 3.141592653589793) * 1.6;
        local v102 = v100 + Vector3.new(0, v101, 0);

        for _, v in u95 do
            v[1].CFrame = CFrame.new(v102 + (v[2].Position - u96.Position)) * v[2].Rotation * CFrame.Angles(p99 * 8, p99 * 5, 0);
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    u94:Spawn(function() -- Line: 411
        -- upvalues: u94 (copy), u97 (copy), u98 (copy), u95 (copy), u3 (ref)
        u94:Animate(0.4, function(p103) -- Line: 412
            -- upvalues: u97 (ref), u98 (ref), u95 (ref)
            local v104 = u97:Lerp(u98, p103);

            for _, v in u95 do
                v[1].CFrame = CFrame.new(v104) * v[2].Rotation * CFrame.Angles(8 + p103 * 4, 5, 0);
                v[1].LocalTransparencyModifier = p103;
            end;
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        local v105 = u94;
        local Thud = u3.Thud;

        if Thud then
            v105:Sound(Thud[1], Thud[2], 0.7, nil);
        end;
    end);
    task.wait(0.25);
    ruffle(u94, 5);
    u94:Shake(0.08, 0.6);
end;

function Beats.Dive(u106) -- Line: 426
    -- upvalues: u3 (copy), u5 (copy), track (copy), feathers (copy)
    local Raven = u106.Raven;
    local Lift = u3.Lift;

    if Lift then
        u106:Sound(Lift[1], Lift[2], 1, nil);
    end;

    local Wrong = u3.Wrong;

    if Wrong then
        u106:Sound(Wrong[1], Wrong[2], 0.9, nil);
    end;

    u106:Shake(0.3, 1);
    local u107 = {};

    for _, v in u5 do
        local v108 = Raven.Rigs[v];

        if v108 then
            local v109 = u106.Raven.Rigs[v];

            if v109 then
                v109 = track(u106, v109.Model, "Fly");
            end;

            if v109 then
                v109:Play(0.05, 1, 1.2);
            end;

            local v110 = { v108.Model, v108.Model:GetPivot() };
            table.insert(u107, v110);
            local Body = v108.Model:FindFirstChild("Body");

            if Body then
                feathers(Body.Position, 6);
            end;
        end;
    end;

    local Position = u106.Home.Position;
    u106:Spawn(function() -- Line: 444
        -- upvalues: u106 (copy), u3 (ref)
        task.wait(0.2);
        local v111 = u106;
        local Flap = u3.Flap;

        if Flap then
            v111:Sound(Flap[1], Flap[2], 1, nil);
        end;
    end);
    u106:Animate(0.9, function(p112) -- Line: 448
        -- upvalues: u107 (copy), Position (copy)
        for _, v in u107 do
            local v113 = v[2];
            local v114 = v113.Position:Lerp(Position, 0.6) + Vector3.new(0, 1.2, 0);
            v[1]:PivotTo(CFrame.new(v113.Position:Lerp(v114, p112)) * v113.Rotation);
            local math_clamp_ret = math.clamp(p112 * 1.5 - 0.5, 0, 1);

            for _, descendant in v[1]:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = math_clamp_ret;
                end;
            end;
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
end;

local function take(p115, p116, p117) -- Line: 463
    -- upvalues: u3 (copy)
    local u118 = p115.Raven.Prize[p116];

    if not u118 then
        return;
    end;

    local u119 = p115.Home.LookVector * -1.6 + Vector3.new(0, 0.3, 0);
    local v120 = u3[p117];

    if v120 then
        p115:Sound(v120[1], v120[2], 1, nil);
    end;

    p115:Animate(0.7, function(p121) -- Line: 471
        -- upvalues: u118 (copy), u119 (copy)
        for _, v in u118.Parts do
            local v122 = v[1];
            local v123 = v[2] + u119 * p121;
            local v124 = math.sin(p121 * 3.141592653589793) * 0.25;
            v122.CFrame = v123 + Vector3.new(0, v124, 0);
            v[1].LocalTransparencyModifier = math.clamp((p121 - 0.45) / 0.55, 0, 1);
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local Snatch = u3.Snatch;

    if Snatch then
        p115:Sound(Snatch[1], Snatch[2], 1.1, nil);
    end;
end;

function Beats.TakeCoin(p125) -- Line: 480
    -- upvalues: take (copy)
    take(p125, "Coin", "Coin");
end;

function Beats.TakeTrinket(p126) -- Line: 484
    -- upvalues: take (copy)
    take(p126, "Trinket", "Glint");
end;

function Beats.ClaimHoard(p127) -- Line: 488
    -- upvalues: track (copy), take (copy), u3 (copy), ruffle (copy)
    local Raven = p127.Raven;
    local Raven2 = p127.Raven.Rigs.Raven;

    if Raven2 then
        Raven2 = track(p127, Raven2.Model, "Hit");
    end;

    if Raven2 then
        Raven2:Play(0.12, 1, 0.45);
    end;

    take(p127, "Hoard", "Pouch");
    local Coin = u3.Coin;

    if Coin then
        p127:Sound(Coin[1], Coin[2], 1.15, nil);
    end;

    if Raven then
        ruffle(p127, 2);
    end;
end;

return v1;
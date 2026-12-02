-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local Tells = require(script.Parent:WaitForChild("Tells"));
local Color3_fromRGB_ret = Color3.fromRGB(178, 124, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(214, 196, 255);
Color3.fromRGB(84, 44, 150);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 246, 236);
local Color3_fromRGB_ret4 = Color3.fromRGB(242, 213, 140);
Color3.fromRGB(255, 196, 120);
Color3.fromRGB(255, 142, 70);
local Color3_fromRGB_ret5 = Color3.fromRGB(196, 150, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(246, 238, 255);
local Color3_fromRGB_ret7 = Color3.fromRGB(104, 58, 200);
local v1 = {};
local u2 = nil;
local u3 = nil;
local u4 = {};
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = {};
local u9 = {};
local u10 = {};
local u11 = 0;

local function folder() -- Line: 33
    return workspace:FindFirstChild("IgnoreFolder") or workspace.Terrain;
end;

local function part(p12, p13, p14, p15, p16) -- Line: 37
    local Part = Instance.new("Part");
    Part.Name = "VaelFX";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p14;
    Part.Transparency = p15 or 0;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;

    if p16 then
        Part.Shape = p16;
    end;

    Part.Size = p12;
    Part.CFrame = p13;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace.Terrain;

    return Part;
end;

local function attach(p17, p18) -- Line: 59
    -- upvalues: GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p17;
    Attachment.Parent = workspace.Terrain;

    if p18 then
        game.Debris:AddItem(Attachment, GameSpeed.Time(p18) + 0.5);
    end;

    return Attachment;
end;

local function vael() -- Line: 69
    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        if v:GetAttribute("Name") == "Magister Vael" and (v:GetAttribute("Health") or 1) > 0 then
            return v;
        end;
    end;

    return nil;
end;

local function enemyNamed(p19) -- Line: 79
    if type(p19) ~= "string" then
        return nil;
    end;

    local Enemies = workspace:FindFirstChild("Enemies");

    if Enemies then
        Enemies = Enemies:FindFirstChild(p19);
    end;

    return Enemies;
end;

local function chest(p20) -- Line: 87
    -- upvalues: u2 (ref)
    local v21;

    if p20 then
        v21 = p20:FindFirstChild("Torso") or p20:FindFirstChild("UpperTorso");
    else
        v21 = p20;
    end;

    return v21 or u2.rootOf(p20);
end;

local function sigilShape(u22, p23) -- Line: 92
    local u24 = {};

    local function ring(p25, p26, p27) -- Line: 94
        -- upvalues: u24 (copy)
        for i = 0, p26 - 1 do
            local v28 = i / p26 * 3.141592653589793 * 2;
            local v29 = {
                Offset = CFrame.new(math.cos(v28) * p25, math.sin(v28) * p25, 0) * CFrame.Angles(0, 0, v28 + 1.5707963267948966),
                Size = Vector3.new(6.283185307179586 * p25 / p26 * 1.08, p27, 0.05)
            };
            table.insert(u24, v29);
            local _ = i;
        end;
    end;

    ring(u22, 22, u22 * 0.06);
    ring(u22 * 0.7, 16, u22 * 0.035);

    local function line(p30, p31, p32) -- Line: 103
        -- upvalues: u24 (copy), u22 (copy)
        local v33 = math.cos(p30) * p32;
        local v34 = math.sin(p30) * p32;
        local Vector3_new_ret = Vector3.new(v33, v34, 0);
        local v35 = math.cos(p31) * p32;
        local v36 = math.sin(p31) * p32;
        local Vector3_new_ret2 = Vector3.new(v35, v36, 0);
        local v37 = Vector3_new_ret2 - Vector3_new_ret;
        local v38 = {
            Offset = CFrame.new((Vector3_new_ret + Vector3_new_ret2) / 2) * CFrame.Angles(0, 0, (math.atan2(v37.Y, v37.X))),
            Size = Vector3.new(v37.Magnitude, u22 * 0.03, 0.05)
        };
        table.insert(u24, v38);
    end;

    for i = 0, 1 do
        local v39 = 1.5707963267948966 + i * 3.141592653589793 / 3 + 0;
        line(v39, v39 + 2.0943951023931953, u22 * 0.7);
        local v40 = 1.5707963267948966 + i * 3.141592653589793 / 3 + 2.0943951023931953;
        line(v40, v40 + 2.0943951023931953, u22 * 0.7);
        local v41 = 1.5707963267948966 + i * 3.141592653589793 / 3 + 4.1887902047863905;
        line(v41, v41 + 2.0943951023931953, u22 * 0.7);
        local _ = i;
    end;

    for i = 0, (p23 or 8) - 1 do
        local v42 = i / (p23 or 8) * 3.141592653589793 * 2 + 0.39269908169872414;
        local v43 = u22 * 0.85;
        local v44 = {
            Tick = true,
            Offset = CFrame.new(math.cos(v42) * v43, math.sin(v42) * v43, 0) * CFrame.Angles(0, 0, v42),
            Size = Vector3.new(u22 * 0.18, u22 * 0.05, 0.05)
        };
        table.insert(u24, v44);
        local _ = i;
    end;

    return u24;
end;

local function sigil(u45) -- Line: 124
    -- upvalues: sigilShape (copy), part (copy), Color3_fromRGB_ret3 (copy), GameSpeed (copy), u4 (copy)
    local v46 = sigilShape(u45.Radius, u45.Spokes);
    local v47 = {};
    local Frame = u45.Frame;

    if type(Frame) == "function" then
        Frame = Frame();
    end;

    if typeof(Frame) ~= "CFrame" then
        Frame = CFrame.new();
    end;

    for _, v in ipairs(v46) do
        local v48 = {
            Part = part(v.Size, Frame, v.Tick and (u45.Hot or Color3_fromRGB_ret3) or u45.Colour, 1),
            Offset = v.Offset,
            Size = v.Size
        };
        table.insert(v47, v48);
    end;

    local v49;

    if u45.Light == false then
        v49 = nil;
    else
        v49 = Instance.new("PointLight");
        v49.Color = u45.Colour;
        v49.Range = u45.Radius * 4;
        v49.Brightness = 0;
        v49.Shadows = false;
        v49.Parent = v47[1].Part;
    end;

    local os_clock_ret = os.clock();
    local v62 = {
        Alpha = 1,
        Parts = v47,
        Frame = u45.Frame,
        Spin = u45.Spin or 0.8,
        Life = u45.Life,
        Glow = v49,

        Step = function(p50, p51) -- Line: 149, Name: Step
            -- upvalues: os_clock_ret (copy), GameSpeed (ref), u45 (copy)
            local v52 = p51 - os_clock_ret;
            local v53 = p50.Life and GameSpeed.Time(p50.Life);
            local v54 = v52 / GameSpeed.Time(u45.Grow or 0.28);
            local math_clamp_ret = math.clamp(v54, 0, 1);
            local v55 = 1 - (1 - math_clamp_ret) ^ 3;
            local v56;

            if v53 then
                local v57 = (v52 - (v53 - GameSpeed.Time(0.35))) / GameSpeed.Time(0.35);
                v56 = math.clamp(v57, 0, 1);

                if v53 <= v52 then
                    p50:Destroy();

                    return false;
                end;
            else
                v56 = 0;
            end;

            local Frame2 = p50.Frame;

            if type(Frame2) == "function" then
                Frame2 = Frame2();
            end;

            if typeof(Frame2) ~= "CFrame" then
                p50:Destroy();

                return false;
            end;

            local CFrame_Angles_ret = CFrame.Angles(0, 0, v52 * p50.Spin * GameSpeed.Get());
            local v58 = v55 * 0.65 + 0.35;
            local v59 = u45.Pulse and math.sin(v52 * u45.Pulse) * 0.12 or 0;
            local v60 = (u45.Alpha or 0.05) + v59;

            for i, v in ipairs(p50.Parts) do
                local Offset = v.Offset;
                v.Part.CFrame = Frame2 * CFrame_Angles_ret * CFrame.new(Offset.Position * v58) * Offset.Rotation;

                if i % 3 == 0 or math_clamp_ret < 1 then
                    v.Part.Size = v.Size * Vector3.new(v58, 1, 1);
                end;

                v.Part.Transparency = math.clamp(1 - (1 - v60) * v55 * (1 - v56) * p50.Alpha, 0, 1);
            end;

            if p50.Glow then
                p50.Glow.Brightness = (u45.Brightness or 2) * v55 * (1 - v56) * p50.Alpha;
            end;

            return true;
        end,

        Destroy = function(p61) -- Line: 187, Name: Destroy
            for _, v in ipairs(p61.Parts) do
                v.Part:Destroy();
            end;

            table.clear(p61.Parts);
            p61.Glow = nil;
        end
    };
    table.insert(u4, v62);

    return v62;
end;

local function flareCircle() -- Line: 198
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("LivingCircle", true);
    end;

    if Map then
        Map:SetAttribute("Flare", os.clock());
    end;
end;

local function castSigil(p63, p64, p65, p66) -- Line: 206
    -- upvalues: u2 (ref), sigil (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local u67 = u2.rootOf(p63);

    if not u67 then
        return;
    end;

    if p63:GetAttribute("Name") == "Magister Vael" then
        local Map = workspace:FindFirstChild("Map");

        if Map then
            Map = Map:FindFirstChild("LivingCircle", true);
        end;

        if Map then
            Map:SetAttribute("Flare", os.clock());
        end;
    end;

    sigil({
        Spin = 1.4,
        Brightness = 3,

        Frame = function() -- Line: 215, Name: Frame
            -- upvalues: u67 (copy)
            return u67.Parent and u67.CFrame * CFrame.new(0, 1.3, 1.9) or nil;
        end,

        Radius = p66 or 3.2,
        Colour = p64 or Color3_fromRGB_ret,
        Hot = Color3_fromRGB_ret2,
        Life = p65 or 1.6
    });
    local v68 = u2.point(u67.Position + u67.CFrame.LookVector * -1.9 + Vector3.new(0, 1.3, 0), 2);
    u2.fire("RuneShards", v68, {
        Count = 10,
        Spread = 180,
        Colour = p64 or Color3_fromRGB_ret,
        Velocity = { 4, 10 }
    });
end;

local function groundSigil(p69, p70, p71, p72, p73) -- Line: 229
    -- upvalues: u2 (ref), sigil (copy), Color3_fromRGB_ret3 (copy)
    local v74 = u2.groundBelow(p69);

    return sigil({
        Brightness = 1.6,
        Frame = CFrame.new(p69.X, v74 + 0.12, p69.Z) * CFrame.Angles(-1.5707963267948966, 0, 0),
        Radius = p70,
        Colour = p71,
        Hot = Color3_fromRGB_ret3,
        Life = p72,
        Spin = p73 or 0.9
    });
end;

local function bolt(p75, p76, p77, p78) -- Line: 242
    -- upvalues: part (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), RunService (copy)
    local v79 = p76 - p75;
    local v80 = v79:Cross(Vector3.new(0, 1, 0));
    local v81 = v80.Magnitude > 0.01 and v80.Unit or Vector3.new(1, 0, 0);
    local v82 = v81:Cross(v79.Unit);
    local v83 = { p75 };

    for i = 1, 5 do
        local v84 = i / 6;
        local v85 = (1 - math.abs(v84 - 0.5) * 2) * v79.Magnitude * 0.08;
        local v86 = p75 + v79 * v84 + v81 * (math.random() * 2 - 1) * v85 + v82 * (math.random() * 2 - 1) * v85;
        table.insert(v83, v86);
        local _ = i;
    end;

    table.insert(v83, p76);
    local u87 = {};

    for i = 1, #v83 - 1 do
        local v88 = v83[i];
        local v89 = v83[i + 1];
        local Magnitude = (v89 - v88).Magnitude;
        local v90 = part(Vector3.new(p78, p78, Magnitude), CFrame.lookAt((v88 + v89) / 2, v89), p77, 0);
        table.insert(u87, v90);
        local v91 = part(Vector3.new(p78 * 2.6, p78 * 2.6, Magnitude), CFrame.lookAt((v88 + v89) / 2, v89), Color3_fromRGB_ret, 0.6);
        table.insert(u87, v91);
        local _ = i;
    end;

    task.spawn(function() -- Line: 262
        -- upvalues: GameSpeed (ref), u87 (copy), RunService (ref)
        local os_clock_ret = os.clock();
        local v92 = GameSpeed.Time(0.22);

        while os.clock() - os_clock_ret < v92 do
            local v93 = (os.clock() - os_clock_ret) / v92;

            for i, v in ipairs(u87) do
                local v94;

                if i % 2 == 0 then
                    v94 = 0.6 + 0.4 * v93 or v93;
                else
                    v94 = v93;
                end;

                v.Transparency = v94;
            end;

            RunService.RenderStepped:Wait();
        end;

        for _, v in ipairs(u87) do
            v:Destroy();
        end;
    end);
end;

local function flyOrb(u95) -- Line: 278
    -- upvalues: Tells (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), RunService (copy)
    local u96 = Tells.new(workspace:FindFirstChild("IgnoreFolder") or workspace.Terrain, CFrame.new(), 0):Orb({
        Rings = 2,
        Spin = 7,
        Trail = true,
        Pulse = false,
        Size = u95.Size or 1,
        Core = u95.Core or Color3_fromRGB_ret3,
        Glow = u95.Glow or Color3_fromRGB_ret,
        Shards = u95.Shards or 3,
        Shell = u95.Shell or false,
        Light = u95.Light or false
    });
    local os_clock_ret = os.clock();
    local u97 = GameSpeed.Time(u95.Travel or 0.5);
    local From = u95.From;
    task.spawn(function() -- Line: 284
        -- upvalues: u95 (copy), os_clock_ret (copy), u97 (copy), From (copy), u96 (copy), RunService (ref)
        while true do
            local v98 = u95.To();

            if not v98 then
                break;
            end;

            local v99 = (os.clock() - os_clock_ret) / u97;
            local math_clamp_ret = math.clamp(v99, 0, 1);
            local v100 = From:Lerp(v98, u95.Ease == "In" and math_clamp_ret * math_clamp_ret or 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
            local v101 = math.sin(math_clamp_ret * 3.141592653589793) * (u95.Arc or 0);
            local v102 = v100 + Vector3.new(0, v101, 0);
            u96:Place(CFrame.new(v102), os.clock(), 0, u95.Scale or 1);

            if math_clamp_ret >= 1 then
                break;
            end;

            RunService.RenderStepped:Wait();
        end;

        u96:Destroy();

        if u95.Done then
            u95.Done();
        end;
    end);
end;

local function stringBeam(p103, p104, p105) -- Line: 306
    -- upvalues: Color3_fromRGB_ret3 (copy)
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = p103;
    Beam.Attachment1 = p104;
    Beam.Color = ColorSequence.new(Color3_fromRGB_ret3, p105);
    Beam.LightEmission = 1;
    Beam.LightInfluence = 0;
    Beam.Width0 = 0.14;
    Beam.Width1 = 0.1;
    Beam.FaceCamera = true;
    Beam.Segments = 24;
    Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0.1) });
    Beam.Parent = workspace.Terrain;
    local v106 = Beam:Clone();
    v106.Width0 = 0.5;
    v106.Width1 = 0.4;
    v106.Color = ColorSequence.new(p105);
    v106.Transparency = NumberSequence.new(0.78);
    v106.Parent = workspace.Terrain;

    return Beam, v106;
end;

local function fadeBeams(u107, u108) -- Line: 328
    -- upvalues: GameSpeed (copy), RunService (copy)
    task.spawn(function() -- Line: 329
        -- upvalues: GameSpeed (ref), u108 (copy), u107 (copy), RunService (ref)
        local os_clock_ret = os.clock();
        local v109 = GameSpeed.Time(u108 or 0.25);

        while os.clock() - os_clock_ret < v109 do
            local v110 = (os.clock() - os_clock_ret) / v109;

            for _, v in ipairs(u107) do
                if v.Parent then
                    v.Transparency = NumberSequence.new((math.clamp(0.1 + 0.9 * v110, 0, 1)));
                end;
            end;

            RunService.RenderStepped:Wait();
        end;

        for _, v in ipairs(u107) do
            v:Destroy();
        end;
    end);
end;

local function hand(p111, p112) -- Line: 347
    -- upvalues: u2 (ref)
    local v113 = u2.find(p111, p112 and "LeftGripAttachment" or "RightGripAttachment");

    if v113 then
        return v113;
    end;

    local v114;

    if p111 then
        v114 = p111:FindFirstChild(p112 and "Left Arm" or "Right Arm");
    else
        v114 = p111;
    end;

    if not v114 then
        return u2.rootOf(p111);
    end;

    local v115 = p112 and "VaelHandL" or "VaelHandR";
    local v116 = v114:FindFirstChild(v115);

    if not v116 then
        v116 = Instance.new("Attachment");
        v116.Name = v115;
        v116.Position = Vector3.new(0, -1, 0);
        v116.Parent = v114;
    end;

    return v116;
end;

local function showString(p117, p118) -- Line: 367
    -- upvalues: u5 (copy), u2 (ref), hand (copy), stringBeam (copy), Color3_fromRGB_ret2 (copy), part (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy)
    if u5[p117] then
        return;
    end;

    local v119;

    if p117 then
        v119 = p117:FindFirstChild("Torso") or p117:FindFirstChild("UpperTorso");
    else
        v119 = p117;
    end;

    local v120 = v119 or u2.rootOf(p117);
    local v121 = hand(p118, false);

    if not (v120 and (v121 and v121:IsA("Attachment"))) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0.4, 0.4);
    Attachment.Parent = v120;
    local v122, v123 = stringBeam(v121, Attachment, Color3_fromRGB_ret2);
    local v124 = part(Vector3.new(0.45, 0.45, 0.45), v120.CFrame, Color3_fromRGB_ret3, 0.1, Enum.PartType.Ball);
    local v125 = part(Vector3.new(1.1, 1.1, 1.1), v120.CFrame, Color3_fromRGB_ret, 0.6, Enum.PartType.Ball);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Range = 7;
    PointLight.Brightness = 1.2;
    PointLight.Shadows = false;
    PointLight.Parent = v124;
    u5[p117] = {
        Beam = v122,
        Halo = v123,
        Grip = Attachment,
        Knot = v124,
        KnotGlow = v125,
        Body = v120,
        Phase = math.random() * 6
    };
    u2.fire("RuneShards", u2.point(v120.Position, 1.5), {
        Count = 8,
        Spread = 180,
        Colour = Color3_fromRGB_ret2,
        Velocity = { 4, 9 }
    });
end;

local function dropString(p126, p127) -- Line: 393
    -- upvalues: u5 (copy), GameSpeed (copy), RunService (copy)
    local v128 = u5[p126];

    if not v128 then
        return;
    end;

    u5[p126] = nil;
    local u129 = { v128.Beam, v128.Halo };
    local u130 = p127 and 0.12 or 0.3;
    task.spawn(function() -- Line: 329
        -- upvalues: GameSpeed (ref), u130 (copy), u129 (copy), RunService (ref)
        local os_clock_ret = os.clock();
        local v131 = GameSpeed.Time(u130 or 0.25);

        while os.clock() - os_clock_ret < v131 do
            local v132 = (os.clock() - os_clock_ret) / v131;

            for _, v in ipairs(u129) do
                if v.Parent then
                    v.Transparency = NumberSequence.new((math.clamp(0.1 + 0.9 * v132, 0, 1)));
                end;
            end;

            RunService.RenderStepped:Wait();
        end;

        for _, v in ipairs(u129) do
            v:Destroy();
        end;
    end);
    v128.Knot:Destroy();
    v128.KnotGlow:Destroy();
    game.Debris:AddItem(v128.Grip, 0.6);
end;

local function showMark(p133) -- Line: 405
    -- upvalues: u6 (copy), u2 (ref), groundSigil (copy), Color3_fromRGB_ret (copy)
    if u6[p133] then
        return;
    end;

    local v134 = u2.rootOf(p133);

    if not v134 then
        return;
    end;

    local Attribute = p133:GetAttribute("StageHome");
    local v135 = typeof(Attribute) == "CFrame" and Attribute.Position or v134.Position;
    u6[p133] = {
        Sigil = groundSigil(v135, 2.8, Color3_fromRGB_ret, nil, 1.6),
        Started = os.clock(),
        Base = v135
    };
    u2.fire("RuneShards", u2.point(v135 + Vector3.new(0, 0.6, 0), 1.5), {
        Count = 10,
        Spread = 40,
        Colour = Color3_fromRGB_ret,
        Direction = Enum.NormalId.Top,
        Velocity = { 6, 12 }
    });
end;

local function dropMark(p136) -- Line: 420
    -- upvalues: u6 (copy), GameSpeed (copy)
    local v137 = u6[p136];

    if not v137 then
        return;
    end;

    u6[p136] = nil;
    local Sigil = v137.Sigil;
    local v138 = os.clock() - v137.Started;
    local v139 = GameSpeed.Time(1);
    Sigil.Life = v138 / math.max(v139, 0.01) + 0.4;
end;

local function stormSigilFor(u140) -- Line: 429
    -- upvalues: u10 (copy), u2 (ref), sigil (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
    if u10[u140] then
        return;
    end;

    local u141 = u2.rootOf(u140);

    if not u141 then
        return;
    end;

    local function frame() -- Line: 437
        -- upvalues: u141 (copy), u140 (copy)
        if not u141.Parent or u140:GetAttribute("RuneStorm") ~= true then
            return nil;
        end;

        local Attribute = u140:GetAttribute("AimPointStorm");
        local v142 = typeof(Attribute) == "Vector3" and Attribute and Attribute or u141.Position + Vector3.new(0, 7.5, 0);
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v143 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or v142 + Vector3.new(0, 0, 10);
        local Vector3_new_ret = Vector3.new(v143.X, v142.Y, v143.Z);

        if (Vector3_new_ret - v142).Magnitude < 0.1 then
            Vector3_new_ret = v142 + Vector3.new(0, 0, 10);
        end;

        return CFrame.lookAt(v142, Vector3_new_ret) * CFrame.Angles(-0.6108652381980153, 0, 0);
    end;

    local v144 = sigil({
        Radius = 4.6,
        Spin = 0.9,
        Brightness = 4,
        Pulse = 5,
        Alpha = 0.02,
        Frame = frame,
        Colour = Color3_fromRGB_ret,
        Hot = Color3_fromRGB_ret2
    });
    local v146 = sigil({
        Radius = 2.4,
        Spin = -2.2,
        Brightness = 0,
        Light = false,

        Frame = function() -- Line: 452, Name: Frame
            -- upvalues: frame (copy)
            local v145 = frame();

            return v145 and v145 * CFrame.new(0, 0, 0.4) or nil;
        end,

        Colour = Color3_fromRGB_ret2,
        Hot = Color3_fromRGB_ret3
    });
    local Position = u141.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = Position;
    Attachment.Parent = workspace.Terrain;
    u10[u140] = {
        Crackle = 0,
        Outer = v144,
        Inner = v146,
        Anchor = Attachment,
        Emitters = { u2.fire("HexSmoke", Attachment, {
                Rate = 4,
                Scale = 1.6,
                Spread = 180,
                Velocity = { 0.5, 2 }
            }), (u2.fire("DarkWisp", Attachment, {
                Rate = 3,
                Scale = 1.2,
                Spread = 180
            })) },
        Frame = frame
    };
end;

local function dropStorm(p147) -- Line: 462
    -- upvalues: u10 (copy)
    local v148 = u10[p147];

    if not v148 then
        return;
    end;

    u10[p147] = nil;

    for _, v in ipairs(v148.Emitters) do
        if v then
            v.Enabled = false;
        end;
    end;

    game.Debris:AddItem(v148.Anchor, 3);
end;

local function aura(p149) -- Line: 476
    -- upvalues: u9 (copy), u2 (ref), part (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    if u9[p149] then
        return;
    end;

    local v150 = u2.rootOf(p149);

    if not v150 then
        return;
    end;

    local v151 = {};

    for i = 1, 6 do
        local v152 = part(Vector3.new(0.3, 1.1, 0.12), v150.CFrame, i % 2 == 0 and Color3_fromRGB_ret2 or Color3_fromRGB_ret, 0.05);
        table.insert(v151, v152);
        local _ = i;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 14;
    PointLight.Brightness = 0.8;
    PointLight.Shadows = false;
    PointLight.Parent = v150;
    u9[p149] = {
        Root = v150,
        Shards = v151,
        Glow = PointLight,
        Motes = u2.fire("Mote", v150, {
            Rate = 4,
            Colour = Color3_fromRGB_ret2
        }),
        Phase = math.random() * 6
    };
end;

local function dropAura(p153) -- Line: 498
    -- upvalues: u9 (copy)
    local v154 = u9[p153];

    if not v154 then
        return;
    end;

    u9[p153] = nil;

    for _, v in ipairs(v154.Shards) do
        v:Destroy();
    end;

    v154.Glow:Destroy();

    if v154.Motes then
        v154.Motes.Enabled = false;
    end;
end;

local function fxAt(...) -- Line: 513
    local Storage = game.ReplicatedStorage:FindFirstChild("Storage");

    if Storage then
        Storage = Storage:FindFirstChild("FX");
    end;

    for _, v in ipairs({ ... }) do
        if Storage then
            Storage = Storage:FindFirstChild(v);
        end;
    end;

    return Storage;
end;

local function soundOf(p155) -- Line: 522
    -- upvalues: fxAt (copy)
    return fxAt("Under", "Sounds", p155);
end;

local function scaleSeq(p156, p157) -- Line: 526
    local v158 = {};

    for _, v in ipairs(p156.Keypoints) do
        table.insert(v158, NumberSequenceKeypoint.new(v.Time, v.Value * p157, v.Envelope * p157));
    end;

    return NumberSequence.new(v158);
end;

local function witchTone(p159) -- Line: 534
    -- upvalues: Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret7 (copy)
    local _, v160 = p159:ToHSV();

    if v160 < 0.3 then
        return Color3_fromRGB_ret6;
    end;

    if v160 < 0.55 then
        return Color3_fromRGB_ret5:Lerp(Color3_fromRGB_ret6, 0.45);
    end;

    if v160 < 0.7 then
        return Color3_fromRGB_ret5;
    end;

    return Color3_fromRGB_ret7:Lerp(Color3_fromRGB_ret5, 0.4);
end;

local function tint(p161) -- Line: 546
    -- upvalues: witchTone (copy)
    local v162 = {};

    for _, v in ipairs(p161.Keypoints) do
        table.insert(v162, ColorSequenceKeypoint.new(v.Time, witchTone(v.Value)));
    end;

    return ColorSequence.new(v162);
end;

local function witchFlame(p163, p164, p165) -- Line: 554
    -- upvalues: fxAt (copy), tint (copy), scaleSeq (copy)
    local v166 = fxAt("Soul", "Lantern", "Flame");
    local v167 = {};

    for _, v in ipairs(v166 and v166:GetChildren() or {}) do
        if v:IsA("ParticleEmitter") then
            local v168 = v:Clone();
            v168.Color = tint(v168.Color);
            v168.Size = scaleSeq(v168.Size, p164);
            v168.Speed = NumberRange.new(v168.Speed.Min * p164, v168.Speed.Max * p164);
            v168.Rate = v168.Rate * (p165 or 1);
            v168:SetAttribute("BaseRate", v168.Rate);
            v168.Parent = p163;
            table.insert(v167, v168);
        end;
    end;

    return v167;
end;

local function witchfire(p169, p170) -- Line: 572
    -- upvalues: fxAt (copy), GameSpeed (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), scaleSeq (copy)
    local v171 = fxAt("Skills", "HedgeWitchfire", "Cast", "Gather", "Flame");

    if not (v171 and (p169 and p169.Parent)) then
        return nil;
    end;

    local v172 = p170 or {};
    local u173 = v171:Clone();
    local v174 = GameSpeed.Time(1);
    local v175 = 1 / math.max(v174, 0.01);
    u173.Color = ColorSequence.new(Color3_fromRGB_ret6, Color3_fromRGB_ret5);
    u173.LightEmission = 0.9;
    u173.Lifetime = NumberRange.new(GameSpeed.Time(u173.Lifetime.Min), GameSpeed.Time(u173.Lifetime.Max));
    u173.Speed = NumberRange.new(u173.Speed.Min * v175, u173.Speed.Max * v175);
    u173.Acceleration = u173.Acceleration * v175 * v175;

    if v172.Scale then
        u173.Size = scaleSeq(u173.Size, v172.Scale);
    end;

    if v172.Spread then
        u173.SpreadAngle = Vector2.new(v172.Spread, v172.Spread);
    end;

    u173:SetAttribute("SpeedScaled", true);
    u173.Parent = p169;
    local Max = u173.Lifetime.Max;

    if not v172.Rate then
        u173.Enabled = false;
        u173:Emit(v172.Count or 6);
        game.Debris:AddItem(u173, Max + 0.5);

        return u173;
    end;

    u173.Rate = v172.Rate * v175;
    u173.Enabled = true;
    GameSpeed.Delay(v172.For or 0.5, function() -- Line: 597
        -- upvalues: u173 (copy)
        u173.Enabled = false;
    end);
    game.Debris:AddItem(u173, GameSpeed.Time(v172.For or 0.5) + Max + 0.5);

    return u173;
end;

local function lanternPart(p176) -- Line: 609
    -- upvalues: u2 (ref)
    return u2.find(p176, "ChainPoint") or (u2.find(p176, "LeftGripAttachment") or u2.find(p176, "Left Arm"));
end;

local function lanternSource(p177) -- Line: 613
    -- upvalues: u8 (copy), u2 (ref)
    local v178 = u8[p177];

    if v178 and v178.At.Parent then
        return v178.At;
    end;

    local v179;

    if p177 then
        v179 = p177:FindFirstChild("Lantern_Flame") or p177:FindFirstChild("Lantern_Glass");
    else
        v179 = p177;
    end;

    return v179 or u2.find(p177, "ChainPoint") or (u2.find(p177, "LeftGripAttachment") or u2.find(p177, "Left Arm"));
end;

local function showRig(p180) -- Line: 622
    -- upvalues: u8 (copy), u2 (ref), witchFlame (copy), Color3_fromRGB_ret5 (copy), fxAt (copy)
    if u8[p180] then
        return;
    end;

    local v181 = p180:FindFirstChild("Lantern_Flame") or p180:FindFirstChild("Lantern_Glass");
    local v182;

    if v181 then
        v182 = v181;
    else
        v182 = u2.find(p180, "ChainPoint") or (u2.find(p180, "LeftGripAttachment") or u2.find(p180, "Left Arm"));

        if v182 and v182:IsA("Attachment") then
            v182 = v182.Parent or v182;
        end;
    end;

    if not v182 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "WitchFlame";
    Attachment.Parent = v182;
    local v183 = {
        Unit = p180,
        At = Attachment,
        Phase = math.random() * 6,
        Main = {},
        Emitters = {},
        Lights = {},
        Flames = {}
    };

    for _, v in ipairs((witchFlame(Attachment, v181 and 1 or 0.8, 1))) do
        table.insert(v183.Main, v);
        table.insert(v183.Emitters, v);
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Name = "WitchGlow";
    PointLight.Color = Color3_fromRGB_ret5;
    PointLight.Range = 11;
    PointLight.Brightness = 1.4;
    PointLight.Shadows = false;
    PointLight.Parent = p180:FindFirstChild("Lantern_Glass") or v182;
    table.insert(v183.Lights, {
        Base = 1.4,
        Light = PointLight
    });

    if v181 and v181.Name == "Lantern_Flame" then
        table.insert(v183.Flames, v181);
    end;

    for _, v in ipairs({ "RightArm_Flame", "LeftArm_Flame" }) do
        local v184 = p180:FindFirstChild(v);

        if v184 then
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Name = "WitchFlame";
            Attachment2.Position = Vector3.new(0, v184.Size.Y * 0.15, 0);
            Attachment2.Parent = v184;

            for _, v2 in ipairs((witchFlame(Attachment2, 0.42, 0.8))) do
                table.insert(v183.Emitters, v2);
            end;

            local PointLight2 = Instance.new("PointLight");
            PointLight2.Name = "WitchGlow";
            PointLight2.Color = Color3_fromRGB_ret5;
            PointLight2.Range = 4.5;
            PointLight2.Brightness = 0.7;
            PointLight2.Shadows = false;
            PointLight2.Parent = v184;
            table.insert(v183.Lights, {
                Base = 0.7,
                Light = PointLight2
            });
            table.insert(v183.Flames, v184);
        end;
    end;

    local v185 = fxAt("Under", "Sounds", "LanternBurn");

    if v185 then
        local v186 = v185:Clone();
        v186.Looped = true;
        v186.Parent = p180:FindFirstChild("Lantern") or v182;
        v186:Play();
        v183.Burn = v186;
    end;

    u8[p180] = v183;
end;

local function flareRig(p187, p188, p189, p190, p191) -- Line: 686
    -- upvalues: u8 (copy), GameSpeed (copy)
    local v192 = u8[p187];

    if v192 then
        v192.Flare = {
            Start = os.clock(),
            Peak = p188,
            Rise = GameSpeed.Time(p189),
            Hold = GameSpeed.Time(p190),
            Fall = GameSpeed.Time(p191)
        };
    end;
end;

local function dropRig(p193, p194) -- Line: 693
    -- upvalues: u8 (copy), TweenService (copy), GameSpeed (copy), u2 (ref), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret5 (copy)
    local v195 = u8[p193];

    if not v195 then
        return;
    end;

    u8[p193] = nil;

    for _, v in ipairs(v195.Emitters) do
        if v.Parent then
            v.Enabled = false;
            game.Debris:AddItem(v, 1.5);
        end;
    end;

    for _, v in ipairs(v195.Lights) do
        local Light = v.Light;

        if Light.Parent then
            TweenService:Create(Light, GameSpeed.TweenInfo(p194 and 0.25 or 0.5), {
                Brightness = 0
            }):Play();
            game.Debris:AddItem(Light, GameSpeed.Time(0.6) + 0.1);
        end;
    end;

    if v195.Burn then
        TweenService:Create(v195.Burn, TweenInfo.new(0.4), {
            Volume = 0
        }):Play();
        game.Debris:AddItem(v195.Burn, 0.5);
    end;

    if p194 then
        for _, v in ipairs(v195.Flames) do
            if v.Parent then
                TweenService:Create(v, GameSpeed.TweenInfo(0.2), {
                    Transparency = 1
                }):Play();
            end;
        end;

        if v195.At.Parent then
            local v196 = u2.point(v195.At.WorldPosition, 3);
            u2.fire("HexSmoke", v196, {
                Scale = 0.7,
                Count = 4,
                Colour = Color3_fromRGB_ret7
            });
            u2.fire("RuneShards", v196, {
                Count = 10,
                Spread = 35,
                Colour = Color3_fromRGB_ret5,
                Direction = Enum.NormalId.Top,
                Velocity = { 3, 7 }
            });
            u2.light(v196, Color3_fromRGB_ret5, 2.4, 10, 0.4);
        end;
    end;
end;

local function showLink(p197) -- Line: 731
    -- upvalues: u7 (copy), u2 (ref), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret2 (copy), stringBeam (copy)
    if u7[p197] then
        return;
    end;

    local Attribute = p197:GetAttribute("LanternOf");
    local v198;

    if type(Attribute) == "string" then
        v198 = workspace:FindFirstChild("Enemies");

        if v198 then
            v198 = v198:FindFirstChild(Attribute);
        end;
    else
        v198 = nil;
    end;

    local Attribute2 = p197:GetAttribute("LanternLink");

    if v198 then
        v198 = u2.rootOf(v198);
    end;

    if v198 then
        if Attribute2 then
            Attribute2 = v198:FindFirstChild("LanternFrom" .. Attribute2);
        end;
    else
        Attribute2 = v198;
    end;

    local v199 = u2.find(p197, "ChainPoint") or (u2.find(p197, "LeftGripAttachment") or u2.find(p197, "Left Arm"));

    if not (Attribute2 and v199) then
        return;
    end;

    local v200;

    if v199:IsA("Attachment") then
        v200 = v199;
    else
        v200 = Instance.new("Attachment");
        v200.Position = Vector3.new(0, -1, 0);
        v200.Parent = v199;
    end;

    local v201 = u2.kit("ChainBeam");

    if v201 then
        v201 = v201:Clone();
    end;

    if v201 then
        v201.Attachment0 = v200;
        v201.Attachment1 = Attribute2;
        v201.Color = ColorSequence.new(Color3_fromRGB_ret5, Color3_fromRGB_ret2);
        v201.Width0 = 0.55;
        v201.Width1 = 0.45;
        v201.Parent = workspace.Terrain;
    end;

    local v202, v203 = stringBeam(v200, Attribute2, Color3_fromRGB_ret5);
    u7[p197] = {
        From = v200,
        To = Attribute2,
        Chain = v201,
        Thread = v202,
        ThreadHalo = v203,
        Phase = math.random() * 6
    };
end;

local function dropLink(p204, p205) -- Line: 763
    -- upvalues: u7 (copy), GameSpeed (copy), RunService (copy), u2 (ref), Color3_fromRGB_ret5 (copy)
    local v206 = u7[p204];

    if not v206 then
        return;
    end;

    u7[p204] = nil;
    local u207 = { v206.Thread, v206.ThreadHalo };

    if v206.Chain then
        table.insert(u207, v206.Chain);
    end;

    local u208 = p205 and 0.12 or 0.4;
    task.spawn(function() -- Line: 329
        -- upvalues: GameSpeed (ref), u208 (copy), u207 (copy), RunService (ref)
        local os_clock_ret = os.clock();
        local v209 = GameSpeed.Time(u208 or 0.25);

        while os.clock() - os_clock_ret < v209 do
            local v210 = (os.clock() - os_clock_ret) / v209;

            for _, v in ipairs(u207) do
                if v.Parent then
                    v.Transparency = NumberSequence.new((math.clamp(0.1 + 0.9 * v210, 0, 1)));
                end;
            end;

            RunService.RenderStepped:Wait();
        end;

        for _, v in ipairs(u207) do
            v:Destroy();
        end;
    end);

    if p205 and v206.From.Parent then
        local v211 = u2.point(v206.From.WorldPosition, 2);
        u2.fire("HexBurst", v211, {
            Scale = 1.1,
            Colour = Color3_fromRGB_ret5
        });
        u2.fire("RuneShards", v211, {
            Count = 18,
            Spread = 180,
            Colour = Color3_fromRGB_ret5,
            Velocity = { 10, 22 }
        });
        u2.light(v211, Color3_fromRGB_ret5, 3.5, 22, 0.6);
    end;
end;

local function poll() -- Line: 782
    -- upvalues: showString (copy), u5 (copy), dropString (copy), showMark (copy), u6 (copy), GameSpeed (copy), aura (copy), stormSigilFor (copy), showRig (copy), showLink (copy), u9 (copy), dropAura (copy), u7 (copy), dropLink (copy), u8 (copy), dropRig (copy), u10 (copy)
    local Players = workspace:FindFirstChild("Players");
    local v212 = {};

    for _, v in ipairs(Players and Players:GetChildren() or {}) do
        if v:IsA("Model") then
            v212[v] = true;
            local Attribute = v:GetAttribute("Strung");
            local v213;

            if type(Attribute) == "string" then
                v213 = workspace:FindFirstChild("Enemies");

                if v213 then
                    v213 = v213:FindFirstChild(Attribute);
                end;
            else
                v213 = nil;
            end;

            if v213 then
                showString(v, v213);
            elseif u5[v] then
                dropString(v, false);
            end;

            if v:GetAttribute("RuneMarked") == true then
                showMark(v);
            elseif u6[v] then
                local v214 = u6[v];

                if v214 then
                    u6[v] = nil;
                    local Sigil = v214.Sigil;
                    local v215 = os.clock() - v214.Started;
                    local v216 = GameSpeed.Time(1);
                    Sigil.Life = v215 / math.max(v216, 0.01) + 0.4;
                end;
            end;
        end;
    end;

    for i in pairs(u5) do
        if not v212[i] then
            dropString(i, false);
        end;
    end;

    for i in pairs(u6) do
        if not v212[i] then
            local v217 = u6[i];

            if v217 then
                u6[i] = nil;
                local Sigil = v217.Sigil;
                local v218 = os.clock() - v217.Started;
                local v219 = GameSpeed.Time(1);
                Sigil.Life = v218 / math.max(v219, 0.01) + 0.4;
            end;
        end;
    end;

    local Enemies = workspace:FindFirstChild("Enemies");
    local v220 = {};
    local v221 = {};

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        if v:IsA("Model") then
            local Attribute = v:GetAttribute("Name");
            local v222 = (v:GetAttribute("Health") or 1) > 0;

            if Attribute == "Magister Vael" and v222 then
                v221[v] = true;
                aura(v);

                if v:GetAttribute("RuneStorm") == true then
                    stormSigilFor(v);
                end;
            elseif Attribute == "Lanternbound" then
                v220[v] = true;

                if v222 then
                    v221[v] = true;
                    showRig(v);

                    if v:GetAttribute("LanternOf") then
                        showLink(v);
                    end;
                end;
            end;
        end;
    end;

    for i in pairs(u9) do
        if not v221[i] then
            dropAura(i);
        end;
    end;

    for i in pairs(u7) do
        if not v221[i] then
            dropLink(i, true);
        end;
    end;

    for i in pairs(u8) do
        if not v220[i] then
            dropRig(i, false);
        end;
    end;

    for i, _ in pairs(u10) do
        if not v221[i] or i:GetAttribute("RuneStorm") ~= true then
            local v223 = u10[i];

            if v223 then
                u10[i] = nil;

                for _, v in ipairs(v223.Emitters) do
                    if v then
                        v.Enabled = false;
                    end;
                end;

                game.Debris:AddItem(v223.Anchor, 3);
            end;
        end;
    end;
end;

local function step() -- Line: 858
    -- upvalues: u11 (ref), poll (copy), u4 (copy), GameSpeed (copy), u9 (copy), u5 (copy), u6 (copy), u7 (copy), u8 (copy), u10 (copy), bolt (copy), Color3_fromRGB_ret2 (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - u11 > 0.2 then
        u11 = os_clock_ret;
        poll();
    end;

    for i = #u4, 1, -1 do
        local v224 = u4[i];
        local success, result = pcall(v224.Step, v224, os_clock_ret);
        local v225;

        if success and result then
            v225 = i;
        else
            if not success then
                pcall(v224.Destroy, v224);
            end;

            table.remove(u4, i);
            v225 = i;
        end;
    end;

    local v226 = GameSpeed.Get();

    for _, v in pairs(u9) do
        local Root = v.Root;

        if Root.Parent then
            local v227 = os_clock_ret * v226 + v.Phase;
            local v228 = v;

            for i, v2 in ipairs(v.Shards) do
                local v229 = v227 * 0.9 + i / #v228.Shards * 3.141592653589793 * 2;
                local v230 = math.sin(v227 * 1.7 + i) * 0.5;
                v2.CFrame = Root.CFrame * CFrame.new(math.cos(v229) * 3.1, v230 + 0.8, math.sin(v229) * 3.1) * CFrame.Angles(0, -v229, math.sin(v227 + i) * 0.4);
            end;

            local v231 = v227 * 1.2 % 1;
            local math_exp_ret = math.exp(-v231 * 9);
            local v232 = -math.max(v231 - 0.18, 0) * 11;
            local v233 = math.exp(v232) * 0.6;
            v228.Glow.Brightness = 0.6 + 1.6 * (math_exp_ret + v233 * (v231 > 0.18 and 1 or 0));
        end;
    end;

    for _, v in pairs(u5) do
        if v.Body.Parent then
            local v234 = os_clock_ret * v226 + v.Phase;
            v.Beam.CurveSize0 = math.sin(v234 * 2.3) * 1.6;
            v.Beam.CurveSize1 = math.cos(v234 * 1.9) * 1.2;
            v.Halo.CurveSize0 = v.Beam.CurveSize0;
            v.Halo.CurveSize1 = v.Beam.CurveSize1;
            local WorldCFrame = v.Grip.WorldCFrame;
            v.Knot.CFrame = WorldCFrame;
            v.KnotGlow.CFrame = WorldCFrame;
            v.KnotGlow.Size = Vector3.new(1, 1, 1) * (math.sin(v234 * 6) * 0.2 + 1);
        end;
    end;

    for _, v in pairs(u6) do
        local v235 = math.sin(os_clock_ret * 7) * 0.5 + 0.5;
        v.Sigil.Alpha = v235 * 0.25 + 0.75;
    end;

    for _, v in pairs(u7) do
        if v.From.Parent and v.Thread then
            v.Thread.CurveSize0 = math.sin((os_clock_ret * v226 + v.Phase) * 1.4) * 1.2;

            if v.ThreadHalo then
                v.ThreadHalo.CurveSize0 = v.Thread.CurveSize0;
            end;
        end;
    end;

    for _, v in pairs(u8) do
        if v.At.Parent then
            local v236 = os_clock_ret * v226 + v.Phase;
            local v237 = math.sin(v236 * 11) * 0.09 + 1 + math.sin(v236 * 6.7 + 1.3) * 0.07 + math.sin(v236 * 23.1) * 0.03;
            local Flare = v.Flare;
            local v238;

            if Flare then
                local v239 = os_clock_ret - Flare.Start;
                local v240 = 0;

                if v239 < Flare.Rise then
                    v240 = v239 / math.max(Flare.Rise, 0.001);
                elseif v239 < Flare.Rise + Flare.Hold then
                    v240 = 1;
                elseif v239 < Flare.Rise + Flare.Hold + Flare.Fall then
                    v240 = 1 - (v239 - Flare.Rise - Flare.Hold) / math.max(Flare.Fall, 0.001);
                else
                    v.Flare = nil;
                end;

                v238 = 1 + (Flare.Peak - 1) * v240;
            else
                v238 = 1;
            end;

            for i, v2 in ipairs(v.Lights) do
                v2.Light.Brightness = v2.Base * v237 * (i == 1 and v238 and v238 or 1);
            end;

            for _, v2 in ipairs(v.Main) do
                v2.Rate = (v2:GetAttribute("BaseRate") or 5) * math.max(v238, 0.05);
            end;
        end;
    end;

    for _, v in pairs(u10) do
        local v241 = v.Frame();

        if v241 then
            v.Anchor.WorldPosition = v241.Position;

            if v.Crackle < os_clock_ret then
                v.Crackle = os_clock_ret + 0.25 + math.random() * 0.45;
                local v242 = math.random() * 3.141592653589793 * 2;
                local v243 = v242 + (math.random() * 0.8 + 0.4) * (math.random() < 0.5 and -1 or 1);
                local v244 = v241 * CFrame.new(math.cos(v242) * 4.6, math.sin(v242) * 4.6, 0);
                local v245 = v241 * CFrame.new(math.cos(v243) * 2.4, math.sin(v243) * 2.4, 0);
                bolt(v244.Position, v245.Position, Color3_fromRGB_ret2, 0.08);
            end;
        end;
    end;
end;

local u316 = {
    StringBind = function(p246, p247) -- Line: 961
        -- upvalues: GameSpeed (copy), u2 (ref), hand (copy), flyOrb (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
        local Magister = p247.Magister;

        if not Magister then
            return;
        end;

        for i, v in ipairs(p247.Heroes or {}) do
            GameSpeed.Delay(0.05 * i, function() -- Line: 967
                -- upvalues: v (copy), u2 (ref), hand (ref), Magister (copy), flyOrb (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref)
                local v248 = v;
                local v249;

                if v248 then
                    v249 = v248:FindFirstChild("Torso") or v248:FindFirstChild("UpperTorso");
                else
                    v249 = v248;
                end;

                local u250 = v249 or u2.rootOf(v248);
                local v251 = hand(Magister, false);

                if u250 and v251 then
                    flyOrb({
                        Travel = 0.22,
                        Size = 0.6,
                        Shards = 2,
                        Arc = 1.2,
                        Ease = "In",
                        From = u2.posOf(v251),

                        To = function() -- Line: 971, Name: To
                            -- upvalues: u250 (copy)
                            return u250.Parent and u250.Position or nil;
                        end,

                        Core = Color3_fromRGB_ret3,
                        Glow = Color3_fromRGB_ret2,

                        Done = function() -- Line: 973, Name: Done
                            -- upvalues: u2 (ref), u250 (copy), Color3_fromRGB_ret2 (ref)
                            local v252 = u2.point(u2.towardCamera(u250.Position, 0.6), 1.5);
                            u2.fire("GazeFlare", v252, {
                                Scale = 0.6,
                                Colour = Color3_fromRGB_ret2
                            });
                            u2.light(v252, Color3_fromRGB_ret2, 2.4, 12, 0.4);
                        end
                    });
                end;
            end);
        end;
    end,

    StringCut = function(p253, p254) -- Line: 983
        -- upvalues: u5 (copy), dropString (copy), u2 (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
        local Hero = p254.Hero;
        local v255;

        if Hero then
            v255 = u5[Hero];
        else
            v255 = Hero;
        end;

        local v256 = v255 and (v255.Beam.Attachment0 and v255.Beam.Attachment0.Parent) and v255.Beam.Attachment0.WorldPosition:Lerp(v255.Grip.WorldPosition, 0.5);
        dropString(Hero, true);

        if v256 then
            local v257 = u2.point(v256, 1.5);
            u2.cue(p253, "VaelStringCut", v257, 0.02);
            u2.fire("RuneShards", v257, {
                Count = 16,
                Spread = 180,
                Colour = Color3_fromRGB_ret2,
                Velocity = { 8, 18 }
            });
            u2.fire("GazeFlare", v257, {
                Scale = 0.9,
                Colour = Color3_fromRGB_ret3
            });
            u2.light(v257, Color3_fromRGB_ret2, 3, 16, 0.4);
        end;
    end,

    StringFade = function(p258, p259) -- Line: 997
        -- upvalues: dropString (copy)
        if p259.Hero then
            dropString(p259.Hero, false);
        end;
    end,

    StringJerk = function(p260, p261) -- Line: 1003
        -- upvalues: u2 (ref), dropString (copy), bolt (copy), Color3_fromRGB_ret2 (copy), GameSpeed (copy), Color3_fromRGB_ret3 (copy)
        local Hero = p261.Hero;
        local Victim = p261.Victim;
        local v262;

        if Hero then
            v262 = Hero:FindFirstChild("Torso") or Hero:FindFirstChild("UpperTorso");
        else
            v262 = Hero;
        end;

        local u263 = v262 or u2.rootOf(Hero);
        local v264;

        if Victim then
            v264 = Victim:FindFirstChild("Torso") or Victim:FindFirstChild("UpperTorso");
        else
            v264 = Victim;
        end;

        local u265 = v264 or u2.rootOf(Victim);
        dropString(Hero, true);

        if not (u263 and u265) then
            return;
        end;

        u2.cue(p260, "VaelStringJerk", u263, 0.08);

        if u263 ~= u265 then
            bolt(u263.Position, u265.Position, Color3_fromRGB_ret2, 0.12);
            GameSpeed.Delay(0.08, function() -- Line: 1014
                -- upvalues: bolt (ref), u263 (copy), u265 (copy), Color3_fromRGB_ret3 (ref)
                bolt(u263.Position, u265.Position, Color3_fromRGB_ret3, 0.06);
            end);
        end;

        local v266 = u2.point(u2.towardCamera(u265.Position, 0.7), 1.5);
        u2.fire("HexBurst", v266, {
            Scale = 0.8,
            Colour = Color3_fromRGB_ret2
        });
        u2.fire("RuneShards", v266, {
            Count = 12,
            Colour = Color3_fromRGB_ret2
        });
        u2.light(v266, Color3_fromRGB_ret2, 3, 16, 0.4);
        u2.shake(p260, 0.35, 0.2);
    end,

    StormMark = function(p267, p268) -- Line: 1025
        -- upvalues: u2 (ref), Color3_fromRGB_ret (copy)
        local v269 = u2.rootOf(p268.Magister);

        if v269 then
            u2.cue(p267, "VaelRuneMark", v269, 0);
            local v270 = u2.point(v269.Position + Vector3.new(0, 7.5, 0), 2);
            u2.fire("HexSmoke", v270, {
                Scale = 2,
                Count = 6
            });
            u2.light(v270, Color3_fromRGB_ret, 3.5, 26, 0.8);
        end;

        for _, v in ipairs(p268.Heroes or {}) do
            local v271 = u2.feetOf(v);

            if v271 then
                u2.runeRing(v271, 6, 0.8, Color3_fromRGB_ret);
            end;
        end;

        u2.shake(p267, 0.25, 0.3);
    end,

    StormBreak = function(p272, p273) -- Line: 1043
        -- upvalues: u2 (ref), Color3_fromRGB_ret3 (copy)
        local Magister = p273.Magister;
        local v274;

        if Magister then
            v274 = Magister:GetAttribute("AimPointStorm");
        else
            v274 = Magister;
        end;

        local v275 = u2.rootOf(Magister);

        if typeof(v274) == "Vector3" and v274 then
            v275 = v274;
        elseif v275 then
            v275 = v275.Position + Vector3.new(0, 7.5, 0);
        end;

        if not v275 then
            return;
        end;

        local v276 = u2.point(v275, 2);
        u2.cue(p272, "VaelDisrupt", v276, 0);
        u2.fire("HexBurst", v276, {
            Scale = 2.4
        });
        u2.fire("RuneShards", v276, {
            Count = 30,
            Spread = 180,
            Velocity = { 14, 30 }
        });
        u2.fire("GazeFlare", v276, {
            Scale = 2
        });
        u2.light(v276, Color3_fromRGB_ret3, 4, 30, 0.6);
        u2.shake(p272, 0.6, 0.3);
    end,

    StormFall = function(u277, u278) -- Line: 1060
        -- upvalues: u2 (ref), Color3_fromRGB_ret (copy), GameSpeed (copy), bolt (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
        local v279 = u2.rootOf(u278.Magister);
        local u280 = u278.Bolts or 3;

        if v279 then
            local v281 = u2.point(v279.Position + Vector3.new(0, 8, 0), 3);
            u2.fire("HexSmoke", v281, {
                Scale = 2.6,
                Count = 8
            });
            u2.light(v281, Color3_fromRGB_ret, 4, 34, 1.4, 0.4);
        end;

        u277:UnderVignette(0.55, 0.5, 1.6, 0.6);

        if v279 then
            u2.cue(u277, "VaelStormCharge", v279, 1.1);
        end;

        for i = 1, u280 do
            u2.cue(u277, "VaelStormBolt", u2.rootOf(u278.Heroes and u278.Heroes[1]) or v279, (i - 1) * 0.32 + 1.1);
            GameSpeed.Delay((i - 1) * 0.32 + 1.1 - 0.04, function() -- Line: 1076
                -- upvalues: u278 (copy), u2 (ref), bolt (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref), i (copy), u280 (copy), Color3_fromRGB_ret (ref), u277 (copy)
                for _, v in ipairs(u278.Heroes or {}) do
                    local v282 = u2.feetOf(v);

                    if v282 then
                        local math_random_ret = math.random(-3, 3);
                        bolt(v282 + Vector3.new(math_random_ret, 26, math.random(-3, 3)), v282 + Vector3.new(0, 0.2, 0), Color3_fromRGB_ret3, 0.22);
                        local v283 = u2.point(v282 + Vector3.new(0, 1, 0), 2);
                        u2.fire("HexBurst", v283, {
                            Scale = 1.1
                        });
                        u2.fire("RuneShards", v283, {
                            Count = 10,
                            Spread = 60,
                            Direction = Enum.NormalId.Top,
                            Velocity = { 10, 20 }
                        });
                        u2.light(v283, Color3_fromRGB_ret2, 4, 20, 0.25);
                        u2.runeRing(v282, 5, 0.5, i == u280 and Color3_fromRGB_ret3 or Color3_fromRGB_ret);
                    end;
                end;

                u2.shake(u277, i == u280 and 0.7 or 0.35, 0.2);
            end);
            local _ = i;
        end;
    end,

    Siphon = function(p284, p285) -- Line: 1094
        -- upvalues: u2 (ref), GameSpeed (copy), flyOrb (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), sigil (copy), Color3_fromRGB_ret3 (copy)
        local Magister = p285.Magister;
        local v286;

        if Magister then
            v286 = Magister:FindFirstChild("Torso") or Magister:FindFirstChild("UpperTorso");
        else
            v286 = Magister;
        end;

        local u287 = v286 or u2.rootOf(Magister);

        if not u287 then
            return;
        end;

        for i, v in ipairs(p285.Torn or {}) do
            local Hero = v.Hero;
            local v288;

            if Hero then
                v288 = Hero:FindFirstChild("Torso") or Hero:FindFirstChild("UpperTorso");
            else
                v288 = Hero;
            end;

            local v289 = v288 or u2.rootOf(Hero);

            if v289 then
                local Position = v289.Position;
                u2.fire("DarkWisp", u2.point(Position, 2), {
                    Scale = 0.8
                });
                GameSpeed.Delay(0.06 * i, function() -- Line: 1105
                    -- upvalues: flyOrb (ref), Position (copy), u287 (copy), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret (ref), u2 (ref)
                    flyOrb({
                        Travel = 0.55,
                        Size = 1,
                        Shards = 3,
                        Arc = 4,
                        From = Position,

                        To = function() -- Line: 1106, Name: To
                            -- upvalues: u287 (ref)
                            return u287.Parent and u287.Position or nil;
                        end,

                        Core = Color3_fromRGB_ret4,
                        Glow = Color3_fromRGB_ret,

                        Done = function() -- Line: 1108, Name: Done
                            -- upvalues: u2 (ref), u287 (ref), Color3_fromRGB_ret4 (ref)
                            local v290 = u2.point(u2.towardCamera(u287.Position, 0.6), 1.5);
                            u2.fire("HexBurst", v290, {
                                Scale = 0.9,
                                Colour = Color3_fromRGB_ret4
                            });
                            u2.light(v290, Color3_fromRGB_ret4, 2.6, 14, 0.4);
                        end
                    });
                end);
            end;
        end;

        GameSpeed.Delay(0.65, function() -- Line: 1116
            -- upvalues: u2 (ref), Magister (copy), Color3_fromRGB_ret4 (ref), sigil (ref), Color3_fromRGB_ret3 (ref)
            local u291 = u2.rootOf(Magister);

            if u291 then
                local runeRing = u2.runeRing;
                local X = u291.Position.X;
                local v292 = u2.groundBelow(u291.Position);
                runeRing(Vector3.new(X, v292, u291.Position.Z), 9, 1.2, Color3_fromRGB_ret4);
                sigil({
                    Radius = 3.4,
                    Life = 1.4,
                    Spin = -2,
                    Brightness = 2.4,

                    Frame = function() -- Line: 1120, Name: Frame
                        -- upvalues: u291 (copy)
                        return u291.Parent and u291.CFrame * CFrame.new(0, 0.5, 0) * CFrame.Angles(-1.5707963267948966, 0, 0) or nil;
                    end,

                    Colour = Color3_fromRGB_ret4,
                    Hot = Color3_fromRGB_ret3
                });
            end;
        end);
    end,

    LanternCall = function(p293, p294) -- Line: 1127
        -- upvalues: u2 (ref), castSigil (copy), Color3_fromRGB_ret5 (copy), groundSigil (copy), Color3_fromRGB_ret7 (copy), witchfire (copy)
        local Magister = p294.Magister;
        local v295 = u2.rootOf(Magister);

        if v295 then
            u2.cue(p293, "LanternRise", v295, 1.54);
            castSigil(Magister, Color3_fromRGB_ret5, 2, 3.8);
            u2.light(u2.point(v295.Position, 2), Color3_fromRGB_ret5, 3.5, 30, 1.2, 0.3);
        end;

        for _, v in ipairs(p294.Spots or {}) do
            groundSigil(v, 3.4, Color3_fromRGB_ret5, 2.4, 1.2);
            u2.fire("HexSmoke", u2.point(v + Vector3.new(0, 1, 0), 3), {
                Scale = 1.6,
                Count = 5,
                Colour = Color3_fromRGB_ret7
            });
            witchfire(u2.point(v + Vector3.new(0, 0.4, 0), 3), {
                Rate = 22,
                For = 1.2,
                Scale = 1.6,
                Spread = 25
            });
        end;

        u2.shake(p293, 0.4, 0.5);
    end,

    LanternRise = function(p296, p297) -- Line: 1143
        -- upvalues: u2 (ref), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret5 (copy), witchfire (copy), showRig (copy), flareRig (copy)
        local Unit = p297.Unit;
        local v298 = u2.feetOf(Unit);

        if not v298 then
            return;
        end;

        local v299 = u2.point(v298 + Vector3.new(0, 1.5, 0), 3);
        u2.cue(p296, "VaelDisrupt", v299, 0);
        u2.fire("HexSmoke", v299, {
            Scale = 1.8,
            Count = 6,
            Colour = Color3_fromRGB_ret7
        });
        u2.fire("RuneShards", v299, {
            Count = 16,
            Spread = 50,
            Colour = Color3_fromRGB_ret5,
            Direction = Enum.NormalId.Top,
            Velocity = { 8, 18 }
        });
        witchfire(u2.point(v298 + Vector3.new(0, 0.3, 0), 2), {
            Count = 14,
            Scale = 2.2,
            Spread = 30
        });
        u2.runeRing(v298, 7, 1, Color3_fromRGB_ret5);
        u2.light(v299, Color3_fromRGB_ret5, 3.5, 20, 0.8);

        if Unit then
            showRig(Unit);
            flareRig(Unit, 3, 0.05, 0.2, 0.8);
        end;
    end,

    LanternSnuff = function(p300, p301) -- Line: 1162
        -- upvalues: u2 (ref), dropLink (copy), dropRig (copy)
        local Unit = p301.Unit;

        if Unit then
            u2.cue(p300, "LanternSnuff", u2.rootOf(Unit) or Unit:FindFirstChildWhichIsA("BasePart"), 0.23);
            dropLink(Unit, true);
            dropRig(Unit, true);
        end;

        u2.shake(p300, 0.3, 0.2);
    end,

    LanternGutter = function(p302, p303) -- Line: 1172
        -- upvalues: u2 (ref), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret2 (copy)
        local v304 = u2.rootOf(p303.Magister);

        if not v304 then
            return;
        end;

        local v305 = u2.point(v304.Position, 2.5);
        u2.cue(p302, "LanternGutter", v305, 0.1);
        u2.fire("HexBurst", v305, {
            Scale = 2.6,
            Colour = Color3_fromRGB_ret5
        });
        u2.fire("HexSmoke", v305, {
            Scale = 2.4,
            Count = 8,
            Colour = Color3_fromRGB_ret7
        });
        u2.fire("RuneShards", v305, {
            Count = 36,
            Spread = 180,
            Colour = Color3_fromRGB_ret2,
            Velocity = { 16, 34 }
        });
        u2.light(v305, Color3_fromRGB_ret5, 5, 40, 1.2);
        local runeRing = u2.runeRing;
        local X = v304.Position.X;
        local v306 = u2.groundBelow(v304.Position);
        runeRing(Vector3.new(X, v306, v304.Position.Z), 18, 1.4, Color3_fromRGB_ret5);
        p302:UnderVignette(0.4, 0.1, 0.3, 0.8);
        u2.shake(p302, 0.9, 0.5);
    end,

    LanternMend = function(p307, p308) -- Line: 1189
        -- upvalues: u8 (copy), u2 (ref), Color3_fromRGB_ret5 (copy), GameSpeed (copy), flyOrb (copy), Color3_fromRGB_ret6 (copy), witchfire (copy), sigil (copy)
        local Unit = p308.Unit;
        local Magister = p308.Magister;

        if Unit then
            local v309 = u8[Unit];

            if v309 and v309.At.Parent then
                Unit = v309.At;
            else
                local v310;

                if Unit then
                    v310 = Unit:FindFirstChild("Lantern_Flame") or Unit:FindFirstChild("Lantern_Glass");
                else
                    v310 = Unit;
                end;

                Unit = v310 or u2.find(Unit, "ChainPoint") or (u2.find(Unit, "LeftGripAttachment") or u2.find(Unit, "Left Arm"));
            end;
        end;

        local v311;

        if Magister then
            v311 = Magister:FindFirstChild("Torso") or Magister:FindFirstChild("UpperTorso");
        else
            v311 = Magister;
        end;

        local u312 = v311 or u2.rootOf(Magister);

        if not (Unit and u312) then
            return;
        end;

        local u313 = u2.posOf(Unit);
        local v314 = u2.point(u313, 1.5);
        u2.fire("GazeFlare", v314, {
            Scale = 0.55,
            Life = 0.4,
            Colour = Color3_fromRGB_ret5
        });

        for i = 1, 3 do
            GameSpeed.Delay((i - 1) * 0.09, function() -- Line: 1200
                -- upvalues: flyOrb (ref), u313 (copy), u312 (copy), Color3_fromRGB_ret6 (ref), Color3_fromRGB_ret5 (ref), i (copy)
                flyOrb({
                    Travel = 0.45,
                    Size = 0.7,
                    Shards = 2,
                    From = u313,

                    To = function() -- Line: 1201, Name: To
                        -- upvalues: u312 (ref)
                        return u312.Parent and u312.Position or nil;
                    end,

                    Core = Color3_fromRGB_ret6,
                    Glow = Color3_fromRGB_ret5,
                    Arc = i + 2
                });
            end);
            local _ = i;
        end;

        GameSpeed.Delay(0.47, function() -- Line: 1206
            -- upvalues: u312 (copy), u2 (ref), Color3_fromRGB_ret5 (ref), witchfire (ref), sigil (ref), Color3_fromRGB_ret6 (ref)
            if not u312.Parent then
                return;
            end;

            local v315 = u2.point(u2.towardCamera(u312.Position, 0.6), 1.5);
            u2.fire("RuneShards", v315, {
                Count = 16,
                Spread = 40,
                Colour = Color3_fromRGB_ret5,
                Direction = Enum.NormalId.Top,
                Velocity = { 4, 10 }
            });
            witchfire(v315, {
                Count = 8,
                Scale = 1.2,
                Spread = 60
            });
            u2.light(v315, Color3_fromRGB_ret5, 3, 18, 0.7);
            sigil({
                Radius = 2.3,
                Life = 0.9,
                Spin = 2.2,
                Brightness = 1.8,
                Frame = CFrame.new(u312.Position - Vector3.new(0, 1.4, 0)) * CFrame.Angles(-1.5707963267948966, 0, 0),
                Colour = Color3_fromRGB_ret5,
                Hot = Color3_fromRGB_ret6
            });
        end);
    end
};
local u362 = {
    VaelPuppetStrings = function(p317, p318, p319) -- Line: 1220
        -- upvalues: castSigil (copy), Color3_fromRGB_ret2 (copy), u2 (ref), hand (copy)
        castSigil(p318, Color3_fromRGB_ret2, 1.7);
        u2.cue(p317, "VaelStringBind", u2.rootOf(p318), 0.62);
        local v320 = { hand(p318, false), (hand(p318, true)) };

        for _, v in ipairs(v320) do
            if v then
                u2.light(v, Color3_fromRGB_ret2, 2, 10, 0.5, 0.55);
                u2.fire("GazeFlare", v, {
                    Scale = 0.45,
                    Life = 0.7,
                    Colour = Color3_fromRGB_ret2
                });
            end;
        end;
    end,

    VaelRuneStorm = function(p321, p322) -- Line: 1233
        -- upvalues: castSigil (copy), Color3_fromRGB_ret (copy), u2 (ref), GameSpeed (copy), sigil (copy), Color3_fromRGB_ret2 (copy)
        castSigil(p322, Color3_fromRGB_ret, 1.9, 3.8);
        local u323 = u2.rootOf(p322);

        if u323 then
            u2.cue(p321, "UcGazeCharge", u323, 0.3);

            for i = 1, 3 do
                GameSpeed.Delay(i * 0.1, function() -- Line: 1239
                    -- upvalues: u323 (copy), i (copy), sigil (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
                    local v324 = u323.Position + Vector3.new(0, i * 2.2 + 1, 0);
                    sigil({
                        Life = 0.9,
                        Brightness = 1.4,
                        Frame = CFrame.new(v324) * CFrame.Angles(-1.5707963267948966, 0, 0),
                        Radius = i * 0.9 + 1.4,
                        Colour = Color3_fromRGB_ret,
                        Hot = Color3_fromRGB_ret2,
                        Spin = i % 2 == 0 and 3 or -3,
                        Light = i == 3
                    });
                end);
                local _ = i;
            end;
        end;
    end,

    VaelSoulSiphon = function(p325, p326) -- Line: 1247
        -- upvalues: castSigil (copy), Color3_fromRGB_ret4 (copy), u2 (ref), GameSpeed (copy), Color3_fromRGB_ret (copy)
        castSigil(p326, Color3_fromRGB_ret4, 1.8);
        local v327 = u2.rootOf(p326);

        if v327 then
            u2.cue(p325, "VaelSiphon", v327, 1.23);
        end;

        for _, v in ipairs(u2.heroes()) do
            local v328;

            if v then
                v328 = v:FindFirstChild("Torso") or v:FindFirstChild("UpperTorso");
            else
                v328 = v;
            end;

            local u329 = v328 or u2.rootOf(v);

            if u329 then
                GameSpeed.Delay(0.2 + math.random() * 0.2, function() -- Line: 1256
                    -- upvalues: u2 (ref), u329 (copy), Color3_fromRGB_ret (ref)
                    u2.fire("DarkWisp", u2.point(u329.Position, 2), {
                        Scale = 0.9
                    });
                    u2.light(u2.point(u329.Position, 1), Color3_fromRGB_ret, 1.6, 10, 0.5);
                end);
            end;
        end;
    end,

    LanternHex = function(p330, p331, p332) -- Line: 1264
        -- upvalues: u8 (copy), u2 (ref), flareRig (copy), witchfire (copy), GameSpeed (copy), sigil (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), flyOrb (copy)
        local v333 = u8[p331];
        local u334;

        if v333 and v333.At.Parent then
            u334 = v333.At;
        else
            local v335;

            if p331 then
                v335 = p331:FindFirstChild("Lantern_Flame") or p331:FindFirstChild("Lantern_Glass");
            else
                v335 = p331;
            end;

            u334 = v335 or u2.find(p331, "ChainPoint") or (u2.find(p331, "LeftGripAttachment") or u2.find(p331, "Left Arm"));
        end;

        local v336;

        if p332 then
            v336 = p332:FindFirstChild("Torso") or p332:FindFirstChild("UpperTorso");
        else
            v336 = p332;
        end;

        local u337 = v336 or u2.rootOf(p332);

        if not (u334 and u337) then
            return;
        end;

        flareRig(p331, 3.2, 0.42, 0.08, 0.4);
        local v338 = u8[p331];

        if v338 then
            witchfire(v338.At, {
                Rate = 26,
                For = 0.45,
                Scale = 0.85
            });
        end;

        u2.cue(p330, "LanternHexCast", u334, 0.5);
        u2.cue(p330, "LanternHexHit", u337, 0.8);
        GameSpeed.Delay(0.15, function() -- Line: 1277
            -- upvalues: u334 (copy), sigil (ref), u337 (copy), u2 (ref), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret6 (ref)
            if not u334.Parent then
                return;
            end;

            sigil({
                Radius = 0.85,
                Life = 0.55,
                Spin = 5,
                Brightness = 2.2,

                Frame = function() -- Line: 1281, Name: Frame
                    -- upvalues: u334 (ref), u337 (ref), u2 (ref)
                    if not (u334.Parent and u337.Parent) then
                        return nil;
                    end;

                    local v339 = u2.posOf(u334);

                    return CFrame.lookAt(v339, u337.Position) * CFrame.new(0, 0, -0.9);
                end,

                Colour = Color3_fromRGB_ret5,
                Hot = Color3_fromRGB_ret6
            });
        end);
        GameSpeed.Delay(0.5, function() -- Line: 1289
            -- upvalues: u334 (copy), u2 (ref), Color3_fromRGB_ret5 (ref), flyOrb (ref), u337 (copy), Color3_fromRGB_ret6 (ref), witchfire (ref)
            if not u334.Parent then
                return;
            end;

            local v340 = u2.posOf(u334);
            local v341 = u2.point(v340, 1.5);
            u2.fire("GazeFlare", v341, {
                Scale = 0.5,
                Life = 0.35,
                Colour = Color3_fromRGB_ret5
            });
            u2.light(v341, Color3_fromRGB_ret5, 3, 12, 0.3);
            flyOrb({
                Travel = 0.3,
                Size = 0.85,
                Shards = 3,
                Arc = 1.2,
                Ease = "In",
                Light = 6,
                From = v340,

                To = function() -- Line: 1297, Name: To
                    -- upvalues: u337 (ref)
                    return u337.Parent and u337.Position or nil;
                end,

                Core = Color3_fromRGB_ret6,
                Glow = Color3_fromRGB_ret5,

                Done = function() -- Line: 1299, Name: Done
                    -- upvalues: u2 (ref), u337 (ref), Color3_fromRGB_ret5 (ref), witchfire (ref)
                    local v342 = u2.point(u2.towardCamera(u337.Position, 0.7), 2);
                    u2.fire("HexBurst", v342, {
                        Scale = 0.9,
                        Colour = Color3_fromRGB_ret5
                    });
                    u2.fire("RuneShards", v342, {
                        Count = 14,
                        Spread = 180,
                        Colour = Color3_fromRGB_ret5,
                        Velocity = { 6, 14 }
                    });
                    witchfire(v342, {
                        Count = 10,
                        Scale = 1.3,
                        Spread = 90
                    });
                    u2.light(v342, Color3_fromRGB_ret5, 3.2, 16, 0.45);
                end
            });
        end);
    end,

    LanternMend = function(p343, p344) -- Line: 1309
        -- upvalues: u8 (copy), u2 (ref), flareRig (copy), witchfire (copy), groundSigil (copy), Color3_fromRGB_ret5 (copy), vael (copy)
        local v345 = u8[p344];
        local v346;

        if v345 and v345.At.Parent then
            v346 = v345.At;
        else
            local v347;

            if p344 then
                v347 = p344:FindFirstChild("Lantern_Flame") or p344:FindFirstChild("Lantern_Glass");
            else
                v347 = p344;
            end;

            v346 = v347 or u2.find(p344, "ChainPoint") or (u2.find(p344, "LeftGripAttachment") or u2.find(p344, "Left Arm"));
        end;

        flareRig(p344, 2.6, 0.5, 0.15, 0.6);
        local v348 = u8[p344];

        if v348 then
            witchfire(v348.At, {
                Rate = 18,
                For = 0.55,
                Scale = 0.8
            });
        end;

        if v346 then
            u2.cue(p343, "LanternMendCast", v346, 0.55);
        end;

        local v349 = u2.feetOf(p344);

        if v349 then
            groundSigil(v349, 2.4, Color3_fromRGB_ret5, 1.3, 1.4);
            local v350 = u2.point(v349 + Vector3.new(0, 0.3, 0), 2);
            u2.fire("Mote", v350, {
                Rate = 14,
                For = 0.55,
                Spread = 25,
                Colour = Color3_fromRGB_ret5,
                Direction = Enum.NormalId.Top,
                Velocity = { 3, 6 }
            });
        end;

        local v351 = vael();

        if v351 then
            local v352;

            if v351 then
                v352 = v351:FindFirstChild("Torso") or v351:FindFirstChild("UpperTorso");
            else
                v352 = v351;
            end;

            v351 = v352 or u2.rootOf(v351);
        end;

        if v351 then
            u2.cue(p343, "LanternMendLand", v351, 1.02);
        end;
    end,

    LanternVoice = function(p353, p354, p355, p356) -- Line: 1332
        -- upvalues: u8 (copy), u2 (ref), flareRig (copy), Color3_fromRGB_ret5 (copy)
        if p356 ~= "Hurt" then
            return;
        end;

        local v357 = u8[p354];
        local v358;

        if v357 and v357.At.Parent then
            v358 = v357.At;
        else
            local v359;

            if p354 then
                v359 = p354:FindFirstChild("Lantern_Flame") or p354:FindFirstChild("Lantern_Glass");
            else
                v359 = p354;
            end;

            v358 = v359 or u2.find(p354, "ChainPoint") or (u2.find(p354, "LeftGripAttachment") or u2.find(p354, "Left Arm"));
        end;

        if v358 then
            u2.cue(p353, "LanternHurt", v358, 0);
        end;

        flareRig(p354, 0.15, 0.03, 0.06, 0.35);
        local v360 = u8[p354];

        if v360 and v360.At.Parent then
            local v361 = u2.point(v360.At.WorldPosition, 1.5);
            u2.fire("RuneShards", v361, {
                Count = 8,
                Spread = 180,
                Colour = Color3_fromRGB_ret5,
                Velocity = { 5, 10 }
            });
        end;
    end
};

local function chargedBolt(p363, p364, p365) -- Line: 1348
    -- upvalues: castSigil (copy), Color3_fromRGB_ret (copy), hand (copy), u2 (ref), Tells (copy), Color3_fromRGB_ret3 (copy), GameSpeed (copy), RunService (copy), bolt (copy), Color3_fromRGB_ret2 (copy)
    castSigil(p364, Color3_fromRGB_ret, 1.3, 2.6);
    local u366 = hand(p364, false);
    local v367;

    if p365 then
        v367 = p365:FindFirstChild("Torso") or p365:FindFirstChild("UpperTorso");
    else
        v367 = p365;
    end;

    local u368 = v367 or u2.rootOf(p365);

    if not (u366 and u368) then
        return;
    end;

    local u369 = Tells.new(workspace:FindFirstChild("IgnoreFolder") or workspace.Terrain, CFrame.new(), 0):Orb({
        Size = 1.5,
        Shards = 5,
        Rings = 2,
        Spin = 8,
        Trail = true,
        Shell = true,
        Light = 9,
        Pulse = true,
        Core = Color3_fromRGB_ret3,
        Glow = Color3_fromRGB_ret
    });
    local os_clock_ret = os.clock();
    local u370 = GameSpeed.Time(0.6);
    local u371 = GameSpeed.Time(0.35);
    task.spawn(function() -- Line: 1362
        -- upvalues: os_clock_ret (copy), u370 (copy), u369 (copy), u2 (ref), u366 (copy), u371 (copy), u368 (copy), RunService (ref), bolt (ref), Color3_fromRGB_ret2 (ref)
        local v372 = nil;

        while true do
            local os_clock_ret2 = os.clock();
            local v373 = os_clock_ret2 - os_clock_ret;

            if v373 < u370 then
                local v374 = v373 / u370;
                u369:Place(CFrame.new(u2.posOf(u366)), os_clock_ret2, 0.2 * (1 - v374), 0.25 + 0.75 * v374 * v374);
            else
                v372 = v372 or u2.posOf(u366);
                local math_clamp_ret = math.clamp((v373 - u370) / u371, 0, 1);
                local v375;

                if u368.Parent then
                    v375 = u368.Position or v372;
                else
                    v375 = v372;
                end;

                local CFrame_new = CFrame.new;
                local v376 = v372:Lerp(v375, math_clamp_ret * math_clamp_ret);
                local v377 = math.sin(math_clamp_ret * 3.141592653589793) * 1.2;
                u369:Place(CFrame_new(v376 + Vector3.new(0, v377, 0)), os_clock_ret2, 0, 1);

                if math_clamp_ret >= 1 then
                    u369:Destroy();
                    local v378 = u2.point(u2.towardCamera(u368.Position, 0.8), 1.5);
                    u2.fire("GazeFlare", v378, {
                        Scale = 1.3
                    });
                    bolt(u368.Position + Vector3.new(0, 4, 0), u368.Position, Color3_fromRGB_ret2, 0.1);

                    return;
                end;
            end;

            RunService.RenderStepped:Wait();
        end;
    end);
end;

function v1.Bind(p379, p380) -- Line: 1388
    -- upvalues: u2 (ref), u3 (ref), u316 (copy), u362 (copy), chargedBolt (copy), castSigil (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), groundSigil (copy), Color3_fromRGB_ret2 (copy), sigil (copy), Color3_fromRGB_ret3 (copy), RunService (copy), step (copy)
    u2 = p380;
    u3 = p379;
    p379.VaelStage = u316;

    for i, v in pairs(u362) do
        p379.SkillHooks[i] = v;
    end;

    local VaelHexBolt = p379.SkillHooks.VaelHexBolt;

    function p379.SkillHooks.VaelHexBolt(p381, p382, p383, ...) -- Line: 1396
        -- upvalues: chargedBolt (ref), VaelHexBolt (copy)
        chargedBolt(p381, p382, p383);

        if VaelHexBolt then
            return VaelHexBolt(p381, p382, p383, ...);
        end;
    end;

    local VaelVenom = p379.SkillHooks.VaelVenom;

    function p379.SkillHooks.VaelVenom(p384, p385, p386, ...) -- Line: 1403
        -- upvalues: castSigil (ref), Color3_fromRGB_ret (ref), u2 (ref), GameSpeed (ref), groundSigil (ref), VaelVenom (copy)
        castSigil(p385, Color3_fromRGB_ret, 1.5);
        local u387 = u2.feetOf(p386);

        if u387 then
            GameSpeed.Delay(0.5, function() -- Line: 1407
                -- upvalues: groundSigil (ref), u387 (copy), Color3_fromRGB_ret (ref)
                groundSigil(u387, 4.5, Color3_fromRGB_ret, 1.4, 2);
            end);
        end;

        if VaelVenom then
            return VaelVenom(p384, p385, p386, ...);
        end;
    end;

    local VaelGaze = p379.SkillHooks.VaelGaze;

    function p379.SkillHooks.VaelGaze(u388, p389, p390, ...) -- Line: 1416
        -- upvalues: castSigil (ref), Color3_fromRGB_ret2 (ref), sigil (ref), Color3_fromRGB_ret3 (ref), GameSpeed (ref), VaelGaze (copy)
        castSigil(p389, Color3_fromRGB_ret2, 1.6);
        local Head = p389:FindFirstChild("Head");

        if Head then
            sigil({
                Radius = 1.2,
                Life = 1.1,
                Spin = 4,
                Brightness = 2.2,

                Frame = function() -- Line: 1420, Name: Frame
                    -- upvalues: Head (copy)
                    return Head.Parent and Head.CFrame * CFrame.new(0, 0.2, -1.2) or nil;
                end,

                Colour = Color3_fromRGB_ret2,
                Hot = Color3_fromRGB_ret3
            });
        end;

        GameSpeed.Delay(0.6, function() -- Line: 1424
            -- upvalues: u388 (copy)
            u388:UnderVignette(0.35, 0.1, 0.25, 0.5);
        end);

        if VaelGaze then
            return VaelGaze(u388, p389, p390, ...);
        end;
    end;

    local VaelChains = p379.SkillHooks.VaelChains;

    function p379.SkillHooks.VaelChains(p391, p392, p393, ...) -- Line: 1432
        -- upvalues: castSigil (ref), Color3_fromRGB_ret (ref), u2 (ref), GameSpeed (ref), groundSigil (ref), VaelChains (copy)
        castSigil(p392, Color3_fromRGB_ret, 1.6);
        local u394 = u2.feetOf(p393);

        if u394 then
            GameSpeed.Delay(0.15, function() -- Line: 1436
                -- upvalues: groundSigil (ref), u394 (copy), Color3_fromRGB_ret (ref)
                groundSigil(u394, 3.6, Color3_fromRGB_ret, 1.5, -2.4);
            end);
        end;

        if VaelChains then
            return VaelChains(p391, p392, p393, ...);
        end;
    end;

    RunService.RenderStepped:Connect(function() -- Line: 1444
        -- upvalues: step (ref)
        local success, result = pcall(step);

        if not success then
            warn("[VaelFX] " .. tostring(result));
        end;
    end);
end;

return v1;
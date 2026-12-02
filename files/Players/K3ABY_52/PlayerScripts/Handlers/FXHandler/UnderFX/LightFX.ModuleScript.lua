-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local SoundService = game:GetService("SoundService");
local Lighting = game:GetService("Lighting");
local LocalPlayer = Players.LocalPlayer;
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = {};
local Tells = require(script.Parent.Tells);
local RealTimeHits = require(game.ReplicatedStorage.Classes:WaitForChild("RealTimeHits"));
local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 120);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 246, 220);
local Color3_fromRGB_ret3 = Color3.fromRGB(178, 124, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(214, 196, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(64, 40, 100);
local Color3_fromRGB_ret6 = Color3.fromRGB(22, 12, 36);
local Color3_fromRGB_ret7 = Color3.fromRGB(244, 236, 216);
local Color3_fromRGB_ret8 = Color3.fromRGB(196, 140, 60);
local Color3_fromRGB_ret9 = Color3.fromRGB(250, 240, 255);
local Color3_fromRGB_ret10 = Color3.fromRGB(40, 32, 48);
local Color3_fromRGB_ret11 = Color3.fromRGB(214, 202, 255);
local u2 = { "TurnOrder", "Deck.SkillsCard", "Deck.CommandsCard", "Deck.Hint", "Deck.Back", "Deck.Tile", "Deck.Shade", "Deck.Ornament", "Deck.Panel" };
local u3 = nil;

local function now() -- Line: 40
    return workspace:GetServerTimeNow();
end;

local function client() -- Line: 44
    -- upvalues: LocalPlayer (copy)
    return require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
end;

local function rim(p4, p5, p6) -- Line: 48
    local v7 = math.cos(p4) * p5;
    local v8 = math.sin(p4) * p5;

    return Vector3.new(v7, p6 or 0, v8);
end;

local function ease(p9) -- Line: 52
    local math_clamp_ret = math.clamp(p9, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function sound(p10, p11) -- Line: 57
    -- upvalues: FX (copy), SoundService (copy)
    for _, v in ipairs({ { "Under", "Sounds" }, { "Sun", "Sounds" } }) do
        local v12 = FX:FindFirstChild(v[1]) and FX[v[1]]:FindFirstChild(v[2]);

        if v12 then
            v12 = v12:FindFirstChild(p10);
        end;

        if v12 then
            local v13 = v12:Clone();

            if p11 then
                v13.Volume = v13.Volume * p11;
            end;

            v13.Parent = SoundService;
            v13:Play();
            game.Debris:AddItem(v13, (math.max(3, v13.TimeLength + 0.5)));

            return;
        end;
    end;
end;

local function soundTemplate(p14) -- Line: 74
    -- upvalues: FX (copy)
    for _, v in ipairs({ { "Under", "Sounds" }, { "Sun", "Sounds" } }) do
        local v15 = FX:FindFirstChild(v[1]) and FX[v[1]]:FindFirstChild(v[2]);

        if v15 then
            v15 = v15:FindFirstChild(p14);
        end;

        if v15 then
            return v15;
        end;
    end;

    return nil;
end;

local function soundAt(u16, p17, u18) -- Line: 85
    -- upvalues: u3 (ref), sound (copy)
    local task_delay = task.delay;
    local v19 = p17 - workspace:GetServerTimeNow();
    task_delay(math.max(0, v19), function() -- Line: 86
        -- upvalues: u3 (ref), sound (ref), u16 (copy), u18 (copy)
        if u3 then
            sound(u16, u18);
        end;
    end);
end;

local function kit(p20) -- Line: 93
    -- upvalues: FX (copy)
    for _, v in ipairs({ "UnderRework", "Under", "Gloom" }) do
        local v21 = FX:FindFirstChild(v);

        if v21 then
            v21 = v21:FindFirstChild(p20);
        end;

        if v21 and v21:IsA("ParticleEmitter") then
            return v21;
        end;
    end;

    return nil;
end;

local function puff(p22, p23, p24, p25, p26) -- Line: 104
    -- upvalues: kit (copy)
    local v27 = kit(p22);

    if not v27 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p23;
    Attachment.Parent = workspace.Terrain;
    local v28 = v27:Clone();

    if p25 then
        local v29 = {};

        for _, v in ipairs(v28.Size.Keypoints) do
            table.insert(v29, NumberSequenceKeypoint.new(v.Time, v.Value * p25, v.Envelope * p25));
        end;

        v28.Size = NumberSequence.new(v29);
    end;

    if p26 then
        v28.Color = ColorSequence.new(p26);
    end;

    v28.Enabled = false;
    v28.Parent = Attachment;
    v28:Emit(p24 or 1);
    game.Debris:AddItem(Attachment, v28.Lifetime.Max + 0.5);
end;

local function newPart(p30, p31, p32, p33) -- Line: 129
    -- upvalues: u3 (ref)
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p32;
    Part.Size = p30;
    Part.CFrame = p31;

    if p33 then
        Part.Shape = p33;
    end;

    Part.Transparency = 1;
    Part.Parent = u3.Folder;

    return Part;
end;

local function toWorld(p34) -- Line: 148
    -- upvalues: u3 (ref)
    return u3.Origin:PointToWorldSpace(p34);
end;

local function frame(p35) -- Line: 152
    -- upvalues: u3 (ref)
    return u3.Origin * CFrame.new(p35);
end;

local function disc(p36, p37, p38, p39) -- Line: 156
    -- upvalues: u3 (ref)
    local Vector3_new_ret = Vector3.new(0.08, p37 * 2, p37 * 2);
    local v40 = p36 + Vector3.new(0, p39 or 0.08, 0);
    local v41 = u3.Origin * CFrame.new(v40) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Cylinder = Enum.PartType.Cylinder;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p38;
    Part.Size = Vector3_new_ret;
    Part.CFrame = v41;

    if Cylinder then
        Part.Shape = Cylinder;
    end;

    Part.Transparency = 1;
    Part.Parent = u3.Folder;

    return Part;
end;

local function clear(p42) -- Line: 160
    for _, v in ipairs(p42) do
        v:Destroy();
    end;
end;

local function shake(p43, p44) -- Line: 166
    -- upvalues: u3 (ref)
    u3.Shake = {
        Size = p43,
        Length = p44,
        Until = workspace:GetServerTimeNow() + p44
    };
end;

local function hud(p45) -- Line: 170
    -- upvalues: LocalPlayer (copy), u2 (copy)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("MainUI");
    end;

    local v46 = PlayerGui and PlayerGui:FindFirstChild("UI") and PlayerGui.UI:FindFirstChild("Game");

    if not v46 then
        return;
    end;

    for _, v in ipairs(u2) do
        local v47 = v46;

        for _, v2 in ipairs(string.split(v, ".")) do
            if v46 then
                v46 = v46:FindFirstChild(v2);
            end;
        end;

        if v46 and v46:IsA("GuiObject") then
            if p45 then
                if v46:GetAttribute("LightWasVisible") == nil then
                    v46:SetAttribute("LightWasVisible", v46.Visible);
                end;

                v46.Visible = false;
                v46 = v47;
            elseif v46:GetAttribute("LightWasVisible") == nil then
                v46 = v47;
            else
                v46.Visible = v46:GetAttribute("LightWasVisible");
                v46:SetAttribute("LightWasVisible", nil);
                v46 = v47;
            end;
        else
            v46 = v47;
        end;
    end;
end;

local function cover(u48) -- Line: 196
    -- upvalues: LocalPlayer (copy)
    local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

    if UIHandler then
        task.spawn(function() -- Line: 199
            -- upvalues: UIHandler (copy), u48 (copy)
            pcall(UIHandler.HandleTransitionFade, UIHandler, u48);
        end);
    end;
end;

local function sunOrb() -- Line: 205
    -- upvalues: u3 (ref)
    local Sun = u3.Sun;
    local v49 = Sun and Sun.Parent and Sun:FindFirstChild("HumanoidRootPart");
    local v50;

    if v49 then
        v50 = v49:FindFirstChild("LightOrb");
    else
        v50 = v49;
    end;

    if v50 then
        return v50.WorldPosition;
    end;

    return v49 and v49.Position or u3.Origin:PointToWorldSpace(Vector3.new(0, 26, -36));
end;

local function casterSpot(p51) -- Line: 215
    -- upvalues: u3 (ref)
    local v52 = p51 and p51.Caster or u3.Vael;
    local v53 = v52 and v52.Parent and v52:FindFirstChild("HumanoidRootPart");

    if v53 then
        return v53.Position + Vector3.new(0, 1.2, 0) + v53.CFrame.LookVector * 1.5;
    end;

    local Sun = u3.Sun;
    local v54 = Sun and Sun.Parent and Sun:FindFirstChild("HumanoidRootPart");
    local v55;

    if v54 then
        v55 = v54:FindFirstChild("LightOrb");
    else
        v55 = v54;
    end;

    if v55 then
        return v55.WorldPosition;
    end;

    return v54 and v54.Position or u3.Origin:PointToWorldSpace(Vector3.new(0, 26, -36));
end;

local function ray(p56, p57, p58, u59, u60) -- Line: 224
    -- upvalues: u3 (ref)
    local Magnitude = (p57 - p56).Magnitude;
    local Vector3_new_ret = Vector3.new(u59, u59, Magnitude);
    local CFrame_lookAt_ret = CFrame.lookAt((p56 + p57) / 2, p57);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p58;
    Part.Size = Vector3_new_ret;
    Part.CFrame = CFrame_lookAt_ret;
    Part.Transparency = 1;
    Part.Parent = u3.Folder;
    Part.Transparency = 0.05;
    task.spawn(function() -- Line: 228
        -- upvalues: Part (copy), u60 (copy), u59 (copy), Magnitude (copy)
        local os_clock_ret = os.clock();

        while Part.Parent and os.clock() - os_clock_ret < u60 do
            local v61 = (os.clock() - os_clock_ret) / u60;
            Part.Transparency = 0.05 + 0.95 * v61;
            Part.Size = Vector3.new(u59 * (1 - 0.7 * v61), u59 * (1 - 0.7 * v61), Magnitude);
            task.wait();
        end;

        Part:Destroy();
    end);
end;

local function ownRoot() -- Line: 240
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local v62;

    if Character then
        v62 = Character:FindFirstChild("HumanoidRootPart");
    else
        v62 = Character;
    end;

    if Character and (Character:GetAttribute("Fallen") ~= true and v62) then
        return v62;
    end;

    return nil;
end;

local function boltSpot(p63, p64, p65) -- Line: 249
    local Origin = p63.Origin;

    if p64.Curve == 0 then
        local v66 = Origin.X + math.cos(p64.Heading) * p63.Speed * p65;
        local Y = Origin.Y;
        local v67 = Origin.Z + math.sin(p64.Heading) * p63.Speed * p65;

        return Vector3.new(v66, Y, v67);
    end;

    local v68 = p63.Speed / p64.Curve;
    local v69 = Origin.X + v68 * (math.sin(p64.Heading + p64.Curve * p65) - math.sin(p64.Heading));
    local Y = Origin.Y;
    local v70 = Origin.Z - v68 * (math.cos(p64.Heading + p64.Curve * p65) - math.cos(p64.Heading));

    return Vector3.new(v69, Y, v70);
end;

local function chord(p71) -- Line: 258
    -- upvalues: u3 (ref)
    local math_max_ret = math.max(0, u3.Radius * u3.Radius - p71 * p71);

    return math.sqrt(math_max_ret) * 2;
end;

local function orbitAt(p72, p73) -- Line: 262
    if not p72 then
        return 0, 0;
    end;

    local math_max_ret = math.max(0, p73 - p72.At);
    local v74 = p72.Target - p72.Vel;
    local v75 = math.abs(v74) / math.max(p72.Accel, 0.001);
    local v76 = v74 >= 0 and 1 or -1;

    if math_max_ret <= v75 then
        return p72.Angle + p72.Vel * math_max_ret + 0.5 * v76 * p72.Accel * math_max_ret * math_max_ret, p72.Vel + v76 * p72.Accel * math_max_ret;
    end;

    return p72.Angle + p72.Vel * v75 + 0.5 * v76 * p72.Accel * v75 * v75 + p72.Target * (math_max_ret - v75), p72.Target;
end;

local function wellFrame(p77, p78) -- Line: 276
    -- upvalues: u3 (ref)
    return u3.Origin * CFrame.new(p77) * CFrame.Angles(0, -p78, 0);
end;

local function findModel() -- Line: 280
    -- upvalues: u3 (ref)
    if u3.Model and u3.Model.Parent then
        return u3.Model;
    end;

    local RootCrownArena = workspace:FindFirstChild("RootCrownArena");

    if RootCrownArena then
        RootCrownArena = RootCrownArena:FindFirstChild("LastLight");
    end;

    if RootCrownArena then
        u3.Model = RootCrownArena;
    end;

    return RootCrownArena;
end;

local function relink(p79, p80) -- Line: 292
    local v81 = not p79.Disc.Parent and p80:FindFirstChild("Well" .. p79.Index);

    if v81 then
        p79.Disc = v81;
    end;

    local v82 = not p79.Knot.Parent and p80:FindFirstChild("Knot" .. p79.Index);

    if v82 then
        p79.Knot = v82;
    end;

    if not (p79.Glyph and p79.Glyph.Parent) then
        p79.Glyph = p80:FindFirstChild("Glyph" .. p79.Index);
    end;
end;

local function wellVisuals() -- Line: 310
    -- upvalues: u3 (ref), relink (copy), Tells (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), soundTemplate (copy), Color3_fromRGB_ret3 (copy), kit (copy)
    local v83;

    if u3.Model and u3.Model.Parent then
        v83 = u3.Model;
    else
        v83 = workspace:FindFirstChild("RootCrownArena");

        if v83 then
            v83 = v83:FindFirstChild("LastLight");
        end;

        if v83 then
            u3.Model = v83;
        end;
    end;

    if not v83 then
        return;
    end;

    u3.Wells = u3.Wells or {};
    u3.Built = u3.Built or {};
    local WellSize = u3.WellSize;

    for _, v in ipairs(u3.Wells) do
        relink(v, v83);
    end;

    for _, v in ipairs(u3.WellInfo) do
        local v84 = not u3.Built[v.Index] and v83:FindFirstChild("Well" .. v.Index);
        local v85;

        if v84 then
            v85 = v83:FindFirstChild("Knot" .. v.Index);
        else
            v85 = v84;
        end;

        if v84 and v85 then
            u3.Built[v.Index] = true;
            local v86 = {
                Index = v.Index,
                Base = math.atan2(v.Centre.Z, v.Centre.X),
                Centre = v.Centre,
                Disc = v84,
                Knot = v85,
                Pips = {},
                Glyph = v83:FindFirstChild("Glyph" .. v.Index),
                Offsets = {}
            };
            local v87 = u3.Origin * CFrame.new(v.Centre) * CFrame.Angles(0, -0, 0);
            local v88 = Tells.new(u3.Folder, v87, 0.12);
            local Vector3_new_ret = Vector3.new(u3.KnotHeight, WellSize * 1.25, WellSize * 1.25);
            local v89 = v87 * CFrame.new(0, u3.KnotHeight / 2, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
            local Cylinder = Enum.PartType.Cylinder;
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret;
            Part.Size = Vector3_new_ret;
            Part.CFrame = v89;

            if Cylinder then
                Part.Shape = Cylinder;
            end;

            Part.Transparency = 1;
            Part.Parent = u3.Folder;
            v86.Shaft = Part;
            v86.Ring = v88:Ring(Vector3.new(0, 0, 0), WellSize + 0.25, 0.55, Color3_fromRGB_ret, 1, 0.02);
            v86.Inner = v88:Ring(Vector3.new(0, 0, 0), WellSize * 0.62, 0.18, Color3_fromRGB_ret, 1, 0.01);
            v86.Chevrons = {};

            for _, v2 in ipairs({ WellSize + 2.4, WellSize + 4.4 }) do
                for _, v3 in ipairs(v88:Chevron(Vector3.new(v2, 0, 0), Vector3.new(1, 0, 0), 2.4, Color3_fromRGB_ret2, 1, 0.03)) do
                    table.insert(v86.Chevrons, v3);
                end;
            end;

            for i = 1, 24 do
                local v90 = (i - 1) / 24 * 2 * 3.141592653589793;
                local CFrame_new = CFrame.new;
                local v91 = WellSize + 1.05;
                local v92 = math.cos(v90) * v91;
                local v93 = math.sin(v90) * v91;
                local v94 = v87 * CFrame_new((Vector3.new(v92, 0.16, v93))) * CFrame.Angles(0, -v90, 0);
                local Part2 = Instance.new("Part");
                Part2.Anchored = true;
                Part2.CanCollide = false;
                Part2.CanQuery = false;
                Part2.CanTouch = false;
                Part2.CastShadow = false;
                Part2.Material = Enum.Material.Neon;
                Part2.Color = Color3_fromRGB_ret;
                Part2.Size = Vector3.new(0.6, 0.14, 1.2);
                Part2.CFrame = v94;
                Part2.Transparency = 1;
                Part2.Parent = u3.Folder;
                table.insert(v86.Pips, Part2);
                local _ = i;
            end;

            for _, v2 in ipairs({
                v86.Ring,
                v86.Inner,
                v86.Chevrons,
                v86.Pips,
                { v86.Shaft }
            }) do
                for _, v3 in ipairs(v2) do
                    v86.Offsets[v3] = v87:ToObjectSpace(v3.CFrame);
                end;
            end;

            local v95 = soundTemplate("LlWellHum");

            if v95 then
                local v96 = v95:Clone();
                v96.Looped = true;
                v96.RollOffMode = Enum.RollOffMode.InverseTapered;
                v96.RollOffMinDistance = 30;
                v96.RollOffMaxDistance = 400;
                v96:SetAttribute("Base", v95.Volume);
                v96.Volume = 0;
                v96.Parent = v86.Shaft;
                v96:Play();
                v86.Hum = v96;
            end;

            v86.KnotOrb = u3.Tell:Orb({
                Size = 3.4,
                Shards = 8,
                Rings = 2,
                Spin = 2.4,
                Rate = 10,
                Light = 16,
                Core = Color3_fromRGB_ret2,
                Glow = Color3_fromRGB_ret3,
                Emitter = kit("Mote")
            });
            table.insert(u3.Wells, v86);
        end;
    end;
end;

local function placeWells(p97) -- Line: 367
    -- upvalues: orbitAt (copy), u3 (ref)
    local v98, v99 = orbitAt(u3.Orbit, p97);
    u3.OrbitVel = v99;

    for _, v in ipairs(u3.Wells or {}) do
        local v100 = v.Base + v98;
        local WellRadius = u3.WellRadius;
        local v101 = math.cos(v100) * WellRadius;
        local v102 = math.sin(v100) * WellRadius;
        local Vector3_new_ret = Vector3.new(v101, 0, v102);
        local v103 = -math.sin(v100);
        local math_cos_ret = math.cos(v100);
        local v104 = Vector3.new(v103, 0, math_cos_ret) * (v99 >= 0 and 1 or -1);
        local math_atan2_ret = math.atan2(v104.Z, v104.X);
        local v105 = u3.Origin * CFrame.new(Vector3_new_ret) * CFrame.Angles(0, -math_atan2_ret, 0);
        v.Centre = Vector3_new_ret;
        local v106 = v;

        for i, v2 in pairs(v.Offsets) do
            if i.Parent then
                i.CFrame = v105 * v2;
            end;
        end;

        v106.Disc.CFrame = u3.Origin * CFrame.new(Vector3_new_ret + Vector3.new(0, 0.1, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
        local v107 = Vector3_new_ret + Vector3.new(0, u3.KnotHeight, 0);
        v106.KnotCF = u3.Origin * CFrame.new(v107);
        v106.Knot.CFrame = v106.KnotCF;

        if v106.Glyph then
            v106.Glyph.CFrame = v105 * CFrame.new(0, 0.16, 0);
        end;
    end;
end;

local function updateWells(p108) -- Line: 390
    -- upvalues: placeWells (copy), u3 (ref), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Tells (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret11 (copy)
    placeWells(p108);
    local Warn = u3.Warn;
    local v109;

    if Warn and (Warn.At <= p108 and p108 <= Warn.Hit + 0.6) then
        local v110 = (p108 - Warn.At) / math.max(Warn.Hit - Warn.At, 0.01);
        v109 = math.clamp(v110, 0, 1);
    else
        v109 = 0;
    end;

    local v111 = math.abs(u3.OrbitVel or 0) > 0.02;

    for _, v in ipairs(u3.Wells or {}) do
        local Disc = v.Disc;
        local v112 = Disc:GetAttribute("Progress") or 0;
        local v113 = Disc:GetAttribute("Count") or 0;
        local v114 = Disc:GetAttribute("Snuffed") == true;
        local v115 = Disc:GetAttribute("Done") == true;
        local v116 = u3.Shown and 1 or 0;

        if v.Hum then
            local v117 = v115 and 0 or v116 * (v.Hum:GetAttribute("Base") or 0.4) * (v114 and 0.12 or (v113 > 0 and v109 * 0.6 + 1 or v109 * 0.65 + 0.35));
            local Hum = v.Hum;
            Hum.Volume = Hum.Volume + (v117 - v.Hum.Volume) * 0.12;
            v.Hum.PlaybackSpeed = 0.92 + 0.3 * v112;
        end;

        local Glyph = v.Glyph;

        if Glyph then
            if v115 then
                Glyph.Material = Enum.Material.SmoothPlastic;
                Glyph.Color = Color3_fromRGB_ret10;
                Glyph.Transparency = 0;
            elseif v114 then
                Glyph.Material = Enum.Material.SmoothPlastic;
                Glyph.Color = Color3_fromRGB_ret5;
                Glyph.Transparency = 1 - v116;
            else
                Glyph.Material = Enum.Material.Neon;
                Glyph.Color = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, v112 * 0.7 + v109 * 0.2);
                Glyph.Transparency = 1 - v116 * (math.sin(p108 * 3 + v.Index) * 0.1 + 0.9);
            end;
        end;

        if v115 then
            Disc.Color = Color3_fromRGB_ret10;
            Disc.Material = Enum.Material.SmoothPlastic;
            Disc.Transparency = 0.25;
            v.Shaft.Transparency = 1;
            v.Knot.Transparency = 1;
            v.KnotOrb:Place(v.KnotCF, p108, 1);
            local v118 = v;

            for _, v2 in ipairs(v.Pips) do
                v2.Transparency = 1;
            end;

            Tells.SetColour(v118.Ring, Color3_fromRGB_ret10);
            Tells.SetAlpha(v118.Ring, 0.3);
            Tells.SetAlpha(v118.Inner, 1);
            Tells.SetAlpha(v118.Chevrons, 1);
        else
            local v119 = math.sin(p108 * 3 + v.Index) * 0.05;
            Disc.Material = Enum.Material.Neon;
            Disc.Color = v114 and Color3_fromRGB_ret5 or Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, v112 * 0.6);
            Disc.Transparency = 1 - v116 * (v114 and 0.3 or v109 * 0.24 + 0.26 + v119);
            Tells.SetColour(v.Ring, v114 and Color3_fromRGB_ret3 or Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, v112));
            Tells.SetAlpha(v.Ring, 1 - v116 * (math.sin(p108 * 5 + v.Index) * 0.08 + 0.92));
            Tells.SetColour(v.Inner, v114 and Color3_fromRGB_ret5 or Color3_fromRGB_ret);
            Tells.SetAlpha(v.Inner, 1 - v116 * (v114 and 0.3 or 0.5));
            local v120 = v;

            for i, v2 in ipairs(v.Chevrons) do
                local math_ceil_ret = math.ceil(i / 2);
                v2.Transparency = v111 and (1 - v116 * (0.25 + 0.65 * (1 - (p108 * 2.2 - math_ceil_ret * 0.35) % 1)) or 1) or 1;
            end;

            v120.Shaft.Color = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, v112);
            v120.Shaft.Transparency = v114 and 1 or 1 - v116 * (math.min(v113, 2) * 0.08 + 0.1 + v109 * 0.2 + v119);
            v120.Knot.Color = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret2, v112);
            v120.Knot.Transparency = 1;
            local v121;

            if v113 > 0 then
                v121 = not v114;
            else
                v121 = false;
            end;

            v120.KnotOrb:Colour(Color3_fromRGB_ret2, Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret, v112));
            v120.KnotOrb.Spin = 2.4 + 7 * v112 + (v121 and 3 or 0);
            local v122 = v121 and CFrame.new((math.random() - 0.5) * 0.25, (math.random() - 0.5) * 0.25, 0) or CFrame.new();
            v120.KnotOrb:Place(v120.KnotCF * v122, p108, 1 - v116, 1 + 0.45 * v112);
            v120.Knot.Size = Vector3.new(1, 1, 1) * (2.6 + v112 * 1.2 + (v113 > 0 and not v114 and (math.sin(p108 * 14) * 0.2 or 0) or 0));
            local math_ceil_ret = math.ceil(v112 * 24 - 0.001);

            for i, v2 in ipairs(v120.Pips) do
                v2.Transparency = 1 - v116 * (i <= math_ceil_ret and 0.05 or 0.7);
                v2.Color = i <= math_ceil_ret and Color3_fromRGB_ret2 or Color3_fromRGB_ret5;
            end;

            local v123 = Disc:FindFirstChildOfClass("PointLight");

            if v123 then
                v123.Range = u3.WellSize * 2.4;
                v123.Brightness = v114 and 0 or v116 * (v109 * 1.5 + 1.2 + v112);
            end;
        end;
    end;

    if u3.Grade then
        local v124;

        if u3.Shown then
            v124 = 1;
        else
            local math_clamp_ret = math.clamp((p108 - u3.Times.Start) / 2.4, 0, 1);
            v124 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        end;

        u3.Grade.Brightness = -0.14 * v124 - v109 * 0.24;
        u3.Grade.Saturation = -0.28 * v124 - v109 * 0.3;
        u3.Grade.Contrast = 0.08 * v124 + v109 * 0.12;
        u3.Grade.TintColor = Color3.new(1, 1, 1):Lerp(Color3_fromRGB_ret11, v124);
    end;
end;

local function prompt(p125, p126, p127) -- Line: 486
    -- upvalues: u3 (ref), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy)
    local Prompt = u3.Prompt;

    if not Prompt then
        return;
    end;

    local TweenService = game:GetService("TweenService");
    local UserInputService = game:GetService("UserInputService");
    Prompt.Word.Text = p125;
    Prompt.Echo.Text = p125;

    for _, v in ipairs({ Prompt.Word, Prompt.Echo }) do
        local v128 = v:FindFirstChildOfClass("UIGradient");

        if v128 then
            v128.Color = ColorSequence.new(Color3.fromRGB(255, 250, 240), Color3_fromRGB_ret4);
        end;
    end;

    Prompt.Key.Text.Text = string.upper(p126);
    Prompt.Key.Visible = UserInputService.KeyboardEnabled or not UserInputService.TouchEnabled;
    local X = Prompt.Word.TextBounds.X;
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p125;
    GetTextBoundsParams.Font = Prompt.Word.FontFace;
    GetTextBoundsParams.Size = Prompt.Word.TextSize;
    GetTextBoundsParams.Width = 1000;
    local GetTextBoundsAsync = game:GetService("TextService").GetTextBoundsAsync;
    local TextService = game:GetService("TextService");
    local success, result = pcall(GetTextBoundsAsync, TextService, GetTextBoundsParams);

    if success and result then
        X = result.X;
    end;

    local math_max_ret = math.max(90, X / 2 + 42);
    Prompt.Plate.Size = UDim2.fromOffset(math_max_ret * 2, 70);
    Prompt.Visible = true;
    Prompt.Pop.Scale = 1.35;
    TweenService:Create(Prompt.Pop, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    Prompt.Plate.ImageColor3 = Color3_fromRGB_ret4;
    TweenService:Create(Prompt.Plate, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
        ImageColor3 = Color3_fromRGB_ret5
    }):Play();
    Prompt.Echo.TextTransparency = 0.35;
    Prompt.Echo.Scale.Scale = 1;
    TweenService:Create(Prompt.Echo, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
        TextTransparency = 1
    }):Play();
    TweenService:Create(Prompt.Echo.Scale, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
        Scale = 1.6
    }):Play();
    u3.PromptUntil = math.max(u3.PromptUntil or 0, p127);
end;

local u221 = {
    Sweep = function(u129) -- Line: 529, Name: Sweep
        -- upvalues: u3 (ref), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), sound (copy), LocalPlayer (copy), prompt (copy), Tells (copy), puff (copy)
        local Tell = u3.Tell;
        local Vector3_new_ret = Vector3.new(u129.Width, 1.8, 1);
        local CFrame_new_ret = CFrame.new();
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret6;
        Part.Size = Vector3_new_ret;
        Part.CFrame = CFrame_new_ret;
        Part.Transparency = 1;
        Part.Parent = u3.Folder;
        Part.Material = Enum.Material.SmoothPlastic;
        local u130 = {};
        local CFrame_new_ret2 = CFrame.new();
        local Part2 = Instance.new("Part");
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.CastShadow = false;
        Part2.Material = Enum.Material.Neon;
        Part2.Color = Color3_fromRGB_ret3;
        Part2.Size = Vector3.new(0.5, 2.1, 1);
        Part2.CFrame = CFrame_new_ret2;
        Part2.Transparency = 1;
        Part2.Parent = u3.Folder;
        local CFrame_new_ret3 = CFrame.new();
        local Part3 = Instance.new("Part");
        Part3.Anchored = true;
        Part3.CanCollide = false;
        Part3.CanQuery = false;
        Part3.CanTouch = false;
        Part3.CastShadow = false;
        Part3.Material = Enum.Material.Neon;
        Part3.Color = Color3_fromRGB_ret3;
        Part3.Size = Vector3.new(0.5, 2.1, 1);
        Part3.CFrame = CFrame_new_ret3;
        Part3.Transparency = 1;
        Part3.Parent = u3.Folder;
        u130[1], u130[2] = Part2, Part3;
        local math_atan2_ret = math.atan2(-u129.Normal.Z, u129.Normal.X);
        local Vector3_new_ret2 = Vector3.new(-u129.Normal.Z, 0, u129.Normal.X);
        local v131 = -u129.Reach + u129.Width / 2;
        local v132 = u129.Normal * v131;
        local math_max_ret = math.max(0, u3.Radius * u3.Radius - v131 * v131);
        local v133 = v132 - Vector3_new_ret2 * (math.sqrt(math_max_ret) * 2) / 2;
        local v134 = u129.Normal * v131;
        local math_max_ret2 = math.max(0, u3.Radius * u3.Radius - v131 * v131);
        local u135 = Tell:Strip(v133, v134 + Vector3_new_ret2 * (math.sqrt(math_max_ret2) * 2) / 2, 0.6, Color3_fromRGB_ret4, 1, 0.02);
        local v136 = v131 + 6;
        local u137 = {};
        local u138 = 0;

        while v136 < u129.Reach - 4 do
            local math_max_ret3 = math.max(0, u3.Radius * u3.Radius - v136 * v136);
            local v139 = math.sqrt(math_max_ret3) * 2;

            if v139 > 8 then
                local v140 = {
                    S = v136,
                    Parts = {}
                };

                for _, v in ipairs({ -0.3, 0, 0.3 }) do
                    for _, v2 in ipairs(Tell:Chevron(u129.Normal * v136 + Vector3_new_ret2 * v * v139, u129.Normal, 3.2, Color3_fromRGB_ret3, 1, 0.03)) do
                        table.insert(v140.Parts, v2);
                    end;
                end;

                table.insert(u137, v140);
            end;

            v136 = v136 + 9;
        end;

        local task_delay = task.delay;
        local v141 = u129.HitAt - 0.35 - workspace:GetServerTimeNow();
        local math_max_ret3 = math.max(0, v141);
        local u142 = "LlUmbraRush";
        local u143 = 1;
        task_delay(math_max_ret3, function() -- Line: 86
            -- upvalues: u3 (ref), sound (ref), u142 (copy), u143 (copy)
            if u3 then
                sound(u142, u143);
            end;
        end);
        local u144 = false;

        local function place(p145, p146, p147) -- Line: 556
            -- upvalues: u3 (ref), u129 (copy), math_atan2_ret (copy)
            local math_max_ret4 = math.max(0, u3.Radius * u3.Radius - p146 * p146);
            local v148 = math.sqrt(math_max_ret4) * 2;

            if v148 < 1 then
                p145.Transparency = 1;

                return false;
            end;

            p145.Size = Vector3.new(p145.Size.X, p145.Size.Y, v148);
            local v149 = u129.Normal * p146 + Vector3.new(0, p147, 0);
            p145.CFrame = u3.Origin * CFrame.new(v149) * CFrame.Angles(0, math_atan2_ret, 0);

            return true;
        end;

        local function jumpCue(p150) -- Line: 566
            -- upvalues: u144 (ref), LocalPlayer (ref), u3 (ref), u129 (copy), Vector3_new_ret2 (copy), prompt (ref)
            if u144 then
                return;
            end;

            local Character = LocalPlayer.Character;
            local v151;

            if Character then
                v151 = Character:FindFirstChild("HumanoidRootPart");
            else
                v151 = Character;
            end;

            if not (Character and (Character:GetAttribute("Fallen") ~= true and v151)) then
                v151 = nil;
            end;

            if not v151 then
                return;
            end;

            local v152 = u3.Origin:PointToObjectSpace(v151.Position);
            local v153 = v152.X * u129.Normal.X + v152.Z * u129.Normal.Z;
            local math_abs_ret = math.abs(v152.X * Vector3_new_ret2.X + v152.Z * Vector3_new_ret2.Z);
            local math_max_ret4 = math.max(0, u3.Radius * u3.Radius - v153 * v153);

            if math.sqrt(math_max_ret4) * 2 / 2 + 2 < math_abs_ret then
                return;
            end;

            local v154 = u129.HitAt + u129.Travel * (v153 - u129.Width / 2 + u129.Reach) / (2 * u129.Reach);

            if v154 - 0.6 <= p150 and p150 <= v154 then
                u144 = true;
                prompt("Jump", "Space", v154 + 0.35);
            end;
        end;

        return function(p155) -- Line: 586
            -- upvalues: jumpCue (copy), u129 (copy), u135 (copy), u137 (copy), Tells (ref), Part (copy), u130 (copy), place (copy), u138 (ref), u3 (ref), puff (ref), Vector3_new_ret2 (copy)
            jumpCue(p155);

            if p155 < u129.HitAt then
                local math_clamp_ret = math.clamp((p155 - u129.At) / (u129.HitAt - u129.At), 0, 1);
                u135.Transparency = math.sin(p155 * 26) * 0.1 + 0.1;

                for i, v in ipairs(u137) do
                    Tells.SetAlpha(v.Parts, 1 - (math_clamp_ret * 0.6 + 0.25) * (1 - (p155 * 2.4 - i * 0.16) % 1));
                end;

                return false;
            end;

            if u135.Parent then
                u135:Destroy();
            end;

            local v156 = (p155 - u129.HitAt) / u129.Travel;

            if v156 > 1 then
                Part:Destroy();

                for _, v in ipairs(u130) do
                    v:Destroy();
                end;

                for _, v in ipairs(u137) do
                    Tells.Clear(v.Parts);
                end;

                return true;
            end;

            local v157 = -u129.Reach + 2 * u129.Reach * v156;

            for i, v in ipairs(u137) do
                if v.S < v157 + u129.Width / 2 then
                    Tells.Clear(v.Parts);
                else
                    Tells.SetAlpha(v.Parts, 1 - 0.85 * (1 - (p155 * 3 - i * 0.16) % 1));
                end;
            end;

            if place(Part, v157, 0.9) then
                Part.Transparency = 0.18;
            end;

            for i, v in ipairs(u130) do
                if place(v, v157 + (i == 1 and -1 or 1) * u129.Width / 2, 1.05) then
                    v.Transparency = 0.05;
                end;
            end;

            if u138 <= p155 then
                u138 = p155 + 0.07;
                local v158 = math.random() - 0.5;
                local math_max_ret4 = math.max(0, u3.Radius * u3.Radius - v157 * v157);
                local v159 = v158 * (math.sqrt(math_max_ret4) * 2) * 0.9;
                puff("HexSmoke", u3.Origin:PointToWorldSpace(u129.Normal * v157 + Vector3_new_ret2 * v159 + Vector3.new(0, 0.8, 0)), 1, 0.5);
            end;

            return false;
        end;
    end,

    Flare = function(u160) -- Line: 635, Name: Flare
        -- upvalues: Color3_fromRGB_ret2 (copy), u3 (ref), sound (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret (copy), ray (copy), puff (copy), Color3_fromRGB_ret7 (copy)
        local u161 = {};

        for i = 1, 28 do
            local CFrame_new_ret = CFrame.new();
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret2;
            Part.Size = Vector3.new(0.35, 0.25, 1.2);
            Part.CFrame = CFrame_new_ret;
            Part.Transparency = 1;
            Part.Parent = u3.Folder;
            u161[i] = Part;
            local _ = i;
        end;

        local task_delay = task.delay;
        local v162 = u160.At - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v162);
        local u163 = "VaelRuneMark";
        local u164 = 0.8;
        task_delay(math_max_ret, function() -- Line: 86
            -- upvalues: u3 (ref), sound (ref), u163 (copy), u164 (copy)
            if u3 then
                sound(u163, u164);
            end;
        end);
        local task_delay2 = task.delay;
        local v165 = u160.HitAt - 0.02 - workspace:GetServerTimeNow();
        local math_max_ret2 = math.max(0, v165);
        local u166 = "LlCoronaFlash";
        local u167 = 1;
        task_delay2(math_max_ret2, function() -- Line: 86
            -- upvalues: u3 (ref), sound (ref), u166 (copy), u167 (copy)
            if u3 then
                sound(u166, u167);
            end;
        end);
        local u174 = u3.Tell:Circle({
            Linger = 0.4,
            Centre = u160.Centre,
            Radius = u160.Radius,
            Colour = Color3_fromRGB_ret8,
            Fill = Color3_fromRGB_ret,
            Edge = Color3_fromRGB_ret2,
            Hot = Color3_fromRGB_ret2,
            At = u160.At,
            HitAt = u160.HitAt,

            OnHit = function() -- Line: 642, Name: OnHit
                -- upvalues: ray (ref), u160 (copy), u3 (ref), Color3_fromRGB_ret2 (ref), puff (ref), Color3_fromRGB_ret7 (ref)
                local v168 = u160;
                local v169 = v168 and v168.Caster or u3.Vael;
                local v170 = v169 and v169.Parent and v169:FindFirstChild("HumanoidRootPart");
                local v171;

                if v170 then
                    v171 = v170.Position + Vector3.new(0, 1.2, 0) + v170.CFrame.LookVector * 1.5;
                else
                    local Sun = u3.Sun;
                    local v172 = Sun and Sun.Parent and Sun:FindFirstChild("HumanoidRootPart");
                    local v173;

                    if v172 then
                        v173 = v172:FindFirstChild("LightOrb");
                    else
                        v173 = v172;
                    end;

                    if v173 then
                        v171 = v173.WorldPosition;
                    else
                        v171 = v172 and v172.Position or u3.Origin:PointToWorldSpace(Vector3.new(0, 26, -36));
                    end;
                end;

                ray(v171, u3.Origin:PointToWorldSpace(u160.Centre + Vector3.new(0, 0.3, 0)), Color3_fromRGB_ret2, 1.6, 0.35);
                puff("GazeFlare", u3.Origin:PointToWorldSpace(u160.Centre + Vector3.new(0, 1.5, 0)), 1, 1.4);
                puff("RuneShards", u3.Origin:PointToWorldSpace(u160.Centre + Vector3.new(0, 1, 0)), 16, 1.1, Color3_fromRGB_ret7);
            end
        });

        return function(p175) -- Line: 647
            -- upvalues: u160 (copy), u161 (copy), u3 (ref), u174 (copy)
            if p175 < u160.HitAt then
                local math_clamp_ret = math.clamp((p175 - u160.At) / (u160.HitAt - u160.At), 0, 1);
                local Radius = u160.Radius;
                local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
                local v176 = Radius * (2.2 - 1.2 * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2))) + 0.6;

                for i, v in ipairs(u161) do
                    local v177 = (i - 1) / #u161 * 2 * 3.141592653589793 + p175 * 1.5;
                    local Centre = u160.Centre;
                    local v178 = math.cos(v177) * v176;
                    local v179 = math.sin(v177) * v176;
                    local v180 = Centre + Vector3.new(v178, 0.4, v179);
                    v.CFrame = u3.Origin * CFrame.new(v180) * CFrame.Angles(0, -v177, 0);
                    v.Size = Vector3.new(math_clamp_ret * 0.35 + 0.3, 0.25, 6.283185307179586 * v176 / #u161 * 0.62);
                    v.Transparency = 0.15;
                end;
            elseif u161[1].Parent then
                for _, v in ipairs(u161) do
                    v:Destroy();
                end;
            end;

            return u174(p175);
        end;
    end,

    Chains = function(u181) -- Line: 664, Name: Chains
        -- upvalues: u3 (ref), Color3_fromRGB_ret4 (copy), sound (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy)
        local Tell = u3.Tell;
        local u182 = {};

        for i = 1, 8 do
            local CFrame_new_ret = CFrame.new();
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret4;
            Part.Size = Vector3.new(0.25, 0.08, 1.4);
            Part.CFrame = CFrame_new_ret;
            Part.Transparency = 1;
            Part.Parent = u3.Folder;
            u182[i] = Part;
            local _ = i;
        end;

        local task_delay = task.delay;
        local v183 = u181.At - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v183);
        local u184 = "VaelChains";
        local u185 = 0.5;
        task_delay(math_max_ret, function() -- Line: 86
            -- upvalues: u3 (ref), sound (ref), u184 (copy), u185 (copy)
            if u3 then
                sound(u184, u185);
            end;
        end);
        local u186 = Tell:Circle({
            Linger = 0.3,
            Centre = u181.Centre,
            Radius = u181.Radius,
            Colour = Color3_fromRGB_ret5,
            Fill = Color3_fromRGB_ret3,
            Edge = Color3_fromRGB_ret4,
            Hot = Color3_fromRGB_ret4,
            At = u181.At,
            HitAt = u181.HitAt
        });

        return function(p187) -- Line: 672
            -- upvalues: u181 (copy), u182 (copy), u3 (ref), u186 (copy)
            if p187 < u181.HitAt then
                for i, v in ipairs(u182) do
                    local v188 = (i - 1) / #u182 * 2 * 3.141592653589793 - p187 * 2.2;
                    local Centre = u181.Centre;
                    local v189 = u181.Radius + 1.1;
                    local v190 = math.cos(v188) * v189;
                    local v191 = math.sin(v188) * v189;
                    local v192 = Centre + Vector3.new(v190, 0.2, v191);
                    v.CFrame = u3.Origin * CFrame.new(v192) * CFrame.Angles(0, -v188, 0);
                    v.Transparency = 0.2;
                end;
            elseif u182[1].Parent then
                for _, v in ipairs(u182) do
                    v:Destroy();
                end;
            end;

            return u186(p187);
        end;
    end,

    Bolts = function(u193) -- Line: 686, Name: Bolts
        -- upvalues: u3 (ref), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret3 (copy), soundTemplate (copy), sound (copy), puff (copy), Color3_fromRGB_ret4 (copy), boltSpot (copy)
        local Tell = u3.Tell;
        local u194 = {};

        for i in ipairs(u193.Shots) do
            u194[i] = Tell:Orb({
                Shards = 2,
                Spin = 9,
                Trail = true,
                Shell = false,
                Light = false,
                Pulse = false,
                Size = u193.Size * 1.15,
                Core = Color3_fromRGB_ret9,
                Glow = Color3_fromRGB_ret3
            });
        end;

        local u195 = Tell:Orb({
            Size = 2.6,
            Shards = 6,
            Rings = 2,
            Spin = 7,
            Light = 14,
            Shell = false,
            Core = Color3_fromRGB_ret9,
            Glow = Color3_fromRGB_ret3
        });
        local u196 = false;
        u3.Popped[u193.Id] = u3.Popped[u193.Id] or {};
        local v197 = u193.At + (u193.HitAt - u193.At) * 0.5;
        local v198 = soundTemplate("VaelVolleyCast");
        local v199 = v197 - (v198 and v198:GetAttribute("Lead") or 0);
        local task_delay = task.delay;
        local v200 = v199 - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v200);
        local u201 = "VaelVolleyCast";
        local u202 = 1;
        task_delay(math_max_ret, function() -- Line: 86
            -- upvalues: u3 (ref), sound (ref), u201 (copy), u202 (copy)
            if u3 then
                sound(u201, u202);
            end;
        end);
        local task_delay2 = task.delay;
        local v203 = v197 - workspace:GetServerTimeNow();
        local math_max_ret2 = math.max(0, v203);
        local u204 = "VaelVolleyFly";
        local u205 = 1;
        task_delay2(math_max_ret2, function() -- Line: 86
            -- upvalues: u3 (ref), sound (ref), u204 (copy), u205 (copy)
            if u3 then
                sound(u204, u205);
            end;
        end);

        return function(p206) -- Line: 699
            -- upvalues: u193 (copy), u3 (ref), u195 (copy), u196 (ref), puff (ref), Color3_fromRGB_ret4 (ref), boltSpot (ref), u194 (copy)
            if p206 >= u193.HitAt then
                if not u196 then
                    u196 = true;
                    u195:Destroy();
                end;

                local v207 = p206 - u193.HitAt;
                local v208 = false;

                for i, v in ipairs(u193.Shots) do
                    local v209 = u194[i];

                    if not v209.Gone then
                        local v210 = boltSpot(u193, v, v207);
                        local v211;

                        if Vector3.new(v210.X, 0, v210.Z).Magnitude > u3.Radius + 1 then
                            v211 = v207 > 0.5;
                        else
                            v211 = false;
                        end;

                        if u3.Popped[u193.Id][i] or (v211 or u193.Life < v207) then
                            if u3.Popped[u193.Id][i] then
                                puff("RuneShards", v209.Core.Position, 8, 0.8, Color3_fromRGB_ret4);
                            end;

                            v209.Gone = true;
                            v209:Destroy();
                        else
                            v209:Place(u3.Origin * CFrame.new(v210), p206, 0, 1);
                            v208 = true;
                        end;
                    end;
                end;

                return not v208;
            end;

            local math_clamp_ret = math.clamp((p206 - u193.At) / (u193.HitAt - u193.At), 0, 1);
            local v212 = u193;
            local v213 = v212 and v212.Caster or u3.Vael;
            local v214 = v213 and v213.Parent and v213:FindFirstChild("HumanoidRootPart");
            local v215;

            if v214 then
                v215 = v214.Position + Vector3.new(0, 1.2, 0) + v214.CFrame.LookVector * 1.5;
            else
                local Sun = u3.Sun;
                local v216 = Sun and Sun.Parent and Sun:FindFirstChild("HumanoidRootPart");
                local v217;

                if v216 then
                    v217 = v216:FindFirstChild("LightOrb");
                else
                    v217 = v216;
                end;

                if v217 then
                    v215 = v217.WorldPosition;
                else
                    v215 = v216 and v216.Position or u3.Origin:PointToWorldSpace(Vector3.new(0, 26, -36));
                end;
            end;

            if math_clamp_ret < 0.5 then
                u195:Place(CFrame.new(v215), p206, 0, math_clamp_ret * 1.2 / 0.5 + 0.4);
            else
                if not u196 then
                    u196 = true;
                    u195:Destroy();
                    puff("RuneShards", v215, 10, 0.8, Color3_fromRGB_ret4);
                end;

                local math_clamp_ret2 = math.clamp((math_clamp_ret - 0.5) / 0.5, 0, 1);
                local v218 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);

                for i, v in ipairs(u193.Shots) do
                    local v219 = boltSpot(u193, v, 0);
                    local v220 = u3.Origin:PointToWorldSpace(v219);
                    u194[i]:Place(CFrame.new(v215:Lerp(v220, v218)), p206, 0, 1);
                end;
            end;

            return false;
        end;
    end
};

local function chain(p222) -- Line: 746
    -- upvalues: FX (copy), u3 (ref), Color3_fromRGB_ret3 (copy), puff (copy), sound (copy)
    local Hero = p222.Hero;

    if Hero then
        Hero = Hero:FindFirstChild("HumanoidRootPart");
    end;

    local v223 = FX:FindFirstChild("UnderRework") and FX.UnderRework:FindFirstChild("ChainBeam") or FX:FindFirstChild("Under") and FX.Under:FindFirstChild("ChainBeam");

    if not (Hero and v223) then
        return;
    end;

    local v224 = u3.Origin * CFrame.new(p222.Peg + Vector3.new(0, 1.2, 0));
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret3;
    Part.Size = Vector3.new(0.9, 2.4, 0.9);
    Part.CFrame = v224;
    Part.Transparency = 1;
    Part.Parent = u3.Folder;
    Part.Transparency = 0.1;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = Hero;
    local v225 = v223:Clone();
    v225.Attachment0 = Attachment;
    v225.Attachment1 = Attachment2;
    v225.Parent = Part;
    puff("ChainBits", Part.Position, 10, 1);
    sound("VaelChainSnap", 0.5);
    local task_delay = task.delay;
    local v226 = p222.Until - workspace:GetServerTimeNow();
    task_delay(math.max(0, v226), function() -- Line: 765
        -- upvalues: Attachment2 (copy), Part (copy), puff (ref)
        Attachment2:Destroy();

        if Part.Parent then
            puff("ChainBits", Part.Position, 8, 0.8);
            Part:Destroy();
        end;
    end);
end;

local function lookFrom(p227, p228) -- Line: 774
    -- upvalues: u3 (ref)
    return u3.Origin * CFrame.lookAt(p227, p228);
end;

local function sunSpot() -- Line: 778
    -- upvalues: u3 (ref)
    local Sun = u3.Sun;
    local v229 = Sun and Sun.Parent and Sun:FindFirstChild("HumanoidRootPart");

    if v229 then
        return u3.Origin:PointToObjectSpace(v229.Position);
    end;

    return u3.SunHome;
end;

local function playerFrame() -- Line: 787
    -- upvalues: LocalPlayer (copy), u3 (ref)
    local Character = LocalPlayer.Character;
    local v230;

    if Character then
        v230 = Character:FindFirstChild("HumanoidRootPart");
    else
        v230 = Character;
    end;

    if not (Character and (Character:GetAttribute("Fallen") ~= true and v230)) then
        v230 = nil;
    end;

    if not v230 then
        return u3.Origin * CFrame.lookAt(Vector3.new(0, 40, 66), Vector3.new(0, 0, 0));
    end;

    local v231 = u3.Origin:PointToObjectSpace(v230.Position);
    local v232 = v231 + Vector3.new(0, 1.5, 0) + Vector3.new(0, 0, 0);
    local v233 = (u3.SunHome - v231) * Vector3.new(1, 0, 1);

    return u3.Origin * CFrame.lookAt(v232 - ((v233.Magnitude > 4 and v233.Unit or Vector3.new(0, 0, -1)) * 0.9781476007338057 - Vector3.new(0, 0.20791169, 0)) * 12.5, v232);
end;

local function introFrame(p234) -- Line: 801
    -- upvalues: u3 (ref), playerFrame (copy)
    local Times = u3.Times;

    if p234 >= Times.Risen then
        if p234 < Times.Shown + 0.9 then
            local math_clamp_ret = math.clamp((p234 - Times.Risen) / (Times.Shown + 0.9 - Times.Risen), 0, 1);
            local v235 = (Vector3.new(-30, 30, 52)):Lerp(Vector3.new(0, 42, 54), math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

            return u3.Origin * CFrame.lookAt(v235, Vector3.new(0, 2, -6)), u3.Fov;
        end;

        if p234 >= Times.Control - 0.8 then
            local math_clamp_ret = math.clamp((p234 - Times.Control + 0.8) / 0.8, 0, 1);

            return (u3.Origin * CFrame.lookAt(Vector3.new(3, 6.5, 22), u3.SunHome)):Lerp(playerFrame(), math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), u3.Fov;
        end;

        local math_clamp_ret = math.clamp((p234 - Times.Shown - 0.9) / (Times.Control - 0.8 - Times.Shown - 0.9), 0, 1);
        local v236 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        local v237 = (Vector3.new(4, 7.5, 27)):Lerp(Vector3.new(3, 6.5, 22), v236);

        return u3.Origin * CFrame.lookAt(v237, u3.SunHome), u3.Fov - 3 * (1 - v236);
    end;

    local math_clamp_ret = math.clamp((p234 - Times.Start) / (Times.Risen - Times.Start), 0, 1);
    local v238 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    local v239 = (Vector3.new(0, 3, 30)):Lerp(Vector3.new(0, 4.5, 21), v238);
    local Sun = u3.Sun;
    local v240 = Sun and Sun.Parent and Sun:FindFirstChild("HumanoidRootPart");
    local v241;

    if v240 then
        v241 = u3.Origin:PointToObjectSpace(v240.Position);
    else
        v241 = u3.SunHome;
    end;

    return u3.Origin * CFrame.lookAt(v239, v241 + Vector3.new(0, 2, 0)), u3.Fov + 6 - 6 * v238;
end;

local function handCamera() -- Line: 817
    -- upvalues: u3 (ref), LocalPlayer (copy), playerFrame (copy)
    if u3.Handed then
        return;
    end;

    u3.Handed = true;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v242 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");
    u3.Zoom = u3.Zoom or LocalPlayer.CameraMaxZoomDistance;
    u3.MinZoom = u3.MinZoom or LocalPlayer.CameraMinZoomDistance;
    workspace_CurrentCamera.CFrame = playerFrame();
    workspace_CurrentCamera.FieldOfView = u3.Fov;
    LocalPlayer.CameraMinZoomDistance = 12.5;
    LocalPlayer.CameraMaxZoomDistance = 12.5;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;

    if v242 then
        workspace_CurrentCamera.CameraSubject = v242;
    end;

    task.delay(0.15, function() -- Line: 834
        -- upvalues: u3 (ref), LocalPlayer (ref)
        if u3 then
            LocalPlayer.CameraMinZoomDistance = u3.MinZoom;
            LocalPlayer.CameraMaxZoomDistance = u3.Zoom;
        end;
    end);
end;

local function reportHit(p243, p244) -- Line: 842
    local Remotes = game.ReplicatedStorage:FindFirstChild("Remotes");

    if Remotes then
        Remotes = Remotes:FindFirstChild("PlayerRequest");
    end;

    if Remotes then
        Remotes:FireServer("PhaseHit", p243, p244);
    end;
end;

local function checkHits(p245) -- Line: 850
    -- upvalues: u3 (ref), LocalPlayer (copy), RealTimeHits (copy)
    local Checks = u3.Checks;

    if not Checks or #Checks == 0 then
        return;
    end;

    local Character = LocalPlayer.Character;
    local v246;

    if Character then
        v246 = Character:FindFirstChild("HumanoidRootPart");
    else
        v246 = Character;
    end;

    if not (Character and (Character:GetAttribute("Fallen") ~= true and v246)) then
        v246 = nil;
    end;

    if v246 then
        v246 = u3.Origin:PointToObjectSpace(v246.Position);
    end;

    local v247 = {};

    for _, v in ipairs(Checks) do
        local Info = v.Info;

        if v246 then
            local v248;

            if Info.Hero == nil then
                v248 = false;
            else
                v248 = Info.Hero == LocalPlayer.Character;
            end;

            local v249, v250 = RealTimeHits.Light(Info, p245, v246, v.Memo, nil, u3.Popped[Info.Id], v248);

            if v249 then
                local Id = Info.Id;
                local Remotes = game.ReplicatedStorage:FindFirstChild("Remotes");

                if Remotes then
                    Remotes = Remotes:FindFirstChild("PlayerRequest");
                end;

                if Remotes then
                    Remotes:FireServer("PhaseHit", Id, v250);
                end;
            end;
        end;

        if not v.Memo.Done and p245 <= RealTimeHits.EndOf(Info) + 0.5 then
            table.insert(v247, v);
        end;
    end;

    u3.Checks = v247;
end;

local function step(p251) -- Line: 873
    -- upvalues: u3 (ref), checkHits (copy), wellVisuals (copy), updateWells (copy), introFrame (copy), handCamera (copy), LocalPlayer (copy)
    if not u3 then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local success, result = pcall(checkHits, ServerTimeNow);

    if not success then
        warn("[LightFX] hit check: " .. tostring(result));
    end;

    if os.clock() >= (u3.NextLink or 0) then
        u3.NextLink = os.clock() + 0.25;
        local success2, result2 = pcall(wellVisuals);

        if not success2 then
            warn("[LightFX] wells: " .. tostring(result2));
        end;
    end;

    local success2, result2 = pcall(updateWells, ServerTimeNow);

    if not (success2 or u3.WellWarned) then
        u3.WellWarned = true;
        warn("[LightFX] wells: " .. tostring(result2));
    end;

    if u3.PromptUntil and u3.PromptUntil < ServerTimeNow then
        u3.PromptUntil = nil;

        if u3.Prompt then
            u3.Prompt.Visible = false;
        end;
    end;

    local v252 = {};

    for _, v in ipairs(u3.Visuals) do
        local success3, result3 = pcall(v, ServerTimeNow);

        if success3 and not result3 then
            table.insert(v252, v);
        elseif not success3 then
            warn("[LightFX] " .. tostring(result3));
        end;
    end;

    u3.Visuals = v252;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v253 = (not u3.Shake or ServerTimeNow >= u3.Shake.Until) and 0 or u3.Shake.Size * (u3.Shake.Until - ServerTimeNow) / u3.Shake.Length;

    if ServerTimeNow < u3.Times.Control then
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        local v254, v255 = introFrame(ServerTimeNow);

        if v253 > 0 then
            v254 = v254 * CFrame.new((math.random() - 0.5) * v253, (math.random() - 0.5) * v253, 0);
        end;

        workspace_CurrentCamera.CFrame = v254;
        workspace_CurrentCamera.FieldOfView = v255;
    else
        if u3.Handed and workspace_CurrentCamera.CameraType ~= Enum.CameraType.Custom then
            u3.Handed = false;
        end;

        handCamera();
        local v256 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

        if v256 then
            if v253 > 0 then
                local v257 = (math.random() - 0.5) * v253;
                local v258 = (math.random() - 0.5) * v253;
                v256.CameraOffset = Vector3.new(0, 0, 0) + Vector3.new(v257, v258, 0);
            elseif v256.CameraOffset ~= Vector3.new(0, 0, 0) then
                v256.CameraOffset = Vector3.new(0, 0, 0);
            end;
        end;
    end;

    if not (u3.Downed or (not LocalPlayer.Character or LocalPlayer.Character:GetAttribute("Fallen") ~= true)) then
        u3.Downed = true;
        local LockControls = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).LockControls;
        local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
        pcall(LockControls, ClientHandler, true);
    end;
end;

local function begin(p259, u260) -- Line: 943
    -- upvalues: u3 (ref), u1 (copy), Lighting (copy), Tells (copy), LocalPlayer (copy), wellVisuals (copy), hud (copy), RunService (copy), step (copy)
    if u3 then
        u1.Cleanup();
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "LightFX";
    Folder.Parent = workspace;
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "LastLightWarn";
    ColorCorrectionEffect.Parent = Lighting;
    u3 = {
        Folder = Folder,
        Origin = u260.Origin,
        Times = u260.Times,
        Sun = u260.Sun,
        Model = u260.Model,
        WellInfo = u260.Wells or {},
        Radius = u260.Radius or 46,
        WellSize = u260.WellSize or 4,
        KnotHeight = u260.KnotHeight or 13,
        Visuals = {},
        Popped = {},
        Checks = {},
        Fx = p259,
        Fov = workspace.CurrentCamera.FieldOfView,
        Grade = ColorCorrectionEffect,
        SunHome = u260.SunHome or Vector3.new(0, 14, -36),
        Vael = u260.Vael,
        WellRadius = u260.WellRadius or 22,
        Tell = Tells.new(Folder, u260.Origin)
    };
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "LastLightHud";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 20;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local HexCueTemplate = game.ReplicatedStorage.Storage.UI:FindFirstChild("HexCueTemplate");

    if HexCueTemplate then
        local v261 = HexCueTemplate:Clone();
        v261.Name = "Prompt";
        v261.Visible = false;
        v261.Parent = ScreenGui;
        u3.Prompt = v261;
    end;

    u3.Hud = ScreenGui;
    wellVisuals();
    hud(true);
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("MainUI");
    end;

    local u262 = PlayerGui and (PlayerGui:FindFirstChild("UI") and PlayerGui.UI:FindFirstChild("Game")) and PlayerGui.UI.Game:FindFirstChild("Deck");

    if u262 then
        u262 = u262:FindFirstChild("Vitals");
    end;

    if u262 and (u262:IsA("GuiObject") and u262.Visible) then
        u262.Visible = false;
        u3.Vitals = u262;
        local task_delay = task.delay;
        local v263 = u260.Times.Control - workspace:GetServerTimeNow();
        task_delay(math.max(0, v263), function() -- Line: 998
            -- upvalues: u3 (ref), u262 (copy)
            if u3 and u3.Vitals == u262 then
                u262.Visible = true;
                u3.Vitals = nil;
            end;
        end);
    end;

    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    pcall(ClientHandler.LockControls, ClientHandler, true);
    pcall(ClientHandler.SetStageHold, ClientHandler, true);
    RunService:BindToRenderStep("LastLightCamera", Enum.RenderPriority.Camera.Value + 2, step);
    task.spawn(function() -- Line: 1009
        -- upvalues: u3 (ref), u260 (copy), ClientHandler (copy)
        while u3 and workspace:GetServerTimeNow() < u260.Times.Control do
            task.wait(0.05);
        end;

        if u3 and not u3.Downed then
            pcall(ClientHandler.LockControls, ClientHandler, false);
        end;
    end);
end;

local u264 = 0;

local function leave(u265, u266) -- Line: 1022
    -- upvalues: u1 (copy), LocalPlayer (copy)
    u1.Cleanup();
    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    task.spawn(function() -- Line: 1025
        -- upvalues: ClientHandler (copy), u265 (copy), u266 (copy), LocalPlayer (ref)
        task.wait(0.2);
        pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);
        task.wait(u265 and 3.2 or (u266 and 0.35 or 0.15));
        local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

        if UIHandler then
            local u267 = false;
            task.spawn(function() -- Line: 199
                -- upvalues: UIHandler (copy), u267 (copy)
                pcall(UIHandler.HandleTransitionFade, UIHandler, u267);
            end);
        end;
    end);
end;

function u1.Handle(p268, p269, u270) -- Line: 1033
    -- upvalues: u264 (ref), begin (copy), LocalPlayer (copy), u1 (copy), u3 (ref), puff (copy), Color3_fromRGB_ret (copy), sound (copy), u221 (copy), chain (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret7 (copy)
    if p269 == "Intro" then
        u264 = u264 + 1;
        begin(p268, u270);

        return;
    end;

    if p269 == "Cover" then
        local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

        if UIHandler then
            local u271 = true;
            task.spawn(function() -- Line: 199
                -- upvalues: UIHandler (copy), u271 (copy)
                pcall(UIHandler.HandleTransitionFade, UIHandler, u271);
            end);
        end;

        u264 = u264 + 1;
        local u272 = u264;
        task.delay(6, function() -- Line: 1042
            -- upvalues: u264 (ref), u272 (copy), u1 (ref), LocalPlayer (ref)
            if u264 == u272 then
                warn("[LightFX] no Exit after Cover, lifting");
                u1.Cleanup();
                local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
                local u273 = false;
                local u274 = false;
                task.spawn(function() -- Line: 1025
                    -- upvalues: ClientHandler (copy), u273 (copy), u274 (copy), LocalPlayer (ref)
                    task.wait(0.2);
                    pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);
                    task.wait(u273 and 3.2 or (u274 and 0.35 or 0.15));
                    local UIHandler2 = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

                    if UIHandler2 then
                        local u275 = false;
                        task.spawn(function() -- Line: 199
                            -- upvalues: UIHandler2 (copy), u275 (copy)
                            pcall(UIHandler2.HandleTransitionFade, UIHandler2, u275);
                        end);
                    end;
                end);
            end;
        end);

        return;
    end;

    if p269 == "Exit" then
        u264 = u264 + 1;
        local u276;

        if u270 then
            u276 = u270.Won;
        else
            u276 = u270;
        end;

        if u270 then
            u270 = u270.Crash;
        end;

        u1.Cleanup();
        local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
        task.spawn(function() -- Line: 1025
            -- upvalues: ClientHandler (copy), u276 (copy), u270 (copy), LocalPlayer (ref)
            task.wait(0.2);
            pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);
            task.wait(u276 and 3.2 or (u270 and 0.35 or 0.15));
            local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

            if UIHandler then
                local u277 = false;
                task.spawn(function() -- Line: 199
                    -- upvalues: UIHandler (copy), u277 (copy)
                    pcall(UIHandler.HandleTransitionFade, UIHandler, u277);
                end);
            end;
        end);

        return;
    end;

    if not u3 then
        return;
    end;

    if p269 ~= "Shown" then
        if p269 == "Hazard" then
            if type(u270.Id) == "number" and type(u270.HitAt) == "number" then
                table.insert(u3.Checks, {
                    Info = u270,
                    Memo = {}
                });
            end;

            local v278 = u221[u270.Kind];

            if v278 then
                local success, result = pcall(v278, u270);

                if success and result then
                    table.insert(u3.Visuals, result);

                    return;
                end;

                if not success then
                    warn("[LightFX] draw " .. tostring(u270.Kind) .. ": " .. tostring(result));

                    return;
                end;
            end;
        else
            if p269 == "Orbit" then
                u3.Orbit = u270;

                return;
            end;

            if p269 == "Pop" then
                u3.Popped[u270.Id] = u3.Popped[u270.Id] or {};
                u3.Popped[u270.Id][u270.Shot] = true;
                sound("VaelBoltImpact", 0.6);

                return;
            end;

            if p269 == "Chained" then
                chain(u270);

                return;
            end;

            if p269 == "Burn" then
                local v279 = nil;

                for _, v in ipairs(u3.Wells or {}) do
                    if v.Index == u270.Index then
                        v279 = v;
                    end;
                end;

                if v279 then
                    puff("GazeFlare", v279.Knot.Position, 1, 1.6);
                    puff("Mote", v279.Knot.Position, 30, 1.2, Color3_fromRGB_ret2);
                    puff("DustRing", u3.Origin:PointToWorldSpace(v279.Centre + Vector3.new(0, 0.6, 0)), 1, 0.8, Color3_fromRGB_ret);
                end;

                if typeof(u270.Feed) == "Vector3" then
                    puff("RuneShards", u270.Feed, 18, 1.2, Color3_fromRGB_ret4);
                    puff("HexBurst", u270.Feed, 1, 1);
                end;

                u3.Shake = {
                    Length = 0.4,
                    Size = u270.Last and 1.2 or 0.8,
                    Until = workspace:GetServerTimeNow() + 0.4
                };

                return;
            end;

            if p269 == "Fed" then
                local Vael = u3.Vael;
                local v280 = Vael and Vael.Parent and Vael:FindFirstChild("HumanoidRootPart");
                local v281;

                if v280 then
                    v281 = v280.Position + Vector3.new(0, 1.2, 0) + v280.CFrame.LookVector * 1.5;
                else
                    local Sun = u3.Sun;
                    local v282 = Sun and Sun.Parent and Sun:FindFirstChild("HumanoidRootPart");
                    local v283;

                    if v282 then
                        v283 = v282:FindFirstChild("LightOrb");
                    else
                        v283 = v282;
                    end;

                    if v283 then
                        v281 = v283.WorldPosition;
                    else
                        v281 = v282 and v282.Position or u3.Origin:PointToWorldSpace(Vector3.new(0, 26, -36));
                    end;
                end;

                puff("HexBurst", v281, 1, 1.6);
                puff("Mote", v281, 30, 1.2, Color3_fromRGB_ret3);
                sound("VaelChains", 0.5);

                return;
            end;

            if p269 == "Crash" then
                if typeof(u270.Shield) == "Vector3" then
                    puff("RuneShards", u270.Shield, 40, 1.6, Color3_fromRGB_ret4);
                    puff("GazeFlare", u270.Shield, 1, 2);
                    puff("HexBurst", u270.Shield, 1, 1.8);
                end;

                sound("VaelChainSnap", 0.9);
                u3.Shake = {
                    Size = 0.9,
                    Length = 0.4,
                    Until = workspace:GetServerTimeNow() + 0.4
                };

                return;
            end;

            if p269 == "Landed" then
                if typeof(u270.Point) == "Vector3" then
                    puff("DustRing", u270.Point - Vector3.new(0, 2.5, 0), 1, 1.4, Color3_fromRGB_ret7);
                    puff("HexSmoke", u270.Point - Vector3.new(0, 2, 0), 6, 1.4);
                end;

                sound("VaelBoltImpact", 1);
                u3.Shake = {
                    Size = 1.6,
                    Length = 0.5,
                    Until = workspace:GetServerTimeNow() + 0.5
                };

                return;
            end;

            if p269 == "Warn" then
                u3.Warn = {
                    At = u270.At,
                    Hit = u270.Hit
                };

                return;
            end;

            if p269 == "Totality" then
                u3.Shake = {
                    Size = 0.6,
                    Length = 0.4,
                    Until = workspace:GetServerTimeNow() + 0.4
                };

                return;
            end;

            if p269 == "Hit" then
                if u270.Hero == LocalPlayer.Character then
                    u3.Shake = {
                        Length = 0.25,
                        Size = u270.Kind == "Totality" and 1.2 or 0.45,
                        Until = workspace:GetServerTimeNow() + 0.25
                    };

                    return;
                end;
            elseif p269 == "Collapse" then
                u3.Shown = false;
            end;
        end;

        return;
    end;

    u3.Shown = true;

    for _, v in ipairs(u3.Wells or {}) do
        puff("HexBurst", v.Knot.Position, 1, 1.2);
        puff("RuneShards", v.Knot.Position, 12, 1);
        puff("Mote", u3.Origin:PointToWorldSpace(v.Centre + Vector3.new(0, 1, 0)), 20, 1, Color3_fromRGB_ret);
    end;

    sound("VaelChains", 0.7);
    u3.Shake = {
        Size = 0.5,
        Length = 0.35,
        Until = workspace:GetServerTimeNow() + 0.35
    };
end;

function u1.Cleanup() -- Line: 1136
    -- upvalues: RunService (copy), u3 (ref), LocalPlayer (copy), hud (copy)
    pcall(function() -- Line: 1137
        -- upvalues: RunService (ref)
        RunService:UnbindFromRenderStep("LastLightCamera");
    end);
    local v284 = u3 and u3.Fov or 70;

    if u3 then
        if u3.Zoom then
            LocalPlayer.CameraMaxZoomDistance = u3.Zoom;
        end;

        if u3.MinZoom then
            LocalPlayer.CameraMinZoomDistance = u3.MinZoom;
        end;

        local v285 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

        if v285 then
            v285.CameraOffset = Vector3.new(0, 0, 0);
        end;

        if u3.Vitals then
            u3.Vitals.Visible = true;
        end;

        u3.Folder:Destroy();

        if u3.Hud then
            u3.Hud:Destroy();
        end;

        if u3.Grade then
            u3.Grade:Destroy();
        end;

        u3 = nil;
    end;

    workspace.CurrentCamera.FieldOfView = v284;
    hud(false);
    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    pcall(ClientHandler.SetStageHold, ClientHandler, false);
    pcall(ClientHandler.LockControls, ClientHandler, true);
end;

return u1;
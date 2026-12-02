-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Lighting = game:GetService("Lighting");
local Debris = game:GetService("Debris");
local LightningBolt = require(ReplicatedStorage.Classes.LightningBolt);
local FX = ReplicatedStorage.Storage.FX;
local LocalPlayer = Players.LocalPlayer;
local Color3_fromRGB_ret = Color3.fromRGB(255, 208, 58);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 244, 196);
local Color3_fromRGB_ret3 = Color3.fromRGB(34, 30, 26);
local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3_fromRGB_ret2), ColorSequenceKeypoint.new(0.5, Color3_fromRGB_ret), ColorSequenceKeypoint.new(1, Color3_fromRGB_ret2) });
local v1 = {};

local function folder() -- Line: 24
    local StormbreakFX = workspace:FindFirstChild("StormbreakFX");

    if not StormbreakFX then
        StormbreakFX = Instance.new("Folder");
        StormbreakFX.Name = "StormbreakFX";
        StormbreakFX.Archivable = false;
        StormbreakFX.Parent = workspace;
    end;

    return StormbreakFX;
end;

local function anchor(p2) -- Line: 35
    local Part = Instance.new("Part");
    Part.Name = "StormHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p2);
    local StormbreakFX = workspace:FindFirstChild("StormbreakFX");

    if not StormbreakFX then
        StormbreakFX = Instance.new("Folder");
        StormbreakFX.Name = "StormbreakFX";
        StormbreakFX.Archivable = false;
        StormbreakFX.Parent = workspace;
    end;

    Part.Parent = StormbreakFX;

    return Part;
end;

local function sound(p3, p4, p5, p6) -- Line: 46
    -- upvalues: FX (copy), Debris (copy)
    local v7 = FX.Sounds:FindFirstChild(p3);

    if not v7 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "StormHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p4);
    local StormbreakFX = workspace:FindFirstChild("StormbreakFX");

    if not StormbreakFX then
        StormbreakFX = Instance.new("Folder");
        StormbreakFX.Name = "StormbreakFX";
        StormbreakFX.Archivable = false;
        StormbreakFX.Parent = workspace;
    end;

    Part.Parent = StormbreakFX;
    local v8 = v7:Clone();
    v8.Volume = v8.Volume * (p5 or 1);
    v8.PlaybackSpeed = v8.PlaybackSpeed * (p6 or 1);
    v8.RollOffMaxDistance = math.max(v8.RollOffMaxDistance, 260);
    v8.Parent = Part;
    v8:Play();
    Debris:AddItem(Part, v8.TimeLength / v8.PlaybackSpeed + 1);
end;

local function scaled(p9, p10) -- Line: 59
    local v11 = {};

    for _, v in p9.Keypoints do
        table.insert(v11, NumberSequenceKeypoint.new(v.Time, v.Value * p10, v.Envelope * p10));
    end;

    return NumberSequence.new(v11);
end;

local function piece(p12, p13, p14, p15) -- Line: 67
    -- upvalues: FX (copy), scaled (copy), Debris (copy)
    local v16 = FX:FindFirstChild("Storm") and FX.Storm:FindFirstChild(p12);

    if not v16 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "StormHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p13);
    local StormbreakFX = workspace:FindFirstChild("StormbreakFX");

    if not StormbreakFX then
        StormbreakFX = Instance.new("Folder");
        StormbreakFX.Name = "StormbreakFX";
        StormbreakFX.Archivable = false;
        StormbreakFX.Parent = workspace;
    end;

    Part.Parent = StormbreakFX;
    local v17 = v16:Clone();
    v17.Parent = Part;
    local v18 = 0;

    for _, descendant in v17:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            if p15 and not p15[descendant.Name] then
                descendant:Destroy();
            else
                descendant.Size = scaled(descendant.Size, p14);
                descendant.Speed = NumberRange.new(descendant.Speed.Min * p14, descendant.Speed.Max * p14);
                descendant.Acceleration = descendant.Acceleration * p14;
                local u19 = descendant:GetAttribute("EmitCount") or 1;
                local v20 = descendant:GetAttribute("EmitDelay") or 0;
                v18 = math.max(v18, v20 + descendant.Lifetime.Max);
                task.delay(v20, function() -- Line: 86
                    -- upvalues: descendant (copy), u19 (copy)
                    if descendant.Parent then
                        descendant:Emit(u19);
                    end;
                end);
            end;
        end;
    end;

    Debris:AddItem(Part, v18 + 1);
end;

local function bolt(p21, p22, p23, p24, p25) -- Line: 96
    -- upvalues: LightningBolt (copy), ColorSequence_new_ret (copy)
    local v26 = p22 - p21;

    if v26.Magnitude >= 0.05 then
        local Unit = v26.Unit;
        local new = LightningBolt.new;
        local math_floor_ret = math.floor(v26.Magnitude * 0.6);
        local v27 = new({
            WorldPosition = p21,
            WorldAxis = Unit
        }, {
            WorldPosition = p22,
            WorldAxis = Unit
        }, (math.clamp(math_floor_ret, 8, 40)));
        v27.Color = ColorSequence_new_ret;
        v27.Thickness = p23;
        v27.MinRadius = 0;
        v27.MaxRadius = p25;
        v27.Frequency = 2;
        v27.AnimationSpeed = 9;
        v27.MinThicknessMultiplier = 0.4;
        v27.MaxThicknessMultiplier = 1;
        v27.FadeLength = 0.3;
        v27.PulseLength = 1.2;
        v27.PulseSpeed = 1.2 / math.max(0.05, p24);

        return v27;
    end;
end;

local function glow(p28, p29, p30) -- Line: 113
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), TweenService (copy), Debris (copy)
    local Part = Instance.new("Part");
    Part.Shape = Enum.PartType.Ball;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret2;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(1, 1, 1) * p29;
    Part.Transparency = 0.15;
    Part.CFrame = CFrame.new(p28);
    local StormbreakFX = workspace:FindFirstChild("StormbreakFX");

    if not StormbreakFX then
        StormbreakFX = Instance.new("Folder");
        StormbreakFX.Name = "StormbreakFX";
        StormbreakFX.Archivable = false;
        StormbreakFX.Parent = workspace;
    end;

    Part.Parent = StormbreakFX;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 60;
    PointLight.Brightness = 6;
    PointLight.Parent = Part;
    TweenService:Create(Part, TweenInfo.new(p30, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(1, 1, 1) * p29 * 1.8
    }):Play();
    TweenService:Create(PointLight, TweenInfo.new(p30 * 2.5), {
        Brightness = 0
    }):Play();
    Debris:AddItem(Part, p30 * 2.5 + 0.2);
end;

local function skyFlash(p31) -- Line: 133
    -- upvalues: Lighting (copy), TweenService (copy), Debris (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera or (workspace_CurrentCamera.CFrame.Position - p31).Magnitude > 160 then
        return;
    end;

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "StormbreakFlash";
    ColorCorrectionEffect.Brightness = 0.22;
    ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 248, 226);
    ColorCorrectionEffect.Parent = Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    Debris:AddItem(ColorCorrectionEffect, 0.5);
end;

local function ring(p32, p33, p34) -- Line: 145
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), TweenService (copy)
    local Part = Instance.new("Part");
    Part.Name = "StrikeRing";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.06, p33 * 2, p33 * 2);
    Part.CFrame = CFrame.new(p32 + Vector3.new(0, 0.08, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part.Transparency = 0.55;
    local StormbreakFX = workspace:FindFirstChild("StormbreakFX");

    if not StormbreakFX then
        StormbreakFX = Instance.new("Folder");
        StormbreakFX.Name = "StormbreakFX";
        StormbreakFX.Archivable = false;
        StormbreakFX.Parent = workspace;
    end;

    Part.Parent = StormbreakFX;
    local v35 = Part:Clone();
    v35.Name = "StrikeFill";
    v35.Color = Color3_fromRGB_ret2;
    v35.Size = Vector3.new(0.07, 0.4, 0.4);
    v35.Transparency = 0.6;
    local StormbreakFX2 = workspace:FindFirstChild("StormbreakFX");

    if not StormbreakFX2 then
        StormbreakFX2 = Instance.new("Folder");
        StormbreakFX2.Name = "StormbreakFX";
        StormbreakFX2.Archivable = false;
        StormbreakFX2.Parent = workspace;
    end;

    v35.Parent = StormbreakFX2;
    local v36 = Part:Clone();
    v36.Name = "StrikeHole";
    v36.Material = Enum.Material.SmoothPlastic;
    v36.Color = Color3_fromRGB_ret3;
    v36.Size = Vector3.new(0.065, p33 * 2 - 0.8, p33 * 2 - 0.8);
    v36.Transparency = 0.35;
    local StormbreakFX3 = workspace:FindFirstChild("StormbreakFX");

    if not StormbreakFX3 then
        StormbreakFX3 = Instance.new("Folder");
        StormbreakFX3.Name = "StormbreakFX";
        StormbreakFX3.Archivable = false;
        StormbreakFX3.Parent = workspace;
    end;

    v36.Parent = StormbreakFX3;
    TweenService:Create(v35, TweenInfo.new(p34, Enum.EasingStyle.Linear), {
        Transparency = 0.42,
        Size = Vector3.new(0.07, p33 * 2 - 0.8, p33 * 2 - 0.8)
    }):Play();
    TweenService:Create(Part, TweenInfo.new(p34 * 0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Transparency = 0.15
    }):Play();

    return { Part, v35, v36 };
end;

local function scorch(p37, p38) -- Line: 174
    -- upvalues: Color3_fromRGB_ret3 (copy), TweenService (copy), Debris (copy)
    local Part = Instance.new("Part");
    Part.Name = "StrikeScorch";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Material = Enum.Material.Basalt;
    Part.Color = Color3_fromRGB_ret3;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.05, p38 * 1.1, p38 * 1.1);
    Part.CFrame = CFrame.new(p37 + Vector3.new(0, 0.06, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part.Transparency = 0.2;
    local StormbreakFX = workspace:FindFirstChild("StormbreakFX");

    if not StormbreakFX then
        StormbreakFX = Instance.new("Folder");
        StormbreakFX.Name = "StormbreakFX";
        StormbreakFX.Archivable = false;
        StormbreakFX.Parent = workspace;
    end;

    Part.Parent = StormbreakFX;
    task.delay(4, function() -- Line: 185
        -- upvalues: TweenService (ref), Part (copy)
        TweenService:Create(Part, TweenInfo.new(3), {
            Transparency = 1
        }):Play();
    end);
    Debris:AddItem(Part, 7.5);
end;

local function crackle(p39, p40, p41) -- Line: 191
    -- upvalues: bolt (copy)
    local v42 = {};

    for _, child in p39:GetChildren() do
        if child:IsA("BasePart") and (child.Transparency < 0.9 and child.Name ~= "HumanoidRootPart") then
            table.insert(v42, child);
        end;
    end;

    if #v42 == 0 then
        return;
    end;

    for i = 1, p40 do
        local v43 = v42[math.random(1, #v42)];
        local Position = (v43.CFrame * CFrame.new((math.random() - 0.5) * v43.Size.X, (math.random() - 0.5) * v43.Size.Y, (math.random() - 0.5) * v43.Size.Z)).Position;
        local v44 = math.random() - 0.5;
        local v45 = math.random() - 0.3;
        local v46 = math.random() - 0.5;
        bolt(Position, Position + Vector3.new(v44, v45, v46).Unit * (p41 * (0.5 + math.random() * 0.5)), 0.08, 0.12, p41 * 0.25);
        local _ = i;
    end;
end;

function v1.StormbreakStrike(u47, p48, p49) -- Line: 207
    -- upvalues: ring (copy), sound (copy), bolt (copy), glow (copy), piece (copy), scorch (copy), skyFlash (copy)
    if typeof(u47) ~= "Vector3" then
        return;
    end;

    local u50 = p48 or 8;
    local v51 = p49 or 1.2;
    local u52 = ring(u47, u50, v51);
    sound("StormCharge", u47, 0.9);
    task.delay(math.max(0, v51 - 0.25), function() -- Line: 213
        -- upvalues: u47 (copy), bolt (ref)
        local v53 = (math.random() - 0.5) * 10;
        local v54 = (math.random() - 0.5) * 10;
        bolt(u47 + Vector3.new(v53, 90, v54), u47 + Vector3.new(0, 6, 0), 0.25, 0.25, 2);
    end);
    task.delay(v51, function() -- Line: 217
        -- upvalues: u52 (copy), u47 (copy), bolt (ref), u50 (ref), glow (ref), piece (ref), scorch (ref), skyFlash (ref), sound (ref)
        for _, v in u52 do
            v:Destroy();
        end;

        local v55 = (math.random() - 0.5) * 8;
        local v56 = (math.random() - 0.5) * 8;
        local v57 = u47 + Vector3.new(v55, 90, v56);
        bolt(v57, u47, 1.1, 0.35, 4);
        bolt(v57, u47, 0.35, 0.28, 2);

        for i = 1, 3 do
            local v58 = v57:Lerp(u47, 0.35 + math.random() * 0.4);
            local v59 = (math.random() - 0.5) * 24;
            local v60 = -math.random() * 18;
            local v61 = (math.random() - 0.5) * 24;
            bolt(v58, v58 + Vector3.new(v59, v60, v61), 0.2, 0.22, 1.5);
            local _ = i;
        end;

        for i = 1, 4 do
            local v62 = math.random() * 3.141592653589793 * 2;
            local v63 = math.cos(v62) * u50;
            local v64 = math.sin(v62) * u50;
            bolt(u47 + Vector3.new(0, 0.3, 0), u47 + Vector3.new(v63, 0.2, v64), 0.14, 0.2, 1);
            local _ = i;
        end;

        glow(u47 + Vector3.new(0, 2, 0), 4, 0.18);
        piece("Strike", u47, 0.9);
        piece("Burst", u47, 0.4, {
            spex = true,
            Flashhhh = true,
            ["4g"] = true,
            lightningstuffs = true,
            rocks = true,
            smoke2 = true,
            ["3"] = true
        });
        scorch(u47, u50);
        skyFlash(u47);
        sound("StormStrike", u47, 1.2);
        sound("StormThunder", u47, 0.8, 0.9 + math.random() * 0.15);
    end);
end;

function v1.StormbreakDoor(u65, u66, p67, p68) -- Line: 243
    -- upvalues: sound (copy), bolt (copy), glow (copy), piece (copy), skyFlash (copy), FX (copy), Debris (copy)
    if typeof(u65) ~= "Vector3" or typeof(u66) ~= "Vector3" then
        return;
    end;

    sound("StormCharge", u65, 1.2, 0.8);
    local u69 = p68 or 3;
    local v70 = p67 or 0.9;

    for i = 1, 3 do
        task.delay((i - 1) * 0.12, function() -- Line: 249
            -- upvalues: u65 (copy), bolt (ref), i (copy)
            local v71 = (math.random() - 0.5) * 12;
            local v72 = (math.random() - 0.5) * 12;
            bolt(u65 + Vector3.new(v71, 90, v72), u65, i == 1 and 1.4 or 0.4, 0.4, 4);
        end);
        local _ = i;
    end;

    glow(u65, 5, 0.25);
    piece("Strike", u65, 1);
    skyFlash(u65);
    sound("StormStrike", u65, 1.4);
    sound("StormThunder", u65, 1.1, 0.85);
    task.delay(v70 * 0.5, function() -- Line: 259
        -- upvalues: bolt (ref), u65 (copy), u66 (copy), glow (ref), piece (ref)
        bolt(u65, u66, 0.7, 0.4, 5);
        bolt(u65, u66, 0.25, 0.3, 3);
        glow(u66, 3, 0.2);
        piece("Burst", u66, 0.35, {
            spex = true,
            Flashhhh = true,
            ["4g"] = true,
            lightningstuffs = true,
            rocks = true,
            smoke2 = true
        });
    end);
    task.delay(v70, function() -- Line: 265
        -- upvalues: sound (ref), u66 (copy), FX (ref), u69 (ref), Debris (ref)
        sound("StormSpireOpen", u66, 1.2);

        if FX.Sounds.StormSpireOpen:GetAttribute("StandIn") then
            sound("CaveRumble", u66, 1, 0.9);
        end;

        local v73 = FX:FindFirstChild("Combat") and FX.Combat:FindFirstChild("DodgeDust");
        local v74 = os.clock() + u69;

        while os.clock() < v74 do
            if v73 then
                local v75 = v73:Clone();
                v75.Parent = workspace.Terrain;
                local v76 = (math.random() - 0.5) * 14;
                local v77 = -5 + math.random() * 2;
                local v78 = (math.random() - 0.5) * 3;
                v75.WorldPosition = u66 + Vector3.new(v76, v77, v78);

                for _, descendant in v75:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") then
                        local v79 = (descendant:GetAttribute("EmitCount") or 8) * 1.5;
                        local math_round_ret = math.round(v79);
                        descendant:Emit((math.max(1, math_round_ret)));
                    end;
                end;

                Debris:AddItem(v75, 3);
            end;

            task.wait(0.2);
        end;
    end);
end;

function v1.StormbreakDraw(u80, p81, p82) -- Line: 289
    -- upvalues: sound (copy), LocalPlayer (copy), TweenService (copy), Debris (copy), bolt (copy), skyFlash (copy)
    if typeof(u80) ~= "Instance" or not u80:IsA("BasePart") then
        return;
    end;

    local u83 = p81 or 0.45;
    local u84 = p82 or 1.8;
    sound("StormReload", u80.Position, 1, 0.9);
    task.delay(u83, function() -- Line: 294
        -- upvalues: u80 (copy), LocalPlayer (ref), TweenService (ref), sound (ref), u84 (ref), u83 (ref), Debris (ref), bolt (ref), skyFlash (ref)
        if not u80.Parent then
            return;
        end;

        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "DrawCall";
        BillboardGui.Adornee = u80;
        BillboardGui.AlwaysOnTop = true;
        BillboardGui.LightInfluence = 0;
        BillboardGui.Size = UDim2.fromScale(10, 3.2);
        BillboardGui.StudsOffset = Vector3.new(0, 3.2, 0);
        BillboardGui.MaxDistance = 400;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel.Position = UDim2.fromScale(0.5, 0.5);
        TextLabel.Size = UDim2.fromScale(0.4, 0.4);
        TextLabel.Text = "DRAW!";
        TextLabel.TextScaled = true;
        TextLabel.Font = Enum.Font.Fantasy;
        TextLabel.TextColor3 = Color3.fromRGB(255, 226, 120);
        TextLabel.TextStrokeColor3 = Color3.fromRGB(40, 26, 10);
        TextLabel.TextStrokeTransparency = 0;
        TextLabel.Rotation = -4;
        TextLabel.Parent = BillboardGui;
        local v85 = LocalPlayer:FindFirstChildOfClass("PlayerGui") or workspace:FindFirstChild("StormbreakFX");

        if not v85 then
            v85 = Instance.new("Folder");
            v85.Name = "StormbreakFX";
            v85.Archivable = false;
            v85.Parent = workspace;
        end;

        BillboardGui.Parent = v85;
        TweenService:Create(TextLabel, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1, 1)
        }):Play();
        sound("StormDrawSting", u80.Position, 1.2);
        task.delay(u84 - u83 - 0.35, function() -- Line: 320
            -- upvalues: TweenService (ref), TextLabel (copy), Debris (ref), BillboardGui (copy), u80 (ref), bolt (ref), skyFlash (ref), sound (ref)
            TweenService:Create(TextLabel, TweenInfo.new(0.3), {
                TextTransparency = 1,
                TextStrokeTransparency = 1
            }):Play();
            Debris:AddItem(BillboardGui, 0.4);
            local Position = u80.Position;
            local v86 = (math.random() - 0.5) * 30;
            local v87 = (math.random() - 0.5) * 30;
            local v88 = Position + Vector3.new(v86, 90, v87);
            local Position2 = u80.Position;
            local v89 = (math.random() - 0.5) * 16;
            local v90 = (math.random() - 0.5) * 16;
            bolt(v88, Position2 + Vector3.new(v89, -3, v90), 0.9, 0.3, 3);
            skyFlash(u80.Position);
            sound("StormThunder", u80.Position, 1, 0.8);
        end);
    end);
end;

function v1.StormbreakShocked(p91, p92, p93, u94) -- Line: 331
    -- upvalues: sound (copy), crackle (copy), LocalPlayer (copy)
    local u95;

    if typeof(p91) == "Instance" then
        u95 = p91:IsA("Player") and p91.Character;
    else
        u95 = false;
    end;

    if not u95 then
        return;
    end;

    local v96 = u95:FindFirstChild("Torso") or u95:FindFirstChild("HumanoidRootPart");

    if v96 then
        sound("ApplyShock", v96.Position, 1);
        sound("StormShockHold", v96.Position, 0.8);
    end;

    task.spawn(function() -- Line: 339
        -- upvalues: u94 (copy), u95 (copy), crackle (ref)
        local v97 = os.clock() + (u94 or 1.5);

        while os.clock() < v97 and u95.Parent do
            crackle(u95, 3, 1.6);
            task.wait(0.18);
        end;
    end);

    if p91 ~= LocalPlayer then
        return;
    end;

    local u98 = u95:FindFirstChildOfClass("Humanoid");
    local HumanoidRootPart = u95:FindFirstChild("HumanoidRootPart");

    if not (u98 and HumanoidRootPart) then
        return;
    end;

    local v99 = typeof(p92) == "Vector3" and p92 and p92 or Vector3.new(0, 0, 1);
    u98:ChangeState(Enum.HumanoidStateType.Physics);
    HumanoidRootPart.AssemblyLinearVelocity = v99 * (p93 or 22) + Vector3.new(0, 18, 0);
    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(v99.Z, 0, -v99.X) * 6;
    task.delay(u94 or 1.5, function() -- Line: 354
        -- upvalues: u98 (copy)
        if u98.Parent then
            u98:ChangeState(Enum.HumanoidStateType.GettingUp);
        end;
    end);
end;

return v1;
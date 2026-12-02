-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Ambience = require(ReplicatedStorage.Data.Ambience);
local Color3_fromRGB_ret = Color3.fromRGB(255, 204, 112);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 240, 206);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 160, 70);
local v1 = {};

local function sequence(p2) -- Line: 36
    local v3 = {};

    for _, v in ipairs(p2) do
        table.insert(v3, NumberSequenceKeypoint.new(v[1], v[2]));
    end;

    return NumberSequence.new(v3);
end;

local function tween(p4, p5, p6, p7, p8) -- Line: 44
    -- upvalues: TweenService (copy)
    local v9 = TweenService:Create(p4, TweenInfo.new(p5, p7 or Enum.EasingStyle.Quad, p8 or Enum.EasingDirection.Out), p6);
    v9:Play();

    return v9;
end;

local function emitter(p10, p11) -- Line: 50
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Enabled = false;
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Rate = 0;

    for i, v in pairs(p11) do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = p10;

    return ParticleEmitter;
end;

local function anchoredPart(p12, p13, p14, p15) -- Line: 63
    local Part = Instance.new("Part");
    Part.Name = p12;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = p13;
    Part.CFrame = p14;
    Part.Parent = p15;

    return Part;
end;

local function worldSound(p16, p17, p18) -- Line: 78
    -- upvalues: Ambience (copy)
    local v19 = Ambience.Sounds[p16];

    if not v19 then
        return;
    end;

    local Sound = Instance.new("Sound");

    for i, v in pairs(v19) do
        Sound[i] = v;
    end;

    Sound.Volume = (v19.Volume or 1) * (p18 or 1);
    Sound.RollOffMinDistance = 12;
    Sound.RollOffMaxDistance = 90;
    Sound.Parent = p17;
    Sound:Play();
    task.delay(8, function() -- Line: 92
        -- upvalues: Sound (copy)
        Sound:Destroy();
    end);
end;

local u20 = nil;

function v1.LevelUpAura(u21, p22, p23) -- Line: 102
    -- upvalues: u20 (ref)
    if not (p22 and p22:FindFirstChild("HumanoidRootPart")) then
        return;
    end;

    if u20 then
        table.insert(u20, p22);

        return;
    end;

    u20 = { p22 };
    task.delay(0, function() -- Line: 111
        -- upvalues: u20 (ref), u21 (copy)
        local v24 = u20;
        u20 = nil;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v25 = {};

        for _, v in ipairs(v24) do
            local v26 = v.Parent and v:FindFirstChild("HumanoidRootPart");

            if v26 then
                local v27 = {
                    Char = v,
                    X = workspace_CurrentCamera:WorldToViewportPoint(v26.Position).X
                };
                table.insert(v25, v27);
            end;
        end;

        table.sort(v25, function(p28, p29) -- Line: 122
            return p28.X < p29.X;
        end);

        for i, v in ipairs(v25) do
            if i == 1 then
                u21:PlayLevelUpAura(v.Char);
            else
                task.delay((i - 1) * 0.06, function() -- Line: 129
                    -- upvalues: u21 (ref), v (copy)
                    u21:PlayLevelUpAura(v.Char);
                end);
            end;
        end;
    end);
end;

function v1.PlayLevelUpAura(p30, p31) -- Line: 137
    -- upvalues: Players (copy), sequence (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), TweenService (copy), worldSound (copy), RunService (copy)
    local u32;

    if p31 then
        u32 = p31:FindFirstChild("HumanoidRootPart");
    else
        u32 = p31;
    end;

    if not (u32 and u32:IsDescendantOf(workspace)) then
        return;
    end;

    local v33 = p30:GroundCFrame(u32);
    local v34 = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u35 = p31 == Players.LocalPlayer.Character;
    local u36 = {};
    local Part = Instance.new("Part");
    Part.Name = "LevelUpAura";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(4, 0.2, 4);
    Part.CFrame = v33;
    Part.Parent = v34;
    table.insert(u36, Part);
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local v37 = {
        Texture = "rbxassetid://86170462725501",
        Brightness = 2,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(1.7),
        Size = sequence({ { 0, 2.5 }, { 0.25, 7 }, { 1, 8.5 } }),
        Transparency = sequence({ { 0, 1 }, { 0.15, 0.15 }, { 0.6, 0.35 }, { 1, 1 } }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(40),
        Color = ColorSequence.new(Color3_fromRGB_ret)
    };
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Enabled = false;
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Rate = 0;

    for i, v in pairs(v37) do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Parent = Attachment;
    local v38 = {
        Texture = "rbxassetid://131056736988985",
        Brightness = 3,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(1),
        Size = sequence({ { 0, 3 }, { 1, 13 } }),
        Transparency = sequence({ { 0, 0 }, { 0.5, 0.4 }, { 1, 1 } }),
        Rotation = NumberRange.new(0, 360),
        RotSpeed = NumberRange.new(-60),
        Color = ColorSequence.new(Color3_fromRGB_ret2)
    };
    local ParticleEmitter2 = Instance.new("ParticleEmitter");
    ParticleEmitter2.Enabled = false;
    ParticleEmitter2.LightEmission = 1;
    ParticleEmitter2.LightInfluence = 0;
    ParticleEmitter2.Rate = 0;

    for i, v in pairs(v38) do
        ParticleEmitter2[i] = v;
    end;

    ParticleEmitter2.Parent = Attachment;
    local v39 = {
        Texture = "rbxassetid://114367351018581",
        Brightness = 3,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(0.01),
        Lifetime = NumberRange.new(0.6),
        Size = sequence({ { 0, 10 }, { 1, 16 } }),
        Transparency = sequence({ { 0, 0 }, { 1, 0.6 } }),
        Color = ColorSequence.new(Color3_fromRGB_ret)
    };
    local ParticleEmitter3 = Instance.new("ParticleEmitter");
    ParticleEmitter3.Enabled = false;
    ParticleEmitter3.LightEmission = 1;
    ParticleEmitter3.LightInfluence = 0;
    ParticleEmitter3.Rate = 0;

    for i, v in pairs(v39) do
        ParticleEmitter3[i] = v;
    end;

    ParticleEmitter3.Parent = Attachment;
    local Part2 = Instance.new("Part");
    Part2.Name = "LevelUpEmbers";
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Transparency = 1;
    Part2.Size = Vector3.new(5, 0.2, 5);
    Part2.CFrame = v33;
    Part2.Parent = v34;
    table.insert(u36, Part2);
    local v40 = {
        Texture = "rbxassetid://81100775797415",
        Acceleration = Vector3.new(0, 3, 0),
        Drag = 1,
        Rate = 70,
        Brightness = 3,
        Shape = Enum.ParticleEmitterShape.Box,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
        EmissionDirection = Enum.NormalId.Top,
        Speed = NumberRange.new(4, 9),
        Lifetime = NumberRange.new(1, 1.8),
        Size = sequence({ { 0, 0.35 }, { 1, 0 } }),
        Transparency = sequence({ { 0, 0.1 }, { 0.7, 0.3 }, { 1, 1 } }),
        Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret3)
    };
    local ParticleEmitter4 = Instance.new("ParticleEmitter");
    ParticleEmitter4.Enabled = false;
    ParticleEmitter4.LightEmission = 1;
    ParticleEmitter4.LightInfluence = 0;
    ParticleEmitter4.Rate = 0;

    for i, v in pairs(v40) do
        ParticleEmitter4[i] = v;
    end;

    ParticleEmitter4.Parent = Part2;
    local CFrame = u32.CFrame;
    local Part3 = Instance.new("Part");
    Part3.Name = "LevelUpGather";
    Part3.Anchored = true;
    Part3.CanCollide = false;
    Part3.CanQuery = false;
    Part3.CanTouch = false;
    Part3.CastShadow = false;
    Part3.Transparency = 1;
    Part3.Size = Vector3.new(9, 9, 9);
    Part3.CFrame = CFrame;
    Part3.Parent = v34;
    table.insert(u36, Part3);
    local v41 = {
        Texture = "rbxassetid://81100775797415",
        Rate = 90,
        Brightness = 3,
        Shape = Enum.ParticleEmitterShape.Sphere,
        ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
        ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
        Speed = NumberRange.new(11, 13),
        Lifetime = NumberRange.new(0.3, 0.38),
        Size = sequence({ { 0, 0.15 }, { 0.6, 0.35 }, { 1, 0 } }),
        Transparency = sequence({ { 0, 1 }, { 0.3, 0 }, { 1, 0.2 } }),
        Color = ColorSequence.new(Color3_fromRGB_ret2, Color3_fromRGB_ret)
    };
    local ParticleEmitter5 = Instance.new("ParticleEmitter");
    ParticleEmitter5.Enabled = false;
    ParticleEmitter5.LightEmission = 1;
    ParticleEmitter5.LightInfluence = 0;
    ParticleEmitter5.Rate = 0;

    for i, v in pairs(v41) do
        ParticleEmitter5[i] = v;
    end;

    ParticleEmitter5.Parent = Part3;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "LevelUpChest";
    Attachment2.Parent = u32;
    table.insert(u36, Attachment2);
    local v42 = {
        Texture = "rbxassetid://6679618752",
        LockedToPart = true,
        Brightness = 2,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.7),
        Size = sequence({ { 0, 9 }, { 1, 15 } }),
        Transparency = sequence({ { 0, 0.2 }, { 1, 1 } }),
        Color = ColorSequence.new(Color3_fromRGB_ret)
    };
    local ParticleEmitter6 = Instance.new("ParticleEmitter");
    ParticleEmitter6.Enabled = false;
    ParticleEmitter6.LightEmission = 1;
    ParticleEmitter6.LightInfluence = 0;
    ParticleEmitter6.Rate = 0;

    for i, v in pairs(v42) do
        ParticleEmitter6[i] = v;
    end;

    ParticleEmitter6.Parent = Attachment2;
    local v43 = {
        Texture = "rbxassetid://6679618752",
        LockedToPart = true,
        Brightness = 2,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.45),
        Size = sequence({ { 0, 1 }, { 1, 6 } }),
        Transparency = sequence({ { 0, 1 }, { 1, 0.25 } }),
        Color = ColorSequence.new(Color3_fromRGB_ret2)
    };
    local ParticleEmitter7 = Instance.new("ParticleEmitter");
    ParticleEmitter7.Enabled = false;
    ParticleEmitter7.LightEmission = 1;
    ParticleEmitter7.LightInfluence = 0;
    ParticleEmitter7.Rate = 0;

    for i, v in pairs(v43) do
        ParticleEmitter7[i] = v;
    end;

    ParticleEmitter7.Parent = Attachment2;
    local v44 = {
        Texture = "rbxassetid://127831881094881",
        LockedToPart = true,
        Brightness = 3,
        FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4,
        FlipbookMode = Enum.ParticleFlipbookMode.OneShot,
        Speed = NumberRange.new(0),
        Lifetime = NumberRange.new(0.55),
        Size = sequence({ { 0, 7 }, { 1, 9 } }),
        Color = ColorSequence.new(Color3_fromRGB_ret2),
        Rotation = NumberRange.new(0, 360)
    };
    local ParticleEmitter8 = Instance.new("ParticleEmitter");
    ParticleEmitter8.Enabled = false;
    ParticleEmitter8.LightEmission = 1;
    ParticleEmitter8.LightInfluence = 0;
    ParticleEmitter8.Rate = 0;

    for i, v in pairs(v44) do
        ParticleEmitter8[i] = v;
    end;

    ParticleEmitter8.Parent = Attachment2;
    local v45 = {
        Texture = "rbxassetid://90763593059092",
        Drag = 7,
        Brightness = 4,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(180, 180),
        Speed = NumberRange.new(28, 46),
        Lifetime = NumberRange.new(0.4, 0.8),
        Size = sequence({ { 0, 0.7 }, { 1, 0 } }),
        Color = ColorSequence.new(Color3_fromRGB_ret2, Color3_fromRGB_ret)
    };
    local ParticleEmitter9 = Instance.new("ParticleEmitter");
    ParticleEmitter9.Enabled = false;
    ParticleEmitter9.LightEmission = 1;
    ParticleEmitter9.LightInfluence = 0;
    ParticleEmitter9.Rate = 0;

    for i, v in pairs(v45) do
        ParticleEmitter9[i] = v;
    end;

    ParticleEmitter9.Parent = Attachment2;
    local v46 = {
        Texture = "rbxassetid://81100775797415",
        Acceleration = Vector3.new(0, 3, 0),
        Drag = 2,
        Brightness = 3,
        EmissionDirection = Enum.NormalId.Top,
        SpreadAngle = Vector2.new(70, 70),
        Speed = NumberRange.new(6, 15),
        Lifetime = NumberRange.new(1, 1.8),
        Size = sequence({ { 0, 0.4 }, { 1, 0 } }),
        Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret3)
    };
    local ParticleEmitter10 = Instance.new("ParticleEmitter");
    ParticleEmitter10.Enabled = false;
    ParticleEmitter10.LightEmission = 1;
    ParticleEmitter10.LightInfluence = 0;
    ParticleEmitter10.Rate = 0;

    for i, v in pairs(v46) do
        ParticleEmitter10[i] = v;
    end;

    ParticleEmitter10.Parent = Attachment2;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.Position = Vector3.new(0, -3, 0);
    Attachment3.Parent = Part;
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Parent = Part;

    local function beam(p47, p48, p49) -- Line: 301
        -- upvalues: Attachment3 (copy), Attachment4 (copy), Part (copy)
        local Beam = Instance.new("Beam");
        Beam.Attachment0 = Attachment3;
        Beam.Attachment1 = Attachment4;
        Beam.Texture = "rbxassetid://6679618752";
        Beam.TextureMode = Enum.TextureMode.Stretch;
        Beam.FaceCamera = true;
        Beam.LightEmission = 1;
        Beam.LightInfluence = 0;
        Beam.Brightness = p49;
        Beam.Color = ColorSequence.new(p48);
        Beam.Width0 = 0;
        Beam.Width1 = 0;
        Beam.Segments = 1;
        Beam.Transparency = NumberSequence.new(1);
        Beam.Parent = Part;

        return Beam, p47;
    end;

    local u50, u51 = beam(6, Color3_fromRGB_ret, 2);
    local u52, u53 = beam(2.2, Color3_fromRGB_ret2, 4);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 18;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment2;
    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = p31;
    Highlight.FillColor = Color3_fromRGB_ret;
    Highlight.OutlineColor = Color3_fromRGB_ret2;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Parent = Part;
    table.insert(u36, Highlight);
    ParticleEmitter:Emit(1);
    ParticleEmitter5.Enabled = true;
    ParticleEmitter7:Emit(1);
    TweenService:Create(PointLight, TweenInfo.new(0.45, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out), {
        Brightness = 1.5
    }):Play();
    task.delay(0.45, function() -- Line: 348
        -- upvalues: u32 (copy), ParticleEmitter5 (copy), ParticleEmitter2 (copy), ParticleEmitter3 (copy), ParticleEmitter6 (copy), ParticleEmitter8 (copy), ParticleEmitter9 (copy), ParticleEmitter10 (copy), ParticleEmitter4 (copy), PointLight (copy), TweenService (ref), Highlight (copy), u35 (copy), worldSound (ref), RunService (ref), Part (copy), u50 (copy), u52 (copy), Attachment4 (copy), u51 (copy), u53 (copy), sequence (ref)
        if not u32.Parent then
            return;
        end;

        ParticleEmitter5.Enabled = false;
        ParticleEmitter2:Emit(1);
        ParticleEmitter3:Emit(1);
        ParticleEmitter6:Emit(2);
        ParticleEmitter8:Emit(1);
        ParticleEmitter9:Emit(36);
        ParticleEmitter10:Emit(40);
        ParticleEmitter4.Enabled = true;
        task.delay(1.1, function() -- Line: 360
            -- upvalues: ParticleEmitter4 (ref)
            ParticleEmitter4.Enabled = false;
        end);
        PointLight.Brightness = 6;
        TweenService:Create(PointLight, TweenInfo.new(1.3, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out), {
            Brightness = 0
        }):Play();
        Highlight.FillTransparency = 0.35;
        Highlight.OutlineTransparency = 0;
        TweenService:Create(Highlight, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FillTransparency = 1,
            OutlineTransparency = 1
        }):Play();

        if not u35 then
            worldSound("LevelUpChime", u32, 0.6);
            worldSound("LevelUpShine", u32, 0.6);
        end;

        local os_clock_ret = os.clock();
        local u54 = nil;
        u54 = RunService.RenderStepped:Connect(function() -- Line: 379
            -- upvalues: os_clock_ret (copy), Part (ref), u54 (ref), u50 (ref), u52 (ref), Attachment4 (ref), u51 (ref), u53 (ref), sequence (ref)
            local v55 = os.clock() - os_clock_ret;

            if v55 > 1.4 or not Part.Parent then
                u54:Disconnect();
                u50.Transparency = NumberSequence.new(1);
                u52.Transparency = NumberSequence.new(1);

                return;
            end;

            local v56 = (1 - (1 - math.clamp(v55 / 0.22, 0, 1)) ^ 3) * 18;
            Attachment4.Position = Vector3.new(0, v56, 0);
            local v57 = v55 < 0.12 and v55 / 0.12 or math.max(0, 1 - (v55 - 0.12) / 1.25) ^ 1.6;
            local v58 = 1 - v57;
            u50.Width0 = u51 * (0.6 + 0.4 * v57);
            u50.Width1 = u51 * 0.55 * (0.6 + 0.4 * v57);
            u52.Width0 = u53 * v57;
            u52.Width1 = u53 * 0.5 * v57;
            u50.Transparency = sequence({
                { 0, 0.15 + 0.85 * v58 },
                { 0.6, 0.45 + 0.55 * v58 },
                { 1, 1 }
            });
            u52.Transparency = sequence({
                { 0, 0.05 + 0.95 * v58 },
                { 0.7, 0.4 + 0.6 * v58 },
                { 1, 1 }
            });
        end);
    end);
    task.delay(3.6500000000000004, function() -- Line: 401
        -- upvalues: PointLight (copy), u36 (copy)
        PointLight:Destroy();

        for _, v in ipairs(u36) do
            v:Destroy();
        end;
    end);
end;

return v1;
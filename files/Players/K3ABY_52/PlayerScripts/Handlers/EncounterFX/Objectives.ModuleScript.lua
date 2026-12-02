-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local Color3_fromRGB_ret = Color3.fromRGB(150, 136, 112);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 236, 110);
local Color3_fromRGB_ret3 = Color3.fromRGB(60, 120, 50);
local v1 = {};

local function root(p2) -- Line: 13
    if p2 then
        p2 = p2:FindFirstChild("HumanoidRootPart") or p2.PrimaryPart;
    end;

    return p2;
end;

local function emitter(p3, p4) -- Line: 17
    -- upvalues: GameSpeed (copy), Debris (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Position = p4.Offset or Vector3.new(0, 0, 0);
    Attachment.Parent = p3;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = p4.Texture;

    if string.find(p4.Texture, "104048734112598") then
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
    end;

    ParticleEmitter.Color = ColorSequence.new(p4.Colour, p4.ColourEnd or p4.Colour);
    ParticleEmitter.LightEmission = p4.Light or 0;
    ParticleEmitter.LightInfluence = p4.Light and 0 or 1;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Lifetime = NumberRange.new(GameSpeed.Time(p4.Life[1]), GameSpeed.Time(p4.Life[2]));
    ParticleEmitter.Speed = NumberRange.new(p4.Speed[1], p4.Speed[2]);
    ParticleEmitter.SpreadAngle = p4.Spread or Vector2.new(180, 180);
    ParticleEmitter.Drag = p4.Drag or 2;
    ParticleEmitter.Acceleration = p4.Acceleration or Vector3.new(0, 0, 0);
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p4.Size[1]), NumberSequenceKeypoint.new(1, p4.Size[2]) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, p4.Alpha or 0.2), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Rotation = NumberRange.new(-180, 180);
    ParticleEmitter.RotSpeed = NumberRange.new(-40, 40);
    ParticleEmitter.Parent = Attachment;
    Debris:AddItem(Attachment, GameSpeed.Time(p4.Life[2]) + 0.5);

    return ParticleEmitter;
end;

function v1.UnitFlee(u5, p6) -- Line: 45
    -- upvalues: emitter (copy), Color3_fromRGB_ret (copy), GameSpeed (copy), TweenService (copy)
    local v7;

    if u5 then
        v7 = u5:FindFirstChild("HumanoidRootPart") or u5.PrimaryPart;
    else
        v7 = u5;
    end;

    if not v7 then
        return;
    end;

    local u8 = p6 or 1.6;
    emitter(v7, {
        Texture = "rbxassetid://104048734112598",
        Offset = Vector3.new(0, -2.4, 0),
        Alpha = 0.45,
        Colour = Color3_fromRGB_ret,
        Life = { 0.6, 1.2 },
        Speed = { 3, 7 },
        Size = { 1.2, 3.4 },
        Spread = Vector2.new(70, 20)
    }):Emit(14);
    local u9 = emitter(v7, {
        Texture = "rbxassetid://104048734112598",
        Offset = Vector3.new(0, -2.4, 0),
        Alpha = 0.55,
        Colour = Color3_fromRGB_ret,
        Life = { 0.5, 0.9 },
        Speed = { 0.5, 1.5 },
        Size = { 0.8, 2.2 }
    });
    u9.Rate = 26;
    u9.Enabled = true;
    GameSpeed.Delay(u8, function() -- Line: 60
        -- upvalues: u9 (copy)
        u9.Enabled = false;
    end);
    GameSpeed.Delay(u8 * 0.45, function() -- Line: 63
        -- upvalues: u5 (copy), TweenService (ref), GameSpeed (ref), u8 (ref)
        for _, descendant in u5:GetDescendants() do
            if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
                TweenService:Create(descendant, GameSpeed.TweenInfo(u8 * 0.6), {
                    Transparency = 1
                }):Play();
            elseif descendant:IsA("Decal") then
                TweenService:Create(descendant, GameSpeed.TweenInfo(u8 * 0.6), {
                    Transparency = 1
                }):Play();
            elseif descendant:IsA("BillboardGui") then
                descendant.Enabled = false;
            end;
        end;
    end);
end;

function v1.ChannelPulse(p10, p11, p12) -- Line: 76
    -- upvalues: emitter (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), TweenService (copy), GameSpeed (copy), Debris (copy)
    if p10 then
        p10 = p10:FindFirstChild("HumanoidRootPart") or p10.PrimaryPart;
    end;

    if not p10 then
        return;
    end;

    local v13 = (p11 or 1) / math.max(p12 or 3, 1);
    local math_clamp_ret = math.clamp(v13, 0, 1);
    emitter(p10, {
        Texture = "rbxassetid://126550609346300",
        Light = 1,
        Offset = Vector3.new(0, -1.5, 0),
        Acceleration = Vector3.new(0, 4, 0),
        Alpha = 0,
        Colour = Color3_fromRGB_ret2,
        ColourEnd = Color3_fromRGB_ret3,
        Life = { 0.8, 1.4 },
        Speed = { 1, 2.5 },
        Size = { math_clamp_ret * 0.3 + 0.35, 0 }
    }):Emit((math.round(math_clamp_ret * 24 + 12)));
    local Part = Instance.new("Part");
    Part.Name = "ChannelRing";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret2;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 0.35;
    Part.Size = Vector3.new(0.15, 2, 2);
    Part.CFrame = CFrame.new(p10.Position - Vector3.new(0, 2.8, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v14 = math_clamp_ret * 7 + 7;
    TweenService:Create(Part, GameSpeed.TweenInfo(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1,
        Size = Vector3.new(0.15, v14, v14)
    }):Play();
    Debris:AddItem(Part, GameSpeed.Time(0.85));
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret2;
    PointLight.Range = math_clamp_ret * 6 + 10;
    PointLight.Brightness = math_clamp_ret * 2 + 1.5;
    PointLight.Parent = p10;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(1), {
        Brightness = 0
    }):Play();
    Debris:AddItem(PointLight, GameSpeed.Time(1.05));
end;

function v1.ChannelBreak(p15) -- Line: 112
    -- upvalues: emitter (copy), Color3_fromRGB_ret2 (copy)
    if p15 then
        p15 = p15:FindFirstChild("HumanoidRootPart") or p15.PrimaryPart;
    end;

    if not p15 then
        return;
    end;

    emitter(p15, {
        Texture = "rbxassetid://126550609346300",
        Light = 1,
        Drag = 4,
        Alpha = 0,
        Colour = Color3.fromRGB(230, 255, 210),
        ColourEnd = Color3_fromRGB_ret2,
        Life = { 0.4, 0.8 },
        Speed = { 8, 14 },
        Size = { 0.45, 0 }
    }):Emit(30);
    emitter(p15, {
        Texture = "rbxassetid://104048734112598",
        Alpha = 0.5,
        Colour = Color3.fromRGB(110, 130, 100),
        Life = { 0.6, 1.1 },
        Speed = { 2, 4 },
        Size = { 1.5, 3.5 }
    }):Emit(10);
end;

return v1;
-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local v1 = {};

local function playSound(p2, p3) -- Line: 10
    -- upvalues: Debris (copy)
    local v4 = game.ReplicatedStorage.Storage.FX.Sounds:FindFirstChild(p2);

    if not (v4 and p3) then
        return;
    end;

    local v5 = v4:Clone();
    local Attribute = v4:GetAttribute("PitchVariance");

    if Attribute then
        v5.PlaybackSpeed = v4.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
    end;

    v5.Parent = p3;
    v5:Play();
    Debris:AddItem(v5, 4);
end;

local function puff(p6, p7) -- Line: 23
    -- upvalues: GameSpeed (copy), Debris (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Position = p7.Offset or Vector3.new(0, 0, 0);
    Attachment.Parent = p6;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = p7.Texture;

    if string.find(p7.Texture, "104048734112598") then
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
    end;

    ParticleEmitter.Color = ColorSequence.new(p7.Colour, p7.ColourEnd or p7.Colour);
    ParticleEmitter.LightEmission = p7.Light or 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Lifetime = NumberRange.new(GameSpeed.Time(p7.Life[1]), GameSpeed.Time(p7.Life[2]));
    ParticleEmitter.Speed = NumberRange.new(p7.Speed[1], p7.Speed[2]);
    ParticleEmitter.SpreadAngle = p7.Spread or Vector2.new(180, 180);
    ParticleEmitter.Drag = p7.Drag or 2;
    ParticleEmitter.Acceleration = p7.Acceleration or Vector3.new(0, 0, 0);
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p7.Size[1]), NumberSequenceKeypoint.new(1, p7.Size[2]) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, p7.Alpha or 0.2), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Rotation = NumberRange.new(-180, 180);
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter:Emit(p7.Count or 10);
    Debris:AddItem(Attachment, GameSpeed.Time(p7.Life[2]) + 0.5);
end;

function v1.BellRing(u8) -- Line: 49
    -- upvalues: playSound (copy), GameSpeed (copy), TweenService (copy), puff (copy)
    if u8 then
        u8 = u8:FindFirstChild("BellBody");
    end;

    local v9;

    if u8 then
        v9 = u8.PrimaryPart;
    else
        v9 = u8;
    end;

    if not v9 then
        return;
    end;

    playSound("AlarmBell", v9);
    local Pivot = u8:GetPivot();
    local u10 = { 22, -18, 13, -8, 4, 0 };
    local u11 = GameSpeed.Time(0.16);
    local NumberValue = Instance.new("NumberValue");
    local u13 = NumberValue.Changed:Connect(function(p12) -- Line: 58
        -- upvalues: u8 (copy), Pivot (copy)
        if u8.Parent then
            u8:PivotTo(Pivot * CFrame.Angles(0, 0, (math.rad(p12))));
        end;
    end);
    task.spawn(function() -- Line: 63
        -- upvalues: u10 (copy), TweenService (ref), NumberValue (copy), u11 (copy), u13 (copy), u8 (copy), Pivot (copy)
        for _, v in u10 do
            local v14 = TweenService:Create(NumberValue, TweenInfo.new(u11, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Value = v
            });
            v14:Play();
            v14.Completed:Wait();
        end;

        u13:Disconnect();
        NumberValue:Destroy();

        if u8.Parent then
            u8:PivotTo(Pivot);
        end;
    end);
    local Lip = u8:FindFirstChild("Lip");

    if Lip then
        puff(Lip, {
            Texture = "rbxassetid://126550609346300",
            Light = 1,
            Count = 12,
            Alpha = 0,
            Colour = Color3.fromRGB(255, 220, 150),
            Life = { 0.3, 0.6 },
            Speed = { 4, 8 },
            Size = { 0.3, 0 }
        });
    end;
end;

function v1.EggHatch(p15) -- Line: 81
    -- upvalues: playSound (copy), TweenService (copy), GameSpeed (copy), puff (copy)
    if not p15 then
        return;
    end;

    local v16 = {};

    for _, child in p15:GetChildren() do
        if child:IsA("BasePart") and child.Name == "Sac" then
            table.insert(v16, child);
        end;
    end;

    if #v16 == 0 then
        return;
    end;

    local v17 = v16[math.random(1, #v16)];
    playSound("EggHatch", v17);
    local v18 = v17:FindFirstChildOfClass("SpecialMesh");

    if v18 then
        TweenService:Create(v18, GameSpeed.TweenInfo(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 2, true), {
            Scale = Vector3.new(1.12, 1.16, 1.12)
        }):Play();
    end;

    puff(v17, {
        Texture = "rbxassetid://104048734112598",
        Count = 10,
        Alpha = 0.4,
        Colour = Color3.fromRGB(230, 228, 216),
        Life = { 0.6, 1.1 },
        Speed = { 2, 5 },
        Size = { 0.8, 2.2 }
    });
    puff(v17, {
        Texture = "rbxassetid://126550609346300",
        Light = 0.6,
        Count = 16,
        Alpha = 0,
        Colour = Color3.fromRGB(200, 220, 150),
        Life = { 0.4, 0.8 },
        Speed = { 5, 9 },
        Size = { 0.3, 0 }
    });
end;

function v1.BeeSting(p19) -- Line: 101
    -- upvalues: playSound (copy), GameSpeed (copy), Debris (copy)
    if p19 then
        p19 = p19:FindFirstChild("HumanoidRootPart") or p19.PrimaryPart;
    end;

    if not p19 then
        return;
    end;

    playSound("BeeSting", p19);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 1, 0);
    Attachment.Parent = p19;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://126550609346300";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 206, 60), Color3.fromRGB(60, 44, 20));
    ParticleEmitter.LightEmission = 0.3;
    ParticleEmitter.Enabled = true;
    ParticleEmitter.Rate = 40;
    ParticleEmitter.Lifetime = NumberRange.new(GameSpeed.Time(0.4), GameSpeed.Time(0.7));
    ParticleEmitter.Speed = NumberRange.new(3, 6);
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
    ParticleEmitter.RotSpeed = NumberRange.new(-200, 200);
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.22), NumberSequenceKeypoint.new(1, 0.12) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Parent = Attachment;
    GameSpeed.Delay(0.6, function() -- Line: 121
        -- upvalues: ParticleEmitter (copy)
        ParticleEmitter.Enabled = false;
    end);
    Debris:AddItem(Attachment, GameSpeed.Time(1.4));
end;

return v1;
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local DomainData = require(ReplicatedStorage.Data.DomainData);
local v1 = {};
local u2 = nil;
local u3 = {
    Saturation = 0,
    Contrast = 0,
    Brightness = 0,
    TintColor = Color3.new(1, 1, 1)
};
local TweenInfo_new_ret = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In);

local function roundLabel() -- Line: 13
    -- upvalues: Players (copy)
    local v4 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v4 then
        return nil;
    end;

    for _, descendant in v4:GetDescendants() do
        if descendant.Name == "Round" and (descendant:IsA("TextLabel") and (descendant.Parent and descendant.Parent.Name == "Channel")) then
            return descendant;
        end;
    end;

    return nil;
end;

local function suffix(p5) -- Line: 24
    return "<font color=\"#a8a090\">  ·  </font>" .. p5;
end;

local function watchLabel(u6) -- Line: 28
    -- upvalues: roundLabel (copy), u2 (ref)
    local u7 = roundLabel();

    if not u7 then
        return;
    end;

    u6.Label = u7;
    local u8 = false;

    local function apply() -- Line: 33
        -- upvalues: u8 (ref), u2 (ref), u6 (copy), u7 (copy)
        if u8 or u2 ~= u6 then
            return;
        end;

        if not string.find(u7.Text, "<font color=\"#a8a090\">  ·  </font>" .. u6.Def.Tag, 1, true) then
            u8 = true;
            local v9 = u7;
            v9.Text = v9.Text .. "<font color=\"#a8a090\">  ·  </font>" .. u6.Def.Tag;
            u8 = false;
        end;
    end;

    u6.LabelConnection = u7:GetPropertyChangedSignal("Text"):Connect(apply);
    apply();
end;

local function range(p10) -- Line: 45
    return NumberRange.new(p10[1], p10[2] or p10[1]);
end;

local function buildParticles(p11, p12) -- Line: 49
    -- upvalues: ReplicatedStorage (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v13;

    if GameFolder then
        v13 = GameFolder:GetAttribute("DomainFrame");
    else
        v13 = GameFolder;
    end;

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("DomainSize");
    end;

    if typeof(v13) ~= "CFrame" or typeof(GameFolder) ~= "Vector3" then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "DomainVolume";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = GameFolder;
    Part.CFrame = v13;

    for i, v in ipairs(p12.Particles or {}) do
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Name = "Domain" .. i;
        ParticleEmitter.Texture = v.Texture;

        if string.find(v.Texture, "104048734112598") then
            ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
            ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
        end;

        ParticleEmitter.Color = ColorSequence.new(v.Color);
        ParticleEmitter.LightEmission = v.LightEmission or 0;
        ParticleEmitter.LightInfluence = v.LightEmission and v.LightEmission > 0 and 0 or 1;
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, v.Size[1]), NumberSequenceKeypoint.new(1, v.Size[2]) });
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.25, v.Transparency[1]),
            NumberSequenceKeypoint.new(0.7, v.Transparency[2]),
            NumberSequenceKeypoint.new(1, v.Transparency[3])
        });
        local Lifetime = v.Lifetime;
        ParticleEmitter.Lifetime = NumberRange.new(Lifetime[1], Lifetime[2] or Lifetime[1]);
        ParticleEmitter.Rate = v.Rate;
        local Speed = v.Speed;
        ParticleEmitter.Speed = NumberRange.new(Speed[1], Speed[2] or Speed[1]);
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
        ParticleEmitter.Acceleration = Vector3.new(0, v.Rise or 0, 0);
        ParticleEmitter.Rotation = NumberRange.new(-180, 180);
        ParticleEmitter.RotSpeed = NumberRange.new(-12, 12);
        ParticleEmitter.Drag = 0.4;
        ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
        ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
        ParticleEmitter.Parent = Part;
    end;

    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    p11.Volume = Part;
end;

local function clear() -- Line: 97
    -- upvalues: u2 (ref), TweenService (copy), TweenInfo_new_ret2 (copy), u3 (copy)
    local v14 = u2;
    u2 = nil;

    if not v14 then
        return;
    end;

    if v14.LabelConnection then
        v14.LabelConnection:Disconnect();
    end;

    if v14.Label and v14.Label.Parent then
        local Text = v14.Label.Text;
        local string_find_ret = string.find(Text, "<font color=\"#a8a090\">  ·  </font>" .. v14.Def.Tag, 1, true);

        if string_find_ret then
            v14.Label.Text = string.sub(Text, 1, string_find_ret - 1);
        end;
    end;

    if v14.Grade then
        local Grade = v14.Grade;
        local v15 = TweenService:Create(Grade, TweenInfo_new_ret2, u3);
        v15:Play();
        v15.Completed:Connect(function() -- Line: 115
            -- upvalues: Grade (copy)
            Grade:Destroy();
        end);
    end;

    if v14.Volume then
        local Volume = v14.Volume;

        for _, child in Volume:GetChildren() do
            if child:IsA("ParticleEmitter") then
                child.Enabled = false;
            end;
        end;

        task.delay(8, function() -- Line: 126
            -- upvalues: Volume (copy)
            Volume:Destroy();
        end);
    end;
end;

local function u19(p16) -- Line: 132
    -- upvalues: clear (copy), DomainData (copy), u2 (ref), u3 (copy), Lighting (copy), TweenService (copy), TweenInfo_new_ret (copy), buildParticles (copy), watchLabel (copy)
    clear();
    local v17 = DomainData.Kinds[p16];

    if not v17 then
        return;
    end;

    local v18 = {
        Key = p16,
        Def = v17
    };
    u2 = v18;
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Name = "DomainGrade";

    for i, v in pairs(u3) do
        ColorCorrectionEffect[i] = v;
    end;

    ColorCorrectionEffect.Parent = Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo_new_ret, v17.Grade):Play();
    v18.Grade = ColorCorrectionEffect;
    buildParticles(v18, v17);
    watchLabel(v18);
end;

function v1.Start() -- Line: 150
    -- upvalues: ReplicatedStorage (copy), u19 (copy), clear (copy)
    local GameFolder = ReplicatedStorage:WaitForChild("GameFolder");

    local function refresh() -- Line: 152
        -- upvalues: GameFolder (copy), u19 (ref), clear (ref)
        local Attribute = GameFolder:GetAttribute("Domain");

        if Attribute then
            u19(Attribute);

            return;
        end;

        clear();
    end;

    GameFolder:GetAttributeChangedSignal("Domain"):Connect(refresh);
    local Attribute = GameFolder:GetAttribute("Domain");

    if Attribute then
        u19(Attribute);

        return;
    end;

    clear();
end;

return v1;
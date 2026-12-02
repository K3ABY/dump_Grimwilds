-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local v1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});
local Color3_fromRGB_ret = Color3.fromRGB(46, 52, 58);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 255, 255);

local function runes(p3) -- Line: 9
    -- upvalues: u2 (copy)
    local v4 = {};

    for _, child in p3:GetChildren() do
        if child:IsA("BasePart") and child.Name == "Rune" then
            table.insert(v4, child);

            if not u2[child] then
                u2[child] = child.Color;
            end;
        end;
    end;

    return v4;
end;

function v1.WardHit(p5, p6) -- Line: 22
    -- upvalues: runes (copy), u2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), TweenService (copy)
    if not p5 then
        return;
    end;

    local WardLight = p5:FindFirstChild("WardLight", true);

    for _, v in runes(p5) do
        local v7 = u2[v]:Lerp(Color3_fromRGB_ret, math.clamp(1 - p6, 0, 1) * 0.55);
        v.Color = Color3_fromRGB_ret2;
        TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Color = v7
        }):Play();
    end;

    if WardLight then
        WardLight.Brightness = 3;
        TweenService:Create(WardLight, TweenInfo.new(0.6), {
            Brightness = math.clamp(p6, 0, 1) * 0.8 + 0.4
        }):Play();
    end;
end;

function v1.WardShatter(p8) -- Line: 36
    -- upvalues: runes (copy), TweenService (copy), Color3_fromRGB_ret (copy), Debris (copy)
    if not p8 then
        return;
    end;

    for _, v in runes(p8) do
        TweenService:Create(v, TweenInfo.new(1.2), {
            Color = Color3_fromRGB_ret
        }):Play();
        task.delay(1.2, function() -- Line: 40
            -- upvalues: v (copy)
            if v.Parent then
                v.Material = Enum.Material.Slate;
            end;
        end);
    end;

    local WardLight = p8:FindFirstChild("WardLight", true);

    if WardLight then
        TweenService:Create(WardLight, TweenInfo.new(1.2), {
            Brightness = 0
        }):Play();
    end;

    local Motes = p8:FindFirstChild("Motes", true);

    if Motes then
        Motes.Enabled = false;
    end;

    local Menhir = p8:FindFirstChild("Menhir");

    if Menhir then
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Menhir;
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Texture = "rbxassetid://104048734112598";
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid2x2;
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.Random;
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(150, 146, 140));
        ParticleEmitter.Enabled = false;
        ParticleEmitter.Lifetime = NumberRange.new(1, 1.8);
        ParticleEmitter.Speed = NumberRange.new(2, 5);
        ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
        ParticleEmitter.Drag = 2;
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.5), NumberSequenceKeypoint.new(1, 4) });
        ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 1) });
        ParticleEmitter.Parent = Attachment;
        ParticleEmitter:Emit(18);
        Debris:AddItem(Attachment, 2.5);
    end;
end;

return v1;
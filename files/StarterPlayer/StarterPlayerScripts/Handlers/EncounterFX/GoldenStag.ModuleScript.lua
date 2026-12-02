-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 110);
local v1 = {};

local function burst(p2, p3, p4, p5) -- Line: 10
    -- upvalues: Color3_fromRGB_ret (copy), Debris (copy)
    if not p2 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = p2;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://126550609346300";
    ParticleEmitter.Color = ColorSequence.new(Color3_fromRGB_ret);
    ParticleEmitter.LightEmission = 1;
    ParticleEmitter.LightInfluence = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Lifetime = NumberRange.new(0.5, 1.1);
    ParticleEmitter.Speed = NumberRange.new(p4 * 0.5, p4);
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180);
    ParticleEmitter.Drag = 3;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p5), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Rotation = NumberRange.new(-180, 180);
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter:Emit(p3);
    Debris:AddItem(Attachment, 1.6);
end;

local function body(p6) -- Line: 32
    if p6 then
        p6 = p6:FindFirstChild("Body") or p6:FindFirstChild("HumanoidRootPart");
    end;

    return p6;
end;

function v1.StagBound(p7) -- Line: 36
    -- upvalues: burst (copy)
    if p7 then
        p7 = p7:FindFirstChild("Body") or p7:FindFirstChild("HumanoidRootPart");
    end;

    burst(p7, 14, 6, 0.25);
end;

function v1.StagFlee(u8, u9) -- Line: 40
    -- upvalues: burst (copy), GameSpeed (copy), TweenService (copy)
    local v10;

    if u8 then
        v10 = u8:FindFirstChild("Body") or u8:FindFirstChild("HumanoidRootPart");
    else
        v10 = u8;
    end;

    burst(v10, 26, 9, 0.3);

    if not u8 then
        return;
    end;

    GameSpeed.Delay((u9 or 1.6) * 0.45, function() -- Line: 44
        -- upvalues: u8 (copy), TweenService (ref), GameSpeed (ref), u9 (copy)
        for _, descendant in u8:GetDescendants() do
            if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
                TweenService:Create(descendant, GameSpeed.TweenInfo((u9 or 1.6) * 0.6), {
                    Transparency = 1
                }):Play();
            elseif descendant:IsA("BillboardGui") then
                descendant.Enabled = false;
            elseif descendant:IsA("ParticleEmitter") or descendant:IsA("PointLight") then
                descendant.Enabled = false;
            end;
        end;
    end);
end;

function v1.StagFall(p11) -- Line: 57
    -- upvalues: burst (copy)
    if p11 then
        p11 = p11:FindFirstChild("Body") or p11:FindFirstChild("HumanoidRootPart");
    end;

    burst(p11, 40, 12, 0.35);
end;

return v1;
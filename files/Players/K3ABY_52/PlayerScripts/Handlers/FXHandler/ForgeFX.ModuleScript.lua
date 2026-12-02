-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local v1 = {};
local u2 = {
    Temper = 1,
    Brand = 1,
    Roll = 0.55
};

function v1.ForgeStrike(p3, p4, p5) -- Line: 7
    -- upvalues: u2 (copy), TweenService (copy)
    if typeof(p4) ~= "Instance" or not p4.Parent then
        return;
    end;

    local Root = p4:FindFirstChild("Root");
    local v6;

    if Root then
        v6 = Root:FindFirstChild("Anvil");
    else
        v6 = Root;
    end;

    if not v6 then
        return;
    end;

    local v7 = u2[p5] or 1;

    for _, child in v6:GetChildren() do
        if child:IsA("ParticleEmitter") then
            local v8 = (child:GetAttribute("EmitCount") or 10) * v7;
            local math_floor_ret = math.floor(v8);
            child:Emit((math.max(1, math_floor_ret)));
        end;
    end;

    local StrikeLight = v6:FindFirstChild("StrikeLight");

    if StrikeLight then
        StrikeLight.Brightness = 6 * v7;
        TweenService:Create(StrikeLight, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = 0
        }):Play();
    end;

    local Mouth = Root:FindFirstChild("Mouth");

    if Mouth then
        Mouth = Mouth:FindFirstChild("Light");
    end;

    if Mouth and Mouth.Enabled then
        local v9 = Mouth:GetAttribute("Base") or Mouth.Brightness;
        Mouth:SetAttribute("Base", v9);
        Mouth.Brightness = v9 * (1 + 1.5 * v7);
        TweenService:Create(Mouth, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Brightness = v9
        }):Play();
    end;

    local Flame = p4:FindFirstChild("Flame");

    if Flame then
        Flame = Flame:FindFirstChild("SPECKS");
    end;

    if Flame and Flame.Enabled then
        Flame:Emit((math.floor(30 * v7)));
    end;
end;

return v1;
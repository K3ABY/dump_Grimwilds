-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local v1 = {};
local u2 = { Enum.HumanoidStateType.Swimming };

local function apply(p3) -- Line: 7
    -- upvalues: u2 (copy)
    local Humanoid = p3:WaitForChild("Humanoid", 10);

    if not Humanoid then
        return;
    end;

    for _, v in u2 do
        Humanoid:SetStateEnabled(v, false);
    end;
end;

function v1.Start() -- Line: 15
    -- upvalues: Players (copy), apply (copy)
    local LocalPlayer = Players.LocalPlayer;
    LocalPlayer.CharacterAdded:Connect(apply);

    if LocalPlayer.Character then
        apply(LocalPlayer.Character);
    end;
end;

return v1;
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local u1 = {};
local u2 = {
    Head = "BasePart",
    Torso = "BasePart",
    HumanoidRootPart = "BasePart",
    ["Left Arm"] = "BasePart",
    ["Right Arm"] = "BasePart",
    ["Left Leg"] = "BasePart",
    ["Right Leg"] = "BasePart",
    Humanoid = "Humanoid"
};
local u3 = false;

function u1.Fix(p4) -- Line: 18
    -- upvalues: u2 (copy)
    local v5 = u2[p4.Name];

    if v5 and not p4:IsA(v5) then
        p4.Name = p4.Name .. p4.ClassName;
    end;
end;

function u1.Guard(p6) -- Line: 25
    -- upvalues: u1 (copy)
    for _, child in p6:GetChildren() do
        u1.Fix(child);
    end;

    return p6.ChildAdded:Connect(u1.Fix);
end;

function u1.Start() -- Line: 32
    -- upvalues: u3 (ref), u1 (copy), Players (copy)
    if u3 then
        return;
    end;

    u3 = true;

    local function track(p7) -- Line: 35
        -- upvalues: u1 (ref)
        if p7.Character then
            u1.Guard(p7.Character);
        end;

        p7.CharacterAdded:Connect(u1.Guard);
    end;

    for _, v in Players:GetPlayers() do
        if v.Character then
            u1.Guard(v.Character);
        end;

        v.CharacterAdded:Connect(u1.Guard);
    end;

    Players.PlayerAdded:Connect(track);
end;

return u1;
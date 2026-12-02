-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local u1 = {
    Styles = {
        Chest = "Haul",
        Keg = "Haul",
        Maul = "Shoulder",
        Clapper = "Shoulder",
        Lantern = "Lantern"
    },
    Anims = {
        Haul = "rbxassetid://93962633190643",
        Shoulder = "rbxassetid://87804042084206",
        Lantern = "rbxassetid://83945074580037"
    },
    Fade = 0.25
};
local u2 = {};
local u3 = nil;

local function apply(p4) -- Line: 24
    -- upvalues: u1 (copy), u3 (ref), u2 (copy)
    local Attribute = p4:GetAttribute("TitheCarry");
    local v5 = Attribute and u1.Styles[Attribute] or nil;

    if v5 == u3 then
        return;
    end;

    u3 = v5;

    for i, v in pairs(u2) do
        if i == v5 then
            v:Play(u1.Fade);
        elseif v.IsPlaying then
            v:Stop(u1.Fade);
        end;
    end;
end;

local function load(u6) -- Line: 38
    -- upvalues: u2 (copy), u3 (ref), u1 (copy), apply (copy)
    table.clear(u2);
    u3 = nil;
    local Humanoid = u6:WaitForChild("Humanoid", 10);

    if Humanoid then
        Humanoid = Humanoid:WaitForChild("Animator", 10);
    end;

    if not Humanoid then
        return;
    end;

    for i, v in pairs(u1.Anims) do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = v;
        local success, result = pcall(Humanoid.LoadAnimation, Humanoid, Animation);

        if success then
            result.Priority = Enum.AnimationPriority.Action2;
            result.Looped = true;
            u2[i] = result;
        end;
    end;

    u6:GetAttributeChangedSignal("TitheCarry"):Connect(function() -- Line: 54
        -- upvalues: apply (ref), u6 (copy)
        apply(u6);
    end);
    apply(u6);
end;

function u1.Start() -- Line: 60
    -- upvalues: Players (copy), load (copy)
    local LocalPlayer = Players.LocalPlayer;
    LocalPlayer.CharacterAdded:Connect(load);

    if LocalPlayer.Character then
        task.spawn(load, LocalPlayer.Character);
    end;
end;

return u1;
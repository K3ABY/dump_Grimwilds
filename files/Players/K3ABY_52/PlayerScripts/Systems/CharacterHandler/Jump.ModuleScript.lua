-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local PadNav = require(ReplicatedStorage:WaitForChild("PadNav"));
local v1 = {};
local u2 = {
    Game = true,
    Event = true,
    Loading = true
};

local function allowed(p3) -- Line: 12
    -- upvalues: u2 (copy), PadNav (copy)
    local Attribute = p3:GetAttribute("MoveState");
    local v4;

    if Attribute == nil then
        v4 = false;
    else
        v4 = not u2[Attribute] and not PadNav.Covered();
    end;

    return v4;
end;

local function apply(p5) -- Line: 17
    -- upvalues: u2 (copy), PadNav (copy)
    local Character = p5.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if not Character then
        return;
    end;

    Character.UseJumpPower = true;
    local Attribute = p5:GetAttribute("MoveState");
    local v6;

    if Attribute == nil then
        v6 = false;
    else
        v6 = not u2[Attribute] and not PadNav.Covered();
    end;

    Character.JumpPower = v6 and 50 or 0;
end;

function v1.Start() -- Line: 25
    -- upvalues: Players (copy), u2 (copy), PadNav (copy), RunService (copy)
    local LocalPlayer = Players.LocalPlayer;
    LocalPlayer:GetAttributeChangedSignal("MoveState"):Connect(function() -- Line: 27
        -- upvalues: LocalPlayer (copy), u2 (ref), PadNav (ref)
        local v7 = LocalPlayer;
        local Character = v7.Character;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        if not Character then
            return;
        end;

        Character.UseJumpPower = true;
        local Attribute = v7:GetAttribute("MoveState");
        local v8;

        if Attribute == nil then
            v8 = false;
        else
            v8 = not u2[Attribute] and not PadNav.Covered();
        end;

        Character.JumpPower = v8 and 50 or 0;
    end);
    LocalPlayer.CharacterAdded:Connect(function(p9) -- Line: 30
        -- upvalues: LocalPlayer (copy), u2 (ref), PadNav (ref)
        p9:WaitForChild("Humanoid", 10);
        local v10 = LocalPlayer;
        local Character = v10.Character;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        if not Character then
            return;
        end;

        Character.UseJumpPower = true;
        local Attribute = v10:GetAttribute("MoveState");
        local v11;

        if Attribute == nil then
            v11 = false;
        else
            v11 = not u2[Attribute] and not PadNav.Covered();
        end;

        Character.JumpPower = v11 and 50 or 0;
    end);

    if LocalPlayer.Character then
        local Character = LocalPlayer.Character;
        local v12 = Character and Character:FindFirstChildOfClass("Humanoid");

        if v12 then
            v12.UseJumpPower = true;
            local Attribute = LocalPlayer:GetAttribute("MoveState");
            local v13;

            if Attribute == nil then
                v13 = false;
            else
                v13 = not u2[Attribute] and not PadNav.Covered();
            end;

            v12.JumpPower = v13 and 50 or 0;
        end;
    end;

    local u14 = nil;
    local u15 = 0;
    RunService.Heartbeat:Connect(function(p16) -- Line: 39
        -- upvalues: u15 (ref), LocalPlayer (copy), u2 (ref), PadNav (ref), u14 (ref)
        u15 = u15 + p16;

        if u15 < 0.15 then
            return;
        end;

        u15 = 0;
        local Attribute = LocalPlayer:GetAttribute("MoveState");
        local v17;

        if Attribute == nil then
            v17 = false;
        else
            v17 = not u2[Attribute] and not PadNav.Covered();
        end;

        if v17 ~= u14 then
            u14 = v17;
            local v18 = LocalPlayer;
            local Character = v18.Character;

            if Character then
                Character = Character:FindFirstChildOfClass("Humanoid");
            end;

            if not Character then
                return;
            end;

            Character.UseJumpPower = true;
            local Attribute2 = v18:GetAttribute("MoveState");
            local v19;

            if Attribute2 == nil then
                v19 = false;
            else
                v19 = not u2[Attribute2] and not PadNav.Covered();
            end;

            Character.JumpPower = v19 and 50 or 0;
        end;
    end);
end;

return v1;
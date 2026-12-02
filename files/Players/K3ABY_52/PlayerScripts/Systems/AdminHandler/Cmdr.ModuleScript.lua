-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {
    [495907932] = true
};

function v1.Start() -- Line: 7
    -- upvalues: u2 (copy)
    task.wait(2);
    local ReplicatedStorage = game:GetService("ReplicatedStorage");
    local _ = game.Players;
    local LocalPlayer = game.Players.LocalPlayer;
    local v3 = game:GetService("RunService"):IsStudio();

    if u2[LocalPlayer.UserId] or (LocalPlayer:GetRankInGroup(15448419) >= 50 or v3 and (LocalPlayer.Name == "Player1" or LocalPlayer.Name == "Player2")) then
        require(ReplicatedStorage:WaitForChild("CmdrClient")):SetActivationKeys({ Enum.KeyCode.Semicolon });
    end;
end;

return v1;
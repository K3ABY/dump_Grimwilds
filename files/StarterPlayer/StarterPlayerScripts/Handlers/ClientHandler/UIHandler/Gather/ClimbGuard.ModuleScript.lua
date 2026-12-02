-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local LocalPlayer = Players.LocalPlayer;
local u1 = {
    Stormbreak = true
};
local v2 = {};

local function guarded(p3) -- Line: 10
    -- upvalues: u1 (copy)
    local v4;

    if p3:GetAttribute("GatherActive") == true then
        v4 = u1[p3:GetAttribute("GatherKind")] == true;
    else
        v4 = false;
    end;

    return v4;
end;

local function onTruss(p5, p6) -- Line: 14
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p5 };

    for _, v in { 0, -1.5, 1.5 } do
        local v7 = p6.Position + Vector3.new(0, v, 0);
        local v8 = workspace:Raycast(v7, p6.CFrame.LookVector * 3, RaycastParams_new_ret);

        if v8 and v8.Instance:IsA("TrussPart") then
            return true;
        end;
    end;

    return false;
end;

function v2.Start(u9) -- Line: 28
    -- upvalues: RunService (copy), u1 (copy), LocalPlayer (copy), onTruss (copy)
    return RunService.Heartbeat:Connect(function() -- Line: 29
        -- upvalues: u9 (copy), u1 (ref), LocalPlayer (ref), onTruss (ref)
        local v10 = u9;
        local v11;

        if v10:GetAttribute("GatherActive") == true then
            v11 = u1[v10:GetAttribute("GatherKind")] == true;
        else
            v11 = false;
        end;

        if not v11 then
            return;
        end;

        local Character = LocalPlayer.Character;
        local v12;

        if Character then
            v12 = Character:FindFirstChildOfClass("Humanoid");
        else
            v12 = Character;
        end;

        local v13;

        if Character then
            v13 = Character:FindFirstChild("HumanoidRootPart");
        else
            v13 = Character;
        end;

        if not (v12 and (v13 and v12:GetState() == Enum.HumanoidStateType.Climbing)) then
            return;
        end;

        if not onTruss(Character, v13) then
            v12:ChangeState(Enum.HumanoidStateType.Freefall);
        end;
    end);
end;

return v2;
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("ReplicatedStorage");
game:GetService("TweenService");
local _ = Players.LocalPlayer;
local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 8
    -- upvalues: u1 (copy)
    local u2 = setmetatable({}, u1);
    u2.Name = "InteractableHandler";
    u2.InteractRequest = game.ReplicatedStorage.Remotes:WaitForChild("InteractRequest");
    u2.InteractRemote = game.ReplicatedStorage.Remotes:WaitForChild("InteractRemote");
    u2.Interactables = {};
    u2.Watchers = {};
    u2.Highlight = game.ReplicatedStorage.InteractionHighlight;
    workspace.Interactables.ChildAdded:Connect(function(p3) -- Line: 18
        -- upvalues: u2 (copy)
        if p3:IsA("Model") then
            u2:SetupInteractable(p3);
        end;
    end);
    workspace.Interactables.ChildRemoved:Connect(function(p4) -- Line: 24
        -- upvalues: u2 (copy)
        local v5 = u2.Interactables[p4];

        if v5 then
            v5:Destroy();
            u2.Interactables[p4] = nil;
        end;

        local v6 = u2.Watchers[p4];

        if v6 then
            v6:Disconnect();
            u2.Watchers[p4] = nil;
        end;
    end);
    u2.InteractRemote.OnClientEvent:Connect(function(p7, p8, ...) -- Line: 37
        -- upvalues: u2 (copy)
        if u2.Interactables[p7] and u2.Interactables[p7][p8] then
            u2.Interactables[p7][p8](u2.Interactables[p7], ...);
        end;
    end);

    return u2;
end;

function u1.BuildInteractable(p9, p10) -- Line: 48
    local v11 = p9.Interactables[p10];

    if v11 then
        v11:Destroy();

        for _, v in pairs(v11) do
            if typeof(v) == "Instance" and v:IsA("ProximityPrompt") then
                v:Destroy();
            elseif type(v) == "table" and v ~= v11.InteractableHandler then
                for _, v2 in pairs(v) do
                    if typeof(v2) == "Instance" and v2:IsA("ProximityPrompt") then
                        v2:Destroy();
                    end;
                end;
            end;
        end;

        p9.Interactables[p10] = nil;
    end;

    if not (p10.Parent and p10:FindFirstChild("InteractionPart")) then
        return;
    end;

    local v12 = script.Interactable:FindFirstChild(p10.Name);
    p9.Interactables[p10] = v12 and require(v12).new(p10) or require(script.Interactable).new(p10);
    p9.Interactables[p10].InteractableHandler = p9;
end;

function u1.SetupInteractable(u13, u14) -- Line: 71
    if u13.Watchers[u14] then
        return;
    end;

    u13.Watchers[u14] = u14.ChildAdded:Connect(function(p15) -- Line: 73
        -- upvalues: u13 (copy), u14 (copy)
        if p15.Name ~= "InteractionPart" then
            return;
        end;

        local v16 = u13.Interactables[u14];

        if v16 and v16.InteractionPart == p15 then
            return;
        end;

        u13:BuildInteractable(u14);
    end);

    if u14:FindFirstChild("InteractionPart") then
        u13:BuildInteractable(u14);
    end;
end;

return u1.new();
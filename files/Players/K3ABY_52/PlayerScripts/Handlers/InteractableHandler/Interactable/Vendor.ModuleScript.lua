-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
local AmbienceHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("AmbienceHandler"));
local script_Parent = require(script.Parent);
local u1 = setmetatable({}, script_Parent);
u1.__index = u1;

local function GetClient() -- Line: 9
    -- upvalues: LocalPlayer (copy)
    return require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("ClientHandler"));
end;

function u1.new(u2) -- Line: 13
    -- upvalues: script_Parent (copy), u1 (copy), AmbienceHandler (copy)
    local v3 = script_Parent.new(u2);
    local u4 = setmetatable(v3, u1);
    u4.Name = "Vendor";
    u4.PromptText = "Trade";
    u4.Prompt.RequiresLineOfSight = false;
    u4:ClearConnect("PromptShown");
    u4:ClearConnect("PromptHidden");
    u4:ClearConnect("Interact");
    u4.Connects.PromptShown = u4.Prompt.PromptShown:Connect(function() -- Line: 24
        -- upvalues: u2 (copy), u4 (copy)
        game.ReplicatedStorage.InteractionHighlight.Adornee = u2:FindFirstChild("NPC") or u2;
        local PromptUI = u4:GetPromptUI();

        if PromptUI then
            PromptUI:Show(u4.Prompt, u4:GetPromptText());
        end;
    end);
    u4.Connects.PromptHidden = u4.Prompt.PromptHidden:Connect(function() -- Line: 32
        -- upvalues: u4 (copy)
        game.ReplicatedStorage.InteractionHighlight.Adornee = nil;
        local PromptUI = u4:GetPromptUI();

        if PromptUI then
            PromptUI:Hide(u4.Prompt);
        end;
    end);
    u4.Connects.Interact = u4.Prompt.Triggered:Connect(function() -- Line: 40
        -- upvalues: u4 (copy), AmbienceHandler (ref)
        local v5 = u4.InteractableHandler.InteractRequest:InvokeServer("Interact", u4.Model);

        if v5 then
            u4:Interact(v5);

            return;
        end;

        AmbienceHandler:PlaySound("FailError", true);
    end);

    return u4;
end;

function u1.Interact(p6, p7) -- Line: 52
    -- upvalues: LocalPlayer (copy)
    local InventoryHandler = require(LocalPlayer.PlayerScripts.Handlers.InventoryHandler);
    local UIHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("ClientHandler")).UIHandler;

    for i = 1, 20 do
        if InventoryHandler.Vendors and InventoryHandler.Vendors[p7] then
            break;
        end;

        task.wait(0.1);
        local _ = i;
    end;

    if InventoryHandler.Vendors and InventoryHandler.Vendors[p7] then
        InventoryHandler:ToggleActiveInventory(p7, true, UIHandler.ActiveCategories);
    end;
end;

function u1.Destroy(p8) -- Line: 66
    -- upvalues: script_Parent (copy)
    if p8.Prompt then
        game.ReplicatedStorage.InteractionHighlight.Adornee = nil;
        local PromptUI = p8:GetPromptUI();

        if PromptUI then
            PromptUI:Hide(p8.Prompt);
        end;
    end;

    script_Parent.Destroy(p8);
end;

return u1;
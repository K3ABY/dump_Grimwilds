-- Decompiled with Potassium's decompiler.

game:GetService("RunService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local AmbienceHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("AmbienceHandler"));
local u1 = {};
u1.__index = u1;

function u1.new(u2) -- Line: 8
    -- upvalues: u1 (copy)
    local u3 = setmetatable({}, u1);
    u3.Name = "Interactable";
    u3.Model = u2;
    u3.InteractionPart = u2:FindFirstChild("InteractionPart");
    u3.Prompt = nil;
    u3.InInteraction = false;
    u3.InteractionRange = u2:GetAttribute("InteractionRange") or 10;
    u3.Connects = {};
    u3.Connects.InteractionRangeChanged = u2:GetAttributeChangedSignal("InteractionRange"):Connect(function() -- Line: 19
        -- upvalues: u3 (copy), u2 (copy)
        u3.InteractionRange = u2:GetAttribute("InteractionRange");
        u3.Prompt.MaxActivationDistance = u3.InteractionRange;
    end);
    u3:Setup();

    return u3;
end;

function u1.Setup(u4) -- Line: 29
    -- upvalues: AmbienceHandler (copy)
    local ProximityPrompt = Instance.new("ProximityPrompt");
    ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom;
    ProximityPrompt.RequiresLineOfSight = true;
    ProximityPrompt.Parent = u4.InteractionPart;
    ProximityPrompt.MaxActivationDistance = u4.InteractionRange;
    u4.Prompt = ProximityPrompt;
    u4.Connects.PromptShown = ProximityPrompt.PromptShown:Connect(function() -- Line: 37
        -- upvalues: u4 (copy), ProximityPrompt (copy)
        if not u4.Model:GetAttribute("Disabled") then
            game.ReplicatedStorage.InteractionHighlight.Adornee = u4.Model;
            local PromptUI = u4:GetPromptUI();

            if PromptUI then
                PromptUI:Show(ProximityPrompt, u4:GetPromptText());
            end;
        end;
    end);
    u4.Connects.PromptHidden = ProximityPrompt.PromptHidden:Connect(function() -- Line: 47
        -- upvalues: u4 (copy), ProximityPrompt (copy)
        game.ReplicatedStorage.InteractionHighlight.Adornee = nil;
        local PromptUI = u4:GetPromptUI();

        if PromptUI then
            PromptUI:Hide(ProximityPrompt);
        end;
    end);
    u4.Connects.Interact = ProximityPrompt.Triggered:Connect(function() -- Line: 55
        -- upvalues: u4 (copy), AmbienceHandler (ref)
        if not u4.InteractableHandler.InteractRequest:InvokeServer("Interact", u4.Model) then
            AmbienceHandler:PlaySound("FailError", true);

            return;
        end;

        if u4.InteractSound ~= false then
            AmbienceHandler:PlaySound(u4.InteractSound or "UIOpen", true);
        end;

        u4:Interact();
    end);
end;

function u1.GetPromptUI(p5) -- Line: 68
    -- upvalues: LocalPlayer (copy)
    local ClientHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("ClientHandler"));

    return ClientHandler.UIHandler and ClientHandler.UIHandler.Prompt;
end;

function u1.GetPromptText(p6) -- Line: 73
    return p6.Model:GetAttribute("InteractText") or p6.PromptText or "Interact";
end;

function u1.PromptVisibility(p7, p8) -- Line: 77
    p7.Prompt.Enabled = p8;
end;

function u1.Interact(p9) -- Line: 81
end;

function u1.InInteraction(p10, p11) -- Line: 85
end;

function u1.ClearConnect(p12: table, p13: string, p14: any) -- Line: 89
    if p14 then
        for i, _ in pairs(p12.Connects) do
            if string.find(i, p13) then
                p12.Connects[i]:Disconnect();
                p12.Connects[i] = nil;
            end;
        end;

        return;
    end;

    if p12.Connects[p13] then
        p12.Connects[p13]:Disconnect();
        p12.Connects[p13] = nil;
    end;
end;

function u1.Destroy(p15) -- Line: 105
    for i, _ in pairs(p15.Connects) do
        p15.Connects[i]:Disconnect();
        p15.Connects[i] = nil;
    end;
end;

return u1;
-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
local script_Parent = require(script.Parent);
local u1 = setmetatable({}, script_Parent);
u1.__index = u1;
local u2 = {
    Offer = "Read the Bounty Board",
    Empty = "Read the Bounty Board",
    Active = "Check Your Bounty",
    Complete = "Claim Your Reward"
};

local function getClient() -- Line: 15
    -- upvalues: LocalPlayer (copy)
    return require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("ClientHandler"));
end;

function u1.new(u3) -- Line: 19
    -- upvalues: script_Parent (copy), u1 (copy)
    local v4 = script_Parent.new(u3);
    local u5 = setmetatable(v4, u1);
    u5.Name = "BountyBoard";
    u5.CardPrompts = {};
    u5.TargetCount = 0;
    u5.Shown = {};
    u5:ClearConnect("PromptShown");
    u5:ClearConnect("PromptHidden");
    u5:ClearConnect("Interact");
    u5.Prompt.RequiresLineOfSight = false;
    u5:BindTarget(u5.InteractionPart, u5.Prompt, u3:FindFirstChild("NPC") or u3);

    for _, child in ipairs(u3:GetChildren()) do
        if child.Name == "Bounty" and child:FindFirstChild("Part") then
            u5:SetupCard(child);
        end;
    end;

    u5.Connects.CardStreamedIn = u3.DescendantAdded:Connect(function(p6) -- Line: 39
        -- upvalues: u3 (copy), u5 (copy)
        local Parent = p6.Parent;

        if p6:IsA("BasePart") and (p6.Name == "Part" and (Parent and (Parent.Name == "Bounty" and Parent.Parent == u3))) then
            u5:SetupCard(Parent);
        end;
    end);
    u5.Connects.CardRangeChanged = u3:GetAttributeChangedSignal("InteractionRange"):Connect(function() -- Line: 46
        -- upvalues: u5 (copy), u3 (copy)
        for _, v in ipairs(u5.CardPrompts) do
            v.MaxActivationDistance = u3:GetAttribute("InteractionRange") or 10;
        end;
    end);

    return u5;
end;

function u1.SetupCard(p7, p8) -- Line: 55
    local Part = p8.Part;

    if Part:FindFirstChild("BountyCardPrompt") then
        return;
    end;

    local ProximityPrompt = Instance.new("ProximityPrompt");
    ProximityPrompt.Name = "BountyCardPrompt";
    ProximityPrompt.Style = Enum.ProximityPromptStyle.Custom;
    ProximityPrompt.RequiresLineOfSight = false;
    ProximityPrompt.MaxActivationDistance = p7.InteractionRange;
    ProximityPrompt.Parent = Part;
    table.insert(p7.CardPrompts, ProximityPrompt);
    p7:BindTarget(Part, ProximityPrompt, p7.Model);
end;

function u1.GetMode(p9) -- Line: 70
    return p9.Model:GetAttribute("BountyMode");
end;

function u1.GetPromptText(p10) -- Line: 74
    -- upvalues: u2 (copy)
    return u2[p10:GetMode()] or "Read the Bounty Board";
end;

function u1.BindTarget(u11, p12, u13, u14) -- Line: 78
    -- upvalues: LocalPlayer (copy)
    local UIHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("ClientHandler")).UIHandler;
    u11.TargetCount = u11.TargetCount + 1;
    local v15 = tostring(u11.TargetCount);

    local function refreshEnabled() -- Line: 84
        -- upvalues: u13 (copy), u11 (copy)
        u13.Enabled = u11:GetMode() ~= nil;
    end;

    local function getBounty() -- Line: 88
        -- upvalues: UIHandler (copy)
        return UIHandler.Bounty;
    end;

    u13.Enabled = u11:GetMode() ~= nil;
    u11.Connects["ModeChanged" .. v15] = u11.Model:GetAttributeChangedSignal("BountyMode"):Connect(function() -- Line: 94
        -- upvalues: u13 (copy), u11 (copy), UIHandler (copy)
        u13.Enabled = u11:GetMode() ~= nil;
        local Prompt = UIHandler.Prompt;

        if u11.Shown[u13] and Prompt then
            Prompt:SetText(u13, u11:GetPromptText());
        end;
    end);
    u11.Connects["TargetShown" .. v15] = u13.PromptShown:Connect(function() -- Line: 102
        -- upvalues: u11 (copy), u13 (copy), u14 (copy), UIHandler (copy)
        if not u11:GetMode() then
            return;
        end;

        u11.Shown[u13] = true;
        game.ReplicatedStorage.InteractionHighlight.Adornee = u14;
        local Prompt = UIHandler.Prompt;

        if Prompt then
            Prompt:Show(u13, u11:GetPromptText());
        end;

        local Bounty = UIHandler.Bounty;

        if Bounty then
            Bounty:SetPromptShown(true);
        end;
    end);
    u11.Connects["TargetHidden" .. v15] = u13.PromptHidden:Connect(function() -- Line: 116
        -- upvalues: u11 (copy), u13 (copy), UIHandler (copy)
        u11.Shown[u13] = nil;
        local Prompt = UIHandler.Prompt;
        local v16 = next(u11.Shown);

        if v16 then
            if Prompt then
                Prompt:Show(v16, u11:GetPromptText());
            end;

            return;
        end;

        game.ReplicatedStorage.InteractionHighlight.Adornee = nil;

        if Prompt then
            Prompt:Hide(u13);
        end;

        local Bounty = UIHandler.Bounty;

        if Bounty then
            Bounty:SetPromptShown(false);
        end;
    end);
    u11.Connects["TargetTriggered" .. v15] = u13.Triggered:Connect(function() -- Line: 136
        -- upvalues: UIHandler (copy), u11 (copy)
        local Bounty = UIHandler.Bounty;

        if Bounty then
            Bounty:ToggleBoard(u11.Model);
        end;
    end);
end;

return u1;
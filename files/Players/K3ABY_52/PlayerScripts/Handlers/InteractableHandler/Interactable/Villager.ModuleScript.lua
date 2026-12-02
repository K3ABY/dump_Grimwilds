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

function u1.new(p2) -- Line: 13
    -- upvalues: script_Parent (copy), u1 (copy), AmbienceHandler (copy)
    local v3 = script_Parent.new(p2);
    local u4 = setmetatable(v3, u1);
    u4.Name = "Villager";
    u4.PromptText = "Talk";
    u4.InteractSound = false;
    u4.Prompt.RequiresLineOfSight = false;
    u4:ClearConnect("Interact");
    u4.Connects.Interact = u4.Prompt.Triggered:Connect(function() -- Line: 22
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

function u1.GetDialogue(p6) -- Line: 34
    -- upvalues: LocalPlayer (copy)
    local UIHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("ClientHandler")).UIHandler;

    if not UIHandler then
        return nil;
    end;

    if not UIHandler.Dialogue then
        UIHandler.Dialogue = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler.UIHandler.Dialogue).new(UIHandler);
    end;

    return UIHandler.Dialogue;
end;

function u1.Interact(p7, p8) -- Line: 43
    local Dialogue = p7:GetDialogue();

    if not Dialogue then
        return;
    end;

    Dialogue:Open(p7.Model:GetAttribute("NpcId"), p7, type(p8) == "table" and p8 and p8 or {});
end;

function u1.Act(p9, p10) -- Line: 49
    return p9.InteractableHandler.InteractRequest:InvokeServer("Action", p9.Model, p10);
end;

function u1.Destroy(p11) -- Line: 53
    -- upvalues: LocalPlayer (copy), script_Parent (copy)
    local UIHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("ClientHandler")).UIHandler;

    if UIHandler then
        UIHandler = UIHandler.Dialogue;
    end;

    if UIHandler and UIHandler.Source == p11 then
        UIHandler:Close(true);
    end;

    script_Parent.Destroy(p11);
end;

return u1;
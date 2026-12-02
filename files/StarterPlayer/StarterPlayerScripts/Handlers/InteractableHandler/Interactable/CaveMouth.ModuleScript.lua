-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local GameFolder = ReplicatedStorage:WaitForChild("GameFolder");
local GatherNode = require(script.Parent.GatherNode);
local Data = GatherNode.Data;
local u1 = setmetatable({}, GatherNode);
u1.__index = u1;

function u1.new(p2) -- Line: 12
    -- upvalues: GatherNode (copy), u1 (copy), LocalPlayer (copy), GameFolder (copy)
    local v3 = GatherNode.new(p2);
    local u4 = setmetatable(v3, u1);
    u4.Name = "CaveMouth";

    local function sync() -- Line: 15
        -- upvalues: u4 (copy)
        local PromptUI = u4:GetPromptUI();

        if PromptUI and u4.Prompt then
            PromptUI:SetText(u4.Prompt, u4:GetPromptText());
        end;

        if u4.Prompt then
            u4.Prompt.HoldDuration = u4:Held() and 0 or u4:Info().Hold;
        end;
    end;

    if u4.Prompt then
        u4.Prompt.HoldDuration = u4:Info().Hold;
    end;

    u4.Connects.Leaving = LocalPlayer:GetAttributeChangedSignal("GatherLeaving"):Connect(sync);
    u4.Connects.Kind = GameFolder:GetAttributeChangedSignal("GatherKind"):Connect(sync);
    u4:RefreshPrompt();

    return u4;
end;

function u1.Exit(p5) -- Line: 33
    return p5.Model:GetAttribute("Exit") == "Gate" and "Gate" or "Exit";
end;

function u1.Info(p6) -- Line: 37
    -- upvalues: Data (copy), GameFolder (copy)
    local v7 = Data.For(GameFolder:GetAttribute("GatherKind"));

    return v7[p6:Exit()] or v7.Exit;
end;

function u1.Held(p8) -- Line: 42
    -- upvalues: LocalPlayer (copy)
    local Attribute = LocalPlayer:GetAttribute("GatherLeaving");

    if p8:Exit() == "Gate" then
        return Attribute == "Gate";
    end;

    return Attribute == true;
end;

function u1.GetPromptText(p9) -- Line: 50
    local v10 = p9:Info();
    local v11;

    if p9:Held() then
        v11 = v10.Stay;

        if not v11 then
            return "Stay";
        end;
    else
        v11 = v10.Prompt;
    end;

    return v11;
end;

return u1;
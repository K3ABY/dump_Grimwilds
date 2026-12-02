-- Decompiled with Potassium's decompiler.

local GatherNode = require(script.Parent.GatherNode);
local Data = GatherNode.Data;
local u1 = setmetatable({}, GatherNode);
u1.__index = u1;

function u1.new(p2) -- Line: 7
    -- upvalues: GatherNode (copy), u1 (copy), Data (copy)
    local v3 = GatherNode.new(p2);
    local v4 = setmetatable(v3, u1);
    v4.Name = "Sleeper";

    if v4.Prompt then
        v4.Prompt.HoldDuration = Data.Sleeper.Hold;
    end;

    v4:RefreshPrompt();

    return v4;
end;

function u1.GetPromptText(p5) -- Line: 17
    -- upvalues: Data (copy)
    return Data.Sleeper.Prompt;
end;

function u1.Interact(p6) -- Line: 21
    p6:SetBusy(true);
end;

function u1.Wake(p7) -- Line: 25
    -- upvalues: GatherNode (copy)
    local Creature = p7.Model:FindFirstChild("Creature");

    if Creature then
        Creature = Creature.PrimaryPart or Creature:FindFirstChild("HumanoidRootPart");
    end;

    local v8 = Creature and Creature.Position or p7.InteractionPart and p7.InteractionPart.Position;

    if not v8 then
        return;
    end;

    GatherNode.Emit("Skills.SnapperShellOut.Dust", v8 - Vector3.new(0, 1.2, 0), 2);
    GatherNode.Emit("Skills.SnapperShellOut.Moss", v8 + Vector3.new(0, 1, 0), 2);
    GatherNode.Emit("Combat.DodgeDust", v8 - Vector3.new(0, 1.5, 0), 3);
    GatherNode.Sound("Skills.SnapperShellOut.CrawlOut", v8, 1.1, 0.85);
    GatherNode.Sound("Sounds.ColossusSlam", v8, 0.5, 0.7);
    local v9 = p7:GatherUI();

    if v9 then
        v9:Kick(0.8, 0.9);
    end;
end;

return u1;
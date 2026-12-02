-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local LocalPlayer = Players.LocalPlayer;
local GatherNode = require(script.Parent.GatherNode);
local Data = GatherNode.Data;
local u1 = setmetatable({}, GatherNode);
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(255, 224, 138);
local Color3_fromRGB_ret2 = Color3.fromRGB(196, 255, 150);

local function livingHeroes() -- Line: 13
    -- upvalues: Players (copy)
    local v2 = 0;

    for _, v in Players:GetPlayers() do
        local Character = v.Character;
        local v3;

        if Character then
            v3 = Character:GetAttribute("Health");
        else
            v3 = Character;
        end;

        if Character and (v3 == nil or v3 > 0) then
            v2 = v2 + 1;
        end;
    end;

    return v2;
end;

function u1.new(p4) -- Line: 25
    -- upvalues: GatherNode (copy), u1 (copy), Data (copy), LocalPlayer (copy)
    local v5 = GatherNode.new(p4);
    local u6 = setmetatable(v5, u1);
    u6.Name = "RingSkeleton";
    u6.InteractSound = false;

    local function sync() -- Line: 29
        -- upvalues: u6 (copy), Data (ref)
        local PromptUI = u6:GetPromptUI();

        if PromptUI and u6.Prompt then
            PromptUI:SetText(u6.Prompt, u6:GetPromptText());
        end;

        if u6.Prompt then
            u6.Prompt.HoldDuration = u6:Holding() and 0 or Data.Ring.Hold;
        end;
    end;

    if u6.Prompt then
        u6.Prompt.HoldDuration = Data.Ring.Hold;
    end;

    u6.Connects.Grip = LocalPlayer:GetAttributeChangedSignal("RingGrip"):Connect(sync);
    u6.Connects.Grips = p4:GetAttributeChangedSignal("Grips"):Connect(sync);
    u6:RefreshPrompt();

    return u6;
end;

function u1.Holding(p7) -- Line: 47
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("RingGrip") == true;
end;

function u1.GetPromptText(p8) -- Line: 51
    -- upvalues: Data (copy), livingHeroes (copy)
    local Ring = Data.Ring;

    if livingHeroes() <= 1 then
        return p8.Model:GetAttribute("SoloText") or Ring.Solo;
    end;

    if p8:Holding() then
        return Ring.Release;
    end;

    local v9 = p8.Model:GetAttribute("Grips") or 0;

    return v9 > 0 and `{Ring.Prompt}  {v9}/2` or Ring.Prompt;
end;

function u1.Hand(p10) -- Line: 63
    local Gem = p10.Model:FindFirstChild("Gem");

    return Gem and Gem.Position or p10.InteractionPart and p10.InteractionPart.Position;
end;

function u1.Interact(p11) -- Line: 68
end;

function u1.Gripped(p12, p13, p14) -- Line: 71
    -- upvalues: GatherNode (copy)
    local v15 = p12:Hand();

    if not v15 then
        return;
    end;

    GatherNode.Sound(p14 and "Sounds.RemainsSearch" or "Sounds.ChainRattle", v15, p14 and 0.6 or 0.35, p14 and 0.9 or 1.2);

    if p14 then
        GatherNode.Emit("Combat.DodgeDust", v15 - Vector3.new(0, 0.5, 0), 0.4);
    end;
end;

function u1.Pulled(p16, p17, p18) -- Line: 80
    -- upvalues: GatherNode (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v19 = p16:Hand();

    if not v19 then
        return;
    end;

    GatherNode.Emit("Combat.DodgeDust", v19, 1.2);
    GatherNode.Emit("OreHit", v19, 0.6);
    GatherNode.Sound("Sounds.CrownCrack", v19, 0.7, 0.9);
    GatherNode.Sound("Sounds.ChainSnap", v19, 0.45, 1.1);
    local v20 = p16:GatherUI();

    if v20 then
        v20:Callout(v19 + Vector3.new(0, 2, 0), p17 == "Champion" and "It won\'t let go" or (p17 == "Price" and "It takes its price" or "It comes loose"), p17 == "Ring" and Color3_fromRGB_ret or Color3_fromRGB_ret2);
    end;

    for _, descendant in p16.Model:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
        end;
    end;

    p16:FadeSpent(0.1);

    if p16.Prompt then
        p16.Prompt.Enabled = false;
    end;
end;

return u1;
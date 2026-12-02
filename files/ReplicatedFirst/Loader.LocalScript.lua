-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedFirst = game:GetService("ReplicatedFirst");
local LocalPlayer = Players.LocalPlayer;
task.spawn(function() -- Line: 8
    local StarterGui = game:GetService("StarterGui");

    for i = 1, 120 do
        if pcall(StarterGui.SetCore, StarterGui, "ResetButtonCallback", false) then
            return;
        end;

        task.wait(0.25);
        local _ = i;
    end;
end);
local v1 = require(script:WaitForChild("Loading")).Get();
ReplicatedFirst:RemoveDefaultLoadingScreen();

if v1.Arrived then
    v1:Show(nil, "Waking the forest…");
    v1:SetStep(1);
else
    v1:Show("SETTING OUT", "Finding the road…");
end;

if not game:IsLoaded() then
    game.Loaded:Wait();
end;

v1:SetStep(1, "Waking the forest…");
local os_clock_ret = os.clock();

while not LocalPlayer:GetAttribute("EffectsWarmed") and os.clock() - os_clock_ret < 25 do
    task.wait(0.1);
end;

LocalPlayer:SetAttribute("Loaded", true);
v1:SetStep(2, "Gathering the party…");
local os_clock_ret2 = os.clock();
local v2 = false;

while not LocalPlayer:GetAttribute("UIReady") do
    local Attribute = LocalPlayer:GetAttribute("Rejoining");

    if Attribute then
        if not v2 then
            v1:Show("REJOINING YOUR PARTY", Attribute);
            v2 = true;
        end;

        v1:SetStep(nil, Attribute);
        os_clock_ret2 = os.clock();
    elseif os.clock() - os_clock_ret2 >= 45 then
        break;
    end;

    task.wait(0.1);
end;

v1:SetStep(3, "Setting out…");
task.wait(0.5);
v1:SetStep(4);
v1:Hide();
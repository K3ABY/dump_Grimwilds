-- Decompiled with Potassium's decompiler.

local script_Banner = require(script.Banner);
local EncounterFX = game.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("EncounterFX");
local u2 = {
    Banner = function(p1) -- Line: 4, Name: Banner
        -- upvalues: script_Banner (copy)
        script_Banner.Show(p1);
    end
};

for _, child in script:GetChildren() do
    if child:IsA("ModuleScript") and child.Name ~= "Banner" then
        local success, result = pcall(require, child);

        if success and type(result) == "table" then
            for i, v in pairs(result) do
                if i ~= "Start" then
                    u2[i] = v;
                end;
            end;

            if result.Start then
                task.spawn(result.Start);
            end;
        else
            warn("[EncounterFX] " .. child.Name .. " failed: " .. tostring(result));
        end;
    end;
end;

EncounterFX.OnClientEvent:Connect(function(p3, ...) -- Line: 27
    -- upvalues: u2 (copy)
    local v4 = u2[p3];

    if v4 then
        task.spawn(v4, ...);
    end;
end);

return {};
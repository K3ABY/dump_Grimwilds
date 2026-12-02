-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");

return {
    EmberCard = function(p1) -- Line: 5, Name: EmberCard
        -- upvalues: Players (copy)
        local WellFX = Players.LocalPlayer:WaitForChild("PlayerScripts"):FindFirstChild("WellFX", true);

        if WellFX and WellFX:IsA("ModuleScript") then
            require(WellFX).Handle(nil, "Card", {
                Title = p1
            });
        end;
    end
};
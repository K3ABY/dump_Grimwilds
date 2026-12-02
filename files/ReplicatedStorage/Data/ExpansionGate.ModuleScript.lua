-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {
    Live = true
};

function u1.On() -- Line: 7
    -- upvalues: RunService (copy), u1 (copy)
    if RunService:IsStudio() and workspace:GetAttribute("StudioOldProgression") == true then
        return false;
    end;

    local v2 = u1.Live or RunService:IsStudio() and workspace:GetAttribute("MockData") == true;

    return v2;
end;

return u1;
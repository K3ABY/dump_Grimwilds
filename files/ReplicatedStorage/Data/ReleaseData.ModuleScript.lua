-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local BoostData = require(script.Parent.BoostData);
local u2 = {
    Id = "Launch",
    Suffix = "_Launch",

    Live = function() -- Line: 10, Name: Live
        -- upvalues: BoostData (copy), RunService (copy)
        if not BoostData.Testing then
            return true;
        end;

        local v1 = RunService:IsStudio();

        if v1 then
            if workspace:GetAttribute("MockData") == true then
                v1 = workspace:GetAttribute("StudioReleaseWipe") == true;
            else
                v1 = false;
            end;
        end;

        return v1;
    end
};

function u2.Store(p3) -- Line: 15
    -- upvalues: u2 (copy)
    if u2.Live() then
        p3 = p3 .. u2.Suffix or p3;
    end;

    return p3;
end;

return u2;
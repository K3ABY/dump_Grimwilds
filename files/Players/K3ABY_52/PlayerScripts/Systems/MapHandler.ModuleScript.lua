-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = { "Ready", "Life", "Rain", "Sight", "CovenTorch", "CovenStruggle", "CovenSound", "PromptSkin" };

function u1.new() -- Line: 6
    -- upvalues: u1 (copy), u2 (copy)
    local v3 = setmetatable({}, u1);
    v3.Name = "MapHandler";
    v3.Parts = {};

    for _, v in u2 do
        local v4 = require(script[v]);
        v3.Parts[v] = v4;
        task.spawn(v4.Start);
    end;

    return v3;
end;

return u1.new();
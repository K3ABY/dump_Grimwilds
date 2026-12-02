-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = { "RaceAura", "HeroAura", "States", "Jump", "Run", "Crouch", "Carry" };

function u1.new() -- Line: 6
    -- upvalues: u1 (copy), u2 (copy)
    local v3 = setmetatable({}, u1);
    v3.Name = "CharacterHandler";
    v3.Parts = {};

    for _, v in u2 do
        local v4 = require(script[v]);
        v3.Parts[v] = v4;
        task.spawn(v4.Start);
    end;

    return v3;
end;

return u1.new();
-- Decompiled with Potassium's decompiler.

local u1 = {
    Runes = { 0, 20, 40, 60 },
    ClassXP = { 0, 5, 15, 25 }
};

function u1.For(p2) -- Line: 6
    -- upvalues: u1 (copy)
    local v3 = tonumber(p2) or 1;
    local math_floor_ret = math.floor(v3);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, #u1.Runes);

    return u1.Runes[math_clamp_ret], u1.ClassXP[math_clamp_ret];
end;

return u1;
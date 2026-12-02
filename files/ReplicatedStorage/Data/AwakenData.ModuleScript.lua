-- Decompiled with Potassium's decompiler.

local StatData = require(script.Parent.StatData);
local u1 = {
    CoreId = 591,
    MinTier = 3,
    Mult = 1.2,
    Colour = Color3.fromRGB(150, 236, 214),
    Deep = Color3.fromRGB(38, 120, 104),
    Glow = Color3.fromRGB(104, 226, 196),
    Hex = "#96ecd6",
    Excluded = {
        Titles = true
    }
};

function u1.ScaleValue(p2, p3) -- Line: 14
    -- upvalues: StatData (copy), u1 (copy)
    if type(p3) ~= "number" or p3 <= 0 then
        return p3;
    end;

    local v4;

    if p2 == "BaseDamage" then
        v4 = true;
    else
        v4 = StatData.Flat and StatData.Flat[p2] == true;
    end;

    if not v4 then
        return math.floor(p3 * u1.Mult * 10 + 0.5) / 10;
    end;

    local math_floor_ret = math.floor(p3 * u1.Mult + 0.5);

    return math.max(p3 + 1, math_floor_ret);
end;

function u1.Scale(p5) -- Line: 25
    -- upvalues: u1 (copy)
    local v6 = {};

    for i, v in pairs(p5 or {}) do
        v6[i] = u1.ScaleValue(i, v);
    end;

    return v6;
end;

function u1.Eligible(p7) -- Line: 33
    -- upvalues: u1 (copy)
    if type(p7) ~= "table" or p7.IsEquipment ~= true then
        return false;
    end;

    if u1.Excluded[p7.Category] then
        return false;
    end;

    return (p7.Tier or 0) >= u1.MinTier;
end;

return u1;
-- Decompiled with Potassium's decompiler.

local StatData = require(script.Parent.StatData);
local u4 = {
    ShardId = 671,
    MinDread = 25,
    Mult = 1.25,
    Excluded = {
        Titles = true
    },
    Zones = {
        Forest = 1,
        HollowBelow = 2
    },
    ZoneMaterial = {
        HollowBelow = 236
    },
    Drops = {
        Elite = 0.03,
        Guardian = 0.5,
        Boss = 1
    },
    Steps = { {
            Shards = 2,
            Gold = 380,
            Material = 2
        }, {
            Shards = 3,
            Gold = 680,
            Material = 3
        }, {
            Shards = 4,
            Gold = 1060,
            Material = 4
        }, {
            Shards = 6,
            Gold = 1700,
            Material = 6,
            Zone = 3
        } },

    Tier = function(p1, p2) -- Line: 19, Name: Tier
        local v3 = type(p1) == "table" and (p1.Tier or 1) or 1;

        if p2 then
            v3 = v3 + 1 or v3;
        end;

        return v3;
    end
};

function u4.ScaleValue(p5, p6) -- Line: 24
    -- upvalues: StatData (copy), u4 (copy)
    if type(p6) ~= "number" or p6 <= 0 then
        return p6;
    end;

    local v7;

    if p5 == "BaseDamage" then
        v7 = true;
    else
        v7 = StatData.Flat and StatData.Flat[p5] == true;
    end;

    if not v7 then
        return math.floor(p6 * u4.Mult * 10 + 0.5) / 10;
    end;

    local math_floor_ret = math.floor(p6 * u4.Mult + 0.5);

    return math.max(p6 + 1, math_floor_ret);
end;

function u4.Scale(p8) -- Line: 35
    -- upvalues: u4 (copy)
    local v9 = {};

    for i, v in pairs(p8 or {}) do
        v9[i] = u4.ScaleValue(i, v);
    end;

    return v9;
end;

function u4.Eligible(p10) -- Line: 43
    -- upvalues: u4 (copy)
    if type(p10) == "table" and p10.IsEquipment == true then
        return not u4.Excluded[p10.Category];
    end;

    return false;
end;

function u4.Cost(p11, p12, p13, p14) -- Line: 50
    -- upvalues: u4 (copy)
    if not u4.Eligible(p11) then
        return nil, "This can\'t be tempered";
    end;

    if p12 then
        return nil, "Already tempered";
    end;

    local v15 = u4.Steps[p11.Tier or 1];

    if not v15 then
        return nil, "Already at the highest tier";
    end;

    local v16 = u4.Zones[p14] or 1;

    if v15.Zone and v16 < v15.Zone then
        return nil, "Legendary tempering needs a deeper zone";
    end;

    local v17 = {
        Shards = v15.Shards,
        Gold = v15.Gold
    };

    if (u4.Zones[p13] or v16) < v16 and u4.ZoneMaterial[p14] then
        v17.MaterialId = u4.ZoneMaterial[p14];
        v17.Material = v15.Material;
    end;

    return v17;
end;

return u4;
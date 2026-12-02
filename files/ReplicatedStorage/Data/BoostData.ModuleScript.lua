-- Decompiled with Potassium's decompiler.

local u1 = {
    Percent = {
        Favour = 10,
        Charm = 50,
        Feast = 25
    },
    Cap = 100,
    CharmsOpen = true,
    Testing = true,
    Passes = {
        Favour = {
            Name = "Runekeeper\'s Favour",
            Id = 2064218070
        },
        Seal = {
            Name = "Supporter\'s Seal",
            Id = 2064384691,
            Title = "Supporter"
        }
    }
};

local function count(p2) -- Line: 13
    local v3 = tonumber(p2) or 0;
    local math_floor_ret = math.floor(v3);

    return math.max(math_floor_ret, 0);
end;

local function flags(p4) -- Line: 17
    local v5 = {};

    if type(p4) == "table" then
        for i, v in p4 do
            if type(i) == "string" and v == true then
                v5[i] = true;
            end;
        end;
    end;

    return v5;
end;

function u1.Clean(p6) -- Line: 29
    -- upvalues: u1 (copy), flags (copy)
    local v7 = type(p6.Shop) == "table" and (p6.Shop or {}) or {};
    p6.Shop = v7;
    local v8 = tonumber(v7.Charms) or 0;
    local math_floor_ret = math.floor(v8);
    v7.Charms = math.max(math_floor_ret, 0);
    local v9 = tonumber(v7.Feasts) or 0;
    local math_floor_ret2 = math.floor(v9);
    v7.Feasts = math.max(math_floor_ret2, 0);
    local v10 = type(v7.Armed) == "table" and (v7.Armed or {}) or {};
    local v11 = {};
    v11.Charm = u1.CharmsOpen and v10.Charm == true;
    v11.Feast = v10.Feast == true;
    v7.Armed = v11;
    v7.Passes = flags(v7.Passes);
    v7.Bundles = flags(v7.Bundles);
    local v12 = type(v7.PendingTitle) == "table" and (v7.PendingTitle or {}) or {};
    v7.PendingTitle = {};

    for i, v in v12 do
        if type(i) == "string" and type(v) == "string" then
            v7.PendingTitle[i] = v;
        end;
    end;

    if not (u1.Testing or (type(v7.Used) ~= "table" or v7.Refunded == true)) then
        local Charms = v7.Charms;
        local v13 = tonumber(v7.Used.Charms) or 0;
        local math_floor_ret3 = math.floor(v13);
        v7.Charms = Charms + math.max(math_floor_ret3, 0);
        local Feasts = v7.Feasts;
        local v14 = tonumber(v7.Used.Feasts) or 0;
        local math_floor_ret4 = math.floor(v14);
        v7.Feasts = Feasts + math.max(math_floor_ret4, 0);
        v7.Refunded = true;
    end;

    return v7;
end;

function u1.NoteUsed(p15, p16, p17) -- Line: 53
    -- upvalues: u1 (copy)
    if not u1.Testing then
        return;
    end;

    local v18 = type(p15.Used) == "table" and (p15.Used or {}) or {};
    p15.Used = v18;
    local v19 = tonumber(v18[p16]) or 0;
    local math_floor_ret = math.floor(v19);
    local math_max_ret = math.max(math_floor_ret, 0);
    local v20 = tonumber(p17) or 0;
    local math_floor_ret2 = math.floor(v20);
    v18[p16] = math_max_ret + math.max(math_floor_ret2, 0);
end;

function u1.HasPass(p21, p22) -- Line: 60
    local v23;

    if type(p21) == "table" and type(p21.Shop) == "table" then
        v23 = p21.Shop;
    else
        v23 = false;
    end;

    local v24;

    if v23 == nil or type(v23.Passes) ~= "table" then
        v24 = false;
    else
        v24 = v23.Passes[p22] == true;
    end;

    return v24;
end;

function u1.PassKeyOf(p25) -- Line: 65
    -- upvalues: u1 (copy)
    for i, v in u1.Passes do
        if v.Id ~= 0 and v.Id == p25 then
            return i;
        end;
    end;

    return nil;
end;

function u1.Total(p26, p27, p28) -- Line: 74
    -- upvalues: u1 (copy)
    local v29 = 0;

    if p26 then
        v29 = v29 + u1.Percent.Favour;
    end;

    if p27 and u1.CharmsOpen then
        v29 = v29 + u1.Percent.Charm;
    end;

    if p28 then
        v29 = v29 + u1.Percent.Feast;
    end;

    return math.min(v29, u1.Cap);
end;

function u1.Summary(p30) -- Line: 82
    -- upvalues: u1 (copy)
    local v31 = u1.Clean(p30);

    return {
        Charms = v31.Charms,
        Feasts = v31.Feasts,
        Armed = table.clone(v31.Armed),
        Passes = table.clone(v31.Passes),
        Bundles = table.clone(v31.Bundles),
        CharmsOpen = u1.CharmsOpen
    };
end;

return u1;
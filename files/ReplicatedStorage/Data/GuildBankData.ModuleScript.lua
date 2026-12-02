-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local GuildData = require(script_Parent.GuildData);
local GuildCrestData = require(script_Parent.GuildCrestData);
local u9 = {
    MinGift = 10,
    MaxGift = 1000000,
    Quick = { 10, 100, 500, 1000 },
    BatchWindow = 900,
    PurchaseKeep = 10,
    SaveWait = 15,
    LevelPrices = { 200, 500, 600, 700, 900, 1200, 1600, 2000, 2500, 6000 },
    KindPrices = {
        Dye = { 150 }
    },
    ForgedPrices = { 600, 1800, 5000, 12000 },
    StylePrices = {
        Thread = 30000,
        Rune = 60000
    },
    SeasonPrices = {
        Coins = 8000,
        Ribbons = 20000
    },
    PlatePrices = {
        Marked = 2000,
        Banded = 4000,
        Laureled = 8000,
        Crowned = 12000
    },
    TagPrice = 800,
    TotalityPrices = {
        BlackSun = 50000,
        AllswornHem = 80000,
        Corona = { 30000, 60000, 100000 },
        Finial = { 25000, 50000, 90000 }
    },
    TotalityFallback = 60000,
    Prices = {},

    Key = function(p1, p2, p3) -- Line: 25, Name: Key
        -- upvalues: GuildCrestData (copy)
        if p1 == "Tag" then
            return "Tag:" .. tostring(p2);
        end;

        return GuildCrestData.OwnKey(p1, p2, p3);
    end,

    IsForged = function(p4) -- Line: 32, Name: IsForged
        local v5;

        if p4 == nil or p4.Feat == nil then
            v5 = false;
        else
            v5 = p4.Style == "Forged";
        end;

        return v5;
    end,

    Free = function(p6, p7) -- Line: 36, Name: Free
        -- upvalues: GuildData (copy), GuildCrestData (copy)
        if p6 == "Tag" then
            return p7 == GuildData.DefaultTagColour;
        end;

        local v8 = GuildCrestData.Get(p6, p7);

        if v8 then
            return (p7 == GuildCrestData.Default[p6] or v8.Only ~= nil) and true or v8.Free == true;
        end;

        return false;
    end
};

function u9.Owns(p10, p11, p12) -- Line: 45
    -- upvalues: u9 (copy)
    if u9.Free(p11, p12) then
        return true;
    end;

    local v13;

    if type(p10) == "table" then
        v13 = p10[u9.Key(p11, p12)] == true;
    else
        v13 = false;
    end;

    return v13;
end;

function u9.Steps(p14, p15, p16) -- Line: 50
    -- upvalues: GuildCrestData (copy)
    return GuildCrestData.Bought(p14, GuildCrestData.Get(p15, p16));
end;

function u9.Next(p17, p18, p19) -- Line: 54
    -- upvalues: GuildCrestData (copy), u9 (copy)
    local v20;

    if p18 == "Tag" then
        v20 = nil;
    else
        v20 = GuildCrestData.Get(p18, p19) or nil;
    end;

    if not u9.IsForged(v20) or u9.Free(p18, p19) then
        return not u9.Owns(p17, p18, p19) and 1 or nil;
    end;

    local v21 = GuildCrestData.Bought(p17, v20);

    if #u9.ForgedPrices <= v21 then
        return nil;
    end;

    return v21 + 1;
end;

local function plateTier(p22, p23) -- Line: 65
    -- upvalues: GuildCrestData (copy)
    local string_match = string.match;
    local v24 = tostring(p22);
    local v25 = tonumber(string_match(v24, "^Plate(%d+)$"));

    for _, v in GuildCrestData.History(p23) do
        if v.Season == v25 then
            return v.Tier;
        end;
    end;

    return nil;
end;

function u9.Price(p26, p27, p28, p29) -- Line: 75
    -- upvalues: u9 (copy), GuildCrestData (copy), plateTier (copy)
    local v30 = tonumber(p28) or 1;
    local math_floor_ret = math.floor(v30);
    local math_max_ret = math.max(math_floor_ret, 1);
    local v31 = u9.Prices[u9.Key(p26, p27, math_max_ret)];

    if v31 then
        return v31;
    end;

    if p26 == "Tag" then
        return u9.TagPrice;
    end;

    local v32 = GuildCrestData.Get(p26, p27);

    if not v32 then
        return nil;
    end;

    if tonumber(v32.Price) then
        return tonumber(v32.Price);
    end;

    if v32.Totality then
        local v33 = u9.TotalityPrices[v32.Totality];

        if type(v33) ~= "table" then
            return tonumber(v33) or u9.TotalityFallback;
        end;

        local v34 = tonumber(v32.TotalityTier) or 1;
        local math_floor_ret2 = math.floor(v34);

        return v33[math.clamp(math_floor_ret2, 1, #v33)];
    end;

    if v32.Feat then
        if v32.Style == "Forged" then
            return u9.ForgedPrices[math.clamp(math_max_ret, 1, #u9.ForgedPrices)];
        end;

        return u9.StylePrices[v32.Style] or u9.StylePrices.Rune;
    end;

    if v32.Season then
        if v32.Season == "Plate" then
            return u9.PlatePrices[plateTier(p27, p29) or "Marked"] or u9.PlatePrices.Marked;
        end;

        return u9.SeasonPrices[v32.Season] or u9.SeasonPrices.Ribbons;
    end;

    local v35 = GuildCrestData.Need(p26, p27);
    local math_clamp_ret = math.clamp(v35, 1, #u9.LevelPrices);
    local v36 = u9.KindPrices[p26];

    return v36 and v36[math_clamp_ret] or u9.LevelPrices[math_clamp_ret];
end;

function u9.PieceName(p37, p38, p39) -- Line: 109
    -- upvalues: GuildCrestData (copy), u9 (copy)
    if p37 == "Tag" then
        return tostring(p38) .. " tag";
    end;

    local v40 = GuildCrestData.Get(p37, p38);
    local v41 = v40 and v40.Name or (p38 == "None" and "Plain" or tostring(p38));
    local v42 = tonumber(p39) or 1;
    local math_floor_ret = math.floor(v42);

    if u9.IsForged(v40) then
        return v41 .. " " .. GuildCrestData.Numeral(math_floor_ret);
    end;

    return v41;
end;

function u9.CanBuy(p43, p44) -- Line: 122
    local v45;

    if p44 == "Leader" then
        v45 = true;
    elseif p44 == "Officer" and type(p43) == "table" then
        v45 = p43.OfficersBuy == true;
    else
        v45 = false;
    end;

    return v45;
end;

function u9.Grades(p46) -- Line: 126
    -- upvalues: GuildCrestData (copy)
    return GuildCrestData.Grades(GuildCrestData.Source(p46)) or {
        H = "",
        G = {}
    };
end;

function u9.Check(p47, p48, p49) -- Line: 130
    -- upvalues: GuildData (copy), u9 (copy), GuildCrestData (copy)
    if type(p47) ~= "table" or (type(p48) ~= "string" or type(p49) ~= "string") then
        return nil, nil, nil, "Pick a piece.";
    end;

    local v50 = type(p47.Owned) == "table" and (p47.Owned or {}) or {};
    local v51 = tonumber(p47.Level) or 1;
    local math_floor_ret = math.floor(v51);

    if p48 == "Tag" then
        if not GuildData.IsTagColour(p49) then
            return nil, nil, nil, "Pick a colour.";
        end;

        if u9.Owns(v50, p48, p49) then
            return nil, nil, nil, "That\'s already yours.";
        end;

        if math_floor_ret < GuildData.TagColourLevel then
            return nil, nil, nil, "Tag colours open at guild level " .. GuildData.TagColourLevel .. ".";
        end;

        return u9.Price(p48, p49), u9.Key(p48, p49), 1;
    end;

    local v52 = GuildCrestData.Get(p48, p49);

    if not (v52 and GuildCrestData.Usable(v52, p47.Id)) then
        return nil, nil, nil, "That piece can\'t be used.";
    end;

    if u9.Free(p48, p49) then
        return nil, nil, nil, "That piece is free.";
    end;

    if not GuildCrestData.Opens(p48, p49, math_floor_ret) then
        return nil, nil, nil, "That piece opens at guild level " .. GuildCrestData.Need(p48, p49) .. ".";
    end;

    local v53 = u9.Grades(p47);

    if not GuildCrestData.Earned(v52, v53) then
        return nil, nil, nil, "That piece needs " .. GuildCrestData.LockText(v52) .. ".";
    end;

    local v54 = u9.Next(v50, p48, p49);

    if not v54 then
        return nil, nil, nil, "That\'s already yours.";
    end;

    if v54 > 1 and GuildCrestData.Tier(v53, v52) < v54 then
        return nil, nil, nil, "That needs " .. GuildCrestData.FeatName(v52.Feat.Key) .. " " .. GuildCrestData.Numeral(v54) .. ".";
    end;

    return u9.Price(p48, p49, v54, v53), u9.Key(p48, p49, v54), v54;
end;

function u9.Missing(p55, p56) -- Line: 154
    -- upvalues: GuildCrestData (copy), u9 (copy)
    local v57 = type(p56) == "table" and type(p56.Owned) == "table" and (p56.Owned or {}) or {};

    for _, v in GuildCrestData.Slots do
        local v58;

        if type(p55) == "table" then
            v58 = p55[v] or nil;
        else
            v58 = nil;
        end;

        if v58 ~= nil and (GuildCrestData.Get(v, v58) and not u9.Owns(v57, v, v58)) then
            return v, v58;
        end;
    end;

    return nil;
end;

function u9.Grandfather(p59) -- Line: 165
    -- upvalues: GuildCrestData (copy), u9 (copy), GuildData (copy)
    GuildCrestData.Migrate(p59);

    if type(p59) ~= "table" or type(p59.Owned) == "table" then
        return false;
    end;

    local v60 = tonumber(p59.Level) or 1;
    local math_floor_ret = math.floor(v60);
    local v61 = u9.Grades(p59);
    local v62 = type(p59.Crest) == "table" and (p59.Crest or {}) or {};
    local v63 = {};

    for _, v in GuildCrestData.Slots do
        local v64 = v62[v];
        local v65 = GuildCrestData.Get(v, v64);

        if v65 and (not u9.Free(v, v64) and (GuildCrestData.Usable(v65, p59.Id) and (GuildCrestData.Opens(v, v64, math_floor_ret) and GuildCrestData.Earned(v65, v61)))) then
            v63[u9.Key(v, v64)] = true;

            if u9.IsForged(v65) then
                local v66 = GuildCrestData.Tier(v61, v65);
                local v67 = v;

                for i = 2, math.min(v66, #u9.ForgedPrices) do
                    v63[u9.Key(v67, v64, i)] = true;
                    local _ = i;
                end;
            end;
        end;
    end;

    local TagColour = p59.TagColour;

    if type(TagColour) == "string" and (GuildData.IsTagColour(TagColour) and not u9.Free("Tag", TagColour)) then
        v63[u9.Key("Tag", TagColour)] = true;
    end;

    p59.Owned = v63;

    return true;
end;

function u9.Strip(p68) -- Line: 192
    -- upvalues: GuildCrestData (copy), u9 (copy)
    local v69 = GuildCrestData.Migrate(p68);

    if type(p68) ~= "table" or type(p68.Owned) ~= "table" then
        return v69;
    end;

    if type(p68.Crest) == "table" then
        for _, v in GuildCrestData.Slots do
            local v70 = p68.Crest[v];

            if v70 ~= nil and (GuildCrestData.Get(v, v70) and not u9.Owns(p68.Owned, v, v70)) then
                p68.Crest[v] = GuildCrestData.Default[v];
                v69 = true;
            end;
        end;
    end;

    if p68.TagColour ~= nil and not u9.Owns(p68.Owned, "Tag", p68.TagColour) then
        p68.TagColour = nil;
        v69 = true;
    end;

    return v69;
end;

function u9.Week(p71, p72) -- Line: 211
    local v73;

    if type(p71) == "table" then
        v73 = p71.Gift or nil;
    else
        v73 = nil;
    end;

    if type(v73) ~= "table" or v73.W ~= p72 then
        return 0;
    end;

    local v74 = tonumber(v73.N) or 0;
    local math_floor_ret = math.floor(v74);

    return math.max(math_floor_ret, 0);
end;

return u9;
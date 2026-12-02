-- Decompiled with Potassium's decompiler.

local RaceData = require(game.ReplicatedStorage.Data.RaceData);

local function raceNames() -- Line: 3
    -- upvalues: RaceData (copy)
    local v1 = {};

    for i in RaceData.Races do
        table.insert(v1, i);
    end;

    table.sort(v1);

    return v1;
end;

local function variantNames() -- Line: 48
    -- upvalues: RaceData (copy)
    local v2 = {};
    local v3 = {};

    for _, v in RaceData.Races do
        for _, v4 in v.Variants or {} do
            if not (v4.Hidden or v2[v4.Name]) then
                v2[v4.Name] = true;
                table.insert(v3, v4.Name);
            end;
        end;
    end;

    table.sort(v3);

    return v3;
end;

return {
    Name = "setrace",
    Description = "Sets a player\'s race and variant, re-applies their look and swaps the race\'s stats and passives, e.g. setrace me Corvin Goose. Leave the variant out for the most common one.",
    Group = "Admin",
    Aliases = { "race" },
    Args = {
        {
            Type = "players",
            Name = "targets",
            Description = "The players to change"
        },
        {
            Name = "race",
            Description = "The race to set",
            Type = {
                Transform = function(p4) -- Line: 13, Name: Transform
                    -- upvalues: RaceData (copy)
                    local v5 = {};

                    for i in RaceData.Races do
                        table.insert(v5, i);
                    end;

                    table.sort(v5);

                    for _, v in v5 do
                        if string.lower(v) == string.lower(p4) then
                            return v;
                        end;
                    end;

                    return p4;
                end,

                Validate = function(p6) -- Line: 22, Name: Validate
                    -- upvalues: RaceData (copy)
                    if RaceData.Races[p6] then
                        return true;
                    end;

                    local table_concat = table.concat;
                    local v7 = {};

                    for i in RaceData.Races do
                        table.insert(v7, i);
                    end;

                    table.sort(v7);

                    return false, "Unknown race. Races: " .. table_concat(v7, ", ");
                end,

                Autocomplete = function(p8) -- Line: 29, Name: Autocomplete
                    -- upvalues: RaceData (copy)
                    local string_lower_ret = string.lower(p8 or "");
                    local v9 = {};
                    local v10 = {};

                    for i in RaceData.Races do
                        table.insert(v9, i);
                    end;

                    table.sort(v9);

                    for _, v in v9 do
                        local string_lower_ret2 = string.lower(v);

                        if string_lower_ret2 == string_lower_ret then
                            table.insert(v10, 1, v);
                        elseif string.find(string_lower_ret2, string_lower_ret, 1, true) then
                            table.insert(v10, v);
                        end;
                    end;

                    return v10;
                end,

                Parse = function(p11) -- Line: 43, Name: Parse
                    return p11;
                end
            }
        },
        {
            Name = "variant",
            Description = "The variant (name or title); leave out for the most common one",
            Optional = true,
            Type = {
                Transform = function(p12) -- Line: 63, Name: Transform
                    return p12;
                end,

                Validate = function() -- Line: 66, Name: Validate
                    return true;
                end,

                Autocomplete = function(p13) -- Line: 69, Name: Autocomplete
                    -- upvalues: variantNames (copy)
                    local string_lower_ret = string.lower(p13 or "");
                    local v14 = {};

                    for _, v in variantNames() do
                        local string_lower_ret2 = string.lower(v);

                        if string_lower_ret2 == string_lower_ret then
                            table.insert(v14, 1, v);
                        elseif string.find(string_lower_ret2, string_lower_ret, 1, true) then
                            table.insert(v14, v);
                        end;
                    end;

                    return v14;
                end,

                Parse = function(p15) -- Line: 82, Name: Parse
                    return p15;
                end
            }
        }
    }
};
-- Decompiled with Potassium's decompiler.

local StatData = require(game.ReplicatedStorage.Data.StatData);

local function GetSettableNames() -- Line: 6
    -- upvalues: StatData (copy)
    local v1 = {};

    for i in pairs(StatData.Stats) do
        table.insert(v1, i);
    end;

    for i in pairs(StatData.Attributes) do
        table.insert(v1, i);
    end;

    table.sort(v1);

    return v1;
end;

local function FindMatches(p2, p3) -- Line: 18
    local string_lower_ret = string.lower(p3 or "");
    local v4 = {};

    for _, v in ipairs(p2) do
        if string.lower(v) == string_lower_ret then
            table.insert(v4, 1, v);
        elseif string.find(string.lower(v), string_lower_ret, 1, true) then
            table.insert(v4, v);
        end;
    end;

    return v4;
end;

return {
    Name = "setstat",
    Description = "Sets a stat or attribute on players to an exact value.",
    Group = "Admin",
    Aliases = { "stat" },
    Args = {
        {
            Type = "players",
            Name = "targets",
            Description = "The players to modify"
        },
        {
            Name = "stat",
            Description = "The stat or attribute to set",
            Type = {
                Transform = function(p5) -- Line: 34, Name: Transform
                    -- upvalues: GetSettableNames (copy)
                    for _, v in ipairs((GetSettableNames())) do
                        if string.lower(v) == string.lower(p5) then
                            return v;
                        end;
                    end;

                    return p5;
                end,

                Validate = function(p6) -- Line: 43, Name: Validate
                    -- upvalues: StatData (copy), GetSettableNames (copy)
                    if StatData.Stats[p6] or StatData.Attributes[p6] then
                        return true;
                    end;

                    return false, "Unknown stat. Valid: " .. table.concat(GetSettableNames(), ", ");
                end,

                Autocomplete = function(p7) -- Line: 50, Name: Autocomplete
                    -- upvalues: FindMatches (copy), GetSettableNames (copy)
                    return FindMatches(GetSettableNames(), p7);
                end,

                Parse = function(p8) -- Line: 54, Name: Parse
                    return p8;
                end
            }
        },
        {
            Type = "number",
            Name = "value",
            Description = "The value to set it to"
        }
    }
};
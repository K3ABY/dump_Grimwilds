-- Decompiled with Potassium's decompiler.

local u1 = { {
        Name = "charms",
        Aliases = { "charm", "runecharm", "runecharms" }
    }, {
        Name = "feasts",
        Aliases = { "feast" }
    }, {
        Name = "favour",
        Aliases = { "favor", "pass" }
    } };

local function resolve(p2) -- Line: 7
    -- upvalues: u1 (copy)
    local string_lower_ret = string.lower(p2 or "");

    for _, v in u1 do
        if v.Name == string_lower_ret or table.find(v.Aliases, string_lower_ret) then
            return v.Name;
        end;
    end;

    return nil;
end;

return {
    Name = "giveboost",
    Description = "Gives players rune boosts, e.g. giveboost me charms 3, giveboost me feasts, giveboost me favour. A negative amount takes charms or feasts away; favour 0 removes the pass.",
    Group = "Admin",
    Aliases = { "boost", "addboost" },
    Args = {
        {
            Type = "players",
            Name = "targets",
            Description = "The players to give the boost to"
        },
        {
            Name = "boost",
            Description = "charms (+50% runes for one run each), feasts (+25% for the whole party for one run) or favour (the permanent +10% pass)",
            Type = {
                Transform = function(p3) -- Line: 18, Name: Transform
                    -- upvalues: resolve (copy)
                    return resolve(p3) or p3;
                end,

                Validate = function(p4) -- Line: 22, Name: Validate
                    -- upvalues: resolve (copy)
                    if resolve(p4) then
                        return true;
                    end;

                    return false, "Unknown boost. Boosts: charms, feasts, favour";
                end,

                Autocomplete = function(p5) -- Line: 29, Name: Autocomplete
                    -- upvalues: u1 (copy)
                    local string_lower_ret = string.lower(p5 or "");
                    local v6 = {};

                    for _, v in u1 do
                        if string.find(v.Name, string_lower_ret, 1, true) == 1 then
                            table.insert(v6, v.Name);
                        end;
                    end;

                    return v6;
                end,

                Parse = function(p7) -- Line: 40, Name: Parse
                    return p7;
                end
            }
        },
        {
            Type = "integer",
            Name = "amount",
            Description = "How many to give (charms and feasts are counted in runs). For favour, 0 removes it",
            Optional = true,
            Default = 1
        }
    }
};
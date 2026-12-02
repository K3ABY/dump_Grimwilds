-- Decompiled with Potassium's decompiler.

local ClassData = require(game.ReplicatedStorage.Data.ClassData);

local function GetClassNames() -- Line: 3
    -- upvalues: ClassData (copy)
    local v1 = {};

    for i in pairs(ClassData) do
        table.insert(v1, i);
    end;

    table.sort(v1);

    return v1;
end;

local function FindMatches(p2, p3) -- Line: 12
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
    Name = "class",
    Description = "Switches a player\'s class, swapping their weapon and action list.",
    Group = "Admin",
    Aliases = { "setclass" },
    Args = {
        {
            Type = "players",
            Name = "targets",
            Description = "The players to switch"
        },
        {
            Name = "class",
            Description = "The class to switch to",
            Type = {
                Transform = function(p5) -- Line: 30, Name: Transform
                    -- upvalues: GetClassNames (copy)
                    for _, v in ipairs((GetClassNames())) do
                        if string.lower(v) == string.lower(p5) then
                            return v;
                        end;
                    end;

                    return p5;
                end,

                Validate = function(p6) -- Line: 39, Name: Validate
                    -- upvalues: ClassData (copy), GetClassNames (copy)
                    if ClassData[p6] then
                        return true;
                    end;

                    return false, "Unknown class. Valid classes: " .. table.concat(GetClassNames(), ", ");
                end,

                Autocomplete = function(p7) -- Line: 46, Name: Autocomplete
                    -- upvalues: FindMatches (copy), GetClassNames (copy)
                    return FindMatches(GetClassNames(), p7);
                end,

                Parse = function(p8) -- Line: 50, Name: Parse
                    return p8;
                end
            }
        }
    }
};
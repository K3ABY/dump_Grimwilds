-- Decompiled with Potassium's decompiler.

local u1 = { "on", "off", "relock" };

return {
    Name = "seals",
    Description = "Saintsmire test. on lights all six seals, skips the Paladin unlock checks (Priest level, the ware, Dread) and sends the next road vote to the Saintsmire. off undoes it. relock locks your Paladin again so the unlock can play.",
    Group = "Admin",
    Aliases = { "saintsmire" },
    Args = {
        {
            Name = "mode",
            Description = "on, off or relock",
            Optional = true,
            Default = "on",
            Type = {
                Transform = function(p2) -- Line: 4, Name: Transform
                    return string.lower(p2);
                end,

                Validate = function(p3) -- Line: 8, Name: Validate
                    -- upvalues: u1 (copy)
                    if table.find(u1, p3) then
                        return true;
                    end;

                    return false, "Use on, off or relock";
                end,

                Autocomplete = function(p4) -- Line: 15, Name: Autocomplete
                    -- upvalues: u1 (copy)
                    local string_lower_ret = string.lower(p4 or "");
                    local v5 = {};

                    for _, v in u1 do
                        if string.find(v, string_lower_ret, 1, true) then
                            table.insert(v5, v);
                        end;
                    end;

                    return v5;
                end,

                Parse = function(p6) -- Line: 26, Name: Parse
                    return p6;
                end
            }
        }
    }
};
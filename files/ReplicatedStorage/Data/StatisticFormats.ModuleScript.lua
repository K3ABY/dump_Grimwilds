-- Decompiled with Potassium's decompiler.

local u1 = {
    Stats = {
        STAT_LURE = "%",
        STAT_LUCK = "%",
        STAT_CATCH = "x",
        STAT_MAX_WEIGHT = "lb",
        STAT_CONTROL = "x"
    }
};

function u1.TypeValue(p2, p3, p4) -- Line: 11
    -- upvalues: u1 (copy)
    local v5;

    if string.sub(p3, 1, 5) == "STAT_" then
        v5 = string.sub(p3, 6) or p3;
    else
        v5 = p3;
    end;

    if #string.split(v5, "_") > 1 then
        local string_split_ret = string.split(v5, "_");
        v5 = string_split_ret[1];

        for i = 2, #string_split_ret do
            v5 = v5 .. " " .. string_split_ret[i];
            local _ = i;
        end;
    end;

    local string_upper_ret = string.upper(v5);
    local string_upper_ret2 = string.upper(p4);

    if u1.Stats[p3] == "%" then
        return string_upper_ret, tostring(string_upper_ret2 * 100) .. "%";
    end;

    if u1.Stats[p3] == "x" then
        return string_upper_ret, tostring(string_upper_ret2) .. "x";
    end;

    if u1.Stats[p3] == "lb" then
        string_upper_ret2 = string_upper_ret2 .. " lb";
    end;

    return string_upper_ret, string_upper_ret2;
end;

function u1.ColorText(p6, p7, p8) -- Line: 39
    return `<font color="rgb({p7})">{p8}</font>`;
end;

return u1;
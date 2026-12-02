-- Decompiled with Potassium's decompiler.

local u10 = {
    GetMostUsedValue = function(p1, p2) -- Line: 3, Name: GetMostUsedValue
        local v3 = {};

        for _, v in pairs(p2) do
            if v3[v] then
                v3[v] = v3[v] + 1;
            else
                v3[v] = 1;
            end;
        end;

        local v4 = 0;
        local v5 = nil;

        for i, v in pairs(v3) do
            if v4 < v then
                v5 = i;
                v4 = v;
            end;
        end;

        return v5, v4;
    end,

    CombineTables = function(p6, ...) -- Line: 28, Name: CombineTables
        local v7 = {};

        for _, v in pairs({ ... }) do
            for _, v2 in pairs(v) do
                table.insert(v7, v2);
            end;
        end;

        return v7;
    end,

    CombineDictionaries = function(p8, ...) -- Line: 40, Name: CombineDictionaries
        local v9 = {};

        for _, v in pairs({ ... }) do
            for i, v2 in pairs(v) do
                v9[i] = v2;
            end;
        end;

        return v9;
    end
};

function u10.MergeTables(p11, ...) -- Line: 55
    -- upvalues: u10 (copy)
    local v12 = { ... };
    local v13 = u10:CloneTable(v12[1]);

    for i = 2, #v12 do
        local v14;

        if v12[i] then
            v14 = i;

            for _, v in pairs(v12[i]) do
                table.insert(v13, v);
            end;
        else
            v14 = i;
        end;
    end;

    return v13;
end;

function u10.CloneTable(p15, ...) -- Line: 70
    -- upvalues: u10 (copy)
    local v16 = {};

    for _, v in pairs({ ... }) do
        for i, v2 in pairs(v) do
            if type(v2) == "table" then
                v16[i] = u10:CloneTable(v2);
            else
                v16[i] = v2;
            end;
        end;
    end;

    return v16;
end;

function u10.CleanTable(p17, p18) -- Line: 86
    -- upvalues: u10 (copy)
    for i, v in pairs(p18) do
        if typeof(v) == "table" then
            if getmetatable(v) and v.Destroy then
                v:Destroy();
            else
                u10:CleanTable(v);
            end;
        elseif typeof(v) == "Instance" then
            v:Destroy();
        elseif typeof(v) == "RBXScriptConnection" then
            v:Disconnect();
        end;

        p18[i] = nil;
    end;
end;

return u10;
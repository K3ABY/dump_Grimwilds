-- Decompiled with Potassium's decompiler.

local Encounters = game:GetService("ReplicatedStorage"):WaitForChild("Data"):WaitForChild("Encounters");
local u1 = {};

local function isPickable(p2) -- Line: 4
    -- upvalues: u1 (copy)
    if u1[p2] ~= nil then
        return u1[p2];
    end;

    local v3;

    if p2:IsA("ModuleScript") and p2.Name ~= "Template" then
        local v4;
        v3, v4 = pcall(require, p2);

        if v3 then
            if type(v4) == "table" then
                v3 = v4.MapType ~= "Camp";
            else
                v3 = false;
            end;
        end;
    else
        v3 = false;
    end;

    u1[p2] = v3;

    return v3;
end;

local function encounterNames() -- Line: 17
    -- upvalues: Encounters (copy), u1 (copy)
    local v5 = {};

    for _, child in Encounters:GetChildren() do
        local v6;

        if u1[child] == nil then
            if child:IsA("ModuleScript") and child.Name ~= "Template" then
                local v7;
                v6, v7 = pcall(require, child);

                if v6 then
                    if type(v7) == "table" then
                        v6 = v7.MapType ~= "Camp";
                    else
                        v6 = false;
                    end;
                end;
            else
                v6 = false;
            end;

            u1[child] = v6;
        else
            v6 = u1[child];
        end;

        if v6 then
            table.insert(v5, child.Name);
        end;
    end;

    table.sort(v5);

    return v5;
end;

return {
    Name = "setencounter",
    Description = "Sets the next encounter. Swaps an open road vote to it, otherwise the next road vote offers only it. Use clear to undo.",
    Group = "Admin",
    Aliases = { "nextencounter" },
    Args = {
        {
            Name = "encounter",
            Description = "Encounter module name, e.g. RootmawCave, or clear",
            Type = {
                Transform = function(p8) -- Line: 29, Name: Transform
                    -- upvalues: encounterNames (copy)
                    local string_lower_ret = string.lower(p8);

                    if string_lower_ret == "clear" or string_lower_ret == "none" then
                        return "clear";
                    end;

                    for _, v in encounterNames() do
                        if string.lower(v) == string_lower_ret then
                            return v;
                        end;
                    end;

                    return p8;
                end,

                Validate = function(p9) -- Line: 42, Name: Validate
                    -- upvalues: Encounters (copy), u1 (copy)
                    if p9 == "clear" then
                        return true;
                    end;

                    local v10 = Encounters:FindFirstChild(p9);

                    if v10 then
                        local v11;

                        if u1[v10] == nil then
                            if v10:IsA("ModuleScript") and v10.Name ~= "Template" then
                                local v12;
                                v11, v12 = pcall(require, v10);

                                if v11 then
                                    if type(v12) == "table" then
                                        v11 = v12.MapType ~= "Camp";
                                    else
                                        v11 = false;
                                    end;
                                end;
                            else
                                v11 = false;
                            end;

                            u1[v10] = v11;
                        else
                            v11 = u1[v10];
                        end;

                        if v11 then
                            return true;
                        end;
                    end;

                    return false, "Unknown encounter";
                end,

                Autocomplete = function(p13) -- Line: 53, Name: Autocomplete
                    -- upvalues: encounterNames (copy)
                    local string_lower_ret = string.lower(p13 or "");
                    local v14 = {};

                    for _, v in encounterNames() do
                        local string_lower_ret2 = string.lower(v);

                        if string_lower_ret2 == string_lower_ret then
                            table.insert(v14, 1, v);
                        elseif string.find(string_lower_ret2, string_lower_ret, 1, true) then
                            table.insert(v14, v);
                        end;
                    end;

                    if string.find("clear", string_lower_ret, 1, true) then
                        table.insert(v14, "clear");
                    end;

                    return v14;
                end,

                Parse = function(p15) -- Line: 70, Name: Parse
                    return p15;
                end
            }
        }
    }
};
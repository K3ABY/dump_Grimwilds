-- Decompiled with Potassium's decompiler.

local ItemsData = require(game.ReplicatedStorage.Data.ItemsData);

local function Compact(p1) -- Line: 3
    return string.lower(string.gsub(p1 or "", "%s+", ""));
end;

local function GetGivableItems() -- Line: 7
    -- upvalues: ItemsData (copy)
    local v2 = {};

    for i, v in pairs(ItemsData) do
        if type(i) == "number" and v.Class ~= "CraftItem" then
            table.insert(v2, v.Name);
        end;
    end;

    table.sort(v2);

    return v2;
end;

local function ResolveItem(p3) -- Line: 18
    -- upvalues: ItemsData (copy), GetGivableItems (copy)
    local v4 = tonumber(p3);

    if v4 and ItemsData[v4] then
        return ItemsData[v4].Name;
    end;

    local string_lower_ret = string.lower(string.gsub(p3 or "", "%s+", ""));

    for _, v in ipairs((GetGivableItems())) do
        if string.lower(string.gsub(v or "", "%s+", "")) == string_lower_ret then
            return v;
        end;
    end;

    return nil;
end;

return {
    Name = "giveitem",
    Description = "Gives players an item from ItemsData, e.g. giveitem me Iron 4",
    Group = "Admin",
    Aliases = { "give" },
    Args = {
        {
            Type = "players",
            Name = "targets",
            Description = "The players to give the item to"
        },
        {
            Name = "item",
            Description = "Item name without spaces, or its ItemId",
            Type = {
                Transform = function(p5) -- Line: 33, Name: Transform
                    -- upvalues: ResolveItem (copy)
                    return ResolveItem(p5) or p5;
                end,

                Validate = function(p6) -- Line: 37, Name: Validate
                    -- upvalues: ResolveItem (copy)
                    if ResolveItem(p6) then
                        return true;
                    end;

                    return false, "Unknown item. Type the name without spaces, e.g. RubyDagger, or its ItemId";
                end,

                Autocomplete = function(p7) -- Line: 44, Name: Autocomplete
                    -- upvalues: GetGivableItems (copy)
                    local string_lower_ret = string.lower(string.gsub(p7 or "", "%s+", ""));
                    local v8 = {};
                    local v9 = {};

                    for _, v in ipairs((GetGivableItems())) do
                        local string_gsub_ret = string.gsub(v, "%s+", "");

                        if string.lower(string.gsub(v or "", "%s+", "")) == string_lower_ret then
                            table.insert(v8, string_gsub_ret);
                        elseif string.find(string.lower(string.gsub(v or "", "%s+", "")), string_lower_ret, 1, true) then
                            table.insert(v9, string_gsub_ret);
                        end;
                    end;

                    for _, v in ipairs(v9) do
                        table.insert(v8, v);
                    end;

                    return v8;
                end,

                Parse = function(p10) -- Line: 61, Name: Parse
                    -- upvalues: ResolveItem (copy)
                    return ResolveItem(p10);
                end
            }
        },
        {
            Type = "integer",
            Name = "quantity",
            Description = "How many to give",
            Optional = true,
            Default = 1
        }
    }
};
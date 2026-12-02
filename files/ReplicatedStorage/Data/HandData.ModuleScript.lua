-- Decompiled with Potassium's decompiler.

local WeaponData = require(script.Parent.WeaponData);
local ItemsData = require(script.Parent.ItemsData);
local u2 = {
    TwoHandedTypes = {
        Staff = true,
        Bow = true,
        Fist = true,
        Fists = true,
        Greatsword = true,
        Lantern = true
    },

    WeaponType = function(p1) -- Line: 15, Name: WeaponType
        -- upvalues: WeaponData (copy)
        if p1 then
            p1 = WeaponData[p1];
        end;

        if p1 then
            p1 = p1.WeaponType or p1.Type;
        end;

        return p1;
    end
};

function u2.WeaponIsTwoHanded(p3) -- Line: 20
    -- upvalues: u2 (copy)
    local v4 = u2.WeaponType(p3);
    local v5;

    if v4 == nil then
        v5 = false;
    else
        v5 = u2.TwoHandedTypes[v4] == true;
    end;

    return v5;
end;

function u2.ItemIsTwoHanded(p6) -- Line: 25
    -- upvalues: ItemsData (copy), u2 (copy)
    if p6 then
        p6 = ItemsData[p6];
    end;

    if type(p6) ~= "table" or p6.Category ~= "Weapons" then
        return false;
    end;

    if p6.TwoHanded_ == nil then
        return u2.WeaponIsTwoHanded(p6.Weapon_ or p6.ItemName);
    end;

    return p6.TwoHanded_ == true;
end;

return u2;
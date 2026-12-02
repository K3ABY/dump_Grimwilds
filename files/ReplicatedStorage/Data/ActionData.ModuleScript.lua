-- Decompiled with Potassium's decompiler.

local EffectData = require(script.Parent.EffectData);
local u1 = {};
local u2 = {
    Damage = "Damage",
    Mana = "Mana",
    ManaPerUse = "Mana"
};

for _, v in ipairs({ "Heroes", "Grimwood", "HollowBelow" }) do
    for i, v2 in pairs(require(script:WaitForChild(v))) do
        u1[i] = v2;
    end;
end;

function u1.GetScaling(p3, p4) -- Line: 37
    -- upvalues: u1 (copy)
    local u5 = u1[p3];

    if type(u5) ~= "table" then
        return {};
    end;

    local v6 = u5.ScalingRows or u5.StanceScaling;

    if u5.Damage == nil and (v6 == nil and u5.CrossShare == nil) then
        return {};
    end;

    local u7 = u5.DamageType or "Physical";
    local v8;

    if type(u5.CrossShare) == "number" then
        v8 = u5.CrossShare or nil;
    else
        v8 = nil;
    end;

    local v9 = nil;

    if type(p4) == "string" then
        local ClassData = require(script.Parent.ClassData);
        local v10 = ClassData[p4];

        if type(v10) ~= "table" then
            for i, v in pairs(ClassData) do
                if type(i) == "string" and string.lower(i) == string.lower(p4) then
                    v10 = v;
                    break;
                end;
            end;
        end;

        if type(v10) == "table" and type(v10.Passives) == "table" then
            local PassiveData = require(script.Parent.PassiveData);

            for i in pairs(v10.Passives) do
                local v11 = PassiveData[i];
                local v12;

                if type(v11) == "table" and type(v11.Values) == "table" then
                    v12 = v11.Values.CrossShare;
                else
                    v12 = false;
                end;

                if type(v12) == "number" then
                    v9 = v12;
                    break;
                end;
            end;
        end;
    end;

    local u13 = u5.CrossStat or (v9 and "Holy" or "Magic");

    local function otherOf(p14) -- Line: 69
        -- upvalues: u13 (copy)
        if p14 == "Physical" then
            return u13;
        end;

        return (p14 == "Holy" or p14 == "Magic") and "Physical" or nil;
    end;

    local function resolve(p15) -- Line: 74
        -- upvalues: u5 (copy)
        if type(p15) == "string" and type(u5.Values) == "table" then
            return tonumber(u5.Values[p15]);
        end;

        return tonumber(p15);
    end;

    local function row(p16, p17, p18) -- Line: 78
        -- upvalues: u7 (copy), u13 (copy)
        local v19 = p18 or u7;
        local v20;

        if v19 == "Physical" then
            v20 = u13;
        else
            v20 = (v19 == "Holy" or v19 == "Magic") and "Physical" or nil;
        end;

        local v21 = {
            {
                Share = 1,
                Type = v19
            }
        };

        if v20 and (p17 and p17 > 0) then
            table.insert(v21, {
                Type = v20,
                Share = p17
            });
        end;

        return {
            Label = p16,
            Parts = v21
        };
    end;

    if type(v6) ~= "table" then
        return { (row(nil, v8 or v9)) };
    end;

    local v22 = {};

    for _, v in ipairs(v6) do
        local Label = v.Label;
        local Share = v.Share;
        local v23;

        if type(Share) == "string" and type(u5.Values) == "table" then
            v23 = tonumber(u5.Values[Share]);
        else
            v23 = tonumber(Share);
        end;

        local v24 = row(Label, v23 or (v8 or v9), v.Type);
        table.insert(v22, v24);
    end;

    return v22;
end;

function u1.FormatDescription(p25, p26) -- Line: 97
    -- upvalues: u1 (copy), EffectData (copy), u2 (copy)
    local v27 = u1[p25];

    if not (v27 and v27.Description) then
        return "";
    end;

    local v28 = {
        Damage = v27.Damage,
        Mana = v27.ManaCost,
        ManaPerUse = v27.ManaPerUse,
        Cooldown = v27.Cooldown
    };

    for i, v in pairs(v27.Values or {}) do
        v28[i] = v;
    end;

    local Description = v27.Description;

    if p26 then
        return EffectData.FormatTemplate(Description, v28, u2);
    end;

    if v27.Cooldown == 1 then
        Description = Description .. " Can\'t be used two turns in a row.";
    elseif v27.Cooldown and v27.Cooldown > 1 then
        Description = Description .. " Can\'t be used again for {Cooldown} turns.";
    end;

    return EffectData.FormatTemplate(Description, v28, u2);
end;

return u1;
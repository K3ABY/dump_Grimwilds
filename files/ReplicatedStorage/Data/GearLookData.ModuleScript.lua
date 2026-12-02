-- Decompiled with Potassium's decompiler.

local u1 = {
    SpecialTier = 4,
    Named = {
        ["Alms Charm"] = true,
        ["Barrow-Crown Shard"] = true,
        ["Blade\'s Cowl"] = true,
        ["Drowned Handbell"] = true,
        ["Gloom-Eye Ring"] = true,
        ["Grizzle\'s Fang Necklace"] = true,
        ["Hermit\'s Knot"] = true,
        ["King\'s Coin Necklace"] = true,
        ["Lookout\'s Spyglass"] = true,
        ["Mother\'s Silk Shroud"] = true,
        ["Oathbound Signet"] = true,
        ["Plunderer\'s Purse"] = true,
        ["Pocket Cap"] = true,
        ["Silver Eye"] = true,
        ["Swindler\'s Hoop"] = true,
        ["Thornbound Bracer"] = true,
        ["Wayside Ward"] = true,
        ["Wickerheart Charm"] = true,
        ["Wishing Coin"] = true,
        ["Wyrmtooth Charm"] = true
    }
};

function u1.IsNamed(p2) -- Line: 28
    -- upvalues: u1 (copy)
    local v3;

    if type(p2) == "table" then
        v3 = u1.Named[p2.Name or ""] == true;
    else
        v3 = false;
    end;

    return v3;
end;

function u1.IsSpecial(p4) -- Line: 32
    -- upvalues: u1 (copy)
    if type(p4) == "table" and p4.IsEquipment == true then
        return (p4.Tier or 0) >= u1.SpecialTier and true or (p4.Cursed == true and true or u1.IsNamed(p4));
    end;

    return false;
end;

return u1;
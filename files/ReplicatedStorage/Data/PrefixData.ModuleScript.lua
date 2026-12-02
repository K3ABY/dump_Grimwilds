-- Decompiled with Potassium's decompiler.

local u1 = {
    Qualities = {
        [0] = {
            Name = "Flawed",
            Hex = "#ff8a7a",
            Weight = 22,
            Colour = Color3.fromRGB(255, 138, 122),
            Well = Color3.fromRGB(196, 110, 98)
        },
        [1] = {
            Name = "Plain",
            Hex = "#e8dcc0",
            Weight = 37,
            Colour = Color3.fromRGB(232, 220, 192),
            Well = Color3.fromRGB(201, 192, 168)
        },
        [2] = {
            Name = "Fine",
            Hex = "#a8e08a",
            Weight = 28,
            Colour = Color3.fromRGB(168, 224, 138),
            Well = Color3.fromRGB(140, 186, 118)
        },
        [3] = {
            Name = "Superb",
            Hex = "#8fc4ff",
            Weight = 10,
            Colour = Color3.fromRGB(143, 196, 255),
            Well = Color3.fromRGB(150, 170, 200)
        },
        [4] = {
            Name = "Masterwork",
            Hex = "#ffd479",
            Weight = 3,
            Colour = Color3.fromRGB(255, 212, 121),
            Well = Color3.fromRGB(214, 176, 96)
        }
    },
    Cost = { 18, 33, 54, 90, 144 },
    SteadyCost = 0.7,
    Groups = {
        Weapons = "Weapon",
        OffHand = "Armor",
        Helmets = "Armor",
        Chest = "Armor",
        Legs = "Armor",
        Boots = "Armor",
        Rings = "Trinket",
        Earrings = "Trinket",
        Neck = "Trinket",
        Back = "Trinket",
        Waist = "Trinket"
    },
    Pools = {
        Weapon = { {
                Key = "Broken",
                Quality = 0,
                Percent = -12
            }, {
                Key = "Clumsy",
                Quality = 0,
                Percent = -10
            }, {
                Key = "Dull",
                Quality = 0,
                Percent = -8
            }, {
                Key = "Keen",
                Quality = 1,
                Percent = 4
            }, {
                Key = "Swift",
                Quality = 1,
                Percent = 5
            }, {
                Key = "Heavy",
                Quality = 1,
                Percent = 6
            }, {
                Key = "Sharp",
                Quality = 2,
                Percent = 9
            }, {
                Key = "Deadly",
                Quality = 2,
                Percent = 10
            }, {
                Key = "Brutal",
                Quality = 2,
                Percent = 11
            }, {
                Key = "Vicious",
                Quality = 3,
                Percent = 15
            }, {
                Key = "Savage",
                Quality = 3,
                Percent = 17
            }, {
                Key = "Fabled",
                Quality = 4,
                Percent = 25
            } },
        Armor = { {
                Key = "Cracked",
                Quality = 0,
                Percent = -12
            }, {
                Key = "Flimsy",
                Quality = 0,
                Percent = -10
            }, {
                Key = "Stiff",
                Quality = 0,
                Percent = -8
            }, {
                Key = "Sturdy",
                Quality = 1,
                Percent = 4
            }, {
                Key = "Padded",
                Quality = 1,
                Percent = 5
            }, {
                Key = "Light",
                Quality = 1,
                Percent = 6
            }, {
                Key = "Hale",
                Quality = 2,
                Percent = 9
            }, {
                Key = "Guarded",
                Quality = 2,
                Percent = 10
            }, {
                Key = "Fleet",
                Quality = 2,
                Percent = 11
            }, {
                Key = "Warding",
                Quality = 3,
                Percent = 15
            }, {
                Key = "Bastion",
                Quality = 3,
                Percent = 17
            }, {
                Key = "Unbroken",
                Quality = 4,
                Percent = 25
            } },
        Trinket = { {
                Key = "Tarnished",
                Quality = 0,
                Percent = -12
            }, {
                Key = "Cheap",
                Quality = 0,
                Percent = -10
            }, {
                Key = "Dim",
                Quality = 0,
                Percent = -8
            }, {
                Key = "Lucky",
                Quality = 1,
                Percent = 4
            }, {
                Key = "Brisk",
                Quality = 1,
                Percent = 5
            }, {
                Key = "Calm",
                Quality = 1,
                Percent = 6
            }, {
                Key = "Precise",
                Quality = 2,
                Percent = 9
            }, {
                Key = "Nimble",
                Quality = 2,
                Percent = 10
            }, {
                Key = "Soothing",
                Quality = 2,
                Percent = 11
            }, {
                Key = "Vampiric",
                Quality = 3,
                Percent = 15
            }, {
                Key = "Arcane",
                Quality = 3,
                Percent = 16
            }, {
                Key = "Menacing",
                Quality = 3,
                Percent = 17
            }, {
                Key = "Pristine",
                Quality = 4,
                Percent = 25
            } }
    }
};
local u2 = {};

for i, v in u1.Pools do
    u2[i] = {};
    local v3 = i;

    for _, v2 in v do
        u2[v3][v2.Key] = v2;
    end;
end;

function u1.Group(p4) -- Line: 88
    -- upvalues: u1 (copy)
    return u1.Groups[p4];
end;

u1.Renamed = {
    Hearty = "Vampiric"
};

function u1.Find(p5, p6) -- Line: 94
    -- upvalues: u1 (copy), u2 (copy)
    local v7 = u1.Groups[p5];

    if p6 then
        p6 = u1.Renamed[p6] or p6;
    end;

    return v7 and (p6 and u2[v7][p6]) or nil;
end;

function u1.Sources(p8, p9) -- Line: 102
    local v10 = {};

    for _, v in { p8 or {}, p9 or {} } do
        for i, v2 in v do
            if i ~= "BaseDamage" and (type(v2) == "number" and v2 ~= 0) then
                v10[i] = (v10[i] or 0) + v2;
            end;
        end;
    end;

    return v10;
end;

function u1.Resolve(p11, p12, p13, p14) -- Line: 116
    -- upvalues: u1 (copy)
    local v15 = u1.Find(p11, p12);

    if not v15 then
        return nil;
    end;

    local v16 = {};

    for i, v in p14 or {} do
        local v17 = math.round(v * v15.Percent / 10) / 10;

        if v17 ~= 0 then
            v16[i] = v17;
        end;
    end;

    return v16, v15;
end;

function u1.Apply(p18, p19, p20, p21, p22) -- Line: 129
    -- upvalues: u1 (copy)
    local v23 = {};

    for i, v in p18 or {} do
        v23[i] = v;
    end;

    for i, v in u1.Resolve(p19, p20, p21, u1.Sources(p18, p22)) or {} do
        local v24 = (type(v23[i]) == "number" and (v23[i] or 0) or 0) + v;
        local v25;

        if v24 == 0 then
            v25 = nil;
        else
            v25 = math.round(v24 * 10) / 10 or nil;
        end;

        v23[i] = v25;
    end;

    return v23;
end;

function u1.CanReforge(p26, p27) -- Line: 143
    -- upvalues: u1 (copy)
    return next(u1.Sources(p26, p27)) ~= nil;
end;

function u1.CostFor(p28, p29) -- Line: 147
    -- upvalues: u1 (copy)
    local v30 = u1.Cost[math.clamp(p28 or 1, 1, #u1.Cost)];

    if (p29 or 0) >= 2 then
        v30 = math.round(v30 * u1.SteadyCost);
    end;

    return v30;
end;

function u1.Roll(p31, p32, p33) -- Line: 155
    -- upvalues: u1 (copy)
    if p33 then
        p33 = u1.Renamed[p33] or p33;
    end;

    local v34 = u1.Groups[p31];

    if v34 then
        v34 = u1.Pools[v34];
    end;

    if not v34 then
        return nil;
    end;

    local v35 = {};

    for _, v in v34 do
        if v.Key ~= p33 and (not p32 or v.Quality ~= 0) then
            v35[v.Quality] = (v35[v.Quality] or 0) + 1;
        end;
    end;

    local v36 = 0;
    local v37 = {};

    for _, v in v34 do
        local v38 = v35[v.Quality];

        if v38 and (v.Key ~= p33 and (not p32 or v.Quality ~= 0)) then
            local v39 = u1.Qualities[v.Quality].Weight / v38;
            v36 = v36 + v39;
            table.insert(v37, { v, v39 });
        end;
    end;

    local v40 = math.random() * v36;

    for _, v in v37 do
        v40 = v40 - v[2];

        if v40 <= 0 then
            return v[1].Key, v[1];
        end;
    end;

    local v41 = v37[#v37];
    local v42;

    if v41 then
        v42 = v41[1].Key;
    else
        v42 = v41;
    end;

    if v41 then
        v41 = v41[1];
    end;

    return v42, v41;
end;

return u1;
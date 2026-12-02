-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    Images = {
        Back = "rbxassetid://110918704132035",
        Banner = "rbxassetid://70573676238954",
        Bomb = "rbxassetid://119293407224403",
        Boots = "rbxassetid://121941068442913",
        Bow = "rbxassetid://118440136366555",
        Chest = "rbxassetid://79460536644773",
        Cloth = "rbxassetid://106510123461757",
        Coin = "rbxassetid://98656745014531",
        Dagger = "rbxassetid://78313436531879",
        Drop = "rbxassetid://88548105164956",
        Earring = "rbxassetid://83127640060706",
        Fang = "rbxassetid://97236009176512",
        Feather = "rbxassetid://110438731158988",
        Fist = "rbxassetid://100186803268526",
        Flintlock = "rbxassetid://135717790917230",
        Greatsword = "rbxassetid://133510817261323",
        Helmet = "rbxassetid://106585904765130",
        Herb = "rbxassetid://95804252593104",
        Hide = "rbxassetid://86073979205260",
        Horn = "rbxassetid://90770125859483",
        Key = "rbxassetid://117499026645837",
        Lantern = "rbxassetid://126468667493620",
        Longsword = "rbxassetid://104125880329416",
        Material = "rbxassetid://102048177757354",
        Meal = "rbxassetid://77610105567940",
        Meat = "rbxassetid://125280704305827",
        Neck = "rbxassetid://70544265590173",
        Ore = "rbxassetid://81739681438547",
        Potion = "rbxassetid://118963889061740",
        Rapier = "rbxassetid://125016812876502",
        Ring = "rbxassetid://133394543074637",
        Scale = "rbxassetid://77562517323585",
        Scroll = "rbxassetid://124159095284709",
        Shield = "rbxassetid://84927873599356",
        Spear = "rbxassetid://94716428956648",
        Staff = "rbxassetid://110206098677598",
        Sword = "rbxassetid://115991272979754",
        Tome = "rbxassetid://72543019839915",
        Trophy = "rbxassetid://127605478076612",
        Waist = "rbxassetid://82256923275226"
    },
    KeepArt = {
        [671] = true,
        [672] = true
    },
    Weapons = {
        Sword = "Sword",
        Longsword = "Longsword",
        Greatsword = "Greatsword",
        Rapier = "Rapier",
        Dagger = "Dagger",
        Staff = "Staff",
        Tome = "Tome",
        Bow = "Bow",
        Flintlocks = "Flintlock",
        Fists = "Fist",
        Fist = "Fist",
        Lantern = "Lantern",
        Spear = "Spear"
    },
    Categories = {
        Weapons = "Sword",
        OffHand = "Shield",
        Helmets = "Helmet",
        Chest = "Chest",
        Boots = "Boots",
        Back = "Back",
        Waist = "Waist",
        Neck = "Neck",
        Rings = "Ring",
        Earrings = "Earring",
        Gold = "Coin",
        Meals = "Meal",
        Potions = "Potion",
        Materials = "Material",
        Titles = "Material"
    },
    PotionRules = { { "pot", "Bomb" }, { "charge", "Bomb" }, { "horn", "Horn" }, { "banner", "Banner" }, { "honeycomb", "Herb" }, { "ribbon", "Scroll" }, { "quartz", "Material" } },
    MaterialRules = {
        { "schema", "Scroll" },
        { "pattern", "Scroll" },
        { "map", "Scroll" },
        { "ledger", "Scroll" },
        { "page", "Scroll" },
        { "chit", "Scroll" },
        { "key", "Key" },
        { "coin", "Coin" },
        { "pouch", "Coin" },
        { "feather", "Feather" },
        { "signet", "Trophy" },
        { "torc ring", "Trophy" },
        { "oath-seal", "Trophy" },
        { "cinder eye", "Trophy" },
        { "cartridge", "Trophy" },
        { "thornseer\'s eye", "Trophy" },
        { "fragment", "Trophy" },
        { "clapper", "Trophy" },
        { "eater\'s ember", "Trophy" },
        { "hex-knot", "Trophy" },
        { "witchfire wick", "Trophy" },
        { "hook", "Trophy" },
        { "heart-knot", "Trophy" },
        { "last scale", "Trophy" },
        { "bell-rope", "Trophy" },
        { "sackcloth", "Cloth" },
        { "sac", "Drop" },
        { "gland", "Drop" },
        { "glowsap", "Drop" },
        { "fang", "Fang" },
        { "tooth", "Fang" },
        { "tusk", "Fang" },
        { "claws", "Fang" },
        { "antler", "Fang" },
        { "marrow", "Fang" },
        { "knucklebone", "Fang" },
        { "bone", "Fang" },
        { "scale", "Scale" },
        { "shell", "Scale" },
        { "plate", "Scale" },
        { "hide", "Hide" },
        { "pelt", "Hide" },
        { "coilskin", "Hide" },
        { "cloth", "Cloth" },
        { "thread", "Cloth" },
        { "silk", "Cloth" },
        { "twine", "Cloth" },
        { "fibre", "Cloth" },
        { "veil", "Cloth" },
        { "meat", "Meat" },
        { "glowcap", "Herb" },
        { "root", "Herb" },
        { "shade", "Herb" },
        { "wood", "Herb" },
        { "seed", "Herb" },
        { "bulb", "Herb" },
        { "husk", "Herb" },
        { "bough", "Herb" },
        { "splinter", "Herb" },
        { "ruby", "Material" },
        { "sapphire", "Material" },
        { "emerald", "Material" },
        { "amber", "Material" },
        { "crystal", "Material" },
        { "dust", "Material" },
        { "quartz", "Material" },
        { "shard", "Material" },
        { "glass", "Material" },
        { "spinelight", "Material" },
        { "iron", "Ore" },
        { "coal", "Ore" },
        { "scrap", "Ore" },
        { "stone", "Ore" },
        { "chalk", "Ore" },
        { "ash", "Ore" }
    }
};

for i in string.gmatch(
    "Back:37,38,51,100,101,118,119,284,285,420,421,514,515,516,517,652,704,705,708,709,748,749,752,764,768,769,847,870;Banner:407;Bomb:128,129,850;Boots:33,34,102,103,194,195,496,497,498,499,500,501,883,884;Bow:228,229,230,231,542,543,544,545,679,680,681,843,844,879,880;Chest:11,12,55,56,86,87,92,93,136,137,144,145,152,153,160,161,168,169,176,177,184,185,192,193,260,261,268,269,440,441,442,443,444,445,446,447,448,449,450,451,452,453,454,455,456,457,458,459,460,461,462,463,464,465,466,467,596,597,598,599,601,602,603,604,620,621,622,623,642,643,646,647,788,789,792,793,796,797,800,801,804,805,808,809,812,813,816,817,824,825,828,829,832,833;Cloth:2,4,10,21,280,299,431,674;Coin:1,725,726;Dagger:24,25,45,46,65,66,67,68,546,547,548,549,690,691;Drop:9,23,432,724;Earring:198,199,200,201,202,203,204,205,206,207,208,209,210,211,292,293,510,511,512,513,557,700,701,711,742,746,751,767;Fang:6,8,22,60,235,554,722,723,734,740,840,874;Feather:61;Fist:69,70,71,72,73,74,75,76,77,239,240,530,531,532,533,595,686,687,872,873;Flintlock:656,657,658,659,660,661,662,663,664,665,694,695,786,787;Greatsword:248,249,250,251,252,253,254,255,256,257,526,527,528,529;Helmet:13,14,40,41,90,91,94,95,142,143,150,151,158,159,166,167,174,175,182,183,190,191,258,259,266,267,410,411,468,469,470,471,472,473,474,475,476,477,478,479,480,481,482,483,484,485,486,487,488,489,490,491,492,493,494,495,605,606,607,608,624,625,626,627,644,645,666,696,697,790,791,794,795,798,799,802,803,806,807,810,811,814,815,818,819,820,821,822,823,826,827,830,831,834,835,836,837,848,871;Herb:29,30,49,247,283,286,287,288,298,433,435,436,591,673;Hide:5,7,59,430,555;Horn:57;Key:590;Lantern:628,629,630,631,632,633,634,635,636,637,638,692,693,784,785;Longsword:609,610,611,612,613,614,615,616,617,782,783,845,846,875,876;Material:18,19,20,58,236,300,301,556,594,600,653,715,718,719;Meal:400,401,402,403,404,405;Meat:232;Neck:50,53,54,106,107,162,163,241,242,272,273,276,277,278,279,282,290,291,408,412,413,414,415,416,417,418,419,502,503,504,505,550,552,558,618,619,639,640,641,648,649,650,654,670,706,707,710,713,720,721,744,750,755,756,758,759,762,763,766;Ore:3,16,17,28,289,303,712;Potion:122,123,124,125,126,127,130,131,296,297;Rapier:770,771,772,773,774,775,776,777,778,779,780,781,849;Ring:35,36,108,109,110,111,112,113,114,115,116,117,120,121,178,179,245,246,274,275,294,295,409,506,507,508,509,551,553,667,702,703,716,717,747,757,761,765,839,885,886;Scale:233,234,302,434,437;Scroll:15,39,42,281,406,592,593,737,738;Shield:31,32,98,99,669;Staff:78,79,80,81,82,83,84,85,534,535,536,537,688,689,714,877,878;Sword:26,27,43,44,62,63,64,237,238,522,523,524,525;Tome:224,225,226,227,538,539,540,541,682,683,684,685;Trophy:675,676,677,678,727,728,729,730,731,732,733,735,736,739,741,838;Waist:47,48,52,96,97,104,105,170,171,243,244,518,519,520,521,651,655,668,698,699,743,745,753,754,760,841,842,881,882,887,888",
    "[^;]+"
) do
    local string_match_ret, v3 = string.match(i, "^(%w+):(.+)$");

    for i2 in string.gmatch(v3, "%d+") do
        u1[tonumber(i2)] = string_match_ret;
    end;
end;

u2.Map = u1;
local u4 = nil;
local u5 = nil;

local function items() -- Line: 70
    -- upvalues: u4 (ref)
    if u4 == nil then
        local success, result = pcall(require, script.Parent:FindFirstChild("ItemsData"));
        u4 = success and result and result or false;
    end;

    return u4 or nil;
end;

local function weapons() -- Line: 78
    -- upvalues: u5 (ref)
    if u5 == nil then
        local WeaponData = script.Parent:FindFirstChild("WeaponData");
        local success, result = pcall(function() -- Line: 81
            -- upvalues: WeaponData (copy)
            local v6 = WeaponData and require(WeaponData);

            return v6;
        end);
        u5 = success and result and result or false;
    end;

    return u5 or nil;
end;

local function rule(p7, p8) -- Line: 87
    local string_lower_ret = string.lower(p8 or "");

    for _, v in ipairs(p7) do
        if string.find(string_lower_ret, v[1], 1, true) then
            return v[2];
        end;
    end;

    return nil;
end;

function u2.Name(p9, p10) -- Line: 97
    -- upvalues: u1 (copy), u4 (ref), u2 (copy), u5 (ref), rule (copy)
    if type(p9) ~= "table" then
        return "Material";
    end;

    local v11 = tonumber(p9.ItemId);

    if v11 and u1[v11] then
        return u1[v11];
    end;

    if p9.Class == "CraftItem" and (p9.CraftItemId and (p10 or 0) < 2) then
        if u4 == nil then
            local success, result = pcall(require, script.Parent:FindFirstChild("ItemsData"));
            u4 = success and result and result or false;
        end;

        local v12 = u4 or nil;

        if v12 then
            v12 = v12[p9.CraftItemId];
        end;

        if v12 then
            return u2.Name(v12, (p10 or 0) + 1);
        end;
    end;

    if p9.Category ~= "Weapons" then
        return p9.Category == "Potions" and (rule(u2.PotionRules, p9.ItemName or p9.Name) or "Potion") or (p9.Category == "Materials" and (rule(u2.MaterialRules, p9.ItemName or p9.Name) or "Material") or (u2.Categories[p9.Category] or "Material"));
    end;

    if u5 == nil then
        local WeaponData = script.Parent:FindFirstChild("WeaponData");
        local success, result = pcall(function() -- Line: 81
            -- upvalues: WeaponData (copy)
            local v13 = WeaponData and require(WeaponData);

            return v13;
        end);
        u5 = success and result and result or false;
    end;

    local v14 = u5 or nil;
    local v15 = v14 and p9.Weapon_ and v14[p9.Weapon_];

    if v15 then
        v15 = v15.WeaponType or v15.Type;
    end;

    return u2.Weapons[v15] or "Sword";
end;

function u2.IsArt(p16) -- Line: 127
    -- upvalues: u2 (copy)
    local v17;

    if type(p16) == "table" and (u2.KeepArt[tonumber(p16.ItemId) or -1] == true and type(p16.ItemImage_) == "string") then
        v17 = p16.ItemImage_ ~= "";
    else
        v17 = false;
    end;

    return v17;
end;

function u2.For(p18) -- Line: 131
    -- upvalues: u2 (copy)
    if u2.IsArt(p18) then
        return p18.ItemImage_, true;
    end;

    return u2.Images[u2.Name(p18)] or u2.Images.Material, false;
end;

function u2.ForName(p19) -- Line: 138
    -- upvalues: u4 (ref), u2 (copy)
    if u4 == nil then
        local success, result = pcall(require, script.Parent:FindFirstChild("ItemsData"));
        u4 = success and result and result or false;
    end;

    local v20 = u4 or nil;
    local v21 = v20 and v20.NameToId and v20.NameToId[p19];

    if v21 then
        v21 = v20[v21];
    end;

    if v21 then
        return u2.For(v21);
    end;

    return u2.Images.Material, false;
end;

return u2;
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local ClassData = require(ReplicatedStorage.Data.ClassData);
local u1 = {
    Open = true,
    Currency = "Crowns",
    Price = 550,
    RepriceId = "Price550",
    RepriceRefund = 250,
    MasteryLevel = 45,
    Retired = {
        AstralMagister = 550,
        GlacialRegent = 550,
        SunwardAegis = 550,
        SolsticeKnight = 550,
        Lionheart = 550,
        AutumnStalker = 550
    },
    Skins = {
        EmberCourt = {
            Name = "Ember Court",
            Class = "Warrior",
            Shirt = 102439856004835,
            Pants = 110653651355857,
            Price = 550,
            Blurb = "Blackened plate edged in ember over a quilted gambeson, with a flame-crest tabard"
        },
        SellswordCaptain = {
            Name = "Sellsword Captain",
            Class = "Warrior",
            Shirt = 113755321825749,
            Pants = 127266801424387,
            Price = 550,
            Blurb = "A worn leather vest over a rust-red shirt, with a crimson sash and a sheathed blade"
        },
        BoneHarlequin = {
            Name = "Bone Harlequin",
            Class = "Rogue",
            Shirt = 125912725786555,
            Pants = 98373253216698,
            Price = 550,
            Blurb = "A diamond-checked jester\'s leathers in bone and black"
        },
        MoonlitShroud = {
            Name = "Moonlit Shroud",
            Class = "Rogue",
            Shirt = 112018828629846,
            Pants = 97805315097382,
            Price = 550,
            Blurb = "Midnight leather traced with silver crescents"
        },
        IronLotus = {
            Name = "Iron Lotus",
            Class = "Brawler",
            Shirt = 82636439328903,
            Pants = 139605277250180,
            Price = 550,
            Blurb = "A saffron gi bound with a black sash"
        },
        PitChampion = {
            Name = "Black Iron",
            Class = "Brawler",
            Shirt = 109582109601042,
            Pants = 126118229141503,
            Price = 550,
            Blurb = "A riveted black jerkin, oxblood wraps and iron-knuckled fists"
        },
        Rimecaller = {
            Name = "Rimecaller",
            Class = "Wizard",
            Shirt = 134083682939264,
            Pants = 120828970120000,
            Price = 550,
            Blurb = "A navy wool coat under a frost-crusted grey mantle and a lowered hood"
        },
        Runescribe = {
            Name = "Runescribe",
            Class = "Wizard",
            Shirt = 95096705391981,
            Pants = 105687559540469,
            Price = 550,
            Blurb = "An ink-black scholar\'s coat over a rune-inked tabard, with quill, ink and a scroll-case bandolier"
        },
        BrambleStalker = {
            Name = "Bramble Stalker",
            Class = "Ranger",
            Shirt = 128089539658782,
            Pants = 76091487502312,
            Price = 550,
            Blurb = "A mossy hooded cloak with a crow-feather mantle and thorn-bound bracers"
        },
        GreyWolfPathfinder = {
            Name = "Grey Wolf Pathfinder",
            Class = "Ranger",
            Shirt = 94708430273120,
            Pants = 118231031774912,
            Price = 550,
            Blurb = "A forest coat under a grey wolf-fur mantle"
        },
        AshenPenitent = {
            Name = "Ashen Penitent",
            Class = "Priest",
            Shirt = 121961525053316,
            Pants = 108695411120684,
            Price = 550,
            Blurb = "An ash-grey hooded robe lined with embers"
        },
        VerdantMender = {
            Name = "Verdant Mender",
            Class = "Priest",
            Shirt = 122760711410326,
            Pants = 116497049074294,
            Price = 550,
            Blurb = "A moss robe under a mantle of stitched leaves, with embroidered stoles, tinctures and a herb sickle"
        },
        FrostfangJarl = {
            Name = "Frostfang Jarl",
            Class = "Berserker",
            Shirt = 108376666271128,
            Pants = 74295155628920,
            Price = 550,
            Blurb = "A white wolf-pelt mantle over ring mail and blue knotwork"
        },
        Pyrebound = {
            Name = "Pyrebound",
            Class = "Berserker",
            Shirt = 107022333020408,
            Pants = 100419740027520,
            Price = 550,
            Blurb = "A singed oxblood cloak and ash-grey hood over a laced leather jerkin, with chained bandages"
        },
        SilverVeil = {
            Name = "Silver Veil",
            Class = "Mistwalker",
            Shirt = 116040819210088,
            Pants = 109306784574343,
            Price = 550,
            Blurb = "A pearl-buttoned silver doublet under a lace half-cape"
        },
        MidnightMoth = {
            Name = "Midnight Moth",
            Class = "Mistwalker",
            Shirt = 113915143841292,
            Pants = 130914550395871,
            Price = 550,
            Blurb = "Plum velvet with silver lapels and frog clasps under a fog-grey moth-wing cape"
        },
        BonemawChieftain = {
            Name = "Bonemaw Chieftain",
            Class = "Devourer",
            Shirt = 88864822264371,
            Pants = 73055423819515,
            Price = 550,
            Blurb = "A one-shoulder hide wrap edged in bone teeth, a tusk necklace and an ochre sash"
        },
        JadeSerpent = {
            Name = "Jade Serpent",
            Class = "Devourer",
            Shirt = 78777199793541,
            Pants = 84155095565289,
            Price = 550,
            Blurb = "A jade silk wrap robe with a gold serpent coiled around one sleeve"
        },
        LanternKeeper = {
            Name = "Lantern Keeper",
            Class = "Soulwarden",
            Shirt = 77188175395825,
            Pants = 124324770199903,
            Price = 550,
            Blurb = "A teal robe hung with brass lanterns over ghost-flame hems"
        },
        GraveLily = {
            Name = "Grave Lily",
            Class = "Soulwarden",
            Shirt = 90468877465272,
            Pants = 124795689026290,
            Price = 550,
            Blurb = "A black and ivory funeral robe grown with white lilies"
        },
        TempestHerald = {
            Name = "Tempest Herald",
            Class = "Stormslinger",
            Shirt = 124219421092032,
            Pants = 107947343481956,
            Price = 550,
            Blurb = "A brown double-breasted greatcoat under a two-tier storm-grey cape"
        },
        ThunderclapOutrider = {
            Name = "Thunderclap Outrider",
            Class = "Stormslinger",
            Shirt = 80123803232839,
            Pants = 95093496235110,
            Price = 550,
            Blurb = "A charcoal riding jacket, a storm-yellow scarf and a brass-ringed harness"
        },
        EclipseVigil = {
            Name = "Eclipse Vigil",
            Class = "Paladin",
            Shirt = 125884764893746,
            Pants = 137320748371065,
            Price = 550,
            Blurb = "Blackened plate under a charcoal surcoat stitched with a silver eclipse"
        },
        Dawnguard = {
            Name = "Dawnguard",
            Class = "Paladin",
            Shirt = 125068206459658,
            Pants = 95643065469669,
            Price = 550,
            Blurb = "A crimson brigandine studded with brass under a scalloped white mantle"
        },
        MasteryWarrior = {
            Name = "Knight-Commander",
            Class = "Warrior",
            Shirt = 71026558208277,
            Pants = 124531788006024,
            Mastery = true,
            Blurb = "A crimson quilted doublet under a steel gorget and pauldron, with a gold-bordered half-cape"
        },
        MasteryBerserker = {
            Name = "War-Chief",
            Class = "Berserker",
            Shirt = 115711896324374,
            Pants = 127377345773061,
            Mastery = true,
            Blurb = "A great bear-pelt cloak and an iron war-collar"
        },
        MasteryRogue = {
            Name = "Nightblade",
            Class = "Rogue",
            Shirt = 120809620151876,
            Pants = 115294504264292,
            Mastery = true,
            Blurb = "A charcoal mantle and cowl with a bandolier of knives"
        },
        MasteryMistwalker = {
            Name = "Fogweaver",
            Class = "Mistwalker",
            Shirt = 121627964815239,
            Pants = 132893329121765,
            Mastery = true,
            Blurb = "A long lavender-grey coat traced with silver embroidery"
        },
        MasteryBrawler = {
            Name = "Undefeated",
            Class = "Brawler",
            Shirt = 128853034124210,
            Pants = 125894317281565,
            Mastery = true,
            Blurb = "An open champion\'s coat and a steel title belt"
        },
        MasteryDevourer = {
            Name = "Thornwild",
            Class = "Devourer",
            Shirt = 71021677034843,
            Pants = 97872758432736,
            Mastery = true,
            Blurb = "A mantle of moss leaves, hunting charms and a bramble skirt"
        },
        MasteryWizard = {
            Name = "Archmage",
            Class = "Wizard",
            Shirt = 138462158830832,
            Pants = 136914541362352,
            Mastery = true,
            Blurb = "A long brown robe and hooded mantle with a focus crystal, a chained grimoire and a scroll case"
        },
        MasterySoulwarden = {
            Name = "Gravewarden",
            Class = "Soulwarden",
            Shirt = 117521773925916,
            Pants = 129293071477039,
            Mastery = true,
            Blurb = "A grey hooded mantle over a rune-marked navy robe"
        },
        MasteryRanger = {
            Name = "Huntmaster",
            Class = "Ranger",
            Shirt = 127208128220543,
            Pants = 91293692107753,
            Mastery = true,
            Blurb = "A long forest-green hunting coat under a tooled leather yoke, with a laced jerkin and a tooled quiver"
        },
        MasteryStormslinger = {
            Name = "Storm Marshal",
            Class = "Stormslinger",
            Shirt = 138456132203094,
            Pants = 77685244095200,
            Mastery = true,
            Blurb = "A black oilskin greatcoat lined in storm yellow, with a cartridge bandolier"
        },
        MasteryPriest = {
            Name = "Hierophant",
            Class = "Priest",
            Shirt = 100360984094980,
            Pants = 82933791139268,
            Mastery = true,
            Blurb = "A white star-brocade cope trimmed in gold over a cream alb"
        },
        MasteryPaladin = {
            Name = "Sunlord",
            Class = "Paladin",
            Shirt = 86137173507138,
            Pants = 132631537365168,
            Mastery = true,
            Blurb = "A sun-embroidered ivory tabard over strapped steel plate and mail"
        },
        GravePriest = {
            Name = "Grave Priest",
            Class = "Soulwarden",
            Shirt = 134050032373575,
            Pants = 118337664350917,
            Race = "Lichborn",
            Collar = "GravePriestCollar",
            Blurb = "A charcoal mantle and bone collar over a verdigris robe and dragon-skull tabard"
        },
        SoulChiefsChosen = {
            Name = "SoulChief\'s Chosen",
            Class = "Soulwarden",
            Shirt = 76304918173366,
            Pants = 125057240091727,
            Granted = true,
            Collar = "SoulChiefCollar",
            Blurb = "A charcoal mantle and bone collar over a navy robe and dragon-skull tabard"
        }
    },
    MasteryOrder = { "MasteryWarrior", "MasteryBerserker", "MasteryRogue", "MasteryMistwalker", "MasteryBrawler", "MasteryDevourer", "MasteryWizard", "MasterySoulwarden", "MasteryRanger", "MasteryStormslinger", "MasteryPriest", "MasteryPaladin" },
    SpecialOrder = { "GravePriest", "SoulChiefsChosen" },
    Order = { "EmberCourt", "SellswordCaptain", "BoneHarlequin", "MoonlitShroud", "IronLotus", "PitChampion", "Rimecaller", "Runescribe", "BrambleStalker", "GreyWolfPathfinder", "AshenPenitent", "VerdantMender", "FrostfangJarl", "Pyrebound", "SilverVeil", "MidnightMoth", "BonemawChieftain", "JadeSerpent", "LanternKeeper", "GraveLily", "TempestHerald", "ThunderclapOutrider", "EclipseVigil", "Dawnguard" },
    Classes = { "Warrior", "Rogue", "Brawler", "Wizard", "Ranger", "Priest" },
    Tabs = { "Warrior", "Berserker", "Rogue", "Mistwalker", "Brawler", "Devourer", "Wizard", "Soulwarden", "Ranger", "Stormslinger", "Priest", "Paladin" }
};

for i, v in u1.Skins do
    v.Id = i;

    if v.Mastery then
        v.Level = u1.MasteryLevel;
        v.Price = 0;
    end;

    if v.Race or v.Granted then
        v.Special = true;
        v.Price = 0;
    end;
end;

local function count(p2) -- Line: 79
    local v3 = tonumber(p2) or 0;
    local math_floor_ret = math.floor(v3);

    return math.max(math_floor_ret, 0);
end;

function u1.IsOpen() -- Line: 83
    -- upvalues: u1 (copy), RunService (copy)
    return u1.Open == true and true or RunService:IsStudio();
end;

function u1.Get(p4) -- Line: 87
    -- upvalues: u1 (copy)
    return type(p4) == "string" and u1.Skins[p4] or nil;
end;

function u1.Base(p5) -- Line: 91
    -- upvalues: ClassData (copy)
    local v6;

    if type(p5) == "string" then
        v6 = ClassData[p5];
    else
        v6 = false;
    end;

    if type(v6) == "table" then
        return p5;
    end;

    return nil;
end;

function u1.ClassLevel(p7, p8) -- Line: 97
    local v9;

    if type(p7) == "table" and type(p7.ClassData) == "table" then
        v9 = p7.ClassData.Classes;
    else
        v9 = false;
    end;

    local v10;

    if type(v9) == "table" then
        v10 = v9[p8];
    else
        v10 = false;
    end;

    return type(v10) == "table" and tonumber(v10.Level) or 0;
end;

function u1.RaceOf(p11) -- Line: 103
    local v12;

    if type(p11) == "table" then
        v12 = p11.Character;
    else
        v12 = false;
    end;

    return type(v12) == "table" and (type(v12.Race) == "string" and v12.Race) or nil;
end;

function u1.Earned(p13, p14, p15) -- Line: 108
    -- upvalues: u1 (copy)
    local v16 = u1.Get(p14);

    if not v16 then
        return false;
    end;

    if v16.Mastery == true then
        return u1.ClassLevel(p13, v16.Class) >= v16.Level;
    end;

    if v16.Race then
        return (p15 or u1.RaceOf(p13)) == v16.Race;
    end;

    return false;
end;

function u1.Usable(p17) -- Line: 120
    -- upvalues: u1 (copy)
    local v18;

    if p17 == nil then
        v18 = false;
    else
        v18 = p17.Mastery == true and true or (p17.Special == true and true or u1.IsOpen());
    end;

    return v18;
end;

function u1.Shows(p19, p20) -- Line: 124
    if not p19.Special then
        return true;
    end;

    if type(p20) ~= "table" then
        return false;
    end;

    local v21;

    if type(p20.Owned) == "table" and p20.Owned[p19.Id] == true then
        v21 = true;
    elseif type(p20.Earned) == "table" then
        v21 = p20.Earned[p19.Id] == true;
    else
        v21 = false;
    end;

    return v21;
end;

function u1.ForClass(p22, p23) -- Line: 130
    -- upvalues: u1 (copy)
    local v24 = u1.Base(p22);
    local v25 = {};

    for _, v in u1.MasteryOrder do
        local v26 = u1.Skins[v];

        if v26 and (v26.Class == v24 and not v26.Hidden) then
            table.insert(v25, v26);
        end;
    end;

    for _, v in u1.SpecialOrder do
        local v27 = u1.Skins[v];

        if v27 and (v27.Class == v24 and (not v27.Hidden and u1.Shows(v27, p23))) then
            table.insert(v25, v27);
        end;
    end;

    if not u1.IsOpen() then
        return v25;
    end;

    for _, v in u1.Order do
        local v28 = u1.Skins[v];

        if v28 and (v28.Class == v24 and not v28.Hidden) then
            table.insert(v25, v28);
        end;
    end;

    return v25;
end;

function u1.Clean(p29) -- Line: 155
    -- upvalues: u1 (copy)
    local v30 = type(p29.Shop) == "table" and (p29.Shop or {}) or {};
    p29.Shop = v30;
    local v31 = tonumber(v30.Crowns) or 0;
    local math_floor_ret = math.floor(v31);
    v30.Crowns = math.max(math_floor_ret, 0);
    local v32 = type(v30.Skins) == "table" and (v30.Skins or {}) or {};
    v30.Skins = v32;
    local v33 = {};

    if type(v32.Owned) == "table" then
        for i, v in v32.Owned do
            if type(i) == "string" and v == true then
                v33[i] = true;
            end;
        end;
    end;

    v32.Owned = v33;

    if v32.Repriced ~= u1.RepriceId then
        local v34 = 0;

        for i in v33 do
            local v35 = u1.Get(i);

            if v35 and not v35.Mastery or u1.Retired[i] then
                v34 = v34 + 1;
            end;
        end;

        local v36 = v34 * u1.RepriceRefund;
        v30.Crowns = v30.Crowns + v36;
        v32.Repriced = u1.RepriceId;
        v32.RepriceRefund = v36;
        local v37;

        if type(v30.Paid) == "table" then
            v37 = v30.Paid;
        else
            v37 = false;
        end;

        if v37 and v36 > 0 then
            local v38 = (tonumber(v37.CrownsSpent) or 0) - v36;
            v37.CrownsSpent = math.max(v38, 0);
        end;
    end;

    local v39 = 0;

    for i, v in u1.Retired do
        if v33[i] then
            v33[i] = nil;
            v39 = v39 + v;
        end;
    end;

    if v39 > 0 then
        v30.Crowns = v30.Crowns + v39;
        local v40 = tonumber(v32.RetiredRefund) or 0;
        local math_floor_ret2 = math.floor(v40);
        v32.RetiredRefund = math.max(math_floor_ret2, 0) + v39;
        local v41;

        if type(v30.Paid) == "table" then
            v41 = v30.Paid;
        else
            v41 = false;
        end;

        if v41 then
            local v42 = (tonumber(v41.CrownsSpent) or 0) - v39;
            v41.CrownsSpent = math.max(v42, 0);
        end;
    end;

    local v43 = {};

    if type(v32.Worn) == "table" then
        for i, v in v32.Worn do
            local v44 = u1.Get(v);

            if type(i) == "string" and (v44 and (v44.Class == i and (v33[v] or u1.Earned(p29, v)))) then
                v43[i] = v;
            end;
        end;
    end;

    v32.Worn = v43;

    return v30;
end;

function u1.Owns(p45, p46, p47) -- Line: 215
    -- upvalues: u1 (copy)
    local v48;

    if type(p45) == "table" and type(p45.Shop) == "table" then
        v48 = p45.Shop;
    else
        v48 = false;
    end;

    if v48 then
        if type(v48.Skins) == "table" then
            v48 = v48.Skins;
        else
            v48 = false;
        end;
    end;

    return v48 ~= nil and (type(v48.Owned) == "table" and v48.Owned[p46] == true) and true or u1.Earned(p45, p46, p47);
end;

function u1.Worn(p49, p50, p51) -- Line: 221
    -- upvalues: u1 (copy)
    local v52 = u1.Base(p50);
    local v53;

    if v52 then
        if type(p49) == "table" and type(p49.Shop) == "table" then
            v53 = p49.Shop;
        else
            v53 = false;
        end;
    else
        v53 = v52;
    end;

    if v53 then
        if type(v53.Skins) == "table" then
            v53 = v53.Skins;
        else
            v53 = false;
        end;
    end;

    if v53 then
        if type(v53.Worn) == "table" then
            v53 = v53.Worn[v52];
        else
            v53 = false;
        end;
    end;

    local v54 = u1.Get(v53);

    if v54 and (v54.Class == v52 and (u1.Usable(v54) and u1.Owns(p49, v53, p51))) then
        return v53;
    end;

    return nil;
end;

function u1.Clothing(p55, p56) -- Line: 233
    -- upvalues: u1 (copy)
    local v57 = u1.Get(p55);

    if not u1.Usable(v57) then
        return nil;
    end;

    if p56 == nil or u1.Base(p56) == v57.Class then
        return v57;
    end;

    return nil;
end;

function u1.Summary(p58) -- Line: 240
    -- upvalues: u1 (copy)
    local v59 = u1.Clean(p58);
    local v60 = {};

    for _, v in { u1.MasteryOrder, u1.SpecialOrder } do
        for _, v2 in v do
            if u1.Earned(p58, v2) then
                v60[v2] = true;
            end;
        end;
    end;

    return {
        Crowns = v59.Crowns,
        Owned = table.clone(v59.Skins.Owned),
        Earned = v60,
        Worn = table.clone(v59.Skins.Worn)
    };
end;

local function plain(p61) -- Line: 258
    return string.lower((tostring(p61):gsub("[^%w]", "")));
end;

function u1.Find(p62) -- Line: 262
    -- upvalues: u1 (copy)
    local string_lower_ret = string.lower((tostring(p62):gsub("[^%w]", "")));

    if string_lower_ret == "" then
        return nil;
    end;

    for i, v in u1.Skins do
        if string.lower((tostring(i):gsub("[^%w]", ""))) == string_lower_ret or string.lower((tostring(v.Name):gsub("[^%w]", ""))) == string_lower_ret then
            return v;
        end;
    end;

    return nil;
end;

return u1;
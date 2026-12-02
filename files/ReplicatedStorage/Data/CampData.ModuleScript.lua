-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local BannerData = require(ReplicatedStorage.Data.BannerData);
local VowData = require(ReplicatedStorage.Data.VowData);
local u1 = {
    KitSize = 3,
    Beasts = { "Bear", "Wolf", "Dire Wolf", "Spider", "Spiderling", "Carrion Raven", "Mossback Snapper", "Hollowed Stag" },
    Stations = {
        {
            Id = "Herbalist",
            Name = "Herbalist\'s Rack",
            Short = "Herbalist",
            Blurb = "Drying herbs, corked vials and a mortar worn smooth.",
            Tiers = { {
                    Title = "Full Shelves",
                    Price = 250,
                    Text = "Carry one more of each potion. A free Healing Draught at your first camp.",
                    Req = {
                        Type = "potions",
                        Count = 50
                    }
                }, {
                    Title = "Brewer\'s Mortar",
                    Price = 700,
                    Text = "Once per run, brew any one potion at camp.",
                    Req = {
                        Type = "clears",
                        Count = 5
                    }
                } }
        },
        {
            Id = "Cartographer",
            Name = "Cartographer\'s Table",
            Short = "Cartographer",
            Blurb = "Maps of the Grimwood, pinned flat with river stones.",
            Tiers = { {
                    Title = "Redrawn Paths",
                    Price = 450,
                    Text = "Once per run, redraw the path cards, or turn a face-down card under Grimwood Fog.",
                    Req = {
                        Type = "camps",
                        Count = 60
                    }
                }, {
                    Title = "Second Draft",
                    Price = 800,
                    Text = "A second redraw each run.",
                    Req = {
                        Type = "clear",
                        Dread = 10
                    }
                } }
        },
        {
            Id = "Bell",
            Name = "Trader\'s Bell",
            Short = "Trader\'s Bell",
            Blurb = "A brass bell on a post. The Merchant always seems to hear it.",
            Tiers = { {
                    Title = "Call the Merchant",
                    Price = 500,
                    Text = "Once per run, ring it to call the Merchant to this camp.",
                    Req = {
                        Type = "bought",
                        Count = 60
                    }
                }, {
                    Title = "Deeper Pockets",
                    Price = 800,
                    Text = "The Merchant stocks one more item.",
                    Req = {
                        Type = "bought",
                        Count = 200
                    }
                } }
        },
        {
            Id = "Whetstone",
            Key = true,
            Name = "Whetstone",
            Short = "Whetstone",
            Blurb = "A pedal wheel and a bucket of grit.",
            Tiers = { {
                    Title = "Reforging",
                    Price = 650,
                    Text = "Spend gold at camp to roll a new prefix on any piece of gear.",
                    Req = {
                        Type = "bossesDread",
                        Count = 3,
                        Dread = 5
                    }
                }, {
                    Title = "Steady Hand",
                    Price = 1000,
                    Text = "Reforging costs 30% less and never rolls a flawed prefix.",
                    Req = {
                        Type = "bossesAll",
                        Dread = 10
                    }
                } }
        },
        {
            Id = "Shrine",
            Key = true,
            Name = "Shrine of Oaths",
            Short = "Shrine of Oaths",
            Blurb = "Old stones that still remember what was sworn on them.",
            Tiers = { {
                    Title = "Camp Oath",
                    Price = 1000,
                    Text = "When you break camp, the shrine deals three oaths and your party votes on one. It holds until the next camp.",
                    Req = {
                        Type = "bossesAll",
                        Dread = 8
                    }
                }, {
                    Title = "Fourth Stone",
                    Price = 1800,
                    Text = "The shrine deals a fourth oath for the whole party, and the sworn oath\'s price is a quarter lighter.",
                    Req = {
                        Type = "bossesAll",
                        Dread = 15
                    }
                } }
        },
        {
            Id = "EclipseForge",
            Key = true,
            MinDread = 25,
            Name = "Eclipse Forge",
            Short = "Eclipse Forge",
            Blurb = "A hearth that only catches when the sun goes dark.",
            Tiers = { {
                    Title = "Tempering",
                    Price = 1200,
                    Text = "In the Eclipse, temper gear with Eclipse Shards and burn vows into it with Vowbrands.",
                    Req = {
                        Type = "clear",
                        Dread = 25
                    }
                }, {
                    Title = "Steady Brand",
                    Price = 1600,
                    Text = "A Vowbrand rolls two vows. Keep the one you want.",
                    Req = {
                        Type = "clearsAt",
                        Dread = 50,
                        Count = 3
                    }
                } }
        },
        {
            Id = "TrophyRack",
            Name = "Trophy Rack",
            Short = "Trophy Rack",
            Blurb = "Antlers, fangs and a skull or two, every one of them earned.",
            Tiers = { {
                    Title = "Mounted Trophy",
                    Price = 600,
                    Text = "Hang one of your trophies. Its perk holds for the whole party.",
                    Req = {
                        Type = "trophies",
                        Count = 1,
                        Rank = 1
                    }
                }, {
                    Title = "Second Hook",
                    Price = 1000,
                    Text = "Hang a second, different trophy.",
                    Req = {
                        Type = "trophies",
                        Count = 3,
                        Rank = 2
                    }
                } }
        },
        {
            Id = "Stewpot",
            Name = "Stewpot",
            Short = "Stewpot",
            Blurb = "A black iron pot that has never once been scrubbed.",
            Tiers = { {
                    Title = "Camp Cooking",
                    Price = 600,
                    Text = "Beasts drop Game Meat. Cook meals at the Craft bench and eat one at camp for your next fight.",
                    Req = {
                        Type = "beasts",
                        Count = 400
                    }
                } }
        },
        {
            Id = "Lectern",
            Name = "Augur\'s Lectern",
            Short = "Lectern",
            Blurb = "A book of omens, read by candlelight and never twice the same.",
            Tiers = { {
                    Title = "Second Reading",
                    Price = 750,
                    Text = "A free boon reroll at every camp. It doesn\'t stack.",
                    Req = {
                        Type = "slain",
                        Count = 1500
                    }
                }, {
                    Title = "Dog-Eared Page",
                    Price = 900,
                    Text = "When you reroll a boon draft, keep one card.",
                    Req = {
                        Type = "boons",
                        Count = 300
                    }
                } }
        }
    },
    TrophyRanks = { {
            Kills = 5,
            Dread = 0
        }, {
            Kills = 5,
            Dread = 15
        }, {
            Kills = 5,
            Dread = 30
        } },
    Trophies = {
        {
            Id = "OldGrizzle",
            Zone = "Forest",
            Name = "Grizzle\'s Head",
            Perk = "Thick Hide",
            Passive = "TrophyGrizzle",
            Glyph = "Wall",
            Text = "The first hit you take each fight is cut by {v}%.",
            Tint = { 222, 176, 120 },
            Ranks = { 10, 15, 20 }
        },
        {
            Id = "AlphasDen",
            Zone = "Forest",
            Name = "Alpha\'s Head",
            Perk = "Blood Scent",
            Passive = "TrophyAlpha",
            Glyph = "Dex",
            Text = "+{v}% damage to foes under half health.",
            Tint = { 236, 214, 170 },
            Ranks = { 3, 4, 5 }
        },
        {
            Id = "MotherSpiderNest",
            Zone = "Forest",
            Name = "Broodmother\'s Head",
            Perk = "Silkproof",
            Passive = "TrophySpider",
            Glyph = "Shield",
            Text = "Poison on you deals {v}% less.",
            Third = "Can\'t be Webbed.",
            Tint = { 170, 214, 140 },
            Ranks = { 10, 15, 20 }
        },
        {
            Id = "RaiderStockade",
            Zone = "Forest",
            Name = "Vane\'s Red Rag",
            Perk = "Plunder",
            Passive = "TrophyChief",
            Glyph = "Star",
            Text = "+{v}% gold from fights.",
            Tint = { 244, 206, 110 },
            Ranks = { 5, 8, 12 }
        },
        {
            Id = "TrollBridge",
            Zone = "Forest",
            Name = "Troll\'s Tusk",
            Perk = "Troll Blood",
            Passive = "TrophyTroll",
            Glyph = "Mend",
            Text = "Heal {v}% of your max health after each fight.",
            Tint = { 150, 204, 132 },
            Ranks = { 2, 3, 4 }
        },
        {
            Id = "GoblinFort",
            Zone = "Forest",
            Name = "The Fort Banner",
            Perk = "Haggler",
            Passive = "TrophyGoblin",
            Glyph = "Star",
            Text = "Merchant prices are {v}% lower.",
            Tint = { 226, 190, 96 },
            Ranks = { 3, 5, 8 }
        },
        {
            Id = "MurkwyrmWallow",
            Zone = "HollowBelow",
            Name = "Murkwyrm Head",
            Perk = "Wyrmhide",
            Passive = "TrophyWyrmhide",
            Glyph = "Hp",
            Text = "+{v}% max health.",
            Third = "Can\'t be Dragged Under.",
            Tint = { 132, 186, 120 },
            Ranks = { 2, 3, 4 }
        },
        {
            Id = "GloomhangDark",
            Zone = "HollowBelow",
            Name = "The Thornseer\'s Trap",
            Perk = "Hard to Swallow",
            Passive = "TrophyThornseer",
            Glyph = "Str",
            Text = "+{v}% damage to foes above three-quarters health.",
            Third = "Can\'t be Swallowed.",
            Tint = { 164, 204, 112 },
            Ranks = { 3, 4, 5 }
        },
        {
            Id = "OssarchCourt",
            Zone = "HollowBelow",
            Name = "The Ossarch\'s Mask",
            Perk = "Bone Ward",
            Passive = "TrophyOssarch",
            Glyph = "Shield",
            Text = "+{v} block chance.",
            Stat = "BlockChance",
            Tint = { 214, 200, 228 },
            Ranks = { 1, 2, 3 }
        },
        {
            Id = "RootwarrenHeart",
            Zone = "HollowBelow",
            Name = "The Foreman\'s Pick",
            Perk = "Taproot",
            Passive = "TrophyForeman",
            Glyph = "Regen",
            Text = "Under half health, heal {v}% of your max health at the start of your turn.",
            Tint = { 150, 200, 170 },
            Ranks = { 1, 2, 3 }
        },
        {
            Id = "HuntHuntsman",
            Zone = "Hunts",
            Name = "Huntsman\'s Mask",
            Perk = "First Mark",
            Passive = "TrophyHuntsman",
            Glyph = "Crit",
            Text = "+{v}% crit chance on your first attack each fight.",
            Tint = { 222, 212, 190 },
            Ranks = { 5, 8, 12 }
        },
        {
            Id = "HuntLampless",
            Zone = "Hunts",
            Name = "The Sealed Lamp",
            Perk = "Lightless",
            Passive = "TrophyLamp",
            Glyph = "Mend",
            Text = "+{v}% healing received.",
            Third = "Can\'t be Blinded.",
            Tint = { 196, 156, 88 },
            Ranks = { 3, 5, 8 }
        }
    },
    TrophyZones = { {
            Id = "Forest",
            Name = "The Grimwood"
        }, {
            Id = "HollowBelow",
            Name = "The Hollow Below"
        }, {
            Id = "Hunts",
            Name = "Hunts"
        } },
    Meals = {
        Stew = {
            Key = "Stew",
            Name = "Hunter\'s Stew",
            Icon = "rbxassetid://122772733853943",
            Effect = "Heal 3% of your health at the start of each turn.",
            Regen = 3,
            Tint = { 224, 101, 90 }
        },
        Roast = {
            Key = "Roast",
            Name = "Spit Roast",
            Icon = "rbxassetid://110438731158988",
            Effect = "+20 Initiative.",
            Stat = "InitiativeBonus",
            Amount = 20,
            Tint = { 240, 205, 120 }
        },
        Broth = {
            Key = "Broth",
            Name = "Glowcap Broth",
            Icon = "rbxassetid://73549928335339",
            Effect = "+25% Mana Regen.",
            Stat = "ManaRegen",
            Amount = 25,
            Tint = { 110, 170, 255 }
        }
    },
    TrophyIndex = {}
};

for _, v in u1.Trophies do
    u1.TrophyIndex[v.Id] = v;
    u1.TrophyIndex[v.Passive] = v;
end;

function u1.Trophy(p2) -- Line: 146
    -- upvalues: u1 (copy)
    return u1.TrophyIndex[p2];
end;

function u1.TrophyValue(p3, p4) -- Line: 150
    -- upvalues: u1 (copy)
    local v5 = u1.TrophyIndex[p3];

    if v5 then
        v5 = v5.Ranks;
    end;

    if not v5 then
        return 0;
    end;

    local v6 = tonumber(p4) or 1;
    local math_floor_ret = math.floor(v6);

    return v5[math.clamp(math_floor_ret, 1, #v5)] or 0;
end;

function u1.TrophyText(p7, p8) -- Line: 159
    -- upvalues: u1 (copy)
    local v9 = u1.TrophyIndex[p7];

    if not v9 then
        return "";
    end;

    local v10;

    if p8 then
        v10 = tostring(u1.TrophyValue(p7, p8));
    else
        local v11 = {};

        for _, v in v9.Ranks or {} do
            local v12 = tostring(v);
            table.insert(v11, v12);
        end;

        v10 = table.concat(v11, "/");
    end;

    local string_gsub_ret = string.gsub(v9.Text, "{v}", v10);

    if v9.Third and (p8 == nil or p8 >= 3) then
        string_gsub_ret = string_gsub_ret .. " " .. (p8 == nil and "Rank III: " or "") .. v9.Third;
    end;

    return string_gsub_ret;
end;

local function countOf(p13) -- Line: 181
    local v14;

    if type(p13) == "number" then
        local math_floor_ret = math.floor(p13);
        v14 = math.max(0, math_floor_ret) or 0;
    else
        v14 = 0;
    end;

    return v14;
end;

function u1.TrophyProgress(p15, p16) -- Line: 185
    -- upvalues: u1 (copy)
    local v17 = u1.TrophyIndex[p16];

    if not v17 or type(p15) ~= "table" then
        return {
            Rank = 0,
            Kills = { 0, 0, 0 }
        };
    end;

    local v18 = type(p15.TrophyKills) == "table" and type(p15.TrophyKills[v17.Id]) == "table" and (p15.TrophyKills[v17.Id] or {}) or {};
    local v19 = type(p15.Bosses) == "table" and (p15.Bosses or {}) or {};
    local v20 = type(p15.Encounters) == "table" and (p15.Encounters or {}) or {};
    local v21 = {};
    local v22 = v18[1];
    local v23;

    if type(v22) == "number" then
        local math_floor_ret = math.floor(v22);
        v23 = math.max(0, math_floor_ret) or 0;
    else
        v23 = 0;
    end;

    local v24 = v19[v17.Id];
    local v25;

    if type(v24) == "number" then
        local math_floor_ret = math.floor(v24);
        v25 = math.max(0, math_floor_ret) or 0;
    else
        v25 = 0;
    end;

    local v26 = v20[v17.Id];
    local v27;

    if type(v26) == "number" then
        local math_floor_ret = math.floor(v26);
        v27 = math.max(0, math_floor_ret) or 0;
    else
        v27 = 0;
    end;

    local math_max_ret = math.max(v23, v25, v27);
    local v28 = v18[2];
    local v29;

    if type(v28) == "number" then
        local math_floor_ret = math.floor(v28);
        v29 = math.max(0, math_floor_ret) or 0;
    else
        v29 = 0;
    end;

    local v30 = v18[3];
    local v31;

    if type(v30) == "number" then
        local math_floor_ret = math.floor(v30);
        v31 = math.max(0, math_floor_ret) or 0;
    else
        v31 = 0;
    end;

    v21[1], v21[2], v21[3] = math_max_ret, v29, v31;
    local v32 = 0;

    for i, v in u1.TrophyRanks do
        if v21[i] >= v.Kills and v32 == i - 1 then
            v32 = i;
        end;
    end;

    return {
        Kills = v21,
        Rank = v32
    };
end;

function u1.TrophyRankCounts(p33) -- Line: 207
    -- upvalues: u1 (copy)
    local v34 = { 0, 0, 0 };

    for _, v in u1.Trophies do
        for i = 1, u1.TrophyProgress(p33, v.Id).Rank do
            v34[i] = v34[i] + 1;
            local _ = i;
        end;
    end;

    return v34;
end;

u1.Index = {};

for i, v in u1.Stations do
    v.Order = i;
    u1.Index[v.Id] = v;
end;

local function number(p35) -- Line: 224
    return type(p35) == "number" and p35 and p35 or 0;
end;

local function tableOf(p36) -- Line: 228
    return type(p36) == "table" and p36 and p36 or {};
end;

function u1.Key(p37, p38) -- Line: 232
    return p37 .. ":" .. p38;
end;

function u1.Get(p39) -- Line: 236
    -- upvalues: u1 (copy)
    return u1.Index[p39];
end;

function u1.Later() -- Line: 240
    -- upvalues: u1 (copy)
    local v40 = {};

    for _, v in u1.Stations do
        if v.Later then
            table.insert(v40, v);
        end;
    end;

    return v40;
end;

function u1.Listed() -- Line: 250
    -- upvalues: u1 (copy)
    local v41 = {};

    for _, v in u1.Stations do
        if not v.Later then
            table.insert(v41, v);
        end;
    end;

    return v41;
end;

function u1.Stats(p42, p43) -- Line: 260
    -- upvalues: BannerData (copy), u1 (copy)
    local v44 = BannerData.Stats(p42, p43);
    local Statistics = p42.Statistics;
    local v45 = type(Statistics) == "table" and Statistics and Statistics or {};
    local Potions = v45.Potions;
    v44.Potions = type(Potions) == "number" and Potions and Potions or 0;
    local Camps = v45.Camps;
    v44.Camps = type(Camps) == "number" and Camps and Camps or 0;
    local Bought = v45.Bought;
    v44.Bought = type(Bought) == "number" and Bought and Bought or 0;
    local Boons = v45.Boons;
    v44.Boons = type(Boons) == "number" and Boons and Boons or 0;
    local Tempered = v45.Tempered;
    v44.Tempered = type(Tempered) == "number" and Tempered and Tempered or 0;
    local Kills = v45.Kills;
    local v46 = {};
    local v47 = 0;

    for i, v in type(Kills) == "table" and Kills and Kills or {} do
        if type(i) == "string" and type(v) == "number" then
            v46[i] = v;
            v47 = v47 + v;
        end;
    end;

    v44.AllKills = v46;
    v44.TotalKills = v47;
    v44.TrophyRanks = u1.TrophyRankCounts(v45);
    local table_clone = table.clone;
    local Camp = p42.Camp;
    local Unlocked = (type(Camp) == "table" and Camp and Camp or {}).Unlocked;
    v44.CampUnlocked = table_clone(type(Unlocked) == "table" and Unlocked and Unlocked or {});

    return v44;
end;

local function counted(p48, p49, p50) -- Line: 282
    return {
        Text = p50,
        Have = math.min(p48, p49),
        Need = p49,
        Done = p49 <= p48
    };
end;

local u109 = {
    potions = function(p51, p52) -- Line: 288
        local Potions = p51.Potions;
        local v53 = type(Potions) == "number" and Potions and Potions or 0;
        local Count = p52.Count;

        return {
            Text = string.format("Drink %d potions", p52.Count),
            Have = math.min(v53, Count),
            Need = Count,
            Done = Count <= v53
        };
    end,

    camps = function(p54, p55) -- Line: 292
        local Camps = p54.Camps;
        local v56 = type(Camps) == "number" and Camps and Camps or 0;
        local Count = p55.Count;

        return {
            Text = string.format("Reach %d camps", p55.Count),
            Have = math.min(v56, Count),
            Need = Count,
            Done = Count <= v56
        };
    end,

    bought = function(p57, p58) -- Line: 296
        local Bought = p57.Bought;
        local v59 = type(Bought) == "number" and Bought and Bought or 0;
        local Count = p58.Count;

        return {
            Text = string.format("Buy %d items from the Merchant", p58.Count),
            Have = math.min(v59, Count),
            Need = Count,
            Done = Count <= v59
        };
    end,

    clears = function(p60, p61) -- Line: 300
        local Clears = p60.Clears;
        local v62 = type(Clears) == "number" and Clears and Clears or 0;
        local Count = p61.Count;

        return {
            Text = string.format("Beat the game %d times", p61.Count),
            Have = math.min(v62, Count),
            Need = Count,
            Done = Count <= v62
        };
    end,

    clear = function(p63, p64) -- Line: 304
        local v65 = type(p63.Best) == "number" and (p63.Best or -1) or -1;
        local v66 = (p64.Dread or 0) <= v65;

        return {
            Need = 1,
            Text = p64.Dread and string.format("Beat the game at Dread %d", p64.Dread) or "Beat the game",
            Have = v66 and 1 or 0,
            Done = v66,
            Extra = v65 >= 0 and string.format("Best clear: Dread %d", v65) or "No clear yet"
        };
    end,

    clearsAt = function(p67, p68) -- Line: 310
        local DreadClears = p67.DreadClears;
        local v69 = 0;

        for i, v in type(DreadClears) == "table" and DreadClears and DreadClears or {} do
            local v70 = tostring(i);
            local string_sub_ret = string.sub(v70, 2);
            local v71 = tonumber(string_sub_ret);

            if v71 and p68.Dread <= v71 then
                v69 = v69 + (type(v) == "number" and v and v or 0);
            end;
        end;

        local Count = p68.Count;

        return {
            Text = string.format("Beat the game at Dread %d+ %d times", p68.Dread, p68.Count),
            Have = math.min(v69, Count),
            Need = Count,
            Done = Count <= v69
        };
    end,

    bossesDread = function(p72, p73) -- Line: 321
        -- upvalues: BannerData (copy)
        local v74 = 0;

        for i in BannerData.Bosses do
            local BossBest = p72.BossBest;
            local v75 = (type(BossBest) == "table" and BossBest and BossBest or {})[i];

            if type(v75) == "number" and p73.Dread <= v75 then
                v74 = v74 + 1;
            end;
        end;

        local Count = p73.Count;

        return {
            Text = string.format("Beat %d different optional bosses at Dread %d or higher", p73.Count, p73.Dread),
            Have = math.min(v74, Count),
            Need = Count,
            Done = Count <= v74
        };
    end,

    bossesAll = function(p76, p77) -- Line: 332
        -- upvalues: BannerData (copy)
        local v78 = 0;
        local v79 = 0;

        for i in BannerData.Bosses do
            v78 = v78 + 1;
            local BossBest = p76.BossBest;
            local v80 = (type(BossBest) == "table" and BossBest and BossBest or {})[i];

            if type(v80) == "number" and (p77.Dread or 0) <= v80 then
                v79 = v79 + 1;
            end;
        end;

        return {
            Text = string.format("Beat every optional boss at Dread %d or higher", p77.Dread or 0),
            Have = math.min(v79, v78),
            Need = v78,
            Done = v78 <= v79
        };
    end,

    bossesEach = function(p81, p82) -- Line: 344
        -- upvalues: BannerData (copy)
        local v83 = 0;
        local v84 = 0;

        for i in BannerData.Bosses do
            v83 = v83 + 1;
            local Bosses = p81.Bosses;
            local v85 = (type(Bosses) == "table" and Bosses and Bosses or {})[i];

            if (type(v85) == "number" and v85 and v85 or 0) >= p82.Count then
                v84 = v84 + 1;
            end;
        end;

        return {
            Text = string.format("Beat every optional boss %d times", p82.Count),
            Have = math.min(v84, v83),
            Need = v83,
            Done = v83 <= v84
        };
    end,

    bossesBeaten = function(p86, p87) -- Line: 355
        -- upvalues: VowData (copy)
        local v88 = 0;

        for i in VowData.Bosses do
            local Bosses = p86.Bosses;
            local v89 = (type(Bosses) == "table" and Bosses and Bosses or {})[i];

            if (type(v89) == "number" and v89 and v89 or 0) >= 1 then
                v88 = v88 + 1;
            end;
        end;

        local Count = p87.Count;

        return {
            Text = string.format("Beat %d different optional bosses", p87.Count),
            Have = math.min(v88, Count),
            Need = Count,
            Done = Count <= v88
        };
    end,

    trophies = function(p90, p91) -- Line: 365
        local v92 = p91.Rank or 1;
        local TrophyRanks = p90.TrophyRanks;
        local v93 = (type(TrophyRanks) == "table" and TrophyRanks and TrophyRanks or {})[v92];
        local v94 = type(v93) == "number" and v93 and v93 or 0;
        local v95;

        if v92 <= 1 then
            if p91.Count == 1 then
                v95 = "Earn a trophy (5 kills of one optional boss)";
            else
                v95 = string.format("Earn %d trophies", p91.Count) or string.format("Raise %d trophies to rank %s", p91.Count, string.rep("I", v92));
            end;
        else
            v95 = string.format("Raise %d trophies to rank %s", p91.Count, string.rep("I", v92));
        end;

        local Count = p91.Count;

        return {
            Text = v95,
            Have = math.min(v94, Count),
            Need = Count,
            Done = Count <= v94
        };
    end,

    boons = function(p96, p97) -- Line: 372
        local Boons = p96.Boons;
        local v98 = type(Boons) == "number" and Boons and Boons or 0;
        local Count = p97.Count;

        return {
            Text = string.format("Take %d boons", p97.Count),
            Have = math.min(v98, Count),
            Need = Count,
            Done = Count <= v98
        };
    end,

    tempered = function(p99, p100) -- Line: 376
        local Tempered = p99.Tempered;
        local v101 = type(Tempered) == "number" and Tempered and Tempered or 0;
        local Count = p100.Count;

        return {
            Text = string.format("Temper %d pieces of gear", p100.Count),
            Have = math.min(v101, Count),
            Need = Count,
            Done = Count <= v101
        };
    end,

    beasts = function(p102, p103) -- Line: 380
        -- upvalues: u1 (copy)
        local v104 = 0;

        for _, v in u1.Beasts do
            local AllKills = p102.AllKills;
            local v105 = (type(AllKills) == "table" and AllKills and AllKills or {})[v];
            v104 = v104 + (type(v105) == "number" and v105 and v105 or 0);
        end;

        local Count = p103.Count;

        return {
            Text = string.format("Slay %d beasts", p103.Count),
            Have = math.min(v104, Count),
            Need = Count,
            Done = Count <= v104
        };
    end,

    slain = function(p106, p107) -- Line: 388
        local TotalKills = p106.TotalKills;
        local v108 = type(TotalKills) == "number" and TotalKills and TotalKills or 0;
        local Count = p107.Count;

        return {
            Text = string.format("Slay %d enemies", p107.Count),
            Have = math.min(v108, Count),
            Need = Count,
            Done = Count <= v108
        };
    end
};

function u1.Check(p110, p111) -- Line: 392
    -- upvalues: u109 (copy)
    local v112 = p110 or {};
    local v113;

    if p111 then
        v113 = u109[p111.Type];
    else
        v113 = p111;
    end;

    local v114 = v113 and (v113(v112, p111) or {
        Text = "",
        Have = 0,
        Need = 1,
        Done = false
    }) or {
        Text = "",
        Have = 0,
        Need = 1,
        Done = false
    };

    if v112.All == true then
        v114.Done = true;
        v114.Have = v114.Need;
    end;

    return v114;
end;

function u1.Level(p115, p116) -- Line: 403
    -- upvalues: u1 (copy)
    local v117 = u1.Get(p116);

    if not v117 or type(p115) ~= "table" then
        return 0;
    end;

    local v118 = 0;

    for i = 1, #v117.Tiers do
        if p115[u1.Key(p116, i)] ~= true then
            break;
        end;

        v118 = i;
        local v119 = v118;
        local v120 = v118;
        v118 = v119;
        v120 = v119;
    end;

    return v118;
end;

function u1.IsKey(p121) -- Line: 419
    -- upvalues: u1 (copy)
    local v122 = u1.Get(p121);
    local v123;

    if v122 == nil then
        v123 = false;
    else
        v123 = v122.Key == true;
    end;

    return v123;
end;

function u1.Kit(u124, p125) -- Line: 424
    -- upvalues: u1 (copy)
    local u126 = {};

    local function add(p127) -- Line: 426
        -- upvalues: u1 (ref), u126 (copy), u124 (copy)
        local v128;

        if type(p127) == "string" then
            v128 = u1.Get(p127);
        else
            v128 = false;
        end;

        if #u126 < u1.KitSize and (v128 and not (v128.Key or (v128.Later or (u1.Level(u124, p127) < 1 or table.find(u126, p127))))) then
            table.insert(u126, p127);
        end;
    end;

    if type(p125) == "table" then
        for _, v in ipairs(p125) do
            add(v);
        end;

        return u126;
    end;

    for _, v in u1.Stations do
        add(v.Id);
    end;

    return u126;
end;

function u1.Packed(p129, p130, p131) -- Line: 444
    -- upvalues: u1 (copy)
    if u1.IsKey(p131) then
        return u1.Level(p129, p131) >= 1;
    end;

    return table.find(u1.Kit(p129, p130), p131) ~= nil;
end;

function u1.Active(p132, p133) -- Line: 451
    -- upvalues: u1 (copy)
    local v134 = u1.Kit(p132, p133);
    local v135 = {};

    for i, v in type(p132) == "table" and p132 and p132 or {} do
        local v136;

        if type(i) == "string" then
            v136 = i:match("^(.-):%d+$");
        else
            v136 = false;
        end;

        if v == true and (v136 and (u1.IsKey(v136) or table.find(v134, v136))) then
            v135[i] = true;
        end;
    end;

    return v135;
end;

function u1.State(p137, p138, p139, p140) -- Line: 463
    -- upvalues: u1 (copy)
    local v141 = u1.Get(p139);
    local v142;

    if v141 then
        v142 = v141.Tiers[p140];
    else
        v142 = v141;
    end;

    if not v142 then
        return "None", nil;
    end;

    local v143 = u1.Check(p138, v142.Req);

    if not v143.Done then
        local v144;

        if p138 then
            v144 = p138.CampUnlocked;
        else
            v144 = p138;
        end;

        if type(v144) == "table" and p138.CampUnlocked[u1.Key(p139, p140)] == true then
            v143.Done = true;
            v143.Have = v143.Need;
        end;
    end;

    if v141.Later then
        return "Soon", v143;
    end;

    local v145 = u1.Level(p137, p139);

    if p140 <= v145 then
        return "Own", v143;
    end;

    if v145 < p140 - 1 then
        return "Needs", v143;
    end;

    if v143.Done then
        return "Buy", v143;
    end;

    return "Lock", v143;
end;

function u1.Clean(p146) -- Line: 490
    -- upvalues: u1 (copy)
    local v147 = {};

    for _, v in u1.Stations do
        if not v.Later then
            local v148 = v;

            for i = 1, u1.Level(p146, v.Id) do
                v147[u1.Key(v148.Id, i)] = true;
                local _ = i;
            end;
        end;
    end;

    return v147;
end;

function u1.Counts(p149, p150) -- Line: 502
    -- upvalues: u1 (copy)
    local v151 = 0;
    local v152 = 0;
    local v153 = 0;

    for _, v in u1.Listed() do
        local v154 = v;

        for i in v.Tiers do
            v151 = v151 + 1;
            local v155 = u1.State(p149, p150, v154.Id, i);

            if v155 == "Own" then
                v153 = v153 + 1;
            elseif v155 == "Buy" then
                v152 = v152 + 1;
            end;
        end;
    end;

    return v153, v151, v152;
end;

return u1;
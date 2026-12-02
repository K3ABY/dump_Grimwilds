-- Decompiled with Potassium's decompiler.

local VowData = require(script.Parent.VowData);
local ReleaseData = require(script.Parent.ReleaseData);
local u1 = {
    Epoch = 1767225600,
    DayLength = 86400,
    Floor = 15,
    Attempts = 3,
    Stops = 12,
    DreadMin = 14,
    DreadMax = 17,
    SwarmDreadMax = 16,
    BothHeavyChance = 0.3,
    HardMin = 2,
    HardMax = 4,
    EventMin = 1,
    EventMax = 2,
    GatherMax = 1,
    RuneMin = 200,
    RuneMax = 300,
    StreakRunes = {
        [3] = 50,
        [7] = 150
    },
    StreakCycle = 7,
    Zone = "Forest",
    Title = "Today\'s Road",
    BannedVows = {
        HuntGrows = true,
        ChampionsRoad = true,
        DeepOath = true,
        ElderWilds = true,
        TrollsToll = true,
        PickedClean = true,
        DeeperWoods = true,
        MireFed = true,
        CourtSits = true,
        ShiftChange = true,
        CrownedInGloom = true,
        Branded = true,
        OldGrudges = true,
        MarkedPack = true
    },
    HeavyVows = { "GildedHunt", "SwarmingWilds" },
    VowWeights = {
        Thornhide = 3,
        SharpenedFangs = 3,
        Bloodscent = 2,
        GrizzledWilds = 2,
        NoRespite = 2,
        ColdEmbers = 2,
        GrimwoodFog = 2,
        WaningLight = 1,
        SpoiledSupplies = 1,
        PriceOnHeads = 1,
        CrownedInRot = 1
    },
    FallbackVows = {
        Thornhide = 2,
        SharpenedFangs = 2,
        GildedHunt = 1,
        SwarmingWilds = 1,
        Bloodscent = 1,
        WaningLight = 1,
        ColdEmbers = 1,
        NoRespite = 1,
        GrimwoodFog = 1,
        GrizzledWilds = 1
    },
    FallbackRoad = { "HoneyForest", "ScavengersFeast", "GoblinWarren", "MotherSpiderNest", "WaysideShrine", "Forest2", "SnapperShallows", "RottingPack", "WardStone", "OldGrizzle", "HollowedGrove", "NightAmbush" },
    TimeWeights = {
        Day = {
            Neutral = 1.6,
            Passive = 1.6,
            Hostile = 1
        },
        Night = {
            Neutral = 0.7,
            Passive = 0.5,
            Hostile = 1.6
        }
    },
    Omens = {
        {
            Id = "BloodMoon",
            Name = "Blood Moon",
            Description = "The moon rises red, and something walks under it.",
            Effects = { {
                    Text = "Killing the Moon-marked foe heals the party 15%",
                    Good = true
                }, {
                    Text = "Nights turn hostile more often, and the marked foe hits 25% harder",
                    Good = false
                } }
        },
        {
            Id = "RestlessWilds",
            Name = "Restless Wilds",
            Description = "Something has the forest on edge.",
            Effects = { {
                    Text = "Elites drop double gold",
                    Good = true
                }, {
                    Text = "Elites appear far more often",
                    Good = false
                } }
        },
        {
            Id = "TradersFair",
            Name = "Trader\'s Fair",
            Description = "Traders work every road, and they know you need them.",
            Effects = { {
                    Text = "A trader at every camp, with an extra piece of gear",
                    Good = true
                }, {
                    Text = "Trader prices +25%",
                    Good = false
                } }
        },
        {
            Id = "RotBloom",
            Name = "Rot Bloom",
            Description = "The rot is spreading, and the hollowed places draw near.",
            Effects = { {
                    Text = "Hollowed Grove fights show up more and pay double gold",
                    Good = true
                }, {
                    Text = "Rot weather is common, and poisoned foes appear more",
                    Good = false
                } }
        },
        {
            Id = "KindredSpirits",
            Name = "Kindred Spirits",
            Description = "You set out with a strong sense of purpose.",
            Effects = { {
                    Text = "The party heals 10% after every fight won",
                    Good = true
                }, {
                    Text = "Enemies hit 10% harder",
                    Good = false
                } }
        },
        {
            Id = "ShroudedSeason",
            Name = "Shrouded Season",
            Description = "The fog never quite lifts this time of year.",
            Effects = { {
                    Text = "The party always moves first in Fog",
                    Good = true
                }, {
                    Text = "Fog rolls in on most fights, and foes in Fog dodge more",
                    Good = false
                } }
        },
        {
            Id = "PackGathers",
            Name = "The Pack Gathers",
            Description = "Howls carry from every ridge.",
            Effects = { {
                    Text = "Every pack cleared gives a pelt worth gold",
                    Good = true
                }, {
                    Text = "Wolf packs show up far more, and they howl more",
                    Good = false
                } }
        },
        {
            Id = "HallowedRoad",
            Name = "Hallowed Road",
            Description = "Old candles still burn along the road.",
            Effects = { {
                    Text = "Shrines and blessing events show up more, and camps heal 15% more",
                    Good = true
                }, {
                    Text = "Enemies come Warded more often",
                    Good = false
                } }
        }
    },
    Boss = {
        Id = "HollowMonarch",
        Name = "Heart of the Grimwood"
    },
    Pool = {
        {
            Id = "AlphasDen",
            Name = "The Alpha\'s Den",
            From = 4,
            To = 12,
            Weight = 7,
            Category = "Hostile",
            Kind = "Fight",
            Hard = true
        },
        {
            Id = "CarrionRoost",
            Name = "Carrion Roost",
            From = 2,
            To = 12,
            Weight = 8,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "DivineElk",
            Name = "The Wounded Elk",
            From = 2,
            To = 10,
            Weight = 7,
            Category = "Neutral",
            Kind = "Event",
            Hard = true
        },
        {
            Id = "FallenKnight",
            Name = "Fallen Knight",
            From = 5,
            To = 11,
            Weight = 7,
            Category = "Neutral",
            Kind = "Event"
        },
        {
            Id = "Forest1",
            Name = "Shrine Robbers",
            From = 0,
            To = 5,
            Weight = 10,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "Forest2",
            Name = "The Lookout",
            From = 3,
            To = 12,
            Weight = 10,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "Forest3",
            Name = "Turf War",
            From = 1,
            To = 12,
            Weight = 10,
            Category = "Hostile",
            Kind = "Event"
        },
        {
            Id = "ForestWizard",
            Name = "The Green Ritual",
            From = 3,
            To = 12,
            Weight = 10,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "ForestWolfDen",
            Name = "The Den Mother",
            From = 3,
            To = 12,
            Weight = 10,
            Category = "Hostile",
            Kind = "Event"
        },
        {
            Id = "GoblinCatapult",
            Name = "Goblin Catapult",
            From = 3,
            To = 12,
            Weight = 8,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "GoblinWarren",
            Name = "Goblin Warren",
            From = 2,
            To = 12,
            Weight = 8,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "GoldenStag",
            Name = "The Golden Stag",
            From = 2,
            To = 12,
            Weight = 7,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "Hedgewood",
            Name = "The Hedgewood",
            From = 5,
            To = 11,
            Weight = 20,
            Category = "Hostile",
            Kind = "Gather"
        },
        {
            Id = "HermitHut",
            Name = "Hermit\'s Hut",
            From = 4,
            To = 11,
            Weight = 8,
            Category = "Neutral",
            Kind = "Event"
        },
        {
            Id = "HiredHedgeMage",
            Name = "The Hired Hedge-Mage",
            From = 3,
            To = 12,
            Weight = 8,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "HollowedGrove",
            Name = "Hollowed Grove",
            From = 6,
            To = 12,
            Weight = 12,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "HoneyForest",
            Name = "Honey Forest",
            From = 0,
            To = 12,
            Weight = 10,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "HoneyThieves",
            Name = "Honey Thieves",
            From = 2,
            To = 12,
            Weight = 8,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "KnotwoodThicket",
            Name = "Knotwood Thicket",
            From = 3,
            To = 11,
            Weight = 8,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "MotherSpiderNest",
            Name = "Mother Spider\'s Nest",
            From = 3,
            To = 12,
            Weight = 20,
            Category = "Hostile",
            Kind = "Fight",
            Hard = true
        },
        {
            Id = "MushroomRing",
            Name = "Mushroom Ring",
            From = 2,
            To = 11,
            Weight = 8,
            Category = "Passive",
            Kind = "Event"
        },
        {
            Id = "NightAmbush",
            Name = "Ambush",
            From = 4,
            To = 12,
            Weight = 7,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "NightHunters",
            Name = "Night Hunters",
            From = 3,
            To = 12,
            Weight = 8,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "OldGrizzle",
            Name = "Old Grizzle\'s Hollow",
            From = 5,
            To = 12,
            Weight = 20,
            Category = "Hostile",
            Kind = "Fight",
            Hard = true
        },
        {
            Id = "OvergrownWagon",
            Name = "Overgrown Wagon",
            From = 1,
            To = 10,
            Weight = 8,
            Category = "Neutral",
            Kind = "Event"
        },
        {
            Id = "PaleClearing",
            Name = "Pale Clearing",
            From = 4,
            To = 12,
            Weight = 10,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "PoachersCamp",
            Name = "Poachers\' Camp",
            From = 2,
            To = 12,
            Weight = 8,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "RaiderStockade",
            Name = "The Waystation",
            From = 2,
            To = 12,
            Weight = 20,
            Category = "Hostile",
            Kind = "Gather",
            Hard = true
        },
        {
            Id = "RavenShrine",
            Name = "Raven Shrine",
            From = 4,
            To = 12,
            Weight = 7,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "RiddlingRaven",
            Name = "The Riddling Raven",
            From = 2,
            To = 11,
            Weight = 8,
            Category = "Neutral",
            Kind = "Event"
        },
        {
            Id = "RootmawCave",
            Name = "Rootmaw Cave",
            From = 4,
            To = 11,
            Weight = 25,
            Category = "Passive",
            Kind = "Gather"
        },
        {
            Id = "RottingPack",
            Name = "Rotting Pack",
            From = 5,
            To = 12,
            Weight = 8,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "ScavengersFeast",
            Name = "Scavengers\' Feast",
            From = 1,
            To = 8,
            Weight = 9,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "ShellGame",
            Name = "The Shell Game",
            From = 1,
            To = 10,
            Weight = 8,
            Category = "Neutral",
            Kind = "Event"
        },
        {
            Id = "SnapperShallows",
            Name = "Still Shallows",
            From = 2,
            To = 11,
            Weight = 9,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "SnaredPup",
            Name = "Snared Pup",
            From = 1,
            To = 9,
            Weight = 8,
            Category = "Passive",
            Kind = "Event"
        },
        {
            Id = "SpiderForest",
            Name = "The Hatchery",
            From = 2,
            To = 12,
            Weight = 10,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "SporeHollow",
            Name = "Spore Hollow",
            From = 2,
            To = 10,
            Weight = 9,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "TippedCaravan",
            Name = "The Tipped Caravan",
            From = 3,
            To = 11,
            Weight = 7,
            Category = "Neutral",
            Kind = "Event",
            Hard = true
        },
        {
            Id = "TrollBridge",
            Name = "The Troll\'s Toll",
            From = 4,
            To = 12,
            Weight = 7,
            Category = "Hostile",
            Kind = "Event",
            Hard = true
        },
        {
            Id = "WanderingPeddler",
            Name = "Wandering Peddler",
            From = 1,
            To = 10,
            Weight = 9,
            Category = "Neutral",
            Kind = "Event"
        },
        {
            Id = "WardStone",
            Name = "Hold the Ward-Stone",
            From = 4,
            To = 12,
            Weight = 8,
            Category = "Neutral",
            Kind = "Event",
            Hard = true
        },
        {
            Id = "WaysideShrine",
            Name = "Wayside Shrine",
            From = 1,
            To = 12,
            Weight = 9,
            Category = "Neutral",
            Kind = "Event"
        },
        {
            Id = "WebbedCart",
            Name = "Webbed Cart",
            From = 1,
            To = 8,
            Weight = 9,
            Category = "Hostile",
            Kind = "Fight"
        },
        {
            Id = "WishingWell",
            Name = "Wishing Well",
            From = 3,
            To = 11,
            Weight = 7,
            Category = "Passive",
            Kind = "Event"
        }
    },
    Overrides = {
        [302] = {
            Salt = 1
        },
        [303] = {
            Salt = 1
        },
        [304] = {
            Salt = 3
        },
        [310] = {
            Salt = 1
        },
        [311] = {
            Salt = 1
        },
        [312] = {
            Salt = 3
        },
        [313] = {
            Salt = 1
        },
        [317] = {
            Salt = 3
        },
        [318] = {
            Salt = 1
        },
        [320] = {
            Salt = 1
        },
        [323] = {
            Salt = 1
        },
        [324] = {
            Salt = 1
        },
        [326] = {
            Salt = 2
        },
        [332] = {
            Salt = 1
        },
        [333] = {
            Salt = 2
        },
        [334] = {
            Salt = 2
        },
        [338] = {
            Salt = 1
        },
        [341] = {
            Salt = 1
        },
        [344] = {
            Salt = 2
        },
        [347] = {
            Salt = 2
        },
        [348] = {
            Salt = 1
        },
        [351] = {
            Salt = 3
        },
        [354] = {
            Salt = 1
        },
        [355] = {
            Salt = 2
        }
    }
};
local u2 = {};

for _, v in ipairs(u1.Pool) do
    u2[v.Id] = v;
end;

local u3 = {};

for _, v in ipairs(u1.Omens) do
    u3[v.Id] = v;
end;

local u4 = {};

local function hashString(p5) -- Line: 184
    local v6 = 5381;

    for i = 1, #p5 do
        v6 = (v6 * 33 + string.byte(p5, i)) % 2147483647;
        local _ = i;
    end;

    return v6;
end;

function u1.Today(p7) -- Line: 192
    -- upvalues: u1 (copy)
    local v8 = p7 or os.time();

    return math.floor((v8 - u1.Epoch) / u1.DayLength);
end;

function u1.SecondsLeft(p9) -- Line: 196
    -- upvalues: u1 (copy)
    local v10 = p9 or os.time();
    local v11 = u1.Today(v10);

    return u1.Epoch + (v11 + 1) * u1.DayLength - v10;
end;

function u1.Seed(p12, ...) -- Line: 202
    -- upvalues: u1 (copy)
    local v13 = u1.Overrides[p12];
    local v14 = type(v13) == "table" and (tonumber(v13.Salt) or 0) or 0;
    local v15 = ((tonumber(p12) or 0) * 7919 + 104729 + v14 * 15485863) % 2147483647;

    for _, v in ipairs({ ... }) do
        local v16 = tostring(v);
        local v17 = 5381;

        for i = 1, #v16 do
            v17 = (v17 * 33 + string.byte(v16, i)) % 2147483647;
            local _ = i;
        end;

        v15 = (v15 * 31 + v17) % 2147483647;
    end;

    return v15;
end;

function u1.Rng(p18, ...) -- Line: 212
    -- upvalues: u1 (copy)
    return Random.new(u1.Seed(p18, ...));
end;

function u1.Entry(p19) -- Line: 216
    -- upvalues: u2 (copy)
    return u2[p19];
end;

function u1.Omen(p20) -- Line: 220
    -- upvalues: u3 (copy)
    return u3[p20];
end;

local function vowOptions() -- Line: 224
    -- upvalues: VowData (copy), u1 (copy)
    local v21 = {};

    for _, v in ipairs(VowData.Vows) do
        if not u1.BannedVows[v.Id] then
            table.insert(v21, v);
        end;
    end;

    table.sort(v21, function(p22, p23) -- Line: 231
        return p22.Id < p23.Id;
    end);

    return v21;
end;

local function pickVow(p24, p25) -- Line: 237
    -- upvalues: u1 (copy)
    local v26 = 0;

    for _, v in ipairs(p24) do
        v26 = v26 + (u1.VowWeights[v.Id] or 1);
    end;

    local v27 = p25:NextNumber() * v26;

    for _, v in ipairs(p24) do
        v27 = v27 - (u1.VowWeights[v.Id] or 1);

        if v27 <= 0 then
            return v;
        end;
    end;

    return p24[#p24];
end;

local function drawVows(p28) -- Line: 252
    -- upvalues: u1 (copy), vowOptions (copy), VowData (copy), pickVow (copy)
    local v29 = { u1.HeavyVows[p28:NextInteger(1, #u1.HeavyVows)] };

    if p28:NextNumber() < u1.BothHeavyChance then
        v29 = table.clone(u1.HeavyVows);
    end;

    local v30 = {};

    for _, v in ipairs((vowOptions())) do
        if not table.find(u1.HeavyVows, v.Id) then
            table.insert(v30, v);
        end;
    end;

    local v31 = p28:NextInteger(u1.DreadMin, u1.DreadMax);

    if table.find(v29, "SwarmingWilds") then
        v31 = math.min(v31, u1.SwarmDreadMax);
    end;

    for i = 1, 40 do
        local _ = i;
        local v32 = {};
        local v33 = {};
        local v34 = 0;

        for _, v in ipairs(v29) do
            local v35 = VowData.ById[v];
            v32[v] = 1;
            v33[v35.Group] = true;
            v34 = v34 + v35.Ranks[1].Dread;
        end;

        local v36 = 0;

        while v34 < v31 and v36 < 200 do
            v36 = v36 + 1;
            local v37 = pickVow(v30, p28);
            local v38 = (v32[v37.Id] or 0) + 1;
            local v39 = v37.Ranks[v38];

            if v39 and v34 + v39.Dread <= v31 then
                v32[v37.Id] = v38;
                v34 = v34 + v39.Dread;
                v33[v37.Group] = true;
            end;
        end;

        if v34 == v31 and (v33.Wilds and v33.Road) then
            return v32;
        end;
    end;

    return table.clone(u1.FallbackVows);
end;

local function drawRoad(p40) -- Line: 294
    -- upvalues: u1 (copy)
    for i = 1, 60 do
        local _ = i;
        local v41 = 0;
        local v42 = {};
        local v43 = true;
        local v44 = 0;
        local v45 = 0;
        local v46 = false;
        local v47 = {};

        for i2 = 1, u1.Stops do
            local v48 = i2 - 1;
            local v49 = i2 % 2 == 0 and "Night" or "Day";
            local v50 = i2;
            local v51 = {};
            local v52 = 0;

            for _, v in ipairs(u1.Pool) do
                local v53 = not v47[v.Id];

                if v53 then
                    if v.From <= v48 then
                        v53 = v48 <= v.To;
                    else
                        v53 = false;
                    end;
                end;

                if v53 and (v.Hard and (v50 == 1 or (v46 or u1.HardMax <= v44))) then
                    v53 = false;
                end;

                if v53 and (v.Kind == "Event" and u1.EventMax <= v41) then
                    v53 = false;
                end;

                if v53 and (v.Kind == "Gather" and u1.GatherMax <= v45) then
                    v53 = false;
                end;

                if v53 then
                    local v54 = (v.Weight or 10) * (u1.TimeWeights[v49][v.Category] or 1);
                    table.insert(v51, {
                        Entry = v,
                        Weight = v54
                    });
                    v52 = v52 + v54;
                end;
            end;

            if v52 <= 0 then
                v43 = false;
            end;

            local v55 = p40:NextNumber() * v52;
            local Entry = v51[#v51].Entry;

            for _, v in ipairs(v51) do
                v55 = v55 - v.Weight;

                if v55 <= 0 then
                    Entry = v.Entry;
                    break;
                end;
            end;

            v47[Entry.Id] = true;
            table.insert(v42, Entry.Id);
            v46 = Entry.Hard == true;

            if Entry.Hard then
                v44 = v44 + 1;
            end;

            if Entry.Kind == "Event" then
                v41 = v41 + 1;
            elseif Entry.Kind == "Gather" then
                v45 = v45 + 1;
            end;
        end;

        if v43 and (u1.HardMin <= v44 and u1.EventMin <= v41) then
            return v42;
        end;
    end;

    return table.clone(u1.FallbackRoad);
end;

function u1.CountHard(p56) -- Line: 353
    -- upvalues: u2 (copy)
    local v57 = 0;

    for _, v in ipairs(p56) do
        local v58 = u2[v];

        if v58 and v58.Hard then
            v57 = v57 + 1;
        end;
    end;

    return v57;
end;

function u1.Runes(p59, p60) -- Line: 364
    -- upvalues: u1 (copy)
    local math_clamp_ret = math.clamp(0.75 * (p59 - u1.DreadMin) / (u1.DreadMax - u1.DreadMin) + 0.25 * (p60 - u1.HardMin) / (u1.HardMax - u1.HardMin), 0, 1);

    return math.floor((u1.RuneMin + (u1.RuneMax - u1.RuneMin) * math_clamp_ret) / 5 + 0.5) * 5;
end;

function u1.StreakBonus(p61) -- Line: 371
    -- upvalues: u1 (copy)
    local v62 = tonumber(p61) or 0;
    local math_floor_ret = math.floor(v62);

    return math_floor_ret <= 0 and 0 or (u1.StreakRunes[(math_floor_ret - 1) % u1.StreakCycle + 1] or 0);
end;

function u1.Build(p63) -- Line: 379
    -- upvalues: u1 (copy), u4 (copy), drawVows (copy), drawRoad (copy), VowData (copy)
    local v64 = tonumber(p63) or u1.Today();
    local math_floor_ret = math.floor(v64);

    if u4[math_floor_ret] then
        return u4[math_floor_ret];
    end;

    local v65 = u1.Overrides[math_floor_ret];
    local v66 = type(v65) == "table" and v65 and v65 or {};
    local v67 = v66.Vows and table.clone(v66.Vows) or drawVows(u1.Rng(math_floor_ret, "Vows"));
    local v68 = v66.Road and table.clone(v66.Road) or drawRoad(u1.Rng(math_floor_ret, "Road"));
    local v69 = u1.Rng(math_floor_ret, "Omen");
    local v70 = v66.Omen or u1.Omens[v69:NextInteger(1, #u1.Omens)].Id;
    local Dread = VowData.GetDread(v67);
    local v71 = u1.CountHard(v68);
    local v72 = {
        Day = math_floor_ret,
        Vows = v67,
        Dread = Dread,
        Omen = v70,
        Road = v68,
        Hard = v71,
        Runes = u1.Runes(Dread, v71)
    };
    u4[math_floor_ret] = v72;

    return v72;
end;

function u1.Valid(p73, p74) -- Line: 405
    -- upvalues: u1 (copy)
    local v75 = u1.Today(p74);
    local v76;

    if type(p73) == "number" and (p73 % 1 == 0 and p73 <= v75) then
        v76 = v75 - 1 <= p73;
    else
        v76 = false;
    end;

    return v76;
end;

function u1.Score(p77, p78, p79) -- Line: 410
    local math_floor_ret = math.floor(p77);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 9999999);
    local math_floor_ret2 = math.floor(p78 or 1);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 1, 9);

    return (10000000 - math_clamp_ret) * 100 + math_clamp_ret2 * 10 + (p79 and 1 or 0);
end;

function u1.Decode(p80) -- Line: 416
    local v81 = tonumber(p80) or 0;
    local math_floor_ret = math.floor(v81);

    return {
        Seconds = 10000000 - math_floor_ret // 100,
        Party = math_floor_ret // 10 % 10,
        Fast = math_floor_ret % 10 == 1
    };
end;

function u1.Board(p82, p83, p84) -- Line: 425
    -- upvalues: ReleaseData (copy)
    return ReleaseData.Store((p84 and "Studio" or "") .. "ChallengeBoard_v3_" .. p82 .. ((p83 or 1) > 1 and "_party" or "_solo"));
end;

function u1.RunBoard(p85, p86) -- Line: 429
    -- upvalues: ReleaseData (copy)
    return ReleaseData.Store((p86 and "Studio" or "") .. "ChallengeBoard_v3_" .. p85 .. "_runs");
end;

function u1.RunKey(p87) -- Line: 433
    local table_clone_ret = table.clone(p87);
    table.sort(table_clone_ret);
    local v88 = {};

    for _, v in table_clone_ret do
        local v89 = tostring(v);
        table.insert(v88, v89);
    end;

    return table.concat(v88, "-");
end;

function u1.RunIds(p90) -- Line: 443
    local v91 = {};

    for i in string.gmatch(tostring(p90), "%d+") do
        local v92 = tonumber(i);
        table.insert(v91, v92);
    end;

    return v91;
end;

return u1;
-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local VowData = require(script.Parent.VowData);
local ChallengeData = require(script.Parent.ChallengeData);
local RenownData = require(script.Parent.RenownData);
local ReleaseData = require(script.Parent.ReleaseData);
local u1 = {
    Open = true,
    Title = "Totality",
    Rung = VowData.MaxDread(),
    SealNeed = 55,
    Tries = 5,
    CrewMin = 2,
    CrewMax = 4,
    Grace = 10800,
    KeepRuns = 40,
    Counted = 3,
    Zones = { "Forest", "HollowBelow" },
    Stops = {
        Forest = 12,
        HollowBelow = 12
    },
    Final = {
        Zone = "HollowBelow",
        Encounter = "AscendingRoot",
        Name = "The Undercoil"
    },
    Heart = {
        Zone = "Forest",
        Encounter = "HollowMonarch",
        Name = "Heart of the Grimwood"
    },
    Shape = {
        Forest = {
            HardMin = 2,
            HardMax = 4,
            EventMin = 1,
            EventMax = 2,
            GatherMax = 1
        },
        HollowBelow = {
            HardMin = 1,
            HardMax = 2,
            EventMin = 1,
            EventMax = 3,
            GatherMax = 0
        }
    },
    TimeWeights = ChallengeData.TimeWeights,
    Pools = {
        Forest = ChallengeData.Pool,
        HollowBelow = {
            {
                Id = "BlackShrineHollow",
                Name = "The Black Shrine",
                From = 2,
                To = 11,
                Weight = 7,
                Category = "Neutral",
                Kind = "Event"
            },
            {
                Id = "BlackWater",
                Name = "Black Water",
                From = 5,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "BlightedSink",
                Name = "Blighted Sink",
                From = 7,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "CeilingNest",
                Name = "Ceiling Nest",
                From = 2,
                To = 9,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "ConductorPool",
                Name = "The Conductor\'s Pool",
                From = 1,
                To = 6,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "DelversLift",
                Name = "Delvers\' Lift",
                From = 6,
                To = 12,
                Weight = 8,
                Category = "Neutral",
                Kind = "Event"
            },
            {
                Id = "DrownedBell",
                Name = "The Drowned Bell",
                From = 2,
                To = 11,
                Weight = 7,
                Category = "Neutral",
                Kind = "Event"
            },
            {
                Id = "DrownedChoir",
                Name = "Drowned Choir",
                From = 5,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "DrownedDig",
                Name = "Drowned Dig",
                From = 4,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "GloomhangDark",
                Name = "The Hanging Dark",
                From = 5,
                To = 12,
                Weight = 7,
                Category = "Hostile",
                Kind = "Fight",
                Hard = true
            },
            {
                Id = "GlowveinAmbush",
                Name = "Glowvein Ambush",
                From = 6,
                To = 12,
                Weight = 9,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "LampEaters",
                Name = "Lamp Eaters",
                From = 6,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "LostDelver",
                Name = "The Lost Delver",
                From = 3,
                To = 12,
                Weight = 8,
                Category = "Neutral",
                Kind = "Event"
            },
            {
                Id = "LurePools",
                Name = "Lure Pools",
                From = 0,
                To = 5,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "MawswornKindling",
                Name = "Mawsworn Kindling",
                From = 4,
                To = 12,
                Weight = 9,
                Category = "Hostile",
                Kind = "Fight",
                Mawsworn = true
            },
            {
                Id = "MawswornTithe",
                Name = "Mawsworn Tithe",
                From = 5,
                To = 12,
                Weight = 8,
                Category = "Hostile",
                Kind = "Fight",
                Mawsworn = true
            },
            {
                Id = "MawswornVigil",
                Name = "Mawsworn Vigil",
                From = 6,
                To = 12,
                Weight = 9,
                Category = "Hostile",
                Kind = "Fight",
                Mawsworn = true
            },
            {
                Id = "MirethirstShallows",
                Name = "Mirethirst Shallows",
                From = 1,
                To = 7,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "MothToTheFlame",
                Name = "Moth to the Flame",
                From = 5,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "Mothlight",
                Name = "Mothlight",
                From = 2,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "MurkwyrmWallow",
                Name = "Murkwyrm\'s Wallow",
                From = 5,
                To = 12,
                Weight = 7,
                Category = "Hostile",
                Kind = "Fight",
                Hard = true
            },
            {
                Id = "OfferingTree",
                Name = "The Offering Tree",
                From = 2,
                To = 8,
                Weight = 8,
                Category = "Neutral",
                Kind = "Event"
            },
            {
                Id = "OssarchCourt",
                Name = "The Bone Court",
                From = 6,
                To = 9,
                Weight = 8,
                Category = "Hostile",
                Kind = "Fight",
                Hard = true
            },
            {
                Id = "RisingWater",
                Name = "Rising Water",
                From = 2,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "RootfallShaft",
                Name = "Rootfall Shaft",
                From = 0,
                To = 6,
                Weight = 12,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "Sapwell",
                Name = "The Sapwell",
                From = 1,
                To = 12,
                Weight = 8,
                Category = "Neutral",
                Kind = "Event"
            },
            {
                Id = "SeededRoots",
                Name = "Seeded Roots",
                From = 4,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "SiltBeds",
                Name = "Silt Beds",
                From = 3,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "TendrilBed",
                Name = "Tendril Bed",
                From = 2,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "TurningTide",
                Name = "Turning Tide",
                From = 4,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "VeinKnot",
                Name = "Vein Knot",
                From = 6,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            },
            {
                Id = "WitheringHaze",
                Name = "Withering Haze",
                From = 8,
                To = 12,
                Weight = 10,
                Category = "Hostile",
                Kind = "Fight"
            }
        }
    },
    Fallback = {
        Forest = ChallengeData.FallbackRoad,
        HollowBelow = { "RootfallShaft", "ConductorPool", "Mothlight", "SiltBeds", "Sapwell", "MurkwyrmWallow", "DrownedChoir", "VeinKnot", "LostDelver", "LampEaters", "WitheringHaze", "BlightedSink" }
    },
    Guardians = { {
            Id = "OldGrizzle",
            Zone = "Forest",
            Name = "Old Grizzle"
        }, {
            Id = "AlphasDen",
            Zone = "Forest",
            Name = "The Dire Wolf"
        }, {
            Id = "MotherSpiderNest",
            Zone = "Forest",
            Name = "Mother Spider"
        }, {
            Id = "RaiderStockade",
            Zone = "Forest",
            Name = "Vane the Red"
        }, {
            Id = "TrollBridge",
            Zone = "Forest",
            Name = "The Bridge Troll"
        }, {
            Id = "MurkwyrmWallow",
            Zone = "HollowBelow",
            Name = "Murkwyrm"
        }, {
            Id = "GloomhangDark",
            Zone = "HollowBelow",
            Name = "The Thornseer"
        }, {
            Id = "OssarchCourt",
            Zone = "HollowBelow",
            Name = "The Ossarch"
        } },
    Sunless = {
        Every = 3,
        BreakShare = 0.15,
        Disables = { "Dazed", "Frozen", "Bound", "Cocooned", "Staggered", "Stunned" }
    },
    Edicts = { {
            Id = "LongNight",
            Name = "Long Night",
            Text = "Every stop is a night stop"
        }, {
            Id = "HuntersMoon",
            Name = "Hunter\'s Moon",
            Text = "Every night stop has the Hunter\'s Moon"
        }, {
            Id = "HuntGathers",
            Name = "The Hunt Gathers",
            Text = "Both Pursuers start one road behind",
            Gap = 1
        }, {
            Id = "ChampionsWeek",
            Name = "Champions\' Week",
            Text = "Every hard stop holds a Champion",
            Off = true
        }, {
            Id = "GrudgeWeek",
            Name = "Grudge Week",
            Text = "Affixes roll only Tithing, Defiant, Tolling, Adaptive and Deathless",
            Off = true
        }, {
            Id = "MawswornMarch",
            Name = "Mawsworn March",
            Text = "Mawsworn fights take the Hollow\'s regular stops",
            Weight = 6
        } },
    Rite = {
        On = true,
        Id = "SunEatersRite",
        Zone = "HollowBelow",
        Name = "The Sun-Eaters\' Rite",
        From = 5,
        To = 10,
        Category = "Neutral",
        Kind = "Event",
        PassShortens = 1,
        BreakDelays = 1,
        BrokenFlag = "SunRiteBroken",
        WalkedFlag = "SunRiteWalked",
        KeepKeys = 20,
        Breaker = { 5, 15, 40 }
    },
    Omens = {
        Forest = ChallengeData.Omens,
        HollowBelow = { {
                Id = "BlightTide",
                Name = "Blight Tide",
                Description = "The blight rises through the roots the longer you linger."
            }, {
                Id = "DelversMarket",
                Name = "Delvers\' Market",
                Description = "The last delvers still trade in the dark."
            }, {
                Id = "FloodedStrata",
                Name = "Flooded Strata",
                Description = "The black water is high, and it turns up lost delver coin."
            }, {
                Id = "MawswornGather",
                Name = "The Mawsworn Gather",
                Description = "Violet sigils mark the way down."
            }, {
                Id = "QuietRoots",
                Name = "Quiet Roots",
                Description = "Little moves in the Hollow, but what does is hungry."
            }, {
                Id = "RestlessDeep",
                Name = "Restless Deep",
                Description = "Something below has woken."
            }, {
                Id = "RootlightWane",
                Name = "Rootlight Wane",
                Description = "The roots burn low, and the Gloom lingers."
            } }
    },
    Weather = {
        Forest = "Totality",
        Night = "FullMoon"
    },
    SunlessLight = "Sunless",
    FirstRunes = 1500,
    XPPerMark = 3150,
    Places = { {
            From = 1,
            To = 1,
            Runes = 1500,
            XP = 6000,
            Podium = true,
            First = true
        }, {
            From = 2,
            To = 3,
            Runes = 1000,
            XP = 4000,
            Podium = true
        }, {
            From = 4,
            To = 10,
            Runes = 500,
            XP = 2000
        } },
    BoardSize = 50,
    CrewBoardSize = 50,
    Corona = { 1, 5, 15 },
    Finial = { 1, 5, 15 },
    Pattern = { 3, 10, 25 },
    TitleMarks = 25,
    CrownWeeks = 3,
    MotesMarks = 3,
    AllswornCrew = 4,
    Overrides = {}
};
local u2 = {};

for i, v in u1.Pools do
    u2[i] = {};
    local v3 = i;

    for _, v2 in ipairs(v) do
        u2[v3][v2.Id] = v2;
    end;
end;

u2.HollowBelow[u1.Rite.Id] = u1.Rite;
local u4 = {};

for _, v in ipairs(u1.Guardians) do
    u4[v.Id] = v;
end;

local u5 = {};

for _, v in ipairs(u1.Edicts) do
    u5[v.Id] = v;
end;

local u6 = {};

local function hashString(p7) -- Line: 159
    local v8 = 5381;

    for i = 1, #p7 do
        v8 = (v8 * 33 + string.byte(p7, i)) % 2147483647;
        local _ = i;
    end;

    return v8;
end;

local function studio() -- Line: 167
    -- upvalues: RunService (copy)
    return RunService:IsStudio();
end;

function u1.IsOpen() -- Line: 171
    -- upvalues: u1 (copy), RunService (copy)
    if u1.Open then
        return true;
    end;

    local v9 = RunService:IsStudio() and workspace:GetAttribute("StudioTotalityOpen") == true;

    return v9;
end;

function u1.Week(p10) -- Line: 178
    -- upvalues: RunService (copy), RenownData (copy)
    if RunService:IsStudio() and not p10 then
        local Attribute = workspace:GetAttribute("StudioTotalityWeek");

        if type(Attribute) == "number" then
            return math.floor(Attribute);
        end;
    end;

    return RenownData.Week(p10);
end;

function u1.WeekEnds(p11) -- Line: 188
    -- upvalues: RenownData (copy)
    return RenownData.WeekEnds(p11);
end;

function u1.SecondsLeft(p12) -- Line: 192
    -- upvalues: u1 (copy)
    local v13 = p12 or os.time();

    return u1.WeekEnds(u1.Week()) - v13;
end;

function u1.Scores(p14, p15) -- Line: 197
    -- upvalues: u1 (copy)
    local v16 = p15 or os.time();

    if type(p14) ~= "number" or p14 % 1 ~= 0 then
        return false;
    end;

    local v17 = u1.Week();

    if p14 == v17 then
        return true;
    end;

    local v18;

    if p14 == v17 - 1 then
        v18 = v16 < u1.WeekEnds(p14) + u1.Grace;
    else
        v18 = false;
    end;

    return v18;
end;

function u1.Seed(p19, ...) -- Line: 209
    -- upvalues: u1 (copy), hashString (copy)
    local v20 = u1.Overrides[p19];
    local v21 = type(v20) == "table" and (tonumber(v20.Salt) or 0) or 0;
    local v22 = (((tonumber(p19) or 0) * 104729 + 7919 + v21 * 15485863 + 982451653) % 2147483647 * 31 + hashString("Totality")) % 2147483647;

    for _, v in ipairs({ ... }) do
        local v23 = tostring(v);
        local v24 = 5381;

        for i = 1, #v23 do
            v24 = (v24 * 33 + string.byte(v23, i)) % 2147483647;
            local _ = i;
        end;

        v22 = (v22 * 31 + v24) % 2147483647;
    end;

    return v22;
end;

function u1.Rng(p25, ...) -- Line: 220
    -- upvalues: u1 (copy)
    return Random.new(u1.Seed(p25, ...));
end;

function u1.Entry(p26, p27) -- Line: 224
    -- upvalues: u2 (copy)
    local v28 = u2[p26];

    return v28 and v28[p27] or nil;
end;

function u1.ZoneOf(p29) -- Line: 229
    -- upvalues: u1 (copy), u2 (copy)
    for _, v in ipairs(u1.Zones) do
        if u2[v][p29] then
            return v;
        end;
    end;

    return nil;
end;

function u1.Guardian(p30) -- Line: 238
    -- upvalues: u4 (copy)
    return u4[p30];
end;

function u1.Edict(p31) -- Line: 242
    -- upvalues: u5 (copy)
    return u5[p31];
end;

function u1.Runes() -- Line: 246
    -- upvalues: u1 (copy)
    return u1.FirstRunes;
end;

local function pickWeighted(p32, p33, p34) -- Line: 250
    local v35 = 0;

    for _, v in ipairs(p32) do
        v35 = v35 + p34(v);
    end;

    if v35 <= 0 then
        return nil;
    end;

    local v36 = p33:NextNumber() * v35;

    for _, v in ipairs(p32) do
        v36 = v36 - p34(v);

        if v36 <= 0 then
            return v;
        end;
    end;

    return p32[#p32];
end;

function u1.FullVows() -- Line: 268
    -- upvalues: VowData (copy)
    local v37 = {};

    for _, v in ipairs(VowData.Vows) do
        v37[v.Id] = #v.Ranks;
    end;

    return v37;
end;

local function isHard(p38, p39) -- Line: 276
    -- upvalues: u1 (copy)
    if p39 then
        p39 = u1.Entry(p38, p39);
    end;

    local v40;

    if p39 == nil then
        v40 = false;
    else
        v40 = p39.Hard == true;
    end;

    return v40;
end;

local function drawZone(p41, p42, p43, p44) -- Line: 281
    -- upvalues: u1 (copy), pickWeighted (copy)
    local v45 = u1.Pools[p42];
    local v46 = u1.Shape[p42];
    local v47 = u1.Stops[p42];
    local v48 = p44 and p44.Id == "MawswornMarch" and (p44.Weight or 1) or 1;

    for i = 1, 80 do
        local _ = i;
        local v49 = {};
        local v50 = {};
        local v51 = 0;
        local v52 = 0;
        local v53 = 0;

        for i2, v in p43 do
            v49[i2] = v;
            v50[v] = true;
            local v54 = u1.Entry(p42, v);

            if v54 and v54.Hard then
                v51 = v51 + 1;
            end;

            if v54 and v54.Kind == "Event" then
                v53 = v53 + 1;
            elseif v54 and v54.Kind == "Gather" then
                v52 = v52 + 1;
            end;
        end;

        local v55 = true;

        for i2 = 1, v47 do
            local v56;

            if v49[i2] then
                v56 = i2;
            else
                local v57 = i2 - 1;
                local v58 = (p44 and p44.Id == "LongNight" or i2 % 2 == 0) and "Night" or "Day";
                local v59 = v49[i2 - 1];

                if v59 then
                    v59 = u1.Entry(p42, v59);
                end;

                local v60;

                if v59 == nil then
                    v60 = false;
                else
                    v60 = v59.Hard == true;
                end;

                if not v60 then
                    local v61 = v49[i2 + 1];

                    if v61 then
                        v61 = u1.Entry(p42, v61);
                    end;

                    if v61 == nil then
                        v60 = false;
                    else
                        v60 = v61.Hard == true;
                    end;
                end;

                v56 = i2;
                local v62 = {};

                for _, v in ipairs(v45) do
                    local v63 = not v50[v.Id];

                    if v63 then
                        if v.From <= v57 then
                            v63 = v57 <= v.To;
                        else
                            v63 = false;
                        end;
                    end;

                    if v63 and (v.Hard and (v56 == 1 or (v60 or v46.HardMax <= v51))) then
                        v63 = false;
                    end;

                    if v63 and (v.Kind == "Event" and v46.EventMax <= v53) then
                        v63 = false;
                    end;

                    if v63 and (v.Kind == "Gather" and v46.GatherMax <= v52) then
                        v63 = false;
                    end;

                    if v63 then
                        local v64 = (v.Weight or 10) * ((u1.TimeWeights[v58] or {})[v.Category] or 1);

                        if v.Mawsworn then
                            v64 = v64 * v48;
                        end;

                        table.insert(v62, {
                            Entry = v,
                            Weight = v64
                        });
                    end;
                end;

                local v66 = pickWeighted(v62, p41, function(p65) -- Line: 328
                    return p65.Weight;
                end);

                if not v66 then
                    v55 = false;
                    break;
                end;

                local Entry = v66.Entry;
                v49[v56] = Entry.Id;
                v50[Entry.Id] = true;

                if Entry.Hard then
                    v51 = v51 + 1;
                end;

                if Entry.Kind == "Event" then
                    v53 = v53 + 1;
                elseif Entry.Kind == "Gather" then
                    v52 = v52 + 1;
                end;
            end;
        end;

        if v55 and (v46.HardMin <= v51 and v46.EventMin <= v53) then
            local v67 = {};

            for i2 = 1, v47 do
                v67[i2] = v49[i2];
                local _ = i2;
            end;

            return v67;
        end;
    end;

    local table_clone_ret = table.clone(u1.Fallback[p42]);

    for i, v in p43 do
        local table_find_ret = table.find(table_clone_ret, v);

        if table_find_ret then
            table_clone_ret[table_find_ret] = table_clone_ret[i];
        end;

        table_clone_ret[i] = v;
    end;

    return table_clone_ret;
end;

local function guardianStop(p68, p69) -- Line: 367
    -- upvalues: u1 (copy)
    local v70 = u1.Entry(p69.Zone, p69.Id);
    local v71 = u1.Stops[p69.Zone];
    local v72 = {};

    for i = 2, v71 do
        local v73 = i - 1;
        local v74;

        if v70 and (v70.From <= v73 and v73 <= v70.To) then
            table.insert(v72, i);
            v74 = i;
        else
            v74 = i;
        end;
    end;

    if #v72 == 0 then
        return v71;
    end;

    return v72[p68:NextInteger(1, #v72)];
end;

local function riteStop(p75, p76) -- Line: 383
    -- upvalues: u1 (copy)
    local Rite = u1.Rite;
    local v77 = {};

    for i = Rite.From + 1, Rite.To + 1 do
        local v78;

        if p76[i] or (p76[i - 1] or p76[i + 1]) then
            v78 = i;
        else
            table.insert(v77, i);
            v78 = i;
        end;
    end;

    if #v77 == 0 then
        return nil;
    end;

    return v77[p75:NextInteger(1, #v77)];
end;

local function liveList(p79) -- Line: 397
    local v80 = {};

    for _, v in ipairs(p79) do
        if not v.Off then
            table.insert(v80, v);
        end;
    end;

    return v80;
end;

function u1.Build(p81) -- Line: 407
    -- upvalues: u1 (copy), u6 (copy), liveList (copy), u4 (copy), u5 (copy), guardianStop (copy), riteStop (copy), drawZone (copy), VowData (copy)
    local v82 = tonumber(p81) or u1.Week();
    local math_floor_ret = math.floor(v82);

    if u6[math_floor_ret] then
        return u6[math_floor_ret];
    end;

    local v83 = u1.Overrides[math_floor_ret];
    local v84 = type(v83) == "table" and v83 and v83 or {};
    local v85 = liveList(u1.Guardians);
    local v86 = v84.Guardian and u4[v84.Guardian] or v85[u1.Rng(math_floor_ret, "Guardian"):NextInteger(1, #v85)];
    local v87 = liveList(u1.Edicts);
    local v88 = v84.Edict and u5[v84.Edict] or v87[u1.Rng(math_floor_ret, "Edict"):NextInteger(1, #v87)];
    local v89 = {};
    local v90 = {};

    for _, v in ipairs(u1.Zones) do
        local v91 = {};

        if v86.Zone == v then
            v91[guardianStop(u1.Rng(math_floor_ret, "GuardianStop"), v86)] = v86.Id;
        end;

        local v92 = u1.Rite.On and u1.Rite.Zone == v and riteStop(u1.Rng(math_floor_ret, "Rite"), v91);

        if v92 then
            v91[v92] = u1.Rite.Id;
        end;

        v89[v] = v84.Roads and v84.Roads[v] and table.clone(v84.Roads[v]) or drawZone(u1.Rng(math_floor_ret, "Road", v), v, v91, v88);
        v90[v] = #v89[v];
    end;

    local v93 = {};

    for _, v in ipairs(u1.Zones) do
        local v94 = u1.Omens[v];
        v93[v] = v84.Omens and v84.Omens[v] or v94[u1.Rng(math_floor_ret, "Omen", v):NextInteger(1, #v94)].Id;
    end;

    local v95 = u1.FullVows();
    local v96 = v89[v86.Zone];
    local v97 = {
        Week = math_floor_ret,
        Guardian = {
            Id = v86.Id,
            Zone = v86.Zone,
            Name = v86.Name,
            Stop = v96 and table.find(v96, v86.Id) or nil
        },
        Edict = v88.Id,
        Omens = v93,
        Roads = v89,
        Stops = v90,
        Vows = v95,
        Dread = VowData.GetDread(v95)
    };
    u6[math_floor_ret] = v97;

    return v97;
end;

function u1.Vows(p98) -- Line: 454
    -- upvalues: u1 (copy)
    return table.clone(u1.Build(p98).Vows);
end;

function u1.Pack(p99, p100, p101, p102) -- Line: 458
    -- upvalues: u1 (copy)
    local v103 = tonumber(p99) or 0;
    local math_floor_ret = math.floor(v103);
    local math_max_ret = math.max(math_floor_ret, 0);
    local v104 = tonumber(p100) or 0;
    local math_floor_ret2 = math.floor(v104);
    local math_clamp_ret = math.clamp(math_floor_ret2, 0, 9999999);
    local v105;

    if p101 and p102 then
        local v106 = tonumber(p101) or 0;
        local v107 = math.floor(v106) - (u1.WeekEnds(p102) - 604800);
        v105 = math.clamp(v107, 0, 9999999);
    else
        v105 = 0;
    end;

    return math_max_ret * 100000000000000 + (9999999 - math_clamp_ret) * 10000000 + (9999999 - v105);
end;

function u1.Decode(p108) -- Line: 468
    local v109 = tonumber(p108) or 0;
    local math_floor_ret = math.floor(v109);
    local v110 = math_floor_ret // 100000000000000;
    local v111 = math_floor_ret - v110 * 100000000000000;

    return {
        Score = v110,
        Rounds = 9999999 - v111 // 10000000,
        Since = 9999999 - v111 % 10000000
    };
end;

local function better(p112, p113) -- Line: 475
    if p112.Rounds ~= p113.Rounds then
        return p112.Rounds < p113.Rounds;
    end;

    if p112.At == p113.At then
        return p112.Key < p113.Key;
    end;

    return p112.At < p113.At;
end;

function u1.Sorted(p114) -- Line: 485
    -- upvalues: better (copy)
    local v115 = {};

    for i, v in type(p114) == "table" and p114 and p114 or {} do
        if type(v) == "table" and v.Scores ~= false then
            local v116 = {
                Key = tostring(i)
            };
            local v117 = tonumber(v.Rounds) or 0;
            local math_floor_ret = math.floor(v117);
            v116.Rounds = math.max(math_floor_ret, 0);
            v116.At = tonumber(v.At) or 0;
            v116.Members = type(v.Members) == "table" and (v.Members or {}) or {};
            table.insert(v115, v116);
        end;
    end;

    table.sort(v115, better);

    return v115;
end;

local function disjoint(p118, p119) -- Line: 496
    for _, v in ipairs(p118) do
        for _, v2 in ipairs(v.Members) do
            local v120 = v2;

            for _, v3 in ipairs(p119.Members) do
                if tostring(v120) == tostring(v3) then
                    return false;
                end;
            end;
        end;
    end;

    return true;
end;

function u1.Best(p121) -- Line: 509
    -- upvalues: u1 (copy), disjoint (copy)
    local u122 = u1.Sorted(p121);

    while #u122 > u1.KeepRuns do
        table.remove(u122);
    end;

    local u123 = {
        Score = 0,
        Rounds = 0,
        At = 0,
        Keys = {}
    };

    local function consider(p124) -- Line: 515
        -- upvalues: u123 (ref)
        local v125 = 0;
        local v126 = 0;

        for _, v in ipairs(p124) do
            v125 = v125 + v.Rounds;
            v126 = math.max(v126, v.At);
        end;

        local v127 = #p124;
        local v128;

        if u123.Score < v127 then
            v128 = true;
        elseif v127 == u123.Score then
            if v125 < u123.Rounds then
                v128 = true;
            elseif v125 == u123.Rounds then
                v128 = v126 < u123.At;
            else
                v128 = false;
            end;
        else
            v128 = false;
        end;

        if v128 then
            local v129 = {};

            for _, v in ipairs(p124) do
                table.insert(v129, v.Key);
            end;

            u123 = {
                Keys = v129,
                Score = v127,
                Rounds = v125,
                At = v126
            };
        end;
    end;

    local function walk(p130, p131) -- Line: 531
        -- upvalues: consider (copy), u1 (ref), u122 (copy), disjoint (ref), walk (copy)
        if #p131 > 0 then
            consider(p131);
        end;

        if #p131 >= u1.Counted then
            return;
        end;

        for i = p130, #u122 do
            local v132 = u122[i];
            local v133;

            if disjoint(p131, v132) then
                table.insert(p131, v132);
                walk(i + 1, p131);
                table.remove(p131);
                v133 = i;
            else
                v133 = i;
            end;
        end;
    end;

    walk(1, {});

    return u123;
end;

function u1.Trim(p134) -- Line: 551
    -- upvalues: u1 (copy)
    local v135 = {};

    for i, v in type(p134) == "table" and p134 and p134 or {} do
        local v136 = {
            Key = i
        };
        local v137;

        if type(v) == "table" then
            v137 = v.Rounds;
        else
            v137 = false;
        end;

        v136.Rounds = tonumber(v137) or 0;
        local v138;

        if type(v) == "table" then
            v138 = v.At;
        else
            v138 = false;
        end;

        v136.At = tonumber(v138) or 0;
        table.insert(v135, v136);
    end;

    if #v135 <= u1.KeepRuns then
        return;
    end;

    table.sort(v135, function(p139, p140) -- Line: 559
        if p139.Rounds ~= p140.Rounds then
            return p139.Rounds < p140.Rounds;
        end;

        if p139.At == p140.At then
            return tostring(p139.Key) < tostring(p140.Key);
        end;

        return p139.At < p140.At;
    end);

    for i = u1.KeepRuns + 1, #v135 do
        p134[v135[i].Key] = nil;
        local _ = i;
    end;
end;

function u1.PlaceFor(p141) -- Line: 573
    -- upvalues: u1 (copy)
    if type(p141) ~= "number" then
        return nil;
    end;

    for _, v in ipairs(u1.Places) do
        if v.From <= p141 and p141 <= v.To then
            return v;
        end;
    end;

    return nil;
end;

function u1.Tier(p142, p143) -- Line: 585
    local v144 = 0;

    for i, v in ipairs(p142) do
        if v <= (tonumber(p143) or 0) then
            v144 = i;
        end;
    end;

    return v144;
end;

function u1.Record(p145, p146) -- Line: 595
    -- upvalues: u1 (copy)
    local v147 = p146 or u1.Week();
    local v148 = type(p145.Totality) == "table" and (p145.Totality or {}) or {};
    p145.Totality = v148;

    if type(v148.Week) ~= "number" or v148.Week < v147 then
        v148.Week = v147;
        v148.Used = 0;
        v148.Paid = 0;
        v148.Spent = {};
    end;

    local v149 = tonumber(v148.Used) or 0;
    local math_floor_ret = math.floor(v149);
    v148.Used = math.max(math_floor_ret, 0);
    v148.Paid = tonumber(v148.Paid) or 0;
    v148.Spent = type(v148.Spent) == "table" and (v148.Spent or {}) or {};
    local v150 = tonumber(v148.Marks) or 0;
    local math_floor_ret2 = math.floor(v150);
    v148.Marks = math.max(math_floor_ret2, 0);
    v148.Best = tonumber(v148.Best) or 0;
    local v151 = tonumber(v148.Firsts) or 0;
    local math_floor_ret3 = math.floor(v151);
    v148.Firsts = math.max(math_floor_ret3, 0);
    local v152 = tonumber(v148.CrownWeeks) or 0;
    local math_floor_ret4 = math.floor(v152);
    v148.CrownWeeks = math.max(math_floor_ret4, 0);
    local v153 = tonumber(v148.RiteBreaks) or 0;
    local math_floor_ret5 = math.floor(v153);
    v148.RiteBreaks = math.max(math_floor_ret5, 0);
    v148.RiteKeys = type(v148.RiteKeys) == "table" and (v148.RiteKeys or {}) or {};
    v148.Unlocks = type(v148.Unlocks) == "table" and (v148.Unlocks or {}) or {};

    return v148;
end;

function u1.Left(p154) -- Line: 618
    -- upvalues: u1 (copy)
    local v155 = u1.Record(p154);

    return math.max(u1.Tries - v155.Used, 0);
end;

function u1.Spend(p156, p157) -- Line: 623
    -- upvalues: u1 (copy)
    local v158 = u1.Record(p156);

    if v158.Used >= u1.Tries or (type(p157) ~= "string" or v158.Spent[p157]) then
        return false;
    end;

    v158.Used = v158.Used + 1;
    v158.Spent[p157] = true;

    return true;
end;

function u1.Refund(p159, p160, p161) -- Line: 633
    local v162;

    if type(p159.Totality) == "table" then
        v162 = p159.Totality or nil;
    else
        v162 = nil;
    end;

    if not (v162 and type(p160) == "string" and (v162.Week == (p161 or v162.Week) and (v162.Spent and v162.Spent[p160]))) then
        return false;
    end;

    v162.Spent[p160] = nil;
    local v163 = (tonumber(v162.Used) or 0) - 1;
    v162.Used = math.max(v163, 0);

    return true;
end;

function u1.PlayerUnlocks(p164) -- Line: 643
    -- upvalues: u1 (copy)
    local v165 = type(p164.Unlocks) == "table" and (p164.Unlocks or {}) or {};
    p164.Unlocks = v165;
    local v166 = u1.Tier(u1.Pattern, p164.Marks);

    if v166 > 0 then
        local v167 = tonumber(v165.Sunsworn) or 0;
        v165.Sunsworn = math.max(v167, v166);
    end;

    if (tonumber(p164.Marks) or 0) >= u1.TitleMarks then
        v165.TitleSunsworn = true;
    end;

    if (tonumber(p164.CrownWeeks) or 0) >= u1.CrownWeeks then
        v165.TitleBlackSunCrowned = true;
    end;

    if (tonumber(p164.Marks) or 0) >= u1.MotesMarks then
        v165.CoronaMotes = true;
    end;

    local v168 = u1.Tier(u1.Rite.Breaker, tonumber(p164.RiteBreaks) or 0);

    if v168 > 0 then
        local v169 = tonumber(v165.RiteBreaker) or 0;
        v165.RiteBreaker = math.max(v169, v168);
    end;

    return v165;
end;

function u1.RiteShift(p170) -- Line: 666
    -- upvalues: u1 (copy)
    if type(p170) ~= "table" then
        return 0;
    end;

    local Rite = u1.Rite;

    if p170[Rite.BrokenFlag] then
        return Rite.BreakDelays;
    end;

    return not p170[Rite.WalkedFlag] and 0 or -Rite.PassShortens;
end;

function u1.CreditRite(p171, p172, p173) -- Line: 680
    -- upvalues: u1 (copy)
    if type(p171) ~= "table" or (type(p172) ~= "string" or p172 == "") then
        return false;
    end;

    local v174 = u1.Record(p171, p173);

    if table.find(v174.RiteKeys, p172) then
        return false;
    end;

    table.insert(v174.RiteKeys, p172);

    while #v174.RiteKeys > u1.Rite.KeepKeys do
        table.remove(v174.RiteKeys, 1);
    end;

    v174.RiteBreaks = v174.RiteBreaks + 1;
    u1.PlayerUnlocks(v174);

    return true;
end;

function u1.GuildUnlocks(p175) -- Line: 697
    -- upvalues: u1 (copy)
    local v176 = type(p175.Unlocks) == "table" and (p175.Unlocks or {}) or {};
    p175.Unlocks = v176;

    if (tonumber(p175.Marks) or 0) > 0 then
        v176.BlackSun = true;
    end;

    local v177 = u1.Tier(u1.Corona, p175.Marks);

    if v177 > 0 then
        local v178 = tonumber(v176.Corona) or 0;
        v176.Corona = math.max(v178, v177);
    end;

    local v179 = u1.Tier(u1.Finial, p175.Firsts);

    if v179 > 0 then
        local v180 = tonumber(v176.Finial) or 0;
        v176.Finial = math.max(v180, v179);
    end;

    if p175.Allsworn then
        v176.AllswornHem = true;
    end;

    return v176;
end;

local function prefix(p181) -- Line: 717
    return p181 and "Studio" or "";
end;

function u1.Board(p182, p183) -- Line: 721
    -- upvalues: ReleaseData (copy)
    return ReleaseData.Store((p183 and "Studio" or "") .. "TotalityBoard_v1_" .. tostring(p182));
end;

function u1.CrewBoard(p184, p185) -- Line: 725
    -- upvalues: ReleaseData (copy)
    return ReleaseData.Store((p185 and "Studio" or "") .. "TotalityCrews_v1_" .. tostring(p184));
end;

function u1.RunStore(p186) -- Line: 729
    -- upvalues: ReleaseData (copy)
    return ReleaseData.Store((p186 and "Studio" or "") .. "TotalityRuns_v1");
end;

return u1;
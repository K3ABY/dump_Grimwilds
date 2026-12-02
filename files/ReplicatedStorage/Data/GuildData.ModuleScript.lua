-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local RenownData = require(script.Parent.RenownData);
local ReleaseData = require(script.Parent.ReleaseData);
local script_Parent = script.Parent;
local u1 = {
    Word = "Guild",
    NameMin = 3,
    NameMax = 24,
    TagMin = 2,
    TagMax = 4,
    PitchMax = 80,
    MotdMax = 120,
    FoundRunes = 2000,
    FoundLevel = 35,
    RenameRunes = 500,
    RenameWait = 604800,
    RejoinWait = 0,
    RecruitTime = 259200,
    LeaderAway = 2592000,
    RequestLimit = 30,
    InviteLife = 604800,
    RequestLife = 604800,
    OwnRequestLimit = 5,
    StartSize = 12,
    MaxSize = 40,
    SizeStep = 4,
    MaxLevel = 10,
    Modes = { "Open", "Request", "Invite" },
    ModeNames = {
        Open = "Open",
        Request = "By request",
        Invite = "Invite only"
    },
    Ranks = { "Leader", "Officer", "Member", "Recruit" },
    RankOrder = {
        Leader = 1,
        Officer = 2,
        Member = 3,
        Recruit = 4
    },
    Can = {
        Leader = {
            Invite = true,
            Answer = true,
            Kick = true,
            Promote = true,
            Edit = true,
            Motd = true,
            Rename = true,
            Disband = true,
            Mode = true
        },
        Officer = {
            Invite = true,
            Answer = true,
            Kick = true,
            Motd = true
        },
        Member = {
            Invite = true
        },
        Recruit = {}
    },
    LogSize = 20,
    ClearXPShare = 50,
    LevelBase = 3000,
    LevelStep = 2500,
    ContractXP = 2000,
    ContractRunes = 60,
    ContractCount = 3,
    DailyXP = 400,
    DailyRunes = 10,
    DailyCount = 3,
    DayLength = 86400,
    HighDread = 10,
    DeepDread = 20,
    RuneBonus = 0.05,
    BoardSize = 50,
    TagColourLevel = 4,
    DefaultTagColour = "Steel",
    WeekStore = "GuildWeek_v1",
    WeekBoardStore = "GuildWeekBoard_v1_",
    AllBoardStore = "GuildBoard_v1_All",
    CreditMemory = 200,
    Milestones = { "Start", "ForestFinale", "Bank", "Hollow", "Victory" },
    TogetherMinProgress = "ForestFinale",
    PerRun = {
        Clears = true,
        HighClears = true,
        Bosses = true,
        Hollow = true,
        Challenge = true,
        DeepClears = true,
        Pursuer = true,
        Elites = true,
        Unbroken = true
    },
    FeatKeys = { "Clears", "HighClears", "DeepClears", "Hollow", "Challenge", "Bosses", "Pursuer", "Elites", "Slayer", "Unbroken", "Together", "Renown", "Contracts", "Sweeps", "Podiums", "Totality", "BestDread" },
    MemberFeats = {
        Slayer = true,
        Renown = true
    },
    PodiumRanks = 3,
    FeatTiers = {
        {
            Key = "LongRoad",
            Name = "Long Road",
            Counter = "Clears",
            Targets = { 30, 150, 600, 2000, 5000, 12000 }
        },
        {
            Key = "Ascent",
            Name = "Ascent",
            Counter = "HighClears",
            Targets = { 15, 75, 300, 1000, 2500, 6000 }
        },
        {
            Key = "DeepDread",
            Name = "Deep Dread",
            Counter = "DeepClears",
            Targets = { 5, 25, 80, 280, 700, 1700 }
        },
        {
            Key = "DeepestClear",
            Name = "Deepest Clear",
            Counter = "BestDread",
            Targets = { 20, 35, 50, 60 }
        },
        {
            Key = "TodaysRoad",
            Name = "Today\'s Road",
            Counter = "Challenge",
            Targets = { 5, 25, 80, 250, 625, 1500 }
        },
        {
            Key = "TrophyHall",
            Name = "Trophy Hall",
            Counter = "Bosses",
            Targets = { 500, 2500, 10000, 30000, 75000, 180000 }
        },
        {
            Key = "Unbroken",
            Name = "Unbroken",
            Counter = "Unbroken",
            Targets = { 400, 2000, 8000, 26000, 65000, 156000 }
        },
        {
            Key = "Huntbreakers",
            Name = "Huntbreakers",
            Counter = "Pursuer",
            Targets = { 40, 200, 800, 2500, 6250, 15000 }
        },
        {
            Key = "Crownbreakers",
            Name = "Crownbreakers",
            Counter = "Elites",
            Targets = { 2500, 12500, 50000, 160000, 400000, 960000 }
        },
        {
            Key = "Tally",
            Name = "Tally",
            Counter = "Slayer",
            Targets = { 5000, 25000, 100000, 300000, 750000, 1800000 }
        },
        {
            Key = "ShoulderToShoulder",
            Name = "Shoulder to Shoulder",
            Counter = "Together",
            Targets = { 8, 40, 120, 360, 900, 2160 }
        },
        {
            Key = "SwornWork",
            Name = "Sworn Work",
            Counter = "Contracts",
            Targets = { 5, 30, 100, 280, 700, 1680 }
        },
        {
            Key = "CleanSweep",
            Name = "Clean Sweep",
            Counter = "Sweeps",
            Targets = { 1, 3, 7, 12, 30, 72 }
        },
        {
            Key = "Podium",
            Name = "Podium",
            Counter = "Podiums",
            Targets = { 1, 5, 20, 40, 80 }
        },
        {
            Key = "Totality",
            Name = "Totality",
            Counter = "Totality",
            Targets = { 1, 5, 15, 40, 100, 250 }
        }
    },
    FeatNumerals = { "I", "II", "III", "IV", "V", "VI" },
    SeasonLength = 4,
    SeasonStartWeek = nil,
    SeasonBoardStore = "GuildSeasonBoard_v1_",
    SeasonFloor = 15000,
    SeasonKeep = 3,
    PreSeason = {
        Id = 0,
        Name = "Pre-season",
        Starts = 1794960000,
        Ends = 1796446800
    },
    KeepPreSeason = true,
    SeasonTiers = { {
            From = 1,
            To = 1,
            Tier = "Crowned"
        }, {
            From = 2,
            To = 3,
            Tier = "Laureled"
        }, {
            From = 4,
            To = 10,
            Tier = "Banded"
        }, {
            From = 11,
            To = 50,
            Tier = "Marked"
        } },
    SeasonRunes = {
        Crowned = 0,
        Laureled = 0,
        Banded = 0,
        Marked = 0
    },
    Pool = { {
            Kind = "Clears",
            Target = 45,
            Text = "Clear %s runs"
        }, {
            Kind = "HighClears",
            Target = 30,
            Text = "Clear %s runs at Dread 10+"
        }, {
            Kind = "Bosses",
            Target = 350,
            Text = "Defeat %s bosses"
        }, {
            Kind = "Together",
            Target = 15,
            Text = "Finish %s runs with guildmates"
        }, {
            Kind = "Renown",
            Target = 70000,
            Text = "Earn %s Renown"
        }, {
            Kind = "Hollow",
            Target = 35,
            Text = "Clear %s runs in the Hollow"
        }, {
            Kind = "Challenge",
            Target = 10,
            Text = "Clear %s Challenge Expeditions"
        }, {
            Kind = "DeepClears",
            Target = 10,
            Text = "Clear %s runs at Dread 20+"
        }, {
            Kind = "Pursuer",
            Target = 12,
            Text = "Defeat the Pursuer %s times"
        } },
    DailyPool = { {
            Kind = "Clears",
            Target = 8,
            Text = "Clear %s runs"
        }, {
            Kind = "HighClears",
            Target = 5,
            Text = "Clear %s runs at Dread 10+"
        }, {
            Kind = "Bosses",
            Target = 60,
            Text = "Defeat %s bosses"
        }, {
            Kind = "Together",
            Target = 3,
            Text = "Finish %s runs with guildmates"
        }, {
            Kind = "Renown",
            Target = 12000,
            Text = "Earn %s Renown"
        }, {
            Kind = "Hollow",
            Target = 6,
            Text = "Clear %s runs in the Hollow"
        }, {
            Kind = "Challenge",
            Target = 2,
            Text = "Clear %s Challenge Expeditions"
        }, {
            Kind = "Slayer",
            Target = 1500,
            Text = "Defeat %s enemies"
        }, {
            Kind = "Elites",
            Target = 450,
            Text = "Defeat %s elite enemies"
        }, {
            Kind = "Unbroken",
            Target = 55,
            Text = "Defeat %s bosses with no one falling"
        } },
    ContractOne = {
        Clears = "Clear a run",
        HighClears = "Clear a run at Dread 10+",
        Bosses = "Defeat a boss",
        Together = "Finish a run with guildmates",
        Hollow = "Clear a run in the Hollow",
        Challenge = "Clear a Challenge Expedition",
        DeepClears = "Clear a run at Dread 20+",
        Pursuer = "Defeat the Pursuer",
        Slayer = "Defeat an enemy",
        Elites = "Defeat an elite enemy",
        Unbroken = "Defeat a boss with no one falling"
    },
    BoardRewards = { {
            From = 1,
            To = 3,
            Runes = 150,
            Piece = true
        }, {
            From = 4,
            To = 10,
            Runes = 75
        } },
    Looks = {
        [2] = "Crest borders",
        [4] = "Tag colours",
        [6] = "Guild Cord",
        [8] = "Crest aura",
        [10] = "Gilded frame"
    },
    TagColours = {
        {
            Name = "Steel",
            Colour = Color3.fromRGB(142, 180, 216)
        },
        {
            Name = "Ember",
            Colour = Color3.fromRGB(232, 146, 78)
        },
        {
            Name = "Moss",
            Colour = Color3.fromRGB(140, 190, 112)
        },
        {
            Name = "Gold",
            Colour = Color3.fromRGB(226, 189, 126)
        },
        {
            Name = "Crimson",
            Colour = Color3.fromRGB(214, 96, 96)
        },
        {
            Name = "Violet",
            Colour = Color3.fromRGB(176, 138, 222)
        },
        {
            Name = "Frost",
            Colour = Color3.fromRGB(150, 216, 226)
        },
        {
            Name = "Ash",
            Colour = Color3.fromRGB(198, 192, 182)
        }
    },
    Reserved = { "grimwilds", "roblox", "admin", "mod", "moderator", "dev", "developer", "staff", "official", "goated", "system", "server", "warden", "wardenhold", "runekeeper", "showman" },
    CapFloor = {
        ["8436e86cd1714b3e"] = 60
    }
};

function u1.Capacity(p2, p3) -- Line: 172
    -- upvalues: u1 (copy)
    local v4 = tonumber(p2) or 1;
    local math_floor_ret = math.floor(v4);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, u1.MaxLevel);
    local v5 = u1.StartSize + u1.SizeStep * math.max(math_clamp_ret - 2, 0);
    local math_min_ret = math.min(v5, u1.MaxSize);
    local v6;

    if p3 == nil then
        v6 = nil;
    else
        v6 = u1.CapFloor[p3] or nil;
    end;

    if v6 then
        math_min_ret = math.max(math_min_ret, v6) or math_min_ret;
    end;

    return math_min_ret;
end;

function u1.IsMode(p7) -- Line: 179
    -- upvalues: u1 (copy)
    local v8;

    if type(p7) == "string" then
        v8 = table.find(u1.Modes, p7) ~= nil;
    else
        v8 = false;
    end;

    return v8;
end;

function u1.IsRank(p9) -- Line: 183
    -- upvalues: u1 (copy)
    local v10;

    if type(p9) == "string" then
        v10 = u1.RankOrder[p9] ~= nil;
    else
        v10 = false;
    end;

    return v10;
end;

function u1.Allowed(p11, p12) -- Line: 187
    -- upvalues: u1 (copy)
    local v13 = u1.Can[p11];
    local v14;

    if v13 == nil then
        v14 = false;
    else
        v14 = v13[p12] == true;
    end;

    return v14;
end;

function u1.Outranks(p15, p16) -- Line: 192
    -- upvalues: u1 (copy)
    return (u1.RankOrder[p15] or 99) < (u1.RankOrder[p16] or 99);
end;

function u1.CleanName(p17) -- Line: 196
    if type(p17) == "string" then
        return p17:gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "");
    end;

    return nil;
end;

u1.SmallWords = {
    a = true,
    an = true,
    ["and"] = true,
    as = true,
    at = true,
    but = true,
    by = true,
    ["for"] = true,
    from = true,
    ["in"] = true,
    into = true,
    nor = true,
    of = true,
    on = true,
    ["or"] = true,
    the = true,
    to = true,
    with = true
};

function u1.TitleCase(p18) -- Line: 204
    -- upvalues: u1 (copy)
    local v19 = {};

    for i in p18:lower():gmatch("%S+") do
        if #v19 > 0 and u1.SmallWords[i] then
            table.insert(v19, i);
        else
            local v20 = i:sub(1, 1):upper() .. i:sub(2);
            table.insert(v19, v20);
        end;
    end;

    return table.concat(v19, " ");
end;

function u1.NameKey(p21) -- Line: 216
    -- upvalues: u1 (copy)
    local v22 = u1.CleanName(p21);

    return v22 and v22:lower():gsub("[^%w]", "") or nil;
end;

function u1.CheckName(p23) -- Line: 221
    -- upvalues: u1 (copy)
    local v24 = u1.CleanName(p23);

    if not v24 or v24 == "" then
        return nil, "Name your guild.";
    end;

    if utf8.len(v24) == nil then
        return nil, "Use plain letters.";
    end;

    if #v24 < u1.NameMin then
        return nil, "Names need at least " .. u1.NameMin .. " letters.";
    end;

    if #v24 > u1.NameMax then
        return nil, "Names fit " .. u1.NameMax .. " letters at most.";
    end;

    if v24:find("[^%a ]") then
        return nil, "Use letters and spaces only.";
    end;

    local v25 = u1.TitleCase(v24);
    local v26 = u1.NameKey(v25);
    local v27 = {};

    for i in v25:lower():gmatch("[%a%d]+") do
        v27[i] = true;
    end;

    for _, v in u1.Reserved do
        if v27[v] or #v >= 6 and v26:find(v, 1, true) then
            return nil, "That name is taken.";
        end;
    end;

    return v25;
end;

function u1.CheckTag(p28) -- Line: 240
    -- upvalues: u1 (copy)
    if type(p28) ~= "string" then
        return nil, "Pick a tag.";
    end;

    local v29 = p28:upper():gsub("%s", "");

    if #v29 < u1.TagMin or #v29 > u1.TagMax then
        return nil, "Tags are " .. u1.TagMin .. " to " .. u1.TagMax .. " letters.";
    end;

    if v29:find("[^%u%d]") then
        return nil, "Tags use letters and numbers only.";
    end;

    if not v29:find("%u") then
        return nil, "Tags need a letter.";
    end;

    local v30 = v29:lower();

    for _, v in u1.Reserved do
        if v30 == v then
            return nil, "That tag is taken.";
        end;
    end;

    return v29;
end;

function u1.CheckText(p31, p32) -- Line: 255
    if p31 == nil then
        return "";
    end;

    if type(p31) ~= "string" then
        return nil, "That text can\'t be used.";
    end;

    local v33 = p31:gsub("[%c]", " "):gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "");

    if utf8.len(v33) == nil then
        return nil, "That text can\'t be used.";
    end;

    if p32 < utf8.len(v33) then
        return nil, "Keep it under " .. p32 .. " letters.";
    end;

    return v33;
end;

local u34 = {};

for _, v in u1.Pool do
    u34[v.Kind] = v;
end;

local u35 = {};

for _, v in u1.DailyPool do
    u35[v.Kind] = v;
end;

local u36 = {};

for _, v in u1.TagColours do
    u36[v.Name] = v;
end;

local u37 = {};

for _, v in u1.FeatTiers do
    u37[v.Key] = v;
end;

local function prefix(p38) -- Line: 286
    return p38 and "Studio" or "";
end;

function u1.Week(p39) -- Line: 290
    -- upvalues: RenownData (copy)
    return RenownData.Week(p39);
end;

function u1.WeekEnds(p40) -- Line: 294
    -- upvalues: RenownData (copy)
    return RenownData.WeekEnds(p40);
end;

function u1.Day(p41) -- Line: 298
    -- upvalues: u1 (copy)
    local v42 = p41 or os.time();

    return math.floor(v42 / u1.DayLength);
end;

function u1.DayEnds(p43) -- Line: 302
    -- upvalues: u1 (copy)
    local v44 = tonumber(p43) or 0;

    return (math.floor(v44) + 1) * u1.DayLength;
end;

function u1.DailyKey(p45, p46, p47) -- Line: 306
    return tostring(p45) .. "_d" .. tostring(p46) .. "_" .. tostring(p47);
end;

function u1.WeekKey(p48, p49) -- Line: 310
    return tostring(p48) .. "_" .. tostring(p49);
end;

function u1.WeekStoreName(p50) -- Line: 314
    -- upvalues: ReleaseData (copy), u1 (copy)
    return ReleaseData.Store((p50 and "Studio" or "") .. u1.WeekStore);
end;

function u1.WeekBoard(p51, p52) -- Line: 318
    -- upvalues: ReleaseData (copy), u1 (copy)
    return ReleaseData.Store((p52 and "Studio" or "") .. u1.WeekBoardStore .. tostring(p51));
end;

function u1.AllBoard(p53) -- Line: 322
    -- upvalues: ReleaseData (copy), u1 (copy)
    return ReleaseData.Store((p53 and "Studio" or "") .. u1.AllBoardStore);
end;

function u1.SeasonBoard(p54, p55) -- Line: 326
    -- upvalues: u1 (copy), ReleaseData (copy)
    local v56 = (p55 and "Studio" or "") .. u1.SeasonBoardStore .. tostring(p54);

    if tonumber(p54) == 0 and u1.KeepPreSeason ~= false then
        return v56;
    end;

    return ReleaseData.Store(v56);
end;

function u1.Now() -- Line: 334
    -- upvalues: RunService (copy)
    local v57 = RunService:IsStudio() and tonumber(workspace:GetAttribute("StudioGuildNow"));

    if v57 then
        return math.floor(v57);
    end;

    return os.time();
end;

function u1.SeasonStart() -- Line: 342
    -- upvalues: RunService (copy), u1 (copy)
    local v58 = RunService:IsStudio() and tonumber(workspace:GetAttribute("StudioSeasonStart"));

    if v58 then
        return math.floor(v58);
    end;

    local v59 = tonumber(u1.SeasonStartWeek);

    return v59 and math.floor(v59) or nil;
end;

function u1.PreSeasonOn() -- Line: 351
    -- upvalues: u1 (copy), ReleaseData (copy)
    local PreSeason = u1.PreSeason;

    if type(PreSeason) == "table" and (tonumber(PreSeason.Starts) and tonumber(PreSeason.Ends)) then
        return u1.KeepPreSeason ~= false and true or not ReleaseData.Live();
    end;

    return false;
end;

function u1.SeasonName(p60) -- Line: 357
    -- upvalues: u1 (copy)
    local v61 = tonumber(p60);

    if v61 then
        return math.floor(v61) == 0 and (type(u1.PreSeason) == "table" and u1.PreSeason.Name or "Pre-season") or "Season " .. math.floor(v61);
    end;

    return nil;
end;

function u1.SeasonWeeks(p62) -- Line: 366
    -- upvalues: u1 (copy)
    local v63 = tonumber(p62) or 1;
    local math_floor_ret = math.floor(v63);

    if math_floor_ret == 0 then
        if u1.PreSeasonOn() then
            return u1.Week(u1.SeasonStarts(0)), u1.Week(u1.SeasonEnds(0) - 1);
        end;

        return nil;
    end;

    local v64 = u1.SeasonStart();

    if not v64 or math_floor_ret < 1 then
        return nil;
    end;

    local v65 = v64 + (math_floor_ret - 1) * u1.SeasonLength;

    return v65, v65 + u1.SeasonLength - 1;
end;

function u1.SeasonStarts(p66) -- Line: 378
    -- upvalues: u1 (copy)
    local v67 = tonumber(p66) or 1;
    local math_floor_ret = math.floor(v67);

    if math_floor_ret == 0 then
        return u1.PreSeasonOn() and math.floor(u1.PreSeason.Starts) or nil;
    end;

    local v68 = u1.SeasonWeeks(math_floor_ret);

    return v68 and u1.WeekEnds(v68 - 1) or nil;
end;

function u1.SeasonEnds(p69) -- Line: 387
    -- upvalues: u1 (copy)
    local v70 = tonumber(p69) or 1;
    local math_floor_ret = math.floor(v70);

    if math_floor_ret ~= 0 then
        local _, v71 = u1.SeasonWeeks(math_floor_ret);

        return v71 and u1.WeekEnds(v71) or nil;
    end;

    if not u1.PreSeasonOn() then
        return nil;
    end;

    local math_floor_ret2 = math.floor(u1.PreSeason.Ends);
    local v72 = u1.SeasonStarts(1);

    if v72 then
        math_floor_ret2 = math.min(math_floor_ret2, v72) or math_floor_ret2;
    end;

    return math_floor_ret2;
end;

function u1.SeasonAt(p73) -- Line: 399
    -- upvalues: u1 (copy)
    local v74 = tonumber(p73) or u1.Now();
    local math_floor_ret = math.floor(v74);
    local v75 = u1.SeasonStart();

    if v75 then
        local v76 = u1.Week(math_floor_ret);

        if v75 <= v76 then
            return math.floor((v76 - v75) / u1.SeasonLength) + 1;
        end;
    end;

    local v77 = u1.SeasonStarts(0);
    local v78 = u1.SeasonEnds(0);

    return v77 and (v77 <= math_floor_ret and math_floor_ret < v78) and 0 or nil;
end;

function u1.Season(p79) -- Line: 413
    -- upvalues: u1 (copy)
    local v80 = tonumber(p79);

    if not v80 or v80 >= 1000000 then
        return u1.SeasonAt(v80);
    end;

    local math_floor_ret = math.floor(v80);
    local v81 = u1.SeasonStart();

    if v81 and v81 <= math_floor_ret then
        return math.floor((math_floor_ret - v81) / u1.SeasonLength) + 1;
    end;

    local v82 = u1.SeasonStarts(0);

    return v82 and (u1.SeasonEnds(0) > u1.WeekEnds(math_floor_ret - 1) and v82 < u1.WeekEnds(math_floor_ret)) and 0 or nil;
end;

function u1.LastEnded(p83) -- Line: 428
    -- upvalues: u1 (copy)
    local v84 = tonumber(p83) or u1.Now();
    local math_floor_ret = math.floor(v84);
    local v85 = u1.SeasonAt(math_floor_ret);

    if v85 and v85 >= 2 then
        return v85 - 1;
    end;

    local v86 = u1.SeasonEnds(0);

    return v85 ~= 0 and (v86 and v86 <= math_floor_ret) and 0 or nil;
end;

function u1.NextStart(p87) -- Line: 437
    -- upvalues: u1 (copy)
    local v88 = tonumber(p87) or u1.Now();
    local math_floor_ret = math.floor(v88);

    for _, v in { 0, 1 } do
        local v89 = u1.SeasonStarts(v);

        if v89 and math_floor_ret < v89 then
            return v89;
        end;
    end;

    return nil;
end;

local function keepPre(p90) -- Line: 446
    -- upvalues: u1 (copy)
    return u1.KeepPreSeason ~= false and (type(p90) == "table" and p90["0"] ~= nil) and {
        ["0"] = p90["0"]
    } or nil;
end;

function u1.Restart(p91) -- Line: 451
    -- upvalues: ReleaseData (copy), u1 (copy), script_Parent (copy)
    if type(p91) ~= "table" or (p91.Wiped == ReleaseData.Id or not ReleaseData.Live()) then
        return false;
    end;

    for _, v in type(p91.Members) == "table" and (p91.Members or {}) or {} do
        if type(v) == "table" then
            v.Given = nil;
            v.Donated = nil;
            v.Gift = nil;
            local SeasonPoints = v.SeasonPoints;
            v.SeasonPoints = u1.KeepPreSeason ~= false and (type(SeasonPoints) == "table" and SeasonPoints["0"] ~= nil) and {
                ["0"] = SeasonPoints["0"]
            } or nil;
        end;
    end;

    p91.Wiped = ReleaseData.Id;
    p91.Level = 1;
    p91.XP = 0;
    p91.TotalXP = 0;
    p91.TagColour = nil;
    p91.Feats = nil;
    p91.PodiumWeeks = nil;
    p91.Bank = nil;
    p91.Owned = nil;
    p91.Purchases = nil;
    local Seasons = p91.Seasons;
    p91.Seasons = u1.KeepPreSeason ~= false and (type(Seasons) == "table" and Seasons["0"] ~= nil) and {
        ["0"] = Seasons["0"]
    } or nil;
    local SeasonScores = p91.SeasonScores;
    p91.SeasonScores = u1.KeepPreSeason ~= false and (type(SeasonScores) == "table" and SeasonScores["0"] ~= nil) and {
        ["0"] = SeasonScores["0"]
    } or nil;

    if p91.Crest ~= nil then
        p91.Crest = require(script_Parent.GuildCrestData).Clean(p91.Crest, 1, p91.Id);
    end;

    return true;
end;

function u1.ClearXP(p92) -- Line: 479
    -- upvalues: RenownData (copy), u1 (copy)
    local v93 = RenownData.ClearPoints(p92) / u1.ClearXPShare;

    return math.floor(v93);
end;

function u1.LevelXP(p94) -- Line: 483
    -- upvalues: u1 (copy)
    local v95 = tonumber(p94) or 1;
    local math_floor_ret = math.floor(v95);
    local math_max_ret = math.max(math_floor_ret, 1);

    if u1.MaxLevel <= math_max_ret then
        return nil;
    end;

    return u1.LevelBase + u1.LevelStep * (math_max_ret - 1);
end;

function u1.TotalXP(p96) -- Line: 489
    -- upvalues: u1 (copy)
    if tonumber(p96.TotalXP) then
        return math.floor(p96.TotalXP);
    end;

    local v97 = tonumber(p96.XP) or 0;
    local math_floor_ret = math.floor(v97);
    local math_max_ret = math.max(math_floor_ret, 0);
    local v98 = tonumber(p96.Level) or 1;
    local math_floor_ret2 = math.floor(v98);

    for i = 1, math.clamp(math_floor_ret2, 1, u1.MaxLevel) - 1 do
        math_max_ret = math_max_ret + (u1.LevelXP(i) or 0);
        local _ = i;
    end;

    return math_max_ret;
end;

function u1.Cumulative(p99) -- Line: 498
    -- upvalues: u1 (copy)
    local v100 = tonumber(p99) or 1;
    local math_floor_ret = math.floor(v100);
    local v101 = 0;

    for i = 1, math.clamp(math_floor_ret, 1, u1.MaxLevel) - 1 do
        v101 = v101 + (u1.LevelXP(i) or 0);
        local _ = i;
    end;

    return v101;
end;

function u1.LevelFor(p102) -- Line: 506
    -- upvalues: u1 (copy)
    local v103 = tonumber(p102) or 0;
    local math_floor_ret = math.floor(v103);
    local math_max_ret = math.max(math_floor_ret, 0);
    local v104 = 1;

    while true do
        local v105 = u1.LevelXP(v104);

        if not v105 or math_max_ret < v105 then
            break;
        end;

        math_max_ret = math_max_ret - v105;
        v104 = v104 + 1;
    end;

    return v104, math_max_ret;
end;

function u1.LevelForMembers(p106) -- Line: 518
    -- upvalues: u1 (copy)
    local v107 = 1;

    while v107 < u1.MaxLevel and u1.Capacity(v107) < (tonumber(p106) or 0) do
        v107 = v107 + 1;
    end;

    return v107;
end;

function u1.Settle(p108) -- Line: 526
    -- upvalues: u1 (copy)
    u1.Restart(p108);
    local v109 = u1.TotalXP(p108);
    local v110, v111 = u1.LevelFor(v109);
    local v112 = 0;

    for _ in type(p108.Members) == "table" and (p108.Members or {}) or {} do
        v112 = v112 + 1;
    end;

    local v113 = tonumber(p108.Level) or 1;
    local math_floor_ret = math.floor(v113);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, u1.MaxLevel);
    local math_min_ret = math.min(math_clamp_ret, u1.LevelForMembers(v112));

    if v110 < math_min_ret then
        local v114 = v109 - u1.Cumulative(math_min_ret);
        v111 = math.max(v114, 0);
    else
        math_min_ret = v110;
    end;

    p108.TotalXP = v109;
    p108.Level = math_min_ret;
    p108.XP = v111;

    return math_min_ret;
end;

function u1.AddXP(p115, p116) -- Line: 544
    -- upvalues: u1 (copy)
    u1.Restart(p115);
    local v117 = tonumber(p116) or 0;
    local math_floor_ret = math.floor(v117);
    local math_max_ret = math.max(math_floor_ret, 0);
    local v118 = tonumber(p115.Level) or 1;
    local math_floor_ret2 = math.floor(v118);
    local math_clamp_ret = math.clamp(math_floor_ret2, 1, u1.MaxLevel);
    p115.TotalXP = u1.TotalXP(p115) + math_max_ret;
    local v119 = u1.Settle(p115);
    local v120 = {};

    for i = math_clamp_ret + 1, v119 do
        table.insert(v120, i);
        local _ = i;
    end;

    return v120;
end;

function u1.Reached(p121, p122) -- Line: 557
    -- upvalues: u1 (copy)
    return (table.find(u1.Milestones, p121) or 0) >= (table.find(u1.Milestones, p122 or u1.TogetherMinProgress) or (1 / 0));
end;

function u1.TargetFor(p123) -- Line: 563
    -- upvalues: u34 (copy)
    local v124 = u34[p123];

    return v124 and v124.Target or nil;
end;

function u1.DailyTargetFor(p125) -- Line: 568
    -- upvalues: u35 (copy)
    local v126 = u35[p125];

    return v126 and v126.Target or nil;
end;

local function roll(p127, p128, p129) -- Line: 573
    local v130 = {};

    for i in p127 do
        table.insert(v130, i);
    end;

    local Random_new_ret = Random.new(p128);

    for i = #v130, 2, -1 do
        local v131 = Random_new_ret:NextInteger(1, i);
        local v132 = v130[i];
        v130[i] = v130[v131];
        v130[v131] = v132;
        local _ = i;
    end;

    local v133 = {};

    for i = 1, math.min(p129, #v130) do
        local v134 = p127[v130[i]];
        table.insert(v133, {
            Kind = v134.Kind,
            Target = v134.Target
        });
        local _ = i;
    end;

    return v133;
end;

function u1.Contracts(p135) -- Line: 591
    -- upvalues: roll (copy), u1 (copy)
    local Pool = u1.Pool;
    local v136 = tonumber(p135) or 0;

    return roll(Pool, math.floor(v136) * 7919 + 104729, u1.ContractCount);
end;

function u1.Dailies(p137) -- Line: 595
    -- upvalues: roll (copy), u1 (copy)
    local DailyPool = u1.DailyPool;
    local v138 = tonumber(p137) or 0;

    return roll(DailyPool, math.floor(v138) * 6271 + 15485863, u1.DailyCount);
end;

function u1.NewDay(p139) -- Line: 599
    -- upvalues: u1 (copy)
    local v140 = {};

    for _, v in u1.Dailies(p139) do
        table.insert(v140, {
            Progress = 0,
            Kind = v.Kind,
            Target = v.Target,
            By = {}
        });
    end;

    return {
        Contracts = v140
    };
end;

function u1.DayOf(p141, p142) -- Line: 607
    -- upvalues: u1 (copy)
    local v143;

    if type(p141) == "table" and type(p141.Days) == "table" then
        v143 = p141.Days or nil;
    else
        v143 = nil;
    end;

    if v143 then
        v143 = v143[tostring(p142)];
    end;

    if type(v143) == "table" and type(v143.Contracts) == "table" then
        return v143;
    end;

    return u1.NewDay(p142);
end;

function u1.NewWeek(p144, p145) -- Line: 616
    -- upvalues: u1 (copy)
    local v146 = {};

    for _, v in u1.Contracts(p145) do
        table.insert(v146, {
            Progress = 0,
            Kind = v.Kind,
            Target = v.Target,
            By = {}
        });
    end;

    return {
        Total = 0,
        Guild = p144,
        Week = p145,
        Contracts = v146,
        Points = {},
        Runs = {}
    };
end;

function u1.Number(p147) -- Line: 624
    local v148 = tonumber(p147) or 0;
    local math_floor_ret = math.floor(v148);

    return tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

function u1.ContractText(p149, p150) -- Line: 630
    -- upvalues: u34 (copy), u35 (copy), u1 (copy)
    local v151 = u34[p149] or u35[p149];

    if not v151 then
        return tostring(p149);
    end;

    local v152 = tonumber(p150) or v151.Target;

    if v152 == 1 and u1.ContractOne[p149] then
        return u1.ContractOne[p149];
    end;

    return string.format(v151.Text, u1.Number(v152));
end;

function u1.RewardFor(p153) -- Line: 640
    -- upvalues: u1 (copy)
    if type(p153) ~= "number" then
        return nil;
    end;

    for _, v in u1.BoardRewards do
        if v.From <= p153 and p153 <= v.To then
            return v;
        end;
    end;

    return nil;
end;

function u1.IsTagColour(p154) -- Line: 650
    -- upvalues: u36 (copy)
    local v155;

    if type(p154) == "string" then
        v155 = u36[p154] ~= nil;
    else
        v155 = false;
    end;

    return v155;
end;

function u1.TagColour(p156) -- Line: 654
    -- upvalues: u36 (copy), u1 (copy)
    local v157 = type(p156) == "string" and u36[p156] or u36[u1.DefaultTagColour];

    return v157.Colour, v157.Name;
end;

function u1.Log(p158, p159) -- Line: 659
    -- upvalues: u1 (copy)
    p158.Log = type(p158.Log) == "table" and (p158.Log or {}) or {};
    local Log = p158.Log;
    local v160 = {
        At = os.time(),
        Text = p159
    };
    table.insert(Log, v160);

    while #p158.Log > u1.LogSize do
        table.remove(p158.Log, 1);
    end;
end;

function u1.FeatValue(p161, p162) -- Line: 667
    local v163;

    if type(p161) == "table" and type(p161.Feats) == "table" then
        v163 = p161.Feats or nil;
    else
        v163 = nil;
    end;

    if v163 then
        v163 = v163[p162];
    end;

    local v164 = tonumber(v163) or 0;
    local math_floor_ret = math.floor(v164);

    return math.max(math_floor_ret, 0);
end;

function u1.Feats(p165) -- Line: 672
    -- upvalues: u1 (copy)
    local v166 = {};

    for _, v in u1.FeatKeys do
        v166[v] = u1.FeatValue(p165, v);
    end;

    return v166;
end;

function u1.Feat(p167) -- Line: 680
    -- upvalues: u37 (copy)
    return u37[p167];
end;

function u1.FeatTier(p168, p169) -- Line: 684
    -- upvalues: u37 (copy), u1 (copy)
    local v170 = u37[p169];

    if not v170 then
        return 0;
    end;

    local v171 = u1.FeatValue(p168, v170.Counter);
    local v172 = 0;

    for i, v in v170.Targets do
        if v171 < v then
            break;
        end;

        v172 = i;
    end;

    return v172;
end;

function u1.FeatNext(p173, p174) -- Line: 696
    -- upvalues: u37 (copy), u1 (copy)
    local v175 = u37[p174];

    if v175 then
        return v175.Targets[u1.FeatTier(p173, p174) + 1];
    end;

    return nil;
end;

function u1.FeatTierMap(p176) -- Line: 702
    -- upvalues: u1 (copy)
    local v177 = {};

    for _, v in u1.FeatTiers do
        v177[v.Key] = u1.FeatTier(p176, v.Key);
    end;

    return v177;
end;

function u1.FeatTierList(p178) -- Line: 710
    -- upvalues: u1 (copy)
    local v179 = {};

    for _, v in u1.FeatTiers do
        local v180 = u1.FeatTier(p178, v.Key);
        local v181 = {
            Key = v.Key,
            Name = v.Name,
            Counter = v.Counter,
            Value = u1.FeatValue(p178, v.Counter),
            Tier = v180,
            Next = v.Targets[v180 + 1],
            Max = #v.Targets
        };
        table.insert(v179, v181);
    end;

    return v179;
end;

function u1.FeatRises(p182, p183) -- Line: 719
    -- upvalues: u1 (copy)
    local v184 = {};

    for _, v in u1.FeatTiers do
        local v185 = u1.FeatTier(p183, v.Key);
        local v186;

        if type(p182) == "table" then
            v186 = p182[v.Key];
        else
            v186 = false;
        end;

        if (tonumber(v186) or 0) < v185 then
            table.insert(v184, {
                Key = v.Key,
                Tier = v185
            });
        end;
    end;

    return v184;
end;

function u1.AddFeats(p187, p188, p189) -- Line: 730
    -- upvalues: u1 (copy)
    p187.Feats = type(p187.Feats) == "table" and (p187.Feats or {}) or {};

    for i, v in type(p188) == "table" and p188 and p188 or {} do
        local v190 = tonumber(v) or 0;
        local math_floor_ret = math.floor(v190);

        if i ~= "BestDread" and (math_floor_ret > 0 and table.find(u1.FeatKeys, i)) then
            p187.Feats[i] = u1.FeatValue(p187, i) + math_floor_ret;
        end;
    end;

    if tonumber(p189) then
        local Feats = p187.Feats;
        local v191 = u1.FeatValue(p187, "BestDread");
        local math_floor_ret = math.floor(p189);
        Feats.BestDread = math.max(v191, math_floor_ret);
    end;
end;

local function prune(p192, p193) -- Line: 743
    -- upvalues: u1 (copy)
    for i in p192 do
        if (tonumber(i) or 0) <= p193 - u1.SeasonKeep then
            p192[i] = nil;
        end;
    end;
end;

function u1.AddSeason(p194, p195, p196) -- Line: 751
    -- upvalues: u1 (copy)
    local v197 = tonumber(p195);

    if not v197 or v197 < 0 then
        return nil;
    end;

    local math_floor_ret = math.floor(v197);
    local v198 = tostring(math_floor_ret);
    p194.SeasonScores = type(p194.SeasonScores) == "table" and (p194.SeasonScores or {}) or {};
    local v199 = 0;

    for i, v in type(p196) == "table" and p196 and p196 or {} do
        local v200 = tonumber(v) or 0;
        local math_floor_ret2 = math.floor(v200);
        local math_max_ret = math.max(math_floor_ret2, 0);
        v199 = v199 + math_max_ret;
        local v201;

        if type(p194.Members) == "table" then
            v201 = p194.Members[i] or nil;
        else
            v201 = nil;
        end;

        if type(v201) == "table" and math_max_ret > 0 then
            v201.SeasonPoints = type(v201.SeasonPoints) == "table" and (v201.SeasonPoints or {}) or {};
            v201.SeasonPoints[v198] = (tonumber(v201.SeasonPoints[v198]) or 0) + math_max_ret;
            local SeasonPoints = v201.SeasonPoints;

            for i2 in SeasonPoints do
                if (tonumber(i2) or 0) <= math_floor_ret - u1.SeasonKeep then
                    SeasonPoints[i2] = nil;
                end;
            end;
        end;
    end;

    p194.SeasonScores[v198] = (tonumber(p194.SeasonScores[v198]) or 0) + v199;
    local SeasonScores = p194.SeasonScores;

    for i in SeasonScores do
        if (tonumber(i) or 0) <= math_floor_ret - u1.SeasonKeep then
            SeasonScores[i] = nil;
        end;
    end;

    return p194.SeasonScores[v198];
end;

function u1.TierFor(p202, p203) -- Line: 773
    -- upvalues: u1 (copy)
    local v204 = tonumber(p202);

    if v204 then
        for _, v in u1.SeasonTiers do
            if v.From <= v204 and v204 <= v.To then
                return v.Tier;
            end;
        end;
    end;

    if (tonumber(p203) or 0) >= u1.SeasonFloor then
        return u1.SeasonTiers[#u1.SeasonTiers].Tier;
    end;

    return nil;
end;

function u1.SeasonHistory(p205) -- Line: 788
    -- upvalues: u1 (copy)
    local v206 = {};

    for i, v in type(p205) == "table" and type(p205.Seasons) == "table" and (p205.Seasons or {}) or {} do
        local v207 = tonumber(i);

        if v207 and (type(v) == "table" and type(v.Tier) == "string") then
            local v208 = {
                Season = v207,
                Name = u1.SeasonName(v207),
                Rank = tonumber(v.Rank),
                Tier = v.Tier,
                Score = tonumber(v.Score) or 0
            };
            table.insert(v206, v208);
        end;
    end;

    table.sort(v206, function(p209, p210) -- Line: 796
        return p209.Season < p210.Season;
    end);

    return v206;
end;

function u1.Effective(p211, p212) -- Line: 802
    -- upvalues: u1 (copy)
    if type(p211) == "table" then
        return p211.Rank == "Recruit" and (tonumber(p211.Joined) or 0) + u1.RecruitTime <= (p212 or os.time()) and "Member" or p211.Rank;
    end;

    return nil;
end;

return u1;
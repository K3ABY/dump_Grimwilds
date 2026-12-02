-- Decompiled with Potassium's decompiler.

local ReleaseData = require(script.Parent.ReleaseData);
local u1 = {
    WeekStart = 345600,
    WeekLength = 604800,
    BoardSize = 50,
    LevelScale = 1000000000000,
    XPScale = 100,
    XPCap = 9999999999,
    Classes = { "Warrior", "Berserker", "Rogue", "Wizard", "Brawler", "Priest", "Ranger", "Stormslinger", "Soulwarden", "Devourer", "Paladin", "Mistwalker" },
    Alcoves = {
        Alcove_Warrior = "Warrior",
        Alcove_Rogue = "Rogue",
        Alcove_Mage = "Wizard",
        Alcove_Brawler = "Brawler",
        Alcove_Cleric = "Priest",
        Alcove_Archer = "Ranger"
    },
    Rewards = { {
            From = 1,
            To = 1,
            Runes = 600,
            Piece = true
        }, {
            From = 2,
            To = 3,
            Runes = 350,
            Piece = true
        }, {
            From = 4,
            To = 10,
            Runes = 150
        } },
    LookStore = "RenownLooks_v1"
};
local u2 = {};

for i, v in u1.Classes do
    u2[v] = i;
end;

local function prefix(p3) -- Line: 32
    return p3 and "Studio" or "";
end;

function u1.Week(p4) -- Line: 36
    -- upvalues: u1 (copy)
    local v5 = p4 or os.time();

    return math.floor((v5 - u1.WeekStart) / u1.WeekLength);
end;

function u1.WeekEnds(p6) -- Line: 40
    -- upvalues: u1 (copy)
    return u1.WeekStart + (p6 + 1) * u1.WeekLength;
end;

function u1.ClearPoints(p7) -- Line: 44
    local v8 = tonumber(p7) or 0;
    local math_floor_ret = math.floor(v8);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 99);

    return math_clamp_ret * 20 + 100 + math_clamp_ret * 2 * math_clamp_ret;
end;

function u1.RewardFor(p9) -- Line: 49
    -- upvalues: u1 (copy)
    if type(p9) ~= "number" then
        return nil;
    end;

    for _, v in u1.Rewards do
        if v.From <= p9 and p9 <= v.To then
            return v;
        end;
    end;

    return nil;
end;

function u1.ClassScore(p10, p11) -- Line: 59
    -- upvalues: u1 (copy)
    local v12 = tonumber(p10) or 0;
    local math_floor_ret = math.floor(v12);
    local math_max_ret = math.max(0, math_floor_ret);
    local v13 = tonumber(p11) or 0;
    local math_floor_ret2 = math.floor(v13);
    local math_clamp_ret = math.clamp(math_floor_ret2, 0, u1.XPCap);

    return math_max_ret * u1.LevelScale + math_clamp_ret * u1.XPScale;
end;

function u1.AllScore(p14, p15, p16) -- Line: 65
    -- upvalues: u1 (copy), u2 (copy)
    return u1.ClassScore(p14, p15) + (u2[p16] or 0);
end;

function u1.Decode(p17) -- Line: 69
    -- upvalues: u1 (copy)
    local v18 = tonumber(p17) or 0;
    local math_floor_ret = math.floor(v18);
    local math_max_ret = math.max(0, math_floor_ret);
    local math_floor_ret2 = math.floor(math_max_ret / u1.LevelScale);
    local v19 = math_max_ret - math_floor_ret2 * u1.LevelScale;
    local math_floor_ret3 = math.floor(v19 / u1.XPScale);

    return {
        Level = math_floor_ret2,
        XP = math_floor_ret3,
        Class = u1.Classes[v19 - math_floor_ret3 * u1.XPScale]
    };
end;

function u1.Best(p20) -- Line: 78
    -- upvalues: u2 (copy), u1 (copy)
    local v21 = -1;
    local v22 = nil;

    for i, v in p20 or {} do
        if u2[i] and type(v) == "table" then
            local v23 = u1.ClassScore(v.Level, v.XP);

            if (v.Level or 0) > 0 and v21 < v23 then
                v22 = i;
                v21 = v23;
            end;
        end;
    end;

    return v22, v21;
end;

function u1.ClassBoard(p24, p25) -- Line: 91
    -- upvalues: ReleaseData (copy)
    return ReleaseData.Store((p25 and "Studio" or "") .. "RenownClass_v1_" .. tostring(p24));
end;

function u1.WeekBoard(p26, p27) -- Line: 95
    -- upvalues: ReleaseData (copy)
    return ReleaseData.Store((p27 and "Studio" or "") .. "RenownWeek_v1_" .. tostring(p26));
end;

function u1.Looks(p28) -- Line: 99
    -- upvalues: u1 (copy)
    return (p28 and "Studio" or "") .. u1.LookStore;
end;

function u1.IsBoard(p29) -- Line: 103
    -- upvalues: u2 (copy)
    return (p29 == "All" or p29 == "Week") and true or u2[p29] ~= nil;
end;

u1.DevGroup = 16762062;
u1.DevRank = 200;
u1.DevLife = 1800;
local u30 = {};

function u1.IsDev(p31) -- Line: 114
    -- upvalues: u30 (copy), u1 (copy)
    local v32 = tonumber(p31);

    if not v32 then
        return false;
    end;

    if game:GetService("RunService"):IsStudio() then
        local Attribute = workspace:GetAttribute("StudioRenownDevs");

        if type(Attribute) == "string" then
            for i in Attribute:gmatch("%d+") do
                if tonumber(i) == v32 then
                    return true;
                end;
            end;
        end;
    end;

    local success, result = pcall(require, script.Parent.RaceData);

    if success then
        if type(result) == "table" then
            success = result.Dev;
        else
            success = false;
        end;
    end;

    if success and table.find(success.UserIds or {}, v32) then
        return true;
    end;

    local v33 = u30[v32];

    if v33 and os.clock() - v33.At < u1.DevLife then
        return v33.Dev;
    end;

    local v34 = false;
    local PlayerByUserId = game:GetService("Players"):GetPlayerByUserId(v32);
    local v35;

    if PlayerByUserId then
        local v36;
        v35, v36 = pcall(PlayerByUserId.GetRankInGroup, PlayerByUserId, u1.DevGroup);

        if v35 then
            if type(v36) == "number" then
                v34 = u1.DevRank <= v36;
            else
                v34 = false;
            end;
        else
            v34 = v35;
        end;
    else
        local GroupService = game:GetService("GroupService");
        local v37;
        v35, v37 = pcall(GroupService.GetGroupsAsync, GroupService, v32);

        if v35 and type(v37) == "table" then
            for _, v in v37 do
                if v.Id == u1.DevGroup then
                    v34 = (v.Rank or 0) >= u1.DevRank;
                    break;
                end;
            end;
        end;
    end;

    if v35 then
        u30[v32] = {
            At = os.clock(),
            Dev = v34
        };
    end;

    return v34;
end;

return u1;
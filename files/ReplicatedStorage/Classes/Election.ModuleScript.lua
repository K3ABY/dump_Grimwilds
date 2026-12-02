-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local Signal = require(game.ReplicatedStorage.Classes.Signal);
require(game.ReplicatedStorage.Classes.FunctionUtils);
local u1 = {};
u1.__index = u1;

function u1.new(p2, p3, p4) -- Line: 37
    -- upvalues: u1 (copy), HttpService (copy), Signal (copy)
    local u5 = setmetatable({}, u1);
    u5.Id = HttpService:GenerateGUID(false);
    u5.Limit = p2 or 5;
    u5.TimeLimit = p3 or 60;
    u5.Players = p4 or {};
    u5.VoteGroups = {};
    u5.VoteCount = 0;
    u5.Debounce = {};
    u5.Finished = false;
    u5.WinningVote = nil;
    u5.Connects = {};
    u5.OnVoteUpdate = Signal.new();
    u5.OnComplete = Signal.new();
    u5:SetupConnect("PlayerRemoved", game.Players.PlayerRemoving:Connect(function(p6) -- Line: 54
        -- upvalues: u5 (copy)
        u5:PlayerRemoved(p6);
    end));
    u5:_Start();

    return u5;
end;

function u1.SetupConnect(p7, p8, p9) -- Line: 63
    if p7.Connects[p8] then
        p7.Connects[p8]:Disconnect();
        p7.Connects[p8] = nil;
    end;

    p7.Connects[p8] = p9;
end;

function u1._Start(u10) -- Line: 72
    u10.VoteCount = 0;
    u10.Finished = false;
    u10.WinningVote = nil;
    table.clear(u10.Debounce);

    for i = 1, u10.Limit do
        u10.VoteGroups[i] = {};
        local _ = i;
    end;

    for _, v in u10.Players do
        task.spawn(function() -- Line: 83
            -- upvalues: u10 (copy), v (copy)
            task.wait(u10.TimeLimit);

            if u10.Finished then
                return;
            end;

            if not table.find(u10.Players, v) then
                return;
            end;

            if u10.Debounce[v.Name] then
                return;
            end;

            local v11 = nil;

            for i = 1, #u10.VoteGroups do
                v11 = table.find(u10.VoteGroups[i], v.Name);

                if v11 then
                    break;
                end;

                local _ = i;
            end;

            if not v11 then
                u10:CastVote(v, nil);
            end;
        end);
    end;

    u10.OnVoteUpdate:Fire(u10.Id, u10.VoteGroups);
end;

function u1.CastVote(u12, u13, p14) -- Line: 105
    if u12.Finished then
        return;
    end;

    if not u13 then
        return;
    end;

    if u12.Debounce[u13.Name] then
        return;
    end;

    u12.Debounce[u13.Name] = true;
    task.delay(0.01, function() -- Line: 111
        -- upvalues: u12 (copy), u13 (copy)
        u12.Debounce[u13.Name] = nil;
    end);

    if not u12.VoteGroups then
        return;
    end;

    if p14 and not u12.VoteGroups[p14] then
        return;
    end;

    local v15 = nil;

    for i = 1, #u12.VoteGroups do
        local table_find_ret = table.find(u12.VoteGroups[i], u13.Name);

        if table_find_ret then
            table.remove(u12.VoteGroups[i], table_find_ret);
            v15 = true;
            break;
        end;

        local _ = i;
    end;

    if not v15 then
        u12.VoteCount = u12.VoteCount + 1;
    end;

    if not p14 then
        local v16 = 0;
        p14 = 1;

        for i = 1, #u12.VoteGroups do
            local v17;

            if v16 <= #u12.VoteGroups[i] then
                v16 = #u12.VoteGroups[i];
                p14 = i;
                v17 = p14;
                local v18 = p14;
                p14 = v17;
                v18 = v17;
            else
                v17 = i;
            end;
        end;
    end;

    table.insert(u12.VoteGroups[p14], u13.Name);
    u12.OnVoteUpdate:Fire(u12.Id, u12.VoteGroups);

    if u12.VoteCount >= #u12.Players then
        u12:Resolve();
    end;
end;

function u1.PlayerRemoved(p19, p20) -- Line: 153
    if p19.Finished then
        return;
    end;

    for i = 1, #p19.VoteGroups do
        local table_find_ret = table.find(p19.VoteGroups[i], p20.Name);

        if table_find_ret then
            table.remove(p19.VoteGroups[i], table_find_ret);
            break;
        end;

        local _ = i;
    end;

    local table_find_ret = table.find(p19.Players, p20);

    if table_find_ret then
        table.remove(p19.Players, table_find_ret);
    end;

    if p19.VoteCount > 0 and p19.VoteCount >= #p19.Players then
        p19:Resolve();
    end;
end;

function u1.Resolve(p21) -- Line: 174
    if p21.Finished then
        return;
    end;

    p21.Finished = true;
    local v22 = #p21.VoteGroups[1] or 0;
    local v23 = 1;

    for i = 2, #p21.VoteGroups do
        local v24;

        if v22 < #p21.VoteGroups[i] then
            v22 = #p21.VoteGroups[i];
            v23 = i;
            v24 = v23;
            local v25 = v23;
            v23 = v24;
            v25 = v24;
        else
            v24 = i;
        end;
    end;

    p21.WinningVote = v23;
    p21.OnComplete:Fire(p21.Id, v23);
end;

function u1.GetResult(p26) -- Line: 192
    return p26.WinningVote;
end;

function u1.Destroy(p27) -- Line: 196
    p27.Finished = true;
    p27.Players = nil;
    p27.VoteGroups = nil;
    p27.VoteCount = nil;
    p27.Debounce = nil;
    p27.WinningVote = nil;
    p27.Limit = nil;
    p27.TimeLimit = nil;

    if p27.Connects then
        for _, v in pairs(p27.Connects) do
            v:Disconnect();
        end;

        table.clear(p27.Connects);
        p27.Connects = nil;
    end;
end;

return u1;
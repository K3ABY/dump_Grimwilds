-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ActionData = require(ReplicatedStorage.Data.ActionData);
local u1 = {};
u1.__index = u1;

local function fx() -- Line: 10
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.FXHandler);

    return success and result and result or nil;
end;

function u1.new(p2) -- Line: 16
    -- upvalues: u1 (copy), RunService (copy)
    local u3 = setmetatable({}, u1);
    u3.Handler = p2;
    u3.Assigned = {};
    u3.Badges = {};
    u3.Move = nil;
    u3.LastCharges = nil;
    u3.Clock = 0;
    RunService.Heartbeat:Connect(function(p4) -- Line: 24
        -- upvalues: u3 (copy)
        local v5 = u3;
        v5.Clock = v5.Clock + p4;

        if u3.Clock < 0.15 then
            return;
        end;

        u3.Clock = 0;
        u3:Watch();
    end);

    return u3;
end;

function u1.Charges(p6) -- Line: 33
    -- upvalues: ActionData (copy)
    local v7 = p6.Handler:DeckCharacter();

    if not v7 then
        return 0;
    end;

    local v8 = v7:GetAttribute("FanCharges") or 0;
    local FanOfBlades = ActionData.FanOfBlades;
    local v9 = FanOfBlades and (FanOfBlades.Values and FanOfBlades.Values.KnifeMana) or 0;

    if v9 <= 0 then
        return v8;
    end;

    local v10 = (v7:GetAttribute("Mana") or 0) / v9 + 1e-6;
    local math_floor_ret = math.floor(v10);

    return math.min(v8, math_floor_ret);
end;

function u1.Active(p11) -- Line: 43
    -- upvalues: ActionData (copy)
    local Handler = p11.Handler;
    local Selected = Handler.Selected;
    local v12;

    if Selected then
        if Selected.SelectionType == "Action" then
            v12 = Selected.Selection and ActionData[Selected.Selection];
        else
            v12 = false;
        end;
    else
        v12 = Selected;
    end;

    local v13;

    if v12 == nil or v12.Knives ~= true then
        v13 = false;
    else
        v13 = Handler:CanPick();
    end;

    return v13;
end;

function u1.Used(p14) -- Line: 50
    local v15 = 0;

    for _, v in p14.Assigned do
        v15 = v15 + v;
    end;

    return v15;
end;

function u1.Badge(p16, p17, p18) -- Line: 58
    -- upvalues: ReplicatedStorage (copy), TweenService (copy)
    local Handler = p16.Handler;
    local v19 = Handler:FindEnemyFromIndex(p17);
    local v20 = v19 and Handler.CombatCards and Handler.CombatCards[v19];
    local v21 = p16.Badges[p17];

    if not v20 then
        return;
    end;

    if not v21 or v21.Parent ~= v20 then
        if v21 then
            v21:Destroy();
        end;

        v21 = ReplicatedStorage.Storage.UI.KnifeTallyTemplate:Clone();
        v21.Name = "KnifeTally";
        v21.Parent = v20;
        p16.Badges[p17] = v21;
    end;

    v21.Count.Text = "×" .. p18;
    v21.Pop.Scale = 1.4;
    TweenService:Create(v21.Pop, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
end;

function u1.Add(p22, p23) -- Line: 76
    local Handler = p22.Handler;
    local v24 = Handler:FindEnemyFromIndex(p23);

    if not v24 or v24:GetAttribute("Burrowed") then
        Handler:PlayFail();

        return true;
    end;

    local v25 = p22:Charges();

    if v25 <= p22:Used() then
        return p22:Submit();
    end;

    p22.Move = Handler.Selected.Selection;
    p22.Assigned[p23] = (p22.Assigned[p23] or 0) + 1;
    p22:Badge(p23, p22.Assigned[p23]);
    pcall(Handler.RefreshDeckState, Handler);
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.FXHandler);
    local v26 = success and result and result or nil;

    if v26 and v26.ActionCallout then
        v26:ActionCallout(v24, "Knife " .. p22:Used() .. " of " .. v25, false);
    end;

    return v25 > p22:Used() and true or p22:Submit();
end;

function u1.Submit(p27) -- Line: 101
    local Handler = p27.Handler;

    if p27:Used() <= 0 or not p27:Active() then
        return false;
    end;

    local v28 = {};
    local v29 = 0;
    local v30 = nil;

    for i, v in p27.Assigned do
        v28[tostring(i)] = v;

        if v29 < v then
            v30 = i;
            v29 = v;
        end;
    end;

    local Selection = Handler.Selected.Selection;
    p27:Clear();
    Handler:SubmitSelection({
        User = "Player",
        SelectionType = "Action",
        Selection = Selection,
        Target = v30,
        Knives = v28
    });

    return true;
end;

function u1.Clear(p31) -- Line: 125
    for _, v in p31.Badges do
        v:Destroy();
    end;

    p31.Badges = {};
    p31.Assigned = {};
    p31.Move = nil;
end;

function u1.Watch(p32) -- Line: 134
    local v33 = p32:Charges();

    if v33 ~= p32.LastCharges then
        p32.LastCharges = v33;
        pcall(p32.Handler.RefreshDeckState, p32.Handler);
    end;

    if p32.Move and (not p32:Active() or p32.Handler.Selected.Selection ~= p32.Move) then
        p32:Clear();
    end;
end;

return u1;
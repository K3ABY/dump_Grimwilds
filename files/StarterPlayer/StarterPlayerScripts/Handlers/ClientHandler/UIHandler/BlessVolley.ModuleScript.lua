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

local function values() -- Line: 16
    -- upvalues: ActionData (copy)
    return ActionData.Bless and ActionData.Bless.Values or {};
end;

function u1.new(p2) -- Line: 20
    -- upvalues: u1 (copy), RunService (copy)
    local u3 = setmetatable({}, u1);
    u3.Handler = p2;
    u3.Assigned = {};
    u3.Badges = {};
    u3.Move = nil;
    u3.LastCharges = nil;
    u3.Clock = 0;
    RunService.Heartbeat:Connect(function(p4) -- Line: 28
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

function u1.Charges(p6) -- Line: 37
    -- upvalues: ActionData (copy)
    local v7 = p6.Handler:DeckCharacter();

    if not v7 then
        return 0;
    end;

    local v8 = v7:GetAttribute("BlessCharges") or 0;
    local v9 = (ActionData.Bless and ActionData.Bless.Values or {}).BlessMana or 0;

    if v9 <= 0 then
        return v8;
    end;

    local v10 = (v7:GetAttribute("Mana") or 0) / v9 + 1e-6;
    local math_floor_ret = math.floor(v10);

    return math.min(v8, math_floor_ret);
end;

function u1.Active(p11) -- Line: 46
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

    if v12 == nil or v12.Blessings ~= true then
        v13 = false;
    else
        v13 = Handler:CanPick();
    end;

    return v13;
end;

function u1.Used(p14) -- Line: 53
    local v15 = 0;

    for _, v in p14.Assigned do
        v15 = v15 + v;
    end;

    return v15;
end;

function u1.Ally(p16, p17) -- Line: 61
    for _, v in p16.Handler:LivingAllies() do
        if v:GetAttribute("Order") == p17 then
            return v;
        end;
    end;

    return nil;
end;

function u1.Badge(p18, p19, p20) -- Line: 70
    -- upvalues: ReplicatedStorage (copy), TweenService (copy)
    local Handler = p18.Handler;
    local v21 = p18:Ally(p19);
    local v22 = v21 and Handler.CombatCards and Handler.CombatCards[v21];
    local v23 = p18.Badges[p19];

    if not v22 then
        return;
    end;

    if not v23 or v23.Parent ~= v22 then
        if v23 then
            v23:Destroy();
        end;

        v23 = ReplicatedStorage.Storage.UI.KnifeTallyTemplate:Clone();
        v23.Name = "BlessTally";
        v23.AnchorPoint = Vector2.new(0, 0.5);
        v23.Position = UDim2.new(1, 6, 0.5, 0);
        v23.Parent = v22;
        p18.Badges[p19] = v23;
    end;

    v23.Count.Text = "×" .. p20;
    v23.Pop.Scale = 1.4;
    TweenService:Create(v23.Pop, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
end;

function u1.Add(p24, p25) -- Line: 90
    -- upvalues: ActionData (copy)
    local Handler = p24.Handler;
    local v26 = p24:Ally(p25);

    if not v26 then
        Handler:PlayFail();

        return true;
    end;

    local v27 = p24:Charges();

    if v27 <= p24:Used() then
        return p24:Submit();
    end;

    if (v26:GetAttribute("Blessings") or 0) + (p24.Assigned[p25] or 0) >= ((ActionData.Bless and ActionData.Bless.Values or {}).Cap or 3) then
        Handler:PlayFail();

        return true;
    end;

    p24.Move = Handler.Selected.Selection;
    p24.Assigned[p25] = (p24.Assigned[p25] or 0) + 1;
    p24:Badge(p25, p24.Assigned[p25]);
    pcall(Handler.RefreshDeckState, Handler);
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.FXHandler);
    local v28 = success and result and result or nil;

    if v28 and v28.ActionCallout then
        v28:ActionCallout(v26, "Blessing " .. p24:Used() .. " of " .. v27, false);
    end;

    return v27 > p24:Used() and true or p24:Submit();
end;

function u1.Submit(p29) -- Line: 120
    local Handler = p29.Handler;

    if p29:Used() <= 0 or not p29:Active() then
        return false;
    end;

    local v30 = {};
    local v31 = 0;
    local v32 = nil;

    for i, v in p29.Assigned do
        v30[tostring(i)] = v;

        if v31 < v then
            v32 = i;
            v31 = v;
        end;
    end;

    local Selection = Handler.Selected.Selection;
    p29:Clear();
    Handler:SubmitSelection({
        User = "Player",
        SelectionType = "Action",
        Selection = Selection,
        Target = v32,
        Blessings = v30
    });

    return true;
end;

function u1.Clear(p33) -- Line: 144
    for _, v in p33.Badges do
        v:Destroy();
    end;

    p33.Badges = {};
    p33.Assigned = {};
    p33.Move = nil;
end;

function u1.Watch(p34) -- Line: 153
    local v35 = p34:Charges();

    if v35 ~= p34.LastCharges then
        p34.LastCharges = v35;
        pcall(p34.Handler.RefreshDeckState, p34.Handler);
    end;

    if p34.Move and (not p34:Active() or p34.Handler.Selected.Selection ~= p34.Move) then
        p34:Clear();
    end;
end;

return u1;
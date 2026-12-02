-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Splash = require(ReplicatedStorage.Classes.Splash);
local ActionData = require(ReplicatedStorage.Data.ActionData);
local u1 = {};
u1.__index = u1;
u1.Colour = Color3.fromRGB(255, 136, 56);
u1.Deep = Color3.fromRGB(196, 80, 30);
u1.Hot = Color3.fromRGB(255, 196, 120);

function u1.new(p2) -- Line: 14
    -- upvalues: u1 (copy)
    local v3 = setmetatable({}, u1);
    v3.Handler = p2;
    v3.Marked = {};
    v3.Marks = {};
    v3.Spare = {};
    v3.Tinted = {};
    v3.Pulse = nil;

    return v3;
end;

function u1.Hovered(p4) -- Line: 25
    local Handler = p4.Handler;
    local HoveredFoe = Handler.HoveredFoe;

    if HoveredFoe then
        return HoveredFoe;
    end;

    local v5 = Handler.PlayerClient and Handler.PlayerClient.HoverFighter;
    local Enemies = workspace:FindFirstChild("Enemies");

    if v5 and (Enemies and v5.Parent == Enemies) then
        return v5;
    end;

    return nil;
end;

function u1.Wanted(p6) -- Line: 37
    -- upvalues: Splash (copy), ActionData (copy)
    local Handler = p6.Handler;
    local v7 = {};

    if not (Handler.CombatCards and next(Handler.CombatCards)) then
        return v7;
    end;

    local v8 = Handler:CanPick() and Handler.Selected and Handler.Selected.Selection;

    if v8 then
        if Handler:SelectedTargetsAllies() then
            return v7;
        end;

        local v9 = p6:Hovered();

        if v9 and Splash.Standing(v9) then
            for _, v in Splash.Hits(v8, v9, Handler:DeckCharacter()) do
                v7[v] = true;
            end;
        end;

        return v7;
    end;

    local v10 = Handler.DeckHover and Handler.DeckHover.Name;

    if v10 then
        v10 = ActionData[v10];
    end;

    if v10 and (v10.AllTargets and (v10.Damage or 0) > 0) then
        for _, v in Splash.Foes() do
            v7[v] = true;
        end;
    end;

    return v7;
end;

function u1.Take(p11) -- Line: 66
    -- upvalues: u1 (copy)
    local table_remove_ret = table.remove(p11.Spare);

    if table_remove_ret then
        return table_remove_ret;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.Name = "SplashMark";
    Highlight.OutlineColor = u1.Colour;
    Highlight.FillColor = u1.Deep;
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
    Highlight.Enabled = false;

    return Highlight;
end;

function u1.Drop(p12, p13) -- Line: 80
    local v14 = p12.Marks[p13];

    if not v14 then
        return;
    end;

    p12.Marks[p13] = nil;
    v14.Enabled = false;
    v14.Adornee = nil;
    table.insert(p12.Spare, v14);
end;

function u1.Paint(p15, p16) -- Line: 89
    -- upvalues: u1 (copy)
    for _, v in p15.Marks do
        v.OutlineTransparency = 0.05 + p16 * 0.35;
        v.FillTransparency = 0.8 + p16 * 0.12;
    end;

    local v17 = u1.Colour:Lerp(u1.Hot, p16 * 0.7);

    for i in p15.Tinted do
        if i.Parent then
            i.ImageColor3 = v17;
        end;
    end;
end;

function u1.Tint(p18, p19) -- Line: 102
    local v20 = p18.Handler.CombatCards or {};
    local v21 = {};

    for i in p19 do
        local v22 = v20[i];
        local v23 = v22 and v22.Parent and v22:FindFirstChild("Frame");

        if v23 and v23:IsA("ImageLabel") then
            v21[v23] = true;

            if not p18.Tinted[v23] then
                p18.Tinted[v23] = v23.ImageColor3;
            end;
        end;
    end;

    for i, v in p18.Tinted do
        if not v21[i] then
            i.ImageColor3 = v;
            p18.Tinted[i] = nil;
        end;
    end;
end;

function u1.Refresh(u24) -- Line: 123
    -- upvalues: RunService (copy)
    local v25 = u24:Wanted();

    for i in u24.Marks do
        if not v25[i] then
            u24:Drop(i);
        end;
    end;

    for i in v25 do
        if not u24.Marks[i] then
            local v26 = u24:Take();
            v26.Adornee = i;
            v26.Parent = workspace.CurrentCamera;
            v26.Enabled = true;
            u24.Marks[i] = v26;
        end;
    end;

    u24.Marked = v25;
    u24:Tint(v25);

    if next(v25) and not u24.Pulse then
        u24.Pulse = RunService.Heartbeat:Connect(function() -- Line: 142
            -- upvalues: u24 (copy)
            for i in u24.Marked do
                if not (i.Parent and (not i:GetAttribute("Dead") and (i:GetAttribute("Health") or 1) > 0)) then
                    task.defer(function() -- Line: 145
                        -- upvalues: u24 (ref)
                        u24.Handler:RefreshTargetHighlights();
                    end);

                    return;
                end;
            end;

            local v27 = os.clock() * 4;
            u24:Paint((math.sin(v27) + 1) / 2);
        end);

        return v25;
    end;

    if not next(v25) and u24.Pulse then
        u24.Pulse:Disconnect();
        u24.Pulse = nil;
    end;

    return v25;
end;

function u1.Clear(p28) -- Line: 160
    for i in p28.Marks do
        p28:Drop(i);
    end;

    p28.Marked = {};
    p28:Tint({});

    if p28.Pulse then
        p28.Pulse:Disconnect();
        p28.Pulse = nil;
    end;
end;

return u1;
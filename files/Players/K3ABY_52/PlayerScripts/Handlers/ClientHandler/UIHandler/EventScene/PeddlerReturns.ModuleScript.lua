-- Decompiled with Potassium's decompiler.

local WanderingPeddler = require(script.Parent.WanderingPeddler);
local v1 = {
    Beats = {}
};
local Beats = v1.Beats;

local function fade(p2, p3) -- Line: 11
    for _, descendant in p2:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = p3;
        end;
    end;
end;

function v1.Start(p4) -- Line: 19
    -- upvalues: WanderingPeddler (copy)
    WanderingPeddler.Start(p4);
    local Peddler = p4.Peddler;

    if Peddler.Cart and Peddler.CartBase then
        local v5 = CFrame.new(Peddler.CartBase.Position + Vector3.new(0, 0.32, 0)) * CFrame.fromOrientation(0, select(2, Peddler.CartBase:ToOrientation()), 0);
        Peddler.Cart:PivotTo(v5);
        Peddler.CartBase = v5;
    end;

    local v6 = p4:Target("Goods");

    if v6 then
        v6 = v6:FindFirstChild("GiftBundle");
    end;

    Peddler.Gift = v6;
    local v7 = Peddler.Gift and Peddler.Gift:GetPivot();
    Peddler.GiftBase = v7;
    local v8 = p4:Target("Peddler");

    if v8 then
        v8 = v8:FindFirstChild("Toast");
    end;

    Peddler.Toast = v8;
    Peddler.Cups = {};
    Peddler.CupBase = {};

    if Peddler.Toast then
        for _, child in Peddler.Toast:GetChildren() do
            if child.Name == "Cup" then
                table.insert(Peddler.Cups, child);
                Peddler.CupBase[child] = child:GetPivot();
            end;
        end;

        Peddler.Bottle = Peddler.Toast:FindFirstChild("Bottle");
        local v9 = Peddler.Bottle and Peddler.Bottle:GetPivot();
        Peddler.BottleBase = v9;
    end;
end;

v1.Node = WanderingPeddler.Node;
v1.Stop = WanderingPeddler.Stop;
local u10 = {};

local function once(u11, u12) -- Line: 49
    -- upvalues: u10 (copy)
    if u10[u11] then
        return true;
    end;

    u10[u11] = true;
    task.spawn(function() -- Line: 52
        -- upvalues: u12 (copy), u10 (ref), u11 (copy)
        pcall(u12);
        u10[u11] = nil;
    end);

    return true;
end;

local function clink(p13, u14, u15, p16) -- Line: 60
    local Peddler = p13.Peddler;
    local u17 = Peddler.Cups[1];
    local u18 = Peddler.Cups[2];

    if not (u17 and u18) then
        return;
    end;

    local u19 = Peddler.CupBase[u17];
    local u20 = Peddler.CupBase[u18];
    local u21 = (u19.Position + u20.Position) / 2;
    p13:Animate(p16, function(p22) -- Line: 66
        -- upvalues: u17 (copy), u19 (copy), u21 (copy), u14 (copy), u15 (copy), u18 (copy), u20 (copy)
        local math_sin_ret = math.sin(p22 * 3.141592653589793);
        u17:PivotTo(u19 + (u21 - u19.Position) * u14 * math_sin_ret + Vector3.new(0, u15 * math_sin_ret, 0));
        u18:PivotTo(u20 + (u21 - u20.Position) * u14 * math_sin_ret + Vector3.new(0, u15 * math_sin_ret, 0));
    end);
    u17:PivotTo(u19);
    u18:PivotTo(u20);
end;

v1.Hover = {
    Goods = function(u23) -- Line: 77, Name: Goods
        -- upvalues: u10 (copy)
        local Peddler = u23.Peddler;

        if Peddler and Peddler.Gift then
            u23:Sound("rbxassetid://85275364470167", 0.8, 1.2);
            local Gift = Peddler.Gift;

            local function u25() -- Line: 81
                -- upvalues: Peddler (copy), u23 (copy)
                local GiftBase = Peddler.GiftBase;
                u23:Animate(0.4, function(p24) -- Line: 83
                    -- upvalues: Peddler (ref), GiftBase (copy)
                    local math_sin_ret = math.sin(p24 * 3.141592653589793);
                    Peddler.Gift:PivotTo(GiftBase * CFrame.new(0, math_sin_ret * 0.18, 0) * CFrame.Angles(0, 0, math.sin(p24 * 3.141592653589793 * 3) * 0.06 * (1 - p24)));
                end);
                Peddler.Gift:PivotTo(GiftBase);
            end;

            if u10[Gift] then
                return true;
            end;

            u10[Gift] = true;
            task.spawn(function() -- Line: 52
                -- upvalues: u25 (copy), u10 (ref), Gift (copy)
                pcall(u25);
                u10[Gift] = nil;
            end);

            return true;
        end;
    end,

    Peddler = function(u26) -- Line: 91, Name: Peddler
        -- upvalues: clink (copy), u10 (copy)
        local Peddler = u26.Peddler;

        if Peddler and #Peddler.Cups == 2 then
            u26:Sound("rbxassetid://87715879517091", 0.35, 2.6);

            local function u27() -- Line: 95
                -- upvalues: clink (ref), u26 (copy)
                clink(u26, 0.42, 0.12, 0.4);
            end;

            if u10.cups then
                return true;
            end;

            u10.cups = true;
            local u28 = "cups";
            task.spawn(function() -- Line: 52
                -- upvalues: u27 (copy), u10 (ref), u28 (copy)
                pcall(u27);
                u10[u28] = nil;
            end);

            return true;
        end;
    end,

    Blades = WanderingPeddler.Hover.Blades
};

function Beats.Gift(p29) -- Line: 103
    -- upvalues: fade (copy)
    local Peddler = p29.Peddler;
    p29:FocusOn("Gift", 0.5);
    p29:Sound("rbxassetid://85275364470167", 0.9, 1);

    if not (Peddler.Gift and Peddler.GiftBase) then
        return;
    end;

    local v30 = (p29.Home.Position - Peddler.GiftBase.Position) * Vector3.new(1, 0, 1);
    local u31 = v30.Magnitude > 0 and v30.Unit or Vector3.new(0, 0, -1);
    p29:Animate(0.5, function(p32) -- Line: 110
        -- upvalues: Peddler (copy), u31 (ref)
        Peddler.Gift:PivotTo(Peddler.GiftBase + Vector3.new(0, 1.6 * p32, 0) + u31 * 0.6 * p32);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    task.wait(0.25);
    p29:Sound("rbxassetid://85275364470167", 0.9, 1.3);
    local Pivot = Peddler.Gift:GetPivot();
    p29:Animate(0.45, function(p33) -- Line: 116
        -- upvalues: Peddler (copy), Pivot (copy), u31 (ref), fade (ref)
        Peddler.Gift:PivotTo(Pivot + u31 * 2.4 * p33);
        fade(Peddler.Gift, p33);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
end;

function Beats.Toast(u34) -- Line: 123
    -- upvalues: clink (copy)
    local Peddler = u34.Peddler;
    u34:FocusOn("Toast", 0.5);

    if Peddler.Bottle and Peddler.BottleBase then
        u34:Spawn(function() -- Line: 127
            -- upvalues: u34 (copy), Peddler (copy)
            u34:Animate(0.4, function(p35) -- Line: 128
                -- upvalues: Peddler (ref)
                Peddler.Bottle:PivotTo(Peddler.BottleBase * CFrame.Angles(0, 0, math.sin(p35 * 3.141592653589793) * 0.3490658503988659));
            end);
            Peddler.Bottle:PivotTo(Peddler.BottleBase);
        end);
    end;

    task.wait(0.25);
    u34:Spawn(function() -- Line: 135
        -- upvalues: u34 (copy)
        task.wait(0.28);
        u34:Sound("rbxassetid://87715879517091", 0.6, 2.4);
    end);
    clink(u34, 0.46, 0.55, 0.6);

    if Peddler.Peddler and Peddler.PeddlerBase then
        u34:Animate(0.45, function(p36) -- Line: 141
            -- upvalues: Peddler (copy)
            local Peddler2 = Peddler.Peddler;
            local PeddlerBase = Peddler.PeddlerBase;
            local v37 = math.sin(p36 * 3.141592653589793) * 0.5;
            Peddler2:PivotTo(PeddlerBase + Vector3.new(0, v37, 0));
        end);
    end;
end;

Beats.Bandits = WanderingPeddler.Beats.Bandits;

return v1;
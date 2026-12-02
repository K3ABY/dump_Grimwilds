-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Hiss = { "rbxassetid://73906801267451", 0.7 },
    Shimmer = { "rbxassetid://84419255038388", 0.9 },
    Coins = { "rbxassetid://86571610491535", 0.9 },
    Pouch = { "rbxassetid://85275364470167", 1 },
    Chime = { "rbxassetid://111907630266326", 0.8 },
    Rumble = { "rbxassetid://108087747793625", 0.7 },
    Crack = { "rbxassetid://125171302810668", 1.2 },
    Crumble = { "rbxassetid://92516824955196", 1.1 },
    Whoosh = { "rbxassetid://81637824980837", 1 },
    Pry = { "rbxassetid://130227939296126", 0.8 }
};

local function play(p3, p4, p5, p6) -- Line: 21
    -- upvalues: u2 (copy)
    local v7 = u2[p4];

    if v7 then
        p3:Sound(v7[1], v7[2], p5, p6);
    end;
end;

local function state(p8) -- Line: 28
    return p8.Shrine;
end;

local function snapshot(p9) -- Line: 32
    local v10 = {};

    for _, descendant in p9:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name ~= "Hit" then
            table.insert(v10, { descendant, descendant.CFrame });
        end;
    end;

    return v10;
end;

local function clip(p11, p12, p13, p14) -- Line: 42
    if p11 then
        p11 = p11:FindFirstChildOfClass("Humanoid");
    end;

    if not p11 then
        return nil;
    end;

    local v15 = p11:FindFirstChildOfClass("Animator");

    if not v15 then
        v15 = Instance.new("Animator");
        v15.Parent = p11;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p12;
    local v16 = v15:LoadAnimation(Animation);
    v16.Looped = p13 == true;
    v16.Priority = p14 or Enum.AnimationPriority.Action;

    return v16;
end;

local function pulse(p17, u18, u19, p20) -- Line: 60
    if not u18 then
        return;
    end;

    local u21 = u18:GetAttribute("Base") or u18.Brightness;
    u18:SetAttribute("Base", u21);
    p17:Animate(p20, function(p22) -- Line: 66
        -- upvalues: u18 (copy), u21 (copy), u19 (copy)
        u18.Brightness = u21 + (u19 - u21) * math.sin(p22 * 3.141592653589793);
    end, Enum.EasingStyle.Linear);
    u18.Brightness = u21;
end;

function v1.Start(p23) -- Line: 72
    -- upvalues: snapshot (copy), clip (copy)
    local u24 = {};
    p23.Shrine = u24;
    local v25 = p23:Target("Shrine");
    u24.ShrineParts = v25 and (snapshot(v25) or {}) or {};

    if v25 then
        v25 = v25:FindFirstChild("SealLight", true);
    end;

    u24.Seal = v25;
    local v26 = p23:Target("Coins");
    u24.CoinParts = {};

    if v26 then
        for _, v in snapshot(v26) do
            if not (string.find(v[1].Name, "StandIn") or v[1]:GetAttribute("Fixed")) then
                table.insert(u24.CoinParts, v);
            end;
        end;
    end;

    u24.Keeper = p23:Actor("Keeper");
    local v27 = u24.Keeper and u24.Keeper:GetPivot();
    u24.KeeperBase = v27;
    u24.Idle = clip(u24.Keeper, "rbxassetid://98331986484028", true, Enum.AnimationPriority.Idle);

    if u24.Idle then
        u24.Idle:Play(0.2, 1, 0.8);
    end;

    local u28 = {};

    for _, descendant in p23.Scene.Dressing:GetDescendants() do
        if descendant:IsA("PointLight") then
            table.insert(u28, { descendant, descendant.Brightness, #u28 * 2.7 });
        end;
    end;

    p23:Loop("Flicker", function(p29) -- Line: 99
        -- upvalues: u28 (copy), u24 (copy)
        for _, v in u28 do
            local v30 = math.noise(p29 * 2.1 + v[3], 0.3) * 0.6 + math.noise(p29 * 6.1, v[3]) * 0.4;
            v[1].Brightness = v[2] * (0.9 + v30 * 0.2);
        end;

        if u24.Seal and not u24.Busy then
            u24.Seal.Brightness = math.sin(p29 * 1.7) * 0.35 + 1.6;
        end;
    end);
end;

function v1.Node(p31) -- Line: 110
    if p31.CamTo ~= p31.Home then
        p31:MoveCamera(p31.Home, 0.8);
    end;
end;

function v1.Stop(p32) -- Line: 116
    local Shrine = p32.Shrine;

    if Shrine and Shrine.Idle then
        Shrine.Idle:Stop(0);
    end;
end;

function Beats.OfferBlood(p33) -- Line: 123
    -- upvalues: u2 (copy), pulse (copy)
    local Shrine = p33.Shrine;
    p33:FocusOn("Shrine", 0.8);
    local Hiss = u2.Hiss;

    if Hiss then
        p33:Sound(Hiss[1], Hiss[2], 0.8, nil);
    end;

    task.wait(0.25);
    Shrine.Busy = true;
    pulse(p33, Shrine.Seal, 4, 0.9);
    Shrine.Busy = false;
    local Shimmer = u2.Shimmer;

    if Shimmer then
        p33:Sound(Shimmer[1], Shimmer[2], 0.8, nil);
    end;
end;

function Beats.OfferCoin(p34) -- Line: 134
    -- upvalues: u2 (copy)
    local Shrine = p34.Shrine;
    p34:MoveCamera(p34.Home, 0.6);
    local Coins = u2.Coins;

    if Coins then
        p34:Sound(Coins[1], Coins[2], 1.1, nil);
    end;

    p34:Animate(0.6, function(p35) -- Line: 138
        -- upvalues: Shrine (copy)
        local v36 = math.sin(p35 * 3.141592653589793 * 3) * 0.05 * (1 - p35);

        for _, v in Shrine.CoinParts do
            v[1].CFrame = v[2] + Vector3.new(0, v36, 0);
        end;
    end, Enum.EasingStyle.Linear);
    local Coins2 = u2.Coins;

    if Coins2 then
        p34:Sound(Coins2[1], Coins2[2], 0.9, nil);
    end;
end;

function Beats.Drink(p37) -- Line: 147
    -- upvalues: u2 (copy), pulse (copy)
    local Shrine = p37.Shrine;
    p37:FocusOn("Shrine", 0.7);
    local Chime = u2.Chime;

    if Chime then
        p37:Sound(Chime[1], Chime[2], 0.55, nil);
    end;

    local Rumble = u2.Rumble;

    if Rumble then
        p37:Sound(Rumble[1], Rumble[2], 1, nil);
    end;

    Shrine.Busy = true;
    p37:Shake(0.06, 1.2);
    pulse(p37, Shrine.Seal, 7, 1.3);
    Shrine.Busy = false;
    p37:MoveCamera(p37.Home, 0.5);
end;

function Beats.Pay(p38) -- Line: 159
    -- upvalues: u2 (copy), pulse (copy)
    local Shrine = p38.Shrine;
    local v39 = p38:Target("Shrine");
    local u40 = v39 and v39:GetBoundingBox().Position or p38.Scene.Origin.Position;
    local Pouch = u2.Pouch;

    if Pouch then
        p38:Sound(Pouch[1], Pouch[2], 1, nil);
    end;

    p38:Animate(0.9, function(p41) -- Line: 164
        -- upvalues: Shrine (copy), u40 (copy)
        for _, v in Shrine.CoinParts do
            local Position = v[2].Position;
            local Vector3_new_ret = Vector3.new(u40.X, Position.Y - 0.3, u40.Z - 1.2);
            local v42 = v[1];
            local CFrame_new = CFrame.new;
            local v43 = Position:Lerp(Vector3_new_ret, p41);
            local v44 = math.sin(p41 * 3.141592653589793) * 0.6;
            v42.CFrame = CFrame_new(v43 + Vector3.new(0, v44, 0)) * v[2].Rotation;
            v[1].LocalTransparencyModifier = math.clamp((p41 - 0.6) / 0.4, 0, 1);
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
    local Coins = u2.Coins;

    if Coins then
        p38:Sound(Coins[1], Coins[2], 0.8, nil);
    end;

    Shrine.Busy = true;
    pulse(p38, Shrine.Seal, 4, 0.5);
    Shrine.Busy = false;
end;

function Beats.Break(p45) -- Line: 178
    -- upvalues: u2 (copy), pulse (copy)
    local Shrine = p45.Shrine;
    p45:FocusOn("Shrine", 0.5);
    task.wait(0.2);
    local Crack = u2.Crack;

    if Crack then
        p45:Sound(Crack[1], Crack[2], 0.9, nil);
    end;

    local Crumble = u2.Crumble;

    if Crumble then
        p45:Sound(Crumble[1], Crumble[2], 1, nil);
    end;

    p45:Shake(0.25, 0.8);
    local u46 = Shrine.ShrineParts[1] and Shrine.ShrineParts[1][2].Position or p45.Scene.Origin.Position;
    Shrine.Busy = true;
    p45:Animate(0.6, function(p47) -- Line: 187
        -- upvalues: Shrine (copy), u46 (copy)
        local CFrame_Angles_ret = CFrame.Angles(0.12217304763960307 * p47, 0, -0.05235987755982989 * p47);

        for _, v in Shrine.ShrineParts do
            local v48 = CFrame.new(u46):ToObjectSpace(v[2]);
            v[1].CFrame = CFrame.new(u46) * CFrame_Angles_ret * v48;
        end;

        if Shrine.Seal then
            Shrine.Seal.Brightness = 1.6 * (1 - p47);
        end;
    end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    task.wait(0.15);
    pulse(p45, Shrine.Seal, 6, 0.45);

    if Shrine.Seal then
        Shrine.Seal.Brightness = 0.6;
    end;
end;

function Beats.Rise(p49) -- Line: 204
    -- upvalues: clip (copy), u2 (copy)
    local Shrine = p49.Shrine;

    if not (Shrine.Keeper and Shrine.KeeperBase) then
        return;
    end;

    p49:FocusOn("Keeper", 0.5);
    local v50 = clip(Shrine.Keeper, "rbxassetid://112811234341604", false);

    if v50 then
        v50:Play(0.1, 1, 1);
    end;

    local Whoosh = u2.Whoosh;

    if Whoosh then
        p49:Sound(Whoosh[1], Whoosh[2], 0.9, nil);
    end;

    local Pry = u2.Pry;

    if Pry then
        p49:Sound(Pry[1], Pry[2], 0.7, nil);
    end;

    local u51 = (p49.Home.Position - Shrine.KeeperBase.Position) * Vector3.new(1, 0, 1);
    p49:Animate(0.8, function(p52) -- Line: 217
        -- upvalues: Shrine (copy), u51 (copy)
        Shrine.Keeper:PivotTo(Shrine.KeeperBase + u51.Unit * 1.4 * p52);
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    p49:Shake(0.12, 0.5);
end;

return v1;
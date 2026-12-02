-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local Players = game:GetService("Players");
local u1 = {};
u1.__index = u1;
local LocalPlayer = Players.LocalPlayer;
local Vector2_new_ret = Vector2.new(32.5, 48.5);
local Color3_fromRGB_ret = Color3.fromRGB(200, 170, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(40, 34, 60);
local Color3_fromRGB_ret3 = Color3.fromRGB(222, 58, 84);
local Color3_fromRGB_ret4 = Color3.fromRGB(201, 192, 168);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret5 = Color3.fromRGB(86, 84, 92);
local Color3_fromRGB_ret6 = Color3.fromRGB(228, 52, 62);
local Color3_fromRGB_ret7 = Color3.fromRGB(70, 36, 40);
local Color3_fromRGB_ret8 = Color3.fromRGB(176, 160, 255);
local Color3_fromRGB_ret9 = Color3.fromRGB(120, 170, 255);
local Color3_fromRGB_ret10 = Color3.fromRGB(205, 226, 255);
local Color3_fromRGB_ret11 = Color3.fromRGB(150, 182, 255);
local u2 = { 132905874116250, 128809921734761, 135197937098675, 115898634967792, 115974521383127, 99309177713991, 118670338548919, 136359267320401 };
local Vector2_new_ret2 = Vector2.new(32.5, 44.5);
local u3 = {
    Vector2.new(32.5, 15),
    Vector2.new(47.5, 44.5),
    Vector2.new(32.5, 73),
    Vector2.new(17.5, 44.5)
};
local u4 = {
    Brawler = "Forge",
    Wizard = "Prism",
    Priest = "Sun",
    Paladin = "Oath",
    Ranger = "Quiver"
};
local u5 = { { "Ornament", "GemTL" }, { "Ornament", "GemTR" }, { "Ornament", "GemBL" }, { "Ornament", "GemBR" }, { "Ornament", "PendantGem" }, { "Panel", "GemTL" }, { "Panel", "GemTR" }, { "Panel", "GemBL" }, { "Panel", "GemBR" }, { "Panel", "CapTopGem" }, { "Panel", "CapBottomGem" }, { "Vitals", "LintelGem" }, { "Vitals", "LintelGemR" } };

local function clamp01(p6) -- Line: 34
    return math.clamp(p6, 0, 1);
end;

local function easeOut(p7) -- Line: 38
    return 1 - (1 - math.clamp(p7, 0, 1)) ^ 3;
end;

local function bump(p8, p9) -- Line: 42
    return math.exp(-(p8 * p8) / (p9 * p9));
end;

local function lerpColor(p10, p11, p12) -- Line: 46
    return p10:Lerp(p11, (math.clamp(p12, 0, 1)));
end;

local function decodeEffects(p13) -- Line: 50
    -- upvalues: HttpService (copy)
    local Attribute = p13:GetAttribute("Effects");

    if type(Attribute) ~= "string" or Attribute == "" then
        return {};
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, Attribute);

    return not (success and (type(result) == "table" and result)) and {} or result;
end;

function u1.new(p14) -- Line: 57
    -- upvalues: u1 (copy)
    local v15 = setmetatable({}, u1);
    v15.UIHandler = p14;
    v15.Time = 0;
    v15.TurnAt = -10;
    v15.WaitAt = -10;
    v15.HitAt = -10;
    v15.HealAt = -10;
    v15.DeadAt = -10;
    v15.GainAt = -10;
    v15.SpendAt = -10;
    v15.SwapAt = -10;
    v15.GlintAt = 2;
    v15.BlinkAt = 4;
    v15.WakeAt = -10;
    v15.MoteClock = 0;
    v15.Shown = 0;
    v15.SpikeHeat = { 0, 0, 0, 0, 0, 0, 0, 0 };
    v15.Shards = {};
    v15.ArcIn = {};
    v15.Motes = {};
    v15.Caps = {
        Forge = 5,
        Prism = 3,
        Hunt = 3
    };
    v15.Effects = {};
    v15.OwedShown = 0;
    v15.OwedStage = 0;
    v15.OwedStagePrev = 0;
    v15.OwedStageAt = -10;
    v15.OwedCastAt = -10;
    v15.OwedLockAt = -10;
    v15.OwedFlake = 0;
    v15.OwedChipAlpha = 0;
    v15.OwedChipAt = -10;
    v15.QuiverUI = require(script.QuiverUI).new(v15);

    return v15;
end;

function u1.Bind(u16, p17) -- Line: 93
    -- upvalues: u5 (copy), RunService (copy)
    local v18;

    if p17 then
        v18 = p17:FindFirstChild("Vitals");
    else
        v18 = p17;
    end;

    local v19;

    if v18 then
        v19 = v18:FindFirstChild("Heart");
    else
        v19 = v18;
    end;

    if not v19 then
        return;
    end;

    u16.Deck = p17;
    u16.Heart = v19;
    u16.Gems = {};

    for _, v in u5 do
        local v20 = p17:FindFirstChild(v[1]);

        if v20 then
            v20 = v20:FindFirstChild(v[2]);
        end;

        if v20 and v20:IsA("ImageLabel") then
            table.insert(u16.Gems, {
                Distance = 0,
                Gem = v20
            });
        end;
    end;

    if #u16.Motes == 0 then
        local Mote = v19.Motes:FindFirstChild("Mote");

        if Mote then
            for i = 1, 28 do
                local v21 = i == 1 and Mote and Mote or Mote:Clone();
                v21.Name = "Mote" .. i;
                v21.Visible = false;
                v21.Parent = v19.Motes;
                table.insert(u16.Motes, {
                    Life = 0,
                    Age = 1,
                    Ui = v21
                });
                local _ = i;
            end;
        end;
    end;

    local PrismTap = v19:FindFirstChild("PrismTap");

    if PrismTap and u16.TapButton ~= PrismTap then
        u16.TapButton = PrismTap;
        PrismTap.Activated:Connect(function() -- Line: 122
            -- upvalues: u16 (copy)
            u16.UIHandler:ToggleOvercharge();
        end);
    end;

    local OathTap = v19:FindFirstChild("OathTap");

    if OathTap and u16.OathButton ~= OathTap then
        u16.OathButton = OathTap;
        OathTap.Activated:Connect(function() -- Line: 129
            -- upvalues: u16 (copy)
            u16:TapOath();
        end);
        OathTap.MouseEnter:Connect(function() -- Line: 132
            -- upvalues: u16 (copy)
            u16.OathHover = true;
        end);
        OathTap.MouseLeave:Connect(function() -- Line: 135
            -- upvalues: u16 (copy)
            u16.OathHover = nil;
        end);
    end;

    u16.QuiverUI:Bind(v19, v18);

    if u16.Connection then
        return;
    end;

    u16.Connection = RunService.Heartbeat:Connect(function(p22) -- Line: 141
        -- upvalues: u16 (copy)
        if not (u16.Heart and u16.Heart.Parent) then
            return;
        end;

        u16:Step((math.min(p22, 0.05)));
    end);
end;

function u1.TapOath(u23) -- Line: 147
    -- upvalues: LocalPlayer (copy)
    local UIHandler = u23.UIHandler;
    local Character = LocalPlayer.Character;

    if u23.OathBusy or (not Character or u23:Kind(Character) ~= "Oath") then
        return;
    end;

    local AmbienceHandler = require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);

    if UIHandler:IsMyTurn() and ((Character:GetAttribute("StanceGemWait") or 0) <= 0 and (Character:GetAttribute("Health") or 0) > 0) then
        u23.OathBusy = true;
        task.spawn(function() -- Line: 158
            -- upvalues: UIHandler (copy), u23 (copy), AmbienceHandler (copy)
            local success, result = pcall(function() -- Line: 159
                -- upvalues: UIHandler (ref)
                return UIHandler.PlayerClient.RequestPlayer:InvokeServer("ShiftStance");
            end);
            u23.OathBusy = nil;

            if not (success and result) then
                u23.DeniedAt = u23.Time;
                AmbienceHandler:PlaySound("FailError", true);
            end;
        end);

        return;
    end;

    u23.DeniedAt = u23.Time;
    AmbienceHandler:PlaySound("FailError", true);
end;

function u1.WatchCharacter(u24, u25) -- Line: 170
    -- upvalues: decodeEffects (copy)
    if u24.Char == u25 then
        return;
    end;

    if u24.CharConnection then
        u24.CharConnection:Disconnect();
        u24.CharConnection = nil;
    end;

    u24.Char = u25;
    u24.Effects = u25 and (decodeEffects(u25) or {}) or {};
    u24.Previous = nil;
    u24.OwedCast = nil;

    if u25 then
        u24.CharConnection = u25:GetAttributeChangedSignal("Effects"):Connect(function() -- Line: 181
            -- upvalues: u24 (copy), decodeEffects (ref), u25 (copy)
            u24.Effects = decodeEffects(u25);
        end);
    end;
end;

function u1.Kind(p26, p27) -- Line: 187
    -- upvalues: u4 (copy)
    if not p27 then
        return "Crystal";
    end;

    local Attribute = p27:GetAttribute("Class");
    local v28 = type(Attribute) == "string" and (u4[Attribute] or "Crystal") or "Crystal";

    return v28 == "Quiver" and (p26.QuiverUI and p26.QuiverUI.Art.Ring == "") and "Hunt" or v28;
end;

function u1.ReadHunt(p29) -- Line: 197
    local UIHandler = p29.UIHandler;
    local v30 = nil;
    local v31 = -1;
    local v32 = UIHandler:CanPick() and UIHandler.Selected and UIHandler.Selected.Selection ~= nil;
    local v33;

    if v32 then
        v33 = UIHandler.HoveredFoe or nil;
    else
        v33 = nil;
    end;

    for i, v in UIHandler.CombatCards or {} do
        if v.Parent and (v.Parent.Name == "Foes" and (i.Parent and (i:GetAttribute("Health") or 1) > 0)) then
            local v34 = i:GetAttribute("Marks") or 0;

            if i == v33 then
                v30 = i;
                v31 = (1 / 0);
            elseif v31 < v34 then
                v30 = i;
                v31 = v34;
            end;
        end;
    end;

    if not v30 then
        return 0, p29.Caps.Hunt, nil;
    end;

    local v35 = v30:GetAttribute("MarksMax") or p29.Caps.Hunt;
    p29.Caps.Hunt = v35;

    return v30:GetAttribute("Marks") or 0, v35, v30;
end;

function u1.ReadState(p36, p37, p38) -- Line: 222
    local v39 = {
        Res = 0,
        Cap = 0
    };

    if p38 == "Forge" then
        local Momentum = p36.Effects.Momentum;

        if Momentum and Momentum.MaxStacks then
            p36.Caps.Forge = Momentum.MaxStacks;
        end;

        local Attribute = p37:GetAttribute("MomentumCap");

        if type(Attribute) == "number" then
            p36.Caps.Forge = Attribute;
        end;

        v39.Res = p37:GetAttribute("Momentum") or 0;
        v39.Cap = math.clamp(p36.Caps.Forge, 5, 8);
        v39.Limitless = p37:GetAttribute("Limitless") and true or p36.Effects.Limitless ~= nil;
        v39.Winded = p36.Effects.Winded ~= nil;
    elseif p38 == "Prism" then
        local ArcaneCharge = p36.Effects.ArcaneCharge;

        if ArcaneCharge and ArcaneCharge.MaxStacks then
            p36.Caps.Prism = ArcaneCharge.MaxStacks;
        end;

        v39.Res = p37:GetAttribute("ArcaneCharge") or 0;
        v39.Cap = math.clamp(p36.Caps.Prism, 1, 5);
    elseif p38 == "Sun" then
        v39.Aspect = p37:GetAttribute("PriestAspect") == "Wrath" and "Wrath" or "Mercy";
    elseif p38 == "Oath" then
        v39.Aspect = p37:GetAttribute("PaladinStance") == "Zeal" and "Zeal" or "Aegis";
    elseif p38 == "Hunt" then
        local v40, v41, v42 = p36:ReadHunt();
        v39.Res = v40;
        v39.Cap = math.clamp(v41, 2, 8);
        v39.Focus = v42;
    end;

    local Res = v39.Res;
    local math_max_ret = math.max(v39.Cap, 0);
    v39.Res = math.clamp(Res, 0, math_max_ret);

    return v39;
end;

function u1.Detect(p43, p44, p45) -- Line: 258
    -- upvalues: Vector2_new_ret (copy)
    local Previous = p43.Previous;
    p43.Previous = {
        Kind = p44,
        Res = p45.Res,
        Cap = p45.Cap,
        Aspect = p45.Aspect,
        Focus = p45.Focus,
        Limitless = p45.Limitless
    };

    if not Previous or Previous.Kind ~= p44 then
        p43.Shown = p45.Res;
        p43.Shards = {};

        for i = 1, p44 == "Prism" and (p45.Res or 0) or 0 do
            table.insert(p43.Shards, {
                Born = -10,
                Phase = 0
            });
            local _ = i;
        end;

        p43:Rephase();

        return;
    end;

    local Time = p43.Time;

    if p44 == "Sun" or p44 == "Oath" then
        if Previous.Aspect ~= p45.Aspect then
            p43.SwapAt = Time;
        end;

        return;
    end;

    if p44 == "Hunt" and Previous.Focus ~= p45.Focus then
        for i = 1, p45.Res do
            p43.ArcIn[i] = Time + (i - 1) * 0.05;
            local _ = i;
        end;

        return;
    end;

    if p45.Res <= Previous.Res then
        if p45.Res < Previous.Res then
            p43.SpendAt = Time;
            p43.Spent = Previous.Res;

            if p44 == "Prism" then
                p43.Leaving = p43.Shards;
                p43.Shards = {};

                for i = 1, p45.Res do
                    table.insert(p43.Shards, {
                        Born = -10,
                        Phase = 0
                    });
                    local _ = i;
                end;

                p43:Rephase();

                return;
            end;

            if p44 == "Forge" then
                for i = 1, Previous.Res do
                    p43:Burst(p43:SpikeTip(i, p45.Cap), 5, Color3.fromRGB(255, 190, 110), 40);
                    local _ = i;
                end;

                p43:Burst(Vector2_new_ret, 12, Color3.fromRGB(255, 230, 170), 46);

                return;
            end;
        elseif p44 == "Forge" and (p45.Limitless and not Previous.Limitless) then
            p43.GainAt = Time;
        end;

        return;
    end;

    p43.GainAt = Time;

    for i = Previous.Res + 1, p45.Res do
        local v46;

        if p44 == "Prism" then
            table.insert(p43.Shards, {
                Phase = 0,
                Born = Time
            });
            v46 = i;
        elseif p44 == "Hunt" then
            p43.ArcIn[i] = Time;
            v46 = i;
        elseif p44 == "Forge" then
            p43:Burst(p43:SpikeTip(i, p45.Cap), 6, Color3.fromRGB(255, 170, 80), 26);
            v46 = i;
        else
            v46 = i;
        end;
    end;

    p43:Rephase();
end;

function u1.Rephase(p47) -- Line: 316
    local v48 = #p47.Shards;

    for i, v in p47.Shards do
        v.Phase = (i - 1) / math.max(v48, 1);
    end;
end;

function u1.SpikeArt(p49, p50) -- Line: 323
    p49.SpikeArts = p49.SpikeArts or {};
    local v51 = p49.SpikeArts[p50];

    if v51 then
        return v51;
    end;

    local v52 = {
        Ids = {},
        Turns = {}
    };
    local Attribute = p49.Heart:GetAttribute("Spikes" .. p50);

    if type(Attribute) == "string" and Attribute ~= "" then
        v52.Ids = string.split(Attribute, ",");
    else
        local string_split_ret = string.split(p49.Heart:GetAttribute("Spikes7") or "", ",");

        for i = 1, p50 do
            local v53 = (i - 1) * 150 / math.max(p50 - 1, 1);
            local v54 = math.round(v53 / 25) + 1;
            local math_clamp_ret = math.clamp(v54, 1, 7);
            v52.Ids[i] = string_split_ret[math_clamp_ret];
            v52.Turns[i] = v53 - (math_clamp_ret - 1) * 25;
            local _ = i;
        end;
    end;

    p49.SpikeArts[p50] = v52;

    return v52;
end;

function u1.SpikeTip(p55, p56, p57) -- Line: 344
    -- upvalues: Vector2_new_ret (copy)
    local math_rad_ret = math.rad(p57 > 5 and 150 or 132);
    local v58 = -1.5707963267948966 - math_rad_ret / 2 + (p56 - 1) * math_rad_ret / math.max(p57 - 1, 1);

    return Vector2_new_ret + Vector2.new(math.cos(v58), (math.sin(v58))) * 27;
end;

function u1.Emit(p59, p60, p61, p62, p63, p64) -- Line: 350
    for _, v in p59.Motes do
        if v.Age >= v.Life then
            v.Position = p60;
            v.Velocity = p61;
            v.Life = p62;
            v.Age = 0;
            v.Color = p63;
            v.Kind = p64;
            v.Ui.BackgroundColor3 = p63;
            v.Ui.Visible = true;

            return;
        end;
    end;
end;

function u1.Burst(p65, p66, p67, p68, p69) -- Line: 366
    for i = 1, p67 do
        local v70 = math.random() * 3.141592653589793 * 2;
        local v71 = p69 * (0.4 + math.random() * 0.6);
        p65:Emit(p66, Vector2.new(math.cos(v70) * v71, math.sin(v70) * v71 - 6), 0.25 + math.random() * 0.3, p68, "Spark");
        local _ = i;
    end;
end;

function u1.Wake(p72) -- Line: 374
    p72.WakeAt = p72.Time;
    local Heart = p72.Heart;

    if not Heart then
        return;
    end;

    local HudScale = p72.Deck:FindFirstChild("HudScale");
    local v73 = HudScale and HudScale.Scale or 1;
    local v74 = Heart.AbsolutePosition + Heart.AbsoluteSize * Vector2.new(0.5, 0.505);

    for _, v in p72.Gems do
        local Gem = v.Gem;
        v.Distance = (Gem.AbsolutePosition + Gem.AbsoluteSize / 2 - v74).Magnitude / v73;
    end;
end;

function u1.GemLevel(p75, p76, p77, p78) -- Line: 387
    if p78 then
        return 0.35;
    end;

    local v79 = p77 and 1 or 0.7;
    local v80 = p75.Time - p75.WakeAt;

    if v80 >= 0 and v80 < 1.6 then
        local v81 = v80 * 640 - p76;
        v79 = v79 + 0.9 * math.exp(-(v81 * v81) / 4900);
    end;

    return v79;
end;

function u1.Step(p82, p83) -- Line: 397
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret (copy)
    p82.Time = p82.Time + p83;
    local Time = p82.Time;
    local UIHandler = p82.UIHandler;
    local Heart = p82.Heart;
    local Character = LocalPlayer.Character;
    p82:WatchCharacter(Character);

    if not (Heart.Visible and Character) then
        return;
    end;

    local v84 = Character:GetAttribute("Health") or 1;
    local v85 = Character:GetAttribute("MaxHealth") or 1;
    local math_max_ret = math.max(v85, 1);
    local v86 = v84 <= 0;
    local v87 = not v86 and v84 / math_max_ret <= 0.25;
    local v88 = not v86 and UIHandler:IsMyTurn();

    if p82.LastHealth and v84 < p82.LastHealth then
        p82.HitAt = Time;
    elseif p82.LastHealth and p82.LastHealth < v84 then
        p82.HealAt = Time;
    end;

    p82.LastHealth = v84;

    if v86 and not p82.WasDead then
        p82.DeadAt = Time;
    end;

    p82.WasDead = v86;

    if v88 and not p82.WasTurn then
        p82.TurnAt = Time;
        p82.GlintAt = Time + 0.05;

        if (Character:GetAttribute("RetributionWeight") or 0) > 0 then
            p82.OwedLockAt = Time;
        end;

        p82:Wake();
    elseif not v88 and p82.WasTurn then
        p82.WaitAt = Time;
    end;

    p82.WasTurn = v88;
    local v89 = p82:Kind(Character);
    local v90 = p82:ReadState(Character, v89);
    p82:Detect(v89, v90);
    p82.Shown = p82.Shown + (v90.Res - p82.Shown) * (1 - math.exp(-p83 * 7));
    local v91 = v89 == "Crystal" and (Character:GetAttribute("RetributionWeight") or 0) or 0;
    local v92 = Time - p82.TurnAt;
    local v93 = v92 < 0 and 0 or (v92 < 0.08 and v92 / 0.08 or math.exp(-(v92 - 0.08) * 2.6));
    local v94 = Time - p82.WaitAt;
    local v95 = (v88 or v94 >= 0.6) and (v86 and 0 or (v88 and 1 or 0.4)) or 1 + -0.6 * math.clamp(v94 / 0.6, 0, 1);

    if v88 and v92 < 0.15 then
        v95 = 0.4 + 0.6 * math.clamp(v92 / 0.15, 0, 1);
    end;

    local v96 = Time % 1.05;
    local v97;

    if v87 then
        local v98 = v96 - 0.06;
        local math_exp_ret = math.exp(-(v98 * v98) / 0.004900000000000001);
        local v99 = v96 - 0.3;
        local v100 = 0.65 * math.exp(-(v99 * v99) / 0.004900000000000001);
        v97 = math.max(math_exp_ret, v100) or 0;
    else
        v97 = 0;
    end;

    local v101 = {
        Now = Time,
        Dt = p83,
        Dead = v86,
        Low = v87,
        Turn = v88,
        Flare = v93,
        Wake = v95,
        Beat = v97,
        State = v90,
        Kind = v89,
        Owed = v91,
        Char = Character
    };

    if p82.GlintAt + 5.5 < Time and not v86 then
        p82.GlintAt = Time + math.random() * 1.5;
    end;

    if p82.BlinkAt + 6 < Time then
        p82.BlinkAt = Time + math.random() * 3;
    end;

    local v102 = v89 == "Crystal" and true or v89 == "Prism";
    Heart.Crystal.Visible = v102;

    for _, child in Heart.Back:GetChildren() do
        if child:IsA("GuiObject") then
            child.Visible = child:GetAttribute("Kind") == v89;
        end;
    end;

    for _, child in Heart.Front:GetChildren() do
        if child:IsA("GuiObject") then
            child.Visible = child:GetAttribute("Kind") == v89;
        end;
    end;

    local v103 = Color3_fromRGB_ret;
    local v104, v105;

    if v102 then
        v103, v104, v105 = p82:StepCrystal(v101);
    else
        v105 = 60;
        v104 = 0;
    end;

    if v89 == "Forge" then
        v103, v104, v105 = p82:StepForge(v101);
    elseif v89 == "Prism" then
        p82:StepPrism(v101);
    elseif v89 == "Sun" then
        v103, v104, v105 = p82:StepSun(v101);
    elseif v89 == "Oath" then
        v103, v104, v105 = p82:StepOath(v101);
    elseif v89 == "Hunt" then
        v103, v104, v105 = p82:StepHunt(v101);
    elseif v89 == "Quiver" then
        v103, v104, v105 = p82.QuiverUI:Step(v101);
    end;

    if v89 ~= "Quiver" then
        local QuiverTap = Heart:FindFirstChild("QuiverTap");

        if QuiverTap then
            QuiverTap.Visible = false;
        end;

        local v106 = p82.Deck and p82.Deck.Vitals:FindFirstChild("QuiverPanel");

        if v106 then
            v106.Visible = false;
        end;

        p82.QuiverUI.Open = false;
    end;

    for i = 1, 5 do
        local v107 = Heart:FindFirstChild("Shard" .. i);
        local v108;

        if v107 and v89 ~= "Prism" then
            v107.Visible = false;
            v108 = i;
        else
            v108 = i;
        end;
    end;

    local PrismTap = Heart:FindFirstChild("PrismTap");

    if PrismTap then
        PrismTap.Visible = false;
    end;

    local OathTap = Heart:FindFirstChild("OathTap");

    if OathTap then
        local v109;

        if v89 == "Oath" then
            v109 = not v86;
        else
            v109 = false;
        end;

        OathTap.Visible = v109;
    end;

    if v89 == "Prism" and (not v86 and UIHandler.OverchargeArmed) then
        local v110 = math.sin(Time * 6) * 0.5 + 0.5;
        v103 = Color3.fromRGB(150, 128, 255);
        v104 = math.max(v104, v110 * 0.35 + 0.55);
        v105 = math.max(v105, v110 * 8 + 78);
    elseif v89 ~= "Prism" and UIHandler.OverchargeArmed then
        UIHandler.OverchargeArmed = nil;
    end;

    Heart.Halo.ImageColor3 = v103;
    Heart.Halo.ImageTransparency = 1 - math.clamp(v104, 0, 1);
    Heart.Halo.Size = UDim2.fromOffset(v105, v105);
    p82:StepRing(v101);
    p82:StepMotes(v101);
    p82:StepGems(v101);
end;

function u1.CrystalColor(p111, p112, p113) -- Line: 537
    -- upvalues: lerpColor (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy)
    if p112.Dead then
        return lerpColor(Color3_fromRGB_ret5, p113, 1 - (p111.Time - p111.DeadAt) / 0.6);
    end;

    if p112.Low then
        return p113:Lerp(Color3_fromRGB_ret3, 0.78);
    end;

    return p113;
end;

function u1.StepCrystal(p114, p115) -- Line: 547
    -- upvalues: Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy)
    local Crystal = p114.Heart.Crystal;
    local Now = p115.Now;
    local v116 = p114:CrystalColor(p115, (p115.Kind == "Prism" and Color3_fromRGB_ret8 or Color3_fromRGB_ret):Lerp(Color3_fromRGB_ret11, 0.5 * p114:StepOwed(p115)));
    local v117 = Color3_fromRGB_ret2:Lerp(v116, 0.42 + 0.58 * p115.Wake);

    if p115.Flare > 0 then
        v117 = v117:Lerp(Color3_new_ret, 0.55 * p115.Flare);
    end;

    if p115.Beat > 0 then
        v117 = v117:Lerp(Color3.fromRGB(255, 150, 160), 0.35 * p115.Beat);
    end;

    local v118 = Now - p114.HitAt;

    if v118 >= 0 and v118 < 0.3 then
        v117 = v117:Lerp(Color3.fromRGB(255, 90, 90), 0.7 * (1 - v118 / 0.3));
    end;

    local v119 = Now - p114.HealAt;

    if v119 >= 0 and v119 < 0.5 then
        v117 = v117:Lerp(Color3.fromRGB(170, 255, 190), 0.6 * (1 - v119 / 0.5));
    end;

    local Vector2_zero = Vector2.zero;
    local v120 = (v118 < 0 or v118 >= 0.25) and 0 or 1.5 * (1 - v118 / 0.25);
    local v121 = Now - p114.DeadAt;

    if v121 >= 0 and v121 < 0.35 then
        v120 = math.max(v120, 2 * (1 - v121 / 0.35));
    end;

    if v120 > 0 then
        local Vector2_new = Vector2.new;
        local v122 = (math.random() * 2 - 1) * v120;
        local math_round_ret = math.round(v122);
        local v123 = (math.random() * 2 - 1) * v120;
        Vector2_zero = Vector2_new(math_round_ret, (math.round(v123)));
    end;

    Crystal.Position = UDim2.fromOffset(Vector2_zero.X, Vector2_zero.Y);
    Crystal.Body.ImageColor3 = v117;

    if p115.Dead then
        Crystal.Band.ImageTransparency = 1;
        Crystal.Twinkle.ImageTransparency = 1;
        Crystal.Crack.ImageTransparency = 1 - math.clamp(v121 / 0.25, 0, 1);
    else
        Crystal.Crack.ImageTransparency = 1;
        local v124 = p115.Turn and 2.2 or 3.6;
        Crystal.Band.UIGradient.Offset = Vector2.new(0, 0.75 - Now % v124 / v124 * 1.5);
        Crystal.Band.ImageTransparency = 1 - (0.1 + 0.18 * p115.Wake) * 0.9;
        local v125 = Now - p114.GlintAt;
        local Flare = p115.Flare;
        local v126;

        if v125 >= 0.15 and v125 < 0.6 then
            local v127 = v125 - 0.35;
            v126 = math.exp(-(v127 * v127) / 0.0144) or 0;
        else
            v126 = 0;
        end;

        local math_max_ret = math.max(Flare, v126);
        Crystal.Twinkle.ImageTransparency = 1 - math.clamp(math_max_ret, 0, 1);
    end;

    Crystal.Flash.ImageTransparency = 1;

    if not p115.Dead and p115.Flare > 0.2 then
        Crystal.Flash.ImageTransparency = 1 - 0.35 * p115.Flare;
    end;

    local v128 = math.sin(Now * (p115.Turn and 2.4 or 1.4)) * 0.5 + 0.5;
    local v129 = p115.Dead and 0 or 0.26 * p115.Wake + v128 * 0.07 * p115.Wake + 0.6 * p115.Flare + 0.42 * p115.Beat;

    if p115.Low then
        v116 = v116:Lerp(Color3.fromRGB(255, 60, 80), 0.5) or v116;
    end;

    return v116, v129, math.round(48 + p115.Flare * 36 + p115.Beat * 12);
end;

function u1.OwedSlot(p130) -- Line: 602
    local v131 = p130.Deck and p130.Deck:FindFirstChild("SkillsCard");

    if v131 then
        v131 = v131:FindFirstChild("Skills");
    end;

    if v131 then
        v131 = v131:FindFirstChild("Retribution");
    end;

    return v131;
end;

function u1.OwedSpend(p132, p133) -- Line: 608
    -- upvalues: Vector2_new_ret2 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret9 (copy)
    local Heart = p132.Heart;
    local v134 = p132:OwedSlot();
    local HudScale = p132.Deck:FindFirstChild("HudScale");
    local v135 = HudScale and HudScale.Scale or 1;
    local Vector2_new_ret3 = Vector2.new(32.5, 150);

    if v134 then
        Vector2_new_ret3 = (v134.AbsolutePosition + v134.AbsoluteSize / 2 - Heart.AbsolutePosition) / v135;
    end;

    for i = 1, math.round(18 * p133) + 8 do
        local v136 = Vector2_new_ret2 + Vector2.new((math.random() - 0.5) * 8, (math.random() - 0.5) * 16);
        local v137 = math.atan2(Vector2_new_ret3.Y - v136.Y, Vector2_new_ret3.X - v136.X) + (math.random() - 0.5) * 0.7;
        local v138 = 150 + math.random() * 90;
        p132:Emit(v136, Vector2.new(math.cos(v137) * v138 * 0.45, math.sin(v137) * v138 * 0.6 - 30), 0.35 + math.random() * 0.25, i % 3 == 0 and Color3_fromRGB_ret10 or Color3_fromRGB_ret9, "Spark");
        local _ = i;
    end;
end;

function u1.StepOwed(p139, p140) -- Line: 627
    -- upvalues: u2 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy), u3 (copy), Vector2_new_ret2 (copy)
    local Char = p140.Char;
    local Crystal = p139.Heart.Crystal;
    local OwedGlow = p139.Heart.Back:FindFirstChild("OwedGlow");
    local Now = p140.Now;
    local Dt = p140.Dt;
    local v141 = p140.Dead and 0 or p140.Owed;
    local v142 = Char:GetAttribute("RetributionCast") or 0;

    if v142 ~= p139.OwedCast then
        if p139.OwedCast ~= nil and p139.OwedShown > 0.004 then
            p139.OwedCastAt = Now;
            p139:OwedSpend(p139.OwedShown);
        end;

        p139.OwedCast = v142;
    end;

    p139.OwedShown = p139.OwedShown + (v141 - p139.OwedShown) * (1 - math.exp(-Dt * (Now - p139.OwedCastAt < 0.35 and 16 or (p139.OwedShown < v141 and 5 or 2.4))));

    if math.abs(v141 - p139.OwedShown) < 0.0015 then
        p139.OwedShown = v141;
    end;

    local OwedShown = p139.OwedShown;
    local v143 = p140.Turn and 1 or 0.72;
    local math_clamp_ret = math.clamp((OwedShown - 0.94) / 0.06, 0, 1);
    local v144 = math.sin(Now * (2.2 + math_clamp_ret * 3.5)) * 0.5 + 0.5;
    local v145 = Now - p139.OwedLockAt;
    local v146 = (v145 < 0 or v145 >= 0.7) and 0 or (v145 < 0.06 and v145 / 0.06 or math.exp(-(v145 - 0.06) * 5));
    local v147;

    if OwedShown > 0.004 then
        local math_ceil_ret = math.ceil(OwedShown * 8 - 0.0001);
        v147 = math.clamp(math_ceil_ret, 1, 8) or 0;
    else
        v147 = 0;
    end;

    if v147 ~= p139.OwedStage then
        p139.OwedStagePrev = p139.OwedStage;
        p139.OwedStage = v147;
        p139.OwedStageAt = Now;
        Crystal.OwedCrackPrev.Image = p139.OwedStagePrev > 0 and ("rbxassetid://" .. u2[p139.OwedStagePrev] or "") or "";
        Crystal.OwedCrack.Image = v147 > 0 and ("rbxassetid://" .. u2[v147] or "") or "";
    end;

    local math_clamp_ret2 = math.clamp((Now - p139.OwedStageAt) / 0.22, 0, 1);
    local v148 = v147 > 0 and (math.clamp((v144 * 0.3 + 0.62 + v146 * 0.3) * v143 + 0.15 * math_clamp_ret, 0, 1) or 0) or 0;
    local v149 = Color3_fromRGB_ret9:Lerp(Color3_fromRGB_ret10, (math.clamp(v144 * 0.35 + 0.35 + v146, 0, 1)));
    Crystal.OwedCrack.ImageColor3 = v149;
    Crystal.OwedCrack.ImageTransparency = 1 - v148 * math_clamp_ret2;
    Crystal.OwedCrackPrev.ImageColor3 = v149;
    Crystal.OwedCrackPrev.ImageTransparency = 1 - v148 * (1 - math_clamp_ret2);
    Crystal.OwedWash.ImageTransparency = OwedShown > 0.004 and (1 - math.clamp((0.06 + 0.2 * OwedShown + 0.12 * math_clamp_ret * v144 + v146 * 0.35) * v143, 0, 1) or 1) or 1;
    Crystal.OwedRim.ImageTransparency = 1 - math.clamp(math_clamp_ret * 0.7 * v143, 0, 1);
    Crystal.OwedRim.UIGradient.Offset = Vector2.new(0, 1 - Now * 0.55 % 1 * 2);

    if OwedGlow then
        OwedGlow.ImageTransparency = OwedShown > 0.004 and (1 - math.clamp((0.12 + 0.22 * OwedShown + v146 * 0.4) * v143, 0, 1) or 1) or 1;
        local math_round_ret = math.round(16 + 32 * OwedShown + v146 * 10);
        OwedGlow.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
    end;

    if math_clamp_ret > 0 and not p140.Dead then
        p139.OwedFlake = p139.OwedFlake + Dt;

        while p139.OwedFlake > 0.22 do
            p139.OwedFlake = p139.OwedFlake - 0.22;
            local math_random_ret = math.random(1, 4);
            local v150 = u3[math_random_ret]:Lerp(u3[math_random_ret % 4 + 1], math.random());
            p139:Emit(v150, (v150 - Vector2_new_ret2) * (1.2 + math.random()) + Vector2.new(0, -4 - math.random() * 10), 0.4 + math.random() * 0.3, Color3_fromRGB_ret10, "Mote");
        end;
    end;

    p139:StepOwedChip(p140, Char, v146);

    return OwedShown;
end;

function u1.StepOwedChip(p151, p152, p153, p154) -- Line: 692
    -- upvalues: Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret4 (copy), Color3_new_ret (copy)
    local v155 = p151:OwedSlot();

    if v155 then
        v155 = v155:FindFirstChild("Owed");
    end;

    if not v155 then
        return;
    end;

    local v156;

    if (p153:GetAttribute("RetributionOwed") or 0) > 0 then
        v156 = not p152.Dead;
    else
        v156 = false;
    end;

    p151.OwedChipAlpha = p151.OwedChipAlpha + ((v156 and 1 or 0) - p151.OwedChipAlpha) * (1 - math.exp(-p152.Dt * 11));

    if p151.OwedChipAlpha < 0.02 then
        v155.Visible = false;

        return;
    end;

    v155.Visible = true;

    if v156 then
        local v157 = p153:GetAttribute("RetributionBonus") or 0;
        local v158 = "+" .. tostring(v157);

        if v155.Value.Text ~= v158 then
            v155.Value.Text = v158;
            p151.OwedChipAt = p152.Now;
        end;
    end;

    local v159 = p152.Now - p151.OwedChipAt;
    v155.Pop.Scale = v159 >= 0 and (v159 < 0.25 and 1 + 0.25 * (1 - (1 - (1 - math.clamp(v159 / 0.25, 0, 1)) ^ 3))) or 1;
    v155.ImageColor3 = (p153:GetAttribute("RetributionWeight") or 0) >= 0.999 and Color3_fromRGB_ret9:Lerp(Color3_fromRGB_ret10, math.sin(p152.Now * 5) * 0.5 + 0.5) or Color3_fromRGB_ret4;
    local v160 = p151.OwedChipAlpha * (p152.Turn and 1 or 0.78);
    v155.ImageTransparency = 1 - v160;
    v155.Value.TextTransparency = 1 - v160;
    v155.Value.TextColor3 = Color3_fromRGB_ret10:Lerp(Color3_new_ret, (math.clamp(p154, 0, 1)));
end;

function u1.ForgeHeat(p161, p162) -- Line: 721
    if p162 < 0 then
        return Color3.fromRGB(118, 116, 114):Lerp(Color3.fromRGB(86, 88, 94), -p162 / 0.4);
    end;

    if p162 < 0.6 then
        return Color3.fromRGB(126, 120, 112):Lerp(Color3.fromRGB(255, 112, 44), p162 / 0.6);
    end;

    if p162 < 1 then
        return Color3.fromRGB(255, 112, 44):Lerp(Color3.fromRGB(255, 196, 120), (p162 - 0.6) / 0.4);
    end;

    return Color3.fromRGB(255, 196, 120):Lerp(Color3.fromRGB(255, 250, 236), (math.clamp((p162 - 1) / 0.4, 0, 1)));
end;

function u1.StepForge(p163, p164) -- Line: 732
    -- upvalues: Color3_new_ret (copy)
    local Heart = p163.Heart;
    local State = p164.State;
    local Now = p164.Now;
    local Dt = p164.Dt;
    local Cap = State.Cap;

    for i = 1, 8 do
        local v165 = 0;
        local v166;

        if State.Winded then
            v166 = -0.4;
        elseif State.Limitless then
            v166 = i <= State.Res and 1.25 or 0.15;
        else
            v166 = i <= State.Res and 1 or v165;
        end;

        local SpikeHeat = p163.SpikeHeat;
        SpikeHeat[i] = SpikeHeat[i] + (v166 - p163.SpikeHeat[i]) * (1 - math.exp(-Dt * (p163.SpikeHeat[i] < v166 and 14 or 3.2)));
        local _ = i;
    end;

    local v167 = Now - p163.SpendAt;

    if v167 >= 0 and v167 < 0.06 then
        for i = 1, 8 do
            p163.SpikeHeat[i] = math.max(p163.SpikeHeat[i], 1.4);
            local _ = i;
        end;
    end;

    local v168 = State.Winded and 0 or (State.Limitless and 1.3 or p163.Shown / math.max(Cap, 1));
    local v169 = math.sin(Now * 13) * 0.15 * math.sin(Now * 7.3) + 0.85;
    local v170 = v167 >= 0 and v167 < 0.5 and (1 - v167 / 0.5 or 0) or 0;
    local v171 = State.Limitless and Color3.fromRGB(255, 236, 200) or Color3.fromRGB(255, 90, 30):Lerp(Color3.fromRGB(255, 190, 110), (math.clamp(v168, 0, 1)));
    local v172 = (p164.Dead or State.Winded) and 0.05 or math.min(v168, 1.2) * 0.75 * v169 + 0.12 + v170 + p164.Flare * 0.4;
    local ForgeGlow = Heart.Back.ForgeGlow;
    ForgeGlow.ImageColor3 = v171:Lerp(Color3_new_ret, 0.5 * math.clamp(v168 - 0.6, 0, 1) + v170 * 0.6);
    ForgeGlow.ImageTransparency = 1 - math.clamp(v172, 0, 1);
    local Vector2_zero = Vector2.zero;

    if v167 >= 0 and v167 < 0.3 then
        local v173 = 2.2 * (1 - v167 / 0.3);
        local Vector2_new = Vector2.new;
        local v174 = (math.random() * 2 - 1) * v173;
        local math_round_ret = math.round(v174);
        local v175 = (math.random() * 2 - 1) * v173;
        Vector2_zero = Vector2_new(math_round_ret, (math.round(v175)));
    end;

    local Front = Heart.Front;
    local ForgePlate = Front.ForgePlate;
    ForgePlate.Position = UDim2.new(0.5, Vector2_zero.X, 0.5, Vector2_zero.Y);
    local v176 = p164.Dead and Color3.fromRGB(96, 94, 98) or Color3.fromRGB(150, 146, 140):Lerp(Color3.fromRGB(170, 150, 132), math.clamp(v168, 0, 1) * 0.4);

    if State.Winded then
        v176 = Color3.fromRGB(128, 130, 138);
    end;

    if p164.Flare > 0 then
        v176 = v176:Lerp(Color3.fromRGB(230, 214, 190), p164.Flare * 0.45);
    end;

    ForgePlate.ImageColor3 = v176;
    local ForgeSpikes = Front.ForgeSpikes;
    ForgeSpikes.Position = UDim2.fromOffset(Vector2_zero.X, Vector2_zero.Y);
    local v177 = p163:SpikeArt(Cap);
    local v178 = Now - p163.GainAt;

    for i = 1, 8 do
        local v179 = ForgeSpikes:FindFirstChild("Spike" .. i);
        local v180;

        if v179 then
            v179.Visible = i <= Cap;

            if i <= Cap then
                local v181 = v177.Ids[i];

                if v181 and v179.Image ~= "rbxassetid://" .. v181 then
                    v179.Image = "rbxassetid://" .. v181;
                end;

                v179.Rotation = v177.Turns[i] or 0;
                local v182 = p164.Dead and 0 or p163.SpikeHeat[i];

                if State.Limitless and not p164.Dead then
                    v182 = v182 + math.sin(Now * 9 + i) * 0.12;
                end;

                local v183 = p163:ForgeHeat(v182);

                if i == State.Res and (v178 >= 0 and v178 < 0.25) then
                    v183 = v183:Lerp(Color3_new_ret, 1 - v178 / 0.25);
                end;

                v179.ImageColor3 = v183;
                v180 = i;
            else
                v180 = i;
            end;
        else
            v180 = i;
        end;
    end;

    if p164.Dead or not State.Winded then
        if not (p164.Dead or State.Res <= 0 and not State.Limitless) then
            local v184 = State.Limitless and 0.12 or 0.9 / (0.6 + State.Res * 0.5);
            p163.MoteClock = p163.MoteClock + Dt;

            while v184 < p163.MoteClock do
                p163.MoteClock = p163.MoteClock - v184;
                local v185 = State.Limitless and Color3.fromRGB(255, 236, 200) or Color3.fromRGB(255, 150, 60);
                p163:Emit(Vector2.new(32.5 + (math.random() - 0.5) * 14, 46 + (math.random() - 0.5) * 8), Vector2.new((math.random() - 0.5) * 8, -12 - math.random() * 10), 0.6 + math.random() * 0.4, v185, "Ember");
            end;
        end;
    else
        p163.MoteClock = p163.MoteClock + Dt;

        while p163.MoteClock > 0.5 do
            p163.MoteClock = p163.MoteClock - 0.5;
            p163:Emit(Vector2.new(32.5 + (math.random() - 0.5) * 12, 40), Vector2.new((math.random() - 0.5) * 6, -10), 1.4, Color3.fromRGB(190, 190, 196), "Steam");
        end;
    end;

    return v171, (p164.Dead or State.Winded) and 0 or math.min(v168, 1.2) * 0.22 + 0.08 + v170 * 0.6 + p164.Flare * 0.3, math.round(44 + v168 * 16 + v170 * 30);
end;

function u1.StepPrism(p186, p187) -- Line: 824
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_new_ret (copy)
    local Heart = p186.Heart;
    local Now = p187.Now;
    local Back = Heart.Back;
    Back.PrismRing.ImageColor3 = p187.Dead and Color3.fromRGB(100, 98, 104) or Color3_fromRGB_ret4;
    local v188 = #p186.Shards;
    local v189 = Now - p186.SpendAt;
    local v190 = Now * (v188 * 0.18 + 0.35) % 1;

    for i = 1, 8 do
        local v191 = Back.PrismRunes:FindFirstChild("Rune" .. i);
        local v192;

        if v191 then
            local v193 = p187.Dead and 0 or 0.18 + (v188 * 0.15 + 0.25) * (1 - ((i - 1) / 8 - v190) % 1) ^ 3 + p187.Flare * 0.6;

            if v189 >= 0 and (v189 < 0.5 and p186.Leaving) then
                v193 = v193 + (1 - v189 / 0.5);
            end;

            if p186.UIHandler.OverchargeArmed and not p187.Dead then
                local v194 = math.sin(Now * 8 + i) * 0.25 + 0.75;
                v193 = math.max(v193, v194);
            end;

            v191.BackgroundColor3 = Color3.fromRGB(40, 30, 70):Lerp(Color3.fromRGB(190, 170, 255), (math.clamp(v193, 0, 1)));
            v192 = i;
        else
            v192 = i;
        end;
    end;

    local v195 = v188 * 0.25 + 1.2;
    local v196 = p187.Dead and Color3.fromRGB(80, 80, 90) or Color3.fromRGB(216, 206, 255);
    local v197 = {};

    for _, v in p186.Shards do
        local v198 = Now * v195 + v.Phase * 3.141592653589793 * 2;
        local v199 = Now - v.Born;
        local v200 = 1 - (1 - math.clamp(v199 / 0.35, 0, 1)) ^ 3;
        local v201 = {
            X = 32.5 + math.cos(v198) * 27 * v200,
            Y = 52.5 + math.sin(v198) * 8 * v200 - 6 * (1 - v200),
            Front = math.sin(v198) > 0,
            Age = v199
        };
        table.insert(v197, v201);
    end;

    if p186.Leaving and (v189 >= 0 and v189 < 0.45) then
        local v202 = 1 - (1 - math.clamp(v189 / 0.45, 0, 1)) ^ 3;

        for _, v in p186.Leaving do
            local v203 = p186.SpendAt * v195 + v.Phase * 3.141592653589793 * 2 + v202 * 5;
            local v204 = {
                Front = true,
                Age = 1,
                X = 32.5 + math.cos(v203) * 27 * (1 - v202),
                Y = 52.5 + math.sin(v203) * 8 * (1 - v202)
            };
            table.insert(v197, v204);
        end;
    elseif p186.Leaving and v189 >= 0.45 then
        p186.Leaving = nil;
    end;

    for i = 1, 5 do
        local v205 = Heart:FindFirstChild("Shard" .. i);
        local v206;

        if v205 then
            local v207 = v197[i];
            v205.Visible = v207 ~= nil;

            if v207 then
                local v208 = v207.Front and v196 and v196 or v196:Lerp(Color3.fromRGB(40, 36, 60), 0.45);

                if v207.Age < 0.2 then
                    v208 = v208:Lerp(Color3_new_ret, 1 - v207.Age / 0.2);
                end;

                v205.ImageColor3 = v208;
                v205.Position = UDim2.fromOffset(math.round(v207.X - 4.5), (math.round(v207.Y - 6.5)));
                v205.ZIndex = v207.Front and 6 or 2;
                v206 = i;
            else
                v206 = i;
            end;
        else
            v206 = i;
        end;
    end;
end;

function u1.StepSun(p209, p210) -- Line: 882
    -- upvalues: Color3_new_ret (copy)
    local Heart = p209.Heart;
    local Now = p210.Now;
    local State = p210.State;
    local v211 = Now - p209.SwapAt;
    local Aspect = State.Aspect;
    local v212;

    if v211 >= 0 and v211 < 0.3 then
        local math_cos_ret = math.cos(v211 / 0.3 * 3.141592653589793);
        v212 = math.abs(math_cos_ret);

        if v211 < 0.15 then
            Aspect = State.Aspect == "Wrath" and "Mercy" or "Wrath";
        end;
    else
        v212 = 1;
    end;

    local v213 = Aspect == "Wrath";
    local v214 = v213 and Color3.fromRGB(255, 198, 92) or Color3.fromRGB(226, 236, 255);
    local v215 = v213 and Color3.fromRGB(255, 150, 60) or Color3.fromRGB(190, 214, 255);
    local v216 = v213 and Color3.fromRGB(240, 204, 134) or Color3.fromRGB(232, 222, 196);

    if p210.Dead then
        v214 = Color3.fromRGB(90, 88, 92);
        v215 = Color3.fromRGB(70, 70, 76);
        v216 = Color3.fromRGB(110, 108, 112);
    end;

    local v217 = math.sin(Now * (v213 and 3.4 or 1.5)) * 0.5 + 0.5;
    local v218 = v211 >= 0 and (v211 < 0.6 and 1 - v211 / 0.6) or 0;
    local Back = Heart.Back;
    local Front = Heart.Front;
    local math_round_ret = math.round(v212 * 65);
    local math_max_ret = math.max(1, math_round_ret);
    local SunRaysA = Back.SunRaysA;
    local SunRaysB = Back.SunRaysB;
    SunRaysA.Image = Heart:GetAttribute(v213 and "RaysWrathA" or "RaysA") or SunRaysA.Image;
    SunRaysB.Image = Heart:GetAttribute(v213 and "RaysWrathB" or "RaysB") or SunRaysB.Image;
    local v219 = p210.Dead and 0.5 or 1;
    SunRaysB.ImageColor3 = v214:Lerp(Color3_new_ret, v218 * 0.5);
    SunRaysA.ImageColor3 = v214:Lerp(Color3_new_ret, v218 * 0.5 + p210.Flare * 0.3);
    SunRaysB.ImageTransparency = 1 - v219 * ((1 - v217) * 0.65 + 0.35);
    SunRaysA.ImageTransparency = 1 - v219 * (v217 * 0.55 + 0.45);
    local SunDisc = Front.SunDisc;

    if p210.Flare > 0 then
        v216 = v216:Lerp(Color3_new_ret, p210.Flare * 0.4) or v216;
    end;

    SunDisc.ImageColor3 = v216;
    Front.SunGem.ImageColor3 = v215:Lerp(Color3_new_ret, v217 * 0.25 + v218 * 0.6 + p210.Flare * 0.4);
    Front.SunGlow.ImageColor3 = v215;
    Front.SunGlow.ImageTransparency = p210.Dead and 1 or 1 - math.clamp(v217 * 0.2 + 0.35 + v218 * 0.5, 0, 1);

    for _, v in {
        SunRaysA,
        SunRaysB,
        Front.SunDisc,
        Front.SunGem
    } do
        v.Size = UDim2.fromOffset(math_max_ret, 96);
    end;

    if not p210.Dead then
        p209.MoteClock = p209.MoteClock + p210.Dt;
        local v220 = v213 and 0.2 or 1.1;

        while v220 < p209.MoteClock do
            p209.MoteClock = p209.MoteClock - v220;

            if v213 then
                p209:Emit(Vector2.new(32.5 + (math.random() - 0.5) * 20, 48 + (math.random() - 0.3) * 10), Vector2.new((math.random() - 0.5) * 10, -12 - math.random() * 8), 0.7 + math.random() * 0.4, Color3.fromRGB(255, 160, 70), "Ember");
            else
                p209:Emit(Vector2.new(32.5 + (math.random() - 0.5) * 28, 48 + (math.random() - 0.4) * 14), Vector2.new((math.random() - 0.5) * 4, -5 - math.random() * 4), 1.2 + math.random() * 0.6, Color3.fromRGB(225, 236, 255), "Mote");
            end;
        end;
    end;

    if v218 > 0 then
        p209.RingBurst = {
            Color = v214,
            Strength = v218
        };
    end;

    return v213 and Color3.fromRGB(255, 170, 70) or Color3.fromRGB(200, 220, 255), p210.Dead and 0 or v217 * 0.08 + 0.2 + p210.Flare * 0.4 + v218 * 0.5, math.round(48 + (v213 and 12 or 0) + p210.Flare * 28 + v218 * 28);
end;

function u1.StepHunt(p221, p222) -- Line: 942
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret6 (copy), Color3_new_ret (copy)
    local Heart = p221.Heart;
    local Now = p222.Now;
    local State = p222.State;
    local Cap = State.Cap;
    local v223;

    if Cap <= State.Res then
        v223 = Cap > 0;
    else
        v223 = false;
    end;

    local Back = Heart.Back;
    local Front = Heart.Front;
    Back.HuntRing.ImageColor3 = p222.Dead and Color3.fromRGB(100, 98, 104) or Color3_fromRGB_ret4:Lerp(Color3.fromRGB(255, 240, 230), p222.Flare * 0.5);
    local math_deg_ret = math.deg(Now * 0.35);
    local Attribute = Heart:GetAttribute("Arc" .. Cap);
    local v224 = Now - p221.SpendAt;
    local v225 = p221.Spent and (v224 >= 0 and (v224 < 0.3 and 1 - (1 - math.clamp(v224 / 0.3, 0, 1)) ^ 3)) or -1;

    for i = 1, 8 do
        local v226 = Back.HuntArcs:FindFirstChild("Arc" .. i);
        local v227;

        if v226 then
            v226.Visible = i <= Cap;

            if i <= Cap then
                if Attribute and v226.Image ~= Attribute then
                    v226.Image = Attribute;
                end;

                local v228 = i <= State.Res;
                local v229 = v223 and (math.sin(Now * 5) * 1.5 + 37 or 40) or 40;
                local v230 = Color3_fromRGB_ret7;
                local v231;

                if v228 then
                    v230 = Color3_fromRGB_ret6;
                    v231 = 0;
                    local v232 = Now - (p221.ArcIn[i] or -10);

                    if v232 >= 0 and v232 < 0.2 then
                        v229 = v229 + 14 * (1 - (1 - (1 - math.clamp(v232 / 0.2, 0, 1)) ^ 3));
                        v230 = v230:Lerp(Color3_new_ret, 1 - v232 / 0.2);
                    elseif v232 < 0 then
                        v230 = Color3_fromRGB_ret7;
                        v231 = 0.5;
                    end;
                else
                    v231 = 0.5;
                end;

                if v225 >= 0 and i <= (p221.Spent or 0) then
                    v229 = 40 + -30 * v225;
                    v230 = Color3_fromRGB_ret6:Lerp(Color3_new_ret, v225);
                    v231 = v225 * 0.5;
                end;

                if p222.Dead then
                    v230 = Color3.fromRGB(60, 58, 62);
                    v231 = 0.4;
                end;

                v226.Size = UDim2.fromOffset(math.round(v229), (math.round(v229)));
                v226.Rotation = math_deg_ret + (i - 1) * 360 / Cap;
                v226.ImageColor3 = v230;
                v226.ImageTransparency = v231;
                v227 = i;
            else
                v227 = i;
            end;
        else
            v227 = i;
        end;
    end;

    local HuntFull = Back.HuntFull;

    if v223 and not p222.Dead then
        local v233 = math.sin(Now * 5) * 0.5 + 0.5;
        HuntFull.Visible = true;
        HuntFull.UIStroke.Transparency = 1 - (v233 * 0.4 + 0.35);
    else
        HuntFull.Visible = false;
    end;

    local v234 = Now - p221.BlinkAt;
    local v235;

    if v234 >= 0 and v234 < 0.18 then
        local math_cos_ret = math.cos(v234 / 0.18 * 3.141592653589793);
        v235 = math.abs(math_cos_ret) or 1;
    else
        v235 = 1;
    end;

    local v236 = math.max(0.15, p222.Dead and 0.2 or v235) * 96;
    local math_round_ret = math.round(v236);
    local math_max_ret = math.max(1, math_round_ret);
    local v237 = math.sin(Now * 0.7) * 1.6 + math.sin(Now * 1.9) * 0.6;
    local math_round_ret2 = math.round(v237);
    Front.HuntEye.Size = UDim2.fromOffset(65, math_max_ret);
    Front.HuntIris.Size = UDim2.fromOffset(65, math_max_ret);
    Front.HuntIris.Position = UDim2.new(0.5, math_round_ret2, 0.5, 0);
    Front.HuntEye.ImageColor3 = p222.Dead and Color3.fromRGB(110, 108, 112) or Color3_fromRGB_ret4;
    local v238 = p222.Dead and Color3.fromRGB(60, 56, 60);

    if not v238 then
        local Color3_fromRGB_ret12 = Color3.fromRGB(170, 140, 110);
        local v239 = p221.Shown / math.max(Cap, 1) * 1.2;
        v238 = Color3_fromRGB_ret12:Lerp(Color3_fromRGB_ret6, (math.clamp(v239, 0, 1)));
    end;

    if p222.Flare > 0 then
        v238 = v238:Lerp(Color3.fromRGB(255, 230, 200), p222.Flare * 0.6);
    end;

    if v225 >= 0 then
        v238 = v238:Lerp(Color3_new_ret, 1 - v225);
    end;

    Front.HuntIris.ImageColor3 = v238;

    if State.Res > 0 and not p222.Dead then
        p221.MoteClock = p221.MoteClock + p222.Dt;

        while p221.MoteClock > 1.1 do
            p221.MoteClock = p221.MoteClock - 1.1;
            p221:Emit(Vector2.new(32.5 + (math.random() - 0.5) * 24, 48 + (math.random() - 0.5) * 20), Vector2.new(0, -3 - math.random() * 3), 0.9, Color3.fromRGB(230, 70, 70), "Mote");
        end;
    end;

    if v225 > 0.7 then
        p221.RingBurst = {
            Color = Color3.fromRGB(255, 150, 150),
            Strength = 1 - v225
        };
    end;

    local v240 = p222.Dead and 0 or (v223 and (math.sin(Now * 5) * 0.5 + 0.5) * 0.12 + 0.12 or 0) + 0.06 * State.Res + p222.Flare * 0.4;

    return Color3.fromRGB(255, 50, 60), v240, math.round(44 + (v223 and 12 or 0) + p222.Flare * 28);
end;

function u1.StepOath(p241, p242) -- Line: 1026
    -- upvalues: Color3_new_ret (copy), Color3_fromRGB_ret3 (copy)
    local Heart = p241.Heart;
    local Now = p242.Now;
    local State = p242.State;
    local v243 = Now - p241.SwapAt;
    local Aspect = State.Aspect;
    local v244;

    if v243 >= 0 and v243 < 0.3 then
        local math_cos_ret = math.cos(v243 / 0.3 * 3.141592653589793);
        v244 = math.abs(math_cos_ret);

        if v243 < 0.15 then
            Aspect = State.Aspect == "Zeal" and "Aegis" or "Zeal";
        end;
    else
        v244 = 1;
    end;

    local v245 = Aspect == "Zeal";
    local v246 = v245 and Color3.fromRGB(255, 186, 76) or Color3.fromRGB(226, 236, 255);
    local v247 = v245 and Color3.fromRGB(246, 214, 140) or Color3.fromRGB(210, 218, 232);
    local v248 = v245 and Color3.fromRGB(242, 216, 162) or Color3.fromRGB(226, 222, 210);
    local v249 = v245 and Color3.fromRGB(255, 140, 50) or Color3.fromRGB(170, 205, 255);

    if p242.Dead then
        v246 = Color3.fromRGB(90, 88, 92);
        v247 = Color3.fromRGB(110, 108, 112);
        v248 = Color3.fromRGB(110, 108, 112);
        v249 = Color3.fromRGB(70, 70, 76);
    end;

    local v250 = not p242.Dead and (p242.Char:GetAttribute("StanceGemWait") or 0) > 0;

    if v250 then
        local Color3_fromRGB_ret12 = Color3.fromRGB(104, 102, 112);
        v246 = v246:Lerp(Color3_fromRGB_ret12, 0.75);
        v247 = v247:Lerp(Color3_fromRGB_ret12, 0.55);
        v248 = v248:Lerp(Color3_fromRGB_ret12, 0.4);
        v249 = v249:Lerp(Color3_fromRGB_ret12, 0.8);
    end;

    local v251 = p242.Turn and not (v250 or p242.Dead) and ((math.sin(Now * 4) * 0.5 + 0.5) * (p241.OathHover and 1 or 0.6) or 0) or 0;
    local v252 = Now - (p241.DeniedAt or -10);
    local v253 = v252 >= 0 and (v252 < 0.35 and 1 - v252 / 0.35) or 0;
    local v254 = math.sin(Now * (v245 and 3.2 or 1.4)) * 0.5 + 0.5;
    local v255;

    if v245 then
        local v256 = math.sin(Now * 17) * 0.35 + 0.5 + math.sin(Now * 7.3 + 1) * 0.25;
        v255 = math.clamp(v256, 0, 1) or 0;
    else
        v255 = 0;
    end;

    local v257 = v243 >= 0 and (v243 < 0.6 and 1 - v243 / 0.6) or 0;
    local Back = Heart.Back;
    local Front = Heart.Front;
    local OathRays = Back.OathRays;
    local OathHalo = Back.OathHalo;
    OathRays.Image = Heart:GetAttribute(v245 and "OathRaysZeal" or "OathRaysAegis") or OathRays.Image;
    local v258 = p242.Dead and 0.5 or (v250 and 0.55 or 1);
    OathRays.ImageColor3 = v246:Lerp(Color3_new_ret, v257 * 0.5 + p242.Flare * 0.3 + v255 * 0.18);
    OathRays.ImageTransparency = 1 - v258 * (v245 and 0.62 + 0.38 * v255 or v254 * 0.45 + 0.4);
    OathHalo.ImageColor3 = v247:Lerp(Color3_new_ret, v254 * 0.18 + v257 * 0.5 + p242.Flare * 0.3);
    local OathSword = Front.OathSword;

    if p242.Flare > 0 then
        v248 = v248:Lerp(Color3_new_ret, p242.Flare * 0.35) or v248;
    end;

    OathSword.ImageColor3 = v248;
    Front.OathGem.ImageColor3 = v249:Lerp(Color3_new_ret, (math.clamp(v254 * 0.25 + v257 * 0.6 + p242.Flare * 0.4 + v251 * 0.3, 0, 1))):Lerp(Color3_fromRGB_ret3, (math.clamp(v253 * 0.8, 0, 1)));
    Front.OathGlow.ImageColor3 = v249:Lerp(Color3_fromRGB_ret3, (math.clamp(v253, 0, 1)));
    Front.OathGlow.ImageTransparency = p242.Dead and 1 or 1 - math.clamp((v254 * 0.2 + 0.35 + v257 * 0.5 + v251 * 0.25 + v253 * 0.4) * (v250 and 0.4 or 1), 0, 1);
    local math_round_ret = math.round(v244 * 65);
    local math_max_ret = math.max(1, math_round_ret);

    for _, v in {
        OathRays,
        OathHalo,
        Front.OathSword,
        Front.OathGem
    } do
        v.Size = UDim2.fromOffset(math_max_ret, 96);
    end;

    if not p242.Dead then
        p241.MoteClock = p241.MoteClock + p242.Dt;
        local v259 = v245 and 0.14 or 0.9;

        while v259 < p241.MoteClock do
            p241.MoteClock = p241.MoteClock - v259;

            if v245 then
                local v260 = (math.random() - 0.5) * 2;
                p241:Emit(Vector2.new(32.5 + v260 * 13, math.abs(v260) * 8 + 14 - math.random() * 4), Vector2.new(v260 * 6, -14 - math.random() * 10), 0.6 + math.random() * 0.4, Color3.fromRGB(255, 170, 70), "Ember");
            else
                local v261 = math.random() * 3.141592653589793 * 2;
                p241:Emit(Vector2.new(math.cos(v261) * 15 + 32.5, math.sin(v261) * 15 + 40.5), Vector2.new((math.random() - 0.5) * 3, -4 - math.random() * 4), 1.2 + math.random() * 0.6, Color3.fromRGB(225, 236, 255), "Mote");
            end;
        end;
    end;

    if v257 > 0 then
        p241.RingBurst = {
            Color = v246,
            Strength = v257
        };
    end;

    return v245 and Color3.fromRGB(255, 160, 60) or Color3.fromRGB(196, 216, 255), p242.Dead and 0 or v254 * 0.08 + 0.2 + v255 * 0.08 + p242.Flare * 0.4 + v257 * 0.5, math.round(50 + (v245 and 12 or 0) + p242.Flare * 28 + v257 * 28);
end;

function u1.StepRing(p262, p263) -- Line: 1096
    -- upvalues: Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy)
    local Heart = p262.Heart;
    local v264 = p263.Now - p262.TurnAt;
    local Ring = Heart.Ring;
    local Ring2 = Heart.Ring2;
    local v265 = p263.Kind == "Forge" and Color3.fromRGB(255, 190, 120) or p263.Kind == "Sun" and (p263.State.Aspect == "Wrath" and Color3.fromRGB(255, 200, 110) or Color3.fromRGB(230, 240, 255)) or (p263.Kind == "Oath" and (p263.State.Aspect == "Zeal" and Color3.fromRGB(255, 190, 90) or Color3.fromRGB(220, 232, 255)) or (p263.Kind == "Hunt" and Color3.fromRGB(240, 90, 90) or ((p263.Owed or 0) > 0 and Color3_fromRGB_ret10 or Color3_fromRGB_ret)));

    if v264 >= 0 and v264 < 0.6 then
        local v266 = 1 - (1 - math.clamp(v264 / 0.6, 0, 1)) ^ 3;
        Ring.Visible = true;
        Ring.Size = UDim2.fromOffset(math.round(16 + v266 * 60), (math.round(16 + v266 * 60)));
        Ring.UIStroke.Color = v265:Lerp(Color3_new_ret, 0.4);
        Ring.UIStroke.Transparency = 1 - 0.85 * (1 - v266);
        local math_clamp_ret = math.clamp((v264 - 0.08) / 0.52, 0, 1);
        Ring2.Visible = v264 > 0.08;
        local UDim2_fromOffset = UDim2.fromOffset;
        local v267 = 12 + (1 - (1 - math.clamp(math_clamp_ret, 0, 1)) ^ 3) * 40;
        local math_round_ret = math.round(v267);
        local v268 = 12 + (1 - (1 - math.clamp(math_clamp_ret, 0, 1)) ^ 3) * 40;
        Ring2.Size = UDim2_fromOffset(math_round_ret, (math.round(v268)));
        Ring2.UIStroke.Color = v265;
        Ring2.UIStroke.Transparency = 1 - 0.5 * (1 - (1 - (1 - math.clamp(math_clamp_ret, 0, 1)) ^ 3));
    elseif p262.RingBurst then
        local RingBurst = p262.RingBurst;
        Ring.Visible = true;
        Ring.Size = UDim2.fromOffset(math.round(20 + (1 - RingBurst.Strength) * 44), (math.round(20 + (1 - RingBurst.Strength) * 44)));
        Ring.UIStroke.Color = RingBurst.Color;
        Ring.UIStroke.Transparency = 1 - RingBurst.Strength;
        Ring2.Visible = false;
    else
        Ring.Visible = false;
        Ring2.Visible = false;
    end;

    p262.RingBurst = nil;
end;

function u1.StepMotes(p269, p270) -- Line: 1127
    -- upvalues: Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret (copy)
    local Dt = p270.Dt;

    if not (p270.Kind ~= "Crystal" and p270.Kind ~= "Prism" or p270.Dead) then
        local v271 = p270.Turn and 0.45 or 1.1;
        p269.MoteClock = p269.MoteClock + Dt;

        while v271 < p269.MoteClock do
            p269.MoteClock = p269.MoteClock - v271;
            local v272 = p270.Low and Color3.fromRGB(255, 120, 130) or (p270.Kind == "Prism" and Color3_fromRGB_ret8 or Color3_fromRGB_ret);
            p269:Emit(Vector2.new(32.5 + (math.random() - 0.5) * 4, 18 + math.random() * 3), Vector2.new((math.random() - 0.5) * 5, -7 - math.random() * 5), 0.9 + math.random() * 0.6, v272, "Mote");
        end;
    end;

    for _, v in p269.Motes do
        if v.Age < v.Life then
            v.Age = v.Age + Dt;
            local Ui = v.Ui;

            if v.Age >= v.Life then
                Ui.Visible = false;
            else
                if v.Kind == "Spark" then
                    v.Velocity = Vector2.new(v.Velocity.X * 0.97, v.Velocity.Y + 70 * Dt);
                end;

                v.Position = v.Position + v.Velocity * Dt;
                local v273 = v.Age / v.Life;
                local v274 = v.Kind == "Steam" and (math.round(4 + v273 * 10) or 1) or 1;
                Ui.UICorner.CornerRadius = UDim.new(v.Kind == "Steam" and 1 or 0, 0);
                Ui.Size = UDim2.fromOffset(v274, v274);
                Ui.Position = UDim2.fromOffset(math.round(v.Position.X - v274 / 2), (math.round(v.Position.Y - v274 / 2)));
                Ui.BackgroundTransparency = 1 - (v273 < 0.15 and v273 / 0.15 or 1 - (v273 - 0.15) / 0.85) * (v.Kind == "Steam" and 0.22 or 0.9);
            end;
        end;
    end;
end;

function u1.StepGems(p275, p276) -- Line: 1161
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy)
    for _, v in p275.Gems do
        local v277 = p275:GemLevel(v.Distance, p276.Turn, p276.Dead);
        local v278 = Color3_fromRGB_ret2:Lerp(Color3_fromRGB_ret, (math.clamp(v277, 0, 1)));

        if v277 > 1 then
            v278 = Color3_fromRGB_ret:Lerp(Color3_new_ret, math.clamp(v277 - 1, 0, 1) * 0.7);
        end;

        v.Gem.ImageColor3 = v278;
    end;
end;

return u1;
-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ButtonFX = require(script.Parent.ButtonFX);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local BoonData = require(ReplicatedStorage.Data.BoonData);
local ClassData = require(ReplicatedStorage.Data.ClassData);
local Color3_fromRGB_ret = Color3.fromRGB(255, 196, 120);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 142, 124);
local Color3_fromRGB_ret3 = Color3.fromRGB(244, 234, 210);
local Color3_fromRGB_ret4 = Color3.fromRGB(168, 160, 144);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 217, 142);
local Color3_fromRGB_ret6 = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret7 = Color3.fromRGB(110, 235, 210);
local Color3_fromRGB_ret8 = Color3.fromRGB(46, 40, 30);
local Color3_fromRGB_ret9 = Color3.fromRGB(16, 15, 18);
local Color3_fromRGB_ret10 = Color3.fromRGB(30, 70, 62);
local Color3_fromRGB_ret11 = Color3.fromRGB(14, 12, 17);
local Color3_fromRGB_ret12 = Color3.fromRGB(86, 196, 172);
local Color3_fromRGB_ret13 = Color3.fromRGB(58, 52, 46);
local Font_new_ret = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold);
local Color3_fromRGB_ret14 = Color3.fromRGB(70, 64, 56);
local Color3_fromRGB_ret15 = Color3.fromRGB(168, 58, 44);
local Color3_fromRGB_ret16 = Color3.fromRGB(138, 130, 111);
local Color3_fromRGB_ret17 = Color3.fromRGB(86, 168, 92);
local u1 = {
    Damage = Color3.fromRGB(232, 214, 186),
    Heal = Color3.fromRGB(150, 222, 120),
    Effect = Color3.fromRGB(150, 210, 196),
    Command = Color3.fromRGB(150, 142, 124),
    Info = Color3.fromRGB(255, 217, 142)
};
local u2 = {
    All = {
        Damage = true,
        Heal = true,
        Effect = true,
        Command = true,
        Info = true
    },
    Hits = {
        Damage = true,
        Heal = true
    },
    Effects = {
        Effect = true
    },
    Orders = {
        Command = true,
        Info = true
    }
};
local u3 = { "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X" };
local u4 = {
    Common = {
        Keyword = "#f0e2be",
        Label = "Common",
        Order = 1,
        Name = Color3.fromRGB(242, 234, 215),
        Frame = Color3.fromRGB(201, 192, 168)
    },
    Rare = {
        Keyword = "#f6dc96",
        Label = "Rare",
        Order = 2,
        Name = Color3.fromRGB(246, 220, 150),
        Frame = Color3.fromRGB(232, 196, 112)
    },
    Relic = {
        Keyword = "#b0f6de",
        Label = "Relic",
        Order = 3,
        Name = Color3.fromRGB(176, 246, 222),
        Frame = Color3.fromRGB(96, 190, 160)
    },
    Legendary = {
        Keyword = "#d6c4ff",
        Label = "Legendary",
        Order = 4,
        Name = Color3.fromRGB(214, 196, 255),
        Frame = Color3.fromRGB(176, 150, 232)
    },
    Bargain = {
        Keyword = "#ff968a",
        Label = "Bargain",
        Order = 5,
        Name = Color3.fromRGB(255, 150, 138),
        Frame = Color3.fromRGB(236, 60, 52)
    }
};
local u5 = { "Class", "Shared", "Bargain", "Held", "All" };
local u6 = {
    Class = "Class",
    Shared = "Shared",
    Bargain = "Bargains",
    Held = "Held",
    All = "All"
};
local u7 = { "Any", "Common", "Rare", "Relic", "Legendary" };
local TweenInfo_new_ret = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u8 = {};
u8.__index = u8;

local function spaced(p9) -- Line: 61
    return tostring(p9):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
end;

local function setBase(p10, p11) -- Line: 66
    p10:SetAttribute("Base", p11);
    p10.ImageColor3 = p11;
end;

local function highlight(p12, p13) -- Line: 71
    return string.gsub(p12, "([%+%-]?%d+%.?%d*%%?)", "<font color=\"" .. p13 .. "\">%1</font>");
end;

local function inPool(p14, p15) -- Line: 75
    if type(p14.Pool) == "table" then
        return table.find(p14.Pool, p15) ~= nil;
    end;

    return p14.Pool == p15;
end;

local function round(p16) -- Line: 82
    local v17 = tonumber(p16) or 0;
    local v18 = v17 - math.round(v17);

    if math.abs(v18) >= 0.05 then
        return string.format("%.1f", v17);
    end;

    local math_round_ret = math.round(v17);

    return tostring(math_round_ret);
end;

function u8.new(p19) -- Line: 90
    -- upvalues: u8 (copy)
    local u20 = setmetatable({}, u8);
    u20.Handler = p19;
    u20.Root = p19.MainUI.UI:WaitForChild("ProvingGrounds");
    u20.Started = false;
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    local function wanted() -- Line: 96
        -- upvalues: LocalPlayer (copy)
        return workspace:GetAttribute("PracticeMode") == true and true or LocalPlayer:GetAttribute("PracticeWatch") == true;
    end;

    if workspace:GetAttribute("PracticeMode") == true and true or LocalPlayer:GetAttribute("PracticeWatch") == true then
        task.spawn(u20.Start, u20);

        return u20;
    end;

    local u21 = {};

    local function check() -- Line: 103
        -- upvalues: LocalPlayer (copy), u21 (copy), u20 (copy)
        if workspace:GetAttribute("PracticeMode") == true and true or LocalPlayer:GetAttribute("PracticeWatch") == true then
            for _, v in u21 do
                v:Disconnect();
            end;

            task.spawn(u20.Start, u20);
        end;
    end;

    local AttributeChangedSignal = workspace:GetAttributeChangedSignal("PracticeMode");
    table.insert(u21, AttributeChangedSignal:Connect(check));
    local AttributeChangedSignal2 = LocalPlayer:GetAttributeChangedSignal("PracticeWatch");
    table.insert(u21, AttributeChangedSignal2:Connect(check));

    return u20;
end;

function u8.Start(u22) -- Line: 117
    -- upvalues: ReplicatedStorage (copy), ButtonFX (copy)
    if u22.Started then
        return;
    end;

    u22.Started = true;
    u22.Remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("PracticeRequest", 30);

    if not u22.Remote then
        return;
    end;

    local v23 = nil;

    for i = 1, 10 do
        local v24, v25 = u22:Ask("GetCatalog");

        if v24 and type(v25) == "table" then
            v23 = v25;
            break;
        end;

        task.wait(1);
        local _ = i;
    end;

    if not v23 then
        return;
    end;

    u22.Catalog = v23;
    u22.Fx = ButtonFX.new(u22.Handler.MainUI.UI:WaitForChild("Voting"):WaitForChild("ButtonSounds"));
    u22.Stage = u22.Root.Stage;
    u22.Dock = u22.Stage.Dock;
    u22.Quick = u22.Dock.Quick;
    u22.Panel = u22.Dock.Panel;
    u22.Pages = u22.Panel.Pages;
    u22.Picker = u22.Pages.Picker;
    u22.Templates = script.Templates;
    u22.Tab = "Fight";
    u22.Filter = "All";
    u22.Folded = false;
    u22.State = nil;
    u22.LogSeq = 0;
    u22.Lines = {};
    u22.FoeRows = {};
    u22.AllyRows = {};
    u22.BoonCards = {};
    u22.RosterKey = nil;
    u22:BuildIndex();
    u22:SetupScale();
    u22:SetupQuick();
    u22:SetupTabs();
    u22:SetupDrag();
    u22:SetupFight();
    u22:SetupFoes();
    u22:SetupAllies();
    u22:SetupHero();
    u22:SetupBoons();
    u22:SetupLog();
    u22:SetupPicker();
    u22:SetupStats();
    u22:ApplyMode();
    u22:SetTab(u22.Watch and "Foes" or "Fight");
    u22.Root.Visible = true;
    task.spawn(function() -- Line: 168
        -- upvalues: u22 (copy)
        while u22.Root.Parent do
            u22:Poll();
            task.wait(0.5);
        end;
    end);
end;

function u8.ApplyMode(p26) -- Line: 176
    -- upvalues: Color3_fromRGB_ret7 (copy)
    local v27 = p26.Catalog.Mode ~= "Dev";
    p26.PlayerMode = v27;
    local Fight = p26.Pages.Fight;
    Fight.Encounter.Visible = not v27;
    Fight.Domains.Visible = not v27;
    local Hero = p26.Pages.Hero;
    Hero.AddLabel.Text = v27 and "CRAFTABLE GEAR & EFFECTS · TYPE TO ADD" or "MOVES, GEAR & EFFECTS · TYPE TO ADD";
    Hero.Search.Box.PlaceholderText = v27 and "Search craftable gear and effects" or "Search moves, gear and effects";

    if not p26.Catalog.Fast then
        p26.Quick.Speed:SetAttribute("Disabled", true);
        p26.Quick.Speed.Caption.TextTransparency = 0.55;
    end;

    p26.SubText = "PRACTICE · NOTHING SAVES";
    p26.SubColour = Color3_fromRGB_ret7;
    p26.Watch = p26.Catalog.Watch == true;

    if p26.Watch then
        p26:ApplyWatch();
    end;
end;

function u8.ApplyWatch(p28) -- Line: 197
    -- upvalues: Color3_fromRGB_ret (copy)
    for _, v in { "God", "Idle", "Free", "Tank", "Speed", "Again" } do
        p28.Quick[v].Visible = false;
    end;

    local Tabs = p28.Panel.Tabs;
    Tabs.Fight.Visible = false;
    Tabs.Log.Visible = false;
    local v29 = { "Foes", "Allies", "Hero", "Boons" };
    local math_floor_ret = math.floor((484 - (#v29 - 1) * 8) / #v29);

    for i, v in v29 do
        Tabs[v].Size = UDim2.fromOffset(math_floor_ret, 44);
        Tabs[v].Position = UDim2.fromOffset((i - 1) * (math_floor_ret + 8), 0);
    end;

    local Header = p28.Panel.Header;
    Header.Title.Text = "Dev Tools";
    p28.SubText = "LIVE RUN · CHANGES ARE REAL";
    p28.SubColour = Color3_fromRGB_ret;
    Header.Sub.Text = p28.SubText;
    Header.Sub.TextColor3 = p28.SubColour;
    local Hero = p28.Pages.Hero;
    Hero.ClassLabel.Text = "HERO";
    Hero.God.Visible = false;
    Hero.Free.Visible = false;

    for _, v in { "RefillHealth", "RefillMana", "RefillRage" } do
        local v30 = Hero[v];
        v30.Position = v30.Position - UDim2.fromOffset(0, 44);
    end;

    Hero.WatchRow.Visible = true;
    Hero.AddLabel.Text = "GIVE THIS HERO · TYPE TO ADD";
    local Foes = p28.Pages.Foes;
    Foes.TankAll.Visible = false;
    Foes.Add.Position = Foes.TankAll.Position;
    Foes.SpawnLevel.Visible = true;
    p28.Quick.Win.Visible = true;
    p28.Quick.Skip.Visible = true;
end;

function u8.PickTarget(u31) -- Line: 235
    local v32 = {};

    for _, v in u31.State and (u31.State.Party or {}) or {} do
        local v33 = {
            Label = v.Name,
            Value = v.UserId,
            Side = tostring(v.Class or ""):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2") .. (v.Level and "  ·  Lv " .. v.Level or "")
        };
        table.insert(v32, v33);
    end;

    local function v35(p34) -- Line: 240
        -- upvalues: u31 (copy)
        u31:Send("SetTarget", p34.Value);
    end;

    u31:OpenPicker("Hero", v32, v35, u31.State and u31.State.Target);
end;

function u8.Ask(p36, p37, ...) -- Line: 245
    local v38, v39, v40 = pcall(p36.Remote.InvokeServer, p36.Remote, p37, ...);

    if not v38 then
        return false;
    end;

    if v39 == false and (p36.Fx and (p37 ~= "GetState" and (p37 ~= "GetLog" and p37 ~= "GetStats"))) then
        p36.Fx:Play("Denied");
    end;

    return v39, v40;
end;

function u8.Send(p41, p42, ...) -- Line: 256
    local v43, v44 = p41:Ask(p42, ...);

    if v43 == false and type(v44) == "string" then
        p41:Toast(v44);
    end;

    task.spawn(p41.Poll, p41);

    return v43;
end;

function u8.Toast(u45, p46) -- Line: 265
    -- upvalues: Color3_fromRGB_ret7 (copy)
    local Sub = u45.Panel.Header.Sub;
    Sub.Text = string.upper(p46);
    Sub.TextColor3 = Color3.fromRGB(232, 112, 95);
    u45.ToastToken = (u45.ToastToken or 0) + 1;
    local ToastToken = u45.ToastToken;
    task.delay(3, function() -- Line: 271
        -- upvalues: u45 (copy), ToastToken (copy), Sub (copy), Color3_fromRGB_ret7 (ref)
        if u45.ToastToken == ToastToken then
            Sub.Text = u45.SubText or "PRACTICE · NOTHING SAVES";
            Sub.TextColor3 = u45.SubColour or Color3_fromRGB_ret7;
        end;
    end);
end;

function u8.BuildIndex(p47) -- Line: 279
    local v48 = {};
    local v49 = {};

    for _, v in p47.Catalog.Classes do
        local v50 = v;

        for _, v2 in v.Actions do
            if not v48[v2] then
                v48[v2] = true;
                local v51 = {
                    Kind = "Move",
                    Tag = "MOVE",
                    Id = v2,
                    Label = tostring(v2):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                    Side = v50.Name
                };
                table.insert(v49, v51);
            end;
        end;
    end;

    local v52 = p47.Catalog.Mode ~= "Dev";

    for _, v in p47.Catalog.Gear do
        local v53 = {
            Kind = "Gear",
            Tag = v52 and "CRAFT" or (v.Category == "Potions" and "POTION" or "GEAR"),
            Id = v.Name,
            Label = v.Name,
            Side = tostring(v.Category):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2")
        };
        table.insert(v49, v53);
    end;

    for _, v in p47.Catalog.Effects do
        local v54 = {
            Kind = "Effect",
            Tag = "EFFECT",
            Side = "3 turns",
            Id = v,
            Label = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2")
        };
        table.insert(v49, v54);
    end;

    for _, v in v49 do
        v.Search = string.lower(v.Label .. " " .. v.Id .. " " .. v.Tag);
    end;

    p47.Index = v49;
end;

function u8.Attach(p55, p56, p57, p58) -- Line: 303
    local v59 = p58 or {};
    v59.Frames = p57;
    v59.Scale = v59.Scale or 1.04;

    return p55.Fx:Attach(p56, v59);
end;

function u8.Plate(p60, p61, p62) -- Line: 310
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy)
    local Frame = p61.Frame;
    local v63 = p62 and Color3_fromRGB_ret or Color3_fromRGB_ret2;
    Frame:SetAttribute("Base", v63);
    Frame.ImageColor3 = v63;
    p61.Fill.BackgroundColor3 = p62 and Color3_fromRGB_ret8 or Color3_fromRGB_ret9;
    p61.Label.TextColor3 = p62 and Color3_fromRGB_ret5 or Color3_fromRGB_ret4;
end;

function u8.SetupScale(u64) -- Line: 316
    -- upvalues: ScreenScale (copy)
    local function apply() -- Line: 317
        -- upvalues: u64 (copy), ScreenScale (ref)
        local AbsoluteSize = u64.Handler.MainUI.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            return;
        end;

        local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
        local math_clamp_ret = math.clamp(math_min_ret, 0.6, 1.25);
        u64.Stage.HudScale.Scale = ScreenScale.Fit(u64.Stage, math_clamp_ret);
    end;

    local AbsoluteSize = u64.Handler.MainUI.AbsoluteSize;

    if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then
        local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
        local math_clamp_ret = math.clamp(math_min_ret, 0.6, 1.25);
        u64.Stage.HudScale.Scale = ScreenScale.Fit(u64.Stage, math_clamp_ret);
    end;

    u64.Handler.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(apply);
end;

function u8.SetFolded(p65, p66) -- Line: 327
    p65.Folded = p66;
    p65.Panel.Visible = not p66;
    p65.Quick.Fold.Caption.Text = p66 and "OPEN" or "FOLD";
    p65.Fx:Play(p66 and "ZoneTab" or "EventPage");
end;

function u8.SetupQuick(u67) -- Line: 334
    -- upvalues: ContextActionService (copy)
    local Quick = u67.Quick;

    for _, child in Quick:GetChildren() do
        if child:IsA("TextButton") then
            u67:Attach(child, { child.Border }, {
                Scale = 1.07,
                Press = 0.92
            });
        end;
    end;

    Quick.God.Activated:Connect(function() -- Line: 341
        -- upvalues: u67 (copy)
        u67:Toggle("God");
    end);
    Quick.Idle.Activated:Connect(function() -- Line: 344
        -- upvalues: u67 (copy)
        u67:Toggle("EnemiesAct");
    end);
    Quick.Free.Activated:Connect(function() -- Line: 347
        -- upvalues: u67 (copy)
        u67:Toggle("Free");
    end);
    Quick.Tank.Activated:Connect(function() -- Line: 350
        -- upvalues: u67 (copy)
        u67:Send("TankAll");
    end);
    Quick.Refill.Activated:Connect(function() -- Line: 353
        -- upvalues: u67 (copy)
        u67:Ask("Refill", "Health");
        u67:Ask("Refill", "Mana");
        u67:Send("Refill", "Rage");
    end);
    Quick.Speed.Activated:Connect(function() -- Line: 358
        -- upvalues: u67 (copy)
        u67:Send("SetConfig", "Speed", (u67.State and u67.State.Speed or 1) > 1 and 1 or 1.5);
    end);
    Quick.Again.Activated:Connect(function() -- Line: 362
        -- upvalues: u67 (copy)
        u67:Send("Restart");
    end);
    Quick.Fold.Activated:Connect(function() -- Line: 365
        -- upvalues: u67 (copy)
        u67:SetFolded(not u67.Folded);
    end);
    Quick.Win.Activated:Connect(function() -- Line: 368
        -- upvalues: u67 (copy)
        u67:Send("WinFight");
    end);
    Quick.Skip.Activated:Connect(function() -- Line: 371
        -- upvalues: u67 (copy)
        u67:Send("SkipTurn");
    end);
    ContextActionService:BindAction("ProvingGroundsFold", function(p68, p69) -- Line: 374
        -- upvalues: u67 (copy)
        if p69 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass;
        end;

        u67:SetFolded(not u67.Folded);

        return Enum.ContextActionResult.Sink;
    end, false, Enum.KeyCode.F8);
end;

function u8.Toggle(p70, p71) -- Line: 383
    local v72 = p70.State and p70.State.Config;

    if not v72 then
        return;
    end;

    p70.Fx:Play("Tick");
    p70:Send("SetConfig", p71, not v72[p71]);
end;

function u8.SetupTabs(u73) -- Line: 390
    for _, v in { "Fight", "Foes", "Allies", "Hero", "Boons", "Log" } do
        local v74 = u73.Panel.Tabs[v];
        u73:Attach(v74, { v74.Frame }, {
            Scale = 1.05
        });
        v74.Activated:Connect(function() -- Line: 394
            -- upvalues: u73 (copy), v (copy)
            if u73.Tab ~= v then
                u73.Fx:Play("ZoneTab");
                u73:SetTab(v);
            end;
        end);
    end;
end;

function u8.SetTab(p75, p76) -- Line: 403
    p75.Tab = p76;
    p75:ClosePicker();

    for _, v in { "Fight", "Foes", "Allies", "Hero", "Boons", "Log" } do
        p75:Plate(p75.Panel.Tabs[v], v == p76);
        p75.Pages[v].Visible = v == p76;
    end;

    if p75.State then
        p75:Render(p75.State);
    end;
end;

function u8.SetupDrag(u77) -- Line: 415
    -- upvalues: UserInputService (copy)
    local u78 = nil;
    u77.Panel.Header.Grip.InputBegan:Connect(function(p79) -- Line: 418
        -- upvalues: u78 (ref), u77 (copy)
        if p79.UserInputType == Enum.UserInputType.MouseButton1 or p79.UserInputType == Enum.UserInputType.Touch then
            u78 = {
                Start = Vector2.new(p79.Position.X, p79.Position.Y),
                Home = u77.Dock.Position,
                Input = p79
            };
        end;
    end);
    UserInputService.InputChanged:Connect(function(p80) -- Line: 423
        -- upvalues: u78 (ref), u77 (copy)
        if not u78 then
            return;
        end;

        if p80.UserInputType ~= Enum.UserInputType.MouseMovement and p80 ~= u78.Input then
            return;
        end;

        local math_max_ret = math.max(u77.Stage.HudScale.Scale, 0.05);
        local v81 = (Vector2.new(p80.Position.X, p80.Position.Y) - u78.Start) / math_max_ret;
        local math_clamp_ret = math.clamp(u78.Home.X.Offset + v81.X, -900, 1396);
        local math_clamp_ret2 = math.clamp(u78.Home.Y.Offset + v81.Y, 0, 940);
        u77.Dock.Position = UDim2.fromOffset(math.round(math_clamp_ret), (math.round(math_clamp_ret2)));
    end);
    UserInputService.InputEnded:Connect(function(p82) -- Line: 432
        -- upvalues: u78 (ref)
        if u78 and (p82.UserInputType == Enum.UserInputType.MouseButton1 or p82 == u78.Input) then
            u78 = nil;
        end;
    end);
end;

function u8.SetSwitch(p83, p84, p85) -- Line: 439
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret13 (copy)
    local Switch = p84.Switch;
    TweenService:Create(Switch.Knob, TweenInfo_new_ret, {
        Position = UDim2.new(0, p85 and 31 or 3, 0.5, 0)
    }):Play();
    local Track = Switch.Track;
    local v86 = p85 and Color3_fromRGB_ret7 or Color3_fromRGB_ret2;
    Track:SetAttribute("Base", v86);
    Track.ImageColor3 = v86;
    Switch.Fill.BackgroundColor3 = p85 and Color3_fromRGB_ret10 or Color3_fromRGB_ret11;
    Switch.Knob.ImageColor3 = p85 and Color3_fromRGB_ret3 or Color3_fromRGB_ret6;
    Switch.Knob.Fill.BackgroundColor3 = p85 and Color3_fromRGB_ret12 or Color3_fromRGB_ret13;
end;

function u8.BindSwitch(u87, p88, u89) -- Line: 448
    local Switch = p88.Switch;
    u87:Attach(Switch, { Switch.Track }, {
        Scale = 1.06
    });
    Switch.Activated:Connect(function() -- Line: 451
        -- upvalues: u87 (copy), u89 (copy)
        local v90 = u87.State and u87.State.Config;

        if not v90 then
            return;
        end;

        u87.Fx:Play("Tick");
        u87:Send("SetConfig", u89, not v90[u89]);
    end);
end;

function u8.SetupFight(u91) -- Line: 459
    local Fight = u91.Pages.Fight;

    for _, v in { "Encounter", "Map", "Weather", "Vows", "Variant" } do
        u91:Attach(Fight[v], { Fight[v].Frame });
    end;

    for _, v in { "Day", "Night" } do
        local v92 = Fight.Time[v];
        u91:Attach(v92, { v92.Frame }, {
            Scale = 1.05
        });
        v92.Activated:Connect(function() -- Line: 467
            -- upvalues: u91 (copy), v (copy)
            u91.Fx:Play("Tick");
            u91:Send("SetConfig", "Time", v);
        end);
    end;

    for _, v in { "Restart", "Next", "KillAll" } do
        u91:Attach(Fight[v], { Fight[v].Border });
    end;

    for _, v in { "EnemiesAct", "Domains", "HealBetween", "AutoNext" } do
        u91:BindSwitch(Fight[v], v);
    end;

    local Level = Fight.Level;

    for _, v in { "Minus", "Plus" } do
        u91:Attach(Level[v], { Level[v].Frame }, {
            Scale = 1.08
        });
    end;

    Level.Minus.Activated:Connect(function() -- Line: 482
        -- upvalues: u91 (copy)
        local v93 = u91.State and u91.State.Config.EnemyLevel or 0;

        if v93 > 0 then
            u91:Send("SetConfig", "EnemyLevel", v93 - 1);
        end;
    end);
    Level.Plus.Activated:Connect(function() -- Line: 488
        -- upvalues: u91 (copy)
        u91:Send("SetConfig", "EnemyLevel", (math.min((u91.State and u91.State.Config.EnemyLevel or 0) + 1, 60)));
    end);
    Fight.Encounter.Activated:Connect(function() -- Line: 492
        -- upvalues: u91 (copy)
        local v94 = { {
                Label = "Custom roster",
                Value = "Practice",
                Side = "below"
            } };

        for _, v in u91.Catalog.Encounters do
            local v95 = {
                Label = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                Value = v
            };
            table.insert(v94, v95);
        end;

        local function v97(p96) -- Line: 497
            -- upvalues: u91 (ref)
            u91:Send("SetConfig", "Encounter", p96.Value);
        end;

        u91:OpenPicker("Encounter", v94, v97, u91.State and u91.State.Config.Encounter);
    end);
    Fight.Map.Activated:Connect(function() -- Line: 501
        -- upvalues: u91 (copy)
        local v98 = {};

        for _, v in u91.Catalog.Maps do
            local v99 = {
                Label = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                Value = v
            };
            table.insert(v98, v99);
        end;

        local function v101(p100) -- Line: 506
            -- upvalues: u91 (ref)
            u91:Send("SetConfig", "Map", p100.Value);
        end;

        u91:OpenPicker("Map", v98, v101, u91.State and u91.State.Config.Map);
    end);
    Fight.Weather.Activated:Connect(function() -- Line: 510
        -- upvalues: u91 (copy)
        local v102 = { {
                Label = "None",
                Value = "None"
            }, {
                Label = "Random",
                Value = "Random",
                Side = "normal roll"
            } };

        for _, v in u91.Catalog.Weather do
            local v103 = {
                Label = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                Value = v
            };
            table.insert(v102, v103);
        end;

        local function v105(p104) -- Line: 515
            -- upvalues: u91 (ref)
            u91:Send("SetConfig", "Weather", p104.Value);
        end;

        u91:OpenPicker("Weather", v102, v105, u91.State and u91.State.Config.Weather);
    end);
    Fight.Variant.Activated:Connect(function() -- Line: 519
        -- upvalues: u91 (copy)
        local v106 = { {
                Label = "None",
                Value = "None"
            } };

        for _, v in u91.Catalog.Variants do
            local v107 = {
                Label = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                Value = v
            };
            table.insert(v106, v107);
        end;

        local function v109(p108) -- Line: 524
            -- upvalues: u91 (ref)
            u91:Send("SetConfig", "Variant", p108.Value);
        end;

        u91:OpenPicker("Elite affix", v106, v109, u91.State and u91.State.Config.Variant);
    end);
    Fight.Vows.Activated:Connect(function() -- Line: 528
        -- upvalues: u91 (copy)
        u91:OpenVows();
    end);
    Fight.Restart.Activated:Connect(function() -- Line: 531
        -- upvalues: u91 (copy)
        u91:Send("Restart");
    end);
    Fight.Next.Activated:Connect(function() -- Line: 534
        -- upvalues: u91 (copy)
        u91:Ask("KillAll");
        u91:Send("NextFight");
    end);
    Fight.KillAll.Activated:Connect(function() -- Line: 538
        -- upvalues: u91 (copy)
        u91:Send("KillAll");
    end);
end;

function u8.VowDread(p110, p111) -- Line: 543
    local v112 = 0;

    for _, v in p110.Catalog.Vows do
        local v113;

        if p111 then
            v113 = p111[v.Id];
        else
            v113 = p111;
        end;

        if v113 and v113 > 0 then
            v112 = v112 + (v.Dread[v113] or 0);
        end;
    end;

    return v112;
end;

function u8.OpenVows(u114) -- Line: 554
    -- upvalues: u3 (copy)
    local function build() -- Line: 555
        -- upvalues: u114 (copy), u3 (ref)
        local v115 = u114.State and u114.State.Config.Vows or {};
        local v116 = {};

        for _, v in u114.Catalog.Vows do
            local v117 = v115[v.Id] or 0;
            local v118 = {
                Label = tostring(v.Name):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                Value = v.Id,
                Tag = v117 > 0 and ("RANK " .. (u3[v117] or v117) or "") or "",
                Side = v117 > 0 and "+" .. tostring(v.Dread[v117] or 0) .. " Dread" or "max " .. (u3[v.Ranks] or v.Ranks),
                On = v117 > 0,
                Ranks = v.Ranks,
                Rank = v117
            };
            table.insert(v116, v118);
        end;

        return v116;
    end;

    u114:OpenPicker("Vows", build(), function(p119) -- Line: 572
        -- upvalues: u114 (copy), build (copy)
        local v120 = p119.Rank + 1;
        u114:Ask("SetVow", p119.Value, p119.Ranks < v120 and 0 or v120);
        u114:Poll();
        u114:RefreshPicker((build()));
    end, nil, true);
end;

function u8.SetupFoes(u121) -- Line: 583
    local Foes = u121.Pages.Foes;

    for _, v in { "Add", "TankAll", "FullHealth" } do
        u121:Attach(Foes[v], { Foes[v].Frame });
    end;

    Foes.Add.Activated:Connect(function() -- Line: 588
        -- upvalues: u121 (copy)
        u121:OpenPicker("Add a foe", u121:EnemyOptions(), function(p122) -- Line: 589
            -- upvalues: u121 (ref)
            u121:Send("AddEnemy", p122.Value, u121.SpawnLevel);
        end);
    end);
    u121:Attach(Foes.SpawnLevel, { Foes.SpawnLevel.Frame });
    Foes.SpawnLevel.Activated:Connect(function() -- Line: 594
        -- upvalues: u121 (copy), Foes (copy)
        local v123 = { {
                Label = "Auto",
                Value = 0,
                Side = "run level"
            } };

        for i = 1, 60 do
            table.insert(v123, {
                Label = "Level " .. i,
                Value = i
            });
            local _ = i;
        end;

        u121:OpenPicker("New foes join at", v123, function(p124) -- Line: 599
            -- upvalues: u121 (ref), Foes (ref)
            u121.SpawnLevel = p124.Value > 0 and p124.Value or nil;
            Foes.SpawnLevel.Label.Text = u121.SpawnLevel and "Lv " .. u121.SpawnLevel or "Lv Auto";
        end, u121.SpawnLevel or 0);
    end);
    Foes.TankAll.Activated:Connect(function() -- Line: 604
        -- upvalues: u121 (copy)
        u121:Send("TankAll");
    end);
    Foes.FullHealth.Activated:Connect(function() -- Line: 607
        -- upvalues: u121 (copy)
        u121:Send("HealEnemies");
    end);
end;

function u8.SetupAllies(u125) -- Line: 612
    local Allies = u125.Pages.Allies;

    for _, v in { "Add", "WoundAll", "FullHealth" } do
        u125:Attach(Allies[v], { Allies[v].Frame });
    end;

    Allies.Add.Activated:Connect(function() -- Line: 617
        -- upvalues: u125 (copy)
        local v126 = {};

        for _, v in u125.Catalog.Enemies do
            table.insert(v126, {
                Label = v,
                Value = v,
                Side = v == u125.Catalog.Dummy and "dummy" or (u125.Catalog.Still and u125.Catalog.Still[v] and "stands still" or nil)
            });
        end;

        u125:OpenPicker("Add an ally", v126, function(p127) -- Line: 623
            -- upvalues: u125 (ref)
            u125:Send("AddAlly", p127.Value);
        end);
    end);
    Allies.WoundAll.Activated:Connect(function() -- Line: 627
        -- upvalues: u125 (copy)
        u125:Send("WoundAllies");
    end);
    Allies.FullHealth.Activated:Connect(function() -- Line: 630
        -- upvalues: u125 (copy)
        u125:Send("HealAllies");
    end);
end;

function u8.AllyRow(u128, p129) -- Line: 635
    local v130 = u128.AllyRows[p129];

    if v130 then
        return v130;
    end;

    local u131 = u128.Templates.AllyRow:Clone();
    u131.Name = "Ally" .. p129;
    u131.Parent = u128.Pages.Allies.Rows.List;

    for _, v in { "Hold", "Effect", "Wound", "Dismiss" } do
        u128:Attach(u131[v], { u131[v].Frame }, {
            Scale = 1.05
        });
    end;

    u131.Hold.Activated:Connect(function() -- Line: 644
        -- upvalues: u128 (copy), u131 (ref)
        u128:Send("AllyHold", u131:GetAttribute("Order"), not u131:GetAttribute("Hold"));
    end);
    u131.Effect.Activated:Connect(function() -- Line: 647
        -- upvalues: u128 (copy), u131 (ref)
        local v132 = {};

        for _, v in u128.Catalog.Effects do
            local v133 = {
                Side = "3 turns",
                Label = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                Value = v
            };
            table.insert(v132, v133);
        end;

        u128:OpenPicker("Put an effect on", v132, function(p134) -- Line: 652
            -- upvalues: u128 (ref), u131 (ref)
            u128:Send("AllyEffect", u131:GetAttribute("Order"), p134.Value, 3);
        end);
    end);
    u131.Wound.Activated:Connect(function() -- Line: 656
        -- upvalues: u131 (ref), u128 (copy)
        local v135 = u131:GetAttribute("Max") or 0;

        if v135 > 0 then
            local Attribute = u131:GetAttribute("Order");
            local math_round_ret = math.round(v135 / 2);
            u128:Send("AllyHealth", Attribute, (math.max(math_round_ret, 1)));
        end;
    end);
    u131.Dismiss.Activated:Connect(function() -- Line: 662
        -- upvalues: u128 (copy), u131 (ref)
        u128:Send("DismissAlly", u131:GetAttribute("Id"));
    end);
    local v136 = not u128.PlayerMode;
    u131:SetAttribute("Extra", v136);
    u131.Size = UDim2.fromOffset(u131.Size.X.Offset, v136 and 150 or 112);

    for _, v in { "Level", "Stats" } do
        u131[v].Visible = v136;
        u128:Attach(u131[v], { u131[v].Frame }, {
            Scale = 1.05
        });
    end;

    u131.Level.Activated:Connect(function() -- Line: 672
        -- upvalues: u128 (copy), u131 (ref)
        local v137 = {};

        for i = 1, 60 do
            table.insert(v137, {
                Label = "Level " .. i,
                Value = i
            });
            local _ = i;
        end;

        u128:OpenPicker("Set level", v137, function(p138) -- Line: 677
            -- upvalues: u128 (ref), u131 (ref)
            u128:Send("AllyLevel", u131:GetAttribute("Order"), p138.Value);
        end, u131:GetAttribute("Level"));
    end);
    u131.Stats.Activated:Connect(function() -- Line: 681
        -- upvalues: u131 (ref), u128 (copy)
        local Attribute = u131:GetAttribute("Order");

        if Attribute then
            u128:OpenStats("Ally", Attribute);
        end;
    end);
    local Box = u131.Health.Box;
    Box.Focused:Connect(function() -- Line: 688
        -- upvalues: u131 (ref)
        u131:SetAttribute("Editing", true);
    end);
    Box.FocusLost:Connect(function(p139) -- Line: 691
        -- upvalues: u131 (ref), Box (copy), u128 (copy)
        u131:SetAttribute("Editing", false);
        local v140 = Box.Text:gsub("[^%d%.]", "");
        local v141 = tonumber(v140);

        if p139 and v141 then
            u128:Send("AllyHealth", u131:GetAttribute("Order"), v141);
        end;
    end);
    u128.AllyRows[p129] = u131;

    return u131;
end;

function u8.RenderAllies(p142, p143) -- Line: 702
    -- upvalues: u3 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret17 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy)
    local Allies = p142.Pages.Allies;
    local v144 = p143.Allies or {};
    local v145 = {};
    local v146 = 0;

    for i, v in v144 do
        local v147 = v.Id and "L" .. v.Id or "A" .. v.Order;
        v145[v147] = true;

        if v.Id then
            v146 = v146 + 1;
        end;

        local v148;

        if v.Order == nil then
            v148 = false;
        else
            v148 = v.Alive == true;
        end;

        local v149 = p142:AllyRow(v147);
        v149.LayoutOrder = i;
        v149:SetAttribute("Order", v.Order);
        v149:SetAttribute("Id", v.Id);
        v149:SetAttribute("Hold", v.Hold == true);
        v149:SetAttribute("Max", v.Max or 0);
        v149:SetAttribute("Level", v.Level);
        v149.Num.Text = u3[i] or tostring(i);
        v149.Title.Text = v.Name .. (v.Level and ("  ·  Lv " .. v.Level or "") or "");

        if not v149:GetAttribute("Editing") then
            local Box = v149.Health.Box;
            local v150;

            if v148 then
                local v151 = tonumber(v.Health) or 0;
                local v152 = v151 - math.round(v151);
                local v153;

                if math.abs(v152) < 0.05 then
                    local math_round_ret = math.round(v151);
                    v153 = tostring(math_round_ret);
                else
                    v153 = string.format("%.1f", v151);
                end;

                local v154 = tonumber(v.Max) or 0;
                local v155 = v154 - math.round(v154);
                local v156;

                if math.abs(v155) < 0.05 then
                    local math_round_ret = math.round(v154);
                    v156 = tostring(math_round_ret);
                else
                    v156 = string.format("%.1f", v154);
                end;

                v150 = v153 .. " / " .. v156 or "—";
            else
                v150 = "—";
            end;

            Box.Text = v150;
        end;

        v149.Health.Box.TextEditable = v148;
        local v157 = v148 and v.Max > 0 and (math.clamp(v.Health / v.Max, 0, 1) or 0) or 0;
        v149.Bar.Fill.Size = UDim2.fromScale(v157, 1);
        v149.Bar.Fill.BackgroundColor3 = v.Name == p142.Catalog.Dummy and Color3_fromRGB_ret16 or Color3_fromRGB_ret17;
        local v158 = {};
        local v159;

        if v.Order then
            if v.Alive then
                if v.Acting then
                    table.insert(v158, "acting now");
                end;

                if v.Locked then
                    table.insert(v158, "stands still");
                elseif v.Hold then
                    table.insert(v158, "holding its turns");
                end;

                if not v.Id then
                    table.insert(v158, v.Kind == "Pet" and "your pet" or "joined this fight");
                end;

                v159 = v;

                for _, v2 in v.Effects or {} do
                    local v160 = tostring(v2.Name):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
                    table.insert(v158, v160 .. (v2.Turns and " " .. v2.Turns or ""));
                end;
            else
                table.insert(v158, "down");
                v159 = v;
            end;
        else
            table.insert(v158, p143.InFight and "down" or "joins the next fight");
            v159 = v;
        end;

        if not v159.Order and v159.Still then
            table.insert(v158, "stands still");
        end;

        v149.Note.Text = table.concat(v158, "  ·  ");
        v149.Note.TextColor3 = v159.Hold and not v159.Locked and Color3_fromRGB_ret or Color3_fromRGB_ret4;
        local v161;

        if v148 then
            v161 = not v159.Locked;
        else
            v161 = v148;
        end;

        v149.Hold.Visible = v161;
        v149.Hold.Label.Text = v159.Hold and "Holding" or "Hold";
        p142:Plate(v149.Hold, v159.Hold == true);
        v149.Effect.Visible = v148;
        v149.Wound.Visible = v148;
        v149.Dismiss.Visible = v159.Id ~= nil;

        if v149:GetAttribute("Extra") ~= true then
            v148 = false;
        end;

        v149.Level.Visible = v148;
        v149.Stats.Visible = v148;
        v149.Size = UDim2.fromOffset(v149.Size.X.Offset, v148 and 150 or 112);
        local StatTarget = p142.StatTarget;

        if StatTarget then
            if p142.StatTarget.Side == "Ally" then
                StatTarget = p142.StatTarget.Key == v159.Order;
            else
                StatTarget = false;
            end;
        end;

        p142:Plate(v149.Stats, StatTarget == true);
    end;

    for i, v in p142.AllyRows do
        if not v145[i] then
            v:Destroy();
            p142.AllyRows[i] = nil;
        end;
    end;

    local v162 = p143.MaxAllies or 3;
    Allies.Count.Text = v146 .. " OF " .. v162 .. " ALLIES";
    Allies.Add:SetAttribute("Disabled", v162 <= v146);
    Allies.Add.Label.TextTransparency = v162 <= v146 and 0.55 or 0;
    Allies.Empty.Visible = #v144 == 0;
end;

function u8.EnemyOptions(p163) -- Line: 782
    local v164 = {};

    for _, v in p163.Catalog.Enemies do
        table.insert(v164, {
            Label = v,
            Value = v,
            Side = v == p163.Catalog.Dummy and "dummy" or nil
        });
    end;

    return v164;
end;

function u8.FoeRow(u165, u166) -- Line: 790
    local v167 = u165.FoeRows[u166];

    if v167 then
        return v167;
    end;

    local u168 = u165.Templates.FoeRow:Clone();
    u168.Name = "Foe" .. u166;
    u168.LayoutOrder = u166;
    u168.Parent = u165.Pages.Foes.Rows.List;

    for _, v in { "Force", "Effect", "Kill", "Unforce" } do
        u165:Attach(u168[v], { u168[v].Frame }, {
            Scale = 1.05
        });
    end;

    u168.Force.Activated:Connect(function() -- Line: 800
        -- upvalues: u168 (ref), u165 (copy), u166 (copy)
        local Attribute = u168:GetAttribute("Actions");
        local v169 = {};

        for _, v in Attribute and string.split(Attribute, ",") or {} do
            if v ~= "" then
                local v170 = {
                    Label = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                    Value = v
                };
                table.insert(v169, v170);
            end;
        end;

        if #v169 ~= 0 then
            u165:OpenPicker("Force a move", v169, function(p171) -- Line: 814
                -- upvalues: u165 (ref), u166 (ref)
                u165:Send("ForceMove", u166, p171.Value);
            end);

            return;
        end;

        u165.Fx:Play("Denied");
        u165:Toast("This foe has no moves");
    end);
    u168.Effect.Activated:Connect(function() -- Line: 818
        -- upvalues: u165 (copy), u166 (copy)
        local v172 = {};

        for _, v in u165.Catalog.Effects do
            local v173 = {
                Side = "3 turns",
                Label = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                Value = v
            };
            table.insert(v172, v173);
        end;

        u165:OpenPicker("Put an effect on", v172, function(p174) -- Line: 823
            -- upvalues: u165 (ref), u166 (ref)
            u165:Send("EnemyEffect", u166, p174.Value, 3);
        end);
    end);
    u168.Kill.Activated:Connect(function() -- Line: 827
        -- upvalues: u165 (copy), u166 (copy)
        u165:Send("KillEnemy", u166);
    end);
    u168.Unforce.Activated:Connect(function() -- Line: 830
        -- upvalues: u165 (copy), u166 (copy)
        u165:Send("ClearForce", u166);
    end);
    local v175 = not u165.PlayerMode;

    for _, v in { "Level", "Elite", "Cleanse", "Hold", "Stats" } do
        u168[v].Visible = v175;
        u165:Attach(u168[v], { u168[v].Frame }, {
            Scale = 1.05
        });
    end;

    u168.Stats.Activated:Connect(function() -- Line: 838
        -- upvalues: u165 (copy), u166 (copy)
        u165:OpenStats("Foe", u166);
    end);
    u168.Size = UDim2.fromOffset(u168.Size.X.Offset, v175 and 150 or 112);
    u168.Level.Activated:Connect(function() -- Line: 842
        -- upvalues: u165 (copy), u166 (copy), u168 (ref)
        local v176 = {};

        for i = 1, 60 do
            table.insert(v176, {
                Label = "Level " .. i,
                Value = i
            });
            local _ = i;
        end;

        u165:OpenPicker("Set level", v176, function(p177) -- Line: 847
            -- upvalues: u165 (ref), u166 (ref)
            u165:Send("SetEnemyLevel", u166, p177.Value);
        end, u168:GetAttribute("Level"));
    end);
    u168.Elite.Activated:Connect(function() -- Line: 851
        -- upvalues: u165 (copy), u166 (copy)
        local v178 = {};

        for _, v in u165.Catalog.Variants or {} do
            local v179 = {
                Label = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                Value = v
            };
            table.insert(v178, v179);
        end;

        u165:OpenPicker("Make elite", v178, function(p180) -- Line: 856
            -- upvalues: u165 (ref), u166 (ref)
            u165:Send("EnemyElite", u166, p180.Value);
        end);
    end);
    u168.Cleanse.Activated:Connect(function() -- Line: 860
        -- upvalues: u165 (copy), u166 (copy)
        u165:Send("CleanseEnemy", u166);
    end);
    u168.Hold.Activated:Connect(function() -- Line: 863
        -- upvalues: u165 (copy), u166 (copy), u168 (ref)
        u165:Send("HoldEnemy", u166, u168:GetAttribute("Hold") ~= true);
    end);
    local Box = u168.Health.Box;
    Box.Focused:Connect(function() -- Line: 867
        -- upvalues: u168 (ref)
        u168:SetAttribute("Editing", true);
    end);
    Box.FocusLost:Connect(function(p181) -- Line: 870
        -- upvalues: u168 (ref), Box (copy), u165 (copy), u166 (copy)
        u168:SetAttribute("Editing", false);
        local v182 = Box.Text:gsub("[^%d%.]", "");
        local v183 = tonumber(v182);

        if p181 and v183 then
            u165:Send("EnemyHealth", u166, v183);
        end;
    end);
    u165.FoeRows[u166] = u168;

    return u168;
end;

function u8.SetupHero(u184) -- Line: 881
    local Hero = u184.Pages.Hero;
    u184:Attach(Hero.Class, { Hero.Class.Frame });

    for _, v in { "RefillHealth", "RefillMana", "RefillRage" } do
        u184:Attach(Hero[v], { Hero[v].Frame });
    end;

    local Level = Hero.Level;

    for _, v in { "Minus", "Plus", "PlusFive" } do
        u184:Attach(Level[v], { Level[v].Frame }, {
            Scale = 1.08
        });
    end;

    Level.Minus:SetAttribute("Disabled", true);
    Level.Plus.Activated:Connect(function() -- Line: 892
        -- upvalues: u184 (copy)
        local v185 = u184.State and u184.State.Hero;

        if v185 then
            u184:Send("SetLevel", v185.Level + 1);
        end;
    end);
    Level.PlusFive.Activated:Connect(function() -- Line: 898
        -- upvalues: u184 (copy)
        local v186 = u184.State and u184.State.Hero;

        if v186 then
            u184:Send("SetLevel", (math.min(v186.Level + 5, 60)));
        end;
    end);
    u184:BindSwitch(Hero.God, "God");
    u184:BindSwitch(Hero.Free, "Free");
    Hero.RefillHealth.Activated:Connect(function() -- Line: 906
        -- upvalues: u184 (copy)
        u184:Send("Refill", "Health");
    end);
    Hero.RefillMana.Activated:Connect(function() -- Line: 909
        -- upvalues: u184 (copy)
        u184:Send("Refill", "Mana");
    end);
    Hero.RefillRage.Activated:Connect(function() -- Line: 912
        -- upvalues: u184 (copy)
        u184:Send("Refill", "Rage");
    end);
    local WatchRow = Hero.WatchRow;

    for _, child in WatchRow:GetChildren() do
        if child:IsA("GuiButton") then
            u184:Attach(child, { child.Frame });
        end;
    end;

    WatchRow.Revive.Activated:Connect(function() -- Line: 921
        -- upvalues: u184 (copy)
        u184:Send("HeroRevive");
    end);
    WatchRow.SetHealth.Activated:Connect(function() -- Line: 924
        -- upvalues: u184 (copy)
        u184:OpenPicker("Set HP", { {
                Label = "Full",
                Value = 100
            }, {
                Label = "75%",
                Value = 75
            }, {
                Label = "50%",
                Value = 50
            }, {
                Label = "25%",
                Value = 25
            }, {
                Label = "1 HP",
                Value = 1
            } }, function(p187) -- Line: 932
            -- upvalues: u184 (ref)
            u184:Send("HeroHealth", p187.Value);
        end);
    end);
    WatchRow.Cleanse.Activated:Connect(function() -- Line: 936
        -- upvalues: u184 (copy)
        u184:Send("HeroCleanse");
    end);
    WatchRow.Gold.Activated:Connect(function() -- Line: 939
        -- upvalues: u184 (copy)
        u184:Send("HeroGold", 100);
    end);
    Hero.Class.Activated:Connect(function() -- Line: 942
        -- upvalues: u184 (copy)
        if u184.Watch then
            u184:PickTarget();

            return;
        end;

        local v188 = {};

        for _, v in u184.Catalog.Classes do
            local v189 = {
                Label = tostring(v.Name):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2"),
                Value = v.Name
            };
            table.insert(v188, v189);
        end;

        local function v191(p190) -- Line: 951
            -- upvalues: u184 (ref)
            u184:Send("SetClass", p190.Value);
        end;

        u184:OpenPicker("Class", v188, v191, u184.State and u184.State.Hero and u184.State.Hero.Class);
    end);
    Hero.Search.Box:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 956
        -- upvalues: u184 (copy)
        u184:RenderResults();
    end);
    u184:RenderResults();
end;

function u8.RenderResults(u192) -- Line: 962
    -- upvalues: Color3_fromRGB_ret7 (copy)
    local List = u192.Pages.Hero.Results.List;

    for _, child in List:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local v193 = string.lower(u192.Pages.Hero.Search.Box.Text):gsub("^%s+", ""):gsub("%s+$", "");

    if v193 == "" then
        u192.HeldKey = nil;
        u192:RenderHeld();

        return;
    end;

    u192.HeldKey = false;
    local v194 = 0;

    for _, v in u192.Index do
        if string.find(v.Search, v193, 1, true) then
            v194 = v194 + 1;
            local u195 = u192:OptionRow(List, {
                Label = v.Label,
                Tag = v.Tag,
                Side = v.Side
            }, v194);
            u195.Activated:Connect(function() -- Line: 982
                -- upvalues: v (copy), u192 (copy), u195 (copy), Color3_fromRGB_ret7 (ref)
                local v196;

                if v.Kind == "Move" then
                    v196 = u192:Send("GiveAction", v.Id);
                elseif v.Kind == "Boon" then
                    v196 = u192:Send("GrantBoon", v.Id);
                elseif v.Kind == "Gear" then
                    v196 = u192:Send("GiveGear", v.Id);
                else
                    v196 = u192:Send("HeroEffect", v.Id, 3);
                end;

                if v196 then
                    u195.Side.Text = "given";
                    u195.Side.TextColor3 = Color3_fromRGB_ret7;
                end;
            end);

            if v194 >= 60 then
                break;
            end;
        end;
    end;
end;

function u8.SetupLog(u197) -- Line: 1005
    local Log = u197.Pages.Log;

    for _, v in { "All", "Hits", "Effects", "Orders" } do
        local v198 = Log.Filters[v];
        u197:Attach(v198, { v198.Frame }, {
            Scale = 1.05
        });
        v198.Activated:Connect(function() -- Line: 1010
            -- upvalues: u197 (copy), v (copy)
            u197.Fx:Play("Tick");
            u197.Filter = v;
            u197:RenderFilters();
        end);
    end;

    u197:Attach(Log.Clear, { Log.Clear.Frame });
    Log.Clear.Activated:Connect(function() -- Line: 1017
        -- upvalues: u197 (copy)
        u197:Send("ClearLog");

        for _, v in u197.Lines do
            v.Label:Destroy();
        end;

        table.clear(u197.Lines);
    end);
    u197:RenderFilters();
end;

function u8.RenderFilters(p199) -- Line: 1027
    -- upvalues: u2 (copy)
    local Log = p199.Pages.Log;

    for _, v in { "All", "Hits", "Effects", "Orders" } do
        p199:Plate(Log.Filters[v], v == p199.Filter);
    end;

    local v200 = u2[p199.Filter];

    for _, v in p199.Lines do
        v.Label.Visible = v200[v.Kind] == true;
    end;
end;

function u8.AddLines(p201, p202) -- Line: 1038
    -- upvalues: u2 (copy), u1 (copy), Color3_fromRGB_ret3 (copy)
    local List = p201.Pages.Log.Lines.List;
    local v203 = List.CanvasPosition.Y + List.AbsoluteWindowSize.Y >= List.AbsoluteCanvasSize.Y - 24;
    local v204 = u2[p201.Filter];

    for _, v in p202 do
        local v205 = p201.Templates.Line:Clone();
        v205.RichText = false;
        v205.Text = v.Text;
        v205.TextColor3 = u1[v.Kind] or Color3_fromRGB_ret3;
        v205.LayoutOrder = v.Seq;
        v205.Visible = v204[v.Kind] == true;
        v205.Parent = List;
        table.insert(p201.Lines, {
            Label = v205,
            Kind = v.Kind
        });
        p201.LogSeq = math.max(p201.LogSeq, v.Seq);
    end;

    while #p201.Lines > 150 do
        table.remove(p201.Lines, 1).Label:Destroy();
    end;

    if v203 then
        task.defer(function() -- Line: 1057
            -- upvalues: List (copy)
            List.CanvasPosition = Vector2.new(0, (math.max(List.AbsoluteCanvasSize.Y - List.AbsoluteWindowSize.Y, 0)));
        end);
    end;
end;

function u8.SetupPicker(u206) -- Line: 1063
    local Picker = u206.Picker;
    u206:Attach(Picker.Back, { Picker.Back.Frame });
    Picker.Back.Activated:Connect(function() -- Line: 1066
        -- upvalues: u206 (copy)
        u206:ClosePicker();
    end);
    Picker.Search.Box:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1069
        -- upvalues: u206 (copy)
        if u206.PickerData then
            u206:RefreshPicker(u206.PickerData.Options);
        end;
    end);
end;

function u8.OptionRow(p207, p208, u209, p210) -- Line: 1076
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy)
    local u211 = p207.Templates.Option:Clone();
    u211.LayoutOrder = p210;
    u211.Label.Text = u209.Label;
    u211.Tag.Text = u209.Tag or "";
    u211.Side.Text = u209.Side or "";

    if u209.Tag and u209.Tag ~= "" then
        u211.Label.Position = UDim2.fromOffset(92, 0);
        u211.Label.Size = UDim2.fromOffset(240, 36);
    end;

    if u209.On then
        u211.Label.TextColor3 = Color3_fromRGB_ret5;
        u211.Tag.TextColor3 = Color3_fromRGB_ret;
        u211.BackgroundTransparency = 0.9;
    end;

    u211.Parent = p208;
    p207.Fx:Attach(u211, {
        Scale = 1.01,
        Press = 0.98,
        FlashFrom = 0.8,

        OnHover = function(p212) -- Line: 1092, Name: OnHover
            -- upvalues: u211 (copy), u209 (copy)
            u211.BackgroundTransparency = p212 and 0.86 or (u209.On and 0.9 or 1);
        end
    });

    return u211;
end;

function u8.OpenPicker(p213, p214, p215, p216, p217, p218) -- Line: 1098
    local Picker = p213.Picker;
    Picker.Title.Text = p214;
    Picker.Search.Box.Text = "";

    for _, v in p215 do
        if p217 ~= nil and v.Value == p217 then
            v.On = true;
        end;
    end;

    p213.PickerData = {
        Options = p215,
        OnPick = p216,
        Stay = p218
    };
    Picker.Visible = true;
    p213.Fx:Play("EventPage");
    p213:RefreshPicker(p215);
end;

function u8.RefreshPicker(u219, p220) -- Line: 1113
    local PickerData = u219.PickerData;

    if not PickerData then
        return;
    end;

    PickerData.Options = p220;
    local List = u219.Picker.Options.List;

    for _, child in List:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local string_lower_ret = string.lower(u219.Picker.Search.Box.Text);
    local v221 = 0;

    for _, v in p220 do
        if string_lower_ret == "" or string.find(string.lower(v.Label .. " " .. tostring(v.Value)), string_lower_ret, 1, true) then
            v221 = v221 + 1;
            u219:OptionRow(List, v, v221).Activated:Connect(function() -- Line: 1129
                -- upvalues: PickerData (copy), v (copy), u219 (copy)
                PickerData.OnPick(v);

                if not PickerData.Stay then
                    u219:ClosePicker();
                end;
            end);
        end;
    end;
end;

function u8.SetupStats(u222) -- Line: 1139
    local StatSheet = u222.Dock:FindFirstChild("StatSheet");
    u222.Sheet = StatSheet;
    u222.StatLines = {};

    if not StatSheet then
        return;
    end;

    StatSheet.Visible = false;

    for _, v in { "Reset", "Close" } do
        u222:Attach(StatSheet[v], { StatSheet[v].Frame });
    end;

    StatSheet.Close.Activated:Connect(function() -- Line: 1148
        -- upvalues: u222 (copy)
        u222:CloseStats();
    end);
    StatSheet.Reset.Activated:Connect(function() -- Line: 1151
        -- upvalues: u222 (copy)
        local StatTarget = u222.StatTarget;

        if StatTarget then
            u222:Send("ResetStats", StatTarget.Side, StatTarget.Key);
        end;
    end);
end;

function u8.OpenStats(p223, p224, p225) -- Line: 1159
    if not p223.Sheet then
        return;
    end;

    local StatTarget = p223.StatTarget;

    if StatTarget and (StatTarget.Side == p224 and (StatTarget.Key == p225 and p223.Sheet.Visible)) then
        p223:CloseStats();

        return;
    end;

    p223.StatTarget = {
        Side = p224,
        Key = p225
    };
    task.spawn(p223.RefreshStats, p223);
end;

function u8.CloseStats(p226) -- Line: 1170
    p226.StatTarget = nil;

    if p226.Sheet then
        p226.Sheet.Visible = false;
    end;
end;

function u8.StatLine(u227, u228) -- Line: 1177
    local v229 = u227.StatLines[u228.Key];

    if v229 then
        return v229;
    end;

    local u230 = u227.Templates.StatLine:Clone();
    u230.Name = u228.Key;
    u230.Parent = u227.Sheet.Lines;
    local Box = u230.Value.Box;
    Box.Focused:Connect(function() -- Line: 1184
        -- upvalues: u230 (ref)
        u230:SetAttribute("Editing", true);
    end);
    Box.FocusLost:Connect(function(p231) -- Line: 1187
        -- upvalues: u230 (ref), u227 (copy), Box (copy), u228 (copy)
        u230:SetAttribute("Editing", false);
        local StatTarget = u227.StatTarget;
        local v232 = Box.Text:gsub("[^%d%.%-]", "");
        local v233 = tonumber(v232);

        if p231 and (v233 and StatTarget) then
            u227:Send("SetStat", StatTarget.Side, StatTarget.Key, u228.Key, v233);
        end;

        task.spawn(u227.RefreshStats, u227);
    end);
    u227.StatLines[u228.Key] = u230;

    return u230;
end;

function u8.RefreshStats(p234) -- Line: 1200
    -- upvalues: u3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    local StatTarget = p234.StatTarget;

    if not (StatTarget and p234.Sheet) then
        return;
    end;

    local v235, v236 = p234:Ask("GetStats", StatTarget.Side, StatTarget.Key);

    if p234.StatTarget ~= StatTarget then
        return;
    end;

    if not v235 or type(v236) ~= "table" then
        p234:CloseStats();

        return;
    end;

    local Sheet = p234.Sheet;
    Sheet.Num.Text = StatTarget.Side == "Foe" and (u3[StatTarget.Key] or (tostring(StatTarget.Key) or "A")) or "A";
    Sheet.Title.Text = v236.Name or "?";
    local v237 = string.upper(StatTarget.Side) .. "  ·  LV " .. tostring(v236.Level or 1);

    if v236.Variant then
        v237 = v237 .. "  ·  " .. string.upper((tostring(v236.Variant):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2")));
    end;

    Sheet.Sub.Text = v237;

    for i, v in v236.Stats or {} do
        local v238 = p234:StatLine(v);
        v238.LayoutOrder = i;
        local v239 = math.abs((v.Now or 0) - (v.Base or 0)) > 0.001;
        v238.Mark.Visible = v239;
        v238.Label.Text = v.Label;
        v238.Label.TextColor3 = v239 and Color3_fromRGB_ret or Color3_fromRGB_ret3;
        local Base = v238.Base;
        local v240 = tonumber(v.Base) or 0;
        local v241 = v240 - math.round(v240);
        local v242;

        if math.abs(v241) < 0.05 then
            local math_round_ret = math.round(v240);
            v242 = tostring(math_round_ret);
        else
            v242 = string.format("%.1f", v240);
        end;

        Base.Text = v242;

        if not v238:GetAttribute("Editing") then
            local Box = v238.Value.Box;
            local v243 = tonumber(v.Now) or 0;
            local v244 = v243 - math.round(v243);
            local v245;

            if math.abs(v244) < 0.05 then
                local math_round_ret = math.round(v243);
                v245 = tostring(math_round_ret);
            else
                v245 = string.format("%.1f", v243);
            end;

            Box.Text = v245;
        end;

        v238.Value.Box.TextColor3 = v239 and Color3_fromRGB_ret or Color3_fromRGB_ret3;
    end;

    Sheet.Visible = true;
end;

function u8.ClosePicker(p246) -- Line: 1233
    p246.PickerData = nil;
    p246.Picker.Visible = false;
end;

function u8.Poll(u247) -- Line: 1238
    if u247.Polling then
        return;
    end;

    u247.Polling = true;
    local success, result = pcall(function() -- Line: 1241
        -- upvalues: u247 (copy)
        local v248, v249 = u247:Ask("GetState");

        if v248 and type(v249) == "table" then
            u247.State = v249;
            local v250 = v249.Hero and v249.Hero.Class;

            if v250 and u247.CatalogClass ~= v250 then
                local v251 = u247.CatalogClass == nil;
                u247.CatalogClass = v250;

                if not v251 and u247.PlayerMode then
                    local v252, v253 = u247:Ask("GetCatalog");

                    if v252 and type(v253) == "table" then
                        u247.Catalog = v253;
                        u247:BuildIndex();
                        u247.BoonKey = nil;
                    end;
                end;
            end;

            if (v249.LogSeq or 0) > u247.LogSeq then
                local v254, v255 = u247:Ask("GetLog", u247.LogSeq);

                if v254 and type(v255) == "table" then
                    u247:AddLines(v255);
                end;
            end;

            u247:Render(v249);

            if u247.StatTarget then
                u247:RefreshStats();
            end;
        end;
    end);

    if not success then
        warn("[Practice] " .. tostring(result));
    end;

    u247.Polling = false;
end;

function u8.Render(p256, p257) -- Line: 1276
    -- upvalues: Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret14 (copy)
    local Config = p257.Config;
    local Quick = p256.Quick;
    Quick.God.Lamp.ImageColor3 = Config.God and Color3_fromRGB_ret7 or Color3_fromRGB_ret14;
    Quick.Idle.Lamp.ImageColor3 = not Config.EnemiesAct and Color3_fromRGB_ret7 or Color3_fromRGB_ret14;
    Quick.Free.Lamp.ImageColor3 = Config.Free and Color3_fromRGB_ret7 or Color3_fromRGB_ret14;
    Quick.Speed.Lamp.ImageColor3 = (p257.Speed or 1) > 1 and Color3_fromRGB_ret7 or Color3_fromRGB_ret14;
    local v258;

    if p257.Watch then
        v258 = p257.InFight and "In a fight" or "Between fights";
    else
        v258 = p257.InFight and ("Fight " .. p257.Round or "Between fights") or "Between fights";
    end;

    p256.Panel.Header.Round.Text = v258;

    if p256.Tab == "Fight" then
        p256:RenderFight(p257);

        return;
    end;

    if p256.Tab == "Foes" then
        p256:RenderFoes(p257);

        return;
    end;

    if p256.Tab == "Allies" then
        p256:RenderAllies(p257);

        return;
    end;

    if p256.Tab == "Hero" then
        p256:RenderHero(p257);

        return;
    end;

    if p256.Tab == "Boons" then
        p256:RenderBoons(false);

        return;
    end;

    p256:RenderLog(p257);
end;

function u8.RenderFight(p259, p260) -- Line: 1299
    -- upvalues: Font_new_ret (copy), Font_new_ret2 (copy)
    local Config = p260.Config;
    local Fight = p259.Pages.Fight;
    local v261 = Config.Encounter == "Practice";
    Fight.Encounter.Label.Text = v261 and "Custom roster" or tostring(Config.Encounter):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
    Fight.Map.Label.Text = tostring(Config.Map):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
    Fight.Weather.Label.Text = tostring(Config.Weather):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
    Fight.Variant.Label.Text = tostring(Config.Variant):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
    Fight.Vows.Label.Text = "Dread " .. p259:VowDread(Config.Vows);
    Fight.Level.Value.Text = Config.EnemyLevel > 0 and (tostring(Config.EnemyLevel) or "Auto") or "Auto";
    Fight.Level.Value.TextSize = Config.EnemyLevel > 0 and 30 or 20;
    Fight.Level.Value.FontFace = Config.EnemyLevel > 0 and Font_new_ret or Font_new_ret2;
    Fight.Level.Minus:SetAttribute("Disabled", Config.EnemyLevel <= 0);
    p259:Plate(Fight.Time.Day, Config.Time ~= "Night");
    p259:Plate(Fight.Time.Night, Config.Time == "Night");

    for _, v in { "EnemiesAct", "Domains", "HealBetween", "AutoNext" } do
        p259:SetSwitch(Fight[v], Config[v] == true);
    end;

    local v262 = (v261 and "c:" or "e:") .. table.concat(Config.Roster, ",");

    if v262 ~= p259.RosterKey then
        p259.RosterKey = v262;
        p259:RenderRoster(Config.Roster, v261);
    end;
end;

function u8.RenderRoster(u263, p264, p265) -- Line: 1324
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy)
    local Items = u263.Pages.Fight.Roster.Items;

    for _, child in Items:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    for i, v in p264 do
        local v266 = u263.Templates.Pill:Clone();
        v266.LayoutOrder = i;
        v266.Label.Text = v .. "  ×";
        v266.Label.TextColor3 = p265 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
        v266.Parent = Items;
        u263:Attach(v266, { v266.Frame }, {
            Scale = 1.05
        });
        v266.Activated:Connect(function() -- Line: 1338
            -- upvalues: u263 (copy), i (copy)
            local table_clone_ret = table.clone(u263.State and u263.State.Config.Roster or {});
            table.remove(table_clone_ret, i);
            u263:Ask("SetConfig", "Encounter", "Practice");
            u263:Send("SetRoster", table_clone_ret);
        end);
    end;

    if #p264 < 4 then
        local v267 = u263.Templates.Pill:Clone();
        v267.Name = "Add";
        v267.LayoutOrder = 99;
        v267.Label.Text = "+ Add foe";
        v267.Label.TextColor3 = Color3_fromRGB_ret;
        local Frame = v267.Frame;
        local Color3_fromRGB_ret18 = Color3.fromRGB(138, 106, 58);
        Frame:SetAttribute("Base", Color3_fromRGB_ret18);
        Frame.ImageColor3 = Color3_fromRGB_ret18;
        v267.Parent = Items;
        u263:Attach(v267, { v267.Frame }, {
            Scale = 1.05
        });
        v267.Activated:Connect(function() -- Line: 1355
            -- upvalues: u263 (copy)
            u263:OpenPicker("Add to the roster", u263:EnemyOptions(), function(p268) -- Line: 1356
                -- upvalues: u263 (ref)
                local table_clone_ret = table.clone(u263.State and u263.State.Config.Roster or {});

                if #table_clone_ret >= 4 then
                    return;
                end;

                table.insert(table_clone_ret, p268.Value);
                u263:Ask("SetConfig", "Encounter", "Practice");
                u263:Send("SetRoster", table_clone_ret);
            end);
        end);
    end;
end;

function u8.RenderFoes(p269, p270) -- Line: 1368
    -- upvalues: u3 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy)
    local Foes = p269.Pages.Foes;
    local v271 = {};

    for _, v in p270.Enemies do
        v271[v.Slot] = true;
        local v272 = p269:FoeRow(v.Slot);
        v272.Num.Text = u3[v.Slot] or tostring(v.Slot);
        v272.Title.Text = v.Name .. (v.Level and ("  ·  Lv " .. v.Level or "") or "");
        v272:SetAttribute("Actions", table.concat(v.Actions, ","));
        v272:SetAttribute("Level", v.Level);
        v272:SetAttribute("Hold", v.Hold == true);
        v272.Hold.Label.Text = v.Hold and "Release" or "Hold";
        v272.Elite:SetAttribute("Disabled", v.Variant ~= nil);
        v272.Elite.Label.TextTransparency = v.Variant and 0.55 or 0;

        if not v272:GetAttribute("Editing") then
            local Box = v272.Health.Box;
            local v273 = tonumber(v.Health) or 0;
            local v274 = v273 - math.round(v273);
            local v275;

            if math.abs(v274) < 0.05 then
                local math_round_ret = math.round(v273);
                v275 = tostring(math_round_ret);
            else
                v275 = string.format("%.1f", v273);
            end;

            local v276 = tonumber(v.Max) or 0;
            local v277 = v276 - math.round(v276);
            local v278;

            if math.abs(v277) < 0.05 then
                local math_round_ret = math.round(v276);
                v278 = tostring(math_round_ret);
            else
                v278 = string.format("%.1f", v276);
            end;

            Box.Text = v275 .. " / " .. v278;
        end;

        local v279 = v.Max > 0 and (math.clamp(v.Health / v.Max, 0, 1) or 0) or 0;
        v272.Bar.Fill.Size = UDim2.fromScale(v279, 1);
        v272.Bar.Fill.BackgroundColor3 = v.Name == p269.Catalog.Dummy and Color3_fromRGB_ret16 or Color3_fromRGB_ret15;
        local v280 = {};

        if v.Acting then
            table.insert(v280, "acting now");
        end;

        if v.Hold then
            table.insert(v280, "held");
        end;

        local v281;

        if #v.Queued > 0 then
            v281 = v;
            local v282 = {};

            for _, v2 in v.Queued do
                local v283 = tostring(v2):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
                table.insert(v282, v283);
            end;

            local v284 = "next: " .. table.concat(v282, ", ");
            table.insert(v280, v284);
        else
            v281 = v;
        end;

        for _, v2 in v281.Effects do
            local v285 = tostring(v2.Name):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
            table.insert(v280, v285 .. (v2.Turns and " " .. v2.Turns or ""));
        end;

        if v281.Variant then
            local v286 = tostring(v281.Variant):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
            table.insert(v280, v286);
        end;

        v272.Note.Text = #v280 > 0 and table.concat(v280, "  ·  ") or (#v281.Actions == 0 and "never acts" or "");
        v272.Note.TextColor3 = #v281.Queued > 0 and Color3_fromRGB_ret or Color3_fromRGB_ret4;
        v272.Unforce.Visible = #v281.Queued > 0;

        if v272.Stats.Visible then
            local StatTarget = p269.StatTarget;

            if StatTarget then
                if p269.StatTarget.Side == "Foe" then
                    StatTarget = p269.StatTarget.Key == v281.Slot;
                else
                    StatTarget = false;
                end;
            end;

            p269:Plate(v272.Stats, StatTarget == true);
        end;
    end;

    for i, v in p269.FoeRows do
        if not v271[i] then
            v:Destroy();
            p269.FoeRows[i] = nil;
        end;
    end;

    Foes.Count.Text = #p270.Enemies .. " STANDING";
    Foes.Empty.Visible = #p270.Enemies == 0;
end;

function u8.RenderHero(p287, p288) -- Line: 1426
    local Hero = p287.Pages.Hero;
    local Hero2 = p288.Hero;
    local Config = p288.Config;
    p287:SetSwitch(Hero.God, Config.God == true);
    p287:SetSwitch(Hero.Free, Config.Free == true);

    if not Hero2 then
        Hero.Vitals.Text = "No hero in the fight yet.";

        return;
    end;

    Hero.Class.Label.Text = p288.Watch and (p288.TargetName or "?") .. "  ·  " .. tostring(Hero2.Class):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2") or tostring(Hero2.Class):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
    Hero.Level.Value.Text = tostring(Hero2.Level);
    Hero.Level.Plus:SetAttribute("Disabled", Hero2.Level >= 60);
    Hero.Level.PlusFive:SetAttribute("Disabled", Hero2.Level >= 60);
    Hero.WatchRow.Revive:SetAttribute("Disabled", Hero2.Alive ~= false);
    Hero.WatchRow.Revive.Label.TextTransparency = Hero2.Alive == false and 0 or 0.55;
    local v289 = {};
    local v290 = tonumber(Hero2.Health) or 0;
    local v291 = v290 - math.round(v290);
    local v292;

    if math.abs(v291) < 0.05 then
        local math_round_ret = math.round(v290);
        v292 = tostring(math_round_ret);
    else
        v292 = string.format("%.1f", v290);
    end;

    local v293 = tonumber(Hero2.Max) or 0;
    local v294 = v293 - math.round(v293);
    local v295;

    if math.abs(v294) < 0.05 then
        local math_round_ret = math.round(v293);
        v295 = tostring(math_round_ret);
    else
        v295 = string.format("%.1f", v293);
    end;

    local v296 = tonumber(Hero2.Mana) or 0;
    local v297 = v296 - math.round(v296);
    local v298;

    if math.abs(v297) < 0.05 then
        local math_round_ret = math.round(v296);
        v298 = tostring(math_round_ret);
    else
        v298 = string.format("%.1f", v296);
    end;

    local v299 = tonumber(Hero2.MaxMana) or 0;
    local v300 = v299 - math.round(v299);
    local v301;

    if math.abs(v300) < 0.05 then
        local math_round_ret = math.round(v299);
        v301 = tostring(math_round_ret);
    else
        v301 = string.format("%.1f", v299);
    end;

    v289[1], v289[2] = "HP " .. v292 .. " / " .. v295, "Mana " .. v298 .. " / " .. v301;

    if (Hero2.Rage or 0) > 0 then
        local v302 = tonumber(Hero2.Rage) or 0;
        local v303 = v302 - math.round(v302);
        local v304;

        if math.abs(v303) < 0.05 then
            local math_round_ret = math.round(v302);
            v304 = tostring(math_round_ret);
        else
            v304 = string.format("%.1f", v302);
        end;

        table.insert(v289, "Rage " .. v304);
    end;

    if #Hero2.Boons > 0 then
        table.insert(v289, #Hero2.Boons .. (#Hero2.Boons == 1 and " boon" or " boons"));
    end;

    Hero.Vitals.Text = table.concat(v289, "   ·   ");
end;

function u8.RenderHeld(p305) -- Line: 1455
    for _, child in p305.Pages.Hero.Results.List:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;
end;

function u8.SetupBoons(u306) -- Line: 1465
    -- upvalues: u5 (copy), u7 (copy)
    local Boons = u306.Pages.Boons;
    u306.BoonPool = "Class";
    u306.BoonRarity = "Any";
    u306.BoonChips = {};

    for i, v in u5 do
        u306:BoonChip(Boons.Pools, "Pool", v, i);
    end;

    for i, v in u7 do
        u306:BoonChip(Boons.Rarities, "Rarity", v, i);
    end;

    Boons.Search.Box:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1476
        -- upvalues: u306 (copy)
        u306:RenderBoons(true);
    end);
end;

function u8.BoonChip(u307, p308, u309, u310, p311) -- Line: 1481
    -- upvalues: u6 (copy), u4 (copy)
    local v312 = u307.Templates.Pill:Clone();
    v312.Name = u310;
    v312.LayoutOrder = p311;
    v312.Label.RichText = true;
    v312.Label.TextSize = 15;
    v312.UIPadding.PaddingLeft = UDim.new(0, 10);
    v312.UIPadding.PaddingRight = UDim.new(0, 10);
    v312.Frame.Position = UDim2.new(0, -10, 0, 0);
    v312.Frame.Size = UDim2.new(1, 20, 1, 0);

    for _, v in { "Fill", "Flash" } do
        v312[v].Position = UDim2.new(0, -5, 0, 5);
        v312[v].Size = UDim2.new(1, 10, 1, -10);
    end;

    v312.Label.Text = u309 == "Pool" and u6[u310] or (u310 == "Any" and "Any rarity" or u310);

    if u309 == "Rarity" and u4[u310] then
        v312.Label.TextColor3 = u4[u310].Name;
    end;

    v312.Parent = p308;
    u307:Attach(v312, { v312.Frame }, {
        Scale = 1.05
    });
    v312.Activated:Connect(function() -- Line: 1501
        -- upvalues: u309 (copy), u307 (copy), u310 (copy)
        if u309 == "Pool" then
            u307.BoonPool = u310;
        else
            u307.BoonRarity = u310;
        end;

        u307.Fx:Play("Tick");
        u307:RenderBoons(true);
    end);
    u307.BoonChips[u309 .. u310] = v312;
end;

function u8.PlateChip(p313, p314, p315, p316) -- Line: 1513
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy)
    local Frame = p314.Frame;
    local v317 = p315 and Color3_fromRGB_ret or Color3_fromRGB_ret2;
    Frame:SetAttribute("Base", v317);
    Frame.ImageColor3 = v317;
    p314.Fill.BackgroundColor3 = p315 and Color3_fromRGB_ret8 or Color3_fromRGB_ret9;

    if not p316 then
        p314.Label.TextColor3 = p315 and Color3_fromRGB_ret5 or Color3_fromRGB_ret4;
    end;
end;

function u8.BoonInFilter(p318, p319, p320, p321, p322) -- Line: 1521
    if p320 == "All" then
        return true;
    end;

    if p320 == "Held" then
        return (p321[p319.Id] or 0) > 0;
    end;

    if p320 == "Bargain" then
        local v323;

        if p319.Bargain == true then
            v323 = true;
        else
            if type(p319.Pool) == "table" then
                return table.find(p319.Pool, "Bargain") ~= nil;
            end;

            v323 = p319.Pool == "Bargain";
        end;

        return v323;
    end;

    if p320 == "Shared" then
        if type(p319.Pool) == "table" then
            return table.find(p319.Pool, "Shared") ~= nil;
        end;

        return p319.Pool == "Shared";
    end;

    for _, v in p322 do
        local v324;

        if type(p319.Pool) == "table" then
            v324 = table.find(p319.Pool, v) ~= nil;
        else
            v324 = p319.Pool == v;
        end;

        if v324 then
            return true;
        end;
    end;

    return false;
end;

function u8.BoonSearchText(p325, p326) -- Line: 1532
    p325.BoonSearch = p325.BoonSearch or {};
    local v327 = p325.BoonSearch[p326.Id];

    if not v327 then
        local table_concat_ret = table.concat(p326.Tags or {}, " ");
        local v328 = type(p326.Pool) == "table" and table.concat(p326.Pool, " ") or tostring(p326.Pool);
        v327 = string.lower(table.concat({
            p326.Name or "",
            p326.Id or "",
            p326.Description or "",
            p326.Cost or "",
            table_concat_ret,
            v328,
            p326.Rarity or ""
        }, " "));
        p325.BoonSearch[p326.Id] = v327;
    end;

    return v327;
end;

function u8.RenderBoons(p329, p330) -- Line: 1544
    -- upvalues: ClassData (copy), BoonData (copy), u5 (copy), u4 (copy), u6 (copy), u7 (copy), Color3_fromRGB_ret4 (copy)
    local Boons = p329.Pages.Boons;
    local v331 = p329.State and p329.State.Hero;
    local u332 = {};
    local v333 = {};

    for _, v in v331 and (v331.Boons or {}) or {} do
        u332[v.Id] = v.Rank;
        table.insert(v333, v.Id .. ":" .. v.Rank);
    end;

    table.sort(v333);
    local v334 = v331 and v331.Class or "";
    local v335 = string.lower(Boons.Search.Box.Text):gsub("^%s+", ""):gsub("%s+$", "");
    local table_concat_ret = table.concat({
        p329.BoonPool,
        p329.BoonRarity,
        v335,
        v334
    }, "|");
    local v336 = table_concat_ret .. "|" .. table.concat(v333, ",");

    if not p330 and v336 == p329.BoonKey then
        return;
    end;

    p329.BoonKey = v336;
    local v337 = { v334 };
    local v338 = ClassData[v334];

    if type(v338) == "table" and type(v338.Parent) == "string" then
        table.insert(v337, v338.Parent);
    end;

    local v339 = {};
    local v340 = {};

    for _, v in p329.Catalog.Boons do
        if not v339[v.Id] then
            v339[v.Id] = true;
            table.insert(v340, v.Id);
        end;
    end;

    for i in u332 do
        if not v339[i] then
            v339[i] = true;
            table.insert(v340, i);
        end;
    end;

    local v341 = {};
    local v342 = {};

    for _, v in v340 do
        local v343 = BoonData.Get(v);

        if v343 and (p329.BoonRarity == "Any" or v343.Rarity == p329.BoonRarity) and (v335 == "" or string.find(p329:BoonSearchText(v343), v335, 1, true)) then
            for _, v2 in u5 do
                if p329:BoonInFilter(v343, v2, u332, v337) then
                    v341[v2] = (v341[v2] or 0) + 1;
                end;
            end;

            if p329:BoonInFilter(v343, p329.BoonPool, u332, v337) then
                table.insert(v342, v343);
            end;
        end;
    end;

    table.sort(v342, function(p344, p345) -- Line: 1594
        -- upvalues: u332 (copy), u4 (ref)
        local v346 = (u332[p344.Id] or 0) > 0;

        if v346 ~= ((u332[p345.Id] or 0) > 0) then
            return v346;
        end;

        local Order = (u4[p344.Rarity] or u4.Common).Order;
        local Order2 = (u4[p345.Rarity] or u4.Common).Order;

        if Order == Order2 then
            return (p344.Order or 0) < (p345.Order or 0);
        end;

        return Order < Order2;
    end);

    for _, v in u5 do
        local v347 = p329.BoonChips["Pool" .. v];
        local v348;

        if v == "Class" then
            v348 = v334 == "" and "Class" or (tostring(v334):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2") or "Class");
        else
            v348 = u6[v];
        end;

        v347.Label.Text = v348 .. "  <font color=\"#8a8272\">" .. (v341[v] or 0) .. "</font>";
        p329:PlateChip(v347, p329.BoonPool == v);
    end;

    for _, v in u7 do
        p329:PlateChip(p329.BoonChips["Rarity" .. v], p329.BoonRarity == v, v ~= "Any");
    end;

    Boons.Count.Text = #v342 .. (#v342 == 1 and " BOON" or " BOONS") .. (p329.PlayerMode and "  ·  ONLY BOONS YOU\'VE UNLOCKED" or "") .. "  ·  HELD FIRST";
    local List = Boons.Results.List;
    local v349 = {};

    for i, v in v342 do
        v349[v.Id] = true;
        local v350 = p329:BoonCard(v);
        v350.LayoutOrder = i;
        p329:FillBoonCard(v350, v, u332[v.Id] or 0);
    end;

    for i, v in p329.BoonCards do
        if not v349[i] then
            v:Destroy();
            p329.BoonCards[i] = nil;
        end;
    end;

    local Empty = List:FindFirstChild("Empty");

    if #v342 == 0 then
        if not Empty then
            local v351 = p329:OptionRow(List, {
                Label = "No boons match. Try another filter or search."
            }, 0);
            v351.Name = "Empty";
            v351.Label.TextColor3 = Color3_fromRGB_ret4;
            v351.Label.Size = UDim2.fromOffset(430, 36);
        end;
    elseif Empty then
        Empty:Destroy();
    end;

    if table_concat_ret ~= p329.BoonFilterKey then
        p329.BoonFilterKey = table_concat_ret;
        List.CanvasPosition = Vector2.zero;
    end;
end;

function u8.BoonCard(u352, p353) -- Line: 1643
    local v354 = u352.BoonCards[p353.Id];

    if v354 then
        return v354;
    end;

    local u355 = u352.Templates.BoonCard:Clone();
    u355.Name = p353.Id;
    u355.Parent = u352.Pages.Boons.Results.List;

    for _, v in { "Minus", "Plus", "Drop" } do
        u352:Attach(u355[v], { u355[v].Frame }, {
            Scale = 1.08
        });
    end;

    local Id = p353.Id;
    u355.Plus.Activated:Connect(function() -- Line: 1653
        -- upvalues: u355 (ref), u352 (copy), Id (copy)
        local v356 = u355:GetAttribute("Rank") or 0;

        if (u355:GetAttribute("Ranks") or 1) <= v356 then
            return;
        end;

        if v356 <= 0 then
            u352:Send("GrantBoon", Id);

            return;
        end;

        u352:Send("SetBoonRank", Id, v356 + 1);
    end);
    u355.Minus.Activated:Connect(function() -- Line: 1662
        -- upvalues: u355 (ref), u352 (copy), Id (copy)
        local v357 = u355:GetAttribute("Rank") or 0;

        if v357 > 0 then
            u352:Send("SetBoonRank", Id, v357 - 1);
        end;
    end);
    u355.Drop.Activated:Connect(function() -- Line: 1668
        -- upvalues: u352 (copy), Id (copy)
        u352:Send("RemoveBoon", Id);
    end);
    u352.BoonCards[Id] = u355;

    return u355;
end;

function u8.FillBoonCard(p358, p359, p360, p361) -- Line: 1675
    -- upvalues: u4 (copy), BoonData (copy), u3 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy)
    local v362 = p360.Bargain and u4.Bargain or (u4[p360.Rarity] or u4.Common);
    local v363 = p360.Ranks or 1;
    p359:SetAttribute("Rank", p361);
    p359:SetAttribute("Ranks", v363);
    p359.Well.ImageColor3 = v362.Frame;
    p359.Well.Icon.Image = p360.Icon or "";
    p359.Title.Text = p360.Name or p360.Id;
    p359.Title.TextColor3 = v362.Name;
    local v364 = {};

    for _, v in p360.Tags or {} do
        local v365 = tostring(v):gsub("(%l)(%u)", "%1 %2"):gsub("(%a)(%d)", "%1 %2");
        table.insert(v364, v365);
    end;

    local v366 = p360.Bargain and "Bargain" or (type(p360.Pool) == "table" and table.concat(p360.Pool, " / ") or tostring(p360.Pool));
    local v367 = v362.Label .. "  ·  " .. v366;

    if v366 == "Bargain" or v362.Label == v366 then
        v367 = v362.Label;
    end;

    if #v364 > 0 then
        v367 = v367 .. "  ·  " .. table.concat(v364, ", ");
    end;

    p359.Meta.Text = string.upper(v367);
    local v368, v369 = BoonData.Describe(p360.Id, (math.max(p361, 1)));
    local string_gsub_ret = string.gsub(v368, "([%+%-]?%d+%.?%d*%%?)", "<font color=\"" .. v362.Keyword .. "\">%1</font>");

    if v369 then
        string_gsub_ret = string_gsub_ret .. "  <font color=\"#ff8a7a\">" .. v369 .. "</font>";
    end;

    p359.Desc.Text = string_gsub_ret;
    local v370 = p361 > 0;
    p359.Rank.Text = (v370 and (u3[p361] or (tostring(p361) or "—")) or "—") .. " / " .. (u3[v363] or tostring(v363));
    p359.Rank.TextColor3 = v370 and Color3_fromRGB_ret5 or Color3_fromRGB_ret4;
    p359.Minus.Visible = v370;
    p359.Drop.Visible = v370;
    local v371 = v363 <= p361;
    p359.Plus:SetAttribute("Disabled", v371 or nil);
    p359.Plus.Label.TextTransparency = v371 and 0.6 or 0;

    if v370 then
        p359.Plus.Position = UDim2.fromOffset(382, 40);
        p359.Plus.Size = UDim2.fromOffset(32, 30);
        p359.Plus.Label.Text = "+";
        p359.Plus.Label.TextSize = 18;

        return;
    end;

    p359.Plus.Position = UDim2.fromOffset(346, 40);
    p359.Plus.Size = UDim2.fromOffset(106, 30);
    p359.Plus.Label.Text = "Take";
    p359.Plus.Label.TextSize = 16;
end;

function u8.RenderLog(p372, p373) -- Line: 1724
    local LastResult = p373.LastResult;
    local Log = p372.Pages.Log;

    if LastResult then
        Log.Last.Text = string.format("Last fight (%s): %d dealt · %d taken · %d rounds", LastResult.Verdict or (LastResult.Win and "won" or "lost"), LastResult.Dealt, LastResult.Taken, LastResult.Rounds);

        return;
    end;

    Log.Last.Text = string.format("This fight: %d dealt · %d taken", p373.Tally.Dealt, p373.Tally.Taken);
end;

return u8;
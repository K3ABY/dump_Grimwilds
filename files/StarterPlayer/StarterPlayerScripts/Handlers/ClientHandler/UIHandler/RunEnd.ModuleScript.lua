-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local Debris = game:GetService("Debris");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local HttpService = game:GetService("HttpService");
local ButtonFX = require(script.Parent.ButtonFX);
local ClassData = require(ReplicatedStorage.Data.ClassData);
local BannerData = require(ReplicatedStorage.Data.BannerData);
local BannerLook = require(ReplicatedStorage.Classes.BannerLook);
local LevelMark = require(ReplicatedStorage.Classes.LevelMark);
local ActionData = require(ReplicatedStorage.Data.ActionData);
local BoonData = require(ReplicatedStorage.Data.BoonData);
local BestiaryData = require(ReplicatedStorage.Data.BestiaryData);
local VowData = require(ReplicatedStorage.Data.VowData);
local MercData = require(ReplicatedStorage.Data.MercData);
local LocalPlayer = Players.LocalPlayer;
local u1 = {
    Helmet = "rbxassetid://94163020760467",
    Chest = "rbxassetid://12737420932",
    Boots = "rbxassetid://12737458831",
    Weapon = "rbxassetid://7485051715"
};
local u2 = {
    Common = Color3.fromRGB(233, 224, 204),
    Uncommon = Color3.fromRGB(127, 209, 140),
    Rare = Color3.fromRGB(113, 167, 239),
    Epic = Color3.fromRGB(192, 143, 240)
};
local u3 = {
    Fight = "rbxassetid://103676655072490",
    Event = "rbxassetid://117685425425769",
    Guardian = "rbxassetid://113373450895466",
    Boss = "rbxassetid://102250911968622",
    Death = "rbxassetid://73332552779430",
    Unknown = "rbxassetid://87218071160057",
    Warrior = "rbxassetid://88377271157318",
    Rogue = "rbxassetid://124063439011984",
    Wizard = "rbxassetid://100775698222714",
    Brawler = "rbxassetid://126336464098039",
    Seal = "rbxassetid://132864503011794"
};
local u4 = {
    Warrior = "rbxassetid://76093779754774",
    Rogue = "rbxassetid://90958542481438",
    Wizard = "rbxassetid://70683713052113",
    Brawler = "rbxassetid://87731437689523"
};
local Color3_fromRGB_ret = Color3.fromRGB(150, 128, 120);
local u5 = {
    Fallen = {
        Tag = "FELL HERE",
        Accent = Color3.fromRGB(255, 90, 60),
        Head = Color3.fromRGB(255, 150, 70),
        Core = Color3.fromRGB(255, 241, 214),
        Glow = Color3.fromRGB(255, 96, 56),
        Tint = Color3.new(1, 1, 1),
        TagColour = Color3.fromRGB(255, 123, 98),
        Shade = Color3.fromRGB(120, 18, 12),
        ShadeCurve = { { 0, 1 }, { 0.5, 1 }, { 1, 0.62 } }
    },
    Victory = {
        Tag = "CLEANSED",
        Accent = Color3.fromRGB(255, 206, 110),
        Head = Color3.fromRGB(255, 210, 110),
        Core = Color3.fromRGB(255, 246, 220),
        Glow = Color3.fromRGB(255, 200, 90),
        Tint = Color3.fromRGB(255, 214, 120),
        TagColour = Color3.fromRGB(255, 212, 121),
        Shade = Color3.fromRGB(255, 180, 80),
        ShadeCurve = { { 0, 0.72 }, { 0.5, 1 }, { 1, 1 } }
    },
    Retreat = {
        Tag = "TURNED BACK",
        Accent = Color3.fromRGB(150, 190, 240),
        Head = Color3.fromRGB(140, 180, 240),
        Core = Color3.fromRGB(230, 240, 255),
        Glow = Color3.fromRGB(120, 160, 230),
        Tint = Color3.fromRGB(160, 196, 245),
        TagColour = Color3.fromRGB(168, 196, 238),
        Shade = Color3.fromRGB(70, 100, 140),
        ShadeCurve = { { 0, 1 }, { 0.45, 0.8 }, { 1, 0.9 } }
    }
};
local u6 = { "first", "second", "third", "fourth", "fifth", "sixth", "seventh", "eighth", "ninth", "tenth" };
local u7 = { -2.2, 1.6, -1.2, 2 };
local Color3_fromRGB_ret2 = Color3.fromRGB(244, 234, 210);
local Color3_fromRGB_ret3 = Color3.fromRGB(200, 170, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(100, 100, 100);
local Color3_fromRGB_ret5 = Color3.fromRGB(70, 70, 70);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 212, 121);
local u8 = { {
        Label = "DAMAGE DEALT",
        Key = "Damage",
        Best = true
    }, {
        Label = "BIGGEST HIT",
        Key = "BiggestHit",
        Best = true
    }, {
        Label = "KILLING BLOWS",
        Key = "Kills",
        Best = true
    }, {
        Label = "CRITS",
        Key = "Crits",
        Best = true
    }, {
        Label = "HEALING DONE",
        Key = "Healing",
        Best = true
    }, {
        Label = "DAMAGE TAKEN",
        Key = "Taken",
        Best = true
    }, {
        Label = "HITS BLOCKED",
        Key = "Blocks",
        Best = true
    }, {
        Label = "HITS DODGED",
        Key = "Dodges",
        Best = true
    }, {
        Label = "TIMES FALLEN",
        Key = "Falls"
    }, {
        Label = "TURNS TAKEN",
        Key = "Turns",
        Best = true
    }, {
        Label = "POTIONS USED",
        Key = "Potions",
        Best = true
    }, {
        Label = "SIGNATURE MOVE",
        Key = "Signature"
    } };
local u9 = { {
        Key = "Damage",
        Text = "MOST DAMAGE"
    }, {
        Key = "Healing",
        Text = "MOST HEALING"
    }, {
        Key = "Taken",
        Text = "TANKED THE MOST"
    }, {
        Key = "Kills",
        Text = "MOST KILLS"
    }, {
        Key = "BiggestHit",
        Text = "BIGGEST HIT"
    } };
local u10 = {
    Common = {
        Frame = "rbxassetid://82025738330774",
        Accent = "rbxassetid://104468592586009",
        FrameTint = Color3.fromRGB(201, 192, 168),
        AccentTint = Color3.fromRGB(255, 240, 214),
        Name = Color3.fromRGB(242, 234, 215),
        Glow = Color3.fromRGB(232, 222, 196)
    },
    Rare = {
        Frame = "rbxassetid://83484403566214",
        Accent = "rbxassetid://81535363938831",
        FrameTint = Color3.fromRGB(232, 196, 112),
        AccentTint = Color3.fromRGB(255, 236, 170),
        Name = Color3.fromRGB(246, 220, 150),
        Glow = Color3.fromRGB(255, 214, 120)
    },
    Relic = {
        Frame = "rbxassetid://137258952855046",
        Accent = "rbxassetid://99883297806113",
        FrameTint = Color3.fromRGB(96, 190, 160),
        AccentTint = Color3.fromRGB(176, 246, 222),
        Name = Color3.fromRGB(176, 246, 222),
        Glow = Color3.fromRGB(150, 236, 206)
    },
    Legendary = {
        Frame = "rbxassetid://91545434917503",
        Accent = "rbxassetid://72720833442267",
        FrameTint = Color3.fromRGB(176, 150, 232),
        AccentTint = Color3.fromRGB(222, 206, 255),
        Name = Color3.fromRGB(214, 196, 255),
        Glow = Color3.fromRGB(190, 150, 255)
    },
    Bargain = {
        Frame = "rbxassetid://139824118193407",
        Accent = "rbxassetid://76295297706738",
        FrameTint = Color3.fromRGB(132, 124, 120),
        AccentTint = Color3.fromRGB(236, 60, 52),
        Name = Color3.fromRGB(255, 150, 138),
        Glow = Color3.fromRGB(236, 60, 52)
    }
};
local u11 = {
    Common = 1,
    Rare = 2,
    Relic = 3,
    Legendary = 4
};
local u12 = {
    Common = { "COMMON", "COMMONS" },
    Rare = { "RARE", "RARES" },
    Relic = { "RELIC", "RELICS" },
    Legendary = { "LEGENDARY", "LEGENDARIES" }
};
local Color3_fromRGB_ret7 = Color3.fromRGB(150, 142, 126);
local Color3_fromRGB_ret8 = Color3.fromRGB(196, 46, 34);
local Color3_fromRGB_ret9 = Color3.fromRGB(132, 112, 102);
local Color3_fromRGB_ret10 = Color3.fromRGB(232, 179, 166);
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 176, 122);
local Color3_fromRGB_ret12 = Color3.fromRGB(111, 104, 92);
local Color3_fromRGB_ret13 = Color3.fromRGB(201, 192, 168);
local u13 = { "I", "II", "III", "IV", "V" };
local u14 = {};
u14.__index = u14;
local u15 = {};

local function tween(p16, p17, p18, p19, p20, p21, p22, p23) -- Line: 135
    -- upvalues: TweenService (copy), u15 (copy)
    local v24 = TweenService:Create(p16, TweenInfo.new(p17, p19 or Enum.EasingStyle.Quad, p20 or Enum.EasingDirection.Out, p22 or 0, p23 or false, p21 or 0), p18);
    v24:Play();

    if p22 == -1 then
        table.insert(u15, v24);
    end;

    return v24;
end;

local function stopLoops() -- Line: 145
    -- upvalues: u15 (copy)
    for _, v in u15 do
        v:Cancel();
    end;

    table.clear(u15);
end;

local function nth(p25) -- Line: 152
    local v26 = p25 % 100;

    return p25 .. (v26 >= 11 and v26 <= 13 and "th" or (({ "st", "nd", "rd" })[p25 % 10] or "th"));
end;

local function ordinal(p27) -- Line: 158
    -- upvalues: u6 (copy)
    local v28 = u6[p27];

    if not v28 then
        local v29 = p27 % 100;
        v28 = p27 .. (v29 >= 11 and v29 <= 13 and "th" or (({ "st", "nd", "rd" })[p27 % 10] or "th"));
    end;

    return v28;
end;

local function capital(p30) -- Line: 162
    return string.gsub(p30, "^%l", string.upper);
end;

local function titleCase(p31) -- Line: 166
    local u32 = {
        is = true,
        of = true,
        the = true,
        a = true,
        ["in"] = true
    };
    local u33 = 0;

    return string.gsub(string.lower(p31), "%a+", function(p34) -- Line: 169
        -- upvalues: u33 (ref), u32 (copy)
        u33 = u33 + 1;

        if u33 > 1 and u32[p34] then
            return p34;
        end;

        return string.gsub(p34, "^%l", string.upper);
    end);
end;

local function joinList(p35) -- Line: 178
    return #p35 <= 1 and (p35[1] or "") or table.concat(p35, ", ", 1, #p35 - 1) .. " and " .. p35[#p35];
end;

local function commas(p36) -- Line: 185
    local math_floor_ret = math.floor(p36 or 0);
    local v37 = tostring(math_floor_ret);
    local string_reverse_ret = string.reverse(string.gsub(string.reverse(v37), "(%d%d%d)", "%1,"));

    return string.gsub(string_reverse_ret, "^,", "");
end;

local function actionName(p38) -- Line: 191
    -- upvalues: ActionData (copy)
    local v39;

    if p38 then
        v39 = ActionData[p38];
    else
        v39 = p38;
    end;

    return v39 and v39.Name or (p38 or "None");
end;

local function splitFeat(p40) -- Line: 196
    local v41 = {};

    for i in string.gmatch(string.gsub(p40, " and ", ", "), "[^,]+") do
        local string_gsub_ret = string.gsub(i, "^%s+", "");
        local string_gsub_ret2 = string.gsub(string_gsub_ret, "%s+$", "");
        local string_gsub_ret3 = string.gsub(string_gsub_ret2, "^a ", "");
        local string_gsub_ret4 = string.gsub(string_gsub_ret3, "^the ", "");

        if string_gsub_ret4 ~= "" then
            local string_gsub_ret5 = string.gsub(string_gsub_ret4, "^%l", string.upper);
            table.insert(v41, string_gsub_ret5);
        end;
    end;

    return v41;
end;

function u14.new(p42) -- Line: 210
    -- upvalues: u14 (copy), ButtonFX (copy)
    local u43 = setmetatable({}, u14);
    u43.UIHandler = p42;
    u43.Root = p42.MainUI.UI.RunEnd;
    u43.Stage = u43.Root.Stage;
    u43.Shake = u43.Stage.Shake;
    u43.Templates = u43.Root.Templates;
    u43.Sounds = u43.Root.Sounds;
    u43.FX = ButtonFX.new(u43.Root.ButtonSounds);
    local LobbyButton = u43.Shake.LobbyHolder.LobbyButton;
    local v44 = u43.FX:Gilded(LobbyButton);
    u43.FX:Attach(LobbyButton, {
        Scale = 1.04,
        HoverSound = "GildHover",
        OnHover = v44,
        Frames = { LobbyButton.Border }
    });
    LobbyButton.Activated:Connect(function() -- Line: 222
        -- upvalues: u43 (copy)
        u43:RequestLobby();
    end);
    local TallyButton = u43.Shake.LobbyHolder.TallyButton;
    u43.FX:Attach(TallyButton, {
        Scale = 1.04,
        Frames = { TallyButton.Border }
    });
    TallyButton.Activated:Connect(function() -- Line: 227
        -- upvalues: u43 (copy)
        u43:ToggleTally(not u43.TallyOpen);
    end);
    local PlayAgain = u43.Shake.LobbyHolder.PlayAgain;
    u43.FX:Attach(PlayAgain, {
        Scale = 1.03,
        Press = 0.97,
        HoverSound = "EmberHover",
        PressSound = "EmberPress",
        Frames = { PlayAgain.Border }
    });
    PlayAgain.Activated:Connect(function() -- Line: 232
        -- upvalues: u43 (copy)
        u43:RequestReplay();
    end);
    u43:AnimateReplay();

    return u43;
end;

function u14.RequestReplay(p45) -- Line: 239
    if p45.LobbyRequested or p45.ReplayLaunching then
        p45.FX:Play("Denied");

        return;
    end;

    local PlayerClient = p45.UIHandler.PlayerClient;

    if PlayerClient then
        PlayerClient.PlayerRequest:FireServer("PlayAgain");
    end;
end;

function u14.PlaceReplayText(p46, p47) -- Line: 250
    -- upvalues: TweenService (copy)
    local Title = p46.Shake.LobbyHolder.PlayAgain.Title;
    local v48 = {
        Position = UDim2.fromOffset(0, p47 and 8 or 20)
    };
    TweenService:Create(Title, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v48):Play();
end;

function u14.ReplaySub(p49) -- Line: 255
    local ReplayInfo = p49.ReplayInfo;

    if not (ReplayInfo and (ReplayInfo.Total > 1 and ReplayInfo.Ready ~= 0)) then
        return "";
    end;

    local v50 = `{ReplayInfo.Ready} OF {ReplayInfo.Total} READY`;

    if ReplayInfo.Deadline then
        local v51 = ReplayInfo.Deadline - os.clock();
        local math_ceil_ret = math.ceil(v51);
        v50 = v50 .. `  ·  {math.max(0, math_ceil_ret)}s`;
    end;

    return v50;
end;

function u14.ReplayState(p52, p53) -- Line: 267
    -- upvalues: LocalPlayer (copy)
    if type(p53) ~= "table" then
        return;
    end;

    local PlayAgain = p52.Shake.LobbyHolder.PlayAgain;

    if p53.Launching then
        p52.ReplayLaunching = true;
        p52.ReplayInfo = nil;
        PlayAgain.Title.Text = "SETTING OUT";
        PlayAgain.Sub.Text = "";
        p52:PlaceReplayText(false);

        return;
    end;

    if p52.ReplayLaunching then
        return;
    end;

    local v54 = type(p53.Ready) == "table" and (p53.Ready or {}) or {};
    local v55 = table.find(v54, LocalPlayer.Name) ~= nil;

    if #v54 > (p52.ReplayCount or 0) and p52.Root.Visible then
        p52.FX:Play("Stamp");
    end;

    p52.ReplayCount = #v54;
    p52.ReplayInfo = {
        Ready = #v54,
        Total = tonumber(p53.Total) or 1,
        Deadline = p53.Left and os.clock() + p53.Left or nil
    };
    PlayAgain.Title.Text = v55 and "READY" or "PLAY AGAIN";

    if p52.ReplayMessage and #v54 == 0 then
        return;
    end;

    p52.ReplayMessage = nil;
    PlayAgain.Sub.Text = p52:ReplaySub();
    p52:PlaceReplayText(PlayAgain.Sub.Text ~= "");
end;

function u14.ReplayFailed(u56, p57) -- Line: 293
    u56.ReplayLaunching = nil;
    u56.ReplayInfo = nil;
    u56.ReplayCount = 0;
    local PlayAgain = u56.Shake.LobbyHolder.PlayAgain;
    PlayAgain.Title.Text = "PLAY AGAIN";
    PlayAgain.Sub.Text = string.upper(p57 or "Couldn\'t set out");
    u56:PlaceReplayText(true);
    local u58 = {};
    u56.ReplayMessage = u58;
    task.delay(3, function() -- Line: 303
        -- upvalues: u56 (copy), u58 (copy), PlayAgain (copy)
        if u56.ReplayMessage == u58 then
            u56.ReplayMessage = nil;

            if not u56.ReplayLaunching then
                PlayAgain.Sub.Text = u56:ReplaySub();
                u56:PlaceReplayText(PlayAgain.Sub.Text ~= "");
            end;
        end;
    end);
end;

function u14.ResetReplay(p59) -- Line: 314
    local PlayAgain = p59.Shake.LobbyHolder.PlayAgain;
    p59.ReplayLaunching = nil;
    p59.ReplayInfo = nil;
    p59.ReplayCount = 0;
    p59.ReplayMessage = nil;
    PlayAgain.Title.Text = "PLAY AGAIN";
    PlayAgain.Title.Position = UDim2.fromOffset(0, 20);
    PlayAgain.Sub.Text = "";
end;

function u14.AnimateReplay(u60) -- Line: 325
    local PlayAgain = u60.Shake.LobbyHolder.PlayAgain;
    local Flow = PlayAgain.Fill.Flow;
    local Sparks = PlayAgain.Fill.Sparks;
    task.spawn(function() -- Line: 329
        -- upvalues: u60 (copy), Flow (copy), PlayAgain (copy), Sparks (copy)
        local v61 = 0;
        local v62 = 0;

        while u60.Root.Parent do
            local v63;

            if u60.Root.Visible then
                v63 = os.clock();
                Flow.Position = UDim2.new(0, 0, 0, -math.floor(v63 % 7 / 7 * 256));
                PlayAgain.Fill.Glow.ImageTransparency = (math.sin(v63 * 2.4) + 1) / 2 * 0.3 + 0.25;

                if v63 - v61 > 0.14 then
                    u60.FX:Spark(Sparks, function() -- Line: 338
                        return Color3.fromRGB(255, math.random(170, 220), math.random(90, 140));
                    end, 40, { 2, 3, 3, 4 });
                    v61 = v63;
                end;

                if u60.ReplayInfo and (u60.ReplayInfo.Deadline and v63 - v62 > 0.25) then
                    PlayAgain.Sub.Text = u60:ReplaySub();
                else
                    v63 = v62;
                end;
            else
                v63 = v62;
            end;

            task.wait(0.03333333333333333);
            v62 = v63;
        end;
    end);
end;

function u14.CardFace(p64, p65, p66, p67) -- Line: 352
    -- upvalues: u10 (copy), BoonData (copy)
    for _, v in { "BackFrame", "BackAccent", "ChargeFrame", "ChargeAccent", "Level" } do
        p65[v].Visible = not p66;
    end;

    p65.CardFrame.Visible = p66;
    p65.CardAccent.Visible = p66;
    p65.Icon.Visible = p66;

    if p66 and p67 then
        local v68 = u10[p67.Bargain and "Bargain" or p67.Rarity] or u10.Common;
        p65.CardFrame.Image = v68.Frame;
        p65.CardFrame.ImageColor3 = v68.FrameTint;
        p65.CardAccent.Image = v68.Accent;
        p65.CardAccent.ImageColor3 = v68.AccentTint;
        local v69 = BoonData.Get(p67.Id);
        p65.Icon.Image = v69 and v69.Icon or "";
    end;
end;

function u14.SetCharge(p70, p71, p72, p73) -- Line: 370
    -- upvalues: TweenService (copy)
    local Vector2_new_ret = Vector2.new(0, 0.5 - math.clamp(p72, 0, 1));

    for _, v in { "ChargeFrame", "ChargeAccent" } do
        local UIGradient = p71[v].UIGradient;

        if p73 and p73 > 0 then
            TweenService:Create(UIGradient, TweenInfo.new(p73, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, 0), {
                Offset = Vector2_new_ret
            }):Play();
        else
            UIGradient.Offset = Vector2_new_ret;
        end;
    end;
end;

local function raritySummary(p74) -- Line: 382
    -- upvalues: u12 (copy)
    local v75 = {};

    for _, v in p74 or {} do
        v75[v.Rarity] = (v75[v.Rarity] or 0) + 1;
    end;

    local v76 = {};

    for _, v in { "Legendary", "Relic", "Rare", "Common" } do
        local v77 = v75[v];

        if v77 then
            local v78 = u12[v];
            local v79 = `{v77} {v77 == 1 and v78[1] or v78[2]}`;
            table.insert(v76, v79);
        end;
    end;

    return table.concat(v76, "  ·  ");
end;

function u14.Payout(p80, p81, p82) -- Line: 398
    -- upvalues: LocalPlayer (copy), TweenService (copy)
    local Shake = p80.Shake;
    local v83 = nil;

    for _, v in p81 do
        if v.User == LocalPlayer.Name then
            v83 = v;
        end;
    end;

    local v84;

    if v83 and type(v83.Payout) == "table" then
        v84 = v83.Payout or nil;
    else
        v84 = nil;
    end;

    Shake.Unlock.Visible = v84 ~= nil;
    local v85;

    if v84 == nil then
        v85 = false;
    else
        v85 = #(v84.Hunt or {}) > 0;
    end;

    Shake.Hunt.Visible = v85;

    if not v84 then
        return;
    end;

    for _, v in { Shake.Unlock, Shake.Hunt } do
        local Position = v.Position;
        v.Position = Position + UDim2.fromOffset(0, 18);
        TweenService:Create(v, TweenInfo.new(0.6, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v == Shake.Unlock and p82.Payout or p82.Hunt or 0), {
            GroupTransparency = 0,
            Position = Position
        }):Play();
    end;

    p80:UnlockCard(v83, v84, p82);
    p80:HuntRows(v84.Hunt or {}, p82);
end;

function u14.UnlockCard(u86, p87, p88, p89) -- Line: 419
    -- upvalues: u11 (copy), commas (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret7 (copy), raritySummary (copy), TweenService (copy), u10 (copy), u12 (copy)
    local Unlock = u86.Shake.Unlock;
    local Card = Unlock.Card;
    local Art = Card.Art;
    local v90;

    if type(p88.Next) == "table" then
        v90 = p88.Next or nil;
    else
        v90 = nil;
    end;

    local u91 = p88.Unlocked or {};
    table.sort(u91, function(p92, p93) -- Line: 425
        -- upvalues: u11 (ref)
        return (u11[p92.Rarity] or 0) > (u11[p93.Rarity] or 0);
    end);
    local u94 = u91[1];
    u86:CardFace(Art, false);
    Art.Size = UDim2.fromScale(1, 1);
    Card.Rotation = 0;
    Card.Pop.Scale = 1;
    Card.Flash.BackgroundTransparency = 1;
    Unlock.Glow.ImageTransparency = 1;
    Unlock.Glow.ImageColor3 = Color3.fromRGB(255, 200, 110);
    Unlock.XP.Text = `+{commas(p87.XP or 0)} CLASS XP`;
    Unlock.Big.TextSize = 54;
    Unlock.Big.TextColor3 = Color3_fromRGB_ret2;
    Unlock.Eyebrow.TextColor3 = Color3_fromRGB_ret7;
    local u95 = 1;
    local v96;

    if u94 then
        Unlock.Eyebrow.Text = "NEXT UNLOCK";
        Unlock.Big.Text = "";
        Unlock.Line.Text = "";
        Art.Level.Text = "";
        v96 = 0.4;
    elseif v90 then
        v96 = v90.From or 0;
        u95 = v90.To or 0;
        Unlock.Eyebrow.Text = "NEXT UNLOCK";
        Unlock.Big.Text = `{math.floor(v96 * 100)}%`;
        Unlock.Line.Text = `CLASS LV {v90.Level}  ·  {raritySummary(v90.Boons)}`;
        Art.Level.Text = `LV {v90.Level}`;
    else
        Unlock.Eyebrow.Text = "BOON POOL";
        Unlock.Big.Text = "Complete";
        Unlock.Line.Text = "";
        Art.Level.Text = "";
        v96 = 1;
    end;

    u86:SetCharge(Art, v96);
    local v97 = p89.Payout + 0.5;
    local u98 = math.abs(u95 - v96) * 1.1 + 0.4;

    if v96 < u95 then
        u86:At(v97, function() -- Line: 464
            -- upvalues: u86 (copy), Art (copy), u95 (ref), u98 (copy), Unlock (copy), TweenService (ref)
            u86:SetCharge(Art, u95, u98);
            local v99 = {
                ImageTransparency = (1 - u95) * 0.35 + 0.55
            };
            TweenService:Create(Unlock.Glow, TweenInfo.new(u98 * 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v99):Play();
        end);

        if not u94 then
            local math_floor_ret = math.floor(v96 * 100);
            local math_floor_ret2 = math.floor(u95 * 100);
            u86:Count(Unlock.Big, math_floor_ret2 - math_floor_ret, v97, u98, true, function(p100) -- Line: 470
                -- upvalues: math_floor_ret (copy)
                return `{math_floor_ret + p100}%`;
            end);
        end;
    end;

    if not u94 then
        return;
    end;

    local u101 = u10[u94.Bargain and "Bargain" or u94.Rarity] or u10.Common;
    local v102 = v97 + u98;
    u86:At(v102, function() -- Line: 478
        -- upvalues: u86 (copy), Card (copy), Unlock (copy), u101 (copy), TweenService (ref)
        u86:Play("Locked", 0.5);

        for i, v in { -5, 4, -3, 2, 0 } do
            task.delay((i - 1) * 0.05, function() -- Line: 481
                -- upvalues: Card (ref), v (copy)
                Card.Rotation = v;
            end);
        end;

        Unlock.Glow.ImageColor3 = u101.Glow;
        TweenService:Create(Unlock.Glow, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 0.15
        }):Play();
    end);
    u86:At(v102 + 0.3, function() -- Line: 488
        -- upvalues: Card (copy), TweenService (ref), Art (copy), u86 (copy)
        Card.Flash.BackgroundTransparency = 0.1;
        TweenService:Create(Card.Flash, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            BackgroundTransparency = 1
        }):Play();
        local v103 = {
            Size = UDim2.fromScale(0, 1)
        };
        TweenService:Create(Art, TweenInfo.new(0.14, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v103):Play();
        u86:Play("Seal", 0.5);
    end);
    u86:At(v102 + 0.44, function() -- Line: 494
        -- upvalues: u86 (copy), Art (copy), u94 (copy), Card (copy), TweenService (ref), Unlock (copy), u101 (copy), u91 (copy), u12 (ref)
        u86:CardFace(Art, true, u94);
        Card.Pop.Scale = 1.16;
        local v104 = {
            Size = UDim2.fromScale(1, 1)
        };
        TweenService:Create(Art, TweenInfo.new(0.22, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v104):Play();
        TweenService:Create(Card.Pop, TweenInfo.new(0.4, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 1
        }):Play();
        TweenService:Create(Unlock.Glow, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 0.6
        }):Play();
        u86:Play("Raise", 0.45);
        Unlock.Eyebrow.Text = "UNLOCKED";
        Unlock.Eyebrow.TextColor3 = u101.Name;
        Unlock.Big.TextSize = #u94.Name > 14 and 30 or 38;
        Unlock.Big.TextColor3 = u101.Name;
        Unlock.Big.Text = u94.Name;
        Unlock.Line.Text = #u91 > 1 and `+{#u91 - 1} MORE IN YOUR POOL` or `{(u12[u94.Rarity] or u12.Common)[1]} BOON`;

        for _, v in { Unlock.Eyebrow, Unlock.Big, Unlock.Line } do
            v.TextTransparency = 1;
            TweenService:Create(v, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.05), {
                TextTransparency = 0
            }):Play();
        end;
    end);
end;

function u14.HuntRows(u105, p106, p107) -- Line: 514
    -- upvalues: commas (copy), BestiaryData (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy), TweenService (copy)
    local Rows = u105.Shake.Hunt.Rows;

    for _, child in Rows:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    for i, v in p106 do
        local u108 = u105.Templates.HuntRow:Clone();
        u108.Name = "Row" .. i;
        u108.LayoutOrder = i;
        u108.Visible = true;
        u108.Socket.Portrait.Image = v.Portrait or "";
        u108.NameLabel.Text = v.Name or "";
        local v109 = tonumber(v.Need);
        local v110 = tonumber(v.Kills) or 0;
        local u111 = v109 and (math.clamp(v110 / v109, 0, 1) or 1) or 1;
        u108.Count.Text = v109 and `{v110} / {v109}` or commas(v110);
        u108.Track.Fill.Size = UDim2.fromOffset(0, 6);

        if v.Up then
            u108.Badge.Text = string.upper(BestiaryData.TierNames[v.Tier] or "");
            u108.Badge.TextColor3 = Color3_fromRGB_ret6;
            u108.Glyph.Image = BestiaryData.TierGlyphs[v.Tier] or "";
            u108.Glyph.Visible = true;
            u108.Socket.ImageColor3 = Color3_fromRGB_ret6;
        else
            u108.Badge.Text = v.New and "NEW" or "";
            u108.Badge.TextColor3 = Color3_fromRGB_ret3;
            u108.Badge.Position = UDim2.fromOffset(288, 1);
            u108.Glyph.Visible = false;
        end;

        u108.Pop.Scale = 0.86;
        u108.Parent = Rows;
        u105:At(p107.Hunt + 0.2 + (i - 1) * 0.18, function() -- Line: 547
            -- upvalues: u108 (copy), TweenService (ref), u111 (copy), u105 (copy), v (copy)
            TweenService:Create(u108.Pop, TweenInfo.new(0.32, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 1
            }):Play();
            local Fill = u108.Track.Fill;
            local v112 = {
                Size = UDim2.fromOffset(math.round(200 * u111), 6)
            };
            TweenService:Create(Fill, TweenInfo.new(0.8, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.15), v112):Play();
            u105:Play("ZoneTab", 0.18);

            if v.Up then
                u105:Play("Seal", 0.3);
            end;
        end);
    end;
end;

function u14.Play(p113, p114, p115) -- Line: 558
    -- upvalues: Debris (copy)
    local v116 = p113.Sounds:FindFirstChild(p114);

    if not v116 then
        return;
    end;

    local v117 = v116:Clone();
    v117.Volume = p115 or v116.Volume;
    v117.Parent = p113.Sounds;
    v117:Play();
    Debris:AddItem(v117, 6);
end;

function u14.At(u118, p119, u120) -- Line: 568
    local Token = u118.Token;
    task.delay(p119, function() -- Line: 570
        -- upvalues: u118 (copy), Token (copy), u120 (copy)
        if u118.Token ~= Token then
            return;
        end;

        u120();
    end);
end;

function u14.Count(u121, u122, u123, p124, u125, u126, p127, u128) -- Line: 576
    local Token = u121.Token;
    local math_min_ret = math.min(u123, 22);
    local math_max_ret = math.max(1, math_min_ret);
    local u130 = p127 or function(p129) -- Line: 579
        return tostring(p129);
    end;
    u122.Text = u130(0);
    task.delay(p124, function() -- Line: 581
        -- upvalues: math_max_ret (copy), u121 (copy), Token (copy), u122 (copy), u130 (ref), u123 (copy), u126 (copy), u125 (copy), u128 (copy)
        for i = 1, math_max_ret do
            if u121.Token ~= Token then
                return;
            end;

            u122.Text = u130((math.round(u123 * i / math_max_ret)));

            if u126 and (i % 2 == 0 or i == math_max_ret) then
                u121:Play("Tick", 0.18);
            end;

            task.wait(u125 / math_max_ret);
            local _ = i;
        end;

        if u121.Token == Token and u128 then
            u128();
        end;
    end);
end;

function u14.RequestLobby(p131) -- Line: 596
    if p131.LobbyRequested or p131.ReplayLaunching then
        return;
    end;

    p131.LobbyRequested = true;
    p131.Shake.LobbyHolder.LobbyButton.Title.Text = "RETURNING...";
    p131.UIHandler:Teleporting(true);
    local PlayerClient = p131.UIHandler.PlayerClient;

    if PlayerClient then
        PlayerClient.PlayerRequest:FireServer("ReturnToLobby");
    end;
end;

function u14.LobbyFailed(u132, p133) -- Line: 607
    u132.LobbyRequested = nil;
    local Title = u132.Shake.LobbyHolder.LobbyButton.Title;
    Title.Text = string.upper(p133 or "Teleport failed, retry");
    local u134 = {};
    u132.MessageToken = u134;
    task.delay(3, function() -- Line: 613
        -- upvalues: u132 (copy), u134 (copy), Title (copy)
        if u132.MessageToken == u134 and not u132.LobbyRequested then
            Title.Text = "RETURN TO LOBBY";
        end;
    end);
end;

function u14.Hide(p135) -- Line: 620
    -- upvalues: u15 (copy), Lighting (copy)
    p135.Token = {};

    for _, v in u15 do
        v:Cancel();
    end;

    table.clear(u15);
    p135.Root.Visible = false;
    local RunEndBlur = Lighting:FindFirstChild("RunEndBlur");

    if RunEndBlur then
        RunEndBlur:Destroy();
    end;
end;

function u14.Reset(p136) -- Line: 630
    -- upvalues: u15 (copy)
    for _, v in u15 do
        v:Cancel();
    end;

    table.clear(u15);
    local Shake = p136.Shake;
    Shake.Position = UDim2.fromOffset(0, 0);

    for _, child in Shake.Trail.Nodes:GetChildren() do
        child:Destroy();
    end;

    for _, child in Shake.Hall.Slots:GetChildren() do
        child:Destroy();
    end;

    for _, child in p136.Root.Backdrop.Particles:GetChildren() do
        child:Destroy();
    end;

    for _, child in Shake.Spoils.Content.Chips:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    for _, child in Shake.Spoils.Content.Feats:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    for _, child in Shake.Herald.Row:GetChildren() do
        if child:IsA("GuiObject") and child.Name ~= "Label" then
            child:Destroy();
        end;
    end;

    local Titles = Shake.Titles;

    for _, v in { "Fallen", "Victory", "Retreat" } do
        Titles[v].Visible = false;
        Titles[v].TextTransparency = 1;
        Titles[v].UIStroke.Transparency = 1;
    end;

    Titles.FallenGlow.ImageTransparency = 1;

    for _, child in Titles.Crack:GetChildren() do
        child.Dark.Size = UDim2.fromOffset(0, child.Dark.Size.Y.Offset);
        child.Hot.Size = UDim2.fromOffset(0, child.Hot.Size.Y.Offset);
    end;

    Shake.Eyebrow.Text.TextTransparency = 1;
    Shake.Sub.TextTransparency = 1;
    Shake.Sub.UIStroke.Transparency = 1;
    local Trail = Shake.Trail;
    Trail.Lit.Size = UDim2.fromOffset(0, 88);
    Trail.VineDim.ImageTransparency = 1;
    Trail.Head.Glow.ImageTransparency = 1;
    Trail.Head.Core.BackgroundTransparency = 1;
    Trail.Burst.UIStroke.Transparency = 1;
    Trail.BurstGlow.ImageTransparency = 1;
    Trail.EndTag.TextTransparency = 1;
    Trail.EndTag.UIStroke.Transparency = 1;
    Trail.Flag.ImageTransparency = 1;
    Trail.Fog.GroupTransparency = 1;
    local Hall = Shake.Hall;
    Hall.Rod.ImageTransparency = 1;
    Hall.FinialL.ImageTransparency = 1;
    Hall.FinialR.ImageTransparency = 1;

    for _, v in { "Road", "Spoils", "Herald", "LobbyHolder", "Unlock", "Hunt", "SealStrip" } do
        local v137 = Shake:FindFirstChild(v);

        if v137 then
            v137.GroupTransparency = 1;
        end;
    end;

    if Shake:FindFirstChild("SealStrip") then
        Shake.SealStrip.Visible = false;
    end;

    Shake.Unlock.Position = UDim2.fromOffset(0, 812);
    Shake.Hunt.Position = UDim2.fromOffset(1440, 866);
    p136:ResetReplay();
    Shake.Herald.Visible = false;
    local Backdrop = p136.Root.Backdrop;
    Backdrop.Dark.BackgroundTransparency = 1;
    Backdrop.Shade.BackgroundTransparency = 1;
    Backdrop.Halo.ImageTransparency = 1;
    Backdrop.Vignette.ImageTransparency = 1;
    p136.TallyOpen = false;
    p136.TallyToken = nil;
    Shake.Hall.Visible = true;
    local Tally = Shake.Tally;
    Tally.Visible = false;
    Tally.GroupTransparency = 1;
    Tally.Position = UDim2.fromOffset(429, 355);
    Shake.LobbyHolder.TallyButton.Row.Title.Text = "PARTY TALLY";

    for _, child in Tally.Content.Heads:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    for _, child in Tally.Content.Rows:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;
end;

function u14.Show(p138, p139) -- Line: 715
    -- upvalues: u5 (copy), LocalPlayer (copy), splitFeat (copy)
    local v140 = p139 or {};
    p138.Token = {};
    local v141 = v140.Victory and "Victory" or (v140.Retreat and "Retreat" or "Fallen");
    local v142 = u5[v141];
    local v143 = v140.Trail or {};
    local v144 = v143.Nodes or {};
    local math_clamp_ret = math.clamp(v143.End or #v144, 0, #v144);
    local v145 = v140.VowResult or {};
    local v146 = v140.Party or {};

    if #v146 == 0 then
        local v147 = {
            LevelFrom = 0,
            LevelTo = 0,
            BarFrom = 0,
            BarTo = 0,
            Name = LocalPlayer.DisplayName,
            User = LocalPlayer.Name,
            Class = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Class") or "Warrior",
            XP = v145.ClassXP or 0
        };
        table.insert(v146, v147);
    end;

    while #v146 > 4 do
        table.remove(v146);
    end;

    p138.LobbyRequested = nil;
    p138:Reset();
    p138.HonourList = p138:Honours(v146);
    local v148;

    if v140.Feast then
        v148 = v140.Feast.UserId or nil;
    else
        v148 = nil;
    end;

    p138.FeastUserId = v148;
    p138:BuildTally(v146);
    local v149 = p138:Layout(v144);
    local v150 = v149[1] or 960;
    local v151 = v149[math_clamp_ret] or v150;
    local v152 = {};

    for _, v in v145.Feats or {} do
        for _, v2 in splitFeat(v) do
            table.insert(v152, v2);
        end;
    end;

    local v153 = v145.UnlockedVows or {};

    if #v153 == 0 then
        for _, v in v145.Unlocked or {} do
            table.insert(v153, {
                Name = v
            });
        end;
    end;

    local v154 = {
        Trail = 1.3,
        Duration = (v151 - v150) / 760
    };
    v154.End = v154.Trail + v154.Duration;
    v154.Unroll = 1.25;
    v154.Act = math.max(v154.End + 0.1, v154.Unroll + (#v146 - 1) * 0.18 + 0.95);
    v154.Plates = v154.Act + 0.75;
    v154.Count = v154.Plates + 0.4;
    v154.Seal = v154.Plates + 0.85;
    v154.Vows = v154.Plates + 0.95;
    v154.Runes = v154.Plates + 1.6;
    v154.Feat = v154.Plates + 1.9;
    v154.Herald = v154.Plates + (#v152 > 0 and 2.7 or 2);
    v154.Button = v154.Plates + (#v152 > 0 and 3.2 or 2.5);
    v154.Payout = v154.Plates + 0.45;
    v154.Hunt = v154.Plates + 0.9;
    p138:Backdrop(v141, v142);
    p138:Titles(v140, v141, v144, math_clamp_ret);
    p138:Trail(v144, v149, math_clamp_ret, v141, v142, v154);
    p138:Banners(v146, v141, v152, v154);
    p138:Road(v140, v141, v144, math_clamp_ret, v154);
    p138:Spoils(v140, v145, v141, v152, v154);
    p138:Payout(v146, v154);

    if not p138:SealStrip(v145, v153, v154) then
        p138:Herald(v153, v154);
    end;

    p138:Button(v140, v154);
    p138:Schedule(v141, v144, v149, math_clamp_ret, v154);
    p138.Root.Visible = true;
end;

function u14.Layout(p155, p156) -- Line: 784
    local v157 = {};
    local v158 = 0;

    for i, v in p156 do
        if i > 1 then
            v158 = v158 + (v.Kind == "Boss" and 80 or ((v.Kind == "Camp" or p156[i - 1].Kind == "Camp") and 66 or 98));
        end;

        v157[i] = v158;
    end;

    local v159 = v157[#v157] or 0;
    local v160 = v159 > 1394 and (1394 / v159 or 1) or 1;
    local v161 = 960 - v159 * v160 / 2;

    for i, v in v157 do
        v157[i] = math.round(v161 + v * v160);
    end;

    return v157;
end;

function u14.Backdrop(p162, p163, p164) -- Line: 803
    -- upvalues: TweenService (copy), tween (copy), Lighting (copy)
    local Backdrop = p162.Root.Backdrop;
    local v165 = {};

    for _, v in p164.ShadeCurve do
        table.insert(v165, NumberSequenceKeypoint.new(v[1], v[2]));
    end;

    Backdrop.Shade.BackgroundColor3 = p164.Shade;
    Backdrop.Shade.UIGradient.Transparency = NumberSequence.new(v165);
    TweenService:Create(Backdrop.Dark, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 0.32
    }):Play();
    TweenService:Create(Backdrop.Shade, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 0
    }):Play();
    TweenService:Create(Backdrop.Vignette, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 0
    }):Play();

    if p163 == "Victory" then
        TweenService:Create(Backdrop.Halo, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 0.72
        }):Play();
        p162:At(1.2, function() -- Line: 816
            -- upvalues: tween (ref), Backdrop (copy)
            tween(Backdrop.Halo, 2.6, {
                ImageTransparency = 0.55
            }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, -1, true);
        end);
    end;

    local v166 = Lighting:FindFirstChild("RunEndBlur") or Instance.new("BlurEffect");
    v166.Name = "RunEndBlur";
    v166.Size = 0;
    v166.Parent = Lighting;
    TweenService:Create(v166, TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        Size = 14
    }):Play();
    p162:Particles(p163);
end;

function u14.Particles(u167, u168) -- Line: 828
    -- upvalues: TweenService (copy), tween (copy), Debris (copy)
    local Particles = u167.Root.Backdrop.Particles;
    local Token = u167.Token;

    local function spawnMist() -- Line: 831
        -- upvalues: Particles (copy), TweenService (ref), tween (ref)
        local math_random_ret = math.random(500, 900);
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Mist";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxassetid://133481358746904";
        ImageLabel.ImageColor3 = Color3.fromRGB(150, 170, 200);
        ImageLabel.ImageTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(math_random_ret, math_random_ret * 0.4);
        ImageLabel.Position = UDim2.new(math.random(), 0, math.random(25, 85) / 100, 0);
        ImageLabel.Parent = Particles;
        local v169 = math.random(90, 160) / 10;
        TweenService:Create(ImageLabel, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 0.82
        }):Play();
        tween(ImageLabel, v169, {
            Position = ImageLabel.Position + UDim2.fromOffset(math.random(180, 300) * (math.random() < 0.5 and -1 or 1), 0)
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, -1, true);
    end;

    if u168 ~= "Retreat" then
        task.spawn(function() -- Line: 853
            -- upvalues: u167 (copy), Token (copy), u168 (copy), Particles (copy), TweenService (ref), Debris (ref)
            while u167.Token == Token do
                if u167.Root.Visible then
                    local v170 = u168 == "Fallen" and ({ 2, 3, 3, 4 })[math.random(4)] or 3;
                    local Frame = Instance.new("Frame");
                    Frame.Name = "Mote";
                    Frame.BorderSizePixel = 0;
                    Frame.Size = UDim2.fromOffset(v170, v170);
                    local v171;

                    if u168 == "Fallen" then
                        Frame.BackgroundColor3 = Color3.fromRGB(183, 174, 160);
                        Frame.BackgroundTransparency = 0.25;
                        Frame.Position = UDim2.new(math.random(), 0, 0, -10);
                        Frame.Parent = Particles;
                        v171 = math.random(70, 130) / 10;
                        local v172 = {
                            Rotation = 320,
                            Position = Frame.Position + UDim2.new(0, math.random(-160, 160), 1, 20)
                        };
                        TweenService:Create(Frame, TweenInfo.new(v171, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v172):Play();
                        TweenService:Create(Frame, TweenInfo.new(v171 * 0.4, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, v171 * 0.6 or 0), {
                            BackgroundTransparency = 0.6
                        }):Play();
                    else
                        Frame.BackgroundColor3 = math.random() < 0.3 and Color3.fromRGB(255, 138, 74) or Color3.fromRGB(255, 210, 138);
                        Frame.BackgroundTransparency = 0;
                        Frame.Position = UDim2.new(math.random(5, 95) / 100, 0, 1, 10);
                        Frame.Parent = Particles;
                        v171 = math.random(50, 90) / 10;
                        local v173 = {
                            BackgroundTransparency = 1,
                            Position = Frame.Position + UDim2.fromOffset(math.random(-120, 120), -900)
                        };
                        TweenService:Create(Frame, TweenInfo.new(v171, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v173):Play();
                    end;

                    Debris:AddItem(Frame, v171 + 0.2);
                end;

                task.wait(u168 == "Fallen" and 0.22 or 0.2);
            end;
        end);

        return;
    end;

    spawnMist();
    spawnMist();
    spawnMist();
    spawnMist();
    spawnMist();
    spawnMist();
    spawnMist();
    spawnMist();
    spawnMist();
end;

function u14.Titles(p174, p175, p176, p177, p178) -- Line: 885
    -- upvalues: TweenService (copy), u6 (copy), titleCase (copy)
    p174.TideWords = nil;

    for _, v in require(game:GetService("ReplicatedStorage").Data.ZoneData) do
        if type(v) == "table" and v.ZoneName == p175.ZoneName then
            p174.TideWords = v.Tide;
        end;
    end;

    local Shake = p174.Shake;
    local Titles = Shake.Titles;
    local string_upper_ret = string.upper(p175.ZoneName or "The Grimwood");
    local v179 = { p176 == "Victory" and "VICTORY" or string_upper_ret };

    if p175.Challenge then
        table.insert(v179, "TODAY\'S ROAD");
    end;

    if p175.Omen then
        local v180 = "OMEN OF THE " .. string.upper(p175.Omen);
        table.insert(v179, v180);
    end;

    if (p175.Dread or 0) > 0 then
        table.insert(v179, "DREAD " .. p175.Dread);
    end;

    Shake.Eyebrow.Text.Text = table.concat(v179, "  ·  ");
    TweenService:Create(Shake.Eyebrow.Text, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.2), {
        TextTransparency = 0
    }):Play();
    local v181 = p177[p178];
    local v182 = 0;

    for i = 1, p178 do
        local v183;

        if p177[i].Kind == "Camp" then
            v182 = v182 + 1;
            v183 = i;
        else
            v183 = i;
        end;
    end;

    local v184;

    if p176 == "Victory" then
        v184 = p175.VictoryLine or "";
    elseif p176 == "Retreat" then
        if v182 > 0 then
            local v185 = u6[v182];

            if not v185 then
                local v186 = v182 % 100;
                v185 = v182 .. (v186 >= 11 and v186 <= 13 and "th" or (({ "st", "nd", "rd" })[v182 % 10] or "th"));
            end;

            v184 = `After the {v185} camp` or "Before the first camp";
        else
            v184 = "Before the first camp";
        end;
    else
        v184 = `Fell at {v181 and v181.Name or "the road"}`;
    end;

    Shake.Sub.Text = v184;
    Shake.Sub.Position = UDim2.fromOffset(0, 174);
    local Sub = Shake.Sub;
    local v187 = {
        TextTransparency = 0,
        Position = UDim2.fromOffset(0, 158)
    };
    TweenService:Create(Sub, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1), v187):Play();
    TweenService:Create(Shake.Sub.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1), {
        Transparency = 0.45
    }):Play();
    local u188 = Titles[p176];
    u188.Visible = true;

    if p176 == "Fallen" then
        u188.Pop.Scale = 2.3520000000000003;
        TweenService:Create(u188, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.45), {
            TextTransparency = 0
        }):Play();
        TweenService:Create(u188.UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.45), {
            Transparency = 0
        }):Play();
        TweenService:Create(u188.Pop, TweenInfo.new(0.32, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0.45), {
            Scale = 1.0528
        }):Play();
        p174:At(0.77, function() -- Line: 935
            -- upvalues: u188 (copy), TweenService (ref)
            TweenService:Create(u188.Pop, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 1.1648
            }):Play();
        end);
        p174:At(0.89, function() -- Line: 938
            -- upvalues: u188 (copy), TweenService (ref)
            TweenService:Create(u188.Pop, TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 1.12
            }):Play();
        end);
        TweenService:Create(Titles.FallenGlow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.5), {
            ImageTransparency = 0.45
        }):Play();

        for _, child in Titles.Crack:GetChildren() do
            local Attribute = child:GetAttribute("Length");
            local Attribute2 = child:GetAttribute("Delay");
            local Attribute3 = child:GetAttribute("Duration");
            local Dark = child.Dark;
            local v189 = {
                Size = UDim2.fromOffset(Attribute + 1, child.Dark.Size.Y.Offset)
            };
            TweenService:Create(Dark, TweenInfo.new(Attribute3, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, Attribute2 or 0), v189):Play();
            local Hot = child.Hot;
            local v190 = {
                Size = UDim2.fromOffset(Attribute + 1, child.Hot.Size.Y.Offset)
            };
            TweenService:Create(Hot, TweenInfo.new(Attribute3, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, Attribute2 + 0.02 or 0), v190):Play();
        end;
    elseif p176 == "Victory" then
        u188.Text = titleCase(p175.Title or "The Grimwood is Cleansed");
        u188.Position = UDim2.fromOffset(960, 134);
        u188.Pop.Scale = 0.96;
        local v191 = {
            TextTransparency = 0,
            Position = UDim2.fromOffset(960, 94)
        };
        TweenService:Create(u188, TweenInfo.new(1.1, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.4), v191):Play();
        TweenService:Create(u188.UIStroke, TweenInfo.new(1.1, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.4), {
            Transparency = 0
        }):Play();
        TweenService:Create(u188.Pop, TweenInfo.new(1.1, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.4), {
            Scale = 1
        }):Play();
        u188.Sheen.Offset = Vector2.zero;
    else
        u188.Position = UDim2.fromOffset(960, 82);
        local v192 = {
            TextTransparency = 0,
            Position = UDim2.fromOffset(960, 96)
        };
        TweenService:Create(u188, TweenInfo.new(1.6, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.4), v192):Play();
        TweenService:Create(u188.UIStroke, TweenInfo.new(1.6, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.4), {
            Transparency = 0
        }):Play();
    end;

    Titles.Crack.Visible = p176 == "Fallen";
    Titles.FallenGlow.Visible = p176 == "Fallen";
end;

function u14.Trail(p193, p194, p195, p196, u197, p198, p199) -- Line: 966
    -- upvalues: TweenService (copy), u3 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy)
    local Trail = p193.Shake.Trail;
    local Nodes = Trail.Nodes;
    local v200 = p195[1] or 960;
    local v201 = p195[#p195] or v200;
    local v202 = p195[p196] or v200;
    Trail.VineDim.Position = UDim2.fromOffset(v200, 248);
    Trail.VineDim.Size = UDim2.fromOffset(math.max(0, v201 - v200), 28);
    TweenService:Create(Trail.VineDim, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.1), {
        ImageTransparency = 0
    }):Play();
    Trail.Lit.Position = UDim2.fromOffset(v200, 218);
    Trail.Lit.Vine.Image = u197 == "Fallen" and "rbxassetid://120466296325132" or "rbxassetid://127280079950430";
    Trail.Lit.Vine.ImageColor3 = p198.Tint;
    Trail.Lit.Glow.ImageColor3 = p198.Glow;

    if p196 > 0 then
        local Lit = Trail.Lit;
        local math_max_ret = math.max(p199.Duration, 0.01);
        local v203 = {
            Size = UDim2.fromOffset(v202 - v200, 88)
        };
        TweenService:Create(Lit, TweenInfo.new(math_max_ret, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p199.Trail or 0), v203):Play();
    end;

    local Head = Trail.Head;
    Head.Position = UDim2.fromOffset(v200, 262);
    Head.Glow.ImageColor3 = p198.Head;
    Head.Core.BackgroundColor3 = p198.Core;

    if p196 > 0 then
        TweenService:Create(Head.Glow, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p199.Trail or 0), {
            ImageTransparency = 0.1
        }):Play();
        TweenService:Create(Head.Core, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p199.Trail or 0), {
            BackgroundTransparency = 0
        }):Play();
        local math_max_ret = math.max(p199.Duration, 0.01);
        local v204 = {
            Position = UDim2.fromOffset(v202, 262)
        };
        TweenService:Create(Head, TweenInfo.new(math_max_ret, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p199.Trail or 0), v204):Play();
        TweenService:Create(Head.Glow, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p199.End or 0), {
            ImageTransparency = 1
        }):Play();
        TweenService:Create(Head.Core, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p199.End or 0), {
            BackgroundTransparency = 1
        }):Play();
    end;

    if p196 < #p194 then
        Trail.Fog.Visible = true;
        Trail.Fog.Position = UDim2.fromOffset(v202 + 36, 178);
        Trail.Fog.Size = UDim2.fromOffset(math.max(0, 1920 - v202 - 36), 190);
        TweenService:Create(Trail.Fog, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.3), {
            GroupTransparency = 0
        }):Play();
    else
        Trail.Fog.Visible = false;
    end;

    local v205 = 0;

    for i, v in p194 do
        local v206 = p195[i];
        local v207 = i < p196 and "Done" or (i == p196 and "End" or "Ghost");
        local v208 = p199.Trail + (v206 - v200) / 760;

        if v.Kind == "Camp" then
            v205 = v205 + 1;
            local v209 = p193.Templates.Camp:Clone();
            v209.Name = "Camp" .. i;
            v209.Position = UDim2.fromOffset(v206, 262);
            v209.Visible = true;
            v209.Knot.ImageTransparency = 1;
            v209.Glyph.ImageTransparency = 1;
            v209.Glyph.ImageColor3 = v207 == "Ghost" and Color3.fromRGB(90, 90, 90) or Color3.new(1, 1, 1);
            v209.Parent = Nodes;
            TweenService:Create(v209.Knot, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.1), {
                ImageTransparency = 0
            }):Play();
            local v210 = {
                ImageTransparency = v207 == "Ghost" and 0.3 or 0
            };
            TweenService:Create(v209.Glyph, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.1), v210):Play();

            if v207 ~= "Ghost" then
                local KnotLit = v209.KnotLit;
                KnotLit.Image = u197 == "Fallen" and "rbxassetid://74748750188222" or "rbxassetid://87713235093225";
                KnotLit.ImageColor3 = p198.Tint;
                p193:At(v208, function() -- Line: 1023
                    -- upvalues: KnotLit (copy), TweenService (ref)
                    KnotLit.Visible = true;
                    KnotLit.Pop.Scale = 0.6;
                    TweenService:Create(KnotLit.Pop, TweenInfo.new(0.55, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                        Scale = 1
                    }):Play();
                end);
            end;
        else
            local u211 = p193.Templates.Node:Clone();
            u211.Name = "Node" .. i;
            u211.Position = UDim2.fromOffset(v206, 262);
            u211.Visible = true;
            local Kind = v.Kind;
            local v212 = Kind == "Event" and "rbxassetid://129291333537110" or (Kind == "Guardian" and "rbxassetid://73430292596980" or (Kind == "Boss" and "rbxassetid://93943498856646" or "rbxassetid://84669518974796"));
            local v213 = v207 == "Ghost" and Kind ~= "Boss" and "rbxassetid://87218071160057" or (u3[Kind] or "rbxassetid://87218071160057");
            local v214 = v207 == "Ghost" and Color3_fromRGB_ret5 or Color3_fromRGB_ret4;
            u211.Base.Socket.Image = v212;
            u211.Base.Glyph.Image = v213;
            u211.Base.Socket.ImageColor3 = v214;
            u211.Base.Glyph.ImageColor3 = v214;
            u211.Base.Socket.ImageTransparency = 1;
            u211.Base.Glyph.ImageTransparency = 1;
            u211.Lit.Socket.Image = v212;
            u211.Lit.Glyph.Image = v213;

            if v207 == "End" and u197 == "Fallen" then
                u211.Lit.Socket.Image = "rbxassetid://73430292596980";
                u211.Lit.Glyph.Image = "rbxassetid://73332552779430";
            end;

            local v215 = v205 + 1;
            local TideWords = p193.TideWords;
            local v216 = TideWords and (v.Night and TideWords.Night or TideWords.Day) or (v.Night and "NIGHT" or "DAY");
            local Tag = u211.Tag;
            local v217;

            if Kind == "Boss" then
                v217 = string.find(v.Name or "", "Heart") and "THE HEART" or "THE BOSS";
            else
                v217 = v216 .. " " .. v215;
            end;

            Tag.Text = v217;
            u211.Tag.TextColor3 = v207 == "Ghost" and Color3.fromRGB(79, 74, 66) or Color3.fromRGB(140, 132, 117);
            u211.Tag.TextTransparency = 1;
            u211.Title.Text = v207 == "Ghost" and Kind ~= "Boss" and "" or (v.Name or "");
            u211.Title.TextColor3 = v207 == "Ghost" and Color3.fromRGB(79, 74, 66) or Color3.fromRGB(201, 192, 168);
            u211.Title.TextTransparency = 1;
            u211.Parent = Nodes;
            local v218 = {
                ImageTransparency = v207 == "Ghost" and 0.4 or 0
            };
            TweenService:Create(u211.Base.Socket, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.1), v218):Play();
            local v219 = {
                ImageTransparency = v207 == "Ghost" and 0.4 or 0
            };
            TweenService:Create(u211.Base.Glyph, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.1), v219):Play();
            TweenService:Create(u211.Tag, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.1), {
                TextTransparency = 0
            }):Play();
            TweenService:Create(u211.Title, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v207 == "Ghost" and 1.1 or v208 or 0), {
                TextTransparency = 0
            }):Play();

            if v207 ~= "Ghost" then
                p193:At(v208, function() -- Line: 1068
                    -- upvalues: u211 (copy), TweenService (ref)
                    u211.Lit.Visible = true;
                    u211.Lit.Pop.Scale = 0.6;
                    TweenService:Create(u211.Lit.Pop, TweenInfo.new(0.32, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                        Scale = 1.14
                    }):Play();
                    task.delay(0.32, function() -- Line: 1072
                        -- upvalues: u211 (ref), TweenService (ref)
                        if u211.Parent then
                            TweenService:Create(u211.Lit.Pop, TweenInfo.new(0.23, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                                Scale = 1
                            }):Play();
                        end;
                    end);
                end);
            end;
        end;
    end;

    local Burst = Trail.Burst;
    Burst.Position = UDim2.fromOffset(v202, 262);
    Burst.UIStroke.Color = p198.Accent;
    Trail.BurstGlow.Position = UDim2.fromOffset(v202, 262);
    Trail.BurstGlow.ImageColor3 = p198.Accent;
    Trail.EndTag.Position = UDim2.fromOffset(v202, 338);
    Trail.EndTag.Text = p198.Tag;
    Trail.EndTag.TextColor3 = p198.TagColour;
    Trail.Flag.Position = UDim2.fromOffset(v202, 170);

    if p196 > 0 then
        p193:At(p199.End, function() -- Line: 1092
            -- upvalues: Burst (copy), TweenService (ref), Trail (copy), u197 (copy)
            Burst.Grow.Scale = 0.3;
            Burst.UIStroke.Transparency = 0;
            TweenService:Create(Burst.Grow, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 2.8
            }):Play();
            TweenService:Create(Burst.UIStroke, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Transparency = 1
            }):Play();
            Trail.BurstGlow.Size = UDim2.fromOffset(80, 80);
            Trail.BurstGlow.ImageTransparency = 0.05;
            local BurstGlow = Trail.BurstGlow;
            local v220 = {
                ImageTransparency = 1,
                Size = UDim2.fromOffset(260, 260)
            };
            TweenService:Create(BurstGlow, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v220):Play();

            if u197 == "Retreat" then
                Trail.Flag.Pop.Scale = 1.9;
                Trail.Flag.Rotation = -16;
                TweenService:Create(Trail.Flag, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 0,
                    Rotation = 0
                }):Play();
                TweenService:Create(Trail.Flag.Pop, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    Scale = 1
                }):Play();
            end;
        end);
        p193:At(p199.End + 0.12, function() -- Line: 1107
            -- upvalues: Trail (copy), TweenService (ref)
            Trail.EndTag.Pop.Scale = 1.9;
            Trail.EndTag.Rotation = -16;
            TweenService:Create(Trail.EndTag, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                TextTransparency = 0,
                Rotation = 0
            }):Play();
            TweenService:Create(Trail.EndTag.UIStroke, TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Transparency = 0.2
            }):Play();
            TweenService:Create(Trail.EndTag.Pop, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 1
            }):Play();
        end);
    end;
end;

function u14.Banners(p221, p222, p223, p224, p225) -- Line: 1117
    -- upvalues: TweenService (copy)
    local Hall = p221.Shake.Hall;
    local v226 = #p222;
    local math_max_ret = math.max(520, (v226 - 1) * 266 + 224 + 64);
    local math_round_ret = math.round(960 - math_max_ret / 2);
    Hall.Rod.Size = UDim2.fromOffset(math_max_ret, 12);

    for _, v in { Hall.Rod, Hall.FinialL, Hall.FinialR } do
        v.ImageTransparency = 1;
    end;

    Hall.Rod.Position = UDim2.fromOffset(math_round_ret, 334);
    Hall.FinialL.Position = UDim2.fromOffset(math_round_ret - 14, 329);
    Hall.FinialR.Position = UDim2.fromOffset(math_round_ret + math_max_ret - 14, 329);
    local Rod = Hall.Rod;
    local v227 = {
        ImageTransparency = 0,
        Position = UDim2.fromOffset(math_round_ret, 364)
    };
    TweenService:Create(Rod, TweenInfo.new(0.7, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.05), v227):Play();
    local FinialL = Hall.FinialL;
    local v228 = {
        ImageTransparency = 0,
        Position = UDim2.fromOffset(math_round_ret - 14, 359)
    };
    TweenService:Create(FinialL, TweenInfo.new(0.7, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.05), v228):Play();
    local FinialR = Hall.FinialR;
    local v229 = {
        ImageTransparency = 0,
        Position = UDim2.fromOffset(math_round_ret + math_max_ret - 14, 359)
    };
    TweenService:Create(FinialR, TweenInfo.new(0.7, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.05), v229):Play();
    local math_round_ret2 = math.round(960 - ((v226 - 1) * 266 + 224) / 2);

    for i, v in p222 do
        local v230 = p221.Templates.Slot:Clone();
        v230.Name = "Slot" .. i;
        v230.Position = UDim2.fromOffset(math_round_ret2 + (i - 1) * 266, 376);
        v230.Visible = true;
        v230.Parent = Hall.Slots;
        p221:Banner(v230, i, v, p223, p224, p225);
    end;
end;

function u14.CordOf(p231, p232) -- Line: 1144
    -- upvalues: Players (copy)
    local v233 = p232.UserId and Players:GetPlayerByUserId(p232.UserId);

    if not v233 then
        if type(p232.User) == "string" then
            v233 = Players:FindFirstChild(p232.User);
        else
            v233 = false;
        end;
    end;

    return v233 and (v233:IsA("Player") and v233:GetAttribute("GuildCord")) or false;
end;

function u14.LookOf(p234, p235) -- Line: 1149
    -- upvalues: Players (copy), HttpService (copy), BannerData (copy)
    if type(p235.Banner) == "table" then
        return p235.Banner;
    end;

    local v236 = p235.UserId or p235.OwnerId;

    if v236 then
        v236 = Players:GetPlayerByUserId(v236);
    end;

    if v236 then
        v236 = v236:GetAttribute("BannerLook");
    end;

    if type(v236) == "string" then
        local success, result = pcall(HttpService.JSONDecode, HttpService, v236);

        if success and type(result) == "table" then
            return result;
        end;
    end;

    return BannerData.Default;
end;

function u14.Banner(u237, u238, u239, u240, u241, p242, p243) -- Line: 1165
    -- upvalues: LocalPlayer (copy), u3 (copy), ClassData (copy), BannerLook (copy), u4 (copy), LevelMark (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), u2 (copy), u1 (copy), MercData (copy), tween (copy), u7 (copy), Color3_fromRGB_ret (copy)
    local v244 = u240.User == LocalPlayer.Name;
    local Clip = u238.Sag.Swing.Clip;
    local Swing = u238.Sag.Swing;
    local Roll = Swing.Roll;
    local u245 = u237:LookOf(u240);
    local v246 = u3[u240.Class] or (ClassData[u240.Class] and (ClassData[u240.Class].Glyph or "rbxassetid://88377271157318") or "rbxassetid://88377271157318");
    BannerLook.Compose(Clip.Look, u245, {
        Spot = "E",
        Scale = 4,
        ZIndex = 1,
        ClassName = u240.Class,
        Mood = u241 == "Retreat" and "Retreat" or "Victory",
        Cord = u237:CordOf(u240)
    });
    BannerLook.Sigil(Clip.Crest.Glyph, u245, u240.Class, v246);
    Clip.Embers.Image = u4[u240.Class] or "rbxassetid://76093779754774";
    local v247 = u240.LevelFrom or 0;
    local u248 = u240.LevelTo or 0;
    local u249 = v247 < u248;
    Clip.Level.Text = "LV " .. v247;
    LevelMark.Apply(Clip.Level, v247, u240.Mark);
    Clip.XP.Text = "+0";
    u238.ClassLine.Text = string.upper(u240.Class or "") .. "  ·  LV " .. v247 .. (u249 and ("  →  " .. u248 or "") or "");
    u238.Plaque.NameLabel.Text = u240.Name or "Player";
    u238.Plaque.NameLabel.TextColor3 = v244 and Color3_fromRGB_ret3 or Color3_fromRGB_ret2;
    local Fill = Clip.Bar.Fill;
    local math_clamp_ret = math.clamp(u240.BarFrom or 0, 0, 1);
    local math_clamp_ret2 = math.clamp(u240.BarTo or 0, 0, 1);
    Fill.Size = UDim2.fromOffset(math.round(math_clamp_ret * 160), 8);
    Clip.GildClip.Size = UDim2.fromOffset(224, 400);
    local Gild = Clip.GildClip.Gild;
    BannerLook.Sprite(Gild, "Trim_E_Gold_" .. (u245.End or "Swallow"));
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.49, 0),
        NumberSequenceKeypoint.new(0.5, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Offset = Vector2.new(0, -0.5);
    UIGradient.Parent = Gild;
    Gild.ImageTransparency = 1;
    local v250 = p243.Unroll + (u239 - 1) * 0.18;
    local v251 = p243.Act + (u239 - 1) * 0.22;
    local v252 = v250 + 0.8;
    Clip.Size = UDim2.fromOffset(224, 0);
    Roll.Position = UDim2.fromOffset(-6, 390);
    Roll.BackgroundTransparency = 1;
    Roll.UIStroke.Transparency = 1;
    u238.Plaque.ImageTransparency = 1;
    u238.Plaque.NameLabel.TextTransparency = 1;
    u238.Plaque.NameLabel.UIStroke.Transparency = 1;
    u238.ClassLine.TextTransparency = 1;
    u238.Plaque.Position = UDim2.fromOffset(-14, 432);
    u237:At(v250, function() -- Line: 1212
        -- upvalues: Roll (copy), Clip (copy), TweenService (ref), u239 (copy), u237 (copy)
        Roll.Position = UDim2.fromOffset(-6, 390);
        Roll.BackgroundTransparency = 0;
        Roll.UIStroke.Transparency = 0;
        local v253 = {
            Size = UDim2.fromOffset(224, 400)
        };
        TweenService:Create(Clip, TweenInfo.new(0.75, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v253):Play();
        local v254 = {
            Position = UDim2.fromOffset(-6, 790)
        };
        TweenService:Create(Roll, TweenInfo.new(0.75, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v254):Play();
        TweenService:Create(Roll, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.7), {
            BackgroundTransparency = 1
        }):Play();
        TweenService:Create(Roll.UIStroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.7), {
            Transparency = 1
        }):Play();

        if u239 == 1 then
            u237:Play("Unfurl", 0.35);
        end;
    end);
    local Plaque = u238.Plaque;
    local v255 = {
        ImageTransparency = 0,
        Position = UDim2.fromOffset(-14, 416)
    };
    TweenService:Create(Plaque, TweenInfo.new(0.6, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v250 + 0.5 or 0), v255):Play();
    TweenService:Create(u238.Plaque.NameLabel, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v250 + 0.5 or 0), {
        TextTransparency = 0
    }):Play();
    TweenService:Create(u238.Plaque.NameLabel.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v250 + 0.5 or 0), {
        Transparency = 0
    }):Play();
    TweenService:Create(u238.ClassLine, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v250 + 0.5 or 0), {
        TextTransparency = 0
    }):Play();
    local Feast = u238:FindFirstChild("Feast");

    if Feast then
        Feast.Visible = false;

        if u237.FeastUserId and u240.UserId == u237.FeastUserId then
            Feast.Frame.ImageTransparency = 1;
            Feast.Content.Icon.ImageTransparency = 1;
            Feast.Content.Text.TextTransparency = 1;
            u237:At(p243.Plates + 0.3 + (u239 - 1) * 0.16, function() -- Line: 1235
                -- upvalues: Feast (copy), TweenService (ref), u237 (copy)
                Feast.Visible = true;
                Feast.Pop.Scale = 1.8;
                Feast.Rotation = 8;
                TweenService:Create(Feast.Pop, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    Scale = 1
                }):Play();
                TweenService:Create(Feast, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    Rotation = 0
                }):Play();
                TweenService:Create(Feast.Frame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 0
                }):Play();
                TweenService:Create(Feast.Content.Icon, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 0
                }):Play();
                TweenService:Create(Feast.Content.Text, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    TextTransparency = 0
                }):Play();
                u237:Play("Seal", 0.22);
            end);
        end;
    end;

    local v256 = u237.HonourList and u237.HonourList[u239];

    if v256 then
        local Honour = u238.Honour;
        Honour.Content.Text.Text = v256;
        Honour.Frame.ImageTransparency = 1;
        Honour.Content.Star.ImageTransparency = 1;
        Honour.Content.Text.TextTransparency = 1;
        u237:At(p243.Plates + (u239 - 1) * 0.16, function() -- Line: 1255
            -- upvalues: Honour (copy), TweenService (ref), u237 (copy)
            Honour.Visible = true;
            Honour.Pop.Scale = 1.8;
            Honour.Rotation = -8;
            TweenService:Create(Honour.Pop, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 1
            }):Play();
            TweenService:Create(Honour, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Rotation = 0
            }):Play();
            TweenService:Create(Honour.Frame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 0
            }):Play();
            TweenService:Create(Honour.Content.Star, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 0
            }):Play();
            TweenService:Create(Honour.Content.Text, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                TextTransparency = 0
            }):Play();
            u237:Play("Seal", 0.22);
        end);
    end;

    u237:Count(Clip.XP, u240.XP or 0, v252, 1.3, u239 == 1, function(p257) -- Line: 1268
        return "+" .. p257;
    end, function() -- Line: 1270
        -- upvalues: u249 (copy), Clip (copy), u248 (copy), LevelMark (ref), u240 (copy)
        if u249 then
            Clip.Level.Text = "LV " .. u248;
            LevelMark.Apply(Clip.Level, u248, u240.Mark);
        end;
    end);

    if u249 then
        local v258 = {
            Size = UDim2.fromOffset(160, 8)
        };
        TweenService:Create(Fill, TweenInfo.new(0.806, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, v252 or 0), v258):Play();
        u237:At(v252 + 0.806, function() -- Line: 1279
            -- upvalues: Fill (copy), math_clamp_ret2 (copy), TweenService (ref)
            Fill.Size = UDim2.fromOffset(0, 8);
            local v259 = {
                Size = UDim2.fromOffset(math.round(math_clamp_ret2 * 160), 8)
            };
            TweenService:Create(Fill, TweenInfo.new(0.494, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v259):Play();
        end);
        u237:At(v252 + 0.85, function() -- Line: 1283
            -- upvalues: u238 (copy), TweenService (ref)
            u238.LevelUp.Visible = true;
            u238.LevelUp.Pop.Scale = 0.3;
            TweenService:Create(u238.LevelUp.Pop, TweenInfo.new(0.42, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 1
            }):Play();
        end);
    else
        local v260 = {
            Size = UDim2.fromOffset(math.round(math_clamp_ret2 * 160), 8)
        };
        TweenService:Create(Fill, TweenInfo.new(1.3, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, v252 or 0), v260):Play();
    end;

    if v244 and u241 == "Victory" then
        for i = 1, math.min(#p242, 3) do
            local u261 = u237.Templates.FeatSeal:Clone();
            u261.Name = "Seal" .. i;
            u261.Visible = true;
            u261.LayoutOrder = i;
            u261.ImageTransparency = 1;
            u261.Parent = Clip.Feats;
            u237:At(v251 + 0.9 + (i - 1) * 0.2, function() -- Line: 1300
                -- upvalues: u261 (copy), TweenService (ref)
                u261.Pop.Scale = 1.9;
                u261.Rotation = -16;
                TweenService:Create(u261, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 0,
                    Rotation = 0
                }):Play();
                TweenService:Create(u261.Pop, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    Scale = 1
                }):Play();
            end);
            local _ = i;
        end;
    end;

    if u240.Merc and (type(u240.Loot) == "table" and #u240.Loot > 0) then
        Clip.Loot.Visible = true;

        for i, v in u240.Loot do
            local u262 = u237.Templates.LootCard:Clone();
            u262.Name = "Loot" .. i;
            u262.LayoutOrder = i;
            u262.Visible = true;
            local u263 = u2[v.Rarity] or u2.Common;
            u262.Edge.Color = u263;
            u262.Icon.Image = u1[v.Slot] or "rbxassetid://7485051715";
            u262.Icon.ImageColor3 = u263;
            u262.Node.Visible = #MercData.GearNodes(v) > 0;

            if v.Full then
                u262.Icon.ImageTransparency = 0.6;
                u262.Edge.Transparency = 0.6;
            end;

            u262.Pop.Scale = 0;
            u262.MouseEnter:Connect(function() -- Line: 1326
                -- upvalues: Clip (copy), MercData (ref), v (copy), u263 (copy)
                local LootTip = Clip.LootTip;
                LootTip.Title.Text = MercData.GearName(v);
                LootTip.Title.TextColor3 = u263;
                LootTip.Edge.Color = u263;
                local v264 = { v.Rarity .. " " .. v.Slot };
                local v265 = MercData.GearValues(v);

                for _, v2 in MercData.GearStatOrder do
                    local v266 = v265[v2];

                    if v266 then
                        local v267 = v266 == math.floor(v266) and tostring(v266) or string.format("%.1f", v266);
                        table.insert(v264, "+" .. v267 .. (MercData.GearPercent[v2] and "%" or "") .. " " .. MercData.GearStatNames[v2]);
                    end;
                end;

                for _, v2 in MercData.GearNodeInfo(v) do
                    table.insert(v264, string.format("<font color=\"#C08FF0\">%s</font> %s", v2.Title, v2.Text));
                end;

                if v.Full then
                    table.insert(v264, "<font color=\"#C99A86\">Armoury full: not kept</font>");
                end;

                LootTip.Body.Text = table.concat(v264, "\n");
                LootTip.Visible = true;
            end);
            u262.MouseLeave:Connect(function() -- Line: 1349
                -- upvalues: Clip (copy)
                Clip.LootTip.Visible = false;
            end);
            u262.Parent = Clip.Loot;
            u237:At(v251 + 0.9 + (i - 1) * 0.22, function() -- Line: 1353
                -- upvalues: u262 (copy), TweenService (ref), u237 (copy)
                u262.Pop.Scale = 1.9;
                u262.Rotation = -12;
                TweenService:Create(u262.Pop, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    Scale = 1
                }):Play();
                TweenService:Create(u262, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    Rotation = 0
                }):Play();
                u237:Play("Seal", 0.22);
            end);
        end;
    end;

    local u268 = nil;
    u237:At(v250 + 0.8 + (u239 - 1) * 0.45, function() -- Line: 1364, Name: sway
        -- upvalues: u241 (copy), Swing (copy), u268 (ref), tween (ref)
        if u241 == "Retreat" then
            return;
        end;

        Swing.Rotation = -0.7;
        u268 = tween(Swing, 3, {
            Rotation = 0.7
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, -1, true);
    end);

    if u241 == "Fallen" then
        u237:At(v251, function() -- Line: 1372
            -- upvalues: u238 (copy), u7 (ref), u239 (copy), TweenService (ref), BannerLook (ref), Clip (copy), u245 (copy), u240 (copy), u237 (copy), Color3_fromRGB_ret (ref)
            local Sag = u238.Sag;
            local v269 = {
                Rotation = u7[u239] or 0,
                Position = UDim2.fromOffset(0, -378)
            };
            TweenService:Create(Sag, TweenInfo.new(0.42, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v269):Play();
            task.delay(0.42, function() -- Line: 1376
                -- upvalues: Sag (copy), TweenService (ref)
                if Sag.Parent then
                    local v270 = {
                        Position = UDim2.fromOffset(0, -386)
                    };
                    TweenService:Create(Sag, TweenInfo.new(0.7, Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v270):Play();
                end;
            end);
            BannerLook.Compose(Clip.Look, u245, {
                Spot = "E",
                Scale = 4,
                Mood = "Fallen",
                ZIndex = 1,
                ClassName = u240.Class,
                Cord = u237:CordOf(u240)
            });

            for _, v in { Clip.Look.BannerCloth, Clip.Look.BannerPattern } do
                if v.Visible then
                    local ImageColor3 = v.ImageColor3;
                    v.ImageColor3 = Color3.new(math.min(ImageColor3.R / Color3_fromRGB_ret.R, 1), math.min(ImageColor3.G / Color3_fromRGB_ret.G, 1), (math.min(ImageColor3.B / Color3_fromRGB_ret.B, 1)));
                    TweenService:Create(v, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                        ImageColor3 = ImageColor3
                    }):Play();
                end;
            end;

            Clip.Embers.ImageTransparency = 0;
            u238.BurnFlash.ImageTransparency = 0.05;
            TweenService:Create(u238.BurnFlash, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 1
            }):Play();
            local Token = u237.Token;
            task.spawn(function() -- Line: 1393
                -- upvalues: u237 (ref), Token (copy), Clip (ref)
                while u237.Token == Token and Clip.Parent do
                    Clip.Embers.ImageColor3 = Color3.fromRGB(255, math.random(150, 255), math.random(120, 230));
                    task.wait(0.17);
                end;
            end);

            for i, child in u238.Smoke:GetChildren() do
                task.spawn(function() -- Line: 1400
                    -- upvalues: i (copy), u237 (ref), Token (copy), child (copy), TweenService (ref)
                    task.wait(0.1 + (i - 1) * 0.7);

                    while u237.Token == Token and child.Parent do
                        local UDim2_fromOffset_ret = UDim2.fromOffset(math.random(40, 180), math.random(300, 350));
                        child.Position = UDim2_fromOffset_ret;
                        child.Size = UDim2.fromOffset(40, 40);
                        child.BackgroundTransparency = 0.45;
                        local v271 = {
                            BackgroundTransparency = 1,
                            Position = UDim2_fromOffset_ret + UDim2.fromOffset(math.random(-50, 50), -260),
                            Size = UDim2.fromOffset(150, 150)
                        };
                        TweenService:Create(child, TweenInfo.new(3.4, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v271):Play();
                        task.wait(3.4);
                    end;
                end);
            end;
        end);
    elseif u241 == "Victory" then
        u237:At(v251, function() -- Line: 1414
            -- upvalues: Gild (copy), UIGradient (copy), TweenService (ref), u238 (copy), tween (ref)
            Gild.ImageTransparency = 0;
            local v272 = {
                Offset = Vector2.new(0, 0.5)
            };
            TweenService:Create(UIGradient, TweenInfo.new(0.9, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v272):Play();
            u238.BurnFlash.ImageColor3 = Color3.fromRGB(255, 214, 120);
            u238.BurnFlash.ImageTransparency = 0.2;
            TweenService:Create(u238.BurnFlash, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 1
            }):Play();
            TweenService:Create(u238.Halo, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 0.62
            }):Play();
            task.delay(1.2, function() -- Line: 1421
                -- upvalues: u238 (ref), tween (ref)
                if u238.Parent then
                    tween(u238.Halo, 2.6, {
                        ImageTransparency = 0.8
                    }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, -1, true);
                end;
            end);
        end);
    else
        u237:At(v251, function() -- Line: 1428
            -- upvalues: u268 (ref), Swing (copy), Roll (copy), Clip (copy), TweenService (ref)
            if u268 then
                u268:Cancel();
            end;

            Swing.Rotation = 0;
            Roll.Position = UDim2.fromOffset(-6, 790);
            Roll.BackgroundTransparency = 0;
            Roll.UIStroke.Transparency = 0;
            local v273 = {
                Size = UDim2.fromOffset(224, 328)
            };
            TweenService:Create(Clip, TweenInfo.new(1, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, 0), v273):Play();
            local v274 = {
                Position = UDim2.fromOffset(-6, 718)
            };
            TweenService:Create(Roll, TweenInfo.new(1, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, 0), v274):Play();
        end);
    end;
end;

function u14.Road(p275, p276, p277, p278, p279, p280) -- Line: 1442
    -- upvalues: u6 (copy), TweenService (copy)
    local Road = p275.Shake.Road;
    local Content = Road.Content;
    local v281 = p278[p279];
    local v282 = 0;
    local v283 = 0;
    local v284 = 0;
    local v285 = {};
    local v286 = 0;

    for i, v in p278 do
        if v.Kind == "Camp" then
            if i <= p279 then
                v286 = v286 + 1;
            end;
        else
            v282 = v282 + 1;

            if i <= p279 then
                v283 = v283 + 1;

                if v.Cleared then
                    v284 = v284 + 1;
                end;
            end;

            if v.Kind == "Guardian" and v.Cleared then
                table.insert(v285, v.Name);
            end;
        end;
    end;

    local v287 = nil;

    for i = p279, 1, -1 do
        if p278[i].Kind ~= "Camp" then
            v287 = p278[i];
            break;
        end;

        local _ = i;
    end;

    local v288 = 0;

    for i = 1, p279 do
        if p278[i] == v287 then
            break;
        end;

        local v289;

        if p278[i].Kind == "Camp" then
            v288 = v288 + 1;
            v289 = i;
        else
            v289 = i;
        end;
    end;

    local TideWords = p275.TideWords;
    local v290;

    if v287 then
        if v287.Night then
            v290 = TideWords and TideWords.Night or "NIGHT";
        else
            v290 = TideWords and TideWords.Day or "DAY";
        end;
    else
        v290 = "";
    end;

    local v291 = v287 and string.upper((string.sub(v290, 1, 1))) .. string.lower((string.sub(v290, 2))) .. " " .. v288 + 1 or "The Road";

    if p277 == "Victory" then
        Content.Place.Text = v281 and (v281.Kind == "Boss" and string.find(v281.Name or "", "Heart")) and "The Heart" or v291;
        Content.PlaceName.Text = v281 and v281.Name or "";
        Content.RoadLine.Text = `All {v282} roads walked`;
    elseif p277 == "Retreat" then
        Content.Place.Text = v291;
        local PlaceName = Content.PlaceName;
        local v292;

        if v281 and v281.Kind == "Camp" then
            local v293 = u6[v286];

            if not v293 then
                local v294 = v286 % 100;
                v293 = v286 .. (v294 >= 11 and v294 <= 13 and "th" or (({ "st", "nd", "rd" })[v286 % 10] or "th"));
            end;

            v292 = `Turned back after the {v293} camp` or `Turned back after {v287 and v287.Name or "the first road"}`;
        else
            v292 = `Turned back after {v287 and v287.Name or "the first road"}`;
        end;

        PlaceName.Text = v292;
        Content.RoadLine.Text = `Turned back after {v284} of {v282} roads`;
    else
        Content.Place.Text = v291;
        Content.PlaceName.Text = v281 and v281.Name or "";
        local v295 = v283 % 100;
        Content.RoadLine.Text = `Fell on the {v283 .. (v295 >= 11 and v295 <= 13 and "th" or (({ "st", "nd", "rd" })[v283 % 10] or "th"))} of {v282} roads`;
    end;

    Content.GuardNote.Text = #v285 > 0 and table.concat(v285, ", ") or "";
    Road.Position = UDim2.fromOffset(23, 423);
    local v296 = {
        GroupTransparency = 0,
        Position = UDim2.fromOffset(23, 383)
    };
    TweenService:Create(Road, TweenInfo.new(1.1, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p280.Plates or 0), v296):Play();
    p275:Count(Content.Encounters.Value, p276.EncountersCleared or 0, p280.Count, 0.7, true);
    p275:Count(Content.Slain.Value, p276.EnemiesDefeated or 0, p280.Count + 0.12, 0.9, false);
    p275:Count(Content.Turns.Value, p276.TurnsPlayed or 0, p280.Count + 0.24, 1, false);
    p275:Count(Content.Guardians.Value, p276.GuardiansSlain or 0, p280.Count + 0.36, 0.5, false);
    local Time = Content:FindFirstChild("Time");

    if Time then
        local v297 = tonumber(p276.RunSeconds) or 0;
        local math_floor_ret = math.floor(v297);
        local math_max_ret = math.max(0, math_floor_ret);
        Time.Visible = p276.RunSeconds ~= nil;
        p275:Count(Time.Value, math_max_ret, p280.Count + 0.48, 1, false, function(p298) -- Line: 1509
            local v299 = p298 // 3600;
            local v300 = p298 // 60 % 60;
            local v301 = p298 % 60;

            return v299 > 0 and string.format("%d:%02d:%02d", v299, v300, v301) or string.format("%d:%02d", v300, v301);
        end);
    end;
end;

function u14.Spoils(u302, p303, p304, p305, p306, p307) -- Line: 1516
    -- upvalues: TweenService (copy), Color3_fromRGB_ret2 (copy)
    local Spoils = u302.Shake.Spoils;
    local Content = Spoils.Content;
    local u308 = p303.Dread or 0;
    local Seal = Content.Seal;
    Seal.Number.Text = tostring(u308);
    Seal.ImageColor3 = u308 > 0 and Color3.fromRGB(196, 46, 34) or Color3.fromRGB(90, 84, 78);
    Seal.ImageTransparency = 1;
    Seal.Number.TextTransparency = 1;
    local Challenge = p304.Challenge;
    Content.Sworn.Text = Challenge and "Today\'s Road" or (u308 > 0 and (`Sworn at Dread {u308}` or "No vows sworn") or "No vows sworn");
    Content.Bonus.Text = u308 > 0 and (`+{p304.XPBonus or 0}% CLASS XP` or "SWEAR VOWS IN THE LOBBY FOR MORE") or "SWEAR VOWS IN THE LOBBY FOR MORE";
    local v309 = p304.PartyXPPercent or 0;

    if v309 > 0 then
        Content.Bonus.Text = u308 > 0 and `+{p304.XPBonus or 0}% CLASS XP  ·  PARTY +{v309}%` or `PARTY OF {p304.PartySize or 2}  ·  +{v309}% CLASS XP`;
    end;

    if Challenge and (Challenge.Attempt and Challenge.Attempt > 0) then
        Content.Bonus.Text = `DREAD {u308}  ·  TRY {Challenge.Attempt} OF {Challenge.Attempts or 3}`;
    elseif Challenge then
        Content.Bonus.Text = `DREAD {u308}  ·  +{p304.XPBonus or 0}% CLASS XP`;
    end;

    local v310 = p303.Vows or {};
    local v311 = #v310 > 7 and 6 or #v310;

    for i = 1, v311 do
        local v312 = v310[i];
        local u313 = u302.Templates.Chip:Clone();
        u313.Name = "Chip" .. i;
        u313.LayoutOrder = i;
        u313.Visible = true;
        u313.Glyph.Image = v312.Image or "";
        u313.Pop.Scale = 0.3;
        u313.Frame.ImageTransparency = 1;
        u313.Glyph.ImageTransparency = 1;
        u313.Parent = Content.Chips;
        u302:At(p307.Vows + (i - 1) * 0.07, function() -- Line: 1550
            -- upvalues: u313 (copy), TweenService (ref)
            TweenService:Create(u313.Pop, TweenInfo.new(0.42, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 1
            }):Play();
            TweenService:Create(u313.Frame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 0
            }):Play();
            TweenService:Create(u313.Glyph, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 0
            }):Play();
        end);
        local _ = i;
    end;

    if v311 < #v310 then
        local v314 = u302.Templates.Chip:Clone();
        v314.Name = "More";
        v314.LayoutOrder = 99;
        v314.Visible = true;
        v314.Glyph.Image = "";
        local TextLabel = Instance.new("TextLabel");
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.FontFace = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Bold);
        TextLabel.TextSize = 20;
        TextLabel.TextColor3 = Color3_fromRGB_ret2;
        TextLabel.Text = "+" .. #v310 - v311;
        TextLabel.ZIndex = 3;
        TextLabel.Parent = v314;
        v314.Parent = Content.Chips;
    end;

    u302:At(p307.Seal, function() -- Line: 1573
        -- upvalues: Seal (copy), TweenService (ref), u308 (copy), u302 (copy)
        Seal.Stamp.Scale = 1.9;
        Seal.Rotation = -16;
        TweenService:Create(Seal, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 0,
            Rotation = 0
        }):Play();
        TweenService:Create(Seal.Number, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            TextTransparency = 0
        }):Play();
        TweenService:Create(Seal.Stamp, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 1
        }):Play();

        if u308 > 0 then
            u302:Play("Seal", 0.5);
        end;
    end);
    local Runes = Content.Runes;
    local v315 = p304.Runes or 0;
    local v316 = v315 > 0;
    Runes.Paid.Visible = v316;
    Runes.Note.Visible = not v316;

    if v316 then
        u302:Count(Runes.Paid.Value, v315, p307.Runes, 0.7, true, function(p317) -- Line: 1590
            return "+" .. p317;
        end);
        local u318 = {};

        local function addPart(p319, p320) -- Line: 1594
            -- upvalues: u318 (copy)
            if p320 and p320 > 0 then
                local v321 = `{p319} <font color="#e2bd7e">{p320}</font>`;
                table.insert(u318, v321);
            end;
        end;

        local v322 = p304.Challenge and (p304.Challenge.StreakRunes or 0) or 0;
        local v323 = (p304.ChallengeRunes or 0) - v322;

        if v323 and v323 > 0 then
            local v324 = `first clear <font color="#e2bd7e">{v323}</font>`;
            table.insert(u318, v324);
        end;

        local v325 = `{p304.Challenge and (p304.Challenge.Streak or 0) or 0}-day streak`;

        if v322 and v322 > 0 then
            local v326 = `{v325} <font color="#e2bd7e">{v322}</font>`;
            table.insert(u318, v326);
        end;

        local v327 = p304.ClearRunes or (p304.CampRunes == nil and v315 and v315 or 0);

        if v327 and v327 > 0 then
            local v328 = `clear <font color="#e2bd7e">{v327}</font>`;
            table.insert(u318, v328);
        end;

        local v329 = (p304.Camps or 0) == 1 and "camp" or `{p304.Camps or 0} camps`;
        local CampRunes = p304.CampRunes;

        if CampRunes and CampRunes > 0 then
            local v330 = `{v329} <font color="#e2bd7e">{CampRunes}</font>`;
            table.insert(u318, v330);
        end;

        local v331 = (p304.Trophies or 0) == 1 and "boss" or `{p304.Trophies or 0} bosses`;
        local TrophyRunes = p304.TrophyRunes;

        if TrophyRunes and TrophyRunes > 0 then
            local v332 = `{v331} <font color="#e2bd7e">{TrophyRunes}</font>`;
            table.insert(u318, v332);
        end;

        local SalvageRunes = p304.SalvageRunes;

        if SalvageRunes and SalvageRunes > 0 then
            local v333 = `materials <font color="#e2bd7e">{SalvageRunes}</font>`;
            table.insert(u318, v333);
        end;

        local v334 = `+{p304.BoostPercent or 0}% boost`;
        local BoostRunes = p304.BoostRunes;

        if BoostRunes and BoostRunes > 0 then
            local v335 = `{v334} <font color="#e2bd7e">{BoostRunes}</font>`;
            table.insert(u318, v335);
        end;

        local GuildRunes = p304.GuildRunes;

        if GuildRunes and GuildRunes > 0 then
            local v336 = `guild <font color="#e2bd7e">{GuildRunes}</font>`;
            table.insert(u318, v336);
        end;

        local v337 = `party +{p304.PartyPercent or 0}%`;
        local PartyRunes = p304.PartyRunes;

        if PartyRunes and PartyRunes > 0 then
            local v338 = `{v337} <font color="#e2bd7e">{PartyRunes}</font>`;
            table.insert(u318, v338);
        end;

        Runes.Paid.Words.Source.Text = table.concat(u318, "  ·  ");
        local Source = Runes.Paid.Words.Source;
        local v339 = Source.Text:gsub("<[^>]+>", "");
        local v340 = 13;

        while v340 > 10 and Runes.Paid.Size.X.Offset - 12 - #("+" .. v315) * Runes.Paid.Value.TextSize * 0.43 < utf8.len(v339) * v340 * 0.34 do
            v340 = v340 - 1;
        end;

        Source.TextSize = v340;
    else
        Runes.Note.Text = "No runes";
    end;

    local v341;

    if p305 == "Victory" then
        v341 = #p306 > 0;
    else
        v341 = false;
    end;

    Content.FeatsLabel.Visible = v341;
    Content.Feats.Visible = v341;

    if v341 then
        local v342 = #p306 > 6 and (#p306 - 5 or 0) or 0;
        local table_clone_ret = table.clone(p306);

        if v342 > 0 then
            table_clone_ret = table.move(p306, 1, 5, 1, {});
            local v343 = `and {v342} more`;
            table.insert(table_clone_ret, v343);
        end;

        for i, v in table_clone_ret do
            local u344 = u302.Templates.Feat:Clone();
            u344.Name = "Feat" .. i;
            u344.LayoutOrder = i;
            u344.Visible = true;
            u344.Content.Text.Text = v;
            u344.Frame.ImageTransparency = 1;
            u344.Content.Seal.ImageTransparency = 1;
            u344.Content.Text.TextTransparency = 1;
            u344.Parent = Content.Feats;
            u302:At(p307.Feat + (i - 1) * 0.22, function() -- Line: 1642
                -- upvalues: u344 (copy), TweenService (ref), u302 (copy)
                u344.Pop.Scale = 1.6;
                TweenService:Create(u344.Pop, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    Scale = 1
                }):Play();
                TweenService:Create(u344.Frame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 0
                }):Play();
                TweenService:Create(u344.Content.Seal, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 0
                }):Play();
                TweenService:Create(u344.Content.Text, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    TextTransparency = 0
                }):Play();
                u302:Play("Seal", 0.35);
            end);
        end;
    end;

    local v345 = not v341;

    if v345 then
        if u308 > 0 and p305 ~= "Victory" then
            v345 = p304.PendingFeats and #p304.PendingFeats > 0;
        else
            v345 = false;
        end;
    end;

    Content.FeatLine.Visible = v345 == true;

    if v345 then
        local Text = Content.FeatLine.Text;
        local PendingFeats = p304.PendingFeats;
        local v346;

        if #PendingFeats <= 1 then
            v346 = PendingFeats[1] or "";
        else
            v346 = table.concat(PendingFeats, ", ", 1, #PendingFeats - 1) .. " and " .. PendingFeats[#PendingFeats];
        end;

        Text.Text = `Clear Dread {u308} for {v346}`;
    end;

    local Challenge2 = Content:FindFirstChild("Challenge");

    if Challenge2 then
        Challenge2.Visible = Challenge ~= nil;
    end;

    if Challenge2 and Challenge then
        Content.FeatsLabel.Visible = false;
        Content.Feats.Visible = false;
        Content.FeatLine.Visible = false;
        local Well = Challenge2.Well;
        local v347 = Challenge.Attempts or 3;
        local v348;

        if Challenge.Attempt then
            v348 = math.max(v347 - Challenge.Attempt, 0) or nil;
        else
            v348 = nil;
        end;

        if p305 == "Victory" and Challenge.Seconds then
            local Seconds = Challenge.Seconds;
            local v349 = Seconds // 3600;
            local v350 = Seconds % 3600 // 60;
            Well.Time.Text = v349 > 0 and string.format("%dh %02dm", v349, v350) or string.format("%dm %02ds", v350, Seconds % 60);
            Well.Time.TextSize = 30;
            Well.Tag.Text = Challenge.First and "FIRST CLEAR" or (Challenge.Best and "BEST TIME" or "CLEARED");
            Well.Tag.TextColor3 = Color3.fromRGB(255, 212, 121);
            local v351 = Challenge.Clears or 0;
            Challenge2.Line.Text = `STREAK {Challenge.Streak or 0}  ·  {v351} {v351 == 1 and "CLEAR" or "CLEARS"}`;
        else
            local math_min_ret = math.min((p303.EncountersCleared or 0) + 1, 13);
            local v352 = p305 == "Retreat" and "Turned back" or "Fell";
            Well.Time.Text = math_min_ret > 12 and `{v352} at the boss` or `{v352} at stop {math_min_ret}`;
            Well.Time.TextSize = 24;
            Well.Tag.Text = v348 and (`{v348} {v348 == 1 and "TRY" or "TRIES"} LEFT` or "") or "";
            Well.Tag.TextColor3 = Color3.fromRGB(240, 150, 140);
            Challenge2.Line.Text = Challenge.Offered and `A CLEAR PAYS {Challenge.Offered} RUNES` or "";
        end;
    end;

    Spoils.Position = UDim2.fromOffset(1499, 423);
    local v353 = {
        GroupTransparency = 0,
        Position = UDim2.fromOffset(1499, 383)
    };
    TweenService:Create(Spoils, TweenInfo.new(1.1, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p307.Plates + 0.12 or 0), v353):Play();
end;

function u14.Herald(p354, p355, p356) -- Line: 1694
    -- upvalues: TweenService (copy)
    local Herald = p354.Shake.Herald;

    if #p355 == 0 then
        Herald.Visible = false;

        return;
    end;

    Herald.Visible = true;
    Herald.Row.Label.Text = p355[1].Heading or (#p355 > 1 and "NEW VOWS STIR" or "A NEW VOW STIRS");
    local math_min_ret = math.min(#p355, 2);

    for i = 1, math_min_ret do
        local v357 = p355[i];
        local v358 = p354.Templates.HeraldVow:Clone();
        v358.Name = "Vow" .. i;
        v358.LayoutOrder = i;
        v358.Visible = true;
        v358.Glyph.Image = v357.Image or "rbxassetid://132864503011794";
        v358.Glyph.ImageColor3 = v357.Image and Color3.new(1, 1, 1) or Color3.fromRGB(196, 46, 34);
        v358.VowName.Text = v357.Name or "";
        v358.Why.Text = v357.Why or "";
        v358.Parent = Herald.Row;
        local _ = i;
    end;

    if math_min_ret < #p355 then
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "More";
        TextLabel.BackgroundTransparency = 1;
        TextLabel.AutomaticSize = Enum.AutomaticSize.X;
        TextLabel.Size = UDim2.fromOffset(0, 58);
        TextLabel.FontFace = Font.new("rbxassetid://12187606624", Enum.FontWeight.Bold, Enum.FontStyle.Italic);
        TextLabel.TextSize = 18;
        TextLabel.TextColor3 = Color3.fromRGB(215, 154, 134);
        TextLabel.Text = `and {#p355 - math_min_ret} more`;
        TextLabel.LayoutOrder = 10;
        TextLabel.Parent = Herald.Row;
    end;

    Herald.Position = UDim2.fromOffset(480, 922);
    local v359 = {
        GroupTransparency = 0,
        Position = UDim2.fromOffset(480, 882)
    };
    TweenService:Create(Herald, TweenInfo.new(1.1, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p356.Herald or 0), v359):Play();
end;

function u14.SealStrip(u360, p361, p362, p363) -- Line: 1732
    -- upvalues: VowData (copy), u13 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret9 (copy), TweenService (copy), tween (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret11 (copy)
    local SealStrip = u360.Shake:FindFirstChild("SealStrip");

    if not SealStrip then
        return false;
    end;

    local Seal = p361.Seal;

    if type(Seal) ~= "table" or (Seal.After or 0) <= (Seal.Before or 0) then
        SealStrip.Visible = false;

        return false;
    end;

    local u364 = Seal.Before or 0;
    local u365 = Seal.After or 0;
    local u366 = VowData.SealLadder();
    local u367 = VowData.NextSeal(u365);
    local v368 = p361.Class or "Hero";
    SealStrip.Visible = true;
    SealStrip.Kicker.Text = string.upper((`{v368}'s seal`));
    local v369 = {};

    for _, v in u366 do
        if u364 < v and v <= u365 then
            table.insert(v369, v);
        end;
    end;

    SealStrip.Title.Text = #v369 >= 2 and `Seals {v369[#v369 - 1]} and {v369[#v369]} broken` or `Seal {u365} broken`;
    local v370 = {};

    for _, v in p362 do
        if v.Name then
            table.insert(v370, v.Name);
        end;
    end;

    local v371;

    if #v370 == 0 and u367 then
        v371 = "Your next clear opens";

        for _, v in VowData.Vows do
            local v372 = v;

            for i, v2 in v.Ranks do
                if v2.Unlock and v2.Unlock.Clear == u367 then
                    local Name = v372.Name;
                    local v373 = #v372.Ranks > 1 and (" " .. (u13[i] or tostring(i)) or "") or "";
                    table.insert(v370, Name .. v373);
                end;
            end;
        end;
    else
        v371 = "Now open";
    end;

    local v374 = {};

    for i = 1, math.min(#v370, 2) do
        local v375 = `<b>{v370[i]}</b>`;
        table.insert(v374, v375);
        local _ = i;
    end;

    local table_concat_ret = table.concat(v374, ", ");

    if #v370 > 2 then
        table_concat_ret = table_concat_ret .. ` and {#v370 - 2} more`;
    end;

    SealStrip.Opens.Text = #v370 > 0 and `{v371}: {table_concat_ret}` or "";
    local Track = SealStrip.Track;
    local Fill = Track.Fill;
    local u376 = Track.Size.X.Offset - 12;
    local v377 = 0;

    for _, child in SealStrip.Nums:GetChildren() do
        if child:GetAttribute("Index") then
            v377 = v377 + 1;
        end;
    end;

    local math_min_ret = math.min(v377, #u366);

    local function centre(p378) -- Line: 1790
        -- upvalues: u376 (copy), math_min_ret (ref)
        return math.round((p378 - 0.5) * u376 / math_min_ret);
    end;

    local function fillAt(p379) -- Line: 1793
        -- upvalues: math_min_ret (ref), u366 (copy), u376 (copy)
        if p379 <= 0 then
            return 0;
        end;

        local v380 = 0;
        local v381 = 0;

        for i = 1, math_min_ret do
            local v382 = u366[i];
            local math_round_ret = math.round((i - 0.5) * u376 / math_min_ret);

            if p379 <= v382 then
                local v383 = v380 + (math_round_ret - v380) * (p379 - v381) / math.max(v382 - v381, 1);

                return math.round(v383);
            end;

            v381 = v382;
            v380 = math_round_ret;
            local _ = i;
        end;

        return u376;
    end;

    local u384 = {};

    for _, child in SealStrip.Nums:GetChildren() do
        local Attribute = child:GetAttribute("Index");

        if Attribute then
            u384[Attribute] = child;
            child.Visible = Attribute <= math_min_ret;

            if Attribute <= math_min_ret then
                local v385 = u366[Attribute];
                child.Position = UDim2.fromOffset(6 + math.round((Attribute - 0.5) * u376 / math_min_ret), 0);
                child.Label.Text = tostring(v385);
                local v386 = v385 <= u364;
                child.Rivet.ImageColor3 = v386 and Color3_fromRGB_ret8 or Color3_fromRGB_ret13;
                child.Rivet.ImageTransparency = v386 and 0 or 0.5;
                child.Label.TextColor3 = v386 and Color3_fromRGB_ret10 or Color3_fromRGB_ret12;
                child.Glow.ImageTransparency = 1;
            end;
        end;
    end;

    for _, child in Track.Ticks:GetChildren() do
        local Attribute = child:GetAttribute("Index");

        if Attribute then
            child.Visible = Attribute <= math_min_ret;
            child.Position = UDim2.fromOffset(5 + math.round((Attribute - 0.5) * u376 / math_min_ret), 4);
            local v387 = (u366[Attribute] or (1 / 0)) <= u364;
            child.BackgroundColor3 = v387 and Color3.fromRGB(255, 236, 210) or Color3.fromRGB(232, 220, 192);
            child.BackgroundTransparency = v387 and 0.1 or 0.82;
        end;
    end;

    local u388 = fillAt(u364);
    local u389 = fillAt(u365);
    Fill.Size = UDim2.fromOffset(u388, 14);
    Fill.Visible = true;
    Track.TipGlow.Position = UDim2.fromOffset(6 + u388, 13);
    Track.TipGlow.Visible = true;
    Track.TipGlow.ImageTransparency = u388 > 0 and 0.25 or 1;
    Fill.Flow.Position = UDim2.fromOffset(0, -40);
    local OldSeal = SealStrip.OldSeal;
    local NewSeal = SealStrip.NewSeal;
    OldSeal.Number.Text = u364 > 0 and (tostring(u364) or "") or "";
    OldSeal.ImageColor3 = u364 > 0 and Color3_fromRGB_ret8 or Color3_fromRGB_ret9;
    OldSeal.ImageTransparency = 0;
    OldSeal.Number.TextTransparency = 0;
    OldSeal.Rotation = 0;

    for _, child in OldSeal.Cracks:GetChildren() do
        child.Size = UDim2.fromOffset(0, 2);
    end;

    NewSeal.Number.Text = tostring(u365);
    NewSeal.ImageTransparency = 1;
    NewSeal.Number.TextTransparency = 1;
    NewSeal.Number.UIStroke.Transparency = 1;
    NewSeal.Stamp.Scale = 1;
    SealStrip.Burst.ImageTransparency = 1;
    SealStrip["Dot" .. 1].BackgroundTransparency = 0.85;
    SealStrip["Dot" .. 2].BackgroundTransparency = 0.85;
    SealStrip["Dot" .. 3].BackgroundTransparency = 0.85;

    for _, v in { "Title", "Opens" } do
        SealStrip[v].TextTransparency = 1;
    end;

    SealStrip.Title.UIStroke.Transparency = 1;
    local Herald = p363.Herald;
    SealStrip.Position = UDim2.fromOffset(480, 914);
    local v390 = {
        GroupTransparency = 0,
        Position = UDim2.fromOffset(480, 874)
    };
    TweenService:Create(SealStrip, TweenInfo.new(1.1, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, Herald or 0), v390):Play();
    u360:At(Herald + 0.1, function() -- Line: 1867
        -- upvalues: tween (ref), Fill (copy)
        tween(Fill.Flow, 5, {
            Position = UDim2.fromOffset(-96, -40)
        }, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, -1);
    end);
    u360:At(Herald + 0.75, function() -- Line: 1870
        -- upvalues: OldSeal (copy), TweenService (ref), u360 (copy)
        for i, child in OldSeal.Cracks:GetChildren() do
            local v391 = {
                Size = UDim2.fromOffset(child:GetAttribute("Length") or 16, 2)
            };
            TweenService:Create(child, TweenInfo.new(0.14, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, (i - 1) * 0.05 or 0), v391):Play();
        end;

        u360:Play("Locked", 0.4);
        task.spawn(function() -- Line: 1875
            -- upvalues: OldSeal (ref)
            for _, v in { -9, 7, -5, 3, 0 } do
                OldSeal.Rotation = v;
                task.wait(0.05);
            end;
        end);
    end);
    u360:At(Herald + 1.05, function() -- Line: 1882
        -- upvalues: OldSeal (copy), Color3_fromRGB_ret9 (ref), TweenService (ref), SealStrip (copy), Fill (copy), u389 (copy), Track (copy), math_min_ret (ref), u366 (copy), u364 (copy), u365 (copy), u384 (copy), u388 (copy), u376 (copy), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret10 (ref)
        local v392 = {
            ImageTransparency = 0.1,
            ImageColor3 = Color3_fromRGB_ret9
        };
        TweenService:Create(OldSeal, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v392):Play();
        TweenService:Create(OldSeal.Number, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            TextTransparency = 0.2
        }):Play();

        for i = 1, 3 do
            TweenService:Create(SealStrip["Dot" .. i], TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, i * 0.08 or 0), {
                BackgroundTransparency = 0
            }):Play();
            local _ = i;
        end;

        local v393 = {
            Size = UDim2.fromOffset(u389, 14)
        };
        TweenService:Create(Fill, TweenInfo.new(0.75, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, 0), v393):Play();
        local TipGlow = Track.TipGlow;
        local v394 = {
            ImageTransparency = 0.15,
            Position = UDim2.fromOffset(6 + u389, 13)
        };
        TweenService:Create(TipGlow, TweenInfo.new(0.75, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, 0), v394):Play();

        for i = 1, math_min_ret do
            local v395 = u366[i];
            local v396;

            if u364 < v395 and v395 <= u365 then
                local u397 = u384[i];
                local v398;

                if u388 < u389 then
                    local v399 = (math.round((i - 0.5) * u376 / math_min_ret) - u388) / (u389 - u388);
                    v398 = math.clamp(v399, 0, 1) or 1;
                else
                    v398 = 1;
                end;

                task.delay(0.75 * (0.25 + v398 * 0.7), function() -- Line: 1896
                    -- upvalues: SealStrip (ref), u397 (copy), Color3_fromRGB_ret8 (ref), Color3_fromRGB_ret2 (ref), TweenService (ref), Color3_fromRGB_ret10 (ref), Track (ref), i (copy)
                    if not SealStrip.Visible then
                        return;
                    end;

                    u397.Rivet.ImageColor3 = Color3_fromRGB_ret8;
                    u397.Rivet.ImageTransparency = 0;
                    u397.Label.TextColor3 = Color3_fromRGB_ret2;
                    u397.Glow.ImageTransparency = 0.1;
                    TweenService:Create(u397.Glow, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                        ImageTransparency = 1
                    }):Play();
                    local v400 = {
                        TextColor3 = Color3_fromRGB_ret10
                    };
                    TweenService:Create(u397.Label, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v400):Play();
                    local v401 = Track.Ticks:FindFirstChild("Tick" .. i);

                    if v401 then
                        v401.BackgroundColor3 = Color3.fromRGB(255, 236, 210);
                        v401.BackgroundTransparency = 0.1;
                        v401.Size = UDim2.fromOffset(2, 26);
                        v401.Position = UDim2.fromOffset(v401.Position.X.Offset, 0);
                        local v402 = {
                            Size = UDim2.fromOffset(2, 18),
                            Position = UDim2.fromOffset(v401.Position.X.Offset, 4)
                        };
                        TweenService:Create(v401, TweenInfo.new(0.4, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v402):Play();
                    end;
                end);
                v396 = i;
            else
                v396 = i;
            end;
        end;
    end);
    u360:At(Herald + 1.75, function() -- Line: 1916
        -- upvalues: NewSeal (copy), TweenService (ref), SealStrip (copy), u360 (copy), tween (ref), Track (copy), u367 (copy), u366 (copy), u384 (copy), Color3_fromRGB_ret11 (ref)
        NewSeal.Stamp.Scale = 1.9;
        NewSeal.Rotation = -16;
        TweenService:Create(NewSeal, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 0,
            Rotation = 0
        }):Play();
        TweenService:Create(NewSeal.Stamp, TweenInfo.new(0.34, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 1
        }):Play();
        TweenService:Create(NewSeal.Number, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.1), {
            TextTransparency = 0
        }):Play();
        TweenService:Create(NewSeal.Number.UIStroke, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.1), {
            Transparency = 0
        }):Play();
        SealStrip.Burst.ImageTransparency = 0.05;
        SealStrip.Burst.Size = UDim2.fromOffset(90, 72);
        local Burst = SealStrip.Burst;
        local v403 = {
            Size = UDim2.fromOffset(170, 136)
        };
        TweenService:Create(Burst, TweenInfo.new(0.5, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v403):Play();
        TweenService:Create(SealStrip.Burst, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.2), {
            ImageTransparency = 0.6
        }):Play();
        u360:Play("Seal", 0.6);
        u360:Play("Bell", 0.45);
        TweenService:Create(SealStrip.Title, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.15), {
            TextTransparency = 0
        }):Play();
        TweenService:Create(SealStrip.Title.UIStroke, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.15), {
            Transparency = 0
        }):Play();
        TweenService:Create(SealStrip.Opens, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.5), {
            TextTransparency = 0
        }):Play();
        tween(Track.TipGlow, 0.7, {
            ImageTransparency = 0.55
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0.6, -1, true);
        tween(SealStrip.Burst, 2.4, {
            ImageTransparency = 0.82
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 1.4, -1, true);
        local v404 = u367 and table.find(u366, u367);

        if v404 then
            v404 = u384[v404];
        end;

        if v404 then
            v404.Label.TextColor3 = Color3_fromRGB_ret11;
            v404.Rivet.ImageColor3 = Color3_fromRGB_ret11;
            v404.Rivet.ImageTransparency = 0;
            v404.Glow.ImageTransparency = 0.45;
            tween(v404.Glow, 1.1, {
                ImageTransparency = 0.85
            }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, -1, true);
        end;
    end);

    return true;
end;

function u14.Honours(p405, p406) -- Line: 1947
    -- upvalues: u9 (copy)
    local v407 = {};

    if #p406 < 2 then
        return v407;
    end;

    for _, v in u9 do
        local v408 = v;
        local v409 = 0;

        for _, v2 in p406 do
            v409 = math.max(v409, v2.Tally and (v2.Tally[v408.Key] or 0) or 0);
        end;

        if v409 > 0 then
            for i, v2 in p406 do
                if not v407[i] and (v2.Tally and (v2.Tally[v408.Key] or 0) or 0) == v409 then
                    v407[i] = v408.Text;
                    break;
                end;
            end;
        end;
    end;

    return v407;
end;

function u14.BuildTally(p410, p411) -- Line: 1969
    -- upvalues: u8 (copy), u3 (copy), ClassData (copy), LocalPlayer (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), ActionData (copy), commas (copy), Color3_fromRGB_ret6 (copy)
    local Content = p410.Shake.Tally.Content;
    local v412 = 736 / math.max(#p411, 1);
    local math_floor_ret = math.floor(v412);
    local math_min_ret = math.min(math_floor_ret, 260);
    local v413 = {};

    if #p411 > 1 then
        for _, v in u8 do
            if v.Best then
                local v414 = v;
                local v415 = 0;

                for _, v2 in p411 do
                    v415 = math.max(v415, v2.Tally and (v2.Tally[v414.Key] or 0) or 0);
                end;

                v413[v414.Key] = v415 > 0 and v415 and v415 or nil;
            end;
        end;
    end;

    for i, v in p411 do
        local v416 = p410.Templates.TallyHead:Clone();
        v416.Name = "Head" .. i;
        v416.LayoutOrder = i;
        v416.Size = UDim2.fromOffset(math_min_ret, 58);
        v416.Visible = true;
        v416.Crest.Image = u3[v.Class] or (ClassData[v.Class] and (ClassData[v.Class].Glyph or "rbxassetid://88377271157318") or "rbxassetid://88377271157318");
        v416.NameLabel.Text = v.Name or "Player";
        v416.NameLabel.TextColor3 = v.User == LocalPlayer.Name and Color3_fromRGB_ret3 or Color3_fromRGB_ret2;
        local v417 = v.Class and ClassData[v.Class];
        v416.Bar.BackgroundColor3 = v417 and v417.Colour or Color3_fromRGB_ret2;
        v416.Parent = Content.Heads;
    end;

    for i, v in u8 do
        local v418 = p410.Templates.TallyRow:Clone();
        v418.Name = "Row" .. i;
        v418.LayoutOrder = i;
        v418.Visible = true;
        v418.Stripe.Visible = i % 2 == 1;
        v418.Label.Text = v.Label;
        local v419 = v;

        for i2, v2 in p411 do
            local v420 = v2.Tally or {};
            local v421 = v420[v419.Key];
            local v422 = p410.Templates.TallyCell:Clone();
            v422.Name = "Cell" .. i2;
            v422.LayoutOrder = i2;
            v422.Size = UDim2.fromOffset(math_min_ret, 31);
            v422.Visible = true;

            if v419.Key == "Signature" then
                v422.TextSize = 17;
                local v423;

                if v421 then
                    local v424;

                    if v421 then
                        v424 = ActionData[v421];
                    else
                        v424 = v421;
                    end;

                    v423 = `{v424 and v424.Name or (v421 or "None")} ×{v420.SignatureUses or 0}` or "None";
                else
                    v423 = "None";
                end;

                v422.Text = v423;
            elseif v419.Key == "BiggestHit" and ((v421 or 0) > 0 and v420.BiggestSkill) then
                local v425 = commas(v421);
                local BiggestSkill = v420.BiggestSkill;
                local v426;

                if BiggestSkill then
                    v426 = ActionData[BiggestSkill];
                else
                    v426 = BiggestSkill;
                end;

                v422.Text = `{v425} <font size="16" color="#8c8475">{v426 and v426.Name or (BiggestSkill or "None")}</font>`;
            else
                v422.Text = commas(v421 or 0);
            end;

            if v413[v419.Key] and (v421 or 0) == v413[v419.Key] then
                v422.TextColor3 = Color3_fromRGB_ret6;
            end;

            v422.Parent = v418.Cells;
        end;

        v418.Parent = Content.Rows;
    end;
end;

function u14.ToggleTally(u427, p428) -- Line: 2029
    -- upvalues: TweenService (copy)
    local Tally = u427.Shake.Tally;
    u427.TallyOpen = p428;
    u427.Shake.LobbyHolder.TallyButton.Row.Title.Text = p428 and "BANNERS" or "PARTY TALLY";
    u427:Play("ZoneTab", 0.3);
    local u429 = {};
    u427.TallyToken = u429;

    if not p428 then
        u427.Shake.Hall.Visible = true;
        local v430 = {
            GroupTransparency = 1,
            Position = UDim2.fromOffset(429, 367)
        };
        TweenService:Create(Tally, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v430):Play();
        task.delay(0.2, function() -- Line: 2048
            -- upvalues: u427 (copy), u429 (copy), Tally (copy)
            if u427.TallyToken == u429 then
                Tally.Visible = false;
            end;
        end);

        return;
    end;

    Tally.Visible = true;
    Tally.Position = UDim2.fromOffset(429, 375);
    local v431 = {
        GroupTransparency = 0,
        Position = UDim2.fromOffset(429, 355)
    };
    TweenService:Create(Tally, TweenInfo.new(0.35, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v431):Play();
    task.delay(0.3, function() -- Line: 2040
        -- upvalues: u427 (copy), u429 (copy)
        if u427.TallyToken == u429 then
            u427.Shake.Hall.Visible = false;
        end;
    end);
end;

function u14.Button(p432, p433, p434) -- Line: 2056
    -- upvalues: TweenService (copy)
    local LobbyHolder = p432.Shake.LobbyHolder;
    LobbyHolder.LobbyButton.Title.Text = "RETURN TO LOBBY";
    local SealStrip = p432.Shake:FindFirstChild("SealStrip");
    local v435 = SealStrip and SealStrip.Visible and 30 or 0;
    LobbyHolder.Position = UDim2.fromOffset(520, 956 + v435);
    local v436 = {
        GroupTransparency = 0,
        Position = UDim2.fromOffset(520, 940 + v435)
    };
    TweenService:Create(LobbyHolder, TweenInfo.new(0.6, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p434.Button or 0), v436):Play();
end;

function u14.Schedule(u437, u438, p439, p440, p441, p442) -- Line: 2065
    local Shake = u437.Shake;

    if u438 == "Fallen" then
        u437:At(0.47, function() -- Line: 2068
            -- upvalues: u437 (copy)
            u437:Play("Locked", 0.7);
        end);
        u437:At(0.82, function() -- Line: 2069
            -- upvalues: u437 (copy)
            u437:Play("Release", 0.4);
        end);
        u437:At(0.62, function() -- Line: 2070
            -- upvalues: Shake (copy)
            local u443 = { { -9, 4 }, { 8, -5 }, { -6, 3 }, { 5, -2 }, { -3, 2 }, { 2, -1 }, { 0, 0 } };
            task.spawn(function() -- Line: 2072
                -- upvalues: u443 (copy), Shake (ref)
                for _, v in u443 do
                    Shake.Position = UDim2.fromOffset(v[1], v[2]);
                    task.wait(0.075);
                end;

                Shake.Position = UDim2.fromOffset(0, 0);
            end);
        end);
    elseif u438 == "Victory" then
        u437:At(0.42, function() -- Line: 2081
            -- upvalues: u437 (copy)
            u437:Play("Open", 0.6);
        end);
    else
        u437:At(0.42, function() -- Line: 2083
            -- upvalues: u437 (copy)
            u437:Play("Release", 0.5);
        end);
    end;

    local v444 = p440[1] or 960;

    for i = 1, p441 - 1 do
        local v445;

        if p439[i].Kind == "Camp" then
            v445 = i;
        else
            u437:At(p442.Trail + (p440[i] - v444) / 760, function() -- Line: 2088
                -- upvalues: u437 (copy)
                u437:Play("ZoneTab", 0.2);
            end);
            v445 = i;
        end;
    end;

    u437:At(p442.End, function() -- Line: 2091
        -- upvalues: u438 (copy), u437 (copy)
        if u438 == "Fallen" then
            u437:Play("Locked", 0.8);
            u437:Play("Seal", 0.45);

            return;
        end;

        if u438 == "Victory" then
            u437:Play("Seal", 0.55);

            return;
        end;

        u437:Play("Release", 0.55);
    end);
    u437:At(p442.Act, function() -- Line: 2101
        -- upvalues: u438 (copy), u437 (copy)
        if u438 == "Fallen" then
            u437:Play("Release", 0.35);

            return;
        end;

        if u438 ~= "Victory" then
            u437:Play("Roll", 0.4);

            return;
        end;

        u437:Play("Raise", 0.45);
        u437:Play("Bell", 0.45);
    end);

    if Shake.Herald.Visible then
        u437:At(p442.Herald, function() -- Line: 2112
            -- upvalues: u437 (copy)
            u437:Play("Bell", 0.5);
        end);
    end;
end;

return u14;
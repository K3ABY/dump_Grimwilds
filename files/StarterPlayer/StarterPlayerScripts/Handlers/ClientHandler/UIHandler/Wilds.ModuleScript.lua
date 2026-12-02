-- Decompiled with Potassium's decompiler.

local TextService = game:GetService("TextService");
local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local HttpService = game:GetService("HttpService");
local ButtonFX = require(script.Parent.ButtonFX);
local ZoneData = require(game:GetService("ReplicatedStorage").Data.ZoneData);
local GuildCrestPaint = require(ReplicatedStorage.Classes.GuildCrestPaint);

local function tideOf(p1) -- Line: 14
    -- upvalues: ZoneData (copy)
    local GameFolder = game:GetService("ReplicatedStorage"):FindFirstChild("GameFolder");

    if p1 then
        GameFolder = p1;
    elseif GameFolder then
        GameFolder = GameFolder:GetAttribute("Zone");
    end;

    for _, v in ZoneData do
        if type(v) == "table" and v.ZoneName == GameFolder then
            return v.Tide;
        end;
    end;

    return nil;
end;

local function whenText(p2, p3, p4) -- Line: 25
    -- upvalues: tideOf (copy)
    local v5 = tideOf(p4);

    return (v5 and (p2 and v5.Night or v5.Day) or (p2 and "NIGHT" or "DAY")) .. " " .. (p3 or 1);
end;

local function tideTone(p6, p7, p8, p9) -- Line: 31
    -- upvalues: tideOf (copy)
    local v10 = tideOf(p7);

    if v10 and (v10.DayColour and v10.NightColour) then
        return p6 and v10.NightColour or v10.DayColour;
    end;

    if p6 then
        p8 = p9 or p8;
    end;

    return p8;
end;

local LocalPlayer = Players.LocalPlayer;
local Storage = ReplicatedStorage.Storage;
local FunctionUtils = require(ReplicatedStorage.Classes.FunctionUtils);
local KeywordTips = require(ReplicatedStorage.Classes.KeywordTips);
local u11 = {
    Fight = "rbxassetid://103676655072490",
    Event = "rbxassetid://117685425425769",
    Guardian = "rbxassetid://113373450895466",
    Boss = "rbxassetid://102250911968622",
    Unknown = "rbxassetid://125985997182642",
    Camp = "rbxassetid://122434627693921",
    Sun = "rbxassetid://78934954598820",
    Moon = "rbxassetid://114633599702979",
    Glow = "rbxassetid://72295765078418",
    Gloom = "rbxassetid://73145329124734",
    Path = "rbxassetid://125985997182642",
    Check = "rbxassetid://128472852732179"
};
local u12 = {
    ["rbxassetid://79907816071954"] = true,
    ["rbxassetid://131785525953576"] = true,
    ["rbxassetid://132942551847591"] = true
};
local u13 = {
    Bone = Color3.fromRGB(214, 204, 180),
    Frame = Color3.fromRGB(201, 192, 168),
    Violet = Color3.fromRGB(200, 170, 255),
    Dim = Color3.fromRGB(70, 66, 60),
    Red = Color3.fromRGB(216, 67, 58),
    RedGlyph = Color3.fromRGB(240, 120, 110),
    Day = Color3.fromRGB(240, 205, 120),
    Night = Color3.fromRGB(169, 184, 255),
    Text = Color3.fromRGB(242, 234, 215),
    Label = Color3.fromRGB(232, 220, 192),
    Body = Color3.fromRGB(201, 192, 168),
    Muted = Color3.fromRGB(141, 134, 118),
    Gold = Color3.fromRGB(246, 214, 144),
    GoldWell = Color3.fromRGB(240, 192, 96),
    Bad = Color3.fromRGB(244, 182, 174),
    BadWell = Color3.fromRGB(240, 150, 140),
    Arc = Color3.fromRGB(232, 220, 192),
    Urgent = Color3.fromRGB(255, 106, 94),
    Burst = Color3.fromRGB(255, 170, 90),
    White = Color3.new(1, 1, 1)
};
local u14 = {
    Encounter = "SETTING OUT",
    Cleared = "CLEARED",
    Camp = "MAKING CAMP",
    Road = "BREAKING CAMP",
    Resume = "THE ROAD RESUMES"
};
local u15 = {
    Encounter = "THE PARTY SETS OUT",
    Cleared = "MOVING ON",
    Camp = "MAKING CAMP",
    Road = "BREAKING CAMP",
    Resume = "BACK ON THE ROAD"
};
local u16 = {
    Far = 1.04,
    Ground = 1.12,
    Mid = 1.16,
    Near = 1.32
};
local u17 = {
    Far = { 3, 18 },
    Mid = { 6, 14 },
    Near = { 10, 9 }
};
local u18 = {
    TextLabel = { "TextTransparency", "BackgroundTransparency" },
    TextButton = { "TextTransparency", "BackgroundTransparency" },
    ImageLabel = { "ImageTransparency", "BackgroundTransparency" },
    ImageButton = { "ImageTransparency", "BackgroundTransparency" },
    Frame = { "BackgroundTransparency" },
    UIStroke = { "Transparency" }
};

local function tween(p19, p20, p21, p22, p23, p24, p25, p26) -- Line: 103
    -- upvalues: TweenService (copy)
    local v27 = TweenService:Create(p19, TweenInfo.new(p20, p22 or Enum.EasingStyle.Quad, p23 or Enum.EasingDirection.Out, p25 or 0, p26 or false, p24 or 0), p21);
    v27:Play();

    return v27;
end;

local function kindOf(p28) -- Line: 110
    return p28 and (p28.MapType == "Camp" and "Camp" or (p28.EncounterType == "Boss" and "Boss" or ((p28.CardStyle == "Boss" or p28.CardStyle == "Cairn") and "Guardian" or ((p28.EncounterType == "Event" or (p28.EncounterType == "Gather" or p28.MapType == "Gather")) and "Event" or "Fight")))) or "Fight";
end;

local function formatDialogue(p29) -- Line: 119
    local string_gsub_ret = string.gsub(p29, "&", "&amp;");
    local string_gsub_ret2 = string.gsub(string_gsub_ret, "<", "&lt;");
    local string_gsub_ret3 = string.gsub(string_gsub_ret2, ">", "&gt;");
    local string_gsub_ret4 = string.gsub(string_gsub_ret3, "“", "\"");
    local string_gsub_ret5 = string.gsub(string_gsub_ret4, "”", "\"");

    return string.gsub(string_gsub_ret5, "\"(.-)\"", "<i><font color=\"#efe5cf\">“%1”</font></i>");
end;

local function clearFrames(p30) -- Line: 129
    for _, child in p30:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;
end;

local function collectFade(p31) -- Line: 137
    -- upvalues: u18 (copy)
    local u32 = {};

    local function add(p33) -- Line: 139
        -- upvalues: u18 (ref), u32 (copy)
        local v34 = u18[p33.ClassName];

        if not v34 or p33:GetAttribute("NoFade") then
            return;
        end;

        for _, v in v34 do
            local v35 = "Fade" .. v;
            local Attribute = p33:GetAttribute(v35);

            if Attribute == nil then
                Attribute = p33[v];
                p33:SetAttribute(v35, Attribute);
            end;

            if Attribute < 1 then
                table.insert(u32, {
                    Item = p33,
                    Prop = v,
                    Base = Attribute
                });
            end;
        end;
    end;

    add(p31);

    for _, descendant in p31:GetDescendants() do
        add(descendant);
    end;

    return u32;
end;

local Color3_fromRGB_ret = Color3.fromRGB(232, 186, 105);
local Color3_fromRGB_ret2 = Color3.fromRGB(251, 231, 181);
local u36 = {};
u36.__index = u36;

function u36.new(u37) -- Line: 167
    -- upvalues: u36 (copy), ButtonFX (copy)
    local v38 = setmetatable({}, u36);
    v38.Ui = u37;
    v38.Root = u37.MainUI.UI;
    v38.Frame = v38.Root.Wilds;
    v38.Scene = v38.Frame.Scene;
    v38.Ambient = {};
    v38.Flies = {};
    v38.Smoke = {};
    v38.PushTweens = {};
    v38.TrailTweens = {};
    v38.Active = false;
    v38.Fx = ButtonFX.new(v38.Root.Voting:FindFirstChild("ButtonSounds"));
    v38:BuildAmbient();
    v38:BuildFlies();
    v38:BuildSmoke();
    v38:SetNight(false);
    local Retreat = v38.Root.Voting.Stage.Paths.Retreat;
    v38.Fx:Attach(Retreat, {
        Scale = 1.04,
        Press = 0.95,
        Frames = { Retreat.Border }
    });
    local Rest = v38.Root.Voting.Stage.Paths:FindFirstChild("Rest");

    if Rest then
        v38.Fx:Attach(Rest, {
            Scale = 1.04,
            Press = 0.95,
            Frames = { Rest.Border }
        });
    end;

    local Redraw = v38.Root.Voting.Stage.Paths:FindFirstChild("Redraw");

    if Redraw then
        v38.Fx:Attach(Redraw, {
            Scale = 1.04,
            Press = 0.95,
            Frames = { Redraw.Border }
        });
    end;

    u37.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 194
        -- upvalues: u37 (copy)
        u37:ScaleVoteScreens();
    end);
    v38:Scale();
    local DescentScreen = v38.Root:FindFirstChild("DescentScreen");

    if DescentScreen then
        task.spawn(function() -- Line: 200
            -- upvalues: DescentScreen (copy)
            local v39 = { DescentScreen };
            game:GetService("ContentProvider"):PreloadAsync(v39);
        end);
    end;

    return v38;
end;

function u36.Scale(p40) -- Line: 207
    local AbsoluteSize = p40.Ui.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local math_max_ret = math.max(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    p40.Scene.Size = UDim2.fromOffset(math.ceil(math_max_ret * 1920), (math.ceil(math_max_ret * 1080)));
end;

function u36.SceneSets(p41) -- Line: 214
    local Scene = p41.Scene;
    local v42 = { Scene.Day, Scene.Night };

    for _, v in { "HollowGlow", "HollowGloom" } do
        local v43 = Scene:FindFirstChild(v);

        if v43 then
            table.insert(v42, v43);
        end;
    end;

    return v42;
end;

function u36.BuildAmbient(p44) -- Line: 226
    -- upvalues: u17 (copy), TweenService (copy)
    local Scene = p44.Scene;

    for _, v in p44:SceneSets() do
        local v45 = v;

        for i, v2 in u17 do
            local v46 = v45[i];
            local v47 = v2[1] / 1920;
            v46.Position = UDim2.fromScale(0.5 - v47, 0.62);
            local v48 = {
                Position = UDim2.fromScale(0.5 + v47, 0.62)
            };

            if i == "Near" then
                v46.Rotation = -0.15;
                v48.Rotation = 0.15;
            end;

            local Ambient = p44.Ambient;
            local TweenInfo_new_ret = TweenInfo.new(v2[2], Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
            table.insert(Ambient, TweenService:Create(v46, TweenInfo_new_ret, v48));
        end;

        for i, child in v45:GetChildren() do
            local Lights = child:FindFirstChild("Lights");

            if Lights then
                local Ambient = p44.Ambient;
                local TweenInfo_new_ret = TweenInfo.new(2.6 + i * 0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
                table.insert(Ambient, TweenService:Create(Lights, TweenInfo_new_ret, {
                    ImageTransparency = 0.55
                }));
            end;
        end;
    end;

    for i, v in { "Mist1", "Mist2", "Mist3" } do
        local v49 = Scene[v];
        local Position = v49.Position;
        local v50 = ({ 120, 140, 130 })[i] / 1920;
        v49.Position = Position - UDim2.fromScale(v50, 0);
        local Ambient = p44.Ambient;
        local TweenInfo_new_ret = TweenInfo.new(({ 22, 28, 34 })[i], Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
        local v51 = {
            Position = Position + UDim2.fromScale(v50, 0)
        };
        table.insert(Ambient, TweenService:Create(v49, TweenInfo_new_ret, v51));
    end;

    local Ambient = p44.Ambient;
    local Lantern = Scene.Lantern;
    local TweenInfo_new_ret = TweenInfo.new(2.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
    table.insert(Ambient, TweenService:Create(Lantern, TweenInfo_new_ret, {
        ImageTransparency = 0.62
    }));
    Scene.Rune.ImageTransparency = 0.75;
    local Ambient2 = p44.Ambient;
    local Rune = Scene.Rune;
    local TweenInfo_new_ret2 = TweenInfo.new(1.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
    table.insert(Ambient2, TweenService:Create(Rune, TweenInfo_new_ret2, {
        ImageTransparency = 0.35
    }));
end;

function u36.BuildFlies(p52) -- Line: 259
    -- upvalues: clearFrames (copy), TweenService (copy)
    local Flies = p52.Scene.Flies;
    clearFrames(Flies);
    local Random_new_ret = Random.new(5);

    for i = 1, 34 do
        local v53 = p52.Frame.Templates.Firefly:Clone();
        local v54 = Random_new_ret:NextNumber(40, 1880);
        local v55 = Random_new_ret:NextNumber() < 0.75 and Random_new_ret:NextNumber(420, 1060) or Random_new_ret:NextNumber(120, 420);
        local v56 = Random_new_ret:NextNumber(-90, 90);
        local v57 = Random_new_ret:NextNumber(-70, 40);
        v53.Position = UDim2.fromScale(v54 / 1920, v55 / 1080);
        v53.BackgroundTransparency = 0.92;
        v53.Glow.ImageTransparency = 0.97;
        v53.Parent = Flies;
        local v58 = Random_new_ret:NextNumber(1.6, 3.4);
        local v59 = Random_new_ret:NextNumber(0, 3);
        local Ambient = p52.Ambient;
        local TweenInfo_new_ret = TweenInfo.new(Random_new_ret:NextNumber(6, 12), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
        local v60 = {
            Position = UDim2.fromScale((v54 + v56) / 1920, (v55 + v57) / 1080)
        };
        table.insert(Ambient, TweenService:Create(v53, TweenInfo_new_ret, v60));
        local Ambient2 = p52.Ambient;
        local TweenInfo_new_ret2 = TweenInfo.new(v58, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, v59);
        table.insert(Ambient2, TweenService:Create(v53, TweenInfo_new_ret2, {
            BackgroundTransparency = 0
        }));
        local Ambient3 = p52.Ambient;
        local Glow = v53.Glow;
        local TweenInfo_new_ret3 = TweenInfo.new(v58, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, v59);
        table.insert(Ambient3, TweenService:Create(Glow, TweenInfo_new_ret3, {
            ImageTransparency = 0.45
        }));
        table.insert(p52.Flies, v53);
        local _ = i;
    end;
end;

function u36.BuildSmoke(p61) -- Line: 282
    -- upvalues: TweenService (copy)
    local Rise = p61.Root.TransitionScreen.Rise;

    for _, v in { Rise.EdgeTop, Rise.EdgeBottom } do
        local Smoke = p61.Smoke;
        local Smoke1 = v.Smoke1;
        local TweenInfo_new_ret = TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1);
        local v62 = {
            Position = UDim2.fromOffset(-420, -60)
        };
        table.insert(Smoke, TweenService:Create(Smoke1, TweenInfo_new_ret, v62));
        local Smoke2 = p61.Smoke;
        local Smoke22 = v.Smoke2;
        local TweenInfo_new_ret2 = TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1);
        local v63 = {
            Position = UDim2.fromOffset(-300, 40)
        };
        table.insert(Smoke2, TweenService:Create(Smoke22, TweenInfo_new_ret2, v63));
    end;
end;

function u36.SetActive(p64, p65) -- Line: 290
    if p64.Active == p65 then
        return;
    end;

    p64.Active = p65;

    for _, v in p64.Ambient do
        if p65 then
            v:Play();
        else
            v:Pause();
        end;
    end;
end;

function u36.SetNight(p66, p67, p68) -- Line: 302
    -- upvalues: tideOf (copy)
    local v69 = p67 and true or false;
    local Scene = p66.Scene;
    local HollowGlow = Scene:FindFirstChild("HollowGlow");
    local HollowGloom = Scene:FindFirstChild("HollowGloom");
    local v70;

    if tideOf(p68) == nil or HollowGlow == nil then
        v70 = false;
    else
        v70 = HollowGloom ~= nil;
    end;

    local v71 = (v70 and "Hollow" or "Wilds") .. (v69 and "Night" or "Day");

    if p66.SceneKey == v71 then
        return;
    end;

    p66.SceneKey = v71;
    p66.Night = v69;

    if not v70 then
        p66.ForestNight = v69;
    end;

    Scene.Day.Visible = not v70 and not v69;
    Scene.Night.Visible = not v70 and v69;

    if HollowGlow then
        local v72;

        if v70 then
            v72 = not v69;
        else
            v72 = v70;
        end;

        HollowGlow.Visible = v72;
    end;

    if HollowGloom then
        HollowGloom.Visible = v70 and v69;
    end;

    Scene.Lantern.Visible = not v70;
    Scene.Rune.Visible = not v70;
    local v73;

    if v70 then
        v73 = v69 and Color3.fromRGB(150, 128, 214) or Color3.fromRGB(104, 196, 170);
    else
        v73 = v69 and Color3.fromRGB(150, 160, 210) or Color3.fromRGB(210, 214, 200);
    end;

    for _, v in { "Mist1", "Mist2", "Mist3" } do
        Scene[v].ImageColor3 = v73;
    end;

    Scene.Rune.ImageColor3 = v69 and Color3.fromRGB(180, 160, 255) or Color3.fromRGB(255, 214, 140);

    for _, v in p66.Flies do
        if v70 then
            v.Size = UDim2.fromOffset(2, 2);
            v.BackgroundColor3 = v69 and Color3.fromRGB(214, 196, 255) or Color3.fromRGB(184, 248, 226);
            v.Glow.ImageColor3 = v69 and Color3.fromRGB(166, 128, 242) or Color3.fromRGB(104, 222, 186);
            v.Glow.Size = UDim2.fromOffset(14, 14);
        else
            v.Size = v69 and UDim2.fromOffset(3, 3) or UDim2.fromOffset(2, 2);
            v.BackgroundColor3 = v69 and Color3.fromRGB(232, 242, 160) or Color3.fromRGB(244, 234, 210);
            v.Glow.ImageColor3 = v69 and Color3.fromRGB(210, 240, 120) or Color3.fromRGB(255, 240, 200);
            v.Glow.Size = v69 and UDim2.fromOffset(18, 18) or UDim2.fromOffset(10, 10);
        end;
    end;
end;

function u36.Push(p74) -- Line: 350
    -- upvalues: u16 (copy), tween (copy)
    p74:ResetPush();

    for _, v in p74:SceneSets() do
        local v75 = v;

        for i, v2 in u16 do
            local PushTweens = p74.PushTweens;
            local v76 = tween(v75[i], 9, {
                Size = UDim2.fromScale(v2, v2)
            }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0.4);
            table.insert(PushTweens, v76);
        end;
    end;
end;

function u36.ResetPush(p77) -- Line: 359
    -- upvalues: u16 (copy)
    for _, v in p77.PushTweens do
        v:Cancel();
    end;

    p77.PushTweens = {};

    for _, v in p77:SceneSets() do
        local v78 = v;

        for i in u16 do
            v78[i].Size = UDim2.fromScale(1, 1);
        end;
    end;
end;

function u36.OnState(u79, p80) -- Line: 371
    -- upvalues: LocalPlayer (copy)
    u79:SetActive(p80 == "Voting" and true or p80 == "Loading");

    if p80 == "Voting" and u79.Ui.VoteMode == "Event" then
        task.delay(0.3, function() -- Line: 374
            -- upvalues: u79 (copy)
            u79.Fx:Play("EventPage");
        end);
    end;

    if p80 == "Loading" then
        if not u79.Flying then
            u79:IntroTravel(LocalPlayer:GetAttribute("UIReady") and 0.45 or 1.1);
        end;
    else
        u79:ResetPush();
    end;
end;

function u36.Fade(p81, p82, p83, p84, p85) -- Line: 387
    -- upvalues: collectFade (copy), TweenService (copy)
    local v86 = collectFade(p82);
    local TweenInfo_new_ret = TweenInfo.new(p83, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, p84 or 0);

    for _, v in v86 do
        v.Item[v.Prop] = 1;
        TweenService:Create(v.Item, TweenInfo_new_ret, {
            [v.Prop] = v.Base
        }):Play();
    end;

    if p85 then
        local Attribute = p82:GetAttribute("RestPos");

        if Attribute == nil then
            Attribute = p82.Position;
            p82:SetAttribute("RestPos", Attribute);
        end;

        p82.Position = Attribute + UDim2.fromOffset(0, p85);
        TweenService:Create(p82, TweenInfo_new_ret, {
            Position = Attribute
        }):Play();
    end;
end;

function u36.StyleNode(p87, p88, p89, p90) -- Line: 405
    -- upvalues: u13 (copy), u11 (copy)
    p88.Aura.Visible = false;
    p88.Pip.Visible = false;
    p88.Glyph.Visible = true;
    p88.Ring.ImageTransparency = 0;

    if p89 == "Ghost" then
        p88.Ring.ImageColor3 = u13.Dim;
        p88.Ring.ImageTransparency = 0.4;
        p88.Glyph.Visible = false;
        p88.Pip.Visible = true;

        return;
    end;

    if p89 == "Current" then
        p88.Ring.ImageColor3 = u13.Violet;
        p88.Aura.Visible = true;
        p88.Aura.ImageColor3 = u13.Violet;
        p88.Glyph.Image = u11[p90] or "rbxassetid://125985997182642";
        p88.Glyph.ImageColor3 = u13.Violet;

        return;
    end;

    if p89 ~= "Heart" then
        p88.Ring.ImageColor3 = u13.Bone;
        p88.Glyph.Image = u11[p90] or "rbxassetid://103676655072490";
        p88.Glyph.ImageColor3 = (p90 == "Guardian" or p90 == "Boss") and u13.RedGlyph or u13.White;

        return;
    end;

    p88.Ring.ImageColor3 = u13.Red;
    p88.Aura.Visible = true;
    p88.Aura.ImageColor3 = Color3.fromRGB(230, 80, 60);
    p88.Glyph.Image = "rbxassetid://102250911968622";
    p88.Glyph.ImageColor3 = u13.RedGlyph;
end;

function u36.StyleCrest(p91, p92, p93) -- Line: 434
    -- upvalues: u13 (copy)
    p92.Pop.Scale = p93 * 1.3;
    p92.Pip.Visible = false;
    p92.Glyph.Visible = true;
    p92.Glyph.Image = "rbxassetid://104614056597861";
    p92.Glyph.ImageColor3 = u13.White;
    p92.Glyph.Size = UDim2.fromOffset(36, 36);
    p92.Ring.ImageColor3 = u13.Bone;
    p92.Ring.ImageTransparency = 0;
    p92.Aura.Visible = true;
    p92.Aura.ImageColor3 = u13.GoldWell;
    p92.Aura.ImageTransparency = 0.7;
    local Numeral = p92:FindFirstChild("Numeral");

    if Numeral then
        Numeral.Visible = true;
    end;
end;

function u36.RenderTrail(u94, u95, p96, u97) -- Line: 452
    -- upvalues: clearFrames (copy), u13 (copy), tween (copy)
    for _, v in u94.TrailTweens[u95] or {} do
        v:Cancel();
    end;

    local u98 = {};
    u94.TrailTweens[u95] = u98;
    local Nodes = u95.Nodes;
    clearFrames(Nodes);
    local v99 = p96 and (p96.Nodes or {}) or {};
    local v100 = p96 and (p96.End or 0) or 0;
    local u101 = {};
    local v102 = {};

    for i, v in v99 do
        if v.Kind == "Camp" then
            table.insert(v102, {
                Index = i,
                After = #u101,
                Node = v
            });
        else
            table.insert(u101, {
                Index = i,
                Node = v
            });
        end;
    end;

    local v103 = #u101;
    local v104 = 0;
    local v105 = {
        Walked = 0,
        Total = v103
    };

    for _, v in u101 do
        if v.Node.Folded then
            v104 = v104 + 1;
        end;
    end;

    v105.Folded = v104;
    u95.Visible = v103 > 0;

    if v103 == 0 then
        return v105;
    end;

    local v106;

    if v103 > 1 then
        local Step = u97.Step;
        local math_floor_ret = math.floor(u97.Width / (v103 - 1));
        v106 = math.min(Step, math_floor_ret) or 0;
    else
        v106 = 0;
    end;

    local v107 = v106 * (v103 - 1);
    local math_floor_ret = math.floor(u97.Centre - v107 / 2);
    local v108 = v99[v100];
    local v109 = nil;
    local v110 = nil;

    for i, v in u101 do
        v.X = math_floor_ret + (i - 1) * v106;

        if v.Node.Cleared then
            v105.Walked = v105.Walked + 1;
            v110 = i;
        end;

        if not v109 then
            if v108 and not v108.Cleared then
                if v.Index == v100 then
                    v109 = i;
                end;
            elseif v100 < v.Index then
                v109 = i;
            end;
        end;
    end;

    local Node = u101[v103].Node;
    local v111;

    if Node.Kind == "Boss" and not Node.Folded then
        v111 = Node.Name or nil;
    else
        v111 = nil;
    end;

    v105.Boss = v111;
    v105.Current = v109;
    local u112 = u97.NodeScale or 1;

    if v103 > 1 then
        local math_max_ret = math.max((v106 - 2) / 48, 0.4);
        u112 = math.min(u112, math_max_ret);
    end;

    local Node2 = u94.Frame.Templates.Node;
    local u113 = {};

    for i, v in u101 do
        local v114 = Node2:Clone();
        v114.Name = "Node" .. i;
        v114.Position = UDim2.fromOffset(v.X, 40);
        v114.Pop.Scale = u112;
        local Kind = v.Node.Kind;

        if i == v109 then
            u94:StyleNode(v114, "Current", Kind == "Unknown" and "Path" or Kind);
        elseif v.Node.Cleared then
            u94:StyleNode(v114, "Done", Kind);
        elseif Kind == "Boss" then
            u94:StyleNode(v114, "Heart", Kind);
        else
            u94:StyleNode(v114, "Ghost", Kind);
        end;

        if v.Node.Folded then
            u94:StyleCrest(v114, u112);
        end;

        v114.Parent = Nodes;
        u113[i] = v114;
    end;

    local v115 = {};

    for _, v in v102 do
        local After = v.After;
        local v116;

        if After >= 1 and After < v103 then
            v116 = (u101[After].X + u101[After + 1].X) / 2;
        elseif v103 <= After then
            v116 = u101[v103].X + math.max(v106, 40) / 2;
        else
            v116 = math_floor_ret - math.max(v106, 40) / 2;
        end;

        local v117 = u94.Frame.Templates.Knot:Clone();
        v117.Position = UDim2.fromOffset(v116, 40);
        v117.Size = UDim2.fromOffset(36 * u112, 36 * u112);
        v117.Image = v.Node.Cleared and "rbxassetid://74748750188222" or "rbxassetid://126709467198725";
        v117.ImageColor3 = v.Node.Cleared and u13.White or Color3.fromRGB(150, 142, 128);
        v117.Parent = Nodes;
        v.X = v116;
        v.Knot = v117;
        table.insert(v115, v);
    end;

    if p96 then
        p96 = p96.Hunter;
    end;

    local Hunter = u94.Frame.Templates:FindFirstChild("Hunter");
    local v118 = {};

    if p96 and Hunter then
        table.insert(v118, p96);

        for _, v in ipairs(type(p96.Others) == "table" and (p96.Others or {}) or {}) do
            table.insert(v118, v);
        end;

        v105.Hunter = p96;
    end;

    local v119 = {};

    for _, v in ipairs(v118) do
        local v120 = (v109 or (v110 and (math.min(v110 + 1, v103) or 1) or 1)) - (tonumber(v.Gap) or 0);
        local v121 = v120 >= 1 and u101[v120].X or math_floor_ret - math.max(v106, 40) * 0.6;
        local math_max_ret = math.max(v120, 0);
        local v122 = v121 - (v119[math_max_ret] or 0) * 26 * u112;
        v119[math_max_ret] = (v119[math_max_ret] or 0) + 1;
        local v123 = Hunter:Clone();
        v123.Name = "Hunter";
        v123.Position = UDim2.fromOffset(v122, 40);
        v123.Pop.Scale = u112;

        if type(v.Glyph) == "string" and v.Glyph ~= "" then
            v123.Seal.Glyph.Image = v.Glyph;
        end;

        if v.Caught then
            v123.Seal.ImageColor3 = Color3.fromRGB(236, 74, 62);
            v123.Aura.ImageColor3 = Color3.fromRGB(255, 96, 74);
        end;

        v123.Parent = Nodes;
        local v124 = tween(v123.Aura, v.Caught and 0.8 or 2.4, {
            ImageTransparency = 0.88
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, -1, true);
        table.insert(u98, v124);
    end;

    local u125 = v109 and u101[v109].X;

    if not u125 then
        if v110 then
            u125 = u101[v110].X or math_floor_ret;
        else
            u125 = math_floor_ret;
        end;
    end;

    u95.VineDim.Position = UDim2.fromOffset(math_floor_ret, 26);
    u95.VineDim.Size = UDim2.fromOffset(v107, 28);
    u95.Lit.Position = UDim2.fromOffset(math_floor_ret, 10);
    u95.Lit.Size = UDim2.fromOffset(math.max(u125 - math_floor_ret, 0), 60);

    for i, v in u113 do
        if v.Aura.Visible then
            local v126 = tween(v.Aura, i == v109 and 2.2 or 3.2, {
                ImageTransparency = 0.75
            }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, -1, true);
            table.insert(u98, v126);
        end;
    end;

    local Light = u97.Light;
    local u127 = nil;
    local u128 = nil;

    if Light == "Next" then
        u127 = v109;
    elseif Light == "End" then
        for i, v in u101 do
            if v.Index == v100 then
                u127 = i;
            end;
        end;
    elseif Light == "Camp" then
        for _, v in v115 do
            if v100 < v.Index then
                u128 = v;
                break;
            end;
        end;
    end;

    v105.Target = u127;

    if not (u127 or u128) then
        return v105;
    end;

    local v129;

    if u127 then
        if u127 > 1 then
            v129 = u101[u127 - 1].X or math_floor_ret;
        else
            v129 = math_floor_ret;
        end;

        local v130 = u113[u127];
        local Kind = u101[u127].Node.Kind;

        if Light == "Next" then
            u94:StyleNode(v130, "Ghost", Kind);
        else
            u94:StyleNode(v130, "Current", u97.Kind or Kind);
        end;
    else
        v129 = u128.X - v106 / 2;
        u128.Knot.Image = "rbxassetid://126709467198725";
        u128.Knot.ImageColor3 = Color3.fromRGB(150, 142, 128);
    end;

    u95.Lit.Size = UDim2.fromOffset(math.max(v129 - math_floor_ret, 0), 60);

    function v105.Play(p131) -- Line: 638
        -- upvalues: u94 (copy), u95 (copy), u98 (copy), tween (ref), u125 (copy), math_floor_ret (copy), u127 (ref), u113 (copy), Light (copy), u97 (copy), u101 (copy), u112 (ref), u13 (ref), u128 (ref)
        if u94.TrailTweens[u95] ~= u98 then
            return;
        end;

        local v132 = tween(u95.Lit, 0.7, {
            Size = UDim2.fromOffset(math.max(u125 - math_floor_ret, 0), 60)
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, p131);
        table.insert(u98, v132);
        task.delay(p131 + 0.45, function() -- Line: 641
            -- upvalues: u94 (ref), u95 (ref), u98 (ref), u127 (ref), u113 (ref), Light (ref), u97 (ref), tween (ref), u101 (ref), u112 (ref), u13 (ref), u128 (ref)
            if u94.TrailTweens[u95] ~= u98 then
                return;
            end;

            u94.Fx:Play("ZoneTab");

            if not u127 then
                local Knot = u128.Knot;
                Knot.Image = "rbxassetid://74748750188222";
                Knot.ImageColor3 = u13.White;
                local Size = Knot.Size;
                Knot.Size = UDim2.fromOffset(Size.X.Offset * 0.5, Size.Y.Offset * 0.5);
                tween(Knot, 0.45, {
                    Size = Size
                }, Enum.EasingStyle.Back, Enum.EasingDirection.Out);

                return;
            end;

            local v133 = u113[u127];

            if Light == "Next" then
                u94:StyleNode(v133, "Current", u97.Kind or "Path");
                local v134 = tween(v133.Aura, 2.2, {
                    ImageTransparency = 0.75
                }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, -1, true);
                table.insert(u98, v134);
            else
                u94:StyleNode(v133, "Done", u97.Kind or u101[u127].Node.Kind);
            end;

            local v135 = u112;

            if u101[u127].Node.Folded then
                u94:StyleCrest(v133, u112);
                v135 = u112 * 1.3;
            end;

            v133.Pop.Scale = v135 * 0.4;
            tween(v133.Pop, 0.45, {
                Scale = v135
            }, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
            v133.Burst.ImageColor3 = Light == "Next" and u13.Violet or u13.Burst;
            v133.Burst.Size = UDim2.fromOffset(30, 30);
            v133.Burst.ImageTransparency = 0.1;
            tween(v133.Burst, 0.9, {
                ImageTransparency = 1,
                Size = UDim2.fromOffset(140, 140)
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        end);
    end;

    return v105;
end;

function u36.SetArc(p136, p137, p138, p139) -- Line: 676
    -- upvalues: u13 (copy)
    local v140 = math.clamp(p138, 0, 1) * 360;
    local Arc = p137.Arc;
    Arc.Right.Ring.UIStroke.UIGradient.Rotation = math.clamp(v140, 0, 180);
    Arc.Left.Ring.UIStroke.UIGradient.Rotation = math.clamp(v140 - 180, 0, 180) + 180;
    local v141 = p139 and u13.Urgent or u13.Arc;
    Arc.Right.Ring.UIStroke.Color = v141;
    Arc.Left.Ring.UIStroke.Color = v141;
end;

function u36.StartTimer(u142, p143, u144) -- Line: 686
    -- upvalues: RunService (copy)
    local Ui = u142.Ui;
    local Dial = u142.Root.Voting.Stage.Header.Timer.Dial;

    if u142.TimerConnection then
        u142.TimerConnection:Disconnect();
        u142.TimerConnection = nil;
    end;

    local math_max_ret = math.max(p143 or 0, 0);
    Dial.Parent.Visible = math_max_ret > 0;
    Dial.Value.Text = math_max_ret;
    u142:SetArc(Dial, 1, false);

    if math_max_ret <= 0 then
        return;
    end;

    local os_clock_ret = os.clock();
    local math_ceil_ret = math.ceil(math_max_ret);
    local u145 = nil;
    u145 = RunService.Heartbeat:Connect(function() -- Line: 701
        -- upvalues: math_max_ret (copy), os_clock_ret (copy), Ui (copy), u144 (copy), u145 (ref), u142 (copy), Dial (copy), math_ceil_ret (ref)
        local v146 = math_max_ret - (os.clock() - os_clock_ret);
        local math_max_ret2 = math.max(v146, 0);

        if Ui.VoteToken ~= u144 or math_max_ret2 <= 0 then
            u145:Disconnect();

            if u142.TimerConnection == u145 then
                u142.TimerConnection = nil;
            end;

            if Ui.VoteToken == u144 then
                Dial.Value.Text = 0;
                u142:SetArc(Dial, 0, true);
            end;

            return;
        end;

        local math_ceil_ret2 = math.ceil(math_max_ret2);

        if math_ceil_ret2 ~= math_ceil_ret then
            math_ceil_ret = math_ceil_ret2;

            if math_ceil_ret2 <= 5 and u142.Root.Voting.Visible then
                u142.Fx:Play("TurnTick");
            end;
        end;

        Dial.Value.Text = math_ceil_ret2;
        u142:SetArc(Dial, math_max_ret2 / math_max_ret, math_ceil_ret2 <= 5);
    end);
    u142.TimerConnection = u145;
end;

function u36.RefreshHeader(p147, p148, p149, p150) -- Line: 727
    -- upvalues: u13 (copy), tideOf (copy), u11 (copy), ReplicatedStorage (copy)
    local Ui = p147.Ui;
    local Header = p147.Root.Voting.Stage.Header;
    local v151 = p148 or {};
    local v152 = v151.Night and true or false;
    local Day = u13.Day;
    local Night = u13.Night;
    local v153 = tideOf(v151.Zone);

    if v153 and (v153.DayColour and v153.NightColour) then
        Day = v152 and v153.NightColour or v153.DayColour;
    elseif v152 then
        Day = Night or Day;
    end;

    local Eyebrow = Header.Eyebrow;
    p147:SetNight(v152, v151.Zone);

    if p150 then
        Eyebrow.Glyph.Image = u11[v151 and (v151.MapType == "Camp" and "Camp" or (v151.EncounterType == "Boss" and "Boss" or ((v151.CardStyle == "Boss" or v151.CardStyle == "Cairn") and "Guardian" or ((v151.EncounterType == "Event" or (v151.EncounterType == "Gather" or v151.MapType == "Gather")) and "Event" or "Fight")))) or "Fight"] or "rbxassetid://117685425425769";
        Eyebrow.Glyph.ImageColor3 = p150.Colour;
        Eyebrow.Kind.Text = p150.Label;
        Eyebrow.Kind.TextColor3 = p150.Colour;
    else
        local v154 = tideOf(v151.Zone);
        local v155;

        if v154 then
            v155 = v152 and "rbxassetid://73145329124734" or "rbxassetid://72295765078418";
        else
            v155 = v152 and "rbxassetid://114633599702979" or "rbxassetid://78934954598820";
        end;

        Eyebrow.Glyph.Image = v155;
        Eyebrow.Glyph.ImageColor3 = Day;
    end;

    Eyebrow.Kind.Visible = p150 ~= nil;
    Eyebrow.KindSep.Visible = p150 ~= nil;
    local When = Eyebrow.When;
    local Day2 = v151.Day;
    local v156 = tideOf(v151.Zone);
    When.Text = (v156 and (v152 and v156.Night or v156.Day) or (v152 and "NIGHT" or "DAY")) .. " " .. (Day2 or 1);
    Eyebrow.When.TextColor3 = Day;
    Eyebrow.Zone.Text = string.upper(v151.Zone or (ReplicatedStorage.GameFolder:GetAttribute("Zone") or ""));

    if p150 then
        Day = p150.Colour or Day;
    end;

    Header.Halo.ImageColor3 = Day;

    if p149 then
        Header.Title.Text = p149;
        Header.TitleDrop.Text = p149;
    end;

    local v157 = p147:RenderTrail(Header.Trail, v151.Trail, {
        Centre = 960,
        Width = 1000,
        Step = 66
    });
    Header.TrailLabel.Visible = v157.Total > 0;
    local v158 = v157.Boss or Ui:GetBossName();
    Header.TrailLabel.Text = `{v157.Walked - (v157.Folded or 0)} OF {v157.Total - (v157.Folded or 0)} ROADS WALKED  ·  <font color="#e0857a">{string.upper(v158)}</font>`;
end;

local function designWidth(p159) -- Line: 761
    -- upvalues: designWidth (copy)
    if not (p159 and p159:IsA("GuiObject")) then
        return 0;
    end;

    local X = p159.Size.X;

    if X.Scale == 0 then
        return X.Offset;
    end;

    return X.Offset + X.Scale * designWidth(p159.Parent);
end;

local function chipFits(p160, p161, p162) -- Line: 768
    -- upvalues: TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p161;
    GetTextBoundsParams.Font = p160.FontFace;
    GetTextBoundsParams.Size = p160.TextSize;
    GetTextBoundsParams.Width = 100000;
    local success, result = pcall(function() -- Line: 774
        -- upvalues: TextService (ref), GetTextBoundsParams (copy)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);

    if not success then
        return #p161 <= 28;
    end;

    local v163 = p160:FindFirstChildOfClass("UIPadding");

    return result.X + (v163 and v163.PaddingLeft.Offset + v163.PaddingRight.Offset or 24) <= p162;
end;

function u36.FillEffects(p164, p165, p166) -- Line: 785
    -- upvalues: clearFrames (copy), designWidth (copy), Storage (copy), u13 (copy), chipFits (copy)
    clearFrames(p165);
    local v167;

    if p165 and p165:IsA("GuiObject") then
        local X = p165.Size.X;

        if X.Scale == 0 then
            v167 = X.Offset;
        else
            v167 = X.Offset + X.Scale * designWidth(p165.Parent);
        end;
    else
        v167 = 0;
    end;

    for i, v in p166 or {} do
        local v168 = Storage.UI.OmenEffectTemplate:Clone();
        local Label = v168.Label;
        local v169 = v.Text or "";
        v168.LayoutOrder = i;
        Label.Text = v169;
        Label.TextColor3 = v.Good and u13.Gold or u13.Bad;
        v168.Well.ImageColor3 = v.Good and u13.GoldWell or u13.BadWell;

        if v167 > 0 and not chipFits(Label, v169, v167) then
            v168.AutomaticSize = Enum.AutomaticSize.Y;
            v168.Size = UDim2.new(1, 0, 0, 30);
            Label.AutomaticSize = Enum.AutomaticSize.Y;
            Label.Size = UDim2.new(1, 0, 0, 30);
            Label.TextWrapped = true;
            Label.LineHeight = 1.05;
            local v170 = Label:FindFirstChildOfClass("UIPadding");

            if v170 then
                v170.PaddingTop = UDim.new(0, 6);
                v170.PaddingBottom = UDim.new(0, 6);
            end;
        end;

        v168.Parent = p165;
    end;
end;

function u36.DressOmenSigil(p171, p172, p173) -- Line: 813
    if not p172 then
        return;
    end;

    local Icon = p172:FindFirstChild("Icon");
    local Glow = p172:FindFirstChild("Glow");
    local v174;

    if type(p173.Colour) == "table" and #p173.Colour == 3 then
        v174 = Color3.fromRGB(p173.Colour[1], p173.Colour[2], p173.Colour[3]) or nil;
    else
        v174 = nil;
    end;

    if Icon then
        if not p172:GetAttribute("DefaultIcon") then
            p172:SetAttribute("DefaultIcon", Icon.Image);
            p172:SetAttribute("DefaultSize", Icon.Size);
        end;

        if p173.Sigil then
            Icon.Image = "rbxassetid://" .. tostring(p173.Sigil);
            Icon.Size = UDim2.fromOffset(p172:GetAttribute("DefaultSize").X.Offset * 1.3, p172:GetAttribute("DefaultSize").Y.Offset * 1.3);
            Icon.ScaleType = Enum.ScaleType.Fit;
            Icon.ImageColor3 = v174 and v174:Lerp(Color3.new(1, 1, 1), 0.4) or Color3.new(1, 1, 1);
        else
            Icon.Image = p172:GetAttribute("DefaultIcon");
            Icon.Size = p172:GetAttribute("DefaultSize");
        end;
    end;

    if Glow and v174 then
        Glow.ImageColor3 = v174;
    end;
end;

function u36.RefreshOmen(p175) -- Line: 838
    -- upvalues: HttpService (copy), ReplicatedStorage (copy), KeywordTips (copy)
    local Paths = p175.Root.Voting.Stage.Paths;
    local success, result = pcall(function() -- Line: 840
        -- upvalues: HttpService (ref), ReplicatedStorage (ref)
        return HttpService:JSONDecode(ReplicatedStorage.GameFolder:GetAttribute("OmenInfo") or "[]");
    end);
    local v176;

    if success and type(result) == "table" then
        v176 = result[1] or nil;
    else
        v176 = nil;
    end;

    Paths.Omen.Visible = v176 ~= nil;
    Paths.VowBadge.Position = v176 and UDim2.fromOffset(84, 748) or UDim2.fromOffset(84, 300);

    if not v176 then
        return;
    end;

    Paths.Omen.NameLabel.Text = v176.Name or "";
    Paths.Omen.Description.RichText = true;
    Paths.Omen.Description.Text = KeywordTips.Mark(v176.Description or "");
    KeywordTips.Bind(Paths.Omen.Description, {
        Anchor = Paths.Omen
    });
    p175:FillEffects(Paths.Omen.Effects, v176.Effects);
    p175:DressOmenSigil(Paths.Omen:FindFirstChild("Sigil"), v176);
end;

function u36.RefreshParty(p177) -- Line: 855
    -- upvalues: clearFrames (copy), LocalPlayer (copy), Storage (copy), u13 (copy)
    local Ui = p177.Ui;
    local Party = p177.Root.Voting.Stage.Paths.Party;
    local Rows = Party.Rows;
    clearFrames(Rows);
    local v178 = Ui:PartyMembers();
    local v179 = p177:PartyCrests();
    Party.Header.Count.Value.Text = #v178;

    for i, v in v178 do
        local v180 = v == LocalPlayer;
        local PlayerVote = Ui:GetPlayerVote(v.Name);
        local v181 = Storage.UI.PartyVoteRowTemplate:Clone();
        v181.LayoutOrder = v180 and 0 or i;
        local Guild = v181:FindFirstChild("Guild");
        local v182 = v179.ByUser[v.UserId];

        if Guild then
            Guild.Visible = v182 ~= nil;

            if v182 then
                Guild.BackgroundColor3 = v182.Dye;
            end;
        end;

        Ui:DressSeal(v181.Seal, v);
        local Who = v181.Who;
        Who.NameLabel.Text = v.DisplayName;
        Who.NameLabel.TextColor3 = v180 and u13.Violet or u13.Text;
        local Character = v.Character;
        local v183;

        if Character then
            v183 = Character:GetAttribute("Class");
        else
            v183 = Character;
        end;

        if Character then
            Character = Character:GetAttribute("Level");
        end;

        Who.ClassLabel.Text = string.upper(v183 or "Wanderer") .. (Character and `  ·  LV {Character}` or "");
        local Pick = Who.Pick;

        if PlayerVote then
            local v184 = Ui.PathStyles and Ui.PathStyles[PlayerVote];
            local v185 = Ui.PathCards and Ui.PathCards[PlayerVote];

            if v185 then
                v185 = v185:GetAttribute("Veiled") == true;
            end;

            Pick.Label.Text = Ui.VoteLabels and (Ui.VoteLabels[PlayerVote] or "") or "";
            Pick.Label.TextColor3 = v180 and u13.Violet or u13.Body;
            Pick.Marker.ImageColor3 = v185 and Color3.fromRGB(176, 168, 204) or (v184 and v184.Colour or u13.Bone);
            Pick.Marker.ImageTransparency = 0;
        else
            Pick.Label.Text = "Still deciding…";
            Pick.Label.TextColor3 = u13.Muted;
            Pick.Marker.ImageColor3 = u13.Muted;
            Pick.Marker.ImageTransparency = 0.5;
        end;

        v181.Parent = Rows;
    end;

    local v186 = #v178;
    local v187 = #v179.Groups > 0 and 24 or 0;
    Rows.Position = UDim2.fromOffset(26, 66 + v187);
    local UDim2_fromOffset = UDim2.fromOffset;
    local v188 = v186 * 62 + 92 + math.max(v186 - 1, 0) * 12;
    Party.Size = UDim2_fromOffset(308, math.max(154, v188) + v187);
    p177:PaintPartyCrests(Party, v179);
end;

function u36.PartyCrests(p189) -- Line: 908
    -- upvalues: ReplicatedStorage (copy), HttpService (copy), GuildCrestPaint (copy), LocalPlayer (copy)
    local v190 = {
        Groups = {},
        ByUser = {}
    };
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local success, result = pcall(function() -- Line: 911
        -- upvalues: HttpService (ref), GameFolder (copy)
        return HttpService:JSONDecode(GameFolder and GameFolder:GetAttribute("PartyCrests") or "[]");
    end);

    if not success or type(result) ~= "table" then
        return v190;
    end;

    local u191 = nil;

    for _, v in result do
        if type(v) == "table" and (type(v.Crest) == "table" and type(v.Users) == "table") then
            local v192, v193, v194 = GuildCrestPaint.Dye(v.Crest):ToHSV();
            local v195 = {
                Id = v.Id,
                Crest = v.Crest,
                Level = v.Level,
                Full = v.Full == true,
                Dye = Color3.fromHSV(v192, v193, (math.max(v194, 0.6)))
            };

            for _, v2 in v.Users do
                v190.ByUser[v2] = v195;

                if v2 == LocalPlayer.UserId then
                    u191 = v195;
                end;
            end;

            table.insert(v190.Groups, v195);
        end;
    end;

    table.sort(v190.Groups, function(p196, p197) -- Line: 932
        -- upvalues: u191 (ref)
        if p196 == u191 == (p197 == u191) then
            return tostring(p196.Id) < tostring(p197.Id);
        end;

        return p196 == u191;
    end);

    return v190;
end;

function u36.PaintPartyCrests(u198, p199, p200) -- Line: 941
    -- upvalues: ReplicatedStorage (copy), GuildCrestPaint (copy)
    local Crests = p199:FindFirstChild("Crests");

    if not Crests then
        return;
    end;

    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if not u198.CrestWatch and GameFolder then
        u198.CrestWatch = GameFolder:GetAttributeChangedSignal("PartyCrests"):Connect(function() -- Line: 946
            -- upvalues: u198 (copy)
            if u198.Root.Voting.Visible then
                u198:RefreshParty();
            end;
        end);
    end;

    for i = 1, 2 do
        local v201 = Crests:FindFirstChild("Crest" .. i);
        local v202 = p200.Groups[i];
        local v203;

        if v201 then
            v201.Visible = v202 ~= nil;

            if v202 then
                GuildCrestPaint.Paint(v201, v202.Crest, v202.Level, v202.Id);

                if v202.Full then
                    v201.TasselL.Visible = true;
                    v201.TasselR.Visible = true;
                    v201.TasselMid.Visible = false;
                    v203 = i;
                else
                    v203 = i;
                end;
            else
                v203 = i;
            end;
        else
            v203 = i;
        end;
    end;
end;

function u36.StyleRetreat(p204, p205, p206) -- Line: 969
    -- upvalues: u13 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v207 = p204.Root.Voting.Stage.Paths:FindFirstChild(p206 or "Retreat");

    if not v207 then
        return;
    end;

    local v208 = v207:GetAttribute("Win") == true;
    local v209 = p205 and u13.Violet or (v208 and Color3_fromRGB_ret or u13.Frame);
    v207.Border:SetAttribute("Base", v209);
    v207.Border.ImageColor3 = v209;
    v207.Row.Title.TextColor3 = p205 and u13.Violet or (v208 and Color3_fromRGB_ret2 or u13.Label);
    v207.Row.Icon.ImageColor3 = p205 and u13.Violet or (v208 and Color3_fromRGB_ret or u13.Bone);
end;

function u36.SetRetreatWin(p210, p211) -- Line: 980
    local Paths = p210.Root.Voting.Stage.Paths;
    local Retreat = Paths.Retreat;
    Retreat:SetAttribute("Win", p211 or nil);
    local Border = Retreat.Border;

    if Border:GetAttribute("PlainImage") == nil then
        Border:SetAttribute("PlainImage", Border.Image);
        Border:SetAttribute("PlainSlice", Border.SliceCenter);
        Border:SetAttribute("PlainPosition", Border.Position);
        Border:SetAttribute("PlainSize", Border.Size);
    end;

    if p211 then
        Border.Image = "rbxassetid://108642444421221";
        Border.SliceCenter = Rect.new(17, 17, 19, 19);
        Border.Position = UDim2.fromOffset(-8, -8);
        Border.Size = UDim2.new(1, 16, 1, 16);
    else
        Border.Image = Border:GetAttribute("PlainImage");
        Border.SliceCenter = Border:GetAttribute("PlainSlice");
        Border.Position = Border:GetAttribute("PlainPosition");
        Border.Size = Border:GetAttribute("PlainSize");
    end;

    local v212 = Retreat.Fill:FindFirstChildOfClass("UIGradient");

    if v212 then
        if v212:GetAttribute("PlainColor") == nil then
            v212:SetAttribute("PlainColor", v212.Color);
        end;

        v212.Color = p211 and ColorSequence.new(Color3.fromRGB(59, 42, 18), Color3.fromRGB(26, 18, 9)) or v212:GetAttribute("PlainColor");
    end;

    local v213 = {};
    local WinGlow = Retreat:FindFirstChild("WinGlow");
    local v214 = Paths:FindFirstChild("WinPlate") and Paths.WinPlate:FindFirstChild("Glow");
    v213[1], v213[2] = WinGlow, v214;

    for _, v in v213 do
        if p210.WinPulses and p210.WinPulses[v] then
            p210.WinPulses[v]:Cancel();
            p210.WinPulses[v] = nil;
        end;

        if v then
            if v.Name == "WinGlow" then
                v.Visible = p211;
            end;

            if p211 then
                p210.WinPulses = p210.WinPulses or {};
                v.ImageTransparency = 0.75;
                local v215 = game:GetService("TweenService"):Create(v, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    ImageTransparency = 0.4
                });
                v215:Play();
                p210.WinPulses[v] = v215;
            end;
        end;
    end;

    p210:StyleRetreat(false);
end;

function u36.StyleOption(p216, p217, p218, p219) -- Line: 1030
    -- upvalues: u13 (copy)
    p216.Ui:FillSeals(p217.Seals, p219, 48);
    local v220 = p218 and u13.Violet or u13.Frame;
    p217.Chosen.Visible = p218;
    p217.Border:SetAttribute("Base", v220);
    p217.Border.ImageColor3 = v220;
    p217.Label.TextColor3 = p218 and u13.Violet or u13.Text;
    p217.Index.Ring.ImageColor3 = p218 and u13.Violet or u13.Bone;
    p217.Mine.Visible = p218;
    p217.Mine.Position = UDim2.new(1, -32 - #p219 * 54, 0.5, 0);
end;

function u36.PlaceCard(p221, p222, p223, p224, p225) -- Line: 1042
    -- upvalues: Storage (copy)
    local Card = p222:FindFirstChild("Card");

    if Card then
        Card:Destroy();
    end;

    local v226 = Storage.UI.PathCardTemplate:Clone();
    v226.Name = "Card";
    v226.AnchorPoint = Vector2.zero;
    v226.Position = UDim2.fromOffset(0, 0);
    v226.Rotation = 0;
    v226.ZIndex = 2;
    v226.Numeral.Visible = false;
    v226.Ribbon.NameLabel.Text = p223.Title or "";
    v226.Description.Text = p223.Flavour or "";
    v226.TypeGlow.ImageColor3 = p224.Colour;
    v226.CardFrame.Image = p224.Frame;
    v226.CardAccent.Image = p224.Accent;
    v226.CardAccent.ImageColor3 = p224.Colour;
    v226.Emblem.Icon.Visible = not p224.HideIcon;
    v226.Emblem.Icon.Image = p224.Icon;
    v226.Emblem.Icon.ImageColor3 = p224.Colour;
    v226.TypeLabel.Text = p224.Label;
    v226.TypeLabel.TextColor3 = p224.Colour;
    v226.Highlight.Visible = p225;
    v226.Seals.Visible = false;
    v226.Vote.Visible = false;
    v226.Button.Visible = false;
    local Fog = v226:FindFirstChild("Fog");

    if Fog then
        Fog.Visible = false;
    end;

    v226.Parent = p222;

    return v226;
end;

function u36.SetupEvent(u227, p228, p229) -- Line: 1077
    -- upvalues: u12 (copy), formatDialogue (copy), Storage (copy), tween (copy), FunctionUtils (copy)
    local Ui = u227.Ui;
    local Stage = u227.Root.Voting.Stage;
    local Event = Stage.Event;
    local v230 = p228 or {};
    local v231 = p229 or (Ui.TravelInfo or {});
    Ui.VoteMode = "Event";
    Ui.VoteInfo = v231;
    Ui.EventOptions = {};
    Ui.PathCards = {};
    Stage.Paths.Visible = false;
    Event.Visible = true;

    if Stage:FindFirstChild("Scene") then
        Stage.Scene.Visible = false;
    end;

    local PathStyle = Ui:GetPathStyle({
        EncounterType = v231.EncounterType or "Event",
        MapType = v231.MapType,
        CardStyle = v231.CardStyle
    });
    u227:RefreshHeader(v231, v231.Title or "Event", PathStyle);
    local SceneImage = v230.SceneImage;
    local v232;

    if SceneImage == nil or SceneImage == "" then
        v232 = false;
    else
        v232 = not u12[SceneImage];
    end;

    Event.Scene.Visible = v232;
    Event.Scene.Picture.Image = v232 and SceneImage and SceneImage or "";
    Event.CardSlot.Visible = not v232;

    if not v232 then
        u227:PlaceCard(Event.CardSlot, v231, PathStyle, false);
    end;

    local Column = Event.Column;
    Column.Position = UDim2.fromOffset(v232 and 880 or 652, 300);
    Column.Size = UDim2.fromOffset(v232 and 920 or 1036, 700);
    local Body = Column.Story.Body;
    Body.Text = formatDialogue(v230.Dialogue or "...");
    u227.EventTextHeight = Ui:MeasureEventText(Body, Column.Size.X.Offset - 88);
    Ui:ClearConnect("EventOption", true);

    for _, child in Column.Options:GetChildren() do
        if child:IsA("GuiButton") then
            child:Destroy();
        end;
    end;

    for i, v in v230.Options or {} do
        local u233 = Storage.UI.EventOptionTemplate:Clone();
        u233.Name = "Option" .. i;
        u233.LayoutOrder = i;
        u233.Index.Number.Text = i;
        u233.Label.Text = v.Text or "";
        u233.Parent = Column.Options;
        u227.Fx:Attach(u233, {
            Scale = 1.012,
            Press = 0.985,
            Frames = { u233.Border },

            OnHover = function(p234) -- Line: 1128, Name: OnHover
                -- upvalues: tween (ref), u233 (copy)
                tween(u233.Hover, 0.16, {
                    BackgroundTransparency = p234 and 0 or 1
                });
            end
        });
        FunctionUtils:SetupConnect(Ui, "EventOption" .. i, u233.Activated:Connect(function() -- Line: 1132
            -- upvalues: Ui (copy), i (copy)
            Ui.PlayerClient.PlayerRequest:FireServer("SetVote", i);
        end));
        Ui.EventOptions[i] = u233;
    end;

    u227:LayoutEvent();
    FunctionUtils:SetupConnect(Ui, "EventTextBounds", Body:GetPropertyChangedSignal("TextBounds"):Connect(function() -- Line: 1139
        -- upvalues: u227 (copy)
        u227:LayoutEvent();
    end));
    Ui:ScaleVoteScreens();
    Ui:RenderVotes();
end;

function u36.LayoutEvent(p235) -- Line: 1146
    local Event = p235.Root.Voting.Stage.Event;
    local Column = Event.Column;
    local Story = Column.Story;
    local v236 = #(p235.Ui.EventOptions or {});
    local math_max_ret = math.max(p235.EventTextHeight or 0, Story.Body.TextBounds.Y);
    local v237 = math.ceil(math_max_ret) + 68;
    local math_max_ret2 = math.max(110, v237);
    local v238 = v236 * 80 + math.max(v236 - 1, 0) * 16;
    local v239 = math_max_ret2 + 30 + v238;
    local v240 = v239 <= 740 and 300 or math.max(272, 1040 - v239);
    Story.Size = UDim2.new(1, 0, 0, math_max_ret2);
    Column.Options.Position = UDim2.fromOffset(0, math_max_ret2 + 30);
    Column.Options.Size = UDim2.new(1, 0, 0, v238);
    Column.Position = UDim2.fromOffset(Column.Position.X.Offset, v240);
    Column.Size = UDim2.fromOffset(Column.Size.X.Offset, v239);
    Event.CardSlot.Position = UDim2.fromOffset(232, v240);
    Event.Scene.Position = UDim2.fromOffset(120, v240);
end;

function u36.SetTravelCard(p241, p242) -- Line: 1166
    -- upvalues: ReplicatedStorage (copy), u13 (copy), tideOf (copy), u14 (copy), u11 (copy), u15 (copy)
    local Ui = p241.Ui;
    local v243 = p242 or {};
    Ui.TravelInfo = v243;
    local Stage = p241.Root.Loading.Stage;
    local Column = Stage.Column;
    local v244 = v243.Night and true or false;
    local v245 = v243.Kind or "Encounter";
    local v246 = v243.Zone or (ReplicatedStorage.GameFolder:GetAttribute("Zone") or "");
    local Day = u13.Day;
    local Night = u13.Night;
    local v247 = tideOf(v246);

    if v247 and (v247.DayColour and v247.NightColour) then
        Day = v244 and v247.NightColour or v247.DayColour;
    elseif v244 then
        Day = Night or Day;
    end;

    local v248 = tideOf(v246);
    local PathStyle = Ui:GetPathStyle({
        EncounterType = v243.EncounterType,
        MapType = v243.MapType,
        CardStyle = v243.CardStyle
    });
    local v249 = v243 and (v243.MapType == "Camp" and "Camp" or (v243.EncounterType == "Boss" and "Boss" or ((v243.CardStyle == "Boss" or v243.CardStyle == "Cairn") and "Guardian" or ((v243.EncounterType == "Event" or (v243.EncounterType == "Gather" or v243.MapType == "Gather")) and "Event" or "Fight")))) or "Fight";
    local v250;

    if v245 == "Encounter" and (v243.CardStyle == "Descent" and Ui.LastPathCards ~= nil) then
        v250 = p241.Root.Voting.Visible;
    else
        v250 = false;
    end;

    p241.DescentQueued = v250;

    if p241.DescentQueued and p241.Root:FindFirstChild("DescentScreen") then
        p241:SetNight(p241.ForestNight, "");
    else
        p241:SetNight(v244, v246);
    end;

    local Eyebrow = Column.Eyebrow;
    Eyebrow.Setting.Text = u14[v245] or "SETTING OUT";
    local When = Eyebrow.When;
    local Day2 = v243.Day;
    local v251 = tideOf(v246);
    When.Text = (v251 and (v244 and v251.Night or v251.Day) or (v244 and "NIGHT" or "DAY")) .. " " .. (Day2 or 1);
    Eyebrow.When.TextColor3 = Day;
    Eyebrow.Zone.Text = string.upper(v246);
    local v252 = (v245 == "Road" or v245 == "Resume") and v246 and v246 or (v243.Title or v246);
    Column.Title.Text = v252;
    Column.TitleDrop.Text = v252;
    local Type = Column.Type;
    local v253, v254;

    if v245 == "Cleared" then
        Day = u13.Bone;
        v253 = "rbxassetid://128472852732179";
        v254 = "CLEARED";
    elseif v245 == "Resume" then
        v253 = "rbxassetid://125985997182642";
        v254 = "THE PARTY REGROUPS";
    elseif v245 == "Road" then
        if v248 then
            v253 = v244 and "rbxassetid://73145329124734" or "rbxassetid://72295765078418";
        else
            v253 = v244 and "rbxassetid://114633599702979" or "rbxassetid://78934954598820";
        end;

        v254 = v248 and (v244 and v248.NightStart or v248.DayStart) or (v244 and "NIGHT FALLS" or "A NEW DAY");
    elseif v245 == "Camp" then
        Day = PathStyle.Colour;
        v253 = "rbxassetid://122434627693921";
        v254 = "CAMP";
    else
        Day = PathStyle.Colour;
        v253 = u11[v249] or "rbxassetid://103676655072490";
        v254 = PathStyle.Label;
    end;

    Type.Glyph.Image = v253;
    Type.Glyph.ImageColor3 = Day;
    Type.Label.Text = v254;
    Type.Label.TextColor3 = Day;
    Column.Halo.ImageColor3 = Day;
    Column.Flavour.Text = (v245 == "Encounter" or v245 == "Camp") and (v243.Flavour or "") or "";
    local CardSlot = Stage.CardSlot;

    if v245 == "Encounter" then
        p241:PlaceCard(CardSlot, v243, PathStyle, true);
        CardSlot.Emblem.Visible = false;
    else
        local Card = CardSlot:FindFirstChild("Card");

        if Card then
            Card:Destroy();
        end;

        local Emblem = CardSlot.Emblem;
        Emblem.Visible = true;
        Emblem.Icon.Image = v253;
        Emblem.Icon.ImageColor3 = Day;
        Emblem.Glow.ImageColor3 = Day;
    end;

    local v255 = p241:RenderTrail(Column.Trail, v243.Trail, {
        Centre = 382,
        Width = 720,
        Step = 54,
        NodeScale = 0.84,
        Light = v245 == "Encounter" and "Next" or (v245 == "Cleared" and "End" or (v245 == "Camp" and "Camp" or nil)),
        Kind = v249
    });
    p241.TrailLight = v255.Play;
    local v256 = v255.Target or v255.Current;
    local v257;

    if v255.Total > 0 and v256 ~= nil then
        v257 = v245 == "Encounter" and true or v245 == "Cleared";
    else
        v257 = false;
    end;

    Type.Step.Visible = v257;
    Type.Step.Text = v256 and (`·  ROAD {v256 - (v255.Folded or 0)} OF {v255.Total - (v255.Folded or 0)}` or "") or "";
    Column.TrailLabel.Visible = v255.Total > 0;
    local v258 = v245 == "Encounter" and (v256 or v255.Walked) or v255.Walked;
    local v259 = v255.Boss or Ui:GetBossName();
    Column.TrailLabel.Text = `{v258 - (v255.Folded or 0)} OF {v255.Total - (v255.Folded or 0)}  ·  {string.upper(v259)}`;
    p241:RenderTravelOmen(v243, v246);
    Stage.Setting.Text = u15[v245] or "THE PARTY SETS OUT";
    Ui:ScaleVoteScreens();
    Ui:AnimateTravelDots();
    p241.PendingFlight = nil;

    if v245 == "Encounter" and Ui.LastPathCards then
        for _, v in Ui.LastPathCards do
            if v.Parent and v.Ribbon.NameLabel.Text == v243.Title then
                p241.PendingFlight = v;
                break;
            end;
        end;
    end;

    Ui.LastPathCards = nil;
    local PlayerClient = Ui.PlayerClient;

    if PlayerClient and (PlayerClient.State == nil and #PlayerClient.StateQueue == 0) then
        PlayerClient:AddToStateQueue("Loading");
    end;
end;

function u36.RenderTravelOmen(p260, p261, p262) -- Line: 1265
    -- upvalues: KeywordTips (copy), clearFrames (copy), Storage (copy)
    local Column = p260.Root.Loading.Stage.Column;
    local Omen = Column.Omen;
    local v263 = p261.Omens and p261.Omens[1];
    local v264;

    if type(p261.Vows) == "table" and #p261.Vows > 0 then
        v264 = p261.Vows or nil;
    else
        v264 = nil;
    end;

    p260.TravelVows = v264;
    Omen.Visible = v263 ~= nil and true or v264 ~= nil;
    Column.Chips.Visible = v264 ~= nil;

    if not Omen.Visible then
        return;
    end;

    Omen.Sigil.Visible = v263 ~= nil;
    Omen.Body.Visible = v263 ~= nil;
    Omen.VowCol.Visible = v264 ~= nil;
    Omen.VowCol.Divider.Visible = v263 ~= nil;

    if v263 then
        Omen.Size = UDim2.fromOffset(820, 196);
        Omen.Body.Size = UDim2.fromOffset(v264 and 426 or 640, 148);
        Omen.VowCol.Position = UDim2.new(1, -228, 0, 22);
        Omen.Body.Header.Label.Text = "AN OMEN HANGS OVER " .. string.upper(p262 or "");
        Omen.Body.NameLabel.Text = v263.Name or "";
        Omen.Body.Description.RichText = true;
        Omen.Body.Description.Text = KeywordTips.Mark(v263.Description or "");
        KeywordTips.Bind(Omen.Body.Description, {
            Anchor = Omen
        });
        p260:FillEffects(Omen.Body.Effects, v263.Effects);
        p260:DressOmenSigil(Omen:FindFirstChild("Sigil"), v263);
    else
        Omen.Size = UDim2.fromOffset(252, 196);
        Omen.VowCol.Position = UDim2.fromOffset(16, 22);
    end;

    if not v264 then
        return;
    end;

    local v265 = p261.Dread or 0;
    local Stack = Omen.VowCol.Stack;
    Stack.Seal.Number.Text = tostring(v265);
    Stack.Title.Text = #v264 == 1 and "YOU SWORE A VOW" or `YOU SWORE {#v264} VOWS`;
    Stack.Sub.Text = `+{5 * math.min(v265, 20)}% class XP`;
    local Chips = Column.Chips;
    clearFrames(Chips);
    local v266 = #v264 > 5;

    for i, v in v264 do
        local v267 = Storage.UI.VowChipTemplate:Clone();
        v267.LayoutOrder = i;
        v267.Content.Glyph.Image = v.Image or "";
        v267.Content.Label.Text = string.upper(v.Name or "");
        v267.Content.Label.Visible = not v266;
        v267.Pop.Scale = 0;
        v267.Parent = Chips;
    end;
end;

function u36.StampVows(u268, p269) -- Line: 1313
    -- upvalues: TweenService (copy)
    if not u268.TravelVows then
        return;
    end;

    local Column = u268.Root.Loading.Stage.Column;
    local Seal = Column.Omen.VowCol.Stack.Seal;
    local Chips = Column.Chips;
    local u270 = {};
    u268.StampToken = u270;
    Seal.Stamp.Scale = 1.8;
    Seal.Rotation = -16;
    Seal.ImageTransparency = 1;
    Seal.Number.TextTransparency = 1;
    Seal.Number.UIStroke.Transparency = 1;

    for _, child in Chips:GetChildren() do
        if child:IsA("GuiObject") then
            child.Pop.Scale = 0;
        end;
    end;

    task.delay(p269, function() -- Line: 1331
        -- upvalues: u268 (copy), u270 (copy), TweenService (ref), Seal (copy), Chips (copy)
        if u268.StampToken ~= u270 then
            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        TweenService:Create(Seal.Stamp, TweenInfo_new_ret, {
            Scale = 1
        }):Play();
        TweenService:Create(Seal, TweenInfo_new_ret, {
            Rotation = 0,
            ImageTransparency = 0
        }):Play();
        TweenService:Create(Seal.Number, TweenInfo.new(0.2), {
            TextTransparency = 0
        }):Play();
        TweenService:Create(Seal.Number.UIStroke, TweenInfo.new(0.2), {
            Transparency = 0
        }):Play();
        Chips.StampSound:Play();
    end);

    for _, child in Chips:GetChildren() do
        if child:IsA("GuiObject") then
            task.delay(p269 + 0.25 + child.LayoutOrder * 0.07, function() -- Line: 1342
                -- upvalues: u268 (copy), u270 (copy), child (copy), TweenService (ref), Chips (copy)
                if u268.StampToken ~= u270 or not child.Parent then
                    return;
                end;

                TweenService:Create(child.Pop, TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play();
                Chips.ChipSound:Play();
            end);
        end;
    end;
end;

function u36.IntroTravel(p271, p272) -- Line: 1351
    -- upvalues: tween (copy)
    local Stage = p271.Root.Loading.Stage;
    local Column = Stage.Column;
    local v273 = p272 or 0;
    p271:Fade(Column.Halo, 0.9, v273);
    p271:Fade(Column.Eyebrow, 0.7, v273, 18);
    p271:Fade(Column.TitleDrop, 0.7, v273 + 0.15, 18);
    p271:Fade(Column.Title, 0.7, v273 + 0.15, 18);
    p271:Fade(Column.Type, 0.7, v273 + 0.3, 18);
    p271:Fade(Column.Flavour, 0.7, v273 + 0.45, 18);
    p271:Fade(Column.Trail, 0.7, v273 + 0.65, 18);
    p271:Fade(Column.TrailLabel, 0.7, v273 + 0.65, 18);

    if Column.Omen.Visible then
        p271:Fade(Column.Omen, 0.7, v273 + 0.7, 18);
    end;

    p271:Fade(Stage.Setting, 0.6, v273 + 0.75, 18);
    local Emblem = Stage.CardSlot.Emblem;

    if Emblem.Visible then
        Emblem.Pop.Scale = 0.6;
        tween(Emblem.Pop, 0.6, {
            Scale = 1
        }, Enum.EasingStyle.Back, Enum.EasingDirection.Out, v273);
        p271:Fade(Emblem, 0.6, v273);
    end;

    local Card = Stage.CardSlot:FindFirstChild("Card");

    if Card and not p271.Flying then
        p271:Fade(Card, 0.8, v273, 26);
    end;

    if p271.TrailLight then
        p271.TrailLight(v273 + 1.05);
    end;

    p271:StampVows(v273 + 1.2);
    p271:Push();
end;

function u36.PlayDescent(u274) -- Line: 1384
    -- upvalues: tideOf (copy), tween (copy), RunService (copy)
    local DescentScreen = u274.Root:FindFirstChild("DescentScreen");

    if not DescentScreen then
        return false;
    end;

    local u275 = u274.Ui.TravelInfo or {};
    local Stage = DescentScreen.Stage;
    local AbsoluteSize = u274.Ui.MainUI.AbsoluteSize;
    Stage.Fit.Scale = math.max(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080, 0.1);
    Stage.Position = UDim2.fromScale(0.5, 0.5);
    local Forest = Stage.Forest;
    local v276 = u274.Scene[u274.ForestNight and "Night" or "Day"];
    local v277 = {
        Sky = { -560, 0, true },
        Far = { -900, 0, true },
        Ground = { -1500, -1.2 },
        Mid = { -1700, 1.4 },
        Near = { -2000, -2 }
    };

    for i in v277 do
        local v278 = Forest[i];
        v278.Image = v276[i].Image;
        v278.Position = UDim2.fromOffset(-20, -12);
        v278.Rotation = 0;
        v278.ImageTransparency = 0;
    end;

    local Fissure = Forest.Fissure;
    Fissure.Position = UDim2.fromOffset(0, 0);
    Fissure.CrackClip.Size = UDim2.fromOffset(0, 192);

    for _, child in Fissure.Shafts:GetChildren() do
        child.Size = UDim2.fromOffset(child:GetAttribute("Width"), 0);
        child.ImageTransparency = 1;
    end;

    for _, child in Forest.Clods:GetChildren() do
        child.Position = UDim2.fromOffset(child.Position.X.Offset, 786);
        child.BackgroundTransparency = 1;
        child.UIStroke.Transparency = 1;
    end;

    Stage.Abyss.ImageTransparency = 1;
    Stage.DepthGlow.ImageTransparency = 1;
    Stage.DepthGlow.Size = UDim2.fromOffset(720, 540);

    for _, child in Stage.Speeds:GetChildren() do
        child.Position = UDim2.fromOffset(child.Position.X.Offset, 1100);
        child.BackgroundTransparency = 1;
    end;

    for _, child in Stage.Roots:GetChildren() do
        child.Position = UDim2.fromOffset(child.Position.X.Offset, 1100);
        child.ImageTransparency = 1;
    end;

    for _, child in Stage.Rises:GetChildren() do
        child.Position = UDim2.fromOffset(child.Position.X.Offset, 1090);
        child.BackgroundTransparency = 1;
        child.Glow.ImageTransparency = 1;
    end;

    local Hollow = Stage.Hollow;
    Hollow.Visible = false;
    Hollow.AnchorPoint = Vector2.new(0.5, 0.5);
    Hollow.Position = UDim2.fromOffset(960, 540);
    Hollow.Size = UDim2.fromOffset(2150, 1210);
    local v279 = {};

    for _, child in Hollow:GetChildren() do
        local Lights = child:FindFirstChild("Lights");

        if Lights then
            Lights.ImageTransparency = 1;
            table.insert(v279, Lights);
        end;
    end;

    local Ring = Stage.Ring;
    Ring.Size = UDim2.fromOffset(40, 40);
    Ring.ImageTransparency = 1;
    local v280 = {};

    for _, child in Stage.Motes:GetChildren() do
        local Attribute = child:GetAttribute("Home");

        if not Attribute then
            Attribute = child.Position;
            child:SetAttribute("Home", Attribute);
        end;

        child.Position = Attribute;
        child.BackgroundTransparency = 1;
        table.insert(v280, child);
    end;

    Stage.Flash.BackgroundTransparency = 1;
    local Title = Stage.Title;
    local Eyebrow = Title.Eyebrow;
    Eyebrow.Label.TextTransparency = 1;
    Title.Glow.ImageTransparency = 1;
    Title.ZoneName.Text = u275.Zone or "The Hollow Below";
    Title.Drop.Text = Title.ZoneName.Text;
    Title.ZoneName.Sweep.Offset = Vector2.new(-1, 0);
    Title.Drop.Sweep.Offset = Vector2.new(-1, 0);
    Title.ZoneName.Position = UDim2.fromOffset(0, 76);
    Title.Drop.TextTransparency = 1;
    Title.Drop.Position = UDim2.fromOffset(5, 84);
    Title.Rule.Size = UDim2.fromOffset(0, 3);
    Title.Sub.TextTransparency = 1;
    local Sub = Title.Sub;
    local Night = u275.Night;
    local Day = u275.Day;
    local v281 = tideOf(u275.Zone);
    Sub.Text = `THE ROOTFALL  ·  <font color="#b0a0e6">{(v281 and (Night and v281.Night or v281.Day) or (Night and "NIGHT" or "DAY")) .. " " .. (Day or 1)}</font>`;
    DescentScreen.GroupTransparency = 0;
    DescentScreen.Visible = true;
    local Sounds = DescentScreen.Sounds;
    local Wind = Sounds.Wind;
    local v282 = Wind:GetAttribute("BaseVolume") or Wind.Volume;
    Wind:SetAttribute("BaseVolume", v282);
    Wind.Volume = v282;

    for i, v in {
        Rumble = 0,
        Crack = 0.2,
        Break = 0.65,
        Wind = 1,
        Impact = 3,
        Reveal = 3.5
    } do
        task.delay(v, function() -- Line: 1481
            -- upvalues: Sounds (copy), i (copy)
            Sounds[i]:Play();
        end);
    end;

    tween(Wind, 0.6, {
        Volume = 0
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 3);
    local os_clock_ret = os.clock();
    local v287 = RunService.RenderStepped:Connect(function() -- Line: 1488
        -- upvalues: os_clock_ret (copy), Stage (copy)
        local v283 = os.clock() - os_clock_ret;
        local v284 = 0;

        if v283 < 0.9 then
            v284 = math.clamp((v283 - 0.05) / 0.85, 0, 1) * 9;
        elseif v283 < 1.6 then
            v284 = 9 * (1 - (v283 - 0.9) / 0.7);
        end;

        if v283 >= 3 and v283 < 3.45 then
            v284 = math.max(v284, 14 * (1 - (v283 - 3) / 0.45));
        end;

        local UDim2_new = UDim2.new;
        local v285 = math.noise(v283 * 23, 1.3) * v284 * 2;
        local math_round_ret = math.round(v285);
        local v286 = math.noise(v283 * 23, 7.1) * v284 * 2;
        Stage.Position = UDim2_new(0.5, math_round_ret, 0.5, (math.round(v286)));
    end);
    tween(Fissure.CrackClip, 0.55, {
        Size = UDim2.fromOffset(1920, 192)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.2);

    for _, child in Fissure.Shafts:GetChildren() do
        local v288 = 0.5 + child:GetAttribute("Delay");
        tween(child, 0.55, {
            ImageTransparency = 0.1,
            Size = UDim2.fromOffset(child:GetAttribute("Width"), child:GetAttribute("Height"))
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, v288);
    end;

    for _, child in Forest.Clods:GetChildren() do
        local v289 = 0.55 + child:GetAttribute("Delay");
        local UDim2_fromOffset_ret = UDim2.fromOffset(child.Position.X.Offset + child:GetAttribute("Bx"), 786 + child:GetAttribute("By"));
        tween(child, 0.05, {
            BackgroundTransparency = 0
        }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, v289);
        tween(child.UIStroke, 0.05, {
            Transparency = 0
        }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, v289);
        tween(child, 0.45, {
            Rotation = 220,
            Position = UDim2_fromOffset_ret
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v289);
        task.delay(v289 + 0.45, function() -- Line: 1514
            -- upvalues: tween (ref), child (copy), UDim2_fromOffset_ret (copy)
            tween(child, 0.4, {
                BackgroundTransparency = 1,
                Position = UDim2_fromOffset_ret + UDim2.fromOffset(0, 260)
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            tween(child.UIStroke, 0.4, {
                Transparency = 1
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        end);
    end;

    for i, v in v277 do
        local v290 = {
            Position = UDim2.fromOffset(-20, -12 + v[1]),
            Rotation = v[2]
        };

        if v[3] then
            v290.ImageTransparency = 1;
        end;

        tween(Forest[i], 0.95, v290, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 1);
    end;

    tween(Fissure, 0.95, {
        Position = UDim2.fromOffset(0, -1500)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 1);
    tween(Stage.Abyss, 0.8, {
        ImageTransparency = 0
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0.85);
    tween(Stage.DepthGlow, 1.7, {
        ImageTransparency = 0.35,
        Size = UDim2.fromOffset(1680, 1260)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 1.2);

    for _, child in Stage.Roots:GetChildren() do
        local v291 = 1.25 + child:GetAttribute("Delay");
        tween(child, 0.15, {
            ImageTransparency = 0
        }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, v291);
        tween(child, 1.6, {
            Position = UDim2.fromOffset(child.Position.X.Offset, -1500)
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, v291);
    end;

    for _, child in Stage.Speeds:GetChildren() do
        local v292 = 1.35 + child:GetAttribute("Delay");
        tween(child, 0.1, {
            BackgroundTransparency = 0
        }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, v292);
        tween(child, 1.1, {
            Position = UDim2.fromOffset(child.Position.X.Offset, -500)
        }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, v292);
    end;

    for _, child in Stage.Rises:GetChildren() do
        local v293 = 1.4 + child:GetAttribute("Delay");
        tween(child, 0.1, {
            BackgroundTransparency = 0
        }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, v293);
        tween(child.Glow, 0.1, {
            ImageTransparency = 0.35
        }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, v293);
        tween(child, 1.4, {
            Position = UDim2.fromOffset(child.Position.X.Offset, -150)
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, v293);
    end;

    task.delay(2.95, function() -- Line: 1546
        -- upvalues: u274 (copy), u275 (copy)
        u274:SetNight(u275.Night, u275.Zone);
        u274.Ui:TransitionTo("Loading");
    end);
    task.delay(3, function() -- Line: 1550
        -- upvalues: Hollow (copy), Stage (copy), tween (ref), Ring (copy)
        Hollow.Visible = true;
        Stage.Flash.BackgroundTransparency = 0.05;
        tween(Stage.Flash, 0.75, {
            BackgroundTransparency = 1
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        tween(Hollow, 1.4, {
            Size = UDim2.fromOffset(1920, 1080)
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
        tween(Stage.DepthGlow, 0.3, {
            ImageTransparency = 1
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        Ring.ImageTransparency = 0.1;
        tween(Ring, 1.8, {
            ImageTransparency = 1,
            Size = UDim2.fromOffset(2800, 2800)
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    end);

    for _, v in { { 3.4, 0.65, 0.08 }, { 3.5, 1, 0.06 }, { 3.68, 0.4, 0.08 }, { 3.8, 0.8, 0.06 }, { 4.05, 0.15, 0.5 } } do
        local v294 = v;

        for _, v2 in v279 do
            tween(v2, v294[3], {
                ImageTransparency = v294[2]
            }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, v294[1]);
        end;
    end;

    for _, v in v280 do
        local v295 = 3.6 + v:GetAttribute("Delay");
        tween(v, 0.6, {
            BackgroundTransparency = 0
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, v295);
        tween(v, 3, {
            Position = v.Position + UDim2.fromOffset(v:GetAttribute("Dx"), v:GetAttribute("Dy"))
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, v295);
    end;

    tween(Eyebrow.Label, 0.6, {
        TextTransparency = 0
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 3.5);
    tween(Title.Glow, 0.8, {
        ImageTransparency = 0.55
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 3.8);
    tween(Title.ZoneName.Sweep, 1.1, {
        Offset = Vector2.new(1, 0)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 3.7);
    tween(Title.ZoneName, 0.9, {
        Position = UDim2.fromOffset(0, 40)
    }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 3.7);
    tween(Title.Drop.Sweep, 1.1, {
        Offset = Vector2.new(1, 0)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 3.75);
    tween(Title.Drop, 0.9, {
        TextTransparency = 0.15,
        Position = UDim2.fromOffset(5, 48)
    }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 3.85);
    tween(Title.Rule, 0.6, {
        Size = UDim2.fromOffset(560, 3)
    }, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 4.3);
    tween(Title.Sub, 0.6, {
        TextTransparency = 0
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 4.6);
    task.wait(6.7);
    tween(DescentScreen, 0.8, {
        GroupTransparency = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
    u274:IntroTravel(0.25);
    task.wait(0.85);
    v287:Disconnect();
    DescentScreen.Visible = false;
    Stage.Position = UDim2.fromScale(0.5, 0.5);
    Wind:Stop();
    Wind.Volume = v282;

    return true;
end;

function u36.PlayVoteToTravel(u296) -- Line: 1590
    -- upvalues: clearFrames (copy), tween (copy)
    local PendingFlight = u296.PendingFlight;
    u296.PendingFlight = nil;
    local DescentQueued = u296.DescentQueued;
    u296.DescentQueued = nil;

    if DescentQueued and (u296.Root.Voting.Visible and u296:PlayDescent()) then
        return true;
    end;

    local Ui = u296.Ui;
    local Root = u296.Root;
    local Stage = Root.Voting.Stage;
    local Stage2 = Root.Loading.Stage;
    local Card = Stage2.CardSlot:FindFirstChild("Card");

    if not (PendingFlight and (PendingFlight.Parent and (Card and (Root.Voting.Visible and not Root.TransitionScreen.Visible)))) then
        return false;
    end;

    local v297 = (PendingFlight.AbsolutePosition - Stage.AbsolutePosition) / Stage.HudScale.Scale - Vector2.new(436, 262);
    local Exit = Stage2.Exit;
    clearFrames(Exit);
    local v298 = Stage.Header:Clone();
    v298.Parent = Exit;
    local v299 = Stage.Paths:Clone();
    local v300 = v299.Cards:FindFirstChild(PendingFlight.Name);

    if v300 then
        v300:Destroy();
    end;

    v299.Parent = Exit;
    Exit.GroupTransparency = 0;
    Exit.Visible = true;
    u296.Flying = true;
    Ui:TransitionTo("Loading");
    Card.Position = UDim2.fromOffset(v297.X, v297.Y);
    Card.Rotation = PendingFlight.Rotation;
    local Fit = PendingFlight:FindFirstChild("Fit");
    local v301 = Card:FindFirstChild("FlightScale") or Instance.new("UIScale");
    v301.Name = "FlightScale";
    v301.Scale = Fit and (Fit.Scale or 1) or 1;
    v301.Parent = Card;

    if Fit then
        tween(v301, 1.1, {
            Scale = 1
        }, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut, 0.1);
    end;

    tween(Card, 1.1, {
        Rotation = 0,
        Position = UDim2.fromOffset(0, 0)
    }, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut, 0.1);
    task.delay(0.4, function() -- Line: 1634
        -- upvalues: u296 (copy)
        u296.Fx:Play("CardFlight");
    end);
    tween(Exit, 0.6, {
        GroupTransparency = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0.15);
    tween(v298, 0.6, {
        Position = v298.Position + UDim2.fromOffset(0, -14)
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0.15);
    local v302 = 0;

    for _, child in v299.Cards:GetChildren() do
        if child:IsA("GuiObject") then
            v302 = v302 + 1;
            tween(child, 0.7, {
                Position = child.Position + UDim2.fromOffset(0, v302 * 12 + 150),
                Rotation = child.Rotation + 4 + v302 * 4
            }, Enum.EasingStyle.Quad, Enum.EasingDirection.In, v302 * 0.07 + 0.1);
        end;
    end;

    task.delay(1.1, function() -- Line: 1646
        -- upvalues: Exit (copy), clearFrames (ref)
        if Exit.GroupTransparency >= 0.99 then
            Exit.Visible = false;
            clearFrames(Exit);
        end;
    end);
    u296:IntroTravel(0.85);
    task.wait(1.5);
    u296.Flying = false;

    return true;
end;

function u36.Sparks(p303, u304, u305) -- Line: 1658
    -- upvalues: tween (copy)
    local Rise = p303.Root.TransitionScreen.Rise;
    local Spark = p303.Root.TransitionScreen.Templates.Spark;
    task.spawn(function() -- Line: 1661
        -- upvalues: u304 (copy), Spark (copy), u305 (copy), Rise (copy), tween (ref)
        local v306 = os.clock() + u304;

        while os.clock() < v306 do
            for i = 1, 3 do
                local u307 = Spark:Clone();
                local v308 = u305 == "Top" and 0.168 + math.random() * 0.02 or 0.83 + math.random() * 0.02;
                u307.Position = UDim2.fromScale(math.random(), v308);
                u307.Parent = Rise.Sparks;
                local v309 = math.random(80, 130) / 100;
                tween(u307, v309, {
                    BackgroundTransparency = 1,
                    Position = u307.Position + UDim2.fromOffset(math.random(-24, 24), -math.random(50, 95))
                }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                tween(u307.Glow, v309, {
                    ImageTransparency = 1
                }, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
                task.delay(v309, function() -- Line: 1672
                    -- upvalues: u307 (copy)
                    u307:Destroy();
                end);
                local _ = i;
            end;

            task.wait(0.05);
        end;
    end);
end;

function u36.SetSmoke(p310, p311) -- Line: 1681
    for _, v in p310.Smoke do
        if p311 then
            v:Play();
        else
            v:Pause();
        end;
    end;
end;

function u36.PlayWipeSound(p312, p313) -- Line: 1691
    if not p313 then
        return;
    end;

    p312.WipeSoundAt = p312.WipeSoundAt or {};
    local os_clock_ret = os.clock();
    local v314 = p312.WipeSoundAt[p313.Name];

    if v314 and os_clock_ret - v314 < 0.35 then
        return;
    end;

    p312.WipeSoundAt[p313.Name] = os_clock_ret;
    local Attribute = p313:GetAttribute("BaseVolume");

    if not Attribute then
        Attribute = p313.Volume;
        p313:SetAttribute("BaseVolume", Attribute);
    end;

    if v314 and os_clock_ret - v314 < 5 then
        Attribute = Attribute * 0.55 or Attribute;
    end;

    p313.Volume = Attribute;
    p313.PlaybackSpeed = 0.94 + math.random() * 0.12;
    p313:Play();
end;

function u36.Wipe(u315, p316) -- Line: 1708
    -- upvalues: tween (copy)
    local TransitionScreen = u315.Root.TransitionScreen;
    local Rise = TransitionScreen.Rise;

    if p316 then
        local v317 = (u315.LiftEnds or 0) - os.clock();

        if v317 > 0 then
            task.wait(v317);
        end;

        u315.LiftEnds = nil;
    end;

    u315.WipeToken = (u315.WipeToken or 0) + 1;
    local WipeToken = u315.WipeToken;

    if u315.WipeTween then
        u315.WipeTween:Cancel();
        u315.WipeTween = nil;
    end;

    if not p316 then
        if not TransitionScreen.Visible then
            return;
        end;

        u315.LiftEnds = os.clock() + 0.85;
        u315:PlayWipeSound(TransitionScreen:FindFirstChild("RevealSound"));
        u315.WipeTween = tween(Rise, 0.85, {
            Position = UDim2.new(0, -60, -1.56, 0)
        }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        u315:Sparks(0.55, "Bottom");
        task.delay(0.85, function() -- Line: 1744
            -- upvalues: u315 (copy), WipeToken (copy), TransitionScreen (copy)
            if u315.WipeToken == WipeToken then
                TransitionScreen.Visible = false;
                u315:SetSmoke(false);
            end;
        end);

        return;
    end;

    if not TransitionScreen.Visible or Rise.Position.Y.Scale < -0.2693 then
        Rise.Position = UDim2.new(0, -60, 1, 0);
        TransitionScreen.Visible = true;
    end;

    u315:SetSmoke(true);
    local math_abs_ret = math.abs(Rise.Position.Y.Scale - -0.2593);

    if math_abs_ret < 0.01 then
        return;
    end;

    local v318 = math.clamp(math_abs_ret / 1.26, 0.25, 1) * 0.8;
    u315:PlayWipeSound(TransitionScreen:FindFirstChild("CoverSound"));
    u315.WipeTween = tween(Rise, v318, {
        Position = UDim2.new(0, -60, -0.2593, 0)
    }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    u315:Sparks(v318, "Top");
    task.wait(v318);
end;

return u36;
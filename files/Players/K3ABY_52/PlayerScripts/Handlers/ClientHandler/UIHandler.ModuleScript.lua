-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local SetData = require(game.ReplicatedStorage.Data.SetData);
local ItemGlyphs = require(game.ReplicatedStorage.Data.ItemGlyphs);
local u1 = {
    Health = "#ff6a62",
    Mana = "#60a5fa",
    Value = "#facc15",
    Empty = "#5d5a52",
    EmptyLabel = "#6e685c",
    Label = "#d6d0c2",
    Bonus = "#7ed957",
    Loss = "#ff6a62"
};
local u2 = {
    Party = {
        Frame = Color3.fromRGB(201, 192, 168),
        Fill = Color3.fromRGB(31, 29, 26),
        Health = Color3.fromRGB(126, 217, 87),
        Header = Color3.fromRGB(40, 36, 28),
        Name = Color3.fromRGB(236, 230, 214)
    },
    Self = {
        Frame = Color3.fromRGB(200, 170, 255),
        Fill = Color3.fromRGB(42, 33, 64),
        Health = Color3.fromRGB(126, 217, 87),
        Header = Color3.fromRGB(36, 26, 56),
        Name = Color3.fromRGB(200, 170, 255)
    },
    Foe = {
        Frame = Color3.fromRGB(225, 110, 100),
        Fill = Color3.fromRGB(42, 20, 20),
        Health = Color3.fromRGB(224, 101, 90),
        Header = Color3.fromRGB(56, 24, 26),
        Name = Color3.new(1, 1, 1)
    },
    Ally = {
        Frame = Color3.fromRGB(150, 206, 140),
        Fill = Color3.fromRGB(26, 34, 26),
        Health = Color3.fromRGB(126, 217, 87),
        Header = Color3.fromRGB(28, 40, 30),
        Name = Color3.fromRGB(208, 236, 200)
    },
    Objective = {
        Frame = Color3.fromRGB(150, 204, 232),
        Fill = Color3.fromRGB(22, 30, 38),
        Health = Color3.fromRGB(126, 200, 236),
        Header = Color3.fromRGB(24, 36, 48),
        Name = Color3.fromRGB(204, 232, 250)
    },
    Active = Color3.fromRGB(200, 170, 255),
    Target = Color3.fromRGB(255, 212, 121),
    Urgent = Color3.fromRGB(255, 106, 94)
};
local u3 = {
    Self = {
        Socket = Color3.fromRGB(200, 170, 255),
        Back = Color3.fromRGB(64, 46, 110),
        Cord = Color3.fromRGB(176, 152, 226),
        Icon = Color3.fromRGB(246, 238, 255),
        Glow = Color3.fromRGB(183, 150, 245)
    },
    Party = {
        Socket = Color3.fromRGB(201, 192, 168),
        Back = Color3.fromRGB(48, 44, 38),
        Cord = Color3.fromRGB(150, 140, 116),
        Icon = Color3.fromRGB(236, 230, 214),
        Glow = Color3.fromRGB(201, 192, 168)
    }
};
local u4 = {
    Self = Color3.fromRGB(89, 64, 150),
    Party = Color3.fromRGB(112, 102, 79),
    Foe = Color3.fromRGB(140, 43, 48),
    Ally = Color3.fromRGB(70, 112, 72)
};
local u5 = {
    Self = {
        Color3.fromRGB(226, 210, 255),
        Color3.fromRGB(183, 150, 245),
        Color3.fromRGB(138, 100, 214),
        Color3.fromRGB(106, 72, 176)
    },
    Party = {
        Color3.fromRGB(216, 204, 174),
        Color3.fromRGB(169, 157, 128),
        Color3.fromRGB(132, 122, 96),
        Color3.fromRGB(98, 90, 70)
    },
    Ally = {
        Color3.fromRGB(206, 238, 196),
        Color3.fromRGB(152, 208, 140),
        Color3.fromRGB(104, 166, 96),
        Color3.fromRGB(72, 124, 66)
    },
    Urgent = {
        Color3.fromRGB(255, 176, 166),
        Color3.fromRGB(255, 106, 94),
        Color3.fromRGB(214, 61, 51),
        Color3.fromRGB(168, 42, 34)
    }
};
local u6 = { "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X" };

local function shownHealth(p7) -- Line: 59
    local v8;

    if p7 > 0 then
        local math_round_ret = math.round(p7);
        v8 = math.max(1, math_round_ret) or 0;
    else
        v8 = 0;
    end;

    return v8;
end;

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
game:GetService("StarterGui");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local AmbienceHandler = require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
local InventoryHandler = require(LocalPlayer.PlayerScripts.Handlers.InventoryHandler);
local script_RunEnd = require(script.RunEnd);
local script_Wilds = require(script.Wilds);
local script_EventScene = require(script.EventScene);
local script_Oaths = require(script.Oaths);
local u9 = {
    Physical = {
        Label = "PHYSICAL",
        Total = "#ffb3a3",
        Icon = "rbxassetid://87442519474224",
        Colour = Color3.fromRGB(255, 90, 82)
    },
    Magic = {
        Label = "MAGIC",
        Total = "#ddd6ff",
        Icon = "rbxassetid://85121622202893",
        Colour = Color3.fromRGB(176, 160, 255)
    },
    Holy = {
        Label = "HOLY",
        Total = "#fff0cc",
        Icon = "rbxassetid://116809505800892",
        Colour = Color3.fromRGB(255, 222, 140)
    }
};
local ScalingChips = require(ReplicatedStorage.Classes.ScalingChips);
local u10 = {
    physical = "Physical",
    magic = "Magic",
    holy = "Holy"
};
local TextService = game:GetService("TextService");
local script_Omens = require(script.Omens);
local script_Bargain = require(script.Bargain);
local script_Boons = require(script.Boons);
local script_WickerHud = require(script.WickerHud);
local script_Camp = require(script.Camp);
local script_Station = require(script.Station);
local script_TrophyRack = require(script.TrophyRack);
local script_EclipseForge = require(script.EclipseForge);
local script_Bounty = require(script.Bounty);
local script_Settings = require(script.Settings);
local script_Pad = require(script.Pad);
local script_LevelUp = require(script.LevelUp);
local script_ButtonFX = require(script.ButtonFX);
local script_Prompt = require(script.Prompt);
local script_Gather = require(script.Gather);
local script_OreHide = require(script.OreHide);
local script_RageGauge = require(script.RageGauge);
local script_RoundsGauge = require(script.RoundsGauge);
local script_MistGauge = require(script.MistGauge);
local script_DeckHeart = require(script.DeckHeart);
local script_OathSeal = require(script.OathSeal);
local script_Foresight = require(script.Foresight);
local script_FlowGauge = require(script.FlowGauge);
local script_SummonPicker = require(script.SummonPicker);
local ItemsData = require(ReplicatedStorage.Data.ItemsData);
local u11 = {
    Earrings = 1,
    Neck = 2,
    Rings = 3,
    Waist = 4,
    Back = 5
};
local script_AimRings = require(script.AimRings);
local script_SplashMarks = require(script.SplashMarks);
local script_GuardLinks = require(script.GuardLinks);
local script_KnifeVolley = require(script.KnifeVolley);
local script_BlessVolley = require(script.BlessVolley);
local script_BannerPing = require(script.BannerPing);
local script_RiddlePlate = require(script.RiddlePlate);
local script_PlanTrack = require(script.PlanTrack);
local script_BossBar = require(script.BossBar);
local script_PracticePanel = require(script.PracticePanel);
local script_SpectatorView = require(script.SpectatorView);
local script_Quickdraw = require(script.Quickdraw);
local script_Coach = require(script.Coach);
local Loading = require(game:GetService("ReplicatedFirst"):WaitForChild("Loader"):WaitForChild("Loading"));
local Storage = ReplicatedStorage.Storage;
local KeywordTips = require(ReplicatedStorage.Classes.KeywordTips);
local StatData = require(ReplicatedStorage.Data.StatData);
local SettingsData = require(ReplicatedStorage.Data.SettingsData);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local InputMode = require(ReplicatedStorage:WaitForChild("InputMode"));
local BalanceData = require(ReplicatedStorage.Data.BalanceData);
local EffectData = require(ReplicatedStorage.Data.EffectData);
local EnemyData = require(ReplicatedStorage.Data.EnemyData);
local BountyData = require(ReplicatedStorage.Data.BountyData);
local ClassData = require(ReplicatedStorage.Data.ClassData);
local BannerData = require(ReplicatedStorage.Data.BannerData);
local BannerLook = require(ReplicatedStorage.Classes.BannerLook);
local Color3_fromRGB_ret = Color3.fromRGB(150, 148, 144);
local ZoneData = require(ReplicatedStorage.Data.ZoneData);
local VariantData = require(ReplicatedStorage.Data.VariantData);
local PassiveData = require(ReplicatedStorage.Data.PassiveData);
local BestiaryData = require(ReplicatedStorage.Data.BestiaryData);
local u12 = { "Name and lore", "Field notes", "Moves", "Spoils", "+%d%% damage, %d%% less taken" };
local u13 = {
    Basic = "ENEMY MOVE  ·  BASIC",
    Active = "ENEMY MOVE",
    Passive = "ENEMY PASSIVE",
    Trait = "ENEMY TRAIT"
};
local u14 = {
    Basic = Color3.fromRGB(150, 142, 124),
    Active = Color3.fromRGB(201, 192, 168),
    Passive = Color3.fromRGB(176, 150, 226),
    Trait = Color3.fromRGB(226, 160, 112)
};
local TweenInfo_new_ret = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local u15 = {
    Fight = {
        Icon = "rbxassetid://131871110562914",
        Label = "FIGHT",
        Frame = "rbxassetid://127478717198688",
        Accent = "rbxassetid://90675086554489",
        Colour = Color3.fromRGB(224, 101, 90)
    },
    Event = {
        Icon = "rbxassetid://98175767834936",
        Label = "EVENT",
        Frame = "rbxassetid://134877040629094",
        Accent = "rbxassetid://111675472086839",
        Colour = Color3.fromRGB(240, 205, 120)
    },
    Boss = {
        Icon = "rbxassetid://136503904579241",
        Label = "BOSS",
        Frame = "rbxassetid://78813958524370",
        Accent = "rbxassetid://111492457051485",
        HideIcon = true,
        Colour = Color3.fromRGB(216, 67, 58)
    },
    Gather = {
        Icon = "rbxassetid://71328601532660",
        Label = "GATHER",
        Frame = "rbxassetid://122661937363566",
        Accent = "rbxassetid://95732446308482",
        Colour = Color3.fromRGB(126, 217, 87)
    },
    Camp = {
        Icon = "rbxassetid://117800932782073",
        Label = "CAMP",
        Frame = "rbxassetid://134877040629094",
        Accent = "rbxassetid://111675472086839",
        Colour = Color3.fromRGB(201, 192, 168)
    },
    Grimwood = {
        Icon = "rbxassetid://136503904579241",
        Label = "BOSS",
        Frame = "rbxassetid://96970881439084",
        Accent = "rbxassetid://102989922991304",
        HideIcon = true,
        Colour = Color3.fromRGB(186, 160, 236)
    },
    Undercoil = {
        Icon = "rbxassetid://136503904579241",
        Label = "BOSS",
        Frame = "rbxassetid://89306933137752",
        Accent = "rbxassetid://81948245828771",
        HideIcon = true,
        Colour = Color3.fromRGB(96, 222, 190)
    },
    Cairn = {
        Icon = "rbxassetid://136503904579241",
        Label = "BOSS",
        Frame = "rbxassetid://78813958524370",
        Accent = "rbxassetid://111492457051485",
        HideIcon = true,
        Colour = Color3.fromRGB(198, 36, 52)
    },
    Descent = {
        Icon = "rbxassetid://98175767834936",
        Label = "DESCENT",
        Frame = "rbxassetid://110189179966904",
        Accent = "rbxassetid://83427886776068",
        HideIcon = true,
        Colour = Color3.fromRGB(112, 206, 178)
    }
};
local u16 = {
    Day = Color3.fromRGB(240, 205, 120),
    Night = Color3.fromRGB(169, 184, 255),
    NightText = Color3.fromRGB(185, 194, 232),
    DayEyebrow = Color3.fromRGB(189, 168, 119),
    NightEyebrow = Color3.fromRGB(154, 166, 216),
    Violet = Color3.fromRGB(200, 170, 255),
    Bone = Color3.fromRGB(201, 192, 168),
    CardFrame = Color3.fromRGB(255, 246, 226),
    White = Color3.fromRGB(255, 255, 255),
    Text = Color3.fromRGB(242, 234, 215),
    Body = Color3.fromRGB(201, 192, 168),
    Muted = Color3.fromRGB(148, 141, 126),
    OptionFill = Color3.fromRGB(21, 20, 26),
    OptionMine = Color3.fromRGB(34, 27, 51),
    Good = Color3.fromRGB(240, 192, 96),
    Bad = Color3.fromRGB(240, 176, 170)
};
local u17 = { "I", "II", "III", "IV", "V" };
local u18 = { { 0 }, { -2, 2 }, { -3, 0, 3 }, { -3, -1, 1, 3 } };
local HttpService2 = game:GetService("HttpService");
require(ReplicatedStorage.Classes.Signal);
local FunctionUtils = require(ReplicatedStorage.Classes.FunctionUtils);
local u19 = {};
u19.__index = u19;
u19.PlayerClient = nil;

function u19.new() -- Line: 209
    -- upvalues: u19 (copy), LocalPlayer (copy), script_ButtonFX (copy), script_RageGauge (copy), script_RoundsGauge (copy), script_MistGauge (copy), script_DeckHeart (copy), script_FlowGauge (copy), script_SummonPicker (copy), script_AimRings (copy), script_SplashMarks (copy), script_GuardLinks (copy), script_KnifeVolley (copy), script_BlessVolley (copy), script_RiddlePlate (copy), script_PlanTrack (copy), InventoryHandler (copy), script_BossBar (copy), script_OathSeal (copy), script_Foresight (copy), Players (copy), script_Prompt (copy), script_RunEnd (copy), script_Wilds (copy), script_EventScene (copy), script_Oaths (copy), script_Omens (copy), script_Bargain (copy), script_Boons (copy), script_Camp (copy), script_Station (copy), script_TrophyRack (copy), script_EclipseForge (copy), script_Gather (copy), script_LevelUp (copy), script_Settings (copy), script_PracticePanel (copy), script_SpectatorView (copy), script_Quickdraw (copy), script_Coach (copy), ScreenScale (copy), script_Pad (copy), ReplicatedStorage (copy)
    local u20 = setmetatable({}, u19);
    u20.Name = "UIHandler";
    u20.Connects = {};
    u20.Lobbies = {};
    u20.Selected = {
        SelectionType = nil,
        Selection = nil
    };
    u20.MainUI = script:WaitForChild("MainUI");
    u20.MainUI.Parent = LocalPlayer.PlayerGui;
    u20.SkillPage = "Actives";
    u20.CombatCards = {};
    u20.CardRatios = {};
    u20.FoeIndex = setmetatable({}, {
        __mode = "k"
    });
    u20.DeckSlots = {};
    u20.DeckFx = script_ButtonFX.new();
    u20.VitalPulses = {};
    u20.RageGauge = script_RageGauge.new();
    u20.RoundsGauge = script_RoundsGauge.new();
    u20.MistGauge = script_MistGauge.new();
    u20.DeckHeart = script_DeckHeart.new(u20);
    u20.FlowGauge = script_FlowGauge.new(u20);
    u20.SummonPicker = script_SummonPicker.new(u20);
    u20.AimRings = script_AimRings.new(u20);
    u20.SplashMarks = script_SplashMarks.new(u20);
    u20.GuardLinks = script_GuardLinks.new(u20);
    u20.KnifeVolley = script_KnifeVolley.new(u20);
    u20.BlessVolley = script_BlessVolley.new(u20);
    u20.RiddlePlateUI = script_RiddlePlate.new(u20);
    u20.PlanTrack = script_PlanTrack.new(u20);

    function InventoryHandler.BeginItemTarget(p21, p22, p23) -- Line: 241
        -- upvalues: u20 (copy)
        return u20:BeginItemTarget(p21, p22, p23);
    end;

    function InventoryHandler.CanQueueItem() -- Line: 244
        -- upvalues: u20 (copy)
        return u20:CanQueue();
    end;

    function InventoryHandler.SubmitItem(p24) -- Line: 247
        -- upvalues: u20 (copy)
        return u20:SubmitSelection(p24);
    end;

    u20.BossBar = script_BossBar.new(u20);
    u20.OathSeal = script_OathSeal.new(u20);
    u20.Foresight = script_Foresight.new(u20);
    u20.TurnOver = false;
    u20.DBs = {};
    u20.Votes = {};
    u20.ActiveCategories = {};
    u20.Departed = setmetatable({}, {
        __mode = "k"
    });
    u20.Connects.PartyMemberLeft = Players.PlayerRemoving:Connect(function(p25) -- Line: 260
        -- upvalues: u20 (copy)
        u20.Departed[p25] = true;

        if u20.MainUI.UI.Game.Visible then
            u20:HandlePlayerBar();
        end;
    end);
    u20.Prompt = script_Prompt.new(u20);
    u20:SetupMainUI();
    u20:SetupBountyUI();
    u20.RunEnd = script_RunEnd.new(u20);
    u20.Wilds = script_Wilds.new(u20);
    u20.EventScene = script_EventScene.new(u20);
    u20.Oaths = script_Oaths.new(u20);
    u20.Omens = script_Omens.new(u20);
    u20.Bargain = script_Bargain.new(u20);
    u20.Boons = script_Boons.new(u20);
    u20.RelicPick = require(script.RelicPick).new(u20);
    u20.RelicHud = require(script.RelicHud).new(u20);
    u20.Camp = script_Camp.new(u20);
    u20.Regroup = require(script.Regroup).new(u20);
    u20.Station = script_Station.new(u20);
    u20.TrophyRack = script_TrophyRack.new(u20);
    u20.EclipseForge = script_EclipseForge.new(u20);
    u20.Gather = script_Gather.new(u20);
    task.spawn(function() -- Line: 285
        -- upvalues: u20 (copy)
        u20:LoadBestiary();
    end);
    u20.LevelUpScreen = script_LevelUp.new(u20);
    u20.Settings = script_Settings.new(u20);
    u20.PracticePanel = script_PracticePanel.new(u20);
    u20.SpectatorView = script_SpectatorView.new(u20);
    u20.Quickdraw = script_Quickdraw.new(u20);
    u20.Coach = script_Coach.new(u20);

    for _, child in u20.MainUI.UI:GetChildren() do
        local Stage = child:FindFirstChild("Stage");

        if Stage and (Stage:IsA("GuiObject") and (Stage.AnchorPoint.X == 0.5 and (Stage.Size.X.Offset == 1920 and child.Name ~= "DescentScreen"))) then
            ScreenScale.ClearTopbar(Stage);
        end;
    end;

    u20.Pad = script_Pad.new(u20);
    u20:WatchPhaseHud();
    require(ReplicatedStorage:WaitForChild("TextFit")).Start();
    require(ReplicatedStorage:WaitForChild("PadCursor")).Start();

    return u20;
end;

function u19.TutorialStep(p26, p27, p28) -- Line: 308
    if p26.Coach then
        p26.Coach:Step(p27, p28);
    end;
end;

local function afterCutscene(u29) -- Line: 314
    if workspace:GetAttribute("CutsceneHold") then
        task.spawn(function() -- Line: 319
            -- upvalues: u29 (copy)
            while workspace:GetAttribute("CutsceneHold") do
                workspace:GetAttributeChangedSignal("CutsceneHold"):Wait();
            end;

            u29();
        end);

        return;
    end;

    u29();
end;

function u19.TutorialComplete(p30, p31) -- Line: 327
    if p30.Coach then
        p30.Coach:Complete(p31);
    end;
end;

function u19.ShowLevelUp(u32, u33) -- Line: 334
    local function u34() -- Line: 335
        -- upvalues: u32 (copy), u33 (copy)
        u32.LevelUpScreen:Show(u33);
    end;

    if workspace:GetAttribute("CutsceneHold") then
        task.spawn(function() -- Line: 319
            -- upvalues: u34 (copy)
            while workspace:GetAttribute("CutsceneHold") do
                workspace:GetAttributeChangedSignal("CutsceneHold"):Wait();
            end;

            u34();
        end);

        return;
    end;

    u32.LevelUpScreen:Show(u33);
end;

function u19.SetupMainUI(u35) -- Line: 340
    -- upvalues: AmbienceHandler (copy), UserInputService (copy), InventoryHandler (copy), LocalPlayer (copy), ScreenScale (copy)
    local GameFolder = game.ReplicatedStorage:WaitForChild("GameFolder");
    u35:SetupCombatHud();

    local function syncTimer() -- Line: 344
        -- upvalues: GameFolder (copy), u35 (copy)
        local Attribute = GameFolder:GetAttribute("TurnTime");
        local v36 = GameFolder:GetAttribute("TurnLimit") or 20;
        u35:SetTurnTimer(math.max(v36 + 1 - (Attribute or 1), 0), v36);
    end;

    u35.Connects.TimeChanged = GameFolder:GetAttributeChangedSignal("TurnTime"):Connect(syncTimer);
    u35.Connects.TimeLimitChanged = GameFolder:GetAttributeChangedSignal("TurnLimit"):Connect(syncTimer);
    u35.Connects.TurnChanged = GameFolder:GetAttributeChangedSignal("MatchTurns"):Connect(function() -- Line: 352
        -- upvalues: GameFolder (copy), u35 (copy), AmbienceHandler (ref)
        local Attribute = GameFolder:GetAttribute("MatchTurns");

        if Attribute and (u35.TopBar and (u35.TopBar.Round < Attribute and u35.MainUI.UI.Game.Visible)) then
            AmbienceHandler:PlaySound("TurnTick", true);
        end;

        u35:SetTopBarRound(Attribute or 1);
    end);
    u35.Connects.WaveChanged = GameFolder:GetAttributeChangedSignal("Wave"):Connect(function() -- Line: 360
        -- upvalues: u35 (copy)
        u35:UpdateWaveCounter();
    end);
    u35.Connects.WaveTotalChanged = GameFolder:GetAttributeChangedSignal("WaveTotal"):Connect(function() -- Line: 363
        -- upvalues: u35 (copy)
        u35:UpdateWaveCounter();
    end);
    u35:UpdateWaveCounter();

    for _, v in { "ArenaKills", "ArenaTarget", "ArenaEnds" } do
        u35.Connects["Arena" .. v] = GameFolder:GetAttributeChangedSignal(v):Connect(function() -- Line: 368
            -- upvalues: u35 (copy)
            u35:UpdateArenaCounter();
        end);
    end;

    u35:UpdateArenaCounter();
    u35.Connects.ToggleInventoryUIKeybind = UserInputService.InputBegan:Connect(function(p37, p38) -- Line: 374
        -- upvalues: InventoryHandler (ref), u35 (copy)
        if p37.KeyCode == Enum.KeyCode.Tab then
            InventoryHandler:ToggleActiveInventory("Inventory", not u35.MainUI.UI.InventoryUI.Visible, u35.ActiveCategories);
        end;
    end);

    for _, v in { "RunBoons", "OmenInfo", "VowInfo" } do
        u35.Connects["RunTab" .. v] = GameFolder:GetAttributeChangedSignal(v):Connect(function() -- Line: 381
            -- upvalues: u35 (copy)
            u35:RefreshRunTab();
        end);
    end;

    u35.Connects.RunTabMeal = game.Players.LocalPlayer:GetAttributeChangedSignal("Meal"):Connect(function() -- Line: 385
        -- upvalues: u35 (copy)
        u35:RefreshRunTab();
    end);

    for _, v in { "RunTurns", "RunCleared", "RunSlain" } do
        u35.Connects["RunSummary" .. v] = GameFolder:GetAttributeChangedSignal(v):Connect(function() -- Line: 390
            -- upvalues: u35 (copy)
            u35:RefreshRunSummary();
        end);
    end;

    u35.Connects.RunSummaryGold = LocalPlayer:GetAttributeChangedSignal("RunGoldEarned"):Connect(function() -- Line: 395
        -- upvalues: u35 (copy)
        u35:RefreshRunSummary();
    end);
    u35.Connects.UpdateScreenSize = u35.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 399
        -- upvalues: u35 (copy)
        u35:UpdateUI();
    end);
    u35.Connects.UpdateInputScale = ScreenScale.OnInputChanged(function() -- Line: 402
        -- upvalues: u35 (copy)
        u35:UpdateUI();
    end);

    for i, v in pairs({
        InventoryUI = u35.MainUI.UI.InventoryUI
    }) do
        u35.Connects["HideSkillPreview" .. i] = v:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 408
            -- upvalues: v (copy), u35 (copy)
            if not v.Visible then
                u35:HideSkillPreview();
                u35:HideAttributePreview();
            end;
        end);
    end;
end;

function u19.SetBagFilter(p39, p40, p41) -- Line: 417
    -- upvalues: InventoryHandler (copy)
    InventoryHandler:SetFilter(p40, p41);
end;

local u42 = {
    ["Soul Power"] = "SOUL"
};

function u19.SetManaLabel(p43, p44, p45) -- Line: 423
    -- upvalues: u42 (copy)
    if p44 then
        p44 = p44:FindFirstChild("Label");
    end;

    if not p44 then
        return;
    end;

    if p45 then
        p45 = p45:GetAttribute("ManaLabel");
    end;

    p44.Text = p45 and (u42[p45] or (string.upper(p45) or "MP")) or "MP";
end;

function u19.RefreshVitals(p46) -- Line: 430
    -- upvalues: LocalPlayer (copy), AmbienceHandler (copy), InventoryHandler (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    if p46.VitalCharacter ~= Character then
        p46.VitalCharacter = Character;
        p46.VitalRatios = {};
        p46.VitalTweens = {};
    end;

    local v47 = Character:GetAttribute("Health") or 0;
    local math_max_ret = math.max(v47, 0);
    local v48 = Character:GetAttribute("MaxHealth") or 1;
    local math_max_ret2 = math.max(v48, 1);
    local v49 = Character:GetAttribute("Mana") or 0;
    local math_max_ret3 = math.max(v49, 0);
    local v50 = Character:GetAttribute("MaxMana") or 1;
    local math_max_ret4 = math.max(v50, 1);
    local v51 = Character:GetAttribute("Level") or 1;
    local v52 = Character:GetAttribute("XP") or 0;
    local math_max_ret5 = math.max(v52, 0);
    local math_floor_ret = math.floor(20 * (v51 + 1) ^ 1.35);
    local v53;

    if p46.VitalLevel == nil then
        v53 = false;
    else
        v53 = p46.VitalLevel < v51;
    end;

    p46.VitalLevel = v51;
    local v54 = not v53;

    if v54 then
        if p46.VitalXP == nil then
            v54 = false;
        else
            v54 = p46.VitalXP < math_max_ret5;
        end;
    end;

    p46.VitalXP = math_max_ret5;

    if v54 and os.clock() - (p46.XPTickAt or 0) > 0.12 then
        p46.XPTickAt = os.clock();
        AmbienceHandler:PlaySound("XPTick", true);
    end;

    local Deck = p46.MainUI.UI.Game:FindFirstChild("Deck");
    local v55 = InventoryHandler.ViewCharacter and InventoryHandler:ViewCharacter() or nil;
    local v56 = {};
    local v57;

    if v55 then
        v57 = false;
    else
        v57 = InventoryHandler:GetProfilePage("Vitals") or false;
    end;

    local v58;

    if Deck then
        v58 = Deck:FindFirstChild("Vitals") or false;
    else
        v58 = false;
    end;

    v56[1], v56[2] = v57, v58;

    for _, v in v56 do
        if v then
            local v59 = p46:SetSoulForce(v.Health.Back, Character, math_max_ret2);
            p46:SetVitalBar(v.Health, math_max_ret, v59);
            p46:SetVitalBar(v.Mana, math_max_ret3, math_max_ret4);
            p46:SetVitalTicks(v.Health, v59);
            p46:SetVitalTicks(v.Mana, math_max_ret4);
            local v60;

            if math_max_ret > 0 then
                v60 = math_max_ret / math_max_ret2 <= 0.25;
            else
                v60 = false;
            end;

            p46:SetLowHealthPulse(v.Health, v60);
            p46:SetWardBar(v.Health.Back, Character, math_max_ret, v59);
            v.Health.Value.Text = p46:HealthText(math_max_ret, math_max_ret2, Character);
            v.Mana.Value.Text = `{math.floor(math_max_ret3)}<font size="15" color="#f3ecdc"> / {math_max_ret4}</font>`;
            p46:SetManaLabel(v.Mana, Character);
            local XP = v:FindFirstChild("XP");

            if XP then
                p46:SetVitalBar(XP, math_max_ret5, math_floor_ret, v53);
                XP.Value.Text = `{math_max_ret5} / {math_floor_ret} XP`;
            end;

            local Level = v:FindFirstChild("Level");

            if Level then
                Level.Level.Text = v51;
            end;
        end;
    end;

    local v61;

    if v55 then
        v61 = InventoryHandler:GetProfilePage("Vitals");
    else
        v61 = v55;
    end;

    if v61 then
        p46:ApplyDeckVitals(InventoryHandler.CharacterPage, v55);
        local XP = v61:FindFirstChild("XP");

        if XP then
            local v62 = v55:GetAttribute("Level") or 1;
            local v63 = v55:GetAttribute("XP") or 0;
            local math_max_ret6 = math.max(v63, 0);
            local math_floor_ret2 = math.floor(20 * (v62 + 1) ^ 1.35);
            p46:SetVitalBar(XP, math_max_ret6, math_floor_ret2);
            XP.Value.Text = `{math_max_ret6} / {math_floor_ret2} XP`;
        end;
    end;

    local v64 = p46:DeckCharacter();

    if v64 and (v64 ~= Character and (v64:GetAttribute("Merc") or v64:GetAttribute("PlayedBy") == LocalPlayer.Name)) then
        p46:ApplyDeckVitals(Deck, v64);
    else
        v64 = Character;
    end;

    p46:RefreshIncomingMana(v64);
    p46:RefreshRageVessel(v64, Deck);
    p46:RefreshPetVitals();
    p46:RefreshDeckState();
end;

function u19.ApplyDeckVitals(p65, p66, p67) -- Line: 510
    if p66 then
        p66 = p66:FindFirstChild("Vitals");
    end;

    if not p66 then
        return;
    end;

    local v68 = p67:GetAttribute("Health") or 0;
    local math_max_ret = math.max(v68, 0);
    local v69 = p67:GetAttribute("MaxHealth") or 1;
    local math_max_ret2 = math.max(v69, 1);
    local v70 = p67:GetAttribute("Mana") or 0;
    local math_max_ret3 = math.max(v70, 0);
    local v71 = p67:GetAttribute("MaxMana") or 1;
    local math_max_ret4 = math.max(v71, 1);
    local v72 = p65:SetSoulForce(p66.Health.Back, p67, math_max_ret2);
    p65:SetVitalBar(p66.Health, math_max_ret, v72);
    p65:SetVitalBar(p66.Mana, math_max_ret3, math_max_ret4);
    p65:SetVitalTicks(p66.Health, v72);
    p65:SetVitalTicks(p66.Mana, math_max_ret4);
    local v73;

    if math_max_ret > 0 then
        v73 = math_max_ret / math_max_ret2 <= 0.25;
    else
        v73 = false;
    end;

    p65:SetLowHealthPulse(p66.Health, v73);
    p65:SetWardBar(p66.Health.Back, p67, math_max_ret, v72);
    p66.Health.Value.Text = p65:HealthText(math_max_ret, math_max_ret2, p67);
    p66.Mana.Value.Text = `{math.floor(math_max_ret3)}<font size="15" color="#f3ecdc"> / {math_max_ret4}</font>`;
    p65:SetManaLabel(p66.Mana, p67);
end;

function u19.IncomingMana(p74, p75) -- Line: 529
    if not (p75 and game.ReplicatedStorage.GameFolder:GetAttribute("Turn")) then
        return 0;
    end;

    local Attribute = p75:GetAttribute("NextMana");

    if type(Attribute) ~= "number" or Attribute <= 0 then
        return 0;
    end;

    local v76 = p75:GetAttribute("Mana") or 0;
    local math_max_ret = math.max(v76, 0);
    local v77 = p75:GetAttribute("MaxMana") or 1;
    local math_max_ret2 = math.max(v77, 1);
    local v78 = math.min(math_max_ret + Attribute, math_max_ret2) - math_max_ret;

    return math.max(v78, 0);
end;

function u19.PlanningMana(p79, p80) -- Line: 538
    local v81 = p80 and (p80:GetAttribute("Mana") or 0) or 0;

    if p79:IsMyTurn() then
        return v81;
    end;

    return v81 + p79:IncomingMana(p80);
end;

function u19.RefreshIncomingMana(p82, p83) -- Line: 544
    -- upvalues: TweenService (copy)
    local Deck = p82.MainUI.UI.Game:FindFirstChild("Deck");

    if Deck then
        Deck = Deck:FindFirstChild("Vitals");
    end;

    if Deck then
        Deck = Deck:FindFirstChild("Mana");
    end;

    local v84;

    if Deck then
        v84 = Deck.Back:FindFirstChild("Incoming");
    else
        v84 = Deck;
    end;

    if not v84 then
        return;
    end;

    local v85 = p83 or p82:DeckCharacter();

    if not v85 then
        return;
    end;

    local v86 = v85:GetAttribute("Mana") or 0;
    local math_max_ret = math.max(v86, 0);
    local v87 = v85:GetAttribute("MaxMana") or 1;
    local math_max_ret2 = math.max(v87, 1);
    local v88 = p82:IncomingMana(v85);
    local v89 = math.floor(math_max_ret + v88) - math.floor(math_max_ret);
    local v90 = v89 > 0;
    v84.Visible = v90;

    if v90 then
        v84.Size = UDim2.fromScale(math.clamp((math_max_ret + v88) / math_max_ret2, 0, 1), 1);
    end;

    if p82.IncomingPulse and (not v90 or p82.IncomingTarget ~= v84) then
        p82.IncomingPulse:Cancel();
        p82.IncomingPulse = nil;
        v84.BackgroundTransparency = 0.42;
    end;

    if v90 and not p82.IncomingPulse then
        p82.IncomingTarget = v84;
        p82.IncomingPulse = TweenService:Create(v84, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            BackgroundTransparency = 0.7
        });
        p82.IncomingPulse:Play();
    end;

    local v91 = v90 and `<font color="#bee2ff"> +{v89}</font>` or "";
    Deck.Value.Text = `{math.floor(math_max_ret)}{v91}<font size="15" color="#f3ecdc"> / {math_max_ret2}</font>`;
end;

function u19.RefreshRageVessel(p92, p93, p94) -- Line: 575
    if p94 then
        p94 = p94:FindFirstChild("Vitals");
    end;

    if not p94 then
        return;
    end;

    local RageVessel = p94:FindFirstChild("RageVessel");
    local RoundsHeart = p94:FindFirstChild("RoundsHeart");
    local v95;

    if RageVessel == nil then
        v95 = false;
    else
        v95 = p93:GetAttribute("RageCap") ~= nil;
    end;

    local v96;

    if RoundsHeart == nil then
        v96 = false;
    else
        v96 = not v95 and p93:GetAttribute("RoundsCap") ~= nil;
    end;

    local MistHeart = p94:FindFirstChild("MistHeart");
    local v97;

    if MistHeart == nil then
        v97 = false;
    else
        v97 = not (v95 or v96) and p93:GetAttribute("MistCap") ~= nil;
    end;

    local Heart = p94:FindFirstChild("Heart");

    if Heart then
        Heart.Visible = not (v95 or (v96 or v97));
    end;

    if MistHeart then
        MistHeart.Visible = v97;

        if v97 then
            p92.MistGauge:Bind("Heart", MistHeart, p93);
        else
            p92.MistGauge:Unbind(MistHeart);
        end;
    end;

    if RageVessel then
        RageVessel.Visible = v95;

        if v95 then
            p92.RageGauge:Bind("Vessel", RageVessel, p93);
        else
            p92.RageGauge:Unbind(RageVessel);
        end;
    end;

    if RoundsHeart then
        RoundsHeart.Visible = v96;

        if v96 then
            p92.RoundsGauge:Bind("Heart", RoundsHeart, p93);

            return;
        end;

        p92.RoundsGauge:Unbind(RoundsHeart);
    end;
end;

local u98 = {
    Health = true,
    MaxHealth = true,
    Mana = true,
    MaxMana = true,
    ManaLabel = true,
    Level = true,
    Name = true,
    Dead = true,
    Effects = true,
    Initiative = true
};

function u19.MyPetModel(p99) -- Line: 616
    -- upvalues: LocalPlayer (copy)
    local Allies = workspace:FindFirstChild("Allies");

    if not Allies then
        return nil;
    end;

    for _, child in Allies:GetChildren() do
        if child:GetAttribute("Kind") == "Pet" and (child:GetAttribute("Owner") == LocalPlayer.Name and not (child:GetAttribute("Dead") or (child:GetAttribute("SoulKind") or (child:GetAttribute("Health") or 0) <= 0))) then
            return child;
        end;
    end;

    return nil;
end;

function u19.FitPetPlate(p100, p101, p102) -- Line: 627
    local v103 = p102 and 90 or 66;

    if p101:GetAttribute("BaseHeight") == v103 then
        return;
    end;

    p101:SetAttribute("BaseHeight", v103);
    p101.Size = UDim2.fromOffset(262, v103);
    p101.Back.Size = UDim2.fromOffset(262, v103);
    p101.Frame.Size = UDim2.fromOffset(272, v103 + 10);
    p101.Gems.Size = UDim2.fromOffset(272, v103 + 10);
    p101.Mana.Visible = p102;
    local v104 = p101:FindFirstChildOfClass("UIScale");
    p101.Position = UDim2.fromOffset(72, math.round((90 - v103) * (v104 and v104.Scale or 1)) + -22);
end;

function u19.RefreshPetVitals(u105) -- Line: 641
    -- upvalues: u98 (copy), u2 (copy)
    local Deck = u105.MainUI.UI.Game:FindFirstChild("Deck");
    local v106;

    if Deck then
        v106 = Deck.Vitals:FindFirstChild("Pet");
    else
        v106 = Deck;
    end;

    if not v106 then
        return;
    end;

    u105.VitalRatios = u105.VitalRatios or {};
    u105.VitalTweens = u105.VitalTweens or {};
    local v107 = u105:MyPetModel();

    if v107 ~= u105.PetModel then
        u105.PetModel = v107;
        local PetVitals = u105.Connects.PetVitals;

        if PetVitals then
            PetVitals:Disconnect();
            u105.Connects.PetVitals = nil;
        end;

        u105.VitalRatios[v106.Health] = nil;
        u105.VitalRatios[v106.Mana] = nil;

        if v107 then
            u105.Connects.PetVitals = v107.AttributeChanged:Connect(function(p108) -- Line: 658
                -- upvalues: u98 (ref), u105 (copy)
                if u98[p108] then
                    u105:RefreshPetVitals();
                end;
            end);
        end;
    end;

    v106.Visible = v107 ~= nil;
    u105:PlaceDeckHint(Deck);

    if not v107 then
        return;
    end;

    local v109 = v107:GetAttribute("Health") or 0;
    local math_max_ret = math.max(v109, 0);
    local v110 = v107:GetAttribute("MaxHealth") or 1;
    local math_max_ret2 = math.max(v110, 1);
    local v111 = v107:GetAttribute("Mana") or 0;
    local math_max_ret3 = math.max(v111, 0);
    local v112 = v107:GetAttribute("MaxMana") or 0;
    local math_max_ret4 = math.max(v112, 1);
    local v113 = v107:GetAttribute("Name") or (string.match(v107.Name, "^(.-)_[^_]*$") or v107.Name);
    v106.Header.NameLabel.Text = v113;
    v106.Header.Level.Text = `LV {v107:GetAttribute("Level") or 1}`;
    u105:FitPetPlate(v106, v112 > 0);
    u105:SetVitalBar(v106.Health, math_max_ret, math_max_ret2);
    u105:SetVitalTicks(v106.Health, math_max_ret2);
    u105:SetWardBar(v106.Health.Back, v107, math_max_ret, math_max_ret2);
    v106.Health.Value.Text = u105:HealthText(math_max_ret, math_max_ret2, v107);

    if v112 > 0 then
        u105:SetVitalBar(v106.Mana, math_max_ret3, math_max_ret4);
        v106.Mana.Value.Text = `{math.floor(math_max_ret3)}<font size="15" color="#f3ecdc"> / {math_max_ret4}</font>`;
        u105:SetManaLabel(v106.Mana, v107);
    end;

    local v114;

    if u105.CurrentInitiative == nil then
        v114 = false;
    else
        v114 = v107:GetAttribute("Initiative") == u105.CurrentInitiative;
    end;

    local Glow = v106.Back.Glow;
    Glow.Enabled = v114;
    Glow.Color = u2.Active;
    Glow.Thickness = 2;
    Glow.Transparency = 0;
end;

function u19.PlayVitalTween(p115, p116, p117, p118, p119) -- Line: 695
    -- upvalues: TweenService (copy)
    local v120 = p115.VitalTweens[p117];

    if v120 then
        v120:Cancel();
    end;

    local v121 = TweenService:Create(p117, p118, p119);
    p115.VitalTweens[p117] = v121;
    v121:Play();

    return v121;
end;

function u19.SetVitalBar(u122, u123, p124, p125, p126) -- Line: 706
    local Fill = u123.Back.Fill;
    local Chip = u123.Back:FindFirstChild("Chip");
    local math_clamp_ret = math.clamp(p124 / p125, 0, 1);
    local v127 = u122.VitalRatios[u123];
    u122.VitalRatios[u123] = math_clamp_ret;
    local UDim2_fromScale_ret = UDim2.fromScale(math_clamp_ret, 1);

    if v127 == nil then
        u122:PlayVitalTween(u123, Fill, TweenInfo.new(0), {
            Size = UDim2_fromScale_ret
        });

        if Chip then
            u122:PlayVitalTween(u123, Chip, TweenInfo.new(0), {
                Size = UDim2_fromScale_ret
            });
        end;

        return;
    end;

    if p126 then
        u122:PlayVitalTween(u123, Fill, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(1, 1)
        }).Completed:Connect(function(p128) -- Line: 724
            -- upvalues: Fill (copy), u122 (copy), u123 (copy), UDim2_fromScale_ret (copy)
            if p128 ~= Enum.PlaybackState.Completed then
                return;
            end;

            Fill.Size = UDim2.fromScale(0, 1);
            u122:PlayVitalTween(u123, Fill, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2_fromScale_ret
            });
        end);

        return;
    end;

    if math_clamp_ret < v127 then
        u122:PlayVitalTween(u123, Fill, TweenInfo.new(0), {
            Size = UDim2_fromScale_ret
        });

        if Chip then
            u122:PlayVitalTween(u123, Chip, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.35), {
                Size = UDim2_fromScale_ret
            });
        end;
    elseif v127 < math_clamp_ret then
        if Chip then
            u122:PlayVitalTween(u123, Chip, TweenInfo.new(0), {
                Size = UDim2_fromScale_ret
            });
        end;

        u122:PlayVitalTween(u123, Fill, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2_fromScale_ret
        });
    end;
end;

function u19.SetVitalTicks(p129, p130, p131) -- Line: 742
    local Ticks = p130.Back:FindFirstChild("Ticks");

    if not Ticks or Ticks:GetAttribute("Max") == p131 then
        return;
    end;

    Ticks:SetAttribute("Max", p131);
    local v132 = 500;

    for _, v in ipairs({ 10, 25, 50, 100, 250 }) do
        if p131 / v <= 10 then
            v132 = v;
            break;
        end;
    end;

    for _, child in Ticks:GetChildren() do
        if child.Name == "Mark" then
            child:Destroy();
        end;
    end;

    for i = 1, math.ceil(p131 / v132) - 1 do
        local v133 = Ticks.Tick:Clone();
        v133.Name = "Mark";
        v133.Visible = true;
        v133.Position = UDim2.fromScale(i * v132 / p131, 0);
        v133.Parent = Ticks;
        local _ = i;
    end;
end;

function u19.SetLowHealthPulse(p134, p135, p136) -- Line: 769
    -- upvalues: TweenService (copy)
    local Flash = p135.Back.Fill:FindFirstChild("Flash");

    if not Flash then
        return;
    end;

    local v137 = p134.VitalPulses[p135];

    if p136 and not v137 then
        local v138 = TweenService:Create(Flash, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            BackgroundTransparency = 0.5
        });
        p134.VitalPulses[p135] = v138;
        v138:Play();
    elseif not p136 and v137 then
        v137:Cancel();
        p134.VitalPulses[p135] = nil;
        Flash.BackgroundTransparency = 1;
    end;

    p135.Label.TextColor3 = p136 and Color3.fromRGB(255, 138, 128) or Color3.fromRGB(236, 230, 214);
end;

function u19.GetWard(p139, p140) -- Line: 786
    -- upvalues: HttpService2 (copy)
    if p140 then
        p140 = p140:GetAttribute("Effects");
    end;

    if type(p140) ~= "string" or p140 == "" then
        return 0;
    end;

    local success, result = pcall(HttpService2.JSONDecode, HttpService2, p140);

    if success then
        if type(result) == "table" then
            success = result.Warded;
        else
            success = false;
        end;
    end;

    local v141;

    if type(success) == "table" then
        local v142 = tonumber(success.Stacks) or 0;
        v141 = math.max(v142, 0) or 0;
    else
        v141 = 0;
    end;

    return v141;
end;

function u19.SoulForceOf(p143, p144) -- Line: 794
    local v145 = p144 and (tonumber(p144:GetAttribute("SoulForce")) or 0) or 0;
    local v146 = p144 and tonumber(p144:GetAttribute("SoulForceMax")) or 0;

    return math.max(v145, 0), math.max(v146, 0);
end;

function u19.SetSoulForce(p147, p148, p149, p150) -- Line: 800
    -- upvalues: TweenService (copy)
    if p148 then
        p148 = p148:FindFirstChild("SoulForce");
    end;

    local v151, v152 = p147:SoulForceOf(p149);

    if not p148 then
        return p150;
    end;

    if v152 <= 0 then
        p148.Visible = false;
        p147.SoulForceRatios = p147.SoulForceRatios or {};
        p147.SoulForceRatios[p148] = nil;

        return p150;
    end;

    local v153 = p150 + v152;
    p148.Visible = true;
    p148.Position = UDim2.fromScale(p150 / v153, 0);
    p148.Size = UDim2.fromScale(v152 / v153, 1);
    local math_clamp_ret = math.clamp(v151 / v152, 0, 1);
    p147.SoulForceRatios = p147.SoulForceRatios or {};
    local v154 = p147.SoulForceRatios[p148];
    p147.SoulForceRatios[p148] = math_clamp_ret;
    local UDim2_fromScale_ret = UDim2.fromScale(math_clamp_ret, 1);

    if v154 == nil then
        p148.Fill.Size = UDim2_fromScale_ret;
        p148.Chip.Size = UDim2_fromScale_ret;

        return v153;
    end;

    if math_clamp_ret < v154 then
        p148.Fill.Size = UDim2_fromScale_ret;
        TweenService:Create(p148.Chip, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.35), {
            Size = UDim2_fromScale_ret
        }):Play();

        return v153;
    end;

    p148.Chip.Size = UDim2_fromScale_ret;
    TweenService:Create(p148.Fill, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2_fromScale_ret
    }):Play();

    return v153;
end;

function u19.HealthText(p155, p156, p157, p158) -- Line: 834
    local Ward = p155:GetWard(p158);
    local v159;

    if Ward > 0 then
        local v160;

        if Ward > 0 then
            local math_round_ret = math.round(Ward);
            v160 = math.max(1, math_round_ret) or 0;
        else
            v160 = 0;
        end;

        v159 = `<font color="#d2daff"> +{v160}</font>` or "";
    else
        v159 = "";
    end;

    local v161, v162 = p155:SoulForceOf(p158);
    local v163;

    if v162 > 0 then
        local v164;

        if v161 > 0 then
            local math_round_ret = math.round(v161);
            v164 = math.max(1, math_round_ret) or 0;
        else
            v164 = 0;
        end;

        v163 = `<font color="#5fc9bf"> +{v164}</font>` or "";
    else
        v163 = "";
    end;

    local Debt = p155:GetDebt(p158);
    local v165;

    if Debt > 0 then
        local v166;

        if Debt > 0 then
            local math_round_ret = math.round(Debt);
            v166 = math.max(1, math_round_ret) or 0;
        else
            v166 = 0;
        end;

        v165 = `<font color="#e8665c"> −{v166}</font>` or "";
    else
        v165 = "";
    end;

    local v167;

    if p156 > 0 then
        local math_round_ret = math.round(p156);
        v167 = math.max(1, math_round_ret) or 0;
    else
        v167 = 0;
    end;

    return `{v167}{v159}{v165}<font size="16" color="#f3ecdc"> / {p157}</font>{v163}`;
end;

function u19.RefreshCardWard(p168, p169) -- Line: 844
    local v170 = p168.CombatCards[p169];

    if not v170 then
        return;
    end;

    local v171 = p169:GetAttribute("Health") or 0;
    local math_max_ret = math.max(v171, 0);
    local v172 = p169:GetAttribute("MaxHealth") or 1;
    local math_max_ret2 = math.max(v172, 1);
    v170.Health.Value.Text = p168:HealthText(math_max_ret, math_max_ret2, p169);
    p168:SetWardBar(v170.Health.Back, p169, math_max_ret, p168:SetSoulForce(v170.Health.Back, p169, math_max_ret2));
end;

function u19.GetDebt(p173, p174) -- Line: 853
    local v175 = p174 and tonumber(p174:GetAttribute("BloodDebt")) or 0;

    return math.max(v175, 0);
end;

function u19.SetWardBar(p176, p177, p178, p179, p180) -- Line: 857
    if not p177 then
        return;
    end;

    p176.WardBars = p176.WardBars or {};
    local math_clamp_ret = math.clamp(p179 / p180, 0, 1);
    local Debt = p176:GetDebt(p178);
    local math_min_ret = math.min(Debt / p180, math_clamp_ret);
    p176:SetOverlayBar(p177:FindFirstChild("Debt"), Debt, math_clamp_ret - math_min_ret, math_min_ret, math_clamp_ret);
    local Ward = p176:GetWard(p178);
    local math_clamp_ret2 = math.clamp(Ward / p180, 0, 1);
    local v181 = math.min(math_clamp_ret + math_clamp_ret2, 1) - math_clamp_ret2;
    local math_max_ret = math.max(v181, 0);
    p176:SetOverlayBar(p177:FindFirstChild("Shield"), Ward, math_max_ret, math_clamp_ret2, math_max_ret);
end;

function u19.SetOverlayBar(p182, p183, p184, p185, p186, p187) -- Line: 871
    if not p183 then
        return;
    end;

    local v188 = p182.WardBars[p183];

    if not v188 then
        if p184 <= 0 then
            p183.Visible = false;

            return;
        end;

        v188 = {
            Width = 0,
            Alpha = 0,
            Amount = 0,
            Flash = 0,
            Start = p187,
            Seed = math.random() * 3
        };
        p182.WardBars[p183] = v188;
    end;

    if v188.Amount + 0.05 < p184 then
        v188.Flash = math.max(v188.Flash, 0.7);

        if v188.Width < 0.002 then
            v188.Start = p187;
        end;
    elseif p184 < v188.Amount - 0.05 then
        v188.Flash = 1;
    end;

    v188.Amount = p184;
    v188.GoalStart = p185;
    v188.GoalWidth = p186;
    v188.GoalAlpha = p184 > 0 and 1 or 0;
    p182:RunWardBars();
end;

function u19.RunWardBars(u189) -- Line: 897
    -- upvalues: RunService (copy)
    if u189.WardConnection then
        return;
    end;

    u189.WardConnection = RunService.RenderStepped:Connect(function(p190) -- Line: 899
        -- upvalues: u189 (copy)
        local os_clock_ret = os.clock();
        local v191 = 1 - math.exp(-p190 * 11);
        local v192 = 1 - math.exp(-p190 * 7);

        for i, v in u189.WardBars do
            if i.Parent then
                v.Start = v.Start + (v.GoalStart - v.Start) * v191;
                v.Width = v.Width + (v.GoalWidth - v.Width) * v191;
                v.Alpha = v.Alpha + (v.GoalAlpha - v.Alpha) * v192;
                v.Flash = math.max(v.Flash - p190 * 3, 0);

                if v.GoalAlpha == 0 and (v.Alpha < 0.02 or v.Width < 0.002) then
                    i.Visible = false;
                    u189.WardBars[i] = nil;
                else
                    i.Visible = true;
                    i.Position = UDim2.fromScale(v.Start, 0);
                    i.Size = UDim2.fromScale(v.Width, 1);
                    i.GroupTransparency = 1 - v.Alpha;
                    i.Flash.BackgroundTransparency = 1 - v.Flash * 0.8;
                    local Hatch = i:FindFirstChild("Hatch");

                    if Hatch and v.Width > 0.0005 then
                        local v193 = Hatch:GetAttribute("Tile") or 18;
                        Hatch.Size = UDim2.fromScale(1 / v.Width, 1);
                        Hatch.Position = UDim2.new(-v.Start / v.Width, -(os_clock_ret * 6 % (v193 * 0.5)), 0, 0);
                    end;
                end;
            else
                u189.WardBars[i] = nil;
            end;
        end;

        if next(u189.WardBars) == nil then
            u189.WardConnection:Disconnect();
            u189.WardConnection = nil;
        end;
    end);
end;

function u19.SetOrganizerToggle(p194, p195, p196) -- Line: 936
end;

function u19.GetStatValueLabel(p197, p198) -- Line: 939
    -- upvalues: Storage (copy)
    local Value = p198:FindFirstChild("Value");

    if Value then
        return Value;
    end;

    local v199 = Storage.UI.StatTemplate.Value:Clone();
    v199.Parent = p198;

    return v199;
end;

function u19.StatisticsPage(p200) -- Line: 951
    -- upvalues: LocalPlayer (copy)
    if not LocalPlayer.Character then
        return;
    end;

    p200:UpdatePlayerStats();
end;

function u19.UpdatePlayerStats(u201) -- Line: 956
    -- upvalues: LocalPlayer (copy), FunctionUtils (copy), InventoryHandler (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    for _, v in ipairs({ "Class", "Race", "Level", "StatPoints", "Strength", "Constitution", "Dexterity", "Intelligence", "Faith" }) do
        FunctionUtils:SetupConnect(u201, v .. "HeaderChanged", Character:GetAttributeChangedSignal(v):Connect(function() -- Line: 961
            -- upvalues: InventoryHandler (ref)
            InventoryHandler:RefreshCharacterHeader();
            InventoryHandler:RefreshAttributes();
        end));
    end;

    for _, v in ipairs({ "Health", "MaxHealth", "Mana", "MaxMana", "ManaLabel", "NextMana", "XP", "Level", "Cooldowns", "Effects", "Rage", "RageCap", "RoundsCap", "MistCap", "Hushed", "Drowning", "Chained", "GazeLocked", "SoulForce", "SoulForceMax", "SolvedSkills" }) do
        FunctionUtils:SetupConnect(u201, "Vitals" .. v, Character:GetAttributeChangedSignal(v):Connect(function() -- Line: 969
            -- upvalues: u201 (copy)
            u201:RefreshVitals();
        end));
    end;

    local ProfilePage = InventoryHandler:GetProfilePage("Vitals");

    if ProfilePage then
        u201:BindSkillPreview(ProfilePage.Health, "Stat", "Health", "Vitals");
        u201:BindSkillPreview(ProfilePage.Mana, "Stat", "Mana", "Vitals");
    end;

    local ProfilePage2 = InventoryHandler:GetProfilePage("Stats");

    if ProfilePage2 then
        u201:BindSkillPreview(ProfilePage2.Points, "Points", "StatPoints");
    end;

    InventoryHandler:RefreshEquipmentSlots();
    InventoryHandler:RefreshCharacter();
    u201:RefreshVitals();
    u201:RefreshSkillCards();
    u201:RefreshDeckSkills();
    u201:RefreshRunTab();
    local ProfilePage3 = InventoryHandler:GetProfilePage("Skills");

    if ProfilePage3 then
        for _, child in ProfilePage3.Top.Modes:GetChildren() do
            if child:IsA("GuiButton") then
                if InventoryHandler.Fx and not child:FindFirstChild("FXScale") then
                    InventoryHandler.Fx:Attach(child, {
                        Scale = 1.04
                    });
                end;

                FunctionUtils:SetupConnect(u201, "SkillMode" .. child.Name, child.Activated:Connect(function() -- Line: 998
                    -- upvalues: u201 (copy), child (copy)
                    if u201.SkillPage == child.Name then
                        return;
                    end;

                    u201.SkillPage = child.Name;
                    u201:HideSkillPreview();
                    u201:RefreshSkillCards();
                end));
            end;
        end;
    end;
end;

function u19.SetupCombatHud(u202) -- Line: 1009
    -- upvalues: LocalPlayer (copy), AmbienceHandler (copy), UserInputService (copy), RunService (copy), script_BannerPing (copy)
    local Game = u202.MainUI.UI.Game;
    local Deck = Game.Deck;
    local GameFolder = game.ReplicatedStorage.GameFolder;
    u202.Connects.TurnPlayerChanged = GameFolder:GetAttributeChangedSignal("TurnPlayer"):Connect(function() -- Line: 1014
        -- upvalues: u202 (copy), GameFolder (copy)
        u202.TurnOver = false;

        if not GameFolder:GetAttribute("TurnPlayer") then
            u202.Queued = nil;
        end;

        if not u202:CanPick() then
            u202.Selected = {
                SelectionType = nil,
                Selection = nil
            };
        end;

        u202:RefreshIncomingMana();
        u202:RefreshDeckSkills();
        u202:RefreshDeckState();
        u202:KeepDeckPreview();
    end);
    u202.Connects.TurnUnitChanged = GameFolder:GetAttributeChangedSignal("TurnUnit"):Connect(function() -- Line: 1027
        -- upvalues: u202 (copy), GameFolder (copy), LocalPlayer (ref)
        u202.Selected = {
            SelectionType = nil,
            Selection = nil
        };

        if GameFolder:GetAttribute("TurnPlayer") == LocalPlayer.Name then
            u202.TurnOver = false;
        end;

        u202:RefreshDeckSkills();
        u202:RefreshVitals();
    end);
    u202:WatchSouls();
    local Allies = workspace:FindFirstChild("Allies");

    if Allies then
        u202.Connects.PetAllyAdded = Allies.ChildAdded:Connect(function() -- Line: 1038
            -- upvalues: u202 (copy)
            task.defer(function() -- Line: 1039
                -- upvalues: u202 (ref)
                u202:RefreshPetVitals();
            end);
        end);
        u202.Connects.PetAllyRemoved = Allies.ChildRemoved:Connect(function() -- Line: 1043
            -- upvalues: u202 (copy)
            u202:RefreshPetVitals();
        end);
    end;

    local u203 = {
        Guard = "Guard",
        Focus = "Focused"
    };

    for _, child in Deck.CommandsCard.Commands:GetChildren() do
        if child:IsA("GuiButton") then
            u202.DeckFx:Attach(child, {
                Scale = 1.06,
                Press = 0.94,
                Frames = { child.Border }
            });
            u202.Connects["DeckCommand" .. child.Name] = child.Activated:Connect(function() -- Line: 1052
                -- upvalues: u202 (copy), child (copy)
                u202:UseCommand(child.Name);
            end);
            u202.Connects["DeckCommandEnter" .. child.Name] = child.MouseEnter:Connect(function() -- Line: 1055
                -- upvalues: u203 (copy), child (copy), AmbienceHandler (ref), u202 (copy)
                local v204 = u203[child.Name];
                AmbienceHandler:PlaySound("PreviewItem", true);
                local v205;

                if child.Name == "Gear" then
                    v205 = u202:GearSkills() or nil;
                else
                    v205 = nil;
                end;

                if v205 and #v205 == 1 then
                    u202:ShowSkillPreview("Action", v205[1].Action, child, "Above");

                    return;
                end;

                if v204 then
                    u202:ShowStatusPreview(v204, {
                        Length = 1
                    }, child, "Above");
                end;
            end);
            u202.Connects["DeckCommandLeave" .. child.Name] = child.MouseLeave:Connect(function() -- Line: 1065
                -- upvalues: u202 (copy), child (copy)
                u202:HideStatusPreview();

                if child.Name == "Gear" then
                    u202:LeaveSkillPreview(child);
                end;
            end);
        end;
    end;

    local u206 = {
        [Enum.KeyCode.One] = 1,
        [Enum.KeyCode.Two] = 2,
        [Enum.KeyCode.Three] = 3,
        [Enum.KeyCode.Four] = 4,
        [Enum.KeyCode.Five] = 5,
        [Enum.KeyCode.Six] = 6,
        [Enum.KeyCode.Seven] = 7,
        [Enum.KeyCode.Eight] = 8,
        [Enum.KeyCode.Nine] = 9
    };
    local u207 = {
        [Enum.KeyCode.G] = "Guard",
        [Enum.KeyCode.F] = "Focus",
        [Enum.KeyCode.Q] = "Items",
        [Enum.KeyCode.E] = "Gear"
    };
    local InventoryUI = u202.MainUI.UI.InventoryUI;
    u202.Connects.DeckInventoryOverlap = InventoryUI:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 1081
        -- upvalues: Deck (copy), InventoryUI (copy), u202 (copy)
        Deck.Visible = not InventoryUI.Visible;

        if InventoryUI.Visible then
            u202:HideSkillPreview();
            u202:HideStatusPreview();
        end;
    end);
    Deck.Visible = not InventoryUI.Visible;
    local u208 = nil;
    u202.Connects.CombatCancelClick = UserInputService.InputEnded:Connect(function(p209) -- Line: 1091
        -- upvalues: LocalPlayer (ref), u208 (ref), Game (copy), Deck (copy), UserInputService (ref), u202 (copy)
        if p209.UserInputType ~= Enum.UserInputType.MouseButton2 or LocalPlayer:GetAttribute("Freecam") then
            return;
        end;

        local v210 = u208;
        u208 = nil;

        if v210 and (Game.Visible and (Deck.Visible and (UserInputService:GetMouseLocation() - v210).Magnitude < 6)) then
            u202:CancelSkillSelection();
        end;
    end);
    u202.Connects.CombatHotkeys = UserInputService.InputBegan:Connect(function(p211, p212) -- Line: 1099
        -- upvalues: Game (copy), Deck (copy), LocalPlayer (ref), u208 (ref), UserInputService (ref), u206 (copy), u202 (copy), u207 (copy)
        if p212 or not (Game.Visible and (Deck.Visible and not LocalPlayer:GetAttribute("Freecam"))) then
            return;
        end;

        if p211.UserInputType == Enum.UserInputType.MouseButton2 then
            u208 = UserInputService:GetMouseLocation();

            return;
        end;

        local v213 = u206[p211.KeyCode];

        if v213 and (u202.SummonPicker.Open and u202.SummonPicker:Pick(v213)) then
            return;
        end;

        if v213 then
            local v214 = u202.DeckSlots[v213];

            if v214 then
                u202:SelectDeckSkill(v214.Name);
            end;
        elseif u207[p211.KeyCode] then
            u202:UseCommand(u207[p211.KeyCode]);
        end;
    end);
    u202.Connects.OverheadDodge = RunService.RenderStepped:Connect(function(p215) -- Line: 1119
        -- upvalues: Game (copy), u202 (copy)
        if Game.Visible then
            u202:DodgeOverheads((math.min(p215, 0.05)));
        end;
    end);
    u202:BindSkillPreview(Deck.Vitals.Health, "Stat", "Health", "DeckVitals", "Above");
    u202:BindSkillPreview(Deck.Vitals.Mana, "Stat", "Mana", "DeckVitals", "Above");
    u202:SetupTopBar();
    u202.BannerPing = script_BannerPing.new(u202);
    u202:SetupTurnHerald();
    u202.DeckHeart:Bind(Deck);
    u202.OathSeal:Bind(Deck);
    u202.FlowGauge:Bind(Deck);
    u202.SummonPicker:Bind(Deck);
    u202:ScaleCombatHud();
end;

function u19.ScaleCombatHud(p216) -- Line: 1136
    -- upvalues: SettingsData (copy), LocalPlayer (copy), ScreenScale (copy)
    local Game = p216.MainUI.UI.Game;
    local AbsoluteSize = p216.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    local v217 = math.clamp(math_min_ret, 0.6, 1.25) * (SettingsData.Get(LocalPlayer, "HudSize") / 100);
    local Deck = Game:FindFirstChild("Deck");
    local v218;

    if Deck then
        v218 = ScreenScale.Fit(Deck, v217) or v217;
    else
        v218 = v217;
    end;

    for _, v in { "TurnOrder", "Party", "Foes", "Deck", "WaveBanner", "TurnHerald", "EncounterNote", "RiddlePlate", "PlanTrack" } do
        local v219 = Game:FindFirstChild(v);
        local v220;

        if v219 then
            v220 = v219:FindFirstChild("HudScale");
        else
            v220 = v219;
        end;

        if v220 then
            local v221 = tonumber(v219:GetAttribute("HudFactor")) or 1;
            local v222;

            if v219:GetAttribute("FitSolo") then
                v222 = ScreenScale.Fit(v219, v217) or v218;
            else
                v222 = v218;
            end;

            v220.Scale = v222 * v221;
        end;
    end;

    for _, v in { "Party", "Foes" } do
        local v223 = Game:FindFirstChild(v);

        if v223 then
            v223.Position = UDim2.new(v223.Position.X.Scale, v223.Position.X.Offset, 0, (math.round(10 + 106 * v218)));
        end;
    end;
end;

function u19.IsMyTurn(p224) -- Line: 1159
    -- upvalues: LocalPlayer (copy)
    local v225;

    if game.ReplicatedStorage.GameFolder:GetAttribute("TurnPlayer") == LocalPlayer.Name then
        v225 = not p224.TurnOver;
    else
        v225 = false;
    end;

    return v225;
end;

function u19.CanQueue(p226) -- Line: 1163
    if not game.ReplicatedStorage.GameFolder:GetAttribute("Turn") or (p226:IsMyTurn() or game.ReplicatedStorage.GameFolder:GetAttribute("NoQueue")) then
        return false;
    end;

    local v227, v228 = p226:DeckCharacter();

    if v228 or not v227 then
        return false;
    end;

    if v227:GetAttribute("PlayedBy") then
        return false;
    end;

    return (v227:GetAttribute("Health") or 0) > 0;
end;

function u19.CanPick(p229) -- Line: 1171
    return p229:IsMyTurn() or p229:CanQueue();
end;

function u19.NoQueueNote(u230) -- Line: 1175
    -- upvalues: TweenService (copy)
    if u230:IsMyTurn() or not game.ReplicatedStorage.GameFolder:GetAttribute("NoQueue") then
        return;
    end;

    local NoQueueNote = u230.MainUI.UI.Game:FindFirstChild("NoQueueNote");

    if not NoQueueNote then
        return;
    end;

    local Label = NoQueueNote.Label;
    local os_clock_ret = os.clock();
    u230.NoQueueShown = os_clock_ret;
    NoQueueNote.Visible = true;
    Label.TextTransparency = 0;
    Label.TextStrokeTransparency = 0.35;
    NoQueueNote.Position = UDim2.new(0.5, 0, 1, -250);
    TweenService:Create(NoQueueNote, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 1, -258)
    }):Play();
    task.delay(1.6, function() -- Line: 1187
        -- upvalues: u230 (copy), os_clock_ret (copy), TweenService (ref), Label (copy)
        if u230.NoQueueShown ~= os_clock_ret then
            return;
        end;

        TweenService:Create(Label, TweenInfo.new(0.4), {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }):Play();
    end);
end;

function u19.QueuedName(p231) -- Line: 1193
    local Queued = p231.Queued;

    if Queued then
        return Queued.SelectionType == "Item" and (Queued.ItemName or "Item") or (Queued.SelectionType == "Action" and Queued.Selection or Queued.SelectionType);
    end;

    return nil;
end;

function u19.QueueSelection(p232, p233) -- Line: 1202
    -- upvalues: AmbienceHandler (copy)
    if not p232:CanQueue() then
        AmbienceHandler:PlaySound("FailError", true);
        p232:NoQueueNote();

        return false;
    end;

    if p233.SelectionType == "Item" and not (p233.ItemName or (not p232.Selected or p232.Selected.SelectionType ~= "Item")) then
        p233.ItemName = p232.Selected.ItemName;
    end;

    local v234 = p232.PlayerClient.RequestPlayer:InvokeServer("QueueSelection", p233);

    if v234 == "Free" then
        p232.Queued = nil;
        p232.Selected = {
            SelectionType = nil,
            Selection = nil
        };
        p232:RefreshDeckState();
        p232.AimRings:Refresh();

        return true;
    end;

    if v234 == "Fired" then
        p232.Queued = nil;

        if p233.Overcharge then
            p232.OverchargeArmed = nil;
        end;

        p232:FinishTurn();

        return true;
    end;

    if not v234 then
        AmbienceHandler:PlaySound("FailError", true);

        return v234;
    end;

    p232.Queued = p233;
    p232.Selected = {
        SelectionType = nil,
        Selection = nil
    };
    p232.QueuedAt = os.clock();
    AmbienceHandler:PlaySound("EquipItem", true);
    p232:RefreshDeckState();

    return v234;
end;

function u19.ClearQueue(u235, p236) -- Line: 1239
    -- upvalues: AmbienceHandler (copy)
    if not u235.Queued then
        return;
    end;

    u235.Queued = nil;

    if not p236 then
        AmbienceHandler:PlaySound("CloseWindow", true);
        task.spawn(function() -- Line: 1244
            -- upvalues: u235 (copy)
            u235.PlayerClient.RequestPlayer:InvokeServer("QueueSelection", false);
        end);
    end;

    u235:RefreshDeckState();
end;

function u19.QueueResult(p237, p238) -- Line: 1251
    -- upvalues: AmbienceHandler (copy)
    local Queued = p237.Queued;
    p237.Queued = nil;

    if p238 == "Free" then
        p237.TurnOver = false;
        p237.Selected = {
            SelectionType = nil,
            Selection = nil
        };
        p237:RefreshDeckState();
        p237.AimRings:Refresh();

        return;
    end;

    if p238 and (Queued and Queued.Overcharge) then
        p237.OverchargeArmed = nil;
    end;

    if p238 then
        p237:FinishTurn();

        return;
    end;

    AmbienceHandler:PlaySound("FailError", true);
    p237:RefreshDeckState();
    p237:ShowTurnHerald();
end;

function u19.CanOvercharge(p239) -- Line: 1274
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local v240;

    if Character == nil or Character:GetAttribute("Class") ~= "Wizard" then
        v240 = false;
    else
        v240 = (Character:GetAttribute("Health") or 1) > 0;
    end;

    return v240;
end;

function u19.OverchargeOffer(p241, p242, p243) -- Line: 1280
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy)
    if not (p243 and (p241:CanOvercharge() and (p242 ~= "ManaSiphon" and not p243.Picks))) then
        return false;
    end;

    if p241:DeckCharacter() ~= LocalPlayer.Character then
        return false;
    end;

    local Wizard = require(ReplicatedStorage.Data.ClassData).Wizard;

    if not (Wizard and (Wizard.Actions and Wizard.Actions[p242])) then
        return false;
    end;

    if (p241:GetCooldowns()[p242] or 0) > 0 then
        return false;
    end;

    local Character = LocalPlayer.Character;
    local v244 = not p241:IsMyTurn() and p241:CanQueue();
    local v245 = v244 and p241:PlanningMana(Character) or (Character and (Character:GetAttribute("Mana") or 0) or 0);
    local Parse = require(ReplicatedStorage.Data.UpgradeData).Parse;

    if Character then
        Character = Character:GetAttribute("Upgrades");
    end;

    if p241:DeckCost(p242, p243, Parse(Character), v245).Affordable ~= true then
        return false;
    end;

    local v246 = p241:SpellCost(p242, p243);
    local v247 = v245 - v246;
    local v248;

    if v247 >= 1 then
        v248 = p241:OverchargeNeed(v246) <= v247;
    else
        v248 = false;
    end;

    return v248;
end;

function u19.SpellCost(p249, p250, p251) -- Line: 1298
    -- upvalues: ReplicatedStorage (copy)
    local UpgradeData = require(ReplicatedStorage.Data.UpgradeData);
    local v252 = p249:DeckCharacter();
    local Parse = UpgradeData.Parse;
    local v253;

    if v252 then
        v253 = v252:GetAttribute("Upgrades");
    else
        v253 = v252;
    end;

    local v254 = Parse(v253);
    local v255 = p251 and (UpgradeData.GetManaCost(p250, p251.ManaCost or 0, v254) or 0) or 0;

    if v252 then
        v252 = v252:GetAttribute("BoonCost" .. p250);
    end;

    if type(v252) ~= "number" then
        v252 = v255;
    end;

    return tonumber(v252) or 0;
end;

function u19.OverchargeWaived(p256) -- Line: 1311
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy)
    local u257 = p256:DeckCharacter() or LocalPlayer.Character;

    if not u257 then
        return false;
    end;

    if u257:GetAttribute("OverchargeFree") then
        return true;
    end;

    if not require(ReplicatedStorage.Data.UpgradeData).Parse(u257:GetAttribute("Upgrades")).FocusedSiphon then
        return false;
    end;

    local u258 = {};
    pcall(function() -- Line: 1318
        -- upvalues: u258 (ref), u257 (copy)
        u258 = game:GetService("HttpService"):JSONDecode(u257:GetAttribute("Effects") or "{}");
    end);
    local v259;

    if type(u258) == "table" then
        v259 = u258.Overflowing ~= nil;
    else
        v259 = false;
    end;

    return v259;
end;

function u19.OverchargeNeed(p260, p261) -- Line: 1324
    -- upvalues: ReplicatedStorage (copy)
    if p260:OverchargeWaived() then
        return 0;
    end;

    local PassiveData2 = require(ReplicatedStorage.Data.PassiveData);
    local v262 = PassiveData2.Overcharging and PassiveData2.Overcharging.Tuning or {};

    if p261 <= 0 then
        return v262.FreeNeed or 20;
    end;

    local v263 = math.ceil(p261 * (v262.Margin or 0.2) * 10) / 10;

    return math.max(1, v263);
end;

function u19.ChooseOvercharge(p264, p265, p266) -- Line: 1336
    p264.OverchargeArmed = p266 or nil;
    p264:SelectDeckSkill(p265, true);
end;

function u19.ToggleOvercharge(p267) -- Line: 1342
    -- upvalues: LocalPlayer (copy), AmbienceHandler (copy)
    local Character = LocalPlayer.Character;

    if not p267:CanOvercharge() then
        p267.OverchargeArmed = nil;

        return;
    end;

    if not p267.OverchargeArmed and (Character:GetAttribute("Mana") or 0) < 1 then
        AmbienceHandler:PlaySound("FailError", true);

        return;
    end;

    p267.OverchargeArmed = not p267.OverchargeArmed or nil;
    AmbienceHandler:PlaySound(p267.OverchargeArmed and "ButtonPress" or "CloseWindow", true);
end;

function u19.SubmitSelection(p268, p269) -- Line: 1356
    -- upvalues: ReplicatedStorage (copy), LocalPlayer (copy), AmbienceHandler (copy)
    if type(p269) == "table" and (p269.SelectionType == "Action" and (p269.Target2 == nil and type(p269.Target) == "number")) then
        local v270 = require(ReplicatedStorage.Data.ActionData)[p269.Selection];

        if v270 and (v270.FoeTargets == 2 and (p268.Selected and (p268.Selected.Selection == p269.Selection and p268:SplitFoePicks()))) then
            local First = p268.Selected.First;

            if not First then
                p268.Selected.First = p269.Target;
                local v271 = p268:FindEnemyFromIndex(p269.Target);
                local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.FXHandler);

                if success and (result and (result.ActionCallout and v271)) then
                    result:ActionCallout(v271, "Target 1 of 2", false);
                end;

                p268:RefreshDeckState();
                p268:RefreshTargetHighlights();

                return true;
            end;

            p268.Selected.First = nil;
            local v272;

            if p269.Target == First then
                v272 = nil;
            else
                v272 = p269.Target or nil;
            end;

            p269.Target = First;
            p269.Target2 = v272;
            p268:RefreshTargetHighlights();
        end;
    end;

    if type(p269) == "table" and (p269.SelectionType == "Action" and (p269.Selection ~= "ManaSiphon" and (p268.OverchargeArmed and p268:CanOvercharge()))) then
        p269.Overcharge = true;
    end;

    if not p268:IsMyTurn() then
        return p268:QueueSelection(p269);
    end;

    if p268.AwaitingSelection then
        p268.HeldSelection = p269;
        p268.Queued = p269;
        p268.Selected = {
            SelectionType = nil,
            Selection = nil
        };
        AmbienceHandler:PlaySound("EquipItem", true);
        p268:RefreshDeckState();
        p268.AimRings:Refresh();

        return true;
    end;

    p268.AwaitingSelection = true;
    local v273 = p268.PlayerClient.RequestPlayer:InvokeServer("RequestSelection", p269);
    p268.AwaitingSelection = nil;
    local HeldSelection = p268.HeldSelection;
    p268.HeldSelection = nil;

    if v273 == "Free" then
        p268.Queued = nil;
        p268.Selected = {
            SelectionType = nil,
            Selection = nil
        };
        p268:RefreshDeckState();
        p268.AimRings:Refresh();

        if HeldSelection then
            task.spawn(p268.SubmitSelection, p268, HeldSelection);

            return v273;
        end;
    elseif v273 then
        p268.Queued = nil;

        if p269.Overcharge then
            p268.OverchargeArmed = nil;
        end;

        p268:FinishTurn();

        if HeldSelection then
            task.spawn(p268.QueueSelection, p268, HeldSelection);

            return v273;
        end;
    else
        AmbienceHandler:PlaySound("FailError", true);

        if HeldSelection then
            p268.Queued = nil;
            task.spawn(p268.SubmitSelection, p268, HeldSelection);
        end;
    end;

    return v273;
end;

function u19.GearSkills(p274) -- Line: 1425
    -- upvalues: InventoryHandler (copy), ItemsData (copy), ReplicatedStorage (copy), ItemGlyphs (copy), u11 (copy)
    local _, v275 = p274:DeckCharacter();

    if v275 then
        return {};
    end;

    local v276 = {};

    for _, v in pairs(InventoryHandler.Items or {}) do
        local v277 = v.Equipped and ItemsData[v.ItemId];
        local v278 = v277 and v277.IsEquipment and v277.CombatAction_;
        local v279;

        if v278 then
            v279 = require(ReplicatedStorage.Data.ActionData)[v278];
        else
            v279 = v278;
        end;

        if v279 then
            local v280 = ItemGlyphs.IsArt(v277);
            local v281 = v280 and v277.ItemImage_ or (v279.Image and (tostring(v279.Image) or "") or "");

            if v281 == "" then
                v281 = ItemGlyphs.For(v277);
            end;

            if v281 ~= "" and not v281:find("rbxasset") then
                v281 = "rbxassetid://" .. v281;
            end;

            local v282 = {
                Item = v,
                Action = v278,
                Image = v281
            };
            local v283 = not v280;

            if v283 then
                local v284 = v279.Image and tostring(v279.Image) ~= "";
                v283 = not v284;
            end;

            v282.Glyph = v283;
            v282.Category = v277.Category;
            v282.Name = v279.Name or v278;
            table.insert(v276, v282);
        end;
    end;

    table.sort(v276, function(p285, p286) -- Line: 1446
        -- upvalues: u11 (ref)
        local v287 = u11[p285.Category] or 9;
        local v288 = u11[p286.Category] or 9;

        if v287 == v288 then
            return p285.Action < p286.Action;
        end;

        return v287 < v288;
    end);

    return v276;
end;

function u19.GearReady(p289, p290) -- Line: 1455
    -- upvalues: HttpService2 (copy)
    local v291 = p289:DeckCharacter();
    local v292 = {};

    if v291 then
        v291 = v291:GetAttribute("GearSpent");
    end;

    local v293;

    if type(v291) == "string" then
        local v294;
        v294, v293 = pcall(HttpService2.JSONDecode, HttpService2, v291);

        if v294 then
            if type(v293) ~= "table" then
                v293 = v292;
            end;
        else
            v293 = v292;
        end;
    else
        v293 = v292;
    end;

    local v295 = v293[p290];
    local v296 = (p289:IsMyTurn() or p289:CanQueue()) and v295 == nil;

    return v296, v295;
end;

function u19.UseGearSkill(p297, p298) -- Line: 1470
    -- upvalues: ItemsData (copy), AmbienceHandler (copy), InventoryHandler (copy)
    if not p298 then
        return;
    end;

    local v299 = ItemsData[p298.ItemId];

    if v299 then
        v299 = v299.CombatAction_;
    end;

    if not p297:CanPick() then
        p297:PlayFail();
        p297:NoQueueNote();

        return;
    end;

    local v300, v301 = p297:GearReady(v299);

    if not v300 then
        p297:Deny(v301 == "Camp" and "Recharges at Camp" or (v301 == "Fight" and "Once per Fight" or nil));

        return;
    end;

    AmbienceHandler:PlaySound("ButtonPress", true);
    p297:HideSkillPreview();
    InventoryHandler:UseCombatItem(p298);
end;

function u19.UseCommand(p302, p303) -- Line: 1489
    -- upvalues: AmbienceHandler (copy), InventoryHandler (copy)
    if p303 == "Gear" then
        local v304 = p302:GearSkills();
        local Deck = p302.MainUI.UI.Game:FindFirstChild("Deck");

        if Deck then
            Deck = Deck.CommandsCard.Commands:FindFirstChild("Gear");
        end;

        if #v304 == 0 then
            p302:Deny("No Gear Skill");

            return;
        end;

        if #v304 == 1 then
            p302:UseGearSkill(v304[1].Item);

            return;
        end;

        if Deck then
            if not p302:CanPick() then
                p302:PlayFail();
                p302:NoQueueNote();

                return;
            end;

            p302:HideSkillPreview();

            if not p302.SummonPicker.Open then
                AmbienceHandler:PlaySound("ButtonPress", true);
            end;

            p302.SummonPicker:ToggleGear(v304, Deck);
            p302:RefreshDeckState();
        end;

        return;
    end;

    if p303 == "Bag" then
        AmbienceHandler:PlaySound("ButtonPress", true);
        InventoryHandler:ToggleActiveInventory("Inventory", not p302.MainUI.UI.InventoryUI.Visible, p302.ActiveCategories);

        return;
    end;

    if p303 == "Items" then
        AmbienceHandler:PlaySound("ButtonPress", true);
        InventoryHandler:ToggleActiveInventory("Inventory", true, p302.ActiveCategories);
        p302:SetBagFilter("POTIONS");

        return;
    end;

    if not p302:CanPick() then
        AmbienceHandler:PlaySound("FailError", true);
        p302:NoQueueNote();

        return;
    end;

    if p303 == "Guard" then
        local v305 = p302:DeckCharacter();

        if v305 and (v305:GetAttribute("Drowning") or v305:GetAttribute("Chained")) or p302:GuardRest() >= 2 then
            AmbienceHandler:PlaySound("FailError", true);

            return;
        end;
    end;

    if not p302:IsMyTurn() and p302:QueuedName() == p303 then
        p302:ClearQueue();

        return;
    end;

    AmbienceHandler:PlaySound("ButtonPress", true);
    p302:HideStatusPreview();
    p302.Selected = {
        SelectionType = nil,
        Selection = nil
    };
    p302:SubmitSelection({
        User = "Player",
        SelectionType = p303
    });
end;

function u19.GuardRest(p306) -- Line: 1546
    local v307, v308 = p306:DeckCharacter();

    if v308 or not v307 then
        return 0;
    end;

    local v309 = v307:GetAttribute("GuardWait") or 0;

    if not p306:IsMyTurn() then
        v309 = v309 - 1;
    end;

    return math.max(v309, 0);
end;

local Color3_fromRGB_ret2 = Color3.fromRGB(176, 178, 188);

local function crackReveal(p310, p311) -- Line: 1558
    if p311 >= 1 then
        p310.Transparency = NumberSequence.new(0);

        return;
    end;

    local math_clamp_ret = math.clamp(p311, 0.001, 0.98);
    p310.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(math_clamp_ret, 0),
        NumberSequenceKeypoint.new(math.min(math_clamp_ret + 0.02, 0.999), 1),
        NumberSequenceKeypoint.new(1, 1)
    });
end;

function u19.SetGuardCracked(u312, u313, p314) -- Line: 1572
    -- upvalues: TweenService (copy), crackReveal (copy), AmbienceHandler (copy), RunService (copy), Color3_fromRGB_ret2 (copy)
    local Crack = u313:FindFirstChild("Crack");
    local Icon = u313:FindFirstChild("Icon");

    if not (Crack and Icon) then
        return;
    end;

    if u313:GetAttribute("Cracked") == true == p314 then
        return;
    end;

    u313:SetAttribute("Cracked", p314);

    if u312.GuardCrackConnection then
        u312.GuardCrackConnection:Disconnect();
        u312.GuardCrackConnection = nil;
    end;

    local Reveal = Crack:FindFirstChild("Reveal");
    u313.Rotation = 0;

    if not p314 then
        TweenService:Create(Crack, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 1
        }):Play();
        TweenService:Create(Icon, TweenInfo.new(0.3), {
            ImageColor3 = Color3.new(1, 1, 1)
        }):Play();

        return;
    end;

    Crack.ImageTransparency = 0;

    if Reveal then
        crackReveal(Reveal, 0);
    end;

    AmbienceHandler:PlaySound("GuardCrack", true);
    local os_clock_ret = os.clock();
    local u315 = false;
    u312.GuardCrackConnection = RunService.Heartbeat:Connect(function() -- Line: 1596
        -- upvalues: os_clock_ret (copy), Reveal (copy), crackReveal (ref), u315 (ref), TweenService (ref), Icon (copy), Color3_fromRGB_ret2 (ref), u313 (copy), u312 (copy)
        local v316 = os.clock() - os_clock_ret;
        local v317;

        if v316 < 0.05 then
            v317 = v316 / 0.05 * 0.24;
        else
            v317 = v316 < 0.2 and 0.24 or math.min((v316 - 0.2) / 0.07, 1) * 0.76 + 0.24;
        end;

        if Reveal then
            crackReveal(Reveal, v317);
        end;

        if v316 >= 0.22 and not u315 then
            u315 = true;
            TweenService:Create(Icon, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageColor3 = Color3_fromRGB_ret2
            }):Play();
        end;

        if u315 then
            local v318 = v316 - 0.22;
            u313.Rotation = v318 < 0.18 and math.sin(v318 * 90) * 3 * (1 - v318 / 0.18) or 0;
        end;

        if v316 > 0.45 then
            u313.Rotation = 0;

            if Reveal then
                Reveal.Transparency = NumberSequence.new(0);
            end;

            if u312.GuardCrackConnection then
                u312.GuardCrackConnection:Disconnect();
                u312.GuardCrackConnection = nil;
            end;
        end;
    end);
end;

function u19.GetCooldowns(p319) -- Line: 1630
    local u320 = p319:DeckCharacter();

    if u320 then
        u320 = u320:GetAttribute("Cooldowns");
    end;

    if not u320 then
        return {};
    end;

    local success, result = pcall(function() -- Line: 1634
        -- upvalues: u320 (copy)
        return game:GetService("HttpService"):JSONDecode(u320);
    end);

    return not (success and (type(result) == "table" and result)) and {} or result;
end;

function u19.FeintUpdate(p321, p322) -- Line: 1640
    if p321.Foresight then
        p321.Foresight:Update(p322);
    end;
end;

function u19.SelectDeckSkill(p323, p324, p325) -- Line: 1646
    -- upvalues: AmbienceHandler (copy), ReplicatedStorage (copy)
    if p323.Foresight and p323.Foresight:Grab(p324) then
        return;
    end;

    if not p323:CanPick() then
        AmbienceHandler:PlaySound("FailError", true);
        p323:NoQueueNote();

        return;
    end;

    if not (p323:IsMyTurn() or (p323.Selected.Selection or p323:QueuedName() ~= p324)) then
        p323:ClearQueue();

        return;
    end;

    if p324 == "RaceTab" or p324 == "MoreTab" then
        local v326 = nil;

        for _, v in p323.DeckSlots do
            if v.Tab and v.Name == p324 then
                v326 = v;
            end;
        end;

        if not v326 then
            return;
        end;

        if p323.Selected.Selection then
            p323.Selected = {
                SelectionType = nil,
                Selection = nil
            };
            p323:RefreshTargetHighlights();
        end;

        p323:HideSkillPreview();
        p323:HideTurnHerald(true);

        if not p323.SummonPicker.Open then
            AmbienceHandler:PlaySound("ButtonPress", true);
        end;

        p323.SummonPicker:ToggleRace(v326.Picks, v326.Slot, v326.Mode);
        p323:RefreshDeckState();

        return;
    end;

    local v327 = require(ReplicatedStorage.Data.ActionData)[p324];

    if not v327 then
        return;
    end;

    if v327.Picks then
        if p323.Selected.Selection then
            p323.Selected = {
                SelectionType = nil,
                Selection = nil
            };
            p323:RefreshDeckState();
        end;

        p323:HideTurnHerald(true);
        local v328 = nil;

        for _, v in p323.DeckSlots do
            if v.Name == p324 then
                v328 = v.Slot;
            end;
        end;

        if not p323.SummonPicker.Open then
            AmbienceHandler:PlaySound("ButtonPress", true);
        end;

        p323.SummonPicker:Toggle(p324, v328);
        p323:RefreshDeckState();

        return;
    end;

    if not (p325 or (p323.Selected.Selection == p324 or not p323:OverchargeOffer(p324, v327))) then
        if p323.Selected.Selection then
            p323.Selected = {
                SelectionType = nil,
                Selection = nil
            };
            p323:RefreshTargetHighlights();
        end;

        p323:HideSkillPreview();
        p323:HideTurnHerald(true);
        local v329 = nil;

        for _, v in p323.DeckSlots do
            if v.Name == p324 then
                v329 = v.Slot;
            end;
        end;

        if p323.SummonPicker.Open and p323.SummonPicker.Move ~= p324 then
            p323.SummonPicker:Close(true);
        end;

        if not p323.SummonPicker.Open then
            AmbienceHandler:PlaySound("ButtonPress", true);
        end;

        p323.OverchargeArmed = nil;
        p323.SummonPicker:ToggleOvercharge(p324, v329);
        p323:RefreshDeckState();

        return;
    end;

    if not p325 then
        p323.OverchargeArmed = nil;
    end;

    if p323.SummonPicker.Open then
        p323.SummonPicker:Close();
    end;

    local v330 = p323:DeckCharacter();
    local v331 = p323:PlanningMana(v330);
    local Parse = require(ReplicatedStorage.Data.UpgradeData).Parse;
    local v332;

    if v330 then
        v332 = v330:GetAttribute("Upgrades");
    else
        v332 = v330;
    end;

    if not p323:DeckCost(p324, v327, Parse(v332), v331).Affordable or (p323:GetCooldowns()[p324] or 0) > 0 then
        AmbienceHandler:PlaySound("FailError", true);

        return;
    end;

    if p323.Selected.Selection ~= p324 then
        AmbienceHandler:PlaySound("ButtonPress", true);
    end;

    p323:HideSkillPreview();
    p323:HideTurnHerald(true);

    if p323.Selected.Selection == p324 then
        if v327.Knives and p323.KnifeVolley:Submit() then
            return;
        end;

        if v327.Blessings and p323.BlessVolley:Submit() then
            return;
        end;

        p323:CancelSkillSelection();

        return;
    end;

    if v327.SelfCast or v327.AllTargets then
        p323.Selected = {
            SelectionType = nil,
            Selection = nil
        };
        p323:SubmitSelection({
            User = "Player",
            SelectionType = "Action",
            Selection = p324
        });

        return;
    end;

    if v327.FallenTarget then
        local v333 = p323:FallenAllies();

        if #v333 == 0 then
            AmbienceHandler:PlaySound("FailError", true);

            return;
        end;

        if #v333 == 1 then
            p323.Selected = {
                SelectionType = nil,
                Selection = nil
            };
            p323:SubmitSelection({
                User = "Player",
                SelectionType = "Action",
                Selection = p324,
                Target = v333[1]:GetAttribute("Order")
            });

            return;
        end;

        p323.Selected = {
            SelectionType = "Action",
            Selection = p324
        };
        p323:RefreshDeckState();
        p323:RefreshTargetHighlights();

        return;
    end;

    if not (v327.AllyTarget and (not v327.Blessings and #p323:LivingAllies() <= 1)) then
        p323.Selected = {
            SelectionType = "Action",
            Selection = p324
        };
        p323:RefreshDeckState();
        p323:RefreshTargetHighlights();

        return;
    end;

    p323.Selected = {
        SelectionType = nil,
        Selection = nil
    };
    local v334 = {
        User = "Player",
        SelectionType = "Action",
        Selection = p324
    };

    if v330 then
        v330 = v330:GetAttribute("Order");
    end;

    v334.Target = v330;
    p323:SubmitSelection(v334);
end;

function u19.LivingAllies(p335) -- Line: 1788
    local Players2 = workspace:FindFirstChild("Players");
    local v336 = {};

    for _, v in Players2 and Players2:GetChildren() or {} do
        if v:IsA("Model") and (v:GetAttribute("Order") and (v:GetAttribute("Health") or 0) > 0) then
            table.insert(v336, v);
        end;
    end;

    for i in pairs(p335.PlayerClient.Allies or {}) do
        local v337 = p335:FindAllyFromIndex((tonumber(i)));

        if v337 and ((v337:GetAttribute("Health") or 0) > 0 and not (v337:GetAttribute("Dead") or v337:GetAttribute("SoulSummon"))) then
            table.insert(v336, v337);
        end;
    end;

    return v336;
end;

function u19.FallenAllies(p338) -- Line: 1805
    local v339 = p338:DeckCharacter();
    local Players2 = workspace:FindFirstChild("Players");
    local v340 = {};

    for _, v in Players2 and Players2:GetChildren() or {} do
        if v:IsA("Model") and (v ~= v339 and (v:GetAttribute("Order") and (v:GetAttribute("Health") or 0) <= 0)) then
            table.insert(v340, v);
        end;
    end;

    return v340;
end;

function u19.SelectedTargetsFallen(p341) -- Line: 1817
    -- upvalues: ReplicatedStorage (copy)
    local v342 = p341.Selected and p341.Selected.Selection;

    if v342 then
        v342 = require(ReplicatedStorage.Data.ActionData)[v342];
    end;

    local v343;

    if v342 == nil then
        v343 = false;
    else
        v343 = v342.FallenTarget == true;
    end;

    return v343;
end;

function u19.AllyTargetable(p344, p345) -- Line: 1823
    -- upvalues: LocalPlayer (copy)
    if p344.OathSeal and p344.OathSeal:IsLantern() then
        local v346;

        if p345 == LocalPlayer.Character or ((p345:GetAttribute("Health") or 0) <= 0 or p345:GetAttribute("Order") == nil) then
            v346 = false;
        else
            v346 = p345:IsDescendantOf(workspace:FindFirstChild("Players") or workspace);
        end;

        return v346;
    end;

    if p345:GetAttribute("SoulSummon") then
        return false;
    end;

    local v347 = (p345:GetAttribute("Health") or 0) <= 0;

    if p344:SelectedTargetsFallen() then
        return v347;
    end;

    return not v347;
end;

function u19.IsFriendlyModel(p348, p349) -- Line: 1837
    -- upvalues: LocalPlayer (copy)
    if not p349 then
        return false;
    end;

    local v350 = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("DuelSide");
    local Attribute = p349:GetAttribute("DuelSide");

    if v350 and Attribute then
        return v350 == Attribute;
    end;

    if p349:GetAttribute("Player") or p349:GetAttribute("Ally") then
        return true;
    end;

    local Players2 = workspace:FindFirstChild("Players");
    local v351;

    if Players2 == nil then
        v351 = false;
    else
        v351 = p349:IsDescendantOf(Players2);
    end;

    return v351;
end;

function u19.IsDuelRival(p352, p353) -- Line: 1849
    -- upvalues: LocalPlayer (copy)
    local v354 = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("DuelSide");

    if p353 then
        p353 = p353:GetAttribute("DuelSide");
    end;

    local v355;

    if v354 == nil or p353 == nil then
        v355 = false;
    else
        v355 = v354 ~= p353;
    end;

    return v355;
end;

function u19.TargetRival(p356, p357) -- Line: 1855
    -- upvalues: AmbienceHandler (copy)
    if not (p356:IsDuelRival(p357) and (p356:CanPick() and (p356.Selected.Selection and not p356:SelectedTargetsAllies()))) then
        return false;
    end;

    local Attribute = p357:GetAttribute("Order");

    if type(Attribute) ~= "number" then
        return false;
    end;

    AmbienceHandler:PlaySound("ButtonPress", true);

    return p356:SubmitSelection({
        User = "Player",
        SelectionType = p356.Selected.SelectionType,
        Selection = p356.Selected.Selection,
        Target = Attribute
    });
end;

function u19.FindAllyFromIndex(p358, p359) -- Line: 1868
    if type(p359) ~= "number" then
        return nil;
    end;

    local v360 = p358.AllyModels and p358.AllyModels[p359];

    if v360 and (v360.Parent and v360:GetAttribute("Order") == p359) then
        return v360;
    end;

    local Allies = workspace:FindFirstChild("Allies");
    local v361 = nil;

    for _, v in Allies and Allies:GetChildren() or {} do
        if v:GetAttribute("Order") == p359 then
            v361 = v;
            break;
        end;
    end;

    if not v361 then
        local Map = workspace:FindFirstChild("Map");

        for _, v in Map and Map:GetChildren() or {} do
            for _, child in v:GetChildren() do
                if child:IsA("Model") and (child:GetAttribute("Ally") and child:GetAttribute("Order") == p359) then
                    v361 = child;
                    break;
                end;
            end;

            if v361 then
                break;
            end;
        end;
    end;

    p358.AllyModels = p358.AllyModels or {};
    p358.AllyModels[p359] = v361;

    return v361;
end;

function u19.DeckCharacter(p362) -- Line: 1899
    -- upvalues: LocalPlayer (copy)
    local GameFolder = game.ReplicatedStorage.GameFolder;
    local Attribute = GameFolder:GetAttribute("TurnUnit");

    if Attribute and GameFolder:GetAttribute("TurnPlayer") == LocalPlayer.Name then
        local Players2 = workspace:FindFirstChild("Players");

        for _, v in Players2 and Players2:GetChildren() or {} do
            if v:GetAttribute("PlayedBy") == LocalPlayer.Name and v:GetAttribute("Order") == Attribute then
                return v, true;
            end;
        end;

        local v363 = p362:FindAllyFromIndex(Attribute);

        if v363 then
            return v363, true;
        end;

        for _, v in p362:MercCharacters() do
            if v:GetAttribute("Order") == Attribute and v:GetAttribute("Owner") == LocalPlayer.Name then
                return v, true;
            end;
        end;
    end;

    local v364 = p362:PlayedHero();

    if v364 then
        return v364, true;
    end;

    return LocalPlayer.Character, false;
end;

function u19.PlayedHero(p365) -- Line: 1926
    -- upvalues: LocalPlayer (copy)
    local Players2 = workspace:FindFirstChild("Players");

    for _, v in Players2 and Players2:GetChildren() or {} do
        if v ~= LocalPlayer.Character and (v:GetAttribute("PlayedBy") == LocalPlayer.Name and (v:GetAttribute("Health") or 0) > 0) then
            return v;
        end;
    end;

    return nil;
end;

function u19.WatchSouls(u366) -- Line: 1936
    u366.SoulWatch = u366.SoulWatch or {};
    local Players2 = workspace:FindFirstChild("Players");

    if not Players2 then
        return;
    end;

    local function follow() -- Line: 1940
        -- upvalues: u366 (copy)
        for _, v in u366.PlayedWatch or {} do
            v:Disconnect();
        end;

        u366.PlayedWatch = {};
        local v367 = u366:PlayedHero();

        if not v367 then
            return;
        end;

        for _, v in { "Health", "MaxHealth", "Mana", "MaxMana", "NextMana", "Cooldowns", "Effects", "GuardWait", "Rage", "Hushed", "Drowning", "Chained", "SoulForce", "SolvedSkills" } do
            local PlayedWatch = u366.PlayedWatch;
            local AttributeChangedSignal = v367:GetAttributeChangedSignal(v);
            table.insert(PlayedWatch, AttributeChangedSignal:Connect(function() -- Line: 1948
                -- upvalues: u366 (ref)
                u366:RefreshVitals();
            end));
        end;
    end;

    local function refresh() -- Line: 1953
        -- upvalues: u366 (copy), follow (copy)
        u366.Selected = {
            SelectionType = nil,
            Selection = nil
        };
        u366.Queued = nil;
        follow();
        u366:RefreshDeckSkills();
        u366:RefreshDeckState();
        u366:RefreshVitals();
    end;

    local function watch(u368) -- Line: 1961
        -- upvalues: u366 (copy), refresh (copy)
        if u366.SoulWatch[u368] then
            return;
        end;

        u366.SoulWatch[u368] = u368:GetAttributeChangedSignal("PlayedBy"):Connect(refresh);
        u368.Destroying:Once(function() -- Line: 1964
            -- upvalues: u366 (ref), u368 (copy)
            local v369 = u366.SoulWatch[u368];

            if v369 then
                v369:Disconnect();
            end;

            u366.SoulWatch[u368] = nil;
        end);
    end;

    for _, child in Players2:GetChildren() do
        watch(child);
    end;

    u366.Connects.SoulHeroAdded = Players2.ChildAdded:Connect(watch);
end;

function u19.DeckActions(p370) -- Line: 1978
    local u371, v372 = p370:DeckCharacter();

    if not v372 then
        return p370.PlayerClient.Actions or {}, false;
    end;

    local success, result = pcall(function() -- Line: 1981
        -- upvalues: u371 (copy)
        return game:GetService("HttpService"):JSONDecode(u371:GetAttribute("Actions") or "[]");
    end);

    return not (success and (type(result) == "table" and result)) and {} or result, true;
end;

function u19.SelectedTargetsAllies(p373) -- Line: 1989
    -- upvalues: ReplicatedStorage (copy)
    if p373.OathSeal and p373.OathSeal:IsLantern() then
        return true;
    end;

    if p373.Selected and p373.Selected.SelectionType == "Item" then
        local v374 = p373.Selected.ItemAction and require(ReplicatedStorage.Data.ActionData)[p373.Selected.ItemAction];
        local v375;

        if v374 == nil then
            v375 = false;
        else
            v375 = v374.AllyTarget == true;
        end;

        return v375;
    end;

    local v376 = p373.Selected and p373.Selected.Selection;

    if v376 then
        v376 = require(ReplicatedStorage.Data.ActionData)[v376];
    end;

    local v377;

    if v376 == nil then
        v377 = false;
    else
        v377 = v376.AllyTarget == true;
    end;

    return v377;
end;

function u19.TargetAlly(p378, p379) -- Line: 2002
    -- upvalues: AmbienceHandler (copy), ReplicatedStorage (copy), LocalPlayer (copy)
    if not (p378:CanPick() and (p378.Selected.Selection and p378:SelectedTargetsAllies())) then
        return false;
    end;

    if type(p379) ~= "number" then
        return false;
    end;

    if p378:SelectedTargetsFallen() then
        local v380 = false;

        for _, v in p378:FallenAllies() do
            if v:GetAttribute("Order") == p379 then
                v380 = true;
            end;
        end;

        if not v380 then
            AmbienceHandler:PlaySound("FailError", true);

            return true;
        end;
    end;

    local v381;

    if p378.Selected.SelectionType == "Action" then
        v381 = require(ReplicatedStorage.Data.ActionData)[p378.Selected.Selection];
    else
        v381 = false;
    end;

    if not (v381 and (v381.AllyTargets == 2 and #p378:LivingAllies() > 1)) then
        AmbienceHandler:PlaySound("ButtonPress", true);

        if p378.BlessVolley:Active() then
            return p378.BlessVolley:Add(p379);
        end;

        return p378:SubmitSelection({
            User = "Player",
            SelectionType = p378.Selected.SelectionType,
            Selection = p378.Selected.Selection,
            Target = p379
        });
    end;

    local First = p378.Selected.First;

    if v381.PairOnly and First == p379 then
        AmbienceHandler:PlaySound("FailError", true);

        return true;
    end;

    AmbienceHandler:PlaySound("ButtonPress", true);

    if First then
        local v382 = {
            User = "Player",
            SelectionType = p378.Selected.SelectionType,
            Selection = p378.Selected.Selection,
            Target = First
        };

        if p379 == First or not p379 then
            p379 = nil;
        end;

        v382.Target2 = p379;

        return p378:SubmitSelection(v382);
    end;

    p378.Selected.First = p379;

    for _, v in p378:LivingAllies() do
        if v:GetAttribute("Order") == p379 then
            local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.FXHandler);

            if success and (result and result.ActionCallout) then
                result:ActionCallout(v, (v381.PairOnly and "Shrouded" or "Sworn") .. " 1 of 2", false);
            end;
        end;
    end;

    p378:RefreshTargetHighlights();

    return true;
end;

function u19.PlayTargetHover(p383, p384) -- Line: 2058
    -- upvalues: AmbienceHandler (copy)
    if not (p384 and (p383:CanPick() and p383.Selected.Selection)) then
        return;
    end;

    if p383:IsFriendlyModel(p384) == p383:SelectedTargetsAllies() then
        AmbienceHandler:PlaySound("PreviewItem", true);
    end;
end;

function u19.PlayFail(p385) -- Line: 2066
    -- upvalues: AmbienceHandler (copy)
    AmbienceHandler:PlaySound("FailError", true);
end;

function u19.Deny(p386, p387) -- Line: 2070
    -- upvalues: LocalPlayer (copy)
    p386:PlayFail();
    local v388 = p386:DeckCharacter();

    if not (v388 and p387) then
        return;
    end;

    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.FXHandler);

    if success and (result and result.ActionCallout) then
        result:ActionCallout(v388, p387, true);
    end;
end;

function u19.RiddlePlate(p389, p390) -- Line: 2080
    if p389.RiddlePlateUI then
        p389.RiddlePlateUI:Apply(p390);
    end;
end;

function u19.BeginItemTarget(p391, p392, p393, p394) -- Line: 2086
    -- upvalues: AmbienceHandler (copy)
    if not (p392 and p391:CanPick()) then
        p391:PlayFail();

        return false;
    end;

    AmbienceHandler:PlaySound("ButtonPress", true);
    p391:HideSkillPreview();
    p391.Selected = {
        SelectionType = "Item",
        Selection = p392,
        ItemAction = p393,
        ItemName = p394
    };
    p391:RefreshDeckState();
    p391:RefreshTargetHighlights();

    return true;
end;

function u19.CancelSkillSelection(p395) -- Line: 2099
    -- upvalues: AmbienceHandler (copy)
    p395.OverchargeArmed = nil;

    if p395.SummonPicker.Open then
        AmbienceHandler:PlaySound("CloseWindow", true);
        p395.SummonPicker:Close();
        p395:RefreshDeckState();

        return;
    end;

    if not p395.Selected.Selection then
        if p395.Queued and not p395:IsMyTurn() then
            p395:ClearQueue();
        end;

        return;
    end;

    AmbienceHandler:PlaySound("CloseWindow", true);
    p395.Selected = {
        SelectionType = nil,
        Selection = nil
    };
    p395:RefreshDeckState();
    p395:RefreshTargetHighlights();
end;

function u19.SplitFoePicks(p396) -- Line: 2119
    -- upvalues: LocalPlayer (copy)
    local v397 = 0;

    for _, v in workspace:FindFirstChild("Allies") and workspace.Allies:GetChildren() or {} do
        if v:GetAttribute("SoulSummon") and (v:GetAttribute("Owner") == LocalPlayer.Name and (not v:GetAttribute("Dead") and (v:GetAttribute("Health") or 1) > 0)) then
            v397 = v397 + 1;
        end;
    end;

    local v398 = 0;

    for _, child in workspace.Enemies:GetChildren() do
        if child:GetAttribute("Order") and not (child:GetAttribute("Dead") or ((child:GetAttribute("Health") or 1) <= 0 or child:GetAttribute("Burrowed"))) then
            v398 = v398 + 1;
        end;
    end;

    local v399;

    if v397 >= 2 then
        v399 = v398 >= 2;
    else
        v399 = false;
    end;

    return v399;
end;

function u19.TargetFoe(p400, p401) -- Line: 2135
    -- upvalues: AmbienceHandler (copy)
    if not (p400:CanPick() and (p400.Selected.Selection and not p400:SelectedTargetsAllies())) then
        return false;
    end;

    local v402 = p400:FindEnemyFromIndex(p401);

    if v402 and v402:GetAttribute("Burrowed") then
        AmbienceHandler:PlaySound("FailError", true);

        return true;
    end;

    AmbienceHandler:PlaySound("ButtonPress", true);

    if p400.KnifeVolley:Active() then
        return p400.KnifeVolley:Add(p401);
    end;

    return p400:SubmitSelection({
        User = "Player",
        SelectionType = p400.Selected.SelectionType,
        Selection = p400.Selected.Selection,
        Target = p401
    });
end;

function u19.RacialActions(p403) -- Line: 2154
    -- upvalues: ReplicatedStorage (copy)
    if p403.RacialMap then
        return p403.RacialMap;
    end;

    local RaceData = require(ReplicatedStorage.Data.RaceData);
    local u404 = {};

    for i, v in pairs(RaceData.Races or {}) do
        if type(v) == "table" then
            local u405 = 0;

            local function add(p406) -- Line: 2161
                -- upvalues: u405 (ref), u404 (copy), i (copy)
                u405 = u405 + 1;
                u404[p406] = u404[p406] or {
                    Race = i,
                    Order = u405
                };
            end;

            local v407 = i;

            for _, v2 in v.Actions or {} do
                u405 = u405 + 1;
                u404[v2] = u404[v2] or {
                    Race = v407,
                    Order = u405
                };
            end;

            for _, v2 in v.Variants or {} do
                for _, v3 in v2.Actions or {} do
                    u405 = u405 + 1;
                    u404[v3] = u404[v3] or {
                        Race = v407,
                        Order = u405
                    };
                end;
            end;
        end;
    end;

    p403.RacialMap = u404;

    return u404;
end;

function u19.RefreshDeckSkills(u408) -- Line: 2179
    -- upvalues: ReplicatedStorage (copy), LocalPlayer (copy), ClassData (copy), AmbienceHandler (copy), Storage (copy), BestiaryData (copy), RunService (copy)
    local Deck = u408.MainUI.UI.Game:FindFirstChild("Deck");

    if not Deck then
        return;
    end;

    local Skills = Deck.SkillsCard.Skills;
    local ActionData = require(ReplicatedStorage.Data.ActionData);
    local v409, v410 = u408:DeckActions();
    local v411 = {};

    for _, v in pairs(v409) do
        if ActionData[v] and not ActionData[v].PickedBy then
            table.insert(v411, v);
        end;
    end;

    table.sort(v411, function(p412, p413) -- Line: 2192
        -- upvalues: ActionData (copy)
        local math_abs_ret = math.abs(ActionData[p412].ManaCost or 0);
        local math_abs_ret2 = math.abs(ActionData[p413].ManaCost or 0);

        if math_abs_ret == math_abs_ret2 then
            return p412 < p413;
        end;

        return math_abs_ret < math_abs_ret2;
    end);
    local v414 = {};
    local v415;

    if v410 then
        v415 = v411;
    else
        local u416 = u408:RacialActions();
        v415 = {};

        for _, v in v411 do
            if u416[v] then
                table.insert(v414, v);
            else
                table.insert(v415, v);
            end;
        end;

        if #v414 >= 2 then
            table.sort(v414, function(p417, p418) -- Line: 2211
                -- upvalues: u416 (copy)
                return u416[p417].Order < u416[p418].Order;
            end);
        else
            v415 = v411;
            v414 = {};
        end;
    end;

    local v419 = #v414 > 0 and 1 or 0;
    local v420 = {};

    if #v415 + v419 > 9 then
        local v421 = 8 - v419;

        for i = v421 + 1, #v415 do
            table.insert(v420, v415[i]);
            local _ = i;
        end;

        for i = #v415, v421 + 1, -1 do
            table.remove(v415, i);
            local _ = i;
        end;
    end;

    local v422 = #v420 > 0 and 1 or 0;
    local v423 = {};
    local v424 = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Class");
    local v425 = nil;

    for i, v in pairs(ClassData) do
        if type(i) == "string" and (type(v424) == "string" and string.lower(i) == string.lower(v424)) then
            v425 = v;
        end;
    end;

    if not (v410 or (type(v425) ~= "table" or type(v425.Actions) ~= "table")) then
        local v426 = {};

        for _, v in v415 do
            v426[v] = true;
        end;

        for i, v in pairs(v425.Actions) do
            if type(v) == "table" and not (v.Hidden or (v426[i] or (not ActionData[i] or ActionData[i].PickedBy))) then
                table.insert(v423, {
                    Name = i,
                    Level = v.LevelRequired or 0,
                    Order = v.Order or 99
                });
            end;
        end;

        table.sort(v423, function(p427, p428) -- Line: 2249
            if p427.Level == p428.Level then
                return p427.Order < p428.Order;
            end;

            return p427.Level < p428.Level;
        end);
    end;

    while math.max(9 - #v415 - v419 - v422, 0) < #v423 do
        table.remove(v423);
    end;

    local v429 = {};

    for _, v in v423 do
        table.insert(v429, v.Name .. ":" .. v.Level);
    end;

    local v430 = (v410 and "unit:" or "") .. table.concat(v415, ",") .. "|" .. table.concat(v429, ",") .. "|race:" .. table.concat(v414, ",") .. "|more:" .. table.concat(v420, ",");
    local v431 = u408.DeckSlots and u408.DeckSlots[1];

    if v430 == u408.DeckSignature and (#v415 == 0 or v431 and v431.Slot.Parent == Skills) then
        u408:RefreshDeckState();

        return;
    end;

    u408.DeckSignature = v430;
    u408.SummonPicker:Close(true);
    local u432 = u408.DeckHover and u408.DeckHover.Name;

    for _, child in Skills:GetChildren() do
        if child:IsA("GuiButton") then
            child:Destroy();
        end;
    end;

    u408.DeckHover = nil;

    local function bindPreview(u433, u434) -- Line: 2281
        -- upvalues: u408 (copy), AmbienceHandler (ref)
        u433.MouseEnter:Connect(function() -- Line: 2282
            -- upvalues: u408 (ref), u433 (copy), u434 (copy), AmbienceHandler (ref)
            u408.DeckHover = {
                Slot = u433,
                Name = u434
            };
            AmbienceHandler:PlaySound("PreviewItem", true);
            u408:ShowSkillPreview("Action", u434, u433, "Above");
            u408:RefreshTargetHighlights();
        end);
        u433.MouseLeave:Connect(function() -- Line: 2288
            -- upvalues: u408 (ref), u433 (copy)
            if u408.DeckHover and u408.DeckHover.Slot == u433 then
                u408.DeckHover = nil;
            end;

            u408:LeaveSkillPreview(u433);
            u408:RefreshTargetHighlights();
        end);
        local u435 = 0;
        u433.InputBegan:Connect(function(p436) -- Line: 2296
            -- upvalues: u435 (ref), u433 (copy), u408 (ref), u434 (copy), AmbienceHandler (ref)
            if p436.UserInputType ~= Enum.UserInputType.Touch then
                return;
            end;

            u435 = u435 + 1;
            local u437 = u435;
            u433:SetAttribute("HeldPreview", nil);
            task.delay(0.3, function() -- Line: 2301
                -- upvalues: u437 (copy), u435 (ref), u433 (ref), u408 (ref), u434 (ref), AmbienceHandler (ref)
                if u437 ~= u435 or not u433.Parent then
                    return;
                end;

                u433:SetAttribute("HeldPreview", true);
                u408.DeckHover = {
                    Slot = u433,
                    Name = u434
                };
                AmbienceHandler:PlaySound("PreviewItem", true);
                u408:ShowSkillPreview("Action", u434, u433, "Above");
            end);
        end);
        u433.InputEnded:Connect(function(p438) -- Line: 2309
            -- upvalues: u435 (ref), u433 (copy), u408 (ref)
            if p438.UserInputType ~= Enum.UserInputType.Touch then
                return;
            end;

            u435 = u435 + 1;

            if not u433:GetAttribute("HeldPreview") then
                return;
            end;

            task.delay(0.12, function() -- Line: 2313
                -- upvalues: u433 (ref), u408 (ref)
                u433:SetAttribute("HeldPreview", nil);

                if u408.DeckHover and u408.DeckHover.Slot == u433 then
                    u408.DeckHover = nil;
                end;

                u408:HideSkillPreview();
            end);
        end);
    end;

    u408.DeckSlots = {};

    for i, v in v415 do
        local v439 = ActionData[v];
        local u440 = Storage.UI.SkillSlotTemplate:Clone();
        local v441 = v439.Image and (tostring(v439.Image) or "") or "";
        local v442 = v441 == "" and (BestiaryData.Icons[v] or "") or v441;

        if v442 ~= "" and not v442:find("rbxasset") then
            v442 = "rbxassetid://" .. v442;
        end;

        u440.Name = v;
        u440.LayoutOrder = i;
        u440.Border.Image = u408:MoveFrameFor(v);
        u440.Key.Text = i <= 9 and (tostring(i) or "") or "";
        u440.KeyWell.Visible = u440.Key.Text ~= "";
        u440.NameLabel.Text = v439.Name or v;
        u440.Icon.Image = v442;
        u440.Icon.Visible = v442 ~= "";
        u440.Mono.Visible = v442 == "";

        if v442 ~= "" then
            u440.Dim.BackgroundTransparency = 0.68;
        end;

        u440.Mono.Text = u408:GetSkillMonogram(v439.Name or v);
        u440.Parent = Skills;
        u408.DeckSlots[i] = {
            Slot = u440,
            Name = v
        };
        u408.DeckFx:Attach(u440, {
            Scale = 1.06,
            Press = 0.94,
            Frames = { u440.Border }
        });
        u440.Activated:Connect(function() -- Line: 2351
            -- upvalues: u440 (copy), u408 (copy), v (copy)
            if u440:GetAttribute("HeldPreview") then
                return;
            end;

            u408:SelectDeckSkill(v);
        end);
        bindPreview(u440, v);
    end;

    if #v414 > 0 then
        local v443 = #v415 + 1;
        local Race = u408:RacialActions()[v414[1]].Race;
        local v444 = require(ReplicatedStorage.Data.RaceData).Races[Race];
        local v445 = ActionData[v414[1]];
        local v446 = Storage.UI.SkillSlotTemplate:Clone();
        local v447 = v445.Image and tostring(v445.Image) or "";

        if v447 ~= "" and not v447:find("rbxasset") then
            v447 = "rbxassetid://" .. v447;
        end;

        if type(v444) == "table" then
            Race = v444.Name or Race;
        end;

        v446.Name = "RaceTab";
        v446.LayoutOrder = v443;
        v446.Key.Text = v443 <= 9 and (tostring(v443) or "") or "";
        v446.KeyWell.Visible = v446.Key.Text ~= "";
        v446.NameLabel.Text = Race;
        v446.Icon.Image = v447;
        v446.Icon.Visible = v447 ~= "";
        v446.Mono.Visible = v447 == "";

        if v447 ~= "" then
            v446.Dim.BackgroundTransparency = 0.68;
        end;

        v446.Mono.Text = u408:GetSkillMonogram(Race);
        v446.Cost.Text = "";
        v446.Parent = Skills;
        u408.DeckSlots[v443] = {
            Name = "RaceTab",
            Tab = true,
            Mode = "Race",
            Slot = v446,
            Picks = v414
        };
        u408.DeckFx:Attach(v446, {
            Scale = 1.06,
            Press = 0.94,
            Frames = { v446.Border }
        });
        v446.Activated:Connect(function() -- Line: 2386
            -- upvalues: u408 (copy)
            u408:SelectDeckSkill("RaceTab");
        end);
        v446.MouseEnter:Connect(function() -- Line: 2389
            -- upvalues: AmbienceHandler (ref)
            AmbienceHandler:PlaySound("PreviewItem", true);
        end);
    end;

    if #v420 > 0 then
        local v448 = #v415 + v419 + 1;
        local v449 = Storage.UI.SkillSlotTemplate:Clone();
        v449.Name = "MoreTab";
        v449.LayoutOrder = v448;
        v449.Key.Text = v448 <= 9 and (tostring(v448) or "") or "";
        v449.KeyWell.Visible = v449.Key.Text ~= "";
        v449.NameLabel.Text = "More";
        v449.Icon.Visible = false;
        v449.Mono.Visible = true;
        v449.Mono.Text = "+" .. #v420;
        v449.Cost.Text = "";
        v449.Parent = Skills;
        u408.DeckSlots[v448] = {
            Name = "MoreTab",
            Tab = true,
            Mode = "More",
            Slot = v449,
            Picks = v420
        };
        u408.DeckFx:Attach(v449, {
            Scale = 1.06,
            Press = 0.94,
            Frames = { v449.Border }
        });
        v449.Activated:Connect(function() -- Line: 2409
            -- upvalues: u408 (copy)
            u408:SelectDeckSkill("MoreTab");
        end);
        v449.MouseEnter:Connect(function() -- Line: 2412
            -- upvalues: AmbienceHandler (ref)
            AmbienceHandler:PlaySound("PreviewItem", true);
        end);
    end;

    for i, v in v423 do
        local v450 = ActionData[v.Name];
        local v451 = Storage.UI.SkillSlotTemplate:Clone();
        local v452 = v450.Image and (tostring(v450.Image) or "") or "";

        if v452 ~= "" and not v452:find("rbxasset") then
            v452 = "rbxassetid://" .. v452;
        end;

        v451.Name = "Locked" .. v.Name;
        v451.Border.Image = u408:MoveFrameFor(v.Name);
        v451.LayoutOrder = #v415 + i + v419 + v422;
        v451.AutoButtonColor = false;
        v451.Key.Text = "";
        v451.KeyWell.Visible = false;
        v451.NameLabel.Text = v450.Name or v.Name;
        v451.NameLabel.TextColor3 = Color3.fromRGB(122, 116, 104);
        v451.Icon.Image = v452;
        v451.Icon.Visible = v452 ~= "";
        v451.Icon.ImageColor3 = Color3.fromRGB(72, 68, 62);
        v451.Mono.Visible = v452 == "";
        v451.Mono.Text = u408:GetSkillMonogram(v450.Name or v.Name);
        v451.Mono.TextColor3 = Color3.fromRGB(72, 68, 62);
        v451.Cost.Visible = false;
        v451.Dim.Visible = true;
        v451.Lock.Visible = true;
        v451.Req.Visible = true;
        v451.Req.Text = `Lv {v.Level}`;
        v451.LockTag.Visible = true;
        v451.Border.ImageTransparency = 0.3;
        v451.Border.ImageColor3 = Color3.fromRGB(118, 112, 100);
        v451.Parent = Skills;
        bindPreview(v451, v.Name);
    end;

    local v453 = math.max(#v415 + #v423 + v419 + v422, 1) * 83 + 435;
    local math_max_ret = math.max(951, v453);
    Skills.Size = UDim2.new(1, -16, 0, 110);
    Deck.SkillsCard.Size = UDim2.fromOffset(math_max_ret - 406, 128);
    Deck.Size = UDim2.fromOffset(math_max_ret, 201);
    local Vitals = Deck:FindFirstChild("Vitals");

    if Vitals then
        Vitals.Size = UDim2.fromOffset(math_max_ret - 96, 133);
        u408:StartVitalFlow(Vitals);
    end;

    local Rect_new_ret = Rect.new(-18, -40, math_max_ret + 18, 219);

    if Deck:GetAttribute("FitRect") ~= Rect_new_ret then
        Deck:SetAttribute("FitRect", Rect_new_ret);
        u408:ScaleCombatHud();
    end;

    u408:RefreshDeckState();

    if u432 then
        task.spawn(function() -- Line: 2469
            -- upvalues: RunService (ref), Skills (copy), u432 (copy), u408 (copy)
            RunService.Heartbeat:Wait();
            RunService.Heartbeat:Wait();

            for _, child in Skills:GetChildren() do
                if child:IsA("GuiButton") and (child.Name == u432 or child.Name == "Locked" .. u432) and u408:PointerOver(child) then
                    u408.DeckHover = {
                        Slot = child,
                        Name = u432
                    };
                    u408:ShowSkillPreview("Action", u432, child, "Above");

                    return;
                end;
            end;
        end);
    end;
end;

function u19.DeckCost(p454, p455, p456, p457, p458) -- Line: 2483
    -- upvalues: ReplicatedStorage (copy), LocalPlayer (copy)
    local UpgradeData = require(ReplicatedStorage.Data.UpgradeData);
    local v459, v460 = p454:DeckCharacter();

    if p456 and p456.Knives then
        local v461 = v459 and (v459:GetAttribute("FanCharges") or 0) or 0;
        local v462 = v459 and v459:GetAttribute("FanChargesMax") or 5;
        local v463 = p456.Values and p456.Values.KnifeMana or 0;
        local v464;

        if v461 > 0 then
            v464 = v463 <= p458;
        else
            v464 = false;
        end;

        return {
            Text = tostring(v463),
            Colour = v463 <= p458 and Color3.fromRGB(140, 195, 255) or Color3.fromRGB(255, 122, 112),
            Affordable = v464,
            Charges = v461,
            ChargeCap = v462,
            ChargeColour = Color3.fromRGB(232, 214, 196)
        };
    end;

    if p456 and p456.Blessings then
        local v465 = v459 and (v459:GetAttribute("BlessCharges") or 0) or 0;
        local v466 = v459 and v459:GetAttribute("BlessChargesMax") or 3;
        local v467 = p456.Values and p456.Values.BlessMana or 0;
        local v468;

        if v465 > 0 then
            v468 = v467 <= p458;
        else
            v468 = false;
        end;

        return {
            Text = `{v465}/{v466}`,
            Colour = v468 and Color3.fromRGB(255, 226, 150) or Color3.fromRGB(150, 92, 86),
            Affordable = v468
        };
    end;

    local v469 = p456 and (UpgradeData.GetManaCost(p455, p456.ManaCost or 0, p457) or 0) or 0;
    local v470;

    if v459 then
        v470 = v459:GetAttribute("BoonCost" .. p455);
    else
        v470 = v459;
    end;

    if type(v470) ~= "number" then
        v470 = v469;
    end;

    local v471 = v470 <= p458;
    local v472 = v460 and 0 or (LocalPlayer:GetAttribute("BloodCover") or 0);
    local v473 = v470 - p458;
    local v474 = not v471;

    if v474 then
        if v472 > 0 and v473 <= v472 then
            v474 = (v459 and (v459:GetAttribute("Health") or 0) or 0) - v473 / (LocalPlayer:GetAttribute("BloodRate") or 2) >= 1;
        else
            v474 = false;
        end;
    end;

    if v474 and not UpgradeData.GetRageCost(p455, p456, p457) then
        return {
            Affordable = true,
            Text = tostring(v470),
            Colour = Color3.fromRGB(232, 120, 128)
        };
    end;

    local v475 = not v460 and LocalPlayer:GetAttribute("EmberPrice");
    local v476 = not v471;

    if v476 then
        if type(v475) == "number" and v473 <= (LocalPlayer:GetAttribute("EmberCap") or (1 / 0)) then
            v476 = LocalPlayer:GetAttribute("EmberFree") == true and true or (v459 and (v459:GetAttribute("Health") or 0) or 0) - v473 * v475 >= 1;
        else
            v476 = false;
        end;
    end;

    if v476 and not UpgradeData.GetRageCost(p455, p456, p457) then
        return {
            Affordable = true,
            Text = tostring(v470),
            Colour = Color3.fromRGB(255, 146, 72)
        };
    end;

    local RageCost, v477, v478 = UpgradeData.GetRageCost(p455, p456, p457);

    if RageCost then
        local v479 = v459 and v459:GetAttribute("Rage") or 0;

        if v471 then
            v471 = RageCost <= v479 and true or v478;
        end;

        return {
            Text = v477 and `{RageCost}+ RAGE` or `{RageCost} RAGE`,
            Colour = v471 and Color3.fromRGB(255, 104, 82) or Color3.fromRGB(128, 84, 78),
            Affordable = v471
        };
    end;

    if not (p456 and (p456.HealthCost and v470 == 0)) then
        return {
            Text = v470 < 0 and "+" .. -v470 or (v470 == 0 and "FREE" or tostring(v470)),
            Colour = not v471 and Color3.fromRGB(255, 122, 112) or (v470 < 0 and Color3.fromRGB(126, 217, 87) or Color3.fromRGB(140, 195, 255)),
            Affordable = v471
        };
    end;

    local HealthCost = p456.HealthCost;

    if v459 then
        if v459:GetAttribute("Heirloom") == "BearsarkWarHorn" then
            v459 = require(ReplicatedStorage.Data.WildsData).Get("BearsarkWarHorn");
        else
            v459 = false;
        end;
    end;

    if v459 then
        HealthCost = HealthCost * (v459.Values.Cost or 2);
    end;

    return {
        Affordable = true,
        Text = `{math.round(HealthCost * 100)}% HP`,
        Colour = Color3.fromRGB(232, 120, 128)
    };
end;

function u19.PaintChargePips(p480, p481, p482) -- Line: 2542
    local ChargeCount = p481:FindFirstChild("ChargeCount");
    local ChargeCap = p482.ChargeCap;

    if not ChargeCap then
        if ChargeCount then
            ChargeCount.Visible = false;
        end;

        return;
    end;

    if not ChargeCount then
        ChargeCount = p481.Cost:Clone();
        ChargeCount.Name = "ChargeCount";
        ChargeCount.AnchorPoint = Vector2.new(0.5, 0.5);
        ChargeCount.Position = UDim2.new(0.28, 0, 1, -1);
        ChargeCount.Size = UDim2.fromOffset(30, 13);
        ChargeCount.TextXAlignment = Enum.TextXAlignment.Center;
        ChargeCount.ZIndex = 29;
        ChargeCount.Parent = p481;
    end;

    local v483 = p482.Charges or 0;
    ChargeCount.Visible = true;
    ChargeCount.Text = `{v483}/{ChargeCap}`;
    ChargeCount.TextColor3 = v483 > 0 and (p482.ChargeColour or Color3.fromRGB(232, 214, 196)) or Color3.fromRGB(150, 92, 86);
end;

local u484 = nil;

function u19.MoveFrameFor(p485, p486) -- Line: 2571
    -- upvalues: u484 (ref), ClassData (copy)
    if not u484 then
        u484 = {};

        for _, v in ClassData do
            if type(v) == "table" and type(v.Actions) == "table" then
                local v487 = -1;
                local v488 = nil;

                for i, v2 in v.Actions do
                    local v489 = type(v2) == "table" and (tonumber(v2.LevelRequired) or 0) or 0;

                    if v487 < v489 then
                        v488 = i;
                        v487 = v489;
                    end;
                end;

                if v488 and v487 > 0 then
                    u484[v488] = true;
                end;
            end;
        end;
    end;

    return u484[p486] and "rbxassetid://81755640826431" or "rbxassetid://79910523714733";
end;

function u19.PaintDeckTags(p490, p491) -- Line: 2592
    local CostTag = p491:FindFirstChild("CostTag");

    if not CostTag then
        return;
    end;

    local ChargeCount = p491:FindFirstChild("ChargeCount");
    local v492;

    if ChargeCount == nil then
        v492 = false;
    else
        v492 = ChargeCount.Visible;
    end;

    local Text = p491.Cost.Text;
    local v493 = p491.Cost.Visible and Text ~= "";
    local v494 = v492 and 0.72 or 0.5;
    local X = p491.Cost.TextBounds.X;

    if X <= 0 then
        X = #Text * 7;
    end;

    p491.Cost.Position = UDim2.new(v494, 0, 1, -1);
    CostTag.Position = UDim2.new(v494, 0, 1, -1);
    CostTag.Size = UDim2.fromOffset(math.max(X + 12, v492 and 30 or 34), 15);
    CostTag.Visible = v493;
    local ChargeTag = p491:FindFirstChild("ChargeTag");

    if ChargeTag then
        ChargeTag.Size = UDim2.fromOffset(30, 15);
        ChargeTag.Visible = v492;
    end;
end;

local Color3_fromRGB_ret3 = Color3.fromRGB(150, 168, 196);
local Color3_fromRGB_ret4 = Color3.fromRGB(140, 195, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(190, 226, 255);

function u19.StartVitalFlow(p495, u496) -- Line: 2619
    -- upvalues: RunService (copy)
    if u496:GetAttribute("FlowOn") then
        return;
    end;

    u496:SetAttribute("FlowOn", true);
    local u497 = {};

    for _, v in { "Health", "Mana" } do
        local v498 = u496:FindFirstChild(v);

        if v498 then
            v498 = v498.Back:FindFirstChild("Fill");
        end;

        local v499;

        if v498 then
            v499 = v498:FindFirstChild("Flow");
        else
            v499 = v498;
        end;

        if v499 then
            local v500 = {
                Fill = v498,
                Layers = v499:GetChildren()
            };
            table.insert(u497, v500);
        end;
    end;

    local u501 = nil;
    u501 = RunService.Heartbeat:Connect(function() -- Line: 2632
        -- upvalues: u496 (copy), u501 (ref), u497 (copy)
        if not u496.Parent then
            u501:Disconnect();

            return;
        end;

        local os_clock_ret = os.clock();

        for _, v in u497 do
            local v502 = v.Fill:FindFirstChildOfClass("UIGradient");
            local v503;

            if v502 and v.Colour ~= v502.Color then
                v.Colour = v502.Color;
                local Keypoints = v502.Color.Keypoints;
                local Value = Keypoints[1].Value;
                local math_ceil_ret = math.ceil(#Keypoints / 2);
                local Value2 = Keypoints[math.max(1, math_ceil_ret)].Value;
                local Value3 = Keypoints[#Keypoints].Value;
                local Color3_new_ret = Color3.new(math.clamp(Value2.R + (Value.R - Value2.R) * 0.9 + (1 - Value.R) * 0.12, 0, 1), math.clamp(Value2.G + (Value.G - Value2.G) * 0.9 + (1 - Value.G) * 0.12, 0, 1), (math.clamp(Value2.B + (Value.B - Value2.B) * 0.9 + (1 - Value.B) * 0.12, 0, 1)));
                local Color3_new_ret2 = Color3.new(Value3.R * 0.72, Value3.G * 0.72, Value3.B * 0.72);
                v503 = v;

                for _, v2 in v.Layers do
                    v2.ImageColor3 = v2:GetAttribute("Tone") == "Dark" and Color3_new_ret2 and Color3_new_ret2 or Color3_new_ret;
                end;
            else
                v503 = v;
            end;

            for _, v2 in v503.Layers do
                local v504 = os_clock_ret * (v2:GetAttribute("Speed") or 10) % 240;
                local math_round_ret = math.round(v504);
                v2.Position = UDim2.fromOffset(-math_round_ret, 0);
                local Attribute = v2:GetAttribute("Twinkle");

                if Attribute then
                    local v505 = v2:GetAttribute("Base") or 0.4;
                    local math_sin_ret = math.sin(6.283185307179586 * (os_clock_ret / 1.6 + Attribute));
                    local math_max_ret = math.max(0, math_sin_ret);
                    v2.ImageTransparency = 1 - (1 - v505) * math_max_ret;
                end;
            end;
        end;
    end);
end;

function u19.RefreshDeckState(p506) -- Line: 2668
    -- upvalues: ReplicatedStorage (copy), TweenService (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret3 (copy), InputMode (copy), ScreenScale (copy), u2 (copy)
    local Deck = p506.MainUI.UI.Game:FindFirstChild("Deck");

    if not Deck then
        return;
    end;

    local ActionData = require(ReplicatedStorage.Data.ActionData);
    local v507 = p506:IsMyTurn();
    local v508 = not v507 and p506:CanQueue();
    local v509 = v507 or v508;
    local v510;

    if v508 then
        v510 = p506:QueuedName() or nil;
    else
        v510 = nil;
    end;

    local v511, v512 = p506:DeckCharacter();
    local v513 = v511 and (v511:GetAttribute("Mana") or 0) or 0;
    local v514;

    if v508 then
        v514 = p506:PlanningMana(v511) or v513;
    else
        v514 = v513;
    end;

    local Selection = p506.Selected.Selection;
    local Parse = require(ReplicatedStorage.Data.UpgradeData).Parse;
    local v515;

    if v511 then
        v515 = v511:GetAttribute("Upgrades");
    else
        v515 = v511;
    end;

    local v516 = Parse(v515);
    local Cooldowns = p506:GetCooldowns();
    local v517 = nil;
    local v518 = {};
    local v519;

    if v511 then
        v519 = v511:GetAttribute("SolvedSkills");
    else
        v519 = v511;
    end;

    if type(v519) == "string" then
        for i in string.gmatch(v519, "[^,]+") do
            v518[i] = true;
        end;
    end;

    for _, v in p506.DeckSlots do
        if v.Tab then
            local Slot = v.Slot;
            local v520 = v;
            local v521 = false;

            for _, v2 in v.Picks do
                if p506.SummonPicker:PickState(v2) then
                    v521 = true;
                end;
            end;

            Slot.Cost.Text = "";
            local Cooldown = Slot:FindFirstChild("Cooldown");

            if Cooldown then
                Cooldown.Visible = false;
            end;

            Slot.Mono.TextColor3 = v521 and Color3.fromRGB(232, 220, 192) or Color3.fromRGB(110, 104, 92);
            Slot.Dim.Visible = not (v509 and v521);
            local v522 = Selection and table.find(v520.Picks, Selection);

            if not v522 then
                v522 = not Selection;

                if v522 then
                    if v510 then
                        v522 = table.find(v520.Picks, v510);
                    else
                        v522 = v510;
                    end;
                end;
            end;

            local v523;

            if v509 then
                if p506.SummonPicker.Open and p506.SummonPicker.Mode == (v520.Mode or "Race") then
                    v523 = true;
                elseif v522 == nil then
                    v523 = false;
                else
                    v523 = v522 ~= false;
                end;
            else
                v523 = v509;
            end;

            p506:PaintDeckSelection(Slot, v523);

            if v523 then
                v517 = Slot;
            end;
        else
            local v524 = ActionData[v.Name];
            local Slot = v.Slot;
            local v525 = p506:DeckCost(v.Name, v524, v516, v514);
            local v526 = Cooldowns[v.Name] or 0;
            local Affordable = v525.Affordable;
            local v527;

            if Affordable then
                v527 = v526 <= 0;
            else
                v527 = Affordable;
            end;

            if v524 and v524.Picks then
                v527 = p506.SummonPicker:SlotState(Slot, v.Name, Affordable);
            end;

            local Cooldown = Slot:FindFirstChild("Cooldown");

            if Cooldown then
                Cooldown.Visible = v526 > 0;
                Cooldown.Text = tostring(v526);
            end;

            local HushMark = Slot:FindFirstChild("HushMark");
            local v528;

            if v511 == nil or v511:GetAttribute("Hushed") ~= v.Name then
                v528 = false;
            else
                v528 = v526 > 0;
            end;

            if v528 and not HushMark then
                HushMark = Instance.new("ImageLabel");
                HushMark.Name = "HushMark";
                HushMark.BackgroundTransparency = 1;
                HushMark.AnchorPoint = Vector2.new(0.5, 0.5);
                HushMark.Position = UDim2.fromScale(0.5, 0.42);
                HushMark.Size = UDim2.fromScale(0.78, 0.78);
                HushMark.SizeConstraint = Enum.SizeConstraint.RelativeYY;
                HushMark.Image = "rbxassetid://99989034392829";
                HushMark.ImageColor3 = Color3.fromRGB(170, 176, 216);
                HushMark.ImageTransparency = 0.15;
                HushMark.ZIndex = 30;
                HushMark.Parent = Slot;
            end;

            if HushMark then
                HushMark.Visible = v528;
            end;

            local v529;

            if v511 == nil then
                v529 = nil;
            else
                v529 = v511:GetAttribute("GazeLocked") or nil;
            end;

            local v530;

            if v529 == nil or (v524 == nil or (v524.Damage or 0) <= 0) then
                v530 = false;
            else
                v530 = not (v524.SelfCast or v524.AllyTarget);
            end;

            local GazeMark = Slot:FindFirstChild("GazeMark");

            if v530 and not GazeMark then
                GazeMark = Instance.new("ImageLabel");
                GazeMark.Name = "GazeMark";
                GazeMark.BackgroundTransparency = 1;
                GazeMark.AnchorPoint = Vector2.new(0.5, 0.5);
                GazeMark.Position = UDim2.fromScale(0.5, 0.42);
                GazeMark.Size = UDim2.fromScale(0.74, 0.74);
                GazeMark.SizeConstraint = Enum.SizeConstraint.RelativeYY;
                GazeMark.Image = "rbxassetid://130281187546402";
                GazeMark.ScaleType = Enum.ScaleType.Fit;
                GazeMark.ZIndex = 31;
                local ImageLabel = Instance.new("ImageLabel");
                ImageLabel.Name = "Glow";
                ImageLabel.BackgroundTransparency = 1;
                ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
                ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
                ImageLabel.Size = UDim2.fromScale(1.12, 1.12);
                ImageLabel.Image = "rbxassetid://133481358746904";
                ImageLabel.ImageTransparency = 0.82;
                ImageLabel.ZIndex = 30;
                ImageLabel.Parent = GazeMark;
                TweenService:Create(ImageLabel, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    ImageTransparency = 0.5
                }):Play();
                GazeMark.Parent = Slot;
            end;

            if GazeMark then
                GazeMark.Visible = v530;

                if v530 then
                    local v531 = v529 == "Vael" and Color3.fromRGB(196, 150, 255) or Color3.fromRGB(214, 196, 255);
                    GazeMark.ImageColor3 = v531;
                    GazeMark.Glow.ImageColor3 = v531;
                end;
            end;

            local SolvedTag = Slot:FindFirstChild("SolvedTag");

            if SolvedTag then
                local v532 = v518[v.Name] == true;
                local Pop = SolvedTag:FindFirstChild("Pop");

                if v532 and (not SolvedTag.Visible and Pop) then
                    Pop.Scale = 1.6;
                    TweenService:Create(Pop, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Scale = 1
                    }):Play();
                end;

                SolvedTag.Visible = v532;
            end;

            Slot.Cost.Text = v525.Text;
            Slot.Cost.TextColor3 = v525.Colour;
            p506:PaintChargePips(Slot, v525);
            p506:PaintDeckTags(Slot);

            if v508 and (Affordable and (v525.Colour == Color3_fromRGB_ret4 and not p506:DeckCost(v.Name, v524, v516, v513).Affordable)) then
                Slot.Cost.TextColor3 = Color3_fromRGB_ret5;
            end;

            Slot.Mono.TextColor3 = v527 and Color3.fromRGB(232, 220, 192) or Color3.fromRGB(110, 104, 92);
            Slot.Dim.Visible = not (v509 and v527);
            local v533;

            if v509 then
                if Selection == v.Name or not Selection and v510 == v.Name then
                    v533 = true;
                elseif v524 == nil or v524.Picks == nil then
                    v533 = p506.SummonPicker.Open;

                    if v533 then
                        if p506.SummonPicker.Mode == "Overcharge" then
                            v533 = p506.SummonPicker.Move == v.Name;
                        else
                            v533 = false;
                        end;
                    end;
                else
                    v533 = p506.SummonPicker.Open;

                    if not v533 then
                        if Selection or (v510 == nil or (ActionData[v510] == nil or ActionData[v510].PickedBy ~= v.Name)) then
                            v533 = p506.SummonPicker.Open;

                            if v533 then
                                if p506.SummonPicker.Mode == "Overcharge" then
                                    v533 = p506.SummonPicker.Move == v.Name;
                                else
                                    v533 = false;
                                end;
                            end;
                        else
                            v533 = true;
                        end;
                    end;
                end;
            else
                v533 = v509;
            end;

            p506:PaintDeckSelection(Slot, v533);

            if v533 then
                v517 = Slot;
            end;
        end;
    end;

    if v517 ~= p506.DeckSelectedSlot then
        p506.DeckSelectedSlot = v517;
        p506.DeckSelectAt = os.clock();
    end;

    p506:UpdateDeckSelectFx(Deck);

    if p506.SummonPicker.Open and (not v509 or v512) then
        p506.SummonPicker:Close(true);
    else
        p506.SummonPicker:Refresh();
    end;

    for _, child in Deck.CommandsCard.Commands:GetChildren() do
        if child:IsA("GuiButton") then
            if child.Name == "Gear" then
                p506:RefreshGearCommand(child, v509, v512);
            else
                local Dim = child.Dim;
                local v534;

                if (v509 or child.Name ~= "Guard" and child.Name ~= "Focus") and not (v512 and (child.Name == "Items" or child.Name == "Bag")) then
                    if child.Name == "Guard" and v511 ~= nil then
                        v534 = v511:GetAttribute("Drowning") == true and true or v511:GetAttribute("Chained") ~= nil;
                    else
                        v534 = false;
                    end;
                else
                    v534 = true;
                end;

                Dim.Visible = v534;

                if child.Name == "Guard" then
                    local v535 = p506:GuardRest();
                    local Cooldown = child:FindFirstChild("Cooldown");

                    if Cooldown then
                        local v536;

                        if v509 then
                            v536 = v535 >= 2;
                        else
                            v536 = v509;
                        end;

                        Cooldown.Visible = v536;
                        Cooldown.Text = "1";
                    end;

                    if v509 and v535 >= 2 then
                        child.Dim.Visible = true;
                    end;

                    child.Cost.Text = v509 and v535 == 1 and "50%" or "";
                    child.Cost.TextColor3 = Color3_fromRGB_ret3;
                    p506:PaintDeckTags(child);

                    if not v512 then
                        p506:SetGuardCracked(child, v535 == 1);
                    end;
                end;

                if child.Name == "Guard" or child.Name == "Focus" then
                    local v537;

                    if v510 == child.Name then
                        v537 = not Selection;
                    else
                        v537 = false;
                    end;

                    p506:PaintDeckSelection(child, v537);
                end;
            end;
        end;
    end;

    local Hint = Deck.Hint;

    if v509 and Selection then
        local v538 = ActionData[Selection];

        if v538 then
            Selection = v538.Name or Selection;
        end;

        Hint.Text = `{Selection}: pick a target  ·  {InputMode.IsGamepad() and InputMode.ButtonName(Enum.KeyCode.ButtonB) .. " to cancel" or (ScreenScale.IsTouch() and "tap again to cancel" or "right-click to cancel")}`;

        if v538 and v538.Blessings then
            local v539 = p506.BlessVolley:Charges();
            Hint.Text = `{v538.Name}: give Blessings ({p506.BlessVolley:Used()} of {v539})  ·  {InputMode.IsGamepad() and InputMode.ButtonName(Enum.KeyCode.ButtonY) .. " to bless" or (ScreenScale.IsTouch() and "tap the skill again to bless" or "click the skill again to bless")}`;
        end;

        if v538 and (v538.FoeTargets == 2 and p506:SplitFoePicks()) then
            Hint.Text = `{v538.Name}: pick 2 targets ({p506.Selected.First and 1 or 0} of 2)  ·  {InputMode.IsGamepad() and InputMode.ButtonName(Enum.KeyCode.ButtonB) .. " to cancel" or (ScreenScale.IsTouch() and "tap again to cancel" or "right-click to cancel")}`;
        end;

        if v538 and v538.Knives then
            local v540 = p506.KnifeVolley:Charges();
            Hint.Text = `{v538.Name}: send knives ({p506.KnifeVolley:Used()} of {v540})  ·  {InputMode.IsGamepad() and InputMode.ButtonName(Enum.KeyCode.ButtonY) .. " to throw" or (ScreenScale.IsTouch() and "tap the skill again to throw" or "click the skill again to throw")}`;
        end;

        Hint.TextColor3 = u2.Target;
    elseif v508 and v510 then
        local v541 = ActionData[v510];

        if v541 then
            v510 = v541.Name or v510;
        end;

        Hint.Text = `Queued: {v510}  ·  {InputMode.IsGamepad() and InputMode.ButtonName(Enum.KeyCode.ButtonB) .. " to clear" or "right-click to clear"}`;
        Hint.TextColor3 = u2.Self.Frame;
    elseif v507 and (v512 and v511) then
        Hint.Text = `{v511:GetAttribute("Name") or "Your companion"}'s turn  ·  pick a skill`;
        Hint.TextColor3 = u2.Ally.Name;
    else
        Hint.Text = "";
    end;

    p506:RefreshTargetHighlights();
end;

function u19.RefreshGearCommand(p542, p543, p544, p545) -- Line: 2882
    local v546 = p545 and {} or p542:GearSkills();
    local v547;

    if #v546 == 1 then
        v547 = v546[1] or nil;
    else
        v547 = nil;
    end;

    local v548 = false;
    local v549 = nil;

    for _, v in v546 do
        local v550, v551 = p542:GearReady(v.Action);
        v548 = v548 or v550;
        v549 = v549 or v551;
    end;

    local v552 = v547 and v547.Image or (v546[1] and (v546[1].Image or "") or "");
    local v553 = v552 == "" and #v546 == 0 and "rbxassetid://70544265590173" or v552;
    p543.Icon.Image = v553;
    p543.Icon.Visible = v553 ~= "";
    local v554;

    if #v546 > 0 and v546[1] ~= nil then
        v554 = v546[1].Glyph;
    else
        v554 = false;
    end;

    p543.Icon.ResampleMode = (v554 or v553 == "rbxassetid://70544265590173") and Enum.ResamplerMode.Pixelated or Enum.ResamplerMode.Default;
    p543.Icon.ImageColor3 = v554 and Color3.fromRGB(226, 178, 112) or Color3.new(1, 1, 1);
    p543.Mono.Visible = v553 == "";
    p543.Mono.Text = v547 and (p542:GetSkillMonogram(v547.Name) or "G") or "G";
    p543.NameLabel.Text = "GEAR";
    p543.Cost.Text = v547 and v549 and string.upper(v549) or (#v546 > 1 and ("+" .. #v546 or "") or "");
    p543.Cost.TextColor3 = v547 and (v549 and Color3.fromRGB(226, 178, 112)) or Color3.fromRGB(201, 192, 168);
    p542:PaintDeckTags(p543);
    p543.Dim.Visible = p545 or (#v546 == 0 and true or not v548);
    p543.Mono.TextColor3 = v548 and Color3.fromRGB(232, 220, 192) or Color3.fromRGB(110, 104, 92);
    p542:PaintDeckSelection(p543, p544 and (p542.SummonPicker.Open and p542.SummonPicker.Mode == "Gear"));
end;

local Color3_fromRGB_ret6 = Color3.fromRGB(255, 212, 121);
local Color3_fromRGB_ret7 = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret8 = Color3.fromRGB(214, 208, 194);
local Color3_fromRGB_ret9 = Color3.fromRGB(255, 228, 168);

function u19.PointerOver(p555, p556) -- Line: 2918
    -- upvalues: UserInputService (copy), GuiService (copy)
    if not (p556 and (p556.Parent and p556.Visible)) then
        return false;
    end;

    local v557 = UserInputService:GetMouseLocation() - GuiService:GetGuiInset();
    local AbsolutePosition = p556.AbsolutePosition;
    local AbsoluteSize = p556.AbsoluteSize;
    local v558;

    if v557.X >= AbsolutePosition.X and (v557.X <= AbsolutePosition.X + AbsoluteSize.X and v557.Y >= AbsolutePosition.Y) then
        v558 = v557.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v558 = false;
    end;

    return v558;
end;

function u19.KeepDeckPreview(p559) -- Line: 2925
    -- upvalues: KeywordTips (copy)
    local DeckHover = p559.DeckHover;

    if DeckHover and (DeckHover.Slot.Parent and p559:PointerOver(DeckHover.Slot)) then
        p559:ShowSkillPreview("Action", DeckHover.Name, DeckHover.Slot, "Above");

        return true;
    end;

    if p559:PointerOver(p559.MainUI.UI:FindFirstChild("SkillPreview")) or KeywordTips.IsHovering() then
        return true;
    end;

    p559.DeckHover = nil;
    p559:HideSkillPreview();

    return false;
end;

function u19.PlaceDeckHint(p560, p561) -- Line: 2939
    local v562;

    if p561 then
        v562 = p561:FindFirstChild("Hint");
    else
        v562 = p561;
    end;

    if p561 then
        p561 = p561:FindFirstChild("Vitals");
    end;

    if not (v562 and p561) then
        return;
    end;

    local Pet = p561:FindFirstChild("Pet");
    local LintelFront = p561:FindFirstChild("LintelFront");
    local v563;

    if Pet == nil then
        v563 = false;
    else
        v563 = Pet.Visible;
    end;

    local v564;

    if LintelFront == nil then
        v564 = false;
    else
        v564 = LintelFront.Visible;
    end;

    v562.Position = UDim2.new(0.5, 0, 0, v564 and (v563 and -202 or -138) or (v563 and -108 or -84));
end;

local u565 = {
    Key = { 0, 0, -0.5 },
    KeyWell = { 0, 0, -0.5 },
    Cost = { 1, -1, 0.5 },
    CostTag = { 1, -1, 0.5 },
    ChargeTag = { 1, -1, 0.5 },
    NameLabel = { 1, 9, 0.3333333333333333 }
};

local function growDeckSlot(p566, p567) -- Line: 2960
    -- upvalues: u565 (copy)
    for _, v in { "Border", "Crack" } do
        local v568 = p566:FindFirstChild(v);

        if v568 then
            v568.Size = UDim2.new(1, 6 + p567, 1, 6 + p567);
        end;
    end;

    for i, v in u565 do
        local v569 = p566:FindFirstChild(i);

        if v569 then
            local X = v569.Position.X;
            v569.Position = UDim2.new(X.Scale, X.Offset, v[1], (v569:GetAttribute("RestY") or v[2]) + p567 * v[3]);
        end;
    end;
end;

function u19.PaintDeckSelection(p570, p571, p572) -- Line: 2976
    -- upvalues: Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret8 (copy), growDeckSlot (copy)
    local Glow = p571:FindFirstChild("Glow");

    if Glow then
        Glow.Enabled = p572;
        Glow.Color = Color3_fromRGB_ret6;
    end;

    local Border = p571:FindFirstChild("Border");

    if Border then
        local v573 = p572 and Color3_fromRGB_ret6 or Color3_fromRGB_ret7;

        if Border:GetAttribute("Base") ~= v573 then
            Border:SetAttribute("Base", v573);
            Border.ImageColor3 = v573;
        end;
    end;

    p571.NameLabel.TextColor3 = p572 and Color3_fromRGB_ret9 or Color3_fromRGB_ret8;
    local SelectDust = p571:FindFirstChild("SelectDust");
    local SelectInner = p571:FindFirstChild("SelectInner");

    if p572 and not SelectInner then
        SelectInner = Instance.new("ImageLabel");
        SelectInner.Name = "SelectInner";
        SelectInner.BackgroundTransparency = 1;
        SelectInner.AnchorPoint = Vector2.new(0.5, 0.5);
        SelectInner.Position = UDim2.fromScale(0.5, 0.5);
        SelectInner.Size = UDim2.fromScale(1.15, 1.15);
        SelectInner.Image = "rbxassetid://133481358746904";
        SelectInner.ImageColor3 = Color3.fromRGB(255, 176, 74);
        SelectInner.ImageTransparency = 0.55;
        SelectInner.ZIndex = 22;
        SelectInner.Parent = p571;
        SelectDust = Instance.new("Frame");
        SelectDust.Name = "SelectDust";
        SelectDust.BackgroundTransparency = 1;
        SelectDust.Position = UDim2.fromOffset(0, -2);
        SelectDust.Size = UDim2.new(1, 0, 0, 6);
        SelectDust.ZIndex = 28;
        SelectDust.Parent = p571;
    end;

    for _, v in { SelectDust, SelectInner } do
        if v then
            v.Visible = p572;
        end;
    end;

    growDeckSlot(p571, p572 and 6 or 0);
end;

function u19.UpdateDeckSelectFx(u574, u575) -- Line: 3021
    -- upvalues: RunService (copy), growDeckSlot (copy)
    local SkillsCard = u575.SkillsCard;
    local SelectClip = SkillsCard:FindFirstChild("SelectClip");

    if not SelectClip then
        SelectClip = Instance.new("Frame");
        SelectClip.Name = "SelectClip";
        SelectClip.BackgroundTransparency = 1;
        SelectClip.ClipsDescendants = true;
        SelectClip.Position = UDim2.fromOffset(11, -1);
        SelectClip.Size = UDim2.new(1, -11, 0, 118);
        SelectClip.ZIndex = 23;
        SelectClip.Parent = SkillsCard;
    end;

    local SelectFx = SelectClip:FindFirstChild("SelectFx");

    if not SelectFx then
        SelectFx = Instance.new("Frame");
        SelectFx.Name = "SelectFx";
        SelectFx.BackgroundTransparency = 1;
        SelectFx.Size = UDim2.fromOffset(0, 0);
        SelectFx.ZIndex = 23;
        SelectFx.Visible = false;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Halo";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Image = "rbxassetid://133481358746904";
        ImageLabel.ImageColor3 = Color3.fromRGB(255, 172, 66);
        ImageLabel.Size = UDim2.fromOffset(160, 160);
        ImageLabel.ZIndex = 23;
        ImageLabel.Parent = SelectFx;
        SelectFx.Parent = SelectClip;
    end;

    local DeckSelectedSlot = u574.DeckSelectedSlot;
    local v576;

    if DeckSelectedSlot == nil then
        v576 = false;
    else
        v576 = DeckSelectedSlot.Parent ~= nil;
    end;

    SelectFx.Visible = v576;

    if not v576 then
        u574:ClearConnect("DeckSelectFx");

        return;
    end;

    if u574.Connects.DeckSelectFx then
        return;
    end;

    u574.Connects.DeckSelectFx = RunService.RenderStepped:Connect(function() -- Line: 3061
        -- upvalues: u574 (copy), SelectFx (ref), u575 (copy), SelectClip (ref), growDeckSlot (ref)
        local DeckSelectedSlot2 = u574.DeckSelectedSlot;

        if not (DeckSelectedSlot2 and DeckSelectedSlot2.Parent) then
            SelectFx.Visible = false;
            u574:ClearConnect("DeckSelectFx");

            return;
        end;

        local os_clock_ret = os.clock();
        local HudScale = u575:FindFirstChild("HudScale");
        local v577 = HudScale and HudScale.Scale or 1;
        local v578 = DeckSelectedSlot2.AbsolutePosition + DeckSelectedSlot2.AbsoluteSize / 2 - SelectClip.AbsolutePosition;
        SelectFx.Position = UDim2.fromOffset(v578.X / v577, v578.Y / v577);
        local v579 = (math.sin(os_clock_ret * 3.4) + 1) / 2;
        local v580 = 1 - (1 - math.clamp((os_clock_ret - (u574.DeckSelectAt or 0)) / 0.28, 0, 1)) ^ 3;
        local v581 = (v579 * 16 + 150 - 230) * v580 + 230;
        SelectFx.Halo.Size = UDim2.fromOffset(v581, v581);
        SelectFx.Halo.ImageTransparency = ((1 - v579) * 0.2 + 0.12) * v580;
        local Glow = DeckSelectedSlot2:FindFirstChild("Glow");

        if Glow then
            Glow.Transparency = (1 - v579) * 0.4 + 0.05;
        end;

        growDeckSlot(DeckSelectedSlot2, v580 * 6);
        local SelectInner = DeckSelectedSlot2:FindFirstChild("SelectInner");

        if SelectInner then
            SelectInner.ImageTransparency = 1 - (v579 * 0.16 + 0.32) * v580;
        end;

        local SelectDust = DeckSelectedSlot2:FindFirstChild("SelectDust");

        if SelectDust and os_clock_ret - (u574.DeckSparkAt or 0) > 0.09 then
            u574.DeckSparkAt = os_clock_ret;

            if math.random() < 0.6 then
                u574.DeckFx:Spark(SelectDust, function() -- Line: 3092
                    return Color3.fromRGB(255, math.random(200, 236), math.random(120, 170));
                end, 16, { 2, 2, 3 });
            end;
        end;
    end);
end;

function u19.OverheadFitScale(p582) -- Line: 3100
    -- upvalues: ScreenScale (copy)
    if not ScreenScale.IsTouch() then
        return 1;
    end;

    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local v583 = math.min(ViewportSize.X / 1920, ViewportSize.Y / 1080) / 0.65;

    return math.clamp(v583, 0.5, 1);
end;

function u19.FitOverhead(p584, p585) -- Line: 3106
    local v586 = p584.OverheadFit or 1;

    if (p585:GetAttribute("FitScale") or 1) == v586 then
        return;
    end;

    local Attribute = p585:GetAttribute("BaseSize");

    if typeof(Attribute) ~= "UDim2" then
        Attribute = p585.Size;
        p585:SetAttribute("BaseSize", Attribute);
    end;

    p585:SetAttribute("FitScale", v586);
    p585.Size = UDim2.new(Attribute.X.Scale, math.round(Attribute.X.Offset * v586), Attribute.Y.Scale, (math.round(Attribute.Y.Offset * v586)));
    local Main = p585:FindFirstChild("Main");

    if Main then
        local v587 = Main:FindFirstChild("TouchScale") or Instance.new("UIScale");
        v587.Name = "TouchScale";
        v587.Scale = v586;
        v587.Parent = Main;
        Main.AnchorPoint = Vector2.new(0.5, 0.5);
        Main.Position = UDim2.fromScale(0.5, 0.5);
        Main.Size = UDim2.fromScale(1 / v586, 1 / v586);
    end;
end;

function u19.DodgeOverheads(p588, p589) -- Line: 3128
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Enemies = workspace:FindFirstChild("Enemies");

    if not (workspace_CurrentCamera and Enemies) then
        return;
    end;

    local Game = p588.MainUI.UI.Game;
    local v590 = {};

    for _, v in { "Foes", "Party" } do
        local v591 = Game:FindFirstChild(v);

        if v591 and v591.Visible then
            local v592 = v;

            for _, child in v591:GetChildren() do
                if child:IsA("GuiObject") and (child.Visible and child.AbsoluteSize.X > 0) then
                    table.insert(v590, {
                        Min = child.AbsolutePosition,
                        Max = child.AbsolutePosition + child.AbsoluteSize,
                        Right = v592 == "Foes"
                    });
                end;
            end;
        end;
    end;

    p588.OverheadShift = p588.OverheadShift or setmetatable({}, {
        __mode = "k"
    });
    local v593 = 1 - math.exp(-p589 * 14);

    for _, child in Enemies:GetChildren() do
        local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");
        local v594;

        if HumanoidRootPart then
            v594 = HumanoidRootPart:FindFirstChild("OverheadUI");
        else
            v594 = HumanoidRootPart;
        end;

        if v594 and (v594:IsA("BillboardGui") and v594.Size.X.Offset > 0) then
            p588:FitOverhead(v594);
            local Offset = v594.Size.X.Offset;
            local Offset2 = v594.Size.Y.Offset;
            local Adornee = v594.Adornee;

            if Adornee and Adornee:IsA("BasePart") then
                HumanoidRootPart = Adornee or HumanoidRootPart;
            end;

            local v595, v596 = workspace_CurrentCamera:WorldToViewportPoint(HumanoidRootPart.Position + v594.StudsOffsetWorldSpace);
            local v597 = 0;

            if v596 then
                local v598 = v595.Y - Offset2 * (v594.SizeOffset.Y + 0.5);
                local v599 = v598 + Offset2;
                local v600 = v595.X - Offset / 2;
                local v601 = v595.X + Offset / 2;

                for _, v in v590 do
                    if v.Min.Y < v599 and (v598 < v.Max.Y and (v.Min.X < v601 and v600 < v.Max.X)) then
                        local v602 = v.Right and v.Min.X - 10 - v601 or v.Max.X + 10 - v600;

                        if math.abs(v602) > math.abs(v597) then
                            v597 = v602;
                        end;
                    end;
                end;
            end;

            local v603 = p588.OverheadShift[v594] or 0;
            local v604 = v603 + (v597 - v603) * v593;

            if math.abs(v597 - v604) >= 0.5 then
                v597 = v604;
            end;

            p588.OverheadShift[v594] = v597;
            local v605 = v597 / Offset;

            if math.abs(v594.SizeOffset.X - v605) > 0.0001 then
                v594.SizeOffset = Vector2.new(v605, v594.SizeOffset.Y);
            end;
        end;
    end;
end;

function u19.GetCombatants(p606) -- Line: 3183
    -- upvalues: Players (copy), LocalPlayer (copy)
    local v607 = {};

    for _, v in Players:GetPlayers() do
        local v608 = not p606.Departed[v] and v.Character;

        if v608 and (v608:GetAttribute("Initiative") and (v608:GetAttribute("MaxHealth") and (v608:GetAttribute("Health") or 0) > 0)) then
            local v609 = {
                Timed = true,
                Character = v608,
                Name = v.Name,
                Side = v == LocalPlayer and "Self" or "Party",
                Initiative = v608:GetAttribute("Initiative")
            };
            table.insert(v607, v609);
        end;
    end;

    for _, v in p606:MercCharacters() do
        if v:GetAttribute("Initiative") and (v:GetAttribute("MaxHealth") and (v:GetAttribute("Health") or 0) > 0) then
            local v610 = {
                Side = "Party",
                Kind = "Merc",
                Character = v,
                Name = p606:MercName(v),
                Initiative = v:GetAttribute("Initiative"),
                Owner = v:GetAttribute("Owner"),
                Mine = v:GetAttribute("Owner") == LocalPlayer.Name,
                Timed = v:GetAttribute("Control") == true
            };
            table.insert(v607, v610);
        end;
    end;

    for i, v in pairs(p606.PlayerClient.Allies or {}) do
        local v611 = p606:FindAllyFromIndex((tonumber(i)));

        if v611 and (v611:GetAttribute("Initiative") and (v611:GetAttribute("MaxHealth") and (v611:GetAttribute("Health") or 0) > 0)) then
            local v612;

            if v.Kind == "Pet" then
                v612 = v.Owner ~= nil;
            else
                v612 = false;
            end;

            local v613 = {
                Side = "Ally",
                Character = v611,
                Name = v.Name,
                Order = tonumber(i),
                Initiative = v611:GetAttribute("Initiative"),
                Kind = v.Kind,
                Owner = v.Owner
            };
            local v614;

            if v612 then
                v614 = v.Owner == LocalPlayer.Name;
            else
                v614 = v612;
            end;

            v613.Mine = v614;
            v613.Timed = v612;
            table.insert(v607, v613);
        end;
    end;

    for i, v in pairs(p606.PlayerClient.Enemies or {}) do
        local v615 = p606:FindEnemyFromIndex((tonumber(i)));

        if v615 and (v615:GetAttribute("Initiative") and (v615:GetAttribute("MaxHealth") and not (v615:GetAttribute("NoTurn") or v615:GetAttribute("OffBoard")))) then
            local v616 = {
                Side = "Foe",
                Character = v615
            };
            local v617;

            if v615:GetAttribute("Disguised") then
                v617 = v615:GetAttribute("Name") or v;
            else
                v617 = v;
            end;

            v616.Name = v617;
            v616.Order = tonumber(i);
            v616.Initiative = v615:GetAttribute("Initiative");
            table.insert(v607, v616);
        end;
    end;

    table.sort(v607, function(p618, p619) -- Line: 3223
        return p618.Initiative < p619.Initiative;
    end);

    return v607;
end;

function u19.SetupTopBar(u620) -- Line: 3229
    -- upvalues: RunService (copy)
    local TurnOrder = u620.MainUI.UI.Game.TurnOrder;
    local v621 = {
        NextId = 0,
        Cycle = 0,
        Round = 1,
        Wave = nil,
        Urgent = 0,
        TickAt = -10,
        SparkClock = 0,
        FillKind = nil,
        Root = TurnOrder,
        Banners = {},
        Sparks = {},
        Ids = setmetatable({}, {
            __mode = "k"
        }),
        Width = TurnOrder.Size.X.Offset,
        TargetWidth = TurnOrder.Size.X.Offset
    };
    u620.TopBar = v621;
    TurnOrder.Divider.Position = UDim2.new(0.5, 0, 0, 54);

    for i = 1, 16 do
        local Frame = Instance.new("Frame");
        Frame.Name = "Spark";
        Frame.BorderSizePixel = 0;
        Frame.Visible = false;
        Frame.ZIndex = 7;
        Frame.Parent = TurnOrder.Channel.Sparks;
        v621.Sparks[i] = {
            Age = 1,
            Life = 0.6,
            X = 0,
            Y = 0,
            VX = 0,
            VY = 0,
            Frame = Frame
        };
        local _ = i;
    end;

    u620:SetTopBarRound(game.ReplicatedStorage.GameFolder:GetAttribute("MatchTurns") or 1);
    u620.Connects.TopBarLoop = RunService.RenderStepped:Connect(function(p622) -- Line: 3259
        -- upvalues: u620 (copy)
        if u620.MainUI.UI.Game.Visible then
            u620:UpdateTopBar((math.min(p622, 0.05)));
        end;
    end);
    u620.Connects.TurnTimedOut = game.ReplicatedStorage.GameFolder:GetAttributeChangedSignal("TimedOut"):Connect(function() -- Line: 3264
        -- upvalues: u620 (copy)
        u620:OnTurnTimedOut();
    end);
    u620.Connects.TurnQueue = game.ReplicatedStorage.GameFolder:GetAttributeChangedSignal("TurnQueue"):Connect(function() -- Line: 3267
        -- upvalues: u620 (copy)
        u620:RefreshTurnOrder();
    end);
end;

function u19.SetTopBarRound(p623, p624) -- Line: 3272
    local TopBar = p623.TopBar;

    if not TopBar then
        return;
    end;

    TopBar.Round = tonumber(p624) or 1;
    local v625 = `ROUND {TopBar.Round}`;

    if TopBar.Wave then
        v625 = v625 .. `<font color="#a8a090">  ·  </font>WAVE {TopBar.Wave}`;
    end;

    local v626 = p623:ArenaText();

    if v626 then
        v625 = v625 .. `<font color="#a8a090">  ·  </font>{v626}`;
    end;

    TopBar.Root.Channel.Round.Text = v625;
end;

function u19.GetBannerId(p627, p628) -- Line: 3287
    local TopBar = p627.TopBar;

    if not TopBar.Ids[p628] then
        TopBar.NextId = TopBar.NextId + 1;
        TopBar.Ids[p628] = TopBar.NextId;
    end;

    return TopBar.Ids[p628];
end;

function u19.ApplyFoeNumerals(p629, p630) -- Line: 3296
    -- upvalues: u6 (copy), script_WickerHud (copy)
    local NumeralState = p629.NumeralState;
    local v631 = {};

    for _, v in p630 do
        if v.Side == "Foe" then
            table.insert(v631, v);
        end;
    end;

    table.sort(v631, function(p632, p633) -- Line: 3304
        return (p632.Order or 0) < (p633.Order or 0);
    end);
    local v634 = false;

    if NumeralState then
        for _, v in v631 do
            if NumeralState.Index[v.Character] then
                v634 = true;
                break;
            end;
        end;
    end;

    if not v634 and #v631 > 0 then
        NumeralState = {
            Index = setmetatable({}, {
                __mode = "k"
            }),
            Seen = {}
        };
        p629.NumeralState = NumeralState;
    end;

    if not NumeralState then
        return;
    end;

    for _, v in v631 do
        if not NumeralState.Index[v.Character] then
            NumeralState.Seen[v.Name] = (NumeralState.Seen[v.Name] or 0) + 1;
            NumeralState.Index[v.Character] = NumeralState.Seen[v.Name];
        end;
    end;

    for _, v in v631 do
        local Character = v.Character;
        local v635 = (NumeralState.Seen[v.Name] or 0) > 1 and (u6[NumeralState.Index[Character]] or (tostring(NumeralState.Index[Character]) or "")) or "";
        p629.FoeIndex[Character] = v635;
        local v636 = script_WickerHud.FoeName(Character, v635 ~= "" and `{v.Name} {v635}` or v.Name);
        local v637 = p629.CombatCards[Character];

        if v637 then
            v637.Header.NameLabel.Text = v636;
            script_WickerHud.FitName(v637.Header.NameLabel);
        end;

        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            HumanoidRootPart = HumanoidRootPart:FindFirstChild("OverheadUI");
        end;

        if HumanoidRootPart and (HumanoidRootPart:FindFirstChild("Main") and HumanoidRootPart.Main:FindFirstChild("NameLabel")) then
            HumanoidRootPart.Main.NameLabel.Text = v636;
        end;
    end;
end;

function u19.BuildBannerPortrait(p638, p639, u640) -- Line: 3345
    for _, child in p639:GetChildren() do
        if not child:IsA("UICorner") then
            child:Destroy();
        end;
    end;

    local Archivable = u640.Archivable;
    u640.Archivable = true;
    local v641 = {};

    for _, descendant in u640:GetDescendants() do
        if descendant.Archivable and (descendant:IsA("LuaSourceContainer") or (descendant:IsA("Sound") or (descendant:IsA("ParticleEmitter") or (descendant:IsA("BillboardGui") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("Light") or descendant:IsA("Highlight")))))))) then
            descendant.Archivable = false;
            table.insert(v641, descendant);
        end;
    end;

    local success, result = pcall(function() -- Line: 3361
        -- upvalues: u640 (copy)
        return u640:Clone();
    end);

    for _, v in v641 do
        v.Archivable = true;
    end;

    u640.Archivable = Archivable;

    if not (success and result) then
        return;
    end;

    local HumanoidRootPart = result:FindFirstChild("HumanoidRootPart");

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") or (descendant:IsA("Sound") or (descendant:IsA("ParticleEmitter") or (descendant:IsA("BillboardGui") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("Light") or descendant:IsA("Highlight"))))))) then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = true;
        end;
    end;

    if not HumanoidRootPart then
        result:Destroy();

        return;
    end;

    local CFrame2 = HumanoidRootPart.CFrame;
    local v642 = 0.95;
    local v643 = result:FindFirstChild("Head") or result:FindFirstChild("Skull");
    local PortraitFocus = result:FindFirstChild("PortraitFocus", true);
    local v644, v645;

    if PortraitFocus and PortraitFocus:IsA("Attachment") then
        v644 = PortraitFocus.WorldPosition;
        v645 = PortraitFocus:GetAttribute("Extent") or 6;
    elseif v643 and v643:IsA("BasePart") then
        v644 = v643.Position;
        v645 = math.max(v643.Size.X, v643.Size.Y, v643.Size.Z);
    else
        local v646 = {};
        local v647 = (1 / 0);

        for _, descendant in result:GetDescendants() do
            if descendant:IsA("BasePart") and (descendant ~= HumanoidRootPart and descendant.Transparency < 1) then
                local v648 = CFrame2:PointToObjectSpace(descendant.Position);
                table.insert(v646, {
                    Part = descendant,
                    Rel = v648
                });
                v647 = math.min(v647, v648.Z - descendant.Size.Z / 2);
            end;
        end;

        local v649 = Vector3.new(inf, inf, inf);
        local v650 = Vector3.new(-inf, -inf, -inf);

        for _, v in v646 do
            if v.Rel.Z - v.Part.Size.Z / 2 <= v647 + 1.7 then
                local v651 = v.Part.Size / 2;
                v649 = v649:Min(v.Rel - v651);
                v650 = v650:Max(v.Rel + v651);
            end;
        end;

        if v649.X == (1 / 0) then
            result:Destroy();

            return;
        end;

        v644 = CFrame2:PointToWorldSpace((v649 + v650) / 2);
        v645 = math.max(v650.X - v649.X, v650.Y - v649.Y);
        v642 = 0.72;
    end;

    local LookVector = CFrame2.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
    local v652 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, -1);
    local v653 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), 0.4886921905584123):VectorToWorldSpace(v652);
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 30;
    Camera.CFrame = CFrame.lookAt(v644 + v653 * (v645 * v642 / 0.2679491924311227) + Vector3.new(0, v645 * 0.18, 0), v644);
    Camera.Parent = p639;
    p639.CurrentCamera = Camera;
    result.Parent = p639;
end;

function u19.BannerFace(p654, p655) -- Line: 3435
    if p655 and p655:GetAttribute("Swallowed") then
        local Enemies = workspace:FindFirstChild("Enemies");

        for _, v in Enemies and Enemies:GetChildren() or {} do
            if v ~= p655 and (v:GetAttribute("Name") == "Magister Vael" and (v:GetAttribute("Health") or 0) > 0) then
                return v;
            end;
        end;
    end;

    return p655;
end;

function u19.CreateBanner(p656, p657, p658, p659, p660) -- Line: 3447
    -- upvalues: Storage (copy)
    local TopBar = p656.TopBar;
    local v661 = Storage.UI.BannerTemplate:Clone();
    v661.Name = p657;
    v661.Parent = TopBar.Root.Banners;
    local v662 = {
        VX = 0,
        H = 26,
        VH = 0,
        TargetH = 90,
        Angle = 0,
        AngVel = 0,
        Alpha = 0,
        AppliedAlpha = -1,
        Key = p657,
        Frame = v661,
        Body = v661.Body,
        Entry = p658,
        X = p660,
        TargetX = p660,
        TargetAlpha = p659 and 0.5 or 1,
        Phase = math.random() * 3.141592653589793 * 2,
        Faded = p659
    };
    TopBar.Banners[p657] = v662;
    v662.Face = p656:BannerFace(p658.Character);
    p656:BuildBannerPortrait(v661.Body.Portrait, v662.Face);

    if p656.BannerPing then
        p656.BannerPing:Bind(v662);
    end;

    return v662;
end;

function u19.ShowPing(p663, p664) -- Line: 3480
    if p663.BannerPing then
        p663.BannerPing:Show(p664);
    end;
end;

function u19.GetBannerLook(p665, p666) -- Line: 3486
    -- upvalues: Players (copy), BannerData (copy), HttpService (copy)
    if p666 then
        p666 = Players:GetPlayerFromCharacter(p666);
    end;

    if p666 then
        p666 = p666:GetAttribute("BannerLook");
    end;

    if type(p666) ~= "string" then
        return BannerData.Default;
    end;

    p665.BannerLooks = p665.BannerLooks or {};
    local v667 = p665.BannerLooks[p666];

    if v667 == nil then
        local v668;
        v668, v667 = pcall(HttpService.JSONDecode, HttpService, p666);

        if not (v668 and (type(v667) == "table" and v667)) then
            v667 = false;
        end;

        p665.BannerLooks[p666] = v667;
    end;

    return v667 or BannerData.Default;
end;

function u19.StyleBanner(p669, p670) -- Line: 3502
    -- upvalues: u4 (copy), Color3_fromRGB_ret (copy), Players (copy), BannerLook (copy)
    local Entry = p670.Entry;
    local Body = p670.Body;
    local v671 = u4[Entry.Side] or u4.Foe;
    local v672;

    if Entry.Side == "Self" or Entry.Side == "Party" then
        v672 = p669:GetBannerLook(Entry.Character) or nil;
    else
        v672 = nil;
    end;

    Body.Cloth.Visible = v672 == nil;
    Body.Trim.Visible = v672 == nil;
    Body.Look.Visible = v672 ~= nil;
    Body.Sigil.Visible = v672 ~= nil;

    if v672 then
        local v673 = Entry.Character and Entry.Character:GetAttribute("Class");
        local v674 = p670.Faded and Color3_fromRGB_ret or nil;
        local v675 = Entry.Character and Players:GetPlayerFromCharacter(Entry.Character);
        BannerLook.Compose(Body.Look, v672, {
            Spot = "T",
            Scale = 1,
            Height = 90,
            Fill = true,
            ZIndex = 2,
            ClassName = v673,
            Tint = v674,
            TrimTint = v674,
            Cord = v675 and v675:GetAttribute("GuildCord") or false
        });
        BannerLook.Sigil(Body.Sigil, v672, v673);

        if v674 then
            Body.Sigil.ImageColor3 = v674;
        end;
    else
        local Cloth = Body.Cloth;

        if p670.Faded then
            v671 = v671:Lerp(Color3.fromRGB(70, 68, 66), 0.55) or v671;
        end;

        Cloth.ImageColor3 = v671;
    end;

    Body.Numeral.Text = Entry.Side == "Foe" and (p669.FoeIndex[Entry.Character] or "") or "";
    local Acting = p670.Acting;
    local v676;

    if Acting then
        v676 = Entry.Timed == true;
    else
        v676 = Acting;
    end;

    local v677;

    if Acting then
        v677 = not v676;
    else
        v677 = Acting;
    end;

    Body.Acting.Visible = v677;
    Body.Seconds.Visible = false;
    Body.Numeral.Position = UDim2.fromOffset(0, Acting and 60 or 58);

    if not Acting then
        Body.Shield.Visible = false;
    end;

    p670.AppliedAlpha = -1;
end;

function u19.SetBannerAlpha(p678, p679, p680) -- Line: 3535
    local Body = p679.Body;
    local v681 = 1 - p680;

    for _, v in { "Cloth", "Trim", "Disc", "Ring", "Shield", "Sigil" } do
        Body[v].ImageTransparency = v681;
    end;

    Body.Look.BannerCloth.ImageTransparency = v681;
    Body.Look.BannerTrim.ImageTransparency = v681;
    Body.Look.BannerTrimGlow:SetAttribute("Alpha", p680);

    if not Body.Look.BannerTrimGlow:FindFirstChild("Band") then
        Body.Look.BannerTrimGlow.ImageTransparency = v681;
    end;

    Body.Portrait.ImageTransparency = v681;

    for _, v in { "Numeral", "Seconds", "Acting" } do
        Body[v].TextTransparency = v681;
        Body[v].UIStroke.Transparency = v681;
    end;

    p679.AppliedAlpha = p680;
end;

function u19.QueueIcon(p682, p683) -- Line: 3555
    -- upvalues: ReplicatedStorage (copy), ItemGlyphs (copy), BestiaryData (copy)
    local ActionData = require(ReplicatedStorage.Data.ActionData);
    local v684 = p683.Type == "Action" and p683.Selection or p683.Type;
    local v685;

    if p683.Type == "Action" then
        v685 = ActionData[v684];
    else
        v685 = false;
    end;

    if p683.Type ~= "Item" then
        local v686;

        if v685 then
            local v687 = v685.Image and (tostring(v685.Image) or "") or "";
            v686 = v687 == "" and (BestiaryData.Icons[v684] or "") or v687;

            if v686 ~= "" and not v686:find("rbxasset") then
                v686 = "rbxassetid://" .. v686;
            end;
        else
            local v688 = p682.MainUI.UI.Game.Deck.CommandsCard.Commands:FindFirstChild((tostring(v684)));
            v686 = v688 and v688.Icon.Image or "";
        end;

        return v686, v685, v684;
    end;

    local v689 = require(ReplicatedStorage.Data.ItemsData)[p683.Item];
    local v690 = ActionData[p683.Selection];
    local v691 = v689 and (v689.Name or "Item") or "Item";
    local v692 = ItemGlyphs.IsArt(v689) and (v689.ItemImage_ or "") or "";

    if v692 == "" and (v690 and v690.Image) then
        v692 = tostring(v690.Image);
    end;

    if v692 == "" and v689 then
        v692 = ItemGlyphs.For(v689);
    end;

    if v692 ~= "" and not v692:find("rbxasset") then
        v692 = "rbxassetid://" .. v692;
    end;

    return v692, v690 and ({
        Name = v691,
        AllyTarget = v690.AllyTarget,
        SelfCast = not v690.ItemTarget,
        AllTargets = v690.AllTargets,
        FallenTarget = v690.FallenTarget
    } or nil) or nil, v691;
end;

function u19.QueueMarksDirty(u693) -- Line: 3591
    if u693.QueueMarksPending then
        return;
    end;

    u693.QueueMarksPending = true;
    task.defer(function() -- Line: 3594
        -- upvalues: u693 (copy)
        u693.QueueMarksPending = false;
        u693:RefreshQueueMarks();
    end);
end;

function u19.RefreshQueueMarks(p694) -- Line: 3600
    -- upvalues: Players (copy), HttpService (copy), LocalPlayer (copy), u3 (copy), Storage (copy)
    local v695 = {};

    for _, v in Players:GetPlayers() do
        local Character = v.Character;
        local v696 = Character and ((Character:GetAttribute("Health") or 0) > 0 and Character:GetAttribute("QueuedMove")) or nil;

        if v696 then
            local success, result = pcall(HttpService.JSONDecode, HttpService, v696);

            if success and (type(result) == "table" and (result.Type == "Action" and type(result.Target) == "number")) then
                local v697, v698, v699 = p694:QueueIcon(result);

                if v698 and not (v698.AllyTarget or (v698.SelfCast or (v698.AllTargets or v698.FallenTarget))) then
                    local v700 = p694:FindEnemyFromIndex(result.Target);

                    if v700 then
                        v695[v700] = v695[v700] or {};
                        local v701 = v695[v700];
                        local v702 = {
                            Mine = v == LocalPlayer,
                            Image = v697,
                            Name = v698.Name or tostring(v699)
                        };
                        table.insert(v701, v702);
                    end;
                end;
            end;
        end;
    end;

    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in Enemies and Enemies:GetChildren() or {} do
        local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            HumanoidRootPart = HumanoidRootPart:FindFirstChild("OverheadUI");
        end;

        local v703 = HumanoidRootPart and HumanoidRootPart:FindFirstChild("Main") and HumanoidRootPart.Main:FindFirstChild("Queue");

        if v703 then
            for _, child in v703:GetChildren() do
                if child:IsA("Frame") then
                    child:Destroy();
                end;
            end;

            local v704 = v695[v] or {};
            table.sort(v704, function(p705, p706) -- Line: 3631
                return p705.Mine and not p706.Mine;
            end);

            for i, v2 in v704 do
                local v707 = v2.Mine and u3.Self or u3.Party;
                local v708 = Storage.UI.OverheadQueueTemplate:Clone();
                v708.Name = "Queued" .. i;
                v708.LayoutOrder = i;
                v708.Icon.Image = v2.Image;
                v708.Icon.Visible = v2.Image ~= "";
                v708.Mono.Visible = v2.Image == "";
                v708.Mono.Text = p694:GetSkillMonogram(v2.Name);
                v708.Socket.ImageColor3 = v707.Socket;
                v708.Back.ImageColor3 = v707.Back;
                v708.Glow.ImageColor3 = v707.Glow;
                v708.Icon.ImageColor3 = v707.Icon;
                v708.Glow.ImageTransparency = v2.Mine and 0.6 or 1;

                if not v2.Mine then
                    for _, v3 in { v708.Socket, v708.Back, v708.Icon } do
                        v3.ImageTransparency = 0.28;
                    end;

                    v708.Mono.TextTransparency = 0.28;
                end;

                v708.Parent = v703;
            end;

            v703.Visible = #v704 > 0;
        end;
    end;
end;

function u19.StyleBannerQueue(p709, p710, p711, p712) -- Line: 3661
    -- upvalues: HttpService (copy), u3 (copy)
    p709:QueueMarksDirty();

    if not p712 then
        p711.Visible = false;

        return;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p712);

    if not success or type(result) ~= "table" then
        p711.Visible = false;

        return;
    end;

    local v713, v714, v715 = p709:QueueIcon(result);
    local Medal = p711.Medal;
    Medal.Icon.Image = v713;
    Medal.Icon.Visible = v713 ~= "";
    Medal.Mono.Visible = v713 == "";
    Medal.Mono.Text = p709:GetSkillMonogram(v714 and v714.Name or tostring(v715));
    local v716 = p710.Entry.Side == "Self";
    local v717 = v716 and u3.Self or u3.Party;
    Medal.Socket.ImageColor3 = v717.Socket;
    Medal.Back.ImageColor3 = v717.Back;
    Medal.Glow.ImageColor3 = v717.Glow;
    Medal.Icon.ImageColor3 = v717.Icon;
    p711.Cord.BackgroundColor3 = v717.Cord;
    local v718;

    if type(result.Target) == "number" and not (v714 and (v714.AllyTarget or (v714.SelfCast or (v714.AllTargets or v714.FallenTarget)))) then
        local v719 = p709:FindEnemyFromIndex(result.Target);
        v718 = v719 and p709.FoeIndex[v719] or "";
    else
        v718 = "";
    end;

    p711.Tag.Visible = v718 ~= "";
    p711.Tag.Text.Text = v718;
    p710.QueueAt = os.clock();
    p710.QueueMine = v716;
    p711.Visible = true;
end;

function u19.UpdateBannerQueue(p720, p721, p722) -- Line: 3697
    local Queue = p721.Frame:FindFirstChild("Queue");

    if not Queue then
        return;
    end;

    local Character = p721.Entry.Character;
    local v723;

    if p721.QueueHost and not (p721.Removing or (not Character or (Character:GetAttribute("Health") or 0) <= 0)) then
        v723 = Character:GetAttribute("QueuedMove") or nil;
    else
        v723 = nil;
    end;

    if v723 ~= p721.QueueRaw then
        p721.QueueRaw = v723;
        p720:StyleBannerQueue(p721, Queue, v723);
    end;

    if not Queue.Visible then
        return;
    end;

    local Medal = Queue.Medal;
    local v724 = p722 - (p721.QueueAt or p722);
    Medal.Pop.Scale = math.exp(-v724 / 0.1) * 0.55 * math.cos(v724 * 16) + 1;
    local v725 = math.clamp(p721.Alpha / (p721.Faded and 0.5 or 1), 0, 1) * (p721.QueueMine and 1 or 0.72);
    local v726 = 1 - v725;
    Medal.Socket.ImageTransparency = v726;
    Medal.Back.ImageTransparency = v726;
    Medal.Icon.ImageTransparency = v726;
    Medal.Mono.TextTransparency = v726;
    Queue.Cord.BackgroundTransparency = v726;
    Queue.Tag.ImageTransparency = v726;
    Queue.Tag.Text.TextTransparency = v726;
    local v727 = p721.QueueMine and math.sin(p722 * 3.4) * 0.18 + 0.42 or 0.16;
    Medal.Glow.ImageTransparency = 1 - v727 * v725;
end;

function u19.DropBanner(p728, p729, p730) -- Line: 3724
    p730.Removing = true;
    p730.TargetH = 34;
    p730.TargetAlpha = 0;
    p730.Acting = false;
end;

function u19.RefreshTurnOrder(u731) -- Line: 3731
    local TopBar = u731.TopBar;

    if not TopBar then
        return;
    end;

    local Combatants = u731:GetCombatants();
    u731:ApplyFoeNumerals(Combatants);

    if u731.CurrentInitiative ~= TopBar.LastInitiative then
        if TopBar.LastInitiative and (u731.CurrentInitiative and u731.CurrentInitiative <= TopBar.LastInitiative) then
            TopBar.Cycle = TopBar.Cycle + 1;
        end;

        TopBar.LastInitiative = u731.CurrentInitiative;
    end;

    local v732 = #Combatants;

    if v732 == 0 then
        for i, v in TopBar.Banners do
            u731:DropBanner(i, v);
        end;

        TopBar.Acting = nil;
        u731.MainUI.UI.Game.TurnOrder.Divider.Visible = false;

        return;
    end;

    local v733 = 1;

    for i, v in Combatants do
        if v.Initiative == u731.CurrentInitiative then
            v733 = i;
        end;
    end;

    local u734 = {};
    local Attribute = game.ReplicatedStorage.GameFolder:GetAttribute("TurnQueue");

    if type(Attribute) == "string" and Attribute ~= "" then
        local v735 = {};

        for _, v in Combatants do
            v735[v.Initiative] = v;
        end;

        local u736 = {};

        local function v741(p737, p738, p739) -- Line: 3769
            -- upvalues: u731 (copy), u736 (copy), u734 (copy)
            local BannerId = u731:GetBannerId(p737.Character);
            u736[BannerId] = (u736[BannerId] or 0) + 1;
            local v740 = {
                Entry = p737,
                Next = p738,
                Acting = p739,
                Key = `{BannerId}:q{u736[BannerId]}`
            };
            table.insert(u734, v740);
        end;

        v741(Combatants[v733], false, true);
        local v742 = false;

        for _, v in string.split(Attribute, ",") do
            if v == "|" then
                v742 = true;
            else
                local v743 = v735[tonumber(v)];

                if v743 then
                    v741(v743, v742, false);
                end;
            end;
        end;
    else
        for i = 0, v732 do
            local v744 = v733 + i;
            table.insert(u734, {
                Entry = Combatants[(v744 - 1) % v732 + 1],
                Next = v732 < v744,
                Acting = i == 0
            });
            local _ = i;
        end;
    end;

    local v745 = #u734 * 60 + (#u734 - 1) * 12 + 30 - 12;
    local v746 = math.max(v745 + 44, 280) + 140;
    TopBar.TargetWidth = v746;
    local v747 = v746 / 2 - v745 / 2;
    TopBar.Acting = nil;
    local v748 = false;
    local v749 = {};
    local v750 = {};
    local v751 = nil;

    for _, v in u734 do
        if v.Next and not v748 then
            v747 = v747 + 18;
            v751 = v747 - 15;
        end;

        v748 = v.Next;
        local v752 = v.Key or `{u731:GetBannerId(v.Entry.Character)}:{v.Next and TopBar.Cycle + 1 or TopBar.Cycle}`;
        local v753 = v747 + 30 - v746 / 2;
        local v754 = TopBar.Banners[v752];

        if v754 and v754.Removing then
            v754.Removing = false;
        end;

        if not v754 then
            local v755;

            if v.Next then
                v755 = v753 + 24 or v753;
            else
                v755 = v753;
            end;

            v754 = u731:CreateBanner(v752, v.Entry, v.Next, v755);
        end;

        local v756 = u731:BannerFace(v.Entry.Character);

        if v754.Face ~= v756 then
            v754.Face = v756;
            u731:BuildBannerPortrait(v754.Body.Portrait, v756);
        end;

        v754.Entry = v.Entry;
        v754.TargetX = v753;
        v754.Faded = v.Next;
        v754.Acting = v.Acting;
        v754.TargetH = v.Acting and 126 or 90;
        v754.TargetAlpha = v.Next and 0.5 or 1;
        local Side = v.Entry.Side;
        local v757;

        if Side == "Self" or Side == "Party" then
            v757 = not v.Acting and not v750[v.Entry.Character];
        else
            v757 = false;
        end;

        if v757 then
            v750[v.Entry.Character] = true;
        end;

        v754.QueueHost = v757;
        u731:StyleBanner(v754);

        if v.Acting then
            TopBar.Acting = v754;
        end;

        v749[v752] = true;
        v747 = v747 + 72;
    end;

    for i, v in TopBar.Banners do
        if not (v749[i] or v.Removing) then
            u731:DropBanner(i, v);
        end;
    end;

    local Divider = TopBar.Root.Divider;
    Divider.Visible = v751 ~= nil;

    if v751 then
        TopBar.DividerX = v751 - v746 / 2;
        Divider.Label.Text = `R{TopBar.Round + 1}`;
    end;

    u731:SetTopBarCaption();
end;

function u19.SetTopBarCaption(p758) -- Line: 3859
    -- upvalues: u2 (copy)
    local TopBar = p758.TopBar;

    if not TopBar then
        return;
    end;

    local Label = TopBar.Root.Label;
    local Acting = TopBar.Acting;

    if not Acting then
        Label.Text = "";

        return;
    end;

    local Entry = Acting.Entry;

    if TopBar.TimeoutAt and TopBar.TimeoutBanner == Acting then
        Label.Text = "GUARDED";
        Label.TextColor3 = Color3.fromRGB(232, 220, 192);

        return;
    end;

    if Entry.Side == "Self" then
        Label.Text = "YOUR TURN";
        Label.TextColor3 = u2.Self.Frame;

        return;
    end;

    if Entry.Side == "Party" then
        Label.Text = `{string.upper(Entry.Name)}'S TURN`;
        Label.TextColor3 = u2.Party.Frame;

        return;
    end;

    if Entry.Side == "Ally" and Entry.Mine then
        Label.Text = `YOUR {string.upper(Entry.Name)}`;
        Label.TextColor3 = u2.Self.Frame;

        return;
    end;

    if Entry.Side == "Ally" and Entry.Owner then
        Label.Text = `{string.upper(Entry.Owner)}'S {string.upper(Entry.Name)}`;
        Label.TextColor3 = u2.Ally.Frame;

        return;
    end;

    if Entry.Side == "Ally" then
        Label.Text = `{string.upper(Entry.Name)}<font size="11" color="#a8a090">  ALLY</font>`;
        Label.TextColor3 = u2.Ally.Frame;

        return;
    end;

    local v759 = p758.FoeIndex[Entry.Character];
    local v760 = v759 and v759 ~= "" and `{Entry.Name} {v759}` or Entry.Name;
    Label.Text = `{string.upper(v760)}<font size="11" color="#a8a090">  ACTING</font>`;
    Label.TextColor3 = u2.Foe.Frame;
end;

function u19.StartTopBarTurn(p761) -- Line: 3895
    local TopBar = p761.TopBar;

    if not TopBar then
        return;
    end;

    local Acting = TopBar.Acting;
    local os_clock_ret = os.clock();
    TopBar.TimeoutAt = nil;
    TopBar.TimeoutBanner = nil;
    local v762;

    if Acting == nil then
        v762 = false;
    else
        v762 = Acting.Entry.Timed == true;
    end;

    TopBar.Timed = v762;
    TopBar.ChargeAt = TopBar.Timed and os_clock_ret and os_clock_ret or nil;
    local v763 = game.ReplicatedStorage.GameFolder:GetAttribute("TurnLimit") or 20;
    TopBar.Total = v763;
    TopBar.Sync = {
        Remaining = v763,
        Clock = os_clock_ret
    };
    TopBar.LastWhole = v763;
    TopBar.Urgent = 0;

    if Acting then
        Acting.Body.Shield.Visible = false;
    end;

    if TopBar.Timed and (Acting.Entry.Side == "Self" and not p761.Queued or Acting.Entry.Mine) then
        p761:ShowTurnHerald();
    end;

    p761:SetTopBarCaption();
end;

function u19.SetTurnTimer(p764, p765, p766) -- Line: 3918
    local TopBar = p764.TopBar;

    if not TopBar then
        return;
    end;

    TopBar.Total = p766;
    TopBar.Sync = {
        Remaining = math.clamp(p765, 0, p766),
        Clock = os.clock()
    };
end;

function u19.SetupTurnHerald(p767) -- Line: 3925
    local TurnHerald = p767.MainUI.UI.Game:FindFirstChild("TurnHerald");

    if not TurnHerald then
        return;
    end;

    local v768 = {
        Token = 0,
        Turn = nil,
        Root = TurnHerald,
        Base = {}
    };

    for _, descendant in TurnHerald:GetDescendants() do
        if not (descendant:IsDescendantOf(TurnHerald.Templates) or descendant:IsDescendantOf(TurnHerald.Embers)) then
            if descendant:IsA("ImageLabel") then
                v768.Base[descendant] = {
                    ImageTransparency = descendant.ImageTransparency
                };
            elseif descendant:IsA("TextLabel") then
                v768.Base[descendant] = {
                    TextTransparency = descendant.TextTransparency
                };
            elseif descendant:IsA("Frame") and descendant.BackgroundTransparency < 1 then
                v768.Base[descendant] = {
                    BackgroundTransparency = descendant.BackgroundTransparency
                };
            elseif descendant:IsA("UIStroke") then
                v768.Base[descendant] = {
                    Transparency = descendant.Transparency
                };
            end;
        end;
    end;

    TurnHerald.Visible = false;
    p767.Herald = v768;
end;

function u19.ShowTurnHerald(u769) -- Line: 3945
    local Herald = u769.Herald;

    if not Herald then
        return;
    end;

    local Attribute = game.ReplicatedStorage.GameFolder:GetAttribute("Turn");

    if Attribute and Herald.Turn == Attribute then
        return;
    end;

    Herald.Turn = Attribute;
    Herald.Token = Herald.Token + 1;
    local Token = Herald.Token;
    task.spawn(function() -- Line: 3953
        -- upvalues: u769 (copy), Herald (copy), Token (copy)
        local TransitionScreen = u769.MainUI.UI:FindFirstChild("TransitionScreen");
        local v770 = os.clock() + 2.5;

        while TransitionScreen and (TransitionScreen.Visible and os.clock() < v770) do
            task.wait(0.05);
        end;

        if Herald.Token ~= Token or (u769.TurnOver or (not u769.MainUI.UI.Game.Visible or u769:PhaseHidesDeck())) then
            return;
        end;

        u769:PlayTurnHerald(Token);
    end);
end;

function u19.PlayTurnHerald(u771, u772) -- Line: 3964
    -- upvalues: SettingsData (copy), LocalPlayer (copy), AmbienceHandler (copy), TweenService (copy)
    local Herald = u771.Herald;
    local Root = Herald.Root;
    local Band = Root.Band;
    local Rails = Root.Rails;
    local Title = Root.Title;
    local Flash = Root.Flash;
    local TopBar = u771.TopBar;
    Root.Eyebrow.Text = `ROUND {TopBar and TopBar.Round or 1}`;

    for i, v in Herald.Base do
        local v773 = i;

        for i2, v2 in v do
            v773[i2] = v2;
        end;
    end;

    Band.Size = UDim2.new(1, 0, 0, 0);
    Rails.Size = UDim2.new(0, 0, 1, 0);
    Title.Position = UDim2.new(0.5, 0, 0.5, 10);
    Title.TextTransparency = 1;
    Title.UIStroke.Transparency = 1;
    Title.Pop.Scale = 1.7;
    Root.Eyebrow.TextTransparency = 1;
    Root.Aura.ImageTransparency = 1;
    Flash.ImageTransparency = 1;
    Root.Visible = true;

    if SettingsData.Get(LocalPlayer, "TurnAlert") ~= "Off" then
        AmbienceHandler:PlaySound("YourTurn", true);
    end;

    TweenService:Create(Rails, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(1, 1)
    }):Play();
    TweenService:Create(Band, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, 0, 0, 96)
    }):Play();
    task.delay(0.06, function() -- Line: 3993
        -- upvalues: Herald (copy), u772 (copy), TweenService (ref), Title (copy), Flash (copy), SettingsData (ref), LocalPlayer (ref), Root (copy), u771 (copy)
        if Herald.Token ~= u772 then
            return;
        end;

        TweenService:Create(Title.Pop, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
        TweenService:Create(Title, TweenInfo.new(0.14), {
            TextTransparency = 0
        }):Play();
        TweenService:Create(Title.UIStroke, TweenInfo.new(0.14), {
            Transparency = 0
        }):Play();
        Flash.ImageTransparency = SettingsData.Get(LocalPlayer, "Flashes") == "Reduced" and 0.6 or 0.1;
        Flash.Size = UDim2.fromOffset(360, 110);
        TweenService:Create(Flash, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 1,
            Size = UDim2.fromOffset(640, 190)
        }):Play();
        TweenService:Create(Root.Aura, TweenInfo.new(0.4), {
            ImageTransparency = Herald.Base[Root.Aura].ImageTransparency
        }):Play();
        u771:SpawnHeraldEmbers();
    end);
    task.delay(0.2, function() -- Line: 4004
        -- upvalues: Herald (copy), u772 (copy), TweenService (ref), Root (copy)
        if Herald.Token ~= u772 then
            return;
        end;

        TweenService:Create(Root.Eyebrow, TweenInfo.new(0.3), {
            TextTransparency = 0
        }):Play();
    end);
    task.delay(0.3, function() -- Line: 4008
        -- upvalues: Herald (copy), u772 (copy), u771 (copy)
        if Herald.Token ~= u772 then
            return;
        end;

        u771:WakeDeck();
    end);
    task.delay(1.5, function() -- Line: 4012
        -- upvalues: Herald (copy), u772 (copy), u771 (copy)
        if Herald.Token ~= u772 then
            return;
        end;

        u771:HideTurnHerald(false);
    end);
end;

function u19.HideTurnHerald(p774, p775) -- Line: 4018
    -- upvalues: TweenService (copy)
    local Herald = p774.Herald;

    if not Herald then
        return;
    end;

    Herald.Token = Herald.Token + 1;
    local Root = Herald.Root;

    if not Root.Visible then
        return;
    end;

    local Token = Herald.Token;
    local v776 = p775 and 0.15 or 0.35;
    local TweenInfo_new_ret5 = TweenInfo.new(v776, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

    for i, v in Herald.Base do
        local v777 = {};

        for i2 in v do
            v777[i2] = 1;
        end;

        TweenService:Create(i, TweenInfo_new_ret5, v777):Play();
    end;

    TweenService:Create(Root.Title, TweenInfo_new_ret5, {
        Position = UDim2.new(0.5, 0, 0.5, -4)
    }):Play();
    TweenService:Create(Root.Band, TweenInfo_new_ret5, {
        Size = UDim2.new(1, 0, 0, 40)
    }):Play();
    task.delay(v776, function() -- Line: 4036
        -- upvalues: Herald (copy), Token (copy), Root (copy)
        if Herald.Token == Token then
            Root.Visible = false;
        end;
    end);
end;

function u19.SpawnHeraldEmbers(p778) -- Line: 4043
    -- upvalues: TweenService (copy)
    local Root = p778.Herald.Root;
    local Ember = Root.Templates.Ember;
    local Random_new_ret = Random.new();
    local v779 = 48 / Root.Size.Y.Offset;

    for i = 1, 22 do
        local u780 = Ember:Clone();
        local v781 = Random_new_ret:NextNumber() < 0.55 and 0.5 - v779 or 0.5 + v779;
        u780.Position = UDim2.fromScale(Random_new_ret:NextNumber(0.2, 0.8), v781);
        u780.Parent = Root.Embers;
        local v782 = Random_new_ret:NextNumber(0.6, 1.2);
        local TweenInfo_new_ret5 = TweenInfo.new(v782, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        TweenService:Create(u780, TweenInfo_new_ret5, {
            BackgroundTransparency = 1,
            Position = u780.Position + UDim2.fromOffset(Random_new_ret:NextNumber(-30, 30), -Random_new_ret:NextNumber(30, 80))
        }):Play();
        TweenService:Create(u780.Glow, TweenInfo_new_ret5, {
            ImageTransparency = 1
        }):Play();
        task.delay(v782, function() -- Line: 4057
            -- upvalues: u780 (copy)
            u780:Destroy();
        end);
        local _ = i;
    end;
end;

local u783 = { "SkillsCard", "CommandsCard", "Back", "Tile", "Shade", "Ornament", "Panel" };
local u784 = { "LightWasVisible", "CrownWasVisible" };

local function phaseHold(p785) -- Line: 4066
    -- upvalues: u784 (copy)
    for _, v in u784 do
        if p785:GetAttribute(v) ~= nil then
            return v;
        end;
    end;

    return nil;
end;

local function reveal(p786, p787) -- Line: 4075
    -- upvalues: u784 (copy)
    local v788 = nil;

    for _, v in u784 do
        if p786:GetAttribute(v) ~= nil then
            v788 = v;
            break;
        end;
    end;

    if v788 then
        p786:SetAttribute(v788, p787);

        return;
    end;

    p786.Visible = p787;
end;

local u789 = { "LightWasVisible", "CrownWasVisible", "WellWasVisible" };
local u790 = { { "Game", "Party" }, { "Game", "EncounterNote" }, { "BountyTracker" }, { "PickupFeed" } };

function u19.InRealTimePhase(p791) -- Line: 4087
    -- upvalues: u789 (copy)
    local Deck = p791.MainUI.UI.Game:FindFirstChild("Deck");

    if Deck then
        Deck = Deck:FindFirstChild("SkillsCard");
    end;

    if not Deck then
        return false;
    end;

    for _, v in u789 do
        if Deck:GetAttribute(v) ~= nil then
            return true;
        end;
    end;

    return false;
end;

function u19.PhaseHudMode(p792) -- Line: 4099
    -- upvalues: LocalPlayer (copy), ScreenScale (copy)
    local Attribute = LocalPlayer:GetAttribute("SettingPhaseHud");

    return Attribute ~= "Full" and (Attribute ~= "Minimal" and Attribute ~= "Hidden") and (ScreenScale.IsTouch() and "Minimal" or "Full") or Attribute;
end;

function u19.PhaseHudNodes(p793, p794) -- Line: 4107
    -- upvalues: u790 (copy)
    local v795 = {};

    if p794 ~= "Minimal" and p794 ~= "Hidden" then
        return v795;
    end;

    local UI = p793.MainUI.UI;

    for _, v in u790 do
        local v796 = UI;

        for _, v2 in v do
            if UI then
                UI = UI:FindFirstChild(v2);
            end;
        end;

        if UI and UI:IsA("GuiObject") then
            table.insert(v795, UI);
            UI = v796;
        else
            UI = v796;
        end;
    end;

    if p794 == "Hidden" then
        local Deck = UI.Game:FindFirstChild("Deck");

        if Deck then
            Deck = Deck:FindFirstChild("Vitals");
        end;

        if Deck then
            for _, child in Deck:GetChildren() do
                if child:IsA("GuiObject") and child.Name ~= "BossBar" then
                    table.insert(v795, child);
                end;
            end;
        end;
    end;

    return v795;
end;

function u19.RefreshPhaseHud(p797) -- Line: 4136
    local PhaseHudHeld = p797.PhaseHudHeld;
    local v798 = {};

    if p797:InRealTimePhase() then
        for _, v in p797:PhaseHudNodes(p797:PhaseHudMode()) do
            v798[v] = true;
        end;
    end;

    local PhaseHudSignals = p797.PhaseHudSignals;

    for i, v in PhaseHudHeld do
        if not v798[i] then
            PhaseHudHeld[i] = nil;

            if PhaseHudSignals[i] then
                PhaseHudSignals[i]:Disconnect();
                PhaseHudSignals[i] = nil;
            end;

            if i.Parent then
                i.Visible = v;
            end;
        end;
    end;

    for i in v798 do
        if PhaseHudHeld[i] == nil then
            PhaseHudHeld[i] = i.Visible;
            PhaseHudSignals[i] = i:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 4160
                -- upvalues: PhaseHudHeld (copy), i (copy)
                if PhaseHudHeld[i] ~= nil and i.Visible then
                    PhaseHudHeld[i] = true;
                    i.Visible = false;
                end;
            end);
        elseif i.Visible then
            PhaseHudHeld[i] = true;
        end;

        i.Visible = false;
    end;
end;

function u19.WatchPhaseHud(u799) -- Line: 4173
    -- upvalues: LocalPlayer (copy)
    u799.PhaseHudHeld = {};
    u799.PhaseHudSignals = {};
    LocalPlayer:GetAttributeChangedSignal("SettingPhaseHud"):Connect(function() -- Line: 4176
        -- upvalues: u799 (copy)
        pcall(u799.RefreshPhaseHud, u799);
    end);
    task.spawn(function() -- Line: 4179
        -- upvalues: u799 (copy)
        while true do
            local v800, v801;

            repeat
                task.wait(0.25);
                v800, v801 = pcall(u799.RefreshPhaseHud, u799);
            until not v800;

            warn("[PhaseHud] " .. tostring(v801));
            task.wait(5);
        end;
    end);
end;

function u19.PhaseHidesDeck(p802) -- Line: 4191
    -- upvalues: u784 (copy)
    local Deck = p802.MainUI.UI.Game:FindFirstChild("Deck");

    if Deck then
        Deck = Deck:FindFirstChild("SkillsCard");
    end;

    local v803;

    if Deck == nil then
        v803 = false;
    else
        local v804 = nil;

        for _, v in u784 do
            if Deck:GetAttribute(v) ~= nil then
                v804 = v;
                break;
            end;
        end;

        v803 = v804 ~= nil;
    end;

    return v803;
end;

function u19.RestoreDeckFrame(p805) -- Line: 4197
    -- upvalues: u783 (copy), u784 (copy)
    local Game = p805.MainUI.UI.Game;
    local Deck = Game:FindFirstChild("Deck");

    if not Deck then
        return;
    end;

    for _, v in u783 do
        local v806 = Deck:FindFirstChild(v);

        if v806 and v806:IsA("GuiObject") then
            local v807 = nil;

            for _, v2 in u784 do
                if v806:GetAttribute(v2) ~= nil then
                    v807 = v2;
                    break;
                end;
            end;

            if v807 then
                v806:SetAttribute(v807, true);
            else
                v806.Visible = true;
            end;

            v806:SetAttribute("WellWasVisible", nil);
        end;
    end;

    for _, descendant in Game:GetDescendants() do
        if descendant:IsA("GuiObject") and descendant:GetAttribute("WellWasVisible") ~= nil then
            local Attribute = descendant:GetAttribute("WellWasVisible");
            local v808 = descendant;
            local v809 = nil;

            for _, v in u784 do
                if v808:GetAttribute(v) ~= nil then
                    v809 = v;
                    break;
                end;
            end;

            if v809 then
                v808:SetAttribute(v809, Attribute);
            else
                v808.Visible = Attribute;
            end;

            v808:SetAttribute("WellWasVisible", nil);
        end;
    end;
end;

function u19.WakeDeck(p810) -- Line: 4216
    -- upvalues: TweenService (copy)
    local Deck = p810.MainUI.UI.Game:FindFirstChild("Deck");

    if not Deck then
        return;
    end;

    p810:RestoreDeckFrame();
    local v811 = {};

    for _, v in { Deck.SkillsCard.Skills, Deck.CommandsCard.Commands } do
        for _, child in v:GetChildren() do
            local Lock = child:FindFirstChild("Lock");

            if child:IsA("GuiObject") and (child.Visible and (child:FindFirstChild("Wake") and not (Lock and Lock.Visible))) then
                table.insert(v811, child);
            end;
        end;
    end;

    table.sort(v811, function(p812, p813) -- Line: 4229
        return p812.AbsolutePosition.X < p813.AbsolutePosition.X;
    end);

    for i, v in v811 do
        task.delay((i - 1) * 0.04, function() -- Line: 4233
            -- upvalues: v (copy), TweenService (ref)
            local Wake = v:FindFirstChild("Wake");

            if not Wake then
                return;
            end;

            Wake.BackgroundTransparency = 0.2;
            Wake.UIGradient.Offset = Vector2.new(-1, 0);
            TweenService:Create(Wake.UIGradient, TweenInfo.new(0.42, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Offset = Vector2.new(1, 0)
            }):Play();
            TweenService:Create(Wake, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                BackgroundTransparency = 1
            }):Play();
        end);
    end;
end;

function u19.OnTurnTimedOut(p814) -- Line: 4244
    -- upvalues: AmbienceHandler (copy)
    local TopBar = p814.TopBar;
    local GameFolder = game.ReplicatedStorage.GameFolder;
    local Attribute = GameFolder:GetAttribute("TimedOut");

    if not (TopBar and (Attribute and Attribute == GameFolder:GetAttribute("Turn"))) then
        return;
    end;

    local Acting = TopBar.Acting;

    if not Acting or Acting.Entry.Side == "Foe" then
        return;
    end;

    if Acting.Entry.Side == "Ally" then
        if Acting.Entry.Mine then
            p814:FinishTurn();
        end;

        return;
    end;

    TopBar.TimeoutAt = os.clock();
    TopBar.TimeoutBanner = Acting;
    Acting.AngVel = Acting.AngVel + 26;
    Acting.Body.Seconds.Visible = false;
    Acting.Body.Shield.Visible = true;

    if Acting.Entry.Side == "Self" then
        AmbienceHandler:PlaySound("TurnGuard", true);
        p814:FinishTurn();
    end;

    p814:SetTopBarCaption();
end;

function u19.SetTimerFill(p815, p816, p817) -- Line: 4269
    -- upvalues: u5 (copy)
    local TopBar = p815.TopBar;
    local v818 = u5[p816] or u5.Self;
    local v819 = `{p816}:{math.round(p817 * 20)}`;

    if TopBar.FillKind == v819 then
        return;
    end;

    TopBar.FillKind = v819;
    local v820 = {};

    for i, v in { 0, 0.4, 0.75, 1 } do
        table.insert(v820, ColorSequenceKeypoint.new(v, v818[i]:Lerp(u5.Urgent[i], p817)));
    end;

    TopBar.Root.Channel.Fill.Tint.Color = ColorSequence.new(v820);
end;

function u19.UpdateTopBar(p821, p822) -- Line: 4282
    -- upvalues: AmbienceHandler (copy), u2 (copy)
    local TopBar = p821.TopBar;
    local Root = TopBar.Root;
    local os_clock_ret = os.clock();
    TopBar.Width = TopBar.Width + (TopBar.TargetWidth - TopBar.Width) * (1 - math.exp(-p822 * 10));
    Root.Size = UDim2.fromOffset(math.round(TopBar.Width), 215);
    local v823 = TopBar.Width - 144;
    local Acting = TopBar.Acting;
    local Timed = TopBar.Timed;

    if Timed then
        if Acting == nil then
            Timed = false;
        else
            Timed = not TopBar.TimeoutAt and game.ReplicatedStorage.GameFolder:GetAttribute("SoloRun") == true;
        end;
    end;

    local Timed2 = TopBar.Timed;

    if Timed2 then
        if Acting == nil then
            Timed2 = false;
        else
            Timed2 = not TopBar.TimeoutAt and not Timed;
        end;
    end;

    local v824 = not (Timed2 and TopBar.Sync) and 0 or math.max(TopBar.Sync.Remaining - (os_clock_ret - TopBar.Sync.Clock), TopBar.Sync.Remaining - 1, 0);
    local v825;

    if (Timed2 or Timed) and TopBar.ChargeAt then
        local v826 = (os_clock_ret - TopBar.ChargeAt) / 0.45;
        v825 = v826 < 1 and 1 - (1 - v826) ^ 3 or (Timed and 1 or math.clamp(v824 / (TopBar.Total or 20), 0, 1));
    else
        v825 = 0;
    end;

    local math_ceil_ret = math.ceil(v824 - 0.001);

    if Timed2 and math_ceil_ret ~= TopBar.LastWhole then
        TopBar.LastWhole = math_ceil_ret;
        TopBar.TickAt = os_clock_ret;

        if math_ceil_ret <= 5 and (math_ceil_ret > 0 and (Acting.Entry.Side == "Self" or Acting.Entry.Mine)) then
            AmbienceHandler:PlaySound("TurnTick", true);
        end;
    end;

    TopBar.Urgent = TopBar.Urgent + ((Timed2 and (v824 <= 5 and v824 > 0) and 1 or 0) - TopBar.Urgent) * (1 - math.exp(-p822 * 12));
    local Urgent = TopBar.Urgent;
    local v827 = os_clock_ret - TopBar.TickAt;
    local math_exp_ret = math.exp(-v827 / 0.25);
    p821:SetTimerFill(Acting and not Acting.Entry.Mine and (Acting.Entry.Side == "Party" and "Party" or (Acting.Entry.Side == "Ally" and "Ally" or "Self")) or "Self", Urgent);
    local Channel = Root.Channel;
    local math_max_ret = math.max(v823 * v825, 0);
    Channel.Fill.Size = UDim2.fromOffset(math_max_ret, 20);
    Channel.Shine.Size = UDim2.fromOffset(math_max_ret, 1);
    local v828;

    if Timed2 then
        v828 = math_max_ret > 1;
    else
        v828 = Timed2;
    end;

    Channel.Head.ImageTransparency = v828 and (math.sin(os_clock_ret * 37) * 0.1 * math.sin(os_clock_ret * 23) + 0.15 or 1) or 1;
    Channel.Head.ImageColor3 = Color3.fromRGB(215, 190, 255):Lerp(Color3.fromRGB(255, 140, 90), Urgent);
    Channel.Head.Position = UDim2.fromOffset(math_max_ret + 8, 11);
    Channel.Edge.Visible = v828;
    Channel.Edge.Position = UDim2.fromOffset(math_max_ret + 8, 1);
    Channel.Urgent.BackgroundTransparency = 1 - Urgent * (math.exp(-v827 / 0.22) * 0.6 + 0.2);
    local v829 = (not TopBar.ChargeAt or os_clock_ret - TopBar.ChargeAt < 0.45) and 0 or math.exp(-(os_clock_ret - TopBar.ChargeAt - 0.45) / 0.12) * 0.85;

    if TopBar.TimeoutAt then
        local math_exp_ret2 = math.exp(-(os_clock_ret - TopBar.TimeoutAt) / 0.18);
        v829 = math.max(v829, math_exp_ret2);
        Channel.Flash.BackgroundColor3 = Color3.fromRGB(255, 138, 112);
    else
        Channel.Flash.BackgroundColor3 = Color3.new(1, 1, 1);
    end;

    Channel.Flash.BackgroundTransparency = 1 - v829;
    TopBar.SparkClock = TopBar.SparkClock + p822;
    local v830;

    if Timed2 then
        v830 = TopBar.ChargeAt;

        if v830 then
            if os_clock_ret - TopBar.ChargeAt > 0.45 then
                if math_max_ret > 2 then
                    v830 = true;
                else
                    v830 = false;
                end;
            else
                v830 = false;
            end;
        end;
    else
        v830 = Timed2;
    end;

    while true do
        if not v830 or TopBar.SparkClock < 0.055 then
            if not v830 then
                TopBar.SparkClock = 0;
            end;

            for _, v in TopBar.Sparks do
                if v.Age < v.Life then
                    v.Age = v.Age + p822;
                    v.X = v.X + v.VX * p822;
                    v.Y = v.Y + v.VY * p822;
                    local v831 = v.Age / v.Life;
                    v.Frame.Visible = v831 < 1;
                    v.Frame.Position = UDim2.fromOffset(v.X, v.Y);
                    v.Frame.BackgroundTransparency = v831;

                    if Urgent > 0.5 then
                        v.Frame.BackgroundColor3 = v831 < 0.5 and Color3.fromRGB(255, 210, 122) or Color3.fromRGB(255, 90, 60);
                    else
                        v.Frame.BackgroundColor3 = v831 < 0.5 and Color3.new(1, 1, 1) or Color3.fromRGB(200, 170, 255);
                    end;
                else
                    v.Frame.Visible = false;
                end;
            end;

            local v832 = Color3.fromRGB(200, 170, 255):Lerp(Color3.fromRGB(255, 96, 76), Urgent);
            Root.GemL.ImageColor3 = v832;
            Root.GemR.ImageColor3 = v832;
            local v833 = Urgent * (math.exp(-v827 / 0.3) * 0.55 + 0.45);

            if TopBar.TimeoutAt then
                local math_exp_ret2 = math.exp(-(os_clock_ret - TopBar.TimeoutAt) / 0.6);
                v833 = math.max(v833, math_exp_ret2);
            end;

            Root.GemGlowL.ImageTransparency = 1 - v833;
            Root.GemGlowR.ImageTransparency = 1 - v833;

            for _, v in { "ChainL", "ChainR" } do
                Root[v].Drop.ImageColor3 = v832;
                Root[v].DropGlow.ImageTransparency = 1 - v833;
            end;

            for i, v in TopBar.Banners do
                local v834 = (v.TargetX - v.X) * 70 - v.VX * 2 * 8.366600265340756;
                v.VX = v.VX + v834 * p822;
                v.X = v.X + v.VX * p822;
                v.AngVel = v.AngVel + (-71.94941608394141 * v.Angle - 3.392920065876977 * v.AngVel - 0.3 * v834) * p822;
                v.Angle = v.Angle + v.AngVel * p822;
                v.VH = v.VH + ((v.TargetH - v.H) * 120 - v.VH * 2 * 0.65 * 10.954451150103322) * p822;
                v.H = math.max(v.H + v.VH * p822, 32);
                v.Alpha = v.Alpha + (v.TargetAlpha - v.Alpha) * (1 - math.exp(-p822 * 8));
                local v835 = (v ~= Acting or not (Timed2 and (math_ceil_ret <= 3 and (math_ceil_ret > 0 and Acting.Entry.Timed)))) and 0 or math.sin(v827 * 70) * 2.2 * math.exp(-v827 / 0.12);
                local Frame = v.Frame;
                Frame.Position = UDim2.new(0.5, v.X + v835, 0, 54);
                Frame.Size = UDim2.fromOffset(60, v.H * 2);
                Frame.Rotation = v.Angle + math.sin(os_clock_ret * 1.1 + v.Phase) * 0.45;
                local Body = v.Body;

                if math.abs(v.Alpha - v.AppliedAlpha) > 0.004 then
                    p821:SetBannerAlpha(v, v.Alpha);
                end;

                p821:UpdateBannerQueue(v, os_clock_ret);

                if v == Acting then
                    local Seconds = Body.Seconds;
                    local v836 = Timed2 and TopBar.ChargeAt and os_clock_ret - TopBar.ChargeAt >= 0.45;
                    Seconds.Visible = v836 and true or false;

                    if v836 then
                        local math_max_ret2 = math.max(math_ceil_ret, 0);
                        Seconds.Text = tostring(math_max_ret2);
                        Seconds.TextColor3 = Urgent > 0.5 and Color3.fromRGB(255, 138, 128) or Color3.new(1, 1, 1);
                        local v837 = math.exp(-(os_clock_ret - TopBar.ChargeAt - 0.45) / 0.09) * 0.45;
                        Seconds.Pop.Scale = v837 + 1 + (Urgent > 0.5 and 0.32 or 0.1) * math.exp(-v827 / 0.09);
                    end;

                    if TopBar.TimeoutAt and TopBar.TimeoutBanner == v then
                        local math_clamp_ret = math.clamp((os_clock_ret - TopBar.TimeoutAt) / 0.28, 0, 1);
                        Body.Shield.Pop.Scale = ((math_clamp_ret - 1) ^ 3 * 2.9 + 1 + (math_clamp_ret - 1) ^ 2 * 1.9) * -0.8999999999999999 + 1.9;
                        Body.Shield.ImageTransparency = 1 - math_clamp_ret * v.Alpha;
                    end;

                    Root.Label.Position = UDim2.new(0.5, v.X, 0, 54 + v.H + 4);
                    Root.Label.TextTransparency = 1 - math.clamp(v.Alpha, 0, 1);
                    Root.Glow.ImageColor3 = (Acting.Entry.Side == "Foe" and u2.Foe.Frame or Acting.Entry.Side == "Party" and u2.Party.Frame or (Acting.Entry.Side == "Ally" and not Acting.Entry.Mine and u2.Ally.Frame or u2.Self.Frame)):Lerp(Color3.fromRGB(255, 90, 72), Urgent);
                    Root.Glow.Position = UDim2.new(0.5, v.X, 0, 114);
                    Root.Glow.ImageTransparency = 1 - (0.3 + Urgent * 0.25 * math_exp_ret) * v.Alpha;
                end;

                if v.Removing and v.Alpha < 0.02 then
                    Frame:Destroy();
                    TopBar.Banners[i] = nil;
                end;
            end;

            if not Acting then
                Root.Glow.ImageTransparency = 1;
                Root.Label.Text = "";
            end;

            if TopBar.DividerX then
                local Divider = Root.Divider;
                local Offset = Divider.Position.X.Offset;
                Divider.Position = UDim2.new(0.5, Offset + (TopBar.DividerX - Offset) * (1 - math.exp(-p822 * 9)), 0, 54);
            end;

            return;
        end;

        TopBar.SparkClock = TopBar.SparkClock - 0.055;

        for _, v in TopBar.Sparks do
            if v.Age >= v.Life then
                v.Age = 0;
                v.X = math_max_ret + 8;
                v.Y = 11 + (math.random() - 0.5) * 8;
                v.VX = -(22 + math.random() * 40) * (Urgent > 0.5 and 1.4 or 1);
                v.VY = (math.random() - 0.5) * 34;
                local v838 = math.random() > 0.7 and 3 or 2;
                v.Frame.Size = UDim2.fromOffset(v838, v838);
                break;
            end;
        end;
    end;
end;

function u19.BuildCombatCard(u839, u840, u841, p842, u843) -- Line: 4465
    -- upvalues: Storage (copy), u2 (copy), script_OreHide (copy), script_WickerHud (copy), FunctionUtils (copy)
    local Game = u839.MainUI.UI.Game;
    local v844 = u841 == "Foe" and Game.Foes or Game.Party;
    local v845 = u841 == "Foe" and Storage.UI.FoeCardTemplate or Storage.UI.PartyCardTemplate;

    if u841 == "Foe" and (u840:GetAttribute("OreHide") and Storage.UI:FindFirstChild("FoeCardOreTemplate")) then
        v845 = Storage.UI.FoeCardOreTemplate;
    end;

    local u846 = v845:Clone();
    local v847 = u841 == "Foe" and "CombatCardFoe" .. u843 or ((u841 == "Ally" and true or u841 == "Objective") and "CombatCardAlly" .. u843 or "CombatCardParty" .. p842);
    local v848 = u2[u841] or u2.Party;
    u846.Name = p842;

    if u841 == "Foe" then
        u846:SetAttribute("FoeOrder", u843);
    end;

    u846.LayoutOrder = (u840:GetAttribute("Initiative") or 0) + (u841 == "Ally" and 100 or (u841 == "Objective" and (200 + (u843 or 0) or 0) or 0));

    if u841 == "Objective" then
        u839:FitCompactCard(u846);
    end;

    u846.Header.NameLabel.Text = p842;
    u846.Header.NameLabel.TextColor3 = v848.Name;
    u846.Header.BackgroundColor3 = v848.Header;
    local Wash = u846.Back:FindFirstChild("Wash");

    if Wash then
        Wash.BackgroundColor3 = v848.Header;
    end;

    u846.Gems.ImageColor3 = v848.Frame;
    u839:RefreshCardTag(u840, u846, u841);
    u839:BindMercSocket(u840, u846, v847);
    u846.Parent = v844;
    u839.CombatCards[u840] = u846;
    u839:RefreshBaneMark(u840, u846);
    u839.CardRatios[u840] = nil;
    u839:RefreshCombatCard(u840);
    u839:RenderStatus(u846, u840);
    u839:RenderOverheadStatus(u840);
    u839:FitCombatCard(u846);
    script_OreHide.Bind(u839, u846, u840, v847);
    script_WickerHud.Bind(u839, u840, u846, u841, v847);

    for _, v in { "Health", "MaxHealth", "Mana", "MaxMana", "ManaLabel", "Level", "Rage", "RageCap", "RoundsCap", "MistCap", "BloodDebt" } do
        FunctionUtils:SetupConnect(u839, v847 .. v, u840:GetAttributeChangedSignal(v):Connect(function() -- Line: 4507
            -- upvalues: u839 (copy), u840 (copy)
            u839:RefreshCombatCard(u840);
        end));
    end;

    FunctionUtils:SetupConnect(u839, v847 .. "Tag", u840:GetAttributeChangedSignal("Tag"):Connect(function() -- Line: 4511
        -- upvalues: u839 (copy), u840 (copy), u846 (copy), u841 (copy)
        u839:RefreshCardTag(u840, u846, u841);
    end));
    FunctionUtils:SetupConnect(u839, v847 .. "DreadAffix", u840:GetAttributeChangedSignal("DreadAffix"):Connect(function() -- Line: 4514
        -- upvalues: u839 (copy), u840 (copy), u846 (copy), u841 (copy)
        u839:RefreshCardTag(u840, u846, u841);
    end));
    FunctionUtils:SetupConnect(u839, v847 .. "SoulForce", u840:GetAttributeChangedSignal("SoulForce"):Connect(function() -- Line: 4517
        -- upvalues: u839 (copy), u840 (copy)
        u839:RefreshCombatCard(u840);
    end));
    FunctionUtils:SetupConnect(u839, v847 .. "SoulForceMax", u840:GetAttributeChangedSignal("SoulForceMax"):Connect(function() -- Line: 4520
        -- upvalues: u839 (copy), u840 (copy)
        u839:RefreshCombatCard(u840);
    end));
    FunctionUtils:SetupConnect(u839, v847 .. "Effects", u840:GetAttributeChangedSignal("Effects"):Connect(function() -- Line: 4523
        -- upvalues: u839 (copy), u846 (copy), u840 (copy)
        u839:RenderStatus(u846, u840);
        u839:RenderOverheadStatus(u840);
        u839:FitCombatCard(u846);
        u839:RefreshCardWard(u840);

        if u846:FindFirstChild("Rage") then
            u839.RageGauge:Refresh(u846.Rage);
        end;
    end));
    u846.Activated:Connect(function() -- Line: 4533
        -- upvalues: u839 (copy), u841 (copy), u843 (copy), u840 (copy)
        if u839:InRunPhase() then
            return;
        end;

        if u841 == "Foe" and u839:TargetFoe(u843) then
            return;
        end;

        if u841 ~= "Foe" and u839:TargetRival(u840) then
            return;
        end;

        if u841 ~= "Foe" and u839:TargetAlly(u840:GetAttribute("Order")) then
            return;
        end;

        u839:TargetInfo(true, u840);
    end);

    if u841 ~= "Foe" then
        u846.MouseEnter:Connect(function() -- Line: 4541
            -- upvalues: u839 (copy), u840 (copy)
            if not u839:SelectedTargetsAllies() then
                return;
            end;

            u839:PlayTargetHover(u840);
            u839.HoveredAlly = u840;
            u839.PlayerClient.MouseSelection = false;
            u839.PlayerClient.SelectionHighlight.Adornee = u840;
            u839:RefreshTargetHighlights();
        end);
        u846.MouseLeave:Connect(function() -- Line: 4549
            -- upvalues: u839 (copy), u840 (copy)
            if u839.HoveredAlly == u840 then
                u839.HoveredAlly = nil;
            end;

            u839.PlayerClient.MouseSelection = true;
            u839.PlayerClient.SelectionHighlight.Adornee = nil;
            u839:RefreshTargetHighlights();
        end);
    end;

    if u841 == "Foe" then
        u846.MouseEnter:Connect(function() -- Line: 4559
            -- upvalues: u839 (copy), u840 (copy)
            u839:PlayTargetHover(u840);
            u839.HoveredFoe = u840;
            u839.PlayerClient.MouseSelection = false;
            u839.PlayerClient.SelectionHighlight.Adornee = u840;
            u839:RefreshTargetHighlights();
        end);
        u846.MouseLeave:Connect(function() -- Line: 4566
            -- upvalues: u839 (copy), u840 (copy)
            if u839.HoveredFoe == u840 then
                u839.HoveredFoe = nil;
            end;

            u839.PlayerClient.MouseSelection = true;
            u839.PlayerClient.SelectionHighlight.Adornee = nil;
            u839:RefreshTargetHighlights();
        end);
    end;

    return u846;
end;

local u849 = {
    Bandits = Color3.fromRGB(236, 150, 120),
    Goblins = Color3.fromRGB(176, 226, 120)
};

function u19.RefreshCardTag(p850, p851, p852, p853) -- Line: 4583
    -- upvalues: ReplicatedStorage (copy), u2 (copy), u849 (copy), VariantData (copy), TextService (copy)
    local Variant = p852.Header:FindFirstChild("Variant");

    if not Variant then
        return;
    end;

    local Color3_new_ret = Color3.new(1, 1, 1);
    local v854 = nil;
    local v855 = nil;
    local Attribute = p851:GetAttribute("Kind");
    local Attribute2 = p851:GetAttribute("Owner");
    local Attribute3 = p851:GetAttribute("Tag");
    local v856;

    if p853 == "Foe" then
        v856 = game.ReplicatedStorage.GameFolder:GetAttribute("Infighting") and p851:GetAttribute("Faction");
    else
        v856 = false;
    end;

    local v857;

    if p853 == "Foe" then
        v857 = p851:GetAttribute("Variant");
    else
        v857 = false;
    end;

    local v858;

    if v857 then
        v858 = require(ReplicatedStorage.Data.VariantData)[v857];
    else
        v858 = v857;
    end;

    if Attribute == "Pet" and Attribute2 then
        v854 = p851:GetAttribute("SoulKind") and "BOUND DEAD" or "COMPANION";
        v855 = u2.Ally.Frame;
    elseif p851:GetAttribute("Merc") then
        v855 = u2.Ally.Frame;
        v854 = "MERC";
    elseif type(Attribute3) == "string" then
        local Attribute4 = p851:GetAttribute("TagColour");

        if typeof(Attribute4) == "Color3" then
            v855 = Attribute4:Lerp(Color3_new_ret, 0.25) or Color3_new_ret;
        else
            v855 = Color3_new_ret;
        end;

        v854 = Attribute3;
    elseif type(v856) == "string" then
        v854 = string.upper(v856);
        v855 = u849[v856] or Color3.fromRGB(226, 206, 160);
    elseif v858 then
        v854 = string.upper(v858.Label or v857);
        v855 = (v858.GradientA or Color3_new_ret):Lerp(Color3_new_ret, 0.55);
    end;

    Variant.Visible = v854 ~= nil;

    if v854 then
        Variant.Text = v854;
        Variant.TextColor3 = v855;
    end;

    local DreadSeal = p852.Header:FindFirstChild("DreadSeal");

    if DreadSeal then
        local u859 = { DreadSeal, p852.Header:FindFirstChild("DreadSeal2") };
        local v860 = p853 == "Foe" and (VariantData.AffixList(p851:GetAttribute("DreadAffix")) or {}) or {};
        local u861 = 0;

        for i, v in ipairs(u859) do
            local v862 = v860[i] and VariantData.DreadAffixes[v860[i]];
            v.Visible = v862 ~= nil;

            if v862 then
                u861 = u861 + 1;
                v.ImageColor3 = v862.GradientA:Lerp(Color3_new_ret, 0.2);
            end;
        end;

        if u861 > 0 then
            local u863 = Variant.Visible and (Variant.Text or "") or "";
            task.spawn(function() -- Line: 4631
                -- upvalues: u863 (copy), Variant (copy), TextService (ref), DreadSeal (copy), u861 (ref), u859 (copy)
                local v864;

                if u863 == "" then
                    v864 = 0;
                else
                    local success, result = pcall(function() -- Line: 4634
                        -- upvalues: u863 (ref), Variant (ref), TextService (ref)
                        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                        GetTextBoundsParams.Text = u863;
                        GetTextBoundsParams.Font = Variant.FontFace;
                        GetTextBoundsParams.Size = Variant.TextSize;
                        GetTextBoundsParams.Width = 400;

                        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
                    end);
                    v864 = math.min(success and result.X or #u863 * 8, Variant.Size.X.Offset);
                end;

                if not DreadSeal.Parent or (Variant.Visible and Variant.Text or "") ~= u863 then
                    return;
                end;

                local v865 = Variant.Position.X.Offset + (u863 == "" and 0 or (math.ceil(v864) + 5 or 0));

                for i = 1, u861 do
                    u859[i].Position = UDim2.new(0, v865 + (i - 1) * 17, 0.5, 0);
                    local _ = i;
                end;
            end);
        end;
    end;
end;

function u19.RefreshCombatCard(p866, p867) -- Line: 4654
    -- upvalues: TweenService (copy)
    local v868 = p867:GetAttribute("Health") or 0;
    local math_max_ret = math.max(v868, 0);
    local v869 = p867:GetAttribute("MaxHealth") or 1;
    local math_max_ret2 = math.max(v869, 1);
    local v870 = p867:GetAttribute("Mana") or 0;
    local math_max_ret3 = math.max(v870, 0);
    local v871 = p867:GetAttribute("MaxMana") or 1;
    local math_max_ret4 = math.max(v871, 1);
    local v872 = p866.CombatCards[p867];
    local v873;

    if v872 then
        v873 = p866:SetSoulForce(v872.Health.Back, p867, math_max_ret2) or math_max_ret2;
    else
        v873 = math_max_ret2;
    end;

    local math_clamp_ret = math.clamp(math_max_ret / v873, 0, 1);

    if v872 then
        local Back = v872.Health.Back;
        local v874 = p866.CardRatios[p867];
        p866.CardRatios[p867] = math_clamp_ret;
        Back.Fill.Size = UDim2.fromScale(math_clamp_ret, 1);

        if v874 and math_clamp_ret < v874 then
            TweenService:Create(Back.Chip, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.35), {
                Size = UDim2.fromScale(math_clamp_ret, 1)
            }):Play();
        else
            Back.Chip.Size = UDim2.fromScale(math_clamp_ret, 1);
        end;

        v872.Health.Value.Text = p866:HealthText(math_max_ret, math_max_ret2, p867);
        v872.Mana.Back.Fill.Size = UDim2.fromScale(math.clamp(math_max_ret3 / math_max_ret4, 0, 1), 1);
        v872.Mana.Value.Text = `{math.floor(math_max_ret3)}<font size="15" color="#f3ecdc"> / {math_max_ret4}</font>`;
        p866:SetManaLabel(v872.Mana, p867);
        local Mana = v872.Mana;
        local v875;

        if (p867:GetAttribute("MaxMana") or 0) > 0 then
            v875 = not v872:GetAttribute("Compact");
        else
            v875 = false;
        end;

        Mana.Visible = v875;
        v872.Header.Level.Text = `LV {p867:GetAttribute("Level") or 1}`;
        v872.Defeated.Visible = math_max_ret <= 0;
        p866:SetVitalTicks(v872.Health, v873);
        p866:SetWardBar(Back, p867, math_max_ret, v873);

        if p867:GetAttribute("SoulSummon") and not v872:GetAttribute("SoulForceTint") then
            v872:SetAttribute("SoulForceTint", true);
            local v876 = Back.Fill:FindFirstChildOfClass("UIGradient");

            if v876 then
                v876.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(96, 204, 190)), ColorSequenceKeypoint.new(0.45, Color3.fromRGB(40, 142, 134)), ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 74, 76)) });
            end;

            Back.Chip.BackgroundColor3 = Color3.fromRGB(150, 222, 212);
            v872.Health.Label.Text = "SF";
        end;

        p866:FitRageCard(p867, v872);
    end;
end;

function u19.FitCompactCard(p877, p878) -- Line: 4700
    p878:SetAttribute("BaseHeight", 66);
    p878:SetAttribute("Compact", true);
    p878.Back.Size = UDim2.fromOffset(262, 66);
    p878.Defeated.Size = UDim2.fromOffset(262, 66);
    p878.Frame.Size = UDim2.fromOffset(272, 76);
    p878.Gems.Size = UDim2.fromOffset(272, 76);
    p878.Status.Position = UDim2.new(p878.Status.Position.X.Scale, p878.Status.Position.X.Offset, 0, 70);
    p878.Arrow.Position = UDim2.new(p878.Arrow.Position.X.Scale, p878.Arrow.Position.X.Offset, 0, 33);
    local TurnHalo = p878:FindFirstChild("TurnHalo");

    if TurnHalo then
        TurnHalo.Size = UDim2.fromOffset(294, 98);
    end;

    p878.Mana.Visible = false;
    local Rage = p878:FindFirstChild("Rage");

    if Rage then
        Rage.Visible = false;
    end;

    local Rounds = p878:FindFirstChild("Rounds");

    if Rounds then
        Rounds.Visible = false;
    end;

    local Mist = p878:FindFirstChild("Mist");

    if Mist then
        Mist.Visible = false;
    end;
end;

function u19.FitRageCard(p879, p880, p881) -- Line: 4729
    local Rage = p881:FindFirstChild("Rage");
    local Rounds = p881:FindFirstChild("Rounds");
    local Mist = p881:FindFirstChild("Mist");

    if not (Rage or (Rounds or Mist)) then
        return;
    end;

    local v882;

    if Rage == nil then
        v882 = false;
    else
        v882 = p880:GetAttribute("RageCap") ~= nil;
    end;

    local v883;

    if Rounds == nil then
        v883 = false;
    else
        v883 = not v882 and p880:GetAttribute("RoundsCap") ~= nil;
    end;

    local v884;

    if Mist == nil then
        v884 = false;
    else
        v884 = not (v882 or v883) and p880:GetAttribute("MistCap") ~= nil;
    end;

    local v885 = v882 or (v883 or v884);
    local v886 = Rage and Rage.Visible or Rounds and Rounds.Visible;

    if not v886 then
        if Mist then
            v886 = Mist.Visible or false;
        else
            v886 = false;
        end;
    end;

    if Mist then
        Mist.Visible = v884;

        if v884 then
            p879.MistGauge:Bind("Card", Mist, p880);
        else
            p879.MistGauge:Unbind(Mist);
        end;
    end;

    if Rage then
        Rage.Visible = v882;
    end;

    if Rounds then
        Rounds.Visible = v883;
    end;

    if v886 ~= v885 then
        local v887 = v885 and 116 or 90;
        p881:SetAttribute("BaseHeight", v887);
        p881.Back.Size = UDim2.fromOffset(262, v887);
        p881.Defeated.Size = UDim2.fromOffset(262, v887);
        p881.Frame.Size = UDim2.fromOffset(272, v887 + 10);
        p881.Gems.Size = UDim2.fromOffset(272, v887 + 10);
        p881.Status.Position = UDim2.fromOffset(8, v887 + 4);
        p881.Arrow.Position = UDim2.new(1, p881:GetAttribute("ArrowX") or 26, 0, (math.round(v887 / 2)));
        local TurnHalo = p881:FindFirstChild("TurnHalo");

        if TurnHalo then
            TurnHalo.Size = UDim2.fromOffset(294, v887 + 32);
        end;

        local MercSocket = p881:FindFirstChild("MercSocket");

        if MercSocket then
            MercSocket.Position = UDim2.new(1, 4, 0, (math.round(v887 / 2)));
        end;

        p879:FitCombatCard(p881);
    end;

    if Rage then
        if v882 then
            p879.RageGauge:Bind("Card", Rage, p880);
        else
            p879.RageGauge:Unbind(Rage);
        end;
    end;

    if Rounds then
        if v883 then
            p879.RoundsGauge:Bind("Card", Rounds, p880);

            return;
        end;

        p879.RoundsGauge:Unbind(Rounds);
    end;
end;

function u19.FitCombatCard(p888, p889) -- Line: 4788
    -- upvalues: script_WickerHud (copy)
    script_WickerHud.Layout(p889);
    local v890 = false;

    for _, child in p889.Status:GetChildren() do
        if child:IsA("GuiButton") then
            v890 = true;
            break;
        end;
    end;

    local v891 = p889:GetAttribute("BaseHeight") or 90;

    if v890 then
        v891 = v891 + 32 or v891;
    end;

    p889.Size = UDim2.fromOffset(262, v891);
end;

function u19.SetTurnCue(p892, u893, p894, p895) -- Line: 4801
    -- upvalues: TweenService (copy)
    local u896 = p892.TurnCueTweens or {};
    p892.TurnCueTweens = u896;
    local TurnHalo = u893:FindFirstChild("TurnHalo");
    local Glyph = u893.Arrow:FindFirstChild("Glyph");
    local Attribute = u893:GetAttribute("FrameTint");

    if not Attribute then
        Attribute = u893.Frame.ImageColor3;
        u893:SetAttribute("FrameTint", Attribute);
    end;

    local Frame = u893.Frame;

    if p894 then
        Attribute = Attribute:Lerp(p895, 0.55) or Attribute;
    end;

    Frame.ImageColor3 = Attribute;
    u893.Arrow.Visible = p894;

    if Glyph then
        Glyph.ImageColor3 = p895;
    else
        u893.Arrow.ImageColor3 = p895;
    end;

    if TurnHalo then
        TurnHalo.ImageColor3 = p895;
        TurnHalo.Visible = p894;
    end;

    if p894 and not u896[u893] then
        local u897 = {};

        if Glyph then
            local TweenInfo_new_ret5 = TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
            local v898 = {
                Position = UDim2.new(0.5, 4, 0.5, 0)
            };
            table.insert(u897, TweenService:Create(Glyph, TweenInfo_new_ret5, v898));
        end;

        if TurnHalo then
            TurnHalo.ImageTransparency = 0.2;
            local TweenInfo_new_ret5 = TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
            table.insert(u897, TweenService:Create(TurnHalo, TweenInfo_new_ret5, {
                ImageTransparency = 0.5
            }));
        end;

        for _, v in u897 do
            v:Play();
        end;

        u896[u893] = u897;
        u893.Destroying:Once(function() -- Line: 4835
            -- upvalues: u897 (copy), u896 (copy), u893 (copy)
            for _, v in u897 do
                v:Cancel();
            end;

            u896[u893] = nil;
        end);
    end;
end;

function u19.RefreshTargetHighlights(p899) -- Line: 4844
    -- upvalues: u2 (copy), script_SplashMarks (copy)
    local v900 = p899:CanPick() and p899.Selected.Selection ~= nil;
    local v901;

    if v900 then
        v901 = p899:SelectedTargetsAllies();
    else
        v901 = v900;
    end;

    local v902 = p899.SplashMarks:Refresh();

    for i, v in p899.CombatCards do
        if v.Parent then
            local Glow = v.Back.Glow;
            local v903 = i:GetAttribute("Initiative") == p899.CurrentInitiative;
            local v904 = v.Parent.Name == "Foes";

            if v901 and not (v904 or (p899.Selected.First == nil or i:GetAttribute("Order") ~= p899.Selected.First)) then
                Glow.Enabled = true;
                Glow.Color = Color3.fromRGB(255, 212, 110);
                Glow.Thickness = 3;
                Glow.Transparency = 0;
            elseif v901 and (not v904 and p899:AllyTargetable(i)) then
                Glow.Enabled = true;
                Glow.Color = u2.AllyTarget or Color3.fromRGB(140, 226, 120);
                Glow.Thickness = p899.HoveredAlly == i and 3 or 1;
                Glow.Transparency = p899.HoveredAlly == i and 0 or 0.35;
            elseif v904 and v902[i] then
                Glow.Enabled = true;
                Glow.Color = script_SplashMarks.Colour;
                Glow.Thickness = 2;
                Glow.Transparency = 0;
            elseif v900 and (not v901 and (v904 and (p899.Selected.First ~= nil and i:GetAttribute("Order") == p899.Selected.First))) then
                Glow.Enabled = true;
                Glow.Color = Color3.fromRGB(140, 200, 255);
                Glow.Thickness = 3;
                Glow.Transparency = 0;
            elseif v900 and not (v901 or (not v904 or i:GetAttribute("Burrowed"))) then
                Glow.Enabled = true;
                Glow.Color = u2.Target;
                Glow.Thickness = p899.HoveredFoe == i and 3 or 1;
                Glow.Transparency = p899.HoveredFoe == i and 0 or 0.35;
            else
                Glow.Enabled = false;
            end;

            p899:SetTurnCue(v, v903, v904 and u2.Foe.Frame or u2.Active);
        end;
    end;

    p899.AimRings:Refresh();
end;

local function cueSideCentre(p905) -- Line: 4887
    local v906 = Vector3.new(0, 0, 0);
    local v907 = 0;

    for _, v in p905 do
        local v908 = workspace:FindFirstChild(v);

        for _, v2 in v908 and v908:GetChildren() or {} do
            local Attribute = v2:GetAttribute("StageHome");

            if typeof(Attribute) == "CFrame" then
                v906 = v906 + Attribute.Position;
                v907 = v907 + 1;
            end;
        end;
    end;

    return v907 > 0 and v906 / v907 or nil;
end;

function u19.FindTurnActor(p909, p910) -- Line: 4902
    if p910 == nil then
        return nil;
    end;

    for _, v in { "Players", "Allies", "Enemies" } do
        local v911 = workspace:FindFirstChild(v);
        local v912 = v;

        for _, v2 in v911 and v911:GetChildren() or {} do
            if v2:IsA("Model") and (v2:GetAttribute("Initiative") == p910 and not v2:GetAttribute("Dead")) then
                return v2, v912;
            end;
        end;
    end;

    return nil;
end;

function u19.ClearTurnCue(p913) -- Line: 4915
    -- upvalues: TweenService (copy)
    local TurnCue = p913.TurnCue;
    p913.TurnCue = nil;

    for _, v in { "Players", "Allies", "Enemies" } do
        local v914 = workspace:FindFirstChild(v);

        for _, v2 in v914 and v914:GetChildren() or {} do
            local TurnCueRim = v2:FindFirstChild("TurnCueRim");

            if TurnCueRim and (not TurnCue or TurnCueRim ~= TurnCue.Rim) then
                TurnCueRim:Destroy();
            end;

            local HumanoidRootPart = v2:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                HumanoidRootPart = HumanoidRootPart:FindFirstChild("TurnCueLight");
            end;

            if HumanoidRootPart and (not TurnCue or HumanoidRootPart ~= TurnCue.Light) then
                HumanoidRootPart:Destroy();
            end;
        end;
    end;

    if not TurnCue then
        return;
    end;

    for _, v in { TurnCue.Rim, TurnCue.Light } do
        if v then
            v:Destroy();
        end;
    end;

    local Root = TurnCue.Root;

    if Root and (Root.Parent and (Root.Anchored and (TurnCue.Stepped and (TurnCue.Home and (Root.Position - TurnCue.Stepped.Position).Magnitude < 0.6)))) then
        TweenService:Create(Root, TweenInfo.new(TurnCue.Time, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            CFrame = TurnCue.Home
        }):Play();
    end;
end;

function u19.CueTurn(u915, p916) -- Line: 4944
    -- upvalues: ReplicatedStorage (copy), Storage (copy), cueSideCentre (copy), TweenService (copy)
    u915:ClearTurnCue();
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder and u915.TurnCueFolder ~= GameFolder then
        if u915.TurnCueWatch then
            u915.TurnCueWatch:Disconnect();
        end;

        u915.TurnCueFolder = GameFolder;
        u915.TurnCueWatch = GameFolder:GetAttributeChangedSignal("Turn"):Connect(function() -- Line: 4952
            -- upvalues: GameFolder (copy), u915 (copy)
            if GameFolder:GetAttribute("Turn") == nil then
                u915:ClearTurnCue();
            end;
        end);
    end;

    if GameFolder and GameFolder:GetAttribute("Turn") == nil then
        return;
    end;

    local v917 = Storage:FindFirstChild("FX") and Storage.FX:FindFirstChild("TurnCue");
    local v918, v919 = u915:FindTurnActor(p916);

    if not (v917 and v918) then
        return;
    end;

    local HumanoidRootPart = v918:FindFirstChild("HumanoidRootPart");
    local v920 = v919 == "Enemies";
    local v921 = v917[v920 and "FoeRim" or "HeroRim"]:Clone();
    v921.Name = "TurnCueRim";
    v921.Adornee = v918;
    v921.Enabled = true;
    v921.Parent = v918;
    local v922;

    if HumanoidRootPart and not v920 then
        v922 = v917.Light:Clone();
        v922.Name = "TurnCueLight";
        v922.Enabled = true;
        v922.Parent = HumanoidRootPart;
    else
        v922 = nil;
    end;

    local v923 = {
        Rim = v921,
        Light = v922,
        Root = HumanoidRootPart,
        Time = v917:GetAttribute("Time") or 0.25
    };
    u915.TurnCue = v923;
    local Attribute = v918:GetAttribute("StageHome");
    local v924 = ReplicatedStorage:FindFirstChild("GameFolder") and ReplicatedStorage.GameFolder:GetAttribute("BossFight");

    if not (HumanoidRootPart and (HumanoidRootPart.Anchored and (typeof(Attribute) == "CFrame" and not (v920 and v924)))) then
        return;
    end;

    if (HumanoidRootPart.Position - Attribute.Position).Magnitude > 0.5 then
        return;
    end;

    local v925 = cueSideCentre(v920 and { "Players", "Allies" } or { "Enemies" });

    if not v925 then
        return;
    end;

    local v926 = (v925 - Attribute.Position) * Vector3.new(1, 0, 1);

    if v926.Magnitude < 1 then
        return;
    end;

    v923.Home = Attribute;
    v923.Stepped = Attribute + v926.Unit * (v917:GetAttribute("Step") or 1.6);
    TweenService:Create(HumanoidRootPart, TweenInfo.new(v923.Time, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        CFrame = v923.Stepped
    }):Play();
end;

function u19.UpdateCurrentTurn(p927, p928) -- Line: 4991
    p927.CurrentInitiative = p928;
    p927:CueTurn(p928);
    p927:QueueMarksDirty();
    p927.CurrentActorName = nil;

    for _, v in p927:GetCombatants() do
        if v.Initiative == p928 then
            p927.CurrentActorName = v.Side == "Self" and "You" or (v.Mine and `Your {v.Name}` or v.Name);

            if v.Side == "Self" or v.Mine then
                p927.TurnOver = false;
            end;
        end;
    end;

    p927:RefreshTurnOrder();
    p927.AimRings:Refresh();
    p927:StartTopBarTurn();
    p927:RefreshDeckState();
    p927:RefreshPetVitals();
end;

function u19.GetPreviewIcon(p929, p930) -- Line: 5013
    for _, child in ipairs(p930:GetChildren()) do
        if child:IsA("GuiButton") and child:FindFirstChild("Icon") then
            return child;
        end;
    end;

    return nil;
end;

function u19.HideStatusPreview(p931) -- Line: 5022
    p931.StatusPreviewEffect = nil;
    p931.StatusPreviewToken = (p931.StatusPreviewToken or 0) + 1;
    local StatusPreview = p931.MainUI.UI:FindFirstChild("StatusPreview");

    if StatusPreview then
        StatusPreview.Visible = false;
    end;
end;

function u19.PositionPreview(p932, p933, p934, p935) -- Line: 5039
    -- upvalues: GuiService (copy)
    local Parent = p933.Parent;
    local AbsolutePosition = Parent.AbsolutePosition;
    local AbsoluteSize = Parent.AbsoluteSize;
    local AbsolutePosition2 = p934.AbsolutePosition;
    local AbsoluteSize2 = p934.AbsoluteSize;
    local X = p933.AbsoluteSize.X;

    if X <= 0 then
        X = p933.Size.X.Offset;
    end;

    local Y = p933.AbsoluteSize.Y;
    local v936 = Y <= 0 and 180 or Y;
    local GuiInset = GuiService:GetGuiInset();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v937 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local v938 = math.max(AbsolutePosition.X, 0) + 10;
    local v939 = math.min(AbsolutePosition.X + AbsoluteSize.X, v937.X - GuiInset.X) - 10;
    local v940 = math.max(AbsolutePosition.Y, 0) + 10;
    local v941 = math.min(AbsolutePosition.Y + AbsoluteSize.Y, v937.Y - GuiInset.Y) - 10;
    local v942 = AbsolutePosition2.X + AbsoluteSize2.X / 2;
    local v943 = AbsolutePosition2.Y + AbsoluteSize2.Y / 2;

    if p935 ~= "Above" then
        local v944;

        if v942 < (v938 + v939) / 2 then
            p933.AnchorPoint = Vector2.new(0, 0.5);
            local v945 = AbsolutePosition2.X + AbsoluteSize2.X + 10;
            local math_max_ret = math.max(v938, v939 - X);
            v944 = math.clamp(v945, v938, math_max_ret);
        else
            p933.AnchorPoint = Vector2.new(1, 0.5);
            local v946 = AbsolutePosition2.X - 10;
            local math_min_ret = math.min(v939, v938 + X);
            v944 = math.clamp(v946, math_min_ret, v939);
        end;

        local v947 = v940 + v936 / 2;
        local math_max_ret = math.max(v947, v941 - v936 / 2);
        local math_clamp_ret = math.clamp(v943, v947, math_max_ret);
        p933.Position = UDim2.fromOffset(v944 - AbsolutePosition.X, math_clamp_ret - AbsolutePosition.Y);

        return;
    end;

    p933.AnchorPoint = Vector2.new(0.5, 1);
    local v948 = X / 2;
    local math_max_ret = math.max(v938 + v948, v939 - v948);
    local math_clamp_ret = math.clamp(v942, v938 + v948, math_max_ret);
    local math_max_ret2 = math.max(AbsolutePosition2.Y - 10, v940 + v936);
    p933.Position = UDim2.fromOffset(math_clamp_ret - AbsolutePosition.X, math_max_ret2 - AbsolutePosition.Y);
end;

function u19.ShowStatusPreview(u949, p950, p951, u952, u953) -- Line: 5090
    -- upvalues: EffectData (copy), RunService (copy)
    local StatusPreview = u949.MainUI.UI:FindFirstChild("StatusPreview");

    if not StatusPreview then
        return;
    end;

    if not StatusPreview:FindFirstChild("Body") then
        return;
    end;

    local v954 = EffectData.Get(p950);
    local v955 = p951 or {};
    local Color3_new_ret = Color3.new(1, 1, 1);
    local v956 = v954.Colour or Color3_new_ret;
    local v957 = v954.Kind == "Buff";
    local v958 = v954.Kind == "Debuff";
    local v959 = tonumber(v955.Length) or (v954.DefaultLength or 0);
    local v960 = v959 >= 99;
    local v961;

    if v954.ShowStacks then
        v961 = tonumber(v955.Stacks) or nil;
    else
        v961 = nil;
    end;

    local Body = StatusPreview.Body;
    local Head = Body.Head;
    Head.Info.Title.Text = v954.Label or p950;
    Head.Info.Title.TextColor3 = v956:Lerp(Color3_new_ret, 0.3);
    local v962 = v957 and "BUFF" or (v958 and "DEBUFF" or "EFFECT");
    local Kind = Head.Info.Kind;

    if v960 then
        v962 = `{v962}  ·  LASTS ALL FIGHT` or v962;
    end;

    Kind.Text = v962;
    Head.Info.Kind.TextColor3 = v957 and Color3.fromRGB(170, 226, 140) or (v958 and Color3.fromRGB(255, 150, 132) or Color3.fromRGB(201, 192, 168));
    StatusPreview.Band.BackgroundColor3 = v956;
    StatusPreview.TopLine.BackgroundColor3 = v956;
    Head.Socket.ImageColor3 = v956:Lerp(Color3_new_ret, 0.45);
    Head.Socket.Icon.Image = v954.Icon and ("rbxassetid://" .. tostring(v954.Icon) or "") or "";
    Head.Socket.Icon.Visible = v954.Icon ~= nil;
    Head.Socket.Monogram.Visible = v954.Icon == nil;
    Head.Socket.Monogram.Text = u949:GetSkillMonogram(v954.Label or p950);
    local Facts = Body.Facts;
    local v963;

    if v959 > 0 then
        v963 = not v960;
    else
        v963 = false;
    end;

    local v964;

    if v961 == nil then
        v964 = false;
    else
        v964 = v961 >= 1;
    end;

    Facts.Visible = v963 or v964;
    Facts.Turns.Visible = v963;
    Facts.Stacks.Visible = v964;
    local UDim2_new_ret = UDim2.new(0.5, -5, 1, 0);
    local UDim2_new_ret2 = UDim2.new(1, 0, 1, 0);
    Facts.Turns.Size = v964 and UDim2_new_ret and UDim2_new_ret or UDim2_new_ret2;
    Facts.Stacks.Size = v963 and UDim2_new_ret and UDim2_new_ret or UDim2_new_ret2;
    Facts.Turns.Value.Text = tostring(v959);

    if p951 ~= nil then
        Facts.Turns.Label.Text = v959 == 1 and "TURN LEFT" or "TURNS LEFT";
    else
        Facts.Turns.Label.Text = v959 == 1 and "TURN" or "TURNS";
    end;

    if v964 then
        local v965 = v955 and v955.MaxStacks or v954.MaxStacks;
        local Value = Facts.Stacks.Value;
        local v966 = v965 and `{math.floor(v961)}/{v965}`;

        if not v966 then
            local math_floor_ret = math.floor(v961);
            v966 = tostring(math_floor_ret);
        end;

        Value.Text = v966;
    end;

    Facts.Stacks.Label.Text = "STACKS";
    local v967;

    if p950 == "VeilOfBlades" then
        if v955 then
            v967 = tonumber(v955.Percent);
        else
            v967 = v955;
        end;
    else
        v967 = false;
    end;

    if v967 then
        local math_floor_ret = math.floor(v967 + 0.5);
        Facts.Visible = true;
        Facts.Turns.Visible = true;
        Facts.Stacks.Visible = true;
        Facts.Turns.Size = UDim2_new_ret;
        Facts.Stacks.Size = UDim2_new_ret;
        Facts.Turns.Value.Text = `+{math_floor_ret}%`;
        Facts.Turns.Label.Text = "CRIT DAMAGE";
        Facts.Stacks.Value.Text = `{math_floor_ret}%`;
        Facts.Stacks.Label.Text = "DODGE";
    end;

    local v968 = EffectData.FormatDescription(p950, v955);
    local v969 = v954.Description or "";

    if v954.Block and (string.find(v969, "{Block}", 1, true) and not string.find(v969, "{Block}%", 1, true)) then
        v968 = string.gsub(v968, "(<b>" .. tostring(v954.Block) .. ")(</b>)", "%1%%%2", 1);
    end;

    if type(v955.Guard) == "string" and v955.Guard ~= "" then
        v968 = v968 .. `\n<font color="#ECC676">Guarded by <b>{v955.Guard}</b></font>`;
    end;

    Body.Description.Text = v968;
    u949.StatusPreviewEffect = p950;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v970 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local Scale = StatusPreview.Scale;
    local math_min_ret = math.min(v970.X / 1920, v970.Y / 1080);
    Scale.Scale = math.clamp(math_min_ret, 0.62, 1.15);
    StatusPreview.Visible = true;
    u949:SizeSkillPreview(StatusPreview);
    u949:PositionPreview(StatusPreview, u952, u953);
    u949.StatusPreviewToken = (u949.StatusPreviewToken or 0) + 1;
    local StatusPreviewToken = u949.StatusPreviewToken;
    task.spawn(function() -- Line: 5177
        -- upvalues: RunService (ref), StatusPreview (copy), u949 (copy), StatusPreviewToken (copy), u952 (copy), u953 (copy)
        RunService.Heartbeat:Wait();

        if StatusPreview.Visible and u949.StatusPreviewToken == StatusPreviewToken then
            u949:SizeSkillPreview(StatusPreview);
            RunService.Heartbeat:Wait();

            if StatusPreview.Visible and u949.StatusPreviewToken == StatusPreviewToken then
                u949:SizeSkillPreview(StatusPreview);
                u949:PositionPreview(StatusPreview, u952, u953);
            end;
        end;
    end);
end;

function u19.ReflowSkillPreview(p971, p972) -- Line: 5202
    local Title = p972.Title;
    local Y = Title.AbsoluteSize.Y;

    if Y <= 0 then
        return;
    end;

    local v973 = p972:GetAttribute("DividerGap") or -1;
    local v974 = p972:GetAttribute("BodyGap") or 14;
    local Offset = Title.Position.Y.Offset;
    p972.Bottom.Position = UDim2.new(0.5, 0, 0, Offset + Y + v973);
    p972.BottomHalf.Position = UDim2.new(0.5, 0, 0, Offset + Y + v974);
end;

function u19.FormatSourceName(p975, p976) -- Line: 5215
    -- upvalues: SetData (copy)
    if p976 == "GuardCapped" then
        return "Guard";
    end;

    local string_match_ret, v977 = string.match(p976, "^Set:(%w+):(%d+)$");

    if string_match_ret then
        local v978 = SetData[string_match_ret];

        if v978 then
            string_match_ret = v978.Name or string_match_ret;
        end;

        return `{string_match_ret} set ({v977})`;
    end;

    local string_match_ret2 = string.match(p976, "^Boon:(.+)$");

    if string_match_ret2 then
        return string.gsub(string_match_ret2, "(%l)(%u)", "%1 %2");
    end;

    local string_match_ret3 = string.match(p976, "^Timed:(.+)$");

    if string_match_ret3 then
        return string.gsub(string_match_ret3, "(%l)(%u)", "%1 %2") .. " (timed)";
    end;

    return p976;
end;

function u19.GetStatBreakdown(p979, p980) -- Line: 5239
    -- upvalues: LocalPlayer (copy), HttpService (copy), StatData (copy), EffectData (copy), BalanceData (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return nil;
    end;

    if p980 == "Health" or p980 == "Mana" then
        p980 = "Max" .. p980 or p980;
    end;

    local Attribute = Character:GetAttribute(p980);

    if not Attribute then
        return nil;
    end;

    local Attribute2 = Character:GetAttribute("StatSources");
    local success, success = pcall(function() -- Line: 5248
        -- upvalues: Attribute2 (copy), HttpService (ref)
        local v981 = Attribute2 and HttpService:JSONDecode(Attribute2);

        return v981;
    end);

    if success then
        if success then
            success = success[p980];
        end;
    end;

    if not success then
        return nil;
    end;

    local v982 = {};
    local v983 = 0;

    for i, v in pairs(success) do
        if v ~= 0 then
            table.insert(v982, {
                Source = i,
                Amount = v
            });
            v983 = v983 + v;
        end;
    end;

    if #v982 == 0 then
        return nil;
    end;

    table.sort(v982, function(p984, p985) -- Line: 5264
        return math.abs(p984.Amount) > math.abs(p985.Amount);
    end);
    local v986 = StatData.Flat[p980] and "" or "%";
    local v987 = { (`Base: {EffectData.Highlight(math.round((Attribute - v983) * 10) / 10 .. v986, EffectData.Colours.Value)}`) };

    for _, v in ipairs(v982) do
        local v988 = math.round(v.Amount * 10) / 10;
        local v989 = `{p979:FormatSourceName(v.Source)}: {EffectData.Highlight((v988 >= 0 and "+" or "") .. v988 .. v986, EffectData.Colours.Value)}`;
        table.insert(v987, v989);
    end;

    if BalanceData.StatCaps[p980] then
        local CappedStat, v990 = p979:GetCappedStat(p980, Attribute);

        if v990 then
            local v991 = `Counts as: {EffectData.Highlight(math.round(CappedStat * 10) / 10 .. v986, EffectData.Colours.Value)} (past the soft cap)`;
            table.insert(v987, v991);
        end;
    end;

    return "<b>Where it comes from:</b>\n" .. table.concat(v987, "\n");
end;

function u19.RefreshRunSummary(p992) -- Line: 5284
    -- upvalues: InventoryHandler (copy), LocalPlayer (copy)
    local ProfilePage = InventoryHandler:GetProfilePage("Run");
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    if not (ProfilePage and GameFolder) then
        return;
    end;

    local Summary = ProfilePage.ScrollingFrame.Summary;
    Summary.Turns.Value.Text = GameFolder:GetAttribute("RunTurns") or 0;
    Summary.Cleared.Value.Text = GameFolder:GetAttribute("RunCleared") or 0;
    Summary.Slain.Value.Text = GameFolder:GetAttribute("RunSlain") or 0;
    Summary.Gold.Value.Text = LocalPlayer:GetAttribute("RunGoldEarned") or 0;
end;

function u19.FitRunCanvas(p993, u994) -- Line: 5296
    if p993.RunCanvasScroll == u994 then
        return;
    end;

    p993.RunCanvasScroll = u994;
    local u995 = u994:FindFirstChildWhichIsA("UIListLayout");

    if not u995 then
        return;
    end;

    local u996 = u994:FindFirstChildWhichIsA("UIPadding");
    u994.AutomaticCanvasSize = Enum.AutomaticSize.None;

    local function fit() -- Line: 5303
        -- upvalues: u994 (copy), u996 (copy), u995 (copy)
        local v997 = u994;
        local v998 = 1;

        while v997 and not v997:IsA("LayerCollector") do
            local v999 = v997:FindFirstChildWhichIsA("UIScale");

            if v999 then
                v998 = v998 * v999.Scale;
            end;

            v997 = v997.Parent;
        end;

        local v1000 = u996 and u996.PaddingTop.Offset + u996.PaddingBottom.Offset or 0;
        local UDim2_fromOffset = UDim2.fromOffset;
        local v1001 = u995.AbsoluteContentSize.Y / math.max(v998, 0.01) + v1000;
        u994.CanvasSize = UDim2_fromOffset(0, (math.ceil(v1001)));
    end;

    u995:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fit);
    fit();
end;

function u19.RefreshRunTab(p1002) -- Line: 5320
    -- upvalues: InventoryHandler (copy), HttpService (copy), Storage (copy), KeywordTips (copy)
    local ProfilePage = InventoryHandler:GetProfilePage("Run");

    if not ProfilePage then
        return;
    end;

    local ScrollingFrame = ProfilePage.ScrollingFrame;
    p1002:FitRunCanvas(ScrollingFrame);
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    local function decode(p1003) -- Line: 5327
        -- upvalues: GameFolder (copy), HttpService (ref)
        local u1004 = GameFolder and GameFolder:GetAttribute(p1003);
        local success, result = pcall(function() -- Line: 5329
            -- upvalues: u1004 (copy), HttpService (ref)
            return u1004 and HttpService:JSONDecode(u1004) or {};
        end);

        return success and result and result or {};
    end;

    p1002:RefreshRunSummary();
    local Omens = ScrollingFrame.Omens;

    for _, child in Omens:GetChildren() do
        if child.Name == "OmenCard" then
            child:Destroy();
        end;
    end;

    local v1005 = decode("OmenInfo");

    for i, v in ipairs(v1005) do
        local v1006 = Storage.UI.OmenCardTemplate:Clone();
        v1006.Name = "OmenCard";
        v1006.LayoutOrder = i;
        local Content = v1006.Content;
        Content.Top.OmenName.Text = v.Name or "Omen";
        Content.Description.Text = v.Description or "";
        Content.Boon.Text = v.Boon and ("Boon: " .. v.Boon or "") or "";
        Content.Boon.Visible = v.Boon ~= nil;
        Content.Bane.Text = v.Bane and ("Bane: " .. v.Bane or "") or "";
        Content.Bane.Visible = v.Bane ~= nil;
        local v1007;

        if type(v.Colour) == "table" and #v.Colour == 3 then
            v1007 = Color3.fromRGB(v.Colour[1], v.Colour[2], v.Colour[3]);
        else
            v1007 = false;
        end;

        if v1007 then
            v1006.Emblem.Icon.ImageColor3 = v1007;
            v1006.Emblem.Glow.ImageColor3 = v1007;
        end;

        if v.Sigil then
            v1006.Emblem.Icon.Image = "rbxassetid://" .. tostring(v.Sigil);
            v1006.Emblem.Icon.ImageColor3 = v1007 and v1007:Lerp(Color3.new(1, 1, 1), 0.4) or Color3.new(1, 1, 1);
        end;

        v1006.Parent = Omens;
    end;

    Omens.Empty.Visible = #v1005 == 0;
    local Boons = ScrollingFrame.Boons;

    for _, child in Boons:GetChildren() do
        if child.Name == "BoonCard" then
            child:Destroy();
        end;
    end;

    local v1008 = decode("RunBoons");

    for i, v in ipairs(v1008) do
        local v1009 = v;
        local v1010 = {};

        for i2, v2 in pairs(v.Stats or {}) do
            table.insert(v1010, InventoryHandler:FormatStatLine(i2, v2, true));
        end;

        table.sort(v1010);
        local v1011 = Storage.UI.BoonCardTemplate:Clone();
        v1011.Name = "BoonCard";
        v1011.LayoutOrder = i;
        local Content = v1011.Content;
        Content.Top.BoonName.Text = v1009.Name or "Boon";
        Content.Stats.Text = table.concat(v1010, ", ");
        local Remaining = v1009.Remaining;
        local Tag = Content.Top.Tag;
        Tag.Text.Text = Remaining and (`{Remaining} {Remaining == 1 and "FIGHT" or "FIGHTS"} LEFT` or "PERMANENT") or "PERMANENT";
        Tag.Text.TextColor3 = Remaining and Color3.fromRGB(196, 240, 170) or Color3.fromRGB(214, 206, 186);
        Tag.Well.ImageColor3 = Remaining and Color3.fromRGB(128, 178, 102) or Color3.fromRGB(150, 142, 126);
        local v1012 = Remaining and (math.max(v1009.Duration or Remaining, Remaining) or 0) or 0;
        Content.Pips.Visible = v1012 > 0;

        for i2 = 1, v1012 do
            local v1013 = Content.Pips.PipTemplate:Clone();
            v1013.Name = "Pip";
            v1013.LayoutOrder = i2;
            v1013.ImageColor3 = i2 <= Remaining and Color3.fromRGB(150, 226, 104) or Color3.fromRGB(70, 74, 66);
            v1013.Visible = true;
            v1013.Parent = Content.Pips;
            local _ = i2;
        end;

        v1011.Parent = Boons;
    end;

    local v1014 = #v1008 + (p1002.Boons and (p1002.Boons:FillRunTab(Boons, #v1008) or 0) or 0);
    local MealCard = Boons:FindFirstChild("MealCard");

    if MealCard then
        MealCard:Destroy();
    end;

    local v1015 = require(game.ReplicatedStorage.Data.CampData).Meals[game.Players.LocalPlayer:GetAttribute("Meal") or ""];

    if v1015 then
        local Color3_fromRGB_ret10 = Color3.fromRGB(v1015.Tint[1], v1015.Tint[2], v1015.Tint[3]);
        local v1016 = Storage.UI.BoonCardTemplate:Clone();
        v1016.Name = "MealCard";
        v1016.LayoutOrder = -1;
        v1016.Fill.ImageColor3 = Color3.fromRGB(46, 34, 24);
        v1016.Border.ImageColor3 = Color3.fromRGB(196, 150, 96);
        v1016.Sheen.BackgroundColor3 = Color3.fromRGB(226, 178, 112);
        v1016.Emblem.Glow.ImageColor3 = Color3_fromRGB_ret10;
        v1016.Emblem.Socket.ImageColor3 = Color3.fromRGB(214, 188, 150);
        v1016.Emblem.Icon.Image = v1015.Icon;
        v1016.Emblem.Icon.ImageColor3 = Color3_fromRGB_ret10;
        v1016.Emblem.Icon.ResampleMode = Enum.ResamplerMode.Pixelated;
        local Content = v1016.Content;
        Content.Top.BoonName.Text = v1015.Name;
        Content.Top.BoonName.TextColor3 = Color3.fromRGB(255, 214, 160);
        Content.Top.Tag.Text.Text = "NEXT FIGHT";
        Content.Top.Tag.Text.TextColor3 = Color3.fromRGB(255, 220, 170);
        Content.Top.Tag.Well.ImageColor3 = Color3.fromRGB(176, 120, 70);
        Content.Stats.Text = v1015.Effect;
        Content.Pips.Visible = false;
        v1016.Parent = Boons;
    end;

    local v1017;

    if v1014 == 0 then
        v1017 = not v1015;
    else
        v1017 = false;
    end;

    Boons.Empty.Visible = v1017;
    ScrollingFrame.BoonsTitle.Count.Amount.Text = v1014;
    ScrollingFrame.BoonsTitle.Count.Visible = v1014 > 0;

    if p1002.RelicHud then
        p1002.RelicHud:FillRunTab(ScrollingFrame);
    end;

    local Vows = ScrollingFrame:FindFirstChild("Vows");

    if Vows then
        for _, child in Vows:GetChildren() do
            if child.Name == "VowCard" then
                child:Destroy();
            end;
        end;

        local v1018 = decode("VowInfo");
        local v1019 = GameFolder and GameFolder:GetAttribute("Dread") or 0;

        for i, v in ipairs(v1018) do
            local v1020 = Storage.UI.VowCardTemplate:Clone();
            v1020.Name = "VowCard";
            v1020.LayoutOrder = i;
            v1020.Content.Top.VowName.Text = v.Name or "Vow";
            v1020.Emblem.Icon.Image = v.Image or "";
            v1020.Content.Top.Tag.Text.Text = `+{v.Dread or 0} DREAD`;
            v1020.Content.Description.RichText = true;
            v1020.Content.Description.Text = KeywordTips.Mark(v.Text or "");
            v1020.Parent = Vows;
            KeywordTips.Bind(v1020.Content.Description, {
                Anchor = v1020
            });
        end;

        Vows.Empty.Visible = #v1018 == 0;
        Vows.Summary.Visible = #v1018 > 0;
        Vows.Summary.Text = `Dread {v1019}  ·  +{5 * math.min(v1019, 20)}% class XP  ·  {20 + 4 * v1019} Runes on a clear`;
        ScrollingFrame.VowsTitle.Count.Amount.Text = v1019;
        ScrollingFrame.VowsTitle.Count.Visible = v1019 > 0;
    end;
end;

function u19.GetStatBonus(p1021, p1022) -- Line: 5475
    -- upvalues: LocalPlayer (copy), HttpService (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:GetAttribute("StatSources");
    end;

    local success, result = pcall(function() -- Line: 5478
        -- upvalues: Character (copy), HttpService (ref)
        local v1023 = Character and HttpService:JSONDecode(Character);

        return v1023;
    end);

    if p1022 == "Health" or p1022 == "Mana" then
        p1022 = "Max" .. p1022 or p1022;
    end;

    local v1024 = 0;

    for _, v in pairs(success and (result and result[p1022]) or {}) do
        v1024 = v1024 + v;
    end;

    return math.round(v1024 * 10) / 10;
end;

local u1025 = {
    DodgeChance = { "EffectiveDodge", "DodgeCapped" },
    BlockChance = { "EffectiveBlock", "BlockCapped" }
};

function u19.GetEffectiveEvade(p1026, p1027, p1028) -- Line: 5494
    -- upvalues: u1025 (copy)
    local v1029 = u1025[p1028];
    local v1030;

    if v1029 then
        if p1027 then
            v1030 = tonumber(p1027:GetAttribute(v1029[1]));
        else
            v1030 = p1027;
        end;
    else
        v1030 = v1029;
    end;

    if v1030 then
        return v1030, p1027:GetAttribute(v1029[2]) == true;
    end;

    return nil;
end;

function u19.GetCappedStat(p1031, p1032, p1033) -- Line: 5503
    -- upvalues: LocalPlayer (copy), BalanceData (copy), HttpService (copy)
    local EffectiveEvade, v1034 = p1031:GetEffectiveEvade(LocalPlayer.Character, p1032);

    if EffectiveEvade then
        return EffectiveEvade, v1034;
    end;

    if not BalanceData.StatCaps[p1032] then
        return p1033, false;
    end;

    local u1035 = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("StatSources");
    local success, result = pcall(function() -- Line: 5513
        -- upvalues: u1035 (copy), HttpService (ref)
        local v1036 = u1035 and HttpService:JSONDecode(u1035);

        return v1036;
    end);
    local v1037 = success and result and (result[p1032] or {}) or {};
    local v1038 = 0;

    for _, v in ipairs(BalanceData.CapExempt[p1032] or {}) do
        v1038 = v1038 + (v1037[v] or 0);
    end;

    local v1039 = BalanceData.CapStat(p1032, p1033, v1038);

    return math.round(v1039 * 100) / 100, v1039 < p1033;
end;

function u19.FillStatRow(p1040, p1041, p1042, p1043) -- Line: 5525
    -- upvalues: LocalPlayer (copy), StatData (copy), u1 (copy)
    local Character = LocalPlayer.Character;
    local v1044 = (Character:GetAttribute(p1042) or 0) * 100;
    local v1045 = math.round(v1044) / 100;
    local CappedStat, v1046 = p1040:GetCappedStat(p1042, v1045);
    local v1047 = p1042 == "Health" and true or p1042 == "Mana";
    local v1048 = StatData.Flat[p1042] and "" or "%";
    local v1049;

    if CappedStat == 0 then
        v1049 = not v1047;
    else
        v1049 = false;
    end;

    local StatBonus = p1040:GetStatBonus(p1042);
    local v1050;

    if v1047 then
        local v1051 = (Character:GetAttribute("Max" .. p1042) or CappedStat) * 100;
        local v1052 = math.round(v1051) / 100;
        v1050 = `<font color="{u1[p1042]}">{CappedStat} / {v1052}</font>`;
    else
        v1050 = `<font color="{v1049 and "#5d5a52" or "#facc15"}">{CappedStat}{v1048}</font>`;

        if v1046 then
            v1050 = v1050 .. `  <font size="11" color="#6e685c">from {math.round(v1045 * 10) / 10}{v1048}</font>`;
        end;
    end;

    if StatBonus ~= 0 then
        v1050 = `<font size="11" color="{StatBonus > 0 and "#7ed957" or "#ff6a62"}">{StatBonus > 0 and "+" or ""}{StatBonus}{v1048}</font>  ` .. v1050;
    end;

    p1041.Label.Text = p1043;
    p1041.Label.TextColor3 = Color3.fromHex(v1049 and "#6e685c" or "#d6d0c2");
    p1041.Value.Text = v1050;
end;

function u19.RefreshStatCards(p1053) -- Line: 5556
    -- upvalues: InventoryHandler (copy)
    InventoryHandler:RefreshLedger(InventoryHandler.HoveredItem);
end;

function u19.GetSkillMonogram(p1054, p1055) -- Line: 5560
    local v1056 = {};

    for i in string.gmatch(p1055, "%a+") do
        local string_upper = string.upper;
        local string_sub_ret = string.sub(i, 1, 1);
        table.insert(v1056, string_upper(string_sub_ret));

        if #v1056 == 2 then
            break;
        end;
    end;

    return table.concat(v1056);
end;

function u19.GetPassiveSource(p1057, p1058) -- Line: 5569
    -- upvalues: LocalPlayer (copy), ReplicatedStorage (copy)
    local v1059 = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Class");

    if type(v1059) ~= "string" then
        return nil;
    end;

    local ClassData2 = require(ReplicatedStorage.Data.ClassData);
    local SkillNodes = require(ReplicatedStorage.Data.SkillNodes);
    local v1060 = nil;

    for i in pairs(ClassData2) do
        if type(i) == "string" and string.lower(i) == string.lower(v1059) then
            v1060 = i;
            break;
        end;
    end;

    if not v1060 then
        return nil;
    end;

    local v1061 = ClassData2[v1060];

    if type(v1061) == "table" and (type(v1061.Passives) == "table" and v1061.Passives[p1058]) then
        return "Class";
    end;

    local v1062 = SkillNodes[v1060];

    if type(v1062) == "table" then
        for _, v in pairs(v1062) do
            if type(v) == "table" and (type(v.Grants) == "table" and v.Grants.Passive == p1058) then
                return "Skill tree";
            end;
        end;
    end;

    return nil;
end;

function u19.ItemPickup(p1063, u1064, u1065, u1066) -- Line: 5599
    -- upvalues: InventoryHandler (copy)
    local function u1067() -- Line: 5600
        -- upvalues: InventoryHandler (ref), u1064 (copy), u1065 (copy), u1066 (copy)
        InventoryHandler:ShowPickup(u1064, u1065, u1066);
    end;

    if workspace:GetAttribute("CutsceneHold") then
        task.spawn(function() -- Line: 319
            -- upvalues: u1067 (copy)
            while workspace:GetAttribute("CutsceneHold") do
                workspace:GetAttributeChangedSignal("CutsceneHold"):Wait();
            end;

            u1067();
        end);

        return;
    end;

    InventoryHandler:ShowPickup(u1064, u1065, u1066);
end;

function u19.EffectiveDamage(p1068, p1069) -- Line: 5605
    -- upvalues: ReplicatedStorage (copy)
    local v1070;

    if p1069 then
        v1070 = p1069.Damage;
    else
        v1070 = p1069;
    end;

    local Character = game:GetService("Players").LocalPlayer.Character;

    if type(v1070) ~= "number" or not Character then
        return nil;
    end;

    local WeaponData = require(ReplicatedStorage.Data.WeaponData);
    local v1071 = 1;

    for _, child in Character:GetChildren() do
        local v1072 = WeaponData[child.Name];

        if type(v1072) == "table" and (v1072.BaseDamage and not child:IsA("ValueBase")) then
            v1071 = v1072.BaseDamage / 10;
            break;
        end;
    end;

    local v1073 = p1069.DamageType or "Physical";
    local v1074 = v1070 * v1071 * ((Character:GetAttribute("Damage") or 100) / 100) * (1 + (Character:GetAttribute(v1073 == "Magic" and "MagicDamage" or (v1073 == "Holy" and "HolyDamage" or "PhysDamage")) or 0) / 100) * 10;

    return math.round(v1074) / 10;
end;

function u19.DamageStyle(p1075, p1076) -- Line: 5624
    -- upvalues: u9 (copy)
    local v1077 = p1076 and p1076.DamageType or "Physical";

    return u9[v1077] or u9.Physical, v1077;
end;

function u19.TintDamageWords(p1078, p1079, u1080) -- Line: 5629
    -- upvalues: u9 (copy), u10 (copy)
    if type(p1079) ~= "string" then
        return p1079;
    end;

    local function tagOf(p1081) -- Line: 5631
        -- upvalues: u9 (ref), u10 (ref)
        local v1082 = u9[u10[string.lower(p1081)] or ""];

        if not v1082 then
            return nil;
        end;

        local Colour = v1082.Colour;

        return `<font color="rgb({math.round(Colour.R * 255)},{math.round(Colour.G * 255)},{math.round(Colour.B * 255)})">`;
    end;

    for _, v in { "or", "and" } do
        p1079 = string.gsub(p1079, "(%a+) " .. v .. " (%a+) damage", function(p1083, p1084) -- Line: 5638
            -- upvalues: u9 (ref), u10 (ref), v (copy)
            local v1085 = u9[u10[string.lower(p1083)] or ""];
            local v1086;

            if v1085 then
                local Colour = v1085.Colour;
                v1086 = `<font color="rgb({math.round(Colour.R * 255)},{math.round(Colour.G * 255)},{math.round(Colour.B * 255)})">`;
            else
                v1086 = nil;
            end;

            local v1087 = u9[u10[string.lower(p1084)] or ""];
            local v1088;

            if v1087 then
                local Colour = v1087.Colour;
                v1088 = `<font color="rgb({math.round(Colour.R * 255)},{math.round(Colour.G * 255)},{math.round(Colour.B * 255)})">`;
            else
                v1088 = nil;
            end;

            if v1086 and v1088 then
                return `{v1086}{p1083}</font> {v} {v1088}{p1084} damage</font>`;
            end;

            return nil;
        end);
    end;

    local string_gsub_ret = string.gsub(" " .. p1079, "([^>%a])(%a+) damage", function(p1089, p1090) -- Line: 5644
        -- upvalues: u9 (ref), u10 (ref)
        local v1091 = u9[u10[string.lower(p1090)] or ""];
        local v1092;

        if v1091 then
            local Colour = v1091.Colour;
            v1092 = `<font color="rgb({math.round(Colour.R * 255)},{math.round(Colour.G * 255)},{math.round(Colour.B * 255)})">`;
        else
            v1092 = nil;
        end;

        if v1092 then
            return `{p1089}{v1092}{p1090} damage</font>`;
        end;

        return nil;
    end);
    local string_sub_ret = string.sub(string_gsub_ret, 2);

    if u1080 then
        local Colour = u1080.Colour;
        local u1093 = `<font color="rgb({math.round(Colour.R * 255)},{math.round(Colour.G * 255)},{math.round(Colour.B * 255)})">`;

        local function escape(p1094) -- Line: 5652
            return string.gsub(p1094, "%p", "%%%0");
        end;

        if u1080 ~= u9.Physical then
            string_sub_ret = string.gsub(string_sub_ret, string.gsub("<font color=\"rgb(255,90,82)\">", "%p", "%%%0"), function() -- Line: 5656
                -- upvalues: u1093 (copy)
                return u1093;
            end);
        end;

        string_sub_ret = string.gsub(string_sub_ret, string.gsub(u1093, "%p", "%%%0") .. "(<b>[^<]*</b></font>) damage", function(p1095) -- Line: 5660
            -- upvalues: u1093 (copy), u1080 (copy)
            return `{u1093}{p1095} {u1093}{string.lower(u1080.Label)} damage</font>`;
        end);
    end;

    return string_sub_ret;
end;

function u19.GuessDamageType(p1096, p1097) -- Line: 5667
    -- upvalues: u10 (copy)
    local string_lower_ret = string.lower(type(p1097) == "string" and p1097 and p1097 or "");

    for i, v in u10 do
        if v ~= "Physical" and string.find(string_lower_ret, i .. " damage", 1, true) then
            return v;
        end;
    end;

    return "Physical";
end;

function u19.DamageText(p1098, p1099) -- Line: 5677
    local Damage = p1099.Damage;
    local v1100 = p1098:EffectiveDamage(p1099);

    if v1100 and math.abs(v1100 - Damage) >= 0.05 then
        return `{Damage} ({v1100})`;
    end;

    return tostring(Damage);
end;

function u19.FillSkillCard(u1101, p1102, p1103, p1104, p1105, p1106) -- Line: 5686
    -- upvalues: BestiaryData (copy), KeywordTips (copy)
    local success, result = pcall(p1106.FormatDescription, p1104, p1103 == "Action");
    local v1107 = success and result and result or (p1105.Description or "");
    local v1108 = p1105.Image or p1105.Icon;

    if (type(v1108) ~= "string" or v1108 == "") and p1103 == "Action" then
        v1108 = BestiaryData.Icons[p1104];
    end;

    local v1109;

    if type(v1108) == "string" then
        v1109 = v1108 ~= "";
    else
        v1109 = false;
    end;

    local Header = p1102.Content.Header;
    local Socket = p1102.Socket;
    Header.SkillName.Text = p1105.Name or p1104;
    local Description = p1102.Content.Description;
    local v1110 = KeywordTips.Mark(v1107);
    local v1111;

    if p1103 == "Action" and p1105.Damage then
        v1111 = u1101:DamageStyle(p1105) or nil;
    else
        v1111 = nil;
    end;

    Description.Text = u1101:TintDamageWords(v1110, v1111);
    KeywordTips.Bind(p1102.Content.Description, {
        Anchor = p1102,

        OnHover = function(p1112) -- Line: 5699, Name: OnHover
            -- upvalues: u1101 (copy)
            if p1112 then
                p1112 = u1101.MainUI.UI:FindFirstChild("SkillPreview");
            end;

            if p1112 then
                p1112.Visible = false;
            end;
        end
    });

    if p1103 == "Action" then
        Socket.Image = u1101:MoveFrameFor(p1104);
    end;

    Socket.Icon.Image = v1109 and v1108 and v1108 or "";
    Socket.Icon.Visible = v1109;
    Socket.Monogram.Visible = not v1109;
    Socket.Monogram.Text = u1101:GetSkillMonogram(p1105.Name or p1104);

    if p1103 == "Action" then
        local Well = Header.Well;
        local v1113 = p1105.Damage ~= nil;
        local v1114 = u1101:DamageStyle(p1105);
        Well.Damage.Blade.Visible = v1113;
        Well.Damage.Blade.Image = v1114.Icon;
        Well.Damage.Blade.ImageColor3 = v1114.Colour;
        Well.Damage.Value.Text = v1113 and (u1101:DamageText(p1105) or "—") or "—";
        Well.Damage.Value.TextColor3 = v1113 and v1114.Colour or Color3.fromRGB(95, 90, 81);
        local v1115 = p1105.ManaCost or 0;
        Well.Mana.Drop.Visible = v1115 ~= 0;
        Well.Mana.Value.Text = v1115 > 0 and tostring(v1115) or (v1115 < 0 and (`+{-v1115}` or "Free") or "Free");
        Well.Mana.Value.FontFace = Font.new("rbxassetid://12187606624", v1115 == 0 and Enum.FontWeight.Regular or Enum.FontWeight.Bold, v1115 == 0 and Enum.FontStyle.Italic or Enum.FontStyle.Normal);
        Well.Mana.Value.TextColor3 = v1115 == 0 and Color3.fromRGB(138, 133, 122) or Color3.fromRGB(125, 183, 255);
        local v1116 = tonumber(p1105.Cooldown) or 0;
        local Cooldown = Well:FindFirstChild("Cooldown");

        if Cooldown then
            Cooldown.Visible = v1116 > 0;
            Cooldown.Value.Text = tostring(v1116);
            Well.CooldownDivider.Visible = v1116 > 0;
        end;
    else
        local PassiveSource = u1101:GetPassiveSource(p1104);
        Header.Source.Visible = PassiveSource ~= nil;
        Header.Source.Text = PassiveSource and (`<sc>{PassiveSource}</sc>` or "") or "";
        Header.Source.TextColor3 = PassiveSource == "Class" and Color3.fromRGB(201, 191, 166) or Color3.fromRGB(185, 166, 230);
    end;
end;

function u19.RefreshSkillCards(p1117) -- Line: 5744
    -- upvalues: InventoryHandler (copy), ReplicatedStorage (copy), Storage (copy)
    local ProfilePage = InventoryHandler:GetProfilePage("Skills");

    if not ProfilePage then
        return;
    end;

    local ScrollingFrame = ProfilePage.ScrollingFrame;
    local ActionData = require(ReplicatedStorage.Data.ActionData);
    local PassiveData2 = require(ReplicatedStorage.Data.PassiveData);
    local u1118 = p1117.SkillPage == "Actives" and "Action" or "Passive";
    local v1119 = u1118 == "Action" and ActionData and ActionData or PassiveData2;

    local function countKnown(p1120, p1121) -- Line: 5753
        local v1122 = 0;

        for _, v in pairs(p1120 or {}) do
            if p1121[v] then
                v1122 = v1122 + 1;
            end;
        end;

        return v1122;
    end;

    for _, child in ProfilePage.Top.Modes:GetChildren() do
        if child:IsA("GuiButton") then
            local v1123 = child.Name == p1117.SkillPage;
            local Content = child.Content;
            child.Plate.ImageColor3 = v1123 and Color3.fromRGB(232, 220, 192) or Color3.fromRGB(120, 113, 100);
            Content.Marker.ImageColor3 = v1123 and Color3.fromRGB(232, 220, 192) or Color3.fromRGB(96, 92, 82);
            Content.Label.TextColor3 = v1123 and Color3.fromRGB(236, 230, 214) or Color3.fromRGB(138, 133, 122);
            local Amount = Content.Count.Amount;
            local v1124;

            if child.Name == "Actives" then
                v1124 = 0;

                for _, v in pairs(p1117.PlayerClient.Actions or {}) do
                    if ActionData[v] then
                        v1124 = v1124 + 1;
                    end;
                end;

                if not v1124 then
                    v1124 = 0;

                    for i, v in pairs(p1117.PlayerClient.Passives or {}) do
                        if PassiveData2[v] then
                            v1124 = v1124 + 1;
                        end;
                    end;
                end;
            else
                v1124 = 0;

                for i, v in pairs(p1117.PlayerClient.Passives or {}) do
                    if PassiveData2[v] then
                        v1124 = v1124 + 1;
                    end;
                end;
            end;

            Amount.Text = v1124;
        end;
    end;

    local v1125 = {};

    for _, v in pairs(u1118 == "Action" and p1117.PlayerClient.Actions or p1117.PlayerClient.Passives or {}) do
        local v1126 = v1119[v];

        if v1126 then
            local v1127 = v1126.ManaCost or 0;
            local v1128;

            if u1118 == "Passive" then
                v1128 = p1117:GetPassiveSource(v);
            else
                v1128 = false;
            end;

            local v1129 = {
                Key = v,
                Entry = v1126,
                Label = v1126.Name or v
            };

            if v1127 < 0 then
                v1127 = -v1127 or v1127;
            end;

            v1129.Cost = v1127;
            v1129.Rank = v1128 == "Class" and 1 or (v1128 == "Skill tree" and 2 or 3);
            table.insert(v1125, v1129);
        end;
    end;

    table.sort(v1125, function(p1130, p1131) -- Line: 5786
        -- upvalues: u1118 (copy)
        if u1118 == "Action" and p1130.Cost ~= p1131.Cost then
            return p1130.Cost < p1131.Cost;
        end;

        if u1118 == "Passive" and p1130.Rank ~= p1131.Rank then
            return p1130.Rank < p1131.Rank;
        end;

        return p1130.Label < p1131.Label;
    end);
    local v1132 = u1118 == "Action" and Storage.UI.SkillCardTemplate or Storage.UI.PassiveCardTemplate;
    local v1133 = {};

    for i, v in ipairs(v1125) do
        v1133[v.Key] = true;
        local v1134 = ScrollingFrame:FindFirstChild(v.Key);

        if v1134 and v1134:GetAttribute("CardKind") ~= u1118 then
            v1134:Destroy();
            v1134 = nil;
        end;

        local v1135 = v1134 or v1132:Clone();
        v1135:SetAttribute("CardKind", u1118);
        v1135.Name = v.Key;
        v1135.LayoutOrder = i;
        v1135.Parent = ScrollingFrame;
        p1117:FillSkillCard(v1135, u1118, v.Key, v.Entry, v1119);
        p1117:BindSkillPreview(v1135, u1118, v.Key);
    end;

    for _, child in ScrollingFrame:GetChildren() do
        if child:IsA("Frame") and not v1133[child.Name] then
            child:Destroy();
        end;
    end;

    ScrollingFrame.Empty.Visible = #v1125 == 0;
end;

function u19.HideSkillPreview(p1136) -- Line: 5822
    -- upvalues: KeywordTips (copy)
    local SkillPreview = p1136.MainUI.UI:FindFirstChild("SkillPreview");

    if SkillPreview then
        SkillPreview.Visible = false;
    end;

    KeywordTips.Hide();
end;

function u19.PointerBetween(p1137, p1138, p1139) -- Line: 5830
    -- upvalues: UserInputService (copy), GuiService (copy)
    if not (p1138 and (p1138.Parent and p1139)) then
        return false;
    end;

    local v1140 = UserInputService:GetMouseLocation() - GuiService:GetGuiInset();
    local AbsolutePosition = p1138.AbsolutePosition;
    local v1141 = p1138.AbsolutePosition + p1138.AbsoluteSize;
    local AbsolutePosition2 = p1139.AbsolutePosition;
    local v1142 = p1139.AbsolutePosition + p1139.AbsoluteSize;
    local v1143, v1144, v1145, v1146;

    if math.min(v1141.X, v1142.X) > math.max(AbsolutePosition.X, AbsolutePosition2.X) then
        v1143 = math.max(AbsolutePosition.X, AbsolutePosition2.X);
        v1144 = math.min(v1141.X, v1142.X);
        v1145 = math.min(v1141.Y, v1142.Y);
        v1146 = math.max(AbsolutePosition.Y, AbsolutePosition2.Y);
    else
        if math.min(v1141.Y, v1142.Y) <= math.max(AbsolutePosition.Y, AbsolutePosition2.Y) then
            return false;
        end;

        v1145 = math.max(AbsolutePosition.Y, AbsolutePosition2.Y);
        v1146 = math.min(v1141.Y, v1142.Y);
        v1143 = math.min(v1141.X, v1142.X);
        v1144 = math.max(AbsolutePosition.X, AbsolutePosition2.X);
    end;

    if v1144 >= v1143 then
        local v1147 = v1143;
        v1143 = v1144;
        v1144 = v1147;
    end;

    if v1146 >= v1145 then
        local v1148 = v1145;
        v1145 = v1146;
        v1146 = v1148;
    end;

    local v1149;

    if v1144 <= v1140.X and (v1140.X <= v1143 and v1146 <= v1140.Y) then
        v1149 = v1140.Y <= v1145;
    else
        v1149 = false;
    end;

    return v1149;
end;

function u19.HoldsSkillPreview(p1150, p1151) -- Line: 5854
    local LingerAnchor = p1150.LingerAnchor;
    local SkillPreview = p1150.MainUI.UI:FindFirstChild("SkillPreview");

    if LingerAnchor and (LingerAnchor ~= p1151 and (SkillPreview and SkillPreview.Visible)) then
        return p1150:PointerOver(SkillPreview) or p1150:PointerBetween(LingerAnchor, SkillPreview);
    end;

    return false;
end;

function u19.LeaveSkillPreview(u1152, u1153) -- Line: 5863
    -- upvalues: RunService (copy), KeywordTips (copy)
    local SkillPreview = u1152.MainUI.UI:FindFirstChild("SkillPreview");

    if not (SkillPreview and SkillPreview.Visible) then
        return;
    end;

    u1152.PreviewLinger = (u1152.PreviewLinger or 0) + 1;
    local PreviewLinger = u1152.PreviewLinger;
    local SkillPreviewToken = u1152.SkillPreviewToken;
    u1152.LingerAnchor = u1153;
    task.spawn(function() -- Line: 5872
        -- upvalues: SkillPreview (copy), PreviewLinger (copy), u1152 (copy), SkillPreviewToken (copy), RunService (ref), KeywordTips (ref), u1153 (copy)
        local v1154 = 0;
        local v1155 = 0;

        while SkillPreview.Visible and (PreviewLinger == u1152.PreviewLinger and SkillPreviewToken == u1152.SkillPreviewToken) do
            local v1156 = RunService.Heartbeat:Wait();
            local PendingPreview = u1152.PendingPreview;

            if u1152:PointerOver(SkillPreview) or KeywordTips.IsHovering() then
                v1154 = 0;
                v1155 = 0;
            elseif PendingPreview and u1152:PointerOver(PendingPreview.Label) then
                v1154 = v1154 + v1156;

                if v1154 > 0.45 then
                    u1152.PendingPreview = nil;
                    u1152.LingerAnchor = nil;
                    u1152:ShowSkillPreview(PendingPreview.Kind, PendingPreview.Name, PendingPreview.Label, PendingPreview.Placement);

                    return;
                end;
            elseif u1152:PointerBetween(u1153, SkillPreview) then
                v1154 = 0;
                v1155 = 0;
            else
                v1155 = v1155 + v1156;

                if v1155 > 0.2 then
                    if PreviewLinger == u1152.PreviewLinger and SkillPreviewToken == u1152.SkillPreviewToken then
                        u1152:HideSkillPreview();
                    end;

                    break;
                end;
            end;
        end;

        if PreviewLinger == u1152.PreviewLinger then
            u1152.LingerAnchor = nil;
        end;
    end);
end;

function u19.GetAttributeColour(p1157, p1158) -- Line: 5911
    -- upvalues: InventoryHandler (copy)
    local ProfilePage = InventoryHandler:GetProfilePage("Stats");

    if ProfilePage then
        ProfilePage = ProfilePage.Attributes:FindFirstChild(p1158);
    end;

    return ProfilePage and ProfilePage:GetAttribute("Colour") or Color3.new(1, 1, 1);
end;

function u19.BindAttributePreview(p1159, p1160, p1161) -- Line: 5917
end;

function u19.PositionAttributePreview(p1162, p1163, p1164) -- Line: 5920
end;

function u19.HideAttributePreview(p1165) -- Line: 5923
    -- upvalues: InventoryHandler (copy)
    InventoryHandler:HideTip();
end;

function u19.ShowAttributePreview(p1166, p1167) -- Line: 5927
end;

function u19.GetSkillPreviewContent(p1168, p1169, p1170) -- Line: 5930
    -- upvalues: LocalPlayer (copy), StatData (copy), EffectData (copy), InputMode (copy), ReplicatedStorage (copy)
    if p1169 == "Points" then
        local v1171 = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("StatPoints") or 0;
        local v1172 = {};

        for _, v in ipairs({ "Strength", "Constitution", "Dexterity", "Intelligence", "Faith" }) do
            local v1173 = StatData.AttributeInfo and StatData.AttributeInfo[v];
            local v1174 = `<font color="#{p1168:GetAttributeColour(v):ToHex()}"><b>{v}</b></font>  {v1173 and v1173.Role or ""}`;
            table.insert(v1172, v1174);
        end;

        return "Attribute Points", `You have {EffectData.Highlight(tostring(v1171), EffectData.Colours.Value)} unspent {v1171 == 1 and "point" or "points"}. You earn more each time you level up.\n\nAt camp, {InputMode.IsGamepad() and "pick" or "click"} the + on an attribute to spend one. {InputMode.IsGamepad() and "Select" or "Hover"} an attribute to see exactly what a point gives.\n\n` .. table.concat(v1172, "\n");
    end;

    if p1169 ~= "Stat" then
        local v1175 = p1169 == "Action" and require(ReplicatedStorage.Data.ActionData) or require(ReplicatedStorage.Data.PassiveData);
        local v1176 = v1175[p1170];

        if v1176 then
            return v1176.Name or p1170, v1175.FormatDescription(p1170);
        end;

        return nil;
    end;

    local v1177 = StatData.Stats[p1170];

    if not v1177 then
        return nil;
    end;

    local v1178 = StatData.FormatDescription(p1170);
    local StatBreakdown = p1168:GetStatBreakdown(p1170);

    if StatBreakdown then
        v1178 = v1178 .. "\n\n" .. StatBreakdown or v1178;
    end;

    return v1177, v1178;
end;

local u1179 = {
    Action = {
        Label = "ACTIVE SKILL",
        Colour = Color3.fromRGB(240, 178, 122)
    },
    Passive = {
        Label = "PASSIVE",
        Colour = Color3.fromRGB(185, 166, 230)
    },
    Stat = {
        Label = "STAT",
        Colour = Color3.fromRGB(201, 192, 168)
    },
    Points = {
        Label = "ATTRIBUTES",
        Colour = Color3.fromRGB(246, 214, 144)
    },
    Variant = {
        Label = "ENEMY MODIFIER",
        Colour = Color3.fromRGB(240, 178, 122)
    }
};
local u1180 = { "Damage", "PhysDamage", "MagicDamage", "CritChance", "CritDamage", "Lifesteal", "DodgeChance", "BlockChance", "BlockAmount", "Threat", "Healing", "ManaRegen", "InitiativeBonus", "Strength", "Constitution", "Dexterity", "Intelligence", "Faith" };

function u19.FormatEffectLine(p1181, p1182, p1183, p1184, p1185) -- Line: 5971
    -- upvalues: EffectData (copy)
    local v1186 = EffectData.Get(p1182);
    local v1187 = v1186.Description or "";
    local v1188 = nil;

    for i in string.gmatch(v1187 .. " ", "(.-[%.!?])%s+") do
        if string.find(i, "{", 1, true) or #i > 34 then
            v1188 = i;
            break;
        end;
    end;

    local v1189 = v1188 or v1187;

    if not p1183 then
        local string_gsub_ret = string.gsub(v1189, ",? with {Turns} left", "");
        local string_gsub_ret2 = string.gsub(string_gsub_ret, " for {Turns}", "");
        local string_gsub_ret3 = string.gsub(string_gsub_ret2, "%s*Lasts {Turns}%.", "");
        local string_gsub_ret4 = string.gsub(string_gsub_ret3, "%s*{Turns} left%.", "");
        v1189 = string.gsub(string_gsub_ret4, "%s*Fades in {Turns}[^%.]*%.", "");
    end;

    local v1190 = p1183 or (v1186.DefaultLength or 1);
    local v1191 = p1184 or 1;
    local v1192 = v1186.DamagePerStack or 0;
    local u1193 = {
        Stacks = tostring(v1191),
        MaxStacks = tostring(v1186.MaxStacks or "-"),
        PerStack = tostring(v1192),
        Damage = tostring(v1191 * v1192),
        Remaining = tostring(v1191 * v1192 * v1190),
        Dodge = tostring(v1186.Dodge or 0) .. "%",
        Turns = v1190 == 1 and "1 turn" or `{v1190} turns`,
        Length = tostring(v1190),
        Percent = p1185 or tostring(v1186.Percent or 0) .. "%",
        Block = tostring(v1186.Block or 0) .. (string.find(v1189, "{Block}%", 1, true) and "" or "%"),
        Threat = ((v1186.Threat or 0) > 0 and "+" or "") .. tostring(v1186.Threat or 0),
        HealthCut = string.format("%.1f%%", (v1186.HealthPerTurn or 0) * v1190 * 100)
    };

    return string.gsub(v1189, "{(%w+)}", function(p1194) -- Line: 6006
        -- upvalues: u1193 (copy), EffectData (ref)
        local v1195 = u1193[p1194];

        if v1195 == nil then
            return "{" .. p1194 .. "}";
        end;

        return EffectData.Highlight(v1195, EffectData.Colours.Value);
    end);
end;

function u19.DescribeEffect(p1196, p1197, p1198, p1199) -- Line: 6014
    -- upvalues: EffectData (copy)
    local v1200 = EffectData.Get(p1197);
    local v1201 = nil;
    local v1202 = nil;
    local string_match_ret = string.match(p1198, "{@" .. p1197 .. "}[^{]-for {(%w+)}");

    if string_match_ret then
        string_match_ret = tonumber(p1199[string_match_ret]);
    end;

    if string_match_ret then
        v1201 = string_match_ret;
    elseif string.find(p1198, "{@" .. p1197 .. "} until your next turn", 1, true) then
        v1202 = "UNTIL YOUR TURN";
    elseif string.find(p1198, "{@" .. p1197 .. "} for the rest of the fight", 1, true) then
        v1202 = "WHOLE FIGHT";
    elseif v1200.DefaultLength and v1200.DefaultLength < 99 then
        v1201 = v1200.DefaultLength;
    elseif v1200.DefaultLength then
        v1202 = "WHOLE FIGHT";
    end;

    if v1201 then
        v1202 = v1201 == 1 and "1 TURN" or `{v1201} TURNS`;
    end;

    local string_match_ret2 = string.match(p1198, "{(%w+)} stacks? of {@" .. p1197 .. "}");

    if string_match_ret2 then
        string_match_ret2 = tonumber(p1199[string_match_ret2]);
    end;

    return {
        Name = p1197,
        Data = v1200,
        Duration = v1202,
        Stacks = string_match_ret2,
        Line = p1196:FormatEffectLine(p1197, v1201, string_match_ret2, p1199 and (p1199[p1197 .. "Percent"] and tostring(p1199[p1197 .. "Percent"])) or nil)
    };
end;

function u19.GetVariantColour(p1203, p1204) -- Line: 6044
    return (p1204.GradientA or Color3.new(1, 1, 1)):Lerp(Color3.new(1, 1, 1), 0.4);
end;

function u19.FormatVariantBonus(p1205, p1206) -- Line: 6048
    if type(p1206) ~= "number" or p1206 <= 1 then
        return nil;
    end;

    if p1206 >= 2 and p1206 % 1 == 0 then
        return `×{p1206}`;
    end;

    return `+{math.round((p1206 - 1) * 100)}%`;
end;

function u19.GetVariantPreviewData(p1207, p1208) -- Line: 6056
    -- upvalues: VariantData (copy), PassiveData (copy), EffectData (copy), u1180 (copy), StatData (copy)
    local v1209 = VariantData.DreadAffixes and VariantData.DreadAffixes[p1208];
    local v1210 = v1209 or VariantData[p1208];

    if type(v1210) ~= "table" then
        return nil;
    end;

    local v1211 = {
        Kind = "Variant",
        ExtraTitle = "CHANGES",
        Title = v1210.Label or p1208,
        KindLabel = v1209 and "DREAD AFFIX" or nil,
        Colour = p1207:GetVariantColour(v1210),
        Icon = v1210.Icon,
        Effects = {},
        XPBonus = p1207:FormatVariantBonus(v1210.XPMultiplier),
        GoldBonus = p1207:FormatVariantBonus(v1210.GoldMultiplier)
    };
    local v1212 = {};
    local v1213 = {};

    for _, v in ipairs(v1210.Passives or {}) do
        local v1214 = PassiveData[v];

        if type(v1214) == "table" then
            table.insert(v1212, PassiveData.FormatDescription(v));
            local v1215 = type(v1214.Description) == "string" and (v1214.Description or "") or "";
            local v1216 = type(v1214.Values) == "table" and (v1214.Values or {}) or {};

            for i in string.gmatch(v1215, "{@(%w+)}") do
                if not v1213[i] then
                    v1213[i] = true;
                    table.insert(v1211.Effects, p1207:DescribeEffect(i, v1215, v1216));
                end;
            end;
        end;
    end;

    local v1217 = {};

    for i, v in v1210.AttackEffects or {} do
        local v1218 = {
            Name = i
        };
        local v1219;

        if type(v) == "table" then
            v1219 = tonumber(v.Length) or nil;
        else
            v1219 = nil;
        end;

        v1218.Length = v1219;
        table.insert(v1217, v1218);
    end;

    table.sort(v1217, function(p1220, p1221) -- Line: 6091
        return p1220.Name < p1221.Name;
    end);

    for _, v in ipairs(v1217) do
        local Length = v.Length;
        local v1222 = tonumber(v1210.ProcChance) or 100;
        local v1223 = (v1222 < 100 and v1222 .. "% chance its attacks inflict {@" or "Its attacks inflict {@") .. v.Name .. "}" .. (Length and " for {Turns}." or ".");
        local v1224;

        if Length then
            v1224 = Length == 1 and "1 turn" or (`{Length} turns` or nil);
        else
            v1224 = nil;
        end;

        table.insert(v1212, EffectData.FormatTemplate(v1223, {
            Turns = v1224
        }));

        if not v1213[v.Name] then
            v1213[v.Name] = true;
            table.insert(v1211.Effects, p1207:DescribeEffect(v.Name, v1223, {
                Turns = Length
            }));
        end;
    end;

    v1211.Description = table.concat(v1212, "\n");
    local v1225 = {};

    for i, v in v1210.StatAddons or {} do
        if type(v) == "number" then
            v1225[i] = (v1225[i] or 0) + v;
        end;
    end;

    if type(v1210.InitiativeBonus) == "number" and v1210.InitiativeBonus ~= 0 then
        v1225.InitiativeBonus = (v1225.InitiativeBonus or 0) + v1210.InitiativeBonus;
    end;

    local v1226 = {};
    local v1227 = {};

    for _, v in ipairs(u1180) do
        if v1225[v] then
            table.insert(v1226, v);
            v1227[v] = true;
        end;
    end;

    local v1228 = {};

    for i in v1225 do
        if not v1227[i] then
            table.insert(v1228, i);
        end;
    end;

    table.sort(v1228);

    for _, v in ipairs(v1228) do
        table.insert(v1226, v);
    end;

    local v1229 = {};

    for _, v in ipairs(v1226) do
        local v1230 = v1225[v];

        if v1230 ~= 0 then
            local v1231 = StatData.Attributes[v] ~= nil and true or StatData.Flat[v] == true;
            local math_abs_ret = math.abs(v1230);
            local v1232 = tostring(math_abs_ret);
            local v1233 = EffectData.Highlight((v1230 > 0 and "+" or "-") .. v1232 .. (v1231 and "" or "%"), EffectData.Colours.Value) .. "  " .. (StatData.Stats[v] or v);
            table.insert(v1229, v1233);
        end;
    end;

    v1211.Extra = #v1229 > 0 and table.concat(v1229, "\n") or nil;

    return v1211;
end;

function u19.MegaName(p1234, p1235) -- Line: 6147
    -- upvalues: LocalPlayer (copy)
    local Allies = workspace:FindFirstChild("Allies");

    for _, v in Allies and Allies:GetChildren() or {} do
        if v:GetAttribute("SoulKind") == (p1235 or "Mega") and (v:GetAttribute("Owner") == LocalPlayer.Name and not v:GetAttribute("Dead")) then
            return v.Name:gsub("_%w+$", "");
        end;
    end;

    return nil;
end;

function u19.GetSkillPreviewData(p1236, p1237, p1238) -- Line: 6157
    -- upvalues: StatData (copy), ReplicatedStorage (copy), LocalPlayer (copy)
    if p1237 == "Oath" then
        return p1236.OathSeal and p1236.OathSeal:PreviewData() or nil;
    end;

    if p1237 == "EnemyMove" then
        return p1236:GetEnemyMovePreviewData(p1238);
    end;

    if p1237 == "Variant" then
        return p1236:GetVariantPreviewData(p1238);
    end;

    if p1237 == "Points" then
        local SkillPreviewContent, v1239 = p1236:GetSkillPreviewContent(p1237, p1238);

        return SkillPreviewContent and {
            Title = SkillPreviewContent,
            Kind = p1237,
            Description = v1239
        } or nil;
    end;

    if p1237 == "Stat" or p1237 == "TargetStat" then
        local v1240 = StatData.Stats[p1238];

        if not v1240 then
            return nil;
        end;

        local v1241;

        if p1237 == "Stat" then
            v1241 = p1236:GetStatBreakdown(p1238) or nil;
        else
            v1241 = nil;
        end;

        return {
            Kind = "Stat",
            Title = v1240,
            Description = StatData.FormatDescription(p1238),
            Extra = v1241 and string.gsub(v1241, "^<b>Where it comes from:</b>\n", "") or nil
        };
    end;

    local v1242 = p1237 == "Action" and require(ReplicatedStorage.Data.ActionData) or require(ReplicatedStorage.Data.PassiveData);
    local v1243 = v1242[p1238];

    if not v1243 then
        return nil;
    end;

    local success, result = pcall(v1242.FormatDescription, p1238, p1237 == "Action");
    local v1244 = {
        Title = v1243.Name or p1238,
        Kind = p1237,
        Description = success and result and result or (v1243.Description or ""),
        Icon = v1243.Image or v1243.Icon,
        Effects = {}
    };

    if p1237 == "Action" and p1238:find("MegaTwin$") then
        v1244.Title = p1236:MegaName("MegaTwin") or v1244.Title;
    elseif p1237 == "Action" and p1238:find("Mega$") then
        v1244.Title = p1236:MegaName() or v1244.Title;
    end;

    if p1237 ~= "Action" then
        v1244.Source = p1236:GetPassiveSource(p1238);

        return v1244;
    end;

    v1244.Damage = v1243.Damage;
    local v1245;

    if v1243.Damage then
        v1245 = p1236:DamageText(v1243) or nil;
    else
        v1245 = nil;
    end;

    v1244.DamageText = v1245;
    v1244.DamageType = v1243.DamageType or "Physical";
    v1244.ManaCost = v1243.ManaCost or 0;
    v1244.SelfCast = v1243.SelfCast;
    v1244.Cooldown = v1243.Cooldown;
    local v1246;

    if v1242.GetScaling then
        local GetScaling = v1242.GetScaling;
        local v1247 = LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Class");
        v1246 = GetScaling(p1238, v1247) or nil;
    else
        v1246 = nil;
    end;

    v1244.Scaling = v1246;
    p1236:ApplySkillTreeToPreview(v1244, p1238, v1243);

    return v1244;
end;

local u1248 = { {
        Key = "KnifeMana",
        Label = "MANA PER KNIFE"
    }, {
        Key = "BlessMana",
        Label = "MANA PER BLESSING"
    } };

function u19.FindUpgradeNode(p1249, p1250, p1251) -- Line: 6218
    -- upvalues: ReplicatedStorage (copy)
    local SkillNodes = require(ReplicatedStorage.Data.SkillNodes);
    local v1252 = {};

    if p1250 then
        table.insert(v1252, p1250);
    end;

    for i in SkillNodes.Oaths or {} do
        if i ~= p1250 then
            table.insert(v1252, i);
        end;
    end;

    for _, v in v1252 do
        local v1253 = SkillNodes[v];

        for _, v2 in type(v1253) == "table" and v1253 and v1253 or {} do
            if type(v2) == "table" and (type(v2.Grants) == "table" and v2.Grants.Upgrade == p1251) then
                return v2;
            end;
        end;

        for _, v2 in SkillNodes.Oaths and (SkillNodes.Oaths[v] or {}) or {} do
            for _, v3 in v2.Picks or {} do
                if v3.Upgrade == p1251 then
                    return v3;
                end;
            end;
        end;
    end;

    return nil;
end;

function u19.ApplySkillTreeToPreview(p1254, p1255, p1256, p1257) -- Line: 6247
    -- upvalues: u1248 (copy), LocalPlayer (copy), ReplicatedStorage (copy), EffectData (copy)
    for _, v in u1248 do
        local v1258 = p1257.Values and tonumber(p1257.Values[v.Key]);

        if v1258 and (p1257.ManaCost or 0) == 0 then
            p1255.ManaPer = v1258;
            p1255.ManaPerLabel = v.Label;
            break;
        end;
    end;

    local success, result = pcall(p1254.DeckCharacter, p1254);
    local v1259 = success and result and result or LocalPlayer.Character;
    local UpgradeData = require(ReplicatedStorage.Data.UpgradeData);
    local Parse = UpgradeData.Parse;
    local v1260;

    if v1259 then
        v1260 = v1259:GetAttribute("Upgrades");
    else
        v1260 = v1259;
    end;

    local v1261 = Parse(v1260);

    if not next(v1261) then
        return;
    end;

    p1255.ManaCost = UpgradeData.GetManaCost(p1256, p1257.ManaCost or 0, v1261);

    if p1257.Cooldown then
        p1255.Cooldown = UpgradeData.GetCooldown(p1256, p1257.Cooldown, v1261);
    end;

    local v1262 = v1259:GetAttribute("Class") or LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Class");
    local v1263 = {};

    for i in v1261 do
        local v1264 = UpgradeData[i];

        if type(v1264) == "table" and v1264.Action == p1256 then
            local v1265 = p1254:FindUpgradeNode(v1262, i);
            local v1266 = v1265 and v1265.Title or (v1264.Name or i);

            if v1265 then
                v1265 = v1265.Description;
            end;

            local v1267 = EffectData.Highlight(v1266, EffectData.Colours.Value);
            table.insert(v1263, v1267 .. (v1265 and "  " .. v1265 or ""));

            if v1264.Effect and v1264.Percent then
                local math_max_ret = math.max(1, (v1264.Length or 2) - 1);
                local Effects = p1255.Effects;
                local Effect = v1264.Effect;
                local v1268 = "{@" .. v1264.Effect .. "} for {Turns}";
                local v1269 = {
                    Turns = math_max_ret,
                    [v1264.Effect .. "Percent"] = `{v1264.Percent}%`
                };
                table.insert(Effects, p1254:DescribeEffect(Effect, v1268, v1269));
            end;
        end;
    end;

    table.sort(v1263);

    if #v1263 > 0 then
        p1255.Extra = table.concat(v1263, "\n");
        p1255.ExtraTitle = "FROM YOUR SKILL TREE";
    end;
end;

function u19.FillSkillPreview(u1270, p1271, p1272) -- Line: 6287
    -- upvalues: u1179 (copy), u9 (copy), TextService (copy), RunService (copy), KeywordTips (copy), ScalingChips (copy)
    local v1273 = u1179[p1272.Kind] or u1179.Stat;
    local Body = p1271.Body;
    p1271:SetAttribute("FactsWidth", nil);
    local Head = Body.Head;
    local Color3_new_ret = Color3.new(1, 1, 1);
    local Label = v1273.Label;
    local v1274;

    if p1272.Kind == "Passive" and p1272.Source then
        v1274 = `PASSIVE  ·  {string.upper(p1272.Source)}`;
    else
        v1274 = p1272.Kind == "Action" and p1272.SelfCast and "ACTIVE SKILL  ·  ON YOURSELF" or Label;
    end;

    if p1272.KindLabel then
        v1274 = p1272.KindLabel;
    end;

    local v1275;

    if p1272.Kind == "Action" and p1272.Damage ~= nil then
        v1275 = u9[p1272.DamageType or "Physical"] or nil;
    else
        v1275 = nil;
    end;

    Head.Info.Kind.RichText = true;

    if v1275 then
        v1274 = v1274 .. `  ·  <font color="#{v1275.Colour:ToHex()}">{v1275.Label}</font>`;
    end;

    local v1276 = p1272.Colour or v1273.Colour;
    local v1277 = p1272.Kind == "Variant";
    Head.Info.Title.Text = p1272.Title;
    Head.Info.Kind.Text = v1274;
    Head.Info.Kind.TextColor3 = v1276;
    p1271.Band.BackgroundColor3 = v1276;
    p1271.TopLine.BackgroundColor3 = v1276;
    local v1278 = p1272.Kind == "Action" and true or (p1272.Kind == "Passive" and true or v1277);
    Head.Socket.Visible = v1278;
    Head.Backdrop.Visible = v1278;
    Head.Info.Position = UDim2.fromOffset(v1278 and 72 or 0, 0);
    Head.Info.Size = UDim2.new(1, v1278 and -72 or 0, 1, 0);
    Head.Size = UDim2.new(1, 0, 0, v1278 and 58 or 50);
    local Icon = p1272.Icon;
    local v1279;

    if type(Icon) == "string" then
        v1279 = Icon ~= "";
    else
        v1279 = false;
    end;

    Head.Socket.Icon.Image = v1279 and Icon and Icon or "";
    Head.Socket.Icon.Visible = v1279;
    Head.Socket.Icon.ResampleMode = v1277 and Enum.ResamplerMode.Pixelated or Enum.ResamplerMode.Default;
    Head.Socket.Icon.Size = v1277 and UDim2.fromOffset(32, 32) or UDim2.fromOffset(40, 40);
    Head.Socket.Icon.ImageColor3 = v1277 and v1276 and v1276 or Color3.fromRGB(236, 230, 214);

    if v1278 then
        v1278 = not v1279;
    end;

    Head.Socket.Monogram.Visible = v1278;
    Head.Socket.Monogram.Text = u1270:GetSkillMonogram(p1272.Title);
    local Facts = Body.Facts;
    local XP = Facts:FindFirstChild("XP");
    local Gold = Facts:FindFirstChild("Gold");

    if v1277 then
        if p1272.XPBonus == nil and p1272.GoldBonus == nil or XP == nil then
            v1277 = false;
        else
            v1277 = Gold ~= nil;
        end;
    end;

    Facts.Visible = p1272.Kind == "Action" and true or v1277;
    Facts.Mana.Visible = p1272.Kind == "Action";

    if XP and Gold then
        local v1280;

        if v1277 then
            v1280 = p1272.XPBonus ~= nil;
        else
            v1280 = v1277;
        end;

        XP.Visible = v1280;
        local v1281;

        if v1277 then
            v1281 = p1272.GoldBonus ~= nil;
        else
            v1281 = v1277;
        end;

        Gold.Visible = v1281;
    end;

    if v1277 then
        Facts.Damage.Visible = false;
        local v1282;

        if p1272.XPBonus == nil then
            v1282 = false;
        else
            v1282 = p1272.GoldBonus ~= nil;
        end;

        local UDim2_new_ret = UDim2.new(v1282 and 0.5 or 1, v1282 and -5 or 0, 1, 0);
        XP.Value.Text = p1272.XPBonus or "";
        Gold.Value.Text = p1272.GoldBonus or "";
        XP.Size = UDim2_new_ret;
        Gold.Size = UDim2_new_ret;
    end;

    local Cooldown = Facts:FindFirstChild("Cooldown");
    local v1283 = p1272.Kind == "Action" and (tonumber(p1272.Cooldown) or 0) or 0;

    if Cooldown then
        Cooldown.Visible = v1283 > 0;
        Cooldown.Value.Text = tostring(v1283);
        Cooldown.Label.Visible = false;
        Cooldown.Size = UDim2.new(0, 70, 1, 0);
    end;

    if p1272.Kind == "Action" then
        local v1284 = p1272.Damage ~= nil;
        local v1285 = v1283 > 0 and 80 or 0;
        Facts.Damage.Visible = v1284;
        Facts.Damage.Size = UDim2.new(0.5, -5 - v1285 / 2, 1, 0);
        local v1286 = v1284 and (p1272.DamageText or (tostring(p1272.Damage) or "")) or "";
        local string_match_ret, v1287 = string.match(v1286, "^(%S+) %((.+)%)$");
        Facts.Damage.Value.RichText = true;
        local v1288 = u9[p1272.DamageType or "Physical"] or u9.Physical;
        local Value = Facts.Damage.Value;

        if string_match_ret then
            v1286 = `{string_match_ret} <font size="16" color="{v1288.Total}">({v1287})</font>` or v1286;
        end;

        Value.Text = v1286;
        Facts.Damage.Value.TextColor3 = v1288.Colour;
        Facts.Damage.Icon.Image = v1288.Icon;
        Facts.Damage.Icon.ImageColor3 = v1288.Colour;
        Facts.Damage.Label.Text = v1288.Label;
        Facts.Damage.Label.TextColor3 = v1288.Colour:Lerp(Color3.fromRGB(168, 160, 144), 0.45);
        local v1289 = p1272.ManaCost or 0;
        local v1290;

        if v1289 == 0 then
            v1290 = p1272.ManaPer or nil;
        else
            v1290 = nil;
        end;

        if v1284 then
            v1285 = v1285 / 2 or v1285;
        end;

        Facts.Mana.Size = UDim2.new(v1284 and 0.5 or 1, (v1284 and -5 or 0) - v1285, 1, 0);
        Facts.Mana.Value.Text = v1290 and tostring(v1290) or v1289 > 0 and tostring(v1289) or (v1289 < 0 and (`+{-v1289}` or "Free") or "Free");
        Facts.Mana.Label.Text = v1290 and p1272.ManaPerLabel or (v1289 < 0 and "MANA RESTORED" or "MANA");

        local function measure(p1291, p1292) -- Line: 6379
            -- upvalues: TextService (ref)
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams.Text = p1291.Text;
            GetTextBoundsParams.Font = p1291.FontFace;
            GetTextBoundsParams.Size = p1291.TextSize;
            GetTextBoundsParams.Width = 10000;
            GetTextBoundsParams.RichText = p1292 == true;
            local success, result = pcall(function() -- Line: 6386
                -- upvalues: TextService (ref), GetTextBoundsParams (copy)
                return TextService:GetTextBoundsAsync(GetTextBoundsParams);
            end);

            return success and result.X or #p1291.Text * p1291.TextSize * 0.6;
        end;

        local function need(p1293, p1294) -- Line: 6391
            -- upvalues: measure (copy)
            local v1295 = p1293.Value.Position.X.Offset + measure(p1293.Value, p1294) + 10 + measure(p1293.Label) + 12;

            return math.ceil(v1295);
        end;

        local v1296 = v1283 > 0 and 70 or 0;
        local Mana = Facts.Mana;
        local v1297 = Mana.Value.Position.X.Offset + measure(Mana.Value, nil) + 10 + measure(Mana.Label) + 12;
        local math_ceil_ret = math.ceil(v1297);
        local v1298;

        if v1284 then
            local Damage = Facts.Damage;
            local v1299 = Damage.Value.Position.X.Offset + measure(Damage.Value, true) + 10 + measure(Damage.Label) + 12;
            v1298 = math.ceil(v1299) or 0;
        else
            v1298 = 0;
        end;

        local v1300 = 10 * ((v1284 and 2 or 1) + (v1283 > 0 and 1 or 0) - 1);
        local math_max_ret = math.max(324, v1298 + math_ceil_ret + v1296 + v1300);

        if v1284 then
            Facts.Mana.Size = UDim2.new(0, math_ceil_ret, 1, 0);
            Facts.Damage.Size = UDim2.new(0, math_max_ret - math_ceil_ret - v1296 - v1300, 1, 0);
        else
            Facts.Mana.Size = UDim2.new(0, math_max_ret - v1296 - v1300, 1, 0);
        end;

        p1271:SetAttribute("FactsWidth", math_max_ret + 48);
        Facts.Damage.Label.Visible = true;
        Facts.Mana.Label.Visible = true;
        u1270.FactsToken = (u1270.FactsToken or 0) + 1;
        local FactsToken = u1270.FactsToken;
        task.spawn(function() -- Line: 6411
            -- upvalues: RunService (ref), FactsToken (copy), u1270 (copy), Facts (copy)
            RunService.Heartbeat:Wait();

            if FactsToken ~= u1270.FactsToken then
                return;
            end;

            for _, v in { Facts.Damage, Facts.Mana } do
                local Value2 = v.Value;
                local Label2 = v.Label;
                Label2.Visible = Value2.AbsolutePosition.X + Value2.AbsoluteSize.X + 6 <= Label2.AbsolutePosition.X;
            end;
        end);
    end;

    local v1301 = p1272.Description or "";
    Body.Description.Text = u1270:TintDamageWords(KeywordTips.Mark(v1301), v1275);
    Body.Description.RichText = true;
    Body.Description.Visible = v1301 ~= "";
    KeywordTips.Bind(Body.Description, {
        Anchor = p1271
    });
    local v1302;

    if p1272.Kind == "Action" then
        v1302 = p1272.Scaling or nil;
    else
        v1302 = nil;
    end;

    ScalingChips.Fill(Body, v1302);
    local Effects = Body.Effects;

    for _, child in Effects:GetChildren() do
        if child.Name == "Effect" then
            child:Destroy();
        end;
    end;

    local v1303 = p1272.Effects or {};

    for i, v in ipairs(v1303) do
        local v1304 = Effects.EffectTemplate:Clone();
        v1304.Name = "Effect";
        v1304.LayoutOrder = i;
        v1304.Visible = true;
        local v1305 = v.Data.Colour or Color3_new_ret;
        local v1306 = v.Data.Kind == "Buff";
        v1304.Badge.Well.ImageColor3 = v1305:Lerp(Color3_new_ret, 0.35);
        v1304.Badge.Icon.Image = v.Data.Icon and ("rbxassetid://" .. tostring(v.Data.Icon) or "") or "";
        local Top = v1304.Text.Top;
        local v1307 = v.Data.Label or v.Name;
        local EffectName = Top.EffectName;

        if v.Stacks then
            v1307 = `{v1307}  ×{v.Stacks}` or v1307;
        end;

        EffectName.Text = v1307;
        Top.EffectName.TextColor3 = v1305:Lerp(Color3_new_ret, 0.3);
        Top.Kind.Text.Text = v1306 and "BUFF" or (v.Data.Kind == "Debuff" and "DEBUFF" or "EFFECT");
        Top.Kind.Well.ImageColor3 = v1306 and Color3.fromRGB(126, 190, 100) or Color3.fromRGB(206, 96, 84);
        Top.Kind.Text.TextColor3 = v1306 and Color3.fromRGB(196, 240, 166) or Color3.fromRGB(255, 186, 172);
        Top.Duration.Visible = v.Duration ~= nil;
        Top.Duration.Text.Text = v.Duration or "";
        v1304.Text.Line.Text = v.Line or "";
        v1304.Parent = Effects;
    end;

    Body.EffectsRule.Visible = #v1303 > 0;
    Effects.Visible = #v1303 > 0;
    Body.ExtraRule.Visible = p1272.Extra ~= nil;
    Body.ExtraRule.Label.Text = p1272.ExtraTitle or "WHERE IT COMES FROM";
    Body.Extra.Visible = p1272.Extra ~= nil;
    Body.Extra.Text = p1272.Extra or "";

    for _, v in { Body.EffectsRule, Body.ExtraRule } do
        task.spawn(u1270.FitRuleLine, u1270, v);
    end;
end;

function u19.FitRuleLine(p1308, p1309) -- Line: 6468
    -- upvalues: TextService (copy)
    local Label = p1309:FindFirstChild("Label");
    local Line = p1309:FindFirstChild("Line");

    if not (Label and Line) then
        return;
    end;

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = Label.Text;
    GetTextBoundsParams.Font = Label.FontFace;
    GetTextBoundsParams.Size = Label.TextSize;
    GetTextBoundsParams.Width = 10000;
    GetTextBoundsParams.RichText = Label.RichText;
    local success, result = pcall(function() -- Line: 6477
        -- upvalues: TextService (ref), GetTextBoundsParams (copy)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);
    local v1310 = math.ceil(success and result.X or #Label.Text * Label.TextSize * 0.62) + 10;
    Line.Position = UDim2.new(0, v1310, 0.5, 0);
    Line.Size = UDim2.new(1, -v1310, 0, Line.Size.Y.Offset);
end;

function u19.SizeSkillPreview(p1311, p1312) -- Line: 6485
    local Scale = p1312.Scale.Scale;

    if Scale <= 0 then
        return;
    end;

    local v1313 = p1312.Body.AbsoluteSize.Y / Scale;
    local UDim2_fromOffset = UDim2.fromOffset;
    local v1314 = p1312:GetAttribute("FactsWidth") or 372;
    local math_ceil_ret = math.ceil(v1313 + 46);
    p1312.Size = UDim2_fromOffset(v1314, (math.max(120, math_ceil_ret)));
end;

function u19.ShowSkillPreview(u1315, p1316, p1317, u1318, u1319) -- Line: 6492
    -- upvalues: RunService (copy)
    local SkillPreview = u1315.MainUI.UI:FindFirstChild("SkillPreview");

    if not (SkillPreview and SkillPreview:FindFirstChild("Body")) then
        return;
    end;

    local SkillPreviewData = u1315:GetSkillPreviewData(p1316, p1317);

    if not SkillPreviewData then
        return;
    end;

    u1315:FillSkillPreview(SkillPreview, SkillPreviewData);
    SkillPreview.Body.Head.Socket.Image = u1315:MoveFrameFor(p1316 == "Action" and p1317 and p1317 or nil);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v1320 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local Scale = SkillPreview.Scale;
    local math_min_ret = math.min(v1320.X / 1920, v1320.Y / 1080);
    Scale.Scale = math.clamp(math_min_ret, 0.62, 1.15);
    SkillPreview.Visible = true;
    u1315:SizeSkillPreview(SkillPreview);
    u1315:PositionPreview(SkillPreview, u1318, u1319);
    u1315.SkillPreviewToken = (u1315.SkillPreviewToken or 0) + 1;
    local SkillPreviewToken = u1315.SkillPreviewToken;
    task.spawn(function() -- Line: 6510
        -- upvalues: RunService (ref), SkillPreview (copy), u1315 (copy), SkillPreviewToken (copy), u1318 (copy), u1319 (copy)
        RunService.Heartbeat:Wait();

        if SkillPreview.Visible and u1315.SkillPreviewToken == SkillPreviewToken then
            u1315:SizeSkillPreview(SkillPreview);
            RunService.Heartbeat:Wait();

            if SkillPreview.Visible and u1315.SkillPreviewToken == SkillPreviewToken then
                u1315:SizeSkillPreview(SkillPreview);
                u1315:PositionPreview(SkillPreview, u1318, u1319);
            end;
        end;
    end);
end;

function u19.BindSkillPreview(u1321, u1322, u1323, u1324, p1325, u1326) -- Line: 6528
    -- upvalues: FunctionUtils (copy)
    local v1327 = (p1325 or "") .. u1324 .. u1323;
    FunctionUtils:SetupConnect(u1321, v1327 .. "PreviewEnter", u1322.MouseEnter:Connect(function() -- Line: 6531
        -- upvalues: u1321 (copy), u1322 (copy), u1323 (copy), u1324 (copy), u1326 (copy)
        if u1321:HoldsSkillPreview(u1322) then
            u1321.PendingPreview = {
                Label = u1322,
                Kind = u1323,
                Name = u1324,
                Placement = u1326
            };

            return;
        end;

        u1321.PendingPreview = nil;
        u1321:ShowSkillPreview(u1323, u1324, u1322, u1326);
    end));
    FunctionUtils:SetupConnect(u1321, v1327 .. "PreviewLeave", u1322.MouseLeave:Connect(function() -- Line: 6540
        -- upvalues: u1321 (copy), u1322 (copy)
        if u1321.PendingPreview and u1321.PendingPreview.Label == u1322 then
            u1321.PendingPreview = nil;

            return;
        end;

        u1321:LeaveSkillPreview(u1322);
    end));
end;

function u19.RenderStatus(u1328, p1329, p1330) -- Line: 6551
    -- upvalues: HttpService2 (copy), EffectData (copy), Storage (copy)
    local Status = p1329:FindFirstChild("Status");

    if not Status then
        return;
    end;

    for _, child in ipairs(Status:GetChildren()) do
        if child:IsA("GuiButton") then
            child:Destroy();
        end;
    end;

    local Attribute = p1330:GetAttribute("Effects");

    if not Attribute or Attribute == "" then
        return;
    end;

    local success, result = pcall(function() -- Line: 6564
        -- upvalues: HttpService2 (ref), Attribute (copy)
        return HttpService2:JSONDecode(Attribute);
    end);

    if not (success and result) then
        return;
    end;

    local v1331 = {};

    for i in pairs(result) do
        table.insert(v1331, i);
    end;

    table.sort(v1331);

    for _, v in ipairs(v1331) do
        local v1332 = EffectData.Get(v);
        local u1333 = result[v];
        local u1334 = Storage.UI.StatusTemplate:Clone();
        u1334.Name = v;
        u1334.AnchorPoint = Vector2.new(0, 0);
        u1334.Background.ImageColor3 = v1332.Colour;
        u1334.Icon.Visible = v1332.Icon ~= nil;

        if v1332.Icon then
            u1334.Icon.Image = "rbxassetid://" .. v1332.Icon;
        end;

        local Stacks = u1334:FindFirstChild("Stacks");

        if Stacks then
            local v1335;

            if v1332.ShowStacks then
                v1335 = tonumber(u1333.Stacks) or nil;
            else
                v1335 = nil;
            end;

            local v1336;

            if v1335 == nil then
                v1336 = false;
            else
                v1336 = v1335 >= 1;
            end;

            Stacks.Visible = v1336;

            if Stacks.Visible then
                local Count = Stacks.Count;
                local math_floor_ret = math.floor(v1335);
                Count.Text = tostring(math_floor_ret);
            end;
        end;

        u1334.Parent = Status;
        u1334.MouseEnter:Connect(function() -- Line: 6600
            -- upvalues: u1328 (copy), v (copy), u1333 (copy), u1334 (copy)
            u1328:ShowStatusPreview(v, u1333, u1334);
        end);
        u1334.MouseLeave:Connect(function() -- Line: 6603
            -- upvalues: u1328 (copy)
            u1328:HideStatusPreview();
        end);
        u1334.Activated:Connect(function() -- Line: 6606
            -- upvalues: u1328 (copy), v (copy), u1333 (copy), u1334 (copy)
            local StatusPreview = u1328.MainUI.UI:FindFirstChild("StatusPreview");

            if StatusPreview and (StatusPreview.Visible and u1328.StatusPreviewEffect == v) then
                u1328:HideStatusPreview();

                return;
            end;

            u1328:ShowStatusPreview(v, u1333, u1334);
        end);
    end;
end;

u19.OverheadStatusMax = 3;

function u19.RenderOverheadStatus(p1337, p1338) -- Line: 6619
    -- upvalues: HttpService2 (copy), EffectData (copy), Storage (copy)
    local v1339;

    if p1338 then
        v1339 = p1338:FindFirstChild("HumanoidRootPart");
    else
        v1339 = p1338;
    end;

    if v1339 then
        v1339 = v1339:FindFirstChild("OverheadUI");
    end;

    if v1339 then
        v1339 = v1339:FindFirstChild("Main");
    end;

    local v1340;

    if v1339 then
        v1340 = v1339:FindFirstChild("Status");
    else
        v1340 = v1339;
    end;

    if not v1340 then
        return;
    end;

    for _, child in v1340:GetChildren() do
        if child:IsA("Frame") then
            child:Destroy();
        end;
    end;

    local More = v1340:FindFirstChild("More");
    local Attribute = p1338:GetAttribute("Effects");
    local v1341;

    if Attribute and Attribute ~= "" then
        local success, result = pcall(function() -- Line: 6634
            -- upvalues: HttpService2 (ref), Attribute (copy)
            return HttpService2:JSONDecode(Attribute);
        end);
        v1341 = success and result and result or nil;
    else
        v1341 = nil;
    end;

    local v1342 = {};

    for i in pairs(v1341 or {}) do
        local v1343 = EffectData.Get(i);

        if v1343 and v1343.Icon then
            table.insert(v1342, i);
        end;
    end;

    table.sort(v1342);
    local math_min_ret = math.min(#v1342, p1337.OverheadStatusMax);

    for i = 1, math_min_ret do
        local v1344 = EffectData.Get(v1342[i]);
        local v1345 = Storage.UI.OverheadStatusTemplate:Clone();
        v1345.Name = v1342[i];
        v1345.LayoutOrder = i;
        v1345.Background.ImageColor3 = v1344.Colour;
        v1345.Icon.Image = "rbxassetid://" .. v1344.Icon;
        v1345.Parent = v1340;
        local _ = i;
    end;

    if More then
        More.Visible = math_min_ret < #v1342;
        More.Text = "+" .. #v1342 - math_min_ret;
    end;

    v1340.Position = UDim2.fromOffset(100, v1339:FindFirstChild("ToppleMeter") and 66 or 60);
    v1340.Visible = math_min_ret > 0;
end;

function u19.ClearCombatColumn(p1346, p1347) -- Line: 6665
    for i, v in p1346.CombatCards do
        if v.Parent == p1347 or not v.Parent then
            p1346.CombatCards[i] = nil;
            p1346.CardRatios[i] = nil;
        end;
    end;

    for _, child in p1347:GetChildren() do
        if child:IsA("GuiButton") then
            child:Destroy();
        end;
    end;
end;

function u19.MercCharacters(p1348) -- Line: 6679
    local Players2 = workspace:FindFirstChild("Players");
    local v1349 = {};

    for _, v in Players2 and Players2:GetChildren() or {} do
        if v:GetAttribute("Merc") then
            table.insert(v1349, v);
        end;
    end;

    return v1349;
end;

function u19.BindMercSocket(u1350, u1351, p1352, p1353) -- Line: 6691
    -- upvalues: FunctionUtils (copy)
    local MercSocket = p1352:FindFirstChild("MercSocket");

    if MercSocket then
        MercSocket.Visible = false;
    end;

    for _, v in { "Health", "MaxHealth", "Mana", "MaxMana", "NextMana" } do
        FunctionUtils:SetupConnect(u1350, p1353 .. "DeckVital" .. v, u1351:GetAttributeChangedSignal(v):Connect(function() -- Line: 6697
            -- upvalues: u1350 (copy), u1351 (copy)
            if u1350:DeckCharacter() == u1351 then
                u1350:RefreshVitals();
            end;
        end));
    end;
end;

function u19.MercName(p1354, p1355) -- Line: 6705
    local v1356 = p1355:FindFirstChildOfClass("Humanoid");

    return v1356 and v1356.DisplayName ~= "" and v1356.DisplayName or p1355.Name;
end;

function u19.HandlePlayerBar(p1357) -- Line: 6710
    -- upvalues: Players (copy), LocalPlayer (copy)
    p1357:ClearConnect("CombatCardParty", true);
    p1357:ClearCombatColumn(p1357.MainUI.UI.Game.Party);

    for _, v in Players:GetPlayers() do
        local v1358 = not p1357.Departed[v] and v.Character;

        if v1358 and (v1358:GetAttribute("MaxHealth") and v1358:GetAttribute("Initiative")) then
            p1357:BuildCombatCard(v1358, v == LocalPlayer and "Self" or "Party", v.Name);
        end;
    end;

    for _, v in p1357:MercCharacters() do
        if v:GetAttribute("MaxHealth") and v:GetAttribute("Initiative") then
            p1357:BuildCombatCard(v, "Party", p1357:MercName(v));
        end;
    end;

    p1357:HandleAllyBar();
end;

function u19.AllyCardName(p1359, p1360) -- Line: 6727
    return p1360.Name;
end;

function u19.HandleAllyBar(u1361) -- Line: 6731
    u1361.AllyBarToken = (u1361.AllyBarToken or 0) + 1;
    local AllyBarToken = u1361.AllyBarToken;
    u1361:ClearConnect("CombatCardAlly", true);

    for i, v in u1361.CombatCards do
        if v:GetAttribute("AllyCard") then
            u1361.CombatCards[i] = nil;
            u1361.CardRatios[i] = nil;
            v:Destroy();
        end;
    end;

    if u1361.HoveredAlly and not u1361.HoveredAlly:GetAttribute("Player") then
        u1361.HoveredAlly = nil;
    end;

    local v1362 = 0;
    local v1363 = 0;

    for _, child in u1361.MainUI.UI.Game.Party:GetChildren() do
        if child:IsA("GuiButton") then
            v1362 = v1362 + 1;
        end;
    end;

    for _ in pairs(u1361.PlayerClient.Allies or {}) do
        v1362 = v1362 + 1;
    end;

    for i, v in pairs(u1361.PlayerClient.Allies or {}) do
        local v1364 = tonumber(i);
        local v1365 = u1361:FindAllyFromIndex(v1364);

        if v1365 and v1365:GetAttribute("MaxHealth") then
            local v1366 = u1361:BuildCombatCard(v1365, v.Kind == "Objective" and "Objective" or "Ally", u1361:AllyCardName(v), v1364);
            v1366:SetAttribute("AllyCard", true);

            if v1362 > 4 and not v1366:GetAttribute("Compact") then
                u1361:FitCompactCard(v1366);
                u1361:FitCombatCard(v1366);
            end;
        else
            v1363 = v1363 + 1;
        end;
    end;

    u1361:RefreshTurnOrder();
    u1361:RefreshTargetHighlights();

    if v1363 > 0 then
        task.delay(0.3, function() -- Line: 6772
            -- upvalues: u1361 (copy), AllyBarToken (copy)
            if u1361.AllyBarToken == AllyBarToken then
                u1361.AllyModels = {};
                u1361:HandleAllyBar();
            end;
        end);
    end;
end;

function u19.IsFoeReady(p1367, p1368) -- Line: 6781
    local v1369 = p1367:FindEnemyFromIndex(p1368);
    local v1370;

    if v1369 == nil or v1369:GetAttribute("MaxHealth") == nil then
        v1370 = false;
    else
        v1370 = v1369:GetAttribute("Initiative") ~= nil;
    end;

    return v1370, v1369;
end;

function u19.HandleEnemyBar(u1371) -- Line: 6786
    u1371.EnemyBarToken = (u1371.EnemyBarToken or 0) + 1;
    local EnemyBarToken = u1371.EnemyBarToken;
    u1371:ClearConnect("CombatCardFoe", true);
    u1371:ClearCombatColumn(u1371.MainUI.UI.Game.Foes);

    if u1371.HoveredFoe then
        u1371.HoveredFoe = nil;
        u1371.PlayerClient.MouseSelection = true;
        u1371.PlayerClient.SelectionHighlight.Adornee = nil;
    end;

    local v1372 = 0;
    local u1373 = {};

    for i in pairs(u1371.PlayerClient.Enemies or {}) do
        local v1374 = u1371:FindEnemyFromIndex((tonumber(i)));

        if not (v1374 and v1374:GetAttribute("OffBoard")) then
            v1372 = v1372 + 1;
        end;
    end;

    for i, v in pairs(u1371.PlayerClient.Enemies or {}) do
        local v1375 = tonumber(i);
        local v1376, v1377 = u1371:IsFoeReady(v1375);

        if not (v1376 and v1377:GetAttribute("OffBoard")) then
            if v1376 then
                local v1378;

                if v1377:GetAttribute("Disguised") then
                    v1378 = v1377:GetAttribute("Name") or v;
                else
                    v1378 = v;
                end;

                local v1379 = u1371:BuildCombatCard(v1377, "Foe", v1378, v1375);

                if v1372 > 4 then
                    u1371:FitCompactCard(v1379);
                    u1371:FitCombatCard(v1379);
                end;
            else
                table.insert(u1373, v1375);
            end;
        end;
    end;

    u1371:RefreshTurnOrder();
    u1371:RefreshTargetHighlights();

    if #u1373 > 0 then
        task.spawn(function() -- Line: 6822
            -- upvalues: u1371 (copy), EnemyBarToken (copy), u1373 (copy)
            local v1380 = os.clock() + 15;

            while true do
                if u1371.EnemyBarToken ~= EnemyBarToken or os.clock() >= v1380 then
                    return;
                end;

                task.wait(0.2);
                local v1381 = true;

                for _, v in u1373 do
                    if not u1371:IsFoeReady(v) then
                        v1381 = false;
                        break;
                    end;
                end;

                if v1381 then
                    if u1371.EnemyBarToken == EnemyBarToken then
                        u1371:HandleEnemyBar();
                    end;

                    return;
                end;
            end;
        end);
    end;
end;

function u19.ShowDeathScreen(p1382, p1383) -- Line: 6844
    p1382:TransitionTo("");
    p1382.RunEnd:Show(p1383);
    p1382:ScaleVoteScreens();
end;

function u19.Teleporting(p1384, p1385, p1386, p1387) -- Line: 6850
    -- upvalues: Loading (copy)
    local v1388 = Loading.Get();

    if not p1385 then
        v1388:Cancel("The road is closed…");

        return;
    end;

    v1388:Show(p1387 or "RETURNING TO GRIMWILDS", p1386 or "Breaking camp…", true, 0);
    v1388:SetTeleportGui();
    v1388:SetStep(1, p1386 or "Following the road home…");
end;

function u19.LobbyTeleportFailed(p1389, p1390) -- Line: 6861
    -- upvalues: Loading (copy)
    Loading.Get():Cancel("The road is closed…");
    p1389.RunEnd:LobbyFailed(p1390);
end;

function u19.ReplayState(p1391, p1392) -- Line: 6866
    p1391.RunEnd:ReplayState(p1392);
end;

function u19.ReplayFailed(p1393, p1394) -- Line: 6870
    -- upvalues: Loading (copy)
    Loading.Get():Cancel("The road is closed…");
    p1393.RunEnd:ReplayFailed(p1394);
end;

function u19.FinishTurn(p1395) -- Line: 6875
    p1395:HideTurnHerald(true);
    p1395.TurnOver = true;
    p1395.Selected = {
        SelectionType = nil,
        Selection = nil
    };
    p1395:RefreshDeckState();
    p1395.AimRings:Refresh();
end;

function u19.GetPathStyle(p1396, p1397) -- Line: 6886
    -- upvalues: u15 (copy)
    if not p1397 then
        return u15.Fight;
    end;

    if p1397.CardStyle and u15[p1397.CardStyle] then
        return u15[p1397.CardStyle];
    end;

    if p1397.MapType == "Camp" then
        return u15.Camp;
    end;

    if p1397.EncounterType == "Gather" or p1397.MapType == "Gather" then
        return u15.Gather;
    end;

    return u15[p1397.EncounterType] or u15.Fight;
end;

function u19.GetBossName(p1398) -- Line: 6894
    -- upvalues: ReplicatedStorage (copy), ZoneData (copy)
    local Attribute = ReplicatedStorage.GameFolder:GetAttribute("Zone");

    for _, v in ZoneData do
        if v.ZoneName == Attribute and v.BossEncounter then
            local v1399 = ReplicatedStorage.Data.Encounters:FindFirstChild(v.BossEncounter);

            if v1399 then
                v1399 = require(v1399);
            end;

            return v1399 and v1399.MapName or v.BossEncounter;
        end;
    end;

    return "the boss";
end;

function u19.ScaleVoteScreens(p1400) -- Line: 6906
    local AbsoluteSize = p1400.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);

    for _, v in { "Voting", "Loading", "RunEnd" } do
        local v1401 = p1400.MainUI.UI:FindFirstChild(v);

        if v1401 then
            v1401 = v1401:FindFirstChild("Stage");
        end;

        if v1401 then
            v1401 = v1401:FindFirstChild("HudScale");
        end;

        if v1401 then
            v1401.Scale = math_min_ret;
        end;
    end;

    if p1400.Wilds then
        p1400.Wilds:Scale();
    end;
end;

function u19.GetPlayerVote(p1402, p1403) -- Line: 6923
    for i, v in p1402.Votes or {} do
        if table.find(v, p1403) then
            return i;
        end;
    end;

    return nil;
end;

function u19.DressSeal(p1404, p1405, p1406) -- Line: 6932
    -- upvalues: ClassData (copy), u16 (copy)
    p1405.Headshot.Image = `rbxthumb://type=AvatarHeadShot&id={p1406.UserId}&w=100&h=100`;
    local v1407 = p1406.Character and p1406.Character:GetAttribute("Class");

    if v1407 then
        v1407 = ClassData[v1407];
    end;

    p1405.Ring.ImageColor3 = v1407 and v1407.Colour or u16.Bone;
end;

function u19.FillSeals(p1408, p1409, p1410, p1411) -- Line: 6939
    -- upvalues: Players (copy), Storage (copy)
    for _, child in p1409:GetChildren() do
        if child:IsA("Frame") then
            child:Destroy();
        end;
    end;

    for i, v in p1410 or {} do
        local v1412 = Players:FindFirstChild(v);

        if v1412 then
            local v1413 = Storage.UI.VoterSealTemplate:Clone();
            v1413.Size = UDim2.fromOffset(p1411, p1411);
            v1413.LayoutOrder = i;
            p1408:DressSeal(v1413, v1412);
            v1413.Parent = p1409;
        end;
    end;
end;

function u19.RefreshVoteHeader(p1414, p1415, p1416, p1417) -- Line: 6957
    p1414.Wilds:RefreshHeader(p1415, p1416, p1417);
end;

function u19.PartyMembers(p1418) -- Line: 6961
    -- upvalues: Players (copy)
    local v1419 = {};

    for _, v in Players:GetPlayers() do
        if v:GetAttribute("Rejoining") == nil and v:GetAttribute("Spectator") ~= true then
            table.insert(v1419, v);
        end;
    end;

    return v1419;
end;

function u19.RefreshVoteCount(p1420) -- Line: 6971
    local v1421 = 0;

    for _, v in p1420.Votes or {} do
        v1421 = v1421 + #v;
    end;

    p1420.MainUI.UI.Voting.Stage.Header.Timer.Tab.Caption.Text = `{v1421} OF {#p1420:PartyMembers()} VOTED`;
end;

function u19.RefreshOmenCard(p1422) -- Line: 6979
    p1422.Wilds:RefreshOmen();
end;

function u19.RefreshVoteParty(p1423) -- Line: 6983
    p1423.Wilds:RefreshParty();
end;

function u19.SetupOathVote(p1424, p1425) -- Line: 6987
    p1424.Omens:Hide();
    p1424.Oaths:Setup(p1425);
end;

function u19.SetupOmenVote(p1426, p1427) -- Line: 6992
    p1426.Omens:Setup(p1427);
end;

function u19.OmenChosen(p1428, p1429, p1430, p1431) -- Line: 6996
    p1428.Omens:Chosen(p1429, p1430, p1431);
end;

function u19.OathSworn(p1432, p1433, p1434, p1435) -- Line: 7000
    p1432.Oaths:Sworn(p1433, p1434, p1435);
end;

function u19.CurrentOmens(p1436) -- Line: 7004
    -- upvalues: ReplicatedStorage (copy), HttpService (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local success, result = pcall(function() -- Line: 7006
        -- upvalues: HttpService (ref), GameFolder (copy)
        return HttpService:JSONDecode(GameFolder and GameFolder:GetAttribute("OmenInfo") or "[]");
    end);

    return not (success and (type(result) == "table" and result)) and {} or result;
end;

function u19.OmenTouching(p1437, p1438, p1439, p1440) -- Line: 7012
    for _, v in p1437:CurrentOmens() do
        local Touches = v.Touches;

        if type(Touches) == "table" then
            if type(Touches.Encounters) == "table" and table.find(Touches.Encounters, p1439) then
                return v;
            end;

            local v1441 = Touches[p1440 and "Night" or "Day"];

            if type(v1441) == "table" and (p1438.Category and table.find(v1441, p1438.Category)) then
                return v;
            end;
        end;
    end;

    return nil;
end;

function u19.MarkOmenCard(p1442, p1443, p1444) -- Line: 7028
    -- upvalues: Storage (copy)
    local OmenMark = p1443:FindFirstChild("OmenMark");

    if OmenMark then
        OmenMark:Destroy();
    end;

    if not p1444 then
        return;
    end;

    local u1445 = Storage.UI.OmenMarkTemplate:Clone();
    u1445.Name = "OmenMark";
    local v1446 = type(p1444.Colour) == "table" and #p1444.Colour == 3 and Color3.fromRGB(p1444.Colour[1], p1444.Colour[2], p1444.Colour[3]) or Color3.fromRGB(242, 213, 140);
    u1445.Glow.ImageColor3 = v1446;
    u1445.Icon.Image = p1444.Sigil and ("rbxassetid://" .. tostring(p1444.Sigil) or "rbxassetid://122434627693921") or "rbxassetid://122434627693921";
    u1445.Icon.ImageColor3 = v1446:Lerp(Color3.new(1, 1, 1), 0.4);
    u1445.Tip.Accent.ImageColor3 = v1446;
    u1445.Tip.Label.Text = `<font color="#{v1446:Lerp(Color3.new(1, 1, 1), 0.35):ToHex()}">{string.upper(p1444.Name or "Omen")}</font>  touches this road`;
    u1445.MouseEnter:Connect(function() -- Line: 7042
        -- upvalues: u1445 (copy)
        u1445.Tip.Visible = true;
    end);
    u1445.MouseLeave:Connect(function() -- Line: 7045
        -- upvalues: u1445 (copy)
        u1445.Tip.Visible = false;
    end);
    u1445.Parent = p1443;
end;

function u19.SetupEncountersVote(u1447, p1448, p1449, p1450) -- Line: 7051
    -- upvalues: ReplicatedStorage (copy), Storage (copy), u18 (copy), u17 (copy), TweenService (copy), AmbienceHandler (copy), FunctionUtils (copy)
    u1447.Oaths:Hide();
    u1447.Omens:Hide();
    local Stage = u1447.MainUI.UI.Voting.Stage;
    local Paths = Stage.Paths;
    u1447.VoteMode = "Paths";
    u1447.VoteInfo = p1450 or {};
    u1447.VoteInfo.Night = p1449;
    u1447.VoteLabels = {};
    u1447.PathCards = {};
    u1447.PathStyles = {};
    u1447.HoveredPath = nil;
    u1447.EventOptions = {};
    Stage.Event.Visible = false;

    if Stage:FindFirstChild("Scene") then
        Stage.Scene.Visible = false;
    end;

    Paths.Visible = true;
    u1447:RefreshVoteHeader(u1447.VoteInfo, "Draw your path");
    u1447:RefreshOmenCard();
    u1447:RefreshVowBadge();
    u1447:ClearConnect("PathVote", true);
    local v1451 = u1447.VoteInfo.Hidden == true;

    for _, child in Paths.Cards:GetChildren() do
        child:Destroy();
    end;

    local v1452 = #p1448;
    local v1453 = v1452 >= 4 and 380 or 390;
    local math_min_ret = math.min(1, 1110 / ((v1452 - 1) * v1453 + 330));

    for i, v in p1448 do
        local v1454;

        if type(v) == "string" then
            v1454 = ReplicatedStorage.Data.Encounters:FindFirstChild(v);
        else
            v1454 = false;
        end;

        if v1454 then
            v1454 = require(v1454);
        end;

        local v1455;

        if v1451 then
            v1455 = type(v) ~= "string";
        else
            v1455 = v1451;
        end;

        if v1454 or v1455 then
            local v1456;

            if v1452 == 3 then
                v1456 = i == 2;
            else
                v1456 = false;
            end;

            local v1457 = Storage.UI.PathCardTemplate:Clone();
            v1457.Name = "Path" .. i;
            v1457.Position = UDim2.new(0.5, (i - (v1452 + 1) / 2) * v1453 * math_min_ret, 0, (v1452 == 3 and not v1456 and 28 or (v1452 >= 4 and (i == 1 and true or i == v1452) and 22 or 4)) + (1 - math_min_ret) * 300);

            if math_min_ret < 1 then
                local UIScale = Instance.new("UIScale");
                UIScale.Name = "Fit";
                UIScale.Scale = math_min_ret;
                UIScale.Parent = v1457;
            end;

            v1457.Rotation = u18[v1452] and (u18[v1452][i] or 0) or 0;
            v1457.ZIndex = v1456 and 3 or 2;
            v1457.Numeral.Text = u17[i] or tostring(i);
            local v1458 = nil;

            if v1454 then
                v1458 = u1447:FillPathCard(v1457, v, v1454, p1449, u1447.VoteInfo.CardNotes and u1447.VoteInfo.CardNotes[v]);
            else
                v1457.Ribbon.NameLabel.Text = "Path " .. (u17[i] or tostring(i));
                v1457.Description.RichText = false;
                v1457.Description.Text = "";
                v1457.Emblem.Icon.Visible = false;
                v1457.TypeLabel.Text = "";
            end;

            local Fog = v1457:FindFirstChild("Fog");
            local v1459, u1460;

            if Fog then
                Fog.Visible = v1455;
                Fog.GroupTransparency = 0;
                v1457:SetAttribute("Veiled", v1455 or nil);

                if v1455 then
                    v1457.CardFrame.ImageTransparency = 1;
                    v1457.CardAccent.ImageTransparency = 1;
                    v1457.TypeGlow.ImageColor3 = Color3.fromRGB(176, 168, 204);
                    v1457.CardAccent.ImageColor3 = Color3.fromRGB(176, 168, 204);
                    Fog.NameLabel.Text = "Path " .. (u17[i] or tostring(i));

                    if Fog:FindFirstChild("Numeral") then
                        Fog.Numeral.Text = u17[i] or tostring(i);
                    end;

                    local v1461 = Fog:FindFirstChild("Inner") or Fog;
                    v1459 = v;
                    u1460 = i;

                    for _, v2 in { "MistA", "MistB", "MistC", "MistFloor" } do
                        local v1462 = v1461:FindFirstChild(v2);

                        if v1462 then
                            TweenService:Create(v1462, TweenInfo.new(4 + u1460, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                                Position = v1462.Position + UDim2.fromOffset(v2 == "MistB" and -50 or 50, v2 == "MistC" and -20 or 14)
                            }):Play();
                        end;
                    end;
                else
                    u1460 = i;
                    v1459 = v;
                end;
            else
                u1460 = i;
                v1459 = v;
            end;

            local v1463;

            if v1455 then
                v1463 = nil;
            else
                v1463 = u1447:OmenTouching(v1454, v1459, p1449) or nil;
            end;

            u1447:MarkOmenCard(v1457, v1463);
            v1457.Parent = Paths.Cards;

            local function castVote() -- Line: 7139
                -- upvalues: u1447 (copy), u1460 (copy), AmbienceHandler (ref)
                if u1447.ChartArmed then
                    u1447:ChartPick(u1460);

                    return;
                end;

                AmbienceHandler:PlaySound("ButtonPress", true);
                u1447.PlayerClient.PlayerRequest:FireServer("SetVote", u1460);
            end;

            FunctionUtils:SetupConnect(u1447, "PathVoteCard" .. u1460, v1457.Button.Activated:Connect(castVote));
            FunctionUtils:SetupConnect(u1447, "PathVoteButton" .. u1460, v1457.Vote.Activated:Connect(castVote));
            local u1464 = {};

            local function setHover(p1465, p1466) -- Line: 7151
                -- upvalues: u1464 (copy), u1447 (copy), u1460 (copy)
                if p1466 and not next(u1464) then
                    u1447.Wilds.Fx:Play("Hover");
                end;

                u1464[p1465] = p1466 or nil;

                if next(u1464) then
                    u1447.HoveredPath = u1460;
                elseif u1447.HoveredPath == u1460 then
                    u1447.HoveredPath = nil;
                end;

                u1447:StylePathButton(u1460);
            end;

            for _, v2 in { "Button", "Vote" } do
                FunctionUtils:SetupConnect(u1447, "PathVoteEnter" .. v2 .. u1460, v1457[v2].MouseEnter:Connect(function() -- Line: 7164
                    -- upvalues: setHover (copy), v2 (copy)
                    setHover(v2, true);
                end));
                FunctionUtils:SetupConnect(u1447, "PathVoteLeave" .. v2 .. u1460, v1457[v2].MouseLeave:Connect(function() -- Line: 7167
                    -- upvalues: v2 (copy), u1464 (copy), u1447 (copy), u1460 (copy)
                    u1464[v2] = nil;

                    if next(u1464) then
                        u1447.HoveredPath = u1460;
                    elseif u1447.HoveredPath == u1460 then
                        u1447.HoveredPath = nil;
                    end;

                    u1447:StylePathButton(u1460);
                end));
            end;

            u1447.VoteLabels[u1460] = (v1451 or not v1454) and "Path " .. (u17[u1460] or tostring(u1460)) or (v1454.MapName or v1459);
            u1447.PathStyles[u1460] = v1458;
            u1447.PathCards[u1460] = v1457;
        end;
    end;

    local u1467 = #p1448 + 1;
    u1447.LobbyVoteIndex = u1467;
    u1447.VoteLabels[u1467] = "Return to Grimwilds";
    FunctionUtils:SetupConnect(u1447, "LobbyVoteButton", Paths.Retreat.Activated:Connect(function() -- Line: 7180
        -- upvalues: u1447 (copy), u1467 (copy)
        u1447.PlayerClient.PlayerRequest:FireServer("SetVote", u1467);
    end));
    local u1468 = u1447.VoteInfo.Rest and u1467 + 1 or nil;
    u1447.RestVoteIndex = u1468;
    local Rest = Paths:FindFirstChild("Rest");

    if Rest then
        Rest.Visible = u1468 ~= nil;
        Paths.RestCaption.Visible = u1468 ~= nil;
        Paths.RestVotes.Visible = u1468 ~= nil;

        if u1468 then
            u1447.VoteLabels[u1468] = "Rest here";
            FunctionUtils:SetupConnect(u1447, "RestVoteButton", Rest.Activated:Connect(function() -- Line: 7193
                -- upvalues: u1447 (copy), u1468 (copy)
                u1447.PlayerClient.PlayerRequest:FireServer("SetVote", u1468);
            end));
        end;
    end;

    local v1469 = u1447.VoteInfo.BankWin == true;
    local BankNote = Paths:FindFirstChild("BankNote");

    if BankNote then
        local v1470;

        if u1447.VoteInfo.Banked == true then
            v1470 = not v1469;
        else
            v1470 = false;
        end;

        BankNote.Visible = v1470;
        BankNote.Position = UDim2.fromOffset(98, u1468 and 828 or 922);
    end;

    local WinPlate = Paths:FindFirstChild("WinPlate");

    if WinPlate then
        WinPlate.Visible = v1469;
        WinPlate.Position = UDim2.fromOffset(96, (u1468 and 868 or 962) - 112);
    end;

    Paths.RetreatCaption.Text = v1469 and "Ends the run as a win" or "Ends the run";
    u1447.Wilds:SetRetreatWin(v1469);

    if u1447.VoteInfo.Tutorial then
        for _, v in { "Retreat", "RetreatCaption", "RetreatVotes" } do
            local v1471 = Paths:FindFirstChild(v);

            if v1471 then
                v1471.Visible = false;
            end;
        end;
    end;

    u1447.ChartArmed = false;
    u1447:RefreshChart();
    u1447:ScaleVoteScreens();
    u1447:RenderVotes();
end;

function u19.RefreshChart(u1472) -- Line: 7228
    -- upvalues: LocalPlayer (copy), u16 (copy)
    local Paths = u1472.MainUI.UI.Voting.Stage.Paths;
    local Redraw = Paths:FindFirstChild("Redraw");
    local RedrawCaption = Paths:FindFirstChild("RedrawCaption");

    if not (Redraw and RedrawCaption) then
        return;
    end;

    if not u1472.ChartBound then
        u1472.ChartBound = true;
        Redraw.Activated:Connect(function() -- Line: 7235
            -- upvalues: u1472 (copy)
            u1472:ChartPress();
        end);

        for _, v in { "ChartUses", "ChartMode" } do
            LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 7239
                -- upvalues: u1472 (copy)
                u1472:RefreshChart();
            end);
        end;
    end;

    local v1473 = LocalPlayer:GetAttribute("ChartUses") or 0;
    local Attribute = LocalPlayer:GetAttribute("ChartMode");
    local v1474;

    if u1472.VoteMode == "Paths" and v1473 > 0 then
        v1474 = Attribute ~= nil;
    else
        v1474 = false;
    end;

    if not v1474 then
        u1472.ChartArmed = false;
    end;

    Redraw.Visible = v1474;
    local v1475 = u1472.ChartNoteToken ~= nil;

    if not v1475 then
        RedrawCaption.Visible = v1474;
    end;

    if not v1474 then
        return;
    end;

    local v1476 = u1472.ChartArmed == true;
    Redraw.Row.Title.Text = Attribute == "Scout" and (v1476 and "Pick a path to turn over" or "Turn over a path") or "Redraw the paths";
    Redraw.Row.Title.TextColor3 = v1476 and u16.Violet or u16.Text;
    Redraw.Row.Icon.ImageColor3 = v1476 and u16.Violet or u16.Bone;
    Redraw.Border:SetAttribute("Base", v1476 and u16.Violet or u16.Bone);
    Redraw.Border.ImageColor3 = v1476 and u16.Violet or u16.Bone;

    if not v1475 then
        RedrawCaption.Text = `{v1473} left`;
    end;
end;

function u19.ChartPress(p1477) -- Line: 7267
    -- upvalues: LocalPlayer (copy), AmbienceHandler (copy)
    local Attribute = LocalPlayer:GetAttribute("ChartMode");

    if not Attribute or (LocalPlayer:GetAttribute("ChartUses") or 0) <= 0 then
        return;
    end;

    if Attribute ~= "Scout" then
        if not p1477.PlayerClient.RequestPlayer:InvokeServer("ChartPaths") then
            AmbienceHandler:PlaySound("FailError", true);
        end;

        return;
    end;

    p1477.ChartArmed = not p1477.ChartArmed;
    p1477:RefreshChart();
end;

function u19.ChartPick(p1478, p1479) -- Line: 7281
    -- upvalues: AmbienceHandler (copy)
    local v1480 = p1478.PathCards and p1478.PathCards[p1479];

    if v1480 then
        v1480 = v1480:FindFirstChild("Fog");
    end;

    if not (v1480 and (v1480.Visible and v1480.GroupTransparency < 0.5)) then
        AmbienceHandler:PlaySound("FailError", true);

        return;
    end;

    p1478.ChartArmed = false;

    if not p1478.PlayerClient.RequestPlayer:InvokeServer("ChartPaths", p1479) then
        AmbienceHandler:PlaySound("FailError", true);
    end;

    p1478:RefreshChart();
end;

function u19.FillPathCard(p1481, p1482, p1483, p1484, p1485, p1486) -- Line: 7296
    local PathStyle = p1481:GetPathStyle(p1484);
    p1482.Ribbon.NameLabel.Text = p1484.MapName or p1483;
    p1482.Description.RichText = p1486 ~= nil;
    p1482.Description.Text = (p1486 and (p1485 and p1484.NightShortDescription or p1484.ShortDescription) or (p1485 and p1484.NightDescription or (p1484.Description or "..."))) .. (p1486 and "\n\n<font color=\"#ECC878\">" .. p1486 .. "</font>" or "");
    p1482.TypeGlow.ImageColor3 = PathStyle.Colour;
    p1482.CardFrame.Image = PathStyle.Frame;
    p1482.CardAccent.Image = PathStyle.Accent;
    p1482.CardAccent.ImageColor3 = PathStyle.Colour;
    p1482.Emblem.Icon.Visible = not PathStyle.HideIcon;
    p1482.Emblem.Icon.Image = PathStyle.Icon;
    p1482.Emblem.Icon.ImageColor3 = PathStyle.Colour;
    p1482.TypeLabel.Text = PathStyle.Label;
    p1482.TypeLabel.TextColor3 = PathStyle.Colour;

    return PathStyle;
end;

function u19.UnveilPath(p1487, p1488, p1489, p1490) -- Line: 7313
    -- upvalues: ReplicatedStorage (copy)
    local v1491 = p1487.PathCards and p1487.PathCards[p1488];

    if not (v1491 and (v1491:GetAttribute("Veiled") and type(p1489) == "string")) then
        return;
    end;

    local v1492 = ReplicatedStorage.Data.Encounters:FindFirstChild(p1489);

    if v1492 then
        v1492 = require(v1492);
    end;

    if not v1492 then
        return;
    end;

    local v1493 = p1487.VoteInfo and p1487.VoteInfo.Night;
    local v1494 = p1487:FillPathCard(v1491, p1489, v1492, v1493, p1490);
    local Color3_fromRGB_ret10 = Color3.fromRGB(176, 168, 204);
    v1491.TypeGlow.ImageColor3 = Color3_fromRGB_ret10;
    v1491.CardAccent.ImageColor3 = Color3_fromRGB_ret10;

    if p1487.PathStyles then
        p1487.PathStyles[p1488] = v1494;
    end;

    if p1487.VoteLabels then
        p1487.VoteLabels[p1488] = v1492.MapName or p1489;
    end;

    p1487:MarkOmenCard(v1491, p1487:OmenTouching(v1492, p1489, v1493) or nil);
end;

function u19.RevealPath(p1495, p1496) -- Line: 7333
    -- upvalues: TweenService (copy)
    local v1497 = p1495.PathCards and p1495.PathCards[p1496];
    local v1498;

    if v1497 then
        v1498 = v1497:FindFirstChild("Fog");
    else
        v1498 = v1497;
    end;

    if not (v1498 and v1498.Visible) then
        return;
    end;

    local v1499 = p1495.PathStyles and p1495.PathStyles[p1496];

    if v1499 then
        TweenService:Create(v1497.TypeGlow, TweenInfo.new(0.9), {
            ImageColor3 = v1499.Colour
        }):Play();
        TweenService:Create(v1497.CardAccent, TweenInfo.new(0.9), {
            ImageColor3 = v1499.Colour
        }):Play();
    end;

    v1497:SetAttribute("Veiled", nil);
    local TweenInfo_new_ret5 = TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(v1497.CardFrame, TweenInfo_new_ret5, {
        ImageTransparency = 0
    }):Play();
    TweenService:Create(v1497.CardAccent, TweenInfo_new_ret5, {
        ImageTransparency = 0
    }):Play();
    TweenService:Create(v1498, TweenInfo_new_ret5, {
        GroupTransparency = 1
    }):Play();
    p1495:StylePathButton(p1496);

    if p1495.VoteMode == "Paths" then
        p1495:RefreshVoteParty();
    end;

    local v1500 = v1498:FindFirstChild("Inner") or v1498;

    for _, v in { "MistA", "MistB", "MistC", "MistFloor" } do
        local v1501 = v1500:FindFirstChild(v);

        if v1501 then
            TweenService:Create(v1501, TweenInfo.new(0.9, Enum.EasingStyle.Quad), {
                Position = v1501.Position + UDim2.fromOffset(v == "MistB" and 120 or -120, -40)
            }):Play();
        end;
    end;
end;

function u19.ScoutPath(p1502, p1503, p1504, p1505, p1506) -- Line: 7360
    local FogClear = p1502.MainUI.UI.Voting.Stage.Paths:FindFirstChild("FogClear");

    if FogClear then
        FogClear:Play();
    end;

    p1502:UnveilPath(p1503, p1505, p1506);
    local v1507 = p1502.PathCards and p1502.PathCards[p1503];

    if v1507 and p1502.VoteLabels then
        p1502.VoteLabels[p1503] = v1507.Ribbon.NameLabel.Text;
    end;

    p1502:RevealPath(p1503);

    if p1504 then
        p1504 = p1504 .. " turned over a path";
    end;

    p1502:ChartNote(p1504);
end;

function u19.ChartNote(u1508, p1509) -- Line: 7374
    local RedrawCaption = u1508.MainUI.UI.Voting.Stage.Paths:FindFirstChild("RedrawCaption");

    if not (RedrawCaption and p1509) then
        return;
    end;

    local u1510 = {};
    u1508.ChartNoteToken = u1510;
    RedrawCaption.Visible = true;
    RedrawCaption.Text = p1509;
    task.delay(3, function() -- Line: 7381
        -- upvalues: u1508 (copy), u1510 (copy)
        if u1508.ChartNoteToken == u1510 then
            u1508.ChartNoteToken = nil;
            u1508:RefreshChart();
        end;
    end);
end;

function u19.OpenTrophyRack(p1511, p1512) -- Line: 7389
    if p1511.TrophyRack then
        p1511.TrophyRack:Open(p1512);
    end;
end;

function u19.OpenForge(p1513, p1514) -- Line: 7395
    if p1513.EclipseForge then
        p1513.EclipseForge:Open(p1514);
    end;
end;

function u19.CloseForge(p1515) -- Line: 7401
    if p1515.EclipseForge then
        p1515.EclipseForge:Close(true);
    end;
end;

function u19.OpenStation(p1516, p1517) -- Line: 7407
    if p1516.Station then
        p1516.Station:Open(p1517);
    end;
end;

function u19.OpenMeals(p1518) -- Line: 7413
    -- upvalues: InventoryHandler (copy)
    InventoryHandler:OpenMeals();
end;

function u19.OpenReforge(p1519, p1520) -- Line: 7417
    -- upvalues: InventoryHandler (copy)
    InventoryHandler:OpenReforge(p1520);
end;

function u19.CloseReforge(p1521) -- Line: 7421
    -- upvalues: InventoryHandler (copy)
    InventoryHandler:CloseReforge();
end;

function u19.PathsRedrawn(p1522, p1523) -- Line: 7425
    -- upvalues: TweenService (copy)
    p1522.Wilds.Fx:Play("CardFlight");

    for i, v in p1522.PathCards or {} do
        local Position = v.Position;
        local Rotation = v.Rotation;
        v.Position = Position + UDim2.fromOffset(0, 60);
        v.Rotation = Rotation + (i - 2) * 6;
        task.delay((i - 1) * 0.07, function() -- Line: 7432
            -- upvalues: v (copy), TweenService (ref), Position (copy), Rotation (copy)
            if v.Parent then
                TweenService:Create(v, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Position = Position,
                    Rotation = Rotation
                }):Play();
            end;
        end);
    end;

    p1522:ChartNote(p1523 .. " redrew the paths");
end;

function u19.MeasureEventText(p1524, p1525, p1526) -- Line: 7441
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p1525.Text;
    GetTextBoundsParams.Font = p1525.FontFace;
    GetTextBoundsParams.Size = p1525.TextSize;
    GetTextBoundsParams.Width = p1526;
    GetTextBoundsParams.RichText = p1525.RichText;
    local success, result = pcall(function() -- Line: 7448
        -- upvalues: GetTextBoundsParams (copy)
        return game:GetService("TextService"):GetTextBoundsAsync(GetTextBoundsParams);
    end);

    if not success then
        return nil;
    end;

    local math_round_ret = math.round(result.Y / p1525.TextSize);

    return math.max(1, math_round_ret) * p1525.TextSize * p1525.LineHeight;
end;

function u19.LayoutEventVote(p1527) -- Line: 7458
    p1527.Wilds:LayoutEvent();
end;

function u19.SetupDialogueOptions(p1528, p1529, p1530) -- Line: 7462
    p1528.Oaths.Root.Visible = false;
    p1528.Omens.Root.Visible = false;

    if p1529 and (p1529.SceneSet and p1528.EventScene:SetupNode(p1529, p1530)) then
        return;
    end;

    if p1529 and p1529.Say then
        p1529 = table.clone(p1529);
        p1529.Dialogue = p1529.Say .. " " .. (p1529.Dialogue or "");
    end;

    p1528.Wilds:SetupEvent(p1529, p1530);
end;

function u19.EventSceneBeat(p1531, p1532) -- Line: 7475
    p1531.EventScene:PlayBeat(p1532);
end;

function u19.StylePathButton(p1533, p1534) -- Line: 7479
    -- upvalues: LocalPlayer (copy), u15 (copy), u16 (copy)
    local v1535 = p1533.PathCards and p1533.PathCards[p1534];

    if not v1535 then
        return;
    end;

    local v1536 = p1533:GetPlayerVote(LocalPlayer.Name) == p1534;
    local v1537 = p1533.HoveredPath == p1534;
    local v1538 = p1533.PathStyles and p1533.PathStyles[p1534] or u15.Fight;
    local Vote = v1535.Vote;
    v1535.Highlight.Visible = v1536;
    Vote.Frame.ImageColor3 = v1536 and u16.Violet or (v1537 and u16.White or u16.CardFrame);
    local v1539 = v1535:GetAttribute("Veiled") and Color3.fromRGB(176, 168, 204) or v1538.Colour;
    Vote.Accent.ImageColor3 = v1536 and u16.Violet or (v1537 and v1539 and v1539 or u16.Muted);
    Vote.Row.Check.Visible = v1536;
    Vote.Row.Title.Text = v1536 and "VOTED" or "VOTE";
    Vote.Row.Title.TextColor3 = v1536 and u16.Violet or u16.Text;
end;

function u19.RenderVotes(p1540) -- Line: 7495
    -- upvalues: LocalPlayer (copy)
    local v1541 = p1540.Votes or {};
    local PlayerVote = p1540:GetPlayerVote(LocalPlayer.Name);

    if p1540.VoteMode == "Paths" then
        local Paths = p1540.MainUI.UI.Voting.Stage.Paths;

        for i, v in p1540.PathCards or {} do
            p1540:FillSeals(v.Seals, v1541[i], 52);
            p1540:StylePathButton(i);
            v.ZIndex = PlayerVote == i and 4 or (#p1540.PathCards == 3 and i == 2 and 3 or 2);
        end;

        p1540:FillSeals(Paths.RetreatVotes, v1541[p1540.LobbyVoteIndex], 36);
        local v1542;

        if PlayerVote == nil then
            v1542 = false;
        else
            v1542 = PlayerVote == p1540.LobbyVoteIndex;
        end;

        p1540.Wilds:StyleRetreat(v1542);

        if p1540.RestVoteIndex and Paths:FindFirstChild("Rest") then
            p1540:FillSeals(Paths.RestVotes, v1541[p1540.RestVoteIndex], 36);
            local v1543;

            if PlayerVote == nil then
                v1543 = false;
            else
                v1543 = PlayerVote == p1540.RestVoteIndex;
            end;

            p1540.Wilds:StyleRetreat(v1543, "Rest");
        end;

        p1540:RefreshVoteParty();
    elseif p1540.VoteMode == "Oaths" then
        p1540.Oaths:Render(v1541);
    elseif p1540.VoteMode == "Omens" then
        p1540.Omens:Render(v1541);
    elseif p1540.VoteMode == "Event" then
        for i, v in p1540.EventOptions or {} do
            p1540.Wilds:StyleOption(v, PlayerVote == i, v1541[i] or {});
        end;
    elseif p1540.VoteMode == "Scene" then
        p1540.EventScene:RenderVotes(v1541, PlayerVote);
    end;

    p1540:RefreshVoteCount();
end;

function u19.StartVote(p1544, p1545) -- Line: 7527
    local v1546 = {};
    p1544.VoteToken = v1546;
    p1544.Votes = {};
    p1544.SealPicks = nil;
    p1544.Camp:RenderSeals(p1544.Votes);
    p1544.Wilds:StartTimer(p1545, v1546);
    p1544:RefreshVoteCount();
end;

function u19.UpdateVote(p1547, p1548, p1549) -- Line: 7538
    p1547.Votes = p1548 or {};

    if p1547.VoteMode then
        if not p1549 then
            p1547:PlaySealSounds(p1547.Votes);
        end;

        p1547:RenderVotes();
    else
        p1547.Camp:RenderSeals(p1547.Votes);
    end;

    if p1549 then
        if p1547.VoteMode == "Scene" then
            p1547.EventScene:VoteLocked();
        end;

        if p1547.VoteMode or p1547.MainUI.UI.Camp.Visible then
            p1547.Wilds.Fx:Play("VoteLocked");
        end;

        p1547.SealPicks = nil;
        local v1550;

        if p1547.VoteMode == "Paths" then
            v1550 = p1547.PathCards or nil;
        else
            v1550 = nil;
        end;

        p1547.LastPathCards = v1550;
        p1547.VoteToken = nil;
        p1547.Votes = {};
        p1547.VoteMode = nil;
        p1547.ChartArmed = false;
        p1547:RefreshChart();
    end;
end;

function u19.PlaySealSounds(p1551, p1552) -- Line: 7567
    local v1553 = {};

    for i, v in p1552 do
        if type(v) == "table" then
            local v1554 = i;

            for _, v2 in v do
                v1553[v2] = v1554;
            end;
        end;
    end;

    local v1555 = p1551.SealPicks or {};
    local v1556 = nil;

    for i, v in v1553 do
        if v1555[i] == nil then
            v1556 = "Stamp";
        elseif v1555[i] ~= v then
            v1556 = v1556 or "Tick";
        end;
    end;

    p1551.SealPicks = v1553;

    if v1556 then
        p1551.Wilds.Fx:Play(v1556);
    end;
end;

function u19.RefreshVowBadge(p1557) -- Line: 7591
    -- upvalues: ReplicatedStorage (copy), HttpService2 (copy)
    local VowBadge = p1557.MainUI.UI.Voting.Stage.Paths:FindFirstChild("VowBadge");

    if not VowBadge then
        return;
    end;

    local GameFolder = ReplicatedStorage.GameFolder;
    local v1558 = GameFolder:GetAttribute("Dread") or 0;
    local success, result = pcall(function() -- Line: 7597
        -- upvalues: HttpService2 (ref), GameFolder (copy)
        return HttpService2:JSONDecode(GameFolder:GetAttribute("VowInfo") or "[]");
    end);
    local v1559 = success and type(result) == "table" and (#result or 0) or 0;
    VowBadge.Visible = v1558 > 0;
    VowBadge.Seal.Number.Text = tostring(v1558);
    VowBadge.Text.Title.Text = `DREAD {v1558}`;
    VowBadge.Text.Sub.Text = GameFolder:GetAttribute("HiddenPaths") and "A path hidden" or (v1559 == 1 and "1 vow sworn" or `{v1559} vows sworn`);
end;

function u19.RevealHiddenPaths(u1560, p1561, p1562) -- Line: 7607
    if type(p1561) ~= "table" then
        return;
    end;

    local FogClear = u1560.MainUI.UI.Voting.Stage.Paths:FindFirstChild("FogClear");

    if FogClear then
        FogClear:Play();
    end;

    for i, v in p1561 do
        local v1563;

        if type(p1562) == "table" then
            v1563 = p1562[v] or nil;
        else
            v1563 = nil;
        end;

        u1560:UnveilPath(i, v, v1563);
    end;

    for i, v in u1560.PathCards or {} do
        local Fog = v:FindFirstChild("Fog");

        if Fog and (Fog.Visible and Fog.GroupTransparency < 0.5) then
            task.delay((i - 1) * 0.12, function() -- Line: 7619
                -- upvalues: Fog (copy), u1560 (copy), i (copy)
                if not Fog.Parent then
                    return;
                end;

                u1560:RevealPath(i);
            end);
        end;
    end;
end;

function u19.AnimateTravelDots(u1564) -- Line: 7627
    if u1564.TravelDotsRunning then
        return;
    end;

    u1564.TravelDotsRunning = true;
    task.spawn(function() -- Line: 7630
        -- upvalues: u1564 (copy)
        local Loading2 = u1564.MainUI.UI.Loading;
        local Dots = Loading2.Stage.Dots;
        local v1565 = 0;

        while Dots.Parent do
            v1565 = v1565 + 1;

            if Loading2.Visible then
                Dots["Dot" .. 1].ImageTransparency = v1565 % 3 + 1 == 1 and 0 or 0.65;
                Dots["Dot" .. 2].ImageTransparency = v1565 % 3 + 1 == 2 and 0 or 0.65;
                Dots["Dot" .. 3].ImageTransparency = v1565 % 3 + 1 == 3 and 0 or 0.65;
            end;

            task.wait(0.4);
        end;
    end);
end;

function u19.SetTravelCard(p1566, p1567) -- Line: 7646
    p1566.Wilds:SetTravelCard(p1567);
end;

function u19.FindEnemyFromIndex(p1568, p1569) -- Line: 7650
    local v1570 = nil;

    for _, child in ipairs(workspace.Enemies:GetChildren()) do
        if child:GetAttribute("Order") == p1569 then
            if not child:GetAttribute("Dead") and (child:GetAttribute("Health") or 1) > 0 then
                return child;
            end;

            v1570 = v1570 or child;
        end;
    end;

    return v1570;
end;

function u19.HandleTransitionFade(p1571, p1572) -- Line: 7664
    -- upvalues: LocalPlayer (copy)
    if not LocalPlayer:GetAttribute("UIReady") then
        return;
    end;

    local v1573 = p1571.PlayerClient and p1571.PlayerClient.StateQueue;
    local v1574;

    if v1573 then
        v1574 = v1573[2];
    else
        v1574 = v1573;
    end;

    if not p1572 and (v1574 and (v1574 ~= v1573[1] and table.find({ "Game", "Camp", "Gather", "Voting", "Loading", "Event" }, v1574))) then
        return;
    end;

    p1571.Wilds:Wipe(p1572);
end;

function u19.TransitionTo(p1575, p1576) -- Line: 7672
    local UI = p1575.MainUI.UI;
    p1575.TurnOver = false;

    if p1576 ~= "Event" and (p1575.EventScene and p1575.EventScene.Active) then
        p1575.EventScene:Exit();
    end;

    local v1577;

    if p1576 == "Event" and p1575.EventScene ~= nil then
        v1577 = p1575.EventScene.Active;
    else
        v1577 = false;
    end;

    for _, child in ipairs(UI:GetChildren()) do
        if child.Name ~= "TransitionScreen" and (child.Name ~= "InventoryUI" and (child.Name ~= "BountyTracker" and (child.Name ~= "BountyBoard" and (child.Name ~= "ItemActions" and (child.Name ~= "FloatingText" and (child.Name ~= "FloatingTextActive" and (child.Name ~= "PickupFeed" and (child.Name ~= "SettingsButton" and (child.Name ~= "SettingsPanel" and (child.Name ~= "Boons" and (child.Name ~= "BoonBadge" and (child.Name ~= "RelicPick" and (child.Name ~= "DescentScreen" and (child.Name ~= "LiftFade" and child.Name ~= "ProvingGrounds")))))))))))))) then
            if child.Name ~= "Spectate" then
                if child.Name == "Wilds" then
                    local v1578;

                    if p1576 == "Voting" or p1576 == "Loading" then
                        v1578 = true;
                    elseif p1576 == "Event" then
                        v1578 = not v1577;
                    else
                        v1578 = false;
                    end;

                    child.Visible = v1578;
                else
                    child.Visible = child.Name == (p1576 == "Event" and "Voting" or p1576);
                end;
            end;
        end;
    end;

    if p1575.Wilds then
        p1575.Wilds:OnState(p1576);
    end;

    if p1575.Camp then
        p1575.Camp:OnState(p1576);
    end;

    if p1575.Regroup then
        p1575.Regroup:OnState(p1576);
    end;

    if p1575.Station then
        p1575.Station:OnState(p1576);
    end;

    if p1575.TrophyRack then
        p1575.TrophyRack:OnState(p1576);
    end;

    if p1575.EclipseForge then
        p1575.EclipseForge:OnState(p1576);
    end;

    if p1575.Gather then
        p1575.Gather:OnState(p1576);
    end;

    if p1575.RunEnd and (p1576 ~= "" and p1576 ~= "RunEnd") then
        p1575.RunEnd:Hide();
    end;

    if p1575.Bounty then
        p1575.Bounty:OnState(p1576);
    end;
end;

function u19.PlayVoteToTravel(p1579) -- Line: 7719
    local v1580;

    if p1579.Wilds == nil then
        v1580 = false;
    else
        v1580 = p1579.Wilds:PlayVoteToTravel();
    end;

    return v1580;
end;

local u1581 = {
    Offense = { "Damage", "PhysDamage", "MagicDamage", "CritChance", "CritDamage", "Lifesteal", "InitiativeBonus" },
    Defense = { "DodgeChance", "BlockChance", "BlockAmount", "Threat", "Healing", "ManaRegen" }
};
local u1582 = {
    Damage = "Damage",
    PhysDamage = "Physical",
    MagicDamage = "Magic",
    CritChance = "Crit Chance",
    CritDamage = "Crit Damage",
    Lifesteal = "Lifesteal",
    InitiativeBonus = "Initiative",
    DodgeChance = "Dodge",
    BlockChance = "Block Chance",
    BlockAmount = "Block Amount",
    Threat = "Threat",
    Healing = "Healing",
    ManaRegen = "Mana Regen"
};
local u1583 = {
    Damage = "rbxassetid://103528054958762",
    PhysDamage = "rbxassetid://115991272979754",
    MagicDamage = "rbxassetid://105429355389589",
    CritChance = "rbxassetid://135310091423972",
    CritDamage = "rbxassetid://135310091423972",
    Lifesteal = "rbxassetid://122772733853943",
    InitiativeBonus = "rbxassetid://110438731158988",
    DodgeChance = "rbxassetid://76876616037629",
    BlockChance = "rbxassetid://84927873599356",
    BlockAmount = "rbxassetid://85032248155345",
    Threat = "rbxassetid://80921965131940",
    Healing = "rbxassetid://102450203434022",
    ManaRegen = "rbxassetid://84101369913409"
};
local u1584 = {
    Foe = {
        Colour = Color3.fromRGB(220, 90, 80),
        Kind = Color3.fromRGB(255, 150, 132)
    },
    Elite = {
        Colour = Color3.fromRGB(240, 178, 122),
        Kind = Color3.fromRGB(246, 206, 140)
    },
    Ally = {
        Colour = Color3.fromRGB(126, 190, 100),
        Kind = Color3.fromRGB(176, 228, 150)
    },
    Self = {
        Colour = Color3.fromRGB(185, 166, 230),
        Kind = Color3.fromRGB(200, 184, 245)
    }
};

function u19.GetTargetStatValue(p1585, p1586, p1587) -- Line: 7746
    -- upvalues: BalanceData (copy), HttpService (copy)
    local EffectiveEvade, v1588 = p1585:GetEffectiveEvade(p1586, p1587);

    if EffectiveEvade then
        return EffectiveEvade, v1588;
    end;

    local v1589 = tonumber(p1586:GetAttribute(p1587)) or 0;

    if not BalanceData.StatCaps[p1587] then
        return v1589, false;
    end;

    local Attribute = p1586:GetAttribute("StatSources");
    local success, result = pcall(function() -- Line: 7757
        -- upvalues: Attribute (copy), HttpService (ref)
        local v1590 = Attribute and HttpService:JSONDecode(Attribute);

        return v1590;
    end);
    local v1591 = success and type(result) == "table" and (result[p1587] or {}) or {};
    local v1592 = 0;

    for _, v in ipairs(BalanceData.CapExempt[p1587] or {}) do
        v1592 = v1592 + (tonumber(v1591[v]) or 0);
    end;

    local v1593 = BalanceData.CapStat(p1587, v1589, v1592);

    return v1593, v1593 < v1589;
end;

function u19.LoadBestiary(p1594) -- Line: 7769
    -- upvalues: ReplicatedStorage (copy), BestiaryData (copy), InventoryHandler (copy)
    local RequestPlayer = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("RequestPlayer");

    for i = 1, 6 do
        if BestiaryData.Attached then
            return;
        end;

        local success, result = pcall(RequestPlayer.InvokeServer, RequestPlayer, "GetBestiary");

        if success and BestiaryData.Attach(result) then
            p1594.TargetMovesFor = nil;

            if InventoryHandler.Bestiary then
                InventoryHandler.Bestiary:Refresh();
            end;

            return;
        end;

        task.wait(i * 2);
        local _ = i;
    end;
end;

function u19.BestiaryKills(p1595) -- Line: 7785
    -- upvalues: LocalPlayer (copy), HttpService2 (copy)
    local Attribute = LocalPlayer:GetAttribute("BestiaryKills");

    if Attribute ~= p1595.BestiaryRaw then
        p1595.BestiaryRaw = Attribute;
        local JSONDecode = HttpService2.JSONDecode;
        local v1596 = type(Attribute) == "string" and Attribute and Attribute or "{}";
        local success, result = pcall(JSONDecode, HttpService2, v1596);
        p1595.BestiaryCache = not (success and (type(result) == "table" and result)) and {} or result;
    end;

    return p1595.BestiaryCache or {};
end;

function u19.RefreshBaneMark(p1597, p1598, p1599) -- Line: 7795
    -- upvalues: BestiaryData (copy)
    if p1599 then
        p1599 = p1599:FindFirstChild("Bane");
    end;

    if not p1599 then
        return;
    end;

    local Attribute = p1598:GetAttribute("Name");
    local v1600;

    if p1598:GetAttribute("Enemy") == true and type(Attribute) == "string" then
        v1600 = BestiaryData.HasBane(Attribute, p1597:BestiaryKills()[Attribute]) or false;
    else
        v1600 = false;
    end;

    p1599.Visible = v1600;
end;

function u19.RenderTargetMoves(p1601, p1602, p1603) -- Line: 7802
    -- upvalues: BestiaryData (copy), u14 (copy)
    local FightsRule = p1602:FindFirstChild("FightsRule");
    local Moves = p1602:FindFirstChild("Moves");
    local Locked = p1602:FindFirstChild("Locked");
    local Bane = p1602:FindFirstChild("Bane");

    if not (FightsRule and (Moves and (Locked and Bane))) then
        return;
    end;

    local v1604;

    if p1603 then
        v1604 = BestiaryData.Get(p1603);
    else
        v1604 = p1603;
    end;

    FightsRule.Visible = v1604 ~= nil;
    Moves.Visible = false;
    Locked.Visible = false;
    Bane.Visible = false;

    if not v1604 then
        return;
    end;

    local v1605 = p1601:BestiaryKills()[p1603];
    local v1606 = tonumber(v1605) or 0;
    local v1607 = BestiaryData.Tier(p1603, v1606);

    if v1607 < 3 then
        local v1608 = BestiaryData.Thresholds(p1603)[3];
        Locked.Visible = true;
        Locked.Text.Text = `Slay <b><font color="#f4ead2">{v1608 - v1606}</font></b> more to learn its moves.\n<font size="12" color="#7d766a">{v1606} / {v1608} slain</font>`;
    else
        Moves.Visible = true;

        if p1601.TargetMovesFor ~= p1603 and v1604.Moves then
            p1601.TargetMovesFor = p1603;

            for _, child in Moves:GetChildren() do
                if child.Name == "MoveSlot" then
                    child:Destroy();
                end;
            end;

            for i, v in v1604.Moves do
                local v1609 = Moves.MoveSlotTemplate:Clone();
                v1609.Name = "MoveSlot";
                v1609.LayoutOrder = i;
                v1609.Visible = true;
                v1609.Button.Icon.Image = v.Icon or "";
                v1609.Button.ImageColor3 = u14[v.Kind] or u14.Basic;
                v1609.Parent = Moves;
                p1601:BindEnemyMove(v1609, p1603, i);
            end;
        end;
    end;

    if v1607 >= 5 then
        Bane.Visible = true;
        Bane.Text.Text = `<b><font color="#ffd479">BANE</font></b>   +{math.round(BestiaryData.Bane.Dealt * 100)}% damage to it, {math.round(BestiaryData.Bane.Taken * 100)}% less from it`;
    end;
end;

function u19.BindEnemyMove(u1610, u1611, p1612, p1613) -- Line: 7847
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    local Button = u1611.Button;
    local ImageColor3 = Button.ImageColor3;
    local u1614 = {
        Mob = p1612,
        Index = p1613
    };

    local function u1616(p1615) -- Line: 7851
        -- upvalues: TweenService (ref), Button (copy), TweenInfo_new_ret (ref), ImageColor3 (copy), u1611 (copy)
        TweenService:Create(Button, TweenInfo_new_ret, {
            Position = UDim2.fromOffset(0, p1615 and -3 or 0),
            ImageColor3 = p1615 and ImageColor3:Lerp(Color3.new(1, 1, 1), 0.45) or ImageColor3
        }):Play();
        TweenService:Create(u1611.Glow, TweenInfo_new_ret, {
            ImageTransparency = p1615 and 0.55 or 1
        }):Play();
    end;

    Button.MouseEnter:Connect(function() -- Line: 7855
        -- upvalues: u1611 (copy), u1616 (copy), u1610 (copy), u1614 (copy)
        local v1617 = u1611:FindFirstAncestor("TargetPreview") and u1611:FindFirstAncestor("TargetPreview"):FindFirstChild("Sounds");

        if v1617 then
            v1617 = v1617:FindFirstChild("MoveHover");
        end;

        if v1617 then
            v1617:Play();
        end;

        u1616(true);
        u1610:ShowSkillPreview("EnemyMove", u1614, u1611);
    end);
    Button.MouseLeave:Connect(function() -- Line: 7864
        -- upvalues: u1616 (copy), u1610 (copy)
        u1616(false);
        u1610:HideSkillPreview();
    end);
    Button.Activated:Connect(function(p1618) -- Line: 7868
        -- upvalues: u1610 (copy), u1616 (copy), u1614 (copy), u1611 (copy)
        if not p1618 or p1618.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local SkillPreview = u1610.MainUI.UI:FindFirstChild("SkillPreview");

        if SkillPreview and SkillPreview.Visible then
            u1616(false);
            u1610:HideSkillPreview();

            return;
        end;

        u1616(true);
        u1610:ShowSkillPreview("EnemyMove", u1614, u1611);
    end);
end;

function u19.GetEnemyMovePreviewData(p1619, p1620) -- Line: 7881
    -- upvalues: BestiaryData (copy), u13 (copy), u14 (copy), EffectData (copy)
    local v1621;

    if type(p1620) == "table" then
        v1621 = BestiaryData.Get(p1620.Mob);
    else
        v1621 = false;
    end;

    local v1622 = v1621 and v1621.Moves and v1621.Moves[p1620.Index];

    if not v1622 then
        return nil;
    end;

    local v1623 = v1622.Kind == "Basic" and true or v1622.Kind == "Active";
    local v1624 = u13[v1622.Kind] or "ENEMY MOVE";

    if v1622.Kind == "Trait" and type(v1622.Tag) == "string" then
        v1624 = `{v1624}  ·  {string.upper(v1622.Tag)}`;
    end;

    local v1625 = {
        Title = v1622.Name,
        Kind = v1623 and "Action" or "Passive",
        KindLabel = v1624,
        Description = v1622.Text or "",
        Icon = v1622.Icon,
        Effects = {}
    };
    local v1626;

    if v1622.Kind == "Trait" then
        v1626 = u14.Trait or nil;
    else
        v1626 = nil;
    end;

    v1625.Colour = v1626;

    if v1623 then
        v1625.Damage = v1622.Damage;
        v1625.DamageType = v1622.DamageType or p1619:GuessDamageType(v1622.Text);
        v1625.ManaCost = v1622.ManaCost or 0;
    end;

    local v1627 = type(v1622.Template) == "string" and (v1622.Template or "") or "";
    local v1628 = type(v1622.Values) == "table" and (v1622.Values or {}) or {};
    local v1629 = {};

    for i in string.gmatch(v1627, "{@(%w+)}") do
        local success, result = pcall(EffectData.Get, i);

        if not v1629[i] and (success and result) then
            v1629[i] = true;
            table.insert(v1625.Effects, p1619:DescribeEffect(i, v1627, v1628));
        end;
    end;

    return v1625;
end;

function u19.BestiaryTier(u1630, p1631, p1632, p1633) -- Line: 7917
    -- upvalues: afterCutscene (copy)
    if type(p1631) ~= "string" or type(p1632) ~= "number" then
        return;
    end;

    u1630.BestiaryQueue = u1630.BestiaryQueue or {};
    table.insert(u1630.BestiaryQueue, {
        Name = p1631,
        Tier = p1632,
        Kills = p1633
    });
    task.defer(function() -- Line: 7921
        -- upvalues: u1630 (copy)
        for i, v in u1630.CombatCards or {} do
            u1630:RefreshBaneMark(i, v);
        end;

        local TargetPreview = u1630.MainUI.UI.Game:FindFirstChild("TargetPreview");

        if TargetPreview and (TargetPreview.Visible and u1630.TargetInfoTarget) then
            u1630:RefreshTargetInfo(u1630.TargetInfoTarget);
        end;
    end);

    if u1630.BestiaryShowing then
        return;
    end;

    u1630.BestiaryShowing = true;
    task.spawn(afterCutscene, function() -- Line: 7932
        -- upvalues: u1630 (copy)
        while #u1630.BestiaryQueue > 0 do
            u1630:ShowBestiaryToast(table.remove(u1630.BestiaryQueue, 1));
        end;

        u1630.BestiaryShowing = false;
    end);
end;

function u19.ShowBestiaryToast(p1634, u1635) -- Line: 7940
    -- upvalues: u12 (copy), BestiaryData (copy), TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret3 (copy), TweenInfo_new_ret4 (copy)
    local BestiaryToast = p1634.MainUI.UI:FindFirstChild("BestiaryToast");
    local v1636 = u12[u1635.Tier];

    if not (BestiaryToast and v1636) then
        return;
    end;

    local Group = BestiaryToast.Group;
    local Text = Group.Text;
    local UI = p1634.MainUI.UI;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v1637 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local math_min_ret = math.min(v1637.X / 1920, v1637.Y / 1080);
    local math_clamp_ret = math.clamp(math_min_ret, 0.62, 1.1);
    BestiaryToast.Scale.Scale = math_clamp_ret;
    local math_round_ret = math.round(math_clamp_ret * 28);
    local Game = UI:FindFirstChild("Game");
    local v1638;

    if Game then
        v1638 = Game:FindFirstChild("Deck");
    else
        v1638 = Game;
    end;

    if v1638 and (Game.Visible and (v1638.Visible and v1638.AbsolutePosition.X < (28 + BestiaryToast.Size.X.Offset + 16) * math_clamp_ret)) then
        local Y = v1638.AbsolutePosition.Y;
        local Vitals = v1638:FindFirstChild("Vitals");

        if Vitals then
            Y = math.min(Y, Vitals.AbsolutePosition.Y);
        end;

        math_round_ret = math.round(UI.AbsolutePosition.Y + UI.AbsoluteSize.Y - Y + math_clamp_ret * 16);
    end;

    local function at(p1639) -- Line: 7962
        -- upvalues: math_clamp_ret (copy), math_round_ret (ref)
        return UDim2.new(0, math.round(p1639 * math_clamp_ret), 1, -math_round_ret);
    end;

    Text.Caption.Text = string.upper((`Bestiary  ·  {u1635.Name}`));
    Text.Headline.Text = BestiaryData.TierNames[u1635.Tier] or "";
    Text.Headline.Face.Text = Text.Headline.Text;
    local Sub = Text.Sub;

    if u1635.Tier == 5 then
        v1636 = string.format(v1636, math.round(BestiaryData.Bane.Dealt * 100), (math.round(BestiaryData.Bane.Taken * 100))) or v1636;
    end;

    Sub.Text = v1636;
    Group.Seal.Glyph.Image = BestiaryData.TierGlyphs[u1635.Tier] or "";
    Group.GroupTransparency = 1;
    BestiaryToast.Glow.ImageTransparency = 1;
    BestiaryToast.Position = UDim2.new(0, math.round(-36 * math_clamp_ret), 1, -math_round_ret);
    Group.Seal.Pop.Scale = 0.4;
    BestiaryToast.Visible = true;
    local Sounds = BestiaryToast:FindFirstChild("Sounds");

    if Sounds and Sounds:FindFirstChild("Page") then
        Sounds.Page:Play();
    end;

    TweenService:Create(Group, TweenInfo_new_ret2, {
        GroupTransparency = 0
    }):Play();
    TweenService:Create(BestiaryToast.Glow, TweenInfo_new_ret2, {
        ImageTransparency = u1635.Tier == 5 and 0.55 or 0.72
    }):Play();
    TweenService:Create(BestiaryToast, TweenInfo_new_ret2, {
        Position = UDim2.new(0, math.round(28 * math_clamp_ret), 1, -math_round_ret)
    }):Play();
    task.delay(0.12, function() -- Line: 7982
        -- upvalues: TweenService (ref), Group (copy), TweenInfo_new_ret3 (ref), u1635 (copy), Sounds (copy)
        TweenService:Create(Group.Seal.Pop, TweenInfo_new_ret3, {
            Scale = 1
        }):Play();

        if u1635.Tier == 5 and (Sounds and Sounds:FindFirstChild("Stamp")) then
            Sounds.Stamp:Play();
        end;
    end);
    task.wait(3.6);
    TweenService:Create(Group, TweenInfo_new_ret4, {
        GroupTransparency = 1
    }):Play();
    TweenService:Create(BestiaryToast.Glow, TweenInfo_new_ret4, {
        ImageTransparency = 1
    }):Play();
    TweenService:Create(BestiaryToast, TweenInfo_new_ret4, {
        Position = UDim2.new(0, math.round(-24 * math_clamp_ret), 1, -math_round_ret)
    }):Play();
    task.wait(0.5);
    BestiaryToast.Visible = false;
end;

function u19.SizeTargetPreview(p1640, p1641) -- Line: 7996
    -- upvalues: ScreenScale (copy), GuiService (copy)
    local Scale = p1641.Scale.Scale;

    if Scale <= 0 then
        return;
    end;

    local math_ceil_ret = math.ceil(p1641.Body.AbsoluteSize.Y / Scale + 46);
    local math_max_ret = math.max(160, math_ceil_ret);
    p1641.Size = UDim2.fromOffset(360, math_max_ret);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.ViewportSize.Y - 78 - (ScreenScale.IsTouch() and GuiService.TopbarInset.Height or 0);
    end;

    if workspace_CurrentCamera and (workspace_CurrentCamera > 0 and workspace_CurrentCamera < math_max_ret * Scale) then
        p1641.Scale.Scale = workspace_CurrentCamera / math_max_ret;
    end;
end;

function u19.RefreshTargetInfo(u1642, p1643) -- Line: 8008
    -- upvalues: LocalPlayer (copy), VariantData (copy), u1584 (copy), u1581 (copy), StatData (copy), u1582 (copy), u1583 (copy), EnemyData (copy), KeywordTips (copy), ScreenScale (copy), RunService (copy)
    local TargetPreview = u1642.MainUI.UI.Game:FindFirstChild("TargetPreview");

    if not (TargetPreview and (TargetPreview:FindFirstChild("Body") and (p1643 and p1643.Parent))) then
        return;
    end;

    local Color3_new_ret = Color3.new(1, 1, 1);
    local Body = TargetPreview.Body;
    local v1644 = p1643:GetAttribute("Enemy") == true;
    local v1645 = p1643 == LocalPlayer.Character;
    local Attribute = p1643:GetAttribute("Name");
    local v1646;

    if v1644 then
        v1646 = p1643:GetAttribute("Variant") or nil;
    else
        v1646 = nil;
    end;

    local v1647;

    if type(v1646) == "string" and type(VariantData[v1646]) == "table" then
        v1647 = VariantData[v1646] or nil;
    else
        v1647 = nil;
    end;

    local v1648;

    if v1644 then
        v1648 = p1643:GetAttribute("Elite") == true and true or v1647 ~= nil;
    else
        v1648 = v1644;
    end;

    local v1649 = v1645 and u1584.Self or v1648 and u1584.Elite or (v1644 and u1584.Foe or u1584.Ally);
    local v1650 = {};

    if v1644 then
        table.insert(v1650, v1648 and "ELITE FOE" or "FOE");
    else
        table.insert(v1650, v1645 and "YOU" or "ALLY");
        local Attribute2 = p1643:GetAttribute("Race");
        local Attribute3 = p1643:GetAttribute("Class");
        local table_concat_ret = table.concat({ type(Attribute2) == "string" and Attribute2 and Attribute2 or "", type(Attribute3) == "string" and Attribute3 and Attribute3 or "" }, " ");
        local string_gsub_ret = string.gsub(table_concat_ret, "^%s+", "");

        if string_gsub_ret ~= "" then
            table.insert(v1650, string.upper(string_gsub_ret));
        end;
    end;

    local Head = Body.Head;
    Head.Info.Title.Text = v1644 and Attribute and Attribute or p1643.Name;
    Head.Info.Kind.Text = table.concat(v1650, "  ·  ");
    Head.Info.Kind.TextColor3 = v1649.Kind;
    local Level = Head.Medal.Level;
    local v1651 = p1643:GetAttribute("Level") or "?";
    Level.Text = tostring(v1651);
    Head.Medal.Ring.ImageColor3 = v1649.Colour:Lerp(Color3_new_ret, 0.45);
    TargetPreview.Band.BackgroundColor3 = v1649.Colour;
    TargetPreview.TopLine.BackgroundColor3 = v1649.Colour;
    local Modifier = Body:FindFirstChild("Modifier");

    if Modifier then
        local v1652 = v1644 and (VariantData.AffixList(p1643:GetAttribute("DreadAffix")) or {}) or {};
        Modifier.Visible = v1647 ~= nil and true or #v1652 > 0;
        u1642.TargetModifierVariant = v1647 and v1646 and v1646 or nil;
        local Chip = Modifier.Chip;
        Chip.Visible = v1647 ~= nil;

        if v1647 then
            local VariantColour = u1642:GetVariantColour(v1647);
            Chip.Icon.Image = v1647.Icon or "";
            Chip.Icon.ImageColor3 = VariantColour;
            Chip.VariantName.Text = v1647.Label or v1646;
            Chip.VariantName.TextColor3 = VariantColour;
            Chip.BackgroundColor3 = Color3.fromRGB(26, 23, 21):Lerp(v1647.GradientA or VariantColour, 0.22);
        end;

        u1642.TargetAffixNames = {};
        u1642.TargetAffixChips = u1642.TargetAffixChips or setmetatable({}, {
            __mode = "k"
        });

        for i, v in ipairs({ "Affix", "Affix2" }) do
            local u1653 = Modifier:FindFirstChild(v);

            if u1653 then
                local v1654 = v1652[i];
                local v1655;

                if v1654 and VariantData.DreadAffixes then
                    v1655 = VariantData.DreadAffixes[v1654] or nil;
                else
                    v1655 = nil;
                end;

                u1653.Visible = v1655 ~= nil;
                u1642.TargetAffixNames[i] = v1655 and v1654 and v1654 or nil;

                if v1655 then
                    local VariantColour = u1642:GetVariantColour(v1655);
                    u1653.Icon.Image = v1655.Icon or "";
                    u1653.Icon.ImageColor3 = VariantColour;
                    u1653.VariantName.Text = v1655.Label or v1654;
                    u1653.VariantName.TextColor3 = VariantColour;
                    u1653.BackgroundColor3 = Color3.fromRGB(26, 23, 21):Lerp(v1655.GradientA or VariantColour, 0.22);
                end;

                if not u1642.TargetAffixChips[u1653] then
                    u1642.TargetAffixChips[u1653] = true;
                    local ImageColor3 = u1653.ImageColor3;

                    local function shownName() -- Line: 8080
                        -- upvalues: u1642 (copy), i (copy)
                        return u1642.TargetAffixNames and u1642.TargetAffixNames[i];
                    end;

                    u1653.MouseEnter:Connect(function() -- Line: 8083
                        -- upvalues: u1653 (copy), u1642 (copy), i (copy), Modifier (copy)
                        u1653.ImageColor3 = Color3.fromRGB(226, 216, 192);

                        if u1642.TargetAffixNames and u1642.TargetAffixNames[i] then
                            u1642:ShowSkillPreview("Variant", u1642.TargetAffixNames and u1642.TargetAffixNames[i], Modifier);
                        end;
                    end);
                    u1653.MouseLeave:Connect(function() -- Line: 8089
                        -- upvalues: u1653 (copy), ImageColor3 (copy), u1642 (copy)
                        u1653.ImageColor3 = ImageColor3;
                        u1642:HideSkillPreview();
                    end);
                    u1653.Activated:Connect(function(p1656) -- Line: 8093
                        -- upvalues: u1642 (copy), i (copy), Modifier (copy)
                        if not p1656 or p1656.UserInputType ~= Enum.UserInputType.Touch then
                            return;
                        end;

                        local SkillPreview = u1642.MainUI.UI:FindFirstChild("SkillPreview");

                        if SkillPreview and SkillPreview.Visible then
                            u1642:HideSkillPreview();

                            return;
                        end;

                        if u1642.TargetAffixNames and u1642.TargetAffixNames[i] then
                            u1642:ShowSkillPreview("Variant", u1642.TargetAffixNames and u1642.TargetAffixNames[i], Modifier);
                        end;
                    end);
                end;
            end;
        end;

        u1642.TargetAffixName = u1642.TargetAffixNames[1];

        if u1642.TargetModifierChip ~= Chip then
            u1642.TargetModifierChip = Chip;
            local ImageColor3 = Chip.ImageColor3;
            Chip.MouseEnter:Connect(function() -- Line: 8109
                -- upvalues: Chip (copy), u1642 (copy), Modifier (copy)
                Chip.ImageColor3 = Color3.fromRGB(226, 216, 192);

                if u1642.TargetModifierVariant then
                    u1642:ShowSkillPreview("Variant", u1642.TargetModifierVariant, Modifier);
                end;
            end);
            Chip.MouseLeave:Connect(function() -- Line: 8115
                -- upvalues: Chip (copy), ImageColor3 (copy), u1642 (copy)
                Chip.ImageColor3 = ImageColor3;
                u1642:HideSkillPreview();
            end);
            Chip.Activated:Connect(function(p1657) -- Line: 8119
                -- upvalues: u1642 (copy), Modifier (copy)
                if not p1657 or p1657.UserInputType ~= Enum.UserInputType.Touch then
                    return;
                end;

                local SkillPreview = u1642.MainUI.UI:FindFirstChild("SkillPreview");

                if SkillPreview and SkillPreview.Visible then
                    u1642:HideSkillPreview();

                    return;
                end;

                if u1642.TargetModifierVariant then
                    u1642:ShowSkillPreview("Variant", u1642.TargetModifierVariant, Modifier);
                end;
            end);
        end;
    end;

    local function fillBar(p1658, p1659, p1660) -- Line: 8131
        local v1661 = (tonumber(p1659) or 0) * 10;
        local v1662 = math.round(v1661) / 10;
        local v1663 = tonumber(p1660) or 1;
        local math_max_ret = math.max(v1663, 1);
        p1658.Track.Fill.Size = UDim2.fromScale(math.clamp(v1662 / math_max_ret, 0, 1), 1);
        p1658.Value.Text = `{v1662} / {math.round(math_max_ret * 10) / 10}`;
    end;

    fillBar(Body.Bars.Health, p1643:GetAttribute("Health"), p1643:GetAttribute("MaxHealth"));
    local v1664 = tonumber(p1643:GetAttribute("Health")) or 0;
    local math_max_ret = math.max(v1664, 0);
    local v1665 = tonumber(p1643:GetAttribute("MaxHealth")) or 1;
    local math_max_ret2 = math.max(v1665, 1);
    local v1666 = u1642:SetSoulForce(Body.Bars.Health.Track, p1643, math_max_ret2);

    if math_max_ret2 < v1666 then
        Body.Bars.Health.Track.Fill.Size = UDim2.fromScale(math.clamp(math_max_ret / v1666, 0, 1), 1);
    end;

    u1642:SetWardBar(Body.Bars.Health.Track, p1643, math_max_ret, v1666);
    local Ward = u1642:GetWard(p1643);
    local v1667, v1668 = u1642:SoulForceOf(p1643);
    local Debt = u1642:GetDebt(p1643);

    if Ward > 0 or (v1668 > 0 or Debt > 0) then
        local v1669 = math.round(math_max_ret * 10) / 10;
        local v1670 = Ward > 0 and `<font color="#d2daff"> +{math.round(Ward * 10) / 10}</font>` or "";
        local v1671 = Debt > 0 and `<font color="#e8665c"> −{math.round(Debt * 10) / 10}</font>` or "";
        local v1672 = v1668 > 0 and `<font color="#5fc9bf"> +{math.round(v1667 * 10) / 10}</font>` or "";
        Body.Bars.Health.Value.Text = `{v1669}{v1670}{v1671} / {math.round(math_max_ret2 * 10) / 10}{v1672}`;
    end;

    fillBar(Body.Bars.Mana, p1643:GetAttribute("Mana"), p1643:GetAttribute("MaxMana"));
    u1642:SetManaLabel(Body.Bars.Mana, p1643);
    local v1673 = false;

    for _, child in Body.Attributes:GetChildren() do
        if child:IsA("Frame") then
            local v1674 = tonumber(p1643:GetAttribute(child.Name)) or 0;
            v1673 = v1674 ~= 0 and true or v1673;
            child.Value.Text = tostring(v1674);
            child.Value.TextColor3 = v1674 > 0 and Color3.fromRGB(246, 236, 214) or Color3.fromRGB(110, 104, 92);
            child.Short.TextColor3 = u1642:GetAttributeColour(child.Name);
        end;
    end;

    Body.Attributes.Visible = not v1644 or v1673;
    u1642:RenderStatus(TargetPreview, p1643);

    for i, v in u1581 do
        local v1675 = Body.Stats[i];

        for i2, v2 in ipairs(v) do
            local u1676 = v1675:FindFirstChild(v2);

            if not u1676 then
                u1676 = Body.Stats.StatRowTemplate:Clone();
                u1676.Name = v2;
                u1676.Visible = true;
                u1676.Parent = v1675;
                u1676.MouseEnter:Connect(function() -- Line: 8183
                    -- upvalues: u1642 (copy), LocalPlayer (ref), v2 (copy), u1676 (ref)
                    local TargetInfoTarget = u1642.TargetInfoTarget;
                    u1642:ShowSkillPreview(TargetInfoTarget and TargetInfoTarget == LocalPlayer.Character and "Stat" or "TargetStat", v2, u1676);
                end);
                u1676.MouseLeave:Connect(function() -- Line: 8187
                    -- upvalues: u1642 (copy)
                    u1642:HideSkillPreview();
                end);
            end;

            u1676.LayoutOrder = i2;
            local TargetStatValue, v1677 = u1642:GetTargetStatValue(p1643, v2);
            local v1678 = math.round(TargetStatValue * 100) / 100;
            local v1679 = StatData.Flat[v2] == true;
            local v1680 = v1678 == 0;
            u1676.Label.Text = u1582[v2] or (StatData.Stats[v2] or v2);
            u1676.Label.TextColor3 = v1680 and Color3.fromRGB(110, 104, 92) or Color3.fromRGB(214, 205, 184);
            u1676.Glyph.Image = u1583[v2] or "";
            u1676.Glyph.ImageColor3 = v1680 and Color3.fromRGB(90, 86, 78) or Color3.fromRGB(201, 192, 168);
            local v1681 = tostring(v1678) .. (v1679 and "" or "%");

            if v1677 then
                v1681 = `<font size="9" color="#a89f90">MAX </font>{v1681}`;
            end;

            u1676.Value.Text = v1681;
            u1676.Value.TextColor3 = v1680 and Color3.fromRGB(93, 90, 82) or Color3.fromRGB(250, 204, 21);
            u1676.BackgroundTransparency = i2 % 2 == 1 and 0.965 or 1;
        end;
    end;

    local v1682 = v1644 and Attribute and (EnemyData.FormatDescription(Attribute) or "") or "";
    Body.Description.Text = KeywordTips.Mark(v1682);
    Body.Description.Visible = v1682 ~= "";
    KeywordTips.Bind(Body.Description, {
        Anchor = TargetPreview
    });
    u1642:RenderTargetMoves(Body, v1644 and Attribute and Attribute or nil);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v1683 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local Scale = TargetPreview.Scale;
    local math_min_ret = math.min(v1683.X / 1920, v1683.Y / 1080);
    local v1684 = ScreenScale.IsTouch() and 0.36 or 0.62;
    Scale.Scale = math.clamp(math_min_ret, v1684, 1.1);
    u1642:SizeTargetPreview(TargetPreview);
    u1642.TargetPreviewToken = (u1642.TargetPreviewToken or 0) + 1;
    local TargetPreviewToken = u1642.TargetPreviewToken;
    task.spawn(function() -- Line: 8222
        -- upvalues: RunService (ref), TargetPreview (copy), u1642 (copy), TargetPreviewToken (copy)
        RunService.Heartbeat:Wait();

        if TargetPreview.Visible and u1642.TargetPreviewToken == TargetPreviewToken then
            u1642:SizeTargetPreview(TargetPreview);
            RunService.Heartbeat:Wait();

            if TargetPreview.Visible and u1642.TargetPreviewToken == TargetPreviewToken then
                u1642:SizeTargetPreview(TargetPreview);
            end;
        end;
    end);
end;

function u19.InRunPhase(p1685) -- Line: 8234
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder and GameFolder:GetAttribute("LeverPhase") == true then
        return true;
    end;

    local Character = game.Players.LocalPlayer.Character;
    local v1686;

    if Character == nil then
        v1686 = false;
    else
        v1686 = Character:GetAttribute("ForceShiftLock") == true;
    end;

    return v1686;
end;

function u19.TargetInfo(u1687, p1688, u1689, p1690) -- Line: 8243
    -- upvalues: AmbienceHandler (copy), u1581 (copy), FunctionUtils (copy)
    local TargetPreview = u1687.MainUI.UI.Game:FindFirstChild("TargetPreview");

    if not TargetPreview then
        return;
    end;

    u1687:ClearConnect("TargetInfo", true);
    local Visible = TargetPreview.Visible;

    if p1688 then
        if u1689 == nil then
            p1688 = false;
        else
            p1688 = not u1687:InRunPhase();
        end;
    end;

    TargetPreview.Visible = p1688;

    if not TargetPreview.Visible then
        u1687.TargetInfoTarget = nil;
        u1687:HideStatusPreview();
        u1687:HideSkillPreview();

        return;
    end;

    local v1691 = not Visible or u1687.TargetInfoTarget ~= u1689;
    u1687.TargetInfoTarget = u1689;
    u1687:RefreshTargetInfo(u1689);

    if v1691 then
        AmbienceHandler:PlaySound("PreviewItem", true);
    end;

    local v1692 = { "Health", "MaxHealth", "Mana", "MaxMana", "ManaLabel", "Effects", "Level", "StatSources", "Variant", "DreadAffix", "EffectiveDodge", "EffectiveBlock", "DodgeCapped", "BlockCapped", "SoulForce", "SoulForceMax" };

    for _, v in u1581 do
        for _, v2 in ipairs(v) do
            table.insert(v1692, v2);
        end;
    end;

    for _, v in { "Strength", "Constitution", "Dexterity", "Intelligence", "Faith" } do
        table.insert(v1692, v);
    end;

    for _, v in ipairs(v1692) do
        FunctionUtils:SetupConnect(u1687, "TargetInfo" .. v, u1689:GetAttributeChangedSignal(v):Connect(function() -- Line: 8276
            -- upvalues: u1687 (copy), u1689 (copy)
            u1687:RefreshTargetInfo(u1689);
        end));
    end;

    FunctionUtils:SetupConnect(u1687, "TargetInfoRemoved", u1689.AncestryChanged:Connect(function() -- Line: 8281
        -- upvalues: u1689 (copy), u1687 (copy)
        if not u1689:IsDescendantOf(workspace) then
            u1687:TargetInfo(false);
        end;
    end));
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        FunctionUtils:SetupConnect(u1687, "TargetInfoPhase", GameFolder:GetAttributeChangedSignal("LeverPhase"):Connect(function() -- Line: 8289
            -- upvalues: u1687 (copy)
            if u1687:InRunPhase() then
                u1687:TargetInfo(false);
            end;
        end));
    end;

    local Character = game.Players.LocalPlayer.Character;

    if Character then
        FunctionUtils:SetupConnect(u1687, "TargetInfoShiftLock", Character:GetAttributeChangedSignal("ForceShiftLock"):Connect(function() -- Line: 8297
            -- upvalues: u1687 (copy)
            if u1687:InRunPhase() then
                u1687:TargetInfo(false);
            end;
        end));
    end;
end;

function u19.SetupBountyUI(p1693) -- Line: 8305
    -- upvalues: script_Bounty (copy)
    p1693.Bounty = script_Bounty.new(p1693);
end;

function u19.GetBounty(p1694, p1695, p1696) -- Line: 8309
    -- upvalues: BountyData (copy)
    local v1697 = BountyData.Zones[p1695 or ""];

    if v1697 then
        if p1696 then
            p1696 = v1697[p1696];
        end;
    else
        p1696 = v1697;
    end;

    return p1696;
end;

function u19.BountyMoment(p1698, p1699, p1700, p1701, ...) -- Line: 8314
    if p1698.Bounty then
        p1698.Bounty:Moment(p1699, p1700, p1701, ...);
    end;
end;

function u19.RefreshBountyTracker(p1702) -- Line: 8320
    if p1702.Bounty then
        p1702.Bounty:RefreshTracker();
    end;
end;

function u19.ClearConnect(p1703: table, p1704: string, p1705: any) -- Line: 8326
    if p1705 then
        for i, _ in pairs(p1703.Connects) do
            if string.find(i, p1704) then
                p1703.Connects[i]:Disconnect();
                p1703.Connects[i] = nil;
            end;
        end;

        return;
    end;

    if p1703.Connects[p1704] then
        p1703.Connects[p1704]:Disconnect();
        p1703.Connects[p1704] = nil;
    end;
end;

local u1706 = { "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" };

function u19.UpdateWaveCounter(p1707) -- Line: 8344
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    if not (GameFolder and p1707.TopBar) then
        return;
    end;

    local Attribute = GameFolder:GetAttribute("Wave");
    local Attribute2 = GameFolder:GetAttribute("WaveTotal");
    p1707.TopBar.Wave = Attribute and (Attribute2 and `{Attribute}/{Attribute2}`) or nil;
    p1707:SetTopBarRound(p1707.TopBar.Round);
end;

function u19.ArenaText(p1708) -- Line: 8353
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");
    local v1709;

    if GameFolder then
        v1709 = GameFolder:GetAttribute("ArenaTarget");
    else
        v1709 = GameFolder;
    end;

    if not v1709 then
        return nil;
    end;

    local v1710 = `SLAIN {GameFolder:GetAttribute("ArenaKills") or 0}/{v1709}`;
    local Attribute = GameFolder:GetAttribute("ArenaEnds");

    if Attribute then
        local v1711 = Attribute - workspace:GetServerTimeNow();
        local math_ceil_ret = math.ceil(v1711);
        local math_max_ret = math.max(0, math_ceil_ret);
        local string_format_ret = string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);

        if math_max_ret <= 10 then
            string_format_ret = `<font color="#d9573f">{string_format_ret}</font>`;
        end;

        v1710 = v1710 .. `<font color="#a8a090">  ·  </font>{string_format_ret}`;
    end;

    return v1710;
end;

function u19.UpdateArenaCounter(u1712) -- Line: 8371
    -- upvalues: RunService (copy)
    if not u1712.TopBar then
        return;
    end;

    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");
    local v1713 = GameFolder and GameFolder:GetAttribute("ArenaTarget") and GameFolder:GetAttribute("ArenaEnds");

    if v1713 and not u1712.Connects.ArenaClock then
        local u1714 = 0;
        u1712.Connects.ArenaClock = RunService.Heartbeat:Connect(function() -- Line: 8377
            -- upvalues: u1714 (ref), u1712 (copy)
            if os.clock() - u1714 < 0.2 then
                return;
            end;

            u1714 = os.clock();
            u1712:SetTopBarRound(u1712.TopBar.Round);
        end);
    elseif not v1713 then
        u1712:ClearConnect("ArenaClock");
    end;

    u1712:SetTopBarRound(u1712.TopBar.Round);
end;

function u19.ShowWave(u1715, p1716, p1717, p1718) -- Line: 8388
    -- upvalues: u1706 (copy), TweenService (copy)
    local WaveBanner = u1715.MainUI.UI.Game:FindFirstChild("WaveBanner");

    if not (WaveBanner and (p1716 and p1717)) then
        return;
    end;

    local Group = WaveBanner.Group;
    u1715.WaveToken = (u1715.WaveToken or 0) + 1;
    local WaveToken = u1715.WaveToken;
    Group.Eyebrow.Text = "WAVE " .. p1716 .. " OF " .. p1717;
    Group.Title.Text = p1717 <= p1716 and "Final Wave" or "Wave " .. (u1706[p1716] or tostring(p1716));
    Group.Flavour.Text = p1718 or "";
    local v1719;

    if p1718 == nil then
        v1719 = false;
    else
        v1719 = p1718 ~= "";
    end;

    Group.Flavour.Visible = v1719;
    Group.GroupTransparency = 1;
    Group.Size = UDim2.new(1.08, 0, 1.08, 0);
    WaveBanner.Visible = true;
    TweenService:Create(Group, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        GroupTransparency = 0,
        Size = UDim2.new(1, 0, 1, 0)
    }):Play();
    task.delay(2.4, function() -- Line: 8406
        -- upvalues: u1715 (copy), WaveToken (copy), TweenService (ref), Group (copy), WaveBanner (copy)
        if u1715.WaveToken ~= WaveToken then
            return;
        end;

        local v1720 = TweenService:Create(Group, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            GroupTransparency = 1
        });
        v1720:Play();
        v1720.Completed:Wait();

        if u1715.WaveToken == WaveToken then
            WaveBanner.Visible = false;
        end;
    end);
end;

function u19.UpdateUI(p1721) -- Line: 8417
    -- upvalues: InventoryHandler (copy)
    InventoryHandler:UpdateUI();
    p1721:ScaleVoteScreens();
    p1721:ScaleCombatHud();
    p1721.OverheadFit = p1721:OverheadFitScale();
end;

return u19;
-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local InputMode = require(game:GetService("ReplicatedStorage"):WaitForChild("InputMode"));
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local UserInputService = game:GetService("UserInputService");
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local AmbienceHandler = require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
local Signal = require(ReplicatedStorage.Classes.Signal);
require(ReplicatedStorage.Classes.FunctionUtils);
local Rarities = require(ReplicatedStorage.Data.Rarities);
local ItemsData = require(ReplicatedStorage.Data.ItemsData);
local StatData = require(ReplicatedStorage.Data.StatData);
local WeaponData = require(ReplicatedStorage.Data.WeaponData);
local VendorsData = require(ReplicatedStorage.Data.VendorsData);
local PassiveData = require(ReplicatedStorage.Data.PassiveData);
local SetData = require(ReplicatedStorage.Data.SetData);
local EffectData = require(ReplicatedStorage.Data.EffectData);
local KeywordTips = require(ReplicatedStorage.Classes.KeywordTips);
local HandData = require(ReplicatedStorage.Data.HandData);
local PrefixData = require(ReplicatedStorage.Data.PrefixData);
local AwakenData = require(ReplicatedStorage.Data.AwakenData);
local TemperData = require(ReplicatedStorage.Data.TemperData);
local DreadforgedData = require(ReplicatedStorage.Data.DreadforgedData);
local VowData = require(ReplicatedStorage.Data.VowData);
local ItemGlyphs = require(ReplicatedStorage.Data.ItemGlyphs);
local script_CardHeader = require(script.CardHeader);
local script_CellFX = require(script.CellFX);
local script_TemperBench = require(script.TemperBench);
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local UI = ReplicatedStorage.Storage.UI;
local Vendors = ReplicatedStorage.Vendors;
local u1 = {
    ["TO STASH"] = true,
    ["FROM STASH"] = true,
    SOLD = true,
    SPENT = true,
    TRADED = true,
    USED = true,
    RETURNED = true
};
local Color3_new_ret = Color3.new(1, 1, 1);
local u2 = {
    Bone = Color3.fromRGB(201, 192, 168),
    Ivory = Color3.fromRGB(244, 234, 210),
    Body = Color3.fromRGB(214, 205, 184),
    Muted = Color3.fromRGB(168, 160, 144),
    Dim = Color3.fromRGB(141, 134, 118),
    Faint = Color3.fromRGB(111, 104, 92),
    Ghost = Color3.fromRGB(88, 84, 76),
    Gold = Color3.fromRGB(240, 205, 120),
    GoldHot = Color3.fromRGB(246, 214, 144),
    Value = Color3.fromRGB(250, 204, 21),
    Amber = Color3.fromRGB(240, 168, 104),
    Lilac = Color3.fromRGB(200, 170, 255),
    Green = Color3.fromRGB(126, 217, 87),
    GreenText = Color3.fromRGB(159, 224, 138),
    Red = Color3.fromRGB(255, 90, 82),
    RedText = Color3.fromRGB(255, 138, 128),
    Short = Color3.fromRGB(255, 154, 143),
    Passive = Color3.fromRGB(255, 170, 70),
    TabIdle = Color3.fromRGB(201, 192, 168),
    Ember = Color3.fromRGB(240, 178, 122),
    LossHalo = Color3.fromRGB(150, 62, 52),
    LossKind = Color3.fromRGB(206, 146, 132),
    Stone = Color3.fromRGB(232, 200, 140)
};
local u3 = {
    Helmet = "rbxassetid://106585904765130",
    Neck = "rbxassetid://70544265590173",
    Back = "rbxassetid://110918704132035",
    Waist = "rbxassetid://82256923275226",
    Ring = "rbxassetid://133394543074637",
    Earring = "rbxassetid://83127640060706",
    Legs = "rbxassetid://98826240512881",
    Potion = "rbxassetid://118963889061740",
    Material = "rbxassetid://102048177757354",
    Title = "rbxassetid://80208947611742",
    Stash = "rbxassetid://92434952766703",
    Anvil = "rbxassetid://131770839906860",
    Bag = "rbxassetid://118823977592808",
    Junk = "rbxassetid://90146922672115",
    Boots = "rbxassetid://121941068442913",
    Coin = "rbxassetid://98656745014531",
    Star = "rbxassetid://113829711181625",
    Faith = "rbxassetid://76831919448684",
    Dagger = "rbxassetid://78313436531879",
    Staff = "rbxassetid://110206098677598",
    Sword = "rbxassetid://115991272979754",
    Shield = "rbxassetid://84927873599356",
    Chest = "rbxassetid://79460536644773",
    Fist = "rbxassetid://100186803268526",
    Str = "rbxassetid://103528054958762",
    Crit = "rbxassetid://135310091423972",
    Dex = "rbxassetid://110438731158988",
    Eye = "rbxassetid://80921965131940",
    Hp = "rbxassetid://122772733853943",
    Wall = "rbxassetid://85032248155345",
    Dodge = "rbxassetid://76876616037629",
    Regen = "rbxassetid://84101369913409",
    Mend = "rbxassetid://102450203434022",
    Mana = "rbxassetid://73549928335339",
    Trade = "rbxassetid://83657427791381",
    Int = "rbxassetid://105429355389589",
    Shade = "rbxassetid://116169565492967"
};
local u4 = {
    Weapons = "WEAPON",
    OffHand = "OFF-HAND",
    Helmets = "HELMET",
    Chest = "ARMOR",
    Legs = "LEGS",
    Boots = "BOOTS",
    Rings = "RING",
    Earrings = "EARRING",
    Back = "BACK",
    Neck = "NECK",
    Waist = "BELT",
    Titles = "TITLE",
    Potions = "POTION",
    Meals = "MEAL",
    Materials = "MATERIAL"
};
local u5 = {
    MaxHealth = "Hp",
    Health = "Hp",
    Lifesteal = "Hp",
    MaxMana = "Mana",
    Mana = "Mana",
    ManaRegen = "Regen",
    BlockChance = "Shield",
    BlockAmount = "Wall",
    DodgeChance = "Dodge",
    CritChance = "Crit",
    CritDamage = "Crit",
    PhysDamage = "Sword",
    BaseDamage = "Sword",
    Damage = "Str",
    MagicDamage = "Int",
    HolyDamage = "Faith",
    Healing = "Mend",
    Threat = "Eye",
    InitiativeBonus = "Dex"
};
local u6 = { "I", "II", "III", "IV", "V", "VI" };
local u7 = {
    ALL = {},
    GEAR = { "Weapons", "OffHand", "Helmets", "Chest", "Legs", "Boots", "Rings", "Earrings", "Back", "Neck", "Titles", "Waist" },
    POTIONS = { "Potions" },
    MATS = { "Materials" },
    JUNK = { "Junk" }
};
local u8 = { "Tier", "Type", "Value" };
local u9 = {
    Tier = "SORT: TIER",
    Type = "SORT: TYPE",
    Value = "SORT: GOLD"
};
local u10 = { "Weapons", "OffHand", "Helmets", "Chest", "Legs", "Boots", "Rings", "Earrings", "Back", "Neck", "Titles", "Waist", "Potions", "Meals", "Materials" };
local u11 = {
    Rings = 2,
    Earrings = 2
};
local u12 = { { "Survival", { "Health", "BlockChance", "BlockAmount", "DodgeChance", "Healing", "Lifesteal", "Threat" } }, { "Offense", { "Damage", "PhysDamage", "MagicDamage", "HolyDamage", "CritChance", "CritDamage", "InitiativeBonus" } }, { "Resources", { "Mana", "ManaRegen" } } };
local u13 = { "All", "Weapons", "OffHand", "Helmets", "Chest", "Back", "Neck", "Waist", "Boots", "Rings", "Earrings", "Potions", "Meals" };
local u14 = {
    [Enum.KeyCode.K] = "Craft",
    [Enum.KeyCode.H] = "Stash",
    [Enum.KeyCode.T] = "Trader",
    [Enum.KeyCode.B] = "Bestiary"
};
local u15 = {
    Craft = "Crafting",
    Stash = "Party stash",
    Trader = "The Trader",
    Reforge = "Whetstone",
    Awaken = "Heartwood",
    Bestiary = "Bestiary"
};
local u16 = {
    Character = true,
    Bestiary = true
};
local TweenInfo_new_ret = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out);

local function playFxSound(p17) -- Line: 162
    -- upvalues: ReplicatedStorage (copy)
    local v18 = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild(p17);

    if not v18 then
        return;
    end;

    local v19 = v18:Clone();
    v19.Parent = game:GetService("SoundService");
    v19:Play();
    game:GetService("Debris"):AddItem(v19, math.max(v19.TimeLength, 1) + 2);
end;

local u20 = {
    Filled = "rbxassetid://110634897516804",
    Empty = "rbxassetid://78523470029831"
};
local u21 = { {
        Y = 0,
        W = 104,
        H = 44,
        AnchorY = 0.5
    }, {
        Y = 48,
        W = 144,
        H = 52,
        AnchorY = 0.5
    }, {
        Y = 104,
        W = 184,
        H = 60,
        AnchorY = 0.5
    }, {
        Y = 168,
        W = 216,
        H = 76,
        AnchorY = 0.5526
    }, {
        Y = 248,
        W = 248,
        H = 96,
        AnchorY = 0.6042
    }, {
        Y = 348,
        W = 272,
        H = 108,
        AnchorY = 0.537
    } };

local function paintCrest(p22, p23, p24) -- Line: 189
    -- upvalues: u21 (copy), Color3_new_ret (copy)
    local v25 = u21[math.clamp(p23 or 1, 1, #u21)];
    local Vector2_new_ret = Vector2.new(0, v25.Y);
    local Vector2_new_ret2 = Vector2.new(v25.W, v25.H);
    p22.ImageRectOffset = Vector2_new_ret;
    p22.ImageRectSize = Vector2_new_ret2;
    p22.Size = UDim2.fromOffset(v25.W * 0.55, v25.H * 0.55);
    p22.AnchorPoint = Vector2.new(0.5, v25.AnchorY);
    local Gem = p22:FindFirstChild("Gem");

    if Gem then
        Gem.ImageRectOffset = Vector2_new_ret;
        Gem.ImageRectSize = Vector2_new_ret2;
        Gem.ImageColor3 = p24:Lerp(Color3_new_ret, 0.45);
    end;
end;

local function setSlotArt(p26, p27) -- Line: 205
    local Socket = p26:FindFirstChild("Socket");

    if Socket then
        Socket.Image = p27 and "rbxassetid://110634897516804" or "rbxassetid://78523470029831";
    end;

    local Fill = p26:FindFirstChild("Fill");

    if Fill then
        Fill.Visible = p27;
    end;
end;

local function setQuantity(p28, p29) -- Line: 216
    local QtyBadge = p28:FindFirstChild("QtyBadge");

    if QtyBadge then
        QtyBadge.Visible = p29 ~= "";
        QtyBadge.Amount.Text = p29;

        return;
    end;

    local Quantity = p28:FindFirstChild("Quantity");

    if Quantity then
        Quantity.Text = p29;
    end;
end;

local function upper(p30) -- Line: 229
    return string.upper(p30 or "");
end;

local function statLabel(p31) -- Line: 233
    -- upvalues: StatData (copy)
    return p31 == "BaseDamage" and "Base Damage" or (p31 == "InitiativeBonus" and "Initiative" or (StatData.Stats[p31] or string.gsub(p31, "(%l)(%u)", "%1 %2")));
end;

local function isFlat(p32) -- Line: 239
    -- upvalues: StatData (copy)
    return p32 == "BaseDamage" and true or StatData.Flat[p32] == true;
end;

local function round(p33) -- Line: 243
    return math.round(p33 * 100) / 100;
end;

local function paintArt(p34, p35) -- Line: 260
    -- upvalues: ItemGlyphs (copy)
    local Attribute = p34:GetAttribute("GlyphResample");

    if Attribute == nil then
        Attribute = p34.ResampleMode.Name;
        p34:SetAttribute("GlyphResample", Attribute);
    end;

    if not ItemGlyphs.IsArt(p35) then
        p34.ResampleMode = Enum.ResamplerMode[Attribute];

        return;
    end;

    p34.ImageColor3 = Color3.new(1, 1, 1);
    p34.ResampleMode = Enum.ResamplerMode.Default;
end;

local u36 = nil;

local function viewCharacter() -- Line: 276
    -- upvalues: u36 (ref), LocalPlayer (copy)
    return u36 and u36.Character or LocalPlayer.Character;
end;

local function currentClass() -- Line: 280
    -- upvalues: u36 (ref), LocalPlayer (copy)
    local v37 = u36 and u36.Character or LocalPlayer.Character;

    if v37 then
        v37 = v37:GetAttribute("Class");
    end;

    return v37;
end;

local function currentLevel() -- Line: 285
    -- upvalues: u36 (ref), LocalPlayer (copy)
    local v38 = u36 and u36.Character or LocalPlayer.Character;

    return v38 and v38:GetAttribute("Level") or 1;
end;

local function usableBy(p39) -- Line: 290
    -- upvalues: u36 (ref), LocalPlayer (copy), ReplicatedStorage (copy)
    if u36 ~= nil and (p39 and p39.IsEquipment) then
        return false;
    end;

    local v40;

    if p39 then
        v40 = p39.Classes_;
    else
        v40 = p39;
    end;

    local v41 = u36 and u36.Character or LocalPlayer.Character;

    if v41 then
        v41 = v41:GetAttribute("Class");
    end;

    if not (v40 and (v41 and not table.find(v40, v41))) then
        return true;
    end;

    local v42 = require(ReplicatedStorage.Data.ClassData)[v41];

    if type(v42) ~= "table" or (not v42.SharesGear or v42.Parent == nil) then
        return false;
    end;

    if v42.SharesGear == "Armor" and (p39.Category == "Weapons" or p39.Category == "OffHand") then
        return false;
    end;

    if v42.SharesGear == "ExceptArmor" and p39.Category == "Chest" then
        return false;
    end;

    return table.find(v40, v42.Parent) ~= nil;
end;

local function setText(p43, p44) -- Line: 312
    if p43 and p43.Text ~= p44 then
        p43.Text = p44;
    end;
end;

local function clearChildren(p45, p46) -- Line: 318
    for _, child in p45:GetChildren() do
        if not (not child:IsA("GuiObject") or p46 and p46[child.Name] or (child.Name == "LineTemplate" or child.Name == "GainTemplate")) then
            child:Destroy();
        end;
    end;
end;

local u47 = {};
u47.__index = u47;

function u47.new() -- Line: 329
    -- upvalues: u47 (copy), Signal (copy), LocalPlayer (copy), Vendors (copy)
    local u48 = setmetatable({}, u47);
    u48.Name = "InventoryHandler";
    u48.Connects = {};
    u48.Classes = {};

    for _, child in script:GetChildren() do
        if child:IsA("ModuleScript") then
            u48.Classes[child.Name] = require(child);
            u48.Classes[child.Name].InventoryHandler = u48;
        end;
    end;

    u48.OnRespawn = Signal.new();
    u48.OnInitialize = Signal.new();
    u48.Items = {};
    u48.OwnItems = u48.Items;
    u48.MercItems = {};
    u48.View = "Self";
    u48.SetupItems = {};
    u48.Vendors = {};
    u48.Junk = {};
    u48.Pins = {};
    u48.Page = "Character";
    u48.ProfileTab = "STATS";
    u48.Filter = "ALL";
    u48.SortMode = "Tier";
    u48.CraftSort = "Ready";
    u48.CraftSlot = "All";
    u48.CraftSearch = "";
    u48.ShowOtherClasses = false;
    u48.CurrentInventoryBar = "";
    u48.HeadPool = {};
    u48.OnRespawn:Connect(function() -- Line: 366
        -- upvalues: u48 (copy)
        u48:SetupInventory();
    end);
    u48.Connects.OnInitialize = u48.OnInitialize:Connect(function() -- Line: 370
        -- upvalues: LocalPlayer (ref), u48 (copy), Vendors (ref)
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
        local MainUI = PlayerGui:FindFirstChild("MainUI");

        while not MainUI do
            PlayerGui.ChildAdded:Wait();
            MainUI = PlayerGui:FindFirstChild("MainUI");
        end;

        u48.MainUI = MainUI:WaitForChild("UI");
        u48.InventoryUI = u48.MainUI.InventoryUI;
        u48:BindUI();
        u48.PinWatchFrom = os.clock() + 6;
        u48:LoadPins();
        u48.Connects.Pins = LocalPlayer:GetAttributeChangedSignal("PinnedRecipes"):Connect(function() -- Line: 382
            -- upvalues: u48 (ref)
            u48:LoadPins();
            u48:ScheduleRefresh();
        end);
        u48.Connects.AddVendor = Vendors.ChildAdded:Connect(function(p49) -- Line: 387
            -- upvalues: u48 (ref)
            u48:SetupVendor(p49);
        end);
        u48.Connects.RemoveVendor = Vendors.ChildRemoved:Connect(function(p50) -- Line: 390
            -- upvalues: u48 (ref)
            u48:DestroyVendor(p50);
        end);
        u48.Inventory = LocalPlayer:WaitForChild("PlayerStorage").Inventory;
        u48.Connects.ItemAdded = u48.Inventory.ChildAdded:Connect(function(p51) -- Line: 396
            -- upvalues: u48 (ref)
            u48:SetupItem(p51);
        end);
        u48.Connects.ItemRemoved = u48.Inventory.ChildRemoved:Connect(function(p52) -- Line: 399
            -- upvalues: LocalPlayer (ref), u48 (ref)
            local Parent = p52.Parent;

            if Parent and (Parent == LocalPlayer.Character or Parent == u48.Inventory) then
                return;
            end;

            u48:DestroyItem(p52);
        end);
        u48.Connects.CharAdded = LocalPlayer.CharacterAdded:Connect(function() -- Line: 404
            -- upvalues: u48 (ref)
            u48:SetupInventory();
        end);
        u48:WatchMercs();

        for _, child in Vendors:GetChildren() do
            u48:SetupVendor(child);
        end;

        u48:SetupInventory(true);
    end);

    return u48;
end;

function u47.GetUIHandler(p53) -- Line: 418
    -- upvalues: LocalPlayer (copy)
    return require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;
end;

function u47.GetState(p54) -- Line: 423
    local UIHandler = p54:GetUIHandler();

    return UIHandler and UIHandler.PlayerClient and UIHandler.PlayerClient.State;
end;

function u47.IsGearLocked(p55) -- Line: 428
    local v56;

    if p55:GetState() == "Game" then
        v56 = workspace:GetAttribute("PracticeMode") ~= true;
    else
        v56 = false;
    end;

    return v56;
end;

function u47.TryEquip(p57, p58) -- Line: 432
    -- upvalues: u2 (copy), ItemsData (copy)
    if not (p58 and p58.Equip) then
        return false;
    end;

    if p57:IsGearLocked() then
        p57.Fx:Play("Denied");
        p57:ShowFloatingText("Gear is locked mid-fight", u2.RedText);

        return false;
    end;

    if p58.Category == "OffHand" and not p58.Equipped then
        local v59, v60, v61 = p57:MainHandTwoHanded();

        if v59 then
            if v60 then
                v60 = ItemsData[v60.ItemId];
            end;

            p57.Fx:Play("Denied");
            p57:ShowFloatingText(`{v60 and v60.ItemName or (v61 or "Your weapon")} needs both hands`, u2.RedText);

            return false;
        end;
    end;

    p57:HideCard();

    return p58:Equip();
end;

function u47.BindUI(u62) -- Line: 452
    -- upvalues: LocalPlayer (copy), TweenInfo_new_ret (copy), TweenService (copy), UserInputService (copy), u14 (copy)
    local InventoryUI = u62.InventoryUI;
    u62.Stage = InventoryUI.Stage;
    u62.Main = u62.Stage.Main;
    u62.CraftView = u62.Stage.Craft;
    u62.Card = u62.Stage.Card;
    u62.WornCard = u62.Stage:FindFirstChild("WornCard") or u62.Card:Clone();
    u62.WornCard.Name = "WornCard";
    u62.WornCard.Visible = false;
    u62.WornCard.Parent = u62.Stage;
    u62.Tip = u62.Stage.Tip;
    u62.Rail = u62.Stage.Rail;
    u62.BestiaryView = u62.Stage:FindFirstChild("Bestiary");
    u62.Bag = u62.Main.Bag.Content;
    u62.Side = u62.Main.Side.Content;
    u62.CharacterPage = u62.Side.Character;
    u62.LoadoutPanel = u62.Main.Loadout.Content;
    u62.Fx = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler.UIHandler.ButtonFX).new(InventoryUI.Sounds);

    if u62.BestiaryView then
        u62.Bestiary = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler.UIHandler.Bestiary).new({
            Stage = u62.BestiaryView,
            FX = u62.Fx,
            Sounds = u62.BestiaryView:FindFirstChild("Sounds"),

            Kills = function() -- Line: 478, Name: Kills
                -- upvalues: u62 (copy)
                local UIHandler = u62:GetUIHandler();

                return UIHandler and UIHandler:BestiaryKills() or {};
            end,

            Scale = function() -- Line: 482, Name: Scale
                -- upvalues: u62 (copy)
                return u62.StageScale or 1;
            end,

            Load = function() -- Line: 485, Name: Load
                -- upvalues: u62 (copy)
                local UIHandler = u62:GetUIHandler();

                if UIHandler then
                    UIHandler:LoadBestiary();
                end;
            end
        });
    end;

    for _, child in u62.Rail.Tabs:GetChildren() do
        local Attribute = child:GetAttribute("Page");
        u62.Fx:Attach(child, {
            Scale = 1.04,
            Press = 0.95,
            Frames = { child.Frame }
        });
        child.Activated:Connect(function() -- Line: 497
            -- upvalues: u62 (copy), Attribute (copy)
            u62:RequestPage(Attribute);
        end);
    end;

    u62.Fx:Attach(u62.Rail.Close, {
        Scale = 1.08,
        Frames = { u62.Rail.Close.Border }
    });
    u62.Rail.Close.Activated:Connect(function() -- Line: 502
        -- upvalues: u62 (copy)
        u62:Close();
    end);

    for _, child in u62.Bag.Filters:GetChildren() do
        if child:IsA("GuiButton") then
            u62.Fx:Attach(child, {
                Scale = 1.05,
                Frames = { child.Frame }
            });
            child.Activated:Connect(function() -- Line: 509
                -- upvalues: u62 (copy), child (copy)
                u62:SetFilter(child.Name);
            end);
        end;
    end;

    u62.Fx:Attach(u62.Bag.Sort, {
        Scale = 1.04,
        Frames = { u62.Bag.Sort.Border }
    });
    u62.Bag.Sort.Activated:Connect(function() -- Line: 515
        -- upvalues: u62 (copy)
        u62:CycleSort();
    end);
    u62.Fx:Attach(u62.Bag.SellJunk, {
        HoverSound = "GildHover",
        Scale = 1.04,
        Frames = { u62.Bag.SellJunk.Border }
    });
    u62.Fx:Gilded(u62.Bag.SellJunk);
    u62.Bag.SellJunk.Activated:Connect(function() -- Line: 520
        -- upvalues: u62 (copy)
        u62:SellJunk();
    end);
    local Tabs = u62.Main.Loadout:FindFirstChild("Tabs");

    if Tabs then
        for _, v in { Tabs.SelfTab, Tabs.MercTab } do
            u62.Fx:Attach(v, {
                Scale = 1.04,
                Press = 0.95,
                Frames = { v.Frame }
            });
            v.Activated:Connect(function() -- Line: 528
                -- upvalues: u62 (copy), v (copy)
                u62:SetView(v.Name == "MercTab" and "Merc" or "Self");
            end);
        end;
    end;

    u62.BagTitle = u62.Main.Bag.Plaque.Row.Title.Text;
    u62.GoldLabel = u62.Bag.Gold.Row.Label.Text;

    for _, child in u62.LoadoutPanel.Slots:GetChildren() do
        u62:BindEquipmentSlot(child);
    end;

    u62:BindEquipmentSlot(u62.LoadoutPanel.Titles);
    local HelmetToggle = u62.LoadoutPanel:FindFirstChild("HelmetToggle");

    if HelmetToggle then
        u62.Fx:Attach(HelmetToggle, {
            Scale = 1.08,
            Press = 0.92,
            Frames = { HelmetToggle }
        });
        HelmetToggle.Activated:Connect(function() -- Line: 544
            -- upvalues: u62 (copy)
            u62:ToggleHelmet();
        end);
        LocalPlayer:GetAttributeChangedSignal("SettingHelmet"):Connect(function() -- Line: 547
            -- upvalues: u62 (copy)
            u62:RefreshHelmetToggle();
        end);
        u62:RefreshHelmetToggle();
    end;

    for _, child in u62.CharacterPage.SubTabs:GetChildren() do
        if child:IsA("GuiButton") then
            u62.Fx:Attach(child, {
                Scale = 1.04,
                Frames = { child.Frame }
            });
            child.Activated:Connect(function() -- Line: 556
                -- upvalues: u62 (copy), child (copy)
                u62:SetProfileTab(child.Name);
            end);
        end;
    end;

    for _, child in u62.CharacterPage.Stats.Attributes:GetChildren() do
        if child:IsA("GuiButton") then
            u62:BindAttribute(child);
        end;
    end;

    local GoldRow = u62.Side.Stash.GoldRow;

    for _, v in { "Deposit", "Withdraw" } do
        local v63 = GoldRow[v];
        u62.Fx:Attach(v63, {
            Scale = 1.04,
            Frames = { v63.Border }
        });
        v63.Activated:Connect(function() -- Line: 572
            -- upvalues: u62 (copy), v (copy)
            u62:MoveStashGold(v == "Deposit");
        end);
    end;

    local SendMats = u62.Side.Stash:FindFirstChild("SendMats");

    if SendMats then
        u62.Fx:Attach(SendMats, {
            Scale = 1.03,
            Frames = { SendMats.Border }
        });
        SendMats.Activated:Connect(function() -- Line: 579
            -- upvalues: u62 (copy)
            u62:SendMaterials();
        end);
    end;

    local LockMode = u62.Bag:FindFirstChild("LockMode");

    if LockMode then
        u62.Fx:Attach(LockMode, {
            Scale = 1.05,
            Frames = { LockMode.Frame }
        });
        LockMode.Activated:Connect(function() -- Line: 586
            -- upvalues: u62 (copy)
            u62:SetLockMode(not u62.LockMode);
        end);
    end;

    local Reforge = u62.Side.Reforge;
    local ReforgeButton = Reforge.ReforgeButton;
    u62.Fx:Attach(ReforgeButton, {
        HoverSound = "GildHover",
        Scale = 1.04,
        Frames = { ReforgeButton.Border }
    });
    u62.SetReforgeHot = u62.Fx:Gilded(ReforgeButton);
    ReforgeButton.Activated:Connect(function() -- Line: 595
        -- upvalues: u62 (copy)
        u62:ReforgeSelected();
    end);
    Reforge.Cell.MouseEnter:Connect(function() -- Line: 598
        -- upvalues: u62 (copy), Reforge (copy), TweenInfo_new_ret (ref), TweenService (ref)
        if u62.ReforgeItem and not u62.ReforgeBusy then
            u62.Fx:Play("Hover");
            TweenService:Create(Reforge.Cell.FXScale, TweenInfo_new_ret, {
                Scale = 1.04
            }):Play();
            u62:ShowCard(u62.ReforgeItem, Reforge.Cell, {
                Context = "Stone"
            });
        end;
    end);
    Reforge.Cell.MouseLeave:Connect(function() -- Line: 605
        -- upvalues: u62 (copy), Reforge (copy), TweenInfo_new_ret (ref), TweenService (ref)
        if not u62.ReforgeBusy then
            TweenService:Create(Reforge.Cell.FXScale, TweenInfo_new_ret, {
                Scale = 1
            }):Play();
        end;

        if u62.CardAnchor == Reforge.Cell then
            u62:HideCard();
        end;
    end);
    local Awaken = u62.Side.Awaken;
    local AwakenButton = Awaken.AwakenButton;
    u62.Fx:Attach(AwakenButton, {
        HoverSound = "GildHover",
        Scale = 1.04,
        Frames = { AwakenButton.Border }
    });
    AwakenButton.Activated:Connect(function() -- Line: 616
        -- upvalues: u62 (copy)
        u62:ShowAltar();
    end);
    Awaken.Cell.MouseEnter:Connect(function() -- Line: 619
        -- upvalues: u62 (copy), Awaken (copy), TweenInfo_new_ret (ref), TweenService (ref)
        if u62.AwakenItem and not u62.AwakenBusy then
            u62.Fx:Play("Hover");
            TweenService:Create(Awaken.Cell.FXScale, TweenInfo_new_ret, {
                Scale = 1.04
            }):Play();
            u62:ShowCard(u62.AwakenItem, Awaken.Cell, {
                Context = "Stone"
            });
        end;
    end);
    Awaken.Cell.MouseLeave:Connect(function() -- Line: 626
        -- upvalues: u62 (copy), Awaken (copy), TweenInfo_new_ret (ref), TweenService (ref)
        if not u62.AwakenBusy then
            TweenService:Create(Awaken.Cell.FXScale, TweenInfo_new_ret, {
                Scale = 1
            }):Play();
        end;

        if u62.CardAnchor == Awaken.Cell then
            u62:HideCard();
        end;
    end);
    local v64, v65 = u62:AltarFrames();

    if v64 then
        local AwakenButton2 = v64.Content.AwakenButton;
        u62.Fx:Attach(AwakenButton2, {
            HoverSound = "GildHover",
            Scale = 1.04,
            Frames = { AwakenButton2.Border }
        });
        AwakenButton2.Activated:Connect(function() -- Line: 638
            -- upvalues: u62 (copy)
            u62:ConfirmAwaken();
        end);
        local Close = v64.Content.Close;
        u62.Fx:Attach(Close, {
            Scale = 1.04,
            Frames = { Close.Border }
        });
        Close.Activated:Connect(function() -- Line: 643
            -- upvalues: u62 (copy)
            if not u62.AwakenBusy then
                u62:HideAltar();
            end;
        end);
        v65.Activated:Connect(function() -- Line: 648
            -- upvalues: u62 (copy)
            if not u62.AwakenBusy then
                u62:HideAltar();
            end;
        end);
    end;

    u62.BagHint = u62.Bag.Hint.Text;
    local CraftView = u62.CraftView;

    for _, child in CraftView.Slots.Content.List:GetChildren() do
        if child:IsA("GuiButton") then
            u62.Fx:Attach(child, {
                Scale = 1.02
            });
            child.Activated:Connect(function() -- Line: 660
                -- upvalues: u62 (copy), child (copy)
                u62.CraftSlot = child:GetAttribute("Category");
                u62:RefreshCrafting();
            end);
        end;
    end;

    local OtherClasses = CraftView.Slots.Content.OtherClasses;
    u62.Fx:Attach(OtherClasses, {
        Scale = 1.04
    });
    OtherClasses.Activated:Connect(function() -- Line: 668
        -- upvalues: u62 (copy)
        u62.ShowOtherClasses = not u62.ShowOtherClasses;
        u62:RefreshCrafting();
    end);

    for _, child in CraftView.Recipes.Content.Sorts:GetChildren() do
        if child:IsA("GuiButton") then
            u62.Fx:Attach(child, {
                Scale = 1.05,
                Frames = { child.Frame }
            });
            child.Activated:Connect(function() -- Line: 675
                -- upvalues: u62 (copy), child (copy)
                u62.CraftSort = child.Name;
                u62:RefreshCrafting();
            end);
        end;
    end;

    local Box = CraftView.Recipes.Content.Search.Box;
    Box:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 682
        -- upvalues: u62 (copy), Box (copy)
        u62.CraftSearch = string.lower(Box.Text):gsub("^%s+", ""):gsub("%s+$", "");
        u62:RefreshCrafting();
    end);
    local CraftButton = CraftView.Recipe.Content.Foot.CraftButton;
    u62.Fx:Attach(CraftButton, {
        HoverSound = "GildHover",
        Scale = 1.04,
        Frames = { CraftButton.Border }
    });
    u62.SetCraftHot = u62.Fx:Gilded(CraftButton);
    CraftButton.Activated:Connect(function() -- Line: 689
        -- upvalues: u62 (copy)
        u62:CraftSelected();
    end);
    local PinButton = CraftView.Recipe.Content.Foot:FindFirstChild("PinButton");

    if PinButton then
        u62.Fx:Attach(PinButton, {
            Scale = 1.04,
            Frames = { PinButton.Border }
        });
        PinButton.Activated:Connect(function() -- Line: 695
            -- upvalues: u62 (copy)
            u62:TogglePin(u62.SelectedRecipe);
        end);
    end;

    u62.Connects.Keys = UserInputService.InputBegan:Connect(function(p66, p67) -- Line: 700
        -- upvalues: UserInputService (ref), u14 (ref), u62 (copy), InventoryUI (copy)
        if p67 or UserInputService:GetFocusedTextBox() then
            return;
        end;

        local v68 = u14[p66.KeyCode];

        if not v68 then
            if p66.KeyCode == Enum.KeyCode.Escape and InventoryUI.Visible then
                u62:Close();

                return;
            end;

            if p66.KeyCode == Enum.KeyCode.L and (InventoryUI.Visible and (u62.HoveredItem and u62:ItemContext(u62.HoveredItem) == "Bag")) then
                u62:ToggleKeep(u62.HoveredItem);
            end;

            return;
        end;

        if v68 ~= "Character" and not u62:IsPageOpen(v68) then
            return;
        end;

        if InventoryUI.Visible and u62.Page == v68 then
            u62:Close();

            return;
        end;

        u62:Open(v68);
    end);
    u62.Connects.Resize = u62.MainUI.Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 717
        -- upvalues: u62 (copy)
        u62:ScaleStage();
    end);
    u62.Connects.Hidden = InventoryUI:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 720
        -- upvalues: InventoryUI (copy), u62 (copy)
        if not InventoryUI.Visible then
            if u62.LockMode then
                u62:SetLockMode(false);
            end;

            u62:CloseItemActions();
            u62:HideCard();
            u62:HideTip();
            u62:SetBlur(false);

            if (u62.StageZoom or 1) ~= 1 then
                u62:SetStageZoom(1);
            end;
        end;
    end);
    u62:ScaleStage();
    u62:BindTouchZoom();
    u62:SetPage("Character", true);
end;

function u47.ScaleStage(p69) -- Line: 739
    -- upvalues: ScreenScale (copy)
    local v70 = p69.MainUI and p69.MainUI.Parent.AbsoluteSize;

    if not v70 or v70.X <= 0 then
        return;
    end;

    local Fit = ScreenScale.Fit;
    local Stage = p69.Stage;
    local math_min_ret = math.min(v70.X / 1920, v70.Y / 1080);
    local v71 = Fit(Stage, (math.clamp(math_min_ret, 0.45, 1.25)));
    p69.StageFit = v71;

    if (p69.StageZoom or 1) ~= 1 then
        p69:SetStageZoom(p69.StageZoom);

        return;
    end;

    p69.Stage.Scale.Scale = v71;
    p69.StageScale = v71;
end;

function u47.SetStageZoom(p72, p73) -- Line: 752
    local v74 = p72.StageFit or (p72.StageScale or 1);
    local math_max_ret = math.max(1, 0.8 / v74);
    local math_clamp_ret = math.clamp(p73, 1, math_max_ret);
    p72.StageZoom = math_clamp_ret;
    p72.StageScale = v74 * math_clamp_ret;
    p72.Stage.Scale.Scale = p72.StageScale;

    if math_clamp_ret == 1 then
        p72.StagePan = Vector2.zero;
    end;

    p72:PanStage(Vector2.zero);
end;

function u47.PanStage(p75, p76) -- Line: 764
    local AbsoluteSize = p75.Stage.Parent.AbsoluteSize;
    local v77 = p75.StageScale or 1;
    local math_max_ret = math.max(0, (1920 * v77 - AbsoluteSize.X) / 2);
    local math_max_ret2 = math.max(0, (1080 * v77 - AbsoluteSize.Y) / 2);
    local v78 = (p75.StagePan or Vector2.zero) + p76;
    local Vector2_new_ret = Vector2.new(math.clamp(v78.X, -math_max_ret, math_max_ret), (math.clamp(v78.Y, -math_max_ret2, math_max_ret2)));
    p75.StagePan = Vector2_new_ret;
    p75.Stage.Position = UDim2.new(0.5, math.round(Vector2_new_ret.X), 0.5, (math.round(Vector2_new_ret.Y)));
end;

function u47.BindTouchZoom(u79) -- Line: 775
    -- upvalues: UserInputService (copy), ScreenScale (copy)
    local u80 = 1;
    local u81 = nil;
    u79.Connects.TouchZoom = UserInputService.TouchPinch:Connect(function(p82, p83, p84, p85) -- Line: 778
        -- upvalues: u79 (copy), ScreenScale (ref), u80 (ref)
        if not (u79.InventoryUI.Visible and ScreenScale.IsTouch()) then
            return;
        end;

        if p85 == Enum.UserInputState.Begin then
            u80 = u79.StageZoom or 1;
            u79:CloseItemActions();
            u79:HideCard();
        end;

        u79:SetStageZoom(u80 * p83);
    end);
    u79.Connects.TouchPan = UserInputService.TouchPan:Connect(function(p86, p87, p88, p89) -- Line: 787
        -- upvalues: u79 (copy), u81 (ref)
        if not u79.InventoryUI.Visible or #p86 < 2 then
            u81 = nil;

            return;
        end;

        if p89 == Enum.UserInputState.Begin or not u81 then
            u81 = p87;

            return;
        end;

        u79:PanStage(p87 - u81);
        u81 = p87;

        if p89 == Enum.UserInputState.End then
            u81 = nil;
        end;
    end);
end;

function u47.SetBlur(p90, p91) -- Line: 804
    -- upvalues: Lighting (copy), ScreenScale (copy), TweenInfo_new_ret (copy), TweenService (copy)
    local InventoryBlur = Lighting:FindFirstChild("InventoryBlur");

    if p91 and ScreenScale.IsTouch() then
        p91 = false;
    end;

    if p91 and not InventoryBlur then
        InventoryBlur = Instance.new("BlurEffect");
        InventoryBlur.Name = "InventoryBlur";
        InventoryBlur.Size = 0;
        InventoryBlur.Parent = Lighting;
    end;

    if InventoryBlur then
        local v92 = TweenService:Create(InventoryBlur, TweenInfo_new_ret, {
            Size = p91 and 10 or 0
        });
        v92:Play();

        if not p91 then
            v92.Completed:Connect(function() -- Line: 818
                -- upvalues: InventoryBlur (ref)
                if InventoryBlur.Size == 0 then
                    InventoryBlur:Destroy();
                end;
            end);
        end;
    end;
end;

function u47.SetupInventory(p93, p94) -- Line: 827
    p93:CleanUpInventory();

    if p94 then
        for _, child in ipairs(p93.Inventory:GetChildren()) do
            p93:SetupItem(child);
        end;
    end;

    p93:OrganizeInventoryItems("Inventory");
    p93:RefreshBag();
end;

function u47.GetVendorUI(p95, p96, p97) -- Line: 838
    if p96 == "Crafting" then
        return p95.CraftView.Recipes.Content.List;
    end;

    if p97 then
        p97 = p97:GetAttribute("ClassName") == "Merchant";
    end;

    local v98 = p97 and p95.Side.Trader.GridHolder;

    if not v98 then
        if p96 == "Stash" then
            v98 = p95.Side.Stash.GridHolder;
        else
            v98 = false;
        end;
    end;

    local v99 = v98 or p95.Side.Trader.GridHolder;
    local v100 = v99.GridTemplate:Clone();
    v100.Name = p96;
    v100.Visible = false;
    v100.Parent = v99;

    return v100;
end;

function u47.SetupVendor(u101, u102) -- Line: 854
    -- upvalues: LocalPlayer (copy)
    if not u102 or u101.Vendors[u102.Name] then
        return;
    end;

    local Inventory = u102:WaitForChild("Inventory", 10);

    if not (Inventory and u102.Parent) then
        return;
    end;

    local u103 = {
        Name = u102.Name,
        Instance = u102,
        Inventory = Inventory,
        Items = {},
        Connects = {},
        UI = u101:GetVendorUI(u102.Name, u102),
        Locked = u102:GetAttribute("ItemLocked"),
        ItemClassesAllowed = u102:GetAttribute("ItemClassesAllowed"),
        IsMerchant = u102:GetAttribute("ClassName") == "Merchant"
    };
    u101.Vendors[u102.Name] = u103;
    u103.Connects.ItemAdded = Inventory.ChildAdded:Connect(function(p104) -- Line: 871
        -- upvalues: u101 (copy), u103 (copy)
        u101:SetupVendorItem(u103.Name, p104);
    end);
    u103.Connects.ItemRemoved = Inventory.ChildRemoved:Connect(function(p105) -- Line: 874
        -- upvalues: u101 (copy), u103 (copy)
        u101:DestroyVendorItem(u103.Name, p105);
    end);
    u103.Connects.VendorLock = u102:GetAttributeChangedSignal("ItemLocked"):Connect(function() -- Line: 877
        -- upvalues: u103 (copy), u102 (copy), u101 (copy)
        u103.Locked = u102:GetAttribute("ItemLocked");

        if u103.Locked and (u101.InventoryUI.Visible and u101:PageVendorName(u101.Page) == u103.Name) then
            u101:SetPage("Character");
        end;

        u101:RefreshRail();
    end);
    u103.Connects.VendorGold = u102:GetAttributeChangedSignal("Gold"):Connect(function() -- Line: 884
        -- upvalues: u101 (copy)
        u101:RefreshTrader();
    end);
    u103.Connects.VendorBuyback = u102.AttributeChanged:Connect(function(p106) -- Line: 887
        -- upvalues: LocalPlayer (ref), u101 (copy)
        if p106 == "Buyback_" .. LocalPlayer.UserId or p106 == "Buyback_-1" then
            u101:RefreshTrader();
        end;
    end);

    for _, child in Inventory:GetChildren() do
        u101:SetupVendorItem(u103.Name, child);
    end;

    u101:RefreshRail();
    u101:RefreshPage();
end;

function u47.DestroyVendor(p107, p108) -- Line: 900
    local v109 = p107.Vendors[p108.Name];

    if not v109 then
        return;
    end;

    if p107:PageVendorName(p107.Page) == v109.Name then
        p107:SetPage("Character");
    end;

    for i in v109.Items do
        p107:DestroyVendorItem(v109.Name, i);
    end;

    for i, v in v109.Connects do
        v:Disconnect();
        v109.Connects[i] = nil;
    end;

    if v109.UI and v109.Name ~= "Crafting" then
        v109.UI:Destroy();
    end;

    p107.Vendors[p108.Name] = nil;

    if p107.SelectedRecipe and not p107.SelectedRecipe.Instance then
        p107.SelectedRecipe = nil;
    end;

    p107:RefreshRail();
    p107:RefreshPage();
end;

function u47.CreateItemObject(p110, p111) -- Line: 924
    local Class = p111:FindFirstChild("Class");

    if Class then
        Class = require(Class);
    end;

    local Attribute = p111:GetAttribute("Class");

    if Class then
        return Class.new(p111);
    end;

    if Attribute and p110.Classes[Attribute] then
        return p110.Classes[Attribute].new(p111);
    end;

    return p110.Classes.Item.new(p111);
end;

function u47.SetupVendorItem(p112, p113, p114) -- Line: 936
    local v115 = p112.Vendors[p113];

    if not (p114 and (v115 and not (v115.Items[p114] or p112.SetupItems[p114]))) then
        return;
    end;

    p112.SetupItems[p114] = true;
    local v116 = p112:CreateItemObject(p114);
    p112.SetupItems[p114] = nil;

    if p112.Vendors[p113] ~= v115 or not (p114.Parent and p114:IsDescendantOf(v115.Instance)) then
        v116:Destroy();

        return;
    end;

    v116.VendorName = p113;
    v115.Items[p114] = v116;
    local v117 = v116.ClassName or "";
    local v118;

    if p113 == "Crafting" then
        v118 = v116.CraftItemId ~= nil;
    else
        v118 = not v115.ItemClassesAllowed;

        if not v118 then
            if v117 == "" then
                v118 = false;
            else
                v118 = string.find(v115.ItemClassesAllowed, v117, 1, true) ~= nil;
            end;
        end;
    end;

    if v116.ItemFrame then
        v116.ItemFrame.Parent = v118 and v115.UI or nil;
        v116:UpdateUI();
    end;

    p112:ScheduleRefresh();
end;

function u47.DestroyVendorItem(p119, p120, p121) -- Line: 962
    local v122 = p119.Vendors[p120];
    local v123;

    if v122 then
        v123 = v122.Items[p121];
    else
        v123 = v122;
    end;

    if not v123 then
        return;
    end;

    if p119.SelectedRecipe == v123 then
        p119.SelectedRecipe = nil;
    end;

    if p119.HoveredItem == v123 then
        p119:UnhoverItem(v123);
    end;

    v123:Destroy();
    v122.Items[p121] = nil;
    p119:ScheduleRefresh();
end;

function u47.Bucket(p124, p125) -- Line: 977
    return p125 == "Merc" and p124.MercItems or p124.OwnItems;
end;

function u47.SetupItem(p126, p127, p128) -- Line: 981
    -- upvalues: LocalPlayer (copy)
    local v129 = p126:Bucket(p128);

    if not p127 or (v129[p127] or p126.SetupItems[p127]) then
        return;
    end;

    p126.SetupItems[p127] = true;
    local v130 = p126:CreateItemObject(p127);
    v129[p127] = v130;
    p126.SetupItems[p127] = nil;
    v130.ForMerc = p128 == "Merc" and true or nil;

    if v130.ItemFrame and v130.ClassName ~= "Gold" then
        local v131;

        if v129 == p126.Items then
            v131 = p126.Bag.Inventory or nil;
        else
            v131 = nil;
        end;

        v130.ItemFrame.Parent = v131;
    end;

    local v132;

    if p128 == "Merc" then
        v132 = p126.MercSource;
    else
        v132 = false;
    end;

    if p127.Parent ~= (v132 and v132.Character or not v132 and LocalPlayer.Character) and p127.Parent ~= (v132 and v132.Inventory or not v132 and p126.Inventory) then
        p126:DestroyItem(p127, p128);

        return;
    end;

    v130:UpdateUI();
    p126:ScheduleRefresh();
end;

function u47.DestroyItem(p133, p134, p135) -- Line: 1003
    local v136 = p133:Bucket(p135);
    local v137;

    if p134 then
        v137 = v136[p134];
    else
        v137 = p134;
    end;

    if not v137 then
        return;
    end;

    if p133.ActionsItem == v137 then
        p133:CloseItemActions();
    end;

    if p133.HoveredItem == v137 then
        p133:UnhoverItem(v137);
    end;

    v137:Destroy();
    v136[p134] = nil;
    p133:ScheduleRefresh();
end;

function u47.ForMerc(p138) -- Line: 1018
    -- upvalues: u36 (ref)
    return u36 ~= nil and true or nil;
end;

function u47.ViewCharacter(p139) -- Line: 1022
    -- upvalues: u36 (ref)
    return u36 and u36.Character or nil;
end;

function u47.WatchViewed(u140) -- Line: 1026
    -- upvalues: u36 (ref)
    u140:ClearConnect("ViewedVitals");
    local v141 = u36 and u36.Character;
    local UIHandler = u140:GetUIHandler();

    if v141 then
        u140.Connects.ViewedVitals = v141.AttributeChanged:Connect(function(p142) -- Line: 1031
            -- upvalues: u140 (copy)
            local v143 = (p142 == "Health" or (p142 == "MaxHealth" or (p142 == "Mana" or (p142 == "MaxMana" or (p142 == "XP" or p142 == "Level"))))) and u140:GetUIHandler();

            if v143 then
                v143:RefreshVitals();
            end;
        end);
    end;

    if UIHandler then
        UIHandler:RefreshVitals();
    end;
end;

function u47.ViewName(p144) -- Line: 1045
    -- upvalues: u36 (ref), LocalPlayer (copy)
    return u36 and u36.Title or LocalPlayer.DisplayName;
end;

function u47.WatchMercs(u145) -- Line: 1049
    -- upvalues: ReplicatedStorage (copy)
    local Mercs = ReplicatedStorage:FindFirstChild("Mercs");

    if not Mercs then
        u145.Connects.MercsFolder = ReplicatedStorage.ChildAdded:Connect(function(p146) -- Line: 1052
            -- upvalues: u145 (copy)
            if p146.Name == "Mercs" then
                u145:ClearConnect("MercsFolder");
                u145:WatchMercs();
            end;
        end);

        return;
    end;

    u145.Connects.MercAdded = Mercs.ChildAdded:Connect(function(p147) -- Line: 1060
        -- upvalues: u145 (copy)
        u145:AttachMerc(p147);
    end);
    u145.Connects.MercRemoved = Mercs.ChildRemoved:Connect(function(p148) -- Line: 1063
        -- upvalues: u145 (copy)
        if u145.MercSource and u145.MercSource.Folder == p148 then
            u145:DetachMerc();
        end;
    end);

    for _, child in Mercs:GetChildren() do
        u145:AttachMerc(child);
    end;
end;

function u47.AttachMerc(u149, u150) -- Line: 1073
    -- upvalues: LocalPlayer (copy), u36 (ref)
    if u149.MercSource or (u149.MercPending == u150 or u150:GetAttribute("Owner") ~= LocalPlayer.Name) then
        return;
    end;

    u149.MercPending = u150;
    task.spawn(function() -- Line: 1076
        -- upvalues: u150 (copy), u149 (copy), u36 (ref)
        local PlayerStorage = u150:WaitForChild("PlayerStorage", 20);

        if PlayerStorage then
            PlayerStorage = PlayerStorage:WaitForChild("Inventory", 20);
        end;

        local Character = u150:WaitForChild("Character", 20);

        if u149.MercPending == u150 then
            u149.MercPending = nil;
        end;

        if not (PlayerStorage and (u150.Parent and not u149.MercSource)) then
            return;
        end;

        local u151 = {
            Folder = u150,
            Inventory = PlayerStorage
        };
        local v152;

        if Character then
            v152 = Character.Value or nil;
        else
            v152 = nil;
        end;

        u151.Character = v152;
        u151.Title = u150:GetAttribute("Title") or u150.Name;
        u151.Connects = {};
        u149.MercSource = u151;

        if Character then
            u151.Connects.Link = Character.Changed:Connect(function() -- Line: 1093
                -- upvalues: u151 (copy), Character (copy), u36 (ref), u149 (ref)
                u151.Character = Character.Value;

                if u36 == u151 then
                    u149:WatchViewed();
                    u149:ScheduleRefresh();
                end;
            end);
        end;

        u151.Connects.Title = u150:GetAttributeChangedSignal("Title"):Connect(function() -- Line: 1101
            -- upvalues: u151 (copy), u150 (ref), u149 (ref)
            u151.Title = u150:GetAttribute("Title") or u150.Name;
            u149:RefreshViewTabs();
        end);
        u151.Connects.Added = PlayerStorage.ChildAdded:Connect(function(p153) -- Line: 1105
            -- upvalues: u149 (ref)
            u149:SetupItem(p153, "Merc");
        end);
        u151.Connects.Removed = PlayerStorage.ChildRemoved:Connect(function(p154) -- Line: 1108
            -- upvalues: u151 (copy), PlayerStorage (copy), u149 (ref)
            local Parent = p154.Parent;

            if Parent and (Parent == u151.Character or Parent == PlayerStorage) then
                return;
            end;

            u149:DestroyItem(p154, "Merc");
        end);

        for _, child in PlayerStorage:GetChildren() do
            u149:SetupItem(child, "Merc");
        end;

        u149:RefreshViewTabs();
    end);
end;

function u47.DetachMerc(p155) -- Line: 1120
    local MercSource = p155.MercSource;

    if not MercSource then
        return;
    end;

    if p155.View == "Merc" then
        p155:SetView("Self");
    end;

    for i, v in MercSource.Connects do
        v:Disconnect();
        MercSource.Connects[i] = nil;
    end;

    for i, v in p155.MercItems do
        v.Instance = nil;
        v:Destroy();
        p155.MercItems[i] = nil;
    end;

    p155.MercSource = nil;
    p155:RefreshViewTabs();
end;

function u47.SetView(p156, p157) -- Line: 1139
    -- upvalues: u36 (ref)
    local v158 = p157 == "Merc" and not p156.MercSource and "Self" or p157;

    if p156.View == v158 then
        return;
    end;

    p156.View = v158;
    p156:CloseItemActions();
    p156:HideCard();
    p156:HideTip();

    if p156.LockMode then
        p156:SetLockMode(false);
    end;

    if p156.HoveredItem then
        p156:UnhoverItem(p156.HoveredItem);
    end;

    local v159 = v158 == "Merc" and p156.MercItems or p156.OwnItems;

    for _, v in pairs(p156.Items) do
        if v.ItemFrame then
            v.ItemFrame.Parent = nil;
        end;
    end;

    for _, v in pairs(v159) do
        if v.ItemFrame and v.ClassName ~= "Gold" then
            v.ItemFrame.Parent = p156.Bag.Inventory;
        end;
    end;

    p156.Items = v159;
    local v160;

    if v158 == "Merc" then
        v160 = p156.MercSource or nil;
    else
        v160 = nil;
    end;

    u36 = v160;

    if u36 then
        p156.ProfileTab = "STATS";
        p156.SlotFilter = nil;
    end;

    for _, v in p156.Vendors do
        for _, v2 in v.Items do
            if v2.UpdateUI then
                v2:UpdateUI();
            end;
        end;
    end;

    if p156.Fx then
        p156.Fx:Play("Click");
    end;

    p156:RefreshViewTabs();
    p156:SetPage(p156.Page, true);
    p156:RefreshEquipmentSlots();
    p156:WatchViewed();
    p156:ScheduleRefresh();
end;

function u47.RefreshViewTabs(p161) -- Line: 1188
    -- upvalues: u36 (ref), u2 (copy), Color3_new_ret (copy)
    local v162 = p161.Main and p161.Main.Loadout;
    local v163;

    if v162 then
        v163 = v162:FindFirstChild("Tabs");
    else
        v163 = v162;
    end;

    if not v163 then
        return;
    end;

    local MercSource = p161.MercSource;
    v163.Visible = MercSource ~= nil;
    v162.Plaque.Visible = MercSource == nil;
    local v164 = p161.LoadoutPanel and p161.LoadoutPanel:FindFirstChild("HelmetToggle");

    if v164 then
        v164.Visible = u36 == nil;
    end;

    if p161.CharacterPage then
        p161.CharacterPage.SubTabs.Visible = u36 == nil;
    end;

    if not MercSource then
        return;
    end;

    v163.SelfTab.Row.Label.Text = v162.Plaque.Row.Title.Text;
    v163.MercTab.Row.Label.Text = MercSource.Title;

    for _, v in { v163.SelfTab, v163.MercTab } do
        local v165 = v.Name == "MercTab" == (p161.View == "Merc");
        v.Frame.ImageColor3 = v165 and u2.TabIdle:Lerp(Color3_new_ret, 0.45) or u2.TabIdle;
        v.Frame.ImageTransparency = v165 and 0 or 0.25;
        v.Frame:SetAttribute("Base", v.Frame.ImageColor3);
        v.Fill.BackgroundColor3 = v165 and Color3.fromRGB(36, 29, 22) or Color3.fromRGB(20, 18, 22);
        v.Row.Label.TextColor3 = v165 and u2.Ivory or u2.Muted;
        v.Under.Visible = v165;
    end;
end;

function u47.MercPrimaryAction(u166, u167, p168) -- Line: 1216
    -- upvalues: ItemsData (copy), usableBy (copy), VendorsData (copy)
    local v169 = ItemsData[u167.ItemId];

    if p168 == "Trader" then
        if v169 and (v169.IsEquipment and usableBy(v169)) then
            return "BUY", function() -- Line: 1220
                -- upvalues: u167 (copy)
                local v170 = u167.Buy and u167:Buy();

                return v170;
            end;
        end;

        return nil;
    end;

    if p168 ~= "Bag" and p168 ~= "Slot" then
        return nil;
    end;

    local ActiveMerchant = u166:GetActiveMerchant();

    if u166.Page == "Trader" and (ActiveMerchant and not (u167.Equipped or (u167.Kept or not VendorsData.GetSellPrice(ActiveMerchant, u167.ItemId)))) then
        return "SELL", function() -- Line: 1227
            -- upvalues: u166 (copy), u167 (copy)
            return u166:SellItem(u167, 1);
        end;
    end;

    if v169 and (v169.IsEquipment and (usableBy(v169) and not u166:IsGearLocked())) then
        return u167.Equipped and "UNEQUIP" or "EQUIP", function() -- Line: 1230
            -- upvalues: u166 (copy), u167 (copy)
            return u166:TryEquip(u167);
        end;
    end;

    return nil;
end;

function u47.MercItemActions(u171, u172, p173) -- Line: 1235
    -- upvalues: VendorsData (copy)
    local v174 = {};

    if p173.IsEquipment then
        table.insert(v174, {
            Disabled = true,
            Text = u172.Equipped and "Merc gear is set in the barracks" or "Mercs can\'t wear run gear"
        });
    end;

    local u175 = u172.Quantity or 1;
    local ActiveMerchant = u171:GetActiveMerchant();

    if ActiveMerchant then
        ActiveMerchant = VendorsData.GetSellPrice(ActiveMerchant, u172.ItemId);
    end;

    if ActiveMerchant and (not u172.Equipped and u172.Kept) then
        table.insert(v174, {
            Text = "Locked · can\'t sell",
            Disabled = true
        });
    elseif ActiveMerchant and not u172.Equipped then
        local v176 = {
            Text = `Sell for <font color="#facc15">{ActiveMerchant}G</font>`,

            Run = function() -- Line: 1246, Name: Run
                -- upvalues: u171 (copy), u172 (copy)
                u171:SellItem(u172, 1);
            end
        };
        table.insert(v174, v176);

        if u175 > 1 then
            local v177 = {
                Text = `Sell all x{u175} for <font color="#facc15">{ActiveMerchant * u175}G</font>`,

                Run = function() -- Line: 1248, Name: Run
                    -- upvalues: u171 (copy), u172 (copy), u175 (copy)
                    u171:SellItem(u172, u175);
                end
            };
            table.insert(v174, v177);
        end;
    end;

    if u171:ItemContext(u172) == "Bag" then
        table.insert(v174, {
            Muted = true,
            Text = u172.Kept and "Unlock" or "Lock",

            Run = function() -- Line: 1252, Name: Run
                -- upvalues: u171 (copy), u172 (copy)
                u171:ToggleKeep(u172);
            end
        });
    end;

    return v174;
end;

function u47.OnItemChanged(p178, p179, p180) -- Line: 1257
    if p180 == "Equipped" or (p180 == "Quantity" or (p180 == "CraftLock" or (p180 == "Prefix" or (p180 == "Awakened" or (p180 == "Tempered" or (p180 == "DreadAffix" or (p180 == "Rootgraft" or (p180 == "Hungering" or (p180 == "Offered" or p180 == "Kept"))))))))) then
        p178:ScheduleRefresh();

        return;
    end;

    if p180 == "STATS_Stats" and (p179 == p178.ReforgeItem and (not p178.ReforgeBusy and p178.Page == "Reforge")) then
        p178:RefreshReforge();

        return;
    end;

    if p180 == "STATS_Stats" and (p179 == p178.AwakenItem and (not p178.AwakenBusy and p178.Page == "Awaken")) then
        p178:RefreshAwaken();
    end;
end;

function u47.ScheduleRefresh(u181) -- Line: 1267
    if u181.RefreshQueued then
        return;
    end;

    u181.RefreshQueued = true;
    task.defer(function() -- Line: 1270
        -- upvalues: u181 (copy)
        u181.RefreshQueued = false;

        if not u181.InventoryUI then
            return;
        end;

        u181:OrganizeInventoryItems("Inventory");
        u181:RefreshPins();
        u181:RefreshBag();
        u181:RefreshEquipmentSlots();
        u181:RefreshRail();

        if u181.InventoryUI.Visible then
            u181:RefreshPage();
        end;
    end);
end;

function u47.IsPageOpen(p182, p183) -- Line: 1284
    -- upvalues: u36 (ref)
    if p183 == "Character" then
        return true;
    end;

    if u36 and p183 ~= "Trader" then
        return false;
    end;

    if p183 == "Bestiary" then
        return p182.Bestiary ~= nil;
    end;

    if p183 == "Reforge" then
        return p182.ReforgeOpen == true;
    end;

    if p183 == "Awaken" then
        return p182.AwakenOpen == true;
    end;

    local v184 = p182:PageVendorName(p183);

    if v184 then
        v184 = p182.Vendors[v184];
    end;

    local v185;

    if v184 == nil then
        v185 = false;
    else
        v185 = not v184.Locked;
    end;

    return v185;
end;

function u47.PageVendorName(p186, p187) -- Line: 1295
    if p187 == "Craft" then
        return "Crafting";
    end;

    if p187 == "Stash" then
        return "Stash";
    end;

    if p187 == "Trader" then
        return p186:GetActiveMerchant();
    end;

    return nil;
end;

function u47.GetActiveMerchant(p188) -- Line: 1302
    local v189 = p188.FocusMerchant and p188.Vendors[p188.FocusMerchant];

    if v189 and (v189.IsMerchant and not v189.Locked) then
        return p188.FocusMerchant;
    end;

    for i, v in p188.Vendors do
        if v.IsMerchant and not v.Locked then
            return i;
        end;
    end;
end;

function u47.GetActiveVendorByClass(p190, p191) -- Line: 1314
    for i, v in p190.Vendors do
        if not (v.Locked or (not v.Instance or v.Instance:GetAttribute("ClassName") ~= p191)) then
            return i;
        end;
    end;
end;

function u47.IsSelling(p192) -- Line: 1322
    local v193 = p192.InventoryUI and p192.InventoryUI.Visible;

    if v193 then
        if p192.Page == "Trader" then
            v193 = p192:GetActiveMerchant();
        else
            v193 = false;
        end;
    end;

    return v193;
end;

function u47.AtCamp(p194) -- Line: 1326
    return p194:IsPageOpen("Craft") or p194:IsPageOpen("Stash");
end;

function u47.ToggleActiveInventory(p195, p196, p197, p198) -- Line: 1330
    local v199 = p196 == "Crafting" and "Craft" or (p196 == "Stash" and "Stash" or (p196 and (p195.Vendors[p196] and p195.Vendors[p196].IsMerchant) and "Trader" or "Character"));

    if p197 then
        p195:Open(v199);

        return;
    end;

    p195:Close();
end;

function u47.Toggle(p200, p201) -- Line: 1346
    if p200.InventoryUI.Visible then
        p200:Close();

        return;
    end;

    p200:Open(p201 or "Character");
end;

function u47.Open(p202, p203) -- Line: 1354
    -- upvalues: AmbienceHandler (copy)
    local v204 = p203 or "Character";
    local v205 = not p202:IsPageOpen(v204) and "Character" or v204;
    local InventoryUI = p202.InventoryUI;

    if not InventoryUI.Visible then
        InventoryUI.Visible = true;
        AmbienceHandler:PlaySound("UIOpen", true);
        p202:SetBlur(true);
        local UIHandler = p202:GetUIHandler();

        if UIHandler then
            UIHandler:UpdatePlayerStats();
        end;
    end;

    p202:SetPage(v205, true);
end;

function u47.OpenAttributes(p206) -- Line: 1372
    p206:Open("Character");
    p206:SetProfileTab("STATS");
end;

function u47.Close(p207) -- Line: 1377
    -- upvalues: AmbienceHandler (copy)
    local InventoryUI = p207.InventoryUI;

    if not InventoryUI.Visible then
        return;
    end;

    InventoryUI.Visible = false;
    p207.CurrentInventoryBar = "";
    p207:SetView("Self");

    if p207.Bestiary then
        p207.Bestiary:Close();
    end;

    local UIHandler = p207:GetUIHandler();

    if UIHandler then
        UIHandler:HideSkillPreview();
    end;

    AmbienceHandler:PlaySound("CloseWindow", true);
end;

function u47.RequestPage(p208, p209) -- Line: 1393
    -- upvalues: u36 (ref), u2 (copy)
    if p208:IsPageOpen(p209) then
        p208:SetPage(p209);

        return;
    end;

    local v210 = p208.Rail.Tabs:FindFirstChild(p209);

    if not (v210 and v210:GetAttribute("Disabled")) then
        p208.Fx:Play("Denied");
    end;

    p208:ShowFloatingText(u36 and ((p209 == "Craft" or (p209 == "Stash" or (p209 == "Reforge" or p209 == "Awaken"))) and true or p209 == "Bestiary") and "Switch to your own tab for that" or (p209 == "Trader" and p208:AtCamp() and "No trader at this camp" or "Opens when you reach camp"), u2.RedText);
end;

function u47.SetPage(p211, p212, p213) -- Line: 1406
    -- upvalues: u15 (copy), u36 (ref), InputMode (copy)
    local v214 = not p211:IsPageOpen(p212) and "Character" or p212;

    if p211.Page == v214 and not p213 then
        return;
    end;

    p211.Page = v214;
    local UIHandler = p211:GetUIHandler();

    if UIHandler then
        UIHandler:HideSkillPreview();
    end;

    p211.CurrentInventoryBar = v214 == "Character" and "Inventory" or (p211:PageVendorName(v214) or "Inventory");
    p211:HideCard();
    p211:HideTip();
    p211:CloseItemActions();
    local v215 = v214 == "Craft";
    local v216 = v214 == "Bestiary";
    p211.Main.Visible = not v215 and not v216;
    p211.CraftView.Visible = v215;

    if p211.BestiaryView then
        p211.BestiaryView.Visible = v216;
    end;

    if p211.Bestiary then
        if v216 then
            p211.Bestiary:Open();
            p211:WatchBestiaryTurn();
        else
            p211.Bestiary:Close();
        end;
    end;

    p211.Side.Character.Visible = v214 == "Character";
    p211.Side.Stash.Visible = v214 == "Stash";
    p211.Side.Trader.Visible = v214 == "Trader";
    p211.Side.Reforge.Visible = v214 == "Reforge";
    p211.Side.Awaken.Visible = v214 == "Awaken";

    for i, v in p211.Vendors do
        if v.UI and i ~= "Crafting" then
            local UI2 = v.UI;
            local v217;

            if v214 == "Stash" and i == "Stash" then
                v217 = true;
            elseif v214 == "Trader" then
                v217 = i == p211:GetActiveMerchant();
            else
                v217 = false;
            end;

            UI2.Visible = v217;
        end;
    end;

    local v218 = u15[v214] or p211:ViewName();
    local v219;

    if v214 == "Trader" then
        v219 = p211.FocusMerchant and p211.Vendors[p211.FocusMerchant];
    else
        v219 = false;
    end;

    if v219 and (not v219.Locked and (v219.Instance and v219.Instance:GetAttribute("DisplayName"))) then
        v218 = v219.Instance:GetAttribute("DisplayName");
    end;

    local Title = p211.Main.Side.Plaque.Row.Title;

    if Title and Title.Text ~= v218 then
        Title.Text = v218;
    end;

    local Title2 = p211.Main.Bag.Plaque.Row.Title;
    local v220 = u36 and "Its bag" or (p211.BagTitle or "Bag");

    if Title2 and Title2.Text ~= v220 then
        Title2.Text = v220;
    end;

    local Label = p211.Bag.Gold.Row.Label;
    local v221 = u36 and "ITS PURSE" or (p211.GoldLabel or "GOLD");

    if Label and Label.Text ~= v221 then
        Label.Text = v221;
    end;

    local v222;

    if v214 == "Trader" then
        v222 = not u36;
    else
        v222 = false;
    end;

    p211.Bag.SellJunk.Visible = v222;

    if p211.CharacterPage then
        p211.CharacterPage.SubTabs.Visible = u36 == nil;
    end;

    local v223 = InputMode.IsGamepad() and "Pick" or "Click";
    p211.Bag.Hint.Text = p211.LockMode and v223 .. " items to lock them." or (v214 == "Reforge" and v223 .. " gear to put it on the stone." or v214 == "Awaken" and v223 .. " tier III+ gear to set it on the root." or (p211.BagHint or p211.Bag.Hint.Text));
    p211:RefreshRail();
    p211:RefreshPage();
    p211:RefreshBag();
    p211:MarkStones();
end;

function u47.RefreshPage(p224) -- Line: 1466
    if not p224.InventoryUI then
        return;
    end;

    if p224.Page == "Character" then
        p224:RefreshCharacter();

        return;
    end;

    if p224.Page == "Craft" then
        p224:RefreshCrafting();

        return;
    end;

    if p224.Page == "Stash" then
        p224:RefreshStash();

        return;
    end;

    if p224.Page == "Trader" then
        p224:RefreshTrader();

        return;
    end;

    if p224.Page == "Reforge" and not p224.ReforgeBusy then
        p224:RefreshReforge();

        return;
    end;

    if p224.Page == "Awaken" and not p224.AwakenBusy then
        p224:RefreshAwaken();

        return;
    end;

    if p224.Page == "Bestiary" and p224.Bestiary then
        p224.Bestiary:Refresh();
    end;
end;

function u47.WatchBestiaryTurn(u225) -- Line: 1485
    -- upvalues: ReplicatedStorage (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if not GameFolder or u225.BestiaryTurnFolder == GameFolder then
        return;
    end;

    u225.BestiaryTurnFolder = GameFolder;
    u225:ClearConnect("BestiaryTurn");
    u225.Connects.BestiaryTurn = GameFolder:GetAttributeChangedSignal("TurnPlayer"):Connect(function() -- Line: 1490
        -- upvalues: u225 (copy)
        if u225.InventoryUI.Visible and (u225.Page == "Bestiary" and u225:IsMyCombatTurn()) then
            u225:Close();
        end;
    end);
end;

function u47.RefreshRail(p226) -- Line: 1497
    -- upvalues: u16 (copy), u2 (copy), Color3_new_ret (copy)
    if not p226.Rail then
        return;
    end;

    local v227 = p226:AtCamp();
    local RecipeStates = p226:GetRecipeStates();
    local Stash = p226.Vendors.Stash;
    local v228 = 0;

    if Stash then
        for _, v in Stash.Items do
            if v.ClassName ~= "Gold" then
                v228 = v228 + 1;
            end;
        end;
    end;

    local ActiveMerchant = p226:GetActiveMerchant();
    local v229 = p226.PinnedReadyCount or 0;
    local v230 = {
        Craft = v227 and `{RecipeStates.Ready} READY` or `{v229} PINNED READY`,
        Stash = v228 == 1 and "1 ITEM" or `{v228} ITEMS`,
        Trader = ActiveMerchant and "HERE TONIGHT" or "NOT HERE"
    };

    for _, child in p226.Rail.Tabs:GetChildren() do
        local Attribute = child:GetAttribute("Page");
        local v231 = p226:IsPageOpen(Attribute);
        local v232;

        if p226.Page == Attribute then
            v232 = p226.InventoryUI.Visible;
        else
            v232 = false;
        end;

        local v233 = not v231;
        child:SetAttribute("Disabled", v233);
        local v234 = v231 and not v232 and not u16[Attribute];
        child.Frame.ImageColor3 = v232 and u2.TabIdle:Lerp(Color3_new_ret, 0.45) or (v233 and Color3.fromRGB(90, 86, 78) or u2.TabIdle);
        child.Frame:SetAttribute("Base", child.Frame.ImageColor3);
        child.Label.TextColor3 = v232 and u2.Ivory or (v233 and u2.Faint or u2.Bone);
        child.Glyph.ImageColor3 = v232 and u2.Ivory or v233 and u2.Faint or (u16[Attribute] and u2.Bone or u2.Ember);
        child.Under.Visible = v232;
        child.Key.Visible = not v233 and Attribute ~= "Character";
        child.Lock.Visible = v233;
        child.Fill.BackgroundColor3 = v232 and Color3.fromRGB(30, 26, 30) or Color3.fromRGB(20, 18, 22);
        local Glow = child:FindFirstChild("Glow");

        if Glow then
            Glow.ImageTransparency = v234 and 0.72 or 1;
        end;

        local Badge = child:FindFirstChild("Badge");

        if Badge then
            local v235;

            if v227 and (Attribute ~= "Trader" or ActiveMerchant ~= nil) then
                v235 = true;
            elseif Attribute == "Craft" then
                v235 = v229 > 0;
            else
                v235 = false;
            end;

            Badge.Visible = v235;
            Badge.Text.Text = v230[Attribute] or "";
        end;
    end;

    local CampCap = p226.Rail.CampCap;
    p226:RefreshPointsBadge();
    CampCap.Mid.Label.Text = v227 and "AT CAMP" or "AT CAMP ONLY";
    local v236 = v227 and u2.Amber or u2.Faint;
    CampCap.Mid.Label.TextColor3 = v236;
    CampCap.Mid.Glyph.ImageColor3 = v236;
    CampCap.LineL.BackgroundColor3 = v236;
    CampCap.LineR.BackgroundColor3 = v236;
    p226.Rail.CampNote.Visible = not v227;
    p226:StartRailGlow();
end;

function u47.StartRailGlow(u237) -- Line: 1554
    -- upvalues: u16 (copy)
    if u237.RailGlowRunning then
        return;
    end;

    u237.RailGlowRunning = true;
    task.spawn(function() -- Line: 1557
        -- upvalues: u237 (copy), u16 (ref)
        while u237.InventoryUI do
            if u237.InventoryUI.Visible then
                local v238 = os.clock() * 2.2;
                local v239 = (math.sin(v238) + 1) / 2;

                for _, child in u237.Rail.Tabs:GetChildren() do
                    local Glow = child:FindFirstChild("Glow");
                    local Attribute = child:GetAttribute("Page");

                    if Glow and not (u16[Attribute] or (not u237:IsPageOpen(Attribute) or u237.Page == Attribute)) then
                        Glow.ImageTransparency = v239 * 0.22 + 0.62;
                    elseif Glow then
                        Glow.ImageTransparency = 1;
                    end;
                end;
            end;

            task.wait(0.05);
        end;
    end);
end;

function u47.SetProfileTab(p240, p241) -- Line: 1576
    -- upvalues: u2 (copy), Color3_new_ret (copy)
    local ProfileTab = p240.ProfileTab;
    p240.ProfileTab = p241 or (p240.ProfileTab or "STATS");
    local v242 = ProfileTab ~= p240.ProfileTab;
    local CharacterPage = p240.CharacterPage;
    CharacterPage.Stats.Visible = p240.ProfileTab == "STATS";
    local Skills = CharacterPage:FindFirstChild("Skills");
    local Run = CharacterPage:FindFirstChild("Run");

    if Skills then
        Skills.Visible = p240.ProfileTab == "SKILLS";
    end;

    if Run then
        Run.Visible = p240.ProfileTab == "RUN";
    end;

    for _, child in CharacterPage.SubTabs:GetChildren() do
        if child:IsA("GuiButton") then
            local v243 = child.Name == p240.ProfileTab;
            child.Frame.ImageTransparency = v243 and 0 or 0.3;
            child.Frame.ImageColor3 = v243 and u2.TabIdle:Lerp(Color3_new_ret, 0.4) or u2.TabIdle;
            child.Frame:SetAttribute("Base", child.Frame.ImageColor3);
            child.Label.TextColor3 = v243 and u2.Gold or u2.Muted;
        end;
    end;

    local UIHandler = p240:GetUIHandler();

    if v242 then
        p240:HideTip();

        if UIHandler then
            UIHandler:HideSkillPreview();
        end;
    end;

    if UIHandler then
        if p240.ProfileTab == "RUN" then
            UIHandler:RefreshRunTab();

            return;
        end;

        if p240.ProfileTab == "SKILLS" then
            UIHandler:RefreshSkillCards();
        end;
    end;
end;

function u47.GetProfilePage(p244, p245) -- Line: 1611
    local v246 = p244.CharacterPage and p244.CharacterPage:FindFirstChild(p245);

    return v246;
end;

function u47.SetFilter(p247, p248, p249) -- Line: 1615
    if p249 then
        if p247.SlotFilter == p249 then
            p247.SlotFilter = nil;
            p248 = "ALL";
        else
            p247.SlotFilter = p249;
            p248 = nil;
        end;
    else
        p247.SlotFilter = nil;
    end;

    p247.Filter = p248 or p247.Filter;
    p247:RefreshBag();
    p247:RefreshEquipmentSlots();
end;

function u47.IsJunk(p250, p251) -- Line: 1632
    local v252;

    if p251 == nil or p250.Junk[p251.ItemId] ~= true then
        v252 = false;
    else
        v252 = not p251.Kept;
    end;

    return v252;
end;

function u47.ToggleKeep(p253, p254) -- Line: 1636
    -- upvalues: ReplicatedStorage (copy), AmbienceHandler (copy), u2 (copy)
    if not (p254 and (p254.Instance and (not p254.Busy and p254.ClassName ~= "Gold"))) then
        return false;
    end;

    p254.Busy = true;
    local v255, v256 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer(nil, p254.Instance, "lock", nil, p254.ForMerc);

    if p254.Instance then
        p254.Busy = nil;
    end;

    if not v255 then
        p253.Fx:Play("Denied");

        return v255;
    end;

    AmbienceHandler:PlaySound("ToolMove", true);
    p253:ShowFloatingText(v256 and "Locked" or "Unlocked", v256 and u2.GoldHot or u2.Muted);
    p253:ScheduleRefresh();

    return v255;
end;

function u47.MaterialsToSend(p257) -- Line: 1653
    local v258 = {};

    for _, v in pairs(p257.Items) do
        if v.Category == "Materials" and not (v.Kept or (v.Equipped or (not v.Instance or v.ClassName == "Gold"))) then
            table.insert(v258, v);
        end;
    end;

    return v258;
end;

function u47.SendMaterials(p259) -- Line: 1663
    -- upvalues: u2 (copy), ReplicatedStorage (copy), AmbienceHandler (copy)
    if p259:Greedy() or p259.SendingMats then
        return false;
    end;

    if #p259:MaterialsToSend() == 0 then
        p259.Fx:Play("Denied");
        p259:ShowFloatingText("No materials to send", u2.Muted);

        return false;
    end;

    p259.SendingMats = true;
    local v260, v261 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer("Stash", nil, "sendmats");
    p259.SendingMats = nil;
    AmbienceHandler:PlaySound(v260 and "ToolMove" or "FailError", true);

    if v260 then
        p259:ShowFloatingText(`Sent {v261 or 0} to the stash`, u2.GoldHot);
    end;

    p259:ScheduleRefresh();

    return v260;
end;

function u47.SetLockMode(p262, p263) -- Line: 1681
    -- upvalues: u2 (copy), Color3_new_ret (copy), InputMode (copy)
    p262.LockMode = p263 or nil;
    local v264 = p262.Bag and p262.Bag:FindFirstChild("LockMode");

    if v264 then
        local v265 = p263 and u2.Gold or u2.Muted;
        v264.Row.Label.TextColor3 = v265;
        v264.Row.Glyph.ImageColor3 = v265;
        v264.Frame.ImageTransparency = p263 and 0 or 0.3;
        v264.Frame.ImageColor3 = p263 and u2.TabIdle:Lerp(Color3_new_ret, 0.45) or u2.TabIdle;
        v264.Frame:SetAttribute("Base", v264.Frame.ImageColor3);
    end;

    if p262.Bag then
        local v266 = InputMode.IsGamepad() and "Pick" or "Click";
        p262.Bag.Hint.Text = p263 and v266 .. " items to lock them." or (p262.Page == "Reforge" and v266 .. " gear to put it on the stone." or p262.Page == "Awaken" and v266 .. " tier III+ gear to set it on the root." or (p262.BagHint or ""));
    end;

    p262:CloseItemActions();

    if p262.CardItem then
        p262:RefreshCardFor(p262.CardItem);
    end;
end;

function u47.ToggleJunk(p267, p268) -- Line: 1702
    p267.Junk[p268.ItemId] = not p267.Junk[p268.ItemId] or nil;

    for _, v in pairs(p267.Items) do
        if v.ItemId == p268.ItemId then
            v:UpdateUI();
        end;
    end;

    p267:RefreshBag();
    p267:RefreshTrader();
end;

function u47.IsListed(p269, p270) -- Line: 1713
    -- upvalues: u7 (copy)
    if p270.Equipped or p270.ClassName == "Gold" then
        return false;
    end;

    if p269.SlotFilter then
        return p270.Category == p269.SlotFilter;
    end;

    local v271 = u7[p269.Filter] or {};

    if #v271 == 0 then
        return true;
    end;

    if table.find(v271, "Junk") then
        return p269:IsJunk(p270);
    end;

    return table.find(v271, p270.Category) ~= nil;
end;

function u47.BagItems(p272) -- Line: 1726
    local v273 = {};

    for _, v in pairs(p272.Items) do
        if v.ClassName ~= "Gold" and not v.Equipped then
            table.insert(v273, v);
        end;
    end;

    return v273;
end;

function u47.RefreshBag(p274) -- Line: 1736
    -- upvalues: u7 (copy), u2 (copy), Color3_new_ret (copy), u9 (copy)
    if not p274.Bag then
        return;
    end;

    local v275 = p274:BagItems();

    for _, v in pairs(p274.Items) do
        if v.ItemFrame and (v.Equipped or v.ClassName == "Gold") then
            v.ItemFrame.Visible = false;
        end;
    end;

    local v276 = {
        GEAR = 0,
        POTIONS = 0,
        MATS = 0,
        JUNK = 0,
        ALL = #v275
    };
    local v277 = 0;

    for _, v in v275 do
        if table.find(u7.GEAR, v.Category) then
            v276.GEAR = v276.GEAR + 1;
        end;

        if v.Category == "Potions" then
            v276.POTIONS = v276.POTIONS + 1;
        end;

        if v.Category == "Materials" then
            v276.MATS = v276.MATS + 1;
        end;

        if p274:IsJunk(v) then
            v276.JUNK = v276.JUNK + 1;
        end;

        local v278 = p274:IsListed(v);

        if v.ItemFrame then
            v.ItemFrame.Visible = v278;
        end;

        if v278 then
            v277 = v277 + 1;
        end;
    end;

    for _, child in p274.Bag.Filters:GetChildren() do
        if child:IsA("GuiButton") then
            local v279 = not p274.SlotFilter and p274.Filter == child.Name;
            child.Row.Label.TextColor3 = v279 and u2.Gold or u2.Muted;
            child.Row.Count.Text = tostring(v276[child.Name] or 0);
            child.Row.Count.TextColor3 = v279 and Color3.fromRGB(201, 185, 138) or u2.Faint;
            child.Frame.ImageTransparency = v279 and 0 or 0.3;
            child.Frame.ImageColor3 = v279 and u2.TabIdle:Lerp(Color3_new_ret, 0.45) or u2.TabIdle;
            child.Frame:SetAttribute("Base", child.Frame.ImageColor3);
        end;
    end;

    p274.Main.Bag.Plaque.Row.Count.Text = tostring(#v275);
    p274:FillEmptySlots(p274.Bag.Inventory, v277, 24, 6);
    local Mode = p274.Bag.Sort.Row.Mode;
    local v280 = u9[p274.SortMode] or "SORT: TIER";

    if Mode and Mode.Text ~= v280 then
        Mode.Text = v280;
    end;

    local JunkValue = p274:GetJunkValue();
    p274.Bag.SellJunk.Label.Text = JunkValue > 0 and (`SELL JUNK  <font color="#f6d690">+{JunkValue}G</font>` or "SELL JUNK") or "SELL JUNK";
    p274.Bag.SellJunk:SetAttribute("Disabled", JunkValue <= 0);
    p274:RefreshGoldDisplays();
end;

function u47.FillEmptySlots(p281, p282, p283, p284, p285) -- Line: 1780
    -- upvalues: UI (copy), u20 (copy)
    local v286 = {};

    for _, child in p282:GetChildren() do
        if child.Name == "EmptySlot" then
            table.insert(v286, child);
        end;
    end;

    local v287 = math.ceil(p283 / p285) * p285;
    local v288 = math.max(p284, v287) - p283;

    for i = #v286 + 1, v288 do
        local v289 = UI.InvCellTemplate:Clone();
        v289.Name = "EmptySlot";
        v289.Active = false;
        v289.AutoButtonColor = false;
        v289.Glyph.Visible = false;
        v289.Rarity.Visible = false;
        v289.Socket.ImageTransparency = 0.2;
        local Socket = v289:FindFirstChild("Socket");

        if Socket then
            Socket.Image = u20.Empty;
        end;

        local Fill = v289:FindFirstChild("Fill");

        if Fill then
            Fill.Visible = false;
        end;

        local QtyBadge = v289:FindFirstChild("QtyBadge");

        if QtyBadge then
            QtyBadge.Visible = false;
            QtyBadge.Amount.Text = "";
        else
            local Quantity = v289:FindFirstChild("Quantity");

            if Quantity then
                Quantity.Text = "";
            end;
        end;

        v289.LayoutOrder = i + 100000;
        v289.Parent = p282;
        table.insert(v286, v289);
        local _ = i;
    end;

    for i = #v286, v288 + 1, -1 do
        v286[i]:Destroy();
        local _ = i;
    end;
end;

function u47.GetGoldItem(p290, p291) -- Line: 1807
    for _, v in pairs(p291 or p290.Items) do
        if v.ClassName == "Gold" then
            return v;
        end;
    end;
end;

function u47.RefreshGoldDisplays(p292) -- Line: 1815
    if not p292.Bag then
        return;
    end;

    local GoldItem = p292:GetGoldItem();
    p292.Bag.Gold.Row.Amount.Text = tostring(GoldItem and GoldItem.Quantity or 0);
    local Stash = p292.Vendors.Stash;

    if Stash then
        Stash = p292:GetGoldItem(Stash.Items);
    end;

    p292.Side.Stash.GoldRow.Balance.Amount.Text = tostring(Stash and Stash.Quantity or 0);
end;

function u47.RefreshGold(u293) -- Line: 1824
    task.delay(0.15, function() -- Line: 1825
        -- upvalues: u293 (copy)
        u293:RefreshGoldDisplays();
        u293:GetUIHandler():UpdatePlayerStats();
    end);
end;

function u47.CycleSort(p294) -- Line: 1831
    -- upvalues: u8 (copy)
    p294.SortMode = u8[(table.find(u8, p294.SortMode or "Tier") or 1) % #u8 + 1];
    p294:OrganizeInventoryItems("Inventory");
    p294:RefreshBag();
end;

function u47.OrganizeInventoryItems(p295, p296) -- Line: 1838
    -- upvalues: u10 (copy), VendorsData (copy)
    local v297 = p295.Vendors[p296];
    local v298 = v297 and v297.Items or p295.Items;
    local u299 = v297 and "Tier" or (p295.SortMode or "Tier");
    local u300 = p295:GetActiveMerchant() or "Merchant";
    local v301 = {};

    for _, v in pairs(v298) do
        if v.ItemFrame and v.ClassName ~= "Craft" then
            table.insert(v301, v);
        end;
    end;

    local function typeIndex(p302) -- Line: 1849
        -- upvalues: u10 (ref)
        return table.find(u10, p302.Category) or #u10 + 1;
    end;

    local function value(p303) -- Line: 1852
        -- upvalues: VendorsData (ref), u300 (copy)
        return (VendorsData.GetSellPrice(u300, p303.ItemId) or 0) * (p303.Quantity or 1);
    end;

    table.sort(v301, function(p304, p305) -- Line: 1855
        -- upvalues: u299 (copy), u10 (ref), VendorsData (ref), u300 (copy)
        if u299 == "Type" and (table.find(u10, p304.Category) or #u10 + 1) ~= (table.find(u10, p305.Category) or #u10 + 1) then
            return (table.find(u10, p304.Category) or #u10 + 1) < (table.find(u10, p305.Category) or #u10 + 1);
        end;

        if u299 == "Value" and (VendorsData.GetSellPrice(u300, p304.ItemId) or 0) * (p304.Quantity or 1) ~= (VendorsData.GetSellPrice(u300, p305.ItemId) or 0) * (p305.Quantity or 1) then
            return (VendorsData.GetSellPrice(u300, p304.ItemId) or 0) * (p304.Quantity or 1) > (VendorsData.GetSellPrice(u300, p305.ItemId) or 0) * (p305.Quantity or 1);
        end;

        if (p304.Tier or 0) == (p305.Tier or 0) then
            return tostring(p304.ItemName or p304.Name) < tostring(p305.ItemName or p305.Name);
        end;

        return (p304.Tier or 0) > (p305.Tier or 0);
    end);

    for i, v in ipairs(v301) do
        v.ItemFrame.LayoutOrder = i;
    end;
end;

function u47.RenderCell(u306, p307, u308) -- Line: 1871
    -- upvalues: ItemsData (copy), TemperData (copy), Rarities (copy), u3 (copy), ItemGlyphs (copy), Color3_new_ret (copy), paintArt (copy), u2 (copy), u20 (copy), script_CellFX (copy), AwakenData (copy), u36 (ref), usableBy (copy)
    if not p307 then
        return;
    end;

    if u308.ClassName == "Gold" then
        p307.Visible = false;

        return;
    end;

    local v309 = ItemsData[u308.ItemId];
    local v310 = v309 and TemperData.Tier(v309, u308.Tempered) or u308.Tier;
    local v311 = Rarities[v310 or 1] or Rarities[1];
    local v312 = u306:IsJunk(u308);
    local Color = v311.Color;
    p307.Glyph.Visible = true;
    p307.Rarity.Visible = true;
    local Glyph = p307.Glyph;
    local v313;

    if v309 then
        v313 = ItemGlyphs.For(v309);
    else
        v313 = u3.Material;
    end;

    Glyph.Image = v313;
    p307.Glyph.ImageColor3 = Color:Lerp(Color3_new_ret, 0.38);
    paintArt(p307.Glyph, v309);
    p307.Glyph.ImageTransparency = v312 and 0.45 or 0;
    p307.Rarity.ImageColor3 = Color;
    p307.Rarity.ImageTransparency = v312 and 0.88 or 0.72;
    p307.Socket.ImageColor3 = u2.Bone;
    p307.Socket.ImageTransparency = 0;
    local Socket = p307:FindFirstChild("Socket");

    if Socket then
        Socket.Image = u20.Filled or u20.Empty;
    end;

    local Fill = p307:FindFirstChild("Fill");

    if Fill then
        Fill.Visible = true;
    end;

    script_CellFX.Apply(p307, u308, v310);
    local v314 = u308.Quantity or 1;
    local v315 = v314 > 1 and tostring(v314) or "";
    local QtyBadge = p307:FindFirstChild("QtyBadge");

    if QtyBadge then
        QtyBadge.Visible = v315 ~= "";
        QtyBadge.Amount.Text = v315;
    else
        local Quantity = p307:FindFirstChild("Quantity");

        if Quantity then
            Quantity.Text = v315;
        end;
    end;

    p307.Junk.Visible = v312;
    local ItemName = p307:FindFirstChild("ItemName");

    if ItemName then
        ItemName.Text = v309 and v309.ItemName or u308.ItemName or (u308.Name or "");
        ItemName.TextColor3 = v312 and u2.Faint or (u308.Awakened and AwakenData.Colour or Color:Lerp(Color3_new_ret, 0.62));
        ItemName.TextTransparency = 0;
    end;

    local BuyPrice = u308.BuyPrice;

    if u308.ClassName == "ProductItem" or u308.VendorName and (u306.Vendors[u308.VendorName] and u306.Vendors[u308.VendorName].IsMerchant) then
        local v316 = (u308.Quantity or 0) <= 0;
        p307.Price.Visible = not v316 and BuyPrice ~= nil;
        p307.Price.Amount.Text = tostring(BuyPrice or 0);
        p307.SoldOut.Visible = v316;
        local v317 = v316 and "" or `×{u308.Quantity or 0}`;
        local QtyBadge2 = p307:FindFirstChild("QtyBadge");

        if QtyBadge2 then
            QtyBadge2.Visible = v317 ~= "";
            QtyBadge2.Amount.Text = v317;
        else
            local Quantity = p307:FindFirstChild("Quantity");

            if Quantity then
                Quantity.Text = v317;
            end;
        end;

        p307.Glyph.ImageTransparency = v316 and 0.6 or 0;

        if ItemName then
            ItemName.TextTransparency = v316 and 0.55 or 0;
        end;

        local v318;

        if u36 == nil then
            v318 = false;
        else
            v318 = not v316;

            if v318 then
                local v319 = v309 and v309.IsEquipment and usableBy(v309);
                v318 = not v319;
            end;
        end;

        local MercNote = p307:FindFirstChild("MercNote");

        if MercNote then
            MercNote.Visible = v318;
        end;

        if v318 then
            p307.Price.Visible = false;
            p307.Glyph.ImageTransparency = 0.6;

            if ItemName then
                ItemName.TextTransparency = 0.55;
            end;
        end;
    else
        p307.Price.Visible = false;
        p307.SoldOut.Visible = false;
        local MercNote = p307:FindFirstChild("MercNote");

        if MercNote then
            MercNote.Visible = false;
        end;
    end;

    u306:MarkStone(p307, u308);
    u306:MarkCell(p307, u308);
    local LockTab = p307:FindFirstChild("LockTab");

    if LockTab then
        local v320;

        if u308.Kept == true then
            v320 = not u308.VendorName;
        else
            v320 = false;
        end;

        LockTab.Visible = v320;
    end;

    if u306.CardItem == u308 and u306.HoveredItem == u308 then
        task.defer(function() -- Line: 1941
            -- upvalues: u306 (copy), u308 (copy)
            u306:RefreshCardFor(u308);
        end);
    end;
end;

function u47.GetLoadoutSlots(p321) -- Line: 1947
    if not p321.LoadoutPanel then
        return {};
    end;

    local v322 = { p321.LoadoutPanel.Titles };

    for _, child in p321.LoadoutPanel.Slots:GetChildren() do
        if child:IsA("GuiButton") then
            table.insert(v322, child);
        end;
    end;

    return v322;
end;

function u47.GetEquippedForSlot(p323, p324) -- Line: 1958
    local Attribute = p324:GetAttribute("Category");
    local v325 = {};

    for _, v in pairs(p323.Items) do
        if v.Equipped and v.Category == Attribute then
            table.insert(v325, v);
        end;
    end;

    table.sort(v325, function(p326, p327) -- Line: 1966
        return tostring(p326.UniqueId or p326.Name) < tostring(p327.UniqueId or p327.Name);
    end);

    return v325[p324:GetAttribute("SlotIndex") or 1];
end;

function u47.MainHandTwoHanded(p328) -- Line: 1972
    -- upvalues: HandData (copy), u36 (ref), LocalPlayer (copy)
    local v329 = nil;

    for _, v in pairs(p328.Items) do
        if v.Equipped and v.Category == "Weapons" then
            v329 = v;
            break;
        end;
    end;

    if v329 then
        return HandData.ItemIsTwoHanded(v329.ItemId), v329, nil;
    end;

    local v330 = u36 and u36.Character or LocalPlayer.Character;

    if v330 then
        v330 = v330:GetAttribute("Weapon");
    end;

    return HandData.WeaponIsTwoHanded(v330), nil, v330;
end;

function u47.FadeOffHand(p331, p332) -- Line: 1988
    -- upvalues: u2 (copy), u20 (copy)
    p332.Glyph.ImageTransparency = 0.5;
    p332.Glyph.ImageColor3 = p332.Glyph.ImageColor3:Lerp(u2.Muted, 0.45);
    p332.Rarity.ImageTransparency = 0.92;
    p332.Socket.ImageTransparency = 0.3;
    local Socket = p332:FindFirstChild("Socket");

    if Socket then
        Socket.Image = u20.Filled or u20.Empty;
    end;

    local Fill = p332:FindFirstChild("Fill");

    if Fill then
        Fill.Visible = true;
    end;

    p332.Junk.Visible = false;
end;

function u47.GetSlotProxy(p333, p334) -- Line: 1997
    p333.SlotProxies = p333.SlotProxies or setmetatable({}, {
        __mode = "k"
    });

    if not p333.SlotProxies[p334] then
        p333.SlotProxies[p334] = setmetatable({
            SlotProxy = true
        }, {
            __index = p334
        });
    end;

    return p333.SlotProxies[p334];
end;

function u47.BindEquipmentSlot(u335, u336) -- Line: 2005
    -- upvalues: ItemsData (copy), InputMode (copy), UserInputService (copy)
    local v337 = "Slot" .. u336.Name;

    if u335.Connects[v337 .. "Enter"] then
        return;
    end;

    if u336:FindFirstChild("FXScale") then
        u335.Fx:Attach(u336, {
            Scale = 1.06,
            Press = 0.94,
            Frames = { u336:FindFirstChild("Socket") or u336:FindFirstChild("Frame") }
        });
    end;

    u335.Connects[v337 .. "Enter"] = u336.MouseEnter:Connect(function() -- Line: 2011
        -- upvalues: u335 (copy), u336 (copy)
        local EquippedForSlot = u335:GetEquippedForSlot(u336);

        if not EquippedForSlot and u336:GetAttribute("Category") == "OffHand" then
            local v338, v339 = u335:MainHandTwoHanded();
            EquippedForSlot = v338 and v339 and v339 or nil;
        end;

        if EquippedForSlot then
            u335:ShowCard(EquippedForSlot, u336, {
                Context = "Slot"
            });
        end;
    end);
    u335.Connects[v337 .. "Leave"] = u336.MouseLeave:Connect(function() -- Line: 2021
        -- upvalues: u335 (copy), u336 (copy)
        if u335.CardAnchor == u336 then
            u335:HideCard();
        end;
    end);
    u335.Connects[v337 .. "Filter"] = u336.Activated:Connect(function() -- Line: 2026
        -- upvalues: u336 (copy), u335 (copy), ItemsData (ref), InputMode (ref), UserInputService (ref)
        if u336:GetAttribute("LongPressed") then
            u336:SetAttribute("LongPressed", nil);

            return;
        end;

        if u335:ReforgeActive() then
            local EquippedForSlot = u335:GetEquippedForSlot(u336);

            if EquippedForSlot and u335:CanReforge(EquippedForSlot) then
                u335:PlaceOnStone(EquippedForSlot);

                return;
            end;
        end;

        if u335:AwakenActive() then
            local EquippedForSlot = u335:GetEquippedForSlot(u336);

            if EquippedForSlot and u335:CanAwaken(EquippedForSlot) then
                u335:PlaceOnRoot(EquippedForSlot);

                return;
            end;
        end;

        local EquippedForSlot = u335:GetEquippedForSlot(u336);
        local v340;

        if EquippedForSlot then
            v340 = ItemsData[EquippedForSlot.ItemId];
        else
            v340 = EquippedForSlot;
        end;

        if v340 and (v340.CombatAction_ and u335:CanUseCombatNow()) then
            u335:UseCombatItem(EquippedForSlot);

            return;
        end;

        if not (EquippedForSlot and (InputMode.Get() == "Touch" or UserInputService:GetLastInputType() == Enum.UserInputType.Touch)) then
            u335:SetFilter(nil, u336:GetAttribute("Category"));

            return;
        end;

        local SlotTap = u335.SlotTap;

        if SlotTap and (SlotTap.Slot == u336 and (SlotTap.Item == EquippedForSlot and os.clock() - SlotTap.At < 8)) then
            u335.SlotTap = nil;
            u335:OpenItemActions(EquippedForSlot);

            return;
        end;

        u335.SlotTap = {
            Slot = u336,
            Item = EquippedForSlot,
            At = os.clock()
        };
        u335:SetFilter(nil, u336:GetAttribute("Category"));
        u335:ShowCard(EquippedForSlot, u336, {
            Context = "Slot"
        });
    end);
    u335.Connects[v337 .. "Unequip"] = u336.MouseButton2Click:Connect(function() -- Line: 2065
        -- upvalues: u335 (copy), u336 (copy)
        u335:TryEquip(u335:GetEquippedForSlot(u336));
    end);
    u335.Connects[v337 .. "TouchStart"] = u336.InputBegan:Connect(function(p341) -- Line: 2068
        -- upvalues: u336 (copy)
        if p341.UserInputType == Enum.UserInputType.Touch then
            u336:SetAttribute("LongPressed", nil);
        end;
    end);
    u335.Connects[v337 .. "Hold"] = u336.TouchLongPress:Connect(function(p342, p343) -- Line: 2073
        -- upvalues: u335 (copy), u336 (copy)
        local v344 = p343 == Enum.UserInputState.Begin and u335:GetEquippedForSlot(u336);

        if v344 then
            u336:SetAttribute("LongPressed", true);
            u335.SlotTap = nil;
            u335:OpenItemActions(v344);
        end;
    end);
end;

function u47.RefreshEquipmentSlots(p345) -- Line: 2085
    -- upvalues: ItemsData (copy), u2 (copy), HandData (copy), ItemGlyphs (copy), Rarities (copy), Color3_new_ret (copy), u20 (copy)
    if not p345.LoadoutPanel then
        return;
    end;

    for _, v in p345:GetLoadoutSlots() do
        local Attribute = v:GetAttribute("Category");
        local EquippedForSlot = p345:GetEquippedForSlot(v);

        if EquippedForSlot then
            local _ = ItemsData[EquippedForSlot.ItemId];
        end;

        local v346 = p345.SlotFilter == Attribute;

        if v.Name == "Titles" then
            v.ItemName.Text = EquippedForSlot and (string.upper(EquippedForSlot.CustomName or (EquippedForSlot.ItemName or EquippedForSlot.Name) or "") or "NO TITLE") or "NO TITLE";
            v.ItemName.TextColor3 = EquippedForSlot and u2.GoldHot or Color3.fromRGB(125, 118, 104);
            v.Glyph.ImageColor3 = EquippedForSlot and u2.Gold or Color3.fromRGB(111, 107, 100);
            v.Hint.Visible = not EquippedForSlot;
            v.Frame.ImageColor3 = v346 and u2.Lilac or u2.Bone;
        else
            local v347, v348, v349;

            if Attribute == "OffHand" and not EquippedForSlot then
                v347, v348, v349 = p345:MainHandTwoHanded();
            else
                v347 = false;
                v348 = nil;
                v349 = nil;
            end;

            if Attribute == "OffHand" then
                if not v:GetAttribute("BaseLabel") then
                    v:SetAttribute("BaseLabel", v.Label.Text);
                end;

                v.Label.Text = v347 and "BOTH HANDS" or v:GetAttribute("BaseLabel");
            end;

            if EquippedForSlot then
                p345:RenderCell(v, EquippedForSlot);
                local QtyBadge = v:FindFirstChild("QtyBadge");

                if QtyBadge then
                    QtyBadge.Visible = false;
                    QtyBadge.Amount.Text = "";
                else
                    local Quantity = v:FindFirstChild("Quantity");

                    if Quantity then
                        Quantity.Text = "";
                    end;
                end;
            elseif v347 and v348 then
                p345:RenderCell(v, v348);
                local QtyBadge = v:FindFirstChild("QtyBadge");

                if QtyBadge then
                    QtyBadge.Visible = false;
                    QtyBadge.Amount.Text = "";
                else
                    local Quantity = v:FindFirstChild("Quantity");

                    if Quantity then
                        Quantity.Text = "";
                    end;
                end;

                p345:FadeOffHand(v);
            elseif v347 then
                local v350 = HandData.WeaponType(v349);
                v.Glyph.Visible = true;
                v.Glyph.Image = ItemGlyphs.Images[ItemGlyphs.Weapons[v350] or "Sword"] or "rbxassetid://115991272979754";
                v.Glyph.ImageColor3 = (Rarities[1] or Rarities[1]).Color:Lerp(Color3_new_ret, 0.38);
                v.Rarity.Visible = true;
                v.Rarity.ImageColor3 = (Rarities[1] or Rarities[1]).Color;
                local QtyBadge = v:FindFirstChild("QtyBadge");

                if QtyBadge then
                    QtyBadge.Visible = false;
                    QtyBadge.Amount.Text = "";
                else
                    local Quantity = v:FindFirstChild("Quantity");

                    if Quantity then
                        Quantity.Text = "";
                    end;
                end;

                p345:FadeOffHand(v);
            else
                v.Glyph.Visible = true;
                v.Glyph.Image = v:GetAttribute("EmptyGlyph") or "rbxassetid://102048177757354";
                v.Glyph.ImageColor3 = u2.Ghost;
                v.Glyph.ImageTransparency = 0;
                v.Rarity.Visible = false;
                v.Socket.ImageTransparency = 0.2;
                local Socket = v:FindFirstChild("Socket");

                if Socket then
                    Socket.Image = u20.Empty;
                end;

                local Fill = v:FindFirstChild("Fill");

                if Fill then
                    Fill.Visible = false;
                end;

                local QtyBadge = v:FindFirstChild("QtyBadge");

                if QtyBadge then
                    QtyBadge.Visible = false;
                    QtyBadge.Amount.Text = "";
                else
                    local Quantity = v:FindFirstChild("Quantity");

                    if Quantity then
                        Quantity.Text = "";
                    end;
                end;

                v.Junk.Visible = false;
            end;

            v.Socket.ImageColor3 = v346 and u2.Lilac or u2.Bone;
            v.Socket:SetAttribute("Base", v.Socket.ImageColor3);
            v.Label.TextColor3 = v346 and u2.Lilac or ((EquippedForSlot or v347) and u2.Muted or Color3.fromRGB(125, 118, 104));
            v.Pin.Visible = v346;
            local Stone = v:FindFirstChild("Stone");

            if Stone then
                local v351;

                if EquippedForSlot == nil then
                    v351 = false;
                else
                    v351 = p345:OnStone(EquippedForSlot);
                end;

                Stone.Visible = v351;
            end;
        end;
    end;

    p345:RefreshSets();
    p345:RefreshCharacterHeader();
end;

function u47.IsPieceEquipped(p352, p353) -- Line: 2150
    for _, v in pairs(p352.Items) do
        if v.Equipped and v.Name == p353 then
            return true;
        end;
    end;

    return false;
end;

function u47.CountEquippedSetPieces(p354, p355) -- Line: 2159
    local v356 = 0;

    for _, v in ipairs(p355.Pieces) do
        if p354:IsPieceEquipped(v) then
            v356 = v356 + 1;
        end;
    end;

    return v356;
end;

function u47.DescribeSetBonus(p357, p358) -- Line: 2169
    -- upvalues: StatData (copy), PassiveData (copy)
    local v359 = {};
    local v360 = {};

    for i in pairs(p358.Stats or {}) do
        table.insert(v359, i);
    end;

    table.sort(v359);

    for _, v in v359 do
        local v361 = p358.Stats[v];
        local v362 = math.round(v361 * 100) / 100;
        local v363 = tostring(v362);

        if v361 > 0 then
            v363 = "+" .. v363;
        end;

        local v364 = `{v363 .. ((v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%")} {v == "BaseDamage" and "Base Damage" or (v == "InitiativeBonus" and "Initiative" or (StatData.Stats[v] or string.gsub(v, "(%l)(%u)", "%1 %2")))}`;
        table.insert(v360, v364);
    end;

    if p358.Passive and PassiveData[p358.Passive] then
        local v365 = PassiveData[p358.Passive];
        local success, result = pcall(PassiveData.FormatDescription, p358.Passive);
        local v366 = `{v365.Name}: {success and result and result or (v365.Description or "")}`;
        table.insert(v360, v366);
    end;

    return table.concat(v360, ", ");
end;

function u47.DescribeSetProgress(p367, p368, p369) -- Line: 2187
    local v370 = {};

    for i in pairs(p368.Bonuses or {}) do
        table.insert(v370, i);
    end;

    table.sort(v370);
    local v371 = {};

    for _, v in v370 do
        local v372 = `<font color="{v <= p369 and "#9fe08a" or "#6f6b64"}">({v}) {p367:DescribeSetBonus(p368.Bonuses[v])}</font>`;
        table.insert(v371, v372);
    end;

    return table.concat(v371, "\n");
end;

function u47.PieceLocation(p373, p374) -- Line: 2201
    for _, v in pairs(p373.Items) do
        if v.Name == p374 then
            return v.Equipped and "WORN" or "IN BAG";
        end;
    end;

    local Stash = p373.Vendors.Stash;

    for _, v in pairs(Stash and Stash.Items or {}) do
        if v.Name == p374 then
            return "IN STASH";
        end;
    end;

    for _, v in p373:GetRecipes() do
        local ResultData = v:GetResultData();

        if ResultData and (ResultData.Name == p374 and not v.CraftLock) then
            return "CRAFTABLE";
        end;
    end;

    return "NOT FOUND";
end;

function u47.FillSetPieces(p375, p376, p377, p378) -- Line: 2222
    -- upvalues: clearChildren (copy), UI (copy), ItemsData (copy), u2 (copy), u3 (copy), ItemGlyphs (copy), paintArt (copy), Color3_new_ret (copy)
    clearChildren(p376);
    local v379 = #p377.Pieces;

    for i, v in ipairs(p377.Pieces) do
        local v380 = UI.InvSetPieceTemplate:Clone();
        local v381 = ItemsData[ItemsData.NameToId and (ItemsData.NameToId[v] or 0) or 0];
        local v382, v383;

        if v381 then
            v382 = i;
            v383 = v;
        else
            v382 = i;
            v383 = v;

            for i2, v2 in ItemsData do
                if type(i2) == "number" and v2.Name == v383 then
                    v381 = v2;
                    break;
                end;
            end;
        end;

        local v384 = p375:PieceLocation(v383);
        local v385 = v384 == "WORN";
        local v386 = v384 == "IN BAG" and true or v384 == "IN STASH";
        local v387 = v385 and u2.GreenText or (v386 and u2.Body or u2.Faint);
        v380.Name = "Piece" .. v382;
        v380.LayoutOrder = v382;
        v380.Size = UDim2.new(1 / v379, -math.ceil((v379 - 1) * 8 / v379), 1, 0);
        local Glyph = v380.Glyph;
        local v388;

        if v381 then
            v388 = ItemGlyphs.For(v381);
        else
            v388 = u3.Material;
        end;

        Glyph.Image = v388;
        v380.Glyph.ImageColor3 = v385 and u2.GreenText or (v386 and u2.Bone or u2.Ghost);
        paintArt(v380.Glyph, v381);

        if not (v385 or (v386 or not ItemGlyphs.IsArt(v381))) then
            v380.Glyph.ImageColor3 = u2.Ghost;
        end;

        v380.State.Text = v384;
        v380.State.TextColor3 = v387;
        v380.Well.ImageColor3 = v383 == p378 and u2.Bone:Lerp(Color3_new_ret, 0.4) or u2.Bone;

        for _, descendant in v380:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = p376.ZIndex + (descendant.Name == "Well" and 0 or 1);
            end;
        end;

        v380.ZIndex = p376.ZIndex;
        v380.Parent = p376;
    end;
end;

function u47.RefreshHelmetToggle(p389) -- Line: 2262
    -- upvalues: LocalPlayer (copy), u2 (copy)
    local v390 = p389.LoadoutPanel and p389.LoadoutPanel:FindFirstChild("HelmetToggle");

    if not v390 then
        return;
    end;

    local v391 = LocalPlayer:GetAttribute("SettingHelmet") == "Hidden";
    v390.Glyph.ImageColor3 = v391 and u2.Faint or u2.Bone;
    v390.Strike.Visible = v391;
end;

function u47.ToggleHelmet(p392) -- Line: 2270
    -- upvalues: LocalPlayer (copy)
    local UIHandler = p392:GetUIHandler();

    if UIHandler then
        UIHandler = UIHandler.Settings;
    end;

    if not UIHandler then
        return;
    end;

    UIHandler:Set("Helmet", LocalPlayer:GetAttribute("SettingHelmet") == "Hidden" and "Shown" or "Hidden");
end;

function u47.RefreshSets(p393) -- Line: 2277
    -- upvalues: ItemsData (copy), PassiveData (copy), u10 (copy), UI (copy), u2 (copy), KeywordTips (copy)
    local SetsList = p393.LoadoutPanel.SetsList;

    for _, child in SetsList:GetChildren() do
        if child.Name == "SetBlock" then
            child:Destroy();
        end;
    end;

    local v394 = {};

    for _, v in pairs(p393.Items) do
        local v395 = v.Equipped and (v.ItemId or ItemsData.NameToId and ItemsData.NameToId[v.Name]);

        if v395 then
            v395 = ItemsData[v395];
        end;

        if v395 and (v395.Passive_ and PassiveData[v395.Passive_]) then
            table.insert(v394, v395);
        end;
    end;

    table.sort(v394, function(p396, p397) -- Line: 2292
        -- upvalues: u10 (ref)
        local v398 = table.find(u10, p396.Category) or 99;
        local v399 = table.find(u10, p397.Category) or 99;

        if v398 == v399 then
            return p396.ItemName < p397.ItemName;
        end;

        return v398 < v399;
    end);

    for i, v in ipairs(v394) do
        if i > 2 then
            break;
        end;

        local u400 = UI.InvSetBlockTemplate:Clone();
        u400.Name = "SetBlock";
        u400.LayoutOrder = i;
        u400.Rule.Label.Text = string.upper(v.ItemName or "");
        u400.Rule.Label.TextColor3 = u2.GreenText;
        p393:FillSetPieces(u400.Pieces, {
            Pieces = { v.Name }
        });
        local v401 = u400.Lines.LineTemplate:Clone();
        v401.Name = "Line";
        v401.Visible = true;
        v401.LayoutOrder = 1;
        v401.Text = p393:DescribeSetBonus({
            Passive = v.Passive_
        });
        v401.TextColor3 = u2.GreenText;
        v401.Parent = u400.Lines;
        KeywordTips.Bind(v401, {
            Anchor = u400
        });
        u400.Parent = SetsList;
        task.defer(function() -- Line: 2316
            -- upvalues: u400 (copy)
            local Rule = u400:FindFirstChild("Rule");

            if Rule then
                local v402 = 17 + Rule.Label.TextBounds.X + 10;
                Rule.Line.Position = UDim2.new(0, v402, 0.5, 0);
                Rule.Line.Size = UDim2.new(1, -v402, 0, 2);
            end;
        end);
    end;

    SetsList.Empty.Visible = #v394 == 0;
end;

function u47.GetEquippedInSlot(p403, p404, p405) -- Line: 2328
    for _, v in pairs(p403.Items) do
        if v ~= p405 and (v.Equipped and v.Category == p404) then
            return v;
        end;
    end;
end;

function u47.FindEquippedItemByCategory(p406, p407) -- Line: 2336
    if type(p407) ~= "string" then
        return;
    end;

    for _, v in pairs(p406.Items) do
        if v.Equipped and v.Category == p407 then
            return v;
        end;
    end;
end;

function u47.FindItemByName(p408, p409) -- Line: 2345
    if type(p409) == "string" then
        for _, v in pairs(p408.Items) do
            if v.Name == p409 then
                return v;
            end;
        end;

        return p409;
    end;
end;

function u47.FindItemByInstance(p410, p411) -- Line: 2355
    if p411 then
        p411 = p410.Items[p411];
    end;

    return p411;
end;

function u47.PrefixSources(p412, p413, p414) -- Line: 2360
    -- upvalues: WeaponData (copy), TemperData (copy), PrefixData (copy)
    local v415 = p413 and type(p413.Stats_) == "table" and (p413.Stats_ or {}) or {};
    local v416 = p413 and p413.Weapon_ and WeaponData[p413.Weapon_];
    local v417 = v416 and v416.Stats or nil;

    if p414 and p414.Tempered then
        v415 = TemperData.Scale(v415);

        if v417 then
            v417 = TemperData.Scale(v417);
        end;
    end;

    return PrefixData.Sources(v415, v417);
end;

function u47.GetPreviewStats(p418, p419, p420) -- Line: 2371
    -- upvalues: WeaponData (copy), AwakenData (copy), TemperData (copy)
    local v421 = {};
    local v422 = p419 and p419.Weapon_ and WeaponData[p419.Weapon_];

    if v422 then
        local v423;

        if p420 then
            v423 = p420.Awakened;
        else
            v423 = p420;
        end;

        local v424;

        if p420 then
            v424 = p420.Tempered;
        else
            v424 = p420;
        end;

        v421.BaseDamage = v422.BaseDamage;

        for i, v in pairs(v422.Stats or {}) do
            local v425;

            if v423 then
                v425 = AwakenData.ScaleValue(i, v) or v;
            else
                v425 = v;
            end;

            if v424 then
                v425 = TemperData.ScaleValue(i, v425);
            end;

            v421[i] = (v421[i] or 0) + v425;
        end;
    end;

    local v426 = p420 and (p420.STATS_Stats and p420.GetStats) and p420:GetStats();

    for i, v in pairs(v426 or (p419 and p419.Stats_ or {})) do
        if type(v) == "number" then
            v421[i] = (v421[i] or 0) + v;
        end;
    end;

    return v421;
end;

function u47.FormatStatLine(p427, p428, p429, p430) -- Line: 2395
    -- upvalues: StatData (copy)
    local v431 = math.round(p429 * 100) / 100;
    local v432 = tostring(v431);

    if p429 > 0 then
        v432 = "+" .. v432;
    end;

    local v433 = v432 .. ((p428 == "BaseDamage" and true or StatData.Flat[p428] == true) and "" or "%");

    if p430 then
        return `{v433} {p428 == "BaseDamage" and "Base Damage" or (p428 == "InitiativeBonus" and "Initiative" or (StatData.Stats[p428] or string.gsub(p428, "(%l)(%u)", "%1 %2")))}`;
    end;

    return `<font color="#facc15">{v433}</font> {p428 == "BaseDamage" and "Base Damage" or (p428 == "InitiativeBonus" and "Initiative" or (StatData.Stats[p428] or string.gsub(p428, "(%l)(%u)", "%1 %2")))}`;
end;

function u47.SortStatKeys(p434, p435) -- Line: 2403
    local v436 = {};

    for i in pairs(p435) do
        table.insert(v436, i);
    end;

    table.sort(v436, function(p437, p438) -- Line: 2408
        if p437 == "BaseDamage" then
            return true;
        end;

        if p438 == "BaseDamage" then
            return false;
        end;

        return p437 < p438;
    end);

    return v436;
end;

function u47.GetComparison(p439, p440, p441) -- Line: 2416
    -- upvalues: u11 (copy), ItemsData (copy), u4 (copy)
    if not (p440 and p440.IsEquipment) then
        return nil;
    end;

    if p441 and p441.Equipped then
        return nil;
    end;

    local Category = p440.Category;
    local v442 = nil;

    if u11[Category] then
        local v443 = 0;

        for _, v in pairs(p439.Items) do
            if v.Equipped and v.Category == Category then
                v443 = v443 + 1;
                v442 = v442 or v;
            end;
        end;

        if v443 < u11[Category] then
            v442 = nil;
        end;
    else
        v442 = p439:GetEquippedInSlot(Category, p441);
    end;

    local v444;

    if v442 then
        v444 = ItemsData[v442.ItemId];
    else
        v444 = v442;
    end;

    local PreviewStats = p439:GetPreviewStats(p440, p441);
    local v445 = v444 and (p439:GetPreviewStats(v444, v442) or {}) or {};
    local v446 = {};

    for i in pairs(PreviewStats) do
        v446[i] = true;
    end;

    for i in pairs(v445) do
        v446[i] = true;
    end;

    local v447 = {};

    for i in pairs(v446) do
        local v448 = math.round(((PreviewStats[i] or 0) - (v445[i] or 0)) * 100) / 100;

        if v448 ~= 0 then
            v447[i] = v448;
        end;
    end;

    return {
        Current = v442,
        CurrentData = v444,
        Stats = PreviewStats,
        CurrentStats = v445,
        Deltas = v447,
        Label = v444 and `VS {string.upper(v444.ItemName or "")}` or (u11[Category] and `EMPTY {u4[Category]} SLOT` or "EMPTY SLOT")
    };
end;

function u47.GetCharacterStat(p449, p450) -- Line: 2458
    -- upvalues: u36 (ref), LocalPlayer (copy)
    local v451 = u36 and u36.Character or LocalPlayer.Character;

    return v451 and (v451:GetAttribute(p450) or 0) or 0;
end;

function u47.ShowFloatingText(p452, p453, p454) -- Line: 2464
    -- upvalues: UserInputService (copy), TweenService (copy)
    local v455 = p452.MainUI and p452.MainUI:FindFirstChild("FloatingText");

    if not v455 then
        return;
    end;

    local u456 = v455:Clone();
    u456.Name = "FloatingTextActive";
    u456.Text = p453;

    if p454 then
        u456.TextColor3 = p454;
    end;

    local MouseLocation = UserInputService:GetMouseLocation();
    u456.Position = UDim2.fromOffset(MouseLocation.X, MouseLocation.Y - 10);
    u456.Visible = true;
    u456.ZIndex = 200;
    u456.Parent = p452.MainUI;
    local v457 = TweenService:Create(u456, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 1,
        TextStrokeTransparency = 1,
        Position = u456.Position - UDim2.fromOffset(0, 36)
    });
    v457:Play();
    v457.Completed:Connect(function() -- Line: 2483
        -- upvalues: u456 (copy)
        u456:Destroy();
    end);
end;

function u47.GetJunkValue(p458) -- Line: 2488
    -- upvalues: VendorsData (copy)
    local ActiveMerchant = p458:GetActiveMerchant();
    local v459 = 0;

    for _, v in pairs(p458.Items) do
        if p458:IsJunk(v) and not v.Equipped then
            local SellPrice = VendorsData.GetSellPrice(ActiveMerchant or "Merchant", v.ItemId);

            if SellPrice then
                v459 = v459 + SellPrice * (v.Quantity or 1);
            end;
        end;
    end;

    return v459;
end;

function u47.SellItem(p460, p461, p462, p463) -- Line: 2502
    -- upvalues: ReplicatedStorage (copy), AmbienceHandler (copy), u2 (copy)
    local ActiveMerchant = p460:GetActiveMerchant();

    if not (ActiveMerchant and (p461 and (p461.Instance and not p461.Busy))) then
        return false;
    end;

    p461.Busy = true;
    local v464, v465 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer(ActiveMerchant, p461.Instance, "sell", p462 or 1, p461.ForMerc);

    if p461.Instance then
        p461.Busy = nil;
    end;

    if not p463 then
        if v464 then
            AmbienceHandler:PlaySound("CurrencyAdded", true);
            p460:ShowFloatingText(`+{v465 or 0}G`, u2.Gold);
        else
            AmbienceHandler:PlaySound("FailError", true);
        end;

        p460:RefreshGold();
    end;

    return v464, v465;
end;

function u47.SellJunk(p466) -- Line: 2522
    -- upvalues: AmbienceHandler (copy), u2 (copy)
    local v467 = {};

    for _, v in pairs(p466.Items) do
        if p466:IsJunk(v) and (not v.Equipped and v.Instance) then
            table.insert(v467, v);
        end;
    end;

    if #v467 == 0 then
        if not p466.Bag.SellJunk:GetAttribute("Disabled") then
            p466.Fx:Play("Denied");
        end;

        return;
    end;

    local v468 = 0;
    local v469 = false;

    for _, v in ipairs(v467) do
        local v470, v471 = p466:SellItem(v, v.Quantity or 1, true);

        if v470 then
            v468 = v468 + (v471 or 0);
            v469 = true;
        end;
    end;

    if v469 then
        AmbienceHandler:PlaySound("CurrencyAdded", true);
        p466:ShowFloatingText(`+{v468}G`, u2.Gold);
    else
        AmbienceHandler:PlaySound("FailError", true);
    end;

    p466:RefreshGold();
    p466:RefreshBag();
    p466:RefreshTrader();
end;

function u47.Greedy(p472) -- Line: 2554
    -- upvalues: u2 (copy)
    if not game:GetService("Players").LocalPlayer:GetAttribute("Greedy") then
        return false;
    end;

    p472.Fx:Play("Denied");
    p472:ShowFloatingText("The ring won\'t let go", u2.RedText);

    return true;
end;

function u47.StashItem(p473, p474, p475) -- Line: 2563
    -- upvalues: ReplicatedStorage (copy), AmbienceHandler (copy)
    if p473:Greedy() then
        return false;
    end;

    if not (p474 and (p474.Instance and not p474.Busy)) then
        return false;
    end;

    p474.Busy = true;
    local v476 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer("Stash", p474.Instance, "send", p475 or 1);

    if p474.Instance then
        p474.Busy = nil;
    end;

    AmbienceHandler:PlaySound(v476 and "ToolMove" or "FailError", true);

    return v476;
end;

function u47.RetrieveItem(p477, p478, p479) -- Line: 2575
    -- upvalues: ReplicatedStorage (copy), AmbienceHandler (copy)
    if p477:Greedy() then
        return false;
    end;

    if not (p478 and (p478.Instance and not p478.Busy)) then
        return false;
    end;

    p478.Busy = true;
    local v480 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer("Stash", p478.Instance, "retrieve", p479);

    if p478.Instance then
        p478.Busy = nil;
    end;

    AmbienceHandler:PlaySound(v480 and "ToolMove" or "FailError", true);

    return v480;
end;

function u47.MoveStashGold(p481, p482) -- Line: 2587
    -- upvalues: u2 (copy), ReplicatedStorage (copy), AmbienceHandler (copy)
    if p481:Greedy() then
        return;
    end;

    local Amount = p481.Side.Stash.GoldRow.Input.Amount;
    local v483 = tonumber(Amount.Text);

    if not (v483 and (v483 > 0 and v483 % 1 == 0)) then
        p481.Fx:Play("Denied");
        p481:ShowFloatingText("Enter a whole amount", u2.RedText);

        return;
    end;

    local Stash = p481.Vendors.Stash;
    local v484 = p482 and p481:GetGoldItem();

    if v484 then
        Stash = v484;
    elseif Stash then
        Stash = p481:GetGoldItem(Stash.Items);
    end;

    if not (Stash and Stash.Instance) then
        p481.Fx:Play("Denied");

        return;
    end;

    local v485 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer("Stash", Stash.Instance, p482 and "send" or "retrieve", v483);
    AmbienceHandler:PlaySound(v485 and (p482 and "CurrencyRemoved" or "CurrencyAdded") or "FailError", true);

    if v485 then
        Amount.Text = "";
    end;

    p481:RefreshGold();
end;

function u47.BuybackItem(p486, p487, p488) -- Line: 2610
    -- upvalues: ReplicatedStorage (copy), AmbienceHandler (copy), u2 (copy)
    local v489, v490 = ReplicatedStorage.Remotes.ItemRequest:InvokeServer(p487, nil, "buyback", p488, p486:ForMerc());

    if v489 then
        AmbienceHandler:PlaySound("CurrencyRemoved", true);
        p486:ShowFloatingText(`-{v490 or 0}G`, u2.RedText);
    else
        AmbienceHandler:PlaySound("FailError", true);
    end;

    p486:RefreshGold();
end;

function u47.GetRecipeForPattern(p491, p492) -- Line: 2621
    -- upvalues: ItemsData (copy)
    for i, v in ItemsData do
        if type(i) == "number" and v.RecipeItemId == p492 then
            return i, v;
        end;
    end;
end;

function u47.IsRecipeLocked(p493, p494) -- Line: 2629
    local Crafting = p493.Vendors.Crafting;

    for _, v in pairs(Crafting and Crafting.Items or {}) do
        if v.ItemId == p494 then
            return v.CraftLock == true;
        end;
    end;

    return true;
end;

function u47.IsMyCombatTurn(p495) -- Line: 2639
    -- upvalues: ReplicatedStorage (copy), LocalPlayer (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v496;

    if GameFolder == nil then
        v496 = false;
    else
        v496 = GameFolder:GetAttribute("TurnPlayer") == LocalPlayer.Name;
    end;

    return v496;
end;

function u47.QueuingItems(p497) -- Line: 2645
    local v498 = not p497:IsMyCombatTurn();

    if v498 then
        if p497.CanQueueItem == nil then
            v498 = false;
        else
            v498 = p497.CanQueueItem() == true;
        end;
    end;

    return v498;
end;

function u47.CanUseCombatNow(p499) -- Line: 2649
    return p499:IsMyCombatTurn() or p499:QueuingItems();
end;

function u47.UseLabel(p500) -- Line: 2653
    return p500:QueuingItems() and "QUEUE" or "USE";
end;

local u501 = {
    HealingDraught = true,
    WitchrootDraught = true
};

function u47.CampDrinkable(p502, p503) -- Line: 2659
    -- upvalues: u501 (copy)
    local v504;

    if p503 == nil or u501[p503.CombatAction_ or ""] ~= true then
        v504 = false;
    else
        v504 = p502:GetState() == "Camp";
    end;

    return v504;
end;

function u47.CampDrink(p505, p506) -- Line: 2663
    -- upvalues: ReplicatedStorage (copy), AmbienceHandler (copy), u2 (copy)
    if p505.CampDrinking then
        return false;
    end;

    p505.CampDrinking = true;
    local v507 = nil;

    for _, child in ipairs(ReplicatedStorage.Remotes:GetChildren()) do
        if child.Name == "RequestPlayer" and child:IsA("RemoteFunction") then
            v507 = child;
            break;
        end;
    end;

    local v508, v509;

    if v507 then
        v508, v509 = v507:InvokeServer("CampDrink", p506.Instance);
    else
        v508 = false;
        v509 = nil;
    end;

    p505.CampDrinking = nil;

    if v508 then
        AmbienceHandler:PlaySound("EquipItem", true);
        p505:Close();

        return v508, v509;
    end;

    AmbienceHandler:PlaySound("FailError", true);

    if type(v509) == "string" then
        p505:ShowFloatingText(v509, u2.RedText);
    end;

    return v508, v509;
end;

function u47.UseCombatItem(p510, p511) -- Line: 2690
    -- upvalues: ItemsData (copy), ReplicatedStorage (copy), AmbienceHandler (copy)
    if p510.UsingCombatItem then
        return false;
    end;

    local v512 = ItemsData[p511.ItemId];
    local v513 = v512 and v512.CombatAction_ and require(ReplicatedStorage.Data.ActionData)[v512.CombatAction_];

    if v513 and (v513.ItemTarget and p510.BeginItemTarget) then
        p510:Close();

        return p510.BeginItemTarget(p511.Instance, v512.CombatAction_, v512.Name);
    end;

    if p510:QueuingItems() and p510.SubmitItem then
        p510:Close();
        local SubmitItem = p510.SubmitItem;
        local v514 = {
            User = "Player",
            SelectionType = "Item",
            Selection = p511.Instance
        };

        if v512 then
            v512 = v512.Name;
        end;

        v514.ItemName = v512;

        return SubmitItem(v514);
    end;

    p510.UsingCombatItem = true;
    p510:Close();
    local v515 = nil;

    for _, child in ipairs(ReplicatedStorage.Remotes:GetChildren()) do
        if child.Name == "RequestPlayer" and child:IsA("RemoteFunction") then
            v515 = child;
            break;
        end;
    end;

    if v515 then
        v515 = v515:InvokeServer("RequestSelection", {
            User = "Player",
            SelectionType = "Item",
            Selection = p511.Instance
        });
    end;

    p510.UsingCombatItem = nil;

    if not v515 then
        AmbienceHandler:PlaySound("FailError", true);
    end;

    return v515;
end;

function u47.ItemContext(p516, p517) -- Line: 2720
    if p517.SlotProxy then
        return "Slot";
    end;

    local v518 = p517.VendorName and p516.Vendors[p517.VendorName];

    return v518 and (p517.VendorName == "Stash" and "Stash" or (v518.IsMerchant and "Trader" or "Vendor")) or "Bag";
end;

function u47.GetPrimaryAction(u519, u520) -- Line: 2731
    -- upvalues: u36 (ref), ItemsData (copy), VendorsData (copy), usableBy (copy), AwakenData (copy)
    local v521 = u519:ItemContext(u520);

    if u36 then
        return u519:MercPrimaryAction(u520, v521);
    end;

    if u519.LockMode and (v521 == "Bag" and u520.ClassName ~= "Gold") then
        return u520.Kept and "UNLOCK" or "LOCK", function() -- Line: 2737
            -- upvalues: u519 (copy), u520 (copy)
            return u519:ToggleKeep(u520);
        end;
    end;

    if (v521 == "Bag" or v521 == "Slot") and (u519:ReforgeActive() and u519:CanReforge(u520)) then
        return "PLACE", function() -- Line: 2740
            -- upvalues: u519 (copy), u520 (copy)
            return u519:PlaceOnStone(u520);
        end;
    end;

    if (v521 == "Bag" or v521 == "Slot") and (u519:AwakenActive() and u519:CanAwaken(u520)) then
        return "PLACE", function() -- Line: 2743
            -- upvalues: u519 (copy), u520 (copy)
            return u519:PlaceOnRoot(u520);
        end;
    end;

    if v521 == "Stash" then
        return "TAKE", function() -- Line: 2746
            -- upvalues: u519 (copy), u520 (copy)
            return u519:RetrieveItem(u520);
        end;
    end;

    if v521 == "Trader" then
        return "BUY", function() -- Line: 2748
            -- upvalues: u520 (copy)
            local v522 = u520.Buy and u520:Buy();

            return v522;
        end;
    end;

    if v521 ~= "Bag" then
        return nil;
    end;

    local v523 = ItemsData[u520.ItemId];

    if u519.Page == "Trader" and (u519:GetActiveMerchant() and not (u520.Equipped or (u520.Kept or not VendorsData.GetSellPrice(u519:GetActiveMerchant(), u520.ItemId)))) then
        return "SELL", function() -- Line: 2756
            -- upvalues: u519 (copy), u520 (copy)
            return u519:SellItem(u520, 1);
        end;
    end;

    if u519.Page == "Stash" and (u519:IsPageOpen("Stash") and not (u520.Equipped or u520.Kept)) then
        return "STASH", function() -- Line: 2760
            -- upvalues: u519 (copy), u520 (copy)
            return u519:StashItem(u520, 1);
        end;
    end;

    if v523 and (v523.IsEquipment and (v523.CombatAction_ and (u520.Equipped and u519:CanUseCombatNow()))) then
        return u519:UseLabel(), function() -- Line: 2763
            -- upvalues: u519 (copy), u520 (copy)
            return u519:UseCombatItem(u520);
        end;
    end;

    if v523 and v523.IsEquipment then
        if not usableBy(v523) then
            return nil;
        end;

        if u519:IsGearLocked() then
            return nil;
        end;

        return u520.Equipped and "UNEQUIP" or "EQUIP", function() -- Line: 2768
            -- upvalues: u519 (copy), u520 (copy)
            return u519:TryEquip(u520);
        end;
    end;

    if v523 and (v523.ItemId == AwakenData.CoreId and (u519:GetState() == "Camp" and v521 == "Bag")) then
        return "AWAKEN", function() -- Line: 2771
            -- upvalues: u519 (copy)
            return u519:OpenAwaken();
        end;
    end;

    if v523 and (v523.Meal_ and u519:GetState() == "Camp") then
        return "EAT", function() -- Line: 2774
            -- upvalues: u519 (copy), u520 (copy)
            return u519:EatMeal(u520);
        end;
    end;

    if v523 and (v523.CombatAction_ and u519:CanUseCombatNow()) then
        return u519:UseLabel(), function() -- Line: 2777
            -- upvalues: u519 (copy), u520 (copy)
            return u519:UseCombatItem(u520);
        end;
    end;

    if u519:CampDrinkable(v523) and v521 == "Bag" then
        return "DRINK", function() -- Line: 2780
            -- upvalues: u519 (copy), u520 (copy)
            return u519:CampDrink(u520);
        end;
    end;

    if u519:GetRecipeForPattern(u520.ItemId) and u519:IsPageOpen("Craft") then
        return "LEARN", function() -- Line: 2783
            -- upvalues: u520 (copy)
            return u520:Learn();
        end;
    end;

    return nil;
end;

function u47.PrimaryAction(p524, p525) -- Line: 2788
    -- upvalues: ItemsData (copy), InputMode (copy), u2 (copy)
    local _, v526 = p524:GetPrimaryAction(p525);

    if v526 then
        p524:CloseItemActions();
        local v527 = v526();
        p524:RefreshCardFor(p525);

        return v527;
    end;

    local v528 = ItemsData[p525.ItemId];

    if v528 and (v528.IsEquipment and (p524:ItemContext(p525) == "Bag" and p524:IsGearLocked())) then
        return p524:TryEquip(p525);
    end;

    if p525.Kept and (p524.Page == "Trader" or p524.Page == "Stash") then
        p524:ShowFloatingText(InputMode.IsGamepad() and "Locked · unlock it from its actions" or "Locked · press L to unlock", u2.Muted);
    end;

    p524.Fx:Play("Denied");

    return false;
end;

function u47.RefreshCardFor(p529, p530) -- Line: 2807
    if p529.CardItem ~= p530 then
        return;
    end;

    local ItemFrame = p530.ItemFrame;

    if p529.HoveredItem == p530 and (ItemFrame and (ItemFrame.Parent and (ItemFrame.Visible and (p530.Quantity or 1) > 0))) then
        p529:ShowCard(p530, ItemFrame, {
            Silent = true,
            Context = p529:ItemContext(p530)
        });

        return;
    end;

    p529:HideCard();
end;

function u47.PressItem(p531, p532, p533) -- Line: 2817
    if p533 then
        p533 = p533.UserInputType == Enum.UserInputType.Touch;
    end;

    if p533 and p531.CardItem ~= p532 then
        p531:HoverItem(p532, true);

        return;
    end;

    if p533 and (#p531:GetItemActions(p532) > 0 and not (p532.VendorName or p532.SlotProxy)) then
        p531:OpenItemActions(p532);

        return;
    end;

    p531:PrimaryAction(p532);
end;

function u47.HoverItem(p534, p535, p536) -- Line: 2830
    -- upvalues: TweenInfo_new_ret (copy), TweenService (copy), u2 (copy), Color3_new_ret (copy)
    if not (p535.ItemFrame and p534.InventoryUI.Visible) then
        return;
    end;

    if p534.ActionsItem then
        return;
    end;

    p534.HoveredItem = p535;
    local ItemFrame = p535.ItemFrame;
    TweenService:Create(ItemFrame.Halo, TweenInfo_new_ret, {
        ImageTransparency = 0.72
    }):Play();
    TweenService:Create(ItemFrame.Socket, TweenInfo_new_ret, {
        ImageColor3 = u2.Bone:Lerp(Color3_new_ret, 0.35)
    }):Play();
    TweenService:Create(ItemFrame.FXScale, TweenInfo_new_ret, {
        Scale = 1.06
    }):Play();
    p534.Fx:Play("Hover");
    p534:ShowCard(p535, ItemFrame, {
        Context = p534:ItemContext(p535)
    });

    if p534.Page == "Character" then
        p534:RefreshLedger(p535);
    end;
end;

function u47.UnhoverItem(p537, p538) -- Line: 2845
    -- upvalues: TweenInfo_new_ret (copy), TweenService (copy), u2 (copy)
    if p537.HoveredItem ~= p538 then
        return;
    end;

    p537.HoveredItem = nil;
    local ItemFrame = p538.ItemFrame;

    if ItemFrame then
        TweenService:Create(ItemFrame.Halo, TweenInfo_new_ret, {
            ImageTransparency = 1
        }):Play();
        TweenService:Create(ItemFrame.Socket, TweenInfo_new_ret, {
            ImageColor3 = p537:OnStone(p538) and u2.Stone or u2.Bone
        }):Play();
        TweenService:Create(ItemFrame.FXScale, TweenInfo_new_ret, {
            Scale = 1
        }):Play();
    end;

    if p537.CardItem == p538 then
        p537:HideCard();
    end;

    if p537.Page == "Character" then
        p537:RefreshLedger();
    end;
end;

function u47.TogglePreviewUI(p539, p540) -- Line: 2862
    if not p540 then
        p539:HideCard();
    end;
end;

function u47.HideCard(p541) -- Line: 2868
    -- upvalues: script_CardHeader (copy)
    p541.CardItem = nil;
    p541.CardAnchor = nil;
    p541.CardToken = (p541.CardToken or 0) + 1;

    if p541.Card then
        p541.Card.Visible = false;
        script_CardHeader.Stop(p541.Card);
    end;

    if p541.WornCard then
        p541.WornCard.Visible = false;
        script_CardHeader.Stop(p541.WornCard);
    end;
end;

function u47.StageSpace(p542, p543) -- Line: 2882
    local v544 = p542.StageScale or 1;

    return (p543.AbsolutePosition - p542.Stage.AbsolutePosition) / v544, p543.AbsoluteSize / v544;
end;

function u47.ShowCard(u545, p546, u547, p548) -- Line: 2890
    -- upvalues: ItemsData (copy), script_CardHeader (copy)
    local v549 = p548 or {};
    local v550 = ItemsData[p546.GetPreviewId and p546:GetPreviewId() or p546.ItemId];

    if not v550 then
        return;
    end;

    u545.CardItem = p546;
    u545.CardAnchor = u547;
    u545.CardToken = (u545.CardToken or 0) + 1;
    local CardToken = u545.CardToken;
    local Card = u545.Card;
    local v551;

    if p546.SlotProxy then
        v551 = getmetatable(p546).__index or p546;
    else
        v551 = p546;
    end;

    local v552 = u545:FillCardBody(Card.Body, v550, {
        Hover = true,
        Item = v551,
        Context = v549.Context or "Bag",
        Quantity = p546.Quantity,
        Equipped = p546.Equipped
    });
    u545:PaintCard(Card, v550, v551);
    Card.Visible = true;
    Card.Position = UDim2.fromOffset(-2000, 0);
    local WornCard = u545.WornCard;
    local v553 = v552 and v552.Comparison and v552.Comparison.Current;
    local v554;

    if v553 then
        v554 = ItemsData[v553.ItemId];
    else
        v554 = v553;
    end;

    if WornCard and (v553 and v554) then
        u545:FillCardBody(WornCard.Body, v554, {
            Context = "Worn",
            Equipped = true,
            Hover = true,
            Item = v553,
            Quantity = v553.Quantity,
            Keys = v552.Keys
        });
        u545:PaintCard(WornCard, v554, v553);
        WornCard.Visible = true;
        WornCard.Position = UDim2.fromOffset(-2000, 0);
    elseif WornCard then
        WornCard.Visible = false;
        script_CardHeader.Stop(WornCard);
    end;

    task.defer(function() -- Line: 2929
        -- upvalues: u545 (copy), CardToken (copy), Card (copy), u547 (copy), WornCard (copy)
        if u545.CardToken ~= CardToken then
            return;
        end;

        local v555 = u545.StageScale or 1;
        local v556 = Card.Body.AbsoluteSize.Y / v555 + 44;
        Card.Size = UDim2.fromOffset(404, v556);
        local v557, v558 = u545:StageSpace(u547);
        local v559 = v557.X + v558.X + 18;
        local v560;

        if v559 + 404 > 1904 or u545.Page == "Reforge" and (u547 ~= u545.Side.Reforge.Cell and v557.X - 422 >= 12) then
            v559 = v557.X - 404 - 18;
            v560 = true;
        else
            v560 = false;
        end;

        local v561 = WornCard and (WornCard.Visible and WornCard.Body.AbsoluteSize.Y / v555 + 44) or 0;
        local v562 = v557.Y - 60;
        local v563 = 1068 - math.max(v556, v561);
        local math_max_ret = math.max(12, v563);
        local math_clamp_ret = math.clamp(v562, 12, math_max_ret);
        Card.Position = UDim2.fromOffset(v559, math_clamp_ret);

        if WornCard and WornCard.Visible then
            WornCard.Size = UDim2.fromOffset(404, v561);
            local v564 = v560 and v559 - 404 - 14 or v559 + 404 + 14;

            if v564 < 12 or v564 + 404 > 1904 then
                v564 = v560 and v557.X + v558.X + 18 or v557.X - 404 - 18;
            end;

            WornCard.Position = UDim2.fromOffset(v564, math_clamp_ret);
        end;
    end);
end;

function u47.PaintCard(p565, p566, p567, p568) -- Line: 2955
    -- upvalues: TemperData (copy), Rarities (copy), Color3_new_ret (copy), script_CardHeader (copy)
    local v569;

    if p568 then
        v569 = p568.Tempered;
    else
        v569 = p568;
    end;

    local v570 = Rarities[TemperData.Tier(p567, v569) or 1] or Rarities[1];
    p566.Band.BackgroundColor3 = v570.Color;
    p566.TopLine.BackgroundColor3 = v570.Color:Lerp(Color3_new_ret, 0.2);
    script_CardHeader.Apply(p566, p567, p568, v570.Color);
end;

function u47.AddChip(p571, p572, p573, p574, p575, p576) -- Line: 2962
    -- upvalues: UI (copy), u2 (copy)
    local v577 = UI.InvChipTemplate:Clone();
    v577.Name = "Chip";
    v577.Label.Text = p573;
    v577.Label.TextColor3 = p574 or u2.Body;
    v577.Well.ImageColor3 = p575 or u2.Bone;
    v577.LayoutOrder = p576 or 1;

    for _, descendant in v577:GetDescendants() do
        if descendant:IsA("GuiObject") then
            descendant.ZIndex = p572.ZIndex + (descendant.Name == "Well" and 0 or 1);
        end;
    end;

    v577.ZIndex = p572.ZIndex;
    v577.Parent = p572;

    return v577;
end;

function u47.CountOwned(p578, p579) -- Line: 2979
    local v580 = 0;
    local v581 = 0;

    for _, v in pairs(p578.Items) do
        if v.ItemId == p579 and not v.Equipped then
            v580 = v580 + (v.Quantity or 1);
        end;
    end;

    local v582 = not game:GetService("Players").LocalPlayer:GetAttribute("Greedy") and p578.Vendors.Stash;

    for _, v in pairs(v582 and v582.Items or {}) do
        if v.ItemId == p579 then
            v581 = v581 + (v.Quantity or 1);
        end;
    end;

    return v580 + v581, v580, v581;
end;

function u47.HeldIds(p583) -- Line: 2995
    local v584 = {};

    for _, v in pairs(p583.Items) do
        if v.ItemId then
            v584[v.ItemId] = true;
        end;
    end;

    local Stash = p583.Vendors.Stash;

    for _, v in pairs(Stash and Stash.Items or {}) do
        if v.ItemId then
            v584[v.ItemId] = true;
        end;
    end;

    return v584;
end;

function u47.RecipeRevealed(p585, p586, p587, p588) -- Line: 3011
    -- upvalues: ItemsData (copy)
    if p585:IsPinned(p586) then
        return true;
    end;

    if p587 then
        p587 = p587.Reveal_;
    end;

    if p587 then
        local v589 = ItemsData.NameToId[p587];
        local v590;

        if v589 == nil then
            v590 = false;
        else
            v590 = p588[v589] == true;
        end;

        return v590;
    end;

    if p586.RecipeItemId and (p588[p586.RecipeItemId] or p586.CraftLock == false) then
        return true;
    end;

    for _, v in p586:GetIngredients() do
        if v.ItemId ~= 1 and p588[v.ItemId] then
            return true;
        end;
    end;

    return false;
end;

function u47.GetRecipes(p591) -- Line: 3029
    -- upvalues: ItemsData (copy), LocalPlayer (copy)
    local Crafting = p591.Vendors.Crafting;
    local v592 = {};
    local v593 = workspace:GetAttribute("PracticeMode") == true;
    local v594;

    if v593 then
        v594 = nil;
    else
        v594 = p591:HeldIds() or nil;
    end;

    for _, v in pairs(Crafting and Crafting.Items or {}) do
        local v595 = v.ItemId and ItemsData[v.ItemId];
        local v596;

        if v595 then
            v596 = v595.Station_;
        else
            v596 = v595;
        end;

        if v.CraftItemId and (not v596 or (v593 or LocalPlayer:GetAttribute("Camp" .. v596))) and (not v594 or p591:RecipeRevealed(v, v595, v594)) then
            table.insert(v592, v);
        end;
    end;

    return v592;
end;

function u47.OpenMeals(p597) -- Line: 3044
    p597.CraftSlot = "Meals";
    p597:Open("Craft");

    if p597.RefreshCrafting then
        p597:RefreshCrafting();
    end;
end;

function u47.EatMeal(p598, p599) -- Line: 3052
    -- upvalues: ReplicatedStorage (copy), AmbienceHandler (copy)
    if p598.Eating then
        return false;
    end;

    p598.Eating = true;
    local v600 = nil;

    for _, child in ipairs(ReplicatedStorage.Remotes:GetChildren()) do
        if child.Name == "RequestPlayer" and child:IsA("RemoteFunction") then
            v600 = child;
            break;
        end;
    end;

    local v601, v602;

    if v600 then
        v601, v602 = v600:InvokeServer("EatMeal", p599.Instance);
    else
        v601 = false;
        v602 = nil;
    end;

    p598.Eating = nil;
    AmbienceHandler:PlaySound(v601 and "EquipItem" or "FailError", true);

    return v601, v602;
end;

function u47.RecipeState(p603, p604) -- Line: 3071
    -- upvalues: ItemsData (copy), usableBy (copy), u36 (ref), LocalPlayer (copy)
    local ResultData = p604:GetResultData();
    local Ingredients = p604:GetIngredients();
    local v605 = workspace:GetAttribute("PracticeMode") == true;
    local v606 = 0;
    local v607 = {};

    for _, v in ipairs(Ingredients) do
        local v608 = p603:CountOwned(v.ItemId);
        v606 = v606 + (v605 and 0 or math.max(v.Quantity - v608, 0));
        local v609 = {
            ItemId = v.ItemId,
            Need = v.Quantity
        };

        if v605 then
            v608 = math.max(v608, v.Quantity) or v608;
        end;

        v609.Have = v608;
        v609.Data = ItemsData[v.ItemId];
        table.insert(v607, v609);
    end;

    local v610 = usableBy(ResultData);
    local v611;

    if v605 then
        v611 = v605;
    else
        local v612 = u36 and u36.Character or LocalPlayer.Character;
        v611 = (p604.Level or 0) <= (v612 and v612:GetAttribute("Level") or 1);
    end;

    local v613 = v610 and (p604.CraftLock and not v605 and "Pattern" or (v611 and (ResultData and (ResultData.Meal_ and p603:CountOwned(ResultData.ItemId) >= (ResultData.QuantityLimit or 1)) and "Carried" or (v606 > 0 and "Short" or "Ready")) or "Level")) or "Class";

    return {
        Recipe = p604,
        Result = ResultData,
        Parts = v607,
        Short = v606,
        Status = v613,
        Mine = v610,
        Ready = v613 == "Ready"
    };
end;

function u47.GetRecipeStates(p614) -- Line: 3110
    local v615 = {};
    local v616 = 0;

    for _, v in p614:GetRecipes() do
        local v617 = p614:RecipeState(v);
        table.insert(v615, v617);

        if v617.Ready then
            v616 = v616 + 1;
        end;
    end;

    return {
        List = v615,
        Ready = v616
    };
end;

function u47.FindRecipeFor(p618, p619) -- Line: 3123
    for _, v in p618:GetRecipes() do
        if v.CraftItemId == p619 then
            return v;
        end;
    end;
end;

function u47.PassiveIcon(p620, p621) -- Line: 3131
    -- upvalues: PassiveData (copy), EffectData (copy)
    local v622 = PassiveData[p621];

    if v622 and (type(v622.Icon) == "string" and v622.Icon ~= "") then
        return v622.Icon, false;
    end;

    local success, result = pcall(PassiveData.FormatDescription, p621);
    local v623 = success and result and result or (v622 and v622.Description or "");

    for _, v in { "Poison", "Bleed", "Rot", "Weakness", "Vulnerable", "Chilled", "Frenzy", "Guard", "Stealth" } do
        if string.find(v623, v) then
            local success2, result2 = pcall(EffectData.Get, v);

            if success2 and (result2 and result2.Icon) then
                return "rbxassetid://" .. result2.Icon, false;
            end;
        end;
    end;

    return "rbxassetid://113829711181625", true;
end;

function u47.FillCardBody(u624, p625, p626, p627) -- Line: 3149
    -- upvalues: TemperData (copy), Rarities (copy), Color3_new_ret (copy), u3 (copy), ItemGlyphs (copy), paintArt (copy), paintCrest (copy), u6 (copy), clearChildren (copy), u4 (copy), WeaponData (copy), usableBy (copy), u2 (copy), PrefixData (copy), AwakenData (copy), DreadforgedData (copy), UI (copy), u5 (copy), StatData (copy), ReplicatedStorage (copy), PassiveData (copy), KeywordTips (copy), VowData (copy), SetData (copy), ItemsData (copy), LocalPlayer (copy), u36 (ref), VendorsData (copy), InputMode (copy)
    local v628 = p627 or {};
    local Item = v628.Item;
    local v629 = v628.Context or "Bag";
    local v630 = v628.Hover == true;
    local v631;

    if Item then
        v631 = Item.Tempered;
    else
        v631 = Item;
    end;

    local v632 = TemperData.Tier(p626, v631);
    local v633 = Rarities[v632 or 1] or Rarities[1];
    local v634 = v633.Color:Lerp(Color3_new_ret, 0.35);
    local v635 = p626.IsEquipment == true;
    local RecipeForPattern, v636 = u624:GetRecipeForPattern(p626.ItemId);
    local v637 = RecipeForPattern ~= nil;
    local v638;

    if p626.Category == "Materials" then
        v638 = not v637;
    else
        v638 = false;
    end;

    local v639 = v628.Quantity or 1;
    local ZIndex = p625.ZIndex;
    local Head = p625.Head;
    Head.Cell.Aura.ImageColor3 = v633.Color;
    Head.Cell.Rarity.ImageColor3 = v633.Color;
    local Glyph = Head.Cell.Glyph;
    local v640;

    if p626 then
        v640 = ItemGlyphs.For(p626);
    else
        v640 = u3.Material;
    end;

    Glyph.Image = v640;
    Head.Cell.Glyph.ImageColor3 = v634;
    paintArt(Head.Cell.Glyph, p626);
    Head.Tier.Visible = not v630;
    local v641 = p625.Parent and p625.Parent:FindFirstChild("Crest");

    if v641 then
        paintCrest(v641, v632, v633.Color);
    end;

    Head.Size = UDim2.new(1, 0, 0, v630 and 84 or 104);

    for i = 1, 5 do
        local v642 = Head.Tier["Pip" .. i];
        v642.Visible = i <= math.max(v632, 1);
        v642.ImageColor3 = v634;
        local _ = i;
    end;

    local Info = Head.Info;
    Info.ItemName.Text = u624:PrefixedName(Item, p626);
    Info.ItemName.TextColor3 = v634;
    Info.Rarity.Text = `{string.upper(v633.Name or "")}  ·  TIER {u6[v632] or tostring(v632)}`;
    Info.Rarity.TextColor3 = v633.Color:Lerp(Color3_new_ret, 0.5);
    clearChildren(Info.Chips);
    local u643 = 0;

    local function chip(p644, p645, p646) -- Line: 3188
        -- upvalues: u643 (ref), u624 (copy), Info (copy)
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, p644, p645, p646, u643);
    end;

    if v637 then
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, "PATTERN", nil, nil, u643);
    else
        local v647 = u4[p626.Category] or string.upper(p626.Category or "");
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, v647, nil, nil, u643);

        if p626.Kind_ then
            local string_upper_ret, v648, v649 = string.upper(p626.Kind_ or "");
            u643 = u643 + 1;
            u624:AddChip(Info.Chips, string_upper_ret, v648, v649, u643);
        end;
    end;

    local v650 = p626.Weapon_ and WeaponData[p626.Weapon_];

    if v650 then
        v650 = v650.WeaponType or v650.Type;
    end;

    if v650 then
        local string_upper_ret, v651, v652 = string.upper(v650 or "");
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, string_upper_ret, v651, v652, u643);
    end;

    if p626.Classes_ then
        local v653 = usableBy(p626);
        local table_concat_ret = table.concat(p626.Classes_, " / ");
        local v654 = string.upper(table_concat_ret or "") .. (v653 and "" or " ONLY");
        local v655 = v653 and u2.Body or Color3.fromRGB(244, 182, 174);
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, v654, v655, v653 and u2.Bone or u2.Red, u643);
    end;

    if v628.Equipped then
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, "WORN", u2.GreenText, u2.Green, u643);
    end;

    local v656 = Item and Item.Prefix and PrefixData.Find(Item.Category or p626.Category, Item.Prefix);

    if v656 then
        local v657 = PrefixData.Qualities[v656.Quality];
        local string_upper_ret = string.upper(v657.Name or "");
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, string_upper_ret, v657.Colour, v657.Well, u643);
    end;

    if Item and Item.Awakened then
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, "AWAKENED", AwakenData.Colour, AwakenData.Deep, u643);
    end;

    if Item and Item.Tempered then
        local Color3_fromRGB_ret = Color3.fromRGB(255, 207, 138);
        local Color3_fromRGB_ret2 = Color3.fromRGB(214, 120, 48);
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, "TEMPERED", Color3_fromRGB_ret, Color3_fromRGB_ret2, u643);
    end;

    if Item and Item.Rootgraft then
        local Color3_fromRGB_ret = Color3.fromRGB(176, 232, 250);
        local Color3_fromRGB_ret2 = Color3.fromRGB(40, 112, 168);
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, "ROOTGRAFTED", Color3_fromRGB_ret, Color3_fromRGB_ret2, u643);
    end;

    if Item and Item.Hungering then
        local Color3_fromRGB_ret = Color3.fromRGB(214, 176, 240);
        local Color3_fromRGB_ret2 = Color3.fromRGB(70, 40, 104);
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, "HUNGERING", Color3_fromRGB_ret, Color3_fromRGB_ret2, u643);
    end;

    if Item and (Item.DreadAffix and DreadforgedData.Affixes[Item.DreadAffix]) then
        local Color3_fromRGB_ret = Color3.fromRGB(214, 198, 255);
        local Color3_fromRGB_ret2 = Color3.fromRGB(132, 96, 236);
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, "DREADFORGED", Color3_fromRGB_ret, Color3_fromRGB_ret2, u643);
    end;

    if Item and u624:IsJunk(Item) then
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, "JUNK", u2.Muted, nil, u643);
    end;

    if v638 and (u624.PinNeeds and u624.PinNeeds[p626.ItemId]) then
        u643 = u643 + 1;
        u624:AddChip(Info.Chips, "PINNED", u2.GoldHot, u2.Amber, u643);
    end;

    local v658;

    if v639 > 1 then
        v658 = not v635;
    else
        v658 = false;
    end;

    Head.Qty.Visible = v658;
    Head.Qty.Text = `×{v639}`;
    Info.Size = UDim2.new(1, v658 and -170 or -100, 0, 0);
    local v659;

    if v635 and not (v628.Equipped or (v629 == "Slot" or (v629 == "Worn" or v629 == "Temper"))) then
        v659 = u624:GetComparison(p626, Item) or nil;
    else
        v659 = nil;
    end;

    local PreviewStats = u624:GetPreviewStats(p626, Item);
    local Hero = p625.Hero;
    Hero.Visible = PreviewStats.BaseDamage ~= nil;

    if Hero.Visible then
        Hero.Number.Text = tostring(PreviewStats.BaseDamage);
        local Glyph2 = Hero.Glyph;
        local v660;

        if p626 then
            v660 = ItemGlyphs.For(p626);
        else
            v660 = u3.Material;
        end;

        Glyph2.Image = v660;
        paintArt(Hero.Glyph, p626);
        local v661;

        if v659 then
            v661 = v659.CurrentStats.BaseDamage;
        else
            v661 = v659;
        end;

        local v662 = v661 and (PreviewStats.BaseDamage - v661 or 0) or 0;
        local v663;

        if v659 == nil or v661 == nil then
            v663 = false;
        else
            v663 = v662 ~= 0;
        end;

        Hero.Delta.Visible = v663;
        Hero.Delta.Text.Text = v662 > 0 and `+{v662}` or tostring(v662);
        Hero.Delta.Text.TextColor3 = v662 > 0 and u2.GreenText or u2.RedText;
        Hero.Delta.Well.ImageColor3 = v662 > 0 and u2.Green or u2.Red;
    end;

    local Stats = p625.Stats;
    local Rows = Stats.Rows;
    clearChildren(Rows);
    local v664 = {};

    for i in pairs(PreviewStats) do
        if i ~= "BaseDamage" then
            v664[i] = true;
        end;
    end;

    if v659 then
        for i in pairs(v659.CurrentStats) do
            if i ~= "BaseDamage" then
                v664[i] = true;
            end;
        end;
    end;

    local v665 = v628.Keys or u624:SortStatKeys(v664);

    for i, v in v665 do
        local u666 = UI.InvCardStatTemplate:Clone();
        u666.Name = v;
        u666.LayoutOrder = i;
        u666.IconWell.Glyph.Image = u3[u5[v] or "Star"];
        u666.Label.Text = v == "BaseDamage" and "Base Damage" or (v == "InitiativeBonus" and "Initiative" or (StatData.Stats[v] or string.gsub(v, "(%l)(%u)", "%1 %2")));
        local v667 = PreviewStats[v] ~= nil;
        local Value = u666.Right.Value;
        local v668;

        if v667 then
            local v669 = PreviewStats[v];
            local v670 = math.round(v669 * 100) / 100;
            local v671 = tostring(v670);

            if v669 > 0 then
                v671 = "+" .. v671;
            end;

            v668 = v671 .. ((v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%") or "—";
        else
            v668 = "—";
        end;

        Value.Text = v668;
        u666.Right.Value.TextColor3 = v667 and u2.Value or u2.Dim;
        u666.Label.TextColor3 = v667 and u2.Body or u2.Dim;
        local v672;

        if v659 then
            v672 = v659.Deltas[v];
        else
            v672 = v659;
        end;

        u666.Right.Delta.Visible = v672 ~= nil;

        if v672 then
            local Delta = u666.Right.Delta;
            local v673 = math.abs(v672) * 100;
            local v674 = math.round(v673) / 100;
            Delta.Text = (v672 > 0 and "▲ " or "▼ ") .. tostring(v674) .. ((v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%");
            u666.Right.Delta.TextColor3 = v672 > 0 and u2.GreenText or u2.RedText;
        end;

        if v630 then
            u666.Label.TextSize = 20;
            u666.Right.Value.TextSize = 20;
            u666.Right.Delta.TextSize = 17;
        end;

        for _, descendant in u666:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = ZIndex + 1;
            end;
        end;

        u666.ZIndex = ZIndex;
        u666.Parent = Rows;
        task.defer(function() -- Line: 3305
            -- upvalues: u666 (copy), u624 (copy)
            if u666.Parent then
                local v675 = 34 + u666.Label.TextBounds.X + 8;
                local v676 = u666.AbsoluteSize.X / (u624.StageScale or 1) - u666.Right.AbsoluteSize.X / (u624.StageScale or 1) - 8;
                u666.Dots.Position = UDim2.fromOffset(v675, 9);
                u666.Dots.Size = UDim2.fromOffset(math.max(v676 - v675, 0), 14);
            end;
        end);
    end;

    Stats.Visible = #v665 > 0;
    local v677;

    if v659 == nil then
        v677 = false;
    else
        v677 = not v630;
    end;

    Stats.Rule.Versus.Visible = v677;
    Stats.Rule.Versus.Text = v659 and (v659.Label or "") or "";
    local Totals = p625.Totals;
    clearChildren(Totals.Inner, {
        Header = true
    });
    local v678 = 0;

    if v659 and v629 ~= "Recipe" then
        for _, v in u624:SortStatKeys(v659.Deltas) do
            local v679 = v659.Deltas[v];
            local CharacterStat = u624:GetCharacterStat(v);
            local v680 = math.round((CharacterStat + v679) * 100) / 100;
            v678 = v678 + 1;
            local v681 = UI.InvCardTotalTemplate:Clone();
            v681.Name = v;
            v681.LayoutOrder = v678;
            v681.Glyph.Image = u3[u5[v] or "Star"];
            v681.Label.Text = v == "BaseDamage" and "Base Damage" or (v == "InitiativeBonus" and "Initiative" or (StatData.Stats[v] or string.gsub(v, "(%l)(%u)", "%1 %2")));
            local v682 = (v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%";
            v681.Change.Text = `{math.round(CharacterStat * 100) / 100}{v682} <font color="#6f685c">→</font> <font color="{v679 > 0 and "#9fe08a" or "#ff8a80"}">{v680}{v682}</font>`;

            for _, descendant in v681:GetDescendants() do
                if descendant:IsA("GuiObject") then
                    descendant.ZIndex = ZIndex + 1;
                end;
            end;

            v681.ZIndex = ZIndex;
            v681.Parent = Totals.Inner;
        end;
    end;

    local v683;

    if v678 > 0 then
        v683 = not v630;
    else
        v683 = false;
    end;

    Totals.Visible = v683;
    local Passive = p625.Passive;
    local v684 = p626.Meal_ and require(ReplicatedStorage.Data.CampData).Meals[p626.Meal_];
    local v685;

    if v684 == nil then
        if p626.Passive_ == nil then
            v685 = false;
        else
            v685 = PassiveData[p626.Passive_] ~= nil;
        end;
    else
        v685 = true;
    end;

    Passive.Visible = v685;

    if v684 then
        Passive.Cell.Icon.Visible = false;
        Passive.Cell.Glyph.Visible = true;
        Passive.Cell.Glyph.Image = v684.Icon;
        Passive.Cell.Glyph.ImageColor3 = Color3.fromRGB(v684.Tint[1], v684.Tint[2], v684.Tint[3]);
        Passive.Text.PassiveName.Text = "Next fight  <font size=\"9\" color=\"#b8875a\">WHEN EATEN</font>";
        Passive.Text.Description.Text = KeywordTips.Mark(v684.Effect);
        KeywordTips.Bind(Passive.Text.Description, {
            Anchor = p625
        });
    elseif Passive.Visible then
        Passive.Cell.Glyph.Image = "rbxassetid://113829711181625";
        Passive.Cell.Glyph.ImageColor3 = Color3.fromRGB(255, 170, 70);
        local v686 = PassiveData[p626.Passive_];
        local v687, v688 = u624:PassiveIcon(p626.Passive_);
        Passive.Cell.Icon.Visible = not v688;
        Passive.Cell.Glyph.Visible = v688;
        Passive.Cell.Icon.Image = v688 and "" or v687;
        local success, result = pcall(PassiveData.FormatDescription, p626.Passive_);
        Passive.Text.PassiveName.Text = `{v686.Name}  <font size="9" color="#b8875a">PASSIVE</font>`;
        Passive.Text.Description.Text = KeywordTips.Mark(success and result and result or (v686.Description or ""));
        KeywordTips.Bind(Passive.Text.Description, {
            Anchor = p625
        });
    end;

    local Affix = p625:FindFirstChild("Affix");
    local v689;

    if Item then
        v689 = Item.DreadAffix;
    else
        v689 = Item;
    end;

    local v690;

    if v689 then
        v690 = DreadforgedData.Affixes[v689];
    else
        v690 = v689;
    end;

    if Affix then
        Affix.Visible = v690 ~= nil;

        if v690 then
            local v691 = Item.DreadRank or 1;
            local v692 = VowData.ById[v689];
            local v693;

            if v692 then
                v693 = v692.Name or v689;
            else
                v693 = v689;
            end;

            if (v692 and v692.Ranks and (#v692.Ranks or 1) or 1) > 1 then
                v693 = `{v693} {u6[v691] or v691}`;
            end;

            local v694 = PassiveData[DreadforgedData.Passive] and PassiveData[DreadforgedData.Passive].Icon or "";
            Affix.Cell.Icon.Visible = true;
            Affix.Cell.Glyph.Visible = false;
            Affix.Cell.Icon.Image = v694;
            Affix.Text.PassiveName.Text = `{v690.Name}  <font size="9" color="#9d8dc9">ANSWERS {string.upper(v693 or "")}</font>`;
            Affix.Text.Description.Text = KeywordTips.Mark(DreadforgedData.Describe(v689, v691));
        end;
    end;

    local Set = p625.Set;
    local _, v695 = SetData.GetSet(p626.Name or "");
    local v696;

    if v695 == nil then
        v696 = false;
    else
        v696 = v629 ~= "Worn";
    end;

    Set.Visible = v696;

    if v695 then
        local v697 = u624:CountEquippedSetPieces(v695);
        Set.Rule.Label.Text = `{string.upper(v695.Name or "")} SET  {v697}/{#v695.Pieces}`;
        u624:FillSetPieces(Set.Pieces, v695, p626.Name);
        clearChildren(Set.Lines);
        local v698 = {};

        for i in pairs(v695.Bonuses or {}) do
            table.insert(v698, i);
        end;

        table.sort(v698);

        for i, v in v698 do
            local v699 = Set.Lines.LineTemplate:Clone();
            v699.Name = "Line";
            v699.Visible = true;
            v699.LayoutOrder = i;
            v699.Text = `({v}) {u624:DescribeSetBonus(v695.Bonuses[v])}`;
            v699.TextColor3 = v <= v697 and u2.GreenText or Color3.fromRGB(176, 170, 158);
            v699.ZIndex = ZIndex;
            v699.Parent = Set.Lines;
            KeywordTips.Bind(v699, {
                Anchor = p625
            });
        end;

        u624:FitRule(Set.Rule);
    end;

    local Craft = p625.Craft;
    local v700;

    if v629 == "Recipe" or (v638 or p626.Meal_) then
        v700 = nil;
    else
        v700 = u624:FindRecipeFor(p626.ItemId) or nil;
    end;

    local v701;

    if v700 == nil then
        v701 = false;
    else
        v701 = not v630;
    end;

    Craft.Visible = v701;

    if v700 then
        local v702 = u624:RecipeState(v700);
        clearChildren(Craft.Chips);

        for i, v in v702.Parts do
            local v703 = v.Have < v.Need;
            local v704 = v.Data and (v.Data.ItemName or "?") or "?";
            u624:AddChip(Craft.Chips, v703 and `{v704} {v.Have}/{v.Need}` or `{v704} ×{v.Need}`, v703 and Color3.fromRGB(244, 182, 174) or u2.Body, v703 and u2.Red or u2.Bone, i);
        end;

        local v705 = v702.Status == "Ready" and "YOU CAN CRAFT ONE" or (v702.Status == "Short" and `{v702.Short} SHORT` or (v702.Status == "Pattern" and "NEEDS A PATTERN" or (v702.Status == "Level" and `NEEDS LEVEL {v700.Level}` or "OTHER CLASS")));
        Craft.Rule.State.Text = v705;
        Craft.Rule.State.TextColor3 = v702.Status == "Ready" and u2.GoldHot or (v702.Status == "Short" and u2.Short or u2.Dim);
        u624:FitRule(Craft.Rule, 150);
    end;

    local Used = p625.Used;
    Used.Visible = false;

    if v638 then
        local v706 = {};

        for _, v in u624:GetRecipes() do
            local v707 = v;

            for _, v2 in v:GetIngredients() do
                if v2.ItemId == p626.ItemId then
                    local v708 = u624:RecipeState(v707);

                    if v708.Mine then
                        table.insert(v706, v708);
                    end;

                    break;
                end;
            end;
        end;

        if #v706 > 0 then
            Used.Visible = true;
            table.sort(v706, function(p709, p710) -- Line: 3453
                -- upvalues: u624 (copy)
                local v711 = u624:IsPinned(p709.Recipe);

                if v711 ~= u624:IsPinned(p710.Recipe) then
                    return v711;
                end;

                if p709.Ready == p710.Ready then
                    return (p709.Result and p709.Result.ItemName or "") < (p710.Result and p710.Result.ItemName or "");
                end;

                return p709.Ready;
            end);
            Used.Rule.Label.Text = #v706 == 1 and "USED IN 1 RECIPE" or `USED IN {#v706} RECIPES`;
            clearChildren(Used.Rows);

            for i = 1, math.min(5, #v706) do
                local v712 = v706[i];
                local v713 = UI.InvCardUsedTemplate:Clone();
                v713.LayoutOrder = i;
                v713.ItemName.Text = v712.Result and (v712.Result.ItemName or "?") or "?";
                v713.ItemName.TextColor3 = v712.Ready and u2.Ivory or (v712.Status == "Short" and u2.Bone or Color3.fromRGB(111, 107, 100));
                v713.Bullet.BackgroundColor3 = v712.Ready and u2.Gold or u2.Faint;
                v713.Tag.Text = v712.Ready and "READY" or (v712.Status == "Short" and `{v712.Short} SHORT` or (v712.Status == "Pattern" and "PATTERN" or (v712.Status == "Level" and (`LV {v712.Recipe.Level}` or "") or "")));
                v713.Tag.TextColor3 = v712.Ready and u2.GoldHot or u2.Dim;

                if u624:IsPinned(v712.Recipe) then
                    v713.Bullet.Visible = false;
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.Name = "PinMark";
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
                    ImageLabel.Position = UDim2.new(0, -3, 0.5, 0);
                    ImageLabel.Size = UDim2.fromOffset(11, 11);
                    ImageLabel.Image = "rbxassetid://113829711181625";
                    ImageLabel.ImageColor3 = u2.Gold;
                    ImageLabel.Parent = v713;
                    v713.ItemName.TextColor3 = v712.Ready and u2.GoldHot or u2.Gold;
                end;

                local _ = i;

                for _, descendant in v713:GetDescendants() do
                    if descendant:IsA("GuiObject") then
                        descendant.ZIndex = ZIndex + 1;
                    end;
                end;

                v713.ZIndex = ZIndex;
                v713.Parent = Used.Rows;
            end;

            Used.More.Visible = #v706 > 5;
            Used.More.Text = `and {#v706 - 5} more`;
            u624:FitRule(Used.Rule);
        end;
    end;

    local v714 = {};

    if p626.Category == "Potions" then
        local v715 = ItemsData.NameToId and ItemsData.NameToId[tostring(p626.Name) .. " Craft"] and (LocalPlayer:GetAttribute("PotionBonus") or 0) or 0;
        local v716 = `Carry {(p626.QuantityLimit or 1) + v715}`;
        table.insert(v714, v716);
    end;

    if v684 and v629 == "Bag" then
        if LocalPlayer:GetAttribute("Meal") == v684.Key then
            table.insert(v714, "Already eaten");
        elseif u624:GetState() ~= "Camp" then
            table.insert(v714, "Eat at camp");
        end;
    end;

    if v637 and v636 then
        if u624:IsRecipeLocked(RecipeForPattern) then
            local v717 = `Teaches {v636.ItemName}`;
            table.insert(v714, v717);
        else
            table.insert(v714, "Already known");
        end;
    end;

    if p626.IsEquipment and (v629 == "Bag" or v629 == "Slot") and (u624:IsGearLocked() and not (p626.CombatAction_ and Item.Equipped)) then
        table.insert(v714, "Locked mid-fight");
    end;

    if Item and (Item.Kept and v629 == "Bag") then
        table.insert(v714, "Locked · can\'t be sold, junked or stashed");
    end;

    p625.Note.Visible = #v714 > 0;
    p625.Note.Text = table.concat(v714, "\n");
    local v718 = {};
    local Level_ = p626.Level_;

    if Level_ then
        local v719 = u36 and u36.Character or LocalPlayer.Character;

        if (v719 and v719:GetAttribute("Level") or 1) < Level_ then
            local v720 = `Requires level {Level_}.`;
            table.insert(v718, v720);
        end;
    end;

    p625.Warn.Visible = #v718 > 0;
    p625.Warn.Text = table.concat(v718, " ");
    local v721 = p626.Description_ or "";
    local v722;

    if v721 == "" then
        v722 = false;
    else
        v722 = v629 ~= "Worn";
    end;

    p625.Quote.Visible = v722;
    p625.Quote.Text.Text = v721;

    if v629 == "Worn" then
        p625.Note.Visible = false;
        p625.Warn.Visible = false;
    end;

    local Foot = p625.Foot;

    if v629 == "Worn" then
        Foot.Visible = false;
    end;

    if Foot.Visible then
        local v723 = u624:GetActiveMerchant() or "Merchant";
        local v724, v725;

        if v629 == "Trader" and Item then
            v724 = Item.BuyPrice;
            v725 = "BUY FOR";
        else
            v724 = VendorsData.GetSellPrice(v723, p626.ItemId);
            v725 = u624.Page == "Trader" and u624:GetActiveMerchant() and "SELLS FOR" or "WORTH";
        end;

        local v726;

        if v724 == nil then
            v726 = false;
        else
            v726 = v724 > 0;
        end;

        Foot.Worth.Visible = v726;
        Foot.Worth.Label.Text = v725;
        Foot.Worth.Value.Text = tostring(v724 or 0);
        local v727 = nil;

        if v629 == "Slot" then
            local v728;

            if Item then
                v728 = ItemsData[Item.ItemId];
            else
                v728 = Item;
            end;

            v727 = Item and (u624:ReforgeActive() and u624:CanReforge(Item) or u624:AwakenActive() and u624:CanAwaken(Item)) and "PLACE" or (v728 and (v728.CombatAction_ and u624:CanUseCombatNow()) and (u624:UseLabel() or "FILTER") or "FILTER");
        elseif v629 == "Stone" then
            v727 = nil;
        elseif Item then
            v727 = u624:GetPrimaryAction(Item);
        end;

        Foot.Keys.Key1.Visible = v727 ~= nil;
        Foot.Keys.Action1.Visible = v727 ~= nil;
        Foot.Keys.Action1.Text = v727 or "";
        local v729 = nil;

        if v629 == "Slot" and InputMode.Get() == "Touch" then
            if v727 == "FILTER" then
                Foot.Keys.Action1.Text = "TAP AGAIN: MORE";
            end;
        elseif v629 == "Slot" then
            v729 = not u624:IsGearLocked() and "UNEQUIP" or nil;
        else
            v729 = v629 == "Bag" and "MORE" or v729;
        end;

        Foot.Keys.Key2.Visible = v729 ~= nil;
        Foot.Keys.Action2.Visible = v729 ~= nil;
        Foot.Keys.Action2.Text = v729 or "";
    end;

    u624:FitRule(Stats.Rule);

    return {
        Comparison = v659,
        Keys = v665
    };
end;

function u47.FitRule(u730, u731, u732) -- Line: 3585
    task.defer(function() -- Line: 3586
        -- upvalues: u731 (copy), u730 (copy), u732 (copy)
        if not u731.Parent then
            return;
        end;

        local v733 = u730.StageScale or 1;
        local v734 = 17 + u731.Label.AbsoluteSize.X / v733 + 10;
        local v735 = u732 or 0;

        if u732 == nil then
            local v736 = u731:FindFirstChild("State") or u731:FindFirstChild("Versus");
            v735 = v736 and (v736.Visible and v736.TextBounds.X / v733 + 12) or 0;
        end;

        u731.Line.Position = UDim2.new(0, v734, 0.5, 0);
        u731.Line.Size = UDim2.new(1, -v734 - v735, 0, 2);
    end);
end;

function u47.GetItemActions(u737, u738) -- Line: 3600
    -- upvalues: ItemsData (copy), u36 (ref), usableBy (copy), VendorsData (copy)
    local v739 = {};
    local v740;

    if u738 then
        v740 = ItemsData[u738.ItemId];
    else
        v740 = u738;
    end;

    if not v740 or u738.ClassName == "Gold" then
        return v739;
    end;

    if u36 then
        return u737:MercItemActions(u738, v740);
    end;

    local PrimaryAction, u741 = u737:GetPrimaryAction(u738);
    local v742;

    if u741 then
        v742 = ({
            AWAKEN = "Awaken",
            EAT = "Eat",
            TAKE = "Take",
            PLACE = u737:AwakenActive() and "Place on the root" or "Place on the whetstone"
        })[PrimaryAction];
    else
        v742 = u741;
    end;

    if v742 then
        table.insert(v739, {
            Text = v742,

            Run = function() -- Line: 3615, Name: Run
                -- upvalues: u741 (copy), u737 (copy), u738 (copy)
                u741();
                u737:RefreshCardFor(u738);
            end
        });
    end;

    if v740.CombatAction_ and (u738.Equipped or not v740.IsEquipment) then
        if u737:IsMyCombatTurn() then
            table.insert(v739, {
                Text = "Use",

                Run = function() -- Line: 3622, Name: Run
                    -- upvalues: u737 (copy), u738 (copy)
                    u737:UseCombatItem(u738);
                end
            });
        elseif u737:QueuingItems() then
            table.insert(v739, {
                Text = "Queue for your turn",

                Run = function() -- Line: 3624, Name: Run
                    -- upvalues: u737 (copy), u738 (copy)
                    u737:UseCombatItem(u738);
                end
            });
        elseif u737:CampDrinkable(v740) then
            table.insert(v739, {
                Text = "Drink (one per camp)",

                Run = function() -- Line: 3626, Name: Run
                    -- upvalues: u737 (copy), u738 (copy)
                    u737:CampDrink(u738);
                end
            });
        else
            table.insert(v739, {
                Text = "Use on your turn in battle",
                Disabled = true
            });
        end;
    end;

    if v740.IsEquipment then
        if u737:IsGearLocked() then
            table.insert(v739, {
                Text = "Gear locked mid-fight",
                Disabled = true
            });
        elseif u738.Equipped then
            table.insert(v739, {
                Text = "Unequip",

                Run = function() -- Line: 3635, Name: Run
                    -- upvalues: u737 (copy), u738 (copy)
                    u737:TryEquip(u738);
                end
            });
        elseif usableBy(v740) then
            table.insert(v739, {
                Text = "Equip",

                Run = function() -- Line: 3639, Name: Run
                    -- upvalues: u737 (copy), u738 (copy)
                    u737:TryEquip(u738);
                end
            });
        else
            local v743 = {
                Disabled = true,
                Text = `{table.concat(v740.Classes_, " / ")} only`
            };
            table.insert(v739, v743);
        end;
    end;

    local u744;

    if v740.IsEquipment then
        u744 = u737:FindRecipeFor(v740.ItemId) or nil;
    else
        u744 = nil;
    end;

    if u744 then
        if u737:GetState() == "Camp" or workspace:GetAttribute("PracticeMode") == true then
            table.insert(v739, {
                Text = "Show recipe",
                Muted = true,

                Run = function() -- Line: 3645, Name: Run
                    -- upvalues: u737 (copy), u744 (copy)
                    u737:Open("Craft");
                    u737:SelectRecipe(u744);
                end
            });
        else
            table.insert(v739, {
                Text = "Recipe at camp",
                Disabled = true
            });
        end;
    end;

    local RecipeForPattern, v745 = u737:GetRecipeForPattern(u738.ItemId);

    if RecipeForPattern then
        if u737:IsRecipeLocked(RecipeForPattern) then
            if u737:IsPageOpen("Craft") then
                local v746 = {
                    Text = `Learn {v745.ItemName}`,

                    Run = function() -- Line: 3658, Name: Run
                        -- upvalues: u738 (copy)
                        u738:Learn();
                    end
                };
                table.insert(v739, v746);
            else
                table.insert(v739, {
                    Text = "Learn at camp",
                    Disabled = true
                });
            end;
        else
            table.insert(v739, {
                Text = "Recipe already learned",
                Disabled = true
            });
        end;
    end;

    local u747 = u738.Quantity or 1;
    local ActiveMerchant = u737:GetActiveMerchant();

    if ActiveMerchant then
        ActiveMerchant = VendorsData.GetSellPrice(ActiveMerchant, u738.ItemId);
    end;

    if ActiveMerchant and (not u738.Equipped and u738.Kept) then
        table.insert(v739, {
            Text = "Locked · can\'t sell",
            Disabled = true
        });
    elseif ActiveMerchant and not u738.Equipped then
        local v748 = {
            Text = `Sell for <font color="#facc15">{ActiveMerchant}G</font>`,

            Run = function() -- Line: 3669, Name: Run
                -- upvalues: u737 (copy), u738 (copy)
                u737:SellItem(u738, 1);
            end
        };
        table.insert(v739, v748);

        if u747 > 1 then
            local v749 = {
                Text = `Sell all x{u747} for <font color="#facc15">{ActiveMerchant * u747}G</font>`,

                Run = function() -- Line: 3671, Name: Run
                    -- upvalues: u737 (copy), u738 (copy), u747 (copy)
                    u737:SellItem(u738, u747);
                end
            };
            table.insert(v739, v749);
        end;
    end;

    if u737:IsPageOpen("Stash") and (not u738.Equipped and u738.Kept) then
        table.insert(v739, {
            Text = "Locked · can\'t stash",
            Disabled = true
        });
    elseif u737:IsPageOpen("Stash") and not u738.Equipped then
        table.insert(v739, {
            Text = "Send to stash",

            Run = function() -- Line: 3677, Name: Run
                -- upvalues: u737 (copy), u738 (copy)
                u737:StashItem(u738, 1);
            end
        });

        if u747 > 1 then
            local v750 = {
                Text = `Send all x{u747} to stash`,

                Run = function() -- Line: 3679, Name: Run
                    -- upvalues: u737 (copy), u738 (copy), u747 (copy)
                    u737:StashItem(u738, u747);
                end
            };
            table.insert(v739, v750);
        end;
    end;

    if not (u738.Equipped or u738.Kept) then
        local v751 = {
            Muted = true,
            Text = u737:IsJunk(u738) and "Unmark junk" or "Mark as junk",

            Run = function() -- Line: 3683, Name: Run
                -- upvalues: u737 (copy), u738 (copy)
                u737:ToggleJunk(u738);
            end
        };
        table.insert(v739, v751);
    end;

    if u737:ItemContext(u738) == "Bag" then
        table.insert(v739, {
            Muted = true,
            Text = u738.Kept and "Unlock" or "Lock",

            Run = function() -- Line: 3686, Name: Run
                -- upvalues: u737 (copy), u738 (copy)
                u737:ToggleKeep(u738);
            end
        });
    end;

    return v739;
end;

function u47.CloseItemActions(p752) -- Line: 3691
    local v753 = p752.MainUI and p752.MainUI:FindFirstChild("ItemActions");
    p752.ActionsItem = nil;
    p752.ActionsHoveredOption = nil;
    p752.ActionsHovered = false;

    if not v753 then
        return;
    end;

    v753.Visible = false;

    for _, child in v753.List:GetChildren() do
        if child.Name == "Option" then
            child:Destroy();
        end;
    end;
end;

function u47.ConnectItemActions(u754, u755) -- Line: 3705
    -- upvalues: UserInputService (copy), LocalPlayer (copy)
    if u754.Connects.ItemActionsOutside then
        return;
    end;

    u754.Connects.ItemActionsMenuEnter = u755.List.MouseEnter:Connect(function() -- Line: 3707
        -- upvalues: u754 (copy)
        u754.ActionsHovered = true;
    end);
    u754.Connects.ItemActionsMenuLeave = u755.List.MouseLeave:Connect(function() -- Line: 3710
        -- upvalues: u754 (copy)
        u754.ActionsHovered = false;
    end);
    u754.Connects.ItemActionsOutside = UserInputService.InputBegan:Connect(function(p756) -- Line: 3713
        -- upvalues: u755 (copy), u754 (copy), LocalPlayer (ref)
        if not u755.Visible then
            return;
        end;

        if p756.UserInputType ~= Enum.UserInputType.MouseButton1 and p756.UserInputType ~= Enum.UserInputType.MouseButton2 and p756.UserInputType ~= Enum.UserInputType.Touch or os.clock() - (u754.ActionsOpenedAt or 0) < 0.05 then
            return;
        end;

        if u754.ActionsHovered or u754.ActionsHoveredOption then
            return;
        end;

        for _, v in LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(p756.Position.X, p756.Position.Y) do
            if v == u755 or v:IsDescendantOf(u755) then
                return;
            end;
        end;

        u754:CloseItemActions();
    end);
end;

function u47.OpenItemActions(u757, p758) -- Line: 3727
    -- upvalues: ItemsData (copy), Rarities (copy), Color3_new_ret (copy), u2 (copy), UserInputService (copy)
    if p758.VendorName or p758.SlotProxy then
        return;
    end;

    local u759 = u757.MainUI and u757.MainUI:FindFirstChild("ItemActions");
    local ItemActions = u757:GetItemActions(p758);

    if not u759 or #ItemActions == 0 then
        return;
    end;

    u757:CloseItemActions();
    u757:HideCard();
    u757:ConnectItemActions(u759);
    u757.ActionsItem = p758;
    local v760 = ItemsData[p758.ItemId];

    if v760 then
        v760 = v760.Tier;
    end;

    local v761 = Rarities[v760 or 1] or Rarities[1];
    u759.List.Title.Text = p758.CustomName or (p758.ItemName or p758.Name);
    u759.List.Title.TextColor3 = v761.Color:Lerp(Color3_new_ret, 0.35);
    local TextColor3 = u759.OptionTemplate.TextColor3;

    for i, v in ipairs(ItemActions) do
        local u762 = u759.OptionTemplate:Clone();
        u762.Name = "Option";
        u762.Text = v.Text;
        u762.LayoutOrder = i;
        u762.Visible = true;
        local v763 = v.Disabled and Color3.fromRGB(111, 107, 100);

        if not v763 then
            if v.Muted then
                v763 = u2.Muted or TextColor3;
            else
                v763 = TextColor3;
            end;
        end;

        u762.TextColor3 = v763;
        u762.MouseEnter:Connect(function() -- Line: 3748
            -- upvalues: u757 (copy), u762 (copy), v (copy)
            u757.ActionsHoveredOption = u762;

            if not v.Disabled then
                u762.BackgroundTransparency = 0.82;
                u757.Fx:Play("Hover");
            end;
        end);
        u762.MouseLeave:Connect(function() -- Line: 3755
            -- upvalues: u757 (copy), u762 (copy)
            if u757.ActionsHoveredOption == u762 then
                u757.ActionsHoveredOption = nil;
            end;

            u762.BackgroundTransparency = 1;
        end);
        u762.Activated:Connect(function() -- Line: 3761
            -- upvalues: v (copy), u757 (copy)
            if v.Disabled then
                u757.Fx:Play("Denied");

                return;
            end;

            u757:CloseItemActions();
            u757.Fx:Play("Click");
            v.Run();
        end);
        u762.Parent = u759.List;
    end;

    local MouseLocation = UserInputService:GetMouseLocation();
    local AbsoluteSize = u757.MainUI.AbsoluteSize;
    u759.Visible = true;
    u759.Position = UDim2.fromOffset(MouseLocation.X + 4, MouseLocation.Y + 4);
    u757.Fx:Play("Click");
    task.defer(function() -- Line: 3777
        -- upvalues: u759 (copy), MouseLocation (copy), AbsoluteSize (copy)
        local AbsoluteSize2 = u759.AbsoluteSize;
        local math_min_ret = math.min(MouseLocation.X + 4, AbsoluteSize.X - AbsoluteSize2.X - 5);
        local math_min_ret2 = math.min(MouseLocation.Y + 4, AbsoluteSize.Y - AbsoluteSize2.Y - 5);
        u759.Position = UDim2.fromOffset(math_min_ret, math_min_ret2);
    end);
    u757.ActionsOpenedAt = os.clock();
end;

function u47.QuickAction(p764, p765) -- Line: 3786
    return p764:PrimaryAction(p765);
end;

function u47.RefreshCharacterHeader(p766) -- Line: 3790
    -- upvalues: u36 (ref), LocalPlayer (copy)
    if not p766.CharacterPage then
        return;
    end;

    local v767 = u36 and u36.Character or LocalPlayer.Character;

    if not v767 then
        return;
    end;

    local CharacterPage = p766.CharacterPage;
    local v768 = v767:GetAttribute("Level") or 1;
    local v769 = v767:GetAttribute("XP") or 0;
    local math_max_ret = math.max(v769, 0);
    local math_floor_ret = math.floor(20 * (v768 + 1) ^ 1.35);
    CharacterPage.Medal.Number.Text = tostring(v768);
    CharacterPage.Level.Text = `Level {v768}`;
    local Eyebrow = CharacterPage.Eyebrow;
    local v770 = v767:GetAttribute("Race") or "";
    local string_upper_ret = string.upper(v770 or "");
    local v771 = v767:GetAttribute("Class") or "";
    Eyebrow.Text = `{string_upper_ret}  ·  {string.upper(v771 or "")}`;
    local v772 = math_max_ret / math.max(math_floor_ret, 1);
    local v773 = math.clamp(v772, 0, 1) * 360;
    CharacterPage.Medal.XPArc.Right.Ring.UIStroke.UIGradient.Rotation = math.clamp(v773, 0, 180);
    CharacterPage.Medal.XPArc.Left.Ring.UIStroke.UIGradient.Rotation = math.clamp(v773, 180, 360);
    local Count = p766.Main.Loadout.Plaque.Row.Count;
    local v774 = v767:GetAttribute("Class") or "";
    Count.Text = `{string.upper(v774 or "")}  ·  LV {v768}`;
    Count.Visible = true;

    if p766.Page == "Character" then
        local Title = p766.Main.Side.Plaque.Row.Title;
        local v775 = p766:ViewName();

        if Title and Title.Text ~= v775 then
            Title.Text = v775;
        end;
    end;
end;

function u47.RefreshCharacter(p776) -- Line: 3813
    if not p776.CharacterPage then
        return;
    end;

    p776:RefreshCharacterHeader();
    p776:RefreshAttributes();
    p776:RefreshLedger(p776.HoveredItem);
    p776:SetProfileTab(p776.ProfileTab);
end;

function u47.RefreshPointsBadge(p777) -- Line: 3821
    if not p777.Rail then
        return;
    end;

    local v778, v779 = p777:CanSpendPoints();

    for _, child in p777.Rail.Tabs:GetChildren() do
        local PointsBadge = child:FindFirstChild("PointsBadge");

        if PointsBadge then
            PointsBadge.Visible = v778;
            PointsBadge.Text.Text = v779 == 1 and "1 POINT" or `{v779} POINTS`;
        end;
    end;
end;

function u47.CanSpendPoints(p780) -- Line: 3833
    -- upvalues: u36 (ref), LocalPlayer (copy)
    local v781 = u36 and u36.Character or LocalPlayer.Character;
    local v782 = v781 and (v781:GetAttribute("StatPoints") or 0) or 0;

    if u36 then
        return false, v782;
    end;

    local SpendBatch = p780.SpendBatch;

    if SpendBatch and v781 == SpendBatch.Character then
        local math_min_ret = math.min(v782, SpendBatch.Points - SpendBatch.Total);
        v782 = math.max(0, math_min_ret);
    end;

    local v783;

    if v782 > 0 then
        v783 = p780:GetState() == "Camp" and true or workspace:GetAttribute("PracticeMode") == true;
    else
        v783 = false;
    end;

    return v783, v782;
end;

function u47.ShownAttribute(p784, p785, p786) -- Line: 3846
    local v787 = p785:GetAttribute(p786) or 0;
    local SpendBatch = p784.SpendBatch;

    if SpendBatch and (p785 == SpendBatch.Character and SpendBatch.Base[p786]) then
        v787 = math.max(v787, SpendBatch.Base[p786] + (SpendBatch.Asked[p786] or 0));
    end;

    return v787;
end;

function u47.RefreshAttributes(p788) -- Line: 3855
    -- upvalues: u36 (ref), LocalPlayer (copy), u2 (copy), Color3_new_ret (copy)
    local v789 = u36 and u36.Character or LocalPlayer.Character;

    if not v789 then
        return;
    end;

    local Stats = p788.CharacterPage.Stats;
    local v790, v791 = p788:CanSpendPoints();
    Stats.Points.Visible = v791 > 0;
    Stats.Points.Text.Text = v791 == 1 and "1 POINT TO SPEND" or `{v791} POINTS TO SPEND`;
    Stats.Points.Text.TextColor3 = v790 and u2.GoldHot or u2.Muted;

    for _, child in Stats.Attributes:GetChildren() do
        if child:IsA("GuiButton") then
            local v792 = p788:ShownAttribute(v789, child.Name);
            local v793 = child:GetAttribute("Colour") or u2.Bone;
            local Ring = child.Ring;
            child.Value.Amount.Text = tostring(v792);
            child.Value.Amount.TextColor3 = v792 > 0 and u2.Ivory or u2.Faint;
            Ring.Glyph.ImageColor3 = v792 > 0 and v793 and v793 or Color3.fromRGB(123, 116, 102);
            Ring.Core.ImageTransparency = v792 > 0 and (math.max(0.25, 0.86 - v792 * 0.12) or 0.94) or 0.94;

            for i = 1, 10 do
                local v794 = Ring.Ticks["Tick" .. i];
                local v795 = i <= v792;
                v794.BackgroundColor3 = v795 and v793 and v793 or Color3_new_ret;
                v794.BackgroundTransparency = v795 and 0 or 0.9;
                local _ = i;
            end;

            child.Plus.Visible = v790;
        end;
    end;

    p788:RefreshPointsBadge();
    p788:StartPlusPulse();
end;

function u47.StartPlusPulse(u796) -- Line: 3885
    -- upvalues: Color3_new_ret (copy)
    if u796.PlusPulseRunning then
        return;
    end;

    u796.PlusPulseRunning = true;
    task.spawn(function() -- Line: 3888
        -- upvalues: u796 (copy), Color3_new_ret (ref)
        while u796.InventoryUI do
            if u796.InventoryUI.Visible and u796.Page == "Character" then
                local v797 = os.clock() * 3.9;
                local v798 = (math.sin(v797) + 1) / 2;

                for _, child in u796.CharacterPage.Stats.Attributes:GetChildren() do
                    local Plus = child:FindFirstChild("Plus");

                    if Plus and Plus.Visible then
                        Plus.Halo.ImageTransparency = (1 - v798) * 0.5 + 0.25;
                        Plus.Icon.ImageColor3 = Color3.fromRGB(251, 231, 181):Lerp(Color3_new_ret, v798 * 0.5);
                    end;
                end;
            end;

            task.wait(0.04);
        end;
    end);
end;

function u47.BindAttribute(u799, u800) -- Line: 3905
    -- upvalues: TweenInfo_new_ret (copy), TweenService (copy)
    local Name = u800.Name;
    u800.MouseEnter:Connect(function() -- Line: 3907
        -- upvalues: u799 (copy), u800 (copy), TweenInfo_new_ret (ref), TweenService (ref), Name (copy)
        u799.Fx:Play("Hover");
        TweenService:Create(u800.Glow, TweenInfo_new_ret, {
            ImageTransparency = 0.7
        }):Play();
        TweenService:Create(u800.Ring.Lift, TweenInfo_new_ret, {
            Scale = 1.05
        }):Play();
        u799:ShowTip(Name, u800);
    end);
    u800.MouseLeave:Connect(function() -- Line: 3913
        -- upvalues: u800 (copy), TweenInfo_new_ret (ref), TweenService (ref), u799 (copy), Name (copy)
        TweenService:Create(u800.Glow, TweenInfo_new_ret, {
            ImageTransparency = 1
        }):Play();
        TweenService:Create(u800.Ring.Lift, TweenInfo_new_ret, {
            Scale = 1
        }):Play();

        if u799.TipAttribute == Name then
            u799:HideTip();
        end;
    end);
    local Plus = u800.Plus;
    u799.Fx:Attach(Plus, {
        Scale = 1.15,
        Press = 0.88,
        HoverSound = "GildHover",
        PressSound = "Click"
    });
    Plus.Activated:Connect(function() -- Line: 3922
        -- upvalues: u799 (copy), Name (copy), u800 (copy)
        u799:SpendPoint(Name, u800);
    end);
end;

function u47.SpendPoint(u801, u802, u803) -- Line: 3927
    -- upvalues: u36 (ref), LocalPlayer (copy)
    local v804 = u801:CanSpendPoints();
    local v805 = u36 and u36.Character or LocalPlayer.Character;

    if not (v804 and v805) then
        u801.Fx:Play("Denied");

        return;
    end;

    local SpendBatch = u801.SpendBatch;

    if not SpendBatch or SpendBatch.Character ~= v805 then
        SpendBatch = {
            Total = 0,
            Character = v805,
            Points = v805:GetAttribute("StatPoints") or 0,
            Base = {},
            Asked = {},
            Queue = {}
        };
        u801.SpendBatch = SpendBatch;
    end;

    if SpendBatch.Base[u802] == nil then
        SpendBatch.Base[u802] = v805:GetAttribute(u802) or 0;
    end;

    SpendBatch.Asked[u802] = (SpendBatch.Asked[u802] or 0) + 1;
    SpendBatch.Total = SpendBatch.Total + 1;
    table.insert(SpendBatch.Queue, {
        Attribute = u802,
        Frame = u803
    });
    local AttributePoint = u801.InventoryUI.Sounds:FindFirstChild("AttributePoint");

    if AttributePoint then
        AttributePoint:Play();
    end;

    u801:BurstAttribute(u803);
    u801:RefreshAttributes();

    if u801.TipAttribute == u802 then
        u801:ShowTip(u802, u803);
    end;

    if SpendBatch.Sending then
        return;
    end;

    SpendBatch.Sending = true;
    task.spawn(function() -- Line: 3956
        -- upvalues: u801 (copy), SpendBatch (ref), u802 (copy), u803 (copy)
        local UIHandler = u801:GetUIHandler();

        while #SpendBatch.Queue > 0 do
            local table_remove_ret = table.remove(SpendBatch.Queue, 1);

            if not UIHandler.PlayerClient.RequestPlayer:InvokeServer("SpendStatPoint", table_remove_ret.Attribute) then
                SpendBatch.Asked[table_remove_ret.Attribute] = math.max((SpendBatch.Asked[table_remove_ret.Attribute] or 1) - 1, 0);
                SpendBatch.Total = math.max(SpendBatch.Total - 1, 0);
                u801.Fx:Play("Denied");
            end;
        end;

        SpendBatch.Sending = false;

        if u801.SpendBatch == SpendBatch then
            u801.SpendBatch = nil;
        end;

        if u801.StatsAfterSpend then
            u801.StatsAfterSpend = nil;
            UIHandler:UpdatePlayerStats();
        else
            u801:RefreshAttributes();
            u801:RefreshCharacterHeader();
            UIHandler:RefreshVitals();
            UIHandler:RefreshSkillCards();
            UIHandler:RefreshDeckSkills();
        end;

        if u801.TipAttribute == u802 then
            u801:ShowTip(u802, u803);
        end;
    end);
end;

function u47.BurstAttribute(p806, p807) -- Line: 3987
    -- upvalues: u2 (copy), Color3_new_ret (copy), TweenService (copy), UI (copy), u36 (ref), LocalPlayer (copy)
    local v808 = p807:GetAttribute("Colour") or u2.Gold;
    local v809 = v808:Lerp(Color3_new_ret, 0.45);
    local Ring = p807.Ring;
    Ring.Lift.Scale = 1.24;
    TweenService:Create(Ring.Lift, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1.05
    }):Play();
    Ring.Core.ImageTransparency = 0;
    Ring.Core.ImageColor3 = v808:Lerp(Color3_new_ret, 0.6);
    TweenService:Create(Ring.Core, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageColor3 = v808
    }):Play();
    Ring.Glyph.ImageColor3 = Color3_new_ret;
    TweenService:Create(Ring.Glyph, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageColor3 = v808
    }):Play();
    p807.Glow.ImageTransparency = 0.15;
    TweenService:Create(p807.Glow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 0.7
    }):Play();
    local Amount = p807.Value.Amount;
    Amount.TextColor3 = v809;
    Amount.TextSize = 34;
    TweenService:Create(Amount, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        TextSize = 26
    }):Play();
    TweenService:Create(Amount, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextColor3 = u2.Ivory
    }):Play();
    local AttributeBurstTemplate = UI:FindFirstChild("AttributeBurstTemplate");

    if not AttributeBurstTemplate then
        return;
    end;

    local AttributeBurst = p807:FindFirstChild("AttributeBurst");

    if AttributeBurst then
        AttributeBurst:Destroy();
    end;

    local u810 = AttributeBurstTemplate:Clone();
    u810.Name = "AttributeBurst";
    u810.Parent = p807;
    local Vector2_new_ret = Vector2.new(46, 55);
    local Flare = u810.Flare;
    Flare.ImageColor3 = v809;
    Flare.ImageTransparency = 0.05;
    TweenService:Create(Flare, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 1,
        Size = UDim2.fromOffset(210, 210)
    }):Play();
    local EchoInner = u810.EchoInner;
    EchoInner.ImageColor3 = v808:Lerp(Color3_new_ret, 0.6);
    EchoInner.ImageTransparency = 0.05;
    TweenService:Create(EchoInner, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 1,
        Size = UDim2.fromOffset(126, 126)
    }):Play();
    local EchoOuter = u810.EchoOuter;
    EchoOuter.ImageColor3 = v809;
    task.delay(0.09, function() -- Line: 4028
        -- upvalues: EchoOuter (copy), TweenService (ref)
        if not EchoOuter.Parent then
            return;
        end;

        EchoOuter.ImageTransparency = 0.35;
        TweenService:Create(EchoOuter, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 1,
            Size = UDim2.fromOffset(164, 164)
        }):Play();
    end);
    local v811 = u36 and u36.Character or LocalPlayer.Character;
    local v812 = v811 and v811:GetAttribute(p807.Name) or 0;
    local v813 = Ring.Ticks:FindFirstChild("Tick" .. math.clamp(v812, 1, 10));

    if v813 then
        local Pip = u810.Pip;
        Pip.Visible = true;
        Pip.ImageColor3 = v808:Lerp(Color3_new_ret, 0.7);
        Pip.ImageTransparency = 0;
        Pip.Position = UDim2.fromOffset(Ring.Position.X.Offset + v813.Position.X.Offset, Ring.Position.Y.Offset + v813.Position.Y.Offset);
        TweenService:Create(Pip, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 1,
            Size = UDim2.fromOffset(34, 34)
        }):Play();
    end;

    for i = 1, 14 do
        local u814 = u810.Mote:Clone();
        u814.Name = "MoteFx";
        local math_random_ret = math.random(0, 359);
        local math_rad_ret = math.rad(math_random_ret);
        local math_random_ret2 = math.random(22, 34);
        local u815 = Vector2_new_ret + Vector2.new(math.cos(math_rad_ret) * math_random_ret2, math.sin(math_rad_ret) * math_random_ret2);
        local math_random_ret3 = math.random(6, 13);
        u814.Size = UDim2.fromOffset(math_random_ret3, math_random_ret3);
        u814.Position = UDim2.fromOffset(u815.X, u815.Y);
        u814.ImageColor3 = v809:Lerp(Color3_new_ret, math.random() * 0.4);
        u814.Core.ImageTransparency = math.random() < 0.5 and 0.2 or 0.7;
        u814.Visible = true;
        u814.Parent = u810;
        local math_random_ret4 = math.random(42, 92);
        local u816 = math.random(-16, 16) + math.cos(math_rad_ret) * 10;
        local u817 = math.random(60, 105) / 100;
        task.delay(math.random(0, 18) / 100, function() -- Line: 4062
            -- upvalues: u814 (copy), u817 (copy), u815 (copy), u816 (copy), math_random_ret4 (copy), math_random_ret3 (copy), TweenService (ref)
            if not u814.Parent then
                return;
            end;

            u814.ImageTransparency = 0;
            TweenService:Create(u814, TweenInfo.new(u817, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = 1,
                Position = UDim2.fromOffset(u815.X + u816, u815.Y - math_random_ret4),
                Size = UDim2.fromOffset(math.max(2, math_random_ret3 - 4), (math.max(2, math_random_ret3 - 4)))
            }):Play();
            TweenService:Create(u814.Core, TweenInfo.new(u817, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                ImageTransparency = 1
            }):Play();
        end);
        local _ = i;
    end;

    for _, v in ipairs({ 0.04, 0.14, 0.25 }) do
        local u818 = u810.Glint:Clone();
        u818.Name = "GlintFx";
        local math_random_ret = math.random(200, 340);
        local math_rad_ret = math.rad(math_random_ret);
        local math_random_ret2 = math.random(30, 40);
        u818.Position = UDim2.fromOffset(Vector2_new_ret.X + math.cos(math_rad_ret) * math_random_ret2, Vector2_new_ret.Y + math.sin(math_rad_ret) * math_random_ret2);
        u818.ImageColor3 = v808:Lerp(Color3_new_ret, 0.75);
        u818.Rotation = math.random(0, 30);
        u818.Visible = true;
        u818.Parent = u810;
        task.delay(v, function() -- Line: 4084
            -- upvalues: u818 (copy), TweenService (ref)
            if not u818.Parent then
                return;
            end;

            u818.ImageTransparency = 0;
            local math_random_ret3 = math.random(16, 24);
            TweenService:Create(u818, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(math_random_ret3, math_random_ret3),
                Rotation = u818.Rotation + 25
            }):Play();
            task.delay(0.14, function() -- Line: 4089
                -- upvalues: u818 (ref), TweenService (ref)
                if not u818.Parent then
                    return;
                end;

                TweenService:Create(u818, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    ImageTransparency = 0.4,
                    Size = UDim2.fromOffset(0, 0),
                    Rotation = u818.Rotation + 35
                }):Play();
            end);
        end);
    end;

    local PlusOne = u810.PlusOne;
    PlusOne.TextColor3 = v808:Lerp(Color3_new_ret, 0.55);
    PlusOne.TextTransparency = 0;
    PlusOne.UIStroke.Transparency = 0.1;
    PlusOne.TextSize = 10;
    TweenService:Create(PlusOne, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        TextSize = 22
    }):Play();
    TweenService:Create(PlusOne, TweenInfo.new(0.95, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.fromOffset(80, 22)
    }):Play();
    task.delay(0.45, function() -- Line: 4103
        -- upvalues: PlusOne (copy), TweenService (ref)
        if not PlusOne.Parent then
            return;
        end;

        TweenService:Create(PlusOne, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            TextTransparency = 1
        }):Play();
        TweenService:Create(PlusOne.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Transparency = 1
        }):Play();
    end);
    task.delay(1.4, function() -- Line: 4109
        -- upvalues: u810 (copy)
        u810:Destroy();
    end);
end;

function u47.ShowTip(u819, p820, u821) -- Line: 4114
    -- upvalues: StatData (copy), u36 (ref), LocalPlayer (copy), u2 (copy), u3 (copy), u5 (copy)
    local v822 = StatData.Attributes[p820];
    local v823 = u36 and u36.Character or LocalPlayer.Character;

    if not (v822 and v823) then
        return;
    end;

    u819:HideCard();
    u819.TipAttribute = p820;
    local Tip = u819.Tip;
    local Body = Tip.Body;
    local v824 = StatData.AttributeInfo and (StatData.AttributeInfo[p820] or {}) or {};
    local v825 = u821:GetAttribute("Colour") or u2.Bone;
    local v826 = v823:GetAttribute(p820) or 0;
    local v827, v828 = u819:CanSpendPoints();
    Body.AttrName.Text = p820;
    Body.AttrName.TextColor3 = v825;
    Body.Role.Text = `{string.upper(v824.Role or "" or "")}  ·  YOU HAVE {v826}`;
    local v829 = {};

    for i, v in pairs(v822) do
        if i ~= "Health" and i ~= "Mana" then
            table.insert(v829, {
                Key = i,
                Amount = v
            });
        end;
    end;

    table.sort(v829, function(p830, p831) -- Line: 4135
        -- upvalues: StatData (ref)
        local Key = p830.Key;
        local v832 = Key == "BaseDamage" and "Base Damage" or (Key == "InitiativeBonus" and "Initiative" or (StatData.Stats[Key] or string.gsub(Key, "(%l)(%u)", "%1 %2")));
        local Key2 = p831.Key;

        return v832 < (Key2 == "BaseDamage" and "Base Damage" or (Key2 == "InitiativeBonus" and "Initiative" or (StatData.Stats[Key2] or string.gsub(Key2, "(%l)(%u)", "%1 %2"))));
    end);

    for _, child in Body.Gains:GetChildren() do
        if child.Name == "Gain" then
            child:Destroy();
        end;
    end;

    for i, v in v829 do
        local v833 = Body.Gains.GainTemplate:Clone();
        v833.Name = "Gain";
        v833.Visible = true;
        v833.LayoutOrder = i;
        v833.Glyph.Image = u3[u5[v.Key] or "Star"];
        local Value = v833.Value;
        local Key = v.Key;
        local Amount = v.Amount;
        local v834 = math.round(Amount * 100) / 100;
        local v835 = tostring(v834);

        if Amount > 0 then
            v835 = "+" .. v835;
        end;

        Value.Text = v835 .. ((Key == "BaseDamage" and true or StatData.Flat[Key] == true) and "" or "%");
        local Key2 = v.Key;
        v833.Label.Text = Key2 == "BaseDamage" and "Base Damage" or (Key2 == "InitiativeBonus" and "Initiative" or (StatData.Stats[Key2] or string.gsub(Key2, "(%l)(%u)", "%1 %2")));
        local Total = v833.Total;
        local v836;

        if v826 > 0 then
            local Key3 = v.Key;
            local v837 = v.Amount * v826;
            local v838 = math.round(v837 * 100) / 100;
            local v839 = tostring(v838);

            if v837 > 0 then
                v839 = "+" .. v839;
            end;

            v836 = v839 .. ((Key3 == "BaseDamage" and true or StatData.Flat[Key3] == true) and "" or "%") or "—";
        else
            v836 = "—";
        end;

        Total.Text = v836;
        v833.Parent = Body.Gains;
    end;

    local v840 = v828 > 0 and (v827 and `{v828} TO SPEND` or "SPEND AT CAMP") or "";
    Body.Hint.Text = v840;
    Body.Hint.Visible = v840 ~= "";
    Tip.Visible = true;
    Tip.Position = UDim2.fromOffset(-2000, 0);
    local u841 = (u819.TipToken or 0) + 1;
    u819.TipToken = u841;
    task.defer(function() -- Line: 4164
        -- upvalues: u819 (copy), u841 (copy), Body (copy), Tip (copy), u821 (copy)
        if u819.TipToken ~= u841 then
            return;
        end;

        Tip.Size = UDim2.fromOffset(340, Body.AbsoluteSize.Y / (u819.StageScale or 1) + 52);
        local v842, v843 = u819:StageSpace(u821);
        local math_clamp_ret = math.clamp(v842.X + v843.X / 2 - 170, 1226, 1414);
        Tip.Position = UDim2.fromOffset(math_clamp_ret, v842.Y + v843.Y + 8);
    end);
end;

function u47.HideTip(p844) -- Line: 4176
    p844.TipAttribute = nil;
    p844.TipToken = (p844.TipToken or 0) + 1;

    if p844.Tip then
        p844.Tip.Visible = false;
    end;
end;

function u47.GetLedgerPreview(p845, p846) -- Line: 4184
    -- upvalues: ItemsData (copy), usableBy (copy)
    if not p846 or (p846.Equipped or (p846.VendorName or p846.SlotProxy)) then
        return nil;
    end;

    local v847 = ItemsData[p846.ItemId];

    if not (v847 and (v847.IsEquipment and usableBy(v847))) then
        return nil;
    end;

    local Comparison = p845:GetComparison(v847, p846);

    if Comparison and next(Comparison.Deltas) ~= nil then
        return Comparison, v847;
    end;

    return nil;
end;

function u47.RefreshLedger(u848, p849) -- Line: 4193
    -- upvalues: u36 (ref), LocalPlayer (copy), u12 (copy), StatData (copy), UI (copy), u2 (copy), u3 (copy), u5 (copy)
    local v850 = u36 and u36.Character or LocalPlayer.Character;

    if not v850 then
        return;
    end;

    local Ledger = u848.CharacterPage.Stats.Ledger;
    local LedgerPreview, v851 = u848:GetLedgerPreview(p849);
    local v852 = {};

    for i, v in LedgerPreview and (LedgerPreview.Deltas or {}) or {} do
        local v853 = i == "MaxHealth" and "Health" or (i == "MaxMana" and "Mana" or i);
        v852[v853] = (v852[v853] or 0) + v;
    end;

    local table_clone_ret = table.clone(u12);
    local v854 = {};

    for _, v in u12 do
        for _, v2 in v[2] do
            v854[v2] = true;
        end;
    end;

    local v855 = {};

    for i in pairs(StatData.Stats) do
        if i ~= "MaxHealth" and (i ~= "MaxMana" and not v854[i]) then
            table.insert(v855, i);
        end;
    end;

    table.sort(v855);
    table.insert(table_clone_ret, { "Other", v855 });
    local UIHandler = u848:GetUIHandler();

    for _, v in table_clone_ret do
        local v856 = Ledger:FindFirstChild(v[1], true);

        if v856 then
            local v857 = {};

            for i, v2 in v[2] do
                local v858 = StatData.Stats[v2];

                if v858 then
                    v857[v2] = true;
                    local u859 = v856:FindFirstChild(v2);
                    local v860, v861;

                    if u859 then
                        v860 = v2;
                        v861 = i;
                    else
                        u859 = UI.InvLedgerRowTemplate:Clone();
                        u859.Name = v2;
                        v860 = v2;
                        v861 = i;

                        for _, descendant in u859:GetDescendants() do
                            if descendant:IsA("GuiObject") then
                                descendant.ZIndex = 7;
                            end;
                        end;

                        u859.ZIndex = 6;
                        u859.Parent = v856;

                        if UIHandler then
                            UIHandler:BindSkillPreview(u859, "Stat", v860, "Ledger");
                        end;
                    end;

                    u859.LayoutOrder = v861 + 1;
                    local v862 = v860 == "Health" and true or v860 == "Mana";
                    local v863 = (v850:GetAttribute(v860) or 0) * 100;
                    local v864 = math.round(v863) / 100;

                    if UIHandler and require(game.ReplicatedStorage.Data.BalanceData).StatCaps[v860] then
                        local v865 = UIHandler:GetCappedStat(v860, v864) * 100;
                        v864 = math.round(v865) / 100;
                    end;

                    local v866;

                    if v862 then
                        local v867 = (v850:GetAttribute("Max" .. v860) or v864) * 100;
                        v866 = `{v864} / {math.round(v867) / 100}`;
                    else
                        local v868 = math.round(v864 * 100) / 100;
                        v866 = tostring(v868) .. ((v860 == "BaseDamage" and true or StatData.Flat[v860] == true) and "" or "%");
                    end;

                    local v869;

                    if v864 == 0 then
                        v869 = not v862;
                    else
                        v869 = false;
                    end;

                    u859.Label.Text = v858;
                    u859.Label.TextColor3 = v869 and Color3.fromRGB(110, 104, 92) or u2.Bone;
                    u859.Glyph.Image = u3[u5[v860] or "Star"];
                    u859.Glyph.ImageColor3 = v869 and u2.Ghost or u2.Bone;
                    u859.Right.Value.Text = v866;
                    u859.Right.Value.TextColor3 = v869 and Color3.fromRGB(93, 90, 82) or v862 and (v860 == "Health" and Color3.fromRGB(255, 106, 98) or Color3.fromRGB(96, 165, 250)) or u2.Value;
                    local v870 = v852[v860];
                    u859.Right.Delta.Visible = v870 ~= nil;

                    if v870 then
                        local Text = u859.Right.Delta.Text;
                        local v871 = v860 == "Health" and "MaxHealth" or (v860 == "Mana" and "MaxMana" or v860);
                        local v872 = math.round(v870 * 100) / 100;
                        local v873 = tostring(v872);

                        if v870 > 0 then
                            v873 = "+" .. v873;
                        end;

                        Text.Text = v873 .. ((v871 == "BaseDamage" and true or StatData.Flat[v871] == true) and "" or "%");
                        u859.Right.Delta.Text.TextColor3 = v870 > 0 and u2.GreenText or u2.RedText;
                        u859.Right.Delta.BackgroundColor3 = v870 > 0 and u2.Green or u2.Red;
                    end;

                    u859.BackgroundTransparency = v870 and 0.93 or (v861 % 2 == 1 and 0.975 or 1);
                    u859.BackgroundColor3 = v870 and u2.Gold or Color3.fromRGB(255, 240, 210);
                    task.defer(function() -- Line: 4269
                        -- upvalues: u859 (ref), u848 (copy)
                        if u859.Parent then
                            local v874 = u848.StageScale or 1;
                            local v875 = 30 + u859.Label.AbsoluteSize.X / v874 + 8;
                            local v876 = 238 - u859.Right.AbsoluteSize.X / v874 - 14;
                            u859.Dots.Position = UDim2.fromOffset(v875, 8);
                            u859.Dots.Size = UDim2.fromOffset(math.max(v876 - v875, 0), 14);
                        end;
                    end);
                end;
            end;

            for _, child in v856:GetChildren() do
                if child:IsA("Frame") and (child.Name ~= "Rule" and (child.Name ~= "Gap" and not v857[child.Name])) then
                    child:Destroy();
                end;
            end;

            v856.Visible = next(v857) ~= nil;
            u848:FitRule(v856.Rule, 0);
        end;
    end;

    local Hint = u848.CharacterPage.Stats.Hint;
    Hint.Visible = LedgerPreview and v851 and true or false;

    if Hint.Visible then
        Hint.Text.Text = `With {v851.ItemName}`;
        Hint.Text.TextColor3 = u2.Lilac;
    end;
end;

function u47.ReforgeActive(p877) -- Line: 4297
    local v878;

    if p877.ReforgeOpen == true and (p877.Page == "Reforge" and p877.InventoryUI ~= nil) then
        v878 = p877.InventoryUI.Visible;
    else
        v878 = false;
    end;

    return v878;
end;

function u47.CanReforge(p879, p880) -- Line: 4301
    -- upvalues: ItemsData (copy), PrefixData (copy)
    if not p880 then
        return false;
    end;

    if p880.SlotProxy then
        p880 = getmetatable(p880).__index or p880;
    end;

    local v881 = ItemsData[p880.ItemId];
    local v882;

    if v881 == nil or v881.IsEquipment ~= true or PrefixData.Group(p880.Category or v881.Category) == nil then
        v882 = false;
    else
        v882 = p879:ItemContext(p880) == "Bag";
    end;

    return v882;
end;

function u47.OnStone(p883, p884) -- Line: 4308
    if p884 and p884.SlotProxy then
        p884 = getmetatable(p884).__index or p884;
    end;

    local v885;

    if p884 == nil then
        v885 = false;
    elseif p883.ReforgeItem == p884 and p883.Page == "Reforge" then
        v885 = true;
    elseif p883.AwakenItem == p884 then
        v885 = p883.Page == "Awaken";
    else
        v885 = false;
    end;

    return v885;
end;

function u47.MarkStone(p886, p887, p888) -- Line: 4313
    -- upvalues: AwakenData (copy), u2 (copy)
    local v889;

    if p887 then
        v889 = p887:FindFirstChild("Stone");
    else
        v889 = p887;
    end;

    if not v889 then
        return;
    end;

    local v890 = p886:OnStone(p888);
    v889.Visible = v890;

    if v890 then
        local v891 = p886.Page == "Awaken";
        p887.Socket.ImageColor3 = v891 and AwakenData.Glow or u2.Stone;
        local Glyph = v889:FindFirstChild("Glyph");

        if Glyph then
            Glyph.Image = v891 and "rbxassetid://122772733853943" or "rbxassetid://131770839906860";
        end;

        v889.ImageColor3 = v891 and AwakenData.Glow or u2.Stone;
    end;
end;

function u47.MarkStones(p892) -- Line: 4329
    -- upvalues: u2 (copy)
    for _, v in pairs(p892.Items) do
        local ItemFrame = v.ItemFrame;

        if ItemFrame and (v.ClassName ~= "Gold" and ItemFrame:FindFirstChild("Stone")) then
            p892:MarkStone(ItemFrame, v);

            if not p892:OnStone(v) and p892.HoveredItem ~= v then
                ItemFrame.Socket.ImageColor3 = u2.Bone;
            end;
        end;
    end;

    p892:RefreshEquipmentSlots();
end;

function u47.PrefixedName(p893, p894, p895, p896) -- Line: 4342
    -- upvalues: AwakenData (copy), PrefixData (copy)
    local v897 = p895 and (p895.ItemName or p895.Name) or (p894 and (p894.ItemName or (p894.Name or "?")) or "?");

    if p896 or p894 and p894.Awakened then
        v897 = `<font color="{AwakenData.Hex}">{v897}</font>`;
    end;

    local v898 = p894 and p894.Prefix;

    if v898 then
        local Category = p894.Category;

        if Category then
            p895 = Category;
        elseif p895 then
            p895 = p895.Category;
        end;

        v898 = PrefixData.Find(p895, p894.Prefix);
    end;

    if v898 then
        return `<font color="{PrefixData.Qualities[v898.Quality].Hex}">{v898.Key}</font> {v897}`;
    end;

    return v897;
end;

function u47.GetRequestRemote(p899) -- Line: 4352
    -- upvalues: ReplicatedStorage (copy)
    for _, child in ipairs(ReplicatedStorage.Remotes:GetChildren()) do
        if child.Name == "RequestPlayer" and child:IsA("RemoteFunction") then
            return child;
        end;
    end;
end;

function u47.OpenReforge(p900, p901) -- Line: 4360
    p900.ReforgeOpen = true;
    p900.ReforgeLevel = type(p901) == "table" and (tonumber(p901.Level) or 1) or 1;

    if p900.ReforgeItem and p900.Items[p900.ReforgeItem.Instance] ~= p900.ReforgeItem then
        p900.ReforgeItem = nil;
    end;

    p900:Open("Reforge");
end;

function u47.CloseReforge(p902) -- Line: 4369
    p902.ReforgeOpen = false;
    p902.ReforgeItem = nil;
    p902.ReforgeBefore = nil;
    p902.ReforgeBeforeName = nil;
    p902.ReforgeSpin = nil;
    p902.ReforgeConfirm = nil;

    if p902.Page == "Reforge" and p902.InventoryUI then
        p902:SetPage("Character", true);
    end;
end;

function u47.PlaceOnStone(p903, p904) -- Line: 4381
    -- upvalues: AmbienceHandler (copy), TweenInfo_new_ret2 (copy), TweenService (copy)
    if p904.SlotProxy then
        p904 = getmetatable(p904).__index or p904;
    end;

    if p903.ReforgeBusy or not p903:CanReforge(p904) then
        p903.Fx:Play("Denied");

        return false;
    end;

    if p903.ReforgeItem ~= p904 then
        p903.ReforgeItem = p904;
        p903.ReforgeBefore = nil;
        p903.ReforgeBeforeName = nil;
        p903.ReforgeConfirm = nil;
    end;

    p903.Fx:Play("Click");
    AmbienceHandler:PlaySound("EquipItem", true);
    local Cell = p903.Side.Reforge.Cell;
    Cell.FXScale.Scale = 0.86;
    TweenService:Create(Cell.FXScale, TweenInfo_new_ret2, {
        Scale = 1
    }):Play();
    p903:MarkStones();
    p903:RefreshReforge();

    return true;
end;

function u47.StyleReforgeButton(p905, p906, p907, p908) -- Line: 4403
    -- upvalues: u2 (copy)
    local ReforgeButton = p905.Side.Reforge.ReforgeButton;
    ReforgeButton:SetAttribute("Disabled", not p906);
    ReforgeButton.Row.Sep.Visible = p907;
    ReforgeButton.Row.Coin.Visible = p907;
    ReforgeButton.Row.Cost.Visible = p907;
    ReforgeButton.Row.Label.TextColor3 = p906 and Color3.fromRGB(251, 231, 181) or Color3.fromRGB(150, 140, 120);
    ReforgeButton.Row.Cost.TextColor3 = p908 and u2.GoldHot or u2.Short;
    ReforgeButton.Fill.BackgroundColor3 = p906 and Color3.fromRGB(59, 42, 18) or Color3.fromRGB(34, 30, 26);
    ReforgeButton.Fill.Under.ImageTransparency = p906 and 0.45 or 0.9;

    if p905.SetReforgeHot then
        p905.SetReforgeHot(p906);
    end;
end;

function u47.TopPrefix(p909, p910) -- Line: 4418
    -- upvalues: ItemsData (copy), PrefixData (copy)
    local v911;

    if p910 then
        v911 = ItemsData[p910.ItemId];
    else
        v911 = p910;
    end;

    local v912 = p910 and p910.Prefix;

    if v912 then
        local Category = p910.Category;

        if Category then
            v911 = Category;
        elseif v911 then
            v911 = v911.Category;
        end;

        v912 = PrefixData.Find(v911, p910.Prefix);
    end;

    local v913;

    if v912 == nil then
        v913 = false;
    else
        v913 = v912.Quality >= #PrefixData.Qualities;
    end;

    return v913, v912;
end;

function u47.StyleReforgeConfirm(p914) -- Line: 4424
    -- upvalues: PrefixData (copy), u2 (copy)
    local Reforge = p914.Side.Reforge;
    local _, v915 = p914:TopPrefix(p914.ReforgeItem);

    if v915 then
        v915 = PrefixData.Qualities[v915.Quality];
    end;

    local ReforgeConfirm = p914.ReforgeConfirm;
    local v916;

    if ReforgeConfirm then
        local v917 = ReforgeConfirm.Ready - os.clock();
        v916 = math.ceil(v917) or 0;
    else
        v916 = 0;
    end;

    Reforge.ReforgeButton.Row.Label.Text = v916 > 0 and (`ARE YOU SURE? ({v916})` or "ARE YOU SURE?") or "ARE YOU SURE?";
    p914:StyleReforgeButton(v916 <= 0, false, true);
    Reforge.Note.Text = `Your {v915 and (v915.Name or "best") or "best"} prefix will be lost.`;
    Reforge.Note.TextColor3 = v915 and v915.Colour or u2.Short;
end;

function u47.RefreshReforge(u918) -- Line: 4436
    -- upvalues: clearChildren (copy), ItemsData (copy), u2 (copy), Rarities (copy), Color3_new_ret (copy), u3 (copy), ItemGlyphs (copy), paintArt (copy), u6 (copy), u4 (copy), PrefixData (copy), StatData (copy), UI (copy), u5 (copy)
    if not u918.Side then
        return;
    end;

    local Reforge = u918.Side.Reforge;
    Reforge.ReforgeButton.Row.Label.Text = "REFORGE";
    local ReforgeItem = u918.ReforgeItem;

    if ReforgeItem and (not ReforgeItem.Instance or u918.Items[ReforgeItem.Instance] ~= ReforgeItem) then
        u918.ReforgeItem = nil;
        ReforgeItem = nil;
    end;

    local GoldItem = u918:GetGoldItem();
    local v919 = GoldItem and GoldItem.Quantity or 0;
    Reforge.Purse.Amount.Text = tostring(v919);
    local Info = Reforge.Info;
    clearChildren(Info.Chips);
    clearChildren(Reforge.Rows);
    local v920;

    if ReforgeItem then
        v920 = ItemsData[ReforgeItem.ItemId];
    else
        v920 = ReforgeItem;
    end;

    if not v920 then
        Reforge.Glow.ImageColor3 = u2.Bone;
        Reforge.Glow.ImageTransparency = 0.86;
        Reforge.Cell.Socket.ImageTransparency = 0.35;
        Reforge.Cell.Rarity.Visible = false;
        Reforge.Cell.Glyph.Image = "rbxassetid://131770839906860";
        Reforge.Cell.Glyph.ImageColor3 = u2.Faint;
        Reforge.Tier["Pip" .. 1].Visible = false;
        Reforge.Tier["Pip" .. 2].Visible = false;
        Reforge.Tier["Pip" .. 3].Visible = false;
        Reforge.Tier["Pip" .. 4].Visible = false;
        Reforge.Tier["Pip" .. 5].Visible = false;
        Info.Eyebrow.Text = "NOTHING ON THE STONE";
        Info.Eyebrow.TextColor3 = u2.Muted;
        Info.ItemName.Text = "Pick a piece of gear";
        Info.ItemName.TextColor3 = u2.Faint;
        Info.Sub.Visible = true;
        Info.Chips.Visible = false;
        Reforge.PrefixRule.State.Text = "";
        Reforge.Prefix.Well.ImageColor3 = u2.Bone;
        Reforge.Prefix.PrefixName.Text = "None";
        Reforge.Prefix.PrefixName.TextColor3 = u2.Faint;
        Reforge.Prefix.Adds.Text = "";
        Reforge.Prefix.Rivet.Visible = false;
        Reforge.StatsRule.Versus.Visible = false;
        Reforge.Empty.Visible = true;
        Reforge.Note.Text = "Rolls a new prefix. The old one is lost.";
        Reforge.Note.TextColor3 = u2.Dim;
        u918:StyleReforgeButton(false, false, true);
        u918:FitRule(Reforge.PrefixRule);
        u918:FitRule(Reforge.StatsRule);

        return;
    end;

    local v921 = Rarities[v920.Tier or 1] or Rarities[1];
    local Color = v921.Color;
    local v922 = Color:Lerp(Color3_new_ret, 0.35);
    Reforge.Glow.ImageColor3 = Color;
    Reforge.Glow.ImageTransparency = 0.62;
    Reforge.Cell.Socket.ImageTransparency = 0;
    Reforge.Cell.Rarity.Visible = true;
    Reforge.Cell.Rarity.ImageColor3 = Color;
    local Glyph = Reforge.Cell.Glyph;
    local v923;

    if v920 then
        v923 = ItemGlyphs.For(v920);
    else
        v923 = u3.Material;
    end;

    Glyph.Image = v923;
    Reforge.Cell.Glyph.ImageColor3 = Color:Lerp(Color3_new_ret, 0.38);
    paintArt(Reforge.Cell.Glyph, v920);

    for i = 1, 5 do
        local v924 = Reforge.Tier["Pip" .. i];
        v924.Visible = i <= math.max(v920.Tier or 1, 1);
        v924.ImageColor3 = v922;
        local _ = i;
    end;

    Info.Eyebrow.Text = `{string.upper(v921.Name or "")}  ·  TIER {u6[v920.Tier or 1] or tostring(v920.Tier)}`;
    Info.Eyebrow.TextColor3 = Color:Lerp(Color3_new_ret, 0.5);
    Info.ItemName.Text = u918:PrefixedName(ReforgeItem, v920);
    Info.ItemName.TextColor3 = v922;
    Info.Sub.Visible = false;
    Info.Chips.Visible = true;
    u918:AddChip(Info.Chips, u4[v920.Category] or string.upper(v920.Category or ""), u2.Body, u2.Bone, 1);

    if ReforgeItem.Equipped then
        u918:AddChip(Info.Chips, "WORN", u2.GreenText, u2.Green, 2);
    end;

    local v925, v926 = PrefixData.Resolve(ReforgeItem.Category or v920.Category, ReforgeItem.Prefix, v920.Tier, u918:PrefixSources(v920, ReforgeItem));
    local v927;

    if v926 then
        v927 = PrefixData.Qualities[v926.Quality];
    else
        v927 = v926;
    end;

    Reforge.PrefixRule.State.Text = v927 and (string.upper(v927.Name or "") or "") or "";
    Reforge.PrefixRule.State.TextColor3 = v927 and v927.Colour or u2.Muted;
    Reforge.Prefix.Well.ImageColor3 = v927 and v927.Well or u2.Bone;
    Reforge.Prefix.PrefixName.Text = v926 and (v926.Key or "None") or "None";
    Reforge.Prefix.PrefixName.TextColor3 = v927 and v927.Colour or u2.Faint;
    Reforge.Prefix.Rivet.Visible = true;

    if v925 then
        local v928 = { (`<font color="{v926.Percent > 0 and "#facc15" or "#ff8a80"}">{v926.Percent > 0 and "+" or ""}{v926.Percent}%</font> to its stats`) };

        for _, v in u918:SortStatKeys(v925) do
            local v929 = v925[v];
            local v930 = math.round(v929 * 100) / 100;
            local v931 = tostring(v930);

            if v929 > 0 then
                v931 = "+" .. v931;
            end;

            local v932 = `<font color="{v929 > 0 and "#facc15" or "#ff8a80"}">{v931 .. ((v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%")}</font> {v == "BaseDamage" and "Base Damage" or (v == "InitiativeBonus" and "Initiative" or (StatData.Stats[v] or string.gsub(v, "(%l)(%u)", "%1 %2")))}`;
            table.insert(v928, v932);
        end;

        Reforge.Prefix.Adds.Text = table.concat(v928, "   <font color=\"#6f685c\">·</font>   ");
        Reforge.Prefix.Adds.TextColor3 = u2.Body;
    else
        Reforge.Prefix.Adds.Text = next(u918:PrefixSources(v920, ReforgeItem)) and "Reforge to roll one." or "Nothing to sharpen: this piece has no stats.";
        Reforge.Prefix.Adds.TextColor3 = u2.Dim;
    end;

    local PreviewStats = u918:GetPreviewStats(v920, ReforgeItem);
    local ReforgeBefore = u918.ReforgeBefore;
    local v933 = {};

    for i in pairs(PreviewStats) do
        v933[i] = true;
    end;

    for i in pairs(ReforgeBefore or {}) do
        v933[i] = true;
    end;

    local v934 = u918:SortStatKeys(v933);
    local ZIndex = Reforge.Rows.ZIndex;

    for i, v in v934 do
        local u935 = UI.InvCardStatTemplate:Clone();
        u935.Name = v;
        u935.LayoutOrder = i;
        u935.IconWell.Glyph.Image = u3[u5[v] or "Star"];
        u935.Label.Text = v == "BaseDamage" and "Base Damage" or (v == "InitiativeBonus" and "Initiative" or (StatData.Stats[v] or string.gsub(v, "(%l)(%u)", "%1 %2")));
        local v936 = PreviewStats[v] ~= nil;
        local Value = u935.Right.Value;
        local v937;

        if v936 then
            local v938 = PreviewStats[v];
            local v939 = math.round(v938 * 100) / 100;
            local v940 = tostring(v939);

            if v938 > 0 then
                v940 = "+" .. v940;
            end;

            v937 = v940 .. ((v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%") or "—";
        else
            v937 = "—";
        end;

        Value.Text = v937;
        u935.Right.Value.TextColor3 = v936 and u2.Value or u2.Dim;
        u935.Label.TextColor3 = v936 and u2.Body or u2.Dim;
        local v941 = ReforgeBefore and (math.round(((PreviewStats[v] or 0) - (ReforgeBefore[v] or 0)) * 100) / 100 or 0) or 0;
        u935.Right.Delta.Visible = v941 ~= 0;

        if v941 ~= 0 then
            local Delta = u935.Right.Delta;
            local v942 = math.abs(v941) * 100;
            local v943 = math.round(v942) / 100;
            Delta.Text = (v941 > 0 and "▲ " or "▼ ") .. tostring(v943) .. ((v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%");
            u935.Right.Delta.TextColor3 = v941 > 0 and u2.GreenText or u2.RedText;
        end;

        for _, descendant in u935:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = ZIndex + 1;
            end;
        end;

        u935.ZIndex = ZIndex;
        u935.Parent = Reforge.Rows;
        task.defer(function() -- Line: 4567
            -- upvalues: u935 (copy), u918 (copy)
            if u935.Parent then
                local v944 = u918.StageScale or 1;
                local v945 = 34 + u935.Label.TextBounds.X / v944 + 8;
                local v946 = u935.AbsoluteSize.X / v944 - u935.Right.AbsoluteSize.X / v944 - 8;
                u935.Dots.Position = UDim2.fromOffset(v945, 9);
                u935.Dots.Size = UDim2.fromOffset(math.max(v946 - v945, 0), 14);
            end;
        end);
    end;

    Reforge.Empty.Visible = #v934 == 0;
    Reforge.StatsRule.Versus.Visible = ReforgeBefore ~= nil;
    Reforge.StatsRule.Versus.Text = `VS {string.upper(u918.ReforgeBeforeName or "no prefix" or "")}`;
    local v947 = PrefixData.CostFor(v920.Tier, u918.ReforgeLevel);
    local v948 = v947 <= v919;
    Reforge.ReforgeButton.Row.Cost.Text = tostring(v947);
    local v949;

    if v948 then
        v949 = not u918.ReforgeBusy;
    else
        v949 = v948;
    end;

    u918:StyleReforgeButton(v949, true, v948);

    if v948 then
        if (u918.ReforgeLevel or 1) >= 2 then
            Reforge.Note.Text = "Steady Hand: it never rolls a flawed prefix.";
            Reforge.Note.TextColor3 = u2.Dim;
        else
            Reforge.Note.Text = "Rolls a new prefix. The old one is lost.";
            Reforge.Note.TextColor3 = u2.Dim;
        end;
    else
        Reforge.Note.Text = `You need {v947 - v919} more gold.`;
        Reforge.Note.TextColor3 = u2.Short;
    end;

    if u918.ReforgeConfirm and (u918.ReforgeConfirm.Item == ReforgeItem and (v948 and not u918.ReforgeBusy)) then
        u918:StyleReforgeConfirm();
    end;

    u918:FitRule(Reforge.PrefixRule);
    u918:FitRule(Reforge.StatsRule);
end;

function u47.SpinReforge(p950, p951, p952) -- Line: 4602
    -- upvalues: ItemsData (copy), PrefixData (copy), StatData (copy), GameSpeed (copy)
    local Reforge = p950.Side.Reforge;
    local v953 = ItemsData[p951.ItemId];
    local Category = p951.Category;

    if not Category then
        if v953 then
            Category = v953.Category;
        else
            Category = v953;
        end;
    end;

    local v954 = PrefixData.Group(Category);
    local v955 = v954 and PrefixData.Pools[v954] or {};
    local v956 = v953 and v953.ItemName or (p951.Name or "");
    local Category2 = p951.Category;

    if not Category2 then
        if v953 then
            Category2 = v953.Category;
        else
            Category2 = v953;
        end;
    end;

    local v957 = 0;
    local v958;

    if v953 then
        v958 = p950:PrefixSources(v953, p951) or {};
    else
        v958 = {};
    end;

    while p950.ReforgeSpin == p952 and #v955 > 0 do
        local v959 = v955[math.random(#v955)];
        local v960 = PrefixData.Qualities[v959.Quality];
        Reforge.Info.ItemName.Text = `<font color="{v960.Hex}">{v959.Key}</font> {v956}`;
        Reforge.Prefix.PrefixName.Text = v959.Key;
        Reforge.Prefix.PrefixName.TextColor3 = v960.Colour;
        Reforge.Prefix.Well.ImageColor3 = v960.Well;
        Reforge.PrefixRule.State.Text = string.upper(v960.Name or "");
        Reforge.PrefixRule.State.TextColor3 = v960.Colour;
        local v961 = PrefixData.Resolve(Category2, v959.Key, v953 and (v953.Tier or 1) or 1, v958) or {};
        local v962 = { (`<font color="{v959.Percent > 0 and "#facc15" or "#ff8a80"}">{v959.Percent > 0 and "+" or ""}{v959.Percent}%</font> to its stats`) };

        for _, v in p950:SortStatKeys(v961) do
            local v963 = v961[v] > 0 and "#facc15" or "#ff8a80";
            local v964 = v961[v];
            local v965 = math.round(v964 * 100) / 100;
            local v966 = tostring(v965);

            if v964 > 0 then
                v966 = "+" .. v966;
            end;

            local v967 = `<font color="{v963}">{v966 .. ((v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%")}</font> {v == "BaseDamage" and "Base Damage" or (v == "InitiativeBonus" and "Initiative" or (StatData.Stats[v] or string.gsub(v, "(%l)(%u)", "%1 %2")))}`;
            table.insert(v962, v967);
        end;

        Reforge.Prefix.Adds.Text = table.concat(v962, "   <font color=\"#6f685c\">·</font>   ");
        Reforge.Cell.Glyph.Rotation = math.random(-9, 9);
        Reforge.Cell.FXScale.Scale = 0.93 + math.random() * 0.05;
        v957 = v957 + 1;

        if v957 % 2 == 0 then
            p950.Fx:Play("Hover");
        end;

        task.wait(GameSpeed.Time(0.07));
    end;

    Reforge.Cell.Glyph.Rotation = 0;
end;

function u47.RevealReforge(p968, p969) -- Line: 4637
    -- upvalues: PrefixData (copy), GameSpeed (copy), TweenService (copy), TweenInfo_new_ret2 (copy), Color3_new_ret (copy)
    local Reforge = p968.Side.Reforge;
    local v970 = p969.Prefix and PrefixData.Find(p969.Category, p969.Prefix);
    local v971;

    if v970 then
        v971 = PrefixData.Qualities[v970.Quality];
    else
        v971 = v970;
    end;

    local Cell = Reforge.Cell;
    Cell.Flash.BackgroundTransparency = 0.2;
    TweenService:Create(Cell.Flash, TweenInfo.new(GameSpeed.Time(0.5)), {
        BackgroundTransparency = 1
    }):Play();
    Cell.FXScale.Scale = 1.14;
    TweenService:Create(Cell.FXScale, TweenInfo_new_ret2, {
        Scale = 1
    }):Play();

    if v971 then
        local ImageColor3 = Reforge.Glow.ImageColor3;
        Reforge.Glow.ImageColor3 = v971.Colour;
        Reforge.Glow.ImageTransparency = 0.25;
        TweenService:Create(Reforge.Glow, TweenInfo.new(GameSpeed.Time(0.9), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 0.62,
            ImageColor3 = ImageColor3
        }):Play();
    end;

    p968.Fx:Play("Reforge");

    if v970 and v970.Quality >= 3 then
        p968.Fx:Play("Craft");
        local Colour = v971.Colour;

        for i = 1, v970.Quality >= 4 and 16 or 9 do
            p968.Fx:Spark(Cell.Sparks, function() -- Line: 4657
                -- upvalues: Colour (copy), Color3_new_ret (ref)
                return Colour:Lerp(Color3_new_ret, math.random() * 0.4);
            end, 46, { 3, 4, 5 });
            local _ = i;
        end;
    end;
end;

function u47.ReforgeSelected(u972) -- Line: 4664
    -- upvalues: ItemsData (copy), PrefixData (copy), u2 (copy), GameSpeed (copy), AmbienceHandler (copy)
    local ReforgeItem = u972.ReforgeItem;

    if not ReforgeItem or u972.ReforgeBusy then
        return;
    end;

    local v973 = ItemsData[ReforgeItem.ItemId];
    local v974 = v973 and (PrefixData.CostFor(v973.Tier, u972.ReforgeLevel) or 0) or 0;
    local GoldItem = u972:GetGoldItem();

    if not (v973 and (GoldItem and (GoldItem.Quantity or 0) >= v974)) then
        u972.Fx:Play("Denied");
        u972:ShowFloatingText("Not enough gold", u2.RedText);

        return;
    end;

    if u972:TopPrefix(ReforgeItem) then
        local ReforgeConfirm = u972.ReforgeConfirm;

        if not ReforgeConfirm or ReforgeConfirm.Item ~= ReforgeItem then
            local u975 = {
                Item = ReforgeItem,
                Ready = os.clock() + 5
            };
            u972.ReforgeConfirm = u975;
            u972.Fx:Play("Click");
            u972:StyleReforgeConfirm();
            task.spawn(function() -- Line: 4682
                -- upvalues: u975 (copy), u972 (copy)
                local v976 = u975.Ready - os.clock();
                local math_ceil_ret = math.ceil(v976);

                while u972.ReforgeConfirm == u975 and os.clock() < u975.Ready + 3 do
                    task.wait(0.1);
                    local v977 = u975.Ready - os.clock();
                    local math_ceil_ret2 = math.ceil(v977);
                    local math_max_ret = math.max(math_ceil_ret2, 0);

                    if math_max_ret == math_ceil_ret or (u972.ReforgeConfirm ~= u975 or (u972.ReforgeBusy or u972.Page ~= "Reforge")) then
                        math_max_ret = math_ceil_ret;
                    else
                        u972:StyleReforgeConfirm();
                    end;

                    math_ceil_ret = math_max_ret;
                end;

                if u972.ReforgeConfirm == u975 then
                    u972.ReforgeConfirm = nil;

                    if not u972.ReforgeBusy and u972.Page == "Reforge" then
                        u972:RefreshReforge();
                    end;
                end;
            end);

            return;
        end;

        if os.clock() < ReforgeConfirm.Ready then
            u972.Fx:Play("Denied");

            return;
        end;
    end;

    u972.ReforgeConfirm = nil;
    local RequestRemote = u972:GetRequestRemote();

    if not RequestRemote then
        return;
    end;

    u972:HideCard();
    u972.ReforgeBusy = true;
    local PreviewStats = u972:GetPreviewStats(v973, ReforgeItem);
    local Prefix = ReforgeItem.Prefix;
    local u978 = (u972.ReforgeToken or 0) + 1;
    u972.ReforgeToken = u978;
    u972.ReforgeSpin = u978;
    u972:StyleReforgeButton(false, true, true);
    task.spawn(function() -- Line: 4717
        -- upvalues: u972 (copy), ReforgeItem (copy), u978 (copy)
        u972:SpinReforge(ReforgeItem, u978);
    end);
    local os_clock_ret = os.clock();
    local v979, v980 = RequestRemote:InvokeServer("Reforge", {
        Item = ReforgeItem.Instance
    });
    local v981 = GameSpeed.Time(0.65) - (os.clock() - os_clock_ret);

    if v981 > 0 then
        task.wait(v981);
    end;

    if v979 then
        local v982 = os.clock() + 1.5;

        while ReforgeItem.Prefix ~= v980 and os.clock() < v982 do
            task.wait();
        end;

        task.wait();
    end;

    if u972.ReforgeToken ~= u978 then
        return;
    end;

    u972.ReforgeSpin = nil;
    u972.ReforgeBusy = false;

    if v979 and u972.ReforgeItem == ReforgeItem then
        u972.ReforgeBefore = PreviewStats;
        u972.ReforgeBeforeName = Prefix;
        u972:RefreshReforge();
        u972:RevealReforge(ReforgeItem);
    else
        if not v979 then
            AmbienceHandler:PlaySound("FailError", true);
            u972:ShowFloatingText(type(v980) == "string" and v980 and v980 or "Could not reforge", u2.RedText);
        end;

        u972:RefreshReforge();
    end;

    u972:RefreshGold();
end;

function u47.AwakenActive(p983) -- Line: 4751
    local v984;

    if p983.AwakenOpen == true and (p983.Page == "Awaken" and p983.InventoryUI ~= nil) then
        v984 = p983.InventoryUI.Visible;
    else
        v984 = false;
    end;

    return v984;
end;

function u47.CanAwaken(p985, p986) -- Line: 4755
    -- upvalues: ItemsData (copy), AwakenData (copy)
    if not p986 then
        return false;
    end;

    if p986.SlotProxy then
        p986 = getmetatable(p986).__index or p986;
    end;

    local v987 = AwakenData.Eligible(ItemsData[p986.ItemId]) and not p986.Awakened and p985:ItemContext(p986) == "Bag";

    return v987;
end;

function u47.CoreCount(p988) -- Line: 4762
    -- upvalues: AwakenData (copy)
    local v989 = 0;

    for _, v in pairs(p988.Items) do
        if v.ItemId == AwakenData.CoreId then
            v989 = v989 + (v.Quantity or 0);
        end;
    end;

    return v989;
end;

function u47.OpenAwaken(p990) -- Line: 4772
    -- upvalues: u2 (copy), playFxSound (copy)
    if p990:GetState() ~= "Camp" then
        p990.Fx:Play("Denied");
        p990:ShowFloatingText("Awaken at camp", u2.RedText);

        return false;
    end;

    p990.AwakenOpen = true;

    if p990.AwakenItem and p990.Items[p990.AwakenItem.Instance] ~= p990.AwakenItem then
        p990.AwakenItem = nil;
    end;

    p990.Fx:Play("Click");
    playFxSound("VeinShimmer");
    p990:Open("Awaken");

    return true;
end;

function u47.CloseAwaken(p991) -- Line: 4788
    p991.AwakenOpen = false;
    p991.AwakenItem = nil;
    p991.AwakenBefore = nil;
    p991:HideAltar(true);

    if p991.Page == "Awaken" and p991.InventoryUI then
        p991:SetPage("Character", true);
    end;
end;

function u47.PlaceOnRoot(p992, p993) -- Line: 4798
    -- upvalues: AmbienceHandler (copy), TweenInfo_new_ret2 (copy), TweenService (copy)
    if p993.SlotProxy then
        p993 = getmetatable(p993).__index or p993;
    end;

    if p992.AwakenBusy or not p992:CanAwaken(p993) then
        p992.Fx:Play("Denied");

        return false;
    end;

    p992.AwakenItem = p993;
    p992.AwakenBefore = nil;
    p992.Fx:Play("Click");
    AmbienceHandler:PlaySound("EquipItem", true);
    local Cell = p992.Side.Awaken.Cell;
    Cell.FXScale.Scale = 0.86;
    TweenService:Create(Cell.FXScale, TweenInfo_new_ret2, {
        Scale = 1
    }):Play();
    p992:MarkStones();
    p992:RefreshAwaken();

    return true;
end;

function u47.StyleAwakenButton(p994, p995, p996, p997) -- Line: 4816
    -- upvalues: AwakenData (copy), u2 (copy)
    p995:SetAttribute("Disabled", not p996);
    local Cost = p995.Row.Cost;
    local v998 = math.max(p997, 0) > 0 and 1 or 0;
    Cost.Text = tostring(v998);
    p995.Row.Cost.TextColor3 = p997 > 0 and AwakenData.Colour or u2.Short;
    p995.Row.Label.TextColor3 = p996 and Color3.fromRGB(214, 250, 238) or Color3.fromRGB(130, 146, 140);
    p995.Fill.BackgroundColor3 = p996 and Color3.fromRGB(20, 48, 42) or Color3.fromRGB(28, 32, 30);
    p995.Fill.Under.ImageTransparency = p996 and 0.45 or 0.9;
    p995.Border.ImageColor3 = p996 and AwakenData.Glow or u2.Ghost;
end;

function u47.AwakenedStats(p999, p1000, p1001) -- Line: 4826
    -- upvalues: WeaponData (copy), AwakenData (copy)
    local PreviewStats = p999:GetPreviewStats(p1000, p1001);

    if p1001 and p1001.Awakened then
        return PreviewStats;
    end;

    local v1002 = p1000 and p1000.Weapon_ and WeaponData[p1000.Weapon_];
    local v1003 = {};

    for i, v in pairs(PreviewStats) do
        v1003[i] = v;
    end;

    if v1002 then
        for i, v in pairs(v1002.Stats or {}) do
            v1003[i] = (v1003[i] or 0) - v + AwakenData.ScaleValue(i, v);
        end;
    end;

    local v1004 = p1001 and (p1001.STATS_Stats and (p1001.GetStats and p1001:GetStats())) or (p1000 and p1000.Stats_ or {});

    for i, v in pairs(v1004) do
        if type(v) == "number" then
            v1003[i] = (v1003[i] or 0) - v + AwakenData.ScaleValue(i, v);
        end;
    end;

    return v1003;
end;

function u47.FillAwakenRows(p1005, p1006, p1007, p1008, p1009) -- Line: 4850
    -- upvalues: UI (copy), u3 (copy), u5 (copy), StatData (copy), u2 (copy), AwakenData (copy)
    for _, child in p1006:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local v1010 = {};

    for i in pairs(p1007) do
        v1010[i] = true;
    end;

    for i in pairs(p1008 or {}) do
        v1010[i] = true;
    end;

    local v1011 = p1005:SortStatKeys(v1010);

    for i, v in v1011 do
        local v1012 = UI.InvCardStatTemplate:Clone();
        v1012.Name = v;
        v1012.LayoutOrder = i;
        v1012.Size = UDim2.new(1, 0, 0, 30);
        v1012.IconWell.Glyph.Image = u3[u5[v] or "Star"];
        v1012.Label.Text = v == "BaseDamage" and "Base Damage" or (v == "InitiativeBonus" and "Initiative" or (StatData.Stats[v] or string.gsub(v, "(%l)(%u)", "%1 %2")));
        v1012.Label.TextColor3 = u2.Body;
        local v1013 = (p1008 or p1007)[v];
        local Value = v1012.Right.Value;
        local v1014;

        if v1013 == nil then
            v1014 = "—";
        else
            local v1015 = math.round(v1013 * 100) / 100;
            local v1016 = tostring(v1015);

            if v1013 > 0 then
                v1016 = "+" .. v1016;
            end;

            v1014 = v1016 .. ((v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%") or "—";
        end;

        Value.Text = v1014;
        v1012.Right.Value.TextColor3 = u2.Value;
        local v1017 = p1008 and (math.round(((p1008[v] or 0) - (p1007[v] or 0)) * 100) / 100 or 0) or 0;
        v1012.Right.Delta.Visible = v1017 ~= 0;

        if v1017 ~= 0 then
            local Delta = v1012.Right.Delta;
            local v1018 = math.abs(v1017) * 100;
            local v1019 = math.round(v1018) / 100;
            Delta.Text = (v1017 > 0 and "▲ " or "▼ ") .. tostring(v1019) .. ((v == "BaseDamage" and true or StatData.Flat[v] == true) and "" or "%");
            v1012.Right.Delta.TextColor3 = v1017 > 0 and AwakenData.Colour or u2.RedText;
        end;

        v1012.Dots.Visible = false;

        for _, descendant in v1012:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = p1009 + 1;
            end;
        end;

        v1012.ZIndex = p1009;
        v1012.Parent = p1006;
    end;

    return #v1011;
end;

function u47.RefreshAwaken(p1020) -- Line: 4889
    -- upvalues: AwakenData (copy), u2 (copy), clearChildren (copy), ItemsData (copy), Rarities (copy), Color3_new_ret (copy), u3 (copy), ItemGlyphs (copy), paintArt (copy), u6 (copy), u4 (copy)
    if not p1020.Side then
        return;
    end;

    if p1020:GetState() ~= "Camp" and p1020.AwakenOpen then
        p1020:CloseAwaken();

        return;
    end;

    local Awaken = p1020.Side.Awaken;
    local AwakenItem = p1020.AwakenItem;

    if AwakenItem and (not AwakenItem.Instance or p1020.Items[AwakenItem.Instance] ~= AwakenItem) then
        p1020.AwakenItem = nil;
        AwakenItem = nil;
    end;

    local v1021 = p1020:CoreCount();
    Awaken.Purse.Amount.Text = tostring(v1021);
    Awaken.Purse.Amount.TextColor3 = v1021 > 0 and AwakenData.Colour or u2.Short;
    local Info = Awaken.Info;
    clearChildren(Info.Chips);
    clearChildren(Awaken.Rows);
    local v1022;

    if AwakenItem then
        v1022 = ItemsData[AwakenItem.ItemId];
    else
        v1022 = AwakenItem;
    end;

    if not v1022 then
        Awaken.Glow.ImageColor3 = AwakenData.Glow;
        Awaken.Glow.ImageTransparency = 0.86;
        Awaken.Cell.Socket.ImageTransparency = 0.35;
        Awaken.Cell.Rarity.Visible = false;
        Awaken.Cell.Glyph.Image = "rbxassetid://122772733853943";
        Awaken.Cell.Glyph.ImageColor3 = u2.Faint;
        Awaken.Tier["Pip" .. 1].Visible = false;
        Awaken.Tier["Pip" .. 2].Visible = false;
        Awaken.Tier["Pip" .. 3].Visible = false;
        Awaken.Tier["Pip" .. 4].Visible = false;
        Awaken.Tier["Pip" .. 5].Visible = false;
        Info.Eyebrow.Text = "NOTHING ON THE ROOT";
        Info.Eyebrow.TextColor3 = u2.Muted;
        Info.ItemName.Text = "Pick a piece of gear";
        Info.ItemName.TextColor3 = u2.Faint;
        Info.Sub.Text = "Tier III or higher";
        Info.Sub.Visible = true;
        Info.Chips.Visible = false;
        Awaken.AwakenRule.State.Text = "";
        Awaken.Well.StateName.Text = "Dormant";
        Awaken.Well.StateName.TextColor3 = u2.Faint;
        Awaken.Well.Adds.Text = `<font color="{AwakenData.Hex}">+20%</font> to every stat`;
        Awaken.Well.Adds.TextColor3 = u2.Dim;
        Awaken.StatsRule.Versus.Visible = false;
        Awaken.Empty.Visible = true;
        Awaken.Note.Text = v1021 > 0 and "Once per piece. Uses the core." or "You need a Heartwood Core.";
        Awaken.Note.TextColor3 = v1021 > 0 and u2.Dim or u2.Short;
        p1020:StyleAwakenButton(Awaken.AwakenButton, false, v1021);
        p1020:FitRule(Awaken.AwakenRule);
        p1020:FitRule(Awaken.StatsRule);

        return;
    end;

    local v1023 = Rarities[v1022.Tier or 1] or Rarities[1];
    local Color = v1023.Color;
    local v1024 = Color:Lerp(Color3_new_ret, 0.35);
    Awaken.Glow.ImageColor3 = AwakenData.Glow;
    Awaken.Glow.ImageTransparency = 0.6;
    Awaken.Cell.Socket.ImageTransparency = 0;
    Awaken.Cell.Rarity.Visible = true;
    Awaken.Cell.Rarity.ImageColor3 = Color;
    local Glyph = Awaken.Cell.Glyph;
    local v1025;

    if v1022 then
        v1025 = ItemGlyphs.For(v1022);
    else
        v1025 = u3.Material;
    end;

    Glyph.Image = v1025;
    Awaken.Cell.Glyph.ImageColor3 = Color:Lerp(Color3_new_ret, 0.38);
    paintArt(Awaken.Cell.Glyph, v1022);

    for i = 1, 5 do
        local v1026 = Awaken.Tier["Pip" .. i];
        v1026.Visible = i <= math.max(v1022.Tier or 1, 1);
        v1026.ImageColor3 = v1024;
        local _ = i;
    end;

    Info.Eyebrow.Text = `{string.upper(v1023.Name or "")}  ·  TIER {u6[v1022.Tier or 1] or tostring(v1022.Tier)}`;
    Info.Eyebrow.TextColor3 = Color:Lerp(Color3_new_ret, 0.5);
    Info.ItemName.Text = p1020:PrefixedName(AwakenItem, v1022);
    Info.ItemName.TextColor3 = v1024;
    Info.Sub.Visible = false;
    Info.Chips.Visible = true;
    p1020:AddChip(Info.Chips, u4[v1022.Category] or string.upper(v1022.Category or ""), u2.Body, u2.Bone, 1);

    if AwakenItem.Equipped then
        p1020:AddChip(Info.Chips, "WORN", u2.GreenText, u2.Green, 2);
    end;

    local PreviewStats = p1020:GetPreviewStats(v1022, AwakenItem);
    local v1027 = p1020:AwakenedStats(v1022, AwakenItem);
    Awaken.AwakenRule.State.Text = AwakenItem.Awakened and "AWAKENED" or "DORMANT";
    Awaken.AwakenRule.State.TextColor3 = AwakenItem.Awakened and AwakenData.Colour or u2.Muted;
    Awaken.Well.StateName.Text = "Awakened";
    Awaken.Well.StateName.TextColor3 = AwakenData.Colour;
    Awaken.Well.Adds.Text = `<font color="{AwakenData.Hex}">+20%</font> to every stat   <font color="#6f685c">·</font>   heartwood name`;
    Awaken.Well.Adds.TextColor3 = u2.Body;
    local v1028 = p1020:FillAwakenRows(Awaken.Rows, PreviewStats, v1027, Awaken.Rows.ZIndex);
    Awaken.Empty.Visible = v1028 == 0;
    Awaken.StatsRule.Versus.Visible = true;
    Awaken.StatsRule.Versus.Text = "AWAKENED";
    local v1029;

    if v1021 > 0 then
        v1029 = not AwakenItem.Awakened and not p1020.AwakenBusy;
    else
        v1029 = false;
    end;

    p1020:StyleAwakenButton(Awaken.AwakenButton, v1029, v1021);

    if AwakenItem.Awakened then
        Awaken.Note.Text = "Already awakened. Pick another piece.";
        Awaken.Note.TextColor3 = AwakenData.Colour;
    elseif v1021 <= 0 then
        Awaken.Note.Text = "You need a Heartwood Core.";
        Awaken.Note.TextColor3 = u2.Short;
    else
        Awaken.Note.Text = "Once per piece. Uses the core.";
        Awaken.Note.TextColor3 = u2.Dim;
    end;

    p1020:FitRule(Awaken.AwakenRule);
    p1020:FitRule(Awaken.StatsRule);
end;

function u47.AltarFrames(p1030) -- Line: 4993
    local v1031 = p1030.Main and p1030.Main.Parent;
    local v1032;

    if v1031 then
        v1032 = v1031:FindFirstChild("Altar");
    else
        v1032 = v1031;
    end;

    if v1031 then
        v1031 = v1031:FindFirstChild("AltarDim");
    end;

    return v1032, v1031;
end;

function u47.ShowAltar(p1033) -- Line: 4998
    -- upvalues: ItemsData (copy), u2 (copy), Rarities (copy), u3 (copy), ItemGlyphs (copy), paintArt (copy), Color3_new_ret (copy), AwakenData (copy), u6 (copy), TweenInfo_new_ret (copy), TweenService (copy), TweenInfo_new_ret2 (copy), playFxSound (copy)
    local AwakenItem = p1033.AwakenItem;

    if not AwakenItem or p1033.AwakenBusy then
        return;
    end;

    local u1034 = ItemsData[AwakenItem.ItemId];

    if not u1034 or AwakenItem.Awakened then
        return;
    end;

    if p1033:CoreCount() <= 0 then
        p1033.Fx:Play("Denied");
        p1033:ShowFloatingText("You need a Heartwood Core", u2.RedText);

        return;
    end;

    local v1035, v1036 = p1033:AltarFrames();

    if not v1035 then
        return;
    end;

    p1033:HideCard();
    local Content = v1035.Content;
    local v1037 = Rarities[u1034.Tier or 1] or Rarities[1];
    local Color = v1037.Color;
    local PreviewStats = p1033:GetPreviewStats(u1034, AwakenItem);
    local v1038 = p1033:AwakenedStats(u1034, AwakenItem);

    local function cell(p1039, p1040, p1041) -- Line: 5016
        -- upvalues: u1034 (copy), u3 (ref), ItemGlyphs (ref), paintArt (ref)
        p1039.Socket.ImageTransparency = 0;
        p1039.Rarity.Visible = true;
        p1039.Rarity.ImageColor3 = p1040;
        local Glyph = p1039.Glyph;
        local v1042 = u1034;
        local v1043;

        if v1042 then
            v1043 = ItemGlyphs.For(v1042);
        else
            v1043 = u3.Material;
        end;

        Glyph.Image = v1043;
        p1039.Glyph.ImageColor3 = p1041;
        paintArt(p1039.Glyph, u1034);
        p1039.FXScale.Scale = 1;
        p1039.Flash.BackgroundTransparency = 1;
    end;

    local NowCell = Content.NowCell;
    local v1044 = Color:Lerp(Color3_new_ret, 0.38);
    NowCell.Socket.ImageTransparency = 0;
    NowCell.Rarity.Visible = true;
    NowCell.Rarity.ImageColor3 = Color;
    local Glyph = NowCell.Glyph;
    local v1045;

    if u1034 then
        v1045 = ItemGlyphs.For(u1034);
    else
        v1045 = u3.Material;
    end;

    Glyph.Image = v1045;
    NowCell.Glyph.ImageColor3 = v1044;
    paintArt(NowCell.Glyph, u1034);
    NowCell.FXScale.Scale = 1;
    NowCell.Flash.BackgroundTransparency = 1;
    local AfterCell = Content.AfterCell;
    local Deep = AwakenData.Deep;
    local v1046 = AwakenData.Glow:Lerp(Color3_new_ret, 0.3);
    AfterCell.Socket.ImageTransparency = 0;
    AfterCell.Rarity.Visible = true;
    AfterCell.Rarity.ImageColor3 = Deep;
    local Glyph2 = AfterCell.Glyph;
    local v1047;

    if u1034 then
        v1047 = ItemGlyphs.For(u1034);
    else
        v1047 = u3.Material;
    end;

    Glyph2.Image = v1047;
    AfterCell.Glyph.ImageColor3 = v1046;
    paintArt(AfterCell.Glyph, u1034);
    AfterCell.FXScale.Scale = 1;
    AfterCell.Flash.BackgroundTransparency = 1;
    Content.NowGlow.ImageColor3 = Color;
    Content.NowGlow.ImageTransparency = 0.62;
    Content.AfterGlow.ImageColor3 = AwakenData.Glow;
    Content.AfterGlow.ImageTransparency = 0.62;
    Content.CoreGlow.ImageTransparency = 0.45;
    Content.CoreCell.FXScale.Scale = 1;
    Content.CoreCell.Glyph.ImageTransparency = 0;
    Content.CoreCell.Socket.ImageTransparency = 0;
    Content.CoreCell.Rarity.ImageTransparency = 0;
    Content.NowName.Text = p1033:PrefixedName(AwakenItem, u1034);
    Content.NowName.RichText = true;
    Content.NowName.TextColor3 = Color:Lerp(Color3_new_ret, 0.35);
    Content.AfterName.RichText = true;
    Content.AfterName.Text = p1033:PrefixedName(AwakenItem, u1034, true);
    Content.NowSub.Text = `{string.upper(v1037.Name or "")}  ·  TIER {u6[u1034.Tier or 1] or tostring(u1034.Tier)}`;
    Content.NowSub.TextColor3 = Color:Lerp(Color3_new_ret, 0.5);
    Content.AfterSub.Text = `{string.upper(v1037.Name or "")}  ·  TIER {u6[u1034.Tier or 1] or tostring(u1034.Tier)}  ·  AWAKENED`;
    Content.AfterSub.TextColor3 = AwakenData.Glow;
    p1033:FillAwakenRows(Content.NowRows, PreviewStats, nil, Content.NowRows.ZIndex);
    p1033:FillAwakenRows(Content.AfterRows, PreviewStats, v1038, Content.AfterRows.ZIndex);
    Content.CoreLabel.Text = `HEARTWOOD CORE  ·  {p1033:CoreCount()}`;
    p1033:StyleAwakenButton(Content.AwakenButton, true, p1033:CoreCount());
    Content.Note.Text = "Once per piece. It can\'t be undone.";
    v1035.Visible = true;
    v1036.Visible = true;
    v1036.BackgroundTransparency = 1;
    TweenService:Create(v1036, TweenInfo_new_ret, {
        BackgroundTransparency = 0.3
    }):Play();
    v1035.FXScale.Scale = 0.9;
    TweenService:Create(v1035.FXScale, TweenInfo_new_ret2, {
        Scale = 1
    }):Play();
    p1033.Fx:Play("Click");
    playFxSound("VeinShimmer");
    p1033.AltarOpen = true;
end;

function u47.HideAltar(u1048, p1049) -- Line: 5062
    -- upvalues: TweenInfo_new_ret (copy), TweenService (copy)
    local u1050, u1051 = u1048:AltarFrames();
    u1048.AltarOpen = false;

    if not u1050 then
        return;
    end;

    if p1049 then
        u1050.Visible = false;
        u1051.Visible = false;

        return;
    end;

    TweenService:Create(u1051, TweenInfo_new_ret, {
        BackgroundTransparency = 1
    }):Play();
    local v1052 = TweenService:Create(u1050.FXScale, TweenInfo_new_ret, {
        Scale = 0.92
    });
    v1052:Play();
    v1052.Completed:Connect(function() -- Line: 5073
        -- upvalues: u1048 (copy), u1050 (copy), u1051 (copy)
        if not u1048.AltarOpen then
            u1050.Visible = false;
            u1051.Visible = false;
        end;
    end);
end;

function u47.ConfirmAwaken(p1053) -- Line: 5081
    -- upvalues: playFxSound (copy), GameSpeed (copy), TweenService (copy), AwakenData (copy), AmbienceHandler (copy), u2 (copy)
    local AwakenItem = p1053.AwakenItem;

    if not (AwakenItem and (not p1053.AwakenBusy and p1053.AltarOpen)) then
        return;
    end;

    local RequestRemote = p1053:GetRequestRemote();

    if not RequestRemote then
        return;
    end;

    local Content = p1053:AltarFrames().Content;
    p1053.AwakenBusy = true;
    p1053:StyleAwakenButton(Content.AwakenButton, false, p1053:CoreCount());
    playFxSound("CaveWakes");
    TweenService:Create(Content.CoreCell.FXScale, TweenInfo.new(GameSpeed.Time(0.35), Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Scale = 0.2
    }):Play();
    TweenService:Create(Content.CoreCell.Glyph, TweenInfo.new(GameSpeed.Time(0.35)), {
        ImageTransparency = 1
    }):Play();
    TweenService:Create(Content.CoreCell.Socket, TweenInfo.new(GameSpeed.Time(0.3)), {
        ImageTransparency = 1
    }):Play();
    TweenService:Create(Content.CoreCell.Rarity, TweenInfo.new(GameSpeed.Time(0.3)), {
        ImageTransparency = 1
    }):Play();
    TweenService:Create(Content.CoreGlow, TweenInfo.new(GameSpeed.Time(0.35)), {
        ImageTransparency = 0.1
    }):Play();

    for _, v in { Content.LineL, Content.LineR } do
        v.BackgroundColor3 = Color3.new(1, 1, 1);
        TweenService:Create(v, TweenInfo.new(GameSpeed.Time(0.5)), {
            BackgroundColor3 = AwakenData.Glow
        }):Play();
    end;

    local os_clock_ret = os.clock();
    local v1054, v1055 = RequestRemote:InvokeServer("Awaken", {
        Item = AwakenItem.Instance
    });
    local v1056 = GameSpeed.Time(0.45) - (os.clock() - os_clock_ret);

    if v1056 > 0 then
        task.wait(v1056);
    end;

    if v1054 then
        local v1057 = os.clock() + 1.5;

        while not AwakenItem.Awakened and os.clock() < v1057 do
            task.wait();
        end;

        task.wait();
    end;

    p1053.AwakenBusy = false;

    if not v1054 then
        AmbienceHandler:PlaySound("FailError", true);
        p1053:ShowFloatingText(type(v1055) == "string" and v1055 and v1055 or "Could not awaken", u2.RedText);
        Content.CoreCell.FXScale.Scale = 1;
        Content.CoreCell.Glyph.ImageTransparency = 0;
        p1053:HideAltar();
        p1053:RefreshAwaken();

        return;
    end;

    p1053:RevealAwaken(Content);
    task.wait(GameSpeed.Time(1.1));
    p1053:HideAltar();
    p1053.AwakenItem = AwakenItem;
    p1053:RefreshAwaken();
    p1053:MarkStones();
    p1053:ShowFloatingText("Awakened", AwakenData.Colour);
end;

function u47.RevealAwaken(p1058, p1059) -- Line: 5132
    -- upvalues: GameSpeed (copy), TweenService (copy), TweenInfo_new_ret2 (copy), playFxSound (copy), AwakenData (copy), Color3_new_ret (copy)
    local AfterCell = p1059.AfterCell;
    AfterCell.Flash.BackgroundTransparency = 0.1;
    TweenService:Create(AfterCell.Flash, TweenInfo.new(GameSpeed.Time(0.6)), {
        BackgroundTransparency = 1
    }):Play();
    AfterCell.FXScale.Scale = 1.2;
    TweenService:Create(AfterCell.FXScale, TweenInfo_new_ret2, {
        Scale = 1
    }):Play();
    p1059.AfterGlow.ImageTransparency = 0.15;
    TweenService:Create(p1059.AfterGlow, TweenInfo.new(GameSpeed.Time(1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 0.55
    }):Play();
    p1058.Fx:Play("Craft");
    playFxSound("HaloChime");

    for i = 1, 14 do
        p1058.Fx:Spark(p1059.Sparks, function() -- Line: 5143
            -- upvalues: AwakenData (ref), Color3_new_ret (ref)
            return AwakenData.Glow:Lerp(Color3_new_ret, math.random() * 0.5);
        end, 46, { 3, 4, 5 });
        local _ = i;
    end;
end;

function u47.RefreshStash(p1060) -- Line: 5149
    local Stash = p1060.Vendors.Stash;
    local Stash2 = p1060.Side.Stash;
    local v1061 = 0;

    for _, v in pairs(Stash and (Stash.Items or {}) or {}) do
        if v.ItemFrame and v.ClassName ~= "Gold" then
            v1061 = v1061 + 1;
            v.ItemFrame.Visible = true;
        end;
    end;

    Stash2.Empty.Visible = v1061 == 0;

    if Stash and Stash.UI then
        p1060:OrganizeInventoryItems("Stash");
        p1060:FillEmptySlots(Stash.UI, v1061, 15, 5);
    end;

    local SendMats = Stash2:FindFirstChild("SendMats");

    if SendMats then
        local v1062 = 0;

        for _, v in p1060:MaterialsToSend() do
            v1062 = v1062 + (v.Quantity or 1);
        end;

        SendMats.Count.Text = tostring(v1062);
        SendMats.Label.TextTransparency = v1062 > 0 and 0 or 0.45;
        SendMats.Glyph.ImageTransparency = v1062 > 0 and 0 or 0.45;
    end;

    p1060:RefreshGoldDisplays();
end;

function u47.RefreshTrader(u1063) -- Line: 5177
    -- upvalues: u36 (ref), LocalPlayer (copy), HttpService (copy), ItemsData (copy), UI (copy), TweenInfo_new_ret (copy), TweenService (copy)
    if not u1063.Side then
        return;
    end;

    local Trader = u1063.Side.Trader;
    local ActiveMerchant = u1063:GetActiveMerchant();
    local u1064;

    if ActiveMerchant then
        u1064 = u1063.Vendors[ActiveMerchant];
    else
        u1064 = ActiveMerchant;
    end;

    local Amount = Trader.Purse.Amount;
    local v1065 = u1064 and (u1064.Instance:GetAttribute("Gold") or 0) or 0;
    Amount.Text = tostring(v1065);
    local Buyback = Trader.Buyback;

    if u1063.CardAnchor and u1063.CardAnchor.Parent == Buyback then
        u1063:HideCard();
    end;

    for _, child in Buyback:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local v1066;

    if u1064 then
        local Attribute = u1064.Instance:GetAttribute("Buyback_" .. (u36 and -1 or LocalPlayer.UserId));
        local success, result = pcall(function() -- Line: 5195
            -- upvalues: Attribute (copy), HttpService (ref)
            return Attribute and HttpService:JSONDecode(Attribute) or {};
        end);
        v1066 = success and result and result or {};
    else
        v1066 = {};
    end;

    for i, v in ipairs(v1066) do
        local u1067 = ItemsData[v.ItemId];
        local u1068 = UI.InvCellTemplate:Clone();
        u1068.Name = "Buyback" .. i;
        u1068.LayoutOrder = i;
        local v1069 = {
            ClassName = "Item",
            ItemId = v.ItemId,
            Quantity = v.Quantity
        };
        local v1070;

        if u1067 then
            v1070 = u1067.Tier;
        else
            v1070 = u1067;
        end;

        v1069.Tier = v1070;
        u1063:RenderCell(u1068, v1069);
        u1068.Price.Visible = true;
        u1068.Price.Amount.Text = tostring(v.Price * v.Quantity);
        u1068.MouseEnter:Connect(function() -- Line: 5209
            -- upvalues: u1067 (copy), u1063 (copy), u1068 (copy), TweenInfo_new_ret (ref), TweenService (ref), v (copy)
            if u1067 then
                u1063.Fx:Play("Hover");
                TweenService:Create(u1068.FXScale, TweenInfo_new_ret, {
                    Scale = 1.06
                }):Play();
                u1063:FillCardBody(u1063.Card.Body, u1067, {
                    Context = "Buyback",
                    Quantity = v.Quantity
                });
                u1063.Card.Body.Foot.Worth.Label.Text = "BUY BACK";
                u1063.Card.Body.Foot.Worth.Value.Text = tostring(v.Price * v.Quantity);
                u1063.Card.Body.Foot.Worth.Visible = true;
                u1063.Card.Body.Foot.Keys.Action1.Text = "BUY BACK";
                u1063.Card.Body.Foot.Keys.Key1.Visible = true;
                u1063.Card.Body.Foot.Keys.Action1.Visible = true;
                u1063:PlaceCard(u1068, u1067);
            end;
        end);
        u1068.MouseLeave:Connect(function() -- Line: 5223
            -- upvalues: u1068 (copy), TweenInfo_new_ret (ref), TweenService (ref), u1063 (copy)
            TweenService:Create(u1068.FXScale, TweenInfo_new_ret, {
                Scale = 1
            }):Play();

            if u1063.CardAnchor == u1068 then
                u1063:HideCard();
            end;
        end);
        u1068.Activated:Connect(function() -- Line: 5229
            -- upvalues: u1063 (copy), u1064 (copy), i (copy)
            u1063:BuybackItem(u1064.Name, i);
        end);
        u1068.Parent = Buyback;
    end;

    Trader.BuybackEmpty.Visible = #v1066 == 0;

    if u1064 and u1064.UI then
        u1063:OrganizeInventoryItems(ActiveMerchant);
    end;

    u1063:RefreshBag();
end;

function u47.PlaceCard(u1071, u1072, p1073) -- Line: 5241
    -- upvalues: script_CardHeader (copy)
    u1071.CardAnchor = u1072;
    u1071.CardItem = nil;
    u1071.CardToken = (u1071.CardToken or 0) + 1;
    local CardToken = u1071.CardToken;
    local Card = u1071.Card;
    u1071:PaintCard(Card, p1073, nil);

    if u1071.WornCard then
        u1071.WornCard.Visible = false;
        script_CardHeader.Stop(u1071.WornCard);
    end;

    Card.Visible = true;
    Card.Position = UDim2.fromOffset(-2000, 0);
    task.defer(function() -- Line: 5254
        -- upvalues: u1071 (copy), CardToken (copy), Card (copy), u1072 (copy)
        if u1071.CardToken ~= CardToken then
            return;
        end;

        local v1074 = Card.Body.AbsoluteSize.Y / (u1071.StageScale or 1) + 44;
        Card.Size = UDim2.fromOffset(404, v1074);
        local v1075, v1076 = u1071:StageSpace(u1072);
        local v1077 = v1075.X + v1076.X + 18;

        if v1077 + 404 > 1904 then
            v1077 = v1075.X - 404 - 18;
        end;

        local UDim2_fromOffset = UDim2.fromOffset;
        local v1078 = v1075.Y - 60;
        local math_max_ret = math.max(12, 1068 - v1074);
        Card.Position = UDim2_fromOffset(v1077, (math.clamp(v1078, 12, math_max_ret)));
    end);
end;

function u47.HoverRecipe(p1079, p1080, p1081) -- Line: 5268
    -- upvalues: TweenInfo_new_ret (copy), TweenService (copy)
    local ItemFrame = p1080.ItemFrame;

    if not ItemFrame then
        return;
    end;

    TweenService:Create(ItemFrame.Hover, TweenInfo_new_ret, {
        BackgroundTransparency = p1081 and 0.94 or 1
    }):Play();

    if p1081 then
        p1079.Fx:Play("Hover");
    end;
end;

function u47.RenderRecipeRow(u1082, u1083) -- Line: 5277
    -- upvalues: Rarities (copy), u3 (copy), ItemGlyphs (copy), Color3_new_ret (copy), paintArt (copy), u4 (copy), u6 (copy), upper (copy), clearChildren (copy), u2 (copy)
    local ItemFrame = u1083.ItemFrame;

    if not (ItemFrame and u1082.CraftView) then
        return;
    end;

    local v1084 = u1082:RecipeState(u1083);
    local v1085 = { v1084.Status, v1084.Short or 0, v1084.Mine and 1 or 0 };

    for _, v in v1084.Parts do
        local v1086 = `{v.Have}/{v.Need}`;
        table.insert(v1085, v1086);
    end;

    local table_concat_ret = table.concat(v1085, "|");

    if u1083.RowKey == table_concat_ret then
        ItemFrame.Pick.Visible = u1082.SelectedRecipe == u1083;
        u1082:PaintPinToggle(u1083);

        return;
    end;

    u1083.RowKey = table_concat_ret;
    local Result = v1084.Result;
    local v1087 = Rarities[Result and Result.Tier or u1083.Tier or 1] or Rarities[1];
    ItemFrame.Cell.Rarity.ImageColor3 = v1087.Color;
    local Glyph = ItemFrame.Cell.Glyph;
    local v1088;

    if Result then
        v1088 = ItemGlyphs.For(Result);
    else
        v1088 = u3.Material;
    end;

    Glyph.Image = v1088;
    ItemFrame.Cell.Glyph.ImageColor3 = v1087.Color:Lerp(Color3_new_ret, 0.38);
    paintArt(ItemFrame.Cell.Glyph, Result);
    ItemFrame.ItemName.Text = Result and Result.ItemName or (u1083.ItemName or u1083.Name);
    local v1089 = { u4[Result and Result.Category or u1083.Category] or "", (`TIER {u6[Result and (Result.Tier or 1) or 1] or ""}`) };

    if Result and Result.Classes_ then
        table.insert(v1089, upper(table.concat(Result.Classes_, " / ")));
    end;

    ItemFrame.Sub.Text = table.concat(v1089, "  ·  ");
    clearChildren(ItemFrame.Chips);
    local v1090 = {};

    for i, v in v1084.Parts do
        table.insert(v1090, {
            Part = v,
            Index = i,
            Short = v.Have < v.Need
        });
    end;

    table.sort(v1090, function(p1091, p1092) -- Line: 5309
        if p1091.Short == p1092.Short then
            return p1091.Index < p1092.Index;
        end;

        return p1091.Short;
    end);

    for i, v in v1090 do
        local Part = v.Part;
        local Short = v.Short;
        local v1093 = Part.Data and (Part.Data.ItemName or "?") or "?";
        u1082:AddChip(ItemFrame.Chips, Short and `{v1093} {Part.Have}/{Part.Need}` or `{v1093} ×{Part.Need}`, Short and Color3.fromRGB(244, 182, 174) or u2.Body, Short and u2.Red or u2.Bone, i);
    end;

    task.defer(function() -- Line: 5318
        -- upvalues: ItemFrame (copy), u1083 (copy), u1082 (copy)
        if ItemFrame.Chips.AbsoluteSize.X <= 0 then
            u1083.RowKey = nil;
        end;

        u1082:FitChips(ItemFrame.Chips);
    end);
    local Status = ItemFrame.Status;
    local v1094 = "READY";
    local GoldHot = u2.GoldHot;
    local Color3_fromRGB_ret = Color3.fromRGB(214, 176, 96);

    if v1084.Status == "Short" then
        v1094 = `{v1084.Short} SHORT`;
        GoldHot = u2.Short;
        Color3_fromRGB_ret = u2.Red;
    elseif v1084.Status == "Pattern" then
        GoldHot = u2.Dim;
        Color3_fromRGB_ret = u2.Faint;
        v1094 = "PATTERN";
    elseif v1084.Status == "Level" then
        v1094 = `LV {u1083.Level}`;
        GoldHot = u2.Dim;
        Color3_fromRGB_ret = u2.Faint;
    elseif v1084.Status == "Carried" then
        GoldHot = u2.Dim;
        Color3_fromRGB_ret = u2.Faint;
        v1094 = "CARRIED";
    elseif v1084.Status == "Class" then
        v1094 = Result and (Result.Classes_ and string.upper(Result.Classes_[1] or "")) or "CLASS";
        GoldHot = u2.Dim;
        Color3_fromRGB_ret = u2.Faint;
    end;

    Status.Row.Text.Text = v1094;
    Status.Row.Text.TextColor3 = GoldHot;
    Status.Well.ImageColor3 = Color3_fromRGB_ret;
    Status.Row.Lock.Visible = v1084.Status == "Pattern";
    ItemFrame.ItemName.TextColor3 = v1084.Mine and Color3.fromRGB(232, 220, 192) or u2.Dim;
    ItemFrame.Pick.Visible = u1082.SelectedRecipe == u1083;
    u1082:PaintPinToggle(u1083);
end;

function u47.FitChips(p1095, p1096) -- Line: 5346
    -- upvalues: u2 (copy)
    if not p1096.Parent then
        return;
    end;

    local X = p1096.AbsoluteSize.X;

    if X <= 0 then
        return;
    end;

    local v1097 = p1095.StageScale or 1;
    local v1098 = {};

    for _, child in p1096:GetChildren() do
        if child.Name == "Chip" then
            child.Visible = true;
            table.insert(v1098, child);
        elseif child.Name == "More" then
            child:Destroy();
        end;
    end;

    table.sort(v1098, function(p1099, p1100) -- Line: 5360
        return p1099.LayoutOrder < p1100.LayoutOrder;
    end);
    local v1101 = 5 * v1097;
    local v1102 = 0;

    for i, v in v1098 do
        v1102 = v1102 + (v.AbsoluteSize.X + (i > 1 and v1101 and v1101 or 0));
    end;

    if v1102 <= X then
        return;
    end;

    local v1103 = 38 * v1097;
    local v1104 = 0;

    for i = #v1098, 2, -1 do
        if v1102 + v1101 + v1103 <= X then
            break;
        end;

        v1102 = v1102 - (v1098[i].AbsoluteSize.X + v1101);
        v1098[i].Visible = false;
        v1104 = v1104 + 1;
        local _ = i;
    end;

    if v1104 > 0 then
        p1095:AddChip(p1096, `+{v1104}`, u2.Muted, u2.Faint, 999).Name = "More";
    end;
end;

function u47.PaintPinToggle(p1105, p1106) -- Line: 5383
    -- upvalues: u2 (copy)
    local v1107;

    if p1106 then
        v1107 = p1106.ItemFrame;
    else
        v1107 = p1106;
    end;

    if v1107 then
        v1107 = v1107:FindFirstChild("PinToggle");
    end;

    if not v1107 then
        return;
    end;

    local v1108 = p1105:IsPinned(p1106);
    local v1109 = p1106.PinHover == true;
    v1107.ImageColor3 = v1108 and Color3.fromRGB(214, 176, 96) or (v1109 and u2.Bone or u2.Faint);
    v1107.ImageTransparency = v1108 and 0.1 or (v1109 and 0.3 or 0.45);
    v1107.Glyph.ImageColor3 = v1108 and u2.GoldHot or (v1109 and u2.Ivory or u2.Dim);
    v1107.Glyph.ImageTransparency = v1108 and 0 or (v1109 and 0 or 0.3);
end;

function u47.MatchesSearch(p1110, p1111) -- Line: 5395
    local CraftSearch = p1110.CraftSearch;

    if CraftSearch == "" then
        return true;
    end;

    local string_lower_ret = string.lower(p1111.Result and (p1111.Result.ItemName or "") or "");

    if string.find(string_lower_ret, CraftSearch, 1, true) then
        return true;
    end;

    for _, v in p1111.Parts do
        local string_lower_ret2 = string.lower(v.Data and v.Data.ItemName or "");

        if string.find(string_lower_ret2, CraftSearch, 1, true) then
            return true;
        end;
    end;

    return false;
end;

function u47.GetHead(p1112, p1113) -- Line: 5407
    -- upvalues: UI (copy)
    local v1114 = p1112.HeadPool[p1113];

    if not v1114 then
        v1114 = UI.InvCraftHeadTemplate:Clone();
        v1114.Name = "Head" .. p1113;
        p1112.HeadPool[p1113] = v1114;
    end;

    return v1114;
end;

function u47.RefreshCrafting(u1115) -- Line: 5417
    -- upvalues: script_TemperBench (copy), u13 (copy), u2 (copy), Color3_new_ret (copy), u6 (copy), u4 (copy)
    if not u1115.CraftView then
        return;
    end;

    local CraftView = u1115.CraftView;
    local v1116 = script_TemperBench.Active(u1115);

    if not v1116 and u1115.TemperShown then
        u1115.TemperShown = nil;
        script_TemperBench.Leave(u1115);
    end;

    local RecipeStates = u1115:GetRecipeStates();
    local Crafting = u1115.Vendors.Crafting;

    for _, v in pairs(Crafting and Crafting.Items or {}) do
        if v.ItemFrame then
            v.ItemFrame.Visible = false;
        end;
    end;

    local v1117 = {};
    local v1118 = {};

    for _, v in u13 do
        v1117[v] = {
            Total = 0,
            Ready = 0
        };
    end;

    for _, v in RecipeStates.List do
        local v1119 = v.Mine or u1115.ShowOtherClasses;
        local v1120 = v.Result and v.Result.Category or v.Recipe.Category;

        if v1119 then
            local All = v1117.All;
            All.Total = All.Total + 1;

            if v1117[v1120] then
                local v1121 = v1117[v1120];
                v1121.Total = v1121.Total + 1;
            end;

            if v.Ready then
                local All2 = v1117.All;
                All2.Ready = All2.Ready + 1;

                if v1117[v1120] then
                    local v1122 = v1117[v1120];
                    v1122.Ready = v1122.Ready + 1;
                end;
            end;
        end;

        local v1123 = u1115.CraftSlot == "All" and true or v1120 == u1115.CraftSlot;

        if v1119 then
            if v1123 then
                v1123 = u1115:MatchesSearch(v);
            end;
        else
            v1123 = v1119;
        end;

        v.Recipe.ItemFrame.Visible = v1123;

        if v1123 then
            table.insert(v1118, v);
            v.Recipe:UpdateUI();
        end;
    end;

    for _, child in CraftView.Slots.Content.List:GetChildren() do
        if child:IsA("GuiButton") then
            local Attribute = child:GetAttribute("Category");
            local v1124 = v1117[Attribute] or {
                Total = 0,
                Ready = 0
            };

            if Attribute == "Temper" then
                local v1125, v1126 = script_TemperBench.Counts(u1115);
                v1124 = {
                    Total = v1126,
                    Ready = v1125
                };
            end;

            local v1127 = u1115.CraftSlot == Attribute;
            local v1128 = Attribute == "Temper" and Color3.fromRGB(214, 198, 255) or u2.Gold;
            child.Bar.Visible = v1127;
            child.BackgroundTransparency = v1127 and 0 or 1;
            child.Label.TextColor3 = v1127 and v1128 and v1128 or (v1124.Total > 0 and u2.Muted or u2.Faint);
            child.Glyph.ImageColor3 = v1127 and v1128 and v1128 or (v1124.Ready > 0 and u2.Body or u2.Faint);
            child.Count.Text = `<font color="#9fe08a">{v1124.Ready}</font> / {v1124.Total}`;
        end;
    end;

    local OtherClasses = CraftView.Slots.Content.OtherClasses;
    OtherClasses.Box.Check.Visible = u1115.ShowOtherClasses;
    OtherClasses.Label.TextColor3 = u1115.ShowOtherClasses and u2.Gold or u2.Muted;

    if v1116 then
        u1115.TemperShown = true;
        script_TemperBench.Refresh(u1115);

        return;
    end;

    for _, child in CraftView.Recipes.Content.Sorts:GetChildren() do
        if child:IsA("GuiButton") then
            local v1129 = u1115.CraftSort == child.Name;
            child.Frame.ImageTransparency = v1129 and 0 or 0.3;
            child.Frame.ImageColor3 = v1129 and u2.TabIdle:Lerp(Color3_new_ret, 0.45) or u2.TabIdle;
            child.Frame:SetAttribute("Base", child.Frame.ImageColor3);
            child.Label.TextColor3 = v1129 and u2.Gold or u2.Muted;
        end;
    end;

    local u1130, v1131, v1132;

    if u1115.CraftSort == "Ready" then
        u1130 = function(p1133) -- Line: 5499
            return p1133.Status;
        end;

        v1131 = { "Ready", "Short", "Carried", "Level", "Pattern", "Class" };
        v1132 = {
            Ready = "READY TO CRAFT",
            Short = "MISSING MATERIALS",
            Carried = "CARRYING ONE",
            Level = "NEEDS A HIGHER LEVEL",
            Pattern = "NEEDS A PATTERN",
            Class = "OTHER CLASSES"
        };
    elseif u1115.CraftSort == "Tier" then
        v1131 = {};
        v1132 = {};

        for i = 6, 1, -1 do
            table.insert(v1131, i);
            v1132[i] = `TIER {u6[i]}`;
            local _ = i;
        end;

        u1130 = function(p1134) -- Line: 5506
            return p1134.Result and p1134.Result.Tier or 1;
        end;
    elseif u1115.CraftSort == "Slot" then
        v1131 = {};
        v1132 = {};

        for i = 2, #u13 do
            local v1135 = u13[i];
            table.insert(v1131, v1135);
            v1132[v1135] = u4[v1135] and u4[v1135] .. ((v1135 == "Chest" or v1135 == "OffHand") and "" or "S") or string.upper(v1135 or "");
            local _ = i;
        end;

        v1132.Chest = "ARMOR";
        v1132.Back = "BACK";
        v1132.Neck = "NECK";
        v1132.Waist = "BELTS";
        v1132.Boots = "BOOTS";

        u1130 = function(p1136) -- Line: 5519
            return p1136.Result and p1136.Result.Category or p1136.Recipe.Category;
        end;
    else
        u1130 = function() -- Line: 5523
            return "All";
        end;

        v1131 = { "All" };
        v1132 = {
            All = "ALL RECIPES"
        };
    end;

    table.insert(v1131, 1, "Pinned");
    v1132.Pinned = "PINNED";

    local function v1138(p1137) -- Line: 5526
        -- upvalues: u1115 (copy), u1130 (copy)
        return u1115:IsPinned(p1137.Recipe) and "Pinned" or u1130(p1137);
    end;

    local v1139 = {};

    for _, v in v1118 do
        local v1140 = v1138(v);
        v1139[v1140] = v1139[v1140] or {};
        table.insert(v1139[v1140], v);
    end;

    local v1141 = 0;
    local v1142 = 0;

    local function readyFirst(p1143, p1144) -- Line: 5540
        -- upvalues: u1115 (copy)
        if p1143.Ready ~= p1144.Ready then
            return p1143.Ready;
        end;

        local v1145 = p1143.Result and (p1143.Result.Tier or 1) or 1;
        local v1146 = p1144.Result and (p1144.Result.Tier or 1) or 1;

        if u1115.CraftSort == "Tier" or v1145 == v1146 then
            return (p1143.Result and p1143.Result.ItemName or "") < (p1144.Result and p1144.Result.ItemName or "");
        end;

        return v1146 < v1145;
    end;

    for _, v in v1131 do
        local v1147 = v1139[v];

        if v1147 and #v1147 > 0 then
            v1141 = v1141 + 1;
            local Head = u1115:GetHead(v1141);
            v1142 = v1142 + 1;
            Head.LayoutOrder = v1142;
            Head.Label.Text = v1132[v] or tostring(v);
            Head.Label.TextColor3 = (v == "Ready" and true or v == "Pinned") and u2.Gold or u2.Muted;
            Head.Count.Text = tostring(#v1147);
            Head.Parent = CraftView.Recipes.Content.List;
            task.defer(function() -- Line: 5560
                -- upvalues: u1115 (copy), Head (copy)
                local v1148 = u1115.StageScale or 1;
                local v1149 = Head.Label.AbsoluteSize.X / v1148;
                Head.Count.Position = UDim2.fromOffset(22 + v1149 + 10, 14);
                local v1150 = 22 + v1149 + 10 + Head.Count.AbsoluteSize.X / v1148 + 12;
                Head.Line.Position = UDim2.fromOffset(v1150, 21);
                Head.Line.Size = UDim2.new(1, -v1150 - 10, 0, 2);
            end);
            table.sort(v1147, readyFirst);

            for _, v2 in v1147 do
                v1142 = v1142 + 1;
                v2.Recipe.ItemFrame.LayoutOrder = v1142;
            end;
        end;
    end;

    for i = v1141 + 1, #u1115.HeadPool do
        u1115.HeadPool[i].Parent = nil;
        local _ = i;
    end;

    CraftView.Recipes.Plaque.Row.Count.Text = `{RecipeStates.Ready} READY`;
    local v1151 = 0;

    for _, v in v1118 do
        if v.Ready then
            v1151 = v1151 + 1;
        end;
    end;

    CraftView.Recipes.Content.Shown.Text = `{#v1118} {#v1118 == 1 and "RECIPE" or "RECIPES"}  ·  {v1151} READY`;
    CraftView.Recipes.Content.Empty.Visible = #v1118 == 0;

    if u1115.SelectedRecipe and not u1115.SelectedRecipe.ItemFrame then
        u1115.SelectedRecipe = nil;
    end;

    if u1115.SelectedRecipe then
        local v1152 = false;

        for _, v in v1118 do
            if v.Recipe == u1115.SelectedRecipe then
                v1152 = true;
                break;
            end;
        end;

        if not v1152 and #v1118 > 0 then
            if u1115.SelectedRecipe.ItemFrame then
                u1115.SelectedRecipe.ItemFrame.Pick.Visible = false;
            end;

            u1115.SelectedRecipe = nil;
        end;
    end;

    if not u1115.SelectedRecipe and #v1118 > 0 then
        local v1153 = nil;

        for _, v in v1131 do
            if v1139[v] and v1139[v][1] then
                v1153 = v1139[v][1].Recipe;
                break;
            end;
        end;

        u1115.SelectedRecipe = v1153;

        if v1153 and v1153.ItemFrame then
            v1153.ItemFrame.Pick.Visible = true;
        end;
    end;

    u1115:RefreshRecipeDetail();
end;

function u47.SelectRecipe(p1154, p1155, p1156) -- Line: 5622
    local SelectedRecipe = p1154.SelectedRecipe;
    p1154.SelectedRecipe = p1155;

    if SelectedRecipe and SelectedRecipe.ItemFrame then
        SelectedRecipe.ItemFrame.Pick.Visible = false;
    end;

    if p1155.ItemFrame then
        p1155.ItemFrame.Pick.Visible = true;
    end;

    if p1156 then
        p1154.Fx:Play("Click");
    end;

    p1154:RefreshRecipeDetail();
end;

function u47.RefreshRecipeDetail(p1157) -- Line: 5637
    -- upvalues: clearChildren (copy), UI (copy), Rarities (copy), u3 (copy), ItemGlyphs (copy), Color3_new_ret (copy), paintArt (copy), u2 (copy)
    local Content = p1157.CraftView.Recipe.Content;
    local SelectedRecipe = p1157.SelectedRecipe;
    local v1158;

    if SelectedRecipe == nil then
        v1158 = false;
    else
        v1158 = SelectedRecipe.Instance ~= nil;
    end;

    Content.Body.Visible = v1158;
    Content.Foot.Visible = v1158;
    Content.Empty.Visible = not v1158;

    if not v1158 then
        return;
    end;

    local v1159 = p1157:RecipeState(SelectedRecipe);
    local Result = v1159.Result;

    if not Result then
        return;
    end;

    p1157:FillCardBody(Content.Body.Result, Result, {
        Context = "Recipe",
        Item = nil
    });
    local Grid = Content.Body.Materials.Grid;
    clearChildren(Grid);

    for i, v in v1159.Parts do
        local v1160 = UI.InvIngredientTemplate:Clone();
        v1160.LayoutOrder = i;
        local Data = v.Data;
        local v1161;

        if Data then
            v1161 = Data.Tier;
        else
            v1161 = Data;
        end;

        local v1162 = Rarities[v1161 or 1] or Rarities[1];
        local Glyph = v1160.Cell.Glyph;
        local v1163;

        if Data then
            v1163 = ItemGlyphs.For(Data);
        else
            v1163 = u3.Material;
        end;

        Glyph.Image = v1163;
        v1160.Cell.Glyph.ImageColor3 = v1162.Color:Lerp(Color3_new_ret, 0.38);
        paintArt(v1160.Cell.Glyph, Data);
        v1160.ItemName.Text = `{Data and Data.ItemName or "?"} ×{v.Need}`;
        local v1164 = v.Have < v.Need;
        v1160.Have.Text = `{v.Have} on hand`;
        v1160.Have.TextColor3 = v1164 and u2.RedText or u2.GreenText;
        local Fill = v1160.Bar.Fill;
        local UDim2_fromScale = UDim2.fromScale;
        local v1165 = v.Have / math.max(v.Need, 1);
        Fill.Size = UDim2_fromScale(math.clamp(v1165, 0, 1), 1);
        v1160.Bar.Fill.BackgroundColor3 = v1164 and u2.Red or u2.Green;
        local _, v1166, v1167 = p1157:CountOwned(v.ItemId);
        v1160.Source.Text = v1167 > 0 and `{v1166} in bag  ·  {v1167} in stash` or `{v1166} in bag`;

        for _, descendant in v1160:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = descendant.ZIndex + 1;
            end;
        end;

        v1160.Parent = Grid;
    end;

    local CraftButton = Content.Foot.CraftButton;
    local v1168 = {
        Ready = { "CRAFT", "" },
        Short = { "MISSING MATERIALS", "" },
        Carried = { "CARRYING ONE", "" },
        Pattern = { "NEEDS A PATTERN", "" },
        Level = { `NEEDS LEVEL {SelectedRecipe.Level}`, "" },
        Class = { "OTHER CLASS", Result.Classes_ and `{table.concat(Result.Classes_, " or ")} only` or "" }
    };
    local v1169 = v1168[v1159.Status] or v1168.Ready;
    CraftButton.Label.Text = v1169[1];
    CraftButton:SetAttribute("Disabled", not v1159.Ready);
    CraftButton.Label.TextColor3 = v1159.Ready and Color3.fromRGB(251, 231, 181) or Color3.fromRGB(150, 140, 120);
    CraftButton.Fill.BackgroundColor3 = v1159.Ready and Color3.fromRGB(59, 42, 18) or Color3.fromRGB(34, 30, 26);
    CraftButton.Fill.Under.ImageTransparency = v1159.Ready and 0.45 or 0.9;
    Content.Foot.Note.Text = v1169[2];
    local PinButton = Content.Foot:FindFirstChild("PinButton");

    if PinButton then
        local v1170 = p1157:IsPinned(SelectedRecipe);
        PinButton.Row.Label.Text = v1170 and "PINNED" or "PIN";
        PinButton.Row.Label.TextColor3 = v1170 and u2.GoldHot or u2.Bone;
        PinButton.Row.Glyph.ImageColor3 = v1170 and u2.Gold or u2.Muted;
        PinButton.Border.ImageColor3 = v1170 and Color3.fromRGB(214, 176, 96) or u2.Dim;
        PinButton.Border:SetAttribute("Base", PinButton.Border.ImageColor3);
        PinButton.Fill.BackgroundColor3 = v1170 and Color3.fromRGB(46, 36, 20) or Color3.fromRGB(28, 25, 24);
    end;

    if p1157.SetCraftHot then
        p1157.SetCraftHot(v1159.Ready);
    end;
end;

function u47.CraftSelected(p1171) -- Line: 5703
    -- upvalues: script_TemperBench (copy), u2 (copy), TweenService (copy), AmbienceHandler (copy)
    if script_TemperBench.Active(p1171) then
        script_TemperBench.Confirm(p1171);

        return;
    end;

    local SelectedRecipe = p1171.SelectedRecipe;

    if not SelectedRecipe then
        return;
    end;

    local v1172 = p1171:RecipeState(SelectedRecipe);

    if not v1172.Ready then
        p1171.Fx:Play("Denied");

        return;
    end;

    local v1173, v1174 = SelectedRecipe:Craft();

    if v1173 then
        p1171.Fx:Play("Craft");
        p1171:ShowFloatingText(`Crafted {v1172.Result and v1172.Result.ItemName or "item"}`, u2.GoldHot);
        local CraftButton = p1171.CraftView.Recipe.Content.Foot.CraftButton;
        CraftButton.Flash.BackgroundTransparency = 0.3;
        TweenService:Create(CraftButton.Flash, TweenInfo.new(0.5), {
            BackgroundTransparency = 1
        }):Play();
    else
        AmbienceHandler:PlaySound("FailError", true);
        p1171:ShowFloatingText(v1174 or "Could not craft that", u2.RedText);
    end;

    p1171:ScheduleRefresh();
end;

function u47.GetInventorySize(p1175) -- Line: 5729
    local v1176 = 0;

    for _ in pairs(p1175.Items) do
        v1176 = v1176 + 1;
    end;

    return v1176;
end;

function u47.CleanUpInventory(p1177) -- Line: 5737
    for i, v in pairs(p1177.OwnItems) do
        if v.IsEquippable then
            p1177:DestroyItem(i);
        end;
    end;
end;

function u47.OrganizeInventoryBySearchResult(p1178) -- Line: 5745
end;

function u47.GetProfileTitle(p1179) -- Line: 5749
    -- upvalues: LocalPlayer (copy)
    local v1180 = p1179:FindEquippedItemByCategory("Titles");
    local string_upper_ret = string.upper(LocalPlayer.Name);

    if v1180 and v1180.CustomName then
        string_upper_ret = `{string_upper_ret}, {string.upper(v1180.CustomName)}` or string_upper_ret;
    end;

    return string_upper_ret;
end;

function u47.UpdateUI(p1181) -- Line: 5755
    if not p1181.MainUI then
        return;
    end;

    p1181:ScaleStage();
end;

function u47.ClearConnect(p1182, p1183, p1184) -- Line: 5760
    if p1184 then
        for i, v in pairs(p1182.Connects) do
            if string.find(i, p1183) then
                v:Disconnect();
                p1182.Connects[i] = nil;
            end;
        end;

        return;
    end;

    if p1182.Connects[p1183] then
        p1182.Connects[p1183]:Disconnect();
        p1182.Connects[p1183] = nil;
    end;
end;

function u47.RetirePickup(p1185, u1186, p1187) -- Line: 5774
    -- upvalues: TweenService (copy)
    if u1186.Leaving then
        return;
    end;

    u1186.Leaving = true;

    if p1185.Pickups and p1185.Pickups[u1186.Key] == u1186 then
        p1185.Pickups[u1186.Key] = nil;
    end;

    local v1188 = TweenService:Create(u1186.Toast, TweenInfo.new(p1187 and 0.2 or 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        GroupTransparency = 1
    });
    v1188.Completed:Connect(function() -- Line: 5781
        -- upvalues: u1186 (copy)
        u1186.Toast:Destroy();
    end);
    v1188:Play();
end;

function u47.SchedulePickupFade(u1189, u1190) -- Line: 5787
    u1190.Token = u1190.Token + 1;
    local Token = u1190.Token;
    task.delay(0.35, function() -- Line: 5790
        -- upvalues: u1189 (copy), u1190 (copy)
        u1189:TagPickup(u1190);
    end);
    task.delay(3.5, function() -- Line: 5793
        -- upvalues: u1190 (copy), Token (copy), u1189 (copy)
        if u1190.Token == Token then
            u1189:RetirePickup(u1190);
        end;
    end);
end;

function u47.PlayPickupSound(p1191, p1192, p1193, p1194, p1195, p1196) -- Line: 5800
    -- upvalues: u1 (copy)
    if p1195 and (u1[p1195] and (p1191.InventoryUI and p1191.InventoryUI.Visible)) then
        return;
    end;

    local Sounds = p1192:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild(p1193 and "ItemLoss" or (p1194 and "CoinsIn" or "Pickup"));
    end;

    local os_clock_ret = os.clock();

    if not Sounds or os_clock_ret - (p1191.PickupSoundAt or 0) <= 0.12 then
        return;
    end;

    p1191.PickupSoundAt = os_clock_ret;
    Sounds.PlaybackSpeed = (p1193 or p1194) and 1 or math.min(p1196 or 0, 6) * 0.04 + 1;
    Sounds:Play();
end;

function u47.PlacePickupFeed(p1197, p1198) -- Line: 5811
    -- upvalues: UI (copy)
    local v1199 = p1198:FindFirstChildOfClass("UIListLayout");

    if p1198:GetAttribute("HomePosition") == nil then
        p1198:SetAttribute("HomePosition", p1198.Position);
        p1198:SetAttribute("HomeAnchor", p1198.AnchorPoint);
    end;

    local AbsoluteSize = p1197.MainUI.AbsoluteSize;

    if AbsoluteSize.Y >= 600 then
        p1198.AnchorPoint = p1198:GetAttribute("HomeAnchor");
        p1198.Position = p1198:GetAttribute("HomePosition");

        if v1199 then
            v1199.VerticalAlignment = Enum.VerticalAlignment.Bottom;
            v1199.HorizontalAlignment = Enum.HorizontalAlignment.Right;
        end;

        p1197.PickupCap = 5;

        return;
    end;

    local Scale = p1198.HudScale.Scale;
    local Y = p1197.MainUI.AbsolutePosition.Y;
    local Game = p1197.MainUI:FindFirstChild("Game");
    local v1200;

    if Game then
        v1200 = Game:FindFirstChild("TurnOrder");
    else
        v1200 = Game;
    end;

    local v1201;

    if Game then
        v1201 = Game:FindFirstChild("Deck");
    else
        v1201 = Game;
    end;

    local v1202;

    if v1201 then
        v1202 = v1201:FindFirstChild("Vitals");
    else
        v1202 = v1201;
    end;

    local v1203 = 8;

    if Game and (Game.Visible and (v1200 and v1200.Visible)) then
        v1203 = math.max(v1203, v1200.AbsolutePosition.Y + v1200.AbsoluteSize.Y - Y + 6);
    end;

    local v1204 = AbsoluteSize.Y - 8;

    if Game and (Game.Visible and (v1201 and (v1201.Visible and (v1202 and v1202.Visible)))) then
        v1204 = math.min(v1204, v1202.AbsolutePosition.Y - Y - 6);
    end;

    p1198.AnchorPoint = Vector2.new(0.5, 0);
    p1198.Position = UDim2.new(0.5, 0, 0, (math.round(v1203)));

    if v1199 then
        v1199.VerticalAlignment = Enum.VerticalAlignment.Top;
        v1199.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    end;

    local math_floor_ret = math.floor((v1204 - v1203) / ((UI.PickupToastTemplate.Size.Y.Offset + (v1199 and v1199.Padding.Offset or 6)) * Scale));
    p1197.PickupCap = math.clamp(math_floor_ret, 1, 5);
end;

function u47.ShowPickup(p1205, p1206, p1207, p1208) -- Line: 5852
    -- upvalues: UI (copy), ItemsData (copy), TweenService (copy), Rarities (copy), u2 (copy), u4 (copy), Color3_new_ret (copy), u3 (copy), ItemGlyphs (copy), paintArt (copy)
    local v1209 = p1205.MainUI and p1205.MainUI:FindFirstChild("PickupFeed");
    local PickupToastTemplate = UI:FindFirstChild("PickupToastTemplate");

    if not (v1209 and PickupToastTemplate) then
        return;
    end;

    local v1210 = tonumber(p1207) or 1;

    if v1210 == 0 then
        return;
    end;

    local v1211 = v1210 < 0;
    local math_abs_ret = math.abs(v1210);
    local v1212 = ItemsData[p1206];
    local v1213;

    if p1206 == 1 then
        v1213 = true;
    elseif v1212 then
        v1213 = v1212.ItemName == "Gold";
    else
        v1213 = v1212;
    end;

    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local HudScale = v1209.HudScale;
    local math_min_ret = math.min(ViewportSize.X / 1920, ViewportSize.Y / 1080);
    HudScale.Scale = math.clamp(math_min_ret, 0.6, 1.25);
    p1205:PlacePickupFeed(v1209);
    p1205.Pickups = p1205.Pickups or {};
    local v1214 = v1211 and "–" or (v1213 and "+" or "×");
    local v1215 = (v1211 and "-" or "+") .. tostring(p1206) .. "|" .. tostring(p1208 or "");
    local v1216 = p1205.Pickups[v1215];

    if v1216 and (not v1216.Leaving and v1216.Toast.Parent) then
        v1216.Quantity = v1216.Quantity + math_abs_ret;
        v1216.Stacks = (v1216.Stacks or 0) + 1;
        v1216.Toast.Count.Text = v1214 .. v1216.Quantity;
        v1216.Toast.Pop.Scale = 1.06;
        TweenService:Create(v1216.Toast.Pop, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
        p1205:PlayPickupSound(v1209, v1211, v1213, p1208, v1216.Stacks);
        p1205:SchedulePickupFade(v1216);

        return;
    end;

    local v1217;

    if v1212 then
        v1217 = v1212.Tier;
    else
        v1217 = v1212;
    end;

    local v1218 = v1213 and u2.Gold or (Rarities[v1217 or 1] or Rarities[1]).Color;
    local v1219 = v1213 and "GOLD" or (v1212 and v1212.Kind_ and string.upper(v1212.Kind_ or "") or (v1212 and (u4[v1212.Category] or "ITEM") or "ITEM"));
    local v1220 = PickupToastTemplate:Clone();
    v1220.Name = v1215;
    v1220.ItemName.Text = v1212 and (v1212.ItemName or "Item") or "Item";
    v1220.ItemName.TextColor3 = v1213 and u2.GoldHot or v1218:Lerp(Color3_new_ret, 0.62);
    local Kind = v1220.Kind;

    if p1208 then
        v1219 = v1213 and string.upper(p1208 or "") or (string.upper(p1208 or "") .. " · " .. v1219 or v1219);
    end;

    Kind.Text = v1219;
    local Glyph = v1220.Glyph;
    local v1221;

    if v1213 then
        v1221 = "rbxassetid://98656745014531";
    elseif v1212 then
        v1221 = ItemGlyphs.For(v1212);
    else
        v1221 = u3.Material;
    end;

    Glyph.Image = v1221;
    v1220.Glyph.ImageColor3 = v1213 and u2.Gold or v1218:Lerp(Color3_new_ret, 0.38);

    if v1213 or not v1212 then
        v1212 = nil;
    end;

    paintArt(v1220.Glyph, v1212);
    v1220.Halo.ImageColor3 = v1218;
    v1220.Count.Text = v1214 .. math_abs_ret;
    v1220.Count.TextColor3 = v1213 and u2.Gold or u2.Ivory;

    if v1211 then
        v1220.Halo.ImageColor3 = u2.LossHalo;
        v1220.ItemName.TextColor3 = u2.Muted;
        v1220.Glyph.ImageColor3 = u2.Dim;
        v1220.Count.TextColor3 = u2.RedText;
        v1220.Kind.TextColor3 = u2.LossKind;
    end;

    p1205.PickupOrder = (p1205.PickupOrder or 0) + 1;
    v1220.LayoutOrder = p1205.PickupOrder;
    v1220.GroupTransparency = 1;
    v1220.Pop.Scale = 0.9;
    v1220.Parent = v1209;
    local v1222 = {
        Token = 0,
        Leaving = false,
        Stacks = 0,
        Toast = v1220,
        Key = v1215,
        ItemId = p1206,
        Quantity = math_abs_ret
    };
    p1205.Pickups[v1215] = v1222;
    TweenService:Create(v1220, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        GroupTransparency = 0
    }):Play();
    TweenService:Create(v1220.Pop, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    p1205:PlayPickupSound(v1209, v1211, v1213, p1208, 0);
    local v1223 = {};

    for _, v in p1205.Pickups do
        if not v.Leaving then
            table.insert(v1223, v);
        end;
    end;

    table.sort(v1223, function(p1224, p1225) -- Line: 5916
        return p1224.Toast.LayoutOrder < p1225.Toast.LayoutOrder;
    end);

    for i = 1, #v1223 - (p1205.PickupCap or 5) do
        p1205:RetirePickup(v1223[i], true);
        local _ = i;
    end;

    p1205:SchedulePickupFade(v1222);
end;

function u47.LoadPins(p1226) -- Line: 5925
    -- upvalues: LocalPlayer (copy)
    local v1227 = {};

    for i in string.gmatch(LocalPlayer:GetAttribute("PinnedRecipes") or "", "%d+") do
        v1227[tonumber(i)] = true;
    end;

    p1226.Pins = v1227;
end;

function u47.IsPinned(p1228, p1229) -- Line: 5933
    local v1230;

    if p1229 == nil or p1229.ItemId == nil then
        v1230 = false;
    else
        v1230 = p1228.Pins[p1229.ItemId] == true;
    end;

    return v1230;
end;

function u47.TogglePin(p1231, p1232) -- Line: 5937
    -- upvalues: ReplicatedStorage (copy)
    if not (p1232 and (p1232.ItemId and p1232.CraftItemId)) then
        return;
    end;

    local v1233 = not p1231:IsPinned(p1232);
    p1231.Pins[p1232.ItemId] = v1233 or nil;

    if v1233 and p1231.PinnedReady then
        local v1234 = p1231:RecipeState(p1232);

        if v1234.Ready then
            p1231.PinnedReady[p1232.ItemId] = v1234;
        end;
    end;

    p1231.Fx:Play("Click");
    ReplicatedStorage.Remotes.PlayerRequest:FireServer("PinRecipe", p1232.ItemId, v1233);
    p1231:PaintPinToggle(p1232);
    p1231:ScheduleRefresh();
end;

function u47.GetPinnedStates(p1235) -- Line: 5953
    local v1236 = {};

    for _, v in p1235:GetRecipes() do
        if p1235:IsPinned(v) then
            table.insert(v1236, p1235:RecipeState(v));
        end;
    end;

    table.sort(v1236, function(p1237, p1238) -- Line: 5960
        return (p1237.Result and p1237.Result.ItemName or "") < (p1238.Result and p1238.Result.ItemName or "");
    end);

    return v1236;
end;

function u47.RefreshPins(p1239) -- Line: 5966
    local v1240 = {};
    local v1241 = 0;
    local v1242 = {};

    for _, v in p1239:GetPinnedStates() do
        if v.Ready then
            v1240[v.Recipe.ItemId] = v;
            v1241 = v1241 + 1;
        end;

        local v1243 = v;

        for _, v2 in v.Parts do
            local v1244 = v1242[v2.ItemId];
            local v1245 = v2.Have < v2.Need;

            if not (v1244 and (not v1245 or v1244.Short)) then
                v1242[v2.ItemId] = {
                    Short = v1245,
                    Name = v1243.Result and (v1243.Result.ItemName or "?") or "?",
                    Have = v2.Have,
                    Need = v2.Need
                };
            end;
        end;
    end;

    p1239.PinNeeds = v1242;
    p1239.PinnedReadyCount = v1241;
    local PinnedReady = p1239.PinnedReady;
    p1239.PinnedReady = v1240;

    if PinnedReady and os.clock() >= (p1239.PinWatchFrom or 0) then
        for i, v in v1240 do
            if not PinnedReady[i] then
                p1239:ShowRecipeReady(v);
            end;
        end;
    end;

    for _, v in pairs(p1239.Items) do
        if v.ItemFrame then
            p1239:MarkCell(v.ItemFrame, v);
        end;
    end;

    for i, v in p1239.Vendors do
        if i ~= "Crafting" then
            for _, v2 in pairs(v.Items) do
                if v2.ItemFrame then
                    p1239:MarkCell(v2.ItemFrame, v2);
                end;
            end;
        end;
    end;

    for _, v in pairs(p1239.Pickups or {}) do
        p1239:TagPickup(v);
    end;
end;

function u47.MarkCell(p1246, p1247, p1248) -- Line: 6011
    -- upvalues: UI (copy), u2 (copy)
    if not p1247 then
        return;
    end;

    local v1249;

    if p1248 then
        if p1248.Category == "Materials" then
            v1249 = p1246.PinNeeds and p1246.PinNeeds[p1248.ItemId];
        else
            v1249 = false;
        end;
    else
        v1249 = p1248;
    end;

    local Track = p1247:FindFirstChild("Track");

    if not v1249 then
        if Track then
            Track.Visible = false;
        end;

        return;
    end;

    if not Track then
        local Well = UI.InvCraftRowTemplate.Status.Well;
        Track = Instance.new("ImageLabel");
        Track.Name = "Track";
        Track.BackgroundTransparency = 1;
        Track.Image = Well.Image;
        Track.ScaleType = Enum.ScaleType.Slice;
        Track.SliceCenter = Well.SliceCenter;
        Track.Position = UDim2.fromOffset(7, 4);
        Track.Size = UDim2.fromOffset(24, 24);
        Track.ZIndex = 16;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Glyph";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromOffset(14, 14);
        ImageLabel.Image = "rbxassetid://113829711181625";
        ImageLabel.ZIndex = 17;
        ImageLabel.Parent = Track;
        Track.Parent = p1247;
    end;

    Track.Visible = true;
    Track.Position = UDim2.fromOffset(p1248.Kept and 26 or 7, 4);
    Track.ImageColor3 = v1249.Short and Color3.fromRGB(214, 176, 96) or u2.Faint;
    Track.ImageTransparency = v1249.Short and 0.05 or 0.35;
    Track.Glyph.ImageColor3 = v1249.Short and u2.GoldHot or u2.Bone;
end;

function u47.TagPickup(p1250, p1251) -- Line: 6050
    -- upvalues: u2 (copy)
    if not (p1251 and (p1251.Toast and (p1251.Toast.Parent and not p1251.Leaving))) then
        return;
    end;

    if string.sub(p1251.Key, 1, 1) ~= "+" or string.sub(p1251.Key, -1) ~= "|" then
        return;
    end;

    local v1252 = p1250.PinNeeds and p1250.PinNeeds[p1251.ItemId];

    if not v1252 then
        return;
    end;

    p1251.Toast.Kind.Text = `FOR {string.upper(v1252.Name or "")}  {v1252.Have}/{v1252.Need}`;
    p1251.Toast.Kind.TextColor3 = v1252.Short and u2.Gold or u2.GreenText;
end;

function u47.ShowRecipeReady(p1253, p1254) -- Line: 6059
    -- upvalues: UI (copy), Rarities (copy), Color3_new_ret (copy), u2 (copy), u3 (copy), ItemGlyphs (copy), paintArt (copy), TweenService (copy), AmbienceHandler (copy)
    local v1255 = p1253.MainUI and p1253.MainUI:FindFirstChild("PickupFeed");
    local PickupToastTemplate = UI:FindFirstChild("PickupToastTemplate");
    local v1256;

    if p1254 then
        v1256 = p1254.Result;
    else
        v1256 = p1254;
    end;

    if not (v1255 and (PickupToastTemplate and v1256)) then
        return;
    end;

    p1253.Pickups = p1253.Pickups or {};
    local v1257 = "ready|" .. tostring(p1254.Recipe.ItemId);
    local v1258 = p1253.Pickups[v1257];

    if v1258 and (not v1258.Leaving and v1258.Toast.Parent) then
        p1253:SchedulePickupFade(v1258);

        return;
    end;

    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local HudScale = v1255.HudScale;
    local math_min_ret = math.min(ViewportSize.X / 1920, ViewportSize.Y / 1080);
    HudScale.Scale = math.clamp(math_min_ret, 0.6, 1.25);
    p1253:PlacePickupFeed(v1255);
    local v1259 = Rarities[v1256.Tier or 1] or Rarities[1];
    local v1260 = PickupToastTemplate:Clone();
    v1260.Name = v1257;
    v1260.ItemName.Text = v1256.ItemName or "Item";
    v1260.ItemName.TextColor3 = v1259.Color:Lerp(Color3_new_ret, 0.62);
    v1260.Kind.Text = p1253:AtCamp() and "PINNED  ·  READY TO CRAFT" or "PINNED  ·  CRAFT IT AT CAMP";
    v1260.Kind.TextColor3 = u2.GoldHot;
    local Glyph = v1260.Glyph;
    local v1261;

    if v1256 then
        v1261 = ItemGlyphs.For(v1256);
    else
        v1261 = u3.Material;
    end;

    Glyph.Image = v1261;
    v1260.Glyph.ImageColor3 = v1259.Color:Lerp(Color3_new_ret, 0.38);
    paintArt(v1260.Glyph, v1256);
    v1260.Halo.ImageColor3 = u2.Gold;
    v1260.Count.Text = "";
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "PinMark";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(1, 0.5);
    ImageLabel.Position = UDim2.new(1, -20, 0.5, 0);
    ImageLabel.Size = UDim2.fromOffset(22, 22);
    ImageLabel.Image = "rbxassetid://113829711181625";
    ImageLabel.ImageColor3 = u2.Gold;
    ImageLabel.ZIndex = v1260.Count.ZIndex;
    ImageLabel.Parent = v1260;
    p1253.PickupOrder = (p1253.PickupOrder or 0) + 1;
    v1260.LayoutOrder = p1253.PickupOrder;
    v1260.GroupTransparency = 1;
    v1260.Pop.Scale = 0.9;
    v1260.Parent = v1255;
    local v1262 = {
        Quantity = 0,
        Token = 0,
        Leaving = false,
        Stacks = 0,
        Toast = v1260,
        Key = v1257,
        ItemId = v1256.ItemId
    };
    p1253.Pickups[v1257] = v1262;
    TweenService:Create(v1260, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        GroupTransparency = 0
    }):Play();
    TweenService:Create(v1260.Pop, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    AmbienceHandler:PlaySound("SkillCheckHit", true);
    local v1263 = {};

    for _, v in p1253.Pickups do
        if not v.Leaving then
            table.insert(v1263, v);
        end;
    end;

    table.sort(v1263, function(p1264, p1265) -- Line: 6112
        return p1264.Toast.LayoutOrder < p1265.Toast.LayoutOrder;
    end);

    for i = 1, #v1263 - (p1253.PickupCap or 5) do
        p1253:RetirePickup(v1263[i], true);
        local _ = i;
    end;

    p1253:SchedulePickupFade(v1262);
end;

u47.Kit = {
    RarityOf = function(p1266) -- Line: 171, Name: rarityOf
        -- upvalues: Rarities (copy)
        return Rarities[p1266 or 1] or Rarities[1];
    end,

    GlyphFor = function(p1267) -- Line: 255, Name: glyphFor
        -- upvalues: ItemGlyphs (copy)
        return not p1267 and "rbxassetid://102048177757354" or ItemGlyphs.For(p1267);
    end,

    PaintArt = paintArt,

    LightOf = function(p1268, p1269) -- Line: 175, Name: lightOf
        -- upvalues: Color3_new_ret (copy)
        return p1268:Lerp(Color3_new_ret, p1269 or 0.35);
    end,

    FormatStat = function(p1270, p1271, p1272) -- Line: 247, Name: formatStat
        -- upvalues: StatData (copy)
        local v1273 = math.round(p1271 * 100) / 100;
        local v1274 = tostring(v1273);

        if p1272 and p1271 > 0 then
            v1274 = "+" .. v1274;
        end;

        return v1274 .. ((p1270 == "BaseDamage" and true or StatData.Flat[p1270] == true) and "" or "%");
    end,

    ClearChildren = clearChildren,
    Upper = upper,

    Tween = function(p1275, p1276, p1277) -- Line: 156, Name: tween
        -- upvalues: TweenService (copy)
        local v1278 = TweenService:Create(p1275, p1276, p1277);
        v1278:Play();

        return v1278;
    end,

    Quick = TweenInfo_new_ret,
    Palette = u2,
    CategoryNames = u4,
    Roman = u6
};

return u47.new();
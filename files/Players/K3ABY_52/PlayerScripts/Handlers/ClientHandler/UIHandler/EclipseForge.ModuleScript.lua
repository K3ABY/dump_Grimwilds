-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local ButtonFX = require(script.Parent.ButtonFX);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local ItemsData = require(ReplicatedStorage.Data.ItemsData);
local TemperData = require(ReplicatedStorage.Data.TemperData);
local DreadforgedData = require(ReplicatedStorage.Data.DreadforgedData);
local VowData = require(ReplicatedStorage.Data.VowData);
local StatData = require(ReplicatedStorage.Data.StatData);
local InventoryHandler = require(LocalPlayer.PlayerScripts.Handlers.InventoryHandler);
local TemperBench = require(LocalPlayer.PlayerScripts.Handlers.InventoryHandler.TemperBench);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local u1 = {
    Violet = Color3.fromRGB(214, 198, 255),
    VioletWell = Color3.fromRGB(132, 96, 236),
    VioletDeep = Color3.fromRGB(40, 26, 66),
    Amber = Color3.fromRGB(255, 207, 138),
    Ember = Color3.fromRGB(214, 120, 48),
    Gold = Color3.fromRGB(240, 205, 120),
    Bone = Color3.fromRGB(201, 192, 168),
    Body = Color3.fromRGB(214, 205, 184),
    Muted = Color3.fromRGB(168, 160, 144),
    Dim = Color3.fromRGB(111, 104, 92),
    Ghost = Color3.fromRGB(64, 60, 70),
    Off = Color3.fromRGB(30, 27, 36),
    Red = Color3.fromRGB(255, 138, 128),
    Green = Color3.fromRGB(159, 224, 138),
    Ready = Color3.fromRGB(251, 231, 181),
    Idle = Color3.fromRGB(150, 140, 120)
};
local u2 = { "I", "II", "III", "IV", "V", "VI" };
local u3 = {
    Ready = 1,
    Short = 2,
    Locked = 3,
    Tempered = 4
};
local TweenInfo_new_ret = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(2.8, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret4 = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret5 = TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u4 = {};
u4.__index = u4;

local function tween(p5, p6, p7) -- Line: 55
    -- upvalues: TweenService (copy)
    local v8 = TweenService:Create(p5, p6, p7);
    v8:Play();

    return v8;
end;

local function bagCount(p9) -- Line: 61
    -- upvalues: InventoryHandler (copy)
    local v10 = 0;

    for _, v in pairs(InventoryHandler.Items or {}) do
        if v.ItemId == p9 and not v.Equipped then
            v10 = v10 + (v.Quantity or 1);
        end;
    end;

    return v10;
end;

local function comma(p11) -- Line: 71
    local math_floor_ret = math.floor(p11 or 0);
    local v12 = tostring(math_floor_ret):reverse():gsub("(%d%d%d)", "%1,"):reverse();

    if v12:sub(1, 1) == "," then
        v12 = v12:sub(2);
    end;

    return v12;
end;

local function statLabel(p13) -- Line: 80
    -- upvalues: StatData (copy)
    return p13 == "BaseDamage" and "Base Damage" or (p13 == "InitiativeBonus" and "Initiative" or (StatData.Stats[p13] or string.gsub(p13, "(%l)(%u)", "%1 %2")));
end;

local function vowName(p14, p15) -- Line: 86
    -- upvalues: VowData (copy), u2 (copy)
    local v16 = VowData.ById[p14];
    local v17 = v16 and v16.Name or tostring(p14);

    if p15 and (v16 and (v16.Ranks and #v16.Ranks) or 1) > 1 then
        v17 = `{v17} {u2[p15] or p15}`;
    end;

    return v17;
end;

local function polar(p18, p19) -- Line: 96
    local math_rad_ret = math.rad(p18);

    return UDim2.new(0.5, math.cos(math_rad_ret) * p19, 0.5, math.sin(math_rad_ret) * p19);
end;

local function sameItem(p20, p21) -- Line: 101
    if not (p20 and p21) then
        return false;
    end;

    local v22;

    if p20 == p21 then
        v22 = true;
    elseif p20.Instance == nil then
        v22 = false;
    else
        v22 = p20.Instance == p21.Instance;
    end;

    return v22;
end;

local function clearFrames(p23) -- Line: 106
    for _, child in p23:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;
end;

function u4.new(p24) -- Line: 114
    -- upvalues: u4 (copy), ButtonFX (copy)
    local v25 = setmetatable({}, u4);
    v25.Ui = p24;
    v25.Root = p24.MainUI.UI:WaitForChild("EclipseForge");
    v25.Stage = v25.Root.Stage;
    v25.Ring = v25.Stage.Ring;
    v25.Side = v25.Stage.Side.Content;
    v25.Templates = v25.Root.Templates;
    v25.Fx = ButtonFX.new(p24.MainUI.UI.Camp.Sounds);
    v25.Mode = "Temper";
    v25.Level = 1;
    v25.Vows = {};
    v25.Tiles = {};
    v25.TileItems = {};
    v25.WheelNodes = {};
    v25.ShardNodes = {};
    v25.Motes = {};
    v25.Pick = nil;
    v25.Entry = nil;
    v25.Pending = nil;
    v25.Busy = false;
    v25.Spinning = false;
    v25.Boost = 0;
    v25.Clock = 0;
    v25:Bind();

    return v25;
end;

function u4.Bind(u26) -- Line: 142
    -- upvalues: UserInputService (copy)
    local Stage = u26.Stage;
    local Ring = u26.Ring;
    u26.HaloBase = Ring.Halo.ImageTransparency;
    u26.InnerBase = Ring.InnerGlow.ImageTransparency;
    u26.SocketGlowBase = Ring.Socket.Glow.ImageTransparency;
    u26.SocketSize = Ring.Socket.Size;
    u26.Fx:Attach(Stage.Close, {
        Scale = 1.06,
        Press = 0.94,
        Frames = { Stage.Close.Border }
    });
    Stage.Close.Activated:Connect(function() -- Line: 150
        -- upvalues: u26 (copy)
        u26:Close();
    end);
    u26.Root.Dim.Activated:Connect(function() -- Line: 153
        -- upvalues: u26 (copy)
        u26:Close();
    end);

    for _, v in { Stage.Tabs.Temper, Stage.Tabs.Brand } do
        u26.Fx:Attach(v, {
            Scale = 1.03,
            Press = 0.97,
            Frames = { v.Border }
        });
        v.Activated:Connect(function() -- Line: 158
            -- upvalues: u26 (copy), v (copy)
            u26:SetMode(v.Name);
        end);
    end;

    local Action = Stage.Action;
    local v27 = u26.Fx:Gilded(Action);
    u26.Fx:Attach(Action, {
        Scale = 1.04,
        Press = 0.95,
        HoverSound = "GildHover",
        Frames = { Action.Border },
        OnHover = v27
    });
    Action.Activated:Connect(function() -- Line: 165
        -- upvalues: u26 (copy)
        u26:Act();
    end);
    UserInputService.InputBegan:Connect(function(p28) -- Line: 168
        -- upvalues: u26 (copy)
        if p28.KeyCode == Enum.KeyCode.Escape and u26.Root.Visible then
            u26:Close();
        end;
    end);

    for _, child in Ring.Wheel:GetChildren() do
        if child:IsA("GuiObject") then
            child.MouseEnter:Connect(function() -- Line: 175
                -- upvalues: u26 (copy), child (copy)
                u26.Hovered = child;
                child.VowName.Visible = true;
            end);
            child.MouseLeave:Connect(function() -- Line: 179
                -- upvalues: u26 (copy), child (copy)
                if u26.Hovered == child then
                    u26.Hovered = nil;
                end;

                child.VowName.Visible = child:GetAttribute("Named") ~= false;
            end);
        end;
    end;

    local v29 = {
        { Ring.Gold, "Gold" },
        { Ring.Material, "Material" }
    };

    for _, child in Ring.Shards:GetChildren() do
        if child:IsA("GuiObject") then
            table.insert(v29, { child, "Shards" });
        end;
    end;

    for _, v in v29 do
        v[1].MouseEnter:Connect(function() -- Line: 194
            -- upvalues: u26 (copy), v (copy)
            u26:LightCost(v[2], true);
        end);
        v[1].MouseLeave:Connect(function() -- Line: 197
            -- upvalues: u26 (copy), v (copy)
            u26:LightCost(v[2], false);
        end);
    end;

    for _, child in Ring.Motes:GetChildren() do
        if child:IsA("ImageLabel") then
            table.insert(u26.Motes, {
                Born = 0,
                Life = 0,
                Label = child
            });
        end;
    end;

    u26.Ui.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 206
        -- upvalues: u26 (copy)
        u26:Scale();
    end);
    u26:Scale();
end;

function u4.Scale(p30) -- Line: 212
    -- upvalues: ScreenScale (copy)
    local AbsoluteSize = p30.Ui.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 then
        return;
    end;

    local HudScale = p30.Stage.HudScale;
    local Fit = ScreenScale.Fit;
    local Stage = p30.Stage;
    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    HudScale.Scale = Fit(Stage, (math.clamp(math_min_ret, 0.5, 1.25)));
end;

function u4.Request(u31, u32, u33) -- Line: 218
    local v34, v35, v36 = pcall(function() -- Line: 219
        -- upvalues: u31 (copy), u32 (copy), u33 (copy)
        return u31.Ui.PlayerClient.RequestPlayer:InvokeServer(u32, u33);
    end);

    if v34 then
        return v35, v36;
    end;

    return false, nil;
end;

function u4.FindItem(p37, p38) -- Line: 228
    -- upvalues: InventoryHandler (copy)
    for _, v in pairs(InventoryHandler.Items or {}) do
        if v.Instance == p38 then
            return v;
        end;
    end;
end;

function u4.Open(p39, p40) -- Line: 236
    if type(p40) ~= "table" then
        return;
    end;

    p39.Level = tonumber(p40.Level) or 1;
    p39.Vows = type(p40.Vows) == "table" and (p40.Vows or {}) or {};
    p39.Pending = nil;
    p39.Busy = false;
    p39.Spinning = false;
    local Pending = p40.Pending;

    if type(Pending) == "table" and type(Pending.Options) == "table" then
        p39.Pending = {
            Options = Pending.Options,
            Ranks = type(Pending.Ranks) == "table" and (Pending.Ranks or {}) or {}
        };
        p39.Mode = "Brand";
        p39.Pick = typeof(Pending.Item) == "Instance" and p39:FindItem(Pending.Item) or p39.Pick;
    end;

    p39.Ring.Wheel.Rotation = 0;
    p39.Root.Visible = true;
    p39:Render();
    p39.Boost = 1;
    p39:StartLoop();
    p39.Fx:Play("Click");
end;

function u4.Close(u41, p42) -- Line: 257
    if not u41.Root.Visible then
        return;
    end;

    u41.Root.Visible = false;
    u41:StopLoop();
    u41.Busy = false;
    u41:ReturnCards();

    if not p42 then
        task.spawn(function() -- Line: 264
            -- upvalues: u41 (copy)
            u41:Request("CloseForge", {});
        end);
    end;
end;

function u4.OnState(p43, p44) -- Line: 270
    if p44 ~= "Camp" then
        p43:Close(true);
    end;
end;

function u4.SetMode(p45, p46) -- Line: 276
    if p46 == p45.Mode then
        return;
    end;

    if p45.Busy or (p45.Spinning or p45.Pending and p46 ~= "Brand") then
        p45.Fx:Play("Denied");

        return;
    end;

    p45.Mode = p46;
    p45:Render();
end;

function u4.Entries(p47) -- Line: 286
    -- upvalues: TemperBench (copy), InventoryHandler (copy), u3 (copy), ItemsData (copy), TemperData (copy)
    local v48 = {};

    if p47.Mode == "Temper" then
        for _, v in TemperBench.States(InventoryHandler) do
            table.insert(v48, v);
        end;

        table.sort(v48, function(p49, p50) -- Line: 292
            -- upvalues: u3 (ref)
            local v51 = u3[p49.Status] or 9;
            local v52 = u3[p50.Status] or 9;

            if v51 ~= v52 then
                return v51 < v52;
            end;

            if p49.Tier == p50.Tier then
                return tostring(p49.Data.ItemName) < tostring(p50.Data.ItemName);
            end;

            return p49.Tier > p50.Tier;
        end);

        return v48;
    end;

    for _, v in pairs(InventoryHandler.Items or {}) do
        local v53 = ItemsData[v.ItemId];

        if v53 and (TemperData.Eligible(v53) and (v.ClassName ~= "Craft" and not v.VendorName)) then
            local v54 = {
                Item = v,
                Data = v53,
                Tier = TemperData.Tier(v53, v.Tempered)
            };
            table.insert(v48, v54);
        end;
    end;

    table.sort(v48, function(p55, p56) -- Line: 306
        local v57 = p55.Item.Equipped and 1 or 0;
        local v58 = p56.Item.Equipped and 1 or 0;

        if v57 ~= v58 then
            return v58 < v57;
        end;

        if p55.Tier == p56.Tier then
            return tostring(p55.Data.ItemName) < tostring(p56.Data.ItemName);
        end;

        return p55.Tier > p56.Tier;
    end);

    return v48;
end;

function u4.RollPool(p59) -- Line: 315
    local v60 = p59.Entry and p59.Entry.Item.DreadAffix;
    local v61 = {};

    for _, v in p59.Vows do
        if v.Id ~= v60 then
            table.insert(v61, v);
        end;
    end;

    return v61;
end;

function u4.Render(p62) -- Line: 326
    local v63 = p62:Entries();
    local v64 = nil;

    for _, v in v63 do
        local Item = v.Item;
        local Pick = p62.Pick;
        local v65;

        if Item and Pick then
            if Item == Pick then
                v65 = true;
            elseif Item.Instance == nil then
                v65 = false;
            else
                v65 = Item.Instance == Pick.Instance;
            end;
        else
            v65 = false;
        end;

        if v65 then
            v64 = v;
        end;
    end;

    if not (v64 or p62.Pending) then
        for _, v in v63 do
            if p62.Mode == "Brand" or v.Status ~= "Tempered" then
                v64 = v;
                break;
            end;
        end;

        v64 = v64 or v63[1];
    end;

    p62.Pick = v64 and v64.Item or p62.Pick;
    p62.Entry = v64;
    p62:RenderTabs();
    p62:RenderWallet();
    p62:RenderRail(v63);
    p62:RenderCentre();
    p62:RenderSide();
    p62:RenderAction();
end;

function u4.RenderTabs(p66) -- Line: 353
    -- upvalues: TemperBench (copy), InventoryHandler (copy), bagCount (copy), DreadforgedData (copy), u1 (copy)
    local Tabs = p66.Stage.Tabs;
    local v67 = 0;

    for _, v in TemperBench.States(InventoryHandler) do
        if v.Status == "Ready" then
            v67 = v67 + 1;
        end;
    end;

    for i, v in {
        Temper = v67,
        Brand = bagCount(DreadforgedData.Brand.ItemId)
    } do
        local v68 = Tabs[i];
        local v69 = p66.Mode == i;
        v68.Fill.BackgroundColor3 = v69 and u1.VioletDeep or u1.Off;
        v68.Label.TextColor3 = v69 and u1.Violet or u1.Muted;
        local v70 = v69 and u1.Violet or u1.Bone;
        v68.Border.ImageColor3 = v70;
        v68.Border:SetAttribute("Base", v70);
        v68.Count.Visible = v > 0;
        v68.Count.Value.Text = tostring(v);
        v68.Count.Well.ImageColor3 = v69 and u1.VioletWell or u1.Dim;
    end;
end;

function u4.RenderWallet(p71) -- Line: 376
    -- upvalues: ItemsData (copy), TemperData (copy), DreadforgedData (copy), comma (copy), bagCount (copy)
    local Wallet = p71.Stage.Wallet;
    local v72 = ItemsData[TemperData.ShardId];
    local v73 = ItemsData[DreadforgedData.Brand.ItemId];

    if v72 and v72.ItemImage_ ~= "" then
        Wallet.Shards.Icon.Image = v72.ItemImage_;
    end;

    if v73 and v73.ItemImage_ ~= "" then
        Wallet.Brands.Icon.Image = v73.ItemImage_;
    end;

    Wallet.Shards.Value.Text = comma((bagCount(TemperData.ShardId)));
    Wallet.Brands.Value.Text = comma((bagCount(DreadforgedData.Brand.ItemId)));
    Wallet.Gold.Value.Text = comma((bagCount(1)));
end;

function u4.RenderRail(u74, p75) -- Line: 391
    -- upvalues: InventoryHandler (copy), u2 (copy), u1 (copy)
    local List = u74.Stage.Rail.Content.List;
    local Kit = InventoryHandler.Kit;
    local v76 = {};

    for i, v in p75 do
        local v77 = v.Item.Instance or v.Item;
        local u78 = u74.Tiles[v77];

        if not (u78 and u78.Parent) then
            u78 = u74.Templates.GearTile:Clone();
            u78.Visible = true;
            u78.Parent = List;
            u74.Tiles[v77] = u78;
            u74.Fx:Attach(u78, {
                Scale = 1.04,
                Press = 0.96
            });
            u78.MouseEnter:Connect(function() -- Line: 404
                -- upvalues: u74 (copy), u78 (ref)
                u74:HoverTile(u78);
            end);
            u78.MouseLeave:Connect(function() -- Line: 407
                -- upvalues: u74 (copy), u78 (ref)
                u74:UnhoverTile(u78);
            end);
            u78.Activated:Connect(function() -- Line: 410
                -- upvalues: u74 (copy), u78 (ref)
                if u74.Busy or (u74.Spinning or u74.Pending) then
                    u74.Fx:Play("Denied");

                    return;
                end;

                u74.Pick = u74.TileItems[u78];
                u74:Render();
            end);
        end;

        u74.TileItems[u78] = v.Item;
        v76[v77] = true;
        u78.LayoutOrder = i;
        local v79 = Kit.RarityOf(v.Tier);
        local Socket = u78.Socket;
        Socket.ImageColor3 = v79.Color;
        Socket.Glyph.Image = Kit.GlyphFor(v.Data);
        Socket.Glyph.ImageColor3 = Kit.LightOf(v79.Color, 0.38);
        Kit.PaintArt(Socket.Glyph, v.Data);
        Socket.Tier.Text = u2[v.Tier] or tostring(v.Tier);
        u78.ItemName.Text = v.Data.ItemName or "";
        local v80;

        if u74.Mode == "Temper" then
            v80 = v.Status == "Tempered" and true or v.Status == "Locked";
        else
            v80 = false;
        end;

        u78.ItemName.TextColor3 = v80 and u1.Dim or u1.Body;
        Socket.ImageTransparency = v80 and 0.35 or 0;
        local v81 = nil;
        local v82 = nil;

        if u74.Mode == "Temper" then
            if v.Status == "Ready" then
                v82 = u1.VioletWell;
                v81 = "READY";
            elseif v.Status == "Tempered" then
                v82 = u1.Ember;
                v81 = "TEMPERED";
            end;
        elseif v.Item.DreadAffix then
            v82 = u1.VioletWell;
            v81 = "VOW";
        end;

        Socket.Tag.Visible = v81 ~= nil;

        if v81 then
            Socket.Tag.Text.Text = v81;
            Socket.Tag.Well.ImageColor3 = v82;
        end;

        local Item = v.Item;
        local Pick = u74.Pick;
        local v83;

        if Item and Pick then
            if Item == Pick then
                v83 = true;
            elseif Item.Instance == nil then
                v83 = false;
            else
                v83 = Item.Instance == Pick.Instance;
            end;
        else
            v83 = false;
        end;

        u78.Pick.Visible = v83;
    end;

    for i, v in u74.Tiles do
        if not v76[i] then
            u74:UnhoverTile(v);
            u74.TileItems[v] = nil;
            v:Destroy();
            u74.Tiles[i] = nil;
        end;
    end;
end;

function u4.BorrowCards(p84) -- Line: 460
    -- upvalues: InventoryHandler (copy)
    if p84.Borrowed then
        return;
    end;

    p84.Borrowed = {};

    for _, v in { InventoryHandler.Card, InventoryHandler.WornCard } do
        if v and not p84.Borrowed[v] then
            p84.Borrowed[v] = v.Parent;
            v.Parent = p84.Stage;
        end;
    end;
end;

function u4.ReturnCards(p85) -- Line: 471
    -- upvalues: InventoryHandler (copy)
    p85.HoverTileFrame = nil;

    if not p85.Borrowed then
        return;
    end;

    InventoryHandler:HideCard();

    for i, v in p85.Borrowed do
        i.Parent = v;
    end;

    p85.Borrowed = nil;
end;

function u4.PlaceCards(p86, p87) -- Line: 481
    -- upvalues: InventoryHandler (copy)
    local Scale = p86.Stage.HudScale.Scale;

    if Scale <= 0 then
        return;
    end;

    local AbsolutePosition = p86.Stage.AbsolutePosition;
    local v88 = (p87.AbsolutePosition - AbsolutePosition) / Scale;
    local _ = p87.AbsoluteSize / Scale;
    local Card = InventoryHandler.Card;
    local WornCard = InventoryHandler.WornCard;
    local v89 = Card.Body.AbsoluteSize.Y / Scale + 44;
    local Rail = p86.Stage.Rail;
    local v90 = (Rail.AbsolutePosition.X + Rail.AbsoluteSize.X - AbsolutePosition.X) / Scale + 14;
    Card.Size = UDim2.fromOffset(404, v89);
    local UDim2_fromOffset = UDim2.fromOffset;
    local v91 = v88.Y - 60;
    local math_max_ret = math.max(12, 1068 - v89);
    Card.Position = UDim2_fromOffset(v90, (math.clamp(v91, 12, math_max_ret)));

    if WornCard and WornCard.Visible then
        local v92 = WornCard.Body.AbsoluteSize.Y / Scale + 44;
        WornCard.Size = UDim2.fromOffset(404, v92);
        local UDim2_fromOffset2 = UDim2.fromOffset;
        local v93 = v88.Y - 60;
        local math_max_ret2 = math.max(12, 1068 - v92);
        WornCard.Position = UDim2_fromOffset2(v90 + 404 + 14, (math.clamp(v93, 12, math_max_ret2)));
    end;
end;

function u4.HoverTile(u94, u95) -- Line: 500
    -- upvalues: InventoryHandler (copy)
    local u96 = u94.TileItems[u95];

    if not (u96 and u94.Root.Visible) then
        return;
    end;

    u94.HoverTileFrame = u95;
    u94:BorrowCards();

    if not pcall(function() -- Line: 505
        -- upvalues: InventoryHandler (ref), u96 (copy), u95 (copy)
        InventoryHandler:ShowCard(u96, u95, {
            Context = InventoryHandler:ItemContext(u96)
        });
    end) then
        return;
    end;

    for _, v in { InventoryHandler.Card, InventoryHandler.WornCard } do
        local v97 = v and v.Body:FindFirstChild("Foot") and v.Body.Foot:FindFirstChild("Keys");

        if v97 then
            for _, child in v97:GetChildren() do
                if child:IsA("GuiObject") then
                    child.Visible = false;
                end;
            end;
        end;
    end;

    local CardToken = InventoryHandler.CardToken;
    task.defer(function() -- Line: 520
        -- upvalues: InventoryHandler (ref), CardToken (copy), u94 (copy), u95 (copy)
        if InventoryHandler.CardToken ~= CardToken or u94.HoverTileFrame ~= u95 then
            return;
        end;

        u94:PlaceCards(u95);
    end);
end;

function u4.UnhoverTile(p98, p99) -- Line: 526
    -- upvalues: InventoryHandler (copy)
    if p98.HoverTileFrame ~= p99 then
        return;
    end;

    p98.HoverTileFrame = nil;
    InventoryHandler:HideCard();
end;

function u4.Chip(p100, p101, p102, p103) -- Line: 532
    -- upvalues: Color3_new_ret (copy)
    p101.Visible = true;
    p101.Text.Text = p102;
    p101.Text.TextColor3 = p103:Lerp(Color3_new_ret, 0.55);
    p101.Well.ImageColor3 = p103;
end;

function u4.RenderCentre(p104) -- Line: 539
    -- upvalues: InventoryHandler (copy), u1 (copy), DreadforgedData (copy)
    local Ring = p104.Ring;
    local Kit = InventoryHandler.Kit;
    local Entry = p104.Entry;
    local v105 = p104.Mode == "Brand";
    Ring.Socket.Empty.Visible = Entry == nil;
    Ring.Socket.Glyph.Visible = Entry ~= nil;
    Ring.ItemName.Visible = Entry ~= nil;
    Ring.Line.Visible = Entry ~= nil;
    Ring.Tiers.Visible = not v105;
    Ring.Wheel.Visible = v105;
    Ring.PinTop.Visible = v105;
    local v106;

    if v105 then
        v106 = p104.Level >= 2;
    else
        v106 = v105;
    end;

    Ring.PinBottom.Visible = v106;

    if v105 then
        Ring.Shards.Visible = false;
        Ring.Gold.Visible = false;
        Ring.Material.Visible = false;
        p104.NextTier = nil;
    end;

    if not Entry then
        Ring.Socket.Frame.ImageColor3 = u1.Dim;
        Ring.Shards.Visible = false;
        Ring.Gold.Visible = false;
        Ring.Material.Visible = false;
        Ring.Tiers.Visible = false;

        if v105 and not p104.Spinning then
            p104:LayWheel(nil, false);
        end;

        return;
    end;

    local Data = Entry.Data;
    local Item = Entry.Item;
    local v107 = Kit.RarityOf(Entry.Tier);
    Ring.Socket.Frame.ImageColor3 = v107.Color;
    Ring.Socket.Glow.ImageColor3 = v107.Color;
    Ring.Socket.Glyph.Image = Kit.GlyphFor(Data);
    Ring.Socket.Glyph.ImageColor3 = Kit.LightOf(v107.Color, 0.38);
    Kit.PaintArt(Ring.Socket.Glyph, Data);
    Ring.ItemName.Text = InventoryHandler:PrefixedName(Item, Data);
    Ring.ItemName.TextColor3 = Kit.LightOf(v107.Color, 0.3);
    local Line = Ring.Line;

    if not v105 then
        p104:Chip(Line.From, string.upper(v107.Name), v107.Color);

        if Entry.Status == "Tempered" then
            Line.Arrow.Visible = false;
            p104:Chip(Line.To, "TEMPERED", u1.Ember);
        else
            local v108 = Kit.RarityOf(Entry.Tier + 1);
            Line.Arrow.Visible = true;
            p104:Chip(Line.To, string.upper(v108.Name), v108.Color);
        end;

        p104:RenderTiers(Entry);
        p104:RenderCost(Entry);

        return;
    end;

    local v109 = Item.DreadAffix and DreadforgedData.Affixes[Item.DreadAffix];
    p104:Chip(Line.From, v109 and (string.upper(v109.Name) or "UNBRANDED") or "UNBRANDED", v109 and u1.VioletWell or u1.Dim);
    Line.Arrow.Visible = false;
    Line.To.Visible = false;

    if not p104.Spinning then
        local v110;

        if p104.Pending then
            v110 = p104.Pending.Options or nil;
        else
            v110 = nil;
        end;

        p104:LayWheel(v110, p104.Pending ~= nil);
    end;
end;

function u4.RenderTiers(p111, p112) -- Line: 602
    -- upvalues: InventoryHandler (copy), Color3_new_ret2 (copy), u1 (copy), u2 (copy), Color3_new_ret (copy)
    local Kit = InventoryHandler.Kit;
    local v113 = p112.Status == "Tempered";
    p111.NextTier = nil;

    for i = 1, 5 do
        local v114 = p111.Ring.Tiers:FindFirstChild("Tier" .. i);
        local v115;

        if v114 then
            local Color = Kit.RarityOf(i).Color;
            local v116 = i <= p112.Tier;
            local v117 = not v113 and i == p112.Tier + 1;
            v114.Fill.BackgroundColor3 = v116 and Color and Color or (v117 and Color:Lerp(Color3_new_ret2, 0.6) or u1.Off);
            v114.Frame.ImageColor3 = (v116 or v117) and Color and Color or u1.Ghost;
            v114.Numeral.Text = u2[i];
            v114.Numeral.TextColor3 = v116 and Color3_new_ret or (v117 and Color:Lerp(Color3_new_ret, 0.5) or u1.Dim);
            v114.Glow.ImageColor3 = Color;
            v114.Glow.ImageTransparency = v116 and 0.7 or 1;
            v114.Lock.Visible = p112.Tier + 1 < i;

            if v117 then
                p111.NextTier = v114;
                v115 = i;
            else
                v115 = i;
            end;
        else
            v115 = i;
        end;
    end;
end;

function u4.RenderCost(p118, p119) -- Line: 626
    -- upvalues: InventoryHandler (copy), ItemsData (copy), TemperData (copy), bagCount (copy), u1 (copy), Color3_new_ret (copy), comma (copy)
    local Ring = p118.Ring;
    local Kit = InventoryHandler.Kit;
    local Cost = p119.Cost;
    local v120 = ItemsData[TemperData.ShardId];
    local v121 = Cost and (math.min(Cost.Shards or 0, 6) or 0) or 0;
    local v122 = bagCount(TemperData.ShardId);
    Ring.Shards.Visible = v121 > 0;
    p118.ShardNodes = {};

    for i = 1, 6 do
        local v123 = Ring.Shards:FindFirstChild("Shard" .. i);
        local v124;

        if v123 then
            v123.Visible = i <= v121;

            if i <= v121 then
                local v125 = i <= v122;
                local math_rad_ret = math.rad(90 - (i - (v121 + 1) / 2) * 15);
                v123.Position = UDim2.new(0.5, math.cos(math_rad_ret) * 315, 0.5, math.sin(math_rad_ret) * 315);
                v123.Size = UDim2.fromOffset(66, 66);
                v123.Fill.BackgroundColor3 = v125 and u1.VioletDeep or u1.Off;
                v123.Frame.ImageColor3 = v125 and u1.Violet or u1.Ghost;

                if v120 and v120.ItemImage_ ~= "" then
                    v123.Icon.Image = v120.ItemImage_;
                end;

                v123.Icon.ImageColor3 = Color3_new_ret;
                v123.Icon.ImageTransparency = v125 and 0 or 0.7;
                v123.Glow.ImageColor3 = u1.VioletWell;
                v123.Glow.ImageTransparency = 1;
                v123:SetAttribute("Filled", v125);
                table.insert(p118.ShardNodes, v123);
                v124 = i;
            else
                v124 = i;
            end;
        else
            v124 = i;
        end;
    end;

    Ring.Gold.Visible = Cost ~= nil;

    if Cost then
        local v126 = bagCount(1) < (Cost.Gold or 0);
        Ring.Gold.Amount.Text = comma(Cost.Gold);
        Ring.Gold.Amount.TextColor3 = v126 and u1.Red or u1.Body;
        Ring.Gold.Frame.ImageColor3 = v126 and u1.Ghost or u1.Gold;
        Ring.Gold.Icon.ImageTransparency = v126 and 0.5 or 0;
    end;

    local v127;

    if Cost then
        v127 = Cost.MaterialId;
    else
        v127 = Cost;
    end;

    Ring.Material.Visible = v127 ~= nil;

    if v127 then
        local v128 = ItemsData[v127];
        local v129 = bagCount(v127);
        local v130 = v129 < (Cost.Material or 0);
        local v131;

        if v128 then
            v131 = v128.Tier;
        else
            v131 = v128;
        end;

        local v132 = Kit.RarityOf(v131);
        Ring.Material.Icon.Image = Kit.GlyphFor(v128);
        Ring.Material.Icon.ImageColor3 = Kit.LightOf(v132.Color, 0.38);
        Kit.PaintArt(Ring.Material.Icon, v128);
        Ring.Material.Icon.ImageTransparency = v130 and 0.5 or 0;
        Ring.Material.Amount.Text = `{v129}/{Cost.Material}`;
        Ring.Material.Amount.TextColor3 = v130 and u1.Red or u1.Body;
        Ring.Material.Frame.ImageColor3 = v130 and u1.Ghost or v132.Color;
    end;
end;

function u4.RenderSide(p133) -- Line: 682
    local v134 = p133.Mode == "Brand";
    p133.Side.TemperView.Visible = not v134;
    p133.Side.BrandView.Visible = v134;

    if v134 then
        p133:RenderBrandSide();

        return;
    end;

    p133:RenderStats();
end;

function u4.RenderStats(p135) -- Line: 693
    -- upvalues: InventoryHandler (copy), clearFrames (copy), TemperBench (copy), StatData (copy), u1 (copy)
    local TemperView = p135.Side.TemperView;
    local Kit = InventoryHandler.Kit;
    clearFrames(TemperView.Rows);
    TemperView.Note.Text = "";
    local Entry = p135.Entry;
    TemperView.Rule.Visible = Entry ~= nil;
    p135:RenderCostList(Entry);

    if not Entry then
        return;
    end;

    local Data = Entry.Data;
    local Item = Entry.Item;
    local v136 = InventoryHandler:GetPreviewStats(Data, Item) or {};
    local v137;

    if Entry.Status == "Tempered" then
        v137 = nil;
    else
        v137 = TemperBench.AfterStats(InventoryHandler, Data, Item) or nil;
    end;

    local v138 = {};

    for i, v in pairs(v137 or v136) do
        if type(v) == "number" then
            table.insert(v138, i);
        end;
    end;

    table.sort(v138, function(p139, p140) -- Line: 711
        -- upvalues: StatData (ref)
        return (p139 == "BaseDamage" and "Base Damage" or (p139 == "InitiativeBonus" and "Initiative" or (StatData.Stats[p139] or string.gsub(p139, "(%l)(%u)", "%1 %2")))) < (p140 == "BaseDamage" and "Base Damage" or (p140 == "InitiativeBonus" and "Initiative" or (StatData.Stats[p140] or string.gsub(p140, "(%l)(%u)", "%1 %2"))));
    end);
    TemperView.Rule.Label.Text = Entry.Status == "Tempered" and "TEMPERED" or "STATS";

    for i, v in v138 do
        local v141 = p135.Templates.StatRow:Clone();
        v141.Name = v;
        v141.LayoutOrder = i;
        v141.StatName.Text = v == "BaseDamage" and "Base Damage" or (v == "InitiativeBonus" and "Initiative" or (StatData.Stats[v] or string.gsub(v, "(%l)(%u)", "%1 %2")));
        local v142 = v136[v] or 0;

        if v137 then
            local v143 = v137[v] or 0;
            v141.Values.Text = `{Kit.FormatStat(v, v142)}  <font color="#d6c6ff">→ {Kit.FormatStat(v, v143)}</font>`;
            local v144 = v143 - v142;
            v141.Gain.Visible = math.abs(v144) > 0.001;
            v141.Gain.Text = "▲ " .. Kit.FormatStat(v, (math.abs(v144)));
            v141.Gain.TextColor3 = u1.Green;
        else
            v141.Values.Text = Kit.FormatStat(v, v142);
            v141.Gain.Visible = false;
        end;

        v141.Visible = true;
        v141.Parent = TemperView.Rows;
    end;
end;

function u4.RenderCostList(p145, p146) -- Line: 737
    -- upvalues: InventoryHandler (copy), clearFrames (copy), ItemsData (copy), TemperData (copy), bagCount (copy), comma (copy), u1 (copy)
    local TemperView = p145.Side.TemperView;
    local Kit = InventoryHandler.Kit;
    clearFrames(TemperView.CostRows);
    p145.CostRows = {};
    local v147;

    if p146 and p146.Status ~= "Tempered" then
        v147 = p146.Cost or nil;
    else
        v147 = nil;
    end;

    TemperView.CostRule.Visible = v147 ~= nil;

    if not v147 then
        return;
    end;

    local v148 = {};
    local v149 = ItemsData[TemperData.ShardId];

    if (v147.Shards or 0) > 0 then
        local v150 = {
            Key = "Shards",
            Name = v149 and (v149.ItemName or "Eclipse Shard") or "Eclipse Shard",
            Have = bagCount(TemperData.ShardId),
            Need = v147.Shards,
            Data = v149
        };
        table.insert(v148, v150);
    end;

    if (v147.Gold or 0) > 0 then
        local v151 = {
            Key = "Gold",
            Name = "Gold",
            Gold = true,
            Have = bagCount(1),
            Need = v147.Gold
        };
        table.insert(v148, v151);
    end;

    if v147.MaterialId then
        local v152 = ItemsData[v147.MaterialId];
        local v153 = {
            Key = "Material",
            Name = v152 and (v152.ItemName or "Material") or "Material",
            Have = bagCount(v147.MaterialId),
            Need = v147.Material or 0,
            Data = v152
        };
        table.insert(v148, v153);
    end;

    for i, v in v148 do
        local v154 = p145.Templates.CostRow:Clone();
        local v155 = v.Have < v.Need;
        v154.Name = v.Key;
        v154.LayoutOrder = i;
        v154.ItemName.Text = v.Name;
        v154.Amount.Text = v.Gold and comma(v.Need) or `{comma(v.Have)}/{comma(v.Need)}`;
        v154.Amount.TextColor3 = v155 and u1.Red or u1.Body;

        if v.Gold then
            v154.Icon.Image = p145.Ring.Gold.Icon.Image;
            v154.Icon.ImageColor3 = p145.Ring.Gold.Icon.ImageColor3;
        elseif v.Data then
            local v156 = Kit.RarityOf(v.Data.Tier);
            v154.Icon.Image = Kit.GlyphFor(v.Data);
            v154.Icon.ImageColor3 = Kit.LightOf(v156.Color, 0.38);
            Kit.PaintArt(v154.Icon, v.Data);
        end;

        v154.Icon.ImageTransparency = v155 and 0.45 or 0;
        v154:SetAttribute("Rest", v154.Well.ImageColor3);
        v154.Visible = true;
        v154.Parent = TemperView.CostRows;
        p145.CostRows[v.Key] = v154;
    end;
end;

function u4.LightCost(p157, p158, p159) -- Line: 782
    -- upvalues: TweenInfo_new_ret (copy), u1 (copy), TweenService (copy)
    local v160 = p157.CostRows and p157.CostRows[p158];

    if not (v160 and v160.Parent) then
        return;
    end;

    TweenService:Create(v160.Well, TweenInfo_new_ret, {
        ImageColor3 = p159 and u1.VioletWell or v160:GetAttribute("Rest")
    }):Play();
end;

function u4.AffixCard(p161, p162, p163, p164, p165) -- Line: 788
    -- upvalues: DreadforgedData (copy), VowData (copy), u2 (copy)
    local v166 = DreadforgedData.Affixes[p163];
    local v167 = p161.Templates.AffixCard:Clone();
    v167.Name = tostring(p163);
    v167.LayoutOrder = p165;
    v167.Body.AffixName.Text = v166 and v166.Name or tostring(p163);
    local Answers = v167.Body.Answers;
    local string_upper = string.upper;
    local v168 = VowData.ById[p163];
    local v169 = v168 and v168.Name or tostring(p163);

    if p164 and (v168 and (v168.Ranks and #v168.Ranks) or 1) > 1 then
        v169 = `{v169} {u2[p164] or p164}`;
    end;

    Answers.Text = "ANSWERS " .. string_upper(v169);
    local success, result = pcall(DreadforgedData.Describe, p163, p164);
    v167.Body.Effect.Text = success and result and result or "";
    v167.Body.Keep.Visible = false;
    v167.Visible = true;
    v167.Parent = p162;

    return v167;
end;

function u4.RenderBrandSide(u170) -- Line: 803
    -- upvalues: clearFrames (copy), DreadforgedData (copy)
    local BrandView = u170.Side.BrandView;
    clearFrames(BrandView.Cards);
    clearFrames(BrandView.Picks);
    local Entry = u170.Entry;
    local v171;

    if Entry then
        v171 = Entry.Item;
    else
        v171 = Entry;
    end;

    local v172;

    if v171 then
        v172 = v171.DreadAffix;
    else
        v172 = v171;
    end;

    BrandView.Rule.Visible = Entry ~= nil;
    BrandView.Rule.Label.Text = v172 and "NOW" or "UNBRANDED";

    if v172 and DreadforgedData.Affixes[v172] then
        u170:AffixCard(BrandView.Cards, v172, v171.DreadRank or 1, 1);
    end;

    local Pending = u170.Pending;
    local v173;

    if Pending == nil then
        v173 = false;
    else
        v173 = not u170.Spinning;
    end;

    BrandView.PickRule.Visible = v173;

    if not v173 then
        return;
    end;

    for i, v in Pending.Options do
        local Keep = u170:AffixCard(BrandView.Picks, v, Pending.Ranks[i] or 1, i).Body.Keep;
        Keep.Visible = true;
        u170.Fx:Attach(Keep, {
            Scale = 1.03,
            Press = 0.96,
            Frames = { Keep.Border }
        });
        Keep.Activated:Connect(function() -- Line: 824
            -- upvalues: u170 (copy), i (copy)
            u170:Keep(i);
        end);
    end;
end;

function u4.RenderAction(p174) -- Line: 830
    -- upvalues: bagCount (copy), DreadforgedData (copy), u1 (copy)
    local Action = p174.Stage.Action;
    local Entry = p174.Entry;
    local v175 = "Temper";
    local v176 = false;

    if p174.Mode == "Temper" then
        if Entry then
            if Entry.Status == "Ready" then
                v176 = true;
            elseif Entry.Status == "Short" then
                v175 = "Not enough";
            elseif Entry.Status == "Locked" then
                v175 = "Needs Zone 3";
            else
                v175 = "Tempered";
            end;
        end;
    elseif p174.Pending then
        v175 = "Keep one";
    elseif bagCount(DreadforgedData.Brand.ItemId) < 1 then
        v175 = "No Vowbrand";
    elseif #p174:RollPool() == 0 then
        v175 = "No vows sworn";
    else
        v175 = Entry and Entry.Item.DreadAffix and "Rebrand" or "Brand";

        if Entry == nil then
            v176 = false;
        else
            v176 = true;
        end;
    end;

    local v177 = v176 and not p174.Busy and not p174.Spinning;
    Action.Label.Text = v175;
    Action:SetAttribute("Disabled", not v177);
    Action.Label.TextColor3 = v177 and u1.Ready or u1.Idle;
end;

function u4.LayWheel(p178, p179, p180) -- Line: 862
    -- upvalues: VowData (copy), u2 (copy), u1 (copy), Color3_new_ret (copy)
    local Wheel = p178.Ring.Wheel;
    local v181 = p178.Entry and p178.Entry.Item.DreadAffix;
    local v182 = {};

    for _, v in p179 or {} do
        v182[v] = true;
    end;

    local v183 = {};
    local v184 = {};

    for _, v in p178.Vows do
        v183[v.Id] = v.Rank;

        if not v182[v.Id] and #v184 < 30 - #(p179 or {}) then
            table.insert(v184, v);
        end;
    end;

    local v185 = p178.Pending and (p178.Pending.Ranks or {}) or {};
    local v186 = {};

    if p179 and #p179 >= 2 then
        local v187 = #v184;
        local math_ceil_ret = math.ceil(v187 / 2);
        table.insert(v186, {
            Angle = 0,
            Chosen = 1,
            Id = p179[1],
            Rank = v185[1]
        });

        for i = 1, math_ceil_ret do
            table.insert(v186, {
                Id = v184[i].Id,
                Angle = i * 180 / (math_ceil_ret + 1)
            });
            local _ = i;
        end;

        table.insert(v186, {
            Angle = 180,
            Chosen = 2,
            Id = p179[2],
            Rank = v185[2]
        });

        for i = math_ceil_ret + 1, v187 do
            table.insert(v186, {
                Id = v184[i].Id,
                Angle = (i - math_ceil_ret) * 180 / (v187 - math_ceil_ret + 1) + 180
            });
            local _ = i;
        end;
    elseif p179 and #p179 == 1 then
        table.insert(v186, {
            Angle = 0,
            Chosen = 1,
            Id = p179[1]
        });

        for i, v in v184 do
            table.insert(v186, {
                Id = v.Id,
                Angle = 360 * i / (#v184 + 1)
            });
        end;
    else
        for i, v in v184 do
            local v188 = {
                Id = v.Id,
                Angle = 360 * (i - 1) / math.max(#v184, 1)
            };
            table.insert(v186, v188);
        end;
    end;

    local v189 = #v186 > 8;
    local v190;

    if v189 then
        local math_floor_ret = math.floor(1979.2033717615698 / #v186 * 0.74);
        v190 = math.clamp(math_floor_ret, 44, 84) or 84;
    else
        v190 = 84;
    end;

    p178.WheelNodes = {};

    for i = 1, 30 do
        local v191 = Wheel:FindFirstChild("Node" .. i);
        local v192;

        if v191 then
            local v193 = v186[i];
            v191.Visible = v193 ~= nil;

            if v193 then
                local math_rad_ret = math.rad(v193.Angle);
                v191.Position = UDim2.new(0.5, math.sin(math_rad_ret) * 315, 0.5, -math.cos(math_rad_ret) * 315);
                v191.Rotation = -Wheel.Rotation;
                local v194 = v193.Rank or (v183[v193.Id] or 1);
                local v195;

                if p180 then
                    v195 = v193.Chosen ~= nil;
                else
                    v195 = p180;
                end;

                local v196 = v195 and (v189 and 72 or 84) or v190;
                v191.Size = UDim2.fromOffset(v196, v196);
                v191:SetAttribute("Rest", v196);
                v191:SetAttribute("Named", not v189 or v195);
                v191.VowName.Visible = not v189 or (v195 or p178.Hovered == v191);
                v191.Numeral.TextSize = math.floor(v196 * 0.36);
                local v197 = v193.Id == v181;
                local v198;

                if v193.Angle > 90 then
                    v198 = v193.Angle < 270;
                else
                    v198 = false;
                end;

                v191.VowName.AnchorPoint = v198 and Vector2.new(0.5, 1) or Vector2.new(0.5, 0);
                v191.VowName.Position = v198 and UDim2.new(0.5, 0, 0, -2) or UDim2.new(0.5, 0, 1, 2);
                local VowName = v191.VowName;
                local string_upper = string.upper;
                local Id = v193.Id;
                local v199 = VowData.ById[Id];
                local v200 = v199 and v199.Name or tostring(Id);
                local _ = v199 and v199.Ranks;
                VowName.Text = string_upper(v200);
                v191.Numeral.Text = u2[v194] or tostring(v194);
                v191.Fill.BackgroundColor3 = v195 and u1.VioletWell or (v197 and u1.Off or u1.VioletDeep);
                v191.Frame.ImageColor3 = v195 and u1.Violet or (v197 and u1.Ghost or u1.Bone);
                v191.Numeral.TextColor3 = v195 and Color3_new_ret or (v197 and u1.Dim or u1.Body);
                v191.VowName.TextColor3 = v195 and u1.Violet or (v197 and u1.Dim or u1.Muted);
                v191.Glow.ImageColor3 = u1.VioletWell;
                v191.Glow.ImageTransparency = v195 and 0.45 or 1;
                table.insert(p178.WheelNodes, {
                    Node = v191,
                    Slot = v193
                });
                v192 = i;
            else
                v192 = i;
            end;
        else
            v192 = i;
        end;
    end;
end;

function u4.Spin(u201, u202, u203) -- Line: 938
    -- upvalues: TweenInfo_new_ret2 (copy), TweenService (copy), TweenInfo_new_ret4 (copy), TweenInfo_new_ret5 (copy)
    local Wheel = u201.Ring.Wheel;
    u201.Spinning = true;
    Wheel.Rotation = 0;
    u201:LayWheel(u202, false);
    Wheel.Rotation = math.random(20, 340);
    u201.LastTick = nil;
    u201:RenderAction();
    u201:RenderSide();
    local v204 = TweenService:Create(Wheel, TweenInfo_new_ret2, {
        Rotation = 1440
    });
    v204:Play();
    v204.Completed:Connect(function() -- Line: 949
        -- upvalues: Wheel (copy), u201 (copy), u202 (copy), TweenInfo_new_ret4 (ref), TweenService (ref), TweenInfo_new_ret5 (ref), u203 (copy)
        Wheel.Rotation = 0;
        u201.Spinning = false;

        if not u201.Root.Visible then
            return;
        end;

        u201:LayWheel(u202, true);

        for _, v in u201.WheelNodes do
            if v.Slot.Chosen then
                local Node = v.Node;
                local v205 = Node:GetAttribute("Rest") or 84;
                Node.Size = UDim2.fromOffset(v205 + 20, v205 + 20);
                TweenService:Create(Node, TweenInfo_new_ret4, {
                    Size = UDim2.fromOffset(v205, v205)
                }):Play();
                Node.Glow.ImageTransparency = 0;
                TweenService:Create(Node.Glow, TweenInfo_new_ret5, {
                    ImageTransparency = 0.45
                }):Play();
            end;
        end;

        for _, v in { u201.Ring.PinTop, u201.Ring.PinBottom } do
            v.Glow.ImageTransparency = 0;
            TweenService:Create(v.Glow, TweenInfo_new_ret5, {
                ImageTransparency = 0.5
            }):Play();
        end;

        u201.Boost = 0.8;
        u201.Fx:Play("Stamp");
        u203();
    end);
end;

function u4.Act(p206) -- Line: 974
    if p206.Busy or p206.Spinning then
        return;
    end;

    if p206.Stage.Action:GetAttribute("Disabled") then
        p206.Fx:Play("Denied");

        return;
    end;

    if p206.Mode == "Temper" then
        p206:Temper();

        return;
    end;

    p206:Brand();
end;

function u4.Temper(p207) -- Line: 987
    -- upvalues: InventoryHandler (copy), u1 (copy)
    local Entry = p207.Entry;

    if not Entry or Entry.Status ~= "Ready" then
        return;
    end;

    p207.Busy = true;
    p207:RenderAction();
    local v208, v209 = p207:Request("Temper", {
        Item = Entry.Item.Instance
    });

    if v208 then
        p207:PlayTemper(Entry);

        return;
    end;

    p207.Busy = false;
    p207.Fx:Play("Denied");
    InventoryHandler:ShowFloatingText(type(v209) == "string" and v209 and v209 or "Could not temper that", u1.Red);
    p207:Render();
end;

function u4.PlayTemper(u210, u211) -- Line: 1003
    -- upvalues: TweenInfo_new_ret3 (copy), TweenService (copy), TweenInfo_new_ret4 (copy), TweenInfo_new_ret (copy), Color3_new_ret (copy), TweenInfo_new_ret5 (copy), InventoryHandler (copy), u1 (copy)
    local Ring = u210.Ring;
    local UDim2_new_ret = UDim2.new(0.5, 0, 0.5, -36);
    local ShardNodes = u210.ShardNodes;

    for i, v in ShardNodes do
        task.delay((i - 1) * 0.06, function() -- Line: 1008
            -- upvalues: v (copy), TweenInfo_new_ret3 (ref), UDim2_new_ret (copy), TweenService (ref)
            v.Glow.ImageTransparency = 0.2;
            TweenService:Create(v, TweenInfo_new_ret3, {
                Position = UDim2_new_ret,
                Size = UDim2.fromOffset(22, 22)
            }):Play();
            TweenService:Create(v.Icon, TweenInfo_new_ret3, {
                ImageTransparency = 0.5
            }):Play();
        end);
    end;

    task.delay(#ShardNodes * 0.06 + 0.42, function() -- Line: 1014
        -- upvalues: ShardNodes (copy), u210 (copy), Ring (copy), TweenInfo_new_ret4 (ref), TweenService (ref), TweenInfo_new_ret (ref), Color3_new_ret (ref), TweenInfo_new_ret5 (ref), InventoryHandler (ref), u211 (copy), u1 (ref)
        for _, v in ShardNodes do
            v.Visible = false;
        end;

        if not u210.Root.Visible then
            u210.Busy = false;

            return;
        end;

        u210.Fx:Play("Stamp");
        u210.Boost = 1.2;
        Ring.Socket.Size = UDim2.fromOffset(180, 180);
        TweenService:Create(Ring.Socket, TweenInfo_new_ret4, {
            Size = u210.SocketSize
        }):Play();
        local NextTier = u210.NextTier;

        if NextTier then
            TweenService:Create(NextTier.Fill, TweenInfo_new_ret, {
                BackgroundColor3 = NextTier.Frame.ImageColor3
            }):Play();
            NextTier.Numeral.TextColor3 = Color3_new_ret;
            NextTier.Glow.ImageTransparency = 0;
            TweenService:Create(NextTier.Glow, TweenInfo_new_ret5, {
                ImageTransparency = 0.7
            }):Play();
            u210.NextTier = nil;
        end;

        InventoryHandler:ShowFloatingText(`Tempered {u211.Data.ItemName}`, u1.Amber);
        task.delay(0.8, function() -- Line: 1036
            -- upvalues: u210 (ref)
            u210.Busy = false;

            if u210.Root.Visible then
                u210:Render();
            end;
        end);
    end);
end;

function u4.Brand(u212) -- Line: 1045
    -- upvalues: InventoryHandler (copy), u1 (copy), DreadforgedData (copy)
    local Entry = u212.Entry;

    if not Entry then
        return;
    end;

    u212.Busy = true;
    u212:RenderAction();
    local v213, u214 = u212:Request("Brand", {
        Item = Entry.Item.Instance
    });
    u212.Busy = false;

    if v213 then
        local v215;

        if type(u214) == "table" and type(u214.Options) == "table" then
            v215 = u214.Options;
            u212.Pending = {
                Options = v215,
                Ranks = type(u214.Ranks) == "table" and (u214.Ranks or {}) or {}
            };
        else
            v215 = { u214 };
        end;

        u212:Spin(v215, function() -- Line: 1065
            -- upvalues: u212 (copy), DreadforgedData (ref), u214 (copy), InventoryHandler (ref), Entry (copy), u1 (ref)
            if u212.Pending then
                u212:Render();

                return;
            end;

            local v216 = DreadforgedData.Affixes[u214];
            InventoryHandler:ShowFloatingText(`{v216 and v216.Name or "A vow"} burned into {Entry.Data.ItemName}`, u1.Violet);
            u212:RenderAction();
            task.delay(1.2, function() -- Line: 1073
                -- upvalues: u212 (ref)
                if u212.Root.Visible and not u212.Spinning then
                    u212:Render();
                end;
            end);
        end);

        return;
    end;

    u212.Fx:Play("Denied");
    InventoryHandler:ShowFloatingText(type(u214) == "string" and u214 and u214 or "Could not brand that", u1.Red);
    u212:Render();
end;

function u4.Keep(u217, p218) -- Line: 1081
    -- upvalues: TweenInfo_new_ret4 (copy), TweenService (copy), TweenInfo_new_ret5 (copy), TweenInfo_new_ret (copy), u1 (copy), clearFrames (copy), DreadforgedData (copy), InventoryHandler (copy)
    if u217.Busy or (u217.Spinning or not u217.Pending) then
        return;
    end;

    u217.Busy = true;
    local v219, v220 = u217:Request("BrandPick", {
        Choice = p218
    });
    u217.Busy = false;

    if not v219 then
        u217.Fx:Play("Denied");
        u217:Render();

        return;
    end;

    u217.Pending = nil;

    for _, v in u217.WheelNodes do
        local Node = v.Node;

        if v.Slot.Chosen == p218 then
            local v221 = Node:GetAttribute("Rest") or 84;
            Node.Size = UDim2.fromOffset(v221 + 20, v221 + 20);
            TweenService:Create(Node, TweenInfo_new_ret4, {
                Size = UDim2.fromOffset(v221, v221)
            }):Play();
            Node.Glow.ImageTransparency = 0;
            TweenService:Create(Node.Glow, TweenInfo_new_ret5, {
                ImageTransparency = 0.45
            }):Play();
        elseif v.Slot.Chosen then
            TweenService:Create(Node.Fill, TweenInfo_new_ret, {
                BackgroundColor3 = u1.Off
            }):Play();
            TweenService:Create(Node.Glow, TweenInfo_new_ret, {
                ImageTransparency = 1
            }):Play();
            Node.VowName.TextColor3 = u1.Dim;
        end;
    end;

    clearFrames(u217.Side.BrandView.Picks);
    u217.Side.BrandView.PickRule.Visible = false;
    u217.Boost = 0.8;
    u217.Fx:Play("Stamp");
    local v222 = DreadforgedData.Affixes[v220];
    local v223 = u217.Entry and u217.Entry.Data;
    InventoryHandler:ShowFloatingText(`{v222 and v222.Name or "A vow"} burned into {v223 and v223.ItemName or "your gear"}`, u1.Violet);
    task.delay(1.2, function() -- Line: 1113
        -- upvalues: u217 (copy)
        if u217.Root.Visible and not u217.Spinning then
            u217:Render();
        end;
    end);
end;

function u4.StartLoop(u224) -- Line: 1120
    -- upvalues: RunService (copy)
    if u224.Loop then
        return;
    end;

    u224.Loop = RunService.RenderStepped:Connect(function(p225) -- Line: 1122
        -- upvalues: u224 (copy)
        u224:Step(p225);
    end);
end;

function u4.StopLoop(p226) -- Line: 1127
    if p226.Loop then
        p226.Loop:Disconnect();
        p226.Loop = nil;
    end;
end;

function u4.StepMotes(p227, p228) -- Line: 1134
    for _, v in p227.Motes do
        local v229 = p228 - v.Born;

        if v.Life < v229 then
            local v230 = v.Life == 0;
            v.Life = 2.4 + math.random() * 2.2;
            local v231;

            if v230 then
                v231 = p228 - math.random() * v.Life or p228;
            else
                v231 = p228;
            end;

            v.Born = v231;
            v.X = (math.random() - 0.5) * 300;
            v.Y = 40 + math.random() * 130;
            v.Drift = (math.random() - 0.5) * 36;
            v.Rise = 120 + math.random() * 100;
            v.Size = math.random(8, 16);
            v229 = p228 - v.Born;
        end;

        local v232 = v229 / v.Life;
        local Label = v.Label;
        Label.Position = UDim2.new(0.5, v.X + v.Drift * v232, 0.5, v.Y - v.Rise * v232);
        Label.Size = UDim2.fromOffset(v.Size, v.Size);
        Label.ImageTransparency = 1 - math.sin(v232 * 3.141592653589793) * (0.7 + p227.Boost * 0.3);
    end;
end;

function u4.Step(p233, p234) -- Line: 1156
    p233.Clock = p233.Clock + p234;
    local Clock = p233.Clock;
    local Ring = p233.Ring;
    local Boost = p233.Boost;
    Ring.Corona.Rotation = (Ring.Corona.Rotation + p234 * (5 + Boost * 70)) % 360;
    Ring.Ticks.Rotation = (Ring.Ticks.Rotation - p234 * (2.5 + Boost * 30)) % 360;
    Ring.Orbit.Rotation = (Ring.Orbit.Rotation + p234 * (1.2 + Boost * 14)) % 360;
    Ring.Sun.Rotation = (Ring.Sun.Rotation - p234 * 0.6) % 360;
    local Halo = Ring.Halo;
    local v235 = p233.HaloBase + math.sin(Clock * 1.3) * 0.07 - Boost * 0.5;
    Halo.ImageTransparency = math.clamp(v235, 0, 1);
    local InnerGlow = Ring.InnerGlow;
    local v236 = p233.InnerBase + math.sin(Clock * 1.9 + 1) * 0.08 - Boost * 0.6;
    InnerGlow.ImageTransparency = math.clamp(v236, 0, 1);
    local Glow = Ring.Socket.Glow;
    local v237 = p233.SocketGlowBase + math.sin(Clock * 1.6) * 0.12 - Boost * 0.4;
    Glow.ImageTransparency = math.clamp(v237, 0, 1);
    Ring.Socket.Position = UDim2.new(0.5, 0, 0.5, math.sin(Clock * 1.6) * 4 + -36);

    if p233.Mode == "Temper" then
        if p233.NextTier then
            p233.NextTier.Glow.ImageTransparency = math.sin(Clock * 3.2) * 0.25 + 0.55;
        end;

        if not p233.Busy then
            for i, v in p233.ShardNodes do
                if v:GetAttribute("Filled") then
                    v.Glow.ImageTransparency = math.sin(Clock * 2.4 + i * 0.7) * 0.14 + 0.72;
                end;
            end;
        end;
    else
        local Wheel = Ring.Wheel;
        local v238 = -Wheel.Rotation;

        for _, v in p233.WheelNodes do
            v.Node.Rotation = v238;
        end;

        if p233.Spinning and #p233.WheelNodes > 0 then
            local math_floor_ret = math.floor(Wheel.Rotation / (360 / #p233.WheelNodes));

            if math_floor_ret ~= p233.LastTick then
                p233.LastTick = math_floor_ret;
                p233.Fx:Play("Hover");
            end;
        end;
    end;

    p233.Boost = math.max(0, Boost - p234 * 1.1);
    p233:StepMotes(Clock);
end;

return u4;
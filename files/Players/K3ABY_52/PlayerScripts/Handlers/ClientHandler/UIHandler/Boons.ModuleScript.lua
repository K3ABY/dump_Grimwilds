-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local HttpService = game:GetService("HttpService");
local ContentProvider = game:GetService("ContentProvider");
local ButtonFX = require(script.Parent.ButtonFX);
local BoonData = require(ReplicatedStorage.Data.BoonData);
local KeywordTips = require(ReplicatedStorage.Classes.KeywordTips);
local LocalPlayer = Players.LocalPlayer;
local Storage = ReplicatedStorage.Storage;
local u1 = {
    Text = Color3.fromRGB(242, 234, 215),
    Muted = Color3.fromRGB(148, 141, 126),
    Amber = Color3.fromRGB(217, 191, 126),
    Gold = Color3.fromRGB(240, 213, 138),
    Self = Color3.fromRGB(246, 220, 150),
    Urgent = Color3.fromRGB(255, 106, 94),
    Chosen = Color3.fromRGB(240, 213, 138),
    Frame = Color3.fromRGB(255, 246, 226),
    White = Color3.new(1, 1, 1),
    Body = Color3.fromRGB(201, 192, 168)
};

local function gradient(p2, p3) -- Line: 28
    return ColorSequence.new({ ColorSequenceKeypoint.new(0, p2), ColorSequenceKeypoint.new(1, p3) });
end;

local u4 = {
    Common = {
        Frame = "rbxassetid://82025738330774",
        Accent = "rbxassetid://104468592586009",
        Tag = "COMMON",
        Keyword = "#f0e2be",
        Order = 1,
        FrameTint = Color3.fromRGB(201, 192, 168),
        AccentTint = Color3.fromRGB(255, 240, 214),
        Name = Color3.fromRGB(242, 234, 215),
        TagColour = Color3.fromRGB(231, 222, 198),
        Glow = Color3.fromRGB(232, 222, 196),
        Fx = Color3.fromRGB(231, 222, 198),
        Pip = Color3.fromRGB(255, 240, 214),
        Fill = gradient(Color3.fromRGB(31, 27, 20), Color3.fromRGB(14, 13, 10))
    },
    Rare = {
        Frame = "rbxassetid://83484403566214",
        Accent = "rbxassetid://81535363938831",
        Tag = "RARE",
        Keyword = "#f6dc96",
        Order = 2,
        Sheen = 4.2,
        FrameTint = Color3.fromRGB(232, 196, 112),
        AccentTint = Color3.fromRGB(255, 236, 170),
        Name = Color3.fromRGB(246, 220, 150),
        TagColour = Color3.fromRGB(246, 220, 150),
        Glow = Color3.fromRGB(232, 196, 112),
        Fx = Color3.fromRGB(255, 214, 120),
        Pip = Color3.fromRGB(255, 236, 170),
        Fill = gradient(Color3.fromRGB(31, 27, 20), Color3.fromRGB(14, 13, 10))
    },
    Relic = {
        Frame = "rbxassetid://137258952855046",
        Accent = "rbxassetid://99883297806113",
        Tag = "RELIC",
        Keyword = "#b0f6de",
        Order = 3,
        Sheen = 3.8,
        FrameTint = Color3.fromRGB(96, 190, 160),
        AccentTint = Color3.fromRGB(176, 246, 222),
        Name = Color3.fromRGB(176, 246, 222),
        TagColour = Color3.fromRGB(150, 236, 206),
        Glow = Color3.fromRGB(96, 190, 160),
        Fx = Color3.fromRGB(150, 236, 206),
        Pip = Color3.fromRGB(176, 246, 222),
        Fill = gradient(Color3.fromRGB(20, 31, 27), Color3.fromRGB(10, 15, 13))
    },
    Legendary = {
        Frame = "rbxassetid://91545434917503",
        Accent = "rbxassetid://72720833442267",
        Tag = "LEGENDARY",
        Keyword = "#d6c4ff",
        Order = 4,
        Sheen = 3.2,
        FrameTint = Color3.fromRGB(176, 150, 232),
        AccentTint = Color3.fromRGB(222, 206, 255),
        Name = Color3.fromRGB(214, 196, 255),
        TagColour = Color3.fromRGB(214, 196, 255),
        Glow = Color3.fromRGB(176, 150, 232),
        Fx = Color3.fromRGB(190, 150, 255),
        Pip = Color3.fromRGB(222, 206, 255),
        Fill = gradient(Color3.fromRGB(34, 28, 44), Color3.fromRGB(15, 13, 19))
    },
    Bargain = {
        Frame = "rbxassetid://139824118193407",
        Accent = "rbxassetid://76295297706738",
        Tag = "BARGAIN",
        Keyword = "#ff968a",
        Order = 5,
        Sheen = 5,
        FrameTint = Color3.fromRGB(132, 124, 120),
        AccentTint = Color3.fromRGB(236, 60, 52),
        Name = Color3.fromRGB(255, 150, 138),
        TagColour = Color3.fromRGB(255, 106, 92),
        Glow = Color3.fromRGB(236, 60, 52),
        Fx = Color3.fromRGB(236, 60, 52),
        Pip = Color3.fromRGB(255, 150, 138),
        Fill = gradient(Color3.fromRGB(36, 21, 26), Color3.fromRGB(15, 10, 11))
    }
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 140, 60);
local Pip = u4.Bargain.Pip;

local function shownRank(p5, p6, p7) -- Line: 79
    -- upvalues: BoonData (copy)
    local table_clone_ret = table.clone(p5 or {});
    table_clone_ret[p6] = p7;

    return BoonData.Rank(table_clone_ret, p6);
end;

local u8 = {
    Opening = "FIRST BOON",
    Elite = "ELITE SLAIN",
    Guardian = "GUARDIAN SLAIN",
    Trophy = "GREAT FOE SLAIN",
    Crown = "THE HEAVY CROWN",
    Descent = "THE DESCENT",
    Debt = "DEEP DEBT",
    Camp = "BY THE FIRE"
};
local u9 = { "Game", "SkillPreview", "StatusPreview", "ItemActions" };
local u10 = {
    [3] = { { 775, 262, -6 }, { 1165, 236, 0 }, { 1555, 262, 6 } },
    [4] = { { 672, 262, -6 }, { 1015, 242, -2 }, { 1360, 242, 2 }, { 1705, 262, 6 } },
    [2] = { { 970, 250, -3 }, { 1360, 250, 3 } },
    [1] = { { 1165, 240, 0 } }
};
local Vector2_new_ret = Vector2.new(165, 162);
local Vector2_new_ret2 = Vector2.new(165, 260);
local u11 = {
    Common = 0.7,
    Rare = 0.82,
    Relic = 0.95,
    Legendary = 1.12,
    Bargain = 1.25
};
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 110, 40);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 226, 150);
local Color3_fromRGB_ret4 = Color3.fromRGB(78, 72, 68);
local Color3_fromRGB_ret5 = Color3.fromRGB(34, 28, 26);
local Color3_fromRGB_ret6 = Color3.fromRGB(86, 76, 70);
local Color3_fromRGB_ret7 = Color3.fromRGB(64, 38, 22);

local function tween(p12, p13, p14, p15, p16, p17) -- Line: 123
    -- upvalues: TweenService (copy)
    local v18 = TweenService:Create(p12, TweenInfo.new(p13, p15 or Enum.EasingStyle.Quad, p16 or Enum.EasingDirection.Out, 0, false, p17 or 0), p14);
    v18:Play();

    return v18;
end;

local function hex(p19) -- Line: 129
    return string.format("#%02x%02x%02x", math.round(p19.R * 255), math.round(p19.G * 255), (math.round(p19.B * 255)));
end;

local function highlight(p20, p21) -- Line: 133
    return string.gsub(p20, "([%+%-]?%d+%.?%d*%%?)", "<font color=\"" .. p21 .. "\">%1</font>");
end;

local function rarityOf(p22) -- Line: 137
    -- upvalues: u4 (copy)
    if not p22 then
        return u4.Common;
    end;

    if p22.Bargain then
        return u4.Bargain;
    end;

    return u4[p22.Rarity] or u4.Common;
end;

local function setFace(p23, p24) -- Line: 143
    local Art = p23.Art;
    Art.CardFrame.Visible = p24;
    Art.CardAccent.Visible = p24;
    Art.BackFrame.Visible = not p24;
    Art.BackAccent.Visible = not p24;
    p23.Face.Visible = p24;
end;

local function curve(p25, p26, p27, p28) -- Line: 152
    local Vector2_new_ret3 = Vector2.new((p25.X + p26.X) / 2, math.min(p25.Y, p26.Y) - p27);
    local v29 = 1 - p28;

    return p25 * v29 * v29 + Vector2_new_ret3 * 2 * v29 * p28 + p26 * p28 * p28;
end;

local function hideRow(p30) -- Line: 158
    p30:SetAttribute("Pending", true);

    for _, child in p30:GetChildren() do
        if child:IsA("GuiObject") then
            child:SetAttribute("WasVisible", child.Visible);
            child.Visible = false;
        end;
    end;
end;

local function showRow(p31) -- Line: 168
    p31:SetAttribute("Pending", nil);

    for _, child in p31:GetChildren() do
        if child:IsA("GuiObject") and child:GetAttribute("WasVisible") ~= nil then
            child.Visible = child:GetAttribute("WasVisible");
            child:SetAttribute("WasVisible", nil);
        end;
    end;
end;

local u32 = {};
u32.__index = u32;

function u32.new(p33) -- Line: 181
    -- upvalues: u32 (copy), ButtonFX (copy), ReplicatedStorage (copy), LocalPlayer (copy)
    local u34 = setmetatable({}, u32);
    u34.Ui = p33;
    u34.Root = p33.MainUI.UI:WaitForChild("Boons");
    u34.Stage = u34.Root.Stage;
    u34.Satchel = u34.Stage.Satchel;
    u34.Badge = p33.MainUI.UI:WaitForChild("BoonBadge");
    u34.Cards = {};
    u34.Cards[1] = u34.Stage.Cards["Card" .. 1];
    u34.Cards[2] = u34.Stage.Cards["Card" .. 2];
    u34.Cards[3] = u34.Stage.Cards["Card" .. 3];
    u34.Cards[4] = u34.Stage.Cards["Card" .. 4];
    u34.Fx = ButtonFX.new(u34.Root.Sounds);
    u34.Token = 0;
    u34.Held = {};
    u34.Draft = nil;
    u34.Shown = nil;
    u34.IsOpen = false;
    u34.CanPick = false;
    u34.Picking = false;
    u34.Hovered = nil;
    u34.Seats = {};
    u34.Holding = nil;
    u34.State = nil;
    u34.Loops = {};
    u34.Burns = 0;
    u34.BurnedCount = 0;
    u34.SeenBurns = 0;
    u34.BurnMode = false;
    u34.TitleColour = u34.Stage.Header.Title.TextColor3;
    u34.PulseBase = u34.Root.Pulse.ImageColor3;

    for i, v in u34.Cards do
        u34:Bind(i, v);
    end;

    u34:BindSatchel();
    u34:BindBadge();
    u34.Preloaded = {};
    u34:PreloadArt();
    p33.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 218
        -- upvalues: u34 (copy)
        u34:Scale();
    end);
    u34:Scale();
    task.spawn(function() -- Line: 222
        -- upvalues: ReplicatedStorage (ref), u34 (copy)
        ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("PlayerRequest").OnClientEvent:Connect(function(p35, ...) -- Line: 224
            -- upvalues: u34 (ref)
            if p35 == "BoonDraft" then
                u34:OnDraft(...);

                return;
            end;

            if p35 == "BoonHold" then
                u34:OnHold(...);

                return;
            end;

            if p35 == "BoonHoldEnd" then
                u34:OnHoldEnd();

                return;
            end;

            if p35 == "BoonChosen" then
                u34:OnChosen(...);

                return;
            end;

            if p35 == "AddToStateQueue" then
                u34:OnState(...);
            end;
        end);
    end);
    LocalPlayer.CharacterAdded:Connect(function(p36) -- Line: 238
        -- upvalues: u34 (copy)
        u34:ReadCharacter(p36);
    end);

    if LocalPlayer.Character then
        u34:ReadCharacter(LocalPlayer.Character);
    end;

    return u34;
end;

function u32.Preload(p37, u38) -- Line: 247
    -- upvalues: ContentProvider (copy)
    if #u38 == 0 then
        return;
    end;

    task.spawn(function() -- Line: 249
        -- upvalues: ContentProvider (ref), u38 (copy)
        pcall(ContentProvider.PreloadAsync, ContentProvider, u38);
    end);
end;

function u32.PreloadArt(p39) -- Line: 254
    -- upvalues: u4 (copy), Storage (copy)
    local v40 = { "rbxassetid://133481358746904" };

    for _, v in u4 do
        table.insert(v40, v.Frame);
        table.insert(v40, v.Accent);
    end;

    local v41 = p39.Cards[1];

    for _, v in { v41.Art.BackFrame, v41.Art.BackAccent, v41.Highlight.Glow } do
        table.insert(v40, v);
    end;

    for _, child in Storage.UI.BoonFx:GetChildren() do
        table.insert(v40, child);
    end;

    for _, child in p39.Root.Sounds:GetChildren() do
        if child:IsA("Sound") then
            table.insert(v40, child);
        end;
    end;

    p39:Preload(v40);
end;

function u32.PreloadIcons(u42, p43) -- Line: 275
    -- upvalues: BoonData (copy)
    local u44 = {};

    local function add(p45) -- Line: 277
        -- upvalues: BoonData (ref), u42 (copy), u44 (copy)
        local v46 = BoonData.Get(p45);

        if v46 and (v46.Icon and (v46.Icon ~= "" and not u42.Preloaded[v46.Icon])) then
            u42.Preloaded[v46.Icon] = true;
            table.insert(u44, v46.Icon);
        end;
    end;

    for _, v in p43 and p43.Cards or {} do
        local v47 = BoonData.Get(v.Id);

        if v47 and (v47.Icon and (v47.Icon ~= "" and not u42.Preloaded[v47.Icon])) then
            u42.Preloaded[v47.Icon] = true;
            table.insert(u44, v47.Icon);
        end;
    end;

    for i in u42.Held do
        local v48 = BoonData.Get(i);

        if v48 and (v48.Icon and (v48.Icon ~= "" and not u42.Preloaded[v48.Icon])) then
            u42.Preloaded[v48.Icon] = true;
            table.insert(u44, v48.Icon);
        end;
    end;

    u42:Preload(u44);
end;

function u32.Request(p49, u50, u51) -- Line: 293
    local PlayerClient = p49.Ui.PlayerClient;

    if PlayerClient then
        PlayerClient = PlayerClient.RequestPlayer;
    end;

    if not PlayerClient then
        return false;
    end;

    local v52, v53, v54 = pcall(function() -- Line: 297
        -- upvalues: PlayerClient (copy), u50 (copy), u51 (copy)
        return PlayerClient:InvokeServer(u50, u51);
    end);

    return v52 and v53, v54;
end;

function u32.ReadCharacter(u55, u56) -- Line: 303
    -- upvalues: HttpService (copy)
    local function read() -- Line: 304
        -- upvalues: u56 (copy), HttpService (ref), u55 (copy)
        local Attribute = u56:GetAttribute("Boons");
        local Attribute2 = u56:GetAttribute("BoonDraft");
        local success, result = pcall(HttpService.JSONDecode, HttpService, Attribute or "{}");
        local success2, result2 = pcall(HttpService.JSONDecode, HttpService, Attribute2 or "null");
        u55:OnDraft(success2 and result2 and result2 or nil, success and result and result or {});
    end;

    u56:GetAttributeChangedSignal("BoonDraft"):Connect(read);
    read();
end;

function u32.Scale(p57) -- Line: 315
    local AbsoluteSize = p57.Ui.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    p57.Stage.HudScale.Scale = math_min_ret;
    p57.Badge.HudScale.Scale = math.max(math_min_ret * 1.3, 0.8);
end;

function u32.Bind(u58, u59, p60) -- Line: 323
    local Take = p60.Take;
    Take:SetAttribute("Disabled", true);
    u58.Fx:Attach(Take, {
        Scale = 1.04,
        Press = 0.95,
        PressSound = "Click",
        Frames = { Take.Frame },

        OnHover = function(p61) -- Line: 326, Name: OnHover
            -- upvalues: u58 (copy), u59 (copy)
            u58:SetHover(u59, p61);
        end
    });
    p60.Button.MouseEnter:Connect(function() -- Line: 329
        -- upvalues: u58 (copy), u59 (copy)
        if not u58:Choosable() then
            return;
        end;

        u58.Fx:Play("Hover");
        u58:SetHover(u59, true);
    end);
    p60.Button.MouseLeave:Connect(function() -- Line: 334
        -- upvalues: u58 (copy), u59 (copy)
        u58:SetHover(u59, false);
    end);
    p60.Button.Activated:Connect(function() -- Line: 337
        -- upvalues: u58 (copy), u59 (copy)
        if not u58:Choosable() then
            return;
        end;

        u58:Choose(u59);
    end);
    Take.Activated:Connect(function() -- Line: 341
        -- upvalues: u58 (copy), u59 (copy)
        u58:Choose(u59);
    end);
end;

function u32.BindSatchel(u62) -- Line: 346
    local Reroll = u62.Satchel.Footer.Reroll;
    u62.Fx:Attach(Reroll, {
        Scale = 1.04,
        Press = 0.95,
        PressSound = "Click",
        Frames = { Reroll.Frame }
    });
    Reroll.Activated:Connect(function() -- Line: 349
        -- upvalues: u62 (copy)
        u62:Reroll();
    end);
    local Pyre = u62.Satchel:FindFirstChild("Pyre");

    if Pyre then
        local Button = Pyre.Button;
        u62.Fx:Attach(Button, {
            Scale = 1.04,
            Press = 0.95,
            PressSound = "Click",
            Frames = { Button.Frame }
        });
        Button.Activated:Connect(function() -- Line: 356
            -- upvalues: u62 (copy)
            u62:TogglePyre();
        end);
    end;

    local Back = u62.Stage:FindFirstChild("Back");

    if Back then
        u62.Fx:Attach(Back, {
            Scale = 1.04,
            Press = 0.95,
            PressSound = "Click",
            Frames = { Back:FindFirstChild("Frame") }
        });
        Back.Activated:Connect(function() -- Line: 363
            -- upvalues: u62 (copy)
            if u62.IsOpen and not u62.Picking then
                u62:Close(u62.Token);
            end;
        end);
    end;

    local List = u62.Satchel.List;
    local Bar = u62.Satchel.Bar;

    local function refresh() -- Line: 371
        -- upvalues: List (copy), Bar (copy)
        local Y = List.AbsoluteWindowSize.Y;
        local Y2 = List.AbsoluteCanvasSize.Y;
        Bar.Visible = Y + 1 < Y2;

        if not Bar.Visible then
            return;
        end;

        local v63 = Y / Y2;
        Bar.Thumb.Size = UDim2.new(0, 10, v63, 0);
        Bar.Thumb.Position = UDim2.new(0, 1, (1 - v63) * (List.CanvasPosition.Y / math.max(Y2 - Y, 1)), 0);
    end;

    List:GetPropertyChangedSignal("CanvasPosition"):Connect(refresh);
    List:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(refresh);
    u62.RefreshBar = refresh;
end;

function u32.BindBadge(u64) -- Line: 386
    local Badge = u64.Badge;
    u64.Fx:Attach(Badge, {
        Scale = 1.06,
        Press = 0.94,
        PressSound = "Click",
        Frames = { Badge.Mini.Back }
    });
    Badge.Activated:Connect(function() -- Line: 389
        -- upvalues: u64 (copy)
        if u64:CanOpen() then
            u64:Open();

            return;
        end;

        u64.Fx:Play("Denied");
    end);
end;

function u32.CanOpen(p65) -- Line: 398
    local v66;

    if p65.Draft == nil or p65.State == "Game" then
        v66 = false;
    else
        v66 = not p65.IsOpen;
    end;

    return v66;
end;

function u32.FirstPerson(p67) -- Line: 403
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson and true or require(game.ReplicatedStorage.Classes.FreeLook).ByChoice();
end;

function u32.SetMouseFree(p68, p69) -- Line: 407
    local MouseFree = p68.Root:FindFirstChild("MouseFree");

    if not MouseFree then
        if not p69 then
            return;
        end;

        MouseFree = Instance.new("TextButton");
        MouseFree.Name = "MouseFree";
        MouseFree.Text = "";
        MouseFree.BackgroundTransparency = 1;
        MouseFree.Size = UDim2.fromOffset(0, 0);
        MouseFree.Selectable = false;
        MouseFree.Parent = p68.Root;
    end;

    MouseFree.Modal = p69 == true;
    MouseFree.Visible = p69 == true;
    local RunService2 = game:GetService("RunService");

    if p69 then
        RunService2:BindToRenderStep("BoonsMouseFree", Enum.RenderPriority.Camera.Value + 1, function() -- Line: 423
            game:GetService("UserInputService").MouseBehavior = Enum.MouseBehavior.Default;
        end);

        return;
    end;

    pcall(RunService2.UnbindFromRenderStep, RunService2, "BoonsMouseFree");
end;

function u32.UpdateBadge(p70) -- Line: 431
    -- upvalues: TweenService (copy)
    local v71 = p70.Draft and (p70.Draft.Waiting or 1) or 0;
    local v72;

    if v71 > 0 then
        v72 = not p70.IsOpen and p70.State ~= "Game";
    else
        v72 = false;
    end;

    local Badge = p70.Badge;

    if v72 and not Badge.Visible then
        Badge.Visible = true;
        local v73 = Badge.Mini:FindFirstChild("Pop") or Instance.new("UIScale");
        v73.Name = "Pop";
        v73.Parent = Badge.Mini;
        v73.Scale = 1.3;
        TweenService:Create(v73, TweenInfo.new(0.4, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 1
        }):Play();
    elseif not v72 then
        Badge.Visible = false;
    end;

    Badge.Count.Value.Text = tostring(v71);
    Badge.Caption.Text = v71 > 1 and "BOONS" or "BOON";
end;

function u32.Signature(p74, p75) -- Line: 449
    if not p75 then
        return nil;
    end;

    local v76 = { (tostring(p75.Id)) };

    for _, v in p75.Cards or {} do
        table.insert(v76, v.Id);
    end;

    return table.concat(v76, ":");
end;

function u32.OnDraft(u77, p78, p79) -- Line: 458
    -- upvalues: HttpService (copy)
    if type(p79) == "table" then
        local v80 = HttpService:JSONEncode(p79);
        u77.Held = p79;

        if v80 ~= u77.HeldKey then
            u77.HeldKey = v80;

            if u77.Ui.RefreshRunTab then
                task.defer(function() -- Line: 465
                    -- upvalues: u77 (copy)
                    pcall(u77.Ui.RefreshRunTab, u77.Ui);
                end);
            end;
        end;
    end;

    if type(p78) ~= "table" or (type(p78.Cards) ~= "table" or #p78.Cards == 0) then
        p78 = nil;
    end;

    u77:PreloadIcons(p78);
    local v81 = u77:Signature(p78);
    local v82 = v81 ~= u77.LastSignature;
    u77.LastSignature = v81;
    u77.Draft = p78;

    if p78 then
        u77.Burns = p78.Burns or 0;
        u77.BurnedCount = p78.Burned or 0;

        if u77.IsOpen then
            u77:StylePyre();
        end;
    end;

    u77:UpdateBadge();

    if not v82 then
        return;
    end;

    if not u77.IsOpen then
        if p78 and (u77.Holding or (u77.State == "Camp" or u77:FirstPerson())) and u77.State ~= "Game" then
            u77:Open();
        end;

        return;
    end;

    if u77.Picking then
        u77.PendingDraft = true;

        return;
    end;

    if p78 then
        u77:Deal(p78, true);

        return;
    end;

    u77:Close(u77.Token);
end;

function u32.OnState(u83, p84) -- Line: 503
    u83.State = p84;

    if p84 == "Game" and u83.IsOpen then
        u83:Close(u83.Token);
    end;

    u83:UpdateBadge();

    if p84 == "Camp" and u83.Draft then
        task.delay(1.6, function() -- Line: 510
            -- upvalues: u83 (copy)
            if u83.State == "Camp" and u83:CanOpen() then
                u83:Open();
            end;
        end);

        return;
    end;

    if p84 == "Gather" and u83.Draft then
        task.delay(1.6, function() -- Line: 516
            -- upvalues: u83 (copy)
            if u83.State == "Gather" and (u83:FirstPerson() and u83:CanOpen()) then
                u83:Open();
            end;
        end);
    end;
end;

function u32.OnHold(p85, p86, p87) -- Line: 524
    p85.Holding = {
        Limit = p86 or 20,
        Names = p87 or {},
        Chosen = {},
        Start = os.clock()
    };

    if p85.Draft and p85.State ~= "Game" then
        if p85.IsOpen then
            p85:ShowParty();

            return;
        end;

        p85:Open();
    end;
end;

function u32.OnHoldEnd(p88) -- Line: 535
    p88.Holding = nil;

    if not p88.IsOpen then
        return;
    end;

    p88.Stage.Timer.Visible = false;

    if p88.Picking then
        p88.CloseAfterPick = true;

        return;
    end;

    p88:Close(p88.Token);
end;

function u32.OnChosen(p89, p90, p91, p92, p93) -- Line: 546
    -- upvalues: LocalPlayer (copy)
    if not p89.Holding then
        return;
    end;

    if p93 then
        p89.Holding.Chosen[p90] = p91;
    end;

    if not p89.IsOpen then
        return;
    end;

    local v94 = p89.Seats[p90];

    if v94 and p93 then
        if p90 ~= LocalPlayer.Name then
            p89.Fx:Play("Tick");
        end;

        p89:StyleSeat(v94, "Chosen", p91);
    end;

    p89:RefreshCount();
end;

function u32.Choosable(p95) -- Line: 562
    return p95.IsOpen and (p95.CanPick and not p95.Picking and (not p95.Rerolling and p95.Revealed)) and p95.Shown ~= nil;
end;

function u32.Relates(p96, p97) -- Line: 566
    -- upvalues: BoonData (copy)
    local v98 = {};

    if not p97 then
        return v98;
    end;

    if (p96.Held[p97.Id] or 0) > 0 then
        return v98;
    end;

    for i in p97.Paired or {} do
        if (p96.Held[i] or 0) > 0 then
            v98[i] = true;
        end;
    end;

    local v99 = {};

    for _, v in p97.Tags or {} do
        v99[v] = true;
    end;

    for i, v in p96.Held do
        local v100 = BoonData.Get(i);

        if v100 and v > 0 then
            local v101 = i;

            for _, v2 in v100.Tags or {} do
                if v99[v2] then
                    v98[v101] = true;
                    break;
                end;
            end;

            for i2 in v100.Paired or {} do
                if i2 == p97.Id then
                    v98[v101] = true;
                end;
            end;
        end;
    end;

    return v98;
end;

function u32.SetHover(p102, p103, p104) -- Line: 598
    if p102.Chosen ~= nil then
        return;
    end;

    if p104 then
        p102.Hovered = p103;
    elseif p102.Hovered == p103 then
        p102.Hovered = nil;
    end;

    p102:Style();
    p102:StyleRows();
end;

function u32.Style(p105) -- Line: 609
    -- upvalues: TweenService (copy), Color3_fromRGB_ret (copy), u1 (copy), Color3_fromRGB_ret2 (copy)
    local Shown = p105.Shown;

    if not Shown or p105.Chosen ~= nil then
        return;
    end;

    for i, v in p105.Cards do
        local v106 = Shown.Cards[i];

        if v106 and v.Visible then
            local v107 = p105.Chosen == i;
            local v108;

            if p105.Chosen == nil then
                v108 = false;
            else
                v108 = not v107;
            end;

            local v109;

            if p105.Hovered == i then
                v109 = p105:Choosable();
            else
                v109 = false;
            end;

            local v110 = {
                Position = v:GetAttribute("Home") + UDim2.fromOffset(0, v107 and -24 or (v109 and -14 or 0))
            };
            TweenService:Create(v, TweenInfo.new(0.24, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v110):Play();
            TweenService:Create(v.Pop, TweenInfo.new(0.24, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
                Scale = v107 and 1.04 or 1
            }):Play();
            v.Highlight.Visible = v107 or v109;
            v.Highlight.Glow.ImageTransparency = v107 and 0.05 or 0.4;
            v.Highlight.Glow.ImageColor3 = p105.BurnMode and Color3_fromRGB_ret or v106.Rarity.Glow;
            v.ZIndex = (v107 or v109) and 4 or 2;
            local Take = v.Take;
            Take:SetAttribute("Disabled", not p105:Choosable());
            local CanPick = p105.CanPick;

            if CanPick then
                if p105.Chosen == nil then
                    CanPick = p105.Revealed;
                else
                    CanPick = false;
                end;
            end;

            Take.Visible = CanPick;
            Take.Row.Title.Text = p105.BurnMode and "BURN" or (p105.KeepMode and "KEEP" or "TAKE");
            local Rarity = v106.Rarity;
            Take.Frame.ImageColor3 = v109 and u1.White or u1.Frame;
            Take.Accent.ImageColor3 = p105.BurnMode and (v109 and Color3_fromRGB_ret or Color3_fromRGB_ret2:Lerp(u1.Muted, 0.55)) or (v109 and Rarity.Glow or u1.Muted);
            Take.Row.Title.TextColor3 = v108 and u1.Muted or u1.Text;
        end;
    end;
end;

function u32.StyleRows(p111) -- Line: 638
    -- upvalues: TweenService (copy)
    local v112 = {};
    local v113 = p111.Hovered and p111.Shown and p111.Shown.Cards[p111.Hovered];

    if v113 then
        v112 = v113.Relates;
    end;

    for i, v in p111.Rows or {} do
        if not v:GetAttribute("Pending") then
            local v114 = v112[i] == true;
            local v115 = p111.NewId == i;
            TweenService:Create(v.Wash, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                BackgroundTransparency = v114 and 0.86 or (v115 and 0.9 or 1)
            }):Play();
            v.Tag.Visible = v114 or v115;
            v.Tag.Label.Text = v114 and "PAIRS" or "NEW";
        end;
    end;
end;

function u32.SortedHeld(p116) -- Line: 654
    -- upvalues: BoonData (copy), u4 (copy)
    local v117 = {};

    for i, v in p116.Held do
        if v > 0 and BoonData.Get(i) then
            table.insert(v117, i);
        end;
    end;

    table.sort(v117, function(p118, p119) -- Line: 661
        -- upvalues: BoonData (ref), u4 (ref)
        local v120 = BoonData.Get(p118);
        local v121 = BoonData.Get(p119);
        local v122;

        if v120 then
            if v120.Bargain then
                v122 = u4.Bargain;
            else
                v122 = u4[v120.Rarity] or u4.Common;
            end;
        else
            v122 = u4.Common;
        end;

        local Order = v122.Order;
        local v123;

        if v121 then
            if v121.Bargain then
                v123 = u4.Bargain;
            else
                v123 = u4[v121.Rarity] or u4.Common;
            end;
        else
            v123 = u4.Common;
        end;

        local Order2 = v123.Order;

        if Order == Order2 then
            return v120.Order < v121.Order;
        end;

        return Order2 < Order;
    end);

    return v117;
end;

function u32.FillRunTab(p124, p125, p126) -- Line: 670
    -- upvalues: BoonData (copy), u4 (copy), Storage (copy), KeywordTips (copy), u1 (copy), Pip (copy)
    local v127 = p124:SortedHeld();

    for i, v in v127 do
        local v128 = BoonData.Get(v);
        local v129 = p124.Held[v];
        local v130 = BoonData.Rank(p124.Held, v);
        local v131;

        if v128 then
            if v128.Bargain then
                v131 = u4.Bargain;
            else
                v131 = u4[v128.Rarity] or u4.Common;
            end;
        else
            v131 = u4.Common;
        end;

        local v132 = Storage.UI.BoonCardTemplate:Clone();
        v132.Name = "BoonCard";
        v132.LayoutOrder = p126 + i;
        local Content = v132.Content;
        Content.Top.BoonName.Text = v128.Name;
        Content.Top.BoonName.TextColor3 = v131.Name;
        local v133, v134 = BoonData.Describe(v, v130);
        local v135 = BoonData.PactOf(v);

        if v134 then
            v133 = v133 .. ". " .. v134 or v133;
        end;

        Content.Stats.Text = KeywordTips.Mark(v133 .. (v135 and (". " .. v135.Rule or "") or ""));
        KeywordTips.Bind(Content.Stats, {
            Anchor = v132
        });
        v132.Fill.ImageColor3 = v131.Fill.Keypoints[1].Value:Lerp(v131.Fill.Keypoints[2].Value, 0.55):Lerp(Color3.new(1, 1, 1), 0.06);
        v132.Sheen.BackgroundColor3 = v131.Glow;
        v132.Border.ImageColor3 = v131.FrameTint;
        v132.Emblem.Glow.ImageColor3 = v131.Glow;
        v132.Emblem.Socket.ImageColor3 = v131.FrameTint;
        v132.Emblem.Icon.Image = v128.Icon or "";
        v132.Emblem.Icon.ImageColor3 = u1.White;
        local Tag = Content.Top.Tag;
        Tag.Text.Text = v135 and v135.Label or v131.Tag;
        Tag.Text.TextColor3 = v131.Name;
        Tag.Well.ImageColor3 = v131.FrameTint;
        Content.Pips.Visible = v128.Ranks > 1;

        if v128.Ranks > 1 then
            for i2 = 1, math.max(v128.Ranks, v130) do
                local v136 = Content.Pips.PipTemplate:Clone();
                v136.Name = "Pip";
                v136.LayoutOrder = i2;
                v136.ImageColor3 = i2 <= v129 and v131.Pip or (i2 <= v130 and Pip or Color3.fromRGB(70, 74, 66));
                v136.Visible = true;
                v136.Parent = Content.Pips;
                local _ = i2;
            end;
        end;

        v132.Parent = p125;
    end;

    return #v127;
end;

function u32.BuildRows(p137, p138, p139) -- Line: 714
    -- upvalues: BoonData (copy), u4 (copy), Storage (copy), Pip (copy), hideRow (copy)
    local List = p137.Satchel.List;

    for _, child in List:GetChildren() do
        if child:IsA("Frame") then
            child:Destroy();
        end;
    end;

    p137.Rows = {};
    p137.NewId = p138;
    local v140 = p137:SortedHeld();

    for i, v in v140 do
        local v141 = BoonData.Get(v);
        local v142 = p137.Held[v];
        local v143 = BoonData.Rank(p137.Held, v);
        local v144;

        if v141 then
            if v141.Bargain then
                v144 = u4.Bargain;
            else
                v144 = u4[v141.Rarity] or u4.Common;
            end;
        else
            v144 = u4.Common;
        end;

        local v145 = Storage.UI.BoonRowTemplate:Clone();
        v145.Name = v;
        v145.LayoutOrder = i;
        v145.NameLabel.Text = v141.Name;
        v145.NameLabel.TextColor3 = v144.Name;
        local v146, v147 = BoonData.Describe(v, v143);

        if v147 then
            v146 = v146 .. ". " .. v147 or v146;
        end;

        v145.Line.Text = v146;
        v145.Socket.Icon.Image = v141.Icon or "";
        v145.Socket.ImageColor3 = v144.FrameTint;
        v145.Pips.Visible = v141.Ranks > 1;
        local math_min_ret = math.min(v143, 4);
        local math_max_ret = math.max(3, math_min_ret);
        local v148 = (v145.Pips.AbsoluteSize.X > 0 and (v145.Pips.AbsoluteSize.X or 84) or 84) - ((math_max_ret - 1) * 18 + 20);
        local v149 = v;

        for i2 = 1, 4 do
            local v150 = v145.Pips:FindFirstChild("Pip" .. i2);
            local v151;

            if v150 then
                v150.Visible = i2 <= v143;
                v150.ImageColor3 = i2 <= v142 and v144.Pip or Pip;
                v150.Position = UDim2.fromOffset(math.floor(v148 / 2) + (i2 - 1) * 18, 0);
                v151 = i2;
            else
                v151 = i2;
            end;
        end;

        v145.Parent = List;
        p137.Rows[v149] = v145;

        if p139 and v149 == p138 then
            hideRow(v145);
        end;
    end;

    p137.Satchel.Empty.Visible = #v140 == 0;
    p137.Satchel.Footer.Count.Text = tostring(#v140);
    p137:StyleRows();
    task.defer(p137.RefreshBar);
end;

function u32.StyleReroll(p152) -- Line: 761
    -- upvalues: u1 (copy)
    local Reroll = p152.Satchel.Footer.Reroll;
    local v153 = p152.Shown and (p152.Shown.Rerolls or 0) or 0;
    local v154;

    if v153 > 0 then
        v154 = p152.CanPick and not p152.Picking and (not p152.Rerolling and p152.Revealed) and p152.Chosen == nil;
    else
        v154 = false;
    end;

    Reroll:SetAttribute("Disabled", not v154);
    Reroll.Row.Title.Text = p152.KeepMode and "REROLL ALL" or (v153 > 0 and ("REROLL · " .. v153 or "SPENT") or "SPENT");
    Reroll.Row.Title.TextColor3 = v153 > 0 and u1.Text or u1.Muted;
    Reroll.Row.Lock.Visible = v153 > 0;
    Reroll.Frame.ImageColor3 = v153 > 0 and u1.Frame or u1.Muted;
    p152:StylePyre();
end;

function u32.StyleWho(p155) -- Line: 773
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local v156 = Character and (Character:GetAttribute("Level") or 1) or 1;
    local v157 = Character and Character:GetAttribute("Class") or "";
    p155.Satchel.Who.Text = string.upper(LocalPlayer.DisplayName) .. (v157 == "" and "" or (" · " .. string.upper(v157) or "")) .. " · LV " .. v156;
end;

function u32.Header(p158, p159) -- Line: 780
    -- upvalues: LocalPlayer (copy), u8 (copy)
    local Header = p158.Stage.Header;
    local Character = LocalPlayer.Character;
    local v160 = Character and Character:GetAttribute("Level") or 1;
    local v161 = u8[p159.Kind] or "LEVEL " .. v160;

    if (p159.Waiting or 1) > 1 then
        v161 = v161 .. " · " .. p159.Waiting - 1 .. " MORE";
    end;

    Header.Eyebrow.Label.Text = v161;
    Header.Title.Text = "Choose a Boon";
    Header.Title.TextColor3 = p158.TitleColour or Header.Title.TextColor3;
end;

function u32.ClearFx(p162, p163) -- Line: 793
    p163:SetAttribute("FxGen", (p163:GetAttribute("FxGen") or 0) + 1);

    for _, v in { "FxBehind", "Binds", "FxFront" } do
        for _, child in p163[v]:GetChildren() do
            child:Destroy();
        end;
    end;

    p163.Flash.BackgroundTransparency = 1;
    p163.Art.Sheen.Visible = false;
    p163.Art.Position = UDim2.fromScale(0.5, 0.5);
    p163.Art.Rotation = 0;
end;

function u32.Sprite(p164, p165, p166, p167, p168, p169, p170) -- Line: 806
    -- upvalues: Storage (copy), u1 (copy)
    local v171 = Storage.UI.BoonFx[p165]:Clone();
    v171.Size = UDim2.fromOffset(p167.X, p167.Y);
    v171.Position = UDim2.fromOffset(p168.X, p168.Y);
    v171.ImageColor3 = p169 or u1.White;
    v171.ZIndex = p170 or p166.ZIndex;
    v171.Parent = p166;

    return v171;
end;

function u32.Burst(u172, u173, u174, p175, u176, u177, u178, u179, u180, u181, u182) -- Line: 816
    -- upvalues: Vector2_new_ret (copy), TweenService (copy)
    task.delay(p175, function() -- Line: 817
        -- upvalues: u172 (copy), u174 (copy), u182 (copy), Vector2_new_ret (ref), u176 (copy), u179 (copy), u180 (copy), u177 (copy), u173 (copy), u178 (copy), u181 (copy), TweenService (ref)
        if u172.Token ~= u174 then
            return;
        end;

        local v183 = u182 or Vector2_new_ret;

        for i = 1, u176 do
            local v184 = math.random() * 3.141592653589793 * 2;
            local v185 = u179 + math.random() * (u180 - u179);
            local u186 = u172:Sprite(u177, u173.FxFront, Vector2.new(u178, u178), v183, u181);
            local v187 = 0.6 + math.random() * 0.35;
            u186.Rotation = math.random(0, 360);
            local v188 = {
                ImageTransparency = 1,
                Position = UDim2.fromOffset(v183.X + math.cos(v184) * v185, v183.Y + math.sin(v184) * v185),
                Size = UDim2.fromOffset(u178 * 0.35, u178 * 0.35),
                Rotation = u186.Rotation + math.random(-90, 90)
            };
            TweenService:Create(u186, TweenInfo.new(v187, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v188):Play();
            task.delay(v187, function() -- Line: 832
                -- upvalues: u186 (copy)
                u186:Destroy();
            end);
            local _ = i;
        end;
    end);
end;

function u32.Ring(u189, u190, u191, p192, u193, u194, u195) -- Line: 839
    -- upvalues: Vector2_new_ret (copy), TweenService (copy)
    task.delay(p192, function() -- Line: 840
        -- upvalues: u189 (copy), u191 (copy), u190 (copy), u195 (copy), Vector2_new_ret (ref), u193 (copy), u194 (copy), TweenService (ref)
        if u189.Token ~= u191 then
            return;
        end;

        local u196 = u189:Sprite("Ring", u190.FxFront, Vector2.new(38, 38), u195 or Vector2_new_ret, u193);
        local v197 = {
            ImageTransparency = 1,
            Size = UDim2.fromOffset(192 * u194, 192 * u194)
        };
        TweenService:Create(u196, TweenInfo.new(0.7, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v197):Play();
        task.delay(0.7, function() -- Line: 844
            -- upvalues: u196 (copy)
            u196:Destroy();
        end);
    end);
end;

function u32.Flash(u198, u199, u200, p201, u202) -- Line: 850
    -- upvalues: TweenService (copy), u1 (copy)
    task.delay(p201, function() -- Line: 851
        -- upvalues: u198 (copy), u200 (copy), u199 (copy), u202 (copy), TweenService (ref), u1 (ref)
        if u198.Token ~= u200 then
            return;
        end;

        u199.Flash.BackgroundColor3 = u202;
        u199.Flash.BackgroundTransparency = 0.55;
        TweenService:Create(u199.Flash, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            BackgroundTransparency = 1
        }):Play();

        for _, v in { u199.Art.CardFrame, u199.Art.CardAccent } do
            local ImageColor3 = v.ImageColor3;
            v.ImageColor3 = u1.White;
            TweenService:Create(v, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageColor3 = ImageColor3
            }):Play();
        end;
    end);
end;

function u32.Loop(u203, u204, u205, u206, u207, u208) -- Line: 864
    task.spawn(function() -- Line: 865
        -- upvalues: u203 (copy), u204 (copy), u205 (copy), u206 (copy), u208 (copy), u207 (copy)
        while u203.Token == u204 and (u203.IsOpen and (not u205 or u205:GetAttribute("FxGen") == u206)) do
            u208();
            task.wait(u207 * (0.6 + math.random() * 0.8));
        end;
    end);
end;

function u32.Rise(p209, p210, p211, p212, p213, p214, p215, p216) -- Line: 873
    -- upvalues: TweenService (copy)
    local v217 = math.random() < 0.5;
    local v218 = v217 and -40 + math.random() * 64 or 306 + math.random() * 64;
    local v219 = p215 + math.random() * (540 - p215);
    local u220 = p209:Sprite(p211, p210.FxFront, Vector2.new(p212, p212), Vector2.new(v218, v219), p213);
    u220.ImageTransparency = 1;
    local v221 = {
        ImageTransparency = 1 - p214
    };
    TweenService:Create(u220, TweenInfo.new(p216 * 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v221):Play();
    local v222 = {
        Position = UDim2.fromOffset(v218 + (v217 and -1 or 1) * math.random() * 30, v219 - 200 - math.random() * 260)
    };
    TweenService:Create(u220, TweenInfo.new(p216, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v222):Play();
    TweenService:Create(u220, TweenInfo.new(p216 * 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p216 * 0.7 or 0), {
        ImageTransparency = 1
    }):Play();
    task.delay(p216, function() -- Line: 882
        -- upvalues: u220 (copy)
        u220:Destroy();
    end);
end;

function u32.Drift(p223, p224, p225, p226, p227, p228, p229) -- Line: 887
    -- upvalues: TweenService (copy)
    local v230 = 40 + math.random() * 250;
    local v231 = 40 + math.random() * 190;
    local u232 = p223:Sprite(p225, p224.FxFront, Vector2.new(p226, p226), Vector2.new(v230, v231), p227);
    u232.ImageTransparency = 1;
    local v233 = {
        ImageTransparency = 1 - p228
    };
    TweenService:Create(u232, TweenInfo.new(p229 * 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v233):Play();
    local v234 = {
        Position = UDim2.fromOffset(v230 + (math.random() - 0.5) * 30, v231 - 30 - math.random() * 40)
    };
    TweenService:Create(u232, TweenInfo.new(p229, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v234):Play();
    TweenService:Create(u232, TweenInfo.new(p229 * 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p229 * 0.6 or 0), {
        ImageTransparency = 1
    }):Play();
    task.delay(p229, function() -- Line: 895
        -- upvalues: u232 (copy)
        u232:Destroy();
    end);
end;

function u32.Twinkle(u235, p236, u237, p238, p239) -- Line: 900
    -- upvalues: TweenService (copy)
    for i, v in p238 do
        local u240 = u235:Sprite("Spark", p236.FxFront, Vector2.new(36, 36), v, p239);
        u240.ImageTransparency = 1;
        task.spawn(function() -- Line: 904
            -- upvalues: i (copy), u235 (copy), u237 (copy), u240 (copy), TweenService (ref)
            task.wait(0.2 + i * 0.31);

            while u235.Token == u237 and u240.Parent do
                local v241 = {
                    ImageTransparency = 0,
                    Size = UDim2.fromOffset(36, 36)
                };
                TweenService:Create(u240, TweenInfo.new(1.1, Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, 0), v241):Play();
                task.wait(1.1);
                local v242 = {
                    ImageTransparency = 0.85,
                    Size = UDim2.fromOffset(11, 11)
                };
                TweenService:Create(u240, TweenInfo.new(1.1, Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, 0), v242):Play();
                task.wait(1.1);
            end;
        end);
    end;
end;

function u32.Sheen(u243, u244, u245, u246, p247) -- Line: 916
    -- upvalues: TweenService (copy)
    local Sheen = u244.Art.Sheen;
    Sheen.Image = u244.Art.CardFrame.Image;
    local UIGradient = Sheen.UIGradient;
    local Attribute = u244:GetAttribute("FxGen");
    task.delay(p247, function() -- Line: 921
        -- upvalues: u243 (copy), u245 (copy), Sheen (copy), u244 (copy), Attribute (copy), UIGradient (copy), u246 (copy), TweenService (ref)
        while u243.Token == u245 and (Sheen.Parent and u244:GetAttribute("FxGen") == Attribute) do
            Sheen.Visible = true;
            UIGradient.Offset = Vector2.new(-1, 0);
            local v248 = {
                Offset = Vector2.new(1, 0)
            };
            TweenService:Create(UIGradient, TweenInfo.new(u246 * 0.35, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v248):Play();
            task.wait(u246);
        end;
    end);
end;

function u32.Smoke(p249, p250) -- Line: 931
    -- upvalues: TweenService (copy)
    local v251 = -30 + math.random() * 300;
    local v252 = 440 + math.random() * 60;
    local u253 = p249:Sprite("Smoke", p250.FxFront, Vector2.new(62, 50), Vector2.new(v251, v252), math.random() < 0.66 and Color3.fromRGB(70, 46, 46) or Color3.fromRGB(26, 20, 20));
    local v254 = 3.6 + math.random() * 1.8;
    local v255 = 0.35 + math.random() * 0.25;
    u253.ImageTransparency = 1;
    local v256 = {
        ImageTransparency = 1 - v255
    };
    TweenService:Create(u253, TweenInfo.new(v254 * 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v256):Play();
    local v257 = {
        Position = UDim2.fromOffset(v251 + (math.random() - 0.5) * 70, v252 - 120 - math.random() * 140),
        Size = UDim2.fromOffset(158, 130)
    };
    TweenService:Create(u253, TweenInfo.new(v254, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v257):Play();
    TweenService:Create(u253, TweenInfo.new(v254 * 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v254 * 0.5 or 0), {
        ImageTransparency = 1
    }):Play();
    task.delay(v254, function() -- Line: 941
        -- upvalues: u253 (copy)
        u253:Destroy();
    end);
end;

function u32.Effects(u258, u259, p260, p261, u262) -- Line: 946
    -- upvalues: TweenService (copy), Vector2_new_ret (copy), RunService (copy), Vector2_new_ret2 (copy), Color3_fromRGB_ret (copy)
    local Rarity = p260.Rarity;
    local v263 = p261 + 0.16;
    local Attribute = u259:GetAttribute("FxGen");

    if p260.Kind == "Common" then
        u258:Burst(u259, u262, v263, 8, "Spark", 24, 50, 90, Rarity.Fx);

        return;
    end;

    u258:Flash(u259, u262, v263, Rarity.Glow);
    u258:Sheen(u259, u262, Rarity.Sheen, v263 + 0.4);

    if p260.Kind == "Rare" then
        u258:Ring(u259, u262, v263, Rarity.Fx, 1.7);
        u258:Burst(u259, u262, v263, 12, "Spark", 36, 90, 170, Rarity.Fx);
        task.delay(v263, function() -- Line: 959
            -- upvalues: u258 (copy), u262 (copy), u259 (copy), Attribute (copy), Rarity (copy)
            if u258.Token ~= u262 then
                return;
            end;

            u258:Loop(u262, u259, Attribute, 0.45, function() -- Line: 961
                -- upvalues: u258 (ref), u259 (ref), Rarity (ref)
                u258:Rise(u259, math.random() < 0.55 and "Mote" or "Ember", math.random() < 0.55 and 15 or 21, Rarity.Fx, 0.85, 300, 3.2 + math.random() * 1.6);
            end);
            u258:Loop(u262, u259, Attribute, 0.7, function() -- Line: 964
                -- upvalues: u258 (ref), u259 (ref), Rarity (ref)
                u258:Drift(u259, "Mote", 15, Rarity.Fx, 0.8, 2.6);
            end);
            u258:Twinkle(u259, u262, { Vector2.new(165, 86), Vector2.new(121.8595210230016, 112.05103530967673), Vector2.new(208.40072503217016, 112.27699660436873) }, Rarity.Fx);
        end);

        return;
    end;

    if p260.Kind == "Relic" then
        local Vector2_new_ret3 = Vector2.new(165, 24);
        u258:Ring(u259, u262, v263, Rarity.Fx, 1.5, Vector2_new_ret3);
        u258:Ring(u259, u262, v263 + 0.15, Rarity.Pip, 2.2, Vector2_new_ret3);
        u258:Burst(u259, u262, v263, 10, "Spark", 30, 50, 130, Rarity.Fx, Vector2_new_ret3);
        u258:Burst(u259, u262, v263 + 0.05, 8, "Mote", 15, 40, 110, Rarity.Pip, Vector2_new_ret3);
        task.delay(v263, function() -- Line: 975
            -- upvalues: u258 (copy), u262 (copy), u259 (copy), Vector2_new_ret3 (copy), Rarity (copy), TweenService (ref), Vector2_new_ret (ref), RunService (ref), Attribute (copy)
            if u258.Token ~= u262 then
                return;
            end;

            local u264 = u258:Sprite("Halo", u259.FxFront, Vector2.new(30, 30), Vector2_new_ret3, Rarity.Pip);
            u264.ImageTransparency = 1;
            local v265 = {
                ImageTransparency = 0.35,
                Size = UDim2.fromOffset(112, 112)
            };
            TweenService:Create(u264, TweenInfo.new(0.5, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v265):Play();
            local u266 = {};

            for i, v in { 0.9, -0.6 } do
                local v267 = u258:Sprite("Mote", u259.FxFront, Vector2.new(16, 16), Vector2_new_ret, i == 1 and Rarity.Pip or Rarity.Fx);
                v267.ImageTransparency = 1;
                TweenService:Create(v267, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 0.1
                }):Play();
                table.insert(u266, {
                    Sprite = v267,
                    Speed = v,
                    Angle = i * 3.141592653589793
                });
            end;

            local u268 = nil;
            u268 = RunService.Heartbeat:Connect(function(p269) -- Line: 988
                -- upvalues: u258 (ref), u262 (ref), u264 (copy), u268 (ref), u266 (copy), Vector2_new_ret (ref)
                if u258.Token ~= u262 or not u264.Parent then
                    u268:Disconnect();

                    return;
                end;

                local v270 = u264;
                v270.Rotation = v270.Rotation + p269 * 14;

                for _, v in u266 do
                    v.Angle = v.Angle + p269 * v.Speed;
                    v.Sprite.Position = UDim2.fromOffset(Vector2_new_ret.X + math.cos(v.Angle) * 58, Vector2_new_ret.Y + math.sin(v.Angle) * 58);
                end;
            end);
            u258:Loop(u262, u259, Attribute, 0.6, function() -- Line: 999
                -- upvalues: u258 (ref), u259 (ref), Rarity (ref)
                u258:Rise(u259, "Mote", 15, Rarity.Fx, 0.8, 300, 3 + math.random() * 1.6);
            end);
            local v271 = { Vector2.new(165, -8) };

            for _, v in { 234, 306 } do
                local math_rad_ret = math.rad(v);
                local Vector2_new = Vector2.new;
                local v272 = math.cos(math_rad_ret) * 32 + 165;
                local v273 = math.sin(math_rad_ret) * 32 + 24;
                table.insert(v271, Vector2_new(v272, v273));
            end;

            table.insert(v271, Vector2.new(165, 514));
            u258:Twinkle(u259, u262, v271, Rarity.Fx);
        end);

        return;
    end;

    if p260.Kind ~= "Legendary" then
        if p260.Kind == "Bargain" then
            local v274 = p261 - 0.2;
            local u275 = {};

            for _, v in { { 57.6, -1 }, { 237.6, 1 }, { 122.4, 1 }, { 302.4, -1 } } do
                local math_rad_ret = math.rad(v[1]);
                local v276 = u258:Sprite("Chain", u259.Binds, Vector2.new(300, 32), Vector2_new_ret2 + Vector2.new(math.cos(math_rad_ret) * 150, math.sin(math_rad_ret) * 150), Color3.fromRGB(150, 142, 136));
                v276.Rotation = v[1];
                table.insert(u275, {
                    Sprite = v276,
                    Angle = math_rad_ret,
                    Spin = v[2]
                });
            end;

            local u277 = u258:Sprite("Lock", u259.Binds, Vector2.new(60, 72), Vector2_new_ret2, Color3.fromRGB(170, 160, 150));
            task.delay(math.max(v274 - 0.35, 0), function() -- Line: 1085
                -- upvalues: u258 (copy), u262 (copy), u259 (copy), RunService (ref)
                if u258.Token ~= u262 then
                    return;
                end;

                u258.Fx:Play("BoonChainRattle");
                local Art = u259.Art;
                local os_clock_ret = os.clock();
                local u278 = nil;
                u278 = RunService.Heartbeat:Connect(function() -- Line: 1091
                    -- upvalues: os_clock_ret (copy), u258 (ref), u262 (ref), u278 (ref), Art (copy)
                    local v279 = os.clock() - os_clock_ret;

                    if v279 <= 0.35 and u258.Token == u262 then
                        Art.Position = UDim2.new(0.5, math.sin(v279 * 90) * 3, 0.5, 0);
                        Art.Rotation = math.sin(v279 * 80) * 0.6;

                        return;
                    end;

                    u278:Disconnect();
                    Art.Position = UDim2.fromScale(0.5, 0.5);
                    Art.Rotation = 0;
                end);
            end);
            task.delay(v274, function() -- Line: 1103
                -- upvalues: u258 (copy), u262 (copy), u275 (copy), Vector2_new_ret2 (ref), TweenService (ref), u277 (copy)
                if u258.Token ~= u262 then
                    return;
                end;

                u258.Fx:Play("BoonChainSnap");

                for _, v in u275 do
                    local Sprite = v.Sprite;
                    local v280 = {
                        ImageTransparency = 1,
                        Position = UDim2.fromOffset(Vector2_new_ret2.X + math.cos(v.Angle) * 300, Vector2_new_ret2.Y + math.sin(v.Angle) * 300 + 60 + math.random() * 80),
                        Rotation = Sprite.Rotation + v.Spin * 24
                    };
                    TweenService:Create(Sprite, TweenInfo.new(0.6, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v280):Play();
                end;

                local v281 = {
                    Rotation = 32,
                    ImageTransparency = 1,
                    Position = UDim2.fromOffset(Vector2_new_ret2.X, Vector2_new_ret2.Y + 240)
                };
                TweenService:Create(u277, TweenInfo.new(0.6, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v281):Play();
            end);
            u258:Burst(u259, u262, v274, 10, "Shard", 24, 80, 170, Color3.fromRGB(170, 160, 150), Vector2_new_ret2);
            u258:Ring(u259, u262, v263, Rarity.Fx, 2.1);
            u258:Burst(u259, u262, v263, 14, "Spark", 36, 100, 210, Rarity.Fx);
            u258:Burst(u259, u262, v263 + 0.04, 8, "Ember", 21, 70, 160, Color3_fromRGB_ret);
            task.delay(v263, function() -- Line: 1121
                -- upvalues: u258 (copy), u262 (copy), u259 (copy), Attribute (copy), Color3_fromRGB_ret (ref), Rarity (copy), TweenService (ref)
                if u258.Token ~= u262 then
                    return;
                end;

                u258:Loop(u262, u259, Attribute, 0.5, function() -- Line: 1123
                    -- upvalues: u258 (ref), u259 (ref)
                    u258:Smoke(u259);
                end);
                u258:Loop(u262, u259, Attribute, 0.4, function() -- Line: 1126
                    -- upvalues: u258 (ref), u259 (ref), Color3_fromRGB_ret (ref), Rarity (ref)
                    u258:Rise(u259, "Ember", 21, math.random() < 0.5 and Color3_fromRGB_ret or Rarity.Fx, 0.95, 320, 2.2 + math.random() * 1.6);
                end);
                local u282 = u258:Sprite("Spark", u259.FxFront, Vector2.new(36, 36), Vector2.new(165, 424), Rarity.Fx);
                task.spawn(function() -- Line: 1130
                    -- upvalues: u258 (ref), u262 (ref), u282 (copy), TweenService (ref)
                    while u258.Token == u262 and u282.Parent do
                        u282.Size = UDim2.fromOffset(25, 25);
                        local v283 = {
                            ImageTransparency = 0,
                            Size = UDim2.fromOffset(45, 45)
                        };
                        TweenService:Create(u282, TweenInfo.new(0.2, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v283):Play();
                        task.wait(0.2);
                        local v284 = {
                            ImageTransparency = 0.3,
                            Size = UDim2.fromOffset(32, 32)
                        };
                        TweenService:Create(u282, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v284):Play();
                        task.wait(0.2);
                        local v285 = {
                            ImageTransparency = 0.1,
                            Size = UDim2.fromOffset(40, 40)
                        };
                        TweenService:Create(u282, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v285):Play();
                        task.wait(0.2);
                        local v286 = {
                            ImageTransparency = 0.5,
                            Size = UDim2.fromOffset(25, 25)
                        };
                        TweenService:Create(u282, TweenInfo.new(0.8, Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v286):Play();
                        task.wait(0.8);
                    end;
                end);
            end);
        end;

        return;
    end;

    task.delay(math.max(p261 - 0.6, 0), function() -- Line: 1011
        -- upvalues: u258 (copy), u262 (copy), u259 (copy), Vector2_new_ret2 (ref), Rarity (copy), TweenService (ref), RunService (ref)
        if u258.Token ~= u262 then
            return;
        end;

        u258.Fx:Play("BoonLegendaryCharge");

        for i = 1, 16 do
            local v287 = math.random() * 3.141592653589793 * 2;
            local v288 = 200 + math.random() * 120;
            local v289 = i % 2 == 0;
            local v290 = v289 and 15 or 36;
            local u291 = u258:Sprite(v289 and "Mote" or "Spark", u259.FxFront, Vector2.new(v290 * 0.6, v290 * 0.6), Vector2_new_ret2 + Vector2.new(math.cos(v287) * v288, math.sin(v287) * v288), Rarity.Fx);
            u291.ImageTransparency = 1;
            local v292 = math.random() * 0.25;
            TweenService:Create(u291, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v292 or 0), {
                ImageTransparency = 0
            }):Play();
            local v293 = {
                Position = UDim2.fromOffset(Vector2_new_ret2.X, Vector2_new_ret2.Y),
                Size = UDim2.fromOffset(v290 * 1.2, v290 * 1.2)
            };
            TweenService:Create(u291, TweenInfo.new(0.6, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, v292 or 0), v293):Play();
            TweenService:Create(u291, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v292 + 0.5 or 0), {
                ImageTransparency = 1
            }):Play();
            task.delay(v292 + 0.7, function() -- Line: 1025
                -- upvalues: u291 (copy)
                u291:Destroy();
            end);
            local _ = i;
        end;

        local Art = u259.Art;
        local os_clock_ret = os.clock();
        local u294 = nil;
        u294 = RunService.Heartbeat:Connect(function() -- Line: 1032
            -- upvalues: os_clock_ret (copy), u258 (ref), u262 (ref), u294 (ref), Art (copy)
            local v295 = os.clock() - os_clock_ret;

            if v295 > 0.6 or u258.Token ~= u262 then
                u294:Disconnect();
                Art.Position = UDim2.fromScale(0.5, 0.5);
                Art.Rotation = 0;

                return;
            end;

            local v296 = 1 + v295 * 6;
            Art.Position = UDim2.new(0.5, math.sin(v295 * 70) * v296, 0.5, v295 > 0.45 and -6 or 0);
            Art.Rotation = math.sin(v295 * 55) * v296 * 0.25;
        end);
    end);
    u258:Ring(u259, u262, v263, Rarity.Fx, 2.6);
    u258:Ring(u259, u262, v263 + 0.12, Rarity.Fx, 1.8);
    u258:Burst(u259, u262, v263, 20, "Spark", 36, 120, 260, Rarity.Fx);
    u258:Burst(u259, u262, v263 + 0.05, 10, "Ember", 21, 80, 200, Rarity.Fx);
    task.delay(v263, function() -- Line: 1049
        -- upvalues: u258 (copy), u262 (copy), u259 (copy), Vector2_new_ret (ref), Rarity (copy), TweenService (ref), RunService (ref), Attribute (copy)
        if u258.Token ~= u262 then
            return;
        end;

        local u297 = u258:Sprite("Rays", u259.FxBehind, Vector2.new(600, 600), Vector2_new_ret, Rarity.Fx, u259.FxBehind.ZIndex);
        u297.ImageTransparency = 1;
        TweenService:Create(u297, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 0.3
        }):Play();
        local u298 = nil;
        u298 = RunService.Heartbeat:Connect(function(p299) -- Line: 1055
            -- upvalues: u258 (ref), u262 (ref), u297 (copy), u298 (ref)
            if u258.Token ~= u262 or not u297.Parent then
                u298:Disconnect();

                return;
            end;

            local v300 = u297;
            v300.Rotation = v300.Rotation + p299 * 9;
        end);
        u258:Loop(u262, u259, Attribute, 0.3, function() -- Line: 1062
            -- upvalues: u258 (ref), u259 (ref), Rarity (ref)
            u258:Rise(u259, math.random() < 0.55 and "Ember" or "Mote", math.random() < 0.55 and 21 or 15, Rarity.Fx, 1, 180, 2.8 + math.random() * 1.6);
        end);
        u258:Loop(u262, u259, Attribute, 0.6, function() -- Line: 1065
            -- upvalues: u258 (ref), u259 (ref), Rarity (ref)
            u258:Drift(u259, "Mote", 15, Rarity.Fx, 0.9, 2.4);
        end);
        local v301 = {};

        for _, v in { { 204, 12 }, { 228, 18 }, { 250, 22 }, { 270, 32 }, { 290, 22 }, { 312, 18 }, { 336, 12 } } do
            local math_rad_ret = math.rad(v[1]);
            local Vector2_new = Vector2.new;
            local v302 = 165 + math.cos(math_rad_ret) * (66 + v[2]);
            local v303 = 162 + math.sin(math_rad_ret) * (66 + v[2]);
            table.insert(v301, Vector2_new(v302, v303));
        end;

        u258:Twinkle(u259, u262, v301, Rarity.Fx);
    end);
end;

function u32.FillCard(p304, p305, p306) -- Line: 1147
    -- upvalues: BoonData (copy), shownRank (copy), KeywordTips (copy)
    local Boon = p306.Boon;
    local Rarity = p306.Rarity;
    local Art = p305.Art;
    Art.CardFrame.Image = Rarity.Frame;
    Art.CardFrame.ImageColor3 = Rarity.FrameTint;
    Art.CardAccent.Image = Rarity.Accent;
    Art.CardAccent.ImageColor3 = Rarity.AccentTint;
    Art.Fill.UIGradient.Color = Rarity.Fill;
    Art.Sheen.Image = Rarity.Frame;
    p305.Highlight.Glow.ImageColor3 = Rarity.Glow;
    local Face = p305.Face;
    local v307 = BoonData.PactOf(Boon.Id);
    Face.Tag.Text = v307 and v307.Label or Rarity.Tag;
    Face.Tag.TextColor3 = Rarity.TagColour;
    Face.Icon.Image = Boon.Icon or "";
    Face.Ribbon.NameLabel.Text = Boon.Name;
    Face.Ribbon.NameLabel.TextColor3 = Rarity.Name;
    local v308, v309 = BoonData.Describe(Boon.Id, shownRank(p304.Held, Boon.Id, p306.Rank));
    local v310 = BoonData.Rules(Boon.Id, p304.Held);
    local v311 = KeywordTips.Mark((string.gsub(v308, "([%+%-]?%d+%.?%d*%%?)", "<font color=\"" .. Rarity.Keyword .. "\">%1</font>")));

    if #v310 > 0 then
        v311 = v311 .. "\n<font color=\"#ff8a7a\">" .. table.concat(v310, ". ") .. ".</font>";
    end;

    Face.Description.Text = v311;
    KeywordTips.Bind(Face.Description, {
        Anchor = p305
    });
    Face.CostTitle.Visible = v309 ~= nil;
    Face.Cost.Visible = v309 ~= nil;
    Face.Cost.Text = v309 or "";
    local v312 = Boon.Ranks > 1;
    Face.Pips.Visible = v312;
    local v313 = Face.Pips["Pip" .. 1];
    local v314;

    if v312 then
        v314 = p306.Rank >= 1;
    else
        v314 = v312;
    end;

    v313.Visible = v314;
    v313.ImageColor3 = Rarity.Pip;
    v313.ImageTransparency = 0;
    local v315 = Face.Pips["Pip" .. 2];
    local v316;

    if v312 then
        v316 = p306.Rank >= 2;
    else
        v316 = v312;
    end;

    v315.Visible = v316;
    v315.ImageColor3 = Rarity.Pip;
    v315.ImageTransparency = 0;
    local v317 = Face.Pips["Pip" .. 3];
    local v318;

    if v312 then
        v318 = p306.Rank >= 3;
    else
        v318 = v312;
    end;

    v317.Visible = v318;
    v317.ImageColor3 = Rarity.Pip;
    v317.ImageTransparency = 0;
    local v319 = nil;

    for i in p306.Relates do
        local v320 = BoonData.Get(i);

        if v320 and (not v319 or v320.Order < v319.Order) then
            v319 = v320;
        end;
    end;

    local v321;

    if v319 == nil then
        v321 = false;
    else
        v321 = v309 == nil;
    end;

    Face.Pairs.Visible = v321;

    if v319 then
        Face.Pairs.Label.Text = "PAIRS WITH " .. string.upper(v319.Name);
    end;

    if v312 and p306.Rank > 1 then
        Face.Pairs.Visible = true;
        Face.Pairs.Label.Text = "RANK " .. ({ "I", "II", "III" })[p306.Rank] .. " OF " .. ({ "I", "II", "III" })[Boon.Ranks];
    end;
end;

function u32.ResetCard(p322, p323, p324) -- Line: 1201
    if p323.Parent ~= p322.Stage.Cards then
        p323.Parent = p322.Stage.Cards;
    end;

    p323.Visible = true;
    p323.Highlight.Glow.ImageTransparency = 0.4;
    p323.Position = UDim2.fromOffset(p324[1], p324[2]);
    p323:SetAttribute("Home", p323.Position);
    p323:SetAttribute("Tilt", p324[3]);
    p323.Rotation = p324[3];
    p323.Pop.Scale = 1;
    p323.Highlight.Visible = false;
    p323.Art.Size = UDim2.fromScale(1, 1);
    p323.Take.Visible = false;
    local Art = p323.Art;
    Art.CardFrame.Visible = false;
    Art.CardAccent.Visible = false;
    Art.BackFrame.Visible = true;
    Art.BackAccent.Visible = true;
    p323.Face.Visible = false;

    for _, v in {
        p323.Art.CardFrame,
        p323.Art.CardAccent,
        p323.Art.BackFrame,
        p323.Art.BackAccent
    } do
        v.ImageTransparency = 0;
    end;

    p323.Art.Fill.BackgroundTransparency = 0;
    p322:ClearFx(p323);
end;

function u32.FlipCard(u325, u326, u327, u328) -- Line: 1223
    -- upvalues: TweenService (copy)
    local Art = u326.Art;
    local v329 = {
        Size = UDim2.fromScale(0, 1)
    };
    TweenService:Create(Art, TweenInfo.new(0.16, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v329):Play();
    task.delay(0.16, function() -- Line: 1226
        -- upvalues: u325 (copy), u328 (copy), u326 (copy), TweenService (ref), Art (copy), u327 (copy)
        if u325.Token ~= u328 then
            return;
        end;

        local v330 = u326;
        local Art2 = v330.Art;
        Art2.CardFrame.Visible = true;
        Art2.CardAccent.Visible = true;
        Art2.BackFrame.Visible = false;
        Art2.BackAccent.Visible = false;
        v330.Face.Visible = true;

        for _, descendant in u326.Face:GetDescendants() do
            if descendant:IsA("TextLabel") then
                descendant.TextTransparency = 1;
                TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.1), {
                    TextTransparency = 0
                }):Play();
            elseif descendant:IsA("ImageLabel") then
                local v331 = descendant:GetAttribute("BaseTransparency") or descendant.ImageTransparency;
                descendant:SetAttribute("BaseTransparency", v331);
                descendant.ImageTransparency = 1;
                TweenService:Create(descendant, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.1), {
                    ImageTransparency = v331
                }):Play();
            end;
        end;

        local v332 = {
            Size = UDim2.fromScale(1, 1)
        };
        TweenService:Create(Art, TweenInfo.new(0.2, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v332):Play();
        u325.Fx:Play("BoonFlip");

        if u327.Kind == "Rare" then
            u325.Fx:Play("BoonRareReveal");

            return;
        end;

        if u327.Kind == "Relic" then
            u325.Fx:Play("BoonRelicReveal");

            return;
        end;

        if u327.Kind == "Legendary" then
            u325.Fx:Play("BoonLegendaryReveal");

            return;
        end;

        if u327.Kind == "Bargain" then
            u325.Fx:Play("BoonBargainReveal");
        end;
    end);
end;

function u32.Deal(u333, p334, p335) -- Line: 1254
    -- upvalues: BoonData (copy), u4 (copy), u10 (copy), TweenService (copy)
    u333.Token = u333.Token + 1;
    local Token = u333.Token;
    u333.Chosen = nil;
    u333:ResetStage();
    u333.Hovered = nil;
    u333.Picking = false;
    u333.PendingDraft = false;
    u333.Revealed = false;
    local v336 = {};

    for i, v in p334.Cards do
        local v337 = BoonData.Get(v.Id);

        if v337 then
            local v338 = {
                Index = i,
                Boon = v337,
                Rank = v.Rank or 1,
                Kind = v337.Bargain and "Bargain" or v337.Rarity
            };
            local v339;

            if v337 then
                if v337.Bargain then
                    v339 = u4.Bargain;
                else
                    v339 = u4[v337.Rarity] or u4.Common;
                end;
            else
                v339 = u4.Common;
            end;

            v338.Rarity = v339;
            v338.Relates = u333:Relates(v337);
            table.insert(v336, v338);
        end;
    end;

    u333.Shown = {
        Id = p334.Id,
        Cards = v336,
        Rerolls = p334.Rerolls or 0,
        Keep = p334.Keep == true
    };
    u333.KeepMode = false;
    u333.BurnMode = false;
    local v340;

    if p335 and (u333.KeptId and (p334.Kept and (v336[p334.Kept] and v336[p334.Kept].Boon.Id == u333.KeptId))) then
        v340 = p334.Kept or nil;
    else
        v340 = nil;
    end;

    u333.KeptId = nil;
    u333:Header(p334);
    u333:StyleWho();
    u333:BuildRows(u333.NewId);
    u333:StyleReroll();

    if (u333.Burns or 0) > (u333.SeenBurns or 0) then
        u333:Kindle(u333.SeenBurns or 0, u333.Burns, Token);
    end;

    u333.SeenBurns = u333.Burns or 0;
    u333:PyreIdle(Token);
    local v341 = u10[#v336] or u10[3];
    local v342 = {};
    local v343 = 0;

    for i, v in v336 do
        if i == v340 then
            v342[i] = 0;
        elseif v.Kind == "Legendary" then
            v342[i] = v343 + 1.75;
            v343 = v343 + 0.45;
        elseif v.Kind == "Relic" then
            v342[i] = 1.05 + (i - 1) * 0.08;
        elseif v.Kind == "Bargain" then
            v342[i] = 1.2 + (i - 1) * 0.05;
        else
            v342[i] = 0.75 + (i - 1) * 0.08;
        end;
    end;

    for i, v in u333.Cards do
        local u344 = v336[i];

        if u344 then
            local u345 = v341[i];
            u333:ResetCard(v, u345);
            u333:FillCard(v, u344);
            local Attribute = v:GetAttribute("Home");

            if i == v340 then
                local Art = v.Art;
                Art.CardFrame.Visible = true;
                Art.CardAccent.Visible = true;
                Art.BackFrame.Visible = false;
                Art.BackAccent.Visible = false;
                v.Face.Visible = true;
                v.Highlight.Visible = true;
                v.Pop.Scale = 1.06;
                TweenService:Create(v.Pop, TweenInfo.new(0.4, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
                    Scale = 1
                }):Play();
                task.delay(0.6, function() -- Line: 1316
                    -- upvalues: u333 (copy), Token (copy), i (copy), v (copy)
                    if u333.Token ~= Token or u333.Hovered == i then
                        return;
                    end;

                    v.Highlight.Visible = false;
                end);
            else
                v.Position = Attribute + UDim2.fromOffset(0, 420);
                v.Rotation = u345[3] * 3;
                v.Pop.Scale = 0.6;
                task.delay(0.12 + (i - 1) * 0.09, function() -- Line: 1325
                    -- upvalues: u333 (copy), Token (copy), v (copy), Attribute (copy), u345 (copy), TweenService (ref)
                    if u333.Token ~= Token then
                        return;
                    end;

                    local v346 = {
                        Position = Attribute,
                        Rotation = u345[3]
                    };
                    TweenService:Create(v, TweenInfo.new(0.55, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v346):Play();
                    TweenService:Create(v.Pop, TweenInfo.new(0.5, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
                        Scale = 1
                    }):Play();
                end);
                task.delay(v342[i], function() -- Line: 1330
                    -- upvalues: u333 (copy), Token (copy), v (copy), u344 (copy)
                    if u333.Token ~= Token then
                        return;
                    end;

                    u333:FlipCard(v, u344, Token);
                end);
                u333:Effects(v, u344, v342[i], Token);
            end;
        else
            v.Visible = false;
        end;
    end;

    u333.Fx:Play(p335 and "BoonShuffle" or "CardFlight");
    local v347 = 0;

    for _, v in v342 do
        v347 = math.max(v347, v);
    end;

    task.delay(v347 + 0.4, function() -- Line: 1342
        -- upvalues: u333 (copy), Token (copy)
        if u333.Token ~= Token then
            return;
        end;

        u333.Revealed = true;
        u333:Style();
        u333:StyleReroll();
    end);
end;

function u32.Choose(u348, u349) -- Line: 1350
    if not u348:Choosable() then
        return;
    end;

    local Shown = u348.Shown;
    local u350;

    if Shown then
        u350 = Shown.Cards[u349];
    else
        u350 = Shown;
    end;

    if not u350 then
        return;
    end;

    if u348.BurnMode then
        u348:BurnCard(u349);

        return;
    end;

    if u348.KeepMode then
        u348:SendReroll(u349);

        return;
    end;

    u348.Picking = true;
    u348.Hovered = nil;
    u348:StyleReroll();
    u348:Style();
    task.spawn(function() -- Line: 1367
        -- upvalues: u348 (copy), Shown (copy), u350 (copy), u349 (copy)
        if u348:Request("PickBoon", {
            Draft = Shown.Id,
            Card = u350.Index
        }) then
            u348:Took(u349, u350);

            return;
        end;

        u348.Picking = false;
        u348.Fx:Play("Denied");
        u348:Style();
        u348:StyleReroll();
    end);
end;

function u32.ResetStage(p351) -- Line: 1380
    local Stage = p351.Stage;
    Stage.Cards.ZIndex = 3;
    Stage.Cards.Burn.Visible = false;
    local Cinder = Stage.Cards:FindFirstChild("Cinder");

    if Cinder then
        Cinder.Visible = false;
        Cinder.Char.Visible = false;
    end;

    p351.Root.Pulse.ImageColor3 = p351.PulseBase or p351.Root.Pulse.ImageColor3;
    Stage.Dim.BackgroundTransparency = 1;
    Stage.Flare.BackgroundTransparency = 1;
    Stage.Position = UDim2.fromScale(0.5, 0.5);
    p351.Root.Pulse.ImageTransparency = 1;

    for _, child in Stage.FxTop:GetChildren() do
        child:Destroy();
    end;

    for _, v in p351.Cards do
        if v.Parent ~= Stage.Cards then
            v.Parent = Stage.Cards;
        end;
    end;
end;

function u32.ToStage(p352, p353) -- Line: 1404
    local Stage = p352.Stage;
    local v354 = Stage.AbsoluteSize.X / 1920;

    if v354 <= 0 then
        return p353;
    end;

    return (p353 - Stage.AbsolutePosition) / v354;
end;

function u32.Cue(u355, u356, u357, p358) -- Line: 1411
    local v359 = u355.Root.Sounds:FindFirstChild(u357);

    if not v359 then
        return;
    end;

    local v360 = v359:GetAttribute("Lead") or 0;
    task.delay(math.max(p358 - v360, 0), function() -- Line: 1415
        -- upvalues: u355 (copy), u356 (copy), u357 (copy)
        if u355.Token ~= u356 then
            return;
        end;

        u355.Fx:Play(u357);
    end);
end;

function u32.Drive(u361, u362, u363, u364) -- Line: 1421
    -- upvalues: RunService (copy)
    local os_clock_ret = os.clock();
    local u365 = nil;
    u365 = RunService.Heartbeat:Connect(function() -- Line: 1424
        -- upvalues: u361 (copy), u362 (copy), u365 (ref), os_clock_ret (copy), u363 (copy), u364 (copy)
        if u361.Token ~= u362 then
            u365:Disconnect();

            return;
        end;

        local v366 = (os.clock() - os_clock_ret) / u363;
        local math_min_ret = math.min(v366, 1);
        u364(math_min_ret);

        if math_min_ret >= 1 then
            u365:Disconnect();
        end;
    end);
end;

function u32.GlowSprite(p367, p368, p369, p370) -- Line: 1437
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "TakeGlow";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Image = "rbxassetid://133481358746904";
    ImageLabel.ImageColor3 = p370;
    ImageLabel.Size = UDim2.fromOffset(p368, p368);
    ImageLabel.Position = UDim2.fromOffset(p369.X, p369.Y);
    ImageLabel.ZIndex = p367.Stage.FxTop.ZIndex;
    ImageLabel.Parent = p367.Stage.FxTop;

    return ImageLabel;
end;

function u32.Trail(p371, p372, p373, p374, p375, p376) -- Line: 1451
    -- upvalues: TweenService (copy)
    local u377 = p371:Sprite(p372, p371.Stage.FxTop, Vector2.new(p373, p373), p374, p375);
    u377.Rotation = math.random(0, 360);
    local v378 = {
        ImageTransparency = 1,
        Position = UDim2.fromOffset(p374.X + (math.random() - 0.5) * 50, p374.Y + 10 + math.random() * 40),
        Size = UDim2.fromOffset(p373 * 0.3, p373 * 0.3)
    };
    TweenService:Create(u377, TweenInfo.new(p376, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v378):Play();
    task.delay(p376, function() -- Line: 1459
        -- upvalues: u377 (copy)
        u377:Destroy();
    end);
end;

function u32.Pull(u379, u380, p381, u382, u383, u384, u385, u386, u387) -- Line: 1464
    -- upvalues: TweenService (copy)
    task.delay(p381, function() -- Line: 1465
        -- upvalues: u379 (copy), u380 (copy), u382 (copy), u384 (copy), u385 (copy), u383 (copy), u386 (copy), TweenService (ref), u387 (copy)
        if u379.Token ~= u380 then
            return;
        end;

        for i = 1, u382 do
            local v388 = math.random() * 3.141592653589793 * 2;
            local v389 = u384 + math.random() * (u385 - u384);
            local v390 = i % 2 == 0;
            local v391 = v390 and 9 or 22;
            local u392 = u379:Sprite(v390 and "Mote" or "Spark", u379.Stage.FxTop, Vector2.new(v391, v391), u383 + Vector2.new(math.cos(v388), (math.sin(v388))) * v389, u386);
            u392.ImageTransparency = 1;
            local v393 = math.random() * 0.25;
            TweenService:Create(u392, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v393 or 0), {
                ImageTransparency = 0
            }):Play();
            local v394 = {
                Position = UDim2.fromOffset(u383.X, u383.Y),
                Size = UDim2.fromOffset(v391 * 1.8, v391 * 1.8)
            };
            TweenService:Create(u392, TweenInfo.new(u387, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, v393 or 0), v394):Play();
            TweenService:Create(u392, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, v393 + u387 - 0.08 or 0), {
                ImageTransparency = 1
            }):Play();
            task.delay(v393 + u387 + 0.05, function() -- Line: 1478
                -- upvalues: u392 (copy)
                u392:Destroy();
            end);
            local _ = i;
        end;
    end);
end;

function u32.PrepareRow(u395, u396, p397) -- Line: 1485
    if not p397 then
        u395:BuildRows(u396, true);
    end;

    return function() -- Line: 1489
        -- upvalues: u395 (copy), u396 (copy)
        local v398 = u395.Rows and u395.Rows[u396];
        local List = u395.Satchel.List;

        if not v398 then
            return u395:ToStage(List.AbsolutePosition + Vector2.new(40, 40));
        end;

        local Socket = v398.Socket;
        local v399 = Socket.AbsolutePosition + Socket.AbsoluteSize / 2;

        return u395:ToStage((Vector2.new(v399.X, (math.clamp(v399.Y, List.AbsolutePosition.Y + Socket.AbsoluteSize.Y / 2, List.AbsolutePosition.Y + List.AbsoluteSize.Y - Socket.AbsoluteSize.Y / 2)))));
    end;
end;

function u32.LandRow(p400, p401, p402, p403, p404) -- Line: 1504
    -- upvalues: showRow (copy), TweenService (copy), Color3_fromRGB_ret (copy)
    if p403 then
        p400:BuildRows(p402);
    end;

    local v405 = p400.Rows and p400.Rows[p402];

    if not v405 then
        return;
    end;

    if not p403 then
        showRow(v405);
    end;

    p400:StyleRows();
    local Rarity = p404.Rarity;
    local Kind = p404.Kind;
    local v406 = v405:FindFirstChild("LandPop") or Instance.new("UIScale");
    v406.Name = "LandPop";
    v406.Scale = p403 and 0.94 or 0.82;
    v406.Parent = v405;
    TweenService:Create(v406, TweenInfo.new(0.5, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
        Scale = 1
    }):Play();
    v405.Wash.BackgroundColor3 = Rarity.Glow;
    v405.Wash.BackgroundTransparency = 0.55;
    TweenService:Create(v405.Wash, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.2), {
        BackgroundTransparency = 0.9
    }):Play();
    local u407 = v405.Pips:FindFirstChild("Pip" .. p404.Rank);

    if u407 and p404.Boon.Ranks > 1 then
        task.spawn(function() -- Line: 1526
            -- upvalues: u407 (copy), TweenService (ref)
            for i = 1, 4 do
                if not u407.Parent then
                    return;
                end;

                TweenService:Create(u407, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 0.6
                }):Play();
                task.wait(0.3);
                TweenService:Create(u407, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 0
                }):Play();
                task.wait(0.3);
                local _ = i;
            end;
        end);
    end;

    local Socket = v405.Socket;
    local v408 = p400:ToStage(Socket.AbsolutePosition + Socket.AbsoluteSize / 2);
    local v409 = {
        FxFront = p400.Stage.FxTop
    };
    local v410 = Kind == "Legendary";
    p400:Ring(v409, p401, 0, Rarity.Fx, v410 and 1.3 or 0.9, v408);

    if v410 then
        p400:Ring(v409, p401, 0.1, Rarity.Fx, 0.8, v408);
        p400:Burst(v409, p401, 0.08, 7, "Spark", 30, 20, 70, Rarity.Pip, v408);
    end;

    if Kind == "Relic" then
        p400:Ring(v409, p401, 0.1, Rarity.Pip, 0.6, v408);
    end;

    if Kind == "Common" then
        p400:Burst(v409, p401, 0, 7, "Mote", 14, 30, 100, Rarity.Fx, v408);
    else
        p400:Burst(v409, p401, 0, 10, "Spark", 26, 30, 110, Rarity.Fx, v408);
    end;

    if Kind == "Bargain" then
        p400:Burst(v409, p401, 0, 8, "Shard", 22, 40, 130, Color3.fromRGB(170, 160, 150), v408);
        p400:Burst(v409, p401, 0.03, 8, "Ember", 18, 30, 120, Color3_fromRGB_ret, v408);
    end;

    local Satchel = p400.Satchel;
    Satchel.Position = UDim2.fromOffset(70, 116);
    local v411 = {
        Position = UDim2.fromOffset(70, 110)
    };
    TweenService:Create(Satchel, TweenInfo.new(0.3, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v411):Play();

    if Kind == "Legendary" or Kind == "Bargain" then
        local Plate = Satchel.Plate;
        local v412 = Plate:GetAttribute("Base") or Plate.ImageColor3;
        Plate:SetAttribute("Base", v412);
        Plate.ImageColor3 = Rarity.Glow;
        TweenService:Create(Plate, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.15), {
            ImageColor3 = v412
        }):Play();
    end;

    if p404.Rank > 1 then
        p400.Fx:Play("RankUp");
    end;
end;

function u32.Lift(p413, p414, p415, p416, p417) -- Line: 1572
    -- upvalues: TweenService (copy)
    local Attribute = p414:GetAttribute("Home");
    local v418 = {
        Position = Attribute + UDim2.fromOffset(0, p415)
    };
    TweenService:Create(p414, TweenInfo.new(p417, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v418):Play();
    TweenService:Create(p414.Pop, TweenInfo.new(p417, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
        Scale = p416
    }):Play();

    return Vector2.new(Attribute.X.Offset, Attribute.Y.Offset + p415 + 260);
end;

function u32.HideCard(p419, p420) -- Line: 1579
    p420.Visible = false;
    p420.Highlight.Visible = false;
end;

function u32.FadeArt(p421, u422, p423, p424) -- Line: 1584
    -- upvalues: TweenService (copy)
    for _, v in { u422.Art.CardFrame, u422.Art.CardAccent, u422.Art.Sheen } do
        TweenService:Create(v, TweenInfo.new(p423, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p424 or 0), {
            ImageTransparency = 1
        }):Play();
    end;

    TweenService:Create(u422.Art.Fill, TweenInfo.new(p423, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p424 or 0), {
        BackgroundTransparency = 1
    }):Play();
    task.delay(p424, function() -- Line: 1589
        -- upvalues: u422 (copy)
        u422.Face.Visible = false;
    end);
end;

function u32.TakeCommon(u425, u426, p427, u428, u429, u430) -- Line: 1594
    -- upvalues: u1 (copy), TweenService (copy)
    local Rarity = p427.Rarity;
    u425:Cue(u428, "BoonTakeCommon", 0.07);
    u426.Pop.Scale = 0.96;
    local v431 = u425:Lift(u426, -36, 1.04, 0.2);
    u426.Flash.BackgroundColor3 = u1.Frame;
    u426.Flash.BackgroundTransparency = 0.78;
    TweenService:Create(u426.Flash, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 1
    }):Play();
    TweenService:Create(u426.Highlight.Glow, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.2), {
        ImageTransparency = 1
    }):Play();
    u425:Burst({
        FxFront = u425.Stage.FxTop
    }, u428, 0.02, 9, "Mote", 16, 60, 150, Rarity.Fx, v431);
    local u432 = u426:GetAttribute("Tilt") or 0;
    task.delay(0.2, function() -- Line: 1605
        -- upvalues: u425 (copy), u428 (copy), u426 (copy), u429 (copy), u430 (copy), u432 (copy), Rarity (copy)
        if u425.Token ~= u428 then
            return;
        end;

        local Vector2_new_ret3 = Vector2.new(u426.Position.X.Offset, u426.Position.Y.Offset);
        local u433 = u429();
        local u434 = false;
        local u435 = 0;
        u425:Drive(u428, u430 - 0.2, function(p436) -- Line: 1611
            -- upvalues: u433 (copy), Vector2_new_ret3 (copy), u426 (ref), u432 (ref), u435 (ref), u425 (ref), Rarity (ref), u434 (ref)
            local v437 = p436 * p436;
            local v438 = 1.04 + -0.88 * v437;
            local v439 = u433 - Vector2.new(0, 260 * v438);
            local v440 = Vector2_new_ret3;
            local Vector2_new_ret4 = Vector2.new((v440.X + v439.X) / 2, math.min(v440.Y, v439.Y) - 260);
            local v441 = 1 - v437;
            local v442 = v440 * v441 * v441 + Vector2_new_ret4 * 2 * v441 * v437 + v439 * v437 * v437;
            u426.Position = UDim2.fromOffset(v442.X, v442.Y);
            u426.Pop.Scale = v438;
            u426.Rotation = u432 - 14 * v437;
            local os_clock_ret = os.clock();

            if os_clock_ret - u435 > 0.035 then
                u435 = os_clock_ret;
                u425:Trail("Mote", 12, v442 + Vector2.new(0, 260 * v438), Rarity.Fx, 0.45);
            end;

            if p436 > 0.8 and not u434 then
                u434 = true;
                u425:FadeArt(u426, 0.1, 0);
            end;

            if p436 >= 1 then
                u425:HideCard(u426);
            end;
        end);
    end);
end;

function u32.TakeRare(u443, u444, p445, u446, u447, u448) -- Line: 1635
    -- upvalues: TweenService (copy)
    local Rarity = p445.Rarity;
    local FxTop = u443.Stage.FxTop;
    u443:Cue(u446, "BoonTakeRare", 0.3);
    local u449 = u443:Lift(u444, -36, 1.05, 0.2);
    u444.Flash.BackgroundColor3 = Rarity.Glow;
    u444.Flash.BackgroundTransparency = 0.7;
    TweenService:Create(u444.Flash, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 1
    }):Play();
    local Sheen = u444.Art.Sheen;
    Sheen.Image = u444.Art.CardFrame.Image;
    Sheen.Visible = true;
    Sheen.UIGradient.Offset = Vector2.new(-1, 0);
    local UIGradient = Sheen.UIGradient;
    local v450 = {
        Offset = Vector2.new(1, 0)
    };
    TweenService:Create(UIGradient, TweenInfo.new(0.22, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v450):Play();
    task.delay(0.12, function() -- Line: 1648
        -- upvalues: u443 (copy), u446 (copy), FxTop (copy), u449 (copy), Rarity (copy), TweenService (ref)
        if u443.Token ~= u446 then
            return;
        end;

        local u451 = u443:Sprite("Ring", FxTop, Vector2.new(422, 422), u449, Rarity.Fx);
        u451.ImageTransparency = 0.85;
        local v452 = {
            ImageTransparency = 0,
            Size = UDim2.fromOffset(40, 40)
        };
        TweenService:Create(u451, TweenInfo.new(0.2, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v452):Play();
        task.delay(0.22, function() -- Line: 1653
            -- upvalues: u451 (copy)
            u451:Destroy();
        end);
    end);
    task.delay(0.18, function() -- Line: 1657
        -- upvalues: u443 (copy), u446 (copy), u444 (copy), TweenService (ref)
        if u443.Token ~= u446 then
            return;
        end;

        local Art = u444.Art;
        local v453 = {
            Size = UDim2.fromScale(0, 1)
        };
        TweenService:Create(Art, TweenInfo.new(0.12, Enum.EasingStyle.Cubic or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v453):Play();
        TweenService:Create(u444.Highlight.Glow, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 1
        }):Play();

        for _, descendant in u444.Face:GetDescendants() do
            if descendant:IsA("TextLabel") then
                TweenService:Create(descendant, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    TextTransparency = 1
                }):Play();
            elseif descendant:IsA("ImageLabel") then
                TweenService:Create(descendant, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 1
                }):Play();
            end;
        end;
    end);
    task.delay(0.3, function() -- Line: 1669
        -- upvalues: u443 (copy), u446 (copy), u444 (copy), u449 (copy), Rarity (copy), FxTop (copy), TweenService (ref), u447 (copy), u448 (copy)
        if u443.Token ~= u446 then
            return;
        end;

        u443:HideCard(u444);
        local u454 = u443:GlowSprite(0, u449, Rarity.Glow);
        u454.ImageTransparency = 0.25;
        local u455 = u443:Sprite("Spark", FxTop, Vector2.new(20, 20), u449, Rarity.Pip);
        local v456 = {
            Size = UDim2.fromOffset(220, 220)
        };
        TweenService:Create(u454, TweenInfo.new(0.1, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v456):Play();
        local v457 = {
            Size = UDim2.fromOffset(80, 80)
        };
        TweenService:Create(u455, TweenInfo.new(0.1, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v457):Play();
        u443:Burst({
            FxFront = FxTop
        }, u446, 0, 14, "Spark", 34, 80, 190, Rarity.Fx, u449);
        task.delay(0.08, function() -- Line: 1678
            -- upvalues: u443 (ref), u446 (ref), u447 (ref), u448 (ref), u449 (ref), u454 (copy), u455 (copy), Rarity (ref)
            if u443.Token ~= u446 then
                return;
            end;

            local u458 = u447();
            local u459 = 0;
            local u460 = 0;
            u443:Drive(u446, u448 - 0.38, function(p461) -- Line: 1682
                -- upvalues: u449 (ref), u458 (copy), u454 (ref), u455 (ref), u459 (ref), u443 (ref), Rarity (ref), u460 (ref)
                local v462 = p461 * p461;
                local v463 = u449;
                local v464 = u458;
                local Vector2_new_ret3 = Vector2.new((v463.X + v464.X) / 2, math.min(v463.Y, v464.Y) - 320);
                local v465 = 1 - v462;
                local v466 = v463 * v465 * v465 + Vector2_new_ret3 * 2 * v465 * v462 + v464 * v462 * v462;
                local v467 = 1 - 0.45 * p461;
                u454.Position = UDim2.fromOffset(v466.X, v466.Y);
                u455.Position = u454.Position;
                u454.Size = UDim2.fromOffset(220 * v467, 220 * v467);
                u455.Size = UDim2.fromOffset(80 * v467, 80 * v467);
                local v468 = u455;
                v468.Rotation = v468.Rotation + 6;
                local os_clock_ret = os.clock();

                if os_clock_ret - u459 > 0.022 then
                    u459 = os_clock_ret;
                    u443:Trail("Mote", 14, v466, Rarity.Fx, 0.5);
                end;

                if os_clock_ret - u460 > 0.06 then
                    u460 = os_clock_ret;
                    u443:Trail("Ember", 18, v466, Rarity.Fx, 0.55);
                end;

                if p461 >= 1 then
                    u454:Destroy();
                    u455:Destroy();
                end;
            end);
        end);
    end);
end;

function u32.TakeRelic(u469, u470, p471, u472, u473, u474) -- Line: 1709
    -- upvalues: TweenService (copy)
    local Rarity = p471.Rarity;
    local FxTop = u469.Stage.FxTop;
    u469:Cue(u472, "BoonTakeRelic", 0.42);
    local u475 = u469:Lift(u470, -30, 1.05, 0.2) + Vector2.new(0, -247.8);
    u470.Flash.BackgroundColor3 = Rarity.Glow;
    u470.Flash.BackgroundTransparency = 0.7;
    TweenService:Create(u470.Flash, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 1
    }):Play();
    local Halo = u470.FxFront:FindFirstChild("Halo");

    if Halo then
        local v476 = {
            ImageTransparency = 0,
            Size = UDim2.fromOffset(150, 150)
        };
        TweenService:Create(Halo, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v476):Play();
    end;

    task.delay(0.12, function() -- Line: 1722
        -- upvalues: u469 (copy), u472 (copy), FxTop (copy), u475 (copy), Rarity (copy), TweenService (ref)
        if u469.Token ~= u472 then
            return;
        end;

        local u477 = u469:Sprite("Halo", FxTop, Vector2.new(420, 420), u475, Rarity.Pip);
        u477.ImageTransparency = 0.8;
        local v478 = {
            ImageTransparency = 0,
            Rotation = 220,
            Size = UDim2.fromOffset(36, 36)
        };
        TweenService:Create(u477, TweenInfo.new(0.3, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v478):Play();
        task.delay(0.32, function() -- Line: 1727
            -- upvalues: u477 (copy)
            u477:Destroy();
        end);
    end);
    task.delay(0.2, function() -- Line: 1731
        -- upvalues: u469 (copy), u472 (copy), u470 (copy), TweenService (ref)
        if u469.Token ~= u472 then
            return;
        end;

        local v479 = {
            Position = u470:GetAttribute("Home") + UDim2.fromOffset(0, -263.64)
        };
        TweenService:Create(u470, TweenInfo.new(0.22, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v479):Play();
        TweenService:Create(u470.Pop, TweenInfo.new(0.22, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 0.06
        }):Play();
        TweenService:Create(u470.Highlight.Glow, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 1
        }):Play();
        u469:FadeArt(u470, 0.2, 0.04);
    end);
    task.delay(0.42, function() -- Line: 1739
        -- upvalues: u469 (copy), u472 (copy), u470 (copy), u475 (copy), Rarity (copy), FxTop (copy), TweenService (ref), u473 (copy), u474 (copy)
        if u469.Token ~= u472 then
            return;
        end;

        u469:HideCard(u470);
        local u480 = u469:GlowSprite(0, u475, Rarity.Glow);
        u480.ImageTransparency = 0.2;
        local u481 = u469:Sprite("Spark", FxTop, Vector2.new(20, 20), u475, Rarity.Pip);
        local v482 = {
            Size = UDim2.fromOffset(200, 200)
        };
        TweenService:Create(u480, TweenInfo.new(0.1, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v482):Play();
        local v483 = {
            Size = UDim2.fromOffset(76, 76)
        };
        TweenService:Create(u481, TweenInfo.new(0.1, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v483):Play();
        u469:Ring({
            FxFront = FxTop
        }, u472, 0, Rarity.Fx, 1.2, u475);
        u469:Burst({
            FxFront = FxTop
        }, u472, 0, 12, "Spark", 30, 70, 170, Rarity.Fx, u475);
        task.delay(0.06, function() -- Line: 1749
            -- upvalues: u469 (ref), u472 (ref), u473 (ref), u474 (ref), u475 (ref), u480 (copy), u481 (copy), Rarity (ref)
            if u469.Token ~= u472 then
                return;
            end;

            local u484 = u473();
            local u485 = 0;
            u469:Drive(u472, u474 - 0.48, function(p486) -- Line: 1753
                -- upvalues: u475 (ref), u484 (copy), u480 (ref), u481 (ref), u485 (ref), u469 (ref), Rarity (ref)
                local v487 = p486 * p486;
                local v488 = u475;
                local v489 = u484;
                local Vector2_new_ret3 = Vector2.new((v488.X + v489.X) / 2, math.min(v488.Y, v489.Y) - 240);
                local v490 = 1 - v487;
                local v491 = v488 * v490 * v490 + Vector2_new_ret3 * 2 * v490 * v487 + v489 * v487 * v487;
                local v492 = 1 - 0.45 * p486;
                u480.Position = UDim2.fromOffset(v491.X, v491.Y);
                u481.Position = u480.Position;
                u480.Size = UDim2.fromOffset(200 * v492, 200 * v492);
                u481.Size = UDim2.fromOffset(76 * v492, 76 * v492);
                local v493 = u481;
                v493.Rotation = v493.Rotation + 5;
                local os_clock_ret = os.clock();

                if os_clock_ret - u485 > 0.03 then
                    u485 = os_clock_ret;
                    u469:Trail("Mote", 14, v491, Rarity.Fx, 0.5);
                end;

                if p486 >= 1 then
                    u480:Destroy();
                    u481:Destroy();
                end;
            end);
        end);
    end);
end;

function u32.TakeLegendary(u494, u495, p496, u497, u498, u499) -- Line: 1776
    -- upvalues: TweenService (copy), u1 (copy)
    local Rarity = p496.Rarity;
    local FxTop = u494.Stage.FxTop;
    local Stage = u494.Stage;
    u494:Cue(u497, "BoonTakeLegendary", 0.55);
    TweenService:Create(Stage.Dim, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 0.45
    }):Play();
    local Attribute = u495:GetAttribute("Home");
    local Vector2_new_ret3 = Vector2.new(Attribute.X.Offset, Attribute.Y.Offset - 70 + 260);
    local v500 = {
        Position = Attribute + UDim2.fromOffset(0, -70)
    };
    TweenService:Create(u495, TweenInfo.new(0.5, Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, 0), v500):Play();
    TweenService:Create(u495.Pop, TweenInfo.new(0.5, Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.InOut or Enum.EasingDirection.Out, 0, false, 0), {
        Scale = 1.08
    }):Play();
    local Rays = u495.FxBehind:FindFirstChild("Rays");

    if Rays then
        local v501 = {
            ImageTransparency = 0.05,
            Size = UDim2.fromOffset(840, 840)
        };
        TweenService:Create(Rays, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v501):Play();
    end;

    local Art = u495.Art;
    local os_clock_ret = os.clock();
    u494:Drive(u497, 0.55, function(p502) -- Line: 1792
        -- upvalues: os_clock_ret (copy), Art (copy)
        local v503 = os.clock() - os_clock_ret;
        local v504 = math.clamp((v503 - 0.1) / 0.45, 0, 1) * 10 + 3;
        Art.Position = UDim2.new(0.5, math.sin(v503 * 70) * v504, 0.5, math.cos(v503 * 61) * v504 * 0.4);
        Art.Rotation = math.sin(v503 * 55) * v504 * 0.15;

        if p502 >= 1 then
            Art.Position = UDim2.fromScale(0.5, 0.5);
            Art.Rotation = 0;
        end;
    end);
    u494:Pull(u497, 0.05, 34, Vector2_new_ret3, 300, 760, Rarity.Fx, 0.5);
    task.delay(0.35, function() -- Line: 1803
        -- upvalues: u494 (copy), u497 (copy), u495 (copy), u1 (ref), TweenService (ref)
        if u494.Token ~= u497 then
            return;
        end;

        u495.Flash.BackgroundColor3 = u1.White;
        u495.Flash.BackgroundTransparency = 1;
        TweenService:Create(u495.Flash, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            BackgroundTransparency = 0.5
        }):Play();
    end);
    task.delay(0.5, function() -- Line: 1809
        -- upvalues: u494 (copy), u497 (copy), u495 (copy), TweenService (ref), Rays (copy)
        if u494.Token ~= u497 then
            return;
        end;

        TweenService:Create(u495.Pop, TweenInfo.new(0.1, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 0.08
        }):Play();
        TweenService:Create(u495.Highlight.Glow, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 1
        }):Play();

        if Rays then
            TweenService:Create(Rays, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 1
            }):Play();
        end;
    end);
    local v505 = {
        FxFront = FxTop
    };
    u494:Ring(v505, u497, 0.55, Rarity.Fx, 2.5, Vector2_new_ret3);
    u494:Ring(v505, u497, 0.66, u1.White, 1.7, Vector2_new_ret3);
    u494:Burst(v505, u497, 0.55, 26, "Spark", 40, 140, 360, Rarity.Fx, Vector2_new_ret3);
    u494:Burst(v505, u497, 0.58, 14, "Ember", 22, 90, 280, Rarity.Fx, Vector2_new_ret3);
    task.delay(0.55, function() -- Line: 1822
        -- upvalues: u494 (copy), u497 (copy), Stage (copy), TweenService (ref), Vector2_new_ret3 (copy), Rarity (copy), FxTop (copy), u1 (ref), u495 (copy), u498 (copy), u499 (copy)
        if u494.Token ~= u497 then
            return;
        end;

        local Flare = Stage.Flare;
        Flare.BackgroundTransparency = 0.72;
        TweenService:Create(Flare, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            BackgroundTransparency = 1
        }):Play();
        local os_clock_ret2 = os.clock();
        u494:Drive(u497, 0.25, function(p506) -- Line: 1828
            -- upvalues: os_clock_ret2 (copy), Stage (ref)
            local v507 = os.clock() - os_clock_ret2;
            local v508 = 14 * (1 - p506);
            Stage.Position = UDim2.new(0.5, math.sin(v507 * 90) * v508, 0.5, math.cos(v507 * 77) * v508);

            if p506 >= 1 then
                Stage.Position = UDim2.fromScale(0.5, 0.5);
            end;
        end);
        local u509 = u494:GlowSprite(0, Vector2_new_ret3, Rarity.Glow);
        u509.ImageTransparency = 0.1;
        local u510 = u494:Sprite("Spark", FxTop, Vector2.new(30, 30), Vector2_new_ret3, u1.White);
        local v511 = {
            Size = UDim2.fromOffset(300, 300)
        };
        TweenService:Create(u509, TweenInfo.new(0.11, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v511):Play();
        local v512 = {
            Size = UDim2.fromOffset(96, 96)
        };
        TweenService:Create(u510, TweenInfo.new(0.11, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v512):Play();
        task.delay(0.05, function() -- Line: 1841
            -- upvalues: u494 (ref), u495 (ref)
            u494:HideCard(u495);
        end);
        local os_clock_ret3 = os.clock();
        u494:Drive(u497, 0.23, function() -- Line: 1845
            -- upvalues: os_clock_ret3 (copy), u509 (copy), u510 (copy)
            local v513 = (os.clock() - os_clock_ret3) * 40;
            local v514 = math.sin(v513) * 0.08 + 1;
            u509.Size = UDim2.fromOffset(v514 * 300, v514 * 300);
            local v515 = u510;
            v515.Rotation = v515.Rotation + 4;
        end);
        task.delay(0.23, function() -- Line: 1850
            -- upvalues: u494 (ref), u497 (ref), u498 (ref), u499 (ref), Vector2_new_ret3 (ref), u509 (copy), u510 (copy), Rarity (ref)
            if u494.Token ~= u497 then
                return;
            end;

            local u516 = u498();
            local u517 = 0;
            local u518 = 0;
            u494:Drive(u497, u499 - 0.78, function(p519) -- Line: 1854
                -- upvalues: Vector2_new_ret3 (ref), u516 (copy), u509 (ref), u510 (ref), u517 (ref), u494 (ref), Rarity (ref), u518 (ref)
                local v520 = p519 * p519;
                local v521 = Vector2_new_ret3;
                local v522 = u516;
                local Vector2_new_ret4 = Vector2.new((v521.X + v522.X) / 2, math.min(v521.Y, v522.Y) - 360);
                local v523 = 1 - v520;
                local v524 = v521 * v523 * v523 + Vector2_new_ret4 * 2 * v523 * v520 + v522 * v520 * v520;
                local v525 = 1 - 0.5 * p519;
                u509.Position = UDim2.fromOffset(v524.X, v524.Y);
                u510.Position = u509.Position;
                u509.Size = UDim2.fromOffset(300 * v525, 300 * v525);
                u510.Size = UDim2.fromOffset(96 * v525, 96 * v525);
                local v526 = u510;
                v526.Rotation = v526.Rotation + 6;
                local os_clock_ret4 = os.clock();

                if os_clock_ret4 - u517 > 0.016 then
                    u517 = os_clock_ret4;
                    u494:Trail("Mote", 16, v524, Rarity.Fx, 0.55);
                end;

                if os_clock_ret4 - u518 > 0.04 then
                    u518 = os_clock_ret4;
                    u494:Trail("Spark", 26, v524, Rarity.Fx, 0.45);
                end;

                if p519 >= 1 then
                    u509:Destroy();
                    u510:Destroy();
                end;
            end);
        end);
    end);
    task.delay(u499 - 0.02, function() -- Line: 1879
        -- upvalues: u494 (copy), u497 (copy), Stage (copy), TweenService (ref), Rarity (copy), u1 (ref)
        if u494.Token ~= u497 then
            return;
        end;

        TweenService:Create(Stage.Dim, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            BackgroundTransparency = 1
        }):Play();
        local Title = Stage.Header.Title;
        local TextColor3 = Title.TextColor3;
        Title.TextColor3 = Rarity.Name:Lerp(u1.White, 0.6);
        TweenService:Create(Title, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            TextColor3 = TextColor3
        }):Play();
    end);
end;

function u32.Heartbeat(u527, u528, u529, p530) -- Line: 1889
    -- upvalues: TweenService (copy)
    task.delay(p530, function() -- Line: 1890
        -- upvalues: u527 (copy), u529 (copy), TweenService (ref), u528 (copy)
        if u527.Token ~= u529 then
            return;
        end;

        local Pulse = u527.Root.Pulse;
        Pulse.ImageTransparency = 0.3;
        TweenService:Create(Pulse, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 0.82
        }):Play();
        local Scale = u528.Pop.Scale;
        local v531 = {
            Scale = Scale * 0.95
        };
        TweenService:Create(u528.Pop, TweenInfo.new(0.08, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v531):Play();
        TweenService:Create(u528.Pop, TweenInfo.new(0.2, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0.08), {
            Scale = Scale
        }):Play();
        local Stage = u527.Stage;
        Stage.Position = UDim2.new(0.5, 0, 0.5, 5);
        local v532 = {
            Position = UDim2.fromScale(0.5, 0.5)
        };
        TweenService:Create(Stage, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v532):Play();
    end);
end;

function u32.TakeBargain(u533, u534, p535, u536, u537, u538) -- Line: 1904
    -- upvalues: TweenService (copy), Vector2_new_ret2 (copy), Color3_fromRGB_ret (copy)
    local Rarity = p535.Rarity;
    local FxTop = u533.Stage.FxTop;
    local Root = u533.Root;
    u533:Cue(u536, "BoonTakeChains", 0.13);
    u533:Cue(u536, "BoonTakeHeartbeat", 0.9);
    u533:Cue(u536, "BoonTakeBurn", 0.78);
    u533:Lift(u534, -24, 1.02, 0.2);
    Root.Pulse.ImageTransparency = 1;
    TweenService:Create(Root.Pulse, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 0.82
    }):Play();

    for _, v in { { 57.6, -1 }, { 237.6, 1 }, { 122.4, 1 }, { 302.4, -1 } } do
        local math_rad_ret = math.rad(v[1]);
        local Vector2_new_ret3 = Vector2.new(math.cos(math_rad_ret), (math.sin(math_rad_ret)));
        local v539 = u533:Sprite("Chain", u534.Binds, Vector2.new(300, 32), Vector2_new_ret2 + Vector2_new_ret3 * 520, Color3.fromRGB(150, 142, 136));
        v539.Rotation = v[1] + v[2] * 30;
        v539.ImageTransparency = 1;
        TweenService:Create(v539, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 0
        }):Play();
        local v540 = {
            Position = UDim2.fromOffset(Vector2_new_ret2.X + Vector2_new_ret3.X * 150, Vector2_new_ret2.Y + Vector2_new_ret3.Y * 150),
            Rotation = v[1]
        };
        TweenService:Create(v539, TweenInfo.new(0.22, Enum.EasingStyle.Quart or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v540):Play();
    end;

    local v541 = u533:Sprite("Lock", u534.Binds, Vector2.new(108, 130), Vector2_new_ret2, Color3.fromRGB(170, 160, 150));
    v541.ImageTransparency = 1;
    TweenService:Create(v541, TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.16), {
        ImageTransparency = 0
    }):Play();
    local v542 = {
        Size = UDim2.fromOffset(60, 72)
    };
    TweenService:Create(v541, TweenInfo.new(0.14, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0.16), v542):Play();
    u533:Burst(u534, u536, 0.3, 8, "Shard", 20, 50, 140, Color3.fromRGB(170, 160, 150), Vector2_new_ret2);
    u533:Heartbeat(u534, u536, 0.35);
    u533:Heartbeat(u534, u536, 0.9);
    local Burn = u533.Stage.Cards.Burn;
    local UIGradient = Burn.UIGradient;
    task.delay(0.55, function() -- Line: 1932
        -- upvalues: u533 (copy), u536 (copy), u534 (copy), Burn (copy), UIGradient (copy), TweenService (ref), FxTop (copy), Color3_fromRGB_ret (ref)
        if u533.Token ~= u536 then
            return;
        end;

        local Position = u534.Position;
        local Vector2_new_ret3 = Vector2.new(Position.X.Offset, Position.Y.Offset + 260);
        Burn.Position = UDim2.fromOffset(Vector2_new_ret3.X, Vector2_new_ret3.Y);
        UIGradient.Offset = Vector2.new(0, 0.55);
        Burn.GroupTransparency = 0;
        Burn.Visible = true;
        u534.Parent = Burn;
        u534.Position = UDim2.fromOffset(Burn.Size.X.Offset / 2, Burn.Size.Y.Offset / 2 - 260);
        TweenService:Create(u534.Highlight.Glow, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 1
        }):Play();
        local u543 = u533:GlowSprite(0, Vector2_new_ret3, Color3.fromRGB(255, 150, 70));
        u543.Size = UDim2.fromOffset(380, 70);
        u543.ImageTransparency = 0.15;
        local Offset = Burn.Size.Y.Offset;
        local u544 = 0;
        local u545 = 0;
        u533:Drive(u536, 0.45, function(p546) -- Line: 1948
            -- upvalues: UIGradient (ref), Vector2_new_ret3 (copy), Offset (copy), u543 (copy), u544 (ref), u533 (ref), FxTop (ref), TweenService (ref), u545 (ref), Color3_fromRGB_ret (ref), u534 (ref), Burn (ref)
            local v547 = 0.55 + -1.1 * p546;
            UIGradient.Offset = Vector2.new(0, v547);
            local v548 = Vector2_new_ret3.Y - Offset / 2 + Offset * (0.5 + v547);
            u543.Position = UDim2.fromOffset(Vector2_new_ret3.X, v548);
            local os_clock_ret = os.clock();

            if os_clock_ret - u544 > 0.04 then
                u544 = os_clock_ret;
                local Vector2_new_ret4 = Vector2.new(Vector2_new_ret3.X - 170 + math.random() * 340, v548 + math.random() * 30);
                local u549 = u533:Sprite("Smoke", FxTop, Vector2.new(70, 57), Vector2_new_ret4, math.random() < 0.66 and Color3.fromRGB(70, 46, 46) or Color3.fromRGB(26, 20, 20));
                u549.ImageTransparency = 0.45;
                local v550 = 1.2 + math.random() * 0.8;
                local v551 = {
                    ImageTransparency = 1,
                    Position = UDim2.fromOffset(Vector2_new_ret4.X + (math.random() - 0.5) * 70, Vector2_new_ret4.Y - 120 - math.random() * 120),
                    Size = UDim2.fromOffset(150, 122)
                };
                TweenService:Create(u549, TweenInfo.new(v550, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v551):Play();
                task.delay(v550, function() -- Line: 1961
                    -- upvalues: u549 (copy)
                    u549:Destroy();
                end);
            end;

            if os_clock_ret - u545 > 0.025 then
                u545 = os_clock_ret;
                local Vector2_new_ret4 = Vector2.new(Vector2_new_ret3.X - 160 + math.random() * 320, v548);
                local u552 = u533:Sprite("Ember", FxTop, Vector2.new(20, 20), Vector2_new_ret4, Color3_fromRGB_ret);
                local v553 = 0.8 + math.random() * 0.8;
                local v554 = {
                    ImageTransparency = 1,
                    Position = UDim2.fromOffset(Vector2_new_ret4.X + (math.random() - 0.5) * 40, Vector2_new_ret4.Y - 90 - math.random() * 120),
                    Size = UDim2.fromOffset(12, 12)
                };
                TweenService:Create(u552, TweenInfo.new(v553, Enum.EasingStyle.Linear or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v554):Play();
                task.delay(v553, function() -- Line: 1971
                    -- upvalues: u552 (copy)
                    u552:Destroy();
                end);
            end;

            if p546 >= 1 then
                u543:Destroy();
                u533:HideCard(u534);
                u534.Parent = u533.Stage.Cards;
                Burn.Visible = false;
            end;
        end);
    end);
    task.delay(0.8, function() -- Line: 1983
        -- upvalues: u533 (copy), u536 (copy), u534 (copy), Burn (copy), Rarity (copy), FxTop (copy), TweenService (ref), u537 (copy), u538 (copy)
        if u533.Token ~= u536 then
            return;
        end;

        local v555 = u534.Parent == Burn;
        local v556 = v555 and Burn.Position or u534.Position;
        local Vector2_new_ret3 = Vector2.new(v556.X.Offset, v556.Y.Offset + (v555 and 0 or 260) + 164);
        local u557 = u533:GlowSprite(0, Vector2_new_ret3, Rarity.Glow);
        u557.ImageTransparency = 0.1;
        local u558 = u533:Sprite("Spark", FxTop, Vector2.new(20, 20), Vector2_new_ret3, Color3.fromRGB(255, 200, 170));
        local v559 = {
            Size = UDim2.fromOffset(150, 150)
        };
        TweenService:Create(u557, TweenInfo.new(0.15, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v559):Play();
        local v560 = {
            Size = UDim2.fromOffset(44, 44)
        };
        TweenService:Create(u558, TweenInfo.new(0.15, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v560):Play();
        task.delay(0.1, function() -- Line: 1993
            -- upvalues: u533 (ref), u536 (ref), u557 (copy), TweenService (ref)
            if u533.Token ~= u536 then
                return;
            end;

            local v561 = {
                Size = UDim2.fromOffset(200, 200)
            };
            TweenService:Create(u557, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v561):Play();
            local v562 = {
                Size = UDim2.fromOffset(150, 150)
            };
            TweenService:Create(u557, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.08), v562):Play();
        end);
        task.delay(0.2, function() -- Line: 1998
            -- upvalues: u533 (ref), u536 (ref), u537 (ref), u538 (ref), Vector2_new_ret3 (copy), u557 (copy), u558 (copy), Rarity (ref)
            if u533.Token ~= u536 then
                return;
            end;

            local u563 = u537();
            local u564 = 0;
            u533:Drive(u536, u538 - 1, function(p565) -- Line: 2002
                -- upvalues: Vector2_new_ret3 (ref), u563 (copy), u557 (ref), u558 (ref), u564 (ref), u533 (ref), Rarity (ref)
                local v566 = p565 * p565;
                local v567 = Vector2_new_ret3;
                local v568 = u563;
                local Vector2_new_ret4 = Vector2.new((v567.X + v568.X) / 2, math.min(v567.Y, v568.Y) - 200);
                local v569 = 1 - v566;
                local v570 = v567 * v569 * v569 + Vector2_new_ret4 * 2 * v569 * v566 + v568 * v566 * v566;
                local v571 = 1.25 - 0.4 * p565;
                u557.Position = UDim2.fromOffset(v570.X, v570.Y);
                u558.Position = u557.Position;
                u557.Size = UDim2.fromOffset(150 * v571, 150 * v571);
                u558.Size = UDim2.fromOffset(44 * v571, 44 * v571);
                local v572 = u558;
                v572.Rotation = v572.Rotation + 8;
                local os_clock_ret = os.clock();

                if os_clock_ret - u564 > 0.018 then
                    u564 = os_clock_ret;
                    u533:Trail("Ember", 20, v570, Rarity.Fx, 0.5);
                end;

                if p565 >= 1 then
                    u557:Destroy();
                    u558:Destroy();
                end;
            end);
        end);
    end);
    task.delay(u538 + 0.4, function() -- Line: 2023
        -- upvalues: u533 (copy), u536 (copy), Root (copy), TweenService (ref)
        if u533.Token ~= u536 then
            return;
        end;

        TweenService:Create(Root.Pulse, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 1
        }):Play();
    end);
end;

function u32.Took(u573, p574, u575) -- Line: 2029
    -- upvalues: TweenService (copy), u11 (copy)
    u573.Token = u573.Token + 1;
    local Token = u573.Token;
    u573.Chosen = p574;
    local Id = u575.Boon.Id;
    local u576 = (u573.Held[Id] or 0) > 0;
    u573.Held[Id] = u575.Rank;
    u573.Hovered = nil;
    u573.Stage.Header.Eyebrow.Label.Text = "ADDED TO YOUR BOONS";
    u573.Stage.Header.Title.Text = u575.Boon.Name;
    u573.Stage.Cards.ZIndex = 6;
    local v577 = u573.Cards[p574];

    for i, v in u573.Cards do
        if v.Visible then
            v.Take.Visible = false;

            if i ~= p574 then
                v.Highlight.Visible = false;
                local v578 = {
                    Position = v:GetAttribute("Home") + UDim2.fromOffset(0, 360),
                    Rotation = v.Rotation + (i < p574 and -12 or 12)
                };
                TweenService:Create(v, TweenInfo.new(0.42, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0.06), v578):Play();
                local u579 = v;

                for _, v2 in {
                    v.Art.CardFrame,
                    v.Art.CardAccent,
                    v.Art.BackFrame,
                    v.Art.BackAccent
                } do
                    TweenService:Create(v2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.15), {
                        ImageTransparency = 1
                    }):Play();
                end;

                TweenService:Create(u579.Art.Fill, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.15), {
                    BackgroundTransparency = 1
                }):Play();
                task.delay(0.2, function() -- Line: 2052
                    -- upvalues: u579 (copy), u573 (copy)
                    u579.Face.Visible = false;
                    u573:ClearFx(u579);
                end);
            end;
        end;
    end;

    v577.Highlight.Visible = true;
    v577.Highlight.Glow.ImageTransparency = 0.05;
    local v580 = u573:PrepareRow(Id, u576);
    local Kind = u575.Kind;
    local v581 = u11[Kind] or 0.7;

    if Kind == "Legendary" then
        u573:TakeLegendary(v577, u575, Token, v580, v581);
    elseif Kind == "Bargain" then
        u573:TakeBargain(v577, u575, Token, v580, v581);
    elseif Kind == "Relic" then
        u573:TakeRelic(v577, u575, Token, v580, v581);
    elseif Kind == "Rare" then
        u573:TakeRare(v577, u575, Token, v580, v581);
    else
        u573:TakeCommon(v577, u575, Token, v580, v581);
    end;

    u573:Cue(Token, "BoonSatchelLand", v581);
    task.delay(v581, function() -- Line: 2076
        -- upvalues: u573 (copy), Token (copy), Id (copy), u576 (copy), u575 (copy)
        if u573.Token ~= Token then
            return;
        end;

        u573:LandRow(Token, Id, u576, u575);
    end);
    task.delay(math.max(2, v581 + 0.85), function() -- Line: 2080
        -- upvalues: u573 (copy), Token (copy)
        if u573.Token ~= Token then
            return;
        end;

        u573.Picking = false;
        u573.NewId = nil;

        if u573.CloseAfterPick then
            u573.CloseAfterPick = false;
            u573:Close(Token);

            return;
        end;

        if u573.Draft then
            u573:Deal(u573.Draft, false);

            return;
        end;

        u573:Close(Token);
    end);
end;

function u32.Reroll(p582) -- Line: 2095
    if p582.BurnMode then
        p582:SetBurnMode(false);
    end;

    local Shown = p582.Shown;

    if not (Shown and (Shown.Rerolls > 0 and p582:Choosable())) then
        p582.Fx:Play("Denied");

        return;
    end;

    if not Shown.Keep or p582.KeepMode then
        p582:SendReroll(nil);

        return;
    end;

    p582.KeepMode = true;
    p582.Stage.Header.Title.Text = "Keep one card";
    p582:Style();
    p582:StyleReroll();
end;

function u32.SendReroll(u583, u584) -- Line: 2114
    local Shown = u583.Shown;

    if u584 then
        u584 = Shown.Cards[u584];
    end;

    u583.KeepMode = false;
    u583.Stage.Header.Title.Text = "Choose a Boon";
    local v585;

    if u584 then
        v585 = u584.Boon.Id or nil;
    else
        v585 = nil;
    end;

    u583.KeptId = v585;
    u583.Rerolling = true;
    u583:Style();
    u583:StyleReroll();
    task.spawn(function() -- Line: 2123
        -- upvalues: u583 (copy), u584 (copy), Shown (copy)
        local v586 = u583:Request("RerollBoon", u584 and {
            Draft = Shown.Id,
            Keep = u584.Index
        } or Shown.Id);
        u583.Rerolling = false;

        if not v586 then
            u583.KeptId = nil;
            u583.Fx:Play("Denied");
            u583:Style();
            u583:StyleReroll();
        end;
    end);
end;

function u32.BuildSeats(p587, p588) -- Line: 2135
    -- upvalues: Storage (copy), LocalPlayer (copy), u1 (copy), Players (copy), u4 (copy)
    for _, v in p587.Seats do
        v:Destroy();
    end;

    p587.Seats = {};

    for i, v in p588 do
        local v589 = Storage.UI.BargainSeatTemplate:Clone();
        v589.Name = v;
        v589.LayoutOrder = i;
        v589.Info.NameLabel.Text = v;
        v589.Info.NameLabel.TextColor3 = v == LocalPlayer.Name and u1.Self or u1.Text;
        local v590 = Players:FindFirstChild(v);

        if v590 and p587.Ui.DressSeal then
            p587.Ui:DressSeal(v589.Info.Seal, v590);
        end;

        local Art = v589.Mini.Art;
        Art.BackFrame.Image = "rbxassetid://79310775982089";
        Art.BackFrame.ImageColor3 = u4.Common.FrameTint;
        Art.BackAccent.Image = "rbxassetid://127466611555676";
        Art.BackAccent.ImageColor3 = Color3.fromRGB(240, 205, 120);
        v589.Mini.Glow.ImageColor3 = u4.Rare.Glow;
        p587:StyleSeat(v589, "Drafting");
        v589.Parent = p587.Stage.Party;
        p587.Seats[v] = v589;
    end;
end;

function u32.StyleSeat(p591, p592, p593, p594) -- Line: 2162
    -- upvalues: u1 (copy), BoonData (copy), u4 (copy), TweenService (copy)
    local Status = p592.Info.Status;
    local Art = p592.Mini.Art;

    if p593 ~= "Drafting" then
        if p593 == "Chosen" then
            local v595 = BoonData.Get(p594);
            local v596;

            if v595 then
                if v595.Bargain then
                    v596 = u4.Bargain;
                else
                    v596 = u4[v595.Rarity] or u4.Common;
                end;
            else
                v596 = u4.Common;
            end;

            Status.Glyph.Image = "rbxassetid://128472852732179";
            Status.Glyph.ImageColor3 = v596.Name;
            Status.Glyph.Visible = true;
            Status.Label.Text = v595 and string.upper(v595.Name) or "CHOSEN";
            Status.Label.TextColor3 = v596.Name;
            Art.CardFrame.Image = v596.Frame;
            Art.CardFrame.ImageColor3 = v596.FrameTint;
            Art.CardAccent.Image = v596.Accent;
            Art.CardAccent.ImageColor3 = v596.AccentTint;
            Art.Fill.UIGradient.Color = v596.Fill;
            Art.BackFrame.ImageTransparency = 0;
            Art.BackAccent.ImageTransparency = 0;
            Art.Fill.BackgroundTransparency = 0;
            local v597 = {
                Size = UDim2.fromScale(0, 1)
            };
            TweenService:Create(Art, TweenInfo.new(0.16, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v597):Play();
            task.delay(0.16, function() -- Line: 2195
                -- upvalues: Art (copy), TweenService (ref)
                Art.CardFrame.Visible = true;
                Art.CardAccent.Visible = true;
                Art.BackFrame.Visible = false;
                Art.BackAccent.Visible = false;
                local v598 = {
                    Size = UDim2.fromScale(1, 1)
                };
                TweenService:Create(Art, TweenInfo.new(0.2, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v598):Play();
            end);
            local Pop = p592.Mini.Pop;
            Pop.Scale = 1.25;
            TweenService:Create(Pop, TweenInfo.new(0.32, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 1
            }):Play();
            local Glow = p592.Mini.Glow;
            Glow.ImageColor3 = v596.Glow;
            Glow.ImageTransparency = 0.2;
            TweenService:Create(Glow, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 1
            }):Play();
        end;

        return;
    end;

    Status.Glyph.Image = "rbxassetid://98429360852098";
    Status.Glyph.ImageColor3 = u1.Muted;
    Status.Glyph.Visible = true;
    Status.Label.Text = "DRAFTING";
    Status.Label.TextColor3 = u1.Muted;
    Art.CardFrame.Visible = false;
    Art.CardAccent.Visible = false;
    Art.BackFrame.Visible = true;
    Art.BackAccent.Visible = true;
    Art.BackFrame.ImageTransparency = 0.6;
    Art.BackAccent.ImageTransparency = 0.6;
    Art.Fill.BackgroundTransparency = 0.5;
end;

function u32.RefreshCount(p599) -- Line: 2212
    local Holding = p599.Holding;

    if not Holding then
        return;
    end;

    local v600 = 0;

    for _ in Holding.Chosen do
        v600 = v600 + 1;
    end;

    p599.Stage.Timer.Tab.Caption.Text = `{v600} OF {#Holding.Names} CHOSEN`;
end;

function u32.SetArc(p601, p602, p603) -- Line: 2222
    -- upvalues: u1 (copy)
    local Dial = p601.Stage.Timer.Dial;

    if p601.Ui.Wilds then
        p601.Ui.Wilds:SetArc(Dial, p602, p603);
    end;

    local v604 = p603 and u1.Urgent or u1.Gold;
    Dial.Arc.Right.Ring.UIStroke.Color = v604;
    Dial.Arc.Left.Ring.UIStroke.Color = v604;
end;

function u32.ShowParty(u605) -- Line: 2232
    -- upvalues: RunService (copy)
    local Holding = u605.Holding;
    local v606;

    if Holding == nil then
        v606 = false;
    else
        v606 = #Holding.Names > 1;
    end;

    u605.Stage.Party.Visible = v606;
    local v607;

    if Holding == nil then
        v607 = false;
    else
        v607 = Holding.Limit > 0;
    end;

    u605.Stage.Timer.Visible = v607;

    if not Holding then
        return;
    end;

    u605:BuildSeats(Holding.Names);

    for i, v in Holding.Chosen do
        local v608 = u605.Seats[i];

        if v608 then
            u605:StyleSeat(v608, "Chosen", v);
        end;
    end;

    u605:RefreshCount();

    if u605.TimerConnection then
        u605.TimerConnection:Disconnect();
        u605.TimerConnection = nil;
    end;

    if Holding.Limit <= 0 then
        return;
    end;

    local Dial = u605.Stage.Timer.Dial;
    local Limit = Holding.Limit;
    local u609 = -1;
    u605.TimerConnection = RunService.Heartbeat:Connect(function() -- Line: 2254
        -- upvalues: u605 (copy), Holding (copy), Limit (copy), u609 (ref), Dial (copy)
        if u605.Holding ~= Holding or not u605.IsOpen then
            u605.TimerConnection:Disconnect();
            u605.TimerConnection = nil;

            return;
        end;

        local v610 = Limit - (os.clock() - Holding.Start);
        local math_max_ret = math.max(v610, 0);
        local math_ceil_ret = math.ceil(math_max_ret);

        if math_ceil_ret ~= u609 then
            if u609 ~= -1 and (math_ceil_ret <= 5 and math_ceil_ret > 0) then
                u605.Fx:Play("TurnTick");
            end;

            u609 = math_ceil_ret;
        end;

        Dial.Value.Text = math_ceil_ret;
        u605:SetArc(math_max_ret / Limit, math_ceil_ret <= 5);
    end);
end;

function u32.HideHud(p611) -- Line: 2273
    -- upvalues: u9 (copy)
    local UI = p611.Ui.MainUI.UI;
    p611.HiddenHud = {};

    for _, v in u9 do
        local v612 = UI:FindFirstChild(v);

        if v612 and v612.Visible then
            v612.Visible = false;
            p611.HiddenHud[v] = true;
        end;
    end;
end;

function u32.RestoreHud(p613) -- Line: 2285
    local HiddenHud = p613.HiddenHud;
    p613.HiddenHud = nil;

    if not HiddenHud then
        return;
    end;

    local PlayerClient = p613.Ui.PlayerClient;
    local v614;

    if PlayerClient == nil then
        v614 = false;
    else
        v614 = PlayerClient.State == "Game";
    end;

    for i in HiddenHud do
        local v615 = p613.Ui.MainUI.UI:FindFirstChild(i);

        if v615 and (p613.State ~= "Loading" and (i ~= "Game" or v614)) then
            v615.Visible = true;
        end;
    end;
end;

function u32.Open(p616) -- Line: 2299
    -- upvalues: TweenService (copy)
    if not p616.Draft then
        return;
    end;

    local Bounty = p616.Ui.Bounty;

    if Bounty and (Bounty.Board and Bounty.Board.Visible) then
        pcall(Bounty.CloseBoard, Bounty);
    end;

    p616.CloseAfterPick = false;
    p616.IsOpen = true;
    p616.CanPick = true;
    p616:Scale();
    p616:UpdateBadge();
    p616:HideHud();
    local Root = p616.Root;
    Root.Visible = true;
    p616:SetMouseFree(true);
    Root.Veil.BackgroundTransparency = 1;
    Root.Vignette.ImageTransparency = 1;
    p616.Stage.Glow.ImageTransparency = 1;
    TweenService:Create(Root.Veil, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 0.1
    }):Play();
    TweenService:Create(Root.Vignette, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 0.05
    }):Play();
    TweenService:Create(p616.Stage.Glow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 0.8
    }):Play();

    if p616.Ui.Wilds then
        p616.Ui.Wilds:Fade(p616.Stage.Header, 0.45, 0.1, -12);
    end;

    p616.Satchel.Position = UDim2.fromOffset(-460, 110);
    local Satchel = p616.Satchel;
    local v617 = {
        Position = UDim2.fromOffset(70, 110)
    };
    TweenService:Create(Satchel, TweenInfo.new(0.5, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v617):Play();
    p616.Fx:Play("Tick");
    p616:ShowParty();
    p616:Deal(p616.Draft, false);
end;

function u32.PyreParts(p618) -- Line: 2330
    local Pyre = p618.Satchel:FindFirstChild("Pyre");
    local v619;

    if Pyre then
        v619 = Pyre:FindFirstChild("Button");
    else
        v619 = Pyre;
    end;

    return Pyre, v619;
end;

function u32.StylePyre(p620) -- Line: 2335
    -- upvalues: Color3_fromRGB_ret3 (copy), u1 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret6 (copy), TweenService (copy)
    local v621, v622 = p620:PyreParts();

    if not (v621 and v622) then
        return;
    end;

    local v623 = p620.Burns or 0;
    local v624 = p620.BurnedCount or 0;
    v621.Visible = v623 > 0 and true or v624 > 0;

    if not v621.Visible then
        return;
    end;

    local v625 = p620.BurnMode == true;
    local v626;

    if v623 > 0 then
        v626 = p620.CanPick and not p620.Picking and (not p620.Rerolling and p620.Revealed) and p620.Chosen == nil;
    else
        v626 = false;
    end;

    v622:SetAttribute("Disabled", not (v626 or v625));
    v622.Row.Title.Text = v625 and "CANCEL" or (v623 > 0 and "BURN" or "SPENT");
    v622.Row.Title.TextColor3 = v625 and Color3_fromRGB_ret3 or (v623 > 0 and u1.Text or u1.Muted);
    v622.Frame.ImageColor3 = v625 and Color3_fromRGB_ret or (v623 > 0 and u1.Frame or u1.Muted);
    v622.Socket.Icon.ImageColor3 = v623 > 0 and (v625 and Color3_fromRGB_ret3 or Color3_fromRGB_ret) or Color3_fromRGB_ret6;
    local v627 = {
        ImageTransparency = v625 and 0.3 or (v623 > 0 and 0.8 or 1)
    };
    TweenService:Create(v622.Glow, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v627):Play();
    local v628 = v622.Pips:FindFirstChildOfClass("UIListLayout");

    if v628 then
        v628.Padding = UDim.new(0, v623 + v624 > 4 and -2 or 2);
    end;

    for i = 1, 5 do
        local v629 = v622.Pips:FindFirstChild("Pip" .. i);
        local v630;

        if v629 then
            v629.Visible = i <= v623 + v624;
            v629.ImageColor3 = i <= v623 and Color3_fromRGB_ret or Color3_fromRGB_ret6;
            v630 = i;
        else
            v630 = i;
        end;
    end;
end;

function u32.TogglePyre(p631) -- Line: 2363
    if p631.BurnMode then
        p631:SetBurnMode(false);

        return;
    end;

    if (p631.Burns or 0) <= 0 or not p631:Choosable() then
        p631.Fx:Play("Denied");

        return;
    end;

    p631:SetBurnMode(true);
end;

function u32.SetBurnMode(p632, p633) -- Line: 2375
    p632.BurnMode = p633;

    if p633 then
        p632.KeepMode = false;
        p632.Fx:Play("BoonBurnKindle");
        p632:Smoulder(p632.Token);
    end;

    p632.Stage.Header.Title.Text = p633 and "Burn a Boon" or "Choose a Boon";
    p632:Style();
    p632:StyleReroll();
end;

function u32.Smoulder(u634, u635) -- Line: 2387
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), TweenService (copy)
    task.spawn(function() -- Line: 2388
        -- upvalues: u634 (copy), u635 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret3 (ref), TweenService (ref)
        while u634.BurnMode and (u634.Token == u635 and u634.IsOpen) do
            for i, v in u634.Cards do
                if u634.Shown and u634.Shown.Cards[i] and (v.Visible and v.Parent == u634.Stage.Cards) then
                    local v636 = u634.Hovered == i;

                    if v636 or math.random() < 0.3 then
                        local v637 = 24 + math.random() * 282;
                        local v638 = v636 and 18 or 13;
                        local u639 = u634:Sprite(math.random() < 0.75 and "Ember" or "Mote", v.FxFront, Vector2.new(v638, v638), Vector2.new(v637, 508), math.random() < 0.6 and Color3_fromRGB_ret or Color3_fromRGB_ret3);
                        local v640 = 0.8 + math.random() * 0.7;
                        local v641 = {
                            ImageTransparency = 1,
                            Position = UDim2.fromOffset(v637 + (math.random() - 0.5) * 30, 458 - math.random() * (v636 and 170 or 80)),
                            Size = UDim2.fromOffset(5, 5)
                        };
                        TweenService:Create(u639, TweenInfo.new(v640, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v641):Play();
                        task.delay(v640, function() -- Line: 2404
                            -- upvalues: u639 (copy)
                            u639:Destroy();
                        end);
                    end;
                end;
            end;

            task.wait(0.09);
        end;
    end);
end;

function u32.Kindle(u642, u643, u644, u645) -- Line: 2415
    -- upvalues: TweenService (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    local v646, u647 = u642:PyreParts();

    if not (v646 and u647) then
        return;
    end;

    local v648 = v646:GetAttribute("Home") or v646.Position;
    v646:SetAttribute("Home", v648);

    if u643 == 0 then
        v646.Position = v648 - UDim2.fromOffset(0, 26);
        TweenService:Create(v646, TweenInfo.new(0.55, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0.45), {
            Position = v648
        }):Play();
    end;

    task.delay(0.6, function() -- Line: 2424
        -- upvalues: u642 (copy), u645 (copy), u647 (copy), Color3_fromRGB_ret (ref), TweenService (ref), u643 (copy), u644 (copy), Color3_fromRGB_ret3 (ref)
        if u642.Token ~= u645 then
            return;
        end;

        u642.Fx:Play("BoonBurnKindle");
        local u649 = {
            FxFront = u642.Stage.FxTop
        };
        local Socket = u647.Socket;
        local v650 = u642:ToStage(Socket.AbsolutePosition + Socket.AbsoluteSize / 2);
        u642:Ring(u649, u645, 0, Color3_fromRGB_ret, 0.7, v650);
        u642:Burst(u649, u645, 0, 10, "Ember", 18, 20, 90, Color3_fromRGB_ret, v650);
        u647.Glow.ImageTransparency = 0.05;
        TweenService:Create(u647.Glow, TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.15), {
            ImageTransparency = 0.8
        }):Play();

        for i = u643 + 1, math.min(u644, 5) do
            local u651 = u647.Pips:FindFirstChild("Pip" .. i);
            local v652;

            if u651 then
                task.delay((i - u643 - 1) * 0.16, function() -- Line: 2437
                    -- upvalues: u642 (ref), u645 (ref), u651 (copy), TweenService (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret (ref), u649 (copy)
                    if u642.Token ~= u645 then
                        return;
                    end;

                    local v653 = u651:FindFirstChild("Pop") or Instance.new("UIScale");
                    v653.Name = "Pop";
                    v653.Parent = u651;
                    v653.Scale = 1.9;
                    TweenService:Create(v653, TweenInfo.new(0.35, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
                        Scale = 1
                    }):Play();
                    u651.ImageColor3 = Color3_fromRGB_ret3;
                    local v654 = {
                        ImageColor3 = Color3_fromRGB_ret
                    };
                    TweenService:Create(u651, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v654):Play();
                    u642:Burst(u649, u645, 0, 6, "Ember", 14, 10, 50, Color3_fromRGB_ret3, u642:ToStage(u651.AbsolutePosition + u651.AbsoluteSize / 2));
                end);
                v652 = i;
            else
                v652 = i;
            end;
        end;
    end);
end;

function u32.PyreIdle(u655, p656) -- Line: 2453
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), TweenService (copy)
    u655:Loop(p656, nil, nil, 0.5, function() -- Line: 2454
        -- upvalues: u655 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret3 (ref), TweenService (ref)
        local v657, v658 = u655:PyreParts();

        if not (v657 and (v658 and (v657.Visible and (u655.Burns or 0) > 0))) then
            return;
        end;

        local Socket = v658.Socket;
        local v659 = u655:ToStage(Socket.AbsolutePosition + Socket.AbsoluteSize / 2);
        local BurnMode = u655.BurnMode;
        local v660 = BurnMode and 16 or 11;
        local u661 = u655:Sprite("Ember", u655.Stage.FxTop, Vector2.new(v660, v660), v659 + Vector2.new((math.random() - 0.5) * 14, -8), math.random() < 0.6 and Color3_fromRGB_ret or Color3_fromRGB_ret3);
        u661.ImageTransparency = 0.2;
        local v662 = 0.9 + math.random() * 0.8;
        local v663 = {
            ImageTransparency = 1,
            Position = UDim2.fromOffset(v659.X + (math.random() - 0.5) * 30, v659.Y - 44 - math.random() * (BurnMode and 70 or 36)),
            Size = UDim2.fromOffset(4, 4)
        };
        TweenService:Create(u661, TweenInfo.new(v662, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v663):Play();
        task.delay(v662, function() -- Line: 2469
            -- upvalues: u661 (copy)
            u661:Destroy();
        end);
    end);
end;

function u32.BurnCard(u664, u665) -- Line: 2475
    local Shown = u664.Shown;
    local u666;

    if Shown then
        u666 = Shown.Cards[u665];
    else
        u666 = Shown;
    end;

    if not u666 or (u664.Burns or 0) <= 0 then
        u664.Fx:Play("Denied");

        return;
    end;

    u664.Picking = true;
    u664.BurnMode = false;
    u664.Hovered = nil;
    u664.Stage.Header.Title.Text = "Choose a Boon";
    u664:Style();
    u664:StyleReroll();
    local Burns = u664.Burns;
    task.spawn(function() -- Line: 2489
        -- upvalues: u664 (copy), Shown (copy), u666 (copy), Burns (copy), u665 (copy)
        if u664:Request("BurnBoon", {
            Draft = Shown.Id,
            Card = u666.Index
        }) then
            if u664.Burns == Burns then
                u664.Burns = math.max(Burns - 1, 0);
                u664.BurnedCount = (u664.BurnedCount or 0) + 1;
            end;

            u664.SeenBurns = u664.Burns;
            u664:Burned(u665, u666, Shown);

            return;
        end;

        u664.Picking = false;
        u664.Fx:Play("Denied");
        u664:Style();
        u664:StyleReroll();
    end);
end;

function u32.Rising(p667, p668, p669, p670, p671, p672, p673, p674, p675, p676, p677) -- Line: 2507
    -- upvalues: TweenService (copy)
    local u678 = p667:Sprite(p668, p667.Stage.FxTop, Vector2.new(p669, p669), p670, p671);

    if p677 then
        u678.ImageRectSize = Vector2.new(8, 8);
        u678.ImageRectOffset = Vector2.new(8 * p677, 0);
    end;

    u678.ImageTransparency = 1 - p672;
    u678.Rotation = math.random(0, 360);
    local v679 = {
        ImageTransparency = 1,
        Position = UDim2.fromOffset(p670.X + p674, p670.Y - p673),
        Rotation = u678.Rotation + math.random(-160, 160)
    };
    TweenService:Create(u678, TweenInfo.new(p675, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v679):Play();

    if p676 then
        TweenService:Create(u678, TweenInfo.new(p675 * 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageColor3 = p676
        }):Play();
    end;

    task.delay(p675, function() -- Line: 2523
        -- upvalues: u678 (copy)
        u678:Destroy();
    end);

    return u678;
end;

function u32.AshSmoke(p680, p681, p682) -- Line: 2529
    -- upvalues: Color3_fromRGB_ret5 (copy), TweenService (copy)
    local u683 = p680:Sprite("Smoke", p680.Stage.FxTop, Vector2.new(70 * p682, 57 * p682), p681, math.random() < 0.6 and Color3.fromRGB(58, 44, 38) or Color3_fromRGB_ret5);
    u683.ImageTransparency = 0.5;
    local v684 = 1.2 + math.random() * 0.9;
    local v685 = {
        ImageTransparency = 1,
        Position = UDim2.fromOffset(p681.X + (math.random() - 0.5) * 80, p681.Y - 120 - math.random() * 140),
        Size = UDim2.fromOffset(160 * p682, 130 * p682)
    };
    TweenService:Create(u683, TweenInfo.new(v684, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v685):Play();
    task.delay(v684, function() -- Line: 2538
        -- upvalues: u683 (copy)
        u683:Destroy();
    end);
end;

function u32.Burned(u686, u687, p688, u689) -- Line: 2543
    -- upvalues: Storage (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), u1 (copy), TweenService (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret2 (copy)
    local Token = u686.Token;
    local Stage = u686.Stage;
    local FxTop = Stage.FxTop;
    local Root = u686.Root;
    local u690 = u686.Cards[u687];
    local Art = u690.Art;
    local Cinder = Stage.Cards.Cinder;
    local UIGradient = Cinder.UIGradient;
    local Char = Cinder.Char;
    local BoonFx = Storage.UI.BoonFx;
    u686.Revealed = false;
    u686:Style();
    u686:StyleReroll();
    local Header = Stage.Header;
    Header.Eyebrow.Label.Text = "BURNED";
    Header.Title.Text = p688.Boon.Name;
    Header.Title.TextColor3 = Color3_fromRGB_ret3;
    local Title = Header.Title;
    local v691 = {
        TextColor3 = Color3_fromRGB_ret4:Lerp(u1.Text, 0.4)
    };
    TweenService:Create(Title, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.2), v691):Play();
    u686:ClearFx(u690);
    u690.Take.Visible = false;
    u690.Highlight.Visible = true;
    u690.Highlight.Glow.ImageColor3 = Color3_fromRGB_ret;
    u690.Highlight.Glow.ImageTransparency = 0.15;
    TweenService:Create(u690.Highlight.Glow, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.25), {
        ImageTransparency = 1
    }):Play();
    TweenService:Create(u690, TweenInfo.new(0.2, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
        Rotation = 0
    }):Play();
    TweenService:Create(u690.Pop, TweenInfo.new(0.2, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
        Scale = 1
    }):Play();

    for i, v in u686.Cards do
        if i ~= u687 and v.Visible then
            local Attribute = v:GetAttribute("Home");
            local v692 = {
                Position = Attribute + UDim2.fromOffset(i < u687 and -14 or 14, 4)
            };
            TweenService:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v692):Play();
            TweenService:Create(v, TweenInfo.new(0.6, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 1.55), {
                Position = Attribute
            }):Play();
        end;
    end;

    u686:Cue(Token, "BoonBurnIgnite", 0.2);
    u686:Cue(Token, "BoonBurnRoar", 0.34);
    u686:Cue(Token, "BoonBurnCrumble", 1.68);
    local Pulse = Root.Pulse;
    Pulse.ImageColor3 = Color3.fromRGB(196, 82, 22);
    Pulse.ImageTransparency = 1;
    TweenService:Create(Pulse, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.15), {
        ImageTransparency = 0.8
    }):Play();
    TweenService:Create(Pulse, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 1.72), {
        ImageTransparency = 1
    }):Play();
    local Attribute = u690:GetAttribute("Home");
    local Vector2_new_ret3 = Vector2.new(Attribute.X.Offset, Attribute.Y.Offset + 260);
    local u693 = Vector2_new_ret3.Y + 260;
    local u694 = Vector2_new_ret3.Y - 260;
    local u695 = {};
    local u696 = {};

    local function scorch(p697, p698, p699) -- Line: 2592
        -- upvalues: u695 (copy), u696 (copy), TweenService (ref)
        u695[p697] = u695[p697] or {};
        u695[p697][p698] = p697[p698];
        local v700 = TweenService:Create(p697, TweenInfo.new(1.19, Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0.22), {
            [p698] = p699
        });
        v700:Play();
        table.insert(u696, v700);
    end;

    scorch(Art.CardFrame, "ImageColor3", Art.CardFrame.ImageColor3:Lerp(Color3_fromRGB_ret7, 0.85));
    scorch(Art.CardAccent, "ImageColor3", Art.CardAccent.ImageColor3:Lerp(Color3_fromRGB_ret7, 0.85));
    scorch(Art.Fill, "BackgroundColor3", Color3.fromRGB(96, 60, 42));

    for _, descendant in u690.Face:GetDescendants() do
        if descendant:IsA("TextLabel") then
            scorch(descendant, "TextColor3", descendant.TextColor3:Lerp(Color3_fromRGB_ret7, 0.7));
        elseif descendant:IsA("ImageLabel") then
            scorch(descendant, "ImageColor3", descendant.ImageColor3:Lerp(Color3_fromRGB_ret7, 0.75));
        end;
    end;

    local function restore() -- Line: 2607
        -- upvalues: u696 (copy), u695 (copy)
        for _, v in u696 do
            v:Cancel();
        end;

        for i, v in u695 do
            local v701 = i;

            for i2, v2 in v do
                v701[i2] = v2;
            end;
        end;
    end;

    local os_clock_ret = os.clock();
    u686:Drive(Token, 1.6199999999999999, function(p702) -- Line: 2618
        -- upvalues: os_clock_ret (copy), Art (copy)
        local v703 = os.clock() - os_clock_ret;
        local v704 = 0.5 + 1.8 * p702;
        Art.Position = UDim2.new(0.5, math.sin(v703 * 47) * v704, 0.5, math.cos(v703 * 39) * v704 * 0.5);
        Art.Rotation = math.sin(v703 * 31) * v704 * 0.3;
    end);
    task.delay(0.2, function() -- Line: 2624
        -- upvalues: u686 (copy), Token (copy), Vector2_new_ret3 (copy), u693 (copy), Color3_fromRGB_ret (ref), TweenService (ref), FxTop (copy), Color3_fromRGB_ret3 (ref)
        if u686.Token ~= Token then
            return;
        end;

        local Vector2_new_ret4 = Vector2.new(Vector2_new_ret3.X, u693 - 6);
        local u705 = u686:GlowSprite(0, Vector2_new_ret4, Color3_fromRGB_ret);
        u705.ImageTransparency = 0.1;
        local v706 = {
            ImageTransparency = 0.4,
            Size = UDim2.fromOffset(300, 170)
        };
        TweenService:Create(u705, TweenInfo.new(0.25, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v706):Play();
        TweenService:Create(u705, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.25), {
            ImageTransparency = 1
        }):Play();
        task.delay(0.75, function() -- Line: 2631
            -- upvalues: u705 (copy)
            u705:Destroy();
        end);
        local v707 = {
            FxFront = FxTop
        };
        u686:Burst(v707, Token, 0, 14, "Spark", 26, 30, 150, Color3_fromRGB_ret3, Vector2_new_ret4);
        u686:Burst(v707, Token, 0.02, 10, "Ember", 18, 20, 120, Color3_fromRGB_ret, Vector2_new_ret4);
    end);
    task.delay(0.22, function() -- Line: 2638
        -- upvalues: u686 (copy), Token (copy), restore (copy), Cinder (copy), Vector2_new_ret3 (copy), UIGradient (copy), u690 (copy), TweenService (ref), Char (copy), BoonFx (copy), FxTop (copy), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret3 (ref), u693 (copy), u694 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret4 (ref), Stage (copy), Art (copy)
        if u686.Token ~= Token then
            restore();

            return;
        end;

        Cinder.Position = UDim2.fromOffset(Vector2_new_ret3.X, Vector2_new_ret3.Y);
        UIGradient.Offset = Vector2.new(0, 0.5);
        Cinder.GroupTransparency = 0;
        Cinder.Visible = true;
        u690.Parent = Cinder;
        local UDim2_fromOffset_ret = UDim2.fromOffset(Cinder.Size.X.Offset / 2, Cinder.Size.Y.Offset / 2 - 260);
        TweenService:Create(u690, TweenInfo.new(0), {
            Rotation = 0,
            Position = UDim2_fromOffset_ret
        }):Play();
        u690.Position = UDim2_fromOffset_ret;
        u690.Rotation = 0;
        Char.Visible = true;
        Char.ImageTransparency = 0;
        local u708 = BoonFx.BurnGlow:Clone();
        u708.AnchorPoint = Vector2.new(0.5, 0);
        u708.Size = UDim2.fromOffset(330, 90);
        u708.ImageRectSize = Vector2.new(110, 30);
        u708.ImageColor3 = Color3.fromRGB(255, 160, 70);
        u708.ZIndex = FxTop.ZIndex;
        u708.Parent = FxTop;
        local u709 = u686:GlowSprite(0, Vector2_new_ret3, Color3_fromRGB_ret2);
        u709.Size = UDim2.fromOffset(440, 130);
        u709.ImageTransparency = 0.5;
        local u710 = {};

        for i = 1, 8 do
            local v711 = BoonFx.Flame:Clone();
            v711.AnchorPoint = Vector2.new(0.5, 1);
            v711.ImageRectSize = Vector2.new(14, 24);
            v711.ImageColor3 = Color3_fromRGB_ret2;
            v711.ImageTransparency = 1;
            v711.ZIndex = FxTop.ZIndex;
            v711.Parent = FxTop;
            local v712 = v711:Clone();
            v712.ImageColor3 = Color3_fromRGB_ret3;
            v712.Parent = FxTop;
            local v713 = (i - 0.5) / 8 + (math.random() - 0.5) * 0.06;
            local v714 = {
                Outer = v711,
                Core = v712,
                Fraction = v713,
                Scale = i % 3 == 0 and 4 or 3,
                Phase = math.random() * 4,
                Delay = math.abs(v713 - 0.5) * 0.45,
                Sway = 2 + math.random() * 5
            };
            table.insert(u710, v714);
            local _ = i;
        end;

        local os_clock_ret2 = os.clock();
        local u715 = 0;
        local u716 = 0;
        local u717 = 0;
        local u718 = 0;
        u686:Drive(Token, 1.4, function(p719) -- Line: 2689
            -- upvalues: os_clock_ret2 (copy), u693 (ref), u694 (ref), Vector2_new_ret3 (ref), Cinder (ref), UIGradient (ref), Char (ref), u708 (copy), u709 (copy), u710 (copy), u715 (ref), u686 (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret3 (ref), u716 (ref), u717 (ref), Color3_fromRGB_ret4 (ref), u718 (ref), TweenService (ref), u690 (ref), Stage (ref), restore (ref), Art (ref), FxTop (ref), Token (ref)
            local v720 = os.clock() - os_clock_ret2;
            local v721 = u693 + 4 - (u693 - u694 + 16) * p719 ^ 1.25;
            local v722 = v721 - (Vector2_new_ret3.Y - Cinder.Size.Y.Offset / 2);
            UIGradient.Offset = Vector2.new(0, v722 / Cinder.Size.Y.Offset - 0.5);
            local v723 = math.sin(v720 * 2.3) * 60 + 65;
            local math_floor_ret = math.floor(v723);
            Char.ImageRectOffset = Vector2.new(math_floor_ret, 0);
            u708.ImageRectOffset = Vector2.new(math_floor_ret, 0);
            Char.Position = UDim2.fromOffset(Cinder.Size.X.Offset / 2, v722 - 63);
            u708.Position = UDim2.fromOffset(Vector2_new_ret3.X, v721 - 63);
            local math_clamp_ret = math.clamp((v721 - (u694 - 12)) / 80, 0, 1);
            Char.ImageTransparency = 1 - math_clamp_ret;
            u708.ImageTransparency = math.random() * 0.12 + (1 - math_clamp_ret) * 0.6;
            u709.Position = UDim2.fromOffset(Vector2_new_ret3.X, v721 - 8);
            u709.ImageTransparency = 0.42 + math.random() * 0.12 + (1 - math_clamp_ret) * 0.45;

            for _, v in u710 do
                local math_clamp_ret2 = math.clamp((v720 - v.Delay) / 0.18, 0, 1);
                local v724 = v.Scale * (math_clamp_ret2 * 0.55 + 0.45) * (math_clamp_ret * 0.65 + 0.35);
                local math_sin_ret = math.sin(v720 * 9 + v.Phase * 3);
                local v725 = math.abs(math_sin_ret) * 0.3 + 0.85;
                local v726 = math.floor(v720 * 12 + v.Phase) % 4;
                local v727 = Vector2_new_ret3.X - 150 + v.Fraction * 300 + math.sin(v720 * 3 + v.Phase) * v.Sway;
                v.Outer.ImageRectOffset = Vector2.new(v726 * 14, 0);
                v.Core.ImageRectOffset = v.Outer.ImageRectOffset;
                v.Outer.Size = UDim2.fromOffset(14 * v724, 24 * v724 * v725);
                v.Outer.Position = UDim2.fromOffset(v727, v721 + 8);
                v.Outer.ImageTransparency = 1 - math_clamp_ret2 * 0.95;
                v.Core.Size = UDim2.fromOffset(14 * v724 * 0.55, 24 * v724 * v725 * 0.5);
                v.Core.Position = UDim2.fromOffset(v727, v721 + 6);
                v.Core.ImageTransparency = 1 - math_clamp_ret2;
            end;

            local os_clock_ret3 = os.clock();

            if os_clock_ret3 - u715 > 0.018 then
                u715 = os_clock_ret3;
                local Vector2_new_ret4 = Vector2.new(Vector2_new_ret3.X - 160 + math.random() * 320, v721 - math.random() * 8);
                u686:Rising("Ember", 10 + math.random() * 10, Vector2_new_ret4, math.random() < 0.55 and Color3_fromRGB_ret or Color3_fromRGB_ret3, 1, 80 + math.random() * 150, (math.random() - 0.5) * 80, 0.7 + math.random() * 0.7);
            end;

            if os_clock_ret3 - u716 > 0.11 then
                u716 = os_clock_ret3;
                local Vector2_new_ret4 = Vector2.new(Vector2_new_ret3.X - 150 + math.random() * 300, v721);
                u686:Rising("Spark", 18 + math.random() * 8, Vector2_new_ret4, Color3_fromRGB_ret3, 1, 30 + math.random() * 60, (math.random() - 0.5) * 120, 0.35);
            end;

            if os_clock_ret3 - u717 > 0.04 then
                u717 = os_clock_ret3;
                local Vector2_new_ret4 = Vector2.new(Vector2_new_ret3.X - 150 + math.random() * 300, v721 - 10 - math.random() * 40);
                u686:Rising("Ash", math.random() < 0.5 and 16 or 24, Vector2_new_ret4, Color3_fromRGB_ret, 0.95, 60 + math.random() * 150, (math.random() - 0.5) * 140, 1 + math.random() * 0.8, Color3_fromRGB_ret4, math.random(0, 2));
            end;

            if os_clock_ret3 - u718 > 0.05 then
                u718 = os_clock_ret3;
                u686:AshSmoke(Vector2.new(Vector2_new_ret3.X - 160 + math.random() * 320, v721 - math.random() * 30), 1);
            end;

            if p719 < 1 then
                return;
            end;

            u709:Destroy();
            u708:Destroy();

            for _, v in u710 do
                for _, v2 in { v.Outer, v.Core } do
                    local v728 = {
                        ImageTransparency = 1,
                        Size = UDim2.fromOffset(v2.Size.X.Offset * 0.6, v2.Size.Y.Offset * 0.3)
                    };
                    TweenService:Create(v2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v728):Play();
                    task.delay(0.26, function() -- Line: 2745
                        -- upvalues: v2 (copy)
                        v2:Destroy();
                    end);
                end;
            end;

            Char.Visible = false;
            u686:HideCard(u690);
            u690.Parent = Stage.Cards;
            Cinder.Visible = false;
            restore();
            Art.Position = UDim2.fromScale(0.5, 0.5);
            Art.Rotation = 0;
            local Vector2_new_ret4 = Vector2.new(Vector2_new_ret3.X, u694 + 12);
            local u729 = u686:GlowSprite(60, Vector2_new_ret4, Color3_fromRGB_ret);
            u729.ImageTransparency = 0.05;
            local v730 = {
                Size = UDim2.fromOffset(440, 300)
            };
            TweenService:Create(u729, TweenInfo.new(0.2, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v730):Play();
            TweenService:Create(u729, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.15), {
                ImageTransparency = 1
            }):Play();
            task.delay(0.8, function() -- Line: 2762
                -- upvalues: u729 (copy)
                u729:Destroy();
            end);
            local v731 = {
                FxFront = FxTop
            };
            u686:Burst(v731, Token, 0, 16, "Ember", 20, 60, 230, Color3_fromRGB_ret, Vector2_new_ret4);
            u686:Burst(v731, Token, 0.02, 10, "Spark", 28, 40, 170, Color3_fromRGB_ret3, Vector2_new_ret4);

            for i = 1, 26 do
                local v732 = Vector2_new_ret4 + Vector2.new((math.random() - 0.5) * 320, (math.random() - 0.5) * 40);
                u686:Rising("Ash", math.random() < 0.5 and 16 or 24, v732, math.random() < 0.5 and Color3_fromRGB_ret or Color3_fromRGB_ret4, 1, 40 + math.random() * 140, (math.random() - 0.5) * 240, 1.2 + math.random() * 1, Color3_fromRGB_ret4, math.random(0, 2));
                local _ = i;
            end;

            for i = 1, 14 do
                u686:Rising("Ash", 16, Vector2.new(Vector2_new_ret3.X - 150 + math.random() * 300, u694 + math.random() * 260), Color3_fromRGB_ret4, 0.85, -(60 + math.random() * 120), (math.random() - 0.5) * 60, 1.6 + math.random() * 0.9, nil, math.random(0, 2)).ImageColor3 = Color3_fromRGB_ret4:Lerp(Color3_fromRGB_ret, math.random() * 0.4);
                local _ = i;
            end;

            for i = 1, 6 do
                u686:AshSmoke(Vector2_new_ret4 + Vector2.new((math.random() - 0.5) * 200, math.random() * 30), 1.3);
                local _ = i;
            end;

            local os_clock_ret4 = os.clock();
            u686:Drive(Token, 0.22, function(p733) -- Line: 2781
                -- upvalues: os_clock_ret4 (copy), Stage (ref)
                local v734 = os.clock() - os_clock_ret4;
                local v735 = 5 * (1 - p733);
                Stage.Position = UDim2.new(0.5, math.sin(v734 * 90) * v735, 0.5, math.cos(v734 * 77) * v735);

                if p733 >= 1 then
                    Stage.Position = UDim2.fromScale(0.5, 0.5);
                end;
            end);
        end);
    end);
    task.delay(2.07, function() -- Line: 2791
        -- upvalues: u686 (copy), Token (copy), restore (copy), u689 (copy), u687 (copy)
        if u686.Token ~= Token then
            restore();

            return;
        end;

        u686.Picking = false;

        if u686.CloseAfterPick then
            u686.CloseAfterPick = false;
            u686:Close(Token);

            return;
        end;

        local Draft = u686.Draft;

        if not Draft then
            u686:Close(Token);

            return;
        end;

        if Draft.Id == u689.Id then
            u686:Regroup(u687, Draft);

            return;
        end;

        u686:Deal(Draft, true);
    end);
end;

function u32.Regroup(u736, p737, p738) -- Line: 2813
    -- upvalues: u10 (copy), TweenService (copy)
    local Token = u736.Token;
    local Shown = u736.Shown;
    local v739 = Shown.Cards[p737];
    Shown.Cards[p737] = nil;
    local v740 = {};

    for i in u736.Cards do
        local v741 = Shown.Cards[i];

        if v741 then
            if v739 and v741.Index > v739.Index then
                v741.Index = v741.Index - 1;
            end;

            table.insert(v740, i);
        end;
    end;

    if #v740 == 0 or #v740 ~= #p738.Cards then
        u736:Deal(p738, true);

        return;
    end;

    Shown.Rerolls = p738.Rerolls or Shown.Rerolls;
    u736:Header(p738);
    local v742 = u10[#v740] or u10[3];

    for i, v in v740 do
        local v743 = u736.Cards[v];
        local v744 = v742[i];
        local UDim2_fromOffset_ret = UDim2.fromOffset(v744[1], v744[2]);
        v743:SetAttribute("Home", UDim2_fromOffset_ret);
        v743:SetAttribute("Tilt", v744[3]);
        local v745 = {
            Position = UDim2_fromOffset_ret,
            Rotation = v744[3]
        };
        TweenService:Create(v743, TweenInfo.new(0.5, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v745):Play();
    end;

    u736.Fx:Play("CardFlight");
    task.delay(0.45, function() -- Line: 2844
        -- upvalues: u736 (copy), Token (copy)
        if u736.Token ~= Token then
            return;
        end;

        u736.Revealed = true;
        u736:Style();
        u736:StyleReroll();
    end);
end;

function u32.Close(u746, p747) -- Line: 2852
    -- upvalues: TweenService (copy)
    if not u746.IsOpen then
        return;
    end;

    u746:SetMouseFree(false);
    u746.Token = u746.Token + 1;
    local Token = u746.Token;
    u746.IsOpen = false;
    u746.Picking = false;
    u746.Hovered = nil;
    u746.Shown = nil;
    u746.BurnMode = false;
    local Root = u746.Root;
    u746:ResetStage();
    TweenService:Create(Root.Veil, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 1
    }):Play();
    TweenService:Create(Root.Vignette, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 1
    }):Play();
    TweenService:Create(u746.Stage.Glow, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 1
    }):Play();

    for _, v in u746.Cards do
        if v.Visible then
            local v748 = {
                Position = v.Position + UDim2.fromOffset(0, 260)
            };
            TweenService:Create(v, TweenInfo.new(0.4, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v748):Play();
            local v749 = v;

            for _, v2 in {
                v.Art.CardFrame,
                v.Art.CardAccent,
                v.Art.BackFrame,
                v.Art.BackAccent
            } do
                TweenService:Create(v2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    ImageTransparency = 1
                }):Play();
            end;

            TweenService:Create(v749.Art.Fill, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                BackgroundTransparency = 1
            }):Play();
            v749.Face.Visible = false;
            v749.Take.Visible = false;
            v749.Highlight.Visible = false;
        end;
    end;

    local Satchel = u746.Satchel;
    local v750 = {
        Position = UDim2.fromOffset(-460, 110)
    };
    TweenService:Create(Satchel, TweenInfo.new(0.35, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v750):Play();
    task.delay(0.45, function() -- Line: 2880
        -- upvalues: u746 (copy), Token (copy), Root (copy)
        if u746.Token ~= Token then
            return;
        end;

        Root.Visible = false;
        u746.Satchel.Position = UDim2.fromOffset(70, 110);

        for _, v in u746.Cards do
            u746:ClearFx(v);
        end;

        for _, v in u746.Seats do
            v:Destroy();
        end;

        u746.Seats = {};
        u746:RestoreHud();
        u746:UpdateBadge();
    end);
end;

return u32;
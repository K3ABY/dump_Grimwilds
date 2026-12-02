-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GuiService = game:GetService("GuiService");
local PadNav = require(ReplicatedStorage:WaitForChild("PadNav"));
local InputMode = require(ReplicatedStorage:WaitForChild("InputMode"));
local LocalPlayer = Players.LocalPlayer;
local Font_new_ret = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Bold);
local Font_new_ret2 = Font.new("rbxassetid://12187606624");
local Font_new_ret3 = Font.new("rbxassetid://12187606624", Enum.FontWeight.Bold);
local Color3_fromRGB_ret = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret2 = Color3.fromRGB(244, 239, 226);
local Color3_fromRGB_ret3 = Color3.fromRGB(226, 178, 112);
local Color3_fromRGB_ret4 = Color3.fromRGB(20, 21, 23);
local Color3_fromRGB_ret5 = Color3.fromRGB(90, 79, 67);
local Color3_fromRGB_ret6 = Color3.fromRGB(150, 144, 124);
local u1 = {
    Heal = {
        Label = "Heal",
        Icon = "Plus",
        Colour = Color3.fromRGB(124, 212, 138)
    },
    Attack = {
        Label = "Attack",
        Icon = "rbxassetid://87442519474224",
        Tint = true,
        Colour = Color3.fromRGB(255, 90, 82)
    },
    Defend = {
        Label = "Defend",
        Icon = "rbxassetid://134393433615584",
        Colour = Color3.fromRGB(143, 184, 236)
    },
    Hit = {
        Label = "Hit",
        Icon = "rbxassetid://84954499178196",
        Colour = Color3.fromRGB(255, 138, 61)
    },
    NoHit = {
        Label = "Don\'t hit",
        Icon = "rbxassetid://84954499178196",
        Slash = true,
        Colour = Color3.fromRGB(201, 192, 168)
    }
};
local u2 = { "Heal", "Attack", "Defend" };
local u3 = { "Hit", "NoHit" };
local u4 = { Enum.KeyCode.One, Enum.KeyCode.Two, Enum.KeyCode.Three };
local u5 = {};
u5.__index = u5;

local function make(p6, p7, p8) -- Line: 42
    local Instance_new_ret = Instance.new(p6);

    for i, v in p7 do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Parent = p8;

    return Instance_new_ret;
end;

local function corner(p9, p10) -- Line: 51
    local v11 = {
        CornerRadius = UDim.new(0, p10)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in v11 do
        UICorner[i] = v;
    end;

    UICorner.Parent = p9;

    return UICorner;
end;

local function stroke(p12, p13, p14) -- Line: 55
    local v15 = {
        Color = p13,
        Thickness = p14,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in v15 do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = p12;

    return UIStroke;
end;

function u5.Icon(p16, p17, p18, p19) -- Line: 59
    -- upvalues: u1 (copy)
    local v20 = u1[p16];
    local v21 = {
        Name = "Icon",
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(p17, p17),
        ZIndex = p19
    };
    local Frame = Instance.new("Frame");

    for i, v in v21 do
        Frame[i] = v;
    end;

    Frame.Parent = p18;

    if v20.Icon == "Plus" then
        local math_floor_ret = math.floor(p17 * 0.24);
        local math_max_ret = math.max(2, math_floor_ret);
        local v22 = {
            BorderSizePixel = 0,
            BackgroundColor3 = v20.Colour,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(0, math_max_ret, 0.8, 0),
            ZIndex = p19
        };
        local Frame2 = Instance.new("Frame");

        for i, v in v22 do
            Frame2[i] = v;
        end;

        Frame2.Parent = Frame;
        local v23 = {
            BorderSizePixel = 0,
            BackgroundColor3 = v20.Colour,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(0.8, 0, 0, math_max_ret),
            ZIndex = p19
        };
        local Frame3 = Instance.new("Frame");

        for i, v in v23 do
            Frame3[i] = v;
        end;

        Frame3.Parent = Frame;
    else
        local v24 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = v20.Icon,
            ImageColor3 = v20.Tint and v20.Colour or Color3.new(1, 1, 1),
            ImageTransparency = v20.Slash and 0.35 or 0,
            ResampleMode = Enum.ResamplerMode.Pixelated,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = p19
        };
        local ImageLabel = Instance.new("ImageLabel");

        for i, v in v24 do
            ImageLabel[i] = v;
        end;

        ImageLabel.Parent = Frame;
    end;

    if v20.Slash then
        local v25 = {
            BorderSizePixel = 0,
            Rotation = -45,
            BackgroundColor3 = Color3.fromRGB(255, 90, 82),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        };
        local UDim2_new = UDim2.new;
        local math_floor_ret = math.floor(p17 * 0.14);
        v25.Size = UDim2_new(1.15, 0, 0, (math.max(2, math_floor_ret)));
        v25.ZIndex = p19 + 1;
        local Frame2 = Instance.new("Frame");

        for i, v in v25 do
            Frame2[i] = v;
        end;

        Frame2.Parent = Frame;
    end;

    return Frame;
end;

function u5.new(p26) -- Line: 84
    -- upvalues: u5 (copy), LocalPlayer (copy), RunService (copy), UserInputService (copy)
    local u27 = setmetatable({}, u5);
    u27.Handler = p26;
    u27.Pings = {};
    u5.Active = u27;
    u27.Bound = setmetatable({}, {
        __mode = "k"
    });
    local MainUI = p26.MainUI;
    local v28 = {
        Name = "PingLayer",
        ResetOnSpawn = false
    };
    local v29;

    if MainUI:IsA("ScreenGui") then
        v29 = MainUI.IgnoreGuiInset or false;
    else
        v29 = false;
    end;

    v28.IgnoreGuiInset = v29;
    v28.DisplayOrder = (MainUI:IsA("ScreenGui") and (MainUI.DisplayOrder or 0) or 0) + 5;
    v28.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local ScreenGui = Instance.new("ScreenGui");

    for i, v in v28 do
        ScreenGui[i] = v;
    end;

    ScreenGui.Parent = PlayerGui;
    u27.Layer = ScreenGui;
    local PlayerGui2 = LocalPlayer:WaitForChild("PlayerGui");
    local Folder = Instance.new("Folder");

    for i, v in {
        Name = "PingMarkers"
    } do
        Folder[i] = v;
    end;

    Folder.Parent = PlayerGui2;
    u27.Markers = Folder;
    local v30 = {
        Name = "PingFeed",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0, 168),
        Size = UDim2.fromOffset(360, 90)
    };
    local Layer = u27.Layer;
    local Frame = Instance.new("Frame");

    for i, v in v30 do
        Frame[i] = v;
    end;

    Frame.Parent = Layer;
    u27.Feed = Frame;
    local v31 = {
        Padding = UDim.new(0, 4),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local Feed = u27.Feed;
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in v31 do
        UIListLayout[i] = v;
    end;

    UIListLayout.Parent = Feed;
    local Feed2 = u27.Feed;
    local UIScale = Instance.new("UIScale");

    for i, v in {
        Scale = 1
    } do
        UIScale[i] = v;
    end;

    UIScale.Parent = Feed2;
    u27.FeedScale = UIScale;
    u27.FeedOrder = 0;
    local Tick = MainUI:FindFirstChild("Tick", true);
    local v32 = {
        Name = "PingSound",
        Volume = 0.6,
        SoundId = Tick and (Tick:IsA("Sound") and Tick.SoundId) or "rbxassetid://134112746760888"
    };
    local Layer2 = u27.Layer;
    local Sound = Instance.new("Sound");

    for i, v in v32 do
        Sound[i] = v;
    end;

    Sound.Parent = Layer2;
    u27.Sound = Sound;
    RunService.Heartbeat:Connect(function() -- Line: 111
        -- upvalues: u27 (copy)
        u27:Step();
    end);
    UserInputService.InputBegan:Connect(function(p33) -- Line: 114
        -- upvalues: u27 (copy)
        u27:OutsideInput(p33);
    end);
    u27:BindPad();

    return u27;
end;

function u5.InFight(p34) -- Line: 121
    -- upvalues: ReplicatedStorage (copy)
    local Handler = p34.Handler;
    local TopBar = Handler.TopBar;
    local v35;

    if TopBar == nil then
        v35 = false;
    else
        v35 = Handler.MainUI.UI.Game.Visible;

        if v35 then
            if ReplicatedStorage.GameFolder:GetAttribute("Turn") == nil then
                v35 = false;
            else
                v35 = next(TopBar.Banners) ~= nil;
            end;
        end;
    end;

    return v35;
end;

function u5.BannerRoot(p36) -- Line: 127
    local TopBar = p36.Handler.TopBar;

    if TopBar then
        TopBar = TopBar.Root:FindFirstChild("Banners");
    end;

    return TopBar;
end;

function u5.BannerFor(p37, p38) -- Line: 132
    local TopBar = p37.Handler.TopBar;

    for _, v in TopBar and TopBar.Banners or {} do
        if v.Body == p38 then
            return v;
        end;
    end;

    return nil;
end;

function u5.EnterPad(u39) -- Line: 142
    -- upvalues: PadNav (copy)
    local v40 = u39:BannerRoot();

    if not (v40 and u39:InFight()) then
        return false;
    end;

    if not u39.PadWatched then
        u39.PadWatched = true;
        PadNav.Watch(v40, {
            OnDemand = true,
            Layer = 1,
            Remember = false,

            Default = function() -- Line: 151, Name: Default
                -- upvalues: u39 (copy)
                local TopBar = u39.Handler.TopBar;

                if TopBar then
                    TopBar = TopBar.Acting;
                end;

                local v41;

                if TopBar then
                    v41 = not TopBar.Removing and TopBar.Body or nil;
                else
                    v41 = nil;
                end;

                return v41;
            end,

            Back = function() -- Line: 156, Name: Back
                -- upvalues: u39 (copy)
                u39:LeavePad();
            end
        });
    end;

    u39.PadOn = true;
    u39.WasMyTurn = u39.Handler:IsMyTurn();
    u39:MarkBanners();
    PadNav.Open(v40);

    return true;
end;

function u5.LeavePad(p42) -- Line: 168
    -- upvalues: PadNav (copy)
    p42:Close();

    if not p42.PadOn then
        return;
    end;

    p42.PadOn = false;
    p42:MarkBanners();
    local v43 = p42:BannerRoot();

    if v43 and PadNav.IsOpen(v43) then
        PadNav.Close(v43);
    end;
end;

function u5.MarkBanners(p44) -- Line: 179
    local TopBar = p44.Handler.TopBar;

    for _, v in TopBar and TopBar.Banners or {} do
        if v.Body then
            local v45;

            if p44.PadOn == true then
                v45 = not v.Removing;
            else
                v45 = false;
            end;

            v.Body.Selectable = v45;
        end;
    end;
end;

function u5.BindPad(u46) -- Line: 188
    -- upvalues: ContextActionService (copy), InputMode (copy), PadNav (copy), GuiService (copy)
    ContextActionService:BindActionAtPriority("BannerPingPad", function(p47, p48, p49) -- Line: 189
        -- upvalues: InputMode (ref), u46 (copy), PadNav (ref), GuiService (ref)
        if p48 ~= Enum.UserInputState.Begin or not InputMode.IsGamepad() then
            return Enum.ContextActionResult.Pass;
        end;

        if p49.KeyCode == Enum.KeyCode.ButtonR2 then
            if u46.PadOn then
                u46:LeavePad();

                return Enum.ContextActionResult.Sink;
            end;

            if u46:EnterPad() then
                return Enum.ContextActionResult.Sink;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        local v50 = p49.KeyCode == Enum.KeyCode.ButtonA and u46.PadOn and (not u46.Opened and (PadNav.Top() == u46:BannerRoot() and u46:BannerFor(GuiService.SelectedObject)));

        if not v50 then
            return Enum.ContextActionResult.Pass;
        end;

        u46:Open(v50);

        return Enum.ContextActionResult.Sink;
    end, false, 3050, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonR2);
end;

function u5.Scale(p51) -- Line: 214
    local TopBar = p51.Handler.TopBar;

    for _, v in TopBar and TopBar.Banners or {} do
        if v.Body and (v.Body.Parent and v.Body.AbsoluteSize.X > 0) then
            return v.Body.AbsoluteSize.X / 60;
        end;
    end;

    return 1;
end;

function u5.Bind(u52, u53) -- Line: 224
    local Body = u53.Body;

    if not Body or u52.Bound[Body] then
        return;
    end;

    u52.Bound[Body] = true;
    local u54 = 0;
    Body.InputBegan:Connect(function(p55) -- Line: 229
        -- upvalues: u52 (copy), u53 (copy), u54 (ref)
        if p55.UserInputType == Enum.UserInputType.MouseButton3 then
            u52:Open(u53);

            return;
        end;

        if p55.UserInputType == Enum.UserInputType.Touch then
            local os_clock_ret = os.clock();

            if os_clock_ret - u54 <= 0.35 then
                u54 = 0;
                u52:Open(u53);

                return;
            end;

            u54 = os_clock_ret;
        end;
    end);
end;

local function bottomOf(p56) -- Line: 244
    local v57 = p56.Body.AbsolutePosition.Y + p56.Body.AbsoluteSize.Y;

    for _, descendant in p56.Frame:GetDescendants() do
        if descendant:IsA("GuiObject") and (descendant.Visible and (descendant.Name ~= "PingBadge" and not descendant:FindFirstAncestor("PingBadge"))) then
            v57 = math.max(v57, descendant.AbsolutePosition.Y + descendant.AbsoluteSize.Y);
        end;
    end;

    return v57;
end;

function u5.Name(p58, p59) -- Line: 254
    local Handler = p58.Handler;

    if p59.Side ~= "Foe" then
        return p59.Name;
    end;

    local v60 = Handler.FoeIndex and Handler.FoeIndex[p59.Character];

    return v60 and v60 ~= "" and `{p59.Name} {v60}` or p59.Name;
end;

function u5.Open(u61, p62) -- Line: 263
    -- upvalues: u3 (copy), u2 (copy), Color3_fromRGB_ret4 (copy), bottomOf (copy), Color3_fromRGB_ret5 (copy), Font_new_ret (copy), Color3_fromRGB_ret3 (copy), u1 (copy), u5 (copy), Font_new_ret2 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret6 (copy), InputMode (copy), ContextActionService (copy), u4 (copy), PadNav (copy)
    local Entry = p62.Entry;
    local u63;

    if Entry then
        u63 = Entry.Character;
    else
        u63 = Entry;
    end;

    if not (u63 and (u63.Parent and (p62.Body.Parent and not p62.Removing))) then
        return;
    end;

    u61:Close();
    local v64 = Entry.Side == "Foe" and u3 or u2;
    local v65 = u61:Scale();
    local AbsolutePosition = p62.Body.AbsolutePosition;
    local AbsoluteSize = p62.Body.AbsoluteSize;
    local v66 = {
        Name = "PingPlaque",
        BorderSizePixel = 0,
        ZIndex = 20,
        Active = true,
        BackgroundColor3 = Color3_fromRGB_ret4,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromOffset(AbsolutePosition.X + AbsoluteSize.X / 2, bottomOf(p62) + 8 * v65),
        Size = UDim2.fromOffset(168, #v64 * 38 + 30 + 6)
    };
    local Layer = u61.Layer;
    local Frame = Instance.new("Frame");

    for i, v in v66 do
        Frame[i] = v;
    end;

    Frame.Parent = Layer;
    local v67 = {
        CornerRadius = UDim.new(0, 3)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in v67 do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame;
    local v68 = {
        Thickness = 2,
        Color = Color3_fromRGB_ret5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in v68 do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = Frame;
    local UIScale = Instance.new("UIScale");

    for i, v in {
        Scale = v65
    } do
        UIScale[i] = v;
    end;

    UIScale.Parent = Frame;
    local v69 = {
        Name = "Header",
        BackgroundTransparency = 1,
        TextSize = 18,
        ZIndex = 21,
        Position = UDim2.fromOffset(10, 3),
        Size = UDim2.new(1, -20, 0, 24),
        FontFace = Font_new_ret,
        Text = `Ping {u61:Name(Entry)}`,
        TextColor3 = Color3_fromRGB_ret3,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in v69 do
        TextLabel[i] = v;
    end;

    TextLabel.Parent = Frame;
    local v70 = {
        BorderSizePixel = 0,
        ZIndex = 21,
        BackgroundColor3 = Color3.fromRGB(58, 53, 48),
        Position = UDim2.fromOffset(0, 29),
        Size = UDim2.new(1, 0, 0, 1)
    };
    local Frame2 = Instance.new("Frame");

    for i, v in v70 do
        Frame2[i] = v;
    end;

    Frame2.Parent = Frame;
    local v71 = {};

    for i, v in v64 do
        local u72 = u1[v];
        local v73 = {
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            ZIndex = 21,
            Name = v,
            BackgroundColor3 = Color3.fromRGB(42, 38, 34),
            Position = UDim2.fromOffset(0, 30 + (i - 1) * 38 + 3),
            Size = UDim2.new(1, 0, 0, 38)
        };
        local TextButton = Instance.new("TextButton");
        local v74 = i;
        local u75 = v;

        for i2, v2 in v73 do
            TextButton[i2] = v2;
        end;

        TextButton.Parent = Frame;
        local v76 = {
            Name = "Edge",
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 22,
            BackgroundColor3 = u72.Colour,
            Size = UDim2.new(0, 3, 1, 0)
        };
        local Frame3 = Instance.new("Frame");

        for i2, v2 in v76 do
            Frame3[i2] = v2;
        end;

        Frame3.Parent = TextButton;
        u5.Icon(u75, 20, TextButton, 22).Position = UDim2.fromOffset(12, 9);
        local v77 = {
            BackgroundTransparency = 1,
            TextSize = 15,
            ZIndex = 22,
            Position = UDim2.fromOffset(42, 0),
            Size = UDim2.new(1, -80, 1, 0),
            FontFace = Font_new_ret2,
            Text = u72.Label,
            TextColor3 = Color3_fromRGB_ret2,
            TextXAlignment = Enum.TextXAlignment.Left
        };
        local TextLabel2 = Instance.new("TextLabel");

        for i2, v2 in v77 do
            TextLabel2[i2] = v2;
        end;

        TextLabel2.Parent = TextButton;
        local v78 = {
            BackgroundTransparency = 1,
            TextSize = 12,
            ZIndex = 22,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -10, 0.5, 0),
            Size = UDim2.fromOffset(20, 18),
            FontFace = Font_new_ret2,
            Text = tostring(v74),
            TextColor3 = Color3_fromRGB_ret6
        };
        local TextLabel3 = Instance.new("TextLabel");

        for i2, v2 in v78 do
            TextLabel3[i2] = v2;
        end;

        TextLabel3.Parent = TextButton;
        TextLabel3.Visible = not InputMode.IsGamepad();
        local v79 = {
            CornerRadius = UDim.new(0, 3)
        };
        local UICorner2 = Instance.new("UICorner");

        for i2, v2 in v79 do
            UICorner2[i2] = v2;
        end;

        UICorner2.Parent = TextLabel3;
        local v80 = {
            Thickness = 1,
            Color = Color3.fromRGB(74, 68, 61),
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        };
        local UIStroke2 = Instance.new("UIStroke");

        for i2, v2 in v80 do
            UIStroke2[i2] = v2;
        end;

        UIStroke2.Parent = TextLabel3;

        local function light(p81) -- Line: 340
            -- upvalues: TextButton (copy), Frame3 (copy), TextLabel2 (copy), u72 (copy), Color3_fromRGB_ret2 (ref)
            TextButton.BackgroundTransparency = p81 and 0 or 1;
            Frame3.Visible = p81;
            TextLabel2.TextColor3 = p81 and u72.Colour or Color3_fromRGB_ret2;
        end;

        TextButton.MouseEnter:Connect(function() -- Line: 345
            -- upvalues: TextButton (copy), Frame3 (copy), TextLabel2 (copy), u72 (copy), Color3_fromRGB_ret2 (ref)
            TextButton.BackgroundTransparency = 0;
            Frame3.Visible = true;
            TextLabel2.TextColor3 = u72.Colour or Color3_fromRGB_ret2;
        end);
        TextButton.MouseLeave:Connect(function() -- Line: 346
            -- upvalues: TextButton (copy), Frame3 (copy), TextLabel2 (copy), Color3_fromRGB_ret2 (ref)
            TextButton.BackgroundTransparency = 1;
            Frame3.Visible = false;
            TextLabel2.TextColor3 = Color3_fromRGB_ret2;
        end);
        TextButton.SelectionGained:Connect(function() -- Line: 347
            -- upvalues: TextButton (copy), Frame3 (copy), TextLabel2 (copy), u72 (copy), Color3_fromRGB_ret2 (ref)
            TextButton.BackgroundTransparency = 0;
            Frame3.Visible = true;
            TextLabel2.TextColor3 = u72.Colour or Color3_fromRGB_ret2;
        end);
        TextButton.SelectionLost:Connect(function() -- Line: 348
            -- upvalues: TextButton (copy), Frame3 (copy), TextLabel2 (copy), Color3_fromRGB_ret2 (ref)
            TextButton.BackgroundTransparency = 1;
            Frame3.Visible = false;
            TextLabel2.TextColor3 = Color3_fromRGB_ret2;
        end);
        TextButton.Activated:Connect(function() -- Line: 349
            -- upvalues: u61 (copy), u63 (copy), u75 (copy)
            u61:Send(u63, u75);
        end);
        v71[v74] = u75;
    end;

    u61.Opened = {
        Plaque = Frame,
        Banner = p62,
        Char = u63,
        Kinds = v71,
        OpenedAt = os.clock()
    };
    ContextActionService:BindActionAtPriority("BannerPingKeys", function(p82, p83, p84) -- Line: 355
        -- upvalues: u61 (copy), u4 (ref)
        if p83 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass;
        end;

        if p84.KeyCode == Enum.KeyCode.Escape then
            u61:Close();

            return Enum.ContextActionResult.Sink;
        end;

        local table_find_ret = table.find(u4, p84.KeyCode);
        local Opened = u61.Opened;

        if not (Opened and (table_find_ret and Opened.Kinds[table_find_ret])) then
            return Enum.ContextActionResult.Pass;
        end;

        u61:Send(Opened.Char, Opened.Kinds[table_find_ret]);

        return Enum.ContextActionResult.Sink;
    end, false, 3100, Enum.KeyCode.Escape, table.unpack(u4));

    if u61.PadOn and InputMode.IsGamepad() then
        local u85 = Frame:FindFirstChild(v71[1]);
        PadNav.Watch(Frame, {
            Layer = 2,
            Remember = false,

            Default = function() -- Line: 376, Name: Default
                -- upvalues: u85 (copy)
                return u85;
            end,

            Back = function() -- Line: 379, Name: Back
                -- upvalues: u61 (copy)
                u61:Close();
            end
        });
        PadNav.Open(Frame);
    end;

    u61:PlayTick(1.15);
end;

function u5.Close(p86) -- Line: 388
    -- upvalues: ContextActionService (copy)
    local Opened = p86.Opened;

    if not Opened then
        return;
    end;

    p86.Opened = nil;
    ContextActionService:UnbindAction("BannerPingKeys");

    if Opened.Plaque then
        Opened.Plaque:Destroy();
    end;
end;

function u5.OutsideInput(u87, p88) -- Line: 398
    local Opened = u87.Opened;

    if not Opened or os.clock() - Opened.OpenedAt < 0.05 then
        return;
    end;

    local UserInputType = p88.UserInputType;

    if UserInputType == Enum.UserInputType.MouseButton2 then
        u87:Close();

        return;
    end;

    if UserInputType ~= Enum.UserInputType.MouseButton1 and (UserInputType ~= Enum.UserInputType.Touch and UserInputType ~= Enum.UserInputType.MouseButton3) then
        return;
    end;

    local Position = p88.Position;
    local Plaque = Opened.Plaque;
    local v89 = u87.Layer.IgnoreGuiInset and Vector2.zero or game:GetService("GuiService"):GetGuiInset();
    local v90 = Vector2.new(Position.X, Position.Y) - v89;
    local AbsolutePosition = Plaque.AbsolutePosition;
    local AbsoluteSize = Plaque.AbsoluteSize;

    if v90.X < AbsolutePosition.X or (v90.X > AbsolutePosition.X + AbsoluteSize.X or (v90.Y < AbsolutePosition.Y or v90.Y > AbsolutePosition.Y + AbsoluteSize.Y)) then
        task.defer(function() -- Line: 413
            -- upvalues: u87 (copy), Opened (copy)
            if u87.Opened == Opened then
                u87:Close();
            end;
        end);
    end;
end;

function u5.Send(p91, p92, p93) -- Line: 421
    p91:Close();

    if p91.PadOn then
        p91:LeavePad();
    end;

    local PlayerClient = p91.Handler.PlayerClient;

    if PlayerClient then
        PlayerClient = PlayerClient.PlayerRequest;
    end;

    if PlayerClient then
        PlayerClient:FireServer("Ping", p92, p93);
    end;
end;

function u5.PlayTick(p94, p95) -- Line: 433
    local Sound = p94.Sound;

    if Sound then
        Sound.PlaybackSpeed = p95 or 1;
        Sound:Play();
    end;
end;

function u5.Show(p96, p97) -- Line: 441
    -- upvalues: u1 (copy), LocalPlayer (copy)
    if type(p97) ~= "table" or (typeof(p97.Target) ~= "Instance" or (not u1[p97.Kind] or type(p97.From) ~= "string")) then
        return;
    end;

    if p96.Pings[p97.From] then
        p96:Clear(p97.From);
    end;

    local TopBar = p96.Handler.TopBar;
    local v98 = TopBar and (TopBar.Acting and TopBar.Acting.Entry) and TopBar.Acting.Entry.Character;
    local v99 = {
        From = p97.From,
        Target = p97.Target,
        Kind = p97.Kind,
        Expires = os.clock() + 8,
        Badges = {},
        WasActing = v98 == p97.Target
    };
    p96.Pings[p97.From] = v99;
    v99.Marker = p96:Marker(v99);
    p96:FeedLine(v99);
    p96:PlayTick(p97.From == LocalPlayer.Name and 1.3 or 1.55);
    p96:Step();
end;

function u5.Clear(p100, p101) -- Line: 456
    local v102 = p100.Pings[p101];

    if not v102 then
        return;
    end;

    p100.Pings[p101] = nil;

    for _, v in v102.Badges do
        if v.Parent then
            v:Destroy();
        end;
    end;

    if v102.Marker then
        v102.Marker:Destroy();
    end;
end;

function u5.Marker(p103, p104) -- Line: 470
    -- upvalues: u1 (copy), Color3_fromRGB_ret4 (copy), u5 (copy), TweenService (copy), Font_new_ret3 (copy), Color3_fromRGB_ret2 (copy)
    local Target = p104.Target;
    local v105 = Target:FindFirstChild("Head") or (Target.PrimaryPart or Target:FindFirstChild("HumanoidRootPart"));

    if not v105 then
        return nil;
    end;

    local v106 = u1[p104.Kind];
    local v107 = {
        AlwaysOnTop = true,
        LightInfluence = 0,
        StudsOffsetWorldSpace = Vector3.new(0, 3.2, 0),
        ResetOnSpawn = false,
        Name = "Ping_" .. p104.From,
        Adornee = v105,
        Size = UDim2.fromOffset(120, 70)
    };
    local Markers = p103.Markers;
    local BillboardGui = Instance.new("BillboardGui");

    for i, v in v107 do
        BillboardGui[i] = v;
    end;

    BillboardGui.Parent = Markers;
    local v108 = {
        BackgroundTransparency = 0.2,
        BackgroundColor3 = Color3_fromRGB_ret4,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromOffset(42, 42)
    };
    local Frame = Instance.new("Frame");

    for i, v in v108 do
        Frame[i] = v;
    end;

    Frame.Parent = BillboardGui;
    local v109 = {
        CornerRadius = UDim.new(0, 21)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in v109 do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame;
    local v110 = {
        Thickness = 2,
        Color = v106.Colour,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in v110 do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = Frame;
    local v111 = u5.Icon(p104.Kind, 26, Frame, 2);
    v111.AnchorPoint = Vector2.new(0.5, 0.5);
    v111.Position = UDim2.fromScale(0.5, 0.5);
    local UIScale = Instance.new("UIScale");

    for i, v in {
        Scale = 1.6
    } do
        UIScale[i] = v;
    end;

    UIScale.Parent = Frame;
    TweenService:Create(UIScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    local v112 = {
        BackgroundTransparency = 1,
        TextSize = 13,
        TextStrokeTransparency = 0.4,
        Position = UDim2.fromOffset(0, 44),
        Size = UDim2.new(1, 0, 0, 18),
        FontFace = Font_new_ret3,
        Text = p104.From,
        TextColor3 = Color3_fromRGB_ret2
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in v112 do
        TextLabel[i] = v;
    end;

    TextLabel.Parent = BillboardGui;

    return BillboardGui;
end;

function u5.FeedLine(p113, p114) -- Line: 511
    -- upvalues: u1 (copy), LocalPlayer (copy), Color3_fromRGB_ret4 (copy), u5 (copy), Font_new_ret2 (copy), Color3_fromRGB_ret (copy)
    local v115 = u1[p114.Kind];
    local Target = p114.Target;
    local Name = Target.Name;
    local TopBar = p113.Handler.TopBar;

    for _, v in TopBar and TopBar.Banners or {} do
        if v.Entry and v.Entry.Character == Target then
            Name = p113:Name(v.Entry);
            break;
        end;
    end;

    local v116 = p114.From == LocalPlayer.Name and "You" or p114.From;
    local v117 = v115.Colour:ToHex();
    local v118;

    if p114.Kind == "Heal" or p114.Kind == "Defend" then
        v118 = `<b>{v116}</b>: <font color="#{v117}">{string.lower(v115.Label)}</font> {Name}`;
    elseif p114.Kind == "Attack" then
        v118 = `<b>{v116}</b>: {Name} <font color="#{v117}">attacks</font>`;
    elseif p114.Kind == "Hit" then
        v118 = `<b>{v116}</b>: <font color="#{v117}">hit</font> {Name}`;
    else
        v118 = `<b>{v116}</b>: <font color="#{v117}">don't hit</font> {Name}`;
    end;

    p113.FeedOrder = p113.FeedOrder + 1;
    local v119 = {
        Name = "Line",
        BackgroundTransparency = 0.15,
        BackgroundColor3 = Color3_fromRGB_ret4,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 26),
        LayoutOrder = p113.FeedOrder
    };
    local Feed = p113.Feed;
    local Frame = Instance.new("Frame");

    for i, v in v119 do
        Frame[i] = v;
    end;

    Frame.Parent = Feed;
    local v120 = {
        CornerRadius = UDim.new(0, 3)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in v120 do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame;
    local v121 = {
        Thickness = 1,
        Color = Color3.fromRGB(58, 53, 48),
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in v121 do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = Frame;
    local v122 = {
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 10)
    };
    local UIPadding = Instance.new("UIPadding");

    for i, v in v122 do
        UIPadding[i] = v;
    end;

    UIPadding.Parent = Frame;
    local v123 = {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    };
    local UIListLayout = Instance.new("UIListLayout");

    for i, v in v123 do
        UIListLayout[i] = v;
    end;

    UIListLayout.Parent = Frame;
    u5.Icon(p114.Kind, 16, Frame, 2).LayoutOrder = 1;
    local v124 = {
        BackgroundTransparency = 1,
        RichText = true,
        TextSize = 14,
        LayoutOrder = 2,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.fromOffset(0, 26),
        FontFace = Font_new_ret2,
        Text = v118,
        TextColor3 = Color3_fromRGB_ret
    };
    local TextLabel = Instance.new("TextLabel");

    for i, v in v124 do
        TextLabel[i] = v;
    end;

    TextLabel.Parent = Frame;
    local v125 = {};

    for _, child in p113.Feed:GetChildren() do
        if child.Name == "Line" then
            table.insert(v125, child);
        end;
    end;

    table.sort(v125, function(p126, p127) -- Line: 566
        return p126.LayoutOrder < p127.LayoutOrder;
    end);

    for i = 1, #v125 - 3 do
        v125[i]:Destroy();
        local _ = i;
    end;

    task.delay(8, function() -- Line: 570
        -- upvalues: Frame (copy)
        if Frame.Parent then
            Frame:Destroy();
        end;
    end);
end;

function u5.Badge(p128, p129, p130) -- Line: 577
    -- upvalues: u1 (copy), Color3_fromRGB_ret4 (copy), u5 (copy)
    local v131 = u1[p130.Kind];
    local v132 = {
        Name = "PingBadge",
        ZIndex = 9,
        BackgroundColor3 = Color3_fromRGB_ret4,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 1, 2),
        Size = UDim2.fromOffset(28, 28)
    };
    local Body = p129.Body;
    local Frame = Instance.new("Frame");

    for i, v in v132 do
        Frame[i] = v;
    end;

    Frame.Parent = Body;
    local v133 = {
        CornerRadius = UDim.new(0, 14)
    };
    local UICorner = Instance.new("UICorner");

    for i, v in v133 do
        UICorner[i] = v;
    end;

    UICorner.Parent = Frame;
    local v134 = {
        Thickness = 2,
        Color = v131.Colour,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    };
    local UIStroke = Instance.new("UIStroke");

    for i, v in v134 do
        UIStroke[i] = v;
    end;

    UIStroke.Parent = Frame;
    local v135 = u5.Icon(p130.Kind, 16, Frame, 10);
    v135.AnchorPoint = Vector2.new(0.5, 0.5);
    v135.Position = UDim2.fromScale(0.5, 0.5);

    return Frame;
end;

function u5.Step(p136) -- Line: 595
    -- upvalues: InputMode (copy)
    local Opened = p136.Opened;

    if Opened then
        local Banner = Opened.Banner;

        if Banner.Removing or not (Banner.Body.Parent and (Opened.Char.Parent and p136.Handler.MainUI.UI.Game.Visible)) then
            p136:Close();
        end;
    end;

    if p136.PadOn then
        local v137 = p136.Handler:IsMyTurn();

        if InputMode.IsGamepad() and (p136:InFight() and (not v137 or p136.WasMyTurn)) then
            p136.WasMyTurn = v137;
            p136:MarkBanners();
        else
            p136:LeavePad();
        end;
    end;

    p136.FeedScale.Scale = p136:Scale();
    local os_clock_ret = os.clock();
    local TopBar = p136.Handler.TopBar;
    local v138 = TopBar and (TopBar.Acting and TopBar.Acting.Entry) and TopBar.Acting.Entry.Character;

    for i, v in p136.Pings do
        local Target = v.Target;
        local v139 = Target.Parent and Target:GetAttribute("Health");

        if v138 ~= Target then
            v.WasActing = false;
        end;

        if v.Expires < os_clock_ret or not (Target.Parent and (type(v139) ~= "number" or (v139 > 0 or not Target:GetAttribute("Dead")))) or v138 == Target and not v.WasActing then
            p136:Clear(i);
        else
            local v140 = v;

            for _, v2 in TopBar and (TopBar.Banners or {}) or {} do
                if v2.Entry and (v2.Entry.Character == Target and (not v2.Removing and v2.Body.Parent)) then
                    local v141 = v140.Badges[v2];

                    if not (v141 and v141.Parent) then
                        v140.Badges[v2] = p136:Badge(v2, v140);
                    end;
                end;
            end;
        end;
    end;
end;

return u5;
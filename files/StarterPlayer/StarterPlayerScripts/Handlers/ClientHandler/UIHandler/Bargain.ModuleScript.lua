-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ButtonFX = require(script.Parent.ButtonFX);
local LocalPlayer = Players.LocalPlayer;
local Storage = ReplicatedStorage.Storage;
local u1 = {
    Witch = Color3.fromRGB(170, 255, 110),
    Amber = Color3.fromRGB(226, 178, 112),
    Text = Color3.fromRGB(242, 234, 215),
    Muted = Color3.fromRGB(148, 141, 126),
    Self = Color3.fromRGB(200, 170, 255),
    Frame = Color3.fromRGB(255, 246, 226),
    Urgent = Color3.fromRGB(255, 106, 94),
    White = Color3.new(1, 1, 1)
};
local u2 = {
    Sell = {
        Frame = "rbxassetid://129911964179463",
        Accent = "rbxassetid://112094460864789",
        Outcome = "WITCHBOUND",
        Tint = Color3.fromRGB(190, 214, 140),
        Colour = u1.Witch
    },
    Refuse = {
        Frame = "rbxassetid://90870954542494",
        Accent = "rbxassetid://116571140735526",
        Outcome = "WEAKENED",
        Tint = Color3.fromRGB(214, 184, 128),
        Colour = u1.Amber
    }
};
local u3 = { "Sell", "Refuse" };
local u4 = { "Game", "SkillPreview", "StatusPreview", "ItemActions" };

local function tween(p5, p6, p7, p8, p9, p10) -- Line: 35
    -- upvalues: TweenService (copy)
    local v11 = TweenService:Create(p5, TweenInfo.new(p6, p8 or Enum.EasingStyle.Quad, p9 or Enum.EasingDirection.Out, 0, false, p10 or 0), p7);
    v11:Play();

    return v11;
end;

local function faceParts(p12) -- Line: 41
    return { p12.CardFrame, p12.CardAccent }, { p12.BackFrame, p12.BackAccent };
end;

local function setFace(p13, p14) -- Line: 45
    -- upvalues: faceParts (copy)
    local v15, v16 = faceParts(p13);

    for _, v in v15 do
        v.Visible = p14;
    end;

    for _, v in v16 do
        v.Visible = not p14;
    end;
end;

local function flip(u17, u18, u19) -- Line: 55
    -- upvalues: TweenService (copy), faceParts (copy)
    local v20 = {
        Size = UDim2.fromScale(0, 1)
    };
    TweenService:Create(u17, TweenInfo.new(0.16, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v20):Play();
    task.delay(0.16, function() -- Line: 57
        -- upvalues: u17 (copy), u18 (copy), faceParts (ref), u19 (copy), TweenService (ref)
        if not u17.Parent then
            return;
        end;

        local v21 = u18;
        local v22, v23 = faceParts(u17);

        for _, v in v22 do
            v.Visible = v21;
        end;

        for _, v in v23 do
            v.Visible = not v21;
        end;

        if u19 then
            u19();
        end;

        local v24 = {
            Size = UDim2.fromScale(1, 1)
        };
        TweenService:Create(u17, TweenInfo.new(0.2, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v24):Play();
    end);
end;

local function cardTexts(p25) -- Line: 67
    return { p25.Tag, p25.Ribbon.NameLabel, p25.Description };
end;

local u26 = {};
u26.__index = u26;

function u26.new(p27) -- Line: 74
    -- upvalues: u26 (copy), ButtonFX (copy), u3 (copy), ReplicatedStorage (copy)
    local u28 = setmetatable({}, u26);
    u28.Ui = p27;
    u28.Root = p27.MainUI.UI:WaitForChild("Bargain");
    u28.Stage = u28.Root.Stage;
    u28.Cards = {};
    u28.Seats = {};
    u28.Names = {};
    u28.Sworn = {};
    u28.Token = 0;
    u28.Pick = nil;
    u28.IsOpen = false;
    u28.CanPick = false;
    u28.Hovered = nil;
    u28.Fx = ButtonFX.new(p27.MainUI.UI.Voting:FindFirstChild("ButtonSounds"));

    for _, v in u3 do
        u28.Cards[v] = u28.Stage.Cards[v];
        u28:Bind(v);
    end;

    p27.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 93
        -- upvalues: u28 (copy)
        u28:Scale();
    end);
    u28:Scale();
    task.spawn(function() -- Line: 97
        -- upvalues: ReplicatedStorage (ref), u28 (copy)
        local WickerBargain = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("WickerBargain");
        u28.Remote = WickerBargain;
        WickerBargain.OnClientEvent:Connect(function(p29, ...) -- Line: 100
            -- upvalues: u28 (ref)
            if p29 == "Open" then
                u28:Open(...);

                return;
            end;

            if p29 == "Locked" then
                u28:Locked(...);

                return;
            end;

            if p29 == "Reveal" then
                u28:Reveal(...);
            end;
        end);
    end);

    return u28;
end;

function u26.Scale(p30) -- Line: 113
    local AbsoluteSize = p30.Ui.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    p30.Stage.HudScale.Scale = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
end;

function u26.Bind(u31, u32) -- Line: 119
    local v33 = u31.Cards[u32];
    local Vote = v33.Vote;
    Vote:SetAttribute("Disabled", false);
    u31.Fx:Attach(Vote, {
        Scale = 1.04,
        Press = 0.95,
        PressSound = "Click",
        Frames = { Vote.Frame },

        OnHover = function(p34) -- Line: 123, Name: OnHover
            -- upvalues: u31 (copy), u32 (copy)
            u31:SetHover(u32, p34);
        end
    });
    v33.Button.MouseEnter:Connect(function() -- Line: 126
        -- upvalues: u31 (copy), u32 (copy)
        if not u31:Choosable() then
            return;
        end;

        u31.Fx:Play("Hover");
        u31:SetHover(u32, true);
    end);
    v33.Button.MouseLeave:Connect(function() -- Line: 131
        -- upvalues: u31 (copy), u32 (copy)
        u31:SetHover(u32, false);
    end);
    v33.Button.Activated:Connect(function() -- Line: 134
        -- upvalues: u31 (copy), u32 (copy)
        if not u31:Choosable() then
            return;
        end;

        u31.Fx:Play("Click");
        u31:Choose(u32);
    end);
    Vote.Activated:Connect(function() -- Line: 139
        -- upvalues: u31 (copy), u32 (copy)
        u31:Choose(u32);
    end);
end;

function u26.Choosable(p35) -- Line: 144
    return p35.IsOpen and p35.CanPick and p35.Pick == nil;
end;

function u26.SetHover(p36, p37, p38) -- Line: 148
    if p38 then
        p36.Hovered = p37;
    elseif p36.Hovered == p37 then
        p36.Hovered = nil;
    end;

    p36:Style();
end;

function u26.Style(p39) -- Line: 157
    -- upvalues: u3 (copy), TweenService (copy), u1 (copy)
    for _, v in u3 do
        local v40 = p39.Cards[v];
        local Vote = v40.Vote;
        local v41 = p39.Pick == v;
        local v42;

        if p39.Pick == nil then
            v42 = false;
        else
            v42 = not v41;
        end;

        local v43;

        if p39.Hovered == v then
            v43 = p39:Choosable();
        else
            v43 = false;
        end;

        local v44 = {
            Position = v40:GetAttribute("Home") + UDim2.fromOffset(0, v41 and -18 or (v43 and -6 or 0))
        };
        TweenService:Create(v40, TweenInfo.new(0.24, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v44):Play();
        TweenService:Create(v40.Pop, TweenInfo.new(0.24, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = v41 and 1.04 or 1
        }):Play();
        v40.Highlight.Visible = v41 or v43;
        v40.Highlight.Glow.ImageTransparency = v41 and 0.1 or 0.55;
        v40.ZIndex = v41 and 4 or 2;
        local v45 = v42 and 0.55 or 0;

        for _, v2 in { v40.Art.CardFrame, v40.Art.CardAccent } do
            TweenService:Create(v2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = v45
            }):Play();
        end;

        TweenService:Create(v40.Art.Fill, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            BackgroundTransparency = v42 and 0.4 or 0
        }):Play();

        for _, v2 in { v40.Tag, v40.Ribbon.NameLabel, v40.Description } do
            TweenService:Create(v2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                TextTransparency = v42 and 0.6 or 0
            }):Play();
        end;

        Vote:SetAttribute("Disabled", not p39:Choosable());
        Vote.Frame.ImageColor3 = v41 and u1.Witch or (v43 and u1.White or u1.Frame);
        Vote.Accent.ImageColor3 = (v41 or v43) and u1.Witch or u1.Muted;
        Vote.Row.Lock.Visible = v41;
        Vote.Row.Title.Text = v41 and "SWORN" or string.upper(v);
        Vote.Row.Title.TextColor3 = v41 and u1.Witch or (v42 and u1.Muted or u1.Text);
        Vote.Visible = p39.CanPick;
    end;
end;

function u26.Choose(p46, p47) -- Line: 189
    -- upvalues: LocalPlayer (copy)
    if not (p46:Choosable() and p46.Remote) then
        return;
    end;

    p46.Pick = p47;
    p46.Hovered = nil;
    p46.Fx:Play("VoteLocked");
    p46.Remote:FireServer("Pick", p47);
    p46:Style();
    p46:MarkSworn(LocalPlayer.Name);
end;

function u26.ResetCard(p48, p49) -- Line: 199
    -- upvalues: faceParts (copy)
    local Attribute = p49:GetAttribute("Home");
    local Attribute2 = p49:GetAttribute("Tilt");
    p49.Visible = true;
    p49.Position = Attribute;
    p49.Rotation = Attribute2;
    p49.Pop.Scale = 1;
    p49.Highlight.Visible = false;
    p49.Art.Size = UDim2.fromScale(1, 1);
    local v50, v51 = faceParts(p49.Art);

    for _, v in v50 do
        v.Visible = false;
    end;

    for _, v in v51 do
        v.Visible = true;
    end;

    for _, v in {
        p49.Art.CardFrame,
        p49.Art.CardAccent,
        p49.Art.BackFrame,
        p49.Art.BackAccent
    } do
        v.ImageTransparency = 0;
    end;

    p49.Art.Fill.BackgroundTransparency = 0;

    for _, v in { p49.Tag, p49.Ribbon.NameLabel, p49.Description } do
        v.TextTransparency = 1;
    end;

    p49.Ribbon.NameLabel.UIStroke.Transparency = 1;
end;

function u26.BuildSeats(p52, p53) -- Line: 219
    -- upvalues: Storage (copy), LocalPlayer (copy), u1 (copy), Players (copy)
    for _, v in p52.Seats do
        v:Destroy();
    end;

    p52.Seats = {};

    for i, v in p53 do
        local v54 = Storage.UI.BargainSeatTemplate:Clone();
        v54.Name = v;
        v54.LayoutOrder = i;
        v54.Info.NameLabel.Text = v;
        v54.Info.NameLabel.TextColor3 = v == LocalPlayer.Name and u1.Self or u1.Text;
        local v55 = Players:FindFirstChild(v);

        if v55 then
            p52.Ui:DressSeal(v54.Info.Seal, v55);
        end;

        p52:StyleSeat(v54, "Deciding");
        v54.Parent = p52.Stage.Party;
        p52.Seats[v] = v54;
    end;
end;

function u26.StyleSeat(p56, p57, p58, p59) -- Line: 240
    -- upvalues: u1 (copy), faceParts (copy), TweenService (copy), u2 (copy)
    local Status = p57.Info.Status;
    local Art = p57.Mini.Art;

    if p58 ~= "Deciding" then
        if p58 ~= "Sworn" then
            if p58 == "Revealed" then
                local v60 = u2[p59] or u2.Refuse;
                Status.Glyph.Visible = false;
                Status.Label.Text = v60.Outcome;
                Status.Label.TextColor3 = v60.Colour;
            end;

            return;
        end;

        Status.Glyph.Image = "rbxassetid://71359789090799";
        Status.Glyph.ImageColor3 = u1.Witch;
        Status.Glyph.Visible = true;
        Status.Label.Text = "SWORN";
        Status.Label.TextColor3 = u1.Witch;

        for _, v in { Art.BackFrame, Art.BackAccent } do
            TweenService:Create(v, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 0
            }):Play();
        end;

        TweenService:Create(Art.Fill, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            BackgroundTransparency = 0
        }):Play();

        return;
    end;

    Status.Glyph.Image = "rbxassetid://98429360852098";
    Status.Glyph.ImageColor3 = u1.Muted;
    Status.Glyph.Visible = true;
    Status.Label.Text = "DECIDING";
    Status.Label.TextColor3 = u1.Muted;
    local v61, v62 = faceParts(Art);

    for _, v in v61 do
        v.Visible = false;
    end;

    for _, v in v62 do
        v.Visible = true;
    end;

    for _, v in { Art.BackFrame, Art.BackAccent } do
        v.ImageTransparency = 0.72;
    end;

    Art.Fill.BackgroundTransparency = 0.6;
end;

function u26.SwornCount(p63) -- Line: 272
    local v64 = 0;

    for _ in p63.Sworn do
        v64 = v64 + 1;
    end;

    return v64;
end;

function u26.RefreshCount(p65) -- Line: 280
    p65.Stage.Timer.Tab.Caption.Text = `{p65:SwornCount()} OF {#p65.Names} SWORN`;
end;

function u26.MarkSworn(p66, p67) -- Line: 284
    -- upvalues: TweenService (copy)
    if p66.Sworn[p67] then
        return;
    end;

    p66.Sworn[p67] = true;
    local v68 = p66.Seats[p67];

    if v68 then
        p66:StyleSeat(v68, "Sworn");
        local Pop = v68.Mini.Pop;
        Pop.Scale = 1.25;
        TweenService:Create(Pop, TweenInfo.new(0.32, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 1
        }):Play();
        local Glow = v68.Mini.Glow;
        Glow.ImageTransparency = 0.2;
        TweenService:Create(Glow, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            ImageTransparency = 1
        }):Play();
    end;

    p66:RefreshCount();
end;

function u26.Locked(p69, p70) -- Line: 300
    -- upvalues: LocalPlayer (copy)
    if not p69.IsOpen then
        return;
    end;

    if p70 ~= LocalPlayer.Name then
        p69.Fx:Play("Tick");
    end;

    p69:MarkSworn(p70);
end;

function u26.SetArc(p71, p72, p73) -- Line: 308
    -- upvalues: u1 (copy)
    local Dial = p71.Stage.Timer.Dial;

    if p71.Ui.Wilds then
        p71.Ui.Wilds:SetArc(Dial, p72, p73);
    end;

    local v74 = p73 and u1.Urgent or u1.Witch;
    Dial.Arc.Right.Ring.UIStroke.Color = v74;
    Dial.Arc.Left.Ring.UIStroke.Color = v74;
end;

function u26.StartTimer(u75, p76, u77) -- Line: 318
    -- upvalues: RunService (copy)
    local Dial = u75.Stage.Timer.Dial;

    if u75.TimerConnection then
        u75.TimerConnection:Disconnect();
        u75.TimerConnection = nil;
    end;

    local math_max_ret = math.max(p76 or 0, 0);
    Dial.Value.Text = math.ceil(math_max_ret);
    u75:SetArc(1, false);

    if math_max_ret <= 0 then
        return;
    end;

    local os_clock_ret = os.clock();
    local math_ceil_ret = math.ceil(math_max_ret);
    local u78 = nil;
    u78 = RunService.Heartbeat:Connect(function() -- Line: 331
        -- upvalues: math_max_ret (ref), os_clock_ret (copy), u75 (copy), u77 (copy), u78 (ref), Dial (copy), math_ceil_ret (ref)
        local v79 = math_max_ret - (os.clock() - os_clock_ret);
        local math_max_ret2 = math.max(v79, 0);

        if u75.Token ~= u77 or (not u75.IsOpen or math_max_ret2 <= 0) then
            u78:Disconnect();

            if u75.TimerConnection == u78 then
                u75.TimerConnection = nil;
            end;

            if u75.Token == u77 then
                Dial.Value.Text = 0;
                u75:SetArc(0, true);
            end;

            return;
        end;

        local math_ceil_ret2 = math.ceil(math_max_ret2);

        if math_ceil_ret2 ~= math_ceil_ret then
            math_ceil_ret = math_ceil_ret2;

            if math_ceil_ret2 <= 5 then
                u75.Fx:Play("TurnTick");
            end;
        end;

        Dial.Value.Text = math_ceil_ret2;
        u75:SetArc(math_max_ret2 / math_max_ret, math_ceil_ret2 <= 5);
    end);
    u75.TimerConnection = u78;
end;

function u26.HideHud(p80) -- Line: 357
    -- upvalues: u4 (copy)
    local UI = p80.Ui.MainUI.UI;
    p80.HiddenHud = {};

    for _, v in u4 do
        local v81 = UI:FindFirstChild(v);

        if v81 and v81.Visible then
            v81.Visible = false;
            p80.HiddenHud[v] = true;
        end;
    end;
end;

function u26.RestoreHud(p82) -- Line: 369
    local HiddenHud = p82.HiddenHud;
    p82.HiddenHud = nil;
    local PlayerClient = p82.Ui.PlayerClient;

    if not (HiddenHud and (HiddenHud.Game and (p82.Root.Visible and (PlayerClient and PlayerClient.State == "Game")))) then
        return;
    end;

    local Game = p82.Ui.MainUI.UI:FindFirstChild("Game");

    if Game then
        Game.Visible = true;
    end;
end;

function u26.FadeIn(p83) -- Line: 380
    -- upvalues: TweenService (copy)
    local Root = p83.Root;
    Root.Veil.BackgroundTransparency = 1;
    Root.Vignette.ImageTransparency = 1;
    p83.Stage.Glow.ImageTransparency = 1;
    TweenService:Create(Root.Veil, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 0.38
    }):Play();
    TweenService:Create(Root.Vignette, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 0.05
    }):Play();
    TweenService:Create(p83.Stage.Glow, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 0.84
    }):Play();

    if p83.Ui.Wilds then
        for _, v in { "Header", "Timer", "Party" } do
            p83.Ui.Wilds:Fade(p83.Stage[v], 0.45, 0.1, v == "Party" and 18 or -12);
        end;
    end;
end;

function u26.Open(u84, p85, p86) -- Line: 395
    -- upvalues: LocalPlayer (copy), u3 (copy), TweenService (copy), flip (copy)
    u84.Token = u84.Token + 1;
    local Token = u84.Token;
    u84.IsOpen = true;
    u84.Pick = nil;
    u84.Hovered = nil;
    u84.Names = p86 or {};
    u84.Sworn = {};
    u84.CanPick = table.find(u84.Names, LocalPlayer.Name) ~= nil;
    u84:Scale();
    local Party = u84.Stage.Party;
    Party.Position = Party:GetAttribute("Home") or Party.Position;
    Party.Pop.Scale = 1;
    u84.Stage.Timer.Visible = (p85 or 0) > 0;
    u84:BuildSeats(u84.Names);
    u84:RefreshCount();
    u84:HideHud();
    u84.Root.Visible = true;
    u84:FadeIn();

    for i, v in u3 do
        local u87 = u84.Cards[v];
        u84:ResetCard(u87);
        local Attribute = u87:GetAttribute("Home");
        local Attribute2 = u87:GetAttribute("Tilt");
        u87.Position = Attribute + UDim2.fromOffset(0, 260);
        u87.Rotation = Attribute2 + (i == 1 and -10 or 10);
        u87.Pop.Scale = 0.6;
        u87.Vote.Visible = false;
        task.delay(0.12 + (i - 1) * 0.09, function() -- Line: 423
            -- upvalues: u84 (copy), Token (copy), u87 (copy), Attribute (copy), Attribute2 (copy), TweenService (ref)
            if u84.Token ~= Token then
                return;
            end;

            local v88 = {
                Position = Attribute,
                Rotation = Attribute2
            };
            TweenService:Create(u87, TweenInfo.new(0.55, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v88):Play();
            TweenService:Create(u87.Pop, TweenInfo.new(0.5, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 1
            }):Play();
        end);
        task.delay(0.75 + (i - 1) * 0.08, function() -- Line: 428
            -- upvalues: u84 (copy), Token (copy), flip (ref), u87 (copy), TweenService (ref)
            if u84.Token ~= Token then
                return;
            end;

            flip(u87.Art, true, function() -- Line: 430
                -- upvalues: u87 (ref), TweenService (ref)
                local v89 = u87;

                for _, v2 in { v89.Tag, v89.Ribbon.NameLabel, v89.Description } do
                    TweenService:Create(v2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.12), {
                        TextTransparency = 0
                    }):Play();
                end;

                TweenService:Create(u87.Ribbon.NameLabel.UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.12), {
                    Transparency = 0
                }):Play();
            end);
        end);
    end;

    u84.Fx:Play("CardFlight");
    task.delay(1.1, function() -- Line: 439
        -- upvalues: u84 (copy), Token (copy)
        if u84.Token ~= Token then
            return;
        end;

        u84:Style();
    end);
    u84:StartTimer(p85, Token);
end;

function u26.Reveal(u90, p91) -- Line: 446
    -- upvalues: TweenService (copy), u3 (copy), u2 (copy), flip (copy)
    local u92 = p91 or {};
    u90.Token = u90.Token + 1;
    local Token = u90.Token;
    u90.IsOpen = false;
    u90.Hovered = nil;

    if u90.TimerConnection then
        u90.TimerConnection:Disconnect();
        u90.TimerConnection = nil;
    end;

    u90.Stage.Timer.Dial.Value.Text = 0;
    u90:SetArc(0, false);
    u90.Stage.Timer.Visible = false;
    local Party = u90.Stage.Party;
    local v93 = {
        Position = UDim2.fromOffset(960, 560)
    };
    TweenService:Create(Party, TweenInfo.new(0.5, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0.15), v93):Play();
    TweenService:Create(Party.Pop, TweenInfo.new(0.5, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0.15), {
        Scale = 1.7
    }):Play();

    for i, v in u3 do
        local v94 = u90.Cards[v];
        v94.Vote.Visible = false;
        v94.Highlight.Visible = false;
        local v95 = {
            Position = v94:GetAttribute("Home") + UDim2.fromOffset(0, 200),
            Rotation = v94.Rotation + (i == 1 and -9 or 9)
        };
        TweenService:Create(v94, TweenInfo.new(0.45, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v95):Play();
        TweenService:Create(v94.Pop, TweenInfo.new(0.45, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 0.7
        }):Play();

        for _, v2 in {
            v94.Art.CardFrame,
            v94.Art.CardAccent,
            v94.Art.BackFrame,
            v94.Art.BackAccent
        } do
            TweenService:Create(v2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.05), {
                ImageTransparency = 1
            }):Play();
        end;

        TweenService:Create(v94.Art.Fill, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.05), {
            BackgroundTransparency = 1
        }):Play();

        for _, v2 in { v94.Tag, v94.Ribbon.NameLabel, v94.Description } do
            TweenService:Create(v2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                TextTransparency = 1
            }):Play();
        end;

        TweenService:Create(v94.Ribbon.NameLabel.UIStroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            Transparency = 1
        }):Play();
    end;

    task.delay(0.6, function() -- Line: 478
        -- upvalues: u90 (copy), Token (copy), u92 (ref), u2 (ref), flip (ref), TweenService (ref)
        if u90.Token ~= Token then
            return;
        end;

        u90.Fx:Play("Stamp");

        for i, v in u90.Seats do
            local u96 = u92[i] == "Sell" and "Sell" or "Refuse";
            local v97 = u2[u96];
            local Art = v.Mini.Art;
            local u98 = v;

            for _, v2 in { Art.BackFrame, Art.BackAccent } do
                v2.ImageTransparency = 0;
            end;

            Art.Fill.BackgroundTransparency = 0;
            Art.CardFrame.Image = v97.Frame;
            Art.CardFrame.ImageColor3 = v97.Tint;
            Art.CardAccent.Image = v97.Accent;
            flip(Art, true, function() -- Line: 492
                -- upvalues: u90 (ref), u98 (copy), u96 (copy), TweenService (ref)
                u90:StyleSeat(u98, "Revealed", u96);
                local Pop = u98.Mini.Pop;
                Pop.Scale = 1.3;
                TweenService:Create(Pop, TweenInfo.new(0.4, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
                    Scale = 1
                }):Play();

                if u96 == "Sell" then
                    local Glow = u98.Mini.Glow;
                    Glow.ImageTransparency = 0;
                    TweenService:Create(Glow, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                        ImageTransparency = 0.6
                    }):Play();
                end;
            end);
        end;
    end);
    task.delay(1.8, function() -- Line: 505
        -- upvalues: u90 (copy), Token (copy)
        if u90.Token ~= Token then
            return;
        end;

        u90:Close(Token);
    end);
end;

function u26.Close(u99, u100) -- Line: 511
    -- upvalues: TweenService (copy)
    local Root = u99.Root;
    u99:RestoreHud();
    TweenService:Create(Root.Veil, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        BackgroundTransparency = 1
    }):Play();
    TweenService:Create(Root.Vignette, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 1
    }):Play();
    TweenService:Create(u99.Stage.Glow, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
        ImageTransparency = 1
    }):Play();
    local Stage = u99.Stage;
    local v101 = {};

    for _, v in { "Header", "Timer", "Party" } do
        for _, descendant in Stage[v]:GetDescendants() do
            table.insert(v101, descendant);
        end;
    end;

    for _, v in v101 do
        if v:IsA("TextLabel") then
            TweenService:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                TextTransparency = 1
            }):Play();
        elseif v:IsA("ImageLabel") then
            TweenService:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                ImageTransparency = 1
            }):Play();
        elseif v:IsA("UIStroke") then
            TweenService:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                Transparency = 1
            }):Play();
        elseif v:IsA("Frame") and v.BackgroundTransparency < 1 then
            TweenService:Create(v, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                BackgroundTransparency = 1
            }):Play();
        end;
    end;

    task.delay(0.45, function() -- Line: 535
        -- upvalues: u99 (copy), u100 (copy), Root (copy), Stage (copy)
        if u99.Token ~= u100 then
            return;
        end;

        Root.Visible = false;

        for _, v in u99.Seats do
            v:Destroy();
        end;

        u99.Seats = {};

        if u99.Ui.Wilds then
            for _, v in { "Header", "Timer" } do
                u99.Ui.Wilds:Fade(Stage[v], 0.01, 0);
            end;
        end;
    end);
end;

return u26;
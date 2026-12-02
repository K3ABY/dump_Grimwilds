-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local FunctionUtils = require(ReplicatedStorage.Classes.FunctionUtils);
local KeywordTips = require(ReplicatedStorage.Classes.KeywordTips);
local LocalPlayer = Players.LocalPlayer;
local Storage = ReplicatedStorage.Storage;
local u1 = {
    Frame = Color3.fromRGB(255, 246, 226),
    Pick = Color3.fromRGB(242, 213, 140),
    Text = Color3.fromRGB(242, 234, 215),
    Muted = Color3.fromRGB(148, 141, 126),
    White = Color3.new(1, 1, 1)
};
local u2 = { { 0 }, { -2, 2 }, { -3, 0, 3 } };
local u3 = { { 4 }, { 16, 16 }, { 28, 4, 28 } };
local u4 = { "Cards", "Omen", "OmenCaption", "VowBadge", "Retreat", "RetreatCaption", "RetreatVotes", "Rest", "RestCaption", "RestVotes", "Redraw", "RedrawCaption" };
local u5 = { "I", "II", "III", "IV" };

local function tween(p6, p7, p8, p9, p10, p11) -- Line: 24
    -- upvalues: TweenService (copy)
    local v12 = TweenService:Create(p6, TweenInfo.new(p7, p9 or Enum.EasingStyle.Quad, p10 or Enum.EasingDirection.Out, 0, false, p11 or 0), p8);
    v12:Play();

    return v12;
end;

local function rgb(p13) -- Line: 30
    -- upvalues: u1 (copy)
    if type(p13) == "table" and #p13 == 3 then
        return Color3.fromRGB(p13[1], p13[2], p13[3]);
    end;

    return u1.Pick;
end;

local u14 = {};
u14.__index = u14;

function u14.new(p15) -- Line: 40
    -- upvalues: u14 (copy)
    local v16 = setmetatable({}, u14);
    v16.Ui = p15;
    v16.Stage = p15.MainUI.UI.Voting.Stage;
    v16.Root = v16.Stage:WaitForChild("Omens");
    v16.Cards = {};
    v16.Infos = {};
    v16.Hovered = nil;
    v16:BindFight();

    return v16;
end;

function u14.BindFight(u17) -- Line: 52
    -- upvalues: ReplicatedStorage (copy)
    local TurnOrder = u17.Ui.MainUI.UI.Game:FindFirstChild("TurnOrder");
    local u18;

    if TurnOrder then
        u18 = TurnOrder:FindFirstChild("OmenSigil");
    else
        u18 = TurnOrder;
    end;

    if not u18 then
        return;
    end;

    u17.FightSigil = u18;
    u18.MouseEnter:Connect(function() -- Line: 57
        -- upvalues: u18 (copy)
        if u18.Card:GetAttribute("Ready") then
            u18.Card.Visible = true;
        end;
    end);
    u18.MouseLeave:Connect(function() -- Line: 62
        -- upvalues: u18 (copy)
        u18.Card.Visible = false;
    end);
    task.spawn(function() -- Line: 65
        -- upvalues: ReplicatedStorage (ref), u17 (copy), TurnOrder (copy)
        local GameFolder = ReplicatedStorage:WaitForChild("GameFolder", 30);

        if GameFolder then
            GameFolder:GetAttributeChangedSignal("OmenInfo"):Connect(function() -- Line: 68
                -- upvalues: u17 (ref)
                u17:RefreshFight();
            end);
            u17:BindRamp(GameFolder, TurnOrder);
        end;

        u17:RefreshFight();
    end);
end;

function u14.BindRamp(p19, u20, p21) -- Line: 77
    local Channel = p21:FindFirstChild("Channel");

    if Channel then
        Channel = Channel:FindFirstChild("Round");
    end;

    if not Channel then
        return;
    end;

    local u22 = nil;
    local u23 = false;

    local function tail(p24) -- Line: 83
        return `<font color="#a8a090">  ·  </font><font color="#bcd46a">BLIGHT +{p24}%</font>`;
    end;

    local function apply() -- Line: 86
        -- upvalues: u23 (ref), u20 (copy), Channel (copy), u22 (ref)
        if u23 then
            return;
        end;

        u23 = true;
        local Attribute = u20:GetAttribute("BlightRamp");
        local Text = Channel.Text;

        if u22 then
            local string_find_ret = string.find(Text, `<font color="#a8a090">  ·  </font><font color="#bcd46a">BLIGHT +{u22}%</font>`, 1, true);

            if string_find_ret then
                local string_sub_ret = string.sub(Text, 1, string_find_ret - 1);
                local v25 = string_find_ret + #`<font color="#a8a090">  ·  </font><font color="#bcd46a">BLIGHT +{u22}%</font>`;
                Text = string_sub_ret .. string.sub(Text, v25);
            end;
        end;

        u22 = nil;

        if type(Attribute) == "number" and Attribute > 0 then
            Channel.RichText = true;
            Text = Text .. `<font color="#a8a090">  ·  </font><font color="#bcd46a">BLIGHT +{Attribute}%</font>`;
            u22 = Attribute;
        end;

        if Channel.Text ~= Text then
            Channel.Text = Text;
        end;

        u23 = false;
    end;

    u20:GetAttributeChangedSignal("BlightRamp"):Connect(apply);
    Channel:GetPropertyChangedSignal("Text"):Connect(apply);
    apply();
end;

function u14.RefreshFight(p26) -- Line: 113
    -- upvalues: u1 (copy)
    local FightSigil = p26.FightSigil;

    if not FightSigil then
        return;
    end;

    local v27 = p26.Ui:CurrentOmens()[1];
    FightSigil.Visible = v27 ~= nil;
    FightSigil.Card.Visible = false;
    FightSigil.Card:SetAttribute("Ready", v27 ~= nil);

    if not v27 then
        return;
    end;

    local Colour = v27.Colour;
    local v28;

    if type(Colour) == "table" and #Colour == 3 then
        v28 = Color3.fromRGB(Colour[1], Colour[2], Colour[3]);
    else
        v28 = u1.Pick;
    end;

    FightSigil.Glow.ImageColor3 = v28;
    FightSigil.Icon.Image = v27.Sigil and ("rbxassetid://" .. tostring(v27.Sigil) or "rbxassetid://122434627693921") or "rbxassetid://122434627693921";
    FightSigil.Icon.ImageColor3 = v28:Lerp(u1.White, 0.4);
    local Content = FightSigil.Card.OmenCard.Content;
    Content.Top.OmenName.Text = v27.Name or "Omen";
    Content.Description.Text = v27.Description or "";
    Content.Boon.Text = v27.Boon and ("Boon: " .. v27.Boon or "") or "";
    Content.Boon.Visible = v27.Boon ~= nil;
    Content.Bane.Text = v27.Bane and ("Bane: " .. v27.Bane or "") or "";
    Content.Bane.Visible = v27.Bane ~= nil;
    local Emblem = FightSigil.Card.OmenCard.Emblem;
    Emblem.Icon.Image = FightSigil.Icon.Image;
    Emblem.Icon.ImageColor3 = FightSigil.Icon.ImageColor3;
    Emblem.Glow.ImageColor3 = v28;
end;

function u14.Play(p29, p30) -- Line: 138
    local v31 = p29.Ui.Wilds and p29.Ui.Wilds.Fx;

    if v31 then
        v31:Play(p30);
    end;
end;

function u14.Hide(p32) -- Line: 145
    p32.Root.Visible = false;
    local Paths = p32.Stage.Paths;

    for _, v in { "Cards", "Retreat", "RetreatCaption", "RetreatVotes" } do
        local v33 = Paths:FindFirstChild(v);

        if v33 then
            v33.Visible = true;
        end;
    end;
end;

function u14.Dress(p34, p35, p36) -- Line: 156
    -- upvalues: u1 (copy), KeywordTips (copy)
    local Colour = p36.Colour;
    local v37;

    if type(Colour) == "table" and #Colour == 3 then
        v37 = Color3.fromRGB(Colour[1], Colour[2], Colour[3]);
    else
        v37 = u1.Pick;
    end;

    p35.Ribbon.NameLabel.Text = p36.Name or "";
    p35.Flavour.Text = p36.Description or "";
    p35.Boon.Text.Text = KeywordTips.Mark(p36.Boon or "");
    p35.Price.Text.Text = KeywordTips.Mark(p36.Bane or "");
    KeywordTips.Bind(p35.Boon.Text, {
        Anchor = p35
    });
    KeywordTips.Bind(p35.Price.Text, {
        Anchor = p35
    });
    p35.Medal.Icon.Image = p36.Sigil and ("rbxassetid://" .. tostring(p36.Sigil) or "rbxassetid://122434627693921") or "rbxassetid://122434627693921";
    local Icon = p35.Medal.Icon;
    local v38;

    if p36.Sigil then
        v38 = v37:Lerp(u1.White, 0.4) or v37;
    else
        v38 = v37;
    end;

    Icon.ImageColor3 = v38;
    p35.ArtGlow.ImageColor3 = v37;
    p35.CardAccent.ImageColor3 = v37;
    p35.Sworn.Visible = false;
end;

function u14.Setup(p39, p40) -- Line: 171
    -- upvalues: u4 (copy), Storage (copy), u3 (copy), u2 (copy), u5 (copy), u1 (copy)
    local Ui = p39.Ui;
    local v41 = p40 or {};
    p39.Token = (p39.Token or 0) + 1;
    p39.SavedPathCards = Ui.LastPathCards;
    Ui.VoteMode = "Omens";
    Ui.VoteInfo = {};
    Ui.VoteLabels = {};
    Ui.PathStyles = {};
    Ui.PathCards = {};
    Ui.HoveredPath = nil;
    Ui.EventOptions = {};
    p39.Hovered = nil;

    if Ui.Oaths then
        Ui.Oaths.Root.Visible = false;
    end;

    p39.Stage.Event.Visible = false;
    local Paths = p39.Stage.Paths;
    Paths.Visible = true;

    for _, v in u4 do
        local v42 = Paths:FindFirstChild(v);

        if v42 then
            v42.Visible = false;
        end;
    end;

    p39.Root.Visible = true;
    p39.Root.Caption.Text = "";
    p39.Root.Plate.NameLabel.Text = v41.Zone or "The Road";

    if Ui.Wilds and Ui.Wilds.FillEffects then
        Ui.Wilds:FillEffects(p39.Root.Plate.Effects, {});
    end;

    Ui:RefreshVoteHeader(Ui.VoteInfo, "Choose an omen for the road");

    for _, child in p39.Root.Cards:GetChildren() do
        child:Destroy();
    end;

    p39.Cards = {};
    p39.Infos = v41.Cards or {};
    local v43 = #p39.Infos;

    for i, v in p39.Infos do
        local v44 = Storage.UI.OmenVoteTemplate:Clone();
        v44.Name = "Omen" .. i;
        v44.Position = UDim2.new(0.5, (i - (v43 + 1) / 2) * 390, 0, (u3[v43] or {})[i] or 4);
        v44.Rotation = (u2[v43] or {})[i] or 0;
        v44:SetAttribute("Home", v44.Position);
        v44:SetAttribute("Tilt", v44.Rotation);
        v44.Pop.Scale = 1;
        v44.ZIndex = v43 % 2 == 1 and i == (v43 + 1) / 2 and 3 or 2;
        p39:Dress(v44, v);
        v44.Numeral.Text = u5[i] or tostring(i);
        v44.Parent = p39.Root.Cards;
        p39.Cards[i] = v44;
        Ui.VoteLabels[i] = v.Name;
        local PathStyles = Ui.PathStyles;
        local v45 = {};
        local Colour = v.Colour;
        local v46;

        if type(Colour) == "table" and #Colour == 3 then
            v46 = Color3.fromRGB(Colour[1], Colour[2], Colour[3]);
        else
            v46 = u1.Pick;
        end;

        v45.Colour = v46;
        PathStyles[i] = v45;
        p39:Bind(v44, i);
    end;

    p39:Deal();
    Ui:ScaleVoteScreens();
    Ui:RenderVotes();
end;

function u14.Bind(u47, p48, u49) -- Line: 232
    -- upvalues: FunctionUtils (copy)
    local Ui = u47.Ui;

    local function cast() -- Line: 234
        -- upvalues: Ui (copy), u47 (copy), u49 (copy)
        if Ui.VoteMode ~= "Omens" then
            return;
        end;

        u47:Play("Click");
        Ui.PlayerClient.PlayerRequest:FireServer("SetVote", u49);
    end;

    FunctionUtils:SetupConnect(Ui, "OmenCard" .. u49, p48.Button.Activated:Connect(cast));
    FunctionUtils:SetupConnect(Ui, "OmenVote" .. u49, p48.Vote.Activated:Connect(cast));
    local u50 = {};

    local function setHover(p51, p52) -- Line: 242
        -- upvalues: u50 (copy), u47 (copy), u49 (copy)
        if p52 and not next(u50) then
            u47:Play("Hover");
        end;

        u50[p51] = p52 or nil;

        if next(u50) then
            u47.Hovered = u49;
        elseif u47.Hovered == u49 then
            u47.Hovered = nil;
        end;

        u47:Style(u49);
    end;

    for _, v in { "Button", "Vote" } do
        FunctionUtils:SetupConnect(Ui, "OmenEnter" .. v .. u49, p48[v].MouseEnter:Connect(function() -- Line: 255
            -- upvalues: setHover (copy), v (copy)
            setHover(v, true);
        end));
        FunctionUtils:SetupConnect(Ui, "OmenLeave" .. v .. u49, p48[v].MouseLeave:Connect(function() -- Line: 258
            -- upvalues: v (copy), u50 (copy), u47 (copy), u49 (copy)
            u50[v] = nil;

            if next(u50) then
                u47.Hovered = u49;
            elseif u47.Hovered == u49 then
                u47.Hovered = nil;
            end;

            u47:Style(u49);
        end));
    end;
end;

function u14.Deal(p53) -- Line: 264
    -- upvalues: TweenService (copy)
    p53:Play("CardFlight");

    for i, v in p53.Cards do
        local Attribute = v:GetAttribute("Home");
        local Attribute2 = v:GetAttribute("Tilt");
        v.Position = Attribute + UDim2.fromOffset(0, 220);
        v.Rotation = Attribute2 + (i - (#p53.Cards + 1) / 2) * 9;
        v.Pop.Scale = 0.6;
        task.delay(0.08 + (i - 1) * 0.09, function() -- Line: 272
            -- upvalues: v (copy), Attribute (copy), Attribute2 (copy), TweenService (ref)
            if v.Parent then
                local v54 = {
                    Position = Attribute,
                    Rotation = Attribute2
                };
                TweenService:Create(v, TweenInfo.new(0.55, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v54):Play();
                TweenService:Create(v.Pop, TweenInfo.new(0.5, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
                    Scale = 1
                }):Play();
            end;
        end);
    end;
end;

function u14.Style(p55, p56) -- Line: 281
    -- upvalues: LocalPlayer (copy), u1 (copy)
    local v57 = p55.Cards[p56];

    if not v57 then
        return;
    end;

    local Ui = p55.Ui;
    local v58;

    if Ui.VoteMode == "Omens" then
        v58 = Ui:GetPlayerVote(LocalPlayer.Name) == p56;
    else
        v58 = false;
    end;

    local v59 = p55.Hovered == p56;
    local v60 = p55.Infos[p56] and p55.Infos[p56].Colour;
    local v61;

    if type(v60) == "table" and #v60 == 3 then
        v61 = Color3.fromRGB(v60[1], v60[2], v60[3]);
    else
        v61 = u1.Pick;
    end;

    local Vote = v57.Vote;
    v57.Highlight.Visible = v58;
    Vote.Frame.ImageColor3 = v58 and u1.Pick or (v59 and u1.White or u1.Frame);
    Vote.Accent.ImageColor3 = v58 and u1.Pick or (v59 and v61 and v61 or u1.Muted);
    Vote.Row.Check.Visible = v58;
    Vote.Row.Title.Text = v58 and "CHOSEN" or "CHOOSE";
    Vote.Row.Title.TextColor3 = v58 and u1.Pick or u1.Text;
    v57.CardFrame.ImageColor3 = v59 and u1.White or u1.Frame;
end;

function u14.Render(p62, p63) -- Line: 298
    -- upvalues: LocalPlayer (copy)
    local Ui = p62.Ui;
    local PlayerVote = Ui:GetPlayerVote(LocalPlayer.Name);

    for i, v in p62.Cards do
        Ui:FillSeals(v.Seals, p63[i], 40);
        p62:Style(i);
        local v64;

        if #p62.Cards % 2 == 1 then
            v64 = i == (#p62.Cards + 1) / 2;
        else
            v64 = false;
        end;

        v.ZIndex = PlayerVote == i and 4 or (v64 and 3 or 2);
    end;

    Ui:RefreshVoteParty();
end;

function u14.Chosen(u65, p66, p67, p68) -- Line: 310
    -- upvalues: TweenService (copy), u1 (copy)
    local u69 = u65.Cards[p66];

    if not u69 then
        return;
    end;

    local Token = u65.Token;

    local function live() -- Line: 314
        -- upvalues: u65 (copy), Token (copy), u69 (copy)
        local v70;

        if u65.Token == Token then
            v70 = u65.Root.Visible and u69.Parent ~= nil;
        else
            v70 = false;
        end;

        return v70;
    end;

    u65.Ui.LastPathCards = u65.SavedPathCards;
    u65.SavedPathCards = nil;
    u65.Root.Caption.Text = p68 and "The road broke the tie" or "";

    for i, v in u65.Cards do
        v.Highlight.Visible = false;
        v.Vote.Visible = false;

        if i ~= p66 then
            local v71 = {
                Position = v:GetAttribute("Home") + UDim2.fromOffset(0, 160),
                Rotation = v.Rotation + (i < p66 and -8 or 8)
            };
            TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v71):Play();
            TweenService:Create(v.Pop, TweenInfo.new(0.5, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), {
                Scale = 0.7
            }):Play();
            task.delay(0.5, function() -- Line: 327
                -- upvalues: v (copy)
                if v.Parent then
                    v.Visible = false;
                end;
            end);
        end;
    end;

    u69.ZIndex = 5;
    local v72 = {
        Rotation = 0,
        Position = UDim2.new(0.5, 0, 0, 0)
    };
    TweenService:Create(u69, TweenInfo.new(0.6, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v72):Play();
    TweenService:Create(u69.Pop, TweenInfo.new(0.6, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
        Scale = 1.08
    }):Play();
    u69.Highlight.Visible = true;
    local Glow = u69.Highlight.Glow;
    local v73 = u65.Infos[p66] and u65.Infos[p66].Colour;
    local v74;

    if type(v73) == "table" and #v73 == 3 then
        v74 = Color3.fromRGB(v73[1], v73[2], v73[3]);
    else
        v74 = u1.Pick;
    end;

    Glow.ImageColor3 = v74;
    task.delay(0.55, function() -- Line: 339
        -- upvalues: u69 (copy), TweenService (ref), u65 (copy)
        if not u69.Parent then
            return;
        end;

        local Sworn = u69.Sworn;
        Sworn.Visible = true;
        Sworn.Pop.Scale = 2.2;
        Sworn.Stamp.TextTransparency = 1;
        TweenService:Create(Sworn.Pop, TweenInfo.new(0.32, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 1
        }):Play();
        TweenService:Create(Sworn.Stamp, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            TextTransparency = 0
        }):Play();
        u65:Play("Stamp");
    end);
    task.delay(1.7, function() -- Line: 349
        -- upvalues: u65 (copy), Token (copy), u69 (copy), TweenService (ref)
        local v75;

        if u65.Token == Token then
            v75 = u65.Root.Visible and u69.Parent ~= nil;
        else
            v75 = false;
        end;

        if not v75 then
            return;
        end;

        local v76 = {
            Position = UDim2.new(0.5, 0, 0, 260)
        };
        TweenService:Create(u69, TweenInfo.new(0.45, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v76):Play();
        TweenService:Create(u69.Pop, TweenInfo.new(0.45, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 0.6
        }):Play();
    end);
    task.delay(2.15, function() -- Line: 354
        -- upvalues: u65 (copy), Token (copy), u69 (copy)
        local v77;

        if u65.Token == Token then
            v77 = u65.Root.Visible and u69.Parent ~= nil;
        else
            v77 = false;
        end;

        if v77 then
            u65:Hide();
        end;
    end);
end;

return u14;
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local OathData = require(ReplicatedStorage.Data.OathData);
local EffectData = require(ReplicatedStorage.Data.EffectData);
local FunctionUtils = require(ReplicatedStorage.Classes.FunctionUtils);
local KeywordTips = require(ReplicatedStorage.Classes.KeywordTips);
local LocalPlayer = Players.LocalPlayer;
local Storage = ReplicatedStorage.Storage;
local u1 = {
    Frame = Color3.fromRGB(255, 246, 226),
    Violet = Color3.fromRGB(200, 170, 255),
    Text = Color3.fromRGB(242, 234, 215),
    Muted = Color3.fromRGB(148, 141, 126),
    White = Color3.new(1, 1, 1),
    Gold = Color3.fromRGB(250, 214, 140)
};
local u2 = { { 0 }, { -2, 2 }, { -3, 0, 3 }, { -4, -1.4, 1.4, 4 }, { -5, -2.5, 0, 2.5, 5 } };
local u3 = { { 4 }, { 16, 16 }, { 28, 4, 28 }, { 34, 10, 10, 34 }, { 40, 16, 4, 16, 40 } };
local u4 = {
    [4] = 296
};
local u5 = {
    [4] = 0.84
};
local u6 = {
    Plain = {
        Unsworn = 764,
        Votes = 826,
        Caption = 712
    },
    Kept = {
        Unsworn = 800,
        Votes = 862,
        Caption = 914
    }
};
local u7 = { "Cards", "Omen", "OmenCaption", "VowBadge", "Retreat", "RetreatCaption", "RetreatVotes", "Rest", "RestCaption", "RestVotes", "Redraw", "RedrawCaption" };

local function tween(p8, p9, p10, p11, p12, p13) -- Line: 32
    -- upvalues: TweenService (copy)
    local v14 = TweenService:Create(p8, TweenInfo.new(p9, p11 or Enum.EasingStyle.Quad, p12 or Enum.EasingDirection.Out, 0, false, p13 or 0), p10);
    v14:Play();

    return v14;
end;

local function tint(p15) -- Line: 38
    return Color3.fromRGB(p15.Tint[1], p15.Tint[2], p15.Tint[3]);
end;

local function format(p16) -- Line: 42
    -- upvalues: EffectData (copy), OathData (copy)
    local success, result = pcall(EffectData.FormatTemplate, p16, {});

    return success and result and result or OathData.Plain(p16);
end;

local u17 = {};
u17.__index = u17;

function u17.new(p18) -- Line: 50
    -- upvalues: u17 (copy)
    local v19 = setmetatable({}, u17);
    v19.Ui = p18;
    v19.Stage = p18.MainUI.UI.Voting.Stage;
    v19.Root = v19.Stage:WaitForChild("Oaths");
    v19.Cards = {};
    v19.Ids = {};
    v19.Hovered = nil;

    return v19;
end;

function u17.Play(p20, p21) -- Line: 61
    local v22 = p20.Ui.Wilds and p20.Ui.Wilds.Fx;

    if v22 then
        v22:Play(p21);
    end;
end;

function u17.Hide(p23) -- Line: 68
    p23.Root.Visible = false;
    local Paths = p23.Stage.Paths;

    for _, v in { "Cards", "Retreat", "RetreatCaption", "RetreatVotes" } do
        local v24 = Paths:FindFirstChild(v);

        if v24 then
            v24.Visible = true;
        end;
    end;
end;

function u17.RenderPlate(p25, p26) -- Line: 79
    -- upvalues: OathData (copy)
    local Plate = p25.Root.Plate;
    local v27 = {};
    local v28 = not p26.Keep and p26.Last and OathData.Get(p26.Last);

    if v28 then
        local v29 = {
            Good = false,
            Text = "LAST CAMP: " .. string.upper(v28.Name)
        };
        table.insert(v27, v29);
    end;

    if #(p26.Cards or {}) > OathData.DealCount then
        table.insert(v27, {
            Text = "FOURTH STONE",
            Good = true
        });
    end;

    if p25.Ui.Wilds and p25.Ui.Wilds.FillEffects then
        p25.Ui.Wilds:FillEffects(Plate.Effects, v27);
    end;

    p25.Root.Caption.Text = "";
end;

function u17.Dress(p30, p31, p32, p33) -- Line: 95
    -- upvalues: OathData (copy), KeywordTips (copy), EffectData (copy)
    local Color3_fromRGB_ret = Color3.fromRGB(p32.Tint[1], p32.Tint[2], p32.Tint[3]);
    p31.Numeral.Text = p32.Numeral;
    p31.Tag.Text = p32.Tag;
    p31.Tag.TextColor3 = Color3_fromRGB_ret;
    p31.Ribbon.NameLabel.Text = p32.Name;
    local v34, v35 = OathData.CardText(p32, p33);
    p31.Boon.Label.Text = p32.Kind == "Tenet" and "TOLL" or (p32.Kind == "Rite" and "RITE" or "BOON");
    p31.Price.Label.Text = p32.Line and "BREAK" or "PRICE";
    local Text = p31.Boon.Text;
    local Mark = KeywordTips.Mark;
    local success, result = pcall(EffectData.FormatTemplate, v34, {});
    Text.Text = Mark(success and result and result or OathData.Plain(v34));
    local Text2 = p31.Price.Text;
    local Mark2 = KeywordTips.Mark;
    local success2, result2 = pcall(EffectData.FormatTemplate, v35, {});
    Text2.Text = Mark2(success2 and result2 and result2 or OathData.Plain(v35));
    KeywordTips.Bind(p31.Boon.Text, {
        Anchor = p31
    });
    KeywordTips.Bind(p31.Price.Text, {
        Anchor = p31
    });
    p31.Art.Image = p32.Art or "";
    p31.ArtGlow.ImageColor3 = Color3_fromRGB_ret;
    p31.CardAccent.ImageColor3 = Color3_fromRGB_ret;
    p31.Sworn.Visible = false;
    p31.Sworn.Stamp.Text = "Sworn";
end;

function u17.Setup(p36, p37) -- Line: 115
    -- upvalues: u7 (copy), OathData (copy), Storage (copy), u6 (copy), u4 (copy), u5 (copy), u3 (copy), u2 (copy)
    local Ui = p36.Ui;
    local v38 = p37 or {};
    Ui.VoteMode = "Oaths";
    Ui.VoteInfo = v38.Info or {};
    Ui.VoteLabels = {};
    Ui.PathStyles = {};
    Ui.PathCards = {};
    Ui.HoveredPath = nil;
    Ui.EventOptions = {};
    p36.Hovered = nil;
    p36.Stage.Event.Visible = false;
    local Paths = p36.Stage.Paths;
    Paths.Visible = true;

    for _, v in u7 do
        local v39 = Paths:FindFirstChild(v);

        if v39 then
            v39.Visible = false;
        end;
    end;

    p36.Root.Visible = true;
    Ui:RefreshVoteHeader(Ui.VoteInfo, "Swear an oath for the road");
    p36:RenderPlate(v38);

    for _, child in p36.Root.Cards:GetChildren() do
        child:Destroy();
    end;

    if p36.KeptCard then
        p36.KeptCard:Destroy();
        p36.KeptCard = nil;
    end;

    p36.Cards = {};
    p36.Ids = {};
    p36.Slots = {};
    local v40;

    if v38.Keep then
        v40 = v38.KeepIndex or nil;
    else
        v40 = nil;
    end;

    p36.KeepIndex = v40;
    p36.UnswornIndex = v38.UnswornIndex;
    local v41 = {};
    local v42 = p36.KeepIndex and OathData.Get(v38.Keep);

    if v42 then
        local KeepIndex = p36.KeepIndex;
        local v43 = Storage.UI.OathCardTemplate:Clone();
        v43.Name = "Oath" .. KeepIndex;
        v43.Position = UDim2.fromOffset(222, 292);
        v43.Rotation = 0;
        v43:SetAttribute("Home", v43.Position);
        v43:SetAttribute("Tilt", 0);
        v43:SetAttribute("Scale", 0.78);
        v43:SetAttribute("Slot", 0);
        v43:SetAttribute("Kept", true);
        v43.Pop.Scale = 0.78;
        v43.ZIndex = 3;
        p36:Dress(v43, v42, v38.Soft == true);
        v43.Parent = p36.Root;
        p36.KeptCard = v43;
        p36.Cards[KeepIndex] = v43;
        p36.Ids[KeepIndex] = v38.Keep;
        p36.Slots[KeepIndex] = 0;
        Ui.VoteLabels[KeepIndex] = "Keep " .. v42.Name;
        Ui.PathStyles[KeepIndex] = {
            Colour = Color3.fromRGB(v42.Tint[1], v42.Tint[2], v42.Tint[3])
        };
        p36:Bind(v43, KeepIndex);
    end;

    local v44 = v42 and u6.Kept or u6.Plain;
    p36.Root.Plate.Visible = v42 == nil;
    p36.Root.Caption.Position = UDim2.fromOffset(p36.Root.Caption.Position.X.Offset, v44.Caption);
    local Unsworn = p36.Root:FindFirstChild("Unsworn");
    local UnswornVotes = p36.Root:FindFirstChild("UnswornVotes");

    if Unsworn and UnswornVotes then
        Unsworn.Position = UDim2.fromOffset(Unsworn.Position.X.Offset, v44.Unsworn);
        UnswornVotes.Position = UDim2.fromOffset(UnswornVotes.Position.X.Offset, v44.Votes);
    end;

    for i, v in v38.Cards or {} do
        table.insert(v41, {
            Index = i,
            Id = v
        });
    end;

    local v45 = #v41;
    local v46 = u4[v45] or 390;
    local v47 = u5[v45] or 1;

    for i, v in v41 do
        local v48 = OathData.Get(v.Id);

        if v48 then
            local Index = v.Index;
            local v49 = Storage.UI.OathCardTemplate:Clone();
            v49.Name = "Oath" .. Index;
            v49.Position = UDim2.new(0.5, (i - (v45 + 1) / 2) * v46, 0, (u3[v45] or {})[i] or 4);
            v49.Rotation = (u2[v45] or {})[i] or 0;
            v49:SetAttribute("Home", v49.Position);
            v49:SetAttribute("Tilt", v49.Rotation);
            v49:SetAttribute("Scale", v47);
            v49:SetAttribute("Slot", i);
            v49:SetAttribute("Kept", v.Kept or nil);
            v49.Pop.Scale = v47;
            local v50;

            if v45 % 2 == 1 then
                v50 = i == (v45 + 1) / 2;
            else
                v50 = false;
            end;

            v49.ZIndex = v50 and 3 or 2;
            p36:Dress(v49, v48, v38.Soft == true);
            v49.Parent = p36.Root.Cards;
            p36.Cards[Index] = v49;
            p36.Ids[Index] = v.Id;
            p36.Slots[Index] = i;
            Ui.VoteLabels[Index] = v.Kept and "Keep " .. v48.Name or v48.Name;
            Ui.PathStyles[Index] = {
                Colour = Color3.fromRGB(v48.Tint[1], v48.Tint[2], v48.Tint[3])
            };
            p36:Bind(v49, Index);
        end;
    end;

    p36:SetupUnsworn();
    p36:Deal();
    Ui:ScaleVoteScreens();
    Ui:RenderVotes();
end;

function u17.Bind(u51, p52, u53) -- Line: 222
    -- upvalues: FunctionUtils (copy)
    local Ui = u51.Ui;

    local function cast() -- Line: 224
        -- upvalues: Ui (copy), u51 (copy), u53 (copy)
        if Ui.VoteMode ~= "Oaths" then
            return;
        end;

        u51:Play("Click");
        Ui.PlayerClient.PlayerRequest:FireServer("SetVote", u53);
    end;

    FunctionUtils:SetupConnect(Ui, "OathCard" .. u53, p52.Button.Activated:Connect(cast));
    FunctionUtils:SetupConnect(Ui, "OathVote" .. u53, p52.Vote.Activated:Connect(cast));
    local u54 = {};

    local function setHover(p55, p56) -- Line: 232
        -- upvalues: u54 (copy), u51 (copy), u53 (copy)
        if p56 and not next(u54) then
            u51:Play("Hover");
        end;

        u54[p55] = p56 or nil;

        if next(u54) then
            u51.Hovered = u53;
        elseif u51.Hovered == u53 then
            u51.Hovered = nil;
        end;

        u51:Style(u53);
    end;

    for _, v in { "Button", "Vote" } do
        FunctionUtils:SetupConnect(Ui, "OathEnter" .. v .. u53, p52[v].MouseEnter:Connect(function() -- Line: 245
            -- upvalues: setHover (copy), v (copy)
            setHover(v, true);
        end));
        FunctionUtils:SetupConnect(Ui, "OathLeave" .. v .. u53, p52[v].MouseLeave:Connect(function() -- Line: 248
            -- upvalues: v (copy), u54 (copy), u51 (copy), u53 (copy)
            u54[v] = nil;

            if next(u54) then
                u51.Hovered = u53;
            elseif u51.Hovered == u53 then
                u51.Hovered = nil;
            end;

            u51:Style(u53);
        end));
    end;
end;

function u17.SetupUnsworn(u57) -- Line: 254
    -- upvalues: FunctionUtils (copy)
    local Ui = u57.Ui;
    local Unsworn = u57.Root:FindFirstChild("Unsworn");
    local UnswornVotes = u57.Root:FindFirstChild("UnswornVotes");

    if not (Unsworn and UnswornVotes) then
        return;
    end;

    local UnswornIndex = u57.UnswornIndex;
    Unsworn.Visible = UnswornIndex ~= nil;
    UnswornVotes.Visible = UnswornIndex ~= nil;
    Unsworn.Active = true;

    if not UnswornIndex then
        return;
    end;

    if not u57.UnswornFx and (Ui.Wilds and Ui.Wilds.Fx) then
        u57.UnswornFx = true;
        Ui.Wilds.Fx:Attach(Unsworn, {
            Scale = 1.04,
            Press = 0.95,
            Frames = { Unsworn.Border }
        });
    end;

    Ui.VoteLabels[UnswornIndex] = "Stay unsworn";
    FunctionUtils:SetupConnect(Ui, "OathUnsworn", Unsworn.Activated:Connect(function() -- Line: 268
        -- upvalues: Ui (copy), u57 (copy)
        if Ui.VoteMode ~= "Oaths" or not u57.UnswornIndex then
            return;
        end;

        Ui.PlayerClient.PlayerRequest:FireServer("SetVote", u57.UnswornIndex);
    end));
    u57:StyleUnsworn();
end;

function u17.StyleUnsworn(p58) -- Line: 275
    -- upvalues: LocalPlayer (copy), u1 (copy)
    local Unsworn = p58.Root:FindFirstChild("Unsworn");

    if not (Unsworn and p58.UnswornIndex) then
        return;
    end;

    local v59;

    if p58.Ui.VoteMode == "Oaths" then
        v59 = p58.Ui:GetPlayerVote(LocalPlayer.Name) == p58.UnswornIndex;
    else
        v59 = false;
    end;

    local v60 = v59 and u1.Violet or Unsworn:GetAttribute("BaseBorder");
    Unsworn.Border:SetAttribute("Base", v60);
    Unsworn.Border.ImageColor3 = v60;
    Unsworn.Row.Title.TextColor3 = v59 and u1.Violet or Unsworn:GetAttribute("BaseTitle");
    Unsworn.Row.Icon.ImageColor3 = v59 and u1.Violet or Unsworn:GetAttribute("BaseIcon");
end;

function u17.Deal(p61) -- Line: 286
    -- upvalues: TweenService (copy)
    p61:Play("CardFlight");

    for i, v in p61.Cards do
        local Attribute = v:GetAttribute("Home");
        local Attribute2 = v:GetAttribute("Tilt");
        local u62 = v:GetAttribute("Scale") or 1;
        v.Position = Attribute + UDim2.fromOffset(0, 220);
        local v63 = v:GetAttribute("Slot") or i;
        local v64 = #p61.Root.Cards:GetChildren();
        v.Rotation = Attribute2 + (v63 == 0 and 0 or (v63 - (v64 + 1) / 2) * 9);
        v.Pop.Scale = u62 * 0.6;
        task.delay(math.max(0, v63 - 1) * 0.09 + 0.08, function() -- Line: 297
            -- upvalues: v (copy), Attribute (copy), Attribute2 (copy), TweenService (ref), u62 (copy)
            if v.Parent then
                local v65 = {
                    Position = Attribute,
                    Rotation = Attribute2
                };
                TweenService:Create(v, TweenInfo.new(0.55, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v65):Play();
                local v66 = {
                    Scale = u62
                };
                TweenService:Create(v.Pop, TweenInfo.new(0.5, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v66):Play();
            end;
        end);
    end;
end;

function u17.Style(p67, p68) -- Line: 306
    -- upvalues: LocalPlayer (copy), OathData (copy), u1 (copy)
    local v69 = p67.Cards[p68];

    if not v69 then
        return;
    end;

    local Ui = p67.Ui;
    local v70;

    if Ui.VoteMode == "Oaths" then
        v70 = Ui:GetPlayerVote(LocalPlayer.Name) == p68;
    else
        v70 = false;
    end;

    local v71 = p67.Hovered == p68;
    local v72 = OathData.Get(p67.Ids[p68]);
    local v73 = v72 and Color3.fromRGB(v72.Tint[1], v72.Tint[2], v72.Tint[3]) or u1.Frame;
    local Vote = v69.Vote;
    v69.Highlight.Visible = v70;
    Vote.Frame.ImageColor3 = v70 and u1.Violet or (v71 and u1.White or u1.Frame);
    Vote.Accent.ImageColor3 = v70 and u1.Violet or (v71 and v73 and v73 or u1.Muted);
    Vote.Row.Check.Visible = v70;
    Vote.Row.Title.Text = v70 and "VOTED" or (v69:GetAttribute("Kept") and "KEEP" or "SWEAR");
    Vote.Row.Title.TextColor3 = v70 and u1.Violet or u1.Text;
    v69.CardFrame.ImageColor3 = v71 and u1.White or u1.Frame;
end;

function u17.Render(p74, p75) -- Line: 324
    -- upvalues: LocalPlayer (copy)
    local Ui = p74.Ui;
    local PlayerVote = Ui:GetPlayerVote(LocalPlayer.Name);
    local v76 = #p74.Root.Cards:GetChildren();

    for i, v in p74.Cards do
        Ui:FillSeals(v.Seals, p75[i], 40);
        p74:Style(i);
        local v77 = v:GetAttribute("Slot") or i;
        local v78;

        if v76 % 2 == 1 then
            v78 = v77 == (v76 + 1) / 2;
        else
            v78 = false;
        end;

        v.ZIndex = PlayerVote == i and 4 or (v78 and 3 or 2);
    end;

    local UnswornVotes = p74.Root:FindFirstChild("UnswornVotes");

    if UnswornVotes and p74.UnswornIndex then
        Ui:FillSeals(UnswornVotes, p75[p74.UnswornIndex], 36);
        p74:StyleUnsworn();
    end;

    Ui:RefreshVoteParty();
end;

function u17.Sworn(u79, p80, p81, p82) -- Line: 343
    -- upvalues: TweenService (copy), u1 (copy)
    local u83 = u79.Cards[p80];
    local Unsworn = u79.Root:FindFirstChild("Unsworn");

    if Unsworn then
        Unsworn.Active = false;
    end;

    if not u83 then
        if not u79.UnswornIndex or p80 ~= u79.UnswornIndex then
            return;
        end;

        u79.Root.Caption.Text = p82 and "The shrine broke the tie" or "The party stays unsworn";

        for _, v in u79.Cards do
            v.Highlight.Visible = false;
            v.Vote.Visible = false;
            local v84 = {
                Position = v:GetAttribute("Home") + UDim2.fromOffset(0, 160)
            };
            TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v84):Play();
            local Pop = v.Pop;
            local v85 = {
                Scale = (v:GetAttribute("Scale") or 1) * 0.7
            };
            TweenService:Create(Pop, TweenInfo.new(0.5, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v85):Play();
            task.delay(0.5, function() -- Line: 358
                -- upvalues: v (copy)
                if v.Parent then
                    v.Visible = false;
                end;
            end);
        end;

        if Unsworn then
            Unsworn.Border.ImageColor3 = u1.Gold;
            Unsworn.Row.Title.TextColor3 = u1.Gold;
            Unsworn.Row.Icon.ImageColor3 = u1.Gold;
        end;

        u79:Play("CardFlight");

        return;
    end;

    local v86 = u83:GetAttribute("Kept") == true;

    if Unsworn then
        Unsworn.Visible = false;
        local UnswornVotes = u79.Root:FindFirstChild("UnswornVotes");

        if UnswornVotes then
            UnswornVotes.Visible = false;
        end;
    end;

    u79.Root.Caption.Text = p82 and "The shrine broke the tie" or (v86 and "Kept by the party" or "Sworn by the party");
    u83.Sworn.Stamp.Text = v86 and "Kept" or "Sworn";
    local v87 = u83:GetAttribute("Slot") or p80;

    for i, v in u79.Cards do
        v.Highlight.Visible = false;
        v.Vote.Visible = false;

        if i ~= p80 then
            local Attribute = v:GetAttribute("Home");
            local v88 = v:GetAttribute("Slot") or i;
            local v89 = {
                Position = Attribute + UDim2.fromOffset(0, 160),
                Rotation = v.Rotation + (v88 < v87 and -8 or 8)
            };
            TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v89):Play();
            local Pop = v.Pop;
            local v90 = {
                Scale = (v:GetAttribute("Scale") or 1) * 0.7
            };
            TweenService:Create(Pop, TweenInfo.new(0.5, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v90):Play();
            task.delay(0.5, function() -- Line: 391
                -- upvalues: v (copy)
                if v.Parent then
                    v.Visible = false;
                end;
            end);
        end;
    end;

    u83.ZIndex = 5;
    local v91 = {
        Rotation = 0,
        Position = u83.Parent == u79.Root.Cards and UDim2.new(0.5, 0, 0, 0) or UDim2.new(0.5, 0, 0, u79.Root.Cards.Position.Y.Offset)
    };
    TweenService:Create(u83, TweenInfo.new(0.6, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), v91):Play();
    TweenService:Create(u83.Pop, TweenInfo.new(0.6, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
        Scale = 1.08
    }):Play();
    u83.Highlight.Visible = true;
    u83.Highlight.Glow.ImageColor3 = u1.Gold;
    task.delay(0.55, function() -- Line: 404
        -- upvalues: u83 (copy), TweenService (ref), u79 (copy)
        if not u83.Parent then
            return;
        end;

        local Sworn = u83.Sworn;
        Sworn.Visible = true;
        Sworn.Pop.Scale = 2.2;
        Sworn.Stamp.TextTransparency = 1;
        TweenService:Create(Sworn.Pop, TweenInfo.new(0.32, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 1
        }):Play();
        TweenService:Create(Sworn.Stamp, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            TextTransparency = 0
        }):Play();
        u79:Play("Stamp");
    end);
end;

return u17;
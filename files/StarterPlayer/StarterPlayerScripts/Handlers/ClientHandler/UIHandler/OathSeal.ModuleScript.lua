-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local InputMode = require(game:GetService("ReplicatedStorage"):WaitForChild("InputMode"));
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local OathData = require(ReplicatedStorage.Data.OathData);
local LocalPlayer = Players.LocalPlayer;
local GameFolder = ReplicatedStorage.GameFolder;
local u1 = {};
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(240, 196, 110);
local Color3_fromRGB_ret2 = Color3.fromRGB(232, 92, 74);
local Color3_fromRGB_ret3 = Color3.fromRGB(199, 160, 240);
local Color3_fromRGB_ret4 = Color3.fromRGB(143, 179, 232);
local Color3_fromRGB_ret5 = Color3.fromRGB(96, 92, 100);
local Color3_new_ret = Color3.new(0.788, 0.753, 0.659);
local Color3_fromRGB_ret6 = Color3.fromRGB(240, 232, 214);
local u2 = {
    OathCrown = {
        Image = "rbxassetid://124377790765286",
        Colour = Color3.fromRGB(240, 200, 110),
        Size = Vector2.new(11, 8)
    },
    OathPledge = {
        Image = "rbxassetid://130847959519116",
        Colour = Color3.fromRGB(143, 179, 232),
        Size = Vector2.new(11, 10)
    },
    OathPrey = {
        Image = "rbxassetid://119492722346990",
        Colour = Color3.fromRGB(232, 112, 95),
        Size = Vector2.new(11, 9)
    }
};
local u3 = {
    Rallied = "Rallied",
    Warded = "Warded",
    Mana = "Full Well",
    Evasive = "Light Feet",
    Cleansed = "Cleansed"
};

local function tween(p4, p5, p6, p7, p8) -- Line: 30
    -- upvalues: TweenService (copy)
    local v9 = TweenService:Create(p4, TweenInfo.new(p5, p7 or Enum.EasingStyle.Quad, p8 or Enum.EasingDirection.Out), p6);
    v9:Play();

    return v9;
end;

local function rgb(p10) -- Line: 36
    -- upvalues: Color3_fromRGB_ret (copy)
    return p10 and Color3.fromRGB(p10[1], p10[2], p10[3]) or Color3_fromRGB_ret;
end;

function u1.new(p11) -- Line: 40
    -- upvalues: u1 (copy)
    local v12 = setmetatable({}, u1);
    v12.Ui = p11;
    v12.Connects = {};
    v12.Marked = {};

    return v12;
end;

function u1.Ambience(p13) -- Line: 48
    -- upvalues: LocalPlayer (copy)
    return require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
end;

function u1.Play(u14, u15) -- Line: 52
    pcall(function() -- Line: 53
        -- upvalues: u14 (copy), u15 (copy)
        u14:Ambience():PlaySound(u15, true);
    end);
end;

function u1.Entry(p16) -- Line: 58
    -- upvalues: LocalPlayer (copy), OathData (copy)
    local Attribute = LocalPlayer:GetAttribute("Oath");

    return Attribute and OathData.Get(Attribute) or nil;
end;

function u1.Character(p17) -- Line: 63
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer.Character;
end;

function u1.DeckShown(p18) -- Line: 67
    local Deck = p18.Deck;

    if not Deck then
        return false;
    end;

    local Parent = Deck.Parent;
    local Panel = Deck:FindFirstChild("Panel");
    local v19 = Deck.Visible and (not Parent or (not Parent:IsA("GuiObject") or Parent.Visible)) and (not Panel or Panel.Visible);

    return v19;
end;

function u1.Clickable(p20) -- Line: 75
    -- upvalues: GameFolder (copy)
    local v21 = p20:Entry();
    local v22 = p20:Character();

    if not (v21 and v22) then
        return false;
    end;

    if v21.Id ~= "ShrineTithe" then
        local v23;

        if v21.Rite == nil then
            v23 = false;
        else
            v23 = v22:GetAttribute("OathRite") == "Ready";
        end;

        return v23;
    end;

    local v24 = not v22:GetAttribute("OathBroken") and v22:GetAttribute("OathPaid") ~= GameFolder:GetAttribute("Turn");

    return v24;
end;

function u1.Bind(u25, u26) -- Line: 85
    -- upvalues: TweenService (copy), UserInputService (copy), LocalPlayer (copy), GameFolder (copy), ReplicatedStorage (copy), RunService (copy)
    if u25.Deck == u26 then
        u25:Refresh();

        return;
    end;

    for _, v in u25.Connects do
        v:Disconnect();
    end;

    u25.Connects = {};
    u25.Deck = u26;
    u25.Seal = u26:WaitForChild("OathSeal");
    local Seal = u25.Seal;
    u25.Ui:BindSkillPreview(Seal.Button, "Oath", "Seal", "OathSeal", "Above");
    u25.Connects.Enter = Seal.Button.MouseEnter:Connect(function() -- Line: 98
        -- upvalues: u25 (copy), Seal (copy), TweenService (ref)
        u25.Hover = true;
        u25:Play("PreviewItem");
        TweenService:Create(Seal.Pop, TweenInfo.new(0.12, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 1.06
        }):Play();
    end);
    u25.Connects.Leave = Seal.Button.MouseLeave:Connect(function() -- Line: 103
        -- upvalues: u25 (copy), Seal (copy), TweenService (ref)
        u25.Hover = false;
        TweenService:Create(Seal.Pop, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end);
    u25.Connects.Click = Seal.Button.Activated:Connect(function() -- Line: 107
        -- upvalues: u25 (copy)
        u25:Use();
    end);

    for i = 1, 2 do
        local u27 = Seal.Choice["Pick" .. i];
        u25.Connects["Pick" .. i] = u27.Activated:Connect(function() -- Line: 112
            -- upvalues: u25 (copy), i (copy)
            u25:Pick(i);
        end);
        u25.Connects["PickEnter" .. i] = u27.MouseEnter:Connect(function() -- Line: 115
            -- upvalues: u25 (copy), u27 (copy), TweenService (ref)
            u25:Play("PreviewItem");
            TweenService:Create(u27.Pop, TweenInfo.new(0.12, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1.04
            }):Play();
        end);
        u25.Connects["PickLeave" .. i] = u27.MouseLeave:Connect(function() -- Line: 119
            -- upvalues: u27 (copy), TweenService (ref)
            TweenService:Create(u27.Pop, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end);
        local _ = i;
    end;

    u25.Connects.Key = UserInputService.InputBegan:Connect(function(p28, p29) -- Line: 123
        -- upvalues: u25 (copy), u26 (copy), Seal (copy), LocalPlayer (ref)
        if p29 or p28.KeyCode ~= Enum.KeyCode.R then
            return;
        end;

        if not (u25.Ui.MainUI.UI.Game.Visible and (u26.Visible and (Seal.Visible and not LocalPlayer:GetAttribute("Freecam")))) then
            return;
        end;

        u25:Use();
    end);
    u25.Connects.Oath = LocalPlayer:GetAttributeChangedSignal("Oath"):Connect(function() -- Line: 129
        -- upvalues: u25 (copy)
        u25:Refresh();
    end);
    u25.Connects.Turn = GameFolder:GetAttributeChangedSignal("Turn"):Connect(function() -- Line: 132
        -- upvalues: u25 (copy)
        u25:Refresh();
    end);
    u25.Connects.TurnPlayer = GameFolder:GetAttributeChangedSignal("TurnPlayer"):Connect(function() -- Line: 135
        -- upvalues: u25 (copy)
        u25:CloseChoice();
        u25:Refresh();
    end);
    u25.Connects.Fx = ReplicatedStorage.Remotes:WaitForChild("RequestFX").OnClientEvent:Connect(function(p30, p31, p32, p33) -- Line: 139
        -- upvalues: u25 (copy)
        if p30 == "OathPulse" then
            if p31 == u25:Character() then
                u25:Pulse(p32, p33);
            end;
        elseif p30 == "OathBreaker" then
            u25:FlashBreaker(p31);
        end;
    end);
    u25.Connects.Character = LocalPlayer.CharacterAdded:Connect(function(p34) -- Line: 148
        -- upvalues: u25 (copy)
        u25:WatchCharacter(p34);
    end);
    u25.Connects.DeckShown = u26:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 151
        -- upvalues: u25 (copy)
        u25:Refresh();
    end);
    local Panel = u26:FindFirstChild("Panel");

    if Panel then
        u25.Connects.PanelShown = Panel:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 156
            -- upvalues: u25 (copy)
            u25:Refresh();
        end);
    end;

    if u26.Parent and u26.Parent:IsA("GuiObject") then
        u25.Connects.GameShown = u26.Parent:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 161
            -- upvalues: u25 (copy)
            u25:Refresh();
        end);
    end;

    if LocalPlayer.Character then
        u25:WatchCharacter(LocalPlayer.Character);
    end;

    local u35 = 0;
    local u36 = 0;
    u25.Connects.Beat = RunService.Heartbeat:Connect(function(p37) -- Line: 170
        -- upvalues: u35 (ref), u36 (ref), Seal (copy), u25 (copy)
        u35 = u35 + p37;
        u36 = u36 + p37;

        if Seal.Visible then
            local v38 = u25:Clickable() and u25.Ui:IsMyTurn();
            Seal.Glow.ImageTransparency = v38 and (math.sin(u36 * 4) * 0.5 + 0.5) * 0.25 + 0.15 or (u25.GlowRest or 0.35);
        end;

        if u35 >= 0.25 then
            u35 = 0;
            u25:RefreshFoeMarks();
        end;
    end);
    u25:Refresh();
end;

function u1.WatchCharacter(u39, p40) -- Line: 185
    for _, v in { "OathMarks", "OathBroken", "OathRite", "OathPaid" } do
        u39.Connects["Char" .. v] = p40:GetAttributeChangedSignal(v):Connect(function() -- Line: 187
            -- upvalues: u39 (copy)
            u39:Refresh();
        end);
    end;

    u39:Refresh();
end;

function u1.Refresh(p41) -- Line: 194
    -- upvalues: GameFolder (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), Color3_new_ret (copy), TweenService (copy), Color3_fromRGB_ret4 (copy), UserInputService (copy)
    local Seal = p41.Seal;

    if not Seal then
        return;
    end;

    local v42 = p41:Entry();
    local v43 = p41:Character();
    local v44 = GameFolder:GetAttribute("Turn") ~= nil;

    if v42 == nil then
        v44 = false;
    elseif v44 then
        v44 = p41:DeckShown();
    end;

    Seal.Visible = v44;

    if not Seal.Visible then
        p41:CloseChoice();

        return;
    end;

    local Tint = v42.Tint;
    local v45 = Tint and Color3.fromRGB(Tint[1], Tint[2], Tint[3]) or Color3_fromRGB_ret;
    Seal.Glow.ImageColor3 = v45;
    Seal.Numeral.Text = v42.Numeral or "";
    local v46;

    if v43 then
        v46 = v43:GetAttribute("OathBroken") == true;
    else
        v46 = v43;
    end;

    local v47;

    if v42.Rite == nil or v43 == nil then
        v47 = false;
    else
        v47 = v43:GetAttribute("OathRite") == "Spent";
    end;

    Seal.Numeral.TextColor3 = v46 and Color3_fromRGB_ret2 or (v47 and Color3_fromRGB_ret5 or Color3_fromRGB_ret6);
    Seal.Ring.ImageColor3 = v47 and Color3_fromRGB_ret5 or Color3_new_ret;
    p41.GlowRest = v47 and 0.85 or (v46 and 0.7 or 0.35);
    Seal.Crack.ImageTransparency = v46 and 0.25 or 1;
    local Marks = Seal.Marks;
    Marks.Visible = v42.Kind == "Tenet";
    local v48 = v43 and v43:GetAttribute("OathMarks") or 0;

    for i = 1, 3 do
        local v49 = Marks["Mark" .. i];
        local v50 = i <= v48;

        if v50 and not v49.Gem.Visible then
            v49.Gem.Pop.Scale = 1.8;
            TweenService:Create(v49.Gem.Pop, TweenInfo.new(0.3, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end;

        v49.Gem.Visible = v50;
        v49.Gem.ImageColor3 = v42.Id == "ShrineKinsworn" and Color3.fromRGB(143, 208, 108) or Color3_fromRGB_ret4;
        v49.ImageColor3 = v46 and Color3_fromRGB_ret5 or Color3.new(1, 1, 1);
        local _ = i;
    end;

    local KeyWell = Seal.KeyWell;
    local v51 = p41:Clickable() and not UserInputService.TouchEnabled;
    KeyWell.Visible = v51;
end;

function u1.Flare(p52, p53, p54) -- Line: 231
    -- upvalues: TweenService (copy)
    local Flare = p52.Seal.Flare;
    Flare.ImageColor3 = p53;
    Flare.ImageTransparency = 0;
    Flare.Size = UDim2.fromOffset(70, 70);
    local v55 = {
        ImageTransparency = 1,
        Size = UDim2.fromOffset(p54 and 120 or 104, p54 and 120 or 104)
    };
    TweenService:Create(Flare, TweenInfo.new(p54 and 0.7 or 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v55):Play();
    local Pop = p52.Seal.Pop;
    Pop.Scale = p54 and 1.18 or 1.1;
    local v56 = {
        Scale = p52.Hover and 1.06 or 1
    };
    TweenService:Create(Pop, TweenInfo.new(0.35, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v56):Play();
end;

function u1.Shake(p57) -- Line: 242
    local Seal = p57.Seal;
    local UDim2_fromOffset_ret = UDim2.fromOffset(-94, 67);
    task.spawn(function() -- Line: 245
        -- upvalues: Seal (copy), UDim2_fromOffset_ret (copy)
        for _, v in { 3, -3, 2, -2, 1, 0 } do
            Seal.Position = UDim2_fromOffset_ret + UDim2.fromOffset(v, 0);
            task.wait(0.03);
        end;

        Seal.Position = UDim2_fromOffset_ret;
    end);
end;

function u1.Pulse(u58, p59, p60) -- Line: 254
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), TweenService (copy), Color3_fromRGB_ret2 (copy)
    if not (u58.Seal and u58.Seal.Visible) then
        return;
    end;

    if p59 == "Boon" then
        u58:Flare(Color3_fromRGB_ret, false);
        u58:Play("LevelUpChime");
    elseif p59 == "Rite" then
        u58:Flare(Color3_fromRGB_ret3, true);
        u58:Play("TurnCharge");
    elseif p59 == "Mark" then
        u58:Flare(Color3_fromRGB_ret4, false);
        u58:Play("LevelUpPoint");
    elseif p59 == "Price" or (p59 == "Lose" or p59 == "Break") then
        local Crack = u58.Seal.Crack;
        Crack.ImageTransparency = 0;
        local v61 = {
            ImageTransparency = p59 == "Break" and 0.25 or 1
        };
        TweenService:Create(Crack, TweenInfo.new(p59 == "Break" and 1.2 or 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v61):Play();
        u58:Flare(Color3_fromRGB_ret2, p59 == "Break");
        u58:Shake();
        u58:Play(p59 == "Lose" and "CurrencyRemoved" or "GuardCrack");

        if p59 == "Break" and (u58.Ui.Wilds and u58.Ui.Wilds.Fx) then
            pcall(function() -- Line: 273
                -- upvalues: u58 (copy)
                u58.Ui.Wilds.Fx:Play("Stamp");
            end);
        end;
    end;

    u58:Refresh();
end;

function u1.FlashBreaker(u62, p63) -- Line: 281
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local v64 = p63 and u62.Ui.CombatCards and u62.Ui.CombatCards[p63];
    local u65 = v64 and v64:FindFirstChild("Back") and v64.Back:FindFirstChild("Glow");

    if not u65 then
        return;
    end;

    task.spawn(function() -- Line: 285
        -- upvalues: u65 (copy), Color3_fromRGB_ret2 (ref), u62 (copy)
        for i = 1, 3 do
            u65.Enabled = true;
            u65.Color = Color3_fromRGB_ret2;
            u65.Thickness = 3;
            u65.Transparency = 0;
            task.wait(0.18);
            u65.Transparency = 0.7;
            task.wait(0.14);
            local _ = i;
        end;

        u62.Ui:RefreshTargetHighlights();
    end);
end;

function u1.Fail(p66) -- Line: 299
    p66:Play("FailError");
    p66:Shake();
end;

function u1.Use(u67) -- Line: 304
    -- upvalues: TweenService (copy)
    local v68 = u67:Entry();

    if not v68 then
        return;
    end;

    if not (u67.Ui:IsMyTurn() and u67:Clickable()) then
        if v68.Rite or v68.Id == "ShrineTithe" then
            u67:Fail();
        end;

        return;
    end;

    u67:Play("ButtonPress");
    local Pop = u67.Seal.Pop;
    Pop.Scale = 0.94;
    local v69 = {
        Scale = u67.Hover and 1.06 or 1
    };
    TweenService:Create(Pop, TweenInfo.new(0.2, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v69):Play();

    if v68.RiteTarget == "Enemy" or v68.RiteTarget == "Ally" then
        u67.Ui:HideSkillPreview();
        u67.Ui.Selected = {
            SelectionType = "Oath",
            Selection = v68.Rite
        };
        u67.Ui:RefreshDeckState();
        u67.Ui:RefreshTargetHighlights();

        return;
    end;

    if v68.Id ~= "ShrineWheel" then
        u67.Ui:SubmitSelection({
            User = "Player",
            SelectionType = "Oath"
        });

        return;
    end;

    local success, result = pcall(function() -- Line: 325
        -- upvalues: u67 (copy)
        return u67.Ui.PlayerClient.RequestPlayer:InvokeServer("RequestSelection", {
            User = "Player",
            SelectionType = "Oath"
        });
    end);

    if success and (type(result) == "table" and type(result.Offer) == "table") then
        u67:OpenChoice(result.Offer);

        return;
    end;

    u67:Fail();
end;

function u1.OpenChoice(p70, p71) -- Line: 338
    -- upvalues: u3 (copy), TweenService (copy)
    local Choice = p70.Seal.Choice;
    p70.Offer = p71;

    for i = 1, 2 do
        local v72 = Choice["Pick" .. i];
        v72.Label.Text = u3[p71[i]] or tostring(p71[i]);
        v72.Pop.Scale = 0.6;
        TweenService:Create(v72.Pop, TweenInfo.new(0.25, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
        local _ = i;
    end;

    Choice.Visible = true;
    p70:Play("UIOpen");
end;

function u1.CloseChoice(p73) -- Line: 351
    if p73.Seal then
        p73.Seal.Choice.Visible = false;
    end;

    p73.Offer = nil;
end;

function u1.Pick(p74, p75) -- Line: 358
    local v76 = p74.Offer and p74.Offer[p75];

    if not (v76 and p74.Ui:IsMyTurn()) then
        p74:CloseChoice();

        return;
    end;

    p74:Play("ButtonPress");
    p74:CloseChoice();
    p74.Ui:SubmitSelection({
        User = "Player",
        SelectionType = "Oath",
        Selection = v76
    });
end;

function u1.IsLantern(p77) -- Line: 369
    local Selected = p77.Ui.Selected;
    local v78;

    if Selected == nil or Selected.SelectionType ~= "Oath" then
        v78 = false;
    else
        v78 = Selected.Selection == "Pass the Lantern";
    end;

    return v78;
end;

function u1.MarkFor(p79, p80) -- Line: 374
    -- upvalues: LocalPlayer (copy)
    return p80:GetAttribute("OathCrown") and "OathCrown" or (p80:GetAttribute("OathPrey" .. LocalPlayer.UserId) and "OathPrey" or (p80:GetAttribute("OathPledge") and "OathPledge" or nil));
end;

function u1.RefreshFoeMarks(p81) -- Line: 387
    local v82 = {};

    for i, v in p81.Ui.CombatCards or {} do
        if v.Parent and v.Parent.Name == "Foes" then
            v82[i] = true;
            local v83 = p81:MarkFor(i);
            p81:SetCardMark(v, v83);
            p81:SetOverheadMark(i, v83);
        end;
    end;

    for i, v in p81.Marked do
        if not (v82[i] and i.Parent) then
            v:Destroy();
            p81.Marked[i] = nil;
        end;
    end;
end;

function u1.SetCardMark(p84, p85, p86) -- Line: 406
    -- upvalues: u2 (copy)
    local Header = p85:FindFirstChild("Header");
    local v87 = Header and Header:FindFirstChild("OathMark") or p85:FindFirstChild("OathMark");

    if not (p86 and Header) then
        if v87 then
            v87:Destroy();
        end;

        return;
    end;

    local v88 = u2[p86];

    if not v87 then
        v87 = Instance.new("ImageLabel");
        v87.Name = "OathMark";
        v87.BackgroundTransparency = 1;
        v87.AnchorPoint = Vector2.new(1, 0.5);
        v87.ZIndex = 26;
        v87.ResampleMode = Enum.ResamplerMode.Pixelated;
        v87.Parent = Header;
    end;

    local NameLabel = Header:FindFirstChild("NameLabel");
    v87.Position = UDim2.new(1, (NameLabel and NameLabel.Position.X.Offset or -14) - (NameLabel and (NameLabel.TextBounds.X or 0) or 0) - 6, 0.5, 0);
    v87.Image = v88.Image;
    v87.ImageColor3 = v88.Colour;
    v87.Size = UDim2.fromOffset(v88.Size.X * 2, v88.Size.Y * 2);
end;

function u1.SetOverheadMark(p89, p90, p91) -- Line: 434
    -- upvalues: u2 (copy)
    local v92 = p89.Marked[p90];

    if not p91 then
        if v92 then
            v92:Destroy();
            p89.Marked[p90] = nil;
        end;

        return;
    end;

    local v93 = p90:FindFirstChild("HumanoidRootPart") or p90.PrimaryPart;

    if not v93 then
        return;
    end;

    if not v92 then
        local _, v94 = p90:GetBoundingBox();
        v92 = Instance.new("BillboardGui");
        v92.Name = "OathMarkOverhead";
        v92.Size = UDim2.fromOffset(40, 40);
        v92.AlwaysOnTop = true;
        v92.LightInfluence = 0;
        v92.MaxDistance = 150;
        v92.Adornee = v93;
        v92.StudsOffsetWorldSpace = Vector3.new(0, v94.Y / 2 + 1.4, 0);
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Mark";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.Parent = v92;
        v92.Parent = v93;
        p89.Marked[p90] = v92;
    end;

    v92.Enabled = p89:DeckShown();
    local v95 = u2[p91];
    v92.Mark.Image = v95.Image;
    v92.Mark.ImageColor3 = v95.Colour;
    v92.Mark.Size = UDim2.fromOffset(v95.Size.X * 3, v95.Size.Y * 3);
end;

function u1.PreviewData(p96) -- Line: 472
    -- upvalues: OathData (copy), InputMode (copy), Color3_fromRGB_ret (copy)
    local v97 = p96:Entry();

    if not v97 then
        return nil;
    end;

    local v98 = p96:Character();
    local v99 = {};

    if v97.Intro then
        table.insert(v99, v97.Intro);
    end;

    local GameFolder2 = game:GetService("ReplicatedStorage"):FindFirstChild("GameFolder");
    local v100;

    if GameFolder2 == nil then
        v100 = false;
    else
        v100 = GameFolder2:GetAttribute("OathSoft") == true;
    end;

    local v101 = v97.Templates or {};

    if v97.Toll then
        local v102 = `<b>Toll:</b> {OathData.Fill(v97, v101.Toll or v97.Toll, v100)}`;
        table.insert(v99, v102);
    end;

    if v97.Line then
        local v103 = `<b>Line:</b> {v97.Line}`;
        table.insert(v99, v103);
    end;

    table.insert(v99, v97.Boon);
    local v104 = `<font color="#ff8a7a">{v97.Line and "<b>Break:</b> " or ""}{OathData.Fill(v97, v100 and v97.SoftPrice or (v101.Price or v97.Price), v100)}</font>`;
    table.insert(v99, v104);
    local v105;

    if v97.Kind == "Tenet" then
        local v106;

        if v98 then
            v106 = v98:GetAttribute("OathBroken");
        else
            v106 = v98;
        end;

        v105 = v106 and "Broken for this fight." or `Marks: {v98 and (v98:GetAttribute("OathMarks") or 0) or 0} of {OathData.MaxMarks}`;
    else
        v105 = nil;
    end;

    local v107;

    if v97.Id == "ShrineTithe" then
        v107 = InputMode.IsGamepad() and `Press {InputMode.ButtonName(Enum.KeyCode.ButtonL1)} before you act to pay. It doesn't end your turn.` or "Click or press R before you act to pay. It doesn\'t end your turn.";
    elseif v97.Rite then
        if v98 then
            v98 = v98:GetAttribute("OathRite") == "Spent";
        end;

        local v108 = v97.RiteFree and "Doesn\'t end your turn." or "Ends your turn.";

        if v98 then
            v107 = v97.Leg and "Used until the next camp." or "Used this fight.";
        else
            v107 = InputMode.IsGamepad() and `{InputMode.ButtonName(Enum.KeyCode.ButtonL1)}: {v97.Rite}. {v108}` or `Click or press R: {v97.Rite}. {v108}`;
        end;
    else
        v107 = "Works on its own. The seal flares when it helps you and cracks when it costs you.";
    end;

    if v105 then
        v107 = v105 .. "\n" .. v107;
    end;

    local v109 = {
        Kind = "Oath",
        ExtraTitle = "THE SEAL",
        Title = v97.Name,
        KindLabel = `OATH {v97.Numeral}  ·  {string.upper(v97.Kind)}`
    };
    local Tint = v97.Tint;
    v109.Colour = Tint and Color3.fromRGB(Tint[1], Tint[2], Tint[3]) or Color3_fromRGB_ret;
    v109.Description = OathData.Plain(table.concat(v99, "\n"));
    v109.Extra = v107;
    local v110;

    if v97.Art == "" then
        v110 = nil;
    else
        v110 = v97.Art or nil;
    end;

    v109.Icon = v110;

    return v109;
end;

return u1;
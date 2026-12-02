-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
game:GetService("ContextActionService");
local Players = game:GetService("Players");
local PadNav = require(ReplicatedStorage:WaitForChild("PadNav"));
local InputMode = require(ReplicatedStorage:WaitForChild("InputMode"));
local InventoryHandler = require(Players.LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("Handlers"):WaitForChild("InventoryHandler"));
local u1 = { "Character", "Craft", "Stash", "Trader", "Bestiary" };
local u2 = {};
u2.__index = u2;

local function unselect(p3, u4) -- Line: 17
    local function apply(p5) -- Line: 18
        -- upvalues: u4 (copy)
        if p5:IsA("GuiButton") and (table.find(u4, p5.Name) or p5.Parent and p5.Parent.Name == "KeywordHits") then
            p5.Selectable = false;
        end;
    end;

    for _, descendant in p3:GetDescendants() do
        if descendant:IsA("GuiButton") and (table.find(u4, descendant.Name) or descendant.Parent and descendant.Parent.Name == "KeywordHits") then
            descendant.Selectable = false;
        end;
    end;

    p3.DescendantAdded:Connect(apply);
end;

function u2.new(p6) -- Line: 29
    -- upvalues: u2 (copy), PadNav (copy), ReplicatedStorage (copy)
    local u7 = setmetatable({}, u2);
    u7.Handler = p6;
    u7.Targeting = nil;
    u7.Columns = {};
    u7.UI = p6.MainUI:WaitForChild("UI");
    PadNav.UseHighlight(ReplicatedStorage.Storage.UI.PadSelect);
    local Settings = p6.Settings;

    if Settings and (Settings.PadOptions and Settings.Panel) then
        local v8 = Settings:PadOptions();
        v8.Layer = 2;

        function v8.Back() -- Line: 40
            -- upvalues: Settings (copy)
            Settings:Toggle(false);
        end;

        PadNav.Watch(Settings.Panel, v8);
    end;

    task.spawn(function() -- Line: 45
        -- upvalues: u7 (copy)
        u7:BindCombat();
    end);
    task.spawn(function() -- Line: 48
        -- upvalues: u7 (copy)
        u7:BindScreens();
    end);
    u7:BindBag();

    return u7;
end;

function u2.ItemFor(p9, p10) -- Line: 55
    -- upvalues: InventoryHandler (copy)
    for _, v in InventoryHandler.Items or {} do
        if type(v) == "table" and v.ItemFrame == p10 then
            return v;
        end;
    end;

    return nil;
end;

function u2.BindBag(u11) -- Line: 64
    -- upvalues: PadNav (copy), InventoryHandler (copy)
    PadNav.OnView(function() -- Line: 65
        -- upvalues: u11 (copy), InventoryHandler (ref)
        local InventoryUI = u11.UI:FindFirstChild("InventoryUI");

        if InventoryUI and InventoryUI.Visible then
            InventoryHandler:Close();
        else
            InventoryHandler:Open("Character");
        end;

        return true;
    end);
end;

function u2.BindScreens(u12) -- Line: 76
    -- upvalues: PadNav (copy), unselect (copy), InventoryHandler (copy), u1 (copy), GuiService (copy)
    local Handler = u12.Handler;
    local UI = u12.UI;

    local function watch(p13, p14) -- Line: 79
        -- upvalues: UI (copy), PadNav (ref)
        local v15 = UI:FindFirstChild(p13);

        if v15 then
            PadNav.Watch(v15, p14 or {});
        end;

        return v15;
    end;

    local v18 = {
        Walk = false,

        Default = function(p16) -- Line: 88, Name: Default
            -- upvalues: PadNav (ref)
            local Chip1 = p16:FindFirstChild("Chip1", true);

            if Chip1 and PadNav.IsShown(Chip1) then
                return Chip1;
            end;

            local Option1 = p16:FindFirstChild("Option1", true);

            if Option1 and PadNav.IsShown(Option1) then
                return Option1;
            end;

            local v17 = nil;

            for _, descendant in p16:GetDescendants() do
                if descendant.Name == "Button" and (descendant:IsA("GuiButton") and (descendant.Parent:FindFirstChild("Vote") and (PadNav.IsShown(descendant) and (not v17 or descendant.AbsolutePosition.X < v17.AbsolutePosition.X)))) then
                    v17 = descendant;
                end;
            end;

            return v17;
        end
    };
    local Voting = UI:FindFirstChild("Voting");

    if Voting then
        PadNav.Watch(Voting, v18 or {});
    end;

    if Voting then
        unselect(Voting, { "Vote" });
    end;

    local v20 = {
        Walk = false,

        Default = function(p19) -- Line: 111, Name: Default
            local Card1 = p19:FindFirstChild("Card1", true);

            if Card1 then
                Card1 = Card1:FindFirstChild("Button");
            end;

            return Card1;
        end
    };
    local Boons = UI:FindFirstChild("Boons");

    if Boons then
        PadNav.Watch(Boons, v20 or {});
    end;

    if Boons then
        unselect(Boons, { "Take" });
        u12.BoonsRoot = Boons;
    end;

    local v21 = {
        Walk = false
    };
    local Bargain = UI:FindFirstChild("Bargain");

    if Bargain then
        PadNav.Watch(Bargain, v21 or {});
    end;

    if Bargain then
        unselect(Bargain, { "Vote" });
    end;

    local v22 = {
        Walk = false,
        Default = "Take"
    };
    local RelicPick = UI:FindFirstChild("RelicPick");

    if RelicPick then
        PadNav.Watch(RelicPick, v22 or {});
    end;

    local v23 = {
        Walk = false,
        Default = "PlayAgain"
    };
    local RunEnd = UI:FindFirstChild("RunEnd");

    if RunEnd then
        PadNav.Watch(RunEnd, v23 or {});
    end;

    local v24 = {
        Layer = 1,
        Walk = true,
        Default = "Ready"
    };
    local Regroup = UI:FindFirstChild("Regroup");

    if Regroup then
        PadNav.Watch(Regroup, v24 or {});
    end;

    if Regroup then
        Regroup = Regroup:FindFirstChild("Dock");
    end;

    if Regroup then
        u12:ButtonGlyph(Regroup:FindFirstChild("Ready", true), Enum.KeyCode.DPadUp, 24);
    end;

    local v25 = {
        Layer = 1,
        Default = "Confirm",

        Back = function() -- Line: 134, Name: Back
            -- upvalues: Handler (copy)
            if Handler.Station and Handler.Station.Close then
                Handler.Station:Close();
            end;
        end
    };
    local Station = UI:FindFirstChild("Station");

    if Station then
        PadNav.Watch(Station, v25 or {});
    end;

    if Station then
        unselect(Station, { "Dim" });
    end;

    local v26 = {
        Layer = 1,
        Default = "Confirm",

        Back = function() -- Line: 146, Name: Back
            -- upvalues: Handler (copy)
            if Handler.TrophyRack and Handler.TrophyRack.Close then
                Handler.TrophyRack:Close();
            end;
        end
    };
    local TrophyRack = UI:FindFirstChild("TrophyRack");

    if TrophyRack then
        PadNav.Watch(TrophyRack, v26 or {});
    end;

    local v27 = {
        Layer = 1,

        Back = function() -- Line: 154, Name: Back
            -- upvalues: Handler (copy)
            if Handler.EclipseForge and Handler.EclipseForge.Close then
                Handler.EclipseForge:Close();
            end;
        end
    };
    local EclipseForge = UI:FindFirstChild("EclipseForge");

    if EclipseForge then
        PadNav.Watch(EclipseForge, v27 or {});
    end;

    local v28 = {
        Layer = 1,

        Back = function() -- Line: 162, Name: Back
            -- upvalues: Handler (copy)
            if Handler.Bounty and Handler.Bounty.CloseBoard then
                Handler.Bounty:CloseBoard();
            end;
        end
    };
    local BountyBoard = UI:FindFirstChild("BountyBoard");

    if BountyBoard then
        PadNav.Watch(BountyBoard, v28 or {});
    end;

    local Camp = UI:FindFirstChild("Camp");
    local v29;

    if Camp then
        v29 = Camp:FindFirstChild("Dock");
    else
        v29 = Camp;
    end;

    if v29 then
        PadNav.Watch(v29, {
            Default = "Ready"
        });
        u12:ButtonGlyph(v29:FindFirstChild("Ready", true), Enum.KeyCode.DPadUp, 24);
    end;

    local v30;

    if Camp then
        v30 = Camp:FindFirstChild("Coach");
    else
        v30 = Camp;
    end;

    if v30 then
        PadNav.Watch(v30, {
            Layer = 1,
            Default = "Next",

            Back = function() -- Line: 179, Name: Back
                -- upvalues: Handler (copy)
                if Handler.Camp then
                    Handler.Camp:EndTips(true);
                end;
            end
        });
    end;

    if Camp then
        Camp = Camp:FindFirstChild("LeaveVote");
    end;

    if Camp then
        PadNav.Watch(Camp, {
            Layer = 1,
            Default = "Stay",

            Back = function(p31) -- Line: 191, Name: Back
                -- upvalues: Handler (copy), PadNav (ref)
                local Stay = p31:FindFirstChild("Stay", true);

                if not (Handler.Camp and (Stay and PadNav.IsShown(Stay))) then
                    return false;
                end;

                Handler.Camp:AnswerLeave(false);
            end
        });
    end;

    local v32 = {
        Default = "Next"
    };
    local Spectate = UI:FindFirstChild("Spectate");

    if Spectate then
        PadNav.Watch(Spectate, v32 or {});
    end;

    local v42 = {
        Layer = 1,

        Default = function(p33) -- Line: 203, Name: Default
            -- upvalues: InventoryHandler (ref), PadNav (ref)
            local v34 = nil;

            for _, v in InventoryHandler.Items or {} do
                local v35;

                if type(v) == "table" then
                    v35 = v.ItemFrame;
                else
                    v35 = false;
                end;

                if v35 and (v35:IsDescendantOf(p33) and (PadNav.IsShown(v35) and not (v34 and (v35.AbsolutePosition.Y >= v34.AbsolutePosition.Y and (v35.AbsolutePosition.Y ~= v34.AbsolutePosition.Y or v35.AbsolutePosition.X >= v34.AbsolutePosition.X))))) then
                    v34 = v35;
                end;
            end;

            return v34 or p33:FindFirstChild("Weapons", true);
        end,

        Back = function() -- Line: 215, Name: Back
            -- upvalues: UI (copy), InventoryHandler (ref)
            local ItemActions = UI:FindFirstChild("ItemActions");

            if ItemActions and ItemActions.Visible then
                InventoryHandler:CloseItemActions();

                return;
            end;

            InventoryHandler:Close();
        end,

        Tabs = function(p36) -- Line: 223, Name: Tabs
            -- upvalues: u1 (ref), InventoryHandler (ref)
            local v37 = {};

            for _, v in u1 do
                if InventoryHandler:IsPageOpen(v) then
                    table.insert(v37, v);
                end;
            end;

            if #v37 < 2 then
                return false;
            end;

            InventoryHandler:SetPage(v37[((table.find(v37, InventoryHandler.Page) or 1) - 1 + p36) % #v37 + 1]);
        end,

        Buttons = {
            [Enum.KeyCode.ButtonX] = function(p38, p39) -- Line: 237
                -- upvalues: u12 (copy), InventoryHandler (ref)
                local v40;

                if p39 then
                    v40 = u12:ItemFor(p39);
                else
                    v40 = p39;
                end;

                if v40 then
                    InventoryHandler:OpenItemActions(v40);

                    return;
                end;

                local v41 = p39 and (p39:GetAttribute("Category") and InventoryHandler.GetEquippedForSlot) and InventoryHandler:GetEquippedForSlot(p39);

                if not v41 then
                    return false;
                end;

                InventoryHandler:TryEquip(v41);
            end
        }
    };
    local InventoryUI = UI:FindFirstChild("InventoryUI");

    if InventoryUI then
        PadNav.Watch(InventoryUI, v42 or {});
    end;

    if InventoryUI then
        unselect(InventoryUI, { "EmptySlot" });
    end;

    local v43 = {
        Layer = 2,

        Back = function() -- Line: 257, Name: Back
            -- upvalues: InventoryHandler (ref)
            InventoryHandler:CloseItemActions();
        end
    };
    local ItemActions = UI:FindFirstChild("ItemActions");

    if ItemActions then
        PadNav.Watch(ItemActions, v43 or {});
    end;

    GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() -- Line: 261
        -- upvalues: u12 (copy)
        u12:SelectionHover();
    end);
end;

function u2.SelectionHover(p44) -- Line: 266
    -- upvalues: InputMode (copy), GuiService (copy), InventoryHandler (copy)
    if not InputMode.IsGamepad() then
        return;
    end;

    local SelectedObject = GuiService.SelectedObject;

    if p44.HoverItem then
        InventoryHandler:UnhoverItem(p44.HoverItem);
        p44.HoverItem = nil;
    end;

    local v45;

    if SelectedObject then
        v45 = p44:ItemFor(SelectedObject);
    else
        v45 = SelectedObject;
    end;

    if v45 then
        p44.HoverItem = v45;
        InventoryHandler:HoverItem(v45);
    end;

    local Handler = p44.Handler;

    if p44.PreviewSlot then
        local PreviewSlot = p44.PreviewSlot;
        p44.PreviewSlot = nil;

        if Handler.DeckHover and Handler.DeckHover.Slot == PreviewSlot then
            Handler.DeckHover = nil;
        end;

        Handler:LeaveSkillPreview(PreviewSlot);
        Handler:RefreshTargetHighlights();
    end;

    for _, v in Handler.DeckSlots or {} do
        if p44.ShowInfo and (SelectedObject and (v.Slot == SelectedObject and not v.Tab)) then
            p44.PreviewSlot = SelectedObject;
            Handler.DeckHover = {
                Slot = SelectedObject,
                Name = v.Name
            };
            Handler:ShowSkillPreview("Action", v.Name, SelectedObject, "Above");
            Handler:RefreshTargetHighlights();
        end;
    end;

    local Boons = Handler.Boons;

    if p44.BoonsRoot and (Boons and Boons.SetHover) then
        if p44.BoonIndex then
            Boons:SetHover(p44.BoonIndex, false);
            p44.BoonIndex = nil;
        end;

        local v46 = SelectedObject and (SelectedObject.Name == "Button" and SelectedObject:IsDescendantOf(p44.BoonsRoot)) and tonumber(SelectedObject.Parent.Name:match("%d+"));

        if v46 then
            p44.BoonIndex = v46;
            Boons:SetHover(v46, true);
        end;
    end;

    p44:PathHover(SelectedObject);
    p44:CommandHover(SelectedObject);
end;

function u2.PathHover(p47, p48) -- Line: 316
    local Handler = p47.Handler;
    local v49 = Handler.PathCards or {};

    if p47.PathIndex then
        local PathIndex = p47.PathIndex;
        p47.PathIndex = nil;

        if Handler.HoveredPath == PathIndex then
            Handler.HoveredPath = nil;
        end;

        if v49[PathIndex] and v49[PathIndex].Parent then
            Handler:StylePathButton(PathIndex);
        end;
    end;

    if not p48 then
        return;
    end;

    for i, v in v49 do
        if v.Parent and v:FindFirstChild("Button") == p48 then
            p47.PathIndex = i;
            Handler.HoveredPath = i;

            if Handler.Wilds and Handler.Wilds.Fx then
                Handler.Wilds.Fx:Play("Hover");
            end;

            Handler:StylePathButton(i);
        end;
    end;
end;

function u2.CommandHover(p50, p51) -- Line: 344
    local Handler = p50.Handler;

    if p50.CommandPreview then
        local CommandPreview = p50.CommandPreview;
        p50.CommandPreview = nil;
        Handler:HideStatusPreview();

        if CommandPreview.Name == "Gear" then
            Handler:LeaveSkillPreview(CommandPreview);
        end;
    end;

    local ShowInfo = p50.ShowInfo;

    if ShowInfo then
        if p51 then
            ShowInfo = p51.Parent;
        else
            ShowInfo = p51;
        end;
    end;

    if not (ShowInfo and (ShowInfo.Name == "Commands" and (ShowInfo.Parent and ShowInfo.Parent.Name == "CommandsCard"))) then
        return;
    end;

    p50.CommandPreview = p51;
    local v52 = ({
        Guard = "Guard",
        Focus = "Focused"
    })[p51.Name];
    local v53;

    if p51.Name == "Gear" then
        v53 = Handler:GearSkills() or nil;
    else
        v53 = nil;
    end;

    if v53 and #v53 == 1 then
        Handler:ShowSkillPreview("Action", v53[1].Action, p51, "Above");

        return;
    end;

    if v52 then
        Handler:ShowStatusPreview(v52, {
            Length = 1
        }, p51, "Above");
    end;
end;

function u2.BossHits(p54) -- Line: 368
    -- upvalues: PadNav (copy)
    local BossBar = p54.Handler.BossBar;
    local v55 = {};

    if not (BossBar and (BossBar.HitButtons and BossBar.HitChars)) then
        return v55;
    end;

    for i, v in BossBar.HitButtons do
        local v56 = BossBar.HitChars[i];

        if v56 and (v56.Parent and (v.Parent and (PadNav.IsShown(v) and not v56:GetAttribute("Dead")))) then
            v55[v] = v56;
        end;
    end;

    return v55;
end;

function u2.RingProxies(p57) -- Line: 386
    -- upvalues: GuiService (copy)
    local Handler = p57.Handler;
    local v58 = Handler.AimRings and (Handler.AimRings.Rings or {}) or {};
    local RingHolder = p57.RingHolder;

    if not (RingHolder and RingHolder.Parent) then
        RingHolder = Instance.new("Frame");
        RingHolder.Name = "PadAimRings";
        RingHolder.BackgroundTransparency = 1;
        RingHolder.Size = UDim2.fromScale(1, 1);
        RingHolder.ZIndex = 50;
        RingHolder.Parent = p57.UI:FindFirstChild("Game") or p57.UI;
        p57.RingHolder = RingHolder;
        p57.RingProxy = {};
        p57.ProxyRing = {};
    end;

    local v59 = {};
    local AbsolutePosition = RingHolder.AbsolutePosition;
    local AbsoluteSize = RingHolder.AbsoluteSize;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if AbsoluteSize.X <= 0 or (AbsoluteSize.Y <= 0 or not workspace_CurrentCamera) then
        return v59;
    end;

    local GuiInset = GuiService:GetGuiInset();

    for _, v in v58 do
        local Gui = v.Gui;
        local v60 = Gui and Gui.Parent and Gui:FindFirstChild("Button");
        local v61;

        if Gui then
            v61 = Gui.Adornee;
        else
            v61 = Gui;
        end;

        local v62, v63;

        if v60 and (v61 and v61:IsA("Attachment")) then
            v62, v63 = workspace_CurrentCamera:WorldToViewportPoint(v61.WorldPosition);
        else
            v63 = false;
            v62 = Vector3.new(0, 0, 0);
        end;

        if v60 and (Gui.Enabled and (v63 and v60.AbsoluteSize.X > 0)) then
            local v64 = p57.RingProxy[v];

            if not v64 then
                v64 = Instance.new("TextButton");
                v64.Name = "Ring_" .. tostring(v.Part);
                v64.Text = "";
                v64.BackgroundTransparency = 1;
                v64.AutoButtonColor = false;
                v64.Selectable = false;
                v64.ZIndex = 50;
                v64.Parent = RingHolder;
                v64.Activated:Connect(function() -- Line: 427
                    -- upvalues: Handler (copy), v (copy)
                    if Handler.AimRings then
                        Handler.AimRings:Pick(v);
                    end;
                end);
                p57.RingProxy[v] = v64;
                p57.ProxyRing[v64] = v;
            end;

            local AbsoluteSize2 = Gui.AbsoluteSize;
            local v65 = Vector2.new(v62.X, v62.Y) - AbsoluteSize2 / 2 + Vector2.new(Gui.SizeOffset.X * AbsoluteSize2.X, -Gui.SizeOffset.Y * AbsoluteSize2.Y) + v60.AbsolutePosition - GuiInset - AbsolutePosition;
            local AbsoluteSize3 = v60.AbsoluteSize;
            v64.Position = UDim2.fromScale(v65.X / AbsoluteSize.X, v65.Y / AbsoluteSize.Y);
            v64.Size = UDim2.fromScale(AbsoluteSize3.X / AbsoluteSize.X, AbsoluteSize3.Y / AbsoluteSize.Y);
            v64.Visible = true;
            v59[v] = v64;
        end;
    end;

    for i, v in p57.RingProxy do
        if not v59[i] then
            p57.ProxyRing[v] = nil;
            p57.RingProxy[i] = nil;
            v:Destroy();
        end;
    end;

    return v59;
end;

function u2.HideRings(p66) -- Line: 457
    for i, v in p66.RingProxy or {} do
        v.Selectable = false;
        v.Visible = false;
        i.Hovered = false;
    end;
end;

function u2.Link(p67, p68) -- Line: 465
    for _, v in p67.Linked or {} do
        if not table.find(p68, v) then
            v.NextSelectionUp = nil;
            v.NextSelectionLeft = nil;
            v.NextSelectionDown = nil;
            v.NextSelectionRight = nil;
        end;
    end;

    local v69 = #p68;

    for i, v in p68 do
        local v70 = p68[(i - 2) % v69 + 1];
        local v71 = p68[i % v69 + 1];
        v.NextSelectionUp = v70;
        v.NextSelectionLeft = v70;
        v.NextSelectionDown = v71;
        v.NextSelectionRight = v71;
    end;

    p67.Linked = p68;
end;

function u2.Unlink(p72) -- Line: 486
    for _, v in p72.Linked or {} do
        v.NextSelectionUp = nil;
        v.NextSelectionLeft = nil;
        v.NextSelectionDown = nil;
        v.NextSelectionRight = nil;
    end;

    for i in p72.HitChars or {} do
        i.Selectable = false;
    end;

    p72:HideRings();
    p72.Linked = nil;
    p72.HitChars = nil;
    p72.TargetList = nil;
end;

function u2.CardChar(p73, p74) -- Line: 502
    if p73.HitChars and p73.HitChars[p74] then
        return p73.HitChars[p74];
    end;

    for i, v in p73.Handler.CombatCards or {} do
        if v == p74 then
            return i;
        end;
    end;

    return nil;
end;

function u2.Targets(p75, p76) -- Line: 514
    -- upvalues: PadNav (copy)
    local Handler = p75.Handler;
    local v77 = {};

    for i, v in Handler.CombatCards or {} do
        if v.Parent and (PadNav.IsShown(v) and i.Parent) then
            local v78;

            if v.Parent.Name == "Foes" then
                v78 = true;
            elseif v.Parent.Name == "Party" then
                v78 = Handler:IsDuelRival(i);
            else
                v78 = false;
            end;

            local v79;

            if p76 == "Foes" then
                v79 = v78 and not i:GetAttribute("Burrowed") and not i:GetAttribute("Dead");
            else
                v79 = not v78 and Handler:AllyTargetable(i);
            end;

            local v80;

            if p76 == "Foes" == v78 then
                v.Selectable = v79 == true;
                v80 = v;

                for _, descendant in v:GetDescendants() do
                    if descendant:IsA("GuiButton") then
                        descendant.Selectable = false;
                    end;
                end;
            else
                v80 = v;
            end;

            if v79 then
                table.insert(v77, v80);
            end;
        end;
    end;

    if p76 == "Foes" then
        local v81 = p75:BossHits();
        local v82 = p75:RingProxies();
        local v83 = {};

        for _, v in v82 do
            v83[v] = true;
        end;

        for i in p75.HitChars or {} do
            if not (v81[i] or v83[i]) then
                i.Selectable = false;
            end;
        end;

        local v84 = Handler.BossBar and Handler.BossBar.Root;

        if v84 then
            for _, descendant in v84:GetDescendants() do
                if descendant:IsA("GuiButton") and (descendant.Selectable and not v81[descendant]) then
                    descendant.Selectable = false;
                end;
            end;
        end;

        p75.HitChars = {};

        for i, v in v81 do
            if not i.Selectable then
                i.Selectable = true;
            end;

            p75.HitChars[i] = v;
            table.insert(v77, i);
        end;

        for i, v in v82 do
            v.Selectable = true;
            p75.HitChars[v] = i.Model;
            table.insert(v77, v);
        end;
    end;

    table.sort(v77, function(p85, p86) -- Line: 573
        local Y = p85.AbsolutePosition.Y;
        local Y2 = p86.AbsolutePosition.Y;

        if math.abs(Y - Y2) > 1 then
            return Y < Y2;
        end;

        return p85.AbsolutePosition.X < p86.AbsolutePosition.X;
    end);

    if #v77 > 0 then
        p75:Link(v77);
    end;

    p75.TargetList = v77;

    return v77;
end;

function u2.KeepTarget(p87, p88) -- Line: 587
    -- upvalues: PadNav (copy), GuiService (copy)
    if PadNav.Suspend then
        return;
    end;

    local SelectedObject = GuiService.SelectedObject;
    local v89 = SelectedObject and SelectedObject.Parent and (SelectedObject.Selectable and p87.TargetList) and table.find(p87.TargetList, SelectedObject);
    local v90 = not v89;
    local os_clock_ret = os.clock();

    if not v90 and os_clock_ret < (p87.KeepAt or 0) then
        return;
    end;

    if v90 and os_clock_ret < (p87.KeepFix or 0) then
        return;
    end;

    p87.KeepAt = os_clock_ret + 0.25;
    p87.KeepFix = os_clock_ret + 0.1;
    local v91 = p87:Targets(p88);

    if SelectedObject and table.find(v91, SelectedObject) then
        return;
    end;

    local v92 = p87:FirstTarget(p88);

    if v92 and v92 ~= SelectedObject then
        PadNav.Select(v92);
    end;
end;

function u2.FirstTarget(p93, p94) -- Line: 612
    local Handler = p93.Handler;
    local v95 = p94 == "Foes" and Handler.HoveredFoe or Handler.HoveredAlly;
    local v96 = p93:Targets(p94);

    for _, v in v96 do
        if v95 and Handler.CombatCards[v95] == v then
            return v;
        end;
    end;

    return v96[1];
end;

function u2.CycleTarget(p97, p98, p99) -- Line: 624
    -- upvalues: GuiService (copy), PadNav (copy)
    local v100 = p97:Targets(p98);

    if #v100 == 0 then
        return false;
    end;

    local v101 = v100[((table.find(v100, GuiService.SelectedObject) or 0) - 1 + p99) % #v100 + 1];
    PadNav.Select(v101);
end;

function u2.Hover(p102, p103) -- Line: 635
    local Handler = p102.Handler;
    local PlayerClient = Handler.PlayerClient;

    if p102.Targeting == "Foes" then
        Handler.HoveredFoe = p103;
    elseif p102.Targeting == "Party" then
        Handler.HoveredAlly = p103;
    end;

    if PlayerClient then
        if PlayerClient.SelectionHighlight then
            PlayerClient.SelectionHighlight.Adornee = p103;
        end;

        PlayerClient.HoverFighter = p103;
    end;

    if p103 then
        Handler:PlayTargetHover(p103);
    end;

    Handler:RefreshTargetHighlights();
end;

function u2.HoverSelected(p104) -- Line: 655
    -- upvalues: GuiService (copy)
    if not p104.Targeting then
        return;
    end;

    local SelectedObject = GuiService.SelectedObject;
    local v105;

    if SelectedObject then
        v105 = p104:CardChar(SelectedObject);
    else
        v105 = SelectedObject;
    end;

    for i, v in p104.ProxyRing or {} do
        v.Hovered = i == SelectedObject;
    end;

    if v105 then
        p104:Hover(v105);
    end;
end;

function u2.Step(u106) -- Line: 669
    -- upvalues: InputMode (copy), PadNav (copy)
    local Handler = u106.Handler;

    if not InputMode.IsGamepad() then
        if u106.Targeting and u106.Columns[u106.Targeting] then
            PadNav.Close(u106.Columns[u106.Targeting]);
        end;

        u106.Targeting = nil;
        u106:HideRings();

        return;
    end;

    local v107 = Handler:IsMyTurn();

    if v107 ~= u106.WasMyTurn then
        u106.WasMyTurn = v107;

        if v107 then
            task.delay(0.2, function() -- Line: 683
                -- upvalues: u106 (copy)
                u106:SelectionHover();
            end);
        end;
    end;

    local Selected = Handler.Selected;
    local SummonPicker = Handler.SummonPicker;
    local v108 = Handler:CanPick();

    if v108 then
        if Selected then
            if Selected.Selection == nil then
                Selected = false;
            else
                if SummonPicker then
                    SummonPicker = SummonPicker.Open;
                end;

                Selected = not SummonPicker;
            end;
        end;
    else
        Selected = v108;
    end;

    local v109 = Selected and (Handler:SelectedTargetsAllies() and "Party" or "Foes") or nil;

    if v109 == u106.Targeting then
        if v109 then
            if v109 == "Foes" then
                u106:RingProxies();
            end;

            u106:KeepTarget(v109);
        end;

        return;
    end;

    local Targeting = u106.Targeting;

    if Targeting and u106.Columns[Targeting] then
        PadNav.Close(u106.Columns[Targeting]);
        u106:Hover(nil);
    end;

    u106:Unlink();
    u106.Targeting = v109;

    if v109 and u106.Columns[v109] then
        PadNav.Open(u106.Columns[v109]);
    end;
end;

function u2.ButtonGlyph(p110, p111, u112, p113) -- Line: 716
    -- upvalues: InputMode (copy)
    if not (p111 and p111:IsA("GuiButton")) then
        return;
    end;

    local u114 = p111:FindFirstChild("PadGlyph") or Instance.new("ImageLabel");
    u114.Name = "PadGlyph";
    u114.BackgroundTransparency = 1;
    u114.Size = UDim2.fromOffset(p113, p113);
    u114.Position = UDim2.fromOffset(4, 4);
    u114.ZIndex = p111.ZIndex + 6;
    u114.Parent = p111;
    InputMode.OnChanged(function() -- Line: 727, Name: refresh
        -- upvalues: u114 (copy), InputMode (ref), u112 (copy)
        u114.Image = InputMode.Glyph(u112) or "";
        u114.Visible = InputMode.IsGamepad();
    end);
    u114.Image = InputMode.Glyph(u112) or "";
    u114.Visible = InputMode.IsGamepad();
end;

function u2.RefreshInfoGlyph(p115) -- Line: 735
    -- upvalues: InputMode (copy)
    local InfoGlyph = p115.InfoGlyph;

    if not InfoGlyph then
        return;
    end;

    InfoGlyph.Image = InputMode.Glyph(Enum.KeyCode.ButtonX) or "";
    InfoGlyph.Visible = InputMode.IsGamepad();
    InfoGlyph.ImageTransparency = p115.ShowInfo and 0 or 0.45;
end;

function u2.CommandGlyphs(u116, p117) -- Line: 745
    -- upvalues: InputMode (copy)
    local u118 = {};
    local v119 = p117:FindFirstChild("SkillsCard") and p117.SkillsCard:FindFirstChild("Header");

    if v119 then
        local v120 = v119:FindFirstChild("PadInfo") or Instance.new("ImageLabel");
        v120.Name = "PadInfo";
        v120.BackgroundTransparency = 1;
        v120.AnchorPoint = Vector2.new(1, 0.5);
        v120.Position = UDim2.new(1, -4, 0.5, 0);
        v120.Size = UDim2.fromOffset(18, 18);
        v120.ZIndex = v119.ZIndex + 6;
        v120.Parent = v119;
        u116.InfoGlyph = v120;
    end;

    local Guard = p117:FindFirstChild("Guard", true);

    if Guard then
        Guard = Guard:FindFirstChild("PadGlyph");
    end;

    if Guard then
        Guard:Destroy();
    end;

    for i, v in {
        Focus = Enum.KeyCode.ButtonY
    } do
        local v121 = p117:FindFirstChild(i, true);

        if v121 and v121:IsA("GuiButton") then
            local v122 = v121:FindFirstChild("PadGlyph") or Instance.new("ImageLabel");
            v122.Name = "PadGlyph";
            v122.BackgroundTransparency = 1;
            v122.Size = UDim2.fromOffset(18, 18);
            v122.Position = UDim2.fromOffset(2, 2);
            v122.ZIndex = v121.ZIndex + 6;
            v122.Parent = v121;
            u118[v122] = v;
        end;
    end;

    local function refresh() -- Line: 777
        -- upvalues: InputMode (ref), u118 (copy), u116 (copy)
        local v123 = InputMode.IsGamepad();

        for i, v in u118 do
            i.Image = InputMode.Glyph(v) or "";
            i.Visible = v123;
        end;

        u116:RefreshInfoGlyph();
    end;

    InputMode.OnChanged(refresh);
    refresh();
end;

function u2.BindCombat(u124) -- Line: 789
    -- upvalues: PadNav (copy), GuiService (copy), RunService (copy)
    local Handler = u124.Handler;
    local Game = u124.UI:WaitForChild("Game");
    local Deck = Game:WaitForChild("Deck");
    PadNav.Watch(Deck, {
        Walk = true,

        Default = function() -- Line: 795, Name: Default
            -- upvalues: Handler (copy)
            local v125 = Handler.DeckSlots and Handler.DeckSlots[1];

            if v125 then
                v125 = v125.Slot;
            end;

            return v125;
        end,

        Back = function() -- Line: 799, Name: Back
            -- upvalues: Handler (copy)
            local v126 = Handler.DeckHeart and Handler.DeckHeart.QuiverUI;

            if v126 and v126.Open then
                v126:SetOpen(false);

                return;
            end;

            Handler:CancelSkillSelection();
        end,

        Buttons = {
            [Enum.KeyCode.ButtonX] = function() -- Line: 808
                -- upvalues: u124 (copy)
                u124.ShowInfo = not u124.ShowInfo;
                u124:SelectionHover();
                u124:RefreshInfoGlyph();
            end,

            [Enum.KeyCode.ButtonY] = function() -- Line: 813
                -- upvalues: Handler (copy)
                Handler:UseCommand("Focus");
            end,

            [Enum.KeyCode.ButtonR1] = function() -- Line: 816
                -- upvalues: Deck (copy), Handler (copy)
                local v127 = Deck:FindFirstChild("Vitals") and Deck.Vitals:FindFirstChild("Heart");
                local v128;

                if v127 then
                    v128 = v127:FindFirstChild("OathTap");
                else
                    v128 = v127;
                end;

                if v128 and (v128.Visible and Handler.DeckHeart) then
                    Handler.DeckHeart:TapOath();

                    return;
                end;

                if v127 then
                    v127 = v127:FindFirstChild("QuiverTap");
                end;

                local v129 = Handler.DeckHeart and Handler.DeckHeart.QuiverUI;

                if not (v127 and (v127.Visible and v129)) then
                    return false;
                end;

                v129:Toggle();
            end,

            [Enum.KeyCode.ButtonL1] = function() -- Line: 832
                -- upvalues: Handler (copy)
                local OathSeal = Handler.OathSeal;
                local v130;

                if OathSeal then
                    v130 = OathSeal.Seal;
                else
                    v130 = OathSeal;
                end;

                if not (v130 and v130.Visible) then
                    return false;
                end;

                OathSeal:Use();
            end
        }
    });
    u124:CommandGlyphs(Deck);
    local QuiverTap = Deck:FindFirstChild("QuiverTap", true);

    if QuiverTap then
        u124:ButtonGlyph(QuiverTap, Enum.KeyCode.ButtonR1, 16);
    end;

    local SummonPicker = Deck:FindFirstChild("SummonPicker");

    if SummonPicker then
        PadNav.Watch(SummonPicker, {
            Layer = 1,

            Back = function() -- Line: 851, Name: Back
                -- upvalues: Handler (copy)
                Handler:CancelSkillSelection();
            end,

            Buttons = {
                [Enum.KeyCode.ButtonY] = function() -- Line: 855
                    -- upvalues: Handler (copy)
                    if not Handler.SummonPicker:PinFocused() then
                        return false;
                    end;
                end
            }
        });
    end;

    for _, v in { "Foes", "Party" } do
        local v131 = Game:FindFirstChild(v);

        if v131 then
            if v == "Foes" then
                v131 = Game;
            end;

            u124.Columns[v] = v131;
            PadNav.Watch(v131, {
                OnDemand = true,
                Layer = 1,
                Remember = false,
                Trap = v ~= "Foes",

                OnOpen = function() -- Line: 875, Name: OnOpen
                    -- upvalues: PadNav (ref), u124 (copy), v (copy)
                    PadNav.Select(u124:FirstTarget(v));
                end,

                Default = function() -- Line: 878, Name: Default
                    -- upvalues: u124 (copy), v (copy)
                    return u124:FirstTarget(v);
                end,

                Back = function() -- Line: 881, Name: Back
                    -- upvalues: Handler (copy)
                    Handler:CancelSkillSelection();
                end,

                Tabs = function(p132) -- Line: 884, Name: Tabs
                    -- upvalues: u124 (copy), v (copy)
                    return u124:CycleTarget(v, p132);
                end,

                Buttons = {
                    [Enum.KeyCode.ButtonY] = function() -- Line: 888
                        -- upvalues: Handler (copy)
                        if not (Handler.KnifeVolley:Submit() or Handler.BlessVolley:Submit()) then
                            return false;
                        end;
                    end
                }
            });
        end;
    end;

    GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() -- Line: 897
        -- upvalues: u124 (copy)
        u124:HoverSelected();
    end);
    RunService.Heartbeat:Connect(function() -- Line: 900
        -- upvalues: u124 (copy)
        u124:Step();
    end);
end;

return u2;
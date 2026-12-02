-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local InputMode = require(ReplicatedStorage:WaitForChild("InputMode"));
local LocalPlayer = Players.LocalPlayer;
local InventoryHandler = require(LocalPlayer.PlayerScripts.Handlers.InventoryHandler);
local ButtonFX = require(script.Parent.ButtonFX);
Color3.new(1, 1, 1);
local u1 = {
    Bone = Color3.fromRGB(201, 192, 168),
    Ember = Color3.fromRGB(240, 178, 122),
    Locked = Color3.fromRGB(111, 104, 92),
    Body = Color3.fromRGB(232, 220, 192),
    Self = Color3.fromRGB(200, 170, 255),
    Night = Color3.fromRGB(169, 184, 255),
    Day = Color3.fromRGB(240, 205, 120),
    Gold = Color3.fromRGB(255, 196, 90),
    SubGold = Color3.fromRGB(222, 190, 128),
    Warn = Color3.fromRGB(255, 150, 120)
};
local u2 = { -7, 7, -6, 6, -4, 4, -2, 2, 0 };
local u3 = {
    Bag = {
        Page = "Character"
    },
    Craft = {
        Page = "Craft"
    },
    Stash = {
        Page = "Stash"
    },
    Trader = {
        Page = "Trader"
    }
};
local u4 = { {
        Station = "Craft",
        Title = "Craft at camp",
        Body = "Turn the materials you\'ve gathered into gear. Press K or click the anvil from anywhere in camp, no need to walk to the bench.",
        PadBody = "Turn the materials you\'ve gathered into gear. Pick the anvil from anywhere in camp, no need to walk to the bench."
    }, {
        Station = "Stash",
        Title = "The party stash",
        Body = "Anything you put in here is shared with your party. Crafting pulls missing materials from it on its own."
    }, {
        Station = "Trader",
        Title = "A trader is here",
        Body = "Sell what you don\'t need and buy potions. Traders only visit some camps, so this lights up when one is here."
    } };
local TweenInfo_new_ret = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u5 = {};
u5.__index = u5;

function u5.new(p6) -- Line: 45
    -- upvalues: u5 (copy), ButtonFX (copy)
    local v7 = setmetatable({}, u5);
    v7.Ui = p6;
    v7.Root = p6.MainUI.UI.Camp;
    v7.Fx = ButtonFX.new(v7.Root.Sounds);
    v7.Dock = v7.Root.Dock;
    v7.Header = v7.Root.Header;
    v7.Coach = v7.Root.Coach;
    v7.LeaveVote = v7.Root.LeaveVote;
    v7.KickVote = v7.Root.KickVote;
    v7.LeaveMedal = v7.Dock.Stations.Leave;
    v7.Points = v7.Dock.Points;
    v7.PointsBase = v7.Points.Position;
    v7.PointsShake = 0;
    v7.Votes = {};
    v7:Bind();
    v7:Animate();

    return v7;
end;

function u5.Bind(u8) -- Line: 65
    -- upvalues: u3 (copy), InventoryHandler (copy), LocalPlayer (copy), UserInputService (copy), ReplicatedStorage (copy), u1 (copy)
    for i, v in u3 do
        local u9 = u8.Dock.Stations[i];
        u8.Fx:Attach(u9, {
            Scale = 1.06,
            Press = 0.95,
            Frames = { u9.Ring.Frame }
        });
        u9.Activated:Connect(function() -- Line: 69
            -- upvalues: v (copy), InventoryHandler (ref), u9 (copy), u8 (copy), i (copy)
            if v.Page == "Character" or InventoryHandler:IsPageOpen(v.Page) then
                InventoryHandler:Open(v.Page);

                return;
            end;

            if not u9:GetAttribute("Disabled") then
                u8.Fx:Play("Denied");
            end;

            InventoryHandler:ShowFloatingText(i == "Trader" and "No trader at this camp" or "Not open right now", Color3.fromRGB(255, 138, 128));
        end);
    end;

    local Points = u8.Points;
    local v10 = u8.Fx:Gilded(Points);
    u8.Fx:Attach(Points, {
        Scale = 1.05,
        Press = 0.95,
        HoverSound = "GildHover",
        PressSound = "Click",
        Frames = { Points.Border },
        OnHover = v10
    });
    Points.Activated:Connect(function() -- Line: 83
        -- upvalues: InventoryHandler (ref)
        InventoryHandler:OpenAttributes();
    end);

    local function watchCharacter(p11) -- Line: 86
        -- upvalues: u8 (copy)
        p11:GetAttributeChangedSignal("StatPoints"):Connect(function() -- Line: 87
            -- upvalues: u8 (ref)
            task.defer(function() -- Line: 88
                -- upvalues: u8 (ref)
                u8:RefreshPoints();
            end);
        end);
        task.defer(function() -- Line: 92
            -- upvalues: u8 (ref)
            u8:RefreshPoints();
        end);
    end;

    if LocalPlayer.Character then
        watchCharacter(LocalPlayer.Character);
    end;

    LocalPlayer.CharacterAdded:Connect(watchCharacter);
    local Ready = u8.Dock.Ready;
    u8.Fx:Attach(Ready, {
        Scale = 1.03,
        Press = 0.97,
        HoverSound = "EmberHover",
        PressSound = "EmberPress",
        Frames = { Ready.Border }
    });
    Ready.Activated:Connect(function() -- Line: 102
        -- upvalues: u8 (copy)
        u8:ReadyUp();
    end);
    UserInputService.InputBegan:Connect(function(p12, p13) -- Line: 105
        -- upvalues: UserInputService (ref), u8 (copy), InventoryHandler (ref)
        if p13 or UserInputService:GetFocusedTextBox() then
            return;
        end;

        if p12.KeyCode == Enum.KeyCode.R and (u8.Root.Visible and not InventoryHandler.InventoryUI.Visible) then
            u8:ReadyUp();

            return;
        end;

        if p12.KeyCode == Enum.KeyCode.L and (u8.Root.Visible and (u8.LeaveMedal.Visible and not InventoryHandler.InventoryUI.Visible)) then
            u8:RequestLeave();
        end;
    end);
    local LeaveMedal = u8.LeaveMedal;
    u8.Fx:Attach(LeaveMedal, {
        Scale = 1.06,
        Press = 0.95,
        Frames = { LeaveMedal.Ring.Frame }
    });
    LeaveMedal.Activated:Connect(function() -- Line: 115
        -- upvalues: u8 (copy)
        u8:RequestLeave();
    end);

    for _, v in { "Stay", "Leave" } do
        local v14 = u8.LeaveVote.Plate.Buttons[v];
        u8.Fx:Attach(v14, {
            Scale = 1.04,
            Frames = { v14.Border }
        });
        v14.Activated:Connect(function() -- Line: 121
            -- upvalues: u8 (copy), v (copy)
            u8:AnswerLeave(v == "Leave");
        end);
    end;

    for _, v in { "No", "Yes" } do
        local v15 = u8.KickVote.Plate.Buttons[v];
        u8.Fx:Attach(v15, {
            Scale = 1.04,
            Frames = { v15.Border }
        });
        v15.Activated:Connect(function() -- Line: 128
            -- upvalues: u8 (copy), v (copy)
            u8:AnswerKick(v == "Yes");
        end);
    end;

    local GameFolder = ReplicatedStorage:WaitForChild("GameFolder", 30);

    if GameFolder then
        for _, v in { "CampKickOpen", "CampKick" } do
            GameFolder:GetAttributeChangedSignal(v):Connect(function() -- Line: 135
                -- upvalues: u8 (copy)
                u8:RenderKick();
                u8:RenderSeals(u8.Votes);
            end);
        end;

        GameFolder:GetAttributeChangedSignal("CampKickNote"):Connect(function() -- Line: 140
            -- upvalues: GameFolder (copy), u8 (copy), InventoryHandler (ref), u1 (ref)
            local v16 = GameFolder:GetAttribute("CampKickNote") or "";
            local v17 = tostring(v16):match("|(.+)$");

            if v17 and u8.Root.Visible then
                InventoryHandler:ShowFloatingText(v17, u1.Warn);
            end;
        end);

        for _, v in { "CampLeaveOpen", "CampLeave" } do
            GameFolder:GetAttributeChangedSignal(v):Connect(function() -- Line: 147
                -- upvalues: u8 (copy)
                u8:RenderLeave();
            end);
        end;

        GameFolder:GetAttributeChangedSignal("CampLeaveNote"):Connect(function() -- Line: 151
            -- upvalues: GameFolder (copy), u8 (copy), InventoryHandler (ref), u1 (ref)
            local v18 = GameFolder:GetAttribute("CampLeaveNote") or "";
            local v19 = tostring(v18):match("|(.+)$");

            if v19 and u8.Root.Visible then
                InventoryHandler:ShowFloatingText(v19, u1.SubGold);
            end;
        end);
    end;

    local Coach = u8.Coach;

    for _, v in { "Skip", "Next" } do
        local v20 = Coach.Plate.Buttons[v];
        u8.Fx:Attach(v20, {
            Scale = 1.04,
            Frames = { v20.Border }
        });
        v20.Activated:Connect(function() -- Line: 162
            -- upvalues: v (copy), u8 (copy)
            if v == "Skip" then
                u8:EndTips(true);

                return;
            end;

            u8:NextTip();
        end);
    end;

    u8.Root:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 170
        -- upvalues: u8 (copy)
        task.spawn(function() -- Line: 171
            -- upvalues: u8 (ref)
            if u8.Root.Visible then
                u8:Refresh();

                return;
            end;

            u8:HideCoach();
        end);
    end);
    LocalPlayer:GetAttributeChangedSignal("CampTipsSeen"):Connect(function() -- Line: 179
        -- upvalues: LocalPlayer (ref), u8 (copy)
        if LocalPlayer:GetAttribute("CampTipsSeen") then
            u8:HideCoach();
        end;
    end);
    u8.Root:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 184
        -- upvalues: u8 (copy)
        u8:Scale();
    end);
    u8:Scale();

    local function queueRefresh() -- Line: 188
        -- upvalues: u8 (copy)
        if not u8.Root.Visible or u8.RefreshQueued then
            return;
        end;

        u8.RefreshQueued = true;
        task.delay(0.35, function() -- Line: 191
            -- upvalues: u8 (ref)
            u8.RefreshQueued = false;

            if u8.Root.Visible then
                u8:Refresh();
            end;
        end);
    end;

    task.spawn(function() -- Line: 198
        -- upvalues: LocalPlayer (ref), queueRefresh (copy), InventoryHandler (ref)
        local Inventory = LocalPlayer:WaitForChild("PlayerStorage"):WaitForChild("Inventory");
        Inventory.ChildAdded:Connect(queueRefresh);
        Inventory.ChildRemoved:Connect(queueRefresh);
        Inventory.DescendantAdded:Connect(queueRefresh);
        local InventoryUI = InventoryHandler.InventoryUI;

        while not InventoryUI do
            task.wait(0.5);
            InventoryUI = InventoryHandler.InventoryUI;
        end;

        InventoryUI:GetPropertyChangedSignal("Visible"):Connect(queueRefresh);
    end);
    local Vendors = ReplicatedStorage:WaitForChild("Vendors");

    local function watch(p21) -- Line: 211
        -- upvalues: u8 (copy)
        p21:GetAttributeChangedSignal("ItemLocked"):Connect(function() -- Line: 212
            -- upvalues: u8 (ref)
            if u8.Root.Visible then
                task.defer(function() -- Line: 214
                    -- upvalues: u8 (ref)
                    u8:Refresh();
                end);
            end;
        end);
    end;

    for _, child in Vendors:GetChildren() do
        child:GetAttributeChangedSignal("ItemLocked"):Connect(function() -- Line: 212
            -- upvalues: u8 (copy)
            if u8.Root.Visible then
                task.defer(function() -- Line: 214
                    -- upvalues: u8 (ref)
                    u8:Refresh();
                end);
            end;
        end);
    end;

    Vendors.ChildAdded:Connect(function(p22) -- Line: 223
        -- upvalues: u8 (copy)
        p22:GetAttributeChangedSignal("ItemLocked"):Connect(function() -- Line: 212
            -- upvalues: u8 (ref)
            if u8.Root.Visible then
                task.defer(function() -- Line: 214
                    -- upvalues: u8 (ref)
                    u8:Refresh();
                end);
            end;
        end);

        if u8.Root.Visible then
            task.defer(function() -- Line: 226
                -- upvalues: u8 (ref)
                u8:Refresh();
            end);
        end;
    end);
end;

function u5.Scale(p23) -- Line: 233
    -- upvalues: ScreenScale (copy)
    local AbsoluteSize = p23.Root.AbsoluteSize;

    if AbsoluteSize.X <= 0 then
        return;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    local math_clamp_ret = math.clamp(math_min_ret, 0.5, 1.25);

    for _, v in {
        p23.Dock,
        p23.Header,
        p23.Coach,
        p23.LeaveVote,
        p23.KickVote
    } do
        local HudScale = v:FindFirstChild("HudScale");

        if HudScale then
            HudScale.Scale = ScreenScale.Fit(v, math_clamp_ret);
        end;
    end;
end;

function u5.LeaveState(p24) -- Line: 245
    -- upvalues: ReplicatedStorage (copy), HttpService (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("CampLeave");
    end;

    if type(GameFolder) ~= "string" then
        return nil;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, GameFolder);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    return result;
end;

function u5.LeaveOpen(p25) -- Line: 253
    -- upvalues: ReplicatedStorage (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v26;

    if GameFolder == nil or GameFolder:GetAttribute("CampLeaveOpen") ~= true then
        v26 = false;
    else
        v26 = p25.Header.Visible;
    end;

    return v26;
end;

function u5.Fire(p27, p28, ...) -- Line: 258
    local PlayerClient = p27.Ui.PlayerClient;

    if PlayerClient then
        PlayerClient.PlayerRequest:FireServer(p28, ...);
    end;
end;

function u5.RequestLeave(p29) -- Line: 265
    if not p29:LeaveOpen() then
        p29.Fx:Play("Denied");

        return;
    end;

    if p29:LeaveState() then
        p29:AnswerLeave(true);

        return;
    end;

    if #p29.Ui:PartyMembers() > 1 then
        p29:Fire("CampLeave", true);

        return;
    end;

    p29.LeaveConfirm = not p29.LeaveConfirm;
    p29:RenderLeave();
end;

function u5.AnswerLeave(p30, p31) -- Line: 282
    if not p30.LeaveConfirm then
        p30:Fire("CampLeave", p31);

        return;
    end;

    p30.LeaveConfirm = false;
    p30:RenderLeave();

    if p31 then
        p30:Fire("CampLeave", true);
    end;
end;

function u5.DisplayName(p32, p33) -- Line: 294
    -- upvalues: Players (copy)
    local v34 = Players:FindFirstChild(p33);

    if v34 then
        p33 = v34.DisplayName or p33;
    end;

    return p33;
end;

function u5.RenderLeave(p35) -- Line: 299
    -- upvalues: u1 (copy), LocalPlayer (copy)
    local v36 = p35:LeaveOpen();
    p35.LeaveMedal.Visible = v36;
    p35.Dock.LeaveRule.Visible = v36;

    if not v36 then
        p35.LeaveConfirm = false;
    end;

    if v36 then
        v36 = p35:LeaveState();
    end;

    local Plate = p35.LeaveVote.Plate;
    local Names = Plate.Names;

    for _, child in Names:GetChildren() do
        if child:IsA("Frame") and child.Name ~= "ChipTemplate" then
            child:Destroy();
        end;
    end;

    p35.LeaveEnds = nil;

    if v36 then
        p35.LeaveConfirm = false;
        local v37 = {};

        for _, v in v36.Yes or {} do
            v37[v] = true;
        end;

        Plate.Title.Text = "Save and leave?";
        Plate.Body.Text = `{v36.By or "Someone"} wants to rest here. Everyone has to agree; then the run saves and you all go back to Grimwilds.`;

        for i, v in v36.All or {} do
            local v38 = Names.ChipTemplate:Clone();
            v38.Name = v;
            v38.LayoutOrder = i;
            v38.Visible = true;
            local v39 = v37[v] == true;
            v38.Label.Text = string.upper(p35:DisplayName(v)) .. (v39 and "  ✓" or "  …");
            v38.Label.TextColor3 = v39 and Color3.fromRGB(159, 224, 138) or u1.Bone;
            v38.UIStroke.Color = v39 and Color3.fromRGB(126, 217, 87) or Color3.fromRGB(111, 104, 92);
            v38.Parent = Names;
        end;

        local v40 = v37[LocalPlayer.Name] == true;
        Plate.Buttons.Leave.Label.Text = v40 and "AGREED" or "AGREE";
        Plate.Buttons.Leave:SetAttribute("Disabled", v40);
        Plate.Timer.Visible = true;
        p35.LeaveEnds = tonumber(v36.Ends);
        p35.LeaveVote.Visible = true;
        p35:TickLeave();
    elseif p35.LeaveConfirm then
        Plate.Title.Text = "Save and leave?";
        Plate.Body.Text = "The run saves here. Pick it back up from Set Out in Grimwilds.";
        Plate.Buttons.Leave.Label.Text = "LEAVE";
        Plate.Buttons.Leave:SetAttribute("Disabled", false);
        Plate.Timer.Visible = false;
        p35.LeaveVote.Visible = true;
    else
        p35.LeaveVote.Visible = false;
    end;

    p35:RenderKick();
end;

function u5.KickRead(p41, p42) -- Line: 354
    -- upvalues: ReplicatedStorage (copy), HttpService (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        GameFolder = GameFolder:GetAttribute(p42);
    end;

    if type(GameFolder) ~= "string" then
        return nil;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, GameFolder);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    return result;
end;

function u5.CanKick(p43, p44) -- Line: 362
    -- upvalues: LocalPlayer (copy)
    if p44 == LocalPlayer or not p43.Header.Visible then
        return false;
    end;

    local v45 = p43:KickRead("CampKickOpen");

    if not v45 or p43:KickRead("CampKick") then
        return false;
    end;

    if table.find(v45.Called or {}, LocalPlayer.Name) or table.find(v45.Immune or {}, (tostring(p44.UserId))) then
        return false;
    end;

    local v46;

    if p44:GetAttribute("Rejoining") == nil then
        v46 = p44:GetAttribute("Spectator") ~= true;
    else
        v46 = false;
    end;

    return v46;
end;

function u5.PromptKick(p47, p48) -- Line: 370
    if not p47:CanKick(p48) then
        p47.Fx:Play("Denied");

        return;
    end;

    p47.KickConfirm = p48;
    p47.Fx:Play("Click");
    p47:RenderKick();
end;

function u5.AnswerKick(p49, p50) -- Line: 380
    -- upvalues: LocalPlayer (copy)
    local KickConfirm = p49.KickConfirm;

    if KickConfirm then
        p49.KickConfirm = nil;
        p49:RenderKick();

        if p50 and KickConfirm.Parent then
            p49:Fire("CampKick", true, KickConfirm.UserId);
        end;

        return;
    end;

    local v51 = p49:KickRead("CampKick");

    if not v51 or v51.Target == LocalPlayer.Name then
        return;
    end;

    if table.find(v51.Yes or {}, LocalPlayer.Name) or table.find(v51.No or {}, LocalPlayer.Name) then
        return;
    end;

    p49:Fire("CampKick", p50);
end;

function u5.RenderKick(p52) -- Line: 396
    -- upvalues: LocalPlayer (copy), u1 (copy)
    local KickVote = p52.KickVote;

    if not KickVote then
        return;
    end;

    local Plate = KickVote.Plate;
    local v53 = p52.Header.Visible and p52:KickRead("CampKick");

    if v53 or p52.KickConfirm and not (p52.KickConfirm.Parent and p52:CanKick(p52.KickConfirm)) then
        p52.KickConfirm = nil;
    end;

    Plate.Position = UDim2.fromOffset(640, p52.LeaveVote.Visible and 402 or 182);
    local Names = Plate.Names;

    for _, child in Names:GetChildren() do
        if child:IsA("Frame") and child.Name ~= "ChipTemplate" then
            child:Destroy();
        end;
    end;

    p52.KickEnds = nil;
    local Buttons = Plate.Buttons;

    if not v53 then
        if not p52.KickConfirm then
            KickVote.Visible = false;

            return;
        end;

        Plate.Title.Text = `Vote to kick {p52.KickConfirm.DisplayName}?`;
        Plate.Body.Text = "More than half of the party has to agree within 30 seconds. A kicked player can rejoin once; a second kick keeps them out.";
        Buttons.Visible = true;
        Buttons.Yes.Label.Text = "START VOTE";
        Buttons.No.Label.Text = "CANCEL";
        Buttons.Yes:SetAttribute("Disabled", false);
        Buttons.No:SetAttribute("Disabled", false);
        Plate.Timer.Visible = false;
        KickVote.Visible = true;

        return;
    end;

    local v54 = v53.Target == LocalPlayer.Name;
    local v55 = {};
    local v56 = {};

    for _, v in v53.Yes or {} do
        v55[v] = true;
    end;

    for _, v in v53.No or {} do
        v56[v] = true;
    end;

    Plate.Title.Text = v54 and "Your party is voting" or `Kick {v53.TargetName or "them"}?`;
    local v57 = v53.Last and "They were voted out once already, so this time they can\'t come back." or "They can rejoin the run once from Grimwilds.";
    Plate.Body.Text = v54 and `{v53.By or "Someone"} started a vote to kick you. {v53.Need or 2} yes votes send you back to Grimwilds.` or `{v53.By or "Someone"} wants them out. Needs {v53.Need or 2} yes votes. {v57}`;

    for i, v in v53.All or {} do
        local v58 = Names.ChipTemplate:Clone();
        v58.Name = v;
        v58.LayoutOrder = i;
        v58.Visible = true;
        local v59 = v55[v] and "  ✓" or (v56[v] and "  ✕" or "  …");
        v58.Label.Text = string.upper(p52:DisplayName(v)) .. v59;
        v58.Label.TextColor3 = v55[v] and u1.Warn or (v56[v] and Color3.fromRGB(159, 224, 138) or u1.Bone);
        v58.UIStroke.Color = v55[v] and Color3.fromRGB(217, 87, 63) or (v56[v] and Color3.fromRGB(126, 217, 87) or Color3.fromRGB(111, 104, 92));
        v58.Parent = Names;
    end;

    local v60 = v55[LocalPlayer.Name] or v56[LocalPlayer.Name];
    Buttons.Visible = not v54;
    Buttons.Yes.Label.Text = v55[LocalPlayer.Name] and "KICKED" or "KICK";
    Buttons.No.Label.Text = v56[LocalPlayer.Name] and "KEPT" or "KEEP";
    Buttons.Yes:SetAttribute("Disabled", v60 == true);
    Buttons.No:SetAttribute("Disabled", v60 == true);
    Plate.Timer.Visible = true;
    p52.KickEnds = tonumber(v53.Ends);
    KickVote.Visible = true;
    p52:TickKick();
end;

function u5.TickKick(u61) -- Line: 462
    if u61.KickTicking then
        return;
    end;

    u61.KickTicking = true;
    task.spawn(function() -- Line: 465
        -- upvalues: u61 (copy)
        while u61.KickVote.Visible and u61.KickEnds do
            local v62 = u61.KickEnds - workspace:GetServerTimeNow();
            local math_ceil_ret = math.ceil(v62);
            local math_max_ret = math.max(0, math_ceil_ret);
            u61.KickVote.Plate.Timer.Text = string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
            task.wait(0.25);
        end;

        u61.KickTicking = false;
    end);
end;

function u5.TickLeave(u63) -- Line: 475
    if u63.LeaveTicking then
        return;
    end;

    u63.LeaveTicking = true;
    task.spawn(function() -- Line: 478
        -- upvalues: u63 (copy)
        while u63.LeaveVote.Visible and u63.LeaveEnds do
            local v64 = u63.LeaveEnds - workspace:GetServerTimeNow();
            local math_ceil_ret = math.ceil(v64);
            local math_max_ret = math.max(0, math_ceil_ret);
            u63.LeaveVote.Plate.Timer.Text = string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
            task.wait(0.25);
        end;

        u63.LeaveTicking = false;
    end);
end;

function u5.ReadyUp(p65) -- Line: 488
    -- upvalues: LocalPlayer (copy), InventoryHandler (copy)
    if p65.ReadyCooldown and os.clock() - p65.ReadyCooldown < 0.4 then
        return;
    end;

    p65.ReadyCooldown = os.clock();
    local PlayerClient = p65.Ui.PlayerClient;

    if table.find(p65.Votes[1] or {}, LocalPlayer.Name) ~= nil then
        p65:ClearWarning();

        if PlayerClient then
            PlayerClient.PlayerRequest:FireServer("ClearVote");
        end;

        return;
    end;

    local v66, v67 = InventoryHandler:CanSpendPoints();

    if v66 and not p65:IsWarning() then
        p65:WarnUnspent(v67);

        return;
    end;

    p65:ClearWarning();

    if PlayerClient then
        PlayerClient.PlayerRequest:FireServer("SetVote", 1);
    end;
end;

function u5.IsWarning(p68) -- Line: 511
    local v69;

    if p68.ReadyWarnAt == nil then
        v69 = false;
    else
        v69 = os.clock() - p68.ReadyWarnAt < 4;
    end;

    return v69;
end;

function u5.WarnUnspent(u70, p71) -- Line: 515
    -- upvalues: u1 (copy), TweenService (copy), u2 (copy)
    u70.ReadyWarnAt = os.clock();
    local ReadyWarnAt = u70.ReadyWarnAt;
    u70.Fx:Play("Denied");
    local Ready = u70.Dock.Ready;
    Ready.Title.Text = "READY ANYWAY?";
    Ready.Sub.Text = `{p71} {p71 == 1 and "POINT" or "POINTS"} UNSPENT  ·  PRESS AGAIN`;
    local Points = u70.Points;
    Points.Sub.Text = "SPEND THEM BEFORE YOU LEAVE";
    Points.Sub.TextColor3 = u1.Warn;
    Points.Warn.BackgroundTransparency = 0.5;
    TweenService:Create(Points.Warn, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
    task.spawn(function() -- Line: 527
        -- upvalues: u2 (ref), u70 (copy), ReadyWarnAt (copy)
        for _, v in u2 do
            if u70.ReadyWarnAt ~= ReadyWarnAt then
                break;
            end;

            u70.PointsShake = v;
            task.wait(0.04);
        end;

        u70.PointsShake = 0;
    end);
    task.delay(4, function() -- Line: 535
        -- upvalues: u70 (copy), ReadyWarnAt (copy)
        if u70.ReadyWarnAt == ReadyWarnAt then
            u70:ClearWarning();
        end;
    end);
end;

function u5.ClearWarning(p72) -- Line: 542
    -- upvalues: u1 (copy)
    if not p72.ReadyWarnAt then
        return;
    end;

    p72.ReadyWarnAt = nil;
    p72.PointsShake = 0;
    local Points = p72.Points;
    Points.Sub.Text = "UNSPENT";
    Points.Sub.TextColor3 = u1.SubGold;
    p72:RenderSeals(p72.Votes);
end;

function u5.RefreshPoints(p73) -- Line: 552
    -- upvalues: InventoryHandler (copy), TweenService (copy), u1 (copy)
    local v74, v75 = InventoryHandler:CanSpendPoints();
    local v76 = v74 and p73.Root.Visible and not p73.TipsShowing;
    local Points = p73.Points;
    local v77;

    if v76 then
        v77 = not Points.Visible;
    else
        v77 = v76;
    end;

    Points.Visible = v76;

    if v76 then
        Points.Sigil.Count.Text = tostring(v75);
        Points.Title.Text = v75 == 1 and "Attribute Point" or "Attribute Points";

        if v77 then
            p73.Fx:Play("AttributePoint");
            Points.Flash.BackgroundTransparency = 0.45;
            TweenService:Create(Points.Flash, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
        end;
    elseif p73.ReadyWarnAt then
        p73:ClearWarning();
    end;

    local Bag = p73.Dock.Stations.Bag;
    local Badge = Bag:FindFirstChild("Badge");

    if Badge then
        Badge.Visible = v76;
        Badge.Text.Text = tostring(v75);
    end;

    Bag:SetAttribute("Lit", v76);
    Bag.Ring.Aura.ImageColor3 = u1.Gold;
end;

function u5.Refresh(u78) -- Line: 579
    -- upvalues: InventoryHandler (copy), ReplicatedStorage (copy), u1 (copy), u3 (copy), LocalPlayer (copy)
    local Header = u78.Header;
    local v79 = u78.Ui.TravelInfo or {};
    local v80 = v79.Kind == "Camp" and true or InventoryHandler:AtCamp();
    Header.Visible = v80;
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v81 = v79.Zone or (GameFolder and GameFolder:GetAttribute("Zone") or "");
    local v82 = v79.Night ~= false;
    local v83 = v79.Day or 1;
    local v84 = nil;

    for _, v in require(ReplicatedStorage.Data.ZoneData) do
        if type(v) == "table" and v.ZoneName == v81 then
            v84 = v.Tide;
        end;
    end;

    Header.Eyebrow.Label.Text = `{v84 and (v82 and v84.Night or v84.Day) or (v82 and "NIGHT" or "DAY")} {v83}  ·  {string.upper(v81)}`;
    Header.Eyebrow.Label.TextColor3 = v82 and u1.Night or u1.Day;
    local RecipeStates = InventoryHandler:GetRecipeStates();
    local Stash = InventoryHandler.Vendors.Stash;
    local v85 = 0;

    for _, v in pairs(Stash and Stash.Items or {}) do
        if v.ClassName ~= "Gold" then
            v85 = v85 + 1;
        end;
    end;

    local v86 = {
        Craft = RecipeStates.Ready > 0 and tostring(RecipeStates.Ready) or nil,
        Stash = v85 > 0 and tostring(v85) or nil
    };

    for i, v in u3 do
        local v87 = u78.Dock.Stations[i];
        local v88 = v.Page == "Character" and true or InventoryHandler:IsPageOpen(v.Page);
        local v89;

        if v88 then
            v89 = i ~= "Bag";
        else
            v89 = v88;
        end;

        v87.Ring.Glyph.ImageColor3 = not v88 and u1.Locked or (v89 and u1.Ember or u1.Body);
        v87.Ring.Frame.ImageColor3 = v88 and u1.Bone or Color3.fromRGB(110, 104, 92);
        v87.Ring.Frame:SetAttribute("Base", v87.Ring.Frame.ImageColor3);
        v87.Label.TextColor3 = v88 and u1.Body or u1.Locked;
        v87.Ring.Lock.Visible = not v88;
        v87:SetAttribute("Lit", v89);
        v87:SetAttribute("Disabled", not v88);
        local Badge = v87:FindFirstChild("Badge");

        if Badge then
            if v88 then
                v88 = v86[i] ~= nil;
            end;

            Badge.Visible = v88;
            Badge.Text.Text = v86[i] or "";
        end;
    end;

    u78:RefreshPoints();
    u78:RenderSeals(u78.Votes);
    u78:RenderLeave();

    if v80 and InventoryHandler:IsPageOpen("Craft") then
        if u78.Root.Visible and not (LocalPlayer:GetAttribute("CampTipsSeen") or (LocalPlayer:GetAttribute("Tutorial") or (u78.TipsActive or u78.TipsDone))) then
            task.delay(0.8, function() -- Line: 635
                -- upvalues: u78 (copy), InventoryHandler (ref)
                if u78.Root.Visible and not (u78.TipsActive or (u78.TipsDone or not InventoryHandler:IsPageOpen("Craft"))) then
                    u78:StartTips();
                end;
            end);
        end;

        return;
    end;

    if u78.TipsActive then
        u78:HideCoach();
    end;
end;

function u5.RenderSeals(u90, p91) -- Line: 643
    -- upvalues: Players (copy), LocalPlayer (copy), u1 (copy), InputMode (copy)
    u90.Votes = p91 or {};
    local Seals = u90.Dock.Seals;

    for _, child in Seals:GetChildren() do
        if child.Name == "Seal" then
            child:Destroy();
        end;
    end;

    local u92 = {};

    for _, v in u90.Votes[1] or {} do
        u92[v] = true;
    end;

    local v93 = {};

    for _, v in Players:GetPlayers() do
        if v:GetAttribute("Spectator") ~= true then
            table.insert(v93, v);
        end;
    end;

    table.sort(v93, function(p94, p95) -- Line: 661
        -- upvalues: LocalPlayer (ref)
        if p94 == LocalPlayer then
            return true;
        end;

        if p95 == LocalPlayer then
            return false;
        end;

        return p94.Name < p95.Name;
    end);
    local v96 = 0;

    for i, v in v93 do
        local u97 = Seals.SealTemplate:Clone();
        u97.Name = "Seal";
        u97.Visible = true;
        u97.LayoutOrder = i;
        u97.Initial.Text = string.upper((string.sub(v.DisplayName, 1, 1)));
        u97.Initial.TextColor3 = v == LocalPlayer and u1.Self or u1.Body;
        u97.Check.Visible = u92[v.Name] == true;
        u97.Ring.ImageColor3 = u92[v.Name] and Color3.fromRGB(126, 217, 87) or u1.Bone;

        if u90:CanKick(v) then
            local TextButton = Instance.new("TextButton");
            TextButton.Name = "KickHit";
            TextButton.Text = "";
            TextButton.BackgroundTransparency = 1;
            TextButton.Size = UDim2.fromScale(1, 1);
            TextButton.ZIndex = u97.ZIndex + 5;
            local TextLabel = Instance.new("TextLabel");
            TextLabel.Name = "KickTip";
            TextLabel.BackgroundTransparency = 1;
            TextLabel.AnchorPoint = Vector2.new(0.5, 1);
            TextLabel.Position = UDim2.new(0.5, 0, 0, -4);
            TextLabel.Size = UDim2.fromOffset(160, 18);
            TextLabel.Font = u97.Initial.Font;
            TextLabel.TextSize = 14;
            TextLabel.TextColor3 = u1.Warn;
            TextLabel.TextStrokeTransparency = 0.4;
            TextLabel.Text = `VOTE TO KICK {string.upper(v.DisplayName)}`;
            TextLabel.Visible = false;
            TextLabel.ZIndex = TextButton.ZIndex;
            TextLabel.Parent = u97;
            TextButton.MouseEnter:Connect(function() -- Line: 697
                -- upvalues: TextLabel (copy), u97 (copy), u1 (ref)
                TextLabel.Visible = true;
                u97.Ring.ImageColor3 = u1.Warn;
            end);
            TextButton.MouseLeave:Connect(function() -- Line: 701
                -- upvalues: TextLabel (copy), u97 (copy), u92 (copy), v (copy), u1 (ref)
                TextLabel.Visible = false;
                u97.Ring.ImageColor3 = u92[v.Name] and Color3.fromRGB(126, 217, 87) or u1.Bone;
            end);
            TextButton.Activated:Connect(function() -- Line: 705
                -- upvalues: u90 (copy), v (copy)
                u90:PromptKick(v);
            end);
            TextButton.Parent = u97;
        end;

        u97.Parent = Seals;

        if u92[v.Name] then
            v96 = v96 + 1;
        end;
    end;

    local v98 = false;

    for i in u92 do
        if u90.ReadyShown and not u90.ReadyShown[i] then
            v98 = true;
        end;
    end;

    u90.ReadyShown = u92;

    if v98 and u90.Root.Visible then
        u90.Fx:Play("Stamp");
    end;

    local Ready = u90.Dock.Ready;
    local v99 = u92[LocalPlayer.Name] == true;

    if v99 and u90.ReadyWarnAt then
        u90.ReadyWarnAt = nil;
        u90.PointsShake = 0;
        u90.Points.Sub.Text = "UNSPENT";
        u90.Points.Sub.TextColor3 = u1.SubGold;
    end;

    if u90:IsWarning() then
        return;
    end;

    Ready.Title.Text = v99 and "READY" or "READY UP";
    local v100 = InputMode.Get() == "KeyboardMouse";
    Ready.Sub.Text = v100 and (v99 and `{v96} OF {#v93} READY  ·  R TO UNREADY` or `{v96} OF {#v93} READY  ·  R`) or `{v96} OF {#v93} READY`;
end;

function u5.Animate(u101) -- Line: 739
    -- upvalues: u3 (copy)
    local Ready = u101.Dock.Ready;
    local Flow = Ready.Fill.Flow;
    local Sparks = Ready.Fill.Sparks;
    local Fire = u101.Header.Fire;
    task.spawn(function() -- Line: 744
        -- upvalues: u101 (copy), Flow (copy), Ready (copy), Fire (copy), u3 (ref), Sparks (copy)
        local v102 = 0;

        while u101.Root.Parent do
            local v103;

            if u101.Root.Visible then
                v103 = os.clock();
                Flow.Position = UDim2.new(0, 0, 0, -math.floor(v103 % 7 / 7 * 256));
                local v104 = (math.sin(v103 * 2.4) + 1) / 2;
                Ready.Fill.Glow.ImageTransparency = v104 * 0.3 + 0.25;
                Fire.ImageTransparency = 0.72 + math.noise(v103 * 1.7, 0.3) * 0.18;
                local Points = u101.Points;

                if Points.Visible then
                    local v105 = math.sin(v103 * 2.6) * 2.5 + 0.5;
                    local math_floor_ret = math.floor(v105);
                    Points.Position = u101.PointsBase + UDim2.fromOffset(u101.PointsShake, math_floor_ret);
                    local v106 = (math.sin(v103 * 3.1) + 1) / 2;
                    Points.Halo.ImageTransparency = (1 - v106) * 0.3 + 0.48;
                    Points.Sigil.Glow.ImageTransparency = (1 - v106) * 0.45 + 0.2;
                    Points.Pointer.Position = UDim2.new(0.5, 0, 1, math.floor(v106 * 3 + 0.5) + -3);
                end;

                for i in u3 do
                    local v107 = u101.Dock.Stations[i];
                    local Aura = v107.Ring.Aura;

                    if v107:GetAttribute("Lit") then
                        Aura.ImageTransparency = (math.sin(v103 * 2.2 + #i) + 1) / 2 * 0.35 + 0.45;
                    else
                        Aura.ImageTransparency = 1;
                    end;
                end;

                if v103 - v102 > 0.14 then
                    u101.Fx:Spark(Sparks, function() -- Line: 774
                        return Color3.fromRGB(255, math.random(170, 220), math.random(90, 140));
                    end, 40, { 2, 3, 3, 4 });
                else
                    v103 = v102;
                end;
            else
                v103 = v102;
            end;

            task.wait(0.03333333333333333);
            v102 = v103;
        end;
    end);
end;

function u5.StartTips(p108) -- Line: 784
    p108.TipsActive = true;
    p108.TipIndex = 0;
    p108:NextTip();
end;

function u5.NextTip(p109) -- Line: 790
    -- upvalues: u4 (copy), InventoryHandler (copy), InputMode (copy), TweenService (copy), TweenInfo_new_ret (copy)
    p109.TipIndex = (p109.TipIndex or 0) + 1;
    local v110 = u4[p109.TipIndex];

    while v110 and (v110.Station == "Trader" and not InventoryHandler:IsPageOpen("Trader")) do
        p109.TipIndex = p109.TipIndex + 1;
        v110 = u4[p109.TipIndex];
    end;

    if not v110 then
        p109:EndTips(false);

        return;
    end;

    local v111 = 0;

    for _, v in u4 do
        if v.Station ~= "Trader" or InventoryHandler:IsPageOpen("Trader") then
            v111 = v111 + 1;
        end;
    end;

    local Coach = p109.Coach;
    local v112 = p109.Dock.Stations[v110.Station];
    local Plate = Coach.Plate;
    Plate.Eyebrow.Label.Text = `NEW AT CAMP  ·  {math.min(p109.TipIndex, v111)} OF {v111}`;
    Plate.Title.Text = v110.Title;
    Plate.Body.Text = InputMode.Get() ~= "KeyboardMouse" and v110.PadBody or v110.Body;
    Plate.Buttons.Next.Label.Text = v111 <= p109.TipIndex and "GOT IT" or "NEXT";
    local v113 = v112.Position.X.Offset + v112.Size.X.Offset / 2;
    local v114 = 820 + v112.Position.Y.Offset + 48;
    local v115 = Coach:FindFirstChild("HudScale") and (Coach.HudScale.Scale or 1) or 1;

    if v112.AbsoluteSize.X > 0 and v115 > 0 then
        local v116 = v112.AbsolutePosition + v112.AbsoluteSize / 2 - Coach.AbsolutePosition;
        v113 = v116.X / v115;
        v114 = v116.Y / v115;
    end;

    Plate.Position = UDim2.fromOffset(math.clamp(v113 - 210, 20, 1480), (math.min(600, v114 - 220)));
    Plate.Pointer.Position = UDim2.new(0, v113 - Plate.Position.X.Offset, 1, 0);
    Coach.Pulse.Position = UDim2.fromOffset(v113, v114);
    Coach.Visible = true;
    local CoachDim = p109.Root.CoachDim;

    if not p109.TipsShowing then
        CoachDim.BackgroundTransparency = 1;
        TweenService:Create(CoachDim, TweenInfo_new_ret, {
            BackgroundTransparency = 0.5
        }):Play();
    end;

    p109.TipsShowing = true;
    p109:RefreshPoints();
    Plate.Scale.Scale = 0.92;
    TweenService:Create(Plate.Scale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    p109.Fx:Play("Click");
    p109:PulseLoop();
end;

function u5.PulseLoop(u117) -- Line: 839
    -- upvalues: TweenService (copy)
    local u118 = (u117.PulseToken or 0) + 1;
    u117.PulseToken = u118;
    local Pulse = u117.Coach.Pulse;
    task.spawn(function() -- Line: 843
        -- upvalues: u117 (copy), u118 (copy), Pulse (copy), TweenService (ref)
        while u117.PulseToken == u118 and u117.Coach.Visible do
            Pulse.Size = UDim2.fromOffset(110, 110);
            Pulse.UIStroke.Transparency = 0;
            TweenService:Create(Pulse, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(190, 190)
            }):Play();
            TweenService:Create(Pulse.UIStroke, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
            task.wait(1.6);
        end;
    end);
end;

function u5.HideCoach(p119) -- Line: 854
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    p119.PulseToken = (p119.PulseToken or 0) + 1;
    p119.TipsShowing = false;

    if p119.Coach then
        p119.Coach.Visible = false;
    end;

    if p119.Root and p119.Root:FindFirstChild("CoachDim") then
        TweenService:Create(p119.Root.CoachDim, TweenInfo_new_ret, {
            BackgroundTransparency = 1
        }):Play();
    end;

    p119.TipsActive = false;

    if p119.Points then
        p119:RefreshPoints();
    end;
end;

function u5.EndTips(p120, p121) -- Line: 869
    p120.TipsDone = true;
    p120:HideCoach();
    p120.Fx:Play("Click");
    local PlayerClient = p120.Ui.PlayerClient;

    if PlayerClient then
        PlayerClient.PlayerRequest:FireServer("MarkTutorial", "CampTips");
    end;
end;

function u5.OnState(u122, u123) -- Line: 879
    task.spawn(function() -- Line: 880
        -- upvalues: u123 (copy), u122 (copy)
        if u123 == "Camp" then
            u122:Refresh();

            return;
        end;

        u122:HideCoach();
        u122.LeaveConfirm = false;
        u122.KickConfirm = nil;
        u122:RenderLeave();
    end);
end;

return u5;
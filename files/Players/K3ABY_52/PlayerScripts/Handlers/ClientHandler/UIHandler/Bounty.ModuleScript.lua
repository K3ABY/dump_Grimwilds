-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local InputMode = require(game:GetService("ReplicatedStorage"):WaitForChild("InputMode"));
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local Lighting = game:GetService("Lighting");
local Debris = game:GetService("Debris");
local LocalPlayer = Players.LocalPlayer;
local BountyData = require(ReplicatedStorage.Data.BountyData);
local BalanceData = require(ReplicatedStorage.Data.BalanceData);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local ButtonFX = require(script.Parent.ButtonFX);
local Color3_fromRGB_ret = Color3.fromRGB(58, 42, 30);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 126, 94);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 40, 30);
local Color3_fromRGB_ret4 = Color3.fromRGB(206, 188, 152);
local Color3_fromRGB_ret5 = Color3.fromRGB(122, 84, 196);
local Color3_fromRGB_ret6 = Color3.fromRGB(150, 36, 34);
local Color3_fromRGB_ret7 = Color3.fromRGB(240, 205, 120);
local u1 = {
    Taken = {
        Image = "rbxassetid://137847975051353",
        Colour = Color3.fromRGB(178, 42, 32),
        Size = Vector2.new(210, 66)
    },
    Done = {
        Image = "rbxassetid://126218247247713",
        Colour = Color3.fromRGB(58, 126, 46),
        Size = Vector2.new(183, 66)
    },
    Paid = {
        Image = "rbxassetid://106493702311876",
        Colour = Color3.fromRGB(176, 120, 30),
        Size = Vector2.new(164, 66)
    }
};
local u2 = { -2.4, 0.9, 2.2 };
local u3 = { -1.6, 0.7, 1.4 };
local UDim2_fromOffset_ret = UDim2.fromOffset(220, 290);
local TweenInfo_new_ret = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.13, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret4 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

local function hex(p4) -- Line: 36
    return string.format("rgb(%d,%d,%d)", math.floor(p4.R * 255), math.floor(p4.G * 255), (math.floor(p4.B * 255)));
end;

local u5 = {};
u5.__index = u5;

function u5.new(p6) -- Line: 43
    -- upvalues: u5 (copy), ReplicatedStorage (copy), ButtonFX (copy)
    local u7 = setmetatable({}, u5);
    u7.Ui = p6;
    u7.Root = p6.MainUI.UI;
    u7.Board = u7.Root:WaitForChild("BountyBoard");
    u7.Tracker = u7.Root:WaitForChild("BountyTracker");
    u7.SurfaceTemplate = ReplicatedStorage.Storage.UI:WaitForChild("BountyNoticeSurface");
    u7.Portraits = ReplicatedStorage.Storage:WaitForChild("BountyPortraits");
    u7.GameFolder = ReplicatedStorage:WaitForChild("GameFolder");
    u7.InteractRequest = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("InteractRequest");
    u7.Fx = ButtonFX.new(u7.Board.Sounds);
    u7.Surfaces = {};
    u7.BoardConnections = {};
    u7.State = "";
    u7.Swing = {
        Angle = 0,
        Velocity = 0
    };
    u7.HotSetters = {};
    u7:BindBoard();
    u7:BindTracker();
    task.spawn(function() -- Line: 61
        -- upvalues: u7 (copy)
        u7:WatchWorld();
    end);

    return u7;
end;

function u5.GetBounty(p8, p9, p10) -- Line: 67
    -- upvalues: BountyData (copy)
    local v11 = BountyData.Zones[p9 or ""];

    return v11 and (p10 and v11[p10]) or nil;
end;

function u5.GetPartySize(p12) -- Line: 72
    -- upvalues: Players (copy)
    local v13 = 0;

    for _, v in Players:GetPlayers() do
        if v:GetAttribute("Spectator") ~= true then
            v13 = v13 + 1;
        end;
    end;

    return math.max(v13, 1);
end;

function u5.SharedGold(p14, p15) -- Line: 82
    -- upvalues: BalanceData (copy)
    local v16 = (p15 or 0) * BalanceData.GetSharedGold(p14:GetPartySize());

    return math.round(v16);
end;

function u5.GetScale(p17) -- Line: 86
    local AbsoluteSize = p17.Root.AbsoluteSize;

    if AbsoluteSize.X <= 0 then
        return 1;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);

    return math.clamp(math_min_ret, 0.6, 1.25);
end;

function u5.GetEncounters(p18) -- Line: 92
    -- upvalues: ReplicatedStorage (copy)
    if p18.Encounters then
        return p18.Encounters;
    end;

    local v19 = {};

    for _, child in ipairs(ReplicatedStorage.Data.Encounters:GetChildren()) do
        if child:IsA("ModuleScript") then
            local success, result = pcall(require, child);

            if success and type(result) == "table" then
                v19[child.Name] = result;
            end;
        end;
    end;

    p18.Encounters = v19;

    return v19;
end;

function u5.GetFoundAt(p20, p21, p22, p23) -- Line: 107
    -- upvalues: BountyData (copy)
    local v24 = p20.GameFolder:GetAttribute("ZoneProgress") or 0;
    local v25 = {};

    for i, v in pairs(p20:GetEncounters()) do
        local v26;

        if v.MapZone == p21 and (v.MapType ~= "Camp" and v.Enabled ~= false) then
            v26 = not v.ForceOnly;

            if v26 then
                if v.EncounterType == "Boss" then
                    v26 = false;
                else
                    v26 = not v.RequiresFlags;
                end;
            end;
        else
            v26 = false;
        end;

        if v26 and (not v.MaxProgress or v24 <= v.MaxProgress) and BountyData.FindsTargets(p22, i, v) then
            local v27 = {
                Name = v.MapName or i,
                Share = p22.Type == "Clear" and 1 or BountyData.GetTargetShare(p22, v),
                Later = (v.MinProgress or 0) > v24 + BountyData.ReachAhead
            };
            table.insert(v25, v27);
        end;
    end;

    table.sort(v25, function(p28, p29) -- Line: 120
        if p28.Later ~= p29.Later then
            return not p28.Later;
        end;

        if p28.Share == p29.Share then
            return p28.Name < p29.Name;
        end;

        return p28.Share > p29.Share;
    end);
    local v30 = {};
    local v31 = {};

    for _, v in ipairs(v25) do
        if not (v30[v.Name] or v.Later) then
            v30[v.Name] = true;
            table.insert(v31, v.Name);
        end;
    end;

    if #v31 == 0 then
        return "";
    end;

    local v32 = {};

    for i = 1, math.min(p23, #v31) do
        table.insert(v32, v31[i]);
        local _ = i;
    end;

    local table_concat_ret = table.concat(v32, "  ·  ");

    if p23 < #v31 then
        table_concat_ret = table_concat_ret .. string.format("  ·  +%d more", #v31 - p23);
    end;

    return table_concat_ret;
end;

function u5.SetPortrait(p33, p34, p35) -- Line: 146
    if p34:GetAttribute("PortraitOf") == p35 then
        return;
    end;

    p34:SetAttribute("PortraitOf", p35);

    for _, child in ipairs(p34:GetChildren()) do
        if not child:IsA("Camera") then
            child:Destroy();
        end;
    end;

    local v36 = p34:FindFirstChildOfClass("Camera");

    if not v36 then
        v36 = Instance.new("Camera");
        v36.FieldOfView = 26;
        v36.Parent = p34;
    end;

    p34.CurrentCamera = v36;

    if p35 then
        p35 = p33.Portraits:FindFirstChild(p35);
    end;

    if not p35 then
        return;
    end;

    local v37 = p35:Clone();
    v37.Parent = p34;
    local BoundingBox, v38 = v37:GetBoundingBox();
    local Pivot = v37:GetPivot();
    local v39 = math.max(v38.X, v38.Z) > v38.Y * 1.25;

    if not v39 then
        BoundingBox = BoundingBox + Vector3.new(0, 1, 0) * v38.Y * 0.17;
        v38 = Vector3.new(v38.X, v38.Y * 0.66, v38.Z);
    end;

    local v40;

    if v39 then
        local v41 = v38.Z >= v38.X and BoundingBox.LookVector or BoundingBox.RightVector;

        if Pivot.LookVector:Dot(v41) < 0 then
            v41 = -v41;
        end;

        v40 = (v41:Cross(Vector3.new(0, 1, 0)).Unit + v41 * 0.45 + Vector3.new(0, 0.32, 0)).Unit;
    else
        v40 = (Pivot.LookVector * 0.92 + Pivot.RightVector * 0.42 + Vector3.new(0, 0.12, 0)).Unit;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(BoundingBox.Position + v40 * 10, BoundingBox.Position);
    local v42 = CFrame_lookAt_ret:PointToObjectSpace(BoundingBox.Position);
    local v43 = 0;
    local v44 = 0;
    local v45 = 0;

    for _, v in ipairs({ -1, 1 }) do
        local v46 = v;

        for _, v2 in ipairs({ -1, 1 }) do
            local v47 = v2;

            for _, v3 in ipairs({ -1, 1 }) do
                local v48 = CFrame_lookAt_ret:PointToObjectSpace(BoundingBox * Vector3.new(v38.X / 2 * v46, v38.Y / 2 * v47, v38.Z / 2 * v3)) - v42;
                local math_abs_ret = math.abs(v48.X);
                v43 = math.max(v43, math_abs_ret);
                local math_abs_ret2 = math.abs(v48.Y);
                v44 = math.max(v44, math_abs_ret2);
                local math_abs_ret3 = math.abs(v48.Z);
                v45 = math.max(v45, math_abs_ret3);
            end;
        end;
    end;

    local v49 = p34.Size.X.Offset / math.max(p34.Size.Y.Offset, 1);
    local v50 = math.rad(v36.FieldOfView) / 2;
    local v51 = math.tan(v50) * v49;
    local math_atan_ret = math.atan(v51);
    local v52 = v43 / math.tan(math_atan_ret);
    local v53 = v44 / math.tan(v50);
    local v54 = math.max(v52, v53) * 1.06 + v45 * 0.6;
    v36.CFrame = CFrame.lookAt(BoundingBox.Position + v40 * v54, BoundingBox.Position);
    p34.LightDirection = (-v40 + Vector3.new(0, -0.85, 0) - v36.CFrame.RightVector * 0.45).Unit;
end;

function u5.PlaySound(u55, u56, p57, u58, u59) -- Line: 204
    -- upvalues: Debris (copy)
    local u60 = u55.Board.Sounds:FindFirstChild(u56);

    if not (u60 and u60:IsA("Sound")) then
        return;
    end;

    task.delay(p57 or 0, function() -- Line: 207
        -- upvalues: u60 (copy), u56 (copy), u58 (copy), u59 (copy), u55 (copy), Debris (ref)
        local v61 = u60:Clone();
        v61.Name = u56 .. "Playing";
        v61.PlaybackSpeed = u58 or 1;
        v61.Volume = u60.Volume * (u59 or 1);
        v61.Parent = u55.Board.Sounds;
        v61:Play();
        Debris:AddItem(v61, 3);
    end);
end;

function u5.SetStamp(p62, p63, p64, p65) -- Line: 218
    -- upvalues: u1 (copy)
    p63.Visible = p64 ~= nil;

    if p64 then
        p64 = u1[p64];
    end;

    if not p64 then
        return;
    end;

    p63.Image = p64.Image;
    p63.ImageColor3 = p64.Colour;
    local v66 = p64.Size * (p65 or 1);
    p63.Size = UDim2.fromOffset(v66.X, v66.Y);
end;

function u5.PlayStamp(p67, p68, p69, p70, u71) -- Line: 228
    -- upvalues: TweenService (copy), TweenInfo_new_ret3 (copy), TweenInfo_new_ret2 (copy)
    p67:SetStamp(p68, p69, p70);
    local Pop = p68:FindFirstChild("Pop");
    p68.ImageTransparency = 1;

    if Pop then
        Pop.Scale = 2;
        TweenService:Create(Pop, TweenInfo_new_ret3, {
            Scale = 1
        }):Play();
    end;

    TweenService:Create(p68, TweenInfo_new_ret3, {
        ImageTransparency = 0.05
    }):Play();
    task.delay(0.12, function() -- Line: 237
        -- upvalues: u71 (copy), Pop (copy), TweenService (ref), TweenInfo_new_ret2 (ref)
        if u71 then
            u71:Play();
        end;

        if Pop then
            Pop.Scale = 0.94;
            TweenService:Create(Pop, TweenInfo_new_ret2, {
                Scale = 1
            }):Play();
        end;
    end);
end;

function u5.RenderTally(p72, p73, p74, p75, p76, p77) -- Line: 248
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local math_min_ret = math.min(p75, 4);

    for i = 1, 4 do
        local v78 = p73["Stroke" .. i];
        v78.Visible = i <= math_min_ret;
        v78.ImageColor3 = i <= p74 and Color3_fromRGB_ret or Color3_fromRGB_ret2;
        v78.ImageTransparency = i <= p74 and 0 or 0.3;
        local _ = i;
    end;

    local Slash = p73.Slash;
    Slash.Visible = p75 >= 5;
    Slash.ImageColor3 = p74 >= 5 and Color3_fromRGB_ret or Color3_fromRGB_ret2;
    Slash.ImageTransparency = p74 >= 5 and 0 or 0.3;
    local v79 = math.max(math_min_ret, 1) * p76 + 2;
    p73.Size = UDim2.fromOffset(v79, p73.Size.Y.Offset);
    Slash.Size = UDim2.fromOffset(math.max(v79 - 2, p77), Slash.Size.Y.Offset);

    return v79;
end;

function u5.RenderSeals(p80, p81, p82, p83) -- Line: 266
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local Seals = p81.Seals;
    local v84 = {};

    for i in string.gmatch(p82 or "", "%d+") do
        local v85 = tonumber(i);
        table.insert(v84, v85);
    end;

    local v86 = {};

    for i in string.gmatch(p81:GetAttribute("Voters") or "", "%d+") do
        v86[tonumber(i)] = true;
    end;

    p81:SetAttribute("Voters", p82 or "");

    for _, child in ipairs(Seals:GetChildren()) do
        if child.Name == "Seal" then
            child:Destroy();
        end;
    end;

    local v87 = false;

    for i, v in ipairs(v84) do
        local v88 = Seals.SealTemplate:Clone();
        v88.Name = "Seal";
        v88.Visible = true;
        v88.LayoutOrder = i;
        v88.Wax.ImageColor3 = v == LocalPlayer.UserId and Color3_fromRGB_ret5 or Color3_fromRGB_ret6;
        v88.Headshot.Image = "rbxthumb://type=AvatarHeadShot&id=" .. v .. "&w=100&h=100";
        v88.Parent = Seals;

        if p83 and not v86[v] then
            v88.Pop.Scale = 1.8;
            TweenService:Create(v88.Pop, TweenInfo_new_ret2, {
                Scale = 1
            }):Play();
            v87 = true;
        end;
    end;

    p81.Agree.Text = #v84 == 0 and "NO VOTES YET" or string.format("%d OF %d AGREE", #v84, p80:GetPartySize());

    return v84, v87;
end;

function u5.FillNotice(p89, p90, p91, p92, p93) -- Line: 301
    -- upvalues: BountyData (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local v94 = p92.Goal or BountyData.GetGoal(p91, p89:GetPartySize());
    local math_clamp_ret = math.clamp(p91.Difficulty or 1, 1, 5);
    p90.Kind.Text = "BOUNTY  ·  " .. (BountyData.Kinds[p91.Type] or "HUNT");
    p90.Title.Text = p91.Title;
    p90.Danger["Skull" .. 1].ImageColor3 = math_clamp_ret >= 1 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
    p90.Danger["Skull" .. 2].ImageColor3 = math_clamp_ret >= 2 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
    p90.Danger["Skull" .. 3].ImageColor3 = math_clamp_ret >= 3 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
    p90.Danger["Skull" .. 4].ImageColor3 = math_clamp_ret >= 4 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
    p90.Danger["Skull" .. 5].ImageColor3 = math_clamp_ret >= 5 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
    p90.Danger.Word.Text = string.upper(BountyData.DifficultyNames[math_clamp_ret] or "");
    p90.Objective.Text = BountyData.FormatObjective(p91, v94, Color3_fromRGB_ret3);
    p90.Flavour.Text = p91.Description or "";
    local v95 = p91.Rewards or {};
    local Rewards = p90.Rewards;
    Rewards.Gold.Visible = (v95.Gold or 0) > 0;
    Rewards.Gold.Amount.Text = tostring(p89:SharedGold(v95.Gold));
    Rewards.XP.Visible = (v95.XP or 0) > 0;
    Rewards.XP.Amount.Text = string.format("%d XP", v95.XP or 0);
    local v96 = v95.Items and v95.Items[1];
    Rewards.Item.Visible = v96 ~= nil;

    if v96 then
        Rewards.Item.Amount.Text = string.format("%d %s", v96.Quantity or 1, v96.Item);
    end;

    p89:SetPortrait(p90.Portrait, p91.Portrait);
    local Footer = p90.Footer;
    local State = p92.State;
    local v97 = State == "Offer";
    Footer.Agree.Visible = v97;
    Footer.Seals.Visible = v97;
    Footer.Tally.Visible = not v97;
    local v98 = {};
    local v99 = false;

    if v97 then
        v98, v99 = p89:RenderSeals(Footer, p92.Voters, p93);
    else
        local math_min_ret = math.min(p92.Progress or 0, v94);
        p89:RenderTally(Footer.Tally.Strokes, math_min_ret, v94, 14, 56);
        Footer.Tally.Count.Text = string.format("%d / %d", math_min_ret, v94);
    end;

    if not p92.KeepStamp then
        p89:SetStamp(p90.Stamp, State == "Active" and "Taken" or (State == "Complete" and "Done" or nil));
        p90.Stamp.ImageTransparency = 0.05;
    end;

    return v98, v99;
end;

function u5.WatchWorld(u100) -- Line: 345
    local Interactables = workspace:WaitForChild("Interactables");

    local function attach(u101) -- Line: 347
        -- upvalues: u100 (copy)
        if u101.Name ~= "BountyBoard" then
            return;
        end;

        for _, child in ipairs(u101:GetChildren()) do
            task.spawn(function() -- Line: 350
                -- upvalues: u100 (ref), u101 (copy), child (copy)
                u100:AttachCard(u101, child);
            end);
        end;

        u101.ChildAdded:Connect(function(p102) -- Line: 354
            -- upvalues: u100 (ref), u101 (copy)
            u100:AttachCard(u101, p102);
        end);
        u101.DescendantAdded:Connect(function(p103) -- Line: 357
            -- upvalues: u101 (copy), u100 (ref)
            if p103:IsA("BasePart") and (p103.Name == "Part" and (p103.Parent and (p103.Parent.Name == "Bounty" and p103.Parent.Parent == u101))) then
                u100:AttachCard(u101, p103.Parent);
            end;
        end);
    end;

    for _, child in ipairs(Interactables:GetChildren()) do
        attach(child);
    end;

    Interactables.ChildAdded:Connect(attach);
end;

function u5.AttachCard(u104, p105, p106) -- Line: 369
    -- upvalues: LocalPlayer (copy)
    if p106.Name ~= "Bounty" or not p106:IsA("Model") then
        return;
    end;

    local u107 = p106:FindFirstChild("Part") or p106:WaitForChild("Part", 5);

    if not u107 or u104.Surfaces[u107] then
        return;
    end;

    local v108 = u104.SurfaceTemplate:Clone();
    v108.Name = "BountyNotice";
    v108.Adornee = u107;
    v108.PixelsPerStud = 480 / math.max(u107.Size.Y, 0.5);
    v108.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local u109 = {
        Surface = v108,
        Part = u107,
        Model = p105
    };
    u104.Surfaces[u107] = u109;
    u109.Changed = u107.AttributeChanged:Connect(function() -- Line: 380
        -- upvalues: u104 (copy), u109 (copy)
        u104:RefreshSurface(u109);
    end);
    u109.Removed = u107.AncestryChanged:Connect(function() -- Line: 383
        -- upvalues: u107 (copy), u104 (copy)
        if not u107:IsDescendantOf(workspace) then
            u104:DetachCard(u107);
        end;
    end);
    u104:RefreshSurface(u109);
end;

function u5.DetachCard(p110, p111) -- Line: 391
    local v112 = p110.Surfaces[p111];

    if not v112 then
        return;
    end;

    p110.Surfaces[p111] = nil;
    v112.Changed:Disconnect();
    v112.Removed:Disconnect();
    v112.Surface:Destroy();
end;

function u5.RefreshSurface(p113, p114) -- Line: 400
    -- upvalues: u3 (copy)
    local Part = p114.Part;
    local Bounty = p113:GetBounty(Part:GetAttribute("BountyZone"), Part:GetAttribute("BountyId"));
    p114.Surface.Enabled = Bounty ~= nil;

    if not Bounty then
        return;
    end;

    local Notice = p114.Surface.Notice;
    Notice.Rotation = u3[Part:GetAttribute("CardIndex") or 2] or 0;
    p113:FillNotice(Notice, Bounty, {
        State = Part:GetAttribute("BountyState"),
        Goal = Part:GetAttribute("BountyGoal"),
        Progress = Part:GetAttribute("BountyProgress"),
        Voters = Part:GetAttribute("BountyVoters")
    }, true);
end;

function u5.GetCards(p115, p116) -- Line: 415
    local v117 = {};

    for _, child in ipairs(p116:GetChildren()) do
        local v118;

        if child.Name == "Bounty" then
            v118 = child:FindFirstChild("Part");
        else
            v118 = false;
        end;

        local v119;

        if v118 then
            v119 = v118:GetAttribute("CardIndex");
        else
            v119 = v118;
        end;

        if v119 then
            v117[v119] = v118;
        end;
    end;

    return v117;
end;

function u5.BindBoard(u120) -- Line: 427
    -- upvalues: UserInputService (copy), ScreenScale (copy)
    local Stage = u120.Board.Stage;

    for i = 1, 3 do
        local v121 = Stage.Slots["Slot" .. i];
        local Take = v121.Take;
        local Holder = v121.Holder;
        u120.Fx:Attach(Take, {
            Scale = 1.05,
            Press = 0.95,
            HoverSound = "GildHover",
            Frames = { Take.Border }
        });
        local v122 = u120.Fx:Gilded(Take, {});
        u120.HotSetters[i] = v122;
        Take.Activated:Connect(function() -- Line: 436
            -- upvalues: u120 (copy), i (copy)
            u120:Choose(i);
        end);
        Take.MouseEnter:Connect(function() -- Line: 439
            -- upvalues: u120 (copy), i (copy)
            u120:HoverSlot(i, true);
        end);
        Take.MouseLeave:Connect(function() -- Line: 442
            -- upvalues: u120 (copy), i (copy)
            u120:HoverSlot(i, false);
        end);
        Holder.MouseEnter:Connect(function() -- Line: 445
            -- upvalues: u120 (copy), i (copy)
            if u120:CanChoose(i) then
                u120.Fx:Play("Hover");
            end;

            u120:HoverSlot(i, true);
        end);
        Holder.MouseLeave:Connect(function() -- Line: 451
            -- upvalues: u120 (copy), i (copy)
            u120:HoverSlot(i, false);
        end);
        Holder.Activated:Connect(function() -- Line: 454
            -- upvalues: u120 (copy), i (copy)
            u120:Choose(i);
        end);
        local _ = i;
    end;

    u120.Fx:Attach(Stage.Close, {
        Scale = 1.04,
        Frames = { Stage.Close.Border }
    });
    Stage.Close.Activated:Connect(function() -- Line: 459
        -- upvalues: u120 (copy)
        u120:CloseBoard();
    end);
    local Abandon = Stage.Slots.Slot2:FindFirstChild("Abandon");

    if Abandon then
        u120.Fx:Attach(Abandon, {
            Scale = 1.04,
            Press = 0.95,
            Frames = { Abandon.Border }
        });
        Abandon.Activated:Connect(function() -- Line: 465
            -- upvalues: u120 (copy)
            u120:Abandon();
        end);
    end;

    UserInputService.InputBegan:Connect(function(p123, p124) -- Line: 469
        -- upvalues: u120 (copy), UserInputService (ref)
        if not u120.Board.Visible or UserInputService:GetFocusedTextBox() then
            return;
        end;

        if p123.KeyCode == Enum.KeyCode.Backspace then
            u120:CloseBoard();

            return;
        end;

        if not (p124 or p123.KeyCode ~= Enum.KeyCode.One and (p123.KeyCode ~= Enum.KeyCode.Two and p123.KeyCode ~= Enum.KeyCode.Three)) then
            local v125 = p123.KeyCode == Enum.KeyCode.One and 1 or (p123.KeyCode == Enum.KeyCode.Two and 2 or 3);

            if u120:CanChoose(v125) then
                u120:Choose(v125);
            end;
        end;
    end);
    u120.Root:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 480
        -- upvalues: Stage (copy), ScreenScale (ref), u120 (copy)
        local Scale = Stage.Scale;
        local Fit = ScreenScale.Fit;
        local math_min_ret = math.min(u120.Root.AbsoluteSize.X / 1920, u120.Root.AbsoluteSize.Y / 1080);
        Scale.Scale = Fit(Stage, (math.clamp(math_min_ret, 0.45, 1.25)));
        u120:PlaceTracker();
    end);
    local Scale = Stage.Scale;
    local Fit = ScreenScale.Fit;
    local math_min_ret = math.min(u120.Root.AbsoluteSize.X / 1920, u120.Root.AbsoluteSize.Y / 1080);
    Scale.Scale = Fit(Stage, (math.clamp(math_min_ret, 0.45, 1.25)));
end;

function u5.CanChoose(p126, p127) -- Line: 487
    -- upvalues: LocalPlayer (copy)
    local Model = p126.Model;

    if not (Model and p126.Board.Visible) then
        return false;
    end;

    local Attribute = Model:GetAttribute("BountyMode");

    if Attribute ~= "Offer" then
        local v128;

        if Attribute == "Complete" then
            v128 = p127 == 2;
        else
            v128 = false;
        end;

        return v128;
    end;

    local v129 = p126:GetCards(Model)[p127];
    local v130;

    if v129 == nil or v129:GetAttribute("BountyState") ~= "Offer" then
        v130 = false;
    else
        v130 = not string.find("," .. (v129:GetAttribute("BountyVoters") or "") .. ",", "," .. LocalPlayer.UserId .. ",", 1, true);
    end;

    return v130;
end;

function u5.HoverSlot(p131, p132, p133) -- Line: 498
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), UDim2_fromOffset_ret (copy)
    local v134 = p131.Board.Stage.Slots["Slot" .. p132];

    if p131.MomentLock and os.clock() < p131.MomentLock then
        return;
    end;

    local Holder = v134.Holder;

    if p133 then
        p133 = v134.Visible;
    end;

    TweenService:Create(Holder, TweenInfo_new_ret, {
        Rotation = p133 and 0 or (v134:GetAttribute("Tilt") or 0),
        Position = p133 and UDim2_fromOffset_ret - UDim2.fromOffset(0, 10) or UDim2_fromOffset_ret
    }):Play();
    TweenService:Create(Holder.Notice.Pop, TweenInfo_new_ret, {
        Scale = p133 and 1.035 or 1
    }):Play();
    local v135 = p131.HotSetters[p132];

    if v135 then
        if p133 then
            p133 = p131:CanChoose(p132);
        end;

        v135(p133);
    end;
end;

function u5.Choose(u136, p137) -- Line: 514
    if u136.MomentLock and os.clock() < u136.MomentLock then
        return;
    end;

    local Model = u136.Model;

    if not Model then
        return;
    end;

    local Attribute = Model:GetAttribute("BountyMode");

    if not u136:CanChoose(p137) then
        if Attribute == "Offer" or Attribute == "Active" then
            u136.Fx:Play("Denied");
        end;

        return;
    end;

    local u138 = Attribute == "Complete" and "Keeper" or p137;
    task.spawn(function() -- Line: 526
        -- upvalues: u136 (copy), Model (copy), u138 (copy)
        if not u136.InteractRequest:InvokeServer("Interact", Model, u138) and u136.Board.Visible then
            u136.Fx:Play("Denied");
        end;
    end);
end;

function u5.AbandonState(p139) -- Line: 534
    -- upvalues: LocalPlayer (copy)
    local Model = p139.Model;

    if Model then
        Model = Model:FindFirstChild("InteractionPart");
    end;

    local v140;

    if Model then
        v140 = Model:GetAttribute("AbandonFee");
    else
        v140 = Model;
    end;

    if not v140 then
        return nil;
    end;

    local v141 = {};

    for i in string.gmatch(Model:GetAttribute("AbandonVoters") or "", "[^,]+") do
        local v142 = tonumber(i);
        table.insert(v141, v142);
    end;

    return {
        Fee = v140,
        Voters = v141,
        Mine = table.find(v141, LocalPlayer.UserId) ~= nil
    };
end;

function u5.Abandon(u143) -- Line: 546
    if u143.MomentLock and os.clock() < u143.MomentLock then
        return;
    end;

    local Model = u143.Model;

    if Model and (u143.Board.Visible and (Model:GetAttribute("BountyMode") == "Active" and u143:AbandonState())) then
        task.spawn(function() -- Line: 553
            -- upvalues: u143 (copy), Model (copy)
            if not u143.InteractRequest:InvokeServer("Interact", Model, "Abandon") and u143.Board.Visible then
                u143.Fx:Play("Denied");
            end;
        end);

        return;
    end;

    u143.Fx:Play("Denied");
end;

function u5.ToggleBoard(p144, p145) -- Line: 561
    if p144.Board.Visible then
        p144:CloseBoard();

        return;
    end;

    p144:OpenBoard(p145);
end;

function u5.OpenBoard(u146, u147) -- Line: 569
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), Lighting (copy), TweenInfo_new_ret2 (copy), LocalPlayer (copy)
    if u146.State ~= "Camp" or u146.Root.InventoryUI.Visible then
        u146.Fx:Play("Denied");

        return;
    end;

    if not u147:GetAttribute("BountyMode") then
        u146.Fx:Play("Denied");

        return;
    end;

    u146.Model = u147;
    local Board = u146.Board;
    Board.Visible = true;
    Board.Dim.BackgroundTransparency = 1;
    Board.Vignette.ImageTransparency = 1;
    TweenService:Create(Board.Dim, TweenInfo_new_ret, {
        BackgroundTransparency = 0.38
    }):Play();
    TweenService:Create(Board.Vignette, TweenInfo_new_ret, {
        ImageTransparency = 0.05
    }):Play();
    local v148 = Lighting:FindFirstChild("BountyBlur") or Instance.new("BlurEffect");
    v148.Name = "BountyBlur";
    v148.Size = 0;
    v148.Parent = Lighting;
    TweenService:Create(v148, TweenInfo_new_ret, {
        Size = 10
    }):Play();
    local Row = Board.Stage.Header.Row;
    Row.Position = UDim2.fromOffset(960, 20);
    TweenService:Create(Row, TweenInfo_new_ret2, {
        Position = UDim2.fromOffset(960, 36)
    }):Play();
    u146:WatchModel(u147);
    u146:RefreshBoard(true);
    u146.Fx:Play("PanelOpen");
    u146:SuppressPrompt(true);
    u146:SetCampHud(false);
    u146:RefreshTracker();
    local u149 = (u146.OpenToken or 0) + 1;
    u146.OpenToken = u149;
    task.spawn(function() -- Line: 602
        -- upvalues: u146 (copy), u149 (copy), Board (copy), LocalPlayer (ref), u147 (copy)
        while u146.OpenToken == u149 and Board.Visible do
            local v150 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
            local InteractionPart = u147:FindFirstChild("InteractionPart");

            if not (u147.Parent and (v150 and (InteractionPart and (v150.Position - InteractionPart.Position).Magnitude <= 24))) then
                u146:CloseBoard();

                return;
            end;

            task.wait(0.25);
        end;
    end);
end;

function u5.CloseBoard(p151) -- Line: 615
    -- upvalues: Lighting (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local Board = p151.Board;

    if not Board.Visible then
        return;
    end;

    p151.OpenToken = (p151.OpenToken or 0) + 1;

    for _, v in ipairs(p151.BoardConnections) do
        v:Disconnect();
    end;

    p151.BoardConnections = {};
    p151.Model = nil;
    p151.MomentLock = nil;
    local BountyBlur = Lighting:FindFirstChild("BountyBlur");

    if BountyBlur then
        TweenService:Create(BountyBlur, TweenInfo_new_ret, {
            Size = 0
        }):Play();
        task.delay(0.2, function() -- Line: 628
            -- upvalues: BountyBlur (copy), Board (copy)
            if BountyBlur.Parent and not Board.Visible then
                BountyBlur:Destroy();
            end;
        end);
    end;

    Board.Visible = false;
    p151:SetCampHud(true);
    p151.Fx:Play("PanelClose");
    p151:SuppressPrompt(false);
    p151:RefreshTracker();
end;

function u5.SetCampHud(u152, p153) -- Line: 641
    local Camp = u152.Root:FindFirstChild("Camp");

    if not Camp then
        return;
    end;

    for _, v in ipairs({ "Dock", "Header" }) do
        local v154 = Camp:FindFirstChild(v);

        if v154 then
            if p153 then
                if v154:GetAttribute("BountyHidden") then
                    v154.Visible = true;
                    v154:SetAttribute("BountyHidden", nil);
                end;
            elseif v154.Visible then
                v154.Visible = false;
                v154:SetAttribute("BountyHidden", true);
            end;
        end;
    end;

    if p153 and u152.Ui.Camp then
        task.defer(function() -- Line: 659
            -- upvalues: u152 (copy)
            u152.Ui.Camp:Refresh();
        end);
    end;
end;

function u5.WatchModel(u155, u156) -- Line: 665
    for _, v in ipairs(u155.BoardConnections) do
        v:Disconnect();
    end;

    u155.BoardConnections = {};

    local function queue() -- Line: 670
        -- upvalues: u155 (copy), u156 (copy)
        if u155.RefreshQueued then
            return;
        end;

        u155.RefreshQueued = true;
        task.defer(function() -- Line: 673
            -- upvalues: u155 (ref), u156 (ref)
            u155.RefreshQueued = false;

            if u155.Board.Visible and u155.Model == u156 then
                u155:RefreshBoard(false);
            end;
        end);
    end;

    local BoardConnections = u155.BoardConnections;
    local AttributeChangedSignal = u156:GetAttributeChangedSignal("BountyMode");
    table.insert(BoardConnections, AttributeChangedSignal:Connect(queue));

    for _, v in pairs(u155:GetCards(u156)) do
        table.insert(u155.BoardConnections, v.AttributeChanged:Connect(queue));
    end;

    local InteractionPart = u156:FindFirstChild("InteractionPart");

    if InteractionPart then
        table.insert(u155.BoardConnections, InteractionPart.AttributeChanged:Connect(queue));
    end;
end;

function u5.RefreshBoard(p157, p158) -- Line: 690
    -- upvalues: u2 (copy), UDim2_fromOffset_ret (copy), Color3_fromRGB_ret7 (copy), LocalPlayer (copy), InputMode (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    if p157.MomentLock and os.clock() < p157.MomentLock then
        return;
    end;

    local Model = p157.Model;

    if not (Model and Model.Parent) then
        p157:CloseBoard();

        return;
    end;

    local v159 = Model:GetAttribute("BountyMode") or "Empty";
    local Cards = p157:GetCards(Model);
    local Stage = p157.Board.Stage;
    local Header = Stage.Header;
    local v160 = v159 == "Active" and true or v159 == "Complete";
    Header.Row.Title.Text = v159 == "Complete" and "Bounty Done" or (v160 and "Your Bounty" or "The Bounty Board");
    Header.Eyebrow.Label.Text = v159 == "Complete" and "CLAIM YOUR REWARD" or (v160 and "RETURN HERE ONCE IT\'S DONE" or (v159 == "Empty" and "NOTHING POSTED" or "PICK ONE  ·  THE PARTY VOTES"));
    local PartySize = p157:GetPartySize();
    local v161 = 0;
    local v162 = nil;

    if v160 then
        for _, v in pairs(Cards) do
            if v:GetAttribute("BountyState") == "Active" or v:GetAttribute("BountyState") == "Complete" then
                v162 = v;
            end;
        end;
    end;

    for i = 1, 3 do
        local u163 = Stage.Slots["Slot" .. i];
        local v164;

        if v160 and (i == 2 and v162) then
            v164 = v162;
        elseif v160 then
            v164 = nil;
        else
            v164 = Cards[i] or nil;
        end;

        local v165;

        if v164 then
            v165 = p157:GetBounty(v164:GetAttribute("BountyZone"), v164:GetAttribute("BountyId"));
        else
            v165 = v164;
        end;

        u163.Visible = v165 ~= nil;
        u163.Position = UDim2.fromOffset((i - 2) * 450 + 960, 0);
        u163:SetAttribute("Tilt", v160 and 0 or u2[i]);
        local Holder = u163.Holder;
        Holder.Position = UDim2_fromOffset_ret;
        Holder.Rotation = u163:GetAttribute("Tilt");
        Holder.Notice.Pop.Scale = 1;

        if v165 then
            local Attribute = v164:GetAttribute("BountyState");
            local v166, v167 = p157:FillNotice(Holder.Notice, v165, {
                State = Attribute,
                Goal = v164:GetAttribute("BountyGoal"),
                Progress = v164:GetAttribute("BountyProgress"),
                Voters = v164:GetAttribute("BountyVoters")
            }, not p158);

            if v167 then
                p157.Board.Sounds.Tick:Play();
            end;

            local FoundAt = p157:GetFoundAt(v164:GetAttribute("BountyZone"), v165, 3);
            local Found = u163.Found;
            local v168;

            if Attribute == "Complete" or FoundAt == "" then
                v168 = "";
            else
                local v169 = Color3_fromRGB_ret7;
                v168 = string.format("<font color=\"%s\">FOUND AT</font>   %s", string.format("rgb(%d,%d,%d)", math.floor(v169.R * 255), math.floor(v169.G * 255), (math.floor(v169.B * 255))), FoundAt) or "";
            end;

            Found.Text = v168;
            local Take = u163.Take;
            local v170 = table.find(v166, LocalPlayer.UserId) ~= nil;
            Take.Visible = Attribute == "Offer" and true or Attribute == "Complete";
            Take.Label.Text = Attribute == "Complete" and "CLAIM REWARD" or (v170 and "YOUR PICK" or "TAKE BOUNTY");
            Take:SetAttribute("Disabled", v170 or nil);
            Take.Border.ImageColor3 = v170 and Color3.fromRGB(150, 196, 120) or Color3.fromRGB(232, 186, 105);
            u163.Votes.Text = Attribute == "Offer" and (InputMode.Get() == "KeyboardMouse" and string.format("%d OF %d AGREE  ·  PRESS %d", #v166, PartySize, i) or (string.format("%d OF %d AGREE", #v166, PartySize) or "")) or "";
            u163.Votes.Visible = Attribute == "Offer";
            local Abandon = u163:FindFirstChild("Abandon");
            local v171;

            if Attribute == "Active" then
                v171 = p157:AbandonState() or nil;
            else
                v171 = nil;
            end;

            if Abandon then
                Abandon.Visible = v171 ~= nil;
            end;

            if Abandon and v171 then
                local Label = Abandon.Label;
                local v172;

                if v171.Mine then
                    v172 = "KEEP IT";
                else
                    local v173 = Color3_fromRGB_ret7;
                    v172 = string.format("ABANDON  ·  <font color=\"%s\">%d GOLD</font>", string.format("rgb(%d,%d,%d)", math.floor(v173.R * 255), math.floor(v173.G * 255), (math.floor(v173.B * 255))), v171.Fee);
                end;

                Label.Text = v172;

                if PartySize > 1 and #v171.Voters > 0 then
                    u163.Votes.Text = string.format("%d OF %d TO ABANDON", #v171.Voters, PartySize);
                    u163.Votes.Visible = true;
                end;
            end;
        elseif u163:FindFirstChild("Abandon") then
            u163.Abandon.Visible = false;
        end;

        local v174;

        if p158 and u163.Visible then
            Holder.Position = UDim2_fromOffset_ret + UDim2.fromOffset(0, 80);
            Holder.Rotation = u163:GetAttribute("Tilt") + (i - 2) * 7;
            Holder.Notice.Pop.Scale = 0.9;
            v161 = v161 + 1;
            p157:PlaySound("NoticePin", (i - 1) * 0.07 + 0.2, 0.94 + math.random() * 0.12);
            task.delay((i - 1) * 0.07, function() -- Line: 767
                -- upvalues: TweenService (ref), Holder (copy), TweenInfo_new_ret2 (ref), UDim2_fromOffset_ret (ref), u163 (copy)
                TweenService:Create(Holder, TweenInfo_new_ret2, {
                    Position = UDim2_fromOffset_ret,
                    Rotation = u163:GetAttribute("Tilt")
                }):Play();
                TweenService:Create(Holder.Notice.Pop, TweenInfo_new_ret2, {
                    Scale = 1
                }):Play();
            end);
            v174 = i;
        else
            v174 = i;
        end;
    end;

    if v161 > 0 then
        p157:PlaySound("NoticeRustle");
    end;
end;

function u5.Moment(u175, p176, p177, p178) -- Line: 778
    -- upvalues: TweenService (copy), TweenInfo_new_ret4 (copy), UDim2_fromOffset_ret (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy)
    if p176 ~= "Taken" then
        if p176 == "AbandonBroke" then
            if u175.Board.Visible then
                local Slot2 = u175.Board.Stage.Slots.Slot2;
                u175.Fx:Play("Denied");
                local Votes = Slot2.Votes;
                local string_format = string.format;
                local Color3_fromRGB_ret8 = Color3.fromRGB(230, 110, 90);
                Votes.Text = string_format("<font color=\"%s\">NEED %d GOLD</font>", string.format("rgb(%d,%d,%d)", math.floor(Color3_fromRGB_ret8.R * 255), math.floor(Color3_fromRGB_ret8.G * 255), (math.floor(Color3_fromRGB_ret8.B * 255))), p178 or 0);
                Slot2.Votes.RichText = true;
                Slot2.Votes.Visible = true;
                task.delay(2, function() -- Line: 818
                    -- upvalues: u175 (copy)
                    if u175.Board.Visible then
                        u175:RefreshBoard(false);
                    end;
                end);

                return;
            end;
        elseif p176 == "Abandoned" then
            if u175.Board.Visible then
                u175.MomentLock = os.clock() + 1.1;
                local Slot2 = u175.Board.Stage.Slots.Slot2;
                Slot2.Take.Visible = false;
                Slot2.Votes.Visible = false;
                Slot2.Found.Text = "";

                if Slot2:FindFirstChild("Abandon") then
                    Slot2.Abandon.Visible = false;
                end;

                u175:PlaySound("NoticeTear");
                TweenService:Create(Slot2.Holder, TweenInfo_new_ret4, {
                    Rotation = 28,
                    Position = UDim2_fromOffset_ret + UDim2.fromOffset(40, 760)
                }):Play();
                task.delay(1.1, function() -- Line: 836
                    -- upvalues: u175 (copy)
                    u175.MomentLock = nil;

                    if u175.Board.Visible then
                        u175:RefreshBoard(true);
                    end;
                end);
            end;

            local Tracker = u175.Tracker;

            if Tracker.Visible then
                if not u175.Board.Visible then
                    u175:PlaySound("NoticeTear", 0, 1.1, 0.6);
                end;

                u175.ClaimHold = os.clock() + 0.6;
                u175:Impulse(70);
                TweenService:Create(Tracker.Swing, TweenInfo_new_ret4, {
                    Position = UDim2.new(0.5, 0, 0, 260)
                }):Play();
                task.delay(0.6, function() -- Line: 851
                    -- upvalues: u175 (copy), Tracker (copy)
                    u175.ClaimHold = nil;
                    Tracker.Swing.Position = UDim2.fromScale(0.5, 0);
                    u175:RefreshTracker();
                end);

                return;
            end;
        elseif p176 == "Claimed" then
            if u175.Board.Visible then
                u175.MomentLock = os.clock() + 1.7;
                local Slot2 = u175.Board.Stage.Slots.Slot2;
                Slot2.Take.Visible = false;
                u175:PlayStamp(Slot2.Holder.Notice.Stamp, "Paid", 1, u175.Board.Sounds.Stamp);
                task.delay(0.2, function() -- Line: 863
                    -- upvalues: u175 (copy)
                    u175.Board.Sounds.Reward:Play();
                end);
                task.delay(1.7, function() -- Line: 866
                    -- upvalues: u175 (copy)
                    u175.MomentLock = nil;

                    if u175.Board.Visible then
                        u175:RefreshBoard(true);
                    end;
                end);
            end;

            local Tracker = u175.Tracker;

            if Tracker.Visible then
                u175.ClaimHold = os.clock() + 1.6;
                u175:PlayStamp(Tracker.Swing.Tag.Stamp, "Paid", 0.5, Tracker.Sounds.Stamp);
                u175:Impulse(70);
                task.delay(1.1, function() -- Line: 879
                    -- upvalues: TweenService (ref), Tracker (copy), TweenInfo_new_ret4 (ref)
                    TweenService:Create(Tracker.Swing, TweenInfo_new_ret4, {
                        Position = UDim2.new(0.5, 0, 0, 260)
                    }):Play();
                end);
                task.delay(1.65, function() -- Line: 882
                    -- upvalues: u175 (copy), Tracker (copy)
                    u175.ClaimHold = nil;
                    Tracker.Swing.Position = UDim2.fromScale(0.5, 0);
                    u175:RefreshTracker();
                end);
            end;
        end;

        return;
    end;

    u175.TakenPop = true;

    if u175.Board.Visible then
        u175.MomentLock = os.clock() + 1.5;
        local Stage = u175.Board.Stage;
        local u179 = Stage.Slots["Slot" .. (p178 or 2)];

        for i = 1, 3 do
            local v180 = Stage.Slots["Slot" .. i];
            v180.Take.Visible = false;
            v180.Votes.Visible = false;
            v180.Found.Text = "";
            local v181;

            if v180 == u179 or not v180.Visible then
                v181 = i;
            else
                TweenService:Create(v180.Holder, TweenInfo_new_ret4, {
                    Position = UDim2_fromOffset_ret + UDim2.fromOffset((i - 2) * 60, 760),
                    Rotation = (i - 2) * 24
                }):Play();
                v181 = i;
            end;
        end;

        u175:PlaySound("NoticeRustle", 0.05, 1.08);
        TweenService:Create(u179.Holder, TweenInfo_new_ret, {
            Rotation = 0,
            Position = UDim2_fromOffset_ret
        }):Play();
        u175:PlayStamp(u179.Holder.Notice.Stamp, "Taken", 1, u175.Board.Sounds.Stamp);
        task.delay(0.55, function() -- Line: 800
            -- upvalues: TweenService (ref), u179 (copy), TweenInfo_new_ret2 (ref)
            TweenService:Create(u179, TweenInfo_new_ret2, {
                Position = UDim2.fromOffset(960, 0)
            }):Play();
        end);
        task.delay(1.5, function() -- Line: 803
            -- upvalues: u175 (copy)
            u175.MomentLock = nil;

            if u175.Board.Visible then
                u175:RefreshBoard(false);
            end;
        end);
    end;

    u175:RefreshTracker();
end;

function u5.BindTracker(u182) -- Line: 891
    -- upvalues: RunService (copy)
    local Tracker = u182.Tracker;
    local Tag = Tracker.Swing.Tag;
    Tag.MouseEnter:Connect(function() -- Line: 894
        -- upvalues: u182 (copy)
        u182:ShowDetail(true);
    end);
    Tag.MouseLeave:Connect(function() -- Line: 897
        -- upvalues: u182 (copy)
        u182:ShowDetail(false);
    end);
    Tag.Activated:Connect(function(p183) -- Line: 900
        -- upvalues: u182 (copy), Tracker (copy)
        if p183 and p183.UserInputType == Enum.UserInputType.Touch then
            u182:ShowDetail(not Tracker.Swing.Detail.Visible);
        end;
    end);
    Tag.MouseButton2Click:Connect(function() -- Line: 905
        -- upvalues: u182 (copy)
        u182:ClaimFromTracker();
    end);

    for _, v in ipairs({ "BountyId", "BountyZone", "BountyProgress", "BountyGoal", "BountyComplete", "ZoneProgress" }) do
        u182.GameFolder:GetAttributeChangedSignal(v):Connect(function() -- Line: 909
            -- upvalues: u182 (copy)
            u182:RefreshTracker();
        end);
    end;

    u182.Root.InventoryUI:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 913
        -- upvalues: u182 (copy)
        u182:RefreshTracker();
    end);
    local Paths = u182.Root.Voting.Stage.Paths;
    Paths:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 917
        -- upvalues: u182 (copy)
        u182:RefreshTracker();
    end);

    for _, v in { "AbsoluteSize", "AbsolutePosition" } do
        Paths.Party:GetPropertyChangedSignal(v):Connect(function() -- Line: 921
            -- upvalues: Tracker (copy), u182 (copy)
            if Tracker.Visible then
                u182:PlaceTracker();
            end;
        end);
    end;

    RunService.RenderStepped:Connect(function(p184) -- Line: 927
        -- upvalues: Tracker (copy), u182 (copy)
        if Tracker.Visible then
            u182:StepTracker((math.min(p184, 0.03333333333333333)));
        end;
    end);
    u182:RefreshTracker();
end;

function u5.CanClaimFromTracker(p185) -- Line: 935
    local v186;

    if p185.State == "Camp" then
        v186 = p185.GameFolder:GetAttribute("BountyComplete") == true;
    else
        v186 = false;
    end;

    return v186;
end;

function u5.ClaimFromTracker(p187) -- Line: 939
    -- upvalues: ReplicatedStorage (copy)
    if not p187:CanClaimFromTracker() then
        return;
    end;

    if p187.MomentLock and os.clock() < p187.MomentLock then
        return;
    end;

    if p187.TrackerClaimAt and os.clock() - p187.TrackerClaimAt < 1 then
        return;
    end;

    p187.TrackerClaimAt = os.clock();
    ReplicatedStorage.Remotes.PlayerRequest:FireServer("ClaimBounty");
end;

function u5.TrackerAllowed(p188) -- Line: 947
    local State = p188.State;

    if p188.Board.Visible or p188.Root.InventoryUI.Visible then
        return false;
    end;

    if State == "Voting" then
        return p188.Root.Voting.Stage.Paths.Visible;
    end;

    return State == "Game" and true or State == "Camp";
end;

function u5.PlaceTracker(p189) -- Line: 956
    local Tracker = p189.Tracker;
    local Scale = p189:GetScale();
    local Hook = Tracker.Swing:FindFirstChild("Hook");

    if p189.State == "Voting" then
        local Party = p189.Root.Voting.Stage.Paths.Party;
        local AbsolutePosition = Tracker.Parent.AbsolutePosition;
        local AbsolutePosition2 = Party.AbsolutePosition;
        local AbsoluteSize = Party.AbsoluteSize;
        local v190 = AbsoluteSize.X / 308;
        Tracker.AnchorPoint = Vector2.new(0.5, 0);
        Tracker.Position = UDim2.fromOffset(math.floor(AbsolutePosition2.X - AbsolutePosition.X + AbsoluteSize.X / 2 + 0.5), (math.floor(AbsolutePosition2.Y - AbsolutePosition.Y + AbsoluteSize.Y - 7 * v190 + 0.5)));
        Tracker.HudScale.Scale = v190;

        if Hook then
            Hook.Visible = true;
        end;
    else
        local v191 = Scale * (p189.State == "Game" and 0.86 or 1);
        Tracker.AnchorPoint = Vector2.new(1, 0);
        Tracker.Position = UDim2.new(1, -math.floor(88 * Scale), 0, -math.floor(33 * v191 + 0.5));
        Tracker.HudScale.Scale = v191;

        if Hook then
            Hook.Visible = false;
        end;
    end;
end;

function u5.RefreshTracker(u192) -- Line: 982
    -- upvalues: BountyData (copy), InputMode (copy), Color3_fromRGB_ret7 (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local Tracker = u192.Tracker;

    if u192.ClaimHold and os.clock() < u192.ClaimHold then
        return;
    end;

    local GameFolder = u192.GameFolder;
    local Attribute = GameFolder:GetAttribute("BountyId");
    local Bounty = u192:GetBounty(GameFolder:GetAttribute("BountyZone"), Attribute);

    if not Bounty then
        Tracker.Visible = false;
        u192.TrackerId = nil;
        u192.TrackerProgress = nil;
        u192.TrackerComplete = nil;

        return;
    end;

    local v193 = GameFolder:GetAttribute("BountyGoal") or 1;
    local v194 = GameFolder:GetAttribute("BountyProgress") or 0;
    local math_min_ret = math.min(v194, v193);
    local v195 = GameFolder:GetAttribute("BountyComplete") == true;
    local Swing = Tracker.Swing;
    local Tag = Swing.Tag;
    Tag.Kind.Text = "BOUNTY  ·  " .. (BountyData.Kinds[Bounty.Type] or "HUNT");
    Tag.Title.Text = Bounty.Title;
    u192:SetPortrait(Tag.Portrait, Bounty.Portrait);
    local v196 = u192:RenderTally(Tag.Tally.Strokes, math_min_ret, v193, 11, 44);
    Tag.Tally.Count.Position = UDim2.fromOffset(v196 + 6, 0);
    Tag.Tally.Count.Text = string.format("%d / %d", math_min_ret, v193);
    Tag.Tally.Visible = not v195;

    if u192.TrackerComplete ~= false or not v195 then
        u192:SetStamp(Tag.Stamp, v195 and "Done" or nil, 0.5);
    end;

    local Detail = Swing.Detail;
    local v197;

    if v195 then
        v197 = u192.State == "Camp";
    else
        v197 = v195;
    end;

    local Objective = Detail.Body.Objective;
    local v198;

    if v195 then
        local string_format = string.format;
        local Color3_fromRGB_ret8 = Color3.fromRGB(159, 224, 138);
        v198 = string_format("<font color=\"%s\">Done.</font> %s", string.format("rgb(%d,%d,%d)", math.floor(Color3_fromRGB_ret8.R * 255), math.floor(Color3_fromRGB_ret8.G * 255), (math.floor(Color3_fromRGB_ret8.B * 255))), v197 and (InputMode.IsGamepad() and "Claim it at the board" or "Right-click to claim") or "Claim it at camp") or string.format("%s  ·  %d / %d", BountyData.FormatObjective(Bounty, v193, Color3_fromRGB_ret7), math_min_ret, v193);
    else
        v198 = string.format("%s  ·  %d / %d", BountyData.FormatObjective(Bounty, v193, Color3_fromRGB_ret7), math_min_ret, v193);
    end;

    Objective.Text = v198;
    local v199 = {};

    for _, v in ipairs(BountyData.FormatRewards(Bounty)) do
        if v.Kind == "Gold" then
            local string_format = string.format;
            local v200 = Color3_fromRGB_ret7;
            local string_format_ret = string.format("rgb(%d,%d,%d)", math.floor(v200.R * 255), math.floor(v200.G * 255), (math.floor(v200.B * 255)));
            table.insert(v199, string_format("<font color=\"%s\">%d Gold</font>", string_format_ret, u192:SharedGold(v.Amount)));
        elseif v.Kind == "XP" then
            table.insert(v199, string.format("<font color=\"rgb(150,190,250)\">%d XP</font>", v.Amount));
        else
            table.insert(v199, string.format("%d %s", v.Amount, v.Label));
        end;
    end;

    Detail.Body.Rewards.Text = "Each hero gets " .. table.concat(v199, "  ·  ");
    local v201 = v195 and "" or (u192:GetFoundAt(GameFolder:GetAttribute("BountyZone"), Bounty, 3) or "");
    local v202;

    if v195 then
        v202 = v197 and "Or claim at the board" or "Claim at the board";
    else
        v202 = v201 == "" and "" or ("Found at " .. v201 or "");
    end;

    Detail.Body.Found.Text = v202;

    if not u192:TrackerAllowed() then
        Tracker.Visible = false;
        u192.TrackerId = Attribute;
        u192.TrackerProgress = math_min_ret;
        u192.TrackerComplete = v195;

        return;
    end;

    u192:PlaceTracker();
    local v203 = not Tracker.Visible;
    Tracker.Visible = true;

    if v203 then
        Swing.Position = UDim2.new(0.5, 0, 0, -140);
        TweenService:Create(Swing, TweenInfo_new_ret2, {
            Position = UDim2.fromScale(0.5, 0)
        }):Play();
        u192:Impulse(u192.TakenPop and 90 or 40);

        if u192.TakenPop then
            u192.TakenPop = false;
            Tracker.Sounds.Tick:Play();
        end;
    elseif u192.TrackerId == Attribute and (u192.TrackerProgress and u192.TrackerProgress < math_min_ret) then
        u192:PlayTally(Tag, math_min_ret, v193);
    end;

    if u192.TrackerId == Attribute and (u192.TrackerComplete == false and v195) then
        task.delay(0.35, function() -- Line: 1047
            -- upvalues: u192 (copy), Tag (copy), Tracker (copy)
            u192:PlayStamp(Tag.Stamp, "Done", 0.5, Tracker.Sounds.Stamp);
            u192:Impulse(80);
        end);
    end;

    u192.TrackerId = Attribute;
    u192.TrackerProgress = math_min_ret;
    u192.TrackerComplete = v195;
end;

function u5.PlayTally(p204, p205, p206, p207) -- Line: 1055
    -- upvalues: Color3_fromRGB_ret3 (copy), TweenService (copy), TweenInfo_new_ret2 (copy), Color3_fromRGB_ret (copy)
    local Tracker = p204.Tracker;
    local Strokes = p205.Tally.Strokes;
    local v208 = p206 >= 5 and Strokes.Slash or Strokes:FindFirstChild("Stroke" .. p206);

    if v208 then
        v208.ImageColor3 = Color3_fromRGB_ret3;
        local Pop = v208:FindFirstChild("Pop");

        if Pop then
            Pop.Scale = 2.2;
            TweenService:Create(Pop, TweenInfo_new_ret2, {
                Scale = 1
            }):Play();
        end;

        TweenService:Create(v208, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageColor3 = Color3_fromRGB_ret
        }):Play();
    end;

    p205.Flash.ImageTransparency = 0.35;
    TweenService:Create(p205.Flash, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ImageTransparency = 1
    }):Play();
    Tracker.Sounds.Tick:Play();
    p204:Impulse(55);
end;

function u5.Impulse(p209, p210) -- Line: 1074
    local Swing = p209.Swing;
    Swing.Velocity = Swing.Velocity + (math.random() < 0.5 and -1 or 1) * p210;
end;

function u5.StepTracker(p211, p212) -- Line: 1079
    local Swing = p211.Swing;
    Swing.Velocity = Swing.Velocity + (-58 * Swing.Angle - 3.6 * Swing.Velocity) * p212;
    Swing.Angle = Swing.Angle + Swing.Velocity * p212;
    Swing.Angle = math.clamp(Swing.Angle, -16, 16);
    local Swing2 = p211.Tracker.Swing;
    local Angle = Swing.Angle;
    local v213 = os.clock() * 1.25;
    Swing2.Rotation = Angle + math.sin(v213) * 0.9;
end;

function u5.ShowDetail(u214, p215) -- Line: 1087
    -- upvalues: TweenService (copy), TweenInfo_new_ret2 (copy)
    local Detail = u214.Tracker.Swing.Detail;

    if p215 == Detail.Visible then
        return;
    end;

    if not p215 then
        Detail.Visible = false;

        return;
    end;

    Detail.Visible = true;
    local u216 = Detail.Body:FindFirstChildOfClass("UIListLayout");

    local function fit() -- Line: 1093
        -- upvalues: u214 (copy), u216 (copy), Detail (copy)
        local math_max_ret = math.max(u214.Tracker.HudScale.Scale, 0.1);
        local UDim2_fromOffset = UDim2.fromOffset;
        local v217 = math.ceil(u216 and u216.AbsoluteContentSize.Y / math_max_ret or 60) + 40;
        Detail.Size = UDim2_fromOffset(264, (math.max(84, v217)));
    end;

    local math_max_ret = math.max(u214.Tracker.HudScale.Scale, 0.1);
    local UDim2_fromOffset = UDim2.fromOffset;
    local v218 = math.ceil(u216 and u216.AbsoluteContentSize.Y / math_max_ret or 60) + 40;
    Detail.Size = UDim2_fromOffset(264, (math.max(84, v218)));
    task.defer(fit);
    task.delay(0.05, fit);
    Detail.Pop.Scale = 0.9;
    TweenService:Create(Detail.Pop, TweenInfo_new_ret2, {
        Scale = 1
    }):Play();
end;

function u5.SetPromptShown(p219, p220) -- Line: 1108
    p219.PromptShown = p220;
end;

function u5.SuppressPrompt(p221, p222) -- Line: 1112
    local Prompt = p221.Ui.Prompt;

    if Prompt then
        Prompt:Suppress("BountyBoard", p222);
    end;
end;

function u5.OnState(p223, p224) -- Line: 1119
    p223.State = p224;

    if p224 ~= "Camp" then
        p223:CloseBoard();
    end;

    p223:RefreshTracker();
end;

return u5;
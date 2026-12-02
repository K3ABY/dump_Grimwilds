-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local HttpService = game:GetService("HttpService");
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local InputMode = require(ReplicatedStorage:WaitForChild("InputMode"));
local ClassData = require(ReplicatedStorage.Data.ClassData);
local LocalPlayer = Players.LocalPlayer;
local InventoryHandler = require(LocalPlayer.PlayerScripts.Handlers.InventoryHandler);
local ButtonFX = require(script.Parent.ButtonFX);
local u1 = {
    Bone = Color3.fromRGB(201, 192, 168),
    Here = Color3.fromRGB(159, 224, 138),
    HereStroke = Color3.fromRGB(126, 217, 87),
    Away = Color3.fromRGB(240, 178, 122),
    Dim = Color3.fromRGB(111, 104, 92),
    SubGold = Color3.fromRGB(222, 190, 128),
    Release = Color3.fromRGB(217, 160, 138)
};
local u2 = { 650, 1150, 490, 1310 };
local u3 = {};
u3.__index = u3;

function u3.new(p4) -- Line: 27
    -- upvalues: u3 (copy), ButtonFX (copy)
    local v5 = setmetatable({}, u3);
    v5.Ui = p4;
    v5.Root = p4.MainUI.UI.Regroup;
    v5.Fx = ButtonFX.new(v5.Root.Sounds);
    v5.Header = v5.Root.Header;
    v5.Dock = v5.Root.Dock;
    v5.Vote = v5.Root.Vote;
    v5.Members = v5.Dock.Members;
    v5.Template = v5.Members.MemberTemplate;
    v5:Bind();

    return v5;
end;

function u3.Bind(u6) -- Line: 41
    -- upvalues: UserInputService (copy), InventoryHandler (copy), ReplicatedStorage (copy), u1 (copy)
    local Ready = u6.Dock.Ready;
    u6.Fx:Attach(Ready, {
        Scale = 1.03,
        Press = 0.97,
        HoverSound = "EmberHover",
        PressSound = "EmberPress",
        Frames = { Ready.Border }
    });
    Ready.Activated:Connect(function() -- Line: 44
        -- upvalues: Ready (copy), u6 (copy)
        if Ready:GetAttribute("Disabled") then
            u6.Fx:Play("Denied");

            return;
        end;

        u6:Answer("Go");
    end);
    local Without = u6.Dock.Without;
    u6.Fx:Attach(Without, {
        Scale = 1.04,
        Press = 0.96,
        Frames = { Without.Border }
    });
    Without.Activated:Connect(function() -- Line: 53
        -- upvalues: u6 (copy)
        u6:Answer("Go");
    end);
    local Buttons = u6.Vote.Plate.Buttons;

    for _, v in { "Stay", "Leave" } do
        local v7 = Buttons[v];
        u6.Fx:Attach(v7, {
            Scale = 1.04,
            Frames = { v7.Border }
        });
        v7.Activated:Connect(function() -- Line: 60
            -- upvalues: v (copy), u6 (copy)
            if v == "Stay" then
                u6:Fire("Regroup", "No");

                return;
            end;

            local v8 = u6.State and u6.State.Vote;

            if v8 then
                u6:Answer(v8.Kind, v8.Target);
            end;
        end);
    end;

    UserInputService.InputBegan:Connect(function(p9, p10) -- Line: 71
        -- upvalues: UserInputService (ref), u6 (copy), InventoryHandler (ref), Ready (copy)
        if p10 or UserInputService:GetFocusedTextBox() then
            return;
        end;

        if p9.KeyCode == Enum.KeyCode.R and (u6.Root.Visible and not (InventoryHandler.InventoryUI.Visible or Ready:GetAttribute("Disabled"))) then
            u6:Answer("Go");
        end;
    end);
    u6.Root:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 77
        -- upvalues: u6 (copy)
        u6:Scale();
    end);
    task.spawn(function() -- Line: 80
        -- upvalues: ReplicatedStorage (ref), u6 (copy), InventoryHandler (ref), u1 (ref)
        local GameFolder = ReplicatedStorage:WaitForChild("GameFolder", 30);

        if not GameFolder then
            return;
        end;

        GameFolder:GetAttributeChangedSignal("Regroup"):Connect(function() -- Line: 83
            -- upvalues: u6 (ref)
            u6:Refresh();
        end);
        GameFolder:GetAttributeChangedSignal("RegroupNote"):Connect(function() -- Line: 86
            -- upvalues: GameFolder (copy), u6 (ref), InventoryHandler (ref), u1 (ref)
            local v11 = GameFolder:GetAttribute("RegroupNote") or "";
            local v12 = tostring(v11):match("|(.+)$");

            if v12 and u6.Root.Visible then
                InventoryHandler:ShowFloatingText(v12, u1.SubGold);
            end;
        end);
        u6:Refresh();
    end);
end;

function u3.Scale(p13) -- Line: 96
    -- upvalues: ScreenScale (copy)
    local AbsoluteSize = p13.Root.AbsoluteSize;

    if AbsoluteSize.X <= 0 then
        return;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    local math_clamp_ret = math.clamp(math_min_ret, 0.5, 1.25);

    for _, v in { p13.Header, p13.Dock, p13.Vote } do
        local HudScale = v:FindFirstChild("HudScale");

        if HudScale then
            HudScale.Scale = ScreenScale.Fit(v, math_clamp_ret);
        end;
    end;
end;

function u3.OnState(p14, p15) -- Line: 108
    if p15 ~= "Regroup" then
        p14.Vote.Visible = false;

        return;
    end;

    p14:Scale();
    p14:Refresh();
end;

function u3.Fire(p16, p17, ...) -- Line: 117
    local PlayerClient = p16.Ui.PlayerClient;

    if PlayerClient then
        PlayerClient.PlayerRequest:FireServer(p17, ...);
    end;
end;

function u3.Answer(p18, p19, p20) -- Line: 124
    -- upvalues: LocalPlayer (copy), InventoryHandler (copy), u1 (copy)
    if p18.Cooldown and os.clock() - p18.Cooldown < 0.4 then
        return;
    end;

    p18.Cooldown = os.clock();
    local State = p18.State;

    if not State then
        return;
    end;

    local v21 = tostring(LocalPlayer.UserId);
    local Vote = State.Vote;

    if Vote and (Vote.Kind == p19 and Vote.Target == p20) and table.find(Vote.Yes or {}, v21) then
        return;
    end;

    if not (Vote and (Vote.Kind ~= p19 or Vote.Target ~= p20)) then
        p18:Fire("Regroup", p19, p20);

        return;
    end;

    p18.Fx:Play("Denied");
    InventoryHandler:ShowFloatingText("Settle the open vote first", u1.Release);
end;

function u3.Decode(p22) -- Line: 142
    -- upvalues: ReplicatedStorage (copy), HttpService (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("Regroup");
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

function u3.NameOf(p23, p24) -- Line: 150
    for _, v in p23.State and p23.State.Members or {} do
        if v.Id == p24 then
            return v.Name;
        end;
    end;

    return "Someone";
end;

function u3.PaintButton(p25, p26, p27) -- Line: 159
    p26:SetAttribute("Disabled", not p27);
    p26.AutoButtonColor = false;

    for _, descendant in p26:GetDescendants() do
        if descendant:IsA("TextLabel") then
            descendant.TextTransparency = p27 and 0 or 0.45;
        elseif descendant:IsA("ImageLabel") and descendant.Name ~= "Heat" then
            descendant.ImageTransparency = p27 and 0 or 0.4;
        end;
    end;

    local Heat = p26:FindFirstChild("Heat");

    if Heat then
        Heat.Visible = p27;
    end;
end;

function u3.Refresh(p28) -- Line: 175
    local v29 = p28:Decode();
    p28.State = v29;

    if not v29 then
        p28.Vote.Visible = false;

        return;
    end;

    local v30 = v29.Members or {};
    local v31 = 0;
    local v32 = {};

    for _, v in v30 do
        if v.Here then
            v31 = v31 + 1;
        else
            table.insert(v32, v.Name);
        end;
    end;

    local v33 = #v30;
    local v34 = (v29.Night and "NIGHT " or "DAY ") .. tostring(v29.Day or 1);
    p28.Header.Row.Title.Text = "The party gathers";
    p28.Header.Eyebrow.Label.Text = `{v31} OF {v33} AT THE FIRE  ·  {v34}  ·  {string.upper(v29.Zone or "The Grimwood")}`;
    p28:RenderMembers(v30);
    local Vote = v29.Vote;
    local v35 = #v32 == 0;
    local Ready = p28.Dock.Ready;
    local v36;

    if Vote then
        v36 = Vote.Kind == "Go";
    else
        v36 = Vote;
    end;

    local v37 = v36 and (#(Vote.Yes or {}) or 0) or 0;

    if v35 then
        Ready.Sub.Text = v36 and (`{v37} OF {#(Vote.All or {})} READY  ·  R` or "EVERYONE IS BACK  ·  R") or "EVERYONE IS BACK  ·  R";
    else
        Ready.Sub.Text = `WHEN ALL {v33} ARE BACK`;
    end;

    p28:PaintButton(Ready, v35);
    local Without = p28.Dock.Without;
    Without.Visible = not v35;
    Without.Label.Text = v36 and not v35 and (`WAITING ON THE VOTE  ·  {v37}/{#(Vote.All or {})}` or "SET OUT WITHOUT THEM") or "SET OUT WITHOUT THEM";
    p28:RenderVote(Vote, v32);
end;

function u3.RenderMembers(u38, p39) -- Line: 213
    -- upvalues: LocalPlayer (copy), u2 (copy), ClassData (copy), u1 (copy), InventoryHandler (copy), InputMode (copy), ScreenScale (copy)
    for _, child in u38.Members:GetChildren() do
        if child ~= u38.Template then
            child:Destroy();
        end;
    end;

    local v40 = tostring(LocalPlayer.UserId);
    local v41 = u38.State and u38.State.Vote;

    for i, v in p39 do
        local v42 = u2[i];

        if not v42 then
            break;
        end;

        local v43 = u38.Template:Clone();
        v43.Name = "Member" .. i;
        v43.Position = UDim2.fromOffset(v42, u38.Template.Position.Y.Offset);
        v43.Visible = true;
        local v44 = ClassData[v.Class];
        local v45 = v44 and v44.Colour or u1.Bone;
        local Ring = v43.Ring;
        Ring.Glyph.Image = v44 and v44.Icon or "";
        Ring.Glyph.ImageTransparency = v.Here and 0 or 0.55;
        Ring.Frame.ImageColor3 = v.Here and v45 and v45 or u1.Dim;
        Ring.Disc.BackgroundColor3 = v.Here and v45:Lerp(Color3.new(0, 0, 0), 0.72) or Color3.fromRGB(26, 23, 22);
        Ring.Aura.ImageColor3 = v45;
        Ring.Aura.ImageTransparency = v.Here and 0.55 or 1;
        v43.Label.Text = string.upper(v.Name or "?") .. (v.Id == v40 and "  (YOU)" or "");
        v43.Label.TextColor3 = v.Here and u1.Bone or u1.Dim;
        v43.Key.Letter.Text = v.Here and (`HERE  ·  LV {v.Level or 1}` or "NOT BACK YET") or "NOT BACK YET";
        v43.Key.Letter.TextColor3 = v.Here and u1.Here or u1.Away;
        local Release = v43.Release;
        Release.Visible = not v.Here;

        if not v.Here then
            local u46;

            if v41 then
                if v41.Kind == "Release" then
                    u46 = v41.Target == v.Id;
                else
                    u46 = false;
                end;
            else
                u46 = v41;
            end;

            local v47 = u38.ReleaseArmed and u38.ReleaseArmed.Id == v.Id;
            Release.Label.Text = u46 and "VOTING…" or (v47 and "SURE?" or "RELEASE");
            Release.Label.TextColor3 = v47 and Color3.fromRGB(255, 150, 120) or u1.Release;
            u38.Fx:Attach(Release, {
                Scale = 1.05,
                Press = 0.95,
                Frames = { Release.Border }
            });
            Release.Activated:Connect(function() -- Line: 249
                -- upvalues: u46 (copy), u38 (copy), v (copy), InventoryHandler (ref), InputMode (ref), ScreenScale (ref), u1 (ref)
                if u46 then
                    u38:Answer("Release", v.Id);

                    return;
                end;

                if u38.ReleaseArmed and u38.ReleaseArmed.Id == v.Id then
                    u38.ReleaseArmed = nil;
                    u38:Answer("Release", v.Id);

                    return;
                end;

                local u48 = {
                    Id = v.Id
                };
                u38.ReleaseArmed = u48;
                InventoryHandler:ShowFloatingText(`{InputMode.IsGamepad() and "Press" or (ScreenScale.IsTouch() and "Tap" or "Click")} again to release {v.Name}`, u1.Release);
                u38:Refresh();
                task.delay(4, function() -- Line: 259
                    -- upvalues: u38 (ref), u48 (copy)
                    if u38.ReleaseArmed == u48 then
                        u38.ReleaseArmed = nil;
                        u38:Refresh();
                    end;
                end);
            end);
        end;

        v43.Parent = u38.Members;
    end;
end;

function u3.RenderVote(p49, p50, p51) -- Line: 275
    -- upvalues: LocalPlayer (copy), u1 (copy)
    local Plate = p49.Vote.Plate;
    local Names = Plate.Names;

    for _, child in Names:GetChildren() do
        if child:IsA("Frame") and child.Name ~= "ChipTemplate" then
            child:Destroy();
        end;
    end;

    if not (p50 and p49.Root.Visible) then
        p49.Vote.Visible = false;
        p49.VoteEnds = nil;

        return;
    end;

    local v52 = tostring(LocalPlayer.UserId);
    local v53 = {};

    for _, v in p50.Yes or {} do
        v53[v] = true;
    end;

    if p50.Kind == "Release" then
        local v54 = p50.TargetName or p49:NameOf(p50.Target);
        Plate.Eyebrow.Label.Text = "RELEASE";
        Plate.Title.Text = `Release {v54} from the run?`;
        Plate.Body.Text = `{v54} loses their hero on this road and gets their run slot back. Everyone at the fire has to agree.`;
        Plate.Buttons.Stay.Label.Text = "KEEP";
    elseif #p51 > 0 then
        Plate.Eyebrow.Label.Text = "SET OUT";
        Plate.Title.Text = "Set out without them?";
        Plate.Body.Text = `{p50.By or "Someone"} wants to go on. {table.concat(p51, ", ")} can still rejoin later from Grimwilds.`;
        Plate.Buttons.Stay.Label.Text = "WAIT";
    else
        Plate.Eyebrow.Label.Text = "SET OUT";
        Plate.Title.Text = "Set out?";
        Plate.Body.Text = "Everyone is back at the fire. The road resumes once you all agree.";
        Plate.Buttons.Stay.Label.Text = "WAIT";
    end;

    for i, v in p50.All or {} do
        local v55 = Names.ChipTemplate:Clone();
        v55.Name = v;
        v55.LayoutOrder = i;
        v55.Visible = true;
        local v56 = v53[v] == true;
        v55.Label.Text = string.upper(p49:NameOf(v)) .. (v56 and "  ✓" or "  …");
        v55.Label.TextColor3 = v56 and u1.Here or u1.Bone;
        v55.UIStroke.Color = v56 and u1.HereStroke or u1.Dim;
        v55.Parent = Names;
    end;

    local v57 = v53[v52] == true;
    Plate.Buttons.Leave.Label.Text = v57 and "AGREED" or "AGREE";
    Plate.Buttons.Leave:SetAttribute("Disabled", v57);
    Plate.Timer.Visible = true;
    p49.VoteEnds = tonumber(p50.Ends);
    p49.Vote.Visible = true;
    p49:Tick();
end;

function u3.Tick(u58) -- Line: 330
    if u58.Ticking then
        return;
    end;

    u58.Ticking = true;
    task.spawn(function() -- Line: 333
        -- upvalues: u58 (copy)
        while u58.Vote.Visible and u58.VoteEnds do
            local v59 = u58.VoteEnds - workspace:GetServerTimeNow();
            local math_ceil_ret = math.ceil(v59);
            local math_max_ret = math.max(0, math_ceil_ret);
            u58.Vote.Plate.Timer.Text = string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
            task.wait(0.25);
        end;

        u58.Ticking = false;
    end);
end;

return u3;
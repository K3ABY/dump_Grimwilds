-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ContextActionService = game:GetService("ContextActionService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ButtonFX = require(script.Parent.ButtonFX);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local LocalPlayer = Players.LocalPlayer;
local u1 = { { "Game", "Deck" }, { "Game", "TargetPreview" }, { "Camp", "Dock" }, { "Camp", "Coach" }, { "Camp", "CoachDim" } };
local u2 = { "BoonBadge", "Boons", "BountyTracker", "PickupFeed", "InventoryUI", "ItemActions" };
local u3 = {
    Camp = true,
    Gather = true,
    Loading = true,
    Voting = true
};
local u4 = {};
u4.__index = u4;

function u4.new(p5) -- Line: 22
    -- upvalues: u4 (copy), LocalPlayer (copy)
    local u6 = setmetatable({}, u4);
    u6.Handler = p5;
    u6.Root = p5.MainUI.UI:WaitForChild("Spectate");
    u6.Started = false;

    if LocalPlayer:GetAttribute("Spectator") == true then
        task.spawn(u6.Start, u6);

        return u6;
    end;

    local u7 = nil;
    u7 = LocalPlayer:GetAttributeChangedSignal("Spectator"):Connect(function() -- Line: 31
        -- upvalues: LocalPlayer (ref), u7 (ref), u6 (copy)
        if LocalPlayer:GetAttribute("Spectator") == true then
            u7:Disconnect();
            task.spawn(u6.Start, u6);
        end;
    end);

    return u6;
end;

function u4.Start(u8) -- Line: 41
    -- upvalues: ButtonFX (copy), Players (copy)
    if u8.Started then
        return;
    end;

    u8.Started = true;
    u8.Fx = ButtonFX.new(u8.Handler.MainUI.UI:WaitForChild("Voting"):WaitForChild("ButtonSounds"));
    u8.Band = u8.Root.Stage.Band;
    u8.FollowIndex = 1;
    u8:SetupScale();
    u8:HideOwnUI();
    u8:SetupButtons();
    u8.Root.Visible = true;
    Players.PlayerAdded:Connect(function() -- Line: 52
        -- upvalues: u8 (copy)
        u8:Render();
    end);
    Players.PlayerRemoving:Connect(function() -- Line: 55
        -- upvalues: u8 (copy)
        task.defer(function() -- Line: 56
            -- upvalues: u8 (ref)
            u8:Render();
            u8:ApplyCamera();
        end);
    end);
    task.spawn(function() -- Line: 61
        -- upvalues: u8 (copy)
        while u8.Root.Parent do
            local success, result = pcall(function() -- Line: 63
                -- upvalues: u8 (ref)
                u8:Resync();
                u8:Render();
                u8:ApplyCamera();
            end);

            if not success then
                warn("[Spectate] " .. tostring(result));
            end;

            task.wait(0.5);
        end;
    end);
end;

function u4.SetupScale(u9) -- Line: 76
    -- upvalues: ScreenScale (copy)
    local Stage = u9.Root.Stage;

    local function apply() -- Line: 78
        -- upvalues: u9 (copy), Stage (copy), ScreenScale (ref)
        local AbsoluteSize = u9.Handler.MainUI.AbsoluteSize;

        if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
            return;
        end;

        local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
        local math_clamp_ret = math.clamp(math_min_ret, 0.6, 1.25);
        Stage.HudScale.Scale = ScreenScale.Fit(Stage, math_clamp_ret);
    end;

    local AbsoluteSize = u9.Handler.MainUI.AbsoluteSize;

    if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then
        local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
        local math_clamp_ret = math.clamp(math_min_ret, 0.6, 1.25);
        Stage.HudScale.Scale = ScreenScale.Fit(Stage, math_clamp_ret);
    end;

    u9.Handler.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(apply);
end;

function u4.HideOwnUI(p10) -- Line: 88
    -- upvalues: u1 (copy), u2 (copy)
    local UI = p10.Handler.MainUI.UI;

    local function pin(u11) -- Line: 90
        if not (u11 and u11:IsA("GuiObject")) then
            return;
        end;

        u11.Visible = false;
        u11:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 93
            -- upvalues: u11 (copy)
            if u11.Visible then
                u11.Visible = false;
            end;
        end);
    end;

    for _, v in u1 do
        local v12 = UI:FindFirstChild(v[1]);

        if v12 then
            v12 = v12:FindFirstChild(v[2]);
        end;

        pin(v12);
    end;

    for _, v in u2 do
        pin(UI:FindFirstChild(v));
    end;
end;

function u4.SetupButtons(u13) -- Line: 108
    -- upvalues: ContextActionService (copy)
    local Band = u13.Band;
    local Follow = Band.Follow;

    for _, v in { "Prev", "Next" } do
        local v14 = Follow[v];
        u13.Fx:Attach(v14, {
            Scale = 1.08,
            Press = 0.92,
            Frames = { v14.Frame }
        });
        v14.Activated:Connect(function() -- Line: 114
            -- upvalues: u13 (copy), v (copy)
            u13:Cycle(v == "Next" and 1 or -1);
        end);
    end;

    u13.Fx:Attach(Band.Leave, {
        Scale = 1.05,
        Frames = { Band.Leave.Border }
    });
    Band.Leave.Activated:Connect(function() -- Line: 119
        -- upvalues: u13 (copy), Band (copy)
        if u13.Leaving then
            return;
        end;

        u13.Leaving = true;
        Band.Leave.Caption.Text = "Leaving…";
        u13.Handler.PlayerClient.PlayerRequest:FireServer("LeaveSpectate");
        task.delay(6, function() -- Line: 124
            -- upvalues: u13 (ref), Band (ref)
            u13.Leaving = false;
            Band.Leave.Caption.Text = "Leave";
        end);
    end);
    ContextActionService:BindAction("SpectateCycle", function(p15, p16, p17) -- Line: 129
        -- upvalues: u13 (copy)
        if p16 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass;
        end;

        u13:Cycle(p17.KeyCode == Enum.KeyCode.E and 1 or -1);

        return Enum.ContextActionResult.Sink;
    end, false, Enum.KeyCode.Q, Enum.KeyCode.E);
end;

function u4.Party(p18) -- Line: 138
    -- upvalues: Players (copy), LocalPlayer (copy)
    local v19 = {};

    for _, v in Players:GetPlayers() do
        if v ~= LocalPlayer and v:GetAttribute("Spectator") ~= true then
            table.insert(v19, v);
        end;
    end;

    table.sort(v19, function(p20, p21) -- Line: 145
        return p20.UserId < p21.UserId;
    end);

    return v19;
end;

function u4.Followed(p22) -- Line: 151
    local v23 = p22:Party();

    if #v23 == 0 then
        return nil, v23;
    end;

    p22.FollowIndex = (p22.FollowIndex - 1) % #v23 + 1;

    return v23[p22.FollowIndex], v23;
end;

function u4.Cycle(p24, p25) -- Line: 158
    local v26 = p24:Party();

    if #v26 <= 1 then
        p24.Fx:Play("Denied");

        return;
    end;

    p24.FollowIndex = (p24.FollowIndex - 1 + p25) % #v26 + 1;
    p24.Fx:Play("Tick");
    local v27 = v26[p24.FollowIndex];

    if v27 then
        p24.Handler.PlayerClient.PlayerRequest:FireServer("SpectateFocus", v27.UserId);
    end;

    p24:Render();
    p24:ApplyCamera();
end;

function u4.State(p28) -- Line: 174
    local PlayerClient = p28.Handler.PlayerClient;

    if PlayerClient then
        PlayerClient = PlayerClient.State;
    end;

    return PlayerClient;
end;

function u4.Render(p29) -- Line: 179
    -- upvalues: LocalPlayer (copy), Players (copy)
    local Band = p29.Band;
    local v30, v31 = p29:Followed();
    local Attribute = LocalPlayer:GetAttribute("SpectateHost");
    local v32;

    if type(Attribute) == "string" then
        v32 = Players:FindFirstChild(Attribute);
    else
        v32 = false;
    end;

    local v33 = v32 and v32.DisplayName or ((Attribute == "" or not Attribute) and (v31[1] and (v31[1].DisplayName or "A") or "A") or Attribute);
    Band.Host.Text = v33 .. (string.sub(v33, -1) == "s" and "\' party" or "\'s party");
    Band.Eyebrow.Text.Text = "WATCHING · " .. #v31 .. (#v31 == 1 and " HERO" or " HEROES");
    local v34 = p29:State() == "Game";
    local Follow = Band.Follow;
    Follow.Caption.Text = v34 and "STAGE VIEW" or "FOLLOWING";
    Follow.Who.Text = v30 and v30.DisplayName or "Nobody here";
    Follow.Who.TextColor3 = v34 and Color3.fromRGB(168, 160, 144) or Color3.fromRGB(244, 234, 210);
    local v35 = #v31 <= 1;

    for _, v in { "Prev", "Next" } do
        Follow[v]:SetAttribute("Disabled", v35 or nil);
        Follow[v].Label.TextTransparency = v35 and 0.6 or 0;
    end;
end;

function u4.Resync(p36) -- Line: 199
    -- upvalues: ReplicatedStorage (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("RunState");
    end;

    local PlayerClient = p36.Handler.PlayerClient;

    if not (PlayerClient and (type(GameFolder) == "string" and (GameFolder ~= "" and PlayerClient.State ~= GameFolder))) then
        p36.MismatchSince = nil;

        return;
    end;

    p36.MismatchSince = p36.MismatchSince or os.clock();
    local v37 = os.clock() - p36.MismatchSince;
    local v38 = PlayerClient.StateQueue or {};

    if v37 <= 20 then
        if v37 > 4 and #v38 == 0 then
            p36.MismatchSince = nil;
            PlayerClient:AddToStateQueue(GameFolder);
        end;

        return;
    end;

    p36.MismatchSince = nil;
    PlayerClient.StateQueue = {};
    PlayerClient:AddToStateQueue(GameFolder);
end;

function u4.StageView(p39) -- Line: 220
    local PlayerClient = p39.Handler.PlayerClient;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not PlayerClient or workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
        return;
    end;

    local StageCamera = PlayerClient.StageCamera;

    if not StageCamera and PlayerClient.GetStageCamera then
        local success, result = pcall(PlayerClient.GetStageCamera, PlayerClient);
        StageCamera = success and result and result or nil;
    end;

    if not StageCamera then
        StageCamera = workspace:FindFirstChild("Map");

        if StageCamera then
            StageCamera = StageCamera:FindFirstChild("CameraPart");
        end;

        if StageCamera then
            StageCamera = StageCamera.CFrame;
        end;
    end;

    if StageCamera then
        PlayerClient.StageCamera = StageCamera;
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        workspace_CurrentCamera.CFrame = StageCamera;
    end;
end;

function u4.ApplyCamera(p40) -- Line: 241
    -- upvalues: ReplicatedStorage (copy), u3 (copy)
    local v41 = p40:State();
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if v41 == "Game" and (not GameFolder or GameFolder:GetAttribute("LeverPhase") ~= true) then
        p40:StageView();

        return;
    end;

    if not (u3[v41] or GameFolder and GameFolder:GetAttribute("LeverPhase") == true) then
        return;
    end;

    local v42 = p40:Followed();
    local v43 = v42 and v42.Character and v42.Character:FindFirstChildOfClass("Humanoid");

    if not v43 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Custom then
        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
    end;

    if workspace_CurrentCamera.CameraSubject ~= v43 then
        workspace_CurrentCamera.CameraSubject = v43;
    end;
end;

return u4;
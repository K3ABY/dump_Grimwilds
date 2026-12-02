-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local TextService = game:GetService("TextService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local SoundService = game:GetService("SoundService");
local Debris = game:GetService("Debris");
local Lighting = game:GetService("Lighting");
local ContentProvider = game:GetService("ContentProvider");
local Storage = ReplicatedStorage.Storage;
local AmbienceHandler = require(Players.LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
local u1 = {
    Bone = Color3.fromRGB(201, 192, 168),
    Violet = Color3.fromRGB(200, 170, 255),
    Text = Color3.fromRGB(242, 234, 215),
    Warm = Color3.fromRGB(255, 228, 176)
};

local function tween(p2, p3, p4, p5, p6, p7) -- Line: 24
    -- upvalues: TweenService (copy)
    local v8 = TweenService:Create(p2, TweenInfo.new(p3, p5 or Enum.EasingStyle.Quad, p6 or Enum.EasingDirection.Out, 0, false, p7 or 0), p4);
    v8:Play();

    return v8;
end;

local function escape(p9) -- Line: 30
    local string_gsub_ret = string.gsub(p9 or "", "&", "&amp;");
    local string_gsub_ret2 = string.gsub(string_gsub_ret, "<", "&lt;");

    return string.gsub(string_gsub_ret2, ">", "&gt;");
end;

local function formatLine(p10) -- Line: 37
    local string_gsub_ret = string.gsub(p10 or "", "&", "&amp;");
    local string_gsub_ret2 = string.gsub(string_gsub_ret, "<", "&lt;");
    local string_gsub_ret3 = string.gsub(string_gsub_ret2, ">", "&gt;");

    return string.gsub(string_gsub_ret3, "\"(.-)\"", "<i><font color=\"#efe5cf\">“%1”</font></i>");
end;

local function speech(p11) -- Line: 43
    local string_gsub_ret = string.gsub(p11 or "", "^%s*\"", "");
    local string_gsub_ret2 = string.gsub(string_gsub_ret, "\"%s*$", "");
    local string_gsub_ret3 = string.gsub(string_gsub_ret2 or "", "&", "&amp;");
    local string_gsub_ret4 = string.gsub(string_gsub_ret3, "<", "&lt;");

    return "“" .. string.gsub(string_gsub_ret4, ">", "&gt;") .. "”";
end;

local function textWidth(p12, p13) -- Line: 49
    -- upvalues: TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p13 or p12.Text;
    GetTextBoundsParams.Font = p12.FontFace;
    GetTextBoundsParams.Size = p12.TextSize;
    GetTextBoundsParams.Width = 4000;
    GetTextBoundsParams.RichText = p12.RichText;
    local success, result = pcall(function() -- Line: 56
        -- upvalues: TextService (ref), GetTextBoundsParams (copy)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);

    return success and result.X or #GetTextBoundsParams.Text * p12.TextSize * 0.5;
end;

local function targetList(p14) -- Line: 62
    return type(p14) == "string" and { p14 } or (type(p14) == "table" and p14 and p14 or {});
end;

local u15 = {};
u15.__index = u15;

function u15.new(p16) -- Line: 72
    -- upvalues: u15 (copy)
    local u17 = setmetatable({}, u15);
    u17.Ui = p16;
    u17.Root = p16.MainUI.UI;
    u17.Voting = u17.Root.Voting;
    u17.Frame = u17.Voting.Stage.Scene;
    u17.Marks = u17.Voting.SceneMarks;
    u17.Active = false;
    u17.Bound = {};
    u17.Markers = {};
    u17.Chips = {};
    u17.Options = {};
    u17.Votes = {};
    u17.Loops = {};
    u17.Connections = {};
    u17.NodeConnections = {};
    u17.Lights = {};
    workspace.ChildAdded:Connect(function(p18) -- Line: 89
        -- upvalues: u17 (copy)
        if p18.Name == "EventScene" then
            u17:Warm(p18);
        end;
    end);

    return u17;
end;

function u15.Fx(p19) -- Line: 97
    return p19.Ui.Wilds and p19.Ui.Wilds.Fx;
end;

function u15.FindScene(p20, p21) -- Line: 101
    local v22 = workspace:FindFirstChild("EventScene") or workspace:WaitForChild("EventScene", p21 or 8);

    if not v22 then
        return nil;
    end;

    local v23 = v22:GetAttribute("Parts") or 0;
    local v24 = os.clock() + 5;

    while #v22:GetDescendants() < v23 and os.clock() < v24 do
        task.wait(0.1);
    end;

    if v22:FindFirstChild("Camera") and v22:FindFirstChild("Targets") then
        return v22;
    end;

    return nil;
end;

function u15.Enter(u25) -- Line: 117
    -- upvalues: RunService (copy)
    local v26 = u25:FindScene(8);

    if not v26 then
        return false;
    end;

    if u25.Active and u25.Scene == v26 then
        return true;
    end;

    u25:Exit();
    u25.Scene = v26;
    u25.Set = v26:GetAttribute("Set");
    local v27 = u25.Set and script:FindFirstChild(u25.Set);
    u25.Beats = v27 and require(v27) or {};
    u25.Active = true;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    u25.SavedFov = workspace_CurrentCamera.FieldOfView;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    workspace_CurrentCamera.FieldOfView = v26:GetAttribute("FieldOfView") or 50;
    u25.Home = v26.Camera.CFrame;
    u25.CamFrom = u25.Home * CFrame.new(0.15, 0.4, 2.4);
    u25.CamTo = u25.Home;
    u25.CamStart = os.clock();
    u25.CamTime = 1.8;
    u25.CamBase = u25.CamFrom;
    u25.Clock = 0;
    u25.ShakeUntil = 0;
    workspace_CurrentCamera.CFrame = u25.CamFrom;
    workspace_CurrentCamera.Focus = u25.CamFrom * CFrame.new(0, 0, -12);
    local v28 = {};

    for _, child in v26.Targets:GetChildren() do
        local Hit = child:FindFirstChild("Hit");

        if Hit then
            table.insert(v28, Hit);
        end;
    end;

    u25.Params = RaycastParams.new();
    u25.Params.FilterType = Enum.RaycastFilterType.Include;
    u25.Params.FilterDescendantsInstances = v28;
    RunService:BindToRenderStep("EventSceneCamera", Enum.RenderPriority.Camera.Value + 2, function(p29) -- Line: 155
        -- upvalues: u25 (copy)
        u25:Step(p29);
    end);
    u25:BindInput();
    u25.Marks.Visible = true;

    if u25.Beats.Start then
        task.spawn(function() -- Line: 161
            -- upvalues: u25 (copy)
            local success, result = pcall(u25.Beats.Start, u25);

            if not success then
                warn("[EventScene] start: " .. tostring(result));
            end;
        end);
    end;

    u25:Settle();

    return true;
end;

local function refreshAtmosphere() -- Line: 178
    -- upvalues: Lighting (copy), RunService (copy)
    local v30 = {};

    for _, child in Lighting:GetChildren() do
        if child:IsA("Atmosphere") then
            local Density = child.Density;
            child.Density = Density + 0.0005;
            table.insert(v30, { child, Density });
        end;
    end;

    if #v30 == 0 then
        return;
    end;

    RunService.RenderStepped:Wait();

    for _, v in v30 do
        local v31 = v[1];
        local v32 = v[2];

        if v31.Parent and math.abs(v31.Density - (v32 + 0.0005)) < 0.00001 then
            v31.Density = v32;
        end;
    end;
end;

local u33 = 0;
local u34 = false;

local function queueAtmosphereRefresh() -- Line: 201
    -- upvalues: u33 (ref), u34 (ref), refreshAtmosphere (copy)
    u33 = os.clock();

    if u34 then
        return;
    end;

    u34 = true;
    task.spawn(function() -- Line: 207
        -- upvalues: u33 (ref), u34 (ref), refreshAtmosphere (ref)
        while os.clock() - u33 < 0.25 do
            task.wait(0.05);
        end;

        u34 = false;
        refreshAtmosphere();
    end);
end;

for _, v in { "ClockTime", "Brightness", "ExposureCompensation", "Ambient", "OutdoorAmbient", "GeographicLatitude" } do
    Lighting:GetPropertyChangedSignal(v):Connect(queueAtmosphereRefresh);
end;

Lighting.ChildAdded:Connect(function(p35) -- Line: 218
    -- upvalues: u33 (ref), u34 (ref), refreshAtmosphere (copy)
    if p35:IsA("Atmosphere") or p35:IsA("Sky") then
        u33 = os.clock();

        if u34 then
            return;
        end;

        u34 = true;
        task.spawn(function() -- Line: 207
            -- upvalues: u33 (ref), u34 (ref), refreshAtmosphere (ref)
            while os.clock() - u33 < 0.25 do
                task.wait(0.05);
            end;

            u34 = false;
            refreshAtmosphere();
        end);
    end;
end);

function u15.Warm(u36, u37) -- Line: 228
    -- upvalues: ContentProvider (copy), Lighting (copy)
    if u36.WarmScene == u37 then
        return;
    end;

    u36.WarmScene = u37;
    u36.WarmLoaded = nil;
    task.spawn(function() -- Line: 234
        -- upvalues: ContentProvider (ref), Lighting (ref), u37 (copy), u36 (copy)
        pcall(function() -- Line: 235
            -- upvalues: ContentProvider (ref), Lighting (ref), u37 (ref)
            ContentProvider:PreloadAsync({ Lighting, u37 });
        end);

        if u36.WarmScene == u37 then
            u36.WarmLoaded = os.clock();
        end;
    end);
end;

function u15.Settle(u38) -- Line: 247
    -- upvalues: Lighting (copy), RunService (copy), refreshAtmosphere (copy)
    local os_clock_ret = os.clock();
    local u39 = os_clock_ret;
    local u40 = 0;
    local v41 = Lighting.Changed:Connect(function() -- Line: 251
        -- upvalues: u39 (ref)
        u39 = os.clock();
    end);
    local v42 = RunService.RenderStepped:Connect(function() -- Line: 254
        -- upvalues: u40 (ref)
        u40 = u40 + 1;
    end);

    if u38.Scene and u38.WarmScene ~= u38.Scene then
        u38:Warm(u38.Scene);
    end;

    local function waiting() -- Line: 260
        -- upvalues: os_clock_ret (copy), u39 (ref), u38 (copy), u40 (ref)
        local os_clock_ret2 = os.clock();

        if os_clock_ret2 - os_clock_ret >= 4 then
            return false;
        end;

        return (os_clock_ret2 - os_clock_ret < 0.5 or os_clock_ret2 - u39 < 0.3) and true or (not u38.WarmLoaded or u40 < 30);
    end;

    while u38.Active do
        local os_clock_ret2 = os.clock();
        local v43;

        if os_clock_ret2 - os_clock_ret >= 4 then
            v43 = false;
        else
            v43 = (os_clock_ret2 - os_clock_ret < 0.5 or os_clock_ret2 - u39 < 0.3) and true or (not u38.WarmLoaded or u40 < 30);
        end;

        if not v43 then
            break;
        end;

        RunService.RenderStepped:Wait();
    end;

    v42:Disconnect();
    refreshAtmosphere();
    RunService.RenderStepped:Wait();
    v41:Disconnect();
    u38.Clock = 0;
    u38.CamStart = os.clock();
end;

function u15.Exit(p44) -- Line: 278
    -- upvalues: RunService (copy)
    if not p44.Active then
        return;
    end;

    p44.Active = false;
    RunService:UnbindFromRenderStep("EventSceneCamera");

    for _, v in p44.Connections do
        v:Disconnect();
    end;

    p44.Connections = {};
    p44.Loops = {};

    if p44.Beats and p44.Beats.Stop then
        pcall(p44.Beats.Stop, p44);
    end;

    p44:ClearNode();
    p44:HideBubble(true);
    p44.Frame.Visible = false;
    p44.Marks.Visible = false;
    p44:CompactHeader(false);

    for _, v in p44.Lights do
        v:Destroy();
    end;

    p44.Lights = {};
    workspace.CurrentCamera.FieldOfView = p44.SavedFov or 70;
    p44.SavedFov = nil;
    p44.Scene = nil;
    p44.Beats = nil;
    p44.Hovered = nil;
    p44.ChipHover = nil;
    p44.TouchPick = nil;
end;

function u15.CompactHeader(p45, p46) -- Line: 311
    local Header = p45.Voting.Stage.Header;

    if not p46 then
        Header.Trail.Visible = true;

        return;
    end;

    Header.Trail.Visible = false;
    Header.TrailLabel.Visible = false;
end;

function u15.Loop(p47, p48, p49) -- Line: 321
    p47.Loops[p48] = p49;
end;

function u15.Step(p50, p51) -- Line: 325
    -- upvalues: TweenService (copy)
    if not p50.Active then
        return;
    end;

    p50.Clock = p50.Clock + p51;
    local v52 = (os.clock() - p50.CamStart) / math.max(p50.CamTime, 0.01);
    local Value = TweenService:GetValue(math.clamp(v52, 0, 1), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    p50.CamBase = p50.CamFrom:Lerp(p50.CamTo, Value);
    local Clock = p50.Clock;
    local v53 = CFrame.new(math.sin(Clock * 0.37) * 0.03, math.sin(Clock * 0.53) * 0.022, 0) * CFrame.Angles(math.sin(Clock * 0.29) * 0.0035, math.sin(Clock * 0.41) * 0.0045, 0);
    local CFrame_identity = CFrame.identity;
    local v54 = p50.ShakeUntil - os.clock();

    if v54 > 0 then
        local v55 = p50.ShakePower * math.clamp(v54 / p50.ShakeTime, 0, 1);
        CFrame_identity = CFrame.new(math.noise(Clock * 31, 1.7) * v55, math.noise(Clock * 29, 4.1) * v55, 0) * CFrame.Angles(0, 0, math.noise(Clock * 23, 8.3) * v55 * 0.05);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    workspace_CurrentCamera.CFrame = p50.CamBase * v53 * CFrame_identity;
    workspace_CurrentCamera.Focus = p50.CamBase * CFrame.new(0, 0, -12);

    for i, v in p50.Loops do
        if not pcall(v, Clock, p51) then
            p50.Loops[i] = nil;
        end;
    end;

    p50:PlaceMarks();
end;

function u15.MoveCamera(p56, p57, p58) -- Line: 355
    p56.CamFrom = p56.CamBase;
    p56.CamTo = p57;
    p56.CamStart = os.clock();
    p56.CamTime = p58 or 0.8;
end;

function u15.FocusOn(p59, p60, p61) -- Line: 362
    local v62 = p59.Scene and p59.Scene:FindFirstChild("Focus");

    if v62 then
        v62 = v62:FindFirstChild(p60);
    end;

    p59:MoveCamera(v62 and v62.CFrame or p59.Home, p61);
end;

function u15.Shake(p63, p64, p65) -- Line: 368
    p63.ShakePower = p64 or 0.2;
    p63.ShakeTime = p65 or 0.5;
    p63.ShakeUntil = os.clock() + p63.ShakeTime;
end;

function u15.Animate(p66, p67, p68, p69, p70) -- Line: 374
    -- upvalues: TweenService (copy), RunService (copy)
    local os_clock_ret = os.clock();

    while true do
        local v71;

        if p67 > 0 then
            local v72 = (os.clock() - os_clock_ret) / p67;
            v71 = math.clamp(v72, 0, 1) or 1;
        else
            v71 = 1;
        end;

        p68(TweenService:GetValue(v71, p69 or Enum.EasingStyle.Quad, p70 or Enum.EasingDirection.InOut), v71);

        if v71 >= 1 or not p66.Active then
            return;
        end;

        RunService.Heartbeat:Wait();
    end;
end;

function u15.Spawn(p73, u74, ...) -- Line: 386
    local table_pack_ret = table.pack(...);
    task.spawn(function() -- Line: 388
        -- upvalues: u74 (copy), table_pack_ret (copy)
        local success, result = pcall(u74, table.unpack(table_pack_ret, 1, table_pack_ret.n));

        if not success then
            warn("[EventScene] " .. tostring(result));
        end;
    end);
end;

function u15.Sound(p75, p76, p77, p78, p79) -- Line: 396
    -- upvalues: SoundService (copy), Debris (copy)
    if p75.Scene and p76 then
        local Sound = Instance.new("Sound");
        Sound.SoundId = p76;
        Sound.Volume = p77 or 0.8;
        Sound.PlaybackSpeed = (p78 or 1) * (0.95 + math.random() * 0.1);
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = 10;
        Sound.RollOffMaxDistance = 10000;
        Sound.SoundGroup = SoundService:FindFirstChild("Effects");
        Sound.Parent = p79 or p75.Scene:FindFirstChild("Origin");
        Sound:Play();
        Debris:AddItem(Sound, 6);

        return Sound;
    end;
end;

function u15.Target(p80, p81) -- Line: 415
    local v82 = p80.Scene and p80.Scene.Targets:FindFirstChild(p81);

    return v82;
end;

function u15.Actor(p83, p84) -- Line: 419
    local v85 = p83.Scene and p83.Scene:FindFirstChild("Actors");

    if v85 then
        v85 = v85:FindFirstChild(p84 or (p83.Scene:GetAttribute("Speaker") or "Goblin"));
    end;

    return v85;
end;

function u15.BindInput(u86) -- Line: 424
    -- upvalues: UserInputService (copy)
    local function targetAt(p87) -- Line: 425
        -- upvalues: u86 (copy)
        local v88 = workspace:Raycast(p87.Origin, p87.Direction * 200, u86.Params);

        if v88 then
            v88 = v88.Instance.Parent;
        end;

        if v88 then
            v88 = u86.Bound[v88];
        end;

        return v88;
    end;

    table.insert(u86.Connections, UserInputService.InputChanged:Connect(function(p89) -- Line: 430
        -- upvalues: UserInputService (ref), u86 (copy)
        if p89.UserInputType ~= Enum.UserInputType.MouseMovement then
            return;
        end;

        local MouseLocation = UserInputService:GetMouseLocation();
        local v90;

        if u86.Locked then
            v90 = nil;
        else
            local v91 = workspace.CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y);
            local v92 = workspace:Raycast(v91.Origin, v91.Direction * 200, u86.Params);

            if v92 then
                v92 = v92.Instance.Parent;
            end;

            if v92 then
                v92 = u86.Bound[v92];
            end;

            v90 = v92 or nil;
        end;

        if u86.WorldHover ~= v90 then
            u86.WorldHover = v90;
            u86:RefreshHover();
        end;
    end));
    table.insert(u86.Connections, UserInputService.InputBegan:Connect(function(p93, p94) -- Line: 441
        -- upvalues: u86 (copy), UserInputService (ref)
        if p94 or u86.Locked then
            return;
        end;

        if p93.UserInputType == Enum.UserInputType.MouseButton1 then
            local MouseLocation = UserInputService:GetMouseLocation();
            local v95 = workspace.CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y);
            local v96 = workspace:Raycast(v95.Origin, v95.Direction * 200, u86.Params);

            if v96 then
                v96 = v96.Instance.Parent;
            end;

            if v96 then
                v96 = u86.Bound[v96];
            end;

            if v96 then
                u86:Vote(v96);
            end;
        elseif p93.UserInputType == Enum.UserInputType.Touch then
            local v97 = workspace.CurrentCamera:ScreenPointToRay(p93.Position.X, p93.Position.Y);
            local v98 = workspace:Raycast(v97.Origin, v97.Direction * 200, u86.Params);

            if v98 then
                v98 = v98.Instance.Parent;
            end;

            if v98 then
                v98 = u86.Bound[v98];
            end;

            if v98 and u86.TouchPick == v98 then
                u86:Vote(v98);

                return;
            end;

            u86.TouchPick = v98;
            u86.WorldHover = v98;
            u86:RefreshHover();
        end;
    end));
end;

function u15.ClearNode(p99) -- Line: 464
    for _, v in p99.NodeConnections do
        v:Disconnect();
    end;

    p99.NodeConnections = {};

    for _, v in p99.Chips do
        v:Destroy();
    end;

    p99.Chips = {};

    for _, v in p99.Markers do
        v.Frame:Destroy();
    end;

    p99.Markers = {};
    p99.Bound = {};
    p99.Options = {};
    p99.WorldHover = nil;
    p99.ChipHover = nil;
    p99.Hovered = nil;
    p99.TouchPick = nil;
    p99:RefreshLights();
end;

function u15.SetupNode(p100, p101, p102) -- Line: 486
    -- upvalues: targetList (copy)
    local Ui = p100.Ui;

    if not (p100.Active or p100:Enter()) then
        return false;
    end;

    Ui.VoteMode = "Scene";
    Ui.VoteInfo = p102 or (Ui.TravelInfo or {});
    Ui.EventOptions = {};
    Ui.PathCards = {};
    Ui.VoteLabels = {};
    local Stage = p100.Voting.Stage;
    Stage.Paths.Visible = false;
    Stage.Event.Visible = false;
    p100.Frame.Visible = true;
    p100.Marks.Visible = true;
    local PathStyle = Ui:GetPathStyle({
        EncounterType = Ui.VoteInfo.EncounterType or "Event",
        MapType = Ui.VoteInfo.MapType,
        CardStyle = Ui.VoteInfo.CardStyle
    });
    Ui:RefreshVoteHeader(Ui.VoteInfo, Ui.VoteInfo.Title or "Event", PathStyle);
    p100:CompactHeader(true);
    p100:ClearNode();
    p100.Locked = false;
    p100.Options = p101.Options or {};
    p100:SetCaption(p101.Dialogue, p101.Reward);

    if p101.Say then
        p100:Say(p101.Speaker, p101.Say);
    else
        p100:HideBubble();
    end;

    for i, v in p100.Options do
        local v103 = v;
        local v104 = i;
        local v105 = {};

        for _, v2 in targetList(v.Target) do
            local v106 = p100:Target(v2);

            if v106 and v106:FindFirstChild("Hit") then
                table.insert(v105, v106);
                p100.Bound[v106] = v104;
            end;
        end;

        Ui.VoteLabels[v104] = v103.Text;
        p100:BuildChip(v104, v103);

        if #v105 > 0 then
            p100:BuildMarker(v104, v103, v105);
        end;
    end;

    p100.Frame.Chips.Visible = true;
    Ui:ScaleVoteScreens();
    Ui:RenderVotes();

    if p100.Beats and p100.Beats.Node then
        local success, result = pcall(p100.Beats.Node, p100, p101);

        if not success then
            warn("[EventScene] node: " .. tostring(result));
        end;
    end;

    return true;
end;

function u15.BuildChip(u107, u108, p109) -- Line: 540
    -- upvalues: Storage (copy), textWidth (copy), TweenService (copy)
    local u110 = Storage.UI.EventChipTemplate:Clone();
    u110.Name = "Chip" .. u108;
    u110.LayoutOrder = u108;
    u110.Index.Number.Text = u108;
    u110.Label.Text = p109.Text or "";
    local UDim2_fromOffset = UDim2.fromOffset;
    local v111 = textWidth(u110.Label);
    local v112 = math.ceil(v111) + 92;
    u110.Size = UDim2_fromOffset(math.clamp(v112, 200, 400), 60);
    u110.Parent = u107.Frame.Chips;
    local v113 = u107:Fx();

    if v113 then
        v113:Attach(u110, {
            Scale = 1.03,
            Press = 0.96,
            Frames = { u110.Border },

            OnHover = function(p114) -- Line: 554, Name: OnHover
                -- upvalues: u110 (copy), TweenService (ref), u107 (copy), u108 (copy)
                TweenService:Create(u110.Hover, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
                    BackgroundTransparency = p114 and 0 or 1
                }):Play();

                if p114 then
                    u107.ChipHover = u108;
                elseif u107.ChipHover == u108 then
                    u107.ChipHover = nil;
                end;

                u107:RefreshHover(true);
            end
        });
    end;

    table.insert(u107.NodeConnections, u110.Activated:Connect(function() -- Line: 565
        -- upvalues: u107 (copy), u108 (copy)
        u107:Vote(u108);
    end));
    u107.Chips[u108] = u110;
end;

function u15.BuildMarker(p115, p116, p117, p118) -- Line: 571
    -- upvalues: Storage (copy), textWidth (copy)
    local v119 = Storage.UI.EventMarkerTemplate:Clone();
    v119.Name = "Marker" .. p116;
    v119.Tag.Label.Text = p117.Text or "";
    local Tag = v119.Tag;
    local UDim2_fromOffset = UDim2.fromOffset;
    local v120 = textWidth(v119.Tag.Label);
    local v121 = math.ceil(v120) + 40;
    Tag.Size = UDim2_fromOffset(math.clamp(v121, 120, 360), 40);
    v119.Tag.Visible = false;
    v119.Pin.Visible = false;
    v119.Visible = false;
    v119.Parent = p115.Marks;
    p115.Markers[p116] = {
        Frame = v119,
        Targets = p118
    };
end;

function u15.AnchorOf(p122, p123) -- Line: 583
    local v124 = Vector3.new(0, 0, 0);
    local v125 = 0;

    for _, v in p123 do
        if v.Parent then
            local BoundingBox, v126 = v:GetBoundingBox();
            v124 = v124 + (BoundingBox.Position + Vector3.new(0, v126.Y / 2 - 0.04, 0));
            v125 = v125 + 1;
        end;
    end;

    return v125 > 0 and v124 / v125 or nil;
end;

function u15.ScreenPoint(p127, p128) -- Line: 596
    -- upvalues: GuiService (copy)
    local v129, v130 = workspace.CurrentCamera:WorldToViewportPoint(p128);

    if v129.Z <= 0 then
        return nil;
    end;

    local GuiInset = GuiService:GetGuiInset();

    return Vector2.new(v129.X, v129.Y) - GuiInset - p127.Marks.AbsolutePosition, v130;
end;

function u15.PlaceMarks(p131) -- Line: 606
    local Scale = p131.Voting.Stage.HudScale.Scale;

    for _, v in p131.Markers do
        local Frame = v.Frame;
        local v132 = p131:AnchorOf(v.Targets);

        if v132 then
            v132 = p131:ScreenPoint(v132);
        end;

        Frame.UIScale.Scale = Scale;

        if v132 and v.Shown then
            Frame.Position = UDim2.fromOffset(v132.X, (math.max(v132.Y, 240 * Scale)));
            Frame.Visible = true;
        else
            Frame.Visible = false;
        end;
    end;

    local Bubble = p131.Bubble;

    if Bubble and (Bubble.Visible and (p131.BubbleAnchor and p131.BubbleAnchor.Parent)) then
        local BubbleAnchor = p131.BubbleAnchor;
        local v133 = p131:ScreenPoint(BubbleAnchor.Position + workspace.CurrentCamera.CFrame.RightVector * (BubbleAnchor.Size.X * 0.5 + 0.18) + Vector3.new(0, 0.12, 0));
        Bubble.UIScale.Scale = Scale;

        if v133 then
            local AbsoluteSize = p131.Marks.AbsoluteSize;
            local X = v133.X;
            local math_max_ret = math.max(AbsoluteSize.X - Bubble.AbsoluteSize.X - 16, 16);
            local math_clamp_ret = math.clamp(X, 16, math_max_ret);
            local math_clamp_ret2 = math.clamp(v133.Y, 210 * Scale, AbsoluteSize.Y - 260 * Scale);
            Bubble.Position = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
        end;
    end;
end;

function u15.RefreshHover(p134, p135) -- Line: 636
    -- upvalues: TweenService (copy)
    local v136 = p134.ChipHover or p134.WorldHover;

    if p134.Locked then
        v136 = nil;
    end;

    if p134.Hovered ~= v136 then
        p134.Hovered = v136;
        local v137;

        if v136 then
            v137 = p134:HoverReact(v136);
        else
            v137 = v136;
        end;

        local v138 = v136 and not (p135 or v137) and p134:Fx();

        if v138 then
            v138:Play("Hover");
        end;

        for i, v in p134.Chips do
            if i ~= p134.ChipHover then
                local v139 = {
                    BackgroundTransparency = i == v136 and 0.35 or 1
                };
                TweenService:Create(v.Hover, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v139):Play();
            end;
        end;
    end;

    p134:RenderMarkers();
    p134:RefreshLights();
end;

function u15.VisualParts(p140, p141) -- Line: 667
    local v142 = {};

    for _, descendant in p141:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Name ~= "Hit" and descendant.Transparency < 1) then
            table.insert(v142, descendant);
        end;
    end;

    return v142;
end;

function u15.Hop(u143, p144, u145, u146, u147) -- Line: 678
    u143.Hopping = u143.Hopping or {};
    local u148 = {};

    for _, v in p144 do
        if not u143.Hopping[v] then
            u143.Hopping[v] = true;
            u148[v] = v.CFrame;
        end;
    end;

    if next(u148) == nil then
        return;
    end;

    u143:Spawn(function() -- Line: 690
        -- upvalues: u143 (copy), u147 (copy), u148 (copy), u145 (copy), u146 (copy)
        u143:Animate(u147 or 0.28, function(p149, p150) -- Line: 691
            -- upvalues: u148 (ref), u145 (ref), u146 (ref)
            local math_sin_ret = math.sin(p150 * 3.141592653589793);

            for i, v in u148 do
                i.CFrame = v * CFrame.new(0, (u145 or 0.12) * math_sin_ret, 0) * CFrame.Angles(0, 0, math.rad(u146 or 4) * math.sin(p150 * 3.141592653589793 * 2));
            end;
        end, Enum.EasingStyle.Linear);

        for i, v in u148 do
            i.CFrame = v;
            u143.Hopping[i] = nil;
        end;
    end);
end;

function u15.HoverReact(p151, p152) -- Line: 704
    if p151.Locked then
        return false;
    end;

    p151.HoverTimes = p151.HoverTimes or {};
    local os_clock_ret = os.clock();

    if p151.HoverTimes[p152] and os_clock_ret - p151.HoverTimes[p152] < 0.35 then
        return true;
    end;

    p151.HoverTimes[p152] = os_clock_ret;
    local v153 = p151.Markers[p152];

    if not v153 then
        return false;
    end;

    local v154 = p151.Beats and p151.Beats.Hover;
    local v155 = false;

    for _, v in v153.Targets do
        local v156;

        if v154 then
            v156 = v154[v.Name];
        else
            v156 = v154;
        end;

        if v156 then
            local success, result = pcall(v156, p151, v);

            if not success then
                warn("[EventScene] hover: " .. tostring(result));
            end;

            if not v155 then
                if success then
                    v155 = result == true;
                else
                    v155 = success;
                end;
            end;
        else
            p151:Hop(p151:VisualParts(v));
        end;
    end;

    return v155;
end;

function u15.LightFor(p157, p158, p159, p160) -- Line: 735
    -- upvalues: ReplicatedStorage (copy)
    local v161 = p157.Lights[p158];

    if not v161 then
        v161 = Instance.new("Highlight");
        v161.Name = "EventLight";
        v161.DepthMode = Enum.HighlightDepthMode.Occluded;
        v161.Parent = ReplicatedStorage;
        p157.Lights[p158] = v161;
    end;

    v161.OutlineColor = p159;
    v161.FillColor = p159;
    v161.FillTransparency = p160;
    v161.OutlineTransparency = 0.1;

    return v161;
end;

function u15.Adornee(p162, p163) -- Line: 751
    local Adornee = p163:FindFirstChild("Adornee");

    if Adornee and Adornee:IsA("ObjectValue") then
        p163 = Adornee.Value or p163;
    end;

    return p163;
end;

function u15.RefreshLights(u164) -- Line: 756
    -- upvalues: u1 (copy)
    local u165 = {};

    local function add(p166, p167, p168) -- Line: 758
        -- upvalues: u164 (copy), u165 (copy), u1 (ref)
        if p166 then
            p166 = u164.Markers[p166];
        end;

        for i, v in p166 and p166.Targets or {} do
            u165[p167 == u1.Violet and "Pick" .. i or "Hover" .. i] = { u164:Adornee(v), p167, p168 };
        end;
    end;

    if not u164.Locked then
        add(u164.Mine, u1.Violet, 0.86);

        if u164.Hovered ~= u164.Mine then
            add(u164.Hovered, u1.Warm, 0.9);
        end;
    end;

    for i, v in u164.Lights do
        if not u165[i] then
            v.Adornee = nil;
            v.Enabled = false;
        end;
    end;

    for i, v in u165 do
        local v169 = u164:LightFor(i, v[2], v[3]);
        v169.Adornee = v[1];
        v169.Enabled = true;
    end;
end;

function u15.RenderMarkers(p170) -- Line: 785
    -- upvalues: u1 (copy)
    for i, v in p170.Markers do
        local Frame = v.Frame;
        local v171 = p170.Votes[i] or {};
        local v172 = p170.Mine == i;
        local v173 = not p170.Locked and (p170.Hovered == i or v172);
        Frame.Tag.Visible = v173;
        Frame.Pin.Visible = v173;
        Frame.Tag.Chosen.Visible = v172;
        Frame.Tag.Border.ImageColor3 = v172 and u1.Violet or u1.Bone;
        Frame.Tag.Label.TextColor3 = v172 and u1.Violet or u1.Text;
        Frame.Pin.ImageColor3 = v172 and u1.Violet or u1.Bone;
        v.Shown = not p170.Locked and (v173 or #v171 > 0);
    end;
end;

function u15.RenderVotes(p174, p175, p176) -- Line: 802
    -- upvalues: u1 (copy)
    p174.Votes = p175 or {};
    p174.Mine = p176;

    for i, v in p174.Chips do
        p174.Ui:FillSeals(v.Seals, p174.Votes[i] or {}, 28);
        local v177 = p176 == i;
        v.Chosen.Visible = v177;
        v.Border:SetAttribute("Base", v177 and u1.Violet or u1.Bone);
        v.Border.ImageColor3 = v177 and u1.Violet or u1.Bone;
        v.Label.TextColor3 = v177 and u1.Violet or u1.Text;
        v.Index.Ring.ImageColor3 = v177 and u1.Violet or u1.Bone;
    end;

    for i, v in p174.Markers do
        p174.Ui:FillSeals(v.Frame.Seals, p174.Votes[i] or {}, 38);
    end;

    p174:RenderMarkers();
    p174:RefreshLights();
end;

function u15.Vote(p178, p179) -- Line: 822
    -- upvalues: AmbienceHandler (copy)
    if p178.Locked or not p178.Options[p179] then
        return;
    end;

    AmbienceHandler:PlaySound("ButtonPress", true);
    p178.Ui.PlayerClient.PlayerRequest:FireServer("SetVote", p179);
end;

function u15.VoteLocked(p180) -- Line: 830
    if p180.Locked then
        return;
    end;

    p180.Locked = true;
    p180.WorldHover = nil;
    p180.ChipHover = nil;
    p180.Hovered = nil;
    p180:RenderMarkers();
    p180:RefreshLights();

    for _, v in p180.Chips do
        v.Active = false;
        v.AutoButtonColor = false;
    end;

    p180.Frame.Chips.Visible = false;
end;

function u15.SetCaption(p181, p182, p183) -- Line: 849
    local Caption = p181.Frame.Caption;
    local v184;

    if p182 == nil then
        v184 = false;
    else
        v184 = p182 ~= "";
    end;

    Caption.Visible = v184;

    if not v184 then
        return;
    end;

    local string_gsub_ret = string.gsub(p182 or "", "&", "&amp;");
    local string_gsub_ret2 = string.gsub(string_gsub_ret, "<", "&lt;");
    local string_gsub_ret3 = string.gsub(string_gsub_ret2, ">", "&gt;");
    local string_gsub_ret4 = string.gsub(string_gsub_ret3, "\"(.-)\"", "<i><font color=\"#efe5cf\">“%1”</font></i>");

    if type(p183) == "string" and p183 ~= "" then
        local string_gsub_ret5 = string.gsub(p183 or "", "&", "&amp;");
        local string_gsub_ret6 = string.gsub(string_gsub_ret5, "<", "&lt;");
        string_gsub_ret4 = string_gsub_ret4 .. "\n<font color=\"#7fe6cf\"><b>" .. string.gsub(string_gsub_ret6, ">", "&gt;") .. "</b></font>";
    end;

    Caption.Body.Text = string_gsub_ret4;

    if p181.Ui.Wilds then
        p181.Ui.Wilds:Fade(Caption, 0.45, 0, 10);
    end;
end;

function u15.Say(u185, p186, p187, p188) -- Line: 866
    -- upvalues: Storage (copy), textWidth (copy)
    local v189 = u185:Actor(p186);

    if v189 then
        v189 = v189:FindFirstChild("Head");
    end;

    if not v189 then
        return;
    end;

    local Bubble = u185.Bubble;

    if not Bubble then
        Bubble = Storage.UI.EventBubbleTemplate:Clone();
        u185.Bubble = Bubble;
    end;

    local Text = Bubble.Text;
    local string_gsub_ret = string.gsub(p187 or "", "^%s*\"", "");
    local string_gsub_ret2 = string.gsub(string_gsub_ret, "\"%s*$", "");
    local string_gsub_ret3 = string.gsub(string_gsub_ret2 or "", "&", "&amp;");
    local string_gsub_ret4 = string.gsub(string_gsub_ret3, "<", "&lt;");
    Text.Text = "“" .. string.gsub(string_gsub_ret4, ">", "&gt;") .. "”";
    local UDim2_fromOffset = UDim2.fromOffset;
    local v190 = textWidth(Bubble.Text);
    local v191 = math.ceil(v190) + 48;
    Bubble.Size = UDim2_fromOffset(math.clamp(v191, 150, 560), 58);
    Bubble.Parent = u185.Marks;
    Bubble.Visible = true;
    u185.BubbleAnchor = v189;
    u185.BubbleToken = (u185.BubbleToken or 0) + 1;
    local BubbleToken = u185.BubbleToken;

    if u185.Ui.Wilds then
        u185.Ui.Wilds:Fade(Bubble, 0.3, 0);
    end;

    if p188 then
        task.delay(p188, function() -- Line: 888
            -- upvalues: u185 (copy), BubbleToken (copy)
            if u185.BubbleToken == BubbleToken then
                u185:HideBubble();
            end;
        end);
    end;
end;

function u15.HideBubble(p192, p193) -- Line: 896
    local Bubble = p192.Bubble;

    if not (Bubble and Bubble.Visible) then
        return;
    end;

    p192.BubbleToken = (p192.BubbleToken or 0) + 1;
    Bubble.Visible = false;
end;

function u15.PlayBeat(u194, u195) -- Line: 905
    if type(u195) ~= "table" then
        return;
    end;

    if not (u194.Active or u194:Enter()) then
        return;
    end;

    u194:VoteLocked();

    if type(u195.Caption) == "string" then
        u194:SetCaption(u195.Caption);
    end;

    if u195.Say then
        u194:Say(nil, u195.Say, u195.Time);
    else
        u194:HideBubble();
    end;

    local u196 = u194.Beats and u194.Beats.Beats;

    if u196 then
        u196 = u196[u195.Beat];
    end;

    if not u196 then
        return;
    end;

    task.spawn(function() -- Line: 926
        -- upvalues: u195 (copy), u196 (copy), u194 (copy)
        local v197 = (u195.At or 0) - workspace:GetServerTimeNow();

        if v197 > 0 then
            task.wait((math.min(v197, 1)));
        end;

        local success, result = pcall(u196, u194, u195);

        if not success then
            warn("[EventScene] " .. tostring(u195.Beat) .. ": " .. tostring(result));
        end;
    end);
end;

return u15;
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local LocalPlayer = Players.LocalPlayer;
local Mouse = LocalPlayer:GetMouse();
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local StarterGui = game:GetService("StarterGui");
local script_UIHandler = require(script.UIHandler);
local StatData = require(game.ReplicatedStorage.Data.StatData);
local Staging = require(game.ReplicatedStorage.Classes.Staging);
local CameraHandler = require(script.Parent.CameraHandler);
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local BestiaryData = require(game.ReplicatedStorage.Data.BestiaryData);
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local FreeLook = require(game.ReplicatedStorage.Classes.FreeLook);
local u1 = {
    Forest = {
        Combat = "ForestCombat",
        Boss = "ForestBoss",
        Camp = "ForestCamp"
    },
    HollowBelow = {
        Combat = "HollowCombat",
        Boss = "HollowBoss",
        Camp = "HollowCamp"
    }
};
local AmbienceHandler = require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
local u2 = {
    Rejoined = true,
    Teleporting = true,
    LobbyTeleportFailed = true
};
local u3 = {};
u3.__index = u3;
local u4 = {
    Health = true,
    Mana = true,
    BloodDebt = true,
    RageArmour = true
};

function u3.new() -- Line: 37
    -- upvalues: u3 (copy), script_UIHandler (copy), LocalPlayer (copy), StarterGui (copy), u2 (copy), u4 (copy), StatData (copy)
    local u5 = setmetatable({}, u3);
    u5.Name = "ClientHandler";
    u5.Enemies = {};
    u5.Allies = {};
    u5.Actions = {};
    u5.Passives = {};
    u5.PlayerRequest = game.ReplicatedStorage.Remotes:WaitForChild("PlayerRequest");
    u5.RequestPlayer = game.ReplicatedStorage.Remotes:WaitForChild("RequestPlayer");
    u5.UIHandler = nil;
    u5.MouseSelection = true;
    u5.SelectionHighlight = nil;
    script_UIHandler.PlayerClient = u5;
    u5.Loaded = false;
    u5.State = nil;
    u5.StateQueue = {};
    u5.MovementTokens = {};
    u5.MovementTweens = {};
    u5.VisibilityStates = {};
    u5.StealthConnections = {};
    u5.Waiting = LocalPlayer:GetAttribute("Rejoining") ~= nil;
    LocalPlayer:GetAttributeChangedSignal("Rejoining"):Connect(function() -- Line: 59
        -- upvalues: LocalPlayer (ref), u5 (copy)
        if LocalPlayer:GetAttribute("Rejoining") ~= nil then
            u5.Waiting = true;
        end;
    end);
    u5:WatchStealth();
    u5:WatchStage();
    u5:BindStageNudge();
    u5:WatchBossMusic();
    u5:WatchFallen();
    pcall(function() -- Line: 70
        -- upvalues: StarterGui (ref)
        StarterGui:SetCore("ResetButtonCallback", false);
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
    end);
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);

    local function hideSpectator(u6) -- Line: 76
        -- upvalues: LocalPlayer (ref)
        if u6 == LocalPlayer or (LocalPlayer:GetAttribute("Spectator") == true or u6:GetAttribute("Spectator") ~= true) then
            return;
        end;

        local v7 = u6.Character or workspace:FindFirstChild(u6.Name);

        if v7 and v7:IsA("Model") then
            v7:Destroy();
        end;

        if not pcall(u6.Destroy, u6) then
            pcall(function() -- Line: 83
                -- upvalues: u6 (copy)
                u6.Parent = nil;
            end);
        end;
    end;

    for _, v in game.Players:GetPlayers() do
        v:GetAttributeChangedSignal("Spectator"):Connect(function() -- Line: 89
            -- upvalues: hideSpectator (copy), v (copy)
            hideSpectator(v);
        end);
        hideSpectator(v);
    end;

    game.Players.PlayerAdded:Connect(function(u8) -- Line: 94
        -- upvalues: hideSpectator (copy)
        task.defer(hideSpectator, u8);
        u8:GetAttributeChangedSignal("Spectator"):Connect(function() -- Line: 96
            -- upvalues: hideSpectator (ref), u8 (copy)
            hideSpectator(u8);
        end);
        u8.CharacterAdded:Connect(function() -- Line: 99
            -- upvalues: hideSpectator (ref), u8 (copy)
            hideSpectator(u8);
        end);
    end);
    workspace.ChildAdded:Connect(function(p9) -- Line: 103
        -- upvalues: hideSpectator (copy)
        local v10 = p9:IsA("Model") and game.Players:FindFirstChild(p9.Name);

        if v10 and v10:IsA("Player") then
            task.defer(hideSpectator, v10);
        end;
    end);
    u5.PlayerRequest.OnClientEvent:Connect(function(p11, ...) -- Line: 110
        -- upvalues: u5 (copy), u2 (ref)
        if u5.Waiting and not u2[p11] then
            return;
        end;

        require(script.Parent.InventoryHandler);

        if u5.UIHandler and u5.UIHandler[p11] then
            u5.UIHandler[p11](u5.UIHandler, ...);

            return;
        end;

        if u5[p11] then
            u5[p11](u5, ...);
        end;
    end);

    function u5.RequestPlayer.OnClientInvoke(p12, p13, ...) -- Line: 122
        -- upvalues: u5 (copy)
        local v14 = { ... };

        if u5.UIHandler and u5.UIHandler[p12] then
            return u5.UIHandler[p12](u5.UIHandler, p13, v14);
        end;

        if u5[p12] then
            return u5[p12](u5, p13, v14);
        end;
    end;

    if LocalPlayer:GetAttribute("Loaded") then
        u5:PlayerLoaded();
    end;

    LocalPlayer.AttributeChanged:Connect(function(p15) -- Line: 133
        -- upvalues: LocalPlayer (ref), u5 (copy)
        if LocalPlayer and LocalPlayer:GetAttribute("Loaded") then
            u5:PlayerLoaded();
        end;
    end);
    LocalPlayer.CharacterAdded:Connect(function(p16) -- Line: 139
        -- upvalues: u4 (ref), u5 (copy), StatData (ref)
        p16.AttributeChanged:Connect(function(p17) -- Line: 140
            -- upvalues: u4 (ref), u5 (ref), StatData (ref)
            if not u4[p17] then
                if StatData.Stats[p17] or (p17 == "Level" or p17 == "XP") then
                    if u5.StatsQueued then
                        return;
                    end;

                    u5.StatsQueued = true;
                    task.defer(function() -- Line: 153
                        -- upvalues: u5 (ref)
                        u5.StatsQueued = false;
                        local InventoryHandler = require(script.Parent.InventoryHandler);

                        if InventoryHandler.SpendBatch then
                            InventoryHandler.StatsAfterSpend = true;

                            return;
                        end;

                        if u5.UIHandler then
                            u5.UIHandler:UpdatePlayerStats();
                        end;
                    end);
                end;

                return;
            end;

            if u5.VitalsQueued then
                return;
            end;

            u5.VitalsQueued = true;
            task.defer(function() -- Line: 144
                -- upvalues: u5 (ref)
                u5.VitalsQueued = false;

                if u5.UIHandler then
                    u5.UIHandler:RefreshVitals();
                end;
            end);
        end);
    end);

    return u5;
end;

function u3.GatherMusic(p18) -- Line: 171
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");
    local For = require(game.ReplicatedStorage.Data.GatherData).For;

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("GatherKind");
    end;

    local v19 = For(GameFolder);

    if v19 and type(v19.Music) == "string" then
        return v19.Music;
    end;

    return p18:ZoneMusic().Camp;
end;

function u3.ZoneMusic(p20) -- Line: 180
    -- upvalues: u1 (copy)
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("ZoneKey");
    end;

    return u1[GameFolder] or u1.Forest;
end;

local function undercoilBoss() -- Line: 186
    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in Enemies and Enemies:GetChildren() or {} do
        local v21 = v:GetAttribute("Name") or v.Name;

        if type(v21) == "string" and (v21:find("^Undercoil") and not v:GetAttribute("Dead")) then
            return v;
        end;
    end;

    return nil;
end;

local u22 = {
    HexMaw = {
        Fight = "HexMawStandard",
        Phase = "HexMawRunning",
        PhaseAttribute = "LeverPhase"
    },
    ["The Stormslinger"] = {
        Fight = "StormslingerStandard",
        Phase = "StormslingerUltimate",
        PhaseEnemyAttribute = "Stormcalled"
    },
    ["The Knell"] = {
        Fight = "KnellBoss",
        Phase = "KnellBossCracked",
        PhaseEnemyAttribute = "KnellCracked"
    }
};

local function bossTheme() -- Line: 203
    -- upvalues: u22 (copy)
    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in Enemies and Enemies:GetChildren() or {} do
        local v23 = u22[v:GetAttribute("Name") or v.Name];

        if v23 and not v:GetAttribute("Dead") then
            return v23, v;
        end;
    end;

    return nil;
end;

function u3.PhaseMusic(p24) -- Line: 214
    -- upvalues: bossTheme (copy)
    local v25, v26 = bossTheme();

    if not (v25 and v25.Phase) then
        return nil;
    end;

    if v25.PhaseEnemyAttribute and v26:GetAttribute(v25.PhaseEnemyAttribute) then
        return v25.Phase;
    end;

    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    if v25.PhaseAttribute and (GameFolder and GameFolder:GetAttribute(v25.PhaseAttribute)) then
        return v25.Phase;
    end;

    return nil;
end;

function u3.UndercoilMusic(p27) -- Line: 229
    -- upvalues: undercoilBoss (copy)
    local v28 = undercoilBoss();

    return v28 and (v28:GetAttribute("Swallowed") and "UndercoilInside" or (v28:GetAttribute("CrownRun") and "UndercoilOutside" or (v28:GetAttribute("OnCrown") and "UndercoilCrown" or "UndercoilPhase1"))) or nil;
end;

function u3.CombatMusic(p29) -- Line: 244
    -- upvalues: bossTheme (copy), BestiaryData (copy)
    local v30 = p29:ZoneMusic();
    local v31 = tonumber(game.ReplicatedStorage:GetAttribute("CombatMusicOverride"));

    if v31 then
        local Ambience = require(game.ReplicatedStorage.Data.Ambience);
        local v32 = "CombatOverride" .. v31;

        if not Ambience.Music[v32] then
            local v33 = Ambience.Music[v30.Combat];
            Ambience.Music[v32] = {
                Sound = {
                    SoundId = "rbxassetid://" .. v31,
                    Volume = v33 and v33.Sound.Volume or 0.5
                }
            };
        end;

        return v32;
    end;

    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder and GameFolder:GetAttribute("MusicHold") then
        return "Hold";
    end;

    local v34 = p29:UndercoilMusic();

    if v34 then
        return v34;
    end;

    local v35 = bossTheme();

    if v35 then
        return p29:PhaseMusic() or v35.Fight;
    end;

    local v36;

    if GameFolder then
        v36 = GameFolder:GetAttribute("EncounterMusic");
    else
        v36 = GameFolder;
    end;

    if type(v36) == "string" then
        return v36;
    end;

    if GameFolder and GameFolder:GetAttribute("BossFight") then
        return v30.Boss;
    end;

    local Enemies = workspace:FindFirstChild("Enemies");

    if Enemies then
        for _, child in Enemies:GetChildren() do
            local v37 = BestiaryData.Get(child:GetAttribute("Name") or child.Name);

            if v37 and v37.Boss then
                return v30.Boss;
            end;
        end;
    end;

    return v30.Combat;
end;

function u3.WatchBossMusic(u38) -- Line: 288
    -- upvalues: AmbienceHandler (copy)
    task.spawn(function() -- Line: 289
        -- upvalues: u38 (copy), AmbienceHandler (ref)
        local Enemies = workspace:WaitForChild("Enemies");

        local function check() -- Line: 291
            -- upvalues: u38 (ref), AmbienceHandler (ref)
            if u38.State ~= "Game" then
                return;
            end;

            local v39 = u38:CombatMusic();

            if v39 ~= u38:ZoneMusic().Combat and not AmbienceHandler.ActiveMusic[v39] then
                AmbienceHandler:SetMusic(v39);
            end;
        end;

        local GameFolder = game.ReplicatedStorage:WaitForChild("GameFolder");
        game.ReplicatedStorage:GetAttributeChangedSignal("CombatMusicOverride"):Connect(function() -- Line: 299
            -- upvalues: u38 (ref), AmbienceHandler (ref)
            if u38.State == "Game" then
                AmbienceHandler:SetMusic(u38:CombatMusic());
            end;
        end);
        GameFolder:GetAttributeChangedSignal("BossFight"):Connect(function() -- Line: 304
            -- upvalues: check (copy)
            task.defer(check);
        end);
        GameFolder:GetAttributeChangedSignal("MusicHold"):Connect(function() -- Line: 307
            -- upvalues: u38 (ref), AmbienceHandler (ref)
            task.defer(function() -- Line: 308
                -- upvalues: u38 (ref), AmbienceHandler (ref)
                if u38.State == "Game" then
                    AmbienceHandler:SetMusic(u38:CombatMusic());
                end;
            end);
        end);

        local function watchPhases(p40) -- Line: 314
            -- upvalues: check (copy)
            for _, v in { "Swallowed", "CrownRun", "OnCrown", "Stormcalled", "KnellCracked" } do
                p40:GetAttributeChangedSignal(v):Connect(function() -- Line: 316
                    -- upvalues: check (ref)
                    task.defer(check);
                end);
            end;
        end;

        for _, child in Enemies:GetChildren() do
            watchPhases(child);
        end;

        Enemies.ChildAdded:Connect(function(p41) -- Line: 324
            -- upvalues: check (copy), watchPhases (copy)
            task.defer(check);
            watchPhases(p41);

            if not p41:GetAttribute("Name") then
                p41:GetAttributeChangedSignal("Name"):Once(check);
            end;
        end);
    end);
end;

function u3.AddToStateQueue(u42, p43) -- Line: 334
    table.insert(u42.StateQueue, p43);

    if #u42.StateQueue == 1 then
        task.spawn(function() -- Line: 338
            -- upvalues: u42 (copy)
            u42:SetState();
        end);
    end;
end;

function u3.CleanUpQueue(u44, p45) -- Line: 344
    if not p45 then
        return;
    end;

    local table_find_ret = table.find(u44.StateQueue, p45);

    if table_find_ret then
        table.remove(u44.StateQueue, table_find_ret);
        task.wait();
        task.spawn(function() -- Line: 354
            -- upvalues: u44 (copy)
            u44:SetState();
        end);
    end;
end;

function u3.SetState(u46) -- Line: 360
    -- upvalues: LocalPlayer (copy), FreeLook (copy), AmbienceHandler (copy)
    local u47 = u46.StateQueue[1];

    if u47 then
        local State = u46.State;

        if u47 == State then
            u46:CleanUpQueue(u47);

            return;
        end;

        task.spawn(function() -- Line: 366
            -- upvalues: u46 (copy)
            u46.UIHandler:UpdateUI();
        end);

        if State == "Gather" and u46.CaveZoom then
            LocalPlayer.CameraMaxZoomDistance = u46.CaveZoom;
            u46.CaveZoom = nil;
        end;

        if State == "Gather" and u46.WatchingAlly then
            u46:StopWatch();
        end;

        if State == "Gather" then
            FreeLook.Allow(false);
        end;

        local success, result = pcall(function() -- Line: 382
            -- upvalues: u47 (copy), AmbienceHandler (ref), u46 (copy), FreeLook (ref), LocalPlayer (ref), State (copy)
            if u47 == "Game" then
                AmbienceHandler:SetMusic(u46:CombatMusic());
                u46:LockControls(true);
                u46.Nudge = {
                    Yaw = 0,
                    Zoom = -0.15
                };
                local v48 = u46:WaitForStage(5);
                local CameraPart = workspace.Map:WaitForChild("CameraPart", 10);
                u46.StageCamera = u46:GetStageCamera() or (CameraPart and CameraPart.CFrame or nil);

                if u46.StageCamera then
                    u46:SetCamera(u46.StageCamera);
                end;

                if not (v48 and u46.StageCamera) then
                    u46:RefreshWhenStageReady(15);
                end;

                u46.UIHandler:HandleTransitionFade(true);
                u46.UIHandler:TransitionTo("Game");
                u46.UIHandler:HandleTransitionFade(false);

                return;
            end;

            if u47 == "Camp" then
                AmbienceHandler:SetMusic(u46:ZoneMusic().Camp);
                u46:LockControls(false);
                u46:SetCamera();
                u46.UIHandler:HandleTransitionFade(true);
                u46.UIHandler:TransitionTo("Camp");
                u46.UIHandler:HandleTransitionFade(false);

                return;
            end;

            if u47 == "Regroup" then
                AmbienceHandler:SetMusic(u46:ZoneMusic().Camp);
                u46:LockControls(false);
                u46:SetCamera();
                u46.UIHandler:HandleTransitionFade(true);
                u46.UIHandler:TransitionTo("Regroup");
                u46.UIHandler:HandleTransitionFade(false);

                return;
            end;

            if u47 ~= "Gather" then
                if u47 == "Voting" then
                    AmbienceHandler:SetMusic("ForestVoteTransition");
                    u46.UIHandler:HandleTransitionFade(true);
                    u46.UIHandler:TransitionTo("Voting");
                    u46.UIHandler:HandleTransitionFade(false);

                    return;
                end;

                if u47 ~= "Event" then
                    if u47 == "Loading" and (State ~= "Voting" or not u46.UIHandler:PlayVoteToTravel()) then
                        u46.UIHandler:HandleTransitionFade(true);
                        u46.UIHandler:TransitionTo("Loading");
                        u46.UIHandler:HandleTransitionFade(false);
                    end;

                    return;
                end;

                AmbienceHandler:SetMusic("ForestVoteTransition");
                u46:LockControls(true);
                u46.UIHandler:HandleTransitionFade(true);
                u46.UIHandler.EventScene:Enter();
                u46.UIHandler:TransitionTo("Event");
                u46.UIHandler:HandleTransitionFade(false);

                return;
            end;

            AmbienceHandler:SetMusic(u46:GatherMusic());
            u46:LockControls(false);
            u46:SetCamera();
            FreeLook.Allow(true);
            u46.CaveZoom = u46.CaveZoom or LocalPlayer.CameraMaxZoomDistance;
            LocalPlayer.CameraMaxZoomDistance = math.min(u46.CaveZoom, 18);
            task.wait();
            local v49 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");

            if v49 then
                workspace.CurrentCamera.CFrame = CFrame.lookAt(v49.Position - v49.CFrame.LookVector * 12 + Vector3.new(0, 5, 0), v49.Position + Vector3.new(0, 1.5, 0));
            end;

            if LocalPlayer.Character and LocalPlayer.Character:GetAttribute("Fallen") == true then
                u46:WatchAlly();
            end;

            u46.UIHandler:HandleTransitionFade(true);
            u46.UIHandler:TransitionTo("Gather");
            u46.UIHandler:HandleTransitionFade(false);
        end);

        if not success then
            warn("[State] " .. tostring(u47) .. ": " .. tostring(result));
        end;

        u46.State = u47;
        LocalPlayer:SetAttribute("MoveState", u47);
        u46:ShowOwnCharacter();

        if not LocalPlayer:GetAttribute("UIReady") then
            LocalPlayer:SetAttribute("UIReady", true);
        end;

        pcall(u46.UIHandler.UpdateUI, u46.UIHandler);
        pcall(u46.UIHandler.UpdatePlayerStats, u46.UIHandler);

        if u47 == "Game" then
            u46:RefreshWhenStageReady(10);
            task.delay(1, function() -- Line: 473
                -- upvalues: u46 (copy)
                u46.PlayerRequest:FireServer("SetVote", 1);
            end);
        end;

        u46:CleanUpQueue(u47);
    end;
end;

function u3.Rejoined(p50) -- Line: 484
    p50.Waiting = false;
end;

function u3.ShowOwnCharacter(p51) -- Line: 488
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    for _, descendant in Character:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 0;
        end;
    end;
end;

function u3.PlayerLoaded(p52) -- Line: 498
    -- upvalues: script_UIHandler (copy), LocalPlayer (copy)
    if not p52.Loaded then
        p52.Loaded = true;
        p52.UIHandler = script_UIHandler.new();
        p52:BindFreeLook();
        p52.PlayerRequest:FireServer("PlayerLoaded");
        require(LocalPlayer.PlayerScripts.PlayerModule):GetControls():Disable();
        p52:HandleMouseHover();
    end;
end;

function u3.BindFreeLook(p53) -- Line: 515
    -- upvalues: FreeLook (copy), script_UIHandler (copy)
    FreeLook.Watch();
    FreeLook.WrapMenus(script_UIHandler);
    local v54 = { script.Parent:FindFirstChild("InventoryHandler") };
    local u55 = {
        InventoryHandler = { "Toggle" },
        Settings = { "Toggle" }
    };

    for _, child in script.UIHandler:GetChildren() do
        if child:IsA("ModuleScript") then
            table.insert(v54, child);
        end;
    end;

    for _, v in v54 do
        task.spawn(function() -- Line: 526
            -- upvalues: v (copy), FreeLook (ref), u55 (copy)
            local success, result = pcall(require, v);

            if success then
                FreeLook.WrapMenus(result, u55[v.Name]);
            end;
        end);
    end;
end;

function u3.UpdateClientData(p56, p57, p58, p59, ...) -- Line: 535
    if p56[p57] then
        p56[p57] = p58;
    end;

    if p59 then
        local InventoryHandler = require(script.Parent.InventoryHandler);

        if p56.UIHandler[p59] then
            p56.UIHandler[p59](p56.UIHandler, ...);

            return;
        end;

        if p56[p59] then
            p56[p59](p56, ...);

            return;
        end;

        if InventoryHandler[p59] then
            InventoryHandler[p59](InventoryHandler, ...);
        end;
    end;
end;

function u3.LockControls(p60, p61) -- Line: 553
    -- upvalues: LocalPlayer (copy)
    local Controls = require(LocalPlayer.PlayerScripts.PlayerModule):GetControls();

    if p61 then
        Controls:Disable();

        return;
    end;

    Controls:Enable();
end;

function u3.WatchTargets(p62) -- Line: 562
    -- upvalues: LocalPlayer (copy)
    local Players2 = workspace:FindFirstChild("Players");
    local v63 = {};

    for _, v in ipairs(Players2 and Players2:GetChildren() or {}) do
        local v64 = v:FindFirstChildOfClass("Humanoid");
        local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

        if v ~= LocalPlayer.Character and (v64 and (HumanoidRootPart and (v:GetAttribute("Fallen") ~= true and (v:GetAttribute("Thrown") == nil and (v:GetAttribute("MercAway") ~= true and HumanoidRootPart.Position.Y > -400))))) then
            table.insert(v63, v);
        end;
    end;

    table.sort(v63, function(p65, p66) -- Line: 572
        return p65.Name < p66.Name;
    end);

    return v63;
end;

function u3.WatchAlly(p67, p68) -- Line: 578
    local v69 = p67:WatchTargets();
    p67.WatchingAlly = true;

    if #v69 == 0 then
        p67.WatchedModel = nil;
        p67:WatchBand(nil, 0);

        return false;
    end;

    local table_find_ret = table.find(v69, p67.WatchedModel);

    if table_find_ret then
        if p68 then
            table_find_ret = (table_find_ret - 1 + p68) % #v69 + 1;
        end;
    else
        table_find_ret = 1;
    end;

    local v70 = v69[table_find_ret];
    p67.WatchedModel = v70;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
        workspace_CurrentCamera.CameraSubject = v70:FindFirstChildOfClass("Humanoid");
    end;

    if p68 and p67.WatchFx then
        p67.WatchFx:Play("Tick");
    end;

    p67:WatchBand(v70, #v69);

    return true;
end;

function u3.WatchBand(u71, p72, p73) -- Line: 606
    -- upvalues: LocalPlayer (copy), Players (copy)
    local v74 = u71.UIHandler and u71.UIHandler.MainUI and u71.UIHandler.MainUI:FindFirstChild("UI");
    local v75;

    if v74 then
        v75 = v74:FindFirstChild("Spectate");
    else
        v75 = v74;
    end;

    if not v75 or LocalPlayer:GetAttribute("Spectator") == true then
        return;
    end;

    local Band = v75.Stage.Band;

    if not u71.WatchBandReady then
        u71.WatchBandReady = true;
        local Voting = v74:FindFirstChild("Voting");

        if Voting then
            Voting = Voting:FindFirstChild("ButtonSounds");
        end;

        local success, result = pcall(require, script.UIHandler.ButtonFX);

        if success and Voting then
            u71.WatchFx = result.new(Voting);
        end;

        for _, v in { "Prev", "Next" } do
            local v76 = Band.Follow[v];

            if u71.WatchFx then
                u71.WatchFx:Attach(v76, {
                    Scale = 1.08,
                    Press = 0.92,
                    Frames = { v76.Frame }
                });
            end;

            v76.Activated:Connect(function() -- Line: 624
                -- upvalues: u71 (copy), LocalPlayer (ref), v (copy)
                if u71.WatchingAlly and LocalPlayer:GetAttribute("Spectator") ~= true then
                    u71:WatchAlly(v == "Next" and 1 or -1);
                end;
            end);
        end;
    end;

    if p72 == false then
        v75.Visible = false;

        return;
    end;

    v75.Visible = true;
    Band.Leave.Visible = false;
    Band.Eyebrow.Text.Text = "FALLEN · WATCHING";
    Band.Host.Text = "You have fallen";
    Band.Follow.Caption.Text = "WATCHING";
    local v77;

    if p72 then
        v77 = Players:GetPlayerFromCharacter(p72);
    else
        v77 = p72;
    end;

    Band.Follow.Who.Text = v77 and v77.DisplayName or (p72 and p72.Name or "Nobody here");
    local v78 = (p73 or 0) <= 1;

    for _, v in { "Prev", "Next" } do
        Band.Follow[v]:SetAttribute("Disabled", v78 or nil);
        Band.Follow[v].Label.TextTransparency = v78 and 0.6 or 0;
    end;
end;

function u3.StopWatch(p79) -- Line: 649
    -- upvalues: ContextActionService (copy), LocalPlayer (copy)
    if not p79.WatchingAlly then
        return;
    end;

    p79.WatchingAlly = nil;
    p79.WatchedModel = nil;
    ContextActionService:UnbindAction("FallenWatchCycle");
    p79:WatchBand(false);
    local WatchCameraWas = p79.WatchCameraWas;
    p79.WatchCameraWas = nil;

    if WatchCameraWas then
        LocalPlayer.CameraMinZoomDistance = WatchCameraWas.Min;

        if p79.State == "Gather" and LocalPlayer.CameraMode == Enum.CameraMode.Classic then
            LocalPlayer.CameraMode = WatchCameraWas.Mode;
        end;
    end;

    local v80 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

    if v80 then
        workspace.CurrentCamera.CameraSubject = v80;
    end;
end;

function u3.WatchFallen(u81) -- Line: 671
    -- upvalues: LocalPlayer (copy), ContextActionService (copy)
    local GameFolder = game.ReplicatedStorage:WaitForChild("GameFolder");
    task.spawn(function() -- Line: 673
        -- upvalues: LocalPlayer (ref), u81 (copy), GameFolder (copy), ContextActionService (ref)
        while true do
            task.wait(0.4);
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:GetAttribute("Fallen") == true and true or Character:GetAttribute("Thrown") ~= nil;
            end;

            local v82 = u81.UIHandler and u81.UIHandler.MainUI;
            local v83 = v82 and v82:FindFirstChild("UI") and v82.UI:FindFirstChild("RunEnd");

            if Character then
                if LocalPlayer:GetAttribute("Spectator") == true or u81.State ~= "Gather" and GameFolder:GetAttribute("LeverPhase") ~= true or #u81:WatchTargets() <= 0 then
                    Character = false;
                else
                    if v83 then
                        v83 = v83.Visible;
                    end;

                    Character = not v83;
                end;
            end;

            if Character then
                if not u81.WatchingAlly then
                    u81.WatchCameraWas = {
                        Mode = LocalPlayer.CameraMode,
                        Min = LocalPlayer.CameraMinZoomDistance
                    };

                    if LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
                        LocalPlayer.CameraMode = Enum.CameraMode.Classic;
                    end;

                    LocalPlayer.CameraMinZoomDistance = math.max(LocalPlayer.CameraMinZoomDistance, 12);
                    ContextActionService:BindAction("FallenWatchCycle", function(p84, p85, p86) -- Line: 691
                        -- upvalues: u81 (ref)
                        if p85 ~= Enum.UserInputState.Begin then
                            return Enum.ContextActionResult.Pass;
                        end;

                        u81:WatchAlly((p86.KeyCode == Enum.KeyCode.E or p86.KeyCode == Enum.KeyCode.ButtonR1) and 1 or -1);

                        return Enum.ContextActionResult.Sink;
                    end, false, Enum.KeyCode.Q, Enum.KeyCode.E, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1);
                    u81:WatchAlly();
                end;

                local WatchedModel = u81.WatchedModel;
                local v87 = WatchedModel and WatchedModel.Parent and WatchedModel:FindFirstChildOfClass("Humanoid");

                if v87 and table.find(u81:WatchTargets(), WatchedModel) then
                    local workspace_CurrentCamera = workspace.CurrentCamera;

                    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and workspace_CurrentCamera.CameraSubject ~= v87 then
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                        workspace_CurrentCamera.CameraSubject = v87;
                    end;
                else
                    u81:WatchAlly();
                end;
            elseif u81.WatchingAlly then
                u81:StopWatch();
            end;
        end;
    end);
end;

function u3.SetCamera(p88, p89) -- Line: 718
    if not p89 then
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;

        return;
    end;

    workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    workspace.CurrentCamera.CFrame = p89;
end;

function u3.BossBarFloor(p90, p91) -- Line: 727
    -- upvalues: BestiaryData (copy), LocalPlayer (copy)
    local Enemies = workspace:FindFirstChild("Enemies");
    local v92 = false;

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        local v93 = BestiaryData.Mobs and BestiaryData.Mobs[v:GetAttribute("Name") or ""];

        if v93 and v93.Boss == true then
            v92 = true;
            break;
        end;
    end;

    if not v92 or p91.Y <= 0 then
        return nil;
    end;

    local MainUI = LocalPlayer.PlayerGui:FindFirstChild("MainUI");

    if MainUI then
        MainUI = MainUI:FindFirstChild("BossBar", true);
    end;

    if MainUI and (MainUI:IsA("GuiObject") and MainUI.AbsoluteSize.Y > 0) then
        return 1 - 2 * (MainUI.AbsolutePosition.Y + game:GetService("GuiService"):GetGuiInset().Y) / p91.Y + 0.04;
    end;

    return nil;
end;

function u3.GetStageCamera(p94, p95) -- Line: 749
    -- upvalues: Staging (copy)
    local CameraPart = workspace.Map:FindFirstChild("CameraPart");

    if not CameraPart then
        return nil;
    end;

    local v96 = {};

    for _, v in ipairs(p95 or {}) do
        if v.Parent and v.PrimaryPart then
            table.insert(v96, v);
        end;
    end;

    for _, child in ipairs(workspace.Map:GetChildren()) do
        for _, child2 in ipairs(child:GetChildren()) do
            if child2:IsA("Model") and (child2.PrimaryPart and child2:GetAttribute("StageFrame")) then
                table.insert(v96, child2);
            end;
        end;
    end;

    local v97 = {};

    for _, v in ipairs({ "Enemies", "Players", "Allies" }) do
        local v98 = workspace:FindFirstChild(v);

        for _, v2 in ipairs(v98 and v98:GetChildren() or {}) do
            if p94:IsStagedFighter(v2) then
                table.insert(v97, v2);
            end;
        end;
    end;

    for _, v in ipairs(p94:NearStage(CameraPart, v97)) do
        table.insert(v96, v);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v99 = Staging.LiftFrame(p94.StageLift, workspace_CurrentCamera.FieldOfView);
    local v100 = p94:BossBarFloor(ViewportSize);

    if v100 and v99.Bottom < v100 then
        v99 = table.clone(v99);
        v99.Bottom = math.min(v100, v99.Top - 0.3);
    end;

    local Camera = Staging.Camera;
    local FieldOfView = workspace_CurrentCamera.FieldOfView;
    local v101 = ViewportSize.X / math.max(ViewportSize.Y, 1);
    local success, result = pcall(Camera, CameraPart, v96, FieldOfView, v101, v99);

    if not (success and result) then
        return nil;
    end;

    local Attribute = CameraPart:GetAttribute("StagePan");

    if typeof(Attribute) == "number" then
        result = result * CFrame.new(Attribute, 0, 0);
    end;

    p94.StageZoomIn = p94:StageZoomRoom(result, v96, workspace_CurrentCamera.FieldOfView, ViewportSize.X / math.max(ViewportSize.Y, 1), v99);

    return p94:UnderCeiling(p94:NudgeCamera(result));
end;

function u3.StageCentre(p102, p103, p104) -- Line: 799
    -- upvalues: Staging (copy)
    local v105 = Staging.ReferencePoints(p103);

    if #v105 > 0 then
        local v106 = Vector3.new(0, 0, 0);

        for _, v in ipairs(v105) do
            v106 = v106 + v;
        end;

        return v106 / #v105;
    end;

    local v107 = {};

    for _, v in ipairs(p104) do
        if v.Parent and v.Parent.Name == "Players" then
            local Position = v:GetAttribute("StageHome").Position;
            table.insert(v107, Position);
        end;
    end;

    if #v107 == 0 then
        return nil;
    end;

    local v108 = Vector3.new(0, 0, 0);

    for _, v in ipairs(v107) do
        v108 = v108 + v;
    end;

    return v108 / #v107;
end;

function u3.NearStage(p109, p110, p111) -- Line: 824
    local v112 = p109:StageCentre(p110, p111);

    if not v112 then
        return p111;
    end;

    local v113 = {};
    local v114 = {};

    for _, v in ipairs(p111) do
        local v115 = v:GetAttribute("StageHome").Position - v112;
        local Magnitude = Vector3.new(v115.X, 0, v115.Z).Magnitude;

        if Magnitude <= 200 and math.abs(v115.Y) <= 150 then
            table.insert(v113, v);
        else
            table.insert(v114, {
                Model = v,
                Across = Magnitude,
                Up = v115.Y
            });
        end;
    end;

    p109.StageWarned = p109.StageWarned or setmetatable({}, {
        __mode = "k"
    });

    for _, v in ipairs(v114) do
        if not p109.StageWarned[v.Model] then
            p109.StageWarned[v.Model] = true;
            local l_warn = warn;
            local string_format = string.format;
            local v116 = v.Model:GetAttribute("Name") or v.Model.Name;
            l_warn(string_format("[StageCamera] left %s (%s) out of the fight camera: home %.0f studs across, %.0f up from the stage", tostring(v116), v.Model.Parent and (v.Model.Parent.Name or "?") or "?", v.Across, v.Up));
        end;
    end;

    return v113;
end;

function u3.UnderCeiling(p117, p118) -- Line: 849
    -- upvalues: Staging (copy)
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("CameraPart");
    end;

    local v119;

    if Map then
        v119 = Map:GetAttribute("StageCeiling");
    else
        v119 = Map;
    end;

    if not p118 or typeof(v119) ~= "number" then
        return p118;
    end;

    local v120 = Map.Position.Y + v119;

    if p118.Position.Y <= v120 then
        return p118;
    end;

    local v121 = Staging.ReferencePoints(Map);
    local v122;

    if #v121 > 0 then
        local v123 = Vector3.new(0, 0, 0);

        for _, v in ipairs(v121) do
            v123 = v123 + v;
        end;

        local v124 = (v123 / #v121 - p118.Position):Dot(p118.LookVector);
        v122 = math.max(v124, 5);
    else
        v122 = 30;
    end;

    local v125 = p118.Position + p118.LookVector * v122;
    local v126 = v120 - v125.Y;

    if v126 <= 0 then
        return p118 - Vector3.new(0, p118.Position.Y - v120, 0);
    end;

    local Vector3_new_ret = Vector3.new(p118.Position.X - v125.X, 0, p118.Position.Z - v125.Z);

    if Vector3_new_ret.Magnitude < 0.001 then
        return p118 - Vector3.new(0, p118.Position.Y - v120, 0);
    end;

    local math_max_ret = math.max(v122 * v122 - v126 * v126, 1);
    local math_sqrt_ret = math.sqrt(math_max_ret);

    return CFrame.lookAt(v125 + Vector3_new_ret.Unit * math_sqrt_ret + Vector3.new(0, v126, 0), v125);
end;

function u3.EffectiveZoom(p127) -- Line: 882
    return math.max((p127.Nudge or {
        Yaw = 0,
        Zoom = -0.15
    }).Zoom, -(p127.StageZoomIn or 0));
end;

function u3.StageZoomRoom(u128, u129, p130, u131, u132, u133) -- Line: 887
    -- upvalues: Staging (copy)
    local u134 = Staging.FighterPoints(p130);

    if #u134 == 0 then
        return 0.15;
    end;

    local u135 = u128.Nudge and (u128.Nudge.Yaw or 0) or 0;

    local function fits(p136) -- Line: 894
        -- upvalues: Staging (ref), u128 (copy), u129 (copy), u135 (copy), u134 (copy), u131 (copy), u132 (copy), u133 (copy)
        return Staging.Inside(u128:NudgeCamera(u129, {
            Yaw = u135,
            Zoom = -p136
        }, true), u134, u131, u132, u133);
    end;

    if Staging.Inside(u128:NudgeCamera(u129, {
        Zoom = -0.15,
        Yaw = u135
    }, true), u134, u131, u132, u133) then
        return 0.15;
    end;

    local v137 = 0;
    local v138 = 0.15;

    for i = 1, 8 do
        local v139 = (v137 + v138) / 2;
        local v140;

        if Staging.Inside(u128:NudgeCamera(u129, {
            Yaw = u135,
            Zoom = -v139
        }, true), u134, u131, u132, u133) then
            v137 = v139;
            v140 = i;
        else
            v138 = v139;
            v140 = i;
        end;
    end;

    return v137;
end;

function u3.NudgeCamera(p141, p142, p143, p144) -- Line: 912
    -- upvalues: Staging (copy)
    local v145 = p143 or p141.Nudge;

    if not (p142 and v145) then
        return p142;
    end;

    local v146 = p144 and v145.Zoom or math.max(v145.Zoom, -(p141.StageZoomIn or 0));

    if v145.Yaw == 0 and v146 == 0 then
        return p142;
    end;

    local CameraPart = workspace.Map:FindFirstChild("CameraPart");
    local v147 = CameraPart and Staging.ReferencePoints(CameraPart) or {};
    local v148;

    if #v147 > 0 then
        local v149 = Vector3.new(0, 0, 0);

        for _, v in ipairs(v147) do
            v149 = v149 + v;
        end;

        local v150 = (v149 / #v147 - p142.Position):Dot(p142.LookVector);
        v148 = math.max(v150, 5);
    else
        v148 = 30;
    end;

    local v151 = p142.Position + p142.LookVector * v148;

    return CFrame.new(v151) * CFrame.Angles(0, math.rad(v145.Yaw), 0) * CFrame.new(-v151) * p142 * CFrame.new(0, 0, v146 * v148);
end;

function u3.SetStageNudge(p152, p153, p154) -- Line: 936
    -- upvalues: TweenService (copy), CameraHandler (copy)
    if p152.State ~= "Game" then
        return;
    end;

    p152.Nudge = p152.Nudge or {
        Yaw = 0,
        Zoom = -0.15
    };
    local math_clamp_ret = math.clamp(p153, -12, 12);
    local math_max_ret = math.max(-0.15, -(p152.StageZoomIn or 0.15));
    local math_clamp_ret2 = math.clamp(p154, math_max_ret, 0.25);

    if math.abs(math_clamp_ret - p152.Nudge.Yaw) < 0.001 and math.abs(math_clamp_ret2 - p152.Nudge.Zoom) < 0.0001 then
        return;
    end;

    if p152.StageHold then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local StageCamera = p152.StageCamera;
    local Nudge = p152.Nudge;
    p152.Nudge.Yaw = math_clamp_ret;
    Nudge.Zoom = math_clamp_ret2;
    local StageCamera2 = p152:GetStageCamera();

    if not StageCamera2 then
        return;
    end;

    p152.StageCamera = StageCamera2;
    local RefreshTween = p152.RefreshTween;

    if not (RefreshTween and (p152.StageTween == RefreshTween and RefreshTween.PlaybackState == Enum.PlaybackState.Playing)) then
        if StageCamera and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            workspace_CurrentCamera.CFrame = StageCamera2 * StageCamera:ToObjectSpace(CameraHandler:GetDesired(workspace_CurrentCamera));
        end;

        return;
    end;

    RefreshTween:Cancel();
    p152.RefreshTween = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        CFrame = StageCamera2
    });
    p152.StageTween = p152.RefreshTween;
    p152.RefreshTween:Play();
end;

function u3.BindStageNudge(u155) -- Line: 968
    -- upvalues: UserInputService (copy), RunService (copy)
    local Vector2_zero = Vector2.zero;
    local u156 = 0;
    local u157 = 0;
    local u158 = 0;
    local u159 = nil;
    UserInputService.InputBegan:Connect(function(p160) -- Line: 972
        -- upvalues: u159 (ref), UserInputService (ref)
        if p160.UserInputType == Enum.UserInputType.MouseButton2 then
            u159 = UserInputService:GetMouseLocation();
        end;
    end);

    local function nudge() -- Line: 977
        -- upvalues: u155 (copy)
        return {
            Yaw = (u155.Nudge or {
                Yaw = 0,
                Zoom = -0.15
            }).Yaw,
            Zoom = u155:EffectiveZoom()
        };
    end;

    UserInputService.InputChanged:Connect(function(p161, p162) -- Line: 981
        -- upvalues: u155 (copy), UserInputService (ref), u159 (ref), nudge (copy), Vector2_zero (ref)
        if u155.State ~= "Game" then
            return;
        end;

        if p161.UserInputType == Enum.UserInputType.MouseMovement then
            if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                u159 = nil;

                return;
            end;

            local MouseLocation = UserInputService:GetMouseLocation();
            local X = p161.Delta.X;

            if math.abs(X) < 0.001 and u159 then
                X = MouseLocation.X - u159.X;
            end;

            u159 = MouseLocation;

            if math.abs(X) > 0.001 then
                local v163 = nudge();
                u155:SetStageNudge(v163.Yaw - X * 0.12, v163.Zoom);
            end;
        elseif p161.UserInputType == Enum.UserInputType.MouseWheel then
            if not p162 then
                local v164 = nudge();
                u155:SetStageNudge(v164.Yaw, v164.Zoom - p161.Position.Z * 0.04);
            end;
        elseif p161.KeyCode == Enum.KeyCode.Thumbstick2 then
            Vector2_zero = Vector2.new(p161.Position.X, p161.Position.Y);
        end;
    end);
    UserInputService.InputEnded:Connect(function(p165) -- Line: 1009
        -- upvalues: Vector2_zero (ref)
        if p165.KeyCode == Enum.KeyCode.Thumbstick2 then
            Vector2_zero = Vector2.zero;
        end;
    end);
    RunService.Heartbeat:Connect(function(p166) -- Line: 1014
        -- upvalues: u155 (copy), Vector2_zero (ref), nudge (copy)
        if u155.State ~= "Game" or Vector2_zero.Magnitude < 0.2 then
            return;
        end;

        local v167 = nudge();
        local v168 = math.abs(Vector2_zero.X) >= 0.2 and Vector2_zero.X or 0;
        local v169 = math.abs(Vector2_zero.Y) >= 0.2 and Vector2_zero.Y or 0;
        u155:SetStageNudge(v167.Yaw - v168 * 40 * p166, v167.Zoom - v169 * 0.5 * p166);
    end);
    UserInputService.TouchPinch:Connect(function(p170, p171, p172, p173, p174) -- Line: 1023
        -- upvalues: u155 (copy), u156 (ref), nudge (copy)
        if u155.State ~= "Game" or p174 then
            return;
        end;

        if p173 == Enum.UserInputState.Begin then
            u156 = nudge().Zoom;

            return;
        end;

        if p173 == Enum.UserInputState.Change then
            u155:SetStageNudge(nudge().Yaw, u156 + (1 - p171) * 0.5);
        end;
    end);
    UserInputService.TouchPan:Connect(function(p175, p176, p177, p178, p179) -- Line: 1033
        -- upvalues: u158 (ref), u155 (copy), u157 (ref), nudge (copy)
        local v180 = #p175;
        local v181 = u158;
        u158 = p178 == Enum.UserInputState.End and 0 or v180;

        if u155.State ~= "Game" or (p179 or v180 < 2) then
            return;
        end;

        if p178 == Enum.UserInputState.Begin or v181 < 2 then
            u157 = nudge().Yaw + p176.X * 0.12;

            return;
        end;

        if p178 == Enum.UserInputState.Change then
            u155:SetStageNudge(u157 - p176.X * 0.12, nudge().Zoom);
        end;
    end);
end;

function u3.IsStagedFighter(p182, p183) -- Line: 1048
    if not (p183:IsA("Model") and (p183.PrimaryPart and p183:GetAttribute("Order") ~= nil)) then
        return false;
    end;

    if p183:GetAttribute("Dead") or ((p183:GetAttribute("Health") or 1) <= 0 or p183:GetAttribute("Offstage")) then
        return false;
    end;

    return typeof(p183:GetAttribute("StageHome")) == "CFrame";
end;

function u3.IsStageReady(p184) -- Line: 1058
    -- upvalues: LocalPlayer (copy)
    local CameraPart = workspace.Map:FindFirstChild("CameraPart");

    if not CameraPart then
        return false;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if not Character then
        return false;
    end;

    local LoadingBox = workspace:FindFirstChild("LoadingBox");

    if LoadingBox and (Character.Position - LoadingBox:GetPivot().Position).Magnitude < (Character.Position - CameraPart.Position).Magnitude then
        return false;
    end;

    local Enemies = workspace:FindFirstChild("Enemies");
    local v185 = {};

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        if p184:IsStagedFighter(v) then
            v185[v:GetAttribute("Order")] = true;
        end;
    end;

    local v186 = 0;

    for i in pairs(p184.Enemies or {}) do
        v186 = v186 + 1;

        if not v185[tonumber(i)] then
            return false;
        end;
    end;

    return v186 > 0 and true or next(v185) ~= nil;
end;

function u3.WaitForStage(p187, p188) -- Line: 1089
    local v189 = os.clock() + p188;

    while not p187:IsStageReady() do
        if v189 <= os.clock() then
            return false;
        end;

        task.wait(0.1);
    end;

    return true;
end;

function u3.RefreshWhenStageReady(u190, u191) -- Line: 1100
    u190.StageWaitToken = (u190.StageWaitToken or 0) + 1;
    local StageWaitToken = u190.StageWaitToken;
    task.spawn(function() -- Line: 1103
        -- upvalues: u190 (copy), u191 (copy), StageWaitToken (copy)
        u190:WaitForStage(u191);

        if u190.StageWaitToken == StageWaitToken then
            u190:RefreshStageCamera(0.8);
        end;
    end);
end;

function u3.SetStageHold(p192, p193) -- Line: 1111
    p192.StageHold = p193 or nil;

    if p193 and p192.StageTween then
        p192.StageTween:Cancel();
    end;
end;

function u3.RefreshStageCamera(p194, p195, p196) -- Line: 1118
    -- upvalues: TweenService (copy)
    if p194.State ~= "Game" or p194.StageHold then
        return;
    end;

    local StageCamera = p194:GetStageCamera(p196);

    if not StageCamera then
        return;
    end;

    p194.StageCamera = StageCamera;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable and ((workspace_CurrentCamera.CFrame.Position - StageCamera.Position).Magnitude < 0.2 and workspace_CurrentCamera.CFrame.LookVector:Dot(StageCamera.LookVector) > 0.9999) then
        return;
    end;

    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

    if p194.StageTween then
        p194.StageTween:Cancel();
    end;

    p194.StageTween = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(p195 or 1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        CFrame = StageCamera
    });
    p194.RefreshTween = p194.StageTween;
    p194.StageTween:Play();
end;

function u3.WatchStage(u197) -- Line: 1140
    local function watchMap(p198) -- Line: 1141
        -- upvalues: u197 (copy)
        if p198.Name ~= "Map" then
            return;
        end;

        p198.DescendantAdded:Connect(function(p199) -- Line: 1145
            -- upvalues: u197 (ref)
            if u197.State ~= "Game" or not (p199:IsA("Model") and p199:GetAttribute("StageFrame")) then
                return;
            end;

            task.delay(0.3, function() -- Line: 1149
                -- upvalues: u197 (ref)
                u197:RefreshStageCamera(1.2);
            end);
        end);
    end;

    for _, child in workspace:GetChildren() do
        if child.Name == "Map" then
            child.DescendantAdded:Connect(function(p200) -- Line: 1145
                -- upvalues: u197 (copy)
                if u197.State ~= "Game" or not (p200:IsA("Model") and p200:GetAttribute("StageFrame")) then
                    return;
                end;

                task.delay(0.3, function() -- Line: 1149
                    -- upvalues: u197 (ref)
                    u197:RefreshStageCamera(1.2);
                end);
            end);
        end;
    end;

    workspace.ChildAdded:Connect(watchMap);

    for _, v in { "Enemies", "Allies" } do
        task.spawn(function() -- Line: 1159
            -- upvalues: v (copy), u197 (copy)
            workspace:WaitForChild(v).ChildAdded:Connect(function() -- Line: 1161
                -- upvalues: u197 (ref)
                if u197.State ~= "Game" then
                    return;
                end;

                task.delay(0.9, function() -- Line: 1165
                    -- upvalues: u197 (ref)
                    u197:RefreshStageCamera(1.2);
                end);
            end);
        end);
    end;
end;

function u3.TweenRequest(p201, p202, p203) -- Line: 1173
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(p203.Time, p203.EasingStyle and Enum.EasingStyle[p203.EasingStyle] or Enum.EasingStyle.Linear, p203.EasingDirection and Enum.EasingDirection[p203.EasingDirection] or Enum.EasingDirection.In);
    TweenService:Create(p202[1], TweenInfo_new_ret, p202[2]):Play();
end;

function u3.ApplyBodyPosition(p204, p205, p206, p207, p208, p209, p210) -- Line: 1180
    if p205 and p207 then
        local BodyPosition = Instance.new("BodyPosition");
        BodyPosition.Parent = p205;
        BodyPosition.Position = p207;
        BodyPosition.MaxForce = p208 or Vector3.new(60000, 60000, 60000);
        BodyPosition.P = p209 or 10000;
        BodyPosition.D = p210 or 1250;

        if p206 then
            task.delay(p206, function() -- Line: 1190
                -- upvalues: BodyPosition (copy)
                if BodyPosition then
                    BodyPosition:Destroy();
                end;
            end);
        end;
    end;
end;

function u3.PlayerDied(p211, p212) -- Line: 1199
    -- upvalues: LocalPlayer (copy)
    if LocalPlayer.Name == p212 then
        local CameraPart = workspace.Map:FindFirstChild("CameraPart");

        if p211.StageCamera then
            p211:SetCamera(p211.StageCamera);

            return;
        end;

        if CameraPart then
            p211:SetCamera(CameraPart.CFrame);

            return;
        end;

        workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    end;
end;

function u3.PlayerRevived(p213) -- Line: 1213
    -- upvalues: LocalPlayer (copy)
    p213:StopWatch();
    local v214 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

    if v214 then
        v214.PlatformStand = false;
        local State = v214:GetState();

        if State == Enum.HumanoidStateType.Physics or State == Enum.HumanoidStateType.PlatformStanding then
            v214:ChangeState(Enum.HumanoidStateType.GettingUp);
        end;
    end;
end;

function u3.UnlockControls(p215) -- Line: 1225
    p215:LockControls(false);
end;

function u3.FighterFromPart(p216, p217) -- Line: 1229
    if p217 then
        p217 = p217:FindFirstAncestorWhichIsA("Model");
    end;

    while p217 do
        if p217:GetAttribute("Order") and (p217:FindFirstChildOfClass("Humanoid") or p217:GetAttribute("Objective")) and not p217:GetAttribute("Dead") then
            return p217;
        end;

        p217 = p217:FindFirstAncestorWhichIsA("Model");
    end;

    return nil;
end;

function u3.HandleMouseHover(u218) -- Line: 1240
    -- upvalues: Mouse (copy), LocalPlayer (copy), AmbienceHandler (copy), UserInputService (copy)
    local u219 = nil;
    local Highlight = Instance.new("Highlight");
    Highlight.OutlineColor = Color3.fromRGB(225, 225, 225);
    Highlight.FillTransparency = 0.9;
    Highlight.FillColor = Color3.fromRGB(131, 131, 131);
    Highlight.Parent = game.ReplicatedStorage;
    u218.SelectionHighlight = Highlight;

    local function setHover(p220) -- Line: 1248
        -- upvalues: u218 (copy)
        if u218.HoverFighter == p220 then
            return;
        end;

        u218.HoverFighter = p220;

        if u218.UIHandler and u218.UIHandler.SplashMarks then
            u218.UIHandler:RefreshTargetHighlights();
        end;
    end;

    local function fighterAt(p221) -- Line: 1255
        -- upvalues: u218 (copy)
        local v222 = workspace.CurrentCamera:ScreenPointToRay(p221.X, p221.Y);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        local v223 = {};

        for i = 1, 6 do
            RaycastParams_new_ret.FilterDescendantsInstances = v223;
            local v224 = workspace:Raycast(v222.Origin, v222.Direction * 1000, RaycastParams_new_ret);

            if not v224 then
                return nil;
            end;

            local v225 = u218:FighterFromPart(v224.Instance);

            if v225 then
                return v225;
            end;

            if v224.Instance.Transparency < 0.95 then
                return nil;
            end;

            table.insert(v223, v224.Instance);
            local _ = i;
        end;

        return nil;
    end;

    local function mouseFighter() -- Line: 1273
        -- upvalues: fighterAt (copy), Mouse (ref), u218 (copy)
        return fighterAt(Vector2.new(Mouse.X, Mouse.Y)) or u218:FighterFromPart(Mouse.Target);
    end;

    Mouse.Move:Connect(function() -- Line: 1277
        -- upvalues: u218 (copy), fighterAt (copy), Mouse (ref), u219 (ref), Highlight (copy)
        if not u218.MouseSelection then
            if u218.HoverFighter == nil then
                return;
            end;

            u218.HoverFighter = nil;

            if u218.UIHandler and u218.UIHandler.SplashMarks then
                u218.UIHandler:RefreshTargetHighlights();
            end;

            return;
        end;

        local v226 = fighterAt(Vector2.new(Mouse.X, Mouse.Y)) or u218:FighterFromPart(Mouse.Target);

        if v226 then
            if v226 ~= u219 and (u218.UIHandler and u218.UIHandler.PlayTargetHover) then
                u218.UIHandler:PlayTargetHover(v226);
            end;

            u219 = v226;
            Highlight.Adornee = u219;
        else
            u219 = nil;
            Highlight.Adornee = nil;
        end;

        local v227 = u219;

        if u218.HoverFighter == v227 then
            return;
        end;

        u218.HoverFighter = v227;

        if u218.UIHandler and u218.UIHandler.SplashMarks then
            u218.UIHandler:RefreshTargetHighlights();
        end;
    end);

    local function pickFighter(p228) -- Line: 1296
        -- upvalues: u219 (ref), u218 (copy), LocalPlayer (ref), AmbienceHandler (ref)
        u219 = p228;

        if not (u219 and u219:GetAttribute("Order")) then
            u218.UIHandler:TargetInfo(false);

            return;
        end;

        local v229 = {
            Target = u219.Name,
            Order = u219:GetAttribute("Order"),
            Type = u219:GetAttribute("Player") and "Player" or u219:GetAttribute("Enemy") and "Enemy"
        };
        local Attribute = game.ReplicatedStorage.GameFolder:GetAttribute("TurnPlayer");
        local v230 = u218.UIHandler:IsFriendlyModel(u219);
        local v231 = u218.UIHandler.SelectedTargetsAllies and u218.UIHandler:SelectedTargetsAllies();
        local v232;

        if LocalPlayer.Name == Attribute then
            v232 = true;
        else
            v232 = u218.UIHandler.CanQueue and u218.UIHandler:CanQueue();
        end;

        if not (v232 and (u218.UIHandler.Selected and u218.UIHandler.Selected.Selection)) or v230 ~= (v231 == true) then
            u218.UIHandler:TargetInfo(true, u219, v229);

            return;
        end;

        local UIHandler = u218.UIHandler;

        if v230 and (UIHandler.BlessVolley and UIHandler.BlessVolley:Active()) then
            AmbienceHandler:PlaySound("ButtonPress", true);
            UIHandler.BlessVolley:Add(v229.Order);

            return;
        end;

        local v233 = {
            User = "Player",
            SelectionType = u218.UIHandler.Selected.SelectionType,
            Selection = u218.UIHandler.Selected.Selection,
            Target = v229.Order
        };
        AmbienceHandler:PlaySound("ButtonPress", true);
        u218.UIHandler:SubmitSelection(v233);
    end;

    Mouse.Button1Down:Connect(function() -- Line: 1335
        -- upvalues: UserInputService (ref), u218 (copy), pickFighter (copy), u219 (ref), fighterAt (copy), Mouse (ref), Highlight (copy)
        if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
            return;
        end;

        if not u218.MouseSelection then
            pickFighter(u219);

            return;
        end;

        local v234 = fighterAt(Vector2.new(Mouse.X, Mouse.Y)) or u218:FighterFromPart(Mouse.Target);

        if v234 ~= u219 then
            Highlight.Adornee = v234;
        end;

        pickFighter(v234);
    end);
    local u235 = nil;
    local u236 = 0;
    UserInputService.InputBegan:Connect(function(p237, p238) -- Line: 1349
        -- upvalues: u235 (ref), u236 (ref)
        if p237.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        if p238 then
            u235 = nil;

            return;
        end;

        u235 = Vector2.new(p237.Position.X, p237.Position.Y);
        u236 = os.clock();
    end);
    UserInputService.InputEnded:Connect(function(p239) -- Line: 1358
        -- upvalues: u235 (ref), u236 (ref), u218 (copy), fighterAt (copy), Highlight (copy), u219 (ref), pickFighter (copy)
        if p239.UserInputType ~= Enum.UserInputType.Touch or not u235 then
            return;
        end;

        local Vector2_new_ret = Vector2.new(p239.Position.X, p239.Position.Y);
        local Magnitude = (Vector2_new_ret - u235).Magnitude;
        local v240 = os.clock() - u236;
        u235 = nil;

        if Magnitude > 14 or (v240 > 0.5 or not u218.MouseSelection) then
            return;
        end;

        local v241 = fighterAt(Vector2_new_ret);
        Highlight.Adornee = v241;

        if v241 and (v241 ~= u219 and (u218.UIHandler and u218.UIHandler.PlayTargetHover)) then
            u218.UIHandler:PlayTargetHover(v241);
        end;

        pickFighter(v241);
    end);
end;

function u3.GetMovementProfile(p242, p243) -- Line: 1374
    local MovementData = require(game.ReplicatedStorage.Data.MovementData);

    return MovementData[p243] or MovementData.Default;
end;

function u3.WaitForServerTime(p244, p245) -- Line: 1379
    local v246 = p245 - workspace:GetServerTimeNow();

    if v246 > 0 then
        task.wait(v246);
    end;
end;

function u3.BeginCharacterMove(p247, p248) -- Line: 1386
    local v249 = {};
    p247.MovementTokens[p248] = v249;
    local v250 = p247.MovementTweens[p248];

    if v250 then
        v250:Cancel();
        p247.MovementTweens[p248] = nil;
    end;

    return v249;
end;

function u3.EndCharacterMove(p251, p252, p253) -- Line: 1399
    if p251.MovementTokens[p252] == p253 then
        p251.MovementTokens[p252] = nil;
        p251.MovementTweens[p252] = nil;
    end;
end;

function u3.TweenCharacter(p254, p255, p256, p257, p258, p259, p260, p261) -- Line: 1406
    -- upvalues: TweenService (copy)
    local v262;

    if p255 then
        v262 = p255:FindFirstChild("HumanoidRootPart");
    else
        v262 = p255;
    end;

    if not v262 then
        return nil;
    end;

    p254:WaitForServerTime(p258);

    if p254.MovementTokens[p255] ~= p256 then
        return nil;
    end;

    local v263 = p258 + p259 - workspace:GetServerTimeNow();

    if v263 <= 0.02 then
        v262.CFrame = p257;

        return nil;
    end;

    local v264 = TweenService:Create(v262, TweenInfo.new(v263, p260, p261), {
        CFrame = p257
    });
    p254.MovementTweens[p255] = v264;
    v264:Play();

    return v264;
end;

function u3.WatchStealth(u265) -- Line: 1425
    task.spawn(function() -- Line: 1426
        -- upvalues: u265 (copy)
        for _, v in ipairs({ "Players", "Enemies" }) do
            local v266 = workspace:WaitForChild(v);

            for _, child in ipairs(v266:GetChildren()) do
                u265:WatchCharacterStealth(child);
            end;

            v266.ChildAdded:Connect(function(p267) -- Line: 1432
                -- upvalues: u265 (ref)
                u265:WatchCharacterStealth(p267);
            end);
        end;
    end);
end;

function u3.WatchCharacterStealth(u268, u269) -- Line: 1439
    if not u269:IsA("Model") or u268.StealthConnections[u269] then
        return;
    end;

    local function refresh() -- Line: 1442
        -- upvalues: u269 (copy), u268 (copy)
        u268:SetVisibilityLayer(u269, "Stealth", u269:GetAttribute("Stealthed") == true and 0.6 or 0, 1);
        u268:SetVisibilityLayer(u269, "Enshroud", u269:GetAttribute("Enshrouded") == true and 0.6 or 0, 1);
        u268:SetVisibilityLayer(u269, "MistStep", u269:GetAttribute("MistStep") == true and 1 or 0, 0.12);
    end;

    local u270 = {};
    local AttributeChangedSignal = u269:GetAttributeChangedSignal("Stealthed");
    table.insert(u270, AttributeChangedSignal:Connect(refresh));
    local AttributeChangedSignal2 = u269:GetAttributeChangedSignal("Enshrouded");
    table.insert(u270, AttributeChangedSignal2:Connect(refresh));
    local AttributeChangedSignal3 = u269:GetAttributeChangedSignal("MistStep");
    table.insert(u270, AttributeChangedSignal3:Connect(refresh));
    table.insert(u270, u269.AncestryChanged:Connect(function() -- Line: 1454
        -- upvalues: u269 (copy), u270 (copy), u268 (copy)
        if u269:IsDescendantOf(workspace) then
            return;
        end;

        for _, v in ipairs(u270) do
            v:Disconnect();
        end;

        u268.StealthConnections[u269] = nil;
        u268:ClearVisibility(u269);
    end));
    u268.StealthConnections[u269] = u270;

    if u269:GetAttribute("Stealthed") or u269:GetAttribute("Enshrouded") then
        refresh();
    end;
end;

function u3.ApplyVisibility(p271, p272, p273) -- Line: 1469
    if not (p273:IsA("BasePart") or p273:IsA("Decal")) then
        return;
    end;

    local v274 = p272.Base[p273];

    if v274 == nil then
        v274 = p273.Transparency;
        p272.Base[p273] = v274;
    end;

    p273.Transparency = 1 - (1 - v274) * p272.Visibility;
end;

function u3.SetVisibilityLayer(u275, u276, p277, p278, p279) -- Line: 1480
    -- upvalues: RunService (copy)
    local u280 = u275.VisibilityStates[u276];

    if not u280 then
        if p278 <= 0 then
            return;
        end;

        u280 = {
            Visibility = 1,
            Layers = {},
            Base = {}
        };
        u280.AddedConnection = u276.DescendantAdded:Connect(function(p281) -- Line: 1485
            -- upvalues: u275 (copy), u280 (ref)
            u275:ApplyVisibility(u280, p281);
        end);
        u275.VisibilityStates[u276] = u280;
    end;

    local v282 = u280.Layers[p277] or {
        Value = 0
    };
    v282.From = v282.Value;
    v282.Target = p278;
    v282.StartTime = os.clock();
    v282.Duration = math.max(p279 or 0, 0);
    u280.Layers[p277] = v282;

    if not u280.Connection then
        u280.Connection = RunService.RenderStepped:Connect(function() -- Line: 1499
            -- upvalues: u275 (copy), u276 (copy), u280 (ref)
            u275:StepVisibility(u276, u280);
        end);
    end;

    u275:StepVisibility(u276, u280);
end;

function u3.StepVisibility(p283, p284, p285) -- Line: 1506
    -- upvalues: TweenService (copy)
    local os_clock_ret = os.clock();
    local v286 = 1;
    local v287 = false;

    for i, v in pairs(p285.Layers) do
        local v288 = v.Duration > 0 and (math.clamp((os_clock_ret - v.StartTime) / v.Duration, 0, 1) or 1) or 1;
        v.Value = v.From + (v.Target - v.From) * TweenService:GetValue(v288, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        v286 = v286 * (1 - v.Value);

        if v288 < 1 then
            v287 = true;
        elseif v.Target <= 0 then
            p285.Layers[i] = nil;
        end;
    end;

    p285.Visibility = v286;

    for _, descendant in ipairs(p284:GetDescendants()) do
        p283:ApplyVisibility(p285, descendant);
    end;

    if not v287 then
        if p285.Connection then
            p285.Connection:Disconnect();
            p285.Connection = nil;
        end;

        if next(p285.Layers) == nil then
            p283:ClearVisibility(p284);
        end;
    end;
end;

function u3.ClearVisibility(p289, p290) -- Line: 1538
    local v291 = p289.VisibilityStates[p290];

    if not v291 then
        return;
    end;

    if v291.Connection then
        v291.Connection:Disconnect();
    end;

    if v291.AddedConnection then
        v291.AddedConnection:Disconnect();
    end;

    p289.VisibilityStates[p290] = nil;
end;

function u3.MovementForward(p292, p293, p294, p295, p296) -- Line: 1551
    -- upvalues: GameSpeed (copy)
    if not p293 then
        return;
    end;

    local MovementProfile = p292:GetMovementProfile(p295);
    local v297 = p292:BeginCharacterMove(p293);
    local v298 = p292:TweenCharacter(p293, v297, p294, p296, GameSpeed.Time(MovementProfile.ForwardTweenTime or 0.35), Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);

    if v298 then
        v298.Completed:Wait();
    end;

    p292:EndCharacterMove(p293, v297);
end;

function u3.MovementBack(p299, p300, p301, p302, p303) -- Line: 1563
    -- upvalues: GameSpeed (copy)
    if not p300 then
        return;
    end;

    local MovementProfile = p299:GetMovementProfile(p302);
    local v304 = p299:BeginCharacterMove(p300);
    local v305 = p299:TweenCharacter(p300, v304, p301, p303, GameSpeed.Time(MovementProfile.BackTweenTime or 0.4245), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

    if v305 then
        v305.Completed:Wait();
    end;

    p299:EndCharacterMove(p300, v304);
end;

function u3.MovementBackstab(p306, p307, p308, p309, p310, p311) -- Line: 1575
    -- upvalues: GameSpeed (copy)
    local v312;

    if p307 then
        v312 = p307:FindFirstChild("HumanoidRootPart");
    else
        v312 = p307;
    end;

    if not v312 then
        return;
    end;

    local MovementProfile = p306:GetMovementProfile(p310);
    local v313 = GameSpeed.Time(MovementProfile.DashTime or 0.18);
    local v314 = GameSpeed.Time(MovementProfile.VanishTime or 0.25);
    local v315 = GameSpeed.Time(MovementProfile.ReappearTime or 0.08);
    local v316 = p306:BeginCharacterMove(p307);
    p306:WaitForServerTime(p311);
    p306:SetVisibilityLayer(p307, "Vanish", 1, v313);
    p306:TweenCharacter(p307, v316, p308, p311, v313, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    p306:WaitForServerTime(p311 + v313 + v314);

    if p306.MovementTokens[p307] == v316 then
        local v317 = p306.MovementTweens[p307];

        if v317 then
            v317:Cancel();
        end;

        v312.CFrame = p309;
    end;

    p306:SetVisibilityLayer(p307, "Vanish", 0, v315);
    p306:EndCharacterMove(p307, v316);
end;

function u3.MovementBackstabReturn(p318, p319, p320, p321, p322) -- Line: 1602
    -- upvalues: GameSpeed (copy)
    local v323;

    if p319 then
        v323 = p319:FindFirstChild("HumanoidRootPart");
    else
        v323 = p319;
    end;

    if not v323 then
        return;
    end;

    local MovementProfile = p318:GetMovementProfile(p321);
    local v324 = GameSpeed.Time(MovementProfile.ReturnFadeTime or 0.15);
    local v325 = GameSpeed.Time(MovementProfile.ReturnVanishTime or 0.15);
    local v326 = GameSpeed.Time(MovementProfile.ReappearTime or 0.08);
    local v327 = p318:BeginCharacterMove(p319);
    p318:WaitForServerTime(p322);
    p318:SetVisibilityLayer(p319, "Vanish", 1, v324);
    p318:WaitForServerTime(p322 + v324 + v325);

    if p318.MovementTokens[p319] == v327 then
        v323.CFrame = p320;
    end;

    p318:SetVisibilityLayer(p319, "Vanish", 0, v326);
    p318:EndCharacterMove(p319, v327);
end;

function u3.MovementArc(u328, u329, p330, u331, u332, u333, u334) -- Line: 1624
    -- upvalues: RunService (copy)
    local u335;

    if u329 then
        u335 = u329:FindFirstChild("HumanoidRootPart");
    else
        u335 = u329;
    end;

    if not u335 then
        return;
    end;

    local u336 = u328:BeginCharacterMove(u329);
    u328:WaitForServerTime(u334);

    if u328.MovementTokens[u329] ~= u336 then
        return;
    end;

    local Position = p330.Position;
    local Position2 = u331.Position;
    local Rotation = p330.Rotation;
    local Rotation2 = u331.Rotation;
    local u337 = nil;
    u337 = RunService.Heartbeat:Connect(function() -- Line: 1637
        -- upvalues: u328 (copy), u329 (copy), u336 (copy), u335 (copy), u337 (ref), u333 (copy), u334 (copy), Position (copy), Position2 (copy), u332 (copy), Rotation (copy), Rotation2 (copy), u331 (copy)
        if u328.MovementTokens[u329] ~= u336 or not u335.Parent then
            u337:Disconnect();

            return;
        end;

        local v338;

        if u333 > 0 then
            local v339 = (workspace:GetServerTimeNow() - u334) / u333;
            v338 = math.clamp(v339, 0, 1) or 1;
        else
            v338 = 1;
        end;

        local v340 = Position:Lerp(Position2, v338) + Vector3.new(0, 4 * u332 * v338 * (1 - v338), 0);
        u335.CFrame = CFrame.new(v340) * Rotation:Lerp(Rotation2, v338);

        if v338 >= 1 then
            u337:Disconnect();
            u335.CFrame = u331;
            u328:EndCharacterMove(u329, u336);
        end;
    end);
end;

function u3.GroupArc(u341, p342, p343, p344, u345, u346, u347, u348) -- Line: 1653
    -- upvalues: RunService (copy)
    local u349 = {};

    for i, v in ipairs(p342 or {}) do
        local v350;

        if v then
            v350 = v:FindFirstChild("HumanoidRootPart");
        else
            v350 = v;
        end;

        local v351;

        if p343 then
            v351 = p343[i];
        else
            v351 = p343;
        end;

        if v350 and v351 then
            local v352 = {
                Character = v,
                Root = v350,
                Offset = v351,
                Token = u341:BeginCharacterMove(v)
            };
            table.insert(u349, v352);
        end;
    end;

    u341:WaitForServerTime(u348);
    local Position = p344.Position;
    local Rotation = p344.Rotation;
    local u353 = nil;
    u353 = RunService.Heartbeat:Connect(function() -- Line: 1666
        -- upvalues: u347 (copy), u348 (copy), Position (copy), u345 (copy), u346 (copy), Rotation (copy), u349 (copy), u341 (copy), u353 (ref)
        local v354;

        if u347 > 0 then
            local v355 = (workspace:GetServerTimeNow() - u348) / u347;
            v354 = math.clamp(v355, 0, 1) or 1;
        else
            v354 = 1;
        end;

        local v356 = v354 * v354 * (3 - 2 * v354);
        local v357 = CFrame.new(Position + u345 * v356) * CFrame.Angles(0, u346 * v356, 0) * Rotation;
        local v358 = 0;

        for _, v in ipairs(u349) do
            if u341.MovementTokens[v.Character] == v.Token and v.Root.Parent then
                v358 = v358 + 1;
                v.Root.CFrame = v357 * v.Offset;

                if v354 >= 1 then
                    u341:EndCharacterMove(v.Character, v.Token);
                end;
            end;
        end;

        if v354 >= 1 or v358 == 0 then
            u353:Disconnect();
        end;
    end);
end;

return u3.new();
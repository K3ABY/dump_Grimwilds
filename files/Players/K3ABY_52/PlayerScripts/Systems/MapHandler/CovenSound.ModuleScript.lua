-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = { { "CaveDrip", 4 }, { "CaveCreak", 2 }, { "CaveStones", 2 }, { "CaveSteps", 4 } };
local u3 = { 3.5, 7 };
local u4 = { 14, 38 };
local u5 = { 2.5, 5.5 };
local u6 = { "WardenCreak", "WardenClick" };
local Color3_fromRGB_ret = Color3.fromRGB(150, 170, 128);
local Color3_fromRGB_ret2 = Color3.fromRGB(110, 132, 100);

function v1.Start() -- Line: 22
    -- upvalues: u2 (copy), u3 (copy), u4 (copy), u5 (copy), u6 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local ReplicatedStorage = game:GetService("ReplicatedStorage");
    local SettingsData = require(ReplicatedStorage.Data.SettingsData);
    local LocalPlayer = Players.LocalPlayer;
    local Random_new_ret = Random.new();

    local function sounds() -- Line: 30
        -- upvalues: ReplicatedStorage (copy)
        local Storage = ReplicatedStorage:FindFirstChild("Storage");

        if Storage then
            Storage = Storage:FindFirstChild("FX");
        end;

        if Storage then
            Storage = Storage:FindFirstChild("Sounds");
        end;

        return Storage;
    end;

    local function rootPart() -- Line: 36
        -- upvalues: LocalPlayer (copy)
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart");
        end;

        return Character;
    end;

    local function play(p7, p8, p9) -- Line: 41
        -- upvalues: ReplicatedStorage (copy), Random_new_ret (copy)
        local Storage = ReplicatedStorage:FindFirstChild("Storage");

        if Storage then
            Storage = Storage:FindFirstChild("FX");
        end;

        if Storage then
            Storage = Storage:FindFirstChild("Sounds");
        end;

        if Storage then
            Storage = Storage:FindFirstChild(p7);
        end;

        if Storage and (p8 and p8.Parent) then
            local u10 = Storage:Clone();
            u10.Looped = false;
            u10.PlaybackSpeed = p9 or Random_new_ret:NextNumber(0.9, 1.1);
            u10.Parent = p8;
            u10:Play();
            task.delay((u10.TimeLength > 0 and (u10.TimeLength or 6) or 6) / u10.PlaybackSpeed + 0.5, function() -- Line: 51
                -- upvalues: u10 (copy)
                u10:Destroy();
            end);

            return u10;
        end;
    end;

    local function playAt(p11, p12) -- Line: 57
        -- upvalues: play (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "CovenSound";
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = p12;
        local v13 = play(p11, Attachment);
        task.delay((v13 and v13.TimeLength > 0 and (v13.TimeLength or 6) or 6) / (v13 and v13.PlaybackSpeed or 1) + 1, function() -- Line: 64
            -- upvalues: Attachment (copy)
            Attachment:Destroy();
        end);
    end;

    local u14 = {};

    local function inside(p15, p16) -- Line: 70
        -- upvalues: u14 (copy)
        local v17 = u14[p15];

        if not v17 or os.clock() - v17.At > 5 then
            local BoundingBox, v18 = p15:GetBoundingBox();
            v17 = {
                CFrame = BoundingBox,
                Half = v18 / 2 + Vector3.new(8, 8, 8),
                At = os.clock()
            };
            u14[p15] = v17;
        end;

        local v19 = v17.CFrame:PointToObjectSpace(p16);
        local v20;

        if math.abs(v19.X) <= v17.Half.X and math.abs(v19.Y) <= v17.Half.Y then
            v20 = math.abs(v19.Z) <= v17.Half.Z;
        else
            v20 = false;
        end;

        return v20;
    end;

    local function currentMap() -- Line: 81
        local Map = workspace:FindFirstChild("Map");

        if Map then
            Map = Map:FindFirstChild("CovensCave");
        end;

        return Map;
    end;

    local function pick() -- Line: 86
        -- upvalues: u2 (ref), Random_new_ret (copy)
        local v21 = 0;

        for _, v in u2 do
            v21 = v21 + v[2];
        end;

        local v22 = Random_new_ret:NextNumber(0, v21);

        for _, v in u2 do
            v22 = v22 - v[2];

            if v22 <= 0 then
                return v[1];
            end;
        end;

        return u2[1][1];
    end;

    local u23 = nil;
    local Handlers = LocalPlayer:WaitForChild("PlayerScripts"):FindFirstChild("Handlers");

    if Handlers then
        Handlers = Handlers:FindFirstChild("AmbienceHandler");
    end;

    if Handlers then
        local success, result = pcall(require, Handlers);
        u23 = success and result or nil;
    end;

    task.spawn(function() -- Line: 109
        -- upvalues: LocalPlayer (copy), u23 (ref), inside (copy)
        while true do
            task.wait(0.5);
            local Map = workspace:FindFirstChild("Map");

            if Map then
                Map = Map:FindFirstChild("CovensCave");
            end;

            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChild("HumanoidRootPart");
            end;

            if u23 and (Map and (Character and inside(Map, Character.Position))) then
                for i in pairs(u23.ActiveMusic) do
                    if string.find(i, "Camp") then
                        u23:StopMusic(i);
                    end;
                end;
            end;
        end;
    end);
    task.spawn(function() -- Line: 124
        -- upvalues: Random_new_ret (copy), u3 (ref), LocalPlayer (copy), inside (copy), pick (copy), u4 (ref), playAt (copy)
        local v24 = (-1 / 0);

        while true do
            task.wait(Random_new_ret:NextNumber(u3[1], u3[2]));
            local Map = workspace:FindFirstChild("Map");

            if Map then
                Map = Map:FindFirstChild("CovensCave");
            end;

            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChild("HumanoidRootPart");
            end;

            if Map and (Character and inside(Map, Character.Position)) then
                local v25 = pick();

                if v25 == "CaveSteps" then
                    if os.clock() - v24 < 9 then
                        v25 = "CaveDrip";
                    else
                        v24 = os.clock();
                    end;
                end;

                local v26 = Random_new_ret:NextNumber(0, 6.283185307179586);
                local v27 = Random_new_ret:NextNumber(u4[1], u4[2]);
                local Position = Character.Position;
                local v28 = math.cos(v26) * v27;
                local v29 = Random_new_ret:NextNumber(-1, 6);
                local v30 = math.sin(v26) * v27;
                playAt(v25, Position + Vector3.new(v28, v29, v30));
            end;
        end;
    end);
    local u31 = nil;
    local u32 = nil;
    local u33 = 0;
    local u34 = false;
    local u35 = false;
    local u36 = 0;

    local function stopShake() -- Line: 155
        -- upvalues: u35 (ref), RunService (copy), LocalPlayer (copy)
        if not u35 then
            return;
        end;

        u35 = false;
        RunService:UnbindFromRenderStep("CovenWardenShake");
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        if Character then
            Character.CameraOffset = Vector3.new(0, 0, 0);
        end;
    end;

    local function startShake() -- Line: 166
        -- upvalues: u35 (ref), Random_new_ret (copy), RunService (copy), LocalPlayer (copy), SettingsData (copy), u36 (ref)
        if u35 then
            return;
        end;

        u35 = true;
        local u37 = Random_new_ret:NextNumber(0, 100);
        RunService:BindToRenderStep("CovenWardenShake", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 170
            -- upvalues: LocalPlayer (ref), SettingsData (ref), u36 (ref), u37 (copy)
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChildOfClass("Humanoid");
            end;

            if not Character then
                return;
            end;

            local v38 = u36 * (SettingsData.ShakeScale[SettingsData.Get(LocalPlayer, "Shake")] or 1);
            local v39 = os.clock() * 18;
            local v40 = math.noise(v39, u37) * v38;
            local v41 = math.noise(u37, v39) * v38;
            local v42 = math.noise(v39, v39, u37) * v38 * 0.4;
            Character.CameraOffset = Vector3.new(v40, v41, v42);
        end);
    end;

    local function forget() -- Line: 181
        -- upvalues: u32 (ref), u31 (ref), u34 (ref), u35 (ref), RunService (copy), LocalPlayer (copy)
        if u32 then
            u32:Destroy();
            u32 = nil;
        end;

        u31 = nil;
        u34 = false;

        if not u35 then
            return;
        end;

        u35 = false;
        RunService:UnbindFromRenderStep("CovenWardenShake");
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        if Character then
            Character.CameraOffset = Vector3.new(0, 0, 0);
        end;
    end;

    local function watch(p43) -- Line: 191
        -- upvalues: u32 (ref), u31 (ref), u34 (ref), u35 (ref), RunService (copy), LocalPlayer (copy), ReplicatedStorage (copy)
        if u32 then
            u32:Destroy();
            u32 = nil;
        end;

        u31 = nil;
        u34 = false;

        if u35 then
            u35 = false;
            RunService:UnbindFromRenderStep("CovenWardenShake");
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChildOfClass("Humanoid");
            end;

            if Character then
                Character.CameraOffset = Vector3.new(0, 0, 0);
            end;
        end;

        u31 = p43;
        local v44 = p43:FindFirstChild("Head") or p43:FindFirstChild("HumanoidRootPart");
        local Storage = ReplicatedStorage:FindFirstChild("Storage");

        if Storage then
            Storage = Storage:FindFirstChild("FX");
        end;

        if Storage then
            Storage = Storage:FindFirstChild("Sounds");
        end;

        if Storage then
            Storage = Storage:FindFirstChild("WardenHum");
        end;

        if v44 and Storage then
            u32 = Storage:Clone();
            u32.Name = "WardenHumLoop";
            u32.Looped = true;
            u32.Parent = v44;
            u32:Play();
        end;
    end;

    local u45 = setmetatable({}, {
        __mode = "k"
    });
    RunService.Heartbeat:Connect(function() -- Line: 207
        -- upvalues: LocalPlayer (copy), u45 (copy), u31 (ref), watch (copy), u32 (ref), u34 (ref), u35 (ref), RunService (copy), u33 (ref), Random_new_ret (copy), u5 (ref), play (copy), u6 (ref), u36 (ref), startShake (copy)
        local Interactables = workspace:FindFirstChild("Interactables");

        if Interactables then
            Interactables = Interactables:FindFirstChild("Torch");
        end;

        if Interactables then
            Interactables = Interactables:FindFirstChild("Handle");
        end;

        if Interactables then
            Interactables = Interactables:FindFirstChild("TakePrompt");
        end;

        if Interactables then
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:GetAttribute("Carried") or Character:GetAttribute("Thrown");
            end;

            if Character then
                if not u45[Interactables] then
                    u45[Interactables] = Interactables.MaxActivationDistance;
                    Interactables.MaxActivationDistance = 0;
                end;
            elseif u45[Interactables] then
                Interactables.MaxActivationDistance = u45[Interactables];
                u45[Interactables] = nil;
            end;
        end;

        local Map = workspace:FindFirstChild("Map");

        if Map then
            Map = Map:FindFirstChild("CovensCave");
        end;

        if Map then
            Map = Map:FindFirstChild("Warden");
        end;

        if Map ~= u31 then
            if Map then
                watch(Map);
            else
                if u32 then
                    u32:Destroy();
                    u32 = nil;
                end;

                u31 = nil;
                u34 = false;

                if u35 then
                    u35 = false;
                    RunService:UnbindFromRenderStep("CovenWardenShake");
                    local Character = LocalPlayer.Character;

                    if Character then
                        Character = Character:FindFirstChildOfClass("Humanoid");
                    end;

                    if Character then
                        Character.CameraOffset = Vector3.new(0, 0, 0);
                    end;
                end;
            end;
        end;

        if not Map then
            return;
        end;

        local HumanoidRootPart = Map:FindFirstChild("HumanoidRootPart");
        local v46 = Map:FindFirstChild("Torso") or HumanoidRootPart;
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart");
        end;

        if not (HumanoidRootPart and Character) then
            return;
        end;

        local os_clock_ret = os.clock();
        local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity;
        local _ = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
        local Magnitude = (HumanoidRootPart.Position - Character.Position).Magnitude;

        if Magnitude <= 45 and u33 <= os_clock_ret then
            u33 = os_clock_ret + Random_new_ret:NextNumber(u5[1], u5[2]);
            play(u6[Random_new_ret:NextInteger(1, #u6)], v46);
        elseif Magnitude > 45 then
            u33 = math.max(u33, os_clock_ret + 1);
        end;

        local v47 = Map:GetAttribute("Hunting") == LocalPlayer.UserId;

        if v47 and not u34 then
            play("WardenAlert", Map:FindFirstChild("Head") or HumanoidRootPart, Random_new_ret:NextNumber(0.95, 1.05));
        end;

        u34 = v47;

        if v47 and Magnitude <= 70 then
            u36 = 0.06 + 0.26 * (1 - Magnitude / 70) ^ 2;
            startShake();

            return;
        end;

        if not u35 then
            return;
        end;

        u35 = false;
        RunService:UnbindFromRenderStep("CovenWardenShake");
        local Character2 = LocalPlayer.Character;

        if Character2 then
            Character2 = Character2:FindFirstChildOfClass("Humanoid");
        end;

        if Character2 then
            Character2.CameraOffset = Vector3.new(0, 0, 0);
        end;
    end);

    local function sequence(p48) -- Line: 262
        return ColorSequence.new(p48);
    end;

    local function makeSplash() -- Line: 266
        -- upvalues: ReplicatedStorage (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
        local v49 = ReplicatedStorage:FindFirstChild("Storage") and ReplicatedStorage.Storage:FindFirstChild("FX");
        local v50;

        if v49 then
            v50 = v49:FindFirstChild("Eel");
        else
            v50 = v49;
        end;

        if v49 then
            v49 = v49:FindFirstChild("Mire");
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.Name = "CovenSplash";
        local v51 = {};
        local v52 = v50 and v50:FindFirstChild("SplashDrops") and v50.SplashDrops:FindFirstChild("Drops");

        if v52 then
            local v53 = v52:Clone();
            v53.Enabled = false;
            v53.Speed = NumberRange.new(5, 9);
            v53.Lifetime = NumberRange.new(0.3, 0.5);
            v53.Size = NumberSequence.new(0.22, 0.12);
            v53.Acceleration = Vector3.new(0, -45, 0);
            v53.Color = ColorSequence.new(Color3_fromRGB_ret);
            v53.LightInfluence = 0.6;
            v53.Parent = Attachment;
            v51[v53] = 9;
        end;

        local v54 = v50 and v50:FindFirstChild("SplashDrops") and v50.SplashDrops:FindFirstChild("Mist");

        if v54 then
            local v55 = v54:Clone();
            v55.Enabled = false;
            v55.Speed = NumberRange.new(1.5, 3);
            v55.Size = NumberSequence.new(0.8, 2.2);
            v55.Lifetime = NumberRange.new(0.35, 0.5);
            v55.Color = ColorSequence.new(Color3_fromRGB_ret);
            v55.LightInfluence = 0.6;
            v55.Parent = Attachment;
            v51[v55] = 2;
        end;

        if v49 then
            v49 = v49:FindFirstChild("PoolRipple");
        end;

        if v49 then
            local v56 = v49:Clone();
            v56.Enabled = false;
            v56.Size = NumberSequence.new(0.8, 3.6);
            v56.Lifetime = NumberRange.new(0.9, 1.1);
            v56.Color = ColorSequence.new(Color3_fromRGB_ret2);
            v56.Parent = Attachment;
            v51[v56] = 1;
        end;

        return Attachment, v51;
    end;

    local u57 = {};
    local u58 = {
        Map = nil,
        Zones = {}
    };

    local function zones(p59) -- Line: 313
        -- upvalues: u58 (copy)
        if u58.Map ~= p59 then
            u58.Map = p59;
            u58.Zones = {};

            for _, descendant in p59:GetDescendants() do
                if descendant:IsA("BasePart") and descendant.Name == "SlowZone" then
                    local v60 = descendant.Parent and descendant.Parent:FindFirstChildWhichIsA("BasePart");
                    local v61 = descendant;

                    for _, child in descendant.Parent:GetChildren() do
                        if child:IsA("BasePart") and (child ~= v61 and (child.Name == "Brine" or child.Name == "BogWater")) then
                            v60 = child;
                        end;
                    end;

                    table.insert(u58.Zones, {
                        Part = v61,
                        Surface = v60
                    });
                end;
            end;
        end;

        return u58.Zones;
    end;

    local function inWater(p62, p63) -- Line: 332
        -- upvalues: zones (copy)
        for _, v in zones(p62) do
            local Part = v.Part;

            if Part.Parent then
                local v64 = Part.CFrame:PointToObjectSpace(p63);
                local v65 = Part:GetAttribute("RX") or Part.Size.X / 2;
                local v66 = Part:GetAttribute("RZ") or Part.Size.Z / 2;

                if math.abs(v64.Y) <= Part.Size.Y / 2 and (v64.X / v65) ^ 2 + (v64.Z / v66) ^ 2 <= 1 then
                    return v;
                end;
            end;
        end;

        return nil;
    end;

    local u67 = {
        Map = nil,
        Layers = {}
    };
    RunService.RenderStepped:Connect(function(p68) -- Line: 348
        -- upvalues: u67 (copy), Random_new_ret (copy), u57 (copy), Players (copy), inWater (copy), makeSplash (copy)
        local Map = workspace:FindFirstChild("Map");

        if Map then
            Map = Map:FindFirstChild("CovensCave");
        end;

        if u67.Map ~= Map then
            u67.Map = Map;
            u67.Layers = {};
            local v69;

            if Map then
                v69 = Map:FindFirstChild("SwirlSurface", true);
            else
                v69 = Map;
            end;

            if v69 then
                local Pivot = Map:GetPivot();

                for _, child in v69:GetChildren() do
                    if child:IsA("BasePart") then
                        local Attribute = child:GetAttribute("Spin");

                        if Attribute then
                            local Layers = u67.Layers;
                            local v70 = {
                                Part = child,
                                Offset = Pivot:ToObjectSpace(child.CFrame),
                                Speed = math.rad(Attribute) * 1.8,
                                Angle = Random_new_ret:NextNumber(0, 6.283185307179586)
                            };
                            table.insert(Layers, v70);
                        elseif child.Name == "Core" then
                            table.insert(u67.Layers, {
                                Core = true,
                                Part = child,
                                Size = child.Size
                            });
                        end;
                    end;
                end;
            end;
        end;

        if Map and #u67.Layers > 0 then
            local Pivot = Map:GetPivot();
            local os_clock_ret = os.clock();

            for _, v in u67.Layers do
                if v.Part.Parent then
                    if v.Core then
                        v.Part.Size = v.Size * (math.sin(os_clock_ret * 3) * 0.15 + 1);
                    else
                        v.Angle = (v.Angle + v.Speed * p68) % 6.283185307179586;
                        v.Part.CFrame = Pivot * v.Offset * CFrame.Angles(0, -v.Angle, 0);
                    end;
                end;
            end;
        end;

        if not Map then
            for i, v in u57 do
                v.Attachment:Destroy();

                if v.Wade then
                    v.Wade:Destroy();
                end;

                u57[i] = nil;
            end;

            return;
        end;

        local os_clock_ret = os.clock();

        for _, v in Players:GetPlayers() do
            local Character = v.Character;
            local v71;

            if Character then
                v71 = Character:FindFirstChild("HumanoidRootPart");
            else
                v71 = Character;
            end;

            local v72 = false;

            if v71 and not (Character:GetAttribute("Carried") or Character:GetAttribute("Thrown")) then
                local v73 = inWater(Map, v71.Position - Vector3.new(0, 2.5, 0));
                local AssemblyLinearVelocity = v71.AssemblyLinearVelocity;
                local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;

                if v73 and Magnitude > 2 then
                    v72 = true;
                    local v74 = u57[Character];

                    if not v74 then
                        local v75, v76 = makeSplash();
                        v75.Parent = workspace.Terrain;
                        local Sound = Instance.new("Sound");
                        Sound.Name = "CovenWade";
                        Sound.SoundId = "rbxassetid://9120609785";
                        Sound.Looped = true;
                        Sound.Volume = 0;
                        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
                        Sound.RollOffMinDistance = 8;
                        Sound.RollOffMaxDistance = 70;
                        Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Effects");
                        Sound.Parent = v71;
                        v74 = {
                            Next = 0,
                            Left = false,
                            Attachment = v75,
                            Emitters = v76,
                            Wade = Sound
                        };
                        u57[Character] = v74;
                    end;

                    v74.LastMove = os_clock_ret;
                    local Wade = v74.Wade;

                    if Wade and Wade.Parent then
                        if not v74.Wading then
                            v74.Wading = true;

                            if not Wade.IsPlaying then
                                Wade:Play();
                            end;

                            game:GetService("TweenService"):Create(Wade, TweenInfo.new(0.25), {
                                Volume = 1.6
                            }):Play();
                        end;

                        Wade.PlaybackSpeed = math.clamp(Magnitude / 16, 0.85, 1.15);
                    end;

                    if v74.Next <= os_clock_ret then
                        v74.Next = os_clock_ret + (Magnitude > 14 and 0.28 or 0.42);
                        v74.Left = not v74.Left;
                        local v77 = v71.CFrame.RightVector * (v74.Left and -0.5 or 0.5);
                        v74.Attachment.WorldPosition = Vector3.new(v71.Position.X + v77.X, (v73.Surface and v73.Surface.Position.Y + v73.Surface.Size.Y / 2 or v71.Position.Y - 2.9) + 0.05, v71.Position.Z + v77.Z);

                        for i, v2 in v74.Emitters do
                            i:Emit(v2);
                        end;
                    end;
                end;
            end;

            if Character then
                Character = u57[Character];
            end;

            if Character and (Character.Wading and (not v72 and os_clock_ret - (Character.LastMove or 0) > 0.2)) then
                Character.Wading = false;
                local Wade = Character.Wade;

                if Wade and Wade.Parent then
                    local v78 = game:GetService("TweenService"):Create(Wade, TweenInfo.new(0.25), {
                        Volume = 0
                    });
                    v78.Completed:Connect(function() -- Line: 451
                        -- upvalues: Character (copy), Wade (copy)
                        if not Character.Wading and Wade.Parent then
                            Wade:Pause();
                        end;
                    end);
                    v78:Play();
                end;
            end;
        end;

        for i, v in u57 do
            if not i.Parent then
                v.Attachment:Destroy();

                if v.Wade then
                    v.Wade:Destroy();
                end;

                u57[i] = nil;
            end;
        end;
    end);
end;

return v1;
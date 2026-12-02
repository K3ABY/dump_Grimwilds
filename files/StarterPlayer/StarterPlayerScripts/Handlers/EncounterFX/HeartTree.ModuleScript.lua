-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Debris = game:GetService("Debris");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local FX = ReplicatedStorage.Storage.FX;
local LocalPlayer = Players.LocalPlayer;
local v1 = {};
local u2 = nil;
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = setmetatable({}, {
    __mode = "k"
});

local function folder() -- Line: 18
    local HeartTreeFX = workspace:FindFirstChild("HeartTreeFX");

    if not HeartTreeFX then
        HeartTreeFX = Instance.new("Folder");
        HeartTreeFX.Name = "HeartTreeFX";
        HeartTreeFX.Archivable = false;
        HeartTreeFX.Parent = workspace;
    end;

    return HeartTreeFX;
end;

local function sound(p5, p6, p7, p8) -- Line: 29
    -- upvalues: FX (copy), Debris (copy)
    local v9 = FX.Sounds:FindFirstChild(p5);

    if not v9 or typeof(p6) ~= "Vector3" then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "HeartHost";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = CFrame.new(p6);
    local HeartTreeFX = workspace:FindFirstChild("HeartTreeFX");

    if not HeartTreeFX then
        HeartTreeFX = Instance.new("Folder");
        HeartTreeFX.Name = "HeartTreeFX";
        HeartTreeFX.Archivable = false;
        HeartTreeFX.Parent = workspace;
    end;

    Part.Parent = HeartTreeFX;
    local v10 = v9:Clone();
    v10.Volume = v10.Volume * (p7 or 1);
    v10.PlaybackSpeed = v10.PlaybackSpeed * (p8 or 1);
    v10.RollOffMaxDistance = math.max(v10.RollOffMaxDistance, 200);
    v10.Parent = Part;
    v10:Play();
    Debris:AddItem(Part, v10.TimeLength / v10.PlaybackSpeed + 1);
end;

local function grounded(p11, p12) -- Line: 48
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { p11, workspace:FindFirstChild("HeartTreeFX") };

    return workspace:Raycast(p12.Position, Vector3.new(0, -4.2, 0), RaycastParams_new_ret) ~= nil;
end;

local function ride(u13, u14, u15, u16) -- Line: 55
    -- upvalues: u2 (ref), grounded (copy)
    local u17 = {};
    u2 = u17;
    task.spawn(function() -- Line: 58
        -- upvalues: u16 (copy), u2 (ref), u17 (copy), u13 (copy), grounded (ref), u15 (copy), u14 (copy)
        local os_clock_ret = os.clock();
        task.wait(u16 or 0.2);

        while u2 == u17 and (u13.Parent and (os.clock() - os_clock_ret < 10 and (not grounded(u13, u15) or u15.AssemblyLinearVelocity.Y <= -8))) do
            task.wait(0.05);
        end;

        task.wait(1.1);

        if u2 == u17 and u14.Parent then
            u2 = nil;
            u14:ChangeState(Enum.HumanoidStateType.GettingUp);
        end;
    end);
end;

function v1.HeartFall(p18) -- Line: 75
    -- upvalues: sound (copy), LocalPlayer (copy), u2 (ref), grounded (copy)
    local u19;

    if typeof(p18) == "Instance" then
        u19 = p18:IsA("Player") and p18.Character;
    else
        u19 = false;
    end;

    local u20;

    if u19 then
        u20 = u19:FindFirstChild("HumanoidRootPart");
    else
        u20 = u19;
    end;

    if not u20 then
        return;
    end;

    sound("StaffWhoosh", u20.Position, 0.9, 0.6);

    if p18 ~= LocalPlayer then
        return;
    end;

    local u21 = u19:FindFirstChildOfClass("Humanoid");

    if not u21 then
        return;
    end;

    u21:ChangeState(Enum.HumanoidStateType.Physics);
    local v22 = math.random() * 8 - 4;
    local v23 = math.random() * 4 - 2;
    local v24 = math.random() * 8 - 4;
    u20.AssemblyAngularVelocity = Vector3.new(v22, v23, v24);
    local u25 = {};
    u2 = u25;
    local u26 = 0;
    task.spawn(function() -- Line: 58
        -- upvalues: u26 (copy), u2 (ref), u25 (copy), u19 (copy), grounded (ref), u20 (copy), u21 (copy)
        local os_clock_ret = os.clock();
        task.wait(u26 or 0.2);

        while u2 == u25 and (u19.Parent and (os.clock() - os_clock_ret < 10 and (not grounded(u19, u20) or u20.AssemblyLinearVelocity.Y <= -8))) do
            task.wait(0.05);
        end;

        task.wait(1.1);

        if u2 == u25 and u21.Parent then
            u2 = nil;
            u21:ChangeState(Enum.HumanoidStateType.GettingUp);
        end;
    end);
end;

function v1.HeartLand(p27, p28, p29) -- Line: 88
    -- upvalues: sound (copy)
    local v30;

    if typeof(p27) == "Instance" then
        v30 = p27:IsA("Player") and p27.Character;
    else
        v30 = false;
    end;

    if v30 then
        v30 = v30:FindFirstChild("HumanoidRootPart");
    end;

    if typeof(p29) == "Vector3" and p29 then
        v30 = p29;
    elseif v30 then
        v30 = v30.Position;
    end;

    if not v30 then
        return;
    end;

    sound("DeadfallBonk", v30, 1, 1);
    sound("BluntThud", v30, math.min(p28 or 1, 3) * 0.1 + 0.8, 0.9);
end;

function v1.HeartFling(p31, p32) -- Line: 97
    -- upvalues: LocalPlayer (copy), u2 (ref), grounded (copy)
    local Character = LocalPlayer.Character;
    local u33;

    if Character then
        u33 = Character:FindFirstChild("HumanoidRootPart");
    else
        u33 = Character;
    end;

    local u34;

    if Character then
        u34 = Character:FindFirstChildOfClass("Humanoid");
    else
        u34 = Character;
    end;

    if not (u33 and (u34 and typeof(p31) == "Vector3")) then
        return;
    end;

    local v35 = p32 or 1.45;
    local Vector3_new_ret = Vector3.new(0, -workspace.Gravity, 0);
    local v36 = (p31 - u33.Position) / v35 - Vector3_new_ret * v35 / 2;
    u34:ChangeState(Enum.HumanoidStateType.Physics);
    u33.AssemblyLinearVelocity = v36;
    u33.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    local u37 = v35 * 0.6;
    local u38 = {};
    u2 = u38;
    task.spawn(function() -- Line: 58
        -- upvalues: u37 (copy), u2 (ref), u38 (copy), Character (copy), grounded (ref), u33 (copy), u34 (copy)
        local os_clock_ret = os.clock();
        task.wait(u37 or 0.2);

        while u2 == u38 and (Character.Parent and (os.clock() - os_clock_ret < 10 and (not grounded(Character, u33) or u33.AssemblyLinearVelocity.Y <= -8))) do
            task.wait(0.05);
        end;

        task.wait(1.1);

        if u2 == u38 and u34.Parent then
            u2 = nil;
            u34:ChangeState(Enum.HumanoidStateType.GettingUp);
        end;
    end);
end;

function v1.HeartWhip(p39, p40) -- Line: 111
    -- upvalues: sound (copy)
    if typeof(p39) ~= "Instance" or not p39:IsA("BasePart") then
        return;
    end;

    sound("StaffWhoosh", p39.Position, 1.2, 0.8);
    sound("CaveCreak", p39.Position, 0.6, 1.4);
end;

function v1.HeartPlank(p41) -- Line: 117
    -- upvalues: sound (copy)
    sound("CaveCreak", p41, 1, 1.2);
    sound("GlassreedSnap", p41, 0.9, 0.7);
end;

function v1.HeartLift(p42, p43, p44) -- Line: 122
    -- upvalues: sound (copy)
    if typeof(p42) ~= "Instance" or not p42:IsA("BasePart") then
        return;
    end;

    sound(p44 and "ChainSnap" or "HexChainHoist", p42.Position, 0.9, 1);
    sound("ChainRattle", p42.Position, 0.7, 0.9);
end;

local function trackFor(p45, p46, p47) -- Line: 128
    -- upvalues: u3 (copy)
    local v48 = p45:FindFirstChildOfClass("Humanoid");

    if v48 then
        v48 = v48:FindFirstChildOfClass("Animator") or Instance.new("Animator", v48);
    end;

    if not v48 or type(p46) ~= "string" then
        return nil;
    end;

    local v49 = u3[p45];

    if not v49 then
        v49 = {};
        u3[p45] = v49;
    end;

    if not v49[p46] then
        local Animation = Instance.new("Animation");
        Animation.AnimationId = p46;
        local success, result = pcall(v48.LoadAnimation, v48, Animation);

        if not success then
            return nil;
        end;

        result.Looped = p47;
        v49[p46] = result;
    end;

    return v49[p46];
end;

local function bezier(p50, p51, p52, p53) -- Line: 148
    local v54 = 1 - p53;

    return p50 * v54 * v54 + p51 * 2 * v54 * p53 + p52 * p53 * p53;
end;

function v1.HeartGust(p55) -- Line: 153
    -- upvalues: LocalPlayer (copy), sound (copy), u2 (ref), grounded (copy)
    local Character = LocalPlayer.Character;
    local u56;

    if Character then
        u56 = Character:FindFirstChild("HumanoidRootPart");
    else
        u56 = Character;
    end;

    local u57;

    if Character then
        u57 = Character:FindFirstChildOfClass("Humanoid");
    else
        u57 = Character;
    end;

    if not (u56 and (u57 and typeof(p55) == "Vector3")) then
        return;
    end;

    u57:ChangeState(Enum.HumanoidStateType.Physics);
    u56.AssemblyLinearVelocity = p55;
    local v58 = math.random() * 6 - 3;
    local v59 = math.random() * 3 - 1.5;
    local v60 = math.random() * 6 - 3;
    u56.AssemblyAngularVelocity = Vector3.new(v58, v59, v60);
    sound("StaffWhoosh", u56.Position, 1, 0.7);
    local u61 = {};
    u2 = u61;
    local u62 = 0.3;
    task.spawn(function() -- Line: 58
        -- upvalues: u62 (copy), u2 (ref), u61 (copy), Character (copy), grounded (ref), u56 (copy), u57 (copy)
        local os_clock_ret = os.clock();
        task.wait(u62 or 0.2);

        while u2 == u61 and (Character.Parent and (os.clock() - os_clock_ret < 10 and (not grounded(Character, u56) or u56.AssemblyLinearVelocity.Y <= -8))) do
            task.wait(0.05);
        end;

        task.wait(1.1);

        if u2 == u61 and u57.Parent then
            u2 = nil;
            u57:ChangeState(Enum.HumanoidStateType.GettingUp);
        end;
    end);
end;

function v1.HeartGustWarn(p63, p64, p65, u66, p67, p68, u69) -- Line: 165
    -- upvalues: LocalPlayer (copy), Debris (copy), FX (copy), TweenService (copy), sound (copy)
    if typeof(p63) ~= "Vector3" or typeof(u66) ~= "Vector3" then
        return;
    end;

    local v70 = p67 or 3;
    local u71 = p68 or 1.6;
    local u72 = p63 + Vector3.new(0, (p64 + p65) / 2, 0) - u66 * 190;
    local Part = Instance.new("Part");
    Part.Name = "HeartGust";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(380, p65 - p64, 2);
    Part.CFrame = CFrame.lookAt(u72, u72 + u66);
    local HeartTreeFX = workspace:FindFirstChild("HeartTreeFX");

    if not HeartTreeFX then
        HeartTreeFX = Instance.new("Folder");
        HeartTreeFX.Name = "HeartTreeFX";
        HeartTreeFX.Archivable = false;
        HeartTreeFX.Parent = workspace;
    end;

    Part.Parent = HeartTreeFX;

    local function emitter(p73, p74, p75, p76, p77) -- Line: 179
        -- upvalues: u69 (copy), Part (copy)
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Texture = u69 or "rbxassetid://81555552820534";
        ParticleEmitter.EmissionDirection = Enum.NormalId.Front;
        ParticleEmitter.Speed = NumberRange.new(70, 95);
        ParticleEmitter.Lifetime = NumberRange.new(4.6, 5.6);
        ParticleEmitter.Rate = p76;
        ParticleEmitter.Rotation = NumberRange.new(0, 360);
        ParticleEmitter.RotSpeed = NumberRange.new(-240, 240);
        ParticleEmitter.SpreadAngle = Vector2.new(6, 10);
        ParticleEmitter.Acceleration = Vector3.new(0, -3, 0);
        ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p75), NumberSequenceKeypoint.new(1, p75 * 0.8) });
        ParticleEmitter.Color = ColorSequence.new(p73, p74);
        ParticleEmitter.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.08, 0.1),
            NumberSequenceKeypoint.new(0.9, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        });
        ParticleEmitter.LightInfluence = 0.8;
        ParticleEmitter.Parent = p77 or Part;

        return ParticleEmitter;
    end;

    local u78 = emitter(Color3.fromRGB(96, 128, 62), Color3.fromRGB(150, 164, 86), 2.2, 90);
    local u79 = emitter(Color3.fromRGB(150, 112, 70), Color3.fromRGB(120, 86, 58), 1.8, 45);
    local u80 = emitter(Color3.fromRGB(220, 226, 230), Color3.fromRGB(200, 210, 220), 0.25, 0);
    u80.Texture = "rbxassetid://16177865281";
    u80.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 6), NumberSequenceKeypoint.new(1, 10) });
    u80.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.75), NumberSequenceKeypoint.new(1, 1) });
    u80.RotSpeed = NumberRange.new(0, 0);
    u80.Rotation = NumberRange.new(0, 0);
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    local u81;

    if Character then
        u81 = Character.Position.Y - p63.Y;
    else
        u81 = Character;
    end;

    if u81 then
        if p64 <= u81 then
            u81 = u81 < p65;
        else
            u81 = false;
        end;
    end;

    local u82;

    if Character then
        u82 = Character.Position or u72;
    else
        u82 = u72;
    end;

    local u83, u84;

    if u81 then
        local v85 = Character.Position - u66 * 38 + Vector3.new(0, 3, 0);
        local Part2 = Instance.new("Part");
        Part2.Name = "HeartGustNear";
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.Transparency = 1;
        Part2.Size = Vector3.new(80, 26, 1);
        Part2.CFrame = CFrame.lookAt(v85, v85 + u66);
        local HeartTreeFX2 = workspace:FindFirstChild("HeartTreeFX");

        if not HeartTreeFX2 then
            HeartTreeFX2 = Instance.new("Folder");
            HeartTreeFX2.Name = "HeartTreeFX";
            HeartTreeFX2.Archivable = false;
            HeartTreeFX2.Parent = workspace;
        end;

        Part2.Parent = HeartTreeFX2;
        u83 = emitter(Color3.fromRGB(96, 128, 62), Color3.fromRGB(150, 164, 86), 1.1, 40, Part2);
        u84 = emitter(Color3.fromRGB(150, 112, 70), Color3.fromRGB(120, 86, 58), 0.9, 20, Part2);

        for _, v in { u83, u84 } do
            v.Speed = NumberRange.new(48, 66);
            v.Lifetime = NumberRange.new(1.4, 1.9);
        end;

        Debris:AddItem(Part2, v70 + u71 + 3);
    else
        u83 = nil;
        u84 = nil;
    end;

    local CaveMouthWind = FX.Sounds:FindFirstChild("CaveMouthWind");
    local u86;

    if CaveMouthWind then
        u86 = CaveMouthWind:Clone();
        u86.Looped = true;
        u86.Volume = 0;
        u86.Parent = Part;

        if u81 then
            u86.Parent = workspace.CurrentCamera;
        end;

        u86:Play();
        TweenService:Create(u86, TweenInfo.new(v70, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Volume = u81 and 1.4 or 0.35
        }):Play();
    else
        u86 = nil;
    end;

    task.delay(v70, function() -- Line: 241
        -- upvalues: u78 (copy), u79 (copy), u80 (copy), u83 (ref), u84 (ref), u81 (copy), sound (ref), u82 (copy), u72 (copy), u66 (copy), u71 (ref), u86 (ref), TweenService (ref), Debris (ref)
        u78.Rate = 320;
        u79.Rate = 140;
        u80.Rate = 40;

        if u83 then
            u83.Rate = 240;
            u84.Rate = 110;
        end;

        if u81 then
            sound("WingDrop", u82, 0.5, 0.8);
        end;

        sound("CorvinCaw", u72 + u66 * 60 + Vector3.new(0, 30, 0), 0.6, 0.75);
        task.delay(u71, function() -- Line: 250
            -- upvalues: u78 (ref), u79 (ref), u80 (ref), u83 (ref), u84 (ref), u86 (ref), TweenService (ref), Debris (ref)
            u78.Rate = 0;
            u79.Rate = 0;
            u80.Rate = 0;

            if u83 then
                u83.Rate = 0;
                u84.Rate = 0;
            end;

            if u86 then
                TweenService:Create(u86, TweenInfo.new(2), {
                    Volume = 0
                }):Play();
                Debris:AddItem(u86, 2.2);
            end;
        end);
    end);
    Debris:AddItem(Part, v70 + u71 + 7);
end;

function v1.HeartSwoop(u87, u88, u89, u90, u91, u92, u93, p94) -- Line: 264
    -- upvalues: u4 (copy), trackFor (copy), sound (copy), RunService (copy)
    if typeof(u87) ~= "Instance" or not (u87:IsA("Model") and (typeof(u88) == "CFrame" and typeof(u89) == "Vector3")) then
        return;
    end;

    if not u87.Parent or u4[u87] then
        return;
    end;

    local u95 = {};
    u4[u87] = u95;
    local Position = u88.Position;
    local v96 = (u89 - Position) * Vector3.new(1, 0, 1);
    local u97 = v96.Magnitude > 0.1 and v96.Unit or u88.LookVector;
    local u98 = u89 + u97 * 22 + Vector3.new(0, 9, 0);
    local v99 = math.max(Position.Y, u89.Y) + 12;
    local u100 = Vector3.new(u89.X, v99, u89.Z) - u97 * 4;
    local u101 = Vector3.new(Position.X, v99 + 6, Position.Z) + u97 * 10;
    local u102 = trackFor(u87, p94, true);
    sound("CorvinCaw", Position, 0.9, 1.15);
    task.spawn(function() -- Line: 278
        -- upvalues: u90 (copy), u91 (copy), u92 (copy), u93 (copy), u88 (copy), RunService (ref), u4 (ref), u87 (copy), u95 (copy), u102 (copy), sound (ref), Position (copy), u100 (copy), u89 (copy), u97 (copy), u98 (copy), u101 (copy)
        local u103 = 0;
        local u104 = u90 + u91 + u92 + u93;
        local u105 = u88;
        local u106 = false;
        local u107 = nil;
        u107 = RunService.Heartbeat:Connect(function(p108) -- Line: 284
            -- upvalues: u4 (ref), u87 (ref), u95 (ref), u107 (ref), u103 (ref), u90 (ref), u88 (ref), u106 (ref), u102 (ref), sound (ref), Position (ref), u91 (ref), u100 (ref), u89 (ref), u92 (ref), u97 (ref), u98 (ref), u104 (copy), u93 (ref), u101 (ref), u105 (ref)
            if u4[u87] ~= u95 or not u87.Parent then
                u107:Disconnect();

                return;
            end;

            u103 = u103 + p108;

            if u103 < u90 then
                local v109 = math.sin(u103 / u90 * 3.141592653589793) * 0.4;
                u87:PivotTo(u88 * CFrame.new(0, -v109, 0));

                return;
            end;

            if not u106 then
                u106 = true;

                if u102 then
                    u102:Play(0.15, 1, 1.4);
                end;

                sound("WingLift", Position, 0.8, 1.2);
            end;

            local v110 = u103 - u90;
            local v111;

            if v110 < u91 then
                local v112 = v110 / u91;
                local v113 = v112 * v112;
                local v114 = 1 - v113;
                v111 = Position * v114 * v114 + u100 * 2 * v114 * v113 + u89 * v113 * v113;
            elseif v110 < u91 + u92 then
                local v115 = (v110 - u91) / u92;
                local v116 = 1 - v115;
                v111 = u89 * v116 * v116 + (u89 + u97 * 12) * 2 * v116 * v115 + u98 * v115 * v115;
            else
                if v110 >= u104 - u90 then
                    u107:Disconnect();

                    if u102 then
                        u102:Stop(0.25);
                    end;

                    u87:PivotTo(u88);

                    if u4[u87] == u95 then
                        u4[u87] = nil;
                    end;

                    sound("WingDrop", Position, 0.4, 1.3);

                    return;
                end;

                local v117 = (v110 - u91 - u92) / u93;
                local v118 = v117 * v117 * (3 - 2 * v117);
                local v119 = 1 - v118;
                v111 = u98 * v119 * v119 + u101 * 2 * v119 * v118 + Position * v118 * v118;
            end;

            local v120 = v111 - u105.Position;
            local v121 = v120.Magnitude > 0.05 and v120.Unit or u105.LookVector;

            if math.abs(v121.Y) > 0.97 then
                v121 = u105.LookVector;
            end;

            u105 = CFrame.lookAt(v111, v111 + v121);
            u87:PivotTo(u105);
        end);
    end);
end;

function v1.HeartBump(p122) -- Line: 335
    -- upvalues: sound (copy)
    if typeof(p122) ~= "Vector3" then
        return;
    end;

    sound("RavenHit", p122, 1, 1);
    sound("DeadfallBonk", p122, 0.7, 1.2);
end;

function v1.HeartSmash(p123, p124) -- Line: 341
    -- upvalues: sound (copy)
    if p123 == "Chimes" then
        sound("HaloChime", p124, 1, 0.7);
        sound("MawBoneSnap", p124, 1, 1);
    elseif p123 == "Egg" then
        sound("GeodeCrack", p124, 0.9, 1.2);
    elseif p123 == "Saw" then
        sound("WardenCreak", p124, 1, 1.3);
    elseif p123 == "Door" then
        sound("WardStonePry", p124, 1, 1);
        sound("WaystationDoor", p124, 0.8, 1);
    elseif p123 == "Larder" then
        sound("ChainSnap", p124, 1, 0.9);
        sound("WaystationThud", p124, 1, 0.8);
    elseif p123 == "Skybolt" then
        sound("HexChainHoist", p124, 1, 0.8);
    end;

    sound("CorvinCaw", p124, 0.35, 0.8);
end;

return v1;
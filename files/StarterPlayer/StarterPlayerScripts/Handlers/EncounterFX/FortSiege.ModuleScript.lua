-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local FX = ReplicatedStorage.Storage.FX;
local LocalPlayer = Players.LocalPlayer;
local u1 = {
    ["Dart Gob"] = "rbxassetid://115358319911830",
    ["Grub Gob"] = "rbxassetid://128651586164862",
    ["Tall Gob"] = "rbxassetid://92985094956438"
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 120);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 120, 90);
local v2 = {};
local u3 = nil;

local function ignoreFolder() -- Line: 22
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");

local function trailTraps() -- Line: 29
    local TrailTraps = script.Parent:FindFirstChild("TrailTraps");
    local success, result = pcall(require, TrailTraps);

    return success and result and result or nil;
end;

local function playSound(p4, p5) -- Line: 35
    -- upvalues: FX (copy), Debris (copy)
    local v6 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild(p4);

    if not v6 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p5;
    Attachment.Parent = workspace.Terrain;
    local v7 = v6:Clone();
    v7.Parent = Attachment;
    v7:Play();
    Debris:AddItem(Attachment, math.max(v7.TimeLength, 1) + 0.5);
end;

local function muzzleFlash(p8) -- Line: 47
    -- upvalues: TweenService (copy), Debris (copy)
    local Part = Instance.new("Part");
    Part.Shape = Enum.PartType.Ball;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3.fromRGB(255, 196, 120);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(2.4, 2.4, 2.4);
    Part.Position = p8;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    TweenService:Create(Part, TweenInfo.new(0.18), {
        Size = Vector3.new(4, 4, 4),
        Transparency = 1
    }):Play();
    Debris:AddItem(Part, 0.25);
end;

local function cannonball(u9, u10, u11) -- Line: 60
    -- upvalues: RunService (copy), Debris (copy)
    local Part = Instance.new("Part");
    Part.Name = "SiegeBall";
    Part.Shape = Enum.PartType.Ball;
    Part.Material = Enum.Material.Metal;
    Part.Color = Color3.fromRGB(46, 44, 42);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(1.6, 1.6, 1.6);
    Part.CFrame = CFrame.new(u9);
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0.7, 0);
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, -0.7, 0);
    Attachment2.Parent = Part;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.FaceCamera = true;
    Trail.Lifetime = 0.3;
    Trail.MinLength = 0;
    Trail.LightEmission = 0.5;
    Trail.Color = ColorSequence.new(Color3.fromRGB(255, 186, 104), Color3.fromRGB(120, 108, 96));
    Trail.Transparency = NumberSequence.new(0.15, 1);
    Trail.WidthScale = NumberSequence.new(1, 0.35);
    Trail.Parent = Part;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local u12 = 8 + (u10 - u9).Magnitude * 0.07;
    local os_clock_ret = os.clock();
    local u13 = nil;
    u13 = RunService.Heartbeat:Connect(function() -- Line: 90
        -- upvalues: os_clock_ret (copy), u11 (copy), Part (copy), u13 (ref), Debris (ref), Trail (copy), u9 (copy), u10 (copy), u12 (copy)
        local v14 = (os.clock() - os_clock_ret) / u11;

        if v14 < 1 and Part.Parent then
            Part.CFrame = CFrame.new(u9:Lerp(u10, v14) + Vector3.new(0, u12 * 4 * v14 * (1 - v14), 0));

            return;
        end;

        u13:Disconnect();
        Part.Transparency = 1;
        Debris:AddItem(Part, Trail.Lifetime + 0.1);
    end);
end;

local function templates() -- Line: 102
    -- upvalues: FX (copy)
    local SiegeRunners = FX:FindFirstChild("SiegeRunners");
    local v15 = {};

    for _, v in SiegeRunners and SiegeRunners:GetChildren() or {} do
        local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            local v16 = v;
            local v17 = (1 / 0);

            for _, descendant in v:GetDescendants() do
                if descendant:IsA("BasePart") and descendant ~= HumanoidRootPart then
                    v17 = math.min(v17, descendant.Position.Y - descendant.Size.Y / 2);
                end;
            end;

            v15[v16.Name] = {
                Model = v16,
                Hip = HumanoidRootPart.Position.Y - v17
            };
        end;
    end;

    return v15;
end;

local function laneAt(p18, p19) -- Line: 120
    local Points = p18.Points;
    local Lengths = p18.Lengths;
    local math_clamp_ret = math.clamp(p19, 0, p18.Total);

    for i = 2, #Lengths do
        if math_clamp_ret <= Lengths[i] then
            local v20 = Lengths[i] - Lengths[i - 1];

            return Points[i - 1]:Lerp(Points[i], v20 > 0 and ((math_clamp_ret - Lengths[i - 1]) / v20 or 0) or 0), Points[i] - Points[i - 1];
        end;

        local _ = i;
    end;

    return Points[#Points], Points[#Points] - Points[#Points - 1];
end;

local function makeLane(p21) -- Line: 133
    local v22 = { 0 };

    for i = 2, #p21 do
        v22[i] = v22[i - 1] + (p21[i] - p21[i - 1]).Magnitude;
        local _ = i;
    end;

    return {
        Points = p21,
        Lengths = v22,
        Total = v22[#v22]
    };
end;

local function takeRig(p23) -- Line: 141
    -- upvalues: u3 (ref)
    local v24 = u3.Pool[p23];

    if v24 and #v24 > 0 then
        return table.remove(v24);
    end;

    local v25 = u3.Templates[p23];

    if not v25 then
        return nil;
    end;

    local v26 = v25.Model:Clone();
    local HumanoidRootPart = v26:FindFirstChild("HumanoidRootPart");
    local v27 = v26:FindFirstChildOfClass("Humanoid");

    if v27 then
        v27 = v27:FindFirstChildOfClass("Animator") or Instance.new("Animator", v27);
    end;

    local v28 = {};

    for _, descendant in v26:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;

            if descendant ~= HumanoidRootPart then
                v28[descendant] = descendant.Transparency;
            end;
        end;
    end;

    HumanoidRootPart.Anchored = true;

    return {
        Model = v26,
        Root = HumanoidRootPart,
        Animator = v27,
        Kind = p23,
        Hip = v25.Hip,
        Parts = v28
    };
end;

local function giveBack(p29) -- Line: 167
    -- upvalues: u3 (ref)
    if not u3 then
        p29.Model:Destroy();

        return;
    end;

    p29.Model.Parent = nil;

    if p29.Track then
        p29.Track:Stop(0);
    end;

    for i, v in p29.Parts do
        i.Transparency = v;
    end;

    u3.Pool[p29.Kind] = u3.Pool[p29.Kind] or {};
    table.insert(u3.Pool[p29.Kind], p29);
end;

local function fling(u30, p31) -- Line: 183
    -- upvalues: RunService (copy), giveBack (copy)
    local Root = u30.Root;
    local CFrame2 = Root.CFrame;
    local v32 = CFrame2.Position - p31;
    local Vector3_new_ret = Vector3.new(v32.X, 0, v32.Z);
    local u33 = Vector3_new_ret.Magnitude > 0.1 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
    local v34 = math.random() - 0.5;
    local v35 = math.random() - 0.5;
    local v36 = math.random() - 0.5;
    local Unit = Vector3.new(v34, v35, v36).Unit;
    local os_clock_ret = os.clock();

    if u30.Track then
        u30.Track:Stop(0.05);
    end;

    local u37 = nil;
    u37 = RunService.Heartbeat:Connect(function() -- Line: 196
        -- upvalues: os_clock_ret (copy), u30 (copy), u37 (ref), giveBack (ref), u33 (ref), Root (copy), CFrame2 (copy), Unit (copy)
        local v38 = os.clock() - os_clock_ret;

        if v38 >= 0.9 or not u30.Model.Parent then
            u37:Disconnect();
            giveBack(u30);

            return;
        end;

        local v39 = v38 / 0.9;
        local v40 = u33 * (14 * v38) + Vector3.new(0, 18 * v38 - 30 * v38 * v38, 0);
        Root.CFrame = CFrame.new(CFrame2.Position + v40) * CFrame2.Rotation * CFrame.fromAxisAngle(Unit, v38 * 14);

        if v39 > 0.55 then
            local v41 = (v39 - 0.55) / 0.45;

            for i, v in u30.Parts do
                i.Transparency = v + (1 - v) * v41;
            end;
        end;
    end);
end;

local function aimBarrel(p42, p43) -- Line: 215
    local Barrel = p42.Barrel;

    if not (Barrel and Barrel.Parent) then
        return;
    end;

    p42.Home = p42.Home or Barrel:GetPivot();
    local Position = p42.Home.Position;
    local Vector3_new_ret = Vector3.new(p43.X - Position.X, 0, p43.Z - Position.Z);

    if Vector3_new_ret.Magnitude < 0.5 then
        return;
    end;

    Barrel:PivotTo(CFrame.lookAt(Position, Position + Vector3_new_ret) * CFrame.Angles(0.17453292519943295, 0, 0));
end;

local function shoot(p44, p45, u46, p47) -- Line: 225
    -- upvalues: u3 (ref), aimBarrel (copy), muzzleFlash (copy), playSound (copy), cannonball (copy)
    local v48 = u3 and u3.Seats[p44];

    if v48 then
        aimBarrel(v48, u46);
    end;

    local TrailTraps = script.Parent:FindFirstChild("TrailTraps");
    local success, result = pcall(require, TrailTraps);
    local u49 = success and result and result or nil;
    muzzleFlash(p45 + (v48 and (v48.Barrel and (v48.Barrel.Parent and v48.Barrel:GetPivot().LookVector)) or (u46 - p45).Unit) * 0.8);
    playSound("FortCannonFire", p45);
    cannonball(p45, u46, p47);
    task.delay(p47, function() -- Line: 235
        -- upvalues: u49 (copy), u46 (copy), u3 (ref)
        if u49 and u49.FieldCannonHit then
            u49.FieldCannonHit(u46, u3 and u3.Radius or 7);
        end;
    end);
end;

local function groundPoint(p50, p51) -- Line: 242
    -- upvalues: u3 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v52;

    if p51 then
        v52 = workspace_CurrentCamera:ScreenPointToRay(p50.X, p50.Y);
    else
        v52 = workspace_CurrentCamera:ViewportPointToRay(p50.X, p50.Y);
    end;

    local Frame = u3.Frame;
    local v53 = Frame:PointToObjectSpace(v52.Origin);
    local v54 = Frame:VectorToObjectSpace(v52.Direction);

    if v54.Y >= -0.01 then
        return nil;
    end;

    local v55 = v53 + v54 * ((u3.GroundY - v53.Y) / v54.Y);
    local math_clamp_ret = math.clamp(v55.X, -u3.HalfX, u3.HalfX);
    local math_clamp_ret2 = math.clamp(v55.Z, u3.MinZ, u3.MaxZ);

    return Vector3.new(math_clamp_ret, u3.GroundY, math_clamp_ret2);
end;

local function makeReticle() -- Line: 256
    -- upvalues: Color3_fromRGB_ret (copy), u3 (ref)
    local Part = Instance.new("Part");
    Part.Name = "SiegeReticle";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Transparency = 0.55;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Size = Vector3.new(0.12, u3.Radius * 2, u3.Radius * 2);
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local v56 = Part:Clone();
    v56.Name = "SiegeReticleDot";
    v56.Size = Vector3.new(0.16, 1.2, 1.2);
    v56.Transparency = 0.1;
    v56.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Part, v56;
end;

local function stageHold(p57) -- Line: 274
    local success, result = pcall(require, script.Parent.Parent:FindFirstChild("ClientHandler"));

    if success and (type(result) == "table" and result.SetStageHold) then
        pcall(result.SetStageHold, result, p57);
    end;
end;

local function cleanup() -- Line: 281
    -- upvalues: u3 (ref), RunService (copy)
    local v58 = u3;
    u3 = nil;

    if not v58 then
        return;
    end;

    for _, v in v58.Connections do
        v:Disconnect();
    end;

    RunService:UnbindFromRenderStep("FortSiegeCam");

    if v58.Reticle then
        v58.Reticle:Destroy();
        v58.Dot:Destroy();
    end;

    for _, v in v58.Runners do
        v.Rig.Model:Destroy();
    end;

    for _, v in v58.Pool do
        for _, v3 in v do
            v3.Model:Destroy();
        end;
    end;

    for _, v in v58.Seats do
        if v.Home and (v.Barrel and v.Barrel.Parent) then
            v.Barrel:PivotTo(v.Home);
        end;
    end;

    if v58.Seated then
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
        local success, result = pcall(require, script.Parent.Parent:FindFirstChild("ClientHandler"));

        if success and (type(result) == "table" and result.SetStageHold) then
            pcall(result.SetStageHold, result, false);
        end;
    end;

    if v58.Controls then
        pcall(v58.Controls.Enable, v58.Controls);
    end;
end;

function v2.SiegeStart(p59, p60) -- Line: 315
    -- upvalues: cleanup (copy), u3 (ref), templates (copy), makeLane (copy), RunService (copy), u1 (copy), laneAt (copy), giveBack (copy), LocalPlayer (copy), UserInputService (copy), makeReticle (copy), groundPoint (copy), aimBarrel (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), shoot (copy), ReplicatedStorage (copy)
    cleanup();

    if typeof(p59) ~= "Instance" or type(p60) ~= "table" then
        return;
    end;

    local WorldPivot = p59.WorldPivot;
    u3 = {
        GroundY = 0,
        ReadyAt = 0,
        Map = p59,
        Frame = WorldPivot,
        Radius = p60.Radius or 7.5,
        Flight = p60.Flight or 0.45,
        Reload = p60.Reload or 0.9,
        HalfX = p60.HalfX or 52,
        MinZ = p60.MinZ or -300,
        MaxZ = p60.MaxZ or -64,
        Lanes = {},
        Seats = {},
        Runners = {},
        Pool = {},
        Templates = templates(),
        Connections = {}
    };
    local v61 = 0;
    local v62 = 0;

    for i, v in p60.Lanes or {} do
        u3.Lanes[i] = makeLane(v);

        for _, v3 in v do
            v61 = v61 + WorldPivot:PointToObjectSpace(v3).Y;
            v62 = v62 + 1;
        end;
    end;

    u3.GroundY = v62 > 0 and v61 / v62 or 0;

    for i, v in p60.Seats or {} do
        u3.Seats[i] = {
            Barrel = v.Barrel,
            Muzzle = v.Muzzle,
            Camera = v.Camera,
            Look = v.Look
        };
    end;

    table.insert(u3.Connections, RunService.Heartbeat:Connect(function() -- Line: 349
        -- upvalues: u3 (ref), u1 (ref), laneAt (ref), giveBack (ref)
        if not u3 then
            return;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();

        for i, v in u3.Runners do
            local v63 = u3.Lanes[v.Lane];
            local Rig = v.Rig;

            if v63 and Rig then
                local v64 = ServerTimeNow - v.T0;

                if v64 >= 0 then
                    if not Rig.Model.Parent then
                        Rig.Model.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

                        if not Rig.Track and Rig.Animator then
                            local Animation = Instance.new("Animation");
                            Animation.AnimationId = u1[Rig.Kind] or "rbxassetid://115358319911830";
                            local success, result = pcall(Rig.Animator.LoadAnimation, Rig.Animator, Animation);

                            if success and result then
                                result.Looped = true;
                                Rig.Track = result;
                            end;
                        end;

                        if Rig.Track then
                            Rig.Track:Play(0.1, 1, v.Speed / 13);
                        end;
                    end;

                    local v65, v66 = laneAt(v63, v64 * v.Speed);
                    local Vector3_new_ret = Vector3.new(v66.X, 0, v66.Z);
                    local v67 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, 1);
                    Rig.Root.CFrame = CFrame.lookAt(v65 + Vector3.new(0, Rig.Hip, 0), v65 + Vector3.new(0, Rig.Hip, 0) + v67);

                    if v64 * v.Speed >= v63.Total + 1 then
                        u3.Runners[i] = nil;
                        giveBack(Rig);
                    end;
                end;
            end;
        end;
    end));
    task.spawn(function() -- Line: 385
        -- upvalues: LocalPlayer (ref), u3 (ref), UserInputService (ref), makeReticle (ref), RunService (ref), groundPoint (ref), aimBarrel (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), shoot (ref), ReplicatedStorage (ref)
        local Character = LocalPlayer.Character;
        local v68 = os.clock() + 15;

        while u3 and not (Character and Character:GetAttribute("SiegeSeat")) and os.clock() < v68 do
            task.wait(0.1);
            Character = LocalPlayer.Character;
        end;

        if not u3 then
            return;
        end;

        if Character then
            Character = Character:GetAttribute("SiegeSeat");
        end;

        local u69;

        if Character then
            u69 = u3.Seats[Character];
        else
            u69 = Character;
        end;

        if not u69 then
            return;
        end;

        u3.Seated = Character;
        local success, result = pcall(require, script.Parent.Parent:FindFirstChild("ClientHandler"));

        if success and (type(result) == "table" and result.SetStageHold) then
            pcall(result.SetStageHold, result, true);
        end;

        if UserInputService.TouchEnabled then
            local success2, result2 = pcall(function() -- Line: 399
                -- upvalues: LocalPlayer (ref)
                return require(LocalPlayer.PlayerScripts:WaitForChild("PlayerModule")):GetControls();
            end);

            if success2 and result2 then
                result2:Disable();
                u3.Controls = result2;
            end;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local CFrame_lookAt_ret = CFrame.lookAt(u69.Camera, u69.Look);
        local v70, v71 = makeReticle();
        u3.Reticle = v70;
        u3.Dot = v71;
        RunService:BindToRenderStep("FortSiegeCam", Enum.RenderPriority.Camera.Value + 5, function() -- Line: 410
            -- upvalues: u3 (ref), workspace_CurrentCamera (copy), CFrame_lookAt_ret (copy), groundPoint (ref), UserInputService (ref), aimBarrel (ref), u69 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref)
            if not u3 then
                return;
            end;

            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            workspace_CurrentCamera.CFrame = CFrame_lookAt_ret;
            local v72 = groundPoint(UserInputService:GetMouseLocation());

            if v72 then
                u3.Aim = v72;
                local v73 = u3.Frame:PointToWorldSpace(v72 + Vector3.new(0, 0.15, 0));
                local v74 = u3.Frame.Rotation * CFrame.Angles(0, 0, 1.5707963267948966);
                u3.Reticle.CFrame = CFrame.new(v73) * v74;
                u3.Dot.CFrame = CFrame.new(v73) * v74;
                aimBarrel(u69, v73);
            end;

            local v75 = os.clock() >= u3.ReadyAt;
            u3.Reticle.Color = v75 and Color3_fromRGB_ret or Color3_fromRGB_ret2;
            u3.Dot.Color = u3.Reticle.Color;
        end);

        local function fire(p76) -- Line: 427
            -- upvalues: u3 (ref), groundPoint (ref), shoot (ref), Character (copy), u69 (copy), ReplicatedStorage (ref)
            if not u3 then
                return;
            end;

            if os.clock() < u3.ReadyAt then
                return;
            end;

            local v77 = p76 and groundPoint(p76, true) or u3.Aim;

            if not v77 then
                return;
            end;

            u3.ReadyAt = os.clock() + u3.Reload;
            u3.LocalShot = os.clock();
            local v78 = u3.Frame:PointToWorldSpace(v77);
            shoot(Character, u69.Muzzle, v78, u3.Flight);
            local Remotes = ReplicatedStorage:FindFirstChild("Remotes");

            if Remotes then
                Remotes = Remotes:FindFirstChild("PlayerRequest");
            end;

            if Remotes then
                Remotes:FireServer("FireCannon", v77.X, v77.Z);
            end;
        end;

        table.insert(u3.Connections, UserInputService.InputBegan:Connect(function(p79, p80) -- Line: 442
            -- upvalues: fire (copy)
            if p80 then
                return;
            end;

            if p79.UserInputType == Enum.UserInputType.MouseButton1 then
                fire(nil);

                return;
            end;

            if p79.UserInputType == Enum.UserInputType.Touch then
                fire(Vector2.new(p79.Position.X, p79.Position.Y));

                return;
            end;

            if p79.KeyCode == Enum.KeyCode.ButtonR2 or p79.KeyCode == Enum.KeyCode.Space then
                fire(nil);
            end;
        end));
    end);
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        local Connections = u3.Connections;
        local AttributeChangedSignal = GameFolder:GetAttributeChangedSignal("RunState");
        table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 455
            -- upvalues: GameFolder (copy), cleanup (ref)
            local Attribute = GameFolder:GetAttribute("RunState");

            if Attribute ~= "Gather" and Attribute ~= "Loading" then
                cleanup();
            end;
        end));
    end;
end;

function v2.SiegeSpawn(p81) -- Line: 464
    -- upvalues: u3 (ref), takeRig (copy)
    if not u3 or type(p81) ~= "table" then
        return;
    end;

    for _, v in p81 do
        local v82 = v[1];
        local v83 = v[3];
        local v84 = v[4];
        local v85 = v[5];
        local v86 = takeRig(v[2]);

        if v86 then
            u3.Runners[v82] = {
                Rig = v86,
                Lane = v83,
                T0 = v84,
                Speed = v85
            };
        end;
    end;
end;

function v2.SiegeShot(p87, p88, p89, p90) -- Line: 475
    -- upvalues: u3 (ref), shoot (copy)
    if not (u3 and (typeof(p89) == "Vector3" and typeof(p88) == "Vector3")) then
        return;
    end;

    if p87 == u3.Seated and os.clock() - (u3.LocalShot or 0) < 0.6 then
        return;
    end;

    shoot(p87, p88, p89, p90 or u3.Flight);
end;

function v2.SiegeKill(p91, p92, p93) -- Line: 481
    -- upvalues: u3 (ref), fling (copy), giveBack (copy)
    if not u3 or type(p91) ~= "table" then
        return;
    end;

    for _, v in p91 do
        local v94 = u3.Runners[v];

        if v94 then
            u3.Runners[v] = nil;

            if v94.Rig.Model.Parent then
                fling(v94.Rig, typeof(p92) == "Vector3" and p92 and p92 or v94.Rig.Root.Position);
            else
                giveBack(v94.Rig);
            end;
        end;
    end;

    for _, v in type(p93) == "table" and p93 and p93 or {} do
        local v95 = u3.Runners[v];

        if v95 and v95.Rig.Model.Parent then
            for i in v95.Rig.Parts do
                local Color = i.Color;
                i.Color = Color3.new(1, 0.6, 0.5);
                task.delay(0.15, function() -- Line: 500
                    -- upvalues: i (copy), Color (copy)
                    i.Color = Color;
                end);
            end;
        end;
    end;
end;

function v2.SiegeArrive(p96) -- Line: 508
    -- upvalues: u3 (ref), giveBack (copy)
    if not u3 or type(p96) ~= "table" then
        return;
    end;

    for _, v in p96 do
        local v97 = u3.Runners[v];

        if v97 then
            u3.Runners[v] = nil;
            giveBack(v97.Rig);
        end;
    end;
end;

function v2.SiegeEnd() -- Line: 519
    -- upvalues: cleanup (copy)
    cleanup();
end;

return v2;
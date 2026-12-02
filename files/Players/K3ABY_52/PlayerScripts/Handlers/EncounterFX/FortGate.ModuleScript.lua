-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local SoundService = game:GetService("SoundService");
local FX = ReplicatedStorage.Storage.FX;
local LocalPlayer = Players.LocalPlayer;
local u1 = { {
        Name = "WagonGate_Raised_L",
        Hinge = Vector3.new(-11.15, 0, -41.5),
        Angle = -1.6755160819145565
    }, {
        Name = "WagonGate_Raised_R",
        Hinge = Vector3.new(11.15, 0, -41.5),
        Angle = 1.6755160819145565
    } };
local u2 = { Vector3.new(16, 8.5, -88), Vector3.new(0, 7, -40) };
local u3 = { Vector3.new(9, 6.5, -73), Vector3.new(0, 7.5, -36) };
local v4 = {};

local function ignoreFolder() -- Line: 25
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function sound(p5, p6, p7) -- Line: 29
    -- upvalues: FX (copy), SoundService (copy), Debris (copy)
    local v8 = FX.Sounds:FindFirstChild(p5);

    if not v8 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p6;
    Attachment.Parent = workspace.Terrain;
    local v9 = v8:Clone();
    v9.Volume = v9.Volume * (p7 or 1);
    v9.SoundGroup = v9.SoundGroup or SoundService:FindFirstChild("Effects");
    v9.Parent = Attachment;
    v9:Play();
    Debris:AddItem(Attachment, (v9.TimeLength > 0 and v9.TimeLength or 4) + 1);
end;

local function leaves(p10) -- Line: 43
    -- upvalues: u1 (copy)
    local v11 = p10:FindFirstChild("Art") and p10.Art:FindFirstChild("Gate");

    if not v11 then
        return nil;
    end;

    local WorldPivot = p10.WorldPivot;
    local v12 = {};

    for _, v in u1 do
        local v13 = v11:FindFirstChild(v.Name);

        if v13 then
            local v14 = WorldPivot * CFrame.new(v.Hinge);
            local v15 = v13:GetAttribute("ClosedRel") or v14:ToObjectSpace(v13:GetPivot());
            v13:SetAttribute("ClosedRel", v15);
            table.insert(v12, {
                Leaf = v13,
                Hinge = v14,
                Rel = v15,
                Angle = v.Angle
            });
        end;
    end;

    return #v12 > 0 and v12 and v12 or nil;
end;

local function swing(p16, p17, p18, p19, p20) -- Line: 60
    -- upvalues: TweenService (copy), RunService (copy)
    local os_clock_ret = os.clock();

    while true do
        local v21 = (os.clock() - os_clock_ret) / math.max(p19, 0.01);
        local math_clamp_ret = math.clamp(v21, 0, 1);
        local Value = TweenService:GetValue(math_clamp_ret, p20, Enum.EasingDirection.Out);
        local v22 = p17 + (p18 - p17) * Value;

        for _, v in p16 do
            if v.Leaf.Parent then
                v.Leaf:PivotTo(v.Hinge * CFrame.Angles(0, v.Angle * v22, 0) * v.Rel);
            end;
        end;

        if math_clamp_ret >= 1 then
            return;
        end;

        RunService.RenderStepped:Wait();
    end;
end;

function v4.FortGateOpen(p23, p24) -- Line: 76
    -- upvalues: leaves (copy), sound (copy), swing (copy)
    if typeof(p23) ~= "Instance" or not p23.Parent then
        return;
    end;

    local v25 = leaves(p23);

    if not v25 then
        return;
    end;

    local v26 = p23.WorldPivot:PointToWorldSpace(Vector3.new(0, 6, -41.5));
    sound("ThornGateOpen", v26, 1.2);
    sound("FortChainCreak", v26, 1);
    swing(v25, 0, 1, p24 or 1.8, Enum.EasingStyle.Back);
    sound("BluntThud", v26, 0.8);
end;

local function setHidden(p27, p28) -- Line: 87
    for _, descendant in p27:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = p28 and 1 or 0;
        end;
    end;
end;

local function makeRunner(u29) -- Line: 95
    local Archivable = u29.Archivable;
    u29.Archivable = true;
    local success, result = pcall(function() -- Line: 98
        -- upvalues: u29 (copy)
        return u29:Clone();
    end);
    u29.Archivable = Archivable;

    if not (success and result) then
        return nil;
    end;

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") or (descendant:IsA("Highlight") or (descendant:IsA("ForceField") or descendant:IsA("BillboardGui"))) then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 0;
        end;
    end;

    local v30 = result:FindFirstChildOfClass("Humanoid");
    local HumanoidRootPart = result:FindFirstChild("HumanoidRootPart");

    if not (v30 and HumanoidRootPart) then
        result:Destroy();

        return nil;
    end;

    v30.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    v30.PlatformStand = true;
    HumanoidRootPart.Anchored = true;
    result.Name = "GateRunner";

    return result, HumanoidRootPart, v30;
end;

local function runTrack(p31) -- Line: 128
    local v32 = p31:FindFirstChildOfClass("Animator") or Instance.new("Animator", p31);
    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://88085792469026";
    local success, result = pcall(v32.LoadAnimation, v32, Animation);

    if not success then
        return nil;
    end;

    result.Looped = true;

    return result;
end;

function v4.FortGateCutscene(p33, p34) -- Line: 138
    -- upvalues: u2 (copy), u3 (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), LocalPlayer (copy), Players (copy), makeRunner (copy), setHidden (copy), runTrack (copy), leaves (copy), sound (copy), swing (copy)
    if typeof(p33) ~= "Instance" or not p33.Parent then
        return;
    end;

    local v35 = type(p34) == "table" and p34 and p34 or {};
    local u36 = v35.Open or 1.8;
    local u37 = v35.Run or 2.6;
    local u38 = v35.Close or 1;
    local u39 = v35.Hold or 0.6;
    local u40 = u36 + u37 + u38 + u39;
    local WorldPivot = p33.WorldPivot;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame_lookAt_ret = CFrame.lookAt(WorldPivot:PointToWorldSpace(u2[1]), WorldPivot:PointToWorldSpace(u2[2]));
    local CFrame_lookAt_ret2 = CFrame.lookAt(WorldPivot:PointToWorldSpace(u3[1]), WorldPivot:PointToWorldSpace(u3[2]));
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v41;

    if GameFolder then
        v41 = GameFolder:GetAttribute("RunState");
    else
        v41 = GameFolder;
    end;

    local os_clock_ret = os.clock();
    RunService:BindToRenderStep("FortGateCut", Enum.RenderPriority.Last.Value + 2, function() -- Line: 151
        -- upvalues: os_clock_ret (copy), u40 (copy), workspace_CurrentCamera (copy), CFrame_lookAt_ret (copy), CFrame_lookAt_ret2 (copy), TweenService (ref)
        local v42 = (os.clock() - os_clock_ret) / u40;
        local math_clamp_ret = math.clamp(v42, 0, 1);
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        workspace_CurrentCamera.CFrame = CFrame_lookAt_ret:Lerp(CFrame_lookAt_ret2, TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut));
    end);
    local v43 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v43 then
        v43 = v43:FindFirstChild("MainUI");
    end;

    local v44;

    if v43 then
        v44 = v43.Enabled;
    else
        v44 = v43;
    end;

    if v43 then
        v43.Enabled = false;
    end;

    local v45 = {};

    for _, v in Players:GetPlayers() do
        if v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            table.insert(v45, v.Character);
        end;
    end;

    local u46 = {};

    for i, v in v45 do
        local v47, v48, v49 = makeRunner(v);
        setHidden(v, true);

        if v47 then
            local v50 = (i - (#v45 + 1) / 2) * 3.2;
            local Vector3_new_ret = Vector3.new(v50, 3, -60 - i % 2 * 2.4);
            local Vector3_new_ret2 = Vector3.new(v50 * 0.35, 3, -16 - i * 1.5);
            v48.CFrame = WorldPivot * CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + Vector3.new(0, 0, 1));
            v47.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local v51 = {
                Model = v47,
                Root = v48,
                Track = runTrack(v49),
                Start = Vector3_new_ret,
                Finish = Vector3_new_ret2,
                Delay = (i - 1) * 0.14
            };
            table.insert(u46, v51);
        end;
    end;

    local v52 = leaves(p33);
    local v53 = WorldPivot:PointToWorldSpace(Vector3.new(0, 6, -41.5));
    sound("ThornGateOpen", v53, 1.2);
    sound("FortChainCreak", v53, 1);
    task.spawn(function() -- Line: 186
        -- upvalues: u36 (copy), u46 (copy), WorldPivot (copy), u37 (copy), u38 (copy), u39 (copy), RunService (ref)
        task.wait(u36 * 0.55);
        local os_clock_ret2 = os.clock();

        for _, v in u46 do
            if v.Track then
                v.Track:Play(0.1);
            end;
        end;

        while true do
            local v54 = true;

            for _, v in u46 do
                local Magnitude = (v.Finish - v.Start).Magnitude;
                local v55 = os.clock() - os_clock_ret2 - v.Delay;
                local v56 = math.max(v55, 0) * 17 / math.max(Magnitude, 0.1);
                local math_clamp_ret = math.clamp(v56, 0, 1);

                if math_clamp_ret < 1 then
                    v54 = false;
                end;

                local v57 = v.Start:Lerp(v.Finish, math_clamp_ret);

                if v.Root.Parent then
                    v.Root.CFrame = WorldPivot * CFrame.lookAt(v57, v57 + (v.Finish - v.Start).Unit);
                end;
            end;

            if v54 or os.clock() - os_clock_ret2 > u37 + u38 + u39 then
                return;
            end;

            RunService.RenderStepped:Wait();
        end;
    end);

    if v52 then
        swing(v52, 0, 1, u36, Enum.EasingStyle.Back);
    else
        task.wait(u36);
    end;

    task.wait(u37);

    if v52 then
        sound("FortChainCreak", v53, 0.8);
        swing(v52, 1, 0, u38, Enum.EasingStyle.Quad);
        sound("BluntThud", v53, 1);
    else
        task.wait(u38);
    end;

    task.wait(u39);

    if v43 and v44 ~= nil then
        v43.Enabled = v44;
    end;

    for _, v in u46 do
        v.Model:Destroy();
    end;

    local v58 = os.clock() + 8;

    while GameFolder and (GameFolder:GetAttribute("RunState") == v41 and os.clock() < v58) do
        task.wait(0.1);
    end;

    RunService:UnbindFromRenderStep("FortGateCut");
    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;

    for _, v in v45 do
        if v.Parent then
            setHidden(v, false);
        end;
    end;
end;

return v4;
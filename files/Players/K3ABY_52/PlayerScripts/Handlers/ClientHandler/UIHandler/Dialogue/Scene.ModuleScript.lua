-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local TweenInfo_new_ret = TweenInfo.new(0.9, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
local u1 = { {
        Back = 1.6,
        Side = 3.2,
        Lift = 1.1,
        Lead = 0.9,
        Bias = 0.15
    }, {
        Back = 1.6,
        Side = -3.2,
        Lift = 1.1,
        Lead = -0.9,
        Bias = 0.1
    }, {
        Back = 3.4,
        Side = 2.2,
        Lift = 1.7,
        Lead = 0.6,
        Bias = 0.05
    }, {
        Back = 3.4,
        Side = -2.2,
        Lift = 1.7,
        Lead = -0.6,
        Bias = 0.05
    }, {
        Back = 2.6,
        Side = 0.9,
        Lift = 2.8,
        Lead = 0.3,
        Bias = 0
    } };
local u2 = { {
        Out = 5.2,
        Side = 1.5,
        Lift = 0.6,
        Lead = 0.8,
        Bias = -0.2
    }, {
        Out = 5.2,
        Side = -1.5,
        Lift = 0.6,
        Lead = 0.8,
        Bias = -0.2
    } };
local u3 = {};
u3.__index = u3;

local function signedYaw(p4, p5) -- Line: 36
    local Y = p4:Cross(p5).Y;
    local v6 = p4:Dot(p5);

    return math.atan2(Y, v6);
end;

local function wrapAngle(p7) -- Line: 40
    return (p7 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
end;

local function lookYaw(p8) -- Line: 44
    return math.atan2(-p8.X, -p8.Z);
end;

local function lookPitch(p9) -- Line: 48
    local math_clamp_ret = math.clamp(p9.Unit.Y, -1, 1);

    return math.asin(math_clamp_ret);
end;

local function captureRig(p10) -- Line: 52
    local Torso = p10:FindFirstChild("Torso");
    local Head = p10:FindFirstChild("Head");
    local HumanoidRootPart = p10:FindFirstChild("HumanoidRootPart");
    local v11;

    if Torso then
        v11 = Torso:FindFirstChild("Neck");
    else
        v11 = Torso;
    end;

    if not (Torso and (Head and (HumanoidRootPart and v11))) then
        return nil;
    end;

    local v12 = { CFrame.new() };
    local v13 = {
        [Head] = true
    };
    local v14 = { Head };

    for _, descendant in p10:GetDescendants() do
        if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
            local v15 = descendant.Part0 == Head and descendant.Part1 or (descendant.Part1 == Head and descendant.Part0 or nil);

            if v15 and (v15 ~= Torso and (not v13[v15] and v15:IsDescendantOf(p10))) then
                v13[v15] = true;
                table.insert(v14, v15);
                table.insert(v12, Head.CFrame:ToObjectSpace(v15.CFrame));
            end;
        end;
    end;

    local v16 = {};
    local v17 = {};

    for _, descendant in p10:GetDescendants() do
        if descendant:IsA("BasePart") and (not v13[descendant] and descendant.Name ~= "InteractionPart") then
            table.insert(v16, descendant);
            table.insert(v17, descendant.CFrame);
        end;
    end;

    local v18 = p10:FindFirstChild("Right Leg") or p10:FindFirstChild("Left Leg");
    local v19;

    if v18 == nil then
        v19 = false;
    else
        v19 = v18.CFrame.UpVector:Dot(Torso.CFrame.UpVector) < 0.6;
    end;

    return {
        Active = false,
        Body = 0,
        Yaw = 0,
        Pitch = 0,
        AppliedBody = 0,
        Model = p10,
        Root = HumanoidRootPart,
        Head = Head,
        Neck = v11,
        RestRoot = HumanoidRootPart.CFrame,
        RestTorso = Torso.CFrame,
        RestHead = Head.CFrame,
        RestLook = Torso.CFrame:VectorToObjectSpace(Head.CFrame.LookVector),
        HeadParts = v14,
        HeadOffsets = v12,
        BodyParts = v16,
        BodyRest = v17,
        Seated = v19
    };
end;

function u3.new() -- Line: 103
    -- upvalues: u3 (copy), RunService (copy)
    local u20 = setmetatable({}, u3);
    u20.Rigs = {};
    u20.Moving = {};
    u20.Speaker = nil;
    u20.Facing = nil;
    u20.Saved = nil;
    u20.Returning = nil;
    u20.CameraTweens = {};
    u20.CameraToken = 0;
    RunService.RenderStepped:Connect(function(p21) -- Line: 113
        -- upvalues: u20 (copy)
        u20:Step(p21);
    end);

    return u20;
end;

function u3.GetRig(p22, p23) -- Line: 119
    -- upvalues: captureRig (copy)
    if not p23 then
        return nil;
    end;

    local v24 = p22.Rigs[p23];

    if v24 and (v24.Model.Parent and (p22.Moving[v24] or (v24.Root.Position - v24.RestRoot.Position).Magnitude < 0.05)) then
        return v24;
    end;

    local v25 = captureRig(p23);
    p22.Rigs[p23] = v25;

    return v25;
end;

function u3.CancelCamera(p26) -- Line: 130
    for _, v in p26.CameraTweens do
        v:Cancel();
    end;

    p26.CameraTweens = {};
end;

function u3.TweenCamera(p27, p28, p29) -- Line: 137
    -- upvalues: TweenService (copy)
    p27:CancelCamera();
    local v30 = TweenService:Create(workspace.CurrentCamera, p28, p29);
    table.insert(p27.CameraTweens, v30);
    v30:Play();

    return v30;
end;

function u3.ClearDistance(p31, p32, p33, p34) -- Line: 146
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local table_clone_ret = table.clone(p34);
    local v35 = p33 - p32;

    for i = 1, 12 do
        RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
        local v36 = workspace:Spherecast(p32, 0.45, v35, RaycastParams_new_ret);

        if not v36 then
            return v35.Magnitude;
        end;

        if v36.Instance.Transparency < 0.9 or v36.Instance.CanCollide then
            return v36.Distance;
        end;

        table.insert(table_clone_ret, v36.Instance);
        local _ = i;
    end;

    return 0;
end;

function u3.Blocked(p37, p38, p39, p40) -- Line: 166
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { p40 };

    return workspace:Raycast(p38, p39 - p38, RaycastParams_new_ret) ~= nil;
end;

function u3.Shot(u41, p42) -- Line: 173
    -- upvalues: LocalPlayer (copy), u1 (copy), u2 (copy)
    if p42.Model:GetAttribute("NoShot") then
        return nil;
    end;

    local Character = LocalPlayer.Character;
    local v43;

    if Character then
        v43 = Character:FindFirstChild("HumanoidRootPart");
    else
        v43 = Character;
    end;

    if not v43 then
        return nil;
    end;

    local Head = Character:FindFirstChild("Head");
    local v44 = Head and Head.Position or v43.Position + Vector3.new(0, 1.5, 0);
    local Position = p42.RestHead.Position;
    local v45 = (v44 - Position) * Vector3.new(1, 0, 1);

    if v45.Magnitude < 0.5 then
        v45 = -p42.RestRoot.LookVector * Vector3.new(1, 0, 1);
    end;

    local Unit = v45.Unit;
    local v46 = (-Unit):Cross(Vector3.new(0, 1, 0));
    local u47 = { Character };

    for _, v in p42.HeadParts do
        table.insert(u47, v);
    end;

    local v48 = p42.RestHead.LookVector * Vector3.new(1, 0, 1);

    if v48.Magnitude < 0.1 then
        v48 = p42.RestRoot.LookVector * Vector3.new(1, 0, 1);
    end;

    local Unit2 = v48.Unit;
    local v49 = 0.7853981633974483 + (p42.Seated and 0 or 0.2617993877991494);
    local Y = Unit2:Cross(Unit).Y;
    local v50 = Unit2:Dot(Unit);
    local math_atan2_ret = math.atan2(Y, v50);
    local math_clamp_ret = math.clamp(math_atan2_ret, -v49, v49);
    local u51 = CFrame.Angles(0, math_clamp_ret, 0):VectorToWorldSpace(Unit2);
    local u52 = nil;
    local u53 = (-1 / 0);
    local u54 = nil;
    local u55 = 0;

    local function consider(p56, p57, p58) -- Line: 201
        -- upvalues: Position (copy), u41 (copy), u47 (copy), Character (copy), u51 (copy), u53 (ref), u52 (ref), u55 (ref), u54 (ref)
        local Magnitude = (p56 - Position).Magnitude;
        local v59 = u41:ClearDistance(Position, p56, u47);
        local math_min_ret = math.min(Magnitude, v59);
        local v60 = Position + (p56 - Position).Unit * math_min_ret;

        if math_min_ret < 3.5 or u41:Blocked(v60, Position, Character) then
            return;
        end;

        if Magnitude <= v59 then
            local v61 = u51:Dot(((v60 - Position) * Vector3.new(1, 0, 1)).Unit) + p58;

            if u53 < v61 then
                u52 = CFrame.lookAt(v60, p57);
                u53 = v61;
            end;
        elseif u55 < math_min_ret then
            u54 = CFrame.lookAt(v60, p57);
            u55 = math_min_ret;
        end;
    end;

    for _, v in u1 do
        consider(v44 + Unit * v.Back - v46 * v.Side + Vector3.new(0, v.Lift, 0), Position + v46 * v.Lead - Vector3.new(0, 0.45, 0), v.Bias);
    end;

    local v62 = u51:Cross(Vector3.new(0, 1, 0));

    for _, v in u2 do
        local v63 = Position + u51 * v.Out + v62 * v.Side + Vector3.new(0, v.Lift, 0);
        consider(v63, Position + ((Position - v63) * Vector3.new(1, 0, 1)).Unit:Cross(Vector3.new(0, 1, 0)) * v.Lead - Vector3.new(0, 0.45, 0), v.Bias);
    end;

    return u52 or u54;
end;

function u3.Begin(p64, p65) -- Line: 229
    -- upvalues: LocalPlayer (copy), TweenInfo_new_ret (copy)
    local Rig = p64:GetRig(p65);

    if p64.Speaker and p64.Speaker ~= Rig then
        p64.Speaker.Active = false;
    end;

    p64.Speaker = Rig;

    if Rig then
        Rig.Active = true;
        p64.Moving[Rig] = true;
    end;

    local Character = LocalPlayer.Character;
    local v66;

    if Character then
        v66 = Character:FindFirstChildOfClass("Humanoid");
    else
        v66 = Character;
    end;

    if v66 and not p64.Facing then
        p64.Facing = {
            Humanoid = v66,
            AutoRotate = v66.AutoRotate
        };
        v66.AutoRotate = false;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not p64.Saved then
        if p64.Returning then
            p64.Saved = p64.Returning;
            p64.Returning = nil;
        else
            if Character then
                Character = Character:FindFirstChild("HumanoidRootPart");
            end;

            local v67 = {
                Type = workspace_CurrentCamera.CameraType,
                CFrame = workspace_CurrentCamera.CFrame,
                FieldOfView = workspace_CurrentCamera.FieldOfView
            };

            if Character then
                Character = Character.Position;
            end;

            v67.Root = Character;
            p64.Saved = v67;
        end;
    end;

    p64.CameraToken = p64.CameraToken + 1;

    if Rig then
        Rig = p64:Shot(Rig);
    end;

    if not Rig then
        p64:ReleaseCamera(false);

        return;
    end;

    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    p64:TweenCamera(TweenInfo_new_ret, {
        FieldOfView = 46,
        CFrame = Rig
    });
end;

function u3.End(p68, p69) -- Line: 265
    if p68.Speaker then
        p68.Speaker.Active = false;
        p68.Speaker = nil;
    end;

    local Facing = p68.Facing;
    p68.Facing = nil;

    if Facing and Facing.Humanoid.Parent then
        Facing.Humanoid.AutoRotate = Facing.AutoRotate;
    end;

    p68:ReleaseCamera(p69);
end;

function u3.ReleaseCamera(u70, p71) -- Line: 278
    -- upvalues: LocalPlayer (copy), TweenInfo_new_ret2 (copy)
    local Saved = u70.Saved;
    u70.Saved = nil;

    if not Saved then
        return;
    end;

    u70.CameraToken = u70.CameraToken + 1;
    local CameraToken = u70.CameraToken;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
        u70:CancelCamera();

        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    local CFrame2 = Saved.CFrame;

    if Character and Saved.Root then
        CFrame2 = CFrame2 + (Character.Position - Saved.Root);
    end;

    if not p71 then
        u70.Returning = Saved;
        u70:TweenCamera(TweenInfo_new_ret2, {
            CFrame = CFrame2,
            FieldOfView = Saved.FieldOfView
        }).Completed:Connect(function(p72) -- Line: 304
            -- upvalues: CameraToken (copy), u70 (copy), workspace_CurrentCamera (copy), Saved (copy)
            if p72 ~= Enum.PlaybackState.Completed or CameraToken ~= u70.CameraToken then
                return;
            end;

            u70.Returning = nil;

            if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                workspace_CurrentCamera.CameraType = Saved.Type;
            end;
        end);

        return;
    end;

    u70:CancelCamera();
    workspace_CurrentCamera.CFrame = CFrame2;
    workspace_CurrentCamera.FieldOfView = Saved.FieldOfView;
    workspace_CurrentCamera.CameraType = Saved.Type;
end;

function u3.Apply(p73, p74) -- Line: 313
    if p74.Model:GetAttribute("NoTurn") then
        return;
    end;

    local Position = p74.RestRoot.Position;
    local v75 = CFrame.new(Position) * CFrame.Angles(0, p74.Body, 0) * CFrame.new(-Position);

    if p74.Body ~= p74.AppliedBody then
        p74.AppliedBody = p74.Body;
        local table_create_ret = table.create(#p74.BodyRest);

        for i, v in p74.BodyRest do
            table_create_ret[i] = v75 * v;
        end;

        workspace:BulkMoveTo(p74.BodyParts, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
    end;

    local v76 = v75 * p74.RestTorso;
    local Position2 = (v76 * p74.Neck.C0).Position;
    local v77 = CFrame.new(Position2) * v76.Rotation * CFrame.Angles(0, p74.Yaw, 0) * CFrame.Angles(p74.Pitch, 0, 0) * v76.Rotation:Inverse() * CFrame.new(-Position2) * v75 * p74.RestHead;
    local table_create_ret = table.create(#p74.HeadOffsets);

    for i, v in p74.HeadOffsets do
        table_create_ret[i] = v77 * v;
    end;

    workspace:BulkMoveTo(p74.HeadParts, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
end;

function u3.StepRig(p78, p79, p80, p81) -- Line: 336
    local v82 = 0;
    local v83 = 0;
    local v84 = 0;

    if p80 then
        if not p79.Seated then
            local v85 = p79.RestRoot.LookVector * Vector3.new(1, 0, 1);
            local v86 = (p80 - p79.RestRoot.Position) * Vector3.new(1, 0, 1);

            if v85.Magnitude > 0.1 and v86.Magnitude > 0.1 then
                local Unit = v85.Unit;
                local Unit2 = v86.Unit;
                local Y = Unit:Cross(Unit2).Y;
                local v87 = Unit:Dot(Unit2);
                local math_atan2_ret = math.atan2(Y, v87);
                v82 = math.clamp(math_atan2_ret, -0.2617993877991494, 0.2617993877991494);
            end;
        end;

        local Position = p79.RestRoot.Position;
        local v88 = CFrame.new(Position) * CFrame.Angles(0, p79.Body, 0) * CFrame.new(-Position) * p79.RestTorso;
        local v89 = v88:VectorToObjectSpace(p80 - (v88 * p79.Neck.C0).Position);

        if v89.Magnitude > 0.1 then
            local math_atan2_ret = math.atan2(-v89.X, -v89.Z);
            local RestLook = p79.RestLook;
            local v90 = (math_atan2_ret - math.atan2(-RestLook.X, -RestLook.Z) + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
            v83 = math.clamp(v90, -0.7853981633974483, 0.7853981633974483);
            local math_clamp_ret = math.clamp(v89.Unit.Y, -1, 1);
            local math_asin_ret = math.asin(math_clamp_ret);
            local math_clamp_ret2 = math.clamp(p79.RestLook.Unit.Y, -1, 1);
            local v91 = math_asin_ret - math.asin(math_clamp_ret2);
            v84 = math.clamp(v91, -0.3141592653589793, 0.3141592653589793);
        end;
    end;

    local v92 = 1 - math.exp(-6 * p81);
    local v93 = 1 - math.exp(-3 * p81);
    p79.Body = p79.Body + (v82 - p79.Body) * v93;
    p79.Yaw = p79.Yaw + (v83 - p79.Yaw) * v92;
    p79.Pitch = p79.Pitch + (v84 - p79.Pitch) * v92;
    local v94 = not p80;

    if v94 then
        if math.abs(p79.Body) < 0.003 and math.abs(p79.Yaw) < 0.003 then
            v94 = math.abs(p79.Pitch) < 0.003;
        else
            v94 = false;
        end;
    end;

    if v94 then
        p79.Body = 0;
        p79.Yaw = 0;
        p79.Pitch = 0;
    end;

    p78:Apply(p79);

    return v94;
end;

function u3.Step(p95, p96) -- Line: 368
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("Head");
    end;

    if Character then
        Character = Character.Position;
    end;

    for i in p95.Moving do
        if i.Model.Parent then
            if p95:StepRig(i, i.Active and Character and Character or nil, p96) then
                p95.Moving[i] = nil;
            end;
        else
            p95.Moving[i] = nil;
            p95.Rigs[i.Model] = nil;
        end;
    end;

    local Facing = p95.Facing;
    local Speaker = p95.Speaker;

    if not (Facing and (Speaker and Facing.Humanoid.Parent)) then
        return;
    end;

    local HumanoidRootPart = Facing.Humanoid.Parent:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return;
    end;

    local v97 = (Speaker.RestHead.Position - HumanoidRootPart.Position) * Vector3.new(1, 0, 1);

    if v97.Magnitude < 0.5 then
        return;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v97.Unit);
    local Rotation = HumanoidRootPart.CFrame.Rotation;

    if Rotation.LookVector:Dot(CFrame_lookAt_ret.LookVector) > 0.9995 then
        return;
    end;

    HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position) * Rotation:Lerp(CFrame_lookAt_ret, 1 - math.exp(-10 * p96));
end;

return u3;
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ContextActionService = game:GetService("ContextActionService");
local UserInputService = game:GetService("UserInputService");
local CollectionService = game:GetService("CollectionService");
local Crouch = require(script.Parent.Crouch);
local u1 = {
    Speed = 24,
    Walk = 16,
    Gated = true
};
local u2 = {
    Game = true,
    Event = true,
    Loading = true
};
u1.FovEase = 5;
u1.HeadLook = 0.6;
u1.HeadSmooth = 3;
u1.HeadFollow = 0.3;
local u3 = nil;
local u4 = 0;
u1.ShakeBeat = 3.02;
u1.StepVolume = 1.1;
local u5 = 0;
local u6 = false;

local function updateShake(p7, p8) -- Line: 35
    -- upvalues: CollectionService (copy), u5 (ref), u6 (ref), u1 (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v9 = 0;

    if workspace_CurrentCamera then
        local Position = workspace_CurrentCamera.CFrame.Position;

        for _, v in ipairs(CollectionService:GetTagged("ShakeSource")) do
            if v:IsA("BasePart") and v:GetAttribute("ShakeOn") then
                local v10 = v:GetAttribute("ShakeRange") or 60;
                local Magnitude = (v.Position - Position).Magnitude;

                if Magnitude < v10 then
                    local v11 = 1 - Magnitude / v10;
                    local v12 = v11 * v11 * (v:GetAttribute("ShakeStrength") or 0.4);
                    v9 = math.max(v9, v12);
                end;
            end;
        end;
    end;

    u5 = u5 + (v9 - u5) * math.min(1, p8 * 8);

    if u5 < 0.003 then
        u5 = 0;

        if u6 then
            u6 = false;

            if p7 then
                p7.CameraOffset = Vector3.new(0, 0, 0);
            end;
        end;

        return;
    end;

    if not p7 then
        return;
    end;

    local os_clock_ret = os.clock();
    local math_sin_ret = math.sin(os_clock_ret * 3.141592653589793 * u1.ShakeBeat);
    local v13 = math.abs(math_sin_ret) ^ 6;
    local v14 = u5 * (v13 * 0.55 + 0.45);
    local v15 = math.noise(os_clock_ret * 20, 1.7) * v14;
    local v16 = math.noise(os_clock_ret * 20, 5.3) * v14 - v13 * u5 * 0.3;
    local v17 = math.noise(os_clock_ret * 20, 9.1) * v14 * 0.4;
    p7.CameraOffset = Vector3.new(v15, v16, v17);
    u6 = true;
end;

u1.HeartbeatId = "rbxassetid://118908705522085";
u1.HeartbeatVolume = 0.8;
local u18 = nil;
local u19 = 0;

local function updateHeartbeat(p20, p21) -- Line: 81
    -- upvalues: u19 (ref), u18 (ref), u1 (copy), u5 (ref)
    if p20 then
        p20 = p20:GetAttribute("ChaseHeartbeat") == true;
    end;

    if not p20 and u19 == 0 then
        return;
    end;

    if not u18 then
        u18 = Instance.new("Sound");
        u18.Name = "ChaseHeartbeat";
        u18.SoundId = u1.HeartbeatId;
        u18.Looped = true;
        u18.Volume = 0;
        local Effects = game:GetService("SoundService"):FindFirstChild("Effects");

        if Effects and Effects:IsA("SoundGroup") then
            u18.SoundGroup = Effects;
        end;

        u18.Parent = game:GetService("SoundService");
    end;

    u19 = math.clamp(u19 + (p20 and p21 / 0.6 or -p21 / 1.2), 0, 1);

    if u19 > 0 and not u18.IsPlaying then
        u18:Play();
    end;

    u18.Volume = u1.HeartbeatVolume * u19;
    u18.PlaybackSpeed = math.min(u5 / 0.45, 1) * 0.35 + 1;

    if u19 == 0 then
        u18:Stop();
    end;
end;

local function updateFov(p22, p23) -- Line: 107
    -- upvalues: u4 (ref), u3 (ref), u1 (copy)
    local v24 = p22 and p22:GetAttribute("FovBoost") or 0;

    if v24 == 0 and u4 == 0 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    if not u3 then
        u3 = workspace_CurrentCamera.FieldOfView;
    end;

    u4 = u4 + (v24 - u4) * math.min(1, p23 * u1.FovEase);

    if v24 == 0 and math.abs(u4) < 0.05 then
        u4 = 0;
    end;

    workspace_CurrentCamera.FieldOfView = u3 + u4;

    if u4 == 0 then
        u3 = nil;
    end;
end;

local u25 = false;
local u26 = false;
local u27 = false;

local function updatePhaseLock(p28) -- Line: 128
    -- upvalues: UserInputService (copy), RunService (copy), u27 (ref)
    local Character = p28.Character;
    local v29;

    if Character then
        v29 = Character:FindFirstChildOfClass("Humanoid");
    else
        v29 = Character;
    end;

    local v30;

    if Character then
        v30 = Character:FindFirstChild("HumanoidRootPart");
    else
        v30 = Character;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v31 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled or RunService:IsStudio() and workspace:GetAttribute("StudioForceMobile") == true;

    if v31 then
        if v29 then
            if v30 then
                if workspace_CurrentCamera then
                    if Character:GetAttribute("ForceShiftLock") == true and (v29.Health > 0 and workspace_CurrentCamera.CameraType == Enum.CameraType.Custom) then
                        v31 = workspace_CurrentCamera.CameraSubject == v29;
                    else
                        v31 = false;
                    end;
                else
                    v31 = workspace_CurrentCamera;
                end;
            else
                v31 = v30;
            end;
        else
            v31 = v29;
        end;
    end;

    if not v31 then
        if u27 then
            u27 = false;

            if v29 then
                v29.AutoRotate = true;
            end;
        end;

        return;
    end;

    u27 = true;

    if v29.AutoRotate then
        v29.AutoRotate = false;
    end;

    if Character:GetAttribute("Ragdoll") or v30.Anchored then
        return;
    end;

    local LookVector = workspace_CurrentCamera.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

    if Vector3_new_ret.Magnitude > 0.01 then
        v30.CFrame = CFrame.lookAt(v30.Position, v30.Position + Vector3_new_ret.Unit);
    end;
end;

local function allowed(p32) -- Line: 159
    -- upvalues: u1 (copy), u2 (copy)
    if not u1.Gated then
        return true;
    end;

    local Character = p32.Character;

    if Character and Character:GetAttribute("CanRun") == true then
        return true;
    end;

    local Attribute = p32:GetAttribute("MoveState");
    local v33;

    if Attribute == nil then
        v33 = false;
    else
        v33 = not u2[Attribute];
    end;

    return v33;
end;

local function onShift(p34, p35) -- Line: 167
    -- upvalues: u25 (ref)
    u25 = p35 == Enum.UserInputState.Begin;

    return Enum.ContextActionResult.Pass;
end;

local function onPad(p36, p37) -- Line: 172
    -- upvalues: u26 (ref)
    if p37 == Enum.UserInputState.Begin then
        u26 = not u26;
    end;

    return Enum.ContextActionResult.Pass;
end;

local function moveShiftLock(p38) -- Line: 179
    local PlayerScripts = p38:WaitForChild("PlayerScripts", 10);

    if PlayerScripts then
        PlayerScripts = PlayerScripts:WaitForChild("PlayerModule", 10);
    end;

    if PlayerScripts then
        PlayerScripts = PlayerScripts:WaitForChild("CameraModule", 10);
    end;

    if PlayerScripts then
        PlayerScripts = PlayerScripts:WaitForChild("MouseLockController", 10);
    end;

    if PlayerScripts then
        PlayerScripts = PlayerScripts:WaitForChild("BoundKeys", 10);
    end;

    if PlayerScripts then
        PlayerScripts.Value = "LeftControl,RightControl";
    end;
end;

function u1.Start() -- Line: 190
    -- upvalues: Players (copy), moveShiftLock (copy), ContextActionService (copy), onShift (copy), onPad (copy), UserInputService (copy), u25 (ref), u1 (copy), RunService (copy), CollectionService (copy), updatePhaseLock (copy), updateFov (copy), updateShake (copy), updateHeartbeat (copy), u26 (ref), Crouch (copy), u2 (copy)
    local LocalPlayer = Players.LocalPlayer;
    task.spawn(moveShiftLock, LocalPlayer);
    local v39 = Enum.ContextActionPriority.High.Value + 10;
    ContextActionService:BindActionAtPriority("RunShift", onShift, false, v39, Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift);
    ContextActionService:BindActionAtPriority("RunPad", onPad, false, v39, Enum.KeyCode.ButtonL3);
    UserInputService.WindowFocusReleased:Connect(function() -- Line: 196
        -- upvalues: u25 (ref)
        u25 = false;
    end);

    local function loudSteps(p40) -- Line: 201
        -- upvalues: u1 (ref)
        local HumanoidRootPart = p40:WaitForChild("HumanoidRootPart", 10);

        if not HumanoidRootPart then
            return;
        end;

        local function set(p41) -- Line: 204
            -- upvalues: u1 (ref)
            if p41.Name == "Running" and (p41:IsA("Sound") or p41:IsA("AudioPlayer")) then
                p41.Volume = u1.StepVolume;
            end;
        end;

        for _, child in ipairs(HumanoidRootPart:GetChildren()) do
            if child.Name == "Running" and (child:IsA("Sound") or child:IsA("AudioPlayer")) then
                child.Volume = u1.StepVolume;
            end;
        end;

        HumanoidRootPart.ChildAdded:Connect(set);
    end;

    if LocalPlayer.Character then
        task.spawn(loudSteps, LocalPlayer.Character);
    end;

    LocalPlayer.CharacterAdded:Connect(loudSteps);
    local u42 = {};
    local u43 = nil;
    local u44 = nil;
    RunService:BindToRenderStep("HeadCamera", Enum.RenderPriority.Camera.Value + 1, function(p45) -- Line: 222
        -- upvalues: LocalPlayer (copy), u43 (ref), u44 (ref), u42 (copy), u1 (ref), CollectionService (ref)
        local Character = LocalPlayer.Character;
        local v46;

        if Character then
            v46 = Character:GetAttribute("HeadCamera");
        else
            v46 = Character;
        end;

        if not v46 then
            u43 = nil;
            u44 = nil;

            if next(u42) then
                for i in pairs(u42) do
                    if i.Parent then
                        i.LocalTransparencyModifier = 0;
                    end;
                end;

                table.clear(u42);
            end;

            return;
        end;

        local Head = Character:FindFirstChild("Head");
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not (Head and (HumanoidRootPart and workspace_CurrentCamera)) then
            return;
        end;

        for _, descendant in ipairs(Character:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 1;
                u42[descendant] = true;
            end;
        end;

        local v47 = (HumanoidRootPart.Position + Vector3.new(0, 1.65, 0)):Lerp(Head.Position + Vector3.new(0, 0.15, 0), u1.HeadFollow);
        local v48 = nil;
        local v49 = nil;

        for _, v in ipairs(CollectionService:GetTagged("ShakeSource")) do
            local Magnitude = (v.Position - v47).Magnitude;

            if v:IsA("BasePart") and (not v48 or Magnitude < v48) then
                v49 = v;
                v48 = Magnitude;
            end;
        end;

        local v50 = nil;
        local v51;

        if v49 then
            v51 = v49.Parent;
        else
            v51 = v49;
        end;

        if v51 then
            local v52 = v51:FindFirstChild("HumanoidRootPart") or v49;
            local Head2 = v51:FindFirstChild("Head");
            v50 = Head2 and v52.Position:Lerp(Head2.Position, u1.HeadLook) or v52.Position;
        end;

        local v53 = v50 or (HumanoidRootPart.CFrame * CFrame.new(0, 1.5, -4)).Position;
        local v54 = 1 - math.exp(-u1.HeadSmooth * p45);

        if u43 then
            v47 = u43:Lerp(v47, v54) or v47;
        end;

        u43 = v47;

        if u44 then
            v53 = u44:Lerp(v53, v54) or v53;
        end;

        u44 = v53;

        if (u44 - u43).Magnitude > 0.5 then
            workspace_CurrentCamera.CFrame = CFrame.lookAt(u43, u44);
        end;
    end);
    RunService:BindToRenderStep("PhaseShiftLock", Enum.RenderPriority.Camera.Value + 5, function() -- Line: 269
        -- upvalues: updatePhaseLock (ref), LocalPlayer (copy)
        updatePhaseLock(LocalPlayer);
    end);
    RunService.Heartbeat:Connect(function(p55) -- Line: 272
        -- upvalues: LocalPlayer (copy), updateFov (ref), updateShake (ref), updateHeartbeat (ref), u26 (ref), UserInputService (ref), Crouch (ref), u1 (ref), u2 (ref), u25 (ref)
        local Character = LocalPlayer.Character;
        updateFov(Character, p55);
        local v56;

        if Character then
            v56 = Character:FindFirstChildOfClass("Humanoid");
        else
            v56 = Character;
        end;

        updateShake(v56, p55);
        updateHeartbeat(Character, p55);

        if not v56 or v56.Health <= 0 then
            return;
        end;

        local Magnitude = v56.MoveDirection.Magnitude;

        if Magnitude < 0.1 then
            u26 = false;
        end;

        local v57;

        if UserInputService:GetLastInputType() == Enum.UserInputType.Touch then
            v57 = Magnitude > 0.95;
        else
            v57 = false;
        end;

        local Active = Crouch.Active;
        local v58 = not Active;

        if v58 then
            local v59 = LocalPlayer;

            if u1.Gated then
                local Character2 = v59.Character;

                if Character2 and Character2:GetAttribute("CanRun") == true then
                    v58 = true;
                else
                    local Attribute = v59:GetAttribute("MoveState");

                    if Attribute == nil then
                        v58 = false;
                    else
                        v58 = not u2[Attribute];
                    end;
                end;
            else
                v58 = true;
            end;

            if v58 then
                if Magnitude >= 0.1 then
                    v58 = u25 or (u26 or v57);
                else
                    v58 = false;
                end;
            end;
        end;

        local v60 = (Active and Crouch.Speed or (v58 and u1.Speed or u1.Walk)) * (Character:GetAttribute("SpeedScale") or 1);

        if v56.WalkSpeed ~= v60 then
            v56.WalkSpeed = v60;
        end;

        if Character:GetAttribute("Sprinting") ~= v58 then
            Character:SetAttribute("Sprinting", v58);
        end;
    end);
end;

return u1;
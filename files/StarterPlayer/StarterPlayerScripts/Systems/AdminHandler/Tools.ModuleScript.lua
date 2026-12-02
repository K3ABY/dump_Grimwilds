-- Decompiled with Potassium's decompiler.

return {
    Start = function() -- Line: 3, Name: Start
        local Players = game:GetService("Players");
        local RunService = game:GetService("RunService");
        local UserInputService = game:GetService("UserInputService");
        local ContextActionService = game:GetService("ContextActionService");
        local StarterGui = game:GetService("StarterGui");
        local LocalPlayer = Players.LocalPlayer;
        local AdminTools = game.ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("AdminTools");
        local u1 = {
            Active = false,
            Speed = 60
        };
        local u2 = {
            Active = false,
            Speed = 40
        };
        local u3 = {
            Enum.KeyCode.W,
            Enum.KeyCode.A,
            Enum.KeyCode.S,
            Enum.KeyCode.D,
            Enum.KeyCode.Q,
            Enum.KeyCode.E,
            Enum.KeyCode.Space,
            Enum.KeyCode.LeftShift,
            Enum.KeyCode.LeftControl
        };
        local _ = {
            Enum.CoreGuiType.Chat,
            Enum.CoreGuiType.PlayerList,
            Enum.CoreGuiType.Backpack,
            Enum.CoreGuiType.EmotesMenu,
            Enum.CoreGuiType.Health
        };

        local function getControls() -- Line: 25
            -- upvalues: LocalPlayer (copy)
            local success, result = pcall(function() -- Line: 26
                -- upvalues: LocalPlayer (ref)
                return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls();
            end);

            return success and result and result or nil;
        end;

        local function keyDown(...) -- Line: 32
            -- upvalues: UserInputService (copy)
            if UserInputService:GetFocusedTextBox() then
                return false;
            end;

            for _, v in { ... } do
                if UserInputService:IsKeyDown(v) then
                    return true;
                end;
            end;

            return false;
        end;

        local function flatten(p4) -- Line: 44
            local Vector3_new_ret = Vector3.new(p4.X, 0, p4.Z);

            return Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, -1);
        end;

        local function stopFly() -- Line: 49
            -- upvalues: u1 (copy), RunService (copy)
            if not u1.Active then
                return;
            end;

            u1.Active = false;
            RunService:UnbindFromRenderStep("AdminFly");

            for _, v in { "Velocity", "Align", "Attachment" } do
                if u1[v] then
                    u1[v]:Destroy();
                    u1[v] = nil;
                end;
            end;

            local Humanoid = u1.Humanoid;
            u1.Humanoid = nil;

            if Humanoid and Humanoid.Parent then
                Humanoid.PlatformStand = false;
                Humanoid:ChangeState(Enum.HumanoidStateType.Freefall);
            end;
        end;

        local function startFly(p5) -- Line: 67
            -- upvalues: u1 (copy), LocalPlayer (copy), RunService (copy), stopFly (copy), u2 (copy), keyDown (copy)
            u1.Speed = p5 or u1.Speed;

            if u1.Active then
                return;
            end;

            local Character = LocalPlayer.Character;
            local u6;

            if Character then
                u6 = Character:FindFirstChildOfClass("Humanoid");
            else
                u6 = Character;
            end;

            if Character then
                Character = Character:FindFirstChild("HumanoidRootPart");
            end;

            if not (u6 and (Character and u6.Health > 0)) then
                return;
            end;

            u1.Active = true;
            u1.Humanoid = u6;
            local Controls = u1.Controls;

            if not Controls then
                local success, result = pcall(function() -- Line: 26
                    -- upvalues: LocalPlayer (ref)
                    return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls();
                end);
                Controls = success and result and result or nil;
            end;

            u1.Controls = Controls;
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "AdminFly";
            Attachment.Parent = Character;
            local LinearVelocity = Instance.new("LinearVelocity");
            LinearVelocity.Name = "AdminFlyVelocity";
            LinearVelocity.Attachment0 = Attachment;
            LinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World;
            LinearVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector;
            LinearVelocity.MaxForce = (1 / 0);
            LinearVelocity.VectorVelocity = Vector3.new(0, 0, 0);
            LinearVelocity.Parent = Character;
            local AlignOrientation = Instance.new("AlignOrientation");
            AlignOrientation.Name = "AdminFlyAlign";
            AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment;
            AlignOrientation.Attachment0 = Attachment;
            AlignOrientation.MaxTorque = (1 / 0);
            AlignOrientation.Responsiveness = 30;
            local CFrame_lookAt = CFrame.lookAt;
            local LookVector = Character.CFrame.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
            AlignOrientation.CFrame = CFrame_lookAt(Vector3.new(0, 0, 0), Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 0, -1));
            AlignOrientation.Parent = Character;
            u1.Attachment = Attachment;
            u1.Velocity = LinearVelocity;
            u1.Align = AlignOrientation;
            u6.PlatformStand = true;
            local u7 = Vector3.new(0, 0, 0);
            RunService:BindToRenderStep("AdminFly", Enum.RenderPriority.Character.Value + 1, function(p8) -- Line: 101
                -- upvalues: Character (copy), u6 (copy), stopFly (ref), u2 (ref), u1 (ref), keyDown (ref), AlignOrientation (copy), u7 (ref), LinearVelocity (copy)
                if not Character.Parent or u6.Health <= 0 then
                    stopFly();

                    return;
                end;

                local workspace_CurrentCamera = workspace.CurrentCamera;
                local v9;

                if u2.Active then
                    v9 = Vector3.new(0, 0, 0);
                else
                    local LookVector2 = workspace_CurrentCamera.CFrame.LookVector;
                    local Vector3_new_ret2 = Vector3.new(LookVector2.X, 0, LookVector2.Z);
                    local v10 = Vector3_new_ret2.Magnitude > 0.01 and Vector3_new_ret2.Unit or Vector3.new(0, 0, -1);
                    local v11 = u1.Controls and u1.Controls:GetMoveVector() or Vector3.new(0, 0, 0);
                    local v12 = keyDown(Enum.KeyCode.Space, Enum.KeyCode.E) and 1 or 0;
                    local v13 = keyDown(Enum.KeyCode.Q, Enum.KeyCode.LeftControl) and 1 or 0;
                    v9 = LookVector2 * -v11.Z + workspace_CurrentCamera.CFrame.RightVector * v11.X + Vector3.new(0, 1, 0) * (v12 - v13);

                    if v9.Magnitude > 1 then
                        v9 = v9.Unit;
                    end;

                    AlignOrientation.CFrame = CFrame.lookAt(Vector3.new(0, 0, 0), v10);
                end;

                local v14 = keyDown(Enum.KeyCode.LeftShift) and 2.5 or 1;
                u7 = u7:Lerp(v9 * u1.Speed * v14, (math.clamp(p8 * 10, 0, 1)));
                LinearVelocity.VectorVelocity = u7;
            end);
        end;

        local function hold(u15, u16, u17) -- Line: 125
            -- upvalues: u2 (copy)
            if not u2.Held then
                return;
            end;

            if u2.Held[u15] and u2.Held[u15][u16] then
                return;
            end;

            local u18 = {
                Desired = u15[u16]
            };
            u2.Held[u15] = u2.Held[u15] or {};
            u2.Held[u15][u16] = u18;

            local function apply() -- Line: 131
                -- upvalues: u18 (copy), u15 (copy), u16 (copy), u17 (copy)
                if u18.Released then
                    return;
                end;

                pcall(function() -- Line: 133
                    -- upvalues: u15 (ref), u16 (ref), u17 (ref)
                    u15[u16] = u17;
                end);
            end;

            u18.Connection = u15:GetPropertyChangedSignal(u16):Connect(function() -- Line: 137
                -- upvalues: u18 (copy), u15 (copy), u16 (copy), u17 (copy), apply (copy)
                if u18.Released or u15[u16] == u17 then
                    return;
                end;

                u18.Desired = u15[u16];
                task.defer(apply);
            end);

            if u18.Released then
                return;
            end;

            pcall(function() -- Line: 133
                -- upvalues: u15 (copy), u16 (copy), u17 (copy)
                u15[u16] = u17;
            end);
        end;

        local function overhead(p19) -- Line: 145
            -- upvalues: LocalPlayer (copy)
            if p19.AlwaysOnTop or p19:IsDescendantOf(LocalPlayer.PlayerGui) then
                return true;
            end;

            local v20 = p19:FindFirstAncestorOfClass("Model");

            while v20 do
                if v20:FindFirstChildOfClass("Humanoid") then
                    return true;
                end;

                local Parent = v20.Parent;

                if Parent then
                    v20 = v20.Parent:FindFirstAncestorOfClass("Model");
                else
                    v20 = Parent;
                end;
            end;

            return false;
        end;

        local function holdWorld(p21) -- Line: 159
            -- upvalues: overhead (copy), hold (copy)
            if p21:IsA("BillboardGui") then
                if overhead(p21) then
                    hold(p21, "Enabled", false);
                end;
            elseif p21:IsA("Humanoid") then
                hold(p21, "DisplayDistanceType", Enum.HumanoidDisplayDistanceType.None);
            end;
        end;

        local function holdScreen(p22) -- Line: 169
            -- upvalues: hold (copy)
            if p22:IsA("ScreenGui") and p22.Name ~= "Cmdr" then
                hold(p22, "Enabled", false);
            end;
        end;

        local function hideGui() -- Line: 175
            -- upvalues: u2 (copy), LocalPlayer (copy), hold (copy), holdWorld (copy), holdScreen (copy), StarterGui (copy)
            if u2.Held then
                return;
            end;

            u2.Held = {};
            local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

            for _, child in PlayerGui:GetChildren() do
                if child:IsA("ScreenGui") and child.Name ~= "Cmdr" then
                    hold(child, "Enabled", false);
                end;
            end;

            for _, descendant in PlayerGui:GetDescendants() do
                if descendant:IsA("BillboardGui") then
                    holdWorld(descendant);
                end;
            end;

            for _, descendant in workspace:GetDescendants() do
                if descendant:IsA("BillboardGui") or descendant:IsA("Humanoid") then
                    holdWorld(descendant);
                end;
            end;

            u2.GuiConnections = { PlayerGui.ChildAdded:Connect(holdScreen), PlayerGui.DescendantAdded:Connect(function(p23) -- Line: 194
                    -- upvalues: holdWorld (ref)
                    if p23:IsA("BillboardGui") then
                        task.defer(holdWorld, p23);
                    end;
                end), workspace.DescendantAdded:Connect(function(p24) -- Line: 199
                    -- upvalues: holdWorld (ref)
                    if p24:IsA("BillboardGui") or p24:IsA("Humanoid") then
                        task.defer(holdWorld, p24);
                    end;
                end) };
            u2.Core = {};

            for _, v in Enum.CoreGuiType:GetEnumItems() do
                if v ~= Enum.CoreGuiType.All then
                    local success, result = pcall(StarterGui.GetCoreGuiEnabled, StarterGui, v);

                    if success and result then
                        pcall(StarterGui.SetCoreGuiEnabled, StarterGui, v, false);
                        table.insert(u2.Core, v);
                    end;
                end;
            end;

            local ProximityPromptService = game:GetService("ProximityPromptService");
            local success, result = pcall(function() -- Line: 216
                -- upvalues: ProximityPromptService (copy)
                return ProximityPromptService.Enabled;
            end);

            if success and result then
                u2.Prompts = true;
                pcall(function() -- Line: 221
                    -- upvalues: ProximityPromptService (copy)
                    ProximityPromptService.Enabled = false;
                end);
            end;
        end;

        local function showGui() -- Line: 227
            -- upvalues: u2 (copy), StarterGui (copy)
            if not u2.Held then
                return;
            end;

            for _, v in u2.GuiConnections or {} do
                v:Disconnect();
            end;

            u2.GuiConnections = nil;

            for i, v in u2.Held do
                local u25 = i;

                for i2, v2 in v do
                    v2.Released = true;
                    v2.Connection:Disconnect();

                    if u25.Parent then
                        pcall(function() -- Line: 238
                            -- upvalues: u25 (copy), i2 (copy), v2 (copy)
                            u25[i2] = v2.Desired;
                        end);
                    end;
                end;
            end;

            u2.Held = nil;

            for _, v in u2.Core or {} do
                pcall(StarterGui.SetCoreGuiEnabled, StarterGui, v, true);
            end;

            u2.Core = nil;

            if u2.Prompts then
                pcall(function() -- Line: 250
                    game:GetService("ProximityPromptService").Enabled = true;
                end);
            end;

            u2.Prompts = nil;
        end;

        local function stopFreecam() -- Line: 257
            -- upvalues: u2 (copy), LocalPlayer (copy), RunService (copy), ContextActionService (copy), UserInputService (copy), showGui (copy)
            if not u2.Active then
                return;
            end;

            u2.Active = false;
            LocalPlayer:SetAttribute("Freecam", nil);
            RunService:UnbindFromRenderStep("AdminFreecam");
            ContextActionService:UnbindAction("AdminFreecamKeys");

            for _, v in u2.Connections or {} do
                v:Disconnect();
            end;

            u2.Connections = nil;
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
            local workspace_CurrentCamera = workspace.CurrentCamera;
            workspace_CurrentCamera.CameraType = u2.PreviousType or Enum.CameraType.Custom;

            if u2.PreviousType == Enum.CameraType.Scriptable and u2.PreviousCFrame then
                workspace_CurrentCamera.CFrame = u2.PreviousCFrame;
            end;

            workspace_CurrentCamera.FieldOfView = u2.PreviousFov or workspace_CurrentCamera.FieldOfView;

            if u2.Controls then
                u2.Controls:Enable();
                u2.Controls = nil;
            end;

            showGui();
        end;

        local function startFreecam(p26, p27) -- Line: 281
            -- upvalues: u2 (copy), hideGui (copy), showGui (copy), LocalPlayer (copy), ContextActionService (copy), u3 (copy), UserInputService (copy), RunService (copy), keyDown (copy)
            u2.Speed = p26 or u2.Speed;

            if u2.Active then
                if p27 == true then
                    hideGui();

                    return;
                end;

                if p27 == false then
                    showGui();
                end;

                return;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;
            u2.Active = true;
            LocalPlayer:SetAttribute("Freecam", true);
            u2.PreviousType = workspace_CurrentCamera.CameraType;
            u2.PreviousCFrame = workspace_CurrentCamera.CFrame;
            u2.PreviousFov = workspace_CurrentCamera.FieldOfView;
            local LookVector = workspace_CurrentCamera.CFrame.LookVector;
            local math_clamp_ret = math.clamp(LookVector.Y, -1, 1);
            local math_asin_ret = math.asin(math_clamp_ret);
            local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
            local Position = workspace_CurrentCamera.CFrame.Position;
            local u28 = false;
            local success, result = pcall(function() -- Line: 26
                -- upvalues: LocalPlayer (ref)
                return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls();
            end);
            u2.Controls = success and result and result or nil;

            if u2.Controls then
                u2.Controls:Disable();
            end;

            ContextActionService:BindActionAtPriority("AdminFreecamKeys", function() -- Line: 307
                return Enum.ContextActionResult.Sink;
            end, false, Enum.ContextActionPriority.High.Value + 50, table.unpack(u3));

            if p27 ~= false then
                hideGui();
            end;

            local function turn(p29, p30) -- Line: 314
                -- upvalues: math_atan2_ret (ref), math_asin_ret (ref)
                math_atan2_ret = math_atan2_ret - p29.X * p30;
                math_asin_ret = math.clamp(math_asin_ret - p29.Y * p30, -1.5, 1.5);
            end;

            u2.Connections = { UserInputService.InputBegan:Connect(function(p31) -- Line: 319
                    -- upvalues: u28 (ref), UserInputService (ref)
                    if p31.UserInputType == Enum.UserInputType.MouseButton2 then
                        u28 = true;
                        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition;
                    end;
                end), UserInputService.InputEnded:Connect(function(p32) -- Line: 325
                    -- upvalues: u28 (ref), UserInputService (ref)
                    if p32.UserInputType == Enum.UserInputType.MouseButton2 then
                        u28 = false;
                        UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
                    end;
                end), UserInputService.InputChanged:Connect(function(p33, p34) -- Line: 331
                    -- upvalues: u28 (ref), math_atan2_ret (ref), math_asin_ret (ref), u2 (ref)
                    if p33.UserInputType == Enum.UserInputType.MouseMovement and u28 then
                        local Delta = p33.Delta;
                        math_atan2_ret = math_atan2_ret - Delta.X * 0.004;
                        math_asin_ret = math.clamp(math_asin_ret - Delta.Y * 0.004, -1.5, 1.5);

                        return;
                    end;

                    if p33.UserInputType ~= Enum.UserInputType.Touch or p34 then
                        if p33.UserInputType == Enum.UserInputType.MouseWheel and not p34 then
                            u2.Speed = math.clamp(u2.Speed * (p33.Position.Z > 0 and 1.2 or 0.8333333333333334), 2, 400);
                        end;

                        return;
                    end;

                    local Delta = p33.Delta;
                    math_atan2_ret = math_atan2_ret - Delta.X * 0.006;
                    math_asin_ret = math.clamp(math_asin_ret - Delta.Y * 0.006, -1.5, 1.5);
                end) };
            local u35 = Vector3.new(0, 0, 0);
            RunService:BindToRenderStep("AdminFreecam", Enum.RenderPriority.Last.Value + 20, function(p36) -- Line: 343
                -- upvalues: math_asin_ret (ref), math_atan2_ret (ref), keyDown (ref), u2 (ref), u35 (ref), Position (ref)
                local CFrame_fromEulerAnglesYXZ_ret = CFrame.fromEulerAnglesYXZ(math_asin_ret, math_atan2_ret, 0);
                local v37 = (keyDown(Enum.KeyCode.D) and 1 or 0) - (keyDown(Enum.KeyCode.A) and 1 or 0);
                local v38 = (keyDown(Enum.KeyCode.E, Enum.KeyCode.Space) and 1 or 0) - (keyDown(Enum.KeyCode.Q, Enum.KeyCode.LeftControl) and 1 or 0);
                local v39 = keyDown(Enum.KeyCode.S) and 1 or 0;
                local v40 = keyDown(Enum.KeyCode.W) and 1 or 0;
                local Vector3_new_ret = Vector3.new(v37, v38, v39 - v40);

                if Vector3_new_ret.Magnitude > 1 then
                    Vector3_new_ret = Vector3_new_ret.Unit;
                end;

                local v41 = keyDown(Enum.KeyCode.LeftShift) and 3 or 1;
                u35 = u35:Lerp((CFrame_fromEulerAnglesYXZ_ret.RightVector * Vector3_new_ret.X + Vector3.new(0, 1, 0) * Vector3_new_ret.Y - CFrame_fromEulerAnglesYXZ_ret.LookVector * Vector3_new_ret.Z) * u2.Speed * v41, (math.clamp(p36 * 8, 0, 1)));
                Position = Position + u35 * p36;
                local workspace_CurrentCamera2 = workspace.CurrentCamera;
                workspace_CurrentCamera2.CameraType = Enum.CameraType.Scriptable;
                workspace_CurrentCamera2.CFrame = CFrame.new(Position) * CFrame_fromEulerAnglesYXZ_ret;
            end);
        end;

        AdminTools.OnClientEvent:Connect(function(p42, p43, p44, p45) -- Line: 363
            -- upvalues: startFly (copy), stopFly (copy), startFreecam (copy), stopFreecam (copy)
            if p42 ~= "Fly" then
                if p42 == "Freecam" then
                    if p43 then
                        startFreecam(p44, p45);

                        return;
                    end;

                    stopFreecam();
                end;

                return;
            end;

            if p43 then
                startFly(p44);

                return;
            end;

            stopFly();
        end);
        LocalPlayer.CharacterRemoving:Connect(stopFly);
    end
};
-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local FX = game.ReplicatedStorage.Storage.FX;
local CFrame_new_ret = CFrame.new(
    0.2511,
    4.5494,
    0.3185,
    -0.8631,
    0.1212,
    -0.4903,
    -0.1257,
    -0.9918,
    -0.0238,
    -0.4892,
    0.0411,
    0.8712
);
local v1 = {};
local u2 = {};

local function same(p3, p4) -- Line: 16
    local v5;

    if (p3.Position - p4.Position).Magnitude < 0.01 and p3.LookVector:Dot(p4.LookVector) > 0.99999 then
        v5 = p3.UpVector:Dot(p4.UpVector) > 0.99999;
    else
        v5 = false;
    end;

    return v5;
end;

local function rootOf(p6) -- Line: 20
    if p6 then
        p6 = p6:FindFirstChild("HumanoidRootPart");
    end;

    return p6;
end;

local function stageFolder(p7) -- Line: 24
    -- upvalues: FX (copy)
    local Retribution = FX.Skills:FindFirstChild("Retribution");

    if Retribution then
        Retribution = Retribution:FindFirstChild(p7);
    end;

    return Retribution;
end;

local function scaleSequence(p8, p9) -- Line: 29
    local v10 = {};

    for _, v in ipairs(p8.Keypoints) do
        table.insert(v10, NumberSequenceKeypoint.new(v.Time, v.Value * p9, v.Envelope * p9));
    end;

    return NumberSequence.new(v10);
end;

local function scaledTemplate(p11, p12) -- Line: 37
    -- upvalues: scaleSequence (copy)
    if not (p11:GetAttribute("OwedScaled") or p11:GetAttribute("OwedSize")) then
        return p11, false;
    end;

    local v13 = p11:Clone();
    local v14 = 0.45 + 0.85 * p12;
    local v15 = v13:GetAttribute("OwedSize") and 0.8 + 0.35 * p12 or 0.85 + 0.3 * p12;

    if v13:GetAttribute("OwedScaled") then
        local Attribute = v13:GetAttribute("Shake");

        if Attribute then
            v13:SetAttribute("Shake", Attribute * (0.6 + p12));
        end;

        local Attribute2 = v13:GetAttribute("HitStop");

        if Attribute2 then
            v13:SetAttribute("HitStop", Attribute2 + 0.05 * p12);
        end;
    end;

    for _, descendant in ipairs(v13:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitCount");

            if v13:GetAttribute("OwedScaled") and (Attribute and Attribute > 1) then
                local math_round_ret = math.round(Attribute * v14);
                descendant:SetAttribute("EmitCount", (math.max(1, math_round_ret)));
            end;

            if descendant:GetAttribute("Grow") then
                descendant.Size = scaleSequence(descendant.Size, v15);
            end;

            if descendant:GetAttribute("OwedRate") then
                descendant.Rate = descendant.Rate * (0.35 + p12);
            end;
        elseif descendant:IsA("Light") then
            descendant.Brightness = descendant.Brightness * v15;
            descendant.Range = descendant.Range * v15;
        end;
    end;

    return v13, true;
end;

local function beatTime(p16, p17) -- Line: 74
    return (p17 and (p17[p16:GetAttribute("Beat") or ""] or 0) or 0) + (p16:GetAttribute("Offset") or 0);
end;

local function smooth(p18) -- Line: 78
    local math_clamp_ret = math.clamp(p18, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function findAttach(p19, p20) -- Line: 83
    if p19 then
        p19 = p19:FindFirstChild(p20, true);
    end;

    if p19 and p19:IsA("Attachment") then
        return p19;
    end;
end;

local function follow(u21, u22) -- Line: 90
    -- upvalues: RunService (copy)
    if not (u21 and (u22 and u21:IsA("BasePart"))) then
        return;
    end;

    local u23 = nil;
    u23 = RunService.Heartbeat:Connect(function() -- Line: 93
        -- upvalues: u21 (copy), u22 (copy), u23 (ref)
        if u21.Parent and u22.Parent then
            u21.CFrame = CFrame.new(u22.WorldPosition) * u21.CFrame.Rotation;

            return;
        end;

        u23:Disconnect();
    end);
end;

local function wanted(p24, p25) -- Line: 102
    if p24:GetAttribute("OwedOnly") and p25 <= 0.01 then
        return false;
    end;

    local Attribute = p24:GetAttribute("OwedFrom");

    return (not Attribute or p25 >= Attribute) and true or false;
end;

function v1.RetributionPlay(u26, p27, u28, u29, p30, p31) -- Line: 113
    -- upvalues: FX (copy), GameSpeed (copy), scaledTemplate (copy), RunService (copy)
    local Retribution = FX.Skills:FindFirstChild("Retribution");

    if Retribution then
        Retribution = Retribution:FindFirstChild(p27);
    end;

    local v32;

    if u28 then
        v32 = u28:FindFirstChild("HumanoidRootPart");
    else
        v32 = u28;
    end;

    if not (Retribution and v32) then
        return;
    end;

    local math_clamp_ret = math.clamp(p30 or 0, 0, 1);
    local u33 = { u28 };

    if u29 then
        table.insert(u33, u29);
    end;

    for _, child in ipairs(Retribution:GetChildren()) do
        local v34 = math_clamp_ret;
        local v35;

        if child:GetAttribute("OwedOnly") and v34 <= 0.01 then
            v35 = false;
        else
            local Attribute = child:GetAttribute("OwedFrom");
            v35 = (not Attribute or v34 >= Attribute) and true or false;
        end;

        if v35 then
            local v36 = (p31 and (p31[child:GetAttribute("Beat") or ""] or 0) or 0) + (child:GetAttribute("Offset") or 0);

            if child:IsA("Attachment") or child:IsA("BasePart") then
                GameSpeed.Delay(v36, function() -- Line: 126
                    -- upvalues: scaledTemplate (ref), child (copy), math_clamp_ret (ref), u26 (copy), u28 (copy), u29 (copy), u33 (copy), RunService (ref)
                    local v37, v38 = scaledTemplate(child, math_clamp_ret);
                    local u39 = u26:PlaySkillPart(v37, u28, u29, u33);

                    if child:GetAttribute("Follow") then
                        local v40 = u28;
                        local v41 = child:GetAttribute("Attach") or "";
                        local u42 = v40 and v40:FindFirstChild(v41, true);

                        if not (u42 and u42:IsA("Attachment")) then
                            u42 = nil;
                        end;

                        if u39 and (u42 and u39:IsA("BasePart")) then
                            local u43 = nil;
                            u43 = RunService.Heartbeat:Connect(function() -- Line: 93
                                -- upvalues: u39 (copy), u42 (copy), u43 (ref)
                                if u39.Parent and u42.Parent then
                                    u39.CFrame = CFrame.new(u42.WorldPosition) * u39.CFrame.Rotation;

                                    return;
                                end;

                                u43:Disconnect();
                            end);
                        end;
                    end;

                    if v38 then
                        v37:Destroy();
                    end;
                end);
            elseif child:IsA("Sound") then
                local Attribute = child:GetAttribute("OwedVolume");

                if Attribute then
                    local u44 = child:Clone();
                    u44.Volume = child.Volume * (Attribute + (1 - Attribute) * math_clamp_ret);
                    u26:PlayOnBeat(u44, v32, v36);
                    task.delay(GameSpeed.Time(v36) + 1, function() -- Line: 142
                        -- upvalues: u44 (copy)
                        u44:Destroy();
                    end);
                else
                    u26:PlayOnBeat(child, v32, v36);
                end;
            end;
        end;
    end;
end;

function v1.RetributionStrike(u45, u46, u47, u48, p49) -- Line: 153
    -- upvalues: GameSpeed (copy), FX (copy), CFrame_new_ret (copy)
    u45:RetributionWatch(u46);
    u45:RetributionPlay("Strike", u46, u47, u48, p49);

    if p49 and p49.Sweep then
        GameSpeed.Delay(p49.Sweep, function() -- Line: 158
            -- upvalues: u46 (copy), FX (ref), u45 (copy), u47 (copy), CFrame_new_ret (ref)
            local v50 = u46;

            if v50 then
                v50 = v50:FindFirstChild("HumanoidRootPart");
            end;

            local Forge = FX.Skills.Retribution:FindFirstChild("Forge");

            if not (v50 and (v50.Parent and Forge)) then
                return;
            end;

            u45:WarriorForgeEmit(Forge.RetributionFirstSlash, u45:GroundCFrame(v50, { u46, u47 }) * CFrame_new_ret, 4);
        end);
    end;

    if p49 and (p49.Leap and p49.Flip) then
        u45:RetributionCamera(u46, p49);
    end;

    if p49 and p49.Shoot then
        local u51 = (p49.Impact or p49.Shoot + 0.15) - p49.Shoot;
        GameSpeed.Delay(p49.Shoot, function() -- Line: 170
            -- upvalues: u45 (copy), u46 (copy), u47 (copy), u48 (copy), u51 (copy)
            u45:RetributionWave(u46, u47, math.clamp(u48 or 0, 0, 1), u51);
        end);
    end;
end;

function v1.RetributionCamera(u52, p53, p54) -- Line: 176
    -- upvalues: RunService (copy), GameSpeed (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local u55 = u52:BodyPart(p53);

    if not (workspace_CurrentCamera and (u55 and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable)) then
        return;
    end;

    local u56 = p54.Leap - 0.05;
    local Flip = p54.Flip;
    local u57 = (p54.Impact or Flip) + 0.1;
    local u58 = (p54.Return or u57 + 0.6) + 0.1;
    u52:RetributionCameraStop();
    u52.RetributionCameraOffset = CFrame.new();
    u52.RetributionCameraWritten = nil;
    u52.RetributionCameraBound = true;
    local u59 = 0;
    local os_clock_ret = os.clock();
    RunService:BindToRenderStep("RetributionCameraLift", Enum.RenderPriority.First.Value + 1, function() -- Line: 190
        -- upvalues: u52 (copy), workspace_CurrentCamera (copy)
        local RetributionCameraWritten = u52.RetributionCameraWritten;

        if RetributionCameraWritten then
            local CFrame2 = workspace_CurrentCamera.CFrame;
            local v60;

            if (CFrame2.Position - RetributionCameraWritten.Position).Magnitude < 0.01 and CFrame2.LookVector:Dot(RetributionCameraWritten.LookVector) > 0.99999 then
                v60 = CFrame2.UpVector:Dot(RetributionCameraWritten.UpVector) > 0.99999;
            else
                v60 = false;
            end;

            if v60 then
                workspace_CurrentCamera.CFrame = RetributionCameraWritten * u52.RetributionCameraOffset:Inverse();
            end;
        end;

        u52.RetributionCameraWritten = nil;
        u52.RetributionCameraOffset = CFrame.new();
    end);
    RunService:BindToRenderStep("RetributionCamera", Enum.RenderPriority.Camera.Value + 3, function() -- Line: 198
        -- upvalues: u59 (ref), os_clock_ret (ref), GameSpeed (ref), workspace_CurrentCamera (copy), u58 (copy), u55 (copy), u52 (copy), u57 (copy), u56 (copy), Flip (copy)
        local os_clock_ret2 = os.clock();
        u59 = u59 + (os_clock_ret2 - os_clock_ret) * GameSpeed.Get();
        os_clock_ret = os_clock_ret2;
        local CFrame2 = workspace_CurrentCamera.CFrame;

        if u58 <= u59 or (not u55.Parent or workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable) then
            u52:RetributionCameraStop();

            return;
        end;

        local v61, v62, v63;

        if u59 < u57 then
            local v64 = (u59 - u56) / math.max(Flip - u56, 0.01);
            local math_clamp_ret = math.clamp(v64, 0, 1);
            v61 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

            if not v61 then
                v62 = (u59 - u57) / math.max(u58 - u57, 0.01);
                v63 = math.clamp(v62, 0, 1);
                v61 = 1 - v63 * v63 * (3 - 2 * v63);
            end;
        else
            v62 = (u59 - u57) / math.max(u58 - u57, 0.01);
            v63 = math.clamp(v62, 0, 1);
            v61 = 1 - v63 * v63 * (3 - 2 * v63);
        end;

        local v65 = (u55.Position - CFrame2.Position):Dot(CFrame2.LookVector);
        local math_max_ret = math.max(v65, 1);
        local v66 = (CFrame2.Position + CFrame2.LookVector * math_max_ret):Lerp(u55.Position, 0.4 * v61);
        local v67 = CFrame2.Position - CFrame2.LookVector * 9 * v61 + Vector3.new(0, 2.5 * v61, 0);
        local CFrame_lookAt_ret = CFrame.lookAt(v67, v66);
        u52.RetributionCameraOffset = CFrame2:Inverse() * CFrame_lookAt_ret;
        u52.RetributionCameraWritten = CFrame_lookAt_ret;
        workspace_CurrentCamera.CFrame = CFrame_lookAt_ret;
    end);
end;

function v1.RetributionCameraStop(p68) -- Line: 219
    -- upvalues: RunService (copy)
    if not p68.RetributionCameraBound then
        return;
    end;

    RunService:UnbindFromRenderStep("RetributionCamera");
    RunService:UnbindFromRenderStep("RetributionCameraLift");
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local RetributionCameraWritten = p68.RetributionCameraWritten;

    if workspace_CurrentCamera and (RetributionCameraWritten and p68.RetributionCameraOffset) then
        local CFrame2 = workspace_CurrentCamera.CFrame;
        local v69;

        if (CFrame2.Position - RetributionCameraWritten.Position).Magnitude < 0.01 and CFrame2.LookVector:Dot(RetributionCameraWritten.LookVector) > 0.99999 then
            v69 = CFrame2.UpVector:Dot(RetributionCameraWritten.UpVector) > 0.99999;
        else
            v69 = false;
        end;

        if v69 then
            workspace_CurrentCamera.CFrame = RetributionCameraWritten * p68.RetributionCameraOffset:Inverse();
        end;
    end;

    p68.RetributionCameraWritten = nil;
    p68.RetributionCameraOffset = nil;
    p68.RetributionCameraBound = false;
end;

function v1.RetributionWave(u70, u71, u72, p73, u74) -- Line: 233
    -- upvalues: FX (copy), RunService (copy), GameSpeed (copy), TweenService (copy)
    local Forge = FX.Skills.Retribution:FindFirstChild("Forge");
    local v75;

    if u71 then
        v75 = u71:FindFirstChild("TrailAttach2", true);
    else
        v75 = u71;
    end;

    if not (v75 and v75:IsA("Attachment")) then
        v75 = nil;
    end;

    if not v75 then
        if u71 then
            v75 = u71:FindFirstChild("Parry", true);
        else
            v75 = u71;
        end;

        if not (v75 and v75:IsA("Attachment")) then
            v75 = nil;
        end;
    end;

    local u76;

    if u72 then
        u76 = u70:BodyPart(u72);
    else
        u76 = u72;
    end;

    if not (Forge and (v75 and (u76 and u71.Parent))) then
        return;
    end;

    local WorldPosition = v75.WorldPosition;
    local Position = u76.Position;
    local v77 = Position - WorldPosition;
    local u78 = v77.Magnitude < 0.01 and Vector3.new(0, -1, 0) or v77;
    local u79 = u70:WarriorForgeEmit(Forge.RetributionProjectile, CFrame.lookAt(WorldPosition, WorldPosition + u78.Unit), 4, 0.4);

    if not u79 then
        return;
    end;

    local u80 = {};

    for _, descendant in ipairs(u79:GetDescendants()) do
        if descendant:IsA("Beam") then
            table.insert(u80, descendant);
        end;
    end;

    local u81 = 0;
    local u82 = nil;
    u82 = RunService.Heartbeat:Connect(function(p83) -- Line: 255
        -- upvalues: u79 (copy), u82 (ref), u81 (ref), GameSpeed (ref), u74 (copy), u76 (copy), Position (ref), u78 (ref), WorldPosition (copy), u80 (copy), TweenService (ref), u70 (copy), u72 (copy), u71 (copy), Forge (copy)
        if not u79.Parent then
            u82:Disconnect();

            return;
        end;

        u81 = u81 + p83 * GameSpeed.Get();
        local v84 = u81 / math.max(u74, 0.01);
        local math_clamp_ret = math.clamp(v84, 0, 1);

        if u76.Parent then
            Position = u76.Position;
        end;

        u78 = Position - WorldPosition;

        if u78.Magnitude < 0.01 then
            u78 = Vector3.new(0, -1, 0);
        end;

        local v85 = WorldPosition:Lerp(Position, math_clamp_ret * math_clamp_ret * (1.4 - math_clamp_ret * 0.4));
        u79.CFrame = CFrame.lookAt(v85, v85 + u78.Unit);

        if math_clamp_ret < 1 then
            return;
        end;

        u82:Disconnect();

        for _, v in ipairs(u80) do
            TweenService:Create(v, GameSpeed.TweenInfo(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Width0 = 0
            }):Play();
        end;

        local v86 = u79:FindFirstChildWhichIsA("PointLight");

        if v86 then
            TweenService:Create(v86, GameSpeed.TweenInfo(0.25), {
                Brightness = 0
            }):Play();
        end;

        if u76.Parent then
            local v87 = u70:AttackDirection(u72, u71);
            u70:WarriorForgeEmit(Forge.RetributionExplosion, CFrame.lookAt(u76.Position, u76.Position + v87), 4, 0.4);
        end;

        game.Debris:AddItem(u79, GameSpeed.Time(0.25) + 0.5);
    end);
end;

function v1.RetributionPulse(p88, p89, p90) -- Line: 288
    p88:RetributionWatch(p89);
    p88:RetributionPlay("Pulse", p89, nil, p90, {});
end;

local function weaponBlade(p91) -- Line: 293
    local Attribute = p91:GetAttribute("Weapon");

    if Attribute then
        Attribute = p91:FindFirstChild(Attribute);
    end;

    if Attribute and Attribute:FindFirstChild("Blade") then
        return Attribute.Blade;
    end;

    for _, child in ipairs(p91:GetChildren()) do
        if child:IsA("Model") and child:FindFirstChild("Blade") then
            return child.Blade;
        end;
    end;
end;

local function curveValue(p92, p93, p94, p95, p96) -- Line: 306
    if p92 < p93 then
        return 0;
    end;

    local v97 = (p92 - p93) / math.max(p94 - p93, 0.001);

    return p95 + (p96 - p95) * math.clamp(v97, 0, 1);
end;

local function easeTo(p98, p99) -- Line: 313
    -- upvalues: TweenService (copy), GameSpeed (copy)
    TweenService:Create(p98, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p99):Play();
end;

function v1.BuildOwedGlow(p100, p101, p102) -- Line: 317
    -- upvalues: FX (copy), weaponBlade (copy)
    local Retribution = FX.Skills:FindFirstChild("Retribution");

    if Retribution then
        Retribution = Retribution:FindFirstChild("Glow");
    end;

    local v103;

    if p101 then
        v103 = p101:FindFirstChild("HumanoidRootPart");
    else
        v103 = p101;
    end;

    local v104 = p100:BodyPart(p101);

    if not (Retribution and (v103 and v104)) then
        return;
    end;

    local v105 = {};
    local BodyCracks = Retribution:FindFirstChild("BodyCracks");

    if BodyCracks then
        local v106 = BodyCracks:Clone();
        v106.Rate = 0;
        v106.Enabled = true;
        v106.Parent = v104;
        table.insert(v105, {
            Item = v106,
            Template = BodyCracks
        });
    end;

    local v107 = weaponBlade(p101);
    local BladeMotes = Retribution:FindFirstChild("BladeMotes");

    if v107 and BladeMotes then
        local v108 = BladeMotes:Clone();
        v108.Rate = 0;
        v108.Enabled = true;
        v108.Parent = v107;
        table.insert(v105, {
            Item = v108,
            Template = BladeMotes
        });
    end;

    local GlowLight = Retribution:FindFirstChild("GlowLight");

    if GlowLight then
        local v109 = GlowLight:Clone();
        v109.Brightness = 0;
        v109.Parent = v103;
        table.insert(v105, {
            Item = v109,
            Template = GlowLight
        });
    end;

    p102.Glow = v105;
end;

function v1.UpdateOwedGlow(p110, p111, p112) -- Line: 350
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local v113 = p111:GetAttribute("RetributionWeight") or 0;
    local v114 = p111:GetAttribute("Dead") and 0 or v113;

    for _, v in ipairs(p112.Glow or {}) do
        local Template = v.Template;
        local v115 = Template:GetAttribute("CurveLow") or 0.01;
        local v116 = Template:GetAttribute("CurveHigh") or 1;
        local v117 = Template:GetAttribute("From") or 0;
        local v118 = Template:GetAttribute("To") or 1;
        local v119;

        if v114 < v115 then
            v119 = 0;
        else
            local v120 = (v114 - v115) / math.max(v116 - v115, 0.001);
            v119 = v117 + (v118 - v117) * math.clamp(v120, 0, 1);
        end;

        if v.Item.Parent then
            if v.Item:IsA("ParticleEmitter") then
                TweenService:Create(v.Item, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Rate = v119
                }):Play();
            else
                TweenService:Create(v.Item, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Brightness = v119
                }):Play();
            end;
        end;
    end;
end;

function v1.RetributionWatch(u121, u122) -- Line: 368
    -- upvalues: u2 (copy)
    if not (u122 and u122.Parent) then
        return;
    end;

    local v123 = u2[u122];

    if v123 then
        u121:UpdateOwedGlow(u122, v123);

        return;
    end;

    local u124 = {
        Connections = {}
    };
    u2[u122] = u124;
    u121:BuildOwedGlow(u122, u124);
    u121:UpdateOwedGlow(u122, u124);

    for _, v in ipairs({ "RetributionWeight", "Dead" }) do
        local Connections = u124.Connections;
        local AttributeChangedSignal = u122:GetAttributeChangedSignal(v);
        table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 380
            -- upvalues: u121 (copy), u122 (copy), u124 (ref)
            u121:UpdateOwedGlow(u122, u124);
        end));
    end;

    table.insert(u124.Connections, u122.AncestryChanged:Connect(function() -- Line: 384
        -- upvalues: u122 (copy), u124 (ref), u2 (ref)
        if u122.Parent then
            return;
        end;

        for _, v in ipairs(u124.Connections) do
            v:Disconnect();
        end;

        for _, v in ipairs(u124.Glow or {}) do
            v.Item:Destroy();
        end;

        u2[u122] = nil;
    end));
end;

return v1;